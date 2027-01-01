local base = "JBS_dump"
makefolder(base)
makefolder(base .. "/data")

local function jsonEncode(root)
    local seen = {}
    local out = {}
    local function enc(v, depth)
        local t = type(v)
        if t == "nil" then out[#out + 1] = "null"
        elseif t == "boolean" then out[#out + 1] = v and "true" or "false"
        elseif t == "number" then
            if v ~= v or v == math.huge or v == -math.huge then out[#out + 1] = "null" else out[#out + 1] = tostring(v) end
        elseif t == "string" then
            out[#out + 1] = string.format("%q", v):gsub("\\\n", "\\n")
        elseif t == "table" then
            if depth > 14 then out[#out + 1] = "\"<depth>\"" return end
            if seen[v] then out[#out + 1] = "\"<cycle>\"" return end
            seen[v] = true
            local n = #v
            local isArray = n > 0
            if isArray then
                for k in pairs(v) do
                    if type(k) ~= "number" or k < 1 or k > n or k ~= math.floor(k) then isArray = false break end
                end
            else
                local has = false
                for _ in pairs(v) do has = true break end
                isArray = not has
            end
            if isArray then
                out[#out + 1] = "["
                for i = 1, n do
                    if i > 1 then out[#out + 1] = "," end
                    enc(v[i], depth + 1)
                end
                out[#out + 1] = "]"
            else
                local keys = {}
                for k in pairs(v) do
                    local tk = type(k)
                    if tk == "string" or tk == "number" then keys[#keys + 1] = k end
                end
                table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
                out[#out + 1] = "{"
                local first = true
                for _, k in ipairs(keys) do
                    local val = v[k]
                    local tv = type(val)
                    if tv ~= "function" and tv ~= "thread" then
                        if not first then out[#out + 1] = "," end
                        first = false
                        out[#out + 1] = string.format("%q", tostring(k)) .. ":"
                        enc(val, depth + 1)
                    end
                end
                out[#out + 1] = "}"
            end
            seen[v] = nil
        else
            out[#out + 1] = string.format("%q", tostring(v))
        end
    end
    enc(root, 0)
    return table.concat(out)
end

local rs = game:GetService("ReplicatedStorage")
local jbs = rs:FindFirstChild("JBS")
if not jbs then print("NO_JBS") return end
local shared = jbs:FindFirstChild("Shared")
if not shared then print("NO_SHARED") return end

local okCount, failCount = 0, 0
local index = {}

local function save(name, tbl)
    local ok, txt = pcall(jsonEncode, tbl)
    if not ok then
        failCount += 1
        index[#index + 1] = "ENCFAIL\t" .. name .. "\t" .. tostring(txt)
        return
    end
    local file = base .. "/data/" .. name .. ".json"
    local wok, werr = pcall(writefile, file, txt)
    if wok then
        okCount += 1
        index[#index + 1] = "OK\t" .. name .. "\t" .. #txt
    else
        failCount += 1
        index[#index + 1] = "WFAIL\t" .. name .. "\t" .. tostring(werr)
    end
end

for _, mod in ipairs(shared:GetChildren()) do
    if mod:IsA("ModuleScript") and mod.Name ~= "SongData" then
        local ok, res = pcall(require, mod)
        if ok and type(res) == "table" then
            save("Shared_" .. mod.Name, res)
        else
            failCount += 1
            index[#index + 1] = "REQFAIL\t" .. mod.Name .. "\t" .. tostring(res)
        end
    end
end

local songData = shared:FindFirstChild("SongData")
local songNames = {}
if songData then
    makefolder(base .. "/data/SongData")
    for _, mod in ipairs(songData:GetChildren()) do
        if mod:IsA("ModuleScript") then
            local ok, res = pcall(require, mod)
            if ok and type(res) == "table" then
                songNames[#songNames + 1] = mod.Name
                save("SongData/" .. mod.Name, res)
            else
                failCount += 1
                index[#index + 1] = "REQFAIL\tSongData/" .. mod.Name .. "\t" .. tostring(res)
            end
        end
    end
end
save("SongData_Index", songNames)

local songsMod = shared:FindFirstChild("Songs")
if songsMod then
    local ok, res = pcall(require, songsMod)
    if ok and type(res) == "table" then
        for k, fn in pairs(res) do
            if type(fn) == "function" then
                local ok2, val = pcall(fn)
                if ok2 and type(val) == "table" then save("Songs_call_" .. tostring(k), val) end
            end
        end
    end
end

local tree = {}
local function walk(inst, depth)
    if depth > 3 then return end
    for _, c in ipairs(inst:GetChildren()) do
        if not (c.Name == "SongData" and depth >= 0) then
            tree[#tree + 1] = string.rep("  ", depth) .. c.Name .. " [" .. c.ClassName .. "]"
            walk(c, depth + 1)
        end
    end
end
walk(jbs, 0)
local plr = game:GetService("Players").LocalPlayer
if plr then
    tree[#tree + 1] = "== JBSClient =="
    walk(plr.PlayerScripts, 0)
end
writefile(base .. "/tree.txt", table.concat(tree, "\n"))

index[#index + 1] = "SUMMARY\tok=" .. okCount .. "\tfail=" .. failCount
writefile(base .. "/data_index.tsv", table.concat(index, "\n"))
print("DATA_DONE", okCount, failCount)
