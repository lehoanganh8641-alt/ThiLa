-- deobf by kiendz novahub :https://discord.gg/NsFtNFMvBf
local SupportedGameIds = {
    [3317771874] = true,
    [6401952734] = true,
    [7436755782] = true,
    [9363735110] = true,
}

local LoaderUrl = "https://api.luarmor.net/files/v4/loaders/00d264f135c6877f1884992b938fd716.lua"

if SupportedGameIds[game.GameId] then
    local Source = game:HttpGet(LoaderUrl)
    local Chunk = loadstring(Source)
    if Chunk then
        return Chunk()
    end
end
