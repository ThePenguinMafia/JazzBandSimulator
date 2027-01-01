-- Decompiled with Potassium's decompiler.

local u1 = {
    Id = 792585862,
    Open = false
};
local u2 = 0;

function u1.IsMember() -- Line: 13
    -- upvalues: u1 (copy)
    local success, result = pcall(function() -- Line: 14
        -- upvalues: u1 (ref)
        return game:GetService("Players").LocalPlayer:IsInGroupAsync(u1.Id);
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

function u1.Prompt() -- Line: 22
    -- upvalues: u1 (copy), u2 (ref)
    if u1.Open then
        return nil, "Open";
    end;

    u1.Open = true;
    u2 = u2 + 1;
    local u3 = u2;
    task.delay(60, function() -- Line: 29
        -- upvalues: u2 (ref), u3 (copy), u1 (ref)
        if u2 == u3 then
            u1.Open = false;
        end;
    end);
    local success, result = pcall(function() -- Line: 34
        -- upvalues: u1 (ref)
        return game:GetService("GroupService"):PromptJoinAsync(u1.Id);
    end);

    if u2 == u3 then
        u1.Open = false;
    end;

    if not success then
        return nil, tostring(result);
    end;

    local v4;

    if typeof(result) == "EnumItem" then
        v4 = result.Name;
    else
        v4 = tostring(result);
    end;

    return v4, nil;
end;

function u1.Words(p5: string?, p6: string?) -- Line: 47
    if p5 == "Joined" then
        return "Welcome to the community!", "Success";
    end;

    if p5 == "JoinRequestPending" then
        return "Your request to join was sent.", "Success";
    end;

    if p5 == "AlreadyMember" then
        return "You\'re already in our community. Thank you!", "Info";
    end;

    if p5 == nil and p6 ~= "Open" then
        return "Roblox couldn\'t open the join window. Try again later.", "Error";
    end;

    return nil, nil;
end;

return u1;