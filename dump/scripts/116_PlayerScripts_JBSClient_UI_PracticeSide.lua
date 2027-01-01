-- Decompiled with Potassium's decompiler.

local u1 = {
    EDGE = 12,
    GAP = 8,
    ROW_GAP = 8,
    LINE_GAP = 6,
    LINE_H = 18,
    LOW = 0.42,
    PANEL_MIN = 260
};

function u1.SideNeed(p2, p3) -- Line: 22
    -- upvalues: u1 (copy)
    return u1.EDGE + p2 + u1.GAP + p3 + u1.GAP + 4;
end;

function u1.PanelWidth(p4, p5) -- Line: 28
    -- upvalues: u1 (copy)
    local PANEL_MIN = u1.PANEL_MIN;
    local v6 = p4 - 2 * (tonumber(p5) or 0);
    local math_min_ret = math.min(p4 * 0.62, 680, v6);
    local math_max_ret = math.max(PANEL_MIN, math_min_ret);

    return math.floor(math_max_ret);
end;

function u1.ImprovGuess(p7, p8, p9, p10) -- Line: 35
    -- upvalues: u1 (copy)
    local v11 = tonumber(p9) or 1;
    local math_max_ret = math.max(v11, 0.01);
    local v12 = p7 * math_max_ret;
    local v13 = u1.PanelWidth(v12, (tonumber(p10) or 0) * math_max_ret);
    local v14 = p8 * u1.LOW;

    return {
        Left = (v12 - v13) / 2 / math_max_ret,
        Right = (v12 + v13) / 2 / math_max_ret,
        Bottom = v14,
        BottomRight = v14
    };
end;

function u1.Place(p15, p16) -- Line: 56
    -- upvalues: u1 (copy)
    local EDGE = u1.EDGE;
    local GAP = u1.GAP;
    local v17 = {
        Clear = true,
        LineX = EDGE
    };
    local v18 = p16.BaseX - EDGE - p16.LeaveW - GAP;
    local v19 = p15.Bottom - GAP;
    local v20 = (p15.BottomRight or p15.Bottom) - GAP;
    local v21 = p15.Left - GAP;
    local v22 = p16.StopW ~= nil;
    local Top = p16.Top;

    if v22 then
        if v18 - p16.StopW >= p15.Right + GAP then
            local Top2 = p16.Top;
            v17.StopRight = true;
            v17.StopX = v18;
            v17.StopY = Top2;
        else
            local Top2 = p16.Top;
            v17.StopRight = false;
            v17.StopX = EDGE;
            v17.StopY = Top2;
            Top = p16.Top + p16.RowH + u1.LINE_GAP;
            v17.Clear = v17.Clear and p16.Top + p16.RowH <= v19;
        end;
    end;

    if p16.MetroW then
        local v23 = p16.Top + p16.RowH + u1.ROW_GAP;

        if v17.StopRight then
            v18 = v17.StopX - p16.StopW - GAP;
        end;

        if p16.BaseX - EDGE - p16.MetroW >= p15.Right + GAP and v23 + p16.RowH <= v20 then
            local v24 = p16.BaseX - EDGE;
            v17.MetroRight = true;
            v17.MetroX = v24;
            v17.MetroY = v23;
        elseif v18 - p16.MetroW >= p15.Right + GAP then
            local Top2 = p16.Top;
            v17.MetroRight = true;
            v17.MetroX = v18;
            v17.MetroY = Top2;
        elseif v22 and (not v17.StopRight and EDGE + p16.StopW + GAP + p16.MetroW <= v21) then
            local v25 = EDGE + p16.StopW + GAP;
            local Top2 = p16.Top;
            v17.MetroRight = false;
            v17.MetroX = v25;
            v17.MetroY = Top2;
        else
            v17.MetroRight = false;
            v17.MetroX = EDGE;
            v17.MetroY = Top;
            Top = Top + (p16.RowH + u1.LINE_GAP);
            local Clear = v17.Clear;

            if Clear then
                if EDGE + p16.MetroW <= v21 then
                    Clear = v17.MetroY + p16.RowH <= v19;
                else
                    Clear = false;
                end;
            end;

            v17.Clear = Clear;
        end;
    end;

    if v22 then
        v17.LineY = Top;
        v17.LineW = math.max(100, p15.Left - GAP - EDGE);
        local math_floor_ret = math.floor((p15.Bottom - 4 - v17.LineY) / u1.LINE_H);
        v17.Lines = math.clamp(math_floor_ret, 1, 3);
        v17.Clear = v17.Clear and v17.LineY + u1.LINE_H <= p15.Bottom - 4 + 1e-6;
    end;

    return v17;
end;

return u1;