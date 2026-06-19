local dead = false

AddEventHandler('gameEventTriggered', function(event, args)
    if event ~= "CEventNetworkEntityDamage" then return end

    local victim = args[1]
    local attacker = args[2]

    -- ✅ ONLY victim client run kare
    if victim ~= PlayerPedId() then return end

    -- ❌ duplicate stop
    if dead then return end

    -- ✅ real death check
    if GetEntityHealth(victim) <= 0 then

        -- ✅ killer must be player
        if not IsEntityAPed(attacker) or not IsPedAPlayer(attacker) then return end

        local killerPlayer = NetworkGetPlayerIndexFromPed(attacker)

        -- ❌ suicide ignore
        if killerPlayer == PlayerId() then return end

        dead = true

        local victimId = GetPlayerServerId(PlayerId())
        local killerId = GetPlayerServerId(killerPlayer)

        local weaponHash = args[7]
        local coords = GetEntityCoords(victim)

        local streetHash = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
        local street = GetStreetNameFromHashKey(streetHash)

        TriggerServerEvent('rup-killlogs:sendLog', victimId, killerId, weaponHash, coords, street)

        -- 🔁 reset after respawn
        SetTimeout(8000, function()
            dead = false
        end)
    end
end)