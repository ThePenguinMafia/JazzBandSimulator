-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"));
local u1 = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(Players.LocalPlayer);
local InputSlots = require(script.Parent:WaitForChild("InputSlots"));
local AbilityButton = require(script.Parent:WaitForChild("AbilityButton"));
local UserFlag = CommonUtils.get("FlagUtil").getUserFlag("UserAbilitiesUserInterfaceA");
local u2 = { {
        small = { 72, 60, 60 },
        large = { 92, 112, 112 }
    }, {
        small = { 44, 132, 132 },
        large = { 56, 200, 200 }
    }, {
        small = { 44, 132, 16 },
        large = { 56, 200, 60 }
    }, {
        small = { 44, 16, 132 },
        large = { 56, 60, 200 }
    }, {
        small = { 44, 156, 74 },
        large = { 56, 228, 130 }
    }, {
        small = { 44, 74, 156 },
        large = { 56, 130, 228 }
    }, {
        small = { 44, 16, 16 },
        large = { 56, 60, 60 }
    } };
local u3 = {};
u3.__index = u3;

function u3.new(p4) -- Line: 52
    -- upvalues: u3 (copy)
    local v5 = setmetatable({}, u3);
    v5.parentUIFrame = p4;
    v5.managedButtons = {};
    v5.connections = {};
    v5.created = false;
    v5.enabled = false;
    v5.enabledChangedEvent = Instance.new("BindableEvent");

    return v5;
end;

function u3.Enable(p6, p7) -- Line: 66
    if p6.enabled == p7 then
        return;
    end;

    p6.enabled = p7;

    if p7 and not p6.created then
        p6:Create();
        p6.created = true;
    end;

    p6.enabledChangedEvent:Fire();
end;

function u3.Create(u8) -- Line: 80
    -- upvalues: u1 (copy), InputSlots (copy), u2 (copy), UserFlag (copy), AbilityButton (copy)
    if not u8.parentUIFrame then
        return;
    end;

    local function CreateButtons() -- Line: 85
        -- upvalues: u8 (copy), u1 (ref), InputSlots (ref), u2 (ref), UserFlag (ref), AbilityButton (ref)
        for _, v in u8.managedButtons do
            v:Destroy();
        end;

        u8.managedButtons = {};

        if u1:isEnabled() then
            for i, v in InputSlots.GetSlotMap() do
                local ActionInSlot = InputSlots.GetActionInSlot(i);

                if v and (ActionInSlot and (i <= #u2 and (UserFlag or i == 1))) then
                    local AbilityConfig = u1:GetAbilityConfig(v);
                    table.insert(u8.managedButtons, AbilityButton.create(u8, v, AbilityConfig, ActionInSlot, u2[i], false));
                end;
            end;
        end;
    end;

    CreateButtons();
    local connections = u8.connections;
    local SlotMapChangedSignal = InputSlots.GetSlotMapChangedSignal();
    table.insert(connections, SlotMapChangedSignal:Connect(CreateButtons));
    local connections2 = u8.connections;
    local EnabledChangedSignal = u1:GetEnabledChangedSignal();
    table.insert(connections2, EnabledChangedSignal:Connect(CreateButtons));
end;

function u3.Destroy(p9) -- Line: 122
    for _, v in p9.connections do
        v:Disconnect();
    end;

    p9.connections = {};

    for _, v in p9.managedButtons do
        v:Destroy();
    end;

    p9.managedButtons = {};
    p9.enabledChangedEvent:Destroy();
    p9.created = false;
    p9.enabled = false;
end;

return u3;