-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local WindSize = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("WindSize"));
local v1 = {};
local u2 = {};
local u3 = {};

local function fitPart(p4, p5, p6, p7) -- Line: 17
    -- upvalues: WindSize (copy)
    local v8 = p5:ToObjectSpace(p4.CFrame);
    local Vector3_new_ret = Vector3.new(p6.Axis[1], p6.Axis[2], p6.Axis[3]);
    local v9, v10, v11 = WindSize.Move(p6, p7, v8.X, v8.Y, v8.Z);
    local Size = p4.Size;
    local v12 = Size.X * WindSize.Factor(p6, v8.RightVector:Dot(Vector3_new_ret));
    local v13 = Size.Y * WindSize.Factor(p6, v8.UpVector:Dot(Vector3_new_ret));
    local v14 = Size.Z * WindSize.Factor(p6, v8.LookVector:Dot(Vector3_new_ret));
    p4.Size = Vector3.new(v12, v13, v14);
    p4.CFrame = p5 * (v8.Rotation + Vector3.new(v9, v10, v11));
end;

function v1.Template(p15) -- Line: 32
    -- upvalues: WindSize (copy), u2 (copy), fitPart (copy)
    local v16;

    if p15:IsA("Model") and p15.PrimaryPart ~= nil then
        v16 = WindSize.Spec(p15.Name) or nil;
    else
        v16 = nil;
    end;

    if not v16 then
        return p15;
    end;

    local v17 = #p15:GetDescendants();
    local v18 = u2[p15];

    if v18 and v18.Count == v17 then
        return v18.Model;
    end;

    if v18 then
        v18.Model:Destroy();
    end;

    local v19 = p15:Clone();
    local PrimaryPart = v19.PrimaryPart;

    for _, descendant in v19:GetDescendants() do
        if descendant:IsA("BasePart") and descendant ~= PrimaryPart then
            fitPart(descendant, PrimaryPart.CFrame, v16, v16.Pivot);
        end;
    end;

    u2[p15] = {
        Model = v19,
        Count = v17
    };

    return v19;
end;

function v1.Sync(p20, p21, p22) -- Line: 56
    -- upvalues: WindSize (copy), fitPart (copy), u3 (copy)
    local v23 = WindSize.Spec(p21:GetAttribute("InstrumentId"));

    if v23 and (v23.Rest and (p21:IsA("Model") and p21.PrimaryPart)) then
        local PrimaryPart = p21.PrimaryPart;
        local CFrame = PrimaryPart.CFrame;

        for _, child in p21:GetChildren() do
            if child:IsA("Model") and WindSize.Spec(child.Name) == v23 then
                local v24 = {};

                for _, descendant in child:GetDescendants() do
                    if descendant:IsA("BasePart") and (descendant ~= PrimaryPart and not descendant:GetAttribute("JBS_WindFit")) then
                        table.insert(v24, descendant);
                    elseif descendant:IsA("WeldConstraint") and (descendant.Part0 and (descendant.Part1 and (descendant.Part0.Anchored and descendant.Part1.Anchored))) then
                        descendant:Destroy();
                    end;
                end;

                for _, v in v24 do
                    v:SetAttribute("JBS_WindFit", true);
                    fitPart(v, CFrame, v23, v23.Rest);
                end;
            end;
        end;
    end;

    local v25 = WindSize.Spec(p22);
    local v26 = v25 and v25.StandOut or 0;

    if v26 <= 0 and not u3[p20] then
        return;
    end;

    local v27 = p21.Parent and p21.Parent.Parent;
    local v28;

    if v27 then
        v28 = v27:FindFirstChild("MusicStands");
    else
        v28 = v27;
    end;

    if v27 then
        v27 = v27:FindFirstChild("Markers");
    end;

    if v28 then
        v28 = v28:FindFirstChild("Stand_" .. p20);
    end;

    if v27 then
        v27 = v27:FindFirstChild(p20);
    end;

    if not (v28 and (v27 and v27:GetAttribute("Spot") ~= "Mic")) then
        return;
    end;

    local v29;

    if v26 > 0 then
        v29 = v26;
    else
        v29 = u3[p20];
    end;

    for _, descendant in v28:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Anchored then
            local v30 = WindSize.StandShift(-v27.CFrame:PointToObjectSpace(descendant.Position).Z, v26, v29);

            if v30 ~= 0 then
                descendant.CFrame = descendant.CFrame + v27.CFrame.LookVector * v30;
            end;
        end;
    end;

    if v26 <= 0 then
        v26 = nil;
    end;

    u3[p20] = v26;
end;

return v1;