-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Songs = require(Shared.Songs);
local Chairs = require(Shared.Chairs);
local Progression = require(Shared.Progression);
local Timing = require(Shared.Timing);
local FireWord = require(script.Parent:WaitForChild("FireWord"));
local u1 = {};
local u2 = { { "Perfect", "Perfect" }, { "Great", "Great" }, { "Good", "Good" }, { "Bad", "Bad" }, { "Miss", "Miss" } };
local u3 = {
    ["S+"] = "AccentBright",
    S = "AccentBright",
    A = "Success",
    B = "Text",
    C = "TextDim",
    D = "TextDim",
    F = "Danger"
};
local u4 = {
    MVP = {
        Icon = "trophy",
        Title = "Band MVP"
    },
    BandMVP = {
        Icon = "trophy",
        Title = "Band MVP"
    },
    BestTiming = {
        Icon = "target",
        Title = "Best Timing"
    },
    BestWrittenSolo = {
        Icon = "note",
        Title = "Best Written Solo"
    },
    BestImprov = {
        Icon = "spark",
        Title = "Best Improvised Solo"
    },
    PerfectPerformer = {
        Icon = "diamond",
        Title = "Perfect Performer"
    },
    RhythmMaster = {
        Icon = "drum",
        Title = "Rhythm Master"
    },
    SectionStar = {
        Icon = "star",
        Title = "Section Star"
    },
    MostImproved = {
        Icon = "chart",
        Title = "Most Improved"
    }
};

local function humanize(p5) -- Line: 52
    return string.gsub(tostring(p5), "(%l)(%u)", "%1 %2");
end;

function u1.Start(u6, u7) -- Line: 57
    -- upvalues: u2 (copy), Chairs (copy), Timing (copy), FireWord (copy), u3 (copy), u4 (copy), Progression (copy), Songs (copy), u1 (copy)
    local Kit = u6.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u7.State;
    local u8 = {};
    local u9 = u6.Window({
        Name = "Results",
        Title = "Results",
        Subtitle = "",
        NarrowMaxH = 760,
        AllowWhilePlaying = true,
        MaxSize = Vector2.new(1180, 660)
    });
    local Body = u9.Body;

    local function drawn(p10) -- Line: 69
        -- upvalues: Kit (copy)
        return math.max(p10, Kit.MinText);
    end;

    local function lineH(p11) -- Line: 72
        -- upvalues: Kit (copy)
        local v12 = math.max(p11, Kit.MinText) * 1.32;

        return math.ceil(v12);
    end;

    local function chainK(p13) -- Line: 76
        local v14 = 1;

        while p13 and not p13:IsA("LayerCollector") do
            local v15 = p13:FindFirstChildOfClass("UIScale");

            if v15 then
                v14 = v14 * v15.Scale;
            end;

            p13 = p13.Parent;
        end;

        return math.max(v14, 0.01);
    end;

    local function place(p16, p17, p18, p19, p20) -- Line: 87
        p16.Position = UDim2.fromOffset(math.floor(p17), (math.floor(p18)));
        p16.Size = UDim2.fromOffset(math.floor(p19), (math.floor(p20)));
    end;

    local u21 = new("Frame", {
        Name = "Mine",
        BackgroundTransparency = 1,
        ZIndex = 7,
        Size = UDim2.fromScale(1, 1),
        Parent = Body
    });
    local u22 = Kit.panel({
        Name = "Grade",
        Color = "PanelLift",
        Z = 8,
        Clip = true,
        Deco = true,
        Size = UDim2.fromOffset(150, 150),
        Parent = u21
    });
    u8.rays = Kit.sunburst(u22, 17, "Accent", 0.8, 8);
    u8.rays.Size = UDim2.fromScale(1.6, 1.6);
    u8.rays.AnchorPoint = Vector2.new(0.5, 0.5);
    u8.rays.Position = UDim2.fromScale(0.5, 0.72);
    u8.grade = Kit.text({
        Text = "A",
        Font = "Display",
        Size = 80,
        Color = "AccentBright",
        Z = 10,
        Wrap = false,
        X = Enum.TextXAlignment.Center,
        Parent = u22
    });
    u8.gradeScale = new("UIScale", {
        Parent = u8.grade
    });
    u8.acc = Kit.text({
        Text = "0.0%",
        Font = "MonoBold",
        Size = 20,
        Z = 10,
        Wrap = false,
        X = Enum.TextXAlignment.Center,
        Parent = u22
    });
    u8.song = Kit.text({
        Name = "Song",
        Text = "",
        Font = "Display",
        Size = 26,
        Z = 8,
        Color = "Accent",
        Parent = u21
    });
    Kit.scaleDown(u8.song, 14);
    u8.chair = Kit.text({
        Name = "Chair",
        Text = "",
        Font = "BodyMedium",
        Size = 15,
        Z = 8,
        Color = "TextDim",
        Truncate = true,
        Wrap = false,
        Parent = u21
    });
    u8.combo = Kit.text({
        Name = "Combo",
        Text = "",
        Font = "Mono",
        Size = 15,
        Z = 8,
        Color = "TextDim",
        Wrap = false,
        Parent = u21
    });
    u8.timing = Kit.text({
        Name = "Timing",
        Text = "",
        Font = "Mono",
        Size = 15,
        Z = 8,
        Color = "TextDim",
        Wrap = false,
        Parent = u21
    });
    u8.comboEm = 0;
    u8.timingEm = 0;
    u8.timingShortEm = 0;
    u8.timingFull = "";
    u8.timingShort = "";
    local u23 = new("Frame", {
        Name = "Chips",
        BackgroundTransparency = 1,
        ZIndex = 8,
        Parent = u21
    });
    u8.best = Kit.chip("★ NEW BEST", "Gold", {
        Height = 26,
        TextSize = 14,
        TextToken = "OnGold",
        Z = 9,
        Parent = u23
    });
    u8.part = Kit.chip("", "Secondary", {
        Name = "Partial",
        Height = 26,
        TextSize = 14,
        Z = 9,
        Parent = u23
    });
    u8.imp = Kit.chip("Improvised solo: Perfect!", "Secondary", {
        Name = "Improv",
        Height = 26,
        TextSize = 14,
        Z = 9,
        Parent = u23
    });
    u8.ens = Kit.chip("Ensemble 0%", "Secondary", {
        Height = 26,
        TextSize = 14,
        Z = 9,
        Parent = u23
    });
    local u24 = {
        u8.best,
        u8.part,
        u8.imp,
        u8.ens
    };

    local function flowChips() -- Line: 132
        -- upvalues: u23 (copy), u24 (copy), chainK (copy), u8 (copy)
        local Offset = u23.Size.X.Offset;
        local v25 = 0;

        for _, v in u24 do
            v.Visible = v:GetAttribute("On") == true;

            if v.Visible then
                local v26 = v.AbsoluteSize.X / chainK(v);
                local math_ceil_ret = math.ceil(v26);

                if v25 > 0 and Offset < v25 + math_ceil_ret then
                    v.Visible = false;
                else
                    local v27;

                    if u8.chipsRight then
                        v27 = Offset - v25 - math_ceil_ret;
                    else
                        v27 = v25;
                    end;

                    v.Position = UDim2.fromOffset(v27, 0);
                    v25 = v25 + (math_ceil_ret + 8);
                end;
            end;
        end;
    end;

    local u28 = nil;

    local function measureLines(p29) -- Line: 114
        -- upvalues: Kit (copy), u8 (copy)
        local function em(p30, p31) -- Line: 115
            -- upvalues: Kit (ref)
            return Kit.measure(p31, p30.FontFace, p30.TextSize).X / math.max(1, p30.TextSize);
        end;

        local combo = u8.combo;
        local v32 = Kit.measure(u8.combo.Text, combo.FontFace, combo.TextSize).X / math.max(1, combo.TextSize);
        local timing = u8.timing;
        local v33 = Kit.measure(u8.timingFull, timing.FontFace, timing.TextSize).X / math.max(1, timing.TextSize);
        local timing2 = u8.timing;
        local v34 = Kit.measure(u8.timingShort, timing2.FontFace, timing2.TextSize).X / math.max(1, timing2.TextSize);

        if u8.token ~= p29 then
            return false;
        end;

        u8.comboEm = v32;
        u8.timingEm = v33;
        u8.timingShortEm = v34;

        return true;
    end;

    for _, v in u24 do
        v:SetAttribute("On", false);
        v:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 150
            -- upvalues: flowChips (copy)
            task.defer(flowChips);
        end);
    end;

    u8.bars = {};

    local function cell(p35, p36) -- Line: 156
        -- upvalues: Kit (copy), u21 (copy), Theme (copy)
        local v37 = Kit.panel({
            Color = "PanelLift",
            Z = 8,
            StrokeTransparency = 0.6,
            Sheen = false,
            Clip = true,
            Name = p35,
            Size = UDim2.fromOffset(60, 50),
            Parent = u21,
            Radius = Theme.Radius.Small
        });

        return {
            Frame = v37,
            N = Kit.text({
                Name = "Value",
                Text = "0",
                Font = "MonoBold",
                Size = 20,
                Z = 10,
                Wrap = false,
                X = Enum.TextXAlignment.Center,
                Parent = v37
            }),
            L = Kit.text({
                Name = "Label",
                Font = "BodyMedium",
                Size = 13,
                Color = "TextDim",
                Z = 10,
                Wrap = false,
                Text = p36,
                X = Enum.TextXAlignment.Center,
                Parent = v37
            })
        };
    end;

    local function placeCell(p38, p39, p40, p41, p42, p43) -- Line: 164
        -- upvalues: Kit (copy)
        local Frame = p38.Frame;
        Frame.Position = UDim2.fromOffset(math.floor(p39), (math.floor(p40)));
        Frame.Size = UDim2.fromOffset(math.floor(p41), (math.floor(p42)));

        if p38.N:GetAttribute("DesignTextSize") ~= p43 then
            Kit.minText(p38.N, p43);
        end;

        local v44 = math.max(p43, Kit.MinText) * 1.32;
        local math_ceil_ret = math.ceil(v44);
        local v45 = math.max(13, Kit.MinText) * 1.32;
        local math_ceil_ret2 = math.ceil(v45);
        local math_floor_ret = math.floor((p42 - math_ceil_ret - math_ceil_ret2) / 2);
        local math_max_ret = math.max(0, math_floor_ret);
        local N = p38.N;
        N.Position = UDim2.fromOffset(0, (math.floor(math_max_ret)));
        N.Size = UDim2.fromOffset(math.floor(p41), (math.floor(math_ceil_ret)));
        local L = p38.L;
        L.Position = UDim2.fromOffset(0, (math.floor(math_max_ret + math_ceil_ret)));
        L.Size = UDim2.fromOffset(math.floor(p41), (math.floor(math_ceil_ret2)));
    end;

    for i, v in u2 do
        local v46 = cell("Judge" .. i, v[1]);
        v46.Fill = new("Frame", {
            Name = "Share",
            BorderSizePixel = 0,
            ZIndex = 9,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(0, 0, 0, 4),
            BackgroundColor3 = Theme.Judgement[v[2]],
            Parent = v46.Frame
        });
        v46.Weight = #v[1] + 3;
        u8.bars[i] = v46;
    end;

    u8.pay = { cell("Cash", "Jazz Cash"), cell("XP", "Mastery"), (cell("Rep", "Reputation")) };

    for i, v in { "AccentBright", "Success", "Success" } do
        Kit.paint(u8.pay[i].N, "TextColor3", v);
    end;

    u8.payLines = {};

    local function fitPayLine(p47) -- Line: 193
        -- upvalues: u8 (copy)
        local v48 = "Jazz Cash";

        for _, v in u8.payLines do
            if v.W <= p47 then
                v48 = v.Text;
                break;
            end;
        end;

        u8.pay[1].L.Text = v48;
    end;

    u8.mastery = Kit.panel({
        Name = "Mastery",
        Color = "PanelLift",
        Z = 8,
        StrokeTransparency = 0.5,
        Size = UDim2.fromOffset(100, 80),
        Parent = u21,
        Radius = Theme.Radius.Medium
    });
    u8.mLevel = Kit.text({
        Name = "Level",
        Text = "",
        Font = "BodyBold",
        Size = 15,
        Z = 9,
        Truncate = true,
        Wrap = false,
        Parent = u8.mastery
    });
    u8.mXP = Kit.text({
        Name = "XP",
        Text = "",
        Font = "Mono",
        Size = 14,
        Color = "TextDim",
        Z = 9,
        Wrap = false,
        X = Enum.TextXAlignment.Right,
        Parent = u8.mastery
    });
    u8.mUp = Kit.chip("LEVEL UP!", "Gold", {
        Height = 24,
        TextSize = 14,
        TextToken = "OnGold",
        Z = 10,
        Anchor = Vector2.new(1, 0.5),
        Parent = u8.mastery
    });
    u8.mUp.Visible = false;
    u8.mUpScale = new("UIScale", {
        Parent = u8.mUp
    });
    u8.mUp:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 211
        -- upvalues: u8 (copy)
        u8.mXP.Visible = not u8.mUp.Visible;
    end);
    local u49 = new("Frame", {
        Name = "Track",
        BorderSizePixel = 0,
        ZIndex = 9,
        Paint = {
            BackgroundColor3 = "PanelHi"
        },
        Parent = u8.mastery
    }, { Kit.corner(Theme.Radius.Pill) });
    u8.mFill = new("Frame", {
        Name = "Fill",
        BorderSizePixel = 0,
        ZIndex = 10,
        Size = UDim2.fromScale(0, 1),
        Paint = {
            BackgroundColor3 = "Accent"
        },
        Parent = u49
    }, { Kit.corner(Theme.Radius.Pill) });
    u8.mRank = Kit.text({
        Name = "Rank",
        Text = "",
        Size = 15,
        Z = 9,
        Rich = true,
        Truncate = true,
        Wrap = false,
        Parent = u8.mastery
    });
    u8.nextGoal = Kit.panel({
        Name = "NextGoal",
        Color = "PanelHi",
        Z = 8,
        StrokeTransparency = 0,
        Sheen = false,
        Size = UDim2.fromOffset(100, 40),
        Parent = u21,
        Radius = Theme.Radius.Small
    });
    local v50 = u8.nextGoal:FindFirstChildOfClass("UIStroke");

    if v50 then
        Kit.paint(v50, "Color", "AccentBright");
    end;

    u8.nextGoalText = Kit.text({
        Name = "Text",
        Text = "",
        Size = 15,
        Rich = true,
        Z = 9,
        Truncate = true,
        Dim = UDim2.new(1, -20, 1, -8),
        Pos = UDim2.fromOffset(10, 4),
        Parent = u8.nextGoal
    });
    u8.nextGoal.Visible = false;
    u8.heads = {};

    for _, v in { "JUDGEMENTS", "REWARDS", "MASTERY" } do
        table.insert(u8.heads, Kit.text({
            Name = "Head",
            Font = "Display",
            Size = 16,
            Color = "Accent",
            Z = 8,
            Wrap = false,
            Text = v,
            Parent = u21
        }));
    end;

    local function layoutMine(u51, p52) -- Line: 236
        -- upvalues: Kit (copy), u8 (copy), u22 (copy), u23 (copy), flowChips (copy), placeCell (copy), u49 (copy)
        local v53 = p52 >= 440;
        local u54 = p52 < 310;
        local u55 = v53 and 150 or (u54 and 78 or 112);
        local v56 = u55 + 14;
        local v57 = u51 - u55 - 14;
        local u58 = v57 >= 380;
        local v59 = v53 and 26 or 19;
        local u60;

        if u58 then
            local v61 = math.max(v59, Kit.MinText) * 1.32;
            u60 = math.ceil(v61);
        else
            local v62 = math.max(16, Kit.MinText) * 1.32;
            u60 = 2 * math.ceil(v62);
        end;

        local v63 = math.max(15, Kit.MinText) * 1.32;
        local math_ceil_ret = math.ceil(v63);
        local v64 = math.ceil(u8.comboEm * u8.combo.TextSize) + 2;
        local v65 = math.ceil(u8.timingEm * u8.timing.TextSize) + 2;
        local v66 = v64 + 8 + v65 <= v57;
        local v67;

        if v66 or v65 <= v57 then
            v67 = u8.timingFull;
        else
            v67 = u8.timingShort;
        end;

        u8.timing.Text = v67;
        local u68;

        if v66 then
            local v69 = math.max(15, Kit.MinText) * 1.32;
            u68 = math.ceil(v69);
        else
            local v70 = math.max(15, Kit.MinText) * 1.32;
            u68 = 2 * math.ceil(v70);
        end;

        local u71;

        if u58 then
            u71 = math.max(math_ceil_ret, 26);
        else
            u71 = math_ceil_ret;
        end;

        local u72;

        if u54 then
            local v73 = math.max(17, Kit.MinText) * 1.32;
            local math_ceil_ret2 = math.ceil(v73);
            local v74 = math.max(13, Kit.MinText) * 1.32;
            u72 = math_ceil_ret2 + math.ceil(v74) + 2;
        else
            local v75 = math.max(20, Kit.MinText) * 1.32;
            local math_ceil_ret2 = math.ceil(v75);
            local v76 = math.max(13, Kit.MinText) * 1.32;
            u72 = math_ceil_ret2 + math.ceil(v76) + 12;
        end;

        local v77 = math.max(15, Kit.MinText) * 1.32;
        local math_ceil_ret2 = math.ceil(v77);
        local v78 = math.max(15, Kit.MinText) * 1.32;
        local math_ceil_ret3 = math.ceil(v78);
        local v79 = math.max(15, Kit.MinText) * 1.32;
        local u80 = 2 * math.ceil(v79) + 10;
        local u81 = {
            Chips = true,
            Combo = true,
            Heads = not u54,
            Rank = not u54,
            Goal = u8.hasGoal == true
        };
        local u82 = nil;
        local u83 = nil;
        local u84 = nil;

        local function sum(p85) -- Line: 255
            -- upvalues: u60 (copy), u71 (copy), u81 (copy), u68 (copy), u58 (copy), u82 (ref), u55 (copy), u83 (ref), u54 (copy), math_ceil_ret2 (copy), math_ceil_ret3 (copy), u84 (ref), u72 (copy), u80 (copy)
            local v86 = u60 + u71 + 2 + (not u81.Combo and 0 or u68 + 2);

            if not u58 and u81.Chips then
                v86 = v86 + 30;
            end;

            u82 = math.max(u55, v86);
            local v87;

            if u54 then
                v87 = math_ceil_ret2 + 10;
            else
                v87 = math_ceil_ret2 + 10 + 22 + (not u81.Rank and 0 or math_ceil_ret3 + 5);
            end;

            u83 = v87;
            u84 = u82 + 2 * u72 + u83 + 3 * p85;

            if u81.Heads then
                u84 = u84 + 72;
            end;

            if u81.Goal then
                u84 = u84 + (u80 + p85);
            end;

            return u84;
        end;

        local v88 = u54 and 4 or 8;

        for _, v in { "Heads", "Rank", "Chips", "Combo", "Goal" } do
            if sum(v88) <= p52 then
                break;
            end;

            if not (u58 and (v == "Chips" or v == "Combo" and v66)) then
                u81[v] = false;
            end;
        end;

        for _, v in { "Combo", "Chips", "Rank", "Heads" } do
            if not (u81[v] or u54 and (v == "Rank" or v == "Heads")) then
                u81[v] = true;
                u81[v] = sum(v88) <= p52;
            end;
        end;

        sum(v88);
        local math_clamp_ret = math.clamp(v88 + (p52 - u84) / 5, v88, 20);
        local v89 = u22;
        v89.Position = UDim2.fromOffset(0, 0);
        v89.Size = UDim2.fromOffset(math.floor(u55), (math.floor(u55)));
        local v90 = u22:FindFirstChild("Deco" .. 1);

        if v90 then
            v90.Visible = not u54;
        end;

        local v91 = u22:FindFirstChild("Deco" .. 2);

        if v91 then
            v91.Visible = not u54;
        end;

        local v92 = u22:FindFirstChild("Deco" .. 3);

        if v92 then
            v92.Visible = not u54;
        end;

        local v93 = u22:FindFirstChild("Deco" .. 4);

        if v93 then
            v93.Visible = not u54;
        end;

        local v94 = math.max(u54 and 15 or 20, Kit.MinText) * 1.32;
        local math_ceil_ret4 = math.ceil(v94);
        Kit.minText(u8.grade, v53 and 84 or (u54 and 40 or 60));
        Kit.minText(u8.acc, u54 and 15 or 20);
        local acc = u8.acc;
        acc.Position = UDim2.fromOffset(0, (math.floor(u55 - math_ceil_ret4 - (u54 and 3 or 8))));
        acc.Size = UDim2.fromOffset(math.floor(u55), (math.floor(math_ceil_ret4)));
        local grade = u8.grade;
        grade.Position = UDim2.fromOffset(0, (math.floor(u54 and 2 or 8)));
        grade.Size = UDim2.fromOffset(math.floor(u55), (math.floor(u55 - math_ceil_ret4 - (u54 and 5 or 16))));

        if u8.song:GetAttribute("DesignTextSize") ~= v59 then
            Kit.minText(u8.song, v59);
        end;

        local v95 = not u58 and 0 or math.floor(v57 * 0.46);
        local v96;

        if u58 then
            local math_floor_ret = math.floor((u82 - u60 - u71 - u68 - 4) / 2);
            v96 = math.max(0, math_floor_ret);
        else
            v96 = 0;
        end;

        local song = u8.song;
        song.Position = UDim2.fromOffset(math.floor(v56), (math.floor(v96)));
        song.Size = UDim2.fromOffset(math.floor(v57), (math.floor(u60)));
        local chair = u8.chair;
        chair.Position = UDim2.fromOffset(math.floor(v56), (math.floor(v96 + u60 + 2 + (u71 - math_ceil_ret) / 2)));
        chair.Size = UDim2.fromOffset(math.floor(v57 - v95), (math.floor(math_ceil_ret)));
        local timing = u8.timing;
        local Combo = u81.Combo;
        local Chips = u81.Chips;
        u8.combo.Visible = u81.Combo;
        timing.Visible = Combo;
        u23.Visible = Chips;
        u8.chipsRight = u58;
        local v97 = v96 + u60 + u71 + 4;
        local combo = u8.combo;
        local v98;

        if v66 then
            v98 = v64;
        else
            v98 = v57;
        end;

        local v99 = math.max(15, Kit.MinText) * 1.32;
        local math_ceil_ret5 = math.ceil(v99);
        combo.Position = UDim2.fromOffset(math.floor(v56), (math.floor(v97)));
        combo.Size = UDim2.fromOffset(math.floor(v98), (math.floor(math_ceil_ret5)));

        if v66 then
            local timing2 = u8.timing;
            local v100 = math.max(15, Kit.MinText) * 1.32;
            local math_ceil_ret6 = math.ceil(v100);
            timing2.Position = UDim2.fromOffset(math.floor(v56 + v64 + 8), (math.floor(v97)));
            timing2.Size = UDim2.fromOffset(math.floor(v57 - v64 - 8), (math.floor(math_ceil_ret6)));
        else
            local timing2 = u8.timing;
            local v101 = math.max(15, Kit.MinText) * 1.32;
            local v102 = v97 + math.ceil(v101);
            local v103 = math.max(15, Kit.MinText) * 1.32;
            local math_ceil_ret6 = math.ceil(v103);
            timing2.Position = UDim2.fromOffset(math.floor(v56), (math.floor(v102)));
            timing2.Size = UDim2.fromOffset(math.floor(v57), (math.floor(math_ceil_ret6)));
        end;

        if u58 then
            local v104 = u23;
            v104.Position = UDim2.fromOffset(math.floor(u51 - v95 + 8), (math.floor(v96 + u60 + 2 + (u71 - 26) / 2)));
            v104.Size = UDim2.fromOffset(math.floor(v95 - 8), 26);
        else
            local v105 = u23;
            local v106 = v97 + (not u81.Combo and 2 or u68 + 4);
            v105.Position = UDim2.fromOffset(math.floor(v56), (math.floor(v106)));
            v105.Size = UDim2.fromOffset(math.floor(v57), 26);
        end;

        flowChips();
        local u107 = u82 + math_clamp_ret;

        local function head(p108) -- Line: 326
            -- upvalues: u8 (ref), u81 (copy), u107 (ref), u51 (copy)
            u8.heads[p108].Visible = u81.Heads;

            if u81.Heads then
                local v109 = u8.heads[p108];
                v109.Position = UDim2.fromOffset(0, (math.floor(u107)));
                v109.Size = UDim2.fromOffset(math.floor(u51), 22);
                u107 = u107 + 24;
            end;
        end;

        u8.heads[1].Visible = u81.Heads;

        if u81.Heads then
            local v110 = u8.heads[1];
            v110.Position = UDim2.fromOffset(0, (math.floor(u107)));
            v110.Size = UDim2.fromOffset(math.floor(u51), 22);
            u107 = u107 + 24;
        end;

        local v111 = u51 < 400 and 5 or 8;
        local v112 = 0;

        for _, v in u8.bars do
            v112 = v112 + v.Weight;
        end;

        local v113 = 0;

        for i, v in u8.bars do
            local v114;

            if i == #u8.bars then
                v114 = u51 - v113;
            else
                v114 = math.floor((u51 - v111 * (#u8.bars - 1)) * v.Weight / v112);
            end;

            placeCell(v, v113, u107, v114, u72, u54 and 17 or 20);
            v113 = v113 + (v114 + v111);
        end;

        u107 = u107 + (u72 + math_clamp_ret);
        u8.heads[2].Visible = u81.Heads;

        if u81.Heads then
            local v115 = u8.heads[2];
            v115.Position = UDim2.fromOffset(0, (math.floor(u107)));
            v115.Size = UDim2.fromOffset(math.floor(u51), 22);
            u107 = u107 + 24;
        end;

        local math_floor_ret = math.floor((u51 - v111 * 2) / 3);

        for i, v in u8.pay do
            placeCell(v, (i - 1) * (math_floor_ret + v111), u107, math_floor_ret, u72, u54 and 17 or 20);
        end;

        local v116 = math_floor_ret - 8;
        local v117 = "Jazz Cash";

        for _, v in u8.payLines do
            if v.W <= v116 then
                v117 = v.Text;
                break;
            end;
        end;

        u8.pay[1].L.Text = v117;
        u107 = u107 + (u72 + math_clamp_ret);
        u8.heads[3].Visible = u81.Heads;

        if u81.Heads then
            local v118 = u8.heads[3];
            v118.Position = UDim2.fromOffset(0, (math.floor(u107)));
            v118.Size = UDim2.fromOffset(math.floor(u51), 22);
            u107 = u107 + 24;
        end;

        local mastery = u8.mastery;
        mastery.Position = UDim2.fromOffset(0, (math.floor(u107)));
        mastery.Size = UDim2.fromOffset(math.floor(u51), (math.floor(u83)));

        if u54 then
            local math_floor_ret2 = math.floor((u83 - math_ceil_ret2) / 2);
            local mLevel = u8.mLevel;
            mLevel.Position = UDim2.fromOffset(12, (math.floor(math_floor_ret2)));
            mLevel.Size = UDim2.fromOffset(math.floor(u51 * 0.38 - 12), (math.floor(math_ceil_ret2)));
            local v119 = u49;
            v119.Position = UDim2.fromOffset(math.floor(u51 * 0.38 + 8), (math.floor(u83 / 2 - 5)));
            v119.Size = UDim2.fromOffset(math.floor(u51 * 0.34 - 16), 10);
            local mXP = u8.mXP;
            mXP.Position = UDim2.fromOffset(math.floor(u51 * 0.72), (math.floor(math_floor_ret2)));
            mXP.Size = UDim2.fromOffset(math.floor(u51 * 0.28 - 12), (math.floor(math_ceil_ret2)));
            u8.mUp.Position = UDim2.new(1, -8, 0.5, 0);
        else
            local mLevel = u8.mLevel;
            mLevel.Position = UDim2.fromOffset(12, 8);
            mLevel.Size = UDim2.fromOffset(math.floor(u51 * 0.58 - 12), (math.floor(math_ceil_ret2)));
            local mXP = u8.mXP;
            mXP.Position = UDim2.fromOffset(math.floor(u51 * 0.58), 8);
            mXP.Size = UDim2.fromOffset(math.floor(u51 * 0.42 - 12), (math.floor(math_ceil_ret2)));
            local v120 = u49;
            v120.Position = UDim2.fromOffset(12, (math.floor(8 + math_ceil_ret2 + 5)));
            v120.Size = UDim2.fromOffset(math.floor(u51 - 24), 10);
            local mRank = u8.mRank;
            mRank.Position = UDim2.fromOffset(12, (math.floor(8 + math_ceil_ret2 + 20)));
            mRank.Size = UDim2.fromOffset(math.floor(u51 - 24), (math.floor(math_ceil_ret3)));
            u8.mUp.Position = UDim2.new(1, -8, 0, 8 + math_ceil_ret2 / 2);
        end;

        u8.mRank.Visible = u81.Rank;
        u107 = u107 + (u83 + math_clamp_ret);
        u8.nextGoal.Visible = u81.Goal;

        if u81.Goal then
            local nextGoal = u8.nextGoal;
            nextGoal.Position = UDim2.fromOffset(0, (math.floor(u107)));
            nextGoal.Size = UDim2.fromOffset(math.floor(u51), (math.floor(u80)));
        end;
    end;

    local u121 = Kit.panel({
        Name = "Board",
        Color = "PanelLift",
        Z = 7,
        StrokeTransparency = 0.4,
        Parent = Body,
        Radius = Theme.Radius.Medium
    });
    u8.boardTitle = Kit.text({
        Name = "Title",
        Text = "THE BAND",
        Font = "Display",
        Size = 18,
        Color = "Accent",
        Z = 8,
        Wrap = false,
        Parent = u121
    });
    u8.more = Kit.text({
        Name = "More",
        Text = "",
        Font = "BodyMedium",
        Size = 15,
        Color = "TextDim",
        Z = 9,
        Wrap = false,
        X = Enum.TextXAlignment.Center,
        Parent = u121
    });
    u8.more.Visible = false;
    u8.empty = Kit.text({
        Name = "Empty",
        Text = "Only the house band played this song.",
        Size = 15,
        Color = "TextDim",
        Z = 9,
        Parent = u121
    });
    u8.empty.Visible = false;
    u8.rows = {};
    u8.awardCards = {};

    local function fitRow(p122, p123, p124) -- Line: 388
        -- upvalues: Kit (copy)
        local v125 = math.max(15, Kit.MinText) * 1.32;
        local math_ceil_ret = math.ceil(v125);
        local v126 = math.max(13, Kit.MinText) * 1.32;
        local math_ceil_ret2 = math.ceil(v126);
        local math_floor_ret = math.floor((p124 - math_ceil_ret - math_ceil_ret2) / 2);
        local math_max_ret = math.max(1, math_floor_ret);
        local v127 = p123 < 70 + p122.LineW * math.max(13, Kit.MinText) / 13 + 6 + 124;
        local v128 = v127 and 72 or 124;
        local Rank = p122.Rank;
        Rank.Position = UDim2.fromOffset(6, 0);
        Rank.Size = UDim2.fromOffset(26, (math.floor(p124)));
        local Name = p122.Name;
        Name.Position = UDim2.fromOffset(70, (math.floor(math_max_ret)));
        Name.Size = UDim2.fromOffset(math.floor(p123 - 70 - v128 - 6), (math.floor(math_ceil_ret)));
        local Line = p122.Line;
        Line.Position = UDim2.fromOffset(70, (math.floor(math_max_ret + math_ceil_ret)));
        Line.Size = UDim2.fromOffset(math.floor(p123 - 70 - v128 - 6), (math.floor(math_ceil_ret2)));
        local v129;

        if v127 then
            v129 = Enum.TextXAlignment.Right;
        else
            v129 = Enum.TextXAlignment.Center;
        end;

        p122.Grade.TextXAlignment = v129;

        if not v127 then
            local Grade = p122.Grade;
            Grade.Position = UDim2.fromOffset(math.floor(p123 - 124), 0);
            Grade.Size = UDim2.fromOffset(46, (math.floor(p124)));
            local Acc = p122.Acc;
            Acc.Position = UDim2.fromOffset(math.floor(p123 - 78), 0);
            Acc.Size = UDim2.fromOffset(68, (math.floor(p124)));

            return;
        end;

        local Grade = p122.Grade;
        Grade.Position = UDim2.fromOffset(math.floor(p123 - 72 - 4), (math.floor(math_max_ret)));
        Grade.Size = UDim2.fromOffset(68, (math.floor(math_ceil_ret)));
        local Acc = p122.Acc;
        Acc.Position = UDim2.fromOffset(math.floor(p123 - 72 - 4), (math.floor(math_max_ret + math_ceil_ret)));
        Acc.Size = UDim2.fromOffset(68, (math.floor(math_ceil_ret2)));
    end;

    local function rowPlan(p130, p131, p132) -- Line: 407
        -- upvalues: Kit (copy), u8 (copy)
        local v133 = math.max(15, Kit.MinText) * 1.32;
        local math_ceil_ret = math.ceil(v133);
        local v134 = math.max(13, Kit.MinText) * 1.32;
        local v135 = math_ceil_ret + math.ceil(v134) + 2;
        local v136 = (168 + (u8.wordExtra or 0)) * math.max(13, Kit.MinText) / 13;
        local v137 = math.ceil(v136) + 70 + 8;
        local math_floor_ret = math.floor((p131 + 8) / (v137 + 8));
        local math_max_ret = math.max(1, math_floor_ret);

        for i = 1, math_max_ret do
            local math_ceil_ret2 = math.ceil(p130 / i);
            local v138 = math.floor((p132 + 4) / math_ceil_ret2) - 4;

            if v135 <= v138 then
                local math_max_ret2 = math.max(44, v135);

                return i, math_ceil_ret2, math.min(math_max_ret2, v138), p130;
            end;

            local _ = i;
        end;

        local math_floor_ret2 = math.floor((p132 + 4) / (v135 + 4));
        local math_max_ret2 = math.max(1, math_floor_ret2);

        return math_max_ret, math_max_ret2, v135, math_max_ret2 * math_max_ret;
    end;

    local function boardFits(p139, p140) -- Line: 423
        -- upvalues: rowPlan (copy), u8 (copy), Kit (copy)
        local v141 = p140 < 260 and 8 or 12;
        local math_max_ret = math.max(1, #u8.rows);
        local v142 = math.max(16, Kit.MinText) * 1.32;
        local _, _, _, v143 = rowPlan(math_max_ret, p139 - v141 * 2, p140 - v141 * 2 - math.ceil(v142) - 4);

        return #u8.rows <= v143;
    end;

    local function layoutBoard(p144, p145) -- Line: 429
        -- upvalues: Kit (copy), u8 (copy), rowPlan (copy), fitRow (copy)
        local u146 = p145 < 260 and 8 or 12;
        local v147 = p144 - u146 * 2;
        local v148 = u146;
        local v149 = math.max(16, Kit.MinText) * 1.32;
        local math_ceil_ret = math.ceil(v149);
        local boardTitle = u8.boardTitle;
        boardTitle.Position = UDim2.fromOffset(math.floor(u146), (math.floor(v148)));
        boardTitle.Size = UDim2.fromOffset(math.floor(v147), (math.floor(math_ceil_ret)));
        local u150 = v148 + (math_ceil_ret + 4);
        local v151 = #u8.rows;
        u8.empty.Visible = v151 == 0;
        local empty = u8.empty;
        empty.Position = UDim2.fromOffset(math.floor(u146), (math.floor(u150)));
        empty.Size = UDim2.fromOffset(math.floor(v147), 40);
        local v152 = math.max(15, Kit.MinText) * 1.32;
        local math_ceil_ret2 = math.ceil(v152);
        local v153 = math.max(13, Kit.MinText) * 1.32;
        local v154 = math_ceil_ret2 + math.ceil(v153) + 2;
        local v155 = math.max(14, Kit.MinText) * 1.32;
        local math_ceil_ret3 = math.ceil(v155);
        local v156 = math.max(13, Kit.MinText) * 1.32;
        local v157 = math_ceil_ret3 + math.ceil(v156) + 8;
        local _, v158 = rowPlan(math.max(1, v151), v147, p145 - u150 - u146);
        local v159 = #u8.awardCards;
        local math_floor_ret = math.floor((v147 + 6) / ((u8.awardNeed or 176) + 6));
        local math_min_ret = math.min(v159, math_floor_ret);
        local math_max_ret = math.max(1, math_min_ret);
        local math_floor_ret2 = math.floor((p145 - u150 - u146 - (v158 * (v154 + 4) - 4) - 8 + 6) / (v157 + 6));
        local math_ceil_ret4 = math.ceil(#u8.awardCards / math_max_ret);
        local math_clamp_ret = math.clamp(math_floor_ret2, 0, math_ceil_ret4);
        local math_floor_ret3 = math.floor((v147 - (math_max_ret - 1) * 6) / math_max_ret);

        for i, v in u8.awardCards do
            local v160 = (i - 1) // math_max_ret;
            v.Visible = v160 < math_clamp_ret;
            v.Position = UDim2.fromOffset(math.floor(u146 + (i - 1) % math_max_ret * (math_floor_ret3 + 6)), (math.floor(u150 + v160 * (v157 + 6))));
            v.Size = UDim2.fromOffset(math.floor(math_floor_ret3), (math.floor(v157)));
        end;

        if #u8.awardCards > 0 and math_clamp_ret > 0 then
            u150 = u150 + (math_clamp_ret * (v157 + 6) + 4);
        end;

        local v161, u162, u163, v164 = rowPlan(math.max(1, v151), v147, p145 - u150 - u146);
        local math_floor_ret4 = math.floor((v147 - 8 * (v161 - 1)) / v161);
        local v165;

        if v164 < v151 then
            v165 = v164 - 1;
        else
            v165 = v151;
        end;

        u8.more.Visible = v164 < v151;
        local v166 = {};

        for i, v in u8.rows do
            if i <= v165 then
                table.insert(v166, v);
            end;
        end;

        for i, v in u8.rows do
            if v.Me and (v165 < i and v165 > 0) then
                v166[v165] = v;
            end;

            v.Frame.Visible = false;
        end;

        local function spot(p167) -- Line: 472
            -- upvalues: u146 (copy), u162 (copy), math_floor_ret4 (copy), u150 (ref), u163 (copy)
            return u146 + (p167 - 1) // u162 * (math_floor_ret4 + 8), u150 + (p167 - 1) % u162 * (u163 + 4);
        end;

        for i, v in v166 do
            v.Frame.Visible = true;
            local Frame = v.Frame;
            Frame.Position = UDim2.fromOffset(math.floor(u146 + (i - 1) // u162 * (math_floor_ret4 + 8)), (math.floor(u150 + (i - 1) % u162 * (u163 + 4))));
            Frame.Size = UDim2.fromOffset(math.floor(math_floor_ret4), (math.floor(u163)));
            fitRow(v, math_floor_ret4, u163);
        end;

        if u8.more.Visible then
            local v168 = v165 + 1;
            local more = u8.more;
            more.Position = UDim2.fromOffset(math.floor(u146 + (v168 - 1) // u162 * (math_floor_ret4 + 8)), (math.floor(u150 + (v168 - 1) % u162 * (u163 + 4))));
            more.Size = UDim2.fromOffset(math.floor(math_floor_ret4), (math.floor(u163)));
            u8.more.Text = string.format("and %d more", v151 - #v166);
        end;
    end;

    u8.page = "Mine";
    u8.switch = Kit.button({
        Name = "Page",
        Text = "The Band",
        Style = "Ghost",
        TextSize = 16,
        Z = 9,
        Size = UDim2.fromOffset(140, 44),
        Parent = Body,

        OnClick = function() -- Line: 491, Name: OnClick
            -- upvalues: u8 (copy), u28 (ref)
            u8.page = u8.page == "Mine" and "Band" or "Mine";
            u28();
        end
    });

    u28 = function() -- Line: 495, Name: layout
        -- upvalues: u8 (copy), u21 (copy), u121 (copy), layoutBoard (copy), rowPlan (copy), Kit (copy), layoutMine (copy), u9 (copy), Body (copy)
        local W = u8.W;
        local H = u8.H;

        if not (W and (W >= 50 and H >= 50)) then
            return;
        end;

        if u8.audience then
            u8.switch.Visible = false;
            u21.Visible = false;
            u121.Visible = true;
            local v169 = u121;
            v169.Position = UDim2.fromOffset(0, 0);
            v169.Size = UDim2.fromOffset(math.floor(W), (math.floor(H)));
            layoutBoard(W, H);

            return;
        end;

        local math_floor_ret = math.floor(W * (#u8.rows > 10 and 0.44 or 0.52));
        local v170;

        if W >= 860 then
            local v171 = H < 260 and 8 or 12;
            local math_max_ret = math.max(1, #u8.rows);
            local v172 = math.max(16, Kit.MinText) * 1.32;
            local _, _, _, v173 = rowPlan(math_max_ret, W - math_floor_ret - 6 - v171 * 2, H - v171 * 2 - math.ceil(v172) - 4);
            v170 = #u8.rows <= v173;
        else
            v170 = false;
        end;

        u8.switch.Visible = not v170;

        if v170 then
            u21.Visible = true;
            u121.Visible = true;
            local v174 = u21;
            v174.Position = UDim2.fromOffset(0, 0);
            v174.Size = UDim2.fromOffset(math.floor(math_floor_ret - 10), (math.floor(H)));
            local v175 = u121;
            v175.Position = UDim2.fromOffset(math.floor(math_floor_ret + 6), 0);
            v175.Size = UDim2.fromOffset(math.floor(W - math_floor_ret - 6), (math.floor(H)));
            layoutMine(math_floor_ret - 10, H);
            layoutBoard(W - math_floor_ret - 6, H);

            return;
        end;

        local math_max_ret = math.max(44, Kit.MinTouch);
        Kit.setButtonText(u8.switch, u8.page == "Mine" and "The Band" or "Your Results");

        if Kit.Base.Y < 520 then
            local math_max_ret2 = math.max(u9.CloseButton.Size.X.Offset, Kit.MinTouch);
            u8.switch.Parent = u9.Header;
            u8.switch.AnchorPoint = Vector2.new(1, 0);
            u8.switch.Size = UDim2.fromOffset(150, math_max_ret);
            u8.switch.Position = UDim2.new(1, -(math_max_ret2 + 10), 0, -2);
            u9.Title.Size = UDim2.new(1, -(math_max_ret2 + 10 + 150 + 12), 0, 38);
        else
            u8.switch.Parent = Body;
            u8.switch.AnchorPoint = Vector2.new(0, 1);
            u8.switch.Size = UDim2.new(1, 0, 0, math_max_ret);
            u8.switch.Position = UDim2.fromScale(0, 1);
            H = H - math_max_ret - 10;
        end;

        local v176 = u8.page == "Band";
        u21.Visible = u8.page == "Mine";
        u121.Visible = v176;
        local v177 = u21;
        v177.Position = UDim2.fromOffset(0, 0);
        v177.Size = UDim2.fromOffset(math.floor(W), (math.floor(H)));
        local v178 = u121;
        v178.Position = UDim2.fromOffset(0, 0);
        v178.Size = UDim2.fromOffset(math.floor(W), (math.floor(H)));
        layoutMine(W, H);
        layoutBoard(W, H);
    end;

    function u9.OnLayout(p179, p180) -- Line: 543
        -- upvalues: u8 (copy), u28 (ref)
        u8.W = p179;
        u8.H = p180;
        u28();
    end;

    u9.Relayout();

    local function boardRow(p181, p182, p183) -- Line: 549
        -- upvalues: Kit (copy), u121 (copy), Theme (copy), Chairs (ref), Timing (ref), FireWord (ref), u8 (copy), u3 (ref), new (copy)
        local v184 = Kit.panel({
            Z = 9,
            Sheen = false,
            Name = "Row" .. p181,
            Size = UDim2.fromOffset(200, 44),
            Color = p183 and "Primary" or "Panel",
            Parent = u121,
            Radius = Theme.Radius.Small,
            StrokeTransparency = p183 and 0.1 or 0.7
        });
        local v185 = Chairs.ById[p182.Chair];
        local v186;

        if Timing.IsDifficulty(p182.Difficulty) then
            v186 = Timing.Difficulty(p182.Difficulty).Name;
        else
            v186 = nil;
        end;

        local v187 = (not v185 and "?" or v185.Short) .. (not v186 and "" or " · " .. v186);
        local v188;

        if v186 == nil then
            v188 = false;
        else
            v188 = FireWord.Burns(p182.Difficulty);
        end;

        local v189 = v188 and (FireWord.LookOf(v186) == "Gold" and 4 or 11) or 0;
        u8.wordExtra = math.max(u8.wordExtra or 0, v189);
        Kit.portrait({
            Name = "Face",
            Size = 32,
            Z = 10,
            UserId = p182.UserId,
            Anchor = Vector2.new(0, 0.5),
            Pos = UDim2.new(0, 32, 0.5, 0),
            Parent = v184
        });
        local rows = u8.rows;
        local v190 = {
            Frame = v184,
            Me = p183,
            Rank = Kit.text({
                Name = "Rank",
                Font = "MonoBold",
                Size = 15,
                Z = 10,
                Wrap = false,
                Text = tostring(p181),
                Color = p181 <= 3 and "AccentBright" or "TextDim",
                Parent = v184
            }),
            Name = Kit.text({
                Name = "Musician",
                Font = "BodyBold",
                Size = 15,
                Z = 10,
                Truncate = true,
                Wrap = false,
                Text = p183 and "You" or (p182.Name or "?"),
                Parent = v184
            })
        };
        local v191 = utf8.len(v187) or #v187;
        v190.LineW = math.min(168, v191 * 7.4) + v189;
        v190.Line = Kit.text({
            Name = "Line",
            Size = 13,
            Color = "TextDim",
            Z = 10,
            Truncate = true,
            Wrap = false,
            Text = v187,
            Parent = v184
        });
        v190.Grade = Kit.text({
            Name = "Grade",
            Font = "Display",
            Size = 20,
            Z = 10,
            Wrap = false,
            Text = p182.Grade or "-",
            X = Enum.TextXAlignment.Center,
            Color = u3[p182.Grade] or "Text",
            Parent = v184
        });
        v190.Acc = Kit.text({
            Name = "Acc",
            Font = "MonoBold",
            Size = 14,
            Z = 10,
            Wrap = false,
            Text = string.format("%.2f%%", p182.Accuracy or 0),
            X = Enum.TextXAlignment.Right,
            Parent = v184
        });
        table.insert(rows, v190);

        if v188 then
            FireWord.Inline(u8.rows[#u8.rows].Line, v187, v186, {
                Tier = "Row"
            });
        end;

        if not Kit.Reduced() then
            local u192 = new("UIScale", {
                Scale = 0.9,
                Parent = v184
            });
            task.delay(0.05 * p181, function() -- Line: 578
                -- upvalues: Kit (ref), u192 (copy), Theme (ref)
                Kit.tween(u192, Theme.Motion.Open, {
                    Scale = 1
                }, Theme.Motion.EaseBack);
            end);
        end;
    end;

    local function countUp(u193, u194, u195, u196) -- Line: 584
        -- upvalues: Kit (copy)
        if Kit.Reduced() then
            u193.Text = u196(u194);

            return;
        end;

        task.spawn(function() -- Line: 589
            -- upvalues: u193 (copy), u195 (copy), u196 (copy), u194 (copy)
            local os_clock_ret = os.clock();

            while u193.Parent do
                local v197 = (os.clock() - os_clock_ret) / u195;
                local math_clamp_ret = math.clamp(v197, 0, 1);
                u193.Text = u196(u194 * (1 - (1 - math_clamp_ret) ^ 3));

                if math_clamp_ret >= 1 then
                    break;
                end;

                task.wait();
            end;
        end);
    end;

    local function awardCard(p198, p199, p200) -- Line: 604
        -- upvalues: u4 (ref), Chairs (ref), Kit (copy), u121 (copy), Theme (copy), u8 (copy), new (copy)
        local v201 = u4[p199.Id] or {};
        local v202;

        if p199.UserId == nil then
            v202 = false;
        else
            v202 = p199.UserId == p200;
        end;

        local v203 = v201.Title or string.gsub(tostring(p199.Id), "(%l)(%u)", "%1 %2");

        if p199.Section then
            v203 = v203 .. " · " .. tostring(p199.Section);
        end;

        local v204 = p199.Chair and Chairs.ById[p199.Chair];
        local v205 = (v202 and "You" or (p199.Name or "?")) .. (not v204 and "" or " · " .. v204.Short);
        local v206 = Kit.panel({
            Z = 9,
            Sheen = false,
            Name = "Award" .. p198,
            Size = UDim2.fromOffset(176, 44),
            Color = v202 and "Primary" or "Panel",
            Parent = u121,
            Radius = Theme.Radius.Small,
            StrokeTransparency = v202 and 0.05 or 0.6
        });
        local v207 = Kit.icon(not Kit.isIcon(v201.Icon) and "star" or v201.Icon, v206, 22, 10, "AccentBright");
        v207.AnchorPoint = Vector2.new(0.5, 0.5);
        v207.Position = UDim2.new(0, 20, 0.5, 0);

        for _, v in { Kit.text({
                Name = "Title",
                Font = "BodyBold",
                Size = 14,
                Color = "AccentBright",
                Z = 10,
                Truncate = true,
                Wrap = false,
                Text = v203,
                Dim = UDim2.new(1, -42, 0.5, -2),
                Pos = UDim2.fromOffset(38, 2),
                Parent = v206
            }), Kit.text({
                Name = "Who",
                Font = "BodyMedium",
                Size = 13,
                Z = 10,
                Truncate = true,
                Wrap = false,
                Text = v205,
                Dim = UDim2.new(1, -42, 0.5, -2),
                Pos = UDim2.new(0, 38, 0.5, 0),
                Parent = v206
            }) } do
            local v208 = u8.awardNeed or 160;
            local X = Kit.measure(v.Text, v.FontFace, v.TextSize).X;
            local v209 = math.ceil(X) + 42 + 4;
            u8.awardNeed = math.max(v208, v209);
        end;

        if not Kit.Reduced() then
            local u210 = new("UIScale", {
                Scale = 0.85,
                Parent = v206
            });
            task.delay(0.25 + 0.07 * p198, function() -- Line: 627
                -- upvalues: Kit (ref), u210 (copy), Theme (ref)
                Kit.tween(u210, Theme.Motion.Open, {
                    Scale = 1
                }, Theme.Motion.EaseBack);
            end);
        end;

        return v202, v206;
    end;

    local function xpText(p211, p212, p213) -- Line: 634
        -- upvalues: Progression (ref), Kit (copy)
        return Progression.MaxLevel <= p211 and "Top level" or string.format("%s / %s XP", Kit.Format.Number((math.floor(p212))), Kit.Format.Number((math.floor(p213))));
    end;

    local function showMastery(p214, u215) -- Line: 645
        -- upvalues: Chairs (ref), Progression (ref), State (copy), u8 (copy), Kit (copy), Theme (copy)
        local v216 = Chairs.ById[p214.Chair];
        local u217;

        if type(p214.Family) == "string" then
            u217 = p214.Family;
        else
            if v216 then
                v216 = v216.Default;
            end;

            u217 = Progression.FamilyOf(v216);
        end;

        local v218 = tonumber(p214.ChairXP) or 0;
        local math_floor_ret = math.floor(v218);
        local math_max_ret = math.max(0, math_floor_ret);
        local v219 = tonumber(p214.Reputation) or 0;
        local math_floor_ret2 = math.floor(v219);
        local math_max_ret2 = math.max(0, math_floor_ret2);
        local Profile = State.Profile;
        local snapshot = u8.snapshot;
        u8.snapshot = nil;
        local v220 = tonumber(Profile and (Profile.Mastery and Profile.Mastery.Families) and Profile.Mastery.Families[u217]) or 0;
        local u221;

        if snapshot then
            u221 = tonumber(snapshot.Families[u217]) or 0;
        else
            u221 = math.max(0, v220 - math_max_ret);
        end;

        local v222;

        if snapshot then
            v222 = snapshot.Rep;
        else
            v222 = math.max(0, (Profile and Profile.Reputation or 0) - math_max_ret2);
        end;

        local u223 = v222 + math_max_ret2;
        local u224, v225, v226 = Progression.Level(u221);
        local u227, u228, u229 = Progression.Level(u221 + math_max_ret);
        u8.mLevel.Text = string.format("%s · Level %d", u217, u224);
        local mFill = u8.mFill;
        local UDim2_fromScale = UDim2.fromScale;
        local v230 = v225 / math.max(1, v226);
        mFill.Size = UDim2_fromScale(math.clamp(v230, 0, 1), 1);
        u8.mXP.Text = Progression.MaxLevel <= u224 and "Top level" or string.format("%s / %s XP", Kit.Format.Number((math.floor(v225))), Kit.Format.Number((math.floor(v226))));
        u8.mUp.Visible = false;
        local v231 = Progression.Rank(v222);
        local u232, u233 = Progression.Rank(u223);
        local u234 = u232.Name ~= v231.Name;
        u8.mRank.Text = u8.note or v231.Name;

        local function levelUp(p235) -- Line: 669
            -- upvalues: u8 (ref), Kit (ref), Theme (ref)
            u8.mUp.Visible = true;
            Kit.setChip(u8.mUp, p235 <= 1 and "LEVEL UP!" or string.format("+%d LEVELS!", p235));

            if not Kit.Reduced() then
                u8.mUpScale.Scale = 1.45;
                Kit.tween(u8.mUpScale, Theme.Motion.Medium, {
                    Scale = 1
                }, Theme.Motion.EaseBack);
            end;

            Kit.sound("Mastery");
        end;

        local function finish() -- Line: 678
            -- upvalues: u8 (ref), u217 (copy), u227 (copy), u228 (copy), u229 (copy), Progression (ref), Kit (ref), u234 (copy), u232 (copy), u224 (copy), u215 (copy), u233 (copy), u223 (copy)
            u8.mLevel.Text = string.format("%s · Level %d", u217, u227);
            local mFill2 = u8.mFill;
            local UDim2_fromScale2 = UDim2.fromScale;
            local v236 = u228 / math.max(1, u229);
            mFill2.Size = UDim2_fromScale2(math.clamp(v236, 0, 1), 1);
            u8.mXP.Text = u227 >= Progression.MaxLevel and "Top level" or string.format("%s / %s XP", Kit.Format.Number((math.floor(u228))), Kit.Format.Number((math.floor(u229))));

            if not u234 then
                u8.mRank.Text = u8.note or u232.Name .. (not u233 and "" or string.format(" · %s reputation to %s", Kit.Format.Number(u233.Min - u223), u233.Name));

                return;
            end;

            u8.mRank.Text = string.format("<font color=\'" .. Kit.hex("AccentBright") .. "\'><b>RANK UP!</b></font> You are now a <b>%s</b>", u232.Name);
            task.delay(u224 < u227 and 1.4 or 0, function() -- Line: 686
                -- upvalues: u8 (ref), u215 (ref), Kit (ref)
                if u8.token == u215 then
                    Kit.sound("LevelUp");
                end;
            end);
        end;

        task.delay(1.4, function() -- Line: 696
            -- upvalues: u8 (ref), u215 (copy), Kit (ref), math_max_ret (copy), u227 (copy), u224 (copy), levelUp (copy), finish (copy), Progression (ref), u221 (copy), u217 (copy)
            if u8.token ~= u215 then
                return;
            end;

            if Kit.Reduced() or math_max_ret <= 0 then
                if u224 < u227 then
                    levelUp(u227 - u224);
                end;

                finish();

                return;
            end;

            local os_clock_ret = os.clock();
            local math_clamp_ret = math.clamp(0.9 + 0.3 * (u227 - u224), 0.9, 2.2);
            local v237 = u224;
            local v238 = -1;

            while u8.token == u215 and u8.mFill.Parent do
                local v239 = (os.clock() - os_clock_ret) / math_clamp_ret;
                local math_clamp_ret2 = math.clamp(v239, 0, 1);
                local v240, v241, v242 = Progression.Level(u221 + math_max_ret * (1 - (1 - math_clamp_ret2) ^ 3));
                local mFill2 = u8.mFill;
                local UDim2_fromScale2 = UDim2.fromScale;
                local v243 = v241 / math.max(1, v242);
                mFill2.Size = UDim2_fromScale2(math.clamp(v243, 0, 1), 1);

                if v240 ~= v237 then
                    u8.mLevel.Text = string.format("%s · Level %d", u217, v240);
                    levelUp(v240 - u224);
                    v237 = v240;
                end;

                local math_floor_ret3 = math.floor(v241);

                if math_floor_ret3 == v238 then
                    math_floor_ret3 = v238;
                else
                    u8.mXP.Text = Progression.MaxLevel <= v240 and "Top level" or string.format("%s / %s XP", Kit.Format.Number((math.floor(v241))), Kit.Format.Number((math.floor(v242))));
                end;

                if math_clamp_ret2 >= 1 then
                    break;
                end;

                task.wait();
                v238 = math_floor_ret3;
            end;

            if u8.token == u215 then
                finish();
            end;
        end);
    end;

    local function chipOn(p244, p245) -- Line: 736
        p244:SetAttribute("On", p245);
        p244.Visible = p245;
    end;

    function u1.Show(u246) -- Line: 741
        -- upvalues: u8 (copy), Songs (ref), u9 (copy), Kit (copy), boardRow (copy), awardCard (copy), Chairs (ref), Timing (ref), FireWord (ref), State (copy), Progression (ref), u6 (copy), measureLines (copy), u28 (ref), u3 (ref), Theme (copy), u7 (copy), u2 (ref), showMastery (copy)
        if u246.Audience == true then
            return;
        end;

        u8.token = {};
        local token = u8.token;
        u8.audience = false;
        u8.page = "Mine";
        local v247 = Songs.ById[u246.SongId];
        u9.Title.Text = "YOUR PERFORMANCE";
        u9.Subtitle.Text = v247 and (v247.Title or "") or "";

        for _, v in u8.rows do
            v.Frame:Destroy();
        end;

        for _, v in u8.awardCards do
            v:Destroy();
        end;

        u8.rows = {};
        u8.awardCards = {};
        u8.awardNeed = nil;
        u8.wordExtra = 0;
        local v248 = Kit.LocalUserId();

        for i, v in u246.Board or {} do
            boardRow(i, v, v.UserId == v248);
        end;

        u8.boardTitle.Text = string.format("THE BAND · %d PLAYER%s", #u8.rows, #u8.rows == 1 and "" or "S");
        local v249 = {};

        for _, v in { true, false } do
            local v250 = v;

            for _, v2 in type(u246.Awards) ~= "table" and {} or u246.Awards do
                if type(v2) == "table" and v2.Id then
                    local v251;

                    if v2.UserId == nil then
                        v251 = false;
                    else
                        v251 = v2.UserId == v248;
                    end;

                    if v251 == v250 then
                        table.insert(v249, v2);
                    end;
                end;
            end;
        end;

        local v252 = false;

        for i, v in v249 do
            local v253, v254 = awardCard(i, v, v248);

            if u8.token ~= token then
                v254:Destroy();

                return;
            end;

            table.insert(u8.awardCards, v254);
            v252 = v252 or v253;
        end;

        local v255 = Chairs.ById[u246.Chair];
        u8.song.Text = v247 and v247.Title or "";
        local v256 = Timing.DifficultyName(u246.Difficulty);
        local SetLine = FireWord.SetLine;
        local chair = u8.chair;
        local v257 = (v255 and v255.Name or "") .. " · " .. v256;

        if v256 == "" or not FireWord.Burns(u246.Difficulty) then
            v256 = nil;
        end;

        SetLine(chair, v257, v256, {
            Tier = "Inline"
        });
        local best = u8.best;
        local v258 = u246.NewBest == true;
        best:SetAttribute("On", v258);
        best.Visible = v258;
        local v259;

        if type(u246.Partial) == "table" then
            v259 = tonumber(u246.Partial.Share) or nil;
        else
            v259 = nil;
        end;

        local part = u8.part;
        local v260 = v259 ~= nil;
        part:SetAttribute("On", v260);
        part.Visible = v260;
        Kit.setChip(u8.part, string.format("Joined mid-song, %d%%", (math.floor((v259 or 0) + 0.5))));
        local imp = u8.imp;
        local v261;

        if type(u246.Improv) == "table" then
            v261 = tonumber(u246.Improv.Score) ~= nil;
        else
            v261 = false;
        end;

        imp:SetAttribute("On", v261);
        imp.Visible = v261;
        local ens = u8.ens;
        local v262 = type(u246.Ensemble) == "number";
        ens:SetAttribute("On", v262);
        ens.Visible = v262;

        if type(u246.Ensemble) == "number" then
            Kit.setChip(u8.ens, string.format("Ensemble %d%%", (math.floor(u246.Ensemble + 0.5))));
        end;

        local Profile = State.Profile;
        local v263 = nil;

        if (Profile and Profile.Stats and (tonumber(Profile.Stats.Songs) or 0) or 0) <= 1 and Profile then
            local v264;

            if type(Profile.Milestones) == "table" then
                v264 = Profile.Milestones[1] or nil;
            else
                v264 = nil;
            end;

            if v264 and v264.Kind == "Unlock" then
                local v265 = v264.Id and Progression.CosmeticById and Progression.CosmeticById[v264.Id];
                v263 = string.format("%s unlocks at %s level %d · %s XP to go", v264.Name or (v265 and v265.Name or "A new look"), v264.Family or "any family", v264.Level or 0, Kit.Format.Number(v264.XPToGo or 0));
            elseif v264 then
                v263 = string.format("%s level %d · %s XP to go%s", type(v264.Id) ~= "string" and "Any instrument" or v264.Id, v264.Level or 0, Kit.Format.Number(v264.XPToGo or 0), (v264.Cash or 0) <= 0 and "" or " · pays ♪ " .. Kit.Format.Number(v264.Cash));
            else
                local _, v266 = Progression.Rank(Profile.Reputation or 0);

                if type(v266) == "table" and v266.Name then
                    v263 = "Play another song on the way to " .. v266.Name;
                end;
            end;
        end;

        u8.hasGoal = v263 ~= nil;

        if v263 then
            u8.nextGoalText.Text = "<b><font color=\'" .. Kit.hex("AccentBright") .. "\'>NEXT:</font></b> " .. v263;

            if u6.Ftue and not u8.goalTracked then
                u8.goalTracked = true;
                u6.Ftue.Track("NextGoalShown");
            end;
        end;

        u8.combo.Text = string.format("Max combo %d", u246.MaxCombo or 0);
        u8.timingFull = "Average Timing " .. Timing.OffsetText(u246.AvgTiming);
        u8.timingShort = "Avg. Timing " .. Timing.OffsetText(u246.AvgTiming);
        u8.timing.Text = u8.timingFull;

        if not measureLines(token) then
            return;
        end;

        local v267 = type(u246.Pay) ~= "table" and {} or u246.Pay;
        u8.note = v267.Autoplay == true and "Autoplay runs are not paid." or ((u246.Cash or 0) == 0 and (u246.Judged or 0) > 0 and "Play more of your part to be paid for the song." or nil);
        local v268 = tonumber(v267.Song) or 0;
        local v269 = tonumber(v267.Extras) or 0;
        local v270 = tonumber(v267.Vip) or 0;
        local v271 = tonumber(v267.Xmas) or 0;
        local Number = Kit.Format.Number;
        local v272 = {};

        if v269 > 0 or (v270 > 0 or v271 > 0) then
            local v273 = { "Song " .. Number(v268) };
            local v274 = { Number(v268) };
            local v275 = { Number(v268) };

            if v269 > 0 then
                local v276 = (v267.Capped ~= true or not tonumber(v267.Max)) and "" or " (max " .. Number(v267.Max) .. ")";
                local v277 = "extras " .. Number(v269) .. v276;
                table.insert(v273, v277);
                local v278 = Number(v269) .. " extras";
                table.insert(v274, v278);
                table.insert(v275, Number(v269));
            end;

            if v270 > 0 then
                local v279 = "VIP " .. Number(v270);
                table.insert(v273, v279);
                local v280 = Number(v270) .. " VIP";
                table.insert(v274, v280);
                local v281 = Number(v270) .. " VIP";
                table.insert(v275, v281);
            end;

            if v271 > 0 then
                local v282 = "Christmas " .. Number(v271);
                table.insert(v273, v282);
                local v283 = Number(v271) .. " Xmas";
                table.insert(v274, v283);
                local v284 = Number(v271) .. " Xmas";
                table.insert(v275, v284);
            end;

            table.insert(v272, table.concat(v273, " + "));
            table.insert(v272, table.concat(v274, " + "));

            if v269 > 0 and (v270 > 0 or v271 > 0) then
                table.insert(v272, table.concat(v275, " + "));
            end;
        end;

        local L = u8.pay[1].L;
        u8.payLines = {};

        for _, v in v272 do
            local X = Kit.measure(v, L.FontFace, L.TextSize).X;
            local math_ceil_ret = math.ceil(X);

            if u8.token ~= token then
                return;
            end;

            table.insert(u8.payLines, {
                Text = v,
                W = math_ceil_ret
            });
        end;

        u28();
        u6.Open("Results");
        u6.ResultsAt = os.clock();
        u6.HoldToastsUntil = os.clock() + 3.5;

        if v252 then
            task.delay(2.2, function() -- Line: 894
                -- upvalues: u8 (ref), token (copy), Kit (ref)
                if u8.token == token then
                    Kit.sound("Fanfare");
                end;
            end);
        end;

        u8.grade.Text = u246.Grade or "-";
        Kit.paint(u8.grade, "TextColor3", u3[u246.Grade] or "Text");
        u8.grade.TextTransparency = 1;
        u8.rays.Rotation = -25;
        task.delay(0.35, function() -- Line: 905
            -- upvalues: u8 (ref), token (copy), Kit (ref), u246 (copy), Theme (ref)
            if u8.token ~= token then
                return;
            end;

            Kit.sound((u246.Accuracy or 0) >= 90 and "GradeHigh" or "GradeReveal");
            u8.grade.TextTransparency = 0;

            if not Kit.Reduced() then
                u8.gradeScale.Scale = 2.2;
                u8.grade.Rotation = -8;
                Kit.tween(u8.gradeScale, Theme.Motion.Reveal, {
                    Scale = 1
                }, Theme.Motion.EaseBack);
                Kit.tween(u8.grade, Theme.Motion.Reveal, {
                    Rotation = 0
                }, Theme.Motion.EaseBack);
                Kit.tween(u8.rays, 6, {
                    Rotation = 25
                }, Theme.Motion.EaseSoft);
            end;
        end);
        local acc = u8.acc;
        local u285 = u246.Accuracy or 0;

        local function u287(p286) -- Line: 919
            return string.format("%.2f%%", p286);
        end;

        if Kit.Reduced() then
            acc.Text = string.format("%.2f%%", u285);
        else
            local u288 = 1.1;
            task.spawn(function() -- Line: 589
                -- upvalues: acc (copy), u288 (copy), u287 (copy), u285 (copy)
                local os_clock_ret = os.clock();

                while acc.Parent do
                    local v289 = (os.clock() - os_clock_ret) / u288;
                    local math_clamp_ret = math.clamp(v289, 0, 1);
                    acc.Text = u287(u285 * (1 - (1 - math_clamp_ret) ^ 3));

                    if math_clamp_ret >= 1 then
                        break;
                    end;

                    task.wait();
                end;
            end);
        end;

        local math_max_ret = math.max(1, u246.Judged or 1);
        local v290 = u7.Settings and u7.Settings.Get().ColorBlind;
        local v291;

        if Theme.JudgeColors then
            v291 = Theme.JudgeColors(v290);
        else
            v291 = Theme.Judgement;
        end;

        for i, v in u8.bars do
            v.Fill.BackgroundColor3 = v291[u2[i][2]] or Theme.Judgement[u2[i][2]];
            local u292 = u246.Counts and (u246.Counts[i] or 0) or 0;
            v.N.Text = tostring(u292);
            v.Fill.Size = UDim2.new(0, 0, 0, 4);
            task.delay(0.4 + i * 0.08, function() -- Line: 931
                -- upvalues: Kit (ref), v (copy), Theme (ref), u292 (copy), math_max_ret (copy)
                Kit.tween(v.Fill, Theme.Motion.Long, {
                    Size = UDim2.new(math.clamp(u292 / math_max_ret, 0, 1), 0, 0, 4)
                });
            end);
        end;

        for i, v in { "♪ " .. Kit.Format.Number(u246.Cash or 0), "+" .. Kit.Format.Number(u246.ChairXP or 0) .. " XP", "+" .. Kit.Format.Number(u246.Reputation or 0) } do
            local N = u8.pay[i].N;

            if Kit.Reduced() then
                N.Text = v;
            else
                N.Text = "";
                task.delay(0.9 + i * 0.15, function() -- Line: 942
                    -- upvalues: u8 (ref), token (copy), N (copy), v (copy), Kit (ref)
                    if u8.token == token then
                        N.Text = v;
                        Kit.sound("Tick");
                    end;
                end);
            end;
        end;

        showMastery(u246, token);
    end;

    function u1.ShowAudience(p293) -- Line: 957
        -- upvalues: u8 (copy), Songs (ref), u9 (copy), Kit (copy), boardRow (copy), awardCard (copy), u28 (ref), u6 (copy)
        if type(p293) ~= "table" then
            return false;
        end;

        u8.token = {};
        local token = u8.token;
        u8.audience = true;
        local v294 = Songs.ById[p293.SongId];
        u9.Title.Text = "THE BAND\'S RESULTS";
        u9.Subtitle.Text = v294 and v294.Title or "";

        for _, v in u8.rows do
            v.Frame:Destroy();
        end;

        for _, v in u8.awardCards do
            v:Destroy();
        end;

        u8.rows = {};
        u8.awardCards = {};
        u8.awardNeed = nil;
        u8.wordExtra = 0;
        local v295 = Kit.LocalUserId();

        for i, v in p293.Board or {} do
            boardRow(i, v, false);
        end;

        u8.boardTitle.Text = string.format("THE BAND · %d PLAYER%s", #u8.rows, #u8.rows == 1 and "" or "S");

        for i, v in type(p293.Awards) ~= "table" and {} or p293.Awards do
            if type(v) == "table" and v.Id then
                local _, v296 = awardCard(i, v, v295);

                if u8.token ~= token then
                    v296:Destroy();

                    return false;
                end;

                table.insert(u8.awardCards, v296);
            end;
        end;

        u28();
        u6.Open("Results");

        return true;
    end;

    function u6.ShowAudienceResults() -- Line: 993
        -- upvalues: u8 (copy), u1 (ref)
        local v297;

        if u8.lastAudience == nil then
            v297 = false;
        else
            v297 = u1.ShowAudience(u8.lastAudience);
        end;

        return v297;
    end;

    pcall(function() -- Line: 999
        -- upvalues: u8 (copy), measureLines (copy), u28 (ref)
        game:GetService("GuiService"):GetPropertyChangedSignal("PreferredTextSize"):Connect(function() -- Line: 1000
            -- upvalues: u8 (ref), measureLines (ref), u28 (ref)
            task.spawn(function() -- Line: 1001
                -- upvalues: u8 (ref), measureLines (ref), u28 (ref)
                local token = u8.token;

                if token and (u8.timingFull ~= "" and measureLines(token)) then
                    u28();
                end;
            end);
        end);
    end);
    State.ResultsReceived:Connect(function(p298) -- Line: 1010
        -- upvalues: u8 (copy), u6 (copy), u1 (ref)
        u8.lastReal = p298;

        if type(p298) ~= "table" or p298.Audience ~= true then
            task.delay(0.2, u1.Show, p298);

            return;
        end;

        u8.lastAudience = p298;
        u6.AudienceResultsAt = os.clock();
    end);
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if game:GetService("RunService"):IsStudio() and (LocalPlayer and not u7.Mock) then
        local BindableFunction = Instance.new("BindableFunction");
        BindableFunction.Name = "JBS_DevResults";

        function BindableFunction.OnInvoke(p299, p300) -- Line: 1027
            -- upvalues: u8 (copy), u1 (ref)
            if p299 == "last" then
                return u8.lastReal;
            end;

            if p299 == "replay" then
                if not u8.lastReal then
                    return false;
                end;

                u1.Show(u8.lastReal);

                return true;
            end;

            if p299 == "show" and type(p300) == "table" then
                u1.Show(p300);

                return true;
            end;

            if p299 ~= "audience" then
                return nil;
            end;

            local ShowAudience = u1.ShowAudience;

            if type(p300) ~= "table" then
                p300 = u8.lastAudience;
            end;

            return ShowAudience(p300);
        end;

        BindableFunction.Parent = LocalPlayer;
    end;

    State.PhaseChanged:Connect(function(p301) -- Line: 1047
        -- upvalues: u9 (copy), State (copy), u8 (copy)
        if (p301 == "Voting" or (p301 == "Prepare" or p301 == "EncoreIntro")) and u9.IsOpen() then
            u9.Close(true);
        end;

        if p301 == "Performing" then
            local Profile = State.Profile;
            u8.snapshot = Profile and {
                Families = table.clone(Profile.Mastery and (Profile.Mastery.Families or {}) or {}),
                Rep = Profile.Reputation or 0
            } or nil;
        end;
    end);
    u1.Window = u9;

    function u6.HoldPillWhile() -- Line: 1063
        -- upvalues: u9 (copy)
        return u9.IsOpen();
    end;
end;

return u1;