local P = game:GetService("Players")
print("PLACE", game.PlaceId, "JOB", game.JobId, "GAME", game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
print("PLAYER", P.LocalPlayer and P.LocalPlayer.Name)
for _, f in ipairs({ "getconnections", "getupvalues", "getgc", "getrenv", "getsenv", "getrawmetatable", "hookfunction", "hookmetamethod", "setupvalue", "firetouchinterest", "request", "http_request", "writefile", "readfile", "isfile", "listfiles", "makefolder" }) do
    print("CAP", f, type((getfenv and getfenv()[f]) or rawget(_G, f)))
end
