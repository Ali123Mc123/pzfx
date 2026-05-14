Config = {}

Config.AcePerm = false

Config.Framework = 'ESX'      --  or 'QB' for QBcore version (metadata) or  - 'ST' Standalone (SQL) version

Config.PZFXCS = false         -- only if have script PZFX-CS

Config.PZFX_SKILLS = false    -- only if have script PZFX_SKILLS

Config.PZFX_CREATURES = false -- only if have script PZFX-CREATURES for spellDmg creature's rank

Config.CHECK_MUTA = false     -- only if have script 'muta'

Config.AdminRole = { 'admin', 'owner' }

Config.Debug = false

Config.MaxSpells = 20   -- slots of spell to show and use

Config.Rollback = false -- hide spells if human or creature

Config.KeySpell = 19    -- ALT

Config.KeyMenu = 'F4'

Config.Sound = true

Config.DisableAutoWhenCast = true

Config.CastDistance = 80

Config.HearImpactDistance = 40

Config.AllSoundSync = 30

Config.EnableSpellHud = true

Config.CheckClassAsJob = false

Config.SyncDistance = 100    -- need to be <= Config.CastDistance

Config.PrioSyncDistance = 50 -- need to be <= Config.SyncDistance -- don't change ( contact PZ-DEV for info)

Config.PrioMs = 10           -- don't change ( contact PZ-DEV for info)

Config.NoPrioMs = 30         -- don't change ( contact PZ-DEV for info)

Config.Color = {
    ['white'] = { r = 255, g = 255, b = 255, a = 255 },
    ['red'] = { r = 255, g = 0, b = 0, a = 255 },
    ['default-aoe'] = { r = 255, g = 255, b = 255, a = 200 }
    -- create your colors https://docs.fivem.net/docs/game-references/hud-colors/
}

Config.Target = {
    MarkerBall = { id = 28, custom = nil },
    MarkerAoe = { id = 9, custom = 'free-aoe' }, -- put  { id = 27, custom = nil }  to default
    Marker = { id = 0, custom = nil },
    Color = Config.Color['white'],
    Size = 0.5,
}

Config.DeathSystem = "ESX" -- 'ESX or WASABI'

Config.CoreShowNotify = false

-- true to use Config.ReloadSkinEvent
Config.ReloadSkinCustom = false -- true for ST version
Config.ReloadSkinEvent = 'illenium-appearance:client:reloadSkin'

Config.PzHud = false

Config.ShowMenuSpellLevel = false

Config.DefaultHudSettings = {
    zoom = 1.0,
    display = 'flex' -- horizontal
}

-- true for high precision, highly recommended!
Config.FixMarker = true

Config.DrawTextDmg = true

-- qb / standlone only
Config.AdminLicense = {}

Config.Keys = {
    ["NO_KEY"] = nil,
    ["ESC"] = 322,
    ["F1"] = 288,
    ["F2"] = 289,
    ["F3"] = 170,
    ["F5"] = 166,
    ["F6"] = 167,
    ["F7"] = 168,
    ["F8"] = 169,
    ["F9"] = 56,
    ["F10"] = 57,
    ["~"] = 243,
    ["1"] = 157,
    ["2"] = 158,
    ["3"] = 160,
    ["4"] = 164,
    ["5"] = 165,
    ["6"] = 159,
    ["7"] = 161,
    ["8"] = 162,
    ["9"] = 163,
    ["-"] = 84,
    ["="] = 83,
    ["BACKSPACE"] = 177,
    ["TAB"] = 37,
    ["Q"] = 44,
    ["W"] = 32,
    ["E"] = 38,
    ["R"] = 45,
    ["T"] = 245,
    ["Y"] = 246,
    ["U"] = 303,
    ["P"] = 199,
    ["["] = 39,
    ["]"] = 40,
    ["ENTER"] = 18,
    ["CAPS"] = 137,
    ["A"] = 34,
    ["S"] = 8,
    ["D"] = 9,
    ["F"] = 23,
    ["G"] = 47,
    ["H"] = 74,
    ["K"] = 311,
    ["L"] = 182,
    ["LEFTSHIFT"] = 21,
    ["Z"] = 20,
    ["X"] = 73,
    ["C"] = 26,
    ["V"] = 0,
    ["B"] = 29,
    ["N"] = 249,
    ["M"] = 244,
    [","] = 82,
    ["."] = 81,
    ["LEFTCTRL"] = 36,
    ["LEFTALT"] = 19,
    ["SPACE"] = 22,
    ["RIGHTCTRL"] = 70,
    ["HOME"] = 213,
    ["PAGEUP"] = 10,
    ["PAGEDOWN"] = 11,
    ["DELETE"] = 178,
    ["LEFT"] = 174,
    ["RIGHT"] = 175,
    ["TOP"] = 27,
    ["DOWN"] = 173,
    ["NENTER"] = 201,
    ["N4"] = 108,
    ["N5"] = 60,
    ["N6"] = 107,
    ["N+"] = 96,
    ["N-"] = 97,
    ["N7"] = 117,
    ["N8"] = 61,
    ["N9"] = 118
}

Config.TestMode = false

-- no need for now but can try
Config.CDBETA = false

-- can set true only if have pzfx-creatures !
Config.CreatureCanRagdoll = false

-- your customs spell icons
Config.Icons = {
    -- ['lycan'] = {
    --     ['transform'] = 'assets/spell/YourFile.png',
    -- }
}

Config.DrawDmgFont = 1

-- cooldown all spells when one is casted ( 1 sec )
Config.AutoCooldown = false
Config.AutoCooldownTime = 3000

-- DO NOT USE CHANGE AND USE IT ( Not released )
Config.EnableMana = false
Config.Mana = {
    ['fireb'] = 30
}

Config.AntiSpamTime = 200
Config.DisableKeyWhenAnim = {
    ["X"] = 73,
    ["SPACE"] = 22,
    ["CLICK_RIGHT"] = 25
}
