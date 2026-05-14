-- [AI CLEANUP] Decompiled Lua - Fix these:
-- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
-- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
-- 3. Replace goto/label with while/repeat-until where possible
-- 4. Remove decompiler comments, add meaningful ones
-- 5. Fix indentation and formatting

local SHX0_1, SHX1_1, SHX2_1
SHX0_1 = exports
SHX0_1 = SHX0_1.pzfx
SHX1_1 = SHX0_1
SHX0_1 = SHX0_1.InjectLib
SHX0_1 = SHX0_1(SHX1_1)
PZFX = SHX0_1
SHX0_1 = CreateThread
function SHX1_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2, SHX2_2
  while true do
    SHX0_2 = PZFX
    if nil ~= SHX0_2 then
      break
    end
    SHX0_2 = print
    SHX1_2 = "loading.."
    SHX0_2(SHX1_2)
    SHX0_2 = Wait
    SHX1_2 = 10
    SHX0_2(SHX1_2)
  end
  SHX0_2 = exports
  SHX0_2 = SHX0_2.pzfx
  SHX1_2 = SHX0_2
  SHX0_2 = SHX0_2.SetSpell
  SHX2_2 = SpellInfo
  SHX2_2 = SHX2_2.fireb
  SHX0_2(SHX1_2, SHX2_2)
  SHX0_2 = exports
  SHX0_2 = SHX0_2.pzfx
  SHX1_2 = SHX0_2
  SHX0_2 = SHX0_2.SetSpell
  SHX2_2 = SpellInfo
  SHX2_2 = SHX2_2.meteor
  SHX0_2(SHX1_2, SHX2_2)
  SHX0_2 = exports
  SHX0_2 = SHX0_2.pzfx
  SHX1_2 = SHX0_2
  SHX0_2 = SHX0_2.SetSpell
  SHX2_2 = SpellInfo
  SHX2_2 = SHX2_2.teleport
  SHX0_2(SHX1_2, SHX2_2)
  SHX0_2 = exports
  SHX0_2 = SHX0_2.pzfx
  SHX1_2 = SHX0_2
  SHX0_2 = SHX0_2.SetSpell
  SHX2_2 = SpellInfo
  SHX2_2 = SHX2_2.smartcast
  SHX0_2(SHX1_2, SHX2_2)
  SHX0_2 = exports
  SHX0_2 = SHX0_2.pzfx
  SHX1_2 = SHX0_2
  SHX0_2 = SHX0_2.SetSpell
  SHX2_2 = ConfigClasses
  SHX2_2 = SHX2_2.active_class
  SHX0_2(SHX1_2, SHX2_2)
  SHX0_2 = print
  SHX1_2 = "[PZFX - SPELL] CORE"
  SHX0_2(SHX1_2)
end
SHX0_1(SHX1_1)
IS_CASTING = false
SHX0_1 = {}
TO_INTERRUPT = SHX0_1
SHX0_1 = {}
IN_PROGRESS = SHX0_1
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
function SHX0_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX0_2 = PZFX
  SHX0_2 = SHX0_2.UI
  SHX0_2 = SHX0_2.Hud
  SHX0_2 = SHX0_2.Hide
  SHX0_2()
  SHX0_2 = PZFX
  SHX0_2 = SHX0_2.UI
  SHX0_2 = SHX0_2.Hud
  SHX0_2 = SHX0_2.Show
  SHX0_2()
  SHX0_2 = pairs
  SHX1_2 = PZFX
  SHX1_2 = SHX1_2.Spellbook
  SHX1_2 = SHX1_2.Spells
  SHX0_2, SHX1_2, SHX2_2, SHX3_2 = SHX0_2(SHX1_2)
  for SHX4_2, SHX5_2 in SHX0_2, SHX1_2, SHX2_2, SHX3_2 do
    SHX6_2 = SHX5_2.id
    if "heal" ~= SHX6_2 then
      SHX6_2 = SHX5_2.id
      if "transform" ~= SHX6_2 then
        SHX6_2 = SHX5_2.id
        if "ascension" ~= SHX6_2 then
          SHX6_2 = TO_INTERRUPT
          SHX7_2 = SHX5_2.id
          SHX6_2[SHX7_2] = true
          SHX6_2 = Config
          SHX6_2 = SHX6_2.Debug
          if SHX6_2 then
            SHX6_2 = print
            SHX7_2 = "Reset CD =>"
            SHX8_2 = SHX5_2.id
            SHX6_2(SHX7_2, SHX8_2)
          end
          SHX6_2 = PZFX
          SHX6_2 = SHX6_2.Spellbook
          SHX6_2 = SHX6_2.Spells
          SHX7_2 = SHX5_2.id
          SHX6_2 = SHX6_2[SHX7_2]
          SHX6_2.active = false
          SHX6_2 = PZFX
          SHX6_2 = SHX6_2.UI
          SHX6_2 = SHX6_2.Hud
          SHX6_2 = SHX6_2.ShowSingleSpell2
          SHX7_2 = SHX5_2.id
          SHX6_2(SHX7_2)
        end
      end
    end
  end
end
ResetCdsAscension = SHX0_1
function SHX0_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2
  SHX0_2 = pairs
  SHX1_2 = PZFX
  SHX1_2 = SHX1_2.Spellbook
  SHX1_2 = SHX1_2.Spells
  SHX0_2, SHX1_2, SHX2_2, SHX3_2 = SHX0_2(SHX1_2)
  for SHX4_2, SHX5_2 in SHX0_2, SHX1_2, SHX2_2, SHX3_2 do
    SHX6_2 = Config
    SHX6_2 = SHX6_2.Debug
    if SHX6_2 then
      SHX6_2 = print
      SHX7_2 = "Reset CD =>"
      SHX8_2 = SHX5_2.id
      SHX6_2(SHX7_2, SHX8_2)
    end
    SHX6_2 = PZFX
    SHX6_2 = SHX6_2.Spellbook
    SHX6_2 = SHX6_2.Spells
    SHX7_2 = SHX5_2.id
    SHX6_2 = SHX6_2[SHX7_2]
    SHX6_2.active = false
  end
end
ResetCds = SHX0_1
function SHX0_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2
  SHX1_2 = Config
  SHX1_2 = SHX1_2.EnableMana
  if SHX1_2 then
    SHX1_2 = Config
    SHX1_2 = SHX1_2.Mana
    SHX2_2 = SHX0_2.id
    SHX1_2 = SHX1_2[SHX2_2]
    if not SHX1_2 then
      SHX1_2 = nil
    end
    if SHX1_2 then
      SHX2_2 = PZFX
      SHX2_2 = SHX2_2.Player
      SHX2_2 = SHX2_2.Mana
      SHX2_2 = SHX2_2 - SHX1_2
      SHX3_2 = exports
      SHX3_2 = SHX3_2.aw_customhud
      SHX4_2 = SHX3_2
      SHX3_2 = SHX3_2.UpdateMana
      SHX5_2 = SHX2_2
      SHX3_2(SHX4_2, SHX5_2)
    end
  end
  SHX1_2 = Config
  SHX1_2 = SHX1_2.PZFX_SKILLS
  if SHX1_2 then
    SHX1_2 = Config
    SHX1_2 = SHX1_2.Debug
    if SHX1_2 then
      SHX1_2 = print
      SHX2_2 = "PZFX SKILLS ACTIVE"
      SHX1_2(SHX2_2)
    end
    SHX1_2 = exports
    SHX1_2 = SHX1_2.pzfx_skills
    SHX2_2 = SHX1_2
    SHX1_2 = SHX1_2.GetSkillInfo
    SHX3_2 = SHX0_2.id
    SHX1_2 = SHX1_2(SHX2_2, SHX3_2)
    if SHX1_2 then
      SHX2_2 = Config
      SHX2_2 = SHX2_2.Debug
      if SHX2_2 then
        SHX2_2 = print
        SHX3_2 = json
        SHX3_2 = SHX3_2.encode
        SHX4_2 = SHX1_2
        SHX3_2, SHX4_2, SHX5_2, SHX6_2 = SHX3_2(SHX4_2)
        SHX2_2(SHX3_2, SHX4_2, SHX5_2, SHX6_2)
      end
      SHX2_2 = SHX1_2.time
      if not SHX2_2 then
        SHX2_2 = SHX0_2.time
      end
      SHX0_2.time = SHX2_2
    end
  end
  SHX1_2 = PZFX
  SHX1_2 = SHX1_2.SpellCd
  SHX2_2 = SHX0_2
  SHX1_2(SHX2_2)
  SHX1_2 = Config
  SHX1_2 = SHX1_2.Debug
  if SHX1_2 then
    SHX1_2 = print
    SHX2_2 = "[CD] => "
    SHX3_2 = SHX0_2.id
    SHX4_2 = " | TIME: "
    SHX5_2 = tostring
    SHX6_2 = SHX0_2.time
    SHX5_2 = SHX5_2(SHX6_2)
    SHX2_2 = SHX2_2 .. SHX3_2 .. SHX4_2 .. SHX5_2
    SHX1_2(SHX2_2)
  end
  SHX1_2 = PZFX
  SHX1_2 = SHX1_2.Spellbook
  SHX1_2 = SHX1_2.Spells
  SHX2_2 = SHX0_2.id
  SHX1_2 = SHX1_2[SHX2_2]
  SHX1_2.active = true
  SHX0_2.active = true
  SHX1_2 = IN_PROGRESS
  SHX2_2 = SHX0_2.id
  SHX1_2 = SHX1_2[SHX2_2]
  if not SHX1_2 then
    SHX1_2 = IN_PROGRESS
    SHX2_2 = SHX0_2.id
    SHX1_2[SHX2_2] = true
  end
  SHX1_2 = Config
  SHX1_2 = SHX1_2.CDBETA
  if SHX1_2 then
    SHX1_2 = CreateThread
    function SHX2_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3, SHX2_3, SHX3_3, SHX4_3, SHX5_3, SHX6_3, SHX7_3
      SHX0_3 = 0
      while true do
        SHX1_3 = IN_PROGRESS
        SHX2_3 = SHX0_2.id
        SHX1_3 = SHX1_3[SHX2_3]
        if not SHX1_3 then
          break
        end
        SHX1_3 = TO_INTERRUPT
        SHX2_3 = SHX0_2.id
        SHX1_3 = SHX1_3[SHX2_3]
        if nil ~= SHX1_3 then
          SHX1_3 = TO_INTERRUPT
          SHX2_3 = SHX0_2.id
          SHX1_3 = SHX1_3[SHX2_3]
          SHX2_3 = {}
          if SHX1_3 ~= SHX2_3 then
            break
          end
        end
        SHX1_3 = Config
        SHX1_3 = SHX1_3.Debug
        if SHX1_3 then
          SHX1_3 = print
          SHX2_3 = "[CD SPELL] "
          SHX3_3 = SHX0_2.id
          SHX4_3 = ": "
          SHX5_3 = SHX0_3
          SHX6_3 = " / "
          SHX7_3 = SHX0_2.time
          SHX2_3 = SHX2_3 .. SHX3_3 .. SHX4_3 .. SHX5_3 .. SHX6_3 .. SHX7_3
          SHX1_3(SHX2_3)
        end
        SHX1_3 = SHX0_2.time
        if SHX0_3 < SHX1_3 then
          SHX0_3 = SHX0_3 + 1000
        else
          SHX1_3 = IN_PROGRESS
          SHX2_3 = SHX0_2.id
          SHX1_3[SHX2_3] = nil
        end
        SHX1_3 = Wait
        SHX2_3 = 1000
        SHX1_3(SHX2_3)
      end
      SHX1_3 = IN_PROGRESS
      SHX2_3 = SHX0_2.id
      SHX1_3[SHX2_3] = nil
      SHX1_3 = TO_INTERRUPT
      SHX2_3 = SHX0_2.id
      SHX1_3[SHX2_3] = nil
      SHX1_3 = PZFX
      SHX1_3 = SHX1_3.Spellbook
      SHX1_3 = SHX1_3.Spells
      SHX2_3 = SHX0_2.id
      SHX1_3 = SHX1_3[SHX2_3]
      SHX1_3.active = false
    end
    SHX1_2(SHX2_2)
  else
    SHX1_2 = CreateThread
    function SHX2_2()
      -- [AI CLEANUP] Decompiled Lua - Fix these:
      -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
      -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
      -- 3. Replace goto/label with while/repeat-until where possible
      -- 4. Remove decompiler comments, add meaningful ones
      -- 5. Fix indentation and formatting
      
      local SHX0_3, SHX1_3
      SHX0_3 = Wait
      SHX1_3 = SHX0_2.time
      SHX0_3(SHX1_3)
      SHX0_3 = IN_PROGRESS
      SHX1_3 = SHX0_2.id
      SHX0_3 = SHX0_3[SHX1_3]
      if SHX0_3 then
        SHX0_3 = IN_PROGRESS
        SHX1_3 = {}
        if SHX0_3 ~= SHX1_3 then
          goto SHX_LABEL_25
        end
      end
      SHX0_2.active = false
      SHX0_3 = PZFX
      SHX0_3 = SHX0_3.Spellbook
      SHX0_3 = SHX0_3.Spells
      SHX1_3 = SHX0_2.id
      SHX0_3 = SHX0_3[SHX1_3]
      SHX0_3.active = false
      SHX0_3 = TO_INTERRUPT
      SHX1_3 = SHX0_2.id
      SHX0_3[SHX1_3] = nil
      goto SHX_LABEL_48
      -- [FIX IF ERROR] Move ::SHX_LABEL_25:: outside nested blocks until all 'goto SHX_LABEL_25' can see it
      ::SHX_LABEL_25::
      SHX0_3 = TO_INTERRUPT
      SHX1_3 = SHX0_2.id
      SHX0_3 = SHX0_3[SHX1_3]
      if SHX0_3 then
        SHX0_3 = TO_INTERRUPT
        SHX1_3 = {}
        if SHX0_3 ~= SHX1_3 then
          goto SHX_LABEL_45
        end
      end
      SHX0_2.active = false
      SHX0_3 = PZFX
      SHX0_3 = SHX0_3.Spellbook
      SHX0_3 = SHX0_3.Spells
      SHX1_3 = SHX0_2.id
      SHX0_3 = SHX0_3[SHX1_3]
      SHX0_3.active = false
      SHX0_3 = TO_INTERRUPT
      SHX1_3 = SHX0_2.id
      SHX0_3[SHX1_3] = nil
      -- [FIX IF ERROR] Move ::SHX_LABEL_45:: outside nested blocks until all 'goto SHX_LABEL_45' can see it
      ::SHX_LABEL_45::
      SHX0_3 = IN_PROGRESS
      SHX1_3 = SHX0_2.id
      SHX0_3[SHX1_3] = nil
      -- [FIX IF ERROR] Move ::SHX_LABEL_48:: outside nested blocks until all 'goto SHX_LABEL_48' can see it
      ::SHX_LABEL_48::
    end
    SHX1_2(SHX2_2)
  end
  SHX1_2 = Config
  SHX1_2 = SHX1_2.AutoCooldown
  if SHX1_2 then
    SHX1_2 = ForceCooldowns
    SHX2_2 = SHX0_2.id
    SHX1_2(SHX2_2)
  end
end
SpellCd = SHX0_1
SHX0_1 = PZFX
function SHX1_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2
  SHX1_2 = SendNUIMessage
  SHX2_2 = {}
  SHX2_2.type = "Cd"
  SHX3_2 = json
  SHX3_2 = SHX3_2.encode
  SHX4_2 = SHX0_2
  SHX3_2 = SHX3_2(SHX4_2)
  SHX2_2.data = SHX3_2
  SHX1_2(SHX2_2)
end
SHX0_1.SpellCd = SHX1_1
function SHX0_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2
  SHX1_2 = Config
  SHX1_2 = SHX1_2.Debug
  if SHX1_2 then
    SHX1_2 = print
    SHX2_2 = "[PZFX] SET - IsCasting [ "
    SHX3_2 = tostring
    SHX4_2 = IS_CASTING
    SHX3_2 = SHX3_2(SHX4_2)
    SHX4_2 = " ] => [ "
    SHX5_2 = tostring
    SHX6_2 = SHX0_2
    SHX5_2 = SHX5_2(SHX6_2)
    SHX6_2 = " ]"
    SHX2_2 = SHX2_2 .. SHX3_2 .. SHX4_2 .. SHX5_2 .. SHX6_2
    SHX1_2(SHX2_2)
  end
  IS_CASTING = SHX0_2
end
SetIsCasting = SHX0_1
function SHX0_1()
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX0_2, SHX1_2, SHX2_2, SHX3_2
  SHX0_2 = Config
  SHX0_2 = SHX0_2.Debug
  if SHX0_2 then
    SHX0_2 = print
    SHX1_2 = "[PZFX] GET - IsCasting  [ "
    SHX2_2 = tostring
    SHX3_2 = IS_CASTING
    SHX2_2 = SHX2_2(SHX3_2)
    SHX3_2 = " ]"
    SHX1_2 = SHX1_2 .. SHX2_2 .. SHX3_2
    SHX0_2(SHX1_2)
  end
  SHX0_2 = IS_CASTING
  return SHX0_2
end
GetIsCasting = SHX0_1
function SHX0_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2, SHX12_2, SHX13_2
  SHX2_2 = SHX0_2
  SHX3_2 = false
  SHX4_2 = pairs
  SHX5_2 = PZFX
  SHX5_2 = SHX5_2.Player
  SHX5_2 = SHX5_2.Spells
  SHX4_2, SHX5_2, SHX6_2, SHX7_2 = SHX4_2(SHX5_2)
  for SHX8_2, SHX9_2 in SHX4_2, SHX5_2, SHX6_2, SHX7_2 do
    SHX10_2 = SHX9_2.id
    SHX11_2 = SHX0_2.id
    if SHX10_2 == SHX11_2 then
      SHX10_2 = Config
      SHX10_2 = SHX10_2.Debug
      if SHX10_2 then
        SHX10_2 = print
        SHX11_2 = "Check spell level: "
        SHX12_2 = SHX9_2.id
        SHX13_2 = SHX9_2.lvl
        SHX10_2(SHX11_2, SHX12_2, SHX13_2)
      end
      SHX10_2 = SHX9_2.lvl
      if SHX10_2 then
        SHX10_2 = Config
        SHX10_2 = SHX10_2.Debug
        if SHX10_2 then
          SHX10_2 = print
          SHX11_2 = "SPELL: "
          SHX12_2 = SHX0_2.id
          SHX13_2 = SHX9_2.lvl
          SHX10_2(SHX11_2, SHX12_2, SHX13_2)
        end
        SHX10_2 = SpellLevel
        SHX11_2 = SHX0_2.id
        SHX10_2 = SHX10_2[SHX11_2]
        SHX11_2 = tonumber
        SHX12_2 = SHX9_2.lvl
        SHX11_2 = SHX11_2(SHX12_2)
        SHX2_2 = SHX10_2[SHX11_2]
        SHX3_2 = true
      end
    end
  end
  IS_CASTING = false
  if false == SHX3_2 and SHX1_2 then
    return
  end
  SHX4_2 = PZFX
  SHX4_2 = SHX4_2.Spellbook
  SHX4_2 = SHX4_2.Spells
  SHX5_2 = SHX0_2.id
  SHX4_2[SHX5_2] = SHX2_2
  if SHX3_2 then
    SHX4_2 = TriggerServerEvent
    SHX5_2 = "pzfx:bspell"
    SHX6_2 = SHX0_2.id
    SHX7_2 = SHX0_2.id
    SHX7_2 = SHX2_2[SHX7_2]
    SHX7_2 = SHX7_2.sort
    SHX4_2(SHX5_2, SHX6_2, SHX7_2)
  else
    SHX4_2 = Config
    SHX4_2 = SHX4_2.Debug
    if SHX4_2 then
      SHX4_2 = print
      SHX5_2 = "Dafault spell for "
      SHX6_2 = SHX0_2.id
      SHX4_2(SHX5_2, SHX6_2)
    end
  end
end
SetSpell = SHX0_1
function SHX0_1(SHX0_2, SHX1_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX2_2, SHX3_2
  SHX2_2 = SpellLevel
  SHX2_2 = SHX2_2[SHX0_2]
  SHX2_2 = SHX2_2[SHX1_2]
  SHX3_2 = PZFX
  SHX3_2 = SHX3_2.Spellbook
  SHX3_2 = SHX3_2.Spells
  SHX3_2[SHX0_2] = SHX2_2
  IS_CASTING = false
end
ForceSpellLvl = SHX0_1
function SHX0_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2
  SHX1_2 = PZFX
  SHX1_2 = SHX1_2.Spellbook
  SHX1_2 = SHX1_2.Spells
  SHX2_2 = SHX0_2.id
  SHX1_2 = SHX1_2[SHX2_2]
  return SHX1_2
end
GetSpell = SHX0_1
SHX0_1 = RegisterNetEvent
SHX1_1 = "pzfx:spell:setspell"
SHX0_1(SHX1_1)
SHX0_1 = AddEventHandler
SHX1_1 = "pzfx:spell:setspell"
function SHX2_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2
  SHX1_2 = SetSpell
  SHX2_2 = SHX0_2
  SHX1_2(SHX2_2)
end
SHX0_1(SHX1_1, SHX2_1)
function SHX0_1(SHX0_2)
  -- [AI CLEANUP] Decompiled Lua - Fix these:
  -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
  -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
  -- 3. Replace goto/label with while/repeat-until where possible
  -- 4. Remove decompiler comments, add meaningful ones
  -- 5. Fix indentation and formatting
  
  local SHX1_2, SHX2_2, SHX3_2, SHX4_2, SHX5_2, SHX6_2, SHX7_2, SHX8_2, SHX9_2, SHX10_2, SHX11_2
  SHX1_2 = pairs
  SHX2_2 = PZFX
  SHX2_2 = SHX2_2.Player
  SHX2_2 = SHX2_2.Spells
  SHX1_2, SHX2_2, SHX3_2, SHX4_2 = SHX1_2(SHX2_2)
  for SHX5_2, SHX6_2 in SHX1_2, SHX2_2, SHX3_2, SHX4_2 do
    SHX7_2 = PZFX
    SHX7_2 = SHX7_2.Spellbook
    SHX7_2 = SHX7_2.Spells
    SHX8_2 = SHX6_2.id
    SHX7_2 = SHX7_2[SHX8_2]
    SHX8_2 = SHX7_2.active
    if not SHX8_2 then
      SHX8_2 = SHX6_2.id
      if SHX8_2 ~= SHX0_2 and "transform" ~= SHX0_2 and "muta" ~= SHX0_2 then
        SHX8_2 = SHX7_2
        SHX9_2 = SHX7_2.time
        SHX10_2 = Config
        SHX10_2 = SHX10_2.AutoCooldownTime
        SHX8_2.time = SHX10_2
        SHX10_2 = SpellCd
        SHX11_2 = SHX8_2
        SHX10_2(SHX11_2)
        SHX10_2 = CreateThread
        function SHX11_2()
          -- [AI CLEANUP] Decompiled Lua - Fix these:
          -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
          -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
          -- 3. Replace goto/label with while/repeat-until where possible
          -- 4. Remove decompiler comments, add meaningful ones
          -- 5. Fix indentation and formatting
          
          local SHX0_3, SHX1_3, SHX2_3
          SHX0_3 = SetTimeout
          SHX1_3 = 200
          function SHX2_3()
            -- [AI CLEANUP] Decompiled Lua - Fix these:
            -- 1. Move ::SHX_LABEL_XX:: outside nested blocks if 'no visible label' error
            -- 2. Rename SHX0_1, SHX1_2 variables to meaningful names
            -- 3. Replace goto/label with while/repeat-until where possible
            -- 4. Remove decompiler comments, add meaningful ones
            -- 5. Fix indentation and formatting
            
            local SHX0_4, SHX1_4
            SHX0_4 = PZFX
            SHX0_4 = SHX0_4.Spellbook
            SHX0_4 = SHX0_4.Spells
            SHX1_4 = SHX6_2.id
            SHX0_4 = SHX0_4[SHX1_4]
            SHX1_4 = SHX9_2
            SHX0_4.time = SHX1_4
          end
          SHX0_3(SHX1_3, SHX2_3)
        end
        SHX10_2(SHX11_2)
      end
    end
  end
end
ForceCooldowns = SHX0_1
SHX0_1 = exports
SHX1_1 = "GetIsCasting"
SHX2_1 = GetIsCasting
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = exports
SHX1_1 = "SetIsCasting"
SHX2_1 = SetIsCasting
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = exports
SHX1_1 = "SetSpell"
SHX2_1 = SetSpell
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = exports
SHX1_1 = "GetSpell"
SHX2_1 = GetSpell
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = exports
SHX1_1 = "SpellCd"
SHX2_1 = SpellCd
SHX0_1(SHX1_1, SHX2_1)
SHX0_1 = exports
SHX1_1 = "ResetCdsAscension"
SHX2_1 = ResetCdsAscension
SHX0_1(SHX1_1, SHX2_1)
