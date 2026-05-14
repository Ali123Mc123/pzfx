-- [AI CLEANUP] Decompiled Lua - Fix these:
-- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
-- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
-- 3. Replace goto/label with while/repeat-until where possible
-- 4. Remove decompiler comments, add meaningful ones
-- 5. Fix indentation and formatting

local SHX0_1, SHX1_1, SHX2_1, SHX3_1
SHX0_1 = exports
SHX0_1 = SHX0_1.pzfx
SHX1_1 = SHX0_1
SHX0_1 = SHX0_1.InjectLib
SHX0_1 = SHX0_1(SHX1_1)
PZFX = SHX0_1
SHX0_1 = PZFX
SHX0_1.DONE = true
SHX0_1 = PZFX
SHX0_1.ONLY_CLASS = false
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:fireb"
SHX0_1(SHX1_1)
SHX0_1 = AddEventHandler
SHX1_1 = "pzfx:fireb"
function SHX2_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2
  SHX0_2 = PZFX
  SHX0_2 = SHX0_2.Spellbook
  SHX0_2 = SHX0_2.FireB
  SHX0_2()
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:meteor"
SHX0_1(SHX1_1)
SHX0_1 = AddEventHandler
SHX1_1 = "pzfx:meteor"
function SHX2_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2
  SHX0_2 = PZFX
  SHX0_2 = SHX0_2.Spellbook
  SHX0_2 = SHX0_2.Meteor
  SHX0_2()
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:teleport"
SHX0_1(SHX1_1)
SHX0_1 = AddEventHandler
SHX1_1 = "pzfx:teleport"
function SHX2_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2
  SHX0_2 = PZFX
  SHX0_2 = SHX0_2.Spellbook
  SHX0_2 = SHX0_2.Teleport
  SHX0_2()
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:smartcast"
SHX0_1(SHX1_1)
SHX0_1 = AddEventHandler
SHX1_1 = "pzfx:smartcast"
function SHX2_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2
  SHX0_2 = PZFX
  SHX0_2 = SHX0_2.Spellbook
  SHX0_2 = SHX0_2.Smartacast
  SHX0_2()
end
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = PZFX
SHX0_1 = SHX0_1.Spellbook
function SHX1_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2
  if "fireb" == SHX0_2 then
    SHX3_2 = PZFX
    SHX3_2 = SHX3_2.Spellbook
    SHX3_2 = SHX3_2.FireB
    SHX4_2 = SHX1_2
    SHX5_2 = SHX2_2
    SHX3_2(SHX4_2, SHX5_2)
  end
end
SHX0_1.Cast = SHX1_1
SHX0_1 = PZFX
SHX0_1 = SHX0_1.Spellbook
function SHX1_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2
  SHX2_2 = SHX1_2 or nil
  if not SHX1_2 then
    SHX2_2 = exports
    SHX2_2 = SHX2_2.pzfx
    SHX3_2 = SHX2_2
    SHX2_2 = SHX2_2.GetSpell
    SHX4_2 = SpellInfo
    SHX4_2 = SHX4_2.fireb
    SHX2_2 = SHX2_2(SHX3_2, SHX4_2)
  end
  SHX3_2 = exports
  SHX3_2 = SHX3_2.pzfx
  SHX4_2 = SHX3_2
  SHX3_2 = SHX3_2.GetIsCasting
  SHX3_2 = SHX3_2(SHX4_2)
  if not SHX3_2 then
    SHX3_2 = SHX2_2.active
    if not SHX3_2 then
      SHX3_2 = exports
      SHX3_2 = SHX3_2.pzfx
      SHX4_2 = SHX3_2
      SHX3_2 = SHX3_2.SetIsCasting
      SHX5_2 = true
      SHX3_2(SHX4_2, SHX5_2)
      SHX3_2 = SHX0_2 or SHX3_2
      if not SHX0_2 then
        SHX3_2 = PZFX
        SHX3_2 = SHX3_2.Effects
        SHX3_2 = SHX3_2.Utils
        SHX3_2 = SHX3_2.GetCoordsBall
        SHX4_2 = Config
        SHX4_2 = SHX4_2.Target
        SHX4_2 = SHX4_2.Marker
        SHX5_2 = nil
        SHX6_2 = nil
        SHX7_2 = false
        SHX3_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2, SHX7_2)
      end
      SHX4_2 = vector3
      SHX5_2 = 0
      SHX6_2 = 0
      SHX7_2 = 0
      SHX4_2 = SHX4_2(SHX5_2, SHX6_2, SHX7_2)
      if SHX3_2 ~= SHX4_2 and nil ~= SHX3_2 then
        SHX4_2 = PZFX
        SHX4_2 = SHX4_2.Spellbook
        SHX4_2 = SHX4_2.DoFireb
        SHX5_2 = SHX3_2
        SHX6_2 = SHX2_2
        SHX7_2 = true
        SHX4_2(SHX5_2, SHX6_2, SHX7_2)
      end
  end
  else
    SHX3_2 = Messages
    SHX3_2 = SHX3_2.Notify
    SHX3_2 = SHX3_2.EnableCd
    if SHX3_2 then
      SHX3_2 = lib
      SHX3_2 = SHX3_2.notify
      SHX4_2 = Messages
      SHX4_2 = SHX4_2.Notify
      SHX4_2 = SHX4_2.Cd
      SHX3_2(SHX4_2)
    end
  end
  SHX3_2 = exports
  SHX3_2 = SHX3_2.pzfx
  SHX4_2 = SHX3_2
  SHX3_2 = SHX3_2.SetIsCasting
  SHX5_2 = false
  SHX3_2(SHX4_2, SHX5_2)
end
SHX0_1.FireB = SHX1_1
SHX0_1 = PZFX
SHX0_1 = SHX0_1.Spellbook
function SHX1_1(SHX0_2, SHX1_2, SHX2_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2
  SHX3_2 = nil
  if SHX2_2 then
    SHX4_2 = exports
    SHX4_2 = SHX4_2.pzfx
    SHX5_2 = SHX4_2
    SHX4_2 = SHX4_2.GetSpell
    SHX6_2 = SpellInfo
    SHX6_2 = SHX6_2.fireb
    SHX4_2 = SHX4_2(SHX5_2, SHX6_2)
    SHX3_2 = SHX4_2
  else
    SHX3_2 = SHX1_2
  end
  SHX4_2 = false
  SHX5_2 = true
  SHX6_2 = SHX3_2.fx
  SHX6_2 = SHX6_2.anim
  if SHX6_2 then
    SHX6_2 = PZFX
    SHX6_2 = SHX6_2.Game
    SHX6_2 = SHX6_2.Utils
    SHX6_2 = SHX6_2.PlayAnimAfter
    SHX7_2 = PlayerId
    SHX7_2 = SHX7_2()
    SHX8_2 = 0
    SHX9_2 = SHX3_2.fx
    SHX9_2 = SHX9_2.anim
    SHX9_2 = SHX9_2.dict
    SHX10_2 = SHX3_2.fx
    SHX10_2 = SHX10_2.anim
    SHX10_2 = SHX10_2.name
    SHX11_2 = 1000
    SHX12_2 = true
    SHX6_2(SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2)
  end
  SHX6_2 = PZFX
  SHX6_2 = SHX6_2.Game
  SHX6_2 = SHX6_2.Utils
  SHX6_2 = SHX6_2.PlaySoundAfter
  SHX7_2 = 500
  SHX8_2 = "lunch_fireb"
  SHX6_2(SHX7_2, SHX8_2)
  SHX6_2 = PZFX
  SHX6_2 = SHX6_2.Effects
  SHX6_2 = SHX6_2.Hands
  SHX7_2 = nil
  SHX8_2 = SHX3_2.fx
  SHX8_2 = SHX8_2.hands
  SHX6_2(SHX7_2, SHX8_2)
  SHX6_2 = Wait
  SHX7_2 = 400
  SHX6_2(SHX7_2)
  while SHX5_2 do
    SHX6_2 = Wait
    SHX7_2 = 0
    SHX6_2(SHX7_2)
    if not SHX4_2 then
      SHX4_2 = true
      SHX6_2 = SetTimeout
      SHX7_2 = 200
      function SHX8_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3, SHX2_3, SHX3_3
        SHX0_3 = PZFX
        SHX0_3.DONE = false
        SHX0_3 = PZFX
        SHX0_3 = SHX0_3.Effects
        SHX0_3 = SHX0_3.Beam2
        SHX1_3 = nil
        SHX2_3 = SHX0_2
        SHX3_3 = SHX3_2.fx
        SHX3_3 = SHX3_3.beam
        SHX0_3(SHX1_3, SHX2_3, SHX3_3)
        while true do
          SHX0_3 = PZFX
          SHX0_3 = SHX0_3.DONE
          if SHX0_3 then
            break
          end
          SHX0_3 = Wait
          SHX1_3 = 1
          SHX0_3(SHX1_3)
        end
        SHX0_3 = PZFX
        SHX0_3 = SHX0_3.Game
        SHX0_3 = SHX0_3.TriggerDamage
        SHX1_3 = SHX0_2
        SHX2_3 = SHX3_2
        SHX0_3(SHX1_3, SHX2_3)
      end
      SHX6_2(SHX7_2, SHX8_2)
      SHX5_2 = false
      SHX6_2 = SpellCd
      SHX7_2 = SHX3_2
      SHX6_2(SHX7_2)
    end
    SHX6_2 = exports
    SHX6_2 = SHX6_2.pzfx
    SHX7_2 = SHX6_2
    SHX6_2 = SHX6_2.SetIsCasting
    SHX8_2 = false
    SHX6_2(SHX7_2, SHX8_2)
  end
end
SHX0_1.DoFireb = SHX1_1
SHX0_1 = PZFX
SHX0_1 = SHX0_1.Spellbook
function SHX1_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2
  SHX0_2 = exports
  SHX0_2 = SHX0_2.pzfx
  SHX1_2 = SHX0_2
  SHX0_2 = SHX0_2.GetSpell
  SHX2_2 = SpellInfo
  SHX2_2 = SHX2_2.meteor
  SHX0_2 = SHX0_2(SHX1_2, SHX2_2)
  SHX1_2 = exports
  SHX1_2 = SHX1_2.pzfx
  SHX2_2 = SHX1_2
  SHX1_2 = SHX1_2.GetIsCasting
  SHX1_2 = SHX1_2(SHX2_2)
  if not SHX1_2 then
    SHX1_2 = SHX0_2.active
    if not SHX1_2 then
      SHX1_2 = exports
      SHX1_2 = SHX1_2.pzfx
      SHX2_2 = SHX1_2
      SHX1_2 = SHX1_2.SetIsCasting
      SHX3_2 = true
      SHX1_2(SHX2_2, SHX3_2)
      SHX1_2 = PZFX
      SHX1_2 = SHX1_2.Effects
      SHX1_2 = SHX1_2.Utils
      SHX1_2 = SHX1_2.GetCoordsBall
      SHX2_2 = Config
      SHX2_2 = SHX2_2.Target
      SHX2_2 = SHX2_2.MarkerAoe
      SHX3_2 = nil
      SHX4_2 = 4.0
      SHX5_2 = true
      SHX1_2 = SHX1_2(SHX2_2, SHX3_2, SHX4_2, SHX5_2)
      SHX2_2 = vector3
      SHX3_2 = 0
      SHX4_2 = 0
      SHX5_2 = 0
      SHX2_2 = SHX2_2(SHX3_2, SHX4_2, SHX5_2)
      if SHX1_2 ~= SHX2_2 and nil ~= SHX1_2 then
        SHX2_2 = PZFX
        SHX2_2 = SHX2_2.Spellbook
        SHX2_2 = SHX2_2.DoMeteor
        SHX3_2 = SHX1_2
        SHX2_2(SHX3_2)
      end
  end
  else
    SHX1_2 = Messages
    SHX1_2 = SHX1_2.Notify
    SHX1_2 = SHX1_2.EnableCd
    if SHX1_2 then
      SHX1_2 = lib
      SHX1_2 = SHX1_2.notify
      SHX2_2 = Messages
      SHX2_2 = SHX2_2.Notify
      SHX2_2 = SHX2_2.Cd
      SHX1_2(SHX2_2)
    end
  end
  SHX1_2 = exports
  SHX1_2 = SHX1_2.pzfx
  SHX2_2 = SHX1_2
  SHX1_2 = SHX1_2.SetIsCasting
  SHX3_2 = false
  SHX1_2(SHX2_2, SHX3_2)
end
SHX0_1.Meteor = SHX1_1
SHX0_1 = PZFX
SHX0_1 = SHX0_1.Spellbook
function SHX1_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2
  SHX1_2 = exports
  SHX1_2 = SHX1_2.pzfx
  SHX2_2 = SHX1_2
  SHX1_2 = SHX1_2.GetSpell
  SHX3_2 = SpellInfo
  SHX3_2 = SHX3_2.meteor
  SHX1_2 = SHX1_2(SHX2_2, SHX3_2)
  SHX2_2 = false
  SHX3_2 = true
  SHX4_2 = PZFX
  SHX4_2 = SHX4_2.Effects
  SHX4_2 = SHX4_2.Hands
  SHX5_2 = nil
  SHX6_2 = SHX1_2.fx
  SHX6_2 = SHX6_2.hands
  SHX4_2(SHX5_2, SHX6_2)
  SHX4_2 = PZFX
  SHX4_2 = SHX4_2.Game
  SHX4_2 = SHX4_2.Utils
  SHX4_2 = SHX4_2.PlayAnimAfter
  SHX5_2 = PlayerId
  SHX5_2 = SHX5_2()
  SHX6_2 = 300
  SHX7_2 = "anim@mp_rollarcoaster"
  SHX8_2 = "hands_up_idle_a_player_one"
  SHX9_2 = 1000
  SHX10_2 = false
  SHX11_2 = 50
  SHX4_2(SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2)
  SHX4_2 = PZFX
  SHX4_2 = SHX4_2.Game
  SHX4_2 = SHX4_2.Utils
  SHX4_2 = SHX4_2.PlaySoundAfter
  SHX5_2 = 500
  SHX6_2 = "lunch_fireb"
  SHX4_2(SHX5_2, SHX6_2)
  while SHX3_2 do
    SHX4_2 = Wait
    SHX5_2 = 0
    SHX4_2(SHX5_2)
    if not SHX2_2 then
      SHX2_2 = true
      SHX4_2 = SetTimeout
      SHX5_2 = 200
      function SHX6_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3, SHX2_3, SHX3_3
        SHX0_3 = PZFX
        SHX0_3.DONE = false
        SHX0_3 = PZFX
        SHX0_3 = SHX0_3.Effects
        SHX0_3 = SHX0_3.Meteora
        SHX1_3 = nil
        SHX2_3 = SHX0_2
        SHX3_3 = SHX1_2.fx
        SHX3_3 = SHX3_3.meteora
        SHX0_3(SHX1_3, SHX2_3, SHX3_3)
        while true do
          SHX0_3 = PZFX
          SHX0_3 = SHX0_3.DONE
          if SHX0_3 then
            break
          end
          SHX0_3 = Wait
          SHX1_3 = 1
          SHX0_3(SHX1_3)
        end
        SHX0_3 = PZFX
        SHX0_3 = SHX0_3.Game
        SHX0_3 = SHX0_3.TriggerDamage
        SHX1_3 = SHX0_2
        SHX2_3 = SHX1_2
        SHX0_3(SHX1_3, SHX2_3)
        SHX0_3 = false
        SHX3_2 = SHX0_3
      end
      SHX4_2(SHX5_2, SHX6_2)
      SHX4_2 = SpellCd
      SHX5_2 = SHX1_2
      SHX4_2(SHX5_2)
    end
    SHX4_2 = exports
    SHX4_2 = SHX4_2.pzfx
    SHX5_2 = SHX4_2
    SHX4_2 = SHX4_2.SetIsCasting
    SHX6_2 = false
    SHX4_2(SHX5_2, SHX6_2)
  end
end
SHX0_1.DoMeteor = SHX1_1
SHX0_1 = PZFX
SHX0_1 = SHX0_1.Spellbook
function SHX1_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2
  SHX0_2 = exports
  SHX0_2 = SHX0_2.pzfx
  SHX1_2 = SHX0_2
  SHX0_2 = SHX0_2.GetSpell
  SHX2_2 = SpellInfo
  SHX2_2 = SHX2_2.teleport
  SHX0_2 = SHX0_2(SHX1_2, SHX2_2)
  SHX1_2 = exports
  SHX1_2 = SHX1_2.pzfx
  SHX2_2 = SHX1_2
  SHX1_2 = SHX1_2.GetIsCasting
  SHX1_2 = SHX1_2(SHX2_2)
  if not SHX1_2 then
    SHX1_2 = SHX0_2.active
    if not SHX1_2 then
      SHX1_2 = exports
      SHX1_2 = SHX1_2.pzfx
      SHX2_2 = SHX1_2
      SHX1_2 = SHX1_2.SetIsCasting
      SHX3_2 = true
      SHX1_2(SHX2_2, SHX3_2)
      SHX1_2 = {}
      SHX1_2.r = 150
      SHX1_2.g = 200
      SHX1_2.b = 255
      SHX1_2.a = 255
      SHX2_2 = PZFX
      SHX2_2 = SHX2_2.Effects
      SHX2_2 = SHX2_2.Utils
      SHX2_2 = SHX2_2.GetCoordsBall
      SHX3_2 = Config
      SHX3_2 = SHX3_2.Target
      SHX3_2 = SHX3_2.Marker
      SHX4_2 = SHX1_2
      SHX5_2 = nil
      SHX2_2 = SHX2_2(SHX3_2, SHX4_2, SHX5_2)
      SHX3_2 = vector3
      SHX4_2 = 0
      SHX5_2 = 0
      SHX6_2 = 0
      SHX3_2 = SHX3_2(SHX4_2, SHX5_2, SHX6_2)
      if SHX2_2 ~= SHX3_2 and nil ~= SHX2_2 then
        SHX3_2 = PZFX
        SHX3_2 = SHX3_2.Spellbook
        SHX3_2 = SHX3_2.DoTeleport
        SHX4_2 = SHX2_2
        SHX3_2(SHX4_2)
      end
  end
  else
    SHX1_2 = lib
    SHX1_2 = SHX1_2.notify
    SHX2_2 = Messages
    SHX2_2 = SHX2_2.Notify
    SHX2_2 = SHX2_2.Cd
    SHX1_2(SHX2_2)
  end
  SHX1_2 = exports
  SHX1_2 = SHX1_2.pzfx
  SHX2_2 = SHX1_2
  SHX1_2 = SHX1_2.SetIsCasting
  SHX3_2 = false
  SHX1_2(SHX2_2, SHX3_2)
end
SHX0_1.Teleport = SHX1_1
SHX0_1 = 1
SHX1_1 = PZFX
SHX1_1 = SHX1_1.Spellbook
function SHX2_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2
  SHX1_2 = exports
  SHX1_2 = SHX1_2.pzfx
  SHX2_2 = SHX1_2
  SHX1_2 = SHX1_2.GetSpell
  SHX3_2 = SpellInfo
  SHX3_2 = SHX3_2.teleport
  SHX1_2 = SHX1_2(SHX2_2, SHX3_2)
  SHX2_2 = false
  SHX3_2 = true
  while SHX3_2 do
    SHX4_2 = Wait
    SHX5_2 = 0
    SHX4_2(SHX5_2)
    if not SHX2_2 then
      SHX4_2 = PlayerPedId
      SHX4_2 = SHX4_2()
      pId = SHX4_2
      SHX2_2 = true
      SHX4_2 = SetTimeout
      SHX5_2 = 200
      function SHX6_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3
        SHX0_3 = GetEntityCoords
        SHX1_3 = cache
        SHX1_3 = SHX1_3.ped
        SHX0_3 = SHX0_3(SHX1_3)
        pIdCoords = SHX0_3
        SHX0_3 = vector3
        SHX1_3 = pIdCoords
        SHX1_3 = SHX1_3.x
        SHX2_3 = pIdCoords
        SHX2_3 = SHX2_3.y
        SHX3_3 = pIdCoords
        SHX3_3 = SHX3_3.z
        SHX0_3 = SHX0_3(SHX1_3, SHX2_3, SHX3_3)
        pIdCoords = SHX0_3
        SHX0_3 = SendNUIMessage
        SHX1_3 = {}
        SHX1_3.type = "PlaySound"
        SHX1_3.data = "blink"
        SHX0_3(SHX1_3)
        SHX0_3 = PZFX
        SHX0_3 = SHX0_3.Game
        SHX0_3 = SHX0_3.SelfSpell
        SHX1_3 = SHX1_2.fx
        SHX1_3 = SHX1_3.self
        SHX1_3 = SHX1_3.dict
        SHX2_3 = SHX1_2.fx
        SHX2_3 = SHX2_3.self
        SHX2_3 = SHX2_3.particle
        SHX3_3 = SHX1_2.fx
        SHX3_3 = SHX3_3.self
        SHX3_3 = SHX3_3.duration
        SHX4_3 = SHX1_2.fx
        SHX4_3 = SHX4_3.self
        SHX4_3 = SHX4_3.offset
        SHX0_3(SHX1_3, SHX2_3, SHX3_3, SHX4_3)
        SHX0_3 = SetEntityCoords
        SHX1_3 = cache
        SHX1_3 = SHX1_3.ped
        SHX2_3 = SHX0_2.x
        SHX3_3 = SHX0_2.y
        SHX4_3 = SHX0_2.z
        SHX5_3 = 0.0
        SHX6_3 = 0.0
        SHX7_3 = 0.0
        SHX8_3 = false
        SHX0_3(SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3, SHX8_3)
        SHX0_3 = PZFX
        SHX0_3 = SHX0_3.Game
        SHX0_3 = SHX0_3.SelfSpell
        SHX1_3 = SHX1_2.fx
        SHX1_3 = SHX1_3.self
        SHX1_3 = SHX1_3.dict
        SHX2_3 = SHX1_2.fx
        SHX2_3 = SHX2_3.self
        SHX2_3 = SHX2_3.particle
        SHX3_3 = SHX1_2.fx
        SHX3_3 = SHX3_3.self
        SHX3_3 = SHX3_3.duration
        SHX4_3 = SHX1_2.fx
        SHX4_3 = SHX4_3.self
        SHX4_3 = SHX4_3.offset
        SHX0_3(SHX1_3, SHX2_3, SHX3_3, SHX4_3)
        SHX0_3 = SHX0_1
        SHX0_3 = SHX0_3 + 1
        SHX0_1 = SHX0_3
      end
      SHX4_2(SHX5_2, SHX6_2)
      SHX4_2 = SetTimeout
      SHX5_2 = 2000
      function SHX6_2()
        -- [AI CLEANUP] Decompiled Lua - Fix these:
        -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
        -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
        -- 3. Replace goto/label with while/repeat-until where possible
        -- 4. Remove decompiler comments, add meaningful ones
        -- 5. Fix indentation and formatting
        
        local SHX0_3, SHX1_3
        SHX0_3 = false
        SHX3_2 = SHX0_3
      end
      SHX4_2(SHX5_2, SHX6_2)
      SHX4_2 = SHX0_1
      SHX5_2 = SHX1_2.counterLimite
      if SHX4_2 == SHX5_2 then
        SHX4_2 = 0
        SHX0_1 = SHX4_2
        SHX4_2 = SpellCd
        SHX5_2 = SHX1_2
        SHX4_2(SHX5_2)
      end
    end
    SHX4_2 = exports
    SHX4_2 = SHX4_2.pzfx
    SHX5_2 = SHX4_2
    SHX4_2 = SHX4_2.SetIsCasting
    SHX6_2 = false
    SHX4_2(SHX5_2, SHX6_2)
  end
end
SHX1_1.DoTeleport = SHX2_1
TYPE = "AIM"
COMBATAIM = false
SHX1_1 = PZFX
SHX1_1 = SHX1_1.Spellbook
function SHX2_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2
  SHX0_2 = exports
  SHX0_2 = SHX0_2.pzfx
  SHX1_2 = SHX0_2
  SHX0_2 = SHX0_2.GetSpell
  SHX2_2 = SpellInfo
  SHX2_2 = SHX2_2.smartcast
  SHX0_2 = SHX0_2(SHX1_2, SHX2_2)
  SHX1_2 = COMBATAIM
  if not SHX1_2 then
    SHX1_2 = exports
    SHX1_2 = SHX1_2.pzfx
    SHX2_2 = SHX1_2
    SHX1_2 = SHX1_2.SpellCd
    SHX3_2 = SHX0_2
    SHX1_2(SHX2_2, SHX3_2)
    COMBATAIM = true
    SHX1_2 = SpellInfo
    SHX1_2 = SHX1_2.smartcast
    SHX1_2 = SHX1_2.on
    if SHX1_2 then
      SHX1_2 = exports
      SHX1_2 = SHX1_2.pzfx
      SHX2_2 = SHX1_2
      SHX1_2 = SHX1_2.RunaOn
      SHX3_2 = json
      SHX3_2 = SHX3_2.encode
      SHX4_2 = SpellInfo
      SHX4_2 = SHX4_2.smartcast
      SHX3_2, SHX4_2 = SHX3_2(SHX4_2)
      SHX1_2(SHX2_2, SHX3_2, SHX4_2)
    end
    SHX1_2 = lib
    SHX1_2 = SHX1_2.notify
    SHX2_2 = SHX0_2.messages
    SHX2_2 = SHX2_2.on
    SHX1_2(SHX2_2)
  else
    COMBATAIM = false
    SHX1_2 = SpellInfo
    SHX1_2 = SHX1_2.smartcast
    SHX1_2 = SHX1_2.off
    if SHX1_2 then
      SHX1_2 = exports
      SHX1_2 = SHX1_2.pzfx
      SHX2_2 = SHX1_2
      SHX1_2 = SHX1_2.RunaOff
      SHX3_2 = json
      SHX3_2 = SHX3_2.encode
      SHX4_2 = SpellInfo
      SHX4_2 = SHX4_2.smartcast
      SHX3_2, SHX4_2 = SHX3_2(SHX4_2)
      SHX1_2(SHX2_2, SHX3_2, SHX4_2)
    end
    SHX1_2 = lib
    SHX1_2 = SHX1_2.notify
    SHX2_2 = SHX0_2.messages
    SHX2_2 = SHX2_2.off
    SHX1_2(SHX2_2)
  end
  SHX1_2 = exports
  SHX1_2 = SHX1_2["pzfx-cs"]
  SHX2_2 = SHX1_2
  SHX1_2 = SHX1_2.Toggle
  SHX3_2 = TYPE
  SHX4_2 = COMBATAIM
  SHX1_2(SHX2_2, SHX3_2, SHX4_2)
end
SHX1_1.Smartacast = SHX2_1
SHX1_1 = exports
SHX2_1 = "Cast"
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Spellbook
SHX3_1 = SHX3_1.Cast
SHX1_1(SHX2_1, SHX3_1)
SHX1_1 = exports
SHX2_1 = "DoFireb"
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Spellbook
SHX3_1 = SHX3_1.DoFireb
SHX1_1(SHX2_1, SHX3_1)
SHX1_1 = exports
SHX2_1 = "DoMeteor"
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Spellbook
SHX3_1 = SHX3_1.DoMeteor
SHX1_1(SHX2_1, SHX3_1)
SHX1_1 = exports
SHX2_1 = "DoTeleport"
SHX3_1 = PZFX
SHX3_1 = SHX3_1.Spellbook
SHX3_1 = SHX3_1.DoTeleport
SHX1_1(SHX2_1, SHX3_1)
SHX1_1 = {}
SHX1_1.Name = "none"
SHX1_1.Active = false
Class = SHX1_1
SHX1_1 = PZFX
SHX1_1 = SHX1_1.Spellbook
function SHX2_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2
  SHX0_2 = exports
  SHX0_2 = SHX0_2.pzfx
  SHX1_2 = SHX0_2
  SHX0_2 = SHX0_2.GetSpell
  SHX2_2 = ConfigClasses
  SHX2_2 = SHX2_2.active_class
  SHX0_2 = SHX0_2(SHX1_2, SHX2_2)
  SHX1_2 = Class
  SHX2_2 = Class
  SHX2_2 = SHX2_2.Active
  SHX2_2 = not SHX2_2
  SHX1_2.Active = SHX2_2
  SHX1_2 = Config
  SHX1_2 = SHX1_2.Debug
  if SHX1_2 then
    SHX1_2 = print
    SHX2_2 = "[PZFX] CLASS: "
    SHX3_2 = json
    SHX3_2 = SHX3_2.encode
    SHX4_2 = Class
    SHX3_2, SHX4_2 = SHX3_2(SHX4_2)
    SHX1_2(SHX2_2, SHX3_2, SHX4_2)
  end
  SHX1_2 = SendNUIMessage
  SHX2_2 = {}
  SHX2_2.type = "PlaySound"
  SHX2_2.data = "buff"
  SHX1_2(SHX2_2)
  SHX1_2 = Class
  SHX1_2 = SHX1_2.Active
  if SHX1_2 then
    SHX1_2 = exports
    SHX1_2 = SHX1_2.pzfx
    SHX2_2 = SHX1_2
    SHX1_2 = SHX1_2.RunaOn
    SHX3_2 = json
    SHX3_2 = SHX3_2.encode
    SHX4_2 = ConfigClasses
    SHX4_2 = SHX4_2.active_class
    SHX4_2 = SHX4_2.active_class
    SHX3_2, SHX4_2 = SHX3_2(SHX4_2)
    SHX1_2(SHX2_2, SHX3_2, SHX4_2)
    SHX1_2 = PZFX
    SHX1_2 = SHX1_2.UI
    SHX1_2 = SHX1_2.Hud
    SHX1_2 = SHX1_2.ShowSkills
    SHX1_2()
    SHX1_2 = PZFX
    SHX1_2 = SHX1_2.UI
    SHX1_2 = SHX1_2.Hud
    SHX1_2 = SHX1_2.HideClassic
    SHX1_2()
  else
    SHX1_2 = exports
    SHX1_2 = SHX1_2.pzfx
    SHX2_2 = SHX1_2
    SHX1_2 = SHX1_2.RunaOff
    SHX3_2 = json
    SHX3_2 = SHX3_2.encode
    SHX4_2 = ConfigClasses
    SHX4_2 = SHX4_2.active_class
    SHX4_2 = SHX4_2.active_class
    SHX3_2, SHX4_2 = SHX3_2(SHX4_2)
    SHX1_2(SHX2_2, SHX3_2, SHX4_2)
    SHX1_2 = PZFX
    SHX1_2 = SHX1_2.UI
    SHX1_2 = SHX1_2.Hud
    SHX1_2 = SHX1_2.ShowClassicBar
    SHX1_2()
    SHX1_2 = PZFX
    SHX1_2 = SHX1_2.UI
    SHX1_2 = SHX1_2.Hud
    SHX1_2 = SHX1_2.HideSkills
    SHX1_2()
    SHX1_2 = Wait
    SHX2_2 = 200
    SHX1_2(SHX2_2)
    SHX1_2 = PZFX
    SHX1_2 = SHX1_2.UI
    SHX1_2 = SHX1_2.Hud
    SHX1_2 = SHX1_2.Show
    SHX1_2()
    SHX1_2 = PZFX
    SHX1_2 = SHX1_2.Player
    SHX1_2 = SHX1_2.CheckCreatura
    if SHX1_2 then
      SHX1_2 = exports
      SHX1_2 = SHX1_2["pzfx-creatures"]
      SHX2_2 = SHX1_2
      SHX1_2 = SHX1_2.ShowNoTransformedSpells
      SHX1_2(SHX2_2)
    end
  end
  SHX1_2 = PZFX
  SHX2_2 = Class
  SHX2_2 = SHX2_2.Active
  SHX1_2.ONLY_CLASS = SHX2_2
end
SHX1_1.ToggleClass = SHX2_1
SHX1_1 = RegisterNetEvent
SHX2_1 = "pzfx:active_class"
SHX1_1(SHX2_1)
SHX1_1 = AddEventHandler
SHX2_1 = "pzfx:active_class"
function SHX3_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2
  SHX0_2 = PZFX
  SHX0_2 = SHX0_2.Spellbook
  SHX0_2 = SHX0_2.ToggleClass
  SHX0_2()
end
SHX1_1(SHX2_1, SHX3_1)
SHX1_1 = exports
SHX2_1 = "GetClassInfo"
function SHX3_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2
  SHX0_2 = Class
  return SHX0_2
end
SHX1_1(SHX2_1, SHX3_1)
