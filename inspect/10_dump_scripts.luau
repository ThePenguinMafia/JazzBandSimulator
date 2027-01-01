local base = "JBS_dump"
makefolder(base)
makefolder(base .. "/scripts")

local seen, count, fails = {}, 0, 0
local index = {}
local players = game:GetService("Players")
local plr = players.LocalPlayer

local function safeShort(full)
    local s = full
    s = s:gsub("^ReplicatedStorage%.JBS%.", "Shared.")
    s = s:gsub("^Players%.[^%.]+%.PlayerScripts%.", "PlayerScripts.")
    s = s:gsub("^StarterPlayer%.StarterPlayerScripts%.", "StarterPlayerScripts.")
    s = s:gsub("^StarterPlayer%.StarterCharacterScripts%.", "StarterCharacter.")
    return s
end

local function dump(script)
    if seen[script] then return end
    seen[script] = true
    local full = script:GetFullName()
    if full:find("JBS.Shared.SongData.", 1, true) then return end
    local ok, src = pcall(decompile, script)
    if not ok or type(src) ~= "string" then
        fails += 1
        index[#index + 1] = "FAIL\t" .. script.ClassName .. "\t" .. full .. "\t" .. tostring(src)
        return
    end
    count += 1
    local id = string.format("%03d", count)
    local short = safeShort(full)
    local file = base .. "/scripts/" .. id .. "_" .. short:gsub("[^%w_%-]+", "_"):sub(1, 70) .. ".lua"
    local wok, werr = pcall(writefile, file, src)
    index[#index + 1] = (wok and "OK" or "WFAIL") .. "\t" .. script.ClassName .. "\t" .. full .. "\t" .. #src .. "\t" .. file .. (wok and "" or ("\t" .. tostring(werr)))
    if wok then print("DUMP", id, full, #src) end
end

for _, m in ipairs(getloadedmodules()) do
    if typeof(m) == "Instance" and m:IsA("LuaSourceContainer") then dump(m) end
end
for _, svc in ipairs({ game:GetService("ReplicatedStorage"), game:GetService("StarterPlayer"), game:GetService("StarterGui"), game:GetService("ReplicatedFirst") }) do
    for _, d in ipairs(svc:GetDescendants()) do
        if d:IsA("LuaSourceContainer") then dump(d) end
    end
end
if plr then
    pcall(function()
        for _, d in ipairs(plr.PlayerScripts:GetDescendants()) do
            if d:IsA("LuaSourceContainer") then dump(d) end
        end
    end)
end

writefile(base .. "/scripts_index.tsv", table.concat(index, "\n"))
print("SCRIPTS_DONE", count, "FAILS", fails)
