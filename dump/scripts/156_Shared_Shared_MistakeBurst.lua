-- Decompiled with Potassium's decompiler.

local Chairs = require(script.Parent.Chairs);
local u3 = {
    WINDOW = 0.3,

    Group = function(p1: string?) -- Line: 28, Name: Group
        -- upvalues: Chairs (copy)
        if type(p1) ~= "string" then
            return nil;
        end;

        if p1 == "DRUMS" then
            return "Kit";
        end;

        local v2 = Chairs.Get(p1);

        if v2 then
            return v2.Section;
        end;

        return nil;
    end,

    new = function() -- Line: 42, Name: new
        return {
            List = {}
        };
    end
};

function u3.Admit(p4: table, p5: number, p6: string, p7: number?) -- Line: 55
    -- upvalues: u3 (copy)
    local List = p4.List;

    for i = #List, 1, -1 do
        local v8 = List[i];
        local v9;

        if p5 - v8.At > u3.WINDOW or (p5 < v8.At - u3.WINDOW or #v8.Handles == 0 and #v8.Extras == 0) then
            table.remove(List, i);
            v9 = i;
        else
            v9 = i;
        end;
    end;

    local v10 = u3.Group(p6) or p6;
    local v11 = (type(p7) ~= "number" or p7 ~= p7) and (1 / 0) or p7;
    local v12 = {};
    local v13 = nil;
    local v14 = 0;

    for i, v in List do
        v12[v.Group] = true;

        if v.Group == v10 then
            v14 = i;
            v13 = v;
        end;
    end;

    local v15 = {
        Play = false,
        Extras = false,
        Cancel = nil,
        Entry = nil,
        CancelExtras = {}
    };

    if v13 then
        if v13.Dist <= v11 then
            return v15;
        end;

        v15.Cancel = v13;
        table.remove(List, v14);
    end;

    v12[v10] = true;
    local v16 = 0;

    for _ in v12 do
        v16 = v16 + 1;
    end;

    local v17 = {
        Group = v10,
        Chair = p6,
        At = p5,
        Dist = v11,
        Handles = {},
        Extras = {}
    };
    table.insert(List, v17);
    v15.Play = true;
    v15.Entry = v17;
    v15.Extras = v16 < 2;

    if v16 >= 2 then
        for _, v in List do
            if v ~= v17 and #v.Extras > 0 then
                table.insert(v15.CancelExtras, v);
            end;
        end;
    end;

    return v15;
end;

return u3;