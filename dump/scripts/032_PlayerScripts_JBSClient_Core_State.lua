-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Net = require(Shared.Net);
local Signal = require(Shared.Signal);
local Chairs = require(Shared.Chairs);
local MidSongJoin = require(Shared.MidSongJoin);
local LocalPlayer = Players.LocalPlayer;
local u1 = {
    Current = nil,
    Profile = nil,
    Passes = {},
    Changed = Signal.new(),
    PhaseChanged = Signal.new(),
    SessionChanged = Signal.new(),
    ProfileChanged = Signal.new(),
    PassesChanged = Signal.new(),
    Notified = Signal.new(),
    ResultsReceived = Signal.new(),
    LastResults = nil
};

local function uid() -- Line: 45
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer.UserId;
end;

function u1.Phase() -- Line: 49
    -- upvalues: u1 (copy)
    return u1.Current and u1.Current.Phase or "Idle";
end;

function u1.TimeLeft() -- Line: 53
    -- upvalues: u1 (copy)
    local v2 = u1.Current and u1.Current.EndsAt;

    if type(v2) ~= "number" then
        return 0;
    end;

    local v3 = v2 - workspace:GetServerTimeNow();

    return math.max(0, v3);
end;

local table_freeze_ret = table.freeze({
    Roster = table.freeze({}),
    Next = table.freeze({}),
    Practice = table.freeze({})
});

local function band(p4) -- Line: 63
    -- upvalues: table_freeze_ret (copy)
    if p4 then
        p4 = p4.Band;
    end;

    if type(p4) == "table" then
        return p4;
    end;

    return table_freeze_ret;
end;

function u1.Session() -- Line: 71
    -- upvalues: u1 (copy)
    return u1.Current and u1.Current.Session;
end;

function u1.MyChair() -- Line: 76
    -- upvalues: u1 (copy), table_freeze_ret (copy), LocalPlayer (copy)
    local Current = u1.Current;

    if not Current then
        return nil;
    end;

    if Current then
        Current = Current.Band;
    end;

    if type(Current) ~= "table" then
        Current = table_freeze_ret;
    end;

    for i, v in Current.Roster or {} do
        if v.UserId == LocalPlayer.UserId then
            return i, v;
        end;
    end;

    return nil;
end;

function u1.MyNext() -- Line: 90
    -- upvalues: u1 (copy), table_freeze_ret (copy), LocalPlayer (copy)
    local Current = u1.Current;

    if not Current then
        return nil;
    end;

    if Current then
        Current = Current.Band;
    end;

    if type(Current) ~= "table" then
        Current = table_freeze_ret;
    end;

    for i, v in Current.Next or {} do
        if v.UserId == LocalPlayer.UserId then
            return i, v.How;
        end;
    end;

    return nil;
end;

function u1.EncoreOn() -- Line: 104
    -- upvalues: u1 (copy), table_freeze_ret (copy)
    local Current = u1.Current;

    if not Current then
        return false;
    end;

    local Session = Current.Session;
    local v5;

    if Current.Encore == nil then
        v5 = true;
        local v6;

        if Current then
            v6 = Current.Band;
        else
            v6 = Current;
        end;

        if type(v6) ~= "table" then
            v6 = table_freeze_ret;
        end;

        if v6.Encore == nil then
            v5 = type(Session) == "table" and Session.Featured ~= nil and true or (Current.Phase == "EncoreIntro" and true or Current.Phase == "EncoreOutro");
        end;
    else
        v5 = true;
    end;

    return v5;
end;

function u1.SavedSeats() -- Line: 115
    -- upvalues: u1 (copy), table_freeze_ret (copy)
    local Current = u1.Current;

    if Current then
        Current = Current.Band;
    end;

    if type(Current) ~= "table" then
        Current = table_freeze_ret;
    end;

    local Encore = Current.Encore;

    if type(Encore) == "table" and type(Encore.Saved) == "table" then
        return Encore.Saved;
    end;

    return nil;
end;

function u1.MySavedChair() -- Line: 121
    -- upvalues: u1 (copy), LocalPlayer (copy)
    for i, v in u1.SavedSeats() or {} do
        if type(v) == "table" and v.UserId == LocalPlayer.UserId then
            return i, v;
        end;
    end;

    return nil;
end;

function u1.AmFeatured() -- Line: 133
    -- upvalues: u1 (copy), table_freeze_ret (copy), LocalPlayer (copy)
    local Current = u1.Current;
    local v7;

    if Current then
        v7 = Current.Session;
    else
        v7 = Current;
    end;

    local v8 = type(v7) == "table" and v7.Featured;

    if v8 then
        Current = v8;
    else
        local v9;

        if Current then
            v9 = Current.Band;
        else
            v9 = Current;
        end;

        if type(v9) ~= "table" then
            v9 = table_freeze_ret;
        end;

        local Encore = v9.Encore;

        if Encore then
            Current = Encore;
        elseif Current then
            Current = Current.Encore;
        end;
    end;

    if type(Current) ~= "table" then
        return false;
    end;

    local Partner = Current.Partner;
    local v10;

    if Current.UserId == LocalPlayer.UserId or type(Partner) == "table" and Partner.UserId == LocalPlayer.UserId then
        v10 = true;
    elseif Current.PartnerUserId == nil then
        v10 = false;
    else
        v10 = Current.PartnerUserId == LocalPlayer.UserId;
    end;

    return v10;
end;

function u1.DuetOn() -- Line: 146
    -- upvalues: u1 (copy), table_freeze_ret (copy)
    local Current = u1.Current;

    if not Current then
        return false;
    end;

    local Encore = Current.Encore;
    local Session = Current.Session;

    if Current then
        Current = Current.Band;
    end;

    if type(Current) ~= "table" then
        Current = table_freeze_ret;
    end;

    local Encore2 = Current.Encore;
    local v11;

    if type(Session) == "table" then
        v11 = Session.Featured or nil;
    else
        v11 = nil;
    end;

    local v12;

    if type(Encore) == "table" and (Encore.Kind == "Duet" or type(Encore.Partner) == "table") or type(v11) == "table" and type(v11.Partner) == "table" then
        v12 = true;
    elseif type(Encore2) == "table" then
        v12 = Encore2.PartnerChair ~= nil;
    else
        v12 = false;
    end;

    return v12;
end;

function u1.FeaturedPartner() -- Line: 160
    -- upvalues: u1 (copy), LocalPlayer (copy), table_freeze_ret (copy)
    local Current = u1.Current;

    if not Current then
        return nil;
    end;

    local UserId = LocalPlayer.UserId;

    local function from(p13) -- Line: 166
        -- upvalues: UserId (copy)
        if type(p13) ~= "table" or type(p13.Partner) ~= "table" then
            return nil;
        end;

        if p13.UserId == UserId then
            return p13.Partner;
        end;

        return p13.Partner.UserId == UserId and {
            UserId = p13.UserId,
            Name = p13.Name,
            Chair = p13.Chair,
            Instrument = p13.Instrument,
            Difficulty = p13.Difficulty
        } or nil;
    end;

    local Session = Current.Session;
    local v14;

    if type(Session) == "table" then
        v14 = Session.Featured or nil;
    else
        v14 = nil;
    end;

    local v15 = from(v14) or from(Current.Encore);

    if v15 then
        return v15;
    end;

    if Current then
        Current = Current.Band;
    end;

    if type(Current) ~= "table" then
        Current = table_freeze_ret;
    end;

    local Encore = Current.Encore;

    if type(Encore) == "table" and Encore.PartnerUserId ~= nil then
        if Encore.UserId == UserId then
            return {
                UserId = Encore.PartnerUserId,
                Chair = Encore.PartnerChair
            };
        end;

        if Encore.PartnerUserId == UserId then
            return {
                UserId = Encore.UserId,
                Chair = Encore.Chair
            };
        end;
    end;

    return nil;
end;

function u1.MyState() -- Line: 194
    -- upvalues: u1 (copy), table_freeze_ret (copy), LocalPlayer (copy)
    local v16, v17 = u1.MyChair();

    if v16 then
        return v17.LeaveAfter and "Returning" or "Active";
    end;

    if u1.MySavedChair() then
        return "Saved";
    end;

    if u1.MyNext() then
        return "Queued";
    end;

    local Current = u1.Current;

    if Current then
        if Current then
            Current = Current.Band;
        end;

        if type(Current) ~= "table" then
            Current = table_freeze_ret;
        end;

        if (Current.Practice or {})[tostring(LocalPlayer.UserId)] then
            return "Practice";
        end;
    end;

    return "Audience";
end;

function u1.CanJoinNow(p18) -- Line: 217
    -- upvalues: u1 (copy), table_freeze_ret (copy), LocalPlayer (copy), Chairs (copy), MidSongJoin (copy)
    local Current = u1.Current;

    if not (Current and (type(p18) == "string" and not (u1.MyChair() or u1.EncoreOn()))) then
        return false;
    end;

    local v19;

    if Current then
        v19 = Current.Band;
    else
        v19 = Current;
    end;

    if type(v19) ~= "table" then
        v19 = table_freeze_ret;
    end;

    if (v19.Roster or {})[p18] then
        return false;
    end;

    local v20 = (v19.Next or {})[p18];

    if v20 and v20.UserId ~= LocalPlayer.UserId then
        return false;
    end;

    local Phase = Current.Phase;
    local Session = Current.Session;

    if not Chairs.CanJoinNow(Phase) then
        return false;
    end;

    if Phase == "Performing" and (type(Session) == "table" and (type(Session.StartTime) == "number" and type(Session.EndTime) == "number")) then
        return true, MidSongJoin.Open(workspace:GetServerTimeNow() - Session.StartTime, Session.EndTime - Session.StartTime, nil);
    end;

    return true, false;
end;

function u1.SectionCounts(p21) -- Line: 242
    -- upvalues: u1 (copy), table_freeze_ret (copy), Chairs (copy)
    local Current = u1.Current;
    local v22;

    if p21 == "Next" then
        v22 = u1.SavedSeats();

        if not v22 then
            if Current then
                Current = Current.Band;
            end;

            if type(Current) ~= "table" then
                Current = table_freeze_ret;
            end;

            v22 = Current.Next;
        end;
    else
        if Current then
            Current = Current.Band;
        end;

        if type(Current) ~= "table" then
            Current = table_freeze_ret;
        end;

        v22 = Current.Roster;
    end;

    local v23 = {};
    local v24 = v22 or {};
    local v25 = 0;

    for _, v in Chairs.Sections do
        v23[v.Id] = 0;
    end;

    for i in v24 do
        local v26 = Chairs.ById[i];

        if v26 then
            local Section = v26.Section;
            v23[Section] = v23[Section] + 1;
            v25 = v25 + 1;
        end;
    end;

    return v23, v25;
end;

function u1.HasPass(p27) -- Line: 259
    -- upvalues: u1 (copy)
    return u1.Passes[p27] == true;
end;

u1.MyBallotVote = nil;

function u1.MyVote() -- Line: 266
    -- upvalues: u1 (copy), LocalPlayer (copy)
    local v28 = u1.Current and u1.Current.Ballot;

    if not v28 then
        return nil;
    end;

    if type(v28.Votes) == "table" then
        return v28.Votes[tostring(LocalPlayer.UserId)];
    end;

    local MyBallotVote = u1.MyBallotVote;

    if MyBallotVote and MyBallotVote.Ballot == v28.Id then
        return MyBallotVote.Index;
    end;

    return nil;
end;

local u29 = {};
local u30 = false;
local u31 = nil;
local u32 = (-1 / 0);
local u33 = false;

local function complete(p34) -- Line: 296
    local v35;

    if type(p34.Phase) == "string" then
        v35 = type(p34.EndsAt) == "number";
    else
        v35 = false;
    end;

    if type(p34.Band) == "table" then
        if p34.Band.Placeholder then
            v35 = false;
        end;

        return v35;
    end;

    p34.Band = {
        Placeholder = true,
        Roster = {},
        Next = {},
        Practice = {}
    };

    return false;
end;

local function publish(p36, p37) -- Line: 307
    -- upvalues: u33 (ref), complete (copy), u1 (copy), u32 (ref), u31 (ref)
    u33 = not complete(p36);
    u1.Current = p36;

    if u33 and os.clock() - u32 >= 5 then
        u32 = os.clock();
        task.defer(u31);
    end;

    u1.Changed:Fire(p36, p37);
    local v38;

    if p37 then
        v38 = p37.Phase;
    else
        v38 = p37;
    end;

    if p36.Phase ~= v38 then
        u1.PhaseChanged:Fire(p36.Phase, v38, p36);
    end;

    if (p37 and p37.Session and p37.Session.Id) ~= (p36.Session and p36.Session.Id) then
        u1.SessionChanged:Fire(p36.Session);
    end;
end;

local function drainPending() -- Line: 326
    -- upvalues: u1 (copy), u29 (copy), publish (copy), Net (copy)
    local v39 = true;

    while v39 and (u1.Current and #u29 > 0) do
        v39 = false;

        for i = #u29, 1, -1 do
            local Current = u1.Current;
            local v40 = u29[i];
            local v41;

            if v40.V <= (Current.V or 0) then
                table.remove(u29, i);
                v41 = i;
            elseif v40.Base == Current.V then
                table.remove(u29, i);
                publish(Net.MergeState(Current, v40), Current);
                v41 = i;
                v39 = true;
            else
                v41 = i;
            end;
        end;
    end;
end;

local function stale(p42, p43, p44) -- Line: 347
    -- upvalues: u33 (ref)
    if not (p43 and (type(p42.V) == "number" and (type(p43.V) == "number" and p42.V <= p43.V))) then
        return false;
    end;

    if p42.V == p43.V then
        return not u33;
    end;

    if not p44 then
        return true;
    end;

    return not u33 and p43.V - p42.V <= 2;
end;

local function applyFull(p45, p46) -- Line: 362
    -- upvalues: u1 (copy), stale (copy), u29 (copy), publish (copy), drainPending (copy)
    local Current = u1.Current;

    if stale(p45, Current, p46) then
        return;
    end;

    if p46 and type(p45.V) == "number" then
        for i = #u29, 1, -1 do
            local v47;

            if u29[i].V <= p45.V then
                table.remove(u29, i);
                v47 = i;
            else
                v47 = i;
            end;
        end;
    end;

    p45.Full = nil;
    publish(p45, Current);
    drainPending();
end;

u31 = function() -- Line: 380, Name: requestFull
    -- upvalues: u30 (ref), Net (copy), applyFull (copy)
    if u30 then
        return;
    end;

    u30 = true;
    task.spawn(function() -- Line: 385
        -- upvalues: Net (ref), u30 (ref), applyFull (ref)
        for i = 1, 5 do
            local success, result = pcall(function() -- Line: 387
                -- upvalues: Net (ref)
                return Net.Function("Action"):InvokeServer({
                    action = "GetState"
                });
            end);

            if success and (type(result) == "table" and (result.ok and type(result.data) == "table")) then
                u30 = false;
                applyFull(result.data, true);

                return;
            end;

            task.wait(i * 1.5);
            local _ = i;
        end;

        u30 = false;
    end);
end;

local function applyDelta(p48) -- Line: 401
    -- upvalues: u1 (copy), u31 (ref), u29 (copy), publish (copy), Net (copy), drainPending (copy)
    local Current = u1.Current;

    if Current and (type(Current.V) == "number" and p48.V <= Current.V) then
        if p48.V < Current.V - 1 then
            u31();
        end;

        return;
    end;

    if Current and p48.Base == Current.V then
        publish(Net.MergeState(Current, p48), Current);
        drainPending();

        return;
    end;

    if #u29 >= 32 then
        table.remove(u29, 1);
    end;

    table.insert(u29, p48);
    u31();
end;

function u1.Start() -- Line: 423
    -- upvalues: Net (copy), u1 (copy), u33 (ref), publish (copy), drainPending (copy), applyDelta (copy), u31 (ref)
    Net.Event("State").OnClientEvent:Connect(function(p49) -- Line: 424
        -- upvalues: u1 (ref), u33 (ref), publish (ref), drainPending (ref), applyDelta (ref)
        if type(p49) ~= "table" then
            return;
        end;

        if not (p49.Full or (p49.D == nil or type(p49.V) ~= "number")) then
            applyDelta(p49);

            return;
        end;

        local Current = u1.Current;
        local v50;

        if Current and (type(p49.V) == "number" and (type(Current.V) == "number" and p49.V <= Current.V)) then
            v50 = p49.V ~= Current.V and true or not u33;
        else
            v50 = false;
        end;

        if v50 then
            return;
        end;

        p49.Full = nil;
        publish(p49, Current);
        drainPending();
    end);
    Net.Event("Profile").OnClientEvent:Connect(function(p51) -- Line: 434
        -- upvalues: u1 (ref)
        u1.Profile = p51;
        u1.ProfileChanged:Fire(p51);
    end);
    Net.Event("Notify").OnClientEvent:Connect(function(p52) -- Line: 438
        -- upvalues: u1 (ref)
        if type(p52) ~= "table" then
            return;
        end;

        if p52.Kind == "Passes" then
            u1.Passes = {};

            for _, v in p52.Passes do
                u1.Passes[v] = true;
            end;

            u1.PassesChanged:Fire(u1.Passes);

            return;
        end;

        if p52.Kind ~= "MyVote" then
            u1.Notified:Fire(p52);

            return;
        end;

        u1.MyBallotVote = {
            Ballot = p52.Ballot,
            Index = p52.Index
        };

        if u1.Current then
            u1.Changed:Fire(u1.Current, u1.Current);
        end;
    end);
    Net.Event("Results").OnClientEvent:Connect(function(p53) -- Line: 460
        -- upvalues: u1 (ref)
        u1.LastResults = p53;
        u1.ResultsReceived:Fire(p53);
    end);

    if not u1.Current then
        u31();
    end;
end;

return u1;