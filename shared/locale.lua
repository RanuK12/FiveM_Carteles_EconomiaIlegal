-- Módulo de locales para FiveM_Carteles_EconomiaIlegal
-- Basado en FiveM NativeUI y locales estándar

local Locale = {}

-- Hardcoded fallbacks (used only if locales/*.lua files fail to load)
local fallback = {
    ['en'] = {
        ['cartel_display'] = 'Illegal Billboard: ~y~%s~s~',
        ['transaccion_success'] = 'Transaction completed: ~g~$%s~s~',
        ['transaccion_fail_cooldown'] = 'Cooldown active. Try again in ~r~%s seconds~s~.',
        ['transaccion_fail_amount'] = 'Amount must be between ~y~$%s~s~ and ~y~$%s~s~.',
        ['ui_title'] = 'Illegal Economy Cartel',
        ['ui_desc'] = 'Interact to perform a transaction',
        ['ui_button'] = 'Perform Transaction'
    },
    ['es'] = {
        ['cartel_display'] = 'Cartel Ilegal: ~y~%s~s~',
        ['transaccion_success'] = 'Transacción completada: ~g~$%s~s~',
        ['transaccion_fail_cooldown'] = 'Enfriamiento activo. Reintentá en ~r~%s segundos~s~.',
        ['transaccion_fail_amount'] = 'El monto debe estar entre ~y~$%s~s~ y ~y~$%s~s~.',
        ['ui_title'] = 'Cartel Economía Ilegal',
        ['ui_desc'] = 'Interactuá para realizar una transacción',
        ['ui_button'] = 'Realizar Transacción'
    }
}

function Locale:Get(localeKey, replacements)
    replacements = replacements or {}
    local lang = GetConvar('fiveM:locale', 'en') or 'en'

    -- Prefer external locale files (locales/*.lua) over hardcoded fallback
    local translations = (Locales and Locales[lang]) or fallback[lang] or fallback['en']
    local text = translations[localeKey] or localeKey

    for k, v in pairs(replacements) do
        text = text:gsub('%%' .. k, tostring(v))
    end

    return text
end

return Locale
