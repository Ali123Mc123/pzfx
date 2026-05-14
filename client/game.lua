-- [AI CLEANUP] Decompiled Lua - Fix these:
-- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
-- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
-- 3. Replace goto/label with while/repeat-until where possible
-- 4. Remove decompiler comments, add meaningful ones
-- 5. Fix indentation and formatting

local SHX0_1, SHX1_1, SHX2_1, SHX3_1, SHX4_1, SHX5_1, SHX6_1, SHX7_1, SHX8_1, SHX9_1, SHX10_1, SHX11_1, SHX12_1
SHX0_1 = exports
SHX0_1 = SHX0_1.pzfx
SHX1_1 = SHX0_1
SHX0_1 = SHX0_1.InjectLib
SHX0_1 = SHX0_1(SHX1_1)
PZFX = SHX0_1
SHX0_1 = nil
SHX1_1 = nil
SHX2_1 = Config
SHX2_1 = SHX2_1.Framework
if "ESX" == SHX2_1 then
  SHX2_1 = exports
  SHX2_1 = SHX2_1.es_extended
  SHX3_1 = SHX2_1
  SHX2_1 = SHX2_1.getSharedObject
  SHX2_1 = SHX2_1(SHX3_1)
  SHX0_1 = SHX2_1
end
SHX2_1 = Config
SHX2_1 = SHX2_1.Framework
if "QB" == SHX2_1 then
  SHX2_1 = exports
  SHX2_1 = SHX2_1["qb-core"]
  SHX3_1 = SHX2_1
  SHX2_1 = SHX2_1.GetCoreObject
  SHX2_1 = SHX2_1(SHX3_1)
  SHX1_1 = SHX2_1
end
SHX2_1 = PZFX
SHX3_1 = {}
SHX2_1.Game = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
SHX3_1 = {}
SHX2_1.Creatures = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
SHX3_1 = {}
SHX2_1.Utils = SHX3_1
function SHX2_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2
  SHX3_2 = SHX2_2 or nil
  if not SHX2_2 then
    SHX3_2 = SHX0_2.dmg
  end
  SHX4_2 = pairs
  SHX5_2 = SHX1_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2 = SHX4_2(SHX5_2)
  for SHX8_2, SHX9_2 in SHX4_2, SHX5_2, SHX6_2, SHX7_2 do
    SHX10_2 = SHX9_2.id
    if "split" == SHX10_2 then
      SHX10_2 = tonumber
      SHX11_2 = SHX0_2.dmg
      SHX10_2 = SHX10_2(SHX11_2)
      SHX11_2 = tonumber
      SHX12_2 = SHX9_2.value
      SHX11_2 = SHX11_2(SHX12_2)
      SHX3_2 = SHX10_2 / SHX11_2
    end
  end
  SHX4_2 = math
  SHX4_2 = SHX4_2.floor
  SHX5_2 = SHX3_2
  return SHX4_2(SHX5_2)
end
FilterDmg = SHX2_1
function SHX2_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2
  SHX3_2 = SHX2_2 or nil
  if not SHX2_2 then
    SHX3_2 = SHX0_2.dmg
  end
  if SHX1_2 then
    SHX4_2 = pairs
    SHX5_2 = SHX1_2
    SHX4_2, SHX5_2, SHX6_2, SHX7_2 = SHX4_2(SHX5_2)
    for SHX8_2, SHX9_2 in SHX4_2, SHX5_2, SHX6_2, SHX7_2 do
      SHX10_2 = SHX9_2.id
      if "boost" == SHX10_2 then
        SHX10_2 = tonumber
        SHX11_2 = SHX0_2.dmg
        SHX10_2 = SHX10_2(SHX11_2)
        SHX11_2 = tonumber
        SHX12_2 = SHX0_2.dmg
        SHX11_2 = SHX11_2(SHX12_2)
        SHX12_2 = SHX9_2.value
        SHX11_2 = SHX11_2 / SHX12_2
        SHX3_2 = SHX10_2 + SHX11_2
        SHX10_2 = Config
        SHX10_2 = SHX10_2.Debug
        if SHX10_2 then
          SHX10_2 = print
          SHX11_2 = SHX0_2.id
          SHX12_2 = SHX3_2
          SHX10_2(SHX11_2, SHX12_2)
        end
      end
      SHX10_2 = SHX9_2.id
      if "add" == SHX10_2 then
        SHX10_2 = SHX9_2.combat
        if not SHX10_2 then
          SHX10_2 = tonumber
          SHX11_2 = SHX0_2.dmg
          SHX10_2 = SHX10_2(SHX11_2)
          SHX11_2 = SHX9_2.value
          SHX3_2 = SHX10_2 + SHX11_2
        else
          SHX10_2 = SHX9_2.combat
          if SHX10_2 then
            SHX10_2 = SHX0_2.hitsound
            if SHX10_2 then
              SHX10_2 = tonumber
              SHX11_2 = SHX0_2.dmg
              SHX10_2 = SHX10_2(SHX11_2)
              SHX11_2 = SHX9_2.value
              SHX3_2 = SHX10_2 + SHX11_2
            end
          end
        end
        SHX10_2 = Config
        SHX10_2 = SHX10_2.Debug
        if SHX10_2 then
          SHX10_2 = print
          SHX11_2 = SHX0_2.id
          SHX12_2 = SHX3_2
          SHX10_2(SHX11_2, SHX12_2)
        end
      end
    end
  end
  SHX4_2 = math
  SHX4_2 = SHX4_2.floor
  SHX5_2 = SHX3_2
  return SHX4_2(SHX5_2)
end
UpdateDmg = SHX2_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2
  SHX4_2 = SHX2_2 or nil
  if not SHX2_2 then
    SHX4_2 = 10000
  end
  SHX5_2 = GetEntityCoords
  SHX6_2 = cache
  SHX6_2 = SHX6_2.ped
  SHX5_2 = SHX5_2(SHX6_2)
  SHX6_2 = vector3
  SHX7_2 = SHX5_2.x
  SHX8_2 = SHX5_2.y
  SHX9_2 = SHX5_2.z
  SHX10_2 = tonumber
  SHX11_2 = SHX3_2
  SHX10_2 = SHX10_2(SHX11_2)
  SHX9_2 = SHX9_2 + SHX10_2
  SHX6_2 = SHX6_2(SHX7_2, SHX8_2, SHX9_2)
  SHX5_2 = SHX6_2
  SHX6_2 = TriggerServerEvent
  SHX7_2 = "pzfx:magic"
  SHX8_2 = SHX5_2
  SHX9_2 = SHX0_2
  SHX10_2 = SHX1_2
  SHX11_2 = 2.5
  SHX12_2 = SHX4_2
  SHX13_2 = 0
  SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2)
end
SHX2_1.SelfSpell = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2
  SHX2_2 = SHX0_2.time
  if not SHX2_2 then
    SHX2_2 = 1000
  end
  SHX3_2 = PZFX
  SHX3_2 = SHX3_2.Game
  SHX3_2 = SHX3_2.DisabledPedThread
  SHX4_2 = SHX2_2
  SHX3_2(SHX4_2)
  SHX3_2 = LoadAnimDict
  SHX4_2 = "misscarsteal4@actor"
  SHX3_2(SHX4_2)
  SHX3_2 = TaskPlayAnim
  SHX4_2 = SHX1_2
  SHX5_2 = "misscarsteal4@actor"
  SHX6_2 = "stumble"
  SHX7_2 = 1.0
  SHX8_2 = 1.0
  SHX9_2 = SHX2_2
  SHX10_2 = 7
  SHX11_2 = 0.0
  SHX12_2 = false
  SHX13_2 = false
  SHX14_2 = false
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2)
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "pzfx:disablemov:sync"
  SHX5_2 = GetPlayerServerId
  SHX6_2 = cache
  SHX6_2 = SHX6_2.playerId
  SHX5_2 = SHX5_2(SHX6_2)
  SHX6_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2)
end
SHX2_1.Stun = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2
  SHX1_2 = ShakeGameplayCam
  SHX2_2 = SHX0_2.type
  SHX3_2 = SHX0_2.power
  SHX1_2(SHX2_2, SHX3_2)
  SHX1_2 = SetTimeout
  SHX2_2 = SHX0_2.time
  function SHX3_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3
    SHX0_3 = StopGameplayCamShaking
    SHX1_3 = true
    SHX0_3(SHX1_3)
  end
  SHX1_2(SHX2_2, SHX3_2)
end
SHX2_1.Shake = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2
  SHX2_2 = SHX0_2.targetSrc
  SHX3_2 = GetPlayerPed
  SHX4_2 = GetPlayerFromServerId
  SHX5_2 = SHX2_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2 = SHX4_2(SHX5_2)
  SHX3_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2)
  SHX4_2 = TaskGoToEntity
  SHX5_2 = SHX1_2
  SHX6_2 = SHX3_2
  SHX7_2 = SHX0_2.time
  SHX8_2 = 0.0
  SHX9_2 = SHX0_2.ms
  SHX10_2 = 1073741824
  SHX11_2 = 0
  SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2)
  SHX4_2 = PZFX
  SHX4_2 = SHX4_2.Game
  SHX4_2 = SHX4_2.DisabledPedThread
  SHX5_2 = SHX0_2.time
  SHX4_2(SHX5_2)
  SHX4_2 = SetTimeout
  SHX5_2 = SHX0_2.time
  function SHX6_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3
    SHX0_3 = ClearPedTasksImmediately
    SHX1_3 = SHX1_2
    SHX0_3(SHX1_3)
  end
  SHX4_2(SHX5_2, SHX6_2)
end
SHX2_1.Taunt = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2
  SHX2_2 = SHX0_2.downtime
  if not SHX2_2 then
    SHX2_2 = 1000
  end
  SHX3_2 = GetEntityForwardX
  SHX4_2 = SHX1_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetEntityForwardY
  SHX5_2 = SHX1_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetEntityVelocity
  SHX6_2 = SHX1_2
  SHX5_2 = SHX5_2(SHX6_2)
  SHX6_2 = SetPedToRagdoll
  SHX7_2 = SHX1_2
  SHX8_2 = SHX2_2
  SHX9_2 = SHX2_2
  SHX10_2 = 0
  SHX11_2 = 0
  SHX12_2 = 0
  SHX13_2 = 0
  SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2)
  SHX6_2 = SetPlayerInvincible
  SHX7_2 = SHX1_2
  SHX8_2 = true
  SHX6_2(SHX7_2, SHX8_2)
  SHX6_2 = SetEntityVelocity
  SHX7_2 = SHX1_2
  SHX8_2 = SHX0_2.distance
  SHX8_2 = SHX3_2 * SHX8_2
  SHX9_2 = SHX0_2.distance
  SHX9_2 = SHX4_2 * SHX9_2
  SHX10_2 = SHX5_2.z
  SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2)
  SHX6_2 = SetTimeout
  SHX7_2 = 2000
  function SHX8_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3
    SHX0_3 = SetPlayerInvincible
    SHX1_3 = SHX1_2
    SHX2_3 = false
    SHX0_3(SHX1_3, SHX2_3)
  end
  SHX6_2(SHX7_2, SHX8_2)
end
SHX2_1.MovePed = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2
  SHX2_2 = CreateThread
  function SHX3_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3
    SHX0_3 = StartEntityFire
    SHX1_3 = SHX1_2
    SHX0_3(SHX1_3)
    SHX0_3 = Wait
    SHX1_3 = SHX0_2
    SHX0_3(SHX1_3)
    SHX0_3 = StopEntityFire
    SHX1_3 = SHX1_2
    SHX0_3(SHX1_3)
  end
  SHX2_2(SHX3_2)
end
SHX2_1.Fire = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2
  SHX2_2 = CreateThread
  function SHX3_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3
    SHX0_3 = PZFX
    SHX0_3 = SHX0_3.Effects
    SHX0_3 = SHX0_3.CastSpellTo
    SHX1_3 = "core"
    SHX2_3 = "water_splash_veh_in"
    SHX3_3 = GetEntityCoords
    SHX4_3 = SHX1_2
    SHX3_3, SHX4_3 = SHX3_3(SHX4_3)
    SHX0_3(SHX1_3, SHX2_3, SHX3_3, SHX4_3)
    SHX0_3 = SetRunSprintMultiplierForPlayer
    SHX1_3 = SHX1_2
    SHX2_3 = 0.0
    SHX0_3(SHX1_3, SHX2_3)
    SHX0_3 = Wait
    SHX1_3 = SHX0_2
    SHX0_3(SHX1_3)
    SHX0_3 = SetRunSprintMultiplierForPlayer
    SHX1_3 = SHX1_2
    SHX2_3 = 1.2
    SHX0_3(SHX1_3, SHX2_3)
  end
  SHX2_2(SHX3_2)
end
SHX2_1.Freeze = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2
  SHX2_2 = CreateThread
  function SHX3_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3
    SHX0_3 = 200
    SHX1_3 = SHX1_2
    if SHX1_3 then
      SHX1_3 = LoadAnimDict
      SHX2_3 = "anim_oml_victgomal"
      SHX1_3(SHX2_3)
      SHX1_3 = TaskPlayAnim
      SHX2_3 = cache
      SHX2_3 = SHX2_3.ped
      SHX3_3 = "anim_oml_victgomal"
      SHX4_3 = "oml_c_vict_gelo"
      SHX5_3 = 1.0
      SHX6_3 = 1.0
      SHX7_3 = 8000
      SHX8_3 = 7
      SHX9_3 = 0.0
      SHX10_3 = false
      SHX11_3 = false
      SHX12_3 = false
      SHX1_3(SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3)
      SHX0_3 = 1000
    end
    SHX1_3 = PZFX
    SHX1_3 = SHX1_3.Game
    SHX1_3 = SHX1_3.Utils
    SHX1_3 = SHX1_3.PlaySoundAfter
    SHX2_3 = 2000
    SHX3_3 = "iceblock"
    SHX1_3(SHX2_3, SHX3_3)
    SHX1_3 = SHX1_2
    if SHX1_3 then
      SHX1_3 = FreezeEntityPosition
      SHX2_3 = cache
      SHX2_3 = SHX2_3.ped
      SHX3_3 = true
      SHX1_3(SHX2_3, SHX3_3)
      SHX1_3 = TriggerServerEvent
      SHX2_3 = "pzfx:disablemov:sync"
      SHX3_3 = cache
      SHX3_3 = SHX3_3.serverId
      SHX4_3 = SHX0_2
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = SetTimeout
      SHX2_3 = SHX0_3
      function SHX3_3()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_4, SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4
        SHX0_4 = PZFX
        SHX0_4 = SHX0_4.Game
        SHX0_4 = SHX0_4.Utils
        SHX0_4 = SHX0_4.CreateObjectTimeout
        SHX1_4 = "gnd_ice_cube_prop"
        SHX2_4 = GetEntityCoords
        SHX3_4 = cache
        SHX3_4 = SHX3_4.ped
        SHX2_4 = SHX2_4(SHX3_4)
        SHX3_4 = 8000
        SHX4_4 = cache
        SHX4_4 = SHX4_4.serverId
        SHX0_4(SHX1_4, SHX2_4, SHX3_4, SHX4_4)
        SHX0_4 = Wait
        SHX1_4 = 6300
        SHX0_4(SHX1_4)
        SHX0_4 = FreezeEntityPosition
        SHX1_4 = cache
        SHX1_4 = SHX1_4.ped
        SHX2_4 = false
        SHX0_4(SHX1_4, SHX2_4)
        SHX0_4 = SetPedToRagdoll
        SHX1_4 = cache
        SHX1_4 = SHX1_4.ped
        SHX2_4 = 5000
        SHX3_4 = 5000
        SHX4_4 = 0
        SHX5_4 = 0
        SHX6_4 = 0
        SHX7_4 = 0
        SHX0_4(SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4)
        SHX0_4 = Wait
        SHX1_4 = 5000
        SHX0_4(SHX1_4)
        SHX0_4 = PZFX
        SHX0_4 = SHX0_4.Effects
        SHX0_4 = SHX0_4.Aura
        SHX1_4 = nil
        SHX2_4 = {}
        SHX2_4.dict = "des_pro_tree_crash"
        SHX2_4.particle = "ent_ray_pro_tree_crash_snow"
        SHX2_4.size = 0.5
        SHX3_4 = SHX0_2
        SHX3_4 = SHX3_4 * 2
        SHX2_4.duration = SHX3_4
        SHX2_4.rgb = nil
        SHX2_4.alpha = 0.1
        SHX2_4.numParticelle = 3
        SHX2_4.raggio = 0.6
        SHX0_4(SHX1_4, SHX2_4)
      end
      SHX1_3(SHX2_3, SHX3_3)
    else
      SHX1_3 = PZFX
      SHX1_3 = SHX1_3.Game
      SHX1_3 = SHX1_3.Utils
      SHX1_3 = SHX1_3.CreateObjectTimeout
      SHX2_3 = "gnd_ice_cube_prop"
      SHX3_3 = GetEntityCoords
      SHX4_3 = cache
      SHX4_3 = SHX4_3.ped
      SHX3_3 = SHX3_3(SHX4_3)
      SHX4_3 = 3500
      SHX5_3 = cache
      SHX5_3 = SHX5_3.serverId
      SHX1_3(SHX2_3, SHX3_3, SHX4_3, SHX5_3)
      SHX1_3 = GoDown
      SHX2_3 = cache
      SHX2_3 = SHX2_3.ped
      SHX3_3 = SHX0_2
      SHX1_3(SHX2_3, SHX3_3)
      SHX1_3 = PZFX
      SHX1_3 = SHX1_3.Effects
      SHX1_3 = SHX1_3.Aura
      SHX2_3 = nil
      SHX3_3 = {}
      SHX3_3.dict = "des_pro_tree_crash"
      SHX3_3.particle = "ent_ray_pro_tree_crash_snow"
      SHX3_3.size = 0.3
      SHX4_3 = SHX0_2
      SHX4_3 = SHX4_3 * 2
      SHX3_3.duration = SHX4_3
      SHX3_3.rgb = nil
      SHX3_3.alpha = 0.1
      SHX3_3.numParticelle = 10
      SHX3_3.raggio = 0.6
      SHX1_3(SHX2_3, SHX3_3)
    end
  end
  SHX2_2(SHX3_2)
end
SHX2_1.Freeze2 = SHX3_1
function SHX2_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX1_2 = PlayerPedId
  SHX1_2 = SHX1_2()
  SHX2_2 = nil
  if "right" == SHX0_2 then
    SHX3_2 = GetEntityBoneIndexByName
    SHX4_2 = SHX1_2
    SHX5_2 = "IK_R_Hand"
    SHX3_2 = SHX3_2(SHX4_2, SHX5_2)
    SHX2_2 = SHX3_2
  elseif "left" == SHX0_2 then
    SHX3_2 = GetEntityBoneIndexByName
    SHX4_2 = SHX1_2
    SHX5_2 = "IK_L_Hand"
    SHX3_2 = SHX3_2(SHX4_2, SHX5_2)
    SHX2_2 = SHX3_2
  else
    SHX3_2 = print
    SHX4_2 = "Errore: specificare 'right' o 'left' per la mano."
    SHX3_2(SHX4_2)
    SHX3_2 = nil
    return SHX3_2
  end
  if -1 ~= SHX2_2 then
    SHX3_2 = GetWorldPositionOfEntityBone
    SHX4_2 = SHX1_2
    SHX5_2 = SHX2_2
    SHX3_2 = SHX3_2(SHX4_2, SHX5_2)
    return SHX3_2
  else
    SHX3_2 = print
    SHX4_2 = "Errore: Bone index non trovato per la mano specificata."
    SHX3_2(SHX4_2)
    SHX3_2 = nil
    return SHX3_2
  end
end
GetPlayerHandCoords = SHX2_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2
  SHX1_2 = nil
  SHX2_2 = nil
  SHX3_2 = Config
  SHX3_2 = SHX3_2.Framework
  if "ESX" == SHX3_2 then
    SHX3_2 = SHX0_1.GetPlayerData
    SHX3_2 = SHX3_2()
    SHX3_2 = SHX3_2.metadata
    SHX1_2 = SHX3_2.creature
  end
  SHX3_2 = Config
  SHX3_2 = SHX3_2.Framework
  if "QB" == SHX3_2 then
    SHX3_2 = SHX1_1.Functions
    SHX3_2 = SHX3_2.GetPlayerData
    SHX3_2 = SHX3_2()
    SHX3_2 = SHX3_2.metadata
    SHX1_2 = SHX3_2.creature
  end
  SHX3_2 = Config
  SHX3_2 = SHX3_2.Framework
  if "ST" == SHX3_2 then
    SHX3_2 = lib
    SHX3_2 = SHX3_2.callback
    SHX3_2 = SHX3_2.await
    SHX4_2 = "pzfx:creature:st:get"
    SHX5_2 = false
    SHX3_2 = SHX3_2(SHX4_2, SHX5_2)
    SHX1_2 = SHX3_2
    SHX3_2 = Wait
    SHX4_2 = 200
    SHX3_2(SHX4_2)
  end
  if nil == SHX1_2 then
    SHX3_2 = Config
    SHX3_2 = SHX3_2.Debug
    if SHX3_2 then
      SHX3_2 = print
      SHX4_2 = "[PZFX] No creature info"
      SHX3_2(SHX4_2)
    end
    return SHX2_2
  end
  SHX3_2 = exports
  SHX3_2 = SHX3_2["pzfx-creatures"]
  SHX4_2 = SHX3_2
  SHX3_2 = SHX3_2.GetInfo
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    return SHX2_2
  end
  SHX4_2 = SHX3_2.settings
  if SHX4_2 then
    SHX5_2 = SHX4_2.spellDmg
    if SHX5_2 then
      SHX5_2 = SHX4_2.spellDmg
      SHX6_2 = SHX1_2.rank
      SHX5_2 = SHX5_2[SHX6_2]
      if SHX5_2 then
        SHX6_2 = SHX0_2.id
        SHX6_2 = SHX5_2[SHX6_2]
        SHX2_2 = SHX6_2 or SHX2_2
        if not SHX6_2 then
          SHX2_2 = nil
        end
      end
    end
  end
  SHX5_2 = Config
  SHX5_2 = SHX5_2.Debug
  if SHX5_2 then
    SHX5_2 = print
    SHX6_2 = "[PZFX] Creture: "
    SHX7_2 = SHX1_2.race
    SHX8_2 = " | rank "
    SHX9_2 = SHX1_2.rank
    SHX6_2 = SHX6_2 .. SHX7_2 .. SHX8_2 .. SHX9_2
    SHX5_2(SHX6_2)
    SHX5_2 = print
    SHX6_2 = "[PZFX] SpellDmg: "
    SHX7_2 = SHX0_2.id
    SHX6_2 = SHX6_2 .. SHX7_2
    SHX7_2 = SHX2_2
    SHX5_2(SHX6_2, SHX7_2)
  end
  return SHX2_2
end
SHX2_1.GetCreatureDamage = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2
  SHX3_2 = SHX1_2.includePlayer
  if not SHX3_2 then
    SHX3_2 = false
  end
  SHX4_2 = nil
  SHX5_2 = nil
  if SHX2_2 then
    SHX6_2 = SHX2_2.isPed
    if SHX6_2 then
      SHX5_2 = SHX2_2.target
      SHX6_2 = {}
      SHX4_2 = SHX6_2
      SHX6_2 = Config
      SHX6_2 = SHX6_2.Debug
      if SHX6_2 then
        SHX6_2 = print
        SHX7_2 = "[PZFX - TARGET]"
        SHX8_2 = json
        SHX8_2 = SHX8_2.encode
        SHX9_2 = SHX5_2
        SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2 = SHX8_2(SHX9_2)
        SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2)
      end
    else
      SHX4_2 = SHX2_2.target
      SHX6_2 = {}
      SHX5_2 = SHX6_2
      SHX6_2 = Config
      SHX6_2 = SHX6_2.Debug
      if SHX6_2 then
        SHX6_2 = print
        SHX7_2 = "[PZFX - TARGET]"
        SHX8_2 = json
        SHX8_2 = SHX8_2.encode
        SHX9_2 = SHX4_2
        SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2 = SHX8_2(SHX9_2)
        SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2)
      end
    end
  else
    SHX6_2 = lib
    SHX6_2 = SHX6_2.getNearbyPlayers
    SHX7_2 = SHX0_2
    SHX8_2 = SHX1_2.range
    SHX9_2 = SHX3_2
    SHX6_2, SHX7_2 = SHX6_2(SHX7_2, SHX8_2, SHX9_2)
    coords = SHX7_2
    SHX4_2 = SHX6_2
    SHX6_2 = lib
    SHX6_2 = SHX6_2.getNearbyPeds
    SHX7_2 = SHX0_2
    SHX8_2 = SHX1_2.range
    SHX6_2, SHX7_2 = SHX6_2(SHX7_2, SHX8_2)
    coords2 = SHX7_2
    SHX5_2 = SHX6_2
  end
  SHX6_2 = PZFX
  SHX6_2 = SHX6_2.Game
  SHX6_2 = SHX6_2.GetPlayerSpellInfoByName
  SHX7_2 = SHX1_2.id
  SHX6_2 = SHX6_2(SHX7_2)
  SHX7_2 = Config
  SHX7_2 = SHX7_2.PZFX_CREATURES
  if SHX7_2 then
    SHX7_2 = PZFX
    SHX7_2 = SHX7_2.Game
    SHX7_2 = SHX7_2.GetCreatureDamage
    SHX8_2 = SHX1_2
    SHX7_2 = SHX7_2(SHX8_2)
    if SHX7_2 then
      SHX8_2 = Config
      SHX8_2 = SHX8_2.Debug
      if SHX8_2 then
        SHX8_2 = print
        SHX9_2 = "[PZFX] Creature rank spell dmg set"
        SHX8_2(SHX9_2)
      end
      SHX1_2.dmg = SHX7_2
    end
  end
  SHX7_2 = 0
  if SHX6_2 then
    SHX8_2 = SHX6_2.bonusDmg
    SHX7_2 = SHX8_2 or SHX7_2
    if not SHX8_2 then
      SHX7_2 = 0
    end
  end
  SHX8_2 = nil
  SHX9_2 = Config
  SHX9_2 = SHX9_2.PZFX_SKILLS
  if SHX9_2 then
    SHX9_2 = Config
    SHX9_2 = SHX9_2.Debug
    if SHX9_2 then
      SHX9_2 = print
      SHX10_2 = "PZFX SKILLS ACTIVE"
      SHX9_2(SHX10_2)
    end
    SHX9_2 = exports
    SHX9_2 = SHX9_2.pzfx_skills
    SHX10_2 = SHX9_2
    SHX9_2 = SHX9_2.GetSkillInfo
    SHX11_2 = SHX1_2.id
    SHX9_2 = SHX9_2(SHX10_2, SHX11_2)
    SHX8_2 = SHX9_2
    if SHX8_2 then
      SHX9_2 = Config
      SHX9_2 = SHX9_2.Debug
      if SHX9_2 then
        SHX9_2 = print
        SHX10_2 = json
        SHX10_2 = SHX10_2.encode
        SHX11_2 = SHX8_2
        SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2 = SHX10_2(SHX11_2)
        SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2)
      end
      SHX9_2 = SHX8_2.dmg
      if not SHX9_2 then
        SHX9_2 = 0
      end
      SHX10_2 = SHX1_2.dmg
      SHX10_2 = SHX10_2 + SHX9_2
      SHX1_2.dmg = SHX10_2
    end
  end
  SHX9_2 = SHX1_2.ranged
  if SHX9_2 then
    SHX9_2 = SHX1_2.fx
    SHX10_2 = PZFX
    SHX10_2 = SHX10_2.Effects
    SHX10_2 = SHX10_2.CastSpellTo
    SHX11_2 = SHX9_2.dict
    SHX12_2 = SHX9_2.particle
    SHX13_2 = SHX0_2
    SHX14_2 = SHX9_2.size
    SHX15_2 = SHX9_2.duration
    SHX16_2 = SHX9_2.timeout
    SHX17_2 = SHX9_2.offset
    SHX18_2 = nil
    SHX19_2 = SHX9_2.rgb
    SHX20_2 = SHX9_2.alpha
    SHX10_2(SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
  end
  SHX9_2 = #SHX4_2
  if SHX9_2 > 0 then
    SHX9_2 = pairs
    SHX10_2 = SHX4_2
    SHX9_2, SHX10_2, SHX11_2, SHX12_2 = SHX9_2(SHX10_2)
    for SHX13_2, SHX14_2 in SHX9_2, SHX10_2, SHX11_2, SHX12_2 do
      SHX15_2 = Config
      SHX15_2 = SHX15_2.Debug
      if SHX15_2 then
        SHX15_2 = print
        SHX16_2 = "[PZFX] Damaged player:"
        SHX17_2 = SHX14_2.id
        SHX15_2(SHX16_2, SHX17_2)
      end
      SHX15_2 = GetPlayerServerId
      SHX16_2 = SHX14_2.id
      SHX15_2 = SHX15_2(SHX16_2)
      SHX16_2 = SHX1_2.dmg
      SHX16_2 = SHX16_2 + SHX7_2
      SHX1_2.dmg = SHX16_2
      SHX16_2 = SHX1_2.weapon
      if SHX16_2 then
        SHX16_2 = false
        SHX17_2 = 0
        while not SHX16_2 do
          SHX18_2 = SHX1_2.duration
          if not (SHX17_2 < SHX18_2) then
            break
          end
          SHX18_2 = GetEntityCoords
          SHX19_2 = SHX14_2.ped
          SHX18_2 = SHX18_2(SHX19_2)
          SHX19_2 = nil
          SHX20_2 = SHX1_2.weapon
          if 0 == SHX20_2 then
            SHX20_2 = GetPlayerHandCoords
            SHX21_2 = "right"
            SHX20_2 = SHX20_2(SHX21_2)
            SHX19_2 = SHX20_2
          else
            SHX20_2 = GetEntityCoords
            SHX21_2 = SHX1_2.weapon
            SHX20_2 = SHX20_2(SHX21_2)
            SHX19_2 = SHX20_2
          end
          SHX20_2 = SHX19_2 - SHX18_2
          SHX20_2 = #SHX20_2
          SHX21_2 = nil
          SHX22_2 = nil
          SHX23_2 = SHX1_2.weapon2
          if SHX23_2 then
            SHX23_2 = GetEntityCoords
            SHX24_2 = SHX1_2.weapon2
            SHX23_2 = SHX23_2(SHX24_2)
            SHX21_2 = SHX23_2
            SHX23_2 = SHX21_2 - SHX18_2
            SHX22_2 = #SHX23_2
          else
            SHX23_2 = SHX1_2.weapon
            if 0 == SHX23_2 then
              SHX23_2 = GetPlayerHandCoords
              SHX24_2 = "left"
              SHX23_2 = SHX23_2(SHX24_2)
              SHX21_2 = SHX23_2
              SHX23_2 = SHX21_2 - SHX18_2
              SHX22_2 = #SHX23_2
            end
          end
          SHX23_2 = SHX21_2 - SHX18_2
          SHX22_2 = #SHX23_2
          SHX23_2 = Config
          SHX23_2 = SHX23_2.Debug
          if SHX23_2 then
            SHX23_2 = print
            SHX24_2 = "d1: "
            SHX25_2 = SHX20_2
            SHX23_2(SHX24_2, SHX25_2)
            SHX23_2 = print
            SHX24_2 = "d2:"
            SHX25_2 = SHX22_2
            SHX23_2(SHX24_2, SHX25_2)
          end
          if SHX22_2 then
            SHX23_2 = SHX1_2.hitRange
            if not (SHX20_2 < SHX23_2) then
              SHX23_2 = SHX1_2.hitRange
            end
            if SHX22_2 < SHX23_2 then
              SHX16_2 = true
              SHX23_2 = TriggerServerEvent
              SHX24_2 = "pzfx:dmgs"
              SHX25_2 = SHX15_2
              SHX26_2 = SHX1_2
              SHX23_2(SHX24_2, SHX25_2, SHX26_2)
            end
          else
            SHX23_2 = SHX1_2.hitRange
            if SHX20_2 < SHX23_2 then
              SHX16_2 = true
              SHX23_2 = TriggerServerEvent
              SHX24_2 = "pzfx:dmgs"
              SHX25_2 = SHX15_2
              SHX26_2 = SHX1_2
              SHX23_2(SHX24_2, SHX25_2, SHX26_2)
            end
          end
          SHX17_2 = SHX17_2 + 1
          SHX23_2 = Config
          SHX23_2 = SHX23_2.Debug
          if SHX23_2 then
            SHX23_2 = print
            SHX24_2 = "tick:"
            SHX25_2 = SHX17_2
            SHX23_2(SHX24_2, SHX25_2)
          end
          SHX23_2 = Wait
          SHX24_2 = 0
          SHX23_2(SHX24_2)
        end
      else
        SHX16_2 = TriggerServerEvent
        SHX17_2 = "pzfx:dmgs"
        SHX18_2 = SHX15_2
        SHX19_2 = SHX1_2
        SHX16_2(SHX17_2, SHX18_2, SHX19_2)
      end
    end
  end
  SHX9_2 = SHX1_2.includePlayer
  if not SHX9_2 then
    SHX9_2 = #SHX5_2
    if SHX9_2 > 0 then
      SHX9_2 = lib
      SHX9_2 = SHX9_2.callback
      SHX9_2 = SHX9_2.await
      SHX10_2 = "pzfx:player:getAllStatus"
      SHX11_2 = false
      SHX12_2 = cache
      SHX12_2 = SHX12_2.serverId
      SHX9_2 = SHX9_2(SHX10_2, SHX11_2, SHX12_2)
      SHX10_2 = Config
      SHX10_2 = SHX10_2.Debug
      if SHX10_2 then
        SHX10_2 = print
        SHX11_2 = "Status aggressor: "
        SHX12_2 = json
        SHX12_2 = SHX12_2.encode
        SHX13_2 = SHX9_2
        SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2 = SHX12_2(SHX13_2)
        SHX10_2(SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2)
      end
      if SHX9_2 then
        SHX10_2 = UpdateDmg
        SHX11_2 = SHX1_2
        SHX12_2 = SHX9_2
        SHX10_2 = SHX10_2(SHX11_2, SHX12_2)
        SHX1_2.dmg = SHX10_2
      end
      SHX10_2 = pairs
      SHX11_2 = SHX5_2
      SHX10_2, SHX11_2, SHX12_2, SHX13_2 = SHX10_2(SHX11_2)
      for SHX14_2, SHX15_2 in SHX10_2, SHX11_2, SHX12_2, SHX13_2 do
        SHX16_2 = Config
        SHX16_2 = SHX16_2.Debug
        if SHX16_2 then
          SHX16_2 = print
          SHX17_2 = "[PZFX] Damaged ped:"
          SHX18_2 = SHX15_2.ped
          SHX16_2(SHX17_2, SHX18_2)
        end
        SHX16_2 = SHX1_2.weapon
        if SHX16_2 then
          SHX16_2 = CreateThread
          function SHX17_2()
            -- [AI CLEANUP] Decompiled Lua - Fix these:
            -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
            -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
            -- 3. Replace goto/label with while/repeat-until where possible
            -- 4. Remove decompiler comments, add meaningful ones
            -- 5. Fix indentation and formatting
            
            local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3
            SHX0_3 = false
            SHX1_3 = 0
            while not SHX0_3 do
              SHX2_3 = SHX1_2.duration
              if not (SHX1_3 < SHX2_3) then
                break
              end
              SHX2_3 = Config
              SHX2_3 = SHX2_3.Debug
              if SHX2_3 then
                SHX2_3 = print
                SHX3_3 = "hitting >>"
                SHX2_3(SHX3_3)
              end
              SHX2_3 = nil
              SHX3_3 = SHX1_2.weapon
              if 0 == SHX3_3 then
                SHX3_3 = GetPlayerHandCoords
                SHX4_3 = "right"
                SHX3_3 = SHX3_3(SHX4_3)
                SHX2_3 = SHX3_3
              else
                SHX3_3 = GetEntityCoords
                SHX4_3 = SHX1_2.weapon
                SHX3_3 = SHX3_3(SHX4_3)
                SHX2_3 = SHX3_3
              end
              SHX3_3 = GetEntityCoords
              SHX4_3 = SHX15_2.ped
              SHX3_3 = SHX3_3(SHX4_3)
              SHX4_3 = SHX2_3 - SHX3_3
              SHX4_3 = #SHX4_3
              SHX5_3 = nil
              SHX6_3 = 100.0
              SHX7_3 = SHX1_2.weapon2
              if SHX7_3 then
                SHX7_3 = GetEntityCoords
                SHX8_3 = SHX1_2.weapon2
                SHX7_3 = SHX7_3(SHX8_3)
                SHX5_3 = SHX7_3
                SHX7_3 = SHX5_3 - SHX3_3
                SHX6_3 = #SHX7_3
              else
                SHX7_3 = SHX1_2.weapon
                if 0 == SHX7_3 then
                  SHX7_3 = GetPlayerHandCoords
                  SHX8_3 = "left"
                  SHX7_3 = SHX7_3(SHX8_3)
                  SHX5_3 = SHX7_3
                  SHX7_3 = SHX5_3 - SHX3_3
                  SHX6_3 = #SHX7_3
                end
              end
              SHX7_3 = Config
              SHX7_3 = SHX7_3.Debug
              if SHX7_3 then
                SHX7_3 = print
                SHX8_3 = "d1: "
                SHX9_3 = SHX4_3
                SHX7_3(SHX8_3, SHX9_3)
                SHX7_3 = print
                SHX8_3 = "d2:"
                SHX9_3 = SHX6_3
                SHX7_3(SHX8_3, SHX9_3)
              end
              SHX7_3 = SHX1_2.hitRange
              if not (SHX4_3 < SHX7_3) then
                SHX7_3 = SHX1_2.hitRange
                if not (SHX6_3 < SHX7_3) then
                  goto SHX_LABEL_176
                end
              end
              SHX0_3 = true
              SHX7_3 = Config
              SHX7_3 = SHX7_3.Debug
              if SHX7_3 then
                SHX7_3 = print
                SHX8_3 = "HIT NPC! "
                SHX9_3 = SHX1_2.weapon
                SHX7_3(SHX8_3, SHX9_3)
              end
              SHX7_3 = PZFX
              SHX7_3 = SHX7_3.Game
              SHX7_3 = SHX7_3.Utils
              SHX7_3 = SHX7_3.DrawText3D
              SHX8_3 = SHX3_3
              SHX9_3 = SHX1_2.dmg
              SHX10_3 = 255
              SHX11_3 = 0
              SHX12_3 = 0
              SHX7_3(SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3)
              SHX7_3 = ApplyDamageToPed
              SHX8_3 = SHX15_2.ped
              SHX9_3 = SHX1_2.dmg
              SHX10_3 = SHX7_2
              SHX9_3 = SHX9_3 + SHX10_3
              SHX10_3 = true
              SHX7_3(SHX8_3, SHX9_3, SHX10_3)
              SHX7_3 = SHX1_2.hitsound
              if SHX7_3 then
                SHX7_3 = PZFX
                SHX7_3 = SHX7_3.Game
                SHX7_3 = SHX7_3.Utils
                SHX7_3 = SHX7_3.PlaySoundAfter
                SHX8_3 = 200
                SHX9_3 = SHX1_2.hitsound
                SHX7_3(SHX8_3, SHX9_3)
              end
              SHX7_3 = SHX1_2.hiteffect
              if SHX7_3 then
                SHX7_3 = SHX1_2.hiteffect
                SHX7_3 = SHX7_3.fx
                SHX7_3.isPed = true
                SHX7_3 = PZFX
                SHX7_3 = SHX7_3.Effects
                SHX7_3 = SHX7_3.GetEffect
                SHX8_3 = SHX1_2.hiteffect
                SHX8_3 = SHX8_3.id
                SHX9_3 = SHX15_2.ped
                SHX10_3 = SHX1_2.hiteffect
                SHX10_3 = SHX10_3.fx
                SHX7_3(SHX8_3, SHX9_3, SHX10_3)
              end
              SHX7_3 = SHX1_2.effects
              SHX7_3 = SHX7_3.move
              if nil ~= SHX7_3 then
                SHX7_3 = PZFX
                SHX7_3 = SHX7_3.Game
                SHX7_3 = SHX7_3.MovePed
                SHX8_3 = SHX1_2.effects
                SHX8_3 = SHX8_3.move
                SHX9_3 = SHX15_2.ped
                SHX7_3(SHX8_3, SHX9_3)
              end
              SHX7_3 = SHX1_2.effects
              SHX7_3 = SHX7_3.freeze
              if nil ~= SHX7_3 then
                SHX7_3 = PZFX
                SHX7_3 = SHX7_3.Effects
                SHX7_3 = SHX7_3.Aura
                SHX8_3 = SHX15_2.ped
                SHX9_3 = "scr_recartheft"
                SHX10_3 = "scr_wheel_burnout"
                SHX11_3 = 0.3
                SHX12_3 = 5000
                SHX13_3 = {}
                SHX13_3.r = 1.0
                SHX13_3.g = 11.0
                SHX13_3.b = 105.0
                SHX7_3(SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3)
                SHX7_3 = PZFX
                SHX7_3 = SHX7_3.Game
                SHX7_3 = SHX7_3.Freeze
                SHX8_3 = SHX1_2.effects
                SHX8_3 = SHX8_3.freeze
                SHX8_3 = SHX8_3.time
                SHX9_3 = SHX15_2.ped
                SHX7_3(SHX8_3, SHX9_3)
              end
              SHX7_3 = SHX1_2.effects
              SHX7_3 = SHX7_3.fire
              if nil ~= SHX7_3 then
                SHX7_3 = PZFX
                SHX7_3 = SHX7_3.Game
                SHX7_3 = SHX7_3.Fire
                SHX8_3 = SHX1_2.effects
                SHX8_3 = SHX8_3.fire
                SHX8_3 = SHX8_3.time
                SHX9_3 = SHX15_2.ped
                SHX7_3(SHX8_3, SHX9_3)
              end
              -- [FIX IF ERROR] Move ::SHX_LABEL_176:: outside nested blocks until all 'goto SHX_LABEL_176' can see it
              ::SHX_LABEL_176::
              SHX1_3 = SHX1_3 + 1
              SHX7_3 = Config
              SHX7_3 = SHX7_3.Debug
              if SHX7_3 then
                SHX7_3 = print
                SHX8_3 = "tick:"
                SHX9_3 = SHX1_3
                SHX7_3(SHX8_3, SHX9_3)
              end
              SHX7_3 = Wait
              SHX8_3 = 0
              SHX7_3(SHX8_3)
            end
          end
          SHX16_2(SHX17_2)
        else
          SHX16_2 = SHX1_2.hitsound
          if SHX16_2 then
            SHX16_2 = PZFX
            SHX16_2 = SHX16_2.Game
            SHX16_2 = SHX16_2.Utils
            SHX16_2 = SHX16_2.PlaySoundAfter
            SHX17_2 = 200
            SHX18_2 = SHX1_2.hitsound
            SHX16_2(SHX17_2, SHX18_2)
          end
          SHX16_2 = SHX1_2.hiteffect
          if SHX16_2 then
            SHX16_2 = SHX1_2.hiteffect
            SHX16_2 = SHX16_2.fx
            SHX16_2.isPed = true
            SHX16_2 = PZFX
            SHX16_2 = SHX16_2.Effects
            SHX16_2 = SHX16_2.GetEffect
            SHX17_2 = SHX1_2.hiteffect
            SHX17_2 = SHX17_2.id
            SHX18_2 = SHX15_2.ped
            SHX19_2 = SHX1_2.hiteffect
            SHX19_2 = SHX19_2.fx
            SHX16_2(SHX17_2, SHX18_2, SHX19_2)
          end
          SHX16_2 = Config
          SHX16_2 = SHX16_2.DrawTextDmg
          if SHX16_2 then
            SHX16_2 = PZFX
            SHX16_2 = SHX16_2.Game
            SHX16_2 = SHX16_2.Utils
            SHX16_2 = SHX16_2.DrawText3D
            SHX17_2 = GetEntityCoords
            SHX18_2 = SHX15_2.ped
            SHX17_2 = SHX17_2(SHX18_2)
            SHX18_2 = SHX1_2.dmg
            SHX19_2 = 255
            SHX20_2 = 0
            SHX21_2 = 0
            SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2)
          end
          SHX16_2 = ApplyDamageToPed
          SHX17_2 = SHX15_2.ped
          SHX18_2 = SHX1_2.dmg
          SHX19_2 = tonumber
          SHX20_2 = SHX7_2
          SHX19_2 = SHX19_2(SHX20_2)
          SHX18_2 = SHX18_2 + SHX19_2
          SHX19_2 = true
          SHX16_2(SHX17_2, SHX18_2, SHX19_2)
          SHX16_2 = SHX1_2.effects
          if SHX16_2 then
            SHX16_2 = SHX1_2.effects
            SHX16_2 = SHX16_2.move
            if nil ~= SHX16_2 then
              SHX16_2 = PZFX
              SHX16_2 = SHX16_2.Game
              SHX16_2 = SHX16_2.MovePed
              SHX17_2 = SHX1_2.effects
              SHX17_2 = SHX17_2.move
              SHX18_2 = SHX15_2.ped
              SHX16_2(SHX17_2, SHX18_2)
            end
            SHX16_2 = SHX1_2.effects
            SHX16_2 = SHX16_2.freeze
            if nil ~= SHX16_2 then
              SHX16_2 = PZFX
              SHX16_2 = SHX16_2.Effects
              SHX16_2 = SHX16_2.Aura
              SHX17_2 = SHX15_2.ped
              SHX18_2 = "scr_recartheft"
              SHX19_2 = "scr_wheel_burnout"
              SHX20_2 = 0.3
              SHX21_2 = 5000
              SHX22_2 = {}
              SHX22_2.r = 1.0
              SHX22_2.g = 11.0
              SHX22_2.b = 105.0
              SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
              SHX16_2 = PZFX
              SHX16_2 = SHX16_2.Game
              SHX16_2 = SHX16_2.Freeze
              SHX17_2 = SHX1_2.effects
              SHX17_2 = SHX17_2.freeze
              SHX17_2 = SHX17_2.time
              SHX18_2 = SHX15_2.ped
              SHX16_2(SHX17_2, SHX18_2)
            end
            SHX16_2 = SHX1_2.effects
            SHX16_2 = SHX16_2.fire
            if nil ~= SHX16_2 then
              SHX16_2 = PZFX
              SHX16_2 = SHX16_2.Game
              SHX16_2 = SHX16_2.Fire
              SHX17_2 = SHX1_2.effects
              SHX17_2 = SHX17_2.fire
              SHX17_2 = SHX17_2.time
              SHX18_2 = SHX15_2.ped
              SHX16_2(SHX17_2, SHX18_2)
            end
          end
        end
      end
    end
  end
end
SHX2_1.TriggerDamage = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2
  SHX4_2 = nil
  if SHX3_2 then
    SHX5_2 = Config
    SHX5_2 = SHX5_2.PZFX_SKILLS
    if SHX5_2 then
      SHX5_2 = Config
      SHX5_2 = SHX5_2.Debug
      if SHX5_2 then
        SHX5_2 = print
        SHX6_2 = "PZFX SKILLS ACTIVE: "
        SHX7_2 = SHX3_2
        SHX5_2(SHX6_2, SHX7_2)
      end
      SHX5_2 = exports
      SHX5_2 = SHX5_2.pzfx_skills
      SHX6_2 = SHX5_2
      SHX5_2 = SHX5_2.GetSkillInfo
      SHX7_2 = SHX3_2
      SHX5_2 = SHX5_2(SHX6_2, SHX7_2)
      SHX4_2 = SHX5_2
      if SHX4_2 then
        SHX5_2 = Config
        SHX5_2 = SHX5_2.Debug
        if SHX5_2 then
          SHX5_2 = print
          SHX6_2 = json
          SHX6_2 = SHX6_2.encode
          SHX7_2 = SHX4_2
          SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2 = SHX6_2(SHX7_2)
          SHX5_2(SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2)
        end
        SHX5_2 = SHX4_2.heal
        if not SHX5_2 then
          SHX5_2 = 0
        end
        SHX1_2 = SHX1_2 + SHX5_2
      end
    end
  end
  SHX5_2 = SHX2_2 or SHX5_2
  if not SHX2_2 then
    SHX5_2 = false
  end
  SHX6_2 = GetEntityMaxHealth
  SHX7_2 = SHX0_2
  SHX6_2 = SHX6_2(SHX7_2)
  SHX7_2 = GetEntityHealth
  SHX8_2 = SHX0_2
  SHX7_2 = SHX7_2(SHX8_2)
  SHX8_2 = SHX7_2 + SHX1_2
  SHX9_2 = SetEntityHealth
  SHX10_2 = SHX0_2
  SHX11_2 = SHX8_2
  SHX9_2(SHX10_2, SHX11_2)
  if SHX5_2 then
    SHX9_2 = GetEntityCoords
    SHX10_2 = cache
    SHX10_2 = SHX10_2.ped
    SHX9_2 = SHX9_2(SHX10_2)
    SHX10_2 = PZFX
    SHX10_2 = SHX10_2.Game
    SHX10_2 = SHX10_2.Utils
    SHX10_2 = SHX10_2.DrawText3D
    SHX11_2 = SHX9_2
    SHX12_2 = SHX1_2
    SHX13_2 = 0
    SHX14_2 = 255
    SHX15_2 = 0
    SHX10_2(SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2)
  end
  SHX9_2 = Config
  SHX9_2 = SHX9_2.Debug
  if SHX9_2 then
    SHX9_2 = print
    SHX10_2 = "[PZFX] Healing Player - ^5"
    SHX11_2 = tostring
    SHX12_2 = SHX7_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = "^7"
    SHX10_2 = SHX10_2 .. SHX11_2 .. SHX12_2
    SHX9_2(SHX10_2)
  end
end
SHX2_1.Heal = SHX3_1
SHX2_1 = RegisterNetEvent
SHX3_1 = "pzfx:disablemov:syncC"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:disablemov:syncC"
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2
  SHX1_2 = PZFX
  SHX1_2 = SHX1_2.Game
  SHX1_2 = SHX1_2.DisabledPedThread
  SHX2_2 = SHX0_2
  SHX1_2(SHX2_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2
  SHX1_2 = CreateThread
  function SHX2_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3
    SHX0_3 = true
    SHX1_3 = SetTimeout
    SHX2_3 = SHX0_2
    function SHX3_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4
      SHX0_4 = false
      SHX0_3 = SHX0_4
    end
    SHX1_3(SHX2_3, SHX3_3)
    while SHX0_3 do
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 32
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 34
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 31
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 30
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 73
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 21
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 24
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 25
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 47
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 58
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 263
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 264
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 257
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 140
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 141
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 142
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 143
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 75
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 27
      SHX3_3 = 75
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 22
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 32
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 268
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 33
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 269
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 34
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 270
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 35
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = 271
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = DisableControlAction
      SHX2_3 = 0
      SHX3_3 = Config
      SHX3_3 = SHX3_3.KeySpell
      SHX4_3 = true
      SHX1_3(SHX2_3, SHX3_3, SHX4_3)
      SHX1_3 = Wait
      SHX2_3 = 0
      SHX1_3(SHX2_3)
    end
  end
  SHX1_2(SHX2_2)
end
SHX2_1.DisabledPedThread = SHX3_1
SHX2_1 = PZFX
function SHX3_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2
  SHX3_2 = SetEntityCoordsNoOffset
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2.x
  SHX6_2 = SHX1_2.y
  SHX7_2 = SHX1_2.z
  SHX8_2 = false
  SHX9_2 = false
  SHX10_2 = false
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2)
  SHX3_2 = NetworkResurrectLocalPlayer
  SHX4_2 = SHX1_2.x
  SHX5_2 = SHX1_2.y
  SHX6_2 = SHX1_2.z
  SHX7_2 = SHX2_2
  SHX8_2 = true
  SHX9_2 = false
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2)
  SHX3_2 = SetPlayerInvincible
  SHX4_2 = SHX0_2
  SHX5_2 = false
  SHX3_2(SHX4_2, SHX5_2)
  SHX3_2 = ClearPedBloodDamage
  SHX4_2 = SHX0_2
  SHX3_2(SHX4_2)
  SHX3_2 = TriggerEvent
  SHX4_2 = "esx_basicneeds:resetStatus"
  SHX3_2(SHX4_2)
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "esx:onPlayerSpawn"
  SHX3_2(SHX4_2)
  SHX3_2 = TriggerEvent
  SHX4_2 = "esx:onPlayerSpawn"
  SHX3_2(SHX4_2)
  SHX3_2 = TriggerEvent
  SHX4_2 = "playerSpawned"
  SHX3_2(SHX4_2)
end
SHX2_1.RespawnPed = SHX3_1
SHX2_1 = RegisterNetEvent
SHX3_1 = "pzfx:client:heal"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:client:heal"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = PZFX
  SHX3_2 = SHX3_2.Game
  SHX3_2 = SHX3_2.Heal
  SHX4_2 = cache
  SHX4_2 = SHX4_2.ped
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
function SHX3_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX1_2 = PZFX
  SHX1_2 = SHX1_2.Player
  SHX1_2 = SHX1_2.Spells
  SHX2_2 = Config
  SHX2_2 = SHX2_2.Debug
  if SHX2_2 then
    SHX2_2 = print
    SHX3_2 = json
    SHX3_2 = SHX3_2.encode
    SHX4_2 = PZFX
    SHX4_2 = SHX4_2.Player
    SHX4_2 = SHX4_2.Spells
    SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX3_2(SHX4_2)
    SHX2_2(SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  end
  SHX2_2 = pairs
  SHX3_2 = SHX1_2
  SHX2_2, SHX3_2, SHX4_2, SHX5_2 = SHX2_2(SHX3_2)
  for SHX6_2, SHX7_2 in SHX2_2, SHX3_2, SHX4_2, SHX5_2 do
    SHX8_2 = SHX7_2.id
    if SHX8_2 == SHX0_2 then
      return SHX7_2
    end
  end
end
SHX2_1.GetPlayerSpellInfoByName = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
SHX2_1 = SHX2_1.Utils
function SHX3_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:sound:sync:all"
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX2_1.PlaySoundAfter = SHX3_1
SHX2_1 = PZFX
SHX2_1 = SHX2_1.Game
SHX2_1 = SHX2_1.Utils
function SHX3_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2
  SHX5_2 = TriggerServerEvent
  SHX6_2 = "pzfx:createobj2:sync"
  SHX7_2 = SHX0_2
  SHX8_2 = SHX1_2
  SHX9_2 = SHX2_2
  SHX10_2 = SHX3_2
  SHX11_2 = SHX4_2
  SHX5_2(SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2)
end
SHX2_1.SpawnObjectTimeout = SHX3_1
SHX2_1 = nil
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Game
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2
  SHX6_2 = TriggerServerEvent
  SHX7_2 = "pzfx:createobj:sync"
  SHX8_2 = SHX0_2
  SHX9_2 = SHX1_2
  SHX10_2 = SHX2_2
  SHX11_2 = SHX3_2
  SHX12_2 = SHX4_2
  SHX13_2 = SHX5_2
  SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2)
end
SHX3_1.CreateObjectTimeout = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Game
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "pzfx:sound:sync"
  SHX5_2 = SHX2_2
  SHX6_2 = SHX0_2
  SHX7_2 = SHX1_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX3_1.PlaySoundAfterToPlayer = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Game
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:sound:sync:all"
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX3_1.PlaySoundAfterToAll = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Game
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:excommand:sync"
  SHX4_2 = GetPlayerServerId
  SHX5_2 = SHX0_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX3_1.ExecuteCommandSync = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Game
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2
  if nil == SHX0_2 or -1 == SHX0_2 then
    SHX0_2 = 2000
  end
  SHX0_2 = SHX0_2 + 200
  SHX2_2 = CreateThread
  function SHX3_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3
    SHX0_3 = Config
    SHX0_3 = SHX0_3.Debug
    if SHX0_3 then
      SHX0_3 = print
      SHX1_3 = "[PZFX] Disabling keys for "
      SHX2_3 = tostring
      SHX3_3 = SHX0_2
      SHX2_3 = SHX2_3(SHX3_3)
      SHX3_3 = " ms"
      SHX1_3 = SHX1_3 .. SHX2_3 .. SHX3_3
      SHX0_3(SHX1_3)
    end
    SHX0_3 = true
    SHX1_3 = SetTimeout
    SHX2_3 = SHX0_2
    function SHX3_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4
      SHX0_4 = false
      SHX0_3 = SHX0_4
    end
    SHX1_3(SHX2_3, SHX3_3)
    while SHX0_3 do
      SHX1_3 = SHX1_2
      if not SHX1_3 then
        SHX1_3 = Config
        SHX1_3 = SHX1_3.DisableKeyWhenAnim
      end
      SHX2_3 = pairs
      SHX3_3 = SHX1_3
      SHX2_3, SHX3_3, SHX4_3, SHX5_3 = SHX2_3(SHX3_3)
      for SHX6_3, SHX7_3 in SHX2_3, SHX3_3, SHX4_3, SHX5_3 do
        SHX8_3 = DisableControlAction
        SHX9_3 = 0
        SHX10_3 = SHX7_3
        SHX11_3 = true
        SHX8_3(SHX9_3, SHX10_3, SHX11_3)
      end
      SHX2_3 = Wait
      SHX3_3 = 0
      SHX2_3(SHX3_3)
    end
  end
  SHX2_2(SHX3_2)
end
SHX3_1.DisableKeys = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Game
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2
  SHX9_2 = TriggerServerEvent
  SHX10_2 = "pzfx:anim:sync"
  SHX11_2 = GetPlayerServerId
  SHX12_2 = SHX0_2
  SHX11_2 = SHX11_2(SHX12_2)
  SHX12_2 = SHX1_2
  SHX13_2 = SHX2_2
  SHX14_2 = SHX3_2
  SHX15_2 = SHX4_2
  SHX16_2 = SHX5_2
  SHX17_2 = SHX6_2
  SHX18_2 = SHX7_2
  SHX19_2 = SHX8_2
  SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
end
SHX3_1.PlayAnimAfter = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Game
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2
  SHX9_2 = TriggerServerEvent
  SHX10_2 = "pzfx:animspeed:sync"
  SHX11_2 = GetPlayerServerId
  SHX12_2 = SHX0_2
  SHX11_2 = SHX11_2(SHX12_2)
  SHX12_2 = SHX1_2
  SHX13_2 = SHX2_2
  SHX14_2 = SHX3_2
  SHX15_2 = SHX4_2
  SHX16_2 = SHX5_2
  SHX17_2 = SHX6_2
  SHX18_2 = SHX7_2
  SHX19_2 = SHX8_2
  SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
end
SHX3_1.PlayAnimSpeed = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Game
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:animadv:sync"
  SHX4_2 = GetPlayerServerId
  SHX5_2 = SHX0_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX3_1.PlayAnimAfterAdv = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Game
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2
  SHX6_2 = TriggerServerEvent
  SHX7_2 = "pzfx:anim:ped:sync"
  SHX8_2 = SHX0_2
  SHX9_2 = SHX1_2
  SHX10_2 = SHX2_2
  SHX11_2 = SHX3_2
  SHX12_2 = SHX4_2
  SHX13_2 = SHX5_2
  SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2)
end
SHX3_1.PlayAnimAfterOnPed = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Game
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2
  SHX1_2 = TriggerServerEvent
  SHX2_2 = "pzfx:attachprop:sync"
  SHX3_2 = SHX0_2
  SHX1_2(SHX2_2, SHX3_2)
end
SHX3_1.AttachProp = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Game
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:deleteprop:sync"
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX3_1.DeleteProp = SHX4_1
SHX3_1 = RegisterNetEvent
SHX4_1 = "pzfx:animadv:syncC"
SHX3_1(SHX4_1)
SHX3_1 = AddEventHandler
SHX4_1 = "pzfx:animadv:syncC"
function SHX5_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2
  SHX2_2 = cache
  SHX2_2 = SHX2_2.serverId
  if SHX2_2 == SHX0_2 then
    SHX2_2 = PZFX
    SHX2_2 = SHX2_2.Game
    SHX2_2 = SHX2_2.Utils
    SHX2_2 = SHX2_2.DisableKeys
    SHX3_2 = SHX1_2.duration
    SHX2_2(SHX3_2)
  end
  SHX2_2 = CreateThread
  function SHX3_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3
    SHX0_3 = GetPlayerPed
    SHX1_3 = GetPlayerFromServerId
    SHX2_3 = SHX0_2
    SHX1_3, SHX2_3, SHX3_3 = SHX1_3(SHX2_3)
    SHX0_3 = SHX0_3(SHX1_3, SHX2_3, SHX3_3)
    SHX1_3 = SetTimeout
    SHX2_3 = SHX1_2.timeout
    function SHX3_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4, SHX8_4, SHX9_4, SHX10_4, SHX11_4, SHX12_4, SHX13_4, SHX14_4, SHX15_4, SHX16_4, SHX17_4, SHX18_4
      SHX0_4 = LoadAnimDict
      SHX1_4 = SHX1_2.dict
      SHX0_4(SHX1_4)
      SHX0_4 = GetEntityCoords
      SHX1_4 = SHX0_3
      SHX0_4 = SHX0_4(SHX1_4)
      SHX1_4 = GetEntityRotation
      SHX2_4 = SHX0_3
      SHX1_4 = SHX1_4(SHX2_4)
      SHX2_4 = TaskPlayAnimAdvanced
      SHX3_4 = SHX0_3
      SHX4_4 = SHX1_2.dict
      SHX5_4 = SHX1_2.name
      SHX6_4 = SHX1_2.posX
      if not SHX6_4 then
        SHX6_4 = SHX0_4.x
      end
      SHX7_4 = SHX1_2.posY
      if not SHX7_4 then
        SHX7_4 = SHX0_4.y
      end
      SHX8_4 = SHX1_2.posZ
      if not SHX8_4 then
        SHX8_4 = SHX0_4.z
      end
      SHX9_4 = SHX1_2.rotX
      if not SHX9_4 then
        SHX9_4 = SHX1_4.x
      end
      SHX10_4 = SHX1_2.rotY
      if not SHX10_4 then
        SHX10_4 = SHX1_4.y
      end
      SHX11_4 = SHX1_2.rotZ
      if not SHX11_4 then
        SHX11_4 = SHX1_4.z
      end
      SHX12_4 = SHX1_2.animEnterSpeed
      SHX13_4 = SHX1_2.animExitSpeed
      SHX14_4 = SHX1_2.duration
      SHX15_4 = SHX1_2.movecode
      SHX16_4 = SHX1_2.animTime
      SHX17_4 = SHX1_2.p14
      SHX18_4 = SHX1_2.p15
      SHX2_4(SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4, SHX8_4, SHX9_4, SHX10_4, SHX11_4, SHX12_4, SHX13_4, SHX14_4, SHX15_4, SHX16_4, SHX17_4, SHX18_4)
    end
    SHX1_3(SHX2_3, SHX3_3)
  end
  SHX2_2(SHX3_2)
end
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = RegisterNetEvent
SHX4_1 = "pzfx:createobj:syncC"
SHX3_1(SHX4_1)
SHX3_1 = AddEventHandler
SHX4_1 = "pzfx:createobj:syncC"
function SHX5_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2
  SHX6_2 = nil
  if SHX3_2 then
    SHX7_2 = GetPlayerPed
    SHX8_2 = GetPlayerFromServerId
    SHX9_2 = SHX3_2
    SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2 = SHX8_2(SHX9_2)
    SHX7_2 = SHX7_2(SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2)
    SHX6_2 = SHX7_2
    SHX7_2 = vector3
    SHX8_2 = SHX1_2.x
    SHX9_2 = SHX1_2.y
    SHX10_2 = SHX1_2.z
    SHX10_2 = SHX10_2 - 1
    SHX7_2 = SHX7_2(SHX8_2, SHX9_2, SHX10_2)
    SHX1_2 = SHX7_2
  end
  SHX7_2 = HasModelLoaded
  SHX8_2 = SHX0_2
  SHX7_2 = SHX7_2(SHX8_2)
  if not SHX7_2 then
    SHX7_2 = LoadPropDict
    SHX8_2 = SHX0_2
    SHX7_2(SHX8_2)
  end
  SHX7_2 = CreateObject
  SHX8_2 = GetHashKey
  SHX9_2 = SHX0_2
  SHX8_2 = SHX8_2(SHX9_2)
  SHX9_2 = SHX1_2.x
  SHX10_2 = SHX1_2.y
  SHX11_2 = SHX1_2.z
  SHX12_2 = false
  SHX13_2 = true
  SHX14_2 = false
  SHX7_2 = SHX7_2(SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2)
  SHX8_2 = nil
  SHX9_2 = nil
  SHX10_2 = DoesEntityExist
  SHX11_2 = SHX7_2
  SHX10_2 = SHX10_2(SHX11_2)
  if SHX10_2 then
    if SHX5_2 then
      SHX10_2 = SHX5_2.heading
      if SHX10_2 then
        SHX10_2 = SetEntityHeading
        SHX11_2 = SHX7_2
        SHX12_2 = SHX5_2.heading
        SHX10_2(SHX11_2, SHX12_2)
      end
      SHX10_2 = SHX5_2.rotation
      if SHX10_2 then
        SHX10_2 = SHX5_2.rotation
        SHX11_2 = SetEntityRotation
        SHX12_2 = SHX7_2
        SHX13_2 = SHX10_2.x
        SHX14_2 = SHX10_2.y
        SHX15_2 = SHX10_2.z
        SHX16_2 = 2
        SHX17_2 = true
        SHX11_2(SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2)
      end
      SHX10_2 = SHX5_2.freeze
      if SHX10_2 then
        SHX10_2 = FreezeEntityPosition
        SHX11_2 = SHX7_2
        SHX12_2 = true
        SHX10_2(SHX11_2, SHX12_2)
      end
      SHX10_2 = SHX5_2.rotation2
      if SHX10_2 then
        SHX10_2 = SHX5_2.rotation2
        SHX10_2 = SHX10_2.tick
        if not SHX10_2 then
          SHX10_2 = 10
        end
        SHX11_2 = SHX5_2.rotation2
        SHX11_2 = SHX11_2.step
        if not SHX11_2 then
          SHX11_2 = 1.0
        end
        SHX12_2 = CreateThread
        function SHX13_2()
          -- [AI CLEANUP] Decompiled Lua - Fix these:
          -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
          -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
          -- 3. Replace goto/label with while/repeat-until where possible
          -- 4. Remove decompiler comments, add meaningful ones
          -- 5. Fix indentation and formatting
          
          local SHX0_3, SHX1_3, SHX2_3, SHX3_3
          while true do
            SHX0_3 = DoesEntityExist
            SHX1_3 = SHX7_2
            SHX0_3 = SHX0_3(SHX1_3)
            if not SHX0_3 then
              break
            end
            SHX0_3 = Wait
            SHX1_3 = SHX10_2
            SHX0_3(SHX1_3)
            SHX0_3 = GetEntityHeading
            SHX1_3 = SHX7_2
            SHX0_3 = SHX0_3(SHX1_3)
            SHX1_3 = SetEntityHeading
            SHX2_3 = SHX7_2
            SHX3_3 = SHX11_2
            SHX3_3 = SHX0_3 + SHX3_3
            SHX1_3(SHX2_3, SHX3_3)
          end
        end
        SHX12_2(SHX13_2)
      end
    end
    SHX10_2 = SetEntityAsMissionEntity
    SHX11_2 = SHX7_2
    SHX12_2 = true
    SHX13_2 = true
    SHX10_2(SHX11_2, SHX12_2, SHX13_2)
    if SHX5_2 then
      SHX10_2 = SHX5_2.noalpha
      if not SHX10_2 then
        SHX10_2 = SetEntityAlpha
        SHX11_2 = SHX7_2
        SHX12_2 = 0
        SHX13_2 = true
        SHX10_2(SHX11_2, SHX12_2, SHX13_2)
      end
    end
    if SHX3_2 then
      SHX10_2 = true
      SHX11_2 = 0
      SHX12_2 = {}
      SHX12_2.x = 0.0
      SHX12_2.y = 0.2
      SHX12_2.z = -0.05
      SHX12_2.rotx = -25.0
      SHX12_2.roty = 0.0
      SHX12_2.rotz = 0.0
      if SHX5_2 then
        SHX13_2 = SHX5_2.bone
        if SHX13_2 then
          SHX11_2 = SHX5_2.bone
        end
        SHX13_2 = SHX5_2.bone2
        if SHX13_2 then
          SHX13_2 = GetPedBoneIndex
          SHX14_2 = cache
          SHX14_2 = SHX14_2.ped
          SHX15_2 = SHX5_2.bone2
          SHX13_2 = SHX13_2(SHX14_2, SHX15_2)
          SHX11_2 = SHX13_2
        end
        SHX13_2 = SHX5_2.position
        if SHX13_2 then
          SHX12_2 = SHX5_2.position
        end
        SHX13_2 = SHX5_2.sync
        if SHX13_2 then
          SHX10_2 = false
        end
      end
      SHX13_2 = AttachEntityToEntity
      SHX14_2 = SHX7_2
      SHX15_2 = SHX6_2
      SHX16_2 = SHX11_2
      SHX17_2 = SHX12_2.x
      SHX18_2 = SHX12_2.y
      SHX19_2 = SHX12_2.z
      SHX20_2 = SHX12_2.rotx
      SHX21_2 = SHX12_2.roty
      SHX22_2 = SHX12_2.rotz
      SHX23_2 = false
      SHX24_2 = SHX10_2
      SHX25_2 = false
      SHX26_2 = true
      SHX27_2 = 1
      SHX28_2 = true
      SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2)
      SHX13_2 = SetEntityCollision
      SHX14_2 = SHX7_2
      SHX15_2 = true
      SHX13_2(SHX14_2, SHX15_2)
    end
    if SHX5_2 then
      SHX10_2 = SHX5_2.fxParams
      if SHX10_2 then
        SHX10_2 = SHX5_2.fxParams
        SHX11_2 = SHX10_2.offset
        if not SHX11_2 then
          SHX11_2 = {}
          SHX11_2.x = 0.0
          SHX11_2.y = 0.0
          SHX11_2.z = 0.0
        end
        SHX12_2 = SHX10_2.rot
        if not SHX12_2 then
          SHX12_2 = {}
          SHX12_2.x = 0.0
          SHX12_2.y = 0.0
          SHX12_2.z = 0.0
        end
        SHX13_2 = HasNamedPtfxAssetLoaded
        SHX14_2 = SHX10_2.dict
        SHX13_2 = SHX13_2(SHX14_2)
        if not SHX13_2 then
          SHX13_2 = RequestNamedPtfxAsset
          SHX14_2 = SHX10_2.dict
          SHX13_2(SHX14_2)
          while true do
            SHX13_2 = HasNamedPtfxAssetLoaded
            SHX14_2 = SHX10_2.dict
            SHX13_2 = SHX13_2(SHX14_2)
            if SHX13_2 then
              break
            end
            SHX13_2 = Wait
            SHX14_2 = 10
            SHX13_2(SHX14_2)
          end
        end
        SHX13_2 = UseParticleFxAssetNextCall
        SHX14_2 = SHX10_2.dict
        SHX13_2(SHX14_2)
        SHX13_2 = StartParticleFxLoopedOnEntity
        SHX14_2 = SHX10_2.particle
        SHX15_2 = SHX7_2
        SHX16_2 = SHX11_2.x
        SHX17_2 = SHX11_2.y
        SHX18_2 = SHX11_2.z
        SHX19_2 = SHX12_2.x
        SHX20_2 = SHX12_2.y
        SHX21_2 = SHX12_2.z
        SHX22_2 = SHX10_2.size
        SHX23_2 = false
        SHX24_2 = false
        SHX25_2 = false
        SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
        SHX8_2 = SHX13_2
        SHX13_2 = SHX10_2.rgb
        if SHX13_2 then
          SHX13_2 = SetParticleFxLoopedColour
          SHX14_2 = SHX8_2
          SHX15_2 = SHX10_2.rgb
          SHX15_2 = SHX15_2.r
          SHX16_2 = SHX10_2.rgb
          SHX16_2 = SHX16_2.g
          SHX17_2 = SHX10_2.rgb
          SHX17_2 = SHX17_2.b
          SHX18_2 = 0
          SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
        end
        SHX13_2 = SetParticleFxLoopedAlpha
        SHX14_2 = SHX8_2
        SHX15_2 = SHX10_2.alpha
        SHX13_2(SHX14_2, SHX15_2)
      end
      SHX10_2 = SHX5_2.fxParams2
      if SHX10_2 then
        SHX10_2 = SHX5_2.fxParams2
        SHX11_2 = SHX10_2.offset
        if not SHX11_2 then
          SHX11_2 = {}
          SHX11_2.x = 0.0
          SHX11_2.y = 0.0
          SHX11_2.z = 0.0
        end
        SHX12_2 = SHX10_2.rot
        if not SHX12_2 then
          SHX12_2 = {}
          SHX12_2.x = 0.0
          SHX12_2.y = 0.0
          SHX12_2.z = 0.0
        end
        SHX13_2 = HasNamedPtfxAssetLoaded
        SHX14_2 = SHX10_2.dict
        SHX13_2 = SHX13_2(SHX14_2)
        if not SHX13_2 then
          SHX13_2 = RequestNamedPtfxAsset
          SHX14_2 = SHX10_2.dict
          SHX13_2(SHX14_2)
          while true do
            SHX13_2 = HasNamedPtfxAssetLoaded
            SHX14_2 = SHX10_2.dict
            SHX13_2 = SHX13_2(SHX14_2)
            if SHX13_2 then
              break
            end
            SHX13_2 = Wait
            SHX14_2 = 10
            SHX13_2(SHX14_2)
          end
        end
        SHX13_2 = UseParticleFxAssetNextCall
        SHX14_2 = SHX10_2.dict
        SHX13_2(SHX14_2)
        SHX13_2 = StartParticleFxLoopedOnEntity
        SHX14_2 = SHX10_2.particle
        SHX15_2 = SHX7_2
        SHX16_2 = SHX11_2.x
        SHX17_2 = SHX11_2.y
        SHX18_2 = SHX11_2.z
        SHX19_2 = SHX12_2.x
        SHX20_2 = SHX12_2.y
        SHX21_2 = SHX12_2.z
        SHX22_2 = SHX10_2.size
        SHX23_2 = false
        SHX24_2 = false
        SHX25_2 = false
        SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
        SHX9_2 = SHX13_2
        SHX13_2 = SHX10_2.rgb
        if SHX13_2 then
          SHX13_2 = SetParticleFxLoopedColour
          SHX14_2 = SHX9_2
          SHX15_2 = SHX10_2.rgb
          SHX15_2 = SHX15_2.r
          SHX16_2 = SHX10_2.rgb
          SHX16_2 = SHX16_2.g
          SHX17_2 = SHX10_2.rgb
          SHX17_2 = SHX17_2.b
          SHX18_2 = 0
          SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
        end
        SHX13_2 = SetParticleFxLoopedAlpha
        SHX14_2 = SHX9_2
        SHX15_2 = SHX10_2.alpha
        SHX13_2(SHX14_2, SHX15_2)
      end
    end
    if SHX4_2 then
      SHX10_2 = SHX4_2.dict
      SHX11_2 = RequestAnimDict
      SHX12_2 = SHX10_2
      SHX11_2(SHX12_2)
      while true do
        SHX11_2 = HasAnimDictLoaded
        SHX12_2 = SHX10_2
        SHX11_2 = SHX11_2(SHX12_2)
        if SHX11_2 then
          break
        end
        SHX11_2 = print
        SHX12_2 = ".."
        SHX11_2(SHX12_2)
        SHX11_2 = Wait
        SHX12_2 = 500
        SHX11_2(SHX12_2)
      end
      SHX11_2 = SHX4_2.name
      SHX12_2 = HasAnimDictLoaded
      SHX13_2 = SHX10_2
      SHX12_2 = SHX12_2(SHX13_2)
      if SHX12_2 then
        SHX12_2 = PlayEntityAnim
        SHX13_2 = SHX7_2
        SHX14_2 = SHX11_2
        SHX15_2 = SHX10_2
        SHX16_2 = 8.0
        SHX17_2 = true
        SHX18_2 = false
        SHX19_2 = false
        SHX20_2 = 0
        SHX21_2 = 0
        SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2)
      end
    end
    if SHX5_2 then
      SHX10_2 = SHX5_2.noalpha
      if not SHX10_2 then
        SHX10_2 = 0
        SHX11_2 = 255
        if SHX5_2 then
          SHX12_2 = SHX5_2.alpha
          if SHX12_2 then
            SHX11_2 = SHX5_2.alpha
          end
        end
        while SHX10_2 < SHX11_2 do
          SHX12_2 = Wait
          SHX13_2 = 10
          SHX12_2(SHX13_2)
          SHX10_2 = SHX10_2 + 1
          SHX12_2 = SetEntityAlpha
          SHX13_2 = SHX7_2
          SHX14_2 = SHX10_2
          SHX12_2(SHX13_2, SHX14_2)
        end
      end
    end
    SHX10_2 = SetTimeout
    SHX11_2 = SHX2_2
    function SHX12_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3
      SHX0_3 = SetEntityInvincible
      SHX1_3 = SHX6_2
      SHX2_3 = false
      SHX0_3(SHX1_3, SHX2_3)
      SHX0_3 = DeleteEntity
      SHX1_3 = SHX7_2
      SHX0_3(SHX1_3)
      SHX0_3 = StopParticleFxLooped
      SHX1_3 = SHX8_2
      SHX2_3 = 0
      SHX0_3(SHX1_3, SHX2_3)
      SHX0_3 = StopParticleFxLooped
      SHX1_3 = SHX9_2
      SHX2_3 = 0
      SHX0_3(SHX1_3, SHX2_3)
      SHX0_3 = RemoveParticleFx
      SHX1_3 = SHX8_2
      SHX2_3 = true
      SHX0_3(SHX1_3, SHX2_3)
      SHX0_3 = RemoveParticleFx
      SHX1_3 = SHX9_2
      SHX2_3 = true
      SHX0_3(SHX1_3, SHX2_3)
    end
    SHX10_2(SHX11_2, SHX12_2)
  end
end
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = RegisterNetEvent
SHX4_1 = "pzfx:createobj2:syncC"
SHX3_1(SHX4_1)
SHX3_1 = AddEventHandler
SHX4_1 = "pzfx:createobj2:syncC"
function SHX5_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2
  SHX5_2 = false
  SHX6_2 = nil
  if SHX4_2 then
    SHX7_2 = SHX4_2.fromSky
    if SHX7_2 then
      SHX5_2 = true
    end
    SHX7_2 = SHX4_2.heading
    SHX6_2 = SHX7_2 or SHX6_2
    if not SHX7_2 then
      SHX6_2 = nil
    end
  end
  if SHX5_2 then
    SHX7_2 = nil
    SHX8_2 = SHX4_2.offsetZ
    if not SHX8_2 then
      SHX8_2 = 50.0
    end
    SHX9_2 = SHX4_2.latency
    if not SHX9_2 then
      SHX9_2 = 10
    end
    SHX10_2 = SHX4_2.tick
    if not SHX10_2 then
      SHX10_2 = 0.05
    end
    SHX11_2 = SHX4_2.rot
    if not SHX11_2 then
      SHX11_2 = nil
    end
    SHX12_2 = HasModelLoaded
    SHX13_2 = SHX0_2
    SHX12_2 = SHX12_2(SHX13_2)
    if not SHX12_2 then
      SHX12_2 = LoadPropDict
      SHX13_2 = SHX0_2
      SHX12_2(SHX13_2)
    end
    SHX12_2 = SHX1_2.z
    SHX13_2 = SHX1_2.z
    SHX13_2 = SHX13_2 + SHX8_2
    SHX14_2 = CreateObject
    SHX15_2 = GetHashKey
    SHX16_2 = SHX0_2
    SHX15_2 = SHX15_2(SHX16_2)
    SHX16_2 = SHX1_2.x
    SHX17_2 = SHX1_2.y
    SHX18_2 = SHX13_2
    SHX19_2 = 0
    SHX20_2 = 0
    SHX21_2 = true
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2)
    SHX15_2 = SetEntityAsMissionEntity
    SHX16_2 = SHX14_2
    SHX17_2 = true
    SHX18_2 = true
    SHX15_2(SHX16_2, SHX17_2, SHX18_2)
    SHX15_2 = SetEntityDynamic
    SHX16_2 = SHX14_2
    SHX17_2 = true
    SHX15_2(SHX16_2, SHX17_2)
    SHX15_2 = SetEntityCollision
    SHX16_2 = SHX14_2
    SHX17_2 = true
    SHX18_2 = true
    SHX15_2(SHX16_2, SHX17_2, SHX18_2)
    SHX15_2 = FreezeEntityPosition
    SHX16_2 = SHX14_2
    SHX17_2 = true
    SHX15_2(SHX16_2, SHX17_2)
    if SHX11_2 then
      SHX15_2 = SetEntityRotation
      SHX16_2 = SHX14_2
      SHX17_2 = SHX11_2.x
      SHX18_2 = SHX11_2.y
      SHX19_2 = SHX11_2.z
      SHX20_2 = 2
      SHX21_2 = true
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2)
    end
    if SHX6_2 then
      SHX15_2 = SetEntityHeading
      SHX16_2 = SHX14_2
      SHX17_2 = SHX6_2
      SHX15_2(SHX16_2, SHX17_2)
    end
    SHX15_2 = SHX4_2.fxParams
    if SHX15_2 then
      SHX15_2 = SHX4_2.fxParams
      SHX16_2 = SHX15_2.offset
      if not SHX16_2 then
        SHX16_2 = {}
        SHX16_2.x = 0.0
        SHX16_2.y = 0.0
        SHX16_2.z = 0.0
      end
      SHX17_2 = SHX15_2.rot
      if not SHX17_2 then
        SHX17_2 = {}
        SHX17_2.x = 0.0
        SHX17_2.y = 0.0
        SHX17_2.z = 0.0
      end
      SHX18_2 = HasNamedPtfxAssetLoaded
      SHX19_2 = SHX15_2.dict
      SHX18_2 = SHX18_2(SHX19_2)
      if not SHX18_2 then
        SHX18_2 = RequestNamedPtfxAsset
        SHX19_2 = SHX15_2.dict
        SHX18_2(SHX19_2)
        while true do
          SHX18_2 = HasNamedPtfxAssetLoaded
          SHX19_2 = SHX15_2.dict
          SHX18_2 = SHX18_2(SHX19_2)
          if SHX18_2 then
            break
          end
          SHX18_2 = Wait
          SHX19_2 = 10
          SHX18_2(SHX19_2)
        end
      end
      SHX18_2 = UseParticleFxAssetNextCall
      SHX19_2 = SHX15_2.dict
      SHX18_2(SHX19_2)
      SHX18_2 = StartParticleFxLoopedOnEntity
      SHX19_2 = SHX15_2.particle
      SHX20_2 = SHX14_2
      SHX21_2 = SHX16_2.x
      SHX22_2 = SHX16_2.y
      SHX23_2 = SHX16_2.z
      SHX24_2 = SHX17_2.x
      SHX25_2 = SHX17_2.y
      SHX26_2 = SHX17_2.z
      SHX27_2 = SHX15_2.size
      SHX28_2 = false
      SHX29_2 = false
      SHX30_2 = false
      SHX18_2 = SHX18_2(SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2)
      SHX7_2 = SHX18_2
      SHX18_2 = SHX15_2.rgb
      if SHX18_2 then
        SHX18_2 = SetParticleFxLoopedColour
        SHX19_2 = SHX7_2
        SHX20_2 = SHX15_2.rgb
        SHX20_2 = SHX20_2.r
        SHX21_2 = SHX15_2.rgb
        SHX21_2 = SHX21_2.g
        SHX22_2 = SHX15_2.rgb
        SHX22_2 = SHX22_2.b
        SHX23_2 = 0
        SHX18_2(SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2)
      end
      SHX18_2 = SetParticleFxLoopedAlpha
      SHX19_2 = SHX7_2
      SHX20_2 = SHX15_2.alpha
      SHX18_2(SHX19_2, SHX20_2)
    end
    while true do
      SHX15_2 = SHX12_2 + 0.5
      if not (SHX13_2 > SHX15_2) then
        break
      end
      SHX15_2 = Wait
      SHX16_2 = SHX9_2
      SHX15_2(SHX16_2)
      SHX13_2 = SHX13_2 - 0.1
      SHX15_2 = SetEntityCoords
      SHX16_2 = SHX14_2
      SHX17_2 = SHX1_2.x
      SHX18_2 = SHX1_2.y
      SHX19_2 = SHX13_2
      SHX20_2 = false
      SHX21_2 = false
      SHX22_2 = false
      SHX23_2 = true
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2)
    end
    SHX15_2 = FreezeEntityPosition
    SHX16_2 = SHX14_2
    SHX17_2 = true
    SHX15_2(SHX16_2, SHX17_2)
    SHX15_2 = SetTimeout
    SHX16_2 = SHX2_2
    function SHX17_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3
      SHX0_3 = SHX7_2
      if SHX0_3 then
        SHX0_3 = StopParticleFxLooped
        SHX1_3 = SHX7_2
        SHX2_3 = 0
        SHX0_3(SHX1_3, SHX2_3)
        SHX0_3 = RemoveParticleFx
        SHX1_3 = SHX7_2
        SHX2_3 = true
        SHX0_3(SHX1_3, SHX2_3)
      end
      SHX0_3 = DeleteEntity
      SHX1_3 = SHX14_2
      SHX0_3(SHX1_3)
    end
    SHX15_2(SHX16_2, SHX17_2)
  else
    SHX7_2 = nil
    if SHX3_2 then
      SHX8_2 = GetPlayerPed
      SHX9_2 = GetPlayerFromServerId
      SHX10_2 = SHX3_2
      SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2 = SHX9_2(SHX10_2)
      SHX8_2 = SHX8_2(SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2)
      SHX7_2 = SHX8_2
      SHX8_2 = vector3
      SHX9_2 = SHX1_2.x
      SHX10_2 = SHX1_2.y
      SHX11_2 = SHX1_2.z
      SHX11_2 = SHX11_2 - 1
      SHX8_2 = SHX8_2(SHX9_2, SHX10_2, SHX11_2)
      SHX1_2 = SHX8_2
    end
    SHX8_2 = HasModelLoaded
    SHX9_2 = SHX0_2
    SHX8_2 = SHX8_2(SHX9_2)
    if not SHX8_2 then
      SHX8_2 = LoadPropDict
      SHX9_2 = SHX0_2
      SHX8_2(SHX9_2)
    end
    SHX8_2 = 1.0
    SHX9_2 = 20
    SHX10_2 = nil
    if SHX4_2 then
      SHX11_2 = SHX4_2.offset
      SHX8_2 = SHX11_2 or SHX8_2
      if not SHX11_2 then
        SHX8_2 = 1.0
      end
      SHX11_2 = SHX4_2.latency
      SHX9_2 = SHX11_2 or SHX9_2
      if not SHX11_2 then
        SHX9_2 = 20.0
      end
      SHX11_2 = SHX4_2.rot
      SHX10_2 = SHX11_2 or SHX10_2
      if not SHX11_2 then
        SHX10_2 = nil
      end
    end
    SHX11_2 = SHX1_2.z
    SHX11_2 = SHX11_2 - SHX8_2
    SHX12_2 = CreateObject
    SHX13_2 = GetHashKey
    SHX14_2 = SHX0_2
    SHX13_2 = SHX13_2(SHX14_2)
    SHX14_2 = SHX1_2.x
    SHX15_2 = SHX1_2.y
    SHX16_2 = SHX11_2
    SHX17_2 = 0
    SHX18_2 = 0
    SHX19_2 = true
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    if SHX10_2 then
      SHX13_2 = SetEntityRotation
      SHX14_2 = SHX12_2
      SHX15_2 = SHX10_2.x
      SHX16_2 = SHX10_2.y
      SHX17_2 = SHX10_2.z
      SHX18_2 = 2
      SHX19_2 = true
      SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    end
    if SHX6_2 then
      SHX13_2 = SetEntityHeading
      SHX14_2 = SHX12_2
      SHX15_2 = SHX6_2
      SHX13_2(SHX14_2, SHX15_2)
    end
    if SHX3_2 then
      SHX13_2 = SetEntityInvincible
      SHX14_2 = SHX7_2
      SHX15_2 = true
      SHX13_2(SHX14_2, SHX15_2)
      SHX13_2 = AttachEntityToEntity
      SHX14_2 = SHX12_2
      SHX15_2 = SHX7_2
      SHX16_2 = 0
      SHX17_2 = 0.0
      SHX18_2 = 0.2
      SHX19_2 = -0.05
      SHX20_2 = -25.0
      SHX21_2 = 0.0
      SHX22_2 = 0.0
      SHX23_2 = true
      SHX24_2 = true
      SHX25_2 = false
      SHX26_2 = true
      SHX27_2 = 1
      SHX28_2 = true
      SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2)
    end
    SHX13_2 = SetEntityCollision
    SHX14_2 = SHX12_2
    SHX15_2 = true
    SHX16_2 = true
    SHX13_2(SHX14_2, SHX15_2, SHX16_2)
    SHX13_2 = FreezeEntityPosition
    SHX14_2 = SHX12_2
    SHX15_2 = true
    SHX13_2(SHX14_2, SHX15_2)
    if SHX4_2 then
      SHX13_2 = SHX4_2.alpha
      if SHX13_2 then
        SHX13_2 = SetEntityAlpha
        SHX14_2 = SHX12_2
        SHX15_2 = SHX4_2.alpha
        SHX13_2(SHX14_2, SHX15_2)
      end
    end
    while true do
      SHX13_2 = SHX1_2.z
      if not (SHX11_2 < SHX13_2) then
        break
      end
      SHX13_2 = Wait
      SHX14_2 = SHX9_2
      SHX13_2(SHX14_2)
      SHX11_2 = SHX11_2 + 0.05
      SHX13_2 = DeleteEntity
      SHX14_2 = SHX12_2
      SHX13_2(SHX14_2)
      SHX13_2 = CreateObject
      SHX14_2 = GetHashKey
      SHX15_2 = SHX0_2
      SHX14_2 = SHX14_2(SHX15_2)
      SHX15_2 = SHX1_2.x
      SHX16_2 = SHX1_2.y
      SHX17_2 = SHX11_2
      SHX18_2 = 0
      SHX19_2 = 0
      SHX20_2 = true
      SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
      SHX12_2 = SHX13_2
      SHX13_2 = SetEntityCollision
      SHX14_2 = SHX12_2
      SHX15_2 = true
      SHX16_2 = true
      SHX13_2(SHX14_2, SHX15_2, SHX16_2)
      SHX13_2 = FreezeEntityPosition
      SHX14_2 = SHX12_2
      SHX15_2 = true
      SHX13_2(SHX14_2, SHX15_2)
      if SHX10_2 then
        SHX13_2 = SetEntityRotation
        SHX14_2 = SHX12_2
        SHX15_2 = SHX10_2.x
        SHX16_2 = SHX10_2.y
        SHX17_2 = SHX10_2.z
        SHX18_2 = 2
        SHX19_2 = true
        SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
      end
      if SHX6_2 then
        SHX13_2 = SetEntityHeading
        SHX14_2 = SHX12_2
        SHX15_2 = SHX6_2
        SHX13_2(SHX14_2, SHX15_2)
      end
      if SHX4_2 then
        SHX13_2 = SHX4_2.alpha
        if SHX13_2 then
          SHX13_2 = SetEntityAlpha
          SHX14_2 = SHX12_2
          SHX15_2 = SHX4_2.alpha
          SHX13_2(SHX14_2, SHX15_2)
        end
      end
    end
    SHX13_2 = SetTimeout
    SHX14_2 = SHX2_2
    function SHX15_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3
      SHX0_3 = SetEntityInvincible
      SHX1_3 = SHX7_2
      SHX2_3 = false
      SHX0_3(SHX1_3, SHX2_3)
      SHX0_3 = DeleteEntity
      SHX1_3 = SHX12_2
      SHX0_3(SHX1_3)
    end
    SHX13_2(SHX14_2, SHX15_2)
  end
end
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = RegisterNetEvent
SHX4_1 = "pzfx:sound:syncC"
SHX3_1(SHX4_1)
SHX3_1 = AddEventHandler
SHX4_1 = "pzfx:sound:syncC"
function SHX5_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2
  SHX2_2 = CreateThread
  function SHX3_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3
    SHX0_3 = SetTimeout
    SHX1_3 = SHX0_2
    function SHX2_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4, SHX2_4
      SHX0_4 = Config
      SHX0_4 = SHX0_4.Sound
      if SHX0_4 then
        SHX0_4 = SendNUIMessage
        SHX1_4 = {}
        SHX1_4.type = "PlaySound"
        SHX2_4 = SHX1_2
        SHX1_4.data = SHX2_4
        SHX0_4(SHX1_4)
      end
    end
    SHX0_3(SHX1_3, SHX2_3)
  end
  SHX2_2(SHX3_2)
end
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = RegisterNetEvent
SHX4_1 = "pzfx:excommand:syncC"
SHX3_1(SHX4_1)
SHX3_1 = AddEventHandler
SHX4_1 = "pzfx:excommand:syncC"
function SHX5_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2
  SHX1_2 = ExecuteCommand
  SHX2_2 = "e "
  SHX3_2 = SHX0_2
  SHX2_2 = SHX2_2 .. SHX3_2
  SHX1_2(SHX2_2)
end
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = RegisterNetEvent
SHX4_1 = "pzfx:anim:syncC"
SHX3_1(SHX4_1)
SHX3_1 = AddEventHandler
SHX4_1 = "pzfx:anim:syncC"
function SHX5_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2
  SHX9_2 = cache
  SHX9_2 = SHX9_2.serverId
  if SHX9_2 == SHX0_2 then
    SHX9_2 = PZFX
    SHX9_2 = SHX9_2.Game
    SHX9_2 = SHX9_2.Utils
    SHX9_2 = SHX9_2.DisableKeys
    SHX10_2 = SHX4_2
    SHX9_2(SHX10_2)
  end
  SHX9_2 = SHX6_2 or SHX9_2
  if not SHX6_2 then
    SHX9_2 = 1
  end
  SHX10_2 = SHX8_2 or SHX10_2
  if not SHX8_2 then
    SHX10_2 = 0
  end
  SHX11_2 = SHX7_2 or SHX11_2
  if not SHX7_2 then
    SHX11_2 = 1.0
  end
  if SHX6_2 and nil == SHX7_2 then
    SHX11_2 = 5.0
  end
  SHX12_2 = CreateThread
  function SHX13_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3
    SHX0_3 = GetPlayerPed
    SHX1_3 = GetPlayerFromServerId
    SHX2_3 = SHX0_2
    SHX1_3, SHX2_3, SHX3_3 = SHX1_3(SHX2_3)
    SHX0_3 = SHX0_3(SHX1_3, SHX2_3, SHX3_3)
    SHX1_3 = SetTimeout
    SHX2_3 = SHX1_2
    function SHX3_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4, SHX8_4, SHX9_4, SHX10_4, SHX11_4
      SHX0_4 = LoadAnimDict
      SHX1_4 = SHX2_2
      SHX0_4(SHX1_4)
      SHX0_4 = TaskPlayAnim
      SHX1_4 = SHX0_3
      SHX2_4 = SHX2_2
      SHX3_4 = SHX3_2
      SHX4_4 = SHX11_2
      SHX5_4 = SHX11_2
      SHX6_4 = SHX4_2
      SHX7_4 = SHX9_2
      SHX8_4 = SHX10_2
      SHX9_4 = SHX5_2
      SHX10_4 = SHX5_2
      SHX11_4 = SHX5_2
      SHX0_4(SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4, SHX8_4, SHX9_4, SHX10_4, SHX11_4)
    end
    SHX1_3(SHX2_3, SHX3_3)
  end
  SHX12_2(SHX13_2)
end
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = {}
ANIM_SPEED = SHX3_1
SHX3_1 = RegisterNetEvent
SHX4_1 = "pzfx:animspeed:syncC"
SHX3_1(SHX4_1)
SHX3_1 = AddEventHandler
SHX4_1 = "pzfx:animspeed:syncC"
function SHX5_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX9_2, SHX10_2
  SHX9_2 = cache
  SHX9_2 = SHX9_2.serverId
  if SHX9_2 == SHX0_2 then
    SHX9_2 = PZFX
    SHX9_2 = SHX9_2.Game
    SHX9_2 = SHX9_2.Utils
    SHX9_2 = SHX9_2.DisableKeys
    SHX10_2 = SHX4_2
    SHX9_2(SHX10_2)
  end
  SHX9_2 = CreateThread
  function SHX10_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3
    SHX0_3 = SHX6_2
    if not SHX0_3 then
      SHX0_3 = 1
    end
    SHX1_3 = SHX7_2
    if not SHX1_3 then
      SHX1_3 = 1.0
    end
    SHX2_3 = SHX8_2
    if not SHX2_3 then
      SHX2_3 = 2.0
    end
    SHX3_3 = GetPlayerPed
    SHX4_3 = GetPlayerFromServerId
    SHX5_3 = SHX0_2
    SHX4_3, SHX5_3, SHX6_3 = SHX4_3(SHX5_3)
    SHX3_3 = SHX3_3(SHX4_3, SHX5_3, SHX6_3)
    SHX4_3 = SetTimeout
    SHX5_3 = SHX1_2
    function SHX6_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4, SHX8_4, SHX9_4, SHX10_4, SHX11_4
      SHX0_4 = LoadAnimDict
      SHX1_4 = SHX2_2
      SHX0_4(SHX1_4)
      SHX0_4 = TaskPlayAnim
      SHX1_4 = SHX3_3
      SHX2_4 = SHX2_2
      SHX3_4 = SHX3_2
      SHX4_4 = SHX1_3
      SHX5_4 = SHX1_3
      SHX6_4 = SHX4_2
      SHX7_4 = SHX0_3
      SHX8_4 = 0
      SHX9_4 = SHX5_2
      SHX10_4 = SHX5_2
      SHX11_4 = SHX5_2
      SHX0_4(SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4, SHX8_4, SHX9_4, SHX10_4, SHX11_4)
      SHX0_4 = CreateThread
      function SHX1_4()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_5, SHX1_5, SHX2_5, SHX3_5, SHX4_5
        SHX0_5 = ANIM_SPEED
        SHX1_5 = SHX0_2
        SHX0_5[SHX1_5] = true
        SHX0_5 = SetTimeout
        SHX1_5 = SHX4_2
        SHX1_5 = SHX1_5 + 200
        function SHX2_5()
          -- [AI CLEANUP] Decompiled Lua - Fix these:
          -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
          -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
          -- 3. Replace goto/label with while/repeat-until where possible
          -- 4. Remove decompiler comments, add meaningful ones
          -- 5. Fix indentation and formatting
          
          local SHX0_6, SHX1_6
          SHX0_6 = ANIM_SPEED
          SHX1_6 = SHX0_2
          SHX0_6[SHX1_6] = false
        end
        SHX0_5(SHX1_5, SHX2_5)
        while true do
          SHX0_5 = IsEntityPlayingAnim
          SHX1_5 = SHX3_3
          SHX2_5 = SHX2_2
          SHX3_5 = SHX3_2
          SHX4_5 = 3
          SHX0_5 = SHX0_5(SHX1_5, SHX2_5, SHX3_5, SHX4_5)
          if not SHX0_5 then
            SHX0_5 = ANIM_SPEED
            SHX1_5 = SHX0_2
            SHX0_5 = SHX0_5[SHX1_5]
            if not SHX0_5 then
              break
            end
          end
          SHX0_5 = SetAnimRate
          SHX1_5 = SHX3_3
          SHX2_5 = SHX2_3
          SHX0_5(SHX1_5, SHX2_5)
          SHX0_5 = Wait
          SHX1_5 = 0
          SHX0_5(SHX1_5)
        end
      end
      SHX0_4(SHX1_4)
    end
    SHX4_3(SHX5_3, SHX6_3)
  end
  SHX9_2(SHX10_2)
end
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = RegisterNetEvent
SHX4_1 = "pzfx:anim:ped:syncC"
SHX3_1(SHX4_1)
SHX3_1 = AddEventHandler
SHX4_1 = "pzfx:anim:ped:syncC"
function SHX5_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX6_2, SHX7_2, SHX8_2
  SHX6_2 = SHX4_2 or nil
  if not SHX4_2 then
    SHX6_2 = -1
  end
  SHX7_2 = CreateThread
  function SHX8_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3
    SHX0_3 = SetTimeout
    SHX1_3 = SHX6_2
    function SHX2_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4, SHX8_4, SHX9_4, SHX10_4, SHX11_4
      SHX0_4 = LoadAnimDict
      SHX1_4 = SHX2_2
      SHX0_4(SHX1_4)
      SHX0_4 = TaskPlayAnim
      SHX1_4 = SHX0_2
      SHX2_4 = SHX2_2
      SHX3_4 = SHX3_2
      SHX4_4 = 5.0
      SHX5_4 = 5.0
      SHX6_4 = SHX4_2
      SHX7_4 = 1
      SHX8_4 = 0
      SHX9_4 = SHX5_2
      SHX10_4 = SHX5_2
      SHX11_4 = SHX5_2
      SHX0_4(SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4, SHX8_4, SHX9_4, SHX10_4, SHX11_4)
    end
    SHX0_3(SHX1_3, SHX2_3)
  end
  SHX7_2(SHX8_2)
end
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = {}
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2
  SHX2_2 = SHX1_2.prop
  SHX3_2 = SHX1_2.bone
  SHX4_2 = SHX1_2.off
  SHX5_2 = SHX1_2.rot
  SHX6_2 = GetPlayerPed
  SHX7_2 = GetPlayerFromServerId
  SHX8_2 = SHX0_2
  SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2 = SHX7_2(SHX8_2)
  SHX6_2 = SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2)
  SHX7_2 = table
  SHX7_2 = SHX7_2.unpack
  SHX8_2 = GetEntityCoords
  SHX9_2 = SHX6_2
  SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2 = SHX8_2(SHX9_2)
  SHX7_2, SHX8_2, SHX9_2 = SHX7_2(SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2)
  SHX10_2 = HasModelLoaded
  SHX11_2 = SHX2_2
  SHX10_2 = SHX10_2(SHX11_2)
  if not SHX10_2 then
    SHX10_2 = LoadPropDict
    SHX11_2 = SHX2_2
    SHX10_2(SHX11_2)
  end
  SHX10_2 = CreateObject
  SHX11_2 = GetHashKey
  SHX12_2 = SHX2_2
  SHX11_2 = SHX11_2(SHX12_2)
  SHX12_2 = SHX7_2
  SHX13_2 = SHX8_2
  SHX14_2 = SHX9_2 + 0.2
  SHX15_2 = false
  SHX16_2 = true
  SHX17_2 = false
  SHX10_2 = SHX10_2(SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2)
  SHX11_2 = AttachEntityToEntity
  SHX12_2 = SHX10_2
  SHX13_2 = SHX6_2
  SHX14_2 = GetPedBoneIndex
  SHX15_2 = SHX6_2
  SHX16_2 = SHX3_2
  SHX14_2 = SHX14_2(SHX15_2, SHX16_2)
  SHX15_2 = SHX4_2.x
  SHX16_2 = SHX4_2.y
  SHX17_2 = SHX4_2.z
  SHX18_2 = SHX5_2.x
  SHX19_2 = SHX5_2.y
  SHX20_2 = SHX5_2.z
  SHX21_2 = true
  SHX22_2 = true
  SHX23_2 = false
  SHX24_2 = true
  SHX25_2 = 1
  SHX26_2 = true
  SHX11_2(SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2)
  SHX11_2 = SetModelAsNoLongerNeeded
  SHX12_2 = SHX2_2
  SHX11_2(SHX12_2)
  SHX11_2 = SHX3_1
  SHX11_2 = SHX11_2[SHX0_2]
  if not SHX11_2 then
    SHX11_2 = SHX3_1
    SHX12_2 = {}
    SHX11_2[SHX0_2] = SHX12_2
  end
  SHX11_2 = table
  SHX11_2 = SHX11_2.insert
  SHX12_2 = SHX3_1
  SHX12_2 = SHX12_2[SHX0_2]
  SHX13_2 = {}
  SHX13_2.prop = SHX10_2
  SHX13_2.name = SHX2_2
  SHX11_2(SHX12_2, SHX13_2)
  SHX11_2 = SHX1_2.removeAfter
  if SHX11_2 then
    SHX11_2 = SetTimeout
    SHX12_2 = SHX1_2.removeAfter
    function SHX13_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3
      SHX0_3 = DeleteEntity
      SHX1_3 = SHX10_2
      SHX0_3(SHX1_3)
    end
    SHX11_2(SHX12_2, SHX13_2)
  end
end
function SHX5_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2
  SHX2_2 = SHX3_1
  SHX2_2 = SHX2_2[SHX0_2]
  if SHX2_2 then
    SHX2_2 = SHX3_1
    SHX2_2 = SHX2_2[SHX0_2]
    SHX2_2 = #SHX2_2
    if SHX2_2 > 0 then
      SHX2_2 = pairs
      SHX3_2 = SHX3_1
      SHX3_2 = SHX3_2[SHX0_2]
      SHX2_2, SHX3_2, SHX4_2, SHX5_2 = SHX2_2(SHX3_2)
      for SHX6_2, SHX7_2 in SHX2_2, SHX3_2, SHX4_2, SHX5_2 do
        SHX8_2 = SHX7_2.name
        if SHX8_2 == SHX1_2 then
          SHX8_2 = Config
          SHX8_2 = SHX8_2.Debug
          if SHX8_2 then
            SHX8_2 = print
            SHX9_2 = "Deleting prop for player: "
            SHX10_2 = SHX0_2
            SHX11_2 = " name: "
            SHX12_2 = SHX7_2.name
            SHX9_2 = SHX9_2 .. SHX10_2 .. SHX11_2 .. SHX12_2
            SHX8_2(SHX9_2)
          end
          SHX8_2 = DeleteEntity
          SHX9_2 = SHX7_2.prop
          SHX8_2(SHX9_2)
          SHX8_2 = table
          SHX8_2 = SHX8_2.remove
          SHX9_2 = SHX3_1
          SHX9_2 = SHX9_2[SHX0_2]
          SHX10_2 = SHX6_2
          SHX8_2(SHX9_2, SHX10_2)
        end
      end
    end
  end
end
SHX6_1 = RegisterNetEvent
SHX7_1 = "pzfx:attachprop:syncC"
SHX6_1(SHX7_1)
SHX6_1 = AddEventHandler
SHX7_1 = "pzfx:attachprop:syncC"
function SHX8_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2
  SHX2_2 = SHX1_2.time
  if not SHX2_2 then
    SHX2_2 = 0
  end
  SHX3_2 = CreateThread
  function SHX4_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3
    SHX0_3 = SetTimeout
    SHX1_3 = SHX2_2
    function SHX2_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4, SHX2_4
      SHX0_4 = SHX4_1
      SHX1_4 = SHX0_2
      SHX2_4 = SHX1_2
      SHX0_4(SHX1_4, SHX2_4)
    end
    SHX0_3(SHX1_3, SHX2_3)
  end
  SHX3_2(SHX4_2)
end
SHX6_1(SHX7_1, SHX8_1)
SHX6_1 = RegisterNetEvent
SHX7_1 = "pzfx:deleteprop:syncC"
SHX6_1(SHX7_1)
SHX6_1 = AddEventHandler
SHX7_1 = "pzfx:deleteprop:syncC"
function SHX8_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = cache
  SHX3_2 = SHX3_2.serverId
  if SHX3_2 == SHX0_2 and SHX2_2 then
    SHX3_2 = StopAnimTask
    SHX4_2 = cache
    SHX4_2 = SHX4_2.ped
    SHX5_2 = SHX2_2.dict
    SHX6_2 = SHX2_2.clip
    SHX7_2 = 1.0
    SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
  end
  SHX3_2 = SHX5_1
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX3_2(SHX4_2, SHX5_2)
end
SHX6_1(SHX7_1, SHX8_1)
SHX6_1 = PZFX
SHX6_1 = SHX6_1.Game
SHX6_1 = SHX6_1.Utils
function SHX7_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2
  SHX1_2 = type
  SHX2_2 = SHX0_2
  SHX1_2 = SHX1_2(SHX2_2)
  if "string" == SHX1_2 then
    SHX1_2 = joaat
    SHX2_2 = SHX0_2
    SHX1_2 = SHX1_2(SHX2_2)
    SHX0_2 = SHX1_2
  end
  SHX1_2 = IsModelInCdimage
  SHX2_2 = SHX0_2
  SHX1_2 = SHX1_2(SHX2_2)
  if SHX1_2 then
    SHX1_2 = IsModelValid
    SHX2_2 = SHX0_2
    SHX1_2 = SHX1_2(SHX2_2)
    if SHX1_2 then
      SHX1_2 = lib
      SHX1_2 = SHX1_2.requestModel
      SHX2_2 = SHX0_2
      SHX1_2(SHX2_2)
      SHX1_2 = pcall
      SHX2_2 = SetPlayerModel
      SHX3_2 = PlayerId
      SHX3_2 = SHX3_2()
      SHX4_2 = SHX0_2
      SHX2_2, SHX3_2, SHX4_2 = SHX2_2(SHX3_2, SHX4_2)
      SHX1_2(SHX2_2, SHX3_2, SHX4_2)
      SHX1_2 = SetModelAsNoLongerNeeded
      SHX2_2 = SHX0_2
      SHX1_2(SHX2_2)
      SHX1_2 = SetPedDefaultComponentVariation
      SHX2_2 = PlayerPedId
      SHX2_2, SHX3_2, SHX4_2 = SHX2_2()
      SHX1_2(SHX2_2, SHX3_2, SHX4_2)
    end
  end
end
SHX6_1.SetPed = SHX7_1
SHX6_1 = PZFX
SHX6_1 = SHX6_1.Game
SHX6_1 = SHX6_1.Utils
function SHX7_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2
  SHX1_2 = "mp_m_freemode_01"
  if "m" == SHX0_2 then
    SHX1_2 = "mp_m_freemode_01"
  else
    SHX1_2 = "mp_f_freemode_01"
  end
  SHX2_2 = PZFX
  SHX2_2 = SHX2_2.Game
  SHX2_2 = SHX2_2.Utils
  SHX2_2 = SHX2_2.SetPed
  SHX3_2 = SHX1_2
  SHX2_2(SHX3_2)
end
SHX6_1.ResetPed = SHX7_1
SHX6_1 = RegisterNetEvent
SHX7_1 = "pzfx:showdmgc"
SHX6_1(SHX7_1)
SHX6_1 = AddEventHandler
SHX7_1 = "pzfx:showdmgc"
function SHX8_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX2_2 = PZFX
  SHX2_2 = SHX2_2.Game
  SHX2_2 = SHX2_2.Utils
  SHX2_2 = SHX2_2.DrawText3D
  SHX3_2 = SHX0_2
  SHX4_2 = SHX1_2
  SHX5_2 = 255
  SHX6_2 = 0
  SHX7_2 = 0
  SHX2_2(SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX6_1(SHX7_1, SHX8_1)
SHX6_1 = RegisterNetEvent
SHX7_1 = "pzfx:dmgc"
SHX6_1(SHX7_1)
SHX6_1 = AddEventHandler
SHX7_1 = "pzfx:dmgc"
function SHX8_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2
  SHX4_2 = SHX0_2.lock
  if not SHX4_2 then
    SHX4_2 = false
  end
  SHX5_2 = SHX0_2.dmg
  if SHX2_2 then
    SHX6_2 = UpdateDmg
    SHX7_2 = SHX0_2
    SHX8_2 = SHX2_2
    SHX6_2 = SHX6_2(SHX7_2, SHX8_2)
    SHX5_2 = SHX6_2
  end
  SHX6_2 = Config
  SHX6_2 = SHX6_2.Debug
  if SHX6_2 then
    SHX6_2 = print
    SHX7_2 = "[PZFX] Dmg updated"
    SHX8_2 = SHX5_2
    SHX6_2(SHX7_2, SHX8_2)
  end
  if SHX1_2 then
    SHX6_2 = FilterDmg
    SHX7_2 = SHX0_2
    SHX8_2 = SHX1_2
    SHX9_2 = SHX5_2
    SHX6_2 = SHX6_2(SHX7_2, SHX8_2, SHX9_2)
    SHX5_2 = SHX6_2
  end
  SHX6_2 = Config
  SHX6_2 = SHX6_2.Debug
  if SHX6_2 then
    SHX6_2 = print
    SHX7_2 = "[PZFX] Dmg filtered"
    SHX8_2 = SHX5_2
    SHX6_2(SHX7_2, SHX8_2)
  end
  SHX6_2 = ApplyDamageToPed
  SHX7_2 = cache
  SHX7_2 = SHX7_2.ped
  SHX8_2 = tonumber
  SHX9_2 = SHX5_2
  SHX8_2 = SHX8_2(SHX9_2)
  SHX9_2 = true
  SHX6_2(SHX7_2, SHX8_2, SHX9_2)
  SHX6_2 = Config
  SHX6_2 = SHX6_2.DrawTextDmg
  if SHX6_2 then
    SHX6_2 = TriggerServerEvent
    SHX7_2 = "pzfx:showdmg"
    SHX8_2 = SHX3_2
    SHX9_2 = GetEntityCoords
    SHX10_2 = cache
    SHX10_2 = SHX10_2.ped
    SHX9_2 = SHX9_2(SHX10_2)
    SHX10_2 = tonumber
    SHX11_2 = SHX5_2
    SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2 = SHX10_2(SHX11_2)
    SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2)
  end
  SHX6_2 = SHX0_2.hitsound
  if SHX6_2 then
    SHX6_2 = PZFX
    SHX6_2 = SHX6_2.Game
    SHX6_2 = SHX6_2.Utils
    SHX6_2 = SHX6_2.PlaySoundAfter
    SHX7_2 = 200
    SHX8_2 = SHX0_2.hitsound
    SHX6_2(SHX7_2, SHX8_2)
  end
  SHX6_2 = SHX0_2.hiteffect
  if SHX6_2 then
    SHX6_2 = PZFX
    SHX6_2 = SHX6_2.Effects
    SHX6_2 = SHX6_2.GetEffect
    SHX7_2 = SHX0_2.hiteffect
    SHX7_2 = SHX7_2.id
    SHX8_2 = nil
    SHX9_2 = SHX0_2.hiteffect
    SHX9_2 = SHX9_2.fx
    SHX6_2(SHX7_2, SHX8_2, SHX9_2)
  end
  SHX6_2 = SHX0_2.effects
  if not SHX6_2 then
    SHX6_2 = {}
  end
  SHX7_2 = pairs
  SHX8_2 = SHX6_2
  SHX7_2, SHX8_2, SHX9_2, SHX10_2 = SHX7_2(SHX8_2)
  for SHX11_2, SHX12_2 in SHX7_2, SHX8_2, SHX9_2, SHX10_2 do
    if "fire" == SHX11_2 then
      SHX13_2 = PZFX
      SHX13_2 = SHX13_2.Game
      SHX13_2 = SHX13_2.Fire
      SHX14_2 = SHX12_2.time
      SHX15_2 = cache
      SHX15_2 = SHX15_2.ped
      SHX13_2(SHX14_2, SHX15_2)
    end
    if "move" == SHX11_2 then
      SHX13_2 = PZFX
      SHX13_2 = SHX13_2.Game
      SHX13_2 = SHX13_2.MovePed
      SHX14_2 = SHX12_2
      SHX15_2 = cache
      SHX15_2 = SHX15_2.ped
      SHX13_2(SHX14_2, SHX15_2)
    end
    if "stun" == SHX11_2 then
      SHX13_2 = PZFX
      SHX13_2 = SHX13_2.Game
      SHX13_2 = SHX13_2.Stun
      SHX14_2 = SHX12_2
      SHX15_2 = cache
      SHX15_2 = SHX15_2.ped
      SHX13_2(SHX14_2, SHX15_2)
    end
    if "shake" == SHX11_2 then
      SHX13_2 = PZFX
      SHX13_2 = SHX13_2.Game
      SHX13_2 = SHX13_2.Shake
      SHX14_2 = SHX12_2
      SHX15_2 = cache
      SHX15_2 = SHX15_2.ped
      SHX13_2(SHX14_2, SHX15_2)
    end
    if "taunt" == SHX11_2 then
      SHX13_2 = PZFX
      SHX13_2 = SHX13_2.Game
      SHX13_2 = SHX13_2.Taunt
      SHX14_2 = SHX12_2
      SHX15_2 = cache
      SHX15_2 = SHX15_2.ped
      SHX13_2(SHX14_2, SHX15_2)
    end
    if "freeze" == SHX11_2 then
      SHX13_2 = PZFX
      SHX13_2 = SHX13_2.Game
      SHX13_2 = SHX13_2.Freeze2
      SHX14_2 = SHX12_2.time
      SHX15_2 = SHX12_2.anim
      SHX13_2(SHX14_2, SHX15_2)
    end
    if "root" == SHX11_2 then
      SHX13_2 = PZFX
      SHX13_2 = SHX13_2.Effects
      SHX13_2 = SHX13_2.Foots
      SHX14_2 = nil
      SHX15_2 = SHX12_2.fx
      SHX16_2 = nil
      SHX13_2(SHX14_2, SHX15_2, SHX16_2)
      SHX13_2 = TriggerServerEvent
      SHX14_2 = "pzfx:disablemov:sync"
      SHX15_2 = cache
      SHX15_2 = SHX15_2.serverId
      SHX16_2 = SHX12_2.time
      SHX13_2(SHX14_2, SHX15_2, SHX16_2)
    end
    if "polymorph" == SHX11_2 then
      SHX13_2 = GetEntityHealth
      SHX14_2 = cache
      SHX14_2 = SHX14_2.ped
      SHX13_2 = SHX13_2(SHX14_2)
      SHX14_2 = PZFX
      SHX14_2 = SHX14_2.Game
      SHX14_2 = SHX14_2.Utils
      SHX14_2 = SHX14_2.SetPed
      SHX15_2 = SHX12_2.ped
      SHX14_2(SHX15_2)
      SHX14_2 = SetPlayerInvincible
      SHX15_2 = cache
      SHX15_2 = SHX15_2.ped
      SHX16_2 = true
      SHX14_2(SHX15_2, SHX16_2)
      SHX14_2 = SetTimeout
      SHX15_2 = SHX12_2.time
      function SHX16_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3, SHX2_3, SHX3_3
        SHX0_3 = PZFX
        SHX0_3 = SHX0_3.Effects
        SHX0_3 = SHX0_3.AuraPower
        SHX1_3 = nil
        SHX2_3 = {}
        SHX2_3.dict = "scr_rcbarry2"
        SHX2_3.particle = "scr_clown_appears"
        SHX2_3.size = 2.0
        SHX2_3.duration = 3000
        SHX2_3.rgb = nil
        SHX2_3.alpha = 0.7
        SHX2_3.timeout = 200
        SHX2_3.offset = 0
        SHX0_3(SHX1_3, SHX2_3)
        SHX0_3 = PZFX
        SHX0_3 = SHX0_3.Game
        SHX0_3 = SHX0_3.Utils
        SHX0_3 = SHX0_3.PlaySoundAfter
        SHX1_3 = 200
        SHX2_3 = "arcane_hit"
        SHX0_3(SHX1_3, SHX2_3)
        SHX0_3 = Config
        SHX0_3 = SHX0_3.Framework
        if "ESX" == SHX0_3 then
          SHX0_3 = PZFX
          SHX0_3 = SHX0_3.Game
          SHX0_3 = SHX0_3.Utils
          SHX0_3 = SHX0_3.IsMpPed
          SHX1_3 = cache
          SHX1_3 = SHX1_3.ped
          SHX0_3 = SHX0_3(SHX1_3)
          SHX1_3 = PZFX
          SHX1_3 = SHX1_3.Game
          SHX1_3 = SHX1_3.Utils
          SHX1_3 = SHX1_3.ResetPed
          SHX2_3 = SHX0_3
          SHX1_3(SHX2_3)
          SHX1_3 = Config
          SHX1_3 = SHX1_3.ReloadSkinCustom
          if SHX1_3 then
            SHX1_3 = TriggerServerEvent
            SHX2_3 = "pzfx:custom:reloadskin"
            SHX1_3(SHX2_3)
          else
            SHX1_3 = SHX0_1.TriggerServerCallback
            SHX2_3 = "esx_skin:getPlayerSkin"
            function SHX3_3(SHX0_4)
              -- [AI CLEANUP] Decompiled Lua - Fix these:
              -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
              -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
              -- 3. Replace goto/label with while/repeat-until where possible
              -- 4. Remove decompiler comments, add meaningful ones
              -- 5. Fix indentation and formatting
              
              local SHX1_4, SHX2_4, SHX3_4
              SHX1_4 = TriggerEvent
              SHX2_4 = "skinchanger:loadSkin"
              SHX3_4 = SHX0_4
              SHX1_4(SHX2_4, SHX3_4)
            end
            SHX1_3(SHX2_3, SHX3_3)
          end
        end
        SHX0_3 = Config
        SHX0_3 = SHX0_3.Framework
        if "QB" == SHX0_3 then
          SHX0_3 = PZFX
          SHX0_3 = SHX0_3.Game
          SHX0_3 = SHX0_3.Utils
          SHX0_3 = SHX0_3.ReloadSkinQB
          SHX0_3()
        end
        SHX0_3 = Wait
        SHX1_3 = 1000
        SHX0_3(SHX1_3)
        SHX0_3 = SetPlayerInvincible
        SHX1_3 = cache
        SHX1_3 = SHX1_3.ped
        SHX2_3 = false
        SHX0_3(SHX1_3, SHX2_3)
        SHX0_3 = SetEntityHealth
        SHX1_3 = cache
        SHX1_3 = SHX1_3.ped
        SHX2_3 = SHX13_2
        SHX0_3(SHX1_3, SHX2_3)
      end
      SHX14_2(SHX15_2, SHX16_2)
    end
    if "slow" == SHX11_2 then
      SHX13_2 = PZFX
      SHX13_2 = SHX13_2.Game
      SHX13_2 = SHX13_2.SlowMo
      SHX14_2 = SHX12_2.coords
      SHX15_2 = SHX12_2.radius
      SHX16_2 = SHX12_2.time
      SHX13_2(SHX14_2, SHX15_2, SHX16_2)
    end
    if "screen" == SHX11_2 then
      SHX13_2 = PZFX
      SHX13_2 = SHX13_2.Game
      SHX13_2 = SHX13_2.ScrenFx
      SHX14_2 = SHX12_2
      SHX13_2(SHX14_2)
    end
    if "dot" == SHX11_2 then
      SHX13_2 = PZFX
      SHX13_2 = SHX13_2.Game
      SHX13_2 = SHX13_2.Dot
      SHX14_2 = SHX12_2
      SHX13_2(SHX14_2)
    end
  end
end
SHX6_1(SHX7_1, SHX8_1)
SHX6_1 = {}
SHX7_1 = PZFX
SHX7_1 = SHX7_1.Game
function SHX8_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2
  SHX1_2 = CreateThread
  function SHX2_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3
    SHX0_3 = "dot"
    SHX1_3 = SHX6_1
    SHX1_3 = #SHX1_3
    SHX0_3 = SHX0_3 .. SHX1_3
    SHX1_3 = SHX6_1
    SHX1_3[SHX0_3] = 1
    SHX1_3 = SHX0_2.tick
    if not SHX1_3 then
      SHX1_3 = 1000
    end
    SHX2_3 = SetTimeout
    SHX3_3 = SHX0_2.time
    function SHX4_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4
      SHX1_4 = SHX0_3
      SHX0_4 = SHX6_1
      SHX0_4[SHX1_4] = nil
    end
    SHX2_3(SHX3_3, SHX4_3)
    SHX2_3 = exports
    SHX2_3 = SHX2_3["pz-dot"]
    SHX3_3 = SHX2_3
    SHX2_3 = SHX2_3.Add
    SHX4_3 = SHX0_2
    SHX2_3(SHX3_3, SHX4_3)
    while true do
      SHX2_3 = SHX6_1
      SHX2_3 = SHX2_3[SHX0_3]
      if not SHX2_3 then
        break
      end
      SHX2_3 = PZFX
      SHX2_3 = SHX2_3.Effects
      SHX2_3 = SHX2_3.AuraPower
      SHX3_3 = nil
      SHX4_3 = SHX0_2.fx
      SHX2_3(SHX3_3, SHX4_3)
      SHX2_3 = SHX0_2.perc
      if SHX2_3 then
        SHX2_3 = GetEntityHealth
        SHX3_3 = cache
        SHX3_3 = SHX3_3.ped
        SHX2_3 = SHX2_3(SHX3_3)
        SHX2_3 = SHX2_3 - 100
        SHX3_3 = tonumber
        SHX4_3 = SHX0_2.perc
        SHX3_3 = SHX3_3(SHX4_3)
        SHX3_3 = SHX3_3 / 100
        SHX4_3 = math
        SHX4_3 = SHX4_3.ceil
        SHX5_3 = SHX2_3 * SHX3_3
        SHX4_3 = SHX4_3(SHX5_3)
        SHX5_3 = ApplyDamageToPed
        SHX6_3 = cache
        SHX6_3 = SHX6_3.ped
        SHX7_3 = SHX4_3
        SHX8_3 = true
        SHX5_3(SHX6_3, SHX7_3, SHX8_3)
        SHX5_3 = PZFX
        SHX5_3 = SHX5_3.Game
        SHX5_3 = SHX5_3.Utils
        SHX5_3 = SHX5_3.DrawText3D
        SHX6_3 = GetEntityCoords
        SHX7_3 = cache
        SHX7_3 = SHX7_3.ped
        SHX6_3 = SHX6_3(SHX7_3)
        SHX7_3 = SHX4_3
        SHX8_3 = 255
        SHX9_3 = 0
        SHX10_3 = 0
        SHX5_3(SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3)
      else
        SHX2_3 = ApplyDamageToPed
        SHX3_3 = cache
        SHX3_3 = SHX3_3.ped
        SHX4_3 = tonumber
        SHX5_3 = SHX0_2.dmg
        SHX4_3 = SHX4_3(SHX5_3)
        SHX5_3 = true
        SHX2_3(SHX3_3, SHX4_3, SHX5_3)
        SHX2_3 = PZFX
        SHX2_3 = SHX2_3.Game
        SHX2_3 = SHX2_3.Utils
        SHX2_3 = SHX2_3.DrawText3D
        SHX3_3 = GetEntityCoords
        SHX4_3 = cache
        SHX4_3 = SHX4_3.ped
        SHX3_3 = SHX3_3(SHX4_3)
        SHX4_3 = SHX0_2.dmg
        SHX5_3 = 255
        SHX6_3 = 0
        SHX7_3 = 0
        SHX2_3(SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3)
      end
      SHX2_3 = SHX0_2.screen
      if SHX2_3 then
        SHX2_3 = AnimpostfxStopAll
        SHX2_3()
        SHX2_3 = SHX0_2.screen
        SHX2_3 = SHX2_3.timecycle
        if not SHX2_3 then
          SHX2_3 = SHX0_2.screen
          SHX2_3 = SHX2_3.timecicle
        end
        SHX3_3 = SetTimecycleModifier
        SHX4_3 = SHX2_3
        SHX3_3(SHX4_3)
        SHX3_3 = AnimpostfxPlay
        SHX4_3 = SHX0_2.screen
        SHX4_3 = SHX4_3.animpostfx
        SHX5_3 = 0
        SHX6_3 = true
        SHX3_3(SHX4_3, SHX5_3, SHX6_3)
        SHX3_3 = SetTimeout
        SHX4_3 = SHX0_2.screen
        SHX4_3 = SHX4_3.duration
        function SHX5_3()
          -- [AI CLEANUP] Decompiled Lua - Fix these:
          -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
          -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
          -- 3. Replace goto/label with while/repeat-until where possible
          -- 4. Remove decompiler comments, add meaningful ones
          -- 5. Fix indentation and formatting
          
          local SHX0_4, SHX1_4
          SHX0_4 = AnimpostfxStopAll
          SHX0_4()
          SHX0_4 = ClearTimecycleModifier
          SHX0_4()
        end
        SHX3_3(SHX4_3, SHX5_3)
      end
      SHX2_3 = Wait
      SHX3_3 = SHX1_3
      SHX2_3(SHX3_3)
    end
  end
  SHX1_2(SHX2_2)
end
SHX7_1.Dot = SHX8_1
SHX7_1 = PZFX
SHX7_1 = SHX7_1.Game
function SHX8_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX1_2 = SHX0_2.screen
  SHX1_2 = SHX1_2.timecycle
  if not SHX1_2 then
    SHX1_2 = SHX0_2.screen
    SHX1_2 = SHX1_2.timecicle
  end
  SHX2_2 = AnimpostfxStopAll
  SHX2_2()
  SHX2_2 = SetTimecycleModifier
  SHX3_2 = SHX1_2
  SHX2_2(SHX3_2)
  SHX2_2 = AnimpostfxPlay
  SHX3_2 = SHX0_2.animpostfx
  SHX4_2 = 0
  SHX5_2 = true
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
  SHX2_2 = SetTimeout
  SHX3_2 = SHX0_2.duration
  function SHX4_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3
    SHX0_3 = AnimpostfxStopAll
    SHX0_3()
    SHX0_3 = ClearTimecycleModifier
    SHX0_3()
  end
  SHX2_2(SHX3_2, SHX4_2)
end
SHX7_1.ScrenFx = SHX8_1
SHX7_1 = PZFX
SHX7_1 = SHX7_1.Game
SHX7_1 = SHX7_1.Utils
function SHX8_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX1_2 = "m"
  SHX2_2 = GetHashKey
  SHX3_2 = "mp_m_freemode_01"
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = GetHashKey
  SHX4_2 = "mp_f_freemode_01"
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetEntityModel
  SHX5_2 = SHX0_2
  SHX4_2 = SHX4_2(SHX5_2)
  if SHX4_2 == SHX2_2 then
    SHX1_2 = "m"
  elseif SHX4_2 == SHX3_2 then
    SHX1_2 = "f"
  end
  SHX5_2 = Config
  SHX5_2 = SHX5_2.Debug
  if SHX5_2 then
    SHX5_2 = print
    SHX6_2 = "[PZFX] player sex : "
    SHX7_2 = SHX1_2
    SHX6_2 = SHX6_2 .. SHX7_2
    SHX5_2(SHX6_2)
  end
  return SHX1_2
end
SHX7_1.IsMpPed = SHX8_1
SHX7_1 = exports
SHX8_1 = "TriggerDamage"
SHX9_1 = PZFX
SHX9_1 = SHX9_1.Game
SHX9_1 = SHX9_1.TriggerDamage
SHX7_1(SHX8_1, SHX9_1)
SHX7_1 = PZFX
SHX7_1 = SHX7_1.Game
function SHX8_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = true
  SHX4_2 = lib
  SHX4_2 = SHX4_2.zones
  SHX4_2 = SHX4_2.sphere
  SHX5_2 = {}
  SHX5_2.coords = SHX0_2
  SHX5_2.radius = SHX1_2
  SHX6_2 = Config
  SHX6_2 = SHX6_2.Debug
  SHX5_2.debug = SHX6_2
  function SHX6_2(SHX0_3)
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX1_3, SHX2_3, SHX3_3
    SHX1_3 = SHX3_2
    if SHX1_3 then
      SHX1_3 = Config
      SHX1_3 = SHX1_3.Debug
      if SHX1_3 then
        SHX1_3 = print
        SHX2_3 = "[PZFX] Slow player"
        SHX1_3(SHX2_3)
      end
      SHX1_3 = SetPedMoveRateOverride
      SHX2_3 = cache
      SHX2_3 = SHX2_3.ped
      SHX3_3 = 0.8
      SHX1_3(SHX2_3, SHX3_3)
      SHX1_3 = SetTimeScale
      SHX2_3 = 0.4
      SHX1_3(SHX2_3)
    else
      SHX1_3 = Config
      SHX1_3 = SHX1_3.Debug
      if SHX1_3 then
        SHX1_3 = print
        SHX2_3 = "[PZFX] Slow zone"
        SHX1_3(SHX2_3)
      end
    end
  end
  SHX5_2.inside = SHX6_2
  function SHX6_2(SHX0_3)
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX1_3, SHX2_3
    SHX1_3 = Config
    SHX1_3 = SHX1_3.Debug
    if SHX1_3 then
      SHX1_3 = print
      SHX2_3 = "entered zone"
      SHX1_3(SHX2_3)
    end
    SHX1_3 = SetTimeScale
    SHX2_3 = 0.4
    SHX1_3(SHX2_3)
  end
  SHX5_2.onEnter = SHX6_2
  function SHX6_2(SHX0_3)
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX1_3, SHX2_3
    SHX1_3 = Config
    SHX1_3 = SHX1_3.Debug
    if SHX1_3 then
      SHX1_3 = print
      SHX2_3 = "left zone"
      SHX1_3(SHX2_3)
    end
    SHX1_3 = SetTimeScale
    SHX2_3 = 1.0
    SHX1_3(SHX2_3)
  end
  SHX5_2.onExit = SHX6_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = SetTimeout
  SHX6_2 = SHX2_2
  function SHX7_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3
    SHX0_3 = false
    SHX3_2 = SHX0_3
    SHX0_3 = SHX4_2
    SHX1_3 = SHX0_3
    SHX0_3 = SHX0_3.remove
    SHX0_3(SHX1_3)
    SHX0_3 = SetTimeScale
    SHX1_3 = 1.0
    SHX0_3(SHX1_3)
  end
  SHX5_2(SHX6_2, SHX7_2)
end
SHX7_1.SlowMo = SHX8_1
SHX7_1 = PZFX
SHX7_1 = SHX7_1.Game
function SHX8_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX5_2 = SHX1_2 or nil
  if not SHX1_2 then
    SHX5_2 = 5.0
  end
  SHX6_2 = SHX0_2 or SHX6_2
  if not SHX0_2 then
    SHX6_2 = 500
  end
  SHX7_2 = CreateThread
  function SHX8_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3
    SHX0_3 = true
    SHX1_3 = SetTimeout
    SHX2_3 = SHX0_2
    function SHX3_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4
      SHX0_4 = false
      SHX0_3 = SHX0_4
    end
    SHX1_3(SHX2_3, SHX3_3)
    while SHX0_3 do
      SHX1_3 = 10
      if SHX0_3 then
        SHX1_3 = 0
        SHX2_3 = DoForceFieldTick
        SHX3_3 = SHX5_2
        SHX4_3 = SHX2_2
        SHX5_3 = SHX3_2
        SHX6_3 = SHX4_2
        SHX2_3(SHX3_3, SHX4_3, SHX5_3, SHX6_3)
      end
      SHX2_3 = Wait
      SHX3_3 = SHX1_3
      SHX2_3(SHX3_3)
    end
  end
  SHX7_2(SHX8_2)
end
SHX7_1.Force = SHX8_1
SHX7_1 = {}
SHX8_1 = 5.0
SHX9_1 = 10.0
SHX10_1 = 15.0
SHX11_1 = 20.0
SHX12_1 = 50.0
SHX7_1[1] = SHX8_1
SHX7_1[2] = SHX9_1
SHX7_1[3] = SHX10_1
SHX7_1[4] = SHX11_1
SHX7_1[5] = SHX12_1
ForcefieldRadiusOps = SHX7_1
ForcefieldRadius = 5.0
function SHX7_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2
  SHX3_2 = SHX1_2
  SHX4_2 = GetEntityCoords
  SHX5_2 = SHX0_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = SHX4_2.x
  SHX6_2 = SHX3_2.x
  SHX5_2 = SHX5_2 - SHX6_2
  SHX6_2 = SHX4_2.y
  SHX7_2 = SHX3_2.y
  SHX6_2 = SHX6_2 - SHX7_2
  SHX7_2 = SHX4_2.z
  SHX8_2 = SHX3_2.z
  SHX7_2 = SHX7_2 - SHX8_2
  SHX8_2 = math
  SHX8_2 = SHX8_2.sqrt
  SHX9_2 = SHX5_2 * SHX5_2
  SHX10_2 = SHX6_2 * SHX6_2
  SHX9_2 = SHX9_2 + SHX10_2
  SHX10_2 = SHX7_2 * SHX7_2
  SHX9_2 = SHX9_2 + SHX10_2
  SHX8_2 = SHX8_2(SHX9_2)
  SHX9_2 = 10
  SHX9_2 = SHX9_2 / SHX8_2
  SHX10_2 = 1
  SHX10_2 = SHX10_2 - SHX8_2
  SHX11_2 = 1.04
  SHX10_2 = SHX11_2 ^ SHX10_2
  SHX9_2 = SHX9_2 * SHX10_2
  if SHX2_2 then
    SHX7_2 = SHX2_2
  end
  SHX10_2 = ApplyForceToEntity
  SHX11_2 = SHX0_2
  SHX12_2 = 1
  SHX13_2 = SHX9_2 * SHX5_2
  SHX14_2 = SHX9_2 * SHX6_2
  SHX15_2 = SHX9_2 * SHX7_2
  SHX16_2 = math
  SHX16_2 = SHX16_2.random
  SHX16_2 = SHX16_2()
  SHX17_2 = math
  SHX17_2 = SHX17_2.random
  SHX18_2 = -1
  SHX19_2 = 1
  SHX17_2 = SHX17_2(SHX18_2, SHX19_2)
  SHX16_2 = SHX16_2 * SHX17_2
  SHX17_2 = math
  SHX17_2 = SHX17_2.random
  SHX17_2 = SHX17_2()
  SHX18_2 = math
  SHX18_2 = SHX18_2.random
  SHX19_2 = -1
  SHX20_2 = 1
  SHX18_2 = SHX18_2(SHX19_2, SHX20_2)
  SHX17_2 = SHX17_2 * SHX18_2
  SHX18_2 = math
  SHX18_2 = SHX18_2.random
  SHX18_2 = SHX18_2()
  SHX19_2 = math
  SHX19_2 = SHX19_2.random
  SHX20_2 = -1
  SHX21_2 = 1
  SHX19_2 = SHX19_2(SHX20_2, SHX21_2)
  SHX18_2 = SHX18_2 * SHX19_2
  SHX19_2 = true
  SHX20_2 = false
  SHX21_2 = true
  SHX22_2 = true
  SHX23_2 = true
  SHX24_2 = true
  SHX10_2(SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2)
end
ApplyForce = SHX7_1
function SHX7_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2
  SHX1_2 = NetworkIsInSession
  if SHX1_2 then
    SHX1_2 = NetworkHasControlOfEntity
    SHX2_2 = SHX0_2
    SHX1_2 = SHX1_2(SHX2_2)
    if not SHX1_2 then
      goto SHX_LABEL_11
    end
  end
  SHX1_2 = true
  return SHX1_2
  -- [FIX IF ERROR] Move ::SHX_LABEL_11:: outside nested blocks until all 'goto SHX_LABEL_11' can see it
  ::SHX_LABEL_11::
  SHX1_2 = SetNetworkIdCanMigrate
  SHX2_2 = NetworkGetNetworkIdFromEntity
  SHX3_2 = SHX0_2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = true
  SHX1_2(SHX2_2, SHX3_2)
  SHX1_2 = NetworkRequestControlOfEntity
  SHX2_2 = SHX0_2
  return SHX1_2(SHX2_2)
end
RequestControlOnce = SHX7_1
function SHX7_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2
  SHX4_2 = PlayerPedId
  SHX4_2 = SHX4_2()
  SHX5_2 = SHX2_2 or SHX5_2
  if not SHX2_2 then
    SHX5_2 = GetEntityCoords
    SHX6_2 = PlayerPedId
    SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2 = SHX6_2()
    SHX5_2 = SHX5_2(SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2)
  end
  SHX6_2 = GetPlayersLastVehicle
  SHX6_2 = SHX6_2()
  SHX7_2 = IsPedInVehicle
  SHX8_2 = SHX4_2
  SHX9_2 = SHX6_2
  SHX10_2 = true
  SHX7_2 = SHX7_2(SHX8_2, SHX9_2, SHX10_2)
  SHX8_2 = GetGamePool
  SHX9_2 = "CVehicle"
  SHX8_2 = SHX8_2(SHX9_2)
  SHX9_2 = lib
  SHX9_2 = SHX9_2.getNearbyPeds
  SHX10_2 = SHX5_2
  SHX11_2 = SHX0_2
  SHX9_2, SHX10_2 = SHX9_2(SHX10_2, SHX11_2)
  SHX11_2 = lib
  SHX11_2 = SHX11_2.getNearbyPlayers
  SHX12_2 = SHX5_2
  SHX13_2 = SHX0_2
  SHX11_2, SHX12_2 = SHX11_2(SHX12_2, SHX13_2)
  SHX13_2 = pairs
  SHX14_2 = SHX11_2
  SHX13_2, SHX14_2, SHX15_2, SHX16_2 = SHX13_2(SHX14_2)
  for SHX17_2, SHX18_2 in SHX13_2, SHX14_2, SHX15_2, SHX16_2 do
    SHX19_2 = TriggerServerEvent
    SHX20_2 = "pzfx:server:force"
    SHX21_2 = GetPlayerServerId
    SHX22_2 = SHX18_2.id
    SHX21_2 = SHX21_2(SHX22_2)
    SHX22_2 = SHX5_2
    SHX23_2 = SHX1_2
    SHX24_2 = SHX3_2
    SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2)
  end
  SHX13_2 = pairs
  SHX14_2 = SHX9_2
  SHX13_2, SHX14_2, SHX15_2, SHX16_2 = SHX13_2(SHX14_2)
  for SHX17_2, SHX18_2 in SHX13_2, SHX14_2, SHX15_2, SHX16_2 do
    SHX19_2 = SetPedToRagdoll
    SHX20_2 = SHX18_2.ped
    SHX21_2 = 1000
    SHX22_2 = 1000
    SHX23_2 = 0
    SHX24_2 = 0
    SHX25_2 = 0
    SHX26_2 = 0
    SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2)
    SHX19_2 = RequestControlOnce
    SHX20_2 = SHX18_2.ped
    SHX19_2(SHX20_2)
    SHX19_2 = SetPedRagdollOnCollision
    SHX20_2 = SHX18_2.ped
    SHX21_2 = true
    SHX19_2(SHX20_2, SHX21_2)
    SHX19_2 = SetPedRagdollForceFall
    SHX20_2 = SHX18_2.ped
    SHX19_2(SHX20_2)
    SHX19_2 = ApplyForce
    SHX20_2 = SHX18_2.ped
    SHX21_2 = SHX5_2
    SHX22_2 = SHX3_2
    SHX19_2(SHX20_2, SHX21_2, SHX22_2)
  end
  SHX13_2 = 1
  SHX14_2 = #SHX8_2
  SHX15_2 = 1
  for SHX16_2 = SHX13_2, SHX14_2, SHX15_2 do
    if SHX7_2 then
      SHX17_2 = SHX8_2[SHX16_2]
      if SHX17_2 == SHX6_2 then
        goto SHX_LABEL_103
      end
    end
    SHX17_2 = GetEntityCoords
    SHX18_2 = SHX8_2[SHX16_2]
    SHX17_2 = SHX17_2(SHX18_2)
    SHX17_2 = SHX5_2 - SHX17_2
    SHX17_2 = #SHX17_2
    SHX18_2 = SHX0_2 * 2
    if SHX17_2 <= SHX18_2 then
      SHX17_2 = RequestControlOnce
      SHX18_2 = SHX8_2[SHX16_2]
      SHX17_2(SHX18_2)
      SHX17_2 = ApplyForce
      SHX18_2 = SHX8_2[SHX16_2]
      SHX19_2 = SHX5_2
      SHX20_2 = SHX3_2
      SHX17_2(SHX18_2, SHX19_2, SHX20_2)
    end
    -- [FIX IF ERROR] Move ::SHX_LABEL_103:: outside nested blocks until all 'goto SHX_LABEL_103' can see it
    ::SHX_LABEL_103::
  end
end
DoForceFieldTick = SHX7_1
SHX7_1 = RegisterNetEvent
SHX8_1 = "pzfx:client:force"
SHX7_1(SHX8_1)
SHX7_1 = AddEventHandler
SHX8_1 = "pzfx:client:force"
function SHX9_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2
  SHX4_2 = Config
  SHX4_2 = SHX4_2.CreatureCanRagdoll
  if SHX4_2 then
    SHX4_2 = Config
    SHX4_2 = SHX4_2.Debug
    if SHX4_2 then
      SHX4_2 = print
      SHX5_2 = "[PZFX] Ragdoll creature actived"
      SHX6_2 = SHX2_2
      SHX4_2(SHX5_2, SHX6_2)
    end
    SHX4_2 = exports
    SHX4_2 = SHX4_2["pzfx-creatures"]
    SHX5_2 = SHX4_2
    SHX4_2 = SHX4_2.SetCreatureCanRagdoll
    SHX6_2 = true
    SHX7_2 = SHX2_2 + 5000
    SHX4_2(SHX5_2, SHX6_2, SHX7_2)
  end
  SHX4_2 = SHX2_2 or SHX4_2
  if not SHX2_2 then
    SHX4_2 = 1000
  end
  SHX5_2 = GetPlayerPed
  SHX6_2 = GetPlayerFromServerId
  SHX7_2 = SHX0_2
  SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2 = SHX6_2(SHX7_2)
  SHX5_2 = SHX5_2(SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2)
  SHX6_2 = SetPedToRagdoll
  SHX7_2 = SHX5_2
  SHX8_2 = 1000
  SHX9_2 = 1000
  SHX10_2 = 0
  SHX11_2 = 0
  SHX12_2 = 0
  SHX13_2 = 0
  SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2)
  SHX6_2 = SetPedRagdollOnCollision
  SHX7_2 = SHX5_2
  SHX8_2 = true
  SHX6_2(SHX7_2, SHX8_2)
  SHX6_2 = SetPedRagdollForceFall
  SHX7_2 = SHX5_2
  SHX6_2(SHX7_2)
  SHX6_2 = ApplyForce
  SHX7_2 = SHX5_2
  SHX8_2 = SHX1_2
  SHX9_2 = SHX3_2
  SHX6_2(SHX7_2, SHX8_2, SHX9_2)
  SHX6_2 = GoDown
  SHX7_2 = SHX5_2
  SHX8_2 = SHX4_2
  SHX6_2(SHX7_2, SHX8_2)
end
SHX7_1(SHX8_1, SHX9_1)
function SHX7_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2
  SHX2_2 = true
  SHX3_2 = SetTimeout
  SHX4_2 = SHX1_2
  function SHX5_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3
    SHX0_3 = false
    SHX2_2 = SHX0_3
  end
  SHX3_2(SHX4_2, SHX5_2)
  while SHX2_2 do
    SHX3_2 = Wait
    SHX4_2 = 100
    SHX3_2(SHX4_2)
    SHX3_2 = SetPedToRagdoll
    SHX4_2 = SHX0_2
    SHX5_2 = 1000
    SHX6_2 = 1000
    SHX7_2 = 0
    SHX8_2 = 0
    SHX9_2 = 0
    SHX10_2 = 0
    SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2)
  end
end
GoDown = SHX7_1
SHX7_1 = PZFX
SHX7_1 = SHX7_1.Game
SHX7_1 = SHX7_1.Utils
function SHX8_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX0_2 = PlayerPedId
  SHX0_2 = SHX0_2()
  SHX1_2 = Config
  SHX1_2 = SHX1_2.ReloadSkinCustom
  if SHX1_2 then
    SHX1_2 = TriggerServerEvent
    SHX2_2 = "pzfx:custom:reloadskin"
    SHX1_2(SHX2_2)
  else
    SHX1_2 = nil
    SHX2_2 = SHX1_1.Functions
    SHX2_2 = SHX2_2.GetPlayerData
    SHX2_2 = SHX2_2()
    SHX2_2 = SHX2_2.charinfo
    SHX2_2 = SHX2_2.gender
    if 1 == SHX2_2 then
      SHX3_2 = GetHashKey
      SHX4_2 = "mp_f_freemode_01"
      SHX3_2 = SHX3_2(SHX4_2)
      SHX1_2 = SHX3_2
    else
      SHX3_2 = GetHashKey
      SHX4_2 = "mp_m_freemode_01"
      SHX3_2 = SHX3_2(SHX4_2)
      SHX1_2 = SHX3_2
    end
    SHX3_2 = RequestModel
    SHX4_2 = SHX1_2
    SHX3_2(SHX4_2)
    SHX3_2 = SetPlayerModel
    SHX4_2 = PlayerId
    SHX4_2 = SHX4_2()
    SHX5_2 = SHX1_2
    SHX3_2(SHX4_2, SHX5_2)
    SHX3_2 = SetModelAsNoLongerNeeded
    SHX4_2 = SHX1_2
    SHX3_2(SHX4_2)
    SHX3_2 = Wait
    SHX4_2 = 1000
    SHX3_2(SHX4_2)
    SHX3_2 = TriggerServerEvent
    SHX4_2 = "qb-clothes:loadPlayerSkin"
    SHX3_2(SHX4_2)
    SHX3_2 = TriggerServerEvent
    SHX4_2 = "qb-clothing:loadPlayerSkin"
    SHX3_2(SHX4_2)
  end
  SHX1_2 = Wait
  SHX2_2 = 200
  SHX1_2(SHX2_2)
  SHX1_2 = GetEntityMaxHealth
  SHX2_2 = SHX0_2
  SHX1_2 = SHX1_2(SHX2_2)
  SHX2_2 = GetEntityHealth
  SHX3_2 = SHX0_2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = SetPedMaxHealth
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX3_2(SHX4_2, SHX5_2)
  SHX3_2 = SetEntityHealth
  SHX4_2 = SHX0_2
  SHX5_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2)
end
SHX7_1.ReloadSkinQB = SHX8_1
SHX7_1 = PZFX
SHX7_1 = SHX7_1.Game
SHX7_1 = SHX7_1.Utils
function SHX8_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2
  SHX3_2 = lib
  SHX3_2 = SHX3_2.getNearbyPlayers
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2.range
  SHX3_2, SHX4_2 = SHX3_2(SHX4_2, SHX5_2)
  SHX5_2 = pairs
  SHX6_2 = SHX3_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerServerId
    SHX12_2 = SHX10_2.id
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = TriggerServerEvent
    SHX13_2 = "pzfx:pain:sync"
    SHX14_2 = SHX11_2
    SHX15_2 = SHX1_2
    SHX16_2 = SHX2_2
    SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2)
  end
end
SHX7_1.PainTargets = SHX8_1
SHX7_1 = RegisterNetEvent
SHX8_1 = "pzfx:pain:syncC"
SHX7_1(SHX8_1)
SHX7_1 = AddEventHandler
SHX8_1 = "pzfx:pain:syncC"
function SHX9_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2
  SHX2_2 = {}
  SHX2_2.dict = "melee@ghost@y0qtefin"
  SHX2_2.name = "gt_y0qtefin_rushrare_vic_clip"
  SHX2_2.time = 1000
  SHX2_2.flag = 7
  SHX2_2.start = 0.4
  SHX3_2 = CreateThread
  function SHX4_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3
    SHX0_3 = PZFX
    SHX0_3 = SHX0_3.Effects
    SHX0_3 = SHX0_3.Utils
    SHX0_3 = SHX0_3.WatchCoords
    SHX1_3 = cache
    SHX1_3 = SHX1_3.ped
    SHX2_3 = SHX1_2
    SHX0_3(SHX1_3, SHX2_3)
    SHX0_3 = SHX0_2.lock
    if not SHX0_3 then
      SHX0_3 = SHX2_2
    end
    if SHX0_3 then
      SHX1_3 = SHX0_3.anim
      SHX2_3 = SetTimeout
      SHX3_3 = 500
      function SHX4_3()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_4, SHX1_4, SHX2_4
        SHX0_4 = FreezeEntityPosition
        SHX1_4 = cache
        SHX1_4 = SHX1_4.ped
        SHX2_4 = false
        SHX0_4(SHX1_4, SHX2_4)
      end
      SHX2_3(SHX3_3, SHX4_3)
      SHX2_3 = PZFX
      SHX2_3 = SHX2_3.Game
      SHX2_3 = SHX2_3.DisabledPedThread
      SHX3_3 = 500
      SHX2_3(SHX3_3)
      SHX2_3 = FreezeEntityPosition
      SHX3_3 = cache
      SHX3_3 = SHX3_3.ped
      SHX4_3 = true
      SHX2_3(SHX3_3, SHX4_3)
      SHX2_3 = PZFX
      SHX2_3 = SHX2_3.Game
      SHX2_3 = SHX2_3.Utils
      SHX2_3 = SHX2_3.PlayAnimAfter
      SHX3_3 = PlayerId
      SHX3_3 = SHX3_3()
      SHX4_3 = 0
      SHX5_3 = SHX1_3.dict
      SHX6_3 = SHX1_3.name
      SHX7_3 = SHX1_3.time
      SHX8_3 = false
      SHX9_3 = nil
      SHX10_3 = 2.0
      SHX2_3(SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3)
    end
  end
  SHX3_2(SHX4_2)
end
SHX7_1(SHX8_1, SHX9_1)
SHX7_1 = PZFX
SHX7_1 = SHX7_1.Game
SHX7_1 = SHX7_1.Utils
function SHX8_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX5_2, SHX6_2
  SHX5_2 = CreateThread
  function SHX6_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3
    SHX0_3 = true
    SHX1_3 = SetTimeout
    SHX2_3 = 1000
    function SHX3_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4
      SHX0_4 = false
      SHX0_3 = SHX0_4
    end
    SHX1_3(SHX2_3, SHX3_3)
    SHX1_3 = World3dToScreen2d
    SHX2_3 = SHX0_2.x
    SHX3_3 = SHX0_2.y
    SHX4_3 = SHX0_2.z
    SHX1_3, SHX2_3, SHX3_3 = SHX1_3(SHX2_3, SHX3_3, SHX4_3)
    SHX4_3 = SHX0_2.z
    SHX5_3 = 0.1
    while SHX0_3 do
      SHX2_3 = SHX2_3 - 5.0E-4
      SHX3_3 = SHX3_3 - 5.0E-4
      SHX5_3 = SHX5_3 + 0.004
      SHX6_3 = SetTextOutline
      SHX7_3 = 1
      SHX6_3(SHX7_3)
      SHX6_3 = SetTextScale
      SHX7_3 = SHX5_3
      SHX8_3 = SHX5_3
      SHX6_3(SHX7_3, SHX8_3)
      SHX6_3 = SetTextFont
      SHX7_3 = Config
      SHX7_3 = SHX7_3.DrawDmgFont
      SHX6_3(SHX7_3)
      SHX6_3 = SetTextProportional
      SHX7_3 = 1
      SHX6_3(SHX7_3)
      SHX6_3 = SetTextColour
      SHX7_3 = SHX2_2
      SHX8_3 = SHX3_2
      SHX9_3 = SHX4_2
      SHX10_3 = 255
      SHX6_3(SHX7_3, SHX8_3, SHX9_3, SHX10_3)
      SHX6_3 = SetTextEntry
      SHX7_3 = "STRING"
      SHX6_3(SHX7_3)
      SHX6_3 = SetTextCentre
      SHX7_3 = true
      SHX6_3(SHX7_3)
      SHX6_3 = AddTextComponentString
      SHX7_3 = SHX1_2
      SHX6_3(SHX7_3)
      SHX6_3 = DrawText
      SHX7_3 = SHX2_3
      SHX8_3 = SHX3_3
      SHX6_3(SHX7_3, SHX8_3)
      SHX6_3 = Wait
      SHX7_3 = 0
      SHX6_3(SHX7_3)
    end
  end
  SHX5_2(SHX6_2)
end
SHX7_1.DrawText3D = SHX8_1
SHX7_1 = PZFX
SHX7_1 = SHX7_1.Game
function SHX8_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2
  SHX1_2 = SHX0_2.coords
  SHX2_2 = SHX0_2.range
  SHX3_2 = SHX0_2.fx
  SHX4_2 = lib
  SHX4_2 = SHX4_2.getNearbyPlayers
  SHX5_2 = SHX1_2
  SHX6_2 = SHX2_2
  SHX4_2, SHX5_2 = SHX4_2(SHX5_2, SHX6_2)
  SHX6_2 = #SHX4_2
  if SHX6_2 > 0 then
    SHX6_2 = pairs
    SHX7_2 = SHX4_2
    SHX6_2, SHX7_2, SHX8_2, SHX9_2 = SHX6_2(SHX7_2)
    for SHX10_2, SHX11_2 in SHX6_2, SHX7_2, SHX8_2, SHX9_2 do
      SHX12_2 = GetPlayerServerId
      SHX13_2 = SHX11_2.id
      SHX12_2 = SHX12_2(SHX13_2)
      SHX13_2 = TriggerServerEvent
      SHX14_2 = "pzfx:server:magnet"
      SHX15_2 = SHX12_2
      SHX16_2 = SHX0_2
      SHX13_2(SHX14_2, SHX15_2, SHX16_2)
      SHX13_2 = PZFX
      SHX13_2 = SHX13_2.Effects
      SHX13_2 = SHX13_2.AuraPower
      SHX14_2 = SHX12_2
      SHX15_2 = SHX3_2
      SHX13_2(SHX14_2, SHX15_2)
    end
  end
  SHX6_2 = PlayerPedId
  SHX6_2 = SHX6_2()
  SHX7_2 = GetPlayersLastVehicle
  SHX7_2 = SHX7_2()
  SHX8_2 = IsPedInVehicle
  SHX9_2 = SHX6_2
  SHX10_2 = SHX7_2
  SHX11_2 = true
  SHX8_2 = SHX8_2(SHX9_2, SHX10_2, SHX11_2)
  SHX9_2 = lib
  SHX9_2 = SHX9_2.getNearbyPeds
  SHX10_2 = SHX1_2
  SHX11_2 = SHX2_2
  SHX9_2, SHX10_2 = SHX9_2(SHX10_2, SHX11_2)
  SHX11_2 = GetGamePool
  SHX12_2 = "CVehicle"
  SHX11_2 = SHX11_2(SHX12_2)
  SHX12_2 = pairs
  SHX13_2 = SHX9_2
  SHX12_2, SHX13_2, SHX14_2, SHX15_2 = SHX12_2(SHX13_2)
  for SHX16_2, SHX17_2 in SHX12_2, SHX13_2, SHX14_2, SHX15_2 do
    SHX3_2.isPed = true
    SHX18_2 = ApplyMagnet
    SHX19_2 = SHX17_2.ped
    SHX20_2 = SHX0_2
    SHX21_2 = SHX17_2.ped
    SHX18_2(SHX19_2, SHX20_2, SHX21_2)
    SHX18_2 = PZFX
    SHX18_2 = SHX18_2.Effects
    SHX18_2 = SHX18_2.AuraPower
    SHX19_2 = PedToNet
    SHX20_2 = SHX17_2.ped
    SHX19_2 = SHX19_2(SHX20_2)
    SHX20_2 = SHX3_2
    SHX18_2(SHX19_2, SHX20_2)
  end
  SHX12_2 = 1
  SHX13_2 = #SHX11_2
  SHX14_2 = 1
  for SHX15_2 = SHX12_2, SHX13_2, SHX14_2 do
    if SHX8_2 then
      SHX16_2 = SHX11_2[SHX15_2]
      if SHX16_2 == SHX7_2 then
        goto SHX_LABEL_99
      end
    end
    SHX16_2 = GetEntityCoords
    SHX17_2 = SHX11_2[SHX15_2]
    SHX16_2 = SHX16_2(SHX17_2)
    SHX16_2 = SHX1_2 - SHX16_2
    SHX16_2 = #SHX16_2
    SHX17_2 = SHX0_2.range
    SHX17_2 = SHX17_2 * 2
    if SHX16_2 <= SHX17_2 then
      SHX16_2 = RequestControlOnce
      SHX17_2 = SHX11_2[SHX15_2]
      SHX16_2(SHX17_2)
      SHX16_2 = ApplyMagnet
      SHX17_2 = SHX11_2[SHX15_2]
      SHX18_2 = SHX0_2
      SHX19_2 = SHX11_2[SHX15_2]
      SHX16_2(SHX17_2, SHX18_2, SHX19_2)
    end
    -- [FIX IF ERROR] Move ::SHX_LABEL_99:: outside nested blocks until all 'goto SHX_LABEL_99' can see it
    ::SHX_LABEL_99::
  end
end
SHX7_1.Magnet = SHX8_1
function SHX7_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2
  SHX3_2 = SHX1_2.coords
  SHX4_2 = SHX1_2.radius
  SHX5_2 = SHX1_2.step
  SHX6_2 = SHX1_2.duration
  if not SHX6_2 then
    SHX6_2 = 500
  end
  SHX7_2 = SHX1_2.ragdoll
  if not SHX7_2 then
    SHX7_2 = false
  end
  SHX8_2 = SHX1_2.stop
  SHX9_2 = nil
  SHX10_2 = SHX1_2.tick
  if not SHX10_2 then
    SHX10_2 = 10
  end
  if SHX2_2 then
    SHX9_2 = SHX2_2
  else
    SHX11_2 = GetPlayerPed
    SHX12_2 = GetPlayerFromServerId
    SHX13_2 = SHX0_2
    SHX12_2, SHX13_2, SHX14_2 = SHX12_2(SHX13_2)
    SHX11_2 = SHX11_2(SHX12_2, SHX13_2, SHX14_2)
    SHX9_2 = SHX11_2
  end
  SHX11_2 = true
  SHX12_2 = SetTimeout
  SHX13_2 = SHX6_2
  function SHX14_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3
    SHX0_3 = false
    SHX11_2 = SHX0_3
  end
  SHX12_2(SHX13_2, SHX14_2)
  SHX12_2 = CreateThread
  function SHX13_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3
    SHX0_3 = SHX7_2
    if SHX0_3 then
      SHX0_3 = SetTimeout
      SHX1_3 = 0
      function SHX2_3()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_4, SHX1_4, SHX2_4
        SHX0_4 = GoDown
        SHX1_4 = SHX9_2
        SHX2_4 = 1000
        SHX0_4(SHX1_4, SHX2_4)
      end
      SHX0_3(SHX1_3, SHX2_3)
    end
    while true do
      SHX0_3 = SHX11_2
      if not SHX0_3 then
        break
      end
      SHX0_3 = GetEntityCoords
      SHX1_3 = SHX9_2
      SHX0_3 = SHX0_3(SHX1_3)
      SHX1_3 = SHX3_2
      SHX1_3 = SHX0_3 - SHX1_3
      SHX1_3 = #SHX1_3
      SHX2_3 = SHX4_2
      if SHX1_3 <= SHX2_3 and SHX1_3 > 1.0 then
        SHX2_3 = SHX3_2
        SHX2_3 = SHX2_3 - SHX0_3
        SHX3_3 = #SHX2_3
        SHX2_3 = SHX2_3 / SHX3_3
        SHX3_3 = SHX5_2
        SHX3_3 = SHX2_3 * SHX3_3
        SHX3_3 = SHX0_3 + SHX3_3
        SHX4_3 = SetEntityCoordsNoOffset
        SHX5_3 = SHX9_2
        SHX6_3 = SHX3_3.x
        SHX7_3 = SHX3_3.y
        SHX8_3 = SHX3_3.z
        SHX9_3 = false
        SHX10_3 = false
        SHX11_3 = false
        SHX12_3 = true
        SHX4_3(SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3)
      else
        SHX2_3 = SHX8_2
        if SHX2_3 then
          SHX2_3 = false
          SHX11_2 = SHX2_3
        end
      end
      SHX2_3 = Wait
      SHX3_3 = SHX10_2
      SHX2_3(SHX3_3)
    end
  end
  SHX12_2(SHX13_2)
end
ApplyMagnet = SHX7_1
SHX7_1 = RegisterNetEvent
SHX8_1 = "pzfx:client:magnet"
SHX7_1(SHX8_1)
SHX7_1 = AddEventHandler
SHX8_1 = "pzfx:client:magnet"
function SHX9_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2
  SHX2_2 = ApplyMagnet
  SHX3_2 = SHX0_2
  SHX4_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2)
end
SHX7_1(SHX8_1, SHX9_1)
SHX7_1 = PZFX
SHX7_1 = SHX7_1.Game
function SHX8_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2, SHX2_2, SHX3_2
  SHX0_2 = PZFX
  SHX0_2 = SHX0_2.Effects
  SHX0_2 = SHX0_2.Hands
  SHX1_2 = nil
  SHX2_2 = {}
  SHX2_2.dict = "scr_sum2_hal"
  SHX2_2.particle = "scr_sum2_hal_bike_flames_blue"
  SHX2_2.size = 1.0
  SHX2_2.duration = 2000
  SHX2_2.left = true
  SHX2_2.right = false
  SHX3_2 = {}
  SHX3_2.r = 0.0
  SHX3_2.g = 1.0
  SHX3_2.b = 0.0
  SHX2_2.rgb = SHX3_2
  SHX2_2.alpha = 0.1
  SHX2_2.loop = true
  SHX0_2(SHX1_2, SHX2_2)
  SHX0_2 = PZFX
  SHX0_2 = SHX0_2.Effects
  SHX0_2 = SHX0_2.AuraPower
  SHX1_2 = nil
  SHX2_2 = {}
  SHX2_2.dict = "scr_srr_hal"
  SHX2_2.particle = "scr_srr_hal_ghost_haze"
  SHX2_2.duration = 2000
  SHX2_2.alpha = 0.2
  SHX2_2.size = 6.0
  SHX2_2.rgb = nil
  SHX0_2(SHX1_2, SHX2_2)
end
SHX7_1.SpellBookAura = SHX8_1
