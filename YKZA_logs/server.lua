local webhook = "https://discord.com/api/webhooks/1490121725076181166/Au1PD5RtMYzOt25_QPUWc7yh5SgwNNqShbBgyoUXm8wrSAz7fwnGVrOI5tvY5fufcNUw"

-- weapon names (optional improve)
local weaponNames = {
    [`WEAPON_ASSAULTRIFLE`] = "Assault Rifle",
    [`WEAPON_CARBINERIFLE`] = "Carbine Rifle",
    [`WEAPON_PISTOL`] = "Pistol",
    [`WEAPON_SMG`] = "SMG",
    [`WEAPON_PUMPSHOTGUN`] = "Shotgun",
    [`WEAPON_SNIPERRIFLE`] = "Sniper"
}

-- discord mention
function GetDiscord(id)
    for _, v in pairs(GetPlayerIdentifiers(id)) do
        if string.find(v, "discord:") then
            return "<@" .. string.sub(v, 9) .. ">"
        end
    end
    return "N/A"
end

-- anti duplicate
local lastKill = {}

RegisterServerEvent('rup-killlogs:sendLog')
AddEventHandler('rup-killlogs:sendLog', function(victimId, killerId, weaponHash, coords, street)

    -- safety
    if not victimId or not killerId then return end
    if victimId == killerId then return end

    local key = victimId .. ":" .. killerId

    if lastKill[key] and (os.time() - lastKill[key]) < 2 then
        return
    end

    lastKill[key] = os.time()

    local victimName = GetPlayerName(victimId) or "Unknown"
    local killerName = GetPlayerName(killerId) or "Unknown"

    local victimDiscord = GetDiscord(victimId)
    local killerDiscord = GetDiscord(killerId)

    local weapon = weaponNames[weaponHash] or ("Hash: " .. weaponHash)

    local embed = {
        {
            ["color"] = 16711680,
            ["title"] = "Yakuza Freeroam",
            ["description"] = "**Player Death**",
            ["fields"] = {
                {
                    ["name"] = "Victim",
                    ["value"] = victimName,
                    ["inline"] = true
                },
                {
                    ["name"] = "Killer",
                    ["value"] = killerName,
                    ["inline"] = true
                },
                {
                    ["name"] = "Description",
                    ["value"] = victimName.." was killed by "..killerName.." with "..weapon
                },
                {
                    ["name"] = "Weapon",
                    ["value"] = weapon,
                    ["inline"] = true
                },
                {
                    ["name"] = "Street",
                    ["value"] = street or "Unknown",
                    ["inline"] = true
                },
                {
                    ["name"] = "Coordinates",
                    ["value"] = ("vector3(%.2f, %.2f, %.2f)"):format(coords.x, coords.y, coords.z)
                },
                {
                    ["name"] = "Victim's Discord",
                    ["value"] = victimDiscord,
                    ["inline"] = true
                },
                {
                    ["name"] = "Killer's Discord",
                    ["value"] = killerDiscord,
                    ["inline"] = true
                }
            },
            ["footer"] = {
                ["text"] = "Player Death Log • " .. os.date("%d/%m/%Y %H:%M:%S")
            }
        }
    }

    PerformHttpRequest(webhook, function() end, 'POST', json.encode({
        username = "Death Logs",
        embeds = embed
    }), { ['Content-Type'] = 'application/json' })
end)