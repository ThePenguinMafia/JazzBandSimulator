-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local TimingFit = require(Shared.TimingFit);
local Core = script.Parent.Parent.Core;
local Clock = require(Core.Clock);
local Settings = require(Core.Settings);
local Input = require(script.Parent.Input);
local u1 = {
    CountAutoplay = false
};
local u2 = {
    KeyboardMouse = {},
    Gamepad = {},
    Touch = {}
};
local u3 = nil;
local u4 = nil;
local u5 = (-1 / 0);

local function crowded(p6, p7) -- Line: 29
    local v8 = p6[p7];

    for i = -1, 1, 2 do
        local v9 = p7 + i;
        local v10 = i;

        while p6[v9] and math.abs(p6[v9].T - v8.T) <= 0.28 do
            if p6[v9].Lane == v8.Lane then
                return true;
            end;

            v9 = v9 + v10;
        end;
    end;

    return false;
end;

function u1.Add(p11, p12, p13, p14) -- Line: 44
    -- upvalues: u1 (copy), Clock (copy), u5 (ref), u3 (ref), u4 (ref), crowded (copy), u2 (copy), Settings (copy), Input (copy)
    if p14 and not u1.CountAutoplay then
        return;
    end;

    if Clock.Lead ~= Clock.LeadTarget then
        u5 = os.clock();
    end;

    local v15;

    if p11 then
        v15 = p11.Sheet or p11.Chart;
    else
        v15 = p11;
    end;

    if v15 then
        v15 = v15.Notes;
    end;

    local v16;

    if v15 then
        v16 = v15[p12];
    else
        v16 = v15;
    end;

    if not (v16 and (type(p13) == "number" and os.clock() - u5 >= 1.5)) then
        return;
    end;

    if u3 == p11 and u4 == v16.T then
        return;
    end;

    if crowded(v15, p12) then
        return;
    end;

    u3 = p11;
    u4 = v16.T;
    local v17 = u2[Settings.DeviceKey(Input.DeviceKind()) or "KeyboardMouse"];
    table.insert(v17, p13 + Clock.AudioOffset);

    if #v17 > 160 then
        table.remove(v17, 1);
    end;
end;

function u1.Read(p18) -- Line: 73
    -- upvalues: Settings (copy), TimingFit (copy), u2 (copy)
    local v19 = Settings.DeviceKey(p18);

    if v19 then
        v19 = TimingFit.Song(u2[v19]);
    end;

    return v19 and {
        Judge = v19.Judge,
        Off = v19.Judge - Settings.JudgeOffsetFor(p18),
        N = v19.N
    } or nil;
end;

function u1.Clear(p20) -- Line: 82
    -- upvalues: Settings (copy), u2 (copy)
    local v21 = Settings.DeviceKey(p20);

    if v21 then
        table.clear(u2[v21]);
    end;
end;

return u1;