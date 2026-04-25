local ELSVehicles = {
    [`arna_ambulans1`] = true,
    [`arna_ambulans2`] = true,
    [`arna_ambulans3`] = true,
    [`arna_ambulans4`] = true,
    [`arna_ambulans5`] = true,
    [`arna_ambulans6`] = true,
    [`arna_ambulans7`] = true,
    [`arna_ambulans9`] = true,
    [`arna_misc1`] = true,
    [`arna_polis_mc`] = true,
    [`arna_polis_mc2`] = true,
    [`arna_polis1_civ`] = true,
    [`arna_polis1`] = true,
    [`arna_polis2_civ`] = true,
    [`arna_polis2`] = true,
    [`arna_polis3_civ`] = true,
    [`arna_polis3`] = true,
    [`arna_polis4`] = true,
    [`arna_polis5`] = true,
    [`arna_polis6_civ`] = true,
    [`arna_polis6`] = true,
    [`arna_polis7`] = true,
    [`arna_polis8`] = true,
    [`arna_polis9`] = true,
    [`arna_polis10`] = true,
    [`arna_polis11`] = true,
    [`arna_polis12`] = true,
    [`arna_polis13`] = true,
    [`arna_polis14_civ`] = true,
    [`arna_polis14`] = true,
    [`arna_polis15`] = true,
    [`arna_polis17`] = true,
    [`arna_polis18`] = true,
    [`arna_polis19`] = true,
    [`arna_polis20`] = true,
    [`arna_polis21`] = true,
    [`arna_polis22`] = true,
    [`arna_polis23`] = true,
    [`arna_polis24_civ`] = true,
    [`arna_polis24`] = true,
    [`arna_predator`] = true,
    [`arna_segway`] = true,
    [`firetruk`] = true,    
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