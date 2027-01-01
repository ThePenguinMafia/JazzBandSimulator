-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local GuiService = game:GetService("GuiService");
local StarterGui = game:GetService("StarterGui");
local TextChatService = game:GetService("TextChatService");
local UserInputService = game:GetService("UserInputService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local PrivateServer = require(Shared.PrivateServer);
local SongGroups = require(Shared.SongGroups);
local Songs = require(Shared.Songs);
local u24 = {
    Place = function(p1) -- Line: 40, Name: Place
        local v2 = p1.Narrow and 8 or 8 + p1.Left;
        local v3 = not p1.Narrow and 8 or 4 + p1.Bottom + 62;
        local v4 = p1.Touch or 0;
        local v5, v6;

        if p1.Admin and p1.Bag then
            v5 = v2 + p1.Bag + 8;

            if p1.Narrow or (p1.BaseY >= 520 or v5 + 112 + 16 + 230 + p1.Right > p1.BaseX) then
                v6 = v3 + 50;
                v5 = v2;
            else
                v6 = v3;
            end;
        else
            v5 = v2;
            v6 = v3;
        end;

        local v7;

        if p1.Bag then
            v7 = v2 + p1.Bag + 8;
        else
            v7 = v2;
        end;

        if p1.Admin and v6 == v3 then
            v7 = v5 + 112 + 8;
        end;

        if v7 == v2 or not p1.Narrow then
            local v8 = p1.BaseX - p1.Right - 8;
            local math_floor_ret = math.floor(p1.BaseX * 0.24);
            local v9 = v8 - math.clamp(math_floor_ret, 230, 320) - 8 - 148;
            local Chat = p1.Chat;

            if Chat and (v7 < Chat.X + Chat.W and (v7 + 148 > Chat.X and (v3 < Chat.Y + Chat.H and (v3 + math.max(44, v4) > Chat.Y and Chat.X + Chat.W + 8 <= v9)))) then
                v7 = Chat.X + Chat.W + 8;
            end;

            if v7 == v2 or v7 <= v9 then
                return v7, v3;
            end;
        end;

        if p1.Admin then
            return v2, v6 + math.max(50, v4 + 6);
        end;

        return v2, v3 + 50;
    end,

    RowHeight = function(p10: string, p11: number, p12: number, p13: number) -- Line: 77, Name: RowHeight
        if p11 < p12 then
            return p13;
        end;

        local math_floor_ret = math.floor(p11 / (p12 * 0.48));
        local math_max_ret = math.max(1, math_floor_ret);
        local v14 = 0;
        local v15 = 1;

        for i in string.gmatch(p10, "%S+") do
            if v14 > 0 and math_max_ret < v14 + 1 + #i then
                v15 = v15 + 1;
                v14 = #i;
            else
                v14 = v14 + (#i + (v14 > 0 and 1 or 0));
            end;
        end;

        local v16 = math.ceil(v15 * p12 * 1.2) + 10;

        return math.max(p13, v16);
    end,

    Lines = function(p17: any, p18: function) -- Line: 96, Name: Lines
        local v19 = {};

        for _, v in p17.Paid do
            local v20 = {
                Text = string.format("%d. Paid: %s", #v19 + 1, p18(v))
            };
            table.insert(v19, v20);
        end;

        for _, v in p17.Queue do
            local v21 = {
                Id = v.Id,
                Text = string.format("%d. %s", #v19 + 1, p18(v.SongId))
            };
            table.insert(v19, v21);
        end;

        return v19;
    end,

    Note = function(p22: number, p23: string) -- Line: 108, Name: Note
        return p22 == 0 and "Nothing waits. Press Add on a song: it plays after the current one, with no vote." or (p23 == "Voting" and "The song of the vote that is on plays first." or nil);
    end
};

local function build(u25, u26) -- Line: 118
    -- upvalues: UserInputService (copy), SongGroups (copy), Songs (copy), u24 (copy), GuiService (copy), TextChatService (copy), StarterGui (copy)
    local Kit = u25.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u26.State;
    local u27 = UserInputService.TouchEnabled and 6 or 14;
    local u28 = {
        Own = false,
        Show = nil,
        Query = "",
        RowH = 54,
        QueueW = 300,
        BookW = 300,
        Ticket = 1,
        Serving = 1,
        Look = 0,
        SureAt = nil,
        State = {
            Max = 20,
            Queue = {},
            Paid = {}
        },
        Rows = {},
        Lines = {},
        Busy = {}
    };
    local u29 = SongGroups.ByTitle(Songs.PublicList());

    local function titleOf(p30) -- Line: 131
        -- upvalues: Songs (ref)
        local v31 = Songs.ById[p30];

        if v31 then
            return v31.Title;
        end;

        return p30;
    end;

    local u32 = nil;
    local u34 = u25.Window({
        Name = "SongQueue",
        Title = "Song Queue",
        Subtitle = "Your private server: pick what the band plays next. It\'s free.",
        NarrowMaxH = 900,
        MaxSize = Vector2.new(1000, 640),

        Selection = function() -- Line: 138, Name: Selection
            -- upvalues: u29 (copy), u28 (copy)
            for _, v in u29 do
                local v33 = u28.Rows[v.Id];

                if v33 and v33.Frame.Visible then
                    return v33.Button;
                end;
            end;

            return nil;
        end,

        OnOpen = function() -- Line: 147, Name: OnOpen
            -- upvalues: u28 (copy)
            u28.Opened();
        end,

        OnClose = function() -- Line: 150, Name: OnClose
            -- upvalues: u32 (ref)
            if u32:IsFocused() then
                u32:ReleaseFocus();
            end;
        end
    });
    local u35 = Kit.panel({
        Name = "UpNext",
        Color = "PanelLift",
        Z = 7,
        StrokeTransparency = 0.5,
        Parent = u34.Body,
        Radius = Theme.Radius.Medium
    });
    local u36 = Kit.text({
        Name = "Heading",
        Text = "UP NEXT",
        Font = "BodyBold",
        Size = 17,
        Color = "Accent",
        Z = 8,
        Wrap = false,
        Truncate = true,
        Dim = UDim2.new(1, -130, 0, 40),
        Pos = UDim2.fromOffset(14, 8),
        Parent = u35
    });
    local u37 = Kit.button({
        Name = "ClearAll",
        Text = "Clear all",
        Style = "Ghost",
        TextSize = 15,
        Z = 9,
        Size = UDim2.fromOffset(100, 40),
        Anchor = Vector2.new(1, 0),
        Pos = UDim2.new(1, -8, 0, 8),
        Parent = u35,

        OnClick = function() -- Line: 159, Name: OnClick
            -- upvalues: u28 (copy)
            u28.ClearAll();
        end
    });

    local function scroller(p38, p39) -- Line: 162
        -- upvalues: Kit (copy)
        local v40 = Kit.scroll({
            Kind = "List",
            Name = p38,
            Parent = p39
        });
        v40.ZIndex = 8;
        local v41 = Kit.list(Enum.FillDirection.Vertical, 6);
        v41.Parent = v40;
        Kit.pad(4, 12, 8, 4).Parent = v40;
        Kit.ownCanvasY(v40, v41);

        return v40;
    end;

    local u42 = scroller("Queue", u35);
    local u43 = Kit.text({
        Name = "Note",
        Text = "",
        Size = 15,
        Color = "TextDim",
        Order = 1000,
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u42
    });
    local u44 = new("Frame", {
        Name = "Book",
        BackgroundTransparency = 1,
        ZIndex = 7,
        Parent = u34.Body
    });
    u32 = new("TextBox", {
        Name = "Search",
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        Text = "",
        PlaceholderText = "Search songs",
        TextSize = 17,
        Selectable = true,
        ZIndex = 9,
        FontFace = Theme.Font.BodyBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        SelectionImageObject = Kit.SelectionRing,
        Size = UDim2.new(1, 0, 0, 44),
        Paint = {
            BackgroundColor3 = "PanelHi",
            TextColor3 = "Text",
            PlaceholderColor3 = "TextDim"
        },
        Parent = u44
    }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("Stroke", 1.5, 0.2), Kit.pad(0, 86, 0, 14) });
    local u45 = Kit.button({
        Name = "ClearSearch",
        Text = "Clear",
        Style = "Ghost",
        TextSize = 15,
        Z = 11,
        Size = UDim2.fromOffset(70, 36),
        Anchor = Vector2.new(1, 0.5),
        Parent = u44,

        OnClick = function() -- Line: 181, Name: OnClick
            -- upvalues: u32 (ref)
            u32.Text = "";
        end
    });
    u45.Visible = false;
    local u46 = scroller("Songs", u44);
    local u47 = Kit.text({
        Name = "NoSongs",
        Text = "No song found. Try another word.",
        Size = 16,
        Color = "TextDim",
        Order = 1000,
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 50),
        X = Enum.TextXAlignment.Center,
        Parent = u46
    });
    u47.Visible = false;

    local function makeRow(p48, p49, p50, p51, p52, p53) -- Line: 190
        -- upvalues: new (copy), u28 (copy), Kit (copy), Theme (copy)
        local v54 = p52 and 24 or 12;
        local v55 = new("Frame", {
            Name = "Row",
            BorderSizePixel = 0,
            ZIndex = 8,
            Size = UDim2.new(1, 0, 0, u28.RowH),
            LayoutOrder = p49,
            Paint = {
                BackgroundColor3 = p52 and "PanelLift" or "PanelHi"
            },
            Parent = p48
        }, { Kit.corner(Theme.Radius.Medium) });

        if p52 then
            new("Frame", {
                Name = "Art",
                BorderSizePixel = 0,
                ZIndex = 9,
                Size = UDim2.new(0, 6, 1, -16),
                Position = UDim2.fromOffset(8, 8),
                BackgroundColor3 = p52[1],
                Parent = v55
            }, { Kit.corner(Theme.Radius.Pill) });
        end;

        return {
            Frame = v55,
            Title = Kit.text({
                Name = "Title",
                Text = "",
                Font = "BodyBold",
                Size = 16,
                Z = 9,
                Truncate = true,
                Dim = UDim2.new(1, -(v54 + p51 + 18), 1, -6),
                Pos = UDim2.fromOffset(v54, 3),
                Parent = v55
            }),
            Button = Kit.button({
                Name = "Act",
                TextSize = 15,
                Z = 9,
                Text = p50,
                Style = p52 and "Primary" or "Ghost",
                Size = UDim2.fromOffset(p51, 44),
                Pos = UDim2.new(1, -6, 0.5, 0),
                Anchor = Vector2.new(1, 0.5),
                Parent = v55,
                OnClick = p53
            }),
            Book = p52 ~= nil,
            Cut = v54 + p51 + 18
        };
    end;

    local function fitRow(p56) -- Line: 203
        -- upvalues: u28 (copy), u24 (ref)
        local v57 = not p56.Button.Visible and 24 or p56.Cut;
        local v58;

        if p56.Book then
            v58 = u28.BookW - 16;
        else
            v58 = u28.QueueW - 28;
        end;

        p56.Title.Size = UDim2.new(1, -v57, 1, -6);
        p56.Frame.Size = UDim2.new(1, 0, 0, u24.RowHeight(p56.Title.Text, v58 - v57, p56.Title.TextSize, u28.RowH));
    end;

    local function ask(p59, p60) -- Line: 214
        -- upvalues: u28 (copy), u26 (copy)
        local Ticket = u28.Ticket;
        local v61 = u28;
        v61.Ticket = v61.Ticket + 1;

        while u28.Serving ~= Ticket do
            task.wait();
        end;

        local success, result = pcall(u26.Actions.Call, p59, p60);
        local v62 = u28;
        v62.Serving = v62.Serving + 1;
        local v63 = (not success or type(result) ~= "table") and {
            ok = false
        } or result;

        if type(v63.data) == "table" and (type(v63.data.Queue) == "table" and type(v63.data.Paid) == "table") then
            u28.State = v63.data;
        end;

        return v63;
    end;

    local function press(p64, p65) -- Line: 228
        -- upvalues: ask (copy), u25 (copy)
        local v66 = ask(p64, p65);

        if not v66.ok then
            u25.Toast(v66.err or "That didn\'t work. Try again.", "Error");
        end;

        return v66.ok == true;
    end;

    function u28.Pull() -- Line: 235
        -- upvalues: u28 (copy), ask (copy)
        if u28.Ticket ~= u28.Serving then
            return;
        end;

        ask("PrivateQueueState", {});
        u28.Draw();
    end;

    local function look(p67, p68, p69) -- Line: 244
        -- upvalues: Kit (copy)
        if p67.Label.Text ~= p68 then
            Kit.setButtonText(p67, p68);
        end;

        if p67:GetAttribute("Style") ~= p69 then
            Kit.setStyle(p67, p69);
        end;
    end;

    local function drawRow(p70, p71, p72) -- Line: 252
        -- upvalues: u28 (copy), Kit (copy)
        local v73 = u28.Rows[p70];

        if v73 then
            local Button = v73.Button;
            local v74 = u28.Busy[p70] and "..." or (p71[p70] and "Add again" or "Add");
            local v75 = p71[p70] and "Ghost" or "Primary";

            if Button.Label.Text ~= v74 then
                Kit.setButtonText(Button, v74);
            end;

            if Button:GetAttribute("Style") ~= v75 then
                Kit.setStyle(Button, v75);
            end;

            Kit.setEnabled(v73.Button, not p72);
        end;
    end;

    local function queuedNow() -- Line: 259
        -- upvalues: u28 (copy)
        local v76 = {};

        for _, v in u28.State.Queue do
            v76[v.SongId] = true;
        end;

        return v76, #u28.State.Queue >= (u28.State.Max or 20);
    end;

    function u28.Draw() -- Line: 266
        -- upvalues: u24 (ref), u28 (copy), titleOf (copy), makeRow (copy), u42 (copy), Kit (copy), ask (copy), u25 (copy), fitRow (copy), GuiService (ref), u34 (ref), u36 (copy), u37 (copy), State (copy), u43 (copy), queuedNow (copy)
        local v77 = u24.Lines(u28.State, titleOf);

        for i, v in v77 do
            local u78 = u28.Lines[i];

            if not u78 then
                u78 = makeRow(u42, i, "Remove", 84, nil, function() -- Line: 271
                    -- upvalues: u78 (ref), Kit (ref), ask (ref), u25 (ref), u28 (ref)
                    if u78.Id then
                        Kit.setEnabled(u78.Button, false);
                        local v79 = ask("PrivateQueueRemove", {
                            id = u78.Id
                        });

                        if not v79.ok then
                            u25.Toast(v79.err or "That didn\'t work. Try again.", "Error");
                        end;

                        local _ = v79.ok == true;
                        u28.Draw();
                    end;
                end);
                u28.Lines[i] = u78;
            end;

            u78.Id = v.Id;
            u78.Title.Text = v.Text;
            u78.Button.Visible = v.Id ~= nil;
            Kit.setEnabled(u78.Button, true);
            fitRow(u78);
            u78.Frame.Visible = true;
        end;

        for i = #v77 + 1, #u28.Lines do
            u28.Lines[i].Id = nil;
            u28.Lines[i].Frame.Visible = false;
            local _ = i;
        end;

        local SelectedObject = GuiService.SelectedObject;

        if SelectedObject and (SelectedObject:IsDescendantOf(u42) and u34.IsOpen()) then
            local v80 = nil;

            for i, v in u28.Lines do
                if v.Button == SelectedObject and not (v.Frame.Visible and v.Button.Visible) then
                    v80 = i;
                end;
            end;

            if v80 then
                local v81 = u28.Lines[math.min(v80, #v77)];
                local v82;

                if v81 and v81.Id then
                    v82 = v81.Button;
                else
                    v82 = u25.PrimaryButton(u34);
                end;

                GuiService.SelectedObject = v82;
            end;
        end;

        u36.Text = string.format("UP NEXT (%d of %d)", #u28.State.Queue, u28.State.Max or 20);
        Kit.setEnabled(u37, #u28.State.Queue > 0);
        local v83 = u24.Note(#v77, State.Phase());
        u43.Visible = v83 ~= nil;
        u43.Text = v83 or "";
        local v84, v85 = queuedNow();

        for i in u28.Rows do
            local v86 = u28.Rows[i];

            if v86 then
                local Button = v86.Button;
                local v87 = u28.Busy[i] and "..." or (v84[i] and "Add again" or "Add");
                local v88 = v84[i] and "Ghost" or "Primary";

                if Button.Label.Text ~= v87 then
                    Kit.setButtonText(Button, v87);
                end;

                if Button:GetAttribute("Style") ~= v88 then
                    Kit.setStyle(Button, v88);
                end;

                Kit.setEnabled(v86.Button, not v85);
            end;
        end;
    end;

    function u28.Add(p89) -- Line: 316
        -- upvalues: u28 (copy), queuedNow (copy), Kit (copy), ask (copy), u25 (copy), u35 (copy), Songs (ref)
        if u28.Busy[p89] then
            return;
        end;

        u28.Busy[p89] = true;
        local v90, v91 = queuedNow();
        local v92 = u28.Rows[p89];

        if v92 then
            local Button = v92.Button;
            local v93 = u28.Busy[p89] and "..." or (v90[p89] and "Add again" or "Add");
            local v94 = v90[p89] and "Ghost" or "Primary";

            if Button.Label.Text ~= v93 then
                Kit.setButtonText(Button, v93);
            end;

            if Button:GetAttribute("Style") ~= v94 then
                Kit.setStyle(Button, v94);
            end;

            Kit.setEnabled(v92.Button, not v91);
        end;

        local v95 = ask("PrivateQueueAdd", {
            songId = p89
        });

        if not v95.ok then
            u25.Toast(v95.err or "That didn\'t work. Try again.", "Error");
        end;

        local v96 = v95.ok == true;
        u28.Busy[p89] = nil;
        u28.Draw();

        if v96 then
            Kit.sound("Confirm");

            if not u35.Visible then
                local v97 = Songs.ById[p89];

                if v97 then
                    p89 = v97.Title;
                end;

                u25.Toast(p89 .. " is in the queue.", "Success");
            end;
        end;
    end;

    local function calm() -- Line: 332
        -- upvalues: u28 (copy), u37 (copy), Kit (copy)
        u28.SureAt = nil;
        local v98 = u37;

        if v98.Label.Text ~= "Clear all" then
            Kit.setButtonText(v98, "Clear all");
        end;

        if v98:GetAttribute("Style") ~= "Ghost" then
            Kit.setStyle(v98, "Ghost");
        end;
    end;

    function u28.ClearAll() -- Line: 336
        -- upvalues: u28 (copy), u37 (copy), Kit (copy), ask (copy), u25 (copy)
        if not u28.SureAt then
            local os_clock_ret = os.clock();
            u28.SureAt = os_clock_ret;
            local v99 = u37;

            if v99.Label.Text ~= "Sure?" then
                Kit.setButtonText(v99, "Sure?");
            end;

            if v99:GetAttribute("Style") ~= "Danger" then
                Kit.setStyle(v99, "Danger");
            end;

            task.delay(3, function() -- Line: 346
                -- upvalues: u28 (ref), os_clock_ret (copy), u37 (ref), Kit (ref)
                if u28.SureAt == os_clock_ret then
                    u28.SureAt = nil;
                    local v100 = u37;

                    if v100.Label.Text ~= "Clear all" then
                        Kit.setButtonText(v100, "Clear all");
                    end;

                    if v100:GetAttribute("Style") ~= "Ghost" then
                        Kit.setStyle(v100, "Ghost");
                    end;
                end;
            end);

            return;
        end;

        u28.SureAt = nil;
        local v101 = u37;

        if v101.Label.Text ~= "Clear all" then
            Kit.setButtonText(v101, "Clear all");
        end;

        if v101:GetAttribute("Style") ~= "Ghost" then
            Kit.setStyle(v101, "Ghost");
        end;

        local v102 = ask("PrivateQueueClear", {});

        if not v102.ok then
            u25.Toast(v102.err or "That didn\'t work. Try again.", "Error");
        end;

        local _ = v102.ok == true;
        u28.Draw();
    end;

    local function makeRows() -- Line: 354
        -- upvalues: u28 (copy), u29 (copy), makeRow (copy), u46 (copy), fitRow (copy), queuedNow (copy), Kit (copy), u27 (copy)
        if u28.Made then
            return;
        end;

        u28.Made = true;
        task.spawn(function() -- Line: 359
            -- upvalues: u29 (ref), makeRow (ref), u46 (ref), u28 (ref), fitRow (ref), queuedNow (ref), Kit (ref), u27 (ref)
            for i, v in u29 do
                local v103 = makeRow(u46, i, "Add", 96, v.Art, function() -- Line: 361
                    -- upvalues: u28 (ref), v (copy)
                    u28.Add(v.Id);
                end);
                v103.Title.Text = v.Title;
                fitRow(v103);
                v103.Frame.Visible = u28.Show == nil and true or u28.Show[v.Id] == true;
                u28.Rows[v.Id] = v103;
                local Id = v.Id;
                local v104, v105 = queuedNow();
                local v106 = u28.Rows[Id];

                if v106 then
                    local Button = v106.Button;
                    local v107 = u28.Busy[Id] and "..." or (v104[Id] and "Add again" or "Add");
                    local v108 = v104[Id] and "Ghost" or "Primary";

                    if Button.Label.Text ~= v107 then
                        Kit.setButtonText(Button, v107);
                    end;

                    if Button:GetAttribute("Style") ~= v108 then
                        Kit.setStyle(Button, v108);
                    end;

                    Kit.setEnabled(v106.Button, not v105);
                end;

                if i % u27 == 0 then
                    task.wait();
                end;
            end;
        end);
    end;

    local function search() -- Line: 375
        -- upvalues: u28 (copy), SongGroups (ref), u29 (copy), u47 (copy), u46 (copy)
        u28.Show = nil;

        if SongGroups.Fold(u28.Query) ~= "" then
            u28.Show = {};

            for _, v in SongGroups.Groups(u29, {
                Query = u28.Query
            }) do
                for _, v2 in v.Songs do
                    u28.Show[v2.Id] = true;
                end;
            end;
        end;

        for i, v in u28.Rows do
            v.Frame.Visible = u28.Show == nil and true or u28.Show[i] == true;
        end;

        local v109;

        if u28.Show == nil then
            v109 = false;
        else
            v109 = next(u28.Show) == nil;
        end;

        u47.Visible = v109;
        u46.CanvasPosition = Vector2.zero;
    end;

    function u34.OnLayout(p110, p111) -- Line: 393
        -- upvalues: Kit (copy), u28 (copy), UserInputService (ref), u32 (ref), u35 (copy), u44 (copy), u36 (copy), u42 (copy), u45 (copy), u46 (copy), fitRow (copy)
        local v112 = Kit.MinTouch or 0;
        local math_max_ret = math.max(44, v112);
        u28.RowH = math.max(54, v112 + 10);
        u28.QueueW = p110;
        u28.BookW = p110;

        if p110 < 620 then
            local v113 = UserInputService.TouchEnabled and (u28.Typing == true and true or u32.Text ~= "");
            local math_clamp_ret = math.clamp(p111 * 0.42, 150, 340);
            local math_floor_ret = math.floor(math_clamp_ret);
            u35.Visible = not v113;
            local Vector2_zero = Vector2.zero;
            local UDim2_new_ret = UDim2.new();
            local UDim2_new_ret2 = UDim2.new(1, 0, 0, math_floor_ret);
            u35.AnchorPoint = Vector2_zero;
            u35.Position = UDim2_new_ret;
            u35.Size = UDim2_new_ret2;
            local v114 = v113 and 0 or math_floor_ret + 10;
            local UDim2_fromOffset_ret = UDim2.fromOffset(0, v114);
            local UDim2_new_ret3 = UDim2.new(1, 0, 1, -v114);
            u44.Position = UDim2_fromOffset_ret;
            u44.Size = UDim2_new_ret3;
        else
            local math_floor_ret = math.floor(p110 * 0.45);
            u28.QueueW = math_floor_ret;
            u28.BookW = p110 - math_floor_ret - 10;
            u35.Visible = true;
            local Vector2_new_ret = Vector2.new(1, 0);
            local UDim2_fromScale_ret = UDim2.fromScale(1, 0);
            local UDim2_new_ret = UDim2.new(0, math_floor_ret, 1, 0);
            u35.AnchorPoint = Vector2_new_ret;
            u35.Position = UDim2_fromScale_ret;
            u35.Size = UDim2_new_ret;
            local UDim2_new_ret2 = UDim2.new();
            local UDim2_new_ret3 = UDim2.new(1, -(math_floor_ret + 10), 1, 0);
            u44.Position = UDim2_new_ret2;
            u44.Size = UDim2_new_ret3;
        end;

        local math_max_ret2 = math.max(40, v112);
        u36.Size = UDim2.new(1, -(math.max(100, v112) + 30), 0, math_max_ret2);
        local UDim2_fromOffset_ret = UDim2.fromOffset(8, math_max_ret2 + 12);
        local UDim2_new_ret = UDim2.new(1, -12, 1, -(math_max_ret2 + 18));
        u42.Position = UDim2_fromOffset_ret;
        u42.Size = UDim2_new_ret;
        local UDim2_new_ret2 = UDim2.new(1, 0, 0, math_max_ret);
        local math_max_ret3 = math.max(17, Kit.MinBody or 0);
        u32.Size = UDim2_new_ret2;
        u32.TextSize = math_max_ret3;
        u45.Position = UDim2.new(1, -4, 0, math_max_ret / 2);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(0, math_max_ret + 6);
        local UDim2_new_ret3 = UDim2.new(1, 0, 1, -(math_max_ret + 6));
        u46.Position = UDim2_fromOffset_ret2;
        u46.Size = UDim2_new_ret3;

        for _, v in { u28.Rows, u28.Lines } do
            for _, v2 in v do
                fitRow(v2);
            end;
        end;
    end;

    u34.Relayout();
    local u115 = 0;
    u32:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 429
        -- upvalues: u45 (copy), u32 (ref), u115 (ref), u28 (copy), search (copy), u34 (ref)
        u45.Visible = u32.Text ~= "";
        u115 = u115 + 1;
        local u116 = u115;
        task.delay(0.15, function() -- Line: 433
            -- upvalues: u116 (copy), u115 (ref), u28 (ref), u32 (ref), search (ref), u34 (ref)
            if u116 == u115 and u28.Query ~= u32.Text then
                u28.Query = u32.Text;
                search();
                u34.Relayout();
            end;
        end);
    end);
    u32.Focused:Connect(function() -- Line: 441
        -- upvalues: u28 (copy), u34 (ref)
        u28.Typing = true;
        u34.Relayout();
    end);
    u32.FocusLost:Connect(function() -- Line: 445
        -- upvalues: u32 (ref), u28 (copy), u34 (ref)
        task.delay(0.35, function() -- Line: 446
            -- upvalues: u32 (ref), u28 (ref), u34 (ref)
            if not u32:IsFocused() then
                u28.Typing = false;
                u34.Relayout();
            end;
        end);
    end);

    function u28.Opened() -- Line: 454
        -- upvalues: u28 (copy), u29 (copy), makeRow (copy), u46 (copy), fitRow (copy), queuedNow (copy), Kit (copy), u27 (copy), u34 (ref)
        if not u28.Made then
            u28.Made = true;
            task.spawn(function() -- Line: 359
                -- upvalues: u29 (ref), makeRow (ref), u46 (ref), u28 (ref), fitRow (ref), queuedNow (ref), Kit (ref), u27 (ref)
                for i, v in u29 do
                    local v117 = makeRow(u46, i, "Add", 96, v.Art, function() -- Line: 361
                        -- upvalues: u28 (ref), v (copy)
                        u28.Add(v.Id);
                    end);
                    v117.Title.Text = v.Title;
                    fitRow(v117);
                    v117.Frame.Visible = u28.Show == nil and true or u28.Show[v.Id] == true;
                    u28.Rows[v.Id] = v117;
                    local Id = v.Id;
                    local v118, v119 = queuedNow();
                    local v120 = u28.Rows[Id];

                    if v120 then
                        local Button = v120.Button;
                        local v121 = u28.Busy[Id] and "..." or (v118[Id] and "Add again" or "Add");
                        local v122 = v118[Id] and "Ghost" or "Primary";

                        if Button.Label.Text ~= v121 then
                            Kit.setButtonText(Button, v121);
                        end;

                        if Button:GetAttribute("Style") ~= v122 then
                            Kit.setStyle(Button, v122);
                        end;

                        Kit.setEnabled(v120.Button, not v119);
                    end;

                    if i % u27 == 0 then
                        task.wait();
                    end;
                end;
            end);
        end;

        u28.Draw();
        local v123 = u28;
        v123.Look = v123.Look + 1;
        local Look = u28.Look;
        task.spawn(function() -- Line: 459
            -- upvalues: Look (copy), u28 (ref), u34 (ref)
            while Look == u28.Look and u34.IsOpen() do
                u28.Pull();
                task.wait(5);
            end;
        end);
    end;

    State.PhaseChanged:Connect(function() -- Line: 467
        -- upvalues: u34 (ref), u28 (copy)
        if u34.IsOpen() then
            task.spawn(u28.Pull);
        end;
    end);
    local u124 = Kit.button({
        Name = "SongQueueButton",
        Text = "Song Queue",
        Glyph = "notes",
        Style = "Secondary",
        TextSize = 15,
        Z = 3,
        Size = UDim2.fromOffset(148, 44),
        Parent = u25.Layers.HUDSide,

        OnClick = function() -- Line: 474, Name: OnClick
            -- upvalues: u25 (copy)
            u25.Toggle("SongQueue");
        end
    });
    u124.Visible = false;
    local TopBar = u25.Screens.TopBar;
    local u125;

    if TopBar then
        u125 = TopBar.CoinBag;
    else
        u125 = TopBar;
    end;

    local function link() -- Line: 482
        -- upvalues: TopBar (copy), u124 (copy), Kit (copy)
        local v126 = TopBar and TopBar.Buttons and TopBar.Buttons.Band;

        if not v126 then
            return;
        end;

        local v127 = u124.Visible and not Kit.BottomPanelUp and v126.Visible;
        local v128;

        if v127 then
            v128 = v126;
        else
            v128 = nil;
        end;

        u124.NextSelectionDown = v128;

        if v127 then
            v126.NextSelectionUp = u124;

            return;
        end;

        if v126.NextSelectionUp == u124 then
            v126.NextSelectionUp = nil;
        end;
    end;

    local function chatBox() -- Line: 496
        -- upvalues: TextChatService (ref), StarterGui (ref), Kit (copy), u25 (copy)
        local u129 = nil;
        pcall(function() -- Line: 498
            -- upvalues: TextChatService (ref), StarterGui (ref), Kit (ref), u25 (ref), u129 (ref)
            local v130 = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration");

            if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService and (StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat) and (v130 and (v130.Enabled and (v130.AbsoluteSize.X > 1 and v130.AbsoluteSize.Y > 1)))) then
                local math_max_ret = math.max(0.01, Kit.Scale or 1);
                local v131 = v130.AbsolutePosition - u25.Root.AbsolutePosition;
                u129 = {
                    X = v131.X / math_max_ret,
                    Y = v131.Y / math_max_ret,
                    W = v130.AbsoluteSize.X / math_max_ret,
                    H = v130.AbsoluteSize.Y / math_max_ret
                };
            end;
        end);

        return u129;
    end;

    function u28.Place() -- Line: 508
        -- upvalues: u124 (copy), u28 (copy), u25 (copy), TopBar (copy), Kit (copy), u24 (ref), u125 (copy), TextChatService (ref), StarterGui (ref)
        u124.Visible = u28.Own and not u25.Playing;

        if not u124.Visible then
            local v132 = TopBar and TopBar.Buttons and TopBar.Buttons.Band;

            if not v132 then
                return;
            end;

            local v133 = u124.Visible and not Kit.BottomPanelUp and v132.Visible;
            local v134;

            if v133 then
                v134 = v132;
            else
                v134 = nil;
            end;

            u124.NextSelectionDown = v134;

            if v133 then
                v132.NextSelectionUp = u124;

                return;
            end;

            if v132.NextSelectionUp == u124 then
                v132.NextSelectionUp = nil;
            end;

            return;
        end;

        local Place = u24.Place;
        local v135 = {
            Narrow = Kit.Narrow == true,
            BaseX = Kit.Base.X,
            BaseY = Kit.Base.Y,
            Left = Kit.TopbarLeft or 0,
            Right = Kit.TopbarRight or 0,
            Bottom = Kit.TopbarBottom or 0,
            Touch = Kit.MinTouch
        };
        local v136;

        if u125 and u125.Visible then
            v136 = u125.AbsoluteSize.X / math.max(0.01, Kit.Scale or 1);
        else
            v136 = nil;
        end;

        v135.Bag = v136;
        v135.Admin = u25.Layers.HUDSide:FindFirstChild("Admin") ~= nil;
        local u137 = nil;
        pcall(function() -- Line: 498
            -- upvalues: TextChatService (ref), StarterGui (ref), Kit (ref), u25 (ref), u137 (ref)
            local v138 = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration");

            if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService and (StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat) and (v138 and (v138.Enabled and (v138.AbsoluteSize.X > 1 and v138.AbsoluteSize.Y > 1)))) then
                local math_max_ret = math.max(0.01, Kit.Scale or 1);
                local v139 = v138.AbsolutePosition - u25.Root.AbsolutePosition;
                u137 = {
                    X = v139.X / math_max_ret,
                    Y = v139.Y / math_max_ret,
                    W = v138.AbsoluteSize.X / math_max_ret,
                    H = v138.AbsoluteSize.Y / math_max_ret
                };
            end;
        end);
        v135.Chat = u137;
        local v140, v141 = Place(v135);
        u124.Position = UDim2.fromOffset(v140, v141);
        local v142 = TopBar and TopBar.Buttons and TopBar.Buttons.Band;

        if not v142 then
            return;
        end;

        local v143 = u124.Visible and not Kit.BottomPanelUp and v142.Visible;
        local v144;

        if v143 then
            v144 = v142;
        else
            v144 = nil;
        end;

        u124.NextSelectionDown = v144;

        if v143 then
            v142.NextSelectionUp = u124;

            return;
        end;

        if v142.NextSelectionUp == u124 then
            v142.NextSelectionUp = nil;
        end;
    end;

    Kit.Resized:Connect(u28.Place);
    Kit.LanesChanged:Connect(u28.Place);
    Kit.BottomPanelChanged:Connect(link);
    local v145 = TopBar and TopBar.Buttons and TopBar.Buttons.Band;

    if v145 then
        v145:GetPropertyChangedSignal("Visible"):Connect(link);
    end;

    u25.Layers.HUDSide.ChildAdded:Connect(function(p146) -- Line: 529
        -- upvalues: u28 (copy)
        if p146.Name == "Admin" then
            u28.Place();
        end;
    end);

    if u125 then
        for _, v in { "Visible", "Position", "AbsoluteSize" } do
            u125:GetPropertyChangedSignal(v):Connect(u28.Place);
        end;
    end;

    function u28.SetOwn(p147) -- Line: 540
        -- upvalues: u28 (copy), u34 (ref)
        u28.Own = p147;

        if not p147 and u34.IsOpen() then
            u34.Close();
        end;

        u28.Place();
    end;

    function u28.Dev() -- Line: 547
        -- upvalues: u28 (copy), u124 (copy), u34 (ref), u29 (copy), u35 (copy)
        local v148 = 0;
        local v149 = 0;

        for _, v in u28.Rows do
            v148 = v148 + 1;
            v149 = v149 + (v.Frame.Visible and 1 or 0);
        end;

        return {
            Own = u28.Own,
            Button = u124.Visible,
            At = { u124.Position.X.Offset, u124.Position.Y.Offset },
            Open = u34.IsOpen(),
            State = u28.State,
            Book = #u29,
            Made = v148,
            Shown = v149,
            Query = u28.Query,
            UpNext = u35.Visible
        };
    end;

    return u28;
end;

local u150 = nil;

function u24.Start(u151, u152) -- Line: 561
    -- upvalues: Players (copy), PrivateServer (copy), u150 (ref), build (copy)
    local LocalPlayer = Players.LocalPlayer;

    if not LocalPlayer or u152.Mock then
        return;
    end;

    local function check() -- Line: 566
        -- upvalues: LocalPlayer (copy), PrivateServer (ref), u150 (ref), build (ref), u151 (copy), u152 (copy)
        local v153 = LocalPlayer:GetAttribute(PrivateServer.ATTRIBUTE) == true;

        if v153 and not u150 then
            u150 = build(u151, u152);
        end;

        if u150 then
            u150.SetOwn(v153);
        end;
    end;

    LocalPlayer:GetAttributeChangedSignal(PrivateServer.ATTRIBUTE):Connect(check);
    local v154 = LocalPlayer:GetAttribute(PrivateServer.ATTRIBUTE) == true;

    if v154 and not u150 then
        u150 = build(u151, u152);
    end;

    if u150 then
        u150.SetOwn(v154);
    end;
end;

function u24.OnGameplay() -- Line: 579
    -- upvalues: u150 (ref)
    if u150 then
        u150.Place();
    end;
end;

function u24.DevState() -- Line: 586
    -- upvalues: u150 (ref)
    return not u150 and {
        Own = false
    } or u150.Dev();
end;

return u24;