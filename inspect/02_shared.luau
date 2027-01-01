local rs = game:GetService("ReplicatedStorage")
local jbs = rs:FindFirstChild("JBS")
if not jbs then print("NO JBS") return end
local function list(inst, d, out)
    if d > 3 then return end
    for _, c in ipairs(inst:GetChildren()) do
        if c:IsA("ModuleScript") then
            local ok, res = pcall(require, c)
            local desc = type(res)
            if type(res) == "table" then
                local keys = {}
                for k in pairs(res) do keys[#keys + 1] = tostring(k) end
                table.sort(keys)
                desc = "table " .. #keys .. " keys: " .. table.concat(keys, ",", 1, math.min(#keys, 25))
            end
            print(string.rep("  ", d) .. c:GetFullName() .. " => " .. desc .. (ok and "" or (" ERR " .. tostring(res))))
        else
            print(string.rep("  ", d) .. c:GetFullName() .. " [" .. c.ClassName .. "]")
        end
        list(c, d + 1, out)
    end
end
list(jbs, 0, {})
print("LOADED MODULES", #getloadedmodules())
for _, m in ipairs(getloadedmodules()) do
    print("LM", m:GetFullName())
end
