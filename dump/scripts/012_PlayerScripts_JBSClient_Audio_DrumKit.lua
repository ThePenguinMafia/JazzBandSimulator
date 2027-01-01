-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local SampleBanks = require(Shared.SampleBanks);
local Instruments = require(Shared.Instruments);
local OwnNeed = require(Shared.OwnNeed);
local DrumKitB4 = require(Shared.DrumKitB4);
local DrumAccents = require(Shared.DrumAccents);
local u1 = {
    On = SampleBanks.Drums == "B4",
    Lean = false,
    OwnGS2 = false,
    Count = {
        Takes = 0,
        Ends = 0,
        Accents = 0,
        Waits = 0
    }
};
local u2 = nil;
local u3 = {};
local Random_new_ret = Random.new();

function u1.Extend(p4) -- Line: 39
    -- upvalues: u1 (copy), Shared (copy), DrumKitB4 (copy)
    if u1.On then
        local success, result = pcall(require, Shared:FindFirstChild("SampleBanksB4"));
        local v5 = not (success and (type(result) == "table" and type(result.Filter) == "table")) and {
            FilterType = "Lowpass24dB",
            Frequency = 12000
        } or result.Filter;
        p4[DrumKitB4.FX] = {
            {
                "AudioFilter",
                {
                    Q = 0.707,
                    FilterType = v5.FilterType,
                    Frequency = v5.Frequency
                }
            }
        };
    end;

    return u1;
end;

function u1.Setup(p6, p7, p8, p9, p10) -- Line: 51
    -- upvalues: u1 (copy), Config (copy), u2 (ref)
    u1.Lean = p6 == true;
    u1.OwnGS2 = u1.Lean and Config.Audio.DrumKitLeanOwn ~= "B4";
    u2 = {
        Handles = p7,
        Release = p8,
        Ready = p9,
        Bump = p10
    };
end;

function u1.Index(p11, p12) -- Line: 59
    -- upvalues: u1 (copy)
    if p11 and (p11.B4 and (p12 == "UI" or (p12 == "Crowd" or (p12 == "Ambience" or p12 == "Mine" and u1.OwnGS2)))) then
        return p11.GS2;
    end;

    return p11;
end;

function u1.Waits(p13, p14) -- Line: 69
    -- upvalues: u2 (ref), u1 (copy)
    local v15;

    if p13 == nil or (p13.B4 ~= true or u2 == nil) then
        v15 = false;
    else
        v15 = not (u1.Lean and p14 == "Mine" or u2.Ready(p13.File));

        if v15 then
            if p13.GS2 == nil then
                v15 = false;
            else
                v15 = u2.Ready(p13.GS2.File);
            end;
        end;
    end;

    return v15;
end;

function u1.Play(p16, p17) -- Line: 76
    -- upvalues: u1 (copy), u2 (ref)
    local v18 = u1.Index(p16, p17);

    if not u1.Waits(v18, p17) then
        return v18;
    end;

    local Count = u1.Count;
    Count.Waits = Count.Waits + 1;

    if u2.Bump then
        u2.Bump(v18.File);
    end;

    return v18.GS2;
end;

local u19 = nil;

function u1.OwnNeed(p20, p21, p22) -- Line: 91
    -- upvalues: Instruments (copy), SampleBanks (copy), u1 (copy), OwnNeed (copy), u19 (ref)
    local Get = Instruments.Get;
    local v23;

    if type(p20) == "table" then
        v23 = p20.Instrument or nil;
    else
        v23 = nil;
    end;

    local success, result = pcall(Get, v23);

    if success then
        if result then
            success = SampleBanks.Instruments[result.Sample];
        else
            success = result;
        end;
    end;

    if not (u1.On and (u1.OwnGS2 and (success and (success == SampleBanks.Instruments.Drums and (type(p21) == "number" and (p21 > 0 and type(p20.Events) == "table")))))) then
        return OwnNeed.ForPart(p20, p21, p22);
    end;

    if not u19 then
        u19 = {
            Bank = success.Bank,
            Kind = success.Kind,
            File = success.File,
            Hits = {}
        };

        for i, v in success.Hits do
            u19.Hits[i] = u1.Index(v, "Mine");
        end;
    end;

    return OwnNeed.PerFile(p20.Events, p21, u19, result.Mono, p22);
end;

function u1.Pick(p24, p25, p26, p27) -- Line: 109
    -- upvalues: u2 (ref), DrumKitB4 (copy), u3 (copy), u1 (copy), Random_new_ret (copy)
    if not (p24 and p24.B4) then
        return nil, p25;
    end;

    local v28 = p25 * (p27 or 1);

    if not u2 then
        return nil, v28;
    end;

    local v29 = DrumKitB4.Pick(p24, v28, u3, p26, u1.Lean, u2.Ready, Random_new_ret);

    if v29 then
        local Count = u1.Count;
        Count.Takes = Count.Takes + 1;
    end;

    return v29, v28;
end;

function u1.Turn(p30) -- Line: 126
    -- upvalues: u2 (ref), DrumKitB4 (copy), u3 (copy), u1 (copy), Random_new_ret (copy)
    local v31;

    if p30 then
        v31 = p30.H;
    else
        v31 = p30;
    end;

    if not (v31 and (v31.B4 and u2)) then
        return p30;
    end;

    local v32 = DrumKitB4.Pick(v31, nil, u3, p30.Key, u1.Lean, u2.Ready, Random_new_ret);

    if not v32 then
        return p30;
    end;

    local table_clone_ret = table.clone(p30);
    local File = v32.File;
    local NumberRange_new_ret = NumberRange.new(v32.Start, v32.Start + v32.Length);
    local v33 = v32.Gain / v31.Gain;
    table_clone_ret.File = File;
    table_clone_ret.Region = NumberRange_new_ret;
    table_clone_ret.Scale = v33;

    return table_clone_ret;
end;

function u1.Spare(p34, p35, p36, p37) -- Line: 143
    -- upvalues: u1 (copy), DrumKitB4 (copy)
    if not u1.On or (u1.OwnGS2 or (not p36 or (p36.B4 or (type(p35) ~= "string" or not (DrumKitB4.Brush(p35) and (type(p37) == "table" and not p37[p36.File])))))) then
        return false;
    end;

    for _, v in p34 and p34.Lanes8 or {} do
        if v.Hit == p35 then
            return false;
        end;
    end;

    return true;
end;

function u1.EndAt(p38, p39, p40) -- Line: 157
    -- upvalues: u2 (ref), u1 (copy)
    local v41 = u2 and u2.Handles[p38];

    if not (v41 and (v41.Handle == p38 and not (v41.Releasing or v41.EndAt and v41.EndAt <= p39))) or v41.BusyUntil <= p39 then
        return;
    end;

    local math_max_ret = math.max(p39, v41.StartAt or p39);
    u2.Release(p38, math_max_ret);
    local v42 = u2.Handles[p38];

    if v42 and (v42.Handle == p38 and (not v42.Releasing and v42.EndAt)) then
        v42.ReleaseTime = p40;
        v42.BusyUntil = math.max(v42.BusyUntil, v42.EndAt + p40 + 0.02);
        local Count = u1.Count;
        Count.Ends = Count.Ends + 1;
    end;
end;

local u43 = {};
u43.__index = u43;

function u1.new() -- Line: 176
    -- upvalues: u43 (copy)
    return setmetatable({
        Acc = {},
        Rings = {}
    }, u43);
end;

function u43.Accent(p44, p45, p46, p47) -- Line: 181
    -- upvalues: DrumAccents (copy)
    local v48 = p44.Acc[p46];

    if not v48 then
        v48 = {};
        p44.Acc[p46] = v48;
        local v49, v50, v51 = pcall(DrumAccents.Of, p46.Events, p45.SecPerBeat, p45.Meter);

        if v49 then
            for i, v in v51 do
                v48[v] = DrumAccents.Factor(v50[i]);
            end;
        else
            warn("[JBS] drum accents:", v50);
        end;
    end;

    return v48[p47];
end;

function u43.Stroke(p52, p53, p54, p55, p56, p57) -- Line: 200
    -- upvalues: u1 (copy), SampleBanks (copy), Config (copy)
    if not u1.On or type(p56.h) ~= "string" then
        return nil, false;
    end;

    local v58 = SampleBanks.Instruments.Drums.Hits[p56.h];

    if not (v58 and v58.B4) or u1.Waits(v58, p57 and "Mine" or p54) then
        return nil, false;
    end;

    local DrumAccents2 = Config.Audio.DrumAccents;
    local v59;

    if type(DrumAccents2) == "table" and DrumAccents2[p57 and "Own" or "Band"] == true then
        v59 = p52:Accent(p53, p55, p56);

        if v59 then
            local Count = u1.Count;
            Count.Accents = Count.Accents + 1;
        end;
    else
        v59 = nil;
    end;

    return v59, not p57 and not u1.Lean;
end;

function u43.Ring(p60, p61, p62, p63, p64) -- Line: 220
    -- upvalues: DrumKitB4 (copy), u1 (copy)
    if not p63 then
        return;
    end;

    local v65 = p60.Rings[p61];

    if not v65 then
        v65 = {};
        p60.Rings[p61] = v65;
    end;

    for _, v in DrumKitB4.Ends(v65, p62, p63, p64) do
        u1.EndAt(v.H, v.At, v.Fade);
    end;
end;

return u1;