-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Config = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("Config"));
local success, result = pcall(function() -- Line: 18
    -- upvalues: GuiService (copy)
    return GuiService:IsTenFootInterface();
end);
local v1 = {};

if success then
    success = result == true;
end;

v1.Console = success;
local TouchEnabled = UserInputService.TouchEnabled;

if TouchEnabled then
    TouchEnabled = not (UserInputService.KeyboardEnabled and UserInputService.MouseEnabled);
end;

v1.Touch = TouchEnabled;
v1.PC = not v1.Touch and not v1.Console;
v1.Lean = (v1.Touch or v1.Console) and Config.PhoneProfile ~= false;

return v1;