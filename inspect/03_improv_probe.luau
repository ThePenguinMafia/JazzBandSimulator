local rs = game:GetService("ReplicatedStorage")
local Shared = rs:WaitForChild("JBS"):WaitForChild("Shared")
print("START")
local okT, TempoMap = pcall(require, Shared.MusicTheory.TempoMap)
print("TEMPO", okT, type(TempoMap), okT and "" or tostring(TempoMap))
local okS, Songs = pcall(require, Shared.Songs)
print("SONGS", okS)
local okM, MidiArr = pcall(require, Shared.MidiArrangement)
print("MIDI", okM)
local song = Songs.ById["NightInTunisia"]
local okP, plan = pcall(MidiArr.Plan, song)
print("PLAN", okP, type(plan), okP and "" or tostring(plan))
if okP then
    print("TEMPO_OBJ", type(plan.Tempo), plan.Tempo and #plan.Tempo.Segs or -1)
    local okW, err = pcall(function()
        local Tempo = plan.Tempo
        if not Tempo then return end
        local function c(b) return TempoMap.ToClock(Tempo, b) end
        for _, v in plan.Sections do
            local e = v.EndBeat
            v.QStart, v.QEnd = v.StartBeat, e
            v.StartBeat, v.EndBeat = c(v.QStart), c(v.QEnd)
        end
        for _, v in plan.Slots do
            local e = v.EndBeat
            v.QStart, v.QEnd = v.StartBeat, e
            v.StartBeat, v.EndBeat = c(v.QStart), c(v.QEnd)
        end
        for _, v in plan.ChordList do
            local b, d = v[2], v[3]
            v[2] = c(b)
            v[3] = c(b + d) - v[2]
        end
        for _, v in plan.Timeline.Segments do
            local s, e = v.StartBeat, v.EndBeat
            v.StartBeat, v.EndBeat = c(s), c(e)
        end
        plan.Timeline._maps = {}
        plan.QEndBeat = plan.EndBeat
        plan.EndBeat = c(plan.EndBeat)
        plan.TotalBeats = plan.EndBeat
    end)
    print("WARP", okW, tostring(err))
    for i, s in ipairs(plan.Slots) do
        print("SLOT", i, tostring(s.Kind), tostring(s.Name), "beats=" .. tostring(s.StartBeat) .. "-" .. tostring(s.EndBeat), "bars=" .. (math.floor(s.StartBeat / (plan.Meter or 4) + 1e-6) + 1) .. "-" .. (math.floor(s.EndBeat / (plan.Meter or 4) + 1e-6) + 1))
    end
    local okD, defaults = pcall(MidiArr.DefaultAssignments, plan)
    print("DEFAULTS", okD, type(defaults), okD and #defaults or tostring(defaults))
    if okD then
        local okPS, PS = pcall(require, Shared.PracticeSections)
        local okC, Chairs = pcall(require, Shared.Chairs)
        local okA, Arranger = pcall(require, Shared.Arranger)
        local variants
        if okA then local okV, v = pcall(Arranger.ResolveVariants, song); variants = okV and v or {} end
        local function instOf(id) local ch = Chairs.ById[id]; return variants[id] or (ch and ch.Default) or nil end
        local okPick, pick = pcall(PS.ImprovPick, plan, "DRUMS", instOf, {})
        print("PICK_DRUMS", okPick, type(pick), okPick and (tostring(pick.Name) .. " / " .. tostring(pick.Bars) .. " / slot=" .. tostring(pick.Slot) .. " / noSolo=" .. tostring(pick.NoSolo)) or tostring(pick))
        local okPick2, pick2 = pcall(PS.ImprovPick, plan, "ALTO_LEAD", instOf, {})
        print("PICK_ALTO", okPick2, type(pick2), okPick2 and (tostring(pick2.Name) .. " / " .. tostring(pick2.Bars) .. " / slot=" .. tostring(pick2.Slot)) or tostring(pick2))
    end
end
print("END")
