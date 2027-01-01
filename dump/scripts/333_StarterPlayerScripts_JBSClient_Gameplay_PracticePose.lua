-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Chairs = require(Shared.Chairs);
local Progression = require(Shared.Progression);
local PracticeSeat = require(Shared.PracticeSeat);
local Core = script.Parent.Parent.Core;
local State = require(Core.State);
local Skins = require(Core.Skins);
local StageAnimator = require(script.Parent:WaitForChild("StageAnimator"));
local HideModel = require(script.Parent:WaitForChild("HideModel"));
local Rig = require(script.Parent:WaitForChild("Anim"):WaitForChild("Rig"));
local u1 = PracticeSeat.FLOOR or {
    DRUMS = true,
    PIANO = true
};
local u2 = PracticeSeat.CHAIR_MODEL or "PracticeChair";
local u3 = {};
local u4 = { "JBS_PracticeRoom", "JBS_PracticeChair", "JBS_PracticeInst" };
local v5 = {};

for _, v in PracticeSeat.STAND_PARTS or { "StandPole", "StandFoot", "StandDesk", "StandLedge", "Sheet" } do
    u3[v] = true;
end;

local u6 = {
    Stick = true,
    BrushHandle = true,
    BrushWires = true,
    Mallet = true,
    MalletHead = true
};
local u7 = {};
local u8 = {};
local u9 = {};
local u10 = {};
local u11 = {};
local u12 = nil;

local function warnOnce(p13, p14) -- Line: 67
    -- upvalues: u11 (copy)
    local v15 = p13 .. ":" .. tostring(p14);

    if not u11[v15] then
        u11[v15] = true;
        warn("[JBS] practice pose " .. p13 .. ":", p14);
    end;
end;

local function localFolder() -- Line: 75
    -- upvalues: u12 (ref)
    if u12 and u12.Parent then
        return u12;
    end;

    u12 = Instance.new("Folder");
    u12.Name = "JBS_PracticeLocal";
    u12.Parent = workspace;

    return u12;
end;

local function roomModel(p16) -- Line: 85
    local JazzClub = workspace:FindFirstChild("JazzClub");

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("PracticeRooms");
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Room" .. tostring(p16));
    end;

    return JazzClub;
end;

local function stageChild(p17, p18) -- Line: 91
    local JazzClub = workspace:FindFirstChild("JazzClub");

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Stage");
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild(p17);
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild(p18);
    end;

    return JazzClub;
end;

local function templateOf(p19) -- Line: 98
    -- upvalues: ReplicatedStorage (copy)
    local JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("Instruments");
    end;

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild(p19);
    end;

    return JBSAssets;
end;

local function inRoster(p20) -- Line: 104
    -- upvalues: State (copy)
    local Current = State.Current;

    if Current then
        if type(Current.Band) == "table" then
            Current = Current.Band.Roster;
        else
            Current = false;
        end;
    end;

    for _, v in type(Current) == "table" and Current and Current or {} do
        if type(v) == "table" and v.UserId == p20.UserId then
            return true;
        end;
    end;

    return false;
end;

local function finishOf(p21) -- Line: 116
    -- upvalues: Progression (copy)
    local Attribute = p21:GetAttribute("JBS_Finish");
    local v22;

    if type(Attribute) == "string" then
        v22 = Progression.CosmeticById[Attribute] or nil;
    else
        v22 = nil;
    end;

    if v22 and (v22.Kind == "Finish" and (Attribute ~= Progression.DefaultLook.Finish and (v22.Colors and v22.Colors[1]))) then
        return v22;
    end;

    return nil;
end;

local function wanted(p23) -- Line: 126
    -- upvalues: Chairs (copy), inRoster (copy)
    local v24 = tonumber(p23:GetAttribute("JBS_PracticeRoom"));
    local Attribute = p23:GetAttribute("JBS_PracticeChair");
    local Attribute2 = p23:GetAttribute("JBS_PracticeInst");

    if not (v24 and (type(Attribute) == "string" and (Chairs.ById[Attribute] and (type(Attribute2) == "string" and Attribute2 ~= "")))) then
        return nil;
    end;

    local Character = p23.Character;

    if not (Character and (Character.Parent and (Character:FindFirstChildOfClass("Humanoid") and Character:FindFirstChild("HumanoidRootPart")))) then
        return nil;
    end;

    if inRoster(p23) then
        return nil;
    end;

    return v24, Attribute, Attribute2, Character;
end;

local function refreshRoom(p25) -- Line: 146
    -- upvalues: u10 (copy), u2 (copy), HideModel (copy), u3 (copy)
    local v26 = u10[p25];

    if not v26 then
        return;
    end;

    local v27 = false;
    local v28 = false;

    for _, v in v26.Want do
        v27 = v27 or v.Chair;
        v28 = v28 or v.Stand;
    end;

    local JazzClub = workspace:FindFirstChild("JazzClub");

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("PracticeRooms");
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Room" .. tostring(p25));
    end;

    local v29;

    if v27 and JazzClub then
        v29 = JazzClub:FindFirstChild(u2);
    else
        v29 = nil;
    end;

    if v26.ChairModel ~= v29 then
        if v26.ChairModel then
            HideModel.Set(v26.ChairSt, v26.ChairModel, false);
        end;

        v26.ChairModel = v29;

        if v29 then
            HideModel.Set(v26.ChairSt, v29, true);
        end;
    end;

    local v30 = {};

    if v28 and JazzClub then
        for _, descendant in JazzClub:GetDescendants() do
            if descendant:IsA("BasePart") and (u3[descendant.Name] and not (v29 and descendant:IsDescendantOf(v29))) then
                v30[descendant] = true;
            end;
        end;
    end;

    for i in table.clone(v26.Parts) do
        if not v30[i] then
            v26.Parts[i] = nil;
            i.LocalTransparencyModifier = 0;
        end;
    end;

    for i in v30 do
        v26.Parts[i] = true;
        i.LocalTransparencyModifier = 1;
    end;

    if next(v26.Want) == nil and (next(v26.Parts) == nil and v26.ChairModel == nil) then
        u10[p25] = nil;
    end;
end;

local function setRoomWant(p31) -- Line: 192
    -- upvalues: u1 (copy), u10 (copy), refreshRoom (copy)
    local v32;

    if u1[p31.Chair] == true then
        v32 = p31.Floor ~= nil;
    else
        v32 = false;
    end;

    local v33 = not p31.P.Seated();
    local v34 = u10[p31.Room];

    if not v34 then
        if not (v32 or v33) then
            return;
        end;

        v34 = {
            ChairModel = nil,
            Want = {},
            ChairSt = {},
            Parts = {}
        };
        u10[p31.Room] = v34;
    end;

    v34.Want[p31.Player] = {
        Chair = v32 or v33,
        Stand = v32
    };
    refreshRoom(p31.Room);
end;

local function clearRoomWant(p35) -- Line: 207
    -- upvalues: u10 (copy), refreshRoom (copy)
    local v36 = u10[p35.Room];

    if v36 and v36.Want[p35.Player] then
        v36.Want[p35.Player] = nil;
        refreshRoom(p35.Room);
    end;
end;

local function placeFloor(p37) -- Line: 216
    -- upvalues: Skins (copy), ReplicatedStorage (copy), u1 (copy), Chairs (copy), u6 (copy), Progression (copy), u12 (ref)
    if p37.Floor and p37.Floor.Parent then
        return;
    end;

    if p37.Paint then
        Skins.Clear(p37.Paint);
        p37.Paint = nil;
    end;

    if p37.Floor then
        p37.Floor:Destroy();
        p37.Floor = nil;
    end;

    local Room = p37.Room;
    local JazzClub = workspace:FindFirstChild("JazzClub");

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("PracticeRooms");
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Room" .. tostring(Room));
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Marker");
    end;

    if not (JazzClub and JazzClub:IsA("BasePart")) then
        return;
    end;

    local Chair = p37.Chair;
    local JazzClub2 = workspace:FindFirstChild("JazzClub");

    if JazzClub2 then
        JazzClub2 = JazzClub2:FindFirstChild("Stage");
    end;

    if JazzClub2 then
        JazzClub2 = JazzClub2:FindFirstChild("Instruments");
    end;

    if JazzClub2 then
        JazzClub2 = JazzClub2:FindFirstChild(Chair);
    end;

    local Chair2 = p37.Chair;
    local JazzClub3 = workspace:FindFirstChild("JazzClub");

    if JazzClub3 then
        JazzClub3 = JazzClub3:FindFirstChild("Stage");
    end;

    if JazzClub3 then
        JazzClub3 = JazzClub3:FindFirstChild("Markers");
    end;

    if JazzClub3 then
        JazzClub3 = JazzClub3:FindFirstChild(Chair2);
    end;

    local Inst = p37.Inst;
    local JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("Instruments");
    end;

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild(Inst);
    end;

    local v38;

    if JBSAssets then
        v38 = JBSAssets:GetAttribute("Hold");
    else
        v38 = JBSAssets;
    end;

    local v39 = nil;
    local v40 = nil;

    if (v38 == "Floor" or v38 == "Stand") and JBSAssets:IsA("Model") then
        if JazzClub2 and (JazzClub3 and JazzClub2:GetAttribute("InstrumentId") == p37.Inst) then
            v40 = JazzClub3.CFrame:ToObjectSpace(JazzClub2:GetPivot());
        end;
    elseif u1[p37.Chair] and (JazzClub2 and (JazzClub3 and JazzClub2:IsA("Model"))) then
        local v41 = Chairs.ById[p37.Chair] and Chairs.ById[p37.Chair].Default;

        if v41 then
            JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

            if JBSAssets then
                JBSAssets = JBSAssets:FindFirstChild("Instruments");
            end;

            if JBSAssets then
                JBSAssets = JBSAssets:FindFirstChild(v41);
            end;
        else
            JBSAssets = v41;
        end;

        if JBSAssets and JBSAssets:IsA("Model") then
            v40 = JazzClub3.CFrame:ToObjectSpace(JazzClub2:GetPivot());
        else
            JBSAssets = v39;
        end;
    else
        JBSAssets = v39;
    end;

    if not JBSAssets then
        return;
    end;

    local v42 = JBSAssets:Clone();

    if not v40 then
        if v42.PrimaryPart then
            v40 = v42.PrimaryPart.CFrame:ToObjectSpace(v42:GetPivot());
        else
            v40 = CFrame.identity;
        end;
    end;

    v42.Name = "JBS_PracticeFloor_Room" .. tostring(p37.Room);
    local Musician = p37.P.Musician;
    local v43;

    if Musician == nil then
        v43 = false;
    else
        v43 = Musician.Sticks ~= nil;
    end;

    local v44 = {};

    for _, descendant in v42:GetDescendants() do
        if descendant:IsA("Sound") or (descendant:IsA("BaseScript") or (descendant:IsA("ModuleScript") or (descendant:IsA("ProximityPrompt") or descendant:IsA("ClickDetector")))) then
            table.insert(v44, descendant);
        elseif v43 and (descendant:IsA("BasePart") and u6[descendant.Name]) then
            table.insert(v44, descendant);
        end;
    end;

    for _, v in v44 do
        v:Destroy();
    end;

    for _, descendant in v42:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.LocalTransparencyModifier = 0;
        end;
    end;

    v42:PivotTo(JazzClub.CFrame * v40);
    local Attribute = p37.Player:GetAttribute("JBS_Finish");
    local v45;

    if type(Attribute) == "string" then
        v45 = Progression.CosmeticById[Attribute] or nil;
    else
        v45 = nil;
    end;

    if not (v45 and (v45.Kind == "Finish" and (Attribute ~= Progression.DefaultLook.Finish and (v45.Colors and v45.Colors[1])))) then
        v45 = nil;
    end;

    if v45 then
        p37.Paint = Skins.PaintFinish(v42, v45, {
            Host = v42.PrimaryPart
        });
    end;

    local v46;

    if u12 and u12.Parent then
        v46 = u12;
    else
        u12 = Instance.new("Folder");
        u12.Name = "JBS_PracticeLocal";
        u12.Parent = workspace;
        v46 = u12;
    end;

    v42.Parent = v46;
    p37.Floor = v42;
end;

local function placeAll(p47) -- Line: 295
    -- upvalues: placeFloor (copy), u11 (copy), setRoomWant (copy)
    local success, result = pcall(placeFloor, p47);

    if not success then
        local v48 = "floor" .. ":" .. tostring(result);

        if not u11[v48] then
            u11[v48] = true;
            warn("[JBS] practice pose floor:", result);
        end;
    end;

    setRoomWant(p47);
end;

local function start(p49, p50, p51, p52, p53) -- Line: 304
    -- upvalues: StageAnimator (copy), u11 (copy), u7 (copy), placeFloor (copy), setRoomWant (copy)
    local success, result = pcall(StageAnimator.NewPreview, p53, p51, p52, {
        Play = true,
        Player = p49
    });

    if not success or type(result) ~= "table" then
        local v54 = "start" .. ":" .. tostring(result);

        if not u11[v54] then
            u11[v54] = true;
            warn("[JBS] practice pose start:", result);
        end;

        return nil;
    end;

    local Musician = result.Musician;
    local v55 = {
        Floor = nil,
        Paint = nil,
        Dirty = false,
        Near = true,
        Steps = 0,
        Player = p49,
        Char = p53,
        Root = p53:FindFirstChild("HumanoidRootPart"),
        Room = p50,
        Chair = p51,
        Inst = p52,
        P = result,
        Joints = Musician and (Musician.Rig and Musician.Rig.Joints) or {},
        Cache = {},
        Finish = p49:GetAttribute("JBS_Finish"),
        Born = os.clock()
    };
    u7[p49] = v55;
    local success2, result2 = pcall(placeFloor, v55);

    if not success2 then
        local v56 = "floor" .. ":" .. tostring(result2);

        if not u11[v56] then
            u11[v56] = true;
            warn("[JBS] practice pose floor:", result2);
        end;
    end;

    setRoomWant(v55);

    return v55;
end;

local function stop(p57) -- Line: 321
    -- upvalues: u7 (copy), u11 (copy), Skins (copy), u10 (copy), refreshRoom (copy)
    if u7[p57.Player] == p57 then
        u7[p57.Player] = nil;
    end;

    local success, result = pcall(p57.P.Destroy);

    if not success then
        local v58 = "destroy" .. ":" .. tostring(result);

        if not u11[v58] then
            u11[v58] = true;
            warn("[JBS] practice pose destroy:", result);
        end;
    end;

    for _, v in p57.Joints do
        if v.Inst.Parent then
            v.Inst.Transform = CFrame.identity;
        end;
    end;

    table.clear(p57.Cache);

    if p57.Paint then
        Skins.Clear(p57.Paint);
        p57.Paint = nil;
    end;

    if p57.Floor then
        p57.Floor:Destroy();
        p57.Floor = nil;
    end;

    local v59 = u10[p57.Room];

    if v59 and v59.Want[p57.Player] then
        v59.Want[p57.Player] = nil;
        refreshRoom(p57.Room);
    end;
end;

local function stale(p60) -- Line: 351
    -- upvalues: Rig (copy)
    if os.clock() - p60.Born < 2 then
        return false;
    end;

    if p60.Root ~= p60.Char:FindFirstChild("HumanoidRootPart") then
        return true;
    end;

    local Musician = p60.P.Musician;
    local v61;

    if Musician then
        v61 = Musician.Rig;
    else
        v61 = Musician;
    end;

    if not v61 or v61.Count == 0 then
        return Rig.find(p60.Char).Count > 0;
    end;

    for _, v in v61.Joints do
        local Inst = v.Inst;

        if not Inst.Parent then
            return true;
        end;

        if Inst:IsA("Motor6D") then
            if Inst.C0 ~= v.C0 or Inst.C1 ~= v.C1 then
                return true;
            end;
        else
            local Attachment0 = Inst.Attachment0;
            local Attachment1 = Inst.Attachment1;

            if not (Attachment0 and (Attachment1 and (Attachment0.CFrame == v.C0 and Attachment1.CFrame == v.C1))) then
                return true;
            end;
        end;
    end;

    local v62 = p60.P.Prop();

    return v62 and not v62.Parent and true or (Musician.Sticks and not Musician.Sticks.Parent and true or false);
end;

local function sync(p63) -- Line: 389
    -- upvalues: u7 (copy), wanted (copy), stale (copy), stop (copy), start (copy), placeFloor (copy), u11 (copy), setRoomWant (copy)
    local v64 = u7[p63];
    local v65, v66, v67, v68 = wanted(p63);

    if v64 and (v64.Dirty or (v65 == nil or (v64.Room ~= v65 or (v64.Chair ~= v66 or (v64.Inst ~= v67 or (v64.Char ~= v68 or (v64.Finish ~= p63:GetAttribute("JBS_Finish") or stale(v64)))))))) then
        stop(v64);
        v64 = nil;
    end;

    if v65 then
        v64 = v64 or start(p63, v65, v66, v67, v68);
    end;

    if v64 then
        local success, result = pcall(placeFloor, v64);

        if not success then
            local v69 = "floor" .. ":" .. tostring(result);

            if not u11[v69] then
                u11[v69] = true;
                warn("[JBS] practice pose floor:", result);
            end;
        end;

        setRoomWant(v64);
    end;
end;

local function schedule(u70) -- Line: 406
    -- upvalues: u9 (copy), Players (copy), sync (copy), u11 (copy)
    if u9[u70] then
        return;
    end;

    u9[u70] = true;
    task.defer(function() -- Line: 411
        -- upvalues: u9 (ref), u70 (copy), Players (ref), sync (ref), u11 (ref)
        u9[u70] = nil;

        if u70.Parent ~= Players then
            return;
        end;

        local success, result = pcall(sync, u70);

        if not success then
            local v71 = "sync" .. ":" .. tostring(result);

            if not u11[v71] then
                u11[v71] = true;
                warn("[JBS] practice pose sync:", result);
            end;
        end;
    end);
end;

local function hook(u72) -- Line: 423
    -- upvalues: u8 (copy), u4 (copy), u9 (copy), Players (copy), sync (copy), u11 (copy), u7 (copy), stop (copy)
    if u8[u72] then
        return;
    end;

    local v73 = {};

    for _, v in u4 do
        local AttributeChangedSignal = u72:GetAttributeChangedSignal(v);
        table.insert(v73, AttributeChangedSignal:Connect(function() -- Line: 429
            -- upvalues: u72 (copy), u9 (ref), Players (ref), sync (ref), u11 (ref)
            local u74 = u72;

            if u9[u74] then
                return;
            end;

            u9[u74] = true;
            task.defer(function() -- Line: 411
                -- upvalues: u9 (ref), u74 (copy), Players (ref), sync (ref), u11 (ref)
                u9[u74] = nil;

                if u74.Parent ~= Players then
                    return;
                end;

                local success, result = pcall(sync, u74);

                if not success then
                    local v75 = "sync" .. ":" .. tostring(result);

                    if not u11[v75] then
                        u11[v75] = true;
                        warn("[JBS] practice pose sync:", result);
                    end;
                end;
            end);
        end));
    end;

    local AttributeChangedSignal = u72:GetAttributeChangedSignal("JBS_Finish");
    table.insert(v73, AttributeChangedSignal:Connect(function() -- Line: 433
        -- upvalues: u7 (ref), u72 (copy), u9 (ref), Players (ref), sync (ref), u11 (ref)
        if u7[u72] then
            local u76 = u72;

            if u9[u76] then
                return;
            end;

            u9[u76] = true;
            task.defer(function() -- Line: 411
                -- upvalues: u9 (ref), u76 (copy), Players (ref), sync (ref), u11 (ref)
                u9[u76] = nil;

                if u76.Parent ~= Players then
                    return;
                end;

                local success, result = pcall(sync, u76);

                if not success then
                    local v77 = "sync" .. ":" .. tostring(result);

                    if not u11[v77] then
                        u11[v77] = true;
                        warn("[JBS] practice pose sync:", result);
                    end;
                end;
            end);
        end;
    end));
    local AttributeChangedSignal2 = u72:GetAttributeChangedSignal("JBS_BodyApplied");
    table.insert(v73, AttributeChangedSignal2:Connect(function() -- Line: 439
        -- upvalues: u7 (ref), u72 (copy), u9 (ref), Players (ref), sync (ref), u11 (ref)
        task.delay(0.2, function() -- Line: 440
            -- upvalues: u7 (ref), u72 (ref), u9 (ref), Players (ref), sync (ref), u11 (ref)
            local v78 = u7[u72];

            if v78 then
                v78.Dirty = true;
                local u79 = u72;

                if u9[u79] then
                    return;
                end;

                u9[u79] = true;
                task.defer(function() -- Line: 411
                    -- upvalues: u9 (ref), u79 (copy), Players (ref), sync (ref), u11 (ref)
                    u9[u79] = nil;

                    if u79.Parent ~= Players then
                        return;
                    end;

                    local success, result = pcall(sync, u79);

                    if not success then
                        local v80 = "sync" .. ":" .. tostring(result);

                        if not u11[v80] then
                            u11[v80] = true;
                            warn("[JBS] practice pose sync:", result);
                        end;
                    end;
                end);
            end;
        end);
    end));
    table.insert(v73, u72.CharacterAdded:Connect(function() -- Line: 448
        -- upvalues: u72 (copy), u9 (ref), Players (ref), sync (ref), u11 (ref)
        local u81 = u72;

        if u9[u81] then
            return;
        end;

        u9[u81] = true;
        task.defer(function() -- Line: 411
            -- upvalues: u9 (ref), u81 (copy), Players (ref), sync (ref), u11 (ref)
            u9[u81] = nil;

            if u81.Parent ~= Players then
                return;
            end;

            local success, result = pcall(sync, u81);

            if not success then
                local v82 = "sync" .. ":" .. tostring(result);

                if not u11[v82] then
                    u11[v82] = true;
                    warn("[JBS] practice pose sync:", result);
                end;
            end;
        end);
    end));
    table.insert(v73, u72.CharacterRemoving:Connect(function(p83) -- Line: 451
        -- upvalues: u7 (ref), u72 (copy), stop (ref)
        local v84 = u7[u72];

        if v84 and v84.Char == p83 then
            stop(v84);
        end;
    end));
    u8[u72] = v73;

    if u9[u72] then
        return;
    end;

    u9[u72] = true;
    task.defer(function() -- Line: 411
        -- upvalues: u9 (ref), u72 (copy), Players (ref), sync (ref), u11 (ref)
        u9[u72] = nil;

        if u72.Parent ~= Players then
            return;
        end;

        local success, result = pcall(sync, u72);

        if not success then
            local v85 = "sync" .. ":" .. tostring(result);

            if not u11[v85] then
                u11[v85] = true;
                warn("[JBS] practice pose sync:", result);
            end;
        end;
    end);
end;

local function unhook(p86) -- Line: 461
    -- upvalues: u8 (copy), u9 (copy), u7 (copy), stop (copy), u10 (copy), refreshRoom (copy)
    local v87 = u8[p86];
    u8[p86] = nil;

    for _, v in v87 or {} do
        v:Disconnect();
    end;

    u9[p86] = nil;
    local v88 = u7[p86];

    if v88 then
        stop(v88);
    end;

    for i, v in table.clone(u10) do
        if v.Want[p86] then
            v.Want[p86] = nil;
            refreshRoom(i);
        end;
    end;
end;

local function syncAll() -- Line: 481
    -- upvalues: Players (copy), u7 (copy), u9 (copy), sync (copy), u11 (copy)
    for _, v in Players:GetPlayers() do
        if u7[v] or v:GetAttribute("JBS_PracticeRoom") ~= nil then
            if not u9[v] then
                u9[v] = true;
                task.defer(function() -- Line: 411
                    -- upvalues: u9 (ref), v (copy), Players (ref), sync (ref), u11 (ref)
                    u9[v] = nil;

                    if v.Parent ~= Players then
                        return;
                    end;

                    local success, result = pcall(sync, v);

                    if not success then
                        local v89 = "sync" .. ":" .. tostring(result);

                        if not u11[v89] then
                            u11[v89] = true;
                            warn("[JBS] practice pose sync:", result);
                        end;
                    end;
                end);
            end;
        end;
    end;
end;

local function stepAll(p90) -- Line: 490
    -- upvalues: u7 (copy), u11 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
    end;

    for _, v in u7 do
        local Root = v.Root;
        local v91 = (workspace_CurrentCamera == nil or Root == nil) and true or (Root.Position - workspace_CurrentCamera).Magnitude <= 150;
        v.Near = v91;

        if v91 or v.Steps == 0 then
            local success, result = pcall(v.P.Step, p90);

            if success then
                v.Steps = v.Steps + 1;
                local Cache = v.Cache;

                for _, v2 in v.Joints do
                    Cache[v2.Inst] = v2.Inst.Transform;
                end;
            else
                local v92 = "step" .. ":" .. tostring(result);

                if not u11[v92] then
                    u11[v92] = true;
                    warn("[JBS] practice pose step:", result);
                end;
            end;
        else
            for i, v2 in v.Cache do
                i.Transform = v2;
            end;
        end;
    end;
end;

function v5.Start() -- Line: 518
    -- upvalues: Players (copy), hook (copy), unhook (copy), u11 (copy), State (copy), syncAll (copy), RunService (copy), stepAll (copy)
    Players.PlayerAdded:Connect(hook);

    for _, v in Players:GetPlayers() do
        hook(v);
    end;

    Players.PlayerRemoving:Connect(function(p93) -- Line: 523
        -- upvalues: unhook (ref), u11 (ref)
        local success, result = pcall(unhook, p93);

        if not success then
            local v94 = "leave" .. ":" .. tostring(result);

            if not u11[v94] then
                u11[v94] = true;
                warn("[JBS] practice pose leave:", result);
            end;
        end;
    end);
    State.Changed:Connect(syncAll);
    task.spawn(function() -- Line: 531
        -- upvalues: syncAll (ref), u11 (ref)
        while true do
            local v95, v96;

            repeat
                task.wait(1);
                v95, v96 = pcall(syncAll);
            until not v95;

            local v97 = "check" .. ":" .. tostring(v96);

            if not u11[v97] then
                u11[v97] = true;
                warn("[JBS] practice pose check:", v96);
            end;
        end;
    end);
    RunService.PreSimulation:Connect(function(p98) -- Line: 540
        -- upvalues: stepAll (ref), u11 (ref)
        local success, result = pcall(stepAll, p98);

        if not success then
            local v99 = "frame" .. ":" .. tostring(result);

            if not u11[v99] then
                u11[v99] = true;
                warn("[JBS] practice pose frame:", result);
            end;
        end;
    end);
end;

function v5.DevState() -- Line: 550
    -- upvalues: u7 (copy), u10 (copy)
    local v100 = {};

    for i, v in u7 do
        local Musician = v.P.Musician;
        local v101 = v.P.Prop();
        local v102 = u10[v.Room];
        local v103 = v;
        local v104 = i;
        local v105 = 0;

        for _ in v102 and (v102.Parts or {}) or {} do
            v105 = v105 + 1;
        end;

        local v106 = tostring(v104.UserId);
        local v107 = {
            Name = v104.Name,
            Room = v103.Room,
            Chair = v103.Chair,
            Inst = v103.Inst,
            Seated = v103.P.Seated()
        };
        local v108;

        if v101 then
            v108 = v101.Name;
        else
            v108 = nil;
        end;

        v107.Prop = v108;
        local v109;

        if Musician == nil then
            v109 = false;
        else
            v109 = Musician.Sticks ~= nil;
        end;

        v107.Sticks = v109;
        local v110;

        if v103.Floor then
            v110 = v103.Floor.Name;
        else
            v110 = nil;
        end;

        v107.Floor = v110;
        v107.Painted = v103.Paint ~= nil;
        v107.Joints = Musician and Musician.Rig and (Musician.Rig.Count or 0) or 0;
        v107.Kind = Musician and (Musician.Rig and Musician.Rig.Kind) or nil;
        v107.Near = v103.Near;
        v107.Steps = v103.Steps;
        local v111;

        if v102 == nil then
            v111 = false;
        else
            v111 = v102.ChairModel ~= nil;
        end;

        v107.ChairHidden = v111;
        v107.StandPartsHidden = v105;
        v100[v106] = v107;
    end;

    return v100;
end;

return v5;