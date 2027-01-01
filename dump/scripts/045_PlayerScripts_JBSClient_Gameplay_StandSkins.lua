-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Progression = require(Shared.Progression);
local Chairs = require(Shared.Chairs);
local FinishRules = require(Shared.FinishRules);
local Core = script.Parent.Parent.Core;
local State = require(Core.State);
local Skins = require(Core.Skins);
local StageAnimator = require(script.Parent:WaitForChild("StageAnimator"));
local StandStars = require(script.Parent:WaitForChild("StandStars"));
local StandNeon = require(script.Parent:WaitForChild("StandNeon"));
local StandMesh = require(script.Parent:WaitForChild("StandMesh"));
local u1 = {};
local Color3_new_ret = Color3.new(0, 0, 0);
local Color3_new_ret2 = Color3.new(1, 1, 1);
local u2 = {
    Seat = "Seat",
    FrontLeg = "Frame",
    BackPost = "Frame",
    Backrest = "Trim",
    Foot = "Frame",
    Frame = "Trim",
    Front = "Frame",
    Desk = "Frame",
    LampStem = "Trim",
    BenchTop = "Trim",
    BenchCushion = "Seat",
    BenchLeg = "Frame",
    MusicDesk = "Frame",
    ThroneSeat = "Seat",
    ThronePost = "Frame",
    ThroneLeg = "Frame",
    Leg = "Frame",
    Back = "Trim"
};
local u3 = {
    Frame = 2,
    Trim = 0,
    Seat = 1
};
local u4 = {
    Backrest = 1,
    Back = 1,
    BackPost = 2,
    FrontLeg = 0,
    Leg = 0
};
local u5 = {
    Front = true,
    Backrest = true,
    Back = true,
    BenchTop = true
};

function u1.PaintWrapped(p6, p7, u8) -- Line: 45
    -- upvalues: u2 (copy), u5 (copy), Skins (copy), Color3_new_ret (copy)
    local v9 = {};
    local v10 = {};
    local v11 = {};
    local v12 = {};

    for _, v in p6 do
        local v13 = u2[v.Name];

        if v13 then
            local v14;

            if u5[v.Name] then
                v14 = v9;
            elseif v13 == "Seat" then
                v14 = v12;
            elseif v13 == "Trim" then
                v14 = v11;
            else
                v14 = v10;
            end;

            table.insert(v14, v);
        end;
    end;

    local u15 = {};

    local function add(p16, p17, p18) -- Line: 54
        -- upvalues: Skins (ref), u8 (copy), u15 (copy)
        local v19 = Skins.Paint(p16, p17, {
            Preview = u8,
            Keep = p18
        });

        if v19 then
            table.insert(u15, v19);
        end;
    end;

    local v20 = p7.Colors[1];
    local v21 = Skins.Paint(v9, {
        Material = "SmoothPlastic",
        Colors = { v20 },
        Wrap = {
            Image = p7.Wrap.Image,
            Fit = p7.Wrap.Fit or true,
            Color = p7.Wrap.Color
        }
    }, {
        Keep = false,
        Preview = u8
    });

    if v21 then
        table.insert(u15, v21);
    end;

    local v22 = Skins.Paint(v10, {
        Colors = { p7.Frame or v20 },
        Material = p7.FrameMaterial
    }, {
        Preview = u8,
        Keep = p7.FrameMaterial == nil
    });

    if v22 then
        table.insert(u15, v22);
    end;

    local v23 = Skins.Paint(v11, {
        Colors = { p7.Colors[2] or v20 },
        Material = p7.TrimMaterial
    }, {
        Preview = u8,
        Keep = p7.TrimMaterial == nil
    });

    if v23 then
        table.insert(u15, v23);
    end;

    local v24 = {
        Colors = { p7.Seat or "#" .. Color3.fromHex(v20):Lerp(Color3_new_ret, 0.45):ToHex() }
    };
    local v25 = Skins.Paint(v12, v24, {
        Keep = true,
        Preview = u8
    });

    if v25 then
        table.insert(u15, v25);
    end;

    return u15;
end;

local u26 = nil;

function u1.Paint(p27, p28, p29) -- Line: 74
    -- upvalues: StandMesh (copy), u26 (ref), Skins (copy)
    if not (p28 and (p28.Kind == "Stand" and (p28.Colors and p28.Colors[1]))) then
        return nil;
    end;

    local v30 = StandMesh.Compose(p27, p28, p29, u26);
    local v31;

    if v30 then
        v31 = v30[#v30];
    else
        v31 = v30;
    end;

    if v31 and (p28.Aura and not p29) then
        for _, v in p27 do
            if v.Name == "Front" or v.Name == "Backrest" then
                for _, v2 in Skins.Aura(v, v.Name == "Front" and "Stand" or "Chair", {
                    Color = p28.Color
                }) do
                    table.insert(v31.Extra, v2);
                end;
            end;
        end;
    end;

    return v30;
end;

u26 = function(p32, p33, p34) -- Line: 93, Name: paintParts
    -- upvalues: u1 (copy), u2 (copy), u4 (copy), u3 (copy), Skins (copy), StandStars (copy), StandNeon (copy), Color3_new_ret (copy)
    if p33.Wrap then
        return u1.PaintWrapped(p32, p33, p34);
    end;

    local v35 = {};
    local v36 = {};
    local v37 = {};
    local v38 = {};
    local v39 = nil;

    for _, v in p32 do
        local v40 = u2[v.Name];

        if v40 then
            v36[v] = u4[v.Name] or u3[v40];

            if v40 == "Seat" and not p33.Effect then
                table.insert(v35, v);
            else
                table.insert(v37, v);

                if v40 == "Trim" then
                    v38[v] = true;
                end;
            end;

            if not (v39 and (v.Name ~= "Front" and v.Name ~= "Backrest")) then
                v39 = v;
            end;
        end;
    end;

    local v41 = {};
    local Paint = Skins.Paint;
    local v42 = {
        Keep = false,
        Preview = p34,
        Host = v39
    };

    if not (p33.Colors[2] or p33.Effect) then
        v38 = nil;
    end;

    v42.Second = v38;
    v42.Lava = v36;
    local v43 = Paint(v37, p33, v42);

    if v43 then
        table.insert(v41, v43);

        if p33.Effect == "Stardust" then
            StandStars.Adorn(v43, v37);
            Skins.Refresh(v43);
        elseif p33.Effect == "Neon" then
            StandNeon.Adorn(v43, v37);
            Skins.Refresh(v43);
        end;
    end;

    if #v35 > 0 then
        local v44 = Color3.fromHex(p33.Colors[1]):Lerp(Color3_new_ret, 0.45);
        local v45 = Skins.Paint(v35, {
            Colors = { v44:ToHex() }
        }, {
            Keep = true,
            Preview = p34
        });

        if v45 then
            table.insert(v41, v45);
        end;
    end;

    return v41;
end;

function u1.Unpaint(p46) -- Line: 138
    -- upvalues: Skins (copy)
    for _, v in p46 or {} do
        Skins.Clear(v);
    end;
end;

local function tintArt(p47, p48) -- Line: 145
    -- upvalues: Color3_new_ret2 (copy)
    if p48.Wrap or p48.Mesh then
        local v49 = {};

        for _, descendant in p47:GetDescendants() do
            if descendant:IsA("SurfaceGui") and (descendant.Name == "Art" or descendant.Name == "BackArt") and descendant.Enabled then
                table.insert(v49, { descendant, "Enabled", true });
                descendant.Enabled = false;
            end;
        end;

        return v49;
    end;

    local Color3_fromHex_ret = Color3.fromHex(p48.Colors[2] or p48.Colors[1]);

    if p48.Effect == "Rainbow" then
        Color3_fromHex_ret = Color3.fromRGB(246, 240, 255);
    end;

    local _, _, v50 = Color3_fromHex_ret:ToHSV();

    if v50 < 0.6 then
        Color3_fromHex_ret = Color3_fromHex_ret:Lerp(Color3_new_ret2, 0.35);
    end;

    local v51 = {};

    for _, descendant in p47:GetDescendants() do
        if descendant:IsA("SurfaceGui") and (descendant.Name == "Art" or descendant.Name == "BackArt") then
            for _, descendant2 in descendant:GetDescendants() do
                local v52 = descendant2:IsA("TextLabel") and "TextColor3" or (descendant2:IsA("Frame") and descendant2.BackgroundTransparency < 1 and "BackgroundColor3" or nil);

                if v52 then
                    local v53 = descendant2[v52];

                    if v53.R > 0.6 and (v53.G > 0.5 and v53.R - v53.B > 0.15) then
                        table.insert(v51, { descendant2, v52, v53 });
                        descendant2[v52] = Color3_fromHex_ret;
                    end;
                end;
            end;
        end;
    end;

    return v51;
end;

local u54 = {};

local function stageChild(p55, p56) -- Line: 187
    local JazzClub = workspace:FindFirstChild("JazzClub");

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Stage");
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild(p55);
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild(p56);
    end;

    return JazzClub;
end;

local function partsOf(p57, p58, p59) -- Line: 195
    -- upvalues: u2 (copy), StandMesh (copy)
    if p57 then
        for _, descendant in p57:GetDescendants() do
            if descendant:IsA("BasePart") and (u2[descendant.Name] and (p59 == nil or p59(descendant.Name))) and descendant:GetAttribute(StandMesh.Attr) ~= true then
                table.insert(p58, descendant);
            end;
        end;
    end;

    return p58;
end;

local function clearStand(p60) -- Line: 206
    -- upvalues: u1 (copy)
    local Stand = p60.Stand;
    p60.Stand = nil;

    if Stand then
        u1.Unpaint(Stand.Handles);

        for i = #Stand.Art, 1, -1 do
            local v61 = Stand.Art[i];
            v61[1][v61[2]] = v61[3];
            local _ = i;
        end;
    end;
end;

local function clearFloor(p62) -- Line: 218
    -- upvalues: Skins (copy)
    local Floor = p62.Floor;
    p62.Floor = nil;

    if Floor then
        Skins.Clear(Floor.Handle);
    end;
end;

local function look(p63, p64, p65) -- Line: 226
    -- upvalues: Progression (copy)
    if p63 then
        p63 = p63:GetAttribute(p64);
    end;

    local v66;

    if type(p63) == "string" then
        v66 = Progression.CosmeticById[p63];
    else
        v66 = false;
    end;

    if v66 and (v66.Kind == p65 and (p63 ~= Progression.DefaultLook[p65] and (v66.Colors and v66.Colors[1]))) then
        return v66;
    end;

    return nil;
end;

local function syncChair(p67, p68) -- Line: 235
    -- upvalues: u54 (copy), Progression (copy), StageAnimator (copy), Skins (copy), clearStand (copy), partsOf (copy), FinishRules (copy), u1 (copy), tintArt (copy), StandStars (copy), StandNeon (copy)
    local v69 = u54[p67];

    if not v69 then
        v69 = {};
        u54[p67] = v69;
    end;

    local v70;

    if p68 then
        v70 = p68:GetAttribute("JBS_Stand");
    else
        v70 = p68;
    end;

    local v71;

    if type(v70) == "string" then
        v71 = Progression.CosmeticById[v70];
    else
        v71 = false;
    end;

    if not (v71 and (v71.Kind == "Stand" and (v70 ~= Progression.DefaultLook.Stand and (v71.Colors and v71.Colors[1])))) then
        v71 = nil;
    end;

    if p68 then
        p68 = p68:GetAttribute("JBS_Finish");
    end;

    local v72;

    if type(p68) == "string" then
        v72 = Progression.CosmeticById[p68];
    else
        v72 = false;
    end;

    if not (v72 and (v72.Kind == "Finish" and (p68 ~= Progression.DefaultLook.Finish and (v72.Colors and v72.Colors[1])))) then
        v72 = nil;
    end;

    local Stand = v69.Stand;
    local Floor = v69.Floor;
    local v73;

    if Floor == nil then
        v73 = false;
    else
        v73 = not v72 or (Floor.Id ~= v72.Id and true or Floor.Model ~= StageAnimator.FloorModel(p67));
    end;

    if v71 or Stand then
        local v74 = "Chair_" .. p67;
        local JazzClub = workspace:FindFirstChild("JazzClub");

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("Stage");
        end;

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("Chairs");
        end;

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild(v74);
        end;

        local v75 = "Stand_" .. p67;
        local JazzClub2 = workspace:FindFirstChild("JazzClub");

        if JazzClub2 then
            JazzClub2 = JazzClub2:FindFirstChild("Stage");
        end;

        if JazzClub2 then
            JazzClub2 = JazzClub2:FindFirstChild("MusicStands");
        end;

        if JazzClub2 then
            JazzClub2 = JazzClub2:FindFirstChild(v75);
        end;

        local v76;

        if JazzClub then
            v76 = nil;
        else
            v76 = StageAnimator.FloorModel(p67);
        end;

        local v77 = (JazzClub and (#JazzClub:GetChildren() or 0) or 0) + (JazzClub2 and (#JazzClub2:GetChildren() or 0) or 0);

        if Stand and not (v71 and (Stand.Id == v71.Id and (Stand.Chair == JazzClub and (Stand.Desk == JazzClub2 and (Stand.FloorM == v76 and Stand.N == v77))))) then
            if v73 and Floor.Seq > Stand.Seq then
                local Floor2 = v69.Floor;
                v69.Floor = nil;

                if Floor2 then
                    Skins.Clear(Floor2.Handle);
                end;
            end;

            clearStand(v69);
            Stand = nil;
        end;

        if v71 and not Stand then
            local v78 = partsOf(JazzClub2, (partsOf(JazzClub, (partsOf(v76, {}, FinishRules.IsChair)))));
            local v79 = u1.Paint(v78, v71, false);
            local v80 = not JazzClub2 and {} or tintArt(JazzClub2, v71);

            if JazzClub2 and (v71.Effect == "Stardust" and v79) then
                StandStars.Sky(JazzClub2, v79[1], v80);
            elseif JazzClub2 and (v71.Effect == "Neon" and v79) then
                StandNeon.Panels(JazzClub2, v79[1], v80);
            end;

            v69.Seq = (v69.Seq or 0) + 1;
            v69.Stand = {
                Id = v71.Id,
                Chair = JazzClub,
                Desk = JazzClub2,
                FloorM = v76,
                N = v77,
                Handles = v79 or {},
                Art = v80,
                Seq = v69.Seq
            };
        end;
    end;

    local Floor2 = v69.Floor;

    if v72 or Floor2 then
        local v81 = StageAnimator.FloorModel(p67);

        if Floor2 and not (v72 and (Floor2.Id == v72.Id and Floor2.Model == v81)) then
            local Floor3 = v69.Floor;
            v69.Floor = nil;

            if Floor3 then
                Skins.Clear(Floor3.Handle);
                Floor2 = nil;
            else
                Floor2 = nil;
            end;
        end;

        if v72 and (v81 and not Floor2) then
            local PrimaryPart = v81.PrimaryPart;
            v69.Seq = (v69.Seq or 0) + 1;
            v69.Floor = {
                Id = v72.Id,
                Model = v81,
                Handle = Skins.PaintFinish(v81, v72, {
                    Host = PrimaryPart
                }),
                Seq = v69.Seq
            };
        end;
    end;
end;

local function sync() -- Line: 292
    -- upvalues: State (copy), Chairs (copy), Players (copy), u54 (copy), syncChair (copy), StageAnimator (copy)
    local Current = State.Current;
    local v82 = Current and (Current.Band and Current.Band.Roster) or {};

    for _, v in Chairs.List do
        local v83 = v82[v.Id];
        local v84 = v83 and (v83.UserId and Players:GetPlayerByUserId(v83.UserId)) or nil;

        if v84 or u54[v.Id] then
            syncChair(v.Id, v84);
        end;
    end;

    StageAnimator.RefreshFinishes();
end;

u1.Sync = sync;

function u1.Start() -- Line: 306
    -- upvalues: State (copy), sync (copy), Players (copy)
    State.Changed:Connect(function() -- Line: 307
        -- upvalues: sync (ref)
        pcall(sync);
    end);

    local function watch(p85) -- Line: 310
        -- upvalues: sync (ref)
        for _, v in { "JBS_Stand", "JBS_Finish" } do
            p85:GetAttributeChangedSignal(v):Connect(function() -- Line: 312
                -- upvalues: sync (ref)
                pcall(sync);
            end);
        end;
    end;

    Players.PlayerAdded:Connect(watch);

    for _, v in Players:GetPlayers() do
        watch(v);
    end;

    task.spawn(function() -- Line: 321
        -- upvalues: sync (ref)
        while true do
            local success, result = pcall(sync);

            if not success then
                warn("[JBS] stand skins:", result);
            end;

            task.wait(1);
        end;
    end);
end;

function u1.DevState() -- Line: 333
    -- upvalues: u54 (copy)
    local v86 = {};

    for i, v in u54 do
        if v.Stand or v.Floor then
            local v87 = v;
            local v88 = nil;

            for _, v2 in v.Stand and (v.Stand.Handles or {}) or {} do
                if v2.Mesh == "Stand" then
                    v88 = v2.Sides;
                end;
            end;

            local v89 = {};
            v89.Stand = v87.Stand and v87.Stand.Id;
            local Stand = v87.Stand;
            v89.Art = Stand and #v87.Stand.Art or Stand;
            v89.Finish = v87.Floor and v87.Floor.Id;
            v89.Mesh = v88;
            v86[i] = v89;
        end;
    end;

    return v86;
end;

return u1;