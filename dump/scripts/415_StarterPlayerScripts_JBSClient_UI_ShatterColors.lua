-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Progression = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("Progression"));
local ShopArt = require(script.Parent:WaitForChild("ShopArt"));
local u1 = {};
local Color3_fromRGB = Color3.fromRGB;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_new_ret2 = Color3.new(0, 0, 0);
local u2 = Color3_fromRGB(255, 244, 214);
local u3 = Color3_fromRGB(240, 200, 110);
local ShatterColors = Progression.ShatterColors;
u1.List = ShatterColors;

function u1.Tone(p4) -- Line: 33
    -- upvalues: ShatterColors (copy)
    return "Shattered" .. (p4 == ShatterColors[1] and "" or p4);
end;

function u1.Of(p5) -- Line: 36
    -- upvalues: ShopArt (copy), u1 (copy)
    return ShopArt.Palette[u1.Tone(p5)] or ShopArt.Palette.Shattered;
end;

function u1.NameOf(p6) -- Line: 40
    if p6.Color and not p6.Of then
        return p6.Name .. " " .. p6.Color;
    end;

    return p6.Name;
end;

function u1.Small(p7) -- Line: 44
    return math.min(p7.Base.X, p7.Base.Y) < 600;
end;

function u1.Fit(p8, p9, p10, p11) -- Line: 53
    return p11 and "Gem" or (p9 >= 50 and (p10 + 8 <= p8 and "Tall" or "Gem") or (34 + p10 + 31 <= p8 and "Flat" or "Gem"));
end;

local u12 = {};

function u1.Words(u13, u14, u15) -- Line: 65
    -- upvalues: GuiService (copy), u12 (copy), ShatterColors (copy)
    local table_concat_ret = table.concat({ u14, u13.Scale or 1, (tostring(GuiService.PreferredTextSize)) }, "|");

    if u12[table_concat_ret] then
        return u12[table_concat_ret];
    end;

    local v16 = {
        Most = 0
    };

    for _, v in ShatterColors do
        v16[v] = math.ceil(#v * u14 * 0.62);
        v16.Most = math.max(v16.Most, v16[v]);
    end;

    local u17 = true;
    task.spawn(function() -- Line: 76
        -- upvalues: ShatterColors (ref), u13 (copy), u14 (copy), u12 (ref), table_concat_ret (copy), u17 (ref), u15 (copy)
        local v18 = {
            Most = 0
        };

        for _, v in ShatterColors do
            local X = u13.measure(v, "BodyBold", u14).X;
            v18[v] = math.ceil(X) + 1;
            v18.Most = math.max(v18.Most, v18[v]);
        end;

        u12[table_concat_ret] = v18;

        if not u17 and u15 then
            u15();
        end;
    end);
    u17 = false;

    return u12[table_concat_ret] or v16;
end;

function u1.Gem(p19, p20, p21, p22, p23) -- Line: 93
    -- upvalues: u1 (copy), Color3_new_ret (copy), Color3_new_ret2 (copy), u2 (copy)
    local new = p19.new;
    local v24 = u1.Of(p21);
    local ColorSequence_new_ret = ColorSequence.new({
        ColorSequenceKeypoint.new(0, v24.Bright:Lerp(Color3_new_ret, 0.35)),
        ColorSequenceKeypoint.new(0.49, v24.Bright),
        ColorSequenceKeypoint.new(0.5, v24.Top),
        ColorSequenceKeypoint.new(1, v24.Top:Lerp(Color3_new_ret2, 0.35))
    });
    local u25 = new("Frame", {
        Name = "Gem",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(p22, p22),
        ZIndex = p23,
        Parent = p20
    });

    local function piece(p26, p27, p28, p29, p30, p31) -- Line: 102
        -- upvalues: new (copy), Color3_new_ret (ref), u2 (ref), u25 (copy), ColorSequence_new_ret (copy)
        local v32 = {
            Name = "Cut",
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(p26, p27),
            Rotation = p28
        };
        local v33;

        if p30 then
            v33 = Color3_new_ret;
        else
            v33 = u2;
        end;

        v32.BackgroundColor3 = v33;
        v32.ZIndex = p31;
        v32.Parent = u25;
        local v34 = new("Frame", v32);

        if p30 then
            new("UIGradient", {
                Rotation = 90 - p28,
                Color = ColorSequence_new_ret,
                Parent = v34
            });
        end;

        if p29 then
            new("UICorner", {
                CornerRadius = p29,
                Parent = v34
            });
            new("UIStroke", {
                Thickness = 1.5,
                Transparency = 0.1,
                Color = u2,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = v34
            });
        end;

        return v34;
    end;

    if p21 == "Sapphire" then
        piece(0.86 * p22, 0.86 * p22, 0, UDim.new(1, 0), true, p23);

        return u25;
    end;

    if p21 == "Emerald" then
        local UDim_new = UDim.new;
        local math_floor_ret = math.floor(p22 * 0.14);
        piece(0.7 * p22, 0.88 * p22, 0, UDim_new(0, (math.max(2, math_floor_ret))), true, p23);

        return u25;
    end;

    if p21 == "Amethyst" then
        local v35 = 0.8 * p22;

        for _, v in { 0, 60, 120 } do
            new("Frame", {
                Name = "Cut",
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(v35 + 3, (v35 + 3) / 1.7320508075688772),
                Rotation = v,
                BackgroundColor3 = u2,
                ZIndex = p23,
                Parent = u25
            });
        end;

        for _, v in { 0, 60, 120 } do
            piece(v35, v35 / 1.7320508075688772, v, nil, true, p23 + 1);
        end;

        return u25;
    end;

    local v36 = p22 / 1.4142135623730951;
    local UDim_new = UDim.new;
    local math_floor_ret = math.floor(p22 * 0.17);
    piece(v36, v36, 45, UDim_new(0, (math.max(2, math_floor_ret))), true, p23);

    return u25;
end;

function u1.Swatches(u37, p38, u39, u40) -- Line: 138
    -- upvalues: ShatterColors (copy), u2 (copy), u3 (copy), Color3_fromRGB (copy), u1 (copy), Color3_new_ret2 (copy)
    local new = u37.new;
    local u41 = {
        Color = nil,
        Mode = nil,
        OnFit = nil,
        Cells = {},
        Frame = new("Frame", {
            Name = "Colors",
            BackgroundTransparency = 1,
            ZIndex = u39,
            Parent = p38
        })
    };

    for i, v in ShatterColors do
        local v42 = new("TextButton", {
            Text = "",
            AutoButtonColor = false,
            BorderSizePixel = 0,
            Selectable = true,
            Name = "Color_" .. v,
            SelectionImageObject = u37.SelectionRing,
            ZIndex = u39,
            Parent = u41.Frame
        }, { u37.corner(UDim.new(0, 8)) });
        local v43 = new("UIStroke", {
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = v42
        });
        local v44 = new("Frame", {
            Name = "GemAt",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            ZIndex = u39 + 1,
            Parent = v42
        });
        local v45 = u37.text({
            Name = "Word",
            Font = "BodyBold",
            Size = 15,
            Wrap = false,
            Text = v,
            Dim = UDim2.fromOffset(60, 20),
            Color = u2,
            Parent = v42,
            Z = u39 + 1
        });
        local v46 = new("Frame", {
            Name = "Tick",
            BorderSizePixel = 0,
            Visible = false,
            Size = UDim2.fromOffset(17, 17),
            BackgroundColor3 = u3,
            ZIndex = u39 + 3,
            Parent = v42
        }, { u37.corner(UDim.new(1, 0)) });
        u37.text({
            Name = "Mark",
            Text = "✓",
            Font = "BodyBold",
            Size = 13,
            Wrap = false,
            Dim = UDim2.fromScale(1, 1),
            X = Enum.TextXAlignment.Center,
            Color = Color3_fromRGB(30, 22, 8),
            Parent = v46,
            Z = u39 + 4
        });
        v42.Activated:Connect(function() -- Line: 149
            -- upvalues: u37 (copy), u40 (copy), v (copy)
            u37.sound("Click");
            u40(v);
        end);
        u41.Cells[i] = {
            Color = v,
            Button = v42,
            Edge = v43,
            At = v44,
            Word = v45,
            Tick = v46
        };
    end;

    function u41.Set(p47) -- Line: 155
        -- upvalues: u41 (copy), u1 (ref), Color3_new_ret2 (ref), Color3_fromRGB (ref), u3 (ref), u2 (ref)
        u41.Color = p47;

        for _, v in u41.Cells do
            local v48 = v.Color == p47;
            local Button = v.Button;
            local v49;

            if v48 then
                v49 = u1.Of(v.Color).Top:Lerp(Color3_new_ret2, 0.45);
            else
                v49 = Color3_fromRGB(24, 24, 28);
            end;

            Button.BackgroundColor3 = v49;
            local Edge = v.Edge;
            local Edge2 = v.Edge;
            local Edge3 = v.Edge;
            local v50;

            if v48 then
                v50 = u3;
            else
                v50 = Color3_fromRGB(120, 112, 96);
            end;

            Edge.Color = v50;
            Edge2.Thickness = v48 and 2.5 or 1;
            Edge3.Transparency = v48 and 0 or 0.45;
            local Word = v.Word;
            local v51;

            if v48 then
                v51 = u2;
            else
                v51 = Color3_fromRGB(206, 200, 186);
            end;

            Word.TextColor3 = v51;
            v.Tick.Visible = v48;
        end;
    end;

    function u41.Layout(u52, p53, p54) -- Line: 165
        -- upvalues: ShatterColors (ref), u37 (copy), u1 (ref), u41 (copy), u39 (copy)
        local v55 = #ShatterColors;
        local v56 = u37.MinTouch or 0;
        local u57 = v55;

        local function cellW() -- Line: 168
            -- upvalues: u52 (copy), u57 (ref)
            return math.floor((u52 - (u57 - 1) * 6) / u57);
        end;

        u57 = math.floor((u52 - (u57 - 1) * 6) / u57) < v56 and 2 or u57;
        local math_floor_ret = math.floor((u52 - (u57 - 1) * 6) / u57);
        local math_ceil_ret = math.ceil(v55 / u57);
        local v58 = u1.Words(u37, u41.Cells[1].Word.TextSize, function() -- Line: 175
            -- upvalues: u41 (ref)
            if u41.Frame.Parent and u41.OnFit then
                u41.OnFit();
            end;
        end);
        local v59 = u1.Small(u37);
        local v60;

        if p54 then
            local math_floor_ret2 = math.floor((p54 - (math_ceil_ret - 1) * 6) / math_ceil_ret);
            v60 = math.max(24, math_floor_ret2);
        else
            v60 = (1 / 0);
        end;

        local v61 = u1.Fit(math_floor_ret, p53, v58.Most, v59);

        if v61 == "Gem" and (p53 < 62 and (v60 >= 62 and u1.Fit(math_floor_ret, 62, v58.Most, v59) == "Tall")) then
            v61 = "Tall";
            p53 = 62;
        end;

        local v62;

        if v61 == "Gem" then
            v62 = math.max(v56, 44);
        else
            v62 = math.max(p53, v56);
        end;

        local math_min_ret = math.min(v62, v60);
        local v63;

        if v61 == "Gem" then
            local math_min_ret2 = math.min(26, math_min_ret * 0.6);
            v63 = math.floor(math_min_ret2);
        else
            v63 = v61 == "Tall" and 21 or 18;
        end;

        local math_max_ret = math.max(17, (u37.MinText or 0) + 3);
        u41.Mode = v61;

        for i, v in u41.Cells do
            v.Button.Position = UDim2.fromOffset((i - 1) % u57 * (math_floor_ret + 6), (i - 1) // u57 * (math_min_ret + 6));
            v.Button.Size = UDim2.fromOffset(math_floor_ret, math_min_ret);

            if v.Size ~= v63 then
                v.Size = v63;
                v.At:ClearAllChildren();
                u1.Gem(u37, v.At, v.Color, v63, u39 + 1);
            end;

            v.At.Size = UDim2.fromOffset(v63, v63);
            v.Word.Visible = v61 ~= "Gem";
            v.Tick.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
            local Tick = v.Tick;
            local Tick2 = v.Tick;
            local Vector2_new_ret = Vector2.new(1, 0);
            local UDim2_new_ret = UDim2.new(1, -2, 0, 2);
            Tick.AnchorPoint = Vector2_new_ret;
            Tick2.Position = UDim2_new_ret;

            if v61 == "Gem" then
                v.At.Position = UDim2.fromScale(0.5, 0.5);
            elseif v61 == "Tall" then
                v.At.Position = UDim2.new(0.5, 0, 0, (math.floor(math_min_ret * 0.33)));
                v.Word.TextXAlignment = Enum.TextXAlignment.Center;
                local Word = v.Word;
                local Word2 = v.Word;
                local UDim2_new_ret2 = UDim2.new(0, 2, 1, -25);
                local UDim2_new_ret3 = UDim2.new(1, -4, 0, 20);
                Word.Position = UDim2_new_ret2;
                Word2.Size = UDim2_new_ret3;
            else
                local v64 = 26 + v58[v.Color];
                local v65;

                if (math_floor_ret - 26 - v58.Most) / 2 < 31 then
                    v65 = math.max(0, (math_floor_ret - 8 - 31 - v64) / 2) + 8;
                else
                    v65 = (math_floor_ret - v64) / 2;
                end;

                v.At.Position = UDim2.new(0, math.floor(v65) + 9, 0.5, 0);
                v.Word.TextXAlignment = Enum.TextXAlignment.Left;
                local Word = v.Word;
                local Word2 = v.Word;
                local UDim2_fromOffset_ret = UDim2.fromOffset(math.floor(v65) + 26, 0);
                local UDim2_new_ret2 = UDim2.new(0, v58[v.Color] + 1, 1, 0);
                Word.Position = UDim2_fromOffset_ret;
                Word2.Size = UDim2_new_ret2;
                local Tick3 = v.Tick;
                local Tick4 = v.Tick;
                local Vector2_new_ret2 = Vector2.new(1, 0.5);
                local UDim2_new_ret3 = UDim2.new(1, -6, 0.5, 0);
                Tick3.AnchorPoint = Vector2_new_ret2;
                Tick4.Position = UDim2_new_ret3;
            end;
        end;

        local v66 = math_ceil_ret * math_min_ret + (math_ceil_ret - 1) * 6;
        u41.Frame.Size = UDim2.fromOffset(u52, v66);

        return v66;
    end;

    u41.Set(ShatterColors[1]);

    return u41;
end;

return u1;