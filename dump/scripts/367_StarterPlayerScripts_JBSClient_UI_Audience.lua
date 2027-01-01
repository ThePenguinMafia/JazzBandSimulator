-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Progression = require(Shared.Progression);
local Chairs = require(Shared.Chairs);
local Config = require(Shared.Config);
local u1 = {};
local u2 = {
    ["🫰"] = "🎶"
};

local function iconOf(p3) -- Line: 26
    -- upvalues: u2 (copy)
    if p3 then
        p3 = p3.Icon;
    end;

    return u2[p3] or p3;
end;

local u4 = {
    Dance = true,
    Facepalm = true,
    Surprise = true
};
local u5 = Config.Audience.TipMinAccountDays or 3;
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local UserInputService = game:GetService("UserInputService");
local SoloTurn = require(Shared.SoloTurn);
local DuetWords = require(Shared.DuetWords);
local DuetSides = require(script.Parent:WaitForChild("DuetSides"));
local TomatoFx = require(script.Parent:WaitForChild("TomatoFx"));
local RoseModel = require(script.Parent:WaitForChild("RoseModel"));
local SnowFx = require(script.Parent:WaitForChild("SnowFx"));
local Throwables = require(Shared.Throwables);
local ThrowFx = require(script.Parent:WaitForChild("ThrowFx"));
local ThrowPicker = require(script.Parent:WaitForChild("ThrowPicker"));
local FireWord = require(script.Parent:WaitForChild("FireWord"));
local Device = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Device"));
local Detail = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Detail"));
local u6 = {
    Flower = "🌹",
    Tomato = "🍅",
    Snowball = "❄️"
};
local u7 = {
    Tomato = {
        Name = "Tomato",
        Hit = "Splat!"
    },
    Snowball = {
        Name = "Snowball",
        Many = "snowballs",
        Hit = "Poof!",
        Capped = true
    }
};
local Color3_fromRGB_ret = Color3.fromRGB(72, 122, 58);

local function fxPart(p8, p9, p10, p11) -- Line: 100
    local Part = Instance.new("Part");
    Part.Name = p8;
    Part.Shape = p9 or Enum.PartType.Block;
    Part.Size = p10;
    Part.Color = p11;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    pcall(function() -- Line: 114
        -- upvalues: Part (copy)
        Part.AudioCanCollide = false;
    end);

    return Part;
end;

local function buildBouquet(p12) -- Line: 121
    -- upvalues: fxPart (copy), Color3_fromRGB_ret (copy)
    local Model = Instance.new("Model");
    Model.Name = "Bouquet";
    local v13 = fxPart("Root", nil, Vector3.new(0.2, 0.2, 0.2), Color3.new());
    v13.Transparency = 1;
    v13.CFrame = CFrame.identity;
    v13.Parent = Model;
    local v14 = fxPart("Stems", Enum.PartType.Cylinder, Vector3.new(2, 0.34, 0.34), Color3_fromRGB_ret);
    v14.CFrame = CFrame.new(0, -0.1, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
    v14.Parent = Model;
    local v15 = fxPart("Wrap", Enum.PartType.Cylinder, Vector3.new(1.1, 0.66, 0.66), Color3.fromRGB(233, 216, 182));
    v15.CFrame = CFrame.new(0, 0.05, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
    v15.Parent = Model;
    local v16 = fxPart("Ribbon", Enum.PartType.Cylinder, Vector3.new(0.16, 0.7, 0.7), Color3.fromRGB(140, 28, 48));
    v16.CFrame = CFrame.new(0, -0.3, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
    v16.Parent = Model;
    local v17 = {
        { Vector3.new(0, 1.2, 0), Color3.fromRGB(196, 38, 58) },
        { Vector3.new(0.3, 1.05, 0.12), Color3.fromRGB(232, 122, 150) },
        { Vector3.new(-0.28, 1.06, -0.12), Color3.fromRGB(246, 236, 220) },
        { Vector3.new(0.06, 1.02, -0.32), Color3.fromRGB(242, 182, 109) },
        { Vector3.new(-0.08, 1.08, 0.32), Color3.fromRGB(196, 38, 58) }
    };

    for i = 1, p12 and 3 or #v17 do
        local v18 = fxPart("Bloom", Enum.PartType.Ball, Vector3.new(0.56, 0.56, 0.56), v17[i][2]);
        v18.CFrame = CFrame.new(v17[i][1]);
        v18.Parent = Model;
        local _ = i;
    end;

    Model.PrimaryPart = v13;

    return Model;
end;

local function buildTomato() -- Line: 154
    -- upvalues: fxPart (copy), Color3_fromRGB_ret (copy)
    local Model = Instance.new("Model");
    Model.Name = "Tomato";
    local v19 = fxPart("Fruit", Enum.PartType.Ball, Vector3.new(1, 1, 1), Color3.fromRGB(206, 44, 34));
    v19.CFrame = CFrame.identity;
    v19.Parent = Model;
    local v20 = fxPart("Stalk", Enum.PartType.Cylinder, Vector3.new(0.24, 0.12, 0.12), Color3_fromRGB_ret);
    v20.CFrame = CFrame.new(0, 0.55, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
    v20.Parent = Model;

    for i = 0, 2 do
        local v21 = fxPart("Leaf", nil, Vector3.new(0.5, 0.05, 0.14), Color3_fromRGB_ret);
        v21.CFrame = CFrame.new(0, 0.48, 0) * CFrame.Angles(0, i * 3.141592653589793 / 3, 0);
        v21.Parent = Model;
        local _ = i;
    end;

    Model.PrimaryPart = v19;

    return Model;
end;

local u22 = {
    {
        0.82,
        0.3,
        0.3,
        0.3,
        Color3.fromRGB(150, 184, 228)
    },
    {
        0.5,
        0.52,
        0.94,
        0.94,
        Color3.fromRGB(150, 184, 228)
    },
    {
        0.79,
        0.28,
        0.26,
        0.26,
        Color3.fromRGB(226, 237, 252)
    },
    {
        0.455,
        0.475,
        0.84,
        0.84,
        Color3.fromRGB(198, 219, 245)
    },
    {
        0.42,
        0.44,
        0.74,
        0.74,
        Color3.fromRGB(250, 252, 255)
    }
};

local function snowballIcon(p23, p24, p25) -- Line: 182
    -- upvalues: u22 (copy)
    local Frame = p23.new("Frame", {
        Name = "SnowballIcon",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        ZIndex = p25,
        Parent = p24
    });

    for i, v in u22 do
        p23.new("Frame", {
            BorderSizePixel = 0,
            Name = "Disc" .. i,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(v[1], v[2]),
            Size = UDim2.fromScale(v[3], v[4]),
            BackgroundColor3 = v[5],
            ZIndex = p25,
            Parent = Frame
        }, { p23.corner(UDim.new(1, 0)) });
    end;

    return Frame;
end;

local function fadeAway(u26, p27, u28, u29) -- Line: 192
    -- upvalues: TweenService (copy)
    task.delay(p27, function() -- Line: 193
        -- upvalues: u26 (copy), u29 (copy), TweenService (ref), u28 (copy)
        if not u26.Parent then
            if u29 then
                u29();
            end;

            return;
        end;

        for _, descendant in u26:GetDescendants() do
            if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                TweenService:Create(descendant, TweenInfo.new(u28), {
                    Transparency = 1
                }):Play();
            end;
        end;

        if u26:IsA("BasePart") then
            TweenService:Create(u26, TweenInfo.new(u28), {
                Transparency = 1
            }):Play();
        end;

        task.delay(u28 + 0.05, function() -- Line: 208
            -- upvalues: u26 (ref), u29 (ref)
            u26:Destroy();

            if u29 then
                u29();
            end;
        end);
    end);
end;

local u30 = {
    Perfect = {
        Tone = "Perfect",
        Rays = 18,
        Sparks = 24,
        From = 3,
        Tilt = -8,
        Jolt = 11,
        Dust = 8,
        Ring = true,
        Shine = true,
        Fan = 15,
        Confetti = 34,
        Flash = true,
        Shines = 3,
        Pulse = true,
        Sounds = { { "GradeHigh", 0.85, 0 } }
    },
    Great = {
        Tone = "Great",
        Rays = 10,
        Sparks = 12,
        From = 2.7,
        Tilt = -7,
        Jolt = 9,
        Dust = 6,
        Ring = true,
        Shine = true,
        Fan = 11,
        Confetti = 0,
        Shines = 2,
        Pulse = true,
        Sounds = { { "LevelUp", 0.75, 0 } }
    },
    Ok = {
        Tone = "Good",
        Rays = 0,
        Sparks = 8,
        From = 2.3,
        Tilt = -6,
        Jolt = 6,
        Dust = 4,
        Shine = true,
        Fan = 7,
        Faint = true,
        Confetti = 0,
        Shines = 1,
        Pulse = true,
        Sounds = { { "Confirm", 0.7, 0 } }
    },
    Rough = {
        Tone = "Miss",
        Rays = 0,
        Sparks = 0,
        From = 2.6,
        Tilt = 4,
        Jolt = 12,
        Dust = 8,
        Drop = true,
        Fan = 0,
        Confetti = 0,
        Shines = 0,
        Sounds = { { "Miss", 1, 0 }, { "BrassFlub", 0.3, 0.08 } }
    }
};
local u31 = {
    Rays = 10,
    Sparks = 12,
    Confetti = 20,
    Dust = 4
};
local u32 = {
    Color3.fromRGB(255, 211, 92),
    Color3.fromRGB(255, 244, 214),
    Color3.fromRGB(235, 92, 120),
    Color3.fromRGB(86, 196, 214),
    Color3.fromRGB(140, 214, 110)
};

local function startSoloWords(u33, u34) -- Line: 273
    -- upvalues: Players (copy), SoloTurn (copy), u30 (copy), Debris (copy), FireWord (copy), u32 (copy), UserInputService (copy), Device (copy), Detail (copy), u31 (copy), u1 (copy), DuetWords (copy), TweenService (copy)
    local Kit = u33.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local u35 = {
        Live = nil,
        Last = nil,
        Shown = 0
    };

    local function room(p36) -- Line: 281
        -- upvalues: u33 (copy), Kit (copy), Players (ref), SoloTurn (ref), u30 (ref)
        local Overlay = u33.Layers.Overlay;
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local Base = Kit.Base;
        local v37 = Kit.TopInset + 8;
        local v38 = Base.Y * 0.46;
        local v39 = Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

        for i, v in {
            JBS_Rhythm = "Highway",
            JBS_Improv = "Panel"
        } do
            local v40;

            if v39 then
                v40 = v39:FindFirstChild(i);
            else
                v40 = v39;
            end;

            local v41 = v40 and v40.Enabled and v40:FindFirstChild(v);

            if v41 and v41.Visible then
                local v42 = v ~= "Highway" and 0 or (tonumber(v40:GetAttribute("RoomH")) or v41.AbsoluteSize.Y);
                local v43;

                if v == "Highway" then
                    v43 = v40.AbsoluteSize.Y - 8 - v42;
                else
                    v43 = v41.AbsolutePosition.Y - v40.AbsolutePosition.Y;
                end;

                v38 = math.min(v38, v43 / math_max_ret - 8);

                if not Kit.Narrow then
                    v37 = 6;
                end;
            end;
        end;

        local v44 = Kit.laneColumns();

        if v44 then
            v37 = v44.Left.Y;
            v38 = v44.Left.Y + math.max(v44.Left.H, 150);
        end;

        local v45 = u33.Root and u33.Root:FindFirstChild("Banners", true);
        local v46;

        if v45 then
            v46 = v45:FindFirstChildOfClass("UIListLayout");
        else
            v46 = v45;
        end;

        if v46 and v46.AbsoluteContentSize.Y > 1 then
            local v47 = (v45.AbsolutePosition.Y - Overlay.AbsolutePosition.Y + v46.AbsoluteContentSize.Y) / math_max_ret + 6;

            if v38 - v47 >= 92 then
                v37 = math.max(v37, v47);
            end;
        end;

        local v48 = false;
        local v49;

        if Kit.Narrow == true and not v44 then
            v49 = Overlay:FindFirstChild("ThrowBar");
        else
            v49 = nil;
        end;

        if v49 and (v49.Visible and v49.AbsoluteSize.Y > 1) then
            local v50 = (v49.AbsolutePosition.Y - Overlay.AbsolutePosition.Y + v49.AbsoluteSize.Y) / math_max_ret + 6;

            if Kit.bandStacks() or v38 - v50 >= 58 then
                v37 = math.max(v37, v50);
                v48 = true;
            end;
        end;

        local v51 = Kit.noticeBand();

        if v51 then
            v37 = v51.Y;
            v38 = v51.Y + math.min(v51.H, 88);
            v48 = false;
        end;

        local math_max_ret2 = math.max(58, v38 - v37);
        local v52 = p36[1];
        local u53 = p36[2];
        local v54 = type(p36.Rows) == "table" and #p36.Rows > 1 and #p36.Rows or 1;

        if math_max_ret2 < 92 then
            v52 = p36[1] .. " - " .. (p36.Short or p36[2]);
            u53 = nil;
            v54 = 1;
        end;

        local math_max_ret3 = math.max(Kit.MinText, 13);
        local math_clamp_ret = math.clamp(math_max_ret2 / (not u53 and 3.6 or v54 + 3.7), 12, 42);
        local math_floor_ret = math.floor(math_clamp_ret * 0.95);
        local math_max_ret4 = math.max(math_max_ret3, math_floor_ret);
        local v55;

        if u53 then
            local math_floor_ret2 = math.floor(math_clamp_ret);
            v55 = math.max(math_max_ret3, math_floor_ret2);
        else
            v55 = 0;
        end;

        local function secondW(p56) -- Line: 346
            -- upvalues: u53 (ref), Kit (ref)
            local v57 = 0;

            for i in string.gmatch(u53, "[^\n]+") do
                local X = Kit.measure(i, "Display", p56).X;
                v57 = math.max(v57, X);
            end;

            return v57;
        end;

        local v58 = SoloTurn.WordText(p36[3]);
        local v59 = u30[p36[3]];
        local math_abs_ret = math.abs(v59.Tilt);
        local math_rad_ret = math.rad(math_abs_ret + (v59.Drop and 5 or 0));
        local math_sin_ret = math.sin(math_rad_ret);
        local u60 = Kit.measure(v58, "Display", 100).X / 100;
        local v61 = u53 and 0 or math_sin_ret * 0.35;
        local math_min_ret = math.min(math_clamp_ret * 2.2, (math_max_ret2 / 1.14 - math_max_ret4 - v55 * v54) / (1 + u60 * (math_sin_ret / 2 + v61) / 1.14));
        local math_floor_ret2 = math.floor(math_min_ret);
        local math_ceil_ret = math.ceil(math_max_ret3 * 1.15);
        local math_clamp_ret2 = math.clamp(math_floor_ret2, math_ceil_ret, 96);
        local v62;

        if v44 then
            v62 = v44.Left.W - 12;
        else
            v62 = Base.X * 0.8;
        end;

        local function spread() -- Line: 362
            -- upvalues: math_clamp_ret2 (ref), u60 (copy), math_sin_ret (copy)
            return math_clamp_ret2 * u60 + math_clamp_ret2 * 1.14 * math_sin_ret;
        end;

        if v62 < math_clamp_ret2 * u60 + math_clamp_ret2 * 1.14 * math_sin_ret then
            local math_ceil_ret2 = math.ceil(math_max_ret3 * 1.15);
            local math_floor_ret3 = math.floor(math_clamp_ret2 * v62 / (math_clamp_ret2 * u60 + math_clamp_ret2 * 1.14 * math_sin_ret));
            math_clamp_ret2 = math.max(math_ceil_ret2, math_floor_ret3);
        end;

        local v63 = math_clamp_ret2 * u60 + math_clamp_ret2 * 1.14 * math_sin_ret;
        local X = Kit.measure(v52, "Display", math_max_ret4).X;

        if v62 < X then
            local math_floor_ret3 = math.floor(math_max_ret4 * v62 / X);
            math_max_ret4 = math.max(math_max_ret3, math_floor_ret3);
            X = Kit.measure(v52, "Display", math_max_ret4).X;

            while v62 < X and math_max_ret3 < math_max_ret4 do
                math_max_ret4 = math_max_ret4 - 1;
                X = Kit.measure(v52, "Display", math_max_ret4).X;
            end;
        end;

        if u53 then
            local math_floor_ret3 = math.floor(math_max_ret4 * 1.25);
            local math_min_ret2 = math.min(v55, math_floor_ret3);
            v55 = math.max(math_max_ret3, math_min_ret2);
        end;

        if u53 and v54 > 1 then
            local v64 = secondW(v55);

            if v62 < v64 then
                local math_floor_ret3 = math.floor(v55 * v62 / v64);
                v55 = math.max(math_max_ret3, math_floor_ret3);
            end;
        end;

        local v65, v66;

        if v62 < X then
            local v67;
            v65, v67 = string.gsub(v52, "^(.-\'s) ", "%1\n", 1);

            if v67 == 0 or v62 < Kit.measure(string.match(v65, "\n(.*)$") or "", "Display", math_max_ret4).X then
                v65 = string.gsub(v52, "%s(%S+)$", "\n%1");
            end;

            v66 = 2;
            local X2 = Kit.measure(v65, "Display", math_max_ret4).X;
            X = math.min(v62, X2);

            if not v44 then
                local math_floor_ret3 = math.floor((math_max_ret2 / 1.14 - math_max_ret4 * 2 - v55 * v54) / (1 + u60 * (math_sin_ret / 2 + v61) / 1.14));

                if math_floor_ret3 < math_clamp_ret2 then
                    local math_ceil_ret2 = math.ceil(math_max_ret3 * 1.15);
                    math_clamp_ret2 = math.max(math_ceil_ret2, math_floor_ret3);
                    v63 = math_clamp_ret2 * u60 + math_clamp_ret2 * 1.14 * math_sin_ret;
                end;
            end;
        else
            v65 = v52;
            v66 = 1;
        end;

        local v68 = not u53 and 0 or secondW(v55);
        local v69 = math.max(v63, X, v68) + 16;
        local math_ceil_ret2 = math.ceil(v69);
        local v70 = v61 * (math_clamp_ret2 * u60);
        local math_ceil_ret3 = math.ceil((math_max_ret4 * v66 + v55 * v54 + math_clamp_ret2) * 1.14 + v70 + math_clamp_ret2 * u60 * math_sin_ret / 2);
        local math_max_ret5 = math.max(v37, v37 + (math_max_ret2 - math_ceil_ret3) * 0.45);
        local v71 = Base.X - 8;

        for _, v in { "TopBar", "LeaveStage" } do
            local v72 = u33.Layers.HUD:FindFirstChild(v, true);

            if v72 and v72.Visible then
                local v73 = (v72.AbsolutePosition.Y - Overlay.AbsolutePosition.Y) / math_max_ret;

                if math_max_ret5 < v73 + v72.AbsoluteSize.Y / math_max_ret and v73 < math_max_ret5 + math_ceil_ret3 then
                    v71 = math.min(v71, (v72.AbsolutePosition.X - Overlay.AbsolutePosition.X) / math_max_ret - 8);
                end;
            end;
        end;

        local v74 = math_max_ret5 >= Kit.TopbarBottom and 6 or math.max(6, Kit.TopbarLeft);

        if not v44 and X + 16 > v71 - v74 then
            local math_floor_ret3 = math.floor(math_max_ret4 * (v71 - v74 - 16) / X);
            math_max_ret4 = math.max(math_max_ret3, math_floor_ret3);
            local X2 = Kit.measure(v65, "Display", math_max_ret4).X;
            local v75 = math.max(v63, X2, v68) + 16;
            math_ceil_ret2 = math.ceil(v75);
        end;

        local v76 = Base.X / 2;

        if v44 then
            v76 = v44.Left.X + v44.Left.W / 2;
        elseif v71 < v76 + math_ceil_ret2 / 2 then
            v76 = math.max(v74 + math_ceil_ret2 / 2, v71 - math_ceil_ret2 / 2);
        end;

        return {
            X = math.floor(v76),
            Y = math.floor(math_max_ret5),
            W = math_ceil_ret2,
            H = math_ceil_ret3,
            Word = math.ceil(math_clamp_ret2 * u60),
            First = v65,
            Second = u53,
            Rows = v66,
            Rows2 = v54,
            Gap = v70,
            Sizes = { math_max_ret4, v55, math_clamp_ret2 },
            UnderBar = v48
        };
    end;

    local function tone(p77) -- Line: 439
        -- upvalues: u34 (copy), Theme (copy)
        local v78 = u34.Settings and u34.Settings.Get() or {};
        local success, result = pcall(Theme.JudgeColors, v78.ColorBlind);
        local v79;

        if success and type(result) == "table" then
            v79 = result[p77];
        else
            v79 = nil;
        end;

        return v79 or (Theme.Judgement[p77] or Theme.Color.Cream);
    end;

    local function label(p80, p81, p82, p83) -- Line: 445
        -- upvalues: Kit (copy), new (copy), Theme (copy)
        local v84 = Kit.text({
            Name = "Word",
            Font = "Display",
            Z = 30,
            Wrap = false,
            Text = p81,
            Size = p82,
            Dim = UDim2.fromScale(1, 1),
            Anchor = Vector2.new(0.5, 0.5),
            Pos = UDim2.fromScale(0.5, 0.5),
            X = Enum.TextXAlignment.Center,
            Parent = p80
        });
        v84.TextColor3 = p83;
        v84.TextSize = p82;
        v84.AutoLocalize = #p81 > 1;
        new("UIStroke", {
            Transparency = 0.05,
            Thickness = math.clamp(p82 / 16, 1.5, 5),
            Color = Theme.Color.Black,
            LineJoinMode = Enum.LineJoinMode.Round,
            Parent = v84
        });

        return v84;
    end;

    local function cell(p85, p86, p87, p88, p89) -- Line: 454
        -- upvalues: new (copy)
        return new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 30,
            Position = UDim2.fromOffset(p86, p87),
            Size = UDim2.fromOffset(p88, p89),
            Parent = p85
        });
    end;

    local function show(p90, p91) -- Line: 458
        -- upvalues: u35 (copy)
        p90.TextTransparency = math.max(u35.See or 0, p91);
        p90.UIStroke.Transparency = math.max(0.05, p91);
    end;

    local function fade(p92, p93, p94) -- Line: 463
        -- upvalues: Kit (copy), u35 (copy)
        Kit.tween(p92, p93, {
            TextTransparency = math.max(u35.See or 0, p94)
        }, Enum.EasingStyle.Linear);
        Kit.tween(p92.UIStroke, p93, {
            Transparency = math.max(0.05, p94)
        }, Enum.EasingStyle.Linear);
    end;

    local function burst(p95, p96, p97, p98, p99, p100, p101, p102, p103) -- Line: 469
        -- upvalues: new (copy), Kit (copy), Debris (ref)
        local v104 = p103 and 0 or p100.Rays;

        for i = 1, v104 do
            local v105 = (i - 0.5) / v104 * 2 * 3.141592653589793;
            local math_cos_ret = math.cos(v105);
            local math_sin_ret = math.sin(v105);
            local v106 = p102 * (0.5 + 0.35 * math.random());
            local v107 = {
                Name = "Ray",
                BorderSizePixel = 0,
                BackgroundTransparency = 0.1,
                ZIndex = 28,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(p96 + math_cos_ret * p98 * 0.7, p97 + math_sin_ret * p99 * 0.6),
                Size = UDim2.fromOffset(math.max(2, p102 * 0.05), v106 * 0.4)
            };
            local math_atan2_ret = math.atan2(math_sin_ret, math_cos_ret);
            v107.Rotation = math.deg(math_atan2_ret) + 90;
            v107.BackgroundColor3 = p101;
            v107.Parent = p95;
            local v108 = new("Frame", v107);
            local v109 = 0.6 + 0.2 * math.random();
            Kit.tween(v108, v109, {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(p96 + math_cos_ret * p98 * 1.35, p97 + math_sin_ret * p99 * 1.5),
                Size = UDim2.fromOffset(1, v106)
            }, Enum.EasingStyle.Quart);
            Debris:AddItem(v108, v109 + 0.05);
            local _ = i;
        end;

        local v110;

        if p103 then
            v110 = math.floor(p100.Sparks / 3);
        else
            v110 = p100.Sparks;
        end;

        for i = 1, v110 do
            local v111 = (i + math.random()) / p100.Sparks * 2 * 3.141592653589793;
            local math_cos_ret = math.cos(v111);
            local math_sin_ret = math.sin(v111);
            local v112 = math.random(4, 8) * math.max(1, p102 / 60);
            local v113 = 0.9 + 0.8 * math.random();
            local v114 = {
                Name = "Spark",
                BorderSizePixel = 0,
                Rotation = 45,
                ZIndex = 29,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(p96 + math_cos_ret * p98 * 0.5, p97 + math_sin_ret * p99 * 0.4),
                Size = UDim2.fromOffset(v112, v112)
            };
            local v115;

            if i % 3 == 0 then
                v115 = Color3.new(1, 1, 1);
            else
                v115 = p101;
            end;

            v114.BackgroundColor3 = v115;
            v114.Parent = p95;
            local v116 = new("Frame", v114);
            local v117 = 0.7 + 0.5 * math.random();
            Kit.tween(v116, v117, {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(p96 + math_cos_ret * p98 * v113 * 1.5, p97 + math_sin_ret * p99 * v113 * 1.4 + p102 * 0.3),
                Size = UDim2.fromOffset(1, 1),
                Rotation = 45 + math.random(-180, 180)
            }, Enum.EasingStyle.Quad);
            Debris:AddItem(v116, v117 + 0.05);
            local _ = i;
        end;
    end;

    local Escape = FireWord.Escape;

    local function richFirst(p118, p119, p120) -- Line: 498
        -- upvalues: Escape (copy), FireWord (ref), Theme (copy)
        local Name = p119.Name;
        local Difficulty = p119.Difficulty;

        if type(Name) ~= "string" or type(Difficulty) ~= "string" then
            return nil;
        end;

        local v121 = #Name;
        local string_sub_ret = string.sub(p118, v121 + 3, v121 + 3);

        if string.sub(p118, 1, v121 + 2) ~= Name .. "\'s" or string_sub_ret ~= " " and string_sub_ret ~= "\n" or string.sub(p118, v121 + 4, v121 + 3 + #Difficulty) ~= Difficulty then
            return nil;
        end;

        local v122 = Escape((string.sub(p118, v121 + 4 + #Difficulty)));

        if p120 then
            return string.format("%s\'s%s%s%s", Escape(Name), string_sub_ret, FireWord.Hide(Escape(Difficulty), p120.Own), v122);
        end;

        local v123 = FireWord.Color(p119.DifficultyId) or Theme.Color.Cream;

        return string.format("%s\'s%s<font color=\"#%s\">%s</font>%s", Escape(Name), string_sub_ret, v123:ToHex(), Escape(Difficulty), v122);
    end;

    local function firePlace(p124, p125) -- Line: 521
        -- upvalues: FireWord (ref), Kit (copy), Theme (copy)
        local Name = p125.Name;
        local Difficulty = p125.Difficulty;

        if not (FireWord.Burns(p125.DifficultyId) and (type(Name) == "string" and (type(Difficulty) == "string" and FireWord.Ready(Difficulty)))) then
            return nil;
        end;

        local First = p124.First;
        local v126 = p124.Sizes[1];
        local v127 = #Name + 4;

        if string.sub(First, 1, #Name + 2) ~= Name .. "\'s" or string.sub(First, v127, v127 + #Difficulty - 1) ~= Difficulty then
            return nil;
        end;

        local v128 = 1;
        local v129 = 1;
        local v130 = 1;

        for i = 1, #First do
            local v131;

            if string.sub(First, i, i) == "\n" then
                v128 = v128 + 1;

                if i < v127 then
                    v129 = v129 + 1;
                    v130 = i + 1;
                    v131 = i;
                else
                    v131 = i;
                end;
            else
                v131 = i;
            end;
        end;

        local v132;

        if p124.Second == nil then
            v132 = v129 == v128;
        else
            v132 = false;
        end;

        if v132 and v128 > 1 then
            return nil;
        end;

        local string_find_ret = string.find(First, "\n", v127, true);
        local v133;

        if string_find_ret then
            v133 = string_find_ret - 1;
        else
            v133 = #First;
        end;

        local X = Kit.measure(string.sub(First, v130, v133), "Display", v126).X;
        local X2 = Kit.measure(Difficulty, "Display", v126).X;
        local v134 = v130 >= v127 and 0 or Kit.measure(string.sub(First, v130, v127 - 1) .. Difficulty, "Display", v126).X - X2;
        local Y = Kit.measure("Hg", "Display", v126).Y;
        local Display = Theme.Font.Display;
        local v135 = v128 <= 1 and 1 or FireWord.RowGap(Difficulty);
        local v136;

        if FireWord.LookOf(Difficulty) == "Gold" then
            local v137 = X2 * 0.94 / FireWord.Ratio(Difficulty);
            local math_floor_ret = math.floor(v137);
            local math_ceil_ret = math.ceil(v126 * 0.85);
            local math_floor_ret2 = math.floor(v126 * 1.45);
            local math_min_ret = math.min(100, math_floor_ret2);
            v136 = math.clamp(math_floor_ret, math_ceil_ret, math_min_ret);
        else
            v136 = FireWord.Fit(X2, v126, nil, Difficulty, v135 > 1 and "Rows" or "Hero", Display);

            if not v136 then
                return nil;
            end;
        end;

        local v138, v139 = FireWord.Place(Difficulty, Display, v126, v136, X2);
        local v140 = X + (v139 - X2);
        local v141 = {
            Text = Difficulty,
            F = v136,
            W = v139,
            Own = v138
        };
        local v142;

        if v132 then
            v142 = v140 + 2;
        else
            v142 = nil;
        end;

        v141.LineW = v142;
        v141.CellW = p124.W;
        local v143;

        if v132 then
            v143 = 1 + v134 + v139 / 2;
        else
            v143 = (p124.W - v140) / 2 + v134 + v139 / 2;
        end;

        v141.X = v143;
        v141.Y = v126 * v128 * 1.14 / 2 + (v129 - (v128 + 1) / 2) * Y * v135 + FireWord.Drop(Difficulty, Display, v126, v136);
        v141.Gap = v135;

        return v141;
    end;

    local function fan(p144, p145, p146, p147, p148, p149, p150) -- Line: 576
        -- upvalues: new (copy)
        local v151 = new("Frame", {
            Name = "Fan",
            BackgroundTransparency = 1,
            ZIndex = 26,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(p145, p146),
            Size = UDim2.fromOffset(p147 * 2, p147 * 2),
            Parent = p144
        });
        local v152 = p150 and 0.55 or 0.15;

        for i = 1, p148 do
            local v153 = (i - 1) / math.max(1, p148 - 1) * 156 + -168;
            local math_rad_ret = math.rad(v153);
            local v154 = p147 * (i % 2 == 0 and 0.72 or 1);
            local math_max_ret = math.max(4, p147 * (i % 2 == 0 and 0.07 or 0.1));
            new("Frame", {
                Name = "FanRay",
                BorderSizePixel = 0,
                ZIndex = 26,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(p147 + math.cos(math_rad_ret) * v154 / 2, p147 + math.sin(math_rad_ret) * v154 / 2),
                Size = UDim2.fromOffset(math_max_ret, v154),
                Rotation = math.deg(math_rad_ret) + 90,
                BackgroundColor3 = p149,
                BackgroundTransparency = v152,
                Parent = v151
            }, { new("UIGradient", {
                    Rotation = 90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.45, 0.35),
                        NumberSequenceKeypoint.new(0.8, 0.75),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                }) });
            local _ = i;
        end;

        return v151;
    end;

    local function confetti(p155, u156, p157, p158, u159, p160, u161, u162) -- Line: 596
        -- upvalues: new (copy), u32 (ref), Kit (copy), Debris (ref)
        local function within(p163) -- Line: 597
            -- upvalues: u162 (copy), u156 (copy)
            if u162 then
                return math.clamp(p163, u156 - u162, u156 + u162);
            end;

            return p163;
        end;

        for i = 1, p160 do
            local u164 = i % 2 == 0 and 1 or -1;
            local v165 = u161 * (0.07 + 0.04 * math.random());
            local math_max_ret = math.max(3, v165);
            local v166 = u161 * (0.14 + 0.08 * math.random());
            local math_max_ret2 = math.max(6, v166);
            local u167 = new("Frame", {
                Name = "Confetti",
                BorderSizePixel = 0,
                ZIndex = 29,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(u156 + u164 * p158 * 0.15 * math.random(), p157),
                Size = UDim2.fromOffset(math_max_ret, math_max_ret2),
                Rotation = math.random(0, 360),
                BackgroundColor3 = u32[(i - 1) % #u32 + 1],
                Parent = p155
            });
            local Vector2_new = Vector2.new;
            local v168 = u156 + u164 * p158 * (0.15 + 0.5 * math.random());

            if u162 then
                v168 = math.clamp(v168, u156 - u162, u156 + u162);
            end;

            local u169 = Vector2_new(v168, p157 - u159 * (0.6 + 0.9 * math.random()));
            Kit.tween(u167, 0.32, {
                Position = UDim2.fromOffset(u169.X, u169.Y),
                Rotation = u167.Rotation + u164 * math.random(90, 240)
            }, Enum.EasingStyle.Quart);
            task.delay(0.32, function() -- Line: 607
                -- upvalues: u167 (copy), Kit (ref), u169 (copy), u164 (copy), u161 (copy), u162 (copy), u156 (copy), u159 (copy), Debris (ref)
                if u167.Parent then
                    local v170 = 0.9 + 0.5 * math.random();
                    local tween = Kit.tween;
                    local v171 = {
                        BackgroundTransparency = 1
                    };
                    local UDim2_fromOffset = UDim2.fromOffset;
                    local v172 = u169.X + u164 * u161 * 0.4 * math.random();

                    if u162 then
                        v172 = math.clamp(v172, u156 - u162, u156 + u162);
                    end;

                    v171.Position = UDim2_fromOffset(v172, u169.Y + u159 * (0.9 + 0.5 * math.random()));
                    v171.Rotation = u167.Rotation + u164 * math.random(180, 420);
                    tween(u167, v170, v171, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                    Debris:AddItem(u167, v170 + 0.05);
                end;
            end);
            local _ = i;
        end;
    end;

    function u35.Show(u173) -- Line: 618
        -- upvalues: u30 (ref), u35 (copy), FireWord (ref), room (copy), firePlace (copy), u34 (copy), UserInputService (ref), Device (ref), Detail (ref), u31 (ref), Kit (copy), u1 (ref), Theme (copy), tone (copy), new (copy), u33 (copy), SoloTurn (ref), cell (copy), label (copy), richFirst (copy), fade (copy), DuetWords (ref), Debris (ref), burst (copy), fan (copy), confetti (copy), TweenService (ref)
        local u174 = u30[u173[3]];

        if not u174 then
            return;
        end;

        local v175 = {};
        u35.Token = v175;
        local v176 = FireWord.Text(u173.Difficulty);
        local Difficulty = u173.Difficulty;

        if v176 ~= Difficulty and type(u173.Name) == "string" then
            local v177 = u173.Name .. "\'s ";

            if string.sub(u173[1], 1, #v177 + #Difficulty) == v177 .. Difficulty then
                u173 = table.clone(u173);
                u173[1] = v177 .. v176 .. string.sub(u173[1], #v177 + #Difficulty + 1);
                u173.Difficulty = v176;
            end;
        end;

        local u178 = room(u173);
        local v179 = firePlace(u178, u173);

        if u35.Token ~= v175 then
            return;
        end;

        if u35.Live then
            u35.Live:Destroy();
        end;

        for _, v in u35.Ticks or {} do
            if u34.Audio and u34.Audio.CancelUI then
                pcall(u34.Audio.CancelUI, u34.Audio, v);
            end;
        end;

        u35.Ticks = {};
        local State = u34.State;

        if (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled or Device.Console and Device.Lean) and (State and (State.Phase and State.Phase() == "Performing")) or Detail.Low() then
            u174 = table.clone(u174);

            for i, v in u31 do
                if type(u174[i]) == "number" then
                    u174[i] = math.min(u174[i], v);
                end;
            end;
        end;

        local v180 = u178.Sizes[1];
        local v181 = u178.Sizes[2];
        local u182 = u178.Sizes[3];
        local u183 = Kit.Reduced();
        local u184 = u34.Settings and u34.Settings.Get() or {};
        local u185 = not u1.EffectsLevel and "Full" or u1.EffectsLevel();
        local u186 = Kit.noticeBand() ~= nil;
        u35.See = not u186 and 0 or Kit.NoticeBand.WORDS;
        local u187 = u184.ReducedParticles == true and true or (Detail.Low() or u186);

        if u186 then
            u174 = table.clone(u174);
            u174.Rays = 0;
            u174.Sparks = 0;
            u174.Fan = 0;
            u174.Flash = nil;
            u174.Ring = nil;
            u174.From = math.min(u174.From, 1.5);
        end;

        local u188 = u173.Encore == true;
        local u189;

        if u188 and not u174.Drop then
            u189 = Theme.Color.BrassBright;
        else
            u189 = tone(u174.Tone);
        end;

        local u190;

        if u188 then
            u190 = Theme.Color.BrassBright;
        else
            u190 = Theme.Color.Cream;
        end;

        local u191 = new("Frame", {
            Name = "SoloWords",
            BackgroundTransparency = 1,
            ZIndex = 28,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromOffset(u178.X, u178.Y),
            Size = UDim2.fromOffset(u178.W, u178.H),
            Parent = u33.Layers.Overlay
        });
        u35.Live = u191;
        u191:SetAttribute("UnderBar", u178.UnderBar == true);
        local v192 = u33.Layers.Overlay.AbsolutePosition.Y + (u178.Y + u178.H) * math.max(Kit.Scale or 1, 0.01);
        u191:SetAttribute("RoomY", v192);
        Kit.room("Words", true, v192);
        u191.Visible = Kit.noticeTurn("Words");
        u191.Destroying:Connect(function() -- Line: 690
            -- upvalues: u35 (ref), u191 (copy), Kit (ref)
            local Live = u35.Live;
            local v193;

            if Live == nil or Live == u191 then
                v193 = false;
            else
                v193 = Live.Parent ~= nil;
            end;

            local room2 = Kit.room;
            local v194;

            if v193 then
                v194 = Live:GetAttribute("RoomY");
            else
                v194 = nil;
            end;

            room2("Words", v193, v194);
        end);
        local os_clock_ret = os.clock();
        local v195 = Kit.laneColumns();

        if v195 and (v195.Split or v195.Low) then
            Kit.overLanes("Words", true);
            u191.Destroying:Connect(function() -- Line: 699
                -- upvalues: Kit (ref), u35 (ref), u191 (copy)
                local v196;

                if u35.Live == nil then
                    v196 = false;
                else
                    v196 = u35.Live ~= u191;
                end;

                Kit.overLanes("Words", v196);
            end);
        end;

        u35.Last = { u173[1], u173[2], u173[3] };
        local v197 = u35;
        v197.Shown = v197.Shown + 1;
        local v198 = u33.HoldToastsUntil or 0;
        local v199 = os.clock() + 4 + 0.4;
        u33.HoldToastsUntil = math.max(v198, v199);
        local v200 = v180 * u178.Rows * 1.14;
        local v201 = v200 + v181 * (u178.Rows2 or 1) * 1.14 + u178.Gap;
        local u202 = SoloTurn.WordText(u173[3]);
        local u203 = {};

        local function add(p204) -- Line: 712
            -- upvalues: u203 (copy)
            table.insert(u203, p204);

            return p204;
        end;

        local u205 = cell(u191, 0, 0, u178.W, v201);
        local v206 = {};
        local v207 = label(cell(u205, 0, 0, u178.W, v200), u178.First, v180, u190);
        table.insert(u203, v207);
        v206[1] = v207;

        if u178.Second then
            local v208 = label(cell(u205, 0, v200, u178.W, v181 * (u178.Rows2 or 1) * 1.14), u178.Second, v181, u190);
            table.insert(u203, v208);
            table.insert(v206, v208);
        end;

        local v209 = richFirst(u178.First, u173, v179);

        if v209 then
            v206[1].RichText = true;
            v206[1].Text = v209;
        end;

        local u210 = nil;

        if v209 and v179 then
            local v211 = not v179.LineW and 0 or (v179.CellW - v179.LineW) / 2;
            local Make = FireWord.Make;
            local v212 = v206[1];
            local v213 = {
                Tier = "Hero",
                Text = v179.Text,
                F = v179.F,
                W = v179.W,
                Pos = UDim2.fromOffset(v179.X, v179.Y),
                Part = Vector2.new(v179.X % 1, v179.Y % 1),
                Bounds = Kit.laneColumns() ~= nil and { -v211 + 4, v179.CellW - v211 - 4 } or nil
            };
            local success, result = pcall(Make, v212, v213);

            if success then
                u210 = result;
            else
                warn("[JBS] solo words graphic:", result);
                local Fire = v206[1]:FindFirstChild("Fire");

                if Fire then
                    Fire:Destroy();
                end;

                v206[1].Text = richFirst(u178.First, u173) or v206[1].Text;
            end;
        end;

        if u210 then
            v206[1].LineHeight = v179.Gap;
        end;

        if u210 and v179.LineW then
            v206[1].TextXAlignment = Enum.TextXAlignment.Left;
            v206[1].Size = UDim2.new(0, v179.LineW, 1, 0);
        end;

        local v214;

        if u210 then
            v214 = u210.Box;
        else
            v214 = nil;
        end;

        u35.Fire = v214;
        local u215 = u178.W / 2;
        local u216 = v201 + u182 * 1.14 / 2;

        local function stamp(p217, p218) -- Line: 756
            -- upvalues: new (ref), u215 (copy), u216 (copy), u178 (copy), u182 (copy), u174 (ref), u191 (copy), label (ref), u202 (copy), u189 (copy)
            local v219 = new("Frame", {
                BackgroundTransparency = 1,
                Name = p217,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(u215, u216),
                Size = UDim2.fromOffset(u178.Word + 24, u182 * 1.14),
                Rotation = u174.Tilt,
                ZIndex = p218,
                Parent = u191
            });

            return v219, label(v219, u202, u182, u189);
        end;

        local u220, u221 = stamp("Rating", 31);
        table.insert(u203, u221);

        if not u174.Drop then
            u221.TextColor3 = Color3.new(1, 1, 1);
            new("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, u189:Lerp(Color3.new(1, 1, 1), 0.55)), ColorSequenceKeypoint.new(0.45, u189), ColorSequenceKeypoint.new(1, u189:Lerp(Color3.new(0, 0, 0), 0.3)) }),
                Parent = u221
            });
        end;

        task.delay(4, function() -- Line: 770, Name: finish
            -- upvalues: u191 (copy), u35 (ref), u210 (ref), Kit (ref), u183 (copy), u174 (ref)
            if not u191.Parent or u35.Live ~= u191 then
                return;
            end;

            if u210 then
                u210.Stop();
            end;

            for _, descendant in u191:GetDescendants() do
                if descendant:IsA("TextLabel") then
                    Kit.tween(descendant, 0.3, {
                        TextTransparency = 1
                    }, Enum.EasingStyle.Linear);
                elseif descendant:IsA("UIStroke") then
                    Kit.tween(descendant, 0.3, {
                        Transparency = 1
                    }, Enum.EasingStyle.Linear);
                elseif descendant:IsA("ImageLabel") then
                    Kit.tween(descendant, 0.3, {
                        ImageTransparency = 1
                    }, Enum.EasingStyle.Linear);
                elseif descendant:IsA("Frame") and (descendant.BackgroundTransparency < 1 and (descendant.Name ~= "Flame" and descendant.Name ~= "Ember")) then
                    Kit.tween(descendant, 0.3, {
                        BackgroundTransparency = 1
                    }, Enum.EasingStyle.Linear);
                end;
            end;

            if not u183 then
                Kit.tween(u191, 0.35, {
                    Position = u191.Position + UDim2.fromOffset(0, u174.Drop and 8 or -10)
                }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            end;

            task.delay(0.4, function() -- Line: 793
                -- upvalues: u35 (ref), u191 (ref)
                if u35.Live == u191 then
                    u35.Live = nil;
                end;

                u191:Destroy();
            end);
        end);

        for _, v in u174.Sounds do
            local v222 = workspace:GetServerTimeNow() + 1 + v[3];

            if u34.Audio and u34.Audio.PlayUIAt then
                u34.Audio:PlayUIAt(v[1], v222, v[2]);
            end;
        end;

        if u183 then
            for _, v in u203 do
                v.TextTransparency = math.max(u35.See or 0, 1);
                v.UIStroke.Transparency = 1;
                fade(v, 0.15, 0);
            end;

            if u210 then
                u210.Show(0.15);
            end;

            return;
        end;

        for i, v in v206 do
            local u223 = new("UIScale", {
                Scale = 1.7,
                Parent = v
            });
            v.TextTransparency = math.max(u35.See or 0, 1);
            v.UIStroke.Transparency = 1;
            task.delay((i - 1) * 0.13, function() -- Line: 821
                -- upvalues: fade (ref), v (copy), Kit (ref), u223 (copy), i (copy), u210 (ref), u191 (copy), os_clock_ret (copy), u35 (ref)
                fade(v, 0.1, 0);
                Kit.tween(u223, 0.3, {
                    Scale = 1
                }, Enum.EasingStyle.Back);

                if i == 1 and (u210 and u191.Parent) then
                    u210.Show(0.1);
                    u210.Ignite();
                    u210.Start({
                        Hold = 4,
                        ShownAt = os_clock_ret,

                        Alive = function() -- Line: 831, Name: Alive
                            -- upvalues: u191 (ref), u35 (ref)
                            local v224;

                            if u191.Parent == nil then
                                v224 = false;
                            else
                                v224 = u35.Live == u191;
                            end;

                            return v224;
                        end
                    });
                end;
            end);
        end;

        local u225 = v206[#v206];
        local Text = u225.Text;
        local u226 = type(u173.Rows) == "table";
        local u227;

        if u226 then
            u227 = 100;
        else
            local string_match = string.match;
            local v228 = tostring(u173[2]);
            local v229 = tonumber(string_match(v228, "%d+")) or (tonumber(u173.Pct) or 0);
            local math_floor_ret = math.floor(v229);
            u227 = math.clamp(math_floor_ret, 0, 100);
        end;

        if u226 and u178.Second or not u226 and string.find(Text, "%d+%%$") then
            local function setPct(p230) -- Line: 845
                -- upvalues: u225 (copy), u226 (copy), DuetWords (ref), u173 (ref), Text (copy)
                local v231;

                if u226 then
                    v231 = DuetWords.Count(u173, p230 / 100);
                else
                    v231 = string.gsub(Text, "%d+%%$", tostring(p230) .. "%%");
                end;

                u225.Text = v231;
            end;

            local v232;

            if u226 then
                v232 = DuetWords.Count(u173, 0);
            else
                v232 = string.gsub(Text, "%d+%%$", tostring(0) .. "%%");
            end;

            u225.Text = v232;
            u225.AutoLocalize = false;

            if u34.Audio and u34.Audio.PlayUIAt then
                local ServerTimeNow = workspace:GetServerTimeNow();

                for i = 1, 6 do
                    local v233 = u34.Audio:PlayUIAt("Tick", ServerTimeNow + 0.38 + (i - 1) / 5 * 0.5, 0.35);
                    local v234;

                    if v233 then
                        table.insert(u35.Ticks, v233);
                        v234 = i;
                    else
                        v234 = i;
                    end;
                end;
            end;

            task.delay(0.38, function() -- Line: 859
                -- upvalues: u191 (copy), u35 (ref), u227 (copy), u225 (copy), u226 (copy), DuetWords (ref), u173 (ref), Text (copy), u178 (copy), Kit (ref), u174 (ref), u189 (copy), u190 (copy)
                local os_clock_ret2 = os.clock();

                while u191.Parent and u35.Live == u191 do
                    local v235 = (os.clock() - os_clock_ret2) / 0.5;
                    local math_min_ret = math.min(1, v235);
                    local math_floor_ret = math.floor(u227 * (1 - (1 - math_min_ret) ^ 2) + 0.5);
                    local v236;

                    if u226 then
                        v236 = DuetWords.Count(u173, math_floor_ret / 100);
                    else
                        v236 = string.gsub(Text, "%d+%%$", tostring(math_floor_ret) .. "%%");
                    end;

                    u225.Text = v236;

                    if math_min_ret >= 1 then
                        break;
                    end;

                    task.wait();
                end;

                if not u191.Parent then
                    return;
                end;

                local v237 = u227;
                local v238;

                if u226 then
                    v238 = DuetWords.Count(u173, v237 / 100);
                else
                    v238 = string.gsub(Text, "%d+%%$", tostring(v237) .. "%%");
                end;

                u225.Text = v238;
                local v239 = u225:FindFirstChildOfClass("UIScale");

                if v239 then
                    v239.Scale = u178.Second and not u226 and 1.3 or 1.12;
                    Kit.tween(v239, 0.28, {
                        Scale = 1
                    }, Enum.EasingStyle.Back);
                end;

                if u178.Second and not u174.Drop then
                    Kit.tween(u225, 0.2, {
                        TextColor3 = u189:Lerp(u190, 0.2)
                    });
                end;
            end);
        end;

        local u240 = u187 or u185 == "Reduced";
        local u241 = u174.Jolt * math.max(0.6, u182 / 60);
        local u242 = new("UIScale", {
            Scale = u174.From,
            Parent = u220
        });
        local v243 = math.min(v201, u182) * 0.8;
        u220.Position = UDim2.fromOffset(u215, u216 - v243);
        u220.Rotation = -u174.Tilt * 2;
        u221.TextTransparency = math.max(u35.See or 0, 1);
        u221.UIStroke.Transparency = 1;
        task.delay(0.83, function() -- Line: 891
            -- upvalues: u191 (copy), fade (ref), u221 (copy), Kit (ref), u242 (copy), u220 (copy), u215 (copy), u216 (copy), u174 (ref), u205 (copy), u241 (copy), u35 (ref), u185 (copy), stamp (copy), new (ref), u240 (copy), u178 (copy), u182 (copy), Theme (ref), u189 (copy), u187 (copy), Debris (ref), burst (ref), u184 (copy), u186 (copy), fan (ref), u188 (copy), u31 (ref), confetti (ref), TweenService (ref), label (ref), u202 (copy)
            if not u191.Parent then
                return;
            end;

            fade(u221, 0.10200000000000001, 0);
            Kit.tween(u242, 0.17, {
                Scale = 0.9
            }, Enum.EasingStyle.Cubic, Enum.EasingDirection.In);
            Kit.tween(u220, 0.17, {
                Position = UDim2.fromOffset(u215, u216),
                Rotation = u174.Tilt * 1.35
            }, Enum.EasingStyle.Cubic, Enum.EasingDirection.In);
            task.wait(0.17);

            if not u191.Parent then
                return;
            end;

            Kit.tween(u242, 0.32, {
                Scale = 1
            }, Enum.EasingStyle.Back);
            Kit.tween(u220, 0.3, {
                Rotation = u174.Tilt
            }, Enum.EasingStyle.Back);
            u205.Position = UDim2.fromOffset(0, -u241);
            u205.Rotation = -u174.Tilt * 0.35;
            Kit.tween(u205, 0.42, {
                Rotation = 0,
                Position = UDim2.fromOffset(0, 0)
            }, Enum.EasingStyle.Bounce);
            task.spawn(function() -- Line: 909
                -- upvalues: u191 (ref), u174 (ref), u35 (ref), Kit (ref), u241 (ref)
                local Position = u191.Position;
                local v244 = u174.Tilt < 0 and -1 or 1;

                for i, v in {
                    { v244 * 0.5, 1 },
                    { -v244 * 0.45, -0.55 },
                    { v244 * 0.3, 0.35 },
                    { -v244 * 0.15, -0.15 },
                    { 0, 0 }
                } do
                    if not u191.Parent or u35.Live ~= u191 then
                        return;
                    end;

                    local tween = Kit.tween;
                    local v245 = {
                        Position = Position + UDim2.fromOffset(v[1] * u241, v[2] * u241)
                    };
                    local v246;

                    if i == 1 then
                        v246 = Enum.EasingStyle.Linear;
                    else
                        v246 = Enum.EasingStyle.Sine;
                    end;

                    tween(u191, 0.04, v245, v246);
                    task.wait(0.045);
                end;
            end);
            local v247 = nil;

            if u185 ~= "Off" then
                local u248, v249 = stamp("Imprint", 29);
                v249.UIStroke.Enabled = false;
                v249.TextTransparency = 0.35;
                local v250 = new("UIScale", {
                    Scale = 1,
                    Parent = u248
                });
                Kit.tween(v250, 0.38, {
                    Scale = u174.Drop and 1.2 or 1.5
                }, Enum.EasingStyle.Quart);
                Kit.tween(v249, 0.38, {
                    TextTransparency = 1
                }, Enum.EasingStyle.Quad);
                task.delay(0.45, function() -- Line: 929
                    -- upvalues: u248 (copy)
                    u248:Destroy();
                end);

                if u174.Ring and not u240 then
                    local v251 = new("Frame", {
                        Name = "Ring",
                        BackgroundTransparency = 1,
                        ZIndex = 28,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromOffset(u215, u216),
                        Size = UDim2.fromOffset(u178.Word * 0.75, u182 * 0.8),
                        Rotation = u174.Tilt,
                        Parent = u191
                    }, { Kit.corner(Theme.Radius.Pill) });
                    local v252 = new("UIStroke", {
                        Transparency = 0.15,
                        Thickness = math.clamp(u182 / 9, 3, 9),
                        Color = u189,
                        Parent = v251
                    });
                    Kit.tween(v251, 0.42, {
                        Size = UDim2.fromOffset(u178.Word * 1.35 + u182, u182 * 2.1)
                    }, Enum.EasingStyle.Quart);
                    Kit.tween(v252, 0.42, {
                        Thickness = 0.5,
                        Transparency = 1
                    }, Enum.EasingStyle.Quad);
                end;

                local math_rad_ret = math.rad(u174.Tilt);
                local v253;

                if u187 then
                    v253 = 0;
                elseif u240 then
                    v253 = math.floor(u174.Dust / 2);
                else
                    v253 = u174.Dust;
                end;

                for i = 1, v253 do
                    local v254 = i % 2 == 0 and 1 or -1;
                    local v255 = math.random(4, 8) * math.max(1, u182 / 60);
                    local v256 = v254 * u178.Word * (0.36 + 0.12 * math.random());
                    local v257 = v254 * (u178.Word * (0.55 + 0.1 * math.random()) + u182 * 0.5 * math.random());
                    local v258 = new("Frame", {
                        Name = "Dust",
                        BorderSizePixel = 0,
                        BackgroundTransparency = 0.3,
                        ZIndex = 28,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromOffset(u215 + v256, u216 + u182 * 0.42 + v256 * math.tan(math_rad_ret)),
                        Size = UDim2.fromOffset(v255, v255),
                        BackgroundColor3 = Theme.Color.CreamDim,
                        Parent = u191
                    }, { Kit.corner(Theme.Radius.Pill) });
                    local v259 = 0.45 + 0.25 * math.random();
                    Kit.tween(v258, v259, {
                        BackgroundTransparency = 1,
                        Position = UDim2.fromOffset(u215 + v257, u216 + u182 * (0.15 + 0.35 * math.random()) + v257 * math.tan(math_rad_ret)),
                        Size = UDim2.fromOffset(v255 * 0.4, v255 * 0.4)
                    }, Enum.EasingStyle.Quart);
                    Debris:AddItem(v258, v259 + 0.05);
                    local _ = i;
                end;

                if u174.Rays > 0 or u174.Sparks > 0 then
                    burst(u191, u215, u216, math.max(u178.Word / 2 + u182 * 0.3, 60), u182 * 0.75, u174, u189, u182, u240);
                end;

                if u174.Rays > 0 and u184.ReducedFlashing ~= true then
                    local v260 = new("Frame", {
                        Name = "Streak",
                        BorderSizePixel = 0,
                        BackgroundTransparency = 0.35,
                        ZIndex = 27,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromOffset(u215, u216),
                        Size = UDim2.fromOffset(u178.Word * 0.6, u182 * 1.05),
                        Rotation = u174.Tilt,
                        BackgroundColor3 = u189,
                        Parent = u191
                    }, { new("UIGradient", {
                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.25), NumberSequenceKeypoint.new(1, 1) })
                        }) });
                    Kit.tween(v260, 0.6, {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(u178.Word * 2, u182 * 0.5)
                    });
                end;

                if not (u174.Drop or u186) then
                    local v261 = u189:Lerp(Color3.new(1, 1, 1), 0.35);

                    for i, v in { { 1.45, 1.35, 0.86 }, { 1.2, 1.05, 0.78 }, { 0.95, 0.75, 0.7 } } do
                        local v262 = new("Frame", {
                            Name = "Glow",
                            BorderSizePixel = 0,
                            BackgroundTransparency = 1,
                            ZIndex = 27,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromOffset(u215, u216),
                            Size = UDim2.fromOffset(u178.Word * v[1] * 0.6, u182 * v[2] * 0.6),
                            Rotation = u174.Tilt,
                            BackgroundColor3 = v261,
                            Parent = u191
                        }, { Kit.corner(Theme.Radius.Pill), new("UIGradient", {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
                            }) });
                        local tween = Kit.tween;
                        local v263 = {};
                        local v264;

                        if u174.Faint then
                            v264 = math.min(0.94, v[3] + 0.08);
                        else
                            v264 = v[3];
                        end;

                        v263.BackgroundTransparency = v264;
                        v263.Size = UDim2.fromOffset(u178.Word * v[1], u182 * v[2]);
                        tween(v262, 0.2 + 0.05 * i, v263, Enum.EasingStyle.Quart);
                    end;
                end;

                local v265;

                if u240 then
                    v265 = math.floor(u174.Fan * 0.6);
                else
                    v265 = u174.Fan;
                end;

                local v266 = Kit.laneColumns();

                if v265 >= 3 then
                    local math_max_ret = math.max(u178.Word * 0.6, u182 * 1.5);
                    local v267;

                    if v266 then
                        v267 = u178.W / 2;
                    else
                        v267 = u178.W * 0.6;
                    end;

                    local math_min_ret = math.min(math_max_ret, u216 + u182 * 0.5, v267);
                    local v268;

                    if u174.Faint then
                        v268 = Theme.Color.Cream;
                    else
                        v268 = u189;
                    end;

                    v247 = fan(u191, u215, u216, math_min_ret, v265, v268, u174.Faint);
                    local v269 = new("UIScale", {
                        Scale = 0.15,
                        Parent = v247
                    });
                    Kit.tween(v269, 0.5, {
                        Scale = 1
                    }, Enum.EasingStyle.Back);
                end;

                local v270;

                if u188 and u174.Tone == "Great" then
                    v270 = math.min(20, u31.Confetti);
                else
                    v270 = u174.Confetti;
                end;

                if u187 then
                    v270 = 0;
                elseif u240 then
                    v270 = math.floor(v270 / 2);
                end;

                if v270 > 0 then
                    local math_max_ret = math.max(u178.Word, u182 * 2);
                    local v271;

                    if v266 then
                        v271 = u178.W / 2;
                    else
                        v271 = nil;
                    end;

                    confetti(u191, u215, u216, math_max_ret, u182, v270, u182, v271);
                end;

                if u174.Flash and (u184.ReducedFlashing ~= true and not u240) then
                    local u272 = new("Frame", {
                        Name = "Flash",
                        BorderSizePixel = 0,
                        BackgroundTransparency = 0.2,
                        ZIndex = 33,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromOffset(u215, u216),
                        Size = UDim2.fromOffset(u178.Word * 1.1, u182 * 1.2),
                        Rotation = u174.Tilt,
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        Parent = u191
                    }, { Kit.corner(Theme.Radius.Pill), new("UIGradient", {
                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
                        }) });
                    Kit.tween(u272, 0.32, {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(u178.Word * 2, u182 * 2.2)
                    }, Enum.EasingStyle.Quad);
                    task.delay(0.36, function() -- Line: 1000
                        -- upvalues: u272 (copy)
                        u272:Destroy();
                    end);
                end;
            end;

            task.wait(0.45);

            if not u191.Parent then
                return;
            end;

            if u174.Drop then
                Kit.tween(u220, 0.9, {
                    Position = UDim2.fromOffset(u215, u216 + u182 * 0.08),
                    Rotation = u174.Tilt + 5
                }, Enum.EasingStyle.Bounce);
                Kit.tween(u221, 1.2, {
                    TextColor3 = u189:Lerp(Theme.Color.CharcoalLift, 0.45)
                }, Enum.EasingStyle.Sine);

                return;
            end;

            if u174.Pulse then
                TweenService:Create(u242, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 1, true), {
                    Scale = 1.06
                }):Play();
            end;

            if v247 and v247.Parent then
                TweenService:Create(v247, TweenInfo.new(0.65, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 1, true), {
                    Rotation = u174.Tilt < 0 and -6 or 6
                }):Play();
            end;

            local v273;

            if u184.ReducedFlashing == true then
                v273 = math.min(1, u174.Shines);
            else
                v273 = u174.Shines;
            end;

            if u174.Shine and v273 > 0 then
                local v274 = label(u220, u202, u182, Color3.new(1, 1, 1));
                v274.Name = "Shine";
                v274.ZIndex = 31;
                v274.UIStroke.Enabled = false;
                local v275 = new("UIGradient", {
                    Rotation = 20,
                    Offset = Vector2.new(-1.2, 0),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.4, 1),
                        NumberSequenceKeypoint.new(0.5, 0.1),
                        NumberSequenceKeypoint.new(0.6, 1),
                        NumberSequenceKeypoint.new(1, 1)
                    }),
                    Parent = v274
                });

                for i = 1, v273 do
                    if not v274.Parent or u35.Live ~= u191 then
                        return;
                    end;

                    v275.Offset = Vector2.new(-1.2, 0);
                    Kit.tween(v275, 0.5, {
                        Offset = Vector2.new(1.2, 0)
                    }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
                    local v276;

                    if i < v273 then
                        task.wait(1.05);
                        v276 = i;
                    else
                        v276 = i;
                    end;
                end;
            end;
        end);
    end;

    Kit.RoomChanged:Connect(function() -- Line: 1049
        -- upvalues: u35 (copy), Kit (copy)
        if u35.Live then
            u35.Live.Visible = Kit.noticeTurn("Words");
        end;
    end);
    Kit.Resized:Connect(function() -- Line: 1055
        -- upvalues: u35 (copy), room (copy), new (copy), Kit (copy), u33 (copy)
        local Live = u35.Live;

        if not Live then
            return;
        end;

        task.spawn(function() -- Line: 1060
            -- upvalues: room (ref), u35 (ref), Live (copy), new (ref), Kit (ref), u33 (ref)
            local v277 = room(u35.Last);

            if u35.Live == Live and Live.Parent then
                local Size = Live.Size;
                Live.Position = UDim2.fromOffset(v277.X, v277.Y);
                local v278 = Live:FindFirstChildOfClass("UIScale") or new("UIScale", {
                    Parent = Live
                });
                v278.Scale = math.min(1, v277.W / Size.X.Offset, v277.H / Size.Y.Offset);
                Live:SetAttribute("UnderBar", v277.UnderBar == true);
                local math_max_ret = math.max(Kit.Scale or 1, 0.01);
                local v279 = u33.Layers.Overlay.AbsolutePosition.Y + (v277.Y + Size.Y.Offset * v278.Scale) * math_max_ret;
                Live:SetAttribute("RoomY", v279);
                Kit.room("Words", true, v279);
            end;
        end);
    end);

    return u35;
end;

function u1.NameRows(p280, p281, u282, p283, u284) -- Line: 1082
    local v285 = {};

    local function short(p286) -- Line: 1083
        -- upvalues: u284 (copy), u282 (copy)
        local v287 = { 0 };

        for _, v in utf8.graphemes(p286) do
            table.insert(v287, v);
        end;

        local v288 = #v287;
        local v289 = 1;

        while v289 < v288 do
            local math_ceil_ret = math.ceil((v289 + v288) / 2);

            if u284(string.sub(p286, 1, v287[math_ceil_ret]) .. "…") <= u282 then
                v289 = math_ceil_ret;
            else
                v288 = math_ceil_ret - 1;
            end;
        end;

        return string.gsub(string.sub(p286, 1, v287[v289]), "%s+$", "") .. "…";
    end;

    for i in string.gmatch(p280, "%S+") do
        local v290 = v285[#v285];
        local v291;

        if v290 then
            v291 = v290 .. " " .. i;
        else
            v291 = i;
        end;

        if u284(v291) <= u282 then
            v285[math.max(1, #v285)] = v291;
        else
            if v290 and p283 <= #v285 then
                v285[#v285] = short(v291);
                break;
            end;

            if u284(i) > u282 then
                local v292 = short(i);
                table.insert(v285, v292);
                break;
            end;

            table.insert(v285, i);
        end;
    end;

    local v293 = v285[#v285];

    if v293 and p281 ~= "" then
        if u284(v293 .. p281) <= u282 then
            v285[#v285] = v293 .. p281;
        elseif #v285 < p283 then
            local string_match_ret, v294 = string.match(v293, "^(.+) (%S+)$");

            if string_match_ret and u284(v294 .. p281) <= u282 then
                v285[#v285] = string_match_ret;
                table.insert(v285, v294 .. p281);
            else
                local string_gsub_ret = string.gsub(p281, "^%s+", "");
                table.insert(v285, string_gsub_ret);
            end;
        end;
    end;

    return table.concat(v285, "\n");
end;

local function startSoloMoments(u295, u296) -- Line: 1132
    -- upvalues: Config (copy), FireWord (copy), Chairs (copy), SoloTurn (copy), u1 (copy), startSoloWords (copy), Players (copy), DuetWords (copy), snowballIcon (copy), Throwables (copy), ThrowPicker (copy), u7 (copy), DuetSides (copy), TomatoFx (copy), RoseModel (copy), SnowFx (copy), ThrowFx (copy), u6 (copy), RunService (copy), fxPart (copy), TweenService (copy), buildBouquet (copy), buildTomato (copy), Shared (copy)
    local Kit = u295.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u296.State;
    local Throws = Config.Throws;
    local u297 = {
        last = 0,
        solo = nil,
        busy = false,
        fx = 0,
        relays = 0,
        thrown = 0,
        order = 0,
        own = 0,
        ownRelays = 0,
        confirm = nil,
        target = nil,
        seq = math.random(1, 1048576),
        mine = {},
        shown = {},
        targets = {},
        rows = {},
        artKey = {},
        wish = {},
        price = {
            Tomato = Throws.TomatoPrice or 10,
            Snowball = Throws.SnowballPrice or 20
        }
    };
    local u298 = new("Frame", {
        Name = "SoloResults",
        BackgroundTransparency = 1,
        ZIndex = 24,
        Size = UDim2.fromOffset(300, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = u295.Layers.Overlay
    }, { Kit.list(Enum.FillDirection.Vertical, 8) });

    local function placeCards() -- Line: 1145
        -- upvalues: Kit (copy), u298 (copy), u297 (copy), u295 (copy)
        local v299 = Kit.noticeBand();
        local v300 = nil;

        for _, child in u298:GetChildren() do
            if child:IsA("Frame") and (v300 == nil or child.LayoutOrder > v300.LayoutOrder) then
                v300 = child;
            end;
        end;

        local v301 = Kit.noticeTurn("SoloCard");

        for _, child in u298:GetChildren() do
            if child:IsA("Frame") then
                local v302;

                if v299 == nil then
                    v302 = true;
                elseif v301 then
                    v302 = child == v300;
                else
                    v302 = v301;
                end;

                child.Visible = v302;

                if v299 then
                    child.BackgroundTransparency = math.max(child.BackgroundTransparency, Kit.NoticeBand.PANEL);
                end;
            end;
        end;

        if v299 then
            u298.AnchorPoint = Vector2.new(0.5, 0);
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_min_ret = math.min(420, v299.W);
            u298.Size = UDim2_fromOffset(math.floor(math_min_ret), 0);
            u298.Position = UDim2.fromOffset(math.floor(v299.X + v299.W / 2), (math.floor(v299.Y)));

            return;
        end;

        local v303 = Kit.laneColumns();
        local v304;

        if v303 then
            v304 = v303.Left.W - 4;
        else
            v304 = Kit.Base.X * 0.29 - 24;
        end;

        if not (Kit.Narrow or v304 < 220 and not v303) then
            u298.AnchorPoint = Vector2.zero;
            u298.Size = UDim2.fromOffset(math.min(330, v304), 0);
            u298.Position = UDim2.new(0, 12, 0.28, 0);

            return;
        end;

        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local v305 = Kit.TopInset + 12;
        local banners = u297.banners;

        if not (banners and banners.Parent) then
            banners = u295.Root and u295.Root:FindFirstChild("Banners", true);
            u297.banners = banners;
        end;

        local v306;

        if banners then
            v306 = banners:FindFirstChildOfClass("UIListLayout");
        else
            v306 = banners;
        end;

        if v306 and v306.AbsoluteContentSize.Y > 1 then
            v305 = math.max(v305, (banners.AbsolutePosition.Y - u295.Layers.Overlay.AbsolutePosition.Y + v306.AbsoluteContentSize.Y) / math_max_ret + 10);
        end;

        local ThrowBar = u295.Layers.Overlay:FindFirstChild("ThrowBar");

        if ThrowBar and (ThrowBar.Visible and (ThrowBar.AbsoluteSize.Y > 1 and (ThrowBar:GetAttribute("UnderCards") ~= true and Kit.bandStacks()))) then
            v305 = math.max(v305, (ThrowBar.AbsolutePosition.Y - u295.Layers.Overlay.AbsolutePosition.Y + ThrowBar.AbsoluteSize.Y) / math_max_ret + 10);
        end;

        u298.AnchorPoint = Vector2.new(0.5, 0);
        u298.Size = UDim2.fromOffset(math.min(420, Kit.Base.X - 24), 0);
        u298.Position = UDim2.new(0.5, 0, 0, v305);
    end;

    Kit.Resized:Connect(placeCards);
    Kit.LanesChanged:Connect(placeCards);
    placeCards();

    local function cardRoom() -- Line: 1204
        -- upvalues: Kit (copy), u298 (copy)
        Kit.room("SoloCard", u298:FindFirstChildWhichIsA("GuiObject") ~= nil, u298.AbsolutePosition.Y + u298.AbsoluteSize.Y);
    end;

    u298.ChildAdded:Connect(function() -- Line: 1207
        -- upvalues: placeCards (copy), Kit (copy), u298 (copy)
        placeCards();
        Kit.room("SoloCard", u298:FindFirstChildWhichIsA("GuiObject") ~= nil, u298.AbsolutePosition.Y + u298.AbsoluteSize.Y);
    end);
    u298.ChildRemoved:Connect(function() -- Line: 1211
        -- upvalues: cardRoom (copy)
        task.defer(cardRoom);
    end);
    u298:GetPropertyChangedSignal("AbsoluteSize"):Connect(cardRoom);
    u298:GetPropertyChangedSignal("AbsolutePosition"):Connect(cardRoom);
    Kit.RoomChanged:Connect(function() -- Line: 1216
        -- upvalues: u298 (copy), placeCards (copy)
        if u298:FindFirstChildWhichIsA("GuiObject") then
            placeCards();
        end;
    end);

    local function fadeCard(u307) -- Line: 1222
        -- upvalues: FireWord (ref), Kit (copy), Theme (copy)
        if not u307.Parent then
            return;
        end;

        FireWord.Still(u307);

        for _, descendant in u307:GetDescendants() do
            if descendant:IsA("TextLabel") then
                Kit.tween(descendant, Theme.Motion.Short, {
                    TextTransparency = 1
                });
            elseif descendant:IsA("Frame") and descendant.BackgroundTransparency < 1 then
                Kit.tween(descendant, Theme.Motion.Short, {
                    BackgroundTransparency = 1
                });
            elseif descendant:IsA("UIStroke") then
                Kit.tween(descendant, Theme.Motion.Short, {
                    Transparency = 1
                });
            elseif descendant:IsA("ImageLabel") then
                Kit.tween(descendant, Theme.Motion.Short, {
                    ImageTransparency = 1
                });
            end;
        end;

        Kit.tween(u307, Theme.Motion.Short, {
            BackgroundTransparency = 1
        });
        task.delay(0.25, function() -- Line: 1239
            -- upvalues: u307 (copy)
            u307:Destroy();
        end);
    end;

    function u1.ShowSoloResult(p308) -- Line: 1244
        -- upvalues: u297 (copy), placeCards (copy), Chairs (ref), SoloTurn (ref), Kit (copy), u298 (copy), FireWord (ref), new (copy), Theme (copy), fadeCard (copy)
        if type(p308) ~= "table" or (p308.Kind ~= "SoloResult" or (type(p308.Results) ~= "table" or #p308.Results == 0)) then
            return;
        end;

        local v309 = tostring(p308.Session) .. ":" .. tostring(p308.Slot);

        if u297.shown[v309] then
            return;
        end;

        u297.shown[v309] = true;
        placeCards();
        local math_min_ret = math.min(#p308.Results, 2);
        local v310 = p308.Results[1];
        local v311;

        if type(v310) == "table" then
            v311 = Chairs.ById[v310.Chair];
        else
            v311 = false;
        end;

        local v312 = p308.Form == "Encore";
        local v313;

        if math_min_ret == 1 then
            v313 = SoloTurn.DifficultyOf(v310);
        else
            v313 = nil;
        end;

        local v314 = math_min_ret > 1 and "★  DUET" or "★  " .. string.upper(SoloTurn.Title(v310, p308.Form, true)) .. ((not v311 or (v310.Npc or (v312 or v313))) and "" or " · " .. string.upper(v311.Short or v311.Id));
        local v315 = u297;
        v315.order = v315.order + 1;
        local v316 = Kit.panel({
            Name = "SoloResult",
            Color = "Panel",
            Transparency = 0.06,
            Z = 25,
            Deco = true,
            Size = UDim2.new(1, 0, 0, 0),
            Auto = Enum.AutomaticSize.Y,
            Order = u297.order,
            Parent = u298
        });
        local v317 = Kit.body(v316, 26);
        local v318;

        if Kit.noticeBand() then
            v318 = Kit.pad(14, 16, 14, 16);
        else
            v318 = Kit.pad(18, 24, 18, 24);
        end;

        v318.Parent = v317;
        Kit.list(Enum.FillDirection.Vertical, 6).Parent = v317;
        Kit.text({
            Name = "Kicker",
            Font = "Display",
            Size = 15,
            Color = "Accent",
            Order = -1,
            Z = 27,
            Wrap = false,
            Truncate = true,
            Text = v314,
            Dim = UDim2.new(1, 0, 0, 20),
            Parent = v317
        });

        if v313 then
            local v319 = SoloTurn.DifficultyIdOf(v310);
            local v320 = Kit.text({
                Name = "Difficulty",
                Font = "Display",
                Size = 17,
                Order = 0,
                Z = 27,
                Wrap = false,
                Truncate = true,
                Text = v313,
                Dim = UDim2.new(1, 0, 0, 24),
                Color = FireWord.Color(v319) or "Text",
                Parent = v317
            });

            if FireWord.Burns(v319) then
                FireWord.AttachLabel(v320, {
                    Tier = "Inline",
                    Flush = true
                });
            end;
        end;

        u297.lastCard = {};

        for i = 1, math_min_ret do
            local v321 = p308.Results[i];
            local v322;

            if type(v321) == "table" then
                local v323 = SoloTurn.CardText(v321, p308.Form);
                table.insert(u297.lastCard, v323);
                Kit.text({
                    Font = "BodyBold",
                    Size = 16,
                    Z = 27,
                    Name = "Line" .. i,
                    Text = v323,
                    Dim = UDim2.new(1, 0, 0, 0),
                    Auto = Enum.AutomaticSize.Y,
                    Order = i * 2 - 1,
                    Parent = v317
                });
                local v324 = SoloTurn.ShownPercent(v321.Pct);
                local v325 = {
                    BorderSizePixel = 0,
                    ZIndex = 27,
                    Name = "Bar" .. i,
                    Size = UDim2.new(1, 0, 0, 8),
                    LayoutOrder = i * 2
                };
                local v326;

                if v321.Mode == "Improv" then
                    v326 = false;
                else
                    v326 = Kit.noticeBand() == nil;
                end;

                v325.Visible = v326;
                v325.Paint = {
                    BackgroundColor3 = "PanelHi"
                };
                v325.Parent = v317;
                local v327 = new("Frame", v325, { Kit.corner(Theme.Radius.Pill) });
                local v328 = new("Frame", {
                    Name = "Fill",
                    BorderSizePixel = 0,
                    ZIndex = 28,
                    Size = UDim2.fromScale(0, 1),
                    Paint = {
                        BackgroundColor3 = v324 >= 80 and "Success" or (v324 >= 60 and "AccentBright" or "Accent")
                    },
                    Parent = v327
                }, { Kit.corner(Theme.Radius.Pill) });
                Kit.tween(v328, 0.7, {
                    Size = UDim2.fromScale(v324 / 100, 1)
                });
                v322 = i;
            else
                v322 = i;
            end;
        end;

        local v329 = {};

        for _, child in u298:GetChildren() do
            if child:IsA("Frame") and child ~= v316 then
                table.insert(v329, child);
            end;
        end;

        table.sort(v329, function(p330, p331) -- Line: 1301
            return p330.LayoutOrder < p331.LayoutOrder;
        end);

        while #v329 >= 2 do
            table.remove(v329, 1):Destroy();
        end;

        local v332 = new("UIScale", {
            Scale = 0.9,
            Parent = v316
        });
        Kit.tween(v332, Theme.Motion.Medium, {
            Scale = 1
        }, Theme.Motion.EaseBack);
        task.delay(5.5, fadeCard, v316);
    end;

    local u333 = startSoloWords(u295, u296);

    local function following() -- Line: 1317
        -- upvalues: State (copy), u296 (copy)
        local v334 = State.MyState();

        if v334 == "Active" or v334 == "Returning" then
            return true;
        end;

        local Gameplay = u296.Gameplay;

        if v334 == "Practice" or Gameplay and (Gameplay.Local and Gameplay.Local.Kind == "Practice") then
            return false;
        end;

        local v335;

        if u296.Camera == nil or u296.Camera.IsWatching == nil then
            v335 = false;
        else
            v335 = u296.Camera:IsWatching() == true;
        end;

        return v335;
    end;

    function u1.ShowSoloWords(u336) -- Line: 1329
        -- upvalues: u333 (copy)
        task.spawn(function() -- Line: 1330
            -- upvalues: u333 (ref), u336 (copy)
            local success, result = pcall(u333.Show, u336);

            if not success then
                warn("[JBS] solo words:", result);
            end;
        end);
    end;

    function u1.RehearseWords(p337) -- Line: 1339
        -- upvalues: Players (ref), Config (ref), DuetWords (ref), u1 (ref), SoloTurn (ref)
        local v338 = type(p337) ~= "table" and {
            percent = p337
        } or p337;
        local v339 = tonumber(v338.of) or 20;
        local math_floor_ret = math.floor(v339);
        local math_max_ret = math.max(1, math_floor_ret);
        local v340 = tonumber(v338.notes);

        if not v340 then
            local v341 = (tonumber(v338.percent) or 100) / 100 * math_max_ret + 0.5;
            v340 = math.floor(v341);
        end;

        local v342 = {
            {
                Hit = math.clamp(v340, 0, math_max_ret),
                Total = math_max_ret,
                Name = v338.name or Players.LocalPlayer.DisplayName,
                Npc = v338.npc == true,
                Difficulty = v338.difficulty or Config.DefaultDifficulty,
                Mode = v338.improv == true and "Improv" or "Written"
            }
        };

        if v338.form ~= DuetWords.FORM then
            if v338.form and v338.form ~= "Encore" then
                table.insert(v342, {
                    Hit = 0,
                    Total = 0
                });
            end;

            local v343 = SoloTurn.WordLines({
                Form = v338.form,
                Results = v342
            });

            if v343 then
                if v338.notes == nil and type(v338.percent) == "number" then
                    local math_floor_ret2 = math.floor(v338.percent + 0.5);
                    v343.Pct = math.clamp(math_floor_ret2, 0, 100);
                    v343[2] = string.format("%d%%", SoloTurn.ShownPercent(v343.Pct));
                    v343[3] = SoloTurn.Word(v338.percent);
                end;

                u1.ShowSoloWords(v343);
            end;

            return v343;
        end;

        local v344 = {};
        local v345 = (tonumber(v338.percent2) or 85) / 100 * math_max_ret + 0.5;
        v344.Hit = math.floor(v345);
        v344.Total = math_max_ret;
        v344.Name = v338.partner or "Partner";
        v344.Difficulty = v338.difficulty2 or Config.DefaultDifficulty;
        table.insert(v342, v344);
        local v346 = DuetWords.Lines({
            Form = v338.form,
            Results = v342
        });

        if v346 then
            u1.ShowSoloWords(v346);
        end;

        return v346;
    end;

    function u1.OnSoloResult(p347) -- Line: 1369
        -- upvalues: DuetWords (ref), following (copy), SoloTurn (ref), u1 (ref), u297 (copy)
        local v348;

        if type(p347) == "table" then
            v348 = p347.Form == DuetWords.FORM;
        else
            v348 = false;
        end;

        local v349;

        if type(p347) == "table" then
            v349 = p347.Form == "Encore" and true or v348;
        else
            v349 = false;
        end;

        local v350;

        if v348 then
            v350 = DuetWords.Lines(p347);
        elseif v349 or following() then
            v350 = SoloTurn.WordLines(p347);
        else
            v350 = nil;
        end;

        if not v350 then
            u1.ShowSoloResult(p347);

            return;
        end;

        local v351 = tostring(p347.Session) .. ":" .. tostring(p347.Slot);

        if u297.shown[v351] then
            return;
        end;

        u297.shown[v351] = true;
        u1.ShowSoloWords(v350);
    end;

    local SMALL = Kit.SMALL;
    local u352 = Kit.panel({
        Name = "ThrowBar",
        Z = 20,
        Transparency = 0.06,
        Deco = false,
        Anchor = Vector2.new(1, 0),
        Pos = UDim2.new(1, -12, 0, 200),
        Size = UDim2.fromOffset(184, 200),
        Parent = u295.Layers.Overlay
    });
    local u353 = new("UIScale", {
        Name = "Small",
        Scale = SMALL,
        Parent = u352
    });
    u352.Visible = false;
    u352.SelectionGroup = true;
    local v354 = Kit.pad(10, 12, 12, 12);
    local v355 = Kit.list(Enum.FillDirection.Vertical, 8, Enum.HorizontalAlignment.Center);
    u297.barPad = v354;
    u297.barList = v355;
    local barList = u297.barList;
    u297.barPad.Parent = u352;
    barList.Parent = u352;
    u297.title = Kit.text({
        Name = "Title",
        Text = "THROW",
        Font = "Display",
        Size = 15,
        Color = "Accent",
        Order = 0,
        Z = 21,
        Wrap = false,
        Dim = UDim2.new(1, 0, 0, 20),
        X = Enum.TextXAlignment.Center,
        Parent = u352
    });
    u297.slots = {};

    local function slotted(p356) -- Line: 1401
        -- upvalues: new (copy), u352 (copy), Kit (copy), u297 (copy)
        local v357 = new("Frame", {
            BackgroundTransparency = 1,
            Name = p356.Name .. "Slot",
            Size = p356.Size,
            LayoutOrder = p356.LayoutOrder,
            ZIndex = p356.ZIndex,
            Parent = u352
        }, { new("UISizeConstraint", {
                Name = "TouchMin",
                MinSize = Vector2.new(Kit.MinTouch, Kit.MinTouch)
            }) });
        local Vector2_new_ret = Vector2.new(0.5, 0.5);
        local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
        local UDim2_fromScale_ret2 = UDim2.fromScale(1, 1);
        p356.AnchorPoint = Vector2_new_ret;
        p356.Position = UDim2_fromScale_ret;
        p356.Size = UDim2_fromScale_ret2;
        p356.Parent = v357;
        u297.slots[p356] = v357;

        return p356;
    end;

    local function showButton(p358, p359) -- Line: 1410
        -- upvalues: u297 (copy)
        p358.Visible = p359;
        u297.slots[p358].Visible = p359;
    end;

    local function throwButton(u360, p361) -- Line: 1414
        -- upvalues: slotted (copy), Kit (copy), u352 (copy), u297 (copy), u1 (ref), new (copy), Theme (copy)
        local v362 = slotted(Kit.button({
            Text = "",
            Style = "Ghost",
            TextSize = 15,
            Z = 21,
            Sound = false,
            Name = u360,
            Size = UDim2.new(1, 0, 0, 52),
            Order = p361,
            Parent = u352,

            OnClick = function() -- Line: 1415, Name: OnClick
                -- upvalues: u297 (ref), u1 (ref), u360 (copy)
                if not u297.picker.JustShut() then
                    u1.Throw(u360);
                end;
            end
        }));

        return v362, new("Frame", {
            Name = "Cooldown",
            BorderSizePixel = 0,
            BackgroundTransparency = 0.5,
            ZIndex = 23,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 0),
            Paint = {
                BackgroundColor3 = "Dim"
            },
            Parent = v362
        }, { Kit.corner(Theme.Radius.Medium) });
    end;

    u297.targetBtn = slotted(Kit.button({
        Name = "Target",
        Text = "",
        Style = "Secondary",
        Order = 1,
        TextSize = 14,
        Z = 21,
        Size = UDim2.new(1, 0, 0, 44),
        Parent = u352,

        OnClick = function() -- Line: 1425, Name: OnClick
            -- upvalues: u1 (ref)
            u1.NextTarget();
        end
    }));
    local targetBtn = u297.targetBtn;
    targetBtn.Visible = false;
    u297.slots[targetBtn].Visible = false;
    local v363, v364 = throwButton("Flower", 2);
    u297.flowerBtn = v363;
    u297.flowerCd = v364;
    local v365, v366 = throwButton("Tomato", 3);
    u297.tomatoBtn = v365;
    u297.tomatoCd = v366;
    local v367, v368 = throwButton("Snowball", 4);
    u297.snowballBtn = v367;
    u297.snowballCd = v368;
    u297.paidBtn = {
        Tomato = u297.tomatoBtn,
        Snowball = u297.snowballBtn
    };
    u297.tipBtn = slotted(Kit.button({
        Name = "Tip",
        Text = "♪  Tip",
        Style = "Gold",
        Order = 5,
        TextSize = 15,
        Z = 21,
        Size = UDim2.new(1, 0, 0, 52),
        Parent = u352,

        OnClick = function() -- Line: 1435, Name: OnClick
            -- upvalues: u297 (copy), u295 (copy)
            if u297.tipFor then
                u295.Open("Tip", {
                    To = u297.tipFor
                });
            end;
        end
    }));
    local tipBtn = u297.tipBtn;
    tipBtn.Visible = false;
    u297.slots[tipBtn].Visible = false;
    Kit.small(u352);
    local u369 = Kit.panel({
        Name = "ThrowNote",
        Z = 20,
        Transparency = 0.06,
        Stroke = "StrokeSoft",
        Deco = false,
        Anchor = Vector2.new(1, 0),
        Size = UDim2.fromOffset(184, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u295.Layers.Overlay,
        Radius = Theme.Radius.Medium
    });
    Kit.pad(4, 8, 5, 8).Parent = u369;
    new("UIScale", {
        Name = "Small",
        Scale = SMALL,
        Parent = u369
    });
    u369.Visible = false;
    u297.note = Kit.text({
        Name = "Note",
        Text = "",
        Size = 13,
        Color = "TextDim",
        Z = 21,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        X = Enum.TextXAlignment.Center,
        Parent = u369
    });
    Kit.small(u369);

    local function nameButton(u370, u371, p372, p373, u374, u375) -- Line: 1455
        -- upvalues: u297 (copy), Kit (copy), snowballIcon (ref), new (copy), SMALL (copy)
        local u376 = u371 .. (u374 and "" or "  " .. p372) .. (not p373 and "" or " " .. p373);
        local v377 = u376 .. (not u374 and "" or "\n" .. p372);
        local Label = u370.Label;
        local v378 = u374 and 4 or 8;

        if Label.Position.X.Offset ~= v378 then
            local UDim2_fromOffset_ret = UDim2.fromOffset(v378, 0);
            local UDim2_new_ret = UDim2.new(1, v378 * -2, 1, 0);
            Label.Position = UDim2_fromOffset_ret;
            Label.Size = UDim2_new_ret;
        end;

        local ButtonArt = Label:FindFirstChild("ButtonArt");

        if not u375 or u375 == "" then
            if u297.artKey[u370] then
                u297.artKey[u370] = nil;
                Label.RichText = false;

                if ButtonArt then
                    ButtonArt:Destroy();
                end;
            end;

            Kit.setButtonText(u370, v377);

            return;
        end;

        local table_concat_ret = table.concat({
            u375,
            v377,
            Label.TextSize,
            Kit.Scale or 1
        }, "|");

        if u297.artKey[u370] == table_concat_ret then
            return;
        end;

        u297.artKey[u370] = table_concat_ret;
        Label.RichText = true;
        Kit.setButtonText(u370, (string.gsub(v377, u371, "<font transparency=\"1\">" .. u371 .. "</font>", 1)));

        if ButtonArt and ButtonArt:GetAttribute("Art") ~= u375 then
            ButtonArt:Destroy();
            ButtonArt = nil;
        end;

        if not ButtonArt then
            if u375 == "Snow" then
                ButtonArt = snowballIcon(Kit, Label, Label.ZIndex);
            else
                ButtonArt = new("ImageLabel", {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = u375,
                    ScaleType = Enum.ScaleType.Fit,
                    ZIndex = Label.ZIndex,
                    Parent = Label
                });
            end;

            ButtonArt.Name = "ButtonArt";
            ButtonArt:SetAttribute("Art", u375);

            local function dim() -- Line: 1491
                -- upvalues: ButtonArt (ref), Label (copy)
                if ButtonArt:IsA("ImageLabel") then
                    ButtonArt.ImageTransparency = Label.TextTransparency;

                    return;
                end;

                for _, child in ButtonArt:GetChildren() do
                    child.BackgroundTransparency = Label.TextTransparency;
                end;
            end;

            local u379 = Label:GetPropertyChangedSignal("TextTransparency"):Connect(dim);
            ButtonArt.Destroying:Connect(function() -- Line: 1501
                -- upvalues: u379 (copy)
                u379:Disconnect();
            end);

            if ButtonArt:IsA("ImageLabel") then
                ButtonArt.ImageTransparency = Label.TextTransparency;
            else
                for _, child in ButtonArt:GetChildren() do
                    child.BackgroundTransparency = Label.TextTransparency;
                end;
            end;
        end;

        task.spawn(function() -- Line: 1506
            -- upvalues: Label (copy), Kit (ref), u376 (copy), SMALL (ref), u371 (copy), u297 (ref), u370 (copy), table_concat_ret (copy), u375 (copy), u374 (copy), ButtonArt (ref)
            local TextSize = Label.TextSize;
            local v380 = Kit.measure(u376, Label.FontFace, TextSize, nil, SMALL);
            local v381 = Kit.measure(u371, Label.FontFace, TextSize, nil, SMALL);

            if u297.artKey[u370] ~= table_concat_ret then
                return;
            end;

            local math_floor_ret = math.floor(TextSize * (u375 == "Snow" and 0.98 or (u374 and 1.5 or 1.75)) + 0.5);
            ButtonArt.Size = UDim2.fromOffset(math_floor_ret, math_floor_ret);
            ButtonArt.Position = UDim2.new(0.5, math.floor(v381.X / 2 - v380.X / 2 + 0.5) - ((u375 == "Snow" or u374) and 0 or 3), 0.5, not u374 and 0 or -math.floor(v380.Y / 2 + 0.5));
        end);
    end;

    local function nameRows(p382, u383, u384, u385, u386, u387) -- Line: 1521
        -- upvalues: Kit (copy), u297 (copy), SMALL (copy), u1 (ref)
        local FontFace = p382.FontFace;
        local TextSize = p382.TextSize;
        local table_concat = table.concat;
        local v388 = {};
        local v389 = Kit.Scale or 1;
        local PreferredTextSize = game:GetService("GuiService").PreferredTextSize;
        v388[1], v388[2], v388[3], v388[4], v388[5], v388[6], v388[7], v388[8] = u383, u384, u385, u386, u387 or 0, TextSize, v389, tostring(PreferredTextSize);
        local u390 = table_concat(v388, "|");

        if u297.rows[u390] == nil then
            u297.rows[u390] = false;
            local u391 = false;
            task.spawn(function() -- Line: 1527
                -- upvalues: Kit (ref), FontFace (copy), TextSize (copy), SMALL (ref), u387 (copy), u383 (copy), u384 (copy), u385 (copy), u297 (ref), u390 (copy), u386 (copy), u1 (ref), u391 (ref)
                local function wide(p392) -- Line: 1528
                    -- upvalues: Kit (ref), FontFace (ref), TextSize (ref), SMALL (ref)
                    return Kit.measure(p392, FontFace, TextSize, nil, SMALL).X;
                end;

                local v393;

                if u387 then
                    local v394 = (u387 + 1) / Kit.measure("Hg", FontFace, TextSize, nil, SMALL).Y;
                    local math_floor_ret = math.floor(v394);
                    v393 = math.max(1, math_floor_ret);
                else
                    v393 = 3;
                end;

                local v395 = u383 .. u384 .. u385;
                local rows = u297.rows;

                if Kit.measure(v395, FontFace, TextSize, nil, SMALL).X > u386 then
                    v395 = u1.NameRows(u384, u385, u386, v393, wide);
                end;

                rows[u390] = v395;

                if u391 then
                    u297.update();
                end;
            end);
            u391 = true;
        end;

        return u297.rows[u390] or nil;
    end;

    local function u402(p396, p397, p398) -- Line: 1546
        -- upvalues: u297 (copy), Kit (copy)
        local math_floor_ret = math.floor((p396 - (p398 - 1) * u297.barList.Padding.Offset) / p398);
        local v399;

        if p398 == 2 then
            v399 = p397 % 2 == 1;
        else
            v399 = false;
        end;

        local v400;

        if p398 == 2 and (u297.targetBtn.Visible and not v399) then
            v400 = math.max(56, Kit.MinTouch, Kit.throwNameW());
        else
            v400 = math_floor_ret;
        end;

        for _, v in {
            u297.targetBtn,
            u297.flowerBtn,
            u297.tomatoBtn,
            u297.snowballBtn,
            u297.tipBtn
        } do
            if v.Visible then
                local v401;

                if v399 then
                    v401 = p396;
                elseif v == u297.flowerBtn then
                    v401 = v400;
                elseif v == u297.targetBtn then
                    v401 = math_floor_ret * 2 - v400;
                else
                    v401 = math_floor_ret;
                end;

                u297.slots[v].Size = UDim2.fromOffset(v401, p398 == 1 and (v == u297.targetBtn and 44 or 52) or 44);
                v399 = false;
            end;
        end;

        return math_floor_ret;
    end;

    local function ownsLooks() -- Line: 1564
        -- upvalues: State (copy), Throwables (ref)
        return State.HasPass(Throwables.Pass) == true;
    end;

    local function look() -- Line: 1567
        -- upvalues: State (copy), u297 (copy), Throwables (ref)
        local v403 = State.Profile and State.Profile.Throwables;

        return {
            Positive = u297.wish.Positive or Throwables.Equipped(v403, "Positive"),
            Negative = u297.wish.Negative or Throwables.Equipped(v403, "Negative")
        };
    end;

    local function worn(p404) -- Line: 1571
        -- upvalues: Throwables (ref), look (copy), State (copy)
        local v405 = Throwables.Shown(look(), p404, State.HasPass(Throwables.Pass) == true);

        if v405 then
            return Throwables.ById[v405];
        end;

        return nil;
    end;

    local u406 = 4;
    local u407 = 0;

    local function saveLooks() -- Line: 1579
        -- upvalues: u297 (copy), u406 (ref), u407 (ref), u296 (copy), u295 (copy)
        if u297.saving then
            return;
        end;

        u297.saving = true;
        task.spawn(function() -- Line: 1584
            -- upvalues: u406 (ref), u407 (ref), u297 (ref), u296 (ref), u295 (ref)
            while true do
                while true do
                    local os_clock_ret = os.clock();
                    u406 = math.min(4, u406 + (os_clock_ret - u407) * 0.9);
                    u407 = os_clock_ret;

                    if u406 >= 1 then
                        break;
                    end;

                    task.wait((1 - u406) / 0.9);
                end;

                local v408 = nil;

                for i, v in u297.wish do
                    if v ~= u297.sent[i] then
                        v408 = i;
                    end;
                end;

                if not v408 then
                    u297.saving = false;
                    u297.update();

                    return;
                end;

                local v409 = u297.wish[v408];
                u297.sent[v408] = v409;
                u406 = u406 - 1;
                local success, result = pcall(u296.Actions.Call, "EquipThrowable", {
                    id = v409
                });

                if not (success and (type(result) == "table" and result.ok)) then
                    u297.sent[v408] = nil;

                    if u297.wish[v408] == v409 then
                        u297.wish[v408] = nil;
                        u295.Toast(type(result) == "table" and (result.err or "That didn\'t save. Try again.") or "That didn\'t save. Try again.", "Error");
                    end;

                    u297.picker.Refresh();
                end;
            end;
        end);
    end;

    u297.sent = {};
    u297.picker = ThrowPicker.New(u295, u296, {
        Look = look,
        Owns = ownsLooks,

        Price = function(p410) -- Line: 1624, Name: Price
            -- upvalues: Throwables (ref), u297 (copy)
            local v411;

            if p410.Free then
                v411 = nil;
            else
                v411 = p410.Id;
            end;

            return Throwables.Price(u297.price[Throwables.KindOf[p410.Side]], v411);
        end,

        Pick = function(p412) -- Line: 1627, Name: Pick
            -- upvalues: u297 (copy), u406 (ref), u407 (ref), u296 (copy), u295 (copy)
            u297.wish[p412.Side] = p412.Id;

            if not u297.saving then
                u297.saving = true;
                task.spawn(function() -- Line: 1584
                    -- upvalues: u406 (ref), u407 (ref), u297 (ref), u296 (ref), u295 (ref)
                    while true do
                        while true do
                            local os_clock_ret = os.clock();
                            u406 = math.min(4, u406 + (os_clock_ret - u407) * 0.9);
                            u407 = os_clock_ret;

                            if u406 >= 1 then
                                break;
                            end;

                            task.wait((1 - u406) / 0.9);
                        end;

                        local v413 = nil;

                        for i, v in u297.wish do
                            if v ~= u297.sent[i] then
                                v413 = i;
                            end;
                        end;

                        if not v413 then
                            u297.saving = false;
                            u297.update();

                            return;
                        end;

                        local v414 = u297.wish[v413];
                        u297.sent[v413] = v414;
                        u406 = u406 - 1;
                        local success, result = pcall(u296.Actions.Call, "EquipThrowable", {
                            id = v414
                        });

                        if not (success and (type(result) == "table" and result.ok)) then
                            u297.sent[v413] = nil;

                            if u297.wish[v413] == v414 then
                                u297.wish[v413] = nil;
                                u295.Toast(type(result) == "table" and (result.err or "That didn\'t save. Try again.") or "That didn\'t save. Try again.", "Error");
                            end;

                            u297.picker.Refresh();
                        end;
                    end;
                end);
            end;

            u297.update();
        end,

        Home = function() -- Line: 1632, Name: Home
            -- upvalues: u1 (ref)
            return u1.BarFirst();
        end
    });
    State.ProfileChanged:Connect(function() -- Line: 1636
        -- upvalues: u297 (copy), State (copy), Throwables (ref)
        for i, v in u297.wish do
            if not u297.saving then
                local v415, v416;

                if State.HasPass(Throwables.Pass) == true then
                    if Throwables.Equipped(State.Profile and State.Profile.Throwables, i) == v then
                        v415 = u297.wish;
                        v416 = u297.sent;
                        v415[i] = nil;
                        v416[i] = nil;
                    end;
                else
                    v415 = u297.wish;
                    v416 = u297.sent;
                    v415[i] = nil;
                    v416[i] = nil;
                end;
            end;
        end;
    end);

    function u1.BarFirst() -- Line: 1646
        -- upvalues: u352 (copy), u297 (copy)
        if u352.Visible and not u297.padPlays then
            return u297.flowerBtn;
        end;

        return nil;
    end;

    local function padLanes() -- Line: 1649
        -- upvalues: u296 (copy)
        local Input = u296.Input;

        for _, v in Input and Input.IsLaneKey and { "ButtonA", "DPadUp", "DPadDown", "DPadLeft", "DPadRight" } or {} do
            if Input.IsLaneKey(Enum.KeyCode[v]) then
                return true;
            end;
        end;

        return false;
    end;

    function u1.LaneState() -- Line: 1660
        -- upvalues: Kit (copy), u297 (copy)
        if not Kit.lanesShown() then
            return nil;
        end;

        if u297.hud == nil then
            local Gameplay = script.Parent.Parent:FindFirstChild("Gameplay");

            if Gameplay then
                Gameplay = Gameplay:FindFirstChild("RhythmHUD");
            end;

            local success, result = pcall(function() -- Line: 1667
                -- upvalues: Gameplay (copy)
                local v417 = Gameplay and require(Gameplay);

                return v417;
            end);

            if not (success and (type(result) == "table" and result.DuckState)) then
                result = false;
            end;

            u297.hud = result;
        end;

        local v418 = not u297.hud and {} or u297.hud.DuckState();

        return {
            Rest = (v418.Duck or 0) >= 1,
            Stays = v418.Stays == true
        };
    end;

    local function caps(p419) -- Line: 1678
        -- upvalues: State (copy), Throws (copy)
        local v420 = State.Session();
        local Solo = p419.Solo;

        if Solo then
            if type(v420) == "table" then
                Solo = v420.Featured and Throws.Encore;
            else
                Solo = false;
            end;
        end;

        if type(Solo) == "table" then
            return Solo.PerSolo or Throws.PerSolo;
        end;

        return Throws.PerSolo;
    end;

    local function tomatoes() -- Line: 1687
        -- upvalues: State (copy)
        local v421 = State.Profile and State.Profile.Entitlements;

        return v421 and tonumber(v421.TomatoBasket) or 0;
    end;

    local function cash() -- Line: 1691
        -- upvalues: State (copy)
        return tonumber(State.Profile and State.Profile.JazzCash) or 0;
    end;

    local function priceOf(p422) -- Line: 1696
        -- upvalues: Throwables (ref), look (copy), State (copy), u297 (copy)
        local v423 = Throwables.Shown(look(), p422, State.HasPass(Throwables.Pass) == true);
        local v424;

        if v423 then
            v424 = Throwables.ById[v423];
        else
            v424 = nil;
        end;

        if v424 then
            v424 = v424.Id;
        end;

        return Throwables.Price(u297.price[p422], v424);
    end;

    local function _(p425) -- Line: 1701
        -- upvalues: Throwables (ref), look (copy), State (copy), u297 (copy)
        local v426 = Throwables.Shown(look(), p425, State.HasPass(Throwables.Pass) == true);
        local v427;

        if v426 then
            v427 = Throwables.ById[v426];
        else
            v427 = nil;
        end;

        if v427 then
            v427 = v427.Id;
        end;

        local v428 = Throwables.Price(u297.price[p425], v427);
        local v429;

        if v428 == nil then
            v429 = false;
        else
            local v430;

            if p425 == "Tomato" then
                v429 = false;
                local v431 = State.Profile and State.Profile.Entitlements;

                if (v431 and tonumber(v431.TomatoBasket) or 0) < 1 then
                    v430 = State.Profile and State.Profile.JazzCash;
                    v429 = (tonumber(v430) or 0) < v428;
                end;
            else
                v430 = State.Profile and State.Profile.JazzCash;
                v429 = (tonumber(v430) or 0) < v428;
            end;
        end;

        return v429;
    end;

    function u1.NeedCash(p432) -- Line: 1706
        -- upvalues: u295 (copy), u7 (ref), u297 (copy)
        u295.Toast(string.format("A %s costs ♪ %d Jazz Cash. Get more with a Jazz Cash pack!", string.lower(u7[p432].Name), u297.price[p432]), "Info");
        u295.Open("Shop", {
            Tab = "Passes",
            Focus = "Cash",
            From = "Tomato"
        });
    end;

    local function rosterNow() -- Line: 1712
        -- upvalues: State (copy)
        return State.Current and (type(State.Current.Band) == "table" and State.Current.Band.Roster) or {};
    end;

    local function nameOf(p433) -- Line: 1716
        -- upvalues: State (copy), Chairs (ref)
        local v434 = (State.Current and type(State.Current.Band) == "table" and (State.Current.Band.Roster or {}) or {})[p433];

        if type(v434) == "table" and v434.Name then
            return tostring(v434.Name);
        end;

        local v435 = Chairs.ById[p433];

        return v435 and (v435.Short or v435.Name) or tostring(p433);
    end;

    local function bandTargets(p436) -- Line: 1725
        -- upvalues: State (copy), Players (ref), Chairs (ref)
        local v437 = State.Current and type(State.Current.Band) == "table" and (State.Current.Band.Roster or {}) or {};
        local UserId = Players.LocalPlayer.UserId;
        local v438 = {};
        local v439 = {};

        for _, v in Chairs.List do
            if type(p436.Parts) == "table" and p436.Parts[v.Id] ~= nil then
                local v440 = v437[v.Id];

                if type(v440) == "table" and (v440.UserId and v440.UserId ~= UserId) then
                    table.insert(v439, v.Id);
                else
                    table.insert(v438, v.Id);
                end;
            end;
        end;

        for _, v in v438 do
            table.insert(v439, v);
        end;

        return v439;
    end;

    function u1.NextTarget() -- Line: 1744
        -- upvalues: u297 (copy)
        local targets = u297.targets;

        if #targets == 0 then
            return;
        end;

        u297.target = targets[(table.find(targets, u297.target) or 0) % #targets + 1];
        u297.update();
    end;

    local function liveMoment() -- Line: 1757
        -- upvalues: u297 (copy), u296 (copy), State (copy), SoloTurn (ref), Players (ref), DuetSides (ref), bandTargets (copy)
        u297.isSoloist = false;

        if u296.Mock or State.Phase() ~= "Performing" then
            return nil;
        end;

        local v441 = State.MyState();

        if v441 == "Practice" then
            return nil;
        end;

        local Gameplay = u296.Gameplay;
        local v442;

        if Gameplay then
            v442 = Gameplay.Live;
        else
            v442 = Gameplay;
        end;

        if not (v442 and (v442.Session and (v442.Plan and (v442.Plan.SecPerBeat and (not Gameplay.Local or Gameplay.Local.Kind ~= "Practice"))))) then
            return nil;
        end;

        local v443 = (u296.Clock.ServerNow() - v442.Session.StartTime) / v442.Plan.SecPerBeat;
        local v444 = State.Session();
        local v445;

        if v444 and v444.Id == v442.Session.Id then
            v445 = v444.Assignments;
        else
            v445 = v442.Session.Assignments;
        end;

        local u446 = State.Current and type(State.Current.Band) == "table" and (State.Current.Band.Roster or {}) or {};
        local v451 = SoloTurn.Any(v442.Plan, v445, v443, function(p447, p448) -- Line: 1780
            -- upvalues: u446 (copy)
            local v449 = u446[p447];
            local v450;

            if type(v449) == "table" then
                v450 = v449.UserId == p448;
            else
                v450 = false;
            end;

            return v450;
        end);

        if not (v451 and (type(v451.Assignment) ~= "table" or v451.Assignment.Sealed ~= true)) then
            if v441 == "Active" or (v441 == "Returning" or v444 and v444.Featured) then
                return nil;
            end;

            u297.targets = bandTargets(v442.Plan);

            if #u297.targets == 0 then
                return nil;
            end;

            if not table.find(u297.targets, u297.target) then
                u297.target = u297.targets[1];
            end;

            return {
                Solo = false,
                Key = tostring(v442.Session.Id) .. ":band:" .. u297.target,
                Chair = u297.target,
                Target = u297.target
            };
        end;

        for _, v in v451.Players or {} do
            if v == Players.LocalPlayer.UserId then
                u297.isSoloist = true;

                return nil;
            end;
        end;

        local v452 = SoloTurn.Target(v451);
        local v453 = tostring(v442.Session.Id) .. ":" .. tostring(v451.Slot);

        if v444 then
            v444 = v444.Featured;
        end;

        local v454 = DuetSides.Targets(v444, Players.LocalPlayer.UserId, v451.Players);

        if not v454 then
            return {
                Solo = true,
                Key = v453,
                Chair = v452,
                Target = v452,
                Slot = v451.Slot
            };
        end;

        u297.targets = v454;
        u297.target = DuetSides.Pick(v454, u297.target, v452);

        return {
            Solo = true,
            Duet = true,
            Key = v453,
            Chair = u297.target,
            Target = u297.target,
            Slot = v451.Slot,
            Pick = #v454 > 1
        };
    end;

    local function updateBar() -- Line: 1818
        -- upvalues: u297 (copy), liveMoment (copy), TomatoFx (ref), RoseModel (ref), SnowFx (ref), ThrowFx (ref), u295 (copy), Kit (copy), u352 (copy), u353 (copy), SMALL (copy), Theme (copy), u369 (copy), State (copy), Players (ref), ThrowPicker (ref), u402 (copy), u1 (ref), padLanes (copy), Throws (copy), Throwables (ref), look (copy), nameButton (copy), u6 (ref), u7 (ref), DuetSides (ref), Chairs (ref), nameRows (copy)
        u297.solo = liveMoment();

        if u297.solo or u297.isSoloist then
            TomatoFx.Preload();
            RoseModel.Preload();
            SnowFx.Preload();
            ThrowFx.Preload();
        end;

        local v455;

        if u297.solo and u297.solo.Solo then
            v455 = u297.solo.Key;
        else
            v455 = u297.isSoloist and "you" or nil;
        end;

        if u297.soloKey ~= nil and v455 ~= u297.soloKey then
            ThrowFx.Finish();
            u297.picker.ShutItself();
        end;

        u297.soloKey = v455;
        local v456;

        if u297.solo == nil or #u295.Stack ~= 0 then
            v456 = false;
        else
            v456 = Kit.noticeTurn("Throw");
        end;

        if not v456 then
            Kit.room("Throw", false);
            u297.barKey = nil;
            u352:SetAttribute("UnderCards", nil);
        end;

        if v456 ~= u352.Visible then
            u352.Visible = v456;

            if v456 then
                u353.Scale = 0.85 * SMALL;
                Kit.tween(u353, Theme.Motion.Open, {
                    Scale = SMALL
                }, Theme.Motion.EaseBack);
            end;
        end;

        if not v456 then
            Kit.overLanes("Throw", false);
            u297.picker.Hide();
            u369.Visible = false;
            local GuiService = game:GetService("GuiService");

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u352) then
                GuiService.SelectedObject = nil;
            end;

            return;
        end;

        local v457;

        if Kit.Narrow == true then
            v457 = true;
        elseif Kit.Base == nil then
            v457 = false;
        else
            v457 = Kit.Base.X < 720;
        end;

        local v458 = Kit.smallFloor();
        local math_max_ret = math.max(v458, 14);
        local v459 = Kit.throwNameW();
        local math_max_ret2 = math.max(Kit.Scale or 1, 0.01);
        local v460 = Kit.touchZone(u295.Layers.Overlay);
        local v461;

        if u297.solo.Solo then
            v461 = (State.Current and (type(State.Current.Band) == "table" and State.Current.Band.Roster) or {})[u297.solo.Target];
        else
            v461 = nil;
        end;

        local v462;

        if type(v461) == "table" and (v461.UserId and v461.UserId ~= Players.LocalPlayer.UserId) then
            v462 = v461.UserId;
        else
            v462 = nil;
        end;

        u297.tipFor = v462;
        local tipBtn2 = u297.tipBtn;
        local v463 = u297.tipFor ~= nil;
        tipBtn2.Visible = v463;
        u297.slots[tipBtn2].Visible = v463;
        local v464 = not u297.solo.Solo or u297.solo.Pick == true;
        local targetBtn2 = u297.targetBtn;
        targetBtn2.Visible = v464;
        u297.slots[targetBtn2].Visible = v464;
        local u465 = (v464 and 1 or 0) + 3 + (u297.tipFor and 1 or 0);
        local v466 = State.MyState();
        local v467 = v466 == "Active" and true or v466 == "Returning";
        local v468;

        if v467 then
            v468 = Kit.laneColumns(true);
        else
            v468 = nil;
        end;

        if v468 and not (v468.Split or v468.Low) then
            v468 = nil;
        end;

        local v469;

        if v467 then
            v469 = Kit.Narrow == true and true or v468 ~= nil;
        else
            v469 = v467;
        end;

        local v470 = u295.Layers.Overlay.AbsoluteSize.Y / math_max_ret2;

        local function atRest(p471) -- Line: 1889
            local v472 = p471:FindFirstChildOfClass("UIScale");
            local v473 = p471.AbsoluteSize / (not v472 and 1 or math.max(v472.Scale, 0.01));

            return p471.AbsolutePosition + p471.AnchorPoint * (p471.AbsoluteSize - v473), v473;
        end;

        local v474 = ThrowPicker.Under(Kit);
        local math_max_ret3 = math.max(52, Kit.MinTouch);
        local math_max_ret4 = math.max(44, Kit.MinTouch);
        local v475 = math.floor(Kit.Base.X) .. "x" .. math.floor(v470);

        if v460 and v460.Jump then
            u297.jumpTop = v460.Jump;
            u297.jumpAt = v475;
        end;

        local v476 = (not v460 or u297.jumpAt ~= v475) and 12 or u297.jumpTop;
        local v477 = math.max(13, Kit.smallFloor()) * 1.2;
        local v478 = 4 + (math.ceil(v477) * 2 + 9) * SMALL;
        local v479 = not v469 and v470 - Kit.TopInset - 8 - v476 - v478 < (u465 * (math_max_ret3 + 8) + 38) * SMALL + v474;
        local v480 = v469 and "Row" or (v479 and "Grid" or "Column");
        local u481 = v469 and 4 or ((v457 or v479) and 8 or 12);
        local u482 = v468 and 4 or 8;
        local v483 = v480 .. u481 .. (v468 and "Side" or "");

        if u297.barShape ~= v483 then
            u297.barShape = v483;
            local v484;

            if v480 == "Column" then
                v484 = Enum.FillDirection.Vertical;
            else
                v484 = Enum.FillDirection.Horizontal;
            end;

            u297.barList.FillDirection = v484;
            u297.barList.Wraps = v480 ~= "Column";
            u297.barList.Padding = UDim.new(0, u482);
            local barPad = u297.barPad;
            local barPad2 = u297.barPad;
            local barPad3 = u297.barPad;
            local barPad4 = u297.barPad;
            local UDim_new_ret = UDim.new(0, u481);
            local UDim_new_ret2 = UDim.new(0, u481);
            local UDim_new_ret3 = UDim.new(0, u481);
            local UDim_new_ret4 = UDim.new(0, v469 and 4 or 10);
            barPad.PaddingLeft = UDim_new_ret;
            barPad2.PaddingRight = UDim_new_ret2;
            barPad3.PaddingBottom = UDim_new_ret3;
            barPad4.PaddingTop = UDim_new_ret4;
            u297.title.Visible = not v469;
            local v485;

            if v469 then
                v485 = Vector2.zero;
            else
                v485 = Vector2.new(1, 0);
            end;

            u352.AnchorPoint = v485;
        end;

        local v486 = Kit.throwBarOwn(v479, v457);
        local v487, v488;

        if v469 then
            local LeaveStage = u295.Layers.HUD:FindFirstChild("LeaveStage", true);
            local v489, v490;

            if LeaveStage then
                local v491 = LeaveStage:FindFirstChildOfClass("UIScale");
                v489 = LeaveStage.AbsoluteSize / (not v491 and 1 or math.max(v491.Scale, 0.01));
                v490 = LeaveStage.AbsolutePosition + LeaveStage.AnchorPoint * (LeaveStage.AbsoluteSize - v489);
            else
                v490 = nil;
                v489 = nil;
            end;

            local v492;

            if LeaveStage and LeaveStage.Visible then
                v492 = (v490 - u295.Layers.Overlay.AbsolutePosition) / math_max_ret2;
            else
                v492 = Vector2.new(u295.Layers.Overlay.AbsoluteSize.X / math_max_ret2, Kit.TopInset + 8);
            end;

            local v493;

            if v468 then
                v493 = v468.Right.W;
            elseif Kit.Narrow == true then
                v493 = Kit.Base.X - 16;
            else
                v493 = v492.X - 16;
            end;

            local function across(p494) -- Line: 1932
                -- upvalues: u465 (copy), u482 (copy), u481 (copy)
                return u465 * p494 + (u465 - 1) * u482 + u481 * 2;
            end;

            local math_min_ret = math.min(v493, u465 * 104 + (u465 - 1) * 8 + u481 * 2);
            local v495 = u465 * v459 + (u465 - 1) * u482 + u481 * 2;

            if math_min_ret < v495 then
                if v495 * SMALL > v493 then
                    v495 = math_min_ret;
                end;
            else
                v495 = math_min_ret;
            end;

            v486 = math.floor(v495);

            if v468 then
                v487 = math.floor(v468.Right.X + v468.Right.W - v486 * SMALL);
                local v496;

                if LeaveStage and LeaveStage.Visible then
                    v496 = v492.Y + v489.Y / math_max_ret2 + 4;
                else
                    v496 = v468.Right.Y;
                end;

                v488 = math.floor(v496);
            elseif Kit.Narrow == true then
                local v497 = Kit.TopInset - 8;

                for _, v in { "TopBar", "LeaveStage" } do
                    local v498 = u295.Layers.HUD:FindFirstChild(v, true);

                    if v498 and v498.Visible then
                        local v499 = v498:FindFirstChildOfClass("UIScale");
                        local v500 = v498.AbsoluteSize / (not v499 and 1 or math.max(v499.Scale, 0.01));
                        v497 = math.max(v497, ((v498.AbsolutePosition + v498.AnchorPoint * (v498.AbsoluteSize - v500)).Y - u295.Layers.Overlay.AbsolutePosition.Y + v500.Y) / math_max_ret2);
                    end;
                end;

                local Overlay = u295.Layers.Overlay;
                local SoloWords = Overlay:FindFirstChild("SoloWords");
                local v501;

                if SoloWords == nil then
                    v501 = false;
                else
                    v501 = SoloWords:GetAttribute("UnderBar") ~= true;
                end;

                local SoloResults = Overlay:FindFirstChild("SoloResults");
                local v502;

                if SoloResults == nil or SoloResults:FindFirstChildWhichIsA("GuiObject") == nil then
                    v502 = false;
                else
                    v502 = SoloResults.AbsoluteSize.Y > 1;
                end;

                if u297.barKey ~= u297.solo.Key then
                    u297.barKey = u297.solo.Key;
                    local v503;

                    if v501 then
                        v503 = Kit.bandStacks();
                    else
                        v503 = v501;
                    end;

                    u297.barUnder = v503;
                    local v504;

                    if v502 then
                        v504 = Kit.bandStacks();
                    else
                        v504 = v502;
                    end;

                    u297.barUnderCards = v504;
                end;

                if u297.barUnder and v501 then
                    v497 = math.max(v497, SoloWords.Position.Y.Offset + SoloWords.Size.Y.Offset);
                else
                    u297.barUnder = false;
                end;

                if u297.barUnderCards and v502 then
                    v497 = math.max(v497, (SoloResults.AbsolutePosition.Y - Overlay.AbsolutePosition.Y + SoloResults.AbsoluteSize.Y) / math_max_ret2);
                else
                    u297.barUnderCards = false;
                end;

                u352:SetAttribute("UnderCards", u297.barUnderCards or nil);
                v488 = math.floor(v497 + 6);
                local v505 = Kit.noticeBand();

                if v505 then
                    local v506 = v505.X + math.max(0, v505.W - v486 * SMALL) / 2;
                    v487 = math.floor(v506);
                    v488 = math.floor(v505.Y);
                else
                    v487 = 8;
                end;
            else
                v488 = math.floor(v492.Y - 4);
                v487 = 8;
            end;
        else
            v487 = nil;
            v488 = nil;
        end;

        local v507 = v486 - u481 * 2;
        local v508 = v480 == "Column" and 1 or ((not v469 or v459 > (v507 - (u465 - 1) * u482) / u465) and 2 or u465);
        local v509 = u402(v507, u465, v508) < math_max_ret * 10;

        if v508 ~= 1 then
            u465 = math.ceil(u465 / v508);
        end;

        local v510;

        if v469 then
            v510 = u465 * math_max_ret4 + 8 + (u465 - 1) * u482;
        elseif v479 then
            v510 = u465 * (math_max_ret4 + 8) + 30 + u481;
        else
            v510 = u465 * (math_max_ret3 + 8) + 30 + u481 - (not v464 and 0 or math_max_ret3 - math_max_ret4);
        end;

        u352.Size = UDim2.fromOffset(v486, v510);
        local v511;

        if v467 then
            v511 = u1.LaneState();
        else
            v511 = nil;
        end;

        local v512 = v511 == nil and true or v511.Rest;
        local v513 = v469 and Kit.noticeBand() ~= nil and (v512 and "Rest" or "Play") or false;

        if u297.barSee ~= v513 then
            u297.barSee = v513;
            local v514, v515 = Kit.NoticeBand.Bar(v513 == "Rest");
            u352.BackgroundTransparency = not v513 and 0.06 or v514;

            for _, v in {
                u297.targetBtn,
                u297.flowerBtn,
                u297.tomatoBtn,
                u297.snowballBtn,
                u297.tipBtn,
                u297.picker.Tab
            } do
                local v516;

                if v513 then
                    v516 = v515;
                else
                    v516 = nil;
                end;

                Kit.seeThrough(v, v516);
                Kit.outlined(v.Label, v513 ~= false);
            end;
        end;

        if v469 then
            u352.Position = UDim2.fromOffset(v487, v488);
        else
            local v517 = v510 * SMALL + v474;
            local math_max_ret5 = math.max(0, (v470 + v517) / 2 + v478 - (v470 - v476));
            local math_max_ret6 = math.max(0, (v470 - v517) / 2 - 8);
            local v518 = (v470 - v517) / 2 - math.min(math_max_ret5, math_max_ret6);
            local math_min_ret = math.min(Kit.TopInset, v470 - v517 - v478 - v476);
            local v519 = math.max(v518, math_min_ret) + 0.5;
            v488 = math.floor(v519);
            v487 = Kit.Base.X - 12 - v486 * SMALL;
            u352.Position = UDim2.new(1, -12, 0, v488);
        end;

        if v468 ~= nil ~= u352:HasTag("JBS_ToastAvoid") then
            for _, v in { u352, u297.picker.Holder } do
                if v468 then
                    v:AddTag("JBS_ToastAvoid");
                else
                    v:RemoveTag("JBS_ToastAvoid");
                end;
            end;
        end;

        local v520 = not v512 and padLanes();
        u297.padPlays = v520;
        local v521;

        if v468 == nil then
            v521 = false;
        else
            v521 = v468.Split and v488 + v510 * SMALL + v474 > v468.Right.Y + v468.Right.H;
        end;

        local Place = u297.picker.Place;
        local v522 = {
            X = v487,
            Y = v488,
            W = v486 * SMALL,
            H = v510 * SMALL,
            Clear = v512,
            Beside = v521
        };
        local v523;

        if v511 == nil then
            v523 = false;
        else
            v523 = v511.Stays;
        end;

        v522.Front = v523;
        v522.Mode = v468 and "Side" or (v469 and "Row" or (v479 and "Grid" or (v457 and "Top" or "Column")));
        local v524 = Place(v522);
        local v525;

        if v468 == nil then
            v525 = false;
        else
            v525 = v468.Split and v488 + v510 * SMALL > v468.Right.Y + v468.Right.H;
        end;

        Kit.overLanes("Throw", v525);
        local math_max_ret5 = math.max(184, v486);
        u369.Size = UDim2.fromOffset(math_max_ret5, 0);
        u369.Position = UDim2.new(1, -12, 0, (math.floor(v488 + v510 * SMALL + v474 + 4)));

        if u297.padPlays then
            local GuiService = game:GetService("GuiService");

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u352) then
                GuiService.SelectedObject = nil;
            end;
        end;

        if v469 and (Kit.Narrow == true and not v468) then
            Kit.room("Throw", true, u295.Layers.Overlay.AbsolutePosition.Y + math.max(v488 + v510 * SMALL, v524 or 0) * math_max_ret2);
        else
            Kit.room("Throw", false);
        end;

        local v526 = State.Profile and State.Profile.Entitlements;
        local v527 = v526 and tonumber(v526.TomatoBasket) or 0;
        local solo = u297.solo;
        local v528 = State.Session();
        local Solo = solo.Solo;

        if Solo then
            if type(v528) == "table" then
                Solo = v528.Featured and Throws.Encore;
            else
                Solo = false;
            end;
        end;

        local v529;

        if type(Solo) == "table" then
            v529 = Solo.PerSolo or Throws.PerSolo;
        else
            v529 = Throws.PerSolo;
        end;

        local v530 = os.clock() - u297.last < Throws.Cooldown;
        local v531 = Throwables.Shown(look(), "Flower", State.HasPass(Throwables.Pass) == true);
        local v532;

        if v531 then
            v532 = Throwables.ById[v531];
        else
            v532 = nil;
        end;

        local v533 = not v532 and "Rose" or v532.Short;

        if v532 then
            v532 = v532.Icon;
        end;

        nameButton(u297.flowerBtn, "🌹", v533, nil, v509, v532);
        local tipBtn3 = u297.tipBtn;
        local Label = tipBtn3.Label;
        local v534 = v509 and 4 or 8;

        if Label.Position.X.Offset ~= v534 then
            local UDim2_fromOffset_ret = UDim2.fromOffset(v534, 0);
            local UDim2_new_ret = UDim2.new(1, v534 * -2, 1, 0);
            Label.Position = UDim2_fromOffset_ret;
            Label.Size = UDim2_new_ret;
        end;

        local ButtonArt = Label:FindFirstChild("ButtonArt");

        if u297.artKey[tipBtn3] then
            u297.artKey[tipBtn3] = nil;
            Label.RichText = false;

            if ButtonArt then
                ButtonArt:Destroy();
            end;
        end;

        Kit.setButtonText(tipBtn3, ("♪" .. (v509 and "" or "  Tip") .. "") .. (v509 and "\nTip" or ""));
        Kit.setEnabled(u297.tipBtn, v512 or not v511.Stays);
        Kit.setEnabled(u297.flowerBtn, not v530);
        local v535 = {};

        for i, v in u297.paidBtn do
            local v536 = Throwables.Shown(look(), i, State.HasPass(Throwables.Pass) == true);
            local v537;

            if v536 then
                v537 = Throwables.ById[v536];
            else
                v537 = nil;
            end;

            local v538 = Throwables.Shown(look(), i, State.HasPass(Throwables.Pass) == true);
            local v539;

            if v538 then
                v539 = Throwables.ById[v538];
            else
                v539 = nil;
            end;

            if v539 then
                v539 = v539.Id;
            end;

            local v540 = Throwables.Price(u297.price[i], v539);
            local v541;

            if v537 then
                v541 = v537.Short;
            else
                v541 = u7[i].Name;
            end;

            local v542;

            if v540 then
                if i == "Tomato" and v527 >= 1 then
                    v542 = "×" .. v527;
                else
                    v542 = "♪" .. v540;
                end;
            else
                v542 = nil;
            end;

            local v543;

            if v537 then
                v543 = v537.Icon;
            else
                v543 = i == "Snowball" and "Snow" or nil;
            end;

            nameButton(v, u6[i], v541, v542, v509, v543);
            local v544 = Throwables.Shown(look(), i, State.HasPass(Throwables.Pass) == true);
            local v545;

            if v544 then
                v545 = Throwables.ById[v544];
            else
                v545 = nil;
            end;

            if v545 then
                v545 = v545.Id;
            end;

            local v546 = Throwables.Price(u297.price[i], v545);
            local v547;

            if v546 == nil then
                v547 = false;
            else
                local v548;

                if i == "Tomato" then
                    v547 = false;
                    local v549 = State.Profile and State.Profile.Entitlements;

                    if (v549 and tonumber(v549.TomatoBasket) or 0) < 1 then
                        v548 = State.Profile and State.Profile.JazzCash;
                        v547 = (tonumber(v548) or 0) < v546;
                    end;
                else
                    v548 = State.Profile and State.Profile.JazzCash;
                    v547 = (tonumber(v548) or 0) < v546;
                end;
            end;

            local v550 = v547 and "Gold" or "Ghost";

            if v:GetAttribute("Style") ~= v550 then
                Kit.setStyle(v, v550);
            end;

            local v551;

            if u7[i].Capped == true then
                v551 = v529 <= (u297.mine[i .. " " .. u297.solo.Key] or 0);
            else
                v551 = false;
            end;

            if v551 then
                table.insert(v535, u7[i].Many);
            end;

            Kit.setEnabled(v, v547 or not (v551 or v530));
        end;

        table.sort(v535, function(p552, p553) -- Line: 2096
            -- upvalues: u7 (ref)
            local v554;

            if p552 == u7.Snowball.Many then
                v554 = false;
            else
                v554 = p553 == u7.Snowball.Many;
            end;

            return v554;
        end);

        if v464 then
            local v555 = State.Session();
            local targetBtn3 = u297.targetBtn;
            local v556, v557, v558, v559;

            if u297.solo.Duet then
                if v555 then
                    v555 = v555.Featured;
                end;

                v556 = DuetSides.NameOf(v555, u297.solo.Target);

                if not v556 then
                    v557 = u297.solo.Target;
                    v558 = (State.Current and type(State.Current.Band) == "table" and (State.Current.Band.Roster or {}) or {})[v557];

                    if type(v558) == "table" and v558.Name then
                        v556 = tostring(v558.Name);
                    else
                        v559 = Chairs.ById[v557];
                        v556 = v559 and (v559.Short or v559.Name) or tostring(v557);
                    end;
                end;
            else
                v557 = u297.solo.Target;
                v558 = (State.Current and type(State.Current.Band) == "table" and (State.Current.Band.Roster or {}) or {})[v557];

                if type(v558) == "table" and v558.Name then
                    v556 = tostring(v558.Name);
                else
                    v559 = Chairs.ById[v557];
                    v556 = v559 and (v559.Short or v559.Name) or tostring(v557);
                end;
            end;

            local Size = u297.slots[targetBtn3].Size;
            local v560 = Size.X.Offset < 140;
            local v561 = v560 and 2 or 8;

            if targetBtn3.Label.Position.X.Offset ~= v561 then
                local Label2 = targetBtn3.Label;
                local Label3 = targetBtn3.Label;
                local UDim2_fromOffset_ret = UDim2.fromOffset(v561, 0);
                local UDim2_new_ret = UDim2.new(1, v561 * -2, 1, 0);
                Label2.Position = UDim2_fromOffset_ret;
                Label3.Size = UDim2_new_ret;
            end;

            local v562 = #u297.targets <= 1 and "" or (v560 and " ›" or "  ›");
            local v563 = nameRows(targetBtn3.Label, v560 and "" or "At ", v556, v562, Size.X.Offset - v561 * 2 - 2, (math.max(Size.Y.Offset, Kit.MinTouch)));
            targetBtn3.Label.TextWrapped = v563 ~= nil;
            Kit.setButtonText(targetBtn3, v563 or v556 .. v562);
        end;

        local confirm = u297.confirm;

        if confirm then
            if os.clock() < u297.confirm.Until then
                confirm = u297.confirm.Text;
            else
                confirm = false;
            end;
        end;

        local v564 = (State.Current and type(State.Current.Band) == "table" and (State.Current.Band.Roster or {}) or {})[u297.solo.Target];
        local note = u297.note;

        if not confirm then
            if #v535 > 0 then
                confirm = "No more " .. table.concat(v535, " or ") .. (u297.solo.Solo and v529 == Throws.PerSolo and " this solo" or " this song");
            else
                confirm = not (u297.solo.Solo and (type(v564) == "table" and v564.Name)) and "" or (nameRows(u297.note, "", "For " .. v564.Name, "", math_max_ret5 - 18) or "For " .. v564.Name);
            end;
        end;

        note.Text = confirm;
        local v565;

        if u297.note.Text == "" then
            v565 = false;
        else
            v565 = not v469;
        end;

        u369.Visible = v565;
    end;

    u297.update = updateBar;

    function u297.cool(p566) -- Line: 2125
        -- upvalues: Throws (copy), u297 (copy), Kit (copy)
        local v567 = tonumber(Throws.Cooldown) or 0;
        local math_max_ret = math.max(v567, 0.001);
        local v568 = tonumber(p566) or 0;
        local math_clamp_ret = math.clamp(v568, 0, math_max_ret);

        for _, v in { u297.flowerCd, u297.tomatoCd, u297.snowballCd } do
            v.Size = UDim2.fromScale(1, math_clamp_ret / math_max_ret);
            Kit.tween(v, math_clamp_ret, {
                Size = UDim2.fromScale(1, 0)
            }, Enum.EasingStyle.Linear);
        end;
    end;

    function u1.Throw(p569) -- Line: 2135
        -- upvalues: u297 (copy), u6 (ref), u7 (ref), Throwables (ref), look (copy), State (copy), u1 (ref), Throws (copy), Kit (copy), Players (ref), u296 (copy), DuetSides (ref), u295 (copy), updateBar (copy)
        local solo = u297.solo;

        if not (solo and u6[p569]) then
            return false;
        end;

        local v570 = u7[p569];

        if v570 then
            local v571 = Throwables.Shown(look(), p569, State.HasPass(Throwables.Pass) == true);
            local v572;

            if v571 then
                v572 = Throwables.ById[v571];
            else
                v572 = nil;
            end;

            if v572 then
                v572 = v572.Id;
            end;

            local v573 = Throwables.Price(u297.price[p569], v572);
            local v574;

            if v573 == nil then
                v574 = false;
            else
                local v575;

                if p569 == "Tomato" then
                    v574 = false;
                    local v576 = State.Profile and State.Profile.Entitlements;

                    if (v576 and tonumber(v576.TomatoBasket) or 0) < 1 then
                        v575 = State.Profile and State.Profile.JazzCash;
                        v574 = (tonumber(v575) or 0) < v573;
                    end;
                else
                    v575 = State.Profile and State.Profile.JazzCash;
                    v574 = (tonumber(v575) or 0) < v573;
                end;
            end;

            if v574 then
                u1.NeedCash(p569);

                return false;
            end;
        end;

        local v577;

        if v570 == nil then
            v577 = false;
        else
            v577 = v570.Capped == true;
        end;

        local v578 = State.Session();
        local Solo = solo.Solo;

        if Solo then
            if type(v578) == "table" then
                Solo = v578.Featured and Throws.Encore;
            else
                Solo = false;
            end;
        end;

        local v579;

        if type(Solo) == "table" then
            v579 = Solo.PerSolo or Throws.PerSolo;
        else
            v579 = Throws.PerSolo;
        end;

        local v580 = p569 .. " " .. solo.Key;
        local os_clock_ret = os.clock();
        local v581 = u297.mine[v580] or 0;

        if u297.busy or (os_clock_ret - u297.last < Throws.Cooldown or v577 and v579 <= v581) then
            return false;
        end;

        u297.busy = true;
        u297.last = os_clock_ret;

        if v577 then
            u297.mine[v580] = v581 + 1;
        end;

        local v582 = u297;
        v582.seq = v582.seq + 1;
        Kit.sound("React");
        u297.cool(Throws.Cooldown);
        local v583 = u1.EffectsLevel();
        local v584 = v583 == "Reduced" and true or Kit.Reduced();
        local Target = solo.Target;
        local v585 = Throwables.Shown(look(), p569, State.HasPass(Throwables.Pass) == true);
        local v586;

        if v585 then
            v586 = Throwables.ById[v585];
        else
            v586 = nil;
        end;

        local v587 = Throwables.Shown(look(), p569, State.HasPass(Throwables.Pass) == true);
        local v588;

        if v587 then
            v588 = Throwables.ById[v587];
        else
            v588 = nil;
        end;

        if v588 then
            v588 = v588.Id;
        end;

        local v589 = Throwables.Price(u297.price[p569], v588);
        local v590;

        if v583 == "Off" or type(Target) ~= "string" then
            v590 = nil;
        else
            v590 = {
                Pending = true,
                Cancelled = false
            };
            local v591;

            if v586 then
                v591 = v586.Id;
            else
                v591 = v586;
            end;

            if u1.PlayThrow(p569, Target, Players.LocalPlayer, v584, v590, v591) then
                local v592 = u297;
                v592.own = v592.own + 1;
                local v593;

                if v586 then
                    v593 = v586.Icon;
                else
                    v593 = v586;
                end;

                u1.Float(u6[p569], true, v593);
            else
                v590 = nil;
            end;
        end;

        local v594 = not u297.saving;
        local v595 = u296.Actions.Call("Throw", {
            kind = p569,
            seq = u297.seq,
            target = DuetSides.SendTarget(solo),
            free = not v589 and true or nil
        });
        u297.busy = false;
        local v596 = u297;
        v596.thrown = v596.thrown + 1;
        u297.lastResult = {
            Kind = p569,
            Ok = v595.ok,
            Err = v595.err,
            Data = v595.data
        };

        if v590 and not v595.ok then
            v590.Cancelled = true;
            local v597 = u297;
            v597.own = v597.own - 1;
        end;

        if v590 then
            v590.Pending = false;
        end;

        if v595.ok then
            local v598 = type(v595.data) == "table" and (v595.data or {}) or {};
            local v599;

            if type(v598.Chair) == "string" then
                v599 = v598.Chair;
            else
                v599 = solo.Target;
            end;

            if v590 and v599 ~= Target then
                v590.Cancelled = true;
                local v600 = u297;
                v600.own = v600.own - 1;
                v590 = nil;
            end;

            if not (v590 or (v583 == "Off" or not v599)) then
                local v601 = u297;
                v601.own = v601.own + 1;
                local v602;

                if v586 then
                    v602 = v586.Id;
                else
                    v602 = v586;
                end;

                u1.PlayThrow(p569, v599, Players.LocalPlayer, v584, nil, v602);
                local v603;

                if v586 then
                    v603 = v586.Icon;
                else
                    v603 = v586;
                end;

                u1.Float(u6[p569], true, v603);
            end;

            local v604 = tonumber(v598.Left);
            local v605 = {};
            local v606;

            if v570 then
                local v607;

                if v586 then
                    v607 = v586.Word;
                else
                    v607 = u6[p569] .. " " .. v570.Hit;
                end;

                local v608;

                if v598.Paid == "Cash" then
                    v608 = " −♪" .. (v589 or u297.price[p569]);
                else
                    v608 = not v604 and "" or string.format(" %d left", v604);
                end;

                v606 = v607 .. v608;
            else
                v606 = not v586 and "🌹 Your rose landed!" or v586.Word;
            end;

            v605.Text = v606;
            v605.Until = os.clock() + 1.8;
            u297.confirm = v605;
        else
            local v609;

            if type(v595.data) == "table" then
                v609 = v595.data.Reason or nil;
            else
                v609 = nil;
            end;

            if v577 then
                local mine = u297.mine;

                if v609 ~= "Cap" then
                    v579 = math.max(0, (u297.mine[v580] or 1) - 1);
                end;

                mine[v580] = v579;

                if v609 == "Full" then
                    for i, v in u7 do
                        if v.Capped == true then
                            u297.mine[i .. " " .. solo.Key] = v579;
                        end;
                    end;
                end;
            end;

            if v609 == "Cooldown" then
                local v610 = tonumber(v595.data.Wait) or 0;
                local math_clamp_ret = math.clamp(v610, 0, Throws.Cooldown);
                u297.last = os.clock() - Throws.Cooldown + math_clamp_ret;
                u297.cool(math_clamp_ret);
            elseif v609 == "NoCash" then
                u1.NeedCash(not v570 and "Tomato" or p569);
            elseif v609 == "Busy" then
                u297.confirm = {
                    Text = "Busy! Try again.",
                    Until = os.clock() + 1.8
                };
            elseif v609 == "Look" then
                local v611 = Throwables.SideOf[p569];

                if v611 and (v594 and not u297.saving) then
                    local sent = u297.sent;
                    u297.wish[v611] = nil;
                    sent[v611] = nil;
                    u297.picker.Refresh();
                end;

                u295.Toast(v595.err or "Try again.", "Info");
            else
                u295.Toast(v595.err or "That throw didn\'t land.", "Info");
            end;
        end;

        updateBar();

        return v595.ok;
    end;

    local function fxFolder() -- Line: 2259
        local JBS_Throws = workspace:FindFirstChild("JBS_Throws");

        if not JBS_Throws then
            JBS_Throws = Instance.new("Folder");
            JBS_Throws.Name = "JBS_Throws";
            JBS_Throws.Parent = workspace;
        end;

        return JBS_Throws;
    end;

    local function markerOf(p612) -- Line: 2268
        local JazzClub = workspace:FindFirstChild("JazzClub");

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("Stage");
        end;

        local v613;

        if JazzClub then
            v613 = JazzClub:FindFirstChild("Markers");
        else
            v613 = JazzClub;
        end;

        if v613 then
            v613 = v613:FindFirstChild(p612);
        end;

        local v614 = nil;

        if v613 and v613:IsA("BasePart") then
            return v613.CFrame, JazzClub;
        end;

        if v613 and v613:IsA("Attachment") then
            return v613.WorldCFrame, JazzClub;
        end;

        if v613 and v613:IsA("Model") then
            v614 = v613:GetPivot();
        end;

        return v614, JazzClub;
    end;

    local function floorBelow(p615, p616) -- Line: 2283
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = p616;
        local v617 = workspace:Raycast(p615 + Vector3.new(0, 4, 0), Vector3.new(0, -16, 0), RaycastParams_new_ret);

        if v617 then
            v617 = v617.Position;
        end;

        return v617;
    end;

    local function fly(u618, u619, u620, u621, u622, p623) -- Line: 2295
        -- upvalues: RunService (ref)
        local u624 = p623 or {};
        local Magnitude = (u620 - u619).Magnitude;
        local math_clamp_ret = math.clamp(Magnitude / (u624.Speed or 30), u624.Min or 0.45, u624.Max or 1.3);
        local math_clamp_ret2 = math.clamp(Magnitude * (u624.Arc or 0.22), u624.ApexMin or 2.5, u624.ApexMax or 12);
        local Token = u624.Token;
        u618:PivotTo(CFrame.new(u619) * u621(0));
        local JBS_Throws = workspace:FindFirstChild("JBS_Throws");

        if not JBS_Throws then
            JBS_Throws = Instance.new("Folder");
            JBS_Throws.Name = "JBS_Throws";
            JBS_Throws.Parent = workspace;
        end;

        u618.Parent = JBS_Throws;
        local os_clock_ret = os.clock();
        local u625 = nil;
        u625 = RunService.Heartbeat:Connect(function() -- Line: 2305
            -- upvalues: u618 (copy), u625 (ref), Token (copy), u624 (ref), os_clock_ret (copy), math_clamp_ret (copy), u619 (copy), u620 (copy), math_clamp_ret2 (copy), u621 (copy), u622 (copy)
            if not u618.Parent then
                u625:Disconnect();

                return;
            end;

            if Token and Token.Cancelled then
                u625:Disconnect();

                if u624.OnCancel then
                    u624.OnCancel();
                end;

                return;
            end;

            local v626 = (os.clock() - os_clock_ret) / math_clamp_ret;
            local math_clamp_ret3 = math.clamp(v626, 0, 1);
            u618:PivotTo(CFrame.new(u619:Lerp(u620, math_clamp_ret3) + Vector3.new(0, math_clamp_ret2 * 4 * math_clamp_ret3 * (1 - math_clamp_ret3), 0)) * u621(math_clamp_ret3));

            if math_clamp_ret3 >= 1 and not (Token and (Token.Pending and os.clock() - os_clock_ret < math_clamp_ret + 3)) then
                u625:Disconnect();
                u622();
            end;
        end);
    end;

    local function splat(u627, p628, p629, p630, u631, p632) -- Line: 2329
        -- upvalues: fxPart (ref), RunService (ref), TweenService (ref)
        local JBS_Throws = workspace:FindFirstChild("JBS_Throws");

        if not JBS_Throws then
            JBS_Throws = Instance.new("Folder");
            JBS_Throws.Name = "JBS_Throws";
            JBS_Throws.Parent = workspace;
        end;

        local u633 = 1;

        local function finish() -- Line: 2332
            -- upvalues: u633 (ref), u631 (copy)
            u633 = u633 - 1;

            if u633 == 0 then
                u631();
            end;
        end;

        if not p630 then
            for i = 1, 7 do
                local u634 = fxPart("Bit", Enum.PartType.Ball, Vector3.new(1, 1, 1) * (0.18 + math.random() * 0.16), Color3.fromRGB(math.random(186, 222), 34, 28));
                u634.Position = u627;
                u634.Parent = JBS_Throws;
                local v635 = math.random() - 0.5;
                local v636 = math.random() * 0.9;
                local v637 = math.random() - 0.5;
                local u638 = (p628 * 0.7 + Vector3.new(v635, v636, v637)).Unit * (5 + math.random() * 5);
                local os_clock_ret = os.clock();
                local u639 = nil;
                u639 = RunService.Heartbeat:Connect(function() -- Line: 2346
                    -- upvalues: os_clock_ret (copy), u634 (copy), u639 (ref), u627 (copy), u638 (copy)
                    local v640 = os.clock() - os_clock_ret;

                    if v640 < 0.55 and u634.Parent then
                        u634.Position = u627 + u638 * v640 + Vector3.new(0, -15 * v640 * v640, 0);

                        return;
                    end;

                    u639:Disconnect();
                    u634:Destroy();
                end);
                local _ = i;
            end;
        end;

        if p629 then
            u633 = u633 + 1;
            local v641 = p632 or 2.2;
            local u642 = fxPart("Splat", Enum.PartType.Cylinder, Vector3.new(0.06, v641, v641), Color3.fromRGB(178, 30, 26));
            u642.CFrame = CFrame.new(p629 + Vector3.new(0, 0.05, 0)) * CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
            u642.Transparency = 0.15;
            u642.Parent = JBS_Throws;
            local u643 = 0.5;
            task.delay(1.4, function() -- Line: 193
                -- upvalues: u642 (copy), finish (copy), TweenService (ref), u643 (copy)
                if not u642.Parent then
                    if finish then
                        finish();
                    end;

                    return;
                end;

                for _, descendant in u642:GetDescendants() do
                    if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                        TweenService:Create(descendant, TweenInfo.new(u643), {
                            Transparency = 1
                        }):Play();
                    end;
                end;

                if u642:IsA("BasePart") then
                    TweenService:Create(u642, TweenInfo.new(u643), {
                        Transparency = 1
                    }):Play();
                end;

                task.delay(u643 + 0.05, function() -- Line: 208
                    -- upvalues: u642 (ref), finish (ref)
                    u642:Destroy();

                    if finish then
                        finish();
                    end;
                end);
            end);
        end;

        u633 = u633 - 1;

        if u633 == 0 then
            u631();
        end;
    end;

    local function splash(p644, p645, p646) -- Line: 2371
        -- upvalues: fxPart (ref), TweenService (ref)
        local JBS_Throws = workspace:FindFirstChild("JBS_Throws");

        if not JBS_Throws then
            JBS_Throws = Instance.new("Folder");
            JBS_Throws.Name = "JBS_Throws";
            JBS_Throws.Parent = workspace;
        end;

        local v647 = p645.Magnitude <= 0.05 and Vector3.new(0, 0, 1) or p645.Unit;
        local u648 = fxPart("Splash", Enum.PartType.Cylinder, Vector3.new(0.05, 0.6, 0.6), Color3.fromRGB(196, 28, 24));
        u648.CFrame = CFrame.lookAt(p644, p644 + v647) * CFrame.Angles(0, 1.5707963267948966, 0);
        u648.Transparency = 0.1;
        u648.Parent = JBS_Throws;
        TweenService:Create(u648, TweenInfo.new(p646 and 0.2 or 0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = Vector3.new(0.05, 3.2, 3.2)
        }):Play();
        local u649 = nil;
        local u650 = 0.45;
        task.delay(0.25, function() -- Line: 193
            -- upvalues: u648 (copy), u649 (copy), TweenService (ref), u650 (copy)
            if not u648.Parent then
                if u649 then
                    u649();
                end;

                return;
            end;

            for _, descendant in u648:GetDescendants() do
                if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                    TweenService:Create(descendant, TweenInfo.new(u650), {
                        Transparency = 1
                    }):Play();
                end;
            end;

            if u648:IsA("BasePart") then
                TweenService:Create(u648, TweenInfo.new(u650), {
                    Transparency = 1
                }):Play();
            end;

            task.delay(u650 + 0.05, function() -- Line: 208
                -- upvalues: u648 (ref), u649 (ref)
                u648:Destroy();

                if u649 then
                    u649();
                end;
            end);
        end);

        for i = 1, p646 and 2 or 5 do
            local v651 = v647:Cross(Vector3.new(0, 1, 0));
            local v652 = (v651.Magnitude <= 0.05 and Vector3.new(1, 0, 0) or v651.Unit) * ((math.random() - 0.5) * 1.4);
            local v653 = (math.random() - 0.5) * 1.2;
            local v654 = v652 + Vector3.new(0, v653, 0);
            local v655 = 0.35 + math.random() * 0.35;
            local u656 = fxPart("Splotch", Enum.PartType.Ball, Vector3.new(v655, v655, v655 * 0.35), Color3.fromRGB(math.random(176, 214), 24, 22));
            u656.CFrame = CFrame.lookAt(p644 + v654 + v647 * 0.05, p644 + v654 + v647);
            u656.Parent = JBS_Throws;
            local u657 = nil;
            local u658 = 0.45;
            task.delay(i * 0.06 + 0.8, function() -- Line: 193
                -- upvalues: u656 (copy), u657 (copy), TweenService (ref), u658 (copy)
                if not u656.Parent then
                    if u657 then
                        u657();
                    end;

                    return;
                end;

                for _, descendant in u656:GetDescendants() do
                    if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                        TweenService:Create(descendant, TweenInfo.new(u658), {
                            Transparency = 1
                        }):Play();
                    end;
                end;

                if u656:IsA("BasePart") then
                    TweenService:Create(u656, TweenInfo.new(u658), {
                        Transparency = 1
                    }):Play();
                end;

                task.delay(u658 + 0.05, function() -- Line: 208
                    -- upvalues: u656 (ref), u657 (ref)
                    u656:Destroy();

                    if u657 then
                        u657();
                    end;
                end);
            end);
            local _ = i;
        end;
    end;

    local function seatOf(p659, p660, p661) -- Line: 2396
        local JazzClub = workspace:FindFirstChild("JazzClub");
        local v662 = JazzClub and JazzClub:FindFirstChild("Stage") and JazzClub.Stage:FindFirstChild("Markers");

        if v662 then
            v662 = v662:FindFirstChild(p659);
        end;

        if v662 then
            v662 = v662:GetAttribute("SeatHeight");
        end;

        if type(v662) ~= "number" or v662 <= 0 then
            return nil;
        end;

        local v663 = p660.Position + Vector3.new(0, 1, 0);
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = p661;
        local v664 = workspace:Raycast(v663 + Vector3.new(0, 4, 0), Vector3.new(0, -16, 0), RaycastParams_new_ret);

        if v664 then
            v664 = v664.Position;
        end;

        return (v664 or p660.Position) + Vector3.new(0, v662 + 0.05, 0);
    end;

    local function bodyOf(p665, p666, p667) -- Line: 2409
        -- upvalues: State (copy), Players (ref)
        local v668 = State.Current and State.Current.Band and State.Current.Band.Roster;

        if v668 then
            v668 = v668[p665];
        end;

        local v669 = v668 and v668.UserId and Players:GetPlayerByUserId(v668.UserId);

        if v669 then
            v669 = v669.Character;
        end;

        if not v669 then
            if p666 then
                p666 = p666:FindFirstChild("BandNpcs");
            end;

            for _, v in p666 and p666:GetChildren() or {} do
                if v:GetAttribute("Chair") == p665 then
                    v669 = v;
                    break;
                end;
            end;
        end;

        local v670;

        if v669 then
            v670 = v669:FindFirstChild("HumanoidRootPart");
        else
            v670 = v669;
        end;

        if v670 and (v670:IsA("BasePart") and (v670.Position - p667).Magnitude < 30) then
            return v670, v669;
        end;

        return nil, nil;
    end;

    local function atMe(p671) -- Line: 2433
        -- upvalues: liveMoment (copy), State (copy), u297 (copy), Players (ref), u296 (copy)
        liveMoment();
        local v672 = (State.Current and type(State.Current.Band) == "table" and (State.Current.Band.Roster or {}) or {})[p671];
        local isSoloist = u297.isSoloist;

        if not isSoloist then
            if type(v672) == "table" and v672.UserId == Players.LocalPlayer.UserId then
                isSoloist = u296.State.MyState() ~= "Practice";
            else
                isSoloist = false;
            end;
        end;

        return isSoloist;
    end;

    function u1.PlayThrow(p673, p674, p675, u676, p677, p678) -- Line: 2450
        -- upvalues: markerOf (copy), u6 (ref), Players (ref), bodyOf (copy), seatOf (copy), u297 (copy), Throwables (ref), liveMoment (copy), State (copy), u296 (copy), ThrowFx (ref), RoseModel (ref), buildBouquet (ref), fly (copy), TweenService (ref), SnowFx (ref), buildTomato (ref), TomatoFx (ref), splash (copy), splat (copy)
        local v679, v680 = markerOf(p674);

        if not (v679 and u6[p673]) then
            return false;
        end;

        local v681 = v679.LookVector * Vector3.new(1, 0, 1);
        local u682 = v681.Magnitude <= 0.1 and Vector3.new(0, 0, 1) or v681.Unit;
        local u683 = {};
        local JBS_Throws = workspace:FindFirstChild("JBS_Throws");

        if not JBS_Throws then
            JBS_Throws = Instance.new("Folder");
            JBS_Throws.Name = "JBS_Throws";
            JBS_Throws.Parent = workspace;
        end;

        u683[1] = JBS_Throws;

        for _, v in Players:GetPlayers() do
            if v.Character then
                table.insert(u683, v.Character);
            end;
        end;

        for _, v in { "BandNpcs", "MusicStands", "Markers" } do
            local v684;

            if v680 then
                v684 = v680:FindFirstChild(v);
            else
                v684 = v680;
            end;

            if v684 then
                table.insert(u683, v684);
            end;
        end;

        local v685, u686 = bodyOf(p674, v680, v679.Position);
        local v687;

        if v685 then
            v687 = v685.Position;
        else
            v687 = v679.Position + Vector3.new(0, 2.5, 0);
        end;

        local v688 = v679.Position + Vector3.new(0, 1, 0);
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = u683;
        local v689 = workspace:Raycast(v688 + Vector3.new(0, 4, 0), Vector3.new(0, -16, 0), RaycastParams_new_ret);
        local v690 = v689 and v689.Position or v687 - Vector3.new(0, 3, 0);
        local u691 = seatOf(p674, v679, u683);
        local u692 = u691 or v690 + u682 * 0.9;
        local v693 = p675 and p675.Character and p675.Character:FindFirstChild("HumanoidRootPart");
        local u694;

        if v693 and (v693:IsA("BasePart") and (v693.Position - v687).Magnitude < 140) then
            u694 = v693.Position + Vector3.new(0, 1.5, 0);
        else
            u694 = v690 + u682 * 18 + u682:Cross(Vector3.new(0, 1, 0)) * ((math.random() - 0.5) * 12) + Vector3.new(0, 4, 0);
        end;

        local v695 = u297;
        v695.fx = v695.fx + 1;

        local function done() -- Line: 2485
            -- upvalues: u297 (ref)
            local v696 = u297;
            v696.fx = v696.fx - 1;
        end;

        local v697;

        if p678 then
            v697 = Throwables.ById[p678];
        else
            v697 = nil;
        end;

        liveMoment();
        local v698 = (State.Current and type(State.Current.Band) == "table" and (State.Current.Band.Roster or {}) or {})[p674];
        local isSoloist = u297.isSoloist;

        if not isSoloist then
            if type(v698) == "table" and v698.UserId == Players.LocalPlayer.UserId then
                isSoloist = u296.State.MyState() ~= "Practice";
            else
                isSoloist = false;
            end;
        end;

        local math_atan2_ret = math.atan2(-u682.X, -u682.Z);

        local function roseSpot() -- Line: 2495
            -- upvalues: u692 (copy)
            local v699 = (math.random() - 0.5) * 0.6;
            local v700 = (math.random() - 0.5) * 0.6;

            return u692 + Vector3.new(v699, 0, v700);
        end;

        local function roseTurn(p701) -- Line: 2498
            local v702 = (p701 and 130 or 70) + (math.random() - 0.5) * 50;

            return math.rad(v702);
        end;

        if v697 and (v697.Model and v697.Side == Throwables.SideOf[p673]) then
            if u296.Camera and u296.Camera.SoloView then
                u682 = u296.Camera:SoloView(p674) or u682;
            end;

            if v680 then
                v680 = v680:FindFirstChild("Markers");
            end;

            if v680 then
                v680 = v680:FindFirstChild(p674);
            end;

            local v703 = v680 and v680:GetAttribute("Spot") == "Piano" and "PIANO" or p674;
            local Play = ThrowFx.Play;
            local v704 = {
                Def = v697
            };
            local JBS_Throws2 = workspace:FindFirstChild("JBS_Throws");

            if not JBS_Throws2 then
                JBS_Throws2 = Instance.new("Folder");
                JBS_Throws2.Name = "JBS_Throws";
                JBS_Throws2.Parent = workspace;
            end;

            v704.Folder = JBS_Throws2;
            v704.From = u694;
            v704.Mark = Vector3.new(v679.Position.X, v690.Y, v679.Position.Z);
            v704.View = u682;
            v704.Chair = v703;
            v704.Body = u686;
            v704.Seated = u691 ~= nil;
            v704.Reduced = u676;
            v704.Token = p677;

            function v704.Floor(p705) -- Line: 2509
                -- upvalues: u683 (copy)
                local RaycastParams_new_ret2 = RaycastParams.new();
                RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret2.FilterDescendantsInstances = u683;
                local v706 = workspace:Raycast(p705 + Vector3.new(0, 4, 0), Vector3.new(0, -16, 0), RaycastParams_new_ret2);

                if v706 then
                    v706 = v706.Position;
                end;

                return v706;
            end;

            local v707 = (math.random() - 0.5) * 0.6;
            local v708 = (math.random() - 0.5) * 0.6;
            v704.Landing = u692 + Vector3.new(v707, 0, v708);
            local v709 = 130 + (math.random() - 0.5) * 50;
            v704.Yaw = math_atan2_ret + math.rad(v709);
            v704.Mine = isSoloist;

            if Play(v704, done) then
                return true;
            end;
        end;

        local function cancelled(u710) -- Line: 2520
            -- upvalues: u297 (ref)
            return function() -- Line: 2521
                -- upvalues: u710 (copy), u297 (ref)
                u710:Destroy();
                local v711 = u297;
                v711.fx = v711.fx - 1;
            end;
        end;

        if p673 == "Flower" then
            local v712 = RoseModel.Build();
            local u713 = v712 or buildBouquet(u676);

            if not v712 then
                pcall(function() -- Line: 2530
                    -- upvalues: u713 (copy)
                    u713:ScaleTo(1.2);
                end);
            end;

            local u714 = u676 and 0 or 6.283185307179586;
            local u715 = not v712 and 1.53588974175501 or RoseModel.Lie;
            local v716 = (v712 ~= nil and 130 or 70) + (math.random() - 0.5) * 50;
            local math_rad_ret = math.rad(v716);
            local v717 = (math.random() - 0.5) * 0.6;
            local v718 = (math.random() - 0.5) * 0.6;
            fly(u713, u694, u692 + Vector3.new(v717, 0, v718) + Vector3.new(0, not v712 and 0.28 or RoseModel.Rest, 0), function(p719) -- Line: 2538
                -- upvalues: math_atan2_ret (copy), math_rad_ret (copy), u714 (copy), u715 (copy)
                return CFrame.Angles(0, math_atan2_ret + math_rad_ret, 0) * CFrame.Angles(p719 * (u714 + u715), 0, 0);
            end, function() -- Line: 2540
                -- upvalues: u713 (copy), done (copy), TweenService (ref)
                local u720 = u713;
                local u721 = done;
                local u722 = 0.8;
                task.delay(5, function() -- Line: 193
                    -- upvalues: u720 (copy), u721 (copy), TweenService (ref), u722 (copy)
                    if not u720.Parent then
                        if u721 then
                            u721();
                        end;

                        return;
                    end;

                    for _, descendant in u720:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                            TweenService:Create(descendant, TweenInfo.new(u722), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;

                    if u720:IsA("BasePart") then
                        TweenService:Create(u720, TweenInfo.new(u722), {
                            Transparency = 1
                        }):Play();
                    end;

                    task.delay(u722 + 0.05, function() -- Line: 208
                        -- upvalues: u720 (ref), u721 (ref)
                        u720:Destroy();

                        if u721 then
                            u721();
                        end;
                    end);
                end);
            end, {
                Token = p677,

                OnCancel = function() -- Line: 2521
                    -- upvalues: u713 (copy), u297 (ref)
                    u713:Destroy();
                    local v723 = u297;
                    v723.fx = v723.fx - 1;
                end
            });
        else
            local v724;

            if u686 then
                v724 = u686:FindFirstChild("Head");
            else
                v724 = u686;
            end;

            local u725;

            if v685 then
                u725 = v685.Position + Vector3.new(0, 0.7, 0) + u682 * 0.7;
            else
                u725 = v687 + u682 * 0.7;
            end;

            if v724 and (v724:IsA("BasePart") and v685) then
                u725 = v685.Position:Lerp(v724.Position, 0.45) + u682 * 0.7;
            end;

            local u726 = p673 == "Snowball";
            local u727;

            if u726 then
                u727 = SnowFx.Build(u676);
            else
                u727 = buildTomato();
            end;

            fly(u727, u694, u725, function(p728) -- Line: 2552
                -- upvalues: u676 (copy)
                if u676 then
                    return CFrame.identity;
                end;

                return CFrame.Angles(p728 * 7, p728 * 4, 0);
            end, function() -- Line: 2554
                -- upvalues: u726 (copy), u676 (copy), u727 (copy), fly (ref), u725 (ref), u692 (copy), TomatoFx (ref), SnowFx (ref), u694 (ref), u686 (copy), u691 (copy), isSoloist (copy), done (copy), splash (ref), splat (ref), u682 (ref)
                if u726 or u676 then
                    u727:Destroy();
                else
                    pcall(function() -- Line: 2560
                        -- upvalues: u727 (ref)
                        u727:ScaleTo(0.8);
                    end);
                    fly(u727, u725, u692 + Vector3.new(0, 0.3, 0), function(p729) -- Line: 2563
                        return CFrame.Angles(p729 * 2, 0, p729 * 1.2);
                    end, function() -- Line: 2565
                        -- upvalues: u727 (ref)
                        u727:Destroy();
                    end, {
                        Min = 0.3,
                        Max = 0.3,
                        ApexMin = 0.2,
                        ApexMax = 0.2
                    });
                end;

                if not (u726 or TomatoFx.Ready()) then
                    splash(u725, u694 - u725, u676);
                    splat(u725, u682, u692, u676, done, u691 and 1.5 or 2.2);

                    return;
                end;

                local v730;

                if u726 then
                    v730 = SnowFx.Play;
                else
                    v730 = TomatoFx.Play;
                end;

                local v731 = {};
                local JBS_Throws2 = workspace:FindFirstChild("JBS_Throws");

                if not JBS_Throws2 then
                    JBS_Throws2 = Instance.new("Folder");
                    JBS_Throws2.Name = "JBS_Throws";
                    JBS_Throws2.Parent = workspace;
                end;

                v731.Folder = JBS_Throws2;
                v731.At = u725;
                v731.Toward = u694 - u725;
                v731.Body = u686;
                v731.Landing = u692;
                v731.PuddleSize = u691 and 1.5 or 2.2;
                v731.Reduced = u676;
                v731.NoBurst = isSoloist;
                v730(v731, done);
            end, {
                Speed = 70,
                Min = 0.25,
                Max = 0.55,
                Arc = 0.12,
                ApexMin = 1,
                ApexMax = 6,
                Token = p677,

                OnCancel = function() -- Line: 2521
                    -- upvalues: u727 (copy), u297 (ref)
                    u727:Destroy();
                    local v732 = u297;
                    v732.fx = v732.fx - 1;
                end
            });
        end;

        return true;
    end;

    function u1.OnThrow(p733) -- Line: 2596
        -- upvalues: u6 (ref), u297 (copy), Players (ref), u1 (ref), Kit (copy), Throwables (ref), liveMoment (copy), State (copy), u296 (copy)
        if type(p733) ~= "table" or (not u6[p733.k] or type(p733.c) ~= "string") then
            return;
        end;

        local v734 = u297;
        v734.relays = v734.relays + 1;

        if p733.f == Players.LocalPlayer.UserId then
            local v735 = u297;
            v735.ownRelays = v735.ownRelays + 1;

            return;
        end;

        local v736 = u1.EffectsLevel();

        if v736 == "Off" then
            return;
        end;

        local v737 = v736 == "Reduced" and true or Kit.Reduced();

        if (v737 and 5 or 12) <= u297.fx then
            return;
        end;

        local v738;

        if type(p733.f) == "number" then
            v738 = Players:GetPlayerByUserId(p733.f) or nil;
        else
            v738 = nil;
        end;

        local v739;

        if type(p733.s) == "string" then
            v739 = Throwables.ById[p733.s];
        else
            v739 = nil;
        end;

        local v740;

        if v739 then
            v740 = v739.Id;
        else
            v740 = v739;
        end;

        u1.PlayThrow(p733.k, p733.c, v738, v737, nil, v740);
        local c = p733.c;
        liveMoment();
        local v741 = (State.Current and type(State.Current.Band) == "table" and (State.Current.Band.Roster or {}) or {})[c];
        local isSoloist = u297.isSoloist;

        if not isSoloist then
            if type(v741) == "table" and v741.UserId == Players.LocalPlayer.UserId then
                isSoloist = u296.State.MyState() ~= "Practice";
            else
                isSoloist = false;
            end;
        end;

        if not isSoloist then
            u1.Float(u6[p733.k], true, v739 and (v739.Side == Throwables.SideOf[p733.k] and v739.Icon) or nil);
        end;
    end;

    function u1.DevState() -- Line: 2624
        -- upvalues: u298 (copy), u352 (copy), u297 (copy), State (copy), u1 (ref), look (copy), Throwables (ref), ThrowFx (ref), following (copy), u333 (copy)
        local v742 = 0;

        for _, child in u298:GetChildren() do
            if child:IsA("Frame") then
                v742 = v742 + 1;
            end;
        end;

        local v743 = {
            Bar = u352.Visible,
            Solo = u297.solo and {
                Key = u297.solo.Key,
                Chair = u297.solo.Chair,
                Target = u297.solo.Target,
                Slot = u297.solo.Slot,
                IsSolo = u297.solo.Solo
            } or nil,
            Soloist = u297.isSoloist
        };
        local v744 = State.Profile and State.Profile.Entitlements;
        v743.Tomatoes = v744 and tonumber(v744.TomatoBasket) or 0;
        v743.Cash = tonumber(State.Profile and State.Profile.JazzCash) or 0;
        v743.Price = u297.price;
        v743.Mine = u297.solo and u297.mine["Tomato " .. u297.solo.Key] or 0;
        v743.MineSnow = u297.solo and u297.mine["Snowball " .. u297.solo.Key] or 0;
        v743.Cards = v742;
        v743.LastCard = u297.lastCard;
        v743.Fx = u297.fx;
        v743.Relays = u297.relays;
        v743.Thrown = u297.thrown;
        v743.LastResult = u297.lastResult;
        v743.Own = u297.own;
        v743.OwnRelays = u297.ownRelays;
        v743.Confirm = u297.confirm and u297.confirm.Text;
        v743.Effects = u1.EffectsLevel();
        v743.Targets = u297.targets;
        v743.Shape = u297.barShape;
        v743.Buttons = {
            u297.flowerBtn.Label.ContentText,
            u297.tomatoBtn.Label.ContentText,
            u297.snowballBtn.Label.ContentText,
            u297.note.Text,
            u297.targetBtn.Visible and u297.targetBtn.Label.Text or nil
        };
        v743.Look = look();
        v743.OwnsLooks = State.HasPass(Throwables.Pass) == true;
        v743.Picker = u297.picker.DevState();
        v743.ThrowFx = ThrowFx.DevState();
        v743.CardsAt = { u298.AbsolutePosition.X, u298.AbsolutePosition.Y, u298.AbsoluteSize.X };
        v743.Following = following();
        v743.Words = u333.Last;
        v743.WordsShown = u333.Shown;
        local v745;

        if u333.Fire == nil then
            v745 = false;
        else
            v745 = u333.Fire.Parent ~= nil;
        end;

        v743.WordsFire = v745;
        v743.WordsAt = u333.Live and {
            u333.Live.AbsolutePosition.X,
            u333.Live.AbsolutePosition.Y,
            u333.Live.AbsoluteSize.X,
            u333.Live.AbsoluteSize.Y
        } or nil;

        return v743;
    end;

    table.insert(u295.StackListeners, updateBar);
    Kit.RoomChanged:Connect(function() -- Line: 2645
        -- upvalues: u352 (copy), Kit (copy), updateBar (copy)
        if u352.Visible and not Kit.noticeTurn("Throw") then
            task.defer(updateBar);
        end;
    end);
    task.spawn(function() -- Line: 2650
        -- upvalues: updateBar (copy), u1 (ref)
        while true do
            local v746, v747;

            repeat
                task.wait(0.2);
                v746, v747 = pcall(function() -- Line: 2653
                    -- upvalues: updateBar (ref), u1 (ref)
                    updateBar();

                    if u1.TipInSong then
                        u1.TipInSong();
                    end;
                end);
            until not v746;

            warn("[JBS] throw bar:", v747);
            task.wait(5);
        end;
    end);

    if not u296.Mock then
        task.spawn(function() -- Line: 2666
            -- upvalues: Shared (ref), u1 (ref)
            local Net = require(Shared.Net);
            Net.Event("Spotlight").OnClientEvent:Connect(function(p748) -- Line: 2668
                -- upvalues: u1 (ref)
                if type(p748) == "table" and p748.Kind == "SoloResult" then
                    u1.OnSoloResult(p748);
                end;
            end);
            Net.Unreliable("ThrowRelay").OnClientEvent:Connect(u1.OnThrow);
        end);
    end;
end;

function u1.Start(u749, u750) -- Line: 2678
    -- upvalues: Config (copy), u1 (copy), Detail (copy), Chairs (copy), Players (copy), u5 (copy), Progression (copy), u2 (copy), u4 (copy), Shared (copy), startSoloMoments (copy)
    local Kit = u749.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u750.State;
    local u751 = {
        cheerFor = nil,
        last = 0,
        alive = 0,
        burst = {}
    };
    local Audience = Config.Audience;
    local u752 = new("Frame", {
        Name = "Reactions",
        BackgroundTransparency = 1,
        ZIndex = 15,
        Size = UDim2.fromScale(1, 1),
        Parent = u749.Layers.Overlay
    });

    local function floatsShow() -- Line: 2689
        -- upvalues: u752 (copy), u749 (copy), Kit (copy)
        u752.Visible = not (u749.Playing and Kit.Gui and Kit.Gui.DisplayOrder > 20);
    end;

    if Kit.Gui then
        Kit.Gui:GetPropertyChangedSignal("DisplayOrder"):Connect(floatsShow);
    end;

    function u1.EffectsLevel() -- Line: 2699
        -- upvalues: u750 (copy)
        local v753 = u750.Settings and u750.Settings.Get() or {};
        local AudienceEffects = v753.AudienceEffects;
        local v754 = AudienceEffects ~= "Reduced" and AudienceEffects ~= "Off" and "Full" or AudienceEffects;

        return v754 == "Full" and v753.ReducedParticles == true and "Reduced" or v754;
    end;

    function u1.Float(p755, p756, p757) -- Line: 2711
        -- upvalues: u1 (ref), u751 (copy), Detail (ref), u752 (copy), u749 (copy), Kit (copy), new (copy), Theme (copy)
        local v758 = u1.EffectsLevel();

        if v758 == "Off" or u751.alive >= ((v758 == "Reduced" or Detail.Low()) and 10 or 40) then
            return;
        end;

        local v759 = u751;
        v759.alive = v759.alive + 1;
        u752.Visible = not (u749.Playing and Kit.Gui and Kit.Gui.DisplayOrder > 20);
        local v760;

        if u749.Playing then
            if math.random() < 0.5 then
                v760 = 0.03 + math.random() * 0.1;
            else
                v760 = 0.87 + math.random() * 0.1;
            end;
        else
            v760 = 0.2 + math.random() * 0.6;
        end;

        local v761 = p756 and 26 or 34 + math.random(0, 10);
        local u762, u763;

        if type(p757) == "string" and p757 ~= "" then
            u762 = new("ImageLabel", {
                Name = "Text",
                BackgroundTransparency = 1,
                ZIndex = 15,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(v760, 0.86),
                Size = UDim2.fromOffset(v761 + 14, v761 + 14),
                Image = p757,
                ScaleType = Enum.ScaleType.Fit,
                Parent = u752
            });
            u763 = "ImageTransparency";
        else
            u762 = Kit.text({
                Z = 15,
                Text = p755,
                Size = v761,
                Dim = UDim2.fromOffset(v761 + 16, v761 + 16),
                Anchor = Vector2.new(0.5, 0.5),
                Pos = UDim2.fromScale(v760, 0.86),
                X = Enum.TextXAlignment.Center,
                Parent = u752
            });
            u762.TextColor3 = Color3.new(1, 1, 1);
            u763 = "TextTransparency";
        end;

        local u764 = 2.2 + math.random() * 0.8;

        if Kit.Reduced() or v758 == "Reduced" then
            u762[u763] = 0.1;
            Kit.tween(u762, u764, {
                [u763] = 1
            });
        else
            u762.Rotation = math.random(-15, 15);
            local v765 = new("UIScale", {
                Scale = 0.4,
                Parent = u762
            });
            Kit.tween(v765, Theme.Motion.Short, {
                Scale = 1
            }, Theme.Motion.EaseBack);
            Kit.tween(u762, u764, {
                Position = UDim2.fromScale(v760 + (math.random() - 0.5) * 0.08, 0.42 + math.random() * 0.12),
                Rotation = math.random(-25, 25)
            }, Theme.Motion.EaseSoft);
            task.delay(u764 * 0.55, function() -- Line: 2743
                -- upvalues: Kit (ref), u762 (ref), u764 (copy), u763 (ref)
                Kit.tween(u762, u764 * 0.45, {
                    [u763] = 1
                });
            end);
        end;

        task.delay(u764 + 0.05, function() -- Line: 2747
            -- upvalues: u751 (ref), u762 (ref)
            local v766 = u751;
            v766.alive = v766.alive - 1;
            u762:Destroy();
        end);
    end;

    local u767 = Kit.panel({
        Name = "SeatedBar",
        Z = 20,
        Transparency = 0.06,
        Deco = false,
        Anchor = Vector2.new(0.5, 1),
        Pos = UDim2.new(0.5, 0, 1, -12),
        Size = UDim2.fromOffset(0, 64),
        Auto = Enum.AutomaticSize.X,
        Parent = u749.Layers.Overlay
    });
    u767.Visible = false;
    u767.SelectionGroup = true;
    Kit.pad(8, 10, 8, 10).Parent = u767;
    Kit.list(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center).Parent = u767;
    u751.bar = u767;
    local Camera = u750.Camera;

    local function watching() -- Line: 2765
        -- upvalues: Camera (copy)
        local v768;

        if Camera == nil or Camera.IsWatching == nil then
            v768 = false;
        else
            v768 = Camera:IsWatching() == true;
        end;

        return v768;
    end;

    u751.watchBtn = Kit.button({
        Name = "Watch",
        Text = "Watch",
        Style = "Ghost",
        Order = 0,
        TextSize = 15,
        Z = 21,
        Size = UDim2.fromOffset(120, 48),
        Parent = u767,

        OnClick = function() -- Line: 2768, Name: OnClick
            -- upvalues: Camera (copy)
            if Camera and Camera.SetWatching then
                local v769;

                if Camera == nil or Camera.IsWatching == nil then
                    v769 = false;
                else
                    v769 = Camera:IsWatching() == true;
                end;

                Camera:SetWatching(not v769);
            end;
        end
    });

    local function watchLabel() -- Line: 2773
        -- upvalues: Kit (copy), u751 (copy), Camera (copy)
        local setButtonText = Kit.setButtonText;
        local watchBtn = u751.watchBtn;
        local v770;

        if Camera == nil or Camera.IsWatching == nil then
            v770 = false;
        else
            v770 = Camera:IsWatching() == true;
        end;

        setButtonText(watchBtn, v770 and "Free cam" or "Watch");
    end;

    if Camera and Camera.WatchChanged then
        Camera.WatchChanged:Connect(watchLabel);
    end;

    local v771;

    if Camera == nil then
        v771 = false;
    else
        v771 = Camera.SetWatching ~= nil;
    end;

    u751.watchBtn.Visible = v771;
    u751.tipBtn = Kit.button({
        Name = "Tip",
        Text = "Tip",
        Glyph = "coin",
        Style = "Gold",
        Order = 40,
        TextSize = 16,
        Z = 21,
        Size = UDim2.fromOffset(110, 48),
        Parent = u767,

        OnClick = function() -- Line: 2780, Name: OnClick
            -- upvalues: u749 (copy)
            u749.Open("Tip");
        end
    });
    local v772 = tonumber(Audience.TipMin) or 1;
    local math_floor_ret = math.floor(v772);
    local math_max_ret = math.max(1, math_floor_ret);
    local v773 = Audience.TipPresets[1];
    u751.tipTo = nil;
    u751.tipAmount = v773;
    u751.tipCustom = false;
    local u775 = u749.Window({
        Name = "Tip",
        Title = "Tip a musician",
        Subtitle = "Send some of your Jazz Cash to a player on stage.",
        AllowWhilePlaying = true,
        MaxSize = Vector2.new(680, 600),

        OnOpen = function(p774) -- Line: 2792, Name: OnOpen
            -- upvalues: u751 (copy), u1 (ref)
            if type(p774) == "table" and p774.To ~= nil then
                u751.tipTo = p774.To;
            end;

            u1.RefreshTip();
        end
    });

    function u1.TipInSong() -- Line: 2802
        -- upvalues: u749 (copy), u775 (copy), u1 (ref), Kit (copy), u751 (copy)
        local v776;

        if u749.Playing and table.find(u749.Stack, u775) then
            v776 = u1.LaneState();
        else
            v776 = nil;
        end;

        local Window = Kit.NoticeBand.Window;
        local v777 = {
            Open = v776 ~= nil,
            Playing = u749.Playing == true
        };
        local v778;

        if v776 == nil then
            v778 = false;
        else
            v778 = v776.Stays;
        end;

        v777.Stays = v778;
        local v779;

        if v776 == nil then
            v779 = false;
        else
            v779 = v776.Rest;
        end;

        v777.Rest = v779;
        local v780 = Window(v777);
        Kit.overLanes("Tip", v780 == "Front");

        if v780 == "Shut" then
            if u751.tipBox then
                u751.tipBox:ReleaseFocus();
            end;

            local Toasts = u749.Screens.Toasts;

            if u751.tipAsk and (Toasts and Toasts.CloseModal) then
                Toasts.CloseModal();
            end;

            u775.Close(true);
        end;
    end;

    table.insert(u749.StackListeners, u1.TipInSong);
    local v781 = Kit.scroll({
        Kind = "List",
        Parent = u775.Body
    });
    v781.ZIndex = 7;
    Kit.list(Enum.FillDirection.Vertical, 10).Parent = v781;
    Kit.pad(2, 8, 8, 2).Parent = v781;
    Kit.text({
        Text = "1. Who gets it?",
        Font = "BodyBold",
        Size = 16,
        Order = 1,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 22),
        Parent = v781
    });
    u751.tipPlayers = new("Frame", {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = v781
    });
    local v782 = Kit.grid(UDim2.fromOffset(196, 52), 8);
    v782.HorizontalAlignment = Enum.HorizontalAlignment.Left;
    v782.Parent = u751.tipPlayers;
    Kit.text({
        Text = "2. How much?",
        Font = "BodyBold",
        Size = 16,
        Order = 3,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 22),
        Parent = v781
    });
    local v783 = {};

    for _, v in Audience.TipPresets do
        local v784 = {
            Id = tostring(v),
            Text = "♪ " .. v
        };
        table.insert(v783, v784);
    end;

    table.insert(v783, {
        Id = "Custom",
        Text = "Custom"
    });
    local u785 = new("Frame", {
        Name = "CustomRow",
        BackgroundTransparency = 1,
        LayoutOrder = 5,
        Visible = false,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 52),
        Parent = v781
    }, { Kit.list(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center) });
    local u786 = new("TextBox", {
        Name = "Amount",
        LayoutOrder = 1,
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        Text = "",
        PlaceholderText = "Type an amount",
        TextSize = 20,
        ZIndex = 9,
        Size = UDim2.new(1, -108, 1, 0),
        FontFace = Theme.Font.BodyBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Paint = {
            BackgroundColor3 = "PanelHi",
            TextColor3 = "Text",
            PlaceholderColor3 = "TextDim"
        },
        Parent = u785
    }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("Stroke", 1.5, 0.2), Kit.pad(0, 12, 0, 12) });
    u751.tipBox = u786;
    Kit.button({
        Name = "All",
        Text = "All",
        Style = "Ghost",
        Order = 2,
        TextSize = 16,
        Z = 9,
        Size = UDim2.new(0, 100, 1, 0),
        Parent = u785,

        OnClick = function() -- Line: 2845, Name: OnClick
            -- upvalues: u786 (copy), State (copy)
            local v787 = tonumber(State.Profile and State.Profile.JazzCash) or 0;
            local math_floor_ret2 = math.floor(v787);
            local math_max_ret2 = math.max(0, math_floor_ret2);
            u786.Text = tostring(math_max_ret2);
        end
    });
    local v790, v791 = Kit.segmented({
        Options = v783,
        Value = tostring(u751.tipAmount),

        OnChanged = function(p788) -- Line: 2848, Name: OnChanged
            -- upvalues: u751 (copy), u786 (copy), u1 (ref)
            u751.tipCustom = p788 == "Custom";
            local v789;

            if u751.tipCustom then
                v789 = tonumber(u786.Text) or 0;
            else
                v789 = tonumber(p788);
            end;

            u751.tipAmount = v789;
            u1.RefreshTip();

            if u751.tipCustom then
                u786:CaptureFocus();
            end;
        end
    });
    v790.LayoutOrder = 4;
    v790.Parent = v781;
    u751.setAmt = v791;
    u786:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 2859
        -- upvalues: u786 (copy), u751 (copy)
        local string_gsub_ret = string.gsub(u786.Text, "%D", "");
        local string_sub_ret = string.sub(string_gsub_ret, 1, 15);

        if string_sub_ret == u786.Text then
            if u751.tipCustom then
                u751.tipAmount = tonumber(string_sub_ret) or 0;

                if u751.tipState then
                    u751.tipState();
                end;
            end;

            return;
        end;

        u786.Text = string_sub_ret;
    end);
    local v792 = new("Frame", {
        Name = "PurseRow",
        BackgroundTransparency = 1,
        LayoutOrder = 6,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 42),
        Parent = v781
    });
    local v793 = new("UISizeConstraint", {
        Name = "TouchMin",
        MinSize = Vector2.new(0, Kit.MinTouch)
    });
    v793:SetAttribute("TouchAxis", "Y");
    v793.Parent = v792;
    local v794 = new("Frame", {
        Name = "Purse",
        BorderSizePixel = 0,
        ZIndex = 8,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromOffset(0, 42),
        AutomaticSize = Enum.AutomaticSize.X,
        Paint = {
            BackgroundColor3 = "PanelHi"
        },
        Parent = v792
    }, {
        Kit.corner(Theme.Radius.Pill),
        Kit.stroke("Stroke", 1.5, 0.2),
        Kit.pad(0, 7, 0, 13),
        Kit.list(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
    });
    Kit.icon("bag", v794, 22, 9, "AccentBright").LayoutOrder = 1;
    u751.tipCash = Kit.text({
        Name = "Cash",
        Text = "0",
        Font = "BodyBold",
        Size = 19,
        Color = "AccentBright",
        Order = 2,
        Z = 9,
        Wrap = false,
        Dim = UDim2.fromOffset(0, 42),
        Auto = Enum.AutomaticSize.X,
        Parent = v794
    });
    Kit.cashPlus({
        Order = 3,
        Z = 9,
        Parent = v794,

        OnClick = function() -- Line: 2886, Name: OnClick
            -- upvalues: u749 (copy)
            u749.Open("Shop", {
                Tab = "Passes",
                Focus = "Cash",
                From = "Plus"
            });
        end
    });
    State.ProfileChanged:Connect(function() -- Line: 2889
        -- upvalues: u775 (copy), u1 (ref)
        if u775.IsOpen() then
            u1.RefreshTip();
        end;
    end);
    u751.tipInfo = Kit.text({
        Text = "",
        Size = 14,
        Color = "TextDim",
        Order = 7,
        Z = 8,
        Rich = true,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = v781
    });
    u751.tipSend = Kit.button({
        Text = "Send tip",
        Style = "Gold",
        Order = 8,
        Z = 9,
        Sound = false,
        Size = UDim2.new(1, 0, 0, 56),
        Parent = v781
    });

    local function musicians() -- Line: 2898
        -- upvalues: Kit (copy), State (copy), Chairs (ref)
        local v795 = Kit.LocalUserId();
        local v796 = State.Current and State.Current.Band.Roster or {};
        local v797 = {};

        for _, v in Chairs.List do
            local v798 = v796[v.Id];

            if v798 and (v798.UserId and v798.UserId ~= v795) then
                table.insert(v797, {
                    UserId = v798.UserId,
                    Name = v798.Name,
                    Chair = v.Short
                });
            end;
        end;

        return v797;
    end;

    function u751.tipState() -- Line: 2911
        -- upvalues: u751 (copy), u785 (copy), State (copy), Players (ref), u5 (ref), Kit (copy), math_max_ret (copy)
        u751.setAmt(u751.tipCustom and "Custom" or tostring(u751.tipAmount));
        u785.Visible = u751.tipCustom;
        local v799 = tonumber(State.Profile and State.Profile.JazzCash) or 0;
        local math_floor_ret2 = math.floor(v799);
        local tipAmount = u751.tipAmount;
        local v800 = (tonumber(Players.LocalPlayer.AccountAge) or 0) < u5;

        if v800 then
            u751.tipInfo.Text = string.format("Tipping unlocks once your Roblox account is %d days old. Until then, throw a rose during a solo!", u5);
        elseif u751.tipCustom then
            u751.tipInfo.Text = "Any amount, up to everything you have. Tips come out of your Jazz Cash and can\'t be taken back.";
        else
            u751.tipInfo.Text = "Tips come out of your Jazz Cash and can\'t be taken back.";
        end;

        u751.tipCash.Text = Kit.Format.Number(math_floor_ret2);
        local v801 = not v800;

        if v801 then
            if u751.tipTo == nil or math_max_ret > tipAmount then
                v801 = false;
            else
                v801 = tipAmount <= math_floor_ret2;
            end;
        end;

        Kit.setEnabled(u751.tipSend, v801);
        Kit.setButtonText(u751.tipSend, v800 and "Tipping unlocks soon" or (tipAmount < math_max_ret and "Type an amount" or (math_floor_ret2 < tipAmount and "Not enough Jazz Cash" or (u751.tipTo == nil and "Choose a musician" or "Send ♪ " .. Kit.Format.Number(tipAmount)))));
    end;

    function u1.RefreshTip() -- Line: 2934
        -- upvalues: u751 (copy), musicians (copy), Kit (copy), u1 (ref)
        for _, child in u751.tipPlayers:GetChildren() do
            if child:IsA("GuiButton") or child:IsA("TextLabel") then
                child:Destroy();
            end;
        end;

        local v802 = musicians();
        local v803 = false;

        for i, v in v802 do
            v803 = v.UserId == u751.tipTo and true or v803;
            Kit.button({
                TextSize = 14,
                Z = 9,
                Text = v.Name .. " · " .. v.Chair,
                Style = v.UserId == u751.tipTo and "Gold" or "Ghost",
                Order = i,
                Parent = u751.tipPlayers,

                OnClick = function() -- Line: 2946, Name: OnClick
                    -- upvalues: u751 (ref), v (copy), u1 (ref)
                    u751.tipTo = v.UserId;
                    u1.RefreshTip();
                end
            });
        end;

        if not v803 then
            u751.tipTo = nil;
        end;

        if #v802 == 0 then
            Kit.text({
                Text = "No players on stage right now. Only human musicians can receive tips.",
                Size = 15,
                Color = "TextDim",
                Z = 9,
                Dim = UDim2.fromOffset(420, 52),
                Parent = u751.tipPlayers
            });
        end;

        u751.tipState();
    end;

    u751.tipSend.Activated:Connect(function() -- Line: 2959
        -- upvalues: u751 (copy), musicians (copy), Kit (copy), u750 (copy), u749 (copy), u1 (ref), u775 (copy), Audience (copy)
        if u751.tipSend:GetAttribute("Disabled") or not u751.tipTo then
            return;
        end;

        local tipTo = u751.tipTo;
        local tipAmount = u751.tipAmount;
        local u804 = "them";

        for _, v in musicians() do
            if v.UserId == tipTo then
                u804 = v.Name;
            end;
        end;

        local function send() -- Line: 2970
            -- upvalues: Kit (ref), u751 (ref), u750 (ref), tipTo (copy), tipAmount (copy), u749 (ref), u804 (ref), u1 (ref), u775 (ref)
            Kit.setEnabled(u751.tipSend, false);
            local v805 = u750.Actions.Call("Tip", {
                userId = tipTo,
                amount = tipAmount
            });

            if v805.ok then
                Kit.sound("Coin");
                u749.Toast(string.format("You tipped %s ♪ %s. Nice!", u804, Kit.Format.Number(tipAmount)), "Reward");
                u1.Float("♪");
                u775.Close();
            else
                u749.Toast(v805.err or "The tip did not go through.", "Error");
            end;

            task.delay(0.6, u1.RefreshTip);
        end;

        if Audience.TipLargeConfirm <= tipAmount then
            u751.tipAsk = true;
            u749.Confirm({
                Title = "Send a big tip?",
                Text = string.format("Send <b>♪ %s</b> of your Jazz Cash to <b>%s</b>? This can\'t be undone.", Kit.Format.Number(tipAmount), u804),
                Ok = "Send ♪ " .. Kit.Format.Number(tipAmount)
            }, function(p806) -- Line: 2985
                -- upvalues: u751 (ref), send (copy)
                u751.tipAsk = false;

                if p806 then
                    send();
                end;
            end);
        else
            send();
        end;
    end);
    local u807 = nil;
    local u808 = false;

    local function refreshSoon() -- Line: 2999
        -- upvalues: u808 (ref), u807 (ref)
        if u808 then
            return;
        end;

        u808 = true;
        task.delay(0.1, function() -- Line: 3004
            -- upvalues: u808 (ref), u807 (ref)
            u808 = false;
            u807();
        end);
    end;

    local function touchZone() -- Line: 3015
        -- upvalues: Kit (copy), u749 (copy)
        return Kit.touchZone(u749.Layers.Overlay);
    end;

    Kit.TouchZoneChanged:Connect(refreshSoon);
    Kit.touchZone(u749.Layers.Overlay);

    local function seated() -- Line: 3022
        -- upvalues: Players (ref)
        local v809 = Players.LocalPlayer and Players.LocalPlayer.Character;

        if v809 then
            v809 = v809:FindFirstChildOfClass("Humanoid");
        end;

        local v810;

        if v809 == nil then
            v810 = false;
        else
            v810 = v809.SeatPart ~= nil;
        end;

        return v810;
    end;

    u807 = function() -- Line: 3029, Name: refresh
        -- upvalues: State (copy), Players (ref), u749 (copy), Kit (copy), u767 (copy), new (copy), Theme (copy), u751 (copy), musicians (copy)
        local v811 = State.MyState();
        local v812 = Players.LocalPlayer and Players.LocalPlayer.Character;

        if v812 then
            v812 = v812:FindFirstChildOfClass("Humanoid");
        end;

        local v813;

        if v812 == nil then
            v813 = false;
        else
            v813 = v812.SeatPart ~= nil;
        end;

        if v813 then
            if v811 == "Active" or (v811 == "Returning" or v811 == "Practice") then
                v813 = false;
            else
                v813 = not u749.Playing;

                if v813 then
                    if #u749.Stack == 0 then
                        v813 = not Kit.BottomPanelUp;
                    else
                        v813 = false;
                    end;
                end;
            end;
        end;

        if v813 and not u767.Visible then
            u767.Visible = true;
            local v814 = u767:FindFirstChildOfClass("UIScale") or new("UIScale", {
                Parent = u767
            });
            v814.Scale = 0.85;
            Kit.tween(v814, Theme.Motion.Open, {
                Scale = 1
            }, Theme.Motion.EaseBack);
        elseif not v813 then
            u767.Visible = false;
        end;

        u751.tipBtn.Visible = #musicians() > 0;
        u767.AutomaticSize = Enum.AutomaticSize.X;
        u767.Size = UDim2.fromOffset(0, Kit.Compact and 58 or 64);
        local v815 = Kit.Compact and 42 or 48;
        u751.watchBtn.Size = UDim2.fromOffset(Kit.Compact and 100 or 120, v815);
        u751.tipBtn.Size = UDim2.fromOffset(Kit.Compact and 96 or 110, v815);
        local v816 = Kit.touchZone(u749.Layers.Overlay);
        local v817 = 12;
        local v818 = Kit.Base.X - 12;

        if v816 then
            v817 = math.max(v817, v816.Left);
            v818 = math.min(v818, v816.Right);
        end;

        local math_max_ret2 = math.max(12, Kit.DockSpace or 0);

        if Kit.Narrow and v816 then
            math_max_ret2 = math.max(math_max_ret2, v816.Top);
        end;

        u751.barX = (v817 + v818) / 2;
        u751.barBottom = math_max_ret2;
        u767.Position = UDim2.new(0, u751.barX, 1, -u751.barBottom);
    end;

    local u819 = nil;

    local function watchSeat(p820) -- Line: 3067
        -- upvalues: u819 (ref), refreshSoon (copy), u808 (ref), u807 (ref)
        if u819 then
            u819:Disconnect();
            u819 = nil;
        end;

        if p820 then
            p820 = p820:FindFirstChildOfClass("Humanoid") or p820:WaitForChild("Humanoid", 10);
        end;

        if p820 then
            u819 = p820:GetPropertyChangedSignal("SeatPart"):Connect(refreshSoon);
        end;

        if u808 then
            return;
        end;

        u808 = true;
        task.delay(0.1, function() -- Line: 3004
            -- upvalues: u808 (ref), u807 (ref)
            u808 = false;
            u807();
        end);
    end;

    if Players.LocalPlayer then
        Players.LocalPlayer.CharacterAdded:Connect(watchSeat);

        if Players.LocalPlayer.Character then
            task.spawn(watchSeat, Players.LocalPlayer.Character);
        end;
    end;

    Kit.DockChanged:Connect(refreshSoon);
    State.Changed:Connect(u807);
    State.PhaseChanged:Connect(u807);
    State.PassesChanged:Connect(u807);
    Kit.Resized:Connect(u807);

    if Kit.BottomPanelChanged then
        Kit.BottomPanelChanged:Connect(u807);
    end;

    table.insert(u749.StackListeners, u807);

    function u1.OnGameplay() -- Line: 3093
        -- upvalues: u807 (ref)
        u807();
    end;

    function u1.OnRelay(p821) -- Line: 3098
        -- upvalues: u1 (ref), u749 (copy), Progression (ref), u2 (ref), u4 (ref)
        if type(p821) ~= "table" then
            return;
        end;

        local v822 = u1.EffectsLevel();

        if v822 == "Off" or v822 == "Reduced" and u749.Playing then
            return;
        end;

        local v823 = v822 == "Reduced";
        local v824 = 0;

        for _, v in p821 do
            local v825 = v[1];
            local v826 = tonumber(v[3]) or 1;
            local math_clamp_ret = math.clamp(v826, 1, 6);
            local v827 = Progression.ReactionById[v825];
            local v828;

            if v825 == "Tip" then
                v828 = "♪";
            else
                if v827 then
                    v827 = v827.Icon;
                end;

                v828 = u2[v827] or v827;
            end;

            if v828 and not (v823 and u4[v825]) then
                for i = 1, math.min(math_clamp_ret, v823 and 1 or 3) do
                    if (v823 and 4 or 12) <= v824 then
                        return;
                    end;

                    v824 = v824 + 1;
                    task.delay(v824 * 0.07, u1.Float, v828, u749.Playing);
                    local _ = i;
                end;
            end;
        end;
    end;

    if not u750.Mock then
        task.spawn(function() -- Line: 3124
            -- upvalues: Shared (ref), u751 (copy), u1 (ref)
            local Net = require(Shared.Net);
            u751.reactRemote = Net.Unreliable("React");
            Net.Unreliable("ReactRelay").OnClientEvent:Connect(u1.OnRelay);
        end);
    end;

    u1.Bar = u767;
    startSoloMoments(u749, u750);
    u807();
end;

return u1;