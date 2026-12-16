local _o6803 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o6804 = {}
local _o6805 = {}
local _o6806 = {["Games/TYPE SOUL/Features/Boss Raid Farm.lua"] = "Boss Raid Farm", ["Games/TYPE SOUL/Features/Farming Options.lua"] = "Farming Options", ["Games/TYPE SOUL/Features/Level Farm.lua"] = "Level Farm", ["Games/TYPE SOUL/Features/Miscellaneous.lua"] = "Miscellaneous", ["Games/TYPE SOUL/Features/Sensory Options.lua"] = "Sensory Options"}
local _o6807 = {["Games/TYPE SOUL/Features/Boss Raid Farm.lua"] = {}, ["Games/TYPE SOUL/Features/Farming Options.lua"] = {"fireclickdetector"}, ["Games/TYPE SOUL/Features/Level Farm.lua"] = {}, ["Games/TYPE SOUL/Features/Miscellaneous.lua"] = {}, ["Games/TYPE SOUL/Features/Sensory Options.lua"] = {}}
_o6805["Games/TYPE SOUL/Addons/AutoFarmAddon.lua"] = function(...)
  return {GetEnemies = function()
    return TypeSoulUtility:ReturnEntitiesNearOwnedMission()
  end, GetFarmCFrame = function(_o6808)
      local _o6809 = NonomyLibrary:ReturnFeatures()
      return TypeSoulUtility:GetFarmHoverCFrame(_o6808, _o6809["Farm_X-Offset"]:GetValue(), _o6809["Farm_Y-Offset"]:GetValue())
    end, MoveMethod = function(_o6810)
        TypeSoulUtility:MoveToFarmCFrame(_o6810)
      end, OnAttackTick = function(_o6811)
          TypeSoulUtility:ExecuteIfUnconscious(_o6811)
        end, DamageEnemyMethod = function(_o6812)
            local _o6813 = NonomyLibrary:ReturnFeatures()
            TypeSoulUtility:DamageFarmTarget(_o6812, _o6813["Auto_Use_Skill"].State and Utility:OptionSelected(_o6813["Skill_Choices"]:GetOptions()) or nil)
          end, ResolveGoal = function()
              return TypeSoulUtility:ResolveMissionGiver()
            end, IsQuestActive = function()
                return TypeSoulUtility:IsQueuedInMission()
              end, GrabQuestMethod = function(_o6814)
                  TypeSoulUtility:ClaimMission(_o6814)
                end, ShouldAbort = function(_o6815)
                    if not _o6815 then
                      return false
                    end
                    return not TypeSoulUtility:IsQueuedInMission()
                  end, PreTick = function()
                      TypeSoulUtility:AvoidRogueMission()
                    end, OnNoTarget = function(_o6816)
                        if not _o6816 then
                          return
                        end
                        TypeSoulUtility:NavigateToActiveMission()
                      end, OnStart = function()
                          TypeSoulUtility:ResetFarmState()
                        end, OnStop = function()
                            TypeSoulUtility:CleanupFarmState()
                          end}
end
_o6805["Games/TYPE SOUL/Features/Boss Raid Farm.lua"] = function(...)
  local _o6817 = "Boss Raid Farm"
  Sections[_o6817]:Toggle({Name = "Auto Farm Bosses", KeybindEnabled = true, Default = false, Callback = function(_o6818)
  end}, "WriteHere")
  Sections[_o6817]:Divider()
  Sections[_o6817]:Dropdown({Name = "Boss Choices", Multi = true, Required = true, Search = true, Options = TypeSoulUtility:ReturnAllBosses(), Default = {}, Callback = function(_o6819)
  end}, "WriteHere")
  Sections[_o6817]:Divider()
  Sections[_o6817]:Toggle({Name = "Player Proximity", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o6820)
  end}, "WriteHere")
  Sections[_o6817]:Toggle({Name = "Unavailability Hop", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o6821)
  end}, "WriteHere")
  Sections[_o6817]:Divider()
  Sections[_o6817]:Slider({Name = "Proximity Range", Default = 0, PremiumFeature = true, Minimum = 0, Maximum = 25, DisplayMethod = "Round", Callback = function(_o6822)
  end}, "WriteHere")
  Sections[_o6817]:Slider({Name = "Hop Delay", Default = 0, PremiumFeature = true, Minimum = 0, Maximum = 25, DisplayMethod = "Round", Callback = function(_o6823)
  end}, "WriteHere")
  Sections[_o6817]:Divider()
  Sections[_o6817]:SubLabel({Name = "There's no need to use Player Proximity or Unavailability Hop using these features."})
  Sections[_o6817]:Toggle({Name = "Safe Mode", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o6824)
  end}, "WriteHere")
end
_o6805["Games/TYPE SOUL/Features/Farming Options.lua"] = function(...)
  local _o6825 = "Farming Options"
  Sections[_o6825]:SubLabel({Name = "These farm toggles also provide security, meaning you'll never get detected and it'll stay away from players."})
  Sections[_o6825]:Toggle({Name = "Auto Meditate Farm", KeybindEnabled = true, Default = false, Callback = function(_o6826)
    if _o6826 then
      Maid.AutoMeditateEnabled = true
      task.spawn(function()
        local _o6827 = TypeSoulUtility:FindSafestSpot(500)
        if _o6827 then
          TypeSoulUtility:GotoPosition(_o6827)
          task.wait(1)
        end
        TypeSoulUtility:PrepareAndMeditate()
      end)
      Maid.MeditateScanConnection = task.spawn(function()
        local _o6828 = tick()
        while Maid.AutoMeditateEnabled do
          local _o6829 = false
          repeat
            task.wait(1)
            if not Maid.AutoMeditateEnabled then
              break
            end
            local _o6830, _o6831 = tick(), Utility:GetCharacter()
            if not _o6831 then
              _o6829 = true
              break
            end
            local _o6832 = _o6831:GetAttribute("CurrentState")
            if _o6832 ~= "Meditate" and not Maid.IsRelocating then
              if _o6832 == "WeaponDrawn" then
                Utility:GetCharacter():WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Meditate"):FireServer()
              elseif _o6832 == "Idle" then
                TypeSoulUtility:PrepareAndMeditate()
              end
            end
            local _o6833 = false
            if not TypeSoulUtility:IsPositionSafe(75) then
              _o6833 = true
            elseif _o6830 - _o6828 >= 30 then
              _o6828 = _o6830
              if not TypeSoulUtility:IsPositionSafe(150) then
                _o6833 = true
              end
            end
            if _o6833 and Maid.AutoMeditateEnabled then
              Maid.IsRelocating = true
              if _o6832 == "Meditate" then
                Utility:GetCharacter():WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Meditate"):FireServer()
                task.wait(0.5)
              end
              local _o6834 = TypeSoulUtility:FindSafestSpot(500)
              if _o6834 then
                TypeSoulUtility:GotoPosition(_o6834)
                task.wait(2)
                if Maid.AutoMeditateEnabled then
                  TypeSoulUtility:PrepareAndMeditate()
                end
              else
                if Maid.AutoMeditateEnabled then
                  TypeSoulUtility:PrepareAndMeditate()
                end
              end
              Maid.IsRelocating = false
              _o6828 = tick()
            end
            _o6829 = true
          until true
          if not _o6829 then
            break
          end
        end
      end)
    else
      Maid.AutoMeditateEnabled = false
      Maid.IsRelocating = false
      local _o6835 = Utility:GetCharacter()
      if _o6835 and _o6835:GetAttribute("CurrentState") == "Meditate" then
        Utility:GetCharacter():WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Meditate"):FireServer()
      end
      Utility:KillMaidInstance("MeditateScanConnection")
    end
  end}, "AutoMeditateFarm")
  Sections[_o6825]:Toggle({Name = "Auto Obtain Shikai", KeybindEnabled = true, Default = false, Callback = function(_o6836)
    if _o6836 then
      Maid.AutoObtainShikaiEnabled = true
      task.spawn(function()
        local _o6837 = TypeSoulUtility:FindSafestSpot(500)
        if _o6837 then
          TypeSoulUtility:GotoPosition(_o6837)
          task.wait(1)
        end
        if not Maid.AutoObtainShikaiEnabled then
          return
        end
        local _o6838 = Utility:GetCharacter()
        if not _o6838 then
          return
        end
        local _o6839 = _o6838:GetAttribute("CurrentState")
        if _o6839 ~= "WeaponDrawn" and _o6839 ~= "Meditate" then
          Utility:GetCharacter():WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Weapon"):FireServer()
          task.wait(0.5)
        end
        if not Maid.AutoObtainShikaiEnabled then
          return
        end
        local _o6840, _o6841 = false, 0
        while not _o6840 and Maid.AutoObtainShikaiEnabled do
          _o6841 = _o6841 + 1
          local _o6842 = Utility:GetHumanoidRootPart()
          if not _o6842 then
            break
          end
          local _o6843 = _o6842.Position
          if Utility:GetCharacter():GetAttribute("CurrentState") ~= "Meditate" then
            Utility:GetCharacter():WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Meditate"):FireServer()
          end
          local _o6844, _o6845, _o6846 = false, tick(), 10
          while not _o6844 and Maid.AutoObtainShikaiEnabled and tick() - _o6845 < _o6846 do
            task.wait(0.10000000000000001)
            local _o6847 = Utility:GetHumanoidRootPart()
            if _o6847 then
              local _o6848 = _o6847.Position
              local _o6849 = (_o6848 - _o6843).Magnitude
              if _o6849 > 500 then
                _o6844 = true
                task.wait(1)
                if TypeSoulUtility:CheckForInnerWorld() then
                  local _o6850 = TypeSoulUtility:RetrieveInnerWorld()
                  if _o6850 then
                    _o6840 = true
                    task.wait(0.5)
                    local _o6851 = TypeSoulUtility:ReturnClosestEntity()
                    if _o6851 then
                      local _o6852 = _o6851:FindFirstChild("HumanoidRootPart") or _o6851:FindFirstChildWhichIsA("BasePart")
                      if _o6852 then
                        TypeSoulUtility:GotoPosition(_o6852.Position)
                        local _o6853 = 0
                        while Maid.AutoObtainShikaiEnabled do
                          _o6853 = _o6853 + 1
                          local _o6854 = _o6851:FindFirstChildWhichIsA("ClickDetector", true)
                          if not _o6854 then
                            break
                          end
                          fireclickdetector(_o6854)
                          task.wait(0.5)
                          local _o6855 = Utility:GetPlayer()
                          local _o6856 = _o6855:FindFirstChildWhichIsA("RemoteEvent")
                          if _o6856 then
                            _o6856:FireServer("Yes")
                          end
                          task.wait(0.5)
                        end
                        if Maid.AutoObtainShikaiEnabled and _o6851 then
                          local _o6857 = 0
                          Maid.KillEntityConnection = Services.RunService.Heartbeat:Connect(function()
                            local _o6858 = NonomyLibrary:ReturnFeatures()
                            if tick() - _o6857 >= 0.10000000000000001 then
                              _o6857 = tick()
                              TypeSoulUtility:DamageFarmTarget(_o6851, _o6858["Auto_Use_Skill"].State and Utility:OptionSelected(_o6858["Skill_Choices"]:GetOptions()) or nil)
                            end
                            TypeSoulUtility:ExecuteIfUnconscious(_o6851)
                            if not TypeSoulUtility:HoldAboveEntity(_o6851, _o6858["Farm_X-Offset"]:GetValue(), _o6858["Farm_Y-Offset"]:GetValue()) then
                              Utility:KillMaidInstance("KillEntityConnection")
                              Utility:KillMaidInstance("Gripping")
                            end
                          end)
                          local _o6859, _o6860 = nil, false
                          _o6859 = Services.RunService.Heartbeat:Connect(function()
                            if _o6860 then
                              return
                            end
                            if _o6851 and _o6851:GetAttribute("CurrentState") == "Unconscious" then
                              _o6860 = true
                              if _o6859 and _o6859.Connected then
                                _o6859:Disconnect()
                                _o6859 = nil
                              end
                              Utility:KillMaidInstance("KillEntityConnection")
                              Utility:KillMaidInstance("Gripping")
                              local _o6861 = _o6851:FindFirstChild("HumanoidRootPart") or _o6851:FindFirstChildWhichIsA("BasePart")
                              if _o6861 then
                                for _o6862 = 1, 3 do
                                  TypeSoulUtility:GotoPosition(_o6861.Position)
                                  task.wait(0.29999999999999999)
                                end
                              end
                              Utility:GetCharacter():WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Execute"):FireServer()
                            end
                            if not _o6851 or not _o6851:FindFirstChild("Humanoid") or _o6851.Humanoid.Health <= 0 then
                              if _o6859 and _o6859.Connected then
                                _o6859:Disconnect()
                                _o6859 = nil
                              end
                            end
                          end)
                          repeat
                            task.wait(0.5)
                          until not _o6851 or not _o6851:FindFirstChild("Humanoid") or _o6851.Humanoid.Health <= 0 or not Maid.AutoObtainShikaiEnabled
                          if _o6859 and _o6859.Connected then
                            _o6859:Disconnect()
                            _o6859 = nil
                          end
                          Utility:KillMaidInstance("KillEntityConnection")
                          Utility:KillMaidInstance("Gripping")
                          Utility:KillMaidInstance("BodyPosition")
                          Utility:KillMaidInstance("CreatedTween")
                          if Maid.OriginalCollisions then
                            for _o6863, _o6864 in pairs(Maid.OriginalCollisions) do
                              if _o6863 and _o6863:IsA("BasePart") then
                                _o6863.CanCollide = _o6864
                              end
                            end
                            Maid.OriginalCollisions = nil
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
          if not _o6844 and not _o6840 and Maid.AutoObtainShikaiEnabled then
            Utility:GetCharacter():WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Meditate"):FireServer()
            task.wait(0.5)
          end
        end
        Maid.AutoObtainShikaiEnabled = false
      end)
    else
      Maid.AutoObtainShikaiEnabled = false
      local _o6865 = Utility:GetCharacter()
      if _o6865 and _o6865:GetAttribute("CurrentState") == "Meditate" then
        Utility:GetCharacter():WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Meditate"):FireServer()
      end
      Utility:KillMaidInstance("KillEntityConnection")
      Utility:KillMaidInstance("Gripping")
      Utility:KillMaidInstance("BodyPosition")
      Utility:KillMaidInstance("CreatedTween")
      if Maid.OriginalCollisions then
        for _o6866, _o6867 in pairs(Maid.OriginalCollisions) do
          if _o6866 and _o6866:IsA("BasePart") then
            _o6866.CanCollide = _o6867
          end
        end
        Maid.OriginalCollisions = nil
      end
    end
  end}, "AutoObtainShikai")
  Sections[_o6825]:Divider()
  Sections[_o6825]:Toggle({Name = "Auto Roll Element", KeybindEnabled = true, Default = false, Callback = function(_o6868)
    if _o6868 then
      Maid.AutoRollElementEnabled = true
      task.spawn(function()
        while Maid.AutoRollElementEnabled do
          local _o6869 = false
          repeat
            local _o6870 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["ElementChoices"]:GetOptions())
            if not _o6870 or #_o6870 == 0 then
              task.wait(1)
              _o6869 = true
              break
            end
            local _o6871 = TypeSoulUtility:ReturnCurrentElement()
            if _o6871 then
              local _o6872, _o6873 = false, _o6871:lower():gsub("%s+", ""):gsub("[%p]", "")
              for _o6874, _o6875 in ipairs(_o6870) do
                local _o6876 = _o6875:lower():gsub("%s+", ""):gsub("[%p]", "")
                if _o6873:find(_o6876, 1, true) or _o6876:find(_o6873, 1, true) then
                  _o6872 = true
                  break
                end
                local _o6877, _o6878 = math.min(#_o6873, #_o6876), math.max(#_o6873, #_o6876)
                if _o6877 / _o6878 >= 0.69999999999999996 and _o6873:sub(1, _o6877) == _o6876:sub(1, _o6877) then
                  _o6872 = true
                  break
                end
              end
              if not _o6872 then
                TypeSoulUtility:RerollElement()
                task.wait(2)
              else
                task.wait(1)
              end
            else
              task.wait(1)
            end
            _o6869 = true
          until true
          if not _o6869 then
            break
          end
        end
      end)
    else
      Maid.AutoRollElementEnabled = false
    end
  end}, "AutoRollElement")
  Sections[_o6825]:Dropdown({Name = "Element Choices", Multi = true, Required = true, Search = true, Options = TypeSoulUtility:ReturnAllElements(), Default = {}, Callback = function(_o6879)
  end}, "ElementChoices")
  Sections[_o6825]:Divider()
  Sections[_o6825]:Toggle({Name = "Auto Roll Weapon", KeybindEnabled = true, Default = false, Callback = function(_o6880)
    if _o6880 then
      Maid.AutoRollWeaponEnabled = true
      task.spawn(function()
        while Maid.AutoRollWeaponEnabled do
          local _o6881 = false
          repeat
            local _o6882 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Weapon_Choices"]:GetOptions())
            if not _o6882 or #_o6882 == 0 then
              task.wait(1)
              _o6881 = true
              break
            end
            local _o6883 = TypeSoulUtility:ReturnCurrentWeapon()
            if _o6883 then
              local _o6884, _o6885 = false, _o6883:lower():gsub("%s+", ""):gsub("[%p]", "")
              for _o6886, _o6887 in ipairs(_o6882) do
                local _o6888 = _o6887:lower():gsub("%s+", ""):gsub("[%p]", "")
                if _o6885:find(_o6888, 1, true) or _o6888:find(_o6885, 1, true) then
                  _o6884 = true
                  break
                end
                local _o6889, _o6890 = math.min(#_o6885, #_o6888), math.max(#_o6885, #_o6888)
                if _o6889 / _o6890 >= 0.69999999999999996 and _o6885:sub(1, _o6889) == _o6888:sub(1, _o6889) then
                  _o6884 = true
                  break
                end
              end
              if not _o6884 then
                TypeSoulUtility:RerollWeapon()
                task.wait(2)
              else
                task.wait(1)
              end
            else
              task.wait(1)
            end
            _o6881 = true
          until true
          if not _o6881 then
            break
          end
        end
      end)
    else
      Maid.AutoRollWeaponEnabled = false
    end
  end}, "AutoRollWeapon")
  Sections[_o6825]:Dropdown({Name = "Weapon Choices", Multi = true, Required = true, Search = true, Options = TypeSoulUtility:ReturnAllWeapons(), Default = {}, Callback = function(_o6891)
  end}, "WeaponChoices")
end
_o6805["Games/TYPE SOUL/Features/Level Farm.lua"] = function(...)
  local _o6892 = "Level Farm"
  Sections[_o6892]:Toggle({Name = "Auto Farm Level", KeybindEnabled = true, Default = false, Callback = function(_o6893)
    if not _o6893 then
      Utility:KillMaidInstance("AutoFarmLevel")
      return
    end
    Maid.AutoFarmLevel = AutoFarmLibrary.Initialize(TypeSoulUtility:BuildFarmOptions(true), Utility:LoadAddon("AutoFarmAddon"))
    Maid.AutoFarmLevel.Start()
  end}, "WriteHere")
  Sections[_o6892]:Toggle({Name = "Auto Farm Closest", KeybindEnabled = true, Default = false, Callback = function(_o6894)
    if not _o6894 then
      Utility:KillMaidInstance("AutoFarmClosest")
      return
    end
    Maid.AutoFarmClosest = AutoFarmLibrary.Initialize(TypeSoulUtility:BuildFarmOptions(false), Utility:LoadAddon("AutoFarmAddon"))
    Maid.AutoFarmClosest.Start()
  end}, "Auto_Farm_Closest")
  Sections[_o6892]:Divider()
  Sections[_o6892]:Dropdown({Name = "Farming Type", PremiumFeature = true, Options = {"Normal", "Safe"}, Default = 1, Callback = function(_o6895)
  end}, "WriteHere")
  Sections[_o6892]:Dropdown({Name = "Farming Priority", PremiumFeature = true, Options = {"Missions", "Division Duty"}, Default = 1, Callback = function(_o6896)
  end}, "WriteHere")
  Sections[_o6892]:Divider()
  Sections[_o6892]:Slider({Name = "Farm X-Offset", Default = 0, Minimum = -50, Maximum = 50, DisplayMethod = "Round", Callback = function(_o6897)
  end}, "WriteHere")
  Sections[_o6892]:Slider({Name = "Farm Y-Offset", Default = -8, Minimum = -50, Maximum = 50, DisplayMethod = "Tenths", Callback = function(_o6898)
  end}, "WriteHere")
  Sections[_o6892]:Divider()
  Sections[_o6892]:Toggle({Name = "Auto Use Skill", KeybindEnabled = true, Default = false, Callback = function(_o6899)
  end}, "WriteHere")
  Sections[_o6892]:Dropdown({Name = "Skill Choices", Multi = true, Required = true, Search = true, Options = {"Critical", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Zero", "Minus", "Equals"}, Default = {"Critical"}, Callback = function(_o6900)
  end}, "WriteHere")
end
_o6805["Games/TYPE SOUL/Features/Miscellaneous.lua"] = function(...)
  local _o6901 = "Miscellaneous"
  Sections[_o6901]:Button({Name = "Teleport To Mission", KeybindEnabled = true, Callback = function()
    TypeSoulUtility:GotoPosition(TypeSoulUtility:ReturnClosestMissionGiver():FindFirstChildWhichIsA("BasePart").Position)
  end}, "WriteHere")
  Sections[_o6901]:Button({Name = "Teleport To Entity", KeybindEnabled = true, Callback = function()
    TypeSoulUtility:GotoPosition(TypeSoulUtility:ReturnClosestEntity():FindFirstChildWhichIsA("BasePart").Position)
  end}, "WriteHere")
  Sections[_o6901]:Divider()
  Sections[_o6901]:Button({Name = "Redeem All Codes", KeybindEnabled = true, Callback = function()
    for _o6902, _o6903 in pairs(TypeSoulUtility:ReturnAllCodes()) do
      warn(_o6903)
      Utility:GetCharacter():WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Codes"):InvokeServer(_o6903)
      task.wait(1)
    end
  end}, "WriteHere")
end
_o6805["Games/TYPE SOUL/Features/Sensory Options.lua"] = function(...)
  local _o6904 = "Sensory Options"
  Sections[_o6904]:Toggle({Name = "Perception Entities", KeybindEnabled = true, Default = false, Callback = function(_o6905)
    if _o6905 then
      Maid.EntitiesControllers = {}
      TypeSoulUtility:TrackEntities(Maid.EntitiesControllers)
      Maid.EntitiesMonitor = Services.RunService.Heartbeat:Connect(function()
        TypeSoulUtility:TrackEntities(Maid.EntitiesControllers)
      end)
    else
      Utility:KillMaidInstance("EntitiesMonitor")
      TypeSoulUtility:ClearTrackedEntities(Maid.EntitiesControllers)
      Maid.EntitiesControllers = {}
    end
  end}, "Perception_Mobs")
  Sections[_o6904]:Dropdown({Name = "Entity Options", Multi = false, Required = true, Options = {}, Default = 1, Callback = function(_o6906)
  end}, "WriteHere")
  Sections[_o6904]:Divider()
  Sections[_o6904]:Toggle({Name = "Perception Mission Boards", KeybindEnabled = true, Default = false, Callback = function(_o6907)
    if _o6907 then
      local _o6908 = Services.Workspace:FindFirstChild("Effects")
      if not _o6908 then
        return
      end
      Maid.MissionBoardControllers = {}
      for _o6909, _o6910 in pairs(_o6908:GetChildren()) do
        if _o6910.Name:find("MissionBoard") and _o6910:IsA("BasePart") then
          local _o6911 = PerceptionLibrary.AddCustomEntity(_o6910, {ShowName = true, ChosenName = "Mission Board", ShowDistance = true, ShowBoxes = true, DefaultESPColor = Color3.fromRGB(200, 200, 105)})
          table.insert(Maid.MissionBoardControllers, _o6911)
        end
      end
    else
      if Maid.MissionBoardControllers then
        for _o6912, _o6913 in pairs(Maid.MissionBoardControllers) do
          _o6913.Disable()
        end
        Maid.MissionBoardControllers = {}
      end
    end
  end}, "Perception_Mission_Boards")
end
_o6805["Games/TYPE SOUL/Library/TypeSoulUtility.lua"] = function(...)
  local _o6914 = {}
  _o6914.TrackedEntities = {}
  local _o6915, _o6916, _o6917, _o6918, _o6919, _o6920, _o6921, _o6922, _o6923 = {SkillIndex = 1, CachedMissionGiver = nil, OwnedMission = nil}, Color3.fromRGB(255, 255, 255), Color3.fromRGB(176, 86, 86), 50, 60, 400, 3, "Rogue Shinigami", false
  function _o6914.HookMissionEvents(_o6924)
    if _o6923 then
      return
    end
    _o6923 = true
    local _o6925 = Services.ReplicatedStorage.Remotes:FindFirstChild("ClientEffects")
    if not _o6925 then
      return
    end
    _o6925.OnClientEvent:Connect(function(_o6926, _o6927, _o6928, _o6929)
      if typeof(_o6928) ~= "table" or _o6928.Skill ~= "MissionFound" then
        return
      end
      if typeof(_o6929) == "table" and typeof(_o6929.Object) == "Instance" then
        _o6915.OwnedMission = _o6929.Object
      end
    end)
  end
  function _o6914.ReturnAllMissionGivers(_o6930)
    local _o6931 = {}
    for _o6932, _o6933 in pairs(workspace.NPCs.MissionNPC:GetChildren()) do
      if _o6933:FindFirstChildWhichIsA("BasePart") then
        table.insert(_o6931, _o6933)
      end
    end
    return _o6931
  end
  function _o6914.ReturnClosestMissionGiver(_o6934)
    local _o6935, _o6936, _o6937 = math.huge, nil, Utility:GetHumanoidRootPart()
    while not _o6937 do
      task.wait(0.5)
      _o6937 = Utility:GetHumanoidRootPart()
    end
    for _o6938, _o6939 in ipairs(_o6934:ReturnAllMissionGivers()) do
      local _o6940 = _o6939:FindFirstChildWhichIsA("BasePart")
      if _o6940 then
        local _o6941 = (_o6940.Position - _o6937.Position).Magnitude
        if _o6941 < _o6935 then
          _o6935 = _o6941
          _o6936 = _o6939
        end
      end
    end
    return _o6936
  end
  function _o6914.ReturnAllMissions(_o6942)
    local _o6943 = {}
    for _o6944, _o6945 in pairs(workspace.Missions:GetChildren()) do
      table.insert(_o6943, _o6945)
    end
    return _o6943
  end
  function _o6914.ReturnClosestMission(_o6946)
    local _o6947, _o6948, _o6949 = math.huge, nil, Utility:GetHumanoidRootPart()
    while not _o6949 do
      task.wait(0.5)
      _o6949 = Utility:GetHumanoidRootPart()
    end
    for _o6950, _o6951 in pairs(_o6946:ReturnAllMissions()) do
      local _o6952 = _o6951:FindFirstChildWhichIsA("BasePart")
      if _o6952 then
        local _o6953 = (_o6952.Position - _o6949.Position).Magnitude
        if _o6953 < _o6947 then
          _o6947 = _o6953
          _o6948 = _o6951
        end
      end
    end
    return _o6948
  end
  function _o6914.ReturnAllEntities(_o6954)
    local _o6955 = {}
    for _o6956, _o6957 in pairs(workspace.Entities:GetChildren()) do
      local _o6958 = false
      repeat
        if _o6957 == Utility:GetCharacter() or Services.Players:GetPlayerFromCharacter(_o6957) or not _o6957:FindFirstChild("Humanoid") or not _o6957.PrimaryPart or _o6957:GetAttribute("EntityType") == "Visored" then
          _o6958 = true
          break
        end
        table.insert(_o6955, _o6957)
        _o6958 = true
      until true
      if not _o6958 then
        break
      end
    end
    return _o6955
  end
  function _o6914.FindMissionSpawnPart(_o6959, _o6960)
    local _o6961 = _o6960:FindFirstChild("HollowSpawn")
    if _o6961 then
      return _o6961
    end
    for _o6962, _o6963 in pairs(_o6960:GetChildren()) do
      if _o6963:IsA("BasePart") and _o6963.Name ~= "PlayerTP" then
        return _o6963
      end
    end
    return _o6960:FindFirstChildWhichIsA("BasePart")
  end
  function _o6914.FindActiveMissionZone(_o6964)
    local _o6965 = Utility:GetHumanoidRootPart()
    if not _o6965 then
      return nil
    end
    local _o6966 = Utility:GetUserInterface()
    local _o6967 = _o6966:FindFirstChild("QueueUI")
    local _o6968 = _o6967 and _o6967:FindFirstChild("MissionHolder")
    local _o6969 = _o6968 and _o6968:FindFirstChild("missionTitle")
    local _o6970, _o6971, _o6972 = _o6969 and _o6969.Text, math.huge
    for _o6973, _o6974 in pairs(_o6964:ReturnAllMissions()) do
      local _o6975 = not _o6970 or _o6974.Name == _o6970
      if _o6975 and _o6974:GetAttribute("Active") then
        local _o6976 = _o6974:FindFirstChildWhichIsA("BasePart")
        if _o6976 then
          local _o6977 = (_o6976.Position - _o6965.Position).Magnitude
          if _o6977 < _o6971 then
            _o6971 = _o6977
            _o6972 = _o6974
          end
        end
      end
    end
    return _o6972
  end
  function _o6914.ReturnOwnedMissionZone(_o6978)
    local _o6979 = _o6915.OwnedMission
    if _o6979 and _o6979.Parent and _o6979:GetAttribute("Active") then
      return _o6979
    end
    return _o6978:FindActiveMissionZone()
  end
  function _o6914.ReturnEntitiesNearOwnedMission(_o6980)
    local _o6981 = _o6980:ReturnAllEntities()
    if not _o6980:IsQueuedInMission() then
      return _o6981
    end
    local _o6982 = _o6980:ReturnOwnedMissionZone()
    local _o6983 = _o6982 and _o6980:FindMissionSpawnPart(_o6982)
    if not _o6983 then
      return _o6981
    end
    local _o6984 = {}
    for _o6985, _o6986 in pairs(_o6981) do
      local _o6987 = _o6986:FindFirstChild("HumanoidRootPart")
      if _o6987 and (_o6987.Position - _o6983.Position).Magnitude <= _o6920 then
        table.insert(_o6984, _o6986)
      end
    end
    return _o6984
  end
  function _o6914.AvoidRogueMission(_o6988)
    if not _o6988:IsQueuedInMission() then
      return
    end
    local _o6989 = Utility:GetUserInterface()
    local _o6990 = _o6989:FindFirstChild("QueueUI")
    local _o6991 = _o6990 and _o6990:FindFirstChild("MissionHolder")
    local _o6992 = _o6991 and _o6991:FindFirstChild("missionTitle")
    local _o6993 = _o6992 and _o6992.Text
    if _o6993 ~= _o6922 then
      return
    end
    local _o6994 = Utility:GetHumanoid()
    if _o6994 then
      _o6994.Health = 0
    end
  end
  function _o6914.ReturnClosestEntity(_o6995)
    local _o6996, _o6997, _o6998 = math.huge, nil, Utility:GetHumanoidRootPart()
    while not _o6998 do
      task.wait(0.5)
      _o6998 = Utility:GetHumanoidRootPart()
    end
    for _o6999, _o7000 in pairs(_o6995:ReturnAllEntities()) do
      local _o7001 = _o7000:FindFirstChildWhichIsA("BasePart")
      if _o7001 then
        local _o7002 = (_o7001.Position - _o6998.Position).Magnitude
        if _o7002 < _o6996 then
          _o6996 = _o7002
          _o6997 = _o7000
        end
      end
    end
    return _o6997
  end
  function _o6914.ReturnAllCodes(_o7003)
    return {"yesterdayshutdown", "thanksfor900k", "setrona1vertagzeu0", "excaliburfool", "higuyscode", "thisiswhywetestthosewhoknow", "goplayranked", "somebugsfixes", "800kcodeyeah", "thanksforpatience", "raidsfixed", "compensationforinconvenientrelease", "sorryforthebankbugs", "mythoughtsonthislater", "3daysthosewhoknow", "rerererelease", "privateservercompensation", "promiseddecembercode"}
  end
  function _o6914.ReturnAllBosses(_o7004)
    return {"Captain of the 3rd Division", "Former Captain of the 12th Division", "The Fear", "Captain of the 6th Division", "The Unohana", "Kenpachi", "Head Captain", "Captain of the 8th Division", "Captain of the 7th Division", "Captain of the 9th Division", "The Almighty", "Captain of the 2nd Division", "The Bone King", "Cero King", "The Tiger King"}
  end
  function _o6914.ReturnPlaces(_o7005)
    return {["Karakura"] = 14069678431, ["Soul Society"] = 14070029709, ["Main Menu"] = 14067600077}
  end
  function _o6914.ReturnAllElements(_o7006)
    local _o7007, _o7008 = Utility:GetUserInterface():WaitForChild("SkillTree").MainFrame.ModeInformation.Shikai.Text, {}
    for _o7009 in _o7007:gmatch("[^\r\n]+") do
      if not _o7009:match("%%") and _o7009:match("%S") then
        local _o7010 = _o7009:gsub("^%s*%-?%s*", "")
        table.insert(_o7008, _o7010)
      end
    end
    return _o7008
  end
  function _o6914.ReturnCurrentElement(_o7011)
    return Utility:GetCharacter():GetAttribute("Element")
  end
  function _o6914.RerollElement(_o7012)
    if not Maid.AutoRollElementEnabled then
      return false
    end
    local _o7013 = Utility:GetCharacter()
    if not _o7013 then
      return false
    end
    if _o7013:GetAttribute("IFrames") then
      for _o7014 = 1, 10 do
        if not Maid.AutoRollElementEnabled then
          return false
        end
        if not _o7013:GetAttribute("IFrames") then
          break
        end
        _o7013:WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Dash"):FireServer("S")
        task.wait(0.050000000000000003)
      end
      task.wait(0.10000000000000001)
    end
    if not Maid.AutoRollElementEnabled then
      return false
    end
    _o7013:WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("EquipSkill"):FireServer(unpack({"Equals", "Locked Element Reroll"}))
    task.wait(0.29999999999999999)
    if not Maid.AutoRollElementEnabled then
      return false
    end
    Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("ServerCombatHandler"):FireServer(unpack({"Skill", "Equals", "Pressed"}))
    local _o7015 = 0
    while _o7015 < 1 do
      if not Maid.AutoRollElementEnabled then
        return false
      end
      if _o7013:FindFirstChild("Locked Element Reroll") then
        break
      end
      task.wait(0.10000000000000001)
      _o7015 = _o7015 + 0.10000000000000001
    end
    if not Maid.AutoRollElementEnabled then
      return false
    end
    task.wait(0.20000000000000001)
    Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("ServerCombatHandler"):FireServer(unpack({"LightAttack"}))
    return true
  end
  function _o6914.ReturnAllWeapons(_o7016)
    local _o7017, _o7018 = Utility:GetUserInterface():WaitForChild("SkillTree").MainFrame.ShikaiInformation.Soul.Text, {}
    for _o7019 in _o7017:gmatch("[^\r\n]+") do
      if not _o7019:match("%%") and _o7019:match("%S") then
        local _o7020 = _o7019:gsub("^%s*%-?%s*", "")
        table.insert(_o7018, _o7020)
      end
    end
    return _o7018
  end
  function _o6914.ReturnCurrentWeapon(_o7021)
    return Utility:GetCharacter():GetAttribute("Weapon") or Utility:GetCharacter():GetAttribute("WeaponName")
  end
  function _o6914.RerollWeapon(_o7022)
    if not Maid.AutoRollWeaponEnabled then
      return false
    end
    local _o7023 = Utility:GetCharacter()
    if not _o7023 then
      return false
    end
    if _o7023:GetAttribute("IFrames") then
      for _o7024 = 1, 10 do
        if not Maid.AutoRollWeaponEnabled then
          return false
        end
        if not _o7023:GetAttribute("IFrames") then
          break
        end
        _o7023:WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Dash"):FireServer("S")
        task.wait(0.050000000000000003)
      end
      task.wait(0.10000000000000001)
    end
    if not Maid.AutoRollWeaponEnabled then
      return false
    end
    _o7023:WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("EquipSkill"):FireServer(unpack({"Equals", "Locked Weapon Reroll"}))
    task.wait(0.29999999999999999)
    if not Maid.AutoRollWeaponEnabled then
      return false
    end
    Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("ServerCombatHandler"):FireServer(unpack({"Skill", "Equals", "Pressed"}))
    local _o7025 = 0
    while _o7025 < 1 do
      if not Maid.AutoRollWeaponEnabled then
        return false
      end
      if _o7023:FindFirstChild("Locked Weapon Reroll") then
        break
      end
      task.wait(0.10000000000000001)
      _o7025 = _o7025 + 0.10000000000000001
    end
    if not Maid.AutoRollWeaponEnabled then
      return false
    end
    task.wait(0.20000000000000001)
    Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("ServerCombatHandler"):FireServer(unpack({"LightAttack"}))
    return true
  end
  function _o6914.HoldAboveEntity(_o7026, _o7027, _o7028, _o7029)
    local _o7030, _o7031, _o7032 = _o7027 and _o7027:FindFirstChild("Humanoid"), _o7027 and _o7027:FindFirstChild("HumanoidRootPart"), Utility:GetHumanoidRootPart()
    if not _o7030 or _o7030.Health <= 0 then
      return false
    end
    if _o7031 and _o7032 then
      _o7032.CFrame = CFrame.new(_o7031.Position + Vector3.new(0, _o7029, _o7028), _o7031.Position)
      _o7026:TemporaryGripping()
    end
    return true
  end
  function _o6914.FindSafestSpot(_o7033, _o7034)
    local _o7035 = Utility:GetHumanoidRootPart()
    if not _o7035 then
      return nil
    end
    _o7034 = _o7034 or 500
    local _o7036 = {}
    for _o7037, _o7038 in pairs(Services.Players:GetPlayers()) do
      if _o7038 ~= Utility:GetPlayer() and _o7038.Character and _o7038.Character:FindFirstChild("HumanoidRootPart") then
        table.insert(_o7036, _o7038.Character.HumanoidRootPart.Position)
      end
    end
    if #_o7036 == 0 then
      return _o7035.Position
    end
    local _o7039, _o7040, _o7041, _o7042 = nil, 0, 30, _o7035.Position
    for _o7043 = -_o7034, _o7034, _o7034 / _o7041 do
      for _o7044 = -_o7034, _o7034, _o7034 / _o7041 do
        local _o7045, _o7046 = _o7042 + Vector3.new(_o7043, 0, _o7044), RaycastParams.new()
        _o7046.FilterType = Enum.RaycastFilterType.Blacklist
        _o7046.FilterDescendantsInstances = {Utility:GetCharacter()}
        local _o7047 = workspace:Raycast(_o7045 + Vector3.new(0, 100, 0), Vector3.new(0, -200, 0), _o7046)
        if _o7047 and _o7047.Instance then
          local _o7048 = _o7047.Position + Vector3.new(0, 3, 0)
          local _o7049 = workspace:Raycast(_o7048 + Vector3.new(0, 10, 0), Vector3.new(0, -10, 0), _o7046)
          if _o7049 then
            local _o7050 = math.huge
            for _o7051, _o7052 in ipairs(_o7036) do
              local _o7053 = (_o7048 - _o7052).Magnitude
              _o7050 = math.min(_o7050, _o7053)
            end
            if _o7050 > _o7040 then
              _o7040 = _o7050
              _o7039 = _o7048
            end
          end
        end
      end
    end
    if not _o7039 then
      local _o7054 = Vector3.new(0, 0, 0)
      for _o7055, _o7056 in ipairs(_o7036) do
        _o7054 = _o7054 + _o7056
      end
      _o7054 = _o7054 / #_o7036
      local _o7057, _o7058, _o7059 = (_o7042 - _o7054).Unit, 50, RaycastParams.new()
      _o7059.FilterType = Enum.RaycastFilterType.Blacklist
      _o7059.FilterDescendantsInstances = {Utility:GetCharacter()}
      while _o7058 < _o7034 do
        local _o7060 = _o7042 + _o7057 * _o7058
        local _o7061 = workspace:Raycast(_o7060 + Vector3.new(0, 100, 0), Vector3.new(0, -200, 0), _o7059)
        if _o7061 and _o7061.Instance then
          _o7039 = _o7061.Position + Vector3.new(0, 3, 0)
          break
        end
        _o7058 = _o7058 + 50
      end
    end
    return _o7039 or _o7042
  end
  function _o6914.IsPositionSafe(_o7062, _o7063)
    _o7063 = _o7063 or 100
    local _o7064 = Utility:GetHumanoidRootPart()
    if not _o7064 then
      return false
    end
    for _o7065, _o7066 in pairs(Services.Players:GetPlayers()) do
      if _o7066 ~= Utility:GetPlayer() and _o7066.Character and _o7066.Character:FindFirstChild("HumanoidRootPart") then
        local _o7067 = (_o7066.Character.HumanoidRootPart.Position - _o7064.Position).Magnitude
        if _o7067 < _o7063 then
          return false
        end
      end
    end
    return true
  end
  function _o6914.CheckForInnerWorld(_o7068)
    return Services.Workspace:FindFirstChild("InnerWorldPlots"):FindFirstChild(Utility:GetPlayer().Name .. "InnerWorld") and true or false
  end
  function _o6914.RetrieveInnerWorld(_o7069)
    return _o7069:CheckForInnerWorld() and Services.Workspace:FindFirstChild("InnerWorldPlots"):FindFirstChild(Utility:GetPlayer().Name .. "InnerWorld") or false
  end
  function _o6914.TemporaryGripping(_o7070, _o7071)
    if not Maid.Gripping then
      Maid.Gripping = Instance.new("BodyVelocity")
      Maid.Gripping.Name = "BodyClip"
      Maid.Gripping.Parent = Utility:GetHumanoidRootPart()
      Maid.Gripping.MaxForce = Vector3.new(10000, 10000, 10000)
      Maid.Gripping.Velocity = Vector3.new(0, 0, 0)
    end
    if typeof(_o7071) == "boolean" or not _o7071 then
      return Maid.Gripping
    end
    task.delay(_o7071, function()
      Maid.Gripping:Destroy()
    end)
  end
  function _o6914.TemporaryClipping(_o7072, _o7073)
    local _o7074 = Utility:GetCharacter()
    Maid.OriginalCollisions = {}
    if _o7074 then
      for _o7075, _o7076 in ipairs(_o7074:GetDescendants()) do
        if _o7076:IsA("BasePart") and _o7076.CanCollide then
          Maid.OriginalCollisions[_o7076] = true
          _o7076.CanCollide = false
        end
      end
    end
    task.delay(_o7073, function()
      for _o7077, _o7078 in pairs(Maid.OriginalCollisions) do
        if _o7077 and _o7077:IsA("BasePart") then
          _o7077.CanCollide = _o7078
        end
      end
      Maid.OriginalCollisions = nil
    end)
  end
  function _o6914.GotoPosition(_o7079, _o7080)
    local _o7081 = Utility:GetHumanoidRootPart()
    while not _o7081 do
      task.wait(0.5)
      _o7081 = Utility:GetHumanoidRootPart()
    end
    local _o7082 = _o7081.Position
    local _o7083 = (_o7082 - _o7080).Magnitude
    if _o7083 < 350 then
      _o7081 = Utility:GetHumanoidRootPart()
      if _o7081 then
        _o7081.CFrame = CFrame.new(_o7080)
      end
      return
    end
    local _o7084 = TweenInfo.new(_o7083 / 200, Enum.EasingStyle.Linear)
    _o7081 = Utility:GetHumanoidRootPart()
    if not _o7081 then
      return
    end
    Maid.CreatedTween = Services.TweenService:Create(_o7081, _o7084, {CFrame = CFrame.new(_o7080)})
    _o6914:TemporaryClipping(_o7083 / 200)
    Maid.CreatedTween:Play()
    Maid.CreatedTween.Completed:Wait()
  end
  function _o6914.ReturnPlayerRace(_o7085)
    return Utility:GetPlayer():GetAttribute("Race")
  end
  function _o6914.ResetFarmState(_o7086)
    _o7086:HookMissionEvents()
    _o6915.SkillIndex = 1
    _o6915.CachedMissionGiver = nil
    _o6915.OwnedMission = nil
  end
  function _o6914.CleanupFarmState(_o7087)
    _o6915.CachedMissionGiver = nil
    _o6915.OwnedMission = nil
    if Maid.CreatedTween then
      Maid.CreatedTween:Cancel()
      Maid.CreatedTween = nil
    end
    if Maid.OriginalCollisions then
      for _o7088, _o7089 in pairs(Maid.OriginalCollisions) do
        if _o7088 and _o7088:IsA("BasePart") then
          _o7088.CanCollide = _o7089
        end
      end
      Maid.OriginalCollisions = nil
    end
    local _o7090 = Utility:GetHumanoidRootPart()
    if _o7090 then
      _o7090.Anchored = false
    end
  end
  function _o6914.IsQueuedInMission(_o7091)
    local _o7092 = Utility:GetUserInterface()
    local _o7093, _o7094 = _o7092:FindFirstChild("QueueUI"), _o7092:FindFirstChild("MissionsUI")
    return _o7093 and _o7093.Enabled or _o7094 and _o7094.Queueing and _o7094.Queueing.Visible or false
  end
  function _o6914.ResolveMissionGiver(_o7095)
    if not _o6915.CachedMissionGiver then
      local _o7096 = _o7095:ReturnClosestMissionGiver()
      if not _o7096 then
        return nil
      end
      local _o7097 = _o7096:FindFirstChild("Union", true)
      if not _o7097 then
        return nil
      end
      _o6915.CachedMissionGiver = {Board = _o7096, ClickPart = _o7097}
    end
    return _o6915.CachedMissionGiver
  end
  function _o6914.ClaimMission(_o7098, _o7099)
    local _o7100 = _o7099.ClickPart
    if not _o7100 or not _o7100.Parent then
      _o6915.CachedMissionGiver = nil
      return
    end
    local _o7101 = Utility:GetUserInterface()
    if _o7101:FindFirstChild("Dialogue") then
      local _o7102 = Utility:GetPlayer()
      local _o7103 = _o7102:FindFirstChildWhichIsA("RemoteEvent")
      if _o7103 then
        _o7103:FireServer("Yes")
        task.wait(_o6921)
      end
      return
    end
    local _o7104 = _o7101.DisplayUI.Collage.MainFrame.logo.ImageColor3
    if _o7104 == _o6917 then
      local _o7105 = Utility:GetHumanoid()
      if _o7105 then
        _o7105.Health = 0
      end
      return
    end
    if _o7104 ~= _o6916 then
      return
    end
    local _o7106 = Utility:GetHumanoidRootPart()
    if not _o7106 then
      return
    end
    if (_o7106.Position - _o7100.Position).Magnitude > _o6919 then
      _o7098:GotoPosition(_o7100.Position)
      return
    end
    local _o7107 = _o7100:FindFirstChildWhichIsA("ClickDetector")
    if _o7107 then
      fireclickdetector(_o7107)
    end
  end
  function _o6914.NavigateToActiveMission(_o7108)
    local _o7109 = _o7108:ReturnOwnedMissionZone()
    if not _o7109 then
      return
    end
    local _o7110 = _o7108:FindMissionSpawnPart(_o7109)
    if not _o7110 then
      return
    end
    local _o7111 = Utility:GetHumanoidRootPart()
    if not _o7111 then
      return
    end
    local _o7112 = _o7110.Position + Vector3.new(0, _o6918, 0)
    if (_o7111.Position - _o7112).Magnitude < _o6919 then
      return
    end
    pcall(function()
      _o7108:GotoPosition(_o7112)
    end)
  end
  function _o6914.GetFarmHoverCFrame(_o7113, _o7114, _o7115, _o7116)
    local _o7117 = _o7114:FindFirstChild("HumanoidRootPart")
    if not _o7117 then
      return nil
    end
    local _o7118 = _o7117.Position + Vector3.new(0, _o7116, _o7115)
    return CFrame.new(_o7118, _o7117.Position)
  end
  function _o6914.MoveToFarmCFrame(_o7119, _o7120)
    local _o7121 = Utility:GetHumanoidRootPart()
    if _o7121 then
      _o7121.CFrame = _o7120
    end
  end
  function _o6914.FireCombatSkill(_o7122, _o7123)
    if _o7123 == "Critical" then
      Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("ServerCombatHandler"):FireServer(unpack({"CriticalAttack", {}}))
      return
    end
    Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("ServerCombatHandler"):FireServer(unpack({"Skill", _o7123, "Pressed"}))
    task.delay(0.01, function()
      Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("ServerCombatHandler"):FireServer(unpack({"Skill", _o7123, "Released"}))
    end)
  end
  function _o6914.DamageFarmTarget(_o7124, _o7125, _o7126)
    local _o7127 = _o7125:FindFirstChild("Humanoid")
    if not _o7127 or _o7127.Health <= 1 then
      return
    end
    local _o7128 = Utility:GetCharacter()
    if _o7128:GetAttribute("CurrentState") == "Idle" then
      _o7128:WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Weapon"):FireServer()
    end
    if typeof(_o7126) == "table" and #_o7126 > 0 then
      _o6915.SkillIndex = (_o6915.SkillIndex - 1) % #_o7126 + 1
      _o7124:FireCombatSkill(_o7126[_o6915.SkillIndex])
      _o6915.SkillIndex = _o6915.SkillIndex % #_o7126 + 1
    elseif typeof(_o7126) == "string" then
      _o7124:FireCombatSkill(_o7126)
    end
    Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("ServerCombatHandler"):FireServer(unpack({"LightAttack"}))
  end
  function _o6914.ExecuteIfUnconscious(_o7129, _o7130)
    if _o7130:GetAttribute("CurrentState") == "Unconscious" then
      Utility:GetCharacter():WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Execute"):FireServer()
    end
  end
  function _o6914.BuildFarmOptions(_o7131, _o7132)
    return {AttackTickRate = 0.10000000000000001, AttackRange = 150, QuestTickRate = 0.10000000000000001, IdleTickRate = 0.20000000000000001, EnableQuestGate = _o7132}
  end
  function _o6914.PrepareAndMeditate(_o7133)
    local _o7134 = Utility:GetCharacter()
    if not _o7134 then
      return
    end
    local _o7135 = _o7134:GetAttribute("CurrentState")
    if _o7135 ~= "WeaponDrawn" and _o7135 ~= "Meditate" then
      Utility:GetCharacter():WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Weapon"):FireServer()
      task.wait(0.5)
    end
    if _o7134:GetAttribute("CurrentState") ~= "Meditate" then
      Utility:GetCharacter():WaitForChild("CharacterHandler"):WaitForChild("Remotes"):WaitForChild("Meditate"):FireServer()
    end
  end
  local _o7136 = {ShowName = true, ShowTracers = true, ShowHealthbar = true, ShowDistance = true, ShowSkeletons = true, ShowBoxes = true, DefaultESPColor = Color3.fromRGB(255, 105, 105)}
  function _o6914.TrackEntities(_o7137, _o7138)
    for _o7139, _o7140 in pairs(_o7137:ReturnAllEntities()) do
      local _o7141 = false
      repeat
        local _o7142 = tostring(_o7140)
        if _o7137.TrackedEntities[_o7142] then
          _o7141 = true
          break
        end
        local _o7143 = table.clone(_o7136)
        _o7143.ChosenName = _o7140:GetAttribute("EntityType") or _o7140:FindFirstChild("Humanoid") and _o7140.Humanoid.DisplayName or _o7140.Name
        local _o7146 = PerceptionLibrary.AddCustomEntity(_o7140, _o7143, {GetPosition = function(_o7144)
          local _o7145 = _o7144:FindFirstChild("HumanoidRootPart")
          return _o7145 and _o7145.Position or nil
        end})
        _o7137.TrackedEntities[_o7142] = {Entity = _o7140, Controller = _o7146}
        table.insert(_o7138, _o7146)
        _o7141 = true
      until true
      if not _o7141 then
        break
      end
    end
    for _o7147, _o7148 in pairs(_o7137.TrackedEntities) do
      if not _o7148.Entity.Parent then
        _o7148.Controller.Disable()
        _o7137.TrackedEntities[_o7147] = nil
        local _o7149 = table.find(_o7138, _o7148.Controller)
        if _o7149 then
          table.remove(_o7138, _o7149)
        end
      end
    end
  end
  function _o6914.ClearTrackedEntities(_o7150, _o7151)
    for _o7152, _o7153 in pairs(_o7151 or {}) do
      _o7153.Disable()
    end
    table.clear(_o7150.TrackedEntities)
  end
  return _o6914
end
_o6805["Games/TYPE SOUL/Loader.lua"] = function(...)
  return function(_o7154)
    local _o7155 = {MainTabGroup = _o7154:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o7154:TabGroup({Name = "Player"}), ThirdTabGroup = _o7154:TabGroup({Name = "Universal"}), FourthTabGroup = _o7154:TabGroup({Name = "Utilities"}), FifthTabGroup = _o7154:TabGroup({Name = "Settings"})}
    local _o7156 = {AutoFarm = _o7155.MainTabGroup:Tab({Name = "Auto Farm", Image = "rbxassetid://10747363465"}), BossFarm = _o7155.MainTabGroup:Tab({Name = "Boss Farm", Image = "rbxassetid://10734962068"}), Combat = _o7155.SecondaryTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Player = _o7155.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Universal = _o7155.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o7155.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o7155.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Teleport = _o7155.ThirdTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o7155.ThirdTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Server = _o7155.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o7155.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o7155.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o7155.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o7157 = {["Level Farm"] = _o7156.AutoFarm:Section({Side = "Left"}), ["Security Farming"] = _o7156.AutoFarm:Section({Side = "Left"}), ["Farming Options"] = _o7156.AutoFarm:Section({Side = "Right"}), ["Miscellaneous"] = _o7156.AutoFarm:Section({Side = "Right"}), ["Boss Raid Farm"] = _o7156.BossFarm:Section({Side = "Left"}), ["Bankai Farm"] = _o7156.BossFarm:Section({Side = "Right"}), ["True Bankai Farm"] = _o7156.BossFarm:Section({Side = "Right"}), ["Universal Aimbot"] = _o7156.Combat:Section({Side = "Left", DisplayTitle = "Aimbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o7156.Combat:Section({Side = "Left", DisplayTitle = "Flickbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Triggerbot"] = _o7156.Combat:Section({Side = "Right", DisplayTitle = "Triggerbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Aim Assist"] = _o7156.Combat:Section({Side = "Right", DisplayTitle = "Aim Assist", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Client Movement"] = _o7156.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o7156.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o7156.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Player Flinging"] = _o7156.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o7156.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o7156.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o7156.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o7156.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o7156.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o7156.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o7156.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o7156.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o7156.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o7156.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o7156.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o7156.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Teleports"] = _o7156.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o7156.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Sensory Options"] = _o7156.Visuals:Section({Side = "Right"}), ["Core Visuals"] = _o7156.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o7156.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o7156.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Camera Modifications"] = _o7156.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Session"] = _o7156.Server:Section({Side = "Left"}), ["Server Information"] = _o7156.Server:Section({Side = "Left"}), ["Player Information"] = _o7156.Server:Section({Side = "Left"}), ["Staff Watch"] = _o7156.Server:Section({Side = "Right"}), ["Server Logs"] = _o7156.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o7156.Server:Section({Side = "Right"}), ["Developer Mode"] = _o7156.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o7156.Debug:Section({Side = "Right"}), ["Log Reports"] = _o7156.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o7156.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o7156.Settings:Section({Side = "Right"})}
    return {TabGroups = _o7155, AvailableTabs = _o7156, Sections = _o7157}
  end
end
_o6805["Games/TYPE SOUL/Pre.lua"] = function(...)
  getgenv().TypeSoulUtility = require("Games/TYPE SOUL/Library/TypeSoulUtility.lua")
end
if type(_o6803) == "function" then
  _o6803(_o6805, _o6804, _o6806, _o6807)
end
return true
