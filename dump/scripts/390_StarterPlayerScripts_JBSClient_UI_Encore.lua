-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local MarketplaceService = game:GetService("MarketplaceService");
local Players = game:GetService("Players");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local Encores = require(Shared.Encores);
local Products = require(Shared.Products);
local Timing = require(Shared.Timing);
local FireWord = require(script.Parent:WaitForChild("FireWord"));
local DiffLock = require(script.Parent:WaitForChild("DiffLock"));
local SongPreview = require(script.Parent:WaitForChild("SongPreview"));
local u1 = {};
local FeaturedEncore = Products.ByKey.FeaturedEncore;

function u1.Soon() -- Line: 30
    -- upvalues: FeaturedEncore (copy), Encores (copy)
    return (FeaturedEncore.Soon == true or FeaturedEncore.Id == 0) and true or #Encores.Offer() == 0;
end;

function u1.Card(u2, p3) -- Line: 35
    -- upvalues: u1 (copy)
    local Kit = u2.Kit;
    p3.EncoreSoon = u1.Soon();
    p3.Buy2 = Kit.button({
        Name = "BuyGift",
        Text = "Buy as Gift",
        Style = "Gold",
        TextSize = 19,
        Z = 11,
        Anchor = Vector2.new(0, 1),
        Size = UDim2.fromOffset(120, 54),
        Parent = p3.Face,

        OnClick = function() -- Line: 38, Name: OnClick
            -- upvalues: u2 (copy)
            u2.Open("Encore", {
                Kind = "Gift"
            });
        end
    });

    for _, v in { p3.Buy, p3.Buy2 } do
        local Label = v.Label;
        local Label2 = v.Label;
        local UDim2_new_ret = UDim2.new(1, -8, 1, 0);
        local UDim2_fromOffset_ret = UDim2.fromOffset(4, 0);
        Label.Size = UDim2_new_ret;
        Label2.Position = UDim2_fromOffset_ret;
        Kit.scaleDown(v.Label, 13);
    end;

    p3.Price = Kit.new("Frame", {
        Name = "Price",
        BorderSizePixel = 0,
        BackgroundTransparency = 0.25,
        ZIndex = 12,
        AnchorPoint = Vector2.new(0, 1),
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 34),
        BackgroundColor3 = Color3.fromRGB(16, 10, 6),
        Parent = p3.Face
    }, { Kit.corner(Kit.Theme.Radius.Pill), Kit.stroke("AccentBright", 1.5, 0.35), Kit.pad(0, 14, 0, 14) });
    p3.PriceText = Kit.text({
        Name = "Number",
        Text = "",
        Font = "Display",
        Size = 22,
        Color = "AccentBright",
        Z = 13,
        Wrap = false,
        Dim = UDim2.new(0, 0, 1, 0),
        Auto = Enum.AutomaticSize.X,
        Parent = p3.Price
    });
end;

function u1.PlaceCard(p4, p5, p6, p7, p8, p9) -- Line: 54
    local v10 = p6 == "Row";
    p5.Price.Size = UDim2.fromOffset(0, v10 and 28 or 34);
    p5.Price.Position = UDim2.fromOffset(p7 + 6, p8 + p9 - 6);
    p4.minText(p5.PriceText, v10 and 17 or 22);

    if p5.EncoreSoon then
        return;
    end;

    local Position = p5.Buy.Position;
    local Size = p5.Buy.Size;
    p5.Buy.Size = UDim2.new(Size.X.Scale / 2, (Size.X.Offset - 8) / 2, Size.Y.Scale, Size.Y.Offset);
    p5.Buy2.Size = p5.Buy.Size;
    p5.Buy2.Position = UDim2.new(Position.X.Scale + p5.Buy.Size.X.Scale, Position.X.Offset + p5.Buy.Size.X.Offset + 8, Position.Y.Scale, Position.Y.Offset);

    for _, v in { p5.Buy, p5.Buy2 } do
        p4.minText(v.Label, p6 == "Wide" and 20 or (v10 and 15 or 18));
    end;
end;

local function heldOf(p11) -- Line: 74
    if type(p11) ~= "table" then
        return 0;
    end;

    local v12 = tonumber(p11.Held) or 0;
    local math_floor_ret = math.floor(v12);

    return math.max(0, math_floor_ret);
end;

function u1.FreeOf(p13, p14) -- Line: 79
    local v15 = tonumber(p13) or 0;
    local v16;

    if type(p14) == "table" then
        local v17 = tonumber(p14.Held) or 0;
        local math_floor_ret = math.floor(v17);
        v16 = math.max(0, math_floor_ret);
    else
        v16 = 0;
    end;

    local v18 = type(p14) == "table" and p14.Busy and 1 or 0;

    return math.max(0, v15 - v16 - v18);
end;

local function shortName(p19, p20) -- Line: 85
    if #p19 <= p20 then
        return p19;
    end;

    while p20 > 0 do
        local string_byte_ret = string.byte(p19, p20 + 1);

        if string_byte_ret == nil or (string_byte_ret < 128 or string_byte_ret >= 192) then
            break;
        end;

        p20 = p20 - 1;
    end;

    return string.sub(p19, 1, p20);
end;

u1.ShortName = shortName;

function u1.GiftsText(p21, p22) -- Line: 102
    -- upvalues: shortName (copy)
    local v23;

    if type(p21) == "table" then
        local v24 = tonumber(p21.Held) or 0;
        local math_floor_ret = math.floor(v24);
        v23 = math.max(0, math_floor_ret);
    else
        v23 = 0;
    end;

    if v23 == 0 then
        return nil;
    end;

    if v23 > 1 then
        return "Gifts waiting: " .. v23;
    end;

    local v25;

    if type(p21.Gifts) == "table" then
        v25 = p21.Gifts[1];
    else
        v25 = false;
    end;

    local v26;

    if type(v25) == "table" and (type(v25.ToName) == "string" and v25.ToName ~= "") then
        v26 = v25.ToName or nil;
    else
        v26 = nil;
    end;

    return not v26 and "Gift waiting" or "Gift for " .. shortName(v26, p22 or 20);
end;

function u1.StatusLine(p27, p28, p29) -- Line: 116
    -- upvalues: u1 (copy)
    local v30 = tonumber(p27) or 0;
    local v31;

    if type(p28) == "table" then
        local v32 = tonumber(p28.Held) or 0;
        local math_floor_ret = math.floor(v32);
        v31 = math.max(0, math_floor_ret);
    else
        v31 = 0;
    end;

    local v33 = p29(math.max(0, v30 - v31), p28);
    local v34 = u1.GiftsText(p28);

    if v34 then
        if v33 ~= "" then
            return v33 .. " · " .. v34;
        end;
    else
        v34 = v33;
    end;

    return v34;
end;

function u1.RefreshCard(p35, p36, p37, p38, p39) -- Line: 125
    local EncoreSoon = p36.EncoreSoon;
    local v40 = tonumber(p37) or 0;
    local v41;

    if type(p38) == "table" then
        local v42 = tonumber(p38.Held) or 0;
        local math_floor_ret = math.floor(v42);
        v41 = math.max(0, math_floor_ret);
    else
        v41 = 0;
    end;

    local v43 = type(p38) == "table" and p38.Busy and 1 or 0;
    local v44 = math.max(0, v40 - v41 - v43) > 0;
    p36.Buy2.Visible = not EncoreSoon;
    p36.Price.Visible = not EncoreSoon and not v44;
    p36.PriceText.Text = p39;

    if EncoreSoon then
        p35.setButtonText(p36.Buy, "Coming soon");
        p35.setStyle(p36.Buy, "Ghost");
        p35.setEnabled(p36.Buy, false);

        return;
    end;

    local v45;

    if p38 == nil then
        v45 = false;
    else
        v45 = p38.Busy == true;
    end;

    p35.setStyle(p36.Buy, "Gold");
    local v46;

    if v45 then
        v46 = p38.State == "Scheduled" and "Playing" or "Queued";
    else
        v46 = v44 and "Use as Self" or "Buy as Self";
    end;

    p35.setButtonText(p36.Buy, v46);
    p35.setEnabled(p36.Buy, not v45);
    p35.setButtonText(p36.Buy2, v44 and "Use as Gift" or "Buy as Gift");
end;

function u1.SongGrid(p47, p48) -- Line: 150
    local v49 = math.ceil(p48) + 86 + 4;
    local math_floor_ret = math.floor((p47 + 8) / (v49 + 8));
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 3);

    return math_clamp_ret, math.floor((p47 - (math_clamp_ret - 1) * 8) / math_clamp_ret);
end;

function u1.Start(u50, u51) -- Line: 156
    -- upvalues: u1 (copy), Players (copy), GuiService (copy), Config (copy), DiffLock (copy), FireWord (copy), Encores (copy), SongPreview (copy), FeaturedEncore (copy), MarketplaceService (copy), Timing (copy)
    local Kit = u50.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u51.State;
    local u52 = {
        Kind = "Self",
        Step = 2,
        Token = 0,
        Cells = {},
        Cards = {},
        Diffs = {},
        Links = {}
    };
    local u54 = u50.Window({
        Name = "Encore",
        Title = "Featured Encore",
        NarrowMaxH = 900,
        Modal = true,
        MaxSize = Vector2.new(900, 620),

        Selection = function() -- Line: 174, Name: Selection
            -- upvalues: u52 (copy)
            return u52.PadTarget();
        end,

        OnOpen = function(p53) -- Line: 177, Name: OnOpen
            -- upvalues: u52 (copy)
            u52.Open(p53);
        end,

        OnClose = function() -- Line: 180, Name: OnClose
            -- upvalues: u52 (copy)
            u52.Closed();
        end
    });
    local Body = u54.Body;
    u1.Window = u54;

    local function heldGifts() -- Line: 194
        -- upvalues: State (copy)
        local FeaturedEncore2 = ((State.Profile or {}).Credits or {}).FeaturedEncore;
        local v55 = {};

        for _, v in (type(FeaturedEncore2) ~= "table" or type(FeaturedEncore2.Gifts) ~= "table") and {} or FeaturedEncore2.Gifts do
            if type(v) == "table" and type(v.Id) == "string" then
                table.insert(v55, v);
            end;
        end;

        return v55;
    end;

    local function esc(p56) -- Line: 204
        return string.gsub(tostring(p56), "[&<>]", {
            ["&"] = "&amp;",
            ["<"] = "&lt;",
            [">"] = "&gt;"
        });
    end;

    local function pressable(p57, u58) -- Line: 209
        -- upvalues: Kit (copy), Theme (copy)
        local function to(p59, p60, p61) -- Line: 210
            -- upvalues: Kit (ref), u58 (copy)
            Kit.tween(u58, p60, {
                Scale = p59
            }, p61);
        end;

        p57.MouseEnter:Connect(function() -- Line: 213
            -- upvalues: Theme (ref), Kit (ref), u58 (copy)
            Kit.tween(u58, Theme.Motion.Hover, {
                Scale = 1.02
            }, nil);
            Kit.sound("Hover");
        end);
        p57.MouseLeave:Connect(function() -- Line: 217
            -- upvalues: Theme (ref), Kit (ref), u58 (copy)
            Kit.tween(u58, Theme.Motion.Hover, {
                Scale = 1
            }, nil);
        end);
        p57.MouseButton1Down:Connect(function() -- Line: 220
            -- upvalues: Theme (ref), Kit (ref), u58 (copy)
            Kit.tween(u58, Theme.Motion.Press, {
                Scale = 0.97
            }, nil);
        end);
        p57.MouseButton1Up:Connect(function() -- Line: 223
            -- upvalues: Theme (ref), Kit (ref), u58 (copy)
            Kit.tween(u58, Theme.Motion.Hover, {
                Scale = 1
            }, Theme.Motion.EaseBack);
        end);
    end;

    local function cellList(p62) -- Line: 228
        -- upvalues: Kit (copy), Body (copy)
        local v63 = Kit.scroll({
            Kind = "List",
            Name = p62,
            Parent = Body
        });
        v63.ZIndex = 7;
        Kit.pad(4, 10, 6, 4).Parent = v63;
        local v64 = Kit.grid(UDim2.fromOffset(220, 64), 8);
        v64.HorizontalAlignment = Enum.HorizontalAlignment.Left;
        v64.Parent = v63;
        Kit.ownCanvasY(v63, v64);

        return v63, v64;
    end;

    local function cell(p65, p66, p67) -- Line: 238
        -- upvalues: new (copy), Kit (copy), Theme (copy), pressable (copy)
        local v68 = new("TextButton", {
            Text = "",
            AutoButtonColor = false,
            BorderSizePixel = 0,
            ZIndex = 8,
            Selectable = true,
            Name = p65,
            LayoutOrder = p67,
            SelectionImageObject = Kit.SelectionRing,
            Paint = {
                BackgroundColor3 = "PanelLift"
            },
            Parent = p66
        }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("StrokeSoft", 1.5, 0.4) });
        pressable(v68, new("UIScale", {
            Scale = 1,
            Parent = v68
        }));

        return v68;
    end;

    local u69 = Kit.scroll({
        Name = "Waiting",
        Kind = "List",
        Parent = Body
    });
    u69.ZIndex = 7;
    Kit.pad(4, 10, 6, 4).Parent = u69;
    local v70 = Kit.list(Enum.FillDirection.Vertical, 8);
    v70.Parent = u69;
    Kit.ownCanvasY(u69, v70);
    u52.NewGift = Kit.button({
        Name = "NewGift",
        Text = "New gift",
        Style = "Gold",
        TextSize = 19,
        Z = 9,
        Parent = Body,

        OnClick = function() -- Line: 256, Name: OnClick
            -- upvalues: u52 (copy)
            u52.Go(1);
        end
    });
    Kit.scaleDown(u52.NewGift.Label, 14);
    u52.Rows = {};
    u52.WaitW = 400;

    local function placeRow(p71) -- Line: 263
        -- upvalues: u52 (copy), Kit (copy)
        local math_max_ret = math.max(200, u52.WaitW);
        local math_max_ret2 = math.max(40, Kit.MinTouch or 0);
        local v72 = math_max_ret < 470;
        local v73;

        if v72 then
            v73 = math_max_ret2 + 58 + 8;
        else
            v73 = math.max(64, math_max_ret2 + 16);
        end;

        p71.Frame.Size = UDim2.fromOffset(math_max_ret, v73);
        local v74;

        if v72 then
            v74 = math_max_ret - 70;
        else
            v74 = math_max_ret - 70 - 100 - 160 - 16;
        end;

        p71.Pic.Position = UDim2.fromOffset(10, v72 and 9 or math.floor((v73 - 40) / 2));
        local Name = p71.Name;
        local Name2 = p71.Name;
        local UDim2_fromOffset_ret = UDim2.fromOffset(60, v72 and 6 or math.floor(v73 / 2) - 22);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(v74, 22);
        Name.Position = UDim2_fromOffset_ret;
        Name2.Size = UDim2_fromOffset_ret2;
        local Line = p71.Line;
        local Line2 = p71.Line;
        local UDim2_fromOffset_ret3 = UDim2.fromOffset(60, v72 and 30 or math.floor(v73 / 2) + 1);
        local UDim2_fromOffset_ret4 = UDim2.fromOffset(v74, 20);
        Line.Position = UDim2_fromOffset_ret3;
        Line2.Size = UDim2_fromOffset_ret4;

        if v72 then
            local math_floor_ret = math.floor((math_max_ret - 20 - 8) / 2);
            local Send = p71.Send;
            local Send2 = p71.Send;
            local UDim2_fromOffset_ret5 = UDim2.fromOffset(10, 58);
            local UDim2_fromOffset_ret6 = UDim2.fromOffset(math_floor_ret, math_max_ret2);
            Send.Position = UDim2_fromOffset_ret5;
            Send2.Size = UDim2_fromOffset_ret6;
            local Keep = p71.Keep;
            local Keep2 = p71.Keep;
            local UDim2_fromOffset_ret7 = UDim2.fromOffset(math_floor_ret + 10 + 8, 58);
            local UDim2_fromOffset_ret8 = UDim2.fromOffset(math_max_ret - 20 - 8 - math_floor_ret, math_max_ret2);
            Keep.Position = UDim2_fromOffset_ret7;
            Keep2.Size = UDim2_fromOffset_ret8;

            return;
        end;

        local math_floor_ret = math.floor((v73 - math_max_ret2) / 2);
        local Keep = p71.Keep;
        local Keep2 = p71.Keep;
        local UDim2_fromOffset_ret5 = UDim2.fromOffset(math_max_ret - 10 - 160, math_floor_ret);
        local UDim2_fromOffset_ret6 = UDim2.fromOffset(160, math_max_ret2);
        Keep.Position = UDim2_fromOffset_ret5;
        Keep2.Size = UDim2_fromOffset_ret6;
        local Send = p71.Send;
        local Send2 = p71.Send;
        local UDim2_fromOffset_ret7 = UDim2.fromOffset(math_max_ret - 10 - 160 - 8 - 100, math_floor_ret);
        local UDim2_fromOffset_ret8 = UDim2.fromOffset(100, math_max_ret2);
        Send.Position = UDim2_fromOffset_ret7;
        Send2.Size = UDim2_fromOffset_ret8;
    end;

    function u52.RefreshHeld() -- Line: 285
        -- upvalues: heldGifts (copy), u52 (copy), new (copy), u69 (copy), Kit (copy), Theme (copy), placeRow (copy), Players (ref), GuiService (ref), u50 (copy), u54 (copy)
        local v75 = heldGifts();
        local v76 = {};

        for i, v in v75 do
            v76[v.Id] = true;
            local u77 = u52.Rows[v.Id];
            local v78, v79;

            if u77 then
                v78 = i;
                v79 = v;
            else
                local v80 = new("Frame", {
                    Name = "Gift",
                    BorderSizePixel = 0,
                    ZIndex = 8,
                    LayoutOrder = i,
                    Paint = {
                        BackgroundColor3 = "PanelLift"
                    },
                    Parent = u69
                }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("StrokeSoft", 1.5, 0.4) });
                u77 = {
                    Frame = v80,
                    Gift = v,
                    Pic = Kit.portrait({
                        Size = 40,
                        Z = 9,
                        UserId = v.To,
                        Parent = v80
                    }),
                    Name = Kit.text({
                        Name = "For",
                        Text = "",
                        Font = "BodyBold",
                        Size = 17,
                        Z = 9,
                        Truncate = true,
                        Wrap = false,
                        Parent = v80
                    })
                };
                Kit.scaleDown(u77.Name, 13);
                u77.Line = Kit.text({
                    Name = "Line",
                    Text = "",
                    Size = 14,
                    Color = "TextDim",
                    Z = 9,
                    Truncate = true,
                    Wrap = false,
                    Parent = v80
                });
                Kit.scaleDown(u77.Line, 12);
                u77.Send = Kit.button({
                    Name = "Send",
                    Text = "Send",
                    Style = "Gold",
                    TextSize = 17,
                    Z = 9,
                    Parent = v80,

                    OnClick = function() -- Line: 302, Name: OnClick
                        -- upvalues: u52 (ref), u77 (ref)
                        u52.SendGift(u77.Gift.Id);
                    end
                });
                u77.Keep = Kit.button({
                    Name = "Keep",
                    Text = "Keep for myself",
                    Style = "Ghost",
                    TextSize = 16,
                    Z = 9,
                    Parent = v80,

                    OnClick = function() -- Line: 305, Name: OnClick
                        -- upvalues: u52 (ref), u77 (ref)
                        u52.KeepGift(u77.Gift.Id);
                    end
                });
                v78 = i;
                v79 = v;

                for _, v2 in { u77.Send, u77.Keep } do
                    Kit.scaleDown(v2.Label, 12);
                end;

                u52.Rows[v79.Id] = u77;
                placeRow(u77);
            end;

            local Frame = u77.Frame;
            u77.Gift = v79;
            Frame.LayoutOrder = v78;
            local v81 = tostring(v79.ToName or "");
            local v82;

            if type(v79.To) == "number" then
                v82 = Players:GetPlayerByUserId(v79.To) ~= nil;
            else
                v82 = false;
            end;

            u77.Name.Text = "For " .. v81 .. (type(v79.Song) ~= "string" and "" or " · " .. v79.Song);
            u77.Line.Text = v82 and v79.Ask and "In this server. Send it when you\'re ready." or (v82 and "In this server: it is sent in a moment." or "It is sent when they join this server.");

            if v82 then
                v82 = u52.Waiting == nil;
            end;

            Kit.setEnabled(u77.Send, v82);
            Kit.setEnabled(u77.Keep, u52.Waiting == nil);
        end;

        local SelectedObject = GuiService.SelectedObject;
        local v83 = false;

        for i, v in table.clone(u52.Rows) do
            if not v76[i] then
                v83 = v83 or (SelectedObject == v.Send and true or SelectedObject == v.Keep);
                v.Frame:Destroy();
                u52.Rows[i] = nil;
            end;
        end;

        if v83 then
            u50.FocusWindow(u54);
        end;

        return #v75;
    end;

    local u84, u85 = cellList("Players");
    local u86 = Kit.text({
        Name = "Nobody",
        Text = "Nobody else is here yet.",
        Size = 17,
        Color = "TextDim",
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 40),
        X = Enum.TextXAlignment.Center,
        Parent = Body
    });

    function u52.RefreshPlayers() -- Line: 342
        -- upvalues: Kit (copy), u52 (copy), cell (copy), u84 (copy), Players (ref), GuiService (ref), u86 (copy), u50 (copy), u54 (copy)
        local v87 = Kit.OtherPlayers();
        table.sort(v87, function(p88, p89) -- Line: 344
            return string.lower(p88.Name) < string.lower(p89.Name);
        end);
        local v90 = {};

        for i, v in v87 do
            v90[v.UserId] = true;
            local v91 = u52.Cells[v.UserId];

            if not v91 then
                v91 = cell("Player", u84, i);
                Kit.portrait({
                    Size = 40,
                    Z = 9,
                    UserId = v.UserId,
                    Pos = UDim2.new(0, 10, 0.5, 0),
                    Anchor = Vector2.new(0, 0.5),
                    Parent = v91
                });
                Kit.scaleDown(Kit.text({
                    Name = "PlayerName",
                    Font = "BodyBold",
                    Size = 17,
                    Z = 9,
                    Truncate = true,
                    Wrap = false,
                    Text = v.Name,
                    Dim = UDim2.new(1, -70, 0, 22),
                    Pos = UDim2.new(0, 60, 0.5, -21),
                    Parent = v91
                }), 13);
                local PlayerByUserId = Players:GetPlayerByUserId(v.UserId);
                local text = Kit.text;
                local v92 = {
                    Name = "User",
                    Size = 13,
                    Color = "TextDim",
                    Z = 9,
                    Truncate = true,
                    Wrap = false
                };
                local v93;

                if PlayerByUserId then
                    v93 = PlayerByUserId.Name;
                else
                    v93 = v.Name;
                end;

                v92.Text = "@" .. v93;
                v92.Dim = UDim2.new(1, -70, 0, 18);
                v92.Pos = UDim2.new(0, 60, 0.5, 2);
                v92.Parent = v91;
                text(v92);
                v91.Activated:Connect(function() -- Line: 357
                    -- upvalues: Kit (ref), u52 (ref), v (copy)
                    Kit.sound("Click");
                    u52.Target = {
                        UserId = v.UserId,
                        Name = v.Name
                    };
                    u52.Go(2);
                end);
                u52.Cells[v.UserId] = v91;
            end;

            v91.LayoutOrder = i;
        end;

        local SelectedObject = GuiService.SelectedObject;
        local v94 = false;

        for i, v in table.clone(u52.Cells) do
            if not v90[i] then
                v94 = v94 or v == SelectedObject;
                v:Destroy();
                u52.Cells[i] = nil;
            end;
        end;

        local v95;

        if u52.Step == 1 then
            v95 = #v87 == 0;
        else
            v95 = false;
        end;

        u86.Visible = v95;

        if v94 then
            u50.FocusWindow(u54);
        end;
    end;

    local u96 = new("Frame", {
        Name = "Choose",
        BackgroundTransparency = 1,
        ZIndex = 7,
        Size = UDim2.fromScale(1, 1),
        Parent = Body
    });
    u52.For = new("Frame", {
        Name = "For",
        BackgroundTransparency = 1,
        ZIndex = 8,
        Parent = u96
    });
    u52.ForPic = Kit.portrait({
        Size = 36,
        Z = 9,
        Parent = u52.For
    });
    u52.ForName = Kit.text({
        Name = "Name",
        Text = "",
        Font = "BodyBold",
        Size = 18,
        Z = 9,
        Truncate = true,
        Wrap = false,
        Parent = u52.For
    });
    Kit.scaleDown(u52.ForName, 13);
    u52.Change = Kit.button({
        Name = "Change",
        Text = "Change",
        Style = "Ghost",
        TextSize = 16,
        Z = 9,
        Parent = u52.For,

        OnClick = function() -- Line: 386, Name: OnClick
            -- upvalues: u52 (copy)
            u52.Go(1);
        end
    });
    u52.DiffLabel = Kit.text({
        Name = "DifficultyLabel",
        Text = "DIFFICULTY",
        Font = "Display",
        Size = 18,
        Color = "Accent",
        Z = 8,
        Wrap = false,
        Parent = u96
    });
    local u97 = new("Frame", {
        Name = "Difficulties",
        BackgroundTransparency = 1,
        ZIndex = 8,
        Parent = u96
    });

    local function saved() -- Line: 188
        -- upvalues: State (copy)
        local v98 = State.Profile or {};
        local v99 = (v98.Entitlements or {}).FeaturedEncore or 0;
        local FeaturedEncore2 = (v98.Credits or {}).FeaturedEncore;
        local v100 = tonumber(v99) or 0;
        local v101;

        if type(FeaturedEncore2) == "table" then
            local v102 = tonumber(FeaturedEncore2.Held) or 0;
            local math_floor_ret = math.floor(v102);
            v101 = math.max(0, math_floor_ret);
        else
            v101 = 0;
        end;

        local v103 = type(FeaturedEncore2) == "table" and FeaturedEncore2.Busy and 1 or 0;

        return math.max(0, v100 - v101 - v103);
    end;

    for _, v in Config.Difficulties do
        local v105 = Kit.button({
            Style = "Ghost",
            TextSize = 17,
            Z = 9,
            Name = v.Id,
            Text = v.Name,
            Parent = u97,

            OnClick = function() -- Line: 393, Name: OnClick
                -- upvalues: DiffLock (ref), v (copy), u50 (copy), u52 (copy)
                local v104 = DiffLock.Message(v.Id);

                if v104 then
                    u50.Toast(v104, "Error");

                    return;
                end;

                u52.Difficulty = v.Id;
                u52.Refresh();
            end
        });
        local Label = v105.Label;
        local Label2 = v105.Label;
        local UDim2_new_ret = UDim2.new(1, -24, 1, 0);
        local UDim2_fromOffset_ret = UDim2.fromOffset(18, 0);
        Label.Size = UDim2_new_ret;
        Label2.Position = UDim2_fromOffset_ret;
        Kit.scaleDown(v105.Label, 12);
        new("Frame", {
            Name = "Dot",
            BorderSizePixel = 0,
            Rotation = 45,
            ZIndex = 11,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 9, 0.5, 0),
            Size = UDim2.fromOffset(8, 8),
            BackgroundColor3 = v.Color,
            Parent = v105
        });

        if FireWord.Burns(v.Id) then
            FireWord.AttachLabel(v105.Label, {
                Button = v105
            });
        end;

        u52.Diffs[v.Id] = v105;
        u52.DiffLocks = u52.DiffLocks or {};
        u52.DiffLocks[v.Id] = DiffLock.Dress(v105, v.Id);
    end;

    u52.SongLabel = Kit.text({
        Name = "SongLabel",
        Text = "SONG",
        Font = "Display",
        Size = 18,
        Color = "Accent",
        Z = 8,
        Wrap = false,
        Parent = u96
    });
    local u106, u107 = cellList("Songs");
    u106.Parent = u96;

    for i, v in Encores.Offer() do
        local v108 = cell(v.SongId, u106, i);
        local v109 = new("Frame", {
            Name = "Icon",
            BackgroundTransparency = 1,
            ZIndex = 9,
            AnchorPoint = Vector2.new(0, 0.5),
            Parent = v108
        });
        local Disc = Kit.instrumentBadge(v.Instrument, v109, 9).Disc;
        Disc.Size = UDim2.fromScale(1, 1);
        local Monogram = Disc.Monogram;
        Monogram.Size = UDim2.fromScale(1.08, 0.36);
        Monogram.UITextSizeConstraint:Destroy();
        Monogram.TextScaled = false;
        Kit.minText(Monogram, 20);
        Kit.scaleDown(Monogram, 12);
        local v110 = Kit.text({
            Name = "Song",
            Font = "BodyBold",
            Size = 19,
            Z = 9,
            Wrap = false,
            Truncate = true,
            Text = v.Title,
            Parent = v108
        });
        Kit.scaleDown(v110, 14);
        local v111 = Kit.text({
            Name = "Instrument",
            Size = 15,
            Color = "TextDim",
            Z = 9,
            Wrap = false,
            Truncate = true,
            Text = v.Name,
            Parent = v108
        });
        Kit.scaleDown(v111, 13);
        v108.Activated:Connect(function() -- Line: 435
            -- upvalues: Kit (copy), u52 (copy), v (copy)
            Kit.sound("Click");
            u52.Picked = v;
            u52.Refresh();
        end);
        local Cards = u52.Cards;
        local v112 = {
            Button = v108,
            Badge = v109,
            Song = v110,
            Instrument = v111,
            Offer = v,
            Stroke = v108:FindFirstChildOfClass("UIStroke")
        };
        table.insert(Cards, v112);
    end;

    u52.Summary = Kit.text({
        Name = "Summary",
        Text = "",
        Font = "BodyMedium",
        Size = 17,
        Color = "Text",
        Z = 8,
        Truncate = true,
        Parent = u96
    });
    u52.Buy = Kit.button({
        Name = "Confirm",
        Text = "Pick a song",
        Style = "Gold",
        TextSize = 19,
        Z = 9,
        Sound = "Confirm",
        Parent = u96,

        OnClick = function() -- Line: 444, Name: OnClick
            -- upvalues: u52 (copy)
            u52.Press();
        end
    });
    Kit.scaleDown(u52.Buy.Label, 14);
    u52.PreviewBtn = Kit.button({
        Name = "Preview",
        Text = "Preview",
        Style = "Secondary",
        TextSize = 17,
        Z = 9,
        Parent = u96
    });
    Kit.scaleDown(u52.PreviewBtn.Label, 13);
    u52.Preview = SongPreview.new(u50, u51, u52.PreviewBtn, {
        Song = function() -- Line: 452, Name: Song
            -- upvalues: u52 (copy)
            if u52.Step == 2 and u52.Picked then
                return u52.Picked.SongId;
            end;

            return nil;
        end
    });

    local function placeDiffs(u113, p114) -- Line: 462
        -- upvalues: Config (ref), u52 (copy)
        local v115 = #Config.Difficulties;

        local function widthOf(p116) -- Line: 464
            -- upvalues: u113 (copy)
            return (u113 - (p116 - 1) * 6) / p116;
        end;

        local v117 = 1;

        while v117 < v115 do
            local math_ceil_ret = math.ceil(v115 / v117);

            if (u113 - (math_ceil_ret - 1) * 6) / math_ceil_ret >= 100 then
                break;
            end;

            v117 = v117 + 1;
        end;

        local math_ceil_ret = math.ceil(v115 / v117);
        local v118 = (u113 - (math_ceil_ret - 1) * 6) / math_ceil_ret < 118;
        local v119 = 0;

        for i = 1, v117 do
            local v120 = v115 // v117 + (i <= v115 % v117 and 1 or 0);
            local v121 = (u113 - (v120 - 1) * 6) / v120;
            local v122 = i;

            for i2 = 1, v120 do
                v119 = v119 + 1;
                local v123 = u52.Diffs[Config.Difficulties[v119].Id];
                local math_floor_ret = math.floor((i2 - 1) * (v121 + 6) + 0.5);
                local math_floor_ret2 = math.floor((i2 - 1) * (v121 + 6) + v121 + 0.5);
                local UDim2_fromOffset_ret = UDim2.fromOffset(math_floor_ret, (v122 - 1) * (p114 + 6));
                local UDim2_fromOffset_ret2 = UDim2.fromOffset(math_floor_ret2 - math_floor_ret, p114);
                v123.Position = UDim2_fromOffset_ret;
                v123.Size = UDim2_fromOffset_ret2;
                v123.Dot.Visible = not v118;
                local Label = v123.Label;
                local Label2 = v123.Label;
                local UDim2_new_ret = UDim2.new(1, v118 and -6 or -24, 1, 0);
                local UDim2_fromOffset_ret3 = UDim2.fromOffset(v118 and 3 or 18, 0);
                Label.Size = UDim2_new_ret;
                Label2.Position = UDim2_fromOffset_ret3;
                local _ = i2;
            end;
        end;

        return v117 * (p114 + 6) - 6;
    end;

    u52.SongWords = 119;
    u52.SongToken = 0;

    local function leastSize(p124, p125) -- Line: 492
        -- upvalues: Kit (copy)
        local v126 = p124:GetAttribute("DesignTextSize") or p124.TextSize;
        local v127;

        if p124:GetAttribute("BodyText") and Kit.BODY_FROM <= v126 then
            v127 = math.max(Kit.MinText, Kit.MinBody);
        else
            v127 = Kit.MinText;
        end;

        local math_min_ret = math.min(p125, v126);

        return math.max(v127, math_min_ret);
    end;

    local function fitSongs() -- Line: 497
        -- upvalues: u52 (copy), Kit (copy), u54 (copy)
        local v128 = u52;
        v128.SongToken = v128.SongToken + 1;
        local SongToken = u52.SongToken;
        task.spawn(function() -- Line: 500
            -- upvalues: u52 (ref), Kit (ref), SongToken (copy), u54 (ref)
            local v129 = 0;

            for _, v in u52.Cards do
                local measure = Kit.measure;
                local Text = v.Song.Text;
                local FontFace = v.Song.FontFace;
                local Song = v.Song;
                local v130 = Song:GetAttribute("DesignTextSize") or Song.TextSize;
                local v131;

                if Song:GetAttribute("BodyText") and Kit.BODY_FROM <= v130 then
                    v131 = math.max(Kit.MinText, Kit.MinBody);
                else
                    v131 = Kit.MinText;
                end;

                local math_min_ret = math.min(14, v130);
                local X = measure(Text, FontFace, (math.max(v131, math_min_ret))).X;
                local measure2 = Kit.measure;
                local Text2 = v.Instrument.Text;
                local FontFace2 = v.Instrument.FontFace;
                local Instrument = v.Instrument;
                local v132 = Instrument:GetAttribute("DesignTextSize") or Instrument.TextSize;
                local v133;

                if Instrument:GetAttribute("BodyText") and Kit.BODY_FROM <= v132 then
                    v133 = math.max(Kit.MinText, Kit.MinBody);
                else
                    v133 = Kit.MinText;
                end;

                local math_min_ret2 = math.min(13, v132);
                local X2 = measure2(Text2, FontFace2, (math.max(v133, math_min_ret2))).X;
                v129 = math.max(v129, X, X2);
            end;

            local math_ceil_ret = math.ceil(v129);

            if SongToken == u52.SongToken and math_ceil_ret ~= u52.SongWords then
                u52.SongWords = math_ceil_ret;
                u54.Relayout();
            end;
        end);
    end;

    function u52.Layout(p134, p135) -- Line: 514
        -- upvalues: Kit (copy), u69 (copy), u52 (copy), placeRow (copy), u84 (copy), u85 (copy), Config (ref), placeDiffs (copy), u97 (copy), u106 (copy), u1 (ref), u107 (copy), u54 (copy)
        local math_max_ret = math.max(40, Kit.MinTouch or 0);

        local function at(p136, p137, p138, p139, p140) -- Line: 516
            local UDim2_fromOffset_ret = UDim2.fromOffset(p137, p138);
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(p139, p140);
            p136.Position = UDim2_fromOffset_ret;
            p136.Size = UDim2_fromOffset_ret2;
        end;

        local math_max_ret2 = math.max(54, Kit.MinTouch or 0);
        local v141 = u69;
        local math_max_ret3 = math.max(60, p135 - math_max_ret2 - 10);
        local UDim2_fromOffset_ret = UDim2.fromOffset(0, 0);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(p134, math_max_ret3);
        v141.Position = UDim2_fromOffset_ret;
        v141.Size = UDim2_fromOffset_ret2;
        local math_min_ret = math.min(p134, 250);
        local NewGift = u52.NewGift;
        local UDim2_fromOffset_ret3 = UDim2.fromOffset(p134 - math_min_ret, p135 - math_max_ret2);
        local UDim2_fromOffset_ret4 = UDim2.fromOffset(math_min_ret, math_max_ret2);
        NewGift.Position = UDim2_fromOffset_ret3;
        NewGift.Size = UDim2_fromOffset_ret4;

        if u52.WaitW ~= p134 - 14 then
            u52.WaitW = p134 - 14;

            for _, v in u52.Rows do
                placeRow(v);
            end;
        end;

        local v142 = u84;
        local UDim2_fromOffset_ret5 = UDim2.fromOffset(0, 0);
        local UDim2_fromOffset_ret6 = UDim2.fromOffset(p134, p135);
        v142.Position = UDim2_fromOffset_ret5;
        v142.Size = UDim2_fromOffset_ret6;
        local v143 = p134 - 14;
        local math_floor_ret = math.floor((v143 + 8) / 178);
        local math_clamp_ret = math.clamp(math_floor_ret, 1, 3);
        u85.CellSize = UDim2.fromOffset(math.floor((v143 - (math_clamp_ret - 1) * 8) / math_clamp_ret), 60);
        local v144 = u52.Kind == "Gift";
        local v145 = p135 < 360;
        local v146;

        if v145 then
            local math_floor_ret2 = math.floor(p134 * 0.34);
            v146 = math.clamp(math_floor_ret2, 180, 260);
        else
            v146 = 0;
        end;

        local v147;

        if v145 then
            v147 = p134 - v146 - 12;
        else
            v147 = p134;
        end;

        local ForPic = u52.ForPic;
        u52.For.Visible = v144;
        ForPic.Visible = true;
        local v148;

        if v144 and not v145 then
            local For = u52.For;
            local UDim2_fromOffset_ret7 = UDim2.fromOffset(0, 0);
            local UDim2_fromOffset_ret8 = UDim2.fromOffset(p134, math_max_ret);
            For.Position = UDim2_fromOffset_ret7;
            For.Size = UDim2_fromOffset_ret8;
            local ForPic2 = u52.ForPic;
            local math_floor_ret2 = math.floor((math_max_ret - 36) / 2);
            local UDim2_fromOffset_ret9 = UDim2.fromOffset(0, math_floor_ret2);
            local UDim2_fromOffset_ret10 = UDim2.fromOffset(36, 36);
            ForPic2.Position = UDim2_fromOffset_ret9;
            ForPic2.Size = UDim2_fromOffset_ret10;
            local ForName = u52.ForName;
            local UDim2_fromOffset_ret11 = UDim2.fromOffset(46, 0);
            local UDim2_fromOffset_ret12 = UDim2.fromOffset(p134 - 46 - 120, math_max_ret);
            ForName.Position = UDim2_fromOffset_ret11;
            ForName.Size = UDim2_fromOffset_ret12;
            local Change = u52.Change;
            local UDim2_fromOffset_ret13 = UDim2.fromOffset(p134 - 112, 0);
            local UDim2_fromOffset_ret14 = UDim2.fromOffset(112, math_max_ret);
            Change.Position = UDim2_fromOffset_ret13;
            Change.Size = UDim2_fromOffset_ret14;
            v148 = math_max_ret + 10;
        else
            v148 = 0;
        end;

        local v149 = #Config.Difficulties;
        local v150 = not v145 and v149 * 100 + 128 + (v149 - 1) * 6 <= p134;
        local v151 = v150 and 128 or 0;
        u52.DiffLabel.Visible = not v145;

        if v150 then
            local DiffLabel = u52.DiffLabel;
            local UDim2_fromOffset_ret7 = UDim2.fromOffset(0, v148);
            local UDim2_fromOffset_ret8 = UDim2.fromOffset(v151, math_max_ret);
            DiffLabel.Position = UDim2_fromOffset_ret7;
            DiffLabel.Size = UDim2_fromOffset_ret8;
        elseif not v145 then
            local DiffLabel = u52.DiffLabel;
            local UDim2_fromOffset_ret7 = UDim2.fromOffset(0, v148);
            local UDim2_fromOffset_ret8 = UDim2.fromOffset(p134, 22);
            DiffLabel.Position = UDim2_fromOffset_ret7;
            DiffLabel.Size = UDim2_fromOffset_ret8;
            v148 = v148 + 26;
        end;

        local v152 = placeDiffs(p134 - v151, math_max_ret);
        local v153 = u97;
        local UDim2_fromOffset_ret7 = UDim2.fromOffset(v151, v148);
        local UDim2_fromOffset_ret8 = UDim2.fromOffset(p134 - v151, v152);
        v153.Position = UDim2_fromOffset_ret7;
        v153.Size = UDim2_fromOffset_ret8;
        local v154 = v148 + (v152 + 10);
        u52.SongLabel.Visible = p135 >= 380;

        if u52.SongLabel.Visible then
            local SongLabel = u52.SongLabel;
            local UDim2_fromOffset_ret9 = UDim2.fromOffset(0, v154);
            local UDim2_fromOffset_ret10 = UDim2.fromOffset(v147, 22);
            SongLabel.Position = UDim2_fromOffset_ret9;
            SongLabel.Size = UDim2_fromOffset_ret10;
            v154 = v154 + 24;
        end;

        local math_max_ret4 = math.max(54, Kit.MinTouch or 0);
        local math_max_ret5 = math.max(60, p135 - v154 - (v145 and 0 or math_max_ret4 + 10));
        local v155 = u106;
        local UDim2_fromOffset_ret9 = UDim2.fromOffset(0, v154);
        local UDim2_fromOffset_ret10 = UDim2.fromOffset(v147, math_max_ret5);
        v155.Position = UDim2_fromOffset_ret9;
        v155.Size = UDim2_fromOffset_ret10;
        local v156, v157 = u1.SongGrid(v147 - 14, u52.SongWords);
        local math_ceil_ret = math.ceil(#u52.Cards / v156);
        local math_max_ret6 = math.max(1, math_ceil_ret);
        local v158 = (math_max_ret5 - 12 - (math_max_ret6 - 1) * 8) / math_max_ret6;

        if v158 < 70 then
            local math_floor_ret2 = math.floor((math_max_ret5 - 4) / 78 - 0.12);
            local math_max_ret7 = math.max(1, math_floor_ret2);
            v158 = (math_max_ret5 - 4) / (math_max_ret7 + 0.5) - 8;
        end;

        local math_floor_ret2 = math.floor(v158);
        local math_clamp_ret2 = math.clamp(math_floor_ret2, 70, 84);
        u107.CellSize = UDim2.fromOffset(v157, math_clamp_ret2);

        for _, v in u52.Cards do
            local Badge = v.Badge;
            local Badge2 = v.Badge;
            local UDim2_new_ret = UDim2.new(0, 8, 0.5, 0);
            local UDim2_fromOffset_ret11 = UDim2.fromOffset(60, 60);
            Badge.Position = UDim2_new_ret;
            Badge2.Size = UDim2_fromOffset_ret11;
            local math_floor_ret3 = math.floor((math_clamp_ret2 - 44) / 2);
            local Song = v.Song;
            local Song2 = v.Song;
            local UDim2_fromOffset_ret12 = UDim2.fromOffset(78, math_floor_ret3);
            local UDim2_new_ret2 = UDim2.new(1, -86, 0, 24);
            Song.Position = UDim2_fromOffset_ret12;
            Song2.Size = UDim2_new_ret2;
            local Instrument = v.Instrument;
            local Instrument2 = v.Instrument;
            local UDim2_fromOffset_ret13 = UDim2.fromOffset(78, math_floor_ret3 + 24);
            local UDim2_new_ret3 = UDim2.new(1, -86, 0, 20);
            Instrument.Position = UDim2_fromOffset_ret13;
            Instrument2.Size = UDim2_new_ret3;
        end;

        if v145 then
            local v159 = math_max_ret4 * 2 + 6;

            if v144 then
                local v160 = p135 - v159 - 6 - v154 >= math_max_ret + 38;
                local v161;

                if v160 then
                    v161 = math_max_ret + 38;
                else
                    v161 = math_max_ret;
                end;

                local For = u52.For;
                local UDim2_fromOffset_ret11 = UDim2.fromOffset(v147 + 12, v154);
                local UDim2_fromOffset_ret12 = UDim2.fromOffset(v146, v161);
                For.Position = UDim2_fromOffset_ret11;
                For.Size = UDim2_fromOffset_ret12;
                local ForPic2 = u52.ForPic;
                local UDim2_fromOffset_ret13 = UDim2.fromOffset(0, 0);
                local UDim2_fromOffset_ret14 = UDim2.fromOffset(36, 36);
                ForPic2.Position = UDim2_fromOffset_ret13;
                ForPic2.Size = UDim2_fromOffset_ret14;
                u52.ForPic.Visible = v160;

                if v160 then
                    local ForName = u52.ForName;
                    local UDim2_fromOffset_ret15 = UDim2.fromOffset(44, 0);
                    local UDim2_fromOffset_ret16 = UDim2.fromOffset(v146 - 44, 36);
                    ForName.Position = UDim2_fromOffset_ret15;
                    ForName.Size = UDim2_fromOffset_ret16;
                    local Change = u52.Change;
                    local UDim2_fromOffset_ret17 = UDim2.fromOffset(0, 38);
                    local UDim2_fromOffset_ret18 = UDim2.fromOffset(v146, math_max_ret);
                    Change.Position = UDim2_fromOffset_ret17;
                    Change.Size = UDim2_fromOffset_ret18;
                else
                    local ForName = u52.ForName;
                    local UDim2_fromOffset_ret15 = UDim2.fromOffset(0, 0);
                    local UDim2_fromOffset_ret16 = UDim2.fromOffset(v146 - 92, math_max_ret);
                    ForName.Position = UDim2_fromOffset_ret15;
                    ForName.Size = UDim2_fromOffset_ret16;
                    local Change = u52.Change;
                    local UDim2_fromOffset_ret17 = UDim2.fromOffset(v146 - 86, 0);
                    local UDim2_fromOffset_ret18 = UDim2.fromOffset(86, math_max_ret);
                    Change.Position = UDim2_fromOffset_ret17;
                    Change.Size = UDim2_fromOffset_ret18;
                end;

                v154 = v154 + v161 + 6;
            end;

            local Buy = u52.Buy;
            local UDim2_fromOffset_ret11 = UDim2.fromOffset(v147 + 12, p135 - math_max_ret4);
            local UDim2_fromOffset_ret12 = UDim2.fromOffset(v146, math_max_ret4);
            Buy.Position = UDim2_fromOffset_ret11;
            Buy.Size = UDim2_fromOffset_ret12;
            local PreviewBtn = u52.PreviewBtn;
            local UDim2_fromOffset_ret13 = UDim2.fromOffset(v147 + 12, p135 - v159);
            local UDim2_fromOffset_ret14 = UDim2.fromOffset(v146, math_max_ret4);
            PreviewBtn.Position = UDim2_fromOffset_ret13;
            PreviewBtn.Size = UDim2_fromOffset_ret14;
            local Summary = u52.Summary;
            local math_max_ret7 = math.max(0, p135 - v159 - 6 - v154);
            local UDim2_fromOffset_ret15 = UDim2.fromOffset(v147 + 12, v154);
            local UDim2_fromOffset_ret16 = UDim2.fromOffset(v146, math_max_ret7);
            Summary.Position = UDim2_fromOffset_ret15;
            Summary.Size = UDim2_fromOffset_ret16;
            u52.Summary.Visible = p135 - v159 - 6 - v154 >= 20;
        else
            u52.Summary.Visible = p134 >= 600;
            local v162 = u52.Summary.Visible and 250 or math.floor((p134 - 8) * 0.58);
            local v163 = u52.Summary.Visible and 150 or p134 - v162 - 8;
            local Buy = u52.Buy;
            local UDim2_fromOffset_ret11 = UDim2.fromOffset(p134 - v162, p135 - math_max_ret4);
            local UDim2_fromOffset_ret12 = UDim2.fromOffset(v162, math_max_ret4);
            Buy.Position = UDim2_fromOffset_ret11;
            Buy.Size = UDim2_fromOffset_ret12;
            local PreviewBtn = u52.PreviewBtn;
            local UDim2_fromOffset_ret13 = UDim2.fromOffset(p134 - v162 - 8 - v163, p135 - math_max_ret4);
            local UDim2_fromOffset_ret14 = UDim2.fromOffset(v163, math_max_ret4);
            PreviewBtn.Position = UDim2_fromOffset_ret13;
            PreviewBtn.Size = UDim2_fromOffset_ret14;
            local Summary = u52.Summary;
            local math_max_ret7 = math.max(0, p134 - v162 - 8 - v163 - 12);
            local UDim2_fromOffset_ret15 = UDim2.fromOffset(0, p135 - math_max_ret4);
            local UDim2_fromOffset_ret16 = UDim2.fromOffset(math_max_ret7, math_max_ret4);
            Summary.Position = UDim2_fromOffset_ret15;
            Summary.Size = UDim2_fromOffset_ret16;
        end;

        local v164 = u52;
        v164.SongToken = v164.SongToken + 1;
        local SongToken = u52.SongToken;
        task.spawn(function() -- Line: 500
            -- upvalues: u52 (ref), Kit (ref), SongToken (copy), u54 (ref)
            local v165 = 0;

            for _, v in u52.Cards do
                local measure = Kit.measure;
                local Text = v.Song.Text;
                local FontFace = v.Song.FontFace;
                local Song = v.Song;
                local v166 = Song:GetAttribute("DesignTextSize") or Song.TextSize;
                local v167;

                if Song:GetAttribute("BodyText") and Kit.BODY_FROM <= v166 then
                    v167 = math.max(Kit.MinText, Kit.MinBody);
                else
                    v167 = Kit.MinText;
                end;

                local math_min_ret2 = math.min(14, v166);
                local X = measure(Text, FontFace, (math.max(v167, math_min_ret2))).X;
                local measure2 = Kit.measure;
                local Text2 = v.Instrument.Text;
                local FontFace2 = v.Instrument.FontFace;
                local Instrument = v.Instrument;
                local v168 = Instrument:GetAttribute("DesignTextSize") or Instrument.TextSize;
                local v169;

                if Instrument:GetAttribute("BodyText") and Kit.BODY_FROM <= v168 then
                    v169 = math.max(Kit.MinText, Kit.MinBody);
                else
                    v169 = Kit.MinText;
                end;

                local math_min_ret3 = math.min(13, v168);
                local X2 = measure2(Text2, FontFace2, (math.max(v169, math_min_ret3))).X;
                v165 = math.max(v165, X, X2);
            end;

            local math_ceil_ret2 = math.ceil(v165);

            if SongToken == u52.SongToken and math_ceil_ret2 ~= u52.SongWords then
                u52.SongWords = math_ceil_ret2;
                u54.Relayout();
            end;
        end);
    end;

    u54.OnLayout = u52.Layout;
    u54.Relayout();

    function u52.Refresh() -- Line: 626
        -- upvalues: u52 (copy), u69 (copy), u84 (copy), u96 (copy), u86 (copy), u54 (copy), Kit (copy), FeaturedEncore (ref), saved (copy)
        local v170 = u52.Step == 0;
        local v171 = u52.Step == 1;
        local NewGift = u52.NewGift;
        u69.Visible = v170;
        NewGift.Visible = v170;
        local v172 = u52.Step == 2;
        u84.Visible = v171;
        u96.Visible = v172;
        local v173;

        if v171 then
            v173 = next(u52.Cells) == nil;
        else
            v173 = v171;
        end;

        u86.Visible = v173;
        u54.Subtitle.Text = v170 and "Your gifts that wait for their player." or (v171 and "Choose a player." or "Pick a difficulty and a song.");

        if v170 then
            if u52.RefreshHeld() == 0 then
                u52.Step = 1;
                u52.RefreshPlayers();
                u52.Refresh();
            end;

            return;
        end;

        if v171 then
            return;
        end;

        if u52.Target then
            u52.ForName.Text = "For " .. u52.Target.Name;
            Kit.setPortrait(u52.ForPic, u52.Target.UserId);
        end;

        for i, v in u52.Diffs do
            Kit.setStyle(v, i == u52.Difficulty and "Gold" or "Ghost");

            if u52.DiffLocks and u52.DiffLocks[i] then
                u52.DiffLocks[i]();
            end;
        end;

        local Picked = u52.Picked;

        for _, v in u52.Cards do
            local v174 = v.Offer == Picked;
            Kit.paint(v.Button, "BackgroundColor3", v174 and "PanelHi" or "PanelLift");
            Kit.paint(v.Stroke, "Color", v174 and "AccentBright" or "StrokeSoft");
            local Stroke = v.Stroke;
            v.Stroke.Thickness = v174 and 3 or 1.5;
            Stroke.Transparency = v174 and 0 or 0.4;
        end;

        u52.Summary.Text = not Picked and "" or Picked.Title .. " · " .. Picked.Name;
        local v175 = "R$ " .. Kit.Format.Number(u52.Price or FeaturedEncore.Price);
        local v176;

        if u52.Waiting then
            v176 = u52.Waiting;
        elseif Picked then
            if saved() > 0 then
                v176 = u52.Kind == "Gift" and "Use as gift" or "Use";
            else
                v176 = (u52.Kind == "Gift" and "Buy gift · " or "Buy · ") .. v175;
            end;
        else
            v176 = "Pick a song";
        end;

        Kit.setButtonText(u52.Buy, v176);
        local v177;

        if Picked == nil then
            v177 = false;
        else
            v177 = u52.Waiting == nil;
        end;

        Kit.setEnabled(u52.Buy, v177);
        u52.Preview.Refresh();
    end;

    function u52.Go(p178) -- Line: 678
        -- upvalues: u52 (copy), u50 (copy), u54 (copy)
        if p178 ~= 2 then
            u52.Preview.Stop();
        end;

        u52.Step = p178;

        if p178 == 1 then
            u52.RefreshPlayers();
        end;

        u52.Refresh();
        u50.FocusWindow(u54);
    end;

    function u52.PadTarget() -- Line: 690
        -- upvalues: u52 (copy)
        if u52.Step ~= 0 then
            if u52.Step ~= 1 then
                if u52.Picked and u52.Buy:GetAttribute("Disabled") ~= true then
                    return u52.Buy;
                end;

                return u52.Cards[1] and u52.Cards[1].Button or u52.Diffs[u52.Difficulty];
            end;

            local v179 = nil;

            for _, v in u52.Cells do
                if not v179 or v.LayoutOrder < v179.LayoutOrder then
                    v179 = v;
                end;
            end;

            return v179;
        end;

        local v180 = nil;

        for _, v in u52.Rows do
            if not v180 or v.Frame.LayoutOrder < v180.Frame.LayoutOrder then
                v180 = v;
            end;
        end;

        if not v180 then
            return u52.NewGift;
        end;

        if v180.Send:GetAttribute("Disabled") == true then
            return v180.Keep;
        end;

        return v180.Send;
    end;

    local function wait(p181, p182) -- Line: 720
        -- upvalues: u52 (copy)
        local v183 = u52;
        v183.Token = v183.Token + 1;
        local Token = u52.Token;
        u52.Waiting = p181;
        u52.Refresh();

        if p181 then
            task.delay(p182, function() -- Line: 726
                -- upvalues: u52 (ref), Token (copy)
                if u52.Token == Token then
                    u52.Waiting = nil;
                    u52.Refresh();
                end;
            end);
        end;
    end;

    local function heldGift(p184) -- Line: 736
        -- upvalues: heldGifts (copy)
        for _, v in heldGifts() do
            if v.Id == p184 then
                return v;
            end;
        end;

        return nil;
    end;

    function u52.SendGift(p185) -- Line: 744
        -- upvalues: u52 (copy), heldGifts (copy), u51 (copy), u50 (copy), u54 (copy)
        if not u52.Waiting then
            local v186 = nil;

            for _, v in heldGifts() do
                if v.Id == p185 then
                    v186 = v;
                    break;
                end;
            end;

            if v186 then
                local v187 = u52;
                v187.Token = v187.Token + 1;
                local Token = u52.Token;
                u52.Waiting = "One moment...";
                u52.Refresh();
                task.delay(30, function() -- Line: 726
                    -- upvalues: u52 (ref), Token (copy)
                    if u52.Token == Token then
                        u52.Waiting = nil;
                        u52.Refresh();
                    end;
                end);
                local v188 = u51.Actions.Call("EncoreBuy", {
                    op = "Send",
                    held = p185
                });
                local v189 = u52;
                v189.Token = v189.Token + 1;
                local _ = u52.Token;
                u52.Waiting = nil;
                u52.Refresh();

                if v188.ok then
                    u54.Close(true);

                    return;
                end;

                u50.Toast(v188.err or "Something went wrong. Please try again.", "Error");
            end;
        end;
    end;

    function u52.KeepGift(u190) -- Line: 758
        -- upvalues: heldGifts (copy), u52 (copy), u50 (copy), u51 (copy)
        local v191 = nil;

        for _, v in heldGifts() do
            if v.Id == u190 then
                v191 = v;
                break;
            end;
        end;

        if u52.Waiting or not v191 then
            return;
        end;

        local string_gsub_ret = string.gsub(tostring(v191.ToName or "your friend"), "[&<>]", {
            ["&"] = "&amp;",
            ["<"] = "&lt;",
            [">"] = "&gt;"
        });
        u50.Confirm({
            Title = "Keep this gift?",
            Ok = "Keep it",
            Cancel = "Back",
            Text = string.format("Keep the gift for <b>%s</b> as your own Featured Encore? %s won\'t get it.", string_gsub_ret, string_gsub_ret)
        }, function(p192) -- Line: 765
            -- upvalues: u52 (ref), u190 (copy), heldGifts (ref), u51 (ref), u50 (ref)
            if p192 and not u52.Waiting then
                local v193 = u190;
                local v194 = nil;

                for _, v in heldGifts() do
                    if v.Id == v193 then
                        v194 = v;
                        break;
                    end;
                end;

                if v194 then
                    local v195 = u52;
                    v195.Token = v195.Token + 1;
                    local Token = u52.Token;
                    u52.Waiting = "One moment...";
                    u52.Refresh();
                    task.delay(30, function() -- Line: 726
                        -- upvalues: u52 (ref), Token (copy)
                        if u52.Token == Token then
                            u52.Waiting = nil;
                            u52.Refresh();
                        end;
                    end);
                    local v196 = u51.Actions.Call("EncoreBuy", {
                        op = "Keep",
                        confirm = true,
                        held = u190
                    });
                    local v197 = u52;
                    v197.Token = v197.Token + 1;
                    local _ = u52.Token;
                    u52.Waiting = nil;
                    u52.Refresh();

                    if not v196.ok then
                        u50.Toast(v196.err or "Something went wrong. Please try again.", "Error");
                    end;
                end;
            end;
        end);
    end;

    function u52.Press() -- Line: 779
        -- upvalues: u52 (copy), u51 (copy), saved (copy), u50 (copy), u54 (copy)
        if not u52.Picked or (u52.Waiting or u52.Kind == "Gift" and not u52.Target) then
            return;
        end;

        local v198 = u52;
        v198.Token = v198.Token + 1;
        local Token = u52.Token;
        u52.Waiting = "One moment...";
        u52.Refresh();
        task.delay(30, function() -- Line: 726
            -- upvalues: u52 (ref), Token (copy)
            if u52.Token == Token then
                u52.Waiting = nil;
                u52.Refresh();
            end;
        end);
        local Call = u51.Actions.Call;
        local v199 = {
            kind = u52.Kind
        };
        local v200;

        if u52.Kind == "Gift" then
            v200 = u52.Target.UserId;
        else
            v200 = nil;
        end;

        v199.userId = v200;
        v199.instrument = u52.Picked.Instrument;
        v199.songId = u52.Picked.SongId;
        v199.difficulty = u52.Difficulty;
        v199.use = saved() > 0 and true or nil;
        local v201 = Call("EncoreBuy", v199);

        if v201.ok then
            if v201.data and v201.data.Prompted then
                local v202 = u52;
                v202.Token = v202.Token + 1;
                local Token2 = u52.Token;
                u52.Waiting = "Finish the purchase...";
                u52.Refresh();
                task.delay(45, function() -- Line: 726
                    -- upvalues: u52 (ref), Token2 (copy)
                    if u52.Token == Token2 then
                        u52.Waiting = nil;
                        u52.Refresh();
                    end;
                end);

                return;
            end;

            local v203 = u52;
            v203.Token = v203.Token + 1;
            local _ = u52.Token;
            u52.Waiting = nil;
            u52.Refresh();
            u54.Close(true);
        else
            local v204 = u52;
            v204.Token = v204.Token + 1;
            local _ = u52.Token;
            u52.Waiting = nil;
            u52.Refresh();
            u50.Toast(v201.err or "Something went wrong. Please try again.", "Error");

            if u52.Kind == "Gift" and v201.err == "They left." then
                u52.Go(1);
            end;
        end;
    end;

    if not u51.Mock then
        MarketplaceService.PromptProductPurchaseFinished:Connect(function(p205, p206, p207) -- Line: 802
            -- upvalues: FeaturedEncore (ref), Kit (copy), u52 (copy)
            if p206 == FeaturedEncore.Id and (p205 == Kit.LocalUserId() and u52.Waiting) then
                if p207 then
                    local v208 = u52;
                    v208.Token = v208.Token + 1;
                    local Token = u52.Token;
                    u52.Waiting = "Saving...";
                    u52.Refresh();
                    task.delay(20, function() -- Line: 726
                        -- upvalues: u52 (ref), Token (copy)
                        if u52.Token == Token then
                            u52.Waiting = nil;
                            u52.Refresh();
                        end;
                    end);

                    return;
                end;

                local v209 = u52;
                v209.Token = v209.Token + 1;
                local _ = u52.Token;
                u52.Waiting = nil;
                u52.Refresh();
            end;
        end);
    end;

    State.Notified:Connect(function(p210) -- Line: 812
        -- upvalues: u52 (copy), u50 (copy), u54 (copy)
        if p210.Kind == "EncoreBooked" then
            local v211 = u52;
            v211.Token = v211.Token + 1;
            local _ = u52.Token;
            u52.Waiting = nil;
            u52.Refresh();

            if p210.Now then
                u50.CloseAll();

                return;
            end;

            if u54.IsOpen() then
                u54.Close(true);
            end;
        end;
    end);
    State.ProfileChanged:Connect(function() -- Line: 822
        -- upvalues: u54 (copy), u52 (copy)
        if u54.IsOpen() then
            u52.Refresh();
        end;
    end);

    local function fetchPrice() -- Line: 829
        -- upvalues: u52 (copy), FeaturedEncore (ref), u51 (copy), MarketplaceService (ref)
        if u52.Price or (FeaturedEncore.Id == 0 or u51.Mock) then
            return;
        end;

        task.spawn(function() -- Line: 833
            -- upvalues: MarketplaceService (ref), FeaturedEncore (ref), u52 (ref)
            local success, result = pcall(function() -- Line: 834
                -- upvalues: MarketplaceService (ref), FeaturedEncore (ref)
                return MarketplaceService:GetProductInfoAsync(FeaturedEncore.Id, Enum.InfoType.Product);
            end);

            if success and (type(result) == "table" and type(result.PriceInRobux) == "number") then
                u52.Price = result.PriceInRobux;
                u52.Refresh();
            end;
        end);
    end;

    function u52.Open(p212) -- Line: 844
        -- upvalues: u52 (copy), u51 (copy), Timing (ref), Config (ref), heldGifts (copy), Players (ref), u50 (copy), FeaturedEncore (ref), MarketplaceService (ref), u54 (copy)
        u52.Kind = p212 and p212.Kind == "Gift" and "Gift" or "Self";
        u52.Target = nil;
        u52.Picked = nil;
        u52.Waiting = nil;
        local v213 = u52;
        v213.Token = v213.Token + 1;
        local Difficulty = u51.Settings.Get().Difficulty;
        u52.Difficulty = (u52.Kind ~= "Self" or not Timing.IsDifficulty(Difficulty)) and (Config.DefaultDifficulty or "Easy") or Difficulty;
        u52.Step = u52.Kind == "Gift" and (#heldGifts() > 0 and 0 or 1) or 2;

        if #u52.Links == 0 then
            table.insert(u52.Links, Players.PlayerAdded:Connect(function() -- Line: 854, Name: changed
                -- upvalues: u52 (ref)
                if u52.Step == 1 then
                    u52.RefreshPlayers();

                    return;
                end;

                if u52.Step == 0 then
                    u52.RefreshHeld();
                end;
            end));
            table.insert(u52.Links, Players.PlayerRemoving:Connect(function(u214) -- Line: 862
                -- upvalues: u52 (ref), u50 (ref)
                task.delay(0.2, function() -- Line: 863
                    -- upvalues: u52 (ref), u214 (copy), u50 (ref)
                    if u52.Step == 1 then
                        u52.RefreshPlayers();
                    elseif u52.Step == 0 then
                        u52.RefreshHeld();
                    end;

                    if u52.Step == 2 and (u52.Target and (u52.Target.UserId == u214.UserId and not u52.Waiting)) then
                        u50.Toast("They left.", "Info");
                        u52.Target = nil;
                        u52.Go(1);
                    end;
                end);
            end));
        end;

        if not (u52.Price or (FeaturedEncore.Id == 0 or u51.Mock)) then
            task.spawn(function() -- Line: 833
                -- upvalues: MarketplaceService (ref), FeaturedEncore (ref), u52 (ref)
                local success, result = pcall(function() -- Line: 834
                    -- upvalues: MarketplaceService (ref), FeaturedEncore (ref)
                    return MarketplaceService:GetProductInfoAsync(FeaturedEncore.Id, Enum.InfoType.Product);
                end);

                if success and (type(result) == "table" and type(result.PriceInRobux) == "number") then
                    u52.Price = result.PriceInRobux;
                    u52.Refresh();
                end;
            end);
        end;

        u54.Relayout();
        u52.RefreshPlayers();
        u52.Refresh();
    end;

    function u52.Closed() -- Line: 879
        -- upvalues: u52 (copy), Kit (copy)
        u52.Preview.Stop();

        for _, v in u52.Links do
            v:Disconnect();
        end;

        table.clear(u52.Links);

        if u52.OverLanes then
            u52.OverLanes = nil;
            Kit.overLanes("EncoreWindow", false);
        end;
    end;

    function u1.OpenSelf() -- Line: 899
        -- upvalues: u54 (copy), u52 (copy), Kit (copy)
        local Props = u54.Props;
        local AllowWhilePlaying = Props.AllowWhilePlaying;
        Props.AllowWhilePlaying = true;
        local success, result = pcall(u54.Open, {
            Kind = "Self"
        });
        Props.AllowWhilePlaying = AllowWhilePlaying;

        if not success then
            warn("[JBS] Encore.OpenSelf:", result);
        end;

        local v215 = u54.IsOpen();

        if v215 and not u52.OverLanes then
            u52.OverLanes = true;
            Kit.overLanes("EncoreWindow", true);
        end;

        return success and v215;
    end;

    function u1.DevState() -- Line: 918
        -- upvalues: u52 (copy), u54 (copy), saved (copy), heldGifts (copy)
        local v216 = {};

        for i in u52.Cells do
            table.insert(v216, i);
        end;

        local v217 = {
            Open = u54.IsOpen(),
            Kind = u52.Kind,
            Step = u52.Step,
            Difficulty = u52.Difficulty
        };
        v217.SongId = u52.Picked and u52.Picked.SongId;
        v217.Instrument = u52.Picked and u52.Picked.Instrument;
        v217.Target = u52.Target and u52.Target.UserId;
        v217.Waiting = u52.Waiting;
        v217.Players = v216;
        v217.Offers = #u52.Cards;
        v217.Saved = saved();
        v217.OverLanes = u52.OverLanes == true;
        v217.Held = #heldGifts();
        v217.Preview = u52.Preview.State;

        return v217;
    end;
end;

return u1;