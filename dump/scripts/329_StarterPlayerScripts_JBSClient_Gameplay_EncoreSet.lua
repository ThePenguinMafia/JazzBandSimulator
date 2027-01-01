-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Chairs = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("Chairs"));
local State = require(script.Parent.Parent.Core.State);
local HideModel = require(script.Parent:WaitForChild("HideModel"));
local u1 = {
    Mic = {
        AltoSax = { 3.95, 2.85, 0 },
        TenorSax = { 3.95, 3.35, 0 },
        Trumpet = { 5.1, 3.4, 0 },
        Clarinet = { 3.5, 3.1, 0 },
        Trombone = { 4.4, 3.6, -1.2 },
        BassTrombone = { 4.4, 3.6, -1.2 },
        BariSax = { 4, 3.7, 0 },
        Flute = { 4.4, 2.6, 0 }
    }
};
local u2 = { 4.2, 3.4, 0 };
local u3 = nil;

function u1.Info() -- Line: 43
    -- upvalues: u3 (ref), State (copy)
    if u3 then
        return u3;
    end;

    local v4 = State.Current and State.Current.Band;
    local v5;

    if type(v4) == "table" then
        v5 = v4.Encore;
    else
        v5 = false;
    end;

    if type(v5) == "table" and type(v5.Chair) == "string" then
        return v5;
    end;

    return nil;
end;

local function keeps(p6, p7) -- Line: 52
    return p6[p7] == true and true or table.find(p6, p7) ~= nil;
end;

local function stageFolder(p8) -- Line: 56
    local JazzClub = workspace:FindFirstChild("JazzClub");

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Stage");
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild(p8);
    end;

    return JazzClub;
end;

local u9 = {
    Mic = true,
    DuetL = true,
    DuetR = true
};

function u1.AtMic(p10) -- Line: 67
    -- upvalues: u9 (copy)
    local JazzClub = workspace:FindFirstChild("JazzClub");

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Stage");
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Markers");
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild(p10);
    end;

    local v11;

    if JazzClub == nil then
        v11 = false;
    else
        v11 = u9[JazzClub:GetAttribute("Spot") or ""] == true;
    end;

    return v11;
end;

function u1.AtPiano(p12) -- Line: 74
    local JazzClub = workspace:FindFirstChild("JazzClub");

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Stage");
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Markers");
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild(p12);
    end;

    local v13;

    if JazzClub == nil then
        v13 = false;
    else
        v13 = JazzClub:GetAttribute("Spot") == "Piano";
    end;

    return v13;
end;

local u14 = {
    LidFront = true,
    LidMid = true,
    LidTail = true,
    LidStick = true
};

function u1.DressPiano(p15, p16) -- Line: 84
    -- upvalues: u14 (copy)
    local PrimaryPart = p15.PrimaryPart;

    if p16 ~= "L" or not PrimaryPart then
        if p16 == "R" then
            for _, descendant in p15:GetDescendants() do
                if u14[descendant.Name] then
                    descendant:Destroy();
                end;
            end;
        end;

        return;
    end;

    local CFrame2 = PrimaryPart.CFrame;

    for _, descendant in p15:GetDescendants() do
        if descendant:IsA("BasePart") then
            local Components, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27 = CFrame2:ToObjectSpace(descendant.CFrame):GetComponents();
            descendant.CFrame = CFrame2 * CFrame.new(-Components, v17, v18, v19, -v20, -v21, -v22, v23, v24, -v25, v26, v27);
        end;
    end;
end;

function u1.Hides(p28) -- Line: 106
    -- upvalues: u1 (copy)
    if u1.AtMic(p28) then
        return true;
    end;

    local v29 = u1.Info();
    local v30;

    if v29 then
        v30 = v29.Keep;
    else
        v30 = v29;
    end;

    local v31;

    if type(v30) == "table" and (p28 ~= v29.Chair and p28 ~= v29.PartnerChair) then
        local v32 = v30[p28] == true and true or table.find(v30, p28) ~= nil;
        v31 = not v32;
    else
        v31 = false;
    end;

    return v31;
end;

local function away(p33, p34) -- Line: 117
    -- upvalues: u1 (copy)
    if p34 == p33.Chair and p33.PartnerChair == nil then
        return true;
    end;

    local v35;

    if p34 == p33.Chair or p34 == p33.PartnerChair then
        v35 = u1.AtMic(p34);
    else
        v35 = false;
    end;

    return v35;
end;

function u1.Section(p36) -- Line: 125
    -- upvalues: u1 (copy), Chairs (copy)
    local v37 = u1.Info();
    local v38;

    if v37 then
        v38 = v37.Keep;
    else
        v38 = v37;
    end;

    if type(v38) ~= "table" then
        return nil;
    end;

    for _, v in Chairs.List do
        if v.Section == p36 then
            local Id = v.Id;

            if v38[Id] == true and true or table.find(v38, Id) ~= nil then
                local Id2 = v.Id;
                local v39;

                if Id2 == v37.Chair and v37.PartnerChair == nil then
                    v39 = true;
                elseif Id2 == v37.Chair or Id2 == v37.PartnerChair then
                    v39 = u1.AtMic(Id2);
                else
                    v39 = false;
                end;

                if not v39 then
                    return 1;
                end;
            end;
        end;
    end;

    return 0.1;
end;

local u40 = {
    Chairs = "Chair_",
    MusicStands = "Stand_"
};
local u41 = {};
local u42 = {};
local u43 = nil;

function u1.Refresh() -- Line: 145
    -- upvalues: u40 (copy), u42 (copy), u41 (copy), u1 (copy), Chairs (copy), HideModel (copy)
    for i, v in u40 do
        local JazzClub = workspace:FindFirstChild("JazzClub");

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("Stage");
        end;

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild(i);
        end;

        if JazzClub and not u42[JazzClub] then
            u42[JazzClub] = JazzClub.ChildAdded:Connect(function() -- Line: 150
                -- upvalues: u41 (ref), u1 (ref)
                if next(u41) ~= nil or u1.Info() then
                    task.defer(u1.Refresh);
                end;
            end);
            JazzClub.Destroying:Once(function() -- Line: 155
                -- upvalues: u42 (ref), JazzClub (copy)
                u42[JazzClub] = nil;
            end);
        end;

        local v44 = v;

        for _, v2 in Chairs.List do
            local v45 = v44 .. v2.Id;
            local v46;

            if JazzClub then
                v46 = JazzClub:FindFirstChild(v45);
            else
                v46 = JazzClub;
            end;

            local v47 = u41[v45];
            local v48;

            if v46 == nil then
                v48 = false;
            else
                v48 = u1.Hides(v2.Id) or u1.AtPiano(v2.Id);
            end;

            if v47 and (not v48 or v47.Model ~= v46) then
                HideModel.Set(v47, v47.Model, false);
                u41[v45] = nil;
                v47 = nil;
            end;

            if v48 and not v47 then
                local v49 = {
                    Model = v46
                };
                u41[v45] = v49;
                HideModel.Set(v49, v46, true);
            end;
        end;
    end;
end;

local u50 = { "MicBase", "MicPole", "MicHead", "MicGrille" };
local u51 = {};

local function put(p52, p53, p54) -- Line: 182
    if (p52.Position - p53.Position).Magnitude > 0.001 then
        p52.CFrame = p53;
    end;

    if (p52.Size - p54).Magnitude > 0.001 then
        p52.Size = p54;
    end;
end;

local function micProps(p55) -- Line: 192
    -- upvalues: u51 (copy), u50 (copy)
    local JazzClub = workspace:FindFirstChild("JazzClub");

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Stage");
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Props");
    end;

    if not (JazzClub and (p55 or next(u51) ~= nil)) then
        return nil;
    end;

    for _, v in u50 do
        local v56 = JazzClub:FindFirstChild(v);

        if v56 and not u51[v56] then
            u51[v56] = { v56.CFrame, v56.Size };
        end;
    end;

    return JazzClub;
end;

local function moveMic(p57, p58, p59) -- Line: 207
    -- upvalues: u51 (copy), u50 (copy)
    local MicPole = p57:FindFirstChild("MicPole");

    if MicPole then
        MicPole = u51[MicPole];
    end;

    if not MicPole then
        return;
    end;

    local v60 = MicPole[1].Position - Vector3.new(0, MicPole[2].X / 2, 0);
    local Vector3_new_ret = Vector3.new(p58.X - v60.X, 0, p58.Z - v60.Z);

    for _, v in u50 do
        local v61 = p57:FindFirstChild(v);
        local v62;

        if v61 then
            v62 = u51[v61];
        else
            v62 = v61;
        end;

        if v62 then
            local v63 = v62[1].Position + Vector3_new_ret;
            local v64 = v62[2];

            if v == "MicPole" then
                local v65 = p59 - 0.4;
                v64 = Vector3.new(v65, v64.Y, v64.Z);
                v63 = Vector3.new(v63.X, v60.Y + v65 / 2, v63.Z);
            elseif v ~= "MicBase" then
                v63 = Vector3.new(v63.X, v60.Y + p59, v63.Z);
            end;

            local v66 = v62[1].Rotation + v63;

            if (v61.Position - v66.Position).Magnitude > 0.001 then
                v61.CFrame = v66;
            end;

            if (v61.Size - v64).Magnitude > 0.001 then
                v61.Size = v64;
            end;
        end;
    end;
end;

local u67 = false;

local function hideMic(p68) -- Line: 234
    -- upvalues: u67 (ref), u50 (copy)
    if not (p68 or u67) then
        return;
    end;

    u67 = p68;
    local JazzClub = workspace:FindFirstChild("JazzClub");

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Stage");
    end;

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("Props");
    end;

    for _, v in u50 do
        local v69;

        if JazzClub then
            v69 = JazzClub:FindFirstChild(v);
        else
            v69 = JazzClub;
        end;

        if v69 then
            v69.LocalTransparencyModifier = p68 and 1 or 0;
        end;
    end;
end;

function u1.PlaceMic(p70, p71) -- Line: 249
    -- upvalues: micProps (copy), u51 (copy), u1 (copy), u2 (copy), moveMic (copy)
    local v72 = micProps(p70 ~= nil);

    if not v72 then
        return;
    end;

    if p70 then
        local v73 = u1.Mic[p71] or u2;
        moveMic(v72, p70 * Vector3.new(v73[3], 0, -v73[2]), v73[1]);

        return;
    end;

    for i, v in u51 do
        local v74 = v[2];
        i.CFrame = v[1];
        i.Size = v74;
    end;

    table.clear(u51);
end;

function u1.DuetMicPlace(p75, p76) -- Line: 273
    -- upvalues: u1 (copy), u2 (copy)
    local v77 = u1.Mic[p75.Inst] or u2;
    local v78 = u1.Mic[p76.Inst] or u2;
    local v79 = (p75.LX or 0) + (p76.LX or 0);
    local v80 = (p75.LZ or 0) + (p76.LZ or 0);
    local math_sqrt_ret = math.sqrt(v79 * v79 + v80 * v80);

    if math_sqrt_ret < 1e-6 then
        v79 = 0;
        math_sqrt_ret = 1;
        v80 = 1;
    end;

    local v81 = (v77[2] + v78[2]) / 2;
    local u82 = (p75.X + p76.X) / 2 + v79 / math_sqrt_ret * v81;
    local u83 = (p75.Z + p76.Z) / 2 + v80 / math_sqrt_ret * v81;

    local function clear(p84, p85) -- Line: 283
        -- upvalues: u82 (copy), u83 (copy)
        local v86 = p84.LX or 0;
        local v87 = p84.LZ or 1;
        local math_sqrt_ret2 = math.sqrt(v86 * v86 + v87 * v87);
        local v88 = v86 / math.max(math_sqrt_ret2, 1e-6);
        local v89 = v87 / math.max(math_sqrt_ret2, 1e-6);
        local v90;

        if p85[3] == 0 then
            v90 = p85[2] - 0.26;
        else
            v90 = p85[2] + 1;
        end;

        local v91 = u82 - p84.X;
        local v92 = u83 - p84.Z;
        local math_clamp_ret = math.clamp(v91 * v88 + v92 * v89, 0, v90);
        local v93 = v91 - v88 * math_clamp_ret;
        local v94 = v92 - v89 * math_clamp_ret;

        return math.sqrt(v93 * v93 + v94 * v94);
    end;

    return {
        X = u82,
        Z = u83,
        Height = math.min(v77[1], v78[1]),
        Clear = { clear(p75, v77), (clear(p76, v78)) }
    };
end;

function u1.PlaceDuetMic(p95, p96, p97, p98) -- Line: 297
    -- upvalues: u1 (copy), micProps (copy), moveMic (copy)
    if not (p95 and p96) then
        if p95 then
            p98 = p97;
        end;

        u1.PlaceMic(p95 or p96, p98);

        return;
    end;

    local v99 = micProps(true);

    if not v99 then
        return;
    end;

    local function side(p100, p101) -- Line: 306
        local Position = p100.Position;
        local LookVector = p100.LookVector;

        return {
            X = Position.X,
            Z = Position.Z,
            LX = LookVector.X,
            LZ = LookVector.Z,
            Inst = p101
        };
    end;

    local Position = p95.Position;
    local LookVector = p95.LookVector;
    local v102 = {
        X = Position.X,
        Z = Position.Z,
        LX = LookVector.X,
        LZ = LookVector.Z,
        Inst = p97
    };
    local Position2 = p96.Position;
    local LookVector2 = p96.LookVector;
    local v103 = u1.DuetMicPlace(v102, {
        X = Position2.X,
        Z = Position2.Z,
        LX = LookVector2.X,
        LZ = LookVector2.Z,
        Inst = p98
    });
    moveMic(v99, Vector3.new(v103.X, 0, v103.Z), v103.Height);
end;

function u1.Stage(p104, p105) -- Line: 319
    -- upvalues: u1 (copy), hideMic (copy)
    local u106 = u1.Info();
    local u107;

    if u106 then
        u107 = u106.Chair;
    else
        u107 = u106;
    end;

    if u106 then
        u106 = u106.PartnerChair;
    end;

    local v108 = {};

    for i, v in p104 do
        if v.Mic then
            table.insert(v108, i);
        end;
    end;

    local function rank(p109) -- Line: 328
        -- upvalues: u107 (copy), u106 (copy)
        return p109 == u107 and 0 or (p109 == u106 and 1 or 2);
    end;

    table.sort(v108, function(p110, p111) -- Line: 331
        -- upvalues: u107 (copy), u106 (copy)
        if (p110 == u107 and 0 or (p110 == u106 and 1 or 2)) == (p111 == u107 and 0 or (p111 == u106 and 1 or 2)) then
            return p110 < p111;
        end;

        return (p110 == u107 and 0 or (p110 == u106 and 1 or 2)) < (p111 == u107 and 0 or (p111 == u106 and 1 or 2));
    end);
    local v112 = v108[1];
    local v113 = v108[2];
    local v114;

    if #v108 == 0 and (type(u107) == "string" and type(u106) == "string") then
        v114 = u1.AtPiano(u107) and u1.AtPiano(u106);
    else
        v114 = false;
    end;

    hideMic(v114);
    local v115;

    if v112 then
        v115 = p105(v112);
    else
        v115 = v112;
    end;

    local v116;

    if v113 then
        v116 = p105(v113);
    else
        v116 = v113;
    end;

    if v115 and v116 then
        u1.PlaceDuetMic(v115.CFrame, v116.CFrame, p104[v112].Inst, p104[v113].Inst);
    else
        if v115 then
            v115 = v115.CFrame;
        end;

        local v117;

        if v112 then
            v117 = p104[v112].Inst;
        else
            v117 = v112;
        end;

        u1.PlaceMic(v115, v117);
    end;

    if v113 or type(u106) ~= "string" then
        u106 = v113;
    elseif v112 == u106 then
        u106 = u107;
    end;

    if u106 == v112 then
        u106 = nil;
    end;

    return v112, u106;
end;

function u1.Dev(p118) -- Line: 357
    -- upvalues: RunService (copy), u3 (ref)
    if RunService:IsStudio() then
        u3 = p118;
    end;
end;

function u1.Hidden() -- Line: 364
    -- upvalues: u41 (copy)
    local v119 = {};

    for i in u41 do
        table.insert(v119, i);
    end;

    table.sort(v119);

    return v119;
end;

function u1.Start(p120) -- Line: 374
    -- upvalues: u43 (ref), State (copy), u1 (copy)
    u43 = p120;
    State.Changed:Connect(function(p121, p122) -- Line: 376
        -- upvalues: u1 (ref), u43 (ref)
        local v123;

        if type(p121.Band) == "table" then
            v123 = p121.Band.Encore or nil;
        else
            v123 = nil;
        end;

        local v124;

        if p122 and type(p122.Band) == "table" then
            v124 = p122.Band.Encore or nil;
        else
            v124 = nil;
        end;

        if v123 ~= v124 then
            u1.Refresh();

            if u43 then
                task.defer(u43);
            end;
        end;
    end);
end;

return u1;