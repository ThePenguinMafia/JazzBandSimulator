local function walk(inst, depth, out)
    if depth > 3 then return end
    for _, c in ipairs(inst:GetChildren()) do
        local ok, src = pcall(function() return c:IsA("LuaSourceContainer") and #c.Source or -1 end)
        out[#out + 1] = string.rep("  ", depth) .. c.Name .. " [" .. c.ClassName .. "]" .. (ok and src >= 0 and (" src=" .. src) or "")
        walk(c, depth + 1, out)
    end
end
for _, name in ipairs({ "ReplicatedStorage", "ReplicatedFirst", "StarterPlayer", "Workspace", "ServerStorage", "ServerScriptService", "StarterGui", "Lighting", "SoundService" }) do
    local ok, svc = pcall(game.GetService, game, name)
    if ok and svc then
        print("== " .. name .. " (" .. #svc:GetChildren() .. ") ==")
        local out = {}
        walk(svc, 1, out)
        print(table.concat(out, "\n"))
    else
        print("== " .. name .. " ERR ==")
    end
end
