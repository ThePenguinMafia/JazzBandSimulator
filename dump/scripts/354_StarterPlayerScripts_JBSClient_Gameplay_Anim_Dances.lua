-- Decompiled with Potassium's decompiler.

local Ease = require(script.Parent.Ease);
local pulse = Ease.pulse;
local shift = Ease.shift;
local seg = Ease.seg;
local outCubic = Ease.outCubic;
local inOutCubic = Ease.inOutCubic;

local function set3(p1, p2, p3, p4) -- Line: 22
    p1[1] = p2;
    p1[2] = p3;
    p1[3] = p4;
end;

local function pelvis(p5, p6, p7, p8, p9, p10, p11) -- Line: 26
    local P = p5.P;
    P[1] = p6;
    P[2] = p7;
    P[3] = p8;
    P[4] = p9;
    P[5] = p10;
    P[6] = p11;
end;

local function foot(p12, p13, p14, p15, p16, p17, p18) -- Line: 31
    p12[1] = p13;
    p12[2] = p14;
    p12[3] = p15;
    p12[4] = p16;
    p12[5] = p17;
    p12[6] = p18;
end;

local v19 = {
    newPose = function() -- Line: 37, Name: newPose
        return {
            P = { 0, 0, 0, 0, 0, 0 },
            Waist = { 0, 0, 0 },
            Neck = { 0, 0, 0 },
            RS = { 0, 0, 0 },
            RE = { 0, 0, 0 },
            LS = { 0, 0, 0 },
            LE = { 0, 0, 0 },
            RF = { 0, 0, 0, 0, 1, 0 },
            LF = { 0, 0, 0, 0, 1, 0 }
        };
    end
};

local function heelLift(p20, p21, p22) -- Line: 47
    -- upvalues: seg (copy)
    local v23 = seg(p20, p21, p22);

    return (v23 <= 0 or v23 >= 1) and 0 or math.sin(3.141592653589793 * v23);
end;

function v19.Sway(p24, p25, p26) -- Line: 57
    -- upvalues: shift (copy), pulse (copy)
    local v27 = shift(p24, 2, 0.75);
    local v28 = shift(p24 - p26, 2, 0.75);
    local v29 = shift(p24 - 2 * p26, 2, 0.75);
    local v30 = shift(p24 - 1.5 * p26, 2, 0.75);
    local v31 = pulse(p24);
    local P = p25.P;
    P[1] = 0.12 * v27;
    P[2] = -0.07 - 0.035 * v31;
    P[3] = 0;
    P[4] = 0;
    P[5] = -5 * v27;
    P[6] = 3 * v27;
    local Waist = p25.Waist;
    Waist[1] = 2;
    Waist[2] = 3 * v27;
    Waist[3] = -4 * v27;
    local Neck = p25.Neck;
    local v32 = 2 + 2.5 * pulse(p24 - 1.5 * p26);
    Neck[1] = v32;
    Neck[2] = -1.5 * v30;
    Neck[3] = 2 * v30;
    local RS = p25.RS;
    RS[1] = 12 + 8 * v28;
    RS[2] = 0;
    RS[3] = -7;
    local RE = p25.RE;
    RE[1] = 34 + 8 * v29;
    RE[2] = 0;
    RE[3] = 0;
    local LS = p25.LS;
    LS[1] = 12 - 8 * v28;
    LS[2] = 0;
    LS[3] = 7;
    local LE = p25.LE;
    LE[1] = 34 - 8 * v29;
    LE[2] = 0;
    LE[3] = 0;
    local RF = p25.RF;
    RF[1] = 0;
    RF[2] = 0;
    RF[3] = 0;
    RF[4] = 0;
    RF[5] = 1;
    RF[6] = 0;
    local LF = p25.LF;
    LF[1] = 0;
    LF[2] = 0;
    LF[3] = 0;
    LF[4] = 0;
    LF[5] = 1;
    LF[6] = 0;
end;

function v19.Swing(p33, p34, p35) -- Line: 76
    -- upvalues: shift (copy), pulse (copy), seg (copy)
    local v36 = shift(p33, 1, 0.5);
    local v37 = shift(p33 - p35, 1, 0.5);
    local v38 = shift(p33 - 2 * p35, 1, 0.5);
    local v39 = pulse(p33);
    local P = p34.P;
    P[1] = 0.2 * v36;
    P[2] = -0.09 - 0.08 * v39;
    P[3] = 0;
    P[4] = 0;
    P[5] = -9 * v36;
    P[6] = 4 * v36;
    local Waist = p34.Waist;
    Waist[1] = 6;
    Waist[2] = 4 * v37;
    Waist[3] = -4 * v36;
    local Neck = p34.Neck;
    local v40 = 5 * pulse(p33 - 1.5 * p35);
    Neck[1] = v40;
    Neck[2] = 0;
    Neck[3] = 2 * v37;
    local RS = p34.RS;
    RS[1] = 34 + 22 * v37;
    RS[2] = 0;
    RS[3] = -16;
    local RE = p34.RE;
    RE[1] = 80 + 8 * v38;
    RE[2] = 0;
    RE[3] = 0;
    local LS = p34.LS;
    LS[1] = 34 - 22 * v37;
    LS[2] = 0;
    LS[3] = 16;
    local LE = p34.LE;
    LE[1] = 80 - 8 * v38;
    LE[2] = 0;
    LE[3] = 0;
    local v41 = math.floor(p33) % 2 == 0;
    local v42 = seg(p33 % 1, 0.06, 0.44);
    local v43 = (v42 <= 0 or v42 >= 1) and 0 or math.sin(3.141592653589793 * v42);

    if v41 then
        local RF = p34.RF;
        RF[1] = 0;
        RF[2] = 0;
        RF[3] = 0;
        RF[4] = -22 * v43;
        RF[5] = v43 > 0 and 0 or 1;
        RF[6] = 1;
        local LF = p34.LF;
        LF[1] = 0;
        LF[2] = 0;
        LF[3] = 0;
        LF[4] = 0;
        LF[5] = 1;
        LF[6] = 0;

        return;
    end;

    local LF = p34.LF;
    LF[1] = 0;
    LF[2] = 0;
    LF[3] = 0;
    LF[4] = -22 * v43;
    LF[5] = v43 > 0 and 0 or 1;
    LF[6] = 1;
    local RF = p34.RF;
    RF[1] = 0;
    RF[2] = 0;
    RF[3] = 0;
    RF[4] = 0;
    RF[5] = 1;
    RF[6] = 0;
end;

local function kick(p44, p45, p46, p47, p48) -- Line: 103
    -- upvalues: outCubic (copy), seg (copy), inOutCubic (copy)
    if p44 < p45 or p48 <= p44 then
        return 0;
    end;

    if p44 < p46 then
        return outCubic(seg(p44, p45, p46));
    end;

    return p44 < p47 and 1 or 1 - inOutCubic(seg(p44, p47, p48));
end;

function v19.Charleston(p49, p50, p51) -- Line: 118
    -- upvalues: outCubic (copy), seg (copy), inOutCubic (copy), pulse (copy)
    local v52 = p49 % 4;
    local v53;

    if v52 < 0 or v52 >= 0.95 then
        v53 = 0;
    elseif v52 < 0.32 then
        v53 = outCubic(seg(v52, 0, 0.32));
    else
        v53 = v52 < 0.55 and 1 or 1 - inOutCubic(seg(v52, 0.55, 0.95));
    end;

    local v54;

    if v52 < 2 or v52 >= 2.95 then
        v54 = 0;
    elseif v52 < 2.32 then
        v54 = outCubic(seg(v52, 2, 2.32));
    else
        v54 = v52 < 2.55 and 1 or 1 - inOutCubic(seg(v52, 2.55, 2.95));
    end;

    local v55 = (p49 - p51) % 4;
    local v56;

    if v55 < 0 or v55 >= 0.95 then
        v56 = 0;
    elseif v55 < 0.32 then
        v56 = outCubic(seg(v55, 0, 0.32));
    else
        v56 = v55 < 0.55 and 1 or 1 - inOutCubic(seg(v55, 0.55, 0.95));
    end;

    local v57;

    if v55 < 2 or v55 >= 2.95 then
        v57 = 0;
    elseif v55 < 2.32 then
        v57 = outCubic(seg(v55, 2, 2.32));
    else
        v57 = v55 < 2.55 and 1 or 1 - inOutCubic(seg(v55, 2.55, 2.95));
    end;

    local v58 = (p49 - 2 * p51) % 4;
    local v59;

    if v58 < 0 or v58 >= 0.95 then
        v59 = 0;
    elseif v58 < 0.32 then
        v59 = outCubic(seg(v58, 0, 0.32));
    else
        v59 = v58 < 0.55 and 1 or 1 - inOutCubic(seg(v58, 0.55, 0.95));
    end;

    local v60;

    if v58 < 2 or v58 >= 2.95 then
        v60 = 0;
    elseif v58 < 2.32 then
        v60 = outCubic(seg(v58, 2, 2.32));
    else
        v60 = v58 < 2.55 and 1 or 1 - inOutCubic(seg(v58, 2.55, 2.95));
    end;

    local v61 = -0.1 - 0.06 * pulse(p49);
    local P = p50.P;
    P[1] = -0.22;
    P[2] = v61;
    P[3] = 0;
    P[4] = 0;
    P[5] = 12 * v53 - 12 * v54;
    P[6] = -2;
    local Waist = p50.Waist;
    Waist[1] = 4 - 6 * v53 + 9 * v54;
    Waist[2] = -8 * v53 + 8 * v54;
    Waist[3] = 2;
    local Neck = p50.Neck;
    local v62 = 3 * pulse(p49 - 1.5 * p51);
    Neck[1] = v62;
    Neck[2] = 6 * v56 - 6 * v57;
    Neck[3] = 0;
    local RS = p50.RS;
    RS[1] = 10 - 38 * v56 + 44 * v57;
    RS[2] = 0;
    RS[3] = -26;
    local RE = p50.RE;
    RE[1] = 18 + 12 * v59;
    RE[2] = 0;
    RE[3] = 0;
    local LS = p50.LS;
    LS[1] = 10 + 44 * v56 - 38 * v57;
    LS[2] = 0;
    LS[3] = 26;
    local LE = p50.LE;
    LE[1] = 18 + 12 * v60;
    LE[2] = 0;
    LE[3] = 0;
    local LF = p50.LF;
    LF[1] = 0;
    LF[2] = 0;
    LF[3] = 0;
    LF[4] = 0;
    LF[5] = 1;
    LF[6] = 0;

    if math.max(v53, v54) <= 0 then
        local RF = p50.RF;
        RF[1] = 0;
        RF[2] = 0;
        RF[3] = 0;
        RF[4] = 0;
        RF[5] = 1;
        RF[6] = 0;

        return;
    end;

    local RF = p50.RF;
    RF[1] = 0;
    RF[2] = 0.34 * v53 + 0.36 * v54;
    RF[3] = -0.5 * v53 + 0.45 * v54;
    RF[4] = -26 * v53 - 34 * v54;
    RF[5] = 0;
    RF[6] = 0;
end;

function v19.ShimSham(p63, p64, p65) -- Line: 145
    -- upvalues: shift (copy), pulse (copy), seg (copy)
    local v66 = shift(p63, 1, 0.36);
    local v67 = pulse(2 * p63);
    local v68 = pulse(2 * (p63 - p65));
    local v69 = pulse(2 * (p63 - 2 * p65));
    local P = p64.P;
    P[1] = 0.2 * v66;
    P[2] = -0.09 - 0.05 * v67;
    P[3] = 0;
    P[4] = 0;
    P[5] = -4 * v66;
    P[6] = 2 * v66;
    local Waist = p64.Waist;
    Waist[1] = 10;
    Waist[2] = 2 * v66;
    Waist[3] = -3 * v66;
    local Neck = p64.Neck;
    Neck[1] = -3 + 3 * pulse(2 * (p63 - 1.5 * p65));
    Neck[2] = 0;
    Neck[3] = 0;
    local RS = p64.RS;
    RS[1] = 62 + 4 * v68;
    RS[2] = 0;
    RS[3] = -16 - 10 * v66;
    local RE = p64.RE;
    RE[1] = 72 + 18 * v69;
    RE[2] = 0;
    RE[3] = 0;
    local LS = p64.LS;
    LS[1] = 62 + 4 * v68;
    LS[2] = 0;
    LS[3] = 16 - 10 * v66;
    local LE = p64.LE;
    LE[1] = 72 - 18 * v69;
    LE[2] = 0;
    LE[3] = 0;
    local v70 = seg(p63 % 1, 0.06, 0.62);
    local v71 = (v70 <= 0 or v70 >= 1) and 0 or math.sin(3.141592653589793 * v70);
    local v72 = math.floor(p63) % 2 == 0;
    local v73;

    if v72 then
        v73 = p64.RF;
    else
        v73 = p64.LF;
    end;

    local v74;

    if v72 then
        v74 = p64.LF;
    else
        v74 = p64.RF;
    end;

    if v71 > 0 then
        local v75 = math.sin(3.141592653589793 * v70 * 0.5) * -0.2 * v71;
        v73[1] = 0;
        v73[2] = v71 * 0.07;
        v73[3] = v75;
        v73[4] = v71 * -10;
        v73[5] = 0;
        v73[6] = 0;
    else
        v73[1] = 0;
        v73[2] = 0;
        v73[3] = 0;
        v73[4] = 0;
        v73[5] = 1;
        v73[6] = 0;
    end;

    v74[1] = 0;
    v74[2] = 0;
    v74[3] = 0;
    v74[4] = 0;
    v74[5] = 1;
    v74[6] = 0;
end;

local u76 = { { 0, 0 }, { 2.45, 0 }, { 2.95, -1 }, { 3.9, -1 }, { 4, 0 } };

function v19.Lindy(p77, p78, p79) -- Line: 174
    -- upvalues: outCubic (copy), seg (copy), inOutCubic (copy), Ease (copy), u76 (copy), pulse (copy)
    local v80 = p77 % 4;
    local v81;

    if v80 < 3 or v80 >= 3.9 then
        v81 = 0;
    elseif v80 < 3.3 then
        v81 = outCubic(seg(v80, 3, 3.3));
    else
        v81 = v80 < 3.55 and 1 or 1 - inOutCubic(seg(v80, 3.55, 3.9));
    end;

    local v82 = (p77 - p79) % 4;
    local v83;

    if v82 < 3 or v82 >= 3.9 then
        v83 = 0;
    elseif v82 < 3.3 then
        v83 = outCubic(seg(v82, 3, 3.3));
    else
        v83 = v82 < 3.55 and 1 or 1 - inOutCubic(seg(v82, 3.55, 3.9));
    end;

    local v84 = Ease.curve(u76, v80);
    local v85 = pulse(p77);
    local v86 = pulse(p77 - p79);
    local v87 = pulse(p77 - 2 * p79);
    local P = p78.P;
    P[1] = 0.22 * v84;
    P[2] = -0.11 - 0.11 * v85 * (1 - v81);
    P[3] = 0;
    P[4] = 0;
    P[5] = 10 * v81;
    P[6] = -3 * v84;
    local Waist = p78.Waist;
    Waist[1] = 12 - 8 * v81;
    Waist[2] = 6 * v81;
    Waist[3] = 3 * v84;
    local Neck = p78.Neck;
    Neck[1] = 6 * pulse(p77 - 1.5 * p79);
    Neck[2] = 0;
    Neck[3] = 0;
    local RS = p78.RS;
    RS[1] = 40 + 22 * v86 - 30 * v83;
    RS[2] = 0;
    RS[3] = -24;
    local RE = p78.RE;
    RE[1] = 70 - 12 * v87;
    RE[2] = 0;
    RE[3] = 0;
    local LS = p78.LS;
    LS[1] = 120 + 26 * v83;
    LS[2] = 0;
    LS[3] = 30;
    local LE = p78.LE;
    LE[1] = 30 + 10 * v87;
    LE[2] = 0;
    LE[3] = 0;
    local LF = p78.LF;
    LF[1] = 0;
    LF[2] = 0;
    LF[3] = 0;
    LF[4] = 0;
    LF[5] = 1;
    LF[6] = 0;

    if v81 <= 0 then
        local RF = p78.RF;
        RF[1] = 0;
        RF[2] = 0;
        RF[3] = 0;
        RF[4] = 0;
        RF[5] = 1;
        RF[6] = 0;

        return;
    end;

    local RF = p78.RF;
    RF[1] = 0;
    RF[2] = 0.4 * v81;
    RF[3] = -0.55 * v81;
    RF[4] = -30 * v81;
    RF[5] = 0;
    RF[6] = 0;
end;

function v19.Partner(p88, p89, p90) -- Line: 199
    -- upvalues: shift (copy), pulse (copy)
    local v91 = shift(p88, 2, 0.6);
    local v92 = shift(p88 - p90, 2, 0.6);
    local v93 = pulse(p88);
    local P = p89.P;
    P[1] = 0.03 * v91;
    P[2] = -0.09 - 0.06 * v93;
    P[3] = -0.1 * v91;
    P[4] = -2 * v91;
    P[5] = 6 * v91;
    P[6] = 0;
    local Waist = p89.Waist;
    Waist[1] = 4 - 3 * v91;
    Waist[2] = -4 * v91;
    Waist[3] = 0;
    local Neck = p89.Neck;
    local v94 = 4 * pulse(p88 - 1.5 * p90);
    Neck[1] = v94;
    Neck[2] = 3 * v92;
    Neck[3] = 0;
    local RS = p89.RS;
    RS[1] = 52 + 6 * v92;
    RS[2] = 0;
    RS[3] = 10;
    local RE = p89.RE;
    RE[1] = 34 + 4 * v92;
    RE[2] = 0;
    RE[3] = 0;
    local LS = p89.LS;
    LS[1] = 52 - 6 * v92;
    LS[2] = 0;
    LS[3] = -10;
    local LE = p89.LE;
    LE[1] = 34 - 4 * v92;
    LE[2] = 0;
    LE[3] = 0;
    local RF = p89.RF;
    RF[1] = 0;
    RF[2] = 0;
    RF[3] = 0;
    RF[4] = 0;
    RF[5] = 1;
    RF[6] = 0;
    local LF = p89.LF;
    LF[1] = 0;
    LF[2] = 0;
    LF[3] = 0;
    LF[4] = 0;
    LF[5] = 1;
    LF[6] = 0;
end;

v19.Styles = { "Sway", "Swing", "Charleston", "ShimSham", "Lindy", "Partner" };

return v19;