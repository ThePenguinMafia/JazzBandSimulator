-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Progression = require(Shared.Progression);
local AwardRules = require(Shared.AwardRules);
local AvatarPreview = require(script.Parent:WaitForChild("AvatarPreview"));
local TitlePlate = require(script.Parent.Parent:WaitForChild("Gameplay"):WaitForChild("TitlePlate"));
local u1 = {};

function u1.Start(u2, p3) -- Line: 27
    -- upvalues: AvatarPreview (copy), Progression (copy), Players (copy), TitlePlate (copy), AwardRules (copy), RunService (copy), u1 (copy)
    local Kit = u2.Kit;
    local State = p3.State;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local u4 = {
        Running = false,
        NotBefore = 0,
        Live = nil,
        Queue = {}
    };

    local function busy() -- Line: 33
        -- upvalues: u2 (copy), u4 (copy), State (copy)
        if u2.Playing or (os.clock() < u4.NotBefore or os.clock() < (u2.HoldToastsUntil or 0)) then
            return true;
        end;

        local v5 = State.Phase();

        if (v5 == "Performing" or v5 == "Applause") and State.MyChair() ~= nil or (v5 == "EncoreIntro" or v5 == "EncoreOutro") then
            return true;
        end;

        local Results = u2.Windows.Results;

        if Results and Results.IsOpen() then
            return true;
        end;

        local Toasts = u2.Screens.Toasts;
        local v6;

        if Toasts then
            v6 = Toasts.Award;
        else
            v6 = Toasts;
        end;

        local v7 = not v6;

        if not v7 then
            if Toasts.ModalOpen == nil then
                v7 = false;
            else
                v7 = Toasts.ModalOpen();
            end;
        end;

        return v7;
    end;

    local function previewSpec(p8) -- Line: 52
        -- upvalues: State (copy), AvatarPreview (ref), Progression (ref), Players (ref)
        local u9 = State.Profile or {};
        local v10, v11 = AvatarPreview.Favourite(u9, State);
        local Family = p8.Event.Family;

        if Family and (Progression.FamilyChair[Family] and Progression.FamilyInstrument[Family]) then
            v10 = Progression.FamilyChair[Family];
            v11 = Progression.FamilyInstrument[Family];
        end;

        local u12 = {};

        for _, v in p8.Items do
            u12[v.Kind] = v;
        end;

        local function pick(p13) -- Line: 63
            -- upvalues: u12 (copy), u9 (copy), Progression (ref)
            local v14 = not u12[p13];

            if v14 then
                if type(u9.Equipped) == "table" then
                    v14 = u9.Equipped[p13];
                else
                    v14 = false;
                end;
            end;

            if v14 then
                v14 = Progression.CosmeticById[v14];
            end;

            local v15 = u12[p13];

            if not v15 then
                if v14 and v14.Kind == p13 then
                    return v14;
                end;

                v15 = nil;
            end;

            return v15;
        end;

        local v16 = not u12.Personality;

        if v16 then
            if type(u9.Equipped) == "table" then
                v16 = u9.Equipped.Personality;
            else
                v16 = false;
            end;
        end;

        if v16 then
            v16 = Progression.CosmeticById[v16];
        end;

        local Personality = u12.Personality;

        if Personality then
            v16 = Personality;
        elseif not v16 or v16.Kind ~= "Personality" then
            v16 = nil;
        end;

        local v17 = {
            Mode = u12.Dance and "Dance" or "Seated",
            Dance = u12.Dance,
            Chair = v10,
            Instrument = v11
        };
        local v18 = not u12.Outfit;

        if v18 then
            if type(u9.Equipped) == "table" then
                v18 = u9.Equipped.Outfit;
            else
                v18 = false;
            end;
        end;

        if v18 then
            v18 = Progression.CosmeticById[v18];
        end;

        local Outfit = u12.Outfit;

        if Outfit then
            v18 = Outfit;
        elseif not v18 or v18.Kind ~= "Outfit" then
            v18 = nil;
        end;

        v17.Outfit = v18;
        local v19 = not u12.Finish;

        if v19 then
            if type(u9.Equipped) == "table" then
                v19 = u9.Equipped.Finish;
            else
                v19 = false;
            end;
        end;

        if v19 then
            v19 = Progression.CosmeticById[v19];
        end;

        local Finish = u12.Finish;

        if Finish then
            v19 = Finish;
        elseif not v19 or v19.Kind ~= "Finish" then
            v19 = nil;
        end;

        v17.Finish = v19;
        local v20 = not u12.Stand;

        if v20 then
            if type(u9.Equipped) == "table" then
                v20 = u9.Equipped.Stand;
            else
                v20 = false;
            end;
        end;

        if v20 then
            v20 = Progression.CosmeticById[v20];
        end;

        local Stand = u12.Stand;

        if Stand then
            v20 = Stand;
        elseif not v20 or v20.Kind ~= "Stand" then
            v20 = nil;
        end;

        v17.Stand = v20;
        v17.ShowStand = u12.Stand ~= nil;

        if v16 then
            v16 = v16.Anim;
        end;

        v17.Anim = v16;
        v17.Play = u12.Personality ~= nil;
        v17.Name = not (u12.Title and Players.LocalPlayer) and "" or Players.LocalPlayer.DisplayName;
        v17.Title = u12.Title and (u12.Title.Name or "") or "";
        local v21;

        if u12.Title == nil then
            v21 = false;
        else
            v21 = State.HasPass("VIP");
        end;

        v17.VIP = v21;

        return v17, u12;
    end;

    local function drawStage(p22, u23, p24, p25) -- Line: 79
        -- upvalues: Kit (copy), Theme (copy), new (copy), AvatarPreview (ref), previewSpec (copy)
        local v26 = Kit.panel({
            Name = "Stage",
            Color = "PanelHi",
            Z = 91,
            StrokeTransparency = 0.3,
            Clip = true,
            Size = UDim2.fromOffset(p24, p25 - 20),
            Pos = UDim2.fromOffset(10, 10),
            Parent = p22,
            Radius = Theme.Radius.Small
        });
        Kit.sunburst(v26, 11, "AccentBright", 0.86, 91);
        local u27 = new("Frame", {
            Name = "View",
            BackgroundTransparency = 1,
            ZIndex = 92,
            Size = UDim2.fromScale(1, 1),
            Parent = v26
        });
        local success, result = pcall(function() -- Line: 83
            -- upvalues: AvatarPreview (ref), Kit (ref), u27 (copy), previewSpec (ref), u23 (copy)
            local v28 = AvatarPreview.new(Kit, u27, {
                Z = 92
            });
            v28.tagName.TextTruncate = Enum.TextTruncate.AtEnd;
            local v29, v30 = previewSpec(u23);
            v28.SetActive(true);
            v28.Show(v29);

            if v30.Finish and not v28.DevState().Prop then
                local table_clone_ret = table.clone(v29);
                table_clone_ret.Chair = "ALTO_LEAD";
                table_clone_ret.Instrument = "AltoSax";
                v28.Show(table_clone_ret);
            end;

            return v28;
        end);

        if success and result.DevState().Model then
            return result;
        end;

        if success then
            result.SetActive(false);
        else
            warn("[JBS] award preview:", result);
        end;

        u27.Visible = false;
        local v31 = Kit.icon("star", v26, 64, 93, "AccentBright");
        v31.AnchorPoint = Vector2.new(0.5, 0.5);
        v31.Position = UDim2.fromScale(0.5, 0.5);

        return nil;
    end;

    local function drawMedal(p32, p33) -- Line: 112
        -- upvalues: new (copy), Kit (copy)
        local v34 = new("Frame", {
            Name = "Medal",
            BorderSizePixel = 0,
            Rotation = 45,
            ZIndex = 92,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0, 50, 0.5, 0),
            Size = UDim2.fromOffset(46, 46),
            Paint = {
                BackgroundColor3 = "Gold"
            },
            Parent = p32
        }, { Kit.stroke("AccentBright", 2, 0) });
        local v35 = Kit.icon(p33, v34, 28, 93, "OnGold");
        v35.AnchorPoint = Vector2.new(0.5, 0.5);
        v35.Position = UDim2.fromScale(0.5, 0.5);
        v35.Rotation = -45;
    end;

    local function titleRow() -- Line: 125
        -- upvalues: TitlePlate (ref), Kit (copy)
        local v36 = TitlePlate.HeightFor((math.max(TitlePlate.TextSize, Kit.MinText))) * TitlePlate.Tallest;

        return math.ceil(v36) + 2;
    end;

    local function cardSize(p37) -- Line: 129
        -- upvalues: Kit (copy), TitlePlate (ref)
        local v38;

        if Kit.Narrow then
            v38 = math.clamp(Kit.Base.X - 154, 270, 300);
        else
            v38 = Kit.Compact and 320 or 360;
        end;

        if #p37.Items == 0 then
            return v38, 112;
        end;

        local v39 = #p37.Items * 40 + 60 + (p37.Cash > 0 and 22 or 0) + 20;

        for _, v in p37.Items do
            local v40;

            if v.Kind == "Title" then
                local v41 = TitlePlate.HeightFor((math.max(TitlePlate.TextSize, Kit.MinText))) * TitlePlate.Tallest;
                v40 = math.ceil(v41) + 2 - 20;
            else
                v40 = 0;
            end;

            v39 = v39 + v40;
        end;

        return v38, math.max(176, v39 + 20 + 4);
    end;

    local function draw(p42, p43, p44, p45) -- Line: 141
        -- upvalues: new (copy), Kit (copy), Theme (copy), AwardRules (ref), TitlePlate (ref), drawStage (copy), drawMedal (copy)
        local Event = p43.Event;
        local v46 = #p43.Items > 0;
        local v47 = new("TextButton", {
            Name = "Card",
            Text = "",
            AutoButtonColor = false,
            BorderSizePixel = 0,
            Selectable = false,
            ZIndex = 90,
            Position = UDim2.fromOffset(p44 + 30, 0),
            Size = UDim2.fromScale(1, 1),
            Paint = {
                BackgroundColor3 = "PanelLift"
            },
            Parent = p42
        }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("AccentBright", 2, 0), new("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(190, 190, 190))
            }) });
        local v48 = p44 < 320 and 122 or 136;
        local v49 = not v46 and 100 or v48 + 10 + 10;
        local u50 = new("Frame", {
            Name = "Texts",
            BackgroundTransparency = 1,
            ZIndex = 92,
            Position = UDim2.fromOffset(v49, 10),
            Size = UDim2.new(1, -v49 - 10, 1, -20),
            Parent = v47
        }, { Kit.list(Enum.FillDirection.Vertical, 2, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center) });
        local v51, v52 = AwardRules.Title(Event);
        local u53 = 0;

        local function line(p54, p55, p56, p57, p58, p59, p60) -- Line: 155
            -- upvalues: u53 (ref), Kit (ref), u50 (copy)
            u53 = u53 + 1;
            local v61 = Kit.text({
                Z = 92,
                Wrap = false,
                Truncate = true,
                Name = p54,
                Text = p55,
                Font = p56,
                Size = p57,
                Dim = UDim2.new(1, 0, 0, p58),
                Color = p59,
                Order = u53,
                Parent = u50
            });

            if p60 then
                Kit.scaleDown(v61, p60);
            end;

            return v61;
        end;

        line("Eyebrow", v51, "BodyBold", 14, 18, "Accent");
        line("Title", string.upper(v52), "Display", 22, v46 and 40 or 28, "AccentBright", 15);

        for _, v in p43.Items do
            local v62 = AwardRules.KindText[v.Kind] or v.Kind;

            if v.Kind == "Title" then
                u53 = u53 + 1;
                local v63 = {
                    Name = "Item",
                    BackgroundTransparency = 1,
                    ZIndex = 92
                };
                local UDim2_new = UDim2.new;
                local v64 = TitlePlate.HeightFor((math.max(TitlePlate.TextSize, Kit.MinText))) * TitlePlate.Tallest;
                v63.Size = UDim2_new(1, 0, 0, math.ceil(v64) + 2);
                v63.LayoutOrder = u53;
                v63.Parent = u50;
                local v65 = new("Frame", v63);
                local math_max_ret = math.max(TitlePlate.TextSize, Kit.MinText);
                local u66 = TitlePlate.Build(v65, v.Name, {
                    Align = "Left",
                    ZIndex = 92,
                    Even = true,
                    Height = TitlePlate.HeightFor(math_max_ret),
                    TextSize = math_max_ret,
                    MaxWidth = p44 - v49 - 10
                });

                function u66.OnFit() -- Line: 177
                    -- upvalues: u66 (copy)
                    local Frame = u66.Frame;
                    local UDim2_new2 = UDim2.new;
                    local v67 = (u66.Above() - u66.Below()) / 2 + 0.5;
                    Frame.Position = UDim2_new2(0, 0, 0.5, (math.floor(v67)));
                end;

                local Frame = u66.Frame;
                local UDim2_new2 = UDim2.new;
                local v68 = (u66.Above() - u66.Below()) / 2 + 0.5;
                Frame.Position = UDim2_new2(0, 0, 0.5, (math.floor(v68)));
            else
                line("Item", v.Name, "BodyBold", 17, 20, "Text", 13);
            end;

            if (tonumber(v.Price) or 0) > 0 then
                v62 = string.format("%s · ♪ %s", v62, Kit.Format.Number(v.Price));
            end;

            line("Kind", v62, "Body", 13, 18, "TextDim");
        end;

        if p43.Cash > 0 then
            line("Cash", string.format(v46 and "+%s ♪" or "+%s ♪ Jazz Cash", Kit.Format.Number(p43.Cash)), "BodyBold", 16, 20, "AccentBright");
        elseif not v46 then
            line("Text", "Your new rank in the club", "Body", 14, 20, "Text");
        end;

        local v69 = p43.Items[1];
        line("Link", v69 and ((tonumber(v69.Price) or 0) > 0 and "Wardrobe ›" or "Wear it ›") or "Open Profile ›", "BodyBold", 14, 18, "Accent");
        local v70 = nil;

        if v46 then
            v70 = drawStage(v47, p43, v48, p45);
        else
            drawMedal(v47, Event.Kind == "Rank" and "crown" or (Event.Milestone and "trophy" or "note"));
        end;

        return v47, v70;
    end;

    local function celebrate(p71) -- Line: 204
        -- upvalues: Kit (copy), new (copy), Theme (copy)
        if Kit.Reduced() then
            return;
        end;

        local u72 = new("Frame", {
            Name = "Shine",
            BorderSizePixel = 0,
            ZIndex = 97,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.new(1, 1, 1),
            Parent = p71
        }, { Kit.corner(Theme.Radius.Medium) });
        local v73 = new("UIGradient", {
            Rotation = 20,
            Offset = Vector2.new(-1, 0),
            Parent = u72
        });
        v73.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.4, 1),
            NumberSequenceKeypoint.new(0.5, 0.55),
            NumberSequenceKeypoint.new(0.6, 1),
            NumberSequenceKeypoint.new(1, 1)
        });
        Kit.tween(v73, Theme.Motion.Shine, {
            Offset = Vector2.new(1, 0)
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        task.delay(Theme.Motion.Shine + 0.05, function() -- Line: 217
            -- upvalues: u72 (copy)
            u72:Destroy();
        end);
        local v74 = Kit.pulse(p71, "AccentBright", 1.2);
        task.delay(3.2, v74);
    end;

    local function show(u75) -- Line: 225
        -- upvalues: cardSize (copy), busy (copy), u2 (copy), draw (copy), u4 (copy), Kit (copy), Theme (copy), celebrate (copy)
        local v76, v77 = cardSize(u75);
        local v78 = nil;

        while true do
            while busy() do
                if v78 then
                    v78.Holder:Destroy();
                    v78 = nil;
                end;

                task.wait(0.3);
            end;

            v78 = v78 or u2.Screens.Toasts.Award(v76, v77);

            if v78.Fits() then
                break;
            end;

            task.wait(0.25);
        end;

        local Holder = v78.Holder;
        local u79 = false;
        local u80 = false;
        local v81, v82 = draw(Holder, u75, v76, v77);
        u4.Live = {
            Card = u75,
            Preview = v82,
            Holder = Holder
        };
        v81.MouseEnter:Connect(function() -- Line: 246
            -- upvalues: u80 (ref)
            u80 = true;
        end);
        v81.MouseLeave:Connect(function() -- Line: 249
            -- upvalues: u80 (ref)
            u80 = false;
        end);
        v81.Activated:Connect(function() -- Line: 252
            -- upvalues: u79 (ref), Kit (ref), u75 (copy), u2 (ref)
            if u79 then
                return;
            end;

            u79 = true;
            Kit.sound("Click");
            local v83 = u75.Items[1];

            if v83 then
                u2.Open("Wardrobe", {
                    Item = v83.Id
                });

                return;
            end;

            u2.Open("Profile", {
                Tab = u75.Event.Kind == "Rank" and "Overview" or "Mastery"
            });
        end);
        Holder.Visible = true;
        Kit.tween(v81, Theme.Motion.CardFlip, {
            Position = UDim2.fromOffset(0, 0)
        }, Theme.Motion.EaseBack);
        celebrate(v81);
        Kit.sound((#u75.Items > 0 or (u75.Event.Kind == "Rank" or u75.Event.Milestone)) and "Mastery" or "LevelUp");
        local v84 = 0;
        local v85 = 0;

        while not (u79 or (v84 >= (#u4.Queue > 0 and 5 or (#u75.Items > 0 and 7 or 5)) or not Holder.Parent)) do
            local task_wait_ret = task.wait(0.1);
            local v86 = not busy() and v78.Fits();

            if v86 ~= Holder.Visible then
                Holder.Visible = v86;
            end;

            if v82 and v82.active ~= v86 then
                v82.SetActive(v86);
            end;

            if not v86 and v84 >= 3.5 then
                break;
            end;

            if v86 and (u80 and v85 < 8) then
                v85 = v85 + task_wait_ret;
            elseif v86 then
                v84 = v84 + task_wait_ret;
            end;
        end;

        if Holder.Parent and Holder.Visible then
            Kit.tween(v81, Theme.Motion.Close, {
                Position = UDim2.fromOffset(v76 + 30, 0)
            }, Theme.Motion.EaseOut, Enum.EasingDirection.In);
            task.wait(Theme.Motion.Close + 0.02);
        end;

        u4.Live = nil;

        if v82 then
            v82.SetActive(false);
        end;

        Holder:Destroy();
    end;

    local function run() -- Line: 301
        -- upvalues: u4 (copy), busy (copy), show (copy)
        if u4.Running then
            return;
        end;

        u4.Running = true;
        task.spawn(function() -- Line: 306
            -- upvalues: u4 (ref), busy (ref), show (ref)
            while #u4.Queue > 0 do
                while busy() do
                    task.wait(0.3);
                end;

                local table_remove_ret = table.remove(u4.Queue, 1);
                local success, result = pcall(show, table_remove_ret);

                if not success then
                    warn("[JBS] award card:", result);
                    local Live = u4.Live;
                    u4.Live = nil;

                    if Live then
                        if Live.Preview then
                            pcall(Live.Preview.SetActive, false);
                        end;

                        Live.Holder:Destroy();
                    end;
                end;

                task.wait(0.4);
            end;

            u4.Running = false;
        end);
    end;

    local function push(p87) -- Line: 330
        -- upvalues: AwardRules (ref), Kit (copy), u4 (copy), busy (copy), show (copy)
        for _, v in AwardRules.Cards(p87, Kit.Base.Y < 520 and 1 or nil) do
            table.insert(u4.Queue, v);
        end;

        while true do
            if #u4.Queue <= 8 then
                if u4.Running then
                    return;
                end;

                u4.Running = true;
                task.spawn(function() -- Line: 306
                    -- upvalues: u4 (ref), busy (ref), show (ref)
                    while #u4.Queue > 0 do
                        while busy() do
                            task.wait(0.3);
                        end;

                        local table_remove_ret = table.remove(u4.Queue, 1);
                        local success, result = pcall(show, table_remove_ret);

                        if not success then
                            warn("[JBS] award card:", result);
                            local Live = u4.Live;
                            u4.Live = nil;

                            if Live then
                                if Live.Preview then
                                    pcall(Live.Preview.SetActive, false);
                                end;

                                Live.Holder:Destroy();
                            end;
                        end;

                        task.wait(0.4);
                    end;

                    u4.Running = false;
                end);

                return;
            end;

            local v88 = #u4.Queue;

            for i, v in u4.Queue do
                if #v.Items == 0 and (v.Event.Kind == "Mastery" and not v.Event.Milestone) then
                    v88 = i;
                    break;
                end;
            end;

            table.remove(u4.Queue, v88);
        end;
    end;

    local u89 = nil;

    local function snapshot(p90) -- Line: 351
        local v91 = type(p90.Mastery) == "table" and (p90.Mastery or {}) or {};
        local v92 = {
            Reputation = tonumber(p90.Reputation) or 0
        };
        local v93 = {
            Families = type(v91.Families) == "table" and (table.clone(v91.Families) or {}) or {}
        };
        local v94;

        if type(v91.FamilyPaid) == "table" then
            v94 = table.clone(v91.FamilyPaid) or nil;
        else
            v94 = nil;
        end;

        v93.FamilyPaid = v94;
        v92.Mastery = v93;
        v92.Owned = type(p90.Owned) == "table" and (table.clone(p90.Owned) or {}) or {};

        return v92;
    end;

    local function onProfile(p95) -- Line: 362
        -- upvalues: u89 (ref), snapshot (copy), AwardRules (ref), State (copy), u4 (copy), push (copy)
        if type(p95) ~= "table" then
            return;
        end;

        local v96 = u89;
        local v97 = snapshot(p95);
        u89 = v97;

        if not v96 then
            return;
        end;

        local v98 = AwardRules.Diff(v96, v97, State.HasPass);

        if #v98 > 0 then
            local NotBefore = u4.NotBefore;
            local v99 = os.clock() + 1.2;
            u4.NotBefore = math.max(NotBefore, v99);
        end;

        for _, v in v98 do
            push(v);
        end;
    end;

    State.ProfileChanged:Connect(onProfile);
    onProfile(State.Profile);

    function u1.Rehearse(p100) -- Line: 386
        -- upvalues: RunService (ref), Progression (ref), AwardRules (ref), snapshot (copy), State (copy), push (copy), u4 (copy)
        if not RunService:IsStudio() then
            return false;
        end;

        local function gated(p101, p102) -- Line: 390
            -- upvalues: Progression (ref), AwardRules (ref)
            local v103 = {};

            for _, v in Progression.Cosmetics do
                if v[p101] == p102 and AwardRules.KindText[v.Kind] then
                    table.insert(v103, v);
                end;
            end;

            return v103;
        end;

        local function mastery(p104, p105) -- Line: 399
            -- upvalues: Progression (ref)
            return {
                Kind = "Mastery",
                Family = "Trumpet",
                Level = p104,
                From = p104 - 1,
                Cash = Progression.LevelCash(p104),
                Milestone = table.find(Progression.MasteryMilestones, p104) ~= nil,
                Items = p105
            };
        end;

        if type(p100) ~= "table" then
            local v106 = Progression.CosmeticById[p100];

            if v106 then
                local v107;

                if v106.Mastery then
                    v107 = mastery(v106.Mastery, { v106 });
                else
                    v107 = {
                        Kind = "Rank",
                        Name = v106.Rank or "Jazz Artist",
                        Items = { v106 }
                    };
                end;

                push(v107);
            elseif p100 == "mastery" then
                push((mastery(50, (gated("Mastery", 50)))));
            elseif p100 == "level" or p100 == nil then
                push((mastery(7, {})));
            elseif p100 == "rank" then
                push({
                    Kind = "Rank",
                    Name = "Rookie Performer",
                    Items = {}
                });
            elseif p100 == "dance" then
                push({
                    Kind = "Rank",
                    Name = "Jazz Artist",
                    Items = { Progression.CosmeticById.Dance_Lindy }
                });
            else
                push({
                    Kind = "Rank",
                    Name = tostring(p100),
                    Items = gated("Rank", p100)
                });
            end;

            return #u4.Queue;
        end;

        local v108 = snapshot(State.Profile or {});
        local v109 = snapshot(v108);
        v109.Reputation = tonumber(p100.Reputation) or v109.Reputation;

        for i, v in type(p100.Families) == "table" and (p100.Families or {}) or {} do
            v109.Mastery.Families[i] = v;

            if v109.Mastery.FamilyPaid then
                v109.Mastery.FamilyPaid[i] = Progression.Level(v);
            end;
        end;

        local v110 = AwardRules.Diff(v108, v109, State.HasPass);

        for _, v in v110 do
            push(v);
        end;

        return #v110;
    end;

    if RunService:IsStudio() and State.Notified then
        State.Notified:Connect(function(p111) -- Line: 436
            -- upvalues: u1 (ref)
            if p111.Kind == "AwardRehearse" then
                u1.Rehearse(p111.Arg);
            end;
        end);
    end;

    function u1.DevState() -- Line: 442
        -- upvalues: u4 (copy), busy (copy), AwardRules (ref)
        local Live = u4.Live;
        local v112 = {
            Waiting = #u4.Queue,
            Busy = busy(),
            Running = u4.Running,
            Card = Live and { AwardRules.Title(Live.Card.Event) },
            Items = Live and #Live.Card.Items or Live
        };
        local v113;

        if Live then
            v113 = Live.Holder.Visible;
        else
            v113 = Live;
        end;

        v112.Visible = v113;
        local v114 = Live and Live.Preview and Live.Preview.DevState();
        v112.Preview = v114;

        return v112;
    end;
end;

return u1;