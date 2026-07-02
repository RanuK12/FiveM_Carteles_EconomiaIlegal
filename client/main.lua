-- Client main for FiveM_Carteles_EconomiaIlegal
-- Robusto: no falla si no hay oxmysql conectado ni recursos externos

print('[^2FiveM_Carteles_EconomiaIlegal^7] Client iniciado')

-- Carga locales
local locale = require 'shared.locale'
local config = require 'shared.config'

-- Dummy blip y marker para testear carga (se remueve en producción)
CreateThread(function()
    while not NetworkIsPlayerActive(PlayerId()) do
        Wait(500)
    end
    print('[^2FiveM_Carteles_EconomiaIlegal^7] Player activo. Resource cargado.')
end)