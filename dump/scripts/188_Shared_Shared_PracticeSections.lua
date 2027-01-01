-- Decompiled with Potassium's decompiler.

local u1 = {
    MAX = 7,
    MIN_BARS = 4,
    WRAP = 0.25,
    PASS = "ImprovPass",
    PASS_MESSAGE = "Improv only needs the Improvised Solos pass.",
    WHOLE = "Whole song",
    REST = "you rest here",
    REST_REFUSAL = "Your part rests in that section. Pick another one."
};

local function musical(p2) -- Line: 37
    return p2.QStart or p2.StartBeat, p2.QEnd or p2.EndBeat;
end;

local function firstBar(p3, p4) -- Line: 42
    return math.floor(p3 / p4 + 1e-6) + 1;
end;

local function lastBar(p5, p6) -- Line: 45
    return math.floor((p5 - 0.001) / p6 + 1e-6) + 1;
end;

function u1.BarsText(p7, p8) -- Line: 50
    if p8 <= p7 then
        return "Bar " .. tostring(p7);
    end;

    return string.format("Bars %d-%d", p7, p8);
end;

local function span(p9, p10) -- Line: 58
    -- upvalues: u1 (copy)
    p9.FromBar = math.floor(p9.FromQ / p10 + 1e-6) + 1;
    local FromBar = p9.FromBar;
    local v11 = math.floor((p9.ToQ - 0.001) / p10 + 1e-6) + 1;
    p9.ToBar = math.max(FromBar, v11);
    p9.Bars = u1.BarsText(p9.FromBar, p9.ToBar);

    return p9;
end;

function u1.List(p12) -- Line: 65
    -- upvalues: u1 (copy)
    local u13 = type(p12) == "table" and (p12.Meter or 4) or 4;
    local u14 = {};

    for _, v in type(p12) == "table" and (p12.Sections or {}) or {} do
        local v15 = v.QStart or v.StartBeat;
        local v16 = v.QEnd or v.EndBeat;

        if type(v15) == "number" and (type(v16) == "number" and v15 + 1e-6 < v16) then
            local v17;

            if type(v.Name) == "string" and v.Name ~= "" then
                v17 = v.Name;
            else
                v17 = v.Kind or "Section";
            end;

            table.insert(u14, {
                FromQ = v15,
                ToQ = v16,
                Slot = v.Slot,
                Kind = v.Kind,
                Members = {
                    {
                        Name = v17,
                        Beats = v16 - v15
                    }
                }
            });
        end;
    end;

    table.sort(u14, function(p18, p19) -- Line: 75
        return p18.FromQ < p19.FromQ;
    end);

    local function bars(p20) -- Line: 78
        -- upvalues: u13 (copy)
        return (p20.ToQ - p20.FromQ) / u13;
    end;

    local function joinable(p21, p22) -- Line: 82
        local v23;

        if p21.Slot == nil and p22.Slot == nil then
            v23 = math.abs(p21.ToQ - p22.FromQ) < 0.001;
        else
            v23 = false;
        end;

        return v23;
    end;

    local function join(p24) -- Line: 85
        -- upvalues: u14 (copy)
        local v25 = u14[p24];
        local v26 = u14[p24 + 1];
        v25.ToQ = v26.ToQ;

        for _, v in v26.Members do
            table.insert(v25.Members, v);
        end;

        table.remove(u14, p24 + 1);
    end;

    local v27 = 1;

    while true do
        while true do
            if v27 > #u14 then
                while #u14 > u1.MAX do
                    local v28 = (1 / 0);
                    local v29 = nil;

                    for i = 1, #u14 - 1 do
                        local v30 = u14[i];
                        local v31 = u14[i + 1];
                        local v32;

                        if v30.Slot == nil and v31.Slot == nil then
                            v32 = math.abs(v30.ToQ - v31.FromQ) < 0.001;
                        else
                            v32 = false;
                        end;

                        local v33;

                        if v32 then
                            local v34 = u14[i];
                            local v35 = u14[i + 1];
                            local v36 = (v34.ToQ - v34.FromQ) / u13 + (v35.ToQ - v35.FromQ) / u13;

                            if v36 < v28 - 1e-6 then
                                v29 = i;
                                v28 = v36;
                                v33 = v29;
                                local v37 = v29;
                                v29 = v33;
                                v37 = v33;
                            else
                                v33 = i;
                            end;
                        else
                            v33 = i;
                        end;
                    end;

                    if not v29 then
                        break;
                    end;

                    local v38 = u14[v29];
                    local v39 = u14[v29 + 1];
                    v38.ToQ = v39.ToQ;

                    for _, v in v39.Members do
                        table.insert(v38.Members, v);
                    end;

                    table.remove(u14, v29 + 1);
                end;

                local v40 = {
                    [string.lower(u1.WHOLE)] = true
                };
                local v41 = {};

                for i, v in u14 do
                    local Name = v.Members[1].Name;
                    local Beats = v.Members[1].Beats;
                    local v42 = v;

                    for _, v2 in v.Members do
                        if v2.Beats > Beats + 1e-6 then
                            Name = v2.Name;
                            Beats = v2.Beats;
                        end;
                    end;

                    local v43 = Name;
                    local v44 = 1;

                    while v40[string.lower(Name)] do
                        v44 = v44 + 1;
                        Name = v43 .. " " .. tostring(v44);
                    end;

                    v40[string.lower(Name)] = true;
                    local v45 = {
                        Id = "S" .. tostring(i),
                        Label = Name,
                        FromQ = v42.FromQ,
                        ToQ = v42.ToQ,
                        Slot = v42.Slot,
                        Solo = v42.Slot ~= nil,
                        Kind = v42.Kind,
                        Parts = #v42.Members
                    };
                    v45.FromBar = math.floor(v45.FromQ / u13 + 1e-6) + 1;
                    local FromBar = v45.FromBar;
                    local v46 = math.floor((v45.ToQ - 0.001) / u13 + 1e-6) + 1;
                    v45.ToBar = math.max(FromBar, v46);
                    v45.Bars = u1.BarsText(v45.FromBar, v45.ToBar);
                    table.insert(v41, v45);
                end;

                return v41;
            end;

            local v47 = u14[v27];

            if v47.Slot ~= nil or (v47.ToQ - v47.FromQ) / u13 >= u1.MIN_BARS - 1e-6 then
                break;
            end;

            local v48, v49, v50, v51;

            if v27 > 1 then
                local v52 = u14[v27 - 1];
                local v53;

                if v52.Slot == nil and v47.Slot == nil then
                    v53 = math.abs(v52.ToQ - v47.FromQ) < 0.001;
                else
                    v53 = false;
                end;

                if v53 then
                    local v54 = v27 - 1;
                    local v55 = u14[v54];
                    local v56 = u14[v54 + 1];
                    v55.ToQ = v56.ToQ;

                    for _, v in v56.Members do
                        table.insert(v55.Members, v);
                    end;

                    table.remove(u14, v54 + 1);
                elseif v27 < #u14 then
                    v48 = u14[v27 + 1];

                    if v47.Slot == nil and v48.Slot == nil then
                        v49 = math.abs(v47.ToQ - v48.FromQ) < 0.001;
                    else
                        v49 = false;
                    end;

                    if v49 then
                        v50 = u14[v27];
                        v51 = u14[v27 + 1];
                        v50.ToQ = v51.ToQ;

                        for _, v in v51.Members do
                            table.insert(v50.Members, v);
                        end;

                        table.remove(u14, v27 + 1);
                    else
                        table.remove(u14, v27);
                    end;
                else
                    table.remove(u14, v27);
                end;
            elseif v27 < #u14 then
                v48 = u14[v27 + 1];

                if v47.Slot == nil and v48.Slot == nil then
                    v49 = math.abs(v47.ToQ - v48.FromQ) < 0.001;
                else
                    v49 = false;
                end;

                if v49 then
                    v50 = u14[v27];
                    v51 = u14[v27 + 1];
                    v50.ToQ = v51.ToQ;

                    for _, v in v51.Members do
                        table.insert(v50.Members, v);
                    end;

                    table.remove(u14, v27 + 1);
                else
                    table.remove(u14, v27);
                end;
            else
                table.remove(u14, v27);
            end;
        end;

        v27 = v27 + 1;
    end;
end;

local function recordedChairs(p57, p58) -- Line: 151
    if p58 then
        p58 = p58[p57.Index];
    end;

    return type(p58) ~= "table" and (type(p57.Original) == "table" and (type(p57.Original.Chairs) == "table" and p57.Original.Chairs) or {}) or p58;
end;

function u1.ImprovPick(p59, p60, p61, p62) -- Line: 162
    -- upvalues: recordedChairs (copy), u1 (copy)
    local v63 = type(p59) == "table" and (p59.Meter or 4) or 4;
    local v64;

    if p61 then
        v64 = p61(p60);
    else
        v64 = nil;
    end;

    local v65 = -1;
    local v66 = nil;
    local v67 = nil;

    for _, v in type(p59) == "table" and (p59.Slots or {}) or {} do
        local v68 = v.QStart or v.StartBeat;
        local v69 = v.QEnd or v.EndBeat;

        if type(v68) == "number" and (type(v69) == "number" and v69 > v68 + 1e-6) then
            local v70;

            if v66 then
                v70 = v;
            else
                v70 = v;

                for _, v2 in recordedChairs(v, p62) do
                    if v2 == p60 or v64 ~= nil and p61(v2) == v64 then
                        v66 = v70;
                        break;
                    end;
                end;
            end;

            if v69 - v68 > v65 + 1e-6 then
                v65 = v69 - v68;
                v67 = v70;
            end;
        end;
    end;

    local v71 = v66 or v67;

    if v71 then
        local v72 = v71.QStart or v71.StartBeat;
        local v73 = v71.QEnd or v71.EndBeat;
        local Section = v71.Section;
        local v74 = (type(Section) ~= "table" or (type(Section.Name) ~= "string" or Section.Name == "")) and "Solo" or Section.Name;
        local v75 = {
            NoSolo = false,
            Slot = v71.Index,
            FromQ = v72,
            ToQ = v73,
            Name = v74,
            Mine = v66 ~= nil
        };
        v75.FromBar = math.floor(v75.FromQ / v63 + 1e-6) + 1;
        local FromBar = v75.FromBar;
        local v76 = math.floor((v75.ToQ - 0.001) / v63 + 1e-6) + 1;
        v75.ToBar = math.max(FromBar, v76);
        v75.Bars = u1.BarsText(v75.FromBar, v75.ToBar);

        return v75;
    end;

    local v77 = -1;
    local v78 = -1;
    local v79 = nil;
    local v80 = nil;

    for _, v in type(p59) == "table" and (p59.Sections or {}) or {} do
        local v81 = v.QStart or v.StartBeat;
        local v82 = v.QEnd or v.EndBeat;

        if type(v81) == "number" and (type(v82) == "number" and v82 > v81 + 1e-6) then
            if v82 - v81 > v77 + 1e-6 then
                v77 = v82 - v81;
                v80 = v;
            end;

            if v.Kind ~= "Intro" and (v.Kind ~= "Ending" and v82 - v81 > v78 + 1e-6) then
                v78 = v82 - v81;
                v79 = v;
            end;
        end;
    end;

    local v83 = v79 or v80;

    if not v83 then
        return nil;
    end;

    local v84 = {
        Slot = nil,
        Mine = false,
        NoSolo = true,
        FromQ = v83.QStart or v83.StartBeat,
        ToQ = v83.QEnd or v83.EndBeat,
        Name = v83.Name or (v83.Kind or "Section")
    };
    v84.FromBar = math.floor(v84.FromQ / v63 + 1e-6) + 1;
    local FromBar = v84.FromBar;
    local v85 = math.floor((v84.ToQ - 0.001) / v63 + 1e-6) + 1;
    v84.ToBar = math.max(FromBar, v85);
    v84.Bars = u1.BarsText(v84.FromBar, v84.ToBar);

    return v84;
end;

function u1.ImprovLine(p86) -- Line: 213
    if type(p86) ~= "table" then
        return "This song has no part to improvise over.";
    end;

    local v87 = string.lower((string.sub(p86.Bars, 1, 1))) .. string.sub(p86.Bars, 2);

    if p86.NoSolo then
        return string.format("This song has no solo, so you improvise over %s, %s. It repeats until you press Stop.", p86.Name, v87);
    end;

    return string.format("You improvise over %s, %s. It repeats until you press Stop.", p86.Name, v87);
end;

function u1.HudLine(p88, p89, p90, p91, p92) -- Line: 227
    local v93 = tonumber(p90) or 0;
    local math_floor_ret = math.floor(v93);
    local v94 = math.max(0, math_floor_ret) + 1;
    local v95 = tostring(p89 or "");

    if p92 then
        if p88 == "Improv" or type(p91) ~= "number" then
            return string.format("Loop %d · %s", v94, v95);
        end;

        return string.format("Loop %d · %s · last %.2f%%", v94, v95, p91);
    end;

    if p88 == "Improv" then
        return string.format("Improv only · %s · loop %d", v95, v94);
    end;

    if type(p91) == "number" then
        return string.format("%s · loop %d · last %.2f%%", v95, v94, p91);
    end;

    return string.format("%s · loop %d", v95, v94);
end;

function u1.RoundStart(p96, p97, p98, p99) -- Line: 247
    return p96 + p99 * (p98 - p97);
end;

function u1.SeamAt(p100, p101, p102, p103) -- Line: 251
    return p100 + p103 * (p102 - p101) + p102;
end;

function u1.WrapDue(p104, p105, p106, p107, p108, p109) -- Line: 257
    -- upvalues: u1 (copy)
    return u1.SeamAt(p105, p106, p107, p108) - u1.WRAP * p109 <= p104;
end;

function u1.Range(p110, p111, p112) -- Line: 263
    if type(p110) ~= "table" then
        return nil;
    end;

    local v113 = tonumber(p110.FromQ);
    local v114 = tonumber(p110.ToQ);

    if not (v113 and (v114 and (v113 == v113 and v114 == v114))) then
        return nil;
    end;

    local v115 = tonumber(p112) or (1 / 0);
    local math_clamp_ret = math.clamp(v113, 0, v115);
    local math_clamp_ret2 = math.clamp(v114, 0, v115);

    if math_clamp_ret2 - math_clamp_ret < (p111 or 4) - 1e-6 then
        return nil;
    end;

    return math_clamp_ret, math_clamp_ret2;
end;

function u1.SlotToTake(p116) -- Line: 284
    if type(p116) ~= "table" then
        return nil;
    end;

    local v117 = tonumber(p116.Slot);

    if v117 and (v117 == v117 and (v117 >= 1 and (v117 % 1 == 0 and v117 <= 64))) then
        return v117;
    end;

    return nil;
end;

function u1.SoloRole(p118, p119, p120, p121) -- Line: 306
    if type(p118) ~= "table" or (type(p119) ~= "table" or type(p120) ~= "string") then
        return nil, "no solo here";
    end;

    if p118.Chair == p120 or p118.Partner == p120 then
        return "Own";
    end;

    if p119.Kind == "Trade" and p120 == "DRUMS" then
        return "Own";
    end;

    if p121 then
        local v122 = type(p119.Original) == "table" and type(p119.Original.Chairs) == "table" and (p119.Original.Chairs or {}) or {};
        local v123 = #v122 == 0 and { p118.Chair, p118.Partner } or v122;
        local v124 = 0;
        local v125 = 0;

        for _, v in v123 do
            if p121(v) then
                v124 = v124 + 1;
                v125 = v125 + (v == "DRUMS" and 1 or 0);
            end;
        end;

        if v124 > 0 and v124 == #v123 then
            local v126 = nil;

            if v125 == v124 then
                return v126, "drums only";
            end;

            return v126, "percussion only";
        end;
    end;

    return "Take";
end;

function u1.TakeSolo(p127, p128) -- Line: 337
    local v129 = type(p127) ~= "table" and {} or table.clone(p127);
    v129.Chair = p128;
    v129.Mode = "Written";
    v129.Npc = nil;

    return v129;
end;

function u1.SectionLine(p130, p131) -- Line: 345
    if type(p130) ~= "table" then
        return "You play your part of the whole song, once.";
    end;

    local v132 = string.lower((string.sub(p130.Bars or "", 1, 1))) .. string.sub(p130.Bars or "", 2);

    if p130.Solo and p131 == "Take" then
        return string.format("You play the written solo, %s.", v132);
    end;

    if p130.Solo and p131 == "Own" then
        return string.format("You play your solo, %s.", v132);
    end;

    return string.format("You play your part, %s.", v132);
end;

function u1.Gate(p133, p134) -- Line: 359
    -- upvalues: u1 (copy)
    if p133 == true and p134 ~= true then
        return false, u1.PASS_MESSAGE;
    end;

    return true, nil;
end;

return u1;