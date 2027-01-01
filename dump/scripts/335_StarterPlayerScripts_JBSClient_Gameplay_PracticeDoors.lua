-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local u1 = {
    SWING = 0.6
};
local u2 = {
    Door = true,
    DoorWindow = true,
    DoorWindowRim = true,
    DoorKnob = true
};

local function flat(p3) -- Line: 41
    return Vector3.new(p3.X, 0, p3.Z);
end;

local function pivotFor(p4, p5, p6) -- Line: 46
    local math_cos_ret = math.cos(p6);
    local math_sin_ret = math.sin(p6);
    local v7 = p5.X - (p4.X * math_cos_ret + p4.Z * math_sin_ret);
    local v8 = p5.Z - (-p4.X * math_sin_ret + p4.Z * math_cos_ret);
    local v9 = (1 - math_cos_ret) ^ 2 + math_sin_ret ^ 2;

    return Vector3.new(((1 - math_cos_ret) * v7 + math_sin_ret * v8) / v9, 0, (-math_sin_ret * v7 + (1 - math_cos_ret) * v8) / v9);
end;

function u1.Turn(p10, p11) -- Line: 56
    return CFrame.new(p10.Pivot) * CFrame.Angles(0, p11, 0) * CFrame.new(-p10.Pivot);
end;

function u1.Swing(p12, p13, p14) -- Line: 70
    -- upvalues: pivotFor (copy), u1 (copy)
    if typeof(p12) ~= "CFrame" or (typeof(p13) ~= "Vector3" or typeof(p14) ~= "Vector3") then
        return nil;
    end;

    local XVector = p12.XVector;
    local v15 = p13.X / 2;
    local Z = p13.Z;

    if p13.Z > p13.X then
        XVector = p12.ZVector;
        v15 = p13.Z / 2;
        Z = p13.X;
    end;

    local Vector3_new_ret = Vector3.new(XVector.X, 0, XVector.Z);

    if Vector3_new_ret.Magnitude < 0.9 or v15 < 0.5 then
        return nil;
    end;

    local Unit = Vector3_new_ret.Unit;
    local Position = p12.Position;
    local Vector3_new_ret2 = Vector3.new(Position.X, 0, Position.Z);
    local Vector3_new_ret3 = Vector3.new(p14.X, 0, p14.Z);

    if (Vector3_new_ret2 + Unit * v15 - Vector3_new_ret3).Magnitude > (Vector3_new_ret2 - Unit * v15 - Vector3_new_ret3).Magnitude then
        Unit = -Unit;
    end;

    local v16 = Vector3_new_ret2 + Unit * v15;
    local Vector3_new_ret4 = Vector3.new(-Unit.Z, 0, Unit.X);
    local v17 = (Vector3_new_ret3 - v16):Dot(Vector3_new_ret4);

    if v17 < 0 then
        Vector3_new_ret4 = -Vector3_new_ret4;
        v17 = -v17;
    end;

    if v17 < 0.5 or v15 * 2 < v17 then
        return nil;
    end;

    local v18 = v16 + Vector3_new_ret4 * v17;
    local v19 = v18 + Unit * (Z / 2);
    local v20 = nil;

    for _, v in { 1.5707963267948966, -1.5707963267948966 } do
        local v21 = pivotFor(Vector3_new_ret2, v19, v);
        local Magnitude = (v21 - v16).Magnitude;

        if v20 == nil or Magnitude < v20.D then
            v20 = {
                A = v,
                P = v21,
                D = Magnitude
            };
        end;
    end;

    if v15 < v20.D then
        return nil;
    end;

    local v22 = {
        Open = p12,
        Angle = v20.A,
        Pivot = v20.P,
        Centre = v18,
        Into = -Unit,
        Along = Vector3_new_ret4,
        Half = v15,
        Middle = p12.Position.Y
    };
    v22.Shut = u1.Turn(v22, v20.A) * p12;

    return v22;
end;

function u1.Where(p23, p24) -- Line: 120
    if math.abs(p24.Y - p23.Middle) > 6 then
        return false, false;
    end;

    local v25 = Vector3.new(p24.X, 0, p24.Z) - p23.Centre;
    local v26 = v25:Dot(p23.Into);
    local v27 = v25:Dot(p23.Along);
    local math_abs_ret = math.abs(v27);
    local v28;

    if v26 > 0.5 and v26 < 20 then
        v28 = math_abs_ret < 5.5;
    else
        v28 = false;
    end;

    local v29;

    if v28 then
        v29 = v28;
    elseif v26 > -2.5 and v26 <= 0.5 then
        v29 = math_abs_ret < p23.Half + 1;
    else
        v29 = false;
    end;

    return v28, v29;
end;

function u1.Pass(p30, p31, p32, p33) -- Line: 133
    if p31 or p33 and p32 then
        return true;
    end;

    if p32 then
        return p30 == true;
    end;

    return false;
end;

local u34 = {};
local u35 = {};
local u36 = nil;
local u37 = {};
local u38 = nil;
local u39 = {};

local function warnOnce(p40, p41) -- Line: 150
    -- upvalues: u39 (copy)
    local v42 = p40 .. ":" .. tostring(p41);

    if not u39[v42] then
        u39[v42] = true;
        warn("[JBS] practice doors " .. p40 .. ":", p41);
    end;
end;

local function myRoom() -- Line: 158
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = tonumber(LocalPlayer:GetAttribute("JBS_PracticeRoom"));
    end;

    return LocalPlayer;
end;

local function myRoot() -- Line: 163
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChild("HumanoidRootPart");
    end;

    return LocalPlayer;
end;

local function pose(p43, p44) -- Line: 169
    -- upvalues: u1 (copy)
    p43.Angle = p44;
    local v45 = u1.Turn(p43.Plan, p44) * p43.Plan.Open;

    for _, v in p43.Parts do
        if v.Part.Parent then
            v.Part.CFrame = v45 * v.Rel;
        end;
    end;
end;

local function collide(p46, p47) -- Line: 181
    -- upvalues: Players (copy), u1 (copy)
    local Built = p46.Plan.Built;

    if p46.Swing == nil and (p46.Target ~= nil and p46.Target ~= 0) then
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer = tonumber(LocalPlayer:GetAttribute("JBS_PracticeRoom"));
        end;

        if LocalPlayer == p46.Room then
            Built = true;
        else
            local LocalPlayer2 = Players.LocalPlayer;

            if LocalPlayer2 then
                LocalPlayer2 = LocalPlayer2.Character;
            end;

            if LocalPlayer2 then
                LocalPlayer2 = LocalPlayer2:FindFirstChild("HumanoidRootPart");
            end;

            local v48, v49;

            if LocalPlayer2 then
                v48, v49 = u1.Where(p46.Plan, LocalPlayer2.Position);
            else
                v48 = false;
                v49 = false;
            end;

            p46.Pass = u1.Pass(p46.Pass, v48, v49, p47);
            Built = not p46.Pass;
        end;
    else
        p46.Pass = false;
    end;

    if p46.Leaf.Parent and p46.Leaf.CanCollide ~= Built then
        p46.Leaf.CanCollide = Built;
    end;
end;

local function stepSwings() -- Line: 203
    -- upvalues: u34 (copy), pose (copy), collide (copy), u38 (ref)
    local os_clock_ret = os.clock();
    local v50 = false;

    for _, v in u34 do
        local Swing = v.Swing;

        if Swing then
            local math_clamp_ret = math.clamp((os_clock_ret - Swing.Start) / Swing.Time, 0, 1);
            local v51 = (1 - math.cos(3.141592653589793 * math_clamp_ret)) / 2;
            pose(v, Swing.From + (Swing.To - Swing.From) * v51);

            if math_clamp_ret >= 1 then
                v.Swing = nil;
                collide(v, true);
            else
                v50 = true;
            end;
        end;
    end;

    if not v50 and u38 then
        u38:Disconnect();
        u38 = nil;
    end;
end;

local function startSwings() -- Line: 226
    -- upvalues: u38 (ref), RunService (copy), stepSwings (copy), u39 (copy)
    if u38 then
        return;
    end;

    u38 = RunService.Heartbeat:Connect(function() -- Line: 230
        -- upvalues: stepSwings (ref), u39 (ref)
        local success, result = pcall(stepSwings);

        if not success then
            local v52 = "swing" .. ":" .. tostring(result);

            if not u39[v52] then
                u39[v52] = true;
                warn("[JBS] practice doors swing:", result);
            end;
        end;
    end);
end;

local function setTarget(p53, p54, p55) -- Line: 239
    -- upvalues: pose (copy), collide (copy), u1 (copy), u38 (ref), RunService (copy), stepSwings (copy), u39 (copy)
    local v56 = not p54 and 0 or p53.Plan.Angle;

    if p53.Target == v56 and not p55 then
        return;
    end;

    p53.Target = v56;

    if p55 or math.abs(p53.Angle - v56) < 0.001 then
        p53.Swing = nil;
        pose(p53, v56);
        collide(p53, true);

        return;
    end;

    local v57 = u1.SWING * math.abs(v56 - p53.Angle) / math.abs(p53.Plan.Angle);
    p53.Swing = {
        From = p53.Angle,
        To = v56,
        Start = os.clock(),
        Time = math.max(v57, 0.05)
    };
    collide(p53, false);

    if u38 then
        return;
    end;

    u38 = RunService.Heartbeat:Connect(function() -- Line: 230
        -- upvalues: stepSwings (ref), u39 (ref)
        local success, result = pcall(stepSwings);

        if not success then
            local v58 = "swing" .. ":" .. tostring(result);

            if not u39[v58] then
                u39[v58] = true;
                warn("[JBS] practice doors swing:", result);
            end;
        end;
    end);
end;

local function roomNumber(p59) -- Line: 258
    local Attribute = p59:GetAttribute("Room");

    if typeof(Attribute) == "number" then
        return Attribute;
    end;

    return tonumber(string.match(p59.Name, "^Room(%d+)$"));
end;

local function drop(p60) -- Line: 266
    -- upvalues: u34 (copy)
    local v61 = u34[p60];

    if not v61 then
        return;
    end;

    u34[p60] = nil;

    for _, v in v61.Conns do
        v:Disconnect();
    end;
end;

local function register(u62) -- Line: 277
    -- upvalues: u34 (copy), u35 (copy), u1 (copy), u39 (copy), u2 (copy), setTarget (copy), pose (copy), collide (copy)
    if u34[u62] then
        return u34[u62];
    end;

    local Attribute = u62:GetAttribute("Room");

    if typeof(Attribute) ~= "number" then
        Attribute = tonumber(string.match(u62.Name, "^Room(%d+)$"));
    end;

    local Door = u62:FindFirstChild("Door");
    local SessionLight = u62:FindFirstChild("SessionLight");

    if not (Attribute and (Door and (Door:IsA("BasePart") and (SessionLight and SessionLight:IsA("BasePart"))))) then
        return nil;
    end;

    local u63 = u35[Attribute];

    if u63 == false then
        return nil;
    end;

    if u63 == nil then
        u63 = u1.Swing(Door.CFrame, Door.Size, SessionLight.Position);

        if not u63 then
            u35[Attribute] = false;
            local FullName = u62:GetFullName();
            local v64 = "no hinge for" .. ":" .. tostring(FullName);

            if not u39[v64] then
                u39[v64] = true;
                warn("[JBS] practice doors no hinge for:", FullName);
            end;

            return nil;
        end;

        u63.Built = Door.CanCollide;
        u35[Attribute] = u63;
    end;

    local u65 = {
        Angle = 0,
        Target = nil,
        Swing = nil,
        Pass = false,
        Model = u62,
        Room = Attribute,
        Leaf = Door,
        Parts = {},
        Plan = u63,
        Conns = {}
    };
    local CFrame2 = Door.CFrame;

    for _, child in u62:GetChildren() do
        if child:IsA("BasePart") and u2[child.Name] then
            local Parts = u65.Parts;
            local v66 = {
                Part = child
            };
            local v67;

            if child == Door then
                v67 = CFrame.identity;
            else
                v67 = CFrame2:ToObjectSpace(child.CFrame);
            end;

            v66.Rel = v67;
            table.insert(Parts, v66);
        end;
    end;

    local Conns = u65.Conns;
    local AttributeChangedSignal = u62:GetAttributeChangedSignal("InSession");
    table.insert(Conns, AttributeChangedSignal:Connect(function() -- Line: 309
        -- upvalues: setTarget (ref), u65 (copy), u62 (copy)
        setTarget(u65, u62:GetAttribute("InSession") == true, false);
    end));
    table.insert(u65.Conns, u62.ChildAdded:Connect(function(p68) -- Line: 313
        -- upvalues: Door (copy), u2 (ref), u65 (copy), u63 (ref), pose (ref)
        if p68 ~= Door and (p68:IsA("BasePart") and u2[p68.Name]) then
            local Parts = u65.Parts;
            local v69 = {
                Part = p68,
                Rel = u63.Open:ToObjectSpace(p68.CFrame)
            };
            table.insert(Parts, v69);
            pose(u65, u65.Angle);
        end;
    end));
    u34[u62] = u65;
    local v70 = u62:GetAttribute("InSession") ~= true and 0 or u65.Plan.Angle;
    local _ = u65.Target == v70;
    u65.Target = v70;
    u65.Swing = nil;
    pose(u65, v70);
    collide(u65, true);

    return u65;
end;

local function tryRegister(p71) -- Line: 324
    -- upvalues: register (copy), u39 (copy)
    local success, result = pcall(register, p71);

    if not success then
        local v72 = "room" .. ":" .. tostring(result);

        if not u39[v72] then
            u39[v72] = true;
            warn("[JBS] practice doors room:", result);
        end;
    end;
end;

local function scan() -- Line: 332
    -- upvalues: u36 (ref), u37 (copy), register (copy), u39 (copy), drop (copy), u34 (copy)
    local JazzClub = workspace:FindFirstChild("JazzClub");

    if JazzClub then
        JazzClub = JazzClub:FindFirstChild("PracticeRooms");
    end;

    if JazzClub ~= u36 then
        for _, v in u37 do
            v:Disconnect();
        end;

        table.clear(u37);
        u36 = JazzClub;

        if JazzClub then
            table.insert(u37, JazzClub.ChildAdded:Connect(function(u73) -- Line: 342
                -- upvalues: JazzClub (copy), register (ref), u39 (ref)
                task.defer(function() -- Line: 344
                    -- upvalues: u73 (copy), JazzClub (ref), register (ref), u39 (ref)
                    if u73.Parent == JazzClub and u73:IsA("Model") then
                        local success, result = pcall(register, u73);

                        if not success then
                            local v74 = "room" .. ":" .. tostring(result);

                            if not u39[v74] then
                                u39[v74] = true;
                                warn("[JBS] practice doors room:", result);
                            end;
                        end;
                    end;
                end);
            end));
            table.insert(u37, JazzClub.ChildRemoved:Connect(drop));
        end;
    end;

    local v75 = {};

    for i, v in u34 do
        if i.Parent ~= u36 or v.Leaf.Parent ~= i then
            table.insert(v75, i);
        end;
    end;

    for _, v in v75 do
        local v76 = u34[v];

        if v76 then
            u34[v] = nil;

            for _, v2 in v76.Conns do
                v2:Disconnect();
            end;
        end;
    end;

    if u36 then
        for _, child in u36:GetChildren() do
            if child:IsA("Model") and not u34[child] then
                local success, result = pcall(register, child);

                if not success then
                    local v77 = "room" .. ":" .. tostring(result);

                    if not u39[v77] then
                        u39[v77] = true;
                        warn("[JBS] practice doors room:", result);
                    end;
                end;
            end;
        end;
    end;
end;

local function passAll() -- Line: 372
    -- upvalues: u34 (copy), collide (copy)
    for _, v in u34 do
        if v.Swing == nil and (v.Target ~= nil and v.Target ~= 0) then
            collide(v, false);
        end;
    end;
end;

function u1.Start() -- Line: 380
    -- upvalues: Players (copy), passAll (copy), u39 (copy), scan (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer:GetAttributeChangedSignal("JBS_PracticeRoom"):Connect(function() -- Line: 384
            -- upvalues: passAll (ref), u39 (ref)
            local success, result = pcall(passAll);

            if not success then
                local v78 = "practice" .. ":" .. tostring(result);

                if not u39[v78] then
                    u39[v78] = true;
                    warn("[JBS] practice doors practice:", result);
                end;
            end;
        end);
    end;

    local success, result = pcall(scan);

    if not success then
        local v79 = "check" .. ":" .. tostring(result);

        if not u39[v79] then
            u39[v79] = true;
            warn("[JBS] practice doors check:", result);
        end;
    end;

    task.spawn(function() -- Line: 395
        -- upvalues: scan (ref), u39 (ref), passAll (ref)
        local v80 = 0;

        while true do
            v80 = v80 + task.wait(0.2);

            if v80 >= 1 then
                v80 = 0;
                local success2, result2 = pcall(scan);

                if not success2 then
                    local v81 = "check" .. ":" .. tostring(result2);

                    if not u39[v81] then
                        u39[v81] = true;
                        warn("[JBS] practice doors check:", result2);
                    end;
                end;
            end;

            local success2, result2 = pcall(passAll);

            if not success2 then
                local v82 = "pass" .. ":" .. tostring(result2);

                if not u39[v82] then
                    u39[v82] = true;
                    warn("[JBS] practice doors pass:", result2);
                end;
            end;
        end;
    end);
end;

function u1.DevState() -- Line: 416
    -- upvalues: u34 (copy)
    local v83 = {};

    for i, v in u34 do
        local Name = i.Name;
        local v84 = {
            Room = v.Room,
            InSession = i:GetAttribute("InSession") == true
        };
        local v85;

        if v.Swing == nil and v.Target ~= nil then
            v85 = v.Target ~= 0;
        else
            v85 = false;
        end;

        v84.Shut = v85;
        v84.Swinging = v.Swing ~= nil;
        v84.Angle = math.deg(v.Angle);
        v84.ShutAngle = math.deg(v.Plan.Angle);
        v84.Collides = v.Leaf.CanCollide;
        v84.LetsMeThrough = v.Pass;
        v84.Parts = #v.Parts;
        v84.Pivot = v.Plan.Pivot;
        v84.LeafAt = v.Leaf.Position;
        v83[Name] = v84;
    end;

    return v83;
end;

return u1;