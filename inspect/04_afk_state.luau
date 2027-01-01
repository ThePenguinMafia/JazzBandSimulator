local api = getgenv().__AntiAfk
if not api then print("AFK not loaded") return end
local s = api.state
print("AFK_STATE", "nudges=" .. tostring(s.nudges), "idleHits=" .. tostring(s.idleHits), "lastMethod=" .. tostring(s.lastMethod), "lastNudgeAgo=" .. string.format("%.1f", os.clock() - s.lastNudge), "verbose=" .. tostring(api.config.verbose))
local plr = game:GetService("Players").LocalPlayer
print("PLAYER", plr and plr.Name, "PLACE", game.PlaceId, "PARENT", plr and plr.Parent and "in game" or "none")
