-- Configuración compartida para el resource FiveM_Carteles_EconomiaIlegal
-- Evita hardcodear valores en múltiples archivos

local Config = {}

-- Configuración de la base de datos (usada por oxmysql)
Config.Database = {
    TablePrefix = 'fiveM_',
    Carteles = 'illegal_carteles',
    Transacciones = 'illegal_transacciones'
}

-- Configuración de los carteles
Config.Carteles = {
    DefaultPriceMultiplier = 1.0, -- Multiplicador base para precios
    MaxDistance = 100.0,          -- Distancia máxima para mostrar carteles (metros)
    RefreshInterval = 300000,     -- Intervalo de refresh de carteles (ms, 5 min)
    BlipColor = 1,                -- Color del blip en el mapa (1 = rojo)
    BlipSprite = 140              -- Sprite del blip (140 = tienda)
}

-- Configuración de transacciones
Config.Transacciones = {
    MinAmount = 100,              -- Monto mínimo para transacción
    MaxAmount = 100000,           -- Monto máximo para transacción
    Cooldown = 300000             -- Cooldown entre transacciones (ms, 5 min)
}

-- Lenguajes soportados (para locales)
Config.Locales = {
    'en',
    'es'
}

return Config