-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local SampleBanks = require(Shared.SampleBanks);
local RotaryPlan = require(Shared.RotaryPlan);
local u1 = {
    Holds = {
        Organ = true,
        Accordion = true
    },
    Speaker = {
        {
            "AudioChorus",
            {
                Depth = 0.004,
                Mix = 0.3,
                Rate = RotaryPlan.Horn.Slow
            }
        },
        {
            "AudioTremolo",
            {
                Depth = 0.3,
                Shape = 1,
                Frequency = RotaryPlan.Horn.Slow
            }
        }
    },
    Nodes = {},
    Hz = RotaryPlan.Horn.Slow
};
local u2 = {
    AudioChorus = "Rate",
    AudioTremolo = "Frequency"
};
local Hz = u1.Hz;
local u3 = nil;

function u1.Extend(p4, p5, p6, p7, p8) -- Line: 38
    -- upvalues: Config (copy), SampleBanks (copy), u1 (copy)
    p5.Accordion = p5.Organ / p4.Organ;
    local Lift = Config.Audio.SoloMix.Lift;
    Lift.Accordion = Lift.Accordion or Lift.Organ;
    local Organ_Fallback = p5.Organ_Fallback;
    p4.Accordion_Fallback = p4.Organ_Fallback;
    p5.Accordion_Fallback = Organ_Fallback;
    local Organ = p8.Organ;
    p7.Accordion = p7.Organ;
    p8.Accordion = Organ;
    local v9;

    if SampleBanks.Own.Accordion then
        v9 = nil;
    else
        v9 = p6.Organ;
    end;

    p6.Accordion = v9;

    if SampleBanks.Own.Organ then
        p6.Organ = u1.Speaker;
    end;
end;

function u1.Length(p10, p11, p12) -- Line: 54
    if p10.Early and (p11 and p12 ~= "Mine") then
        return math.max(p11 - p10.Early, p11 / 2);
    end;

    return p11;
end;

function u1.Made(p13, u14) -- Line: 62
    -- upvalues: u1 (copy), u2 (copy), Hz (ref)
    if p13 == u1.Speaker then
        pcall(function() -- Line: 64
            -- upvalues: u14 (copy), u2 (ref), Hz (ref)
            u14[u2[u14.ClassName]] = Hz;
        end);
        table.insert(u1.Nodes, u14);
    end;
end;

function u1.Step(p15, p16, p17) -- Line: 73
    -- upvalues: u1 (copy), u3 (ref), RotaryPlan (copy), Hz (ref), u2 (copy)
    if #u1.Nodes == 0 then
        return;
    end;

    local v18 = not u3 and 0.5 or math.clamp(p17 - u3, 0, 0.5);
    u3 = p17;
    u1.Hz = RotaryPlan.Glide(RotaryPlan.Horn, u1.Hz, RotaryPlan.Fast(p15, p16), v18);

    if math.abs(u1.Hz - Hz) < 0.02 then
        return;
    end;

    Hz = u1.Hz;

    for i = #u1.Nodes, 1, -1 do
        local u19 = u1.Nodes[i];
        local v20;

        if u19.Parent == nil then
            table.remove(u1.Nodes, i);
            v20 = i;
        else
            pcall(function() -- Line: 89
                -- upvalues: u19 (copy), u2 (ref), Hz (ref)
                u19[u2[u19.ClassName]] = Hz;
            end);
            v20 = i;
        end;
    end;
end;

return u1;