-- In this cfg you can define different levels/version of a spell you have purchased. You must follow the steps :

-- - Enter in SpellLevel a new table = ex.

-- ['fireb'] = { ... }

-- inside duplicate the cfg of the spell you want, you must enter level 1 with the default configuration.

-- Take the 'fireb' below as an example.

-- !! NEVER CHANGE THE SPELL ID !!

-- To change the spell level of a player use this export:

--  exports['pzfx']:LevelUpSpell(spellid, lvl)

-- For problems please contact me.

SpellLevel = {

    -- fireb
    ['fireb'] = {
        [1] = { -- default version copied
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
                    name =
                    'bang_bang'                                             -- "bang_bang"  'casting1h_clip'  -- buy for 10€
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
        [2] = { -- different version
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
            time = 3000,
            dmg = 30,
            range = 3,
            effects = {
                ['fire'] = { time = 500 }
            },
            fx = {
                anim = {
                    dict = 'anim@mp_player_intcelebrationfemale@bang_bang', --"anim@mp_player_intcelebrationfemale@bang_bang",  'seakasxpzfx', -- buy for 10€
                    name =
                    'bang_bang'                                             -- "bang_bang"  'casting1h_clip'  -- buy for 10€
                },
                beam = {
                    dict = "core",
                    particle = "ent_amb_fbi_fire_lg",
                    size = 3.0,
                    duration = nil,
                    rgb = nil,
                    dictEnd = "core",
                    particleEnd = "exp_grd_plane",
                    sizePend = 3.5,
                    rgbPend = nil,
                    latency = 2,
                    sound = 'fireb',
                    alpha1 = 1.0,
                    alpha2 = nil
                },
                hands = {
                    dict = "core",
                    particle = "ent_amb_fbi_fire_lg",
                    size = 2.0,
                    duration = 2000,
                    left = true,
                    right = true,
                    rgb = nil,
                    alpha = 0.5
                },
            }
        }
    },

    -- meteor
    ['meteor'] = {
        [1] = { -- default version copied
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

        [2] = {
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
            time = 5000,
            dmg = 30,
            range = 5,
            effects = {
                ['move'] = { distance = 12.0 },
            },
            fx = {
                meteora = {
                    dict = "wpn_flare",
                    particle = "proj_heist_flare_trail",
                    size = 3.0,
                    duration = nil,
                    rgb = { r = 0.5, g = 0.1, b = 0.2 },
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
                    rgb = { r = 0.5, g = 0.1, b = 0.2 },
                    alpha = 0.8
                },
            }
        },
    }


    -- your spells here 
}
