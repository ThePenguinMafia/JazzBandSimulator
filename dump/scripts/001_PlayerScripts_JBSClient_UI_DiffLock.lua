-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Progression = require(Shared.Progression);
local Timing = require(Shared.Timing);
local Kit = require(script.Parent:WaitForChild("Kit"));
local u1 = {};

local function reputation() -- Line: 14
    -- upvalues: Kit (copy)
    local Ctx = Kit.Ctx;
    local v2 = Ctx and Ctx.State and Ctx.State.Profile;

    return type(v2) == "table" and v2.Reputation or 0;
end;

function u1.Needs(p3) -- Line: 21
    -- upvalues: Progression (copy), Kit (copy)
    local Ctx = Kit.Ctx;
    local v4 = Ctx and Ctx.State and Ctx.State.Profile;

    return Progression.DifficultyLock(p3, type(v4) == "table" and (v4.Reputation or 0) or 0);
end;

function u1.Message(p5) -- Line: 26
    -- upvalues: u1 (copy), Timing (copy), Kit (copy)
    local v6, v7 = u1.Needs(p5);

    if not v6 then
        return nil;
    end;

    local string_format = string.format;
    local v8 = Timing.DifficultyName(p5);
    local Ctx = Kit.Ctx;
    local v9 = Ctx and Ctx.State and Ctx.State.Profile;
    local v10 = type(v9) == "table" and (v9.Reputation or 0) or 0;

    return string_format("%s opens at the rank %s (%d reputation). You have %d.", v8, v6, v7, (math.floor(v10)));
end;

function u1.Dress(u11, u12) -- Line: 37
    -- upvalues: u1 (copy), Kit (copy)
    local u13 = nil;

    local function refresh() -- Line: 39
        -- upvalues: u1 (ref), u12 (copy), u13 (ref), Kit (ref), u11 (copy)
        local v14 = u1.Needs(u12) ~= nil;

        if v14 and not u13 then
            u13 = Kit.new("TextLabel", {
                Name = "RankLock",
                BackgroundTransparency = 1,
                Text = "🔒",
                TextSize = 11,
                AutoLocalize = false,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, 2, 0, -5),
                Size = UDim2.fromOffset(15, 15),
                TextColor3 = Color3.new(1, 1, 1),
                ZIndex = u11.ZIndex + 6,
                Parent = u11
            });
            u13:SetAttribute("OverlapOK", true);
        end;

        if u13 then
            u13.Visible = v14;
        end;

        u11:SetAttribute("RankLocked", v14);
    end;

    refresh();

    return refresh;
end;

return u1;