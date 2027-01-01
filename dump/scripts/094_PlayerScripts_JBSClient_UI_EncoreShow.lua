-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local EncoreCurtain = require(Shared.EncoreCurtain);
local SoloTurn = require(Shared.SoloTurn);
local Songs = require(Shared.Songs);
local Timing = require(Shared.Timing);
local FireWord = require(script.Parent:WaitForChild("FireWord"));
local u1 = {};
local u2 = {
    Flames = 6,
    Embers = 4,
    Ignite = 4
};

function u1.Start(u3, u4) -- Line: 34
    -- upvalues: FireWord (copy), u2 (copy), Players (copy), Songs (copy), EncoreCurtain (copy), SoloTurn (copy), Timing (copy), Config (copy), RunService (copy), u1 (copy)
    local Kit = u3.Kit;
    local State = u4.State;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local u5 = {
        Black = 0,
        Fades = 0,
        Banners = 0,
        Toasts = 0
    };

    local function serverNow() -- Line: 40
        -- upvalues: u4 (copy)
        if u4.Clock and u4.Clock.ServerNow then
            return u4.Clock.ServerNow();
        end;

        return workspace:GetServerTimeNow();
    end;

    local u6 = new("ScreenGui", {
        Name = "JBS_Fade",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 100,
        Enabled = false,
        ScreenInsets = Enum.ScreenInsets.None,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Parent = u3.Gui.Parent
    });
    local u7 = new("Frame", {
        Name = "Black",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Active = false,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(0, 0, 0),
        Parent = u6
    });

    local function setBlack(p8) -- Line: 47
        -- upvalues: u5 (copy), u6 (copy), u7 (copy)
        if p8 ~= u5.Black then
            u5.Black = p8;
            u6.Enabled = p8 > 0;
            u7.BackgroundTransparency = 1 - p8;
        end;
    end;

    local u9 = new("CanvasGroup", {
        Name = "EncoreBanner",
        BackgroundTransparency = 1,
        GroupTransparency = 1,
        Visible = false,
        ZIndex = 60,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.45),
        Size = UDim2.fromOffset(600, 180),
        Parent = u3.Layers.Toast
    });
    local u10 = new("UIScale", {
        Parent = u9
    });
    local v11 = Kit.panel({
        Name = "Card",
        Deco = true,
        Z = 60,
        Clip = true,
        Transparency = 0.03,
        Pos = UDim2.fromOffset(16, 16),
        Size = UDim2.new(1, -32, 1, -32),
        Parent = u9
    });
    local u12 = Kit.sunburst(v11, 21, "Accent", 0.82, 60);
    u12.AnchorPoint = Vector2.new(0.5, 0.525);
    u12.Size = UDim2.new(1, 0, 0, 532);
    local u13 = Kit.text({
        Name = "Kicker",
        Text = "",
        Font = "Display",
        Size = 24,
        Color = "Accent",
        Z = 62,
        Rich = true,
        Dim = UDim2.new(1, -48, 0, 32),
        Pos = UDim2.fromOffset(24, 22),
        X = Enum.TextXAlignment.Center,
        Parent = v11
    });
    local u14 = "";
    local u15 = Kit.text({
        Name = "Title",
        Text = "",
        Font = "Display",
        Size = 60,
        Color = "Text",
        Z = 62,
        Wrap = false,
        Dim = UDim2.new(1, -40, 0, 70),
        Pos = UDim2.fromOffset(20, 60),
        X = Enum.TextXAlignment.Center,
        Parent = v11
    });
    Kit.scaleDown(u15, 26);

    local function fit() -- Line: 68
        -- upvalues: u14 (ref), Kit (copy), u15 (copy), u5 (copy), FireWord (ref), u13 (copy), u12 (copy), u9 (copy), u2 (ref)
        if u14 == "" then
            return;
        end;

        local math_min_ret = math.min(900, Kit.Base.X - 24);
        local v16 = Kit.measure(u14, "Display", 24).X + 72;
        local v17 = Kit.measure(u15.Text, "Display", 60).X + 120;
        local math_max_ret = math.max(v16, v17);
        local math_ceil_ret = math.ceil(math_max_ret);
        local math_min_ret2 = math.min(420, math_min_ret);
        local math_clamp_ret = math.clamp(math_ceil_ret, math_min_ret2, math_min_ret);
        local math_max_ret2 = math.max(24, Kit.MinText);
        local v18, v19 = Kit.lines(u14, "Display", math_max_ret2, math_clamp_ret - 48);
        local Burn = u5.Burn;
        local v20;

        if Burn then
            v20 = FireWord.Rows(u14, "Display", math_max_ret2, math_clamp_ret - 48, 3);
        else
            v20 = nil;
        end;

        local v21 = math.min(v20 and #v20 or v18, 3) - 1;
        local v22 = not v20 and 1 or FireWord.RowGap(Burn);
        local v23 = math.ceil((1 + v21 * v22) * v19) + 2;
        u13.Size = UDim2.new(1, -48, 0, v23);
        u15.Position = UDim2.fromOffset(20, v23 + 22 + 4);
        u12.Position = UDim2.new(0.5, 0, 0, v23 + 22 + 4 + 35);
        u9.Size = UDim2.fromOffset(math_clamp_ret + 32, v23 + 22 + 4 + 70 + 22 + 32);

        if Burn and u5.Burn == Burn then
            FireWord.Inline(u13, u14, Burn, {
                Rows = "Wrap",
                MaxRows = 3,
                Tier = "Inline",
                At = u5.BurnAt,
                Rates = u2
            });
        end;
    end;

    Kit.Resized:Connect(function() -- Line: 95
        -- upvalues: fit (copy)
        task.spawn(fit);
    end);

    local function setBanner(p24) -- Line: 98
        -- upvalues: u9 (copy), Kit (copy)
        u9.GroupTransparency = 1 - p24;

        if u9.Visible ~= (p24 > 0) then
            u9.Visible = p24 > 0;
            Kit.overLanes("Encore", p24 > 0);
        end;
    end;

    local function esc(p25) -- Line: 105
        return string.gsub(string.gsub(string.gsub(p25, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
    end;

    local function duetOf(p26) -- Line: 109
        local v27;

        if type(p26) == "table" then
            v27 = p26.Partner;
        else
            v27 = false;
        end;

        if type(v27) == "table" then
            return v27;
        end;

        return nil;
    end;

    local function featuredMe(p28) -- Line: 114
        -- upvalues: Players (ref)
        local LocalPlayer = Players.LocalPlayer;
        local v29;

        if type(p28) == "table" then
            v29 = p28.Partner;
        else
            v29 = false;
        end;

        if type(v29) ~= "table" then
            v29 = nil;
        end;

        local v30;

        if LocalPlayer == nil or type(p28) ~= "table" then
            v30 = false;
        elseif p28.UserId == LocalPlayer.UserId then
            v30 = true;
        elseif v29 == nil then
            v30 = false;
        else
            v30 = v29.UserId == LocalPlayer.UserId;
        end;

        return v30;
    end;

    local function showBanner(p31) -- Line: 119
        -- upvalues: Songs (ref), u14 (ref), u15 (copy), EncoreCurtain (ref), u13 (copy), u5 (copy), fit (copy), Kit (copy), u10 (copy), u12 (copy), Theme (copy), SoloTurn (ref), Timing (ref), FireWord (ref), Config (ref)
        local v32 = Songs.ById[p31.SongId or ""];
        local v33;

        if type(p31) == "table" then
            v33 = p31.Partner;
        else
            v33 = false;
        end;

        if type(v33) ~= "table" then
            v33 = nil;
        end;

        if v33 then
            local Title = p31.Title;

            if Title then
                v32 = Title;
            elseif v32 then
                v32 = v32.Title;
            end;

            local v34, v35 = EncoreCurtain.DuetLines(p31.Name, v33.Name, v32);
            u14 = v34;
            u15.Text = v35;
            u13.Text = string.gsub(string.gsub(string.gsub(u14, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
            u5.Burn = nil;
            u5.BurnAt = nil;
            local v36 = u5;
            v36.Banners = v36.Banners + 1;
            task.spawn(fit);
            Kit.sound("Reveal");
            u10.Scale = 1;
            u12.Rotation = 0;

            if not Kit.Reduced() then
                u10.Scale = 0.7;
                Kit.tween(u10, Theme.Motion.Reveal, {
                    Scale = 1
                }, Theme.Motion.EaseBack);
                u12.Rotation = -12;
                Kit.tween(u12, Theme.Motion.Ambient, {
                    Rotation = 12
                }, Theme.Motion.EaseSoft);
            end;

            return;
        end;

        local v37 = SoloTurn.DifficultyId(p31.Difficulty);
        local v38;

        if v37 then
            v38 = Timing.DifficultyName(v37);
        else
            v38 = nil;
        end;

        local v39;

        if v38 == "" then
            v39 = nil;
        else
            v39 = FireWord.Text(v38);
        end;

        local Title = p31.Title;

        if Title then
            v32 = Title;
        elseif v32 then
            v32 = v32.Title;
        end;

        local v40, v41 = EncoreCurtain.Lines(p31.Name, v32, v39);
        u14 = v40;
        u15.Text = v41;
        local string_gsub_ret = string.gsub(string.gsub(string.gsub(u14, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
        local Name = p31.Name;
        u5.Burn = nil;
        u5.BurnAt = nil;

        if v39 and (type(Name) == "string" and (Name ~= "" and string.sub(u14, 1, #Name + #v39 + 3) == Name .. "\'s " .. v39)) then
            if FireWord.Burns(v37) then
                u5.Burn = v39;
                u5.BurnAt = #Name + 4;
            end;

            local Cream = Theme.Color.Cream;

            for _, v in Config.Difficulties do
                if v.Id == v37 and typeof(v.Color) == "Color3" then
                    Cream = v.Color:Lerp(Color3.new(1, 1, 1), 0.3);
                end;
            end;

            local string_format = string.format;
            local string_gsub_ret2 = string.gsub(string.gsub(string.gsub(Name, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
            local v42 = Cream:ToHex();
            local string_gsub_ret3 = string.gsub(string.gsub(string.gsub(v39, "&", "&amp;"), "<", "&lt;"), ">", "&gt;");
            local string_sub_ret = string.sub(u14, #Name + #v39 + 4);
            string_gsub_ret = string_format("%s\'s <font color=\"#%s\">%s</font>%s", string_gsub_ret2, v42, string_gsub_ret3, (string.gsub(string.gsub(string.gsub(string_sub_ret, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")));
        end;

        u13.Text = string_gsub_ret;
        local v43 = u5;
        v43.Banners = v43.Banners + 1;
        task.spawn(fit);
        Kit.sound("Reveal");

        if Kit.Reduced() then
            u10.Scale = 1;
            u12.Rotation = 0;

            return;
        end;

        u10.Scale = 0.7;
        Kit.tween(u10, Theme.Motion.Reveal, {
            Scale = 1
        }, Theme.Motion.EaseBack);
        u12.Rotation = -12;
        Kit.tween(u12, Theme.Motion.Ambient, {
            Rotation = 12
        }, Theme.Motion.EaseSoft);
    end;

    local function practicing(p44) -- Line: 178
        -- upvalues: Players (ref), u3 (copy)
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            local LocalPlayer2 = Players.LocalPlayer;
            local v45;

            if type(p44) == "table" then
                v45 = p44.Partner;
            else
                v45 = false;
            end;

            if type(v45) ~= "table" then
                v45 = nil;
            end;

            local v46;

            if LocalPlayer2 == nil or type(p44) ~= "table" then
                v46 = false;
            elseif p44.UserId == LocalPlayer2.UserId then
                v46 = true;
            elseif v45 == nil then
                v46 = false;
            else
                v46 = v45.UserId == LocalPlayer2.UserId;
            end;

            if not v46 then
                if LocalPlayer:GetAttribute("JBS_PracticeRoom") ~= nil then
                    return true;
                end;

                local u47 = u3.Screens and u3.Screens.Practice;
                local success, result = pcall(function() -- Line: 187
                    -- upvalues: u47 (copy)
                    local v48;

                    if u47 == nil or u47.InSession == nil then
                        v48 = false;
                    else
                        v48 = u47.InSession() == true;
                    end;

                    return v48;
                end);

                if success then
                    success = result == true;
                end;

                return success;
            end;
        end;

        return false;
    end;

    local function practiceToast(p49) -- Line: 193
        -- upvalues: Songs (ref), u5 (copy), u3 (copy)
        local v50 = (type(p49.Name) ~= "string" or p49.Name == "") and "Someone" or p49.Name;
        local v51 = Songs.ById[p49.SongId or ""];
        local Title = p49.Title;

        if Title then
            v51 = Title;
        elseif v51 then
            v51 = v51.Title;
        end;

        local v52;

        if type(p49) == "table" then
            v52 = p49.Partner;
        else
            v52 = false;
        end;

        if type(v52) ~= "table" then
            v52 = nil;
        end;

        local v53;

        if v52 then
            local v54;

            if type(v52.Name) == "string" and v52.Name ~= "" then
                v54 = v52.Name;
            else
                v54 = nil;
            end;

            if v54 and v50 ~= "Someone" then
                v50 = v50 .. " & " .. v54;
            else
                v50 = v54 or v50;
            end;

            v53 = "Duet";
        else
            v53 = "Featured Encore";
        end;

        local v55 = u5;
        v55.Toasts = v55.Toasts + 1;
        local Toast = u3.Toast;
        local v56;

        if v51 then
            v56 = string.format("%s\'s %s is on stage: %s. Keep practicing!", v50, v53, v51);
        else
            v56 = string.format("%s\'s %s is on stage. Keep practicing!", v50, v53);
        end;

        Toast(v56, "Info");
    end;

    local function stopOwnThings(p57) -- Line: 211
        -- upvalues: Players (ref), u3 (copy), u4 (copy)
        local LocalPlayer = Players.LocalPlayer;
        local v58;

        if type(p57) == "table" then
            v58 = p57.Partner;
        else
            v58 = false;
        end;

        if type(v58) ~= "table" then
            v58 = nil;
        end;

        local v59;

        if LocalPlayer == nil or type(p57) ~= "table" then
            v59 = false;
        elseif p57.UserId == LocalPlayer.UserId then
            v59 = true;
        elseif v58 == nil then
            v59 = false;
        else
            v59 = v58.UserId == LocalPlayer.UserId;
        end;

        if v59 then
            local World = u3.Screens.World;

            if World and World.PracticeTaken then
                World.PracticeTaken();
            end;
        end;

        local Gameplay = u4.Gameplay;

        for _, v in { "StopPractice", "StopPreview", "StopReplay" } do
            if Gameplay and Gameplay[v] then
                pcall(Gameplay[v], Gameplay);
            end;
        end;

        if v59 then
            u3.CloseAll();
        end;
    end;

    local function faceStage(p60) -- Line: 233
        -- upvalues: Players (ref)
        local LocalPlayer = Players.LocalPlayer;
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v61 = LocalPlayer and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
        local JazzClub = workspace:FindFirstChild("JazzClub");

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("Stage");
        end;

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("Markers");
        end;

        local v62;

        if JazzClub then
            v62 = JazzClub:FindFirstChild((tostring(p60.Chair)));
        else
            v62 = JazzClub;
        end;

        if workspace_CurrentCamera and (v61 and (v62 and v62:IsA("BasePart"))) then
            local LocalPlayer2 = Players.LocalPlayer;
            local v63;

            if type(p60) == "table" then
                v63 = p60.Partner;
            else
                v63 = false;
            end;

            if type(v63) ~= "table" then
                v63 = nil;
            end;

            local v64;

            if LocalPlayer2 == nil or type(p60) ~= "table" then
                v64 = false;
            elseif p60.UserId == LocalPlayer2.UserId then
                v64 = true;
            elseif v63 == nil then
                v64 = false;
            else
                v64 = v63.UserId == LocalPlayer2.UserId;
            end;

            if not v64 and workspace_CurrentCamera.CameraType == Enum.CameraType.Custom then
                local v65 = v62.Position + Vector3.new(0, 4, 0);
                local v66;

                if type(p60) == "table" then
                    v66 = p60.Partner;
                else
                    v66 = false;
                end;

                if type(v66) ~= "table" then
                    v66 = nil;
                end;

                if v66 then
                    v66 = JazzClub:FindFirstChild((tostring(v66.Chair)));
                end;

                if v66 and v66:IsA("BasePart") then
                    v65 = (v62.Position + v66.Position) / 2 + Vector3.new(0, 4, 0);
                end;

                local v67 = v61.Position + Vector3.new(0, 2, 0);

                if (v65 - v67).Magnitude > 4 then
                    workspace_CurrentCamera.CFrame = CFrame.lookAt(v67 - (v65 - v67).Unit * 8, v65);
                end;
            end;
        end;
    end;

    local u68 = nil;
    local u69 = nil;

    local function step() -- Line: 260
        -- upvalues: u4 (copy), State (copy), u5 (copy), practicing (copy), EncoreCurtain (ref), u9 (copy), Kit (copy), u6 (copy), u7 (copy), u3 (copy), stopOwnThings (copy), faceStage (copy), u68 (ref), u69 (ref)
        local v70;

        if u4.Clock and u4.Clock.ServerNow then
            v70 = u4.Clock.ServerNow();
        else
            v70 = workspace:GetServerTimeNow();
        end;

        local v71 = State.Current and State.Current.Encore;
        local v72 = false;
        local Words = u5.Words;

        if Words then
            local v73;

            if State.Phase() == "EncoreIntro" and (type(v71) == "table" and v71.Id == Words.Id) then
                v73 = not practicing(v71);
            else
                v73 = false;
            end;

            local v74 = not v73 and 0 or EncoreCurtain.Banner(v70, Words.Shown, v71.FadeAt);
            u9.GroupTransparency = 1 - v74;

            if u9.Visible ~= (v74 > 0) then
                u9.Visible = v74 > 0;
                Kit.overLanes("Encore", v74 > 0);
            end;

            if v73 and (type(v71.FadeAt) ~= "number" or v70 < v71.FadeAt) and os.clock() - Words.Local < EncoreCurtain.Safety then
                v72 = true;
            else
                u5.Words = nil;
                u9.GroupTransparency = 1;

                if u9.Visible ~= false then
                    u9.Visible = false;
                    Kit.overLanes("Encore", false);
                end;
            end;
        end;

        local Fade = u5.Fade;

        if Fade then
            local v75;

            if type(v71) == "table" then
                v75 = v71.Id == Fade.Id;
            else
                v75 = false;
            end;

            if v75 and (Fade.Enc ~= v71 and v71.FadeAt == Fade.FadeAt) then
                local v76;

                if type(v71.BackAt) == "number" then
                    v76 = v71.BackAt;
                else
                    v76 = Fade.BackAt;
                end;

                Fade.Enc = v71;
                Fade.BackAt = v76;
            elseif not v75 and v70 < EncoreCurtain.Back(Fade.FadeAt, Fade.BackAt) then
                local v77;

                if v70 <= Fade.FadeAt then
                    v77 = nil;
                else
                    v77 = v70;
                end;

                Fade.BackAt = v77;

                if v70 <= Fade.FadeAt then
                    u5.Fade = nil;
                    Fade.FadeAt = (1 / 0);
                end;
            end;

            local v78 = EncoreCurtain.Black(v70, Fade.FadeAt, Fade.BackAt);

            if Fade.From and not EncoreCurtain.Closed(v70, Fade.FadeAt) then
                v78 = math.max(v78, Fade.From);
            end;

            local v79 = practicing(Fade.Enc);

            if v79 then
                v78 = 0;

                if EncoreCurtain.Closed(v70, Fade.FadeAt) then
                    Fade.Stopped = true;
                    Fade.Faced = true;
                end;
            end;

            if v78 ~= u5.Black then
                u5.Black = v78;
                u6.Enabled = v78 > 0;
                u7.BackgroundTransparency = 1 - v78;
            end;

            if u5.Black > 0 then
                local v80 = u3.HoldToastsUntil or 0;
                local v81 = os.clock() + 0.5;
                u3.HoldToastsUntil = math.max(v80, v81);
            end;

            if not (Fade.Outro or (v79 or not EncoreCurtain.Closed(v70, Fade.FadeAt))) then
                if not Fade.Stopped then
                    Fade.Stopped = true;
                    stopOwnThings(Fade.Enc);
                end;

                if not Fade.Faced and EncoreCurtain.Back(Fade.FadeAt, Fade.BackAt) - 0.05 <= v70 then
                    Fade.Faced = true;
                    faceStage(Fade.Enc);
                end;
            end;

            if u5.Fade == Fade and (not EncoreCurtain.Done(v70, Fade.FadeAt, Fade.BackAt) and os.clock() - Fade.Local <= EncoreCurtain.Safety + 8) then
                v72 = true;
            else
                u5.Fade = nil;

                if u5.Black ~= 0 then
                    u5.Black = 0;
                    u6.Enabled = false;
                    u7.BackgroundTransparency = 1;
                end;
            end;
        end;

        if not v72 and u68 then
            u68:Disconnect();
            u68 = nil;
            u69();
        end;
    end;

    u69 = function() -- Line: 333, Name: check
        -- upvalues: State (copy), u4 (copy), u5 (copy), EncoreCurtain (ref), practicing (copy), practiceToast (copy), showBanner (copy), u68 (ref), RunService (ref), step (copy), u9 (copy), Kit (copy), u6 (copy), u7 (copy)
        local v82 = State.Current and State.Current.Encore;

        if type(v82) == "table" then
            local v83 = State.Phase();
            local v84;

            if u4.Clock and u4.Clock.ServerNow then
                v84 = u4.Clock.ServerNow();
            else
                v84 = workspace:GetServerTimeNow();
            end;

            local v85 = tostring(v82.Id) .. ":" .. tostring(v82.FadeAt);

            if v83 == "EncoreIntro" and (u5.ShownKey ~= v85 and (type(v82.FadeAt) ~= "number" or v84 < v82.FadeAt - EncoreCurtain.BannerFade)) then
                u5.ShownKey = v85;

                if practicing(v82) then
                    practiceToast(v82);
                else
                    u5.Words = {
                        Id = v82.Id,
                        Shown = v84,
                        Local = os.clock()
                    };
                    showBanner(v82);
                end;
            end;

            if type(v82.FadeAt) == "number" and v85 ~= u5.FadeKey then
                u5.FadeKey = v85;

                if not EncoreCurtain.Done(v84, v82.FadeAt, v82.BackAt) then
                    local v86 = u5;
                    v86.Fades = v86.Fades + 1;
                    local v87 = {
                        Id = v82.Id,
                        Enc = v82,
                        FadeAt = v82.FadeAt,
                        BackAt = v82.BackAt,
                        Local = os.clock(),
                        Outro = v83 == "EncoreOutro"
                    };
                    local v88;

                    if u5.Black > 0 then
                        v88 = u5.Black;
                    else
                        v88 = nil;
                    end;

                    v87.From = v88;
                    u5.Fade = v87;
                end;
            end;
        end;

        if (u5.Words or u5.Fade) and not u68 then
            u68 = RunService.RenderStepped:Connect(function() -- Line: 357
                -- upvalues: step (ref), u5 (ref), u9 (ref), Kit (ref), u6 (ref), u7 (ref)
                local success, result = pcall(step);

                if not success then
                    warn("[JBS] encore show:", result);
                    u5.Words = nil;
                    u5.Fade = nil;
                    u9.GroupTransparency = 1;

                    if u9.Visible ~= false then
                        u9.Visible = false;
                        Kit.overLanes("Encore", false);
                    end;

                    if u5.Black ~= 0 then
                        u5.Black = 0;
                        u6.Enabled = false;
                        u7.BackgroundTransparency = 1;
                    end;
                end;
            end);
        end;
    end;

    State.Changed:Connect(u69);
    State.PhaseChanged:Connect(u69);
    u69();

    function u1.Rehearse(p89) -- Line: 373
        -- upvalues: u4 (copy), Players (ref), Config (ref), showBanner (copy), RunService (ref), EncoreCurtain (ref), u9 (copy), Kit (copy), u5 (copy), u6 (copy), u7 (copy)
        local v90 = type(p89) ~= "table" and {} or p89;
        local u91;

        if u4.Clock and u4.Clock.ServerNow then
            u91 = u4.Clock.ServerNow();
        else
            u91 = workspace:GetServerTimeNow();
        end;

        local u92 = {
            UserId = 0,
            Chair = "ALTO_LEAD",
            Id = "rehearse" .. u91,
            Name = v90.name or Players.LocalPlayer.DisplayName,
            Title = v90.title or "Take Five",
            Difficulty = v90.difficulty or Config.DefaultDifficulty,
            FadeAt = u91 + 3.4,
            BackAt = u91 + 4.8
        };
        showBanner(u92);
        local u93 = nil;
        u93 = RunService.RenderStepped:Connect(function() -- Line: 380
            -- upvalues: u4 (ref), EncoreCurtain (ref), u91 (copy), u92 (copy), u9 (ref), Kit (ref), u5 (ref), u6 (ref), u7 (ref), u93 (ref)
            local v94;

            if u4.Clock and u4.Clock.ServerNow then
                v94 = u4.Clock.ServerNow();
            else
                v94 = workspace:GetServerTimeNow();
            end;

            local v95 = EncoreCurtain.Banner(v94, u91, u92.FadeAt);
            u9.GroupTransparency = 1 - v95;

            if u9.Visible ~= (v95 > 0) then
                u9.Visible = v95 > 0;
                Kit.overLanes("Encore", v95 > 0);
            end;

            local v96 = EncoreCurtain.Black(v94, u92.FadeAt, u92.BackAt);

            if v96 ~= u5.Black then
                u5.Black = v96;
                u6.Enabled = v96 > 0;
                u7.BackgroundTransparency = 1 - v96;
            end;

            if EncoreCurtain.Done(v94, u92.FadeAt, u92.BackAt) then
                u93:Disconnect();
                u9.GroupTransparency = 1;

                if u9.Visible ~= false then
                    u9.Visible = false;
                    Kit.overLanes("Encore", false);
                end;

                if u5.Black ~= 0 then
                    u5.Black = 0;
                    u6.Enabled = false;
                    u7.BackgroundTransparency = 1;
                end;
            end;
        end);

        return true;
    end;

    function u1.DevState() -- Line: 392
        -- upvalues: u5 (copy), u9 (copy), u14 (ref), u15 (copy), u13 (copy), practicing (copy), State (copy)
        local Fade = u5.Fade;
        local v97 = {
            Black = u5.Black,
            Banner = u9.Visible,
            Lines = { u14, u15.Text },
            Rich = u13.Text,
            Banners = u5.Banners,
            Fades = u5.Fades,
            Toasts = u5.Toasts
        };
        v97.Practicing = practicing(State.Current and State.Current.Encore);
        local v98;

        if Fade then
            v98 = Fade.FadeAt;
        else
            v98 = Fade;
        end;

        v97.FadeAt = v98;
        local v99;

        if Fade then
            v99 = Fade.BackAt;
        else
            v99 = Fade;
        end;

        v97.BackAt = v99;

        if Fade then
            Fade = Fade.Outro;
        end;

        v97.Outro = Fade;
        v97.At = {
            u9.AbsolutePosition.X,
            u9.AbsolutePosition.Y,
            u9.AbsoluteSize.X,
            u9.AbsoluteSize.Y
        };

        return v97;
    end;
end;

return u1;