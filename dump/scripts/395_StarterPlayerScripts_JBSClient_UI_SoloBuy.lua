-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local MarketplaceService = game:GetService("MarketplaceService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Products = require(Shared.Products);
local Small = require(Shared.UITheme).Small;
local u1 = {};
local u2 = {
    Row = {
        PadX = 10,
        Icon = 24,
        Gap = 8,
        PadR = 12
    },
    Tight = {
        PadX = 6,
        Icon = 18,
        Gap = 5,
        PadR = 6
    }
};
local u3 = { {
        Key = "GuaranteedSolo",
        Icon = "mic",
        Group = "Group"
    }, {
        Key = "FeaturedEncore",
        Icon = "star",
        Group = "EncoreGroup"
    }, {
        Key = "FeaturedDuet",
        Icon = "notes",
        Group = "DuetGroup"
    } };
u1.MARGIN = 12;
u1.MIN_W = 150;
u1.MIN_H = 52;
u1.GAP = 8;
u1.SMALL = Small;
u1.SPARE = 44;
u1.KEYS = { "GuaranteedSolo", "FeaturedEncore", "FeaturedDuet" };

function u1.Ordinal(p4) -- Line: 174
    local math_floor_ret = math.floor(p4);
    local v5 = math_floor_ret % 100;
    local v6 = math_floor_ret % 10;

    return tostring(math_floor_ret) .. (v5 >= 11 and v5 <= 13 and "th" or (v6 == 1 and "st" or (v6 == 2 and "nd" or (v6 == 3 and "rd" or "th"))));
end;

function u1.LineText(p7, p8) -- Line: 182
    -- upvalues: u1 (copy)
    local v9 = tonumber(p7);

    if not v9 or v9 < 1 then
        return p8;
    end;

    local math_floor_ret = math.floor(v9);

    return math_floor_ret == 1 and "You\'re next!" or "In line: " .. u1.Ordinal(math_floor_ret);
end;

function u1.EncoreText(p10, p11, p12) -- Line: 198
    -- upvalues: u1 (copy)
    if type(p10) == "table" and p10.Busy == true then
        if p10.State == "Scheduled" then
            return "Playing now", true;
        end;

        local v13 = tonumber(p10.Place) or 1;
        local math_floor_ret = math.floor(v13);
        local math_max_ret = math.max(1, math_floor_ret);

        return math_max_ret == 1 and "Up next" or "In line: " .. u1.Ordinal(math_max_ret), true;
    end;

    local v14;

    if type(p10) == "table" then
        local v15 = tonumber(p10.Held) or 0;
        local math_floor_ret = math.floor(v15);
        v14 = math.max(0, math_floor_ret);
    else
        v14 = 0;
    end;

    local v16 = tonumber(p11) or 0;
    local v17 = math.floor(v16) - v14;
    local math_max_ret = math.max(0, v17);

    if math_max_ret > 0 then
        return "Saved: " .. tostring(math_max_ret), false;
    end;

    if v14 > 1 then
        return "Gifts waiting: " .. tostring(v14), false;
    end;

    if v14 ~= 1 then
        return p12, false;
    end;

    local v18;

    if type(p10.Gifts) == "table" then
        v18 = p10.Gifts[1];
    else
        v18 = false;
    end;

    local v19;

    if type(v18) == "table" and type(v18.ToName) == "string" then
        v19 = v18.ToName ~= "" and v18.ToName or nil;
    else
        v19 = nil;
    end;

    if not v19 then
        return "Gift waiting", false;
    end;

    local math_min_ret = math.min(#v19, 10);

    while math_min_ret < #v19 and math_min_ret > 0 do
        local string_byte_ret = string.byte(v19, math_min_ret + 1);

        if string_byte_ret < 128 or string_byte_ret >= 192 then
            break;
        end;

        math_min_ret = math_min_ret - 1;
    end;

    return "Gift for " .. string.sub(v19, 1, math_min_ret), false;
end;

function u1.EncoreWait(p20) -- Line: 234
    if type(p20) ~= "table" or p20.Busy ~= true then
        return nil;
    end;

    if p20.State == "Scheduled" then
        return "Your Featured Encore is playing now.";
    end;

    local v21 = tonumber(p20.Place) or 1;
    local math_floor_ret = math.floor(v21);
    local math_max_ret = math.max(1, math_floor_ret);

    return math_max_ret == 1 and "Your Featured Encore is up next!" or string.format("Your Featured Encore is number %d in line.", math_max_ret);
end;

u1.SONG_ON = {
    Performing = true,
    EncoreIntro = true,
    EncoreOutro = true
};

function u1.DuetBetween(p22, p23, p24) -- Line: 250
    -- upvalues: u1 (copy)
    if p24 == true then
        return false, "Song";
    end;

    if p23 == true then
        return false, "Encore";
    end;

    if u1.SONG_ON[p22] then
        return false, "Song";
    end;

    return true, nil;
end;

function u1.DuetText(p25, p26, p27, p28) -- Line: 265
    -- upvalues: u1 (copy)
    if type(p25) == "table" then
        if p25.State == "Scheduled" then
            return "Playing now", true;
        end;

        if p25.State == "Queued" then
            local v29 = tonumber(p25.Place) or 1;
            local math_floor_ret = math.floor(v29);
            local math_max_ret = math.max(1, math_floor_ret);

            return math_max_ret == 1 and "Up next" or "In line: " .. u1.Ordinal(math_max_ret), true;
        end;

        if p25.Awaiting ~= nil or p25.State == "Awaiting" then
            return "Waiting...", false;
        end;
    end;

    local v30 = tonumber(p26) or 0;
    local math_floor_ret = math.floor(v30);
    local math_max_ret = math.max(0, math_floor_ret);

    if math_max_ret > 0 then
        return "Saved: " .. tostring(math_max_ret), false;
    end;

    if p27 then
        return "Coming soon", false;
    end;

    return p28, false;
end;

function u1.DuetWait(p31) -- Line: 287
    if type(p31) ~= "table" or p31.State ~= "Queued" and p31.State ~= "Scheduled" then
        return nil;
    end;

    local v32 = (type(p31.With) ~= "string" or p31.With == "") and "Your Duet" or "Your Duet with " .. p31.With;

    if p31.State == "Scheduled" then
        return v32 .. " is playing now.";
    end;

    local v33 = tonumber(p31.Place) or 1;
    local math_floor_ret = math.floor(v33);
    local math_max_ret = math.max(1, math_floor_ret);

    if math_max_ret == 1 then
        return v32 .. " is up next!";
    end;

    return string.format("%s is number %d in line.", v32, math_max_ret);
end;

function u1.Box(p34, p35, p36, p37, p38) -- Line: 303
    -- upvalues: u2 (copy)
    local X = p38(p37.Name, "BodyBold", p35).X;
    local v39 = 0;

    for _, v in p37.Subs do
        local X2 = p38(v, "BodyMedium", p36).X;
        v39 = math.max(v39, X2);
    end;

    local Y = p38("Hg", "BodyBold", p35).Y;
    local math_ceil_ret = math.ceil(Y);
    local Y2 = p38("Hg", "BodyMedium", p36).Y;
    local math_ceil_ret2 = math.ceil(Y2);
    local math_max_ret = math.max(X, v39);
    local v40 = math.ceil(math_max_ret) + 2;

    if p34 == "Stack" then
        return v40 + 20, math_ceil_ret + 30 + math_ceil_ret2, math_ceil_ret, math_ceil_ret2;
    end;

    local v41 = u2[p34] or u2.Row;

    return v41.PadX + v41.Icon + v41.Gap + v40 + v41.PadR, math_ceil_ret + 8 + math_ceil_ret2, math_ceil_ret, math_ceil_ret2;
end;

function u1.Fit(p42, p43, p44, p45, p46, p47) -- Line: 324
    -- upvalues: u1 (copy)
    local math_ceil_ret = math.ceil(p44 or 0);
    local math_max_ret = math.max(1, math_ceil_ret);
    local math_max_ret2 = math.max(17, math_max_ret);

    if p42 then
        for i = math_max_ret2, math_max_ret, -1 do
            local math_max_ret3 = math.max(math_max_ret, i - 3);
            local v48 = i;

            for _, v in { "Stack", "Row", "Tight" } do
                local v49, v50, v51, v52 = u1.Box(v, v48, math_max_ret3, p46, p47);

                if v49 <= p42 and v50 <= p43 then
                    return {
                        Layout = v,
                        Name = v48,
                        Sub = math_max_ret3,
                        W = p42,
                        H = p43,
                        NameH = v51,
                        SubH = v52
                    };
                end;
            end;
        end;

        local _, _, v53, v54 = u1.Box("Tight", math_max_ret, math_max_ret, p46, p47);

        return {
            Layout = "Tight",
            Cut = true,
            Name = math_max_ret,
            Sub = math_max_ret,
            W = p42,
            H = p43,
            NameH = v53,
            SubH = v54
        };
    end;

    local math_max_ret3 = math.max(math_max_ret, 14);
    local v55, v56, v57, v58 = u1.Box("Row", math_max_ret2, math_max_ret3, p46, p47);

    return {
        Layout = "Row",
        Name = math_max_ret2,
        Sub = math_max_ret3,
        W = math.max(150, v55),
        H = math.max(52, p45 or 0, v56),
        NameH = v57,
        SubH = v58
    };
end;

function u1.FitRow(p59, p60, p61, p62, p63) -- Line: 350
    -- upvalues: u1 (copy)
    local math_ceil_ret = math.ceil(p61 or 0);
    local math_max_ret = math.max(1, math_ceil_ret);
    local v64 = #p62;

    if v64 == 0 then
        return nil;
    end;

    for i = math.max(17, math_max_ret), math_max_ret, -1 do
        local math_max_ret2 = math.max(math_max_ret, i - 3);
        local v65 = i;

        for _, v in { "Stack", "Row", "Tight" } do
            local v66 = (v64 - 1) * 8;
            local v67 = v;
            local v68 = 0;
            local v69 = {};
            local v70 = 0;
            local v71 = 0;

            for i2, v2 in p62 do
                local v72, v73;
                v72, v73, v71, v70 = u1.Box(v67, v65, math_max_ret2, v2, p63);
                v69[i2] = v72;
                v66 = v66 + v72;
                v68 = math.max(v68, v73);
            end;

            if v66 <= p59 and v68 <= p60 then
                local v74 = (p59 - (v64 - 1) * 8) / v64;
                local v75 = 0;

                for _, v2 in v69 do
                    v75 = math.max(v75, v2);
                end;

                local v76 = (p59 - v66) / v64;
                local v77 = 0;
                local v78 = {};

                for i2, v2 in v69 do
                    local v79;

                    if v75 <= v74 then
                        v79 = v74;
                    else
                        v79 = v2 + v76;
                    end;

                    v78[i2] = {
                        Y = 0,
                        X = v77,
                        W = v79,
                        H = p60,
                        Fit = {
                            Layout = v67,
                            Name = v65,
                            Sub = math_max_ret2,
                            W = v79,
                            H = p60,
                            NameH = v71,
                            SubH = v70
                        }
                    };
                    v77 = v77 + (v79 + 8);
                end;

                return {
                    Layout = v67,
                    Name = v65,
                    Sub = math_max_ret2,
                    W = p59,
                    H = p60,
                    Items = v78
                };
            end;
        end;
    end;

    return nil;
end;

function u1.Column(p80) -- Line: 390
    local v81 = 0;

    for _, v in p80 do
        v81 = math.max(v81, v.W);
    end;

    local v82 = 0;
    local v83 = {};

    for i, v in p80 do
        if i > 1 then
            v82 = v82 + 8;
        end;

        v83[i] = {
            X = 0,
            Y = v82,
            W = v81,
            H = v.H
        };
        v82 = v82 + v.H;
    end;

    return {
        W = v81,
        H = v82,
        Items = v83
    };
end;

function u1.Place(u84) -- Line: 416
    -- upvalues: u1 (copy)
    local Lanes = u84.Lanes;

    if not Lanes then
        return {
            Placement = "Hidden",
            Why = "NoLanes"
        };
    end;

    local function bar(p85) -- Line: 421
        -- upvalues: u84 (copy)
        return u84.Slot and {
            Placement = "TopBar",
            Why = p85
        } or {
            Placement = "Hidden",
            Why = p85 .. ", no top slot"
        };
    end;

    local W = u84.W;
    local H = u84.H;

    if u84.Columns then
        local Columns = u84.Columns;
        local v86 = 12;
        local math_floor_ret = math.floor(Columns.Y + Columns.H - H);

        if u84.Ballot or (Columns.X + Columns.W < v86 + W or math_floor_ret < Columns.Y + 44) then
            return u84.Slot and {
                Placement = "TopBar",
                Why = "TallLanes"
            } or {
                Placement = "Hidden",
                Why = "TallLanes, no top slot"
            };
        end;

        for _, v in u84.Busy or {} do
            if v86 < v.X + v.W and (v86 + W > v.X and (math_floor_ret < v.Y + v.H and math_floor_ret + H > v.Y)) then
                return {
                    Placement = "Hidden",
                    Why = "Busy"
                };
            end;
        end;

        return {
            Placement = "Left",
            X = 12,
            Y = math_floor_ret
        };
    end;

    local function free(p87, p88) -- Line: 439
        -- upvalues: u84 (copy), W (copy), H (copy)
        for _, v in u84.Busy or {} do
            if p87 < v.X + v.W and (p87 + W > v.X and (p88 < v.Y + v.H and p88 + H > v.Y)) then
                return {
                    Placement = "Hidden",
                    Why = "Busy"
                };
            end;
        end;

        return {
            Placement = "Left",
            X = p87,
            Y = p88
        };
    end;

    if u84.Middle and W <= Lanes.X - 24 then
        local v89 = u1.PlaceScreen({
            Screen = u84.Middle.Screen,
            W = W,
            H = H,
            Avoid = u84.Middle.Avoid,
            Soft = u84.Middle.Soft
        });

        if v89.Placement == "Screen" then
            return free(v89.X, v89.Y);
        end;
    end;

    if u84.Ballot then
        return u84.Slot and {
            Placement = "TopBar",
            Why = "Ballot"
        } or {
            Placement = "Hidden",
            Why = "Ballot, no top slot"
        };
    end;

    if Lanes.X - 24 < W then
        return u84.Slot and {
            Placement = "TopBar",
            Why = "Narrow"
        } or {
            Placement = "Hidden",
            Why = "Narrow, no top slot"
        };
    end;

    local v90 = Lanes.Y + Lanes.H - H;
    local v91 = u84.Avoid or {};

    for i = 1, #v91 + 1 do
        local _ = i;
        local v92 = false;

        for _, v in v91 do
            if v.X + v.W + 12 > 12 and (12 + W + 12 > v.X and (v90 < v.Y + v.H + 12 and v90 + H + 12 > v.Y)) then
                v90 = math.min(v90, v.Y - 12 - H);
                v92 = true;
            end;
        end;

        if not v92 then
            break;
        end;
    end;

    local math_floor_ret = math.floor(v90);

    return math_floor_ret < Lanes.Y + (u84.Keep or 0) + 12 and (u84.Slot and {
        Placement = "TopBar",
        Why = "NoRoom"
    } or {
        Placement = "Hidden",
        Why = "NoRoom, no top slot"
    }) or free(12, math_floor_ret);
end;

function u1.SlotAsk(p93, p94, p95) -- Line: 485
    -- upvalues: u1 (copy)
    local math_ceil_ret = math.ceil(p94 or 0);
    local math_max_ret = math.max(1, math_ceil_ret);
    local math_max_ret2 = math.max(17, math_max_ret);
    local v96 = (#p93 - 1) * 8;
    local v97 = (#p93 - 1) * 8;

    for _, v in p93 do
        v96 = v96 + (u1.Box("Tight", math_max_ret2, math.max(14, math_max_ret), v, p95) + 6);
        v97 = v97 + u1.Box("Tight", math_max_ret, math_max_ret, v, p95);
    end;

    if #p93 > 1 then
        return v96, v97;
    end;

    return v96, nil;
end;

function u1.Arrange(u98, u99, u100) -- Line: 503
    -- upvalues: u1 (copy), Small (copy)
    local MinText = u98.MinText;
    local MinTouch = u98.MinTouch;
    local u101 = {};

    for i, v in u99 do
        u101[i] = u1.Fit(nil, nil, MinText, MinTouch, v, u100);
    end;

    local function try(p102) -- Line: 509
        -- upvalues: u101 (copy), u99 (copy), u1 (ref), u98 (copy), Small (ref), MinText (copy), MinTouch (copy), u100 (copy)
        local v103 = {};
        local v104 = {};

        for i = 1, p102 do
            local v105 = u99[i];
            v103[i] = u101[i];
            v104[i] = v105;
            local _ = i;
        end;

        local v106 = u1.Column(v103);
        local v107 = u1.Place({
            Lanes = u98.Lanes,
            Columns = u98.Columns,
            Ballot = u98.Ballot,
            Slot = u98.Slot ~= nil,
            W = v106.W * Small,
            H = v106.H * Small,
            Keep = u98.Keep,
            Avoid = u98.Avoid,
            Busy = u98.Busy,
            Middle = u98.Middle
        });

        if v107.Placement == "Left" then
            local v108 = {};

            for i, v in v106.Items do
                local v109 = v103[i];
                v108[i] = {
                    X = v.X,
                    Y = v.Y,
                    W = v.W,
                    H = v.H,
                    Fit = {
                        Layout = v109.Layout,
                        Name = v109.Name,
                        Sub = v109.Sub,
                        W = v.W,
                        H = v.H,
                        NameH = v109.NameH,
                        SubH = v109.SubH
                    }
                };
            end;

            return {
                Placement = "Left",
                X = v107.X,
                Y = v107.Y,
                W = v106.W * Small,
                H = v106.H * Small,
                Arrangement = p102 > 1 and "Column" or "Single",
                Count = p102,
                Items = v108
            };
        end;

        if v107.Placement ~= "TopBar" then
            return nil, v107.Why;
        end;

        local v110 = u98.Slot.W / Small;
        local v111 = u98.Slot.H / Small;

        if p102 == 1 then
            local math_min_ret = math.min(v110, v103[1].W);
            local v112 = u1.Fit(math_min_ret, v111, MinText, MinTouch, v104[1], u100);

            return {
                Placement = "TopBar",
                Arrangement = "Single",
                Count = 1,
                Why = v107.Why,
                W = u98.Slot.W,
                H = u98.Slot.H,
                Items = {
                    {
                        Y = 0,
                        X = v110 - math_min_ret,
                        W = math_min_ret,
                        H = v111,
                        Fit = v112
                    }
                }
            };
        end;

        local v113 = u1.FitRow(v110, v111, MinText, v104, u100);

        if v113 then
            return {
                Placement = "TopBar",
                Arrangement = "Row",
                Why = v107.Why,
                W = u98.Slot.W,
                H = u98.Slot.H,
                Count = p102,
                Items = v113.Items
            };
        end;

        return nil, v107.Why .. ", too narrow in the top slot";
    end;

    if #u99 == 0 then
        return {
            Placement = "Hidden",
            Why = "NoButtons",
            Count = 0,
            Items = {}
        };
    end;

    local v114, v115 = try(#u99);

    if v114 then
        return v114;
    end;

    local v116;

    if #u99 > 1 and v115 ~= "Busy" then
        local v117;
        v117, v116 = try(1);

        if v117 then
            v117.Dropped = v115;

            return v117;
        end;
    else
        v116 = v115;
    end;

    return {
        Placement = "Hidden",
        Count = 0,
        Why = v116,
        Items = {}
    };
end;

function u1.FitScreen(p118, p119, p120, p121, p122) -- Line: 566
    -- upvalues: u1 (copy)
    if not p118 then
        return u1.Fit(nil, nil, p119, p120, p121, p122);
    end;

    local math_ceil_ret = math.ceil(p119 or 0);
    local math_max_ret = math.max(1, math_ceil_ret);
    local math_max_ret2 = math.max(17, math_max_ret);
    local math_max_ret3 = math.max(14, math_max_ret);
    local v123, v124, v125, v126 = u1.Box("Tight", math_max_ret2, math_max_ret3, p121, p122);

    return {
        Layout = "Tight",
        Name = math_max_ret2,
        Sub = math_max_ret3,
        W = v123,
        H = math.max(v124, p120 or 0),
        NameH = v125,
        SubH = v126
    };
end;

function u1.PlaceScreen(p127) -- Line: 584
    local H = p127.Screen.H;
    local W = p127.W;
    local H2 = p127.H;

    if p127.Screen.W < 12 + W + 12 then
        return {
            Placement = "Hidden",
            Why = "Narrow"
        };
    end;

    local u128 = H - 12;
    local math_floor_ret = math.floor((H - H2) / 2 + 0.5);

    local function pick(p129) -- Line: 593
        -- upvalues: W (copy), u128 (copy), H2 (copy), math_floor_ret (copy)
        local v130 = {};

        for _, v in p129 do
            for _, v2 in v do
                if v2.W > 0 and (v2.H > 0 and (v2.X < 12 + W + 12 and v2.X + v2.W + 12 > 12)) then
                    table.insert(v130, { v2.Y - 12, v2.Y + v2.H + 12 });
                end;
            end;
        end;

        table.sort(v130, function(p131, p132) -- Line: 603
            return p131[1] < p132[1];
        end);
        local u133 = nil;
        local u134 = (1 / 0);
        local u135 = 12;

        local function gap(p136) -- Line: 609
            -- upvalues: u135 (ref), u128 (ref), H2 (ref), math_floor_ret (ref), u134 (ref), u133 (ref)
            local math_ceil_ret = math.ceil(u135);
            local v137 = math.min(p136, u128) - H2;
            local math_floor_ret2 = math.floor(v137);

            if math_ceil_ret <= math_floor_ret2 then
                local math_clamp_ret = math.clamp(math_floor_ret, math_ceil_ret, math_floor_ret2);
                local math_abs_ret = math.abs(math_clamp_ret - math_floor_ret);

                if math_abs_ret < u134 then
                    u133 = math_clamp_ret;
                    u134 = math_abs_ret;
                end;
            end;
        end;

        for _, v in v130 do
            if u135 < v[1] then
                local v138 = v[1];
                local math_ceil_ret = math.ceil(u135);
                local v139 = math.min(v138, u128) - H2;
                local math_floor_ret2 = math.floor(v139);

                if math_ceil_ret <= math_floor_ret2 then
                    local math_clamp_ret = math.clamp(math_floor_ret, math_ceil_ret, math_floor_ret2);
                    local math_abs_ret = math.abs(math_clamp_ret - math_floor_ret);

                    if math_abs_ret < u134 then
                        u133 = math_clamp_ret;
                        u134 = math_abs_ret;
                    end;
                end;
            end;

            u135 = math.max(u135, v[2]);
        end;

        local math_ceil_ret = math.ceil(u135);
        local v140 = math.min(u128, u128) - H2;
        local math_floor_ret2 = math.floor(v140);

        if math_ceil_ret <= math_floor_ret2 then
            local math_clamp_ret = math.clamp(math_floor_ret, math_ceil_ret, math_floor_ret2);
            local math_abs_ret = math.abs(math_clamp_ret - math_floor_ret);

            if math_abs_ret < u134 then
                u133 = math_clamp_ret;
                u134 = math_abs_ret;
            end;
        end;

        return u133;
    end;

    local v141 = p127.Avoid or {};
    local v142 = p127.Soft or {};
    local v143 = pick({ v141, v142 });
    local v144 = v143 ~= nil;

    if v143 == nil and #v142 > 0 then
        v143 = pick({ v141 });
    end;

    return v143 == nil and {
        Placement = "Hidden",
        Why = "NoRoom"
    } or {
        Placement = "Screen",
        X = 12,
        Y = v143,
        SoftClear = v144
    };
end;

function u1.ArrangeScreen(p145, p146, p147) -- Line: 646
    -- upvalues: u1 (copy), Small (copy)
    if #p146 == 0 then
        return {
            Placement = "Hidden",
            Why = "NoButtons",
            Count = 0,
            Items = {}
        };
    end;

    local v148 = {};
    local v149 = nil;

    for i = #p146, 1, -1 do
        table.insert(v148, i);
        local _ = i;
    end;

    for _, v in v148 do
        local v150 = v;

        for _, v2 in { false, true } do
            local v151 = v2;
            local v152 = {};

            for i = 1, v150 do
                v152[i] = u1.FitScreen(v151, p145.MinText, p145.MinTouch, p146[i], p147);
                local _ = i;
            end;

            local v153 = u1.Column(v152);
            local v154 = u1.PlaceScreen({
                Screen = p145.Screen,
                W = v153.W * Small,
                H = v153.H * Small,
                Avoid = p145.Avoid,
                Soft = p145.Soft
            });

            if v154.Placement == "Screen" then
                local v155 = {};

                for i, v3 in v153.Items do
                    local v156 = v152[i];
                    v155[i] = {
                        X = v3.X,
                        Y = v3.Y,
                        W = v3.W,
                        H = v3.H,
                        Fit = {
                            Layout = v156.Layout,
                            Name = v156.Name,
                            Sub = v156.Sub,
                            W = v3.W,
                            H = v3.H,
                            NameH = v156.NameH,
                            SubH = v156.SubH
                        }
                    };
                end;

                local v157 = {
                    Placement = "Screen",
                    X = v154.X,
                    Y = v154.Y,
                    W = v153.W * Small,
                    H = v153.H * Small,
                    Arrangement = v150 > 1 and "Column" or "Single",
                    Count = v150,
                    Compact = v151,
                    SoftClear = v154.SoftClear
                };

                if v150 >= #p146 then
                    v149 = nil;
                end;

                v157.Dropped = v149;
                v157.Items = v155;

                return v157;
            end;

            v149 = v149 or v154.Why;
        end;
    end;

    return {
        Placement = "Hidden",
        Count = 0,
        Why = v149,
        Items = {}
    };
end;

function u1.DevState() -- Line: 680
    return {
        Visible = false,
        Placement = "Hidden",
        Why = "NotStarted",
        Encore = {
            Visible = false,
            Placement = "Hidden",
            Why = "NotStarted"
        },
        Duet = {
            Visible = false,
            Placement = "Hidden",
            Why = "NotStarted"
        }
    };
end;

function u1.Refresh() -- Line: 684
end;

local function rectParts(p158) -- Line: 687
    local v159 = typeof(p158);

    if v159 == "Rect" then
        return p158.Min.X, p158.Min.Y, p158.Width, p158.Height;
    end;

    if v159 == "Instance" and p158:IsA("GuiObject") then
        return p158.AbsolutePosition.X, p158.AbsolutePosition.Y, p158.AbsoluteSize.X, p158.AbsoluteSize.Y;
    end;

    if v159 == "table" then
        if p158.Min and p158.Max then
            return p158.Min.X, p158.Min.Y, p158.Max.X - p158.Min.X, p158.Max.Y - p158.Min.Y;
        end;

        local v160 = tonumber(p158.X);
        local v161 = tonumber(p158.Y);
        local v162 = tonumber(p158.W or p158.Width);
        local v163 = tonumber(p158.H or p158.Height);

        if v160 and (v161 and (v162 and v163)) then
            return v160, v161, v162, v163;
        end;
    end;

    return nil;
end;

function u1.Start(u164, u165) -- Line: 706
    -- upvalues: Players (copy), u3 (copy), Products (copy), u1 (copy), Small (copy), MarketplaceService (copy), u2 (copy), rectParts (copy)
    local Kit = u164.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u165.State;
    local LocalPlayer = Players.LocalPlayer;
    local Device = require(script.Parent.Parent.Core.Device);
    local u166 = nil;
    local Gameplay = script.Parent.Parent:FindFirstChild("Gameplay");

    if Gameplay then
        Gameplay = Gameplay:FindFirstChild("RhythmHUD");
    end;

    if Gameplay then
        local v167;
        v167, u166 = pcall(require, Gameplay);

        if not v167 or type(u166) ~= "table" then
            u166 = nil;
        end;
    end;

    local u168 = {
        shown = false,
        placement = "Hidden",
        why = "Start",
        token = 0,
        dirty = false,
        running = false,
        dead = true,
        mode = "Screen",
        requeue = false,
        moveTo = nil,
        moveTween = nil,
        settling = false,
        base = nil,
        items = {}
    };
    local GuiService = game:GetService("GuiService");
    local success, result = pcall(function() -- Line: 731
        return game:GetService("TextChatService");
    end);

    if not success then
        result = nil;
    end;

    local success2, result2 = pcall(function() -- Line: 735
        return game:GetService("StarterGui");
    end);

    if not success2 then
        result2 = nil;
    end;

    local v169 = {
        GuaranteedSolo = "Guaranteed Solo",
        FeaturedEncore = "Featured Encore",
        FeaturedDuet = "Duet"
    };

    for i, v in u3 do
        local v170 = Products.ByKey[v.Key];
        local items = u168.items;
        local v171 = {
            price = nil,
            fetched = false,
            on = false,
            Key = v.Key,
            Icon = v.Icon,
            Group = v.Group
        };
        local v172;

        if v170 then
            v172 = v170.Name;
        else
            v172 = v169[v.Key];
        end;

        v171.Name = v172;
        v171.product = v170;
        items[i] = v171;
    end;

    local u173 = u168.items[1];
    local u174 = u168.items[2];
    local u175 = u168.items[3];

    local function scale() -- Line: 749
        -- upvalues: Kit (copy)
        return math.max(Kit.Scale or 1, 0.01);
    end;

    local function rhythmGui() -- Line: 752
        -- upvalues: LocalPlayer (copy)
        local v176 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v176 then
            v176 = v176:FindFirstChild("JBS_Rhythm");
        end;

        if v176 and v176:IsA("ScreenGui") then
            return v176;
        end;

        return nil;
    end;

    local function encoreScreen() -- Line: 758
        -- upvalues: u164 (copy)
        local v177 = u164.Screens and u164.Screens.Encore;

        if type(v177) == "table" and type(v177.OpenSelf) == "function" then
            return v177;
        end;

        return nil;
    end;

    local function duetScreen() -- Line: 763
        -- upvalues: u164 (copy)
        local v178 = u164.Screens and u164.Screens.Duet;

        if type(v178) == "table" and (type(v178.Soon) == "function" and v178.Window ~= nil) then
            return v178;
        end;

        return nil;
    end;

    local function priceText(p179) -- Line: 769
        -- upvalues: Kit (copy)
        return "R$ " .. Kit.Format.Number(p179.price or (p179.product and p179.product.Price or 0));
    end;

    local function lineNow() -- Line: 772
        -- upvalues: LocalPlayer (copy)
        local v180 = LocalPlayer and LocalPlayer:GetAttribute("JBS_SoloLine");

        return v180;
    end;

    local function encoreCredit() -- Line: 777
        -- upvalues: State (copy)
        local Profile = State.Profile;

        if type(Profile) ~= "table" then
            return nil, 0;
        end;

        local v181;

        if type(Profile.Credits) == "table" then
            v181 = Profile.Credits.FeaturedEncore;
        else
            v181 = nil;
        end;

        local v182;

        if type(Profile.Entitlements) == "table" then
            v182 = tonumber(Profile.Entitlements.FeaturedEncore);
        else
            v182 = nil;
        end;

        if type(v181) ~= "table" then
            v181 = nil;
        end;

        return v181, v182 or 0;
    end;

    local function duetCredit() -- Line: 790
        -- upvalues: State (copy)
        local Profile = State.Profile;
        local v183 = type(Profile) == "table" and (type(Profile.Credits) == "table" and Profile.Credits.FeaturedDuet) or nil;

        if type(v183) == "table" then
            return v183;
        end;

        return nil;
    end;

    local function duetState() -- Line: 795
        -- upvalues: State (copy), u164 (copy), Products (ref)
        local Profile = State.Profile;
        local u184 = type(Profile) == "table" and (type(Profile.Credits) == "table" and Profile.Credits.FeaturedDuet) or nil;

        if type(u184) ~= "table" then
            u184 = nil;
        end;

        local u185 = u164.Screens and u164.Screens.Duet;

        if type(u185) ~= "table" or (type(u185.Soon) ~= "function" or u185.Window == nil) then
            u185 = nil;
        end;

        local Profile2 = State.Profile;
        local u186 = type(Profile2) == "table" and type(Profile2.Entitlements) == "table" and (tonumber(Profile2.Entitlements.FeaturedDuet) or 0) or 0;
        local success3, result3 = pcall(function() -- Line: 800
            -- upvalues: u185 (copy), u186 (copy), u184 (copy)
            if u185 and u185.FreeOf then
                return u185.FreeOf(u186, u184);
            end;

            return u186;
        end);
        local success4, result4 = pcall(function() -- Line: 803
            -- upvalues: u185 (copy), Products (ref)
            return u185 == nil and true or u185.Soon(Products.TestHere(game:GetService("RunService"):IsStudio())) == true;
        end);

        return u184, not success3 and 0 or tonumber(result3) or 0, not success4 or result4 == true;
    end;

    local function lineOf(p187) -- Line: 809
        -- upvalues: encoreCredit (copy), u1 (ref), Kit (copy), duetState (copy), LocalPlayer (copy)
        if p187.Key == "FeaturedEncore" then
            local v188, v189 = encoreCredit();

            return u1.EncoreText(v188, v189, "R$ " .. Kit.Format.Number(p187.price or (p187.product and p187.product.Price or 0)));
        end;

        if p187.Key == "FeaturedDuet" then
            local v190, v191, v192 = duetState();

            return u1.DuetText(v190, v191, v192, "R$ " .. Kit.Format.Number(p187.price or (p187.product and p187.product.Price or 0)));
        end;

        local LineText = u1.LineText;
        local v193 = LocalPlayer and LocalPlayer:GetAttribute("JBS_SoloLine");

        return LineText(v193, "R$ " .. Kit.Format.Number(p187.price or (p187.product and p187.product.Price or 0))), false;
    end;

    local function subText(p194) -- Line: 819
        -- upvalues: lineOf (copy)
        return p194.btn and p194.btn:GetAttribute("Pending") and "…" or lineOf(p194);
    end;

    local function texts(p195) -- Line: 825
        -- upvalues: lineOf (copy), Kit (copy)
        local v196 = lineOf(p195);

        return p195.Key == "FeaturedEncore" and {
            Name = p195.Name,
            Subs = {
                "R$ " .. Kit.Format.Number(p195.price or (p195.product and p195.product.Price or 0)),
                "Up next",
                "In line: 2nd",
                "Playing now",
                "Saved: 1",
                v196
            }
        } or (p195.Key == "FeaturedDuet" and {
            Name = p195.Name,
            Subs = {
                "R$ " .. Kit.Format.Number(p195.price or (p195.product and p195.product.Price or 0)),
                "Coming soon",
                "Waiting...",
                "Up next",
                "In line: 2nd",
                "Saved: 1",
                v196
            }
        } or {
            Name = p195.Name,
            Subs = {
                "R$ " .. Kit.Format.Number(p195.price or (p195.product and p195.product.Price or 0)),
                "You\'re next!",
                "In line: 2nd",
                v196
            }
        });
    end;

    local function measure(p197, p198, p199) -- Line: 834
        -- upvalues: Kit (copy), Small (ref)
        return Kit.measure(p197, p198, p199, nil, Small);
    end;

    local u200 = nil;

    local function fetchPrice(u201) -- Line: 840
        -- upvalues: u165 (copy), MarketplaceService (ref), u200 (ref)
        local product = u201.product;

        if u201.fetched or not (product and (product.Id ~= 0 and not u165.Mock)) then
            return;
        end;

        u201.fetched = true;
        task.spawn(function() -- Line: 846
            -- upvalues: MarketplaceService (ref), product (copy), u201 (copy), u200 (ref)
            local success3, result3 = pcall(function() -- Line: 847
                -- upvalues: MarketplaceService (ref), product (ref)
                return MarketplaceService:GetProductInfoAsync(product.Id, Enum.InfoType.Product);
            end);

            if success3 and (type(result3) == "table" and (type(result3.PriceInRobux) == "number" and result3.PriceInRobux ~= u201.price)) then
                u201.price = result3.PriceInRobux;
                u200();
            end;
        end);
    end;

    local function tip(p202) -- Line: 859
        -- upvalues: Kit (copy), Theme (copy)
        if Kit.Reduced() or not p202.iconSlot then
            return;
        end;

        p202.tip.Scale = 1.3;
        p202.iconSlot.Rotation = -14;
        Kit.tween(p202.tip, Theme.Motion.Medium, {
            Scale = 1
        }, Theme.Motion.EaseBack);
        Kit.tween(p202.iconSlot, Theme.Motion.Medium, {
            Rotation = 0
        }, Enum.EasingStyle.Elastic);
    end;

    local function openEncore() -- Line: 874
        -- upvalues: u164 (copy), u168 (copy)
        local v203 = u164.Screens and u164.Screens.Encore;

        if type(v203) ~= "table" or type(v203.OpenSelf) ~= "function" then
            v203 = nil;
        end;

        local v204 = u164.Windows and u164.Windows.Encore;

        if u168.placement == "Screen" and (v204 and v204.IsOpen) then
            u164.Open("Encore", {
                Kind = "Self"
            });

            if v204.IsOpen() then
                return true;
            end;
        end;

        local v205;

        if v203 == nil then
            v205 = false;
        else
            v205 = v203.OpenSelf() == true;
        end;

        return v205;
    end;

    local function openDuet() -- Line: 888
        -- upvalues: u164 (copy)
        local v206 = u164.Windows and u164.Windows.Duet;

        if not (v206 and v206.IsOpen) then
            return false;
        end;

        u164.Open("Duet");

        return v206.IsOpen() == true;
    end;

    local function press(u207, u208) -- Line: 896
        -- upvalues: u168 (copy), u166 (ref), Kit (copy), u1 (ref), encoreCredit (copy), State (copy), tip (copy), u164 (copy), lineOf (copy), openEncore (copy), openDuet (copy), u165 (copy)
        if not u208 or u208:GetAttribute("Pending") then
            return;
        end;

        if not (u207.on and (u168.holder and (u168.holder.Visible and u168.holder.Parent))) then
            return;
        end;

        if u166 and u166.PadBusy then
            local success3, result3 = pcall(u166.PadBusy);

            if success3 and result3 == true then
                return;
            end;
        end;

        pcall(Kit.sound, "Click");

        if u207.Key == "FeaturedEncore" or u207.Key == "FeaturedDuet" then
            local v209;

            if u207.Key == "FeaturedEncore" then
                v209 = u1.EncoreWait((encoreCredit()));
            else
                local DuetWait = u1.DuetWait;
                local Profile = State.Profile;
                local v210;

                if type(Profile) == "table" and type(Profile.Credits) == "table" then
                    v210 = Profile.Credits.FeaturedDuet or nil;
                else
                    v210 = nil;
                end;

                if type(v210) ~= "table" then
                    v210 = nil;
                end;

                v209 = DuetWait(v210);
            end;

            if v209 then
                tip(u207);
                u164.Toast(v209, "Info");

                return;
            end;
        end;

        u208:SetAttribute("Pending", true);
        tip(u207);

        if u207.sub then
            u207.sub.Text = u207.btn and u207.btn:GetAttribute("Pending") and "…" or lineOf(u207);
        end;

        local v211, v212;

        if u207.Key == "FeaturedEncore" or u207.Key == "FeaturedDuet" then
            local v213;

            if u207.Key == "FeaturedEncore" then
                v213 = openEncore;
            else
                v213 = openDuet;
            end;

            local v214;
            v211, v214 = pcall(v213);

            if v211 then
                v211 = v214 == true;
            end;

            v212 = nil;
        else
            v211, v212 = pcall(function() -- Line: 932
                -- upvalues: u165 (ref)
                return u165.Actions.Call("Buy", {
                    key = "GuaranteedSolo"
                });
            end);
        end;

        task.delay(0.8, function() -- Line: 936
            -- upvalues: u208 (copy), u207 (copy), lineOf (ref)
            u208:SetAttribute("Pending", nil);

            if u207.btn == u208 and u207.sub then
                local v215 = u207;
                u207.sub.Text = v215.btn and v215.btn:GetAttribute("Pending") and "…" or lineOf(v215);
            end;
        end);

        if v211 then
            if type(v212) == "table" and (not v212.ok and v212.err) then
                u164.Toast(v212.err, "Error");
            end;

            return;
        end;

        u164.Toast("Something went wrong. Please try again.", "Error");
    end;

    local function build() -- Line: 952
        -- upvalues: new (copy), u164 (copy), Small (ref), u168 (copy), Kit (copy), press (copy), Theme (copy), u2 (ref), u200 (ref)
        local u216 = new("Frame", {
            Name = "SoloBuy",
            BackgroundTransparency = 1,
            Visible = false,
            ZIndex = 6,
            Size = UDim2.fromOffset(150, 52),
            Parent = u164.Layers.HUDSide
        }, { new("UIScale", {
                Name = "Fit",
                Scale = Small
            }) });

        for _, v in u168.items do
            local v217 = new("CanvasGroup", {
                BackgroundTransparency = 1,
                GroupTransparency = 1,
                Visible = false,
                ZIndex = 6,
                Name = v.Group,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(1, 12, 1, 12),
                Parent = u216
            }, { new("UIScale", {
                    Name = "Pop",
                    Scale = 1
                }) });
            local v219 = Kit.button({
                Style = "Gold",
                TextSize = 17,
                Font = "BodyBold",
                Sound = false,
                Z = 7,
                Name = v.Key,
                Text = v.Name,
                Pos = UDim2.fromOffset(6, 6),
                Size = UDim2.new(1, -12, 1, -12),
                Parent = v217,

                OnClick = function(p218) -- Line: 962, Name: OnClick
                    -- upvalues: press (ref), v (copy)
                    press(v, p218);
                end
            });
            v219.Selectable = false;
            local Label = v219.Label;
            Label.TextWrapped = false;
            Label.TextTruncate = Enum.TextTruncate.AtEnd;
            Label.TextYAlignment = Enum.TextYAlignment.Center;
            local v220 = new("TextLabel", {
                Name = "Sub",
                BackgroundTransparency = 1,
                TextSize = 14,
                Text = "",
                TextWrapped = false,
                TextTransparency = 0.1,
                ZIndex = 8,
                FontFace = Theme.Font.BodyMedium,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextYAlignment = Enum.TextYAlignment.Center,
                Paint = {
                    TextColor3 = "OnGold"
                },
                Parent = v219
            });
            Kit.minText(v220, 14);
            local v221 = new("Frame", {
                Name = "IconSlot",
                BackgroundTransparency = 1,
                ZIndex = 8,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(u2.Row.Icon, u2.Row.Icon),
                Parent = v219
            });
            local v222 = new("UIScale", {
                Name = "Tip",
                Scale = 1,
                Parent = v221
            });
            Kit.icon(v.Icon, v221, u2.Row.Icon, 8, "OnGold").Size = UDim2.fromScale(1, 1);
            local Pop = v217.Pop;
            v.group = v217;
            v.pop = Pop;
            v.btn = v219;
            v.sub = v220;
            v.iconSlot = v221;
            v.tip = v222;
            v.on = false;
            v.box = nil;
        end;

        Kit.small(u216);
        local Fit = u216.Fit;
        u168.holder = u216;
        u168.fit = Fit;
        u168.dead = false;
        u168.shown = false;
        u168.fading = false;
        u168.moveTo = nil;
        u168.moveTween = nil;
        u216.Destroying:Once(function() -- Line: 986
            -- upvalues: u168 (ref), u216 (copy), u200 (ref)
            if u168.holder == u216 then
                u168.dead = true;
                u168.shown = false;
                u168.fading = false;
                u168.holder = nil;
                u168.requeue = false;
                u200();
            end;
        end);
    end;

    local function ensure() -- Line: 994
        -- upvalues: u168 (copy), build (copy)
        if not u168.holder or u168.dead then
            build();
        end;

        return u168.holder ~= nil;
    end;

    local function common() -- Line: 1003
        -- upvalues: u165 (copy), State (copy)
        local Gameplay2 = u165.Gameplay;
        local v223;

        if Gameplay2 then
            v223 = Gameplay2.Live;
        else
            v223 = Gameplay2;
        end;

        local v224;

        if v223 then
            v224 = v223.Run;
        else
            v224 = v223;
        end;

        if not (v224 and (not v224.Ended and v224.Kind == "Live")) then
            return false, "NoRun";
        end;

        if Gameplay2.Mode ~= nil and Gameplay2.Mode ~= "Performing" then
            return false, "NotPerforming";
        end;

        if Gameplay2.Local and Gameplay2.Local.Kind == "Practice" then
            return false, "Practice";
        end;

        local v225 = State.MyChair();

        if not (v225 and (v223.Chair == nil or v225 == v223.Chair)) then
            return false, "NotSeated";
        end;

        if State.EncoreOn() then
            return false, "Encore";
        end;

        return true, nil;
    end;

    local function sold(p226) -- Line: 1026
        -- upvalues: u164 (copy)
        local product = p226.product;

        if p226.Key ~= "FeaturedDuet" then
            if not product or (product.Retired or (product.Soon or product.Id == 0)) then
                return false, "NotSold";
            end;

            if p226.Key == "FeaturedEncore" then
                local v227 = u164.Screens and u164.Screens.Encore;

                if type(v227) ~= "table" or type(v227.OpenSelf) ~= "function" then
                    v227 = nil;
                end;

                if not v227 then
                    return false, "NoWindow";
                end;

                local success3, result3 = pcall(v227.Soon);

                if not success3 or result3 then
                    return false, "NotSold";
                end;
            end;

            return true, nil;
        end;

        if not product or product.Retired then
            return false, "NotSold";
        end;

        local v228 = u164.Screens and u164.Screens.Duet;

        if type(v228) ~= "table" or (type(v228.Soon) ~= "function" or v228.Window == nil) then
            v228 = nil;
        end;

        if v228 and (u164.Windows and u164.Windows.Duet) then
            return true, nil;
        end;

        return false, "NoWindow";
    end;

    local function wanted(p229) -- Line: 1052
        -- upvalues: common (copy), sold (copy), u164 (copy)
        if p229.Key == "FeaturedDuet" then
            return false, "Song";
        end;

        local v230, v231 = common();

        if not v230 then
            return false, v231;
        end;

        local v232, v233 = sold(p229);

        if not v232 then
            return false, v233;
        end;

        if #u164.Stack > 0 then
            return false, "Window";
        end;

        return true, nil;
    end;

    local function curtainGui() -- Line: 1070
        -- upvalues: LocalPlayer (copy)
        local v234 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v234 then
            v234 = v234:FindFirstChild("JBS_Fade");
        end;

        if v234 and v234:IsA("ScreenGui") then
            return v234;
        end;

        return nil;
    end;

    local function screenBlock() -- Line: 1076
        -- upvalues: u164 (copy), u165 (copy), LocalPlayer (copy), State (copy)
        if not u164.Root.Visible then
            return "Film";
        end;

        if u164.Gui and not u164.Gui.Enabled then
            return "Photo";
        end;

        if #u164.Stack > 0 then
            return "Window";
        end;

        local v235 = u164.Screens and u164.Screens.Toasts;

        if v235 and v235.ModalOpen then
            local success3, result3 = pcall(v235.ModalOpen);

            if success3 and result3 == true then
                return "Dialog";
            end;
        end;

        local Gameplay2 = u165.Gameplay;
        local v236;

        if Gameplay2 then
            v236 = Gameplay2.Mode;
        else
            v236 = Gameplay2;
        end;

        if LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom") ~= nil or (State.MyState() == "Practice" or (v236 == "Practice" or Gameplay2 and (Gameplay2.Local and Gameplay2.Local.Kind == "Practice"))) then
            return "Practice";
        end;

        if v236 == "Calibrating" then
            return "Calibrating";
        end;

        local v237 = State.Phase();
        local v238 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v238 then
            v238 = v238:FindFirstChild("JBS_Fade");
        end;

        if not (v238 and v238:IsA("ScreenGui")) then
            v238 = nil;
        end;

        return (v238 and v238.Enabled or (v237 == "EncoreIntro" or (v237 == "EncoreOutro" or State.EncoreOn() and State.AmFeatured()))) and "Encore" or ((v236 == "Performing" or u164.Playing) and "Playing" or ((v237 == "Applause" or v237 == "Results") and State.MyChair() ~= nil and "Results" or nil));
    end;

    local function lanesBox() -- Line: 1121
        -- upvalues: Kit (copy), u164 (copy), LocalPlayer (copy), u166 (ref), rectParts (ref)
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local AbsolutePosition = u164.Root.AbsolutePosition;
        local v239 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v239 then
            v239 = v239:FindFirstChild("JBS_Rhythm");
        end;

        if not (v239 and v239:IsA("ScreenGui")) then
            v239 = nil;
        end;

        local v240;

        if v239 then
            v240 = v239:FindFirstChild("Highway");
        else
            v240 = v239;
        end;

        local v241 = nil;
        local v242 = nil;
        local v243 = nil;
        local v244 = nil;

        if u166 and u166.LaneRect then
            local success3, result3 = pcall(u166.LaneRect);

            if success3 and result3 == nil then
                return nil, v240;
            end;

            if success3 then
                v241, v242, v243, v244 = rectParts(result3);
            end;
        end;

        if not v241 and (v239 and (v239.Enabled and (v240 and (v240:IsA("GuiObject") and v240.Visible)))) then
            v241 = v240.AbsolutePosition.X;
            v242 = v240.AbsolutePosition.Y;
            v243 = v240.AbsoluteSize.X;
            v244 = v240.AbsoluteSize.Y;

            if u166 and u166.DuckState then
                local success3, result3 = pcall(u166.DuckState);
                v242 = v242 - (success3 and type(result3) == "table" and (tonumber(result3.Drop) or 0) or 0);
            end;
        end;

        if v241 and (v243 >= 2 and v244 >= 2) then
            return {
                X = (v241 - AbsolutePosition.X) / math_max_ret,
                Y = (v242 - AbsolutePosition.Y) / math_max_ret,
                W = v243 / math_max_ret,
                H = v244 / math_max_ret
            }, v240;
        end;

        return nil, v240;
    end;

    local function keepTop(p245) -- Line: 1150
        -- upvalues: Kit (copy)
        if p245 then
            p245 = p245:FindFirstChild("TopStrip");
        end;

        return (not (p245 and (p245:IsA("GuiObject") and p245.AbsoluteSize.Y > 0)) and 44 or p245.AbsoluteSize.Y) / math.max(Kit.Scale or 1, 0.01);
    end;

    local function topSlot() -- Line: 1157
        -- upvalues: u166 (ref), u168 (copy), u200 (ref)
        if not (u166 and u166.TopSlot) then
            return nil;
        end;

        local success3, result3 = pcall(u166.TopSlot);

        if not (success3 and (typeof(result3) == "Instance" and result3:IsA("GuiObject"))) then
            return nil;
        end;

        if u168.watched ~= result3 then
            u168.watched = result3;
            result3:GetPropertyChangedSignal("AbsoluteSize"):Connect(u200);
        end;

        if result3.Visible and (result3.AbsoluteSize.X >= 8 and result3.AbsoluteSize.Y >= 8) then
            return result3;
        end;

        return nil;
    end;

    local function avoidRects() -- Line: 1172
        -- upvalues: Kit (copy), u164 (copy), LocalPlayer (copy)
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local AbsolutePosition = u164.Root.AbsolutePosition;
        local u246 = {};

        local function add(p247) -- Line: 1175
            -- upvalues: u246 (copy), AbsolutePosition (copy), math_max_ret (copy)
            if p247 and (p247:IsA("GuiObject") and (p247.Visible and (p247.AbsoluteSize.X > 1 and p247.AbsoluteSize.Y > 1))) then
                table.insert(u246, {
                    X = (p247.AbsolutePosition.X - AbsolutePosition.X) / math_max_ret,
                    Y = (p247.AbsolutePosition.Y - AbsolutePosition.Y) / math_max_ret,
                    W = p247.AbsoluteSize.X / math_max_ret,
                    H = p247.AbsoluteSize.Y / math_max_ret
                });
            end;
        end;

        local v248 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v248 then
            v248 = v248:FindFirstChild("JBS_Rhythm");
        end;

        if not (v248 and v248:IsA("ScreenGui")) then
            v248 = nil;
        end;

        local v249 = v248 and v248.Enabled and v248:FindFirstChild("SplitPads");

        if v249 and (v249:IsA("GuiObject") and v249.Visible) then
            for _, child in v249:GetChildren() do
                add(child);
            end;
        end;

        local v250 = Kit.touchZone(u164.Root);

        if v250 and (v250.Left > 0 and v250.Top > 0) then
            table.insert(u246, {
                X = 0,
                Y = Kit.Base.Y - v250.Top,
                W = v250.Left,
                H = v250.Top
            });
        end;

        add(u164.Layers.Overlay:FindFirstChild("ThrowBar"));

        return u246;
    end;

    local function busyRects() -- Line: 1196
        -- upvalues: Kit (copy), u164 (copy), LocalPlayer (copy), u168 (copy), u200 (ref), Device (copy)
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local AbsolutePosition = u164.Root.AbsolutePosition;
        local u251 = {};

        local function v253(p252) -- Line: 1199
            -- upvalues: u251 (copy), AbsolutePosition (copy), math_max_ret (copy)
            if p252 and (p252:IsA("GuiObject") and (p252.Visible and (p252.AbsoluteSize.X > 1 and p252.AbsoluteSize.Y > 1))) then
                table.insert(u251, {
                    X = (p252.AbsolutePosition.X - AbsolutePosition.X) / math_max_ret,
                    Y = (p252.AbsolutePosition.Y - AbsolutePosition.Y) / math_max_ret,
                    W = p252.AbsoluteSize.X / math_max_ret,
                    H = p252.AbsoluteSize.Y / math_max_ret
                });
            end;
        end;

        v253(u164.Layers.Overlay:FindFirstChild("SoloWords"));
        v253(u164.Layers.Overlay:FindFirstChild("HintCard"));
        local v254 = u164.Layers.Modal and u164.Layers.Modal:FindFirstChild("CoachMark", true);
        v253(v254);
        local Banners = u164.Root:FindFirstChild("Banners", true);

        for _, v in Banners and Banners:GetChildren() or {} do
            v253(v);
        end;

        local v255 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v255 then
            v255 = v255:FindFirstChild("JBS_Rhythm");
        end;

        if not (v255 and v255:IsA("ScreenGui")) then
            v255 = nil;
        end;

        if v255 then
            v255 = v255:FindFirstChild("ExprCard");
        end;

        if v255 and u168.card ~= v255 then
            u168.card = v255;
            v255:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 1215
                -- upvalues: u200 (ref)
                u200();
                task.delay(0.45, u200);
            end);
        end;

        v253(v255);

        if Device.PC and #u251 < #u251 then
            local v256 = u251[#u251];
            local v257 = v256.Y + v256.H * 0.05;
            local v258 = v256.W * 0.9;
            local v259 = v256.H * 0.9;
            v256.X = v256.X + v256.W * 0.05;
            v256.Y = v257;
            v256.W = v258;
            v256.H = v259;
        end;

        return u251;
    end;

    local u260 = {
        SoloBuy = true,
        Side = true,
        Reactions = true,
        Modal = true,
        Dim = true,
        CursorFree = true,
        StackShade = true
    };
    local u261 = {
        SoloResults = true,
        Banners = true
    };

    local function screenAvoid() -- Line: 1238
        -- upvalues: Kit (copy), u164 (copy), u260 (copy), u168 (copy), u261 (copy), LocalPlayer (copy), result (ref), result2 (ref)
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local AbsolutePosition = u164.Root.AbsolutePosition;
        local Base = Kit.Base;
        local u262 = {};
        local u263 = {};
        local u264 = nil;

        local function box(p265, p266, p267, p268) -- Line: 1243
            -- upvalues: u262 (copy), AbsolutePosition (copy), math_max_ret (copy), u264 (ref)
            table.insert(p268 or u262, {
                Name = p265,
                X = (p266.X - AbsolutePosition.X) / math_max_ret,
                Y = (p266.Y - AbsolutePosition.Y) / math_max_ret,
                W = p267.X / math_max_ret,
                H = p267.Y / math_max_ret,
                Passing = u264
            });
        end;

        local function _(p269, p270) -- Line: 1246
            -- upvalues: box (copy)
            if p270 and (p270:IsA("GuiObject") and (p270.Visible and (p270.AbsoluteSize.X > 1 and p270.AbsoluteSize.Y > 1))) then
                box(p269, p270.AbsolutePosition, p270.AbsoluteSize);
            end;
        end;

        local u271 = Kit.touchZone(u164.Root);

        local function ballot(p272) -- Line: 1254
            -- upvalues: math_max_ret (copy), Kit (ref), u271 (copy), AbsolutePosition (copy), Base (copy), u262 (copy)
            if not p272.Visible or p272.AbsoluteSize.Y <= 1 then
                return;
            end;

            local math_max_ret2 = math.max(p272.AbsoluteSize.X / math_max_ret, p272.Size.X.Offset);
            local math_max_ret3 = math.max(p272.AbsoluteSize.Y / math_max_ret, p272.Size.Y.Offset);
            local v273 = 14 + (Kit.DockSpace or 0);
            local v274 = not u271 and 0 or math.ceil(u271.Top);
            local math_max_ret4 = math.max(v273, v274);
            local math_min_ret = math.min((p272.AbsolutePosition.Y - AbsolutePosition.Y) / math_max_ret, Base.Y - math_max_ret4 - math_max_ret3);
            table.insert(u262, {
                Name = "Ballot",
                X = (Base.X - math_max_ret2) / 2,
                Y = math_min_ret,
                W = math_max_ret2,
                H = Base.Y - math_min_ret
            });
        end;

        local function layer(p275) -- Line: 1264
            -- upvalues: u260 (ref), u168 (ref), u261 (ref), box (copy), ballot (copy)
            if not (p275 and (p275:IsA("GuiObject") and p275.Visible)) then
                return;
            end;

            for _, child in p275:GetChildren() do
                if child:IsA("GuiObject") and (not u260[child.Name] and child ~= u168.holder) then
                    if u261[child.Name] then
                        if child.Visible then
                            local v276 = child;

                            for _, child2 in child:GetChildren() do
                                local Name = v276.Name;

                                if child2 and (child2:IsA("GuiObject") and (child2.Visible and (child2.AbsoluteSize.X > 1 and child2.AbsoluteSize.Y > 1))) then
                                    box(Name, child2.AbsolutePosition, child2.AbsoluteSize);
                                end;
                            end;
                        end;
                    elseif child.Name == "Vote" then
                        ballot(child);
                    else
                        local Name = child.Name;

                        if child and (child:IsA("GuiObject") and (child.Visible and (child.AbsoluteSize.X > 1 and child.AbsoluteSize.Y > 1))) then
                            box(Name, child.AbsolutePosition, child.AbsoluteSize);
                        end;
                    end;
                end;
            end;
        end;

        layer(u164.Layers.HUD);
        layer(u164.Layers.HUDSide);
        u264 = true;
        layer(u164.Layers.Overlay);
        layer(u164.Layers.Modal);
        u264 = nil;
        local v277 = Kit.TopbarLeft or 0;
        local v278 = Kit.TopbarBottom or 0;

        if v277 > 0 and v278 > 0 then
            table.insert(u262, {
                Name = "RobloxButtons",
                X = 0,
                Y = 0,
                W = v277,
                H = v278
            });
        end;

        if u271 and u271.Top > 0 then
            if u271.Left > 0 then
                table.insert(u262, {
                    Name = "Thumbstick",
                    X = 0,
                    Y = Base.Y - u271.Top,
                    W = u271.Left,
                    H = u271.Top
                });
            end;

            if u271.Right < u271.W then
                table.insert(u262, {
                    Name = "Jump",
                    X = u271.Right,
                    Y = Base.Y - u271.Top,
                    W = u271.W - u271.Right,
                    H = u271.Top
                });
            end;
        end;

        local v279 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v279 then
            v279 = v279:FindFirstChild("JBS_Rhythm");
        end;

        if not (v279 and v279:IsA("ScreenGui")) then
            v279 = nil;
        end;

        if v279 and v279.Enabled then
            local Highway = v279:FindFirstChild("Highway");

            if Highway and (Highway:IsA("GuiObject") and (Highway.Visible and (Highway.AbsoluteSize.X > 1 and Highway.AbsoluteSize.Y > 1))) then
                box("Lanes", Highway.AbsolutePosition, Highway.AbsoluteSize);
            end;

            local SplitPads = v279:FindFirstChild("SplitPads");

            if SplitPads and (SplitPads:IsA("GuiObject") and SplitPads.Visible) then
                for _, child in SplitPads:GetChildren() do
                    if child and (child:IsA("GuiObject") and (child.Visible and (child.AbsoluteSize.X > 1 and child.AbsoluteSize.Y > 1))) then
                        box("SplitPads", child.AbsolutePosition, child.AbsoluteSize);
                    end;
                end;
            end;
        end;

        if result then
            pcall(function() -- Line: 1318
                -- upvalues: result (ref), result2 (ref), box (copy), u263 (copy)
                if result.ChatVersion ~= Enum.ChatVersion.TextChatService then
                    return;
                end;

                if result2 and not result2:GetCoreGuiEnabled(Enum.CoreGuiType.Chat) then
                    return;
                end;

                for _, v in { "ChatWindowConfiguration", "ChatInputBarConfiguration" } do
                    local v280 = result:FindFirstChildOfClass(v);

                    if v280 and (v280.Enabled and (v280.AbsoluteSize.X > 1 and v280.AbsoluteSize.Y > 1)) then
                        box("Chat", v280.AbsolutePosition, v280.AbsoluteSize, u263);
                    end;
                end;
            end);
        end;

        return u262, u263;
    end;

    local function letGo() -- Line: 1336
        -- upvalues: GuiService (copy), u168 (copy)
        pcall(function() -- Line: 1337
            -- upvalues: GuiService (ref), u168 (ref)
            local SelectedObject = GuiService.SelectedObject;

            if SelectedObject and (u168.holder and SelectedObject:IsDescendantOf(u168.holder)) then
                GuiService.SelectedObject = nil;
            end;
        end);
    end;

    local function layoutInside(p281, p282) -- Line: 1347
        -- upvalues: Kit (copy), u2 (ref)
        local W = p282.W;
        local H = p282.H;
        local Label = p281.btn.Label;
        local sub = p281.sub;
        local iconSlot = p281.iconSlot;
        Kit.minText(Label, p282.Name);
        Kit.minText(sub, p282.Sub);
        local NameH = p282.NameH;
        local SubH = p282.SubH;

        if p282.Layout == "Stack" then
            local math_floor_ret = math.floor((H - (22 + NameH + SubH)) / 2);
            iconSlot.Size = UDim2.fromOffset(20, 20);
            iconSlot.Position = UDim2.fromOffset(math.floor(W / 2), math_floor_ret + 10);

            for i, v in { Label, sub } do
                v.TextXAlignment = Enum.TextXAlignment.Center;
                v.Position = UDim2.fromOffset(2, math_floor_ret + 20 + 2 + (i ~= 2 and 0 or NameH));
                local UDim2_fromOffset = UDim2.fromOffset;
                local math_max_ret = math.max(1, W - 4);
                local v283;

                if i == 2 then
                    v283 = SubH;
                else
                    v283 = NameH;
                end;

                v.Size = UDim2_fromOffset(math_max_ret, v283);
            end;

            return;
        end;

        local v284 = u2[p282.Layout] or u2.Row;
        local Icon = v284.Icon;
        local math_max_ret = math.max(12, H - 8);
        local math_min_ret = math.min(Icon, math_max_ret);
        local v285 = v284.PadX + v284.Icon + v284.Gap;
        local math_floor_ret = math.floor((H - (NameH + SubH)) / 2);
        iconSlot.Size = UDim2.fromOffset(math_min_ret, math_min_ret);
        iconSlot.Position = UDim2.fromOffset(v284.PadX + v284.Icon / 2, (math.floor(H / 2)));

        for i, v in { Label, sub } do
            v.TextXAlignment = Enum.TextXAlignment.Left;
            v.Position = UDim2.fromOffset(v285, math_floor_ret + (i ~= 2 and 0 or NameH));
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_max_ret2 = math.max(1, W - v285 - 2);
            local v286;

            if i == 2 then
                v286 = SubH;
            else
                v286 = NameH;
            end;

            v.Size = UDim2_fromOffset(math_max_ret2, v286);
        end;
    end;

    local function moveTo(p287, p288) -- Line: 1383
        -- upvalues: u168 (copy), Kit (copy), Theme (copy)
        local holder = u168.holder;

        if u168.moveTo == p287 and (u168.moveTween ~= nil or holder.Position == p287) then
            return;
        end;

        if u168.moveTween then
            u168.moveTween:Cancel();
            u168.moveTween = nil;
        end;

        u168.moveTo = p287;

        if p288 and (holder.Position ~= p287 and not Kit.Reduced()) then
            local u289 = Kit.tween(holder, Theme.Motion.Medium, {
                Position = p287
            });
            u168.moveTween = u289;

            if u289 then
                u289.Completed:Once(function() -- Line: 1397
                    -- upvalues: u168 (ref), u289 (copy)
                    if u168.moveTween == u289 then
                        u168.moveTween = nil;
                    end;
                end);
            end;
        else
            holder.Position = p287;
        end;
    end;

    local function stopMove() -- Line: 1407
        -- upvalues: u168 (copy)
        if u168.moveTween then
            u168.moveTween:Cancel();
            u168.moveTween = nil;
        end;

        u168.moveTo = nil;
    end;

    local function hideNow(p290) -- Line: 1415
        -- upvalues: u168 (copy), u164 (copy), Small (ref)
        p290.Visible = false;

        if u168.moveTween then
            u168.moveTween:Cancel();
            u168.moveTween = nil;
        end;

        u168.moveTo = nil;

        if p290.Parent ~= u164.Layers.HUDSide then
            p290.Parent = u164.Layers.HUDSide;
            u168.fit.Scale = Small;
        end;
    end;

    local function fadeIn(p291) -- Line: 1423
        -- upvalues: Kit (copy), Theme (copy)
        if Kit.Reduced() then
            local pop = p291.pop;
            p291.group.GroupTransparency = 0;
            pop.Scale = 1;

            return;
        end;

        local pop = p291.pop;
        p291.group.GroupTransparency = 1;
        pop.Scale = 0.92;
        Kit.tween(p291.group, Theme.Motion.Medium, {
            GroupTransparency = 0
        });
        Kit.tween(p291.pop, Theme.Motion.Medium, {
            Scale = 1
        }, Theme.Motion.EaseBack);
    end;

    local function showItems(p292) -- Line: 1434
        -- upvalues: u168 (copy), fadeIn (copy)
        for _, v in u168.items do
            local v293 = p292[v] == true;

            if v293 ~= v.on then
                v.on = v293;
                v.group.Visible = v293;

                if v293 and u168.shown then
                    fadeIn(v);
                end;
            end;
        end;
    end;

    local function setShown(p294) -- Line: 1448
        -- upvalues: u168 (copy), fadeIn (copy), GuiService (copy), u164 (copy), Small (ref), Kit (copy), Theme (copy), u200 (ref)
        local holder = u168.holder;

        if p294 then
            if u168.shown then
                return;
            end;

            local v295 = u168;
            v295.token = v295.token + 1;
            u168.shown = true;
            u168.fading = false;
            u168.requeue = false;
            holder.Visible = true;

            for _, v in u168.items do
                if v.on then
                    fadeIn(v);
                end;
            end;

            return;
        end;

        pcall(function() -- Line: 1337
            -- upvalues: GuiService (ref), u168 (ref)
            local SelectedObject = GuiService.SelectedObject;

            if SelectedObject and (u168.holder and SelectedObject:IsDescendantOf(u168.holder)) then
                GuiService.SelectedObject = nil;
            end;
        end);

        for _, v in u168.items do
            if v.btn and v.btn.Selectable then
                v.btn.Selectable = false;
            end;
        end;

        if not u168.shown then
            if not u168.fading then
                holder.Visible = false;

                if u168.moveTween then
                    u168.moveTween:Cancel();
                    u168.moveTween = nil;
                end;

                u168.moveTo = nil;

                if holder.Parent ~= u164.Layers.HUDSide then
                    holder.Parent = u164.Layers.HUDSide;
                    u168.fit.Scale = Small;
                end;
            end;

            return;
        end;

        local v296 = u168;
        v296.token = v296.token + 1;
        local token = u168.token;
        u168.shown = false;

        if not Kit.Reduced() then
            u168.fading = true;

            for _, v in u168.items do
                if v.on then
                    Kit.tween(v.group, Theme.Motion.Short, {
                        GroupTransparency = 1
                    });
                    Kit.tween(v.pop, Theme.Motion.Short, {
                        Scale = 0.95
                    });
                end;
            end;

            task.delay(Theme.Motion.Short, function() -- Line: 1494
                -- upvalues: token (copy), u168 (ref), holder (copy), u164 (ref), Small (ref), u200 (ref)
                if token ~= u168.token or (u168.holder ~= holder or u168.dead) then
                    return;
                end;

                u168.fading = false;
                local v297 = holder;
                v297.Visible = false;

                if u168.moveTween then
                    u168.moveTween:Cancel();
                    u168.moveTween = nil;
                end;

                u168.moveTo = nil;

                if v297.Parent ~= u164.Layers.HUDSide then
                    v297.Parent = u164.Layers.HUDSide;
                    u168.fit.Scale = Small;
                end;

                if u168.requeue then
                    u168.requeue = false;
                    u200();
                end;
            end);

            return;
        end;

        for _, v in u168.items do
            v.group.GroupTransparency = 1;
        end;

        holder.Visible = false;

        if u168.moveTween then
            u168.moveTween:Cancel();
            u168.moveTween = nil;
        end;

        u168.moveTo = nil;

        if holder.Parent ~= u164.Layers.HUDSide then
            holder.Parent = u164.Layers.HUDSide;
            u168.fit.Scale = Small;
        end;
    end;

    local function refresh() -- Line: 1508
        -- upvalues: u168 (copy), build (copy), common (copy), screenBlock (copy), sold (copy), u164 (copy), u165 (copy), u1 (ref), State (copy), u173 (copy), setShown (copy), Kit (copy), texts (copy), lanesBox (copy), topSlot (copy), measure (copy), Small (ref), busyRects (copy), Device (copy), screenAvoid (copy), avoidRects (copy), u200 (ref), moveTo (copy), layoutInside (copy), lineOf (copy), MarketplaceService (ref), GuiService (copy), showItems (copy), fadeIn (copy)
        if not u168.holder or u168.dead then
            build();
        end;

        if u168.holder == nil then
            return;
        end;

        local v298 = common();
        local v299;

        if v298 then
            v299 = nil;
        else
            v299 = screenBlock();
        end;

        u168.mode = v298 and "Lanes" or "Screen";
        local v300 = {};

        for _, v in u168.items do
            local v301, v302;

            if v298 then
                if v.Key == "FeaturedDuet" then
                    v301 = false;
                    v302 = "Song";
                else
                    local v303;
                    v303, v302 = common();

                    if v303 then
                        local v304;
                        v304, v302 = sold(v);

                        if v304 then
                            if #u164.Stack > 0 then
                                v301 = false;
                                v302 = "Window";
                            else
                                v301 = true;
                                v302 = nil;
                            end;
                        else
                            v301 = false;
                        end;
                    else
                        v301 = false;
                    end;
                end;
            elseif v299 then
                v302 = v299;
                v301 = false;
            else
                v301, v302 = sold(v);

                if v301 and v.Key == "FeaturedDuet" then
                    local Gameplay2 = u165.Gameplay;
                    v301, v302 = u1.DuetBetween(State.Phase(), State.EncoreOn(), Gameplay2 ~= nil and Gameplay2.Mode == "Performing" and true or u164.Playing == true);
                end;
            end;

            v.why = v302;

            if v301 then
                table.insert(v300, v);
            end;
        end;

        if #v300 == 0 then
            local why = u173.why;
            u168.placement = "Hidden";
            u168.why = why;
            u168.plan = nil;
            setShown(false);

            return;
        end;

        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local v305 = {};

        for i, v in v300 do
            v305[i] = texts(v);
        end;

        local v306 = nil;
        local v307 = nil;
        local v308;

        if v298 then
            local v309;
            v306, v309 = lanesBox();
            v307 = topSlot();

            if v307 then
                local v310, v311 = u1.SlotAsk(v305, Kit.smallFloor(), measure);
                local v312 = math.ceil(v310 * Small * math_max_ret) + 2;
                local v313;

                if v311 then
                    v313 = math.ceil(v311 * Small * math_max_ret) + 2;
                else
                    v313 = nil;
                end;

                if v313 and (not v306 or v313 > v306.W * math_max_ret - 12) then
                    v313 = nil;
                end;

                if v307.Parent and v307:GetAttribute("WantWidth") ~= v312 then
                    v307:SetAttribute("WantWidth", v312);
                end;

                if v307.Parent and v307:GetAttribute("MinWidth") ~= v313 then
                    v307:SetAttribute("MinWidth", v313);
                end;
            end;

            local v314 = Kit.laneColumns();
            local v315;

            if v314 == nil then
                v315 = false;
            else
                v315 = v314.Split == true;
            end;

            local v316 = nil;
            local v317;

            if v315 or v314 ~= nil and v314.Low then
                v317 = busyRects();
            else
                v317 = nil;
            end;

            if Device.PC and v306 then
                local v318, v319 = screenAvoid();
                v316 = {
                    Screen = {
                        W = Kit.Base.X,
                        H = Kit.Base.Y
                    },
                    Avoid = {},
                    Soft = v319
                };
                v317 = busyRects();

                for _, v in v318 do
                    local v320;

                    if v.Passing then
                        v320 = v317;
                    else
                        v320 = v316.Avoid;
                    end;

                    table.insert(v320, v);
                end;
            end;

            local Arrange = u1.Arrange;
            local v321 = {
                Lanes = v306
            };
            local v322;

            if v315 then
                v322 = v314.Left;
            else
                v322 = nil;
            end;

            v321.Columns = v322;
            v321.Busy = v317;
            v321.Middle = v316;
            v321.Ballot = Kit.BottomPanelUp == true;
            v321.Slot = v307 and {
                W = v307.AbsoluteSize.X / math_max_ret,
                H = v307.AbsoluteSize.Y / math_max_ret
            } or nil;

            if v309 then
                v309 = v309:FindFirstChild("TopStrip");
            end;

            v321.Keep = (not (v309 and (v309:IsA("GuiObject") and v309.AbsoluteSize.Y > 0)) and 44 or v309.AbsoluteSize.Y) / math.max(Kit.Scale or 1, 0.01);
            local v323;

            if v306 then
                v323 = avoidRects();
            else
                v323 = nil;
            end;

            v321.Avoid = v323;
            v321.MinText = Kit.smallFloor();
            v321.MinTouch = Kit.MinTouch;
            v308 = Arrange(v321, v305, measure);
        else
            local v324, v325 = screenAvoid();
            v308 = u1.ArrangeScreen({
                Screen = {
                    W = Kit.Base.X,
                    H = Kit.Base.Y
                },
                Avoid = v324,
                Soft = v325,
                MinText = Kit.smallFloor(),
                MinTouch = Kit.MinTouch
            }, v305, measure);

            if v308.Placement == "Hidden" and (v308.Why == "NoRoom" and Kit.BottomPanelUp == true) then
                v308.Why = "Ballot";
            end;
        end;

        if not u168.holder or u168.dead then
            build();
        end;

        if u168.holder == nil then
            return;
        end;

        if v308.Placement == "TopBar" and not v307.Parent then
            u200();

            return;
        end;

        local holder = u168.holder;
        local v326 = v308.Placement == "Screen" and true or u168.placement == "Screen";
        local v327;

        if v308.Placement == "TopBar" then
            v327 = v307;
        else
            v327 = u164.Layers.HUDSide;
        end;

        if v308.Placement ~= "Hidden" and (u168.shown and (v326 and holder.Parent ~= v327)) then
            setShown(false);

            if u168.fading then
                u168.requeue = true;

                return;
            end;
        end;

        local Why = v308.Why;
        u168.placement = v308.Placement;
        u168.why = Why;
        u168.lanes = v306;
        u168.plan = v308;

        if v307 and (v307.Parent and v308.Placement ~= "Hidden") then
            v307:SetAttribute("AtWall", v308.Placement == "Left" and true or nil);
        end;

        if v308.Placement == "Hidden" then
            setShown(false);

            return;
        end;

        if v308.Placement == "Left" or v308.Placement == "Screen" then
            if holder.Parent ~= u164.Layers.HUDSide then
                holder.Parent = u164.Layers.HUDSide;
            end;

            u168.fit.Scale = Small;
            local UDim2_fromOffset_ret = UDim2.fromOffset(v308.X, v308.Y);
            local shown = u168.shown;

            if shown then
                if v326 then
                    v326 = u168.base == Kit.Base;
                end;
            else
                v326 = shown;
            end;

            moveTo(UDim2_fromOffset_ret, v326);
        else
            if u168.moveTween then
                u168.moveTween:Cancel();
                u168.moveTween = nil;
            end;

            u168.moveTo = nil;

            if holder.Parent ~= v307 then
                holder.Parent = v307;
            end;

            u168.fit.Scale = math_max_ret * Small;
            holder.Position = UDim2.new();
        end;

        holder.Size = UDim2.fromOffset(v308.W / Small, v308.H / Small);
        u168.base = Kit.Base;
        local v328 = v308.Placement == "Screen";
        local v329 = {};

        for i, v in v308.Items do
            local u330 = v300[i];
            v329[u330] = true;
            u330.box = v;
            u330.group.Position = UDim2.fromOffset(v.X + v.W / 2, v.Y + v.H / 2);
            u330.group.Size = UDim2.fromOffset(v.W + 12, v.H + 12);
            layoutInside(u330, v.Fit);
            u330.btn.Label.Text = u330.Name;
            Kit.setEnabled(u330.btn, true);
            u330.sub.TextTransparency = 0.1;
            u330.sub.Text = u330.btn and u330.btn:GetAttribute("Pending") and "…" or lineOf(u330);
            local product = u330.product;

            if not (u330.fetched or (not product or product.Id == 0)) then
                if not u165.Mock then
                    u330.fetched = true;
                    task.spawn(function() -- Line: 846
                        -- upvalues: MarketplaceService (ref), product (copy), u330 (copy), u200 (ref)
                        local success3, result3 = pcall(function() -- Line: 847
                            -- upvalues: MarketplaceService (ref), product (ref)
                            return MarketplaceService:GetProductInfoAsync(product.Id, Enum.InfoType.Product);
                        end);

                        if success3 and (type(result3) == "table" and (type(result3.PriceInRobux) == "number" and result3.PriceInRobux ~= u330.price)) then
                            u330.price = result3.PriceInRobux;
                            u200();
                        end;
                    end);
                end;
            end;
        end;

        for _, v in u168.items do
            local v331;

            if v328 then
                v331 = v329[v] == true;
            else
                v331 = v328;
            end;

            if v.btn.Selectable ~= v331 then
                v.btn.Selectable = v331;
            end;

            if not v329[v] then
                v.box = nil;

                if v.why == nil then
                    v.why = "Dropped: " .. tostring(v308.Dropped);
                end;
            end;
        end;

        if not v328 then
            pcall(function() -- Line: 1337
                -- upvalues: GuiService (ref), u168 (ref)
                local SelectedObject = GuiService.SelectedObject;

                if SelectedObject and (u168.holder and SelectedObject:IsDescendantOf(u168.holder)) then
                    GuiService.SelectedObject = nil;
                end;
            end);
        end;

        showItems(v329);
        local holder2 = u168.holder;

        if u168.shown then
            return;
        end;

        local v332 = u168;
        v332.token = v332.token + 1;
        u168.shown = true;
        u168.fading = false;
        u168.requeue = false;
        holder2.Visible = true;

        for _, v in u168.items do
            if v.on then
                fadeIn(v);
            end;
        end;
    end;

    u200 = function() -- Line: 1680, Name: queue
        -- upvalues: u168 (copy), refresh (copy)
        u168.dirty = true;

        if u168.running then
            return;
        end;

        u168.running = true;
        task.defer(function() -- Line: 1686
            -- upvalues: u168 (ref), refresh (ref)
            while u168.dirty do
                u168.dirty = false;
                local success3, result3 = pcall(refresh);

                if not success3 then
                    warn("[JBS] SoloBuy:", result3);
                end;
            end;

            u168.running = false;
        end);
    end;

    local function overlaps(p333) -- Line: 1701
        -- upvalues: u168 (copy), u164 (copy), LocalPlayer (copy), Device (copy), Kit (copy), screenAvoid (copy)
        local btn = p333.btn;
        local u334 = {};

        if not (btn and (u168.shown and (p333.on and btn.AbsoluteSize.X > 0))) then
            return u334;
        end;

        local AbsolutePosition = btn.AbsolutePosition;
        local u335 = btn.AbsolutePosition + btn.AbsoluteSize;

        local function hit(p336, p337) -- Line: 1708
            -- upvalues: AbsolutePosition (copy), u335 (copy), u334 (copy)
            if p337 and (p337:IsA("GuiObject") and (p337.Visible and (p337.AbsoluteSize.X > 1 and p337.AbsoluteSize.Y > 1))) then
                local AbsolutePosition2 = p337.AbsolutePosition;
                local v338 = p337.AbsolutePosition + p337.AbsoluteSize;

                if AbsolutePosition.X < v338.X and (u335.X > AbsolutePosition2.X and (AbsolutePosition.Y < v338.Y and u335.Y > AbsolutePosition2.Y)) then
                    table.insert(u334, p336);
                end;
            end;
        end;

        local function each(p339, p340) -- Line: 1716
            -- upvalues: hit (copy)
            if p340 and (p340:IsA("GuiObject") and p340.Visible) then
                for _, child in p340:GetChildren() do
                    hit(p339, child);
                end;
            end;
        end;

        local Overlay = u164.Layers.Overlay;
        local Toast = u164.Layers.Toast;
        hit("ThrowBar", Overlay:FindFirstChild("ThrowBar"));
        hit("SoloWords", Overlay:FindFirstChild("SoloWords"));
        each("SoloResults", Overlay:FindFirstChild("SoloResults"));
        each("Banners", u164.Root:FindFirstChild("Banners", true));
        hit("HintCard", Overlay:FindFirstChild("HintCard"));
        hit("CoachMark", u164.Root:FindFirstChild("CoachMark", true));
        each("Toasts", Toast:FindFirstChild("Toasts"));
        each("StatusHost", Toast:FindFirstChild("StatusHost"));
        hit("LeaveStage", u164.Layers.HUD:FindFirstChild("LeaveStage", true));
        local v341 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v341 then
            v341 = v341:FindFirstChild("JBS_Rhythm");
        end;

        if not (v341 and v341:IsA("ScreenGui")) then
            v341 = nil;
        end;

        local v342 = v341 and v341.Enabled and v341:FindFirstChild("Highway");

        if v342 then
            if u168.placement == "Left" or u168.placement == "Screen" then
                hit("Highway", v342);
            else
                hit("SoloWarning", v342:FindFirstChild("SoloWarning"));
                hit("SoloTag", v342:FindFirstChild("SoloTag"));
            end;

            local SplitPads = v341:FindFirstChild("SplitPads");

            if SplitPads and (SplitPads:IsA("GuiObject") and SplitPads.Visible) then
                each("SplitPads", SplitPads);
            end;
        end;

        for _, v in u168.items do
            if v ~= p333 and (v.on and v.btn) then
                hit(v.Key, v.btn);
            end;
        end;

        if u168.placement == "Screen" or Device.PC and u168.placement == "Left" then
            local math_max_ret = math.max(Kit.Scale or 1, 0.01);
            local AbsolutePosition2 = u164.Root.AbsolutePosition;
            local v343 = (AbsolutePosition.X - AbsolutePosition2.X) / math_max_ret;
            local v344 = (AbsolutePosition.Y - AbsolutePosition2.Y) / math_max_ret;
            local v345 = (u335.X - AbsolutePosition2.X) / math_max_ret;
            local v346 = (u335.Y - AbsolutePosition2.Y) / math_max_ret;

            for _, v in screenAvoid() do
                if v343 < v.X + v.W and (v.X < v345 and (v344 < v.Y + v.H and (v.Y < v346 and not table.find(u334, v.Name)))) then
                    table.insert(u334, v.Name);
                end;
            end;
        end;

        return u334;
    end;

    local function stateOf(p347) -- Line: 1767
        -- upvalues: u168 (copy), Kit (copy), u164 (copy), overlaps (copy)
        local btn = p347.btn;
        local shown = u168.shown;

        if shown then
            if u168.holder == nil then
                shown = false;
            else
                shown = u168.holder.Visible;

                if shown then
                    if p347.on == true then
                        shown = p347.box ~= nil;
                    else
                        shown = false;
                    end;
                end;
            end;
        end;

        local v348, v349;

        if shown and (btn and btn.AbsoluteSize.X > 0) then
            local math_max_ret = math.max(Kit.Scale or 1, 0.01);
            local AbsolutePosition = u164.Root.AbsolutePosition;
            v348 = {
                X = btn.AbsolutePosition.X,
                Y = btn.AbsolutePosition.Y,
                W = btn.AbsoluteSize.X,
                H = btn.AbsoluteSize.Y
            };
            v349 = {
                X = (v348.X - AbsolutePosition.X) / math_max_ret,
                Y = (v348.Y - AbsolutePosition.Y) / math_max_ret,
                W = v348.W / math_max_ret,
                H = v348.H / math_max_ret
            };
        else
            v349 = nil;
            v348 = nil;
        end;

        local v350 = p347.box and p347.box.Fit;
        local v351 = {
            Visible = shown,
            Placement = not shown and "Hidden" or u168.placement
        };
        local v352;

        if shown then
            v352 = u168.why;
        else
            v352 = p347.why or u168.why;
        end;

        v351.Why = v352;
        local v353;

        if btn then
            v353 = btn.Label.Text .. " · " .. p347.sub.Text;
        else
            v353 = nil;
        end;

        v351.Text = v353;
        local v354;

        if btn then
            v354 = btn.Label.Text;
        else
            v354 = nil;
        end;

        v351.Name = v354;
        local v355;

        if p347.sub then
            v355 = p347.sub.Text;
        else
            v355 = nil;
        end;

        v351.Sub = v355;
        v351.Price = "R$ " .. Kit.Format.Number(p347.price or (p347.product and (p347.product.Price or 0) or 0));
        local v356;

        if v350 then
            v356 = v350.Layout;
        else
            v356 = v350;
        end;

        v351.Layout = v356;
        local v357;

        if v350 then
            v357 = {};
            local v358;

            if btn then
                v358 = btn.Label.TextSize;
            else
                v358 = btn;
            end;

            v357.Name = v358;
            v357.Sub = p347.sub and p347.sub.TextSize;
            v357.Cut = v350.Cut == true;
        else
            v357 = v350;
        end;

        v351.Sizes = v357;
        v351.Rect = v348;
        v351.RectBase = v349;
        v351.Overlaps = overlaps(p347);
        local v359;

        if btn == nil then
            v359 = false;
        else
            v359 = btn:GetAttribute("Pending") == true;
        end;

        v351.Pending = v359;
        local v360;

        if btn == nil then
            v360 = false;
        else
            v360 = btn:GetAttribute("Disabled") ~= true;
        end;

        v351.Enabled = v360;
        local v361;

        if btn == nil then
            v361 = false;
        else
            v361 = btn.Selectable == true;
        end;

        v351.Selectable = v361;

        return v351;
    end;

    function u1.DevState() -- Line: 1790
        -- upvalues: stateOf (copy), u173 (copy), u168 (copy), Device (copy), LocalPlayer (copy), u166 (ref), screenAvoid (copy), u174 (copy), encoreCredit (copy), u1 (ref), u164 (copy), u175 (copy), duetState (copy), u165 (copy), State (copy)
        local v362 = stateOf(u173);
        local PC = Device.PC;
        v362.Mode = u168.mode;
        v362.PC = PC;
        local v363 = LocalPlayer and LocalPlayer:GetAttribute("JBS_SoloLine");
        local lanes = u168.lanes;
        v362.Line = v363;
        v362.Lanes = lanes;
        local v364 = {};
        local v365;

        if u166 == nil then
            v365 = false;
        else
            v365 = u166.LaneRect ~= nil;
        end;

        v364.LaneRect = v365;
        local v366;

        if u166 == nil then
            v366 = false;
        else
            v366 = u166.TopSlot ~= nil;
        end;

        v364.TopSlot = v366;
        local v367;

        if u166 == nil then
            v367 = false;
        else
            v367 = u166.LayoutChanged ~= nil;
        end;

        v364.LayoutChanged = v367;
        v362.Hooks = v364;
        local v368;

        if u168.plan and u168.plan.Placement ~= "Hidden" then
            v368 = u168.plan.Arrangement;
        else
            v368 = nil;
        end;

        v362.Arrangement = v368;
        v362.Dropped = u168.plan and u168.plan.Dropped;
        local v369;

        if u168.plan == nil then
            v369 = false;
        else
            v369 = u168.plan.Compact == true;
        end;

        v362.Compact = v369;
        local v370;

        if u168.plan and u168.plan.Placement == "Screen" then
            v370 = u168.plan.SoftClear;
        else
            v370 = nil;
        end;

        v362.ChatClear = v370;

        if u168.mode == "Screen" then
            local success3, result3 = pcall(screenAvoid);
            local v371 = {};

            for _, v in (not success3 or type(result3) ~= "table") and {} or result3 do
                if v.X < 260 and not table.find(v371, v.Name) then
                    table.insert(v371, v.Name);
                end;
            end;

            v362.Obstacles = v371;
        end;

        local v372 = stateOf(u174);
        local v373, v374 = encoreCredit();
        local _, v375 = u1.EncoreText(v373, v374, "");
        local v376;

        if v373 then
            v376 = v373.State;
        else
            v376 = v373;
        end;

        if v373 then
            v373 = v373.Place;
        end;

        local v377 = u164.Screens and u164.Screens.Encore;

        if type(v377) ~= "table" or type(v377.OpenSelf) ~= "function" then
            v377 = nil;
        end;

        v372.Status = v376;
        v372.Place = v373;
        v372.Saved = v374;
        v372.Busy = v375;
        v372.Window = v377 ~= nil;
        v362.Encore = v372;
        local v378 = stateOf(u175);
        local v379, v380, v381 = duetState();
        local Gameplay2 = u165.Gameplay;
        local v382, v383 = u1.DuetBetween(State.Phase(), State.EncoreOn(), Gameplay2 ~= nil and Gameplay2.Mode == "Performing" and true or u164.Playing == true);
        local _, v384 = u1.DuetText(v379, v380, v381, "");
        local v385;

        if v379 then
            v385 = v379.State;
        else
            v385 = v379;
        end;

        if v379 then
            v379 = v379.Place;
        end;

        local v386 = u164.Screens and u164.Screens.Duet;

        if type(v386) ~= "table" or (type(v386.Soon) ~= "function" or v386.Window == nil) then
            v386 = nil;
        end;

        v378.Status = v385;
        v378.Place = v379;
        v378.Free = v380;
        v378.Soon = v381;
        v378.Busy = v384;
        v378.Between = v382;
        v378.NotBetween = v383;
        v378.Window = v386 ~= nil;
        v362.Duet = v378;

        return v362;
    end;

    u1.Refresh = u200;
    u1.OnGameplay = u200;
    local Gameplay2 = u165.Gameplay;
    local v387 = {};
    local v388;

    if Gameplay2 then
        v388 = Gameplay2.ModeChanged;
    else
        v388 = Gameplay2;
    end;

    local v389;

    if Gameplay2 then
        v389 = Gameplay2.LiveStarted;
    else
        v389 = Gameplay2;
    end;

    if Gameplay2 then
        Gameplay2 = Gameplay2.LiveEnded;
    end;

    v387[1], v387[2], v387[3], v387[4], v387[5], v387[6], v387[7], v387[8], v387[9], v387[10], v387[11], v387[12] = v388, v389, Gameplay2, State.Changed, State.SessionChanged, State.ProfileChanged, State.PhaseChanged, Kit.Resized, Kit.LanesChanged, Kit.TouchZoneChanged, Kit.BottomPanelChanged, Kit.DockChanged;

    for _, v in v387 do
        if v then
            v:Connect(u200);
        end;
    end;

    if u166 and u166.LayoutChanged then
        pcall(function() -- Line: 1836
            -- upvalues: u166 (ref), u200 (ref)
            u166.LayoutChanged:Connect(u200);
        end);
    end;

    if LocalPlayer then
        LocalPlayer:GetAttributeChangedSignal("JBS_SoloLine"):Connect(u200);
        LocalPlayer:GetAttributeChangedSignal("JBS_PracticeRoom"):Connect(u200);
    end;

    table.insert(u164.StackListeners, u200);
    task.defer(function() -- Line: 1846
        -- upvalues: u164 (copy), u200 (ref)
        local ThrowBar = u164.Layers.Overlay:FindFirstChild("ThrowBar");

        if ThrowBar then
            ThrowBar:GetPropertyChangedSignal("Visible"):Connect(u200);
        end;
    end);
    u164.Root:GetPropertyChangedSignal("Visible"):Connect(u200);

    if u164.Gui then
        u164.Gui:GetPropertyChangedSignal("Enabled"):Connect(u200);
    end;

    local u390 = nil;

    local function watchCurtain() -- Line: 1858
        -- upvalues: LocalPlayer (copy), u390 (ref), u200 (ref)
        local v391 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v391 then
            v391 = v391:FindFirstChild("JBS_Fade");
        end;

        if not (v391 and v391:IsA("ScreenGui")) then
            v391 = nil;
        end;

        if v391 and v391 ~= u390 then
            u390 = v391;
            v391:GetPropertyChangedSignal("Enabled"):Connect(u200);
        end;
    end;

    local v392;

    if LocalPlayer then
        v392 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    else
        v392 = LocalPlayer;
    end;

    if v392 then
        v392 = v392:FindFirstChild("JBS_Fade");
    end;

    if not (v392 and v392:IsA("ScreenGui")) then
        v392 = nil;
    end;

    if v392 and v392 ~= u390 then
        u390 = v392;
        v392:GetPropertyChangedSignal("Enabled"):Connect(u200);
    end;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if LocalPlayer then
        LocalPlayer.ChildAdded:Connect(function(p393) -- Line: 1868
            -- upvalues: watchCurtain (copy)
            if p393.Name == "JBS_Fade" then
                task.defer(watchCurtain);
            end;
        end);
    end;

    local function settle() -- Line: 1877
        -- upvalues: u200 (ref), u168 (copy)
        u200();

        if not u168.settling then
            u168.settling = true;
            task.delay(0.45, function() -- Line: 1881
                -- upvalues: u168 (ref), u200 (ref)
                u168.settling = false;
                u200();
            end);
        end;
    end;

    local u394 = {};
    local u395 = {
        SoloBuy = true,
        Side = true,
        Reactions = true,
        ThrowNote = true
    };

    local function unwatch(p396) -- Line: 1889
        -- upvalues: u394 (copy)
        local v397 = u394[p396];

        if v397 then
            u394[p396] = nil;

            for _, v in v397 do
                v:Disconnect();
            end;
        end;
    end;

    local function watch(p398) -- Line: 1898
        -- upvalues: u394 (copy), u395 (copy), settle (copy), u261 (copy)
        if u394[p398] or (not p398:IsA("GuiObject") or u395[p398.Name]) then
            return;
        end;

        local v399 = { p398:GetPropertyChangedSignal("Visible"):Connect(settle), p398:GetPropertyChangedSignal("AbsoluteSize"):Connect(settle) };

        if u261[p398.Name] then
            table.insert(v399, p398.ChildAdded:Connect(settle));
            table.insert(v399, p398.ChildRemoved:Connect(settle));
        end;

        u394[p398] = v399;
    end;

    for _, v in {
        u164.Layers.HUD,
        u164.Layers.HUDSide,
        u164.Layers.Overlay,
        u164.Layers.Modal
    } do
        if v then
            local v400 = v;

            for _, child in v:GetChildren() do
                watch(child);
            end;

            v400.ChildAdded:Connect(function(p401) -- Line: 1917
                -- upvalues: watch (copy), u395 (copy), u200 (ref), u168 (copy)
                watch(p401);

                if not u395[p401.Name] then
                    u200();

                    if not u168.settling then
                        u168.settling = true;
                        task.delay(0.45, function() -- Line: 1881
                            -- upvalues: u168 (ref), u200 (ref)
                            u168.settling = false;
                            u200();
                        end);
                    end;
                end;
            end);
            v400.ChildRemoved:Connect(function(p402) -- Line: 1923
                -- upvalues: u394 (copy), u395 (copy), u200 (ref), u168 (copy)
                local v403 = u394[p402];

                if v403 then
                    u394[p402] = nil;

                    for _, v2 in v403 do
                        v2:Disconnect();
                    end;
                end;

                if not u395[p402.Name] then
                    u200();

                    if not u168.settling then
                        u168.settling = true;
                        task.delay(0.45, function() -- Line: 1881
                            -- upvalues: u168 (ref), u200 (ref)
                            u168.settling = false;
                            u200();
                        end);
                    end;
                end;
            end);
        end;
    end;

    task.spawn(function() -- Line: 1934
        -- upvalues: u168 (copy), Device (copy), u200 (ref)
        while true do
            task.wait(1);
            local v404;

            if u168.mode == "Screen" then
                v404 = u168.shown or ((u168.why == "NoRoom" or u168.why == "Ballot") and true or u168.why == "Narrow");
            else
                v404 = false;
            end;

            if v404 or Device.PC and (u168.mode == "Lanes" and (u168.placement == "Left" or u168.why == "Busy")) then
                u200();
            end;
        end;
    end);

    if not u168.holder or u168.dead then
        build();
    end;

    local _ = u168.holder == nil;
    u200();

    return u1;
end;

return u1;