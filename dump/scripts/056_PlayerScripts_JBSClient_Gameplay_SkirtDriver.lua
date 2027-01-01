-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local DressMesh = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("DressMesh"));
local u1 = nil;
pcall(function() -- Line: 47
    -- upvalues: u1 (ref)
    u1 = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Detail"));
end);
local u2 = {};
local Driven = DressMesh.Driven;
local u3 = Enum.RenderPriority.Camera.Value + 20;
local u4 = {};
local u5 = {};
local u6 = false;
local u7 = 0;
local u8 = 0;
local u9 = DressMesh.NewOut();
local table_create_ret = table.create(6, 0);
local u10 = {
    Us = 0,
    LastUs = 0,
    Driven = 0,
    Writes = 0,
    Computed = 0,
    Hidden = 0,
    Culled = 0
};
local u11;

if u1 then
    local success, result = pcall(u1.Low);

    if success then
        success = result == true;
    end;

    u11 = success;
    pcall(function() -- Line: 68
        -- upvalues: u1 (ref), u11 (ref)
        u1.Changed:Connect(function(p12) -- Line: 69
            -- upvalues: u11 (ref)
            u11 = p12 == true;
        end);
    end);
else
    u11 = false;
end;

local function attached(p13) -- Line: 76
    -- upvalues: Driven (copy)
    if not (p13.Skirt.Parent and (p13.Lower.Parent and (p13.LegL.Parent and p13.LegR.Parent))) then
        return false;
    end;

    for _, v in Driven do
        if not p13.Bones[v].Parent then
            return false;
        end;
    end;

    return true;
end;

local function inGame(p14) -- Line: 89
    if p14.Skirt:IsDescendantOf(game) then
        p14.Gone = false;

        return true;
    end;

    if p14.Gone then
        return false;
    end;

    p14.Gone = true;

    return true;
end;

local function resolve(p15) -- Line: 103
    p15.Dirty = false;
    local Watch = p15.Watch;
    local Props = p15.Props;
    table.clear(Watch);
    table.clear(Props);
    p15.Shown = false;
    local Vp = p15.Vp;

    while Vp do
        if Vp:IsA("PlayerGui") or Vp:IsA("CoreGui") then
            p15.Shown = true;

            return;
        end;

        if Vp:IsA("GuiObject") then
            table.insert(Watch, Vp);
            table.insert(Props, "Visible");
        elseif Vp:IsA("LayerCollector") then
            table.insert(Watch, Vp);
            table.insert(Props, "Enabled");
        end;

        Vp = Vp.Parent;
    end;
end;

local function shown(p16) -- Line: 127
    if not p16.Shown then
        return false;
    end;

    local Watch = p16.Watch;
    local Props = p16.Props;

    for i = 1, #Watch do
        if not Watch[i][Props[i]] then
            return false;
        end;

        local _ = i;
    end;

    return true;
end;

local function bindVp(u17) -- Line: 142
    local v18 = u17.Skirt:FindFirstAncestorWhichIsA("ViewportFrame");

    if v18 == u17.Vp then
        return;
    end;

    if u17.Anc then
        u17.Anc:Disconnect();
        u17.Anc = nil;
    end;

    u17.Vp = v18;
    u17.Dirty = true;

    if v18 then
        u17.Anc = v18.AncestryChanged:Connect(function() -- Line: 153
            -- upvalues: u17 (copy)
            u17.Dirty = true;
        end);
    end;
end;

local function drive(p19, p20) -- Line: 162
    -- upvalues: DressMesh (copy), table_create_ret (copy), u9 (copy), Driven (copy)
    if p20 then
        local CFrame2 = p19.Lower.CFrame;
        local _, _, _, v21, v22, v23, v24, v25, v26, v27, v28, v29 = CFrame2:ToObjectSpace(p19.LegL.CFrame):GetComponents();
        local v30, v31, v32 = DressMesh.Angles(-1, v21, v22, v23, v24, v25, v26, v27, v28, v29);
        local _, _, _, v33, v34, v35, v36, v37, v38, v39, v40, v41 = CFrame2:ToObjectSpace(p19.LegR.CFrame):GetComponents();
        local v42, v43, v44 = DressMesh.Angles(1, v33, v34, v35, v36, v37, v38, v39, v40, v41);
        table_create_ret[1] = v30;
        table_create_ret[2] = v31;
        table_create_ret[3] = v32;
        table_create_ret[4] = v42;
        table_create_ret[5] = v43;
        table_create_ret[6] = v44;

        if DressMesh.Changed(p19.Last, table_create_ret) then
            DressMesh.Bones(v30, v31, v32, v42, v43, v44, u9);
            local T = p19.T;

            for _, v in Driven do
                local v45 = p19.Q[v];
                local v46 = u9[v];
                local v47, v48, v49, v50 = DressMesh.Conjugate(v45.W, v45.X, v45.Y, v45.Z, v46.W, v46.X, v46.Y, v46.Z);
                T[v] = CFrame.new(0, 0, 0, v48, v49, v50, v47);
            end;

            local v51 = p19.Last or table.create(6, 0);
            table.move(table_create_ret, 1, 6, 1, v51);
            p19.Last = v51;
            p19.Press = u9.Press;

            for _, v in Driven do
                p19.Bones[v].Transform = T[v];
            end;

            return true;
        end;

        if p19.Preview then
            return false;
        end;
    end;

    local T = p19.T;

    for _, v in Driven do
        p19.Bones[v].Transform = T[v];
    end;

    return false;
end;

local function rest(p52) -- Line: 197
    p52.Transform = CFrame.identity;
end;

local function release(p53) -- Line: 203
    -- upvalues: u5 (copy), Driven (copy), rest (copy)
    if p53.Anc then
        p53.Anc:Disconnect();
        p53.Anc = nil;
    end;

    if u5[p53.Rec] == p53 then
        u5[p53.Rec] = nil;
    end;

    for _, v in Driven do
        local v54 = p53.Bones[v];

        if v54 and v54.Parent then
            pcall(rest, v54);
        end;
    end;
end;

local function unbindIfEmpty() -- Line: 220
    -- upvalues: u4 (copy), u6 (ref), RunService (copy)
    if #u4 == 0 and u6 then
        u6 = false;
        RunService:UnbindFromRenderStep("JBS_Skirts");
    end;
end;

local function onFrame() -- Line: 227
    -- upvalues: u7 (ref), u4 (copy), resolve (copy), DressMesh (copy), u11 (ref), attached (copy), bindVp (copy), drive (copy), release (copy), u10 (copy), u6 (ref), RunService (copy)
    local os_clock_ret = os.clock();
    u7 = u7 + 1;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v55, v56, v57;

    if workspace_CurrentCamera then
        v55 = workspace_CurrentCamera.CFrame.Position;
        v56 = workspace_CurrentCamera.ViewportSize;
        local v58 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
        v57 = math.tan(v58);
    else
        v55 = nil;
        v56 = nil;
        v57 = 1;
    end;

    local v59 = u7 % 30 == 0;
    local v60 = 1;
    local v61 = 0;
    local v62 = 0;
    local v63 = 0;
    local v64 = 0;
    local v65 = 0;

    while true do
        if v60 > #u4 then
            local v66 = (os.clock() - os_clock_ret) * 1000000;
            local v67 = u10.Us * 0.9 + v66 * 0.1;
            u10.LastUs = v66;
            u10.Us = v67;
            u10.Driven = v63;
            u10.Writes = v65;
            u10.Computed = v64;
            u10.Hidden = v61;
            u10.Culled = v62;

            if #u4 == 0 and u6 then
                u6 = false;
                RunService:UnbindFromRenderStep("JBS_Skirts");
            end;

            return;
        end;

        local v68 = u4[v60];
        local v69 = 0;

        if v68.Preview then
            if v68.Dirty then
                resolve(v68);
            end;

            if v68.Vp == nil then
                v69 = 2;
            else
                local v70;

                if v68.Shown then
                    local Watch = v68.Watch;
                    local Props = v68.Props;
                    v70 = true;

                    for i = 1, #Watch do
                        if not Watch[i][Props[i]] then
                            v70 = false;
                            break;
                        end;

                        local _ = i;
                    end;
                else
                    v70 = false;
                end;

                if v70 then
                    v69 = 2;
                else
                    v61 = v61 + 1;
                end;
            end;
        else
            local v71;

            if v55 then
                local Position = v68.Lower.Position;
                local Magnitude = (Position - v55).Magnitude;
                local v72;

                if DressMesh.Far(Magnitude, u11) then
                    v72 = true;
                else
                    local v73 = workspace_CurrentCamera:WorldToViewportPoint(Position);
                    v72 = DressMesh.OnScreen(v73.X, v73.Y, v73.Z, v56.X, v56.Y, v57);
                end;

                v71 = DressMesh.Every(Magnitude, v72, u11, false);
            else
                v71 = 1;
            end;

            if v71 <= 0 then
                v62 = v62 + 1;
            elseif v71 == 1 or (v68.Last == nil or (v68.Drawn ~= u7 - 1 or (u7 + v68.Id) % v71 == 0)) then
                v69 = 2;
            else
                v69 = 1;
            end;
        end;

        local v74;

        if v69 == 2 or v59 then
            v74 = attached(v68);

            if v74 then
                v74 = not v59;

                if not v74 then
                    if v68.Skirt:IsDescendantOf(game) then
                        v68.Gone = false;
                        v74 = true;
                    elseif v68.Gone then
                        v74 = false;
                    else
                        v68.Gone = true;
                        v74 = true;
                    end;
                end;
            end;

            if v74 and (v59 and v68.Preview) then
                bindVp(v68);
            end;
        else
            v74 = true;
        end;

        if v74 and v69 > 0 then
            v63 = v63 + 1;
            local success, result = pcall(drive, v68, v69 == 2);

            if success then
                v68.Drawn = u7;

                if result then
                    v64 = v64 + 1;
                end;

                if result or not v68.Preview then
                    v65 = v65 + 1;
                end;
            else
                v68.Errors = v68.Errors + 1;

                if v68.Errors == 1 then
                    warn("[JBS] skirt driver:", result);
                end;

                if v68.Errors < 3 then
                    v74 = true;
                else
                    v74 = false;
                end;
            end;
        end;

        if v74 then
            v60 = v60 + 1;
        else
            table.remove(u4, v60);
            release(v68);
        end;
    end;
end;

local function restOf(p75, p76) -- Line: 312
    local CFrame_identity = CFrame.identity;

    while p75 and p75 ~= p76 do
        if not p75:IsA("Bone") then
            return nil;
        end;

        CFrame_identity = p75.CFrame * CFrame_identity;
        p75 = p75.Parent;
    end;

    if p75 == p76 then
        return CFrame_identity.Rotation;
    end;

    return nil;
end;

local function add(p77, p78, p79) -- Line: 325
    -- upvalues: Driven (copy), DressMesh (copy), restOf (copy), u8 (ref), bindVp (copy), u4 (copy), u5 (copy), u6 (ref), RunService (copy), u3 (copy), onFrame (copy), drive (copy)
    local Outfit = p77.Outfit;

    if Outfit then
        Outfit = Outfit:FindFirstChild("DressSkirt") or Outfit:FindFirstChild("Skirt");
    end;

    if not (Outfit and Outfit:IsA("MeshPart")) then
        return false;
    end;

    local LowerTorso = p78:FindFirstChild("LowerTorso");
    local LeftUpperLeg = p78:FindFirstChild("LeftUpperLeg");
    local RightUpperLeg = p78:FindFirstChild("RightUpperLeg");

    if not (LowerTorso and (LeftUpperLeg and (RightUpperLeg and (LowerTorso:IsA("BasePart") and (LeftUpperLeg:IsA("BasePart") and RightUpperLeg:IsA("BasePart")))))) then
        return false;
    end;

    local Rotation = LowerTorso.CFrame:ToObjectSpace(Outfit.CFrame).Rotation;
    local v80 = {
        Errors = 0,
        Gone = false,
        Press = 0,
        Drawn = -1,
        Shown = false,
        Dirty = false,
        Rec = p77,
        Skirt = Outfit,
        Lower = LowerTorso,
        LegL = LeftUpperLeg,
        LegR = RightUpperLeg,
        Preview = p79 == true,
        Bones = {},
        Q = {},
        T = {},
        Watch = {},
        Props = {}
    };

    for _, v in Driven do
        local v81 = Outfit:FindFirstChild(DressMesh.BoneNames[v], true);
        local v82 = v81 and v81:IsA("Bone") and restOf(v81, Outfit);

        if not v82 then
            return false;
        end;

        local _, _, _, v83, v84, v85, v86, v87, v88, v89, v90, v91 = (Rotation * v82):GetComponents();
        local v92, v93, v94, v95 = DressMesh.QuatOf(v83, v84, v85, v86, v87, v88, v89, v90, v91);
        v80.Bones[v] = v81;
        v80.Q[v] = {
            W = v92,
            X = v93,
            Y = v94,
            Z = v95
        };
        v80.T[v] = CFrame.identity;
    end;

    for _, v in Driven do
        v80.Bones[v].Transform = CFrame.identity;
    end;

    u8 = u8 + 1;
    v80.Id = u8;

    if v80.Preview then
        bindVp(v80);
    end;

    table.insert(u4, v80);
    u5[p77] = v80;

    if not u6 then
        RunService:BindToRenderStep("JBS_Skirts", u3, onFrame);
        u6 = true;
    end;

    pcall(drive, v80, true);

    return true;
end;

function u2.Add(p96, p97, p98) -- Line: 377
    -- upvalues: u2 (copy), add (copy)
    if not p96 then
        return false;
    end;

    u2.Remove(p96);

    if not p97 then
        return false;
    end;

    local success, result = pcall(add, p96, p97, p98);

    if success then
        return result == true;
    end;

    warn("[JBS] skirt driver:", result);

    return false;
end;

function u2.Remove(p99) -- Line: 393
    -- upvalues: u5 (copy), u4 (copy), release (copy), u6 (ref), RunService (copy)
    if p99 then
        p99 = u5[p99];
    end;

    if not p99 then
        return;
    end;

    local table_find_ret = table.find(u4, p99);

    if table_find_ret then
        table.remove(u4, table_find_ret);
    end;

    release(p99);

    if #u4 == 0 and u6 then
        u6 = false;
        RunService:UnbindFromRenderStep("JBS_Skirts");
    end;
end;

function u2.DevState() -- Line: 411
    -- upvalues: u4 (copy), u7 (ref), u6 (ref), u3 (copy), u11 (ref), u10 (copy)
    local v100 = 0;
    local v101 = {};

    for _, v in u4 do
        if v.Preview then
            v100 = v100 + 1;
        end;

        local v102 = {
            Id = v.Id,
            Preview = v.Preview
        };
        local v103;

        if v.Last then
            v103 = table.clone(v.Last);
        else
            v103 = nil;
        end;

        v102.Angles = v103;
        v102.Press = v.Press;
        v102.Errors = v.Errors;
        v102.Drawn = v.Drawn == u7;
        v102.InViewport = v.Vp ~= nil;
        table.insert(v101, v102);
    end;

    return {
        Count = #u4,
        Previews = v100,
        Connected = u6,
        Priority = u3,
        Low = u11,
        Us = u10.Us,
        LastUs = u10.LastUs,
        UsPerSkirt = u10.Us / math.max(1, u10.Driven),
        Driven = u10.Driven,
        Writes = u10.Writes,
        Computed = u10.Computed,
        Hidden = u10.Hidden,
        Culled = u10.Culled,
        Entries = v101
    };
end;

return u2;