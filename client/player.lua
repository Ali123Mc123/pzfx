local ESX = nil
local QBCore = nil

PZFX = exports['pzfx']:InjectLib()

PZFX.UI = {}
PZFX.UI.Enabled = Config.EnableSpellHud
PZFX.UI.Hud = {}
PZFX.UI.Hud.Menu = 'pzfx_menu'

PZFX.Player = {}
PZFX.Player.Status = {}
PZFX.Player.CheckCreatura = false
PZFX.Player.Settings = Config.DefaultHudSettings
PZFX.Player.KeyBinds = {}
PZFX.Player.Spells = {}
PZFX.Player.Mana = nil

PZFX.Player.Loaded = false

PZFX.Spellbook = {}
PZFX.Spellbook.Spells = {}

PZFX.GlobalBucket = nil
PZFX.MaxSpells = Config.MaxSpells or 99
PZFX.SpellBookProp = 'magicbook' -- buy here https://pz-store.tebex.io/category/pz-scripts || use 'prop_novel_01'
-- Test Mode
PZFX.SpellList = {}
PZFX.Rollback = false or Config.Rollback

if Config.EnableMana then
    AddStateBagChangeHandler("mana", nil, function(bagName, key, value)
        local playerId = tonumber(bagName:match("player:(%d+)"))
        if playerId then
            print("[PZFX-MANA] Update Player mana state: ", value)
            if playerId == cache.serverId then
                PZFX.Player.Mana = tonumber(value) or 0
            end
        end
    end)
end

if Config.Framework == 'ESX' then
    if Config.Debug then print('[PZFX] ESX is ready') end
    ESX = exports['es_extended']:getSharedObject()
    RegisterNetEvent('esx:playerLoaded')
    AddEventHandler('esx:playerLoaded', function(xPlayer, isNew, skin)
        if isNew then
            PZFX.Player.Spells = {}
        else
            while ESX.GetPlayerData().metadata == nil do
                Wait(200)
            end
            PZFX.Player.RemoveAllKeyBinds()
            PZFX.Player.Spells = ESX.GetPlayerData().metadata.spells or {}
            PZFX.Player.Settings = ESX.GetPlayerData().metadata.settings or {}
            if PZFX.Player.Settings then
                if PZFX.Player.Settings.combo == "NO_KEY" then
                    Config.KeySpell = nil
                else
                    Config.KeySpell = Config.Keys[PZFX.Player.Settings.combo] or Config.Keys["LEFTALT"]
                end
            end
        end

        Wait(200)

        PZFX.Player.MapSpellKeys()
        if PZFX.UI.Enabled then PZFX.UI.Hud.Show() end
        PZFX.Player.Status = lib.callback.await('pzfx:player:initStatus', false)
        PZFX.UI.Hud.LoadMenu()

        PZFX.GlobalBucket = lib.callback.await('pzfx:getPlayerBucket', false)

        -- remember to update the spells.txt file
        if Config.TestMode then
            print('[PZFX] TEST MODE')
            PZFX.SpellList = lib.callback.await('pzfx:getSpellList', false)
        end

        PZFX.Player.SetupSpellLevels()
    end)
end

if Config.Framework == 'QB' then
    if Config.Debug then print('[PZFX] QBCore is ready') end
    QBCore = exports['qb-core']:GetCoreObject()
    RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
        local spells = QBCore.Functions.GetPlayerData().metadata.spells
        PZFX.Player.RemoveAllKeyBinds()
        PZFX.Player.Spells = spells or {}
        PZFX.Player.Settings = QBCore.Functions.GetPlayerData().metadata.settings or {}
        if PZFX.Player.Settings then
            if PZFX.Player.Settings.combo == "NO_KEY" then
                Config.KeySpell = nil
            else
                Config.KeySpell = Config.Keys[PZFX.Player.Settings.combo] or Config.Keys["LEFTALT"]
            end
        end

        if Config.Debug then print('[PZFX] PlayerSpells: ', PZFX.Player.Spells) end
        Wait(200)

        PZFX.Player.MapSpellKeys()
        if PZFX.UI.Enabled then PZFX.UI.Hud.Show() end
        PZFX.Player.Status = lib.callback.await('pzfx:player:initStatus', false)
        PZFX.UI.Hud.LoadMenu()

        PZFX.GlobalBucket = lib.callback.await('pzfx:getPlayerBucket', false)
        PZFX.Player.SetupSpellLevels()
    end)
end

-- STANDALONE
if Config.Framework == 'ST' then
    if Config.Debug then print('[PZFX] Standalone is ready') end
    AddEventHandler('playerSpawned', function()
        local spells = lib.callback.await('pzfx:st:getSpells', false)
        PZFX.Player.RemoveAllKeyBinds()
        PZFX.Player.Spells = spells or {}
        PZFX.Player.Settings = lib.callback.await('pzfx:st:getSettings', false) or {}

        if PZFX.Player.Settings then
            if PZFX.Player.Settings.combo == "NO_KEY" then
                Config.KeySpell = nil
            else
                Config.KeySpell = Config.Keys[PZFX.Player.Settings.combo] or Config.Keys["LEFTALT"]
            end
        end

        if Config.Debug then print('[PZFX] PlayerSpells: ', json.encode(PZFX.Player.Spells)) end
        Wait(200)

        PZFX.Player.MapSpellKeys()
        if PZFX.UI.Enabled then PZFX.UI.Hud.Show() end
        PZFX.Player.Status = lib.callback.await('pzfx:player:initStatus', false)
        PZFX.UI.Hud.LoadMenu()

        PZFX.GlobalBucket = lib.callback.await('pzfx:getPlayerBucket', false)
        PZFX.Player.SetupSpellLevels()
    end)
end

RegisterCommand('show', function()
    PZFX.UI.Enabled = true
    PZFX.UI.Hud.Show()
end)

RegisterCommand('close', function()
    PZFX.UI.Enabled = false
    PZFX.UI.Hud.Hide()
end)

-- UI

RegisterNUICallback('SavePosition', function(data)
    PZFX.Player.Settings.left = data.left
    PZFX.Player.Settings.right = data.right
    PZFX.Player.Settings.top = data.top
    TriggerServerEvent("pzfx:hudsettings", PZFX.Player.Settings)
end)

function PZFX.UI.Hud.UpdateSettings()
    SendNUIMessage({
        type = 'UpdateUI',
        settings = PZFX.Player.Settings
    })
end

function PZFX.UI.Hud.UpdatePosition()
    SendNUIMessage({
        type = 'UpdatePositionUI',
        settings = PZFX.Player.Settings
    })
end

function PZFX.UI.Hud.Show(isClass)
    SendNUIMessage({
        type = 'ActiveSpellUI',
        data = json.encode(PZFX.Player.Spells),
        settings = PZFX.Player.Settings,
        isClass = isClass
    })

    -- class mode is active
    if isClass then
        exports['pzfx']:RunaOn(json.encode(ConfigClasses['active_class']['active_class']))
    end

    Wait(200)
    PZFX.UI.Hud.UpdateSettings()
end

function PZFX.UI.Hud.ShowClassicBar()
    SendNUIMessage({
        type = 'ShowUI',
        data = {}
    })
    for _, spell in pairs(PZFX.Player.Spells) do
        if spell.learned == true and not spell.disabled then
            PZFX.Player.AddKeyBind(spell)
        end
    end
end

function PZFX.UI.Hud.Hide()
    SendNUIMessage({
        type = 'ClearUI',
        data = {}
    })
end

function PZFX.UI.Hud.HideClassic()
    SendNUIMessage({
        type = 'ClearUIClassic',
        data = {}
    })
end

function PZFX.UI.Hud.ShowSkills()
    SendNUIMessage({
        type = 'ShowUISkills',
        data = {}
    })
    for _, spell in pairs(PZFX.Player.Spells) do
        if spell.learned == true and spell.isClasse then
            PZFX.Player.AddKeyBind(spell)
        end
    end
end

function PZFX.UI.Hud.HideSkills()
    SendNUIMessage({
        type = 'ClearUISkills',
        data = {}
    })
end

-- rune system
function PZFX.RunaOn(spell)
    SendNUIMessage({
        type = 'RunaOn',
        data = spell
    })
end

function PZFX.RunaOff(spell)
    SendNUIMessage({
        type = 'RunaOff',
        data = spell
    })
end

--

function PZFX.UI.Hud.HideSingleSpell2(spellId)
    SendNUIMessage({
        type = 'HideSpellUI2',
        data = spellId
    })
end

function PZFX.UI.Hud.HideSingleSpell(spellId)
    SendNUIMessage({
        type = 'HideSpellUI2',
        data = spellId
    })
end

function PZFX.UI.Hud.ShowSingleSpell(spellId)
    SendNUIMessage({
        type = 'ShowSpellUI2',
        data = spellId
    })
end

function PZFX.UI.Hud.ShowSingleSpell2(spellId)
    SendNUIMessage({
        type = 'ShowSpellUI2',
        data = spellId
    })
end

function PZFX.Player.Rollback(spell)
    -- transform check
    if PZFX.Player.CheckCreatura and spell.id == 'transform' and not exports['transform']:IsTrasformed() then
        PZFX.Player.RemoveAllKeyBinds()

        for key, spell in pairs(PZFX.Player.Spells) do
            if spell.id ~= 'transform' and spell.creature then
                spell.disabled = false
            end

            if spell.id ~= 'transform' and not spell.disabled and not spell.creature then
                spell.disabled = true
                spell.rollback = 1
            end
        end

        TriggerServerEvent('pzfx:learn', PZFX.Player.Spells)
        PZFX.Player.MapSpellKeys()
        PZFX.UI.Hud.Show()
        Wait(500)
    end

    if PZFX.Player.CheckCreatura and spell.id == 'transform' and exports['transform']:IsTrasformed() then
        PZFX.Player.RemoveAllKeyBinds()

        for key, spell in pairs(PZFX.Player.Spells) do
            -- disable spell creature form
            if spell.id ~= 'transform' and spell.creature then
                spell.disabled = true
            end

            -- enabled spell human form ( roollback )
            if spell.id ~= 'transform' and spell.rollback == 1 then
                spell.disabled = false
                spell.rollback = 0
            end
        end

        TriggerServerEvent('pzfx:learn', PZFX.Player.Spells)
        PZFX.Player.MapSpellKeys()
        PZFX.UI.Hud.Show()
        Wait(500)
    end
end

function AntiSpamThread()
    CreateThread(function()
        local active = true
        local time = Config.AntiSpamTime or 100
        SetTimeout(time, function()
            active = false
        end)
        while active do
            DisableControlAction(0, Config.KeySpell, true)
            DisableControlAction(0, 38, true)
            DisableControlAction(0, 176, true)
            Wait(0)
        end
    end)
end

-- Player
function PZFX.Player.AddKeyBind(spell)
    local keybind = lib.addKeybind({
        name = ('spell%s'):format(spell.sort),
        description = spell.id,
        defaultKey = tostring(spell.sort),
        onPressed = function()
            if PZFX.UI.Enabled then
                if Config.KeySpell then
                    if Config.Debug then print("[PZFX] Required Creature: ", spell.creature) end
                    if Config.Debug then print("[PZFX] ONLY CLASS SPELL: ", PZFX.ONLY_CLASS) end
                    if Config.Debug then print("[PZFX] Check Creatura: ", PZFX.Player.CheckCreatura) end
                    --if Config.Debug then print("[PZFX] IS TRANSFORMED: ", exports['transform']:IsTrasformed()) end
                    if Config.Debug then print("[PZFX] Spell: ", json.encode(spell)) end
                    if IsControlPressed(0, Config.KeySpell) then
                        PZFX.Player.CurrentSpell = spell
                        if not IsPedDeadOrDying(cache.ped, true) then
                            -- PZFX SKILLS FIX

                            if spell.id == 'transform' and not exports['transform']:IsTrasformed() then
                                PZFX.Player.FixKeyBinds()
                            end

                            -- can cast only if actived by active_class spell
                            if spell.id == 'active_class' and exports['transform']:IsTrasformed() then
                                return
                            end

                            if PZFX.ONLY_CLASS or spell.id == 'active_class' then
                                if spell.isClasse then
                                    TriggerEvent(GetCurrentResourceName() .. tostring(':' .. spell.id)) -- is the number of key 1,2,3,4,5...
                                end
                                return
                            end

                            -- hide / show human and creature spell
                            if PZFX.Rollback then
                                PZFX.Player.Rollback(spell)
                            end

                            local checkMuta = nil

                            if Config.CHECK_MUTA then
                                checkMuta = exports['muta']:GetPlayerMutaInfo()
                            end

                            if Config.Debug then print('[PZFX] CheckMuta : ', json.encode(checkMuta)) end

                            if not spell.isClasse then
                                if checkMuta and checkMuta.isMuta then
                                    if lib.table.contains(checkMuta.spells, spell.id) or spell.id == 'transform' or spell.id == 'muta' then
                                        TriggerEvent(GetCurrentResourceName() .. tostring(':' .. spell.id)) -- is the number of key 1,2,3,4,5...
                                    end
                                else
                                    if PZFX.Player.CheckCreatura and spell.id ~= 'transform' and spell.id ~= 'muta' and spell.creature then
                                        -- check trasformato
                                        if exports['transform']:IsTrasformed() then
                                            TriggerEvent(GetCurrentResourceName() .. tostring(':' .. spell.id)) -- is the number of key 1,2,3,4,5...
                                        else
                                            lib.notify(Messages.Notify.CantDo)
                                        end
                                    else
                                        TriggerEvent(GetCurrentResourceName() .. tostring(':' .. spell.id)) -- is the number of key 1,2,3,4,5...
                                    end
                                end
                            end
                        else
                            lib.notify(Messages.Notify.isDead)
                        end
                    end
                    AntiSpamThread()
                else
                    if Config.Debug then print("[PZFX] ONLY CLASS SPELL: ", PZFX.ONLY_CLASS) end
                    if not IsPedDeadOrDying(cache.ped, true) then
                        PZFX.Player.CurrentSpell = spell

                        if spell.id == 'transform' and not exports['transform']:IsTrasformed() then
                            PZFX.Player.FixKeyBinds()
                        end

                        -- can cast only if actived by active_class spell
                        if spell.id == 'active_class' and exports['transform']:IsTrasformed() then
                            return
                        end

                        if PZFX.ONLY_CLASS or spell.id == 'active_class' then
                            if spell.isClasse then
                                TriggerEvent(GetCurrentResourceName() .. tostring(':' .. spell.id)) -- is the number of key 1,2,3,4,5...
                            end
                            return
                        end

                        -- hide / show human and creature spell
                        if PZFX.Rollback then
                            PZFX.Player.Rollback(spell)
                        end

                        local checkMuta = nil

                        if Config.CHECK_MUTA then
                            checkMuta = exports['muta']:GetPlayerMutaInfo()
                        end

                        if Config.Debug then print('[PZFX] CheckMuta : ', json.encode(checkMuta)) end

                        if not spell.isClasse then
                            if checkMuta and checkMuta.isMuta then
                                if lib.table.contains(checkMuta.spells, spell.id) or spell.id == 'transform' or spell.id == 'muta' then
                                    TriggerEvent(GetCurrentResourceName() .. tostring(':' .. spell.id)) -- is the number of key 1,2,3,4,5...
                                end
                            else
                                if PZFX.Player.CheckCreatura and spell.id ~= 'transform' and spell.id ~= 'muta' and spell.creature then
                                    -- check trasformato
                                    if exports['transform']:IsTrasformed() then
                                        TriggerEvent(GetCurrentResourceName() .. tostring(':' .. spell.id)) -- is the number of key 1,2,3,4,5...
                                    else
                                        lib.notify(Messages.Notify.CantDo)
                                    end
                                else
                                    TriggerEvent(GetCurrentResourceName() .. tostring(':' .. spell.id)) -- is the number of key 1,2,3,4,5...
                                end
                            end
                        end
                    else
                        lib.notify(Messages.Notify.isDead)
                    end
                    AntiSpamThread()
                end
            end
        end
    })
    keybind:disable(false)
    table.insert(PZFX.Player.KeyBinds, keybind)
end

function PZFX.Player.MapSpellKeys(isClasse)
    for _, spell in pairs(PZFX.Player.Spells) do
        if spell.learned == true and not spell.disabled then
            PZFX.Player.AddKeyBind(spell)
        end
    end
    if not isClasse then
        PZFX.UI.Hud.Hide()
    end
end

function PZFX.Player.RemoveAllKeyBinds()
    if #PZFX.Player.KeyBinds > 0 then
        for _, keybind in pairs(PZFX.Player.KeyBinds) do
            keybind:disable(true)
            table.remove(PZFX.Player.KeyBinds, _)
        end
    end
end

function PZFX.Player.RemoveKeyBind(keybindName)
    for i, keybind in pairs(PZFX.Player.KeyBinds) do
        if keybind.name == keybindName or keybind.description == keybindName then
            keybind:disable(true)
            table.remove(PZFX.Player.KeyBinds, i)
        end
    end
end

exports('RemoveKeyBind', PZFX.Player.RemoveKeyBind)

local function countLearned()
    local count = 0
    for _, spell in pairs(PZFX.Player.Spells) do
        if not spell.disabled and spell.id ~= 'transform' then count = count + 1 end
    end
    return count
end

function PZFX.Player.LearnSpell2(spellId, creatureLock, toSpellbook, playerRace, isClasse, keybind)
    local SpellToLearn = PZFX.Spellbook.Spells[spellId] --cfg
    local job = {}
    local checked = false
    if Config.Debug then print("[PZFX] Spell to learn ", json.encode(SpellToLearn)) end
    -- check spell exist
    if SpellToLearn ~= nil then
        if Config.CheckClassAsJob then
            if Config.Framework == 'ESX' then
                job = ESX.PlayerData.job
            end
            if Config.Framework == 'QB' then
                local Player = QBCore.Functions.GetPlayerData()
                job.name = Player.job.name
                job.grade = Player.job.grade.level or 0
            end
            if Config.Framework == 'ST' then
                -- DO YOUR JOB CHECK
            end
            -- check job
            if lib.table.contains(SpellToLearn.classes, job.name) and lib.table.contains(SpellToLearn.grades, job.grade) then
                checked = true
            else
                checked = false
                if Config.CoreShowNotify then lib.notify(Messages.Notify.NoSpell) end
            end
        else
            checked = true
        end

        if checked then
            -- check spell already know
            for _, learned in pairs(PZFX.Player.Spells) do
                if learned.id == spellId then
                    lib.notify(Messages.Notify.AkSpell)
                    return
                end
            end
            if isClasse then
                SpellToLearn[spellId].isClasse = true
            end
            -- learn spell
            if creatureLock then
                SpellToLearn[spellId].creature = true
                if Config.Debug then print("[PZFX] Learn Spell for creature: ", json.encode(SpellToLearn[spellId])) end
            end
            -- on off image setup
            if SpellToLearn[spellId].off then
                if Config.Debug then print('[PZFX] The spell: ' .. spellId .. ' has two images OFF and ON') end
                SpellToLearn[spellId].src = SpellToLearn[spellId].off
            end

            if (PZFX.MaxSpells <= countLearned() or toSpellbook) then
                SpellToLearn[spellId].disabled = true
                lib.notify(Messages.Notify.ToSpellBoook)
            else
                --lib.notify(Messages.Notify.LearnSpell)
            end

            -- custom spell for each race (check cfg_game.lua)
            local Icons = Config.Icons
            if Icons and playerRace then
                if Icons[playerRace] then
                    if Icons[playerRace][spellId] then
                        if Config.Debug then print('[PZFX] The spell: ' .. spellId .. ' has custom img') end
                        SpellToLearn[spellId].src = Icons[playerRace][spellId]
                    end
                end
            end

            if keybind then
                SpellToLearn[spellId].sort = keybind or SpellToLearn[spellId].sort
            end

            table.insert(PZFX.Player.Spells, SpellToLearn[spellId])


            TriggerServerEvent('pzfx:learn', PZFX.Player.Spells)
            if Config.CoreShowNotify then lib.notify(Messages.Notify.LearnSpell) end
            -- reload
            PZFX.Player.MapSpellKeys(isClasse)
            PZFX.UI.Hud.Show(isClasse)
        else
            lib.notify(Messages.Notify.JobInvalid)
        end
    end

    exports['pzfx']:SetIsCasting(false)
    ResetCds()
end

function PZFX.Player.UnlearnAll()
    PZFX.Player.Spells = {}
    TriggerServerEvent('pzfx:learn', PZFX.Player.Spells)
    lib.notify(Messages.Notify.UnlearnAll)
end

function PZFX.Player.SetupSpellLevels()
    for _, spell in pairs(PZFX.Player.Spells) do
        exports['pzfx']:SetSpell(spell, true)
    end
end

RegisterNetEvent("pzfx:learnspell", function(spellId, lockC)
    -- reset to deafault lvl
    if ValidateSpellLevel(spellId, 1) then
        ForceSpellLvl(spellId, 1)
    end
    local lockCreatura = lockC or false
    PZFX.Player.LearnSpell2(spellId, lockCreatura)
end)

RegisterNetEvent("pzfx:learnspellclass", function(spellId, lockC)
    PZFX.Player.LearnSpell2(spellId, nil, nil, nil, true)
end)

RegisterNetEvent("pzfx:reloadspells", function(spells)
    if Config.Debug then print('reload:', json.encode(spells)) end
    PZFX.Player.RemoveAllKeyBinds()
    PZFX.Player.Spells = spells or {}
    PZFX.Player.MapSpellKeys()
    PZFX.UI.Hud.Hide()
    PZFX.UI.Hud.Show()
    if Config.CoreShowNotify then lib.notify(Messages.Notify.UnLearnSpell) end
end)

-- RegisterCommand('lspell', function(_, args)
--     local classId = args[1]
--     local spellId = args[2]
--     PZFX.Player.LearnSpell(classId, spellId)
-- end)

-- Menu
DRAG_MENU = false
IS_SHOWED_MENU = false
function DragSpellsHUD()
    if DRAG_MENU then
        PZFX.UI.Hud.UpdatePosition()
    end
    DRAG_MENU = not DRAG_MENU
    SetNuiFocus(DRAG_MENU, DRAG_MENU)
end

RegisterCommand('draghud', function()
    DragSpellsHUD()
end)

RegisterCommand('uspells', function(_, args)
    PZFX.Player.UnlearnAll()
    PZFX.Player.RemoveAllKeyBinds()
    PZFX.UI.Hud.Show()
end)

RegisterCommand('bspell', function(_, args)
    local spellId = args[1]
    local key = args[2]
    TriggerServerEvent("pzfx:bspell", spellId, key)
end)

RegisterCommand('lvlspell', function(_, args)
    local spellId = args[1]
    local lvl = args[2]
    TriggerServerEvent("pzfx:lvlspell", spellId, lvl)
end)

function PZFX.Player.UnlearnSpell(spellId)
    TriggerServerEvent('pzfx:uspell', spellId)
    -- removing by desription because name is spell1,spell2,spell3... and the description is the spellId
    PZFX.Player.RemoveKeyBind(spellId)
end

function PZFX.Player.SetCheckCreatura(value)
    PZFX.Player.CheckCreatura = value
end

function PZFX.Player.BindSpell(spellId, key)
    TriggerServerEvent("pzfx:bspell", spellId, key)
end

function LearnSpellUI()
    local spells = {}
    for _, spell in pairs(PZFX.SpellList) do
        table.insert(spells, { value = spell, label = spell })
    end
    if #spells then
        local input = lib.inputDialog('Learn Spell', {
            { type = 'select', label = 'Spell', description = 'All spells', required = true, options = spells },
            { type = 'input',  label = 'key',   description = 'Key',        required = true } })

        if not input then return end
        PZFX.Player.LearnSpell2(input[1])
        Wait(1000)
        TriggerServerEvent("pzfx:bspell", input[1], input[2])
    end
end

function PZFX.Player.LevelUpSpell(spellId, lvl)
    if ValidateSpellLevel(spellId, lvl) then
        TriggerServerEvent("pzfx:lvlspell", spellId, lvl)
        local messsage = {
            title = 'Spell ' .. spellId,
            description = 'Level changed to: ' .. lvl,
            type = 'success'
        }
        lib.notify(messsage)
    else
        lib.notify(Messages.Notify.NoValidLvl)
    end
end

RegisterCommand('bspell2', function(_, args)
    BindSpell()
end)

function ValidateSpellLevel(spellid, lvl)
    local check = false
    for _, spellLevels in pairs(SpellLevel) do
        if _ == spellid then
            for level, params in pairs(spellLevels) do
                if level == lvl then
                    check = true
                end
            end
        end
    end
    return check
end

-- SPELLBOOK v.0.0.1 ( BETA )
local function getDisabled(spell)
    local v = ''
    if spell.disabled then v = '🔴 disabled' else v = '🟢 enabled' end
    return v
end

local function getSpellbookOpt()
    local options = {}
    for _, spell in pairs(PZFX.Player.Spells) do
        if PZFX.Player.CheckCreatura and exports['transform']:IsTrasformed() then
            if spell.creature then
                table.insert(options,
                    {
                        label = "✨ " .. string.upper(spell.id),
                        description = getDisabled(spell),
                        checked = not spell
                            .disabled,
                        args = { sort = spell.sort, id = spell.id }
                    })
            end
        else
            if not spell.creature then
                table.insert(options,
                    {
                        label = "✨ " .. string.upper(spell.id),
                        description = getDisabled(spell),
                        checked = not spell
                            .disabled,
                        args = { sort = spell.sort, id = spell.id }
                    })
            end
        end
    end
    return options
end

function PZFX.Player.CanLearn()
    local count = countLearned()
    return count < PZFX.MaxSpells
end

function PZFX.Player.EnableDisableSpell(spellId, check, menu_index)
    PZFX.Player.RemoveAllKeyBinds()
    if Config.Debug then
        print('######## SPELLBOOK OLD ############')
        print(json.encode(PZFX.Player.Spells))
    end
    for key, spell in pairs(PZFX.Player.Spells) do
        if spell.id == spellId then
            spell.disabled = not check
        end
    end
    if Config.Debug then
        print('######## SPELLBOOK NEW ############')
        print(json.encode(PZFX.Player.Spells))
    end
    TriggerServerEvent('pzfx:learn', PZFX.Player.Spells)
    PZFX.Player.MapSpellKeys()
    PZFX.UI.Hud.Show()
    SpellBook()
end

local SPELLBOK_DONE = false
IS_SPELLBOOK_OPEN = false
function SpellBook()
    lib.hideMenu()
    lib.hideTextUI()
    lib.showTextUI('Spellbook slots: ' .. countLearned() .. '/' .. PZFX.MaxSpells, {
        position = "top-center",
        icon = 'circle-info',
        style = {
            borderRadius = 5,
            backgroundColor = '#000000',
            color = 'white'
        }
    })
    Wait(200)
    if #PZFX.Player.Spells == 0 then return end
    if not SPELLBOK_DONE then
        lib.registerMenu({
            id = 'spellbook_menu_id',
            title = '📖 Spellbook',
            position = 'top-left',
            onSideScroll = function(selected, scrollIndex, args)
                --print("Scroll: ", selected, scrollIndex, args)
            end,
            onSelected = function(selected, secondary, args)
                -- if not secondary then
                --     print("Normal button")
                -- else
                --     if args.isCheck then
                --         print("Check button")
                --     end
                --     if args.isScroll then
                --         print("Scroll button")
                --     end
                -- end
                -- print(selected, secondary, json.encode(args, { indent = true }))
            end,
            onCheck = function(selected, checked, args)
                if checked then
                    if PZFX.Player.CanLearn() then
                        PZFX.Player.EnableDisableSpell(args.id, checked, selected)
                    else
                        SpellBook()
                        PZFX.PlaySound(0, 'error')
                    end
                else
                    PZFX.Player.EnableDisableSpell(args.id, checked, selected)
                end
            end,
            onClose = function(keyPressed)
                IS_SPELLBOOK_OPEN = false
                if keyPressed then
                    PZFX.Game.Utils.DeleteProp(PZFX.SpellBookProp,
                        { dict = 'cellphone@', clip = 'cellphone_text_read_base' })
                end
                lib.hideTextUI()
            end,
            options = getSpellbookOpt()
        }, function(selected, scrollIndex, args)
            --print(selected, scrollIndex, args)
        end)
    else
        lib.setMenuOptions('spellbook_menu_id', getSpellbookOpt())
    end

    lib.showMenu('spellbook_menu_id')

    SPELLBOK_DONE = true
    IS_SHOWED_MENU = false
end

function LevelUpSpell()
    local spells = {}
    local levels = { { value = 2, label = 2 }, { value = 3, label = 3 }, { value = 4, label = 4 }, { value = 5, label = 5 } }
    for _, spell in pairs(PZFX.Player.Spells) do
        table.insert(spells, { value = spell.id, label = spell.id })
    end
    if #spells then
        local input = lib.inputDialog('Level Spell', {
            { type = 'select', label = 'Spell', description = 'Learned spells', required = true, options = spells },
            { type = 'select', label = 'LvL',   description = 'LvLs',           required = true, options = levels } })

        if not input then return end
        PZFX.Player.LevelUpSpell(input[1], input[2])
    end
    IS_SHOWED_MENU = false
end

function BindSpell()
    local spells = {}
    for _, spell in pairs(PZFX.Player.Spells) do
        table.insert(spells, { value = spell.id, label = spell.id })
    end
    if #spells then
        local input = lib.inputDialog('Keybind Spell', {
            { type = 'select', label = 'Spell', description = 'Learned spells', required = true, options = spells },
            { type = 'input',  label = 'key',   description = 'New Key',        required = true } })

        if not input then return end
        TriggerServerEvent("pzfx:bspell", input[1], input[2])
    end
    IS_SHOWED_MENU = false
end

function ChangeHUDSettings()
    local keys = {}
    table.insert(keys, { value = "NO_KEY", label = "NO_KEY" })
    for _, k in pairs(Config.Keys) do
        table.insert(keys, { value = _, label = _ })
    end
    local opt = {
        { value = 'flex', label = "horizontal" },
        { value = 'grid', label = "vertical" },
    }

    local input = lib.inputDialog('Settings', {
        { type = 'slider', label = 'Size',        default = PZFX.Player.Settings.zoom or 1,          description = 'Edit Size',               required = true, min = 0,       max = 3, step = 0.1 },
        { type = 'select', label = 'Disposition', default = PZFX.Player.Settings.display or 'flex',  description = 'Vertical or horizontal',  required = true, options = opt },
        { type = 'select', label = 'Combo KEY',   default = PZFX.Player.Settings.combo or "LEFTALT", description = 'Combo KEY to cast spell', required = true, options = keys }
    })

    if not input then return end

    if input[3] and PZFX.Player.Settings.combo ~= input[3] then
        PZFX.Player.RemoveAllKeyBinds()
        PZFX.Player.MapSpellKeys()
        PZFX.UI.Hud.Hide()
        PZFX.UI.Hud.Show()
    end

    PZFX.Player.Settings.zoom = input[1]
    PZFX.Player.Settings.display = input[2]
    PZFX.Player.Settings.combo = input[3] or "LEFTALT"

    TriggerServerEvent("pzfx:hudsettings", PZFX.Player.Settings)
    Wait(200)
    PZFX.UI.Hud.UpdateSettings()
    IS_SHOWED_MENU = false

    lib.notify(Messages.Notify.UpadateSettings)
end

function PZFX.UI.Hud.LoadMenu()
    lib.registerContext({
        id = PZFX.UI.Hud.Menu,
        title = 'PZFX | MENU ⚡',
        onExit = function()
            IS_SHOWED_MENU = false
        end,
        options = {
            {
                title = 'Drag and Drop Spell Bar',
                description = 'Press to drag or drop 🧙‍♂️',
                icon = 'hand',
                disabled = false,
                onSelect = function()
                    DropMsg()
                    DragSpellsHUD()
                end,
            },
            {
                title = 'Spellbook',
                description = 'Configure your magics to use 📖',
                icon = 'book',
                onSelect = function()
                    if #PZFX.Player.Spells == 0 then
                        lib.notify(Messages.Notify.NoSpells)
                        IS_SHOWED_MENU = false
                        return
                    end
                    PZFX.Game.Utils.PlayAnimAfter(PlayerId(), 0, 'cellphone@', 'cellphone_text_read_base',
                        -1,
                        false, 50);
                    local params = {
                        time = 0,
                        prop = PZFX.SpellBookProp,
                        bone = 6286,
                        off = { x = 0.15, y = 0.03, z = -0.065 },
                        rot = { x = 0.0, y = 180.0, z = 90.0 },
                    }
                    PZFX.Game.Utils.AttachProp(params)
                    SpellBook()
                    IS_SPELLBOOK_OPEN = true
                    IS_SHOWED_MENU = false

                    CreateThread(function()
                        while IS_SPELLBOOK_OPEN do
                            PZFX.Game.SpellBookAura()
                            Wait(1900)
                        end
                    end)
                end,
            },
            {
                title = 'Drag and Drop HealthBar',
                description = 'Press to drag or drop 💗',
                icon = 'hand',
                disabled = not Config.PzHud,
                onSelect = function()
                    DropMsg()
                    exports['pz-hud']:DragHpHUD()
                    IS_SHOWED_MENU = false
                end,
            },
            {
                title = 'Key Bind Spell',
                description = 'Change the spell Key Bind 🎮',
                icon = 'circle',
                onSelect = function()
                    BindSpell()
                    IS_SHOWED_MENU = false
                end,
            },
            {
                title = 'Learn Spell',
                description = 'Lern a spell 🧙‍♂️',
                icon = 'hippo',
                disabled = not Config.TestMode,
                onSelect = function()
                    LearnSpellUI()
                    IS_SHOWED_MENU = false
                end,
            },
            {
                title = 'Level Up Spell',
                description = 'Change the spell LVL 💫',
                icon = 'check',
                disabled = not Config.ShowMenuSpellLevel,
                onSelect = function()
                    LevelUpSpell()
                    IS_SHOWED_MENU = false
                end,
            },
            {
                title = 'Settings',
                description = 'Customize HUD style and Combo Key ⚙️',
                icon = 'edit',
                onSelect = function()
                    ChangeHUDSettings()
                    IS_SHOWED_MENU = false
                end,
            }
        }
    })
    lib.addKeybind({
        name = ('hotkey%s'):format(Config.KeyMenu),
        description = 'PZFX_MENU',
        defaultKey = tostring(Config.KeyMenu),
        onPressed = function()
            if not IS_SHOWED_MENU then
                lib.showContext(PZFX.UI.Hud.Menu)
                IS_SHOWED_MENU = true
            end
        end
    })
end

function DropMsg()
    local textOpt = {
        position = "top-center",
        icon = 'circle-info',
        style = {
            borderRadius = 5,
            backgroundColor = '#000000',
            color = 'white'
        },
    }
    lib.showTextUI('Drag and press F4 to drop', textOpt)
end

RegisterNUICallback('DropMenu', function(data)
    DragSpellsHUD()
    IS_SHOWED_MENU = false
    lib.hideTextUI()
end)

function PZFX.PlaySound(x, id)
    local time = x or 0
    CreateThread(function()
        SetTimeout(time, function()
            if Config.Sound then SendNUIMessage({ type = 'PlaySound', data = id }) end
        end)
    end)
end

-- FIX KEY BINDS FOR PZFX-SKILLS AND CREATURES
function PZFX.Player.FixKeyBinds()
    local ids = {}
    for key, spell in pairs(PZFX.Player.Spells) do
        if spell.isClasse and spell.id ~= 'active_class' then
            RemoveKey('spell' .. spell.sort, spell.id)
            table.insert(ids, spell.sort)
        end
    end

    for key, spell in pairs(PZFX.Player.Spells) do
        if spell.creature then
            local isClasse = spell.isClasse or false
            if not isClasse then
                PZFX.Player.AddKeyBind(spell)
            end
        end
    end
end

function RemoveKey(name, des)
    for i, keybind in pairs(PZFX.Player.KeyBinds) do
        if keybind.name == name and keybind.description == des then
            keybind:disable(true)
        end
    end
end

exports('PlaySound', PZFX.PlaySound)
exports('GetCurrentSpell', function() return PZFX.Player.CurrentSpell end)
exports('GlobalBucket', function() return PZFX.GlobalBucket end)
exports('RunaOff', PZFX.RunaOff)
exports('RunaOn', PZFX.RunaOn)
exports('LearnSpell', PZFX.Player.LearnSpell2)
exports('UnlearnSpell', PZFX.Player.UnlearnSpell)
exports('UnlearnAll', PZFX.Player.UnlearnAll)
exports('BindSpell', PZFX.Player.BindSpell)
exports('LevelUpSpell', PZFX.Player.LevelUpSpell)
exports('HideSpell', PZFX.UI.Hud.HideSingleSpell)
exports('ShowSpell', PZFX.UI.Hud.ShowSingleSpell)
exports('SetCheckCreatura', PZFX.Player.SetCheckCreatura)
exports('getSpellBook', function() return PZFX.Spellbook end)
exports('getPlayerSpells', function() return PZFX.Player.Spells end)
exports('FixKeyBinds', PZFX.Player.FixKeyBinds)

RegisterCommand('cleanmem', function()
    CleanMemory()
end)

function CleanMemory()
    print('[PZFX] Clean memory forced')
    collectgarbage("collect")
end

function containsDuplicates(t)
    local seen = {}
    for _, value in ipairs(t) do
        if seen[value] then
            return true -- Duplicato trovato
        end
        seen[value] = true
    end
    return false -- Nessun duplicato
end

function PZFX.Spellbook.Get()
    local spells = {}
    for _, s in pairs(PZFX.Spellbook.Spells) do
        table.insert(spells, _)
    end
    return spells
end

exports('GetSpellList', PZFX.Spellbook.Get)
