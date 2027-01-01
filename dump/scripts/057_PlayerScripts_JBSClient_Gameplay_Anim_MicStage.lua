-- Decompiled with Potassium's decompiler.

local Ease = require(script.Parent.Ease);
local Dances = require(script.Parent.Dances);
local pulse = Ease.pulse;
local shift = Ease.shift;
local seg = Ease.seg;
local curve = Ease.curve;
local beatAccent = Ease.beatAccent;
local inOutCubic = Ease.inOutCubic;
local outBack = Ease.outBack;
local math_max = math.max;
local math_sin = math.sin;
local math_cos = math.cos;
local math_rad = math.rad;
local u2 = {
    HIP = 0.4979,
    LEG = 1.9305,

    newPose = function() -- Line: 34, Name: newPose
        -- upvalues: Dances (copy)
        local v1 = Dances.newPose();

        for _, v in { v1.RF, v1.LF } do
            v[7] = 0;
            v[8] = 0;
        end;

        v1.TapR = 0;
        v1.TapL = 0;

        return v1;
    end
};

local function arc(p3) -- Line: 44
    -- upvalues: math_sin (copy)
    return (p3 <= 0 or p3 >= 1) and 0 or math_sin(3.141592653589793 * p3);
end;

local function strong(p4, p5) -- Line: 49
    -- upvalues: beatAccent (copy)
    return beatAccent(p4, p5) >= 1.05;
end;

local function lift(p6, p7, p8, p9, p10) -- Line: 54
    p6[2] = p6[2] + p7;
    p6[3] = p6[3] + p8;
    p6[4] = p6[4] + p9;

    if p7 ~= 0 or (p8 ~= 0 or p9 ~= 0) then
        p6[5] = 0;
        p6[6] = p10 or 0;
    end;
end;

u2.Styles = {
    Personality_OldSchool = {
        Stance = { 0.16, 0.1, 0.16, -0.1, 0.05, 0 },

        Move = function(p11, p12, p13) -- Line: 70, Name: Move
            -- upvalues: shift (copy), pulse (copy), beatAccent (copy), curve (copy), Ease (copy)
            local v14 = shift(p11.b, 8, 0.2);
            local P = p12.P;
            P[1] = P[1] + 0.06 * v14 * p13;
            local P2 = p12.P;
            P2[6] = P2[6] + 1.2 * v14 * p13;
            local P3 = p12.P;
            P3[2] = P3[2] - 0.02 * pulse(p11.b) * beatAccent(p11.b, p11.meter) * p13;
            p12.TapL = 13 * curve(Ease.Curves.Stroke, p11.b % 1) * p13;
            local Waist = p12.Waist;
            Waist[1] = Waist[1] + 2 * p11.spot * p13;
        end
    },
    Personality_Smooth = {
        Stance = { 0.16, 0.1, 0.16, -0.1, 0.06, 0 },

        Move = function(p15, p16, p17) -- Line: 82, Name: Move
            -- upvalues: shift (copy), math_sin (copy), math_max (copy)
            local v18 = shift(p15.b, 4, 0.8);
            local v19 = shift(p15.b - 1, 4, 0.8);
            local P = p16.P;
            P[1] = P[1] + 0.16 * v18 * p17;
            local P2 = p16.P;
            P2[5] = P2[5] + (6 * v19 + math_sin(3.141592653589793 * p15.b / 8) * 5) * p17;
            local P3 = p16.P;
            P3[6] = P3[6] + 4 * v18 * p17;
            local Waist = p16.Waist;
            Waist[2] = Waist[2] - 3 * v19 * p17;
            local Waist2 = p16.Waist;
            Waist2[3] = Waist2[3] - 4 * v18 * p17;
            local RF = p16.RF;
            local v20 = math_max(0, -v18) ^ 2 * -12 * p17;
            RF[2] = RF[2] + 0;
            RF[3] = RF[3] + 0;
            RF[4] = RF[4] + v20;

            if v20 ~= 0 then
                RF[5] = 0;
                RF[6] = 1;
            end;

            local LF = p16.LF;
            local v21 = math_max(0, v18) ^ 2 * -12 * p17;
            LF[2] = LF[2] + 0;
            LF[3] = LF[3] + 0;
            LF[4] = LF[4] + v21;

            if v21 ~= 0 then
                LF[5] = 0;
                LF[6] = 1;
            end;
        end
    },
    Personality_Energetic = {
        Stance = { 0.06, 0.06, 0.06, -0.06, 0.08, 0 },

        Move = function(p22, p23, p24) -- Line: 96, Name: Move
            -- upvalues: shift (copy), pulse (copy), beatAccent (copy), seg (copy), math_sin (copy)
            local b = p22.b;
            local v25 = shift(b, 2, 0.55);
            local P = p23.P;
            P[1] = P[1] + 0.25 * v25 * p24;
            local P2 = p23.P;
            P2[2] = P2[2] - 0.1 * pulse(b) * beatAccent(b, p22.meter) * p24;
            local P3 = p23.P;
            P3[5] = P3[5] - 5 * v25 * p24;
            local P4 = p23.P;
            P4[6] = P4[6] + 3 * v25 * p24;
            local Waist = p23.Waist;
            Waist[1] = Waist[1] + 5 * pulse(b - 0.5) * (beatAccent(math.floor(b), p22.meter) >= 1.05 and 1 or 0.35) * p24;
            local v26 = b % 4;
            local v27 = seg(v26, 0.15, 0.95);
            local v28 = (v27 <= 0 or v27 >= 1) and 0 or math_sin(3.141592653589793 * v27);
            local v29 = seg(v26, 2.15, 2.95);
            local v30 = (v29 <= 0 or v29 >= 1) and 0 or math_sin(3.141592653589793 * v29);
            local v31 = seg(b % 1, 0.25, 0.75);
            local v32 = -8 * ((v31 <= 0 or v31 >= 1) and 0 or math_sin(3.141592653589793 * v31)) * p24;
            local RF = p23.RF;
            local v33 = 0.1 * v28 * p24;
            local v34 = v32 - 8 * v28 * p24;
            RF[2] = RF[2] + v33;
            RF[3] = RF[3] + 0;
            RF[4] = RF[4] + v34;

            if v33 ~= 0 or v34 ~= 0 then
                RF[5] = 0;
                RF[6] = 1;
            end;

            local LF = p23.LF;
            local v35 = 0.1 * v30 * p24;
            local v36 = v32 - 8 * v30 * p24;
            LF[2] = LF[2] + v35;
            LF[3] = LF[3] + 0;
            LF[4] = LF[4] + v36;

            if v35 ~= 0 or v36 ~= 0 then
                LF[5] = 0;
                LF[6] = 1;
            end;

            local RF2 = p23.RF;
            RF2[1] = RF2[1] + 0.08 * v28 * p24;
            local LF2 = p23.LF;
            LF2[1] = LF2[1] - 0.08 * v30 * p24;
        end
    },
    Personality_Serious = {
        Stance = { 0.24, 0.06, 0.24, -0.06, 0.12, -3 },

        Move = function(p37, p38, p39) -- Line: 117, Name: Move
            -- upvalues: shift (copy), pulse (copy)
            local P = p38.P;
            P[1] = P[1] + 0.03 * shift(p37.b, 16, 0.15) * p39;
            local P2 = p38.P;
            P2[2] = P2[2] - 0.012 * pulse(p37.b) * p39;
            local Waist = p38.Waist;
            Waist[1] = Waist[1] - 3 * p37.held * p39;
        end
    },
    Personality_Cool = {
        X = 0.12,
        Z = -0.1,
        Stance = { 0.16, 0.16, 0.16, -0.18, 0.07, 0 },

        Move = function(p40, p41, p42) -- Line: 129, Name: Move
            -- upvalues: shift (copy), beatAccent (copy), curve (copy), Ease (copy)
            local b = p40.b;
            local P = p41.P;
            P[1] = P[1] + 0.04 * shift(b, 8, 0.5) * p42;

            if beatAccent(math.floor(b) + 1, p40.meter) >= 1.05 then
                p41.TapL = 10 * curve(Ease.Curves.Stroke, b % 1) * p42;
            end;

            local Waist = p41.Waist;
            Waist[1] = Waist[1] + 4 * p40.up * (1 - p40.snd) * p42;
        end
    },
    Personality_Comedic = {
        Stance = { 0.08, 0.06, 0.08, -0.06, 0.08, 0 },

        Move = function(p43, p44, p45) -- Line: 142, Name: Move
            -- upvalues: curve (copy), u2 (copy), shift (copy), math_sin (copy), seg (copy), inOutCubic (copy), outBack (copy)
            local b = p43.b;
            local v46 = b % 8;
            local v47 = curve(u2.Hitch, v46);
            local v48 = shift(b, 2, 0.5) * (1 - v47);
            local v49 = shift(b - 0.12, 2, 0.5) * (1 - v47);
            local P = p44.P;
            P[5] = P[5] + 16 * v48 * p45;
            local Waist = p44.Waist;
            Waist[2] = Waist[2] + (-14 * v49 + math_sin(3.141592653589793 * b / 8) * 6) * p45;

            for _, v in { p44.RF, p44.LF } do
                if v48 * p45 ~= 0 then
                    v[5] = 0;
                    v[6] = 1;
                    v[8] = v[8] + 12 * v48 * p45;
                end;
            end;

            local P2 = p44.P;
            P2[1] = P2[1] - 0.26 * v47 * p45;
            local P3 = p44.P;
            P3[6] = P3[6] - 4 * v47 * p45;
            local v50 = seg(v46, 2, 2.9);
            local v51 = ((v50 <= 0 or v50 >= 1) and 0 or math_sin(3.141592653589793 * v50)) * p45;

            if v51 > 0 then
                local RF = p44.RF;
                local v52 = 0.2 * v51;
                local v53 = -0.12 * v51;
                local v54 = -14 * v51;
                RF[2] = RF[2] + v52;
                RF[3] = RF[3] + v53;
                RF[4] = RF[4] + v54;

                if v52 ~= 0 or (v53 ~= 0 or v54 ~= 0) then
                    RF[5] = 0;
                    RF[6] = 0;
                end;
            end;

            local v55 = 4 * p43.meter;
            local v56 = b % v55;
            local P4 = p44.P;
            P4[2] = P4[2] - 0.14 * inOutCubic(seg(v56, v55 - 3.5, v55 - 2)) * (1 - outBack(seg(v56, v55 - 1, v55))) * p45;
            local Waist2 = p44.Waist;
            Waist2[1] = Waist2[1] + 10 * p43.held * p45;
        end
    },
    Personality_Showman = {
        Stance = { 0.1, 0.1, 0.22, -0.1, 0.07, 0 },

        Move = function(p57, p58, p59) -- Line: 171, Name: Move
            -- upvalues: curve (copy), u2 (copy), shift (copy), pulse (copy), seg (copy), math_sin (copy)
            local b = p57.b;
            local meter = p57.meter;
            local v60 = (b + 1.5) % (4 * meter);
            local v61 = curve(u2.LungeOver, v60);
            local v62 = curve(u2.LungeStep, v60);
            local v63 = curve(u2.LungeDeep, v60);
            local v64 = shift(b, 1, 0.6) * (1 - math.clamp(v63, 0, 1) * 0.6);
            local Waist = p58.Waist;
            Waist[3] = Waist[3] + 8 * v64 * p59;
            local Waist2 = p58.Waist;
            Waist2[1] = Waist2[1] + (14 * v63 - 2 * pulse(2 * b)) * p59;
            local P = p58.P;
            P[6] = P[6] - 3 * v64 * p59;
            local P2 = p58.P;
            P2[1] = P2[1] + 0.26 * v61 * p59;
            local P3 = p58.P;
            P3[2] = P3[2] - 0.14 * v63 * p59;
            local P4 = p58.P;
            P4[3] = P4[3] - 0.12 * v63 * p59;
            local v65 = seg(v60, 0.6, 1.5);
            local v66 = (v65 <= 0 or v65 >= 1) and 0 or math_sin(3.141592653589793 * v65);
            local v67 = seg(v60, 3.6, 4.5);
            local v68 = v66 + ((v67 <= 0 or v67 >= 1) and 0 or math_sin(3.141592653589793 * v67));
            local v69 = seg(b % meter, meter - 0.6, meter);
            local v70 = ((v69 <= 0 or v69 >= 1) and 0 or math_sin(3.141592653589793 * v69)) * (1 - v61) * (1 - v62);
            local LF = p58.LF;
            LF[3] = LF[3] - 0.25 * v62 * p59;

            if v68 * p59 == 0 then
                if v70 * p59 ~= 0 then
                    local LF2 = p58.LF;
                    local v71 = -16 * v70 * p59;
                    LF2[2] = LF2[2] + 0;
                    LF2[3] = LF2[3] + 0;
                    LF2[4] = LF2[4] + v71;

                    if v71 ~= 0 then
                        LF2[5] = 0;
                        LF2[6] = 1;
                    end;
                end;
            else
                local LF2 = p58.LF;
                local v72 = 0.07 * v68 * p59;
                local v73 = -8 * v68 * p59;
                LF2[2] = LF2[2] + v72;
                LF2[3] = LF2[3] + 0;
                LF2[4] = LF2[4] + v73;

                if v72 ~= 0 or v73 ~= 0 then
                    LF2[5] = 0;
                    LF2[6] = 0;
                end;
            end;
        end
    }
};
u2.Hitch = { { 0, 0 }, { 1, 0 }, { 1.8, 1 }, { 3.1, 1 }, { 4, 0 } };
u2.LungeOver = { { 0, 0 }, { 0.6, 1 }, { 1.5, 1 }, { 2.1, 0 }, { 3, 0 }, { 3.6, 1 }, { 4.5, 1 }, { 5.1, 0 } };
u2.LungeStep = { { 0.6, 0 }, { 1.5, 1 }, { 3.6, 1 }, { 4.5, 0 } };
u2.LungeDeep = {
    { 0.6, 0 },
    { 1.6, 1, outBack },
    { 3.5, 1 },
    { 4.5, 0 }
};
u2.Default = "Personality_OldSchool";

function u2.Step(p74, p75, p76) -- Line: 200
    -- upvalues: u2 (copy), math_sin (copy)
    local v77 = u2.Styles[p74] or u2.Styles[u2.Default];
    local Stance = v77.Stance;
    local P = p76.P;
    local RF = p76.RF;
    local LF = p76.LF;
    local v78 = -Stance[5];
    local v79 = v77.Z or 0;
    local v80 = Stance[6];
    P[1] = v77.X or 0;
    P[2] = v78;
    P[3] = v79;
    P[4] = v80;
    P[5] = 0;
    P[6] = 0;
    local v81 = Stance[2];
    RF[1] = Stance[1];
    RF[2] = 0;
    RF[3] = v81;
    RF[4] = 0;
    RF[5] = 1;
    RF[6] = 0;
    RF[7] = -8;
    RF[8] = 0;
    local v82 = Stance[4];
    LF[1] = -Stance[3];
    LF[2] = 0;
    LF[3] = v82;
    LF[4] = 0;
    LF[5] = 1;
    LF[6] = 0;
    LF[7] = 8;
    LF[8] = 0;
    local Waist = p76.Waist;
    local Waist2 = p76.Waist;
    p76.Waist[1] = 0;
    Waist[2] = 0;
    Waist2[3] = 0;
    p76.TapR = 0;
    p76.TapL = 0;

    if not p75.still then
        P[2] = P[2] + math_sin(p75.clock * 1.7 + p75.seed) * 0.012;
    end;

    if p75.g > 0.001 then
        v77.Move(p75, p76, p75.g);
    end;

    return p76;
end;

function u2.Ankle(p83, p84) -- Line: 219
    -- upvalues: math_rad (copy), u2 (copy), math_cos (copy), math_sin (copy)
    local v85 = math_rad(p83[7] or 0);
    local v86 = math_rad((p83[7] or 0) + (p83[8] or 0));
    local v87 = math_rad(p83[4]);
    local v88 = p84 * u2.HIP + p83[1];
    local v89 = -u2.LEG + p83[2];
    local v90 = p83[3];

    if p83[6] == 1 then
        local v91 = math_cos(v87) * 0.262 - math_sin(v87) * 0.5006;
        local v92 = math_sin(v87) * 0.262 + math_cos(v87) * 0.5006;
        v88 = v88 + (v92 * math_sin(v86) - math_sin(v85) * 0.5006);
        v89 = v89 + (v91 - 0.262);
        v90 = v90 + (v92 * math_cos(v86) - math_cos(v85) * 0.5006);
    end;

    return v88, v89, v90;
end;

function u2.Hip(p93, p94) -- Line: 232
    -- upvalues: math_rad (copy), u2 (copy), math_cos (copy), math_sin (copy)
    local v95 = math_rad(p93[4]);
    local v96 = math_rad(p93[5]);
    local v97 = math_rad(p93[6]);
    local v98 = p94 * u2.HIP;

    return p93[1] + v98 * math_cos(v96) * math_cos(v97), p93[2] + v98 * (math_sin(v97) * math_cos(v95) + math_sin(v96) * math_cos(v97) * math_sin(v95)), p93[3] + v98 * (math_sin(v97) * math_sin(v95) - math_sin(v96) * math_cos(v97) * math_cos(v95));
end;

function u2.Fit(p99, p100) -- Line: 240
    -- upvalues: u2 (copy), math_max (copy)
    local v101 = 0;

    for i = -1, 1, 2 do
        local v102, v103, v104 = u2.Hip(p99.P, i);
        local v105;

        if i == 1 then
            v105 = p99.RF;
        else
            v105 = p99.LF;
        end;

        local v106, v107, v108 = u2.Ankle(v105, i);
        local v109 = v106 - v102;
        local v110 = v108 - v104;
        local v111 = math_max(0, p100 * p100 - v109 * v109 - v110 * v110);
        local v112 = math.sqrt(v111) - 0.004;
        v101 = math_max(v101, v103 - v107 - v112);
        local _ = i;
    end;

    local P = p99.P;
    P[2] = P[2] - v101;

    return v101;
end;

return u2;