-- [AI CLEANUP] Decompiled Lua - Fix these:
-- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
-- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
-- 3. Replace goto/label with while/repeat-until where possible
-- 4. Remove decompiler comments, add meaningful ones
-- 5. Fix indentation and formatting

local SHX0_1, SHX1_1, SHX2_1, SHX3_1, SHX4_1
SHX0_1 = nil
SHX1_1 = nil
SHX2_1 = {}
Core = SHX2_1
SHX2_1 = Core
SHX3_1 = {}
SHX2_1.Players = SHX3_1
SHX2_1 = Core
SHX3_1 = {}
SHX2_1.Server = SHX3_1
SHX2_1 = AddEventHandler
SHX3_1 = "onResourceStart"
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2
  SHX1_2 = GetCurrentResourceName
  SHX1_2 = SHX1_2()
  if SHX1_2 ~= SHX0_2 then
    return
  end
  SHX1_2 = Config
  SHX1_2 = SHX1_2.Framework
  if "ESX" == SHX1_2 then
    SHX1_2 = print
    SHX2_2 = "[PZFX] ESX version started"
    SHX1_2(SHX2_2)
    SHX1_2 = exports
    SHX1_2 = SHX1_2.es_extended
    SHX2_2 = SHX1_2
    SHX1_2 = SHX1_2.getSharedObject
    SHX1_2 = SHX1_2(SHX2_2)
    SHX0_1 = SHX1_2
  end
  SHX1_2 = Config
  SHX1_2 = SHX1_2.Framework
  if "QB" == SHX1_2 then
    SHX1_2 = print
    SHX2_2 = "[PZFX] QB version started"
    SHX1_2(SHX2_2)
    SHX1_2 = exports
    SHX1_2 = SHX1_2["qb-core"]
    SHX2_2 = SHX1_2
    SHX1_2 = SHX1_2.GetCoreObject
    SHX1_2 = SHX1_2(SHX2_2)
    SHX1_1 = SHX1_2
  end
  SHX1_2 = Config
  SHX1_2 = SHX1_2.Framework
  if "ST" == SHX1_2 then
    SHX1_2 = print
    SHX2_2 = "[PZFX] STANDALONE version started"
    SHX1_2(SHX2_2)
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:magic"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:magic"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2
  SHX9_2 = source
  SHX10_2 = GetPlayers
  SHX10_2 = SHX10_2()
  SHX11_2 = GetPlayerRoutingBucket
  SHX12_2 = SHX9_2
  SHX11_2 = SHX11_2(SHX12_2)
  SHX12_2 = pairs
  SHX13_2 = SHX10_2
  SHX12_2, SHX13_2, SHX14_2, SHX15_2 = SHX12_2(SHX13_2)
  for SHX16_2, SHX17_2 in SHX12_2, SHX13_2, SHX14_2, SHX15_2 do
    SHX18_2 = GetPlayerRoutingBucket
    SHX19_2 = SHX17_2
    SHX18_2 = SHX18_2(SHX19_2)
    SHX19_2 = GetEntityCoords
    SHX20_2 = GetPlayerPed
    SHX21_2 = SHX17_2
    SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2 = SHX20_2(SHX21_2)
    SHX19_2 = SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2)
    SHX20_2 = GetEntityCoords
    SHX21_2 = GetPlayerPed
    SHX22_2 = SHX9_2
    SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2 = SHX21_2(SHX22_2)
    SHX20_2 = SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2)
    SHX21_2 = SHX19_2 - SHX20_2
    SHX21_2 = #SHX21_2
    SHX22_2 = Config
    SHX22_2 = SHX22_2.SyncDistance
    if SHX21_2 < SHX22_2 and SHX11_2 == SHX18_2 then
      SHX22_2 = TriggerClientEvent
      SHX23_2 = "pzfx:magic"
      SHX24_2 = SHX17_2
      SHX25_2 = SHX9_2
      SHX26_2 = SHX0_2
      SHX27_2 = SHX1_2
      SHX28_2 = SHX2_2
      SHX29_2 = SHX3_2
      SHX30_2 = SHX4_2
      SHX31_2 = SHX5_2
      SHX32_2 = SHX6_2
      SHX33_2 = SHX7_2
      SHX34_2 = SHX8_2
      SHX22_2(SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:steps"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:steps"
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2
  SHX1_2 = source
  SHX2_2 = GetPlayers
  SHX2_2 = SHX2_2()
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX1_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = pairs
  SHX5_2 = SHX2_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2 = SHX4_2(SHX5_2)
  for SHX8_2, SHX9_2 in SHX4_2, SHX5_2, SHX6_2, SHX7_2 do
    SHX10_2 = GetPlayerRoutingBucket
    SHX11_2 = SHX9_2
    SHX10_2 = SHX10_2(SHX11_2)
    SHX11_2 = GetEntityCoords
    SHX12_2 = GetPlayerPed
    SHX13_2 = SHX9_2
    SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2 = SHX12_2(SHX13_2)
    SHX11_2 = SHX11_2(SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX1_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    SHX13_2 = SHX11_2 - SHX12_2
    SHX13_2 = #SHX13_2
    SHX14_2 = Config
    SHX14_2 = SHX14_2.SyncDistance
    if SHX13_2 < SHX14_2 and SHX3_2 == SHX10_2 then
      SHX14_2 = TriggerClientEvent
      SHX15_2 = "pzfx:steps"
      SHX16_2 = SHX9_2
      SHX17_2 = SHX1_2
      SHX18_2 = SHX0_2
      SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:stepsprop"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:stepsprop"
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2
  SHX1_2 = source
  SHX2_2 = GetPlayerRoutingBucket
  SHX3_2 = SHX1_2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = GetPlayers
  SHX3_2 = SHX3_2()
  SHX4_2 = pairs
  SHX5_2 = SHX3_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2 = SHX4_2(SHX5_2)
  for SHX8_2, SHX9_2 in SHX4_2, SHX5_2, SHX6_2, SHX7_2 do
    SHX10_2 = GetPlayerRoutingBucket
    SHX11_2 = SHX9_2
    SHX10_2 = SHX10_2(SHX11_2)
    SHX11_2 = GetEntityCoords
    SHX12_2 = GetPlayerPed
    SHX13_2 = SHX9_2
    SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2 = SHX12_2(SHX13_2)
    SHX11_2 = SHX11_2(SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX1_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    SHX13_2 = SHX11_2 - SHX12_2
    SHX13_2 = #SHX13_2
    SHX14_2 = Config
    SHX14_2 = SHX14_2.SyncDistance
    if SHX13_2 < SHX14_2 and SHX2_2 == SHX10_2 then
      SHX14_2 = TriggerClientEvent
      SHX15_2 = "pzfx:stepspropc"
      SHX16_2 = SHX9_2
      SHX17_2 = SHX1_2
      SHX18_2 = SHX0_2
      SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:path"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:path"
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2
  SHX1_2 = source
  SHX2_2 = GetPlayerRoutingBucket
  SHX3_2 = SHX1_2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = GetPlayers
  SHX3_2 = SHX3_2()
  SHX4_2 = pairs
  SHX5_2 = SHX3_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2 = SHX4_2(SHX5_2)
  for SHX8_2, SHX9_2 in SHX4_2, SHX5_2, SHX6_2, SHX7_2 do
    SHX10_2 = GetPlayerRoutingBucket
    SHX11_2 = SHX9_2
    SHX10_2 = SHX10_2(SHX11_2)
    SHX11_2 = GetEntityCoords
    SHX12_2 = GetPlayerPed
    SHX13_2 = SHX9_2
    SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2 = SHX12_2(SHX13_2)
    SHX11_2 = SHX11_2(SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX1_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    SHX13_2 = SHX11_2 - SHX12_2
    SHX13_2 = #SHX13_2
    SHX14_2 = Config
    SHX14_2 = SHX14_2.SyncDistance
    if SHX13_2 < SHX14_2 and SHX2_2 == SHX10_2 then
      SHX14_2 = TriggerClientEvent
      SHX15_2 = "pzfx:path"
      SHX16_2 = SHX9_2
      SHX17_2 = SHX1_2
      SHX18_2 = SHX0_2
      SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:deletePed"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:deletePed"
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2
  SHX1_2 = NetworkGetEntityFromNetworkId
  SHX2_2 = SHX0_2
  SHX1_2 = SHX1_2(SHX2_2)
  SHX2_2 = DoesEntityExist
  SHX3_2 = SHX1_2
  SHX2_2 = SHX2_2(SHX3_2)
  if SHX2_2 then
    SHX2_2 = DeleteEntity
    SHX3_2 = SHX1_2
    SHX2_2(SHX3_2)
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:dmgs"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:dmgs"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2
  SHX2_2 = source
  SHX3_2 = TriggerClientEvent
  SHX4_2 = "pzfx:dmgc"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = Core
  SHX7_2 = SHX7_2.Players
  SHX7_2 = SHX7_2[SHX0_2]
  SHX8_2 = Core
  SHX8_2 = SHX8_2.Players
  SHX8_2 = SHX8_2[SHX2_2]
  SHX9_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:showdmg"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:showdmg"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerClientEvent
  SHX4_2 = "pzfx:showdmgc"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:triangle"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:triangle"
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2
  SHX1_2 = source
  SHX2_2 = GetPlayers
  SHX2_2 = SHX2_2()
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX1_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = pairs
  SHX5_2 = SHX2_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2 = SHX4_2(SHX5_2)
  for SHX8_2, SHX9_2 in SHX4_2, SHX5_2, SHX6_2, SHX7_2 do
    SHX10_2 = GetPlayerRoutingBucket
    SHX11_2 = SHX9_2
    SHX10_2 = SHX10_2(SHX11_2)
    SHX11_2 = GetEntityCoords
    SHX12_2 = GetPlayerPed
    SHX13_2 = SHX9_2
    SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2 = SHX12_2(SHX13_2)
    SHX11_2 = SHX11_2(SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX1_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    SHX13_2 = SHX11_2 - SHX12_2
    SHX13_2 = #SHX13_2
    SHX14_2 = Config
    SHX14_2 = SHX14_2.SyncDistance
    if SHX13_2 < SHX14_2 and SHX3_2 == SHX10_2 then
      SHX14_2 = TriggerClientEvent
      SHX15_2 = "pzfx:trianglec"
      SHX16_2 = SHX9_2
      SHX17_2 = SHX1_2
      SHX18_2 = SHX0_2
      SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:removep"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:removep"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2
  SHX2_2 = source
  SHX3_2 = GetPlayers
  SHX3_2 = SHX3_2()
  SHX4_2 = GetPlayerRoutingBucket
  SHX5_2 = SHX2_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = pairs
  SHX6_2 = SHX3_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX4_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:removepc"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX0_2
      SHX19_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:aura"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:aura"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:aura"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX2_2
      SHX19_2 = SHX0_2
      SHX20_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:hands"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:hands"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:hands"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX2_2
      SHX19_2 = SHX0_2
      SHX20_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:foots"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:foots"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:foots"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX2_2
      SHX19_2 = SHX0_2
      SHX20_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:head"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:head"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:head"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX2_2
      SHX19_2 = SHX0_2
      SHX20_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:bone"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:bone"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2
  SHX3_2 = source
  SHX4_2 = GetPlayerRoutingBucket
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetPlayers
  SHX5_2 = SHX5_2()
  SHX6_2 = pairs
  SHX7_2 = SHX5_2
  SHX6_2, SHX7_2, SHX8_2, SHX9_2 = SHX6_2(SHX7_2)
  for SHX10_2, SHX11_2 in SHX6_2, SHX7_2, SHX8_2, SHX9_2 do
    SHX12_2 = GetPlayerRoutingBucket
    SHX13_2 = SHX11_2
    SHX12_2 = SHX12_2(SHX13_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX11_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX14_2 = GetEntityCoords
    SHX15_2 = GetPlayerPed
    SHX16_2 = SHX3_2
    SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX15_2(SHX16_2)
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX15_2 = SHX13_2 - SHX14_2
    SHX15_2 = #SHX15_2
    SHX16_2 = Config
    SHX16_2 = SHX16_2.SyncDistance
    if SHX15_2 < SHX16_2 and SHX4_2 == SHX12_2 then
      SHX16_2 = TriggerClientEvent
      SHX17_2 = "pzfx:bone"
      SHX18_2 = SHX11_2
      SHX19_2 = SHX3_2
      SHX20_2 = SHX0_2
      SHX21_2 = SHX1_2
      SHX22_2 = SHX2_2
      SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:beam2"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:beam2"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2
  SHX3_2 = source
  SHX4_2 = GetPlayerRoutingBucket
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetPlayers
  SHX5_2 = SHX5_2()
  SHX6_2 = pairs
  SHX7_2 = SHX5_2
  SHX6_2, SHX7_2, SHX8_2, SHX9_2 = SHX6_2(SHX7_2)
  for SHX10_2, SHX11_2 in SHX6_2, SHX7_2, SHX8_2, SHX9_2 do
    SHX12_2 = GetPlayerRoutingBucket
    SHX13_2 = SHX11_2
    SHX12_2 = SHX12_2(SHX13_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX11_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX14_2 = GetEntityCoords
    SHX15_2 = GetPlayerPed
    SHX16_2 = SHX3_2
    SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX15_2(SHX16_2)
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX15_2 = SHX13_2 - SHX14_2
    SHX15_2 = #SHX15_2
    SHX16_2 = Config
    SHX16_2 = SHX16_2.SyncDistance
    if SHX15_2 < SHX16_2 and SHX4_2 == SHX12_2 then
      SHX16_2 = TriggerClientEvent
      SHX17_2 = "pzfx:beam2"
      SHX18_2 = SHX11_2
      SHX19_2 = SHX3_2
      SHX20_2 = SHX0_2
      SHX21_2 = SHX1_2
      SHX22_2 = SHX2_2
      SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:beameyes"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:beameyes"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2
  SHX3_2 = source
  SHX4_2 = GetPlayerRoutingBucket
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetPlayers
  SHX5_2 = SHX5_2()
  SHX6_2 = pairs
  SHX7_2 = SHX5_2
  SHX6_2, SHX7_2, SHX8_2, SHX9_2 = SHX6_2(SHX7_2)
  for SHX10_2, SHX11_2 in SHX6_2, SHX7_2, SHX8_2, SHX9_2 do
    SHX12_2 = GetPlayerRoutingBucket
    SHX13_2 = SHX11_2
    SHX12_2 = SHX12_2(SHX13_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX11_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX14_2 = GetEntityCoords
    SHX15_2 = GetPlayerPed
    SHX16_2 = SHX3_2
    SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX15_2(SHX16_2)
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX15_2 = SHX13_2 - SHX14_2
    SHX15_2 = #SHX15_2
    SHX16_2 = Config
    SHX16_2 = SHX16_2.SyncDistance
    if SHX15_2 < SHX16_2 and SHX4_2 == SHX12_2 then
      SHX16_2 = TriggerClientEvent
      SHX17_2 = "pzfx:beameyes"
      SHX18_2 = SHX11_2
      SHX19_2 = SHX3_2
      SHX20_2 = SHX0_2
      SHX21_2 = SHX1_2
      SHX22_2 = SHX2_2
      SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:raycastdmg"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:raycastdmg"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2
  SHX3_2 = source
  SHX4_2 = GetPlayerRoutingBucket
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetPlayers
  SHX5_2 = SHX5_2()
  SHX6_2 = pairs
  SHX7_2 = SHX5_2
  SHX6_2, SHX7_2, SHX8_2, SHX9_2 = SHX6_2(SHX7_2)
  for SHX10_2, SHX11_2 in SHX6_2, SHX7_2, SHX8_2, SHX9_2 do
    SHX12_2 = GetPlayerRoutingBucket
    SHX13_2 = SHX11_2
    SHX12_2 = SHX12_2(SHX13_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX11_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX14_2 = GetEntityCoords
    SHX15_2 = GetPlayerPed
    SHX16_2 = SHX3_2
    SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX15_2(SHX16_2)
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX15_2 = SHX13_2 - SHX14_2
    SHX15_2 = #SHX15_2
    SHX16_2 = Config
    SHX16_2 = SHX16_2.SyncDistance
    if SHX15_2 < SHX16_2 and SHX4_2 == SHX12_2 then
      SHX16_2 = TriggerClientEvent
      SHX17_2 = "pzfx:raycastdmg"
      SHX18_2 = SHX11_2
      SHX19_2 = SHX3_2
      SHX20_2 = SHX0_2
      SHX21_2 = SHX1_2
      SHX22_2 = SHX2_2
      SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:drain"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:drain"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2
  SHX3_2 = source
  SHX4_2 = GetPlayerRoutingBucket
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetPlayers
  SHX5_2 = SHX5_2()
  SHX6_2 = pairs
  SHX7_2 = SHX5_2
  SHX6_2, SHX7_2, SHX8_2, SHX9_2 = SHX6_2(SHX7_2)
  for SHX10_2, SHX11_2 in SHX6_2, SHX7_2, SHX8_2, SHX9_2 do
    SHX12_2 = GetPlayerRoutingBucket
    SHX13_2 = SHX11_2
    SHX12_2 = SHX12_2(SHX13_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX11_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX14_2 = GetEntityCoords
    SHX15_2 = GetPlayerPed
    SHX16_2 = SHX3_2
    SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX15_2(SHX16_2)
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX15_2 = SHX13_2 - SHX14_2
    SHX15_2 = #SHX15_2
    SHX16_2 = Config
    SHX16_2 = SHX16_2.SyncDistance
    if SHX15_2 < SHX16_2 and SHX4_2 == SHX12_2 then
      SHX16_2 = TriggerClientEvent
      SHX17_2 = "pzfx:drain"
      SHX18_2 = SHX11_2
      SHX19_2 = SHX3_2
      SHX20_2 = SHX0_2
      SHX21_2 = SHX1_2
      SHX22_2 = SHX2_2
      SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:meteora"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:meteora"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2
  SHX3_2 = source
  SHX4_2 = GetPlayerRoutingBucket
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetPlayers
  SHX5_2 = SHX5_2()
  SHX6_2 = pairs
  SHX7_2 = SHX5_2
  SHX6_2, SHX7_2, SHX8_2, SHX9_2 = SHX6_2(SHX7_2)
  for SHX10_2, SHX11_2 in SHX6_2, SHX7_2, SHX8_2, SHX9_2 do
    SHX12_2 = GetPlayerRoutingBucket
    SHX13_2 = SHX11_2
    SHX12_2 = SHX12_2(SHX13_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX11_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX14_2 = GetEntityCoords
    SHX15_2 = GetPlayerPed
    SHX16_2 = SHX3_2
    SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX15_2(SHX16_2)
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX15_2 = SHX13_2 - SHX14_2
    SHX15_2 = #SHX15_2
    SHX16_2 = Config
    SHX16_2 = SHX16_2.SyncDistance
    if SHX15_2 < SHX16_2 and SHX4_2 == SHX12_2 then
      SHX16_2 = TriggerClientEvent
      SHX17_2 = "pzfx:meteora"
      SHX18_2 = SHX11_2
      SHX19_2 = SHX3_2
      SHX20_2 = SHX0_2
      SHX21_2 = SHX1_2
      SHX22_2 = SHX2_2
      SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:vulcano"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:vulcano"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2
  SHX3_2 = source
  SHX4_2 = GetPlayerRoutingBucket
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetPlayers
  SHX5_2 = SHX5_2()
  SHX6_2 = pairs
  SHX7_2 = SHX5_2
  SHX6_2, SHX7_2, SHX8_2, SHX9_2 = SHX6_2(SHX7_2)
  for SHX10_2, SHX11_2 in SHX6_2, SHX7_2, SHX8_2, SHX9_2 do
    SHX12_2 = GetPlayerRoutingBucket
    SHX13_2 = SHX11_2
    SHX12_2 = SHX12_2(SHX13_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX11_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX14_2 = GetEntityCoords
    SHX15_2 = GetPlayerPed
    SHX16_2 = SHX3_2
    SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX15_2(SHX16_2)
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX15_2 = SHX13_2 - SHX14_2
    SHX15_2 = #SHX15_2
    SHX16_2 = Config
    SHX16_2 = SHX16_2.SyncDistance
    if SHX15_2 < SHX16_2 and SHX4_2 == SHX12_2 then
      SHX16_2 = TriggerClientEvent
      SHX17_2 = "pzfx:vulcano"
      SHX18_2 = SHX11_2
      SHX19_2 = SHX3_2
      SHX20_2 = SHX0_2
      SHX21_2 = SHX1_2
      SHX22_2 = SHX2_2
      SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:aurawp"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:aurawp"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2
  SHX3_2 = source
  SHX4_2 = GetPlayerRoutingBucket
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetPlayers
  SHX5_2 = SHX5_2()
  SHX6_2 = pairs
  SHX7_2 = SHX5_2
  SHX6_2, SHX7_2, SHX8_2, SHX9_2 = SHX6_2(SHX7_2)
  for SHX10_2, SHX11_2 in SHX6_2, SHX7_2, SHX8_2, SHX9_2 do
    SHX12_2 = GetPlayerRoutingBucket
    SHX13_2 = SHX11_2
    SHX12_2 = SHX12_2(SHX13_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX11_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX14_2 = GetEntityCoords
    SHX15_2 = GetPlayerPed
    SHX16_2 = SHX3_2
    SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX15_2(SHX16_2)
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX15_2 = SHX13_2 - SHX14_2
    SHX15_2 = #SHX15_2
    SHX16_2 = Config
    SHX16_2 = SHX16_2.SyncDistance
    if SHX15_2 < SHX16_2 and SHX4_2 == SHX12_2 then
      SHX16_2 = TriggerClientEvent
      SHX17_2 = "pzfx:aurawp"
      SHX18_2 = SHX11_2
      SHX19_2 = SHX3_2
      SHX20_2 = SHX0_2
      SHX21_2 = SHX1_2
      SHX22_2 = SHX2_2
      SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:aurapower"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:aurapower"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2
  SHX3_2 = source
  SHX4_2 = GetPlayerRoutingBucket
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  if SHX2_2 then
    SHX5_2 = TriggerClientEvent
    SHX6_2 = "pzfx:aurapower"
    SHX7_2 = SHX3_2
    SHX8_2 = SHX3_2
    SHX9_2 = SHX0_2
    SHX10_2 = SHX1_2
    SHX5_2(SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2)
  else
    SHX5_2 = GetPlayers
    SHX5_2 = SHX5_2()
    SHX6_2 = pairs
    SHX7_2 = SHX5_2
    SHX6_2, SHX7_2, SHX8_2, SHX9_2 = SHX6_2(SHX7_2)
    for SHX10_2, SHX11_2 in SHX6_2, SHX7_2, SHX8_2, SHX9_2 do
      SHX12_2 = GetPlayerRoutingBucket
      SHX13_2 = SHX11_2
      SHX12_2 = SHX12_2(SHX13_2)
      SHX13_2 = GetEntityCoords
      SHX14_2 = GetPlayerPed
      SHX15_2 = SHX11_2
      SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2 = SHX14_2(SHX15_2)
      SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2)
      SHX14_2 = GetEntityCoords
      SHX15_2 = GetPlayerPed
      SHX16_2 = SHX3_2
      SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2 = SHX15_2(SHX16_2)
      SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2)
      SHX15_2 = SHX13_2 - SHX14_2
      SHX15_2 = #SHX15_2
      SHX16_2 = Config
      SHX16_2 = SHX16_2.SyncDistance
      if SHX15_2 < SHX16_2 and SHX4_2 == SHX12_2 then
        SHX16_2 = TriggerClientEvent
        SHX17_2 = "pzfx:aurapower"
        SHX18_2 = SHX11_2
        SHX19_2 = SHX3_2
        SHX20_2 = SHX0_2
        SHX21_2 = SHX1_2
        SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2)
      end
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = Core
SHX2_1 = SHX2_1.Server
function SHX3_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX6_2, SHX7_2
  SHX6_2 = CreateThread
  function SHX7_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3
    SHX0_3 = pairs
    SHX1_3 = SHX0_2
    SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
    for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
      SHX6_3 = TriggerClientEvent
      SHX7_3 = "pzfx:"
      SHX8_3 = SHX5_2
      SHX7_3 = SHX7_3 .. SHX8_3
      SHX8_3 = SHX5_3
      SHX9_3 = SHX1_2
      SHX10_3 = SHX3_2
      SHX11_3 = SHX2_2
      SHX6_3(SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3)
      SHX6_3 = Wait
      SHX7_3 = SHX4_2
      SHX6_3(SHX7_3)
    end
  end
  SHX6_2(SHX7_2)
end
SHX2_1.Dispatch = SHX3_1
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:fingers"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:fingers"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:fingers"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX2_2
      SHX19_2 = SHX0_2
      SHX20_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:dome"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:dome"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = SHX1_2.full
      if SHX15_2 then
        SHX15_2 = TriggerClientEvent
        SHX16_2 = "pzfx:domeRainFull"
        SHX17_2 = SHX10_2
        SHX18_2 = SHX2_2
        SHX19_2 = SHX0_2
        SHX20_2 = SHX1_2
        SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
      else
        SHX15_2 = TriggerClientEvent
        SHX16_2 = "pzfx:dome"
        SHX17_2 = SHX10_2
        SHX18_2 = SHX2_2
        SHX19_2 = SHX0_2
        SHX20_2 = SHX1_2
        SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
      end
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:circle2"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:circle2"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:circle2"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX2_2
      SHX19_2 = SHX0_2
      SHX20_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:circle"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:circle"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:circle"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX2_2
      SHX19_2 = SHX0_2
      SHX20_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:spring"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:spring"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:spring"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX2_2
      SHX19_2 = SHX0_2
      SHX20_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:cross"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:cross"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:cross"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX2_2
      SHX19_2 = SHX0_2
      SHX20_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:disablemov:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:disablemov:sync"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerClientEvent
  SHX3_2 = "pzfx:disablemov:syncC"
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:levitate"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:levitate"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2
  SHX4_2 = source
  SHX5_2 = GetPlayerRoutingBucket
  SHX6_2 = SHX4_2
  SHX5_2 = SHX5_2(SHX6_2)
  SHX6_2 = GetPlayers
  SHX6_2 = SHX6_2()
  SHX7_2 = pairs
  SHX8_2 = SHX6_2
  SHX7_2, SHX8_2, SHX9_2, SHX10_2 = SHX7_2(SHX8_2)
  for SHX11_2, SHX12_2 in SHX7_2, SHX8_2, SHX9_2, SHX10_2 do
    SHX13_2 = GetPlayerRoutingBucket
    SHX14_2 = SHX12_2
    SHX13_2 = SHX13_2(SHX14_2)
    SHX14_2 = GetEntityCoords
    SHX15_2 = GetPlayerPed
    SHX16_2 = SHX12_2
    SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2 = SHX15_2(SHX16_2)
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2)
    SHX15_2 = GetEntityCoords
    SHX16_2 = GetPlayerPed
    SHX17_2 = SHX4_2
    SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2 = SHX16_2(SHX17_2)
    SHX15_2 = SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2)
    SHX16_2 = SHX14_2 - SHX15_2
    SHX16_2 = #SHX16_2
    SHX17_2 = Config
    SHX17_2 = SHX17_2.SyncDistance
    if SHX16_2 < SHX17_2 and SHX5_2 == SHX13_2 then
      SHX17_2 = TriggerClientEvent
      SHX18_2 = "pzfx:levitate:syncC"
      SHX19_2 = SHX12_2
      SHX20_2 = SHX0_2
      SHX21_2 = SHX1_2
      SHX22_2 = SHX2_2
      SHX23_2 = SHX3_2
      SHX17_2(SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:createobj:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:createobj:sync"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2
  SHX6_2 = source
  SHX7_2 = GetPlayerRoutingBucket
  SHX8_2 = SHX6_2
  SHX7_2 = SHX7_2(SHX8_2)
  SHX8_2 = GetPlayers
  SHX8_2 = SHX8_2()
  SHX9_2 = pairs
  SHX10_2 = SHX8_2
  SHX9_2, SHX10_2, SHX11_2, SHX12_2 = SHX9_2(SHX10_2)
  for SHX13_2, SHX14_2 in SHX9_2, SHX10_2, SHX11_2, SHX12_2 do
    SHX15_2 = GetPlayerRoutingBucket
    SHX16_2 = SHX14_2
    SHX15_2 = SHX15_2(SHX16_2)
    SHX16_2 = GetEntityCoords
    SHX17_2 = GetPlayerPed
    SHX18_2 = SHX14_2
    SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2 = SHX17_2(SHX18_2)
    SHX16_2 = SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2)
    SHX17_2 = GetEntityCoords
    SHX18_2 = GetPlayerPed
    SHX19_2 = SHX6_2
    SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2 = SHX18_2(SHX19_2)
    SHX17_2 = SHX17_2(SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2)
    SHX18_2 = SHX16_2 - SHX17_2
    SHX18_2 = #SHX18_2
    SHX19_2 = Config
    SHX19_2 = SHX19_2.SyncDistance
    if SHX18_2 < SHX19_2 and SHX7_2 == SHX15_2 then
      SHX19_2 = TriggerClientEvent
      SHX20_2 = "pzfx:createobj:syncC"
      SHX21_2 = SHX14_2
      SHX22_2 = SHX0_2
      SHX23_2 = SHX1_2
      SHX24_2 = SHX2_2
      SHX25_2 = SHX3_2
      SHX26_2 = SHX4_2
      SHX27_2 = SHX5_2
      SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:createobj2:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:createobj2:sync"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2
  SHX5_2 = source
  SHX6_2 = GetPlayerRoutingBucket
  SHX7_2 = SHX5_2
  SHX6_2 = SHX6_2(SHX7_2)
  SHX7_2 = GetPlayers
  SHX7_2 = SHX7_2()
  SHX8_2 = pairs
  SHX9_2 = SHX7_2
  SHX8_2, SHX9_2, SHX10_2, SHX11_2 = SHX8_2(SHX9_2)
  for SHX12_2, SHX13_2 in SHX8_2, SHX9_2, SHX10_2, SHX11_2 do
    SHX14_2 = GetPlayerRoutingBucket
    SHX15_2 = SHX13_2
    SHX14_2 = SHX14_2(SHX15_2)
    SHX15_2 = GetEntityCoords
    SHX16_2 = GetPlayerPed
    SHX17_2 = SHX13_2
    SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2 = SHX16_2(SHX17_2)
    SHX15_2 = SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    SHX16_2 = GetEntityCoords
    SHX17_2 = GetPlayerPed
    SHX18_2 = SHX5_2
    SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2 = SHX17_2(SHX18_2)
    SHX16_2 = SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    SHX17_2 = SHX15_2 - SHX16_2
    SHX17_2 = #SHX17_2
    SHX18_2 = Config
    SHX18_2 = SHX18_2.SyncDistance
    if SHX17_2 < SHX18_2 and SHX6_2 == SHX14_2 then
      SHX18_2 = TriggerClientEvent
      SHX19_2 = "pzfx:createobj2:syncC"
      SHX20_2 = SHX13_2
      SHX21_2 = SHX0_2
      SHX22_2 = SHX1_2
      SHX23_2 = SHX2_2
      SHX24_2 = SHX3_2
      SHX25_2 = SHX4_2
      SHX18_2(SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:anim:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:anim:sync"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2
  SHX9_2 = source
  SHX10_2 = GetPlayerRoutingBucket
  SHX11_2 = SHX9_2
  SHX10_2 = SHX10_2(SHX11_2)
  SHX11_2 = GetPlayers
  SHX11_2 = SHX11_2()
  SHX12_2 = pairs
  SHX13_2 = SHX11_2
  SHX12_2, SHX13_2, SHX14_2, SHX15_2 = SHX12_2(SHX13_2)
  for SHX16_2, SHX17_2 in SHX12_2, SHX13_2, SHX14_2, SHX15_2 do
    SHX18_2 = GetPlayerRoutingBucket
    SHX19_2 = SHX17_2
    SHX18_2 = SHX18_2(SHX19_2)
    SHX19_2 = GetEntityCoords
    SHX20_2 = GetPlayerPed
    SHX21_2 = SHX17_2
    SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2 = SHX20_2(SHX21_2)
    SHX19_2 = SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2)
    SHX20_2 = GetEntityCoords
    SHX21_2 = GetPlayerPed
    SHX22_2 = SHX9_2
    SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2 = SHX21_2(SHX22_2)
    SHX20_2 = SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2)
    SHX21_2 = SHX19_2 - SHX20_2
    SHX21_2 = #SHX21_2
    SHX22_2 = Config
    SHX22_2 = SHX22_2.SyncDistance
    if SHX21_2 < SHX22_2 and SHX10_2 == SHX18_2 then
      SHX22_2 = TriggerClientEvent
      SHX23_2 = "pzfx:anim:syncC"
      SHX24_2 = SHX17_2
      SHX25_2 = SHX0_2
      SHX26_2 = SHX1_2
      SHX27_2 = SHX2_2
      SHX28_2 = SHX3_2
      SHX29_2 = SHX4_2
      SHX30_2 = SHX5_2
      SHX31_2 = SHX6_2
      SHX32_2 = SHX7_2
      SHX33_2 = SHX8_2
      SHX22_2(SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:animspeed:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:animspeed:sync"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2
  SHX9_2 = source
  SHX10_2 = GetPlayerRoutingBucket
  SHX11_2 = SHX9_2
  SHX10_2 = SHX10_2(SHX11_2)
  SHX11_2 = GetPlayers
  SHX11_2 = SHX11_2()
  SHX12_2 = pairs
  SHX13_2 = SHX11_2
  SHX12_2, SHX13_2, SHX14_2, SHX15_2 = SHX12_2(SHX13_2)
  for SHX16_2, SHX17_2 in SHX12_2, SHX13_2, SHX14_2, SHX15_2 do
    SHX18_2 = GetPlayerRoutingBucket
    SHX19_2 = SHX17_2
    SHX18_2 = SHX18_2(SHX19_2)
    SHX19_2 = GetEntityCoords
    SHX20_2 = GetPlayerPed
    SHX21_2 = SHX17_2
    SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2 = SHX20_2(SHX21_2)
    SHX19_2 = SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2)
    SHX20_2 = GetEntityCoords
    SHX21_2 = GetPlayerPed
    SHX22_2 = SHX9_2
    SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2 = SHX21_2(SHX22_2)
    SHX20_2 = SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2)
    SHX21_2 = SHX19_2 - SHX20_2
    SHX21_2 = #SHX21_2
    SHX22_2 = Config
    SHX22_2 = SHX22_2.SyncDistance
    if SHX21_2 < SHX22_2 and SHX10_2 == SHX18_2 then
      SHX22_2 = TriggerClientEvent
      SHX23_2 = "pzfx:animspeed:syncC"
      SHX24_2 = SHX17_2
      SHX25_2 = SHX0_2
      SHX26_2 = SHX1_2
      SHX27_2 = SHX2_2
      SHX28_2 = SHX3_2
      SHX29_2 = SHX4_2
      SHX30_2 = SHX5_2
      SHX31_2 = SHX6_2
      SHX32_2 = SHX7_2
      SHX33_2 = SHX8_2
      SHX22_2(SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:animadv:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:animadv:sync"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:animadv:syncC"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX0_2
      SHX19_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:anim:ped:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:anim:ped:sync"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2
  SHX6_2 = source
  SHX7_2 = GetPlayerRoutingBucket
  SHX8_2 = SHX6_2
  SHX7_2 = SHX7_2(SHX8_2)
  SHX8_2 = GetPlayers
  SHX8_2 = SHX8_2()
  SHX9_2 = pairs
  SHX10_2 = SHX8_2
  SHX9_2, SHX10_2, SHX11_2, SHX12_2 = SHX9_2(SHX10_2)
  for SHX13_2, SHX14_2 in SHX9_2, SHX10_2, SHX11_2, SHX12_2 do
    SHX15_2 = GetPlayerRoutingBucket
    SHX16_2 = SHX14_2
    SHX15_2 = SHX15_2(SHX16_2)
    SHX16_2 = GetEntityCoords
    SHX17_2 = GetPlayerPed
    SHX18_2 = SHX14_2
    SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2 = SHX17_2(SHX18_2)
    SHX16_2 = SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2)
    SHX17_2 = GetEntityCoords
    SHX18_2 = GetPlayerPed
    SHX19_2 = SHX6_2
    SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2 = SHX18_2(SHX19_2)
    SHX17_2 = SHX17_2(SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2)
    SHX18_2 = SHX16_2 - SHX17_2
    SHX18_2 = #SHX18_2
    SHX19_2 = Config
    SHX19_2 = SHX19_2.SyncDistance
    if SHX18_2 < SHX19_2 and SHX7_2 == SHX15_2 then
      SHX19_2 = TriggerClientEvent
      SHX20_2 = "pzfx:anim:ped:syncC"
      SHX21_2 = SHX14_2
      SHX22_2 = SHX0_2
      SHX23_2 = SHX1_2
      SHX24_2 = SHX2_2
      SHX25_2 = SHX3_2
      SHX26_2 = SHX4_2
      SHX27_2 = SHX5_2
      SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:attachprop:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:attachprop:sync"
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2
  SHX1_2 = source
  SHX2_2 = GetPlayerRoutingBucket
  SHX3_2 = SHX1_2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = GetPlayers
  SHX3_2 = SHX3_2()
  SHX4_2 = pairs
  SHX5_2 = SHX3_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2 = SHX4_2(SHX5_2)
  for SHX8_2, SHX9_2 in SHX4_2, SHX5_2, SHX6_2, SHX7_2 do
    SHX10_2 = GetPlayerRoutingBucket
    SHX11_2 = SHX9_2
    SHX10_2 = SHX10_2(SHX11_2)
    SHX11_2 = GetEntityCoords
    SHX12_2 = GetPlayerPed
    SHX13_2 = SHX9_2
    SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2 = SHX12_2(SHX13_2)
    SHX11_2 = SHX11_2(SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX1_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    SHX13_2 = SHX11_2 - SHX12_2
    SHX13_2 = #SHX13_2
    SHX14_2 = Config
    SHX14_2 = SHX14_2.SyncDistance
    if SHX13_2 < SHX14_2 and SHX2_2 == SHX10_2 then
      SHX14_2 = TriggerClientEvent
      SHX15_2 = "pzfx:attachprop:syncC"
      SHX16_2 = SHX9_2
      SHX17_2 = SHX1_2
      SHX18_2 = SHX0_2
      SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:deleteprop:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:deleteprop:sync"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX2_2 = source
  SHX3_2 = TriggerClientEvent
  SHX4_2 = "pzfx:deleteprop:syncC"
  SHX5_2 = -1
  SHX6_2 = SHX2_2
  SHX7_2 = SHX0_2
  SHX8_2 = SHX1_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:server:invisible"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:server:invisible"
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2
  SHX1_2 = TriggerClientEvent
  SHX2_2 = "pzfx:client:invisible"
  SHX3_2 = -1
  SHX4_2 = SHX0_2
  SHX1_2(SHX2_2, SHX3_2, SHX4_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:server:force"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:server:force"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2
  SHX4_2 = source
  SHX5_2 = GetPlayerRoutingBucket
  SHX6_2 = SHX4_2
  SHX5_2 = SHX5_2(SHX6_2)
  SHX6_2 = GetPlayers
  SHX6_2 = SHX6_2()
  SHX7_2 = pairs
  SHX8_2 = SHX6_2
  SHX7_2, SHX8_2, SHX9_2, SHX10_2 = SHX7_2(SHX8_2)
  for SHX11_2, SHX12_2 in SHX7_2, SHX8_2, SHX9_2, SHX10_2 do
    SHX13_2 = GetPlayerRoutingBucket
    SHX14_2 = SHX12_2
    SHX13_2 = SHX13_2(SHX14_2)
    SHX14_2 = GetEntityCoords
    SHX15_2 = GetPlayerPed
    SHX16_2 = SHX12_2
    SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2 = SHX15_2(SHX16_2)
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2)
    SHX15_2 = GetEntityCoords
    SHX16_2 = GetPlayerPed
    SHX17_2 = SHX4_2
    SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2 = SHX16_2(SHX17_2)
    SHX15_2 = SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2)
    SHX16_2 = SHX14_2 - SHX15_2
    SHX16_2 = #SHX16_2
    SHX17_2 = Config
    SHX17_2 = SHX17_2.SyncDistance
    if SHX16_2 < SHX17_2 and SHX5_2 == SHX13_2 then
      SHX17_2 = TriggerClientEvent
      SHX18_2 = "pzfx:client:force"
      SHX19_2 = SHX12_2
      SHX20_2 = SHX0_2
      SHX21_2 = SHX15_2
      SHX22_2 = SHX2_2
      SHX23_2 = SHX3_2
      SHX17_2(SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:server:magnet"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:server:magnet"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.SyncDistance
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:client:magnet"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX0_2
      SHX19_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:sound:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:sound:sync"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX3_2 = source
  SHX4_2 = TriggerClientEvent
  SHX5_2 = "pzfx:sound:syncC"
  SHX6_2 = SHX0_2
  SHX7_2 = SHX1_2
  SHX8_2 = SHX2_2
  SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:sound:sync:all"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:sound:sync:all"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2
  SHX2_2 = source
  SHX3_2 = GetPlayerRoutingBucket
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = GetPlayers
  SHX4_2 = SHX4_2()
  SHX5_2 = pairs
  SHX6_2 = SHX4_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
  for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
    SHX11_2 = GetPlayerRoutingBucket
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX12_2 = GetEntityCoords
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX10_2
    SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2 = SHX13_2(SHX14_2)
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX2_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    SHX14_2 = SHX12_2 - SHX13_2
    SHX14_2 = #SHX14_2
    SHX15_2 = Config
    SHX15_2 = SHX15_2.AllSoundSync
    if SHX14_2 < SHX15_2 and SHX3_2 == SHX11_2 then
      SHX15_2 = TriggerClientEvent
      SHX16_2 = "pzfx:sound:syncC"
      SHX17_2 = SHX10_2
      SHX18_2 = SHX0_2
      SHX19_2 = SHX1_2
      SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:beamprop"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:beamprop"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2
  SHX3_2 = source
  SHX4_2 = GetPlayerRoutingBucket
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetPlayers
  SHX5_2 = SHX5_2()
  SHX6_2 = pairs
  SHX7_2 = SHX5_2
  SHX6_2, SHX7_2, SHX8_2, SHX9_2 = SHX6_2(SHX7_2)
  for SHX10_2, SHX11_2 in SHX6_2, SHX7_2, SHX8_2, SHX9_2 do
    SHX12_2 = GetPlayerRoutingBucket
    SHX13_2 = SHX11_2
    SHX12_2 = SHX12_2(SHX13_2)
    SHX13_2 = GetEntityCoords
    SHX14_2 = GetPlayerPed
    SHX15_2 = SHX11_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX14_2(SHX15_2)
    SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX14_2 = GetEntityCoords
    SHX15_2 = GetPlayerPed
    SHX16_2 = SHX3_2
    SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX15_2(SHX16_2)
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX15_2 = SHX13_2 - SHX14_2
    SHX15_2 = #SHX15_2
    SHX16_2 = Config
    SHX16_2 = SHX16_2.SyncDistance
    if SHX15_2 < SHX16_2 and SHX4_2 == SHX12_2 then
      SHX16_2 = TriggerClientEvent
      SHX17_2 = "pzfx:beampropc"
      SHX18_2 = SHX11_2
      SHX19_2 = SHX3_2
      SHX20_2 = SHX0_2
      SHX21_2 = SHX1_2
      SHX22_2 = SHX2_2
      SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    end
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:healtarget:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:healtarget:sync"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2
  SHX2_2 = source
  SHX3_2 = TriggerClientEvent
  SHX4_2 = "pzfx:client:heal"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:excommand:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:excommand:sync"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2
  SHX2_2 = source
  SHX3_2 = TriggerClientEvent
  SHX4_2 = "pzfx:excommand:syncC"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterServerEvent
SHX3_1 = "pzfx:pain:sync"
SHX2_1(SHX3_1)
SHX2_1 = AddEventHandler
SHX3_1 = "pzfx:pain:sync"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerClientEvent
  SHX4_2 = "pzfx:pain:syncC"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = lib
SHX2_1 = SHX2_1.callback
SHX2_1 = SHX2_1.register
SHX3_1 = "pzfx:qb:getSpells"
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX1_2 = SHX0_2
  SHX2_2 = SHX1_1.Functions
  SHX2_2 = SHX2_2.GetPlayer
  SHX3_2 = SHX1_2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = SHX2_2.PlayerData
  SHX3_2 = SHX3_2.citizenid
  SHX4_2 = Config
  SHX4_2 = SHX4_2.Debug
  if SHX4_2 then
    SHX4_2 = print
    SHX5_2 = "ID: "
    SHX6_2 = SHX3_2
    SHX4_2(SHX5_2, SHX6_2)
  end
  SHX4_2 = {}
  SHX5_2 = MySQL
  SHX5_2 = SHX5_2.query
  SHX5_2 = SHX5_2.await
  SHX6_2 = "SELECT `spells` FROM `players` WHERE `citizenid` = ?"
  SHX7_2 = {}
  SHX8_2 = SHX3_2
  SHX7_2[1] = SHX8_2
  SHX5_2 = SHX5_2(SHX6_2, SHX7_2)
  SHX6_2 = Config
  SHX6_2 = SHX6_2.Debug
  if SHX6_2 then
    SHX6_2 = json
    SHX6_2 = SHX6_2.encode
    SHX7_2 = SHX5_2
    SHX6_2(SHX7_2)
  end
  if SHX5_2 then
    SHX6_2 = SHX5_2[1]
    SHX6_2 = SHX6_2.spells
    return SHX6_2
  else
    return SHX4_2
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = lib
SHX2_1 = SHX2_1.callback
SHX2_1 = SHX2_1.register
SHX3_1 = "pzfx:player:initStatus"
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2
  SHX1_2 = SHX0_2
  SHX2_2 = Config
  SHX2_2 = SHX2_2.Debug
  if SHX2_2 then
    SHX2_2 = print
    SHX3_2 = "[PZFX] INIT STATUS PLAYER: "
    SHX4_2 = SHX1_2
    SHX2_2(SHX3_2, SHX4_2)
  end
  SHX2_2 = Core
  SHX2_2 = SHX2_2.Players
  SHX3_2 = {}
  SHX2_2[SHX1_2] = SHX3_2
  SHX2_2 = Core
  SHX2_2 = SHX2_2.Players
  SHX2_2 = SHX2_2[SHX1_2]
  return SHX2_2
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = lib
SHX2_1 = SHX2_1.callback
SHX2_1 = SHX2_1.register
SHX3_1 = "pzfx:player:addStatus"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2
  SHX2_2 = SHX0_2
  SHX3_2 = Core
  SHX3_2 = SHX3_2.Players
  SHX3_2 = SHX3_2[SHX2_2]
  SHX4_2 = table
  SHX4_2 = SHX4_2.insert
  SHX5_2 = SHX3_2
  SHX6_2 = SHX1_2
  SHX4_2(SHX5_2, SHX6_2)
  SHX4_2 = Core
  SHX4_2 = SHX4_2.Players
  SHX4_2[SHX2_2] = SHX3_2
  SHX4_2 = Config
  SHX4_2 = SHX4_2.Debug
  if SHX4_2 then
    SHX4_2 = print
    SHX5_2 = json
    SHX5_2 = SHX5_2.encode
    SHX6_2 = Core
    SHX6_2 = SHX6_2.Players
    SHX6_2 = SHX6_2[SHX2_2]
    SHX5_2, SHX6_2 = SHX5_2(SHX6_2)
    SHX4_2(SHX5_2, SHX6_2)
  end
  SHX4_2 = Core
  SHX4_2 = SHX4_2.Players
  SHX4_2 = SHX4_2[SHX2_2]
  return SHX4_2
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = lib
SHX2_1 = SHX2_1.callback
SHX2_1 = SHX2_1.register
SHX3_1 = "pzfx:player:removeStatus"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2
  SHX2_2 = SHX0_2
  SHX3_2 = Core
  SHX3_2 = SHX3_2.Players
  SHX3_2 = SHX3_2[SHX2_2]
  if SHX3_2 then
    SHX3_2 = pairs
    SHX4_2 = Core
    SHX4_2 = SHX4_2.Players
    SHX4_2 = SHX4_2[SHX2_2]
    SHX3_2, SHX4_2, SHX5_2, SHX6_2 = SHX3_2(SHX4_2)
    for SHX7_2, SHX8_2 in SHX3_2, SHX4_2, SHX5_2, SHX6_2 do
      SHX9_2 = SHX8_2.id
      if SHX9_2 == SHX1_2 then
        SHX9_2 = table
        SHX9_2 = SHX9_2.remove
        SHX10_2 = Core
        SHX10_2 = SHX10_2.Players
        SHX10_2 = SHX10_2[SHX2_2]
        SHX11_2 = SHX7_2
        SHX9_2(SHX10_2, SHX11_2)
      end
    end
  end
  SHX3_2 = Config
  SHX3_2 = SHX3_2.Debug
  if SHX3_2 then
    SHX3_2 = print
    SHX4_2 = json
    SHX4_2 = SHX4_2.encode
    SHX5_2 = Core
    SHX5_2 = SHX5_2.Players
    SHX5_2 = SHX5_2[SHX2_2]
    SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2 = SHX4_2(SHX5_2)
    SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2)
  end
  SHX3_2 = Core
  SHX3_2 = SHX3_2.Players
  SHX3_2 = SHX3_2[SHX2_2]
  return SHX3_2
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = lib
SHX2_1 = SHX2_1.callback
SHX2_1 = SHX2_1.register
SHX3_1 = "pzfx:player:getStatus"
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2
  SHX2_2 = SHX0_2
  SHX3_2 = Core
  SHX3_2 = SHX3_2.Players
  SHX3_2 = SHX3_2[SHX2_2]
  SHX4_2 = nil
  if SHX3_2 then
    SHX5_2 = pairs
    SHX6_2 = SHX3_2
    SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX5_2(SHX6_2)
    for SHX9_2, SHX10_2 in SHX5_2, SHX6_2, SHX7_2, SHX8_2 do
      if SHX9_2 == SHX1_2 then
        SHX4_2 = SHX10_2
      end
    end
  end
  return SHX4_2
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = lib
SHX2_1 = SHX2_1.callback
SHX2_1 = SHX2_1.register
SHX3_1 = "pzfx:player:getAllStatus"
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2
  SHX1_2 = SHX0_2
  SHX2_2 = Core
  SHX2_2 = SHX2_2.Players
  SHX2_2 = SHX2_2[SHX1_2]
  SHX3_2 = SHX2_2 or SHX3_2
  if not SHX2_2 then
    SHX3_2 = nil
  end
  return SHX3_2
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = Config
SHX2_1 = SHX2_1.Debug
if SHX2_1 then
  SHX2_1 = CreateThread
  function SHX3_1()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2
    while true do
      SHX0_2 = print
      SHX1_2 = "STATUS PLAYERS"
      SHX0_2(SHX1_2)
      SHX0_2 = pairs
      SHX1_2 = Core
      SHX1_2 = SHX1_2.Players
      SHX0_2, SHX1_2, SHX2_2, SHX3_2 = SHX0_2(SHX1_2)
      for SHX4_2, SHX5_2 in SHX0_2, SHX1_2, SHX2_2, SHX3_2 do
        SHX6_2 = print
        SHX7_2 = "ID:"
        SHX8_2 = SHX4_2
        SHX6_2(SHX7_2, SHX8_2)
        SHX6_2 = print
        SHX7_2 = "STATUS:"
        SHX8_2 = json
        SHX8_2 = SHX8_2.encode
        SHX9_2 = SHX5_2
        SHX8_2, SHX9_2 = SHX8_2(SHX9_2)
        SHX6_2(SHX7_2, SHX8_2, SHX9_2)
        SHX6_2 = print
        SHX7_2 = "---------------------"
        SHX6_2(SHX7_2)
      end
      SHX0_2 = Wait
      SHX1_2 = 8000
      SHX0_2(SHX1_2)
    end
  end
  SHX2_1(SHX3_1)
end
function SHX2_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2
  SHX3_2 = GetPlayerPed
  SHX4_2 = SHX0_2
  SHX3_2 = SHX3_2(SHX4_2)
  if SHX3_2 then
    SHX4_2 = DoesEntityExist
    SHX5_2 = SHX3_2
    SHX4_2 = SHX4_2(SHX5_2)
    if SHX4_2 then
      goto SHX_LABEL_12
    end
  end
  return
  -- [FIX IF ERROR] Move ::SHX_LABEL_12:: outside nested blocks until all 'goto SHX_LABEL_12' can see it
  ::SHX_LABEL_12::
  SHX4_2 = GetEntityCoords
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetPlayerRoutingBucket
  SHX6_2 = SHX0_2
  SHX5_2 = SHX5_2(SHX6_2)
  SHX6_2 = pairs
  SHX7_2 = GetPlayers
  SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2 = SHX7_2()
  SHX6_2, SHX7_2, SHX8_2, SHX9_2 = SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
  for SHX10_2, SHX11_2 in SHX6_2, SHX7_2, SHX8_2, SHX9_2 do
    SHX12_2 = tonumber
    SHX13_2 = SHX11_2
    SHX12_2 = SHX12_2(SHX13_2)
    SHX13_2 = GetPlayerPed
    SHX14_2 = SHX12_2
    SHX13_2 = SHX13_2(SHX14_2)
    if SHX13_2 then
      SHX14_2 = DoesEntityExist
      SHX15_2 = SHX13_2
      SHX14_2 = SHX14_2(SHX15_2)
      if SHX14_2 then
        SHX14_2 = GetEntityCoords
        SHX15_2 = SHX13_2
        SHX14_2 = SHX14_2(SHX15_2)
        SHX15_2 = SHX14_2 - SHX4_2
        SHX15_2 = #SHX15_2
        SHX16_2 = GetPlayerRoutingBucket
        SHX17_2 = SHX12_2
        SHX16_2 = SHX16_2(SHX17_2)
        if SHX1_2 > SHX15_2 and SHX16_2 == SHX5_2 then
          SHX17_2 = SHX2_2
          SHX18_2 = SHX12_2
          SHX17_2(SHX18_2)
        end
      end
    end
  end
end
BroadcastToNearbyPlayers = SHX2_1
