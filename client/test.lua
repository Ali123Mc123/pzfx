PZFX = exports['pzfx']:InjectLib()

local fx = {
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
    fireball = {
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
        sound = "fireb",
        alpha1 = 1.0,
        alpha2 = nil
    },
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
        sound = "fireb",
        alpha1 = 1.0,
        alpha2 = nil
    },
    drain = {
        dict = "wpn_flare",
        particle = "proj_heist_flare_trail",
        size = 0.1,
        duration = 6000,
        rgb = { r = 0.0, g = 3.8, b = 0.1 },
        dictEnd = "veh_xs_vehicle_mods",
        particleEnd = "exp_xs_mine_emp",
        sizePend = 0.5,
        rgbPend = nil,
        latency = 10,
        sound = "fireb",
        alpha1 = 0.1,
        alpha2 = nil
    },
    auraPower = {
        dict = "wpn_flare",
        particle = "proj_heist_flare_trail",
        size = 8.0,
        duration = nil,
        rgb = { r = 0.2, g = 0.7, b = 9.0 },
        alpha = 0.1,
    },
    auraThunder = {
        dict = "veh_khanjali",
        particle = "muz_xm_khanjali_railgun_charge",
        size = 1.0,
        duration = nil,
        rgb = { r = 0.0, g = 1.3, b = 3.8 },
        alpha = 0.6
    },
    auraCircle = {
        dict = "wpn_flare",
        particle = "proj_heist_flare_trail",
        size = 0.1,
        duration = 3000,
        rgb = { r = 0.2, g = 0.7, b = 9.0 },
        alpha = 0.1,
        numParticelle = 200,
        raggio = 1.05
    },
    thunder2 = {
        dict = "veh_khanjali",
        particle = "muz_xm_khanjali_railgun_charge",
        size = 0.6,
        duration = nil,
        rgb = nil,
        alpha = 0.6
    },
    thunders = {
        dict = "scr_bike_adversary",
        particle = "scr_adversary_wheel_lightning",
        size = 1.0,
        duration = nil,
        rgb = { r = 0.2, g = 0.7, b = 3.6 },
        alpha = 0.1
    },
    vulcano = {
        meteora = {
            dict = "core",
            particle = "veh_air_turbulance_water", --"water_splash_shark_wade",
            size = 0.05,
            duration = nil,
            rgb = { r = 0.0, g = 1.3, b = 3.8 },
            dictEnd = "core",
            particleEnd = "bul_water_heli",
            sizePend = 2.0,
            rgbPend = nil,
            latency = 20,
            sound = nil,
            alpha1 = 0.9,
            alpha2 = nil,
            offsetX = 7.0,
            radius = 3.5,
            hight = 30.0,
            step = nil
        },
        meteora2 = {
            dict = "core",
            particle = "fire_object",
            size = 2.5,
            duration = nil,
            rgb = { r = 0.0, g = 1.3, b = 3.8 },
            dictEnd = "core",
            particleEnd = "exp_grd_rpg_sp",
            sizePend = 1.0,
            rgbPend = nil,
            latency = 20,
            sound = nil,
            alpha1 = 0.9,
            alpha2 = nil,
            offsetX = 7.0,
            radius = 3.5,
            hight = 30.0,
            step = nil
        },
    }
}

RegisterCommand('vulcano', function()
    local coords = GetEntityCoords(cache.ped)
    local val, ground = GetGroundZFor_3dCoord(coords.x, coords.y, coords.z)
    local cstart = vector3(coords.x, coords.y, ground + 0.5)
    --PZFX.Game.Utils.PlaySoundAfter(100, 'regen')
    while true do
        Citizen.Wait(0)
        PZFX.Effects.Vulcano(nil, cstart, fx.vulcano.meteora)
        Citizen.Wait(5000) -- Aspetta 5 secondi prima di generare di nuovo il cerchio
    end
end)

-- casting effects
RegisterCommand('hands', function()
    PZFX.Effects.Hands(nil, fx.hands)
end)

RegisterCommand('head', function()
    PZFX.Effects.Head(nil, fx.thunder2)
end)

-- aura like super sayan god
RegisterCommand('aurassj', function()
    PZFX.Effects.AuraPower(nil, fx.auraPower)
    PZFX.Effects.AuraPower(nil, fx.auraThunder)
end)

-- example
RegisterCommand('aura', function()
    PZFX.Effects.Aura(nil, fx.auraCircle)
end)

-- test spell
RegisterCommand('met', function()
    TestMeteora()
end)

RegisterCommand('fireb', function()
    TestFireb()
end)

RegisterCommand('drain', function()
    TestDrain()
end)

RegisterCommand('sp', function()
    TestSpirale()
end)

RegisterCommand('circle', function()
    local param = {
        dict = "core",
        particle = "fire_object",
        size = 0.8,
        sound = "fireb",
        alpha = 1.0,
        duration = 10000,
        numParticelle = 25,
        raggio = 2.0,
        delay = 10,
        toGround = true,
        -- onCoords = {x = 0, y = 0, z = 0}
    }

    PZFX.Effects.Circle(nil, param)
end)

RegisterCommand('spring', function()
    local param = {
        dict             = "core",
        particle         = "fire_object",
        size             = 0.8,
        sound            = "fireb",
        alpha            = 0.8,
        duration         = 10000, -- if no deletable
        numTurns         = 5,
        raggio           = 1.0,
        delay            = 10,
        toGround         = true,
        numPointsPerTurn = 30,
        height           = 3.0,
        deleteAfter      = 100,
        -- onCoords = {x = 0, y = 0, z = 0}
    }

    PZFX.Effects.Spring(nil, param)
end)

RegisterCommand('cross', function()
    local param = {
        dict = "core",
        particle = "fire_object",
        size = 0.8,
        sound = "fireb",
        alpha = 1.0,
        duration = 10000,
        numPointsPerLine = 25,
        raggio = 5.0, -- length lines
        delay = 10,
        toGround = true,
        -- onCoords = {x = 0, y = 0, z = 0}
    }

    PZFX.Effects.Cross(nil, param)
end)

local path = {
    path = 'inverse',
    coords       = nil,
    partDict     = "scr_sum2_hal",
    particles    = "scr_sum2_hal_rider_head_green",
    size         = 0.5,
    progressive  = false,
    sizeStart    = 0.1,
    sizeStep     = 1.0,
    duration     = 50,
    timeout      = 10,
    rgb          = { r = 0.1, g = 3.5, b = 0.1 },
    alpha        = 1.0,
    precision    = 0.5,
    partDictEnd  = "core",
    particlesEnd = "exp_extinguisher",
    rgbEnd       = { r = 0.1, g = 3.5, b = 0.1 },
    sizeEnd      = 1.5,
    alphaEnd     = 0.1,
    radius       = 0.5,
    angle        = 8,
    steps        = 50,
    hightStep    = 0.3
}

-- target and cast
function TestSpirale()
    local coordsEscena = PZFX.Effects.Utils.GetCoordsBall()
    if coordsEscena ~= vector3(0, 0, 0) and coordsEscena ~= nil then
        local done = false
        local doing = true
        while doing do
            Wait(0)
            if not done then
                done = true
                SetTimeout(200, function()
                    PZFX.DONE = false
                    local peds, coords2 = lib.getNearbyPeds(coordsEscena, 10)
                    PZFX.Effects.Path()
                    while not PZFX.DONE do Wait(1) end
                end)
                doing = false
            end
        end
    end
end

function TestDrain()
    local coordsEscena = PZFX.Effects.Utils.GetCoordsBall()
    if coordsEscena ~= vector3(0, 0, 0) and coordsEscena ~= nil then
        local done = false
        local doing = true
        while doing do
            Wait(0)
            if not done then
                done = true
                SetTimeout(200, function()
                    PZFX.DONE = false
                    local peds, coords2 = lib.getNearbyPeds(coordsEscena, 10)
                    if #peds > 0 then
                        for _, hitted in pairs(peds) do
                            print(hitted.ped)
                            PZFX.Effects.Beam2(nil, coordsEscena, fx.drain)
                        end
                    end
                    while not PZFX.DONE do Wait(1) end
                end)
                doing = false
            end
        end
    end
end

function TestFireb()
    local coordsEscena = PZFX.Effects.Utils.GetCoordsBall()
    if coordsEscena ~= vector3(0, 0, 0) and coordsEscena ~= nil then
        local done = false
        local doing = true
        while doing do
            Wait(0)
            if not done then
                done = true
                SetTimeout(200, function()
                    PZFX.DONE = false
                    PZFX.Effects.Beam2(nil, coordsEscena, fx.fireball)
                    while not PZFX.DONE do Wait(1) end
                end)
                doing = false
            end
        end
    end
end

function TestMeteora()
    local coordsEscena = PZFX.Effects.Utils.GetCoordsBall()
    if coordsEscena ~= vector3(0, 0, 0) and coordsEscena ~= nil then
        local done = false
        local doing = true
        while doing do
            Wait(0)
            if not done then
                done = true
                SetTimeout(200, function()
                    PZFX.DONE = false
                    PZFX.Effects.Meteora(nil, coordsEscena, fx.meteora)
                    while not PZFX.DONE do Wait(1) end
                end)
                doing = false
            end
        end
    end
end

RegisterCommand('dmg', function()
    print(GetEntityHealth(cache.ped))
    ApplyDamageToPed(cache.ped, 50)
end)
