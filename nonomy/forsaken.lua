local _o9859 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o9860 = {}
local _o9861 = {}
local _o9862 = {["Games/Forsaken/Features/Auto Play.lua"] = "Auto Play", ["Games/Forsaken/Features/Automation Settings.lua"] = "Automation Settings", ["Games/Forsaken/Features/Automation.lua"] = "Automation", ["Games/Forsaken/Features/GameSettings.lua"] = "GameSettings", ["Games/Forsaken/Features/Hunter Modifications.lua"] = "Hunter Modifications", ["Games/Forsaken/Features/Hunters Automation.lua"] = "Hunters Automation", ["Games/Forsaken/Features/Movement Modifications.lua"] = "Movement Modifications", ["Games/Forsaken/Features/Other Perception.lua"] = "Other Perception", ["Games/Forsaken/Features/Survivors Automation.lua"] = "Survivors Automation"}
local _o9863 = {["Games/Forsaken/Features/Auto Play.lua"] = {}, ["Games/Forsaken/Features/Automation Settings.lua"] = {}, ["Games/Forsaken/Features/Automation.lua"] = {}, ["Games/Forsaken/Features/GameSettings.lua"] = {}, ["Games/Forsaken/Features/Hunter Modifications.lua"] = {}, ["Games/Forsaken/Features/Hunters Automation.lua"] = {}, ["Games/Forsaken/Features/Movement Modifications.lua"] = {}, ["Games/Forsaken/Features/Other Perception.lua"] = {}, ["Games/Forsaken/Features/Survivors Automation.lua"] = {}}
_o9861["Games/Forsaken/Addons/ESPAddon.lua"] = function(...)
  return {GetTeamColor = function(_o9864)
    local _o9865 = _o9864
    if typeof(_o9864) == "Instance" and _o9864:IsA("Player") and _o9864.ClassName ~= "Model" then
      _o9865 = _o9864.Character or _o9864.CharacterAdded:Wait()
    end
    local _o9866 = NonomyLibrary:ReturnFeatures()
    local _o9867 = {["Killers"] = _o9866["Killer_Color"].Color, ["Survivors"] = _o9866["Survivor_Color"].Color, ["Spectators"] = Color3.fromRGB(255, 255, 255)}
    if _o9865.Parent.ClassName == "Folder" then
      if _o9867[_o9865.Parent.Name] then
        return _o9867[_o9865.Parent.Name]
      end
    end
    return Color3.fromRGB(255, 255, 255)
  end}
end
_o9861["Games/Forsaken/Features/Auto Play.lua"] = function(...)
  local _o9868 = "Auto Play"
  Sections[_o9868]:SubLabel({Text = "Completes every generator, then holds the highest point."})
  Sections[_o9868]:Toggle({Name = "Survivor Autoplay", KeybindEnabled = true, Default = false, Callback = function(_o9869)
    local _o9870 = NonomyLibrary:ReturnFeatures()["Auto_Play_Progress_Bar"]
    if not _o9869 then
      Utility:KillMaidInstance("AutoPlaySurvivor")
      ForsakenLibrary.ArmedGenerator = nil
      if _o9870 then
        _o9870:UpdateName("Auto Play Stopped")
        _o9870:SetProgress(0)
      end
      return
    end
    Maid.AutoPlaySurvivor = task.spawn(function()
      local _o9871 = false
      while task.wait(NonomyLibrary:ReturnFeatures()["Auto_Play_Action_Delay"]:GetValue()) do
        local _o9872 = false
        repeat
          if not ForsakenLibrary.IsFeatureOn("Auto_Play_Survivor") then
            return
          end
          local _o9873 = NonomyLibrary:ReturnFeatures()["Auto_Play_Progress_Bar"]
          if ForsakenLibrary.GetLocalRole() ~= "Survivor" then
            _o9871 = false
            if _o9873 then
              _o9873:UpdateName("Waiting For Round")
              _o9873:SetProgress(0)
            end
            _o9872 = true
            break
          end
          local _o9874, _o9875 = #ForsakenLibrary.GetAllGenerators(), #ForsakenLibrary.GetRoundGenerators()
          local _o9876, _o9877, _o9878, _o9879, _o9880 = _o9874 > 0 and (_o9874 - _o9875) / _o9874 * 100 or 100, NonomyLibrary:ReturnFeatures()["Auto_Play_Flee_Distance"]:GetValue(), ForsakenLibrary.GetRoundGenerators(), ForsakenLibrary.GetNearestKiller()
          if _o9879 and _o9880 and _o9880 <= _o9877 then
            _o9871 = false
            if _o9873 then
              _o9873:UpdateName(string.format("Evading %s", _o9879.Name))
              _o9873:SetProgress(_o9876)
            end
            local _o9881 = _o9879:FindFirstChild("HumanoidRootPart")
            local _o9882 = _o9881 and ForsakenLibrary.GetGeneratorFarthestFrom(_o9881.Position)
            if _o9882 then
              ForsakenLibrary.TeleportToGenerator(_o9882)
            else
              ForsakenLibrary.TeleportToHighestPoint()
            end
            _o9872 = true
            break
          end
          if #_o9878 > 0 then
            _o9871 = false
            if _o9873 then
              _o9873:UpdateName(string.format("Generators  %d / %d", _o9874 - _o9875, _o9874))
              _o9873:SetProgress(_o9876)
            end
            local _o9883 = ForsakenLibrary.GetNearestGenerator()
            if _o9883 then
              local _o9884 = NonomyLibrary:ReturnFeatures()
              local _o9885, _o9886 = _o9884["Generator_Interaction_Delay"]:GetValue(), ForsakenLibrary.GetSelectedOption("Generator_Delay_Type") == "Random"
              ForsakenLibrary.TeleportToGenerator(_o9883)
              ForsakenLibrary.FixGeneratorOnce(_o9883, _o9885, _o9886, function()
                if not ForsakenLibrary.IsFeatureOn("Auto_Play_Survivor") then
                  return false
                end
                local _o9887, _o9888 = ForsakenLibrary.GetNearestKiller()
                return not (_o9887 and _o9888 and _o9888 <= _o9877)
              end, false)
            end
            _o9872 = true
            break
          end
          local _o9889, _o9890, _o9891, _o9892 = Utility:GetHumanoidRootPart(), ForsakenLibrary.GetHighestStandablePart()
          if not (_o9889 and _o9890 and _o9891) then
            _o9872 = true
            break
          end
          if _o9891 - _o9889.Position.Y <= ForsakenLibrary.HighPointHoldTolerance then
            _o9871 = true
            if _o9873 then
              _o9873:UpdateName("Holding High Ground")
              _o9873:SetProgress(100)
            end
            _o9872 = true
            break
          end
          if _o9873 then
            _o9873:UpdateName("Moving To High Ground")
            _o9873:SetProgress(100)
          end
          if _o9892 then
            ForsakenLibrary.TeleportSafely(Vector3.new(_o9890.Position.X, _o9892 + ForsakenLibrary.HighPointStandOffset, _o9890.Position.Z))
            task.wait(ForsakenLibrary.HighPointApproachPause)
          end
          local _o9893 = ForsakenLibrary.TeleportSafely(Vector3.new(_o9890.Position.X, _o9891 + ForsakenLibrary.HighPointStandOffset, _o9890.Position.Z))
          if not _o9893 then
            if _o9873 then
              _o9873:UpdateName("No Safe Spot")
            end
            _o9872 = true
            break
          end
          if not _o9871 then
            Utility:Notify("Forsaken", "Generators done, holding the highest point.", 3)
          end
          _o9871 = true
          _o9872 = true
        until true
        if not _o9872 then
          break
        end
      end
    end)
  end}, "Auto_Play_Survivor")
  Sections[_o9868]:Slider({Name = "Evade Radius", Default = 30, Minimum = 10, Maximum = 120, DisplayMethod = "Round", Callback = function(_o9894)
  end}, "Auto_Play_Flee_Distance")
  Sections[_o9868]:Slider({Name = "Action Interval", Default = 0.25, Minimum = 0.050000000000000003, Maximum = 2, DisplayMethod = "Hundredths", Callback = function(_o9895)
  end}, "Auto_Play_Action_Delay")
  Sections[_o9868]:ProgressBar({Name = "Round Progress", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Auto_Play_Progress_Bar")
end
_o9861["Games/Forsaken/Features/Automation Settings.lua"] = function(...)
  local _o9896 = "Automation Settings"
  Sections[_o9896]:Slider({Name = "Pickup Range", Default = 15, Minimum = 1, Maximum = 100, DisplayMethod = "Round", Callback = function(_o9897)
  end}, "Pickup_Range")
  Sections[_o9896]:Slider({Name = "Disarm Range", Default = 15, Minimum = 1, Maximum = 100, DisplayMethod = "Round", Callback = function(_o9898)
  end}, "Disarm_Range")
end
_o9861["Games/Forsaken/Features/Automation.lua"] = function(...)
  local _o9899 = "Automation"
  Sections[_o9899]:Toggle({Name = "Auto Generators", KeybindEnabled = true, Default = false, Callback = function(_o9900)
    local _o9901 = NonomyLibrary:ReturnFeatures()["Generator_Progress_Bar"]
    if not _o9900 then
      Utility:KillMaidInstance("AutoGenerators")
      Utility:KillMaidInstance("GeneratorProgressConnection")
      Maid.GeneratorWatched = nil
      ForsakenLibrary.ArmedGenerator = nil
      if _o9901 then
        _o9901:UpdateName("Auto Generators Stopped")
        _o9901:SetProgress(0)
      end
      return
    end
    Maid.AutoGenerators = task.spawn(function()
      while task.wait(0.25) do
        local _o9902 = false
        repeat
          local _o9903 = NonomyLibrary:ReturnFeatures()
          if not _o9903["Auto_Generators"].State then
            return
          end
          local _o9904 = _o9903["Generator_Progress_Bar"]
          if ForsakenLibrary.GetLocalRole() ~= "Survivor" then
            if _o9904 then
              _o9904:UpdateName("Waiting For Round")
              _o9904:SetProgress(0)
            end
            _o9902 = true
            break
          end
          local _o9905, _o9906 = #ForsakenLibrary.GetAllGenerators(), #ForsakenLibrary.GetRoundGenerators()
          if _o9904 and _o9905 > 0 and _o9906 == 0 then
            _o9904:UpdateName("All Done")
            _o9904:SetProgress(100)
            _o9902 = true
            break
          end
          local _o9907, _o9908 = ForsakenLibrary.GetGeneratorTarget()
          if not _o9907 then
            if _o9904 then
              _o9904:UpdateName("Waiting For Generator")
              _o9904:SetProgress(0)
            end
            _o9902 = true
            break
          end
          local _o9909 = _o9907:FindFirstChild("Progress")
          if _o9909 and Maid.GeneratorWatched ~= _o9907 then
            Utility:KillMaidInstance("GeneratorProgressConnection")
            Maid.GeneratorWatched = _o9907
            Maid.GeneratorProgressConnection = _o9909.Changed:Connect(function()
              local _o9910 = NonomyLibrary:ReturnFeatures()["Generator_Progress_Bar"]
              if not _o9910 then
                return
              end
              local _o9911, _o9912 = ForsakenLibrary.GetGeneratorSegments(_o9907)
              _o9910:UpdateName(string.format("Generator [%d/%d]  -  %d left", _o9911, _o9912, #ForsakenLibrary.GetRoundGenerators()))
              _o9910:SetProgress(_o9912 > 0 and _o9911 / _o9912 * 100 or 0)
            end)
          end
          if _o9904 then
            local _o9913, _o9914 = ForsakenLibrary.GetGeneratorSegments(_o9907)
            _o9904:UpdateName(string.format("Generator [%d/%d]  -  %d left", _o9913, _o9914, _o9906))
            _o9904:SetProgress(_o9914 > 0 and _o9913 / _o9914 * 100 or 0)
          end
          local _o9915, _o9916 = _o9903["Generator_Interaction_Delay"]:GetValue(), ForsakenLibrary.GetSelectedOption("Generator_Delay_Type") == "Random"
          if _o9908 == "Teleport" then
            ForsakenLibrary.TeleportToGenerator(_o9907)
          end
          ForsakenLibrary.FixGeneratorOnce(_o9907, _o9915, _o9916, function()
            return NonomyLibrary:ReturnFeatures()["Auto_Generators"].State
          end, _o9908 == "Opened")
          if _o9904 and #ForsakenLibrary.GetRoundGenerators() == 0 then
            _o9904:UpdateName("All Generators Complete")
            _o9904:SetProgress(100)
          end
          _o9902 = true
        until true
        if not _o9902 then
          break
        end
      end
    end)
  end}, "Auto_Generators")
  Sections[_o9899]:Slider({Name = "Generator Delay", Default = 3.5, Minimum = 1.5, Maximum = 5, Suffix = "s", DisplayMethod = "Hundredths", Callback = function(_o9917)
  end}, "Generator_Interaction_Delay")
  Sections[_o9899]:Dropdown({Name = "Approach Mode", Search = true, Multi = false, Required = true, Options = {"In Range", "Opened", "Teleport"}, Default = 2, Callback = function(_o9918)
  end}, "Auto_Generators_Mode")
  Sections[_o9899]:Dropdown({Name = "Delay Type", Search = true, Multi = false, Required = true, Options = {"Fixed", "Random"}, Default = 1, Callback = function(_o9919)
  end}, "Generator_Delay_Type")
  Sections[_o9899]:ProgressBar({Name = "Generator Progress", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Generator_Progress_Bar")
  Sections[_o9899]:Divider()
  Sections[_o9899]:Toggle({Name = "Auto Loot", KeybindEnabled = true, Default = false, Callback = function(_o9920)
    if not _o9920 then
      Utility:KillMaidInstance("AutoPickup")
      return
    end
    Maid.AutoPickup = task.spawn(function()
      while task.wait(0.25) do
        local _o9921 = false
        repeat
          local _o9922 = NonomyLibrary:ReturnFeatures()
          if not _o9922["Auto_Pickup"].State then
            return
          end
          if ForsakenLibrary.GetLocalRole() == "Killer" then
            task.wait(1)
            _o9921 = true
            break
          end
          local _o9923, _o9924 = _o9922["Pickup_Range"]:GetValue(), ForsakenLibrary.GetSelectedOption("Item_Pickup_Mode") == "Teleport"
          for _o9925, _o9926 in ipairs(ForsakenLibrary.GetMapItems()) do
            if not NonomyLibrary:ReturnFeatures()["Auto_Pickup"].State then
              break
            end
            local _o9927 = Utility:GetHumanoidRootPart()
            if _o9926.Tool.Parent and _o9926.Anchor and _o9927 then
              local _o9928 = (_o9926.Anchor.Position - _o9927.Position).Magnitude
              if _o9928 <= _o9923 then
                if _o9924 then
                  ForsakenLibrary.TeleportToItem(_o9926)
                  task.wait(0.20000000000000001)
                end
                ForsakenLibrary.CollectItem(_o9926)
                task.wait(0.14999999999999999)
              end
            end
          end
          task.wait(0.5)
          _o9921 = true
        until true
        if not _o9921 then
          break
        end
      end
    end)
  end}, "Auto_Pickup")
  Sections[_o9899]:Dropdown({Name = "Pickup Mode", Search = true, Multi = false, Required = true, Options = {"Teleport", "In Range"}, Default = 2, Callback = function(_o9929)
  end}, "Item_Pickup_Mode")
  Sections[_o9899]:SubLabel({Name = "In Range never teleports - it only grabs items you are already close enough to."})
  Sections[_o9899]:Divider()
  Sections[_o9899]:Toggle({Name = "Auto Disarm Traps", KeybindEnabled = true, Default = false, Callback = function(_o9930)
    if not _o9930 then
      Utility:KillMaidInstance("AutoDisarm")
      return
    end
    Maid.AutoDisarm = task.spawn(function()
      while task.wait(0.34999999999999998) do
        local _o9931 = false
        repeat
          local _o9932 = NonomyLibrary:ReturnFeatures()
          if not _o9932["Auto_Disarm"].State then
            return
          end
          if ForsakenLibrary.GetLocalRole() ~= "Survivor" then
            _o9931 = true
            break
          end
          local _o9933 = _o9932["Disarm_Range"]:GetValue()
          ForsakenLibrary.FirePromptsInRange(ForsakenLibrary.GetDisarmPrompts(), _o9933)
          _o9931 = true
        until true
        if not _o9931 then
          break
        end
      end
    end)
  end}, "Auto_Disarm")
end
_o9861["Games/Forsaken/Features/GameSettings.lua"] = function(...)
  local _o9934 = "GameSettings"
  Sections[_o9934]:Button({Name = "Reset Feature States", KeybindEnabled = true, Callback = function()
    ForsakenLibrary.ResetAllFeatures()
    Utility:Notify("Forsaken", "Feature states reset.", 3)
  end}, "Reset_Feature_States")
end
_o9861["Games/Forsaken/Features/Hunter Modifications.lua"] = function(...)
  local _o9935 = "Hunter Modifications"
  Sections[_o9935]:Header({Text = "Map Barriers"})
  Sections[_o9935]:Toggle({Name = "Bypass Killer Barriers", KeybindEnabled = true, Default = false, Callback = function(_o9936)
    if not _o9936 then
      Utility:KillMaidInstance("KillerWallsConnection")
      Utility:KillMaidInstance("KillerWallsRespawn")
      ForsakenLibrary.RestoreCharacterCollisionGroups(Maid.KillerWallGroups)
      Maid.KillerWallGroups = nil
      return
    end
    Maid.KillerWallGroups = {}
    ForsakenLibrary.SetCharacterCollisionGroup(ForsakenLibrary.BarrierPassGroup, Maid.KillerWallGroups)
    local _o9937 = Utility:GetPlayer().Character
    if _o9937 then
      Maid.KillerWallsConnection = _o9937.DescendantAdded:Connect(function(_o9938)
        if _o9938:IsA("BasePart") then
          if Maid.KillerWallGroups[_o9938] == nil then
            Maid.KillerWallGroups[_o9938] = _o9938.CollisionGroup
          end
          _o9938.CollisionGroup = ForsakenLibrary.BarrierPassGroup
        end
      end)
    end
    Maid.KillerWallsRespawn = Utility:GetPlayer().CharacterAdded:Connect(function(_o9939)
      _o9939:WaitForChild("HumanoidRootPart", 10)
      Maid.KillerWallGroups = {}
      ForsakenLibrary.SetCharacterCollisionGroup(ForsakenLibrary.BarrierPassGroup, Maid.KillerWallGroups)
      Utility:KillMaidInstance("KillerWallsConnection")
      Maid.KillerWallsConnection = _o9939.DescendantAdded:Connect(function(_o9940)
        if _o9940:IsA("BasePart") then
          if Maid.KillerWallGroups[_o9940] == nil then
            Maid.KillerWallGroups[_o9940] = _o9940.CollisionGroup
          end
          _o9940.CollisionGroup = ForsakenLibrary.BarrierPassGroup
        end
      end)
    end)
  end}, "Walk_Through_Killer_Walls")
  Sections[_o9935]:Divider()
  Sections[_o9935]:Header({Text = "Screen Effects"})
  Sections[_o9935]:Toggle({Name = "Suppress Status Overlays", KeybindEnabled = true, Default = false, Callback = function(_o9941)
    if not _o9941 then
      ForsakenLibrary.ReleaseStore(Maid.GlitchOverlay, "Visible", true)
      Maid.GlitchOverlay = nil
      return
    end
    Maid.GlitchOverlay = {}
    local _o9942 = Utility:GetPlayer()
    local _o9943 = _o9942 and _o9942:FindFirstChildOfClass("PlayerGui")
    local _o9944 = _o9943 and _o9943:FindFirstChild("TemporaryUI")
    if not _o9944 then
      return
    end
    for _o9945, _o9946 in ipairs(_o9944:GetChildren()) do
      if ForsakenLibrary.IsGlitchOverlay(_o9946) then
        ForsakenLibrary.PinProperty(Maid.GlitchOverlay, _o9946, "Visible", false)
      end
    end
    Maid.GlitchOverlay.ChildAddedConnection = _o9944.ChildAdded:Connect(function(_o9947)
      if ForsakenLibrary.IsGlitchOverlay(_o9947) then
        ForsakenLibrary.PinProperty(Maid.GlitchOverlay, _o9947, "Visible", false)
      end
    end)
    Maid.GlitchOverlay.ChildRemovedConnection = _o9944.ChildRemoved:Connect(function(_o9948)
      if Maid.GlitchOverlay[_o9948] then
        Maid.GlitchOverlay[_o9948]:Disconnect()
        Maid.GlitchOverlay[_o9948] = nil
      end
    end)
  end}, "Disable_Glitch_Overlay")
  Sections[_o9935]:Toggle({Name = "Suppress Vision Effects", KeybindEnabled = true, Default = false, Callback = function(_o9949)
    if not _o9949 then
      ForsakenLibrary.ReleaseStore(Maid.VisionEffects)
      Maid.VisionEffects = nil
      ForsakenLibrary.RestoreOverride("VisionEffects", "Enabled")
      ForsakenLibrary.RestoreOverride("VisionExposure", "ExposureCompensation")
      return
    end
    Maid.VisionEffects = {}
    for _o9950, _o9951 in ipairs(Services.Lighting:GetChildren()) do
      if ForsakenLibrary.VisionEffectNames[_o9951.Name] then
        ForsakenLibrary.ApplyOverride("VisionEffects", {_o9951}, "Enabled", false)
        ForsakenLibrary.PinProperty(Maid.VisionEffects, _o9951, "Enabled", false)
      end
    end
    Maid.VisionEffects.ChildAddedConnection = Services.Lighting.ChildAdded:Connect(function(_o9952)
      if ForsakenLibrary.VisionEffectNames[_o9952.Name] then
        ForsakenLibrary.ApplyOverride("VisionEffects", {_o9952}, "Enabled", false)
        ForsakenLibrary.PinProperty(Maid.VisionEffects, _o9952, "Enabled", false)
      end
    end)
    Maid.VisionEffects.ChildRemovedConnection = Services.Lighting.ChildRemoved:Connect(function(_o9953)
      if Maid.VisionEffects[_o9953] then
        Maid.VisionEffects[_o9953]:Disconnect()
        Maid.VisionEffects[_o9953] = nil
      end
    end)
    ForsakenLibrary.ApplyOverride("VisionExposure", {Services.Lighting}, "ExposureCompensation", 0)
    ForsakenLibrary.PinProperty(Maid.VisionEffects, Services.Lighting, "ExposureCompensation", 0)
  end}, "Disable_Vision_Effects")
  Sections[_o9935]:Toggle({Name = "Suppress Subspace Distortion", KeybindEnabled = true, Default = false, Callback = function(_o9954)
    if not _o9954 then
      Utility:KillMaidInstance("SubspaceConnection")
      Utility:KillMaidInstance("SubspaceSweep")
      return
    end
    ForsakenLibrary.CancelSubspace()
    Maid.SubspaceConnection = Services.Lighting.ChildAdded:Connect(function(_o9955)
      if not ForsakenLibrary.IsFeatureOn("Suppress_Subspace") then
        return
      end
      if not ForsakenLibrary.SubspaceEffectNames[_o9955.Name] then
        return
      end
      ForsakenLibrary.CancelSubspace()
      ForsakenLibrary.NotifyReason("Subspace_Blocked", "Blocked Taph's Subspace distortion.")
    end)
    Maid.SubspaceSweep = task.spawn(function()
      while task.wait(0.25) do
        if not ForsakenLibrary.IsFeatureOn("Suppress_Subspace") then
          return
        end
        ForsakenLibrary.CancelSubspace()
      end
    end)
  end}, "Suppress_Subspace")
  Sections[_o9935]:Divider()
  Sections[_o9935]:Header({Text = "John Doe"})
  Sections[_o9935]:Toggle({Name = "Bypass Spike Walls", KeybindEnabled = true, Default = false, Callback = function(_o9956)
    if not _o9956 then
      Utility:KillMaidInstance("SpikeBypassConnection")
      Utility:KillMaidInstance("SpikeBypassRebind")
      ForsakenLibrary.RestoreCharacterCollisionGroups(Maid.SpikeBypassGroups)
      Maid.SpikeBypassGroups = nil
      return
    end
    Maid.SpikeBypassGroups = {}
    local _o9957 = ForsakenLibrary.GetEffectRoot()
    if _o9957 then
      for _o9958, _o9959 in ipairs(_o9957:GetChildren()) do
        if _o9959.Name == ForsakenLibrary.SpikeModelName then
          ForsakenLibrary.SetModelCollisionGroup(_o9959, ForsakenLibrary.SpikePassGroup, Maid.SpikeBypassGroups)
        end
      end
      Maid.SpikeBypassConnection = _o9957.ChildAdded:Connect(function(_o9960)
        if _o9960.Name == ForsakenLibrary.SpikeModelName then
          ForsakenLibrary.SetModelCollisionGroup(_o9960, ForsakenLibrary.SpikePassGroup, Maid.SpikeBypassGroups)
        end
      end)
    end
    Maid.SpikeBypassRebind = Services.Workspace.Map.ChildAdded:Connect(function(_o9961)
      if _o9961.Name ~= "Ingame" then
        return
      end
      Utility:KillMaidInstance("SpikeBypassConnection")
      Maid.SpikeBypassConnection = _o9961.ChildAdded:Connect(function(_o9962)
        if _o9962.Name == ForsakenLibrary.SpikeModelName then
          ForsakenLibrary.SetModelCollisionGroup(_o9962, ForsakenLibrary.SpikePassGroup, Maid.SpikeBypassGroups)
        end
      end)
    end)
  end}, "Bypass_Spike_Walls")
  Sections[_o9935]:Divider()
  Sections[_o9935]:Header({Text = "Awareness"})
  Sections[_o9935]:Toggle({Name = "Ability Notifications", KeybindEnabled = true, Default = false, Callback = function(_o9963)
    if not _o9963 then
      ForsakenLibrary.ReleaseStore(Maid.AbilityCallout)
      Maid.AbilityCallout = nil
      return
    end
    Maid.AbilityCallout = {}
    local _o9964 = {}
    ForsakenLibrary.HookKillerAnimations(Maid.AbilityCallout, function(_o9965, _o9966)
      if not ForsakenLibrary.IsFeatureOn("Killer_Ability_Callout") then
        return
      end
      local _o9967 = ForsakenLibrary.GetAbilityFromTrack(_o9965, _o9966)
      if not _o9967 then
        return
      end
      local _o9968, _o9969 = Utility:GetHumanoidRootPart(), _o9965:FindFirstChild("HumanoidRootPart")
      if not (_o9968 and _o9969) then
        return
      end
      local _o9970 = (_o9969.Position - _o9968.Position).Magnitude
      if _o9970 > ForsakenLibrary.CalloutRange then
        return
      end
      local _o9971 = _o9965.Name .. _o9967
      if _o9964[_o9971] and os.clock() - _o9964[_o9971] < 1 then
        return
      end
      _o9964[_o9971] = os.clock()
      Utility:Notify(_o9965.Name, string.format("%s  -  %d studs", _o9967, math.floor(_o9970)), 3)
    end)
  end}, "Killer_Ability_Callout")
  Sections[_o9935]:Toggle({Name = "Projectile Threat Warning", KeybindEnabled = true, Default = false, Callback = function(_o9972)
    if not _o9972 then
      ForsakenLibrary.ReleaseStore(Maid.ThreatWatchers)
      Maid.ThreatWatchers = nil
      Utility:KillMaidInstance("ThreatTracker")
      ForsakenLibrary.ClearThreatGlow()
      return
    end
    Maid.ThreatWatchers = {}
    ForsakenLibrary.HookKillerAnimations(Maid.ThreatWatchers, function(_o9973, _o9974)
      if not ForsakenLibrary.IsFeatureOn("Projectile_Threat_Warning") then
        return
      end
      local _o9975 = _o9974.Animation
      if not _o9975 then
        return
      end
      local _o9976 = ForsakenLibrary.GetThreatSkill(_o9973, _o9975.AnimationId)
      if not _o9976 then
        return
      end
      local _o9977 = _o9973:FindFirstChild("HumanoidRootPart")
      if not _o9977 then
        return
      end
      Utility:KillMaidInstance("ThreatTracker")
      local _o9978, _o9979, _o9980, _o9981 = _o9977.Position, _o9977.CFrame.LookVector, _o9976.Radius or ForsakenLibrary.DefaultThreatRadius, _o9976.Speed or ForsakenLibrary.DefaultProjectileSpeed
      Maid.ThreatTracker = task.spawn(function()
        task.wait(_o9976.Windup or 0)
        local _o9982, _o9983 = os.clock(), false
        while ForsakenLibrary.IsFeatureOn("Projectile_Threat_Warning") do
          local _o9984 = (os.clock() - _o9982) * _o9981
          local _o9985 = _o9978 + _o9979 * _o9984
          local _o9986, _o9987, _o9988 = ForsakenLibrary.PredictProjectileHit(_o9985, _o9979, _o9981, _o9980)
          if _o9986 == nil then
            break
          end
          if not _o9986 and _o9987 == 0 then
            break
          end
          if _o9986 then
            ForsakenLibrary.SetThreatGlow(ForsakenLibrary.ThreatHitColour)
            if not _o9983 then
              _o9983 = true
              Utility:Notify("Forsaken", string.format("%s incoming - move %s  (%.1fs)", _o9976.Label, ForsakenLibrary.GetDodgeSide(_o9988, _o9979), _o9987), 3)
            end
          else
            ForsakenLibrary.SetThreatGlow(ForsakenLibrary.ThreatSafeColour)
          end
          if _o9987 <= 0 then
            break
          end
          Services.RunService.RenderStepped:Wait()
        end
        task.wait(ForsakenLibrary.ThreatTrackMargin)
        ForsakenLibrary.ClearThreatGlow()
        Maid.ThreatTracker = nil
      end)
    end)
  end}, "Projectile_Threat_Warning")
end
_o9861["Games/Forsaken/Features/Hunters Automation.lua"] = function(...)
  local _o9989 = "Hunters Automation"
  Sections[_o9989]:Header({Text = "Nosferatu"})
  Sections[_o9989]:Toggle({Name = "Auto Reel", KeybindEnabled = true, Default = false, Callback = function(_o9990)
    if not _o9990 then
      Utility:KillMaidInstance("NoxferatuAutoReel")
      return
    end
    Maid.NoxferatuAutoReel = task.spawn(function()
      local _o9991
      while task.wait() do
        local _o9992 = false
        repeat
          local _o9993 = NonomyLibrary:ReturnFeatures()
          if not _o9993["Noxferatu_Auto_Reel"].State then
            return
          end
          if not ForsakenLibrary.GetQTEFrame() then
            _o9991 = nil
            task.wait(0.20000000000000001)
            _o9992 = true
            break
          end
          local _o9994 = ForsakenLibrary.GetQTEMobileButton()
          if _o9994 then
            if _o9994 ~= _o9991 then
              _o9991 = _o9994
              task.wait(_o9993["Reel_Input_Delay"]:GetValue())
              ForsakenLibrary.PressMobileButton(_o9994)
            end
            _o9992 = true
            break
          end
          local _o9995 = ForsakenLibrary.GetQTEPrompt()
          if not _o9995 then
            _o9992 = true
            break
          end
          if _o9995 ~= _o9991 then
            local _o9996 = ForsakenLibrary.GetQTEKeyCode(_o9995)
            if _o9996 then
              _o9991 = _o9995
              task.wait(_o9993["Reel_Input_Delay"]:GetValue())
              ForsakenLibrary.SendKey(_o9996)
            end
          end
          _o9992 = true
        until true
        if not _o9992 then
          break
        end
      end
    end)
  end}, "Noxferatu_Auto_Reel")
  Sections[_o9989]:Slider({Name = "Reel Input Delay", Default = 0.059999999999999998, Minimum = 0, Maximum = 0.5, DisplayMethod = "Hundredths", Callback = function(_o9997)
  end}, "Reel_Input_Delay")
  Sections[_o9989]:Divider()
  Sections[_o9989]:SubLabel({Text = "Aim assist per Hunter skill."})
  Sections[_o9989]:Header({Text = "Guest 666"})
  Sections[_o9989]:Toggle({Name = "Infernal Cry", KeybindEnabled = true, Default = false, Callback = function(_o9998)
    if not ForsakenLibrary.AnyAimSkillEnabled() then
      ForsakenLibrary.ReleaseStore(Maid.AimCastConnections)
      Utility:KillMaidInstance("AimLockConnection")
      if Maid.AimMouseModule and Maid.OriginalGetMousePosition then
        Maid.AimMouseModule.GetMousePos = Maid.OriginalGetMousePosition
      end
      Maid.AimCastConnections = nil
      Maid.AimMouseModule = nil
      Maid.OriginalGetMousePosition = nil
      return
    end
    if Maid.AimCastConnections then
      return
    end
    Maid.AimMouseModule = ForsakenLibrary.GetMousePositionModule()
    if Maid.AimMouseModule then
      Maid.OriginalGetMousePosition = Maid.AimMouseModule.GetMousePos
      Maid.AimMouseModule.GetMousePos = ForsakenLibrary.BuildAimHook(Maid.OriginalGetMousePosition, function()
        return ForsakenLibrary.IsFeatureOn, ForsakenLibrary.IsFeatureOn("Aim_Prediction")
      end)
    end
    Maid.AimCastConnections = {}
    ForsakenLibrary.HookOwnAnimations(Maid.AimCastConnections, function(_o9999)
      local _o10000 = _o9999.Animation
      if not _o10000 then
        return
      end
      local _o10001 = ForsakenLibrary.GetCastingAimSkill(_o10000.AnimationId)
      if not _o10001 then
        return
      end
      local _o10002 = ForsakenLibrary.GetAimTarget(nil, _o10001.Sight, ForsakenLibrary.AimLevelTolerance)
      if not _o10002 then
        ForsakenLibrary.NotifyThrottled("No clear target - holding " .. _o10001.Label)
        return
      end
      local _o10003, _o10004 = ForsakenLibrary.IsFeatureOn("Aim_Prediction"), os.clock() + ForsakenLibrary.FaceTrackTime
      while os.clock() < _o10004 do
        if not ForsakenLibrary.IsFeatureOn(_o10001.Key) then
          break
        end
        local _o10005, _o10006 = ForsakenLibrary.PredictPosition(_o10002, _o10003, _o10001.Speed, _o10001.Windup), Utility:GetHumanoidRootPart()
        if not (_o10005 and _o10006) then
          break
        end
        local _o10007 = Vector3.new(_o10005.X, _o10006.Position.Y, _o10005.Z)
        _o10006.CFrame = CFrame.new(_o10006.Position, _o10007)
        Services.RunService.Heartbeat:Wait()
      end
    end)
    Maid.AimLockConnection = Services.RunService.RenderStepped:Connect(function()
      if ForsakenLibrary.GetSelectedOption("Aim_Mode") ~= "Lock On" then
        return
      end
      local _o10008 = ForsakenLibrary.GetSkillsForKiller(ForsakenLibrary.IsFeatureOn)[1]
      if not _o10008 then
        return
      end
      ForsakenLibrary.LockCameraTo(ForsakenLibrary.GetAimTarget(), ForsakenLibrary.IsFeatureOn("Aim_Prediction"), _o10008.Speed, _o10008.Windup)
    end)
  end}, "Aim_Infernal_Cry")
  Sections[_o9989]:Divider()
  Sections[_o9989]:Header({Text = "1x1x1x1"})
  Sections[_o9989]:Toggle({Name = "Mass Infection", KeybindEnabled = true, Default = false, Callback = function(_o10009)
    if not ForsakenLibrary.AnyAimSkillEnabled() then
      ForsakenLibrary.ReleaseStore(Maid.AimCastConnections)
      Utility:KillMaidInstance("AimLockConnection")
      if Maid.AimMouseModule and Maid.OriginalGetMousePosition then
        Maid.AimMouseModule.GetMousePos = Maid.OriginalGetMousePosition
      end
      Maid.AimCastConnections = nil
      Maid.AimMouseModule = nil
      Maid.OriginalGetMousePosition = nil
      return
    end
    if Maid.AimCastConnections then
      return
    end
    Maid.AimMouseModule = ForsakenLibrary.GetMousePositionModule()
    if Maid.AimMouseModule then
      Maid.OriginalGetMousePosition = Maid.AimMouseModule.GetMousePos
      Maid.AimMouseModule.GetMousePos = ForsakenLibrary.BuildAimHook(Maid.OriginalGetMousePosition, function()
        return ForsakenLibrary.IsFeatureOn, ForsakenLibrary.IsFeatureOn("Aim_Prediction")
      end)
    end
    Maid.AimCastConnections = {}
    ForsakenLibrary.HookOwnAnimations(Maid.AimCastConnections, function(_o10010)
      local _o10011 = _o10010.Animation
      if not _o10011 then
        return
      end
      local _o10012 = ForsakenLibrary.GetCastingAimSkill(_o10011.AnimationId)
      if not _o10012 then
        return
      end
      local _o10013 = ForsakenLibrary.GetAimTarget(nil, _o10012.Sight, ForsakenLibrary.AimLevelTolerance)
      if not _o10013 then
        ForsakenLibrary.NotifyThrottled("No clear target - holding " .. _o10012.Label)
        return
      end
      local _o10014, _o10015 = ForsakenLibrary.IsFeatureOn("Aim_Prediction"), os.clock() + ForsakenLibrary.FaceTrackTime
      while os.clock() < _o10015 do
        if not ForsakenLibrary.IsFeatureOn(_o10012.Key) then
          break
        end
        local _o10016, _o10017 = ForsakenLibrary.PredictPosition(_o10013, _o10014, _o10012.Speed, _o10012.Windup), Utility:GetHumanoidRootPart()
        if not (_o10016 and _o10017) then
          break
        end
        local _o10018 = Vector3.new(_o10016.X, _o10017.Position.Y, _o10016.Z)
        _o10017.CFrame = CFrame.new(_o10017.Position, _o10018)
        Services.RunService.Heartbeat:Wait()
      end
    end)
    Maid.AimLockConnection = Services.RunService.RenderStepped:Connect(function()
      if ForsakenLibrary.GetSelectedOption("Aim_Mode") ~= "Lock On" then
        return
      end
      local _o10019 = ForsakenLibrary.GetSkillsForKiller(ForsakenLibrary.IsFeatureOn)[1]
      if not _o10019 then
        return
      end
      ForsakenLibrary.LockCameraTo(ForsakenLibrary.GetAimTarget(), ForsakenLibrary.IsFeatureOn("Aim_Prediction"), _o10019.Speed, _o10019.Windup)
    end)
  end}, "Aim_Mass_Infection")
  Sections[_o9989]:Toggle({Name = "Entanglement", KeybindEnabled = true, Default = false, Callback = function(_o10020)
    if not ForsakenLibrary.AnyAimSkillEnabled() then
      ForsakenLibrary.ReleaseStore(Maid.AimCastConnections)
      Utility:KillMaidInstance("AimLockConnection")
      if Maid.AimMouseModule and Maid.OriginalGetMousePosition then
        Maid.AimMouseModule.GetMousePos = Maid.OriginalGetMousePosition
      end
      Maid.AimCastConnections = nil
      Maid.AimMouseModule = nil
      Maid.OriginalGetMousePosition = nil
      return
    end
    if Maid.AimCastConnections then
      return
    end
    Maid.AimMouseModule = ForsakenLibrary.GetMousePositionModule()
    if Maid.AimMouseModule then
      Maid.OriginalGetMousePosition = Maid.AimMouseModule.GetMousePos
      Maid.AimMouseModule.GetMousePos = ForsakenLibrary.BuildAimHook(Maid.OriginalGetMousePosition, function()
        return ForsakenLibrary.IsFeatureOn, ForsakenLibrary.IsFeatureOn("Aim_Prediction")
      end)
    end
    Maid.AimCastConnections = {}
    ForsakenLibrary.HookOwnAnimations(Maid.AimCastConnections, function(_o10021)
      local _o10022 = _o10021.Animation
      if not _o10022 then
        return
      end
      local _o10023 = ForsakenLibrary.GetCastingAimSkill(_o10022.AnimationId)
      if not _o10023 then
        return
      end
      local _o10024 = ForsakenLibrary.GetAimTarget(nil, _o10023.Sight, ForsakenLibrary.AimLevelTolerance)
      if not _o10024 then
        ForsakenLibrary.NotifyThrottled("No clear target - holding " .. _o10023.Label)
        return
      end
      local _o10025, _o10026 = ForsakenLibrary.IsFeatureOn("Aim_Prediction"), os.clock() + ForsakenLibrary.FaceTrackTime
      while os.clock() < _o10026 do
        if not ForsakenLibrary.IsFeatureOn(_o10023.Key) then
          break
        end
        local _o10027, _o10028 = ForsakenLibrary.PredictPosition(_o10024, _o10025, _o10023.Speed, _o10023.Windup), Utility:GetHumanoidRootPart()
        if not (_o10027 and _o10028) then
          break
        end
        local _o10029 = Vector3.new(_o10027.X, _o10028.Position.Y, _o10027.Z)
        _o10028.CFrame = CFrame.new(_o10028.Position, _o10029)
        Services.RunService.Heartbeat:Wait()
      end
    end)
    Maid.AimLockConnection = Services.RunService.RenderStepped:Connect(function()
      if ForsakenLibrary.GetSelectedOption("Aim_Mode") ~= "Lock On" then
        return
      end
      local _o10030 = ForsakenLibrary.GetSkillsForKiller(ForsakenLibrary.IsFeatureOn)[1]
      if not _o10030 then
        return
      end
      ForsakenLibrary.LockCameraTo(ForsakenLibrary.GetAimTarget(), ForsakenLibrary.IsFeatureOn("Aim_Prediction"), _o10030.Speed, _o10030.Windup)
    end)
  end}, "Aim_Entanglement")
  Sections[_o9989]:Divider()
  Sections[_o9989]:Header({Text = "Noli"})
  Sections[_o9989]:Toggle({Name = "Nova", KeybindEnabled = true, Default = false, Callback = function(_o10031)
    if not ForsakenLibrary.AnyAimSkillEnabled() then
      ForsakenLibrary.ReleaseStore(Maid.AimCastConnections)
      Utility:KillMaidInstance("AimLockConnection")
      if Maid.AimMouseModule and Maid.OriginalGetMousePosition then
        Maid.AimMouseModule.GetMousePos = Maid.OriginalGetMousePosition
      end
      Maid.AimCastConnections = nil
      Maid.AimMouseModule = nil
      Maid.OriginalGetMousePosition = nil
      return
    end
    if Maid.AimCastConnections then
      return
    end
    Maid.AimMouseModule = ForsakenLibrary.GetMousePositionModule()
    if Maid.AimMouseModule then
      Maid.OriginalGetMousePosition = Maid.AimMouseModule.GetMousePos
      Maid.AimMouseModule.GetMousePos = ForsakenLibrary.BuildAimHook(Maid.OriginalGetMousePosition, function()
        return ForsakenLibrary.IsFeatureOn, ForsakenLibrary.IsFeatureOn("Aim_Prediction")
      end)
    end
    Maid.AimCastConnections = {}
    ForsakenLibrary.HookOwnAnimations(Maid.AimCastConnections, function(_o10032)
      local _o10033 = _o10032.Animation
      if not _o10033 then
        return
      end
      local _o10034 = ForsakenLibrary.GetCastingAimSkill(_o10033.AnimationId)
      if not _o10034 then
        return
      end
      local _o10035 = ForsakenLibrary.GetAimTarget(nil, _o10034.Sight, ForsakenLibrary.AimLevelTolerance)
      if not _o10035 then
        ForsakenLibrary.NotifyThrottled("No clear target - holding " .. _o10034.Label)
        return
      end
      local _o10036, _o10037 = ForsakenLibrary.IsFeatureOn("Aim_Prediction"), os.clock() + ForsakenLibrary.FaceTrackTime
      while os.clock() < _o10037 do
        if not ForsakenLibrary.IsFeatureOn(_o10034.Key) then
          break
        end
        local _o10038, _o10039 = ForsakenLibrary.PredictPosition(_o10035, _o10036, _o10034.Speed, _o10034.Windup), Utility:GetHumanoidRootPart()
        if not (_o10038 and _o10039) then
          break
        end
        local _o10040 = Vector3.new(_o10038.X, _o10039.Position.Y, _o10038.Z)
        _o10039.CFrame = CFrame.new(_o10039.Position, _o10040)
        Services.RunService.Heartbeat:Wait()
      end
    end)
    Maid.AimLockConnection = Services.RunService.RenderStepped:Connect(function()
      if ForsakenLibrary.GetSelectedOption("Aim_Mode") ~= "Lock On" then
        return
      end
      local _o10041 = ForsakenLibrary.GetSkillsForKiller(ForsakenLibrary.IsFeatureOn)[1]
      if not _o10041 then
        return
      end
      ForsakenLibrary.LockCameraTo(ForsakenLibrary.GetAimTarget(), ForsakenLibrary.IsFeatureOn("Aim_Prediction"), _o10041.Speed, _o10041.Windup)
    end)
  end}, "Aim_Nova")
  Sections[_o9989]:Divider()
  Sections[_o9989]:Header({Text = "Nosferatu"})
  Sections[_o9989]:Toggle({Name = "Bloodhook", KeybindEnabled = true, Default = false, Callback = function(_o10042)
    if not ForsakenLibrary.AnyAimSkillEnabled() then
      ForsakenLibrary.ReleaseStore(Maid.AimCastConnections)
      Utility:KillMaidInstance("AimLockConnection")
      if Maid.AimMouseModule and Maid.OriginalGetMousePosition then
        Maid.AimMouseModule.GetMousePos = Maid.OriginalGetMousePosition
      end
      Maid.AimCastConnections = nil
      Maid.AimMouseModule = nil
      Maid.OriginalGetMousePosition = nil
      return
    end
    if Maid.AimCastConnections then
      return
    end
    Maid.AimMouseModule = ForsakenLibrary.GetMousePositionModule()
    if Maid.AimMouseModule then
      Maid.OriginalGetMousePosition = Maid.AimMouseModule.GetMousePos
      Maid.AimMouseModule.GetMousePos = ForsakenLibrary.BuildAimHook(Maid.OriginalGetMousePosition, function()
        return ForsakenLibrary.IsFeatureOn, ForsakenLibrary.IsFeatureOn("Aim_Prediction")
      end)
    end
    Maid.AimCastConnections = {}
    ForsakenLibrary.HookOwnAnimations(Maid.AimCastConnections, function(_o10043)
      local _o10044 = _o10043.Animation
      if not _o10044 then
        return
      end
      local _o10045 = ForsakenLibrary.GetCastingAimSkill(_o10044.AnimationId)
      if not _o10045 then
        return
      end
      local _o10046 = ForsakenLibrary.GetAimTarget(nil, _o10045.Sight, ForsakenLibrary.AimLevelTolerance)
      if not _o10046 then
        ForsakenLibrary.NotifyThrottled("No clear target - holding " .. _o10045.Label)
        return
      end
      local _o10047, _o10048 = ForsakenLibrary.IsFeatureOn("Aim_Prediction"), os.clock() + ForsakenLibrary.FaceTrackTime
      while os.clock() < _o10048 do
        if not ForsakenLibrary.IsFeatureOn(_o10045.Key) then
          break
        end
        local _o10049, _o10050 = ForsakenLibrary.PredictPosition(_o10046, _o10047, _o10045.Speed, _o10045.Windup), Utility:GetHumanoidRootPart()
        if not (_o10049 and _o10050) then
          break
        end
        local _o10051 = Vector3.new(_o10049.X, _o10050.Position.Y, _o10049.Z)
        _o10050.CFrame = CFrame.new(_o10050.Position, _o10051)
        Services.RunService.Heartbeat:Wait()
      end
    end)
    Maid.AimLockConnection = Services.RunService.RenderStepped:Connect(function()
      if ForsakenLibrary.GetSelectedOption("Aim_Mode") ~= "Lock On" then
        return
      end
      local _o10052 = ForsakenLibrary.GetSkillsForKiller(ForsakenLibrary.IsFeatureOn)[1]
      if not _o10052 then
        return
      end
      ForsakenLibrary.LockCameraTo(ForsakenLibrary.GetAimTarget(), ForsakenLibrary.IsFeatureOn("Aim_Prediction"), _o10052.Speed, _o10052.Windup)
    end)
  end}, "Aim_Bloodhook")
  Sections[_o9989]:Toggle({Name = "Hunter's Feast", KeybindEnabled = true, Default = false, Callback = function(_o10053)
    if not ForsakenLibrary.AnyAimSkillEnabled() then
      ForsakenLibrary.ReleaseStore(Maid.AimCastConnections)
      Utility:KillMaidInstance("AimLockConnection")
      if Maid.AimMouseModule and Maid.OriginalGetMousePosition then
        Maid.AimMouseModule.GetMousePos = Maid.OriginalGetMousePosition
      end
      Maid.AimCastConnections = nil
      Maid.AimMouseModule = nil
      Maid.OriginalGetMousePosition = nil
      return
    end
    if Maid.AimCastConnections then
      return
    end
    Maid.AimMouseModule = ForsakenLibrary.GetMousePositionModule()
    if Maid.AimMouseModule then
      Maid.OriginalGetMousePosition = Maid.AimMouseModule.GetMousePos
      Maid.AimMouseModule.GetMousePos = ForsakenLibrary.BuildAimHook(Maid.OriginalGetMousePosition, function()
        return ForsakenLibrary.IsFeatureOn, ForsakenLibrary.IsFeatureOn("Aim_Prediction")
      end)
    end
    Maid.AimCastConnections = {}
    ForsakenLibrary.HookOwnAnimations(Maid.AimCastConnections, function(_o10054)
      local _o10055 = _o10054.Animation
      if not _o10055 then
        return
      end
      local _o10056 = ForsakenLibrary.GetCastingAimSkill(_o10055.AnimationId)
      if not _o10056 then
        return
      end
      local _o10057 = ForsakenLibrary.GetAimTarget(nil, _o10056.Sight, ForsakenLibrary.AimLevelTolerance)
      if not _o10057 then
        ForsakenLibrary.NotifyThrottled("No clear target - holding " .. _o10056.Label)
        return
      end
      local _o10058, _o10059 = ForsakenLibrary.IsFeatureOn("Aim_Prediction"), os.clock() + ForsakenLibrary.FaceTrackTime
      while os.clock() < _o10059 do
        if not ForsakenLibrary.IsFeatureOn(_o10056.Key) then
          break
        end
        local _o10060, _o10061 = ForsakenLibrary.PredictPosition(_o10057, _o10058, _o10056.Speed, _o10056.Windup), Utility:GetHumanoidRootPart()
        if not (_o10060 and _o10061) then
          break
        end
        local _o10062 = Vector3.new(_o10060.X, _o10061.Position.Y, _o10060.Z)
        _o10061.CFrame = CFrame.new(_o10061.Position, _o10062)
        Services.RunService.Heartbeat:Wait()
      end
    end)
    Maid.AimLockConnection = Services.RunService.RenderStepped:Connect(function()
      if ForsakenLibrary.GetSelectedOption("Aim_Mode") ~= "Lock On" then
        return
      end
      local _o10063 = ForsakenLibrary.GetSkillsForKiller(ForsakenLibrary.IsFeatureOn)[1]
      if not _o10063 then
        return
      end
      ForsakenLibrary.LockCameraTo(ForsakenLibrary.GetAimTarget(), ForsakenLibrary.IsFeatureOn("Aim_Prediction"), _o10063.Speed, _o10063.Windup)
    end)
  end}, "Aim_Hunters_Feast")
  Sections[_o9989]:Divider()
  Sections[_o9989]:Toggle({Name = "Target Prediction", KeybindEnabled = true, Default = true, Callback = function(_o10064)
  end}, "Aim_Prediction")
  Sections[_o9989]:Dropdown({Name = "Aim Mode", Search = false, Multi = false, Required = true, Options = {"Silent Aim", "Lock On"}, Default = 1, Callback = function(_o10065)
  end}, "Aim_Mode")
  Sections[_o9989]:Dropdown({Name = "Target Priority", Search = false, Multi = false, Required = true, Options = {"Closest", "Lowest HP", "Crosshair"}, Default = 3, Callback = function(_o10066)
  end}, "Aim_Target")
end
_o9861["Games/Forsaken/Features/Movement Modifications.lua"] = function(...)
  local _o10067 = "Movement Modifications"
  Sections[_o10067]:Toggle({Name = "Enable Jumping", KeybindEnabled = true, Default = false, Callback = function(_o10068)
    if not _o10068 then
      Utility:KillMaidInstance("EnableJumpingLoop")
      local _o10069 = Utility:GetHumanoid()
      if _o10069 then
        _o10069.JumpPower = 0
      end
      return
    end
    Maid.EnableJumpingLoop = task.spawn(function()
      while task.wait(0.25) do
        local _o10070 = NonomyLibrary:ReturnFeatures()
        if not _o10070["Enable_Jumping"].State then
          return
        end
        local _o10071 = Utility:GetHumanoid()
        if _o10071 then
          if not _o10071.UseJumpPower then
            _o10071.UseJumpPower = true
          end
          if _o10071.JumpPower ~= 50 then
            _o10071.JumpPower = 50
          end
        end
      end
    end)
  end}, "Enable_Jumping")
  Sections[_o10067]:Toggle({Name = "Anti Slowness", KeybindEnabled = true, Default = false, Callback = function(_o10072)
    if not _o10072 then
      Utility:KillMaidInstance("AntiSlownessRebind")
      ForsakenLibrary.ReleaseStore(Maid.AntiSlownessWatchers)
      Maid.AntiSlownessWatchers = nil
      return
    end
    Maid.AntiSlownessWatchers = {}
    local _o10073 = ForsakenLibrary.GetSpeedMultipliers()
    if _o10073 then
      for _o10074, _o10075 in ipairs(_o10073:GetChildren()) do
        ForsakenLibrary.PinSlownessValue(Maid.AntiSlownessWatchers, _o10075)
      end
      Maid.AntiSlownessWatchers.ChildAddedConnection = _o10073.ChildAdded:Connect(function(_o10076)
        ForsakenLibrary.PinSlownessValue(Maid.AntiSlownessWatchers, _o10076)
      end)
      Maid.AntiSlownessWatchers.ChildRemovedConnection = _o10073.ChildRemoved:Connect(function(_o10077)
        if Maid.AntiSlownessWatchers[_o10077] then
          Maid.AntiSlownessWatchers[_o10077]:Disconnect()
          Maid.AntiSlownessWatchers[_o10077] = nil
        end
      end)
    end
    Maid.AntiSlownessRebind = Utility:GetPlayer().CharacterAdded:Connect(function(_o10078)
      _o10078:WaitForChild("SpeedMultipliers", 10)
      ForsakenLibrary.ReleaseStore(Maid.AntiSlownessWatchers)
      local _o10079 = ForsakenLibrary.GetSpeedMultipliers()
      if not _o10079 then
        return
      end
      for _o10080, _o10081 in ipairs(_o10079:GetChildren()) do
        ForsakenLibrary.PinSlownessValue(Maid.AntiSlownessWatchers, _o10081)
      end
      Maid.AntiSlownessWatchers.ChildAddedConnection = _o10079.ChildAdded:Connect(function(_o10082)
        ForsakenLibrary.PinSlownessValue(Maid.AntiSlownessWatchers, _o10082)
      end)
    end)
  end}, "Anti_Slowness")
  Sections[_o10067]:Toggle({Name = "Fling Protection", KeybindEnabled = true, Default = true, Callback = function(_o10083)
    if not _o10083 then
      Utility:KillMaidInstance("AntiFlingConnection")
      return
    end
    Maid.AntiFlingConnection = Services.RunService.Heartbeat:Connect(function()
      if not ForsakenLibrary.IsFeatureOn("Anti_Fling") then
        return
      end
      ForsakenLibrary.ClampFlingVelocity(ForsakenLibrary.AntiFlingAngularLimit, ForsakenLibrary.AntiFlingLinearLimit)
    end)
  end}, "Anti_Fling")
  Sections[_o10067]:Divider()
  Sections[_o10067]:Toggle({Name = "Use Sprint Speed", KeybindEnabled = true, Default = false, Callback = function(_o10084)
    if not _o10084 then
      Utility:KillMaidInstance("SprintSpeedLoop")
      ForsakenLibrary.RestoreDefaultSprintSpeed()
      return
    end
    Maid.SprintSpeedLoop = task.spawn(function()
      while task.wait(0.25) do
        local _o10085 = NonomyLibrary:ReturnFeatures()
        if not _o10085["Use_Sprint_Speed"].State then
          return
        end
        ForsakenLibrary.ApplySprintSpeed(_o10085["Sprint_Speed"]:GetValue())
      end
    end)
  end}, "Use_Sprint_Speed")
  Sections[_o10067]:Slider({Name = "Sprint Speed", Default = 29, Minimum = 1, Maximum = 100, DisplayMethod = "Round", Callback = function(_o10086)
  end}, "Sprint_Speed")
  Sections[_o10067]:Divider()
  Sections[_o10067]:Toggle({Name = "Enable Stamina Edit", KeybindEnabled = true, Default = false, Callback = function(_o10087)
    if not _o10087 then
      Utility:KillMaidInstance("StaminaEditLoop")
      ForsakenLibrary.RestoreDefaultStamina()
      ForsakenLibrary.RestoreStaminaDrain()
      return
    end
    Maid.StaminaEditLoop = task.spawn(function()
      while task.wait(0.10000000000000001) do
        local _o10088 = NonomyLibrary:ReturnFeatures()
        if not _o10088["Stamina_Edit"].State then
          return
        end
        if ForsakenLibrary.GetSelectedOption("Stamina_Mode") == "Infinite" then
          ForsakenLibrary.ApplyInfiniteStamina()
        else
          ForsakenLibrary.RestoreStaminaDrain()
          ForsakenLibrary.ApplyCustomStamina(_o10088["Max_Stamina"]:GetValue(), _o10088["Stamina_Regen"]:GetValue())
        end
      end
    end)
  end}, "Stamina_Edit")
  Sections[_o10067]:Dropdown({Name = "Stamina Mode", Search = false, Multi = false, Required = true, Options = {"Custom", "Infinite"}, Default = 1, Callback = function(_o10089)
  end}, "Stamina_Mode")
  Sections[_o10067]:Slider({Name = "Max Stamina", Default = 100, Minimum = 10, Maximum = 500, DisplayMethod = "Round", Callback = function(_o10090)
  end}, "Max_Stamina")
  Sections[_o10067]:Slider({Name = "Stamina Regen", Default = 20, Minimum = 1, Maximum = 200, Suffix = "/s", DisplayMethod = "Round", Callback = function(_o10091)
  end}, "Stamina_Regen")
end
_o9861["Games/Forsaken/Features/Other Perception.lua"] = function(...)
  local _o10092, _o10093 = "Other Perception", nil
  Sections[_o10092]:ColorPicker({Name = "Survivors Color", Default = Color3.fromRGB(88, 255, 148), Callback = function(_o10094)
  end}, "Survivor_Color")
  Sections[_o10092]:ColorPicker({Name = "Killer / Hunter Color", Default = Color3.fromRGB(255, 72, 72), Callback = function(_o10095)
  end}, "Killer_Color")
  Sections[_o10092]:Divider()
  Sections[_o10092]:Toggle({Name = "Generator Perception", KeybindEnabled = true, Default = false, Callback = function(_o10096)
    if not _o10096 then
      Utility:KillMaidInstance("GeneratorESPWatcher")
      if Maid.GeneratorESP ~= nil then
        Maid.GeneratorESP.Disable()
      end
      Maid.GeneratorESP = nil
      _o10093 = nil
      return
    end
    ForsakenLibrary.ReleaseStore(Maid.GeneratorESPStore)
    Utility:KillMaidInstance("GeneratorESPWatcher")
    if Maid.GeneratorESP ~= nil then
      Maid.GeneratorESP.Disable()
    end
    Maid.GeneratorESP = nil
    _o10093 = ForsakenLibrary.GetScanRoot()
    if _o10093 then
      Maid.GeneratorESP = ForsakenLibrary.BuildGeneratorPerception(_o10093)
    end
    Maid.GeneratorESPWatcher = task.spawn(function()
      while task.wait(1) do
        if not ForsakenLibrary.IsFeatureOn("Generators_ESP") then
          return
        end
        local _o10097 = ForsakenLibrary.GetScanRoot()
        if _o10097 ~= _o10093 then
          if Maid.GeneratorESP ~= nil then
            Maid.GeneratorESP.Disable()
            Maid.GeneratorESP = nil
          end
          _o10093 = _o10097
          if _o10097 then
            Maid.GeneratorESP = ForsakenLibrary.BuildGeneratorPerception(_o10097)
          end
        end
      end
    end)
  end}, "Generators_ESP")
  Sections[_o10092]:Dropdown({Name = "Generator Exterior Options", Search = false, Multi = true, Required = false, Options = {"Boxes", "Chams"}, Default = {"Chams"}, Callback = function(_o10098)
    if NonomyLibrary:ReturnFeatures()["Generators_ESP"].State then
      ForsakenLibrary.ReleaseStore(Maid.GeneratorESPStore)
      Utility:KillMaidInstance("GeneratorESPWatcher")
      if Maid.GeneratorESP ~= nil then
        Maid.GeneratorESP.Disable()
      end
      Maid.GeneratorESP = nil
      _o10093 = ForsakenLibrary.GetScanRoot()
      if _o10093 then
        Maid.GeneratorESP = ForsakenLibrary.BuildGeneratorPerception(_o10093)
      end
      Maid.GeneratorESPWatcher = task.spawn(function()
        while task.wait(1) do
          if not ForsakenLibrary.IsFeatureOn("Generators_ESP") then
            return
          end
          local _o10099 = ForsakenLibrary.GetScanRoot()
          if _o10099 ~= _o10093 then
            if Maid.GeneratorESP ~= nil then
              Maid.GeneratorESP.Disable()
              Maid.GeneratorESP = nil
            end
            _o10093 = _o10099
            if _o10099 then
              Maid.GeneratorESP = ForsakenLibrary.BuildGeneratorPerception(_o10099)
            end
          end
        end
      end)
    end
  end}, "Generator_Exterior_Options")
  Sections[_o10092]:ColorPicker({Name = "Generator ESP Color", Default = Color3.fromRGB(124, 233, 255), Callback = function(_o10100)
  end}, "Generator_ESP_Color")
  Sections[_o10092]:ColorPicker({Name = "Completed Generator Color", Default = Color3.fromRGB(88, 255, 148), Callback = function(_o10101)
  end}, "Completed_Generator_Color")
  Sections[_o10092]:Divider()
  Sections[_o10092]:Toggle({Name = "Killer Distance Indicator", KeybindEnabled = true, Default = false, Callback = function(_o10102)
    if not _o10102 then
      Utility:KillMaidInstance("KillerDistanceLoop")
      Utility:KillMaidInstance("KillerDistanceHud")
      return
    end
    local _o10103, _o10104 = ForsakenLibrary.CreateHud()
    if not _o10103 then
      return
    end
    Maid.KillerDistanceHud = _o10103
    local _o10105 = 0
    Maid.KillerDistanceLoop = Services.RunService.Heartbeat:Connect(function(_o10106)
      _o10105 = _o10105 + _o10106
      if _o10105 < 0.10000000000000001 then
        return
      end
      _o10105 = 0
      ForsakenLibrary.UpdateKillerDistance(_o10104)
    end)
  end}, "Killer_Distance_HUD")
end
_o9861["Games/Forsaken/Features/Survivors Automation.lua"] = function(...)
  local _o10107, _o10108, _o10109, _o10110 = "Survivors Automation", 0, 0, 0
  Sections[_o10107]:Header({Text = "General"})
  Sections[_o10107]:Toggle({Name = "Ability Range Indicators", KeybindEnabled = true, Default = false, Callback = function(_o10111)
    if not _o10111 then
      Utility:KillMaidInstance("RangePreview")
      ForsakenLibrary.ClearRangePreview()
      return
    end
    Maid.RangePreview = Services.RunService.Heartbeat:Connect(function()
      local _o10112 = NonomyLibrary:ReturnFeatures()
      ForsakenLibrary.ClearRangePreview()
      if _o10112["Guest1337_Auto_Block"] and _o10112["Guest1337_Auto_Block"].State then
        ForsakenLibrary.ShowRangeRing("Block", _o10112["Auto_Block_Range"]:GetValue(), Color3.fromRGB(90, 170, 255))
      end
      if _o10112["Auto_Backstab"] and _o10112["Auto_Backstab"].State then
        local _o10113 = ForsakenLibrary.GetSelectedOption("Auto_Backstab_Mode") == "Legit"
        ForsakenLibrary.ShowRangeRing("Backstab", _o10113 and ForsakenLibrary.LegitStabRange or ForsakenLibrary.BackstabRange, Color3.fromRGB(190, 110, 255))
      end
      if _o10112["Auto_Slash"] and _o10112["Auto_Slash"].State then
        ForsakenLibrary.ShowRangeRing("Slash", ForsakenLibrary.SlashRange, Color3.fromRGB(255, 150, 70))
      end
      if _o10112["Chance_Auto_Shoot"] and _o10112["Chance_Auto_Shoot"].State then
        ForsakenLibrary.ShowRangeRing("AutoShoot", ForsakenLibrary.ShootRange, Color3.fromRGB(255, 215, 90))
      end
    end)
  end}, "Preview_Ranges")
  Sections[_o10107]:Toggle({Name = "Auto Escape Bloodhook", KeybindEnabled = true, Default = false, Callback = function(_o10114)
    if not _o10114 then
      Utility:KillMaidInstance("AutoEscapeHook")
      return
    end
    Maid.AutoEscapeHook = task.spawn(function()
      local _o10115, _o10116
      while task.wait(ForsakenLibrary.QTEPollInterval) do
        local _o10117 = false
        repeat
          if not ForsakenLibrary.IsFeatureOn("Auto_Escape_Bloodhook") then
            return
          end
          local _o10118 = ForsakenLibrary.GetQTEPrompt()
          if not _o10118 then
            _o10115, _o10116 = nil, nil
            local _o10119 = ForsakenLibrary.GetQTEMobileButton()
            if _o10119 then
              ForsakenLibrary.PressMobileButton(_o10119)
            end
            _o10117 = true
            break
          end
          local _o10120 = ForsakenLibrary.GetQTEKeyCode(_o10118)
          if not _o10120 then
            _o10117 = true
            break
          end
          if _o10118 == _o10115 and _o10120 == _o10116 then
            _o10117 = true
            break
          end
          _o10115, _o10116 = _o10118, _o10120
          ForsakenLibrary.SendKey(_o10120, ForsakenLibrary.QTEHoldTime)
          _o10117 = true
        until true
        if not _o10117 then
          break
        end
      end
    end)
  end}, "Auto_Escape_Bloodhook")
  Sections[_o10107]:Divider()
  Sections[_o10107]:Header({Text = "Guest 1337"})
  Sections[_o10107]:Toggle({Name = "Auto Parry", KeybindEnabled = true, Default = false, Callback = function(_o10121)
    if not _o10121 then
      ForsakenLibrary.ReleaseStore(Maid.AutoBlockWatchers)
      Utility:KillMaidInstance("AutoBlockRebind")
      Maid.AutoBlockWatchers = nil
      return
    end
    Maid.AutoBlockWatchers = {}
    ForsakenLibrary.HookKillerAnimations(Maid.AutoBlockWatchers, function(_o10122, _o10123)
      if not ForsakenLibrary.IsFeatureOn("Guest1337_Auto_Block") then
        return
      end
      local _o10124 = _o10123.Animation
      if not _o10124 then
        return
      end
      if not ForsakenLibrary.GetKillerAttackIds(_o10122)[_o10124.AnimationId] then
        return
      end
      if not ForsakenLibrary.AbilityReady("Block") then
        return
      end
      local _o10125, _o10126 = NonomyLibrary:ReturnFeatures(), ForsakenLibrary.GetKillerAttackWindup(_o10122)
      local _o10127 = _o10125["Auto_Block_Lead"]:GetValue() / 1000
      local _o10128 = math.max(_o10126 - _o10127 - ForsakenLibrary.GetPingSeconds(), 0)
      task.delay(_o10128, function()
        if not ForsakenLibrary.IsFeatureOn("Guest1337_Auto_Block") then
          return
        end
        if not _o10122.Parent or not ForsakenLibrary.IsCharacterAlive(_o10122) then
          return
        end
        local _o10129 = Utility:GetPlayer()
        if not (_o10129 and ForsakenLibrary.IsCharacterAlive(_o10129.Character)) then
          return
        end
        local _o10130 = NonomyLibrary:ReturnFeatures()["Auto_Block_Range"]:GetValue()
        if not ForsakenLibrary.IsWithinRange(_o10122, _o10130) then
          return
        end
        if not ForsakenLibrary.IsFacingUs(_o10122) then
          return
        end
        if not ForsakenLibrary.AbilityReady("Block") then
          return
        end
        ForsakenLibrary.UseAbility("Block")
      end)
    end)
  end}, "Guest1337_Auto_Block")
  Sections[_o10107]:Slider({Name = "Parry Range", Default = 15, Minimum = 1, Maximum = 50, DisplayMethod = "Round", Callback = function(_o10131)
  end}, "Auto_Block_Range")
  Sections[_o10107]:Slider({Name = "Parry Lead (ms)", Default = 80, Minimum = 0, Maximum = 300, DisplayMethod = "Round", Callback = function(_o10132)
  end}, "Auto_Block_Lead")
  Sections[_o10107]:Divider()
  Sections[_o10107]:Header({Text = "Two Time"})
  Sections[_o10107]:Toggle({Name = "Auto Backstab", KeybindEnabled = true, Default = false, Callback = function(_o10133)
    if not _o10133 then
      Utility:KillMaidInstance("AutoBackstab")
      return
    end
    Maid.AutoBackstab = task.spawn(function()
      while task.wait(0.10000000000000001) do
        if not ForsakenLibrary.IsFeatureOn("Auto_Backstab") then
          return
        end
        local _o10134 = ForsakenLibrary.GetSelectedOption("Auto_Backstab_Mode") == "Legit"
        local _o10135 = ForsakenLibrary.FindNearestKillerWithin(_o10134 and ForsakenLibrary.LegitStabRange or ForsakenLibrary.BackstabRange, _o10134)
        if _o10135 and ForsakenLibrary.AbilityReady("Dagger") and os.clock() - _o10108 >= ForsakenLibrary.DaggerCooldown then
          if _o10134 then
            if ForsakenLibrary.IsBehind(_o10135) and ForsakenLibrary.UseAbility("Dagger") then
              _o10108 = os.clock()
            end
          else
            local _o10136 = Utility:GetHumanoidRootPart()
            local _o10137 = _o10136 and _o10136.CFrame
            if _o10137 and ForsakenLibrary.TeleportBehind(_o10135) and ForsakenLibrary.UseAbility("Dagger") then
              _o10108 = os.clock()
              local _o10138 = os.clock() + ForsakenLibrary.BackstabHoldTime
              while os.clock() < _o10138 do
                if not ForsakenLibrary.IsFeatureOn("Auto_Backstab") then
                  break
                end
                if not ForsakenLibrary.TeleportBehind(_o10135) then
                  break
                end
                Services.RunService.Heartbeat:Wait()
              end
              if _o10136.Parent then
                _o10136.CFrame = _o10137
              end
            end
          end
        end
      end
    end)
  end}, "Auto_Backstab")
  Sections[_o10107]:Toggle({Name = "Auto Pray", KeybindEnabled = true, Default = false, Callback = function(_o10139)
    if not _o10139 then
      Utility:KillMaidInstance("AutoPray")
      return
    end
    Maid.AutoPray = task.spawn(function()
      local _o10140 = 0
      while task.wait(0.10000000000000001) do
        local _o10141 = NonomyLibrary:ReturnFeatures()["Auto_Pray"]
        if not (_o10141 and _o10141.State) then
          return
        end
        if os.clock() >= _o10140 and ForsakenLibrary.NeedsHealing() and ForsakenLibrary.HasAbility("Pray") then
          ForsakenLibrary.UseAbility("Pray")
          if ForsakenLibrary.RitualOutOfRange() then
            _o10140 = os.clock() + ForsakenLibrary.PrayBackoff
          end
        end
      end
    end)
  end}, "Auto_Pray")
  Sections[_o10107]:Dropdown({Name = "Backstab Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "TP"}, Default = 1, Callback = function(_o10142)
  end}, "Auto_Backstab_Mode")
  Sections[_o10107]:Divider()
  Sections[_o10107]:Header({Text = "Shedletsky"})
  Sections[_o10107]:Toggle({Name = "Auto Slash", KeybindEnabled = true, Default = false, Callback = function(_o10143)
    if not _o10143 then
      Utility:KillMaidInstance("AutoSlash")
      return
    end
    Maid.AutoSlash = task.spawn(function()
      while task.wait(0.10000000000000001) do
        if not ForsakenLibrary.IsFeatureOn("Auto_Slash") then
          return
        end
        local _o10144 = ForsakenLibrary.FindNearestKillerWithin(ForsakenLibrary.SlashRange, false)
        if _o10144 and ForsakenLibrary.AbilityReady("Slash") and os.clock() - _o10109 >= ForsakenLibrary.SlashCooldown then
          local _o10145 = ForsakenLibrary.GetSurvivorConfig()
          local _o10146, _o10147 = _o10145 and _o10145.SlashWindupTime or ForsakenLibrary.DefaultSlashWindup, Utility:GetHumanoid()
          local _o10148 = _o10147 and _o10147.AutoRotate
          if _o10147 then
            _o10147.AutoRotate = false
          end
          if ForsakenLibrary.FaceTarget(_o10144) and ForsakenLibrary.UseAbility("Slash") then
            _o10109 = os.clock()
            local _o10149 = os.clock() + _o10146
            while os.clock() < _o10149 do
              if not ForsakenLibrary.IsFeatureOn("Auto_Slash") then
                break
              end
              if not ForsakenLibrary.FaceTarget(_o10144) then
                break
              end
              Services.RunService.Heartbeat:Wait()
            end
          end
          local _o10150 = Utility:GetHumanoid()
          if _o10150 and _o10148 ~= nil then
            _o10150.AutoRotate = _o10148
          end
        end
      end
    end)
  end}, "Auto_Slash")
  Sections[_o10107]:Divider()
  Sections[_o10107]:Header({Text = "Chance"})
  Sections[_o10107]:Toggle({Name = "Auto Shoot", KeybindEnabled = true, Default = false, Callback = function(_o10151)
    if not _o10151 then
      Utility:KillMaidInstance("ChanceAutoShoot")
      ForsakenLibrary.ReleaseStore(Maid.ChanceShootWatchers)
      Maid.ChanceShootWatchers = nil
      return
    end
    Maid.ChanceShootWatchers = {}
    ForsakenLibrary.HookOwnAnimations(Maid.ChanceShootWatchers, function(_o10152)
      if not ForsakenLibrary.IsFeatureOn("Chance_Auto_Shoot") then
        return
      end
      if ForsakenLibrary.GetSelectedOption("Chance_Firing_Mode") ~= "Manual" then
        return
      end
      local _o10153 = ForsakenLibrary.GetSurvivorConfig()
      local _o10154 = _o10153 and _o10153.Animations and _o10153.Animations[ForsakenLibrary.ShootAnimationKey]
      if not (_o10154 and _o10152.Animation and _o10152.Animation.AnimationId == _o10154) then
        return
      end
      local _o10155 = ForsakenLibrary.FindNearestKillerWithin(ForsakenLibrary.ShootRange, false)
      if not _o10155 then
        return
      end
      if ForsakenLibrary.IsTargetShielded(_o10155) then
        return
      end
      if not ForsakenLibrary.HasLineOfSight(_o10155) then
        ForsakenLibrary.NotifyThrottled("No line of sight - holding One Shot")
        return
      end
      local _o10156, _o10157 = ForsakenLibrary.GetSelectedOption("Chance_Aim_Mode") == "Lock On", Utility:GetHumanoid()
      local _o10158, _o10159 = _o10157 and _o10157.AutoRotate, os.clock() + ForsakenLibrary.ShootHoldTime
      while os.clock() < _o10159 do
        if not ForsakenLibrary.IsFeatureOn("Chance_Auto_Shoot") then
          break
        end
        if not ForsakenLibrary.IsCharacterAlive(_o10155) then
          break
        end
        local _o10160 = Utility:GetHumanoid()
        if _o10160 and _o10160.AutoRotate then
          _o10160.AutoRotate = false
        end
        if not ForsakenLibrary.FaceTargetLeading(_o10155, ForsakenLibrary.GetPingSeconds()) then
          break
        end
        if _o10156 then
          ForsakenLibrary.LockCameraTo(_o10155, false)
        end
        Services.RunService.Heartbeat:Wait()
      end
      local _o10161 = Utility:GetHumanoid()
      if _o10161 and _o10158 ~= nil then
        _o10161.AutoRotate = _o10158
      end
    end)
    Maid.ChanceAutoShoot = task.spawn(function()
      while task.wait(0.10000000000000001) do
        local _o10162 = false
        repeat
          if not ForsakenLibrary.IsFeatureOn("Chance_Auto_Shoot") then
            return
          end
          if ForsakenLibrary.GetSelectedOption("Chance_Firing_Mode") ~= "Auto" then
            _o10162 = true
            break
          end
          local _o10163, _o10164 = ForsakenLibrary.GetShootBlockReason()
          if _o10163 then
            ForsakenLibrary.NotifyReason(_o10163, _o10164)
            _o10162 = true
            break
          end
          local _o10165
          for _o10166, _o10167 in ipairs(ForsakenLibrary.GetSelectedOrder("Chance_Charge_Priority")) do
            if _o10167 == "Shooting" then
              break
            end
            if _o10167 == "Reroll" and ForsakenLibrary.ChanceWantsReroll() then
              _o10165 = "Reroll"
              break
            end
            if _o10167 == "Hat Fix" and ForsakenLibrary.ChanceWantsHatFix() then
              _o10165 = "Hat Fix"
              break
            end
          end
          if _o10165 then
            ForsakenLibrary.NotifyReason("Shoot_Priority", "Holding One Shot - " .. _o10165 .. " has charge priority.")
            _o10162 = true
            break
          end
          local _o10168 = ForsakenLibrary.FindNearestKillerWithin(ForsakenLibrary.ShootRange, false)
          if not _o10168 then
            _o10162 = true
            break
          end
          local _o10169, _o10170 = ForsakenLibrary.GetSelectedOption("Chance_Aim_Mode") == "Lock On", Utility:GetHumanoid()
          local _o10171 = _o10170 and _o10170.AutoRotate
          if _o10170 then
            _o10170.AutoRotate = false
          end
          local _o10172 = os.clock() + ForsakenLibrary.ShootAimSettle
          while os.clock() < _o10172 do
            if not ForsakenLibrary.FaceTargetLeading(_o10168, ForsakenLibrary.GetPingSeconds()) then
              break
            end
            Services.RunService.Heartbeat:Wait()
          end
          if ForsakenLibrary.UseAbility(ForsakenLibrary.ShootAbility) then
            local _o10173 = os.clock() + ForsakenLibrary.ShootHoldTime
            while os.clock() < _o10173 do
              if not ForsakenLibrary.IsFeatureOn("Chance_Auto_Shoot") then
                break
              end
              if not ForsakenLibrary.IsCharacterAlive(_o10168) then
                break
              end
              local _o10174 = Utility:GetHumanoid()
              if _o10174 and _o10174.AutoRotate then
                _o10174.AutoRotate = false
              end
              if not ForsakenLibrary.FaceTargetLeading(_o10168, ForsakenLibrary.GetPingSeconds()) then
                break
              end
              if _o10169 then
                ForsakenLibrary.LockCameraTo(_o10168, false)
              end
              Services.RunService.Heartbeat:Wait()
            end
          end
          local _o10175 = Utility:GetHumanoid()
          if _o10175 and _o10171 ~= nil then
            _o10175.AutoRotate = _o10171
          end
          _o10162 = true
        until true
        if not _o10162 then
          break
        end
      end
    end)
  end}, "Chance_Auto_Shoot")
  Sections[_o10107]:Toggle({Name = "Auto Coin Flip", KeybindEnabled = true, Default = false, Callback = function(_o10176)
    if not _o10176 then
      Utility:KillMaidInstance("ChanceCoinFlip")
      return
    end
    Maid.ChanceCoinFlip = task.spawn(function()
      while task.wait(0.10000000000000001) do
        local _o10177 = false
        repeat
          if not ForsakenLibrary.IsFeatureOn("Chance_Coin_Flip") then
            return
          end
          if os.clock() - _o10110 < ForsakenLibrary.CoinFlipCooldown then
            _o10177 = true
            break
          end
          local _o10178, _o10179 = ForsakenLibrary.GetCoinFlipBlockReason()
          if _o10178 then
            ForsakenLibrary.NotifyReason(_o10178, _o10179)
            _o10177 = true
            break
          end
          if ForsakenLibrary.UseAbility(ForsakenLibrary.CoinFlipAbility) then
            _o10110 = os.clock()
          end
          _o10177 = true
        until true
        if not _o10177 then
          break
        end
      end
    end)
  end}, "Chance_Coin_Flip")
  Sections[_o10107]:Toggle({Name = "Auto Reroll", KeybindEnabled = true, Default = false, Callback = function(_o10180)
    if not _o10180 then
      Utility:KillMaidInstance("ChanceReroll")
      return
    end
    Maid.ChanceReroll = task.spawn(function()
      while task.wait(0.25) do
        local _o10181 = false
        repeat
          if not ForsakenLibrary.IsFeatureOn("Chance_Reroll") then
            return
          end
          local _o10182, _o10183 = ForsakenLibrary.GetRerollBlockReason()
          if _o10182 then
            ForsakenLibrary.NotifyReason(_o10182, _o10183)
            _o10181 = true
            break
          end
          local _o10184 = false
          for _o10185, _o10186 in ipairs(ForsakenLibrary.GetSelectedOrder("Chance_Charge_Priority")) do
            if _o10186 == "Reroll" then
              break
            end
            if _o10186 == "Shooting" and ForsakenLibrary.ChanceWantsShoot() then
              _o10184 = true
              break
            end
            if _o10186 == "Hat Fix" and ForsakenLibrary.ChanceWantsHatFix() then
              _o10184 = true
              break
            end
          end
          if _o10184 then
            _o10181 = true
            break
          end
          local _o10187 = Utility:GetHumanoid()
          local _o10188 = _o10187 and _o10187.MaxHealth
          if ForsakenLibrary.UseAbility(ForsakenLibrary.RerollAbility) then
            local _o10189 = os.clock() + ForsakenLibrary.RerollSettleTime
            while os.clock() < _o10189 do
              local _o10190 = Utility:GetHumanoid()
              if _o10190 and _o10190.MaxHealth ~= _o10188 then
                break
              end
              Services.RunService.Heartbeat:Wait()
            end
          end
          _o10181 = true
        until true
        if not _o10181 then
          break
        end
      end
    end)
  end}, "Chance_Reroll")
  Sections[_o10107]:Toggle({Name = "Auto Hat Fix", KeybindEnabled = true, Default = false, Callback = function(_o10191)
    if not _o10191 then
      Utility:KillMaidInstance("ChanceHatFix")
      return
    end
    Maid.ChanceHatFix = task.spawn(function()
      while task.wait(0.25) do
        local _o10192 = false
        repeat
          if not ForsakenLibrary.IsFeatureOn("Chance_Hat_Fix") then
            return
          end
          local _o10193, _o10194 = ForsakenLibrary.GetHatFixBlockReason()
          if _o10193 then
            ForsakenLibrary.NotifyReason(_o10193, _o10194)
            _o10192 = true
            break
          end
          local _o10195 = false
          for _o10196, _o10197 in ipairs(ForsakenLibrary.GetSelectedOrder("Chance_Charge_Priority")) do
            if _o10197 == "Hat Fix" then
              break
            end
            if _o10197 == "Shooting" and ForsakenLibrary.ChanceWantsShoot() then
              _o10195 = true
              break
            end
            if _o10197 == "Reroll" and ForsakenLibrary.ChanceWantsReroll() then
              _o10195 = true
              break
            end
          end
          if _o10195 then
            _o10192 = true
            break
          end
          ForsakenLibrary.UseAbility(ForsakenLibrary.HatFixAbility)
          _o10192 = true
        until true
        if not _o10192 then
          break
        end
      end
    end)
  end}, "Chance_Hat_Fix")
  Sections[_o10107]:Slider({Name = "Charge Requirement", Default = 2, Minimum = 1, Maximum = 3, DisplayMethod = "Round", Callback = function(_o10198)
  end}, "Chance_Charge_Requirement")
  Sections[_o10107]:Slider({Name = "Health Target", Default = 110, Minimum = 55, Maximum = 130, DisplayMethod = "Round", Callback = function(_o10199)
  end}, "Chance_Health_Target")
  Sections[_o10107]:Slider({Name = "Vulnerable Reset Threshold", Default = 5, Minimum = 1, Maximum = 25, DisplayMethod = "Round", Callback = function(_o10200)
  end}, "Chance_Reset_Threshold")
  Sections[_o10107]:Dropdown({Name = "Firing Mode", Search = false, Multi = false, Required = true, Options = {"Auto", "Manual"}, Default = 1, Callback = function(_o10201)
  end}, "Chance_Firing_Mode")
  Sections[_o10107]:Dropdown({Name = "Aim Mode", Search = false, Multi = false, Required = true, Options = {"Silent Aim", "Lock On"}, Default = 1, Callback = function(_o10202)
  end}, "Chance_Aim_Mode")
  Sections[_o10107]:Dropdown({Name = "Charge Priority", Search = false, Multi = true, Required = true, Options = {"Shooting", "Reroll", "Hat Fix"}, Default = {"Shooting", "Reroll", "Hat Fix"}, Callback = function(_o10203)
  end}, "Chance_Charge_Priority")
  Sections[_o10107]:SubLabel({Name = "Charges are spent in the order picked. Anything left out ranks last."})
  Sections[_o10107]:Divider()
  Sections[_o10107]:Header({Text = "Veeronica"})
  Sections[_o10107]:Toggle({Name = "Auto Trick", KeybindEnabled = true, Default = false, Callback = function(_o10204)
    if not _o10204 then
      Utility:KillMaidInstance("VeeronicaTrick")
      return
    end
    Maid.VeeronicaTrick = task.spawn(function()
      local _o10205 = 0
      while task.wait(ForsakenLibrary.TrickPollInterval) do
        local _o10206 = false
        repeat
          if not ForsakenLibrary.IsFeatureOn("Veeronica_Auto_Trick") then
            return
          end
          if os.clock() - _o10205 < ForsakenLibrary.TrickRefire then
            _o10206 = true
            break
          end
          local _o10207, _o10208 = ForsakenLibrary.GetTrickBlockReason()
          if _o10207 then
            if not ForsakenLibrary.QuietTrickReasons[_o10207] then
              ForsakenLibrary.NotifyReason(_o10207, _o10208)
            end
            _o10206 = true
            break
          end
          if ForsakenLibrary.SendKey(ForsakenLibrary.TrickKey, ForsakenLibrary.QTEHoldTime) then
            _o10205 = os.clock()
            ForsakenLibrary.ClearNotifyReason("Trick_Battery")
          end
          _o10206 = true
        until true
        if not _o10206 then
          break
        end
      end
    end)
  end}, "Veeronica_Auto_Trick")
  Sections[_o10107]:Slider({Name = "Battery Target", Default = 100, Minimum = 10, Maximum = 100, Suffix = "%", DisplayMethod = "Round", Callback = function(_o10209)
  end}, "Veeronica_Battery_Target")
  Sections[_o10107]:SubLabel({Name = "Each trick adds 2.5% battery and needs a 1s gap."})
end
_o9861["Games/Forsaken/Library/ForsakenLibrary.lua"] = function(...)
  local _o10210 = {}
  _o10210.SprintingModule = nil
  _o10210.NetworkModule = nil
  function _o10210.Walk(_o10211, _o10212)
    for _o10213, _o10214 in ipairs(_o10211:GetDescendants()) do
      _o10212(_o10214)
    end
  end
  function _o10210.GetSprinting()
    if _o10210.SprintingModule then
      return _o10210.SprintingModule
    end
    local _o10215, _o10216 = pcall(function()
      return require(Services.ReplicatedStorage.Systems.Character.Game.Sprinting)
    end)
    if _o10215 then
      _o10210.SprintingModule = _o10216
    end
    return _o10210.SprintingModule
  end
  function _o10210.GetNetwork()
    if _o10210.NetworkModule then
      return _o10210.NetworkModule
    end
    local _o10217, _o10218 = pcall(function()
      return require(Services.ReplicatedStorage.Modules.Network.Network)
    end)
    if _o10217 then
      _o10210.NetworkModule = _o10218
    end
    return _o10210.NetworkModule
  end
  function _o10210.IsInGame()
    local _o10219 = Services.Workspace:FindFirstChild("Map") and Services.Workspace.Map:FindFirstChild("Ingame")
    return _o10219 and #_o10219:GetChildren() > 0 or false
  end
  function _o10210.ReturnMap()
    local _o10220 = Services.Workspace:FindFirstChild("Map") and Services.Workspace.Map:FindFirstChild("Ingame") and Services.Workspace.Map.Ingame:FindFirstChild("Map")
    return _o10220
  end
  function _o10210.GetLocalRole()
    local _o10221 = Utility:GetPlayer()
    local _o10222 = _o10221 and _o10221.Character
    local _o10223 = _o10222 and _o10222.Parent and _o10222.Parent.Name
    if _o10223 == "Killers" then
      return "Killer"
    end
    if _o10223 == "Survivors" then
      return "Survivor"
    end
    return "Unknown"
  end
  _o10210.GeneratorRange = 8
  _o10210.GeneratorStallTimeout = 30
  _o10210.GeneratorDelayJitter = 0.5
  _o10210.NextGeneratorFire = 0
  _o10210.ArmedGenerator = nil
  function _o10210.RollFireDelay(_o10224, _o10225)
    local _o10226 = math.clamp(tonumber(_o10224) or 1.5, 0.10000000000000001, 5)
    if not _o10225 then
      return _o10226
    end
    local _o10227 = _o10226 * _o10210.GeneratorDelayJitter
    return _o10227 + math.random() * (_o10226 - _o10227)
  end
  function _o10210.GetSelectedOption(_o10228)
    local _o10229 = NonomyLibrary:ReturnFeatures()[_o10228]
    if not _o10229 then
      return nil
    end
    return Utility:OptionSelected(_o10229:GetOptions())
  end
  function _o10210.GetSelectedOrder(_o10230)
    local _o10231 = NonomyLibrary:ReturnFeatures()[_o10230]
    local _o10232 = _o10231 and _o10231.Selected
    if type(_o10232) ~= "table" then
      return {}
    end
    local _o10233 = {}
    for _o10234, _o10235 in ipairs(_o10232) do
      _o10233[_o10234] = _o10235
    end
    return _o10233
  end
  function _o10210.GetGeneratorPart(_o10236)
    return _o10236:FindFirstChild("Main") or _o10236.PrimaryPart or _o10236:FindFirstChildWhichIsA("BasePart", true)
  end
  _o10210.DescendantCache = {Time = 0, Root = nil, List = {}}
  _o10210.CacheLifetime = 2
  _o10210.ScanChunkSize = 2000
  function _o10210.GetEffectRoot()
    local _o10237 = Services.Workspace:FindFirstChild("Map")
    return _o10237 and _o10237:FindFirstChild("Ingame") or nil
  end
  function _o10210.GetScanRoot()
    local _o10238 = _o10210.GetEffectRoot()
    return _o10238 and _o10238:FindFirstChild("Map") or nil
  end
  function _o10210.ScanYield(_o10239)
    if _o10239 % _o10210.ScanChunkSize == 0 then
      task.wait()
    end
  end
  function _o10210.GetMapDescendants()
    local _o10240, _o10241, _o10242 = _o10210.DescendantCache, _o10210.GetEffectRoot(), os.clock()
    if _o10241 ~= _o10240.Root or _o10242 - _o10240.Time > _o10210.CacheLifetime then
      _o10240.Root = _o10241
      _o10240.Time = _o10242
      _o10240.List = {}
      if _o10241 then
        _o10210.Walk(_o10241, function(_o10243)
          table.insert(_o10240.List, _o10243)
        end)
      end
    end
    return _o10240.List
  end
  function _o10210.GetRoundGenerators()
    local _o10244, _o10245 = {}, _o10210.GetScanRoot()
    if not _o10245 then
      return _o10244
    end
    for _o10246, _o10247 in ipairs(_o10245:GetChildren()) do
      if _o10247.Name == "Generator" and _o10247:IsA("Model") then
        local _o10248, _o10249 = _o10247:FindFirstChild("Remotes"), _o10247:FindFirstChild("Progress")
        if _o10248 and _o10249 and _o10248:FindFirstChild("RE") and _o10248:FindFirstChild("RF") then
          local _o10250 = _o10247:GetAttribute("PowerGain")
          if (_o10250 == nil or _o10250 > 0) and _o10249.Value < 100 then
            table.insert(_o10244, _o10247)
          end
        end
      end
    end
    return _o10244
  end
  function _o10210.GetNearestGenerator()
    local _o10251, _o10252 = Utility:GetHumanoidRootPart(), _o10210.GetRoundGenerators()
    if #_o10252 == 0 then
      return nil
    end
    if not _o10251 then
      return _o10252[1]
    end
    local _o10253, _o10254
    for _o10255, _o10256 in ipairs(_o10252) do
      local _o10257 = _o10210.GetGeneratorPart(_o10256)
      if _o10257 then
        local _o10258 = (_o10257.Position - _o10251.Position).Magnitude
        if not _o10254 or _o10258 < _o10254 then
          _o10253 = _o10256
          _o10254 = _o10258
        end
      end
    end
    return _o10253 or _o10252[1]
  end
  _o10210.FixingMultiplierName = "FixingGenerator"
  function _o10210.IsGeneratorGuiOpen()
    local _o10259 = _o10210.GetSpeedMultipliers()
    if not _o10259 then
      return false
    end
    return _o10259:FindFirstChild(_o10210.FixingMultiplierName) ~= nil
  end
  function _o10210.GetGeneratorTarget()
    local _o10260 = _o10210.GetSelectedOption("Auto_Generators_Mode") or "Teleport"
    if _o10260 == "Opened" and not _o10210.IsGeneratorGuiOpen() then
      return nil, _o10260
    end
    local _o10261 = _o10210.GetNearestGenerator()
    if not _o10261 then
      return nil, _o10260
    end
    if _o10260 == "In Range" then
      local _o10262, _o10263 = Utility:GetHumanoidRootPart(), _o10210.GetGeneratorPart(_o10261)
      if not (_o10262 and _o10263) then
        return nil, _o10260
      end
      if (_o10263.Position - _o10262.Position).Magnitude > _o10210.GeneratorRange then
        return nil, _o10260
      end
    end
    return _o10261, _o10260
  end
  function _o10210.TeleportToGenerator(_o10264)
    local _o10265 = Utility:GetHumanoidRootPart()
    if not _o10265 then
      return false
    end
    local _o10266, _o10267, _o10268, _o10269 = _o10210.GetGeneratorPart(_o10264), _o10264:FindFirstChild("Positions"), nil, nil
    if _o10267 then
      for _o10270, _o10271 in ipairs(_o10267:GetChildren()) do
        if _o10271:IsA("BasePart") then
          local _o10272 = (_o10271.Position - _o10265.Position).Magnitude
          if not _o10269 or _o10272 < _o10269 then
            _o10268 = _o10271
            _o10269 = _o10272
          end
        end
      end
    end
    if _o10268 then
      local _o10273, _o10274 = _o10268.Position + Vector3.new(0, 3, 0), RaycastParams.new()
      _o10274.FilterType = Enum.RaycastFilterType.Exclude
      _o10274.FilterDescendantsInstances = {Utility:GetCharacter(), _o10264}
      local _o10275 = Services.Workspace:Raycast(_o10268.Position + Vector3.new(0, 4, 0), Vector3.new(0, -24, 0), _o10274)
      if _o10275 then
        _o10273 = _o10275.Position + Vector3.new(0, 3, 0)
      end
      local _o10276 = _o10266 and _o10266.Position or _o10273 + _o10268.CFrame.LookVector
      if _o10210.TeleportSafely(_o10273, _o10276) then
        return true
      end
    end
    if _o10266 then
      return _o10210.TeleportSafely(_o10266.Position + Vector3.new(0, 3, 6), _o10266.Position)
    end
    return false
  end
  function _o10210.FixGeneratorOnce(_o10277, _o10278, _o10279, _o10280, _o10281)
    local _o10282 = _o10277:FindFirstChild("Remotes")
    local _o10283, _o10284, _o10285 = _o10282 and _o10282:FindFirstChild("RF"), _o10282 and _o10282:FindFirstChild("RE"), _o10277:FindFirstChild("Progress")
    if not (_o10283 and _o10284 and _o10285) then
      return false
    end
    if not _o10281 then
      local _o10286, _o10287 = pcall(function()
        return _o10283:InvokeServer("Enter")
      end)
      if not _o10286 or _o10287 ~= "fixing" then
        return false
      end
    end
    local _o10288, _o10289 = _o10210.GeneratorMaxProgress, os.clock() + _o10210.GeneratorStallTimeout
    local function _o10290()
      if _o10280 and not _o10280() then
        return false
      end
      if _o10281 and not _o10210.IsGeneratorGuiOpen() then
        return false
      end
      return true
    end
    if _o10210.ArmedGenerator ~= _o10277 then
      _o10210.ArmedGenerator = _o10277
      _o10210.NextGeneratorFire = os.clock() + _o10210.RollFireDelay(_o10278, _o10279)
    end
    while _o10285.Parent and _o10285.Value < _o10288 and os.clock() < _o10289 do
      if not _o10290() then
        break
      end
      local _o10291 = _o10210.NextGeneratorFire - os.clock()
      if _o10291 > 0 then
        task.wait(_o10291)
        if not _o10290() then
          break
        end
        if not _o10285.Parent or _o10285.Value >= _o10288 then
          break
        end
      end
      pcall(function()
        _o10284:FireServer()
      end)
      _o10210.NextGeneratorFire = os.clock() + _o10210.RollFireDelay(_o10278, _o10279)
    end
    local _o10292 = not _o10285.Parent or _o10285.Value >= _o10288
    if not _o10281 then
      pcall(function()
        _o10283:InvokeServer("Leave")
      end)
    end
    return _o10292
  end
  function _o10210.GetItemAnchor(_o10293)
    local _o10294, _o10295
    for _o10296, _o10297 in ipairs(_o10293:GetDescendants()) do
      if _o10297:IsA("BasePart") then
        local _o10298 = _o10297.Size.X * _o10297.Size.Y * _o10297.Size.Z
        if not _o10295 or _o10298 > _o10295 then
          _o10294 = _o10297
          _o10295 = _o10298
        end
      end
    end
    return _o10294
  end
  function _o10210.GetMapItems()
    local _o10299 = {}
    for _o10300, _o10301 in ipairs(_o10210.GetMapDescendants()) do
      _o10210.ScanYield(_o10300)
      if _o10301:IsA("Tool") then
        local _o10302 = _o10301:FindFirstChildWhichIsA("ProximityPrompt", true)
        local _o10303 = _o10302 and _o10210.GetItemAnchor(_o10301)
        if _o10302 and _o10303 then
          table.insert(_o10299, {Tool = _o10301, Prompt = _o10302, Anchor = _o10303})
        end
      end
    end
    return _o10299
  end
  function _o10210.TeleportToItem(_o10304)
    local _o10305, _o10306 = Utility:GetHumanoidRootPart(), _o10304.Anchor
    if not (_o10305 and _o10306 and _o10306.Parent) then
      return false
    end
    local _o10307 = _o10305.Position - _o10306.Position
    _o10307 = Vector3.new(_o10307.X, 0, _o10307.Z)
    local _o10308 = _o10307.Magnitude > 0.10000000000000001 and _o10307.Unit or Vector3.new(0, 0, 1)
    local _o10309 = _o10306.Position + _o10308 * 2.5
    local _o10310, _o10311 = _o10309 + Vector3.new(0, 3, 0), RaycastParams.new()
    _o10311.FilterType = Enum.RaycastFilterType.Exclude
    _o10311.FilterDescendantsInstances = {Utility:GetCharacter(), _o10304.Tool}
    local _o10312 = Services.Workspace:Raycast(_o10309 + Vector3.new(0, 4, 0), Vector3.new(0, -24, 0), _o10311)
    if _o10312 then
      _o10310 = _o10312.Position + Vector3.new(0, 3, 0)
    end
    return _o10210.TeleportSafely(_o10310, _o10306.Position)
  end
  function _o10210.FirePrompt(_o10313)
    if not _o10313 or not _o10313.Parent then
      return false
    end
    if type(fireproximityprompt) ~= "function" then
      return false
    end
    pcall(function()
      _o10313.MaxActivationDistance = math.max(_o10313.MaxActivationDistance, 40)
    end)
    pcall(function()
      fireproximityprompt(_o10313, _o10313.HoldDuration or 0)
    end)
    return true
  end
  function _o10210.CollectItem(_o10314)
    return _o10210.FirePrompt(_o10314 and _o10314.Prompt)
  end
  _o10210.EscapeKeywords = {"escape", "exit", "leave", "gate"}
  _o10210.DisarmKeywords = {"disarm", "defuse", "trap"}
  function _o10210.GetPromptAnchor(_o10315)
    local _o10316 = _o10315.Parent
    if not _o10316 then
      return nil
    end
    if _o10316:IsA("BasePart") then
      return _o10316
    end
    if _o10316:IsA("Attachment") then
      return _o10316.Parent
    end
    return _o10316:FindFirstChildWhichIsA("BasePart", true)
  end
  function _o10210.GetPromptsMatching(_o10317)
    local _o10318 = {}
    for _o10319, _o10320 in ipairs(_o10210.GetMapDescendants()) do
      _o10210.ScanYield(_o10319)
      if _o10320:IsA("ProximityPrompt") and _o10320.Enabled then
        local _o10321 = string.lower(_o10320.Name .. " " .. _o10320.ActionText .. " " .. _o10320.ObjectText)
        for _o10322, _o10323 in ipairs(_o10317) do
          if string.find(_o10321, _o10323, 1, true) then
            table.insert(_o10318, _o10320)
            break
          end
        end
      end
    end
    return _o10318
  end
  function _o10210.GetEscapePrompts()
    return _o10210.GetPromptsMatching(_o10210.EscapeKeywords)
  end
  function _o10210.GetDisarmPrompts()
    return _o10210.GetPromptsMatching(_o10210.DisarmKeywords)
  end
  function _o10210.FirePromptsInRange(_o10324, _o10325)
    local _o10326 = Utility:GetHumanoidRootPart()
    if not _o10326 then
      return 0
    end
    local _o10327 = 0
    for _o10328, _o10329 in ipairs(_o10324) do
      local _o10330 = _o10210.GetPromptAnchor(_o10329)
      if _o10330 and (_o10330.Position - _o10326.Position).Magnitude <= _o10325 then
        if _o10210.FirePrompt(_o10329) then
          _o10327 = _o10327 + 1
        end
      end
    end
    return _o10327
  end
  _o10210.OverrideStore = {}
  function _o10210.GetAbilityContainer()
    local _o10331 = Utility:GetPlayer()
    local _o10332 = _o10331 and _o10331:FindFirstChildOfClass("PlayerGui")
    local _o10333 = _o10332 and _o10332:FindFirstChild("MainUI")
    return _o10333 and _o10333:FindFirstChild("AbilityContainer") or nil
  end
  function _o10210.HasAbility(_o10334)
    local _o10335 = _o10210.GetAbilityContainer()
    if not _o10335 then
      return false
    end
    local _o10336 = _o10335:FindFirstChild(_o10334)
    return _o10336 ~= nil and _o10336:IsA("GuiObject")
  end
  function _o10210.AbilityReady(_o10337)
    local _o10338 = _o10210.GetAbilityContainer()
    local _o10339 = _o10338 and _o10338:FindFirstChild(_o10337)
    if not (_o10339 and _o10339:IsA("GuiObject")) then
      return false
    end
    for _o10340, _o10341 in ipairs(_o10339:GetChildren()) do
      if _o10341:GetAttribute("IsLockObject") == true then
        return false
      end
    end
    local _o10342 = _o10339:FindFirstChild("CooldownTime")
    if _o10342 and _o10342:IsA("TextLabel") and _o10342.Visible and _o10342.Text ~= "" then
      return false
    end
    return true
  end
  function _o10210.UseAbility(_o10343)
    if not _o10210.HasAbility(_o10343) then
      return false
    end
    local _o10344 = _o10210.GetNetwork()
    if not _o10344 then
      return false
    end
    pcall(function()
      _o10344:FireServerConnection("UseActorAbility", "REMOTE_EVENT", _o10343)
    end)
    return true
  end
  function _o10210.GetKillerCharacters()
    local _o10345, _o10346 = {}, Services.Workspace:FindFirstChild("Players")
    local _o10347 = _o10346 and _o10346:FindFirstChild("Killers")
    if not _o10347 then
      return _o10345
    end
    for _o10348, _o10349 in ipairs(_o10347:GetChildren()) do
      if _o10349:FindFirstChild("HumanoidRootPart") then
        table.insert(_o10345, _o10349)
      end
    end
    return _o10345
  end
  function _o10210.GetNearestKiller()
    local _o10350 = Utility:GetHumanoidRootPart()
    if not _o10350 then
      return nil, nil
    end
    local _o10351, _o10352
    for _o10353, _o10354 in ipairs(_o10210.GetKillerCharacters()) do
      local _o10355 = _o10354:FindFirstChild("HumanoidRootPart")
      local _o10356 = _o10355 and (_o10355.Position - _o10350.Position).Magnitude
      if _o10356 and (not _o10352 or _o10356 < _o10352) then
        _o10351 = _o10354
        _o10352 = _o10356
      end
    end
    return _o10351, _o10352
  end
  _o10210.BackstabRange = 45
  _o10210.LegitStabRange = 7
  _o10210.BehindDot = -0.25
  _o10210.DaggerCooldown = 30
  _o10210.BackstabOffset = 3.5
  _o10210.BackstabHoldTime = 0.55000000000000004
  function _o10210.TeleportBehind(_o10357, _o10358)
    local _o10359, _o10360 = Utility:GetHumanoidRootPart(), _o10357 and _o10357:FindFirstChild("HumanoidRootPart")
    if not (_o10359 and _o10360 and _o10360.Parent) then
      return false
    end
    local _o10361 = _o10360.Position - _o10360.CFrame.LookVector * (_o10358 or _o10210.BackstabOffset)
    _o10359.CFrame = CFrame.new(_o10361, _o10360.Position)
    return true
  end
  function _o10210.GetSpeedMultipliers()
    local _o10362 = Utility:GetPlayer()
    local _o10363 = _o10362 and _o10362.Character
    return _o10363 and _o10363:FindFirstChild("SpeedMultipliers") or nil
  end
  function _o10210.ClearSlowness(_o10364)
    if _o10364:IsA("NumberValue") and _o10364.Value < 1 then
      _o10364.Value = 1
      return true
    end
    return false
  end
  function _o10210.IsCharacterAlive(_o10365)
    local _o10366 = _o10365 and _o10365:FindFirstChildOfClass("Humanoid")
    return _o10366 ~= nil and _o10366.Health > 0
  end
  _o10210.GlitchOverlayMarker = "HealthCover"
  _o10210.OverlayNames = {Vignette = true, Healing = true}
  function _o10210.IsGlitchOverlay(_o10367)
    if not _o10367:IsA("GuiObject") then
      return false
    end
    return _o10367:FindFirstChild(_o10210.GlitchOverlayMarker) ~= nil or _o10210.OverlayNames[_o10367.Name] == true
  end
  function _o10210.HideGlitchOverlay(_o10368, _o10369)
    if _o10369[_o10368] then
      return
    end
    _o10368.Visible = false
    _o10369[_o10368] = _o10368:GetPropertyChangedSignal("Visible"):Connect(function()
      if _o10368.Visible then
        _o10368.Visible = false
      end
    end)
  end
  _o10210.CalloutRange = 90
  _o10210.RangePreviewName = "NonomyRangePreview"
  function _o10210.GetRangePreviewRoot()
    local _o10370 = Services.Workspace:FindFirstChild(_o10210.RangePreviewName)
    if _o10370 then
      return _o10370
    end
    _o10370 = Instance.new("Folder")
    _o10370.Name = _o10210.RangePreviewName
    _o10370.Parent = Services.Workspace
    return _o10370
  end
  function _o10210.GetGroundY(_o10371, _o10372)
    local _o10373 = RaycastParams.new()
    _o10373.FilterType = Enum.RaycastFilterType.Exclude
    _o10373.FilterDescendantsInstances = _o10372
    local _o10374 = Services.Workspace:Raycast(_o10371, Vector3.new(0, -20, 0), _o10373)
    return _o10374 and _o10374.Position.Y + 0.080000000000000002 or _o10371.Y - 3
  end
  function _o10210.ShowRangeRing(_o10375, _o10376, _o10377)
    local _o10378 = Utility:GetHumanoidRootPart()
    if not _o10378 then
      return nil
    end
    local _o10379 = _o10210.GetRangePreviewRoot()
    local _o10380 = _o10379:FindFirstChild(_o10375)
    if not _o10380 then
      _o10380 = Instance.new("Part")
      _o10380.Name = _o10375
      _o10380.Shape = Enum.PartType.Cylinder
      _o10380.Anchored = true
      _o10380.CanCollide = false
      _o10380.CanQuery = false
      _o10380.CanTouch = false
      _o10380.Material = Enum.Material.Neon
      _o10380.Transparency = 0.81999999999999995
      _o10380.Parent = _o10379
    end
    _o10380.Color = _o10377
    _o10380.Size = Vector3.new(0.080000000000000002, _o10376 * 2, _o10376 * 2)
    local _o10381 = Utility:GetPlayer() and Utility:GetPlayer().Character
    local _o10382 = _o10210.GetGroundY(_o10378.Position, {_o10381, _o10379})
    _o10380.CFrame = CFrame.new(_o10378.Position.X, _o10382, _o10378.Position.Z) * CFrame.Angles(0, 0, math.rad(90))
    return _o10380
  end
  function _o10210.ClearRangePreview()
    local _o10383 = Services.Workspace:FindFirstChild(_o10210.RangePreviewName)
    if _o10383 then
      _o10383:Destroy()
    end
  end
  _o10210.AimSkills = {{Key = "Aim_Infernal_Cry", Label = "Infernal Cry", Killer = "Sixer", Animation = "Cry", Speed = 100, Windup = 0.69999999999999996, Radius = 7, Mouse = true}, {Key = "Aim_Mass_Infection", Label = "Mass Infection", Killer = "1x1x1x1", Animation = "MassInfection", Speed = 104}, {Key = "Aim_Entanglement", Label = "Entanglement", Killer = "1x1x1x1", Animation = "Entanglement", Speed = 125}, {Key = "Aim_Nova", Label = "Nova", Killer = "Noli", Animation = "NovaThrow", Speed = 80, Windup = 0.69999999999999996, Radius = 26}, {Key = "Aim_Bloodhook", Label = "Bloodhook", Killer = "Nosferatu", Animation = "Uppercut", Speed = 330, Windup = 0.83333333333333337, Sight = true}, {Key = "Aim_Hunters_Feast", Label = "Hunter's Feast", Killer = "Nosferatu", Animation = "BatsThrow", Speed = 30, Windup = 0.23000000000000001, Radius = 5.75}}
  _o10210.ThreatHighlightName = "NonomyThreatGlow"
  _o10210.ThreatHitColour = Color3.fromRGB(255, 55, 55)
  _o10210.ThreatSafeColour = Color3.fromRGB(70, 255, 130)
  _o10210.DefaultThreatRadius = 8
  _o10210.ThreatTrackMargin = 0.40000000000000002
  function _o10210.GetThreatSkill(_o10384, _o10385)
    local _o10386 = _o10210.GetKillerConfig(_o10384)
    if not (_o10386 and _o10386.Animations) then
      return nil
    end
    for _o10387, _o10388 in ipairs(_o10210.AimSkills) do
      if _o10386.Animations[_o10388.Animation] == _o10385 then
        return _o10388
      end
    end
    return nil
  end
  function _o10210.GetThreatHighlight()
    local _o10389 = Utility:GetCharacter()
    if not _o10389 then
      return nil
    end
    local _o10390 = _o10389:FindFirstChild(_o10210.ThreatHighlightName)
    if _o10390 then
      return _o10390
    end
    _o10390 = Instance.new("Highlight")
    _o10390.Name = _o10210.ThreatHighlightName
    _o10390.FillTransparency = 0.55000000000000004
    _o10390.OutlineTransparency = 0
    _o10390.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    _o10390.Adornee = _o10389
    _o10390.Parent = _o10389
    return _o10390
  end
  function _o10210.SetThreatGlow(_o10391)
    local _o10392 = _o10210.GetThreatHighlight()
    if not _o10392 then
      return false
    end
    _o10392.FillColor = _o10391
    _o10392.OutlineColor = _o10391
    _o10392.Enabled = true
    return true
  end
  function _o10210.ClearThreatGlow()
    local _o10393 = Utility:GetCharacter()
    local _o10394 = _o10393 and _o10393:FindFirstChild(_o10210.ThreatHighlightName)
    if _o10394 then
      _o10394:Destroy()
    end
  end
  function _o10210.PredictProjectileHit(_o10395, _o10396, _o10397, _o10398)
    local _o10399 = Utility:GetHumanoidRootPart()
    if not _o10399 then
      return nil
    end
    local _o10400 = Vector3.new(_o10396.X, 0, _o10396.Z)
    if _o10400.Magnitude < 0.01 then
      return nil
    end
    _o10400 = _o10400.Unit
    local _o10401 = _o10399.Position
    local _o10402 = Vector3.new(_o10401.X - _o10395.X, 0, _o10401.Z - _o10395.Z)
    local _o10403 = _o10402:Dot(_o10400)
    if _o10403 <= 0 then
      return false, 0, nil
    end
    local _o10404 = Vector3.new(_o10395.X, 0, _o10395.Z) + _o10400 * _o10403
    local _o10405 = Vector3.new(_o10401.X - _o10404.X, 0, _o10401.Z - _o10404.Z)
    return _o10405.Magnitude <= _o10398, _o10403 / math.max(_o10397, 1), _o10405
  end
  function _o10210.GetDodgeSide(_o10406, _o10407)
    local _o10408 = Utility:GetHumanoidRootPart()
    if not _o10408 then
      return "clear"
    end
    local _o10409 = _o10406
    if not _o10409 or _o10409.Magnitude < 0.10000000000000001 then
      _o10409 = Vector3.new(-_o10407.Z, 0, _o10407.X)
    end
    if _o10409.Magnitude < 0.01 then
      return "clear"
    end
    _o10409 = _o10409.Unit
    local _o10410, _o10411 = _o10408.CFrame.RightVector, _o10408.CFrame.LookVector
    local _o10412, _o10413 = _o10409.X * _o10410.X + _o10409.Z * _o10410.Z, _o10409.X * _o10411.X + _o10409.Z * _o10411.Z
    if math.abs(_o10412) >= math.abs(_o10413) then
      return _o10412 >= 0 and "RIGHT" or "LEFT"
    end
    return _o10413 >= 0 and "FORWARD" or "BACK"
  end
  _o10210.AimLevelTolerance = 12
  _o10210.FaceTrackTime = 0.80000000000000004
  _o10210.DefaultProjectileSpeed = 100
  _o10210.AimbotFOV = 0.55000000000000004
  _o10210.AimbotRange = 250
  function _o10210.GetSurvivorCharacters()
    local _o10414, _o10415 = {}, Services.Workspace:FindFirstChild("Players")
    local _o10416 = _o10415 and _o10415:FindFirstChild("Survivors")
    if not _o10416 then
      return _o10414
    end
    for _o10417, _o10418 in ipairs(_o10416:GetChildren()) do
      if _o10418:FindFirstChild("HumanoidRootPart") and _o10210.IsCharacterAlive(_o10418) then
        table.insert(_o10414, _o10418)
      end
    end
    return _o10414
  end
  function _o10210.GetPlayedKillerName()
    local _o10419 = Utility:GetPlayer() and Utility:GetPlayer().Character
    local _o10420 = _o10419 and _o10419.Parent
    if not (_o10419 and _o10420 and _o10420.Name == "Killers") then
      return nil
    end
    return _o10419.Name
  end
  function _o10210.GetSkillsForKiller(_o10421)
    local _o10422, _o10423 = _o10210.GetPlayedKillerName(), {}
    if not _o10422 then
      return _o10423
    end
    for _o10424, _o10425 in ipairs(_o10210.AimSkills) do
      if _o10425.Killer == _o10422 and _o10421(_o10425.Key) then
        table.insert(_o10423, _o10425)
      end
    end
    return _o10423
  end
  function _o10210.GetSkillAnimationId(_o10426)
    local _o10427 = Services.ReplicatedStorage.Assets:FindFirstChild("Killers")
    local _o10428 = _o10427 and _o10427:FindFirstChild(_o10426.Killer)
    local _o10429, _o10430 = pcall(require, _o10428 and _o10428:FindFirstChild("Config"))
    if not (_o10429 and type(_o10430) == "table" and type(_o10430.Animations) == "table") then
      return nil
    end
    local _o10431 = _o10430.Animations[_o10426.Animation]
    return type(_o10431) == "string" and _o10431 or nil
  end
  function _o10210.GetAimTarget(_o10432, _o10433, _o10434)
    local _o10435 = Services.Workspace.CurrentCamera
    local _o10436 = _o10435 and _o10435.CFrame
    if not _o10436 then
      return nil
    end
    _o10432 = _o10432 or _o10210.GetSelectedOption("Aim_Target") or "Crosshair"
    local _o10437, _o10438, _o10439 = Utility:GetHumanoidRootPart(), nil, nil
    for _o10440, _o10441 in ipairs(_o10210.GetSurvivorCharacters()) do
      local _o10442 = _o10441:FindFirstChild("HumanoidRootPart")
      local _o10443 = _o10442 and _o10442.Position - _o10436.Position
      if _o10443 and _o10434 and not _o10210.IsLevelWith(_o10441, _o10434) then
        _o10443 = nil
      end
      if _o10443 and _o10433 and not _o10210.HasLineOfSight(_o10441) then
        _o10443 = nil
      end
      if _o10443 and _o10443.Magnitude <= _o10210.AimbotRange and _o10443.Magnitude > 0.10000000000000001 then
        if _o10432 == "Closest" then
          local _o10444 = _o10437 and (_o10442.Position - _o10437.Position).Magnitude or _o10443.Magnitude
          if not _o10439 or _o10444 < _o10439 then
            _o10438 = _o10441
            _o10439 = _o10444
          end
        elseif _o10432 == "Lowest HP" then
          local _o10445 = _o10441:FindFirstChildOfClass("Humanoid")
          if _o10445 then
            if not _o10439 or _o10445.Health < _o10439 then
              _o10438 = _o10441
              _o10439 = _o10445.Health
            end
          end
        else
          local _o10446 = _o10436.LookVector:Dot(_o10443.Unit)
          if _o10446 >= _o10210.AimbotFOV and (not _o10439 or _o10446 > _o10439) then
            _o10438 = _o10441
            _o10439 = _o10446
          end
        end
      end
    end
    return _o10438
  end
  _o10210.PredictIterations = 3
  _o10210.PredictTimeCap = 2
  function _o10210.PredictPosition(_o10447, _o10448, _o10449, _o10450)
    local _o10451 = _o10447 and _o10447:FindFirstChild("HumanoidRootPart")
    if not _o10451 then
      return nil
    end
    if not _o10448 then
      return _o10451.Position
    end
    local _o10452, _o10453 = Utility:GetHumanoidRootPart(), _o10451.AssemblyLinearVelocity
    if not _o10452 or _o10453.Magnitude == 0 then
      return _o10451.Position
    end
    local _o10454, _o10455 = _o10449 or _o10210.DefaultProjectileSpeed, (_o10450 or 0) + _o10210.GetPingSeconds()
    local _o10456 = _o10455 + (_o10451.Position - _o10452.Position).Magnitude / _o10454
    for _o10457 = 1, _o10210.PredictIterations do
      local _o10458 = _o10451.Position + _o10453 * _o10456
      _o10456 = math.clamp(_o10455 + (_o10458 - _o10452.Position).Magnitude / _o10454, 0, _o10210.PredictTimeCap)
    end
    return _o10451.Position + _o10453 * _o10456
  end
  function _o10210.GetAimPoint(_o10459, _o10460, _o10461)
    local _o10462 = _o10210.GetAimTarget()
    if not _o10462 then
      return nil
    end
    return _o10210.PredictPosition(_o10462, _o10459, _o10460, _o10461), _o10462
  end
  function _o10210.GetMousePositionModule()
    local _o10463, _o10464 = pcall(function()
      return require(Services.ReplicatedStorage.Systems.Player.Miscellaneous.GetPlayerMousePosition)
    end)
    return _o10463 and _o10464 or nil
  end
  function _o10210.BuildAimHook(_o10465, _o10466)
    return function(_o10467, _o10468, _o10469)
      local _o10470, _o10471 = _o10466()
      for _o10472, _o10473 in ipairs(_o10210.GetSkillsForKiller(_o10470)) do
        if _o10473.Mouse then
          local _o10474 = _o10210.GetAimPoint(_o10471, _o10473.Speed, _o10473.Windup)
          if _o10474 then
            return _o10474
          end
        end
      end
      return _o10465(_o10467, _o10468, _o10469)
    end
  end
  function _o10210.LockCameraTo(_o10475, _o10476, _o10477)
    local _o10478, _o10479 = Services.Workspace.CurrentCamera, _o10475 and _o10210.PredictPosition(_o10475, _o10476, _o10477)
    if not (_o10478 and _o10479) then
      return false
    end
    _o10478.CFrame = CFrame.new(_o10478.CFrame.Position, _o10479)
    return true
  end
  _o10210.HudName = "NonomyForsakenHud"
  function _o10210.CreateHud()
    local _o10480 = Utility:GetPlayer()
    local _o10481 = _o10480 and _o10480:FindFirstChildOfClass("PlayerGui")
    if not _o10481 then
      return nil
    end
    local _o10482 = _o10481:FindFirstChild(_o10210.HudName)
    if _o10482 then
      _o10482:Destroy()
    end
    local _o10483 = Instance.new("ScreenGui")
    _o10483.Name = _o10210.HudName
    _o10483.ResetOnSpawn = false
    _o10483.IgnoreGuiInset = true
    _o10483.DisplayOrder = 5
    local _o10484 = Instance.new("TextLabel")
    _o10484.Name = "KillerDistance"
    _o10484.AnchorPoint = Vector2.new(0.5, 0)
    _o10484.Position = UDim2.fromScale(0.5, 0.115)
    _o10484.AutomaticSize = Enum.AutomaticSize.X
    _o10484.Size = UDim2.fromOffset(0, 24)
    _o10484.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
    _o10484.BackgroundTransparency = 0.34999999999999998
    _o10484.Font = Enum.Font.GothamBold
    _o10484.TextSize = 15
    _o10484.TextColor3 = Color3.new(1, 1, 1)
    _o10484.Text = ""
    _o10484.Visible = false
    _o10484.Parent = _o10483
    local _o10485 = Instance.new("UICorner")
    _o10485.CornerRadius = UDim.new(0, 6)
    _o10485.Parent = _o10484
    local _o10486 = Instance.new("UIPadding")
    _o10486.PaddingLeft = UDim.new(0, 12)
    _o10486.PaddingRight = UDim.new(0, 12)
    _o10486.Parent = _o10484
    _o10483.Parent = _o10481
    return _o10483, _o10484
  end
  function _o10210.UpdateKillerDistance(_o10487)
    local _o10488, _o10489 = _o10210.GetNearestKiller()
    if not (_o10488 and _o10489) then
      _o10487.Visible = false
      return
    end
    _o10487.Visible = true
    local _o10490 = math.clamp(1 - _o10489 / 100, 0, 1)
    _o10487.TextColor3 = Color3.new(1, 1 - _o10490, 1 - _o10490)
    _o10487.Text = string.format("%s  -  %d studs", _o10488.Name, math.floor(_o10489))
  end
  function _o10210.GetAllGenerators()
    local _o10491, _o10492 = {}, _o10210.GetScanRoot()
    if not _o10492 then
      return _o10491
    end
    for _o10493, _o10494 in ipairs(_o10492:GetChildren()) do
      if _o10494.Name == "Generator" and _o10494:IsA("Model") and _o10494:FindFirstChild("Progress") then
        table.insert(_o10491, _o10494)
      end
    end
    return _o10491
  end
  _o10210.VisionEffectNames = {BlindnessBlur = true, SubspaceVFXBlur = true, SubspaceVFXColorCorrection = true}
  function _o10210.PinVisionEffect(_o10495, _o10496)
    if not _o10210.VisionEffectNames[_o10495.Name] then
      return
    end
    if _o10496[_o10495] then
      return
    end
    _o10210.ApplyOverride("VisionEffects", {_o10495}, "Enabled", false)
    _o10496[_o10495] = _o10495:GetPropertyChangedSignal("Enabled"):Connect(function()
      if _o10495.Enabled then
        _o10495.Enabled = false
      end
    end)
  end
  _o10210.PrayBackoff = 4
  function _o10210.NeedsHealing()
    local _o10497 = Utility:GetHumanoid()
    return _o10497 ~= nil and _o10497.Health > 0 and _o10497.Health < _o10497.MaxHealth
  end
  function _o10210.RitualOutOfRange()
    local _o10498 = _o10210.GetEffectRoot()
    return _o10498 ~= nil and _o10498:FindFirstChild("TwoTimeRitualMarker") ~= nil
  end
  _o10210.AttackAnimationKeys = {Slash = true, Attack = true}
  _o10210.FacingDot = 0.5
  _o10210.AttackIdCache = {}
  _o10210.WindupKeys = {"SlashWindup", "SlashWindupTime", "AttackWindup", "AttackWindupTime", "PunchWindup"}
  _o10210.DefaultWindup = 0.29999999999999999
  _o10210.WindupCache = {}
  function _o10210.GetKillerConfig(_o10499)
    local _o10500 = Services.ReplicatedStorage.Assets:FindFirstChild("Killers")
    local _o10501 = _o10500 and _o10500:FindFirstChild(_o10499.Name)
    local _o10502, _o10503 = pcall(require, _o10501 and _o10501:FindFirstChild("Config"))
    return _o10502 and type(_o10503) == "table" and _o10503 or nil
  end
  function _o10210.GetKillerAttackWindup(_o10504)
    local _o10505 = _o10210.WindupCache[_o10504.Name]
    if _o10505 then
      return _o10505
    end
    local _o10506, _o10507 = _o10210.DefaultWindup, _o10210.GetKillerConfig(_o10504)
    if _o10507 then
      for _o10508, _o10509 in ipairs(_o10210.WindupKeys) do
        if type(_o10507[_o10509]) == "number" then
          _o10506 = _o10507[_o10509]
          break
        end
      end
    end
    _o10210.WindupCache[_o10504.Name] = _o10506
    return _o10506
  end
  function _o10210.GetPingSeconds()
    local _o10510, _o10511 = pcall(function()
      return Services.Stats.Network.ServerStatsItem["Data Ping"]:GetValue() / 1000
    end)
    return _o10510 and type(_o10511) == "number" and math.clamp(_o10511, 0, 0.5) or 0
  end
  function _o10210.GetKillerAttackIds(_o10512)
    local _o10513 = _o10210.AttackIdCache[_o10512.Name]
    if _o10513 then
      return _o10513
    end
    local _o10514, _o10515 = {}, Services.ReplicatedStorage.Assets:FindFirstChild("Killers")
    local _o10516 = _o10515 and _o10515:FindFirstChild(_o10512.Name)
    local _o10517 = _o10516 and _o10516:FindFirstChild("Config")
    local _o10518, _o10519 = pcall(require, _o10517)
    if _o10518 and type(_o10519) == "table" and type(_o10519.Animations) == "table" then
      for _o10520, _o10521 in pairs(_o10519.Animations) do
        if _o10210.AttackAnimationKeys[_o10520] then
          if type(_o10521) == "string" then
            _o10514[_o10521] = true
          elseif type(_o10521) == "table" then
            for _o10522, _o10523 in pairs(_o10521) do
              if type(_o10523) == "string" then
                _o10514[_o10523] = true
              end
            end
          end
        end
      end
    end
    _o10210.AttackIdCache[_o10512.Name] = _o10514
    return _o10514
  end
  _o10210.IgnoredAbilityAnimations = {Idle = true, BetterIdle = true, InjuredIdle = true, Walk = true, BetterWalk = true, InjuredWalk = true, Run = true, BetterRun = true, InjuredRun = true, Victory = true, Introduction = true, Stunned = true}
  _o10210.AbilityNameCache = {}
  function _o10210.GetKillerAbilityNames(_o10524)
    local _o10525 = _o10210.AbilityNameCache[_o10524.Name]
    if _o10525 then
      return _o10525
    end
    local _o10526, _o10527 = {}, _o10210.GetKillerConfig(_o10524)
    if _o10527 and type(_o10527.Animations) == "table" then
      for _o10528, _o10529 in pairs(_o10527.Animations) do
        if not _o10210.IgnoredAbilityAnimations[_o10528] then
          local _o10530 = tostring(_o10528):gsub("(%l)(%u)", "%1 %2")
          if type(_o10529) == "string" then
            _o10526[_o10529] = _o10530
          elseif type(_o10529) == "table" then
            for _o10531, _o10532 in pairs(_o10529) do
              if type(_o10532) == "string" then
                _o10526[_o10532] = _o10530
              end
            end
          end
        end
      end
    end
    _o10210.AbilityNameCache[_o10524.Name] = _o10526
    return _o10526
  end
  function _o10210.GetAbilityFromTrack(_o10533, _o10534)
    local _o10535 = _o10534.Animation
    if not _o10535 then
      return nil
    end
    return _o10210.GetKillerAbilityNames(_o10533)[_o10535.AnimationId]
  end
  function _o10210.IsAttackTrack(_o10536, _o10537)
    local _o10538 = _o10537.Animation
    if not _o10538 then
      return false
    end
    local _o10539 = _o10210.GetKillerAttackIds(_o10536)
    if next(_o10539) == nil then
      return _o10537.Priority == Enum.AnimationPriority.Action
    end
    return _o10539[_o10538.AnimationId] == true
  end
  function _o10210.IsFacingUs(_o10540)
    local _o10541, _o10542 = Utility:GetHumanoidRootPart(), _o10540 and _o10540:FindFirstChild("HumanoidRootPart")
    if not (_o10541 and _o10542) then
      return false
    end
    local _o10543 = _o10541.Position - _o10542.Position
    if _o10543.Magnitude < 0.10000000000000001 then
      return true
    end
    return _o10542.CFrame.LookVector:Dot(_o10543.Unit) >= _o10210.FacingDot
  end
  function _o10210.IsBehind(_o10544)
    local _o10545, _o10546 = Utility:GetHumanoidRootPart(), _o10544 and _o10544:FindFirstChild("HumanoidRootPart")
    if not (_o10545 and _o10546) then
      return false
    end
    local _o10547 = _o10545.Position - _o10546.Position
    if _o10547.Magnitude < 0.10000000000000001 then
      return false
    end
    return _o10546.CFrame.LookVector:Dot(_o10547.Unit) <= _o10210.BehindDot
  end
  _o10210.SlashRange = 12
  _o10210.SlashCooldown = 40
  _o10210.DefaultSlashWindup = 0.52500000000000002
  function _o10210.GetSurvivorConfig()
    local _o10548 = Utility:GetPlayer()
    local _o10549 = _o10548 and _o10548.Character
    if not _o10549 then
      return nil
    end
    local _o10550 = Services.ReplicatedStorage.Assets:FindFirstChild("Survivors")
    local _o10551 = _o10550 and _o10550:FindFirstChild(_o10549.Name)
    local _o10552, _o10553 = pcall(require, _o10551 and _o10551:FindFirstChild("Config"))
    return _o10552 and type(_o10553) == "table" and _o10553 or nil
  end
  function _o10210.FaceTarget(_o10554)
    local _o10555, _o10556 = Utility:GetHumanoidRootPart(), _o10554 and _o10554:FindFirstChild("HumanoidRootPart")
    if not (_o10555 and _o10556 and _o10556.Parent) then
      return false
    end
    local _o10557 = Vector3.new(_o10556.Position.X, _o10555.Position.Y, _o10556.Position.Z)
    _o10555.CFrame = CFrame.new(_o10555.Position, _o10557)
    return true
  end
  _o10210.AimLeadCap = 0.40000000000000002
  function _o10210.FaceTargetLeading(_o10558, _o10559)
    local _o10560, _o10561 = Utility:GetHumanoidRootPart(), _o10558 and _o10558:FindFirstChild("HumanoidRootPart")
    if not (_o10560 and _o10561 and _o10561.Parent) then
      return false
    end
    local _o10562 = math.clamp(_o10559 or 0, 0, _o10210.AimLeadCap)
    local _o10563 = _o10561.Position + _o10561.AssemblyLinearVelocity * _o10562
    local _o10564 = Vector3.new(_o10563.X, _o10560.Position.Y, _o10563.Z)
    _o10560.CFrame = CFrame.new(_o10560.Position, _o10564)
    return true
  end
  _o10210.AntiFlingAngularLimit = 60
  _o10210.AntiFlingLinearLimit = 180
  function _o10210.ClampFlingVelocity(_o10565, _o10566)
    local _o10567 = Utility:GetHumanoidRootPart()
    if not _o10567 then
      return false
    end
    local _o10568 = false
    _o10565 = _o10565 or _o10210.AntiFlingAngularLimit
    _o10566 = _o10566 or _o10210.AntiFlingLinearLimit
    if _o10567.AssemblyAngularVelocity.Magnitude > _o10565 then
      _o10567.AssemblyAngularVelocity = Vector3.zero
      _o10568 = true
    end
    local _o10569 = _o10567.AssemblyLinearVelocity
    if _o10569.Magnitude > _o10566 then
      _o10567.AssemblyLinearVelocity = _o10569.Unit * _o10566
      _o10568 = true
    end
    return _o10568
  end
  _o10210.StatusesModule = nil
  _o10210.ActorsModule = nil
  _o10210.VulnerableStatus = "Vulnerable"
  _o10210.CoinFlipAbility = "CoinFlip"
  _o10210.ShootAbility = "Shoot"
  _o10210.RerollAbility = "Reroll"
  _o10210.HatFixAbility = "HatFix"
  _o10210.ShootRange = 90
  _o10210.ShootAnimationKey = "AimGun"
  _o10210.ShootFireDelay = 0.90000000000000002
  _o10210.ShootSnapWindow = 0.12
  _o10210.ShootHoldTime = 1.1499999999999999
  _o10210.ShootVerticalTolerance = 4
  _o10210.ShootAimSettle = 0.14999999999999999
  _o10210.CoinFlipCooldown = 1.75
  _o10210.MaxAbilityCharges = 3
  _o10210.RerollSettleTime = 1.5
  function _o10210.GetActors()
    if _o10210.ActorsModule then
      return _o10210.ActorsModule
    end
    local _o10570, _o10571 = pcall(function()
      return require(Services.ReplicatedStorage.Modules.Gameplay.Actors)
    end)
    _o10210.ActorsModule = _o10570 and _o10571 or nil
    return _o10210.ActorsModule
  end
  function _o10210.GetLocalActor()
    local _o10572, _o10573 = _o10210.GetActors(), Utility:GetPlayer()
    if not (_o10572 and _o10573 and _o10572.CurrentActors) then
      return nil
    end
    return _o10572.CurrentActors[_o10573]
  end
  function _o10210.GetAbilityCharges(_o10574)
    local _o10575 = _o10210.GetLocalActor()
    local _o10576 = _o10575 and _o10575.Behavior and _o10575.Behavior.Abilities
    local _o10577 = _o10576 and _o10576[_o10574]
    return _o10577 and tonumber(_o10577.CurrentCharges) or 0
  end
  function _o10210.IsLevelWith(_o10578, _o10579)
    local _o10580, _o10581 = Utility:GetHumanoidRootPart(), _o10578 and _o10578:FindFirstChild("HumanoidRootPart")
    if not (_o10580 and _o10581) then
      return false
    end
    return math.abs(_o10581.Position.Y - _o10580.Position.Y) <= _o10579
  end
  _o10210.SightMaxPasses = 16
  _o10210.SightNotifyCooldown = 4
  _o10210.LastSightNotify = 0
  function _o10210.HasLineOfSightTo(_o10582, _o10583)
    local _o10584 = Utility:GetHumanoidRootPart()
    if not (_o10584 and _o10582) then
      return false
    end
    local _o10585 = {Utility:GetCharacter()}
    if _o10583 then
      table.insert(_o10585, _o10583)
    end
    local _o10586 = Services.Workspace:FindFirstChild("Hitboxes")
    if _o10586 then
      table.insert(_o10585, _o10586)
    end
    local _o10587 = RaycastParams.new()
    _o10587.FilterType = Enum.RaycastFilterType.Exclude
    _o10587.FilterDescendantsInstances = _o10585
    _o10587.IgnoreWater = true
    for _o10588 = 1, _o10210.SightMaxPasses do
      local _o10589 = Services.Workspace:Raycast(_o10584.Position, _o10582 - _o10584.Position, _o10587)
      if not _o10589 then
        return true
      end
      local _o10590 = _o10589.Instance
      local _o10591 = _o10590:FindFirstAncestorWhichIsA("Model")
      local _o10592 = _o10591 ~= nil and _o10591:FindFirstChildOfClass("Humanoid") ~= nil
      if _o10590.CanCollide and not _o10592 then
        return false
      end
      table.insert(_o10585, _o10592 and _o10591 or _o10590)
      _o10587.FilterDescendantsInstances = _o10585
    end
    return false
  end
  function _o10210.HasLineOfSight(_o10593)
    local _o10594, _o10595 = Utility:GetHumanoidRootPart(), _o10593 and _o10593:FindFirstChild("HumanoidRootPart")
    if not (_o10594 and _o10595) then
      return false
    end
    local _o10596, _o10597 = {Utility:GetCharacter(), _o10593}, Services.Workspace:FindFirstChild("Hitboxes")
    if _o10597 then
      table.insert(_o10596, _o10597)
    end
    local _o10598 = RaycastParams.new()
    _o10598.FilterType = Enum.RaycastFilterType.Exclude
    _o10598.FilterDescendantsInstances = _o10596
    _o10598.IgnoreWater = true
    for _o10599 = 1, _o10210.SightMaxPasses do
      local _o10600 = Services.Workspace:Raycast(_o10594.Position, _o10595.Position - _o10594.Position, _o10598)
      if not _o10600 then
        return true
      end
      local _o10601 = _o10600.Instance
      local _o10602 = _o10601:FindFirstAncestorWhichIsA("Model")
      local _o10603 = _o10602 ~= nil and _o10602:FindFirstChildOfClass("Humanoid") ~= nil
      if _o10601.CanCollide and not _o10603 then
        return false
      end
      table.insert(_o10596, _o10603 and _o10602 or _o10601)
      _o10598.FilterDescendantsInstances = _o10596
    end
    return false
  end
  function _o10210.NotifyThrottled(_o10604)
    if os.clock() - _o10210.LastSightNotify < _o10210.SightNotifyCooldown then
      return false
    end
    _o10210.LastSightNotify = os.clock()
    Utility:Notify("Forsaken", _o10604, 3)
    return true
  end
  _o10210.ReasonNotifyTimes = {}
  _o10210.ReasonNotifyCooldown = 6
  function _o10210.NotifyReason(_o10605, _o10606)
    if not (_o10605 and _o10606) then
      return false
    end
    local _o10607 = _o10210.ReasonNotifyTimes[_o10605]
    if _o10607 and os.clock() - _o10607 < _o10210.ReasonNotifyCooldown then
      return false
    end
    _o10210.ReasonNotifyTimes[_o10605] = os.clock()
    Utility:Notify("Forsaken", _o10606, 3)
    return true
  end
  function _o10210.ClearNotifyReason(_o10608)
    _o10210.ReasonNotifyTimes[_o10608] = nil
  end
  _o10210.ShieldAttributes = {"StunnedDisabled", "Invincible"}
  _o10210.StunnedStatus = "Stunned"
  function _o10210.IsTargetShielded(_o10609)
    if not _o10609 then
      return false
    end
    for _o10610, _o10611 in ipairs(_o10210.ShieldAttributes) do
      if _o10609:GetAttribute(_o10611) then
        return true
      end
    end
    local _o10612 = _o10609:FindFirstChild("Humanoid")
    if _o10612 then
      for _o10613, _o10614 in ipairs(_o10210.ShieldAttributes) do
        if _o10612:GetAttribute(_o10614) then
          return true
        end
      end
    end
    local _o10615, _o10616 = _o10210.GetStatuses(), Services.Players:GetPlayerFromCharacter(_o10609)
    local _o10617 = _o10615 and _o10615.CurrentStatuses and _o10615.CurrentStatuses[_o10616 or _o10609]
    return (_o10617 and _o10617[_o10210.StunnedStatus]) ~= nil
  end
  function _o10210.GetHighestCharges()
    local _o10618 = 0
    for _o10619, _o10620 in ipairs({_o10210.ShootAbility, _o10210.RerollAbility, _o10210.HatFixAbility}) do
      _o10618 = math.max(_o10618, _o10210.GetAbilityCharges(_o10620))
    end
    return _o10618
  end
  _o10210.ShootVerticalSpeedLimit = 6
  function _o10210.GetShootBlockReason()
    if _o10210.GetLocalRole() ~= "Survivor" then
      return "Shoot_Role", "Auto Shoot idle - you are not a Survivor."
    end
    if not _o10210.HasAbility(_o10210.ShootAbility) then
      return "Shoot_Actor", "Auto Shoot idle - you are not playing Chance."
    end
    if not _o10210.AbilityReady(_o10210.ShootAbility) then
      return "Shoot_Cooldown", "Holding One Shot - ability on cooldown or locked."
    end
    local _o10621, _o10622 = NonomyLibrary:ReturnFeatures()["Chance_Charge_Requirement"]:GetValue(), _o10210.GetAbilityCharges(_o10210.ShootAbility)
    if _o10622 < _o10621 then
      return "Shoot_Charges", string.format("Holding One Shot - %d/%d charges.", _o10622, _o10621)
    end
    local _o10623 = _o10210.FindNearestKillerWithin(_o10210.ShootRange, false)
    if not _o10623 then
      return "Shoot_Range", "Holding One Shot - no Killer within range."
    end
    if _o10210.IsTargetShielded(_o10623) then
      return "Shoot_Shield", "Holding One Shot - the Killer is stun immune."
    end
    local _o10624, _o10625 = _o10623:FindFirstChild("HumanoidRootPart"), Utility:GetHumanoidRootPart()
    if not (_o10624 and _o10625) then
      return "Shoot_Target", "Holding One Shot - lost the Killer."
    end
    local _o10626 = _o10624.AssemblyLinearVelocity
    if math.abs(_o10626.Y) > _o10210.ShootVerticalSpeedLimit then
      return "Shoot_Climbing", "Holding One Shot - the Killer is jumping or on stairs."
    end
    local _o10627 = _o10210.ShootFireDelay + _o10210.GetPingSeconds()
    local _o10628 = _o10624.Position + _o10626 * _o10627
    if math.abs(_o10628.Y - _o10625.Position.Y) > _o10210.ShootVerticalTolerance then
      return "Shoot_Level", "Holding One Shot - the Killer will not be on your level."
    end
    if (_o10628 - _o10625.Position).Magnitude > _o10210.ShootRange then
      return "Shoot_Drift", "Holding One Shot - the Killer will move out of range."
    end
    if not _o10210.HasLineOfSightTo(_o10628, _o10623) then
      return "Shoot_Sight", "Holding One Shot - no line of sight when the shot lands."
    end
    return nil
  end
  function _o10210.ChanceWantsShoot()
    return _o10210.GetShootBlockReason() == nil
  end
  function _o10210.GetRerollBlockReason()
    if not _o10210.HasAbility(_o10210.RerollAbility) then
      return "Reroll_Actor", "Auto Reroll idle - you are not playing Chance."
    end
    if not _o10210.AbilityReady(_o10210.RerollAbility) then
      return "Reroll_Cooldown", "Holding Reroll - ability on cooldown or locked."
    end
    local _o10629 = Utility:GetHumanoid()
    if not _o10629 then
      return "Reroll_Character", "Holding Reroll - no character."
    end
    local _o10630 = NonomyLibrary:ReturnFeatures()["Chance_Health_Target"]:GetValue()
    if _o10629.MaxHealth >= _o10630 then
      return "Reroll_Target", string.format("Holding Reroll - max HP %d already meets the %d target.", math.floor(_o10629.MaxHealth), _o10630)
    end
    return nil
  end
  function _o10210.ChanceWantsReroll()
    return _o10210.GetRerollBlockReason() == nil
  end
  function _o10210.GetHatFixBlockReason()
    if not _o10210.HasAbility(_o10210.HatFixAbility) then
      return "HatFix_Actor", "Auto Hat Fix idle - you are not playing Chance."
    end
    if not _o10210.AbilityReady(_o10210.HatFixAbility) then
      return "HatFix_Cooldown", "Holding Hat Fix - needs 3 charges on every ability."
    end
    local _o10631, _o10632 = NonomyLibrary:ReturnFeatures()["Chance_Reset_Threshold"]:GetValue(), _o10210.GetStatusLevel(_o10210.VulnerableStatus)
    if _o10632 < _o10631 then
      return "HatFix_Stacks", string.format("Holding Hat Fix - %d/%d Vulnerable stacks.", _o10632, _o10631)
    end
    return nil
  end
  function _o10210.ChanceWantsHatFix()
    return _o10210.GetHatFixBlockReason() == nil
  end
  _o10210.StaminaFields = {"MaxStamina", "StaminaGain"}
  _o10210.SprintSpeedMinimum = 1
  _o10210.SprintSpeedMaximum = 200
  function _o10210.ApplySprintSpeed(_o10633)
    local _o10634 = _o10210.GetSprinting()
    if not _o10634 then
      return false
    end
    local _o10635 = math.clamp(tonumber(_o10633) or 0, _o10210.SprintSpeedMinimum, _o10210.SprintSpeedMaximum)
    if _o10634.SprintSpeed ~= _o10635 then
      _o10634.SprintSpeed = _o10635
    end
    return true
  end
  function _o10210.RestoreDefaultSprintSpeed()
    local _o10636 = _o10210.GetSprinting()
    local _o10637 = _o10636 and _o10636.DefaultConfig
    if not (_o10637 and _o10637.SprintSpeed) then
      return false
    end
    _o10636.SprintSpeed = _o10637.SprintSpeed
    return true
  end
  function _o10210.ApplyCustomStamina(_o10638, _o10639)
    local _o10640 = _o10210.GetSprinting()
    if not _o10640 then
      return false
    end
    if _o10640.MaxStamina ~= _o10638 then
      _o10640.MaxStamina = _o10638
    end
    if _o10640.StaminaGain ~= _o10639 then
      _o10640.StaminaGain = _o10639
    end
    if _o10640.StaminaCap ~= nil then
      _o10640.StaminaCap = nil
    end
    if type(_o10640.Stamina) == "number" and _o10640.Stamina > _o10638 then
      _o10640.Stamina = _o10638
    end
    return true
  end
  function _o10210.ApplyInfiniteStamina()
    local _o10641 = _o10210.GetSprinting()
    if not _o10641 then
      return false
    end
    if not _o10641.StaminaLossDisabled then
      _o10641.StaminaLossDisabled = true
    end
    local _o10642 = _o10641.StaminaCap or _o10641.MaxStamina
    if type(_o10641.Stamina) == "number" and type(_o10642) == "number" and _o10641.Stamina < _o10642 then
      _o10641.Stamina = _o10642
    end
    return true
  end
  function _o10210.IsInfiniteStaminaActive()
    return _o10210.IsFeatureOn("Stamina_Edit") and _o10210.GetSelectedOption("Stamina_Mode") == "Infinite"
  end
  function _o10210.RestoreDefaultStamina()
    local _o10643 = _o10210.GetSprinting()
    local _o10644 = _o10643 and _o10643.DefaultConfig
    if not _o10644 then
      return false
    end
    for _o10645, _o10646 in ipairs(_o10210.StaminaFields) do
      if _o10644[_o10646] ~= nil then
        _o10643[_o10646] = _o10644[_o10646]
      end
    end
    if not _o10210.IsInfiniteStaminaActive() then
      _o10643.StaminaLossDisabled = _o10644.StaminaLossDisabled == true
    end
    _o10643.StaminaCap = nil
    if type(_o10643.Stamina) == "number" and type(_o10643.MaxStamina) == "number" and _o10643.Stamina > _o10643.MaxStamina then
      _o10643.Stamina = _o10643.MaxStamina
    end
    return true
  end
  function _o10210.RestoreStaminaDrain()
    local _o10647 = _o10210.GetSprinting()
    local _o10648 = _o10647 and _o10647.DefaultConfig
    if not _o10648 then
      return false
    end
    _o10647.StaminaLossDisabled = _o10648.StaminaLossDisabled == true
    return true
  end
  _o10210.SubspacedStatus = "Subspaced"
  _o10210.MuteThemesAttribute = "MuteChaseThemes"
  _o10210.OriginalEnabledAttribute = "originalVal"
  _o10210.SubspaceEffectNames = {["SubspaceVFXBlur"] = true, ["SubspaceVFXColorCorrection"] = true}
  function _o10210.CancelSubspace()
    local _o10649 = false
    for _o10650, _o10651 in ipairs(Services.Lighting:GetChildren()) do
      if _o10210.SubspaceEffectNames[_o10651.Name] then
        _o10651:Destroy()
        _o10649 = true
      elseif _o10651:GetAttribute(_o10210.OriginalEnabledAttribute) ~= nil then
        _o10651.Enabled = _o10651:GetAttribute(_o10210.OriginalEnabledAttribute)
        _o10651:SetAttribute(_o10210.OriginalEnabledAttribute, nil)
        _o10649 = true
      end
    end
    local _o10652, _o10653 = _o10210.GetStatuses(), Utility:GetPlayer()
    local _o10654 = _o10652 and _o10652.CurrentStatuses and _o10652.CurrentStatuses[_o10653]
    local _o10655 = _o10654 and _o10654[_o10210.SubspacedStatus]
    if _o10655 and _o10655.__highlights then
      for _o10656, _o10657 in pairs(_o10655.__highlights) do
        if _o10656 and _o10656.Parent then
          _o10656.FillTransparency = _o10657.Fill
          _o10656.OutlineTransparency = _o10657.Outline
        end
      end
    end
    if _o10655 and _o10655.__connections then
      for _o10658, _o10659 in pairs(_o10655.__connections) do
        pcall(function()
          _o10659:Disconnect()
        end)
      end
    end
    local _o10660 = Utility:GetCharacter()
    if _o10660 and _o10660:GetAttribute(_o10210.MuteThemesAttribute) then
      _o10660:SetAttribute(_o10210.MuteThemesAttribute, false)
      _o10649 = true
    end
    return _o10649
  end
  _o10210.SkateAbility = "Sk8"
  _o10210.SkateAnimationKey = "Sk8Skating"
  _o10210.TrickKey = Enum.KeyCode.Space
  _o10210.TrickCooldown = 1
  _o10210.TrickPollInterval = 0.050000000000000003
  _o10210.TrickRefire = 0.20000000000000001
  _o10210.BatteryAttribute = "BatteryPercent"
  _o10210.HelplessStatus = "Helpless"
  function _o10210.IsSurvivorAnimationPlaying(_o10661)
    local _o10662 = _o10210.GetSurvivorConfig()
    local _o10663 = _o10662 and _o10662.Animations and _o10662.Animations[_o10661]
    if not _o10663 then
      return false
    end
    local _o10664 = Utility:GetCharacter()
    local _o10665 = _o10664 and _o10664:FindFirstChildOfClass("Humanoid")
    local _o10666 = _o10665 and _o10665:FindFirstChildOfClass("Animator")
    if not _o10666 then
      return false
    end
    for _o10667, _o10668 in ipairs(_o10666:GetPlayingAnimationTracks()) do
      if _o10668.Animation and _o10668.Animation.AnimationId == _o10663 then
        return true
      end
    end
    return false
  end
  function _o10210.GetBatteryPercent()
    local _o10669 = Utility:GetCharacter()
    local _o10670 = _o10669 and _o10669:GetAttribute(_o10210.BatteryAttribute)
    return tonumber(_o10670) or 0
  end
  _o10210.TrickColourTolerance = 0.080000000000000002
  _o10210.SkateHighlightKey = "Sk8Highlight"
  _o10210.TrickReadyKey = "TrickReady"
  _o10210.QuietTrickReasons = {["Trick_NotReady"] = true, ["Trick_NotSkating"] = true, ["Trick_Helpless"] = true}
  function _o10210.GetSkateHighlight()
    local _o10671 = _o10210.GetLocalActor()
    local _o10672 = _o10671 and _o10671.Instances
    return _o10672 and _o10672[_o10210.SkateHighlightKey] or nil
  end
  function _o10210.IsTrickReady()
    local _o10673 = _o10210.GetLocalActor()
    if not _o10673 then
      return false
    end
    local _o10674 = _o10210.GetSkateHighlight()
    if not (_o10674 and _o10674.Parent and _o10674.Adornee) then
      return false
    end
    if _o10673.Cache and _o10673.Cache.VFXHighlight then
      return false
    end
    local _o10675 = _o10210.GetSurvivorConfig() or _o10673.Config
    local _o10676 = _o10675 and _o10675.Sk8TrickHighlightData
    local _o10677 = _o10676 and _o10676[_o10210.TrickReadyKey]
    if not (_o10677 and _o10677.FillColor) then
      return _o10674.Adornee ~= nil
    end
    local _o10678, _o10679, _o10680 = _o10674.FillColor, _o10677.FillColor, _o10210.TrickColourTolerance
    return math.abs(_o10678.R - _o10679.R) <= _o10680 and math.abs(_o10678.G - _o10679.G) <= _o10680 and math.abs(_o10678.B - _o10679.B) <= _o10680
  end
  function _o10210.GetTrickBlockReason()
    if _o10210.GetLocalRole() ~= "Survivor" then
      return "Trick_Role", "Auto Trick idle - you are not a Survivor."
    end
    if not _o10210.HasAbility(_o10210.SkateAbility) then
      return "Trick_Actor", "Auto Trick idle - you are not playing Veeronica."
    end
    local _o10681, _o10682 = NonomyLibrary:ReturnFeatures()["Veeronica_Battery_Target"]:GetValue(), _o10210.GetBatteryPercent()
    if _o10682 >= _o10681 then
      return "Trick_Battery", string.format("Auto Trick done - battery at %d%%.", math.floor(_o10682))
    end
    if not _o10210.GetSkateHighlight() then
      return "Trick_NotSkating", "Auto Trick idle - get on the skateboard first."
    end
    if _o10210.GetStatusLevel(_o10210.HelplessStatus) > 0 then
      return "Trick_Helpless", "Holding Trick - you are Helpless."
    end
    if not _o10210.IsTrickReady() then
      return "Trick_NotReady", "Holding Trick - waiting for the glow."
    end
    return nil
  end
  function _o10210.GetCoinFlipBlockReason()
    if not _o10210.HasAbility(_o10210.CoinFlipAbility) then
      return "CoinFlip_Actor", "Auto Coin Flip idle - you are not playing Chance."
    end
    if not _o10210.AbilityReady(_o10210.CoinFlipAbility) then
      return "CoinFlip_Cooldown", "Holding Coin Flip - ability on cooldown."
    end
    if _o10210.GetHighestCharges() >= _o10210.MaxAbilityCharges then
      return "CoinFlip_Capped", "Holding Coin Flip - charges are already maxed at 3."
    end
    return nil
  end
  function _o10210.GetStatuses()
    if _o10210.StatusesModule then
      return _o10210.StatusesModule
    end
    local _o10683, _o10684 = pcall(function()
      return require(Services.ReplicatedStorage.Modules.Gameplay.Statuses)
    end)
    _o10210.StatusesModule = _o10683 and _o10684 or nil
    return _o10210.StatusesModule
  end
  function _o10210.GetStatusLevel(_o10685)
    local _o10686, _o10687 = _o10210.GetStatuses(), Utility:GetPlayer()
    if not (_o10686 and _o10687 and _o10686.CurrentStatuses) then
      return 0
    end
    local _o10688 = _o10686.CurrentStatuses[_o10687]
    local _o10689 = _o10688 and _o10688[_o10685]
    return _o10689 and tonumber(_o10689.Level) or 0
  end
  _o10210.SpikeModelName = "Spike"
  _o10210.SpikePassGroup = "None"
  function _o10210.SetModelCollisionGroup(_o10690, _o10691, _o10692)
    local _o10693 = 0
    _o10210.Walk(_o10690, function(_o10694)
      if _o10694:IsA("BasePart") then
        if _o10692 and _o10692[_o10694] == nil then
          _o10692[_o10694] = _o10694.CollisionGroup
        end
        _o10694.CollisionGroup = _o10691
        _o10693 = _o10693 + 1
      end
    end)
    return _o10693
  end
  _o10210.BarrierPassGroup = "Players"
  function _o10210.SetCharacterCollisionGroup(_o10695, _o10696)
    local _o10697 = Utility:GetPlayer() and Utility:GetPlayer().Character
    if not _o10697 then
      return false
    end
    _o10210.Walk(_o10697, function(_o10698)
      if _o10698:IsA("BasePart") then
        if _o10696 and _o10696[_o10698] == nil then
          _o10696[_o10698] = _o10698.CollisionGroup
        end
        _o10698.CollisionGroup = _o10695
      end
    end)
    return true
  end
  function _o10210.RestoreCharacterCollisionGroups(_o10699)
    for _o10700, _o10701 in pairs(_o10699 or {}) do
      if typeof(_o10700) == "Instance" and _o10700.Parent then
        pcall(function()
          _o10700.CollisionGroup = _o10701
        end)
      end
      _o10699[_o10700] = nil
    end
    return true
  end
  _o10210.KillerBarrierFolders = {"KillerDoors", "KillerOnly"}
  function _o10210.GetMapBoundaries()
    local _o10702 = _o10210.GetScanRoot()
    return _o10702 and _o10702:FindFirstChild("MapBoundaries") or nil
  end
  function _o10210.HideEffectInstance(_o10703, _o10704, _o10705)
    local _o10706, _o10707
    if _o10704:IsA("BasePart") then
      _o10706, _o10707 = "Transparency", 1
      _o10210.ApplyOverride(_o10703 .. "Parts", {_o10704}, _o10706, _o10707)
    elseif _o10704:IsA("Decal") or _o10704:IsA("Texture") then
      _o10706, _o10707 = "Transparency", 1
      _o10210.ApplyOverride(_o10703 .. "Decals", {_o10704}, _o10706, _o10707)
    elseif _o10704:IsA("ParticleEmitter") or _o10704:IsA("Trail") or _o10704:IsA("Beam") or _o10704:IsA("Smoke") or _o10704:IsA("Fire") then
      _o10706, _o10707 = "Enabled", false
      _o10210.ApplyOverride(_o10703 .. "Effects", {_o10704}, _o10706, _o10707)
    end
    if not (_o10706 and _o10705) or _o10705[_o10704] then
      return
    end
    _o10705[_o10704] = _o10704:GetPropertyChangedSignal(_o10706):Connect(function()
      if _o10704[_o10706] ~= _o10707 then
        _o10704[_o10706] = _o10707
      end
    end)
  end
  function _o10210.NameMatches(_o10708, _o10709)
    local _o10710 = string.lower(_o10708.Name)
    for _o10711, _o10712 in ipairs(_o10709) do
      if string.find(_o10710, _o10712, 1, true) then
        return true
      end
    end
    return false
  end
  function _o10210.HasAncestorMatching(_o10713, _o10714)
    local _o10715 = _o10713.Parent
    while _o10715 and _o10715 ~= Services.Workspace do
      if _o10210.NameMatches(_o10715, _o10714) then
        return true
      end
      _o10715 = _o10715.Parent
    end
    return false
  end
  function _o10210.FindMatching(_o10716, _o10717, _o10718)
    local _o10719 = {}
    for _o10720, _o10721 in ipairs(_o10210.GetMapDescendants()) do
      _o10210.ScanYield(_o10720)
      if not _o10717 or _o10721:IsA(_o10717) then
        local _o10722 = _o10716 == nil or _o10210.NameMatches(_o10721, _o10716)
        if _o10722 and (not _o10718 or _o10210.HasAncestorMatching(_o10721, _o10718)) then
          table.insert(_o10719, _o10721)
        end
      end
    end
    return _o10719
  end
  function _o10210.StoreOriginal(_o10723, _o10724, _o10725)
    local _o10726 = _o10210.OverrideStore[_o10723]
    if not _o10726 then
      _o10726 = {}
      _o10210.OverrideStore[_o10723] = _o10726
    end
    for _o10727, _o10728 in ipairs(_o10724) do
      if _o10726[_o10728] == nil then
        local _o10729, _o10730 = pcall(function()
          return _o10728[_o10725]
        end)
        if _o10729 then
          _o10726[_o10728] = _o10730
        end
      end
    end
    return _o10726
  end
  function _o10210.ApplyOverride(_o10731, _o10732, _o10733, _o10734)
    _o10210.StoreOriginal(_o10731, _o10732, _o10733)
    for _o10735, _o10736 in ipairs(_o10732) do
      pcall(function()
        _o10736[_o10733] = _o10734
      end)
    end
  end
  function _o10210.RestoreOverride(_o10737, _o10738)
    local _o10739 = _o10210.OverrideStore[_o10737]
    if not _o10739 then
      return
    end
    for _o10740, _o10741 in pairs(_o10739) do
      if _o10740.Parent then
        pcall(function()
          _o10740[_o10738] = _o10741
        end)
      end
    end
    _o10210.OverrideStore[_o10737] = nil
  end
  _o10210.QTEPollInterval = 0.050000000000000003
  _o10210.QTEHoldTime = 0.029999999999999999
  _o10210.QTEKeyCodes = {Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D, Enum.KeyCode.DPadUp, Enum.KeyCode.DPadDown, Enum.KeyCode.DPadLeft, Enum.KeyCode.DPadRight}
  _o10210.QTEDPadImages = {[Enum.KeyCode.DPadLeft] = "rbxasset://textures/ui/Controls/DefaultController/DPadLeft@3x.png", [Enum.KeyCode.DPadUp] = "rbxasset://textures/ui/Controls/DefaultController/DPadUp@3x.png", [Enum.KeyCode.DPadDown] = "rbxasset://textures/ui/Controls/DefaultController/DPadDown@3x.png", [Enum.KeyCode.DPadRight] = "rbxasset://textures/ui/Controls/DefaultController/DPadRight@3x.png"}
  function _o10210.GetQTEFrame()
    local _o10742 = Utility:GetPlayer()
    local _o10743 = _o10742 and _o10742:FindFirstChildOfClass("PlayerGui")
    local _o10744 = _o10743 and _o10743:FindFirstChild("TemporaryUI")
    if not _o10744 then
      return nil
    end
    return _o10744:FindFirstChild("QTE")
  end
  function _o10210.GetQTEPrompt()
    local _o10745 = _o10210.GetQTEFrame()
    if not _o10745 then
      return nil
    end
    local _o10746, _o10747
    for _o10748, _o10749 in ipairs(_o10745:GetChildren()) do
      if _o10749:IsA("ImageButton") and _o10749.Visible and _o10749.Name == "PC" then
        local _o10750 = _o10749.Position.X.Scale
        if not _o10747 or _o10750 < _o10747 then
          _o10746 = _o10749
          _o10747 = _o10750
        end
      end
    end
    return _o10746
  end
  function _o10210.GetQTEKeyCode(_o10751)
    if not _o10751 then
      return nil
    end
    local _o10752 = _o10751:FindFirstChild("TextLabel")
    local _o10753 = _o10752 and _o10752.Text
    if _o10753 and _o10753 ~= "" then
      for _o10754, _o10755 in ipairs(_o10210.QTEKeyCodes) do
        if Services.UserInputService:GetStringForKeyCode(_o10755) == _o10753 then
          return _o10755
        end
      end
    end
    for _o10756, _o10757 in pairs(_o10210.QTEDPadImages) do
      if _o10751.Image == _o10757 then
        return _o10756
      end
    end
    return nil
  end
  function _o10210.SendKey(_o10758, _o10759)
    if not VirtualInputMachine then
      return false
    end
    pcall(function()
      VirtualInputMachine:SendKeyEvent(true, _o10758, false, game)
      task.wait(_o10759 or 0.029999999999999999)
      VirtualInputMachine:SendKeyEvent(false, _o10758, false, game)
    end)
    return true
  end
  function _o10210.GetQTEMobileButton()
    local _o10760 = _o10210.GetQTEFrame()
    if not _o10760 then
      return nil
    end
    return _o10760:FindFirstChild("ActiveButton")
  end
  function _o10210.PressMobileButton(_o10761)
    if not _o10761 or not _o10761.Parent then
      return false
    end
    if type(firesignal) ~= "function" then
      return false
    end
    pcall(function()
      firesignal(_o10761.MouseButton1Down)
    end)
    return true
  end
  _o10210.GeneratorMaxProgress = 100
  _o10210.GeneratorPowerGain = 26
  function _o10210.GetGeneratorProgress(_o10762)
    local _o10763 = _o10762 and _o10762:FindFirstChild("Progress")
    if not _o10763 or not _o10763:IsA("ValueBase") then
      return 0
    end
    return tonumber(_o10763.Value) or 0
  end
  function _o10210.GetGeneratorSegments(_o10764)
    local _o10765 = _o10764 and _o10764:GetAttribute("PowerGain")
    if type(_o10765) ~= "number" or _o10765 <= 0 then
      _o10765 = _o10210.GeneratorPowerGain
    end
    local _o10766, _o10767 = math.ceil(_o10210.GeneratorMaxProgress / _o10765), _o10210.GetGeneratorProgress(_o10764)
    if _o10767 >= _o10210.GeneratorMaxProgress then
      return _o10766, _o10766
    end
    return math.clamp(math.floor(_o10767 / _o10765), 0, _o10766), _o10766
  end
  _o10210.GeneratorLabelCache = {}
  function _o10210.GetGeneratorLabel(_o10768)
    local _o10769, _o10770 = _o10210.GetGeneratorSegments(_o10768)
    local _o10771 = _o10210.GeneratorLabelCache[_o10768]
    if _o10771 and _o10771.Segments == _o10769 then
      return _o10771.Text
    end
    local _o10772 = ("Generator [%d/%d]"):format(_o10769, _o10770)
    _o10210.GeneratorLabelCache[_o10768] = {Segments = _o10769, Text = _o10772}
    return _o10772
  end
  function _o10210.GetGeneratorColor(_o10773)
    local _o10774, _o10775, _o10776 = NonomyLibrary:ReturnFeatures(), _o10210.GetGeneratorSegments(_o10773)
    local _o10777 = _o10774[_o10775 >= _o10776 and "Completed_Generator_Color" or "Generator_ESP_Color"]
    return _o10777 and _o10777.Color or Color3.fromRGB(124, 233, 255)
  end
  function _o10210.GetGeneratorPosition(_o10778)
    local _o10779 = _o10210.GetGeneratorPart(_o10778)
    return _o10779 and _o10779.Position or nil
  end
  _o10210.ToggleFeatureKeys = {"Auto_Play_Survivor", "Auto_Generators", "Generators_ESP", "Auto_Pickup", "Auto_Disarm", "Walk_Through_Killer_Walls", "Bypass_Spike_Walls", "Disable_Glitch_Overlay", "Killer_Ability_Callout", "Disable_Vision_Effects", "Killer_Distance_HUD", "Auto_Pray", "Auto_Slash", "Preview_Ranges", "Enable_Jumping", "Anti_Slowness", "Use_Sprint_Speed", "Stamina_Edit", "Noxferatu_Auto_Reel", "Aim_Infernal_Cry", "Aim_Mass_Infection", "Aim_Entanglement", "Aim_Nova", "Aim_Bloodhook", "Aim_Hunters_Feast", "Auto_Backstab", "Guest1337_Auto_Block", "Auto_Escape_Bloodhook", "Chance_Auto_Shoot", "Chance_Coin_Flip", "Chance_Reroll", "Chance_Hat_Fix", "Veeronica_Auto_Trick", "Projectile_Threat_Warning", "Suppress_Subspace"}
  function _o10210.ResetAllFeatures()
    local _o10780 = NonomyLibrary:ReturnFeatures()
    for _o10781, _o10782 in ipairs(_o10210.ToggleFeatureKeys) do
      local _o10783 = _o10780[_o10782]
      if _o10783 and _o10783.State and _o10783.Toggle then
        pcall(function()
          _o10783:Toggle()
        end)
      end
    end
  end
  function _o10210.BuildGeneratorPerception(_o10784)
    local _o10785 = NonomyLibrary:ReturnFeatures()
    local _o10786 = _o10785["Generator_Exterior_Options"]:GetOptions()
    return PerceptionLibrary.AddEntityFolder(_o10784, "Generators", {Independent = true, ShowName = true, ShowDistance = true, ShowBoxes = _o10786.Boxes or false, ShowChams = _o10786.Chams or false, DefaultESPColor = _o10785["Generator_ESP_Color"].Color}, {ConfirmTarget = function(_o10787)
      if not (_o10787:IsA("Model") and _o10787.Name == "Generator") then
        return false
      end
      local _o10788 = _o10787:FindFirstChild("Progress")
      return _o10788 ~= nil and _o10788:IsA("ValueBase") and _o10787:FindFirstChild("Remotes") ~= nil
    end, GetName = function(_o10789)
        return _o10210.GetGeneratorLabel(_o10789)
      end, GetEntityColor = function(_o10790)
          return _o10210.GetGeneratorColor(_o10790)
        end, GetPosition = function(_o10791)
            return _o10210.GetGeneratorPosition(_o10791)
          end})
  end
  _o10210.HighPointMinimumFootprint = 6
  _o10210.HighPointUprightDot = 0.90000000000000002
  _o10210.HighPointStandOffset = 3.5
  _o10210.HighPointMaximumDrop = 400
  _o10210.HighPointApproachPause = 0.34999999999999998
  _o10210.HighPointHoldTolerance = 60
  _o10210.FleeDistance = 30
  function _o10210.GetGroundBelowPart(_o10792)
    local _o10793 = RaycastParams.new()
    _o10793.FilterType = Enum.RaycastFilterType.Exclude
    _o10793.FilterDescendantsInstances = {Utility:GetCharacter(), _o10792}
    local _o10794 = Vector3.new(_o10792.Position.X, _o10792.Position.Y - _o10792.Size.Y / 2 - 0.5, _o10792.Position.Z)
    local _o10795 = Services.Workspace:Raycast(_o10794, Vector3.new(0, -_o10210.HighPointMaximumDrop, 0), _o10793)
    return _o10795 and _o10795.Position.Y or nil
  end
  function _o10210.GetHighestStandablePart()
    local _o10796 = _o10210.GetScanRoot()
    if not _o10796 then
      return nil
    end
    local _o10797 = {}
    _o10210.Walk(_o10796, function(_o10798)
      if not _o10798:IsA("BasePart") then
        return
      end
      if not _o10798.CanCollide then
        return
      end
      if _o10798.Transparency >= 1 then
        return
      end
      if math.abs(_o10798.CFrame.UpVector.Y) < _o10210.HighPointUprightDot then
        return
      end
      if math.min(_o10798.Size.X, _o10798.Size.Z) < _o10210.HighPointMinimumFootprint then
        return
      end
      table.insert(_o10797, _o10798)
    end)
    table.sort(_o10797, function(_o10799, _o10800)
      return _o10799.Position.Y + _o10799.Size.Y / 2 > _o10800.Position.Y + _o10800.Size.Y / 2
    end)
    for _o10801, _o10802 in ipairs(_o10797) do
      local _o10803 = _o10210.GetGroundBelowPart(_o10802)
      if _o10803 then
        return _o10802, _o10802.Position.Y + _o10802.Size.Y / 2, _o10803
      end
    end
    return nil
  end
  function _o10210.GetGeneratorFarthestFrom(_o10804)
    local _o10805, _o10806
    for _o10807, _o10808 in ipairs(_o10210.GetRoundGenerators()) do
      local _o10809 = _o10210.GetGeneratorPart(_o10808)
      if _o10809 then
        local _o10810 = (_o10809.Position - _o10804).Magnitude
        if not _o10806 or _o10810 > _o10806 then
          _o10805 = _o10808
          _o10806 = _o10810
        end
      end
    end
    return _o10805, _o10806
  end
  _o10210.ClearanceSize = Vector3.new(3, 4, 3)
  _o10210.ClearanceStep = 2
  _o10210.ClearanceAttempts = 12
  function _o10210.IsPositionClear(_o10811)
    local _o10812, _o10813 = {Utility:GetCharacter()}, Services.Workspace:FindFirstChild("Hitboxes")
    if _o10813 then
      table.insert(_o10812, _o10813)
    end
    local _o10814 = OverlapParams.new()
    _o10814.FilterType = Enum.RaycastFilterType.Exclude
    _o10814.FilterDescendantsInstances = _o10812
    local _o10815 = Services.Workspace:GetPartBoundsInBox(CFrame.new(_o10811), _o10210.ClearanceSize, _o10814)
    for _o10816, _o10817 in ipairs(_o10815) do
      if _o10817.CanCollide then
        return false
      end
    end
    return true
  end
  function _o10210.FindClearPosition(_o10818)
    if _o10210.IsPositionClear(_o10818) then
      return _o10818
    end
    for _o10819 = 1, _o10210.ClearanceAttempts do
      local _o10820 = _o10818 + Vector3.new(0, _o10819 * _o10210.ClearanceStep, 0)
      if _o10210.IsPositionClear(_o10820) then
        return _o10820
      end
    end
    return nil
  end
  function _o10210.TeleportSafely(_o10821, _o10822)
    local _o10823 = Utility:GetHumanoidRootPart()
    if not _o10823 then
      return false
    end
    local _o10824 = _o10210.FindClearPosition(_o10821)
    if not _o10824 then
      return false
    end
    _o10823.CFrame = _o10822 and CFrame.new(_o10824, Vector3.new(_o10822.X, _o10824.Y, _o10822.Z)) or CFrame.new(_o10824)
    return true
  end
  function _o10210.TeleportToHighestPoint()
    local _o10825, _o10826 = _o10210.GetHighestStandablePart()
    if not (_o10825 and _o10826) then
      return false
    end
    return _o10210.TeleportSafely(Vector3.new(_o10825.Position.X, _o10826 + _o10210.HighPointStandOffset, _o10825.Position.Z))
  end
  function _o10210.IsFeatureOn(_o10827)
    local _o10828 = NonomyLibrary:ReturnFeatures()[_o10827]
    return _o10828 ~= nil and _o10828.State
  end
  function _o10210.IsWithinRange(_o10829, _o10830)
    local _o10831, _o10832 = Utility:GetHumanoidRootPart(), _o10829 and _o10829:FindFirstChild("HumanoidRootPart")
    if not (_o10831 and _o10832) then
      return false
    end
    return (_o10832.Position - _o10831.Position).Magnitude <= _o10830
  end
  function _o10210.FindNearestKillerWithin(_o10833, _o10834)
    local _o10835, _o10836 = Utility:GetPlayer(), Utility:GetHumanoidRootPart()
    if not (_o10836 and _o10835) then
      return nil
    end
    if not _o10210.IsCharacterAlive(_o10835.Character) then
      return nil
    end
    local _o10837, _o10838
    for _o10839, _o10840 in ipairs(_o10210.GetKillerCharacters()) do
      local _o10841 = _o10840:FindFirstChild("HumanoidRootPart")
      local _o10842 = _o10841 and (_o10841.Position - _o10836.Position).Magnitude
      if _o10842 and _o10842 <= _o10833 and _o10210.IsCharacterAlive(_o10840) and (not _o10834 or _o10210.IsBehind(_o10840)) and (not _o10838 or _o10842 < _o10838) then
        _o10837 = _o10840
        _o10838 = _o10842
      end
    end
    return _o10837
  end
  function _o10210.HookOneKiller(_o10843, _o10844, _o10845)
    local _o10846 = _o10844:FindFirstChildOfClass("Humanoid")
    local _o10847 = _o10846 and _o10846:FindFirstChildOfClass("Animator")
    if not _o10847 or _o10843[_o10844] then
      return
    end
    _o10843[_o10844] = _o10847.AnimationPlayed:Connect(function(_o10848)
      _o10845(_o10844, _o10848)
    end)
  end
  function _o10210.HookKillerAnimations(_o10849, _o10850)
    local _o10851 = Services.Workspace:FindFirstChild("Players")
    if _o10851 and not _o10849.PlayersChildAddedConnection then
      _o10849.PlayersChildAddedConnection = _o10851.ChildAdded:Connect(function(_o10852)
        if _o10852.Name == "Killers" then
          _o10210.HookKillerAnimations(_o10849, _o10850)
        end
      end)
    end
    local _o10853 = _o10851 and _o10851:FindFirstChild("Killers")
    if not _o10853 then
      return false
    end
    for _o10854, _o10855 in ipairs(_o10853:GetChildren()) do
      _o10210.HookOneKiller(_o10849, _o10855, _o10850)
    end
    if _o10849.KillerAddedConnection then
      _o10849.KillerAddedConnection:Disconnect()
    end
    _o10849.KillerAddedConnection = _o10853.ChildAdded:Connect(function(_o10856)
      _o10856:WaitForChild("Humanoid", 10)
      _o10210.HookOneKiller(_o10849, _o10856, _o10850)
    end)
    _o10849.KillerRemovedConnection = _o10853.ChildRemoved:Connect(function(_o10857)
      if _o10849[_o10857] then
        _o10849[_o10857]:Disconnect()
        _o10849[_o10857] = nil
      end
    end)
    return true
  end
  function _o10210.HookOneCharacter(_o10858, _o10859, _o10860)
    local _o10861 = _o10859:FindFirstChildOfClass("Humanoid")
    local _o10862 = _o10861 and _o10861:FindFirstChildOfClass("Animator")
    if not _o10862 or _o10858[_o10859] then
      return
    end
    _o10858[_o10859] = _o10862.AnimationPlayed:Connect(function(_o10863)
      _o10860(_o10863)
    end)
  end
  function _o10210.HookOwnAnimations(_o10864, _o10865)
    local _o10866 = Utility:GetPlayer()
    if not _o10866 then
      return false
    end
    if _o10866.Character then
      _o10210.HookOneCharacter(_o10864, _o10866.Character, _o10865)
    end
    _o10864.CharacterAddedConnection = _o10866.CharacterAdded:Connect(function(_o10867)
      _o10867:WaitForChild("Humanoid", 10)
      _o10210.HookOneCharacter(_o10864, _o10867, _o10865)
    end)
    return true
  end
  function _o10210.PinProperty(_o10868, _o10869, _o10870, _o10871)
    if _o10868[_o10869] then
      return
    end
    _o10869[_o10870] = _o10871
    _o10868[_o10869] = _o10869:GetPropertyChangedSignal(_o10870):Connect(function()
      if _o10869[_o10870] ~= _o10871 then
        _o10869[_o10870] = _o10871
      end
    end)
  end
  function _o10210.ReleaseStore(_o10872, _o10873, _o10874)
    for _o10875, _o10876 in pairs(_o10872 or {}) do
      if typeof(_o10876) == "RBXScriptConnection" then
        _o10876:Disconnect()
      end
      if _o10873 and typeof(_o10875) == "Instance" and _o10875.Parent then
        pcall(function()
          _o10875[_o10873] = _o10874
        end)
      end
      _o10872[_o10875] = nil
    end
  end
  function _o10210.PinSlownessValue(_o10877, _o10878)
    _o10210.ClearSlowness(_o10878)
    if _o10877[_o10878] then
      return
    end
    _o10877[_o10878] = _o10878:GetPropertyChangedSignal("Value"):Connect(function()
      _o10210.ClearSlowness(_o10878)
    end)
  end
  function _o10210.AnyAimSkillEnabled()
    for _o10879, _o10880 in ipairs(_o10210.AimSkills) do
      if _o10210.IsFeatureOn(_o10880.Key) then
        return true
      end
    end
    return false
  end
  function _o10210.GetCastingAimSkill(_o10881)
    for _o10882, _o10883 in ipairs(_o10210.GetSkillsForKiller(_o10210.IsFeatureOn)) do
      if not _o10883.Mouse and _o10210.GetSkillAnimationId(_o10883) == _o10881 then
        return _o10883
      end
    end
    return nil
  end
  function _o10210.GetBlockDelay(_o10884)
    local _o10885, _o10886 = _o10210.GetKillerAttackWindup(_o10884), NonomyLibrary:ReturnFeatures()["Auto_Block_Lead"]:GetValue() / 1000
    return math.max(_o10885 - _o10886 - _o10210.GetPingSeconds(), 0)
  end
  return _o10210
end
_o9861["Games/Forsaken/Loader.lua"] = function(...)
  return function(_o10887)
    local _o10888 = {MainTabGroup = _o10887:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o10887:TabGroup({Name = "Player"}), ThirdTabGroup = _o10887:TabGroup({Name = "Universal"}), FourthTabGroup = _o10887:TabGroup({Name = "Utilities"}), FifthTabGroup = _o10887:TabGroup({Name = "Settings"})}
    local _o10889 = {AutoPlay = _o10888.MainTabGroup:Tab({Name = "Auto Play", Image = "rbxassetid://10709782230"}), Modifications = _o10888.MainTabGroup:Tab({Name = "Modifications", Image = "rbxassetid://125513802488277"}), Abilities = _o10888.SecondaryTabGroup:Tab({Name = "Abilities", Image = "rbxassetid://84555668421757"}), Player = _o10888.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Universal = _o10888.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o10888.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o10888.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Teleport = _o10888.ThirdTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o10888.ThirdTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), GameSettings = _o10888.ThirdTabGroup:Tab({Name = "GameSettings", Image = "rbxassetid://10734950309"}), Server = _o10888.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o10888.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o10888.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o10888.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o10890 = {["Automation"] = _o10889.AutoPlay:Section({Side = "Left"}), ["Auto Play"] = _o10889.AutoPlay:Section({Side = "Right"}), ["Automation Settings"] = _o10889.AutoPlay:Section({Side = "Right"}), ["Hunter Modifications"] = _o10889.Modifications:Section({Side = "Left"}), ["Movement Modifications"] = _o10889.Modifications:Section({Side = "Right"}), ["Survivors Automation"] = _o10889.Abilities:Section({Side = "Right"}), ["Hunters Automation"] = _o10889.Abilities:Section({Side = "Left"}), ["Client Movement"] = _o10889.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o10889.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o10889.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Universal Aimbot"] = _o10889.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Triggerbot"] = _o10889.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Flickbot"] = _o10889.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Aim Assist"] = _o10889.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Crosshairs"] = _o10889.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o10889.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o10889.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o10889.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o10889.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o10889.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o10889.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o10889.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o10889.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o10889.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o10889.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Teleports"] = _o10889.Teleport:Section({Side = "Left", DisplayTitle = "Player Teleports", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o10889.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Other Perception"] = _o10889.Visuals:Section({Side = "Left"}), ["Extrasensory Perception"] = _o10889.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o10889.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o10889.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o10889.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["GameSettings"] = _o10889.GameSettings:Section({Side = "Left"}), ["Session"] = _o10889.Server:Section({Side = "Left"}), ["Server Information"] = _o10889.Server:Section({Side = "Left"}), ["Player Information"] = _o10889.Server:Section({Side = "Left"}), ["Staff Watch"] = _o10889.Server:Section({Side = "Right"}), ["Server Logs"] = _o10889.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o10889.Server:Section({Side = "Right"}), ["Developer Mode"] = _o10889.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o10889.Debug:Section({Side = "Right"}), ["Log Reports"] = _o10889.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o10889.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o10889.Settings:Section({Side = "Right"})}
    return {TabGroups = _o10888, AvailableTabs = _o10889, Sections = _o10890}
  end
end
_o9861["Games/Forsaken/Pre.lua"] = function(...)
  getgenv().ForsakenLibrary = require("Games/Forsaken/Library/ForsakenLibrary.lua")
end
if type(_o9859) == "function" then
  _o9859(_o9861, _o9860, _o9862, _o9863)
end
return true
