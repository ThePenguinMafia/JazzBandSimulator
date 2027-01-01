-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local u2 = { "Left", "Right", "Center", "BackLeft", "BackRight" };

local function make(p3, p4, p5, p6, p7) -- Line: 33
    local v8 = p3.Make(p4);
    v8.Name = p5;

    if p7 then
        table.insert(p7, v8);
    end;

    v8.Parent = p6;

    return v8;
end;

local function wire(p9, p10, p11, p12, p13) -- Line: 44
    local v14 = p9.Make("Wire");
    v14.Name = "BandTrackWire";
    v14.SourceInstance = p10;
    v14.TargetInstance = p11;

    if p12 then
        v14.SourceName = p12;
    end;

    v14.Parent = p13;

    return v14;
end;

local function destroyAll(p15) -- Line: 56
    for i = #p15, 1, -1 do
        local v16 = p15[i];
        pcall(v16.Destroy, v16);
        local _ = i;
    end;
end;

local function keepAlive(p17) -- Line: 64
    local success, result = pcall(p17.Root);

    return success and (result and result:FindFirstChild("KeepAlive")) or nil;
end;

local function rootFolder(p18) -- Line: 69
    if p18.Folder == nil or p18.Folder.Parent == nil then
        local SoundService = p18.E.SoundService;
        local v19 = p18.E.Make("Folder");
        v19.Name = "JBS_Tracks";
        v19.Parent = SoundService;
        p18.Folder = v19;
    end;

    return p18.Folder;
end;

local function warnOnce(p20, p21) -- Line: 77
    if p20.Warned then
        return;
    end;

    p20.Warned = true;
    local string_gsub_ret = string.gsub(tostring(p21), "Players%.[%w_]+", "Players.Player");
    pcall(p20.E.Warn or warn, "[JBS] band tracks:", "a file\'s nodes could not be made; its chairs play live:", string_gsub_ret);
end;

function u1.AssetOf(p22, p23, p24) -- Line: 87
    local v25;

    if type(p24.Cloud) == "string" then
        v25 = p24.Cloud ~= "";
    else
        v25 = false;
    end;

    local v26;

    if type(p24.Local) == "string" then
        v26 = p24.Local ~= "";
    else
        v26 = false;
    end;

    if p22.Studio and (v26 and (p23.StudioLocal or not v25)) then
        return p24.Local;
    end;

    if v25 then
        return p24.Cloud;
    end;

    return nil;
end;

local function effects(u27, u28, u29, u30) -- Line: 98
    local u31 = {};

    if pcall(function() -- Line: 100
        -- upvalues: u30 (copy), u27 (copy), u31 (copy), u28 (copy), u29 (copy)
        for i, v in u30 do
            local v32 = u27.Make(v[1]);
            table.insert(u31, v32);
            v32.Name = string.format("%s_Fx%d_%s", u28.Name, i, u29);

            for i2, v2 in v[2] do
                v32[i2] = v2;
            end;

            v32.Parent = u28.Folder;
        end;
    end) and #u31 ~= 0 then
        for i, v in u31 do
            table.insert(u28.Group, v);

            if i > 1 then
                local v33 = u31[i - 1];
                local v34 = u31[i - 1];
                local v35 = u27.Make("Wire");
                v35.Name = "BandTrackWire";
                v35.SourceInstance = v33;
                v35.TargetInstance = v;
                v35.Parent = v34;
            end;
        end;

        return u31[1], u31[#u31];
    end;

    for i = #u31, 1, -1 do
        local v36 = u31[i];
        pcall(v36.Destroy, v36);
        local _ = i;
    end;

    return nil, nil;
end;

local function channel(p37, p38, p39, p40, p41, p42) -- Line: 125
    -- upvalues: effects (copy)
    local v43 = {
        Node = p39.Split,
        Pin = p41
    };
    local v44;

    if type(p38.Fx) == "table" then
        v44 = p38.Fx[p40] or nil;
    else
        v44 = nil;
    end;

    if v44 ~= nil then
        local v45, v46 = effects(p37, p39, p40, v44);

        if v45 then
            local Split = p39.Split;
            local Split2 = p39.Split;
            local v47 = p37.Make("Wire");
            v47.Name = "BandTrackWire";
            v47.SourceInstance = Split;
            v47.TargetInstance = v45;

            if p41 then
                v47.SourceName = p41;
            end;

            v47.Parent = Split2;

            if p42 then
                local v48 = p37.Make("Wire");
                v48.Name = "BandTrackWire";
                v48.SourceInstance = p42;
                v48.TargetInstance = v45;
                v48.Parent = v45;
                v43 = {
                    Pin = nil,
                    Node = v46
                };
            else
                v43 = {
                    Pin = nil,
                    Node = v46
                };
            end;
        else
            p39.NoFx[p40] = true;
            v43 = nil;
        end;
    end;

    local v49 = p39.Name .. "_Band_" .. p40;
    local Folder = p39.Folder;
    local Group = p39.Group;
    local v50 = p37.Make("AudioFader");
    v50.Name = v49;

    if Group then
        table.insert(Group, v50);
    end;

    v50.Parent = Folder;
    v50.Volume = 0;

    if v43 then
        local Node = v43.Node;
        local Pin = v43.Pin;
        local Node2 = v43.Node;
        local v51 = p37.Make("Wire");
        v51.Name = "BandTrackWire";
        v51.SourceInstance = Node;
        v51.TargetInstance = v50;

        if Pin then
            v51.SourceName = Pin;
        end;

        v51.Parent = Node2;
    end;

    local v52 = p38.Groups and p38.Groups[p40];
    local v53;

    if v52 then
        v53 = v52.Speaker;
    else
        v53 = p40;
    end;

    local success, result = pcall(p37.Emitter, v53);
    local v54;

    if success and result then
        local v55 = p39.Name .. "_Speaker_" .. p40;
        local Group2 = p39.Group;
        v54 = p37.Make("AudioEmitter");
        v54.Name = v55;

        if Group2 then
            table.insert(Group2, v54);
        end;

        v54.Parent = nil;
    else
        v54 = nil;
    end;

    local v56, v57;

    if v54 then
        v56, v57 = pcall(p37.CopyEmitter, result, v54);
    else
        v56 = false;
        v57 = nil;
    end;

    if v56 and v57 then
        v54.Parent = v57;
        local v58 = p37.Make("Wire");
        v58.Name = "BandTrackWire";
        v58.SourceInstance = v50;
        v58.TargetInstance = v54;
        v58.Parent = v50;
    else
        p39.NoEmitter[p40] = true;
    end;

    local Out = p39.Out;
    p39.Band[p40] = v50;
    Out[p40] = v43;
    table.insert(p39.Channels, p40);
end;

local function build(p59, p60, p61, p62) -- Line: 165
    -- upvalues: u2 (copy), channel (copy)
    local v63 = p61.Name .. "_Player";
    local Folder = p61.Folder;
    local Group = p61.Group;
    local v64 = p59.Make("AudioPlayer");
    v64.Name = v63;

    if Group then
        table.insert(Group, v64);
    end;

    v64.Parent = Folder;
    p61.Player = v64;
    v64.Looping = false;
    v64.PlaybackSpeed = 1;
    v64.Volume = 1;
    v64.TimePosition = 0;
    local v65 = p61.Name .. "_Split";
    local Folder2 = p61.Folder;
    local Group2 = p61.Group;
    local v66 = p59.Make("AudioChannelSplitter");
    v66.Name = v65;

    if Group2 then
        table.insert(Group2, v66);
    end;

    v66.Parent = Folder2;
    p61.Split = v66;
    v66.Layout = p59.Layout(p61.M.Layout);
    local v67 = p59.Make("Wire");
    v67.Name = "BandTrackWire";
    v67.SourceInstance = v64;
    v67.TargetInstance = v66;
    v67.Parent = v64;

    for _, v in u2 do
        local v68 = p61.M.Pins[v];

        if type(v68) == "string" then
            channel(p59, p60, p61, v68, v, p62);
        end;
    end;

    local v69 = p61.Name .. "_Ear";
    local Folder3 = p61.Folder;
    local Group3 = p61.Group;
    local v70 = p59.Make("AudioAnalyzer");
    v70.Name = v69;

    if Group3 then
        table.insert(Group3, v70);
    end;

    v70.Parent = Folder3;
    p61.Ear = v70;
    v70.SpectrumEnabled = false;
    local v71 = p59.Make("Wire");
    v71.Name = "BandTrackWire";
    v71.SourceInstance = v64;
    v71.TargetInstance = v70;
    v71.Parent = v64;

    if p62 then
        local v72 = p59.Make("Wire");
        v72.Name = "BandTrackWire";
        v72.SourceInstance = p62;
        v72.TargetInstance = v70;
        v72.Parent = v70;
    end;
end;

local function makeSet(p73, p74, p75) -- Line: 192
    -- upvalues: u1 (copy), build (copy)
    local E = p73.E;
    local C = p73.C;
    p73.SetN = p73.SetN + 1;
    local v76 = "Set" .. p73.SetN;

    if p73.Folder == nil or p73.Folder.Parent == nil then
        local SoundService = p73.E.SoundService;
        local v77 = p73.E.Make("Folder");
        v77.Name = "JBS_Tracks";
        v77.Parent = SoundService;
        p73.Folder = v77;
    end;

    local Folder = p73.Folder;
    local v78 = E.Make("Folder");
    v78.Name = v76;
    v78.Parent = Folder;
    local v79 = {
        Missing = 0,
        Reloads = 0,
        Since = nil,
        N = p73.SetN,
        SongId = p74,
        Song = p75,
        Folder = v78,
        Files = {},
        Queue = {}
    };
    local success, result = pcall(E.Root);
    local v80 = success and (result and result:FindFirstChild("KeepAlive")) or nil;
    local v81 = {};

    for i, v in p75.Files do
        local v82 = u1.AssetOf(E, C, v);

        if v82 then
            local v83 = {
                Player = nil,
                Split = nil,
                Ear = nil,
                Asked = nil,
                ReadyS = nil,
                Loaded = false,
                Asks = 0,
                AskedAt = (-1 / 0),
                Played = false,
                I = i,
                Name = tostring(v.Name or "File" .. i),
                Asset = v82,
                M = v,
                Folder = v78,
                Group = {},
                Band = {},
                Out = {},
                Own = {},
                Channels = {},
                NoEmitter = {},
                NoFx = {}
            };
            local success2, result2 = pcall(build, E, p75, v83, v80);

            if success2 then
                table.insert(v79.Files, v83);
                v81[i] = v83;
            else
                local Group = v83.Group;

                for i2 = #Group, 1, -1 do
                    local v84 = Group[i2];
                    pcall(v84.Destroy, v84);
                    local _ = i2;
                end;

                v79.Missing = v79.Missing + 1;

                if not p73.Warned then
                    p73.Warned = true;
                    local string_gsub_ret = string.gsub(tostring(result2), "Players%.[%w_]+", "Players.Player");
                    pcall(p73.E.Warn or warn, "[JBS] band tracks:", "a file\'s nodes could not be made; its chairs play live:", string_gsub_ret);
                end;
            end;
        else
            v79.Missing = v79.Missing + 1;
        end;
    end;

    for _, v in C.LoadOrder do
        if v81[v] then
            table.insert(v79.Queue, v81[v]);
            v81[v] = nil;
        end;
    end;

    for _, v in v79.Files do
        if v81[v.I] then
            table.insert(v79.Queue, v);
        end;
    end;

    return v79;
end;

local function drain(p85, p86) -- Line: 233
    local v87 = 0;

    while p85.Tear[1] do
        local v88 = p85.Tear[1];

        if v88.Group then
            if p86 <= v87 then
                break;
            end;

            v87 = v87 + 1;
            table.remove(p85.Tear, 1);
            local Group = v88.Group;

            for i = #Group, 1, -1 do
                local v89 = Group[i];
                pcall(v89.Destroy, v89);
                local _ = i;
            end;
        else
            table.remove(p85.Tear, 1);
            pcall(v88.Folder.Destroy, v88.Folder);
        end;
    end;

    p85.Busy = p85.Tear[1] ~= nil;
end;

local function tear(p90, p91) -- Line: 253
    if not p91 or p91.Torn then
        return;
    end;

    p91.Torn = true;

    for _, v in p91.Files do
        v.Gone = true;
        pcall(v.Player.Stop, v.Player);
    end;

    for _, v in p91.Files do
        table.insert(p90.Tear, {
            Group = v.Group
        });
    end;

    table.insert(p90.Tear, {
        Folder = p91.Folder
    });
    p90.Busy = true;

    if p90.Set == p91 then
        p90.Set = nil;
    end;

    if p90.Given == p91 then
        p90.Given = nil;
    end;
end;

local function turns(p92, p93, p94) -- Line: 276
    local v95 = 0;

    for _, v in p93.Files do
        if v.Asked and v.ReadyS == nil then
            if v.Player.IsReady == true then
                v.ReadyS = p94 - v.Asked;
                v.Loaded = true;
            elseif p94 - v.Asked < p92.C.LoadGive then
                v95 = v95 + 1;
            end;
        end;
    end;

    if p92.Level == "Rest" then
        return;
    end;

    for i, v in p93.Queue do
        if p92.C.LoadAtOnce <= v95 then
            break;
        end;

        if p92.Level == "One" and i > 1 then
            return;
        end;

        if v.Asked == nil then
            v.Asked = p94;
            p93.Since = p93.Since or p94;
            v95 = v95 + 1;
            v.Player.Asset = v.Asset;
        end;
    end;
end;

local function keepLoaded(p96, p97, p98) -- Line: 303
    for _, v in p97.Files do
        if not v.Played then
            if v.Loaded then
                if v.Player.IsReady == true then
                    v.Asks = 0;
                elseif (v.Asks <= 0 and 0.5 or math.min(10, 5 * 2 ^ (v.Asks - 1))) <= p98 - v.AskedAt then
                    v.AskedAt = p98;
                    v.Asks = v.Asks + 1;
                    p97.Reloads = p97.Reloads + 1;
                    p96.Reloads = p96.Reloads + 1;
                    v.Player.AutoLoad = false;
                    v.Player.AutoLoad = true;
                end;
            end;
        end;
    end;
end;

local function banksIn(p99) -- Line: 324
    if p99.AE == nil then
        return true;
    end;

    local v100 = p99.AE.Status and p99.AE.Status.State;

    return v100 == "Ready" and true or v100 == "Partial";
end;

function u1.New(p101, p102) -- Line: 333
    -- upvalues: u1 (copy)
    return setmetatable({
        Level = "All",
        Set = nil,
        Reloads = 0,
        Busy = false,
        SetN = 0,
        Folder = nil,
        Given = nil,
        IdleAt = nil,
        Warned = false,
        E = p101,
        C = p102,
        Tear = {}
    }, u1);
end;

function u1.Want(p103, p104, p105, p106) -- Line: 339
    -- upvalues: tear (copy), makeSet (copy)
    local Set = p103.Set;

    if p104 == nil or (type(p105) ~= "table" or type(p105.Files) ~= "table") then
        if Set then
            p103.IdleAt = p103.IdleAt or p106;

            if p106 - p103.IdleAt >= p103.C.KeepFor then
                tear(p103, Set);
            end;
        end;

        return;
    end;

    p103.IdleAt = nil;

    if Set and Set.SongId == p104 then
        return;
    end;

    tear(p103, Set);

    if not (p103.Busy or (p103.Given or p103.Level == "Rest")) then
        local E = p103.E;
        local v107;

        if E.AE == nil then
            v107 = true;
        else
            local v108 = E.AE.Status and E.AE.Status.State;
            v107 = v108 == "Ready" and true or v108 == "Partial";
        end;

        if v107 then
            p103.Set = makeSet(p103, p104, p105);
        end;
    end;
end;

function u1.Step(p109, p110) -- Line: 362
    -- upvalues: drain (copy), turns (copy), keepLoaded (copy)
    drain(p109, p109.C.Teardown);
    local Set = p109.Set;

    if Set then
        turns(p109, Set, p110);
        keepLoaded(p109, Set, p110);
    end;
end;

function u1.Take(p111, p112) -- Line: 372
    local Set = p111.Set;

    if not Set or Set.SongId ~= p112 then
        return nil;
    end;

    p111.Set = nil;
    p111.Given = Set;
    p111.IdleAt = nil;

    return Set;
end;

function u1.Drop(p113, p114) -- Line: 381
    -- upvalues: tear (copy)
    tear(p113, p114);
end;

function u1.StopAll(p115) -- Line: 386
    -- upvalues: tear (copy), drain (copy)
    tear(p115, p115.Set);
    tear(p115, p115.Given);
    drain(p115, (1 / 0));

    if p115.Folder then
        pcall(p115.Folder.Destroy, p115.Folder);
        p115.Folder = nil;
    end;

    p115.IdleAt = nil;
end;

function u1.OwnFader(p116, p117, p118, p119) -- Line: 398
    local v120 = p117.Out[p118];

    if p117.Gone or not (v120 and p119) then
        return nil;
    end;

    if p117.Own[p118] then
        return p117.Own[p118];
    end;

    local v121 = p117.Name .. "_Own_" .. p118;
    local Folder = p117.Folder;
    local Group = p117.Group;
    local v122 = p116.E.Make("AudioFader");
    v122.Name = v121;

    if Group then
        table.insert(Group, v122);
    end;

    v122.Parent = Folder;
    v122.Volume = 0;
    local Node = v120.Node;
    local Pin = v120.Pin;
    local v123 = p116.E.Make("Wire");
    v123.Name = "BandTrackWire";
    v123.SourceInstance = Node;
    v123.TargetInstance = v122;

    if Pin then
        v123.SourceName = Pin;
    end;

    v123.Parent = v122;
    local v124 = p116.E.Make("Wire");
    v124.Name = "BandTrackWire";
    v124.SourceInstance = v122;
    v124.TargetInstance = p119;
    v124.Parent = v122;
    p117.Own[p118] = v122;

    return v122;
end;

function u1.Tones(p125, p126) -- Line: 414
    -- upvalues: u2 (copy)
    if p126.Gone then
        return {};
    end;

    if p126.Tone then
        return p126.Tone;
    end;

    local E = p125.E;
    local success, result = pcall(E.Root);
    local v127 = success and (result and result:FindFirstChild("KeepAlive")) or nil;
    local v128 = {};

    for _, v in u2 do
        if type(p126.M.Pins[v]) == "string" then
            local v129 = p126.Name .. "_Tone_" .. v;
            local Folder = p126.Folder;
            local Group = p126.Group;
            local u130 = E.Make("AudioAnalyzer");
            u130.Name = v129;

            if Group then
                table.insert(Group, u130);
            end;

            u130.Parent = Folder;
            u130.SpectrumEnabled = true;
            pcall(function() -- Line: 427
                -- upvalues: u130 (copy), E (copy)
                local v131;

                if E.Large then
                    v131 = E.Large();
                else
                    v131 = Enum.AudioWindowSize.Large;
                end;

                u130.WindowSize = v131;
            end);
            local Split = p126.Split;
            local v132 = E.Make("Wire");
            v132.Name = "BandTrackWire";
            v132.SourceInstance = Split;
            v132.TargetInstance = u130;

            if v then
                v132.SourceName = v;
            end;

            v132.Parent = u130;

            if v127 then
                local v133 = E.Make("Wire");
                v133.Name = "BandTrackWire";
                v133.SourceInstance = v127;
                v133.TargetInstance = u130;
                v133.Parent = u130;
            end;

            v128[v] = u130;
        end;
    end;

    p126.Tone = v128;

    return v128;
end;

function u1.DropTones(p134, p135) -- Line: 442
    local Tone = p135.Tone;
    p135.Tone = nil;

    if not Tone or p135.Gone then
        return;
    end;

    for _, v in Tone do
        local table_find_ret = table.find(p135.Group, v);

        if table_find_ret then
            table.remove(p135.Group, table_find_ret);
        end;

        pcall(v.Destroy, v);
    end;
end;

return u1;