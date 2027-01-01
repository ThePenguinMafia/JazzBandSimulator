-- Decompiled with Potassium's decompiler.

local SoloTurn = require(script.Parent.SoloTurn);
local u1 = {
    FORM = "FeaturedDuet"
};
local u2 = {
    Perfect = 4,
    Great = 3,
    Ok = 2,
    Rough = 1
};

function u1.Row(p3) -- Line: 19
    -- upvalues: SoloTurn (copy), u1 (copy)
    if type(p3) ~= "table" then
        return nil;
    end;

    local v4 = tonumber(p3.Total) or 0;
    local math_max_ret = math.max(0, v4);

    if math_max_ret <= 0 then
        return nil;
    end;

    local v5;

    if p3.Mode == "Improv" then
        v5 = math_max_ret;
    else
        local v6 = tonumber(p3.Hit) or 0;
        v5 = math.clamp(v6, 0, math_max_ret);
    end;

    local v7;

    if p3.Mode == "Improv" then
        v7 = math_max_ret;
    else
        local v8 = tonumber(p3.Points) or v5;
        v7 = math.clamp(v8, 0, v5);
    end;

    local v9 = SoloTurn.Percent(v7, math_max_ret);
    local v10;

    if type(p3.Name) == "string" and p3.Name ~= "" then
        v10 = p3.Name;
    else
        v10 = nil;
    end;

    local v11 = {
        Name = v10,
        Difficulty = SoloTurn.DifficultyOf(p3),
        DifficultyId = SoloTurn.DifficultyIdOf(p3),
        Pct = v9,
        Shown = SoloTurn.ShownPercent(v9),
        Word = SoloTurn.Word(v9)
    };
    v11.Text = u1.RowText(v11, v11.Shown);

    return v11;
end;

function u1.RowText(p12, p13) -- Line: 47
    -- upvalues: SoloTurn (copy)
    local v14 = {};

    if p12.Name then
        table.insert(v14, p12.Name);
    end;

    if p12.Difficulty then
        table.insert(v14, p12.Difficulty);
    end;

    local string_format = string.format;
    local v15 = tonumber(p13) or 0;
    local math_floor_ret = math.floor(v15);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 100);
    table.insert(v14, string_format("%d%%", math_clamp_ret));
    table.insert(v14, SoloTurn.WordText(p12.Word));

    return table.concat(v14, " · ");
end;

function u1.Title(p16) -- Line: 61
    local v17 = {};

    for _, v in type(p16) ~= "table" and {} or p16 do
        local v18;

        if type(v) == "table" then
            v18 = v.Name;
        else
            v18 = false;
        end;

        if type(v18) == "string" and (v18 ~= "" and not table.find(v17, v18)) then
            table.insert(v17, v18);
        end;
    end;

    return #v17 == 0 and "Duet" or table.concat(v17, " & ", 1, (math.min(#v17, 2))) .. "\'s Duet";
end;

function u1.Lines(p19) -- Line: 77
    -- upvalues: u1 (copy), u2 (copy)
    local v20;

    if type(p19) == "table" then
        v20 = p19.Results;
    else
        v20 = false;
    end;

    if type(v20) ~= "table" then
        return nil;
    end;

    local v21 = {};
    local v22 = {};

    for _, v in v20 do
        if type(v) == "table" then
            if not v.Npc then
                table.insert(v22, v);
            end;

            local v23 = u1.Row(v);

            if v23 and #v21 < 2 then
                v23.Npc = v.Npc == true and true or nil;
                table.insert(v21, v23);
            end;
        end;
    end;

    if #v21 == 0 then
        return nil;
    end;

    local v24 = nil;

    for _, v in v21 do
        if not (v.Npc or v24 ~= nil and ((u2[v.Word] or 0) <= (u2[v24.Word] or 0) and (v.Word ~= v24.Word or v.Pct <= v24.Pct))) then
            v24 = v;
        end;
    end;

    local v25 = v24 or v21[1];
    local v26 = {};
    local v27 = {};

    for _, v in v21 do
        table.insert(v26, v.Text);
        local v28 = (not v.Name and "" or v.Name .. " ") .. string.format("%d%%", v.Shown);
        table.insert(v27, v28);
    end;

    return {
        u1.Title(v22),
        table.concat(v26, "\n"),
        v25.Word,
        Pct = v25.Pct,
        Encore = true,
        Duet = true,
        Rows = v21,
        Short = table.concat(v27, " · ")
    };
end;

function u1.Count(p29, p30) -- Line: 125
    -- upvalues: u1 (copy)
    local v31;

    if type(p29) == "table" then
        v31 = p29.Rows;
    else
        v31 = false;
    end;

    if type(v31) ~= "table" then
        return "";
    end;

    local v32 = tonumber(p30) or 1;
    local math_clamp_ret = math.clamp(v32, 0, 1);
    local v33 = {};

    for _, v in v31 do
        local RowText = u1.RowText;
        local math_floor_ret = math.floor(v.Shown * math_clamp_ret + 0.5);
        table.insert(v33, RowText(v, math_floor_ret));
    end;

    return table.concat(v33, "\n");
end;

function u1.CardText(p34) -- Line: 139
    -- upvalues: u1 (copy)
    local v35 = u1.Row(p34);

    return not v35 and "" or v35.Text;
end;

return u1;