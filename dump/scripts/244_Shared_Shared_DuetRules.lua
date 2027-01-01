-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Config = require(script_Parent.Config);
local Timing = require(script_Parent.Timing);
local u1 = {};
local v2 = Config.Duet or {};
u1.INVITE_SECONDS = v2.InviteSeconds or 45;
u1.DECLINE_COOLDOWN = v2.DeclineCooldown or 60;
u1.EXPIRE_COOLDOWN = v2.ExpireCooldown or 60;
u1.CANCEL_COOLDOWN = v2.CancelCooldown or 30;
u1.INVITE_LIMIT = v2.InviteLimit or 4;
u1.INVITE_WINDOW = v2.InviteWindow or 60;

function u1.BusyId(p3) -- Line: 28
    if type(p3) == "table" then
        return p3.Loaded == false and "Loading" or (p3.Featured and "Featured" or (p3.Booked and "Stage" or ((p3.InviteOut or p3.InviteIn) and "Invite" or nil)));
    end;

    return nil;
end;

function u1.BusyText(p4: string?, p5: string) -- Line: 45
    if p4 == "Featured" then
        return p5 .. " is on stage right now.";
    end;

    if p4 == "Stage" then
        return p5 .. " has a stage moment coming up.";
    end;

    if p4 == "Invite" then
        return p5 .. " is answering another invite.";
    end;

    if p4 == "Loading" then
        return p5 .. " is still loading.";
    end;

    return nil;
end;

function u1.Free(p6: any, p7: boolean?, p8: boolean?) -- Line: 61
    local v9 = tonumber(p6) or 0;
    local v10 = math.floor(v9) - (p7 and 1 or 0);

    return math.max(0, v10 - (p8 and 1 or 0));
end;

function u1.StepDown(p11: string, p12: function) -- Line: 69
    -- upvalues: Timing (copy), Config (copy)
    local v13 = 0;

    while p12(p11) and (Timing.DifficultyIndex(p11) > 1 and v13 < 10) do
        p11 = Config.Difficulties[Timing.DifficultyIndex(p11) - 1].Id;
        v13 = v13 + 1;
    end;

    return p11;
end;

local function key(p14: number, p15: number) -- Line: 82
    return tostring(p14) .. ">" .. tostring(p15);
end;

local function untilOf(p16) -- Line: 86
    if type(p16) == "number" then
        return p16;
    end;

    if type(p16) == "table" and type(p16.Until) == "number" then
        return p16.Until;
    end;

    return nil;
end;

function u1.CooldownFor(p17: string?) -- Line: 97
    -- upvalues: u1 (copy)
    if p17 == "Declined" then
        return u1.DECLINE_COOLDOWN;
    end;

    if p17 == "Expired" then
        return u1.EXPIRE_COOLDOWN;
    end;

    if p17 == "Cancelled" then
        return u1.CANCEL_COOLDOWN;
    end;

    return nil;
end;

function u1.CooldownLeft(p18: any, p19: number, p20: number, p21: number) -- Line: 109
    local v22;

    if type(p18) == "table" then
        v22 = p18[tostring(p19) .. ">" .. tostring(p20)];
    else
        v22 = nil;
    end;

    local v23;

    if type(v22) == "number" then
        v23 = v22;
    elseif type(v22) == "table" and type(v22.Until) == "number" then
        v23 = v22.Until;
    else
        v23 = nil;
    end;

    if v23 == nil or v23 <= p21 then
        return 0, nil;
    end;

    local v24 = (type(v22) ~= "table" or type(v22.Why) ~= "string") and "Declined" or v22.Why;

    return v23 - p21, v24;
end;

function u1.SetCooldown(p25: any, p26: number, p27: number, p28: number, p29: number?, p30: string?) -- Line: 120
    -- upvalues: u1 (copy)
    local v31 = tostring(p26) .. ">" .. tostring(p27);
    local v32 = p28 + (p29 or (u1.CooldownFor(p30) or u1.DECLINE_COOLDOWN));
    local v33 = p25[v31];

    if type(v33) ~= "number" then
        if type(v33) == "table" and type(v33.Until) == "number" then
            v33 = v33.Until;
        else
            v33 = nil;
        end;
    end;

    if v33 ~= nil and v32 < v33 then
        return;
    end;

    p25[v31] = {
        Until = v32,
        Why = p30 or "Declined"
    };
end;

function u1.TrimCooldowns(p34: any, p35: number) -- Line: 131
    for i, v in p34 do
        local v36;

        if type(v) == "number" then
            v36 = v;
        elseif type(v) == "table" and type(v.Until) == "number" then
            v36 = v.Until;
        else
            v36 = nil;
        end;

        if v36 == nil or v36 <= p35 then
            p34[i] = nil;
        end;
    end;
end;

function u1.CooldownText(p37: string?, p38: string, p39: number) -- Line: 141
    local math_ceil_ret = math.ceil(p39);

    if p37 == "Expired" then
        return string.format("%s didn\'t answer your last invite. Try again in %d s.", p38, math_ceil_ret);
    end;

    if p37 == "Cancelled" then
        return string.format("You took back your invite to %s. Try again in %d s.", p38, math_ceil_ret);
    end;

    return string.format("%s said no a moment ago. Try again in %d s.", p38, math_ceil_ret);
end;

function u1.Recent(p40: any, p41: number, p42: number?) -- Line: 153
    -- upvalues: u1 (copy)
    local v43 = p42 or u1.INVITE_WINDOW;
    local v44 = {};

    for _, v in type(p40) ~= "table" and {} or p40 do
        if type(v) == "number" and p41 - v < v43 then
            table.insert(v44, v);
        end;
    end;

    table.sort(v44);

    return v44;
end;

function u1.NoteInvite(p45: any, p46: number, p47: number?) -- Line: 166
    -- upvalues: u1 (copy)
    local v48 = u1.Recent(p45, p46, p47);
    table.insert(v48, p46);

    return v48;
end;

function u1.RateLeft(p49: any, p50: number, p51: number?, p52: number?) -- Line: 173
    -- upvalues: u1 (copy)
    local math_max_ret = math.max(1, p51 or u1.INVITE_LIMIT);
    local v53 = p52 or u1.INVITE_WINDOW;
    local v54 = u1.Recent(p49, p50, v53);

    return #v54 < math_max_ret and 0 or math.max(0, v54[#v54 - math_max_ret + 1] + v53 - p50);
end;

function u1.CheckSend(p55) -- Line: 191
    -- upvalues: u1 (copy)
    local v56 = tostring(p55.PartnerName or "They");

    if not p55.Song then
        return false, "Pick a song.";
    end;

    if not p55.PartOk then
        return false, "Pick your part.";
    end;

    if not (p55.DifficultyOk and p55.PartnerDifficultyOk) then
        return false, "Pick a difficulty for both of you.";
    end;

    if not p55.SenderLoaded then
        return false, "Your data is still loading.";
    end;

    if p55.PartnerSelf then
        return false, "Pick someone else to duet with.";
    end;

    if not p55.PartnerHere then
        return false, "They left. Pick someone else.";
    end;

    if not p55.PartnerLoaded then
        return false, v56 .. " is still loading.";
    end;

    local SenderBusy = p55.SenderBusy;

    if SenderBusy == "Featured" then
        return false, "Your stage moment is on now. Invite after it.";
    end;

    if SenderBusy == "Stage" then
        return false, "You have a stage moment coming up. Invite after it.";
    end;

    if SenderBusy == "InviteOut" or SenderBusy == "Invite" then
        return false, "Your Duet invite is still waiting for an answer.";
    end;

    if SenderBusy == "InviteIn" then
        return false, "Answer your Duet invite first.";
    end;

    local v57 = u1.BusyText(p55.PartnerBusy, v56);

    if v57 then
        return false, v57;
    end;

    local v58 = tonumber(p55.CooldownLeft) or 0;
    local v59 = tonumber(p55.RateLeft) or 0;

    if v58 > 0 then
        return false, u1.CooldownText(p55.CooldownWhy, v56, v58);
    end;

    if v59 > 0 then
        return false, string.format("You\'ve sent a lot of Duet invites. Try again in %d s.", (math.ceil(v59)));
    end;

    if p55.LineFull then
        return false, "The line is full. Try again after the next stage moment.";
    end;

    return true, nil;
end;

function u1.CheckAccept(p60) -- Line: 238
    local v61 = tostring(p60.SenderName or "They");

    if p60.Expired then
        return false, "Expired", "That invite has run out.";
    end;

    if not p60.SenderHere then
        return false, "Left", v61 .. " left the server.";
    end;

    if not (p60.SenderLoaded and p60.Credit) then
        return false, "Gone", v61 .. "\'s Duet can\'t be used right now.";
    end;

    if not p60.SongOk then
        return false, "Gone", "That song can\'t be played here right now.";
    end;

    if not p60.PartnerLoaded then
        return false, "Busy", "Your data is still loading. Try again in a moment.";
    end;

    if p60.SenderBusy ~= nil then
        return false, "Busy", v61 .. " has another stage moment coming up.";
    end;

    if p60.PartnerBusy ~= nil then
        return false, "Busy", "You have a stage moment coming up already.";
    end;

    if p60.LineFull then
        return false, "Full", "The line is full right now.";
    end;

    return true, nil, nil;
end;

function u1.AnswerText(p62: string, p63: string) -- Line: 262
    if p62 == "Declined" then
        return p63 .. " said no this time. Your Duet is saved: invite someone else in the shop.";
    end;

    if p62 == "Expired" then
        return p63 .. " didn\'t answer. Your Duet is saved.";
    end;

    if p62 == "Left" then
        return p63 .. " left the server. Your Duet is saved.";
    end;

    if p62 == "Busy" then
        return p63 .. " has a stage moment coming up. Your Duet is saved.";
    end;

    return p62 == "Cancelled" and "Invite cancelled. Your Duet is saved." or (p62 == "Full" and "The line is full right now. Your Duet is saved." or (p62 == "Gone" and "That Duet can\'t be played right now. Your Duet is saved." or (p62 ~= "Accepted" and "Your Duet is saved." or p63 .. " said yes!")));
end;

function u1.BookedText(p64: number, p65: boolean?, p66: string, p67: string) -- Line: 285
    if p64 > 1 then
        return string.format("Your Duet with %s is number %d in line: %s.", p66, p64, p67);
    end;

    if p65 then
        return string.format("Your Duet with %s starts now: %s!", p66, p67);
    end;

    return string.format("Your Duet with %s is up next: %s!", p66, p67);
end;

function u1.AtChair(p68, p69) -- Line: 297
    -- upvalues: Config (copy)
    local v70 = (Config.Encore or {}).AtChair or {};
    local v71;

    if type(p68) == "string" and v70[p68] == true then
        v71 = true;
    elseif type(p69) == "string" then
        v71 = v70[p69] == true;
    else
        v71 = false;
    end;

    return v71;
end;

function u1.InviteTail(p72, p73) -- Line: 306
    -- upvalues: u1 (copy)
    return (u1.AtChair(p72, p73) and "Everyone watches you two on stage." or "Everyone watches you two at the microphone.") .. " It\'s free for you.";
end;

function u1.InviteText(p74: string, p75: string, p76: string, p77: string, p78: string, p79: string?, p80: string?) -- Line: 312
    -- upvalues: u1 (copy)
    return string.format("%s invites you to a Duet: %s. You play %s on %s, %s plays %s. %s", p74, p75, p76, p77, p74, p78, u1.InviteTail(p79, p80));
end;

function u1.ResultForm(p81) -- Line: 321
    return type(p81) == "table" and (type(p81.Partner) == "table" and "FeaturedDuet" or "Encore") or nil;
end;

function u1.ThrowChair(p82: any, p83: any, p84: string?) -- Line: 330
    if type(p82) == "table" and (type(p82.Partner) == "table" and (p83 ~= nil and (p83 == p82.Chair or p83 == p82.Partner.Chair))) then
        return p83;
    end;

    return p84;
end;

function u1.Expired(p85: any, p86: number) -- Line: 338
    return (type(p85) ~= "table" or type(p85.Expires) ~= "number") and true or p85.Expires <= p86;
end;

return u1;