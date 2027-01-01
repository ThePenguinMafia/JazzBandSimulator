-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Products = require(Shared.Products);
local u1 = {};

function u1.Start(u2, u3) -- Line: 16
    -- upvalues: Products (copy), RunService (copy), Players (copy), GuiService (copy), u1 (copy)
    local Kit = u2.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local u4 = {
        Key = nil,
        Busy = false,
        Cells = {}
    };
    local u5 = nil;
    u5 = u2.Window({
        Name = "Gift",
        Title = "Gift",
        NarrowMaxH = 620,
        Modal = true,
        MaxSize = Vector2.new(560, 480),

        OnOpen = function(p6) -- Line: 25, Name: OnOpen
            -- upvalues: Products (ref), RunService (ref), u5 (ref), u4 (copy)
            local v7;

            if type(p6) == "table" then
                v7 = p6.Key;
            else
                v7 = false;
            end;

            if not Products.Giftable(v7, Products.TestHere(RunService:IsStudio())) then
                task.defer(u5.Close, true);

                return;
            end;

            u4.Key = v7;
            local v8 = Products.ByKey[v7];
            u4.For.Text = (v8.Kind == "GamePass" and "" or "The ") .. v8.Name .. (not p6.Price and "" or " for " .. p6.Price) .. ". Who is it for?";
            u4.Place();
            u4.Block.Visible = true;
            u4.Refresh();
            u4.List.CanvasPosition = Vector2.zero;
        end,

        OnClose = function() -- Line: 39, Name: OnClose
            -- upvalues: u4 (copy)
            u4.Block.Visible = false;
        end
    });
    local Body = u5.Body;
    u4.Block = new("TextButton", {
        Name = "GiftBlock",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Selectable = false,
        Active = true,
        Visible = false,
        ZIndex = 5,
        Parent = u2.Layers.Windows
    });
    pcall(function() -- Line: 47
        -- upvalues: u4 (copy)
        u4.Block.InputSink = Enum.InputSink.All;
    end);

    function u4.Place() -- Line: 50
        -- upvalues: u2 (copy), u4 (copy), u5 (ref)
        local StackShade = u2.Layers.Windows:FindFirstChild("StackShade");
        local Block = u4.Block;
        local Block2 = u4.Block;
        local v9;

        if StackShade then
            v9 = StackShade.Position;
        else
            v9 = UDim2.fromScale(-1, -1);
        end;

        local v10;

        if StackShade then
            v10 = StackShade.Size;
        else
            v10 = UDim2.fromScale(3, 3);
        end;

        Block.Position = v9;
        Block2.Size = v10;
        u4.Block.ZIndex = math.max(1, u5.Frame.ZIndex - 1);
    end;

    u5.Frame:GetPropertyChangedSignal("ZIndex"):Connect(function() -- Line: 55
        -- upvalues: u4 (copy)
        u4.Place();
    end);
    Kit.Resized:Connect(function() -- Line: 58
        -- upvalues: u4 (copy)
        u4.Place();
    end);
    u5.Frame:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 61
        -- upvalues: u5 (ref), u4 (copy)
        if not u5.Frame.Visible then
            u4.Block.Visible = false;
        end;
    end);
    Kit.onPressOutside(u4.Block, function() -- Line: 66
        -- upvalues: u2 (copy), u5 (ref)
        local Toasts = u2.Screens.Toasts;

        if u5.IsOpen() and (u2.Stack[#u2.Stack] == u5 and not (Toasts and (Toasts.ModalOpen and Toasts.ModalOpen()))) then
            return u5.Frame;
        end;

        return nil;
    end, function() -- Line: 72
        -- upvalues: u5 (ref)
        u5.Close();
    end);
    u4.For = Kit.text({
        Name = "For",
        Text = "",
        Font = "BodyBold",
        Size = 18,
        Z = 8,
        Wrap = false,
        Dim = UDim2.new(1, 0, 0, 28),
        Parent = Body
    });
    Kit.scaleDown(u4.For, 13);
    u4.List = Kit.scroll({
        Name = "Players",
        Kind = "List",
        Parent = Body
    });
    u4.List.ZIndex = 7;
    Kit.pad(4, 10, 6, 4).Parent = u4.List;
    u4.Grid = Kit.grid(UDim2.fromOffset(220, 64), 8);
    u4.Grid.HorizontalAlignment = Enum.HorizontalAlignment.Left;
    u4.Grid.Parent = u4.List;
    Kit.ownCanvasY(u4.List, u4.Grid);
    u4.Nobody = Kit.text({
        Name = "Nobody",
        Text = "Nobody else is here yet. Invite a friend to the server first.",
        Size = 17,
        Color = "TextDim",
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 60),
        X = Enum.TextXAlignment.Center,
        Parent = Body
    });

    local function pick(p11) -- Line: 87
        -- upvalues: u4 (copy), Kit (copy), u3 (copy), u5 (ref), u2 (copy)
        if u4.Busy or not u4.Key then
            return;
        end;

        u4.Busy = true;
        Kit.sound("Click");
        p11.Line.Text = "One moment...";
        local success, result = pcall(u3.Actions.Call, "GiftBuy", {
            key = u4.Key,
            to = p11.UserId
        });
        u4.Busy = false;
        p11.Line.Text = p11.Handle;

        if success and result.ok then
            if u5.IsOpen() then
                u5.Close(true);
            end;
        else
            u2.Toast(success and result.err or "Something went wrong. Please try again.", "Error");
        end;
    end;

    function u4.Refresh() -- Line: 107
        -- upvalues: Kit (copy), u4 (copy), Players (ref), new (copy), Theme (copy), pick (copy), GuiService (ref), u2 (copy), u5 (ref)
        local v12 = Kit.OtherPlayers();
        table.sort(v12, function(p13, p14) -- Line: 109
            return string.lower(p13.Name) < string.lower(p14.Name);
        end);
        local v15 = {};

        for i, v in v12 do
            v15[v.UserId] = true;
            local u16 = u4.Cells[v.UserId];

            if not u16 then
                local PlayerByUserId = Players:GetPlayerByUserId(v.UserId);
                local v17 = {
                    UserId = v.UserId
                };
                local v18;

                if PlayerByUserId then
                    v18 = PlayerByUserId.Name;
                else
                    v18 = v.Name;
                end;

                v17.Handle = "@" .. v18;
                u16 = v17;
                u16.Button = new("TextButton", {
                    Name = "Player",
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    ZIndex = 8,
                    Selectable = true,
                    SelectionImageObject = Kit.SelectionRing,
                    Paint = {
                        BackgroundColor3 = "PanelLift"
                    },
                    Parent = u4.List
                }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("StrokeSoft", 1.5, 0.4) });
                Kit.portrait({
                    Size = 40,
                    Z = 9,
                    UserId = v.UserId,
                    Pos = UDim2.new(0, 10, 0.5, 0),
                    Anchor = Vector2.new(0, 0.5),
                    Parent = u16.Button
                });
                local v19 = Kit.text({
                    Name = "PlayerName",
                    Font = "BodyBold",
                    Size = 17,
                    Z = 9,
                    Truncate = true,
                    Wrap = false,
                    Text = v.Name,
                    Dim = UDim2.new(1, -70, 0, 22),
                    Pos = UDim2.new(0, 60, 0.5, -21),
                    Parent = u16.Button
                });
                Kit.scaleDown(v19, 13);
                u16.Line = Kit.text({
                    Name = "User",
                    Size = 13,
                    Color = "TextDim",
                    Z = 9,
                    Truncate = true,
                    Wrap = false,
                    Text = u16.Handle,
                    Dim = UDim2.new(1, -70, 0, 18),
                    Pos = UDim2.new(0, 60, 0.5, 2),
                    Parent = u16.Button
                });
                u16.Button.Activated:Connect(function() -- Line: 127
                    -- upvalues: pick (ref), u16 (ref)
                    pick(u16);
                end);
                u4.Cells[v.UserId] = u16;
            end;

            u16.Button.LayoutOrder = i;
        end;

        local SelectedObject = GuiService.SelectedObject;
        local v20 = false;

        for i, v in table.clone(u4.Cells) do
            if not v15[i] then
                v20 = v20 or v.Button == SelectedObject;
                v.Button:Destroy();
                u4.Cells[i] = nil;
            end;
        end;

        u4.Nobody.Visible = #v12 == 0;

        if v20 then
            u2.FocusWindow(u5);
        end;
    end;

    local function people() -- Line: 147
        -- upvalues: u5 (ref), u4 (copy)
        if u5.IsOpen() then
            task.defer(u4.Refresh);
        end;
    end;

    Players.PlayerAdded:Connect(people);
    Players.PlayerRemoving:Connect(function() -- Line: 153
        -- upvalues: people (copy)
        task.delay(0.2, people);
    end);

    function u5.OnLayout(p21, p22) -- Line: 157
        -- upvalues: u4 (copy), Kit (copy)
        local List = u4.List;
        local List2 = u4.List;
        local UDim2_fromOffset_ret = UDim2.fromOffset(0, 36);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(p21, (math.max(40, p22 - 36)));
        List.Position = UDim2_fromOffset_ret;
        List2.Size = UDim2_fromOffset_ret2;
        u4.Nobody.Position = UDim2.fromOffset(0, 56);
        local v23 = p21 - 14;
        local math_floor_ret = math.floor((v23 + 8) / 218);
        local math_max_ret = math.max(1, math_floor_ret);
        u4.Grid.CellSize = UDim2.fromOffset(math.floor((v23 - (math_max_ret - 1) * 8) / math_max_ret), (math.max(60, Kit.MinTouch or 0)));
    end;

    u5.Relayout();

    function u1.DevState() -- Line: 167
        -- upvalues: u4 (copy), u5 (ref)
        local v24 = 0;

        for _ in u4.Cells do
            v24 = v24 + 1;
        end;

        return {
            Open = u5.IsOpen(),
            Key = u4.Key,
            For = u4.For.Text,
            Players = v24,
            Blocks = u4.Block.Visible
        };
    end;
end;

return u1;