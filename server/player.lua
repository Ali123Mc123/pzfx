local ESX = nil
local QBCore = nil
local SpellList = {}

PZFX = {}
PZFX.Player = {}

function PZFX.Player.GetServerPlayer(src)
    if Config.Framework == 'ESX' then
        local xPlayer = ESX.GetPlayerFromId(tonumber(src))
        return xPlayer
    end

    if Config.Framework == 'QB' then -- QB
        local Player = QBCore.Functions.GetPlayer(tonumber(src))
        return Player
    end

    if Config.Framework == 'ST' then
        return GetPlayerIdentifiers(tonumber(src))[1]
    end

    print('[PZFX] GetServerPlayer - No player found')
    return nil
end


--- security
function PZFX.Player.HasPermission(source)
    if Config.AcePerm then
        -- add_principal identifier.xxxx group.admin
        -- add_ace group.admin pzfx.all allow
        print('[PZFX] Authentication by Ace')
        return IsPlayerAceAllowed(source, "pzfx.all")
    end

    if Config.Framework == 'ESX' then
        local xPlayer = ESX.GetPlayerFromId(source)
        return lib.table.contains(Config.AdminRole, xPlayer.getGroup())
    end

    if Config.Framework == 'QB' then
        local Player = QBCore.Functions.GetPlayer(source)
        local license = Player.PlayerData.license
        return lib.table.contains(Config.AdminLicense, license)
    end

    if Config.Framework == 'ST' then
        local license = GetPlayerIdentifiers(source)[1]
        return lib.table.contains(Config.AdminLicense, license)
    end

    print('[PZFX] HasPermission - missing conditions...')
    return false
end

AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then
        return
    end
    if Config.Framework == 'ESX' then
        print('[PZFX] ESX version started')
        ESX = exports['es_extended']:getSharedObject()
    end
    if Config.Framework == 'QB' then
        print('[PZFX] QB version started')
        QBCore = exports['qb-core']:GetCoreObject()
    end
    if Config.Framework == 'ST' then
        print('[PZFX] ST version started')
    end

    if Config.TestMode then
        local filename = 'spells.txt'
        local lines = readFileLines(filename)

        -- Stampa le righe lette
        for i, line in ipairs(lines) do
            local spell = string.gsub(line, "%s+", "")
            table.insert(SpellList, spell)
        end
    end
end)


AddEventHandler('onResourceStart', function(resourceName)
    if Config.TestMode then
        local filename = 'spells.txt'
        local lines = readFileLines(filename)

        -- Stampa le righe lette
        for i, line in ipairs(lines) do
            local spell = string.gsub(line, "%s+", "")
            table.insert(SpellList, spell)
        end
    end
end)

function RestartSpellsThread()
    CreateThread(function()
        for i, s in ipairs(SpellList) do
            Wait(100)
            StartResource(s)
        end
        print('[PZFX] Restart completed')
    end)
end

RegisterCommand('reloadspells', function(source, args)
    local src = source
    -- do for all framworks...
    if PZFX.Player.HasPermission(src) then
        print('[PZFX] Restarting spells...')
        RestartSpellsThread()
    else
        print('[PZFX] !!! Player: ' .. source .. ' tried an ADMIN COMMAND')
    end
end, true)

-- custom event to reload skin
RegisterServerEvent("pzfx:custom:reloadskin")
AddEventHandler("pzfx:custom:reloadskin", function()
    local src = source
    TriggerClientEvent(Config.ReloadSkinEvent, src)
end)

RegisterCommand('lspell', function(source, args)
    local src = source
    if PZFX.Player.HasPermission(src) then
        local lockC = false
        local targetId = args[1]
        local spellId = args[2]

        if args[3] then
            lockC = true
        end

        TriggerClientEvent('pzfx:learnspell', targetId, spellId, lockC)
    else
        print('[PZFX] !!! Player: ' .. source .. ' tried an ADMIN COMMAND')
    end
end, false)

RegisterCommand('lspellclass', function(source, args)
    local src = source
    if PZFX.Player.HasPermission(src) then
        local lockC = false
        local targetId = args[1]
        local spellId = args[2]

        if args[3] then
            lockC = true
        end

        TriggerClientEvent('pzfx:learnspell', targetId, spellId)
    else
        print('[PZFX] !!! Player: ' .. source .. ' tried an ADMIN COMMAND')
    end
end, false)


RegisterCommand('uspell', function(source, args)
    local src      = source
    local targetId = args[1]
    local spellId  = args[2]
    local player = PZFX.Player.GetServerPlayer(src)

    if PZFX.Player.HasPermission(src) then
        if Config.Framework == 'ESX' then
            local spells = player.getMeta('spells')
            for pos, spell in pairs(spells) do
                if spell.id == spellId then table.remove(spells, pos) end
            end
            player.setMeta('spells', spells)
            TriggerClientEvent('pzfx:reloadspells', targetId, spells)
        end

        if Config.Framework == 'QB' then
            local Player = player
            local spells = Player.PlayerData.metadata['spells']

            for pos, spell in pairs(spells) do
                if spell.id == spellId then table.remove(spells, pos) end
            end

            Player.Functions.SetMetaData('spells', spells)

            Wait(200)
            TriggerClientEvent('pzfx:reloadspells', targetId, spells)
        end

        if Config.Framework == 'ST' then
            local spells = {}
            local identifier = player

            local response = MySQL.query.await('SELECT `spells` FROM `pzfx_players` WHERE `identifier` = ?', {
                identifier
            })

            if response[1]["spells"] then
                spells = json.decode(response[1]["spells"]) or {}
            end

            for pos, spell in pairs(spells) do
                if spell.id == spellId then table.remove(spells, pos) end
            end

            local affectedRows = MySQL.update.await('UPDATE `pzfx_players` SET `spells` = ? WHERE `identifier` = ?', {
                json.encode(spells), identifier
            })

            Wait(200)
            TriggerClientEvent('pzfx:reloadspells', targetId, spells)
        end
    end
end, false)

RegisterServerEvent("pzfx:uspell")
AddEventHandler("pzfx:uspell", function(spellId)
    local src      = source
    local targetId = src
    local spellId  = spellId
    local player   = PZFX.Player.GetServerPlayer(targetId)

    if Config.Framework == 'ESX' then
        local spells = player.getMeta('spells')
        for pos, spell in pairs(spells) do
            if spell.id == spellId then table.remove(spells, pos) end
        end
        player.setMeta('spells', spells)
        TriggerClientEvent('pzfx:reloadspells', targetId, spells)
    end
    if Config.Framework == 'QB' then
        local Player = player
        local spells = Player.PlayerData.metadata['spells']

        for pos, spell in pairs(spells) do
            if spell.id == spellId then table.remove(spells, pos) end
        end

        Player.Functions.SetMetaData('spells', spells)
        Wait(200)
        TriggerClientEvent('pzfx:reloadspells', targetId, spells)
    end
    if Config.Framework == 'ST' then
        local spells = {}

        local response = MySQL.query.await('SELECT `spells` FROM `pzfx_players` WHERE `identifier` = ?', {
            player
        })

        if response[1]["spells"] then
            spells = json.decode(response[1]["spells"]) or {}
        end

        for pos, spell in pairs(spells) do
            if spell.id == spellId then table.remove(spells, pos) end
        end

        local affectedRows = MySQL.update.await('UPDATE `pzfx_players` SET `spells` = ? WHERE `identifier` = ?', {
            json.encode(spells), player
        })

        Wait(200)
        TriggerClientEvent('pzfx:reloadspells', src, spells)
    end
end)

RegisterServerEvent("pzfx:bspell")
AddEventHandler("pzfx:bspell", function(spellId, key)
    local src    = source
    local player = PZFX.Player.GetServerPlayer(src)

    if Config.Framework == 'ESX' then
        local spells = player.getMeta('spells')
        for pos, spell in pairs(spells) do
            if spell.id == spellId then
                table.remove(spells, pos)
                spell.sort = key
                table.insert(spells, spell)
            end
        end
        player.setMeta('spells', spells)
        TriggerClientEvent('pzfx:reloadspells', src, spells)
    end
    if Config.Framework == 'QB' then
        local Player = player
        local spells = Player.PlayerData.metadata['spells']

        for pos, spell in pairs(spells) do
            if spell.id == spellId then
                table.remove(spells, pos)
                spell.sort = key
                table.insert(spells, spell)
            end
        end

        Wait(200)

        Player.Functions.SetMetaData('spells', spells)
        Wait(200)

        TriggerClientEvent('pzfx:reloadspells', src, spells)
    end
    if Config.Framework == 'ST' then
        local spells = {}

        local response = MySQL.query.await('SELECT `spells` FROM `pzfx_players` WHERE `identifier` = ?', {
            player
        })

        if response[1]["spells"] then
            spells = json.decode(response[1]["spells"]) or {}
        end

        for pos, spell in pairs(spells) do
            if spell.id == spellId then
                table.remove(spells, pos)
                spell.sort = key
                table.insert(spells, spell)
            end
        end

        local affectedRows = MySQL.update.await('UPDATE `pzfx_players` SET `spells` = ? WHERE `identifier` = ?', {
            json.encode(spells), player
        })

        Wait(200)
        TriggerClientEvent('pzfx:reloadspells', src, spells)
    end
end)

-- player
RegisterServerEvent('pzfx:learn')
AddEventHandler('pzfx:learn', function(spells)
    if Config.Debug then print('[PZFX] PLayer learn a new spell: ', source) end
    local src = source
    local player = PZFX.Player.GetServerPlayer(src)

    if Config.Debug then print(json.encode(spells)) end

    if Config.Framework == 'ESX' then
        -- learn esx
        player.setMeta('spells', spells)
    end

    if Config.Framework == 'QB' then
        -- learn qb
        local Player = player
        local citizenID = Player.PlayerData.citizenid
        if Config.Debug then print('ID: ', citizenID) end

        Player.Functions.SetMetaData('spells', spells)
    end

    if Config.Framework == 'ST' then
        local identifier = player
        local affectedRows = MySQL.update.await('UPDATE `pzfx_players` SET `spells` = ? WHERE `identifier` = ?', {
            json.encode(spells), identifier
        })
    end
end)


-- STANDALONE EVENTS
if Config.Framework == 'ST' then
    AddEventHandler('playerConnecting', function(name, setKickReason, deferrals)
        deferrals.defer()
        local src = source
        local identifier = GetPlayerIdentifiers(src)[1]

        local success, isPresent = pcall(function()
            return MySQL.scalar.await('SELECT `identifier` FROM `pzfx_players` WHERE `identifier` = ? LIMIT 1', {
                identifier
            })
        end)

        if not success then
            print('Errore durante la selezione:', isPresent)
        else
            print('Is Present:', json.encode(isPresent))
            if isPresent then
                print('User present into pzfx_players: ', identifier)
            else
                local successInsert, id = pcall(function()
                    return MySQL.insert.await('INSERT INTO `pzfx_players` (identifier) VALUES (?)', {
                        identifier
                    })
                end)

                if not successInsert then
                    print('Errore durante l\'inserimento:', id)
                else
                    print('Insert in pzfx_players: ', id)
                end
            end
        end

        deferrals.done()
    end)
end

-- FOR ESX SQL
function InitPlayer(identifier)
    local success, isPresent = pcall(function()
        return MySQL.scalar.await('SELECT `identifier` FROM `pzfx_players` WHERE `identifier` = ? LIMIT 1', {
            identifier
        })
    end)

    if not success then
        print('Errore durante la selezione:', isPresent)
    else
        print('Is Present:', json.encode(isPresent))
        if isPresent then
            print('User present into pzfx_players: ', identifier)
        else
            local successInsert, id = pcall(function()
                return MySQL.insert.await('INSERT INTO `pzfx_players` (identifier) VALUES (?)', {
                    identifier
                })
            end)

            if not successInsert then
                print('Errore durante l\'inserimento:', id)
            else
                print('Insert in pzfx_players: ', id)
            end
        end
    end
end

lib.callback.register('pzfx:st:getSpells2', function(source)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local identifier = xPlayer.getIdentifier()

    -- check or init spells
    InitPlayer(identifier)

    Wait(500)
    local empty = {}
    local response = MySQL.query.await('SELECT `spells` FROM `pzfx_players` WHERE `identifier` = ?', {
        identifier
    })

    if Config.Debug then print("spells", json.encode(response)) end

    if response[1]["spells"] then
        return json.decode(response[1]["spells"]) or empty
    else
        return empty
    end
end)
-----------------
-----------------

lib.callback.register('pzfx:st:getSpells', function(source)
    local src = source
    local identifier = GetPlayerIdentifiers(src)[1]

    local empty = {}
    local response = MySQL.query.await('SELECT `spells` FROM `pzfx_players` WHERE `identifier` = ?', {
        identifier
    })

    if Config.Debug then print("spells", json.encode(response)) end

    if response[1]["spells"] then
        return json.decode(response[1]["spells"]) or empty
    else
        return empty
    end
end)

RegisterServerEvent("pzfx:hudsettings")
AddEventHandler("pzfx:hudsettings", function(settingsNew)
    local src = source
    local player = PZFX.Player.GetServerPlayer(src)

    if Config.Framework == 'ESX' then
        player.setMeta('settings', settingsNew)
    end
    if Config.Framework == 'QB' then
        local Player = player
        Player.Functions.SetMetaData('settings', settingsNew)
    end
    if Config.Framework == 'ST' then
        local identifier = player
        local affectedRows = MySQL.update.await('UPDATE `pzfx_players` SET `settings` = ? WHERE `identifier` = ?', {
            json.encode(settingsNew), identifier
        })
    end
end)

lib.callback.register('pzfx:st:getSettings', function(source)
    local src = source
    local identifier = GetPlayerIdentifiers(src)[1]

    local empty = {}
    local response = MySQL.query.await('SELECT `settings` FROM `pzfx_players` WHERE `identifier` = ?', {
        tostring(identifier)
    })

    if Config.Debug then print("settings", json.encode(response)) end

    if response[1]["settings"] then
        return json.decode(response[1]["settings"]) or empty
    else
        return empty
    end
end)

lib.callback.register('pzfx:getPlayerBucket', function(source)
    local src = source
    local bucket = GetPlayerRoutingBucket(src)
    return bucket
end)

RegisterServerEvent("pzfx:lvlspell")
AddEventHandler("pzfx:lvlspell", function(spellId, lvl)
    local src = source
    local newSpell = nil
    local player = PZFX.Player.GetServerPlayer(src)

    if Config.Framework == 'ESX' then
        local spells = player.getMeta('spells')
        for pos, spell in pairs(spells) do
            if spell.id == spellId then
                table.remove(spells, pos)
                spell.lvl = lvl
                table.insert(spells, spell)
                newSpell = spell
            end
        end
        player.setMeta('spells', spells)
        TriggerClientEvent('pzfx:reloadspells', src, spells)
    end
    if Config.Framework == 'QB' then
        local Player = player

        local spells = Player.PlayerData.metadata['spells']

        for pos, spell in pairs(spells) do
            if spell.id == spellId then
                table.remove(spells, pos)
                spell.lvl = lvl
                table.insert(spells, spell)
                newSpell = spell
            end
        end

        Wait(200)

        Player.Functions.SetMetaData('spells', spells)
        Wait(200)

        TriggerClientEvent('pzfx:reloadspells', src, spells)
    end
    if Config.Framework == 'ST' then
        local identifier = player

        local spells = {}

        local response = MySQL.query.await('SELECT `spells` FROM `pzfx_players` WHERE `identifier` = ?', {
            identifier
        })

        if response[1]["spells"] then
            spells = json.decode(response[1]["spells"]) or {}
        end

        for pos, spell in pairs(spells) do
            if spell.id == spellId then
                table.remove(spells, pos)
                spell.lvl = lvl
                table.insert(spells, spell)
                newSpell = spell
            end
        end

        local affectedRows = MySQL.update.await('UPDATE `pzfx_players` SET `spells` = ? WHERE `identifier` = ?', {
            json.encode(spells), identifier
        })

        Wait(200)
        TriggerClientEvent('pzfx:reloadspells', src, spells)
    end
    Wait(500)
    TriggerClientEvent("pzfx:spell:setspell", src, newSpell)
end)
-- creare la table pzfx_levelup che contiene il livello e i parametri custom di una spell

lib.callback.register('pzfx:getSpellList', function(source)
    return SpellList
end)


-- test mode utils
function readFileLines(filename)
    local file = LoadResourceFile(GetCurrentResourceName(), filename)
    local lines = {}

    if file then
        for line in file:gmatch("[^\r\n]+") do
            table.insert(lines, line)
        end
    else
        print("Impossibile aprire il file: " .. filename)
    end

    return lines
end
