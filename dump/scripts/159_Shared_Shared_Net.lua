-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local u1 = {
    FolderName = "JBSRemotes",
    Reliable = { "State", "Notify", "Profile", "Hits", "HitsRelay", "Improv", "ImprovRelay", "SoloNote", "SoloRelay", "Results", "Spotlight" },
    UnreliableNames = { "React", "ReactRelay", "ThrowRelay", "Mistake", "MistakeRelay" },
    Functions = { "Action" },
    Honeypots = { "GiveJazzCash", "AdminSetScore" }
};
local u2 = nil;

function u1.Setup() -- Line: 42
    -- upvalues: RunService (copy), ReplicatedStorage (copy), u1 (copy), u2 (ref)
    local v3 = RunService:IsServer();
    assert(v3, "Net.Setup is server-only");
    local v4 = ReplicatedStorage:FindFirstChild(u1.FolderName);

    if v4 then
        v4:Destroy();
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = u1.FolderName;

    for _, v in u1.Reliable do
        local RemoteEvent = Instance.new("RemoteEvent");
        RemoteEvent.Name = v;
        RemoteEvent.Parent = Folder;
    end;

    for _, v in u1.UnreliableNames do
        local UnreliableRemoteEvent = Instance.new("UnreliableRemoteEvent");
        UnreliableRemoteEvent.Name = v;
        UnreliableRemoteEvent.Parent = Folder;
    end;

    for _, v in u1.Functions do
        local RemoteFunction = Instance.new("RemoteFunction");
        RemoteFunction.Name = v;
        RemoteFunction.Parent = Folder;
    end;

    for _, v in u1.Honeypots do
        local RemoteEvent = Instance.new("RemoteEvent");
        RemoteEvent.Name = v;
        RemoteEvent.Parent = Folder;
    end;

    Folder.Parent = ReplicatedStorage;
    u2 = Folder;

    return Folder;
end;

local function getFolder() -- Line: 75
    -- upvalues: u2 (ref), ReplicatedStorage (copy), u1 (copy)
    if u2 and u2.Parent then
        return u2;
    end;

    u2 = ReplicatedStorage:WaitForChild(u1.FolderName);

    return u2;
end;

function u1.Event(p5: string) -- Line: 83
    -- upvalues: u2 (ref), ReplicatedStorage (copy), u1 (copy)
    local v6;

    if u2 and u2.Parent then
        v6 = u2;
    else
        u2 = ReplicatedStorage:WaitForChild(u1.FolderName);
        v6 = u2;
    end;

    return v6:WaitForChild(p5);
end;

function u1.Unreliable(p7: string) -- Line: 87
    -- upvalues: u2 (ref), ReplicatedStorage (copy), u1 (copy)
    local v8;

    if u2 and u2.Parent then
        v8 = u2;
    else
        u2 = ReplicatedStorage:WaitForChild(u1.FolderName);
        v8 = u2;
    end;

    return v8:WaitForChild(p7);
end;

function u1.Function(p9: string) -- Line: 91
    -- upvalues: u2 (ref), ReplicatedStorage (copy), u1 (copy)
    local v10;

    if u2 and u2.Parent then
        v10 = u2;
    else
        u2 = ReplicatedStorage:WaitForChild(u1.FolderName);
        v10 = u2;
    end;

    return v10:WaitForChild(p9);
end;

local u11 = {};
u1.Check = u11;

function u11.Number(p12: any, p13: number, p14: number) -- Line: 99
    local v15;

    if typeof(p12) == "number" and (p12 == p12 and p13 <= p12) then
        v15 = p12 <= p14;
    else
        v15 = false;
    end;

    return v15;
end;

function u11.Integer(p16: any, p17: number, p18: number) -- Line: 103
    -- upvalues: u11 (copy)
    local v19 = u11.Number(p16, p17, p18) and math.floor(p16) == p16;

    return v19;
end;

function u11.String(p20: any, p21: number) -- Line: 107
    local v22;

    if typeof(p20) == "string" and (#p20 > 0 and #p20 <= p21) then
        v22 = utf8.len(p20) ~= nil;
    else
        v22 = false;
    end;

    return v22;
end;

function u11.OneOf(p23: any, p24: table) -- Line: 111
    local v25;

    if typeof(p23) == "string" and #p23 <= 64 then
        v25 = p24[p23] ~= nil;
    else
        v25 = false;
    end;

    return v25;
end;

function u11.Boolean(p26) -- Line: 115
    return typeof(p26) == "boolean";
end;

function u1.MergeState(p27: table, p28: table) -- Line: 124
    local table_clone_ret = table.clone(p27);

    if type(p28.D) == "table" then
        for i, v in p28.D do
            table_clone_ret[i] = v;
        end;
    end;

    if type(p28.X) == "table" then
        for _, v in p28.X do
            table_clone_ret[v] = nil;
        end;
    end;

    table_clone_ret.V = p28.V;
    table_clone_ret.Full = nil;
    table_clone_ret.Base = nil;
    table_clone_ret.D = nil;
    table_clone_ret.X = nil;

    return table_clone_ret;
end;

local u29 = {};

function u1.Allow(p30: userdata, p31: string, p32: number, p33: number) -- Line: 148
    -- upvalues: u29 (copy)
    local os_clock_ret = os.clock();
    local v34 = u29[p30];

    if not v34 then
        v34 = {};
        u29[p30] = v34;
    end;

    local v35 = v34[p31];

    if not v35 then
        v35 = {
            tokens = p33,
            t = os_clock_ret
        };
        v34[p31] = v35;
    end;

    v35.tokens = math.min(p33, v35.tokens + (os_clock_ret - v35.t) * p32);
    v35.t = os_clock_ret;

    if v35.tokens < 1 then
        return false;
    end;

    v35.tokens = v35.tokens - 1;

    return true;
end;

function u1.Forget(p36: userdata) -- Line: 169
    -- upvalues: u29 (copy)
    u29[p36] = nil;
end;

return u1;