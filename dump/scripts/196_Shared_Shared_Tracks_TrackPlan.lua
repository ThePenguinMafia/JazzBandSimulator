-- Decompiled with Potassium's decompiler.

local TempoMap = require(script.Parent.Parent.MusicTheory.TempoMap);
local u5 = {
    Version = 2,
    Manifests = {
        [2] = true,
        [3] = true,
        [4] = true
    },
    Modes = {
        Off = true,
        Band = true,
        BandOwn = true
    },
    Rest = {
        Note = 0.07,
        Kit = 0.32,
        Mark = 0.4,
        Margin = 0.02
    },

    Finite = function(p1) -- Line: 26, Name: finite
        local v2;

        if type(p1) == "number" and (p1 == p1 and p1 > (-1 / 0)) then
            v2 = p1 < (1 / 0);
        else
            v2 = false;
        end;

        return v2;
    end,

    Median = function(p3) -- Line: 31, Name: median
        local v4 = type(p3) == "table" and #p3 or 0;

        if v4 == 0 then
            return nil;
        end;

        local table_clone_ret = table.clone(p3);
        table.sort(table_clone_ret);
        local math_ceil_ret = math.ceil(v4 * 0.5);

        return table_clone_ret[math.clamp(math_ceil_ret, 1, v4)];
    end
};

function u5.DefaultMode(p6, p7, p8, p9) -- Line: 46
    -- upvalues: u5 (copy)
    if type(p6) ~= "number" or (type(p7) ~= "table" or (type(p8) ~= "string" or type(p9) ~= "table")) then
        return "Off";
    end;

    local v10 = false;

    for _, v in p7 do
        if not v10 then
            if type(v) == "table" and v.Id == p6 then
                v10 = v.On == true;
            else
                v10 = false;
            end;
        end;
    end;

    local v11 = p9[p8];

    return not (v10 and (type(v11) == "string" and u5.Modes[v11])) and "Off" or v11;
end;

local u12 = {
    Off = "Off",
    Band = "Band from tracks",
    BandOwn = "Band + your part from tracks"
};

function u5.PanelWords(p13) -- Line: 59
    -- upvalues: u12 (copy)
    return u12[p13] or "Off";
end;

local function listOf(p14, p15, p16) -- Line: 64
    if type(p14) ~= "table" or #p14 ~= p15 then
        return false;
    end;

    for i = 1, p15 do
        if not p16(p14[i]) then
            return false;
        end;

        local _ = i;
    end;

    return true;
end;

local function positive(p17) -- Line: 75
    local v18;

    if type(p17) == "number" and (p17 == p17 and p17 > (-1 / 0)) then
        v18 = p17 < (1 / 0);
    else
        v18 = false;
    end;

    if v18 then
        v18 = p17 > 0;
    end;

    return v18;
end;

local function level(p19) -- Line: 78
    local v20;

    if type(p19) == "number" and (p19 == p19 and p19 > (-1 / 0)) then
        v20 = p19 < (1 / 0);
    else
        v20 = false;
    end;

    if v20 then
        if p19 > 0 then
            v20 = p19 <= 10;
        else
            v20 = false;
        end;
    end;

    return v20;
end;

local function whole(p21) -- Line: 81
    local v22;

    if type(p21) == "number" and (p21 == p21 and p21 > (-1 / 0)) then
        v22 = p21 < (1 / 0);
    else
        v22 = false;
    end;

    if v22 then
        if p21 == math.floor(p21) then
            v22 = p21 >= 0;
        else
            v22 = false;
        end;
    end;

    return v22;
end;

local function cloudId(p23) -- Line: 84
    local v24;

    if p23 == "" then
        v24 = true;
    elseif type(p23) == "string" then
        v24 = string.match(p23, "^%d+$") ~= nil;
    else
        v24 = false;
    end;

    return v24;
end;

local function setOf(p25) -- Line: 87
    local v26 = {};

    for _, v in type(p25) ~= "table" and {} or p25 do
        v26[v] = true;
    end;

    return v26;
end;

function u5.Unpack(u27, u28) -- Line: 106
    -- upvalues: listOf (copy), cloudId (copy), level (copy), positive (copy), whole (copy), setOf (copy)
    local u29;

    if type(u27) == "table" and (type(u27.Songs) == "table" and u28 ~= nil) then
        u29 = u27.Songs[u28];
    else
        u29 = false;
    end;

    if type(u29) ~= "table" then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 111
        -- upvalues: u27 (copy), u29 (copy), listOf (ref), cloudId (ref), level (ref), positive (ref), whole (ref), setOf (ref), u28 (copy)
        local Files = u27.Files;
        local Channels = u27.Channels;
        local Chairs = u27.Chairs;
        local Burst = u27.Burst;
        local v30 = #u27.OwnBase;
        local v31 = u29.B0 == nil and -4 or u29.B0;
        local Spb = u29.Spb;
        local v32;

        if type(Spb) == "number" and (Spb == Spb and Spb > (-1 / 0)) then
            v32 = Spb < (1 / 0);
        else
            v32 = false;
        end;

        if v32 then
            v32 = Spb > 0;
        end;

        if v32 then
            if type(v31) == "number" and (v31 == v31 and v31 > (-1 / 0)) then
                v32 = v31 < (1 / 0);
            else
                v32 = false;
            end;

            if v32 then
                local BandAt = u27.BandAt;

                if type(BandAt) == "number" and (BandAt == BandAt and BandAt > (-1 / 0)) then
                    v32 = BandAt < (1 / 0);
                else
                    v32 = false;
                end;

                if v32 then
                    v32 = BandAt > 0;
                end;

                if v32 then
                    local End = u29.End;

                    if type(End) == "number" and (End == End and End > (-1 / 0)) then
                        v32 = End < (1 / 0);
                    else
                        v32 = false;
                    end;

                    if v32 then
                        v32 = End > 0;
                    end;

                    if v32 then
                        local Sync = u29.Sync;

                        if type(Sync) == "number" and (Sync == Sync and Sync > (-1 / 0)) then
                            v32 = Sync < (1 / 0);
                        else
                            v32 = false;
                        end;

                        if v32 then
                            v32 = Sync > 0;
                        end;

                        if v32 then
                            if u29.Sync < u29.End then
                                local No = u29.No;

                                if type(No) == "number" and (No == No and No > (-1 / 0)) then
                                    v32 = No < (1 / 0);
                                else
                                    v32 = false;
                                end;

                                if v32 then
                                    if No == math.floor(No) then
                                        v32 = No >= 0;
                                    else
                                        v32 = false;
                                    end;
                                end;

                                if v32 then
                                    local Slots = u29.Slots;
                                    local v33;

                                    if type(Slots) == "number" and (Slots == Slots and Slots > (-1 / 0)) then
                                        v33 = Slots < (1 / 0);
                                    else
                                        v33 = false;
                                    end;

                                    if v33 then
                                        if Slots == math.floor(Slots) then
                                            v33 = Slots >= 0;
                                        else
                                            v33 = false;
                                        end;
                                    end;

                                    v32 = v33 and (listOf(u29.Ids, #Files, cloudId) and listOf(u29.Restore, #Channels, level)) and (listOf(u29.Own, v30, positive) and listOf(u29.Sums, #Chairs, whole) and (listOf(u27.Gain, #Chairs, positive) and listOf(u27.OwnBase, v30, positive))) and (u29.Acc == nil and true or listOf(u29.Acc, 4, positive));
                                end;
                            else
                                v32 = false;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        if not v32 then
            return nil;
        end;

        local v34 = {};

        for i, v in Channels do
            v34[v] = u29.Restore[i];
        end;

        local v35 = {
            No = u29.No,
            SecPerBeat = u29.Spb,
            B0 = v31,
            BandAt = u27.BandAt,
            EndAt = u29.End,
            Slots = u29.Slots,
            Acc = u29.Acc,
            Files = {},
            Groups = {},
            Chairs = {},
            Mix = {},
            Fx = {},
            OwnOff = setOf(u29.OwnOff),
            Out = setOf(u29.Out),
            Gain = {},
            OwnBase = {},
            Preamble = {
                From = Burst.From,
                To = Burst.To,
                DbFs = Burst.DbFs,
                PinHz = {},
                Tail = {
                    SyncAt = u29.Sync
                }
            }
        };
        local v36 = {};
        local v37 = {};

        for i, v in Files do
            local LeftHz = v.LeftHz;
            local v38;

            if type(LeftHz) == "number" and (LeftHz == LeftHz and LeftHz > (-1 / 0)) then
                v38 = LeftHz < (1 / 0);
            else
                v38 = false;
            end;

            if v38 then
                v38 = LeftHz > 0;
            end;

            if not v38 then
                return nil;
            end;

            local RightHz = v.RightHz;
            local v39;

            if type(RightHz) == "number" and (RightHz == RightHz and RightHz > (-1 / 0)) then
                v39 = RightHz < (1 / 0);
            else
                v39 = false;
            end;

            if v39 then
                v39 = RightHz > 0;
            end;

            if not v39 then
                return nil;
            end;

            local Right = v.Right;
            v36[v.Left] = { i, "Left" };
            v36[Right] = { i, "Right" };
            v35.Preamble.PinHz[i] = {
                Left = v.LeftHz,
                Right = v.RightHz
            };
            v35.Files[i] = {
                Layout = "Stereo",
                Name = v.Name,
                Part = v.Part,
                Cloud = u29.Ids[i] == "" and "" or "rbxassetid://" .. u29.Ids[i],
                Local = "rbxasset://sounds/jbs/JBS_TRS_" .. u28 .. "_" .. v.Part .. ".ogg",
                Seconds = u29.End,
                Pins = {
                    Left = v.Left,
                    Right = v.Right
                }
            };
        end;

        for i, v in u27.Sections do
            v35.Groups[i] = {
                File = v.File,
                Pin = v.Pin,
                Restore = v34[i],
                Speaker = v.Speaker,
                Members = v.Members
            };
            local v40 = v;
            local v41 = i;

            for _, v2 in v.Members do
                v37[v2] = v41;
            end;

            if not (v34[v41] and (v36[v41] and (v36[v41][1] == v40.File and (v36[v41][2] == v40.Pin and table.find(v40.Members, v40.Speaker))))) then
                return nil;
            end;
        end;

        for i, v in Chairs do
            local v42 = v37[v];
            local v43 = v36[v42 or v];

            if not (v43 and (v42 ~= nil or v34[v] ~= nil and v30 >= i)) then
                return nil;
            end;

            local Chairs2 = v35.Chairs;
            local v44 = {
                File = v43[1],
                Pin = v43[2],
                Group = v42
            };
            local v45;

            if v42 then
                v45 = nil;
            else
                v45 = v34[v];
            end;

            v44.Restore = v45;
            local v46;

            if i <= v30 then
                v46 = u29.Own[i];
            else
                v46 = nil;
            end;

            v44.OwnGain = v46;
            v44.Sum = u29.Sums[i];
            Chairs2[v] = v44;
            local OwnBase = v35.OwnBase;
            local v47 = u27.OwnBase[i];
            v35.Gain[v] = u27.Gain[i];
            OwnBase[v] = v47;
        end;

        for i, v in u29.Mix or {} do
            if not v35.Chairs[i] then
                return nil;
            end;

            local v48;

            if type(v) == "number" and (v == v and v > (-1 / 0)) then
                v48 = v < (1 / 0);
            else
                v48 = false;
            end;

            if v48 then
                v48 = v > 0;
            end;

            if not v48 then
                return nil;
            end;

            v35.Mix[i] = v;
        end;

        for i, v in u29.Fx or {} do
            if not v35.Chairs[i] or type(u27.Fx[v]) ~= "table" then
                return nil;
            end;

            v35.Fx[i] = u27.Fx[v];
        end;

        return v35;
    end);

    if success then
        return result;
    end;

    return nil;
end;

function u5.Target(u49) -- Line: 182
    if type(u49) ~= "table" or type(u49.Has) ~= "function" then
        return nil;
    end;

    if u49.Mode ~= "Band" and u49.Mode ~= "BandOwn" or (u49.Busy or (u49.InSong or (u49.Encore or (u49.LocalKind == "Practice" or u49.LocalKind == "Replay")))) then
        return nil;
    end;

    local function known(p50) -- Line: 189
        -- upvalues: u49 (copy)
        if type(p50) == "string" and u49.Has(p50) then
            return p50;
        end;

        return nil;
    end;

    local Session = u49.Session;

    if type(Session) == "table" and u49.SessionWaits then
        if Session.Featured then
            return nil;
        end;

        local SongId = Session.SongId;

        if type(SongId) == "string" and u49.Has(SongId) then
            return SongId;
        end;

        return nil;
    end;

    local Ballot = u49.Ballot;
    local v51 = (type(Ballot) ~= "table" or type(Ballot.Options) ~= "table") and {} or Ballot.Options;

    if type(Ballot) == "table" and Ballot.Winner ~= nil then
        local v52 = v51[Ballot.Winner];

        if v52 then
            local SongId = v52.SongId;

            if type(SongId) == "string" and u49.Has(SongId) then
                return SongId;
            end;

            v52 = nil;
        end;

        return v52;
    end;

    if u49.Phase ~= "Voting" then
        return nil;
    end;

    local v53 = 0;
    local v54 = 0;
    local v55 = 0;
    local v56 = nil;

    for _, v in v51 do
        local Votes = v.Votes;
        local v57;

        if type(Votes) == "number" and (Votes == Votes and Votes > (-1 / 0)) then
            v57 = Votes < (1 / 0);
        else
            v57 = false;
        end;

        local v58 = not v57 and 0 or v.Votes;
        v53 = v53 + v58;

        if v54 < v58 then
            v56 = v;
            v55 = v54;
            v54 = v58;
        elseif v55 < v58 then
            v55 = v58;
        end;
    end;

    if v56 then
        if v55 < v54 then
            v56 = v56.SongId;

            if type(v56) ~= "string" or not u49.Has(v56) then
                v56 = nil;
            end;
        else
            v56 = false;
        end;
    end;

    if not v56 then
        return nil;
    end;

    local math_max_ret = math.max(0, (u49.Players or (1 / 0)) - v53);
    local v59 = u49.LeaderAt or 0;
    local v60;

    if math_max_ret < v54 - v55 then
        v60 = true;
    elseif v59 > 0 then
        local TimeLeft = u49.TimeLeft;

        if type(TimeLeft) == "number" and (TimeLeft == TimeLeft and TimeLeft > (-1 / 0)) then
            v60 = TimeLeft < (1 / 0);
        else
            v60 = false;
        end;

        if v60 then
            v60 = u49.TimeLeft <= v59;
        end;
    else
        v60 = false;
    end;

    if v60 and (v56 == u49.Loading and true or (u49.LeaderLoads or 0) < (u49.LeaderMax or 0)) then
        return v56;
    end;

    return nil;
end;

function u5.LoadLevel(p61, p62, p63) -- Line: 230
    local v64 = type(p61) ~= "table" and {} or p61;
    local v65 = type(p63) ~= "table" and {} or p63;
    local v66 = v64.Level or "All";
    local v67 = v64.N or 0;
    local v68 = v64.Good or 0;

    if type(p62) ~= "table" then
        return {
            Level = v66,
            N = v67,
            Good = v68
        };
    end;

    if p62.Pick then
        return {
            Level = "All",
            N = 0,
            Good = 0
        };
    end;

    if v66 == "Rest" then
        return v67 + 1 >= (v65.Rest or 5) and {
            Level = "One",
            N = 0,
            Good = 0
        } or {
            Good = 0,
            Level = v66,
            N = v67 + 1
        };
    end;

    local v69 = (p62.InTime or 0) > 0;

    if not v69 and (p62.Window or 0) < (v65.Window or 4) then
        return {
            Level = v66,
            N = v67,
            Good = v68
        };
    end;

    if v69 then
        return (v66 == "All" or v68 + 1 >= 2) and {
            Level = "All",
            N = 0,
            Good = 0
        } or {
            N = 0,
            Level = v66,
            Good = v68 + 1
        };
    end;

    return v67 + 1 >= (v65.Songs or 3) and {
        N = 0,
        Good = 0,
        Level = v66 == "All" and "One" or "Rest"
    } or {
        Good = 0,
        Level = v66,
        N = v67 + 1
    };
end;

function u5.MixerOf(p70, p71, p72) -- Line: 256
    return p71 + p70.BandAt + (p72 - p70.B0) * p70.SecPerBeat;
end;

function u5.BeatOf(p73, p74, p75) -- Line: 259
    return p73.B0 + (p75 - p74 - p73.BandAt) / p73.SecPerBeat;
end;

function u5.Deadline(p76, p77, p78, p79, p80) -- Line: 265
    return math.min(p76 - (p79 or 0), p77 - (p78 or 0) - (p80 or 0));
end;

function u5.Sounding(p81, p82, p83, p84) -- Line: 271
    -- upvalues: u5 (copy)
    local v85 = p84 or u5.Rest;
    local b = p81.b;
    local d = p81.d;
    local v86;

    if type(b) == "number" and (b == b and b > (-1 / 0)) then
        v86 = b < (1 / 0);
    else
        v86 = false;
    end;

    if not v86 then
        return nil;
    end;

    local v87;

    if type(d) == "number" and (d == d and d > (-1 / 0)) then
        v87 = d < (1 / 0);
    else
        v87 = false;
    end;

    local v88;

    if p83 or p81.h ~= nil then
        v88 = v85.Kit or 0;
    else
        v88 = (v85.Note or 0) + (p81.x == nil and 0 or (v85.Mark or 0));
    end;

    return b + ((not v87 or d <= 0) and 0 or d) + (v88 + (v85.Margin or 0)) / p82;
end;

function u5.Gaps(p89, p90, p91, p92, p93) -- Line: 284
    -- upvalues: u5 (copy)
    local v94 = {};

    for _, v in p89 or {} do
        if type(v) == "table" then
            local b = v.b;
            local v95;

            if type(b) == "number" and (b == b and b > (-1 / 0)) then
                v95 = b < (1 / 0);
            else
                v95 = false;
            end;

            if v95 then
                local v96 = u5.Sounding(v, p90, p91, p92);
                local math_min_ret = math.min(v96, v.b + (p93 or (1 / 0)));
                table.insert(v94, { v.b, math_min_ret });
            end;
        end;
    end;

    table.sort(v94, function(p97, p98) -- Line: 292
        return p97[1] < p98[1];
    end);
    local v99 = 1;
    local v100 = (-1 / 0);
    local v101 = {};

    while v99 <= #v94 do
        local v102 = v94[v99][1];
        local v103 = v94[v99][2];
        v99 = v99 + 1;

        while v99 <= #v94 and v94[v99][1] <= v103 do
            v103 = math.max(v103, v94[v99][2]);
            v99 = v99 + 1;
        end;

        if v100 < v102 then
            table.insert(v101, {
                From = v100,
                To = v102
            });
            v100 = v103;
        else
            v100 = v103;
        end;
    end;

    table.insert(v101, {
        To = (1 / 0),
        From = v100
    });

    return v101;
end;

function u5.Union(p104) -- Line: 316
    local v105 = {};

    for i = 1, #p104 - 1 do
        table.insert(v105, {
            From = p104[i].To,
            To = p104[i + 1].From
        });
        local _ = i;
    end;

    return v105;
end;

function u5.UnionOf(p106) -- Line: 326
    local v107 = {};

    for _, v in p106 or {} do
        for _, v2 in v or {} do
            if type(v2) == "table" and (type(v2.From) == "number" and type(v2.To) == "number") then
                table.insert(v107, v2);
            end;
        end;
    end;

    table.sort(v107, function(p108, p109) -- Line: 335
        return p108.From < p109.From;
    end);
    local v110 = {};

    for _, v in v107 do
        local v111 = v110[#v110];

        if v111 and v.From <= v111.To then
            if v.To > v111.To then
                v111.To = v.To;
            end;
        else
            table.insert(v110, {
                From = v.From,
                To = v.To
            });
        end;
    end;

    return v110;
end;

function u5.GapsOf(p112) -- Line: 353
    local v113 = (-1 / 0);
    local v114 = {};

    for _, v in p112 or {} do
        table.insert(v114, {
            From = v113,
            To = v.From
        });
        v113 = v.To;
    end;

    table.insert(v114, {
        To = (1 / 0),
        From = v113
    });

    return v114;
end;

function u5.SoundingIn(p115, p116, p117, p118) -- Line: 364
    local v119 = 0;
    local v120;

    if type(p116) == "number" and (p116 == p116 and p116 > (-1 / 0)) then
        v120 = p116 < (1 / 0);
    else
        v120 = false;
    end;

    if v120 then
        local v121;

        if type(p117) == "number" and (p117 == p117 and p117 > (-1 / 0)) then
            v121 = p117 < (1 / 0);
        else
            v121 = false;
        end;

        if v121 then
            for i = p118 or 1, p115 and #p115 or 0 do
                local v122 = p115[i];

                if p117 <= v122.From then
                    break;
                end;

                local v123 = math.min(v122.To, p117) - math.max(v122.From, p116);
                v119 = v119 + math.max(0, v123);
                local _ = i;
            end;
        end;
    end;

    return v119;
end;

function u5.Rests(p124, p125) -- Line: 379
    local v126 = {};

    for _, v in p124 or {} do
        local v127 = v.From + (p125 or 0);

        if v127 <= v.To then
            table.insert(v126, {
                Lo = v127,
                Hi = v.To
            });
        end;
    end;

    return v126;
end;

function u5.RestAtOrBefore(p128, p129, p130) -- Line: 391
    local v131;

    if type(p129) == "number" and (p129 == p129 and p129 > (-1 / 0)) then
        v131 = p129 < (1 / 0);
    else
        v131 = false;
    end;

    if not v131 then
        return nil;
    end;

    local v132 = (type(p130) ~= "number" or p130 ~= p130) and (-1 / 0) or p130;
    local v133 = nil;

    for _, v in p128 or {} do
        local math_min_ret = math.min(v.Hi, p129);

        if math.max(v.Lo, v132) <= math_min_ret and (v133 == nil or v133 < math_min_ret) then
            v133 = math_min_ret;
        end;
    end;

    return v133;
end;

function u5.RestAtOrAfter(p134, p135, p136) -- Line: 407
    local v137;

    if type(p135) == "number" and (p135 == p135 and p135 > (-1 / 0)) then
        v137 = p135 < (1 / 0);
    else
        v137 = false;
    end;

    if not v137 then
        return nil;
    end;

    local v138 = (type(p136) ~= "number" or p136 ~= p136) and (1 / 0) or p136;
    local v139 = nil;

    for _, v in p134 or {} do
        local math_max_ret = math.max(v.Lo, p135);

        if math_max_ret <= math.min(v.Hi, v138) and (v139 == nil or math_max_ret < v139) then
            v139 = math_max_ret;
        end;
    end;

    return v139;
end;

function u5.RestAfterUpTo(p140, p141, p142) -- Line: 423
    -- upvalues: u5 (copy)
    local v143 = u5.RestAtOrBefore(p140, p142, p141);

    if v143 == nil or (type(p141) ~= "number" or v143 > p141) then
        return v143;
    end;

    return nil;
end;

function u5.RestStart(p144, p145, p146) -- Line: 433
    for _, v in p144 or {} do
        if v.Lo - 1e-9 <= p145 and p145 <= v.Hi + 1e-9 then
            local Lo = v.Lo;
            local v147 = type(p146) ~= "number" and (-1 / 0) or p146;
            local math_max_ret = math.max(Lo, v147);

            return math.min(p145, math_max_ret);
        end;
    end;

    return p145;
end;

function u5.OnsetAtOrAfter(p148, p149) -- Line: 443
    local v150 = nil;

    for _, v in p148 or {} do
        if type(v) == "table" then
            local b = v.b;
            local v151;

            if type(b) == "number" and (b == b and b > (-1 / 0)) then
                v151 = b < (1 / 0);
            else
                v151 = false;
            end;

            if v151 and (v.b >= p149 - 1e-9 and (v150 == nil or v.b < v150)) then
                v150 = v.b;
            end;
        end;
    end;

    return v150;
end;

function u5.Attacks(p152, p153) -- Line: 457
    local v154 = {};

    for _, v in p152 or {} do
        if type(v) == "table" then
            local b = v.b;
            local v155;

            if type(b) == "number" and (b == b and b > (-1 / 0)) then
                v155 = b < (1 / 0);
            else
                v155 = false;
            end;

            if v155 then
                table.insert(v154, v);
            end;
        end;
    end;

    table.sort(v154, function(p156, p157) -- Line: 464
        return p156.b < p157.b;
    end);
    local v158 = (-1 / 0);
    local v159 = (-1 / 0);
    local v160 = {};

    for _, v in v154 do
        if p153 < v.b - v158 then
            local v161 = {
                B = v.b,
                Held = math.max(0, v159 - v.b)
            };
            table.insert(v160, v161);
        end;

        v158 = v.b;
        local b = v.b;
        local d = v.d;
        local v162;

        if type(d) == "number" and (d == d and d > (-1 / 0)) then
            v162 = d < (1 / 0);
        else
            v162 = false;
        end;

        v159 = math.max(v159, b + (not v162 and 0 or v.d));
    end;

    return v160;
end;

function u5.AttackAtOrAfter(p163, p164, p165, p166) -- Line: 480
    local v167 = nil;

    for _, v in p163 or {} do
        if v.B >= p164 - 1e-9 then
            if p165 < v.B then
                v167 = v167 or v;
                break;
            end;

            if v.Held <= p166 then
                return v.B, v.Held;
            end;

            if v167 == nil or v.Held < v167.Held then
                v167 = v;
            end;
        end;
    end;

    local v168;

    if v167 then
        v168 = v167.B;
    else
        v168 = v167;
    end;

    if v167 then
        v167 = v167.Held;
    end;

    return v168, v167;
end;

function u5.WidestOnset(p169, p170, p171) -- Line: 499
    local v172 = nil;
    local v173 = (-1 / 0);
    local v174 = -1;

    for _, v in p169 or {} do
        if p171 + 1e-9 < v then
            return v172;
        end;

        if p170 - 1e-9 <= v and v174 < v - v173 then
            v174 = v - v173;
            v172 = v;
        end;

        v173 = v;
    end;

    return v172;
end;

function u5.RecordedTurns(p175, p176) -- Line: 515
    -- upvalues: TempoMap (copy)
    local v177 = {};
    local v178;

    if type(p176) == "table" then
        v178 = p176.Original;
    else
        v178 = false;
    end;

    for _, v in type(v178) == "table" and (v178.Turns or {}) or {} do
        local StartBeat = v.StartBeat;
        local EndBeat = v.EndBeat;

        if p176.QStart and p175.Tempo then
            StartBeat = TempoMap.ToClock(p175.Tempo, StartBeat);
            EndBeat = TempoMap.ToClock(p175.Tempo, EndBeat);
        end;

        table.insert(v177, {
            A = StartBeat,
            B = EndBeat,
            Chairs = v.Chairs or {}
        });
    end;

    return v177;
end;

function u5.CastWindows(p179, p180, p181, p182) -- Line: 532
    -- upvalues: u5 (copy)
    local v183 = {};

    if type(p179) ~= "table" or type(p179.Assignments) ~= "table" then
        return v183;
    end;

    for i, v in p179.Assignments do
        if type(v) == "table" and not p182.IsSealed(v) then
            local success, result = pcall(p181.TurnPlan, p179, i, v);
            local v184;

            if success and type(result) == "table" then
                v184 = i;

                for _, v2 in result.Turns or {} do
                    if v2.Roles and v2.Roles[p180] then
                        table.insert(v183, {
                            S = v2.StartBeat - (v2.Pickup and (v2.Pickup[p180] or 0) or 0),
                            E = v2.EndBeat,
                            Slot = v184
                        });
                    end;

                    local v185 = v2;

                    for i2, v3 in v2.Src or {} do
                        if v3 == p180 and i2 ~= p180 then
                            table.insert(v183, {
                                S = v185.StartBeat,
                                E = v185.EndBeat,
                                Slot = v184
                            });
                        end;
                    end;
                end;
            else
                v184 = i;
            end;

            for _, v2 in u5.RecordedTurns(p179, p179.Slots and p179.Slots[v184]) do
                if table.find(v2.Chairs, p180) then
                    table.insert(v183, {
                        S = v2.A,
                        E = v2.B,
                        Slot = v184
                    });
                end;
            end;
        end;
    end;

    table.sort(v183, function(p186, p187) -- Line: 562
        return p186.S < p187.S;
    end);

    return v183;
end;

function u5.SoloWindows(p188, p189, p190, p191) -- Line: 574
    -- upvalues: u5 (copy)
    local v192 = {};

    if type(p188) ~= "table" or type(p188.Assignments) ~= "table" then
        return v192;
    end;

    for i, v in p188.Assignments do
        if type(v) == "table" and not p191.IsSealed(v) then
            local success, result = pcall(p190.TurnPlan, p188, i, v);

            for _, v2 in success and type(result) == "table" and (result.Turns or {}) or {} do
                if v2.Roles and v2.Roles[p189] then
                    table.insert(v192, {
                        Why = "solo",
                        A = v2.StartBeat - (v2.Pickup and (v2.Pickup[p189] or 0) or 0) - 1e-6,
                        B = v2.EndBeat - 1e-6
                    });
                end;
            end;
        end;
    end;

    return u5.Merge(v192);
end;

function u5.Key(p193) -- Line: 593
    local math_round_ret = math.round(p193.b * 960);

    if type(p193.p) == "number" then
        return math_round_ret * 256 + p193.p;
    end;

    return string.format("%d:%s", math_round_ret, (tostring(p193.h)));
end;

function u5.LeftOut(p194, p195) -- Line: 601
    -- upvalues: u5 (copy)
    local v196 = {};

    for _, v in type(p194) == "table" and (p194.Slots or {}) or {} do
        for _, v2 in u5.RecordedTurns(p194, v) do
            if table.find(v2.Chairs, p195) then
                table.insert(v196, {
                    A = v2.A - 1e-6,
                    B = v2.B - 1e-6
                });
            end;
        end;
    end;

    return v196;
end;

function u5.FileEvents(p197, p198) -- Line: 614
    -- upvalues: u5 (copy)
    local v199 = {};
    local v200 = {};

    for _, v in p197 or {} do
        local b = v.b;
        local v201;

        if type(b) == "number" and (b == b and b > (-1 / 0)) then
            v201 = b < (1 / 0);
        else
            v201 = false;
        end;

        local v202 = not v201;
        local v203 = v;

        for _, v2 in p198 or {} do
            if not v202 then
                if v203.b >= v2.A then
                    v202 = v203.b < v2.B;
                else
                    v202 = false;
                end;
            end;
        end;

        if not v202 then
            table.insert(v199, v203);
            v200[u5.Key(v203)] = true;
        end;
    end;

    return v199, v200;
end;

function u5.Merge(p204) -- Line: 631
    local v205 = {};

    for _, v in p204 or {} do
        if type(v) == "table" and (type(v.A) == "number" and (type(v.B) == "number" and v.B - v.A >= 0.001)) then
            table.insert(v205, table.clone(v));
        end;
    end;

    table.sort(v205, function(p206, p207) -- Line: 638
        return p206.A < p207.A;
    end);
    local v208 = {};

    for _, v in v205 do
        local v209 = v208[#v208];

        if v209 and v.A <= v209.B + 1e-9 then
            if v.B > v209.B then
                local RampB = v.RampB;
                v209.B = v.B;
                v209.RampB = RampB;
            end;

            v209.Late = math.max(v209.Late or 0, v.Late or 0);

            if v209.Late == 0 then
                v209.Late = nil;
            end;

            v209.Why = (v209.Why == "lead" or v.Why == "lead") and "lead" or (v209.Why or v.Why);
        else
            table.insert(v208, v);
        end;
    end;

    return v208;
end;

function u5.Onsets(p210) -- Line: 661
    local v211 = {};

    for _, v in p210 or {} do
        if type(v) == "table" then
            local b = v.b;
            local v212;

            if type(b) == "number" and (b == b and b > (-1 / 0)) then
                v212 = b < (1 / 0);
            else
                v212 = false;
            end;

            if v212 then
                table.insert(v211, v.b);
            end;
        end;
    end;

    table.sort(v211);

    return v211;
end;

local function onsetIn(p213, p214, p215, p216, p217) -- Line: 674
    -- upvalues: u5 (copy)
    local v218 = (-1 / 0);
    local v219 = nil;

    for _, v in p213 or {} do
        if p215 + 1e-9 < v then
            break;
        end;

        if p214 - 1e-9 <= v and p217 < v - v218 then
            if not p216 then
                v219 = v;
                break;
            end;

            v219 = v;
        end;

        v218 = v;
    end;

    return v219 or u5.WidestOnset(p213, p214, p215);
end;

function u5.LiveIntervals(p220, p221, p222) -- Line: 697
    -- upvalues: u5 (copy), onsetIn (copy)
    local v223 = p222 or {};
    local v224 = v223.PadBeats or 0;
    local v225 = v223.LookBeats or 0;
    local v226 = v223.Need or 0;
    local v227 = type(v223.Floor) ~= "number" and (-1 / 0) or v223.Floor;
    local v228 = {};

    for _, v in p221 or {} do
        local S = v.S;
        local v229;

        if type(S) == "number" and (S == S and S > (-1 / 0)) then
            v229 = S < (1 / 0);
        else
            v229 = false;
        end;

        if v229 then
            local E = v.E;
            local v230;

            if type(E) == "number" and (E == E and E > (-1 / 0)) then
                v230 = E < (1 / 0);
            else
                v230 = false;
            end;

            if v230 and v.E > v227 then
                local v231 = v.S - v224;
                local v232 = {
                    Why = v223.Why or "solo"
                };

                if v231 < v227 then
                    v232.A = v227;
                    v232.RampA = true;
                    v232.Late = v227 - v231;
                else
                    local math_max_ret = math.max(v227, v231 - v225);
                    local v233 = u5.RestAtOrBefore(p220, v231, math_max_ret);

                    if v233 then
                        v232.A = u5.RestStart(p220, v233, math_max_ret);
                    else
                        v232.A = onsetIn(v223.Onsets, math_max_ret, v231, true, v226) or math.max(v227, v231);
                        v232.RampA = true;
                    end;
                end;

                local v234 = u5.RestAtOrAfter(p220, v.E, v.E + v225);

                if v234 then
                    v232.B = v234;
                else
                    v232.B = onsetIn(v223.Onsets, v.E, v.E + v225, false, v226) or v.E;
                    v232.RampB = true;
                end;

                if v232.B <= v232.A then
                    v232.B = v232.A + 1e-6;
                end;

                table.insert(v228, v232);
            end;
        end;
    end;

    return u5.Merge(v228);
end;

function u5.Covered(p235, p236, p237, p238) -- Line: 735
    local v239;

    if type(p238) == "number" and (p238 == p238 and p238 > (-1 / 0)) then
        v239 = p238 < (1 / 0);
    else
        v239 = false;
    end;

    if not v239 then
        return false;
    end;

    if type(p236) == "number" and p238 < p236 then
        return false;
    end;

    if type(p237) == "number" and p237 <= p238 then
        return false;
    end;

    for _, v in p235 or {} do
        if v.A <= p238 and p238 < v.B then
            return false;
        end;
    end;

    return true;
end;

function u5.ClosedAt(p240, p241, p242) -- Line: 754
    local v243 = p242 or 0;

    for _, v in p240 or {} do
        if v.A - v243 <= p241 and p241 < v.B - v243 then
            return true;
        end;
    end;

    return false;
end;

function u5.Ramp(p244, p245, p246, p247, p248) -- Line: 765
    if p244 <= p245 then
        return p247;
    end;

    if p246 <= p244 or p246 <= p245 then
        return p248;
    end;

    return p247 + (p248 - p247) * (p244 - p245) / (p246 - p245);
end;

function u5.GateAt(p249, p250, p251, p252) -- Line: 776
    -- upvalues: u5 (copy)
    local math_max_ret = math.max(p252 or 0, 1e-9);
    local v253 = 1;
    local v254 = p251 or 0;

    for _, v in p249 or {} do
        v253 = math.min(v253, u5.Gate1(v.A, v.B, p250, v254, math_max_ret));

        if v253 <= 0 then
            return 0;
        end;
    end;

    return v253;
end;

function u5.Gate1(p255, p256, p257, p258, p259) -- Line: 789
    local v260 = p258 or 0;
    local math_max_ret = math.max(p259 or 0, 1e-9);
    local v261 = p255 == (-1 / 0) and 0 or math.clamp((p255 - v260 - p257) / math_max_ret, 0, 1);
    local v262 = p256 == (1 / 0) and 0 or math.clamp((p257 - (p256 - v260 - math_max_ret)) / math_max_ret, 0, 1);

    return math.max(v261, v262);
end;

function u5.GateMin(u263, u264, u265, p266, p267) -- Line: 798
    -- upvalues: u5 (copy)
    local v268;

    if type(u264) == "number" and (u264 == u264 and u264 > (-1 / 0)) then
        v268 = u264 < (1 / 0);
    else
        v268 = false;
    end;

    if not v268 then
        return 0;
    end;

    local v269 = u265;
    local v270;

    if type(v269) == "number" and (v269 == v269 and v269 > (-1 / 0)) then
        v270 = v269 < (1 / 0);
    else
        v270 = false;
    end;

    if not v270 or u264 >= u265 then
        u265 = u264;
    end;

    local u271 = p266 or 0;
    local math_max_ret = math.max(p267 or 0, 1e-9);
    local v272 = u5.GateAt(u263, u264, u271, math_max_ret);
    local math_min_ret = math.min(v272, u5.GateAt(u263, u265, u271, math_max_ret));

    local function at(p273) -- Line: 805
        -- upvalues: u264 (copy), u265 (ref), math_min_ret (ref), u5 (ref), u263 (copy), u271 (ref), math_max_ret (ref)
        if u264 < p273 and (p273 < u265 and math_min_ret > 0) then
            math_min_ret = math.min(math_min_ret, u5.GateAt(u263, p273, u271, math_max_ret));
        end;
    end;

    for _, v in u263 or {} do
        local v274 = v.A - u271 - math_max_ret;

        if u264 < v274 and (v274 < u265 and math_min_ret > 0) then
            math_min_ret = math.min(math_min_ret, u5.GateAt(u263, v274, u271, math_max_ret));
        end;

        local v275 = v.A - u271;

        if u264 < v275 and (v275 < u265 and math_min_ret > 0) then
            math_min_ret = math.min(math_min_ret, u5.GateAt(u263, v275, u271, math_max_ret));
        end;

        local v276 = v.B - u271 - math_max_ret;

        if u264 < v276 and (v276 < u265 and math_min_ret > 0) then
            math_min_ret = math.min(math_min_ret, u5.GateAt(u263, v276, u271, math_max_ret));
        end;

        local v277 = v.B - u271;

        if u264 < v277 and (v277 < u265 and math_min_ret > 0) then
            math_min_ret = math.min(math_min_ret, u5.GateAt(u263, v277, u271, math_max_ret));
        end;
    end;

    return math_min_ret;
end;

function u5.ShutOver(p278, p279, p280, p281, p282) -- Line: 820
    local v283 = p281 or 0;
    local v284 = p282 or 0;

    for _, v in p278 or {} do
        if v.A - v283 <= p279 + 1e-9 and v.B - v283 - v284 >= p280 - 1e-9 then
            return true;
        end;
    end;

    return false;
end;

function u5.BandLevel(p285) -- Line: 832
    return (p285.Restore or 1) * (p285.Level or 1) * (p285.SoloMix or 1) * (p285.Soft and (p285.SoftLevel or 1) or 1);
end;

function u5.LevelsWhy(p286) -- Line: 842
    local Tol = p286.Tol;
    local v287;

    if type(Tol) == "number" and (Tol == Tol and Tol > (-1 / 0)) then
        v287 = Tol < (1 / 0);
    else
        v287 = false;
    end;

    local u288 = not v287 and 0.001 or p286.Tol;

    local function same(p289, p290) -- Line: 844
        -- upvalues: u288 (copy)
        local v291;

        if type(p289) == "number" and (p289 == p289 and p289 > (-1 / 0)) then
            v291 = p289 < (1 / 0);
        else
            v291 = false;
        end;

        if v291 then
            if type(p290) == "number" and (p290 == p290 and p290 > (-1 / 0)) then
                v291 = p290 < (1 / 0);
            else
                v291 = false;
            end;

            if v291 then
                v291 = math.abs(p289 - p290) <= u288 * math.abs(p290);
            end;
        end;

        return v291;
    end;

    local v292 = type(p286.Acc) ~= "table" and { 1, 1, 1, 1 } or p286.Acc;
    local BookGain = p286.BookGain;
    local v293;

    if type(BookGain) == "number" and (BookGain == BookGain and BookGain > (-1 / 0)) then
        v293 = BookGain < (1 / 0);
    else
        v293 = false;
    end;

    local v294 = not v293 and 0 or p286.BookGain;
    local v295;

    if v294 > 0 then
        local Gain = p286.Gain;

        if type(Gain) == "number" and (Gain == Gain and Gain > (-1 / 0)) then
            v295 = Gain < (1 / 0);
        else
            v295 = false;
        end;

        if v295 then
            if type(v294) == "number" and (v294 == v294 and v294 > (-1 / 0)) then
                v295 = v294 < (1 / 0);
            else
                v295 = false;
            end;

            if v295 then
                v295 = math.abs(Gain - v294) <= u288 * math.abs(v294);
            end;
        end;

        if v295 then
            local GainInst = p286.GainInst;
            local v296 = v294 * v292[1];

            if type(GainInst) == "number" and (GainInst == GainInst and GainInst > (-1 / 0)) then
                v295 = GainInst < (1 / 0);
            else
                v295 = false;
            end;

            if v295 then
                if type(v296) == "number" and (v296 == v296 and v296 > (-1 / 0)) then
                    v295 = v296 < (1 / 0);
                else
                    v295 = false;
                end;

                if v295 then
                    v295 = math.abs(GainInst - v296) <= u288 * math.abs(v296);
                end;
            end;

            if v295 then
                local Level = p286.Level;
                local v297 = v292[2];

                if type(Level) == "number" and (Level == Level and Level > (-1 / 0)) then
                    v295 = Level < (1 / 0);
                else
                    v295 = false;
                end;

                if v295 then
                    if type(v297) == "number" and (v297 == v297 and v297 > (-1 / 0)) then
                        v295 = v297 < (1 / 0);
                    else
                        v295 = false;
                    end;

                    if v295 then
                        v295 = math.abs(Level - v297) <= u288 * math.abs(v297);
                    end;
                end;

                if v295 then
                    local LevelSolo = p286.LevelSolo;
                    local v298;

                    if type(LevelSolo) == "number" and (LevelSolo == LevelSolo and LevelSolo > (-1 / 0)) then
                        v298 = LevelSolo < (1 / 0);
                    else
                        v298 = false;
                    end;

                    v295 = v298 and true and math.abs(LevelSolo - 1) <= u288 * 1;

                    if v295 then
                        local Mix = p286.Mix;
                        local v299 = p286.BookMix or 1;

                        if type(Mix) == "number" and (Mix == Mix and Mix > (-1 / 0)) then
                            v295 = Mix < (1 / 0);
                        else
                            v295 = false;
                        end;

                        if v295 then
                            if type(v299) == "number" and (v299 == v299 and v299 > (-1 / 0)) then
                                v295 = v299 < (1 / 0);
                            else
                                v295 = false;
                            end;

                            if v295 then
                                v295 = math.abs(Mix - v299) <= u288 * math.abs(v299);
                            end;
                        end;
                    end;
                end;
            end;
        end;
    else
        v295 = false;
    end;

    local Own = p286.Own;

    if v295 and Own then
        local Base = Own.Base;

        if type(Base) == "number" and (Base == Base and Base > (-1 / 0)) then
            v295 = Base < (1 / 0);
        else
            v295 = false;
        end;

        if v295 then
            if Own.Base > 0 then
                local Gain = Own.Gain;
                local v300 = Own.Base * v292[3];

                if type(Gain) == "number" and (Gain == Gain and Gain > (-1 / 0)) then
                    v295 = Gain < (1 / 0);
                else
                    v295 = false;
                end;

                if v295 then
                    if type(v300) == "number" and (v300 == v300 and v300 > (-1 / 0)) then
                        v295 = v300 < (1 / 0);
                    else
                        v295 = false;
                    end;

                    if v295 then
                        v295 = math.abs(Gain - v300) <= u288 * math.abs(v300);
                    end;
                end;

                if v295 then
                    local Level = Own.Level;
                    local v301 = v292[4];

                    if type(Level) == "number" and (Level == Level and Level > (-1 / 0)) then
                        v295 = Level < (1 / 0);
                    else
                        v295 = false;
                    end;

                    if v295 then
                        if type(v301) == "number" and (v301 == v301 and v301 > (-1 / 0)) then
                            v295 = v301 < (1 / 0);
                        else
                            v295 = false;
                        end;

                        if v295 then
                            v295 = math.abs(Level - v301) <= u288 * math.abs(v301);
                        end;
                    end;
                end;
            else
                v295 = false;
            end;
        end;
    end;

    return not v295 and "level not baked" or nil;
end;

function u5.OwnLevel(p302) -- Line: 858
    return (p302.Restore or 1) * (p302.OwnGain or 1) * (p302.OwnLevel or 1);
end;

function u5.OwnTarget(p303, p304, p305, p306, p307) -- Line: 866
    for _, v in p304 or {} do
        if v.A <= p305 and p305 < v.B then
            return 0;
        end;
    end;

    local v308 = nil;
    local v309 = false;
    local v310 = false;

    for i = p307 or 1, p303 and #p303 or 0 do
        local v311 = p303[i];
        local v312;

        if v311.B0 <= p305 and (p305 < v311.End and not v311.Lost) then
            v309 = true;

            if v308 == nil or v311.B0 > v308.B0 then
                v308 = v311;
            end;

            if v311.Route == "Own" and v311.Kind == "Chart" then
                v312 = i;
                v310 = true;
            else
                v312 = i;
            end;
        else
            v312 = i;
        end;
    end;

    if not v309 then
        return nil;
    end;

    if v308.Route == "Band" then
        return 0;
    end;

    if v310 then
        return p306.Full;
    end;

    return p306.Full * (p306.Fill or 1);
end;

function u5.OwnBandTarget(p313, p314, p315, p316) -- Line: 895
    local v317 = nil;

    for i = p316 or 1, p313 and #p313 or 0 do
        local v318 = p313[i];
        local v319;

        if v318.B0 <= p314 and (p314 < v318.End and not (v318.Lost or v317 ~= nil and v318.B0 <= v317.B0)) then
            v317 = v318;
            v319 = i;
        else
            v319 = i;
        end;
    end;

    if v317 == nil then
        return nil;
    end;

    return v317.Route ~= "Band" and 0 or p315;
end;

function u5.MissPolicy(p320, p321, p322, p323) -- Line: 912
    return type(p322) == "table" and p322[p320] and "Close" or ((p323 == false or p321 == "Close") and "Close" or "Keep");
end;

function u5.OwnDecision(p324) -- Line: 926
    if p324.Playing == false then
        return "Live", "not playing";
    end;

    if p324.FilePlays == false then
        return "Live", "file";
    end;

    if p324.Closed then
        return "Live", "closed";
    end;

    if p324.InLive then
        return "Live", "solo window";
    end;

    if p324.BeforeCover then
        return "Live", "before";
    end;

    if p324.Shut then
        return "Live", "shut";
    end;

    if (p324.Group or 0) <= 0 then
        if p324.Open then
            return "Live", "closed";
        end;

        return "Track", nil;
    end;

    if p324.BeatOn ~= true then
        return "Live", "two misses";
    end;

    if p324.Expr then
        return "Live", "expressive";
    end;

    return "Track", nil;
end;

local u325 = { { "Off", "the switch is Off", true }, { "Busy", "the track test is running", true }, { "Version", "the book is not version 2, 3 or 4", true }, { "NoSong", "no track files for this song", true }, { "Featured", "a Featured Encore", true }, { "Tempo", "its tempo differs from the files", true }, { "NoShow", "no show conductor" }, { "Stopped", "the show had stopped", true }, { "Silent", "the band is silent here (practice, a replay or the timing test)" }, { "Through", "the band is heard through the walls" }, { "Local", "a practice, preview or replay plays" }, { "NoMixer", "no mixer clock" }, { "Lead", "a soloist\'s band lead is on" }, { "NotReady", "the game\'s sounds are not loaded" }, { "NoSet", "the track files are not loaded" } };
u5.GateWords = u325;

function u5.Gates(p326) -- Line: 982
    -- upvalues: u5 (copy), u325 (copy)
    local v327 = {};
    local v328;

    if p326.Mode == "Band" then
        v328 = false;
    else
        v328 = p326.Mode ~= "BandOwn";
    end;

    v327.Off = v328;
    v327.Busy = p326.Busy == true;
    local v329;

    if p326.Version == nil then
        v329 = false;
    else
        v329 = u5.Manifests[p326.Version];
    end;

    v327.Version = not v329;
    v327.NoSong = p326.HasSong ~= true;
    local v330;

    if p326.Featured == nil then
        v330 = false;
    else
        v330 = p326.Featured ~= false;
    end;

    v327.Featured = v330;
    local v331;

    if p326.Cond == true then
        v331 = p326.SpbOk ~= true;
    else
        v331 = false;
    end;

    v327.Tempo = v331;
    v327.NoShow = p326.Cond ~= true;
    v327.Stopped = p326.Stopped == true;
    v327.Silent = p326.Silent == true;
    v327.Through = p326.Through == true;
    v327.Local = (p326.LocalKind == "Practice" or p326.LocalKind == "Replay") and true or p326.LocalKind == "Preview";
    v327.NoMixer = p326.Mixer ~= true;
    v327.Lead = (p326.Lead or 0) ~= 0 and true or (p326.LeadTarget or 0) ~= 0;
    v327.NotReady = p326.Ready ~= true;
    v327.NoSet = p326.Set ~= true;
    local v332 = {};
    local v333;

    if p326.Late then
        table.insert(v332, "too late (the count-in was already due)");
        v333 = true;
    else
        v333 = false;
    end;

    for _, v in u325 do
        if v327[v[1]] then
            table.insert(v332, v[2]);
            v333 = v333 or v[3] == true;
        end;
    end;

    local v334 = p326.Held or {};
    local v335 = v334.On == true and (v334.Busy or 0) or 0;
    local v336 = not (v333 or p326.Last) and (#v332 > 0 and true or v335 > 0);
    local v337 = {};
    local v338;

    if #v332 == 0 then
        v338 = not v336;
    else
        v338 = false;
    end;

    v337.Ok = v338;
    v337.Wait = v336;
    v337.Why = v332;

    if v335 <= 0 or (#v332 ~= 0 or v336) then
        v335 = nil;
    end;

    v337.Settling = v335;

    return v337;
end;

function u5.PredictLead(p339, p340, p341, p342) -- Line: 1019
    local v343 = (type(p342) ~= "number" or p342 <= 0) and 0.1 or p342;

    for i = 0, math.floor((p341 or 0) / v343 + 1e-9) do
        local v344 = p340 + i * v343;
        local success, result = pcall(p339, v344);

        if success and result == true then
            return v344;
        end;

        local _ = i;
    end;

    return nil;
end;

function u5.RewindIndex(p345, p346, p347, p348) -- Line: 1034
    if type(p345) ~= "table" or type(p346) ~= "number" then
        return p346;
    end;

    local v349 = p346;

    while p346 - 1 >= 1 do
        local v350 = p345[p346 - 1];

        if type(v350) ~= "table" then
            break;
        end;

        local b = v350.b;
        local v351;

        if type(b) == "number" and (b == b and b > (-1 / 0)) then
            v351 = b < (1 / 0);
        else
            v351 = false;
        end;

        if not v351 or v350.b < p347 then
            break;
        end;

        local success, result = pcall(p348, v350);

        if not success or result ~= true then
            break;
        end;

        p346 = p346 - 1;
    end;

    return math.min(p346, v349);
end;

function u5.HandBack(p352, p353, p354, p355) -- Line: 1058
    if type(p352) == "table" and type(p353) == "number" then
        local v356;

        if type(p354) == "number" and (p354 == p354 and p354 > (-1 / 0)) then
            v356 = p354 < (1 / 0);
        else
            v356 = false;
        end;

        if v356 then
            local v357 = nil;

            while p353 - 1 >= 1 do
                local v358 = p352[p353 - 1];

                if type(v358) ~= "table" then
                    break;
                end;

                local b = v358.b;
                local v359;

                if type(b) == "number" and (b == b and b > (-1 / 0)) then
                    v359 = b < (1 / 0);
                else
                    v359 = false;
                end;

                if not v359 or v358.b < p354 then
                    break;
                end;

                p353 = p353 - 1;

                if p355(v358) ~= true then
                    v357 = v357 or {};
                    v357[v358] = true;
                end;
            end;

            return p353, v357;
        end;
    end;

    return p353, nil;
end;

function u5.Drift(p360, p361) -- Line: 1079
    local v362 = type(p360) == "table" and #p360 or 0;
    local v363;

    if v362 == 0 then
        v363 = nil;
    else
        local table_clone_ret = table.clone(p360);
        table.sort(table_clone_ret);
        local math_ceil_ret = math.ceil(v362 * 0.5);
        v363 = table_clone_ret[math.clamp(math_ceil_ret, 1, v362)];
    end;

    if v363 == nil or type(p361) ~= "number" then
        return nil;
    end;

    return v363 - p361;
end;

function u5.Behind(p364, p365, p366, p367, p368) -- Line: 1090
    table.insert(p364, { p365, p366 });

    while p368 < #p364 and p367 <= p365 - p364[2][1] do
        table.remove(p364, 1);
    end;

    if #p364 < p368 or p365 - p364[1][1] < p367 then
        return nil;
    end;

    local v369 = (1 / 0);
    local v370 = (-1 / 0);

    for _, v in p364 do
        v369 = math.min(v369, v[2]);
        v370 = math.max(v370, v[2]);
    end;

    return v369, v370;
end;

function u5.Shift(p371, p372, p373, p374) -- Line: 1107
    local v375 = p371 - p373;
    local v376 = p372 - p374;

    if v375 > 0 and v376 > 0 then
        return math.min(v375, v376);
    end;

    return (v375 >= 0 or v376 >= 0) and 0 or math.max(v375, v376);
end;

function u5.CatchUp(p377, p378, p379) -- Line: 1114
    if p378 == 1 then
        if p379.From < p377 then
            return 1 + p379.By;
        end;

        return p377 >= -p379.From and 1 or 1 - p379.By;
    end;

    if p378 <= 1 then
        p377 = -p377;
    end;

    return p379.Till >= p377 and 1 or p378;
end;

function u5.Dropout(p380, p381, p382) -- Line: 1123
    local v383 = p382 and p382.For or 1;
    local v384;

    if type(p380) == "number" and (type(p381) == "number" and v383 <= p380) then
        v384 = v383 <= p381;
    else
        v384 = false;
    end;

    return v384;
end;

local function ms(p385) -- Line: 1129
    local math_round_ret = math.round(p385 * 1000);

    return (math_round_ret > 0 and "+" or "") .. tostring(math_round_ret);
end;

local function plural(p386, p387, p388) -- Line: 1134
    if p386 ~= 1 then
        p387 = p388;
    end;

    return string.format("%d %s", p386, p387);
end;

local function ascii(p389) -- Line: 1138
    local v390 = tostring(p389);
    local v391 = {};

    for i = 1, #v390 do
        local string_byte_ret = string.byte(v390, i);
        v391[i] = (string_byte_ret < 32 or string_byte_ret > 126) and "?" or string.sub(v390, i, i);
        local _ = i;
    end;

    return table.concat(v391);
end;

u5.Ascii = ascii;

function u5.ModeWords(p392) -- Line: 1152
    local v393 = p392.Mode or "Off";

    if v393 == "Off" then
        return "Off";
    end;

    if not p392.Chair then
        return v393 .. " (in the audience)";
    end;

    if p392.OnTop then
        return v393 .. " (your notes live on top of " .. p392.OnTop .. ")";
    end;

    return v393 == "Band" and "Band (your part live)" or (not p392.OwnLive and "BandOwn (your part from the track)" or "BandOwn, your part live (" .. p392.OwnLive .. ")");
end;

function u5.Moved(p394, p395) -- Line: 1170
    return not p394 and "in the audience" or "at " .. p394 .. ", your notes live" .. (not p395 and "" or " on top of " .. p395);
end;

local function loadedWords(p396) -- Line: 1179
    -- upvalues: ascii (copy)
    local v397 = {};
    local v398 = {};

    for _, v in p396.Loaded do
        local S = v.S;
        local v399;

        if type(S) == "number" and (S == S and S > (-1 / 0)) then
            v399 = S < (1 / 0);
        else
            v399 = false;
        end;

        local v400 = not v399 and "-" or string.format("%.1f", v.S);
        table.insert(v397, v400);
        local v401 = tostring(v.Part or "?");
        table.insert(v398, v401);
    end;

    local string_format = string.format;
    local table_concat_ret = table.concat(v397, "/");
    local table_concat_ret2 = table.concat(v398, " ");
    local LoadedAhead = p396.LoadedAhead;
    local v402;

    if type(LoadedAhead) == "number" and (LoadedAhead == LoadedAhead and LoadedAhead > (-1 / 0)) then
        v402 = LoadedAhead < (1 / 0);
    else
        v402 = false;
    end;

    return ascii(string_format("loaded %s s (%s)%s", table_concat_ret, table_concat_ret2, not v402 and "" or string.format(", %.1f s before the deadline", p396.LoadedAhead)));
end;

function u5.HealthText(p403) -- Line: 1197
    -- upvalues: ascii (copy), u5 (copy), loadedWords (copy), plural (copy)
    local string_format = string.format;
    local v404 = ascii(p403.Song or "?");
    local v405;

    if p403.Played then
        v405 = u5.ModeWords(p403);
    else
        v405 = p403.Mode or "Off";
    end;

    local v406 = string_format("%s, %s, %s", v404, ascii(v405), ascii(p403.Device or "?"));
    local v407;

    if type(p403.Loaded) == "table" and #p403.Loaded > 0 then
        v407 = loadedWords(p403);
    else
        v407 = nil;
    end;

    if not p403.Played then
        return v406 .. ": not used this song (" .. ascii(p403.Reason or "?") .. "); the band played live" .. (not v407 and "" or "; " .. v407) .. ".";
    end;

    local v408 = { v406 .. ": played" };
    local v409 = p403.Files or {};
    local v410 = {};

    for _, v in p403.StartLate or {} do
        local v411;

        if type(v) == "number" then
            local math_round_ret = math.round(v * 1000);
            v411 = (math_round_ret > 0 and "+" or "") .. tostring(math_round_ret);
        else
            v411 = "?";
        end;

        table.insert(v410, v411);
    end;

    local string_format2 = string.format;
    local v412 = v409.Playing or 0;
    local v413 = v409.Of or 0;
    local v414 = p403.Ahead or 0;
    local v415 = #v410 <= 0 and "" or ", start " .. table.concat(v410, "/") .. " ms";
    table.insert(v408, string_format2("%d of %d files, started %.2f s ahead%s", v412, v413, v414, v415));

    if v407 then
        table.insert(v408, v407);
    end;

    if (p403.Settling or 0) > 0 then
        table.insert(v408, string.format("held voices still settling at the start (%d)", p403.Settling));
    end;

    if (p403.Reloads or 0) > 0 then
        table.insert(v408, string.format("files loaded again while they waited (%d)", p403.Reloads));
    end;

    if p403.Channels then
        local v416 = "channels " .. ascii(p403.Channels);
        table.insert(v408, v416);
    end;

    local v417 = p403.Chairs or {};
    local v418 = {};
    local v419 = {};

    for i in p403.LiveBy or {} do
        table.insert(v418, i);
    end;

    table.sort(v418);

    for _, v in v418 do
        if (p403.LiveBy[v] or 0) > 0 then
            local string_format3 = string.format;
            local v420 = ascii(v);
            table.insert(v419, string_format3("%s %d", v420, p403.LiveBy[v]));
        end;
    end;

    local v421 = {};

    if (v417.Sections or 0) > 0 then
        table.insert(v421, plural(v417.Sections, "section", "sections"));
    end;

    if v417.Not and #v417.Not > 0 then
        local v422 = "live: " .. ascii(table.concat(v417.Not, ", "));
        table.insert(v421, v422);
    end;

    local string_format3 = string.format;
    local v423 = v417.Covered or 0;
    local v424 = v417.Of or 0;
    local v425 = #v421 <= 0 and "" or " (" .. table.concat(v421, "; ") .. ")";
    local v426 = p403.Notes or 0;
    local v427 = p403.Live or 0;
    local v428 = #v419 <= 0 and "" or " (" .. table.concat(v419, ", ") .. ")";
    table.insert(v408, string_format3("chairs from the track %d of %d%s, %d notes, %d live%s", v423, v424, v425, v426, v427, v428));

    if p403.OnTop and p403.Chair then
        local string_format4 = string.format;
        local v429 = ascii(p403.Chair);
        table.insert(v408, string_format4("your part %s: your notes live, on top of the %s track, which plays it too", v429, ascii(p403.OnTop)));
    elseif p403.Own and p403.Chair then
        local Own = p403.Own;
        local string_format4 = string.format;
        local v430 = ascii(p403.Chair);
        local v431 = Own.Chart or 0;
        local string_format_ret = string.format("%d %s", v431, v431 == 1 and "chart note" or "chart notes");
        table.insert(v408, string_format4("your part %s: %s from the track, %d closed by a miss, %d kept (horn), %d let go, fill %d, lost %d", v430, string_format_ret, Own.Closed or 0, Own.Kept or 0, Own.LetGo or 0, Own.Fill or 0, Own.Lost or 0));
    end;

    if p403.Moves and #p403.Moves > 0 then
        local v432 = "mid-song you were " .. ascii(table.concat(p403.Moves, ", then "));
        table.insert(v408, v432);
    end;

    table.insert(v408, string.format("drift max %.1f ms, snaps %d", p403.DriftMaxMs or 0, p403.Snaps or 0));

    if p403.CaughtUp and (p403.CaughtUp.N or 0) > 0 then
        local string_format4 = string.format;
        local N = p403.CaughtUp.N;
        local string_format_ret = string.format("%d %s", N, N == 1 and "time" or "times");
        local math_round_ret = math.round((p403.CaughtUp.Most or 0) * 1000);
        table.insert(v408, string_format4("files caught up %s (%d ms at most)", string_format_ret, math_round_ret));
    end;

    local v433 = p403.Fallbacks or {};
    local v434 = #v433 == 0 and "fallbacks 0" or string.format("fallbacks %d (%s)", #v433, ascii(table.concat(v433, "; ")));
    table.insert(v408, v434);

    if p403.Peak then
        table.insert(v408, ascii(p403.Peak));
    end;

    if p403.FrameP95Ms then
        table.insert(v408, string.format("frame p95 %.1f ms", p403.FrameP95Ms));
    end;

    if p403.SoundsMb then
        local string_format4 = string.format;
        local v435 = p403.SoundsMb >= 0 and "+" or "";
        local math_round_ret = math.round(p403.SoundsMb);
        table.insert(v408, string_format4("sounds %s%d MB", v435, math_round_ret));
    end;

    local Memory = p403.Memory;

    if type(Memory) == "table" then
        local Before = Memory.Before;
        local v436;

        if type(Before) == "number" and (Before == Before and Before > (-1 / 0)) then
            v436 = Before < (1 / 0);
        else
            v436 = false;
        end;

        if v436 then
            local End = Memory.End;
            local v437;

            if type(End) == "number" and (End == End and End > (-1 / 0)) then
                v437 = End < (1 / 0);
            else
                v437 = false;
            end;

            if v437 then
                local v438 = u5.MemUp(Memory);
                local string_format4 = string.format;
                local math_round_ret = math.round(Memory.End);
                local First = Memory.First;
                local v439;

                if type(First) == "number" and (First == First and First > (-1 / 0)) then
                    v439 = First < (1 / 0);
                else
                    v439 = false;
                end;

                local v440 = not v439 and "" or string.format(" (%d at the first song)", (math.round(Memory.First)));
                table.insert(v408, string_format4("memory %s%d MB in the song, now %d%s", v438 >= 0 and "+" or "", v438, math_round_ret, v440));
            end;
        end;
    end;

    local MixLevel = p403.MixLevel;

    if type(MixLevel) == "table" then
        table.insert(v408, string.format("phone mix level %d -> %d, gaps %d", MixLevel.From or 0, MixLevel.To or 0, MixLevel.Gaps or 0));
    end;

    return table.concat(v408, "; ");
end;

function u5.MemUp(p441) -- Line: 1284
    if type(p441) ~= "table" then
        return nil;
    end;

    local Before = p441.Before;
    local v442;

    if type(Before) == "number" and (Before == Before and Before > (-1 / 0)) then
        v442 = Before < (1 / 0);
    else
        v442 = false;
    end;

    if not v442 then
        return nil;
    end;

    local Mid = p441.Mid;
    local v443;

    if type(Mid) == "number" and (Mid == Mid and Mid > (-1 / 0)) then
        v443 = Mid < (1 / 0);
    else
        v443 = false;
    end;

    if not v443 then
        local End = p441.End;
        local v444;

        if type(End) == "number" and (End == End and End > (-1 / 0)) then
            v444 = End < (1 / 0);
        else
            v444 = false;
        end;

        if not v444 then
            return nil;
        end;
    end;

    local Mid2 = p441.Mid;
    local v445;

    if type(Mid2) == "number" and (Mid2 == Mid2 and Mid2 > (-1 / 0)) then
        v445 = Mid2 < (1 / 0);
    else
        v445 = false;
    end;

    local v446 = not v445 and (-1 / 0) or p441.Mid;
    local End = p441.End;
    local v447;

    if type(End) == "number" and (End == End and End > (-1 / 0)) then
        v447 = End < (1 / 0);
    else
        v447 = false;
    end;

    local v448 = math.max(v446, not v447 and (-1 / 0) or p441.End) - p441.Before;

    return math.round(v448);
end;

local function bucket(p449, p450, p451) -- Line: 1291
    local v452;

    if type(p449) == "number" and (p449 == p449 and p449 > (-1 / 0)) then
        v452 = p449 < (1 / 0);
    else
        v452 = false;
    end;

    if not v452 then
        return p451 .. "x";
    end;

    for i, v in p450 do
        if p449 < v then
            return p451 .. i - 1;
        end;
    end;

    return p451 .. #p450;
end;

function u5.LoadBucket(p453) -- Line: 1303
    local v454 = { 1, 2, 3, 5, 8 };
    local v455;

    if type(p453) == "number" and (p453 == p453 and p453 > (-1 / 0)) then
        v455 = p453 < (1 / 0);
    else
        v455 = false;
    end;

    if not v455 then
        return "lx";
    end;

    for i, v in v454 do
        if p453 < v then
            return "l" .. i - 1;
        end;
    end;

    return "l" .. #v454;
end;

function u5.MemBucket(p456) -- Line: 1307
    local v457 = { 25, 50, 100, 200 };
    local v458;

    if type(p456) == "number" and (p456 == p456 and p456 > (-1 / 0)) then
        v458 = p456 < (1 / 0);
    else
        v458 = false;
    end;

    if not v458 then
        return "mx";
    end;

    for i, v in v457 do
        if p456 < v then
            return "m" .. i - 1;
        end;
    end;

    return "m" .. #v457;
end;

u5.Faults = {
    ok = "nothing",
    L = "a file not loaded in time",
    D = "clock drift or snap",
    S = "a start or the playhead off",
    Q = "a dropout or silence",
    U = "unloaded or stopped",
    X = "checksum, tempo, level or slots differ",
    R = "a file missing, refused or of the wrong length",
    P = "sides mixed up",
    G = "loading less or resting",
    E = "an error"
};

function u5.ReportText(p459) -- Line: 1321
    -- upvalues: u5 (copy)
    local v460 = p459.Why == nil and "ok" or (not u5.Faults[p459.Why] and "E" or p459.Why);
    local v461;

    if v460 == "ok" then
        v461 = 0;
    else
        local No = p459.No;
        local v462;

        if type(No) == "number" and (No == No and No > (-1 / 0)) then
            v462 = No < (1 / 0);
        else
            v462 = false;
        end;

        if v462 then
            if No == math.floor(No) then
                v462 = No >= 0;
            else
                v462 = false;
            end;
        end;

        v461 = not v462 and 0 or math.min(p459.No, 9999);
    end;

    local string_format = string.format;
    local Files = p459.Files;
    local v463;

    if type(Files) == "number" and (Files == Files and Files > (-1 / 0)) then
        v463 = Files < (1 / 0);
    else
        v463 = false;
    end;

    if v463 then
        if Files == math.floor(Files) then
            v463 = Files >= 0;
        else
            v463 = false;
        end;
    end;

    return string_format("trk%d_f%d_%s_%s_%s", v461, not v463 and 0 or math.min(p459.Files, 9), v460, u5.LoadBucket(p459.Load), u5.MemBucket(p459.Mem));
end;

return u5;