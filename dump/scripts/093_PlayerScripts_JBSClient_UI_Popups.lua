-- Decompiled with Potassium's decompiler.

local AvatarEditorService = game:GetService("AvatarEditorService");
local GuiService = game:GetService("GuiService");
local MarketplaceService = game:GetService("MarketplaceService");
local RunService = game:GetService("RunService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local PopupRules = require(Shared.PopupRules);
local Products = require(Shared.Products);
local Community = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Community"));
local success, result = pcall(function() -- Line: 39
    local Core = script.Parent.Parent:FindFirstChild("Core");

    if Core then
        Core = Core:FindFirstChild("FunnelReport");
    end;

    if Core then
        Core = require(Core);
    end;

    return Core;
end);

if not success or type(result) ~= "table" then
    result = nil;
end;

local u1 = {};
local Starter = Products.Starter;
local u2 = {
    Active = true,
    Returning = true,
    Queued = true,
    Saved = true
};

function u1.Start(u3, u4) -- Line: 59
    -- upvalues: RunService (copy), Products (copy), Starter (copy), result (ref), Community (copy), GuiService (copy), u2 (copy), PopupRules (copy), AvatarEditorService (copy), MarketplaceService (copy), u1 (copy)
    local Kit = u3.Kit;
    local State = u4.State;
    local u5 = RunService:IsStudio();
    local u6 = Products.ByKey[Starter];
    local u7 = {
        CalmSince = nil,
        LastOwnAt = nil,
        FavOpen = false,
        FavAt = 0,
        Showing = nil,
        LastWhy = nil,
        LastError = nil,
        FavResult = nil,
        Running = false,
        ResultsGot = nil,
        Waiting = {},
        Done = {},
        Reports = {},
        ShownIn = {},
        Answers = {}
    };

    local function shownIn(p8, p9) -- Line: 69
        -- upvalues: u7 (copy), State (copy)
        local ShownIn = u7.ShownIn;
        local v10 = {
            Phase = State.Phase()
        };
        local v11 = State.TimeLeft() * 10;
        v10.Left = math.floor(v11) / 10;
        v10.Forced = p9 == true;
        ShownIn[p8] = v10;
    end;

    local function track(p12) -- Line: 75
        -- upvalues: result (ref)
        if result then
            pcall(result.Step, p12);
        end;
    end;

    local function newAnswer(p13) -- Line: 81
        -- upvalues: result (ref), track (copy), u7 (copy)
        if not result then
            return nil;
        end;

        local success2, result2 = pcall(result.NewAnswer, track);

        if not success2 or type(result2) ~= "table" then
            return nil;
        end;

        u7.Answers[p13] = result2;

        return result2;
    end;

    local function answer(p14, p15) -- Line: 92
        if p14 and p15 then
            pcall(p14.Answer, p15);
        end;
    end;

    local function shownTaken(p16) -- Line: 97
        if p16 then
            pcall(p16.ShownTaken);
        end;
    end;

    local function shown(p17) -- Line: 104
        local v18;

        if p17 == nil then
            v18 = false;
        else
            v18 = p17:IsA("GuiObject") and p17.Visible and p17.AbsoluteSize.Y > 1;
        end;

        return v18;
    end;

    local u19 = {
        Banners = true,
        SoloResults = true
    };

    local function cardUp(p20) -- Line: 109
        -- upvalues: u3 (copy), u19 (copy)
        for _, v in { u3.Layers.Overlay, u3.Layers.Modal } do
            local v21;

            if v then
                v21 = v:FindFirstChild(p20);
            else
                v21 = v;
            end;

            if v21 and (v21:IsA("GuiObject") and v21.Visible) then
                if not u19[p20] then
                    local v22;

                    if v21 == nil then
                        v22 = false;
                    else
                        v22 = v21:IsA("GuiObject") and v21.Visible and v21.AbsoluteSize.Y > 1;
                    end;

                    return v22;
                end;

                for _, child in v21:GetChildren() do
                    local v23;

                    if child == nil then
                        v23 = false;
                    else
                        v23 = child:IsA("GuiObject") and child.Visible and child.AbsoluteSize.Y > 1;
                    end;

                    if v23 then
                        return true;
                    end;
                end;
            end;
        end;

        return false;
    end;

    local function popupUp() -- Line: 125
        -- upvalues: u7 (copy), Community (ref), u3 (copy), cardUp (copy), GuiService (ref)
        if u7.FavOpen or Community.Open then
            return true;
        end;

        local v24 = u3.Screens and u3.Screens.Toasts;

        if v24 and (v24.ModalOpen and v24.ModalOpen()) then
            return true;
        end;

        if cardUp("AfkBanner") or cardUp("Banners") then
            return true;
        end;

        local success2, result2 = pcall(function() -- Line: 137
            -- upvalues: GuiService (ref)
            return GuiService.MenuIsOpen;
        end);

        if success2 then
            success2 = result2 == true;
        end;

        return success2;
    end;

    local function toastCard() -- Line: 142
        -- upvalues: u3 (copy)
        local v25 = u3.Screens and u3.Screens.Toasts;
        local v26;

        if v25 == nil or v25.CardOpen == nil then
            v26 = false;
        else
            v26 = v25.CardOpen() == true;
        end;

        return v26;
    end;

    local function coachUp() -- Line: 146
        -- upvalues: u3 (copy)
        if not u3.Arrived then
            return true;
        end;

        local v27;

        if u3.Coach == nil or u3.Coach.Active == nil then
            v27 = false;
        else
            v27 = u3.Coach.Active() ~= nil;
        end;

        return v27;
    end;

    local function inBand() -- Line: 152
        -- upvalues: u2 (ref), State (copy)
        return u2[State.MyState()] == true;
    end;

    local function reveal() -- Line: 157
        -- upvalues: u3 (copy), u7 (copy)
        local os_clock_ret = os.clock();

        if os_clock_ret < (u3.HoldToastsUntil or 0) then
            return true;
        end;

        local ResultsGot = u7.ResultsGot;
        local v28;

        if ResultsGot == nil or os_clock_ret - ResultsGot >= 3 then
            v28 = false;
        else
            v28 = (u3.ResultsAt or 0) < ResultsGot;
        end;

        return v28;
    end;

    local function context() -- Line: 165
        -- upvalues: u3 (copy), State (copy), u7 (copy), popupUp (copy), cardUp (copy), u2 (ref)
        local Stack = u3.Stack;
        local v29 = {
            Phase = State.Phase(),
            Left = State.TimeLeft(),
            Playing = u3.Playing == true,
            Windows = #Stack
        };
        local v30;

        if #Stack == 1 then
            v30 = Stack[1].Name == "Results";
        else
            v30 = false;
        end;

        v29.ResultsWindow = v30;
        local os_clock_ret = os.clock();
        local v31;

        if os_clock_ret < (u3.HoldToastsUntil or 0) then
            v31 = true;
        else
            local ResultsGot = u7.ResultsGot;

            if ResultsGot == nil or os_clock_ret - ResultsGot >= 3 then
                v31 = false;
            else
                v31 = (u3.ResultsAt or 0) < ResultsGot;
            end;
        end;

        v29.Reveal = v31;
        v29.Popup = popupUp();
        v29.Hint = cardUp("HintCard");
        local v32 = u3.Screens and u3.Screens.Toasts;
        local v33;

        if v32 == nil or v32.CardOpen == nil then
            v33 = false;
        else
            v33 = v32.CardOpen() == true;
        end;

        v29.Card = v33;
        local v34;

        if u3.Arrived then
            if u3.Coach == nil or u3.Coach.Active == nil then
                v34 = false;
            else
                v34 = u3.Coach.Active() ~= nil;
            end;
        else
            v34 = true;
        end;

        v29.Coach = v34;
        v29.Encore = State.EncoreOn();
        v29.Solo = cardUp("SoloWords") or cardUp("SoloResults");
        v29.InBand = u2[State.MyState()] == true;

        return v29;
    end;

    local function report(u35, u36, u37) -- Line: 177
        -- upvalues: u4 (copy), u7 (copy)
        task.spawn(function() -- Line: 178
            -- upvalues: u4 (ref), u35 (copy), u36 (copy), u7 (ref), u37 (copy)
            local v38 = nil;

            for i = 1, 3 do
                local success2, result2 = pcall(u4.Actions.Call, "Popup", {
                    kind = u35,
                    result = u36
                });
                v38 = not success2 and {
                    ok = false,
                    err = tostring(result2)
                } or result2;

                if v38.ok or v38.err ~= "Please wait..." and (v38.err ~= "One moment, please." and (v38.err ~= "Slow down a little." and v38.err ~= "Connection problem. Try again.")) then
                    break;
                end;

                task.wait(i * 2);
                local _ = i;
            end;

            local Reports = u7.Reports;
            local v39 = {
                Kind = u35,
                Result = u36
            };
            local v40;

            if v38 then
                v40 = v38.ok;
            else
                v40 = v38;
            end;

            v39.Ok = v40;
            local v41;

            if v38 then
                v41 = v38.err;
            else
                v41 = v38;
            end;

            v39.Err = v41;
            local v42;

            if v38 then
                v42 = v38.data;
            else
                v42 = v38;
            end;

            v39.Data = v42;
            table.insert(Reports, v39);

            if #u7.Reports > 6 then
                table.remove(u7.Reports, 1);
            end;

            if u37 and (v38 and v38.ok) then
                pcall(u37);
            end;
        end);
    end;

    local function favoriteClosed() -- Line: 200
        -- upvalues: u7 (copy)
        if u7.FavOpen then
            u7.FavOpen = false;
            u7.LastOwnAt = os.clock();
        end;

        if u7.Showing == "Favorite" then
            u7.Showing = nil;
        end;
    end;

    local function showFavorite(p43) -- Line: 209
        -- upvalues: u7 (copy), PopupRules (ref), context (copy), shownIn (copy), result (ref), track (copy), u4 (copy), AvatarEditorService (ref)
        local game_PlaceId = game.PlaceId;

        if game_PlaceId == 0 then
            u7.LastError = "No place id: an unpublished place has nothing to favorite";
            u7.Showing = nil;

            return;
        end;

        if not (p43 or PopupRules.Calm("Favorite", (context()))) then
            u7.Done.Favorite = nil;
            u7.Waiting.Favorite = {
                At = os.clock()
            };
            u7.Showing = nil;
            u7.LastWhy = "MomentPassed";

            return;
        end;

        local os_clock_ret = os.clock();
        u7.FavOpen = true;
        u7.FavAt = os_clock_ret;
        local FavAt = u7.FavAt;
        shownIn("Favorite", p43);
        local u44;

        if result then
            local v45;
            v45, u44 = pcall(result.NewAnswer, track);

            if v45 and type(u44) == "table" then
                u7.Answers.Favorite = u44;
            else
                u44 = nil;
            end;
        else
            u44 = nil;
        end;

        local u46 = false;

        local function seen() -- Line: 234
            -- upvalues: u46 (ref), u44 (copy), u4 (ref), u7 (ref)
            if not u46 then
                u46 = true;

                local function u48() -- Line: 237
                    -- upvalues: u44 (ref)
                    local v47 = u44;

                    if v47 then
                        pcall(v47.ShownTaken);
                    end;
                end;

                local u49 = "Favorite";
                local u50 = "Shown";
                task.spawn(function() -- Line: 178
                    -- upvalues: u4 (ref), u49 (copy), u50 (copy), u7 (ref), u48 (copy)
                    local v51 = nil;

                    for i = 1, 3 do
                        local success2, result2 = pcall(u4.Actions.Call, "Popup", {
                            kind = u49,
                            result = u50
                        });
                        v51 = not success2 and {
                            ok = false,
                            err = tostring(result2)
                        } or result2;

                        if v51.ok or v51.err ~= "Please wait..." and (v51.err ~= "One moment, please." and (v51.err ~= "Slow down a little." and v51.err ~= "Connection problem. Try again.")) then
                            break;
                        end;

                        task.wait(i * 2);
                        local _ = i;
                    end;

                    local Reports = u7.Reports;
                    local v52 = {
                        Kind = u49,
                        Result = u50
                    };
                    local v53;

                    if v51 then
                        v53 = v51.ok;
                    else
                        v53 = v51;
                    end;

                    v52.Ok = v53;
                    local v54;

                    if v51 then
                        v54 = v51.err;
                    else
                        v54 = v51;
                    end;

                    v52.Err = v54;
                    local v55;

                    if v51 then
                        v55 = v51.data;
                    else
                        v55 = v51;
                    end;

                    v52.Data = v55;
                    table.insert(Reports, v52);

                    if #u7.Reports > 6 then
                        table.remove(u7.Reports, 1);
                    end;

                    if u48 and (v51 and v51.ok) then
                        pcall(u48);
                    end;
                end);
            end;
        end;

        local u56 = nil;
        u56 = AvatarEditorService.PromptSetFavoriteCompleted:Connect(function(p57) -- Line: 243
            -- upvalues: u56 (ref), u7 (ref), FavAt (copy), u46 (ref), u44 (copy), u4 (ref), result (ref)
            u56:Disconnect();
            local v58;

            if typeof(p57) == "EnumItem" then
                v58 = p57.Name;
            else
                v58 = tostring(p57);
            end;

            u7.FavResult = v58;

            if u7.FavAt ~= FavAt then
                return;
            end;

            if u7.FavResult == "Failed" then
                u7.LastError = "PromptSetFavorite: Failed (not saved; tried again next visit)";
            elseif not u46 then
                u46 = true;

                local function u60() -- Line: 237
                    -- upvalues: u44 (ref)
                    local v59 = u44;

                    if v59 then
                        pcall(v59.ShownTaken);
                    end;
                end;

                local u61 = "Favorite";
                local u62 = "Shown";
                task.spawn(function() -- Line: 178
                    -- upvalues: u4 (ref), u61 (copy), u62 (copy), u7 (ref), u60 (copy)
                    local v63 = nil;

                    for i = 1, 3 do
                        local success2, result2 = pcall(u4.Actions.Call, "Popup", {
                            kind = u61,
                            result = u62
                        });
                        v63 = not success2 and {
                            ok = false,
                            err = tostring(result2)
                        } or result2;

                        if v63.ok or v63.err ~= "Please wait..." and (v63.err ~= "One moment, please." and (v63.err ~= "Slow down a little." and v63.err ~= "Connection problem. Try again.")) then
                            break;
                        end;

                        task.wait(i * 2);
                        local _ = i;
                    end;

                    local Reports = u7.Reports;
                    local v64 = {
                        Kind = u61,
                        Result = u62
                    };
                    local v65;

                    if v63 then
                        v65 = v63.ok;
                    else
                        v65 = v63;
                    end;

                    v64.Ok = v65;
                    local v66;

                    if v63 then
                        v66 = v63.err;
                    else
                        v66 = v63;
                    end;

                    v64.Err = v66;
                    local v67;

                    if v63 then
                        v67 = v63.data;
                    else
                        v67 = v63;
                    end;

                    v64.Data = v67;
                    table.insert(Reports, v64);

                    if #u7.Reports > 6 then
                        table.remove(u7.Reports, 1);
                    end;

                    if u60 and (v63 and v63.ok) then
                        pcall(u60);
                    end;
                end);
            end;

            if result then
                local success2, result2 = pcall(result.FavoriteStep, u7.FavResult);
                local v68 = u44;
                local v69 = success2 and result2 and result2 or nil;

                if v68 and v69 then
                    pcall(v68.Answer, v69);
                end;
            end;

            if u7.FavOpen then
                u7.FavOpen = false;
                u7.LastOwnAt = os.clock();
            end;

            if u7.Showing == "Favorite" then
                u7.Showing = nil;
            end;
        end);
        local success2, result2 = pcall(function() -- Line: 262
            -- upvalues: AvatarEditorService (ref), game_PlaceId (copy)
            AvatarEditorService:PromptSetFavorite(game_PlaceId, Enum.AvatarItemType.Asset, true);
        end);

        if success2 then
            task.delay(PopupRules.PromptMaxSeconds, function() -- Line: 272
                -- upvalues: u7 (ref), FavAt (copy), u56 (ref), u46 (ref), u44 (copy), u4 (ref)
                if u7.FavOpen and u7.FavAt == FavAt then
                    u56:Disconnect();

                    if not u46 then
                        u46 = true;

                        local function u71() -- Line: 237
                            -- upvalues: u44 (ref)
                            local v70 = u44;

                            if v70 then
                                pcall(v70.ShownTaken);
                            end;
                        end;

                        local u72 = "Favorite";
                        local u73 = "Shown";
                        task.spawn(function() -- Line: 178
                            -- upvalues: u4 (ref), u72 (copy), u73 (copy), u7 (ref), u71 (copy)
                            local v74 = nil;

                            for i = 1, 3 do
                                local success3, result3 = pcall(u4.Actions.Call, "Popup", {
                                    kind = u72,
                                    result = u73
                                });
                                v74 = not success3 and {
                                    ok = false,
                                    err = tostring(result3)
                                } or result3;

                                if v74.ok or v74.err ~= "Please wait..." and (v74.err ~= "One moment, please." and (v74.err ~= "Slow down a little." and v74.err ~= "Connection problem. Try again.")) then
                                    break;
                                end;

                                task.wait(i * 2);
                                local _ = i;
                            end;

                            local Reports = u7.Reports;
                            local v75 = {
                                Kind = u72,
                                Result = u73
                            };
                            local v76;

                            if v74 then
                                v76 = v74.ok;
                            else
                                v76 = v74;
                            end;

                            v75.Ok = v76;
                            local v77;

                            if v74 then
                                v77 = v74.err;
                            else
                                v77 = v74;
                            end;

                            v75.Err = v77;
                            local v78;

                            if v74 then
                                v78 = v74.data;
                            else
                                v78 = v74;
                            end;

                            v75.Data = v78;
                            table.insert(Reports, v75);

                            if #u7.Reports > 6 then
                                table.remove(u7.Reports, 1);
                            end;

                            if u71 and (v74 and v74.ok) then
                                pcall(u71);
                            end;
                        end);
                    end;

                    local v79 = u44;

                    if v79 then
                        pcall(v79.Answer, "PopupFavoriteNoAnswer");
                    end;

                    if u7.FavOpen then
                        u7.FavOpen = false;
                        u7.LastOwnAt = os.clock();
                    end;

                    if u7.Showing == "Favorite" then
                        u7.Showing = nil;
                    end;
                end;
            end);

            return;
        end;

        u56:Disconnect();
        u7.LastError = "PromptSetFavorite: " .. tostring(result2);
        u7.FavOpen = false;
        u7.Showing = nil;
    end;

    local function showCommunity(p80) -- Line: 283
        -- upvalues: PopupRules (ref), context (copy), u7 (copy), shownIn (copy), u4 (copy), Community (ref)
        if not (p80 or PopupRules.Calm("Community", (context()))) then
            u7.Done.Community = nil;
            u7.Waiting.Community = {
                At = os.clock()
            };
            u7.Showing = nil;
            u7.LastWhy = "MomentPassed";

            return;
        end;

        shownIn("Community", p80);
        local u81 = false;
        task.delay(PopupRules.PromptMaxSeconds, function(p82, p83) -- Line: 294, Name: finish
            -- upvalues: u81 (ref), u7 (ref), u4 (ref)
            if u81 then
                return;
            end;

            u81 = true;
            u7.JoinResult = p82;

            if p82 then
                local u84 = p82 == "AlreadyMember" and "Already" or "Shown";
                local u85 = "Community";
                local u86 = nil;
                task.spawn(function() -- Line: 178
                    -- upvalues: u4 (ref), u85 (copy), u84 (copy), u7 (ref), u86 (copy)
                    local v87 = nil;

                    for i = 1, 3 do
                        local success2, result2 = pcall(u4.Actions.Call, "Popup", {
                            kind = u85,
                            result = u84
                        });
                        v87 = not success2 and {
                            ok = false,
                            err = tostring(result2)
                        } or result2;

                        if v87.ok or v87.err ~= "Please wait..." and (v87.err ~= "One moment, please." and (v87.err ~= "Slow down a little." and v87.err ~= "Connection problem. Try again.")) then
                            break;
                        end;

                        task.wait(i * 2);
                        local _ = i;
                    end;

                    local Reports = u7.Reports;
                    local v88 = {
                        Kind = u85,
                        Result = u84
                    };
                    local v89;

                    if v87 then
                        v89 = v87.ok;
                    else
                        v89 = v87;
                    end;

                    v88.Ok = v89;
                    local v90;

                    if v87 then
                        v90 = v87.err;
                    else
                        v90 = v87;
                    end;

                    v88.Err = v90;
                    local v91;

                    if v87 then
                        v91 = v87.data;
                    else
                        v91 = v87;
                    end;

                    v88.Data = v91;
                    table.insert(Reports, v88);

                    if #u7.Reports > 6 then
                        table.remove(u7.Reports, 1);
                    end;

                    if u86 and (v87 and v87.ok) then
                        pcall(u86);
                    end;
                end);
            else
                u7.LastError = "PromptJoinAsync: " .. tostring(p83) .. " (not saved; tried again next visit)";
            end;

            u7.LastOwnAt = os.clock();

            if u7.Showing == "Community" then
                u7.Showing = nil;
            end;
        end, "NoAnswer");
        local v92, v93 = Community.Prompt();

        if not u81 then
            u81 = true;
            u7.JoinResult = v92;

            if v92 then
                local u94 = v92 == "AlreadyMember" and "Already" or "Shown";
                local u95 = "Community";
                local u96 = nil;
                task.spawn(function() -- Line: 178
                    -- upvalues: u4 (ref), u95 (copy), u94 (copy), u7 (ref), u96 (copy)
                    local v97 = nil;

                    for i = 1, 3 do
                        local success2, result2 = pcall(u4.Actions.Call, "Popup", {
                            kind = u95,
                            result = u94
                        });
                        v97 = not success2 and {
                            ok = false,
                            err = tostring(result2)
                        } or result2;

                        if v97.ok or v97.err ~= "Please wait..." and (v97.err ~= "One moment, please." and (v97.err ~= "Slow down a little." and v97.err ~= "Connection problem. Try again.")) then
                            break;
                        end;

                        task.wait(i * 2);
                        local _ = i;
                    end;

                    local Reports = u7.Reports;
                    local v98 = {
                        Kind = u95,
                        Result = u94
                    };
                    local v99;

                    if v97 then
                        v99 = v97.ok;
                    else
                        v99 = v97;
                    end;

                    v98.Ok = v99;
                    local v100;

                    if v97 then
                        v100 = v97.err;
                    else
                        v100 = v97;
                    end;

                    v98.Err = v100;
                    local v101;

                    if v97 then
                        v101 = v97.data;
                    else
                        v101 = v97;
                    end;

                    v98.Data = v101;
                    table.insert(Reports, v98);

                    if #u7.Reports > 6 then
                        table.remove(u7.Reports, 1);
                    end;

                    if u96 and (v97 and v97.ok) then
                        pcall(u96);
                    end;
                end);
            else
                u7.LastError = "PromptJoinAsync: " .. tostring(v93) .. " (not saved; tried again next visit)";
            end;

            u7.LastOwnAt = os.clock();

            if u7.Showing == "Community" then
                u7.Showing = nil;
            end;
        end;
    end;

    local u102 = nil;
    local u103 = nil;
    local u104 = {};
    local u105 = 0;

    local function profile() -- Line: 318
        -- upvalues: State (copy)
        return State.Profile or {};
    end;

    local function owned() -- Line: 321
        -- upvalues: State (copy), u6 (copy)
        local v106 = (State.Profile or {}).Owned or {};

        for _, v in u6.Bundle.Looks do
            if v106[v] ~= true then
                return false;
            end;
        end;

        return true;
    end;

    local function over() -- Line: 330
        -- upvalues: u6 (copy)
        local Until = u6.Bundle.Until;
        local v107;

        if type(Until) == "number" then
            v107 = Until <= workspace:GetServerTimeNow();
        else
            v107 = false;
        end;

        return v107;
    end;

    local function bundleOk() -- Line: 335
        -- upvalues: u6 (copy), owned (copy), u5 (copy)
        if u6 and not owned() then
            local Until = u6.Bundle.Until;
            local v108;

            if type(Until) == "number" then
                v108 = Until <= workspace:GetServerTimeNow();
            else
                v108 = false;
            end;

            if not v108 then
                return u6.Id ~= 0 and true or u5;
            end;
        end;

        return false;
    end;

    local function refresh() -- Line: 341
        -- upvalues: u103 (ref)
        if u103 then
            u103.Refresh();
        end;
    end;

    local function build() -- Line: 346
        -- upvalues: u102 (ref), u3 (copy), Starter (ref), u103 (ref), u105 (ref), u7 (copy), Kit (copy), u4 (copy), refresh (copy), profile (copy), u104 (copy), MarketplaceService (ref)
        local ShopBundle = require(script.Parent:WaitForChild("ShopBundle"));
        local Shop = require(script.Parent:WaitForChild("Shop"));
        u102 = u3.Window({
            Name = "BundleOffer",
            Title = "Thanks for playing!",
            Subtitle = "Want the " .. (Starter == "StarterBundle" and "Diamond" or "Rudolph") .. " look?",
            MaxSize = Vector2.new(880, 410),

            Selection = function() -- Line: 352, Name: Selection
                -- upvalues: u103 (ref)
                return u103 and u103.Buy;
            end,

            OnClose = function() -- Line: 355, Name: OnClose
                -- upvalues: u105 (ref), u103 (ref), u7 (ref)
                u105 = u105 + 1;

                if u103 then
                    u103.SetNear(false);
                    u103.SetOpen(false);
                end;

                u7.LastOwnAt = os.clock();

                if u7.Showing == "Bundle" then
                    u7.Showing = nil;
                end;

                local Bundle = u7.Answers.Bundle;

                if Bundle then
                    pcall(Bundle.Answer, "PopupBundleClosed");
                end;
            end
        });
        local Body = u102.Body;
        local Frame = Kit.new("Frame", {
            Name = "Banner",
            BackgroundTransparency = 1,
            ZIndex = 7,
            Position = UDim2.fromOffset(4, 4),
            Size = UDim2.new(1, -8, 0, 200),
            Parent = Body
        });
        u103 = ShopBundle.new(u3, u4, Frame, {
            pending = function(p109, p110) -- Line: 374, Name: pending
                -- upvalues: Shop (copy), u3 (ref), refresh (ref)
                return Shop.Pending(u3, p109, p110, refresh);
            end,

            profile = profile,

            price = function(p111) -- Line: 378, Name: price
                -- upvalues: Kit (ref), u104 (ref)
                return "R$ " .. Kit.Format.Number(u104[p111.Key] or p111.Price);
            end,

            fetchPrice = function(u112) -- Line: 381, Name: fetchPrice
                -- upvalues: u4 (ref), MarketplaceService (ref), u104 (ref), u103 (ref)
                if u112.Id == 0 or u4.Mock then
                    return;
                end;

                task.spawn(function() -- Line: 385
                    -- upvalues: MarketplaceService (ref), u112 (copy), u104 (ref), u103 (ref)
                    local success2, result2 = pcall(function() -- Line: 386
                        -- upvalues: MarketplaceService (ref), u112 (ref)
                        return MarketplaceService:GetProductInfoAsync(u112.Id, Enum.InfoType.Product);
                    end);

                    if success2 and (type(result2) == "table" and type(result2.PriceInRobux) == "number") then
                        u104[u112.Key] = result2.PriceInRobux;

                        if u103 then
                            u103.Refresh();
                        end;
                    end;
                end);
            end
        });
        pcall(function() -- Line: 398
            -- upvalues: u103 (ref), u7 (ref)
            u103.Buy.Activated:Connect(function() -- Line: 399
                -- upvalues: u103 (ref), u7 (ref)
                local v113 = not u103.Buy:GetAttribute("Disabled") and u7.Answers.Bundle;

                if v113 then
                    pcall(v113.Answer, "PopupBundleBuyPressed");
                end;
            end);
        end);

        function u103.OnViewBuy() -- Line: 407
            -- upvalues: u7 (ref)
            local Bundle = u7.Answers.Bundle;

            if Bundle then
                pcall(Bundle.Answer, "PopupBundleBuyPressed");
            end;
        end;

        local u114 = Kit.button({
            Name = "NotNow",
            Text = "Not now",
            Style = "Ghost",
            TextSize = 18,
            Z = 8,
            Size = UDim2.fromOffset(220, 50),
            Anchor = Vector2.new(0.5, 1),
            Pos = UDim2.new(0.5, 0, 1, 0),
            Parent = Body,

            OnClick = function() -- Line: 411, Name: OnClick
                -- upvalues: u7 (ref), u102 (ref)
                local Bundle = u7.Answers.Bundle;

                if Bundle then
                    pcall(Bundle.Answer, "PopupBundleNotNow");
                end;

                u102.Close();
            end
        });

        function u102.OnLayout(p115, p116) -- Line: 415
            -- upvalues: Kit (ref), u114 (copy), Frame (copy), u103 (ref)
            local math_max_ret = math.max(48, Kit.MinTouch or 0);
            u114.Size = UDim2.fromOffset(math.min(260, p115), math_max_ret);
            local math_clamp_ret = math.clamp(p116 - math_max_ret - 14 - 4, 112, 260);
            local math_floor_ret = math.floor(math_clamp_ret);
            Frame.Size = UDim2.new(1, -8, 0, math_floor_ret);
            u103.Layout(p115 - 8, p116, math_floor_ret);
        end;

        u102.Relayout();
    end;

    local function showBundle(p117) -- Line: 425
        -- upvalues: u6 (copy), owned (copy), u5 (copy), u7 (copy), u102 (ref), build (copy), u103 (ref), shownIn (copy), result (ref), track (copy), u4 (copy)
        if not p117 then
            local v118;

            if u6 and not owned() then
                local Until = u6.Bundle.Until;
                local v119;

                if type(Until) == "number" then
                    v119 = Until <= workspace:GetServerTimeNow();
                else
                    v119 = false;
                end;

                if v119 then
                    v118 = false;
                else
                    v118 = u6.Id ~= 0 and true or u5;
                end;
            else
                v118 = false;
            end;

            if not v118 then
                u7.Showing = nil;
                u7.LastWhy = "Owned or off sale";

                return;
            end;
        end;

        if not u102 then
            local success2, result2 = pcall(build);

            if not success2 then
                u7.LastError = "Bundle window: " .. tostring(result2);
                u7.Showing = nil;
                u102 = nil;
                u103 = nil;

                return;
            end;
        end;

        local success2, result2 = pcall(function() -- Line: 440
            -- upvalues: u102 (ref), u103 (ref)
            u102.Open();

            if u102.IsOpen() then
                u103.SetOpen(true);
                u103.SetNear(true);
                u103.Enter();
                u102.Relayout();
            end;
        end);

        if not success2 then
            u7.LastError = "Bundle window: " .. tostring(result2);
            pcall(u102.Close, true);
            u7.Showing = nil;

            return;
        end;

        if not u102.IsOpen() then
            u7.Showing = nil;

            return;
        end;

        shownIn("Bundle", p117);
        local u120;

        if result then
            local v121;
            v121, u120 = pcall(result.NewAnswer, track);

            if v121 and type(u120) == "table" then
                u7.Answers.Bundle = u120;
            else
                u120 = nil;
            end;
        else
            u120 = nil;
        end;

        local function u123() -- Line: 461
            -- upvalues: u120 (copy)
            local v122 = u120;

            if v122 then
                pcall(v122.ShownTaken);
            end;
        end;

        local u124 = "Bundle";
        local u125 = "Shown";
        task.spawn(function() -- Line: 178
            -- upvalues: u4 (ref), u124 (copy), u125 (copy), u7 (ref), u123 (copy)
            local v126 = nil;

            for i = 1, 3 do
                local success3, result3 = pcall(u4.Actions.Call, "Popup", {
                    kind = u124,
                    result = u125
                });
                v126 = not success3 and {
                    ok = false,
                    err = tostring(result3)
                } or result3;

                if v126.ok or v126.err ~= "Please wait..." and (v126.err ~= "One moment, please." and (v126.err ~= "Slow down a little." and v126.err ~= "Connection problem. Try again.")) then
                    break;
                end;

                task.wait(i * 2);
                local _ = i;
            end;

            local Reports = u7.Reports;
            local v127 = {
                Kind = u124,
                Result = u125
            };
            local v128;

            if v126 then
                v128 = v126.ok;
            else
                v128 = v126;
            end;

            v127.Ok = v128;
            local v129;

            if v126 then
                v129 = v126.err;
            else
                v129 = v126;
            end;

            v127.Err = v129;
            local v130;

            if v126 then
                v130 = v126.data;
            else
                v130 = v126;
            end;

            v127.Data = v130;
            table.insert(Reports, v127);

            if #u7.Reports > 6 then
                table.remove(u7.Reports, 1);
            end;

            if u123 and (v126 and v126.ok) then
                pcall(u123);
            end;
        end);
    end;

    State.ProfileChanged:Connect(function() -- Line: 466
        -- upvalues: u102 (ref), u103 (ref), owned (copy), u105 (ref)
        if not (u102 and u102.IsOpen()) then
            return;
        end;

        if u103 then
            u103.Refresh();
        end;

        if owned() then
            u105 = u105 + 1;
            local u131 = u105;
            task.delay(1.5, function() -- Line: 474
                -- upvalues: u131 (copy), u105 (ref), u102 (ref)
                if u131 == u105 and u102.IsOpen() then
                    u102.Close(true);
                end;
            end);
        end;
    end);
    State.PhaseChanged:Connect(function(p132) -- Line: 482
        -- upvalues: u102 (ref)
        if p132 == "EncoreIntro" and (u102 and u102.IsOpen()) then
            u102.Close(true);
        end;
    end);

    local function show(u133, u134) -- Line: 489
        -- upvalues: u7 (copy), u102 (ref), showFavorite (copy), showCommunity (copy), showBundle (copy)
        u7.Waiting[u133] = nil;
        u7.Done[u133] = true;
        u7.CalmSince = nil;
        u7.Showing = u133;

        local function guarded(p135) -- Line: 495
            -- upvalues: u134 (copy), u7 (ref), u133 (copy), u102 (ref)
            local success2, result2 = pcall(p135, u134);

            if not success2 then
                u7.LastError = u133 .. ": " .. tostring(result2);

                if u7.Showing == u133 and (u133 ~= "Bundle" or not (u102 and u102.IsOpen())) then
                    u7.Showing = nil;
                end;
            end;
        end;

        if u133 == "Favorite" then
            task.spawn(guarded, showFavorite);

            return;
        end;

        if u133 == "Community" then
            task.spawn(guarded, showCommunity);

            return;
        end;

        local success2, result2 = pcall(showBundle, u134);

        if not success2 then
            u7.LastError = u133 .. ": " .. tostring(result2);

            if u7.Showing == u133 and (u133 ~= "Bundle" or not (u102 and u102.IsOpen())) then
                u7.Showing = nil;
            end;
        end;
    end;

    local function tick() -- Line: 512
        -- upvalues: u2 (ref), State (copy), u7 (copy), PopupRules (ref), context (copy), show (copy)
        local os_clock_ret = os.clock();
        local v136 = u2[State.MyState()] == true;

        for i, v in u7.Waiting do
            if not v136 then
                v.Out = true;
            end;

            if PopupRules.Lapsed(i, v.At, os_clock_ret, v136, v.Out) then
                u7.Waiting[i] = nil;
                u7.LastWhy = i .. " lapsed";
            end;
        end;

        if next(u7.Waiting) == nil or u7.Showing ~= nil then
            u7.CalmSince = nil;

            return;
        end;

        local u137 = context();
        local v139, v140 = PopupRules.Next(u7.Waiting, function(p138) -- Line: 529
            -- upvalues: PopupRules (ref), u137 (copy)
            return PopupRules.Calm(p138, u137);
        end);

        if not v139 then
            u7.CalmSince = nil;
            u7.LastWhy = v140;

            return;
        end;

        u7.CalmSince = u7.CalmSince or os_clock_ret;

        if PopupRules.Settled(u7.CalmSince, os_clock_ret, u7.LastOwnAt, PopupRules.SettleSeconds(v139, u137)) then
            show(v139, false);

            return;
        end;

        u7.LastWhy = "Settling";
    end;

    local function run() -- Line: 544
        -- upvalues: u7 (copy), tick (copy)
        if u7.Running then
            return;
        end;

        u7.Running = true;
        task.spawn(function() -- Line: 549
            -- upvalues: u7 (ref), tick (ref)
            while next(u7.Waiting) ~= nil or u7.Showing ~= nil do
                local success2, result2 = pcall(tick);

                if not success2 then
                    u7.LastError = "tick: " .. tostring(result2);
                end;

                task.wait(0.5);
            end;

            u7.CalmSince = nil;
            u7.Running = false;
        end);
    end;

    State.ResultsReceived:Connect(function(p141) -- Line: 563
        -- upvalues: u7 (copy)
        if type(p141) == "table" and p141.Audience ~= true then
            u7.ResultsGot = os.clock();
        end;
    end);
    State.Notified:Connect(function(p142) -- Line: 569
        -- upvalues: PopupRules (ref), u5 (copy), show (copy), u7 (copy), tick (copy), Community (ref), u4 (copy)
        if type(p142) ~= "table" or (p142.Kind ~= "Popup" or not PopupRules.Kinds[p142.Popup]) then
            return;
        end;

        local Popup = p142.Popup;

        if u5 and p142.Now == true then
            show(Popup, true);

            if u7.Running then
                return;
            end;

            u7.Running = true;
            task.spawn(function() -- Line: 549
                -- upvalues: u7 (ref), tick (ref)
                while next(u7.Waiting) ~= nil or u7.Showing ~= nil do
                    local success2, result2 = pcall(tick);

                    if not success2 then
                        u7.LastError = "tick: " .. tostring(result2);
                    end;

                    task.wait(0.5);
                end;

                u7.CalmSince = nil;
                u7.Running = false;
            end);

            return;
        end;

        if u7.Done[Popup] or u7.Waiting[Popup] then
            return;
        end;

        if Popup == "Community" then
            if u7.Checking then
                return;
            end;

            u7.Checking = true;
            task.spawn(function() -- Line: 588
                -- upvalues: Community (ref), u7 (ref), u4 (ref), tick (ref)
                local v143 = Community.IsMember();
                u7.Checking = false;

                if not v143 then
                    u7.Waiting.Community = {
                        Out = false,
                        At = os.clock()
                    };

                    if u7.Running then
                        return;
                    end;

                    u7.Running = true;
                    task.spawn(function() -- Line: 549
                        -- upvalues: u7 (ref), tick (ref)
                        while next(u7.Waiting) ~= nil or u7.Showing ~= nil do
                            local success2, result2 = pcall(tick);

                            if not success2 then
                                u7.LastError = "tick: " .. tostring(result2);
                            end;

                            task.wait(0.5);
                        end;

                        u7.CalmSince = nil;
                        u7.Running = false;
                    end);

                    return;
                end;

                u7.Done.Community = true;
                local u144 = "Community";
                local u145 = "Already";
                local u146 = nil;
                task.spawn(function() -- Line: 178
                    -- upvalues: u4 (ref), u144 (copy), u145 (copy), u7 (ref), u146 (copy)
                    local v147 = nil;

                    for i = 1, 3 do
                        local success2, result2 = pcall(u4.Actions.Call, "Popup", {
                            kind = u144,
                            result = u145
                        });
                        v147 = not success2 and {
                            ok = false,
                            err = tostring(result2)
                        } or result2;

                        if v147.ok or v147.err ~= "Please wait..." and (v147.err ~= "One moment, please." and (v147.err ~= "Slow down a little." and v147.err ~= "Connection problem. Try again.")) then
                            break;
                        end;

                        task.wait(i * 2);
                        local _ = i;
                    end;

                    local Reports = u7.Reports;
                    local v148 = {
                        Kind = u144,
                        Result = u145
                    };
                    local v149;

                    if v147 then
                        v149 = v147.ok;
                    else
                        v149 = v147;
                    end;

                    v148.Ok = v149;
                    local v150;

                    if v147 then
                        v150 = v147.err;
                    else
                        v150 = v147;
                    end;

                    v148.Err = v150;
                    local v151;

                    if v147 then
                        v151 = v147.data;
                    else
                        v151 = v147;
                    end;

                    v148.Data = v151;
                    table.insert(Reports, v148);

                    if #u7.Reports > 6 then
                        table.remove(u7.Reports, 1);
                    end;

                    if u146 and (v147 and v147.ok) then
                        pcall(u146);
                    end;
                end);
            end);

            return;
        end;

        u7.Waiting[Popup] = {
            Out = false,
            At = os.clock()
        };

        if u7.Running then
            return;
        end;

        u7.Running = true;
        task.spawn(function() -- Line: 549
            -- upvalues: u7 (ref), tick (ref)
            while next(u7.Waiting) ~= nil or u7.Showing ~= nil do
                local success2, result2 = pcall(tick);

                if not success2 then
                    u7.LastError = "tick: " .. tostring(result2);
                end;

                task.wait(0.5);
            end;

            u7.CalmSince = nil;
            u7.Running = false;
        end);
    end);

    function u1.DevState() -- Line: 605
        -- upvalues: u7 (copy), context (copy), Community (ref), u102 (ref), u6 (copy), owned (copy), u5 (copy), u103 (ref)
        local v152 = {};

        for i, v in u7.Waiting do
            local v153 = {};
            local v154 = (os.clock() - v.At) * 10;
            v153.Ago = math.floor(v154) / 10;
            v153.Out = v.Out;
            v152[i] = v153;
        end;

        local success2, result2 = pcall(context);
        local v155 = {};

        for i, v in u7.Answers do
            v155[i] = {
                Step = v.Step,
                Taken = v.Taken,
                Sent = v.Sent
            };
        end;

        local v156 = {
            Waiting = v152,
            Done = table.clone(u7.Done),
            Showing = u7.Showing,
            LastWhy = u7.LastWhy,
            LastError = u7.LastError
        };
        local CalmSince = u7.CalmSince;

        if CalmSince then
            local v157 = (os.clock() - u7.CalmSince) * 10;
            CalmSince = math.floor(v157) / 10;
        end;

        v156.CalmFor = CalmSince;
        local LastOwnAt = u7.LastOwnAt;

        if LastOwnAt then
            local v158 = (os.clock() - u7.LastOwnAt) * 10;
            LastOwnAt = math.floor(v158) / 10;
        end;

        v156.SinceLast = LastOwnAt;
        v156.FavOpen = u7.FavOpen;
        v156.FavResult = u7.FavResult;
        v156.JoinOpen = Community.Open;
        v156.JoinResult = u7.JoinResult;
        v156.PlaceId = game.PlaceId;
        local v159;

        if u102 == nil then
            v159 = false;
        else
            v159 = u102.IsOpen();
        end;

        v156.BundleOpen = v159;
        local v160;

        if u6 and not owned() then
            local Until = u6.Bundle.Until;
            local v161;

            if type(Until) == "number" then
                v161 = Until <= workspace:GetServerTimeNow();
            else
                v161 = false;
            end;

            if v161 then
                v160 = false;
            else
                v160 = u6.Id ~= 0 and true or u5;
            end;
        else
            v160 = false;
        end;

        v156.BundleOk = v160;
        local v162 = u103 and u103.DevState();
        v156.Banner = v162;

        if not success2 then
            result2 = tostring(result2);
        end;

        v156.Context = result2;
        v156.Reports = u7.Reports;
        v156.ShownIn = u7.ShownIn;
        v156.Answers = v155;

        return v156;
    end;
end;

return u1;