SpellInfo = {}

SpellInfo = {
    -- only if have pzfx-cs
    ['smartcast'] = {
        ['smartcast'] = {
            id = "smartcast",
            voicecommand = "",
            src = "assets/spell/all/automagic.png",
            on = "assets/spell/all/automagic.png",
            off = "assets/spell/all/automagic.png",
            learned = true,
            sort = '0',
        },
        classes = { 'unemployed' }, --whitelisted class
        grades = { 0 },
        id = 'smartcast',
        active = false,
        time = 500,
        dmg = 0,
        counter = 0,
        range = 3,
        effects = {},
        autoRate = 1.6,
        hasWeapon = true, -- false for unarmed
        messages = {
            on = {
                title = 'Combat',
                description = 'Combat enabled',
                type = 'info'
            },
            off = {
                title = 'Combat',
                description = 'Combat disabled',
                type = 'info'
            },
            no = {
                title = 'Combat',
                description = 'You don\'t have a weapon',
                type = 'info'
            },
        },
    },
    -- Fireball
    ['fireb']     = {
        ['fireb'] = {
            id = "fireb",
            src = "assets/spell/all/fireb.png",
            learned = true,
            sort = 3,
        },
        classes = { 'unemployed' }, --whitelisted class
        grades = { 0 },
        id = 'fireb',
        active = false,
        time = 6000,
        dmg = 25,
        range = 3,
        effects = {
            ['fire'] = { time = 500 }
        },
        fx = {
            anim = {
                dict = 'anim@mp_player_intcelebrationfemale@bang_bang', --"anim@mp_player_intcelebrationfemale@bang_bang",  'seakasxpzfx', -- buy for 10€
                name = 'bang_bang'                                      -- "bang_bang"  'casting1h_clip'  -- buy for 10€
            },
            beam = {
                dict = "core",
                particle = "ent_amb_fbi_fire_lg",
                size = 1.5,
                duration = nil,
                rgb = nil,
                dictEnd = "core",
                particleEnd = "exp_grd_plane",
                sizePend = 1.5,
                rgbPend = nil,
                latency = 2,
                sound = 'fireb',
                alpha1 = 1.0,
                alpha2 = nil
            },
            hands = {
                dict = "core",
                particle = "ent_amb_fbi_fire_lg",
                size = 0.3,
                duration = 2000,
                left = true,
                right = true,
                rgb = nil,
                alpha = 0.5
            },
        }
    },
    --Meteora
    ['meteor']    = {
        ['meteor'] = {
            id = "meteor",
            src = "assets/spell/all/meteor.png",
            learned = true,
            sort = 2,
        },
        classes = { 'unemployed' }, --whitelisted class
        grades = { 0 },
        id = 'meteor',
        active = false,
        time = 8000,
        dmg = 25,
        range = 3,
        effects = {
            ['move'] = { distance = 12.0 },
        },
        fx = {
            meteora = {
                dict = "wpn_flare",
                particle = "proj_heist_flare_trail",
                size = 1.8,
                duration = nil,
                rgb = { r = 0.0, g = 1.3, b = 3.8 },
                dictEnd = "veh_xs_vehicle_mods",
                particleEnd = "exp_xs_mine_emp",
                sizePend = 3.5,
                rgbPend = nil,
                latency = 2,
                sound = 'fireb',
                alpha1 = 1.0,
                alpha2 = nil
            },
            hands = {
                dict = "wpn_flare",
                particle = "proj_heist_flare_trail",
                size = 0.8,
                duration = 2000,
                left = true,
                right = true,
                rgb = { r = 0.0, g = 1.3, b = 3.8 },
                alpha = 0.8
            },
        }
    },
    --If you used this ability, you are able to teleport to a specific point you choose.
    --This should be able to use 3 x in a row after activating and then their is a cooldown
    ['teleport']  = {
        ['teleport'] = {
            id = "teleport",
            src = "assets/spell/all/blink.png",
            learned = true,
            sort = 1,
        },
        classes = { 'unemployed' }, --whitelisted class
        grades = { 0 },
        id = 'teleport',
        active = false,
        time = 6000,
        dmg = nil,
        counter = 1,
        counterLimite = 3,
        fx = {
            self = {
                dict = "core",
                particle = "ent_brk_lamppost_base",
                size = 0.3,
                duration = 3000,
                rgb = nil,
                alpha = 0.8,
                offset = 0.5
            }
        }
    }
}
