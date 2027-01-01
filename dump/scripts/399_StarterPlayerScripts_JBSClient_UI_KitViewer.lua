-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Progression = require(Shared.Progression);
local Products = require(Shared.Products);
local Chairs = require(Shared.Chairs);
local StockView = require(Shared:WaitForChild("StockView"));
local AvatarPreview = require(script.Parent:WaitForChild("AvatarPreview"));
local ShopArt = require(script.Parent:WaitForChild("ShopArt"));
local TitlePlate = require(script.Parent.Parent:WaitForChild("Gameplay"):WaitForChild("TitlePlate"));
local KitOwned = require(script.Parent:WaitForChild("KitOwned"));
local ShatterColors = require(script.Parent:WaitForChild("ShatterColors"));
local u1 = {};
local u2 = { "Outfit", "Stand", "Finish", "Title" };
local u3 = {
    Full = "Full set",
    Outfit = "Suit",
    Stand = "Stand and Chair",
    Finish = "Instrument Finish",
    Title = "Name Title"
};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_new_ret2 = Color3.new(0, 0, 0);
local Color3_fromRGB_ret = Color3.fromRGB(255, 244, 214);
local Color3_fromRGB_ret2 = Color3.fromRGB(233, 196, 106);
local u4 = {
    part = "Full",
    index = 1,
    nRows = 0,
    gen = 0,
    rows = {},
    parts = { "Full" },
    notHeld = {},
    tries = {}
};
local u5 = nil;
local u6 = nil;
local u7 = {};
local u8 = nil;
local u9 = nil;
local u10 = nil;

local function keeps() -- Line: 113
    -- upvalues: UserInputService (copy)
    return not UserInputService.TouchEnabled;
end;

function u1.KitOf(p11, p12, p13) -- Line: 118
    -- upvalues: Progression (copy), u2 (copy), ShatterColors (copy)
    local v14 = {
        Product = p11,
        Key = p11.Key,
        Tone = p12 or "Passes",
        Name = string.gsub(p11.Name, " Bundle$", ""),
        Looks = {},
        List = {},
        Limited = p13 == true,
        New = p11.New == true,
        ViewKey = p11.Key
    };

    for _, v in p11.Bundle.Looks do
        local v15 = Progression.CosmeticById[v];

        if v15 then
            v14.Looks[v15.Kind] = v15;
        end;
    end;

    for _, v in u2 do
        if v14.Looks[v] then
            table.insert(v14.List, v14.Looks[v]);
        end;
    end;

    if v14.Looks.Outfit and v14.Looks.Outfit.Color then
        v14.Color = v14.Looks.Outfit.Color;
        v14.Colors = {};

        for _, v in Progression.ShatterColors do
            local v16;

            if v == v14.Color then
                v16 = v14;
            else
                v16 = table.clone(v14);
            end;

            local v17;

            if v16 == v14 then
                v17 = v;
            else
                local v18 = ShatterColors.Tone(v);
                local v19 = v14.Key .. "|" .. v;
                v16.Color = v;
                v16.Tone = v18;
                v16.ViewKey = v19;
                v16.Looks = {};
                v16.List = {};
                v17 = v;

                for i, v2 in v14.List do
                    local v20 = Progression.InColor(v2, v17);
                    local Looks = v16.Looks;
                    local Kind = v20.Kind;
                    v16.List[i] = v20;
                    Looks[Kind] = v20;
                end;
            end;

            v14.Colors[v17] = v16;
        end;
    end;

    return v14;
end;

function u1.Attach(p21, p22) -- Line: 149
    -- upvalues: u5 (ref), u6 (ref), RunService (copy), u1 (copy), u4 (copy), u8 (ref)
    u5 = p21;
    u6 = p22;

    if RunService:IsStudio() and (type(p21.Screens) == "table" and p21.Screens.KitViewer == nil) then
        p21.Screens.KitViewer = u1;
    end;

    if not u4.warmStarted then
        u4.warmStarted = true;
        u8();
    end;
end;

function u1.IsOpen() -- Line: 161
    -- upvalues: u4 (copy)
    local v23;

    if u4.win == nil or u4.open ~= true then
        v23 = false;
    else
        v23 = u4.win.IsOpen();
    end;

    return v23;
end;

function u1.OnChange(p24) -- Line: 167
    -- upvalues: u7 (copy)
    table.insert(u7, p24);
end;

local function tell(p25) -- Line: 170
    -- upvalues: u4 (copy), u7 (copy)
    if u4.told == p25 then
        return;
    end;

    u4.told = p25;

    for _, v in u7 do
        local success, result = pcall(v, p25);

        if not success then
            warn("[JBS UI] kit window: " .. tostring(result));
        end;
    end;
end;

local function profileNow() -- Line: 185
    -- upvalues: u4 (copy)
    return u4.api and u4.api.profile() or {};
end;

local function hasPass(p26) -- Line: 188
    -- upvalues: u6 (ref)
    local v27 = u6 and u6.State;
    local v28;

    if type(v27) == "table" and type(v27.HasPass) == "function" then
        v28 = v27.HasPass(p26) == true;
    else
        v28 = false;
    end;

    return v28;
end;

local function owned(p29) -- Line: 192
    -- upvalues: KitOwned (copy), u4 (copy), hasPass (copy)
    return KitOwned.All(u4.api and u4.api.profile() or {}, p29.Product.Bundle.Looks, hasPass);
end;

local function short(p30) -- Line: 196
    -- upvalues: u4 (copy)
    local Cash = p30.Product.Cash;
    local v31 = u4.api and u4.api.profile() or {};
    local v32 = Cash - (tonumber(v31.JazzCash) or 0);

    return math.max(0, v32);
end;

local function worn(p33) -- Line: 200
    -- upvalues: u4 (copy)
    local v34 = (u4.api and u4.api.profile() or {}).Equipped or {};

    for _, v in p33.List do
        if v34[v.Kind] ~= v.Id then
            return false;
        end;
    end;

    return true;
end;

local function act(p35) -- Line: 209
    -- upvalues: KitOwned (copy), u4 (copy), hasPass (copy), worn (copy), Products (copy), StockView (copy), RunService (copy)
    if KitOwned.All(u4.api and u4.api.profile() or {}, p35.Product.Bundle.Looks, hasPass) then
        return u4.Kit.Colors and (worn(u4.Shown) and "Worn" or "Equip") or "Owned";
    end;

    if p35.Product.Kind ~= "JazzCash" then
        return p35.Product.Supply and StockView.Read(p35.Product) ~= "Open" and (StockView.Read(p35.Product) == "Out" and "Out" or "Count") or ((p35.Product.Id == 0 or not RunService:IsStudio() and Products.FreeTest(p35.Key, false)) and (Products.TestHere(RunService:IsStudio()) and "Test" or "None") or "Buy");
    end;

    if not Products.CashKitSold(p35.Key) then
        return "Gone";
    end;

    local Cash = p35.Product.Cash;
    local v36 = u4.api and u4.api.profile() or {};
    local v37 = Cash - (tonumber(v36.JazzCash) or 0);

    return math.max(0, v37) > 0 and "Short" or "Cash";
end;

local function isLight(p38) -- Line: 227
    return p38.R * 0.299 + p38.G * 0.587 + p38.B * 0.114 > 0.6;
end;

local function wear(p39) -- Line: 232
    -- upvalues: u4 (copy), u6 (ref)
    local v40 = (u4.api and u4.api.profile() or {}).Equipped or {};

    for _, v in p39.List do
        if v40[v.Kind] ~= v.Id then
            local v41 = u6.Actions.Call("Equip", {
                id = v.Id
            });

            if not (v41 and v41.ok) then
                return v41;
            end;
        end;
    end;

    return {
        ok = true
    };
end;

local function wearBought() -- Line: 246
    -- upvalues: u4 (copy), KitOwned (copy), hasPass (copy), worn (copy), wear (copy)
    local want = u4.want;

    if not want then
        return;
    end;

    if os.clock() - want.At > 300 then
        u4.want = nil;

        return;
    end;

    local Kit = want.Kit;

    if KitOwned.All(u4.api and u4.api.profile() or {}, Kit.Product.Bundle.Looks, hasPass) and worn(want.Kit) then
        u4.want = nil;

        if want.Shown ~= want.Kit then
            task.spawn(wear, want.Shown);
        end;
    end;
end;

function u1.Refresh() -- Line: 260
    -- upvalues: u4 (copy), u5 (ref), act (copy), StockView (copy), KitOwned (copy), hasPass (copy), Progression (copy), u1 (copy)
    local Kit = u4.Kit;

    if not (u4.win and (Kit and u5)) then
        return;
    end;

    local Kit2 = u5.Kit;

    if not u4.buy:GetAttribute("Pending") then
        local v42 = act(Kit);
        local v43 = not Kit.Product.Cash and "" or "♪ " .. Kit2.Format.Number(Kit.Product.Cash);
        local _, v44 = StockView.Read(Kit.Product);
        local v45 = not (Kit.Product.Supply and (v42 == "Buy" or v42 == "Test")) and "" or "\n" .. StockView.Words(Kit.Product, v44);
        local setButtonText = Kit2.setButtonText;
        local buy = u4.buy;
        local v46;

        if v42 == "Owned" then
            v46 = "✓ Owned";
        elseif v42 == "Worn" then
            v46 = "✓ Equipped";
        elseif v42 == "Equip" then
            v46 = "Equip";
        elseif v42 == "Buy" then
            v46 = "Buy · " .. u4.api.price(Kit.Product) .. v45;
        elseif v42 == "Test" then
            v46 = (u4.canGift and "Test (free)" or "Test grant (free)") .. v45;
        elseif v42 == "Out" or v42 == "Count" then
            v46 = StockView.Words(Kit.Product, v44);
        elseif v42 == "Cash" then
            v46 = "Buy · " .. v43;
        elseif v42 == "Short" then
            local Number = Kit2.Format.Number;
            local Cash = Kit.Product.Cash;
            local v47 = u4.api and u4.api.profile() or {};
            local v48 = Cash - (tonumber(v47.JazzCash) or 0);
            v46 = v43 .. "\nYou need " .. Number((math.max(0, v48))) .. " more";
        else
            v46 = v42 == "Gone" and "No longer sold" or "Coming soon";
        end;

        setButtonText(buy, v46);
        Kit2.minText(u4.buy.Label, (v42 == "Short" or v45 ~= "") and 17 or 22);
        Kit2.setStyle(u4.buy, (v42 == "Owned" or v42 == "Worn") and "Owned" or ((v42 == "Buy" or (v42 == "Cash" or v42 == "Equip")) and "Gold" or "Ghost"));
        Kit2.setEnabled(u4.buy, (v42 == "Buy" or (v42 == "Test" or (v42 == "Cash" or v42 == "Short"))) and true or v42 == "Equip");
    end;

    local v49 = KitOwned.All(u4.api and u4.api.profile() or {}, Kit.Product.Bundle.Looks, hasPass);
    u4.sticker.Frame.Visible = Kit.Limited and not v49;
    u4.newSticker.Frame.Visible = Kit.New and (not Kit.Limited and not v49);

    if u4.open then
        local Set = u4.sticker.Set;
        local v50 = u4.sticker.Frame.Visible and not Kit2.Reduced();
        Set(v50);
        local Set2 = u4.newSticker.Set;
        local v51 = u4.newSticker.Frame.Visible and not Kit2.Reduced();
        Set2(v51);
    end;

    local v52;

    if v49 and (Kit.Product.Supply and StockView.Read(Kit.Product) ~= "Unknown") then
        v52 = StockView.Words(Kit.Product, select(2, StockView.Read(Kit.Product)));
    else
        v52 = nil;
    end;

    local note = u4.note;
    local v53;

    if v52 then
        v53 = "Yours to keep. " .. v52 .. ".";
    elseif v49 then
        v53 = "Yours to keep. Put it on in the Wardrobe.";
    elseif Kit.Product.Supply and StockView.Read(Kit.Product) == "Out" then
        v53 = "All " .. Kit2.Format.Number(Kit.Product.Supply) .. " have been sold.";
    else
        v53 = not Kit.Colors and "Yours to keep once bought. It goes on at once." or "Yours to keep, all " .. #Progression.ShatterColors .. " colors. It goes on at once.";
    end;

    note.Text = v53;
    local v54 = u4.api and u4.api.profile() or {};
    local v55 = false;

    for _, v in u4.rows do
        local v56;

        if v.Look == nil then
            v56 = false;
        else
            v56 = not v49 and KitOwned.Look(v54, v.Look, hasPass);
        end;

        v55 = v55 or v56 ~= v.Have.Visible;
        v.Have.Visible = v56;
    end;

    if v55 and u1.IsOpen() then
        u4.win.Relayout();
    end;
end;

local function sweepAngle(p57) -- Line: 303
    local v58 = os.clock() / 8 * 2 * 3.141592653589793;
    local math_sin_ret = math.sin(v58);

    if p57 == "Stand" then
        return math_sin_ret * 0.9599310885968813 + 0.3490658503988659;
    end;

    return math_sin_ret * 1.5707963267948966;
end;

local function restAngle(p59) -- Line: 307
    return p59 == "Stand" and 0.3490658503988659 or 0.4188790204786391;
end;

local function sweep() -- Line: 310
    -- upvalues: u5 (ref), u4 (copy), UserInputService (copy), RunService (copy)
    local v60 = u5 and u5.Kit;
    local v61;

    if u4.open == true and (u4.part == "Outfit" or u4.part == "Stand") and v60 ~= nil then
        v61 = not v60.Reduced();
    else
        v61 = false;
    end;

    if not v61 or u4.turner then
        if not v61 and u4.turner then
            u4.turner:Disconnect();
            u4.turner = nil;
        end;

        return;
    end;

    local u62 = UserInputService.TouchEnabled and 3 or 2;
    local u63 = 0;
    u4.turner = RunService.Heartbeat:Connect(function() -- Line: 317
        -- upvalues: u63 (ref), u62 (copy), u4 (ref)
        u63 = u63 + 1;

        if u63 % u62 ~= 0 then
            return;
        end;

        local v64;

        if u4.part == "Outfit" then
            v64 = u4.suit;
        elseif u4.part == "Stand" then
            v64 = u4.set;
        else
            v64 = nil;
        end;

        if v64 and v64.Built then
            local Turn = v64.Turn;
            local part = u4.part;
            local v65 = os.clock() / 8 * 2 * 3.141592653589793;
            local math_sin_ret = math.sin(v65);
            local v66;

            if part == "Stand" then
                v66 = math_sin_ret * 0.9599310885968813 + 0.3490658503988659;
            else
                v66 = math_sin_ret * 1.5707963267948966;
            end;

            Turn(v66);
        end;
    end);
end;

local function drawEmblem(p67, p68) -- Line: 334
    -- upvalues: u4 (copy), u5 (ref), ShopArt (copy)
    if u4.emblemKey == p67.ViewKey .. ":" .. p68 then
        return;
    end;

    u4.emblemKey = p67.ViewKey .. ":" .. p68;
    u4.emblem:ClearAllChildren();
    u5.Kit.new("UIAspectRatioConstraint", {
        AspectRatio = 1,
        Parent = u4.emblem
    });
    ShopArt.lookIcon(p68, p67.Tone, u4.emblem);
end;

local function favourite() -- Line: 346
    -- upvalues: AvatarPreview (copy), u6 (ref), u4 (copy), Chairs (copy)
    local v69, v70 = AvatarPreview.Favourite(u6.State.Profile, u6.State);
    local v71 = v69 .. "|" .. tostring(v70);

    if u4.notHeld[v71] and Chairs.ById.ALTO_LEAD then
        return "ALTO_LEAD", Chairs.ById.ALTO_LEAD.Default, v71;
    end;

    return v69, v70, v71;
end;

local function fullSpec(p72, p73, p74) -- Line: 356
    -- upvalues: u5 (ref)
    local v75 = not p72 and {} or p72.Looks;

    return {
        Mode = "Seated",
        Name = "",
        VIP = false,
        ShowStand = true,
        Play = not u5.Kit.Reduced(),
        Chair = p73,
        Instrument = p74,
        Title = not v75.Title and "" or v75.Title.Name,
        Outfit = v75.Outfit,
        Finish = v75.Finish,
        Stand = v75.Stand
    };
end;

local function seatFull(p76) -- Line: 369
    -- upvalues: u5 (ref), u4 (copy), AvatarPreview (copy), u6 (ref), Chairs (copy), fullSpec (copy)
    local Kit = u5.Kit;

    if not u4.preview then
        u4.preview = AvatarPreview.new(Kit, u4.hold.Full, {
            Z = 9
        });
    end;

    local preview = u4.preview;
    local v77, v78 = AvatarPreview.Favourite(u6.State.Profile, u6.State);
    local v79 = v77 .. "|" .. tostring(v78);

    if u4.notHeld[v79] and Chairs.ById.ALTO_LEAD then
        v78 = Chairs.ById.ALTO_LEAD.Default;
        v77 = "ALTO_LEAD";
    end;

    if u4.madeGen == u4.gen and preview.DevState().Model then
        local Outfit = preview.DevState().Outfit;
        preview.SetActive(true);
        preview.Show((fullSpec(p76, v77, v78)));
        local v80 = preview.DevState();

        if v80.Model and (v80.Framed and v80.Outfit ~= Outfit) then
            preview.Reframe();
        end;
    else
        preview.SetActive(false);
        preview.Show((fullSpec(p76, v77, v78)));
        preview.SetActive(true);
        u4.madeGen = u4.gen;
    end;

    preview.Hold(false);
    local v81 = preview.DevState();

    if v81.Model and not (v81.Prop or (v77 == "ALTO_LEAD" or not Chairs.ById.ALTO_LEAD)) then
        u4.notHeld[v79] = true;
        v78 = Chairs.ById.ALTO_LEAD.Default;
        preview.Show((fullSpec(p76, "ALTO_LEAD", v78)));
        v81 = preview.DevState();
    end;

    u4.inst = v78;

    return v81;
end;

local function fullOn(p82) -- Line: 405
    -- upvalues: seatFull (copy)
    return seatFull(p82).Model == true;
end;

local function suitOn(p83) -- Line: 409
    -- upvalues: u5 (ref), u4 (copy), AvatarPreview (copy)
    local Kit = u5.Kit;

    if not u4.suit then
        u4.suit = AvatarPreview.Still(Kit, u4.hold.Outfit, {
            Z = 9,
            Top = 0.04
        });
    end;

    local v84 = p83.ViewKey .. "|" .. AvatarPreview.MyCut();

    if u4.made.Outfit ~= v84 or not u4.suit.Built then
        u4.made.Outfit = nil;

        if not u4.suit.Show(p83.Looks.Outfit) then
            return false;
        end;

        u4.made.Outfit = v84;
    end;

    local Turn = u4.suit.Turn;
    local v85;

    if Kit.Reduced() then
        v85 = 0.4188790204786391;
    else
        local v86 = os.clock() / 8 * 2 * 3.141592653589793;
        v85 = math.sin(v86) * 1.5707963267948966;
    end;

    Turn(v85);

    return true;
end;

local function setOn(p87) -- Line: 427
    -- upvalues: u5 (ref), u4 (copy), AvatarPreview (copy)
    local Kit = u5.Kit;

    if not u4.set then
        u4.set = AvatarPreview.Still(Kit, u4.hold.Stand, {
            Z = 9,
            Top = 0.04
        });
    end;

    if u4.made.Stand ~= p87.ViewKey or not u4.set.Built then
        u4.made.Stand = nil;

        if not u4.set.ShowSet(p87.Looks.Stand) then
            return false;
        end;

        u4.made.Stand = p87.ViewKey;
    end;

    local Turn = u4.set.Turn;
    local v88;

    if Kit.Reduced() then
        v88 = 0.3490658503988659;
    else
        local v89 = os.clock() / 8 * 2 * 3.141592653589793;
        v88 = math.sin(v89) * 0.9599310885968813 + 0.3490658503988659;
    end;

    Turn(v88);

    return true;
end;

local function hornOn(p90) -- Line: 443
    -- upvalues: u5 (ref), u4 (copy), AvatarPreview (copy), u6 (ref)
    local Kit = u5.Kit;
    local v91 = u4.inst or select(2, AvatarPreview.Favourite(u4.api.profile(), u6.State));

    if u4.horn then
        if u4.hornWant ~= v91 then
            u4.horn:SetInstrument(v91);
            u4.hornWant = v91;
        end;
    else
        u4.horn = Kit.instrumentPreview(v91, u4.hold.Finish, 9);
        u4.hornWant = v91;
    end;

    if u4.horn.Model == nil then
        u4.horn:SetInstrument("AltoSax");
    end;

    u4.horn:SetFinish(p90.Looks.Finish);
    u4.horn:SetLive(true, false);
    u4.horn:SetSpin(true);

    return true;
end;

local function placePlate() -- Line: 463
    -- upvalues: u4 (copy), TitlePlate (copy)
    if not u4.plate or u4.placing then
        return;
    end;

    u4.placing = true;
    local v92 = u4.stageW or 300;
    local v93 = u4.stageH or 240;
    local math_clamp_ret = math.clamp(v93 * 0.16, TitlePlate.Height, 64);
    local math_floor_ret = math.floor(math_clamp_ret);
    u4.plate.SetHeight(math_floor_ret);
    u4.plate.SetMaxWidth(v92 - 28);
    local v94 = u4.plate.Drawn or math_floor_ret;
    local math_floor_ret2 = math.floor(v93 * 0.44);
    u4.plate.Frame.Position = UDim2.fromOffset(math.floor(v92 / 2), math_floor_ret2);
    u4.plateName.Position = UDim2.fromOffset(10, math_floor_ret2 + math.floor(v94 / 2) + u4.plate.Below() + 8);
    u4.plateName.Size = UDim2.fromOffset(v92 - 20, 30);
    u4.placing = false;
end;

local function titleOn(p95) -- Line: 481
    -- upvalues: u5 (ref), u4 (copy), TitlePlate (copy), placePlate (copy), Color3_new_ret2 (copy), Players (copy)
    local Kit = u5.Kit;
    local v96 = not p95.Looks.Title and "" or p95.Looks.Title.Name;

    if not u4.plate then
        u4.plate = TitlePlate.Build(u4.hold.Title, v96, {
            Name = "Plate",
            ZIndex = 10,
            AnchorPoint = Vector2.new(0.5, 0.5)
        });
        u4.plate.OnFit = placePlate;
        u4.plateName = Kit.text({
            Name = "PlayerName",
            Text = "",
            Font = "BodyBold",
            Size = 22,
            Color = "Text",
            Z = 10,
            Wrap = false,
            Dim = UDim2.fromOffset(200, 30),
            X = Enum.TextXAlignment.Center,
            Parent = u4.hold.Title
        });
        u4.plateName.TextStrokeTransparency = 0.45;
        u4.plateName.TextStrokeColor3 = Color3_new_ret2;
        Kit.scaleDown(u4.plateName, 14);
    end;

    u4.plate.SetTitle(v96);
    local LocalPlayer = Players.LocalPlayer;
    u4.plateName.Text = not LocalPlayer and "" or LocalPlayer.DisplayName;
    placePlate();

    return true;
end;

local function lightRows() -- Line: 501
    -- upvalues: u4 (copy)
    for _, v in u4.rows do
        if v.Frame.Visible and v.Part then
            local v97 = u4.part == v.Part;
            local v98 = u4.part == "Full";
            v.Stroke.Thickness = v97 and 2.5 or 1;
            v.Stroke.Transparency = v97 and 0 or (v98 and 0.2 or 0.55);
        end;
    end;
end;

local function esc(p99) -- Line: 511
    return string.gsub(p99, "[&<>]", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;"
    });
end;

local function caption(p100) -- Line: 514
    -- upvalues: u4 (copy), ShatterColors (copy), u3 (copy)
    local part = u4.part;
    local v101 = p100.Looks[part];
    local v102;

    if p100.Color then
        v102 = ShatterColors.NameOf(v101 or p100.Looks.Outfit);
    elseif part == "Full" then
        v102 = p100.Name;
    else
        v102 = v101 and v101.Name or "";
    end;

    local cap = u4.cap;
    local string_format = string.format;
    local v103 = u4.kindInk:ToHex();
    local string_upper_ret = string.upper(u3[part] or part);
    cap.Text = string_format("<font color=\"#%s\">%s</font>   %s", v103, string.gsub(string_upper_ret, "[&<>]", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;"
    }), (string.gsub(v102, "[&<>]", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;"
    })));
    u4.count.Text = u4.index .. " / " .. #u4.parts;
end;

local function showPart(u104) -- Line: 522
    -- upvalues: u4 (copy), u5 (ref), titleOn (copy), seatFull (copy), suitOn (copy), setOn (copy), hornOn (copy), Players (copy), u1 (copy), showPart (copy), drawEmblem (copy), caption (copy), lightRows (copy), sweep (copy)
    local Shown = u4.Shown;

    if not (Shown and (u4.win and u5)) then
        return;
    end;

    local Kit = u5.Kit;
    local table_find_ret = table.find(u4.parts, u104);

    if not table_find_ret then
        u104 = "Full";
        table_find_ret = 1;
    end;

    u4.part = u104;
    u4.index = table_find_ret;
    u4.retry = (u4.retry or 0) + 1;

    for i, v in u4.hold do
        v.Visible = i == u104;
    end;

    local u105 = Kit.LowGraphics();

    if u4.preview and u105 then
        u4.preview.SetActive(false);
    elseif u104 ~= "Full" and u4.preview then
        u4.preview.Hold(true);
    end;

    if u105 then
        if u4.suit then
            u4.suit.Clear();
        end;

        if u4.set then
            u4.set.Clear();
        end;

        u4.made = {};
    end;

    if u104 ~= "Finish" and u4.horn then
        u4.horn:SetLive(false);
    end;

    local u106 = false;
    local success, result = pcall(function() -- Line: 558
        -- upvalues: u104 (ref), u106 (ref), titleOn (ref), Shown (copy), u105 (copy), seatFull (ref), suitOn (ref), setOn (ref), hornOn (ref)
        if u104 == "Title" then
            u106 = titleOn(Shown);

            return;
        end;

        if u105 then
            u106 = false;

            return;
        end;

        if u104 == "Full" then
            u106 = seatFull(Shown).Model == true;

            return;
        end;

        if u104 == "Outfit" then
            u106 = suitOn(Shown);

            return;
        end;

        if u104 == "Stand" then
            u106 = setOn(Shown);

            return;
        end;

        if u104 == "Finish" then
            u106 = hornOn(Shown);
        end;
    end);

    if not success then
        warn("[JBS UI] kit window: " .. tostring(result));
    end;

    local v107;

    if u104 == "Full" or u104 == "Outfit" then
        v107 = "Outfit";
    elseif u104 == "Title" then
        v107 = nil;
    else
        v107 = u104;
    end;

    if not (u106 or (not v107 or u105)) then
        local v108 = u104 == "Full" and true or u104 == "Outfit";

        if Players.LocalPlayer.Character or not v108 then
            u4.tries[u104] = (u4.tries[u104] or 0) + 1;
        end;

        if v108 or u4.tries[u104] < 3 then
            local retry = u4.retry;
            task.delay(1, function() -- Line: 587
                -- upvalues: u4 (ref), retry (copy), u1 (ref), u104 (ref), showPart (ref)
                if u4.retry == retry and (u1.IsOpen() and u4.part == u104) then
                    showPart(u104);
                end;
            end);
        end;
    end;

    local v109 = not u106;

    if v109 then
        if v107 == nil then
            v109 = false;
        else
            v109 = u105 or (u4.tries[u104] or 0) >= 3;
        end;
    end;

    if v109 then
        drawEmblem(Shown, v107);
    end;

    u4.emblem.Visible = v109;
    caption(Shown);
    lightRows();
    sweep();
    u4.win.Frame:SetAttribute("Kit", Shown.Key);
    u4.win.Frame:SetAttribute("Part", u104);
end;

function u1.ShowPart(p110) -- Line: 606
    -- upvalues: u1 (copy), showPart (copy), u4 (copy)
    if not u1.IsOpen() then
        return nil;
    end;

    showPart(p110);

    return u4.part;
end;

function u1.Cycle(p111) -- Line: 614
    -- upvalues: u1 (copy), u4 (copy), showPart (copy)
    if not u1.IsOpen() then
        return nil;
    end;

    showPart(u4.parts[(u4.index - 1 + (p111 < 0 and -1 or 1)) % #u4.parts + 1]);

    return u4.part;
end;

local function placeBlock() -- Line: 625
    -- upvalues: u4 (copy), u5 (ref)
    local block = u4.block;

    if not (block and u4.win) then
        return;
    end;

    local StackShade = u5.Layers.Windows:FindFirstChild("StackShade");

    if StackShade then
        local Size = StackShade.Size;
        block.Position = StackShade.Position;
        block.Size = Size;
    else
        local UDim2_fromScale_ret = UDim2.fromScale(-1, -1);
        local UDim2_fromScale_ret2 = UDim2.fromScale(3, 3);
        block.Position = UDim2_fromScale_ret;
        block.Size = UDim2_fromScale_ret2;
    end;

    block.ZIndex = math.max(1, u4.win.Frame.ZIndex - 1);
end;

local function bindPad(p112) -- Line: 640
    -- upvalues: u4 (copy), ContextActionService (copy), u1 (copy), u5 (ref)
    if not p112 or u4.padBound then
        if not p112 and u4.padBound then
            u4.padBound = false;
            ContextActionService:UnbindAction("JBS_KitViewParts");
        end;

        return;
    end;

    u4.padBound = true;
    ContextActionService:BindActionAtPriority("JBS_KitViewParts", function(p113, p114, p115) -- Line: 643
        -- upvalues: u1 (ref), u5 (ref), u4 (ref)
        if p114 ~= Enum.UserInputState.Begin or not (u1.IsOpen() and (not u5.Playing and u5.Stack[#u5.Stack] == u4.win)) then
            return Enum.ContextActionResult.Pass;
        end;

        local Toasts = u5.Screens.Toasts;

        if Toasts and (Toasts.ModalOpen and Toasts.ModalOpen()) then
            return Enum.ContextActionResult.Pass;
        end;

        u1.Cycle(p115.KeyCode == Enum.KeyCode.ButtonL1 and -1 or 1);
        u5.Kit.sound("Tick");

        return Enum.ContextActionResult.Sink;
    end, false, Enum.ContextActionPriority.High.Value + 1, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1);
end;

local function lock(p116) -- Line: 661
    -- upvalues: u4 (copy)
    if u4.api and (u4.api.lock and u4.locked ~= p116) then
        u4.locked = p116;
        local success, result = pcall(u4.api.lock, p116);

        if not success then
            warn("[JBS UI] kit window: " .. tostring(result));
        end;
    end;
end;

local function blockOff() -- Line: 672
    -- upvalues: u4 (copy)
    if u4.block and not u4.open then
        u4.block.Visible = false;
    end;
end;

local function closed() -- Line: 679
    -- upvalues: u4 (copy), u5 (ref), blockOff (copy), ContextActionService (copy), sweep (copy), UserInputService (copy), u6 (ref), u10 (ref), u9 (ref), tell (copy)
    u4.open = false;

    if u4.block then
        if u4.win and (u4.win.Frame.Visible and not (u5 and u5.Playing)) then
            task.delay(0.5, blockOff);
        else
            u4.block.Visible = false;
        end;
    end;

    if u4.padBound then
        u4.padBound = false;
        ContextActionService:UnbindAction("JBS_KitViewParts");
    end;

    if u4.api and (u4.api.lock and u4.locked ~= false) then
        u4.locked = false;
        local success, result = pcall(u4.api.lock, false);

        if not success then
            warn("[JBS UI] kit window: " .. tostring(result));
        end;
    end;

    sweep();

    if u4.preview then
        if UserInputService.TouchEnabled or u5 and u5.Kit.LowGraphics() then
            u4.preview.SetActive(false);
        else
            u4.preview.Hold(true);

            if not (u4.waiting or (not u6 or u10())) then
                u9();
            end;
        end;
    end;

    if u4.suit then
        u4.suit.Clear();
    end;

    if u4.set then
        u4.set.Clear();
    end;

    u4.made = {};

    if u4.horn then
        u4.horn:Destroy();
        u4.horn = nil;
        u4.hornWant = nil;
    end;

    if u4.sticker then
        u4.sticker.Set(false);
        u4.newSticker.Set(false);
    end;

    tell(false);
end;

local function opened() -- Line: 726
    -- upvalues: u4 (copy), u5 (ref), placeBlock (copy), ContextActionService (copy), u1 (copy), tell (copy), showPart (copy)
    if not u4.Kit then
        task.defer(function() -- Line: 728
            -- upvalues: u4 (ref)
            if u4.win and not u4.Kit then
                u4.win.Close(true);
            end;
        end);

        return;
    end;

    if not table.find(u5.Stack, u4.win) then
        return;
    end;

    u4.open = true;
    placeBlock();
    u4.block.Visible = true;

    if u4.api and (u4.api.lock and u4.locked ~= true) then
        u4.locked = true;
        local success, result = pcall(u4.api.lock, true);

        if not success then
            warn("[JBS UI] kit window: " .. tostring(result));
        end;
    end;

    if not u4.padBound then
        u4.padBound = true;
        ContextActionService:BindActionAtPriority("JBS_KitViewParts", function(p117, p118, p119) -- Line: 643
            -- upvalues: u1 (ref), u5 (ref), u4 (ref)
            if p118 ~= Enum.UserInputState.Begin or not (u1.IsOpen() and (not u5.Playing and u5.Stack[#u5.Stack] == u4.win)) then
                return Enum.ContextActionResult.Pass;
            end;

            local Toasts = u5.Screens.Toasts;

            if Toasts and (Toasts.ModalOpen and Toasts.ModalOpen()) then
                return Enum.ContextActionResult.Pass;
            end;

            u1.Cycle(p119.KeyCode == Enum.KeyCode.ButtonL1 and -1 or 1);
            u5.Kit.sound("Tick");

            return Enum.ContextActionResult.Sink;
        end, false, Enum.ContextActionPriority.High.Value + 1, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1);
    end;

    tell(true);
    u1.Refresh();
    showPart(u4.part or "Full");
end;

local function build() -- Line: 751
    -- upvalues: u5 (ref), u4 (copy), opened (copy), closed (copy), u1 (copy), placeBlock (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy), ShopArt (copy), Color3_new_ret2 (copy), Color3_fromRGB_ret (copy), ShatterColors (copy), act (copy), wear (copy), KitOwned (copy), hasPass (copy), u6 (ref), Progression (copy), TitlePlate (copy), placePlate (copy), RunService (copy)
    local u120 = u5;
    local Kit = u120.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    u4.made = {};
    local u121 = u120.Window({
        Name = "KitView",
        Title = "Bundle",
        Subtitle = "",
        NarrowMaxH = 760,
        Modal = true,
        MaxSize = Vector2.new(860, 560),

        Selection = function() -- Line: 759, Name: Selection
            -- upvalues: u4 (ref)
            return u4.buy;
        end,

        OnOpen = function() -- Line: 762, Name: OnOpen
            -- upvalues: opened (ref)
            opened();
        end,

        OnClose = function() -- Line: 765, Name: OnClose
            -- upvalues: closed (ref)
            closed();
        end
    });
    u4.win = u121;
    local Body = u121.Body;
    u4.block = new("TextButton", {
        Name = "KitViewBlock",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Selectable = false,
        Active = true,
        Visible = false,
        ZIndex = 5,
        Parent = u120.Layers.Windows
    });
    pcall(function() -- Line: 776
        -- upvalues: u4 (ref)
        u4.block.InputSink = Enum.InputSink.All;
    end);
    Kit.onPressOutside(u4.block, function() -- Line: 779
        -- upvalues: u120 (copy), u1 (ref), u121 (copy)
        local Toasts = u120.Screens.Toasts;

        if u1.IsOpen() and (u120.Stack[#u120.Stack] == u121 and not (Toasts and (Toasts.ModalOpen and Toasts.ModalOpen()))) then
            return u121.Frame;
        end;

        return nil;
    end, function() -- Line: 785
        -- upvalues: u1 (ref), u121 (copy)
        if u1.IsOpen() then
            u121.Close();
        end;
    end);
    u121.Frame:GetPropertyChangedSignal("ZIndex"):Connect(placeBlock);
    u121.Frame:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 793
        -- upvalues: u121 (copy), u4 (ref), closed (ref)
        if u121.Frame.Visible then
            return;
        end;

        if u4.open then
            closed();
        end;

        if u4.block and not u4.open then
            u4.block.Visible = false;
        end;
    end);
    Kit.Resized:Connect(function() -- Line: 802
        -- upvalues: u4 (ref), placeBlock (ref)
        if u4.block.Visible then
            placeBlock();
        end;
    end);
    u4.stage = new("Frame", {
        Name = "Stage",
        BorderSizePixel = 0,
        ZIndex = 7,
        BackgroundColor3 = Color3_new_ret,
        Parent = Body
    }, { Kit.corner(Theme.Radius.Medium) });
    u4.stageGrad = new("UIGradient", {
        Rotation = 90,
        Parent = u4.stage
    });
    u4.stageEdge = new("UIStroke", {
        Thickness = 1.5,
        Color = Color3_fromRGB_ret2,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = u4.stage
    });
    u4.emblem = new("Frame", {
        Name = "Emblem",
        BackgroundTransparency = 1,
        ZIndex = 8,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.46),
        Size = UDim2.fromScale(0.66, 0.66),
        Parent = u4.stage
    }, { new("UIAspectRatioConstraint", {
            AspectRatio = 1
        }) });
    u4.hold = {};

    for _, v in { "Full", "Outfit", "Stand", "Finish", "Title" } do
        u4.hold[v] = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 9,
            Visible = false,
            Name = v,
            Size = UDim2.fromScale(1, 1),
            Parent = u4.stage
        });
    end;

    Kit.stageLight(u4.hold.Finish, 8, {
        FloorY = 0.8
    });
    u4.sticker = ShopArt.limitedSticker(u4.stage, 12, {
        Size = 15
    });
    u4.newSticker = ShopArt.bestValue(u4.stage, 12, "NEW!", 14);
    u4.newSticker.Frame.Visible = false;
    u4.capBox = new("Frame", {
        Name = "PartName",
        BorderSizePixel = 0,
        BackgroundTransparency = 0.4,
        ZIndex = 11,
        BackgroundColor3 = Color3_new_ret2,
        Parent = u4.stage
    }, { Kit.corner(Theme.Radius.Pill) });
    u4.cap = Kit.text({
        Name = "Words",
        Text = "",
        Font = "BodyBold",
        Size = 16,
        Z = 12,
        Wrap = false,
        Rich = true,
        Truncate = true,
        Dim = UDim2.new(1, -16, 1, 0),
        Pos = UDim2.fromOffset(8, 0),
        X = Enum.TextXAlignment.Center,
        Color = Color3_fromRGB_ret,
        Parent = u4.capBox
    });
    Kit.scaleDown(u4.cap, 12);
    u4.kindInk = Color3_fromRGB_ret2;
    u4.prev = Kit.button({
        Name = "Previous",
        Text = "Previous",
        Style = "Ghost",
        TextSize = 16,
        Z = 8,
        Size = UDim2.fromOffset(110, 44),
        Parent = Body,

        OnClick = function() -- Line: 832, Name: OnClick
            -- upvalues: u1 (ref)
            u1.Cycle(-1);
        end
    });
    u4.next = Kit.button({
        Name = "Next",
        Text = "Next",
        Style = "Ghost",
        TextSize = 16,
        Z = 8,
        Size = UDim2.fromOffset(110, 44),
        Parent = Body,

        OnClick = function() -- Line: 835, Name: OnClick
            -- upvalues: u1 (ref)
            u1.Cycle(1);
        end
    });
    u4.count = Kit.text({
        Name = "Count",
        Text = "1 / 1",
        Font = "BodyBold",
        Size = 16,
        Color = "TextDim",
        Z = 8,
        Wrap = false,
        Dim = UDim2.fromOffset(60, 44),
        X = Enum.TextXAlignment.Center,
        Parent = Body
    });
    u4.colorHead = Kit.text({
        Name = "ColorHead",
        Text = "PICK A COLOR",
        Font = "Display",
        Size = 17,
        Color = "Accent",
        Z = 8,
        Wrap = false,
        Dim = UDim2.fromOffset(140, 22),
        Parent = Body
    });
    u4.colorNote = Kit.text({
        Name = "ColorNote",
        Text = "",
        Font = "BodyBold",
        Size = 15,
        Z = 8,
        Wrap = false,
        Dim = UDim2.fromOffset(140, 22),
        X = Enum.TextXAlignment.Right,
        Color = Color3_fromRGB_ret,
        Parent = Body
    });
    Kit.scaleDown(u4.colorHead, 13);
    Kit.scaleDown(u4.colorNote, 12);
    u4.colors = ShatterColors.Swatches(Kit, Body, 8, function(p122) -- Line: 845
        -- upvalues: u1 (ref)
        u1.PickColor(p122);
    end);

    function u4.colors.OnFit() -- Line: 848
        -- upvalues: u121 (copy)
        u121.Relayout();
    end;

    u4.list = new("Frame", {
        Name = "Items",
        BackgroundTransparency = 1,
        ZIndex = 7,
        Parent = Body
    });
    u4.buy = Kit.button({
        Name = "Buy",
        Text = "",
        Style = "Gold",
        TextSize = 22,
        Z = 8,
        Sound = false,
        Size = UDim2.fromOffset(240, 56),
        Parent = Body
    });
    u4.gift = Kit.button({
        Name = "Gift",
        Text = "Gift",
        Style = "Secondary",
        TextSize = 22,
        Z = 8,
        Size = UDim2.fromOffset(120, 56),
        Parent = Body,

        OnClick = function() -- Line: 856, Name: OnClick
            -- upvalues: u4 (ref), u120 (copy)
            local Kit2 = u4.Kit;

            if Kit2 and u4.canGift then
                u120.Open("Gift", {
                    Key = Kit2.Key,
                    Price = u4.api.price(Kit2.Product)
                });
            end;
        end
    });

    for _, v in { u4.buy, u4.gift } do
        local Label = v.Label;
        local Label2 = v.Label;
        local UDim2_new_ret = UDim2.new(1, -8, 1, 0);
        local UDim2_fromOffset_ret = UDim2.fromOffset(4, 0);
        Label.Size = UDim2_new_ret;
        Label2.Position = UDim2_fromOffset_ret;
        Kit.scaleDown(v.Label, 13);
    end;

    u4.note = Kit.text({
        Name = "Note",
        Text = "",
        Size = 14,
        Color = "TextDim",
        Z = 8,
        Wrap = false,
        Dim = UDim2.fromOffset(240, 20),
        X = Enum.TextXAlignment.Center,
        Parent = Body
    });
    Kit.scaleDown(u4.note, 11);
    u4.buy.Activated:Connect(function() -- Line: 868
        -- upvalues: u4 (ref), Kit (copy), act (ref), wear (ref), u1 (ref), u120 (copy), KitOwned (ref), hasPass (ref), u6 (ref)
        local Kit2 = u4.Kit;

        if not Kit2 or (u4.buy:GetAttribute("Disabled") or u4.buy:GetAttribute("Pending")) then
            return;
        end;

        Kit.sound("Click");
        local v123 = act(Kit2);

        if (v123 == "Buy" or v123 == "Test") and u4.api.onBuy then
            pcall(u4.api.onBuy);
        end;

        if (v123 == "Buy" or v123 == "Test") and Kit2.Colors then
            u4.want = {
                Kit = Kit2,
                Shown = u4.Shown,
                At = os.clock()
            };
        elseif v123 == "Equip" then
            local Shown = u4.Shown;
            u4.api.pending(u4.buy, function() -- Line: 882
                -- upvalues: wear (ref), Shown (copy)
                return wear(Shown);
            end);

            return;
        end;

        if v123 ~= "Short" then
            if v123 ~= "Cash" then
                if v123 == "Buy" then
                    u4.api.pending(u4.buy, function() -- Line: 918
                        -- upvalues: u6 (ref), Kit2 (copy)
                        return u6.Actions.Call("Buy", {
                            key = Kit2.Key
                        });
                    end);

                    return;
                end;

                if v123 == "Test" then
                    u4.api.pending(u4.buy, function() -- Line: 922
                        -- upvalues: u6 (ref), Kit2 (copy), u120 (ref)
                        local v124 = u6.Actions.Call("TestGrant", {
                            key = Kit2.Key
                        });

                        if v124 and v124.ok then
                            u120.Toast("Test grant: " .. Kit2.Product.Name, "Reward");
                        end;

                        return v124;
                    end);
                end;

                return;
            end;

            local v125 = KitOwned.Count(u4.api.profile(), Kit2.Product.Bundle.Looks, hasPass);
            local string_format_ret = string.format("This costs ♪ %s Jazz Cash.", Kit.Format.Number(Kit2.Product.Cash));

            if v125 > 0 then
                string_format_ret = string_format_ret .. string.format(" You already have %d of its %d looks.", v125, #Kit2.Product.Bundle.Looks);
            end;

            local api = u4.api;
            u120.Confirm({
                Ok = "Buy",
                Title = "Buy the " .. Kit2.Product.Name .. "?",
                Text = string_format_ret
            }, function(p126) -- Line: 903
                -- upvalues: u4 (ref), Kit2 (copy), api (copy), u6 (ref), Kit (ref), u120 (ref)
                if not p126 or u4.Kit ~= Kit2 then
                    return;
                end;

                local v127 = api.pending(u4.buy, function() -- Line: 907
                    -- upvalues: u6 (ref), Kit2 (ref)
                    return u6.Actions.Call("BuyCosmetic", {
                        id = Kit2.Key
                    });
                end);

                if v127 and v127.ok then
                    Kit.sound("Purchase");
                    u120.Toast("You bought the " .. Kit2.Product.Name .. ", and it\'s on!", "Reward");
                end;
            end);

            return;
        end;

        local Cash = Kit2.Product.Cash;
        local v128 = u4.api and u4.api.profile() or {};
        local v129 = Cash - (tonumber(v128.JazzCash) or 0);
        local math_max_ret = math.max(0, v129);
        local needCash = u4.api.needCash;

        if not needCash then
            u120.Toast(string.format("You need ♪ %s more Jazz Cash.", Kit.Format.Number(math_max_ret)), "Info");

            return;
        end;

        u1.Close();
        needCash(math_max_ret);
    end);

    function u121.OnLayout(p130, p131) -- Line: 932
        -- upvalues: Kit (copy), u4 (ref), Progression (ref), TitlePlate (ref), placePlate (ref)
        local v132 = Kit.MinTouch or 0;
        local math_max_ret = math.max(44, v132);
        local math_max_ret2 = math.max(52, v132);
        local math_max_ret3 = math.max(1, u4.nRows);
        local v133 = p130 < 520;
        local v134;

        if v133 then
            v134 = p130;
        else
            local math_clamp_ret = math.clamp(p130 * 0.44, 200, 380);
            v134 = math.floor(math_clamp_ret);
        end;

        if not v133 then
            p130 = p130 - v134 - 16;
        end;

        local v135;

        if u4.Kit == nil then
            v135 = false;
        else
            v135 = u4.Kit.Colors ~= nil;
        end;

        local v136 = not v135 and 0 or 28 + u4.colors.Layout(p130, 62) + 12;
        local v137, v138, v139, v140;

        if v133 then
            local math_min_ret = math.min(300, p131 * 0.46);
            local math_clamp_ret = math.clamp(p131 - math_max_ret - 18 - (math_max_ret3 * 30 + (math_max_ret3 - 1) * 6 + v136) - 12 - math_max_ret2 - 20, 110, math_min_ret);
            v137 = math.floor(math_clamp_ret);
            v138 = v137 + 8 + math_max_ret + 10;
            v139 = p131 - v138 - 8 - math_max_ret2 - 4 - 20;
            v140 = 0;
        else
            v137 = p131 - math_max_ret - 8;
            v140 = v134 + 16;
            v139 = p131 - 8 - math_max_ret2 - 4 - 20;
            v138 = 0;
        end;

        local colorNote = u4.colorNote;
        local Frame = u4.colors.Frame;
        u4.colorHead.Visible = v135;
        colorNote.Visible = v135;
        Frame.Visible = v135;

        if v135 then
            u4.colorHead.Position = UDim2.fromOffset(v140, v138);
            local colorNote2 = u4.colorNote;
            local colorNote3 = u4.colorNote;
            local UDim2_fromOffset_ret = UDim2.fromOffset(v140 + 144, v138);
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(p130 - 144, 22);
            colorNote2.Position = UDim2_fromOffset_ret;
            colorNote3.Size = UDim2_fromOffset_ret2;
            local v141;

            if u4.colors.Mode == "Gem" then
                v141 = u4.Shown.Color;
            else
                v141 = nil;
            end;

            if not v141 or p130 >= 340 then
                v141 = (not v141 and "" or v141 .. " · ") .. "You get all " .. #Progression.ShatterColors;
            end;

            u4.colorNote.Text = v141;
            u4.colors.Frame.Position = UDim2.fromOffset(v140, v138 + 28);
            v138 = v138 + v136;
            v139 = v139 - v136;
        end;

        local v142 = 6;
        u4.note.Visible = math_max_ret3 * 26 + (math_max_ret3 - 1) * v142 <= v139;

        if not u4.note.Visible then
            v139 = v139 + 24;
        end;

        local v143 = v139 < math_max_ret3 * 26 + (math_max_ret3 - 1) * v142 and 3 or v142;
        local stage = u4.stage;
        local stage2 = u4.stage;
        local UDim2_fromOffset_ret = UDim2.fromOffset(0, 0);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(v134, v137);
        stage.Position = UDim2_fromOffset_ret;
        stage2.Size = UDim2_fromOffset_ret2;
        u4.stageW = v134;
        u4.stageH = v137;
        local math_floor_ret = math.floor(v137 * 0.12);
        local math_min_ret = math.min(30, math_floor_ret);
        local math_max_ret4 = math.max(24, math_min_ret);
        local capBox = u4.capBox;
        local capBox2 = u4.capBox;
        local UDim2_fromOffset_ret3 = UDim2.fromOffset(8, v137 - math_max_ret4 - 8);
        local UDim2_fromOffset_ret4 = UDim2.fromOffset(v134 - 16, math_max_ret4);
        capBox.Position = UDim2_fromOffset_ret3;
        capBox2.Size = UDim2_fromOffset_ret4;
        local v144 = v137 + 8;
        local math_clamp_ret = math.clamp(v134 * 0.3, 84, 150);
        local math_floor_ret2 = math.floor(math_clamp_ret);
        local prev = u4.prev;
        local prev2 = u4.prev;
        local UDim2_fromOffset_ret5 = UDim2.fromOffset(0, v144);
        local UDim2_fromOffset_ret6 = UDim2.fromOffset(math_floor_ret2, math_max_ret);
        prev.Position = UDim2_fromOffset_ret5;
        prev2.Size = UDim2_fromOffset_ret6;
        local next = u4.next;
        local next2 = u4.next;
        local UDim2_fromOffset_ret7 = UDim2.fromOffset(v134 - math_floor_ret2, v144);
        local UDim2_fromOffset_ret8 = UDim2.fromOffset(math_floor_ret2, math_max_ret);
        next.Position = UDim2_fromOffset_ret7;
        next2.Size = UDim2_fromOffset_ret8;
        local count = u4.count;
        local count2 = u4.count;
        local UDim2_fromOffset_ret9 = UDim2.fromOffset(math_floor_ret2 + 8, v144);
        local UDim2_fromOffset_ret10 = UDim2.fromOffset(math.max(20, v134 - math_floor_ret2 * 2 - 16), math_max_ret);
        count.Position = UDim2_fromOffset_ret9;
        count2.Size = UDim2_fromOffset_ret10;
        local math_clamp_ret2 = math.clamp((v139 - (math_max_ret3 - 1) * v143) / math_max_ret3, 22, 54);
        local math_floor_ret3 = math.floor(math_clamp_ret2);
        local list = u4.list;
        local list2 = u4.list;
        local UDim2_fromOffset_ret11 = UDim2.fromOffset(v140, v138);
        local UDim2_fromOffset_ret12 = UDim2.fromOffset(p130, math_max_ret3 * math_floor_ret3 + (math_max_ret3 - 1) * v143);
        list.Position = UDim2_fromOffset_ret11;
        list2.Size = UDim2_fromOffset_ret12;
        local v145 = 0;

        for _, v in u4.rows do
            if v.Frame.Visible then
                v145 = v145 + 1;
                local Frame2 = v.Frame;
                local Frame3 = v.Frame;
                local UDim2_fromOffset_ret13 = UDim2.fromOffset(0, (v145 - 1) * (math_floor_ret3 + v143));
                local UDim2_fromOffset_ret14 = UDim2.fromOffset(p130, math_floor_ret3);
                Frame2.Position = UDim2_fromOffset_ret13;
                Frame3.Size = UDim2_fromOffset_ret14;
                local math_floor_ret4 = math.floor(math_floor_ret3 * 0.8);
                v.Pic.Size = UDim2.fromOffset(math_floor_ret4, math_floor_ret4);
                local v146 = math_floor_ret4 + 18;
                local v147 = v.Have.Visible and 92 or 8;

                if math_floor_ret3 >= 44 then
                    v.Kind.Visible = true;
                    local Kind = v.Kind;
                    local Kind2 = v.Kind;
                    local UDim2_fromOffset_ret15 = UDim2.fromOffset(v146, 3);
                    local UDim2_new_ret = UDim2.new(1, -(v146 + v147), 0, 16);
                    Kind.Position = UDim2_fromOffset_ret15;
                    Kind2.Size = UDim2_new_ret;
                    local Word = v.Word;
                    local Word2 = v.Word;
                    local UDim2_fromOffset_ret16 = UDim2.fromOffset(v146, 18);
                    local UDim2_new_ret2 = UDim2.new(1, -(v146 + v147), 0, math_floor_ret3 - 21);
                    Word.Position = UDim2_fromOffset_ret16;
                    Word2.Size = UDim2_new_ret2;
                else
                    v.Kind.Visible = false;
                    local Word = v.Word;
                    local Word2 = v.Word;
                    local UDim2_fromOffset_ret15 = UDim2.fromOffset(v146, 0);
                    local UDim2_new_ret = UDim2.new(1, -(v146 + v147), 1, 0);
                    Word.Position = UDim2_fromOffset_ret15;
                    Word2.Size = UDim2_new_ret;
                end;

                if v.Plate then
                    local Frame4 = v.Plate.Frame;
                    local UDim2_new = UDim2.new;
                    local v148;

                    if math_floor_ret3 >= 44 then
                        v148 = math.floor((math_floor_ret3 - 21) / 2) + 18;
                    else
                        v148 = math.floor(math_floor_ret3 / 2);
                    end;

                    Frame4.Position = UDim2_new(0, v146, 0, v148);
                    local SetHeight = v.Plate.SetHeight;
                    local v149;

                    if math_floor_ret3 >= 44 then
                        v149 = math_floor_ret3 - 22;
                    else
                        v149 = math_floor_ret3 - 6;
                    end;

                    local math_min_ret2 = math.min(TitlePlate.Height, v149);
                    SetHeight((math.floor(math_min_ret2)));
                    v.Plate.SetMaxWidth(p130 - v146 - v147 - 2);
                end;

                if v.Hit then
                    local v150;

                    if v.Part == nil then
                        v150 = false;
                    else
                        v150 = v132 <= math_floor_ret3;
                    end;

                    v.Hit.Visible = v150;
                end;
            end;
        end;

        local v151 = v138 + v139 + 8;
        local v152;

        if u4.canGift then
            v152 = math.floor((p130 - 8) / 2);
        else
            v152 = p130;
        end;

        local buy = u4.buy;
        local buy2 = u4.buy;
        local UDim2_fromOffset_ret13 = UDim2.fromOffset(v140, v151);
        local UDim2_fromOffset_ret14 = UDim2.fromOffset(v152, math_max_ret2);
        buy.Position = UDim2_fromOffset_ret13;
        buy2.Size = UDim2_fromOffset_ret14;
        u4.gift.Visible = u4.canGift == true;
        local gift = u4.gift;
        local gift2 = u4.gift;
        local UDim2_fromOffset_ret15 = UDim2.fromOffset(v140 + v152 + 8, v151);
        local UDim2_fromOffset_ret16 = UDim2.fromOffset(math.max(1, p130 - v152 - 8), math_max_ret2);
        gift.Position = UDim2_fromOffset_ret15;
        gift2.Size = UDim2_fromOffset_ret16;
        local note = u4.note;
        local note2 = u4.note;
        local UDim2_fromOffset_ret17 = UDim2.fromOffset(v140, v151 + math_max_ret2 + 4);
        local UDim2_fromOffset_ret18 = UDim2.fromOffset(p130, 20);
        note.Position = UDim2_fromOffset_ret17;
        note2.Size = UDim2_fromOffset_ret18;
        placePlate();
    end;

    if RunService:IsStudio() then
        u121.Frame:GetAttributeChangedSignal("DevPart"):Connect(function() -- Line: 1028
            -- upvalues: u121 (copy), u1 (ref), Progression (ref)
            local Attribute = u121.Frame:GetAttribute("DevPart");

            if Attribute == nil then
                return;
            end;

            u121.Frame:SetAttribute("DevPart", nil);

            if Attribute == "close" then
                u1.Close();

                return;
            end;

            if Attribute == "next" or Attribute == "prev" then
                u1.Cycle(Attribute == "prev" and -1 or 1);

                return;
            end;

            if table.find(Progression.ShatterColors, Attribute) then
                u1.PickColor(Attribute);

                return;
            end;

            u1.ShowPart((tostring(Attribute)));
        end);
    end;
end;

local function rowAt(p153) -- Line: 1048
    -- upvalues: u4 (copy), u5 (ref), Color3_new_ret (copy), Color3_fromRGB_ret (copy), u1 (copy), showPart (copy)
    local v154 = u4.rows[p153];

    if v154 then
        return v154;
    end;

    local Kit = u5.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local u155 = new("Frame", {
        BorderSizePixel = 0,
        ZIndex = 7,
        Name = "Row" .. p153,
        BackgroundColor3 = Color3_new_ret,
        Parent = u4.list
    }, { Kit.corner(Theme.Radius.Small or Theme.Radius.Medium) });
    local u156 = {
        Frame = u155,
        Stroke = new("UIStroke", {
            Thickness = 1,
            Transparency = 0.5,
            Color = Color3_new_ret,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = u155
        }),
        Pic = new("Frame", {
            Name = "Icon",
            BackgroundTransparency = 1,
            ZIndex = 8,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 8, 0.5, 0),
            Size = UDim2.fromOffset(36, 36),
            Parent = u155
        }),
        Kind = Kit.text({
            Name = "Kind",
            Text = "",
            Font = "BodyBold",
            Size = 12,
            Z = 8,
            Wrap = false,
            Dim = UDim2.new(1, -60, 0, 16),
            Color = Color3_new_ret,
            Parent = u155
        }),
        Word = Kit.text({
            Name = "Word",
            Text = "",
            Font = "BodyBold",
            Size = 18,
            Z = 8,
            Wrap = false,
            Dim = UDim2.new(1, -60, 1, 0),
            Color = Color3_fromRGB_ret,
            Parent = u155
        })
    };
    Kit.scaleDown(u156.Word, 12);
    u156.Have = Kit.text({
        Name = "Have",
        Text = "✓ Owned",
        Font = "BodyBold",
        Size = 14,
        Z = 9,
        Wrap = false,
        Dim = UDim2.new(0, 84, 1, 0),
        Anchor = Vector2.new(1, 0),
        Pos = UDim2.new(1, -8, 0, 0),
        X = Enum.TextXAlignment.Right,
        Color = Color3_fromRGB_ret,
        Parent = u155
    });
    u156.Have.Visible = false;
    u156.Hit = new("TextButton", {
        Name = "Hit",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        Selectable = false,
        ZIndex = 10,
        Visible = false,
        Size = UDim2.fromScale(1, 1),
        Parent = u155
    });
    u156.Hit.Activated:Connect(function() -- Line: 1068
        -- upvalues: u156 (ref), u1 (ref), Kit (copy), showPart (ref)
        if u156.Part and u1.IsOpen() then
            Kit.sound("Tick");
            showPart(u156.Part);
        end;
    end);
    u156.Hit.MouseEnter:Connect(function() -- Line: 1074
        -- upvalues: u156 (ref), u155 (copy), Color3_new_ret (ref)
        if u156.Base then
            u155.BackgroundColor3 = u156.Base:Lerp(Color3_new_ret, 0.08);
        end;
    end);
    u156.Hit.MouseLeave:Connect(function() -- Line: 1079
        -- upvalues: u156 (ref), u155 (copy)
        if u156.Base then
            u155.BackgroundColor3 = u156.Base;
        end;
    end);
    u4.rows[p153] = u156;

    return u156;
end;

local function setRow(p157, p158, p159, p160, p161, p162, p163, p164) -- Line: 1088
    -- upvalues: ShopArt (copy), rowAt (copy), Color3_new_ret2 (copy), Color3_fromRGB_ret (copy), TitlePlate (copy)
    local v165 = ShopArt.Palette[p158.Tone] or ShopArt.Palette.Passes;
    local v166 = v165.Card[1];
    local v167 = v166.R * 0.299 + v166.G * 0.587 + v166.B * 0.114 > 0.6;
    local v168 = rowAt(p157);
    v168.Frame.Visible = true;
    v168.Base = v165.Card[1];
    v168.Frame.BackgroundColor3 = v168.Base;
    v168.Stroke.Color = v165.Edge;
    v168.Part = p161;
    v168.Look = p164;
    local Have = v168.Have;
    local v169;

    if v167 then
        v169 = v165.Edge:Lerp(Color3_new_ret2, 0.35);
    else
        v169 = Color3_fromRGB_ret;
    end;

    Have.TextColor3 = v169;
    v168.Kind.Text = string.upper(p159);
    v168.Kind.TextColor3 = v165.Edge;
    local Word = v168.Word;
    local v170;

    if v167 then
        v170 = v165.Edge:Lerp(Color3_new_ret2, 0.35);
    else
        v170 = Color3_fromRGB_ret;
    end;

    Word.TextColor3 = v170;
    v168.Word.Text = p163 and "" or p160;
    v168.Pic:ClearAllChildren();
    p162(v168.Pic);

    if not p163 then
        if v168.Plate then
            v168.Plate.SetTitle("");
        end;

        return;
    end;

    if not v168.Plate then
        v168.Plate = TitlePlate.Build(v168.Frame, p163, {
            Name = "Plate",
            Align = "Left",
            ZIndex = 9,
            AnchorPoint = Vector2.new(0, 0.5)
        });
    end;

    v168.Plate.SetTitle(p163);
end;

local function fill(u171) -- Line: 1115
    -- upvalues: u5 (ref), ShopArt (copy), u4 (copy), Products (copy), RunService (copy), StockView (copy), Progression (copy), Color3_fromRGB_ret2 (copy), setRow (copy), u3 (copy), ShatterColors (copy)
    local Kit = u5.Kit;
    local v172 = ShopArt.Palette[u171.Tone] or ShopArt.Palette.Passes;
    u4.canGift = Products.Giftable(u171.Key, Products.TestHere(RunService:IsStudio()));
    u4.win.Title.Text = string.upper(u171.Product.Name);
    local JazzCash = u171.Product.Bundle.JazzCash;
    u4.win.Subtitle.Text = (u171.Limited and "Limited time · " or (not u171.Product.Supply and "" or StockView.Edition(u171.Product) .. " · ")) .. #u171.List .. " looks" .. (not u171.Colors and "" or " · " .. #Progression.ShatterColors .. " colors") .. (not JazzCash and "" or " and ♪ " .. Kit.Format.Number(JazzCash) .. " Jazz Cash");

    if u171.Color then
        u4.colors.Set(u171.Color);
    end;

    u4.stageGrad.Color = ColorSequence.new(v172.Top, v172.Low);
    u4.stageEdge.Color = v172.Edge;
    local Edge = v172.Edge;
    local v173;

    if Edge.R * 0.299 + Edge.G * 0.587 + Edge.B * 0.114 > 0.6 then
        v173 = v172.Edge;
    else
        v173 = Color3_fromRGB_ret2;
    end;

    u4.kindInk = v173;
    u4.parts = { "Full" };

    for _, v in u171.List do
        table.insert(u4.parts, v.Kind);
    end;

    local v174 = 0;

    for _, v in u171.List do
        v174 = v174 + 1;

        if v.Kind == "Title" then
            setRow(v174, u171, "Name Title", v.Name, "Title", function(p175) -- Line: 1138
                -- upvalues: Kit (copy)
                local v176 = Kit.icon("star", p175, 24, 9, "AccentBright");

                if v176 then
                    local Vector2_new_ret = Vector2.new(0.5, 0.5);
                    local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
                    v176.AnchorPoint = Vector2_new_ret;
                    v176.Position = UDim2_fromScale_ret;
                end;
            end, v.Name, v.Id);
        else
            setRow(v174, u171, u3[v.Kind] or v.Kind, ShatterColors.NameOf(v), v.Kind, function(p177) -- Line: 1145
                -- upvalues: ShopArt (ref), v (copy), u171 (copy)
                ShopArt.lookIcon(v.Kind, u171.Tone, p177);
            end, nil, v.Id);
        end;
    end;

    if JazzCash then
        v174 = v174 + 1;
        setRow(v174, u171, "Jazz Cash", "♪ " .. Kit.Format.Number(JazzCash), nil, function(p178) -- Line: 1152
            -- upvalues: Kit (copy)
            local v179 = Kit.icon("coin", p178, 24, 9, "AccentBright");

            if v179 then
                local Vector2_new_ret = Vector2.new(0.5, 0.5);
                local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
                v179.AnchorPoint = Vector2_new_ret;
                v179.Position = UDim2_fromScale_ret;
            end;
        end);
    end;

    for i = v174 + 1, #u4.rows do
        u4.rows[i].Frame.Visible = false;
        local v180 = u4.rows[i];
        u4.rows[i].Part = nil;
        v180.Look = nil;
        local _ = i;
    end;

    u4.nRows = v174;
end;

function u1.PickColor(p181) -- Line: 1167
    -- upvalues: u4 (copy), fill (copy), u1 (copy), showPart (copy)
    local Kit = u4.Kit;

    if not (u4.win and (Kit and (Kit.Colors and Kit.Colors[p181]))) then
        return nil;
    end;

    u4.Shown = Kit.Colors[p181];

    if u4.want and u4.want.Kit == Kit then
        u4.want.Shown = u4.Shown;
    end;

    fill(u4.Shown);
    u4.win.Relayout();

    if u1.IsOpen() then
        u1.Refresh();
        showPart(u4.part);
    end;

    return p181;
end;

local function openIn(p182, p183) -- Line: 1185
    -- upvalues: Progression (copy), u4 (copy), KitOwned (copy), hasPass (copy)
    if not p182.Colors then
        return p182;
    end;

    local v184 = Progression.CosmeticById[((u4.api and u4.api.profile() or {}).Equipped or {}).Outfit or ""];
    local v185;

    if v184 and (p182.Colors[v184.Color] and p182.Colors[v184.Color].Looks.Outfit == v184) and KitOwned.All(u4.api and u4.api.profile() or {}, p182.Product.Bundle.Looks, hasPass) then
        v185 = v184.Color;
    else
        v185 = nil;
    end;

    return p182.Colors[p183 or (v185 or (u4.Shown and u4.Shown.Key == p182.Key and u4.Shown.Color or p182.Color))] or p182;
end;

local function prepared() -- Line: 1196
    -- upvalues: Players (copy), u6 (ref)
    local Character = Players.LocalPlayer.Character;
    local Settings = u6.Settings;
    local v186;

    if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or u6.State.Profile == nil) then
        v186 = false;
    else
        v186 = Settings == nil and true or (Settings.IsLoaded == nil and true or Settings.IsLoaded());
    end;

    return v186;
end;

u10 = function() -- Line: 1203
    -- upvalues: u4 (copy), AvatarPreview (copy), u6 (ref), Chairs (copy)
    local preview = u4.preview;

    if not preview or u4.madeGen ~= u4.gen then
        return false;
    end;

    local v187 = preview.DevState();
    local v188, v189 = AvatarPreview.Favourite(u6.State.Profile, u6.State);
    local v190 = v188 .. "|" .. tostring(v189);

    if u4.notHeld[v190] and Chairs.ById.ALTO_LEAD then
        v189 = Chairs.ById.ALTO_LEAD.Default;
        v188 = "ALTO_LEAD";
    end;

    local v191;

    if v187.Model == true and v187.Chair == v188 then
        v191 = v187.Instrument == v189;
    else
        v191 = false;
    end;

    return v191;
end;

local function warmUp() -- Line: 1215
    -- upvalues: UserInputService (copy), u5 (ref), u6 (ref), u1 (copy), Players (copy), u10 (ref), u4 (copy), build (copy), seatFull (copy)
    if UserInputService.TouchEnabled or not (u5 and (u6 and not (u1.IsOpen() or (u5.Kit.LowGraphics() or (not Players.LocalPlayer.Character or u10()))))) then
        return;
    end;

    if not u4.win then
        local success, result = pcall(build);

        if not success then
            warn("[JBS UI] kit window: " .. tostring(result));
            u4.win = nil;

            return;
        end;
    end;

    u4.warmRun = (u4.warmRun or 0) + 1;
    local warmRun = u4.warmRun;
    local success, result = pcall(seatFull, u4.Shown);

    if not success then
        warn("[JBS UI] kit window: " .. tostring(result));
    end;

    task.delay(1.3, function() -- Line: 1233
        -- upvalues: u4 (ref), warmRun (copy), u1 (ref)
        if u4.warmRun == warmRun and (u4.preview and not u1.IsOpen()) then
            u4.preview.Hold(true);
        end;
    end);
end;

u9 = function() -- Line: 1241
    -- upvalues: UserInputService (copy), u4 (copy), Players (copy), u6 (ref), warmUp (copy)
    if UserInputService.TouchEnabled then
        return;
    end;

    u4.soon = (u4.soon or 0) + 1;
    u4.waiting = true;
    local soon = u4.soon;
    task.delay(12, function() -- Line: 1248
        -- upvalues: u4 (ref), soon (copy), Players (ref), u6 (ref), warmUp (ref)
        local os_clock_ret = os.clock();

        while u4.soon == soon do
            local Character = Players.LocalPlayer.Character;
            local Settings = u6.Settings;
            local v192;

            if Character == nil or (Character:GetAttribute("JBS_ClubBody") == nil or u6.State.Profile == nil) then
                v192 = false;
            else
                v192 = (Settings == nil or Settings.IsLoaded == nil) and true or Settings.IsLoaded();
            end;

            if v192 or os.clock() - os_clock_ret >= 30 then
                break;
            end;

            task.wait(1);
        end;

        if u4.soon == soon then
            u4.waiting = false;
            warmUp();
        end;
    end);
end;

u8 = function() -- Line: 1263
    -- upvalues: Players (copy), u6 (ref), u4 (copy), u9 (ref), u1 (copy), u10 (ref), wearBought (copy), u5 (ref), showPart (copy)
    local LocalPlayer = Players.LocalPlayer;
    local State = u6.State;

    local function reloaded() -- Line: 1266
        -- upvalues: u4 (ref), u9 (ref)
        local v193 = u4;
        v193.gen = v193.gen + 1;
        u9();
    end;

    LocalPlayer.CharacterAppearanceLoaded:Connect(reloaded);
    LocalPlayer:GetAttributeChangedSignal("JBS_BodyApplied"):Connect(reloaded);

    local function check() -- Line: 1272
        -- upvalues: u4 (ref), u1 (ref), u10 (ref), u9 (ref)
        if u4.preview and (u4.preview.DevState().Model and not (u4.waiting or (u1.IsOpen() or u10()))) then
            u9();
        end;
    end;

    State.ProfileChanged:Connect(check);
    State.ProfileChanged:Connect(wearBought);
    State.SessionChanged:Connect(check);

    local function graphics() -- Line: 1280
        -- upvalues: u5 (ref), u1 (ref), showPart (ref), u4 (ref), u10 (ref), u9 (ref)
        if not u5 then
            return;
        end;

        if u1.IsOpen() then
            showPart(u4.part);

            return;
        end;

        if u5.Kit.LowGraphics() then
            if u4.preview then
                u4.preview.SetActive(false);
            end;
        elseif not (u4.waiting or u10()) then
            u9();
        end;
    end;

    local Settings = u6.Settings;

    if Settings and Settings.Changed then
        Settings.Changed:Connect(function(p194, p195) -- Line: 1295
            -- upvalues: graphics (copy)
            if type(p195) ~= "table" or (p195.AudienceEffects or (p195.ReducedEffects or p195.LowDetail)) then
                graphics();
            end;
        end);
    end;

    pcall(function() -- Line: 1302
        -- upvalues: graphics (copy)
        UserSettings():GetService("UserGameSettings"):GetPropertyChangedSignal("SavedQualityLevel"):Connect(graphics);
    end);
    u9();
end;

function u1.Open(u196, p197, u198, u199, u200, u201) -- Line: 1309
    -- upvalues: u1 (copy), u4 (copy), build (copy), openIn (copy), fill (copy)
    u1.Attach(u196, p197);

    if not u4.win then
        local success, result = pcall(build);

        if not success then
            warn("[JBS UI] kit window: " .. tostring(result));
            u4.win = nil;

            return false;
        end;
    end;

    local success, result = pcall(function() -- Line: 1319
        -- upvalues: u4 (ref), u199 (copy), u198 (copy), u200 (copy), openIn (ref), u201 (copy), fill (ref), u196 (copy)
        if u4.api and (u4.api ~= u199 and (u4.api and (u4.api.lock and u4.locked ~= false))) then
            u4.locked = false;
            local success, result = pcall(u4.api.lock, false);

            if not success then
                warn("[JBS UI] kit window: " .. tostring(result));
            end;
        end;

        if u4.Kit ~= u198 then
            if u4.suit then
                u4.suit.Clear();
            end;

            if u4.set then
                u4.set.Clear();
            end;

            u4.made = {};
        end;

        u4.Kit = u198;
        u4.api = u199;
        u4.owner = u200;
        u4.Shown = openIn(u198, u201);
        u4.part = "Full";
        u4.tries = {};
        fill(u4.Shown);

        if u4.win.Frame.Visible and not table.find(u196.Stack, u4.win) then
            u4.win.Frame.Visible = false;
        end;

        u4.win.Open();

        if u4.win.IsOpen() then
            u4.win.Relayout();
        end;
    end);

    if not success then
        warn("[JBS UI] kit window: " .. tostring(result));
    end;

    return u1.IsOpen();
end;

function u1.Close(p202) -- Line: 1355
    -- upvalues: u1 (copy), u4 (copy)
    if u1.IsOpen() and (p202 == nil or u4.owner == p202) then
        u4.win.Close(true);
    end;
end;

function u1.DevState() -- Line: 1362
    -- upvalues: u4 (copy), u1 (copy), u5 (ref), u7 (copy), UserInputService (copy), u6 (ref), u10 (ref)
    local u203 = nil;

    if u4.block then
        pcall(function() -- Line: 1365
            -- upvalues: u203 (ref), u4 (ref)
            u203 = u4.block.InputSink.Name;
        end);
    end;

    local v204 = {
        Made = u4.win ~= nil,
        Open = u1.IsOpen()
    };
    v204.Kit = u4.Kit and u4.Kit.Key;
    v204.Color = u4.Shown and u4.Shown.Color;
    v204.ColorsAs = u4.colors and u4.colors.Mode;
    v204.Part = u4.part;
    v204.PartIndex = u4.index;
    v204.Parts = table.clone(u4.parts);
    v204.Caption = u4.cap and u4.cap.Text;
    v204.Count = u4.count and u4.count.Text;
    v204.Rows = u4.nRows;
    v204.Buy = u4.buy and u4.buy.Label.Text;
    local v205;

    if u4.gift == nil then
        v205 = false;
    else
        v205 = u4.gift.Visible;
    end;

    v204.Gift = v205;
    local v206;

    if u4.buy == nil then
        v206 = false;
    else
        v206 = u4.buy:GetAttribute("Disabled") == true;
    end;

    v204.BuyDisabled = v206;
    v204.Note = u4.note and (u4.note.Visible and u4.note.Text) or nil;
    local v207;

    if u4.block then
        local v208 = {
            Visible = u4.block.Visible,
            ZIndex = u4.block.ZIndex,
            WindowZ = u4.win.Frame.ZIndex,
            Sink = u203,
            Size = tostring(u4.block.AbsoluteSize)
        };
        v208.Closing = u4.block.Visible and not u4.open;
        v208.FrameVisible = u4.win.Frame.Visible;
        local v209;

        if u5 == nil then
            v209 = false;
        else
            v209 = table.find(u5.Stack, u4.win) ~= nil;
        end;

        v208.InStack = v209;
        v207 = v208 or nil;
    else
        v207 = nil;
    end;

    v204.Backdrop = v207;
    v204.PageLocked = u4.locked == true;
    v204.PadCycle = u4.padBound == true;
    v204.Sweeping = u4.turner ~= nil;
    v204.Covering = u4.told == true;
    v204.Listeners = #u7;
    v204.Full = u4.preview and u4.preview.DevState() or nil;
    v204.Suit = u4.suit and u4.suit.DevState() or nil;
    v204.Set = u4.set and u4.set.DevState() or nil;
    v204.Finish = u4.horn and ({
        Inst = u4.horn.Inst,
        Live = u4.horn.Live == true,
        Spin = u4.horn.SpinConn ~= nil
    } or nil) or nil;
    v204.Title = u4.plate and u4.plate.Title or nil;
    local v210;

    if u4.emblem == nil then
        v210 = false;
    else
        v210 = u4.emblem.Visible;
    end;

    v204.Emblem = v210;
    v204.Keeps = not UserInputService.TouchEnabled;
    local v211;

    if u5 == nil or u6 == nil then
        v211 = false;
    else
        v211 = u10();
    end;

    v204.Current = v211;
    v204.Gen = u4.gen;
    v204.MadeGen = u4.madeGen;
    v204.Waiting = u4.waiting == true;
    v204.Tries = table.clone(u4.tries);

    return v204;
end;

return u1;