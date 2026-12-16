local _o4857 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o4858 = {}
local _o4859 = {}
local _o4860 = {["Games/Flee the Facility/Features/Auto Farm.lua"] = "Auto Farm", ["Games/Flee the Facility/Features/Beast Cheats.lua"] = "Beast Cheats", ["Games/Flee the Facility/Features/Computer Cheats.lua"] = "Computer Cheats"}
local _o4861 = {["Games/Flee the Facility/Features/Auto Farm.lua"] = {}, ["Games/Flee the Facility/Features/Beast Cheats.lua"] = {}, ["Games/Flee the Facility/Features/Computer Cheats.lua"] = {"getrawmetatable", "getnamecallmethod"}}
_o4859["Games/Flee the Facility/Addons/ESPAddon.lua"] = function(...)
  return {IsTeammate = function(_o4862)
    return FleeTheFacilityLibrary.IsTeammate(_o4862)
  end, GetTeamColor = function(_o4863)
      return FleeTheFacilityLibrary.GetTeamColor(_o4863)
    end}
end
_o4859["Games/Flee the Facility/Features/Auto Farm.lua"] = function(...)
  local _o4864 = "Auto Farm"
  Sections[_o4864]:Toggle({Name = "Auto Farm Levels", KeybindEnabled = true, Default = false, Callback = function(_o4865)
    Maid.AutoFarmEnabled = _o4865
    if not _o4865 then
      return
    end
    task.spawn(function()
      while Maid.AutoFarmEnabled do
        local _o4866 = false
        repeat
          if FleeTheFacilityLibrary.IsLocalBeast() then
            task.wait(1)
            _o4866 = true
            break
          end
          local _o4867 = Utility:GetCharacter()
          local _o4868 = _o4867 and _o4867:FindFirstChild("HumanoidRootPart")
          if not _o4868 then
            task.wait(1)
            _o4866 = true
            break
          end
          local _o4869 = Services.ReplicatedStorage:FindFirstChild("ComputersLeft")
          if _o4869 and _o4869.Value > 0 then
            local _o4870 = FleeTheFacilityLibrary.FindIncompleteComputer()
            if _o4870 then
              local _o4871, _o4872 = _o4870:FindFirstChild("ComputerTrigger3"), _o4870:FindFirstChild("Screen")
              if _o4871 and _o4872 then
                _o4868.CFrame = _o4871.CFrame
                Services.ReplicatedStorage.RemoteEvent:FireServer("Input", "Action", true)
                while Maid.AutoFarmEnabled and _o4872.Color ~= Color3.fromRGB(40, 127, 71) and _o4869.Value > 0 do
                  task.wait()
                  local _o4873 = Utility:GetCharacter()
                  local _o4874, _o4875 = _o4873 and _o4873:FindFirstChild("HumanoidRootPart"), _o4873 and _o4873:FindFirstChild("Humanoid")
                  if not _o4874 or not _o4875 then
                    break
                  end
                  if (_o4874.Position - _o4871.Position).Magnitude > 2 then
                    _o4874.CFrame = _o4871.CFrame
                  end
                  local _o4876 = Utility:FindFirstDescendant(Utility:GetUserInterface(), "ActionBox")
                  if _o4876 and _o4876.Visible and _o4875.PlatformStand then
                    Services.ReplicatedStorage.RemoteEvent:FireServer("Input", "Action", true)
                  end
                end
              end
            end
            task.wait()
            _o4866 = true
            break
          end
          local _o4877 = FleeTheFacilityLibrary.CollectTriggers("ExitDoorTrigger")
          if #_o4877 > 0 then
            _o4868.CFrame = _o4877[1].CFrame
            FleeTheFacilityLibrary.FireInteract(_o4877[1])
          end
          task.wait(1)
          _o4866 = true
        until true
        if not _o4866 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4864]:SubLabel({Text = "Continuously hacks every computer and escapes each round to farm EXP. Disabled while you're the Beast."})
end
_o4859["Games/Flee the Facility/Features/Beast Cheats.lua"] = function(...)
  local _o4878 = "Beast Cheats"
  Sections[_o4878]:Toggle({Name = "No Slowness", KeybindEnabled = true, Default = false, Callback = function(_o4879)
    if not _o4879 then
      Utility:KillMaidInstance("NoSlowness")
      return
    end
    Maid.NoSlowness = Services.RunService.Heartbeat:Connect(function()
      if not FleeTheFacilityLibrary.IsLocalBeast() then
        return
      end
      local _o4880, _o4881 = Utility:GetCharacterTimeout() and Utility:GetHumanoid(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if not _o4880 or not _o4881 then
        return
      end
      local _o4882 = _o4880.MoveDirection
      if _o4882.Magnitude == 0 then
        return
      end
      local _o4883 = _o4881.AssemblyLinearVelocity
      local _o4884 = Vector3.new(_o4883.X, 0, _o4883.Z).Magnitude
      if _o4884 < 16 then
        _o4881.AssemblyLinearVelocity = Vector3.new(_o4882.X * 16, _o4883.Y, _o4882.Z * 16)
      end
    end)
  end}, "WriteHere")
  Sections[_o4878]:Divider()
  Sections[_o4878]:Toggle({Name = "Instant Hammer Swing", KeybindEnabled = true, Default = false, Callback = function(_o4885)
    if not _o4885 then
      Utility:KillMaidInstance("InstantSwing")
      return
    end
    Maid.InstantSwing = Utility:GetMouse().Button1Down:Connect(function()
      if not FleeTheFacilityLibrary.IsLocalBeast() then
        return
      end
      local _o4886 = NonomyLibrary:ReturnFeatures()
      local _o4887 = Utility:FindClosestPlayer({AimbotRange = _o4886["Swing_Range"]:GetValue(), FieldRadius = _o4886["Swing_FOV"]:GetValue(), TeamState = true, TeamCheckCallback = FleeTheFacilityLibrary.IsBeastPlayer, UseFieldCircle = true})
      if _o4887 and not FleeTheFacilityLibrary.IsDownedSurvivor(_o4887) then
        FleeTheFacilityLibrary.FireHammerHit(_o4887)
      end
    end)
  end}, "WriteHere")
  Sections[_o4878]:Slider({Name = "Swing Range", Default = 50, Minimum = 10, Maximum = 150, DisplayMethod = "Round", Callback = function(_o4888)
  end}, "WriteHere")
  Sections[_o4878]:Slider({Name = "Swing FOV", Default = 150, Minimum = 10, Maximum = 1000, DisplayMethod = "Round", Callback = function(_o4889)
  end}, "WriteHere")
  Sections[_o4878]:Divider()
  Sections[_o4878]:Toggle({Name = "Extended Hammer Range", KeybindEnabled = true, Default = false, Callback = function(_o4890)
    if not _o4890 then
      Utility:KillMaidInstance("ExtendedRange")
      local _o4891 = FleeTheFacilityLibrary.GetHammer()
      local _o4892 = _o4891 and _o4891:FindFirstChild("Handle")
      if _o4892 and FleeTheFacilityLibrary.BeastCheats.OriginalHandleSize then
        _o4892.Size = FleeTheFacilityLibrary.BeastCheats.OriginalHandleSize
        _o4892.Transparency = FleeTheFacilityLibrary.BeastCheats.OriginalHandleTransparency
      end
      FleeTheFacilityLibrary.BeastCheats.OriginalHandleSize = nil
      FleeTheFacilityLibrary.BeastCheats.OriginalHandleTransparency = nil
      return
    end
    Maid.ExtendedRange = Services.RunService.Heartbeat:Connect(function()
      if not FleeTheFacilityLibrary.IsLocalBeast() then
        return
      end
      local _o4893 = FleeTheFacilityLibrary.GetHammer()
      local _o4894 = _o4893 and _o4893:FindFirstChild("Handle")
      if not _o4894 then
        return
      end
      if not FleeTheFacilityLibrary.BeastCheats.OriginalHandleSize then
        FleeTheFacilityLibrary.BeastCheats.OriginalHandleSize = _o4894.Size
        FleeTheFacilityLibrary.BeastCheats.OriginalHandleTransparency = _o4894.Transparency
      end
      local _o4895 = NonomyLibrary:ReturnFeatures()["Hammer_Range"]:GetValue()
      _o4894.Size = Vector3.new(_o4895, _o4895, _o4895)
      _o4894.Transparency = 1
    end)
  end}, "WriteHere")
  Sections[_o4878]:Slider({Name = "Hammer Range", Default = 10, Minimum = 5, Maximum = 50, DisplayMethod = "Round", Callback = function(_o4896)
  end}, "WriteHere")
  Sections[_o4878]:Divider()
  Sections[_o4878]:Toggle({Name = "Auto Tie Up", KeybindEnabled = true, Default = false, Callback = function(_o4897)
    if not _o4897 then
      Utility:KillMaidInstance("AutoTieUp")
      return
    end
    Maid.AutoTieUp = Services.RunService.Heartbeat:Connect(function()
      if not FleeTheFacilityLibrary.IsLocalBeast() then
        return
      end
      local _o4898 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if not _o4898 or FleeTheFacilityLibrary.GetCarriedTorso() then
        return
      end
      local _o4899 = NonomyLibrary:ReturnFeatures()["Tie_Up_Range"]:GetValue()
      for _o4900, _o4901 in pairs(Utility:GetAllPlayers()) do
        if FleeTheFacilityLibrary.IsDownedSurvivor(_o4901) then
          local _o4902 = _o4901.Character.HumanoidRootPart
          if (_o4898.Position - _o4902.Position).Magnitude <= _o4899 then
            FleeTheFacilityLibrary.FireHammerTieUp(_o4901)
            break
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4878]:Slider({Name = "Tie Up Range", Default = 15, Minimum = 5, Maximum = 50, DisplayMethod = "Round", Callback = function(_o4903)
  end}, "WriteHere")
  Sections[_o4878]:Divider()
  Sections[_o4878]:Toggle({Name = "Auto Freeze Players", KeybindEnabled = true, Default = false, Callback = function(_o4904)
    if not _o4904 then
      Utility:KillMaidInstance("AutoFreeze")
      return
    end
    Maid.AutoFreeze = Services.RunService.Heartbeat:Connect(function()
      if not FleeTheFacilityLibrary.IsLocalBeast() then
        return
      end
      local _o4905, _o4906 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), FleeTheFacilityLibrary.GetCarriedTorso()
      if not _o4905 or not _o4906 then
        return
      end
      local _o4907, _o4908 = math.huge
      for _o4909, _o4910 in pairs(FleeTheFacilityLibrary.CollectTriggers("PodTrigger")) do
        local _o4911 = false
        repeat
          if not FleeTheFacilityLibrary.IsPodAvailable(_o4910) then
            _o4911 = true
            break
          end
          local _o4912 = (_o4905.Position - _o4910.Position).Magnitude
          if _o4912 < _o4907 then
            _o4907 = _o4912
            _o4908 = _o4910
          end
          _o4911 = true
        until true
        if not _o4911 then
          break
        end
      end
      if not _o4908 then
        return
      end
      _o4905.CFrame = _o4908.CFrame
      FleeTheFacilityLibrary.FireInteract(_o4908)
    end)
  end}, "WriteHere")
  Sections[_o4878]:Divider()
  Sections[_o4878]:Toggle({Name = "Auto Use Power", KeybindEnabled = true, Default = false, Callback = function(_o4913)
    if not _o4913 then
      Utility:KillMaidInstance("AutoPower")
      return
    end
    Maid.AutoPower = Services.RunService.Heartbeat:Connect(function()
      if not FleeTheFacilityLibrary.IsLocalBeast() then
        return
      end
      if tick() - FleeTheFacilityLibrary.BeastCheats.LastPowerAttempt < 1 then
        return
      end
      local _o4914 = FleeTheFacilityLibrary.GetPowersEvent()
      if not _o4914 or not FleeTheFacilityLibrary.CanUsePower() then
        return
      end
      FleeTheFacilityLibrary.BeastCheats.LastPowerAttempt = tick()
      _o4914:FireServer("Input")
    end)
  end}, "WriteHere")
  Sections[_o4878]:Divider()
  Sections[_o4878]:PlayerDropdown({Name = "Target Selection", Multi = false, IncludeSelf = false, Required = false, Search = true, Callback = function(_o4915)
  end}, "Target_Selection")
  Sections[_o4878]:Toggle({Name = "Auto Teleport To Target", KeybindEnabled = true, Default = false, Callback = function(_o4916)
    if not _o4916 then
      Utility:KillMaidInstance("AutoTeleport")
      return
    end
    Maid.AutoTeleport = Services.RunService.Heartbeat:Connect(function()
      if not FleeTheFacilityLibrary.IsLocalBeast() then
        return
      end
      if not Utility:GetCharacterTimeout() or not Utility:GetHumanoidRootPart() then
        return
      end
      local _o4917 = NonomyLibrary:ReturnFeatures()
      local _o4918 = _o4917["Target_Selection"]:GetPlayers()
      if not _o4918 or #_o4918 == 0 then
        return
      end
      local _o4919 = _o4918[1]
      if not _o4919 or not _o4919.Character then
        return
      end
      local _o4920 = _o4919.Character:FindFirstChild("HumanoidRootPart")
      if not _o4920 then
        return
      end
      local _o4921 = _o4917["Teleport_Distance"]:GetValue()
      local _o4922 = _o4920.CFrame.LookVector * _o4921
      Utility:GetHumanoidRootPart().CFrame = _o4920.CFrame - _o4922
    end)
  end}, "WriteHere")
  Sections[_o4878]:Slider({Name = "Teleport Distance", Default = 5, Minimum = 0, Maximum = 20, DisplayMethod = "Round", Callback = function(_o4923)
  end}, "WriteHere")
  Sections[_o4878]:Divider()
  Sections[_o4878]:Toggle({Name = "Notify On Computer Completion", KeybindEnabled = true, Default = false, Callback = function(_o4924)
    if not _o4924 then
      if Maid.ComputerNotify then
        for _o4925, _o4926 in pairs(Maid.ComputerNotify) do
          _o4926:Disconnect()
        end
      end
      Maid.ComputerNotify = nil
      return
    end
    Maid.ComputerNotify = {}
    for _o4927, _o4928 in pairs(Services.Workspace:GetDescendants()) do
      if _o4928.Name == "ComputerTable" then
        FleeTheFacilityLibrary.MonitorComputer(_o4928, Maid.ComputerNotify)
      end
    end
    table.insert(Maid.ComputerNotify, Services.Workspace.DescendantAdded:Connect(function(_o4929)
      if _o4929.Name == "ComputerTable" then
        FleeTheFacilityLibrary.MonitorComputer(_o4929, Maid.ComputerNotify)
      end
    end))
  end}, "WriteHere")
end
_o4859["Games/Flee the Facility/Features/Computer Cheats.lua"] = function(...)
  local _o4930 = "Computer Cheats"
  Sections[_o4930]:Toggle({Name = "Auto Interact", KeybindEnabled = true, Default = false, Callback = function(_o4931)
    if not _o4931 then
      Utility:KillMaidInstance("AutoInteractAdded")
      Utility:KillMaidInstance("AutoInteractRemoved")
      Utility:KillMaidInstance("AutoInteract")
      Utility:KillMaidInstance("AutoInteractTriggers")
      return
    end
    Maid.AutoInteractTriggers = {}
    for _o4932, _o4933 in pairs(FleeTheFacilityLibrary.InteractDefinitions) do
      for _o4934, _o4935 in pairs(FleeTheFacilityLibrary.CollectTriggers(_o4933.TriggerName)) do
        table.insert(Maid.AutoInteractTriggers, {Instance = _o4935, InteractType = _o4932, RangeFeature = _o4933.RangeFeature})
      end
    end
    Maid.AutoInteractAdded = workspace.DescendantAdded:Connect(function(_o4936)
      if not _o4936:IsA("BasePart") then
        return
      end
      for _o4937, _o4938 in pairs(FleeTheFacilityLibrary.InteractDefinitions) do
        if _o4936.Name == _o4938.TriggerName then
          table.insert(Maid.AutoInteractTriggers, {Instance = _o4936, InteractType = _o4937, RangeFeature = _o4938.RangeFeature})
        end
      end
    end)
    Maid.AutoInteractRemoved = workspace.DescendantRemoving:Connect(function(_o4939)
      for _o4940, _o4941 in pairs(Maid.AutoInteractTriggers) do
        if _o4941.Instance == _o4939 then
          table.remove(Maid.AutoInteractTriggers, _o4940)
          break
        end
      end
    end)
    Maid.AutoInteract = Services.RunService.Heartbeat:Connect(function()
      local _o4942 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if not _o4942 then
        return
      end
      local _o4943 = NonomyLibrary:ReturnFeatures()
      local _o4944 = _o4943["Avoid_Hacked"].State
      for _o4945, _o4946 in pairs(Maid.AutoInteractTriggers) do
        local _o4947 = false
        repeat
          if not _o4943["Interact_Type"]:IsSelected(_o4946.InteractType) then
            _o4947 = true
            break
          end
          if _o4946.InteractType == "Computers" then
            if FleeTheFacilityLibrary.IsLocalBeast() then
              _o4947 = true
              break
            end
            if _o4944 then
              local _o4948 = _o4946.Instance.Parent
              local _o4949 = _o4948 and _o4948:FindFirstChild("Screen")
              if _o4949 and _o4949.Color == Color3.fromRGB(40, 127, 71) then
                _o4947 = true
                break
              end
            end
          end
          if _o4946.InteractType == "Exit Door" then
            if FleeTheFacilityLibrary.IsLocalBeast() then
              _o4947 = true
              break
            end
            local _o4950 = Services.ReplicatedStorage:FindFirstChild("ComputersLeft")
            if not _o4950 or _o4950.Value > 0 then
              _o4947 = true
              break
            end
          end
          if _o4946.InteractType == "Freeze Pod" then
            local _o4951 = FleeTheFacilityLibrary.IsPodAvailable(_o4946.Instance)
            if FleeTheFacilityLibrary.IsLocalBeast() then
              if not FleeTheFacilityLibrary.GetCarriedTorso() or not _o4951 then
                _o4947 = true
                break
              end
            else
              if _o4951 then
                _o4947 = true
                break
              end
            end
          end
          local _o4952 = _o4943[_o4946.RangeFeature]:GetValue()
          if (_o4942.Position - _o4946.Instance.Position).Magnitude > _o4952 then
            _o4947 = true
            break
          end
          FleeTheFacilityLibrary.FireInteract(_o4946.Instance)
          _o4947 = true
        until true
        if not _o4947 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4930]:Slider({Name = "Door Interact Range", DisplayMethod = "Round", Minimum = 5, Maximum = 50, Default = 12, Callback = function(_o4953)
  end}, "WriteHere")
  Sections[_o4930]:Slider({Name = "Computer Interact Range", DisplayMethod = "Round", Minimum = 5, Maximum = 50, Default = 12, Callback = function(_o4954)
  end}, "WriteHere")
  Sections[_o4930]:Slider({Name = "Exit Interact Range", DisplayMethod = "Round", Minimum = 5, Maximum = 50, Default = 12, Callback = function(_o4955)
  end}, "WriteHere")
  Sections[_o4930]:Slider({Name = "Freeze Interact Range", DisplayMethod = "Round", Minimum = 5, Maximum = 50, Default = 12, Callback = function(_o4956)
  end}, "WriteHere")
  Sections[_o4930]:Dropdown({Name = "Interact Type", Multi = true, Required = true, Options = {"Doors", "Computers", "Exit Door", "Freeze Pod"}, Default = {"Doors"}, Callback = function(_o4957)
  end}, "WriteHere")
  Sections[_o4930]:CheckBox({Name = "Avoid Hacked", Default = true, Callback = function(_o4958)
  end}, "WriteHere")
  Sections[_o4930]:Divider()
  Sections[_o4930]:Toggle({Name = "Enable Perfect Hacking", KeybindEnabled = true, Default = false, Callback = function(_o4959)
    if not Maid.PerfectHackingHooked then
      Maid.PerfectHackingHooked = true
      local _o4960 = getrawmetatable(game)
      local _o4961 = _o4960.__namecall
      setreadonly(_o4960, false)
      _o4960.__namecall = newcclosure(function(_o4962, ...)
        local _o4963 = {...}
        if getnamecallmethod() == "FireServer" and _o4963[1] == "SetPlayerMinigameResult" and NonomyLibrary:ReturnFeatures()["Enable_Perfect_Hacking"].State then
          _o4963[2] = true
        end
        return _o4961(_o4962, unpack(_o4963))
      end)
    end
    if not _o4959 then
      Utility:KillMaidInstance("PerfectHackingWatch")
      Utility:KillMaidInstance("PerfectHackingConnection")
      return
    end
    local _o4964 = require(Utility:GetPlayer():WaitForChild("TempPlayerStatsModule"))
    Maid.PerfectHackingConnection = _o4964.Get("TimingGoalPosition").Changed:Connect(function()
      Utility:KillMaidInstance("PerfectHackingWatch")
      local _o4965 = _o4964.GetValue("TimingGoalPosition")
      if _o4965 <= 0 then
        return
      end
      local _o4966, _o4967 = _o4965 + 90, Utility:FindFirstDescendant(Utility:GetUserInterface(), "TimingPin")
      Maid.PerfectHackingWatch = Services.RunService.RenderStepped:Connect(function()
        if not _o4964.GetValue("OnTrigger") or _o4964.GetValue("ActionInput") then
          Utility:KillMaidInstance("PerfectHackingWatch")
          return
        end
        local _o4968 = _o4967.Rotation
        if _o4968 >= _o4965 and _o4968 <= _o4966 then
          Services.ReplicatedStorage.RemoteEvent:FireServer("Input", "Action", true)
          _o4964.SetValue("ActionInput", true)
          Utility:KillMaidInstance("PerfectHackingWatch")
        end
      end)
    end)
  end}, "WriteHere")
  Sections[_o4930]:Divider()
  Sections[_o4930]:Button({Name = "Teleport To Computer", KeybindEnabled = true, Callback = function()
    if FleeTheFacilityLibrary.IsLocalBeast() then
      return
    end
    local _o4969 = Utility:GetHumanoidRootPart()
    if not _o4969 then
      return
    end
    local _o4970 = FleeTheFacilityLibrary.FindIncompleteComputer()
    if not _o4970 then
      return
    end
    local _o4971 = _o4970:FindFirstChild("ComputerTrigger3")
    if not _o4971 then
      return
    end
    _o4969.CFrame = _o4971.CFrame
  end}, "WriteHere")
  Sections[_o4930]:Divider()
  Sections[_o4930]:Toggle({Name = "Auto Escape", KeybindEnabled = true, Default = false, Callback = function(_o4972)
    if not _o4972 then
      Utility:KillMaidInstance("AutoEscape")
      return
    end
    Maid.AutoEscape = Services.RunService.Heartbeat:Connect(function()
      if FleeTheFacilityLibrary.IsLocalBeast() then
        return
      end
      local _o4973 = Services.ReplicatedStorage:FindFirstChild("ComputersLeft")
      if not _o4973 or _o4973.Value > 0 then
        return
      end
      local _o4974 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if not _o4974 then
        return
      end
      local _o4975 = FleeTheFacilityLibrary.CollectTriggers("ExitDoorTrigger")
      if #_o4975 == 0 then
        return
      end
      local _o4976, _o4977 = math.huge
      for _o4978, _o4979 in pairs(_o4975) do
        local _o4980 = (_o4974.Position - _o4979.Position).Magnitude
        if _o4980 < _o4976 then
          _o4976 = _o4980
          _o4977 = _o4979
        end
      end
      _o4974.CFrame = _o4977.CFrame
      FleeTheFacilityLibrary.FireInteract(_o4977)
    end)
  end}, "WriteHere")
end
_o4859["Games/Flee the Facility/Library/FleeTheFacilityLibrary.lua"] = function(...)
  local _o4981 = {}
  _o4981.InteractDefinitions = {["Doors"] = {TriggerName = "DoorTrigger", RangeFeature = "Door_Interact_Range"}, ["Computers"] = {TriggerName = "ComputerTrigger3", RangeFeature = "Computer_Interact_Range"}, ["Exit Door"] = {TriggerName = "ExitDoorTrigger", RangeFeature = "Exit_Interact_Range"}, ["Freeze Pod"] = {TriggerName = "PodTrigger", RangeFeature = "Freeze_Interact_Range"}}
  _o4981.BeastCheats = {OriginalHandleSize = nil, OriginalHandleTransparency = nil, LastPowerAttempt = 0}
  function _o4981.CollectTriggers(_o4982)
    local _o4983 = {}
    for _o4984, _o4985 in pairs(workspace:GetDescendants()) do
      if _o4985.Name == _o4982 and _o4985:IsA("BasePart") then
        table.insert(_o4983, _o4985)
      end
    end
    return _o4983
  end
  function _o4981.FindIncompleteComputer()
    for _o4986, _o4987 in pairs(workspace:GetDescendants()) do
      if _o4987.Name == "ComputerTable" then
        local _o4988 = _o4987:FindFirstChild("Screen")
        if _o4988 and _o4988.Color ~= Color3.fromRGB(40, 127, 71) then
          return _o4987
        end
      end
    end
    return nil
  end
  function _o4981.GetStatsModule(_o4989)
    local _o4990 = _o4989 and _o4989:FindFirstChild("TempPlayerStatsModule")
    if not _o4990 then
      return nil
    end
    local _o4991, _o4992 = pcall(require, _o4990)
    if not _o4991 then
      return nil
    end
    return _o4992
  end
  function _o4981.IsBeastPlayer(_o4993)
    local _o4994 = _o4981.GetStatsModule(_o4993)
    return _o4994 ~= nil and _o4994.GetValue("IsBeast") == true
  end
  function _o4981.IsLocalBeast()
    return _o4981.IsBeastPlayer(Utility:GetPlayer())
  end
  function _o4981.IsDownedSurvivor(_o4995)
    if not _o4995.Character or not _o4995.Character:FindFirstChild("HumanoidRootPart") then
      return false
    end
    local _o4996 = _o4981.GetStatsModule(_o4995)
    if not _o4996 then
      return false
    end
    if _o4981.IsBeastPlayer(_o4995) then
      return false
    end
    return _o4996.GetValue("Ragdoll") == true and _o4996.GetValue("Health") > 0
  end
  function _o4981.IsTeammate(_o4997)
    local _o4998, _o4999 = Utility:GetPlayer(), typeof(_o4997) == "Instance" and _o4997:IsA("Player") and _o4997 or Services.Players:GetPlayerFromCharacter(_o4997)
    if not _o4999 or _o4999 == _o4998 then
      return false
    end
    if _o4981.IsLocalBeast() then
      return false
    end
    return not _o4981.IsBeastPlayer(_o4999)
  end
  function _o4981.GetTeamColor(_o5000)
    if _o4981.IsBeastPlayer(_o5000) then
      return Color3.fromRGB(255, 40, 40)
    end
    return Color3.fromRGB(80, 190, 255)
  end
  function _o4981.GetHammer()
    local _o5001 = Utility:GetCharacter()
    return _o5001 and _o5001:FindFirstChild("Hammer")
  end
  function _o4981.GetHammerEvent()
    local _o5002 = _o4981.GetHammer()
    return _o5002 and _o5002:FindFirstChild("HammerEvent")
  end
  function _o4981.FireHammerHit(_o5003)
    local _o5004, _o5005 = _o4981.GetHammerEvent(), _o5003.Character and _o5003.Character:FindFirstChild("HumanoidRootPart")
    if not _o5004 or not _o5005 then
      return false
    end
    _o5004:FireServer("HammerHit", _o5005)
    return true
  end
  function _o4981.FireHammerTieUp(_o5006)
    local _o5007, _o5008 = _o4981.GetHammerEvent(), _o5006.Character and _o5006.Character:FindFirstChild("HumanoidRootPart")
    if not _o5007 or not _o5008 then
      return false
    end
    _o5007:FireServer("HammerTieUp", _o5008, _o5008.Position)
    return true
  end
  function _o4981.IsPodAvailable(_o5009)
    local _o5010 = _o5009:FindFirstChild("CapturedTorso")
    return _o5010 ~= nil and _o5010.Value == nil
  end
  function _o4981.GetCarriedTorso()
    local _o5011 = Utility:GetCharacter()
    local _o5012 = _o5011 and _o5011:FindFirstChild("CarriedTorso")
    return _o5012 and _o5012.Value
  end
  function _o4981.FireInteract(_o5013)
    local _o5014 = _o5013:FindFirstChild("Event")
    if _o5014 then
      Services.ReplicatedStorage.RemoteEvent:FireServer("Input", "Trigger", true, _o5014)
    end
    Services.ReplicatedStorage.RemoteEvent:FireServer("Input", "Action", true)
  end
  function _o4981.GetPowersEvent()
    local _o5015 = Utility:GetCharacter()
    return _o5015 and _o5015:FindFirstChild("PowersEvent")
  end
  function _o4981.CanUsePower()
    local _o5016 = Utility:GetHumanoid()
    if not _o5016 or _o5016.FloorMaterial == Enum.Material.Air then
      return false
    end
    local _o5017 = Services.ReplicatedStorage:FindFirstChild("PowerActive")
    return not (_o5017 and _o5017.Value == true)
  end
  function _o4981.MonitorComputer(_o5018, _o5019)
    if not _o5018:FindFirstChild("Screen") then
      return
    end
    local _o5020 = _o5018.Screen
    local _o5021 = _o5020:FindFirstChildOfClass("SurfaceGui")
    if not _o5021 then
      return
    end
    local _o5022 = _o5021:FindFirstChild("Complete")
    if not _o5022 then
      return
    end
    local _o5023 = _o5022:GetPropertyChangedSignal("Visible"):Connect(function()
      if _o5022.Visible and _o4981.IsLocalBeast() then
        NonomyLibrary:Notify({Title = "Computer Alert", Description = "A computer has been completed!", Lifetime = 5})
      end
    end)
    table.insert(_o5019, _o5023)
  end
  return _o4981
end
_o4859["Games/Flee the Facility/Loader.lua"] = function(...)
  return function(_o5024)
    local _o5025 = {MainTabGroup = _o5024:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o5024:TabGroup({Name = "Universal"}), ThirdTabGroup = _o5024:TabGroup({Name = "Utilities"}), FourthTabGroup = _o5024:TabGroup({Name = "Settings"})}
    local _o5026 = {Gameplay = _o5025.MainTabGroup:Tab({Name = "Gameplay", Image = "rbxassetid://10734896881"}), Combat = _o5025.MainTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Player = _o5025.MainTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o5025.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o5025.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o5025.SecondaryTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o5025.SecondaryTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o5025.SecondaryTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o5025.ThirdTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o5025.ThirdTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o5025.FourthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o5025.FourthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o5027 = {["Computer Cheats"] = _o5026.Gameplay:Section({Side = "Left"}), ["Auto Farm"] = _o5026.Gameplay:Section({Side = "Left"}), ["Beast Cheats"] = _o5026.Gameplay:Section({Side = "Right"}), ["Universal Aimbot"] = _o5026.Combat:Section({Side = "Left", DisplayTitle = "Aimbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o5026.Combat:Section({Side = "Left", DisplayTitle = "Flickbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Triggerbot"] = _o5026.Combat:Section({Side = "Right", DisplayTitle = "Triggerbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Aim Assist"] = _o5026.Combat:Section({Side = "Right", DisplayTitle = "Aim Assist", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Client Movement"] = _o5026.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o5026.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o5026.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o5026.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o5026.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Core Visuals"] = _o5026.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o5026.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o5026.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Player Flinging"] = _o5026.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o5026.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Camera Modifications"] = _o5026.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Crosshairs"] = _o5026.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o5026.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o5026.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o5026.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o5026.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o5026.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o5026.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o5026.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o5026.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o5026.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o5026.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o5026.Server:Section({Side = "Left"}), ["Server Information"] = _o5026.Server:Section({Side = "Left"}), ["Player Information"] = _o5026.Server:Section({Side = "Left"}), ["Staff Watch"] = _o5026.Server:Section({Side = "Right"}), ["Server Logs"] = _o5026.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o5026.Server:Section({Side = "Right"}), ["Developer Mode"] = _o5026.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o5026.Debug:Section({Side = "Right"}), ["Log Reports"] = _o5026.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o5026.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o5026.Settings:Section({Side = "Right"})}
    return {TabGroups = _o5025, AvailableTabs = _o5026, Sections = _o5027}
  end
end
_o4859["Games/Flee the Facility/Pre.lua"] = function(...)
  getgenv().FleeTheFacilityLibrary = require("Games/Flee the Facility/Library/FleeTheFacilityLibrary.lua")
end
if type(_o4857) == "function" then
  _o4857(_o4859, _o4858, _o4860, _o4861)
end
return true
