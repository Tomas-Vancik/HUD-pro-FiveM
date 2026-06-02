local carMap = false

Citizen.CreateThread(function()
    local minimap = RequestScaleformMovie("minimap")
    SetRadarBigmapEnabled(true, false)
    Wait(0)
    SetRadarBigmapEnabled(false, false)
    while true do
        Wait(0)
        BeginScaleformMovieMethod(minimap, "SETUP_HEALTH_ARMOUR")
        ScaleformMovieMethodAddParamInt(3)
        EndScaleformMovieMethod()
    end
end)


Citizen.CreateThread(function()
    while true do
        local wait = 500
        SendNUIMessage ({
            zivoty = GetEntityHealth(PlayerPedId()) - 100,
            armor = GetPedArmour(PlayerPedId()),
            action = "healthUpdate"
        })
        if GetVehiclePedIsIn(PlayerPedId(), false) ~= 0 and carMap == false then
            wait = 200
            local speedRound = math.floor(GetEntitySpeed(PlayerPedId()) * 2.236936)
            SendNUIMessage({
                fuel = Entity(GetVehiclePedIsIn(PlayerPedId())).state.fuel,
                speed = speedRound,
                action = "carUpdate"
            })
        else
            wait = 500
            SendNUIMessage({
                action = "hideCar"
            })
        end
        if IsControlJustPressed(1,199) then
            carMap = true
            TriggerEvent('ld_hud:carmap',carMap)
            print("ld_hud Trigger"..tostring(carMap))
        end
        Citizen.Wait(wait)
    end
end)

RegisterNetEvent('ld_hud:carmap')
AddEventHandler('ld_hud:carmap',function(carMap)
    CreateThread(function()
        while carMap do
            if IsPauseMenuActive() then
                SendNUIMessage({
                    action = "pauseMenuActive"
                })
            end
            if IsPauseMenuActive() == false then
                carMap = false
                SendNUIMessage({
                    action = "pauseMenuClose"
                })
            end
        end
    end)
end)