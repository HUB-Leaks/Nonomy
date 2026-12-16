local _o4952 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o4953 = {}
local _o4954 = {}
local _o4955 = {["Games/Blox Fruits/Features/All World Teleports.lua"] = "All World Teleports", ["Games/Blox Fruits/Features/Auto Boss Farm.lua"] = "Auto Boss Farm", ["Games/Blox Fruits/Features/Auto Farm.lua"] = "Auto Farm", ["Games/Blox Fruits/Features/Auto Kill.lua"] = "Auto Kill", ["Games/Blox Fruits/Features/Auto Trainer.lua"] = "Auto Trainer", ["Games/Blox Fruits/Features/Chest Farm.lua"] = "Chest Farm", ["Games/Blox Fruits/Features/Flame Raid.lua"] = "Flame Raid", ["Games/Blox Fruits/Features/Fruit Cheats.lua"] = "Fruit Cheats", ["Games/Blox Fruits/Features/Fruit Notifications.lua"] = "Fruit Notifications", ["Games/Blox Fruits/Features/Fruits In Server.lua"] = "Fruits In Server", ["Games/Blox Fruits/Features/Island Teleports.lua"] = "Island Teleports", ["Games/Blox Fruits/Features/Mastery.lua"] = "Mastery", ["Games/Blox Fruits/Features/Perception Options.lua"] = "Perception Options", ["Games/Blox Fruits/Features/Player Features.lua"] = "Player Features", ["Games/Blox Fruits/Features/Purchase Addons.lua"] = "Purchase Addons", ["Games/Blox Fruits/Features/Purchase Fighting Styles.lua"] = "Purchase Fighting Styles", ["Games/Blox Fruits/Features/Purchase Weapons.lua"] = "Purchase Weapons", ["Games/Blox Fruits/Features/Sea Beast Farming.lua"] = "Sea Beast Farming", ["Games/Blox Fruits/Features/Sea One Quests.lua"] = "Sea One Quests", ["Games/Blox Fruits/Features/Sea Three Quests.lua"] = "Sea Three Quests", ["Games/Blox Fruits/Features/Sea Two Quests.lua"] = "Sea Two Quests", ["Games/Blox Fruits/Features/Select Weapon.lua"] = "Select Weapon", ["Games/Blox Fruits/Features/Spectate.lua"] = "Spectate", ["Games/Blox Fruits/Features/Teleport Method.lua"] = "Teleport Method", ["Games/Blox Fruits/Features/Teleport To Players.lua"] = "Teleport To Players"}
local _o4956 = {["Games/Blox Fruits/Features/All World Teleports.lua"] = {}, ["Games/Blox Fruits/Features/Auto Boss Farm.lua"] = {}, ["Games/Blox Fruits/Features/Auto Farm.lua"] = {}, ["Games/Blox Fruits/Features/Auto Kill.lua"] = {}, ["Games/Blox Fruits/Features/Auto Trainer.lua"] = {}, ["Games/Blox Fruits/Features/Chest Farm.lua"] = {}, ["Games/Blox Fruits/Features/Flame Raid.lua"] = {"fireclickdetector"}, ["Games/Blox Fruits/Features/Fruit Cheats.lua"] = {}, ["Games/Blox Fruits/Features/Fruit Notifications.lua"] = {}, ["Games/Blox Fruits/Features/Fruits In Server.lua"] = {}, ["Games/Blox Fruits/Features/Island Teleports.lua"] = {}, ["Games/Blox Fruits/Features/Mastery.lua"] = {}, ["Games/Blox Fruits/Features/Perception Options.lua"] = {}, ["Games/Blox Fruits/Features/Player Features.lua"] = {}, ["Games/Blox Fruits/Features/Purchase Addons.lua"] = {}, ["Games/Blox Fruits/Features/Purchase Fighting Styles.lua"] = {}, ["Games/Blox Fruits/Features/Purchase Weapons.lua"] = {}, ["Games/Blox Fruits/Features/Sea Beast Farming.lua"] = {}, ["Games/Blox Fruits/Features/Sea One Quests.lua"] = {"firetouchinterest"}, ["Games/Blox Fruits/Features/Sea Three Quests.lua"] = {}, ["Games/Blox Fruits/Features/Sea Two Quests.lua"] = {"firetouchinterest"}, ["Games/Blox Fruits/Features/Select Weapon.lua"] = {}, ["Games/Blox Fruits/Features/Spectate.lua"] = {}, ["Games/Blox Fruits/Features/Teleport Method.lua"] = {}, ["Games/Blox Fruits/Features/Teleport To Players.lua"] = {}}
_o4954["Games/Blox Fruits/Addons/AutoFarmAddon.lua"] = function(...)
  local _o4957, _o4958 = Utility:LoadAddon("CombatAddon"), {Mode = "Nearest"}
  local function _o4959(_o4960, _o4961)
    local _o4962 = not Services.ReplicatedStorage:FindFirstChild(_o4960) and BloxFruitsUtility:FindEnemySpawn(_o4960)
    return _o4962 and _o4962.CFrame or _o4961
  end
  local function _o4963()
    local _o4964 = Utility:GetCharacter()
    local _o4965 = _o4964 and _o4964:FindFirstChild("HumanoidRootPart")
    if not _o4965 then
      return nil
    end
    local _o4966, _o4967 = math.huge
    for _o4968, _o4969 in pairs(NonomyLibrary:ReturnFeatures()["Select_Mobs"]:GetOptions()) do
      local _o4970 = _o4969 and BloxFruitsMemory:ReturnLocationOfMobs(_o4968)
      if _o4970 then
        local _o4971 = _o4959(_o4968, _o4970.MonsterSpawnRadius)
        local _o4972 = (_o4971.Position - _o4965.Position).Magnitude
        if _o4972 < _o4966 then
          _o4967, _o4966 = _o4971, _o4972
        end
      end
    end
    return _o4967
  end
  _o4958.GetEnemies = function()
    return Services.Workspace.Enemies:GetChildren()
  end
  _o4958.SelectTarget = function(_o4973, _o4974)
    local _o4975 = NonomyLibrary:ReturnFeatures()
    local _o4976 = _o4975["Target_Priority"]:GetSelected() == "Lowest Health"
    if _o4974 and _o4974.MobName then
      return BloxFruitsUtility:PickEnemy(BloxFruitsUtility:FilterEnemiesByName(_o4973, {[_o4974.MobName] = true}), nil, _o4976)
    end
    if _o4958.Mode == "Selected" then
      _o4973 = BloxFruitsUtility:FilterEnemiesByName(_o4973, _o4975["Select_Mobs"]:GetOptions())
    end
    return BloxFruitsUtility:PickEnemy(_o4973, _o4975["Search_Range"]:GetValue(), _o4976)
  end
  _o4958.ShouldAbort = function(_o4977)
    if not _o4977 or _o4977.SkipQuest then
      return false
    end
    return not BloxFruitsUtility:IsTrackedQuestFor(_o4977.MobName)
  end
  _o4958.GetFarmCFrame = _o4957.GetFarmCFrame
  _o4958.MoveMethod = _o4957.Teleport
  _o4958.OnAttackTick = _o4957.PrepareAttack
  _o4958.DamageEnemyMethod = _o4957.Attack
  _o4958.OnTargetEnd = _o4957.EndTarget
  _o4958.OnStart = function()
    BloxFruitsUtility:CreateBodyClip()
  end
  _o4958.OnStop = function()
    BloxFruitsUtility:StopTween()
    BloxFruitsUtility:NoclipPlayer(false)
    BloxFruitsUtility:DestroyBodyClip()
  end
  _o4958.ResolveGoal = function()
    return BloxFruitsMemory:ReturnUserData()
  end
  _o4958.OnNoGoal = function()
    if tick() - (Maid.LastNoGoalWarning or 0) > 10 then
      Maid.LastNoGoalWarning = tick()
      Utility:Notify("Level Based Farming", "No farm data for your current level in this sea. You may need to travel to the next sea.", 5)
    end
  end
  _o4958.IsQuestActive = function(_o4978)
    if _o4978.SkipQuest then
      return true
    end
    return BloxFruitsUtility:IsTrackedQuestFor(_o4978.MobName)
  end
  _o4958.GrabQuestMethod = function(_o4979)
    local _o4980 = BloxFruitsUtility:GetTrackedQuestName()
    if _o4980 and not BloxFruitsUtility:IsTrackedQuestFor(_o4979.MobName) and tick() - (Maid.LastAbandon or 0) > 5 then
      Maid.LastAbandon = tick()
      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
    end
    local _o4981 = Utility:GetCharacter()
    local _o4982 = _o4981 and _o4981:FindFirstChild("HumanoidRootPart")
    if not _o4982 then
      return
    end
    if (_o4979.QuestPosition.Position - _o4982.Position).Magnitude > 5 then
      _o4957.Teleport(_o4979.QuestPosition)
      return
    end
    if tick() - (Maid.LastStartQuest or 0) > 2 then
      Maid.LastStartQuest = tick()
      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", _o4979.QuestName, _o4979.QuestType)
    end
  end
  _o4958.OnNoTarget = function(_o4983)
    local _o4984
    if _o4983 then
      _o4984 = _o4959(_o4983.MobName, _o4983.MonsterSpawnRadius)
    elseif _o4958.Mode == "Selected" then
      _o4984 = _o4963()
    end
    if _o4984 then
      _o4957.Teleport(_o4984 * CFrame.new(0, 40, 0))
    end
  end
  return _o4958
end
_o4954["Games/Blox Fruits/Addons/CombatAddon.lua"] = function(...)
  local _o4985 = {}
  _o4985.AttackRange = 65
  _o4985.RecoveryHeight = 250
  _o4985.ResumeHealth = 95
  _o4985.BringRadius = 250
  _o4985.FightOptions = {AttackTickRate = 0.10000000000000001, AttackRange = _o4985.AttackRange}
  _o4985.Recovering = false
  function _o4985.Teleport(_o4986)
    BloxFruitsUtility:ProgressiveTeleport(_o4986, Utility:State("Bypass_Teleport"), NonomyLibrary:ReturnFeatures()["Teleport_Speed"]:GetValue())
  end
  function _o4985.IsRecovering()
    if not Utility:State("Auto_Recovery") then
      _o4985.Recovering = false
      return false
    end
    local _o4987 = BloxFruitsUtility:GetHealthPercent()
    if not _o4987 then
      return _o4985.Recovering
    end
    if _o4987 <= NonomyLibrary:ReturnFeatures()["Recovery_Health"]:GetValue() then
      _o4985.Recovering = true
    elseif _o4987 >= _o4985.ResumeHealth then
      _o4985.Recovering = false
    end
    return _o4985.Recovering
  end
  function _o4985.GetFarmCFrame(_o4988)
    local _o4989 = _o4988:FindFirstChild("HumanoidRootPart")
    if not _o4989 then
      return nil
    end
    if _o4985.IsRecovering() then
      return CFrame.new(_o4989.Position + Vector3.new(0, _o4985.RecoveryHeight, 0))
    end
    local _o4990 = NonomyLibrary:ReturnFeatures()
    return BloxFruitsUtility:GetOffsetCFrame(_o4989, _o4990["Farm_X-Offset"]:GetValue(), _o4990["Farm_Y-Offset"]:GetValue(), _o4990["Look-At_Target"].State)
  end
  function _o4985.PrepareAttack(_o4991)
    BloxFruitsUtility:ApplyBuso(3)
    BloxFruitsUtility:NoclipPlayer(true)
    if Utility:State("Auto_Equip_Weapon") then
      BloxFruitsUtility:EquipWeapon(NonomyLibrary:ReturnFeatures()["Select_Weapon"]:GetSelected())
    end
    if Utility:State("Bring_Mobs") and not _o4985.Recovering then
      BloxFruitsUtility:GatherEnemies(_o4991, _o4985.BringRadius)
    end
  end
  function _o4985.Attack()
    BloxFruitsUtility:MobKillAura(_o4985.AttackRange)
    if Utility:State("Use_Skills") and tick() - (Maid.LastSkill or 0) > 1 then
      Maid.LastSkill = tick()
      BloxFruitsUtility:PressSkills(NonomyLibrary:ReturnFeatures()["Select_Skills"]:GetOptions())
    end
  end
  function _o4985.EndTarget()
    BloxFruitsUtility:ClearActiveTween()
  end
  function _o4985.BuildFarmOptions(_o4992, _o4993)
    return {AttackTickRate = _o4993 or 0.20000000000000001, AttackRange = _o4985.AttackRange, EnableQuestGate = _o4992}
  end
  function _o4985.BuildFightMethods(_o4994)
    return {GetFarmCFrame = _o4985.GetFarmCFrame, MoveMethod = _o4985.Teleport, OnAttackTick = _o4985.PrepareAttack, DamageEnemyMethod = _o4985.Attack, OnStop = _o4985.EndTarget, ShouldAbort = _o4994}
  end
  function _o4985.FarmNamedEnemy(_o4995, _o4996, _o4997)
    for _o4998, _o4999 in pairs(Services.Workspace.Enemies:GetChildren()) do
      local _o5000 = _o4999:FindFirstChild("Humanoid")
      if _o4999.Name == _o4996 and _o5000 and _o5000.Health > 0 then
        AutoFarmLibrary.FightUntilDead(_o4999, _o4985.FightOptions, _o4985.BuildFightMethods(function()
          return not Utility:State(_o4995) or _o4997 ~= nil and _o4997()
        end))
        return true
      end
    end
    return false
  end
  function _o4985.WalkTowardSpawn(_o5001, _o5002, _o5003)
    local _o5004 = BloxFruitsUtility:FindEnemySpawn(_o5002)
    if Services.ReplicatedStorage:FindFirstChild(_o5002) or not _o5004 then
      _o4985.Teleport(_o5003 * CFrame.new(0, 40, 0))
      return
    end
    repeat
      _o4985.Teleport(_o5004.CFrame * CFrame.new(0, 40, 0))
      task.wait()
    until not Utility:State(_o5001) or Services.Workspace.Enemies:FindFirstChild(_o5002)
  end
  function _o4985.WaitForEnemy(_o5005, _o5006, _o5007, _o5008)
    local _o5009 = tick()
    repeat
      local _o5010 = Services.Workspace.Enemies:FindFirstChild(_o5006)
      if _o5010 then
        return _o5010
      end
      if _o5008 and tick() - _o5009 > _o5008 then
        return nil
      end
      _o4985.Teleport(_o5007 * CFrame.new(0, 40, 0))
      task.wait(1)
    until not Utility:State(_o5005)
    return nil
  end
  return _o4985
end
_o4954["Games/Blox Fruits/Addons/MasteryAddon.lua"] = function(...)
  return function(_o5011)
    local _o5012 = Utility:LoadAddon("AutoFarmAddon")
    local function _o5013(_o5014)
      local _o5015 = _o5014 and _o5014:FindFirstChild("Humanoid")
      if not _o5015 or _o5015.MaxHealth <= 0 then
        return false
      end
      return _o5015.Health <= _o5015.MaxHealth * (NonomyLibrary:ReturnFeatures()["Kill_Percent"]:GetValue() / 100)
    end
    _o5012.OnAttackTick = function(_o5016)
      BloxFruitsUtility:ApplyBuso(3)
      BloxFruitsUtility:EquipWeapon(_o5013(_o5016) and _o5011 or NonomyLibrary:ReturnFeatures()["Select_Weapon"]:GetSelected())
      BloxFruitsUtility:NoclipPlayer(true)
    end
    _o5012.DamageEnemyMethod = function(_o5017)
      if not _o5013(_o5017) then
        BloxFruitsUtility:MobKillAura(65)
        return
      end
      if tick() - (Maid.LastMasterySkill or 0) > 0.5 then
        Maid.LastMasterySkill = tick()
        BloxFruitsUtility:PressSkills(NonomyLibrary:ReturnFeatures()["Skill_Settings"]:GetOptions())
      end
    end
    return _o5012
  end
end
_o4954["Games/Blox Fruits/Features/All World Teleports.lua"] = function(...)
  local _o5018 = "All World Teleports"
  Sections[_o5018]:Label({Text = "Info: You cannot teleport to the sea you are currently in. You also cannot teleport to the third sea while in the first sea, and so on."})
  Sections[_o5018]:Divider()
  Sections[_o5018]:Label({Text = "Warning: Must have island unlocked to teleport to it."})
  Sections[_o5018]:Button({Name = "Teleport to First Sea", ForbiddenPlaceId = BloxFruitsMemory:SeaPlaceIds("First Sea"), KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelMain")
  end})
  Sections[_o5018]:Button({Name = "Teleport to Second Sea", ForbiddenPlaceId = BloxFruitsMemory:SeaPlaceIds("Second Sea"), KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelDressrosa")
  end})
  Sections[_o5018]:Button({Name = "Teleport to Third Sea", ForbiddenPlaceId = BloxFruitsMemory:SeaPlaceIds("Third Sea"), KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelZou")
  end})
end
_o4954["Games/Blox Fruits/Features/Auto Boss Farm.lua"] = function(...)
  local _o5019, _o5020 = "Auto Boss Farm", Utility:LoadAddon("CombatAddon")
  Sections[_o5019]:Toggle({Name = "Auto Farm All Bosses", KeybindEnabled = true, Default = false, ToggleOffActive = {"Nearest_Mob_Farming", "Level_Based_Farming", "Selected_Mob_Farming", "Auto_Farm_Fruit_Mastery", "Auto_Farm_Gun_Mastery"}, Callback = function(_o5021)
    local _o5022 = NonomyLibrary:ReturnFeatures()["Boss_Status_Bar"]
    if not _o5021 then
      Utility:KillMaidInstance("AllBossFarm")
      Utility:KillMaidInstance("AllBossFarmStatus")
      BloxFruitsUtility:StopTween()
      BloxFruitsUtility:NoclipPlayer(false)
      BloxFruitsUtility:DestroyBodyClip()
      _o5022:UpdateName("Boss Farm Idle")
      _o5022:SetProgress(0)
      return
    end
    local _o5023 = {Text = "Searching For Bosses..", Enemy = nil}
    Maid.AllBossFarmStatus = task.spawn(function()
      while Utility:State("Auto_Farm_All_Bosses") do
        local _o5024 = _o5023.Enemy and _o5023.Enemy.Parent and _o5023.Enemy:FindFirstChildOfClass("Humanoid")
        if _o5024 and _o5024.MaxHealth > 0 then
          _o5022:UpdateName("Fighting " .. _o5023.Enemy.Name)
          _o5022:SetProgress(_o5024.Health / _o5024.MaxHealth * 100)
        else
          _o5022:UpdateName(_o5023.Text)
          _o5022:SetProgress(0)
        end
        task.wait(0.25)
      end
    end)
    Maid.AllBossFarm = task.spawn(function()
      while Utility:State("Auto_Farm_All_Bosses") do
        local _o5025 = false
        for _o5026, _o5027 in pairs(NonomyLibrary:ReturnFeatures()["Select_Bosses"]:GetOptions()) do
          if not Utility:State("Auto_Farm_All_Bosses") then
            break
          end
          local _o5028 = _o5027 and BloxFruitsMemory:ReturnLocationOfBoss(_o5026)
          if _o5028 and (not Utility:State("Only_Spawned_Bosses") or BloxFruitsUtility:IsEnemyPresent(_o5028.MobName)) then
            local _o5031, _o5032 = pcall(function()
              _o5023.Text = "Travelling To " .. _o5026
              _o5020.Teleport(_o5028.MonsterSpawnRadius)
              _o5023.Text = "Waiting For " .. _o5026
              local _o5029 = Utility:State("Use_Boss_Timeout") and NonomyLibrary:ReturnFeatures()["Boss_Wait_Time"]:GetValue() or nil
              local _o5030 = _o5020.WaitForEnemy("Auto_Farm_All_Bosses", _o5028.MobName, _o5028.MonsterSpawnRadius, _o5029)
              if not _o5030 then
                return
              end
              _o5025 = true
              _o5023.Enemy = _o5030
              BloxFruitsUtility:CreateBodyClip()
              _o5020.FarmNamedEnemy("Auto_Farm_All_Bosses", _o5028.MobName)
            end)
            _o5023.Enemy = nil
            if not _o5031 then
              warn("Error farming", _o5026, "->", _o5032)
            end
            task.wait(1)
          end
        end
        if not _o5025 and Utility:State("Server_Hop_If_None_Spawned") and Utility:State("Auto_Farm_All_Bosses") then
          _o5023.Text = "Server Hopping.."
          if BloxFruitsUtility:ServerHop("Balanced") then
            break
          end
          _o5023.Text = "No Servers Found, Retrying.."
          task.wait(10)
        elseif not _o5025 then
          _o5023.Text = "No Selected Bosses Spawned"
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o5019]:CheckBox({Name = "Use Boss Timeout", Default = true, Callback = function(_o5033)
  end}, "WriteHere")
  Sections[_o5019]:CheckBox({Name = "Only Spawned Bosses", Default = true, Callback = function(_o5034)
  end}, "WriteHere")
  Sections[_o5019]:CheckBox({Name = "Server Hop If None Spawned", Default = false, Callback = function(_o5035)
  end}, "WriteHere")
  Sections[_o5019]:Slider({Name = "Boss Wait Time", Minimum = 1, Maximum = 120, Default = 5, Callback = function(_o5036)
  end}, "WriteHere")
  local _o5037 = BloxFruitsMemory:ReturnBossNames()
  Sections[_o5019]:Dropdown({Name = "Select Bosses", Multi = true, Required = true, Options = _o5037, Default = {_o5037[1]}, Callback = function(_o5038)
  end}, "Select_Bosses")
  Sections[_o5019]:Divider()
  Sections[_o5019]:ProgressBar({Name = "Boss Farm Idle", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Boss_Status_Bar")
end
_o4954["Games/Blox Fruits/Features/Auto Farm.lua"] = function(...)
  local _o5039, _o5040, _o5041 = "Auto Farm", Utility:LoadAddon("CombatAddon"), {"Nearest_Mob_Farming", "Level_Based_Farming", "Selected_Mob_Farming", "Auto_Farm_Fruit_Mastery", "Auto_Farm_Gun_Mastery", "Auto_Farm_All_Bosses"}
  Sections[_o5039]:Label({Text = "Info: Pick the one that best suits your needs, level based, nearest or selected mob farming"})
  Sections[_o5039]:Divider()
  Sections[_o5039]:Toggle({Name = "Nearest Mob Farming", KeybindEnabled = true, Default = false, ToggleOffActive = _o5041, Callback = function(_o5042)
    if not _o5042 then
      if Maid.NearestMobFarming then
        Maid.NearestMobFarming.Stop()
      end
      Utility:KillMaidInstance("NearestMobFarming")
      return
    end
    Maid.NearestMobFarming = AutoFarmLibrary.Initialize(_o5040.BuildFarmOptions(false), Utility:LoadAddon("AutoFarmAddon"))
    Maid.NearestMobFarming.Start()
  end}, "WriteHere")
  Sections[_o5039]:Toggle({Name = "Level Based Farming", KeybindEnabled = true, Default = false, ToggleOffActive = _o5041, Callback = function(_o5043)
    local _o5044 = NonomyLibrary:ReturnFeatures()["Quest_Progress_Bar"]
    if not _o5043 then
      if Maid.LevelBasedFarming then
        Maid.LevelBasedFarming.Stop()
      end
      Utility:KillMaidInstance("LevelBasedFarming")
      Utility:KillMaidInstance("LevelBasedFarmingProgress")
      _o5044:UpdateName("Quest Progress Idle")
      _o5044:SetProgress(0)
      return
    end
    Maid.LevelBasedFarming = AutoFarmLibrary.Initialize(_o5040.BuildFarmOptions(true), Utility:LoadAddon("AutoFarmAddon"))
    Maid.LevelBasedFarming.Start()
    Maid.LevelBasedFarmingProgress = task.spawn(function()
      while Utility:State("Level_Based_Farming") do
        local _o5045, _o5046, _o5047 = BloxFruitsUtility:GetQuestProgress()
        _o5044:UpdateName(_o5045 or "Picking Quest..")
        _o5044:SetProgress(_o5045 and _o5047 > 0 and _o5046 / _o5047 * 100 or 0)
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o5039]:Toggle({Name = "Selected Mob Farming", KeybindEnabled = true, Default = false, ToggleOffActive = _o5041, Callback = function(_o5048)
    if not _o5048 then
      if Maid.SelectedMobFarming then
        Maid.SelectedMobFarming.Stop()
      end
      Utility:KillMaidInstance("SelectedMobFarming")
      return
    end
    local _o5049 = Utility:LoadAddon("AutoFarmAddon")
    _o5049.Mode = "Selected"
    Maid.SelectedMobFarming = AutoFarmLibrary.Initialize(_o5040.BuildFarmOptions(false), _o5049)
    Maid.SelectedMobFarming.Start()
  end}, "WriteHere")
  Sections[_o5039]:Divider()
  Sections[_o5039]:CheckBox({Name = "Look-At Target", Default = true, Callback = function(_o5050)
  end}, "WriteHere")
  Sections[_o5039]:CheckBox({Name = "Auto Equip Weapon", Default = true, Callback = function(_o5051)
  end}, "WriteHere")
  Sections[_o5039]:Divider()
  Sections[_o5039]:SubLabel({Text = "Note: Bring mobs is somewhat new so expect bugs. If enemy completely disappears, may also be an executor issue."})
  Sections[_o5039]:CheckBox({Name = "Bring Mobs", Default = false, Callback = function(_o5052)
  end}, "WriteHere")
  Sections[_o5039]:CheckBox({Name = "Auto Recovery", Default = false, Callback = function(_o5053)
  end}, "WriteHere")
  Sections[_o5039]:Divider()
  Sections[_o5039]:Slider({Name = "Farm X-Offset", Default = 0, Minimum = -40, Maximum = 40, DisplayMethod = "Round", Callback = function(_o5054)
  end}, "WriteHere")
  Sections[_o5039]:Slider({Name = "Farm Y-Offset", Default = 35, Minimum = -40, Maximum = 40, DisplayMethod = "Round", Callback = function(_o5055)
  end}, "WriteHere")
  Sections[_o5039]:Slider({Name = "Search Range", Default = 1000, Minimum = 100, Maximum = 5000, DisplayMethod = "Round", Callback = function(_o5056)
  end}, "WriteHere")
  Sections[_o5039]:Slider({Name = "Recovery Health", Default = 30, Minimum = 5, Maximum = 90, DisplayMethod = "Percent", Callback = function(_o5057)
  end}, "WriteHere")
  Sections[_o5039]:Dropdown({Name = "Target Priority", Multi = false, Required = true, Options = {"Closest", "Lowest Health"}, Default = 1, Callback = function(_o5058)
  end}, "WriteHere")
  Sections[_o5039]:Dropdown({Name = "Select Mobs", Search = true, Multi = true, Required = false, Options = BloxFruitsMemory:ReturnMobNames(), Default = {}, Callback = function(_o5059)
  end}, "WriteHere")
  Sections[_o5039]:Divider()
  Sections[_o5039]:ProgressBar({Name = "Quest Progress Idle", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Quest_Progress_Bar")
end
_o4954["Games/Blox Fruits/Features/Auto Kill.lua"] = function(...)
  local _o5060, _o5061 = "Auto Kill", Utility:LoadAddon("CombatAddon")
  Sections[_o5060]:Label({Text = "Warning: PvP features may be detected by anti-cheat systems. Use at your own risk."})
  Sections[_o5060]:Divider()
  Sections[_o5060]:Toggle({Name = "Target Players", Default = false, KeybindEnabled = true, Callback = function(_o5062)
  end}, "WriteHere")
  Sections[_o5060]:Toggle({Name = "Kill Aura", Default = false, KeybindEnabled = true, Callback = function(_o5063)
    if not _o5063 then
      Utility:KillMaidInstance("KillAura")
      return
    end
    local _o5064, _o5065 = 0, 0.25
    Maid.KillAura = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Kill_Aura"].State do
        local _o5066 = false
        repeat
          task.wait()
          if tick() - _o5064 < _o5065 then
            _o5066 = true
            break
          end
          local _o5067, _o5068 = BloxFruitsUtility:FindEnemiesInRange(65)
          if #_o5067 == 0 or not _o5068 then
            _o5066 = true
            break
          end
          _o5064 = tick()
          local _o5069, _o5070 = nil, Utility:GetCharacter()
          if _o5070 then
            for _o5071, _o5072 in pairs(_o5070:GetChildren()) do
              if _o5072:IsA("Tool") then
                _o5069 = _o5072
                break
              end
            end
          end
          if not _o5069 then
            BloxFruitsUtility:EquipWeapon(NonomyLibrary:ReturnFeatures()["Select_Weapon"]:GetSelected())
            _o5066 = true
            break
          end
          local _o5073 = Services.ReplicatedStorage
          local _o5074, _o5075 = _o5073:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/RegisterAttack"), _o5073:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/RegisterHit")
          _o5074:FireServer(1.0000000000000001e-009)
          _o5075:FireServer(_o5068, _o5067)
          task.delay(0.050000000000000003, function()
            _o5074:FireServer(1.0000000000000001e-009)
            _o5075:FireServer(_o5068, _o5067)
          end)
          _o5066 = true
        until true
        if not _o5066 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5060]:Toggle({Name = "Loop Teleport To Target", Default = false, KeybindEnabled = true, Callback = function(_o5076)
    if not _o5076 then
      Utility:KillMaidInstance("LoopTeleportTarget")
      BloxFruitsUtility:StopTween()
      return
    end
    Maid.LoopTeleportTarget = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Loop_Teleport_To_Target"].State do
        local _o5077 = NonomyLibrary:ReturnFeatures()["Target_Players_List"]:GetSelectedPlayers()[1]
        local _o5078 = _o5077 and _o5077.Character
        local _o5079 = _o5078 and _o5078:FindFirstChild("HumanoidRootPart")
        if _o5079 then
          local _o5080, _o5081, _o5082 = NonomyLibrary:ReturnFeatures()["Teleport_Height"]:GetValue(), NonomyLibrary:ReturnFeatures()["Teleport_Front_Offset"]:GetValue(), _o5079.CFrame
          local _o5083 = _o5082 * CFrame.new(0, _o5080, -_o5081)
          _o5061.Teleport(_o5083)
        end
        local _o5084 = NonomyLibrary:ReturnFeatures()["Teleport_Delay"]:GetValue()
        task.wait(_o5084 > 0 and _o5084 or 0.050000000000000003)
      end
    end)
  end}, "WriteHere")
  Sections[_o5060]:Button({Name = "Teleport To Target Once", KeybindEnabled = true, Callback = function()
    local _o5085 = NonomyLibrary:ReturnFeatures()["Target_Players_List"]:GetSelectedPlayers()[1]
    local _o5086 = _o5085 and _o5085.Character
    if not _o5086 then
      return
    end
    local _o5087 = _o5086:FindFirstChild("HumanoidRootPart")
    if not _o5087 then
      return
    end
    local _o5088, _o5089, _o5090 = NonomyLibrary:ReturnFeatures()["Teleport_Height"]:GetValue(), NonomyLibrary:ReturnFeatures()["Teleport_Front_Offset"]:GetValue(), _o5087.CFrame
    local _o5091 = _o5090 * CFrame.new(0, _o5088, -_o5089)
    _o5061.Teleport(_o5091)
  end})
  Sections[_o5060]:Button({Name = "Cancel Teleport", KeybindEnabled = true, Callback = function()
    BloxFruitsUtility:StopTween()
  end})
  Sections[_o5060]:Divider()
  Sections[_o5060]:PlayerDropdown({Name = "Target Players List", Multi = true, IncludeSelf = false, Required = false, Search = true, Callback = function(_o5092)
  end})
  Sections[_o5060]:Slider({Name = "Teleport Delay", Default = 0, Minimum = 0, Maximum = 60, DisplayMethod = "Round", Callback = function(_o5093)
  end}, "WriteHere")
  Sections[_o5060]:Slider({Name = "Teleport Height", Default = 10, Minimum = -20, Maximum = 50, DisplayMethod = "Round", Callback = function(_o5094)
  end}, "WriteHere")
  Sections[_o5060]:Slider({Name = "Teleport Front Offset", Default = 5, Minimum = 0, Maximum = 30, DisplayMethod = "Round", Callback = function(_o5095)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Auto Trainer.lua"] = function(...)
  local _o5096 = "Auto Trainer"
  Sections[_o5096]:Toggle({Name = "Auto Train", Default = false, KeybindEnabled = true, Callback = function(_o5097)
    if not _o5097 then
      Utility:KillMaidInstance("AutoTrainStats")
      return
    end
    Maid.AutoTrainStats = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Train"].State do
        local _o5098, _o5099 = {{Type = "Melee", Target = tonumber(NonomyLibrary:ReturnFeatures()["Melee_Amount"]:GetInput()) or 0}, {Type = "Defense", Target = tonumber(NonomyLibrary:ReturnFeatures()["Defense_Amount"]:GetInput()) or 0}, {Type = "Sword", Target = tonumber(NonomyLibrary:ReturnFeatures()["Sword_Amount"]:GetInput()) or 0}, {Type = "Gun", Target = tonumber(NonomyLibrary:ReturnFeatures()["Gun_Amount"]:GetInput()) or 0}, {Type = "Demon Fruit", Target = tonumber(NonomyLibrary:ReturnFeatures()["Blox_Fruit_Amount"]:GetInput()) or 0}}, false
        for _o5100, _o5101 in pairs(_o5098) do
          if not NonomyLibrary:ReturnFeatures()["Auto_Train"].State then
            return
          end
          local _o5102 = _o5101.Target > 0 and Utility:GetPlayer().Data.Stats:FindFirstChild(_o5101.Type)
          if _o5102 and _o5102.Level.Value < _o5101.Target and Utility:GetPlayer().Data.Points.Value > 0 then
            Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", _o5101.Type, 1)
            _o5099 = true
            task.wait(0.14999999999999999)
          end
        end
        if not _o5099 then
          task.wait(1)
        end
      end
    end)
  end})
  Sections[_o5096]:Divider()
  Sections[_o5096]:Label({Text = "Info: Amounts below are target totals, not points to add. Runs until each stat reaches its target."})
  Sections[_o5096]:Input({Name = "Melee Amount", Default = "0", PlaceholderText = "0", AcceptedCharacters = "Numeric", ClearOnFocus = false, Callback = function(_o5103)
  end})
  Sections[_o5096]:Input({Name = "Defense Amount", Default = "0", PlaceholderText = "0", AcceptedCharacters = "Numeric", ClearOnFocus = false, Callback = function(_o5104)
  end})
  Sections[_o5096]:Input({Name = "Sword Amount", Default = "0", PlaceholderText = "0", AcceptedCharacters = "Numeric", ClearOnFocus = false, Callback = function(_o5105)
  end})
  Sections[_o5096]:Input({Name = "Gun Amount", Default = "0", PlaceholderText = "0", AcceptedCharacters = "Numeric", ClearOnFocus = false, Callback = function(_o5106)
  end})
  Sections[_o5096]:Input({Name = "Blox Fruit Amount", Default = "0", PlaceholderText = "0", AcceptedCharacters = "Numeric", ClearOnFocus = false, Callback = function(_o5107)
  end})
end
_o4954["Games/Blox Fruits/Features/Chest Farm.lua"] = function(...)
  local _o5108, _o5109 = "Chest Farm", Utility:LoadAddon("CombatAddon")
  Sections[_o5108]:Label({Text = "Automatically teleports to and collects chests around the map."})
  Sections[_o5108]:Divider()
  Sections[_o5108]:Toggle({Name = "Auto Collect Chests", Default = false, KeybindEnabled = true, Callback = function(_o5110)
    if not _o5110 then
      Utility:KillMaidInstance("ChestFarm")
      Maid.ChestFarmActive = false
      Maid.ChestFarmProcessing = false
      BloxFruitsUtility:StopTween()
      return
    end
    Maid.ChestFarmActive = true
    Maid.ChestFarmProcessing = false
    Maid.CollectedChests = Maid.CollectedChests or {}
    Maid.ChestFarm = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Collect_Chests"].State do
        local _o5111 = false
        repeat
          task.wait()
          if Maid.ChestFarmProcessing or not Maid.ChestFarmActive then
            _o5111 = true
            break
          end
          Maid.ChestFarmProcessing = true
          pcall(function()
            if tick() - (Maid.LastChestTeleport or 0) < NonomyLibrary:ReturnFeatures()["Teleport_Cooldown"]:GetValue() then
              return
            end
            local _o5112 = BloxFruitsUtility:GetNearestChest(Utility:State("Include_Nearest_Players_in_Search"), Maid.CollectedChests)
            if _o5112 then
              local _o5113, _o5114 = _o5112.Name, _o5112.CFrame * CFrame.new(0, 3, 0)
              Maid.CollectedChests[_o5112] = tick()
              _o5109.Teleport(_o5114)
              Maid.LastChestTeleport = tick()
            else
              for _o5115, _o5116 in pairs(Maid.CollectedChests) do
                if tick() - _o5116 > 10 then
                  Maid.CollectedChests[_o5115] = nil
                end
              end
              task.wait(5)
            end
          end)
          Maid.ChestFarmProcessing = false
          _o5111 = true
        until true
        if not _o5111 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5108]:Toggle({Name = "Include Nearest Players in Search", Default = false, KeybindEnabled = true, Callback = function(_o5117)
  end}, "WriteHere")
  Sections[_o5108]:Button({Name = "Teleport to Nearest Chest", KeybindEnabled = true, Callback = function()
    local _o5118 = BloxFruitsUtility:GetNearestChest(Utility:State("Include_Nearest_Players_in_Search"), Maid.CollectedChests)
    if _o5118 then
      local _o5119 = _o5118.CFrame * CFrame.new(0, 3, 0)
      _o5109.Teleport(_o5119)
    end
  end})
  Sections[_o5108]:Button({Name = "Cancel Teleport", KeybindEnabled = true, Callback = function()
    BloxFruitsUtility:StopTween()
  end})
  Sections[_o5108]:Slider({Name = "Teleport Cooldown", Default = 2, Minimum = 0, Maximum = 10, DisplayMethod = "Tenths", Callback = function(_o5120)
  end}, "WriteHere")
  Sections[_o5108]:Divider()
  Sections[_o5108]:Button({Name = "Reset Collected Chests", KeybindEnabled = true, Callback = function()
    Maid.CollectedChests = {}
  end})
  Sections[_o5108]:Divider()
  Sections[_o5108]:Toggle({Name = "Lagback Notifier", Default = false, KeybindEnabled = true, Callback = function(_o5121)
    if not _o5121 then
      Utility:KillMaidInstance("LagbackNotifier")
      return
    end
    local _o5122
    Maid.LagbackNotifier = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Lagback_Notifier"].State do
        local _o5123 = false
        repeat
          task.wait()
          local _o5124 = Utility:GetCharacter()
          local _o5125 = _o5124 and _o5124:FindFirstChild("HumanoidRootPart")
          if not _o5125 then
            _o5123 = true
            break
          end
          local _o5126, _o5127 = _o5125.Position, BloxFruitsUtility._ActiveTween ~= nil or tick() - (BloxFruitsUtility._LastIntentionalMove or 0) < 1.5
          if not _o5127 and _o5122 then
            local _o5128 = (_o5126 - _o5122).Magnitude
            if _o5128 > 100 and tick() - (Maid.LastLagbackNotify or 0) > 3 then
              Maid.LastLagbackNotify = tick()
              Utility:Notify({Title = "Lagback Notifier", Description = "Possible lag back detected, moved " .. math.floor(_o5128) .. " studs unexpectedly.", Duration = 5})
            end
          end
          _o5122 = _o5126
          _o5123 = true
        until true
        if not _o5123 then
          break
        end
      end
    end)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Flame Raid.lua"] = function(...)
  local _o5129, _o5130, _o5131, _o5132, _o5133 = "Flame Raid", Utility:LoadAddon("CombatAddon"), CFrame.new(-5014.5961900000002, 314.85919200000001, -2817.2360800000001, -0.934899747, 0, -0.354911953, 0, 1, 0, 0.354911953, 0, -0.934899747), CFrame.new(-5033.4008800000001, 314.99020400000001, -2949.4958499999998, 0.92718076699999996, 0, 0.37461429800000001, 0, 1, 0, -0.37461429800000001, 0, 0.92718076699999996), CFrame.new(-11.848629000000001, 19.327186999999999, 2843.2309599999999)
  Sections[_o5129]:Label({Text = "Warning: Make sure you have all the right conditions to start the raid."})
  Sections[_o5129]:Divider()
  Sections[_o5129]:Toggle({Name = "Auto Flame Raid", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("Third Sea"), KeybindEnabled = true, Default = false, Callback = function(_o5134)
    if not _o5134 then
      Utility:KillMaidInstance("FlameRaid")
      BloxFruitsUtility:StopTween()
      Maid.RaidProcessing = false
      return
    end
    Maid.RaidProcessing = false
    Maid.CurrentIslandIndex = 1
    Maid.NoEnemiesCounter = 0
    Maid.ForceNextIslandCounter = 0
    Maid.FlameRaid = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Flame_Raid"].State do
        local _o5135 = false
        repeat
          task.wait()
          if Maid.RaidProcessing then
            _o5135 = true
            break
          end
          Maid.RaidProcessing = true
          local _o5136 = BloxFruitsUtility:IsInRaid()
          if not _o5136 then
            Maid.CurrentIslandIndex = 1
            Maid.NoEnemiesCounter = 0
            Maid.ForceNextIslandCounter = 0
            if not BloxFruitsUtility:HasFruit() and NonomyLibrary:ReturnFeatures()["Auto_Load_Fruits"].State and tick() - (Maid.FruitLoadCooldown or 0) > 5 then
              Maid.FruitLoadCooldown = tick()
              task.spawn(function()
                local _o5137, _o5138 = {"Rocket-Rocket", "Spin-Spin", "Chop-Chop", "Spring-Spring", "Bomb-Bomb", "Smoke-Smoke", "Spike-Spike", "Flame-Flame", "Falcon-Falcon", "Ice-Ice", "Sand-Sand", "Dark-Dark", "Ghost-Ghost", "Diamond-Diamond", "Light-Light", "Rubber-Rubber", "Barrier-Barrier"}, true
                for _o5139, _o5140 in pairs(Utility:GetPlayer().Backpack:GetChildren()) do
                  if _o5140:FindFirstChild("EatRemote") then
                    _o5138 = false
                    break
                  end
                end
                if _o5138 then
                  for _o5141, _o5142 in pairs(Utility:GetCharacter():GetChildren()) do
                    if _o5142:FindFirstChild("EatRemote") then
                      _o5138 = false
                      break
                    end
                  end
                end
                if _o5138 then
                  for _o5143, _o5144 in ipairs(_o5137) do
                    pcall(function()
                      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("LoadFruit", _o5144)
                    end)
                    for _o5145, _o5146 in pairs(Utility:GetPlayer().Backpack:GetChildren()) do
                      if _o5146:FindFirstChild("EatRemote") then
                        _o5138 = false
                        break
                      end
                    end
                    if not _o5138 then
                      break
                    end
                    task.wait(0.050000000000000003)
                  end
                end
              end)
            end
            if BloxFruitsUtility:HasFruit() or not NonomyLibrary:ReturnFeatures()["Auto_Load_Fruits"].State then
              _o5130.Teleport(_o5131)
              task.wait(1)
              Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
              task.wait(0.5)
              Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", "Flame")
              task.wait(0.5)
              _o5130.Teleport(_o5132)
              task.wait(1)
              local _o5147 = Services.Workspace.Map:FindFirstChild("Boat Castle")
              if _o5147 and _o5147:FindFirstChild("RaidSummon2") then
                local _o5148 = _o5147.RaidSummon2:FindFirstChild("Button")
                if _o5148 and _o5148:FindFirstChild("Main") and _o5148.Main:FindFirstChild("ClickDetector") then
                  fireclickdetector(_o5148.Main.ClickDetector)
                end
              end
              task.wait(8.5)
              Maid.RaidStartTime = tick()
            end
          else
            local _o5149 = Utility:GetCharacter()
            if not _o5149 then
              Maid.RaidProcessing = false
              _o5135 = true
              break
            end
            local _o5150, _o5151 = _o5149:FindFirstChild("Humanoid"), _o5149:FindFirstChild("HumanoidRootPart")
            if not _o5150 or not _o5151 then
              Maid.RaidProcessing = false
              _o5135 = true
              break
            end
            local _o5152, _o5153 = _o5150.Health / _o5150.MaxHealth * 100, NonomyLibrary:ReturnFeatures()["Panic_Health_Threshold"]:GetValue()
            task.spawn(function()
              BloxFruitsUtility:ApplyBuso(5)
            end)
            BloxFruitsUtility:EquipWeapon(NonomyLibrary:ReturnFeatures()["Select_Weapon"]:GetSelected())
            if _o5152 > _o5153 and NonomyLibrary:ReturnFeatures()["Use_Skills"] and NonomyLibrary:ReturnFeatures()["Use_Skills"].State and tick() - (Maid.LastSkill or 0) > 3 then
              Maid.LastSkill = tick()
              task.spawn(function()
                BloxFruitsUtility:PressSkills(NonomyLibrary:ReturnFeatures()["Select_Skills"]:GetOptions())
              end)
            end
            if _o5152 <= _o5153 and NonomyLibrary:ReturnFeatures()["Instant_Kill_On_Panic"].State then
              task.spawn(function()
                BloxFruitsUtility:InstantKillNearby()
              end)
              task.wait(0.20000000000000001)
            end
            local _o5154 = BloxFruitsUtility:GetIsland(Maid.CurrentIslandIndex)
            if not _o5154 then
              for _o5155 = 1, 5 do
                local _o5156 = BloxFruitsUtility:GetIsland(_o5155)
                if _o5156 then
                  Maid.CurrentIslandIndex = _o5155
                  _o5154 = _o5156
                  break
                end
              end
            end
            if _o5154 then
              local _o5157, _o5158 = nil, 2500
              BloxFruitsUtility:GetEnemyCount()
              for _o5159, _o5160 in pairs(Services.Workspace.Enemies:GetChildren()) do
                local _o5161, _o5162 = _o5160:FindFirstChild("Humanoid"), _o5160:FindFirstChild("HumanoidRootPart")
                if _o5161 and _o5162 and _o5161.Health > 0 then
                  local _o5163 = (_o5162.Position - _o5151.Position).Magnitude
                  if _o5163 < _o5158 then
                    _o5158 = _o5163
                    _o5157 = _o5160
                  end
                end
              end
              if _o5157 and _o5157:FindFirstChild("HumanoidRootPart") then
                Maid.NoEnemiesCounter = 0
                Maid.ForceNextIslandCounter = 0
                local _o5164 = _o5157.HumanoidRootPart.Position
                local _o5165 = _o5164.Y
                if _o5165 < 30 then
                  _o5165 = 30
                end
                local _o5166 = CFrame.new(_o5164.X, _o5165, _o5164.Z)
                _o5130.Teleport(_o5166)
                if _o5152 > _o5153 then
                  task.spawn(function()
                    task.wait(0.29999999999999999)
                    BloxFruitsUtility:MobKillAura()
                  end)
                end
              else
                Maid.NoEnemiesCounter = Maid.NoEnemiesCounter + 1
                if Maid.NoEnemiesCounter > 20 then
                  Maid.ForceNextIslandCounter = Maid.ForceNextIslandCounter + 1
                  if Maid.ForceNextIslandCounter > 5 then
                    Maid.CurrentIslandIndex = Maid.CurrentIslandIndex % 5 + 1
                    Maid.NoEnemiesCounter = 0
                    Maid.ForceNextIslandCounter = 0
                  end
                end
                if NonomyLibrary:ReturnFeatures()["Auto_Next_Island"].State then
                  local _o5167 = BloxFruitsUtility:GetIsland(Maid.CurrentIslandIndex)
                  if _o5167 then
                    _o5130.Teleport(_o5167.CFrame * CFrame.new(0, 50, 0))
                  else
                    for _o5168 = 1, 5 do
                      local _o5169 = BloxFruitsUtility:GetIsland(_o5168)
                      if _o5169 then
                        Maid.CurrentIslandIndex = _o5168
                        _o5130.Teleport(_o5169.CFrame * CFrame.new(0, 50, 0))
                        break
                      end
                    end
                  end
                end
              end
            else
              for _o5170 = 1, 5 do
                local _o5171 = BloxFruitsUtility:GetIsland(_o5170)
                if _o5171 then
                  Maid.CurrentIslandIndex = _o5170
                  _o5130.Teleport(_o5171.CFrame * CFrame.new(0, 50, 0))
                  break
                end
              end
              if not BloxFruitsUtility:GetIsland(Maid.CurrentIslandIndex) then
                _o5130.Teleport(_o5133)
                task.wait(3)
                Maid.CurrentIslandIndex = 1
              end
            end
            if tick() - (Maid.RaidStartTime or 0) > 900 then
              _o5130.Teleport(_o5133)
              task.wait(3)
              Maid.CurrentIslandIndex = 1
              Maid.NoEnemiesCounter = 0
              Maid.ForceNextIslandCounter = 0
            end
          end
          task.wait(0.10000000000000001)
          Maid.RaidProcessing = false
          _o5135 = true
        until true
        if not _o5135 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5129]:Toggle({Name = "Auto Load Fruits", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("Third Sea"), KeybindEnabled = true, Default = false, Callback = function(_o5172)
  end}, "WriteHere")
  Sections[_o5129]:Toggle({Name = "Auto Next Island", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("Third Sea"), KeybindEnabled = true, Default = true, Callback = function(_o5173)
  end}, "WriteHere")
  Sections[_o5129]:Toggle({Name = "Instant Kill On Panic", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("Third Sea"), KeybindEnabled = true, Default = true, Callback = function(_o5174)
  end}, "WriteHere")
  Sections[_o5129]:Slider({Name = "Panic Health Threshold", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("Third Sea"), Default = 25, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function(_o5175)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Fruit Cheats.lua"] = function(...)
  local _o5176, _o5177 = "Fruit Cheats", Utility:LoadAddon("CombatAddon")
  Sections[_o5176]:Label({Text = "Info: You cannot normally store the same fruits multiple times, it's recommended you setup a webhook to make sure you get what you want."})
  Sections[_o5176]:Divider()
  Sections[_o5176]:Toggle({Name = "Auto Buy Random Fruits", Default = false, KeybindEnabled = true, Callback = function(_o5178)
    if not _o5178 then
      Utility:KillMaidInstance("AutoBuyRandomFruits")
      return
    end
    local _o5179 = 0
    Maid.AutoBuyRandomFruits = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Buy_Random_Fruits"].State do
        task.wait()
        if tick() - _o5179 >= 5 then
          _o5179 = tick()
          Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "Buy")
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5176]:Toggle({Name = "Auto Grab Fruits", Default = false, KeybindEnabled = true, Callback = function(_o5180)
    if not _o5180 then
      Utility:KillMaidInstance("AutoGrabFruits")
      BloxFruitsUtility:StopTween()
      return
    end
    Maid.AutoGrabFruits = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Grab_Fruits"].State do
        local _o5181 = false
        repeat
          task.wait()
          Utility:GetPlayer()
          local _o5182 = Utility:GetCharacter()
          local _o5183 = _o5182 and _o5182:FindFirstChild("HumanoidRootPart")
          if not _o5183 then
            _o5181 = true
            break
          end
          local _o5184 = false
          for _o5185, _o5186 in pairs(Services.Workspace:GetChildren()) do
            if string.find(_o5186.Name, "Fruit") and _o5186:FindFirstChildWhichIsA("BasePart") then
              local _o5187 = _o5186.Handle.CFrame
              _o5177.Teleport(_o5187)
              BloxFruitsUtility:NoclipPlayer(true)
              _o5184 = true
            end
          end
          if not _o5184 then
            BloxFruitsUtility:StopTween()
            BloxFruitsUtility:NoclipPlayer(false)
          end
          _o5181 = true
        until true
        if not _o5181 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5176]:Divider()
  Sections[_o5176]:Toggle({Name = "Auto Drop Fruits", Default = false, KeybindEnabled = true, Callback = function(_o5188)
    if not _o5188 then
      Utility:KillMaidInstance("AutoDropFruits")
      return
    end
    local _o5189 = false
    Maid.AutoDropFruits = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Drop_Fruits"].State do
        local _o5190 = false
        repeat
          task.wait()
          local _o5191, _o5192 = Utility:GetPlayer(), Utility:GetCharacter()
          local _o5193 = _o5192 and _o5192:FindFirstChild("HumanoidRootPart")
          if not _o5193 then
            _o5190 = true
            break
          end
          local _o5194, _o5195 = NonomyLibrary:ReturnFeatures()["List_Of_Fruits_To_Drop"]:GetOptions(), {}
          for _o5196, _o5197 in pairs(_o5194) do
            if _o5197 then
              table.insert(_o5195, _o5196)
            end
          end
          local function _o5204(_o5198)
            for _o5199, _o5200 in pairs(_o5198:GetChildren()) do
              for _o5201, _o5202 in pairs(_o5195) do
                if string.find(_o5200.Name, _o5202) and string.find(_o5200.Name, "Fruit") and not _o5189 then
                  _o5189 = true
                  Utility:GetHumanoid():EquipTool(_o5200)
                  task.wait(0.10000000000000001)
                  local _o5203 = {[1] = "Drop"}
                  _o5200:WaitForChild("EatRemote"):InvokeServer(unpack(_o5203))
                  _o5189 = false
                end
              end
            end
          end
          _o5204(_o5191.Backpack)
          _o5204(_o5192)
          _o5190 = true
        until true
        if not _o5190 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5176]:Dropdown({Name = "List Of Fruits To Drop", Multi = true, Search = true, Required = true, Options = BloxFruitsMemory.Fruits, Default = 1, Callback = function(_o5205)
  end}, "WriteHere")
  Sections[_o5176]:Divider()
  Sections[_o5176]:Toggle({Name = "Auto Store Fruits", Default = false, KeybindEnabled = true, Callback = function(_o5206)
    if not _o5206 then
      Utility:KillMaidInstance("AutoStoreFruits")
      return
    end
    Maid.AutoStoreFruits = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Store_Fruits"].State do
        local _o5207, _o5208 = NonomyLibrary:ReturnFeatures()["List_Of_Fruits_To_Store"]:GetOptions(), {}
        for _o5209, _o5210 in pairs(_o5207) do
          if _o5210 then
            table.insert(_o5208, _o5209)
          end
        end
        for _o5211, _o5212 in pairs(Utility:GetPlayer().Backpack:GetChildren()) do
          if string.find(_o5212.Name, " Fruit") then
            local _o5213 = string.gsub(_o5212.Name, " Fruit", "")
            for _o5214, _o5215 in pairs(_o5208) do
              if _o5215 == _o5213 then
                Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack({[1] = "StoreFruit", [2] = _o5213 .. "-" .. _o5213, [3] = _o5212}))
                break
              end
            end
          end
        end
        task.wait(2)
      end
    end)
  end}, "WriteHere")
  Sections[_o5176]:Dropdown({Name = "List Of Fruits To Store", Multi = true, Search = true, Required = true, Options = BloxFruitsMemory.Fruits, Default = BloxFruitsMemory.Fruits, Callback = function(_o5216)
  end}, "WriteHere")
  Sections[_o5176]:Divider()
  Sections[_o5176]:Button({Name = "Buy Random Fruit", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "Buy")
  end})
  Sections[_o5176]:Label({Text = "Info: The buy random fruit does have a cooldown, so keep that into consideration."})
  Sections[_o5176]:Button({Name = "Store All Fruits", KeybindEnabled = true, Callback = function()
    for _o5217, _o5218 in pairs(Utility:GetPlayer().Backpack:GetChildren()) do
      if string.find(_o5218.Name, " Fruit") then
        local _o5219 = string.gsub(_o5218.Name, " Fruit", "")
        Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack({[1] = "StoreFruit", [2] = _o5219 .. "-" .. _o5219, [3] = _o5218}))
        task.wait(0.10000000000000001)
      end
    end
  end})
  Sections[_o5176]:Button({Name = "Drop All Fruits", KeybindEnabled = true, Callback = function()
    local _o5223, _o5224, _o5225 = Utility:GetPlayer(), Utility:GetCharacter(), function(_o5220)
      for _o5221, _o5222 in pairs(_o5220:GetChildren()) do
        if string.find(_o5222.Name, "Fruit") and _o5222:FindFirstChild("EatRemote") then
          Utility:GetHumanoid():EquipTool(_o5222)
          task.wait(0.10000000000000001)
          _o5222.EatRemote:InvokeServer("Drop")
          task.wait(0.10000000000000001)
        end
      end
    end
    _o5225(_o5223.Backpack)
    if _o5224 then
      _o5225(_o5224)
    end
  end})
end
_o4954["Games/Blox Fruits/Features/Fruit Notifications.lua"] = function(...)
  local _o5226 = "Fruit Notifications"
  Sections[_o5226]:Label({Text = "Notice: The only supported webhooks are Discord webhooks."})
  Sections[_o5226]:Divider()
  Sections[_o5226]:Input({Name = "Discord Webhook URL", PreferenceGroup = "Webhooks", Default = "https://discord.com/api/webhooks/...", PlaceholderText = "https://discord.com/api/webhooks/...", ClearOnFocus = true, Callback = function(_o5227)
    if not _o5227:match("https://discord.com/api/webhooks/") then
      Utility:Notify("Invalid Webhook URL", "The webhook URL must start with https://discord.com/api/webhooks/")
      return
    end
  end}, "WriteHere"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Discord_Webhook_URL"))
  Sections[_o5226]:Divider()
  Sections[_o5226]:Toggle({Name = "All Log Fruits", Default = false, KeybindEnabled = true, Callback = function(_o5228)
    if not _o5228 then
      Utility:KillMaidInstance("AllLogFruits")
      return
    end
    local _o5229 = setmetatable({}, {__mode = "k"})
    Maid.AllLogFruits = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["All_Log_Fruits"].State do
        local _o5230 = false
        repeat
          task.wait()
          local _o5231 = NonomyLibrary:ReturnFeatures()["Discord_Webhook_URL"]:GetInput()
          if not Webhook:ValidateInput(_o5231) then
            _o5230 = true
            break
          end
          for _o5232, _o5233 in pairs(BloxFruitsUtility:GetSpawnedFruits()) do
            if not _o5229[_o5233] then
              _o5229[_o5233] = true
              Webhook:SendEventMessage(_o5231, "FruitSpawn", {Name = _o5233.Name, Position = _o5233:GetPivot().Position})
            end
          end
          _o5230 = true
        until true
        if not _o5230 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5226]:Toggle({Name = "Log Fruits", Default = false, KeybindEnabled = true, Callback = function(_o5234)
    if not _o5234 then
      Utility:KillMaidInstance("LogFruits")
      return
    end
    local _o5235 = setmetatable({}, {__mode = "k"})
    Maid.LogFruits = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Log_Fruits"].State do
        local _o5236 = false
        repeat
          task.wait()
          local _o5237 = NonomyLibrary:ReturnFeatures()["Discord_Webhook_URL"]:GetInput()
          if not Webhook:ValidateInput(_o5237) then
            _o5236 = true
            break
          end
          local _o5238 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["List_Of_Fruits"]:GetOptions())
          for _o5239, _o5240 in pairs(BloxFruitsUtility:GetSpawnedFruits()) do
            if _o5240.Name == _o5238 and not _o5235[_o5240] then
              _o5235[_o5240] = true
              Webhook:SendEventMessage(_o5237, "FruitSpawn", {Name = _o5240.Name, Position = _o5240:GetPivot().Position})
            end
          end
          _o5236 = true
        until true
        if not _o5236 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5226]:Dropdown({Name = "List Of Fruits", Multi = false, Search = true, Required = true, Options = BloxFruitsMemory.Fruits, Default = 1, Callback = function(_o5241)
  end}, "WriteHere")
  Sections[_o5226]:Divider()
  Sections[_o5226]:Toggle({Name = "Notify Fruit Spawn", Default = false, KeybindEnabled = false, Callback = function(_o5242)
    if not _o5242 then
      Utility:KillMaidInstance("NotifyFruitSpawn")
      return
    end
    local _o5243 = setmetatable({}, {__mode = "k"})
    Maid.NotifyFruitSpawn = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Notify_Fruit_Spawn"].State do
        task.wait()
        for _o5244, _o5245 in pairs(BloxFruitsUtility:GetSpawnedFruits()) do
          if not _o5243[_o5245] then
            _o5243[_o5245] = true
            Utility:Notify("Fruit Spawned", _o5245.Name .. " has spawned in the server!", 5)
          end
        end
      end
    end)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Fruits In Server.lua"] = function(...)
  local _o5246 = "Fruits In Server"
  local _o5247 = Sections[_o5246]:Label({Text = "Number of Fruits in Server: "})
  Maid.FruitsInServerUpdater = Services.RunService.RenderStepped:Connect(function()
    local _o5248 = 0
    for _o5249, _o5250 in pairs(Workspace:GetChildren()) do
      if _o5250:IsA("Model") and _o5250:FindFirstChild("Fruit") then
        _o5248 = _o5248 + 1
      end
    end
    _o5247:UpdateName("Number of Fruits in Server: " .. _o5248)
  end)
end
_o4954["Games/Blox Fruits/Features/Island Teleports.lua"] = function(...)
  local _o5251, _o5252 = "Island Teleports", Utility:LoadAddon("CombatAddon")
  Sections[_o5251]:Button({Name = "Teleport to Island", KeybindEnabled = true, Callback = function()
    local _o5253, _o5254 = NonomyLibrary:ReturnFeatures()["Select_Island"]:GetSelected(), BloxFruitsMemory:ReturnIslandLocations()
    local _o5255 = _o5254[_o5253]
    if _o5253 == "Hydra Island" then
      local _o5256 = CFrame.new(_o5255.X, 100, _o5255.Z)
      _o5252.Teleport(_o5256)
      return
    elseif _o5253 == "Floating Turtle" then
      local _o5257 = CFrame.new(_o5255.X, 350, _o5255.Z)
      _o5252.Teleport(_o5257)
      return
    end
    local _o5258 = false
    if _o5255.Y <= 0 then
      _o5258 = CFrame.new(_o5255.X, 100, _o5255.Z)
    end
    _o5252.Teleport(_o5258 or _o5255)
  end})
  Sections[_o5251]:Button({Name = "Cancel Teleport", KeybindEnabled = true, Callback = function()
    BloxFruitsUtility:StopTween()
  end})
  Sections[_o5251]:Divider()
  Sections[_o5251]:Dropdown({Name = "Select Island", Multi = false, Search = true, Required = true, Options = BloxFruitsMemory:GetIslandNames(), Default = 1, Callback = function(_o5259)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Mastery.lua"] = function(...)
  local _o5260, _o5261, _o5262 = "Mastery", Utility:LoadAddon("CombatAddon"), {"Nearest_Mob_Farming", "Level_Based_Farming", "Selected_Mob_Farming", "Auto_Farm_Fruit_Mastery", "Auto_Farm_Gun_Mastery", "Auto_Farm_All_Bosses"}
  Sections[_o5260]:Toggle({Name = "Auto Farm Fruit Mastery", KeybindEnabled = true, Default = false, ToggleOffActive = _o5262, Callback = function(_o5263)
    if not _o5263 then
      if Maid.AutoFarmFruitMastery then
        Maid.AutoFarmFruitMastery.Stop()
      end
      Utility:KillMaidInstance("AutoFarmFruitMastery")
      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
      return
    end
    Maid.AutoFarmFruitMastery = AutoFarmLibrary.Initialize(_o5261.BuildFarmOptions(function()
      return Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Mastery_Type"]:GetOptions()) == "Quest"
    end, 0.050000000000000003), Utility:LoadAddon("MasteryAddon")("Fruit"))
    Maid.AutoFarmFruitMastery.Start()
  end}, "WriteHere")
  Sections[_o5260]:Toggle({Name = "Auto Farm Gun Mastery", KeybindEnabled = true, Default = false, ToggleOffActive = _o5262, Callback = function(_o5264)
    if not _o5264 then
      if Maid.AutoFarmGunMastery then
        Maid.AutoFarmGunMastery.Stop()
      end
      Utility:KillMaidInstance("AutoFarmGunMastery")
      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
      return
    end
    Maid.AutoFarmGunMastery = AutoFarmLibrary.Initialize(_o5261.BuildFarmOptions(function()
      return Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Mastery_Type"]:GetOptions()) == "Quest"
    end, 0.050000000000000003), Utility:LoadAddon("MasteryAddon")("Gun"))
    Maid.AutoFarmGunMastery.Start()
  end}, "WriteHere")
  Sections[_o5260]:Divider()
  Sections[_o5260]:Dropdown({Name = "Skill Settings", Multi = true, Required = false, Options = {"Z", "X", "C", "V", "F"}, Default = {"Z"}, Callback = function(_o5265)
  end}, "WriteHere")
  Sections[_o5260]:SubLabel({Text = "Select the Skills to use for Mastery or Gun."})
  Sections[_o5260]:Divider()
  Sections[_o5260]:Slider({Name = "Kill Percent", Default = 15, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function(_o5266)
  end}, "WriteHere")
  Sections[_o5260]:Dropdown({Name = "Mastery Type", Multi = false, Required = true, Options = {"Quest", "Nearest"}, Default = 1, Callback = function(_o5267)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Perception Options.lua"] = function(...)
  local _o5268 = "Perception Options"
  Sections[_o5268]:Toggle({Name = "Mob Perception", KeybindEnabled = true, Default = false, Callback = function(_o5269)
    if not _o5269 then
      if Maid.MobESP ~= nil then
        Maid.MobESP.Disable()
      end
      Maid.MobESP = nil
      return
    end
    Maid.MobESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.Enemies, "Mobs", {ShowBoxes = true, ShowName = true, ShowHealth = true, ShowDistance = true, ShowHealthbar = true, ShowSkeletons = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Mob_Color"].Color}, {GetPosition = function(_o5270)
      return _o5270:FindFirstChild("HumanoidRootPart") and _o5270:FindFirstChild("HumanoidRootPart").Position or nil
    end})
  end}, "WriteHere")
  Sections[_o5268]:ColorPicker({Name = "Mob Color", Default = Color3.fromRGB(0, 255, 0), Callback = function(_o5271)
  end}, "WriteHere")
  Sections[_o5268]:Divider()
  Sections[_o5268]:Toggle({Name = "NPC Perception", KeybindEnabled = true, Default = false, Callback = function(_o5272)
    if not _o5272 then
      if Maid.NPCsESP ~= nil then
        Maid.NPCsESP.Disable()
      end
      Maid.NPCsESP = nil
      return
    end
    Maid.NPCsESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.NPCs, "NPCs", {ShowBoxes = true, ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["NPC_Color"].Color}, {GetPosition = function(_o5273)
      return _o5273:FindFirstChild("HumanoidRootPart") and _o5273:FindFirstChild("HumanoidRootPart").Position or nil
    end})
  end}, "WriteHere")
  Sections[_o5268]:ColorPicker({Name = "NPC Color", Default = Color3.fromRGB(255, 255, 0), Callback = function(_o5274)
  end}, "WriteHere")
  Sections[_o5268]:Divider()
  Sections[_o5268]:Toggle({Name = "Area Perception", KeybindEnabled = true, Default = false, Callback = function(_o5275)
    if not _o5275 then
      if Maid.AreaESP ~= nil then
        Maid.AreaESP.Disable()
      end
      Maid.AreaESP = nil
      return
    end
    Maid.AreaESP = PerceptionLibrary.AddEntityFolder(BloxFruitsMemory:ReturnIslandLocations(), "Areas", {ShowBoxes = true, ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Area_Color"].Color})
  end}, "WriteHere")
  Sections[_o5268]:ColorPicker({Name = "Area Color", Default = Color3.fromRGB(0, 0, 255), Callback = function(_o5276)
  end}, "WriteHere")
  Sections[_o5268]:Divider()
  Sections[_o5268]:Toggle({Name = "Chest Perception", KeybindEnabled = true, Default = false, Callback = function(_o5277)
    if not _o5277 then
      if Maid.ChestESP ~= nil then
        Maid.ChestESP.Disable()
      end
      Maid.ChestESP = nil
      return
    end
    Maid.ChestESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.Map, "Chests", {ShowName = true, ChosenName = "Chest", ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Chest_Color"].Color}, {ConfirmTarget = function(_o5278)
      if _o5278:IsA("BasePart") and string.find(_o5278.Name, "Chest") then
        return true
      end
      return false
    end}, true)
  end}, "WriteHere")
  Sections[_o5268]:ColorPicker({Name = "Chest Color", Default = Color3.fromRGB(255, 255, 0), Callback = function(_o5279)
  end}, "WriteHere")
  Sections[_o5268]:Divider()
  Sections[_o5268]:Toggle({Name = "Fruit Perception", KeybindEnabled = true, Default = false, Callback = function(_o5280)
    if not _o5280 then
      if Maid.FruitESP ~= nil then
        Maid.FruitESP.Disable()
      end
      Maid.FruitESP = nil
      return
    end
    Maid.FruitESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "Fruits", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Fruit_Color"].Color}, {ConfirmTarget = function(_o5281)
      if _o5281:IsA("Tool") and (string.find(_o5281.Name, "Fruit") or _o5281:FindFirstChild("EatRemote")) then
        return true
      end
      return false
    end, GetPosition = function(_o5282)
        local _o5283 = _o5282:IsA("Model") and _o5282.PrimaryPart or _o5282:FindFirstChildWhichIsA("BasePart")
        local _o5284 = _o5283 and _o5283.Position
        return _o5284
      end}, true)
  end}, "WriteHere")
  Sections[_o5268]:ColorPicker({Name = "Fruit Color", Default = Color3.fromRGB(255, 0, 255), Callback = function(_o5285)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Player Features.lua"] = function(...)
  local _o5286 = "Player Features"
  Sections[_o5286]:Toggle({Name = "Walk On Water", KeybindEnabled = true, Default = false, Callback = function(_o5287)
    if not _o5287 then
      Utility:KillMaidInstance("WaterWalk")
      Services.Workspace.Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
      return
    end
    Maid.WaterWalk = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Walk_On_Water"].State do
        task.wait()
        Services.Workspace.Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
      end
    end)
  end}, "WriteHere")
  Sections[_o5286]:Divider()
  Sections[_o5286]:Toggle({Name = "Infinite Energy", KeybindEnabled = true, Default = false, Callback = function(_o5288)
    if not _o5288 then
      Utility:KillMaidInstance("Energy")
      return
    end
    Maid.Energy = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Infinite_Energy"].State do
        task.wait()
        local _o5289, _o5290 = Utility:GetPlayer(), Utility:GetCharacter()
        local _o5291 = _o5289.PlayerGui.Main.Energy.TextLabel.Text
        local _o5292 = _o5290.Energy:GetAttribute("MaxValue") or string.match(_o5291, "/(%d+)")
        _o5290.Energy.Value = _o5292
      end
    end)
  end}, "WriteHere")
  Sections[_o5286]:Toggle({Name = "Infinite Adrenaline", KeybindEnabled = true, Default = false, Callback = function(_o5293)
    if not _o5293 then
      Utility:KillMaidInstance("Adrenaline")
      Utility:GetPlayer()
      local _o5294 = Utility:GetCharacter()
      local _o5295 = _o5294 and _o5294:FindFirstChild("HumanoidRootPart")
      local _o5296 = _o5295:FindFirstChild("Agility")
      if _o5296 then
        _o5296:Destroy()
      end
      return
    end
    Maid.Adrenaline = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Infinite_Adrenaline"].State do
        local _o5297 = false
        repeat
          task.wait()
          Utility:GetPlayer()
          local _o5298 = Utility:GetCharacter()
          local _o5299 = _o5298 and _o5298:FindFirstChild("HumanoidRootPart")
          if not _o5299 then
            _o5297 = true
            break
          end
          if not _o5299:FindFirstChild("Agility") then
            local _o5300 = Instance.new("ParticleEmitter")
            _o5300.Name = "Agility"
            _o5300.Parent = _o5299
            _o5300.Acceleration = Vector3.new(0, 0, 0)
            _o5300.Archivable = true
            _o5300.Drag = 20
            _o5300.EmissionDirection = Enum.NormalId.Top
            _o5300.Enabled = true
            _o5300.Lifetime = NumberRange.new(0.20000000000000001, 0.20000000000000001)
            _o5300.LightInfluence = 0
            _o5300.LockedToPart = true
            _o5300.Rate = 500
            _o5300.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 4)})
            _o5300.RotSpeed = NumberRange.new(999, 9999)
            _o5300.Rotation = NumberRange.new(0, 0)
            _o5300.Speed = NumberRange.new(30, 30)
            _o5300.SpreadAngle = Vector2.new(360, 360)
            _o5300.Texture = ""
            _o5300.VelocityInheritance = 0
            _o5300.ZOffset = 2
            _o5300.Transparency = NumberSequence.new(0)
            _o5300.Color = ColorSequence.new(Color3.fromRGB(80, 245, 245), Color3.fromRGB(80, 245, 245))
          end
          _o5297 = true
        until true
        if not _o5297 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5286]:Divider()
  Sections[_o5286]:Toggle({Name = "Auto Buso", KeybindEnabled = true, Default = false, Callback = function(_o5301)
    if not _o5301 then
      Utility:KillMaidInstance("AutoBuso")
      return
    end
    Maid.AutoBuso = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Buso"].State do
        local _o5302 = false
        repeat
          task.wait()
          local _o5303 = Utility:GetCharacter()
          if not _o5303 then
            _o5302 = true
            break
          end
          BloxFruitsUtility:ApplyBuso(3)
          _o5302 = true
        until true
        if not _o5302 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5286]:Toggle({Name = "Auto Observation", KeybindEnabled = true, Default = false, Callback = function(_o5304)
    if not _o5304 then
      Utility:KillMaidInstance("AutoObservation")
      return
    end
    Maid.AutoObservation = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Observation"].State do
        task.wait()
        local _o5305 = BloxFruitsUtility.Global.OM
        if _o5305 and not _o5305.active and tick() - (Maid.LastObservation or 0) > 3 then
          Maid.LastObservation = tick()
          _o5305:setActive(true)
          Services.ReplicatedStorage.Remotes.CommE:FireServer("Ken", true)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5286]:Toggle({Name = "Hide Observation", KeybindEnabled = true, Default = false, Callback = function(_o5306)
    local _o5307 = BloxFruitsUtility.ObservationManager
    if not _o5306 then
      if Maid.HideObservationOriginal then
        _o5307.activate = Maid.HideObservationOriginal
        Maid.HideObservationOriginal = nil
      end
      return
    end
    Maid.HideObservationOriginal = _o5307.activate
    _o5307.activate = newcclosure(function()
    end)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Purchase Addons.lua"] = function(...)
  local _o5308 = "Purchase Addons"
  Sections[_o5308]:Button({Name = "Buy Geppo", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
  end})
  Sections[_o5308]:Button({Name = "Buy Buso Haki", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
  end})
  Sections[_o5308]:Button({Name = "Buy Observation Haki", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
  end})
  Sections[_o5308]:Button({Name = "Buy Flash Step", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
  end})
end
_o4954["Games/Blox Fruits/Features/Purchase Fighting Styles.lua"] = function(...)
  local _o5309 = "Purchase Fighting Styles"
  Sections[_o5309]:Label({Text = "Warning: Make sure you have all the right conditions to buy the fighting style."})
  Sections[_o5309]:Divider()
  Sections[_o5309]:Button({Name = "Buy Dark Step", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyBlackLeg")
  end})
  Sections[_o5309]:Button({Name = "Buy Electric", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyElectro")
  end})
  Sections[_o5309]:Button({Name = "Buy Water Kung Fu", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
  end})
  Sections[_o5309]:Divider()
  Sections[_o5309]:Button({Name = "Buy Dragon Breath", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "1")
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
  end})
  Sections[_o5309]:Button({Name = "Buy Death Step", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyDeathStep")
  end})
  Sections[_o5309]:Button({Name = "Buy Sharkman Karate", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySharkmanKarate", true)
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
  end})
  Sections[_o5309]:Button({Name = "Buy Super Human", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySuperhuman")
  end})
  Sections[_o5309]:Divider()
  Sections[_o5309]:Button({Name = "Buy Electric Claw", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyElectricClaw")
  end})
  Sections[_o5309]:Button({Name = "Buy God Human", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyGodhuman")
  end})
  Sections[_o5309]:Button({Name = "Buy Dragon Talon", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyDragonTalon")
  end})
  Sections[_o5309]:Button({Name = "Buy Sanguine Art", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySanguineArt")
  end})
end
_o4954["Games/Blox Fruits/Features/Purchase Weapons.lua"] = function(...)
  local _o5310 = "Purchase Weapons"
  Sections[_o5310]:Button({Name = "Buy Cutlass", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Cutlass")
  end})
  Sections[_o5310]:Button({Name = "Buy Katana", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Katana")
  end})
  Sections[_o5310]:Button({Name = "Buy Iron Mace", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Iron Mace")
  end})
  Sections[_o5310]:Button({Name = "Buy Duel Katana", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Duel Katana")
  end})
  Sections[_o5310]:Button({Name = "Buy Triple Katana", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Triple Katana")
  end})
  Sections[_o5310]:Button({Name = "Buy Pipe", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Pipe")
  end})
  Sections[_o5310]:Button({Name = "Buy Dual-Headed Blade", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Dual-Headed Blade")
  end})
  Sections[_o5310]:Button({Name = "Buy Bisento", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
  end})
  Sections[_o5310]:Button({Name = "Buy Soul Cane", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Soul Cane")
  end})
  Sections[_o5310]:Button({Name = "Buy Pole V2", KeybindEnabled = true, Callback = function()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("ThunderGodTalk")
  end})
end
_o4954["Games/Blox Fruits/Features/Sea Beast Farming.lua"] = function(...)
  local _o5311 = "Sea Beast Farming"
  Sections[_o5311]:Toggle({Name = "Auto Kill Terrorshark", KeybindEnabled = true, Default = false, Callback = function(_o5312)
  end}, "WriteHere")
  Sections[_o5311]:Toggle({Name = "Auto Kill Entities", KeybindEnabled = true, Default = false, Callback = function(_o5313)
  end}, "WriteHere")
  Sections[_o5311]:Divider()
  Sections[_o5311]:Toggle({Name = "Auto Ghost Ships", KeybindEnabled = true, Default = false, Callback = function(_o5314)
  end}, "WriteHere")
  Sections[_o5311]:Toggle({Name = "Auto Sea Beasts", KeybindEnabled = true, Default = false, Callback = function(_o5315)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Sea One Quests.lua"] = function(...)
  local _o5316, _o5317 = "Sea One Quests", Utility:LoadAddon("CombatAddon")
  Sections[_o5316]:Label({Text = "Warning: In order to use these features in this section, you must be in the mentioned Sea."})
  Sections[_o5316]:Divider()
  Sections[_o5316]:Toggle({Name = "Auto Second Sea", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("First Sea"), KeybindEnabled = true, Default = false, Callback = function(_o5318)
  end}, "WriteHere")
  Sections[_o5316]:SubLabel({Name = "Notice: Must be level 700+ to use this feature."})
  Sections[_o5316]:Divider()
  Sections[_o5316]:Toggle({Name = "Auto Saber Quest", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("First Sea"), KeybindEnabled = true, Default = false, Callback = function(_o5319)
    if not _o5319 then
      Utility:KillMaidInstance("SaberFarm")
      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
      BloxFruitsUtility:StopTween()
      BloxFruitsUtility:NoclipPlayer(false)
      BloxFruitsUtility:DestroyBodyClip()
      return
    end
    _o5317.Teleport(CFrame.new(-1477.71533, 54.894405399999997, -76.901290900000006, 0.87291437400000005, -8.5713750800000002e-008, 0.48787340499999998, 6.9317820799999995e-008, 1, 5.16634699e-008, -0.48787340499999998, -1.12794645e-008, 0.87291437400000005))
    local _o5320, _o5321 = workspace.Map.Jungle.QuestPlates, Utility:GetCharacter().HumanoidRootPart
    for _o5322 = 1, 5 do
      local _o5323 = _o5320:FindFirstChild("Plate" .. _o5322)
      if _o5323 and _o5323.Button:FindFirstChild("TouchInterest") then
        firetouchinterest(_o5321, _o5323.Button, 0)
      end
    end
    task.wait(0.5)
    if workspace.Map.Jungle.Torch:FindFirstChild("TouchInterest") then
      firetouchinterest(Utility:GetCharacter().HumanoidRootPart, workspace.Map.Jungle.Torch, 0)
    end
    task.wait(0.10000000000000001)
    if Utility:GetPlayer().Backpack:FindFirstChild("Torch") then
      Utility:GetPlayer().Backpack.Torch.Parent = Utility:GetPlayer().Character
    end
    _o5317.Teleport(CFrame.new(1113.9050299999999, 4.9628243400000001, 4350.8374000000003, -0.60969477900000002, -6.0922275200000003e-008, 0.792636275, -1.3995358600000001e-008, 1, 6.6095104500000006e-008, -0.792636275, 2.92046121e-008, -0.60969477900000002))
    if workspace.Map.Desert.Cup:FindFirstChild("TouchInterest") then
      firetouchinterest(Utility:GetCharacter().HumanoidRootPart, workspace.Map.Desert.Cup, 0)
    end
    task.wait(0.10000000000000001)
    if Utility:GetPlayer().Backpack:FindFirstChild("Cup") then
      Utility:GetPlayer().Backpack.Cup.Parent = Utility:GetPlayer().Character
    end
    _o5317.Teleport(CFrame.new(1398.4176, 37.389392899999997, -1320.9487300000001, -0.33859530100000002, 4.4944638199999997e-008, 0.94093209499999997, 3.6235555000000001e-008, 1, -3.4726682000000002e-008, -0.94093209499999997, 2.2336905700000001e-008, -0.33859530100000002))
    task.wait(0.10000000000000001)
    _o5317.Teleport(CFrame.new(1455.83044, 88.293327300000001, -1389.1252400000001, 0.35384047000000002, -9.6021750600000001e-008, -0.93530577400000003, -7.8472250899999998e-009, 1, -1.05632211e-007, 0.93530577400000003, 4.4716504300000002e-008, 0.35384047000000002))
    Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack({[1] = "ProQuestProgress", [2] = "SickMan"}))
    _o5317.Teleport(CFrame.new(-909.03942900000004, 13.7933369, 4076.6455099999998, -0.028391554999999999, -8.0134562100000004e-008, -0.99959689399999996, 6.6654891400000005e-008, 1, -8.2060076100000001e-008, 0.99959689399999996, -6.8957838600000006e-008, -0.028391554999999999))
    Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack({[1] = "ProQuestProgress", [2] = "RichSon"}))
    local _o5324 = BloxFruitsMemory:ReturnLocationOfBoss("Mob Leader")
    _o5317.Teleport(_o5324.MonsterSpawnRadius)
    BloxFruitsUtility:CreateBodyClip()
    _o5317.FarmNamedEnemy("Auto_Saber_Quest", _o5324.MobName)
    _o5317.Teleport(CFrame.new(-909.03942900000004, 13.7933369, 4076.6455099999998, -0.028391554999999999, -8.0134562100000004e-008, -0.99959689399999996, 6.6654891400000005e-008, 1, -8.2060076100000001e-008, 0.99959689399999996, -6.8957838600000006e-008, -0.028391554999999999))
    Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack({[1] = "ProQuestProgress", [2] = "RichSon"}))
    Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack({[1] = "ProQuestProgress"}))
    if Utility:GetPlayer().Backpack:FindFirstChild("Relic") then
      Utility:GetPlayer().Backpack.Relic.Parent = Utility:GetPlayer().Character
    end
    _o5317.Teleport(CFrame.new(-1405.74414, 29.8933258, 5.9276013399999998, 0.88477522099999995, 8.3474446899999995e-008, 0.46601808099999997, -4.5564853199999998e-008, 1, -9.2613994699999995e-008, -0.46601808099999997, 6.0708522699999996e-008, 0.88477522099999995))
    local _o5325 = BloxFruitsMemory:ReturnLocationOfBoss("Saber Expert")
    _o5317.Teleport(_o5325.MonsterSpawnRadius)
    BloxFruitsUtility:CreateBodyClip()
    _o5317.FarmNamedEnemy("Auto_Saber_Quest", _o5325.MobName)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Sea Three Quests.lua"] = function(...)
  local _o5326 = "Sea Three Quests"
  Sections[_o5326]:Label({Text = "Warning: In order to use these features in this section, you must be in the mentioned Sea."})
  Sections[_o5326]:Divider()
  Sections[_o5326]:Toggle({Name = "Auto Farm Elite Hunter's", KeybindEnabled = true, Default = false, Callback = function(_o5327)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Cavander", KeybindEnabled = true, Default = false, Callback = function(_o5328)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Twin Hooks", KeybindEnabled = true, Default = false, Callback = function(_o5329)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Soul Reaper", KeybindEnabled = true, Default = false, Callback = function(_o5330)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Buddy Sword", KeybindEnabled = true, Default = false, Callback = function(_o5331)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Kill Rip Boss", KeybindEnabled = true, Default = false, Callback = function(_o5332)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Yama", KeybindEnabled = true, Default = false, Callback = function(_o5333)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Tushita", KeybindEnabled = true, Default = false, Callback = function(_o5334)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Holy Torch", KeybindEnabled = true, Default = false, Callback = function(_o5335)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Musketeer Hat", KeybindEnabled = true, Default = false, Callback = function(_o5336)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Rainbow Haki", KeybindEnabled = true, Default = false, Callback = function(_o5337)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Observation Haki V2", KeybindEnabled = true, Default = false, Callback = function(_o5338)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Collect Azure Ember", KeybindEnabled = true, Default = false, Callback = function(_o5339)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Pray Kitsune Statue", KeybindEnabled = true, Default = false, Callback = function(_o5340)
  end}, "WriteHere")
  Sections[_o5326]:Toggle({Name = "Auto Haki Color Dealer", KeybindEnabled = true, Default = false, Callback = function(_o5341)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Sea Two Quests.lua"] = function(...)
  local _o5342, _o5343 = "Sea Two Quests", Utility:LoadAddon("CombatAddon")
  Sections[_o5342]:Label({Text = "Warning: In order to use these features in this section, you must be in the mentioned Sea."})
  Sections[_o5342]:Divider()
  Sections[_o5342]:Toggle({Name = "Auto Third Sea", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("Second Sea"), KeybindEnabled = true, Default = false, Callback = function(_o5344)
    if not _o5344 then
      Utility:KillMaidInstance("SwanPirate50Kill")
      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
      BloxFruitsUtility:StopTween()
      BloxFruitsUtility:NoclipPlayer(false)
      BloxFruitsUtility:DestroyBodyClip()
      return
    end
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
    _o5343.Teleport(CFrame.new(-459.08999999999997, 73.060000000000002, 300.36000000000001))
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", "BartiloQuest", 1)
    local _o5345 = BloxFruitsMemory:ReturnLocationOfMobs("Swan Pirate")
    if BloxFruitsUtility:IsTrackedQuestFor(_o5345.MobName) then
      _o5343.Teleport(_o5345.MonsterSpawnRadius)
    end
    Maid.SwanPirate50Kill = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Third_Sea"].State do
        task.wait()
        if not BloxFruitsUtility:GetTrackedQuestName() then
          break
        end
        if not BloxFruitsUtility:IsTrackedQuestFor(_o5345.MobName) and tick() - (Maid.LastAbandon or 0) > 5 then
          NonomyLibrary:ReturnFeatures()["Auto_Third_Sea"]:Toggle()
          NonomyLibrary:ReturnFeatures()["Auto_Third_Sea"]:Toggle()
          break
        end
        BloxFruitsUtility:CreateBodyClip()
        local _o5346 = _o5343.FarmNamedEnemy("Auto_Third_Sea", _o5345.MobName, function()
          return not BloxFruitsUtility:IsTrackedQuestFor(_o5345.MobName)
        end)
        if not _o5346 then
          _o5343.WalkTowardSpawn("Auto_Third_Sea", _o5345.MobName, _o5345.MonsterSpawnRadius)
        end
      end
    end)
    repeat
      task.wait()
    until not BloxFruitsUtility:IsTrackedQuestFor(_o5345.MobName)
    Utility:KillMaidInstance("SwanPirate50Kill")
    _o5343.Teleport(CFrame.new(-459.08999999999997, 73.060000000000002, 300.36000000000001))
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
    local _o5347 = BloxFruitsMemory:ReturnLocationOfBoss("Jeremy")
    _o5343.Teleport(_o5347.MonsterSpawnRadius)
    BloxFruitsUtility:CreateBodyClip()
    for _o5348, _o5349 in pairs(Services.Workspace.Enemies:GetChildren()) do
      if _o5349.Name == _o5347.MobName and _o5349:FindFirstChild("Humanoid") and _o5349.Humanoid.Health > 0 then
        AutoFarmLibrary.FightUntilDead(_o5349, _o5343.FightOptions, _o5343.BuildFightMethods(function()
          return not NonomyLibrary:ReturnFeatures()["Auto_Third_Sea"].State
        end))
        break
      end
    end
    _o5343.Teleport(CFrame.new(-459.08999999999997, 73.060000000000002, 300.36000000000001))
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
    _o5343.Teleport(CFrame.new(-1836.6900000000001, 10.470000000000001, 1717.7))
    local _o5350, _o5351 = Services.Workspace.Map.Dressrosa:FindFirstChild("BartiloPlates"), Utility:GetCharacter().HumanoidRootPart
    for _o5352 = 1, 8 do
      local _o5353 = _o5350:FindFirstChild("Plate" .. _o5352)
      if _o5353 and _o5353:FindFirstChild("TouchInterest") then
        firetouchinterest(_o5351, _o5353.Parent, 0)
      end
    end
    _o5343.Teleport(CFrame.new(-335.87099999999998, 331.90199999999999, 642.72799999999995))
    local _o5354 = Services.ReplicatedStorage.Remotes.CommF_
    _o5354:InvokeServer("TalkTrevor", "1")
    _o5354:InvokeServer("TalkTrevor", "2")
    task.wait(0.5)
    _o5354:InvokeServer("TalkTrevor", "1")
    _o5354:InvokeServer("TalkTrevor", "3")
    local _o5355 = BloxFruitsMemory:ReturnLocationOfBoss("Don Swan")
    _o5343.Teleport(_o5355.MonsterSpawnRadius)
    local _o5356 = Utility:GetCharacter()
    local _o5357 = _o5356 and _o5356:FindFirstChild("HumanoidRootPart")
    if not _o5357 then
      return
    end
    BloxFruitsUtility:CreateBodyClip()
    task.spawn(function()
      repeat
        task.wait(1)
      until Services.Workspace.Enemies:FindFirstChild(_o5355.MobName) or not NonomyLibrary:ReturnFeatures()["Auto_Third_Sea"].State
      if not NonomyLibrary:ReturnFeatures()["Auto_Third_Sea"].State then
        return
      end
      local _o5358 = Services.Workspace.Enemies:FindFirstChild(_o5355.MobName)
      if not _o5358 then
        return
      end
      AutoFarmLibrary.FightUntilDead(_o5358, _o5343.FightOptions, _o5343.BuildFightMethods(function()
        return not NonomyLibrary:ReturnFeatures()["Auto_Third_Sea"].State
      end))
      _o5343.Teleport(CFrame.new(-1926.992, 12.861000000000001, 1737.2670000000001))
      _o5354:InvokeServer("ZQuestProgress", "Check")
      _o5354:InvokeServer("ZQuestProgress", "Begin")
      task.wait(0.5)
      local _o5359 = BloxFruitsMemory:ReturnLocationOfBoss("rip_indra")
      _o5343.Teleport(_o5359.MonsterSpawnRadius)
      repeat
        task.wait(1)
      until Services.Workspace.Enemies:FindFirstChild(_o5359.MobName) or not NonomyLibrary:ReturnFeatures()["Auto_Third_Sea"].State
      local _o5360 = Services.Workspace.Enemies:FindFirstChild(_o5359.MobName)
      if not _o5360 then
        return
      end
      local _o5361 = _o5360:FindFirstChild("Humanoid")
      if not _o5361 then
        return
      end
      local _o5362, _o5363, _o5364, _o5365 = workspace.CurrentCamera, _o5357.Position, _o5361.MaxHealth, false
      AutoFarmLibrary.FightUntilDead(_o5360, _o5343.FightOptions, _o5343.BuildFightMethods(function()
        if _o5361.Health < _o5364 * 0.90000000000000002 then
          _o5365 = true
        end
        local _o5366, _o5367, _o5368, _o5369 = _o5362.CameraSubject ~= _o5356:FindFirstChild("Humanoid"), _o5362.CameraType ~= Enum.CameraType.Custom, (_o5357.Position - _o5363).Magnitude >= 500, _o5365 and _o5361.Health >= _o5364 * 0.90000000000000002
        return not NonomyLibrary:ReturnFeatures()["Auto_Third_Sea"].State or _o5366 or _o5367 or _o5368 or _o5369
      end))
      _o5343.Teleport(CFrame.new(-1906.1986099999999, 6.4957203899999998, -2534.4396999999999, -0.86836618200000004, -5.7575622499999999e-008, -0.49592354900000002, -1.83287607e-008, 1, -8.4003971800000003e-008, 0.49592354900000002, -6.3856539600000006e-008, -0.86836618200000004))
      Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack({[1] = "ZQuestProgress", [2] = "Zou"}))
    end)
  end}, "WriteHere")
  Sections[_o5342]:SubLabel({Name = "Notice: Must be level 1500+ to use this feature."})
  Sections[_o5342]:Divider()
  Sections[_o5342]:Toggle({Name = "Auto Rengoku Sword", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("Second Sea"), KeybindEnabled = true, Default = false, Callback = function(_o5370)
    if not _o5370 then
      Utility:KillMaidInstance("SnowLurkerFarm")
      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
      BloxFruitsUtility:StopTween()
      BloxFruitsUtility:NoclipPlayer(false)
      BloxFruitsUtility:DestroyBodyClip()
      return
    end
    local _o5371 = BloxFruitsMemory:ReturnLocationOfMobs("Snow Lurker")
    _o5343.Teleport(_o5371.MonsterSpawnRadius)
    Maid.SnowLurkerFarm = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Rengoku_Sword"].State do
        task.wait()
        if Utility:GetPlayer().Backpack:FindFirstChild("Hidden Key") then
          NonomyLibrary:ReturnFeatures()["Auto_Rengoku_Sword"]:Toggle()
          break
        end
        BloxFruitsUtility:CreateBodyClip()
        local _o5372 = _o5343.FarmNamedEnemy("Auto_Rengoku_Sword", _o5371.MobName)
        if not _o5372 then
          _o5343.Teleport(_o5371.MonsterSpawnRadius * CFrame.new(0, 40, 0))
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5342]:Divider()
  Sections[_o5342]:Toggle({Name = "Auto Farm Ectoplasm", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("Second Sea"), KeybindEnabled = true, Default = false, Callback = function(_o5373)
    if not _o5373 then
      Utility:KillMaidInstance("EctoplasmFarm")
      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
      BloxFruitsUtility:StopTween()
      BloxFruitsUtility:NoclipPlayer(false)
      BloxFruitsUtility:DestroyBodyClip()
      return
    end
    local _o5374 = BloxFruitsMemory:ReturnLocationOfMobs("Ship Deckhand")
    _o5343.Teleport(_o5374.MonsterSpawnRadius)
    Maid.EctoplasmFarm = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Farm_Ectoplasm"].State do
        task.wait()
        BloxFruitsUtility:CreateBodyClip()
        local _o5375 = _o5343.FarmNamedEnemy("Auto_Farm_Ectoplasm", _o5374.MobName)
        if not _o5375 then
          _o5343.Teleport(_o5374.MonsterSpawnRadius * CFrame.new(0, 40, 0))
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5342]:Toggle({Name = "Auto Buy Legendary Sword's", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("Second Sea"), KeybindEnabled = true, Default = false, Callback = function(_o5376)
  end}, "WriteHere")
  Sections[_o5342]:Divider()
  Sections[_o5342]:Toggle({Name = "Auto Bartilo Quest", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("Second Sea"), KeybindEnabled = true, Default = false, Callback = function(_o5377)
    if not _o5377 then
      Utility:KillMaidInstance("SwanPirate50Kill")
      Utility:KillMaidInstance("ObtainFlower3")
      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
      BloxFruitsUtility:StopTween()
      BloxFruitsUtility:NoclipPlayer(false)
      return
    end
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
    _o5343.Teleport(CFrame.new(-459.08999999999997, 73.060000000000002, 300.36000000000001))
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", "BartiloQuest", 1)
    local _o5378 = BloxFruitsMemory:ReturnLocationOfMobs("Swan Pirate")
    if BloxFruitsUtility:IsTrackedQuestFor(_o5378.MobName) then
      _o5343.Teleport(_o5378.MonsterSpawnRadius)
    end
    Maid.SwanPirate50Kill = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Bartilo_Quest"].State do
        task.wait()
        if not BloxFruitsUtility:GetTrackedQuestName() then
          break
        end
        if not BloxFruitsUtility:IsTrackedQuestFor(_o5378.MobName) and tick() - (Maid.LastAbandon or 0) > 5 then
          NonomyLibrary:ReturnFeatures()["Auto_Bartilo_Quest"]:Toggle()
          NonomyLibrary:ReturnFeatures()["Auto_Bartilo_Quest"]:Toggle()
          break
        end
        BloxFruitsUtility:CreateBodyClip()
        local _o5379 = _o5343.FarmNamedEnemy("Auto_Bartilo_Quest", _o5378.MobName, function()
          return not BloxFruitsUtility:IsTrackedQuestFor(_o5378.MobName)
        end)
        if not _o5379 then
          _o5343.WalkTowardSpawn("Auto_Bartilo_Quest", _o5378.MobName, _o5378.MonsterSpawnRadius)
        end
      end
    end)
    repeat
      task.wait()
    until not BloxFruitsUtility:IsTrackedQuestFor(_o5378.MobName)
    Utility:KillMaidInstance("SwanPirate50Kill")
    _o5343.Teleport(CFrame.new(-459.08999999999997, 73.060000000000002, 300.36000000000001))
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
    local _o5380 = BloxFruitsMemory:ReturnLocationOfBoss("Jeremy")
    _o5343.Teleport(_o5380.MonsterSpawnRadius)
    BloxFruitsUtility:CreateBodyClip()
    for _o5381, _o5382 in pairs(Services.Workspace.Enemies:GetChildren()) do
      if _o5382.Name == _o5380.MobName and _o5382:FindFirstChild("Humanoid") and _o5382.Humanoid.Health > 0 then
        AutoFarmLibrary.FightUntilDead(_o5382, _o5343.FightOptions, _o5343.BuildFightMethods(function()
          return not NonomyLibrary:ReturnFeatures()["Auto_Bartilo_Quest"].State
        end))
        break
      end
    end
    _o5343.Teleport(CFrame.new(-459.08999999999997, 73.060000000000002, 300.36000000000001))
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
    _o5343.Teleport(CFrame.new(-1836.6900000000001, 10.470000000000001, 1717.7))
    local _o5383, _o5384 = Services.Workspace.Map.Dressrosa:FindFirstChild("BartiloPlates"), Utility:GetCharacter().HumanoidRootPart
    for _o5385 = 1, 8 do
      local _o5386 = _o5383:FindFirstChild("Plate" .. _o5385)
      if _o5386 and _o5386:FindFirstChild("TouchInterest") then
        firetouchinterest(_o5384, _o5386.Parent, 0)
      end
    end
  end}, "WriteHere")
  Sections[_o5342]:Toggle({Name = "Auto Race V2", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("Second Sea"), KeybindEnabled = true, Default = false, Callback = function(_o5387)
    if not _o5387 then
      Utility:KillMaidInstance("SwanPirate50Kill")
      Utility:KillMaidInstance("ObtainFlower3")
      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
      BloxFruitsUtility:StopTween()
      BloxFruitsUtility:NoclipPlayer(false)
      return
    end
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
    _o5343.Teleport(CFrame.new(-459.08999999999997, 73.060000000000002, 300.35000000000002))
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", "BartiloQuest", 1)
    local _o5388 = BloxFruitsMemory:ReturnLocationOfMobs("Swan Pirate")
    if BloxFruitsUtility:IsTrackedQuestFor(_o5388.MobName) then
      _o5343.Teleport(_o5388.MonsterSpawnRadius)
    end
    Maid.SwanPirate50Kill = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Race_V2"].State do
        task.wait()
        if not BloxFruitsUtility:GetTrackedQuestName() then
          break
        end
        if not BloxFruitsUtility:IsTrackedQuestFor(_o5388.MobName) and tick() - (Maid.LastAbandon or 0) > 5 then
          NonomyLibrary:ReturnFeatures()["Auto_Race_V2"]:Toggle()
          NonomyLibrary:ReturnFeatures()["Auto_Race_V2"]:Toggle()
          break
        end
        BloxFruitsUtility:CreateBodyClip()
        local _o5389 = _o5343.FarmNamedEnemy("Auto_Race_V2", _o5388.MobName, function()
          return not BloxFruitsUtility:IsTrackedQuestFor(_o5388.MobName)
        end)
        if not _o5389 then
          _o5343.WalkTowardSpawn("Auto_Race_V2", _o5388.MobName, _o5388.MonsterSpawnRadius)
        end
      end
    end)
    repeat
      task.wait()
    until not BloxFruitsUtility:IsTrackedQuestFor(_o5388.MobName)
    Utility:KillMaidInstance("SwanPirate50Kill")
    _o5343.Teleport(CFrame.new(-459.08999999999997, 73.060000000000002, 300.35000000000002))
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
    local _o5390 = BloxFruitsMemory:ReturnLocationOfBoss("Jeremy")
    _o5343.Teleport(_o5390.MonsterSpawnRadius)
    for _o5391, _o5392 in pairs(Services.Workspace.Enemies:GetChildren()) do
      if _o5392.Name == _o5390.MobName and _o5392:FindFirstChild("Humanoid") and _o5392.Humanoid.Health > 0 then
        AutoFarmLibrary.FightUntilDead(_o5392, _o5343.FightOptions, _o5343.BuildFightMethods(function()
          return not NonomyLibrary:ReturnFeatures()["Auto_Race_V2"].State
        end))
        break
      end
    end
    _o5343.Teleport(CFrame.new(-459.08999999999997, 73.060000000000002, 300.35000000000002))
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
    _o5343.Teleport(CFrame.new(-1836.6900000000001, 10.470000000000001, 1717.7))
    local _o5393, _o5394 = Services.Workspace.Map.Dressrosa:FindFirstChild("BartiloPlates"), Utility:GetCharacter().HumanoidRootPart
    for _o5395 = 1, 8 do
      local _o5396 = _o5393:FindFirstChild("Plate" .. _o5395)
      if _o5396 and _o5396:FindFirstChild("TouchInterest") then
        firetouchinterest(_o5394, _o5396.Parent, 0)
      end
    end
    _o5343.Teleport(CFrame.new(-2777.5599999999999, 73.010000000000005, -3569.0100000000002))
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1")
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "2")
    for _o5397 = 1, 2 do
      local _o5398 = Services.Workspace:FindFirstChild("Flower" .. _o5397)
      if _o5398 then
        repeat
          _o5343.Teleport(CFrame.new(_o5398.Position))
          task.wait(0.10000000000000001)
        until Utility:GetPlayer().Backpack:FindFirstChild("Flower " .. _o5397)
      end
    end
    Maid.ObtainFlower3 = task.spawn(function()
      while not Utility:GetPlayer().Backpack:FindFirstChild("Flower 3") do
        task.wait()
        BloxFruitsUtility:CreateBodyClip()
        _o5343.FarmNamedEnemy("Auto_Race_V2", _o5388.MobName)
      end
    end)
    repeat
      task.wait()
    until Utility:GetPlayer().Backpack:FindFirstChild("Flower 3")
    Utility:KillMaidInstance("ObtainFlower3")
    _o5343.Teleport(CFrame.new(-2777.5599999999999, 73.010000000000005, -3569.0100000000002))
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1")
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "3")
  end}, "WriteHere")
  Sections[_o5342]:Toggle({Name = "Auto Race V3", AllowedPlaceId = BloxFruitsMemory:SeaPlaceIds("Second Sea"), KeybindEnabled = true, Default = false, Callback = function(_o5399)
    if not _o5399 then
      BloxFruitsUtility:StopTween()
      BloxFruitsUtility:NoclipPlayer(false)
      return
    end
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
    _o5343.Teleport(CFrame.new(-1990.84656, 125.53479, -70.880462600000001, -0.157899603, -7.1939794599999998e-008, -0.98745518899999996, 1.7048806799999999e-010, 1, -7.2880993699999996e-008, 0.98745518899999996, -1.16762289e-008, -0.157899603))
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Select Weapon.lua"] = function(...)
  local _o5400 = "Select Weapon"
  Sections[_o5400]:Label({Text = "Tip: Select highest damage weapon for best results."})
  Sections[_o5400]:Divider()
  Sections[_o5400]:Dropdown({Name = "Select Weapon", Multi = false, Required = true, Options = {"Melee", "Sword", "Gun", "Fruit"}, Default = 1, Callback = function(_o5401)
  end}, "WriteHere")
  Sections[_o5400]:Dropdown({Name = "Select Skills", Multi = true, Required = false, Options = {"Z", "X", "C", "V", "F"}, Default = {"Z"}, Callback = function(_o5402)
  end}, "WriteHere")
  Sections[_o5400]:Toggle({Name = "Use Skills", KeybindEnabled = true, Default = false, Callback = function(_o5403)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Spectate.lua"] = function(...)
  local _o5404 = "Spectate"
  Sections[_o5404]:Label({Text = "Select a player to spectate from the dropdown menu below."})
  Sections[_o5404]:Divider()
  Sections[_o5404]:Button({Name = "Spectate Selected Player", KeybindEnabled = true, Callback = function()
    local _o5405 = NonomyLibrary:ReturnFeatures()["Spectate_Players"]:GetSelectedPlayers()[1]
    if not _o5405 or not _o5405.Character then
      return
    end
    local _o5406 = _o5405.Character:FindFirstChild("Humanoid")
    if not _o5406 then
      return
    end
    BloxFruitsUtility:StopSpectating()
    local _o5407 = Services.Workspace.CurrentCamera
    _o5407.CameraSubject = _o5406
    Maid.CurrentlySpectating = _o5405
  end})
  Sections[_o5404]:Button({Name = "Stop Spectating", KeybindEnabled = true, Callback = function()
    BloxFruitsUtility:StopSpectating()
  end})
  Sections[_o5404]:Toggle({Name = "Auto-spectate Nearest Player", Default = false, KeybindEnabled = true, Callback = function(_o5408)
    if not _o5408 then
      Utility:KillMaidInstance("AutoSpectate")
      BloxFruitsUtility:StopSpectating()
      return
    end
    Maid.AutoSpectate = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto-spectate_Nearest_Player"].State do
        local _o5409 = false
        repeat
          task.wait()
          local _o5410 = Utility:GetCharacter()
          if not _o5410 or not _o5410:FindFirstChild("HumanoidRootPart") then
            _o5409 = true
            break
          end
          local _o5411, _o5412, _o5413 = _o5410.HumanoidRootPart, nil, math.huge
          for _o5414, _o5415 in pairs(Services.Players:GetPlayers()) do
            local _o5416 = false
            repeat
              if _o5415 == Utility:GetPlayer() then
                _o5416 = true
                break
              end
              if _o5415.Character and _o5415.Character:FindFirstChild("HumanoidRootPart") and _o5415.Character:FindFirstChild("Humanoid") then
                local _o5417 = (_o5415.Character.HumanoidRootPart.Position - _o5411.Position).Magnitude
                if _o5417 < _o5413 then
                  _o5413 = _o5417
                  _o5412 = _o5415
                end
              end
              _o5416 = true
            until true
            if not _o5416 then
              break
            end
          end
          if _o5412 and _o5412 ~= Maid.CurrentlySpectating then
            local _o5418 = Services.Workspace.CurrentCamera
            _o5418.CameraSubject = _o5412.Character.Humanoid
            Maid.CurrentlySpectating = _o5412
          end
          _o5409 = true
        until true
        if not _o5409 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5404]:Divider()
  Sections[_o5404]:PlayerDropdown({Name = "Spectate Players", Multi = false, IncludeSelf = false, Required = false, Search = true, Callback = function(_o5419)
  end}, "WriteHere")
  Maid.Spectate_Player_Removing = Services.Players.PlayerRemoving:Connect(function(_o5420)
    if Maid.CurrentlySpectating and Maid.CurrentlySpectating == _o5420 then
      BloxFruitsUtility:StopSpectating()
    end
  end)
  Maid.Spectate_Cleanup = function()
    BloxFruitsUtility:StopSpectating()
  end
end
_o4954["Games/Blox Fruits/Features/Teleport Method.lua"] = function(...)
  local _o5421 = "Teleport Method"
  Sections[_o5421]:Label({Text = "Warning: Bypass Teleport will reset your character, Please don't have any valuable items in your inventory while this is in use."})
  Sections[_o5421]:Divider()
  Sections[_o5421]:Toggle({Name = "Bypass Teleport", KeybindEnabled = true, Default = false, Callback = function(_o5422)
  end}, "WriteHere")
  Sections[_o5421]:Slider({Name = "Teleport Speed", Default = 145, Minimum = 1, Maximum = 350, DisplayMethod = "Round", Callback = function(_o5423)
  end}, "WriteHere")
end
_o4954["Games/Blox Fruits/Features/Teleport To Players.lua"] = function(...)
  local _o5424, _o5425 = "Teleport To Players", Utility:LoadAddon("CombatAddon")
  Sections[_o5424]:Button({Name = "Teleport", KeybindEnabled = true, Callback = function()
    local _o5426 = NonomyLibrary:ReturnFeatures()["Players"]:GetSelectedPlayers()
    if #_o5426 == 0 then
      return
    end
    local _o5427 = _o5426[1]
    if not _o5427 or not _o5427.Character then
      return
    end
    local _o5428 = _o5427.Character:FindFirstChild("HumanoidRootPart")
    if not _o5428 then
      return
    end
    _o5425.Teleport(_o5428.CFrame)
  end})
  Sections[_o5424]:Button({Name = "Cancel Teleport", KeybindEnabled = true, Callback = function()
    BloxFruitsUtility:StopTween()
  end})
  Sections[_o5424]:Toggle({Name = "Loop Teleport", Default = false, KeybindEnabled = true, Callback = function(_o5429)
    if not _o5429 then
      Utility:KillMaidInstance("LoopTeleport")
      BloxFruitsUtility:StopTween()
      return
    end
    Maid.LoopTeleport = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["LoopTeleport"].State do
        local _o5430 = NonomyLibrary:ReturnFeatures()["Players"]:GetSelectedPlayers()
        local _o5431 = _o5430[1]
        local _o5432 = _o5431 and _o5431.Character and _o5431.Character:FindFirstChild("HumanoidRootPart")
        if _o5432 then
          _o5425.Teleport(_o5432.CFrame)
        end
        local _o5433 = NonomyLibrary:ReturnFeatures()["TeleportDelay"]:GetValue()
        task.wait(_o5433 > 0 and _o5433 or 0.050000000000000003)
      end
    end)
  end}, "LoopTeleport")
  Sections[_o5424]:Slider({Name = "Teleport Delay", Default = 0, Minimum = 0, Maximum = 60, DisplayMethod = "Round", Callback = function(_o5434)
  end}, "TeleportDelay")
  Sections[_o5424]:PlayerDropdown({Name = "Players", Multi = false, Required = false, IncludeSelf = false, Search = true, Callback = function(_o5435)
  end}, "Players")
end
_o4954["Games/Blox Fruits/Library/BloxFruitsMemory.lua"] = function(...)
  local _o5436 = {}
  _o5436.Fruits = {"Rocket", "Spin", "Blade", "Spring", "Bomb", "Smoke", "Spike", "Flame", "Falcon", "Ice", "Sand", "Dark", "Diamond", "Light", "Rubber", "Barrier", "Ghost", "Magma", "Quake", "Buddha", "Love", "Creation", "Spider", "Sound", "Phoenix", "Portal", "Rumble", "Pain", "Blizzard", "Gravity", "Mammoth", "T-Rex", "Dough", "Shadow", "Venom", "Control", "Gas", "Spirit", "Leopard", "Yeti", "Kitsune", "Dragon"}
  _o5436.ListOfIslands = {["First Sea"] = {"Wind Mill", "Marine", "Middle Town", "Jungle", "Pirate Village", "Desert", "Snow Island", "MarineFord", "Colosseum", "Sky Island 1", "Sky Island 2", "Sky Island 3", "Prison", "Magma Village", "Under Water Island", "Fountain City", "Shank Room", "Mob Island"}, ["Second Sea"] = {"The Cafe", "Frist Spot", "Dark Area", "Flamingo Mansion", "Flamingo Room", "Green Zone", "Factory", "Colossuim", "Zombie Island", "Two Snow Mountain", "Hot & Cold", "Punk Hazard", "Cursed Ship", "Ice Castle", "Forgotten Island", "Ussop Island", "Mini Sky Island"}, ["Third Sea"] = {"Mansion", "Port Town", "Great Tree", "Castle On The Sea", "Mini Sky", "Hydra Island", "Floating Turtle", "Haunted Castle", "Ice Cream Island", "Peanut Island", "Cake Island", "Room Enma / Yama & Secret Temple", "Room Tushita", "Tiki Outpost", "Dragon Gojo"}, ListOfIslandPositions = {["First Sea"] = {["Wind Mill"] = CFrame.new(979.79895019531, 16.516613006591999, 1429.0466308594), ["Marine"] = CFrame.new(-2566.4296875, 6.8556680679320996, 2045.2561035156), ["Middle Town"] = CFrame.new(-690.33081054688, 15.09425163269, 1582.2380371094), ["Jungle"] = CFrame.new(-1612.7957763672, 36.852081298827997, 149.12843322754), ["Pirate Village"] = CFrame.new(-1181.3093261719, 4.7514905929565003, 3803.5456542969), ["Desert"] = CFrame.new(944.15789794922, 20.919729232788001, 4373.3002929688), ["Snow Island"] = CFrame.new(1347.8067626953, 104.66806030273, -1319.7370605469), ["MarineFord"] = CFrame.new(-4914.8212890625, 50.963626861572003, 4281.0278320313), ["Colosseum"] = CFrame.new(-1427.6203613281, 7.2881078720093004, -2792.7722167969), ["Sky Island 1"] = CFrame.new(-4869.1025390625, 733.46051025391, -2667.0180664063), ["Sky Island 2"] = Vector3.new(-4607.8227500000003, 872.54247999999995, -1667.5568800000001), ["Sky Island 3"] = Vector3.new(-7894.6176757813, 5547.1416015625, -380.29119873047), ["Prison"] = CFrame.new(4875.330078125, 5.6519818305968998, 734.85021972656), ["Magma Village"] = CFrame.new(-5247.7163085938, 12.883934020996, 8504.96875), ["Under Water Island"] = Vector3.new(61163.8515625, 11.6796875, 1819.7841796875), ["Fountain City"] = CFrame.new(5127.1284179688, 59.501365661621001, 4105.4458007813), ["Shank Room"] = CFrame.new(-1442.16553, 29.878826100000001, -28.354747799999998), ["Mob Island"] = CFrame.new(-2850.2006799999999, 7.3922476799999997, 5354.9926800000003)}, ["Second Sea"] = {["The Cafe"] = CFrame.new(-380.47927856445, 77.220390319824006, 255.82550048828), ["Frist Spot"] = CFrame.new(-11.311455726624001, 29.276733398438001, 2771.5224609375), ["Dark Area"] = CFrame.new(3780.0302734375, 22.652164459228999, -3498.5859375), ["Flamingo Mansion"] = CFrame.new(-483.73370361328, 332.0383605957, 595.32708740234), ["Flamingo Room"] = CFrame.new(2284.4140625, 15.152037620544, 875.72534179688), ["Green Zone"] = CFrame.new(-2448.5300292969, 73.016105651855, -3210.6306152344), ["Factory"] = CFrame.new(424.12698364258, 211.16171264648, -427.54049682617), ["Colossuim"] = CFrame.new(-1503.6224365234, 219.7956237793, 1369.3101806641), ["Zombie Island"] = CFrame.new(-5622.033203125, 492.19604492188, -781.78552246094), ["Two Snow Mountain"] = CFrame.new(753.14288330078, 408.23559570313, -5274.6147460938), ["Hot & Cold"] = CFrame.new(-6014.5205078125, 15.984769821166992, -5102.9755859375), ["Punk Hazard"] = CFrame.new(-6127.654296875, 15.951762199401999, -5040.2861328125), ["Cursed Ship"] = CFrame.new(923.40197753906, 125.05712890625, 32885.875), ["Ice Castle"] = CFrame.new(6148.4116210938, 294.38687133789, -6741.1166992188), ["Forgotten Island"] = CFrame.new(-3032.7641601563, 317.89672851563, -10075.373046875), ["Ussop Island"] = CFrame.new(4816.8618164063, 8.4599885940552007, 2863.8195800781), ["Mini Sky Island"] = CFrame.new(-288.74060058594, 49326.31640625, -35248.59375)}, ["Third Sea"] = {["Mansion"] = Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375), ["Port Town"] = CFrame.new(-290.7376708984375, 6.7299528121948242, 5343.5537109375), ["Great Tree"] = CFrame.new(2953.328369140625, 2282.010009765625, -7214.51611328125), ["Castle On The Sea"] = Vector3.new(-5080.81787109375, 314.58120727539062, -3003.600830078125), ["Mini Sky"] = CFrame.new(-260.65557861328, 49325.8046875, -35253.5703125), ["Hydra Island"] = Vector3.new(5627.6005859375, 1082.473876953125, -300.69598388671875), ["Floating Turtle"] = CFrame.new(-13274.528320313, 531.82073974609, -7579.22265625), ["Haunted Castle"] = CFrame.new(-9515.3720703125, 164.00624084473, 5786.0610351562), ["Ice Cream Island"] = CFrame.new(-902.56817626953, 79.93204498291, -10988.84765625), ["Peanut Island"] = CFrame.new(-2062.7475585938, 50.473892211913999, -10232.568359375), ["Cake Island"] = CFrame.new(-1884.7747802734375, 19.327526092529297, -11666.8974609375), ["Room Enma / Yama & Secret Temple"] = CFrame.new(5227.9052734375, 8.1197366714477539, 1100.832275390625), ["Room Tushita"] = CFrame.new(5174.83447265625, 141.81944274902344, 911.4637451171875), ["Tiki Outpost"] = CFrame.new(-16899.613300000001, 9.3171129199999996, 492.155396, 0.0020420253299999998, -0.0030117966199999999, 0.99999338400000004, -0.018563007900000001, 0.99982303400000005, 0.0030491908499999999, -0.99982559699999995, -0.01856911, 0.0019857585399999998), ["Dragon Gojo"] = CFrame.new(5785.18115234375, 1359.7843017578125, 908.6729736328125)}}}
  _o5436.BossFarmData = {["First Sea"] = {["The Saw"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-773.64483600000005, 7.7733335500000003, 1603.2027599999999, -0.66080766899999999, -5.1821377400000002e-008, 0.75055527700000002, -2.6738593600000002e-008, 1, 4.5502723400000002e-008, -0.75055527700000002, 9.9997556900000003e-009, -0.66080766899999999)}, ["Yeti"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(1118.3260499999999, 106.268974, -1546.7072800000001, 0.61218625299999996, -4.8474504400000003e-008, 0.79071360800000001, -2.5319412300000001e-008, 1, 8.0907547299999995e-008, -0.79071360800000001, -6.9550892999999994e-008, 0.61218625299999996)}, ["Ice Admiral"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(1268.1061999999999, 87.314163199999996, -1402.4205300000001, 0.66913682200000002, -1.63108052e-008, 0.74313926699999999, 6.30281694e-009, 1, 1.6273339999999999e-008, -0.74313926699999999, -6.2052198899999999e-009, 0.66913682200000002)}, ["Mob Leader"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-2871.28613, 7.6033353799999999, 5408.1992200000004, -0.93610054300000001, 3.6474769899999998e-008, 0.35173258200000002, 6.7506327600000001e-008, 1, 7.5960947799999994e-008, -0.35173258200000002, 9.4851259300000005e-008, -0.93610054300000001)}, ["Vice Admiral"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-5133.2885699999997, 99.6933212, 4445.0268599999999, -0.67247760300000003, 5.0809354899999998e-008, 0.74011749000000004, 5.4074273899999998e-008, 1, -1.9518006799999999e-008, -0.74011749000000004, 2.6895891700000002e-008, -0.67247760300000003)}, ["Warden"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(5301.8789100000004, 3.5723269000000002, 952.78991699999995, 0.58744138499999998, -3.8317917700000001e-008, 0.80926674600000004, 3.1211936100000003e-008, 1, 2.4692395699999999e-008, -0.80926674600000004, 1.07534452e-008, 0.58744138499999998)}, ["Chief Warden"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(5198.1088900000004, 3.5792067099999998, 814.49017300000003, 0.91420418000000003, -1.11662413e-008, 0.405253857, -1.09373239e-008, 1, 5.2226987199999998e-008, -0.405253857, -5.2178524599999998e-008, 0.91420418000000003)}, ["Magma Admiral"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-5548.9516599999997, 18.026475900000001, 8759.2666000000008, -0.038402415799999999, -4.6697021400000001e-008, -0.999262333, -3.7895372199999999e-008, 1, -4.5275147200000001e-008, 0.999262333, 3.6128742700000001e-008, -0.038402415799999999)}, ["Fishman Lord"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(61339.785199999998, 32.4594345, 1030.0310099999999, 0.99966961099999996, -1.10048282e-008, -0.025703929399999999, 1.0213261300000001e-008, 1, -3.0926834400000003e-008, 0.025703929399999999, 3.0654092599999997e-008, 0.99966961099999996)}, ["Wysper"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-8035.1445299999996, 5583.6533200000003, -712.75341800000001, -0.087131552400000006, -1.5485481699999999e-007, -0.99619680600000005, -1.564268e-008, 1, -1.5407782400000001e-007, 0.99619680600000005, 2.1581469900000001e-009, -0.087131552400000006)}, ["Thunder God"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-7782.7539100000004, 5606.9462899999999, -2418.7502399999998, 0.99981504700000001, -2.4434683599999998e-008, -0.019232548799999999, 2.4899618399999999e-008, 1, 2.3934960700000001e-008, 0.019232548799999999, -2.4409416699999999e-008, 0.99981504700000001)}, ["Cyborg"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(6201.5434599999999, 6.9501457200000001, 3984.6374500000002, -0.167088613, -1.19606753e-007, -0.98594188699999996, 6.1846847599999999e-009, 1, -1.2236029099999999e-007, 0.98594188699999996, -2.6542751999999999e-008, -0.167088613)}, ["Chef"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-1137.4762000000001, 97.103523300000006, 4098.4804700000004, -0.96880829300000004, -1.26379529e-008, 0.24781140700000001, -7.7283282000000002e-009, 1, 2.07846931e-008, -0.24781140700000001, 1.82212148e-008, -0.96880829300000004)}, ["Gorilla King"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-1098.3347200000001, 43.421165500000001, -482.34988399999997, 0.61518776399999997, -8.05459877e-009, -0.788380623, 1.01462474e-008, 1, -2.29933605e-009, 0.788380623, -6.5845813200000001e-009, 0.61518776399999997)}, ["Saber Expert"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-1478.8037099999999, 23.8933277, -82.3254242, 0.89845734799999999, 4.9313353400000003e-008, 0.43906083699999998, -5.0435701799999997e-008, 1, -9.1081320299999998e-009, -0.43906083699999998, -1.3961074100000001e-008, 0.89845734799999999)}, ["Swan"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(5311.8666999999996, 7.8285675000000001, 722.52239999999995, 0.98922282500000003, 1.14009566e-007, 0.146417931, -1.1978389100000001e-007, 1, 3.0620498100000001e-008, -0.146417931, -4.7829004799999999e-008, 0.98922282500000003)}}, ["Second Sea"] = {["Jeremy"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(2400.19409, 617.45831299999998, 778.71661400000005, 0.73023635099999995, -2.3719584500000002e-008, -0.68319463700000005, 6.7871397400000004e-008, 1, 3.7826080000000003e-008, 0.68319463700000005, -7.3991351699999999e-008, 0.73023635099999995)}, ["Awakened Ice Admiral"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(6444.1581999999999, 296.60427900000002, -6923.2460899999996, 0.53790438200000001, 1.35482139e-007, -0.84300583600000001, -7.13043704e-008, 1, 1.15215336e-007, 0.84300583600000001, -1.8648367300000001e-009, 0.53790438200000001)}, ["Order"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-6604.2280300000002, 28.188880900000001, -4885.6982399999997, -0.21683599100000001, 1.05024078e-008, 0.97620803099999998, 8.1023557600000003e-008, 1, 7.2386372499999997e-009, -0.97620803099999998, 8.0665444100000006e-008, -0.21683599100000001)}, ["Smoke Admiral"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-5009.0288099999998, 23.772325500000001, -5373.1030300000002, 0.91671192599999995, -3.3518304599999997e-008, 0.39954885800000001, 5.3576645299999998e-008, 1, -3.9034141299999998e-008, -0.39954885800000001, 5.7189549099999998e-008, 0.91671192599999995)}, ["Darkbeard"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(3781.2346200000002, 90.980522199999996, -3501.50488, -0.95220911500000005, -2.43146427e-008, 0.305446893, -2.4414470400000001e-009, 1, 7.1992460000000001e-008, -0.305446893, 6.7806148299999998e-008, -0.95220911500000005)}, ["rip_indra"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-26690.007799999999, 68.760864299999994, 428.96441700000003, -0.900641739, -6.2112928099999999e-009, -0.43456244500000002, -7.9428659200000003e-009, 1, 2.1685810900000001e-009, 0.43456244500000002, 5.4047859499999999e-009, -0.900641739)}, ["Fajita"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-2158.8051799999998, 170.294174, -4243.2714800000003, 0.99563109900000002, 5.8432986400000003e-005, -0.093374341700000002, -3.0933028e-005, 0.99999994000000003, 0.00029596034399999999, 0.093374349199999998, -0.00029177896800000001, 0.99563103900000005)}, ["Diamond"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-1715.51965, 241.16894500000001, -96.180473300000003, 0.44572961300000002, 2.0591379299999999e-008, -0.89516764900000001, 9.1292031699999993e-009, 1, 2.7548511e-008, 0.89516764900000001, -2.0451354399999999e-008, 0.44572961300000002)}, ["Don Swan"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(2298.0266099999999, 51.325435599999999, 653.66980000000001, -0.73178744299999998, 2.3027244099999998e-008, 0.68153291900000001, 8.2190023700000003e-009, 1, -2.4962375300000001e-008, -0.68153291900000001, -1.2665632099999999e-008, -0.73178744299999998)}, ["Tide Keeper"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-3753.3696300000001, 122.60354599999999, -11580.9277, -0.97219896299999997, -2.6741808800000001e-008, 0.23415628099999999, -1.9102362400000001e-008, 1, 3.4893410799999999e-008, -0.23415628099999999, 2.9450399499999999e-008, -0.97219896299999997)}}, ["Third Sea"] = {["Stone"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-1115.93103, 102.47110000000001, 6817.8334999999997, -0.71530967999999995, 2.0270171299999999e-008, 0.69880759699999995, -2.9191882200000001e-009, 1, -3.1994922300000003e-008, -0.69880759699999995, -2.4926228200000001e-008, -0.71530967999999995)}, ["Hydra Leader"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(5806.7705100000003, 1077.9493399999999, -66.4766312, 0.79517483700000002, -6.5291324299999995e-008, 0.60638022400000002, 5.4027580600000001e-008, 1, 3.6824999899999999e-008, -0.60638022400000002, 3.47894247e-009, 0.79517483700000002)}, ["Kilo Admiral"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(3014.1059599999999, 654.87347399999999, -7355.0317400000004, -0.0466078334, 1.1004271300000001e-007, -0.99891328800000001, -7.3671976999999996e-008, 1, 1.1359986000000001e-007, 0.99891328800000001, 7.8886557699999997e-008, -0.0466078334)}, ["Captain Elephant"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-13359.626, 426.87725799999998, -8482.24316, -0.83001089100000003, -4.00919404e-008, -0.55774718499999998, -2.4621934700000001e-008, 1, -3.52408165e-008, 0.55774718499999998, -1.5517446900000001e-008, -0.83001089100000003)}, ["Beautiful Pirate"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(5366.5888699999996, 62.944965400000001, -225.891998, 1, 1.20864563e-008, 5.2876770300000002e-014, -1.20864563e-008, 1, 3.4475881700000001e-008, -5.2460077600000003e-014, -3.4475881700000001e-008, 1)}, ["Longma"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-10145.9521, 365.48098800000002, -9446.0468799999999, 0.015331368, -9.4951445800000001e-008, 0.99988246000000003, -4.0519783099999997e-008, 1, 9.5583906999999998e-008, -0.99988246000000003, -4.1980452900000003e-008, 0.015331368)}, ["Cursed Skeleton Boss"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-2158.8051799999998, 170.294174, -4243.2714800000003, 0.99563109900000002, 5.8432986400000003e-005, -0.093374341700000002, -3.0933028e-005, 0.99999994000000003, 0.00029596034399999999, 0.093374349199999998, -0.00029177896800000001, 0.99563103900000005)}, ["Cake Queen"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-678.64880400000004, 381.35394300000002, -11114.2012, -0.90864181499999996, 0.00149294338, 0.41757378000000001, 0.0083711491899999997, 0.99985784300000002, 0.014640892900000001, -0.41749256800000001, 0.016798898600000001, -0.90852498999999998)}, ["Heaven's Guardian"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-2158.8051799999998, 170.294174, -4243.2714800000003, 0.99563109900000002, 5.8432986400000003e-005, -0.093374341700000002, -3.0933028e-005, 0.99999994000000003, 0.00029596034399999999, 0.093374349199999998, -0.00029177896800000001, 0.99563103900000005)}, ["Hell's Messenger"] = {QuestPosition = CFrame.new(0, 0, 0), MonsterSpawnRadius = CFrame.new(-2158.8051799999998, 170.294174, -4243.2714800000003, 0.99563109900000002, 5.8432986400000003e-005, -0.093374341700000002, -3.0933028e-005, 0.99999994000000003, 0.00029596034399999999, 0.093374349199999998, -0.00029177896800000001, 0.99563103900000005)}}}
  _o5436.LevelBasedFarmData = {["First Sea"] = {["Bandit"] = {QuestName = "BanditQuest1", QuestType = 1, MinimumLevelRequirement = 1, MaximumLevelRequirement = 9, QuestPosition = CFrame.new(1059.37195, 15.4495068, 1550.4231, 0.93970054400000003, -0, -0.34199836900000002, 0, 1, -0, 0.34199836900000002, 0, 0.93970054400000003), MonsterSpawnRadius = CFrame.new(1045.962646484375, 27.002508163452148, 1560.8203125)}, ["Monkey"] = {QuestName = "JungleQuest", QuestType = 1, MinimumLevelRequirement = 10, MaximumLevelRequirement = 14, QuestPosition = CFrame.new(-1598.0891099999999, 35.550117499999999, 153.377838, 0, 0, 1, 0, 1, -0, -1, 0, 0), MonsterSpawnRadius = CFrame.new(-1448.51806640625, 67.853012084960937, 11.46579647064209)}, ["Gorilla"] = {QuestName = "JungleQuest", QuestType = 2, MinimumLevelRequirement = 15, MaximumLevelRequirement = 29, QuestPosition = CFrame.new(-1598.0891099999999, 35.550117499999999, 153.377838, 0, 0, 1, 0, 1, -0, -1, 0, 0), MonsterSpawnRadius = CFrame.new(-1448.51806640625, 67.853012084960937, 11.46579647064209)}, ["Pirate"] = {QuestName = "BuggyQuest1", QuestType = 1, MinimumLevelRequirement = 30, MaximumLevelRequirement = 39, QuestPosition = CFrame.new(-1141.07483, 4.1000180200000003, 3831.5497999999998, 0.96592962699999996, -0, -0.258804798, 0, 1, -0, 0.258804798, 0, 0.96592962699999996), MonsterSpawnRadius = CFrame.new(-1103.513427734375, 13.752052307128906, 3896.091064453125)}, ["Brute"] = {QuestName = "BuggyQuest1", QuestType = 2, MinimumLevelRequirement = 40, MaximumLevelRequirement = 59, QuestPosition = CFrame.new(-1141.07483, 4.1000180200000003, 3831.5497999999998, 0.96592962699999996, -0, -0.258804798, 0, 1, -0, 0.258804798, 0, 0.96592962699999996), MonsterSpawnRadius = CFrame.new(-1140.083740234375, 14.809885025024414, 4322.92138671875)}, ["Desert Bandit"] = {QuestName = "DesertQuest", QuestType = 1, MinimumLevelRequirement = 60, MaximumLevelRequirement = 74, QuestPosition = CFrame.new(894.48864700000001, 5.1400070199999996, 4392.4335899999996, 0.81915569300000002, -0, -0.573571265, 0, 1, -0, 0.573571265, 0, 0.81915569300000002), MonsterSpawnRadius = CFrame.new(924.7998046875, 6.4486746788024902, 4481.5859375)}, ["Desert Officer"] = {QuestName = "DesertQuest", QuestType = 2, MinimumLevelRequirement = 75, MaximumLevelRequirement = 89, QuestPosition = CFrame.new(894.48864700000001, 5.1400070199999996, 4392.4335899999996, 0.81915569300000002, -0, -0.573571265, 0, 1, -0, 0.573571265, 0, 0.81915569300000002), MonsterSpawnRadius = CFrame.new(1608.2822265625, 8.6142244338989258, 4371.00732421875)}, ["Snow Bandit"] = {QuestName = "SnowQuest", QuestType = 1, MinimumLevelRequirement = 90, MaximumLevelRequirement = 99, QuestPosition = CFrame.new(1389.74451, 88.1519318, -1298.90796, -0.34204268500000001, 0, 0.93968439100000001, 0, 1, 0, -0.93968439100000001, 0, -0.34204268500000001), MonsterSpawnRadius = CFrame.new(1354.347900390625, 87.272773742675781, -1393.946533203125)}, ["Snowman"] = {QuestName = "SnowQuest", QuestType = 2, MinimumLevelRequirement = 100, MaximumLevelRequirement = 119, QuestPosition = CFrame.new(1389.74451, 88.1519318, -1298.90796, -0.34204268500000001, 0, 0.93968439100000001, 0, 1, 0, -0.93968439100000001, 0, -0.34204268500000001), MonsterSpawnRadius = CFrame.new(1201.6412353515625, 144.57958984375, -1550.0670166015625)}, ["Chief Petty Officer"] = {QuestName = "MarineQuest2", QuestType = 1, MinimumLevelRequirement = 120, MaximumLevelRequirement = 149, QuestPosition = CFrame.new(-5039.5864300000003, 27.3500385, 4324.6801800000003, 0, 0, -1, 0, 1, 0, 1, 0, 0), MonsterSpawnRadius = CFrame.new(-4881.23095703125, 22.652044296264648, 4273.75244140625)}, ["Sky Bandit"] = {QuestName = "SkyQuest", QuestType = 1, MinimumLevelRequirement = 150, MaximumLevelRequirement = 174, QuestPosition = CFrame.new(-4839.5302700000002, 716.36859100000004, -2619.4416500000002, 0.86600726800000005, 0, 0.50003141200000001, 0, 1, 0, -0.50003141200000001, 0, 0.86600726800000005), MonsterSpawnRadius = CFrame.new(-4953.20703125, 295.74420166015625, -2899.22900390625)}, ["Dark Master"] = {QuestName = "SkyQuest", QuestType = 2, MinimumLevelRequirement = 175, MaximumLevelRequirement = 189, QuestPosition = CFrame.new(-4839.5302700000002, 716.36859100000004, -2619.4416500000002, 0.86600726800000005, 0, 0.50003141200000001, 0, 1, 0, -0.50003141200000001, 0, 0.86600726800000005), MonsterSpawnRadius = CFrame.new(-5259.8447265625, 391.39767456054687, -2229.035400390625)}, ["Prisoner"] = {QuestName = "PrisonerQuest", QuestType = 1, MinimumLevelRequirement = 190, MaximumLevelRequirement = 209, QuestPosition = CFrame.new(5308.9311500000003, 1.6551752099999999, 475.12051400000001, -0.089427471199999997, -5.0029291800000003e-009, -0.99599331599999996, 1.6081785900000001e-009, 1, -5.1674486900000001e-009, 0.99599331599999996, -2.0638470900000001e-009, -0.089427471199999997), MonsterSpawnRadius = CFrame.new(5098.9736328125, -0.32040581107139587, 474.23733520507812)}, ["Dangerous Prisoner"] = {QuestName = "PrisonerQuest", QuestType = 2, MinimumLevelRequirement = 210, MaximumLevelRequirement = 249, QuestPosition = CFrame.new(5308.9311500000003, 1.6551752099999999, 475.12051400000001, -0.089427471199999997, -5.0029291800000003e-009, -0.99599331599999996, 1.6081785900000001e-009, 1, -5.1674486900000001e-009, 0.99599331599999996, -2.0638470900000001e-009, -0.089427471199999997), MonsterSpawnRadius = CFrame.new(5654.5634765625, 15.633401870727539, 866.2991943359375)}, ["Toga Warrior"] = {QuestName = "ColosseumQuest", QuestType = 1, MinimumLevelRequirement = 250, MaximumLevelRequirement = 274, QuestPosition = CFrame.new(-1580.0466300000001, 6.3500027699999997, -2986.47534, -0.51503729799999998, 0, -0.85716772100000005, 0, 1, 0, 0.85716772100000005, 0, -0.51503729799999998), MonsterSpawnRadius = CFrame.new(-1820.21484375, 51.683856964111328, -2740.6650390625)}, ["Gladiator"] = {QuestName = "ColosseumQuest", QuestType = 2, MinimumLevelRequirement = 275, MaximumLevelRequirement = 299, QuestPosition = CFrame.new(-1580.0466300000001, 6.3500027699999997, -2986.47534, -0.51503729799999998, 0, -0.85716772100000005, 0, 1, 0, 0.85716772100000005, 0, -0.51503729799999998), MonsterSpawnRadius = CFrame.new(-1292.838134765625, 56.380882263183594, -3339.031494140625)}, ["Military Soldier"] = {QuestName = "MagmaQuest", QuestType = 1, MinimumLevelRequirement = 300, MaximumLevelRequirement = 324, QuestPosition = CFrame.new(-5313.3701199999996, 10.9500084, 8515.2939499999993, -0.49995946899999999, 0, 0.86604881300000003, 0, 1, 0, -0.86604881300000003, 0, -0.49995946899999999), MonsterSpawnRadius = CFrame.new(-5411.16455078125, 11.081554412841797, 8454.29296875)}, ["Military Spy"] = {QuestName = "MagmaQuest", QuestType = 2, MinimumLevelRequirement = 325, MaximumLevelRequirement = 374, QuestPosition = CFrame.new(-5313.3701199999996, 10.9500084, 8515.2939499999993, -0.49995946899999999, 0, 0.86604881300000003, 0, 1, 0, -0.86604881300000003, 0, -0.49995946899999999), MonsterSpawnRadius = CFrame.new(-5802.8681640625, 86.262413024902344, 8828.859375)}, ["Fishman Warrior"] = {QuestName = "FishmanQuest", QuestType = 1, MinimumLevelRequirement = 375, MaximumLevelRequirement = 399, QuestPosition = CFrame.new(61122.65234375, 18.497442245483001, 1569.3997802734), MonsterSpawnRadius = CFrame.new(60878.30078125, 18.482830047607422, 1543.7574462890625), Callback = function(_o5437)
    if not Utility:GetCharacter():FindFirstChild("HumanoidRootPart") then
      return
    end
    if (_o5437.QuestPosition.Position - Utility:GetCharacter():FindFirstChild("HumanoidRootPart").Position).Magnitude > 10000 then
      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
    end
  end}, ["Fishman Commando"] = {QuestName = "FishmanQuest", QuestType = 2, MinimumLevelRequirement = 400, MaximumLevelRequirement = 449, QuestPosition = CFrame.new(61122.65234375, 18.497442245483001, 1569.3997802734), MonsterSpawnRadius = CFrame.new(61922.6328125, 18.482830047607422, 1493.934326171875), Callback = function(_o5438)
        if not Utility:GetCharacter():FindFirstChild("HumanoidRootPart") then
          return
        end
        if (_o5438.QuestPosition.Position - Utility:GetCharacter():FindFirstChild("HumanoidRootPart").Position).Magnitude > 10000 then
          Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
        end
      end}, ["God's Guard"] = {QuestName = "SkyExp1Quest", QuestType = 1, MinimumLevelRequirement = 450, MaximumLevelRequirement = 474, QuestPosition = CFrame.new(-4721.8886700000003, 843.87469499999997, -1949.9664299999999, 0.99619185899999996, -0, -0.087188430100000006, 0, 1, -0, 0.087188430100000006, 0, 0.99619185899999996), MonsterSpawnRadius = CFrame.new(-4710.04296875, 845.2769775390625, -1927.3079833984375), Callback = function(_o5439)
            if not Utility:GetCharacter():FindFirstChild("HumanoidRootPart") then
              return
            end
            if (_o5439.QuestPosition.Position - Utility:GetCharacter():FindFirstChild("HumanoidRootPart").Position).Magnitude > 10000 then
              Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-4607.8227500000003, 872.54247999999995, -1667.5568800000001))
            end
          end}, ["Shanda"] = {QuestName = "SkyExp1Quest", QuestType = 2, MinimumLevelRequirement = 475, MaximumLevelRequirement = 524, QuestPosition = CFrame.new(-7859.0981400000001, 5544.1904299999997, -381.47619600000002, -0.422592998, 0, 0.90631961800000005, 0, 1, 0, -0.90631961800000005, 0, -0.422592998), MonsterSpawnRadius = CFrame.new(-7678.48974609375, 5566.40380859375, -497.21560668945312), Callback = function(_o5440)
                if not Utility:GetCharacter():FindFirstChild("HumanoidRootPart") then
                  return
                end
                if (_o5440.QuestPosition.Position - Utility:GetCharacter():FindFirstChild("HumanoidRootPart").Position).Magnitude > 10000 then
                  Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-7894.6176757813, 5547.1416015625, -380.29119873047))
                end
              end}, ["Royal Squad"] = {QuestName = "SkyExp2Quest", QuestType = 1, MinimumLevelRequirement = 525, MaximumLevelRequirement = 549, QuestPosition = CFrame.new(-7906.81592, 5634.6625999999997, -1411.9919400000001, 0, 0, -1, 0, 1, 0, 1, 0, 0), MonsterSpawnRadius = CFrame.new(-7624.25244140625, 5658.13330078125, -1467.354248046875)}, ["Royal Soldier"] = {QuestName = "SkyExp2Quest", QuestType = 2, MinimumLevelRequirement = 550, MaximumLevelRequirement = 624, QuestPosition = CFrame.new(-7906.81592, 5634.6625999999997, -1411.9919400000001, 0, 0, -1, 0, 1, 0, 1, 0, 0), MonsterSpawnRadius = CFrame.new(-7836.75341796875, 5645.6640625, -1790.6236572265625)}, ["Galley Pirate"] = {QuestName = "FountainQuest", QuestType = 1, MinimumLevelRequirement = 625, MaximumLevelRequirement = 649, QuestPosition = CFrame.new(5259.8198199999997, 37.3500175, 4050.0293000000001, 0.087131380999999994, 0, 0.99619686600000001, 0, 1, 0, -0.99619686600000001, 0, 0.087131380999999994), MonsterSpawnRadius = CFrame.new(5551.02197265625, 78.901351928710938, 3930.412841796875)}, ["Galley Captain"] = {QuestName = "FountainQuest", QuestType = 2, MinimumLevelRequirement = 650, MaximumLevelRequirement = 700, QuestPosition = CFrame.new(5259.8198199999997, 37.3500175, 4050.0293000000001, 0.087131380999999994, 0, 0.99619686600000001, 0, 1, 0, -0.99619686600000001, 0, 0.087131380999999994), MonsterSpawnRadius = CFrame.new(5441.95166015625, 42.502059936523438, 4950.09375)}}, ["Second Sea"] = {["Raider"] = {QuestName = "Area1Quest", QuestType = 1, MinimumLevelRequirement = 700, MaximumLevelRequirement = 724, QuestPosition = CFrame.new(-429.54351800000001, 71.769996599999999, 1836.1818800000001, -0.22495984999999999, 0, -0.97436809499999999, 0, 1, 0, 0.97436809499999999, 0, -0.22495984999999999), MonsterSpawnRadius = CFrame.new(-728.32672119140625, 52.779319763183594, 2345.7705078125)}, ["Mercenary"] = {QuestName = "Area1Quest", QuestType = 2, MinimumLevelRequirement = 725, MaximumLevelRequirement = 774, QuestPosition = CFrame.new(-429.54351800000001, 71.769996599999999, 1836.1818800000001, -0.22495984999999999, 0, -0.97436809499999999, 0, 1, 0, 0.97436809499999999, 0, -0.22495984999999999), MonsterSpawnRadius = CFrame.new(-1004.3244018554687, 80.158866882324219, 1424.619384765625)}, ["Swan Pirate"] = {QuestName = "Area2Quest", QuestType = 1, MinimumLevelRequirement = 775, MaximumLevelRequirement = 799, QuestPosition = CFrame.new(638.43811000000005, 71.769988999999995, 918.28289800000005, 0.13920390599999999, 0, 0.99026376000000005, 0, 1, 0, -0.99026376000000005, 0, 0.13920390599999999), MonsterSpawnRadius = CFrame.new(1068.664306640625, 137.61428833007812, 1322.1060791015625)}, ["Factory Staff"] = {QuestName = "Area2Quest", QuestType = 2, MinimumLevelRequirement = 800, MaximumLevelRequirement = 874, QuestPosition = CFrame.new(632.69860800000004, 73.105590800000002, 918.66632100000004, -0.031972236899999999, 8.9607488099999996e-010, -0.999488771, 1.3632653299999999e-010, 1, 8.9217233600000004e-010, 0.999488771, -1.07732087e-010, -0.031972236899999999), MonsterSpawnRadius = CFrame.new(73.07867431640625, 81.863441467285156, -27.470672607421875)}, ["Marine Lieutenant"] = {QuestName = "MarineQuest3", QuestType = 1, MinimumLevelRequirement = 875, MaximumLevelRequirement = 899, QuestPosition = CFrame.new(-2440.79639, 71.714073200000001, -3216.0681199999999, 0.86600726800000005, 0, 0.50003141200000001, 0, 1, 0, -0.50003141200000001, 0, 0.86600726800000005), MonsterSpawnRadius = CFrame.new(-2821.372314453125, 75.89727783203125, -3070.089111328125)}, ["Marine Captain"] = {QuestName = "MarineQuest3", QuestType = 2, MinimumLevelRequirement = 900, MaximumLevelRequirement = 949, QuestPosition = CFrame.new(-2440.79639, 71.714073200000001, -3216.0681199999999, 0.86600726800000005, 0, 0.50003141200000001, 0, 1, 0, -0.50003141200000001, 0, 0.86600726800000005), MonsterSpawnRadius = CFrame.new(-1861.2310791015625, 80.176582336425781, -3254.697509765625)}, ["Zombie"] = {QuestName = "ZombieQuest", QuestType = 1, MinimumLevelRequirement = 950, MaximumLevelRequirement = 974, QuestPosition = CFrame.new(-5497.0615200000002, 47.592300399999999, -795.23706100000004, -0.29242146000000002, 0, -0.95628953000000005, 0, 1, 0, 0.95628953000000005, 0, -0.29242146000000002), MonsterSpawnRadius = CFrame.new(-5657.77685546875, 78.969734191894531, -928.68701171875)}, ["Vampire"] = {QuestName = "ZombieQuest", QuestType = 2, MinimumLevelRequirement = 975, MaximumLevelRequirement = 999, QuestPosition = CFrame.new(-5497.0615200000002, 47.592300399999999, -795.23706100000004, -0.29242146000000002, 0, -0.95628953000000005, 0, 1, 0, 0.95628953000000005, 0, -0.29242146000000002), MonsterSpawnRadius = CFrame.new(-6037.66796875, 32.184638977050781, -1340.6597900390625)}, ["Snow Trooper"] = {QuestName = "SnowMountainQuest", QuestType = 1, MinimumLevelRequirement = 1000, MaximumLevelRequirement = 1049, QuestPosition = CFrame.new(609.85882600000002, 400.11990400000002, -5372.2592800000002, -0.37460410599999999, 0, 0.92718487999999999, 0, 1, 0, -0.92718487999999999, 0, -0.37460410599999999), MonsterSpawnRadius = CFrame.new(549.1473388671875, 427.38705444335937, -5563.69873046875)}, ["Winter Warrior"] = {QuestName = "SnowMountainQuest", QuestType = 2, MinimumLevelRequirement = 1050, MaximumLevelRequirement = 1099, QuestPosition = CFrame.new(609.85882600000002, 400.11990400000002, -5372.2592800000002, -0.37460410599999999, 0, 0.92718487999999999, 0, 1, 0, -0.92718487999999999, 0, -0.37460410599999999), MonsterSpawnRadius = CFrame.new(1142.7451171875, 475.63980102539062, -5199.41650390625)}, ["Lab Subordinate"] = {QuestName = "IceSideQuest", QuestType = 1, MinimumLevelRequirement = 1100, MaximumLevelRequirement = 1124, QuestPosition = CFrame.new(-6064.0688499999997, 15.2422857, -4902.9785199999997, 0.45397257800000002, -0, -0.89101564899999997, 0, 1, -0, 0.89101564899999997, 0, 0.45397257800000002), MonsterSpawnRadius = CFrame.new(-5707.4716796875, 15.951709747314453, -4513.39208984375)}, ["Horned Warrior"] = {QuestName = "IceSideQuest", QuestType = 2, MinimumLevelRequirement = 1125, MaximumLevelRequirement = 1174, QuestPosition = CFrame.new(-6064.0688499999997, 15.2422857, -4902.9785199999997, 0.45397257800000002, -0, -0.89101564899999997, 0, 1, -0, 0.89101564899999997, 0, 0.45397257800000002), MonsterSpawnRadius = CFrame.new(-6341.36669921875, 15.951770782470703, -5723.162109375)}, ["Magma Ninja"] = {QuestName = "FireSideQuest", QuestType = 1, MinimumLevelRequirement = 1175, MaximumLevelRequirement = 1199, QuestPosition = CFrame.new(-5428.0317400000004, 15.062292100000001, -5299.4345700000003, -0.88295221300000004, 0, 0.46946355699999998, 0, 1, 0, -0.46946355699999998, 0, -0.88295221300000004), MonsterSpawnRadius = CFrame.new(-5449.6728515625, 76.658744812011719, -5808.20068359375)}, ["Lava Pirate"] = {QuestName = "FireSideQuest", QuestType = 2, MinimumLevelRequirement = 1200, MaximumLevelRequirement = 1249, QuestPosition = CFrame.new(-5428.0317400000004, 15.062292100000001, -5299.4345700000003, -0.88295221300000004, 0, 0.46946355699999998, 0, 1, 0, -0.46946355699999998, 0, -0.88295221300000004), MonsterSpawnRadius = CFrame.new(-5213.33154296875, 49.737880706787109, -4701.451171875)}, ["Ship Deckhand"] = {QuestName = "ShipQuest1", QuestType = 1, MinimumLevelRequirement = 1250, MaximumLevelRequirement = 1274, QuestPosition = CFrame.new(1037.8012699999999, 125.09217099999999, 32911.601600000002), MonsterSpawnRadius = CFrame.new(1212.0111083984375, 150.79205322265625, 33059.24609375), Callback = function(_o5441)
                    if not Utility:GetCharacter():FindFirstChild("HumanoidRootPart") then
                      return
                    end
                    if (_o5441.QuestPosition.Position - Utility:GetCharacter():FindFirstChild("HumanoidRootPart").Position).Magnitude > 10000 then
                      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
                    end
                  end}, ["Ship Engineer"] = {QuestName = "ShipQuest1", QuestType = 2, MinimumLevelRequirement = 1275, MaximumLevelRequirement = 1299, QuestPosition = CFrame.new(1037.8012699999999, 125.09217099999999, 32911.601600000002), MonsterSpawnRadius = CFrame.new(919.4786376953125, 43.544013977050781, 32779.96875), Callback = function(_o5442)
                        if not Utility:GetCharacter():FindFirstChild("HumanoidRootPart") then
                          return
                        end
                        if (_o5442.QuestPosition.Position - Utility:GetCharacter():FindFirstChild("HumanoidRootPart").Position).Magnitude > 10000 then
                          Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
                        end
                      end}, ["Ship Steward"] = {QuestName = "ShipQuest2", QuestType = 1, MinimumLevelRequirement = 1300, MaximumLevelRequirement = 1324, QuestPosition = CFrame.new(968.80957000000001, 125.09217099999999, 33244.125), MonsterSpawnRadius = CFrame.new(919.43853759765625, 129.55599975585937, 33436.03515625), Callback = function(_o5443)
                            if not Utility:GetCharacter():FindFirstChild("HumanoidRootPart") then
                              return
                            end
                            if (_o5443.QuestPosition.Position - Utility:GetCharacter():FindFirstChild("HumanoidRootPart").Position).Magnitude > 10000 then
                              Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
                            end
                          end}, ["Ship Officer"] = {QuestName = "ShipQuest2", QuestType = 2, MinimumLevelRequirement = 1325, MaximumLevelRequirement = 1349, QuestPosition = CFrame.new(968.80957000000001, 125.09217099999999, 33244.125), MonsterSpawnRadius = CFrame.new(1036.0179443359375, 181.43904113769531, 33315.7265625), Callback = function(_o5444)
                                if not Utility:GetCharacter():FindFirstChild("HumanoidRootPart") then
                                  return
                                end
                                if (_o5444.QuestPosition.Position - Utility:GetCharacter():FindFirstChild("HumanoidRootPart").Position).Magnitude > 10000 then
                                  Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
                                end
                              end}, ["Arctic Warrior"] = {QuestName = "FrostQuest", QuestType = 1, MinimumLevelRequirement = 1350, MaximumLevelRequirement = 1374, QuestPosition = CFrame.new(5667.6581999999999, 26.799781800000002, -6486.0898399999996, -0.93358790899999999, 0, -0.35834950199999999, 0, 1, 0, 0.35834950199999999, 0, -0.93358790899999999), MonsterSpawnRadius = CFrame.new(5966.24609375, 62.970020294189453, -6179.3828125), Callback = function(_o5445)
                                    if not Utility:GetCharacter():FindFirstChild("HumanoidRootPart") then
                                      return
                                    end
                                    if (_o5445.QuestPosition.Position - Utility:GetCharacter():FindFirstChild("HumanoidRootPart").Position).Magnitude > 10000 then
                                      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-6508.5581054688, 5000.0349960327148, -132.83953857422))
                                    end
                                  end}, ["Snow Lurker"] = {QuestName = "FrostQuest", QuestType = 2, MinimumLevelRequirement = 1375, MaximumLevelRequirement = 1424, QuestPosition = CFrame.new(5667.6581999999999, 26.799781800000002, -6486.0898399999996, -0.93358790899999999, 0, -0.35834950199999999, 0, 1, 0, 0.35834950199999999, 0, -0.93358790899999999), MonsterSpawnRadius = CFrame.new(5407.07373046875, 69.194374084472656, -6880.88037109375)}, ["Sea Soldier"] = {QuestName = "ForgottenQuest", QuestType = 1, MinimumLevelRequirement = 1425, MaximumLevelRequirement = 1449, QuestPosition = CFrame.new(-3054.4445799999999, 235.54428100000001, -10142.819299999999, 0.99027037600000001, -0, -0.13915664, 0, 1, -0, 0.13915664, 0, 0.99027037600000001), MonsterSpawnRadius = CFrame.new(-3028.2236328125, 64.674514770507813, -9775.4267578125)}, ["Water Fighter"] = {QuestName = "ForgottenQuest", QuestType = 2, MinimumLevelRequirement = 1450, MaximumLevelRequirement = 10000000000, QuestPosition = CFrame.new(-3054.4445799999999, 235.54428100000001, -10142.819299999999, 0.99027037600000001, -0, -0.13915664, 0, 1, -0, 0.13915664, 0, 0.99027037600000001), MonsterSpawnRadius = CFrame.new(-3352.9013671875, 285.01556396484375, -10534.841796875)}}, ["Third Sea"] = {["Pistol Millionaire"] = {QuestName = "PiratePortQuest", QuestType = 1, MinimumLevelRequirement = 1500, MaximumLevelRequirement = 1524, QuestPosition = CFrame.new(-290.07467700000001, 42.903465300000001, 5581.5898399999996, 0.96592962699999996, -0, -0.258804798, 0, 1, -0, 0.258804798, 0, 0.96592962699999996), MonsterSpawnRadius = CFrame.new(-245.99638366699219, 47.30615234375, 5584.1005859375)}, ["Pistol Billionaire"] = {QuestName = "PiratePortQuest", QuestType = 2, MinimumLevelRequirement = 1525, MaximumLevelRequirement = 1574, QuestPosition = CFrame.new(-290.07467700000001, 42.903465300000001, 5581.5898399999996, 0.96592962699999996, -0, -0.258804798, 0, 1, -0, 0.258804798, 0, 0.96592962699999996), MonsterSpawnRadius = CFrame.new(-187.33015441894531, 86.239875793457031, 6013.513671875)}, ["Dragon Crew Warrior"] = {QuestName = "DragonCrewQuest", QuestType = 1, MinimumLevelRequirement = 1575, MaximumLevelRequirement = 1599, QuestPosition = CFrame.new(6736.32958984375, 127.44821929931641, -712.33209228515625), MonsterSpawnRadius = CFrame.new(7014.84765625, 196.36625671386719, -1024.2913818359375)}, ["Dragon Crew Archer"] = {QuestName = "DragonCrewQuest", QuestType = 2, MinimumLevelRequirement = 1600, MaximumLevelRequirement = 1624, QuestPosition = CFrame.new(6736.32958984375, 127.44821929931641, -712.33209228515625), MonsterSpawnRadius = CFrame.new(6792.60302734375, 535.4273681640625, 454.47171020507812)}, ["Hydra Enforcer"] = {QuestName = "VenomCrewQuest", QuestType = 1, MinimumLevelRequirement = 1625, MaximumLevelRequirement = 1649, QuestPosition = CFrame.new(5210.87353515625, 1004.1356811523437, 755.84112548828125), MonsterSpawnRadius = CFrame.new(4704.02099609375, 1043.867431640625, 679.615966796875)}, ["Venomous Assailant"] = {QuestName = "VenomCrewQuest", QuestType = 2, MinimumLevelRequirement = 1650, MaximumLevelRequirement = 1699, QuestPosition = CFrame.new(5210.87353515625, 1004.1356811523437, 755.84112548828125), MonsterSpawnRadius = CFrame.new(4731.27197265625, 1090.177978515625, 1078.1712646484375)}, ["Marine Commodore"] = {QuestName = "MarineTreeIsland", QuestType = 1, MinimumLevelRequirement = 1700, MaximumLevelRequirement = 1724, QuestPosition = CFrame.new(2180.54126, 27.8156815, -6741.5497999999998, -0.96592974700000001, 0, 0.258804798, 0, 1, 0, -0.258804798, 0, -0.96592974700000001), MonsterSpawnRadius = CFrame.new(2286.0078125, 73.133918762207031, -7159.80908203125)}, ["Marine Rear Admiral"] = {QuestName = "MarineTreeIsland", QuestType = 2, MinimumLevelRequirement = 1725, MaximumLevelRequirement = 1774, QuestPosition = CFrame.new(2179.98828125, 28.731239318848001, -6740.0551757813), MonsterSpawnRadius = CFrame.new(3656.773681640625, 160.52406311035156, -7001.5986328125)}, ["Fishman Raider"] = {QuestName = "DeepForestIsland3", QuestType = 1, MinimumLevelRequirement = 1775, MaximumLevelRequirement = 1799, QuestPosition = CFrame.new(-10581.656300000001, 330.87295499999999, -8761.1865199999993, -0.88295221300000004, 0, 0.46946355699999998, 0, 1, 0, -0.46946355699999998, 0, -0.88295221300000004), MonsterSpawnRadius = CFrame.new(-10407.5263671875, 331.76263427734375, -8368.5166015625)}, ["Fishman Captain"] = {QuestName = "DeepForestIsland3", QuestType = 2, MinimumLevelRequirement = 1800, MaximumLevelRequirement = 1824, QuestPosition = CFrame.new(-10581.656300000001, 330.87295499999999, -8761.1865199999993, -0.88295221300000004, 0, 0.46946355699999998, 0, 1, 0, -0.46946355699999998, 0, -0.88295221300000004), MonsterSpawnRadius = CFrame.new(-10994.701171875, 352.38140869140625, -9002.1103515625)}, ["Forest Pirate"] = {QuestName = "DeepForestIsland", QuestType = 1, MinimumLevelRequirement = 1825, MaximumLevelRequirement = 1849, QuestPosition = CFrame.new(-13234.040000000001, 331.488495, -7625.4013699999996, 0.70713424700000005, -0, -0.707079291, 0, 1, -0, 0.707079291, 0, 0.70713424700000005), MonsterSpawnRadius = CFrame.new(-13274.478515625, 332.37814331054687, -7769.58056640625)}, ["Mythological Pirate"] = {QuestName = "DeepForestIsland", QuestType = 2, MinimumLevelRequirement = 1850, MaximumLevelRequirement = 1899, QuestPosition = CFrame.new(-13234.040000000001, 331.488495, -7625.4013699999996, 0.70713424700000005, -0, -0.707079291, 0, 1, -0, 0.707079291, 0, 0.70713424700000005), MonsterSpawnRadius = CFrame.new(-13680.607421875, 501.08154296875, -6991.189453125)}, ["Jungle Pirate"] = {QuestName = "DeepForestIsland2", QuestType = 1, MinimumLevelRequirement = 1900, MaximumLevelRequirement = 1924, QuestPosition = CFrame.new(-12680.381799999999, 389.97103900000002, -9902.0195299999996, -0.087131500200000003, 0, 0.99619686600000001, 0, 1, 0, -0.99619686600000001, 0, -0.087131500200000003), MonsterSpawnRadius = CFrame.new(-12256.16015625, 331.73828125, -10485.8369140625)}, ["Musketeer Pirate"] = {QuestName = "DeepForestIsland2", QuestType = 2, MinimumLevelRequirement = 1925, MaximumLevelRequirement = 1974, QuestPosition = CFrame.new(-12680.381799999999, 389.97103900000002, -9902.0195299999996, -0.087131500200000003, 0, 0.99619686600000001, 0, 1, 0, -0.99619686600000001, 0, -0.087131500200000003), MonsterSpawnRadius = CFrame.new(-13457.904296875, 391.545654296875, -9859.177734375)}, ["Reborn Skeleton"] = {QuestName = "HauntedQuest1", QuestType = 1, MinimumLevelRequirement = 1975, MaximumLevelRequirement = 1999, QuestPosition = CFrame.new(-9479.2168000000001, 141.21508800000001, 5566.0927700000002, 0, 0, 1, 0, 1, -0, -1, 0, 0), MonsterSpawnRadius = CFrame.new(-8763.7236328125, 165.72299194335937, 6159.86181640625)}, ["Living Zombie"] = {QuestName = "HauntedQuest1", QuestType = 2, MinimumLevelRequirement = 2000, MaximumLevelRequirement = 2024, QuestPosition = CFrame.new(-9479.2168000000001, 141.21508800000001, 5566.0927700000002, 0, 0, 1, 0, 1, -0, -1, 0, 0), MonsterSpawnRadius = CFrame.new(-10144.1318359375, 138.62667846679687, 5838.0888671875)}, ["Demonic Soul"] = {QuestName = "HauntedQuest2", QuestType = 1, MinimumLevelRequirement = 2025, MaximumLevelRequirement = 2049, QuestPosition = CFrame.new(-9516.99316, 172.01718099999999, 6078.46533, 0, 0, -1, 0, 1, 0, 1, 0, 0), MonsterSpawnRadius = CFrame.new(-9505.8720703125, 172.10482788085937, 6158.9931640625)}, ["Posessed Mummy"] = {QuestName = "HauntedQuest2", QuestType = 2, MinimumLevelRequirement = 2050, MaximumLevelRequirement = 2074, QuestPosition = CFrame.new(-9516.99316, 172.01718099999999, 6078.46533, 0, 0, -1, 0, 1, 0, 1, 0, 0), MonsterSpawnRadius = CFrame.new(-9582.0224609375, 6.2515273094177246, 6205.478515625)}, ["Peanut Scout"] = {QuestName = "NutsIslandQuest", QuestType = 1, MinimumLevelRequirement = 2075, MaximumLevelRequirement = 2099, QuestPosition = CFrame.new(-2104.3908691406, 38.104167938232003, -10194.21875, 0, 0, -1, 0, 1, 0, 1, 0, 0), MonsterSpawnRadius = CFrame.new(-2143.241943359375, 47.72198486328125, -10029.9951171875)}, ["Peanut President"] = {QuestName = "NutsIslandQuest", QuestType = 2, MinimumLevelRequirement = 2100, MaximumLevelRequirement = 2124, QuestPosition = CFrame.new(-2104.3908691406, 38.104167938232003, -10194.21875, 0, 0, -1, 0, 1, 0, 1, 0, 0), MonsterSpawnRadius = CFrame.new(-1859.35400390625, 38.103168487548828, -10422.4296875)}, ["Ice Cream Chef"] = {QuestName = "IceCreamIslandQuest", QuestType = 1, MinimumLevelRequirement = 2125, MaximumLevelRequirement = 2149, QuestPosition = CFrame.new(-820.64825439453, 65.819526672362997, -10965.795898438, 0, 0, -1, 0, 1, 0, 1, 0, 0), MonsterSpawnRadius = CFrame.new(-872.24658203125, 65.819572448730469, -10919.95703125)}, ["Ice Cream Commander"] = {QuestName = "IceCreamIslandQuest", QuestType = 2, MinimumLevelRequirement = 2150, MaximumLevelRequirement = 2199, QuestPosition = CFrame.new(-820.64825439453, 65.819526672362997, -10965.795898438, 0, 0, -1, 0, 1, 0, 1, 0, 0), MonsterSpawnRadius = CFrame.new(-558.06103515625, 112.04895782470703, -11290.7744140625)}, ["Cookie Crafter"] = {QuestName = "CakeQuest1", QuestType = 1, MinimumLevelRequirement = 2200, MaximumLevelRequirement = 2224, QuestPosition = CFrame.new(-2021.32007, 37.7982254, -12028.729499999999, 0.95757693099999996, -8.8030205300000002e-008, 0.28817781799999997, 6.9301186999999996e-008, 1, 7.5193121100000001e-008, -0.28817781799999997, -5.2032134999999999e-008, 0.95757693099999996), MonsterSpawnRadius = CFrame.new(-2374.13671875, 37.798263549804687, -12125.30859375)}, ["Cake Guard"] = {QuestName = "CakeQuest1", QuestType = 2, MinimumLevelRequirement = 2225, MaximumLevelRequirement = 2249, QuestPosition = CFrame.new(-2021.32007, 37.7982254, -12028.729499999999, 0.95757693099999996, -8.8030205300000002e-008, 0.28817781799999997, 6.9301186999999996e-008, 1, 7.5193121100000001e-008, -0.28817781799999997, -5.2032134999999999e-008, 0.95757693099999996), MonsterSpawnRadius = CFrame.new(-1598.3070068359375, 43.773197174072266, -12244.5810546875)}, ["Baking Staff"] = {QuestName = "CakeQuest2", QuestType = 1, MinimumLevelRequirement = 2250, MaximumLevelRequirement = 2274, QuestPosition = CFrame.new(-1927.9160199999999, 37.798133900000003, -12842.5391, -0.96804446, 4.2214214299999997e-008, 0.25077858600000003, 4.7491106200000002e-008, 1, 1.49904711e-008, -0.25077858600000003, 2.6421194099999999e-008, -0.96804446), MonsterSpawnRadius = CFrame.new(-1887.8099365234375, 77.618507385253906, -12998.3505859375)}, ["Head Baker"] = {QuestName = "CakeQuest2", QuestType = 2, MinimumLevelRequirement = 2275, MaximumLevelRequirement = 2299, QuestPosition = CFrame.new(-1927.9160199999999, 37.798133900000003, -12842.5391, -0.96804446, 4.2214214299999997e-008, 0.25077858600000003, 4.7491106200000002e-008, 1, 1.49904711e-008, -0.25077858600000003, 2.6421194099999999e-008, -0.96804446), MonsterSpawnRadius = CFrame.new(-2216.188232421875, 82.884521484375, -12869.2939453125)}, ["Cocoa Warrior"] = {QuestName = "ChocQuest1", QuestType = 1, MinimumLevelRequirement = 2300, MaximumLevelRequirement = 2324, QuestPosition = CFrame.new(233.22836303710937, 29.876001358032227, -12201.2333984375), MonsterSpawnRadius = CFrame.new(-21.55328369140625, 80.574996948242187, -12352.3876953125)}, ["Chocolate Bar Battler"] = {QuestName = "ChocQuest1", QuestType = 2, MinimumLevelRequirement = 2325, MaximumLevelRequirement = 2349, QuestPosition = CFrame.new(233.22836303710937, 29.876001358032227, -12201.2333984375), MonsterSpawnRadius = CFrame.new(582.590576171875, 77.188095092773438, -12463.162109375)}, ["Sweet Thief"] = {QuestName = "ChocQuest2", QuestType = 1, MinimumLevelRequirement = 2350, MaximumLevelRequirement = 2374, QuestPosition = CFrame.new(150.50663757324219, 30.693693161010742, -12774.5029296875), MonsterSpawnRadius = CFrame.new(165.1884765625, 76.058853149414063, -12600.8369140625)}, ["Candy Rebel"] = {QuestName = "ChocQuest2", QuestType = 2, MinimumLevelRequirement = 2375, MaximumLevelRequirement = 2399, QuestPosition = CFrame.new(150.50663757324219, 30.693693161010742, -12774.5029296875), MonsterSpawnRadius = CFrame.new(134.86563110351562, 77.2476806640625, -12876.5478515625)}, ["Candy Pirate"] = {QuestName = "CandyQuest1", QuestType = 1, MinimumLevelRequirement = 2400, MaximumLevelRequirement = 2449, QuestPosition = CFrame.new(-1150.0400390625, 20.378934860229492, -14446.3349609375), MonsterSpawnRadius = CFrame.new(-1310.5003662109375, 26.016523361206055, -14562.404296875)}, ["Snow Demon"] = {QuestName = "CandyQuest1", QuestType = 2, MinimumLevelRequirement = 2425, MaximumLevelRequirement = 2450, QuestPosition = CFrame.new(-1150.0400390625, 20.378934860229492, -14446.3349609375), MonsterSpawnRadius = CFrame.new(-750.1473388671875, 15.250883102416992, -14343.2578125)}, ["Isle Outlaw"] = {QuestName = "TikiQuest1", QuestType = 1, MinimumLevelRequirement = 2450, MaximumLevelRequirement = 2475, QuestPosition = CFrame.new(-16547.45703125, 56.000297546386719, -174.16706848144531), MonsterSpawnRadius = CFrame.new(-16303.1435546875, 188.16168212890625, -268.92337036132812)}, ["Island Boy"] = {QuestName = "TikiQuest1", QuestType = 2, MinimumLevelRequirement = 2475, MaximumLevelRequirement = 2525, QuestPosition = CFrame.new(-16547.45703125, 56.000297546386719, -174.16706848144531), MonsterSpawnRadius = CFrame.new(-16303.1435546875, 188.16168212890625, -268.92337036132812)}, ["Isle Champion"] = {QuestName = "TikiQuest2", QuestType = 2, MinimumLevelRequirement = 2525, MaximumLevelRequirement = 2550, QuestPosition = CFrame.new(-16523.099600000001, 55.9234467, 1049.6578400000001, -0.418787986, -0.012607423600000001, 0.90799659499999996, -0.016010159600000001, 0.99985069000000004, 0.00649857335, -0.90794289100000003, -0.0118156485, -0.41892734199999998), MonsterSpawnRadius = CFrame.new(-16748.4609375, 94.385025024414063, 1129.7178955078125)}, ["Serpent Hunter"] = {QuestName = "TikiQuest3", QuestType = 1, MinimumLevelRequirement = 2550, MaximumLevelRequirement = 2600, QuestPosition = CFrame.new(-16665.462890625, 105.31056976318359, 1577.8289794921875), MonsterSpawnRadius = CFrame.new(-16959.2734375, 110.61740112304687, 1669.6007080078125)}}}
  _o5436.AvailableSeas = {["2753915549"] = "First Sea", ["4442272183"] = "Second Sea", ["79091703265657"] = "Second Sea", ["7449423635"] = "Third Sea", ["100117331123089"] = "Third Sea"}
  _o5436.SeaMaps = {Sea1 = "First Sea", Sea2 = "Second Sea", Sea3 = "Third Sea"}
  function _o5436.GetCurrentSea(_o5446)
    return _o5436.SeaMaps[workspace:GetAttribute("MAP")] or _o5436.AvailableSeas[tostring(game.PlaceId)]
  end
  function _o5436.SeaPlaceIds(_o5447, _o5448)
    local _o5449 = {}
    for _o5450, _o5451 in pairs(_o5436.AvailableSeas) do
      if _o5451 == _o5448 then
        table.insert(_o5449, tonumber(_o5450))
      end
    end
    if _o5436:GetCurrentSea() == _o5448 and not table.find(_o5449, game.PlaceId) then
      table.insert(_o5449, game.PlaceId)
    end
    return _o5449
  end
  function _o5436.ReturnUserData(_o5452)
    local _o5453, _o5454 = _o5436:GetCurrentSea(), Utility:GetPlayer().Data.Level.Value
    if not _o5453 then
      return nil, "Sea not recognized."
    end
    local _o5455 = _o5436.LevelBasedFarmData[_o5453]
    if not _o5455 then
      return nil, "No farm data available for the current sea."
    end
    local _o5456, _o5457
    for _o5458, _o5459 in pairs(_o5455) do
      if _o5454 >= _o5459.MinimumLevelRequirement and _o5454 <= _o5459.MaximumLevelRequirement then
        return {MobName = _o5458, QuestName = _o5459.QuestName, QuestType = _o5459.QuestType, QuestPosition = _o5459.QuestPosition, MonsterSpawnRadius = _o5459.MonsterSpawnRadius, MinimumLevelRequirement = _o5459.MinimumLevelRequirement, MaximumLevelRequirement = _o5459.MaximumLevelRequirement}
      end
      if not _o5457 or _o5459.MaximumLevelRequirement > _o5457.MaximumLevelRequirement then
        _o5456, _o5457 = _o5458, _o5459
      end
    end
    if _o5457 and _o5454 > _o5457.MaximumLevelRequirement then
      return {MobName = _o5456, QuestName = _o5457.QuestName, QuestType = _o5457.QuestType, QuestPosition = _o5457.QuestPosition, MonsterSpawnRadius = _o5457.MonsterSpawnRadius, MinimumLevelRequirement = _o5457.MinimumLevelRequirement, MaximumLevelRequirement = _o5457.MaximumLevelRequirement, SkipQuest = true}
    end
    return nil, "No suitable mob found for the current level."
  end
  function _o5436.ReturnCurrentSea(_o5460)
    local _o5461 = _o5436:GetCurrentSea()
    if not _o5461 then
      return nil, "Sea not recognized."
    end
    return {PlaceId = game.PlaceId, NameOfSea = _o5461}
  end
  function _o5436.GetIslandNames(_o5462)
    local _o5463, _o5464 = Services.Workspace:WaitForChild("_WorldOrigin"):WaitForChild("Locations"), {}
    for _o5465, _o5466 in ipairs(_o5463:GetChildren()) do
      table.insert(_o5464, _o5466.Name)
    end
    return _o5464
  end
  function _o5436.ReturnBossNames(_o5467)
    local _o5468 = _o5436:GetCurrentSea()
    if not _o5468 then
      return nil, "Sea not recognized."
    end
    local _o5469 = _o5436.BossFarmData[_o5468]
    if not _o5469 then
      return nil, "No farm data available for the current sea."
    end
    local _o5470 = {}
    for _o5471, _o5472 in pairs(_o5469) do
      table.insert(_o5470, _o5471)
    end
    return _o5470
  end
  function _o5436.ReturnMobNames(_o5473)
    local _o5474 = _o5436.LevelBasedFarmData[_o5436:GetCurrentSea() or ""]
    if not _o5474 then
      return {}
    end
    local _o5475 = {}
    for _o5476, _o5477 in pairs(_o5474) do
      table.insert(_o5475, _o5476)
    end
    table.sort(_o5475, function(_o5478, _o5479)
      return _o5474[_o5478].MinimumLevelRequirement < _o5474[_o5479].MinimumLevelRequirement
    end)
    return _o5475
  end
  function _o5436.ReturnIslandLocations(_o5480)
    local _o5481, _o5482 = Services.Workspace:WaitForChild("_WorldOrigin"):WaitForChild("Locations"), {}
    for _o5483, _o5484 in ipairs(_o5481:GetChildren()) do
      local _o5485
      if _o5484:IsA("BasePart") then
        _o5485 = _o5484.CFrame
      elseif _o5484:IsA("Model") and _o5484.PrimaryPart then
        _o5485 = _o5484:GetPrimaryPartCFrame()
      end
      if _o5485 then
        _o5482[_o5484.Name] = _o5485
      end
    end
    return _o5482
  end
  function _o5436.ReturnLocationOfMobs(_o5486, _o5487)
    local _o5488 = _o5436:GetCurrentSea()
    if not _o5488 then
      return nil, "Sea not recognized."
    end
    local _o5489 = _o5436.LevelBasedFarmData[_o5488]
    if not _o5489 then
      return nil, "No farm data available for the current sea."
    end
    for _o5490, _o5491 in pairs(_o5489) do
      if _o5490 == _o5487 then
        return {MobName = _o5490, MonsterSpawnRadius = _o5491.MonsterSpawnRadius}
      end
    end
    return nil
  end
  function _o5436.ReturnLocationOfBoss(_o5492, _o5493)
    local _o5494 = _o5436:GetCurrentSea()
    if not _o5494 then
      return nil, "Sea not recognized."
    end
    local _o5495 = _o5436.BossFarmData[_o5494]
    if not _o5495 then
      return nil, "No farm data available for the current sea."
    end
    for _o5496, _o5497 in pairs(_o5495) do
      if _o5496 == _o5493 then
        return {MobName = _o5496, MonsterSpawnRadius = _o5497.MonsterSpawnRadius}
      end
    end
    return nil
  end
  return _o5436
end
_o4954["Games/Blox Fruits/Library/BloxFruitsUtility.lua"] = function(...)
  local _o5498 = {}
  _o5498.LastBuso = 0
  _o5498.Global = require(Services.ReplicatedStorage:WaitForChild("Global"))
  _o5498.ObservationManager = require(Services.ReplicatedStorage:WaitForChild("ObservationManager"))
  function _o5498.WaitForTween(_o5499, _o5500, _o5501, _o5502)
    local _o5503 = false
    local _o5504, _o5505 = _o5500.Completed:Connect(function()
      _o5503 = true
    end), tick() + (_o5502 or 0) + 2
    repeat
      task.wait()
    until _o5503 or not _o5501.Parent or tick() >= _o5505
    _o5504:Disconnect()
    return _o5503
  end
  function _o5498.SetActiveTween(_o5506, _o5507, _o5508)
    _o5506._ActiveTween = _o5507
    _o5506._ActiveTweenDeadline = tick() + (_o5508 or 0) + 5
  end
  function _o5498.ClearActiveTween(_o5509)
    if _o5509._ActiveTween then
      pcall(function()
        _o5509._ActiveTween:Cancel()
      end)
    end
    _o5509._ActiveTween = nil
    _o5509._ActiveTweenDeadline = nil
  end
  function _o5498.HasLiveTween(_o5510)
    local _o5511 = _o5510._ActiveTween
    if not _o5511 then
      return false
    end
    local _o5512 = _o5511.PlaybackState
    local _o5513 = _o5512 == Enum.PlaybackState.Completed or _o5512 == Enum.PlaybackState.Cancelled
    if _o5513 or tick() >= (_o5510._ActiveTweenDeadline or 0) then
      _o5498:ClearActiveTween()
      return false
    end
    return true
  end
  function _o5498.ResetMovementState(_o5514)
    _o5498:ClearActiveTween()
    if Maid.NoclipPlayer then
      Maid.NoclipPlayer:Disconnect()
      Maid.NoclipPlayer = nil
    end
    _o5514._NoclipParts = {}
  end
  function _o5498.ProgressiveTeleport(_o5515, _o5516, _o5517, _o5518)
    if _o5498:HasLiveTween() then
      return
    end
    _o5515._LastIntentionalMove = tick()
    local _o5519 = Utility:GetCharacter()
    local _o5520 = _o5519 and _o5519:WaitForChild("HumanoidRootPart", 5)
    if not _o5520 then
      return
    end
    _o5498:NoclipPlayer(true)
    _o5498:CreateBodyClip()
    local _o5521 = _o5519:FindFirstChild("Humanoid")
    if _o5521 then
      _o5521:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
    end
    local _o5522 = (_o5516.Position - _o5520.Position).Magnitude
    if _o5522 <= 150 then
      _o5520.CFrame = _o5516
      return
    end
    local _o5523 = _o5522 / math.max(_o5518 or 145, 1)
    local _o5524 = TweenInfo.new(_o5523, Enum.EasingStyle.Linear)
    local _o5525, _o5526, _o5527 = Services.TweenService:Create(_o5520, _o5524, {CFrame = _o5516}), CFrame.new(_o5520.Position.X, _o5516.Position.Y, _o5520.Position.Z), math.abs(_o5516.Position.Y - _o5520.Position.Y)
    if _o5527 <= 100 then
      _o5498:SetActiveTween(_o5525, _o5523)
      _o5520.CFrame = _o5526
    else
      local _o5528 = _o5527 / 125
      local _o5529 = Services.TweenService:Create(_o5520, TweenInfo.new(_o5528, Enum.EasingStyle.Linear), {CFrame = _o5526})
      _o5498:SetActiveTween(_o5529, _o5528)
      _o5529:Play()
      _o5498:WaitForTween(_o5529, _o5520, _o5528)
      if not _o5515._ActiveTween or not _o5520.Parent then
        _o5498:ClearActiveTween()
        return
      end
      _o5498:SetActiveTween(_o5525, _o5523)
    end
    if _o5517 and _o5522 >= 3000 then
      if _o5521 then
        _o5521:ChangeState(15)
      end
      _o5520.CFrame = _o5516
      task.wait()
      _o5520.CFrame = _o5516
      Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint")
    end
    _o5525:Play()
    _o5498:WaitForTween(_o5525, _o5520, _o5523)
    _o5515._ActiveTween = nil
    _o5515._ActiveTweenDeadline = nil
    _o5498:NoclipPlayer(false)
    if not _o5520.Parent then
      return
    end
    if _o5521 then
      _o5521:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
    end
    local _o5530 = _o5520:FindFirstChild("BodyClip")
    if _o5530 then
      _o5530:Destroy()
    end
  end
  function _o5498.SendKey(_o5531, _o5532, _o5533)
    if not _o5532 then
      return
    end
    VirtualInputMachine:SendKeyEvent(true, _o5532, false, game)
    if _o5533 then
      task.wait(_o5533)
    end
    VirtualInputMachine:SendKeyEvent(false, _o5532, false, game)
  end
  function _o5498.InstantKillNearby(_o5534)
    for _o5535, _o5536 in pairs(Services.Workspace.Enemies:GetDescendants()) do
      if _o5536:FindFirstChild("Humanoid") and _o5536:FindFirstChild("HumanoidRootPart") and _o5536.Humanoid.Health > 0 then
        pcall(function()
          _o5536.Humanoid.Health = 0
          _o5536.HumanoidRootPart.CanCollide = false
          _o5536.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
          _o5536.HumanoidRootPart.Transparency = 1
          sethiddenproperty(Utility:GetPlayer(), "SimulationRadius", math.huge)
        end)
      end
    end
  end
  function _o5498.GetOffsetCFrame(_o5537, _o5538, _o5539, _o5540, _o5541)
    if not _o5541 then
      return _o5538.CFrame * CFrame.new(0, _o5540, _o5539)
    end
    local _o5542 = _o5538.Position - _o5538.CFrame.LookVector * _o5539 + Vector3.new(0, _o5540, 0)
    return CFrame.new(_o5542, _o5538.Position)
  end
  function _o5498.FindEnemySpawn(_o5543, _o5544)
    local _o5545 = Services.Workspace:FindFirstChild("_WorldOrigin")
    local _o5546 = _o5545 and _o5545:FindFirstChild("EnemySpawns")
    if not _o5546 then
      return nil
    end
    for _o5547, _o5548 in pairs(_o5546:GetChildren()) do
      if string.find(_o5548.Name, _o5544, 1, true) then
        return _o5548
      end
    end
    return nil
  end
  function _o5498.IsEnemyPresent(_o5549, _o5550)
    return Services.Workspace.Enemies:FindFirstChild(_o5550) ~= nil or Services.ReplicatedStorage:FindFirstChild(_o5550) ~= nil
  end
  function _o5498.FilterEnemiesByName(_o5551, _o5552, _o5553)
    local _o5554 = {}
    for _o5555, _o5556 in pairs(_o5552) do
      if _o5553[_o5556.Name] then
        table.insert(_o5554, _o5556)
      end
    end
    return _o5554
  end
  function _o5498.PickEnemy(_o5557, _o5558, _o5559, _o5560)
    local _o5561 = Utility:GetCharacter()
    local _o5562 = _o5561 and _o5561:FindFirstChild("HumanoidRootPart")
    if not _o5562 then
      return nil
    end
    local _o5563, _o5564 = math.huge
    for _o5565, _o5566 in pairs(_o5558) do
      local _o5567, _o5568 = _o5566:FindFirstChild("HumanoidRootPart"), _o5566:FindFirstChildOfClass("Humanoid")
      if _o5567 and _o5568 and _o5568.Health > 0 then
        local _o5569 = (_o5567.Position - _o5562.Position).Magnitude
        if not _o5559 or _o5569 <= _o5559 then
          local _o5570 = _o5560 and _o5568.Health or _o5569
          if _o5570 < _o5563 then
            _o5564, _o5563 = _o5566, _o5570
          end
        end
      end
    end
    return _o5564
  end
  function _o5498.GatherEnemies(_o5571, _o5572, _o5573)
    local _o5574 = _o5572 and _o5572:FindFirstChild("HumanoidRootPart")
    if not _o5574 or not isnetworkowner then
      return
    end
    for _o5575, _o5576 in pairs(Services.Workspace.Enemies:GetChildren()) do
      local _o5577, _o5578 = _o5576:FindFirstChild("HumanoidRootPart"), _o5576:FindFirstChildOfClass("Humanoid")
      if _o5576 ~= _o5572 and _o5576.Name == _o5572.Name and _o5577 and _o5578 and _o5578.Health > 0 and (_o5577.Position - _o5574.Position).Magnitude <= _o5573 and isnetworkowner(_o5577) then
        _o5577.CFrame = _o5574.CFrame
        _o5577.CanCollide = false
        _o5577.AssemblyLinearVelocity = Vector3.zero
      end
    end
  end
  function _o5498.GetHealthPercent(_o5579)
    local _o5580 = Utility:GetCharacter()
    local _o5581 = _o5580 and _o5580:FindFirstChildOfClass("Humanoid")
    if not _o5581 or _o5581.MaxHealth <= 0 then
      return nil
    end
    return _o5581.Health / _o5581.MaxHealth * 100
  end
  function _o5498.GetQuestProgress(_o5582)
    local _o5583 = Utility:GetPlayer().PlayerGui:FindFirstChild("Main")
    local _o5584 = _o5583 and _o5583:FindFirstChild("Quest")
    if not _o5584 or not _o5584.Visible then
      return nil
    end
    local _o5585 = _o5584:FindFirstChild("Container")
    local _o5586 = _o5585 and _o5585:FindFirstChild("QuestTitle")
    local _o5587 = _o5586 and _o5586:FindFirstChild("Title")
    if not _o5587 then
      return nil
    end
    local _o5588, _o5589 = _o5587.Text:match("%((%d+)/(%d+)%)")
    return _o5587.Text, tonumber(_o5588) or 0, tonumber(_o5589) or 0
  end
  function _o5498.ServerHop(_o5590, _o5591)
    local _o5592 = Utility:FindBestServer(game.PlaceId, {Method = _o5591 or "Balanced", ExcludeJobId = game.JobId, MaxPages = 3})
    if not _o5592 then
      return false
    end
    Utility:QueueScript(GameLoading)
    Services.TeleportService:TeleportToPlaceInstance(game.PlaceId, _o5592, Utility:GetPlayer())
    return true
  end
  function _o5498.FindEnemiesInRange(_o5593, _o5594, _o5595)
    _o5594 = _o5594 or 60
    local _o5596, _o5597 = {}, Utility:GetCharacter()
    if not _o5597 then
      return _o5596
    end
    local _o5598 = _o5597:FindFirstChild("HumanoidRootPart")
    if not _o5598 then
      return _o5596
    end
    local _o5599, _o5600 = _o5598.Position, nil
    for _o5601, _o5602 in pairs(Services.Workspace.Enemies:GetChildren()) do
      local _o5603 = false
      repeat
        if not _o5602:FindFirstChildOfClass("Humanoid") or _o5602.Humanoid.Health <= 0 then
          _o5603 = true
          break
        end
        local _o5604, _o5605 = _o5602:FindFirstChild("Head"), _o5602:FindFirstChild("HumanoidRootPart")
        if _o5604 and _o5605 and (_o5599 - _o5604.Position).Magnitude <= _o5594 then
          table.insert(_o5596, {_o5602, _o5604})
          if not _o5600 then
            _o5600 = _o5604
          end
        end
        _o5603 = true
      until true
      if not _o5603 then
        break
      end
    end
    if _o5595 then
      for _o5606, _o5607 in pairs(Services.Players:GetPlayers()) do
        if _o5607 ~= Utility:GetPlayer() and _o5607.Character then
          local _o5608 = _o5607.Character:FindFirstChild("Head")
          if _o5608 and (_o5599 - _o5608.Position).Magnitude <= _o5594 then
            table.insert(_o5596, {_o5607.Character, _o5608})
            if not _o5600 then
              _o5600 = _o5608
            end
          end
        end
      end
    end
    return _o5596, _o5600
  end
  function _o5498.GetAttackRemotes(_o5609)
    local _o5610, _o5611 = _o5609._RegisterAttack, _o5609._RegisterHit
    if _o5610 and _o5610.Parent and _o5611 and _o5611.Parent then
      return _o5610, _o5611
    end
    local _o5612 = Services.ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net")
    _o5610 = _o5612:WaitForChild("RE/RegisterAttack")
    _o5611 = _o5612:WaitForChild("RE/RegisterHit")
    _o5609._RegisterAttack, _o5609._RegisterHit = _o5610, _o5611
    return _o5610, _o5611
  end
  function _o5498.MobKillAura(_o5613, _o5614, _o5615)
    local _o5616, _o5617 = _o5613:FindEnemiesInRange(_o5614 or 65, _o5615)
    if #_o5616 == 0 or not _o5617 then
      return
    end
    local _o5618 = Utility:GetCharacter()
    if not _o5618 or not _o5618:FindFirstChildOfClass("Tool") then
      return
    end
    local _o5619, _o5620 = _o5613:GetAttackRemotes()
    _o5619:FireServer(1.0000000000000001e-009)
    _o5620:FireServer(_o5617, _o5616)
  end
  function _o5498.AutoClick(_o5621, _o5622)
    if not _o5622 then
      if Maid.AutoClick ~= nil then
        Maid.AutoClick:Disconnect()
      end
      Maid.AutoClick = nil
      return
    end
    if Maid.AutoClick ~= nil then
      return
    end
    Maid.AutoClick = Services.RunService.RenderStepped:Connect(function()
      VirtualInputMachine:SendMouseButtonEvent(0, 0, 0, true, game, 0)
      task.wait(0.01)
      VirtualInputMachine:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    end)
  end
  function _o5498.StopTween(_o5623)
    task.spawn(function()
      _o5498:ClearActiveTween()
      local _o5624 = Utility:GetCharacter().HumanoidRootPart
      _o5624.CFrame = _o5624.CFrame
      task.wait(0.5)
      _o5624.CFrame = _o5624.CFrame
      local _o5625 = _o5624:FindFirstChild("BodyClip")
      if _o5625 then
        _o5625:Destroy()
      end
    end)
  end
  function _o5498.NoclipPlayer(_o5626, _o5627)
    _o5626._NoclipParts = _o5626._NoclipParts or {}
    if not _o5627 then
      if Maid.NoclipPlayer then
        Maid.NoclipPlayer:Disconnect()
        Maid.NoclipPlayer = nil
      end
      for _o5628, _o5629 in pairs(_o5626._NoclipParts) do
        if _o5628 and _o5628:IsA("BasePart") then
          _o5628.CanCollide = true
        end
      end
      _o5626._NoclipParts = {}
      return
    end
    if Maid.NoclipPlayer then
      return
    end
    _o5626._NoclipParts = {}
    local _o5630 = Utility:GetCharacter()
    if not _o5630 then
      return
    end
    for _o5631, _o5632 in pairs(_o5630:GetDescendants()) do
      if _o5632:IsA("BasePart") and _o5632.CanCollide then
        _o5626._NoclipParts[_o5632] = true
      end
    end
    Maid.NoclipPlayer = Services.RunService.Stepped:Connect(function()
      for _o5633, _o5634 in pairs(_o5626._NoclipParts) do
        if _o5633.CanCollide then
          _o5633.CanCollide = false
        end
      end
    end)
  end
  function _o5498.PressSkills(_o5635, _o5636)
    for _o5637, _o5638 in pairs(_o5636) do
      if _o5638 then
        _o5498:SendKey(_o5637)
      end
    end
  end
  _o5498.WeaponToolTips = {Melee = "Melee", Sword = "Sword", Gun = "Gun", Fruit = "Blox Fruit"}
  function _o5498.EquipWeapon(_o5639, _o5640)
    local _o5641, _o5642 = _o5498.WeaponToolTips[_o5640], Utility:GetCharacter()
    local _o5643 = _o5642 and _o5642:FindFirstChildOfClass("Humanoid")
    if not _o5641 or not _o5643 or _o5639._EquipPending then
      return
    end
    local _o5644 = _o5642:FindFirstChildOfClass("Tool")
    if _o5644 and _o5644.ToolTip == _o5641 then
      return
    end
    local _o5645 = Utility:GetPlayer():FindFirstChildOfClass("Backpack")
    if not _o5645 then
      return
    end
    local _o5646
    for _o5647, _o5648 in ipairs(_o5645:GetChildren()) do
      if _o5648:IsA("Tool") and _o5648.ToolTip == _o5641 then
        _o5646 = _o5648
        break
      end
    end
    if not _o5646 then
      return
    end
    _o5639._EquipPending = true
    task.delay(0.10000000000000001, function()
      _o5639._EquipPending = false
      if _o5646.Parent == _o5645 and _o5643.Parent then
        _o5643:EquipTool(_o5646)
      end
    end)
  end
  function _o5498.GetSpawnedFruits(_o5649)
    local _o5650 = {}
    for _o5651, _o5652 in pairs(Services.Workspace:GetChildren()) do
      if _o5652:IsA("Model") and _o5652:FindFirstChild("Fruit") and table.find(BloxFruitsMemory.Fruits, _o5652.Name) then
        table.insert(_o5650, _o5652)
      end
    end
    return _o5650
  end
  function _o5498.GetAllChests(_o5653)
    local _o5654, _o5655 = {}, Services.Workspace:FindFirstChild("Map")
    if not _o5655 then
      return _o5654
    end
    for _o5656, _o5657 in pairs(_o5655:GetDescendants()) do
      if _o5657:IsA("BasePart") and string.find(_o5657.Name, "Chest") then
        table.insert(_o5654, _o5657)
      end
    end
    return _o5654
  end
  function _o5498.HasNearbyPlayer(_o5658, _o5659, _o5660)
    local _o5661 = Utility:GetPlayer()
    for _o5662, _o5663 in pairs(Services.Players:GetPlayers()) do
      local _o5664 = false
      repeat
        if _o5663 == _o5661 then
          _o5664 = true
          break
        end
        local _o5665 = _o5663.Character and _o5663.Character:FindFirstChild("HumanoidRootPart")
        if _o5665 and (_o5665.Position - _o5659).Magnitude <= _o5660 then
          return true
        end
        _o5664 = true
      until true
      if not _o5664 then
        break
      end
    end
    return false
  end
  function _o5498.GetNearestChest(_o5666, _o5667, _o5668)
    local _o5669 = Utility:GetCharacter()
    if not _o5669 or not _o5669:FindFirstChild("HumanoidRootPart") then
      return nil
    end
    local _o5670, _o5671, _o5672, _o5673 = _o5669.HumanoidRootPart, nil, math.huge, _o5498:GetAllChests()
    for _o5674, _o5675 in pairs(_o5673) do
      local _o5676 = false
      repeat
        if _o5668 and _o5668[_o5675] and tick() - _o5668[_o5675] < 10 then
          _o5676 = true
          break
        end
        if _o5675:GetAttribute("IsDisabled") then
          _o5676 = true
          break
        end
        if _o5667 and _o5498:HasNearbyPlayer(_o5675.Position, 40) then
          _o5676 = true
          break
        end
        local _o5677 = (_o5675.Position - _o5670.Position).Magnitude
        if _o5677 < _o5672 then
          _o5672 = _o5677
          _o5671 = _o5675
        end
        _o5676 = true
      until true
      if not _o5676 then
        break
      end
    end
    return _o5671, _o5672
  end
  function _o5498.HasFruit(_o5678)
    for _o5679, _o5680 in pairs(Utility:GetPlayer().Backpack:GetChildren()) do
      if _o5680:FindFirstChild("EatRemote") then
        return true
      end
    end
    local _o5681 = Utility:GetCharacter()
    if _o5681 then
      for _o5682, _o5683 in pairs(_o5681:GetChildren()) do
        if _o5683:FindFirstChild("EatRemote") then
          return true
        end
      end
    end
    return false
  end
  function _o5498.GetIsland(_o5684, _o5685)
    local _o5686 = Services.Workspace:WaitForChild("_WorldOrigin")
    if not _o5686 then
      return nil
    end
    local _o5687 = _o5686:FindFirstChild("Locations")
    if not _o5687 then
      return nil
    end
    return _o5687:FindFirstChild("Island " .. _o5685)
  end
  function _o5498.GetEnemyCount(_o5688)
    local _o5689 = 0
    for _o5690, _o5691 in pairs(Services.Workspace.Enemies:GetChildren()) do
      local _o5692 = false
      repeat
        if not _o5691:FindFirstChildOfClass("Humanoid") or _o5691.Humanoid.Health <= 0 then
          _o5692 = true
          break
        end
        local _o5693 = _o5691:FindFirstChild("Humanoid")
        if _o5693 and _o5693.Health > 0 then
          _o5689 = _o5689 + 1
        end
        _o5692 = true
      until true
      if not _o5692 then
        break
      end
    end
    return _o5689
  end
  function _o5498.IsInRaid(_o5694)
    local _o5695 = Services.Workspace:WaitForChild("_WorldOrigin")
    if not _o5695 then
      return false
    end
    local _o5696 = _o5695:FindFirstChild("Locations")
    if not _o5696 then
      return false
    end
    for _o5697 = 1, 5 do
      if _o5696:FindFirstChild("Island " .. _o5697) then
        return true
      end
    end
    return false
  end
  function _o5498.GetTrackedQuestName(_o5698)
    local _o5699 = Utility:GetPlayer().PlayerGui:FindFirstChild("TrackedQuestFrame")
    local _o5700 = _o5699 and _o5699:FindFirstChild("Frame")
    local _o5701 = _o5700 and _o5700:FindFirstChild("description")
    return _o5701 and _o5701.Text or _o5498:GetQuestProgress()
  end
  function _o5498.IsTrackedQuestFor(_o5702, _o5703)
    if _o5498:IsQuestPanelFor(_o5703) then
      return true
    end
    local _o5704 = Utility:GetPlayer().PlayerGui:FindFirstChild("TrackedQuestFrame")
    local _o5705 = _o5704 and _o5704:FindFirstChild("Frame")
    if not _o5705 then
      return false
    end
    local _o5706 = _o5705:FindFirstChild("description")
    if _o5706 and _o5706.Text == _o5703 then
      return true
    end
    local _o5707 = _o5705:FindFirstChild("header")
    local _o5708 = _o5707 and _o5707:FindFirstChild("textLabel")
    return _o5708 ~= nil and string.find(_o5708.Text, _o5703, 1, true) ~= nil
  end
  function _o5498.IsQuestPanelFor(_o5709, _o5710)
    local _o5711 = _o5498:GetQuestProgress()
    if not _o5711 then
      return false
    end
    return string.upper(_o5711):match("^DEFEAT %d+ " .. string.upper(_o5710):gsub("%p", "%%%0")) ~= nil
  end
  function _o5498.CreateBodyClip(_o5712)
    local _o5713 = Utility:GetCharacter()
    local _o5714 = _o5713 and _o5713:FindFirstChild("HumanoidRootPart")
    if _o5714 and not _o5714:FindFirstChild("BodyClip") then
      local _o5715 = Instance.new("BodyVelocity")
      _o5715.Name = "BodyClip"
      _o5715.Parent = _o5714
      _o5715.MaxForce = Vector3.new(10000, 10000, 10000)
      _o5715.Velocity = Vector3.new(0, 0, 0)
    end
  end
  function _o5498.DestroyBodyClip(_o5716)
    local _o5717 = Utility:GetCharacter()
    local _o5718 = _o5717 and _o5717:FindFirstChild("HumanoidRootPart")
    local _o5719 = _o5718 and _o5718:FindFirstChild("BodyClip")
    if _o5719 then
      _o5719:Destroy()
    end
  end
  function _o5498.StopSpectating(_o5720)
    if Maid.CurrentlySpectating then
      local _o5721, _o5722 = Services.Workspace.CurrentCamera, Utility:GetCharacter()
      if _o5722 and _o5722:FindFirstChild("Humanoid") then
        _o5721.CameraSubject = _o5722.Humanoid
      end
      Maid.CurrentlySpectating = nil
    end
  end
  function _o5498.ApplyBuso(_o5723, _o5724)
    local _o5725 = Utility:GetCharacter()
    if not _o5725 or _o5725:FindFirstChild("HasBuso") then
      return false
    end
    if tick() - _o5498.LastBuso <= (_o5724 or 3) then
      return false
    end
    _o5498.LastBuso = tick()
    Services.ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
    return true
  end
  if getgenv().BloxFruitsRespawnReset then
    getgenv().BloxFruitsRespawnReset:Disconnect()
  end
  getgenv().BloxFruitsRespawnReset = Services.Players.LocalPlayer.CharacterAdded:Connect(function()
    _o5498:ResetMovementState()
  end)
  return _o5498
end
_o4954["Games/Blox Fruits/Loader.lua"] = function(...)
  return function(_o5726)
    local _o5727 = {MainTabGroup = _o5726:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o5726:TabGroup({Name = "Player"}), ThirdTabGroup = _o5726:TabGroup({Name = "Miscellaneous"}), FourthTabGroup = _o5726:TabGroup({Name = "Utilities"}), FifthTabGroup = _o5726:TabGroup({Name = "Settings"})}
    local _o5728 = {AutoFarm = _o5727.MainTabGroup:Tab({Name = "Auto Farm", Image = "rbxassetid://10747363465"}), PvP = _o5727.MainTabGroup:Tab({Name = "PvP", Image = "rbxassetid://10734975692"}), QuestsAndShop = _o5727.MainTabGroup:Tab({Name = "Quests & Shop", Image = "rbxassetid://10734943448"}), Player = _o5727.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), RaidsChests = _o5727.SecondaryTabGroup:Tab({Name = "Raids & Chests", Image = "rbxassetid://10709782939"}), Fruits = _o5727.SecondaryTabGroup:Tab({Name = "Fruits", Image = "rbxassetid://10709761889"}), Teleport = _o5727.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Universal = _o5727.SecondaryTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o5727.SecondaryTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), Visuals = _o5727.ThirdTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Miscellaneous = _o5727.ThirdTabGroup:Tab({Name = "Miscellaneous", Image = "rbxassetid://10709810463"}), Server = _o5727.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o5727.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o5727.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o5727.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o5729 = {["Auto Boss Farm"] = _o5728.AutoFarm:Section({Side = "Right"}), ["Select Weapon"] = _o5728.AutoFarm:Section({Side = "Right"}), ["Auto Farm"] = _o5728.AutoFarm:Section({Side = "Left"}), ["Mastery"] = _o5728.AutoFarm:Section({Side = "Right"}), ["Auto Kill"] = _o5728.PvP:Section({Side = "Left"}), ["Spectate"] = _o5728.PvP:Section({Side = "Left"}), ["Universal Aimbot"] = _o5728.PvP:Section({Side = "Right", DisplayTitle = "Aimbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o5728.PvP:Section({Side = "Left", DisplayTitle = "Flickbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Sea One Quests"] = _o5728.QuestsAndShop:Section({Side = "Left"}), ["Sea Two Quests"] = _o5728.QuestsAndShop:Section({Side = "Left"}), ["Sea Three Quests"] = _o5728.QuestsAndShop:Section({Side = "Left"}), ["Sea Beast Farming"] = _o5728.QuestsAndShop:Section({Side = "Right"}), ["Purchase Fighting Styles"] = _o5728.QuestsAndShop:Section({Side = "Right"}), ["Purchase Weapons"] = _o5728.QuestsAndShop:Section({Side = "Right"}), ["Purchase Addons"] = _o5728.QuestsAndShop:Section({Side = "Right"}), ["Client Movement"] = _o5728.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o5728.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o5728.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Flame Raid"] = _o5728.RaidsChests:Section({Side = "Left"}), ["Chest Farm"] = _o5728.RaidsChests:Section({Side = "Right"}), ["Fruit Cheats"] = _o5728.Fruits:Section({Side = "Left"}), ["Fruits In Server"] = _o5728.Fruits:Section({Side = "Right"}), ["Fruit Notifications"] = _o5728.Fruits:Section({Side = "Right"}), ["All World Teleports"] = _o5728.Teleport:Section({Side = "Left"}), ["Island Teleports"] = _o5728.Teleport:Section({Side = "Left"}), ["Teleport Method"] = _o5728.Teleport:Section({Side = "Right"}), ["Teleport To Players"] = _o5728.Teleport:Section({Side = "Right"}), ["Player Flinging"] = _o5728.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o5728.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o5728.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o5728.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o5728.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o5728.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o5728.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o5728.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o5728.Preferences:Section({Side = "Right"}), ["Extrasensory Perception"] = _o5728.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o5728.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o5728.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Perception Options"] = _o5728.Visuals:Section({Side = "Right"}), ["Player Features"] = _o5728.Miscellaneous:Section({Side = "Left"}), ["Auto Trainer"] = _o5728.Miscellaneous:Section({Side = "Right"}), ["Session"] = _o5728.Server:Section({Side = "Left"}), ["Server Information"] = _o5728.Server:Section({Side = "Left"}), ["Player Information"] = _o5728.Server:Section({Side = "Left"}), ["Staff Watch"] = _o5728.Server:Section({Side = "Right"}), ["Server Logs"] = _o5728.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o5728.Server:Section({Side = "Right"}), ["Developer Mode"] = _o5728.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o5728.Debug:Section({Side = "Right"}), ["Log Reports"] = _o5728.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o5728.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o5728.Settings:Section({Side = "Right"})}
    return {TabGroups = _o5727, AvailableTabs = _o5728, Sections = _o5729}
  end
end
_o4954["Games/Blox Fruits/Pre.lua"] = function(...)
  getgenv().BloxFruitsUtility = require("Games/Blox Fruits/Library/BloxFruitsUtility.lua")
  getgenv().BloxFruitsMemory = require("Games/Blox Fruits/Library/BloxFruitsMemory.lua")
end
if type(_o4952) == "function" then
  _o4952(_o4954, _o4953, _o4955, _o4956)
end
return true
