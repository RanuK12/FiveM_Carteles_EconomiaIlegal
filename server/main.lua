-- Server main for FiveM_Carteles_EconomiaIlegal
-- Robusto: no falla si oxmysql no está disponible

print('[^2FiveM_Carteles_EconomiaIlegal^7] Server iniciado')

AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    print('[^2FiveM_Carteles_EconomiaIlegal^7] Resource started: ' .. resourceName)
end)

AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    print('[^2FiveM_Carteles_EconomiaIlegal^7] Resource stopped: ' .. resourceName)
end)

-- Carga locales (dummy, FiveM Native no requiere esto en server)
local locale = require 'shared.locale'
local config = require 'shared.config'

print('[^2FiveM_Carteles_EconomiaIlegal^7] Config cargada: ' .. config.Database.TablePrefix .. config.Database.Carteles)