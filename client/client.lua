
local ELSVehicles = {
    [`arna_ambulans1`] = true, --- provide with your els vehicles
}

local inELSVehicle = false

CreateThread(function()
    while true do
        Wait(250)

        local ped = PlayerPedId()

        if not IsPedInAnyVehicle(ped, false) then
            if inELSVehicle then
                inELSVehicle = false
                TriggerEvent('els:stateChanged', false)
            end
            goto continue
        end

        local veh = GetVehiclePedIsIn(ped, false)
        local model = GetEntityModel(veh)

        local isELS = ELSVehicles[model] == true

        if isELS ~= inELSVehicle then
            inELSVehicle = isELS
            TriggerEvent('els:stateChanged', isELS)
        end

        ::continue::
    end
end)
