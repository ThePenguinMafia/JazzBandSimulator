-- Decompiled with Potassium's decompiler.

local SoundService = game:GetService("SoundService");
local Folder = Instance.new("Folder");
Folder.Name = "JBS_FirstSounds";
Folder.Parent = SoundService;
local os_clock_ret = os.clock();

local function engineOn() -- Line: 20
    -- upvalues: SoundService (copy)
    local JBS_Audio = SoundService:FindFirstChild("JBS_Audio");
    local v1;

    if JBS_Audio == nil then
        v1 = false;
    else
        v1 = JBS_Audio:GetAttribute("Loading") == true;
    end;

    return v1;
end;

local v2 = {};

while os.clock() - os_clock_ret < 60 do
    local JBS_Audio = SoundService:FindFirstChild("JBS_Audio");
    local v3;

    if JBS_Audio == nil then
        v3 = false;
    else
        v3 = JBS_Audio:GetAttribute("Loading") == true;
    end;

    if v3 then
        break;
    end;

    local Attribute = script:GetAttribute("Sounds");
    local v4 = 0;

    for _, v in v2 do
        v4 = v4 + (v.IsReady and 0 or 1);
    end;

    if type(Attribute) == "string" then
        for i in string.gmatch(Attribute, "%d+") do
            if v4 >= 6 then
                break;
            end;

            if not v2[i] then
                local AudioPlayer = Instance.new("AudioPlayer");
                AudioPlayer.Name = "First";
                AudioPlayer.Asset = "rbxassetid://" .. i;
                AudioPlayer.Parent = Folder;
                v2[i] = AudioPlayer;
                v4 = v4 + 1;
            end;
        end;
    end;

    task.wait(0.1);
end;

task.wait(30);
Folder:Destroy();