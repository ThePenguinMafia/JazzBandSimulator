-- Decompiled with Potassium's decompiler.

local u2 = {
    FX = "KitB4",

    Brush = function(p1: string) -- Line: 23, Name: Brush
        return string.sub(p1, 1, 5) == "Brush";
    end
};

local function hitOf(p3: any, p4: string, p5: any, p6: any) -- Line: 31
    -- upvalues: u2 (copy)
    if type(p5) ~= "table" or (type(p5.Takes) ~= "table" or type(p5.Lean) ~= "string") then
        return nil;
    end;

    local v7 = {};

    for i, v in p5.Takes do
        if type(v) ~= "table" or (#v == 0 or p3.Layers[i] == nil) then
            return nil;
        end;

        local v8 = i;
        local v9 = {};

        for i2, v2 in v do
            local v10 = p3.Files[v2.File];

            if type(v10) ~= "table" or (v10.Layer ~= v8 or (type(v2.Start) ~= "number" or (type(v2.Length) ~= "number" or (type(v2.Gain) ~= "number" or (v2.Start < 0 or (v2.Length <= 0 or (v2.Start + v2.Length > v10.Seconds + 0.001 or (v2.Gain <= 0 or v2.Gain >= 4)))))))) then
                return nil;
            end;

            v9[i2] = {
                File = v2.File,
                Start = v2.Start,
                Length = v2.Length,
                Gain = v2.Gain,
                I = i2
            };
        end;

        v7[v8] = v9;
    end;

    local v11 = {};

    for _, v in v7[p3.Base] or {} do
        if v.File == p5.Lean then
            table.insert(v11, v);
        end;
    end;

    if #v11 == 0 then
        return nil;
    end;

    local v12 = v11[1];

    return {
        B4 = true,
        File = v12.File,
        Start = v12.Start,
        Length = v12.Length,
        Gain = v12.Gain,
        Fx = u2.FX,
        Takes = v7,
        Lean = v11,
        LayerVel = p3.Layers,
        GS2 = p6
    };
end;

function u2.Apply(p13: any, p14: any, p15: boolean, p16: any, p17: any, p18: any, p19: string?) -- Line: 71
    -- upvalues: u2 (copy), hitOf (copy)
    local v20;

    if type(p14) == "table" then
        v20 = p14.Audio;
    else
        v20 = false;
    end;

    if type(v20) ~= "table" or v20.DrumKit ~= "B4" then
        return false;
    end;

    if type(p13) ~= "table" or (type(p13.Files) ~= "table" or (type(p13.Hits) ~= "table" or (type(p13.Layers) ~= "table" or (p19 == nil or p13.Base ~= p19)))) then
        return false;
    end;

    local Drums = p16.Drums;

    if type(Drums) ~= "table" or (Drums.Kind ~= "Kit" or type(Drums.Hits) ~= "table") then
        return false;
    end;

    if p15 then
        p15 = p13.StudioLocal == true;
    end;

    local v21 = 0;

    for _, v in p13.Files do
        if type(v) ~= "table" or (v.Bank ~= Drums.Bank or (type(v.Seconds) ~= "number" or (type(v.Layer) ~= "string" or not (p15 or type(v.Cloud) == "string" and string.match(v.Cloud, "^rbxassetid://%d+$") ~= nil)))) then
            return false;
        end;

        v21 = v21 + 1;
    end;

    if v21 == 0 then
        return false;
    end;

    local v22 = {};

    for i, v in p13.Hits do
        local v23 = Drums.Hits[i];

        if v23 ~= nil and not u2.Brush(i) then
            local v24 = hitOf(p13, i, v, v23);

            if not v24 then
                return false;
            end;

            v22[i] = v24;
        end;
    end;

    if next(v22) == nil then
        return false;
    end;

    local table_clone_ret = table.clone(Drums);
    table_clone_ret.Hits = table.clone(Drums.Hits);

    for i, v in v22 do
        table_clone_ret.Hits[i] = v;
    end;

    p16.Drums = table_clone_ret;

    for i, v in p13.Files do
        if v.Layer == p19 then
            p17[i] = v;
        else
            p18[i] = v;
        end;
    end;

    return true;
end;

function u2.Pick(p25: any, p26: number?, p27: table, p28: string, p29: boolean, p30: function, p31: userdata) -- Line: 132
    local v32 = { p25.Lean };

    if not p29 then
        local v33;

        if p26 then
            v33 = require(script.Parent.SampleBanks).LayerFor(p25.LayerVel, p26);
        else
            v33 = nil;
        end;

        v32 = { v33 and p25.Takes[v33] or p25.Takes.mf, p25.Takes.mf };
    end;

    for _, v in v32 do
        local v34 = {};
        local v35 = nil;

        for _, v2 in v do
            if p30(v2.File) then
                if v2.I == p27[p28] then
                    v35 = v2;
                else
                    table.insert(v34, v2);
                    v35 = v2;
                end;
            end;
        end;

        if #v34 > 0 then
            v35 = v34[p31:NextInteger(1, #v34)];
        end;

        if v35 then
            p27[p28] = v35.I;

            return v35;
        end;
    end;

    return nil;
end;

u2.Piece = {
    Ride = "Ride",
    RideBell = "Ride",
    HatOpen = "HatOpen",
    Crash = "Crash"
};
u2.Rings = {
    Ride = 4,
    HatOpen = 2,
    Crash = 3
};
u2.HandOver = 0.18;
u2.Choke = {
    HatClosed = 0.035,
    HatPedal = 0.045
};

function u2.Ends(p36: any, p37: string, p38: any, p39: number) -- Line: 168
    -- upvalues: u2 (copy)
    local v40 = {};
    local v41 = u2.Choke[p37];

    if v41 and p36.HatOpen then
        for _, v in p36.HatOpen do
            table.insert(v40, {
                H = v.H,
                At = p39,
                Fade = v41
            });
        end;

        p36.HatOpen = nil;
    end;

    local v42 = u2.Piece[p37];

    if v42 then
        local v43 = p36[v42];

        if not v43 then
            v43 = {};
            p36[v42] = v43;
        end;

        table.insert(v43, {
            H = p38,
            At = p39
        });

        while #v43 > u2.Rings[v42] do
            local v44 = {
                H = table.remove(v43, 1).H,
                At = p39,
                Fade = u2.HandOver
            };
            table.insert(v40, v44);
        end;
    end;

    return v40;
end;

return u2;