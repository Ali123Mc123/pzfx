# Keybind guide ESX/QB :video_game:

## :green_circle: ESX + OX INVENTORY

**ox inventory/fxmanifest.lua**
```lua
shared_script {
    '@ox_lib/init.lua',
    '@pzfx/config.lua'
}
```
**ox inventory/client.lua**
*edit code*
```lua
for i = 1, 5 do
        lib.addKeybind({
            name = ('hotkey%s'):format(i),
            description = locale('use_hotbar', i),
            defaultKey = tostring(i),
            onPressed = function()
                if not IsControlPressed(0, Config.KeySpell) then -- ALT KEY
                    if invOpen or IsNuiFocused() or not invHotkeys then return end
                        useSlot(i)
                end
            end
        })
end
```

## :red_circle: QB 

**qb-inventory/fxmanifest.lua**
```lua
shared_script {
    '@ox_lib/init.lua',
}
```
**qb-inventory\config\config.lua**
*add KeySpell attribute to the config*
```lua
Config = {
    UseTarget = GetConvar('UseTarget', 'false') == 'true',
    KeySpell = 19, -- https://docs.fivem.net/docs/game-references/controls/
    ...
```
**qb-inventory\client\main.lua**
*edit code*
```lua
for i = 1, 5 do
    RegisterCommand('slot_' .. i, function()
        if not IsControlPressed(0, Config.KeySpell) then -- ALT KEY
            local itemData = PlayerData.items[i]
            if not itemData then return end
            if itemData.type == "weapon" then
                if holdingDrop then
                    return QBCore.Functions.Notify("Your already holding a bag, Go Drop it!", "error", 5500)
                end
            end
            TriggerServerEvent('qb-inventory:server:useItem', itemData)
        end
    end, false)
    RegisterKeyMapping('slot_' .. i, Lang:t('inf_mapping.use_item') .. i, 'keyboard', i)
end
```
**qb-target\init.lua**
*edit code*
```lua
Config.DisableControls = false
```