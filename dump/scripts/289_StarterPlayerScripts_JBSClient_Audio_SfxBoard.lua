-- Decompiled with Potassium's decompiler.

local u1 = {
    Folder = "JBS_SoundEffects",
    Aliases = {
        React = { { "Snap", 1.12, 0.75, 0 } },
        Open = { { "Hover", 0.75, 0.9, 0 }, { "Hover", 1, 0.4, 0.06 } },
        Coin = { { "Hover", 1, 0.8, 0 }, { "Hover", 1.335, 0.7, 0.07 } },
        Reveal = { { "Reserve", 0.75, 0.8, 0 } },
        Fanfare = { { "SoloAlert", 1, 0.75, 0 }, { "GradeReveal", 1, 0.6, 0.22 } },
        Shutter = { { "Click", 1.6, 0.8, 0 }, { "Snap", 0.8, 0.7, 0.05 } },
        Grade = { { "GradeReveal", 1, 0.85, 0 } },
        GradeHigh = { { "GradeReveal", 1, 0.95, 0 }, { "LevelUp", 1, 0.4, 0.3 } },
        Mastery = { { "MasteryMilestone", 1, 0.85, 0 } },
        HitPerfect = { { "Tick", 1.19, 0.3, 0 } },
        HitGreat = { { "Tick", 0.94, 0.2, 0 } },
        Combo = { { "Confirm", 1.122, 0.5, 0 } },
        ComboBig = { { "Confirm", 1.122, 0.55, 0 }, { "LevelUp", 1.122, 0.3, 0.1 } },
        SoloCue = { { "SoloAlert", 1, 0.8, 0 } },
        MetroHigh = { { "Claves", 1.26, 1, 0 } },
        MetroLow = { { "Claves", 1, 0.7, 0 } }
    },
    Effects = {
        { "Click", "Menus", "A button is pressed." },
        { "Hover", "Menus", "The pointer moves onto a button." },
        { "Open", "Menus", "A panel or a toast opens." },
        { "Tick", "Menus", "Small ticks: hints, toasts, tabs, timers and countdowns." },
        { "Confirm", "Menus", "Something is confirmed (settings, the coach, the world)." },
        { "Miss", "Menus", "An error toast." },
        { "Reserve", "Menus", "A chair is reserved for the next song." },
        { "Vote", "Menus", "A song vote is cast." },
        { "Purchase", "Menus", "Something is bought." },
        { "Coin", "Menus", "A tip or a diner order." },
        { "Shutter", "Menus", "A photo booth photo." },
        { "React", "Menus", "An audience reaction." },
        { "LevelUp", "Rewards", "A level up or a reward toast." },
        { "Mastery", "Rewards", "An instrument mastery level up." },
        { "GradeReveal", "Rewards", "The results grade appears (under 90% accuracy)." },
        { "GradeHigh", "Rewards", "The results grade appears (90% and better)." },
        { "Fanfare", "Rewards", "A song pick or a result fanfare." },
        { "Reveal", "Rewards", "An encore is announced." },
        { "SoloAlert", "Gameplay", "A solo alert toast and the lobby\'s solo notice." },
        { "SoloCue", "Gameplay", "Your solo is next (on a bar line)." },
        { "HitPerfect", "Gameplay", "A Perfect hit (Settings: Hit sounds)." },
        { "HitGreat", "Gameplay", "A Great hit (Settings: Hit sounds)." },
        { "Combo", "Gameplay", "A 25 or 50 note combo." },
        { "ComboBig", "Gameplay", "A 100+ note combo." },
        { "MetroHigh", "Gameplay", "Practice metronome: the first beat of a bar." },
        { "MetroLow", "Gameplay", "Practice metronome: the other beats." },
        { "BrassFlub", "Gameplay", "A brass player misses a note." },
        { "Applause for song end", "Crowd", "The crowd applauds at the end of a song." },
        { "Applause for Perfect solo\'s", "Crowd", "The crowd applauds a solo rated Perfect." },
        { "Applause for Great solo\'s", "Crowd", "The crowd applauds a solo rated Great." },
        { "Applause for Ok solo\'s", "Crowd", "The crowd applauds a solo rated Ok." },
        { "Applause for Rough solo\'s", "Crowd", "The crowd claps for a solo rated Rough." },
        { "Whistle", "Crowd", "A whistle from the crowd during applause." }
    },
    Owner = {
        Vote = { "rbxassetid://9126161628", 0.5 },
        ["Applause for song end"] = {
            "rbxassetid://1425780550",
            0.5,
            Head = 0.82
        },
        ["Applause for Perfect solo\'s"] = {
            "rbxassetid://95683220257420",
            0.5,
            0.0085,
            Head = 0
        },
        ["Applause for Great solo\'s"] = {
            "rbxassetid://9114683094",
            0.5,
            0.008,
            Head = 0.074
        },
        ["Applause for Ok solo\'s"] = {
            "rbxassetid://9113137785",
            0.5,
            0.009,
            Head = 0.373
        },
        ["Applause for Rough solo\'s"] = {
            "rbxassetid://9114762281",
            0.5,
            0.004,
            Head = 0.095
        }
    }
};

function u1.Lift(p2, p3) -- Line: 103
    -- upvalues: u1 (copy)
    local v4 = u1.Owner[p2];

    return p3 / (v4 and v4[3] or u1.Owner["Applause for Perfect solo\'s"][3]);
end;

function u1.Head(p5, p6) -- Line: 109
    -- upvalues: u1 (copy)
    local v7 = u1.Owner[p5];

    return not (v7 and (v7.Head and (p6.SoundId == v7[1] and not p6.PlaybackRegionsEnabled))) and 0 or v7.Head;
end;

function u1.Applause(p8) -- Line: 115
    return p8 == "End" and "Applause for song end" or "Applause for " .. tostring(p8) .. " solo\'s";
end;

local ContentProvider = game:GetService("ContentProvider");
local u9 = nil;
local u10 = {};

function u1.Key(p11) -- Line: 123
    return string.gsub(string.lower(p11), "[^%w]", "");
end;

local function swapped(p12) -- Line: 129
    local Attribute = p12:GetAttribute("Original");
    local v13;

    if p12.SoundId == "" then
        v13 = false;
    else
        v13 = type(Attribute) ~= "string" and true or p12.SoundId ~= Attribute;
    end;

    return v13;
end;

local function index() -- Line: 134
    -- upvalues: u10 (copy), u9 (ref)
    table.clear(u10);

    if u9 then
        for _, descendant in u9:GetDescendants() do
            if descendant:IsA("Sound") then
                u10[string.gsub(string.lower(descendant.Name), "[^%w]", "")] = descendant;
            end;
        end;
    end;
end;

function u1.Start() -- Line: 147
    -- upvalues: u1 (copy), u9 (ref), index (copy), u10 (copy)
    task.spawn(function() -- Line: 148
        -- upvalues: u1 (ref), u9 (ref), index (ref), u10 (ref)
        local u14 = workspace:FindFirstChild(u1.Folder) or workspace:WaitForChild(u1.Folder, 30);

        if not u14 then
            return;
        end;

        u9 = u14;
        index();
        u14.DescendantAdded:Connect(function(p15) -- Line: 155
            -- upvalues: u10 (ref)
            if p15:IsA("Sound") then
                u10[string.gsub(string.lower(p15.Name), "[^%w]", "")] = p15;
            end;
        end);
        u14.DescendantRemoving:Connect(function(p16) -- Line: 160
            -- upvalues: u10 (ref), index (ref)
            if p16:IsA("Sound") and u10[string.gsub(string.lower(p16.Name), "[^%w]", "")] == p16 then
                u10[string.gsub(string.lower(p16.Name), "[^%w]", "")] = nil;
                task.defer(index);
            end;
        end);
        u14.AncestryChanged:Connect(function() -- Line: 166
            -- upvalues: u14 (copy), u9 (ref), u10 (ref)
            if not u14:IsDescendantOf(workspace) then
                u9 = nil;
                table.clear(u10);
            end;
        end);
    end);
end;

local u17 = false;

function u1.Preload() -- Line: 178
    -- upvalues: u17 (ref), u9 (ref), u10 (copy), ContentProvider (copy)
    if u17 then
        return;
    end;

    u17 = true;
    task.spawn(function() -- Line: 183
        -- upvalues: u9 (ref), u10 (ref), ContentProvider (ref)
        local os_clock_ret = os.clock();

        while not u9 and os.clock() - os_clock_ret < 30 do
            task.wait(0.2);
        end;

        local u18 = {};

        for _, v in u10 do
            local Attribute = v:GetAttribute("Original");
            local v19;

            if v.SoundId == "" then
                v19 = false;
            else
                v19 = type(Attribute) ~= "string" and true or v.SoundId ~= Attribute;
            end;

            if v19 then
                table.insert(u18, v);
            end;
        end;

        pcall(function() -- Line: 194
            -- upvalues: ContentProvider (ref), u18 (copy)
            ContentProvider:PreloadAsync(u18);
        end);
    end);
end;

local u20 = nil;

local function sliceHit(p21) -- Line: 204
    -- upvalues: u20 (ref)
    if not p21.PlaybackRegionsEnabled then
        return nil;
    end;

    if not u20 then
        u20 = { { "Claves", 154.39 } };
        local success, result = pcall(function() -- Line: 210
            -- upvalues: u20 (ref)
            local Shared = game:GetService("ReplicatedStorage").JBS.Shared;
            local UI = require(Shared.InstrumentFiles).Files.UI;
            local Offset = require(Shared.BankPacks).Banks.Perc.Offset;

            for i, v in require(Shared.SampleBanks).Instruments.UI.Hits do
                table.insert(u20, { i, v.Start - UI.Offset + Offset });
            end;
        end);

        if not success then
            warn("[JBS] sound board slices not found:", result);
        end;
    end;

    for _, v in u20 do
        if math.abs(v[2] - p21.PlaybackRegion.Min) < 0.004 then
            return v[1];
        end;
    end;

    return nil;
end;

function u1.Lookup(p22) -- Line: 232
    -- upvalues: u9 (ref), u10 (copy), u1 (copy), sliceHit (copy)
    if not u9 then
        return "Bank", nil, 1;
    end;

    local v23 = u10[string.gsub(string.lower(p22), "[^%w]", "")];

    if not (v23 and (v23.Parent and v23.SoundId ~= "")) then
        return "Off", nil, 0;
    end;

    local math_clamp_ret = math.clamp(v23.Volume, 0, 4);
    local Attribute = v23:GetAttribute("Original");
    local v24;

    if v23.SoundId == "" then
        v24 = false;
    else
        v24 = type(Attribute) ~= "string" and true or v23.SoundId ~= Attribute;
    end;

    if v24 then
        return "Swap", v23, math_clamp_ret;
    end;

    local v25 = u1.Aliases[p22];
    local v26 = sliceHit(v23);
    local v27 = "Bank";

    if v26 then
        if v25 then
            p22 = v25[1][1];
        end;

        if v26 ~= p22 then
            return v27, v23, math_clamp_ret, v26;
        end;
    end;

    return v27, v23, math_clamp_ret, nil;
end;

function u1.DevState() -- Line: 250
    -- upvalues: u10 (copy), u9 (ref)
    local v28 = 0;

    for _ in u10 do
        v28 = v28 + 1;
    end;

    return {
        Found = u9 ~= nil,
        Sounds = v28
    };
end;

return u1;