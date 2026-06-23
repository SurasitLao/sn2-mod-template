-- Localization module (reusable across SN2 UE4SS mods).
-- Detects the game's language and serves the matching string table.
--
-- To add a language: add `strings.<iso> = { ... }` mirroring `strings.en`
-- (e.g. strings.de, strings.fr). Missing keys fall back to English, so a
-- partial translation is fine.

local lang = {}
local strings = {}

strings.en = {
    -- Mod manifest
    display = "Example Mod",
    modDesc = "Describe what your mod does here.",

    -- Master switch
    enableTitle = "Enable mod",
    enableDesc  = "Master switch. When off, the mod does nothing.",

    -- Example setting (replace with your own)
    exampleTitle = "Example value",
    exampleDesc  = "An example numeric setting. Replace me.",
}

-- Thai is served through the game's French (fr) locale slot (the SN2 Thai mod
-- hijacks fr-FR). Keep this OUT of a public build so real French users get
-- French. For a personal Thai version, add a translated `strings.th` and:
--   strings.fr = strings.th

-----------------------------------------------------------
-- Language detection
-----------------------------------------------------------
local kil = nil
do
    local ok, obj = pcall(function()
        return StaticFindObject("/Script/Engine.Default__KismetInternationalizationLibrary")
    end)
    if ok and obj then kil = obj end
end

lang.code      = "en"
lang.t         = strings.en
lang.strings   = strings
lang.onRefresh = nil  -- set by main.lua to rewrite the registration on change

--- Re-detect the game language and swap the active string table.
function lang.refresh()
    if not kil then return end
    local ok, code = pcall(function() return kil:GetCurrentLanguage():ToString() end)
    if not ok or not code or code == "" then return end
    code = tostring(code)
    if code == lang.code then return end
    lang.code = code
    lang.t = strings[code] or strings[code:match("^([^%-]+)")] or strings.en
    if lang.onRefresh then pcall(lang.onRefresh) end
end

--- Look up a string by key, with English fallback then the raw key.
function lang.s(key)
    local v = lang.t[key]
    if v ~= nil then return v end
    return strings.en[key] or key
end

-- Detect on load (may still read "en" before the game applies saved settings).
lang.refresh()

-- Re-check after the game has applied its saved language.
if ExecuteWithDelay then
    pcall(function()
        ExecuteWithDelay(3000, function()
            if ExecuteInGameThread then ExecuteInGameThread(lang.refresh) else lang.refresh() end
        end)
    end)
end

-- Auto-refresh when the player clicks Apply in the game's settings.
do
    local applyPath = "/Script/Subnautica2.SN2SettingsViewModel:ApplySettings"
    local ok, applyFunc = pcall(function() return StaticFindObject(applyPath) end)
    if ok and applyFunc and RegisterHook then
        pcall(function() RegisterHook(applyPath, function() lang.refresh() end) end)
    end
end

return lang
