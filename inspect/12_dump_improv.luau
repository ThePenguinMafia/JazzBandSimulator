local base = "JBS_dump"
makefolder(base)
makefolder(base .. "/improv")

local function jsonEncode(root)
    local seen = {}
    local out = {}
    local function enc(v, depth)
        local t = type(v)
        if t == "nil" then out[#out + 1] = "null"
        elseif t == "boolean" then out[#out + 1] = v and "true" or "false"
        elseif t == "number" then
            if v ~= v or v == math.huge or v == -math.huge then out[#out + 1] = "null" else out[#out + 1] = tostring(v) end
        elseif t == "string" then out[#out + 1] = string.format("%q", v)
        elseif t == "table" then
            if depth > 12 then out[#out + 1] = "\"<depth>\"" return end
            if seen[v] then out[#out + 1] = "\"<cycle>\"" return end
            seen[v] = true
            local n = #v
            local isArray = n > 0
            if isArray then
                for k in pairs(v) do
                    if type(k) ~= "number" or k < 1 or k > n or k ~= math.floor(k) then isArray = false break end
                end
            else
                local has = false
                for _ in pairs(v) do has = true break end
                isArray = not has
            end
            if isArray then
                out[#out + 1] = "["
                for i = 1, n do
                    if i > 1 then out[#out + 1] = "," end
                    enc(v[i], depth + 1)
                end
                out[#out + 1] = "]"
            else
                local keys = {}
                for k in pairs(v) do
                    local tk = type(k)
                    if tk == "string" or tk == "number" then keys[#keys + 1] = k end
                end
                table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
                out[#out + 1] = "{"
                local first = true
                for _, k in ipairs(keys) do
                    local val = v[k]
                    local tv = type(val)
                    if tv == "table" or tv == "string" or tv == "number" or tv == "boolean" then
                        if not first then out[#out + 1] = "," end
                        first = false
                        out[#out + 1] = string.format("%q", tostring(k)) .. ":"
                        enc(val, depth + 1)
                    end
                end
                out[#out + 1] = "}"
            end
            seen[v] = nil
        else
            out[#out + 1] = string.format("%q", tostring(v))
        end
    end
    enc(root, 0)
    return table.concat(out)
end

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared")
local Songs = require(Shared.Songs)
local Arranger = require(Shared.Arranger)
local MidiArr = require(Shared.MidiArrangement)
local Charts = require(Shared.Charts)
local PS = require(Shared.PracticeSections)
local Chairs = require(Shared.Chairs)
local Instruments = require(Shared.Instruments)
local TempoMap = require(Shared.MusicTheory.TempoMap)

local function warpPlan(p)
    local Tempo = p.Tempo
    if not Tempo then return p end
    local function c(b) return TempoMap.ToClock(Tempo, b) end
    for _, v in p.Sections or {} do
        local e = v.EndBeat
        v.QStart, v.QEnd = v.StartBeat, e
        v.StartBeat, v.EndBeat = c(v.QStart), c(v.QEnd)
    end
    for _, v in p.Slots or {} do
        local e = v.EndBeat
        v.QStart, v.QEnd = v.StartBeat, e
        v.StartBeat, v.EndBeat = c(v.QStart), c(v.QEnd)
    end
    for _, v in p.ChordList or {} do
        local b, d = v[2], v[3]
        v[2] = c(b)
        v[3] = c(b + d) - v[2]
    end
    for _, v in p.Timeline.Segments or {} do
        local s, e = v.StartBeat, v.EndBeat
        v.StartBeat, v.EndBeat = c(s), c(e)
    end
    p.Timeline._maps = {}
    p.QEndBeat = p.EndBeat
    p.EndBeat = c(p.EndBeat)
    p.TotalBeats = p.EndBeat
    return p
end

local function buildPlan(song)
    if song.Source == "Midi" then
        local p = MidiArr.Plan(song)
        warpPlan(p)
        return p, MidiArr.DefaultAssignments(p)
    end
    local p = Arranger.Plan(song)
    return p, Arranger.DefaultAssignments(song, p)
end

local function barOf(beat, meter)
    return math.floor(beat / meter + 1e-6) + 1
end
local function endBarOf(beat, meter)
    return math.max(1, math.floor((beat - 0.001) / meter + 1e-6) + 1)
end

local instCache = {}
local function instData(instId)
    if instCache[instId] ~= nil then return instCache[instId] end
    local ok, v = pcall(Instruments.Get, instId)
    instCache[instId] = ok and v or false
    return instCache[instId]
end

local function compactMap(plan, instId, fromBeat, toBeat)
    local inst = instData(instId)
    if not inst then return nil end
    if inst.Kit then
        local lanes = {}
        for i = 1, 8 do
            local l = inst.Lanes8 and inst.Lanes8[i]
            lanes[i] = l and { hit = l.Hit, vol = l.Vol, speed = l.Speed } or nil
        end
        return { kit = true, lanes = lanes }
    end
    local ok, maps = pcall(function()
        return plan.Timeline:LaneMaps(inst, fromBeat, toBeat)
    end)
    if not ok or type(maps) ~= "table" then return nil end
    local idxs = {}
    for idx in pairs(maps) do idxs[#idxs + 1] = idx end
    table.sort(idxs)
    local out = {}
    for _, idx in ipairs(idxs) do
        local m = maps[idx]
        local seg = m.Segment
        if seg.EndBeat > fromBeat + 1e-6 and seg.StartBeat < toBeat - 1e-6 then
            local deg, names = {}, {}
            for i = 1, 8 do
                deg[i] = m.Degrees and m.Degrees[i] or nil
                names[i] = m.Names and m.Names[i] or nil
            end
            out[#out + 1] = {
                sb = seg.StartBeat,
                eb = seg.EndBeat,
                chord = seg.Chord and seg.Chord.Symbol or nil,
                scale = seg.Scale,
                laneScale = seg.LaneScale,
                deg = deg,
                names = names,
                chordTone = m.ChordTone,
            }
        end
    end
    return { kit = false, segs = out }
end

local inList = {}
for _, s in ipairs(Songs.List or {}) do
    inList[s.Id or s] = true
end

local allSongs = Songs.All or {}
local index = {}
local okSongs, failSongs = 0, 0
local usedInst = {}

for _, song in ipairs(allSongs) do
    local songOk, err = pcall(function()
        local id = song.Id
        local meter = song.Meter or 4
        local plan, defaults = buildPlan(song)
        meter = plan.Meter or meter
        local variants = Arranger.ResolveVariants(song)

        local function instOf(chairId)
            local c = Chairs.ById[chairId]
            return variants[chairId] or (c and c.Default) or nil
        end

        local sections = PS.List(plan) or {}
        local slotsOut = {}
        for i, s in ipairs(plan.Slots or {}) do
            slotsOut[#slotsOut + 1] = {
                index = s.Index or i,
                kind = s.Kind,
                name = s.Name,
                startBeat = s.StartBeat,
                endBeat = s.EndBeat,
                qStart = s.QStart,
                qEnd = s.QEnd,
                startBar = barOf(s.StartBeat, meter),
                endBar = endBarOf(s.EndBeat, meter),
                bars = s.Bars,
                originalChairs = s.Original and s.Original.Chairs or nil,
                originalFormat = s.Original and s.Original.Format or nil,
                originalTurns = s.Original and s.Original.Turns or nil,
            }
        end

        local defaultsOut = {}
        for i, d in ipairs(defaults or {}) do
            if type(d) == "table" then
                defaultsOut[tostring(i)] = {
                    chair = d.Chair,
                    partner = d.Partner,
                    partnerMode = d.PartnerMode,
                    mode = d.Mode,
                    format = d.Format,
                }
            end
        end

        local recorded = {}
        for i, slot in ipairs(plan.Slots or {}) do
            local d = defaults and defaults[i]
            if not slot.Original and type(d) == "table" then recorded[i] = { d.Chair, d.Partner } end
        end

        local chairsOut = {}
        local pickKeys = {}
        local slotInsts = {}

        for _, c in ipairs(Chairs.List) do
            local instId = instOf(c.Id)
            usedInst[instId] = true
            local pick = PS.ImprovPick(plan, c.Id, instOf, recorded)
            local pickOut = nil
            if pick then
                pickOut = {
                    name = pick.Name,
                    bars = pick.Bars,
                    fromBar = pick.FromBar,
                    toBar = pick.ToBar,
                    fromQ = pick.FromQ,
                    toQ = pick.ToQ,
                    slot = pick.Slot,
                    mine = pick.Mine,
                    noSolo = pick.NoSolo,
                }
                local key = tostring(pick.FromQ) .. ":" .. tostring(pick.ToQ)
                pickKeys[key] = { fromQ = pick.FromQ, toQ = pick.ToQ }
            end

            local windowsOut = {}
            for si, slot in ipairs(plan.Slots or {}) do
                local assign = {}
                for i, d in ipairs(defaults or {}) do
                    assign[i] = type(d) == "table" and table.clone(d) or d
                end
                assign[si] = { Chair = c.Id, Mode = "Improv", Npc = false }
                local plan2 = table.clone(plan)
                plan2.Assignments = assign
                local okW, wins = pcall(Charts.ImprovWindows, plan2, c.Id)
                if okW and type(wins) == "table" then
                    for _, w in ipairs(wins) do
                        windowsOut[#windowsOut + 1] = {
                            slot = w.Slot,
                            turn = w.Turn,
                            role = w.Role,
                            format = w.Format,
                            pickup = w.Pickup,
                            startBeat = w.StartBeat,
                            endBeat = w.EndBeat,
                            startBar = barOf(w.StartBeat, meter),
                            endBar = endBarOf(w.EndBeat, meter),
                            startT = w.StartT,
                            endT = w.EndT,
                            slotStart = w.SlotStart,
                            slotEnd = w.SlotEnd,
                            partnerChair = w.PartnerChair,
                        }
                    end
                end
                if not slotInsts[si] and plan.Timeline then
                    slotInsts[si] = true
                end
            end

            chairsOut[c.Id] = {
                id = c.Id,
                name = c.Name,
                short = c.Short,
                section = c.Section,
                defaultInst = c.Default,
                inst = instId,
                practice = pickOut,
                windows = windowsOut,
            }
        end

        local maps = {}
        for si, slot in ipairs(plan.Slots or {}) do
            body = nil
            local byInst = {}
            for _, c in ipairs(Chairs.List) do
                local instId = instOf(c.Id)
                if instId and byInst[instId] == nil then
                    local m = compactMap(plan, instId, slot.StartBeat, slot.EndBeat)
                    if m then byInst[instId] = m end
                end
            end
            maps["slot:" .. tostring(si)] = byInst
        end
        for key, r in pairs(pickKeys) do
            local byInst = {}
            for _, c in ipairs(Chairs.List) do
                local instId = instOf(c.Id)
                if instId and byInst[instId] == nil then
                    local m = compactMap(plan, instId, r.fromQ, r.toQ)
                    if m then byInst[instId] = m end
                end
            end
            maps["pick:" .. key] = byInst
        end

        local out = {
            id = id,
            title = song.Title,
            status = song.Status,
            inList = inList[id] == true,
            bpm = song.BPM,
            key = song.Key,
            meter = meter,
            feel = song.Feel,
            genre = song.Genre,
            difficulty = song.Difficulty,
            swing = song.Swing,
            source = song.Source,
            tempoBase = song.TempoBase,
            bars = plan.QEndBeat and math.floor(plan.QEndBeat / meter + 0.5) or (song.Data and song.Data.Bars) or nil,
            totalBeats = plan.TotalBeats,
            endBeat = plan.EndBeat,
            form = song.Form,
            scaleByKind = song.ScaleByKind,
            featured = song.Featured,
            variants = variants,
            sections = sections,
            slots = slotsOut,
            defaults = defaultsOut,
            chairs = chairsOut,
            maps = maps,
        }
        local txt = jsonEncode(out)
        local wok, werr = pcall(writefile, base .. "/improv/" .. id .. ".json", txt)
        if not wok then error("write " .. tostring(werr)) end
        okSongs += 1
        index[#index + 1] = string.format("%s\t%s\t%s\t%s\t%s\t%s", id, tostring(song.Status), tostring(meter), tostring(#sections), tostring(#slotsOut), tostring(#txt))
        print("OK", id, song.Status, #sections, #slotsOut, #txt)
    end)
    if not songOk then
        failSongs += 1
        index[#index + 1] = "FAIL\t" .. tostring(song and song.Id) .. "\t" .. tostring(err)
        print("FAIL", tostring(song and song.Id), tostring(err))
    end
end

local instOut = {}
local function instSort(a, b) return tostring(a) < tostring(b) end
local ids = {}
for id in pairs(usedInst) do ids[#ids + 1] = id end
table.sort(ids, instSort)
for _, id in ipairs(ids) do
    local d = instData(id)
    if d then
        instOut[id] = {
            name = d.Name,
            kit = d.Kit,
            mono = d.Mono,
            range = d.Range,
            improvCenter = d.ImprovCenter,
            written = d.Written,
            sound = d.Sound,
            lanes8 = d.Lanes8,
            transpose = d.Transpose,
        }
    end
end
writefile(base .. "/improv_instruments.json", jsonEncode(instOut))

local chairsOut = {}
for _, c in ipairs(Chairs.List) do
    chairsOut[#chairsOut + 1] = {
        id = c.Id,
        name = c.Name,
        short = c.Short,
        section = c.Section,
        defaultInst = c.Default,
        variants = c.Variants,
        index = c.Index,
        lead = c.Lead,
    }
end
writefile(base .. "/improv_chairs.json", jsonEncode(chairsOut))

index[#index + 1] = string.format("SUMMARY\tok=%d\tfail=%d\tsongs=%d", okSongs, failSongs, #allSongs)
writefile(base .. "/improv_index.tsv", table.concat(index, "\n"))
print("IMPROV_DONE", okSongs, failSongs)
