-- Decompiled with Potassium's decompiler.

local v1 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil");
local StarterPlayer = game:GetService("StarterPlayer");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local InputReplication = require(script.Parent:WaitForChild("InputReplication"));
local u2 = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(Players.LocalPlayer);
local u3 = v1.getUserFlag("UserPlayerScriptsPlayerControlState2") or v1.getUserFlag("UserPlayerScriptsPlayerControlState2GA");
local UserFlag = v1.getUserFlag("UserAbilitiesUserInterfaceB");
local UserFlag2 = v1.getUserFlag("UserPSUseBindToAnimation");
local u4 = UserFlag and "ControlState" or "PlayerControlState";
local u5 = {};
u5.__index = u5;
local u6 = {};
local u7 = {};
local u8 = {};
local u9 = 0;
local u10 = {};
local u11 = {};
local u12 = {};
local BindableEvent = Instance.new("BindableEvent");
local u13 = 0;
local BindableEvent2 = Instance.new("BindableEvent");

local function shallow_equal(p14, p15) -- Line: 43
    if p14 == p15 then
        return true;
    end;

    for i, v in p14 do
        if p15[i] ~= v then
            return false;
        end;
    end;

    for i, _ in p15 do
        if p14[i] == nil then
            return false;
        end;
    end;

    return true;
end;

local function findInSparseTable(p16, p17) -- Line: 60
    for i, v in p16 do
        if v == p17 then
            return i;
        end;
    end;

    return nil;
end;

local u18 = { "ButtonAssetId", "ButtonPressedAssetId", "ButtonInvalidAssetId" };

local function updateAbilityActionMetadata() -- Line: 71
    -- upvalues: u10 (copy), u6 (copy), u2 (copy), u18 (copy), u11 (copy)
    for i = 1, 11 do
        local v19 = u10[i];
        local v20;

        if v19 then
            local v21 = u6[i];
            local u22;

            if v21 == nil then
                u22 = false;
            else
                u22 = v21 ~= "";
            end;

            local v23 = not u22 and "" or v21;
            local u24;

            if u22 then
                u24 = u2:GetAbilityDisplayName(v21);

                if type(u24) ~= "string" or u24 == "" then
                    u24 = v23;
                end;
            else
                u24 = v23;
            end;

            local u25;

            if u22 then
                u25 = u2:GetAbilityConfig(v21);
            else
                u25 = nil;
            end;

            local function updateAction(p26) -- Line: 86
                -- upvalues: u22 (copy), u24 (ref), u18 (ref), u25 (copy)
                p26.Enabled = u22;
                p26.DisplayName = u24;

                for _, v in u18 do
                    local v27;

                    if u25 then
                        v27 = u25[v];
                    else
                        v27 = nil;
                    end;

                    p26:SetAttribute(v, type(v27) ~= "string" and "" or v27);
                end;
            end;

            updateAction(v19);
            local v28 = u11[i];

            if v28 and v28 ~= v19 then
                updateAction(v28);
            end;

            v20 = i;
        else
            v20 = i;
        end;
    end;
end;

function u5.GetNumAbilitySlots() -- Line: 107
    return 11;
end;

function u5.GetNumOverflowSlots() -- Line: 111
    return 3;
end;

function u5.getOverflowScrollIndex() -- Line: 115
    -- upvalues: u13 (ref)
    return u13;
end;

function u5.setOverflowScrollIndex(p29) -- Line: 119
    -- upvalues: u13 (ref), u7 (ref), BindableEvent2 (copy)
    local v30 = u13;
    local math_min_ret = math.min(#u7 - 3, p29);
    u13 = math.max(0, math_min_ret);

    if u13 ~= v30 then
        BindableEvent2:Fire();
    end;
end;

function u5.getScrollIndexChangedEvent() -- Line: 127
    -- upvalues: BindableEvent2 (copy)
    return BindableEvent2.Event;
end;

function u5.setupSlotActions(u31, u32, p33) -- Line: 131
    -- upvalues: u3 (copy), UserFlag2 (copy), RunService (copy), u2 (copy), InputReplication (copy), u6 (copy), u7 (ref), UserInputService (copy), StarterPlayer (copy), u8 (copy), u9 (ref), u5 (copy), updateAbilityActionMetadata (copy), BindableEvent (copy), UserFlag (copy), u4 (copy), u10 (copy), u11 (copy), u12 (copy), u13 (ref)
    local function getAbilityAction(p34) -- Line: 132
        -- upvalues: u3 (ref), u32 (ref), u31 (copy)
        if not p34 then
            return nil;
        end;

        local v35;

        if u3 and not u32 then
            v35 = script.Parent.Parent:FindFirstChild("InputContexts");
        else
            v35 = u31:FindFirstChild("InputContexts");
        end;

        if not v35 then
            return nil;
        end;

        local CharacterContext = v35:FindFirstChild("CharacterContext");

        if CharacterContext then
            return CharacterContext:FindFirstChild(p34 .. "Action");
        end;

        return nil;
    end;

    if not u3 then
        if UserFlag2 then
            RunService:BindToAnimation(function(p36) -- Line: 153
                -- upvalues: u2 (ref), InputReplication (ref), u31 (copy)
                if u2:isEnabled() then
                    InputReplication.FireCustomInputs(u31);
                    InputReplication.SendInputToCCLCharacter(u31);
                end;
            end, Enum.StepFrequency.Hz60);
        else
            RunService:BindToSimulation(function(p37) -- Line: 160
                -- upvalues: u2 (ref), InputReplication (ref), u31 (copy)
                if u2:isEnabled() then
                    InputReplication.FireCustomInputs(u31);
                    InputReplication.SendInputToCCLCharacter(u31);
                end;
            end, Enum.StepFrequency.Hz60);
        end;
    end;

    local u38 = {};

    local function updateSlotMap() -- Line: 171
        -- upvalues: u6 (ref), u7 (ref), u2 (ref), UserInputService (ref), StarterPlayer (ref), u38 (copy), u8 (ref), u9 (ref), u5 (ref), updateAbilityActionMetadata (ref), BindableEvent (ref)
        local table_clone_ret = table.clone(u6);
        local table_clone_ret2 = table.clone(u7);
        local Abilities = u2:GetAbilities();
        local v39 = UserInputService.PreferredInput == Enum.PreferredInput.Touch and 7 or 11;

        for i, v in u6 do
            local v40 = i;
            local v41 = v;
            local v42 = nil;

            for i2, v2 in Abilities do
                if v2 == v41 then
                    v42 = i2;
                    break;
                end;
            end;

            if not v42 or v39 < v40 then
                u6[v40] = nil;
            end;
        end;

        u7 = {};
        local v43 = {};

        for _, v in Abilities do
            local v44 = v;
            local v45 = nil;

            for i, v2 in u6 do
                if v2 == v44 then
                    v45 = i;
                    break;
                end;
            end;

            if not v45 then
                table.insert(v43, v44);
            end;
        end;

        local AbilitySlotConflictFifo = StarterPlayer:FindFirstChild("AbilitySlotConflictFifo");
        local v46;

        if AbilitySlotConflictFifo == nil then
            v46 = false;
        else
            v46 = AbilitySlotConflictFifo:IsA("BoolValue") and AbilitySlotConflictFifo.Value;
        end;

        for _, v in v43 do
            local AbilityConfig = u2:GetAbilityConfig(v);

            if AbilityConfig then
                local v47 = tonumber(AbilityConfig.Slot);

                if v47 > 0 then
                    local v48 = u6[v47];
                    local v49 = v;
                    local v50 = nil;

                    for i, v2 in table_clone_ret do
                        if v2 == v49 then
                            v50 = i;
                            break;
                        end;
                    end;

                    local v51 = not v50 and not table.find(table_clone_ret2, v49);

                    if v47 <= v39 and not v48 then
                        u6[v47] = v49;
                    elseif v47 <= v39 and (v46 and v51) then
                        table.insert(u7, v48);
                        u6[v47] = v49;
                    else
                        table.insert(u7, v49);
                    end;
                end;
            end;
        end;

        for _, v in v43 do
            local AbilityConfig = u2:GetAbilityConfig(v);

            if AbilityConfig and tonumber(AbilityConfig.Slot) == 0 then
                local v52 = u38[v];

                if v52 then
                    if v52 <= v39 and not u6[v52] then
                        u6[v52] = v;
                    else
                        table.insert(u7, v);
                    end;
                else
                    local v53 = v;
                    local v54 = -1;

                    for i = 1, v39 do
                        if not u6[i] then
                            v54 = i;
                            break;
                        end;

                        local _ = i;
                    end;

                    if v54 == -1 then
                        table.insert(u7, v53);
                    else
                        u6[v54] = v53;
                        u38[v53] = v54;
                    end;
                end;
            end;
        end;

        local v55 = {};

        for _, v in u7 do
            v55[v] = true;

            if u8[v] == nil then
                u9 = u9 + 1;
                u8[v] = u9;
            end;
        end;

        for i in u8 do
            if not v55[i] then
                u8[i] = nil;
            end;
        end;

        table.sort(u7, function(p56, p57) -- Line: 268
            -- upvalues: u8 (ref)
            return u8[p56] < u8[p57];
        end);
        local v58 = u7;
        local v59;

        if v58 == table_clone_ret2 then
            v59 = true;
        else
            v59 = true;

            for i, v in v58 do
                if table_clone_ret2[i] ~= v then
                    v59 = false;
                    break;
                end;
            end;

            for i, _ in table_clone_ret2 do
                if v58[i] == nil then
                    v59 = false;
                    break;
                end;
            end;
        end;

        local v60 = not v59;

        if v60 then
            u5.setOverflowScrollIndex(#u7 - 3);
        else
            u5.setOverflowScrollIndex(u5.getOverflowScrollIndex());
        end;

        local v61 = u6;
        local v62;

        if v61 == table_clone_ret then
            v62 = true;
        else
            v62 = true;

            for i, v in v61 do
                if table_clone_ret[i] ~= v then
                    v62 = false;
                    break;
                end;
            end;

            for i, _ in table_clone_ret do
                if v61[i] == nil then
                    v62 = false;
                    break;
                end;
            end;
        end;

        if not v62 or v60 then
            updateAbilityActionMetadata();
            BindableEvent:Fire();
        end;
    end;

    u2:GetAbilitiesChangedSignal():Connect(updateSlotMap);
    UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(updateSlotMap);
    updateSlotMap();
    local u63 = {};

    local function watchAbilityDisplayNames() -- Line: 291
        -- upvalues: u2 (ref), u63 (copy), updateAbilityActionMetadata (ref)
        for _, v in u2:GetAbilities() do
            if not u63[v] then
                u63[v] = u2:GetAbilityDisplayNameChangedSignal(v):Connect(updateAbilityActionMetadata);
            end;
        end;
    end;

    u2:GetAbilitiesChangedSignal():Connect(function() -- Line: 301
        -- upvalues: watchAbilityDisplayNames (copy), updateAbilityActionMetadata (ref)
        watchAbilityDisplayNames();
        updateAbilityActionMetadata();
    end);
    watchAbilityDisplayNames();

    local function UpdateAbilityInPCS(p64, p65, p66) -- Line: 307
        -- upvalues: UserFlag (ref), u4 (ref)
        local Character = p64.Character;

        if not Character then
            return;
        end;

        local v67;

        if UserFlag then
            v67 = Character:FindFirstChildOfClass(u4);
        else
            v67 = Character:FindFirstChild(u4);
        end;

        if not v67 then
            return;
        end;

        v67:UpdateFields({
            [p65] = p66
        });
    end;

    local u68 = {};
    local u69 = {};

    local function resolveHeldAbility(p70, p71, p72, p73) -- Line: 328
        if p73 then
            p70[p71] = p72;

            return p72;
        end;

        local v74 = p70[p71];
        p70[p71] = nil;

        if v74 == nil then
            return p72;
        end;

        return v74;
    end;

    local u75 = {};
    local u76 = 0;

    local function resolveAndWireActions() -- Line: 340
        -- upvalues: u76 (ref), u75 (copy), u3 (ref), u32 (ref), u31 (copy), u10 (ref), u11 (ref), u68 (copy), u6 (ref), UpdateAbilityInPCS (copy), getAbilityAction (copy), updateAbilityActionMetadata (ref), u12 (ref), u69 (copy), u7 (ref), u13 (ref), BindableEvent (ref)
        u76 = u76 + 1;
        local v77 = u76;

        for _, v in u75 do
            v:Disconnect();
        end;

        table.clear(u75);
        local v78;

        if u3 and not u32 then
            v78 = script.Parent.Parent:WaitForChild("InputContexts", (1 / 0));
        else
            v78 = u31:WaitForChild("InputContexts", (1 / 0));
        end;

        local CharacterContext = v78:WaitForChild("CharacterContext");

        if v77 ~= u76 then
            return;
        end;

        local InputContexts = script.Parent.Parent:FindFirstChild("InputContexts");

        if InputContexts then
            InputContexts = InputContexts:FindFirstChild("CharacterContext");
        end;

        for i = 1, 11 do
            local v79 = CharacterContext:WaitForChild("AbilityAction" .. tostring(i));

            if v77 ~= u76 then
                return;
            end;

            u10[i] = v79;
            local v80;

            if InputContexts then
                v80 = InputContexts:FindFirstChild("AbilityAction" .. tostring(i));
            else
                v80 = nil;
            end;

            u11[i] = v80;
            table.insert(u75, v79.StateChanged:Connect(function(p81) -- Line: 374
                -- upvalues: u68 (ref), i (copy), u6 (ref), u3 (ref), UpdateAbilityInPCS (ref), u31 (ref), getAbilityAction (ref)
                local v82 = u68;
                local v83 = i;
                local v84 = u6[i];

                if p81 then
                    v82[v83] = v84;
                else
                    local v85 = v82[v83];
                    v82[v83] = nil;

                    if v85 ~= nil then
                        v84 = v85;
                    end;
                end;

                if u3 then
                    if v84 ~= nil and v84 ~= "" then
                        UpdateAbilityInPCS(u31, v84, p81);
                    end;
                else
                    local v86 = getAbilityAction(v84);
                    local v87 = v86 and v86:FindFirstChild("ScriptableBinding");

                    if v87 then
                        v87:Fire(p81);
                    end;
                end;
            end));
            local _ = i;
        end;

        updateAbilityActionMetadata();

        if u3 then
            for i = 1, 3 do
                local v88 = CharacterContext:WaitForChild("OverflowAction" .. tostring(i));

                if v77 ~= u76 then
                    return;
                end;

                u12[i] = v88;
                table.insert(u75, v88.StateChanged:Connect(function(p89) -- Line: 404
                    -- upvalues: u69 (ref), i (copy), u7 (ref), u13 (ref), UpdateAbilityInPCS (ref), u31 (ref)
                    local v90 = u69;
                    local v91 = i;
                    local v92 = u7[i + u13];

                    if p89 then
                        v90[v91] = v92;
                    else
                        local v93 = v90[v91];
                        v90[v91] = nil;

                        if v93 ~= nil then
                            v92 = v93;
                        end;
                    end;

                    if v92 ~= nil and v92 ~= "" then
                        UpdateAbilityInPCS(u31, v92, p89);
                    end;
                end));
                local _ = i;
            end;
        end;

        BindableEvent:Fire();
    end;

    task.spawn(resolveAndWireActions);

    if p33 then
        p33:subscribe("SERVER_AUTHORITY_CHANGED"):Connect(function(p94) -- Line: 425
            -- upvalues: u32 (ref), resolveAndWireActions (copy)
            if p94 == u32 then
                return;
            end;

            u32 = p94;
            task.spawn(resolveAndWireActions);
        end);
    end;
end;

function u5.GetSlotMapChangedSignal() -- Line: 435
    -- upvalues: BindableEvent (copy)
    return BindableEvent.Event;
end;

function u5.GetSlotMap() -- Line: 439
    -- upvalues: u6 (copy)
    return u6;
end;

function u5.GetAbilitiesInOverflow() -- Line: 443
    -- upvalues: u7 (ref)
    return u7;
end;

function u5.GetActionInSlot(p95) -- Line: 447
    -- upvalues: u10 (copy)
    return u10[p95];
end;

function u5.GetOverflowAction(p96) -- Line: 451
    -- upvalues: u12 (copy)
    return u12[p96];
end;

return u5;