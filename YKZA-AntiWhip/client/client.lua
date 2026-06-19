CreateThread(function()
    while true do
        local ped = PlayerPedId()

        if ped ~= 0 and DoesEntityExist(ped) and not IsEntityDead(ped) then
            -- Only run tight loop while holding a firearm
            if IsPedArmed(ped, 4) then
                -- Disable gun melee (pistol whip / gun butt)
                DisableControlAction(0, 140, true) -- melee light
                DisableControlAction(0, 141, true) -- melee heavy
                DisableControlAction(0, 142, true) -- melee alternate
                DisableControlAction(0, 143, true) -- melee block/special
                DisableControlAction(0, 263, true) -- melee (mouse)
                DisableControlAction(0, 264, true) -- melee (mouse)

                Wait(0)
            else
                Wait(250)
            end
        else
            Wait(500)
        end
    end
end)