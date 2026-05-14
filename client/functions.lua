-- [AI CLEANUP] Decompiled Lua - Fix these:
-- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
-- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
-- 3. Replace goto/label with while/repeat-until where possible
-- 4. Remove decompiler comments, add meaningful ones
-- 5. Fix indentation and formatting

local SHX0_1, SHX1_1, SHX2_1, SHX3_1, SHX4_1, SHX5_1
SHX0_1 = {}
PZFX = SHX0_1
SHX0_1 = PZFX
SHX0_1.TARGET = nil
SHX0_1 = PZFX
SHX0_1.START_COORDS = nil
SHX0_1 = PZFX
SHX0_1.DONE = false
SHX0_1 = PZFX
SHX1_1 = {}
SHX0_1.Npc = SHX1_1
SHX0_1 = PZFX
SHX1_1 = {}
SHX0_1.Effects = SHX1_1
SHX0_1 = PZFX
SHX0_1 = SHX0_1.Effects
SHX1_1 = {}
SHX0_1.Utils = SHX1_1
SHX0_1 = PZFX
SHX0_1 = SHX0_1.Effects
SHX1_1 = {}
SHX0_1.List = SHX1_1
SHX0_1 = PZFX
SHX0_1.Aiming = false
SHX0_1 = AddEventHandler
SHX1_1 = "onResourceStart"
function SHX2_1(SHX0_2)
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
  SHX1_2 = print
  SHX2_2 = "[PZFX] Ready"
  SHX1_2(SHX2_2)
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:magic"
SHX0_1(SHX1_1)
SHX0_1 = AddEventHandler
SHX1_1 = "pzfx:magic"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2
  SHX10_2 = GetPlayerPed
  SHX11_2 = GetPlayerFromServerId
  SHX12_2 = SHX0_2
  SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2 = SHX11_2(SHX12_2)
  SHX10_2 = SHX10_2(SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
  SHX11_2 = SHX9_2 or SHX11_2
  if not SHX9_2 then
    SHX11_2 = {}
    SHX11_2.x = 0.0
    SHX11_2.y = 0.0
    SHX11_2.z = 0.0
  end
  SHX12_2 = GetEntityCoords
  SHX13_2 = SHX10_2
  SHX12_2 = SHX12_2(SHX13_2)
  SHX13_2 = SHX1_2 - SHX12_2
  SHX13_2 = #SHX13_2
  SHX14_2 = nil
  SHX15_2 = 0
  if not SHX6_2 then
    SHX6_2 = 500
  end
  SHX16_2 = Config
  SHX16_2 = SHX16_2.SyncDistance
  if SHX13_2 <= SHX16_2 then
    SHX16_2 = RequestNamedPtfxAsset
    SHX17_2 = SHX2_2
    SHX16_2(SHX17_2)
    while true do
      SHX16_2 = HasNamedPtfxAssetLoaded
      SHX17_2 = SHX2_2
      SHX16_2 = SHX16_2(SHX17_2)
      if SHX16_2 then
        break
      end
      SHX16_2 = 250
      if not (SHX15_2 <= SHX16_2) then
        break
      end
      SHX16_2 = Wait
      SHX17_2 = 1
      SHX16_2(SHX17_2)
      SHX15_2 = SHX15_2 + 1
    end
    SHX16_2 = SetTimeout
    SHX17_2 = SHX6_2
    function SHX18_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3
      SHX0_3 = UseParticleFxAssetNextCall
      SHX1_3 = SHX2_2
      SHX0_3(SHX1_3)
      SHX0_3 = StartParticleFxLoopedAtCoord
      SHX1_3 = SHX3_2
      SHX2_3 = SHX1_2.x
      SHX3_3 = SHX1_2.y
      SHX4_3 = SHX1_2.z
      SHX5_3 = SHX11_2.x
      SHX6_3 = SHX11_2.y
      SHX7_3 = SHX11_2.z
      SHX8_3 = SHX4_2
      SHX9_3 = false
      SHX10_3 = false
      SHX11_3 = false
      SHX0_3 = SHX0_3(SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3)
      SHX14_2 = SHX0_3
      SHX0_3 = SHX7_2
      if SHX0_3 then
        SHX0_3 = SetParticleFxLoopedColour
        SHX1_3 = SHX14_2
        SHX2_3 = SHX7_2.r
        SHX3_3 = SHX7_2.g
        SHX4_3 = SHX7_2.b
        SHX5_3 = false
        SHX0_3(SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3)
        SHX0_3 = SetParticleFxLoopedAlpha
        SHX1_3 = SHX14_2
        SHX2_3 = SHX8_2
        SHX0_3(SHX1_3, SHX2_3)
      end
    end
    SHX16_2(SHX17_2, SHX18_2)
  end
  if SHX5_2 then
    SHX16_2 = SetTimeout
    SHX17_2 = SHX5_2
    function SHX18_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3
      SHX0_3 = StopParticleFxLooped
      SHX1_3 = SHX14_2
      SHX2_3 = 0
      SHX0_3(SHX1_3, SHX2_3)
      SHX0_3 = RemoveParticleFx
      SHX1_3 = SHX14_2
      SHX2_3 = true
      SHX0_3(SHX1_3, SHX2_3)
    end
    SHX16_2(SHX17_2, SHX18_2)
  end
end
SHX0_1(SHX1_1, SHX2_1)
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2
  SHX5_2 = {}
  SHX6_2 = SHX1_2 - SHX0_2
  SHX6_2 = SHX6_2 / SHX2_2
  SHX7_2 = 0
  SHX8_2 = vector3
  SHX9_2 = SHX1_2.x
  SHX10_2 = SHX0_2.x
  SHX9_2 = SHX9_2 - SHX10_2
  SHX10_2 = SHX1_2.y
  SHX11_2 = SHX0_2.y
  SHX10_2 = SHX10_2 - SHX11_2
  SHX11_2 = SHX1_2.z
  SHX12_2 = SHX0_2.z
  SHX11_2 = SHX11_2 - SHX12_2
  SHX8_2 = SHX8_2(SHX9_2, SHX10_2, SHX11_2)
  SHX9_2 = math
  SHX9_2 = SHX9_2.sqrt
  SHX10_2 = SHX8_2.x
  SHX10_2 = SHX10_2 ^ 2
  SHX11_2 = SHX8_2.y
  SHX11_2 = SHX11_2 ^ 2
  SHX10_2 = SHX10_2 + SHX11_2
  SHX11_2 = SHX8_2.z
  SHX11_2 = SHX11_2 ^ 2
  SHX10_2 = SHX10_2 + SHX11_2
  SHX9_2 = SHX9_2(SHX10_2)
  SHX10_2 = vector3
  SHX11_2 = SHX8_2.x
  SHX11_2 = SHX11_2 / SHX9_2
  SHX12_2 = SHX8_2.y
  SHX12_2 = SHX12_2 / SHX9_2
  SHX13_2 = SHX8_2.z
  SHX13_2 = SHX13_2 / SHX9_2
  SHX10_2 = SHX10_2(SHX11_2, SHX12_2, SHX13_2)
  SHX11_2 = vector3
  SHX12_2 = SHX10_2.y
  SHX12_2 = -SHX12_2
  SHX13_2 = SHX10_2.x
  SHX14_2 = 0
  SHX11_2 = SHX11_2(SHX12_2, SHX13_2, SHX14_2)
  SHX12_2 = vector3
  SHX13_2 = SHX10_2.z
  SHX13_2 = -SHX13_2
  SHX14_2 = SHX11_2.y
  SHX13_2 = SHX13_2 * SHX14_2
  SHX14_2 = SHX10_2.z
  SHX15_2 = SHX11_2.x
  SHX14_2 = SHX14_2 * SHX15_2
  SHX15_2 = SHX10_2.x
  SHX15_2 = SHX15_2 ^ 2
  SHX16_2 = SHX10_2.y
  SHX16_2 = SHX16_2 ^ 2
  SHX15_2 = SHX15_2 + SHX16_2
  SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2)
  SHX13_2 = math
  SHX13_2 = SHX13_2.sqrt
  SHX14_2 = SHX11_2.x
  SHX14_2 = SHX14_2 ^ 2
  SHX15_2 = SHX11_2.y
  SHX15_2 = SHX15_2 ^ 2
  SHX14_2 = SHX14_2 + SHX15_2
  SHX15_2 = SHX11_2.z
  SHX15_2 = SHX15_2 ^ 2
  SHX14_2 = SHX14_2 + SHX15_2
  SHX13_2 = SHX13_2(SHX14_2)
  SHX14_2 = vector3
  SHX15_2 = SHX11_2.x
  SHX15_2 = SHX15_2 / SHX13_2
  SHX16_2 = SHX11_2.y
  SHX16_2 = SHX16_2 / SHX13_2
  SHX17_2 = SHX11_2.z
  SHX17_2 = SHX17_2 / SHX13_2
  SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2)
  SHX11_2 = SHX14_2
  SHX14_2 = math
  SHX14_2 = SHX14_2.sqrt
  SHX15_2 = SHX12_2.x
  SHX15_2 = SHX15_2 ^ 2
  SHX16_2 = SHX12_2.y
  SHX16_2 = SHX16_2 ^ 2
  SHX15_2 = SHX15_2 + SHX16_2
  SHX16_2 = SHX12_2.z
  SHX16_2 = SHX16_2 ^ 2
  SHX15_2 = SHX15_2 + SHX16_2
  SHX14_2 = SHX14_2(SHX15_2)
  SHX15_2 = vector3
  SHX16_2 = SHX12_2.x
  SHX16_2 = SHX16_2 / SHX14_2
  SHX17_2 = SHX12_2.y
  SHX17_2 = SHX17_2 / SHX14_2
  SHX18_2 = SHX12_2.z
  SHX18_2 = SHX18_2 / SHX14_2
  SHX15_2 = SHX15_2(SHX16_2, SHX17_2, SHX18_2)
  SHX12_2 = SHX15_2
  SHX15_2 = 1
  SHX16_2 = SHX2_2
  SHX17_2 = 1
  for SHX18_2 = SHX15_2, SHX16_2, SHX17_2 do
    SHX19_2 = SHX6_2 * SHX18_2
    SHX19_2 = SHX0_2 + SHX19_2
    SHX20_2 = math
    SHX20_2 = SHX20_2.cos
    SHX21_2 = SHX7_2
    SHX20_2 = SHX20_2(SHX21_2)
    SHX20_2 = SHX3_2 * SHX20_2
    SHX21_2 = math
    SHX21_2 = SHX21_2.sin
    SHX22_2 = SHX7_2
    SHX21_2 = SHX21_2(SHX22_2)
    SHX21_2 = SHX3_2 * SHX21_2
    SHX22_2 = SHX11_2 * SHX20_2
    SHX22_2 = SHX19_2 + SHX22_2
    SHX23_2 = SHX12_2 * SHX21_2
    SHX19_2 = SHX22_2 + SHX23_2
    SHX22_2 = table
    SHX22_2 = SHX22_2.insert
    SHX23_2 = SHX5_2
    SHX24_2 = SHX19_2
    SHX22_2(SHX23_2, SHX24_2)
    SHX7_2 = SHX7_2 + SHX4_2
  end
  return SHX5_2
end
generate3DSpiralPath = SHX0_1
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2
  SHX6_2 = {}
  SHX7_2 = SHX1_2 - SHX0_2
  SHX7_2 = SHX7_2 / SHX2_2
  SHX8_2 = 0
  SHX9_2 = 1
  SHX10_2 = SHX2_2
  SHX11_2 = 1
  for SHX12_2 = SHX9_2, SHX10_2, SHX11_2 do
    SHX13_2 = SHX2_2 - SHX12_2
    SHX13_2 = SHX13_2 / SHX2_2
    SHX13_2 = SHX3_2 * SHX13_2
    SHX14_2 = SHX7_2 * SHX12_2
    SHX14_2 = SHX0_2 + SHX14_2
    SHX15_2 = math
    SHX15_2 = SHX15_2.cos
    SHX16_2 = SHX8_2
    SHX15_2 = SHX15_2(SHX16_2)
    SHX15_2 = SHX13_2 * SHX15_2
    SHX16_2 = math
    SHX16_2 = SHX16_2.sin
    SHX17_2 = SHX8_2
    SHX16_2 = SHX16_2(SHX17_2)
    SHX16_2 = SHX13_2 * SHX16_2
    SHX17_2 = vector3
    SHX18_2 = SHX14_2.x
    SHX18_2 = SHX18_2 + SHX15_2
    SHX19_2 = SHX14_2.y
    SHX19_2 = SHX19_2 + SHX16_2
    SHX20_2 = SHX14_2.z
    SHX17_2 = SHX17_2(SHX18_2, SHX19_2, SHX20_2)
    SHX14_2 = SHX17_2
    SHX17_2 = table
    SHX17_2 = SHX17_2.insert
    SHX18_2 = SHX6_2
    SHX19_2 = SHX14_2
    SHX17_2(SHX18_2, SHX19_2)
    SHX8_2 = SHX8_2 + SHX4_2
  end
  return SHX6_2
end
generateInverseSpiralPath = SHX0_1
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2
  SHX5_2 = {}
  SHX6_2 = SHX1_2 - SHX0_2
  SHX6_2 = SHX6_2 / SHX2_2
  SHX7_2 = 1
  SHX8_2 = 1
  SHX9_2 = SHX2_2
  SHX10_2 = 1
  for SHX11_2 = SHX8_2, SHX9_2, SHX10_2 do
    SHX12_2 = SHX6_2 * SHX11_2
    SHX12_2 = SHX0_2 + SHX12_2
    SHX13_2 = math
    SHX13_2 = SHX13_2.sin
    SHX14_2 = SHX4_2 * SHX11_2
    SHX13_2 = SHX13_2(SHX14_2)
    SHX13_2 = SHX3_2 * SHX13_2
    SHX13_2 = SHX13_2 * SHX7_2
    SHX14_2 = math
    SHX14_2 = SHX14_2.cos
    SHX15_2 = SHX4_2 * SHX11_2
    SHX14_2 = SHX14_2(SHX15_2)
    SHX14_2 = SHX3_2 * SHX14_2
    SHX14_2 = SHX14_2 * SHX7_2
    SHX15_2 = vector3
    SHX16_2 = SHX12_2.x
    SHX16_2 = SHX16_2 + SHX13_2
    SHX17_2 = SHX12_2.y
    SHX17_2 = SHX17_2 + SHX14_2
    SHX18_2 = SHX12_2.z
    SHX15_2 = SHX15_2(SHX16_2, SHX17_2, SHX18_2)
    SHX12_2 = SHX15_2
    SHX7_2 = SHX7_2 * -1
    SHX15_2 = table
    SHX15_2 = SHX15_2.insert
    SHX16_2 = SHX5_2
    SHX17_2 = SHX12_2
    SHX15_2(SHX16_2, SHX17_2)
  end
  return SHX5_2
end
generateZigzagPath = SHX0_1
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2
  SHX5_2 = {}
  SHX6_2 = SHX1_2 - SHX0_2
  SHX6_2 = SHX6_2 / SHX2_2
  SHX7_2 = 0
  SHX8_2 = 1
  SHX9_2 = SHX2_2
  SHX10_2 = 1
  for SHX11_2 = SHX8_2, SHX9_2, SHX10_2 do
    SHX12_2 = SHX6_2 * SHX11_2
    SHX12_2 = SHX0_2 + SHX12_2
    SHX13_2 = math
    SHX13_2 = SHX13_2.sin
    SHX14_2 = SHX7_2 * SHX4_2
    SHX13_2 = SHX13_2(SHX14_2)
    SHX13_2 = SHX3_2 * SHX13_2
    SHX14_2 = math
    SHX14_2 = SHX14_2.cos
    SHX15_2 = SHX7_2 * SHX4_2
    SHX14_2 = SHX14_2(SHX15_2)
    SHX14_2 = SHX3_2 * SHX14_2
    SHX15_2 = math
    SHX15_2 = SHX15_2.sin
    SHX16_2 = SHX7_2 * SHX4_2
    SHX15_2 = SHX15_2(SHX16_2)
    SHX15_2 = SHX3_2 * SHX15_2
    SHX16_2 = vector3
    SHX17_2 = SHX12_2.x
    SHX17_2 = SHX17_2 + SHX13_2
    SHX18_2 = SHX12_2.y
    SHX18_2 = SHX18_2 + SHX14_2
    SHX19_2 = SHX12_2.z
    SHX19_2 = SHX19_2 + SHX15_2
    SHX16_2 = SHX16_2(SHX17_2, SHX18_2, SHX19_2)
    SHX12_2 = SHX16_2
    SHX16_2 = table
    SHX16_2 = SHX16_2.insert
    SHX17_2 = SHX5_2
    SHX18_2 = SHX12_2
    SHX16_2(SHX17_2, SHX18_2)
    SHX7_2 = SHX7_2 + 1
  end
  return SHX5_2
end
generateSphericalWavePath = SHX0_1
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2
  SHX6_2 = {}
  SHX7_2 = SHX1_2 - SHX0_2
  SHX7_2 = SHX7_2 / SHX2_2
  SHX8_2 = 0
  SHX9_2 = 0
  SHX10_2 = 1
  SHX11_2 = SHX2_2
  SHX12_2 = 1
  for SHX13_2 = SHX10_2, SHX11_2, SHX12_2 do
    SHX14_2 = SHX7_2 * SHX13_2
    SHX14_2 = SHX0_2 + SHX14_2
    SHX15_2 = math
    SHX15_2 = SHX15_2.cos
    SHX16_2 = SHX8_2
    SHX15_2 = SHX15_2(SHX16_2)
    SHX15_2 = SHX3_2 * SHX15_2
    SHX16_2 = math
    SHX16_2 = SHX16_2.sin
    SHX17_2 = SHX8_2
    SHX16_2 = SHX16_2(SHX17_2)
    SHX16_2 = SHX3_2 * SHX16_2
    SHX17_2 = SHX9_2
    SHX18_2 = vector3
    SHX19_2 = SHX14_2.x
    SHX19_2 = SHX19_2 + SHX15_2
    SHX20_2 = SHX14_2.y
    SHX20_2 = SHX20_2 + SHX16_2
    SHX21_2 = SHX14_2.z
    SHX21_2 = SHX21_2 + SHX17_2
    SHX18_2 = SHX18_2(SHX19_2, SHX20_2, SHX21_2)
    SHX14_2 = SHX18_2
    SHX18_2 = table
    SHX18_2 = SHX18_2.insert
    SHX19_2 = SHX6_2
    SHX20_2 = SHX14_2
    SHX18_2(SHX19_2, SHX20_2)
    SHX8_2 = SHX8_2 + SHX4_2
    SHX9_2 = SHX9_2 + SHX5_2
  end
  return SHX6_2
end
generateHelixPath = SHX0_1
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:path"
SHX0_1(SHX1_1)
SHX0_1 = AddEventHandler
SHX1_1 = "pzfx:path"
function SHX2_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2
  SHX2_2 = SHX0_2
  SHX3_2 = SHX1_2.coords
  SHX4_2 = SHX1_2.partDict
  SHX5_2 = SHX1_2.particles
  SHX6_2 = SHX1_2.size
  SHX7_2 = SHX1_2.duration
  if not SHX7_2 then
    SHX7_2 = 200
  end
  SHX8_2 = SHX1_2.timeout
  if not SHX8_2 then
    SHX8_2 = 500
  end
  SHX9_2 = SHX1_2.rgb
  SHX10_2 = SHX1_2.alpha
  SHX11_2 = SHX1_2.precision
  if not SHX11_2 then
    SHX11_2 = 0.5
  end
  SHX12_2 = SHX1_2.partDictEnd
  if not SHX12_2 then
    SHX12_2 = nil
  end
  SHX13_2 = SHX1_2.particlesEnd
  SHX14_2 = SHX1_2.sizeEnd
  SHX15_2 = SHX1_2.rgbEnd
  SHX16_2 = SHX1_2.alphaEnd
  if not SHX16_2 then
    SHX16_2 = 1.0
  end
  SHX17_2 = SHX1_2.progressive
  if not SHX17_2 then
    SHX17_2 = false
  end
  SHX18_2 = SHX1_2.sizeStep
  if not SHX18_2 then
    SHX18_2 = 0.1
  end
  SHX19_2 = SHX1_2.sizeStart
  if not SHX19_2 then
    SHX19_2 = 0.0
  end
  SHX20_2 = SHX1_2.hightStep
  if not SHX20_2 then
    SHX20_2 = 0.1
  end
  SHX21_2 = SHX1_2.path
  if not SHX21_2 then
    SHX21_2 = "spiral"
  end
  SHX22_2 = SHX1_2.aura
  if not SHX22_2 then
    SHX22_2 = nil
  end
  SHX23_2 = SHX1_2.rot
  if not SHX23_2 then
    SHX23_2 = {}
    SHX23_2.x = 0.0
    SHX23_2.y = 0.0
    SHX23_2.z = 0.0
  end
  SHX24_2 = nil
  SHX25_2 = nil
  SHX26_2 = GetPlayerPed
  SHX27_2 = GetPlayerFromServerId
  SHX28_2 = SHX2_2
  SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2 = SHX27_2(SHX28_2)
  SHX26_2 = SHX26_2(SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2)
  SHX27_2 = GetEntityCoords
  SHX28_2 = SHX26_2
  SHX27_2 = SHX27_2(SHX28_2)
  SHX28_2 = SHX3_2 - SHX27_2
  SHX28_2 = #SHX28_2
  SHX29_2 = SHX1_2.steps
  if not SHX29_2 then
    SHX29_2 = 10
  end
  SHX30_2 = SHX1_2.radius
  if not SHX30_2 then
    SHX30_2 = 0.5
  end
  SHX31_2 = SHX1_2.angle
  if not SHX31_2 then
    SHX31_2 = 10
  end
  SHX32_2 = math
  SHX32_2 = SHX32_2.pi
  SHX32_2 = SHX32_2 / SHX31_2
  SHX33_2 = nil
  SHX34_2 = {}
  SHX35_2 = nil
  if "spiral" == SHX21_2 then
    SHX36_2 = generate3DSpiralPath
    SHX37_2 = SHX27_2
    SHX38_2 = SHX3_2
    SHX39_2 = math
    SHX39_2 = SHX39_2.ceil
    SHX40_2 = SHX28_2
    SHX39_2 = SHX39_2(SHX40_2)
    SHX40_2 = SHX30_2
    SHX41_2 = SHX32_2
    SHX36_2 = SHX36_2(SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2)
    SHX35_2 = SHX36_2
  elseif "inverse" == SHX21_2 then
    SHX36_2 = generateInverseSpiralPath
    SHX37_2 = SHX27_2
    SHX38_2 = SHX3_2
    SHX39_2 = SHX29_2
    SHX40_2 = SHX30_2
    SHX41_2 = SHX32_2
    SHX42_2 = SHX20_2
    SHX36_2 = SHX36_2(SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2)
    SHX35_2 = SHX36_2
  elseif "zigzag" == SHX21_2 then
    SHX36_2 = SHX1_2.amplitude
    if not SHX36_2 then
      SHX36_2 = 3
    end
    SHX37_2 = SHX1_2.frequency
    if not SHX37_2 then
      SHX37_2 = 2
    end
    SHX38_2 = generateZigzagPath
    SHX39_2 = SHX27_2
    SHX40_2 = SHX3_2
    SHX41_2 = math
    SHX41_2 = SHX41_2.ceil
    SHX42_2 = SHX28_2
    SHX41_2 = SHX41_2(SHX42_2)
    SHX42_2 = SHX36_2
    SHX43_2 = SHX37_2
    SHX38_2 = SHX38_2(SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2)
    SHX35_2 = SHX38_2
  elseif "sphere" == SHX21_2 then
    SHX36_2 = SHX1_2.amplitude
    if not SHX36_2 then
      SHX36_2 = 3
    end
    SHX37_2 = SHX1_2.frequency
    if not SHX37_2 then
      SHX37_2 = 2
    end
    SHX38_2 = generateSphericalWavePath
    SHX39_2 = SHX27_2
    SHX40_2 = SHX3_2
    SHX41_2 = SHX29_2
    SHX42_2 = SHX36_2
    SHX43_2 = SHX37_2
    SHX38_2 = SHX38_2(SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2)
    SHX35_2 = SHX38_2
  elseif "helix" == SHX21_2 then
    SHX36_2 = SHX1_2.verticalStep
    if not SHX36_2 then
      SHX36_2 = 3
    end
    SHX37_2 = generateHelixPath
    SHX38_2 = SHX27_2
    SHX39_2 = SHX3_2
    SHX40_2 = SHX29_2
    SHX41_2 = SHX30_2
    SHX42_2 = SHX32_2
    SHX43_2 = SHX36_2
    SHX37_2 = SHX37_2(SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2)
    SHX35_2 = SHX37_2
  end
  SHX36_2 = true
  SHX37_2 = Config
  SHX37_2 = SHX37_2.SyncDistance
  if SHX28_2 <= SHX37_2 then
    if SHX22_2 then
      SHX37_2 = CreateThread
      function SHX38_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3
        SHX0_3 = false
        SHX36_2 = SHX0_3
        while true do
          SHX0_3 = SHX36_2
          if SHX0_3 then
            break
          end
          SHX0_3 = Wait
          SHX1_3 = 100
          SHX0_3(SHX1_3)
        end
        SHX0_3 = SHX22_2
        if SHX0_3 then
          SHX0_3 = SHX25_2
          if SHX0_3 then
            SHX0_3 = RemoveParticleFxFromEntity
            SHX1_3 = SHX25_2
            SHX0_3(SHX1_3)
            SHX0_3 = RemoveNamedPtfxAsset
            SHX1_3 = SHX22_2.dict
            SHX0_3(SHX1_3)
            SHX0_3 = PZFX
            SHX0_3 = SHX0_3.Effects
            SHX0_3 = SHX0_3.Utils
            SHX0_3 = SHX0_3.RemoveP
            SHX1_3 = SHX24_2
            SHX0_3(SHX1_3)
            SHX0_3 = DeleteEntity
            SHX1_3 = SHX25_2
            SHX0_3(SHX1_3)
          end
        end
      end
      SHX37_2(SHX38_2)
    end
    SHX37_2 = CreateThread
    function SHX38_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3
      SHX0_3 = SHX22_2
      if SHX0_3 then
        SHX0_3 = GetGroundZFor_3dCoord
        SHX1_3 = SHX27_2.x
        SHX2_3 = SHX27_2.y
        SHX3_3 = SHX27_2.z
        SHX3_3 = SHX3_3 + 1.0
        SHX0_3, SHX1_3 = SHX0_3(SHX1_3, SHX2_3, SHX3_3)
        SHX2_3 = CreateObject
        SHX3_3 = GetHashKey
        SHX4_3 = "prop_beachball_02"
        SHX3_3 = SHX3_3(SHX4_3)
        SHX4_3 = SHX27_2.x
        SHX5_3 = SHX27_2.y
        SHX6_3 = SHX1_3 + 1.0
        SHX7_3 = 0
        SHX8_3 = 0
        SHX9_3 = true
        SHX2_3 = SHX2_3(SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3)
        SHX25_2 = SHX2_3
        while true do
          SHX2_3 = DoesEntityExist
          SHX3_3 = SHX25_2
          SHX2_3 = SHX2_3(SHX3_3)
          if SHX2_3 then
            break
          end
          SHX2_3 = Config
          SHX2_3 = SHX2_3.Debug
          if SHX2_3 then
            SHX2_3 = print
            SHX3_3 = ".."
            SHX2_3(SHX3_3)
          end
          SHX2_3 = Wait
          SHX3_3 = 0
          SHX2_3(SHX3_3)
        end
        SHX2_3 = SetEntityNoCollisionEntity
        SHX3_3 = cache
        SHX3_3 = SHX3_3.ped
        SHX4_3 = SHX25_2
        SHX5_3 = true
        SHX2_3(SHX3_3, SHX4_3, SHX5_3)
        SHX2_3 = SetEntityNoCollisionEntity
        SHX3_3 = SHX25_2
        SHX4_3 = cache
        SHX4_3 = SHX4_3.ped
        SHX5_3 = true
        SHX2_3(SHX3_3, SHX4_3, SHX5_3)
        SHX2_3 = FreezeEntityPosition
        SHX3_3 = SHX25_2
        SHX4_3 = true
        SHX2_3(SHX3_3, SHX4_3)
        SHX2_3 = SetEntityVisible
        SHX3_3 = SHX25_2
        SHX4_3 = false
        SHX5_3 = 0
        SHX2_3(SHX3_3, SHX4_3, SHX5_3)
        SHX2_3 = 0
        SHX3_3 = RequestNamedPtfxAsset
        SHX4_3 = SHX22_2.dict
        SHX3_3(SHX4_3)
        while true do
          SHX3_3 = HasNamedPtfxAssetLoaded
          SHX4_3 = SHX22_2.dict
          SHX3_3 = SHX3_3(SHX4_3)
          if SHX3_3 then
            break
          end
          SHX3_3 = 250
          if not (SHX2_3 <= SHX3_3) then
            break
          end
          SHX3_3 = Wait
          SHX4_3 = 1
          SHX3_3(SHX4_3)
          SHX2_3 = SHX2_3 + 1
        end
        SHX3_3 = HasNamedPtfxAssetLoaded
        SHX4_3 = SHX22_2.dict
        SHX3_3 = SHX3_3(SHX4_3)
        if not SHX3_3 then
          SHX3_3 = print
          SHX4_3 = "Errore: Asset particellare non caricato:"
          SHX5_3 = SHX22_2.dict
          SHX3_3(SHX4_3, SHX5_3)
          return
        end
        SHX3_3 = SHX24_2
        if not SHX3_3 then
          SHX3_3 = UseParticleFxAssetNextCall
          SHX4_3 = SHX22_2.dict
          SHX3_3(SHX4_3)
          SHX3_3 = Config
          SHX3_3 = SHX3_3.Debug
          if SHX3_3 then
            SHX3_3 = print
            SHX4_3 = "aura"
            SHX5_3 = json
            SHX5_3 = SHX5_3.encode
            SHX6_3 = SHX22_2
            SHX7_3 = {}
            SHX7_3.indent = "true"
            SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3 = SHX5_3(SHX6_3, SHX7_3)
            SHX3_3(SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3)
          end
          SHX3_3 = StartParticleFxLoopedOnEntity
          SHX4_3 = SHX22_2.name
          SHX5_3 = SHX25_2
          SHX6_3 = 0.0
          SHX7_3 = 0.0
          SHX8_3 = 0.0
          SHX9_3 = SHX23_2.x
          SHX10_3 = SHX23_2.y
          SHX11_3 = SHX23_2.z
          SHX12_3 = SHX22_2.size
          SHX13_3 = false
          SHX14_3 = false
          SHX15_3 = false
          SHX3_3 = SHX3_3(SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3)
          SHX24_2 = SHX3_3
          SHX3_3 = SHX22_2.rgb
          if SHX3_3 then
            SHX3_3 = SHX22_2.rgb
            SHX4_3 = SetParticleFxLoopedColour
            SHX5_3 = SHX24_2
            SHX6_3 = SHX3_3.r
            SHX7_3 = SHX3_3.g
            SHX8_3 = SHX3_3.b
            SHX9_3 = false
            SHX4_3(SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3)
            SHX4_3 = SetParticleFxLoopedAlpha
            SHX5_3 = SHX24_2
            SHX6_3 = SHX22_2.alpha
            SHX4_3(SHX5_3, SHX6_3)
          end
        end
        SHX3_3 = ipairs
        SHX4_3 = SHX35_2
        SHX3_3, SHX4_3, SHX5_3, SHX6_3 = SHX3_3(SHX4_3)
        for SHX7_3, SHX8_3 in SHX3_3, SHX4_3, SHX5_3, SHX6_3 do
          SHX9_3 = SHX17_2
          if SHX9_3 then
            SHX9_3 = tonumber
            SHX10_3 = SHX6_2
            SHX9_3 = SHX9_3(SHX10_3)
            SHX10_3 = tonumber
            SHX11_3 = SHX18_2
            SHX10_3 = SHX10_3(SHX11_3)
            SHX9_3 = SHX9_3 + SHX10_3
            SHX6_2 = SHX9_3
          end
          SHX9_3 = SHX22_2
          if SHX9_3 then
            SHX9_3 = SHX25_2
            if SHX9_3 then
              SHX9_3 = SetEntityCoordsNoOffset
              SHX10_3 = SHX25_2
              SHX11_3 = SHX8_3.x
              SHX12_3 = SHX8_3.y
              SHX13_3 = SHX8_3.z
              SHX14_3 = true
              SHX15_3 = true
              SHX16_3 = true
              SHX9_3(SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3)
              SHX9_3 = Wait
              SHX10_3 = 0
              SHX9_3(SHX10_3)
            end
          end
        end
        SHX3_3 = true
        SHX36_2 = SHX3_3
      end
    end
    SHX37_2(SHX38_2)
    SHX37_2 = CreateThread
    function SHX38_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3
      SHX0_3 = RequestNamedPtfxAsset
      SHX1_3 = SHX4_2
      SHX0_3(SHX1_3)
      SHX0_3 = 0
      while true do
        SHX1_3 = HasNamedPtfxAssetLoaded
        SHX2_3 = SHX4_2
        SHX1_3 = SHX1_3(SHX2_3)
        if SHX1_3 then
          break
        end
        SHX1_3 = 250
        if not (SHX0_3 <= SHX1_3) then
          break
        end
        SHX1_3 = Wait
        SHX2_3 = 1
        SHX1_3(SHX2_3)
        SHX0_3 = SHX0_3 + 1
      end
      SHX1_3 = HasNamedPtfxAssetLoaded
      SHX2_3 = SHX4_2
      SHX1_3 = SHX1_3(SHX2_3)
      if not SHX1_3 then
        SHX1_3 = print
        SHX2_3 = "Errore: Asset particellare non caricato:"
        SHX3_3 = SHX4_2
        SHX1_3(SHX2_3, SHX3_3)
        return
      end
      SHX1_3 = SHX17_2
      if SHX1_3 then
        SHX1_3 = tonumber
        SHX2_3 = SHX19_2
        SHX1_3 = SHX1_3(SHX2_3)
        SHX6_2 = SHX1_3
      end
      SHX1_3 = ipairs
      SHX2_3 = SHX35_2
      SHX1_3, SHX2_3, SHX3_3, SHX4_3 = SHX1_3(SHX2_3)
      for SHX5_3, SHX6_3 in SHX1_3, SHX2_3, SHX3_3, SHX4_3 do
        SHX7_3 = SHX17_2
        if SHX7_3 then
          SHX7_3 = tonumber
          SHX8_3 = SHX6_2
          SHX7_3 = SHX7_3(SHX8_3)
          SHX8_3 = tonumber
          SHX9_3 = SHX18_2
          SHX8_3 = SHX8_3(SHX9_3)
          SHX7_3 = SHX7_3 + SHX8_3
          SHX6_2 = SHX7_3
        end
        SHX7_3 = UseParticleFxAssetNextCall
        SHX8_3 = SHX4_2
        SHX7_3(SHX8_3)
        SHX7_3 = StartParticleFxLoopedAtCoord
        SHX8_3 = SHX5_2
        SHX9_3 = SHX6_3.x
        SHX10_3 = SHX6_3.y
        SHX11_3 = SHX6_3.z
        SHX12_3 = SHX23_2.x
        SHX13_3 = SHX23_2.y
        SHX14_3 = SHX23_2.z
        SHX15_3 = SHX6_2
        SHX16_3 = false
        SHX17_3 = false
        SHX18_3 = false
        SHX7_3 = SHX7_3(SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3)
        SHX8_3 = table
        SHX8_3 = SHX8_3.insert
        SHX9_3 = SHX34_2
        SHX10_3 = SHX7_3
        SHX8_3(SHX9_3, SHX10_3)
        SHX8_3 = SHX9_2
        if SHX8_3 then
          SHX8_3 = SetParticleFxLoopedColour
          SHX9_3 = SHX7_3
          SHX10_3 = SHX9_2.r
          SHX11_3 = SHX9_2.g
          SHX12_3 = SHX9_2.b
          SHX13_3 = false
          SHX8_3(SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3)
        end
        SHX8_3 = SHX10_2
        if SHX8_3 then
          SHX8_3 = SetParticleFxLoopedAlpha
          SHX9_3 = SHX7_3
          SHX10_3 = SHX10_2
          SHX8_3(SHX9_3, SHX10_3)
        end
        SHX8_3 = SetTimeout
        SHX9_3 = SHX7_2
        function SHX10_3()
          -- [AI CLEANUP] Decompiled Lua - Fix these:
          -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
          -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
          -- 3. Replace goto/label with while/repeat-until where possible
          -- 4. Remove decompiler comments, add meaningful ones
          -- 5. Fix indentation and formatting
          
          local SHX0_4, SHX1_4
          SHX0_4 = PZFX
          SHX0_4 = SHX0_4.Effects
          SHX0_4 = SHX0_4.Utils
          SHX0_4 = SHX0_4.RemoveP
          SHX1_4 = SHX7_3
          SHX0_4(SHX1_4)
        end
        SHX8_3(SHX9_3, SHX10_3)
        SHX33_2 = SHX6_3
        SHX8_3 = SHX1_2.fixExp
        if SHX8_3 then
          SHX8_3 = Wait
          SHX9_3 = 0
          SHX8_3(SHX9_3)
        end
      end
      SHX1_3 = SHX33_2
      if SHX1_3 then
        SHX1_3 = SHX12_2
        if SHX1_3 then
          SHX1_3 = RequestNamedPtfxAsset
          SHX2_3 = SHX12_2
          SHX1_3(SHX2_3)
          SHX0_3 = 0
          while true do
            SHX1_3 = HasNamedPtfxAssetLoaded
            SHX2_3 = SHX12_2
            SHX1_3 = SHX1_3(SHX2_3)
            if SHX1_3 then
              break
            end
            SHX1_3 = 250
            if not (SHX0_3 <= SHX1_3) then
              break
            end
            SHX1_3 = Wait
            SHX2_3 = 1
            SHX1_3(SHX2_3)
            SHX0_3 = SHX0_3 + 1
          end
          SHX1_3 = HasNamedPtfxAssetLoaded
          SHX2_3 = SHX12_2
          SHX1_3 = SHX1_3(SHX2_3)
          if SHX1_3 then
            SHX1_3 = UseParticleFxAssetNextCall
            SHX2_3 = SHX12_2
            SHX1_3(SHX2_3)
            SHX1_3 = StartParticleFxLoopedAtCoord
            SHX2_3 = SHX13_2
            SHX3_3 = SHX33_2.x
            SHX4_3 = SHX33_2.y
            SHX5_3 = SHX33_2.z
            SHX5_3 = SHX5_3 + 0.5
            SHX6_3 = SHX23_2.x
            SHX7_3 = SHX23_2.y
            SHX8_3 = SHX23_2.z
            SHX9_3 = SHX14_2
            SHX10_3 = false
            SHX11_3 = false
            SHX12_3 = false
            SHX1_3 = SHX1_3(SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3)
            SHX2_3 = table
            SHX2_3 = SHX2_3.insert
            SHX3_3 = SHX34_2
            SHX4_3 = SHX1_3
            SHX2_3(SHX3_3, SHX4_3)
            SHX2_3 = SHX15_2
            if SHX2_3 then
              SHX2_3 = SetParticleFxLoopedColour
              SHX3_3 = SHX1_3
              SHX4_3 = SHX15_2.r
              SHX5_3 = SHX15_2.g
              SHX6_3 = SHX15_2.b
              SHX7_3 = false
              SHX2_3(SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3)
            end
            SHX2_3 = SHX16_2
            if SHX2_3 then
              SHX2_3 = SetParticleFxLoopedAlpha
              SHX3_3 = SHX1_3
              SHX4_3 = SHX16_2
              SHX2_3(SHX3_3, SHX4_3)
            end
            SHX2_3 = SetTimeout
            SHX3_3 = SHX1_2.durationEnd
            if not SHX3_3 then
              SHX3_3 = SHX7_2
            end
            function SHX4_3()
              -- [AI CLEANUP] Decompiled Lua - Fix these:
              -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
              -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
              -- 3. Replace goto/label with while/repeat-until where possible
              -- 4. Remove decompiler comments, add meaningful ones
              -- 5. Fix indentation and formatting
              
              local SHX0_4, SHX1_4
              SHX0_4 = PZFX
              SHX0_4 = SHX0_4.Effects
              SHX0_4 = SHX0_4.Utils
              SHX0_4 = SHX0_4.RemoveP
              SHX1_4 = SHX1_3
              SHX0_4(SHX1_4)
              SHX0_4 = RemoveNamedPtfxAsset
              SHX1_4 = SHX12_2
              SHX0_4(SHX1_4)
            end
            SHX2_3(SHX3_3, SHX4_3)
          end
        end
      end
      SHX1_3 = SetTimeout
      SHX2_3 = 200
      function SHX3_3()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_4, SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4
        SHX0_4 = ipairs
        SHX1_4 = SHX34_2
        SHX0_4, SHX1_4, SHX2_4, SHX3_4 = SHX0_4(SHX1_4)
        for SHX4_4, SHX5_4 in SHX0_4, SHX1_4, SHX2_4, SHX3_4 do
          SHX6_4 = PZFX
          SHX6_4 = SHX6_4.Effects
          SHX6_4 = SHX6_4.Utils
          SHX6_4 = SHX6_4.RemoveP
          SHX7_4 = SHX5_4
          SHX6_4(SHX7_4)
        end
        SHX0_4 = RemoveNamedPtfxAsset
        SHX1_4 = SHX4_2
        SHX0_4(SHX1_4)
        SHX0_4 = PZFX
        SHX0_4.DONE = true
      end
      SHX1_3(SHX2_3, SHX3_3)
    end
    SHX37_2(SHX38_2)
  end
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = PZFX
SHX0_1 = SHX0_1.Effects
function SHX1_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2
  SHX1_2 = TriggerServerEvent
  SHX2_2 = "pzfx:triangle"
  SHX3_2 = SHX0_2
  SHX1_2(SHX2_2, SHX3_2)
end
SHX0_1.Triangle = SHX1_1
SHX0_1 = {}
TRIANGLE = SHX0_1
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:trianglec"
SHX0_1(SHX1_1)
SHX0_1 = AddEventHandler
SHX1_1 = "pzfx:trianglec"
function SHX2_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2
  SHX2_2 = HasNamedPtfxAssetLoaded
  SHX3_2 = SHX1_2.dict
  SHX2_2 = SHX2_2(SHX3_2)
  if not SHX2_2 then
    SHX2_2 = RequestNamedPtfxAsset
    SHX3_2 = SHX1_2.dict
    SHX2_2(SHX3_2)
    while true do
      SHX2_2 = HasNamedPtfxAssetLoaded
      SHX3_2 = SHX1_2.dict
      SHX2_2 = SHX2_2(SHX3_2)
      if SHX2_2 then
        break
      end
      SHX2_2 = Wait
      SHX3_2 = 10
      SHX2_2(SHX3_2)
    end
  end
  SHX2_2 = GetPlayerPed
  SHX3_2 = GetPlayerFromServerId
  SHX4_2 = SHX0_2
  SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2 = SHX3_2(SHX4_2)
  SHX2_2 = SHX2_2(SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2)
  SHX3_2 = DoesEntityExist
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    return
  end
  SHX3_2 = SHX1_2.radius
  if not SHX3_2 then
    SHX3_2 = 1.0
  end
  SHX4_2 = SHX1_2.height
  if not SHX4_2 then
    SHX4_2 = 0.9
  end
  SHX5_2 = SHX1_2.size
  if not SHX5_2 then
    SHX5_2 = 0.5
  end
  SHX6_2 = SHX1_2.duration
  if not SHX6_2 then
    SHX6_2 = 10.0
  end
  SHX7_2 = SHX1_2.speed
  if not SHX7_2 then
    SHX7_2 = 2.0
  end
  SHX8_2 = SHX1_2.alpha
  if not SHX8_2 then
    SHX8_2 = 1.0
  end
  SHX9_2 = SHX1_2.rgb
  SHX10_2 = SHX1_2.fireFx
  SHX11_2 = TRIANGLE
  SHX12_2 = {}
  SHX11_2[SHX0_2] = SHX12_2
  SHX11_2 = 1
  SHX12_2 = 3
  SHX13_2 = 1
  for SHX14_2 = SHX11_2, SHX12_2, SHX13_2 do
    SHX15_2 = SHX14_2 - 1
    SHX15_2 = SHX15_2 * 2
    SHX16_2 = math
    SHX16_2 = SHX16_2.pi
    SHX15_2 = SHX15_2 * SHX16_2
    SHX15_2 = SHX15_2 / 3
    SHX16_2 = math
    SHX16_2 = SHX16_2.cos
    SHX17_2 = SHX15_2
    SHX16_2 = SHX16_2(SHX17_2)
    SHX16_2 = SHX3_2 * SHX16_2
    SHX17_2 = math
    SHX17_2 = SHX17_2.sin
    SHX18_2 = SHX15_2
    SHX17_2 = SHX17_2(SHX18_2)
    SHX17_2 = SHX3_2 * SHX17_2
    SHX18_2 = SHX4_2
    SHX19_2 = UseParticleFxAsset
    SHX20_2 = SHX1_2.dict
    SHX19_2(SHX20_2)
    SHX19_2 = StartParticleFxLoopedOnEntity
    SHX20_2 = SHX1_2.particle
    SHX21_2 = SHX2_2
    SHX22_2 = SHX16_2
    SHX23_2 = SHX17_2
    SHX24_2 = SHX18_2
    SHX25_2 = 0.0
    SHX26_2 = 0.0
    SHX27_2 = 0.0
    SHX28_2 = SHX5_2
    SHX29_2 = false
    SHX30_2 = false
    SHX31_2 = false
    SHX19_2 = SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2)
    if SHX9_2 then
      SHX20_2 = SetParticleFxLoopedColour
      SHX21_2 = SHX19_2
      SHX22_2 = SHX9_2.r
      SHX23_2 = SHX9_2.g
      SHX24_2 = SHX9_2.b
      SHX25_2 = 0
      SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    end
    SHX20_2 = SetParticleFxLoopedAlpha
    SHX21_2 = SHX19_2
    SHX22_2 = SHX8_2
    SHX20_2(SHX21_2, SHX22_2)
    SHX20_2 = table
    SHX20_2 = SHX20_2.insert
    SHX21_2 = TRIANGLE
    SHX21_2 = SHX21_2[SHX0_2]
    SHX22_2 = {}
    SHX22_2.fx = SHX19_2
    SHX22_2.angle = SHX15_2
    SHX20_2(SHX21_2, SHX22_2)
    SHX20_2 = Wait
    SHX21_2 = 1
    SHX20_2(SHX21_2)
  end
  SHX11_2 = 0.0
  SHX12_2 = 0.033
  SHX13_2 = false
  SHX14_2 = Citizen
  SHX14_2 = SHX14_2.CreateThread
  function SHX15_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3
    while true do
      SHX0_3 = SHX11_2
      SHX1_3 = SHX6_2
      if not (SHX0_3 < SHX1_3) then
        break
      end
      SHX0_3 = TRIANGLE
      SHX1_3 = SHX0_2
      SHX0_3 = SHX0_3[SHX1_3]
      SHX0_3 = #SHX0_3
      if not (SHX0_3 > 0) then
        break
      end
      SHX0_3 = SHX11_2
      SHX1_3 = SHX7_2
      SHX0_3 = SHX0_3 * SHX1_3
      SHX1_3 = ipairs
      SHX2_3 = TRIANGLE
      SHX3_3 = SHX0_2
      SHX2_3 = SHX2_3[SHX3_3]
      SHX1_3, SHX2_3, SHX3_3, SHX4_3 = SHX1_3(SHX2_3)
      for SHX5_3, SHX6_3 in SHX1_3, SHX2_3, SHX3_3, SHX4_3 do
        SHX7_3 = SHX6_3.angle
        SHX7_3 = SHX0_3 + SHX7_3
        SHX8_3 = SHX3_2
        SHX9_3 = math
        SHX9_3 = SHX9_3.cos
        SHX10_3 = SHX7_3
        SHX9_3 = SHX9_3(SHX10_3)
        SHX8_3 = SHX8_3 * SHX9_3
        SHX9_3 = SHX3_2
        SHX10_3 = math
        SHX10_3 = SHX10_3.sin
        SHX11_3 = SHX7_3
        SHX10_3 = SHX10_3(SHX11_3)
        SHX9_3 = SHX9_3 * SHX10_3
        SHX10_3 = SetParticleFxLoopedOffsets
        SHX11_3 = SHX6_3.fx
        SHX12_3 = SHX8_3
        SHX13_3 = SHX9_3
        SHX14_3 = SHX4_2
        SHX10_3(SHX11_3, SHX12_3, SHX13_3, SHX14_3)
      end
      SHX1_3 = Wait
      SHX2_3 = SHX12_2
      SHX2_3 = SHX2_3 * 1000
      SHX1_3(SHX2_3)
      SHX1_3 = true
      SHX13_2 = SHX1_3
      SHX1_3 = SHX11_2
      SHX2_3 = SHX12_2
      SHX1_3 = SHX1_3 + SHX2_3
      SHX11_2 = SHX1_3
    end
    SHX0_3 = TRIANGLE
    SHX1_3 = SHX0_2
    SHX0_3 = SHX0_3[SHX1_3]
    SHX0_3 = #SHX0_3
    if SHX0_3 > 0 then
      SHX0_3 = ipairs
      SHX1_3 = TRIANGLE
      SHX2_3 = SHX0_2
      SHX1_3 = SHX1_3[SHX2_3]
      SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
      for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
        SHX6_3 = StopParticleFxLooped
        SHX7_3 = SHX5_3.fx
        SHX8_3 = 0
        SHX6_3(SHX7_3, SHX8_3)
        SHX6_3 = RemoveParticleFx
        SHX7_3 = SHX5_3.fx
        SHX8_3 = true
        SHX6_3(SHX7_3, SHX8_3)
      end
    end
    SHX0_3 = TRIANGLE
    SHX1_3 = SHX0_2
    SHX2_3 = {}
    SHX0_3[SHX1_3] = SHX2_3
  end
  SHX14_2(SHX15_2)
  if SHX10_2 then
    SHX14_2 = cache
    SHX14_2 = SHX14_2.serverId
    if SHX14_2 == SHX0_2 then
      while false == SHX13_2 do
        SHX14_2 = Wait
        SHX15_2 = 100
        SHX14_2(SHX15_2)
      end
      SHX14_2 = Citizen
      SHX14_2 = SHX14_2.CreateThread
      function SHX15_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3
        while true do
          SHX0_3 = TRIANGLE
          SHX1_3 = SHX0_2
          SHX0_3 = SHX0_3[SHX1_3]
          SHX0_3 = #SHX0_3
          if not (SHX0_3 > 0) then
            break
          end
          SHX0_3 = lib
          SHX0_3 = SHX0_3.getNearbyPlayers
          SHX1_3 = GetEntityCoords
          SHX2_3 = cache
          SHX2_3 = SHX2_3.ped
          SHX1_3 = SHX1_3(SHX2_3)
          SHX2_3 = 10.0
          SHX0_3, SHX1_3 = SHX0_3(SHX1_3, SHX2_3)
          SHX2_3 = #SHX0_3
          if SHX2_3 > 0 then
            SHX2_3 = SHX0_3[1]
            SHX3_3 = TRIANGLE
            SHX4_3 = SHX0_2
            SHX3_3 = SHX3_3[SHX4_3]
            SHX3_3 = #SHX3_3
            SHX4_3 = SHX2_3.coords
            SHX5_3 = TriggerServerEvent
            SHX6_3 = "pzfx:removep"
            SHX7_3 = SHX0_2
            SHX8_3 = SHX3_3
            SHX5_3(SHX6_3, SHX7_3, SHX8_3)
            SHX5_3 = tonumber
            SHX6_3 = math
            SHX6_3 = SHX6_3.ceil
            SHX7_3 = 0
            SHX6_3 = SHX6_3(SHX7_3)
            SHX7_3 = "."
            SHX8_3 = math
            SHX8_3 = SHX8_3.random
            SHX9_3 = 7
            SHX10_3 = 9
            SHX8_3 = SHX8_3(SHX9_3, SHX10_3)
            SHX6_3 = SHX6_3 .. SHX7_3 .. SHX8_3
            SHX5_3 = SHX5_3(SHX6_3)
            SHX6_3 = SHX10_2.params
            SHX6_3.amp = SHX5_3
            SHX6_3 = SHX10_2.params
            SHX6_3.coords = SHX4_3
            SHX6_3 = exports
            SHX6_3 = SHX6_3.pzfx
            SHX7_3 = SHX6_3
            SHX6_3 = SHX6_3.SetDone
            SHX8_3 = false
            SHX6_3(SHX7_3, SHX8_3)
            SHX6_3 = PZFX
            SHX6_3 = SHX6_3.Game
            SHX6_3 = SHX6_3.Utils
            SHX6_3 = SHX6_3.PlaySoundAfter
            SHX7_3 = 0
            SHX8_3 = SHX10_2.params
            SHX8_3 = SHX8_3.sound
            SHX6_3(SHX7_3, SHX8_3)
            SHX6_3 = TriggerServerEvent
            SHX7_3 = "pzfx:"
            SHX8_3 = SHX10_2.name
            SHX7_3 = SHX7_3 .. SHX8_3
            SHX8_3 = SHX10_2.params
            SHX6_3(SHX7_3, SHX8_3)
            while true do
              SHX6_3 = exports
              SHX6_3 = SHX6_3.pzfx
              SHX7_3 = SHX6_3
              SHX6_3 = SHX6_3.GetDone
              SHX6_3 = SHX6_3(SHX7_3)
              if SHX6_3 then
                break
              end
              SHX6_3 = Wait
              SHX7_3 = 0
              SHX6_3(SHX7_3)
            end
            SHX6_3 = PZFX
            SHX6_3 = SHX6_3.Game
            SHX6_3 = SHX6_3.TriggerDamage
            SHX7_3 = SHX4_3
            SHX8_3 = SHX10_2.spell
            SHX6_3(SHX7_3, SHX8_3)
          end
          SHX2_3 = Wait
          SHX3_3 = 1800
          SHX2_3(SHX3_3)
        end
      end
      SHX14_2(SHX15_2)
    end
  end
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:removepc"
SHX0_1(SHX1_1)
SHX0_1 = AddEventHandler
SHX1_1 = "pzfx:removepc"
function SHX2_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2
  SHX2_2 = Config
  SHX2_2 = SHX2_2.Debug
  if SHX2_2 then
    SHX2_2 = print
    SHX3_2 = "FIRE AND REMOVE PX =>"
    SHX4_2 = SHX1_2
    SHX2_2(SHX3_2, SHX4_2)
  end
  SHX2_2 = PZFX
  SHX2_2 = SHX2_2.Effects
  SHX2_2 = SHX2_2.Utils
  SHX2_2 = SHX2_2.RemoveP
  SHX3_2 = TRIANGLE
  SHX3_2 = SHX3_2[SHX0_2]
  SHX3_2 = SHX3_2[SHX1_2]
  SHX3_2 = SHX3_2.fx
  SHX2_2(SHX3_2)
  SHX2_2 = table
  SHX2_2 = SHX2_2.remove
  SHX3_2 = TRIANGLE
  SHX3_2 = SHX3_2[SHX0_2]
  SHX4_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2)
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = PZFX
function SHX1_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = RequestWeaponAsset
  SHX3_2 = SHX0_2
  SHX4_2 = 31
  SHX5_2 = 0
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
  while true do
    SHX2_2 = HasWeaponAssetLoaded
    SHX3_2 = SHX0_2
    SHX2_2 = SHX2_2(SHX3_2)
    if SHX2_2 then
      break
    end
    SHX2_2 = Wait
    SHX3_2 = 500
    SHX2_2(SHX3_2)
  end
  if SHX1_2 then
    SHX2_2 = SHX1_2
    SHX3_2 = SHX0_2
    SHX2_2 = SHX2_2(SHX3_2)
    if SHX2_2 then
      goto SHX_LABEL_23
    end
  end
  SHX2_2 = SHX0_2
  -- [FIX IF ERROR] Move ::SHX_LABEL_23:: outside nested blocks until all 'goto SHX_LABEL_23' can see it
  ::SHX_LABEL_23::
  return SHX2_2
end
SHX0_1.RequestWeaponAsset = SHX1_1
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:stepspropc"
SHX0_1(SHX1_1)
SHX0_1 = AddEventHandler
SHX1_1 = "pzfx:stepspropc"
function SHX2_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2
  SHX2_2 = SHX0_2
  SHX3_2 = SHX1_2.coords
  SHX4_2 = SHX1_2.model
  if not SHX4_2 then
    SHX4_2 = "prop_rock_4_big2"
  end
  SHX5_2 = SHX1_2.duration
  if not SHX5_2 then
    SHX5_2 = 500
  end
  SHX6_2 = 10
  SHX7_2 = SHX1_2.precision
  if not SHX7_2 then
    SHX7_2 = 0.5
  end
  SHX8_2 = SHX1_2.size
  if not SHX8_2 then
    SHX8_2 = 1.0
  end
  SHX9_2 = SHX1_2.rgb
  if not SHX9_2 then
    SHX9_2 = nil
  end
  SHX10_2 = SHX1_2.alpha
  if not SHX10_2 then
    SHX10_2 = 1.0
  end
  SHX11_2 = SHX1_2.partDictEnd
  if not SHX11_2 then
    SHX11_2 = nil
  end
  SHX12_2 = SHX1_2.particlesEnd
  SHX13_2 = SHX1_2.sizeEnd
  SHX14_2 = SHX1_2.rgbEnd
  SHX15_2 = SHX1_2.alphaEnd
  if not SHX15_2 then
    SHX15_2 = 1.0
  end
  SHX16_2 = nil
  SHX17_2 = SHX1_2.npc
  if SHX17_2 then
    SHX17_2 = NetworkGetEntityIsNetworked
    SHX18_2 = SHX1_2.npc
    SHX17_2 = SHX17_2(SHX18_2)
    if SHX17_2 then
      SHX16_2 = SHX1_2.npc
  end
  else
    SHX17_2 = SHX1_2.netID
    if SHX17_2 then
      SHX17_2 = NetToPed
      SHX18_2 = SHX1_2.netID
      SHX17_2 = SHX17_2(SHX18_2)
      SHX16_2 = SHX17_2
    else
      SHX17_2 = GetPlayerPed
      SHX18_2 = GetPlayerFromServerId
      SHX19_2 = SHX2_2
      SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2 = SHX18_2(SHX19_2)
      SHX17_2 = SHX17_2(SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2)
      SHX16_2 = SHX17_2
    end
  end
  SHX17_2 = GetEntityCoords
  SHX18_2 = SHX16_2
  SHX17_2 = SHX17_2(SHX18_2)
  SHX18_2 = SHX3_2 - SHX17_2
  SHX18_2 = #SHX18_2
  SHX19_2 = SHX3_2 - SHX17_2
  SHX19_2 = SHX19_2 / SHX6_2
  SHX20_2 = {}
  SHX21_2 = nil
  SHX22_2 = nil
  SHX23_2 = nil
  SHX24_2 = nil
  SHX25_2 = CreateThread
  function SHX26_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3
    SHX0_3 = false
    SHX1_3 = 0.0
    SHX2_3 = SHX1_2.isWeapon
    if not SHX2_3 then
      while true do
        SHX2_3 = HasModelLoaded
        SHX3_3 = SHX4_2
        SHX2_3 = SHX2_3(SHX3_3)
        if SHX2_3 then
          break
        end
        SHX2_3 = LoadPropDict
        SHX3_3 = SHX4_2
        SHX2_3(SHX3_3)
      end
    end
    SHX2_3 = 0.5
    SHX3_3 = SHX6_2
    SHX4_3 = SHX7_2
    for SHX5_3 = SHX2_3, SHX3_3, SHX4_3 do
      SHX6_3 = GetGroundZFor_3dCoord
      SHX7_3 = SHX17_2.x
      SHX8_3 = SHX17_2.y
      SHX9_3 = SHX17_2.z
      SHX9_3 = SHX9_3 + 1.0
      SHX6_3, SHX7_3 = SHX6_3(SHX7_3, SHX8_3, SHX9_3)
      SHX8_3 = SHX17_2
      SHX9_3 = SHX19_2
      SHX9_3 = SHX9_3 * SHX5_3
      SHX8_3 = SHX8_3 + SHX9_3
      SHX9_3 = SHX1_2.offsetZ
      if not SHX9_3 then
        SHX9_3 = 0.5
      end
      if not SHX0_3 then
        SHX10_3 = SHX1_2.isWeapon
        if SHX10_3 then
          SHX10_3 = joaat
          SHX11_3 = SHX4_2
          SHX10_3 = SHX10_3(SHX11_3)
          SHX11_3 = PZFX
          SHX11_3 = SHX11_3.RequestWeaponAsset
          SHX12_3 = SHX10_3
          SHX11_3(SHX12_3)
          SHX11_3 = CreateWeaponObject
          SHX12_3 = SHX10_3
          SHX13_3 = 1
          SHX14_3 = SHX8_3.x
          SHX15_3 = SHX8_3.y
          SHX16_3 = SHX7_3 + SHX9_3
          SHX17_3 = true
          SHX18_3 = 1.0
          SHX19_3 = 0
          SHX11_3 = SHX11_3(SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3)
          SHX21_2 = SHX11_3
        else
          SHX10_3 = CreateObject
          SHX11_3 = GetHashKey
          SHX12_3 = SHX4_2
          SHX11_3 = SHX11_3(SHX12_3)
          SHX12_3 = SHX8_3.x
          SHX13_3 = SHX8_3.y
          SHX14_3 = SHX7_3 + SHX9_3
          SHX15_3 = 0
          SHX16_3 = 0
          SHX17_3 = true
          SHX10_3 = SHX10_3(SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3)
          SHX21_2 = SHX10_3
        end
        SHX0_3 = true
        SHX10_3 = DoesEntityExist
        SHX11_3 = SHX21_2
        SHX10_3 = SHX10_3(SHX11_3)
        if SHX10_3 then
          SHX10_3 = SHX1_2.rot
          if SHX10_3 then
            SHX10_3 = SHX3_2
            SHX11_3 = GetEntityCoords
            SHX12_3 = SHX21_2
            SHX11_3 = SHX11_3(SHX12_3)
            SHX10_3 = SHX10_3 - SHX11_3
            SHX11_3 = math
            SHX11_3 = SHX11_3.deg
            SHX12_3 = math
            SHX12_3 = SHX12_3.atan2
            SHX13_3 = SHX10_3.y
            SHX14_3 = SHX10_3.x
            SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3 = SHX12_3(SHX13_3, SHX14_3)
            SHX11_3 = SHX11_3(SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3)
            SHX12_3 = SHX1_2.rot
            SHX12_3 = SHX12_3.x
            SHX13_3 = SHX1_2.rot
            SHX13_3 = SHX13_3.y
            SHX14_3 = SetEntityRotation
            SHX15_3 = SHX21_2
            SHX16_3 = SHX12_3
            SHX17_3 = SHX13_3
            SHX18_3 = SHX11_3
            SHX19_3 = 2
            SHX20_3 = true
            SHX14_3(SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3)
          end
          SHX10_3 = SHX1_2.heading
          if SHX10_3 then
            SHX10_3 = SetEntityHeading
            SHX11_3 = SHX21_2
            SHX12_3 = SHX1_2.heading
            SHX10_3(SHX11_3, SHX12_3)
          end
          SHX10_3 = SHX1_2
          if SHX10_3 then
            SHX10_3 = SHX1_2.fxParams
            if SHX10_3 then
              SHX10_3 = SHX1_2.fxParams
              SHX11_3 = SHX10_3.offset
              if not SHX11_3 then
                SHX11_3 = {}
                SHX11_3.x = 0.0
                SHX11_3.y = 0.0
                SHX11_3.z = 0.0
              end
              SHX12_3 = SHX10_3.rot
              if not SHX12_3 then
                SHX12_3 = {}
                SHX12_3.x = 0.0
                SHX12_3.y = 0.0
                SHX12_3.z = 0.0
              end
              SHX13_3 = HasNamedPtfxAssetLoaded
              SHX14_3 = SHX10_3.dict
              SHX13_3 = SHX13_3(SHX14_3)
              if not SHX13_3 then
                SHX13_3 = RequestNamedPtfxAsset
                SHX14_3 = SHX10_3.dict
                SHX13_3(SHX14_3)
                while true do
                  SHX13_3 = HasNamedPtfxAssetLoaded
                  SHX14_3 = SHX10_3.dict
                  SHX13_3 = SHX13_3(SHX14_3)
                  if SHX13_3 then
                    break
                  end
                  SHX13_3 = Wait
                  SHX14_3 = 10
                  SHX13_3(SHX14_3)
                end
              end
              SHX13_3 = UseParticleFxAssetNextCall
              SHX14_3 = SHX10_3.dict
              SHX13_3(SHX14_3)
              SHX13_3 = StartParticleFxLoopedOnEntity
              SHX14_3 = SHX10_3.particle
              SHX15_3 = SHX21_2
              SHX16_3 = SHX11_3.x
              SHX17_3 = SHX11_3.y
              SHX18_3 = SHX11_3.z
              SHX19_3 = SHX12_3.x
              SHX20_3 = SHX12_3.y
              SHX21_3 = SHX12_3.z
              SHX22_3 = SHX10_3.size
              SHX23_3 = false
              SHX24_3 = false
              SHX25_3 = false
              SHX13_3 = SHX13_3(SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3)
              SHX22_2 = SHX13_3
              SHX13_3 = SHX10_3.rgb
              if SHX13_3 then
                SHX13_3 = SetParticleFxLoopedColour
                SHX14_3 = SHX22_2
                SHX15_3 = SHX10_3.rgb
                SHX15_3 = SHX15_3.r
                SHX16_3 = SHX10_3.rgb
                SHX16_3 = SHX16_3.g
                SHX17_3 = SHX10_3.rgb
                SHX17_3 = SHX17_3.b
                SHX18_3 = 0
                SHX13_3(SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3)
              end
              SHX13_3 = SetParticleFxLoopedAlpha
              SHX14_3 = SHX22_2
              SHX15_3 = SHX10_3.alpha
              SHX13_3(SHX14_3, SHX15_3)
            end
            SHX10_3 = SHX1_2.fxParams2
            if SHX10_3 then
              SHX10_3 = SHX1_2.fxParams2
              SHX11_3 = SHX10_3.offset
              if not SHX11_3 then
                SHX11_3 = {}
                SHX11_3.x = 0.0
                SHX11_3.y = 0.0
                SHX11_3.z = 0.0
              end
              SHX12_3 = SHX10_3.rot
              if not SHX12_3 then
                SHX12_3 = {}
                SHX12_3.x = 0.0
                SHX12_3.y = 0.0
                SHX12_3.z = 0.0
              end
              SHX13_3 = HasNamedPtfxAssetLoaded
              SHX14_3 = SHX10_3.dict
              SHX13_3 = SHX13_3(SHX14_3)
              if not SHX13_3 then
                SHX13_3 = RequestNamedPtfxAsset
                SHX14_3 = SHX10_3.dict
                SHX13_3(SHX14_3)
                while true do
                  SHX13_3 = HasNamedPtfxAssetLoaded
                  SHX14_3 = SHX10_3.dict
                  SHX13_3 = SHX13_3(SHX14_3)
                  if SHX13_3 then
                    break
                  end
                  SHX13_3 = Wait
                  SHX14_3 = 10
                  SHX13_3(SHX14_3)
                end
              end
              SHX13_3 = UseParticleFxAssetNextCall
              SHX14_3 = SHX10_3.dict
              SHX13_3(SHX14_3)
              SHX13_3 = StartParticleFxLoopedOnEntity
              SHX14_3 = SHX10_3.particle
              SHX15_3 = SHX21_2
              SHX16_3 = SHX11_3.x
              SHX17_3 = SHX11_3.y
              SHX18_3 = SHX11_3.z
              SHX19_3 = SHX12_3.x
              SHX20_3 = SHX12_3.y
              SHX21_3 = SHX12_3.z
              SHX22_3 = SHX10_3.size
              SHX23_3 = false
              SHX24_3 = false
              SHX25_3 = false
              SHX13_3 = SHX13_3(SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3)
              SHX23_2 = SHX13_3
              SHX13_3 = SHX10_3.rgb
              if SHX13_3 then
                SHX13_3 = SetParticleFxLoopedColour
                SHX14_3 = SHX23_2
                SHX15_3 = SHX10_3.rgb
                SHX15_3 = SHX15_3.r
                SHX16_3 = SHX10_3.rgb
                SHX16_3 = SHX16_3.g
                SHX17_3 = SHX10_3.rgb
                SHX17_3 = SHX17_3.b
                SHX18_3 = 0
                SHX13_3(SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3)
              end
              SHX13_3 = SetParticleFxLoopedAlpha
              SHX14_3 = SHX23_2
              SHX15_3 = SHX10_3.alpha
              SHX13_3(SHX14_3, SHX15_3)
            end
          end
        end
      end
      SHX10_3 = DoesEntityExist
      SHX11_3 = SHX21_2
      SHX10_3 = SHX10_3(SHX11_3)
      if SHX10_3 then
        SHX10_3 = SetEntityCoords
        SHX11_3 = SHX21_2
        SHX12_3 = SHX8_3.x
        SHX13_3 = SHX8_3.y
        SHX14_3 = SHX8_3.z
        SHX14_3 = SHX14_3 - 0.5
        SHX15_3 = false
        SHX16_3 = false
        SHX17_3 = false
        SHX10_3(SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3)
        SHX10_3 = SHX1_2.heading
        if SHX10_3 then
          SHX10_3 = SetEntityHeading
          SHX11_3 = SHX21_2
          SHX12_3 = SHX1_2.heading
          SHX10_3(SHX11_3, SHX12_3)
        end
        SHX10_3 = SHX1_2.rotation
        if SHX10_3 then
          SHX1_3 = SHX1_3 + 15.0
          SHX10_3 = 360.0
          if SHX1_3 >= SHX10_3 then
            SHX1_3 = SHX1_3 - 360.0
          end
          SHX10_3 = SetEntityRotation
          SHX11_3 = SHX21_2
          SHX12_3 = 0.0
          SHX13_3 = 0.0
          SHX14_3 = SHX1_3
          SHX15_3 = 2
          SHX16_3 = true
          SHX10_3(SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3)
        end
      end
      SHX24_2 = SHX8_3
      SHX10_3 = Wait
      SHX11_3 = SHX5_2
      SHX10_3(SHX11_3)
    end
    SHX2_3 = SHX24_2
    if SHX2_3 then
      SHX2_3 = RequestNamedPtfxAsset
      SHX3_3 = SHX11_2
      SHX2_3(SHX3_3)
      attempt = 0
      while true do
        SHX2_3 = HasNamedPtfxAssetLoaded
        SHX3_3 = SHX11_2
        SHX2_3 = SHX2_3(SHX3_3)
        if SHX2_3 then
          break
        end
        SHX2_3 = attempt
        SHX3_3 = 250
        if not (SHX2_3 <= SHX3_3) then
          break
        end
        SHX2_3 = Wait
        SHX3_3 = 1
        SHX2_3(SHX3_3)
        SHX2_3 = attempt
        SHX2_3 = SHX2_3 + 1
        attempt = SHX2_3
      end
      SHX2_3 = HasNamedPtfxAssetLoaded
      SHX3_3 = SHX11_2
      SHX2_3 = SHX2_3(SHX3_3)
      if SHX2_3 then
        SHX2_3 = UseParticleFxAssetNextCall
        SHX3_3 = SHX11_2
        SHX2_3(SHX3_3)
        SHX2_3 = StartParticleFxLoopedAtCoord
        SHX3_3 = SHX12_2
        SHX4_3 = SHX24_2.x
        SHX5_3 = SHX24_2.y
        SHX6_3 = SHX24_2.z
        SHX7_3 = 0.0
        SHX8_3 = 0.0
        SHX9_3 = 0.0
        SHX10_3 = SHX13_2
        SHX11_3 = false
        SHX12_3 = false
        SHX13_3 = false
        SHX2_3 = SHX2_3(SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3)
        SHX3_3 = SHX14_2
        if SHX3_3 then
          SHX3_3 = SetParticleFxLoopedColour
          SHX4_3 = SHX2_3
          SHX5_3 = SHX14_2.r
          SHX6_3 = SHX14_2.g
          SHX7_3 = SHX14_2.b
          SHX8_3 = false
          SHX3_3(SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3)
          SHX3_3 = SetParticleFxLoopedAlpha
          SHX4_3 = SHX2_3
          SHX5_3 = SHX15_2
          SHX3_3(SHX4_3, SHX5_3)
        end
      end
    end
    SHX2_3 = DeleteObject
    SHX3_3 = SHX21_2
    SHX2_3(SHX3_3)
    SHX2_3 = SetModelAsNoLongerNeeded
    SHX3_3 = SHX4_2
    SHX2_3(SHX3_3)
    SHX2_3 = StopParticleFxLooped
    SHX3_3 = SHX22_2
    SHX4_3 = 0
    SHX2_3(SHX3_3, SHX4_3)
    SHX2_3 = StopParticleFxLooped
    SHX3_3 = SHX23_2
    SHX4_3 = 0
    SHX2_3(SHX3_3, SHX4_3)
    SHX2_3 = StopParticleFxLooped
    SHX3_3 = particlesID
    SHX4_3 = 0
    SHX2_3(SHX3_3, SHX4_3)
    SHX2_3 = RemoveParticleFx
    SHX3_3 = SHX22_2
    SHX4_3 = true
    SHX2_3(SHX3_3, SHX4_3)
    SHX2_3 = RemoveParticleFx
    SHX3_3 = SHX23_2
    SHX4_3 = true
    SHX2_3(SHX3_3, SHX4_3)
    SHX2_3 = RemoveParticleFx
    SHX3_3 = particlesID
    SHX4_3 = true
    SHX2_3(SHX3_3, SHX4_3)
    SHX2_3 = PZFX
    SHX2_3.DONE = true
    SHX2_3 = SHX1_2.npc
    if SHX2_3 then
      SHX2_3 = SHX1_2.netID
      if not SHX2_3 then
        SHX2_3 = PedToNet
        SHX3_3 = SHX1_2.npc
        SHX2_3 = SHX2_3(SHX3_3)
      end
      SHX3_3 = Config
      SHX3_3 = SHX3_3.Debug
      if SHX3_3 then
        SHX3_3 = print
        SHX4_3 = "PZFX NPC : DONE "
        SHX5_3 = SHX2_3
        SHX3_3(SHX4_3, SHX5_3)
      end
      SHX3_3 = PZFX
      SHX3_3 = SHX3_3.Npc
      SHX3_3[SHX2_3] = true
    end
  end
  SHX25_2(SHX26_2)
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:steps"
SHX0_1(SHX1_1)
SHX0_1 = AddEventHandler
SHX1_1 = "pzfx:steps"
function SHX2_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2
  SHX2_2 = SHX0_2
  SHX3_2 = SHX1_2.coords
  SHX4_2 = SHX1_2.partDict
  SHX5_2 = SHX1_2.particles
  SHX6_2 = SHX1_2.size
  SHX7_2 = SHX1_2.duration
  SHX8_2 = SHX1_2.timeout
  if not SHX8_2 then
    SHX8_2 = 500
  end
  SHX9_2 = SHX1_2.rgb
  SHX10_2 = SHX1_2.alpha
  SHX11_2 = SHX1_2.precision
  if not SHX11_2 then
    SHX11_2 = 0.5
  end
  SHX12_2 = SHX1_2.partDictEnd
  if not SHX12_2 then
    SHX12_2 = nil
  end
  SHX13_2 = SHX1_2.particlesEnd
  SHX14_2 = SHX1_2.sizeEnd
  SHX15_2 = SHX1_2.rgbEnd
  SHX16_2 = SHX1_2.alphaEnd
  if not SHX16_2 then
    SHX16_2 = 1.0
  end
  SHX17_2 = SHX1_2.progressive
  if not SHX17_2 then
    SHX17_2 = false
  end
  SHX18_2 = SHX1_2.sizeStep
  if not SHX18_2 then
    SHX18_2 = 0.1
  end
  SHX19_2 = SHX1_2.sizeStart
  if not SHX19_2 then
    SHX19_2 = 0.0
  end
  SHX20_2 = SHX1_2.single
  if not SHX20_2 then
    SHX20_2 = false
  end
  SHX21_2 = SHX1_2.rot
  if not SHX21_2 then
    SHX21_2 = {}
    SHX21_2.x = 0.0
    SHX21_2.y = 0.0
    SHX21_2.z = 0.0
  end
  SHX22_2 = nil
  SHX23_2 = {}
  SHX24_2 = nil
  SHX25_2 = SHX1_2.npc
  if SHX25_2 then
    SHX25_2 = NetworkGetEntityIsNetworked
    SHX26_2 = SHX1_2.npc
    SHX25_2 = SHX25_2(SHX26_2)
    if SHX25_2 then
      SHX24_2 = SHX1_2.npc
  end
  else
    SHX25_2 = SHX1_2.netID
    if SHX25_2 then
      SHX25_2 = NetToPed
      SHX26_2 = SHX1_2.netID
      SHX25_2 = SHX25_2(SHX26_2)
      SHX24_2 = SHX25_2
    else
      SHX25_2 = GetPlayerPed
      SHX26_2 = GetPlayerFromServerId
      SHX27_2 = SHX2_2
      SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2 = SHX26_2(SHX27_2)
      SHX25_2 = SHX25_2(SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2)
      SHX24_2 = SHX25_2
    end
  end
  SHX25_2 = GetEntityCoords
  SHX26_2 = SHX24_2
  SHX25_2 = SHX25_2(SHX26_2)
  SHX26_2 = SHX3_2 - SHX25_2
  SHX26_2 = #SHX26_2
  SHX27_2 = 10
  SHX28_2 = SHX3_2 - SHX25_2
  SHX28_2 = SHX28_2 / SHX27_2
  SHX29_2 = nil
  if SHX20_2 then
    SHX30_2 = GetGroundZFor_3dCoord
    SHX31_2 = SHX25_2.x
    SHX32_2 = SHX25_2.y
    SHX33_2 = SHX25_2.z
    SHX33_2 = SHX33_2 + 1.0
    SHX30_2, SHX31_2 = SHX30_2(SHX31_2, SHX32_2, SHX33_2)
    SHX32_2 = lib
    SHX32_2 = SHX32_2.requestModel
    SHX33_2 = "mp_f_freemode_01"
    SHX32_2 = SHX32_2(SHX33_2)
    SHX33_2 = CreatePed
    SHX34_2 = 0
    SHX35_2 = SHX32_2
    SHX36_2 = SHX25_2.x
    SHX37_2 = SHX25_2.y
    SHX38_2 = SHX31_2 + 0.5
    SHX39_2 = 1
    SHX40_2 = 0
    SHX41_2 = false
    SHX42_2 = true
    SHX33_2 = SHX33_2(SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2)
    SHX22_2 = SHX33_2
    SHX33_2 = SetEntityNoCollisionEntity
    SHX34_2 = cache
    SHX34_2 = SHX34_2.ped
    SHX35_2 = SHX22_2
    SHX36_2 = true
    SHX33_2(SHX34_2, SHX35_2, SHX36_2)
    SHX33_2 = SetEntityNoCollisionEntity
    SHX34_2 = SHX22_2
    SHX35_2 = cache
    SHX35_2 = SHX35_2.ped
    SHX36_2 = true
    SHX33_2(SHX34_2, SHX35_2, SHX36_2)
    SHX33_2 = FreezeEntityPosition
    SHX34_2 = SHX22_2
    SHX35_2 = true
    SHX33_2(SHX34_2, SHX35_2)
    SHX33_2 = SetEntityVisible
    SHX34_2 = SHX22_2
    SHX35_2 = false
    SHX36_2 = 0
    SHX33_2(SHX34_2, SHX35_2, SHX36_2)
  end
  SHX30_2 = Config
  SHX30_2 = SHX30_2.SyncDistance
  if SHX26_2 <= SHX30_2 then
    SHX30_2 = CreateThread
    function SHX31_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3
      SHX0_3 = RequestNamedPtfxAsset
      SHX1_3 = SHX4_2
      SHX0_3(SHX1_3)
      SHX0_3 = 0
      while true do
        SHX1_3 = HasNamedPtfxAssetLoaded
        SHX2_3 = SHX4_2
        SHX1_3 = SHX1_3(SHX2_3)
        if SHX1_3 then
          break
        end
        SHX1_3 = 250
        if not (SHX0_3 <= SHX1_3) then
          break
        end
        SHX1_3 = Wait
        SHX2_3 = 1
        SHX1_3(SHX2_3)
        SHX0_3 = SHX0_3 + 1
      end
      SHX1_3 = HasNamedPtfxAssetLoaded
      SHX2_3 = SHX4_2
      SHX1_3 = SHX1_3(SHX2_3)
      if not SHX1_3 then
        SHX1_3 = print
        SHX2_3 = "Errore: Asset particellare non caricato:"
        SHX3_3 = SHX4_2
        SHX1_3(SHX2_3, SHX3_3)
        return
      end
      SHX1_3 = SHX17_2
      if SHX1_3 then
        SHX1_3 = tonumber
        SHX2_3 = SHX19_2
        SHX1_3 = SHX1_3(SHX2_3)
        SHX6_2 = SHX1_3
      end
      SHX1_3 = 0.5
      SHX2_3 = SHX27_2
      SHX3_3 = SHX11_2
      for SHX4_3 = SHX1_3, SHX2_3, SHX3_3 do
        SHX5_3 = SHX17_2
        if SHX5_3 then
          SHX5_3 = tonumber
          SHX6_3 = SHX6_2
          SHX5_3 = SHX5_3(SHX6_3)
          SHX6_3 = tonumber
          SHX7_3 = SHX18_2
          SHX6_3 = SHX6_3(SHX7_3)
          SHX5_3 = SHX5_3 + SHX6_3
          SHX6_2 = SHX5_3
        end
        SHX5_3 = SHX25_2
        SHX6_3 = SHX28_2
        SHX6_3 = SHX6_3 * SHX4_3
        SHX5_3 = SHX5_3 + SHX6_3
        SHX6_3 = UseParticleFxAssetNextCall
        SHX7_3 = SHX4_2
        SHX6_3(SHX7_3)
        SHX6_3 = nil
        SHX7_3 = SHX20_2
        if SHX7_3 then
          SHX7_3 = SetEntityCoords
          SHX8_3 = SHX22_2
          SHX9_3 = SHX5_3.x
          SHX10_3 = SHX5_3.y
          SHX11_3 = SHX5_3.z
          SHX11_3 = SHX11_3 - 0.5
          SHX12_3 = false
          SHX13_3 = false
          SHX14_3 = false
          SHX7_3(SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3)
          if 0.5 == SHX4_3 then
            SHX7_3 = StartParticleFxLoopedOnEntity
            SHX8_3 = SHX5_2
            SHX9_3 = SHX22_2
            SHX10_3 = 0.0
            SHX11_3 = 0.0
            SHX12_3 = 0.0
            SHX13_3 = SHX21_2.x
            SHX14_3 = SHX21_2.y
            SHX15_3 = SHX21_2.z
            SHX16_3 = SHX6_2
            SHX17_3 = false
            SHX18_3 = false
            SHX19_3 = false
            SHX7_3 = SHX7_3(SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3)
            SHX6_3 = SHX7_3
            SHX7_3 = table
            SHX7_3 = SHX7_3.insert
            SHX8_3 = SHX23_2
            SHX9_3 = SHX6_3
            SHX7_3(SHX8_3, SHX9_3)
          end
        else
          SHX7_3 = StartParticleFxLoopedAtCoord
          SHX8_3 = SHX5_2
          SHX9_3 = SHX5_3.x
          SHX10_3 = SHX5_3.y
          SHX11_3 = SHX5_3.z
          SHX12_3 = SHX21_2.x
          SHX13_3 = SHX21_2.y
          SHX14_3 = SHX21_2.z
          SHX15_3 = SHX6_2
          SHX16_3 = false
          SHX17_3 = false
          SHX18_3 = false
          SHX7_3 = SHX7_3(SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3)
          SHX6_3 = SHX7_3
          SHX7_3 = table
          SHX7_3 = SHX7_3.insert
          SHX8_3 = SHX23_2
          SHX9_3 = SHX6_3
          SHX7_3(SHX8_3, SHX9_3)
        end
        SHX7_3 = SHX9_2
        if SHX7_3 then
          SHX7_3 = SetParticleFxLoopedColour
          SHX8_3 = SHX6_3
          SHX9_3 = SHX9_2.r
          SHX10_3 = SHX9_2.g
          SHX11_3 = SHX9_2.b
          SHX12_3 = false
          SHX7_3(SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3)
          SHX7_3 = SetParticleFxLoopedAlpha
          SHX8_3 = SHX6_3
          SHX9_3 = SHX10_2
          SHX7_3(SHX8_3, SHX9_3)
        end
        SHX7_3 = SHX20_2
        if not SHX7_3 then
          SHX7_3 = SetTimeout
          SHX8_3 = SHX7_2
          function SHX9_3()
            -- [AI CLEANUP] Decompiled Lua - Fix these:
            -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
            -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
            -- 3. Replace goto/label with while/repeat-until where possible
            -- 4. Remove decompiler comments, add meaningful ones
            -- 5. Fix indentation and formatting
            
            local SHX0_4, SHX1_4
            SHX0_4 = PZFX
            SHX0_4 = SHX0_4.Effects
            SHX0_4 = SHX0_4.Utils
            SHX0_4 = SHX0_4.RemoveP
            SHX1_4 = SHX6_3
            SHX0_4(SHX1_4)
          end
          SHX7_3(SHX8_3, SHX9_3)
        end
        SHX29_2 = SHX5_3
        SHX7_3 = SHX20_2
        if SHX7_3 then
          SHX7_3 = Wait
          SHX8_3 = SHX7_2
          SHX7_3(SHX8_3)
        end
      end
      SHX1_3 = SHX20_2
      if SHX1_3 then
        SHX1_3 = PZFX
        SHX1_3 = SHX1_3.Effects
        SHX1_3 = SHX1_3.Utils
        SHX1_3 = SHX1_3.RemoveP
        SHX2_3 = SHX23_2
        SHX2_3 = SHX2_3[1]
        SHX1_3(SHX2_3)
      end
      SHX1_3 = SHX29_2
      if SHX1_3 then
        SHX1_3 = RequestNamedPtfxAsset
        SHX2_3 = SHX12_2
        SHX1_3(SHX2_3)
        SHX0_3 = 0
        while true do
          SHX1_3 = HasNamedPtfxAssetLoaded
          SHX2_3 = SHX12_2
          SHX1_3 = SHX1_3(SHX2_3)
          if SHX1_3 then
            break
          end
          SHX1_3 = 250
          if not (SHX0_3 <= SHX1_3) then
            break
          end
          SHX1_3 = Wait
          SHX2_3 = 1
          SHX1_3(SHX2_3)
          SHX0_3 = SHX0_3 + 1
        end
        SHX1_3 = HasNamedPtfxAssetLoaded
        SHX2_3 = SHX12_2
        SHX1_3 = SHX1_3(SHX2_3)
        if SHX1_3 then
          SHX1_3 = UseParticleFxAssetNextCall
          SHX2_3 = SHX12_2
          SHX1_3(SHX2_3)
          SHX1_3 = StartParticleFxLoopedAtCoord
          SHX2_3 = SHX13_2
          SHX3_3 = SHX29_2.x
          SHX4_3 = SHX29_2.y
          SHX5_3 = SHX29_2.z
          SHX6_3 = 0.0
          SHX7_3 = 0.0
          SHX8_3 = 0.0
          SHX9_3 = SHX14_2
          SHX10_3 = false
          SHX11_3 = false
          SHX12_3 = false
          SHX1_3 = SHX1_3(SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3)
          SHX2_3 = SHX15_2
          if SHX2_3 then
            SHX2_3 = SetParticleFxLoopedColour
            SHX3_3 = SHX1_3
            SHX4_3 = SHX15_2.r
            SHX5_3 = SHX15_2.g
            SHX6_3 = SHX15_2.b
            SHX7_3 = false
            SHX2_3(SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3)
            SHX2_3 = SetParticleFxLoopedAlpha
            SHX3_3 = SHX1_3
            SHX4_3 = SHX16_2
            SHX2_3(SHX3_3, SHX4_3)
          end
          SHX2_3 = table
          SHX2_3 = SHX2_3.insert
          SHX3_3 = SHX23_2
          SHX4_3 = SHX1_3
          SHX2_3(SHX3_3, SHX4_3)
        end
      end
      SHX1_3 = SHX20_2
      if SHX1_3 then
        SHX1_3 = RemoveParticleFxFromEntity
        SHX2_3 = SHX22_2
        SHX1_3(SHX2_3)
        SHX1_3 = DeletePed
        SHX2_3 = SHX22_2
        SHX1_3(SHX2_3)
      end
      SHX1_3 = SetTimeout
      SHX2_3 = 200
      function SHX3_3()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_4, SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4
        SHX0_4 = ipairs
        SHX1_4 = SHX23_2
        SHX0_4, SHX1_4, SHX2_4, SHX3_4 = SHX0_4(SHX1_4)
        for SHX4_4, SHX5_4 in SHX0_4, SHX1_4, SHX2_4, SHX3_4 do
          SHX6_4 = PZFX
          SHX6_4 = SHX6_4.Effects
          SHX6_4 = SHX6_4.Utils
          SHX6_4 = SHX6_4.RemoveP
          SHX7_4 = SHX5_4
          SHX6_4(SHX7_4)
        end
        SHX0_4 = RemoveNamedPtfxAsset
        SHX1_4 = SHX4_2
        SHX0_4(SHX1_4)
        SHX0_4 = SHX12_2
        if SHX0_4 then
          SHX0_4 = RemoveNamedPtfxAsset
          SHX1_4 = SHX12_2
          SHX0_4(SHX1_4)
        end
        SHX0_4 = PZFX
        SHX0_4.DONE = true
        SHX0_4 = SHX1_2.npc
        if SHX0_4 then
          SHX0_4 = SHX1_2.netID
          if not SHX0_4 then
            SHX0_4 = PedToNet
            SHX1_4 = SHX1_2.npc
            SHX0_4 = SHX0_4(SHX1_4)
          end
          SHX1_4 = Config
          SHX1_4 = SHX1_4.Debug
          if SHX1_4 then
            SHX1_4 = print
            SHX2_4 = "PZFX NPC : DONE "
            SHX3_4 = SHX0_4
            SHX1_4(SHX2_4, SHX3_4)
          end
          SHX1_4 = PZFX
          SHX1_4 = SHX1_4.Npc
          SHX1_4[SHX0_4] = true
        end
      end
      SHX1_3(SHX2_3, SHX3_3)
    end
    SHX30_2(SHX31_2)
  end
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = PZFX
SHX0_1 = SHX0_1.Effects
SHX0_1 = SHX0_1.Utils
function SHX1_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2
  SHX2_2 = GetEntityCoords
  SHX3_2 = SHX0_2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = SHX1_2
  SHX4_2 = SHX3_2.x
  SHX5_2 = SHX2_2.x
  SHX4_2 = SHX4_2 - SHX5_2
  SHX5_2 = SHX3_2.y
  SHX6_2 = SHX2_2.y
  SHX5_2 = SHX5_2 - SHX6_2
  SHX6_2 = GetHeadingFromVector_2d
  SHX7_2 = SHX4_2
  SHX8_2 = SHX5_2
  SHX6_2 = SHX6_2(SHX7_2, SHX8_2)
  SHX7_2 = SetEntityHeading
  SHX8_2 = SHX0_2
  SHX9_2 = SHX6_2
  SHX7_2(SHX8_2, SHX9_2)
end
SHX0_1.WatchCoords = SHX1_1
SHX0_1 = PZFX
function SHX1_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2
  SHX0_2 = PZFX
  SHX0_2 = SHX0_2.Aiming
  return SHX0_2
end
SHX0_1.IsAiming = SHX1_1
SHX0_1 = PZFX
SHX0_1 = SHX0_1.Effects
SHX0_1 = SHX0_1.Utils
function SHX1_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2, SHX44_2, SHX45_2, SHX46_2, SHX47_2, SHX48_2, SHX49_2, SHX50_2, SHX51_2, SHX52_2
  SHX9_2 = PZFX
  SHX9_2 = SHX9_2.Aiming
  if SHX9_2 then
    SHX9_2 = lib
    SHX9_2 = SHX9_2.notify
    SHX10_2 = {}
    SHX10_2.title = "Casting"
    SHX10_2.description = "You are already aiming!"
    SHX10_2.type = "error"
    SHX9_2(SHX10_2)
    SHX9_2 = nil
    return SHX9_2
  end
  SHX9_2 = Config
  SHX9_2 = SHX9_2.PZFXCS
  if SHX9_2 then
    SHX9_2 = exports
    SHX9_2 = SHX9_2["pzfx-cs"]
    SHX10_2 = SHX9_2
    SHX9_2 = SHX9_2.GetAimCoords
    SHX9_2 = SHX9_2(SHX10_2)
    SHX10_2 = Config
    SHX10_2 = SHX10_2.Debug
    if SHX10_2 then
      SHX10_2 = print
      SHX11_2 = "Smartacast aim coords: => "
      SHX12_2 = SHX9_2
      SHX10_2(SHX11_2, SHX12_2)
    end
    if SHX9_2 then
      return SHX9_2
    end
  end
  SHX9_2 = SHX4_2 or SHX9_2
  if not SHX4_2 then
    SHX9_2 = nil
  end
  SHX10_2 = SHX3_2 or SHX10_2
  if not SHX3_2 then
    SHX10_2 = false
  end
  SHX11_2 = SHX1_2 or SHX11_2
  if not SHX1_2 then
    SHX11_2 = Config
    SHX11_2 = SHX11_2.Color
    SHX11_2 = SHX11_2["default-aoe"]
  end
  SHX12_2 = Config
  SHX12_2 = SHX12_2.Debug
  if SHX12_2 then
    SHX12_2 = print
    SHX13_2 = "Marker info:"
    SHX14_2 = json
    SHX14_2 = SHX14_2.encode
    SHX15_2 = SHX0_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2, SHX44_2, SHX45_2, SHX46_2, SHX47_2, SHX48_2, SHX49_2, SHX50_2, SHX51_2, SHX52_2 = SHX14_2(SHX15_2)
    SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2, SHX44_2, SHX45_2, SHX46_2, SHX47_2, SHX48_2, SHX49_2, SHX50_2, SHX51_2, SHX52_2)
  end
  SHX12_2 = nil
  SHX13_2 = nil
  if SHX0_2 then
    SHX14_2 = SHX0_2.custom
    SHX12_2 = SHX14_2 or SHX12_2
    if not SHX14_2 then
      SHX12_2 = nil
    end
    SHX14_2 = SHX0_2.id
    SHX13_2 = SHX14_2 or SHX13_2
    if not SHX14_2 then
      SHX14_2 = Config
      SHX14_2 = SHX14_2.Target
      SHX14_2 = SHX14_2.Marker
      SHX13_2 = SHX14_2.id
    end
  end
  SHX14_2 = Config
  SHX14_2 = SHX14_2.FixMarker
  if SHX14_2 and SHX0_2 then
    SHX14_2 = SHX0_2.custom
    SHX15_2 = Config
    SHX15_2 = SHX15_2.Target
    SHX15_2 = SHX15_2.MarkerAoe
    SHX15_2 = SHX15_2.custom
    if SHX14_2 == SHX15_2 then
      SHX12_2 = nil
      SHX14_2 = Config
      SHX14_2 = SHX14_2.Target
      SHX14_2 = SHX14_2.Marker
      SHX13_2 = SHX14_2.id
      SHX9_2 = true
      SHX10_2 = false
      SHX11_2 = SHX1_2 or SHX11_2
      if not SHX1_2 then
        SHX14_2 = Config
        SHX14_2 = SHX14_2.Color
        SHX11_2 = SHX14_2["default-aoe"]
      end
    end
  end
  SHX14_2 = SHX11_2 or SHX14_2
  if not SHX11_2 then
    SHX14_2 = Config
    SHX14_2 = SHX14_2.Target
    SHX14_2 = SHX14_2.Color
  end
  SHX15_2 = PZFX
  SHX15_2.Aiming = true
  SHX15_2 = SHX2_2 or SHX15_2
  if not SHX2_2 then
    SHX15_2 = Config
    SHX15_2 = SHX15_2.Target
    SHX15_2 = SHX15_2.Size
  end
  SHX16_2 = PlayerPedId
  SHX16_2 = SHX16_2()
  SHX17_2 = GetEntityCoords
  SHX18_2 = SHX16_2
  SHX17_2 = SHX17_2(SHX18_2)
  SHX18_2 = 0
  SHX19_2 = SHX5_2 or SHX19_2
  if not SHX5_2 then
    SHX19_2 = Config
    SHX19_2 = SHX19_2.CastDistance
  end
  SHX20_2 = exports
  SHX20_2 = SHX20_2.pzfx
  SHX21_2 = SHX20_2
  SHX20_2 = SHX20_2.SetIsCasting
  SHX22_2 = true
  SHX20_2(SHX21_2, SHX22_2)
  while true do
    SHX20_2 = PZFX
    SHX20_2 = SHX20_2.Aiming
    if not SHX20_2 then
      break
    end
    SHX20_2 = Config
    SHX20_2 = SHX20_2.DisableAutoWhenCast
    if SHX20_2 then
      SHX20_2 = DisableControlAction
      SHX21_2 = 0
      SHX22_2 = Config
      SHX22_2 = SHX22_2.KeySpell
      SHX23_2 = true
      SHX20_2(SHX21_2, SHX22_2, SHX23_2)
      SHX20_2 = DisablePlayerFiring
      SHX21_2 = PlayerPedId
      SHX21_2 = SHX21_2()
      SHX22_2 = true
      SHX20_2(SHX21_2, SHX22_2)
      SHX20_2 = DisableControlAction
      SHX21_2 = 0
      SHX22_2 = 140
      SHX23_2 = true
      SHX20_2(SHX21_2, SHX22_2, SHX23_2)
      SHX20_2 = DisableControlAction
      SHX21_2 = 0
      SHX22_2 = 141
      SHX23_2 = true
      SHX20_2(SHX21_2, SHX22_2, SHX23_2)
      SHX20_2 = DisableControlAction
      SHX21_2 = 0
      SHX22_2 = 80
      SHX23_2 = true
      SHX20_2(SHX21_2, SHX22_2, SHX23_2)
      SHX20_2 = DisableControlAction
      SHX21_2 = 0
      SHX22_2 = 45
      SHX23_2 = true
      SHX20_2(SHX21_2, SHX22_2, SHX23_2)
      SHX20_2 = DisableControlAction
      SHX21_2 = 0
      SHX22_2 = 24
      SHX23_2 = true
      SHX20_2(SHX21_2, SHX22_2, SHX23_2)
    end
    SHX20_2 = PlayerPedId
    SHX20_2 = SHX20_2()
    SHX16_2 = SHX20_2
    SHX20_2 = GetEntityCoords
    SHX21_2 = SHX16_2
    SHX20_2 = SHX20_2(SHX21_2)
    SHX17_2 = SHX20_2
    SHX20_2 = Wait
    SHX21_2 = 1
    SHX20_2(SHX21_2)
    SHX20_2 = PZFX
    SHX21_2 = GetEntityCoords
    SHX22_2 = SHX16_2
    SHX21_2 = SHX21_2(SHX22_2)
    SHX20_2.START_COORDS = SHX21_2
    SHX20_2 = nil
    SHX21_2 = SHX6_2 or SHX21_2
    if not SHX6_2 then
      SHX21_2 = false
    end
    if SHX21_2 then
      SHX22_2 = SHX7_2 or SHX22_2
      if not SHX7_2 then
        SHX22_2 = 3.0
      end
      SHX23_2 = vector3
      SHX24_2 = 0.5
      SHX25_2 = 0.5
      SHX26_2 = 0.2
      SHX23_2 = SHX23_2(SHX24_2, SHX25_2, SHX26_2)
      SHX24_2 = getCoordsInFrontOfPlayer
      SHX25_2 = cache
      SHX25_2 = SHX25_2.ped
      SHX26_2 = 0.1
      SHX24_2 = SHX24_2(SHX25_2, SHX26_2)
      SHX25_2 = calculateEndCoords
      SHX26_2 = SHX24_2
      SHX27_2 = SHX22_2
      SHX25_2 = SHX25_2(SHX26_2, SHX27_2)
      SHX20_2 = SHX25_2
      SHX25_2 = CreateThread
      function SHX26_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3, SHX27_3, SHX28_3, SHX29_3, SHX30_3, SHX31_3, SHX32_3, SHX33_3, SHX34_3, SHX35_3, SHX36_3
        SHX0_3 = PZFX
        SHX0_3 = SHX0_3.Aiming
        if SHX0_3 then
          SHX0_3 = 1.0
          SHX1_3 = SHX22_2
          SHX2_3 = 1.0
          for SHX3_3 = SHX0_3, SHX1_3, SHX2_3 do
            SHX4_3 = calculateEndCoords
            SHX5_3 = SHX24_2
            SHX6_3 = SHX3_3
            SHX4_3 = SHX4_3(SHX5_3, SHX6_3)
            SHX5_3 = GetGroundZFor_3dCoord
            SHX6_3 = SHX4_3.x
            SHX7_3 = SHX4_3.y
            SHX8_3 = SHX4_3.z
            SHX8_3 = SHX8_3 + 5.0
            SHX5_3, SHX6_3 = SHX5_3(SHX6_3, SHX7_3, SHX8_3)
            SHX7_3 = vector3
            SHX8_3 = SHX4_3.x
            SHX9_3 = SHX4_3.y
            SHX10_3 = SHX6_3
            SHX7_3 = SHX7_3(SHX8_3, SHX9_3, SHX10_3)
            SHX8_3 = DrawMarker
            SHX9_3 = 21
            SHX10_3 = SHX7_3.x
            SHX11_3 = SHX7_3.y
            SHX12_3 = SHX7_3.z
            SHX12_3 = SHX12_3 + 0.1
            SHX13_3 = 0.0
            SHX14_3 = 0.0
            SHX15_3 = 0.0
            SHX16_3 = -90.0
            SHX17_3 = 90.0
            SHX18_3 = 90.0
            SHX19_3 = SHX23_2.x
            SHX20_3 = SHX23_2.y
            SHX21_3 = SHX23_2.z
            SHX22_3 = SHX14_2.r
            SHX23_3 = SHX14_2.g
            SHX24_3 = SHX14_2.b
            SHX25_3 = SHX14_2.a
            SHX26_3 = false
            SHX27_3 = true
            SHX28_3 = 2
            SHX29_3 = nil
            SHX30_3 = nil
            SHX31_3 = false
            SHX8_3(SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3, SHX27_3, SHX28_3, SHX29_3, SHX30_3, SHX31_3)
            SHX8_3 = SHX22_2
            if SHX3_3 == SHX8_3 then
              SHX3_3 = SHX3_3 + 0.25
              SHX8_3 = GetGameTimer
              SHX8_3 = SHX8_3()
              SHX8_3 = SHX8_3 / 1000.0
              SHX9_3 = math
              SHX9_3 = SHX9_3.sin
              SHX10_3 = SHX8_3 * 2
              SHX9_3 = SHX9_3(SHX10_3)
              SHX9_3 = SHX9_3 * 0.2
              SHX10_3 = GetGroundZFor_3dCoord
              SHX11_3 = SHX20_2.x
              SHX12_3 = SHX20_2.y
              SHX13_3 = SHX20_2.z
              SHX13_3 = SHX13_3 + 5.0
              SHX10_3, SHX11_3 = SHX10_3(SHX11_3, SHX12_3, SHX13_3)
              SHX12_3 = DrawMarker
              SHX13_3 = 1
              SHX14_3 = SHX20_2.x
              SHX15_3 = SHX20_2.y
              SHX16_3 = SHX11_3
              SHX17_3 = 0.0
              SHX18_3 = 0.0
              SHX19_3 = 0.0
              SHX20_3 = 0.0
              SHX21_3 = 0.0
              SHX22_3 = 0.0
              SHX23_3 = SHX15_2
              SHX24_3 = SHX15_2
              SHX25_3 = 0.2
              SHX26_3 = SHX14_2.r
              SHX27_3 = SHX14_2.g
              SHX28_3 = SHX14_2.b
              SHX29_3 = SHX14_2.a
              SHX30_3 = false
              SHX31_3 = true
              SHX32_3 = 2
              SHX33_3 = false
              SHX34_3 = nil
              SHX35_3 = nil
              SHX36_3 = false
              SHX12_3(SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3, SHX27_3, SHX28_3, SHX29_3, SHX30_3, SHX31_3, SHX32_3, SHX33_3, SHX34_3, SHX35_3, SHX36_3)
              SHX12_3 = DrawMarker
              SHX13_3 = 20
              SHX14_3 = SHX20_2.x
              SHX15_3 = SHX20_2.y
              SHX16_3 = SHX11_3 + 0.5
              SHX16_3 = SHX16_3 + SHX9_3
              SHX17_3 = 0.0
              SHX18_3 = 0.0
              SHX19_3 = 0.0
              SHX20_3 = 180.0
              SHX21_3 = 0.0
              SHX22_3 = 0.0 + SHX3_3
              SHX23_3 = 0.5
              SHX24_3 = 0.5
              SHX25_3 = 0.5
              SHX26_3 = SHX14_2.r
              SHX27_3 = SHX14_2.g
              SHX28_3 = SHX14_2.b
              SHX29_3 = SHX14_2.a
              SHX29_3 = SHX29_3 + 10
              SHX30_3 = false
              SHX31_3 = true
              SHX32_3 = 2
              SHX33_3 = false
              SHX34_3 = nil
              SHX35_3 = nil
              SHX36_3 = false
              SHX12_3(SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3, SHX27_3, SHX28_3, SHX29_3, SHX30_3, SHX31_3, SHX32_3, SHX33_3, SHX34_3, SHX35_3, SHX36_3)
              SHX3_3 = 1.0
            end
            SHX8_3 = Wait
            SHX9_3 = 1
            SHX8_3(SHX9_3)
          end
        end
      end
      SHX25_2(SHX26_2)
    else
      SHX22_2 = getCoordsScene
      SHX23_2 = SHX19_2
      SHX22_2 = SHX22_2(SHX23_2)
      SHX20_2 = SHX22_2
      if nil ~= SHX20_2 then
        SHX22_2 = SHX20_2 - SHX17_2
        SHX22_2 = #SHX22_2
        distance = SHX22_2
        if SHX9_2 then
          if not SHX15_2 then
            SHX15_2 = 2.0
          end
        else
          SHX22_2 = distance
          if SHX22_2 < 30 then
            if SHX10_2 then
              if not SHX15_2 then
                SHX15_2 = 0.2
              end
            else
              SHX15_2 = 0.2
            end
          else
            SHX22_2 = distance
            if SHX22_2 > 30 then
              SHX22_2 = distance
              if SHX22_2 < 90 then
                if SHX10_2 then
                  if not SHX15_2 then
                    SHX15_2 = 0.2
                  end
                else
                  SHX15_2 = 0.3
                end
            end
            elseif SHX10_2 then
              if not SHX15_2 then
                SHX15_2 = 0.2
              end
            else
              SHX15_2 = 0.8
            end
          end
        end
        if SHX12_2 then
          SHX22_2 = HasStreamedTextureDictLoaded
          SHX23_2 = SHX12_2
          SHX22_2 = SHX22_2(SHX23_2)
          if not SHX22_2 then
            SHX22_2 = RequestStreamedTextureDict
            SHX23_2 = SHX12_2
            SHX24_2 = true
            SHX22_2(SHX23_2, SHX24_2)
            while true do
              SHX22_2 = HasStreamedTextureDictLoaded
              SHX23_2 = SHX12_2
              SHX22_2 = SHX22_2(SHX23_2)
              if SHX22_2 then
                break
              end
              SHX22_2 = Wait
              SHX23_2 = 1
              SHX22_2(SHX23_2)
            end
          end
          if SHX10_2 then
            SHX22_2 = DrawMarker
            SHX23_2 = SHX13_2
            SHX24_2 = SHX20_2.x
            SHX25_2 = SHX20_2.y
            SHX26_2 = SHX20_2.z
            SHX26_2 = SHX26_2 + 0.1
            SHX27_2 = 0.0
            SHX28_2 = 0.0
            SHX29_2 = 0.0
            SHX30_2 = 0.0
            SHX31_2 = 0.0
            SHX32_2 = 0.5
            SHX33_2 = SHX15_2
            SHX34_2 = SHX15_2
            SHX35_2 = SHX15_2
            SHX36_2 = 255
            SHX37_2 = 255
            SHX38_2 = 255
            SHX39_2 = 255
            SHX40_2 = false
            SHX41_2 = false
            SHX42_2 = 2
            SHX43_2 = true
            SHX44_2 = SHX12_2
            SHX45_2 = SHX12_2
            SHX46_2 = false
            SHX22_2(SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2, SHX44_2, SHX45_2, SHX46_2)
          else
            SHX22_2 = DrawMarker
            SHX23_2 = SHX13_2
            SHX24_2 = SHX20_2.x
            SHX25_2 = SHX20_2.y
            SHX26_2 = SHX20_2.z
            SHX26_2 = SHX26_2 + 1.0
            SHX27_2 = 0.0
            SHX28_2 = 0.0
            SHX29_2 = 0.0
            SHX30_2 = 0.0
            SHX31_2 = 0.0
            SHX32_2 = 105.0
            SHX33_2 = 0.5
            SHX34_2 = 0.5
            SHX35_2 = 0.5
            SHX36_2 = 255
            SHX37_2 = 255
            SHX38_2 = 255
            SHX39_2 = 255
            SHX40_2 = false
            SHX41_2 = false
            SHX42_2 = 2
            SHX43_2 = false
            SHX44_2 = SHX12_2
            SHX45_2 = SHX12_2
            SHX46_2 = false
            SHX22_2(SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2, SHX44_2, SHX45_2, SHX46_2)
          end
        elseif SHX10_2 then
          SHX22_2 = DrawMarker
          SHX23_2 = 9
          SHX24_2 = SHX20_2.x
          SHX25_2 = SHX20_2.y
          SHX26_2 = SHX20_2.z
          SHX26_2 = SHX26_2 + 0.1
          SHX27_2 = 0
          SHX28_2 = 0
          SHX29_2 = 0
          SHX30_2 = 0
          SHX31_2 = 0
          SHX32_2 = 0
          SHX33_2 = SHX15_2
          SHX34_2 = SHX15_2
          SHX35_2 = SHX15_2
          SHX36_2 = SHX14_2.r
          SHX37_2 = SHX14_2.g
          SHX38_2 = SHX14_2.b
          SHX39_2 = SHX14_2.a
          SHX40_2 = false
          SHX41_2 = false
          SHX42_2 = 2
          SHX43_2 = true
          SHX22_2(SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2)
        else
          if SHX9_2 then
            SHX18_2 = SHX18_2 + 0.25
            SHX22_2 = GetGameTimer
            SHX22_2 = SHX22_2()
            SHX22_2 = SHX22_2 / 1000.0
            SHX23_2 = math
            SHX23_2 = SHX23_2.sin
            SHX24_2 = SHX22_2 * 2
            SHX23_2 = SHX23_2(SHX24_2)
            SHX23_2 = SHX23_2 * 0.2
            SHX24_2 = GetGroundZFor_3dCoord
            SHX25_2 = SHX20_2.x
            SHX26_2 = SHX20_2.y
            SHX27_2 = SHX20_2.z
            SHX27_2 = SHX27_2 + 0.5
            SHX24_2, SHX25_2 = SHX24_2(SHX25_2, SHX26_2, SHX27_2)
            SHX26_2 = DrawMarker
            SHX27_2 = 1
            SHX28_2 = SHX20_2.x
            SHX29_2 = SHX20_2.y
            SHX30_2 = SHX25_2
            SHX31_2 = 0.0
            SHX32_2 = 0.0
            SHX33_2 = 0.0
            SHX34_2 = 0.0
            SHX35_2 = 0.0
            SHX36_2 = 0.0
            SHX37_2 = SHX15_2
            SHX38_2 = SHX15_2
            SHX39_2 = 0.2
            SHX40_2 = SHX14_2.r
            SHX41_2 = SHX14_2.g
            SHX42_2 = SHX14_2.b
            SHX43_2 = SHX14_2.a
            SHX44_2 = false
            SHX45_2 = true
            SHX46_2 = 2
            SHX47_2 = false
            SHX48_2 = nil
            SHX49_2 = nil
            SHX50_2 = false
            SHX26_2(SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2, SHX44_2, SHX45_2, SHX46_2, SHX47_2, SHX48_2, SHX49_2, SHX50_2)
            SHX26_2 = DrawMarker
            SHX27_2 = 20
            SHX28_2 = SHX20_2.x
            SHX29_2 = SHX20_2.y
            SHX30_2 = SHX25_2 + 0.5
            SHX30_2 = SHX30_2 + SHX23_2
            SHX31_2 = 0.0
            SHX32_2 = 0.0
            SHX33_2 = 0.0
            SHX34_2 = 180.0
            SHX35_2 = 0.0
            SHX36_2 = 0.0 + SHX18_2
            SHX37_2 = 0.5
            SHX38_2 = 0.5
            SHX39_2 = 0.5
            SHX40_2 = SHX14_2.r
            SHX41_2 = SHX14_2.g
            SHX42_2 = SHX14_2.b
            SHX43_2 = SHX14_2.a
            SHX43_2 = SHX43_2 + 10
            SHX44_2 = false
            SHX45_2 = true
            SHX46_2 = 2
            SHX47_2 = false
            SHX48_2 = nil
            SHX49_2 = nil
            SHX50_2 = false
            SHX26_2(SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2, SHX44_2, SHX45_2, SHX46_2, SHX47_2, SHX48_2, SHX49_2, SHX50_2)
          else
            SHX22_2 = DrawMarker
            SHX23_2 = SHX13_2
            SHX24_2 = SHX20_2.x
            SHX25_2 = SHX20_2.y
            SHX26_2 = SHX20_2.z
            SHX27_2 = 0
            SHX28_2 = 0
            SHX29_2 = 0
            SHX30_2 = 0
            SHX31_2 = 0
            SHX32_2 = 0
            SHX33_2 = SHX15_2
            SHX34_2 = SHX15_2
            SHX35_2 = SHX15_2
            SHX36_2 = SHX14_2.r
            SHX37_2 = SHX14_2.g
            SHX38_2 = SHX14_2.b
            SHX39_2 = SHX14_2.a
            SHX40_2 = false
            SHX41_2 = false
            SHX22_2(SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2)
          end
          if SHX8_2 then
            aimedTarget = nil
            isPed = false
            SHX22_2 = lib
            SHX22_2 = SHX22_2.getNearbyPlayers
            SHX23_2 = SHX20_2
            SHX24_2 = 2.0
            SHX22_2 = SHX22_2(SHX23_2, SHX24_2)
            SHX23_2 = #SHX22_2
            if SHX23_2 > 0 then
              SHX23_2 = SHX22_2[1]
              SHX24_2 = SHX23_2.coords
              SHX25_2 = 1.0
              aimedTarget = SHX22_2
              SHX26_2 = DrawMarker
              SHX27_2 = 3
              SHX28_2 = SHX24_2.x
              SHX29_2 = SHX24_2.y
              SHX30_2 = SHX24_2.z
              SHX30_2 = SHX30_2 + SHX25_2
              SHX31_2 = 0.0
              SHX32_2 = 0.0
              SHX33_2 = 0.0
              SHX34_2 = 180.0
              SHX35_2 = 0.0
              SHX36_2 = 0.0
              SHX37_2 = 0.5
              SHX38_2 = 0.5
              SHX39_2 = 0.5
              SHX40_2 = SHX8_2.r
              SHX41_2 = SHX8_2.g
              SHX42_2 = SHX8_2.b
              SHX43_2 = SHX8_2.a
              SHX44_2 = false
              SHX45_2 = true
              SHX46_2 = 2
              SHX47_2 = false
              SHX48_2 = nil
              SHX49_2 = nil
              SHX50_2 = false
              SHX26_2(SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2, SHX44_2, SHX45_2, SHX46_2, SHX47_2, SHX48_2, SHX49_2, SHX50_2)
            end
            SHX23_2 = #SHX22_2
            if 0 == SHX23_2 then
              SHX23_2 = lib
              SHX23_2 = SHX23_2.getNearbyPeds
              SHX24_2 = SHX20_2
              SHX25_2 = 2.0
              SHX23_2, SHX24_2 = SHX23_2(SHX24_2, SHX25_2)
              SHX25_2 = #SHX23_2
              if SHX25_2 > 0 then
                SHX25_2 = SHX23_2[1]
                SHX26_2 = SHX25_2.coords
                SHX27_2 = 1.0
                aimedTarget = SHX23_2
                isPed = true
                SHX28_2 = DrawMarker
                SHX29_2 = 3
                SHX30_2 = SHX26_2.x
                SHX31_2 = SHX26_2.y
                SHX32_2 = SHX26_2.z
                SHX32_2 = SHX32_2 + SHX27_2
                SHX33_2 = 0.0
                SHX34_2 = 0.0
                SHX35_2 = 0.0
                SHX36_2 = 180.0
                SHX37_2 = 0.0
                SHX38_2 = 0.0
                SHX39_2 = 0.5
                SHX40_2 = 0.5
                SHX41_2 = 0.5
                SHX42_2 = SHX8_2.r
                SHX43_2 = SHX8_2.g
                SHX44_2 = SHX8_2.b
                SHX45_2 = SHX8_2.a
                SHX46_2 = false
                SHX47_2 = true
                SHX48_2 = 2
                SHX49_2 = false
                SHX50_2 = nil
                SHX51_2 = nil
                SHX52_2 = false
                SHX28_2(SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2, SHX35_2, SHX36_2, SHX37_2, SHX38_2, SHX39_2, SHX40_2, SHX41_2, SHX42_2, SHX43_2, SHX44_2, SHX45_2, SHX46_2, SHX47_2, SHX48_2, SHX49_2, SHX50_2, SHX51_2, SHX52_2)
              end
            end
          end
        end
      end
    end
    SHX22_2 = IsControlJustReleased
    SHX23_2 = 0
    SHX24_2 = 38
    SHX22_2 = SHX22_2(SHX23_2, SHX24_2)
    if not SHX22_2 then
      SHX22_2 = IsControlJustReleased
      SHX23_2 = 0
      SHX24_2 = 176
      SHX22_2 = SHX22_2(SHX23_2, SHX24_2)
      if not SHX22_2 then
        goto SHX_LABEL_584
      end
    end
    SHX22_2 = PZFX
    SHX22_2.Aiming = false
    SHX22_2 = SetTimeout
    SHX23_2 = Config
    SHX23_2 = SHX23_2.AntiSpamTime
    function SHX24_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3
      SHX0_3 = exports
      SHX0_3 = SHX0_3.pzfx
      SHX1_3 = SHX0_3
      SHX0_3 = SHX0_3.SetIsCasting
      SHX2_3 = false
      SHX0_3(SHX1_3, SHX2_3)
    end
    SHX22_2(SHX23_2, SHX24_2)
    if SHX8_2 then
      SHX22_2 = {}
      SHX22_2.coords = SHX20_2
      SHX23_2 = aimedTarget
      SHX22_2.target = SHX23_2
      SHX23_2 = isPed
      SHX22_2.isPed = SHX23_2
      return SHX22_2
    else
      return SHX20_2
      goto SHX_LABEL_603
      -- [FIX IF ERROR] Move ::SHX_LABEL_584:: outside nested blocks until all 'goto SHX_LABEL_584' can see it
      ::SHX_LABEL_584::
      SHX22_2 = IsControlJustReleased
      SHX23_2 = 0
      SHX24_2 = 73
      SHX22_2 = SHX22_2(SHX23_2, SHX24_2)
      if not SHX22_2 then
        SHX22_2 = IsControlJustReleased
        SHX23_2 = 0
        SHX24_2 = 177
        SHX22_2 = SHX22_2(SHX23_2, SHX24_2)
        if not SHX22_2 then
          goto SHX_LABEL_603
        end
      end
      SHX22_2 = SetTimeout
      SHX23_2 = Config
      SHX23_2 = SHX23_2.AntiSpamTime
      function SHX24_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3, SHX2_3
        SHX0_3 = exports
        SHX0_3 = SHX0_3.pzfx
        SHX1_3 = SHX0_3
        SHX0_3 = SHX0_3.SetIsCasting
        SHX2_3 = false
        SHX0_3(SHX1_3, SHX2_3)
      end
      SHX22_2(SHX23_2, SHX24_2)
      SHX22_2 = PZFX
      SHX22_2.Aiming = false
    end
    -- [FIX IF ERROR] Move ::SHX_LABEL_603:: outside nested blocks until all 'goto SHX_LABEL_603' can see it
    ::SHX_LABEL_603::
  end
end
SHX0_1.GetCoordsBall = SHX1_1
function SHX0_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX2_2 = GetEntityCoords
  SHX3_2 = SHX0_2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = GetEntityHeading
  SHX4_2 = SHX0_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = math
  SHX4_2 = SHX4_2.rad
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = vector3
  SHX6_2 = math
  SHX6_2 = SHX6_2.sin
  SHX7_2 = SHX4_2
  SHX6_2 = SHX6_2(SHX7_2)
  SHX6_2 = -SHX6_2
  SHX7_2 = math
  SHX7_2 = SHX7_2.cos
  SHX8_2 = SHX4_2
  SHX7_2 = SHX7_2(SHX8_2)
  SHX8_2 = 0.0
  SHX5_2 = SHX5_2(SHX6_2, SHX7_2, SHX8_2)
  SHX6_2 = SHX5_2 * SHX1_2
  SHX6_2 = SHX2_2 + SHX6_2
  return SHX6_2
end
getCoordsInFrontOfPlayer = SHX0_1
function SHX0_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX1_2 = math
  SHX1_2 = SHX1_2.rad
  SHX2_2 = SHX0_2.z
  SHX1_2 = SHX1_2(SHX2_2)
  SHX2_2 = math
  SHX2_2 = SHX2_2.rad
  SHX3_2 = SHX0_2.x
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = math
  SHX3_2 = SHX3_2.abs
  SHX4_2 = math
  SHX4_2 = SHX4_2.cos
  SHX5_2 = SHX2_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX4_2(SHX5_2)
  SHX3_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  SHX4_2 = vector3
  SHX5_2 = math
  SHX5_2 = SHX5_2.sin
  SHX6_2 = SHX1_2
  SHX5_2 = SHX5_2(SHX6_2)
  SHX5_2 = -SHX5_2
  SHX5_2 = SHX5_2 * SHX3_2
  SHX6_2 = math
  SHX6_2 = SHX6_2.cos
  SHX7_2 = SHX1_2
  SHX6_2 = SHX6_2(SHX7_2)
  SHX6_2 = SHX6_2 * SHX3_2
  SHX7_2 = math
  SHX7_2 = SHX7_2.sin
  SHX8_2 = SHX2_2
  SHX7_2, SHX8_2 = SHX7_2(SHX8_2)
  return SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2)
end
getDirectionFromRotation = SHX0_1
function SHX0_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2
  SHX2_2 = GetGameplayCamRot
  SHX3_2 = 2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = getDirectionFromRotation
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = SHX3_2 * SHX1_2
  SHX4_2 = SHX0_2 + SHX4_2
  return SHX4_2
end
calculateEndCoords = SHX0_1
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2
  SHX5_2 = normalizeVector
  SHX6_2 = SHX1_2 - SHX0_2
  SHX5_2 = SHX5_2(SHX6_2)
  SHX6_2 = SHX0_2
  while true do
    SHX7_2 = PZFX
    SHX7_2 = SHX7_2.Aiming
    if not SHX7_2 then
      break
    end
    SHX7_2 = DrawMarker
    SHX8_2 = 22
    SHX9_2 = SHX6_2.x
    SHX10_2 = SHX6_2.y
    SHX11_2 = SHX6_2.z
    SHX11_2 = SHX11_2 - 0.5
    SHX12_2 = 0.0
    SHX13_2 = 0.0
    SHX14_2 = 0.0
    SHX15_2 = -90.0
    SHX16_2 = 90.0
    SHX17_2 = 90.0
    SHX18_2 = SHX4_2.x
    SHX19_2 = SHX4_2.y
    SHX20_2 = SHX4_2.z
    SHX21_2 = 0
    SHX22_2 = 255
    SHX23_2 = 0
    SHX24_2 = 200
    SHX25_2 = false
    SHX26_2 = true
    SHX27_2 = 2
    SHX28_2 = nil
    SHX29_2 = nil
    SHX30_2 = false
    SHX7_2(SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2)
    SHX7_2 = SHX5_2 * SHX2_2
    SHX6_2 = SHX6_2 + SHX7_2
    SHX7_2 = Wait
    SHX8_2 = 1
    SHX7_2(SHX8_2)
  end
end
drawArrowsBetweenPoints = SHX0_1
function SHX0_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2
  SHX1_2 = math
  SHX1_2 = SHX1_2.deg
  SHX2_2 = math
  SHX2_2 = SHX2_2.atan2
  SHX3_2 = SHX0_2.y
  SHX4_2 = SHX0_2.x
  SHX2_2, SHX3_2, SHX4_2 = SHX2_2(SHX3_2, SHX4_2)
  return SHX1_2(SHX2_2, SHX3_2, SHX4_2)
end
getRotationFromDirection = SHX0_1
function SHX0_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX1_2 = math
  SHX1_2 = SHX1_2.sqrt
  SHX2_2 = SHX0_2.x
  SHX2_2 = SHX2_2 ^ 2
  SHX3_2 = SHX0_2.y
  SHX3_2 = SHX3_2 ^ 2
  SHX2_2 = SHX2_2 + SHX3_2
  SHX3_2 = SHX0_2.z
  SHX3_2 = SHX3_2 ^ 2
  SHX2_2 = SHX2_2 + SHX3_2
  SHX1_2 = SHX1_2(SHX2_2)
  if 0 == SHX1_2 then
    SHX2_2 = vector3
    SHX3_2 = 0
    SHX4_2 = 0
    SHX5_2 = 0
    return SHX2_2(SHX3_2, SHX4_2, SHX5_2)
  end
  SHX2_2 = SHX0_2 / SHX1_2
  return SHX2_2
end
normalizeVector = SHX0_1
function SHX0_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX1_2 = GetGameplayCamCoord
  SHX1_2 = SHX1_2()
  SHX2_2 = GetShapeTestResult
  SHX3_2 = _ENV
  SHX4_2 = "StartExpensiveSynchronousShapeTestLosProbe"
  SHX3_2 = SHX3_2[SHX4_2]
  SHX4_2 = SHX1_2
  SHX5_2 = getCoordsFromCam
  SHX6_2 = SHX0_2
  SHX7_2 = SHX1_2
  SHX5_2 = SHX5_2(SHX6_2, SHX7_2)
  SHX6_2 = -1
  SHX7_2 = PlayerPedId
  SHX7_2 = SHX7_2()
  SHX8_2 = 4
  SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2 = SHX2_2(SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  return SHX4_2
end
getCoordsScene = SHX0_1
function SHX0_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2
  SHX2_2 = GetGameplayCamRot
  SHX2_2 = SHX2_2()
  SHX3_2 = vector3
  SHX4_2 = math
  SHX4_2 = SHX4_2.pi
  SHX4_2 = SHX4_2 / 180
  SHX5_2 = SHX2_2.x
  SHX4_2 = SHX4_2 * SHX5_2
  SHX5_2 = math
  SHX5_2 = SHX5_2.pi
  SHX5_2 = SHX5_2 / 180
  SHX6_2 = SHX2_2.y
  SHX5_2 = SHX5_2 * SHX6_2
  SHX6_2 = math
  SHX6_2 = SHX6_2.pi
  SHX6_2 = SHX6_2 / 180
  SHX7_2 = SHX2_2.z
  SHX6_2 = SHX6_2 * SHX7_2
  SHX3_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2)
  SHX4_2 = vector3
  SHX5_2 = math
  SHX5_2 = SHX5_2.sin
  SHX6_2 = SHX3_2[3]
  SHX5_2 = SHX5_2(SHX6_2)
  SHX5_2 = -SHX5_2
  SHX6_2 = math
  SHX6_2 = SHX6_2.abs
  SHX7_2 = math
  SHX7_2 = SHX7_2.cos
  SHX8_2 = SHX3_2[1]
  SHX7_2, SHX8_2, SHX9_2 = SHX7_2(SHX8_2)
  SHX6_2 = SHX6_2(SHX7_2, SHX8_2, SHX9_2)
  SHX5_2 = SHX5_2 * SHX6_2
  SHX6_2 = math
  SHX6_2 = SHX6_2.cos
  SHX7_2 = SHX3_2[3]
  SHX6_2 = SHX6_2(SHX7_2)
  SHX7_2 = math
  SHX7_2 = SHX7_2.abs
  SHX8_2 = math
  SHX8_2 = SHX8_2.cos
  SHX9_2 = SHX3_2[1]
  SHX8_2, SHX9_2 = SHX8_2(SHX9_2)
  SHX7_2 = SHX7_2(SHX8_2, SHX9_2)
  SHX6_2 = SHX6_2 * SHX7_2
  SHX7_2 = math
  SHX7_2 = SHX7_2.sin
  SHX8_2 = SHX3_2[1]
  SHX7_2, SHX8_2, SHX9_2 = SHX7_2(SHX8_2)
  SHX4_2 = SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2)
  SHX5_2 = vector3
  SHX6_2 = SHX1_2[1]
  SHX7_2 = SHX4_2[1]
  SHX7_2 = SHX7_2 * SHX0_2
  SHX6_2 = SHX6_2 + SHX7_2
  SHX7_2 = SHX1_2[2]
  SHX8_2 = SHX4_2[2]
  SHX8_2 = SHX8_2 * SHX0_2
  SHX7_2 = SHX7_2 + SHX8_2
  SHX8_2 = SHX1_2[3]
  SHX9_2 = SHX4_2[3]
  SHX9_2 = SHX9_2 * SHX0_2
  SHX8_2 = SHX8_2 + SHX9_2
  return SHX5_2(SHX6_2, SHX7_2, SHX8_2)
end
getCoordsFromCam = SHX0_1
function SHX0_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2
  while true do
    SHX1_2 = HasAnimDictLoaded
    SHX2_2 = SHX0_2
    SHX1_2 = SHX1_2(SHX2_2)
    if SHX1_2 then
      break
    end
    SHX1_2 = RequestAnimDict
    SHX2_2 = SHX0_2
    SHX1_2(SHX2_2)
    SHX1_2 = Wait
    SHX2_2 = 10
    SHX1_2(SHX2_2)
  end
end
LoadAnimDict = SHX0_1
function SHX0_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2
  SHX1_2 = GetHashKey
  SHX2_2 = SHX0_2
  SHX1_2 = SHX1_2(SHX2_2)
  SHX2_2 = IsModelValid
  SHX3_2 = SHX1_2
  SHX2_2 = SHX2_2(SHX3_2)
  if not SHX2_2 then
    SHX2_2 = print
    SHX3_2 = "Invalid model: "
    SHX4_2 = SHX0_2
    SHX3_2 = SHX3_2 .. SHX4_2
    SHX2_2(SHX3_2)
    return
  end
  SHX2_2 = RequestModel
  SHX3_2 = SHX1_2
  SHX2_2(SHX3_2)
  while true do
    SHX2_2 = HasModelLoaded
    SHX3_2 = SHX1_2
    SHX2_2 = SHX2_2(SHX3_2)
    if SHX2_2 then
      break
    end
    SHX2_2 = Wait
    SHX3_2 = 10
    SHX2_2(SHX3_2)
  end
end
LoadPropDict = SHX0_1
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:aura"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2
  SHX3_2 = HasNamedPtfxAssetLoaded
  SHX4_2 = SHX2_2.dict
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    SHX3_2 = RequestNamedPtfxAsset
    SHX4_2 = SHX2_2.dict
    SHX3_2(SHX4_2)
    while true do
      SHX3_2 = HasNamedPtfxAssetLoaded
      SHX4_2 = SHX2_2.dict
      SHX3_2 = SHX3_2(SHX4_2)
      if SHX3_2 then
        break
      end
      SHX3_2 = Wait
      SHX4_2 = 10
      SHX3_2(SHX4_2)
    end
  end
  SHX3_2 = nil
  if SHX1_2 then
    SHX0_2 = SHX1_2
  end
  SHX4_2 = SHX2_2.isPed
  if SHX4_2 then
    SHX4_2 = NetToPed
    SHX5_2 = SHX0_2
    SHX4_2 = SHX4_2(SHX5_2)
    SHX3_2 = SHX4_2
  else
    SHX4_2 = GetPlayerPed
    SHX5_2 = GetPlayerFromServerId
    SHX6_2 = SHX0_2
    SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2 = SHX5_2(SHX6_2)
    SHX4_2 = SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2)
    SHX3_2 = SHX4_2
  end
  SHX4_2 = SHX2_2.numParticelle
  if not SHX4_2 then
    SHX4_2 = 5
  end
  SHX5_2 = SHX2_2.raggio
  if not SHX5_2 then
    SHX5_2 = 1.01
  end
  SHX6_2 = {}
  SHX7_2 = 1
  SHX8_2 = SHX4_2
  SHX9_2 = 1
  for SHX10_2 = SHX7_2, SHX8_2, SHX9_2 do
    SHX11_2 = math
    SHX11_2 = SHX11_2.random
    SHX11_2 = SHX11_2()
    SHX11_2 = SHX11_2 * 2
    SHX12_2 = math
    SHX12_2 = SHX12_2.pi
    SHX11_2 = SHX11_2 * SHX12_2
    SHX12_2 = math
    SHX12_2 = SHX12_2.acos
    SHX13_2 = math
    SHX13_2 = SHX13_2.random
    SHX13_2 = SHX13_2()
    SHX13_2 = SHX13_2 * 2
    SHX13_2 = SHX13_2 - 1
    SHX12_2 = SHX12_2(SHX13_2)
    SHX13_2 = PZFX
    SHX13_2 = SHX13_2.Effects
    SHX13_2 = SHX13_2.Utils
    SHX13_2 = SHX13_2.SfericheACartesiane
    SHX14_2 = SHX5_2
    SHX15_2 = SHX11_2
    SHX16_2 = SHX12_2
    SHX13_2, SHX14_2, SHX15_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2)
    SHX16_2 = UseParticleFxAsset
    SHX17_2 = SHX2_2.dict
    SHX16_2(SHX17_2)
    SHX16_2 = StartParticleFxLoopedOnEntity
    SHX17_2 = SHX2_2.particle
    SHX18_2 = SHX3_2
    SHX19_2 = SHX13_2
    SHX20_2 = SHX14_2
    SHX21_2 = SHX15_2
    SHX22_2 = 0.0
    SHX23_2 = 0.0
    SHX24_2 = 0.0
    SHX25_2 = SHX2_2.size
    SHX26_2 = false
    SHX27_2 = false
    SHX28_2 = false
    SHX16_2 = SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2)
    SHX17_2 = SHX2_2.rgb
    if SHX17_2 then
      SHX17_2 = SetParticleFxLoopedColour
      SHX18_2 = SHX16_2
      SHX19_2 = SHX2_2.rgb
      SHX19_2 = SHX19_2.r
      SHX20_2 = SHX2_2.rgb
      SHX20_2 = SHX20_2.g
      SHX21_2 = SHX2_2.rgb
      SHX21_2 = SHX21_2.b
      SHX22_2 = 0
      SHX17_2(SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    end
    SHX17_2 = SetParticleFxLoopedAlpha
    SHX18_2 = SHX16_2
    SHX19_2 = SHX2_2.alpha
    SHX17_2(SHX18_2, SHX19_2)
    SHX17_2 = table
    SHX17_2 = SHX17_2.insert
    SHX18_2 = SHX6_2
    SHX19_2 = SHX16_2
    SHX17_2(SHX18_2, SHX19_2)
    SHX17_2 = Wait
    SHX18_2 = 1
    SHX17_2(SHX18_2)
  end
  SHX7_2 = SetTimeout
  SHX8_2 = SHX2_2.duration
  function SHX9_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3
    SHX0_3 = pairs
    SHX1_3 = SHX6_2
    SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
    for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
      SHX6_3 = StopParticleFxLooped
      SHX7_3 = SHX5_3
      SHX8_3 = 0
      SHX6_3(SHX7_3, SHX8_3)
      SHX6_3 = RemoveParticleFx
      SHX7_3 = SHX5_3
      SHX8_3 = true
      SHX6_3(SHX7_3, SHX8_3)
    end
  end
  SHX7_2(SHX8_2, SHX9_2)
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:circle"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2
  SHX3_2 = HasNamedPtfxAssetLoaded
  SHX4_2 = SHX2_2.dict
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    SHX3_2 = RequestNamedPtfxAsset
    SHX4_2 = SHX2_2.dict
    SHX3_2(SHX4_2)
    while true do
      SHX3_2 = HasNamedPtfxAssetLoaded
      SHX4_2 = SHX2_2.dict
      SHX3_2 = SHX3_2(SHX4_2)
      if SHX3_2 then
        break
      end
      SHX3_2 = Wait
      SHX4_2 = 10
      SHX3_2(SHX4_2)
    end
  end
  SHX3_2 = nil
  if SHX1_2 then
    SHX0_2 = SHX1_2
  end
  SHX4_2 = SHX2_2.isPed
  if SHX4_2 then
    SHX4_2 = NetToPed
    SHX5_2 = SHX0_2
    SHX4_2 = SHX4_2(SHX5_2)
    SHX3_2 = SHX4_2
  else
    SHX4_2 = GetPlayerPed
    SHX5_2 = GetPlayerFromServerId
    SHX6_2 = SHX0_2
    SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2 = SHX5_2(SHX6_2)
    SHX4_2 = SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2)
    SHX3_2 = SHX4_2
  end
  SHX4_2 = SHX2_2.numParticelle
  if not SHX4_2 then
    SHX4_2 = 50
  end
  SHX5_2 = SHX2_2.raggio
  if not SHX5_2 then
    SHX5_2 = 1.01
  end
  SHX6_2 = {}
  SHX7_2 = SHX2_2.coords
  if not SHX7_2 then
    SHX7_2 = GetEntityCoords
    SHX8_2 = SHX3_2
    SHX7_2 = SHX7_2(SHX8_2)
  end
  SHX8_2 = SHX2_2.toGround
  if SHX8_2 then
    SHX8_2 = GetGroundZFor_3dCoord
    SHX9_2 = SHX7_2.x
    SHX10_2 = SHX7_2.y
    SHX11_2 = SHX7_2.z
    SHX11_2 = SHX11_2 + 0.5
    SHX8_2, SHX9_2 = SHX8_2(SHX9_2, SHX10_2, SHX11_2)
    SHX10_2 = vector3
    SHX11_2 = SHX7_2.x
    SHX12_2 = SHX7_2.y
    SHX13_2 = SHX9_2
    SHX10_2 = SHX10_2(SHX11_2, SHX12_2, SHX13_2)
    SHX7_2 = SHX10_2
  end
  SHX8_2 = nil
  SHX9_2 = SHX2_2.isCupola
  if SHX9_2 then
    SHX9_2 = SHX2_2.rings
    if not SHX9_2 then
      SHX9_2 = 10
    end
    SHX10_2 = SHX2_2.segments
    if not SHX10_2 then
      SHX10_2 = 10
    end
    SHX11_2 = SHX2_2.centerX
    if not SHX11_2 then
      SHX11_2 = SHX7_2.x
    end
    SHX12_2 = SHX2_2.centerY
    if not SHX12_2 then
      SHX12_2 = SHX7_2.y
    end
    SHX13_2 = SHX2_2.centerZ
    if not SHX13_2 then
      SHX13_2 = SHX7_2.z
    end
    SHX14_2 = CreateDome
    SHX15_2 = SHX5_2
    SHX16_2 = SHX9_2
    SHX17_2 = SHX10_2
    SHX18_2 = SHX11_2
    SHX19_2 = SHX12_2
    SHX20_2 = SHX13_2
    SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
    SHX8_2 = SHX14_2
    SHX4_2 = #SHX8_2
  else
    SHX9_2 = CreateCircle
    SHX10_2 = SHX5_2
    SHX11_2 = SHX4_2
    SHX12_2 = SHX7_2.x
    SHX13_2 = SHX7_2.y
    SHX14_2 = SHX7_2.z
    SHX9_2 = SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2)
    SHX8_2 = SHX9_2
  end
  SHX9_2 = 1
  SHX10_2 = SHX4_2
  SHX11_2 = 1
  for SHX12_2 = SHX9_2, SHX10_2, SHX11_2 do
    SHX13_2 = SHX8_2[SHX12_2]
    SHX13_2 = SHX13_2.x
    SHX14_2 = SHX8_2[SHX12_2]
    SHX14_2 = SHX14_2.y
    SHX15_2 = SHX8_2[SHX12_2]
    SHX15_2 = SHX15_2.z
    SHX16_2 = UseParticleFxAssetNextCall
    SHX17_2 = SHX2_2.dict
    SHX16_2(SHX17_2)
    SHX16_2 = StartParticleFxLoopedAtCoord
    SHX17_2 = SHX2_2.particle
    SHX18_2 = SHX13_2
    SHX19_2 = SHX14_2
    SHX20_2 = SHX15_2
    SHX21_2 = 0.0
    SHX22_2 = 0.0
    SHX23_2 = 0.0
    SHX24_2 = SHX2_2.size
    SHX25_2 = false
    SHX26_2 = false
    SHX27_2 = false
    SHX16_2 = SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2)
    SHX17_2 = SHX2_2.rgb
    if SHX17_2 then
      SHX17_2 = SetParticleFxLoopedColour
      SHX18_2 = SHX16_2
      SHX19_2 = SHX2_2.rgb
      SHX19_2 = SHX19_2.r
      SHX20_2 = SHX2_2.rgb
      SHX20_2 = SHX20_2.g
      SHX21_2 = SHX2_2.rgb
      SHX21_2 = SHX21_2.b
      SHX22_2 = 0
      SHX17_2(SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    end
    SHX17_2 = SetParticleFxLoopedAlpha
    SHX18_2 = SHX16_2
    SHX19_2 = SHX2_2.alpha
    SHX17_2(SHX18_2, SHX19_2)
    SHX17_2 = table
    SHX17_2 = SHX17_2.insert
    SHX18_2 = SHX6_2
    SHX19_2 = SHX16_2
    SHX17_2(SHX18_2, SHX19_2)
    SHX17_2 = Wait
    SHX18_2 = SHX2_2.delay
    SHX17_2(SHX18_2)
    SHX17_2 = SHX2_2.deleteAfter
    if SHX17_2 then
      SHX17_2 = SetTimeout
      SHX18_2 = SHX2_2.deleteAfter
      function SHX19_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3, SHX2_3
        SHX0_3 = StopParticleFxLooped
        SHX1_3 = SHX16_2
        SHX2_3 = 0
        SHX0_3(SHX1_3, SHX2_3)
        SHX0_3 = RemoveParticleFx
        SHX1_3 = SHX16_2
        SHX2_3 = true
        SHX0_3(SHX1_3, SHX2_3)
      end
      SHX17_2(SHX18_2, SHX19_2)
    end
  end
  SHX9_2 = SHX2_2.duration
  if SHX9_2 then
    SHX9_2 = SetTimeout
    SHX10_2 = SHX2_2.duration
    function SHX11_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3
      SHX0_3 = pairs
      SHX1_3 = SHX6_2
      SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
      for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
        SHX6_3 = StopParticleFxLooped
        SHX7_3 = SHX5_3
        SHX8_3 = 0
        SHX6_3(SHX7_3, SHX8_3)
        SHX6_3 = RemoveParticleFx
        SHX7_3 = SHX5_3
        SHX8_3 = true
        SHX6_3(SHX7_3, SHX8_3)
      end
    end
    SHX9_2(SHX10_2, SHX11_2)
  end
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:spring"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2
  SHX3_2 = HasNamedPtfxAssetLoaded
  SHX4_2 = SHX2_2.dict
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    SHX3_2 = RequestNamedPtfxAsset
    SHX4_2 = SHX2_2.dict
    SHX3_2(SHX4_2)
    while true do
      SHX3_2 = HasNamedPtfxAssetLoaded
      SHX4_2 = SHX2_2.dict
      SHX3_2 = SHX3_2(SHX4_2)
      if SHX3_2 then
        break
      end
      SHX3_2 = Wait
      SHX4_2 = 10
      SHX3_2(SHX4_2)
    end
  end
  SHX3_2 = nil
  if SHX1_2 then
    SHX0_2 = SHX1_2
  end
  SHX4_2 = SHX2_2.isPed
  if SHX4_2 then
    SHX4_2 = NetToPed
    SHX5_2 = SHX0_2
    SHX4_2 = SHX4_2(SHX5_2)
    SHX3_2 = SHX4_2
  else
    SHX4_2 = GetPlayerPed
    SHX5_2 = GetPlayerFromServerId
    SHX6_2 = SHX0_2
    SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2 = SHX5_2(SHX6_2)
    SHX4_2 = SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2)
    SHX3_2 = SHX4_2
  end
  SHX4_2 = SHX2_2.numTurns
  if not SHX4_2 then
    SHX4_2 = 5
  end
  SHX5_2 = SHX2_2.numPointsPerTurn
  if not SHX5_2 then
    SHX5_2 = 50
  end
  SHX6_2 = SHX2_2.raggio
  if not SHX6_2 then
    SHX6_2 = 1.01
  end
  SHX7_2 = {}
  SHX8_2 = GetEntityCoords
  SHX9_2 = SHX3_2
  SHX8_2 = SHX8_2(SHX9_2)
  SHX9_2 = SHX2_2.onCoords
  if SHX9_2 then
    SHX8_2 = SHX2_2.coords
  end
  SHX9_2 = SHX2_2.toGround
  if SHX9_2 then
    SHX9_2 = GetGroundZFor_3dCoord
    SHX10_2 = SHX8_2.x
    SHX11_2 = SHX8_2.y
    SHX12_2 = SHX8_2.z
    SHX12_2 = SHX12_2 + 0.5
    SHX9_2, SHX10_2 = SHX9_2(SHX10_2, SHX11_2, SHX12_2)
    SHX11_2 = vector3
    SHX12_2 = SHX8_2.x
    SHX13_2 = SHX8_2.y
    SHX14_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2, SHX13_2, SHX14_2)
    SHX8_2 = SHX11_2
  end
  SHX9_2 = CreateSpring
  SHX10_2 = SHX6_2
  SHX11_2 = SHX4_2
  SHX12_2 = SHX2_2.height
  SHX13_2 = SHX5_2
  SHX14_2 = SHX8_2.x
  SHX15_2 = SHX8_2.y
  SHX16_2 = SHX8_2.z
  SHX9_2 = SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2)
  SHX10_2 = 1
  SHX11_2 = #SHX9_2
  SHX12_2 = 1
  for SHX13_2 = SHX10_2, SHX11_2, SHX12_2 do
    SHX14_2 = SHX9_2[SHX13_2]
    SHX14_2 = SHX14_2.x
    SHX15_2 = SHX9_2[SHX13_2]
    SHX15_2 = SHX15_2.y
    SHX16_2 = SHX9_2[SHX13_2]
    SHX16_2 = SHX16_2.z
    SHX17_2 = UseParticleFxAsset
    SHX18_2 = SHX2_2.dict
    SHX17_2(SHX18_2)
    SHX17_2 = StartParticleFxLoopedAtCoord
    SHX18_2 = SHX2_2.particle
    SHX19_2 = SHX14_2
    SHX20_2 = SHX15_2
    SHX21_2 = SHX16_2
    SHX22_2 = 0.0
    SHX23_2 = 0.0
    SHX24_2 = 0.0
    SHX25_2 = SHX2_2.size
    SHX26_2 = false
    SHX27_2 = false
    SHX28_2 = false
    SHX17_2 = SHX17_2(SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2)
    SHX18_2 = SHX2_2.rgb
    if SHX18_2 then
      SHX18_2 = SetParticleFxLoopedColour
      SHX19_2 = SHX17_2
      SHX20_2 = SHX2_2.rgb
      SHX20_2 = SHX20_2.r
      SHX21_2 = SHX2_2.rgb
      SHX21_2 = SHX21_2.g
      SHX22_2 = SHX2_2.rgb
      SHX22_2 = SHX22_2.b
      SHX23_2 = 0
      SHX18_2(SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2)
    end
    SHX18_2 = SetParticleFxLoopedAlpha
    SHX19_2 = SHX17_2
    SHX20_2 = SHX2_2.alpha
    SHX18_2(SHX19_2, SHX20_2)
    SHX18_2 = table
    SHX18_2 = SHX18_2.insert
    SHX19_2 = SHX7_2
    SHX20_2 = SHX17_2
    SHX18_2(SHX19_2, SHX20_2)
    SHX18_2 = Wait
    SHX19_2 = SHX2_2.delay
    SHX18_2(SHX19_2)
    SHX18_2 = SHX2_2.deleteAfter
    if SHX18_2 then
      SHX18_2 = SetTimeout
      SHX19_2 = SHX2_2.deleteAfter
      function SHX20_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3, SHX2_3
        SHX0_3 = StopParticleFxLooped
        SHX1_3 = SHX17_2
        SHX2_3 = 0
        SHX0_3(SHX1_3, SHX2_3)
        SHX0_3 = RemoveParticleFx
        SHX1_3 = SHX17_2
        SHX2_3 = true
        SHX0_3(SHX1_3, SHX2_3)
      end
      SHX18_2(SHX19_2, SHX20_2)
    end
  end
  SHX10_2 = SetTimeout
  SHX11_2 = SHX2_2.duration
  function SHX12_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3
    SHX0_3 = pairs
    SHX1_3 = SHX7_2
    SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
    for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
      SHX6_3 = StopParticleFxLooped
      SHX7_3 = SHX5_3
      SHX8_3 = 0
      SHX6_3(SHX7_3, SHX8_3)
      SHX6_3 = RemoveParticleFx
      SHX7_3 = SHX5_3
      SHX8_3 = true
      SHX6_3(SHX7_3, SHX8_3)
    end
  end
  SHX10_2(SHX11_2, SHX12_2)
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:cross"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2
  SHX3_2 = HasNamedPtfxAssetLoaded
  SHX4_2 = SHX2_2.dict
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    SHX3_2 = RequestNamedPtfxAsset
    SHX4_2 = SHX2_2.dict
    SHX3_2(SHX4_2)
    while true do
      SHX3_2 = HasNamedPtfxAssetLoaded
      SHX4_2 = SHX2_2.dict
      SHX3_2 = SHX3_2(SHX4_2)
      if SHX3_2 then
        break
      end
      SHX3_2 = Wait
      SHX4_2 = 10
      SHX3_2(SHX4_2)
    end
  end
  SHX3_2 = nil
  if SHX1_2 then
    SHX0_2 = SHX1_2
  end
  SHX4_2 = SHX2_2.isPed
  if SHX4_2 then
    SHX4_2 = NetToPed
    SHX5_2 = SHX0_2
    SHX4_2 = SHX4_2(SHX5_2)
    SHX3_2 = SHX4_2
  else
    SHX4_2 = GetPlayerPed
    SHX5_2 = GetPlayerFromServerId
    SHX6_2 = SHX0_2
    SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2 = SHX5_2(SHX6_2)
    SHX4_2 = SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2)
    SHX3_2 = SHX4_2
  end
  SHX4_2 = SHX2_2.numParticelle
  if not SHX4_2 then
    SHX4_2 = 50
  end
  SHX5_2 = SHX2_2.raggio
  if not SHX5_2 then
    SHX5_2 = 1.01
  end
  SHX6_2 = {}
  SHX7_2 = GetEntityCoords
  SHX8_2 = SHX3_2
  SHX7_2 = SHX7_2(SHX8_2)
  SHX8_2 = SHX2_2.toGround
  if SHX8_2 then
    SHX8_2 = GetGroundZFor_3dCoord
    SHX9_2 = SHX7_2.x
    SHX10_2 = SHX7_2.y
    SHX11_2 = SHX7_2.z
    SHX11_2 = SHX11_2 + 0.5
    SHX8_2, SHX9_2 = SHX8_2(SHX9_2, SHX10_2, SHX11_2)
    SHX10_2 = vector3
    SHX11_2 = SHX7_2.x
    SHX12_2 = SHX7_2.y
    SHX13_2 = SHX9_2
    SHX10_2 = SHX10_2(SHX11_2, SHX12_2, SHX13_2)
    SHX7_2 = SHX10_2
  end
  SHX8_2 = CreateCross
  SHX9_2 = SHX5_2
  SHX10_2 = SHX4_2
  SHX11_2 = SHX7_2.x
  SHX12_2 = SHX7_2.y
  SHX13_2 = SHX7_2.z
  SHX8_2 = SHX8_2(SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2)
  SHX9_2 = 1
  SHX10_2 = #SHX8_2
  SHX11_2 = 1
  for SHX12_2 = SHX9_2, SHX10_2, SHX11_2 do
    SHX13_2 = SHX8_2[SHX12_2]
    SHX13_2 = SHX13_2.x
    SHX14_2 = SHX8_2[SHX12_2]
    SHX14_2 = SHX14_2.y
    SHX15_2 = SHX8_2[SHX12_2]
    SHX15_2 = SHX15_2.z
    SHX16_2 = UseParticleFxAsset
    SHX17_2 = SHX2_2.dict
    SHX16_2(SHX17_2)
    SHX16_2 = StartParticleFxLoopedAtCoord
    SHX17_2 = SHX2_2.particle
    SHX18_2 = SHX13_2
    SHX19_2 = SHX14_2
    SHX20_2 = SHX15_2
    SHX21_2 = 0.0
    SHX22_2 = 0.0
    SHX23_2 = 0.0
    SHX24_2 = SHX2_2.size
    SHX25_2 = false
    SHX26_2 = false
    SHX27_2 = false
    SHX16_2 = SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2)
    SHX17_2 = SHX2_2.rgb
    if SHX17_2 then
      SHX17_2 = SetParticleFxLoopedColour
      SHX18_2 = SHX16_2
      SHX19_2 = SHX2_2.rgb
      SHX19_2 = SHX19_2.r
      SHX20_2 = SHX2_2.rgb
      SHX20_2 = SHX20_2.g
      SHX21_2 = SHX2_2.rgb
      SHX21_2 = SHX21_2.b
      SHX22_2 = 0
      SHX17_2(SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    end
    SHX17_2 = SetParticleFxLoopedAlpha
    SHX18_2 = SHX16_2
    SHX19_2 = SHX2_2.alpha
    SHX17_2(SHX18_2, SHX19_2)
    SHX17_2 = table
    SHX17_2 = SHX17_2.insert
    SHX18_2 = SHX6_2
    SHX19_2 = SHX16_2
    SHX17_2(SHX18_2, SHX19_2)
    SHX17_2 = Wait
    SHX18_2 = SHX2_2.delay
    SHX17_2(SHX18_2)
    SHX17_2 = SHX2_2.deleteAfter
    if SHX17_2 then
      SHX17_2 = SetTimeout
      SHX18_2 = SHX2_2.deleteAfter
      function SHX19_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3, SHX2_3
        SHX0_3 = StopParticleFxLooped
        SHX1_3 = SHX16_2
        SHX2_3 = 0
        SHX0_3(SHX1_3, SHX2_3)
        SHX0_3 = RemoveParticleFx
        SHX1_3 = SHX16_2
        SHX2_3 = true
        SHX0_3(SHX1_3, SHX2_3)
      end
      SHX17_2(SHX18_2, SHX19_2)
    end
  end
  SHX9_2 = SetTimeout
  SHX10_2 = SHX2_2.duration
  function SHX11_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3
    SHX0_3 = pairs
    SHX1_3 = SHX6_2
    SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
    for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
      SHX6_3 = StopParticleFxLooped
      SHX7_3 = SHX5_3
      SHX8_3 = 0
      SHX6_3(SHX7_3, SHX8_3)
      SHX6_3 = RemoveParticleFx
      SHX7_3 = SHX5_3
      SHX8_3 = true
      SHX6_3(SHX7_3, SHX8_3)
    end
  end
  SHX9_2(SHX10_2, SHX11_2)
end
SHX0_1(SHX1_1, SHX2_1)
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2
  SHX5_2 = {}
  SHX6_2 = 0
  SHX7_2 = SHX1_2 - 1
  SHX8_2 = 1
  for SHX9_2 = SHX6_2, SHX7_2, SHX8_2 do
    SHX10_2 = math
    SHX10_2 = SHX10_2.pi
    SHX10_2 = 2 * SHX10_2
    SHX10_2 = SHX10_2 / SHX1_2
    SHX10_2 = SHX10_2 * SHX9_2
    SHX11_2 = math
    SHX11_2 = SHX11_2.cos
    SHX12_2 = SHX10_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX11_2 = SHX0_2 * SHX11_2
    SHX11_2 = SHX2_2 + SHX11_2
    SHX12_2 = math
    SHX12_2 = SHX12_2.sin
    SHX13_2 = SHX10_2
    SHX12_2 = SHX12_2(SHX13_2)
    SHX12_2 = SHX0_2 * SHX12_2
    SHX12_2 = SHX3_2 + SHX12_2
    SHX13_2 = SHX4_2
    SHX14_2 = table
    SHX14_2 = SHX14_2.insert
    SHX15_2 = SHX5_2
    SHX16_2 = {}
    SHX16_2.x = SHX11_2
    SHX16_2.y = SHX12_2
    SHX16_2.z = SHX13_2
    SHX14_2(SHX15_2, SHX16_2)
  end
  return SHX5_2
end
CreateCircle = SHX0_1
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2
  SHX6_2 = {}
  SHX7_2 = 0
  SHX8_2 = SHX1_2
  SHX9_2 = 1
  for SHX10_2 = SHX7_2, SHX8_2, SHX9_2 do
    SHX11_2 = math
    SHX11_2 = SHX11_2.pi
    SHX11_2 = SHX11_2 / 2
    SHX12_2 = SHX10_2 / SHX1_2
    SHX11_2 = SHX11_2 * SHX12_2
    SHX12_2 = math
    SHX12_2 = SHX12_2.sin
    SHX13_2 = SHX11_2
    SHX12_2 = SHX12_2(SHX13_2)
    SHX12_2 = SHX0_2 * SHX12_2
    SHX13_2 = math
    SHX13_2 = SHX13_2.cos
    SHX14_2 = SHX11_2
    SHX13_2 = SHX13_2(SHX14_2)
    SHX13_2 = SHX0_2 * SHX13_2
    SHX13_2 = SHX5_2 + SHX13_2
    SHX14_2 = 0
    SHX15_2 = SHX2_2 - 1
    SHX16_2 = 1
    for SHX17_2 = SHX14_2, SHX15_2, SHX16_2 do
      SHX18_2 = math
      SHX18_2 = SHX18_2.pi
      SHX18_2 = 2 * SHX18_2
      SHX18_2 = SHX18_2 / SHX2_2
      SHX18_2 = SHX18_2 * SHX17_2
      SHX19_2 = math
      SHX19_2 = SHX19_2.cos
      SHX20_2 = SHX18_2
      SHX19_2 = SHX19_2(SHX20_2)
      SHX19_2 = SHX12_2 * SHX19_2
      SHX19_2 = SHX3_2 + SHX19_2
      SHX20_2 = math
      SHX20_2 = SHX20_2.sin
      SHX21_2 = SHX18_2
      SHX20_2 = SHX20_2(SHX21_2)
      SHX20_2 = SHX12_2 * SHX20_2
      SHX20_2 = SHX4_2 + SHX20_2
      SHX21_2 = table
      SHX21_2 = SHX21_2.insert
      SHX22_2 = SHX6_2
      SHX23_2 = {}
      SHX23_2.x = SHX19_2
      SHX23_2.y = SHX20_2
      SHX23_2.z = SHX13_2
      SHX21_2(SHX22_2, SHX23_2)
    end
  end
  return SHX6_2
end
CreateDome = SHX0_1
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2
  SHX4_2 = {}
  SHX5_2 = 0
  SHX6_2 = SHX1_2
  SHX7_2 = 1
  for SHX8_2 = SHX5_2, SHX6_2, SHX7_2 do
    SHX9_2 = math
    SHX9_2 = SHX9_2.pi
    SHX9_2 = SHX9_2 / 2
    SHX10_2 = SHX8_2 / SHX1_2
    SHX9_2 = SHX9_2 * SHX10_2
    SHX10_2 = SHX3_2.z
    SHX11_2 = math
    SHX11_2 = SHX11_2.cos
    SHX12_2 = SHX9_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX11_2 = SHX0_2 * SHX11_2
    SHX10_2 = SHX10_2 + SHX11_2
    SHX11_2 = math
    SHX11_2 = SHX11_2.sin
    SHX12_2 = SHX9_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX11_2 = SHX0_2 * SHX11_2
    SHX12_2 = 0.2
    SHX13_2 = 1.0
    SHX14_2 = 0.2
    for SHX15_2 = SHX12_2, SHX13_2, SHX14_2 do
      SHX16_2 = SHX11_2 * SHX15_2
      SHX17_2 = 0
      SHX18_2 = SHX2_2 - 1
      SHX19_2 = 1
      for SHX20_2 = SHX17_2, SHX18_2, SHX19_2 do
        SHX21_2 = math
        SHX21_2 = SHX21_2.pi
        SHX21_2 = 2 * SHX21_2
        SHX21_2 = SHX21_2 / SHX2_2
        SHX21_2 = SHX21_2 * SHX20_2
        SHX22_2 = SHX3_2.x
        SHX23_2 = math
        SHX23_2 = SHX23_2.cos
        SHX24_2 = SHX21_2
        SHX23_2 = SHX23_2(SHX24_2)
        SHX23_2 = SHX16_2 * SHX23_2
        SHX22_2 = SHX22_2 + SHX23_2
        SHX23_2 = SHX3_2.y
        SHX24_2 = math
        SHX24_2 = SHX24_2.sin
        SHX25_2 = SHX21_2
        SHX24_2 = SHX24_2(SHX25_2)
        SHX24_2 = SHX16_2 * SHX24_2
        SHX23_2 = SHX23_2 + SHX24_2
        SHX24_2 = table
        SHX24_2 = SHX24_2.insert
        SHX25_2 = SHX4_2
        SHX26_2 = {}
        SHX26_2.x = SHX22_2
        SHX26_2.y = SHX23_2
        SHX26_2.z = SHX10_2
        SHX24_2(SHX25_2, SHX26_2)
      end
    end
  end
  SHX5_2 = table
  SHX5_2 = SHX5_2.sort
  SHX6_2 = SHX4_2
  function SHX7_2(SHX0_3, SHX1_3)
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX2_3, SHX3_3
    SHX2_3 = SHX0_3.z
    SHX3_3 = SHX1_3.z
    SHX2_3 = SHX2_3 > SHX3_3
    return SHX2_3
  end
  SHX5_2(SHX6_2, SHX7_2)
  return SHX4_2
end
CreateFilledDomePoints = SHX0_1
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:circle2"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2
  SHX3_2 = HasNamedPtfxAssetLoaded
  SHX4_2 = SHX2_2.dict
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    SHX3_2 = RequestNamedPtfxAsset
    SHX4_2 = SHX2_2.dict
    SHX3_2(SHX4_2)
    while true do
      SHX3_2 = HasNamedPtfxAssetLoaded
      SHX4_2 = SHX2_2.dict
      SHX3_2 = SHX3_2(SHX4_2)
      if SHX3_2 then
        break
      end
      SHX3_2 = Wait
      SHX4_2 = 10
      SHX3_2(SHX4_2)
    end
  end
  SHX3_2 = GetPlayerPed
  SHX4_2 = GetPlayerFromServerId
  SHX5_2 = SHX0_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2 = SHX4_2(SHX5_2)
  SHX3_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2)
  SHX4_2 = SHX2_2.coords
  if not SHX4_2 then
    SHX4_2 = GetEntityCoords
    SHX5_2 = SHX3_2
    SHX4_2 = SHX4_2(SHX5_2)
  end
  SHX5_2 = SHX2_2.raggio
  if not SHX5_2 then
    SHX5_2 = 3.0
  end
  SHX6_2 = SHX2_2.segments
  if not SHX6_2 then
    SHX6_2 = 24
  end
  SHX7_2 = SHX2_2.delay
  if not SHX7_2 then
    SHX7_2 = 10
  end
  SHX8_2 = SHX2_2.duration
  if not SHX8_2 then
    SHX8_2 = 3000
  end
  SHX9_2 = CreateCirclePoints
  SHX10_2 = SHX5_2
  SHX11_2 = SHX6_2
  SHX12_2 = SHX4_2
  SHX9_2 = SHX9_2(SHX10_2, SHX11_2, SHX12_2)
  SHX10_2 = {}
  SHX11_2 = Citizen
  SHX11_2 = SHX11_2.CreateThread
  function SHX12_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3
    SHX0_3 = ipairs
    SHX1_3 = SHX9_2
    SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
    for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
      SHX6_3 = UseParticleFxAssetNextCall
      SHX7_3 = SHX2_2.dict
      SHX6_3(SHX7_3)
      SHX6_3 = StartParticleFxLoopedAtCoord
      SHX7_3 = SHX2_2.particle
      SHX8_3 = SHX5_3.x
      SHX9_3 = SHX5_3.y
      SHX10_3 = SHX5_3.z
      SHX11_3 = 0.0
      SHX12_3 = 0.0
      SHX13_3 = 0.0
      SHX14_3 = SHX2_2.size
      if not SHX14_3 then
        SHX14_3 = 1.0
      end
      SHX15_3 = false
      SHX16_3 = false
      SHX17_3 = false
      SHX6_3 = SHX6_3(SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3)
      SHX7_3 = SHX2_2.rgb
      if SHX7_3 then
        SHX7_3 = SetParticleFxLoopedColour
        SHX8_3 = SHX6_3
        SHX9_3 = SHX2_2.rgb
        SHX9_3 = SHX9_3.r
        SHX10_3 = SHX2_2.rgb
        SHX10_3 = SHX10_3.g
        SHX11_3 = SHX2_2.rgb
        SHX11_3 = SHX11_3.b
        SHX7_3(SHX8_3, SHX9_3, SHX10_3, SHX11_3)
      end
      SHX7_3 = SetParticleFxLoopedAlpha
      SHX8_3 = SHX6_3
      SHX9_3 = SHX2_2.alpha
      if not SHX9_3 then
        SHX9_3 = 1.0
      end
      SHX7_3(SHX8_3, SHX9_3)
      SHX7_3 = SHX10_2
      SHX7_3[SHX4_3] = SHX6_3
      SHX7_3 = SHX2_2.delay2
      if SHX7_3 then
        SHX7_3 = CreateThread
        function SHX8_3()
          -- [AI CLEANUP] Decompiled Lua - Fix these:
          -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
          -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
          -- 3. Replace goto/label with while/repeat-until where possible
          -- 4. Remove decompiler comments, add meaningful ones
          -- 5. Fix indentation and formatting
          
          local SHX0_4, SHX1_4, SHX2_4
          SHX0_4 = SetTimeout
          SHX1_4 = SHX2_2.delay2
          function SHX2_4()
            -- [AI CLEANUP] Decompiled Lua - Fix these:
            -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
            -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
            -- 3. Replace goto/label with while/repeat-until where possible
            -- 4. Remove decompiler comments, add meaningful ones
            -- 5. Fix indentation and formatting
            
            local SHX0_5, SHX1_5, SHX2_5
            SHX0_5 = StopParticleFxLooped
            SHX2_5 = SHX4_3
            SHX1_5 = SHX10_2
            SHX1_5 = SHX1_5[SHX2_5]
            SHX2_5 = 0
            SHX0_5(SHX1_5, SHX2_5)
          end
          SHX0_4(SHX1_4, SHX2_4)
        end
        SHX7_3(SHX8_3)
      end
      SHX7_3 = Wait
      SHX8_3 = SHX7_2
      SHX7_3(SHX8_3)
    end
    SHX0_3 = SHX8_2
    if SHX0_3 then
      SHX0_3 = SetTimeout
      SHX1_3 = SHX8_2
      function SHX2_3()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_4, SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4, SHX8_4
        SHX0_4 = ipairs
        SHX1_4 = SHX10_2
        SHX0_4, SHX1_4, SHX2_4, SHX3_4 = SHX0_4(SHX1_4)
        for SHX4_4, SHX5_4 in SHX0_4, SHX1_4, SHX2_4, SHX3_4 do
          SHX6_4 = StopParticleFxLooped
          SHX7_4 = SHX5_4
          SHX8_4 = 0
          SHX6_4(SHX7_4, SHX8_4)
          SHX6_4 = RemoveParticleFx
          SHX7_4 = SHX5_4
          SHX8_4 = true
          SHX6_4(SHX7_4, SHX8_4)
        end
      end
      SHX0_3(SHX1_3, SHX2_3)
    end
  end
  SHX11_2(SHX12_2)
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:dome"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2
  SHX3_2 = HasNamedPtfxAssetLoaded
  SHX4_2 = SHX2_2.dict
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    SHX3_2 = RequestNamedPtfxAsset
    SHX4_2 = SHX2_2.dict
    SHX3_2(SHX4_2)
    while true do
      SHX3_2 = HasNamedPtfxAssetLoaded
      SHX4_2 = SHX2_2.dict
      SHX3_2 = SHX3_2(SHX4_2)
      if SHX3_2 then
        break
      end
      SHX3_2 = Wait
      SHX4_2 = 10
      SHX3_2(SHX4_2)
    end
  end
  SHX3_2 = GetPlayerPed
  SHX4_2 = GetPlayerFromServerId
  SHX5_2 = SHX0_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2 = SHX4_2(SHX5_2)
  SHX3_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2)
  SHX4_2 = SHX2_2.coords
  if not SHX4_2 then
    SHX4_2 = GetPedBoneCoords
    SHX5_2 = SHX3_2
    SHX6_2 = 31086
    SHX7_2 = 0.0
    SHX8_2 = 0.0
    SHX9_2 = 0.5
    SHX4_2 = SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2)
  end
  SHX5_2 = SHX2_2.rings
  if not SHX5_2 then
    SHX5_2 = 8
  end
  SHX6_2 = SHX2_2.segments
  if not SHX6_2 then
    SHX6_2 = 20
  end
  SHX7_2 = SHX2_2.raggio
  if not SHX7_2 then
    SHX7_2 = 4.0
  end
  SHX8_2 = SHX2_2.delay
  if not SHX8_2 then
    SHX8_2 = 20
  end
  SHX9_2 = SHX2_2.duration
  if not SHX9_2 then
    SHX9_2 = 5000
  end
  SHX10_2 = CreateFilledDomePoints
  SHX11_2 = SHX7_2
  SHX12_2 = SHX5_2
  SHX13_2 = SHX6_2
  SHX14_2 = SHX4_2
  SHX10_2 = SHX10_2(SHX11_2, SHX12_2, SHX13_2, SHX14_2)
  SHX11_2 = {}
  SHX12_2 = Citizen
  SHX12_2 = SHX12_2.CreateThread
  function SHX13_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3
    SHX0_3 = ipairs
    SHX1_3 = SHX10_2
    SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
    for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
      SHX6_3 = UseParticleFxAssetNextCall
      SHX7_3 = SHX2_2.dict
      SHX6_3(SHX7_3)
      SHX6_3 = StartParticleFxLoopedAtCoord
      SHX7_3 = SHX2_2.particle
      SHX8_3 = SHX5_3.x
      SHX9_3 = SHX5_3.y
      SHX10_3 = SHX5_3.z
      SHX11_3 = 0.0
      SHX12_3 = 0.0
      SHX13_3 = 0.0
      SHX14_3 = SHX2_2.size
      if not SHX14_3 then
        SHX14_3 = 0.5
      end
      SHX15_3 = false
      SHX16_3 = false
      SHX17_3 = false
      SHX6_3 = SHX6_3(SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3)
      SHX7_3 = SHX2_2.rgb
      if SHX7_3 then
        SHX7_3 = SetParticleFxLoopedColour
        SHX8_3 = SHX6_3
        SHX9_3 = SHX2_2.rgb
        SHX9_3 = SHX9_3.r
        SHX10_3 = SHX2_2.rgb
        SHX10_3 = SHX10_3.g
        SHX11_3 = SHX2_2.rgb
        SHX11_3 = SHX11_3.b
        SHX7_3(SHX8_3, SHX9_3, SHX10_3, SHX11_3)
      end
      SHX7_3 = SetParticleFxLoopedAlpha
      SHX8_3 = SHX6_3
      SHX9_3 = SHX2_2.alpha
      if not SHX9_3 then
        SHX9_3 = 1.0
      end
      SHX7_3(SHX8_3, SHX9_3)
      SHX7_3 = SHX11_2
      SHX7_3[SHX4_3] = SHX6_3
      SHX7_3 = SHX2_2.delay2
      if SHX7_3 then
        SHX7_3 = CreateThread
        function SHX8_3()
          -- [AI CLEANUP] Decompiled Lua - Fix these:
          -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
          -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
          -- 3. Replace goto/label with while/repeat-until where possible
          -- 4. Remove decompiler comments, add meaningful ones
          -- 5. Fix indentation and formatting
          
          local SHX0_4, SHX1_4, SHX2_4
          SHX0_4 = SetTimeout
          SHX1_4 = SHX2_2.delay2
          function SHX2_4()
            -- [AI CLEANUP] Decompiled Lua - Fix these:
            -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
            -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
            -- 3. Replace goto/label with while/repeat-until where possible
            -- 4. Remove decompiler comments, add meaningful ones
            -- 5. Fix indentation and formatting
            
            local SHX0_5, SHX1_5, SHX2_5
            SHX0_5 = StopParticleFxLooped
            SHX2_5 = SHX4_3
            SHX1_5 = SHX11_2
            SHX1_5 = SHX1_5[SHX2_5]
            SHX2_5 = 0
            SHX0_5(SHX1_5, SHX2_5)
            SHX0_5 = RemoveParticleFx
            SHX2_5 = SHX4_3
            SHX1_5 = SHX11_2
            SHX1_5 = SHX1_5[SHX2_5]
            SHX2_5 = true
            SHX0_5(SHX1_5, SHX2_5)
          end
          SHX0_4(SHX1_4, SHX2_4)
        end
        SHX7_3(SHX8_3)
      end
      SHX7_3 = Wait
      SHX8_3 = SHX8_2
      SHX7_3(SHX8_3)
    end
    SHX0_3 = SHX9_2
    if SHX0_3 then
      SHX0_3 = SetTimeout
      SHX1_3 = SHX9_2
      function SHX2_3()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_4, SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4, SHX8_4
        SHX0_4 = ipairs
        SHX1_4 = SHX11_2
        SHX0_4, SHX1_4, SHX2_4, SHX3_4 = SHX0_4(SHX1_4)
        for SHX4_4, SHX5_4 in SHX0_4, SHX1_4, SHX2_4, SHX3_4 do
          SHX6_4 = StopParticleFxLooped
          SHX7_4 = SHX5_4
          SHX8_4 = 0
          SHX6_4(SHX7_4, SHX8_4)
          SHX6_4 = RemoveParticleFx
          SHX7_4 = SHX5_4
          SHX8_4 = true
          SHX6_4(SHX7_4, SHX8_4)
        end
      end
      SHX0_3(SHX1_3, SHX2_3)
    end
  end
  SHX12_2(SHX13_2)
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:domeRainFull"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2
  SHX3_2 = HasNamedPtfxAssetLoaded
  SHX4_2 = SHX2_2.dict
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    SHX3_2 = RequestNamedPtfxAsset
    SHX4_2 = SHX2_2.dict
    SHX3_2(SHX4_2)
    while true do
      SHX3_2 = HasNamedPtfxAssetLoaded
      SHX4_2 = SHX2_2.dict
      SHX3_2 = SHX3_2(SHX4_2)
      if SHX3_2 then
        break
      end
      SHX3_2 = Wait
      SHX4_2 = 10
      SHX3_2(SHX4_2)
    end
  end
  SHX3_2 = GetPlayerPed
  SHX4_2 = GetPlayerFromServerId
  SHX5_2 = SHX0_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2 = SHX4_2(SHX5_2)
  SHX3_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2)
  SHX4_2 = SHX2_2.coords
  if not SHX4_2 then
    SHX4_2 = GetPedBoneCoords
    SHX5_2 = SHX3_2
    SHX6_2 = 31086
    SHX7_2 = 0.0
    SHX8_2 = 0.0
    SHX9_2 = 0.5
    SHX4_2 = SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2)
  end
  SHX5_2 = SHX2_2.raggio
  if not SHX5_2 then
    SHX5_2 = 4.0
  end
  SHX6_2 = SHX2_2.rings
  if not SHX6_2 then
    SHX6_2 = 6
  end
  SHX7_2 = SHX2_2.segments
  if not SHX7_2 then
    SHX7_2 = 16
  end
  SHX8_2 = SHX2_2.layers
  if not SHX8_2 then
    SHX8_2 = 4
  end
  SHX9_2 = SHX2_2.delay
  if not SHX9_2 then
    SHX9_2 = 10
  end
  SHX10_2 = SHX2_2.duration
  if not SHX10_2 then
    SHX10_2 = 6000
  end
  SHX11_2 = CreateDomeRainPointsFromTop
  SHX12_2 = SHX5_2
  SHX13_2 = SHX6_2
  SHX14_2 = SHX7_2
  SHX15_2 = SHX8_2
  SHX16_2 = SHX4_2
  SHX11_2 = SHX11_2(SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2)
  SHX12_2 = {}
  SHX13_2 = Citizen
  SHX13_2 = SHX13_2.CreateThread
  function SHX14_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3
    SHX0_3 = ipairs
    SHX1_3 = SHX11_2
    SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
    for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
      SHX6_3 = SHX2_2.maxpoints
      if SHX4_3 <= SHX6_3 then
        SHX6_3 = UseParticleFxAssetNextCall
        SHX7_3 = SHX2_2.dict
        SHX6_3(SHX7_3)
        SHX6_3 = StartParticleFxLoopedAtCoord
        SHX7_3 = SHX2_2.particle
        SHX8_3 = SHX5_3.x
        SHX9_3 = SHX5_3.y
        SHX10_3 = SHX5_3.z
        SHX11_3 = 0.0
        SHX12_3 = 0.0
        SHX13_3 = 0.0
        SHX14_3 = SHX2_2.size
        if not SHX14_3 then
          SHX14_3 = 0.4
        end
        SHX15_3 = false
        SHX16_3 = false
        SHX17_3 = false
        SHX6_3 = SHX6_3(SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3)
        SHX7_3 = SHX2_2.rgb
        if SHX7_3 then
          SHX7_3 = SetParticleFxLoopedColour
          SHX8_3 = SHX6_3
          SHX9_3 = SHX2_2.rgb
          SHX9_3 = SHX9_3.r
          SHX10_3 = SHX2_2.rgb
          SHX10_3 = SHX10_3.g
          SHX11_3 = SHX2_2.rgb
          SHX11_3 = SHX11_3.b
          SHX7_3(SHX8_3, SHX9_3, SHX10_3, SHX11_3)
        end
        SHX7_3 = SetParticleFxLoopedAlpha
        SHX8_3 = SHX6_3
        SHX9_3 = SHX2_2.alpha
        if not SHX9_3 then
          SHX9_3 = 1.0
        end
        SHX7_3(SHX8_3, SHX9_3)
        SHX7_3 = SHX12_2
        SHX7_3[SHX4_3] = SHX6_3
        SHX7_3 = SHX2_2.delay2
        if SHX7_3 then
          SHX7_3 = CreateThread
          function SHX8_3()
            -- [AI CLEANUP] Decompiled Lua - Fix these:
            -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
            -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
            -- 3. Replace goto/label with while/repeat-until where possible
            -- 4. Remove decompiler comments, add meaningful ones
            -- 5. Fix indentation and formatting
            
            local SHX0_4, SHX1_4, SHX2_4
            SHX0_4 = SetTimeout
            SHX1_4 = SHX2_2.delay2
            function SHX2_4()
              -- [AI CLEANUP] Decompiled Lua - Fix these:
              -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
              -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
              -- 3. Replace goto/label with while/repeat-until where possible
              -- 4. Remove decompiler comments, add meaningful ones
              -- 5. Fix indentation and formatting
              
              local SHX0_5, SHX1_5, SHX2_5
              SHX0_5 = StopParticleFxLooped
              SHX1_5 = SHX6_3
              SHX2_5 = 0
              SHX0_5(SHX1_5, SHX2_5)
              SHX0_5 = RemoveParticleFx
              SHX1_5 = SHX6_3
              SHX2_5 = true
              SHX0_5(SHX1_5, SHX2_5)
            end
            SHX0_4(SHX1_4, SHX2_4)
          end
          SHX7_3(SHX8_3)
        end
        SHX7_3 = SHX2_2.plus
        if SHX7_3 then
          SHX7_3 = SHX9_2
          SHX8_3 = SHX2_2.plus
          SHX7_3 = SHX7_3 + SHX8_3
          SHX9_2 = SHX7_3
        end
        SHX7_3 = SHX2_2.plus2
        if SHX7_3 then
          SHX7_3 = SHX2_2.delay2
          SHX8_3 = SHX2_2.plus2
          SHX7_3 = SHX7_3 + SHX8_3
          SHX2_2.delay2 = SHX7_3
        end
        SHX7_3 = Wait
        SHX8_3 = SHX9_2
        SHX7_3(SHX8_3)
      end
    end
    SHX0_3 = SHX10_2
    if SHX0_3 then
      SHX0_3 = SetTimeout
      SHX1_3 = SHX10_2
      function SHX2_3()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_4, SHX1_4, SHX2_4, SHX3_4, SHX4_4, SHX5_4, SHX6_4, SHX7_4, SHX8_4
        SHX0_4 = ipairs
        SHX1_4 = SHX12_2
        SHX0_4, SHX1_4, SHX2_4, SHX3_4 = SHX0_4(SHX1_4)
        for SHX4_4, SHX5_4 in SHX0_4, SHX1_4, SHX2_4, SHX3_4 do
          SHX6_4 = StopParticleFxLooped
          SHX7_4 = SHX5_4
          SHX8_4 = 0
          SHX6_4(SHX7_4, SHX8_4)
          SHX6_4 = RemoveParticleFx
          SHX7_4 = SHX5_4
          SHX8_4 = true
          SHX6_4(SHX7_4, SHX8_4)
        end
      end
      SHX0_3(SHX1_3, SHX2_3)
    end
  end
  SHX13_2(SHX14_2)
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:fingers"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2
  SHX3_2 = GetPlayerPed
  SHX4_2 = GetPlayerFromServerId
  SHX5_2 = SHX0_2
  SHX4_2, SHX5_2, SHX6_2 = SHX4_2(SHX5_2)
  SHX3_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2)
  SHX4_2 = StartFingerParticle
  SHX5_2 = SHX3_2
  SHX6_2 = SHX2_2
  SHX4_2(SHX5_2, SHX6_2)
end
SHX0_1(SHX1_1, SHX2_1)
function SHX0_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2
  SHX2_2 = SHX1_2.dict
  SHX3_2 = SHX1_2.particle
  SHX4_2 = SHX1_2.size
  if not SHX4_2 then
    SHX4_2 = 0.3
  end
  SHX5_2 = SHX1_2.rgb
  SHX6_2 = SHX1_2.alpha
  if not SHX6_2 then
    SHX6_2 = 1.0
  end
  SHX7_2 = SHX1_2.duration
  if not SHX7_2 then
    SHX7_2 = 5000
  end
  SHX8_2 = SHX1_2.offset
  if not SHX8_2 then
    SHX8_2 = {}
    SHX8_2.x = 0.0
    SHX8_2.y = 0.0
    SHX8_2.z = 0.02
  end
  SHX9_2 = SHX1_2.bones
  SHX10_2 = RequestNamedPtfxAsset
  SHX11_2 = SHX2_2
  SHX10_2(SHX11_2)
  while true do
    SHX10_2 = HasNamedPtfxAssetLoaded
    SHX11_2 = SHX2_2
    SHX10_2 = SHX10_2(SHX11_2)
    if SHX10_2 then
      break
    end
    SHX10_2 = Wait
    SHX11_2 = 10
    SHX10_2(SHX11_2)
  end
  SHX10_2 = {}
  SHX11_2 = ipairs
  SHX12_2 = SHX9_2
  SHX11_2, SHX12_2, SHX13_2, SHX14_2 = SHX11_2(SHX12_2)
  for SHX15_2, SHX16_2 in SHX11_2, SHX12_2, SHX13_2, SHX14_2 do
    SHX17_2 = UseParticleFxAssetNextCall
    SHX18_2 = SHX2_2
    SHX17_2(SHX18_2)
    SHX17_2 = StartParticleFxLoopedOnEntityBone
    SHX18_2 = SHX3_2
    SHX19_2 = SHX0_2
    SHX20_2 = SHX8_2.x
    SHX21_2 = SHX8_2.y
    SHX22_2 = SHX8_2.z
    SHX23_2 = 0.0
    SHX24_2 = 0.0
    SHX25_2 = 0.0
    SHX26_2 = GetPedBoneIndex
    SHX27_2 = SHX0_2
    SHX28_2 = SHX16_2
    SHX26_2 = SHX26_2(SHX27_2, SHX28_2)
    SHX27_2 = SHX4_2
    SHX28_2 = false
    SHX29_2 = false
    SHX30_2 = false
    SHX17_2 = SHX17_2(SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2)
    if SHX17_2 then
      if SHX5_2 then
        SHX18_2 = SetParticleFxLoopedColour
        SHX19_2 = SHX17_2
        SHX20_2 = SHX5_2.r
        SHX21_2 = SHX5_2.g
        SHX22_2 = SHX5_2.b
        SHX18_2(SHX19_2, SHX20_2, SHX21_2, SHX22_2)
      end
      SHX18_2 = SetParticleFxLoopedAlpha
      SHX19_2 = SHX17_2
      SHX20_2 = SHX6_2
      SHX18_2(SHX19_2, SHX20_2)
      SHX18_2 = table
      SHX18_2 = SHX18_2.insert
      SHX19_2 = SHX10_2
      SHX20_2 = SHX17_2
      SHX18_2(SHX19_2, SHX20_2)
    end
  end
  if SHX7_2 then
    SHX11_2 = SetTimeout
    SHX12_2 = SHX7_2
    function SHX13_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3
      SHX0_3 = ipairs
      SHX1_3 = SHX10_2
      SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
      for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
        SHX6_3 = StopParticleFxLooped
        SHX7_3 = SHX5_3
        SHX8_3 = 0
        SHX6_3(SHX7_3, SHX8_3)
        SHX6_3 = RemoveParticleFx
        SHX7_3 = SHX5_3
        SHX8_3 = true
        SHX6_3(SHX7_3, SHX8_3)
      end
    end
    SHX11_2(SHX12_2, SHX13_2)
  end
end
StartFingerParticle = SHX0_1
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2
  SHX5_2 = {}
  SHX6_2 = 1
  SHX7_2 = SHX1_2
  SHX8_2 = 1
  for SHX9_2 = SHX6_2, SHX7_2, SHX8_2 do
    SHX10_2 = math
    SHX10_2 = SHX10_2.pi
    SHX10_2 = SHX10_2 / 2
    SHX11_2 = SHX9_2 / SHX1_2
    SHX10_2 = SHX10_2 * SHX11_2
    SHX11_2 = 1
    SHX12_2 = SHX3_2
    SHX13_2 = 1
    for SHX14_2 = SHX11_2, SHX12_2, SHX13_2 do
      SHX15_2 = SHX14_2 / SHX3_2
      SHX15_2 = SHX0_2 * SHX15_2
      SHX16_2 = math
      SHX16_2 = SHX16_2.sin
      SHX17_2 = SHX10_2
      SHX16_2 = SHX16_2(SHX17_2)
      SHX16_2 = SHX15_2 * SHX16_2
      SHX17_2 = math
      SHX17_2 = SHX17_2.cos
      SHX18_2 = SHX10_2
      SHX17_2 = SHX17_2(SHX18_2)
      SHX17_2 = SHX15_2 * SHX17_2
      SHX18_2 = 0
      SHX19_2 = SHX2_2 - 1
      SHX20_2 = 1
      for SHX21_2 = SHX18_2, SHX19_2, SHX20_2 do
        SHX22_2 = math
        SHX22_2 = SHX22_2.pi
        SHX22_2 = 2 * SHX22_2
        SHX23_2 = SHX21_2 / SHX2_2
        SHX22_2 = SHX22_2 * SHX23_2
        SHX23_2 = math
        SHX23_2 = SHX23_2.cos
        SHX24_2 = SHX22_2
        SHX23_2 = SHX23_2(SHX24_2)
        SHX23_2 = SHX16_2 * SHX23_2
        SHX24_2 = math
        SHX24_2 = SHX24_2.sin
        SHX25_2 = SHX22_2
        SHX24_2 = SHX24_2(SHX25_2)
        SHX24_2 = SHX16_2 * SHX24_2
        SHX25_2 = table
        SHX25_2 = SHX25_2.insert
        SHX26_2 = SHX5_2
        SHX27_2 = {}
        SHX28_2 = vec3
        SHX29_2 = SHX4_2.x
        SHX29_2 = SHX29_2 + SHX23_2
        SHX30_2 = SHX4_2.y
        SHX30_2 = SHX30_2 + SHX24_2
        SHX31_2 = SHX4_2.z
        SHX31_2 = SHX31_2 + SHX17_2
        SHX28_2 = SHX28_2(SHX29_2, SHX30_2, SHX31_2)
        SHX27_2.pos = SHX28_2
        SHX27_2.zOrder = SHX17_2
        SHX25_2(SHX26_2, SHX27_2)
      end
    end
  end
  SHX6_2 = table
  SHX6_2 = SHX6_2.sort
  SHX7_2 = SHX5_2
  function SHX8_2(SHX0_3, SHX1_3)
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX2_3, SHX3_3
    SHX2_3 = SHX0_3.zOrder
    SHX3_3 = SHX1_3.zOrder
    SHX2_3 = SHX2_3 > SHX3_3
    return SHX2_3
  end
  SHX6_2(SHX7_2, SHX8_2)
  SHX6_2 = {}
  SHX7_2 = ipairs
  SHX8_2 = SHX5_2
  SHX7_2, SHX8_2, SHX9_2, SHX10_2 = SHX7_2(SHX8_2)
  for SHX11_2, SHX12_2 in SHX7_2, SHX8_2, SHX9_2, SHX10_2 do
    SHX13_2 = table
    SHX13_2 = SHX13_2.insert
    SHX14_2 = SHX6_2
    SHX15_2 = SHX12_2.pos
    SHX13_2(SHX14_2, SHX15_2)
  end
  return SHX6_2
end
CreateDomeRainPointsFromTop = SHX0_1
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2
  SHX4_2 = {}
  SHX5_2 = 1
  SHX6_2 = SHX1_2
  SHX7_2 = 1
  for SHX8_2 = SHX5_2, SHX6_2, SHX7_2 do
    SHX9_2 = math
    SHX9_2 = SHX9_2.pi
    SHX9_2 = SHX9_2 / 2
    SHX10_2 = SHX8_2 / SHX1_2
    SHX9_2 = SHX9_2 * SHX10_2
    SHX10_2 = math
    SHX10_2 = SHX10_2.sin
    SHX11_2 = SHX9_2
    SHX10_2 = SHX10_2(SHX11_2)
    SHX10_2 = SHX0_2 * SHX10_2
    SHX11_2 = math
    SHX11_2 = SHX11_2.cos
    SHX12_2 = SHX9_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX11_2 = SHX0_2 * SHX11_2
    SHX12_2 = 0
    SHX13_2 = SHX2_2 - 1
    SHX14_2 = 1
    for SHX15_2 = SHX12_2, SHX13_2, SHX14_2 do
      SHX16_2 = math
      SHX16_2 = SHX16_2.pi
      SHX16_2 = 2 * SHX16_2
      SHX17_2 = SHX15_2 / SHX2_2
      SHX16_2 = SHX16_2 * SHX17_2
      SHX17_2 = math
      SHX17_2 = SHX17_2.cos
      SHX18_2 = SHX16_2
      SHX17_2 = SHX17_2(SHX18_2)
      SHX17_2 = SHX10_2 * SHX17_2
      SHX18_2 = math
      SHX18_2 = SHX18_2.sin
      SHX19_2 = SHX16_2
      SHX18_2 = SHX18_2(SHX19_2)
      SHX18_2 = SHX10_2 * SHX18_2
      SHX19_2 = table
      SHX19_2 = SHX19_2.insert
      SHX20_2 = SHX4_2
      SHX21_2 = vec3
      SHX22_2 = SHX3_2.x
      SHX22_2 = SHX22_2 + SHX17_2
      SHX23_2 = SHX3_2.y
      SHX23_2 = SHX23_2 + SHX18_2
      SHX24_2 = SHX3_2.z
      SHX24_2 = SHX24_2 + SHX11_2
      SHX21_2, SHX22_2, SHX23_2, SHX24_2 = SHX21_2(SHX22_2, SHX23_2, SHX24_2)
      SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2)
    end
  end
  return SHX4_2
end
CreateFilledDomePoints = SHX0_1
function SHX0_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2
  SHX3_2 = {}
  SHX4_2 = 0
  SHX5_2 = SHX1_2 - 1
  SHX6_2 = 1
  for SHX7_2 = SHX4_2, SHX5_2, SHX6_2 do
    SHX8_2 = SHX7_2 / SHX1_2
    SHX9_2 = math
    SHX9_2 = SHX9_2.pi
    SHX8_2 = SHX8_2 * SHX9_2
    SHX8_2 = SHX8_2 * 2
    SHX9_2 = SHX2_2.x
    SHX10_2 = math
    SHX10_2 = SHX10_2.cos
    SHX11_2 = SHX8_2
    SHX10_2 = SHX10_2(SHX11_2)
    SHX10_2 = SHX0_2 * SHX10_2
    SHX9_2 = SHX9_2 + SHX10_2
    SHX10_2 = SHX2_2.y
    SHX11_2 = math
    SHX11_2 = SHX11_2.sin
    SHX12_2 = SHX8_2
    SHX11_2 = SHX11_2(SHX12_2)
    SHX11_2 = SHX0_2 * SHX11_2
    SHX10_2 = SHX10_2 + SHX11_2
    SHX11_2 = SHX2_2.z
    SHX12_2 = table
    SHX12_2 = SHX12_2.insert
    SHX13_2 = SHX3_2
    SHX14_2 = vec3
    SHX15_2 = SHX9_2
    SHX16_2 = SHX10_2
    SHX17_2 = SHX11_2
    SHX14_2, SHX15_2, SHX16_2, SHX17_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2)
    SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2)
  end
  return SHX3_2
end
CreateCirclePoints = SHX0_1
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2
  SHX5_2 = {}
  SHX6_2 = SHX0_2 / 2
  SHX7_2 = SHX0_2 / SHX1_2
  SHX8_2 = -SHX6_2
  SHX9_2 = SHX6_2
  SHX10_2 = SHX7_2
  for SHX11_2 = SHX8_2, SHX9_2, SHX10_2 do
    SHX12_2 = SHX2_2 + SHX11_2
    SHX13_2 = SHX3_2
    SHX14_2 = SHX4_2
    SHX15_2 = table
    SHX15_2 = SHX15_2.insert
    SHX16_2 = SHX5_2
    SHX17_2 = {}
    SHX17_2.x = SHX12_2
    SHX17_2.y = SHX13_2
    SHX17_2.z = SHX14_2
    SHX15_2(SHX16_2, SHX17_2)
  end
  SHX8_2 = -SHX6_2
  SHX9_2 = SHX6_2
  SHX10_2 = SHX7_2
  for SHX11_2 = SHX8_2, SHX9_2, SHX10_2 do
    SHX12_2 = SHX2_2
    SHX13_2 = SHX3_2 + SHX11_2
    SHX14_2 = SHX4_2
    SHX15_2 = table
    SHX15_2 = SHX15_2.insert
    SHX16_2 = SHX5_2
    SHX17_2 = {}
    SHX17_2.x = SHX12_2
    SHX17_2.y = SHX13_2
    SHX17_2.z = SHX14_2
    SHX15_2(SHX16_2, SHX17_2)
  end
  return SHX5_2
end
CreateCross = SHX0_1
function SHX0_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2
  SHX7_2 = {}
  SHX8_2 = SHX1_2 * SHX3_2
  SHX9_2 = math
  SHX9_2 = SHX9_2.pi
  SHX9_2 = 2 * SHX9_2
  SHX9_2 = SHX9_2 / SHX3_2
  SHX10_2 = SHX2_2 / SHX8_2
  SHX11_2 = 0
  SHX12_2 = SHX8_2 - 1
  SHX13_2 = 1
  for SHX14_2 = SHX11_2, SHX12_2, SHX13_2 do
    SHX15_2 = SHX9_2 * SHX14_2
    SHX16_2 = math
    SHX16_2 = SHX16_2.cos
    SHX17_2 = SHX15_2
    SHX16_2 = SHX16_2(SHX17_2)
    SHX16_2 = SHX0_2 * SHX16_2
    SHX16_2 = SHX4_2 + SHX16_2
    SHX17_2 = math
    SHX17_2 = SHX17_2.sin
    SHX18_2 = SHX15_2
    SHX17_2 = SHX17_2(SHX18_2)
    SHX17_2 = SHX0_2 * SHX17_2
    SHX17_2 = SHX5_2 + SHX17_2
    SHX18_2 = SHX10_2 * SHX14_2
    SHX18_2 = SHX6_2 + SHX18_2
    SHX19_2 = table
    SHX19_2 = SHX19_2.insert
    SHX20_2 = SHX7_2
    SHX21_2 = {}
    SHX21_2.x = SHX16_2
    SHX21_2.y = SHX17_2
    SHX21_2.z = SHX18_2
    SHX19_2(SHX20_2, SHX21_2)
  end
  return SHX7_2
end
CreateSpring = SHX0_1
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:aurapower"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2
  SHX3_2 = CreateThread
  function SHX4_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3
    SHX0_3 = HasNamedPtfxAssetLoaded
    SHX1_3 = SHX2_2.dict
    SHX0_3 = SHX0_3(SHX1_3)
    if not SHX0_3 then
      SHX0_3 = RequestNamedPtfxAsset
      SHX1_3 = SHX2_2.dict
      SHX0_3(SHX1_3)
      while true do
        SHX0_3 = HasNamedPtfxAssetLoaded
        SHX1_3 = SHX2_2.dict
        SHX0_3 = SHX0_3(SHX1_3)
        if SHX0_3 then
          break
        end
        SHX0_3 = Wait
        SHX1_3 = 10
        SHX0_3(SHX1_3)
      end
    end
    SHX0_3 = nil
    SHX1_3 = SHX1_2
    if SHX1_3 then
      SHX1_3 = SHX1_2
      SHX0_2 = SHX1_3
    end
    SHX1_3 = SHX2_2.isPed
    if SHX1_3 then
      SHX1_3 = NetToPed
      SHX2_3 = SHX0_2
      SHX1_3 = SHX1_3(SHX2_3)
      SHX0_3 = SHX1_3
    else
      SHX1_3 = GetPlayerFromServerId
      SHX2_3 = SHX0_2
      SHX1_3 = SHX1_3(SHX2_3)
      if SHX1_3 then
        SHX2_3 = GetPlayerPed
        SHX3_3 = SHX1_3
        SHX2_3 = SHX2_3(SHX3_3)
        SHX0_3 = SHX2_3
      else
        SHX2_3 = print
        SHX3_3 = "Error: Player ID not found."
        SHX2_3(SHX3_3)
        return
      end
    end
    SHX1_3 = SHX2_2.rot
    if not SHX1_3 then
      SHX1_3 = {}
      SHX1_3.x = 0.0
      SHX1_3.y = 0.0
      SHX1_3.z = 0.0
    end
    SHX2_3 = SHX2_2.offset
    if not SHX2_3 then
      SHX2_3 = {}
      SHX2_3.x = 0.0
      SHX2_3.y = 0.0
      SHX2_3.z = 0.0
    end
    if 0 == SHX2_3 then
      SHX3_3 = {}
      SHX3_3.x = 0.0
      SHX3_3.y = 0.0
      SHX3_3.z = 0.0
      SHX2_3 = SHX3_3
    end
    SHX3_3 = UseParticleFxAsset
    SHX4_3 = SHX2_2.dict
    SHX3_3(SHX4_3)
    SHX3_3 = StartParticleFxLoopedOnEntity
    SHX4_3 = SHX2_2.particle
    SHX5_3 = SHX0_3
    SHX6_3 = SHX2_3.x
    SHX7_3 = SHX2_3.y
    SHX8_3 = SHX2_3.z
    SHX9_3 = SHX1_3.x
    SHX10_3 = SHX1_3.y
    SHX11_3 = SHX1_3.z
    SHX12_3 = SHX2_2.size
    SHX13_3 = true
    SHX14_3 = true
    SHX15_3 = true
    SHX3_3 = SHX3_3(SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3)
    SHX4_3 = SHX2_2.rgb
    if SHX4_3 then
      SHX4_3 = SetParticleFxLoopedColour
      SHX5_3 = SHX3_3
      SHX6_3 = SHX2_2.rgb
      SHX6_3 = SHX6_3.r
      SHX7_3 = SHX2_2.rgb
      SHX7_3 = SHX7_3.g
      SHX8_3 = SHX2_2.rgb
      SHX8_3 = SHX8_3.b
      SHX9_3 = 0
      SHX4_3(SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3)
    end
    SHX4_3 = SetParticleFxLoopedAlpha
    SHX5_3 = SHX3_3
    SHX6_3 = SHX2_2.alpha
    SHX4_3(SHX5_3, SHX6_3)
    SHX4_3 = SHX2_2.duration
    if SHX4_3 then
      SHX4_3 = Citizen
      SHX4_3 = SHX4_3.SetTimeout
      SHX5_3 = SHX2_2.duration
      function SHX6_3()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_4, SHX1_4, SHX2_4
        SHX0_4 = StopParticleFxLooped
        SHX1_4 = SHX3_3
        SHX2_4 = 0
        SHX0_4(SHX1_4, SHX2_4)
        SHX0_4 = RemoveParticleFx
        SHX1_4 = SHX3_3
        SHX2_4 = true
        SHX0_4(SHX1_4, SHX2_4)
      end
      SHX4_3(SHX5_3, SHX6_3)
    end
  end
  SHX3_2(SHX4_2)
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:aurawp"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX2_2.dict
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX2_2.dict
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX2_2.dict
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = nil
  if SHX1_2 then
    SHX0_2 = SHX1_2
  end
  SHX5_2 = SHX2_2.isPed
  if SHX5_2 then
    SHX5_2 = NetToPed
    SHX6_2 = SHX0_2
    SHX5_2 = SHX5_2(SHX6_2)
    SHX4_2 = SHX5_2
  else
    SHX5_2 = GetPlayerPed
    SHX6_2 = GetPlayerFromServerId
    SHX7_2 = SHX0_2
    SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2 = SHX6_2(SHX7_2)
    SHX5_2 = SHX5_2(SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2)
    SHX4_2 = SHX5_2
  end
  SHX5_2 = SHX3_2 or SHX5_2
  if not SHX3_2 then
    SHX5_2 = GetCurrentPedWeaponEntityIndex
    SHX6_2 = SHX4_2
    SHX5_2 = SHX5_2(SHX6_2)
  end
  SHX6_2 = SHX2_2.offset
  SHX7_2 = SHX2_2.rot
  SHX8_2 = SHX2_2.offset
  SHX8_2 = SHX8_2.zstart
  SHX9_2 = SHX2_2.offset
  SHX9_2 = SHX9_2.zend
  SHX10_2 = 0.1
  for SHX11_2 = SHX8_2, SHX9_2, SHX10_2 do
    SHX12_2 = UseParticleFxAsset
    SHX13_2 = SHX2_2.dict
    SHX12_2(SHX13_2)
    SHX12_2 = StartParticleFxLoopedOnEntity
    SHX13_2 = SHX2_2.particle
    SHX14_2 = SHX5_2
    SHX15_2 = SHX6_2.x
    SHX16_2 = SHX6_2.y
    SHX17_2 = SHX11_2
    SHX18_2 = SHX7_2.x
    SHX19_2 = SHX7_2.y
    SHX20_2 = SHX7_2.z
    SHX21_2 = SHX2_2.size
    SHX22_2 = true
    SHX23_2 = true
    SHX24_2 = true
    SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2)
    SHX13_2 = SHX2_2.rgb
    if SHX13_2 then
      SHX13_2 = SetParticleFxLoopedColour
      SHX14_2 = SHX12_2
      SHX15_2 = SHX2_2.rgb
      SHX15_2 = SHX15_2.r
      SHX16_2 = SHX2_2.rgb
      SHX16_2 = SHX16_2.g
      SHX17_2 = SHX2_2.rgb
      SHX17_2 = SHX17_2.b
      SHX18_2 = 0
      SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
    end
    SHX13_2 = SetParticleFxLoopedAlpha
    SHX14_2 = SHX12_2
    SHX15_2 = SHX2_2.alpha
    SHX13_2(SHX14_2, SHX15_2)
    SHX13_2 = SHX2_2.duration
    if SHX13_2 then
      SHX13_2 = SetTimeout
      SHX14_2 = SHX2_2.duration
      function SHX15_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3, SHX2_3
        SHX0_3 = StopParticleFxLooped
        SHX1_3 = SHX12_2
        SHX2_3 = 0
        SHX0_3(SHX1_3, SHX2_3)
        SHX0_3 = RemoveParticleFx
        SHX1_3 = SHX12_2
        SHX2_3 = true
        SHX0_3(SHX1_3, SHX2_3)
      end
      SHX13_2(SHX14_2, SHX15_2)
    end
    SHX13_2 = Wait
    SHX14_2 = SHX2_2.tick
    SHX13_2(SHX14_2)
  end
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:beam"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2
  SHX15_2 = HasNamedPtfxAssetLoaded
  SHX16_2 = SHX2_2
  SHX15_2 = SHX15_2(SHX16_2)
  if not SHX15_2 then
    SHX15_2 = RequestNamedPtfxAsset
    SHX16_2 = SHX2_2
    SHX15_2(SHX16_2)
    while true do
      SHX15_2 = HasNamedPtfxAssetLoaded
      SHX16_2 = SHX2_2
      SHX15_2 = SHX15_2(SHX16_2)
      if SHX15_2 then
        break
      end
      SHX15_2 = Wait
      SHX16_2 = 10
      SHX15_2(SHX16_2)
    end
  end
  SHX15_2 = HasNamedPtfxAssetLoaded
  SHX16_2 = SHX7_2
  SHX15_2 = SHX15_2(SHX16_2)
  if not SHX15_2 then
    SHX15_2 = RequestNamedPtfxAsset
    SHX16_2 = SHX7_2
    SHX15_2(SHX16_2)
    while true do
      SHX15_2 = HasNamedPtfxAssetLoaded
      SHX16_2 = SHX7_2
      SHX15_2 = SHX15_2(SHX16_2)
      if SHX15_2 then
        break
      end
      SHX15_2 = Wait
      SHX16_2 = 10
      SHX15_2(SHX16_2)
    end
  end
  SHX15_2 = GetPlayerPed
  SHX16_2 = GetPlayerFromServerId
  SHX17_2 = SHX0_2
  SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2 = SHX16_2(SHX17_2)
  SHX15_2 = SHX15_2(SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2)
  SHX16_2 = GetEntityCoords
  SHX17_2 = SHX15_2
  SHX16_2 = SHX16_2(SHX17_2)
  SHX17_2 = SHX1_2
  SHX18_2 = 0.0
  SHX19_2 = 0.0
  SHX20_2 = 0.0
  SHX21_2 = SHX11_2 or SHX21_2
  if not SHX11_2 then
    SHX21_2 = 4
  end
  SHX22_2 = CreateThread
  function SHX23_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3
    SHX0_3 = math
    SHX0_3 = SHX0_3.abs
    SHX1_3 = SHX16_2.x
    SHX2_3 = SHX17_2.x
    SHX1_3 = SHX1_3 - SHX2_3
    SHX0_3 = SHX0_3(SHX1_3)
    SHX1_3 = SHX21_2
    SHX0_3 = SHX0_3 * SHX1_3
    SHX1_3 = 0
    while SHX0_3 > SHX1_3 do
      SHX2_3 = SHX18_2
      SHX2_3 = SHX2_3 + 0.0
      SHX18_2 = SHX2_3
      SHX2_3 = SHX19_2
      SHX3_3 = SHX21_2
      SHX4_3 = 10
      SHX3_3 = SHX4_3 / SHX3_3
      SHX3_3 = SHX3_3 / 10
      SHX2_3 = SHX2_3 + SHX3_3
      SHX19_2 = SHX2_3
      SHX2_3 = 0.0
      SHX20_2 = SHX2_3
      SHX2_3 = PZFX
      SHX2_3 = SHX2_3.Effects
      SHX2_3 = SHX2_3.Utils
      SHX2_3 = SHX2_3.CreaEMuoviParticella
      SHX3_3 = SHX18_2
      SHX4_3 = SHX19_2
      SHX5_3 = SHX20_2
      SHX6_3 = SHX1_3
      SHX7_3 = SHX0_3
      SHX8_3 = SHX2_2
      SHX9_3 = SHX3_2
      SHX10_3 = SHX4_2
      SHX11_3 = SHX6_2
      SHX12_3 = SHX7_2
      SHX13_3 = SHX8_2
      SHX14_3 = SHX9_2
      SHX15_3 = SHX10_2
      SHX16_3 = SHX12_2
      SHX17_3 = SHX13_2
      SHX18_3 = SHX14_2
      SHX19_3 = SHX15_2
      SHX20_3 = SHX17_2
      SHX2_3(SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3)
      SHX1_3 = SHX1_3 + 1
      SHX2_3 = Wait
      SHX3_3 = 1
      SHX2_3(SHX3_3)
    end
    SHX2_3 = PZFX
    SHX2_3.DONE = true
    SHX2_3 = Wait
    SHX3_3 = 200
    SHX2_3(SHX3_3)
  end
  SHX22_2(SHX23_2)
end
SHX0_1(SHX1_1, SHX2_1)
function SHX0_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX2_2 = GetEntityCoords
  SHX3_2 = SHX0_2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = SHX1_2
  SHX4_2 = SHX3_2.x
  SHX5_2 = SHX2_2.x
  SHX4_2 = SHX4_2 - SHX5_2
  SHX5_2 = SHX3_2.y
  SHX6_2 = SHX2_2.y
  SHX5_2 = SHX5_2 - SHX6_2
  SHX6_2 = GetHeadingFromVector_2d
  SHX7_2 = SHX4_2
  SHX8_2 = SHX5_2
  SHX6_2 = SHX6_2(SHX7_2, SHX8_2)
  return SHX6_2
end
GetCoordsHeading = SHX0_1
function SHX0_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2
  SHX2_2 = GetEntityCoords
  SHX3_2 = SHX0_2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = SHX1_2
  SHX4_2 = SHX3_2.x
  SHX5_2 = SHX2_2.x
  SHX4_2 = SHX4_2 - SHX5_2
  SHX5_2 = SHX3_2.y
  SHX6_2 = SHX2_2.y
  SHX5_2 = SHX5_2 - SHX6_2
  SHX6_2 = GetHeadingFromVector_2d
  SHX7_2 = SHX4_2
  SHX8_2 = SHX5_2
  SHX6_2 = SHX6_2(SHX7_2, SHX8_2)
  SHX7_2 = SetEntityHeading
  SHX8_2 = SHX0_2
  SHX9_2 = SHX6_2
  SHX7_2(SHX8_2, SHX9_2)
end
WatchCoords = SHX0_1
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:beam2"
function SHX2_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX3_2.dict
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX3_2.dict
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX3_2.dict
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX3_2.dictEnd
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX3_2.dictEnd
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX3_2.dictEnd
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = nil
  SHX5_2 = false
  SHX6_2 = nil
  SHX7_2 = SHX3_2.npc
  if SHX7_2 then
    SHX7_2 = NetworkGetEntityIsNetworked
    SHX8_2 = SHX3_2.npc
    SHX7_2 = SHX7_2(SHX8_2)
    if SHX7_2 then
      SHX6_2 = SHX3_2.npc
  end
  else
    SHX7_2 = SHX3_2.netID
    if SHX7_2 then
      SHX7_2 = NetToPed
      SHX8_2 = SHX3_2.netID
      SHX7_2 = SHX7_2(SHX8_2)
      SHX6_2 = SHX7_2
    else
      SHX7_2 = GetPlayerPed
      SHX8_2 = GetPlayerFromServerId
      SHX9_2 = SHX0_2
      SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2 = SHX8_2(SHX9_2)
      SHX7_2 = SHX7_2(SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
      SHX6_2 = SHX7_2
    end
  end
  SHX7_2 = GetEntityCoords
  SHX8_2 = SHX6_2
  SHX7_2 = SHX7_2(SHX8_2)
  SHX4_2 = SHX7_2
  SHX7_2 = SHX3_2.pedCoords
  if SHX7_2 then
    SHX4_2 = SHX3_2.pedCoords
  end
  SHX7_2 = GetEntityForwardVector
  SHX8_2 = SHX6_2
  SHX7_2 = SHX7_2(SHX8_2)
  SHX8_2 = SHX3_2.heading
  if not SHX8_2 then
    SHX8_2 = GetEntityHeading
    SHX9_2 = SHX6_2
    SHX8_2 = SHX8_2(SHX9_2)
  end
  SHX9_2 = GetGroundZFor_3dCoord
  SHX10_2 = SHX4_2.x
  SHX11_2 = SHX4_2.y
  SHX12_2 = SHX4_2.z
  SHX12_2 = SHX12_2 + 1.0
  SHX9_2, SHX10_2 = SHX9_2(SHX10_2, SHX11_2, SHX12_2)
  SHX11_2 = lib
  SHX11_2 = SHX11_2.requestModel
  SHX12_2 = "mp_f_freemode_01"
  SHX11_2 = SHX11_2(SHX12_2)
  SHX12_2 = nil
  SHX13_2 = CreatePed
  SHX14_2 = 0
  SHX15_2 = SHX11_2
  SHX16_2 = SHX4_2.x
  SHX17_2 = SHX4_2.y
  SHX18_2 = SHX10_2 + 0.1
  SHX19_2 = SHX8_2
  SHX20_2 = 0
  SHX21_2 = false
  SHX22_2 = true
  SHX13_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
  SHX12_2 = SHX13_2
  SHX13_2 = SetEntityHeading
  SHX14_2 = SHX12_2
  SHX15_2 = SHX8_2
  SHX13_2(SHX14_2, SHX15_2)
  SHX13_2 = WatchCoords
  SHX14_2 = SHX12_2
  SHX15_2 = SHX2_2
  SHX13_2(SHX14_2, SHX15_2)
  SHX13_2 = FreezeEntityPosition
  SHX14_2 = SHX12_2
  SHX15_2 = true
  SHX13_2(SHX14_2, SHX15_2)
  SHX13_2 = SetEntityCollision
  SHX14_2 = SHX12_2
  SHX15_2 = false
  SHX16_2 = false
  SHX13_2(SHX14_2, SHX15_2, SHX16_2)
  SHX13_2 = SetEntityVisible
  SHX14_2 = SHX12_2
  SHX15_2 = false
  SHX16_2 = 0
  SHX13_2(SHX14_2, SHX15_2, SHX16_2)
  if SHX1_2 then
    SHX13_2 = GetEntityCoords
    SHX14_2 = SHX1_2
    SHX13_2 = SHX13_2(SHX14_2)
    SHX2_2 = SHX13_2
  else
    SHX13_2 = GetGroundZFor_3dCoord
    SHX14_2 = SHX2_2.x
    SHX15_2 = SHX2_2.y
    SHX16_2 = SHX2_2.z
    SHX16_2 = SHX16_2 + 1.0
    SHX13_2, SHX14_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2)
    SHX5_2 = true
    SHX15_2 = lib
    SHX15_2 = SHX15_2.requestModel
    SHX16_2 = "mp_f_freemode_01"
    SHX15_2 = SHX15_2(SHX16_2)
    SHX16_2 = CreatePed
    SHX17_2 = 0
    SHX18_2 = SHX15_2
    SHX19_2 = SHX2_2.x
    SHX20_2 = SHX2_2.y
    SHX21_2 = SHX14_2 + 1.0
    SHX22_2 = 1
    SHX23_2 = 0
    SHX24_2 = false
    SHX25_2 = true
    SHX16_2 = SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    SHX1_2 = SHX16_2
    SHX16_2 = SetEntityNoCollisionEntity
    SHX17_2 = cache
    SHX17_2 = SHX17_2.ped
    SHX18_2 = SHX1_2
    SHX19_2 = true
    SHX16_2(SHX17_2, SHX18_2, SHX19_2)
    SHX16_2 = SetEntityNoCollisionEntity
    SHX17_2 = SHX1_2
    SHX18_2 = cache
    SHX18_2 = SHX18_2.ped
    SHX19_2 = true
    SHX16_2(SHX17_2, SHX18_2, SHX19_2)
    SHX16_2 = FreezeEntityPosition
    SHX17_2 = SHX1_2
    SHX18_2 = true
    SHX16_2(SHX17_2, SHX18_2)
    SHX16_2 = SetEntityVisible
    SHX17_2 = SHX1_2
    SHX18_2 = false
    SHX19_2 = 0
    SHX16_2(SHX17_2, SHX18_2, SHX19_2)
  end
  SHX13_2 = GetEntityCoords
  SHX14_2 = SHX12_2
  SHX13_2 = SHX13_2(SHX14_2)
  SHX14_2 = vec3
  SHX15_2 = SHX13_2.x
  SHX16_2 = SHX13_2.y
  SHX17_2 = SHX13_2.z
  SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2)
  SHX4_2 = SHX14_2
  SHX14_2 = 0.0
  SHX15_2 = 0.0
  SHX16_2 = 0.0
  SHX17_2 = SHX3_2.latency
  if not SHX17_2 then
    SHX17_2 = 4
  end
  SHX18_2 = CreateThread
  function SHX19_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3
    SHX0_3 = SHX4_2
    SHX1_3 = SHX2_2
    SHX0_3 = SHX0_3 - SHX1_3
    SHX0_3 = #SHX0_3
    SHX1_3 = 10.0
    SHX2_3 = 0
    SHX3_3 = SHX17_2
    SHX0_3 = SHX0_3 * SHX3_3
    SHX3_3 = SHX0_3 / 4
    SHX4_3 = SHX0_3 / 2
    while SHX2_3 < SHX0_3 do
      SHX5_3 = SHX14_2
      SHX5_3 = SHX5_3 + 0.0
      SHX14_2 = SHX5_3
      SHX5_3 = SHX15_2
      SHX6_3 = SHX17_2
      SHX6_3 = SHX1_3 / SHX6_3
      SHX6_3 = SHX6_3 / 10
      SHX5_3 = SHX5_3 + SHX6_3
      SHX15_2 = SHX5_3
      SHX5_3 = SHX3_2.wave
      if SHX5_3 then
        if SHX2_3 > 0.0 and SHX2_3 < SHX3_3 then
          SHX5_3 = SHX16_2
          SHX5_3 = SHX5_3 + 0.2
          SHX16_2 = SHX5_3
        end
        if SHX2_3 > SHX3_3 and SHX2_3 < SHX4_3 then
          SHX5_3 = SHX16_2
          SHX5_3 = SHX5_3 - 0.2
          SHX16_2 = SHX5_3
        end
      end
      SHX5_3 = SHX16_2
      SHX5_3 = SHX5_3 + 0.0
      SHX16_2 = SHX5_3
      SHX5_3 = PZFX
      SHX5_3 = SHX5_3.Effects
      SHX5_3 = SHX5_3.Utils
      SHX5_3 = SHX5_3.CreaEMuoviParticella3
      SHX6_3 = SHX14_2
      SHX7_3 = SHX15_2
      SHX8_3 = SHX16_2
      SHX9_3 = SHX2_3
      SHX10_3 = SHX0_3
      SHX11_3 = SHX3_2.dict
      SHX12_3 = SHX3_2.particle
      SHX13_3 = SHX3_2.size
      SHX14_3 = SHX3_2.rgb
      SHX15_3 = SHX3_2.dictEnd
      SHX16_3 = SHX3_2.particleEnd
      SHX17_3 = SHX3_2.sizePend
      SHX18_3 = SHX3_2.rgbPend
      SHX19_3 = SHX3_2.sound
      SHX20_3 = SHX3_2.alpha1
      SHX21_3 = SHX3_2.alpha2
      SHX22_3 = SHX12_2
      SHX23_3 = SHX6_2
      SHX24_3 = SHX2_2
      SHX5_3(SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3)
      SHX2_3 = SHX2_3 + 1
      SHX5_3 = Wait
      SHX6_3 = 1
      SHX5_3(SHX6_3)
    end
    SHX5_3 = SHX5_2
    if SHX5_3 then
      SHX5_3 = DeletePed
      SHX6_3 = SHX1_2
      SHX5_3(SHX6_3)
    end
    SHX5_3 = DeletePed
    SHX6_3 = SHX12_2
    SHX5_3(SHX6_3)
    SHX5_3 = PZFX
    SHX5_3.DONE = true
    SHX5_3 = SHX3_2.npc
    if SHX5_3 then
      SHX5_3 = SHX3_2.netID
      if not SHX5_3 then
        SHX5_3 = PedToNet
        SHX6_3 = SHX3_2.npc
        SHX5_3 = SHX5_3(SHX6_3)
      end
      SHX6_3 = Config
      SHX6_3 = SHX6_3.Debug
      if SHX6_3 then
        SHX6_3 = print
        SHX7_3 = "PZFX NPC : DONE "
        SHX8_3 = SHX5_3
        SHX6_3(SHX7_3, SHX8_3)
      end
      SHX6_3 = PZFX
      SHX6_3 = SHX6_3.Npc
      SHX6_3[SHX5_3] = true
    end
  end
  SHX18_2(SHX19_2)
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = false
SHX1_1 = RegisterNetEvent
SHX2_1 = "pzfx:beameyes"
function SHX3_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX3_2.dict
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX3_2.dict
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX3_2.dict
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = nil
  SHX5_2 = SHX3_2.npc
  if SHX5_2 then
    SHX4_2 = SHX3_2.npc
  else
    SHX5_2 = GetPlayerPed
    SHX6_2 = GetPlayerFromServerId
    SHX7_2 = SHX0_2
    SHX6_2, SHX7_2 = SHX6_2(SHX7_2)
    SHX5_2 = SHX5_2(SHX6_2, SHX7_2)
    SHX4_2 = SHX5_2
  end
  SHX5_2 = SHX4_2
  SHX6_2 = CreateThread
  function SHX7_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3
    SHX0_3 = true
    SHX0_1 = SHX0_3
    SHX0_3 = SetTimeout
    SHX1_3 = SHX3_2.hitduration
    function SHX2_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4
      SHX0_4 = false
      SHX0_1 = SHX0_4
    end
    SHX0_3(SHX1_3, SHX2_3)
    SHX0_3 = PZFX
    SHX0_3 = SHX0_3.Effects
    SHX0_3 = SHX0_3.ExplosionHitInLine
    SHX1_3 = SHX5_2
    SHX2_3 = SHX3_2
    SHX0_3(SHX1_3, SHX2_3)
    while true do
      SHX0_3 = SHX0_1
      if not SHX0_3 then
        break
      end
      SHX0_3 = Wait
      SHX1_3 = 10
      SHX0_3(SHX1_3)
    end
    SHX0_3 = PZFX
    SHX0_3.DONE = true
    SHX0_3 = SHX3_2.npc
    if SHX0_3 then
      SHX0_3 = PedToNet
      SHX1_3 = SHX3_2.npc
      SHX0_3 = SHX0_3(SHX1_3)
      SHX1_3 = Config
      SHX1_3 = SHX1_3.Debug
      if SHX1_3 then
        SHX1_3 = print
        SHX2_3 = "PZFX NPC : DONE "
        SHX3_3 = SHX0_3
        SHX1_3(SHX2_3, SHX3_3)
      end
      SHX1_3 = PZFX
      SHX1_3 = SHX1_3.Npc
      SHX1_3[SHX0_3] = true
    end
    SHX0_3 = {}
    FIRED_PED = SHX0_3
  end
  SHX6_2(SHX7_2)
end
SHX1_1(SHX2_1, SHX3_1)
SHX1_1 = false
SHX2_1 = RegisterNetEvent
SHX3_1 = "pzfx:raycastdmg"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX3_2.dict
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX3_2.dict
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX3_2.dict
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = nil
  SHX5_2 = SHX3_2.npc
  if SHX5_2 then
    SHX4_2 = SHX3_2.npc
  else
    SHX5_2 = GetPlayerPed
    SHX6_2 = GetPlayerFromServerId
    SHX7_2 = SHX0_2
    SHX6_2, SHX7_2 = SHX6_2(SHX7_2)
    SHX5_2 = SHX5_2(SHX6_2, SHX7_2)
    SHX4_2 = SHX5_2
  end
  SHX5_2 = SHX4_2
  SHX6_2 = CreateThread
  function SHX7_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3
    SHX0_3 = true
    SHX1_1 = SHX0_3
    SHX0_3 = SetTimeout
    SHX1_3 = SHX3_2.hitduration
    function SHX2_3()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_4, SHX1_4
      SHX0_4 = false
      SHX1_1 = SHX0_4
    end
    SHX0_3(SHX1_3, SHX2_3)
    SHX0_3 = PZFX
    SHX0_3 = SHX0_3.Effects
    SHX0_3 = SHX0_3.ExplosionHitOnCoords
    SHX1_3 = SHX5_2
    SHX2_3 = SHX3_2
    SHX0_3(SHX1_3, SHX2_3)
    while true do
      SHX0_3 = SHX1_1
      if not SHX0_3 then
        break
      end
      SHX0_3 = Wait
      SHX1_3 = 10
      SHX0_3(SHX1_3)
    end
    SHX0_3 = PZFX
    SHX0_3.DONE = true
    SHX0_3 = SHX3_2.npc
    if SHX0_3 then
      SHX0_3 = PedToNet
      SHX1_3 = SHX3_2.npc
      SHX0_3 = SHX0_3(SHX1_3)
      SHX1_3 = Config
      SHX1_3 = SHX1_3.Debug
      if SHX1_3 then
        SHX1_3 = print
        SHX2_3 = "PZFX NPC : DONE "
        SHX3_3 = SHX0_3
        SHX1_3(SHX2_3, SHX3_3)
      end
      SHX1_3 = PZFX
      SHX1_3 = SHX1_3.Npc
      SHX1_3[SHX0_3] = true
    end
  end
  SHX6_2(SHX7_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterNetEvent
SHX3_1 = "pzfx:drain"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX3_2.dict
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX3_2.dict
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX3_2.dict
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX3_2.dictEnd
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX3_2.dictEnd
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX3_2.dictEnd
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = nil
  SHX5_2 = false
  if SHX1_2 then
    SHX6_2 = GetEntityCoords
    SHX7_2 = SHX1_2
    SHX6_2 = SHX6_2(SHX7_2)
    SHX2_2 = SHX6_2
  else
    SHX5_2 = true
    SHX6_2 = lib
    SHX6_2 = SHX6_2.requestModel
    SHX7_2 = "mp_f_freemode_01"
    SHX6_2 = SHX6_2(SHX7_2)
    SHX7_2 = CreatePed
    SHX8_2 = 0
    SHX9_2 = SHX6_2
    SHX10_2 = SHX2_2.x
    SHX11_2 = SHX2_2.y
    SHX12_2 = SHX2_2.z
    SHX13_2 = 1
    SHX14_2 = 0
    SHX15_2 = false
    SHX16_2 = true
    SHX7_2 = SHX7_2(SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2)
    SHX1_2 = SHX7_2
    SHX7_2 = SetEntityVisible
    SHX8_2 = SHX1_2
    SHX9_2 = false
    SHX10_2 = 0
    SHX7_2(SHX8_2, SHX9_2, SHX10_2)
  end
  SHX6_2 = GetEntityCoords
  SHX7_2 = cache
  SHX7_2 = SHX7_2.ped
  SHX6_2 = SHX6_2(SHX7_2)
  SHX7_2 = {}
  SHX8_2 = SHX6_2.x
  SHX7_2.x = SHX8_2
  SHX8_2 = SHX6_2.y
  SHX7_2.y = SHX8_2
  SHX8_2 = SHX6_2.z
  SHX7_2.z = SHX8_2
  SHX4_2 = SHX7_2
  SHX7_2 = 0.0
  SHX8_2 = 0.0
  SHX9_2 = 0.0
  SHX10_2 = SHX3_2.latency
  if not SHX10_2 then
    SHX10_2 = 4
  end
  SHX11_2 = CreateThread
  function SHX12_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3
    SHX0_3 = math
    SHX0_3 = SHX0_3.abs
    SHX1_3 = SHX2_2.x
    SHX2_3 = SHX4_2.x
    SHX1_3 = SHX1_3 - SHX2_3
    SHX0_3 = SHX0_3(SHX1_3)
    SHX1_3 = SHX10_2
    SHX0_3 = SHX0_3 * SHX1_3
    SHX1_3 = 0
    SHX2_3 = TaskLookAtEntity
    SHX3_3 = SHX1_2
    SHX4_3 = cache
    SHX4_3 = SHX4_3.ped
    SHX2_3(SHX3_3, SHX4_3)
    while SHX0_3 > SHX1_3 do
      SHX2_3 = SHX7_2
      SHX2_3 = SHX2_3 + 0.0
      SHX7_2 = SHX2_3
      SHX2_3 = SHX8_2
      SHX3_3 = SHX10_2
      SHX4_3 = 10
      SHX3_3 = SHX4_3 / SHX3_3
      SHX3_3 = SHX3_3 / 10
      SHX2_3 = SHX2_3 + SHX3_3
      SHX8_2 = SHX2_3
      SHX2_3 = SHX9_2
      SHX2_3 = SHX2_3 + 0.0
      SHX9_2 = SHX2_3
      SHX2_3 = PZFX
      SHX2_3 = SHX2_3.Effects
      SHX2_3 = SHX2_3.Utils
      SHX2_3 = SHX2_3.DrainParticle
      SHX3_3 = SHX7_2
      SHX4_3 = SHX8_2
      SHX5_3 = SHX9_2
      SHX6_3 = SHX1_3
      SHX7_3 = SHX0_3
      SHX8_3 = SHX3_2.dict
      SHX9_3 = SHX3_2.particle
      SHX10_3 = SHX3_2.size
      SHX11_3 = SHX3_2.rgb
      SHX12_3 = SHX3_2.dictEnd
      SHX13_3 = SHX3_2.particleEnd
      SHX14_3 = SHX3_2.sizePend
      SHX15_3 = SHX3_2.rgbPend
      SHX16_3 = SHX3_2.sound
      SHX17_3 = SHX3_2.alpha1
      SHX18_3 = SHX3_2.alpha2
      SHX19_3 = cache
      SHX19_3 = SHX19_3.ped
      SHX20_3 = SHX1_2
      SHX21_3 = SHX4_2
      SHX2_3(SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3)
      SHX1_3 = SHX1_3 + 1
      SHX2_3 = Wait
      SHX3_3 = 1
      SHX2_3(SHX3_3)
    end
    SHX2_3 = SHX5_2
    if SHX2_3 then
      SHX2_3 = DeletePed
      SHX3_3 = SHX1_2
      SHX2_3(SHX3_3)
    end
    SHX2_3 = PZFX
    SHX2_3.DONE = true
  end
  SHX11_2(SHX12_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterNetEvent
SHX3_1 = "pzfx:meteora"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX3_2.dict
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX3_2.dict
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX3_2.dict
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX3_2.dictEnd
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX3_2.dictEnd
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX3_2.dictEnd
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = nil
  SHX5_2 = true
  SHX6_2 = nil
  SHX7_2 = SHX3_2.npc
  if SHX7_2 then
    SHX6_2 = SHX3_2.npc
  else
    SHX7_2 = GetPlayerPed
    SHX8_2 = GetPlayerFromServerId
    SHX9_2 = SHX0_2
    SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2 = SHX8_2(SHX9_2)
    SHX7_2 = SHX7_2(SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2)
    SHX6_2 = SHX7_2
  end
  if SHX1_2 then
    SHX7_2 = GetEntityCoords
    SHX8_2 = SHX1_2
    SHX7_2 = SHX7_2(SHX8_2)
    SHX4_2 = SHX7_2
  else
    SHX5_2 = true
    SHX7_2 = lib
    SHX7_2 = SHX7_2.requestModel
    SHX8_2 = "a_c_chickenhawk"
    SHX7_2 = SHX7_2(SHX8_2)
    SHX8_2 = CreatePed
    SHX9_2 = 0
    SHX10_2 = SHX7_2
    SHX11_2 = SHX2_2.x
    SHX12_2 = SHX2_2.y
    SHX13_2 = SHX2_2.z
    SHX14_2 = 1
    SHX15_2 = 0
    SHX16_2 = false
    SHX17_2 = true
    SHX8_2 = SHX8_2(SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2)
    SHX1_2 = SHX8_2
    SHX8_2 = SetEntityVisible
    SHX9_2 = SHX1_2
    SHX10_2 = false
    SHX11_2 = 0
    SHX8_2(SHX9_2, SHX10_2, SHX11_2)
    SHX8_2 = SetAmbientVoiceName
    SHX9_2 = SHX1_2
    SHX10_2 = "NULL"
    SHX8_2(SHX9_2, SHX10_2)
    SHX8_2 = StopPedSpeaking
    SHX9_2 = SHX1_2
    SHX10_2 = true
    SHX8_2(SHX9_2, SHX10_2)
    SHX8_2 = DisablePedPainAudio
    SHX9_2 = SHX1_2
    SHX10_2 = true
    SHX8_2(SHX9_2, SHX10_2)
    SHX8_2 = GetEntityCoords
    SHX9_2 = SHX1_2
    SHX8_2 = SHX8_2(SHX9_2)
    SHX4_2 = SHX8_2
  end
  SHX7_2 = 12.0
  SHX8_2 = {}
  SHX9_2 = SHX4_2.x
  SHX9_2 = SHX9_2 + SHX7_2
  SHX8_2.x = SHX9_2
  SHX9_2 = SHX4_2.y
  SHX8_2.y = SHX9_2
  SHX9_2 = SHX4_2.z
  SHX8_2.z = SHX9_2
  SHX4_2 = SHX8_2
  SHX8_2 = 0.0
  SHX9_2 = 0.0
  SHX10_2 = SHX3_2.latency
  if not SHX10_2 then
    SHX10_2 = 4
  end
  SHX11_2 = CreateThread
  function SHX12_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3
    SHX0_3 = SHX3_2.delay
    if not SHX0_3 then
      SHX0_3 = nil
    end
    SHX1_3 = SHX3_2.delay2
    if not SHX1_3 then
      SHX1_3 = nil
    end
    SHX2_3 = math
    SHX2_3 = SHX2_3.abs
    SHX3_3 = SHX4_2.x
    SHX4_3 = SHX2_2.x
    SHX3_3 = SHX3_3 - SHX4_3
    SHX2_3 = SHX2_3(SHX3_3)
    SHX3_3 = SHX2_3
    SHX4_3 = SHX10_2
    SHX2_3 = SHX2_3 * SHX4_3
    SHX4_3 = 0
    while SHX2_3 > SHX4_3 do
      SHX5_3 = SHX8_2
      SHX5_3 = SHX5_3 + 0.0
      SHX8_2 = SHX5_3
      SHX5_3 = SHX9_2
      SHX5_3 = SHX5_3 + 0.0
      SHX9_2 = SHX5_3
      SHX5_3 = SHX10_2
      SHX6_3 = 10
      SHX5_3 = SHX6_3 / SHX5_3
      SHX5_3 = SHX5_3 / 10
      SHX3_3 = SHX3_3 - SHX5_3
      SHX5_3 = PZFX
      SHX5_3 = SHX5_3.Effects
      SHX5_3 = SHX5_3.Utils
      SHX5_3 = SHX5_3.CreaEMuoviParticella2
      SHX6_3 = SHX8_2
      SHX7_3 = SHX9_2
      SHX8_3 = SHX3_3
      SHX9_3 = SHX4_3
      SHX10_3 = SHX2_3
      SHX11_3 = SHX3_2.dict
      SHX12_3 = SHX3_2.particle
      SHX13_3 = SHX3_2.size
      SHX14_3 = SHX3_2.rgb
      SHX15_3 = SHX3_2.dictEnd
      SHX16_3 = SHX3_2.particleEnd
      SHX17_3 = SHX3_2.sizePend
      SHX18_3 = SHX3_2.rgbPend
      SHX19_3 = SHX3_2.sound
      SHX20_3 = SHX3_2.alpha1
      SHX21_3 = SHX3_2.alpha2
      SHX22_3 = SHX1_2
      SHX23_3 = SHX6_2
      SHX24_3 = SHX4_2
      SHX25_3 = SHX0_3
      SHX26_3 = SHX1_3
      SHX5_3(SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3)
      SHX4_3 = SHX4_3 + 1
      SHX5_3 = Wait
      SHX6_3 = 1
      SHX5_3(SHX6_3)
    end
    SHX5_3 = SHX5_2
    if SHX5_3 then
      if SHX1_3 then
        SHX5_3 = SetTimeout
        SHX6_3 = SHX1_3
        function SHX7_3()
          -- [AI CLEANUP] Decompiled Lua - Fix these:
          -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
          -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
          -- 3. Replace goto/label with while/repeat-until where possible
          -- 4. Remove decompiler comments, add meaningful ones
          -- 5. Fix indentation and formatting
          
          local SHX0_4, SHX1_4
          SHX0_4 = DeletePed
          SHX1_4 = SHX1_2
          SHX0_4(SHX1_4)
        end
        SHX5_3(SHX6_3, SHX7_3)
      else
        SHX5_3 = DeletePed
        SHX6_3 = SHX1_2
        SHX5_3(SHX6_3)
      end
    end
    SHX5_3 = PZFX
    SHX5_3.DONE = true
    SHX5_3 = SHX3_2.npc
    if SHX5_3 then
      SHX5_3 = PedToNet
      SHX6_3 = SHX3_2.npc
      SHX5_3 = SHX5_3(SHX6_3)
      SHX6_3 = Config
      SHX6_3 = SHX6_3.Debug
      if SHX6_3 then
        SHX6_3 = print
        SHX7_3 = "PZFX NPC : DONE "
        SHX8_3 = SHX5_3
        SHX6_3(SHX7_3, SHX8_3)
      end
      SHX6_3 = PZFX
      SHX6_3 = SHX6_3.Npc
      SHX6_3[SHX5_3] = true
    end
  end
  SHX11_2(SHX12_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterNetEvent
SHX3_1 = "pzfx:vulcano"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX3_2.dict
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX3_2.dict
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX3_2.dict
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX3_2.dictEnd
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX3_2.dictEnd
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX3_2.dictEnd
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = nil
  SHX5_2 = true
  SHX6_2 = GetPlayerPed
  SHX7_2 = GetPlayerFromServerId
  SHX8_2 = SHX0_2
  SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2 = SHX7_2(SHX8_2)
  SHX6_2 = SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2)
  if SHX1_2 then
    SHX7_2 = GetEntityCoords
    SHX8_2 = SHX1_2
    SHX7_2 = SHX7_2(SHX8_2)
    SHX4_2 = SHX7_2
  else
    SHX5_2 = true
    SHX7_2 = lib
    SHX7_2 = SHX7_2.requestModel
    SHX8_2 = "a_c_chickenhawk"
    SHX7_2 = SHX7_2(SHX8_2)
    SHX8_2 = CreatePed
    SHX9_2 = 0
    SHX10_2 = SHX7_2
    SHX11_2 = SHX2_2.x
    SHX12_2 = SHX2_2.y
    SHX13_2 = SHX2_2.z
    SHX14_2 = 1
    SHX15_2 = 0
    SHX16_2 = false
    SHX17_2 = true
    SHX8_2 = SHX8_2(SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2)
    SHX1_2 = SHX8_2
    SHX8_2 = SetEntityVisible
    SHX9_2 = SHX1_2
    SHX10_2 = false
    SHX11_2 = 0
    SHX8_2(SHX9_2, SHX10_2, SHX11_2)
    SHX8_2 = SetEntityCollision
    SHX9_2 = SHX1_2
    SHX10_2 = false
    SHX11_2 = false
    SHX8_2(SHX9_2, SHX10_2, SHX11_2)
    SHX8_2 = FreezeEntityPosition
    SHX9_2 = SHX1_2
    SHX10_2 = true
    SHX8_2(SHX9_2, SHX10_2)
    SHX8_2 = GetEntityCoords
    SHX9_2 = SHX1_2
    SHX8_2 = SHX8_2(SHX9_2)
    SHX4_2 = SHX8_2
  end
  SHX7_2 = SHX3_2.offsetX
  if not SHX7_2 then
    SHX7_2 = 12.0
  end
  SHX8_2 = {}
  SHX9_2 = SHX4_2.x
  SHX9_2 = SHX9_2 + SHX7_2
  SHX8_2.x = SHX9_2
  SHX9_2 = SHX4_2.y
  SHX8_2.y = SHX9_2
  SHX9_2 = SHX4_2.z
  SHX8_2.z = SHX9_2
  SHX4_2 = SHX8_2
  SHX8_2 = 0.0
  SHX9_2 = 0.0
  SHX10_2 = SHX3_2.latency
  if not SHX10_2 then
    SHX10_2 = 4
  end
  SHX11_2 = CreateThread
  function SHX12_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3
    SHX0_3 = math
    SHX0_3 = SHX0_3.abs
    SHX1_3 = SHX4_2.x
    SHX2_3 = SHX2_2.x
    SHX1_3 = SHX1_3 - SHX2_3
    SHX0_3 = SHX0_3(SHX1_3)
    SHX1_3 = 0.0
    SHX2_3 = 0
    while SHX0_3 > SHX2_3 do
      SHX3_3 = SHX8_2
      SHX3_3 = SHX3_3 + 0.0
      SHX8_2 = SHX3_3
      SHX3_3 = SHX9_2
      SHX4_3 = SHX3_2.radius
      SHX5_3 = math
      SHX5_3 = SHX5_3.sin
      SHX6_3 = SHX3_2.hight
      SHX6_3 = SHX2_3 * SHX6_3
      SHX5_3 = SHX5_3(SHX6_3)
      SHX4_3 = SHX4_3 * SHX5_3
      SHX3_3 = SHX3_3 + SHX4_3
      SHX9_2 = SHX3_3
      SHX3_3 = SHX10_2
      SHX4_3 = 10
      SHX3_3 = SHX4_3 / SHX3_3
      SHX3_3 = SHX3_3 / 10
      SHX1_3 = SHX1_3 + SHX3_3
      SHX3_3 = PZFX
      SHX3_3 = SHX3_3.Effects
      SHX3_3 = SHX3_3.Utils
      SHX3_3 = SHX3_3.CreaEMuoviParticella2
      SHX4_3 = SHX8_2
      SHX5_3 = SHX9_2
      SHX6_3 = SHX1_3
      SHX7_3 = SHX2_3
      SHX8_3 = SHX0_3
      SHX9_3 = SHX3_2.dict
      SHX10_3 = SHX3_2.particle
      SHX11_3 = SHX3_2.size
      SHX12_3 = SHX3_2.rgb
      SHX13_3 = SHX3_2.dictEnd
      SHX14_3 = SHX3_2.particleEnd
      SHX15_3 = SHX3_2.sizePend
      SHX16_3 = SHX3_2.rgbPend
      SHX17_3 = SHX3_2.sound
      SHX18_3 = SHX3_2.alpha1
      SHX19_3 = SHX3_2.alpha2
      SHX20_3 = SHX1_2
      SHX21_3 = SHX6_2
      SHX22_3 = SHX4_2
      SHX3_3(SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3)
      SHX2_3 = SHX2_3 + 0.1
      SHX3_3 = Wait
      SHX4_3 = 1
      SHX3_3(SHX4_3)
    end
    SHX3_3 = SHX5_2
    if SHX3_3 then
      SHX3_3 = DeletePed
      SHX4_3 = SHX1_2
      SHX3_3(SHX4_3)
    end
    SHX3_3 = PZFX
    SHX3_3.DONE = true
  end
  SHX11_2(SHX12_2)
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterNetEvent
SHX3_1 = "pzfx:hands"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2
  SHX3_2 = HasNamedPtfxAssetLoaded
  SHX4_2 = SHX2_2.dict
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    SHX3_2 = RequestNamedPtfxAsset
    SHX4_2 = SHX2_2.dict
    SHX3_2(SHX4_2)
    while true do
      SHX3_2 = HasNamedPtfxAssetLoaded
      SHX4_2 = SHX2_2.dict
      SHX3_2 = SHX3_2(SHX4_2)
      if SHX3_2 then
        break
      end
      SHX3_2 = Wait
      SHX4_2 = 10
      SHX3_2(SHX4_2)
    end
  end
  if SHX1_2 then
    SHX0_2 = SHX1_2
  end
  SHX3_2 = nil
  SHX4_2 = SHX2_2.npc
  if SHX4_2 then
    SHX3_2 = SHX2_2.npc
  else
    SHX4_2 = GetPlayerPed
    SHX5_2 = GetPlayerFromServerId
    SHX6_2 = SHX0_2
    SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX5_2(SHX6_2)
    SHX4_2 = SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX3_2 = SHX4_2
  end
  SHX4_2 = GetPedBoneIndex
  SHX5_2 = SHX3_2
  SHX6_2 = 28422
  SHX4_2 = SHX4_2(SHX5_2, SHX6_2)
  SHX5_2 = GetPedBoneIndex
  SHX6_2 = SHX3_2
  SHX7_2 = 60309
  SHX5_2 = SHX5_2(SHX6_2, SHX7_2)
  SHX6_2 = {}
  SHX7_2 = SHX2_2.offset
  if not SHX7_2 then
    SHX7_2 = {}
    SHX7_2.x = 0.0
    SHX7_2.y = 0.0
    SHX7_2.z = 0.0
  end
  SHX8_2 = SHX2_2.rot
  if not SHX8_2 then
    SHX8_2 = {}
    SHX8_2.x = 0.0
    SHX8_2.y = 0.0
    SHX8_2.z = 0.0
  end
  SHX9_2 = Config
  SHX9_2 = SHX9_2.Debug
  if SHX9_2 then
    SHX9_2 = print
    SHX10_2 = "[PZFX - offset]"
    SHX11_2 = json
    SHX11_2 = SHX11_2.encode
    SHX12_2 = SHX7_2
    SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX11_2(SHX12_2)
    SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX9_2 = print
    SHX10_2 = "[PZFX - fxRot]"
    SHX11_2 = json
    SHX11_2 = SHX11_2.encode
    SHX12_2 = SHX8_2
    SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX11_2(SHX12_2)
    SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
  end
  SHX9_2 = SHX2_2.left
  if SHX9_2 then
    SHX9_2 = UseParticleFxAsset
    SHX10_2 = SHX2_2.dict
    SHX9_2(SHX10_2)
    SHX9_2 = StartParticleFxLoopedOnEntityBone
    SHX10_2 = SHX2_2.particle
    SHX11_2 = SHX3_2
    SHX12_2 = SHX7_2.x
    SHX13_2 = SHX7_2.y
    SHX14_2 = SHX7_2.z
    SHX15_2 = SHX8_2.x
    SHX16_2 = SHX8_2.y
    SHX17_2 = SHX8_2.z
    SHX18_2 = SHX4_2
    SHX19_2 = SHX2_2.size
    SHX20_2 = false
    SHX21_2 = false
    SHX22_2 = false
    SHX9_2 = SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX10_2 = SHX2_2.rgb
    if SHX10_2 then
      SHX10_2 = SetParticleFxLoopedColour
      SHX11_2 = SHX9_2
      SHX12_2 = SHX2_2.rgb
      SHX12_2 = SHX12_2.r
      SHX13_2 = SHX2_2.rgb
      SHX13_2 = SHX13_2.g
      SHX14_2 = SHX2_2.rgb
      SHX14_2 = SHX14_2.b
      SHX15_2 = false
      SHX10_2(SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2)
    end
    SHX10_2 = SetParticleFxLoopedAlpha
    SHX11_2 = SHX9_2
    SHX12_2 = SHX2_2.alpha
    SHX10_2(SHX11_2, SHX12_2)
    SHX10_2 = table
    SHX10_2 = SHX10_2.insert
    SHX11_2 = SHX6_2
    SHX12_2 = SHX9_2
    SHX10_2(SHX11_2, SHX12_2)
  end
  SHX9_2 = SHX2_2.right
  if SHX9_2 then
    SHX9_2 = UseParticleFxAsset
    SHX10_2 = SHX2_2.dict
    SHX9_2(SHX10_2)
    SHX9_2 = StartParticleFxLoopedOnEntityBone
    SHX10_2 = SHX2_2.particle
    SHX11_2 = SHX3_2
    SHX12_2 = SHX7_2.x
    SHX13_2 = SHX7_2.y
    SHX14_2 = SHX7_2.z
    SHX15_2 = SHX8_2.x
    SHX16_2 = SHX8_2.y
    SHX17_2 = SHX8_2.z
    SHX18_2 = SHX5_2
    SHX19_2 = SHX2_2.size
    SHX20_2 = false
    SHX21_2 = false
    SHX22_2 = false
    SHX9_2 = SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX10_2 = SHX2_2.rgb
    if SHX10_2 then
      SHX10_2 = SetParticleFxLoopedColour
      SHX11_2 = SHX9_2
      SHX12_2 = SHX2_2.rgb
      SHX12_2 = SHX12_2.r
      SHX13_2 = SHX2_2.rgb
      SHX13_2 = SHX13_2.g
      SHX14_2 = SHX2_2.rgb
      SHX14_2 = SHX14_2.b
      SHX15_2 = false
      SHX10_2(SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2)
    end
    SHX10_2 = SetParticleFxLoopedAlpha
    SHX11_2 = SHX9_2
    SHX12_2 = SHX2_2.alpha
    SHX10_2(SHX11_2, SHX12_2)
    SHX10_2 = table
    SHX10_2 = SHX10_2.insert
    SHX11_2 = SHX6_2
    SHX12_2 = SHX9_2
    SHX10_2(SHX11_2, SHX12_2)
  end
  SHX9_2 = SHX2_2.duration
  if nil == SHX9_2 then
  else
    SHX9_2 = SetTimeout
    SHX10_2 = SHX2_2.duration
    function SHX11_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3
      SHX0_3 = pairs
      SHX1_3 = SHX6_2
      SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
      for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
        SHX6_3 = StopParticleFxLooped
        SHX7_3 = SHX5_3
        SHX8_3 = 0
        SHX6_3(SHX7_3, SHX8_3)
        SHX6_3 = RemoveParticleFx
        SHX7_3 = SHX5_3
        SHX8_3 = true
        SHX6_3(SHX7_3, SHX8_3)
      end
    end
    SHX9_2(SHX10_2, SHX11_2)
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterNetEvent
SHX3_1 = "pzfx:foots"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2
  SHX3_2 = HasNamedPtfxAssetLoaded
  SHX4_2 = SHX2_2.dict
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    SHX3_2 = RequestNamedPtfxAsset
    SHX4_2 = SHX2_2.dict
    SHX3_2(SHX4_2)
    while true do
      SHX3_2 = HasNamedPtfxAssetLoaded
      SHX4_2 = SHX2_2.dict
      SHX3_2 = SHX3_2(SHX4_2)
      if SHX3_2 then
        break
      end
      SHX3_2 = Wait
      SHX4_2 = 10
      SHX3_2(SHX4_2)
    end
  end
  if SHX1_2 then
    SHX0_2 = SHX1_2
  end
  SHX3_2 = GetPlayerPed
  SHX4_2 = GetPlayerFromServerId
  SHX5_2 = SHX0_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX4_2(SHX5_2)
  SHX3_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
  SHX4_2 = GetPedBoneIndex
  SHX5_2 = SHX3_2
  SHX6_2 = 52301
  SHX4_2 = SHX4_2(SHX5_2, SHX6_2)
  SHX5_2 = GetPedBoneIndex
  SHX6_2 = SHX3_2
  SHX7_2 = 14201
  SHX5_2 = SHX5_2(SHX6_2, SHX7_2)
  SHX6_2 = {}
  SHX7_2 = SHX2_2.offset
  if not SHX7_2 then
    SHX7_2 = {}
    SHX7_2.x = 0.0
    SHX7_2.y = 0.0
    SHX7_2.z = 0.0
  end
  SHX8_2 = SHX2_2.rot
  if not SHX8_2 then
    SHX8_2 = {}
    SHX8_2.x = 0.0
    SHX8_2.y = 0.0
    SHX8_2.z = 0.0
  end
  SHX9_2 = Config
  SHX9_2 = SHX9_2.Debug
  if SHX9_2 then
    SHX9_2 = print
    SHX10_2 = "[PZFX - offset]"
    SHX11_2 = json
    SHX11_2 = SHX11_2.encode
    SHX12_2 = SHX7_2
    SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX11_2(SHX12_2)
    SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX9_2 = print
    SHX10_2 = "[PZFX - fxRot]"
    SHX11_2 = json
    SHX11_2 = SHX11_2.encode
    SHX12_2 = SHX8_2
    SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2 = SHX11_2(SHX12_2)
    SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
  end
  SHX9_2 = SHX2_2.left
  if SHX9_2 then
    SHX9_2 = UseParticleFxAsset
    SHX10_2 = SHX2_2.dict
    SHX9_2(SHX10_2)
    SHX9_2 = StartParticleFxLoopedOnEntityBone
    SHX10_2 = SHX2_2.particle
    SHX11_2 = SHX3_2
    SHX12_2 = SHX7_2.x
    SHX13_2 = SHX7_2.y
    SHX14_2 = SHX7_2.z
    SHX15_2 = SHX8_2.x
    SHX16_2 = SHX8_2.y
    SHX17_2 = SHX8_2.z
    SHX18_2 = SHX4_2
    SHX19_2 = SHX2_2.size
    SHX20_2 = false
    SHX21_2 = false
    SHX22_2 = false
    SHX9_2 = SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX10_2 = SHX2_2.rgb
    if SHX10_2 then
      SHX10_2 = SetParticleFxLoopedColour
      SHX11_2 = SHX9_2
      SHX12_2 = SHX2_2.rgb
      SHX12_2 = SHX12_2.r
      SHX13_2 = SHX2_2.rgb
      SHX13_2 = SHX13_2.g
      SHX14_2 = SHX2_2.rgb
      SHX14_2 = SHX14_2.b
      SHX15_2 = false
      SHX10_2(SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2)
    end
    SHX10_2 = SetParticleFxLoopedAlpha
    SHX11_2 = SHX9_2
    SHX12_2 = SHX2_2.alpha
    SHX10_2(SHX11_2, SHX12_2)
    SHX10_2 = table
    SHX10_2 = SHX10_2.insert
    SHX11_2 = SHX6_2
    SHX12_2 = SHX9_2
    SHX10_2(SHX11_2, SHX12_2)
  end
  SHX9_2 = SHX2_2.right
  if SHX9_2 then
    SHX9_2 = UseParticleFxAsset
    SHX10_2 = SHX2_2.dict
    SHX9_2(SHX10_2)
    SHX9_2 = StartParticleFxLoopedOnEntityBone
    SHX10_2 = SHX2_2.particle
    SHX11_2 = SHX3_2
    SHX12_2 = SHX7_2.x
    SHX13_2 = SHX7_2.y
    SHX14_2 = SHX7_2.z
    SHX15_2 = SHX8_2.x
    SHX16_2 = SHX8_2.y
    SHX17_2 = SHX8_2.z
    SHX18_2 = SHX5_2
    SHX19_2 = SHX2_2.size
    SHX20_2 = false
    SHX21_2 = false
    SHX22_2 = false
    SHX9_2 = SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
    SHX10_2 = SHX2_2.rgb
    if SHX10_2 then
      SHX10_2 = SetParticleFxLoopedColour
      SHX11_2 = SHX9_2
      SHX12_2 = SHX2_2.rgb
      SHX12_2 = SHX12_2.r
      SHX13_2 = SHX2_2.rgb
      SHX13_2 = SHX13_2.g
      SHX14_2 = SHX2_2.rgb
      SHX14_2 = SHX14_2.b
      SHX15_2 = false
      SHX10_2(SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2)
    end
    SHX10_2 = SetParticleFxLoopedAlpha
    SHX11_2 = SHX9_2
    SHX12_2 = SHX2_2.alpha
    SHX10_2(SHX11_2, SHX12_2)
    SHX10_2 = table
    SHX10_2 = SHX10_2.insert
    SHX11_2 = SHX6_2
    SHX12_2 = SHX9_2
    SHX10_2(SHX11_2, SHX12_2)
  end
  SHX9_2 = SHX2_2.duration
  if nil == SHX9_2 then
  else
    SHX9_2 = SetTimeout
    SHX10_2 = SHX2_2.duration
    function SHX11_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3
      SHX0_3 = pairs
      SHX1_3 = SHX6_2
      SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
      for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
        SHX6_3 = StopParticleFxLooped
        SHX7_3 = SHX5_3
        SHX8_3 = 0
        SHX6_3(SHX7_3, SHX8_3)
        SHX6_3 = RemoveParticleFx
        SHX7_3 = SHX5_3
        SHX8_3 = true
        SHX6_3(SHX7_3, SHX8_3)
      end
    end
    SHX9_2(SHX10_2, SHX11_2)
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterNetEvent
SHX3_1 = "pzfx:head"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2
  SHX3_2 = HasNamedPtfxAssetLoaded
  SHX4_2 = SHX2_2.dict
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    SHX3_2 = RequestNamedPtfxAsset
    SHX4_2 = SHX2_2.dict
    SHX3_2(SHX4_2)
    while true do
      SHX3_2 = HasNamedPtfxAssetLoaded
      SHX4_2 = SHX2_2.dict
      SHX3_2 = SHX3_2(SHX4_2)
      if SHX3_2 then
        break
      end
      SHX3_2 = Wait
      SHX4_2 = 10
      SHX3_2(SHX4_2)
    end
  end
  if SHX1_2 then
    SHX0_2 = SHX1_2
  end
  SHX3_2 = GetPlayerPed
  SHX4_2 = GetPlayerFromServerId
  SHX5_2 = SHX0_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2 = SHX4_2(SHX5_2)
  SHX3_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
  SHX4_2 = GetPedBoneIndex
  SHX5_2 = SHX3_2
  SHX6_2 = 31086
  SHX4_2 = SHX4_2(SHX5_2, SHX6_2)
  SHX5_2 = {}
  SHX6_2 = UseParticleFxAsset
  SHX7_2 = SHX2_2.dict
  SHX6_2(SHX7_2)
  SHX6_2 = StartParticleFxLoopedOnEntityBone
  SHX7_2 = SHX2_2.particle
  SHX8_2 = SHX3_2
  SHX9_2 = 0.0
  SHX10_2 = -2.0
  SHX11_2 = 0.0
  SHX12_2 = 0.0
  SHX13_2 = 0.0
  SHX14_2 = 0.0
  SHX15_2 = SHX4_2
  SHX16_2 = SHX2_2.size
  SHX17_2 = false
  SHX18_2 = false
  SHX19_2 = false
  SHX6_2 = SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2)
  SHX7_2 = SHX2_2.rgb
  if SHX7_2 then
    SHX7_2 = SetParticleFxLoopedColour
    SHX8_2 = SHX6_2
    SHX9_2 = SHX2_2.rgb
    SHX9_2 = SHX9_2.r
    SHX10_2 = SHX2_2.rgb
    SHX10_2 = SHX10_2.g
    SHX11_2 = SHX2_2.rgb
    SHX11_2 = SHX11_2.b
    SHX12_2 = false
    SHX7_2(SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2)
  end
  SHX7_2 = SetParticleFxLoopedAlpha
  SHX8_2 = SHX6_2
  SHX9_2 = SHX2_2.alpha
  SHX7_2(SHX8_2, SHX9_2)
  SHX7_2 = table
  SHX7_2 = SHX7_2.insert
  SHX8_2 = SHX5_2
  SHX9_2 = SHX6_2
  SHX7_2(SHX8_2, SHX9_2)
  SHX7_2 = SHX2_2.duration
  if nil == SHX7_2 then
  else
    SHX7_2 = SetTimeout
    SHX8_2 = SHX2_2.duration
    function SHX9_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3
      SHX0_3 = pairs
      SHX1_3 = SHX5_2
      SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
      for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
        SHX6_3 = StopParticleFxLooped
        SHX7_3 = SHX5_3
        SHX8_3 = 0
        SHX6_3(SHX7_3, SHX8_3)
        SHX6_3 = RemoveParticleFx
        SHX7_3 = SHX5_3
        SHX8_3 = true
        SHX6_3(SHX7_3, SHX8_3)
      end
    end
    SHX7_2(SHX8_2, SHX9_2)
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = RegisterNetEvent
SHX3_1 = "pzfx:bone"
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX3_2.dict
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX3_2.dict
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX3_2.dict
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = GetPlayerPed
  SHX5_2 = GetPlayerFromServerId
  SHX6_2 = SHX0_2
  SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2 = SHX5_2(SHX6_2)
  SHX4_2 = SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2)
  if SHX1_2 then
    SHX4_2 = SHX1_2
  end
  SHX5_2 = GetPedBoneIndex
  SHX6_2 = SHX4_2
  SHX7_2 = SHX2_2
  SHX5_2 = SHX5_2(SHX6_2, SHX7_2)
  SHX6_2 = {}
  SHX7_2 = UseParticleFxAsset
  SHX8_2 = SHX3_2.dict
  SHX7_2(SHX8_2)
  SHX7_2 = SHX3_2.rot
  if not SHX7_2 then
    SHX7_2 = {}
    SHX7_2.x = 0.0
    SHX7_2.y = 0.0
    SHX7_2.z = 0.0
  end
  SHX8_2 = StartParticleFxLoopedOnEntityBone
  SHX9_2 = SHX3_2.particle
  SHX10_2 = SHX4_2
  SHX11_2 = SHX3_2.offsetX
  SHX11_2 = 0.0 + SHX11_2
  SHX12_2 = SHX3_2.offsetY
  SHX12_2 = 0.0 + SHX12_2
  SHX13_2 = SHX3_2.offsetZ
  SHX13_2 = 0.0 + SHX13_2
  SHX14_2 = SHX7_2.x
  SHX15_2 = SHX7_2.y
  SHX16_2 = SHX7_2.z
  SHX17_2 = SHX5_2
  SHX18_2 = SHX3_2.size
  SHX19_2 = true
  SHX20_2 = false
  SHX21_2 = false
  SHX8_2 = SHX8_2(SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2)
  SHX9_2 = SHX3_2.rgb
  if SHX9_2 then
    SHX9_2 = SetParticleFxLoopedColour
    SHX10_2 = SHX8_2
    SHX11_2 = SHX3_2.rgb
    SHX11_2 = SHX11_2.r
    SHX12_2 = SHX3_2.rgb
    SHX12_2 = SHX12_2.g
    SHX13_2 = SHX3_2.rgb
    SHX13_2 = SHX13_2.b
    SHX14_2 = false
    SHX9_2(SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2)
  end
  SHX9_2 = SetParticleFxLoopedAlpha
  SHX10_2 = SHX8_2
  SHX11_2 = SHX3_2.alpha
  SHX9_2(SHX10_2, SHX11_2)
  SHX9_2 = table
  SHX9_2 = SHX9_2.insert
  SHX10_2 = SHX6_2
  SHX11_2 = SHX8_2
  SHX9_2(SHX10_2, SHX11_2)
  SHX9_2 = SHX3_2.duration
  if nil == SHX9_2 then
  else
    SHX9_2 = SetTimeout
    SHX10_2 = SHX3_2.duration
    function SHX11_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3
      SHX0_3 = pairs
      SHX1_3 = SHX6_2
      SHX0_3, SHX1_3, SHX2_3, SHX3_3 = SHX0_3(SHX1_3)
      for SHX4_3, SHX5_3 in SHX0_3, SHX1_3, SHX2_3, SHX3_3 do
        SHX6_3 = StopParticleFxLooped
        SHX7_3 = SHX5_3
        SHX8_3 = 0
        SHX6_3(SHX7_3, SHX8_3)
        SHX6_3 = RemoveParticleFx
        SHX7_3 = SHX5_3
        SHX8_3 = true
        SHX6_3(SHX7_3, SHX8_3)
      end
    end
    SHX9_2(SHX10_2, SHX11_2)
  end
end
SHX2_1(SHX3_1, SHX4_1)
SHX2_1 = {}
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "pzfx:bone"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX3_1.Bone = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:head"
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX3_1.Head = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2
  if SHX2_2 then
    SHX4_2 = SHX2_2.id
    SHX3_2 = SHX2_1
    SHX3_2[SHX4_2] = true
    SHX3_2 = SetTimeout
    SHX4_2 = SHX2_2.timeout
    function SHX5_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3
      SHX1_3 = SHX2_2.id
      SHX0_3 = SHX2_1
      SHX0_3[SHX1_3] = false
    end
    SHX3_2(SHX4_2, SHX5_2)
    while true do
      SHX4_2 = SHX2_2.id
      SHX3_2 = SHX2_1
      SHX3_2 = SHX3_2[SHX4_2]
      if not SHX3_2 then
        break
      end
      SHX3_2 = TriggerServerEvent
      SHX4_2 = "pzfx:hands"
      SHX5_2 = SHX0_2
      SHX6_2 = SHX1_2
      SHX3_2(SHX4_2, SHX5_2, SHX6_2)
      SHX3_2 = Wait
      SHX4_2 = SHX2_2.interval
      SHX3_2(SHX4_2)
    end
  else
    SHX3_2 = TriggerServerEvent
    SHX4_2 = "pzfx:hands"
    SHX5_2 = SHX0_2
    SHX6_2 = SHX1_2
    SHX3_2(SHX4_2, SHX5_2, SHX6_2)
  end
end
SHX3_1.Hands = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2
  if SHX2_2 then
    SHX4_2 = SHX2_2.id
    SHX3_2 = SHX2_1
    SHX3_2[SHX4_2] = true
    SHX3_2 = SetTimeout
    SHX4_2 = SHX2_2.timeout
    function SHX5_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3
      SHX1_3 = SHX2_2.id
      SHX0_3 = SHX2_1
      SHX0_3[SHX1_3] = false
    end
    SHX3_2(SHX4_2, SHX5_2)
    while true do
      SHX4_2 = SHX2_2.id
      SHX3_2 = SHX2_1
      SHX3_2 = SHX3_2[SHX4_2]
      if not SHX3_2 then
        break
      end
      SHX3_2 = TriggerServerEvent
      SHX4_2 = "pzfx:foots"
      SHX5_2 = SHX0_2
      SHX6_2 = SHX1_2
      SHX3_2(SHX4_2, SHX5_2, SHX6_2)
      SHX3_2 = Wait
      SHX4_2 = SHX2_2.interval
      SHX3_2(SHX4_2)
    end
  else
    SHX3_2 = TriggerServerEvent
    SHX4_2 = "pzfx:foots"
    SHX5_2 = SHX0_2
    SHX6_2 = SHX1_2
    SHX3_2(SHX4_2, SHX5_2, SHX6_2)
  end
end
SHX3_1.Foots = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2
  SHX11_2 = SHX3_2 or nil
  if not SHX3_2 then
    SHX11_2 = 2.5
  end
  SHX12_2 = SHX4_2 or SHX12_2
  if not SHX4_2 then
    SHX12_2 = nil
  end
  SHX13_2 = SHX5_2 or SHX13_2
  if not SHX5_2 then
    SHX13_2 = 0
  end
  SHX14_2 = SHX6_2 or SHX14_2
  if not SHX6_2 then
    SHX14_2 = 0
  end
  SHX15_2 = vector3
  SHX16_2 = SHX2_2.x
  SHX17_2 = SHX2_2.y
  SHX18_2 = SHX2_2.z
  SHX19_2 = tonumber
  SHX20_2 = SHX14_2
  SHX19_2 = SHX19_2(SHX20_2)
  SHX18_2 = SHX18_2 + SHX19_2
  SHX15_2 = SHX15_2(SHX16_2, SHX17_2, SHX18_2)
  if SHX7_2 then
    SHX17_2 = SHX7_2.id
    SHX16_2 = SHX2_1
    SHX16_2[SHX17_2] = true
    SHX16_2 = SetTimeout
    SHX17_2 = SHX7_2.timeout
    function SHX18_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3
      SHX1_3 = SHX7_2.id
      SHX0_3 = SHX2_1
      SHX0_3[SHX1_3] = false
    end
    SHX16_2(SHX17_2, SHX18_2)
    while true do
      SHX17_2 = SHX7_2.id
      SHX16_2 = SHX2_1
      SHX16_2 = SHX16_2[SHX17_2]
      if not SHX16_2 then
        break
      end
      SHX16_2 = TriggerServerEvent
      SHX17_2 = "pzfx:magic"
      SHX18_2 = SHX15_2
      SHX19_2 = SHX0_2
      SHX20_2 = SHX1_2
      SHX21_2 = SHX11_2
      SHX22_2 = SHX12_2
      SHX23_2 = SHX13_2
      SHX24_2 = SHX8_2
      SHX25_2 = SHX9_2
      SHX26_2 = SHX10_2
      SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2)
      SHX16_2 = Wait
      SHX17_2 = SHX7_2.interval
      SHX16_2(SHX17_2)
    end
  else
    SHX16_2 = TriggerServerEvent
    SHX17_2 = "pzfx:magic"
    SHX18_2 = SHX15_2
    SHX19_2 = SHX0_2
    SHX20_2 = SHX1_2
    SHX21_2 = SHX11_2
    SHX22_2 = SHX12_2
    SHX23_2 = SHX13_2
    SHX24_2 = SHX8_2
    SHX25_2 = SHX9_2
    SHX26_2 = SHX10_2
    SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2)
  end
end
SHX3_1.CastSpellTo = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2
  SHX1_2 = TriggerServerEvent
  SHX2_2 = "pzfx:path"
  SHX3_2 = SHX0_2
  SHX1_2(SHX2_2, SHX3_2)
end
SHX3_1.Path = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2
  SHX1_2 = TriggerServerEvent
  SHX2_2 = "pzfx:steps"
  SHX3_2 = SHX0_2
  SHX1_2(SHX2_2, SHX3_2)
end
SHX3_1.Steps = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2
  SHX1_2 = TriggerServerEvent
  SHX2_2 = "pzfx:stepsprop"
  SHX3_2 = SHX0_2
  SHX1_2(SHX2_2, SHX3_2)
end
SHX3_1.StepsProp = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2
  SHX4_2 = TriggerServerEvent
  SHX5_2 = "pzfx:levitate"
  SHX6_2 = SHX0_2
  SHX7_2 = SHX1_2
  SHX8_2 = SHX2_2
  SHX9_2 = SHX3_2
  SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2)
end
SHX3_1.Levitate = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:fingers"
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX3_1.Fingers = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:dome"
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX3_1.Dome = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:circle2"
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX3_1.Circle2 = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:circle"
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX3_1.Circle = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:spring"
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX3_1.Spring = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:cross"
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX3_1.Cross = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = TriggerServerEvent
  SHX3_2 = "pzfx:aura"
  SHX4_2 = SHX0_2
  SHX5_2 = SHX1_2
  SHX2_2(SHX3_2, SHX4_2, SHX5_2)
end
SHX3_1.Aura = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "pzfx:aurawp"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX3_1.AuraWp = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "pzfx:aurapower"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX3_1.AuraPower = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "pzfx:meteora"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX3_1.Meteora = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "pzfx:beam2"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX3_1.Beam2 = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "pzfx:beameyes"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX3_1.BeamEyes = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "pzfx:raycastdmg"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX3_1.RayCastDmg = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "pzfx:drain"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX3_1.Drain = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "pzfx:vulcano"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX3_1.Vulcano = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX3_2 = TriggerServerEvent
  SHX4_2 = "pzfx:beamprop"
  SHX5_2 = SHX0_2
  SHX6_2 = SHX1_2
  SHX7_2 = SHX2_2
  SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
end
SHX3_1.BeamProp = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2
  SHX2_2 = SHX1_2 or nil
  if not SHX1_2 then
    SHX2_2 = 100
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
    SHX0_3 = Wait
    SHX1_3 = SHX2_2
    SHX0_3(SHX1_3)
    SHX0_3 = StopParticleFxLooped
    SHX1_3 = SHX0_2
    SHX2_3 = 0
    SHX0_3(SHX1_3, SHX2_3)
    SHX0_3 = RemoveParticleFx
    SHX1_3 = SHX0_2
    SHX2_3 = true
    SHX0_3(SHX1_3, SHX2_3)
  end
  SHX3_2(SHX4_2)
end
SHX3_1.RemoveP = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX3_2 = math
  SHX3_2 = SHX3_2.sin
  SHX4_2 = SHX2_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX3_2 = SHX0_2 * SHX3_2
  SHX4_2 = math
  SHX4_2 = SHX4_2.cos
  SHX5_2 = SHX1_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX3_2 = SHX3_2 * SHX4_2
  SHX4_2 = math
  SHX4_2 = SHX4_2.sin
  SHX5_2 = SHX2_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX4_2 = SHX0_2 * SHX4_2
  SHX5_2 = math
  SHX5_2 = SHX5_2.sin
  SHX6_2 = SHX1_2
  SHX5_2 = SHX5_2(SHX6_2)
  SHX4_2 = SHX4_2 * SHX5_2
  SHX5_2 = math
  SHX5_2 = SHX5_2.cos
  SHX6_2 = SHX2_2
  SHX5_2 = SHX5_2(SHX6_2)
  SHX5_2 = SHX0_2 * SHX5_2
  SHX6_2 = SHX3_2
  SHX7_2 = SHX4_2
  SHX8_2 = SHX5_2
  return SHX6_2, SHX7_2, SHX8_2
end
SHX3_1.SfericheACartesiane = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = math
  SHX2_2 = SHX2_2.cos
  SHX3_2 = SHX1_2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX2_2 = SHX0_2 * SHX2_2
  SHX3_2 = math
  SHX3_2 = SHX3_2.sin
  SHX4_2 = SHX1_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX3_2 = SHX0_2 * SHX3_2
  SHX4_2 = SHX2_2
  SHX5_2 = SHX3_2
  return SHX4_2, SHX5_2
end
SHX3_1.PolariACartesiane = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2
  SHX18_2 = nil
  SHX19_2 = SHX4_2 - 1
  if SHX3_2 < SHX19_2 then
    SHX19_2 = UseParticleFxAsset
    SHX20_2 = SHX5_2
    SHX19_2(SHX20_2)
    SHX19_2 = StartParticleFxLoopedOnEntity
    SHX20_2 = SHX6_2
    SHX21_2 = SHX16_2
    SHX22_2 = SHX0_2
    SHX23_2 = SHX1_2
    SHX24_2 = SHX2_2
    SHX25_2 = 0.0
    SHX26_2 = 0.0
    SHX27_2 = 0.0
    SHX28_2 = SHX7_2
    SHX29_2 = false
    SHX30_2 = false
    SHX31_2 = false
    SHX19_2 = SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2)
    SHX18_2 = SHX19_2
    if SHX8_2 then
      SHX19_2 = SetParticleFxLoopedColour
      SHX20_2 = SHX18_2
      SHX21_2 = SHX8_2.r
      SHX22_2 = SHX8_2.g
      SHX23_2 = SHX8_2.b
      SHX24_2 = 0
      SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2)
    end
    SHX19_2 = SetParticleFxLoopedEvolution
    SHX20_2 = SHX18_2
    SHX21_2 = "speed"
    SHX22_2 = 1.0
    SHX23_2 = false
    SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2)
    if SHX14_2 then
      SHX19_2 = SetParticleFxLoopedAlpha
      SHX20_2 = SHX18_2
      SHX21_2 = SHX14_2
      SHX19_2(SHX20_2, SHX21_2)
    end
  else
    SHX19_2 = UseParticleFxAsset
    SHX20_2 = SHX9_2
    SHX19_2(SHX20_2)
    SHX19_2 = StartParticleFxLoopedOnEntity
    SHX20_2 = SHX10_2
    SHX21_2 = SHX16_2
    SHX22_2 = SHX0_2
    SHX23_2 = SHX1_2
    SHX24_2 = SHX2_2
    SHX25_2 = 0.0
    SHX26_2 = 0.0
    SHX27_2 = 0.0
    SHX28_2 = SHX11_2
    SHX29_2 = false
    SHX30_2 = false
    SHX31_2 = false
    SHX19_2 = SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2)
    SHX18_2 = SHX19_2
    if SHX12_2 then
      SHX19_2 = SetParticleFxLoopedColour
      SHX20_2 = SHX18_2
      SHX21_2 = SHX12_2.r
      SHX22_2 = SHX12_2.g
      SHX23_2 = SHX12_2.b
      SHX24_2 = 0
      SHX19_2(SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2)
    end
    if SHX15_2 then
      SHX19_2 = SetParticleFxLoopedAlpha
      SHX20_2 = SHX18_2
      SHX21_2 = SHX15_2
      SHX19_2(SHX20_2, SHX21_2)
    end
    SHX19_2 = GetEntityCoords
    SHX20_2 = cache
    SHX20_2 = SHX20_2.ped
    SHX19_2 = SHX19_2(SHX20_2)
    SHX20_2 = SHX19_2 - SHX17_2
    SHX20_2 = #SHX20_2
    SHX21_2 = Config
    SHX21_2 = SHX21_2.HearImpactDistance
    if SHX20_2 < SHX21_2 then
      SHX21_2 = Config
      SHX21_2 = SHX21_2.Sound
      if SHX21_2 then
        SHX21_2 = SendNUIMessage
        SHX22_2 = {}
        SHX22_2.type = "PlaySound"
        SHX22_2.data = SHX13_2
        SHX21_2(SHX22_2)
      end
    end
  end
  SHX19_2 = PZFX
  SHX19_2 = SHX19_2.Effects
  SHX19_2 = SHX19_2.Utils
  SHX19_2 = SHX19_2.RemoveP
  SHX20_2 = SHX18_2
  SHX19_2(SHX20_2)
  SHX19_2 = Wait
  SHX20_2 = 1
  SHX19_2(SHX20_2)
end
SHX3_1.CreaEMuoviParticella = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2
  SHX19_2 = nil
  SHX20_2 = SHX4_2 - 1
  if SHX3_2 < SHX20_2 then
    SHX20_2 = UseParticleFxAsset
    SHX21_2 = SHX5_2
    SHX20_2(SHX21_2)
    SHX20_2 = StartParticleFxLoopedOnEntity
    SHX21_2 = SHX6_2
    SHX22_2 = SHX16_2
    SHX23_2 = SHX0_2
    SHX24_2 = SHX1_2
    SHX25_2 = SHX2_2 - 1.0
    SHX26_2 = 200.0
    SHX27_2 = 200.0
    SHX28_2 = 200.0
    SHX29_2 = SHX7_2
    SHX30_2 = false
    SHX31_2 = false
    SHX32_2 = false
    SHX20_2 = SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2)
    SHX19_2 = SHX20_2
    SHX20_2 = SetEntityCollision
    SHX21_2 = SHX19_2
    SHX22_2 = false
    SHX23_2 = false
    SHX20_2(SHX21_2, SHX22_2, SHX23_2)
    if SHX8_2 then
      SHX20_2 = SetParticleFxLoopedColour
      SHX21_2 = SHX19_2
      SHX22_2 = SHX8_2.r
      SHX23_2 = SHX8_2.g
      SHX24_2 = SHX8_2.b
      SHX25_2 = 0
      SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    end
    SHX20_2 = SetParticleFxLoopedEvolution
    SHX21_2 = SHX19_2
    SHX22_2 = "speed"
    SHX23_2 = 1.0
    SHX24_2 = false
    SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2)
    if SHX14_2 then
      SHX20_2 = SetParticleFxLoopedAlpha
      SHX21_2 = SHX19_2
      SHX22_2 = SHX14_2
      SHX20_2(SHX21_2, SHX22_2)
    end
  else
    SHX20_2 = UseParticleFxAsset
    SHX21_2 = SHX9_2
    SHX20_2(SHX21_2)
    SHX20_2 = StartParticleFxLoopedOnEntity
    SHX21_2 = SHX10_2
    SHX22_2 = SHX16_2
    SHX23_2 = SHX0_2
    SHX24_2 = SHX1_2
    SHX25_2 = SHX2_2 - 1.0
    SHX26_2 = 200.0
    SHX27_2 = 200.0
    SHX28_2 = 200.0
    SHX29_2 = SHX11_2
    SHX30_2 = false
    SHX31_2 = false
    SHX32_2 = false
    SHX20_2 = SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2)
    SHX19_2 = SHX20_2
    if SHX12_2 then
      SHX20_2 = SetParticleFxLoopedColour
      SHX21_2 = SHX19_2
      SHX22_2 = SHX12_2.r
      SHX23_2 = SHX12_2.g
      SHX24_2 = SHX12_2.b
      SHX25_2 = 0
      SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    end
    if SHX15_2 then
      SHX20_2 = SetParticleFxLoopedAlpha
      SHX21_2 = SHX19_2
      SHX22_2 = SHX15_2
      SHX20_2(SHX21_2, SHX22_2)
    end
    SHX20_2 = GetEntityCoords
    SHX21_2 = cache
    SHX21_2 = SHX21_2.ped
    SHX20_2 = SHX20_2(SHX21_2)
    SHX21_2 = vec3
    SHX22_2 = SHX18_2.x
    SHX23_2 = SHX18_2.y
    SHX24_2 = SHX18_2.z
    SHX21_2 = SHX21_2(SHX22_2, SHX23_2, SHX24_2)
    SHX22_2 = SHX20_2 - SHX21_2
    SHX22_2 = #SHX22_2
    SHX23_2 = Config
    SHX23_2 = SHX23_2.HearImpactDistance
    if SHX22_2 < SHX23_2 then
      SHX23_2 = Config
      SHX23_2 = SHX23_2.Sound
      if SHX23_2 and SHX13_2 then
        SHX23_2 = SendNUIMessage
        SHX24_2 = {}
        SHX24_2.type = "PlaySound"
        SHX24_2.data = SHX13_2
        SHX23_2(SHX24_2)
      end
    end
  end
  SHX20_2 = PZFX
  SHX20_2 = SHX20_2.Effects
  SHX20_2 = SHX20_2.Utils
  SHX20_2 = SHX20_2.RemoveP
  SHX21_2 = SHX19_2
  SHX20_2(SHX21_2)
  SHX20_2 = Wait
  SHX21_2 = 1
  SHX20_2(SHX21_2)
end
SHX3_1.CreaEMuoviParticellaSelf = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2
  SHX21_2 = nil
  SHX22_2 = SHX4_2 - 1
  if SHX3_2 < SHX22_2 then
    SHX22_2 = UseParticleFxAsset
    SHX23_2 = SHX5_2
    SHX22_2(SHX23_2)
    SHX22_2 = StartParticleFxLoopedOnEntity
    SHX23_2 = SHX6_2
    SHX24_2 = SHX16_2
    SHX25_2 = SHX0_2
    SHX26_2 = SHX1_2
    SHX27_2 = SHX2_2
    SHX28_2 = 0.0
    SHX29_2 = 0.0
    SHX30_2 = 0.0
    SHX31_2 = SHX7_2
    SHX32_2 = false
    SHX33_2 = false
    SHX34_2 = false
    SHX22_2 = SHX22_2(SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2)
    SHX21_2 = SHX22_2
    SHX22_2 = SetEntityCollision
    SHX23_2 = SHX21_2
    SHX24_2 = false
    SHX25_2 = false
    SHX22_2(SHX23_2, SHX24_2, SHX25_2)
    if SHX8_2 then
      SHX22_2 = SetParticleFxLoopedColour
      SHX23_2 = SHX21_2
      SHX24_2 = SHX8_2.r
      SHX25_2 = SHX8_2.g
      SHX26_2 = SHX8_2.b
      SHX27_2 = 0
      SHX22_2(SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2)
    end
    SHX22_2 = SetParticleFxLoopedEvolution
    SHX23_2 = SHX21_2
    SHX24_2 = "speed"
    SHX25_2 = 1.0
    SHX26_2 = false
    SHX22_2(SHX23_2, SHX24_2, SHX25_2, SHX26_2)
    if SHX14_2 then
      SHX22_2 = SetParticleFxLoopedAlpha
      SHX23_2 = SHX21_2
      SHX24_2 = SHX14_2
      SHX22_2(SHX23_2, SHX24_2)
    end
    if SHX19_2 then
      SHX22_2 = SetTimeout
      SHX23_2 = SHX19_2
      function SHX24_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3
        SHX0_3 = PZFX
        SHX0_3 = SHX0_3.Effects
        SHX0_3 = SHX0_3.Utils
        SHX0_3 = SHX0_3.RemoveP
        SHX1_3 = SHX21_2
        SHX0_3(SHX1_3)
      end
      SHX22_2(SHX23_2, SHX24_2)
    else
      SHX22_2 = PZFX
      SHX22_2 = SHX22_2.Effects
      SHX22_2 = SHX22_2.Utils
      SHX22_2 = SHX22_2.RemoveP
      SHX23_2 = SHX21_2
      SHX22_2(SHX23_2)
    end
  else
    SHX22_2 = UseParticleFxAsset
    SHX23_2 = SHX9_2
    SHX22_2(SHX23_2)
    SHX22_2 = StartParticleFxLoopedOnEntity
    SHX23_2 = SHX10_2
    SHX24_2 = SHX16_2
    SHX25_2 = SHX0_2
    SHX26_2 = SHX1_2
    SHX27_2 = SHX2_2
    SHX28_2 = 0.0
    SHX29_2 = 0.0
    SHX30_2 = 0.0
    SHX31_2 = SHX11_2
    SHX32_2 = false
    SHX33_2 = false
    SHX34_2 = false
    SHX22_2 = SHX22_2(SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2, SHX34_2)
    SHX21_2 = SHX22_2
    if SHX12_2 then
      SHX22_2 = SetParticleFxLoopedColour
      SHX23_2 = SHX21_2
      SHX24_2 = SHX12_2.r
      SHX25_2 = SHX12_2.g
      SHX26_2 = SHX12_2.b
      SHX27_2 = 0
      SHX22_2(SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2)
    end
    if SHX15_2 then
      SHX22_2 = SetParticleFxLoopedAlpha
      SHX23_2 = SHX21_2
      SHX24_2 = SHX15_2
      SHX22_2(SHX23_2, SHX24_2)
    end
    SHX22_2 = GetEntityCoords
    SHX23_2 = cache
    SHX23_2 = SHX23_2.ped
    SHX22_2 = SHX22_2(SHX23_2)
    SHX23_2 = vec3
    SHX24_2 = SHX18_2.x
    SHX25_2 = SHX18_2.y
    SHX26_2 = SHX18_2.z
    SHX23_2 = SHX23_2(SHX24_2, SHX25_2, SHX26_2)
    SHX24_2 = SHX22_2 - SHX23_2
    SHX24_2 = #SHX24_2
    SHX25_2 = Config
    SHX25_2 = SHX25_2.HearImpactDistance
    if SHX24_2 < SHX25_2 then
      SHX25_2 = Config
      SHX25_2 = SHX25_2.Sound
      if SHX25_2 and SHX13_2 then
        SHX25_2 = SendNUIMessage
        SHX26_2 = {}
        SHX26_2.type = "PlaySound"
        SHX26_2.data = SHX13_2
        SHX25_2(SHX26_2)
      end
    end
    if SHX20_2 then
      SHX25_2 = SetTimeout
      SHX26_2 = SHX20_2
      function SHX27_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3
        SHX0_3 = PZFX
        SHX0_3 = SHX0_3.Effects
        SHX0_3 = SHX0_3.Utils
        SHX0_3 = SHX0_3.RemoveP
        SHX1_3 = SHX21_2
        SHX0_3(SHX1_3)
      end
      SHX25_2(SHX26_2, SHX27_2)
    else
      SHX25_2 = PZFX
      SHX25_2 = SHX25_2.Effects
      SHX25_2 = SHX25_2.Utils
      SHX25_2 = SHX25_2.RemoveP
      SHX26_2 = SHX21_2
      SHX25_2(SHX26_2)
    end
  end
  SHX22_2 = Wait
  SHX23_2 = 1
  SHX22_2(SHX23_2)
end
SHX3_1.CreaEMuoviParticella2 = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2
  SHX19_2 = nil
  SHX20_2 = SHX4_2 - 1
  if SHX3_2 < SHX20_2 then
    SHX20_2 = UseParticleFxAsset
    SHX21_2 = SHX5_2
    SHX20_2(SHX21_2)
    SHX20_2 = StartParticleFxLoopedOnEntity
    SHX21_2 = SHX6_2
    SHX22_2 = SHX16_2
    SHX23_2 = SHX0_2
    SHX24_2 = SHX1_2
    SHX25_2 = SHX2_2
    SHX26_2 = 0.0
    SHX27_2 = 0.0
    SHX28_2 = 0.0
    SHX29_2 = SHX7_2
    SHX30_2 = false
    SHX31_2 = false
    SHX32_2 = false
    SHX20_2 = SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2)
    SHX19_2 = SHX20_2
    SHX20_2 = SetEntityCollision
    SHX21_2 = SHX19_2
    SHX22_2 = false
    SHX23_2 = false
    SHX20_2(SHX21_2, SHX22_2, SHX23_2)
    if SHX8_2 then
      SHX20_2 = SetParticleFxLoopedColour
      SHX21_2 = SHX19_2
      SHX22_2 = SHX8_2.r
      SHX23_2 = SHX8_2.g
      SHX24_2 = SHX8_2.b
      SHX25_2 = 0
      SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    end
    SHX20_2 = SetParticleFxLoopedEvolution
    SHX21_2 = SHX19_2
    SHX22_2 = "speed"
    SHX23_2 = 1.0
    SHX24_2 = false
    SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2)
    if SHX14_2 then
      SHX20_2 = SetParticleFxLoopedAlpha
      SHX21_2 = SHX19_2
      SHX22_2 = SHX14_2
      SHX20_2(SHX21_2, SHX22_2)
    end
    SHX20_2 = PZFX
    SHX20_2 = SHX20_2.Effects
    SHX20_2 = SHX20_2.Utils
    SHX20_2 = SHX20_2.RemoveP
    SHX21_2 = SHX19_2
    SHX20_2(SHX21_2)
  elseif SHX9_2 then
    SHX20_2 = UseParticleFxAsset
    SHX21_2 = SHX9_2
    SHX20_2(SHX21_2)
    SHX20_2 = StartParticleFxLoopedOnEntity
    SHX21_2 = SHX10_2
    SHX22_2 = SHX16_2
    SHX23_2 = SHX0_2
    SHX24_2 = SHX1_2
    SHX25_2 = SHX2_2
    SHX26_2 = 0.0
    SHX27_2 = 0.0
    SHX28_2 = 0.0
    SHX29_2 = SHX11_2
    SHX30_2 = false
    SHX31_2 = false
    SHX32_2 = false
    SHX20_2 = SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2)
    SHX19_2 = SHX20_2
    if SHX12_2 then
      SHX20_2 = SetParticleFxLoopedColour
      SHX21_2 = SHX19_2
      SHX22_2 = SHX12_2.r
      SHX23_2 = SHX12_2.g
      SHX24_2 = SHX12_2.b
      SHX25_2 = 0
      SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    end
    if SHX15_2 then
      SHX20_2 = SetParticleFxLoopedAlpha
      SHX21_2 = SHX19_2
      SHX22_2 = SHX15_2
      SHX20_2(SHX21_2, SHX22_2)
    end
    SHX20_2 = GetEntityCoords
    SHX21_2 = cache
    SHX21_2 = SHX21_2.ped
    SHX20_2 = SHX20_2(SHX21_2)
    SHX21_2 = SHX20_2 - SHX18_2
    SHX21_2 = #SHX21_2
    SHX22_2 = Config
    SHX22_2 = SHX22_2.HearImpactDistance
    if SHX21_2 < SHX22_2 then
      SHX22_2 = Config
      SHX22_2 = SHX22_2.Sound
      if SHX22_2 then
        SHX22_2 = SendNUIMessage
        SHX23_2 = {}
        SHX23_2.type = "PlaySound"
        SHX23_2.data = SHX13_2
        SHX22_2(SHX23_2)
      end
    end
    SHX22_2 = SetTimeout
    SHX23_2 = 500
    function SHX24_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3
      SHX0_3 = PZFX
      SHX0_3 = SHX0_3.Effects
      SHX0_3 = SHX0_3.Utils
      SHX0_3 = SHX0_3.RemoveP
      SHX1_3 = SHX19_2
      SHX0_3(SHX1_3)
    end
    SHX22_2(SHX23_2, SHX24_2)
  end
  SHX20_2 = Wait
  SHX21_2 = 1
  SHX20_2(SHX21_2)
end
SHX3_1.CreaEMuoviParticella3 = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2
  SHX19_2 = nil
  SHX20_2 = SHX4_2 - 1
  if SHX3_2 < SHX20_2 then
    SHX20_2 = UseParticleFxAsset
    SHX21_2 = SHX5_2
    SHX20_2(SHX21_2)
    SHX20_2 = StartParticleFxLoopedOnEntityBone
    SHX21_2 = SHX6_2
    SHX22_2 = target
    SHX23_2 = SHX0_2
    SHX24_2 = SHX1_2
    SHX25_2 = SHX2_2
    SHX26_2 = 0.0
    SHX27_2 = 0.0
    SHX28_2 = 0.0
    SHX29_2 = SHX16_2
    SHX30_2 = SHX7_2
    SHX31_2 = false
    SHX32_2 = false
    SHX33_2 = false
    SHX20_2 = SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2, SHX33_2)
    SHX19_2 = SHX20_2
    if SHX8_2 then
      SHX20_2 = SetParticleFxLoopedColour
      SHX21_2 = SHX19_2
      SHX22_2 = SHX8_2.r
      SHX23_2 = SHX8_2.g
      SHX24_2 = SHX8_2.b
      SHX25_2 = 0
      SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    end
    SHX20_2 = SetParticleFxLoopedEvolution
    SHX21_2 = SHX19_2
    SHX22_2 = "speed"
    SHX23_2 = 1.0
    SHX24_2 = false
    SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2)
    if SHX14_2 then
      SHX20_2 = SetParticleFxLoopedAlpha
      SHX21_2 = SHX19_2
      SHX22_2 = SHX14_2
      SHX20_2(SHX21_2, SHX22_2)
    end
  else
    SHX20_2 = UseParticleFxAsset
    SHX21_2 = SHX9_2
    SHX20_2(SHX21_2)
    SHX20_2 = StartParticleFxLoopedOnEntity
    SHX21_2 = SHX10_2
    SHX22_2 = target
    SHX23_2 = SHX0_2
    SHX24_2 = SHX1_2
    SHX25_2 = SHX2_2
    SHX26_2 = 0.0
    SHX27_2 = 0.0
    SHX28_2 = 0.0
    SHX29_2 = SHX11_2
    SHX30_2 = false
    SHX31_2 = false
    SHX32_2 = false
    SHX20_2 = SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2)
    SHX19_2 = SHX20_2
    if SHX12_2 then
      SHX20_2 = SetParticleFxLoopedColour
      SHX21_2 = SHX19_2
      SHX22_2 = SHX12_2.r
      SHX23_2 = SHX12_2.g
      SHX24_2 = SHX12_2.b
      SHX25_2 = 0
      SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    end
    if SHX15_2 then
      SHX20_2 = SetParticleFxLoopedAlpha
      SHX21_2 = SHX19_2
      SHX22_2 = SHX15_2
      SHX20_2(SHX21_2, SHX22_2)
    end
    SHX20_2 = GetEntityCoords
    SHX21_2 = cache
    SHX21_2 = SHX21_2.ped
    SHX20_2 = SHX20_2(SHX21_2)
    SHX21_2 = SHX20_2 - SHX18_2
    SHX21_2 = #SHX21_2
    SHX22_2 = Config
    SHX22_2 = SHX22_2.HearImpactDistance
    if SHX21_2 < SHX22_2 then
      SHX22_2 = Config
      SHX22_2 = SHX22_2.Sound
      if SHX22_2 then
        SHX22_2 = SendNUIMessage
        SHX23_2 = {}
        SHX23_2.type = "PlaySound"
        SHX23_2.data = SHX13_2
        SHX22_2(SHX23_2)
      end
    end
  end
  SHX20_2 = PZFX
  SHX20_2 = SHX20_2.Effects
  SHX20_2 = SHX20_2.Utils
  SHX20_2 = SHX20_2.RemoveP
  SHX21_2 = SHX19_2
  SHX20_2(SHX21_2)
  SHX20_2 = Wait
  SHX21_2 = 1
  SHX20_2(SHX21_2)
end
SHX3_1.CreaEMuoviParticella4 = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2
  SHX2_2 = 0.0
  SHX3_2 = 0.0
  SHX4_2 = 0.0
  SHX5_2 = GetPedBoneIndex
  SHX6_2 = SHX0_2
  SHX7_2 = SHX1_2.bone
  SHX5_2 = SHX5_2(SHX6_2, SHX7_2)
  SHX6_2 = SHX1_2.rgb
  SHX7_2 = SHX1_2.alpha
  SHX8_2 = 0.0
  SHX9_2 = CreateThread
  function SHX10_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3
    while true do
      SHX0_3 = SHX0_1
      if not SHX0_3 then
        break
      end
      SHX0_3 = SHX8_2
      if 15.0 == SHX0_3 then
        SHX0_3 = 0.0
        SHX8_2 = SHX0_3
      end
      SHX0_3 = UseParticleFxAsset
      SHX1_3 = SHX1_2.dict
      SHX0_3(SHX1_3)
      SHX0_3 = StartParticleFxLoopedOnEntityBone
      SHX1_3 = SHX1_2.particle
      SHX2_3 = SHX0_2
      SHX3_3 = SHX2_2
      SHX3_3 = SHX3_3 + 0.05
      SHX4_3 = SHX3_2
      SHX4_3 = SHX4_3 + 0.05
      SHX5_3 = SHX4_2
      SHX5_3 = SHX5_3 + 0.04
      SHX6_3 = -90.0
      SHX7_3 = SHX8_2
      SHX8_3 = 0.0
      SHX9_3 = SHX5_2
      SHX10_3 = SHX1_2.size
      SHX11_3 = false
      SHX12_3 = false
      SHX13_3 = false
      SHX0_3 = SHX0_3(SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3)
      SHX1_3 = SHX6_2
      if SHX1_3 then
        SHX1_3 = SetParticleFxLoopedColour
        SHX2_3 = SHX0_3
        SHX3_3 = SHX6_2.r
        SHX4_3 = SHX6_2.g
        SHX5_3 = SHX6_2.b
        SHX6_3 = false
        SHX1_3(SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3)
      end
      SHX1_3 = SetParticleFxLoopedAlpha
      SHX2_3 = SHX0_3
      SHX3_3 = SHX7_2
      SHX1_3(SHX2_3, SHX3_3)
      SHX1_3 = UseParticleFxAsset
      SHX2_3 = SHX1_2.dict
      SHX1_3(SHX2_3)
      SHX1_3 = StartParticleFxLoopedOnEntityBone
      SHX2_3 = SHX1_2.particle
      SHX3_3 = SHX0_2
      SHX4_3 = SHX2_2
      SHX4_3 = SHX4_3 + 0.05
      SHX5_3 = SHX3_2
      SHX5_3 = SHX5_3 + 0.05
      SHX6_3 = SHX4_2
      SHX6_3 = SHX6_3 - 0.04
      SHX7_3 = -90.0
      SHX8_3 = SHX8_2
      SHX9_3 = 0.0
      SHX10_3 = SHX5_2
      SHX11_3 = SHX1_2.size
      SHX12_3 = false
      SHX13_3 = false
      SHX14_3 = false
      SHX1_3 = SHX1_3(SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3)
      SHX2_3 = SHX6_2
      if SHX2_3 then
        SHX2_3 = SetParticleFxLoopedColour
        SHX3_3 = SHX1_3
        SHX4_3 = SHX6_2.r
        SHX5_3 = SHX6_2.g
        SHX6_3 = SHX6_2.b
        SHX7_3 = false
        SHX2_3(SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3)
      end
      SHX2_3 = SetParticleFxLoopedAlpha
      SHX3_3 = SHX1_3
      SHX4_3 = SHX7_2
      SHX2_3(SHX3_3, SHX4_3)
      SHX2_3 = PZFX
      SHX2_3 = SHX2_3.Effects
      SHX2_3 = SHX2_3.Utils
      SHX2_3 = SHX2_3.RemoveP
      SHX3_3 = SHX0_3
      SHX4_3 = 9
      SHX2_3(SHX3_3, SHX4_3)
      SHX2_3 = PZFX
      SHX2_3 = SHX2_3.Effects
      SHX2_3 = SHX2_3.Utils
      SHX2_3 = SHX2_3.RemoveP
      SHX3_3 = SHX1_3
      SHX4_3 = 9
      SHX2_3(SHX3_3, SHX4_3)
      SHX2_3 = SHX8_2
      SHX2_3 = SHX2_3 + 0.5
      SHX8_2 = SHX2_3
      SHX2_3 = Wait
      SHX3_3 = 10
      SHX2_3(SHX3_3)
    end
  end
  SHX9_2(SHX10_2)
  SHX9_2 = CreateThread
  function SHX10_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3
    while true do
      SHX0_3 = SHX0_1
      if not SHX0_3 then
        break
      end
      SHX0_3 = 5
      SHX1_3 = 80
      SHX2_3 = 1
      for SHX3_3 = SHX0_3, SHX1_3, SHX2_3 do
        SHX4_3 = GetPlayerGazeCoords
        SHX5_3 = SHX0_2
        SHX6_3 = SHX3_3
        SHX4_3 = SHX4_3(SHX5_3, SHX6_3)
        SHX5_3 = DamageEntitiesAround
        SHX6_3 = SHX4_3
        SHX7_3 = SHX1_2.hitrange
        SHX8_3 = SHX1_2.hitdmg
        SHX9_3 = SHX0_2
        SHX5_3(SHX6_3, SHX7_3, SHX8_3, SHX9_3)
        SHX5_3 = Wait
        SHX6_3 = 1
        SHX5_3(SHX6_3)
      end
      SHX0_3 = Wait
      SHX1_3 = 10
      SHX0_3(SHX1_3)
    end
  end
  SHX9_2(SHX10_2)
end
SHX3_1.ExplosionHitInLine = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = GetPedBoneIndex
  SHX3_2 = SHX0_2
  SHX4_2 = SHX1_2.bone
  SHX2_2 = SHX2_2(SHX3_2, SHX4_2)
  SHX3_2 = GetEntityCoords
  SHX4_2 = SHX0_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = CreateThread
  function SHX5_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3
    while true do
      SHX0_3 = SHX1_1
      if not SHX0_3 then
        break
      end
      SHX0_3 = getCoordsScene
      SHX0_3 = SHX0_3()
      SHX1_3 = 0.5
      if nil ~= SHX0_3 then
        SHX2_3 = SHX3_2
        SHX2_3 = SHX0_3 - SHX2_3
        SHX2_3 = #SHX2_3
        SHX3_3 = Config
        SHX3_3 = SHX3_3.Debug
        if SHX3_3 then
          SHX3_3 = print
          SHX4_3 = "[ExplosionHitOnCoords]: Distance:"
          SHX5_3 = SHX2_3
          SHX3_3(SHX4_3, SHX5_3)
        end
        if SHX2_3 < 100 then
          SHX3_3 = GetWorldPositionOfEntityBone
          SHX4_3 = SHX0_2
          SHX5_3 = SHX2_2
          SHX3_3 = SHX3_3(SHX4_3, SHX5_3)
          SHX4_3 = SHX0_3 - SHX3_3
          SHX5_3 = #SHX4_3
          SHX4_3 = SHX4_3 / SHX5_3
          SHX5_3 = SHX0_3 - SHX3_3
          SHX5_3 = #SHX5_3
          SHX6_3 = 1.0
          SHX7_3 = SHX5_3 / SHX6_3
          if SHX2_3 < 40 then
            SHX1_3 = 0.5
          end
          if SHX2_3 > 40 then
            SHX1_3 = 1.0
          end
          if SHX2_3 > 60 then
            SHX1_3 = 2.0
          end
          if SHX2_3 > 80 then
            SHX1_3 = 10.0
          end
          SHX8_3 = Config
          SHX8_3 = SHX8_3.Debug
          if SHX8_3 then
            SHX8_3 = print
            SHX9_3 = "[ExplosionHitOnCoords]: Inc Index PFX:"
            SHX10_3 = SHX1_3
            SHX8_3(SHX9_3, SHX10_3)
          end
          SHX8_3 = 30
          SHX9_3 = 0
          SHX10_3 = 1
          SHX11_3 = SHX7_3
          SHX12_3 = SHX1_3
          for SHX13_3 = SHX10_3, SHX11_3, SHX12_3 do
            SHX14_3 = SHX1_1
            if not SHX14_3 then
              return
            end
            if SHX8_3 > SHX9_3 then
              SHX14_3 = Config
              SHX14_3 = SHX14_3.Debug
              if SHX14_3 then
                SHX14_3 = print
                SHX15_3 = "[ExplosionHitOnCoords]: index = "
                SHX16_3 = SHX13_3
                SHX14_3(SHX15_3, SHX16_3)
              end
              SHX14_3 = UseParticleFxAsset
              SHX15_3 = SHX1_2.dict
              SHX14_3(SHX15_3)
              SHX14_3 = SHX13_3 * SHX6_3
              SHX14_3 = SHX4_3 * SHX14_3
              SHX14_3 = SHX3_3 + SHX14_3
              SHX15_3 = StartParticleFxLoopedAtCoord
              SHX16_3 = SHX1_2.particle
              SHX17_3 = SHX14_3.x
              SHX18_3 = SHX14_3.y
              SHX19_3 = SHX14_3.z
              SHX20_3 = 0.0
              SHX21_3 = 0.0
              SHX22_3 = 0.0
              SHX23_3 = SHX1_2.size
              SHX24_3 = false
              SHX25_3 = false
              SHX26_3 = false
              SHX15_3 = SHX15_3(SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3)
              SHX16_3 = SHX1_2.rgb
              if SHX16_3 then
                SHX16_3 = SetParticleFxLoopedColour
                SHX17_3 = SHX15_3
                SHX18_3 = SHX1_2.rgb
                SHX18_3 = SHX18_3.r
                SHX19_3 = SHX1_2.rgb
                SHX19_3 = SHX19_3.g
                SHX20_3 = SHX1_2.rgb
                SHX20_3 = SHX20_3.b
                SHX21_3 = 0
                SHX16_3(SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3)
              end
              SHX16_3 = SetParticleFxLoopedAlpha
              SHX17_3 = SHX15_3
              SHX18_3 = SHX1_2.alpha
              SHX16_3(SHX17_3, SHX18_3)
              SHX16_3 = PZFX
              SHX16_3 = SHX16_3.Effects
              SHX16_3 = SHX16_3.Utils
              SHX16_3 = SHX16_3.RemoveP
              SHX17_3 = SHX15_3
              SHX18_3 = 800
              SHX16_3(SHX17_3, SHX18_3)
              SHX9_3 = SHX9_3 + 1
            else
              SHX14_3 = Config
              SHX14_3 = SHX14_3.Debug
              if SHX14_3 then
                SHX14_3 = print
                SHX15_3 = "[ExplosionHitOnCoords]: counter PFX:"
                SHX16_3 = SHX9_3
                SHX14_3(SHX15_3, SHX16_3)
              end
              SHX14_3 = Config
              SHX14_3 = SHX14_3.Debug
              if SHX14_3 then
                SHX14_3 = print
                SHX15_3 = "[ExplosionHitOnCoords]: cap PFX:"
                SHX16_3 = SHX8_3
                SHX14_3(SHX15_3, SHX16_3)
              end
            end
            SHX14_3 = Wait
            SHX15_3 = 0
            SHX14_3(SHX15_3)
          end
          SHX10_3 = DamageEntitiesAround
          SHX11_3 = SHX0_3
          SHX12_3 = SHX1_2.hitrange
          SHX13_3 = SHX1_2.hitdmg
          SHX14_3 = SHX0_2
          SHX10_3(SHX11_3, SHX12_3, SHX13_3, SHX14_3)
        end
      end
      SHX2_3 = Wait
      SHX3_3 = 30
      SHX2_3(SHX3_3)
    end
  end
  SHX4_2(SHX5_2)
end
SHX3_1.ExplosionHitOnCoords = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2
  SHX19_2 = nil
  SHX20_2 = UseParticleFxAsset
  SHX21_2 = SHX5_2
  SHX20_2(SHX21_2)
  SHX20_2 = StartParticleFxLoopedOnEntity
  SHX21_2 = SHX6_2
  SHX22_2 = SHX16_2
  SHX23_2 = SHX0_2
  SHX24_2 = SHX1_2
  SHX25_2 = SHX2_2
  SHX26_2 = 0.0
  SHX27_2 = 0.0
  SHX28_2 = 0.0
  SHX29_2 = SHX7_2
  SHX30_2 = false
  SHX31_2 = false
  SHX32_2 = false
  SHX20_2 = SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2, SHX26_2, SHX27_2, SHX28_2, SHX29_2, SHX30_2, SHX31_2, SHX32_2)
  SHX19_2 = SHX20_2
  if SHX8_2 then
    SHX20_2 = SetParticleFxLoopedColour
    SHX21_2 = SHX19_2
    SHX22_2 = SHX8_2.r
    SHX23_2 = SHX8_2.g
    SHX24_2 = SHX8_2.b
    SHX25_2 = 0
    SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
  end
  SHX20_2 = SetParticleFxLoopedEvolution
  SHX21_2 = SHX19_2
  SHX22_2 = "speed"
  SHX23_2 = 1.0
  SHX24_2 = false
  SHX20_2(SHX21_2, SHX22_2, SHX23_2, SHX24_2)
  if SHX14_2 then
    SHX20_2 = SetParticleFxLoopedAlpha
    SHX21_2 = SHX19_2
    SHX22_2 = SHX14_2
    SHX20_2(SHX21_2, SHX22_2)
  end
  SHX20_2 = PZFX
  SHX20_2 = SHX20_2.Effects
  SHX20_2 = SHX20_2.Utils
  SHX20_2 = SHX20_2.RemoveP
  SHX21_2 = SHX19_2
  SHX20_2(SHX21_2)
  SHX20_2 = Wait
  SHX21_2 = 1
  SHX20_2(SHX21_2)
end
SHX3_1.DrainParticle = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
SHX3_1 = SHX3_1.Utils
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2
  SHX4_2 = PlayerPedId
  SHX4_2 = SHX4_2()
  SHX5_2 = GetEntityCoords
  SHX6_2 = SHX4_2
  SHX5_2 = SHX5_2(SHX6_2)
  SHX6_2 = CreateCam
  SHX7_2 = "DEFAULT_SCRIPTED_CAMERA"
  SHX8_2 = true
  SHX6_2 = SHX6_2(SHX7_2, SHX8_2)
  SHX7_2 = SetCamCoord
  SHX8_2 = SHX6_2
  SHX9_2 = SHX5_2.x
  SHX10_2 = SHX5_2.y
  SHX10_2 = SHX10_2 - SHX1_2
  SHX11_2 = SHX5_2.z
  SHX11_2 = SHX11_2 + 2
  SHX7_2(SHX8_2, SHX9_2, SHX10_2, SHX11_2)
  SHX7_2 = PointCamAtEntity
  SHX8_2 = SHX6_2
  SHX9_2 = SHX4_2
  SHX7_2(SHX8_2, SHX9_2)
  SHX7_2 = SetCamActive
  SHX8_2 = SHX6_2
  SHX9_2 = true
  SHX7_2(SHX8_2, SHX9_2)
  SHX7_2 = RenderScriptCams
  SHX8_2 = true
  SHX9_2 = false
  SHX10_2 = 0
  SHX11_2 = true
  SHX12_2 = true
  SHX7_2(SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2)
  SHX7_2 = GetGameTimer
  SHX7_2 = SHX7_2()
  SHX8_2 = Citizen
  SHX8_2 = SHX8_2.CreateThread
  function SHX9_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3
    while true do
      SHX0_3 = GetGameTimer
      SHX0_3 = SHX0_3()
      SHX1_3 = SHX7_2
      SHX0_3 = SHX0_3 - SHX1_3
      SHX1_3 = SHX0_2
      if not (SHX0_3 < SHX1_3) then
        break
      end
      SHX0_3 = Citizen
      SHX0_3 = SHX0_3.Wait
      SHX1_3 = 0
      SHX0_3(SHX1_3)
      SHX0_3 = GetGameTimer
      SHX0_3 = SHX0_3()
      SHX1_3 = SHX7_2
      SHX0_3 = SHX0_3 - SHX1_3
      SHX1_3 = SHX0_2
      SHX1_3 = SHX0_3 / SHX1_3
      SHX1_3 = SHX1_3 * 360
      SHX2_3 = SHX2_2
      SHX1_3 = SHX1_3 * SHX2_3
      SHX1_3 = SHX1_3 % 360
      SHX2_3 = math
      SHX2_3 = SHX2_3.rad
      SHX3_3 = SHX1_3
      SHX2_3 = SHX2_3(SHX3_3)
      SHX3_3 = SHX5_2.x
      SHX4_3 = SHX1_2
      SHX5_3 = math
      SHX5_3 = SHX5_3.cos
      SHX6_3 = SHX2_3
      SHX5_3 = SHX5_3(SHX6_3)
      SHX4_3 = SHX4_3 * SHX5_3
      SHX3_3 = SHX3_3 + SHX4_3
      SHX4_3 = SHX5_2.y
      SHX5_3 = SHX1_2
      SHX6_3 = math
      SHX6_3 = SHX6_3.sin
      SHX7_3 = SHX2_3
      SHX6_3 = SHX6_3(SHX7_3)
      SHX5_3 = SHX5_3 * SHX6_3
      SHX4_3 = SHX4_3 + SHX5_3
      SHX5_3 = SetCamCoord
      SHX6_3 = SHX6_2
      SHX7_3 = SHX3_3
      SHX8_3 = SHX4_3
      SHX9_3 = SHX5_2.z
      SHX9_3 = SHX9_3 + 2
      SHX5_3(SHX6_3, SHX7_3, SHX8_3, SHX9_3)
      SHX5_3 = PointCamAtEntity
      SHX6_3 = SHX6_2
      SHX7_3 = SHX4_2
      SHX5_3(SHX6_3, SHX7_3)
      SHX5_3 = SHX3_2
      if SHX5_3 then
        SHX5_3 = SetTimeScale
        SHX6_3 = SHX3_2
        SHX5_3(SHX6_3)
      end
    end
    SHX0_3 = SHX3_2
    if SHX0_3 then
      SHX0_3 = SetTimeScale
      SHX1_3 = 1.0
      SHX0_3(SHX1_3)
    end
    SHX0_3 = SetCamActive
    SHX1_3 = SHX6_2
    SHX2_3 = false
    SHX0_3(SHX1_3, SHX2_3)
    SHX0_3 = RenderScriptCams
    SHX1_3 = false
    SHX2_3 = false
    SHX3_3 = 0
    SHX4_3 = true
    SHX5_3 = true
    SHX0_3(SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3)
    SHX0_3 = DestroyCam
    SHX1_3 = SHX6_2
    SHX2_3 = true
    SHX0_3(SHX1_3, SHX2_3)
  end
  SHX8_2(SHX9_2)
end
SHX3_1.RotateCamAroundPlayer = SHX4_1
SHX3_1 = RegisterNetEvent
SHX4_1 = "pzfx:levitate:syncC"
SHX3_1(SHX4_1)
SHX3_1 = AddEventHandler
SHX4_1 = "pzfx:levitate:syncC"
function SHX5_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2
  SHX4_2 = SHX3_2 or nil
  if not SHX3_2 then
    SHX4_2 = false
  end
  if not SHX0_2 then
    SHX5_2 = cache
    SHX0_2 = SHX5_2.serverId
  end
  SHX5_2 = nil
  if SHX4_2 then
    SHX6_2 = NetToPed
    SHX7_2 = SHX0_2
    SHX6_2 = SHX6_2(SHX7_2)
    SHX5_2 = SHX6_2
  else
    SHX6_2 = GetPlayerPed
    SHX7_2 = GetPlayerFromServerId
    SHX8_2 = SHX0_2
    SHX7_2, SHX8_2, SHX9_2 = SHX7_2(SHX8_2)
    SHX6_2 = SHX6_2(SHX7_2, SHX8_2, SHX9_2)
    SHX5_2 = SHX6_2
  end
  if not SHX2_2 then
    SHX6_2 = SetEntityHasGravity
    SHX7_2 = SHX5_2
    SHX8_2 = false
    SHX6_2(SHX7_2, SHX8_2)
  end
  SHX6_2 = true
  SHX7_2 = SetTimeout
  SHX8_2 = SHX1_2.time
  function SHX9_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3
    SHX0_3 = false
    SHX6_2 = SHX0_3
    SHX0_3 = SetEntityHasGravity
    SHX1_3 = SHX5_2
    SHX2_3 = true
    SHX0_3(SHX1_3, SHX2_3)
    SHX0_3 = FreezeEntityPosition
    SHX1_3 = SHX5_2
    SHX2_3 = false
    SHX0_3(SHX1_3, SHX2_3)
  end
  SHX7_2(SHX8_2, SHX9_2)
  SHX7_2 = CreateThread
  function SHX8_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3
    SHX0_3 = 0
    SHX1_3 = SHX1_2.limit
    if not SHX1_3 then
      SHX1_3 = 1000
    end
    while true do
      SHX2_3 = SHX6_2
      if not SHX2_3 then
        break
      end
      SHX2_3 = Wait
      SHX3_3 = 1
      SHX2_3(SHX3_3)
      SHX2_3 = SHX2_2
      if SHX2_3 then
        SHX2_3 = SetEntityRotation
        SHX3_3 = SHX5_2
        SHX4_3 = 90.0
        SHX5_3 = 0.0
        SHX6_3 = 0.0
        SHX7_3 = 2
        SHX8_3 = true
        SHX2_3(SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3)
      end
      SHX2_3 = GetEntityVelocity
      SHX3_3 = SHX5_2
      SHX2_3 = SHX2_3(SHX3_3)
      if SHX0_3 > SHX1_3 then
        SHX3_3 = SHX0_3 % 2
        if 0 == SHX3_3 then
          SHX3_3 = SetEntityVelocity
          SHX4_3 = SHX5_2
          SHX5_3 = SHX2_3.x
          SHX6_3 = SHX2_3.y
          SHX7_3 = SHX1_2.step
          SHX7_3 = -SHX7_3
          SHX3_3(SHX4_3, SHX5_3, SHX6_3, SHX7_3)
        else
          SHX3_3 = SetEntityVelocity
          SHX4_3 = SHX5_2
          SHX5_3 = SHX2_3.x
          SHX6_3 = SHX2_3.y
          SHX7_3 = SHX1_2.step
          SHX3_3(SHX4_3, SHX5_3, SHX6_3, SHX7_3)
        end
      else
        SHX3_3 = SetEntityVelocity
        SHX4_3 = SHX5_2
        SHX5_3 = SHX2_3.x
        SHX6_3 = SHX2_3.y
        SHX7_3 = SHX1_2.step
        SHX3_3(SHX4_3, SHX5_3, SHX6_3, SHX7_3)
      end
      SHX0_3 = SHX0_3 + 1
    end
  end
  SHX7_2(SHX8_2)
end
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = RegisterNetEvent
SHX4_1 = "pzfx:beampropc"
function SHX5_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2
  SHX4_2 = HasNamedPtfxAssetLoaded
  SHX5_2 = SHX3_2.dict
  SHX4_2 = SHX4_2(SHX5_2)
  if not SHX4_2 then
    SHX4_2 = RequestNamedPtfxAsset
    SHX5_2 = SHX3_2.dict
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasNamedPtfxAssetLoaded
      SHX5_2 = SHX3_2.dict
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = SHX3_2.dictEnd
  if SHX4_2 then
    SHX4_2 = HasNamedPtfxAssetLoaded
    SHX5_2 = SHX3_2.dictEnd
    SHX4_2 = SHX4_2(SHX5_2)
    if not SHX4_2 then
      SHX4_2 = RequestNamedPtfxAsset
      SHX5_2 = SHX3_2.dictEnd
      SHX4_2(SHX5_2)
      while true do
        SHX4_2 = HasNamedPtfxAssetLoaded
        SHX5_2 = SHX3_2.dictEnd
        SHX4_2 = SHX4_2(SHX5_2)
        if SHX4_2 then
          break
        end
        SHX4_2 = Wait
        SHX5_2 = 10
        SHX4_2(SHX5_2)
      end
    end
  end
  SHX4_2 = SHX3_2.anim
  if SHX4_2 then
    SHX4_2 = RequestAnimDict
    SHX5_2 = SHX3_2.anim
    SHX5_2 = SHX5_2.dict
    SHX4_2(SHX5_2)
    while true do
      SHX4_2 = HasAnimDictLoaded
      SHX5_2 = SHX3_2.anim
      SHX5_2 = SHX5_2.dict
      SHX4_2 = SHX4_2(SHX5_2)
      if SHX4_2 then
        break
      end
      SHX4_2 = Wait
      SHX5_2 = 10
      SHX4_2(SHX5_2)
    end
  end
  SHX4_2 = nil
  SHX5_2 = false
  SHX6_2 = nil
  SHX7_2 = SHX3_2.npc
  if SHX7_2 then
    SHX6_2 = SHX3_2.npc
  else
    SHX7_2 = GetPlayerPed
    SHX8_2 = GetPlayerFromServerId
    SHX9_2 = SHX0_2
    SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2 = SHX8_2(SHX9_2)
    SHX7_2 = SHX7_2(SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    SHX6_2 = SHX7_2
  end
  SHX7_2 = GetEntityCoords
  SHX8_2 = SHX6_2
  SHX7_2 = SHX7_2(SHX8_2)
  SHX4_2 = SHX7_2
  SHX7_2 = GetEntityForwardVector
  SHX8_2 = SHX6_2
  SHX7_2 = SHX7_2(SHX8_2)
  SHX8_2 = GetEntityHeading
  SHX9_2 = SHX6_2
  SHX8_2 = SHX8_2(SHX9_2)
  SHX9_2 = GetGroundZFor_3dCoord
  SHX10_2 = SHX4_2.x
  SHX11_2 = SHX4_2.y
  SHX12_2 = SHX4_2.z
  SHX12_2 = SHX12_2 + 1.0
  SHX9_2, SHX10_2 = SHX9_2(SHX10_2, SHX11_2, SHX12_2)
  SHX11_2 = lib
  SHX11_2 = SHX11_2.requestModel
  SHX12_2 = "mp_f_freemode_01"
  SHX11_2 = SHX11_2(SHX12_2)
  SHX12_2 = CreatePed
  SHX13_2 = 0
  SHX14_2 = SHX11_2
  SHX15_2 = SHX4_2.x
  SHX16_2 = SHX7_2.x
  SHX16_2 = SHX16_2 * 1
  SHX15_2 = SHX15_2 + SHX16_2
  SHX16_2 = SHX4_2.y
  SHX17_2 = SHX7_2.y
  SHX17_2 = SHX17_2 * 1
  SHX16_2 = SHX16_2 + SHX17_2
  SHX17_2 = SHX10_2 + 0.1
  SHX18_2 = SHX8_2
  SHX19_2 = 0
  SHX20_2 = false
  SHX21_2 = true
  SHX12_2 = SHX12_2(SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2)
  SHX13_2 = SetEntityHeading
  SHX14_2 = SHX12_2
  SHX15_2 = SHX8_2
  SHX13_2(SHX14_2, SHX15_2)
  SHX13_2 = FreezeEntityPosition
  SHX14_2 = SHX12_2
  SHX15_2 = true
  SHX13_2(SHX14_2, SHX15_2)
  SHX13_2 = SetEntityCollision
  SHX14_2 = SHX12_2
  SHX15_2 = false
  SHX16_2 = false
  SHX13_2(SHX14_2, SHX15_2, SHX16_2)
  SHX13_2 = SetEntityVisible
  SHX14_2 = SHX12_2
  SHX15_2 = false
  SHX16_2 = 0
  SHX13_2(SHX14_2, SHX15_2, SHX16_2)
  if SHX1_2 then
    SHX13_2 = GetEntityCoords
    SHX14_2 = SHX1_2
    SHX13_2 = SHX13_2(SHX14_2)
    SHX2_2 = SHX13_2
  else
    SHX13_2 = GetGroundZFor_3dCoord
    SHX14_2 = SHX2_2.x
    SHX15_2 = SHX2_2.y
    SHX16_2 = SHX2_2.z
    SHX16_2 = SHX16_2 + 1.0
    SHX13_2, SHX14_2 = SHX13_2(SHX14_2, SHX15_2, SHX16_2)
    SHX5_2 = true
    SHX15_2 = lib
    SHX15_2 = SHX15_2.requestModel
    SHX16_2 = "mp_f_freemode_01"
    SHX15_2 = SHX15_2(SHX16_2)
    SHX16_2 = CreatePed
    SHX17_2 = 0
    SHX18_2 = SHX15_2
    SHX19_2 = SHX2_2.x
    SHX20_2 = SHX2_2.y
    SHX21_2 = SHX14_2 + 1.0
    SHX22_2 = 1
    SHX23_2 = 0
    SHX24_2 = false
    SHX25_2 = true
    SHX16_2 = SHX16_2(SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2, SHX23_2, SHX24_2, SHX25_2)
    SHX1_2 = SHX16_2
    SHX16_2 = FreezeEntityPosition
    SHX17_2 = SHX1_2
    SHX18_2 = true
    SHX16_2(SHX17_2, SHX18_2)
    SHX16_2 = SetEntityVisible
    SHX17_2 = SHX1_2
    SHX18_2 = false
    SHX19_2 = 0
    SHX16_2(SHX17_2, SHX18_2, SHX19_2)
  end
  SHX13_2 = GetEntityCoords
  SHX14_2 = SHX12_2
  SHX13_2 = SHX13_2(SHX14_2)
  SHX14_2 = vec3
  SHX15_2 = SHX13_2.x
  SHX16_2 = SHX13_2.y
  SHX17_2 = SHX13_2.z
  SHX14_2 = SHX14_2(SHX15_2, SHX16_2, SHX17_2)
  SHX4_2 = SHX14_2
  SHX14_2 = 0.0
  SHX15_2 = 0.0
  SHX16_2 = 0.0
  SHX17_2 = SHX3_2.latency
  if not SHX17_2 then
    SHX17_2 = 4
  end
  SHX18_2 = CreateThread
  function SHX19_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3, SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3, SHX27_3
    SHX0_3 = SHX4_2
    SHX1_3 = SHX2_2
    SHX0_3 = SHX0_3 - SHX1_3
    SHX0_3 = #SHX0_3
    SHX1_3 = 10.0
    SHX2_3 = 0
    SHX3_3 = SHX17_2
    SHX0_3 = SHX0_3 * SHX3_3
    SHX3_3 = nil
    SHX4_3 = nil
    SHX5_3 = SHX3_2.singleprop
    SHX6_3 = SHX3_2.props
    SHX7_3 = false
    while SHX2_3 < SHX0_3 do
      SHX8_3 = SHX14_2
      SHX8_3 = SHX8_3 + 0.0
      SHX14_2 = SHX8_3
      SHX8_3 = SHX15_2
      SHX9_3 = SHX17_2
      SHX9_3 = SHX1_3 / SHX9_3
      SHX9_3 = SHX9_3 / 10
      SHX8_3 = SHX8_3 + SHX9_3
      SHX15_2 = SHX8_3
      SHX8_3 = SHX16_2
      SHX8_3 = SHX8_3 + 0.0
      SHX16_2 = SHX8_3
      SHX8_3 = PZFX
      SHX8_3 = SHX8_3.Effects
      SHX8_3 = SHX8_3.Utils
      SHX8_3 = SHX8_3.CreaEMuoviParticella3
      SHX9_3 = SHX14_2
      SHX10_3 = SHX15_2
      SHX11_3 = SHX16_2
      SHX12_3 = SHX2_3
      SHX13_3 = SHX0_3
      SHX14_3 = SHX3_2.dict
      SHX15_3 = SHX3_2.particle
      SHX16_3 = SHX3_2.size
      SHX17_3 = SHX3_2.rgb
      SHX18_3 = SHX3_2.dictEnd
      SHX19_3 = SHX3_2.particleEnd
      SHX20_3 = SHX3_2.sizePend
      SHX21_3 = SHX3_2.rgbPend
      SHX22_3 = SHX3_2.sound
      SHX23_3 = SHX3_2.alpha1
      SHX24_3 = SHX3_2.alpha2
      SHX25_3 = SHX12_2
      SHX26_3 = SHX6_2
      SHX27_3 = SHX2_2
      SHX8_3(SHX9_3, SHX10_3, SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3, SHX27_3)
      if SHX5_3 then
        if not SHX7_3 then
          SHX7_3 = true
          SHX8_3 = SHX3_2.singleprop
          SHX9_3 = HasModelLoaded
          SHX10_3 = SHX8_3
          SHX9_3 = SHX9_3(SHX10_3)
          if not SHX9_3 then
            SHX9_3 = LoadPropDict
            SHX10_3 = SHX8_3
            SHX9_3(SHX10_3)
          end
          SHX9_3 = GetEntityForwardVector
          SHX10_3 = SHX6_2
          SHX9_3 = SHX9_3(SHX10_3)
          SHX10_3 = SetEntityHeading
          SHX11_3 = SHX1_2
          SHX12_3 = GetHeadingFromVector_2d
          SHX13_3 = SHX9_3.x
          SHX14_3 = SHX9_3.y
          SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3, SHX27_3 = SHX12_3(SHX13_3, SHX14_3)
          SHX10_3(SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3, SHX27_3)
          SHX10_3 = SetEntityHeading
          SHX11_3 = SHX6_2
          SHX12_3 = GetHeadingFromVector_2d
          SHX13_3 = SHX9_3.x
          SHX14_3 = SHX9_3.y
          SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3, SHX27_3 = SHX12_3(SHX13_3, SHX14_3)
          SHX10_3(SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3, SHX21_3, SHX22_3, SHX23_3, SHX24_3, SHX25_3, SHX26_3, SHX27_3)
          SHX10_3 = vector3
          SHX11_3 = SHX4_2.x
          SHX12_3 = SHX9_3.x
          SHX12_3 = SHX12_3 * SHX2_3
          SHX11_3 = SHX11_3 + SHX12_3
          SHX12_3 = SHX4_2.y
          SHX13_3 = SHX9_3.y
          SHX13_3 = SHX13_3 * SHX2_3
          SHX12_3 = SHX12_3 + SHX13_3
          SHX13_3 = SHX4_2.z
          SHX14_3 = SHX9_3.z
          SHX14_3 = SHX14_3 * SHX2_3
          SHX13_3 = SHX13_3 + SHX14_3
          SHX10_3 = SHX10_3(SHX11_3, SHX12_3, SHX13_3)
          SHX11_3 = CreateObject
          SHX12_3 = GetHashKey
          SHX13_3 = SHX8_3
          SHX12_3 = SHX12_3(SHX13_3)
          SHX13_3 = SHX10_3.x
          SHX14_3 = SHX10_3.y
          SHX15_3 = SHX13_2.z
          SHX15_3 = SHX15_3 + 0.5
          SHX16_3 = 0
          SHX17_3 = 0
          SHX18_3 = true
          SHX11_3 = SHX11_3(SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3)
          SHX4_3 = SHX11_3
          SHX11_3 = SHX3_2.anim
          if SHX11_3 then
            SHX11_3 = PlayEntityAnim
            SHX12_3 = SHX4_3
            SHX13_3 = SHX3_2.anim
            SHX13_3 = SHX13_3.name
            SHX14_3 = SHX3_2.anim
            SHX14_3 = SHX14_3.dict
            SHX15_3 = 1000.0
            SHX16_3 = true
            SHX17_3 = true
            SHX18_3 = true
            SHX19_3 = 0
            SHX20_3 = false
            SHX11_3(SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3, SHX18_3, SHX19_3, SHX20_3)
          end
          SHX11_3 = SetTimeout
          SHX12_3 = SHX3_2.delay
          function SHX13_3()
            -- [AI CLEANUP] Decompiled Lua - Fix these:
            -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
            -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
            -- 3. Replace goto/label with while/repeat-until where possible
            -- 4. Remove decompiler comments, add meaningful ones
            -- 5. Fix indentation and formatting
            
            local SHX0_4, SHX1_4
            SHX0_4 = DeleteEntity
            SHX1_4 = SHX4_3
            SHX0_4(SHX1_4)
          end
          SHX11_3(SHX12_3, SHX13_3)
        end
      elseif SHX6_3 then
        SHX8_3 = pairs
        SHX9_3 = SHX6_3
        SHX8_3, SHX9_3, SHX10_3, SHX11_3 = SHX8_3(SHX9_3)
        for SHX12_3, SHX13_3 in SHX8_3, SHX9_3, SHX10_3, SHX11_3 do
          SHX14_3 = SHX13_3.min
          if SHX2_3 > SHX14_3 then
            SHX14_3 = SHX13_3.max
            if SHX2_3 < SHX14_3 then
              SHX3_3 = SHX13_3.name
            end
          end
        end
        SHX8_3 = HasModelLoaded
        SHX9_3 = SHX3_3
        SHX8_3 = SHX8_3(SHX9_3)
        if not SHX8_3 then
          SHX8_3 = LoadPropDict
          SHX9_3 = SHX3_3
          SHX8_3(SHX9_3)
        end
        SHX8_3 = GetEntityForwardVector
        SHX9_3 = SHX6_2
        SHX8_3 = SHX8_3(SHX9_3)
        SHX9_3 = vector3
        SHX10_3 = SHX4_2.x
        SHX11_3 = SHX8_3.x
        SHX11_3 = SHX11_3 * SHX2_3
        SHX10_3 = SHX10_3 + SHX11_3
        SHX11_3 = SHX4_2.y
        SHX12_3 = SHX8_3.y
        SHX12_3 = SHX12_3 * SHX2_3
        SHX11_3 = SHX11_3 + SHX12_3
        SHX12_3 = SHX4_2.z
        SHX13_3 = SHX8_3.z
        SHX13_3 = SHX13_3 * SHX2_3
        SHX12_3 = SHX12_3 + SHX13_3
        SHX9_3 = SHX9_3(SHX10_3, SHX11_3, SHX12_3)
        SHX10_3 = CreateObject
        SHX11_3 = GetHashKey
        SHX12_3 = SHX3_3
        SHX11_3 = SHX11_3(SHX12_3)
        SHX12_3 = SHX9_3.x
        SHX13_3 = SHX9_3.y
        SHX14_3 = SHX13_2.z
        SHX14_3 = SHX14_3 - 0.5
        SHX15_3 = 0
        SHX16_3 = 0
        SHX17_3 = true
        SHX10_3 = SHX10_3(SHX11_3, SHX12_3, SHX13_3, SHX14_3, SHX15_3, SHX16_3, SHX17_3)
        SHX11_3 = SetTimeout
        SHX12_3 = SHX3_2.delay
        function SHX13_3()
          -- [AI CLEANUP] Decompiled Lua - Fix these:
          -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
          -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
          -- 3. Replace goto/label with while/repeat-until where possible
          -- 4. Remove decompiler comments, add meaningful ones
          -- 5. Fix indentation and formatting
          
          local SHX0_4, SHX1_4
          SHX0_4 = DeleteEntity
          SHX1_4 = SHX10_3
          SHX0_4(SHX1_4)
        end
        SHX11_3(SHX12_3, SHX13_3)
      end
      SHX2_3 = SHX2_3 + 1
      SHX8_3 = Wait
      SHX9_3 = 1
      SHX8_3(SHX9_3)
    end
    SHX8_3 = SHX5_2
    if SHX8_3 then
      SHX8_3 = DeletePed
      SHX9_3 = SHX1_2
      SHX8_3(SHX9_3)
    end
    SHX8_3 = DeletePed
    SHX9_3 = SHX12_2
    SHX8_3(SHX9_3)
    SHX8_3 = PZFX
    SHX8_3.DONE = true
    SHX8_3 = SHX3_2.npc
    if SHX8_3 then
      SHX8_3 = PedToNet
      SHX9_3 = SHX3_2.npc
      SHX8_3 = SHX8_3(SHX9_3)
      SHX9_3 = Config
      SHX9_3 = SHX9_3.Debug
      if SHX9_3 then
        SHX9_3 = print
        SHX10_3 = "PZFX NPC : DONE "
        SHX11_3 = SHX8_3
        SHX9_3(SHX10_3, SHX11_3)
      end
      SHX9_3 = PZFX
      SHX9_3 = SHX9_3.Npc
      SHX9_3[SHX8_3] = true
    end
  end
  SHX18_2(SHX19_2)
end
SHX3_1(SHX4_1, SHX5_1)
function SHX3_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2
  SHX3_2 = SHX1_2 * SHX2_2
  SHX3_2 = SHX0_2 + SHX3_2
  return SHX3_2
end
GetCoordsInDirection = SHX3_1
function SHX3_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX1_2 = vector3
  SHX2_2 = math
  SHX2_2 = SHX2_2.rad
  SHX3_2 = SHX0_2.x
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = math
  SHX3_2 = SHX3_2.rad
  SHX4_2 = SHX0_2.y
  SHX3_2 = SHX3_2(SHX4_2)
  SHX4_2 = math
  SHX4_2 = SHX4_2.rad
  SHX5_2 = SHX0_2.z
  SHX4_2, SHX5_2, SHX6_2, SHX7_2 = SHX4_2(SHX5_2)
  SHX1_2 = SHX1_2(SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2)
  SHX2_2 = vector3
  SHX3_2 = math
  SHX3_2 = SHX3_2.sin
  SHX4_2 = SHX1_2.z
  SHX3_2 = SHX3_2(SHX4_2)
  SHX3_2 = -SHX3_2
  SHX4_2 = math
  SHX4_2 = SHX4_2.abs
  SHX5_2 = math
  SHX5_2 = SHX5_2.cos
  SHX6_2 = SHX1_2.x
  SHX5_2, SHX6_2, SHX7_2 = SHX5_2(SHX6_2)
  SHX4_2 = SHX4_2(SHX5_2, SHX6_2, SHX7_2)
  SHX3_2 = SHX3_2 * SHX4_2
  SHX4_2 = math
  SHX4_2 = SHX4_2.cos
  SHX5_2 = SHX1_2.z
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = math
  SHX5_2 = SHX5_2.abs
  SHX6_2 = math
  SHX6_2 = SHX6_2.cos
  SHX7_2 = SHX1_2.x
  SHX6_2, SHX7_2 = SHX6_2(SHX7_2)
  SHX5_2 = SHX5_2(SHX6_2, SHX7_2)
  SHX4_2 = SHX4_2 * SHX5_2
  SHX5_2 = math
  SHX5_2 = SHX5_2.sin
  SHX6_2 = SHX1_2.x
  SHX5_2, SHX6_2, SHX7_2 = SHX5_2(SHX6_2)
  SHX2_2 = SHX2_2(SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2)
  return SHX2_2
end
RotationToDirection = SHX3_1
function SHX3_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX2_2 = GetEntityCoords
  SHX3_2 = SHX0_2
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = GetEntityRotation
  SHX4_2 = SHX0_2
  SHX5_2 = 2
  SHX3_2 = SHX3_2(SHX4_2, SHX5_2)
  SHX4_2 = RotationToDirection
  SHX5_2 = SHX3_2
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetCoordsInDirection
  SHX6_2 = SHX2_2
  SHX7_2 = SHX4_2
  SHX8_2 = SHX1_2
  return SHX5_2(SHX6_2, SHX7_2, SHX8_2)
end
GetPlayerGazeCoords = SHX3_1
function SHX3_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2, SHX14_2, SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2
  SHX4_2 = GetGamePool
  SHX5_2 = "CPed"
  SHX4_2 = SHX4_2(SHX5_2)
  SHX5_2 = GetGamePool
  SHX6_2 = "CVehicle"
  SHX5_2 = SHX5_2(SHX6_2)
  SHX6_2 = GetGamePool
  SHX7_2 = "CObject"
  SHX6_2 = SHX6_2(SHX7_2)
  SHX7_2 = ipairs
  SHX8_2 = SHX4_2
  SHX7_2, SHX8_2, SHX9_2, SHX10_2 = SHX7_2(SHX8_2)
  for SHX11_2, SHX12_2 in SHX7_2, SHX8_2, SHX9_2, SHX10_2 do
    if SHX12_2 ~= SHX3_2 then
      SHX13_2 = GetEntityCoords
      SHX14_2 = SHX12_2
      SHX13_2 = SHX13_2(SHX14_2)
      SHX14_2 = DoesEntityExist
      SHX15_2 = SHX12_2
      SHX14_2 = SHX14_2(SHX15_2)
      if SHX14_2 then
        SHX14_2 = GetEntityCoords
        SHX15_2 = SHX12_2
        SHX14_2 = SHX14_2(SHX15_2)
        SHX14_2 = SHX14_2 - SHX0_2
        SHX14_2 = #SHX14_2
        if SHX1_2 >= SHX14_2 then
          SHX14_2 = ApplyDamageToPedLaser
          SHX15_2 = SHX12_2
          SHX16_2 = SHX2_2
          SHX14_2(SHX15_2, SHX16_2)
        end
      end
    end
  end
  SHX7_2 = ipairs
  SHX8_2 = SHX5_2
  SHX7_2, SHX8_2, SHX9_2, SHX10_2 = SHX7_2(SHX8_2)
  for SHX11_2, SHX12_2 in SHX7_2, SHX8_2, SHX9_2, SHX10_2 do
    SHX13_2 = GetEntityCoords
    SHX14_2 = SHX12_2
    SHX13_2 = SHX13_2(SHX14_2)
    SHX14_2 = DoesEntityExist
    SHX15_2 = SHX12_2
    SHX14_2 = SHX14_2(SHX15_2)
    if SHX14_2 then
      SHX14_2 = GetEntityCoords
      SHX15_2 = SHX12_2
      SHX14_2 = SHX14_2(SHX15_2)
      SHX14_2 = SHX14_2 - SHX0_2
      SHX14_2 = #SHX14_2
      if SHX1_2 >= SHX14_2 then
        SHX14_2 = ApplyDamageToVehicle
        SHX15_2 = SHX12_2
        SHX16_2 = SHX2_2
        SHX14_2(SHX15_2, SHX16_2)
        SHX14_2 = AddExplosion
        SHX15_2 = SHX13_2.x
        SHX16_2 = SHX13_2.y
        SHX17_2 = SHX13_2.z
        SHX18_2 = 0
        SHX19_2 = 1.0
        SHX20_2 = true
        SHX21_2 = false
        SHX22_2 = 1.0
        SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
      end
    end
  end
  SHX7_2 = ipairs
  SHX8_2 = SHX6_2
  SHX7_2, SHX8_2, SHX9_2, SHX10_2 = SHX7_2(SHX8_2)
  for SHX11_2, SHX12_2 in SHX7_2, SHX8_2, SHX9_2, SHX10_2 do
    SHX13_2 = GetEntityCoords
    SHX14_2 = SHX12_2
    SHX13_2 = SHX13_2(SHX14_2)
    SHX14_2 = DoesEntityExist
    SHX15_2 = SHX12_2
    SHX14_2 = SHX14_2(SHX15_2)
    if SHX14_2 then
      SHX14_2 = GetEntityCoords
      SHX15_2 = SHX12_2
      SHX14_2 = SHX14_2(SHX15_2)
      SHX14_2 = SHX14_2 - SHX0_2
      SHX14_2 = #SHX14_2
      if SHX1_2 >= SHX14_2 then
        SHX14_2 = AddExplosion
        SHX15_2 = SHX13_2.x
        SHX16_2 = SHX13_2.y
        SHX17_2 = SHX13_2.z
        SHX18_2 = 0
        SHX19_2 = 1.0
        SHX20_2 = false
        SHX21_2 = false
        SHX22_2 = 0.0
        SHX14_2(SHX15_2, SHX16_2, SHX17_2, SHX18_2, SHX19_2, SHX20_2, SHX21_2, SHX22_2)
        SHX14_2 = ApplyDamageToObject
        SHX15_2 = SHX12_2
        SHX16_2 = SHX2_2
        SHX14_2(SHX15_2, SHX16_2)
      end
    end
  end
end
DamageEntitiesAround = SHX3_1
SHX3_1 = {}
FIRED_PED = SHX3_1
function SHX3_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = IsEntityAPed
  SHX3_2 = SHX0_2
  SHX2_2 = SHX2_2(SHX3_2)
  if SHX2_2 then
    SHX2_2 = FIRED_PED
    SHX2_2 = SHX2_2[SHX0_2]
    if not SHX2_2 then
      SHX2_2 = PZFX
      SHX2_2 = SHX2_2.Game
      SHX2_2 = SHX2_2.Fire
      SHX3_2 = 500
      SHX4_2 = SHX0_2
      SHX2_2(SHX3_2, SHX4_2)
      SHX2_2 = FIRED_PED
      SHX2_2[SHX0_2] = 1
      SHX2_2 = SetTimeout
      SHX3_2 = 2000
      function SHX4_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3
        SHX0_3 = FIRED_PED
        SHX1_3 = SHX0_2
        SHX0_3[SHX1_3] = nil
      end
      SHX2_2(SHX3_2, SHX4_2)
    end
    SHX2_2 = ApplyDamageToPed
    SHX3_2 = SHX0_2
    SHX4_2 = SHX1_2
    SHX5_2 = true
    SHX2_2(SHX3_2, SHX4_2, SHX5_2)
  end
end
ApplyDamageToPedLaser = SHX3_1
function SHX3_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = IsEntityAVehicle
  SHX3_2 = SHX0_2
  SHX2_2 = SHX2_2(SHX3_2)
  if SHX2_2 then
    SHX2_2 = SetVehicleEngineHealth
    SHX3_2 = SHX0_2
    SHX4_2 = GetVehicleEngineHealth
    SHX5_2 = SHX0_2
    SHX4_2 = SHX4_2(SHX5_2)
    SHX5_2 = SHX1_2 * 100
    SHX4_2 = SHX4_2 - SHX5_2
    SHX2_2(SHX3_2, SHX4_2)
  end
end
ApplyDamageToVehicle = SHX3_1
function SHX3_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = IsEntityAnObject
  SHX3_2 = SHX0_2
  SHX2_2 = SHX2_2(SHX3_2)
  if SHX2_2 then
    SHX2_2 = SetEntityHealth
    SHX3_2 = SHX0_2
    SHX4_2 = GetEntityHealth
    SHX5_2 = SHX0_2
    SHX4_2 = SHX4_2(SHX5_2)
    SHX5_2 = SHX1_2 * 100
    SHX4_2 = SHX4_2 - SHX5_2
    SHX2_2(SHX3_2, SHX4_2)
  end
end
ApplyDamageToObject = SHX3_1
function SHX3_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2
  SHX0_2 = PZFX
  SHX0_2 = SHX0_2.DONE
  return SHX0_2
end
GetDone = SHX3_1
function SHX3_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2
  SHX1_2 = PZFX
  SHX1_2.DONE = SHX0_2
end
SetDone = SHX3_1
function SHX3_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2
  SHX1_2 = PZFX
  SHX1_2 = SHX1_2.Npc
  SHX1_2 = SHX1_2[SHX0_2]
  return SHX1_2
end
GetNpcDone = SHX3_1
function SHX3_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX2_2 = Config
  SHX2_2 = SHX2_2.Debug
  if SHX2_2 then
    SHX2_2 = print
    SHX3_2 = "[PZFX | DONE] NPC : "
    SHX4_2 = SHX0_2
    SHX5_2 = SHX1_2
    SHX2_2(SHX3_2, SHX4_2, SHX5_2)
  end
  SHX2_2 = PZFX
  SHX2_2 = SHX2_2.Npc
  SHX2_2[SHX0_2] = SHX1_2
end
SetNpcDone = SHX3_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2
  SHX3_2 = PZFX
  SHX3_2 = SHX3_2.Effects
  SHX3_2 = SHX3_2.List
  SHX3_2 = SHX3_2[SHX0_2]
  SHX4_2 = SHX1_2
  SHX5_2 = SHX2_2
  return SHX3_2(SHX4_2, SHX5_2)
end
SHX3_1.GetEffect = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX4_2, SHX5_2, SHX6_2, SHX7_2
  if "steps" == SHX0_2 then
    SHX3_2.coords = SHX2_2
    SHX4_2 = PZFX
    SHX4_2 = SHX4_2.Effects
    SHX4_2 = SHX4_2.Steps
    SHX5_2 = SHX3_2
    return SHX4_2(SHX5_2)
  elseif "path" == SHX0_2 then
    SHX3_2.coords = SHX2_2
    SHX4_2 = PZFX
    SHX4_2 = SHX4_2.Effects
    SHX4_2 = SHX4_2.Path
    SHX5_2 = SHX3_2
    return SHX4_2(SHX5_2)
  else
    SHX4_2 = PZFX
    SHX4_2 = SHX4_2.Effects
    SHX4_2 = SHX4_2.List2
    SHX4_2 = SHX4_2[SHX0_2]
    SHX5_2 = SHX1_2
    SHX6_2 = SHX2_2
    SHX7_2 = SHX3_2
    return SHX4_2(SHX5_2, SHX6_2, SHX7_2)
  end
end
SHX3_1.GetEffect2 = SHX4_1
function SHX3_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX1_2 = math
  SHX1_2 = SHX1_2.rad
  SHX2_2 = SHX0_2.z
  SHX1_2 = SHX1_2(SHX2_2)
  SHX2_2 = math
  SHX2_2 = SHX2_2.rad
  SHX3_2 = SHX0_2.x
  SHX2_2 = SHX2_2(SHX3_2)
  SHX3_2 = math
  SHX3_2 = SHX3_2.abs
  SHX4_2 = math
  SHX4_2 = SHX4_2.cos
  SHX5_2 = SHX2_2
  SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2 = SHX4_2(SHX5_2)
  SHX3_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2)
  SHX4_2 = vector3
  SHX5_2 = math
  SHX5_2 = SHX5_2.sin
  SHX6_2 = SHX1_2
  SHX5_2 = SHX5_2(SHX6_2)
  SHX5_2 = -SHX5_2
  SHX5_2 = SHX5_2 * SHX3_2
  SHX6_2 = math
  SHX6_2 = SHX6_2.cos
  SHX7_2 = SHX1_2
  SHX6_2 = SHX6_2(SHX7_2)
  SHX6_2 = SHX6_2 * SHX3_2
  SHX7_2 = math
  SHX7_2 = SHX7_2.sin
  SHX8_2 = SHX2_2
  SHX7_2, SHX8_2 = SHX7_2(SHX8_2)
  return SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2)
end
RotAnglesToVec = SHX3_1
SHX3_1 = {}
LOOPFX = SHX3_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX6_2, SHX7_2, SHX8_2, SHX9_2
  SHX6_2 = SHX3_2 or nil
  if not SHX3_2 then
    SHX6_2 = 1900
  end
  SHX7_2 = LOOPFX
  SHX8_2 = cache
  SHX8_2 = SHX8_2.serverId
  SHX9_2 = SHX4_2
  SHX8_2 = SHX8_2 .. SHX9_2
  SHX7_2[SHX8_2] = true
  SHX7_2 = SetTimeout
  SHX8_2 = SHX5_2
  function SHX9_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3
    SHX0_3 = LOOPFX
    SHX1_3 = cache
    SHX1_3 = SHX1_3.serverId
    SHX2_3 = SHX4_2
    SHX1_3 = SHX1_3 .. SHX2_3
    SHX0_3[SHX1_3] = false
  end
  SHX7_2(SHX8_2, SHX9_2)
  SHX7_2 = CreateThread
  function SHX8_2()
    -- [AI CLEANUP] Decompiled Lua - Fix these:
    -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
    -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
    -- 3. Replace goto/label with while/repeat-until where possible
    -- 4. Remove decompiler comments, add meaningful ones
    -- 5. Fix indentation and formatting
    
    local SHX0_3, SHX1_3, SHX2_3, SHX3_3
    while true do
      SHX0_3 = LOOPFX
      SHX1_3 = cache
      SHX1_3 = SHX1_3.serverId
      SHX2_3 = SHX4_2
      SHX1_3 = SHX1_3 .. SHX2_3
      SHX0_3 = SHX0_3[SHX1_3]
      if not SHX0_3 then
        break
      end
      SHX0_3 = PZFX
      SHX0_3 = SHX0_3.Effects
      SHX0_3 = SHX0_3.GetEffect
      SHX1_3 = SHX0_2
      SHX2_3 = SHX1_2
      SHX3_3 = SHX2_2
      SHX0_3(SHX1_3, SHX2_3, SHX3_3)
      SHX0_3 = Wait
      SHX1_3 = SHX6_2
      SHX0_3(SHX1_3)
    end
  end
  SHX7_2(SHX8_2)
end
SHX3_1.StartLoopFx = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
function SHX4_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2
  SHX1_2 = LOOPFX
  SHX2_2 = cache
  SHX2_2 = SHX2_2.serverId
  SHX3_2 = SHX0_2
  SHX2_2 = SHX2_2 .. SHX3_2
  SHX1_2[SHX2_2] = false
end
SHX3_1.StopLoopFx = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
SHX4_1 = {}
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.Spring
SHX4_1.spring = SHX5_1
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.Bone
SHX4_1.bone = SHX5_1
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.Hands
SHX4_1.hands = SHX5_1
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.Foots
SHX4_1.foots = SHX5_1
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.Circle
SHX4_1.circle = SHX5_1
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.Cross
SHX4_1.cross = SHX5_1
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.Aura
SHX4_1.aura = SHX5_1
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.AuraPower
SHX4_1.aurapower = SHX5_1
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.AuraWp
SHX4_1.aurawp = SHX5_1
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.Beam2
SHX4_1.beam = SHX5_1
SHX3_1.List = SHX4_1
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Effects
SHX4_1 = {}
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.Beam2
SHX4_1.beam = SHX5_1
SHX3_1.List2 = SHX4_1
SHX3_1 = exports
SHX4_1 = "IsAiming"
SHX5_1 = PZFX
SHX5_1 = SHX5_1.IsAiming
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = exports
SHX4_1 = "GetEffect2"
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.GetEffect2
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = exports
SHX4_1 = "CastSpellTo"
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.CastSpellTo
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = exports
SHX4_1 = "GetEffect"
SHX5_1 = PZFX
SHX5_1 = SHX5_1.Effects
SHX5_1 = SHX5_1.GetEffect
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = exports
SHX4_1 = "GetDone"
SHX5_1 = GetDone
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = exports
SHX4_1 = "SetDone"
SHX5_1 = SetDone
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = exports
SHX4_1 = "GetNpcDone"
SHX5_1 = GetNpcDone
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = exports
SHX4_1 = "SetNpcDone"
SHX5_1 = SetNpcDone
SHX3_1(SHX4_1, SHX5_1)
SHX3_1 = exports
SHX4_1 = "InjectLib"
function SHX5_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2
  SHX0_2 = PZFX
  return SHX0_2
end
SHX3_1(SHX4_1, SHX5_1)
