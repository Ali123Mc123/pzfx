# pzfx
PZFX - FiveM library for Fantasy Server

# admin commands

lspell [idplayer] [spellid] ( lspell 1 fireb )
uspell [idplayer] [spellid] ( uspell 1 fireb )
uspells 

# spell leveling - versionig
In this cfg_spelllevel.lua 
you can define different levels/version of a spell you have purchased. 
You must follow the steps :

Enter in SpellLevel a new table = ex.

```lua
['fireb'] = { ... }
```

inside duplicate the cfg of the spell you want, you must enter level 1 with the default configuration.

Take the 'fireb' below as an example.

!! NEVER CHANGE THE SPELL ID !!

To change the spell level of a player use this export :

```lua
exports['pzfx']:LevelUpSpell(spellid, lvl)
```

For problems please contact me.

# version
PZFX v.2.2.1 18-04-2025