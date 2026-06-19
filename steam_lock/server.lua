-- Function to log new players to the database
local function SaveUserToDatabase(name, steamid)
    -- 'INSERT IGNORE' ensures it only saves the user the very first time they connect
    exports.oxmysql:insert('INSERT IGNORE INTO player_logs (name, steamid) VALUES (?, ?)', {
        name, steamid
    }, function(id)
        if id then
            print("^2[Yakuza Logs]^7 New Player Registered: " .. name .. " | ID: " .. steamid .. "^7")
        end
    end)
end

AddEventHandler('playerConnecting', function(name, setKickReason, deferrals)
    local src = source
    local identifiers = GetPlayerIdentifiers(src)
    local steamIdentifier = nil

    -- Start the connection deferral process
    deferrals.defer()
    
    -- Small wait to initialize the UI
    Wait(100)
    deferrals.update("🔍 Yakuza Freeroam: Verifying Steam ...")

    -- Loop through identifiers to find the Steam Hex ID
    for _, v in pairs(identifiers) do
        if string.find(v, "steam") then
            steamIdentifier = v
            break
        end
    end

    -- 2 seconds delay for the verification feel
    Wait(2000)

    if steamIdentifier then
        -- Step 1: Save the user to the database if it's their first time
        SaveUserToDatabase(name, steamIdentifier)

        -- Step 2: Allow the player to join
        deferrals.done()
    else
        -- Step 3: Rejected Message (Simplified & Clean)
        local errorMessage = "\n" ..
            
            "Error details: You must be logged into your Steam account to join this server.\n\n" ..
            "🌐 Discord: https://discord.gg/NYgknRgpqR"

        deferrals.done(errorMessage)
    end
end)