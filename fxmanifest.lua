fx_version 'cerulean'

game 'gta5'

description 'PZFX'
lua54 'yes'
version '2.4.0'
author 'PZ-DEV'

shared_scripts {
    '@es_extended/imports.lua',
    '@es_extended/locale.lua',
    '@ox_lib/init.lua',
    'config.lua',
    'cfg_game.lua',
    'cfg_spellbook.lua',
    'cfg_spelllevel.lua',
    'cfg_classes.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/main.lua',
    'server/player.lua'
}

client_scripts {
    'client/functions.lua',
    'client/player.lua',
    'client/game.lua',
    'client/spellbook.lua',
    'client/spells/core.lua',
    'client/test.lua',
}

ui_page 'html/index.html'

files {
    'html/**',
    'stream/**'
}

escrow_ignore {
    'config.lua',
    'cfg_game.lua',
    "cfg_spellbook.lua",
    "cfg_spelllevel.lua",
    "cfg_classes.lua",
    "client/test.lua",
    "client/player.lua",
    "server/player.lua",
    'html/*/**',
    'html/**'
}

dependency '/assetpacks'