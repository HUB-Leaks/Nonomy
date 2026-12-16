local _o7813 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o7814 = {}
local _o7815 = {}
local _o7816 = {["Games/The Strongest Battlegrounds/Features/Auto Frozen Soul.lua"] = "Auto Frozen Soul", ["Games/The Strongest Battlegrounds/Features/Auto Kill.lua"] = "Auto Kill", ["Games/The Strongest Battlegrounds/Features/Auto Parry.lua"] = "Auto Parry", ["Games/The Strongest Battlegrounds/Features/Damage Indicators.lua"] = "Damage Indicators", ["Games/The Strongest Battlegrounds/Features/Lock On.lua"] = "Lock On", ["Games/The Strongest Battlegrounds/Features/Quality Of Life.lua"] = "Quality Of Life"}
local _o7817 = {["Games/The Strongest Battlegrounds/Features/Auto Frozen Soul.lua"] = {}, ["Games/The Strongest Battlegrounds/Features/Auto Kill.lua"] = {}, ["Games/The Strongest Battlegrounds/Features/Auto Parry.lua"] = {}, ["Games/The Strongest Battlegrounds/Features/Damage Indicators.lua"] = {}, ["Games/The Strongest Battlegrounds/Features/Lock On.lua"] = {}, ["Games/The Strongest Battlegrounds/Features/Quality Of Life.lua"] = {}}
_o7815["Games/The Strongest Battlegrounds/Features/Auto Frozen Soul.lua"] = function(...)
  local _o7818 = "Auto Frozen Soul"
  Sections[_o7818]:Toggle({Name = "Frozen Soul Notifier", KeybindEnabled = true, Default = false, Callback = function(_o7819)
    if not _o7819 then
      Utility:KillMaidInstance("SoulSpawnNotifer")
      return
    end
    local _o7820 = Services.Workspace.Thrown
    Maid.SoulSpawnNotifer = _o7820.ChildAdded:Connect(function(_o7821)
      if _o7821.Name == "Frozen Lock" then
        NonomyLibrary:Notify({Title = getgenv().NonomyLibrary.Settings.Title, Description = "Frozen Soul has Spawned!"})
      end
    end)
    if _o7820:FindFirstChild("Frozen Lock") then
      NonomyLibrary:Notify({Title = getgenv().NonomyLibrary.Settings.Title, Description = "Frozen Soul has Spawned!"})
    end
  end}, "WriteHere")
  Sections[_o7818]:Toggle({Name = "Create Waymarker", KeybindEnabled = true, Default = false, Callback = function(_o7822)
  end}, "WriteHere")
  Sections[_o7818]:Divider()
  Sections[_o7818]:Toggle({Name = "Auto Claim Frozen Soul", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o7823)
  end}, "WriteHere")
  Sections[_o7818]:Button({Name = "Claim Frozen Soul", KeybindEnabled = true, PremiumFeature = true, Callback = function()
  end}, "Load_Build")
  Sections[_o7818]:Divider()
  Sections[_o7818]:Button({Name = "Teleport to Frozen Soul", KeybindEnabled = true, Callback = function()
    if not Utility:GetCharacter() then
      return
    end
    local _o7824 = Services.Workspace.Thrown
    if not _o7824:FindFirstChild("Frozen Lock") then
      NonomyLibrary:Notify({Title = getgenv().NonomyLibrary.Settings.Title, Description = "Frozen Soul has not spawned yet!"})
      return
    end
    Utility:GetCharacter():PivotTo(_o7824:FindFirstChild("Frozen Lock").PrimaryPart.CFrame)
  end}, "Load_Build")
end
_o7815["Games/The Strongest Battlegrounds/Features/Auto Kill.lua"] = function(...)
  local _o7825 = "Auto Kill"
  Sections[_o7825]:Label({Text = "Warning: Every Feature in this section is considered Blatant."})
  Sections[_o7825]:Toggle({Name = "Auto Kill", KeybindEnabled = true, Default = false, Callback = function(_o7826)
    if not _o7826 then
      Utility:KillMaidInstance("AutoKill")
      Utility:KillMaidInstance("AutoKillTween")
      StrongestLibrary:Communicate({Goal = "LeftClickRelease"})
      StrongestLibrary:ClearAutoKillAttachments()
      StrongestLibrary.CurrentTarget = nil
      StrongestLibrary.IsKilling = false
      return
    end
    local _o7827 = StrongestLibrary:GetSettings()
    StrongestLibrary.CurrentTarget = nil
    StrongestLibrary.IsKilling = false
    Maid.AutoKill = Services.RunService.Heartbeat:Connect(function()
      local _o7828 = NonomyLibrary:ReturnFeatures()
      if not StrongestLibrary.IsKilling then
        if _o7828["UseTargetPlayers"].State then
          local _o7829 = _o7828["TargetPlayers"]:GetSelectedPlayers()
          if #_o7829 > 0 then
            StrongestLibrary.CurrentTarget = _o7829[math.random(1, #_o7829)]
            StrongestLibrary.IsKilling = true
          end
        elseif _o7828["UseNearestPlayers"].State then
          StrongestLibrary.CurrentTarget = StrongestLibrary:GetNearestPlayer(_o7828["SafePlayers"]:GetOptions())
          StrongestLibrary.IsKilling = StrongestLibrary.CurrentTarget ~= nil
        else
          local _o7830 = StrongestLibrary:GetValidTargets(_o7828["SafePlayers"]:GetOptions())
          if #_o7830 > 0 then
            StrongestLibrary.CurrentTarget = _o7830[math.random(1, #_o7830)]
            StrongestLibrary.IsKilling = true
          end
        end
        return
      end
      local _o7831 = StrongestLibrary.CurrentTarget
      local _o7832 = _o7831 and _o7831.Character
      if not _o7832 then
        StrongestLibrary.IsKilling = false
        StrongestLibrary.CurrentTarget = nil
        return
      end
      local _o7833, _o7834 = _o7832:FindFirstChild("HumanoidRootPart"), _o7832:FindFirstChild("Humanoid")
      if not _o7833 or not _o7834 or _o7834.Health <= 0 then
        StrongestLibrary.IsKilling = false
        StrongestLibrary.CurrentTarget = nil
        return
      end
      local _o7835, _o7836 = Utility:GetCharacterTimeout(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if not _o7835 or not _o7836 then
        return
      end
      if (_o7836.Position - _o7833.Position).Magnitude > _o7827.MaximumTargetDistance then
        StrongestLibrary.IsKilling = false
        StrongestLibrary.CurrentTarget = nil
        return
      end
      local _o7837, _o7838, _o7839 = _o7828["XOffset"]:GetValue(), _o7828["YOffset"]:GetValue(), _o7828["MaxRadius"]:GetValue()
      if _o7837 == 0 then
        _o7837 = 0.10000000000000001
      end
      local _o7840 = StrongestLibrary:PredictPosition(_o7833) or _o7833.Position
      local _o7841 = CFrame.new(_o7840, _o7840 + _o7833.CFrame.LookVector)
      local _o7842 = _o7841.Position - _o7841.LookVector * _o7837 + Vector3.new(0, _o7838, 0)
      if (_o7836.Position - _o7842).Magnitude > _o7839 then
        local _o7843 = (_o7842 - _o7836.Position).Unit
        _o7842 = _o7836.Position + _o7843 * _o7839
      end
      if not StrongestLibrary:IsPositionSane(_o7842) then
        StrongestLibrary.IsKilling = false
        StrongestLibrary.CurrentTarget = nil
        return
      end
      local _o7844 = StrongestLibrary:ClampPosition(_o7842)
      StrongestLibrary:EnsureYStabilizer(_o7836, _o7833.Position.Y + _o7838)
      StrongestLibrary:Communicate({Goal = "LeftClick"})
      local _o7845, _o7846 = Vector3.new(_o7844.X, _o7836.Position.Y, _o7844.Z), Vector3.new(_o7840.X, _o7836.Position.Y, _o7840.Z)
      Utility:KillMaidInstance("AutoKillTween")
      Maid.AutoKillTween = Services.TweenService:Create(_o7836, TweenInfo.new(_o7827.TweenTime, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {CFrame = CFrame.new(_o7845, _o7846)})
      Maid.AutoKillTween:Play()
      if _o7828["AutoKill"].State then
        StrongestLibrary:EnsureBodyClip()
      end
    end)
  end}, "AutoKill")
  Sections[_o7825]:Slider({Name = "X-Offset", Default = 3, Minimum = -50, Maximum = 50, DisplayMethod = "Round", Callback = function(_o7847)
  end}, "XOffset")
  Sections[_o7825]:Slider({Name = "Y-Offset", Default = 7, Minimum = -50, Maximum = 50, DisplayMethod = "Round", Callback = function(_o7848)
  end}, "YOffset")
  Sections[_o7825]:Slider({Name = "Max Radius", Default = 3500, Minimum = 100, Maximum = 10000, DisplayMethod = "Round", Callback = function(_o7849)
  end}, "MaxRadius")
  Sections[_o7825]:Divider()
  Sections[_o7825]:Toggle({Name = "Use Ultimate", KeybindEnabled = true, Default = false, Callback = function(_o7850)
    if not _o7850 then
      Utility:KillMaidInstance("UseUltimate")
      return
    end
    Maid.UseUltimate = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["UseUltimate"].State do
        StrongestLibrary:PressKey(Enum.KeyCode.G)
        task.wait(1)
      end
    end)
  end}, "UseUltimate")
  Sections[_o7825]:Divider()
  Sections[_o7825]:Toggle({Name = "Use Skills", KeybindEnabled = true, Default = false, Callback = function(_o7851)
    if not _o7851 then
      Utility:KillMaidInstance("UseSkills")
      return
    end
    local _o7852 = StrongestLibrary:GetSettings()
    StrongestLibrary.LastSkillUse = 0
    StrongestLibrary.IsKeyHeld = false
    StrongestLibrary.CurrentSkillIndex = 1
    Maid.UseSkills = Services.RunService.Heartbeat:Connect(function(_o7853)
      local _o7854 = NonomyLibrary:ReturnFeatures()
      if not _o7854["UseSkills"].State or not _o7854["AutoKill"].State then
        return
      end
      StrongestLibrary.LastSkillUse = StrongestLibrary.LastSkillUse + _o7853
      if StrongestLibrary.IsKeyHeld or StrongestLibrary.LastSkillUse < _o7852.SkillCycleDelay then
        return
      end
      local _o7855 = StrongestLibrary:GetSelectedSkills(_o7854["SkillOptions"]:GetOptions())
      if #_o7855 == 0 then
        return
      end
      if StrongestLibrary.CurrentSkillIndex > #_o7855 then
        StrongestLibrary.CurrentSkillIndex = 1
      end
      StrongestLibrary:UseSkillSlot(_o7855[StrongestLibrary.CurrentSkillIndex])
      StrongestLibrary.IsKeyHeld = true
      StrongestLibrary.LastSkillUse = 0
      task.delay(_o7852.SkillHoldTime, function()
        StrongestLibrary.IsKeyHeld = false
        StrongestLibrary.CurrentSkillIndex = StrongestLibrary.CurrentSkillIndex % #_o7855 + 1
      end)
    end)
  end}, "UseSkills")
  Sections[_o7825]:Dropdown({Name = "Skill Options", Multi = true, Required = true, Options = {"1", "2", "3", "4"}, Default = {"1", "2", "3", "4"}, Callback = function(_o7856)
  end}, "SkillOptions")
  Sections[_o7825]:Divider()
  Sections[_o7825]:Toggle({Name = "Use Nearest Players", KeybindEnabled = true, Default = false, Callback = function(_o7857)
  end}, "UseNearestPlayers")
  Sections[_o7825]:Toggle({Name = "Use Target Players", KeybindEnabled = true, Default = false, Callback = function(_o7858)
  end}, "UseTargetPlayers")
  Sections[_o7825]:Divider()
  Sections[_o7825]:PlayerDropdown({Name = "Target Players", Multi = true, Required = false, IncludeSelf = false, Search = true, Callback = function(_o7859)
  end}, "TargetPlayers")
  Sections[_o7825]:PlayerDropdown({Name = "Safe Players", Multi = true, Required = false, IncludeSelf = true, Search = true, Callback = function(_o7860)
  end}, "SafePlayers")
end
_o7815["Games/The Strongest Battlegrounds/Features/Auto Parry.lua"] = function(...)
  local _o7861 = "Auto Parry"
  Sections[_o7861]:Label({Text = "Note: Currently only M1's and Dashes are trained to be parried at the moment."})
  Sections[_o7861]:Toggle({Name = "Enable Auto Block", KeybindEnabled = true, Default = false, Callback = function(_o7862)
    if not _o7862 then
      Utility:KillMaidInstance("AutoParryLoop")
      Utility:KillMaidInstance("AutoParryInputBegan")
      Utility:KillMaidInstance("AutoParryInputEnded")
      return
    end
    local _o7863 = false
    Maid.AutoParryInputBegan = Services.UserInputService.InputBegan:Connect(function(_o7864, _o7865)
      if _o7865 then
        return
      end
      if _o7864.KeyCode == Enum.KeyCode.F then
        _o7863 = true
      end
    end)
    Maid.AutoParryInputEnded = Services.UserInputService.InputEnded:Connect(function(_o7866, _o7867)
      if _o7867 then
        return
      end
      if _o7866.KeyCode == Enum.KeyCode.F then
        _o7863 = false
      end
    end)
    Maid.AutoParryLoop = Services.RunService.Heartbeat:Connect(function()
      if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Block"].State then
        return
      end
      local _o7868 = Utility:GetCharacterTimeout()
      if not _o7868 or not _o7868:FindFirstChild("HumanoidRootPart") then
        return
      end
      local _o7869, _o7870, _o7871, _o7872, _o7873 = _o7868.HumanoidRootPart, NonomyLibrary:ReturnFeatures()["Max_Parry_Distance"]:GetValue(), NonomyLibrary:ReturnFeatures()["Parry_Delay"]:GetValue(), NonomyLibrary:ReturnFeatures()["Parry_Hold_Time"]:GetValue(), NonomyLibrary:ReturnFeatures()["Check_If_Facing"].State
      for _o7874, _o7875 in pairs(Services.Players:GetPlayers()) do
        if _o7875 ~= Utility:GetPlayer() and _o7875.Character and _o7875.Character:FindFirstChild("HumanoidRootPart") then
          local _o7876 = _o7875.Character
          local _o7877 = _o7876.HumanoidRootPart
          local _o7878 = (_o7869.Position - _o7877.Position).Magnitude
          if _o7878 <= _o7870 then
            local _o7879 = true
            if _o7873 then
              local _o7880, _o7881 = _o7877.CFrame.LookVector, (_o7869.Position - _o7877.Position).Unit
              local _o7882 = _o7880:Dot(_o7881)
              _o7879 = _o7882 > 0.5
            end
            if _o7879 and _o7876:FindFirstChild("M1ing") then
              if _o7871 > 0 then
                task.wait(_o7871)
              end
              if (_o7869.Position - _o7877.Position).Magnitude <= _o7870 then
                local _o7883 = _o7868:FindFirstChild("Communicate")
                if _o7883 and not _o7863 then
                  _o7863 = not _o7863
                  _o7883:FireServer({Goal = "KeyPress", Key = Enum.KeyCode.F})
                  if _o7872 > 0 then
                    task.wait(_o7872)
                    _o7863 = not _o7863
                    _o7883:FireServer({Goal = "KeyRelease", Key = Enum.KeyCode.F})
                  end
                end
              end
            end
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7861]:Toggle({Name = "Include Dashes", KeybindEnabled = true, Default = false, Callback = function(_o7884)
  end}, "WriteHere")
  Sections[_o7861]:Divider()
  Sections[_o7861]:Slider({Name = "Parry Delay", Default = 0, Minimum = 0, Maximum = 5, DisplayMethod = "Hundredths", Callback = function(_o7885)
  end}, "WriteHere")
  Sections[_o7861]:Slider({Name = "Parry Hold Time", Default = 0.34999999999999998, Minimum = 0, Maximum = 5, DisplayMethod = "Tenths", Callback = function(_o7886)
  end}, "WriteHere")
  Sections[_o7861]:Divider()
  Sections[_o7861]:Toggle({Name = "Check If Facing", KeybindEnabled = true, Default = false, Callback = function(_o7887)
  end}, "WriteHere")
  Sections[_o7861]:Slider({Name = "Max Parry Distance", Default = 10, Minimum = 0, Maximum = 50, DisplayMethod = "Whole", Callback = function(_o7888)
  end}, "WriteHere")
end
_o7815["Games/The Strongest Battlegrounds/Features/Damage Indicators.lua"] = function(...)
  local _o7889 = "Damage Indicators"
  function CreateDamageIndicator(_o7890, _o7891)
    local _o7892 = Instance.new("BillboardGui")
    _o7892.Name = "DamageIndicator"
    _o7892.AlwaysOnTop = true
    _o7892.Size = UDim2.fromOffset(100, 40)
    _o7892.StudsOffset = Vector3.new(math.random(-2, 2), NonomyLibrary:ReturnFeatures()["Distance"]:GetValue() + math.random(-1, 1), math.random(-2, 2))
    _o7892.Adornee = _o7890:FindFirstChild("Head") or _o7890:FindFirstChild("HumanoidRootPart")
    local _o7893 = Instance.new("TextLabel")
    _o7893.Size = UDim2.fromScale(1, 1)
    _o7893.BackgroundTransparency = NonomyLibrary:ReturnFeatures()["Background_Transparency"]:GetValue()
    _o7893.Text = string.format("%.1f", math.abs(_o7891))
    _o7893.TextSize = NonomyLibrary:ReturnFeatures()["Font_Size"]:GetValue()
    _o7893.TextColor3 = NonomyLibrary:ReturnFeatures()["Text_Color"].Color
    _o7893.TextTransparency = NonomyLibrary:ReturnFeatures()["Text_Transparency"]:GetValue()
    _o7893.TextStrokeTransparency = NonomyLibrary:ReturnFeatures()["Stroke_Transparency"]:GetValue()
    _o7893.TextStrokeColor3 = NonomyLibrary:ReturnFeatures()["Stroke_Color"].Color
    if NonomyLibrary:ReturnFeatures()["Use_Gradient"].State then
      local _o7894 = Instance.new("UIGradient")
      _o7894.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, NonomyLibrary:ReturnFeatures()["Gradient_Color_1"].Color), ColorSequenceKeypoint.new(1, NonomyLibrary:ReturnFeatures()["Gradient_Color_2"].Color)})
      _o7894.Parent = _o7893
    end
    _o7893.Parent = _o7892
    _o7892.Parent = _o7890
    local _o7895, _o7896 = Services.TweenService, TweenInfo.new(NonomyLibrary:ReturnFeatures()["Fade_Duration"]:GetValue(), Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)
    if NonomyLibrary:ReturnFeatures()["Damage_Fade_Away"].State then
      local _o7897 = {TextTransparency = 1, TextStrokeTransparency = 1, Position = UDim2.new(0.5, 0, NonomyLibrary:ReturnFeatures()["Float_Distance"]:GetValue(), 0)}
      _o7893.Position = UDim2.new(0.5, 0, 0, 0)
      local _o7898 = _o7895:Create(_o7893, _o7896, _o7897)
      _o7898:Play()
      _o7898.Completed:Connect(function()
        _o7892:Destroy()
      end)
    else
      local _o7899 = {TextTransparency = 1, TextStrokeTransparency = 1}
      _o7893.Position = UDim2.new(0.5, 0, 0, 0)
      local _o7900 = _o7895:Create(_o7893, _o7896, _o7899)
      _o7900:Play()
      _o7900.Completed:Connect(function()
        _o7892:Destroy()
      end)
    end
  end
  Sections[_o7889]:Toggle({Name = "Enable Damage Indicators", KeybindEnabled = true, Default = false, Callback = function(_o7901)
    if not _o7901 then
      Utility:KillMaidInstance("DamageIndicators")
      if Maid.DamageIndicatorConnections then
        for _o7902, _o7903 in pairs(Maid.DamageIndicatorConnections) do
          if _o7903.Connected then
            _o7903:Disconnect()
          end
        end
        Maid.DamageIndicatorConnections = nil
      end
      for _o7904, _o7905 in pairs(workspace.Live:GetDescendants()) do
        if _o7905:IsA("BillboardGui") and _o7905.Name == "DamageIndicator" then
          _o7905:Destroy()
        end
      end
      return
    end
    Maid.DamageIndicatorConnections = {}
    Maid.DamageIndicators = workspace.Live.DescendantAdded:Connect(function(_o7906)
      if _o7906:IsA("Humanoid") then
        local _o7907 = _o7906.Health
        table.insert(Maid.DamageIndicatorConnections, _o7906.HealthChanged:Connect(function(_o7908)
          local _o7909 = _o7907 - _o7908
          if _o7909 > 0 then
            CreateDamageIndicator(_o7906.Parent, _o7909)
          end
          _o7907 = _o7908
        end))
      end
    end)
    for _o7910, _o7911 in pairs(workspace.Live:GetDescendants()) do
      if _o7911:IsA("Humanoid") then
        local _o7912 = _o7911.Health
        table.insert(Maid.DamageIndicatorConnections, _o7911.HealthChanged:Connect(function(_o7913)
          local _o7914 = _o7912 - _o7913
          if _o7914 > 0 then
            CreateDamageIndicator(_o7911.Parent, _o7914)
          end
          _o7912 = _o7913
        end))
      end
    end
  end}, "WriteHere")
  Sections[_o7889]:Divider()
  Sections[_o7889]:Label({Text = "Customize Damage Indicator Settings"})
  Sections[_o7889]:Toggle({Name = "Damage Fade Away", KeybindEnabled = true, Default = false, Callback = function(_o7915)
  end}, "WriteHere")
  Sections[_o7889]:Toggle({Name = "Use Gradient", KeybindEnabled = true, Default = true, Callback = function(_o7916)
  end}, "WriteHere")
  Sections[_o7889]:Dropdown({Name = "Font Type", Default = "GothamBold", Options = {"GothamBold", "SourceSansBold", "FredokaOne", "Oswald", "RobotoMono", "Arial"}, Callback = function(_o7917)
  end}, "WriteHere")
  Sections[_o7889]:Slider({Name = "Font Size", Default = 14, Minimum = 8, Maximum = 72, DisplayMethod = "Round", Callback = function(_o7918)
  end}, "WriteHere")
  Sections[_o7889]:Slider({Name = "Distance", Default = 4, Minimum = 0, Maximum = 50, DisplayMethod = "Round", Callback = function(_o7919)
  end}, "WriteHere")
  Sections[_o7889]:Slider({Name = "Text Transparency", Default = 0, Minimum = 0, Maximum = 1, DisplayMethod = "Decimal", Callback = function(_o7920)
  end}, "WriteHere")
  Sections[_o7889]:Slider({Name = "Background Transparency", Default = 1, Minimum = 0, Maximum = 1, DisplayMethod = "Decimal", Callback = function(_o7921)
  end}, "WriteHere")
  Sections[_o7889]:Slider({Name = "Stroke Transparency", Default = 0, Minimum = 0, Maximum = 1, DisplayMethod = "Decimal", Callback = function(_o7922)
  end}, "WriteHere")
  Sections[_o7889]:Slider({Name = "Fade Duration", Default = 1, Minimum = 0.10000000000000001, Maximum = 3, DisplayMethod = "Decimal", Callback = function(_o7923)
  end}, "WriteHere")
  Sections[_o7889]:Slider({Name = "Float Distance", Default = -2, Minimum = -5, Maximum = 5, DisplayMethod = "Decimal", Callback = function(_o7924)
  end}, "WriteHere")
  Sections[_o7889]:ColorPicker({Name = "Text Color", Default = Color3.fromRGB(255, 255, 255), Callback = function(_o7925)
  end}, "WriteHere")
  Sections[_o7889]:ColorPicker({Name = "Stroke Color", Default = Color3.fromRGB(0, 0, 0), Callback = function(_o7926)
  end}, "WriteHere")
  Sections[_o7889]:ColorPicker({Name = "Gradient Color 1", Default = Color3.fromRGB(0, 0, 255), Callback = function(_o7927)
  end}, "WriteHere")
  Sections[_o7889]:ColorPicker({Name = "Gradient Color 2", Default = Color3.fromRGB(255, 255, 255), Callback = function(_o7928)
  end}, "WriteHere")
  Sections[_o7889]:Dropdown({Name = "Easing Style", Default = "Linear", Options = {"Linear", "Quad", "Cubic", "Sine", "Back", "Elastic"}, Callback = function(_o7929)
  end}, "WriteHere")
end
_o7815["Games/The Strongest Battlegrounds/Features/Lock On.lua"] = function(...)
  local _o7930 = "Lock On"
  Sections[_o7930]:Label({Text = "Press E to lock onto the nearest player to your mouse."})
  Sections[_o7930]:Toggle({Name = "Lock On", KeybindEnabled = true, Default = false, Callback = function(_o7931)
    if not _o7931 then
      Utility:KillMaidInstance("LockOn")
      Utility:KillMaidInstance("CameraUpdate")
      StrongestLibrary:ClearLockOn()
      return
    end
    Maid.LockOn = Services.UserInputService.InputBegan:Connect(function(_o7932)
      if _o7932.KeyCode ~= Enum.KeyCode.E then
        return
      end
      if StrongestLibrary.IsLocking then
        StrongestLibrary:ClearLockOn()
        return
      end
      local _o7933 = StrongestLibrary:GetNearestPlayerToMouse(NonomyLibrary:ReturnFeatures()["LockDistance"]:GetValue(), NonomyLibrary:ReturnFeatures()["LockOnSafePlayers"]:GetOptions())
      if _o7933 then
        StrongestLibrary.CurrentTarget = _o7933
        StrongestLibrary.IsLocking = true
      end
    end)
    Maid.CameraUpdate = Services.RunService.RenderStepped:Connect(function()
      local _o7934 = NonomyLibrary:ReturnFeatures()
      if not _o7934["LockOn"].State then
        return
      end
      StrongestLibrary:UpdateLockOnCamera(_o7934["CameraDistance"]:GetValue(), _o7934["CameraHeight"]:GetValue(), _o7934["CameraXOffset"]:GetValue())
    end)
  end}, "LockOn")
  Sections[_o7930]:Slider({Name = "Lock Distance", Default = 200, Minimum = 50, Maximum = 500, DisplayMethod = "Round", Callback = function(_o7935)
  end}, "LockDistance")
  Sections[_o7930]:Slider({Name = "Camera Distance", Default = 10, Minimum = 5, Maximum = 20, DisplayMethod = "Round", Callback = function(_o7936)
  end}, "CameraDistance")
  Sections[_o7930]:Slider({Name = "Camera Height", Default = 2, Minimum = 0, Maximum = 10, DisplayMethod = "Round", Callback = function(_o7937)
  end}, "CameraHeight")
  Sections[_o7930]:Slider({Name = "Camera X-Offset", Default = 0, Minimum = -10, Maximum = 10, DisplayMethod = "Round", Callback = function(_o7938)
  end}, "CameraXOffset")
  Sections[_o7930]:Divider()
  Sections[_o7930]:PlayerDropdown({Name = "Safe Players", Multi = true, Required = false, IncludeSelf = false, Search = true, Callback = function(_o7939)
  end}, "LockOnSafePlayers")
end
_o7815["Games/The Strongest Battlegrounds/Features/Quality Of Life.lua"] = function(...)
  local _o7940 = "Quality Of Life"
  Sections[_o7940]:Toggle({Name = "Afterimage Dash", KeybindEnabled = false, Default = false, Callback = function(_o7941)
    if _o7941 then
      local _o7942 = NonomyLibrary:ReturnFeatures()
      local _o7943, _o7944 = _o7942["Afterimage_Duration"]:GetValue(), Utility:GetCharacter()
      if _o7944 then
        _o7944:SetAttribute("AfterimageDash", _o7943)
      end
    else
      local _o7945 = Utility:GetCharacter()
      if _o7945 then
        _o7945:SetAttribute("AfterimageDash", nil)
      end
    end
  end}, "Afterimage_Dash")
  Sections[_o7940]:Toggle({Name = "Infinite Side Dash", KeybindEnabled = false, Default = false, Callback = function(_o7946)
    if not _o7946 then
      Services.Workspace:SetAttribute("EffectAffects", 0)
      return
    end
    Services.Workspace:SetAttribute("NoDashCooldown", true)
    Services.Workspace:SetAttribute("EffectAffects", 1)
  end}, "Infinite_Side_Dash")
  Sections[_o7940]:Divider()
  Sections[_o7940]:Toggle({Name = "Custom Dash Speed", KeybindEnabled = false, Default = false, Callback = function(_o7947)
    if not _o7947 then
      Utility:KillMaidInstance("DashSpeedModifier")
      return
    end
    Maid.DashSpeedModifier = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Custom_Dash_Speed"].State do
        local _o7948 = NonomyLibrary:ReturnFeatures()
        local _o7949, _o7950 = _o7948["Dash_Speed_Multiplier"]:GetValue(), Utility:GetCharacter()
        if _o7950 then
          local _o7951 = _o7950:FindFirstChild("HumanoidRootPart")
          if _o7951 then
            local _o7952 = _o7951:FindFirstChild("dodgevelocity")
            if _o7952 and _o7952:IsA("BodyVelocity") then
              local _o7953 = _o7952.Velocity
              _o7952.Velocity = _o7953 * _o7949
            end
          end
        end
        task.wait(0.050000000000000003)
      end
    end)
  end}, "Custom_Dash_Speed")
  Sections[_o7940]:Slider({Name = "Dash Speed Multiplier", DisplayMethod = "Hundredths", Minimum = 0.5, Maximum = 10, Default = 1, Callback = function(_o7954)
  end}, "Dash_Speed_Multiplier")
end
_o7815["Games/The Strongest Battlegrounds/Library/StrongestLibrary.lua"] = function(...)
  local _o7955 = {}
  _o7955.CurrentTarget = nil
  _o7955.IsLocking = false
  _o7955.IsKilling = false
  _o7955.LastSkillUse = 0
  _o7955.IsKeyHeld = false
  _o7955.CurrentSkillIndex = 1
  local _o7956, _o7957, _o7958 = {PredictionMultiplier = 0.14999999999999999, SkillHoldTime = 0.25, SkillCycleDelay = 0.10000000000000001, MaximumTargetDistance = 1000, TweenTime = 0.050000000000000003}, {"BodyClip", "SmoothMove", "SmoothRotate", "YStabilizer"}, {["1"] = "One", ["2"] = "Two", ["3"] = "Three", ["4"] = "Four"}
  function _o7955.GetSettings(_o7959)
    return _o7956
  end
  function _o7955.Communicate(_o7960, _o7961)
    local _o7962 = Utility:GetCharacter()
    if not _o7962 then
      return
    end
    local _o7963 = _o7962:FindFirstChild("Communicate")
    if not _o7963 then
      return
    end
    _o7963:FireServer(_o7961)
  end
  function _o7955.PressKey(_o7964, _o7965)
    _o7964:Communicate({MoveDirection = vector.zero, Key = _o7965, Goal = "KeyPress"})
    _o7964:Communicate({Goal = "KeyRelease", Key = _o7965})
  end
  function _o7955.IsValidTarget(_o7966, _o7967, _o7968)
    if _o7967 == Utility:GetPlayer() then
      return false
    end
    if _o7968 and _o7968[_o7967.Name] then
      return false
    end
    local _o7969 = _o7967.Character
    if not _o7969 then
      return false
    end
    local _o7970 = _o7969:FindFirstChild("Humanoid")
    if not _o7970 or _o7970.Health <= 0 then
      return false
    end
    return _o7969:FindFirstChild("HumanoidRootPart") ~= nil
  end
  function _o7955.GetValidTargets(_o7971, _o7972)
    local _o7973 = {}
    for _o7974, _o7975 in pairs(Services.Players:GetPlayers()) do
      if _o7971:IsValidTarget(_o7975, _o7972) then
        table.insert(_o7973, _o7975)
      end
    end
    return _o7973
  end
  function _o7955.GetNearestPlayer(_o7976, _o7977)
    local _o7978 = Utility:GetHumanoidRootPart()
    if not _o7978 then
      return nil
    end
    local _o7979, _o7980 = nil, math.huge
    for _o7981, _o7982 in pairs(_o7976:GetValidTargets(_o7977)) do
      local _o7983 = _o7982.Character:FindFirstChild("HumanoidRootPart")
      local _o7984 = (_o7978.Position - _o7983.Position).Magnitude
      if _o7984 < _o7980 then
        _o7980 = _o7984
        _o7979 = _o7982
      end
    end
    return _o7979
  end
  function _o7955.GetNearestPlayerToMouse(_o7985, _o7986, _o7987)
    local _o7988 = workspace.CurrentCamera
    if not _o7988 then
      return nil
    end
    local _o7989 = Services.UserInputService:GetMouseLocation()
    local _o7990, _o7991, _o7992 = Vector2.new(_o7989.X, _o7989.Y), nil, _o7986
    for _o7993, _o7994 in pairs(_o7985:GetValidTargets(_o7987)) do
      local _o7995 = _o7994.Character:FindFirstChild("HumanoidRootPart")
      local _o7996, _o7997 = _o7988:WorldToScreenPoint(_o7995.Position)
      if _o7997 then
        local _o7998 = (_o7990 - Vector2.new(_o7996.X, _o7996.Y)).Magnitude
        if _o7998 < _o7992 then
          _o7992 = _o7998
          _o7991 = _o7994
        end
      end
    end
    return _o7991
  end
  function _o7955.UpdateLockOnCamera(_o7999, _o8000, _o8001, _o8002)
    local _o8003, _o8004 = workspace.CurrentCamera, _o7999.CurrentTarget
    if not _o8003 or not _o7999.IsLocking or not _o8004 then
      return
    end
    local _o8005, _o8006 = Utility:GetHumanoidRootPart(), _o8004.Character and _o8004.Character:FindFirstChild("HumanoidRootPart")
    if not _o8005 or not _o8006 then
      return
    end
    local _o8007 = (_o8006.Position - _o8005.Position).Unit
    local _o8008 = _o8007:Cross(Vector3.new(0, 1, 0))
    local _o8009 = _o8005.Position + _o8007 * -_o8000 + Vector3.new(0, _o8001, 0) + _o8008 * _o8002
    _o8003.CFrame = CFrame.new(_o8009, _o8006.Position)
  end
  function _o7955.ClearLockOn(_o8010)
    _o8010.IsLocking = false
    _o8010.CurrentTarget = nil
  end
  function _o7955.PredictPosition(_o8011, _o8012)
    if not _o8012 then
      return nil
    end
    return _o8012.Position + _o8012.AssemblyLinearVelocity * _o7956.PredictionMultiplier
  end
  function _o7955.ClearAutoKillAttachments(_o8013)
    local _o8014 = Utility:GetHumanoidRootPart()
    if not _o8014 then
      return
    end
    for _o8015, _o8016 in ipairs(_o7957) do
      local _o8017 = _o8014:FindFirstChild(_o8016)
      if _o8017 then
        _o8017:Destroy()
      end
    end
  end
  function _o7955.EnsureBodyClip(_o8018)
    local _o8019 = Utility:GetHumanoidRootPart()
    if not _o8019 or _o8019:FindFirstChild("BodyClip") then
      return
    end
    local _o8020 = Instance.new("BodyVelocity")
    _o8020.Name = "BodyClip"
    _o8020.MaxForce = Vector3.new(10000, 10000, 10000)
    _o8020.Velocity = Vector3.new(0, 0, 0)
    _o8020.Parent = _o8019
  end
  function _o7955.EnsureYStabilizer(_o8021, _o8022, _o8023)
    local _o8024 = _o8022:FindFirstChild("YStabilizer")
    if not _o8024 then
      _o8024 = Instance.new("BodyPosition")
      _o8024.Name = "YStabilizer"
      _o8024.MaxForce = Vector3.new(0, 50000, 0)
      _o8024.P = 10000
      _o8024.D = 1000
      _o8024.Parent = _o8022
    end
    _o8024.Position = Vector3.new(0, _o8023, 0)
    return _o8024
  end
  function _o7955.IsPositionSane(_o8025, _o8026)
    return math.abs(_o8026.Y) <= 5000 and math.abs(_o8026.X) <= 10000 and math.abs(_o8026.Z) <= 10000
  end
  function _o7955.ClampPosition(_o8027, _o8028)
    return Vector3.new(math.clamp(_o8028.X, -9000, 9000), math.clamp(_o8028.Y, -1000, 4000), math.clamp(_o8028.Z, -9000, 9000))
  end
  function _o7955.GetSelectedSkills(_o8029, _o8030)
    local _o8031 = {}
    for _o8032, _o8033 in pairs(_o8030) do
      if _o8033 then
        table.insert(_o8031, _o8032)
      end
    end
    return _o8031
  end
  function _o7955.UseSkillSlot(_o8034, _o8035)
    local _o8036 = Utility:GetUserInterface().Hotbar.Backpack.Hotbar:FindFirstChild(_o8035)
    if not _o8036 then
      return
    end
    local _o8037 = _o8036.Base.ToolName.Text
    local _o8038, _o8039 = Utility:GetUserBackpack():FindFirstChild(_o8037), Enum.KeyCode[_o7958[_o8035] or _o8035]
    _o8034:Communicate({Tool = _o8038, Goal = "Console Move", ToolName = "Flash Strike"})
    _o8034:Communicate({Goal = "KeyPress", Key = _o8039})
    _o8034:Communicate({Goal = "Auto Use End", Tool = _o8038})
    _o8034:Communicate({Goal = "KeyRelease", Key = _o8039})
  end
  return _o7955
end
_o7815["Games/The Strongest Battlegrounds/Loader.lua"] = function(...)
  return function(_o8040)
    local _o8041 = {MainTabGroup = _o8040:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o8040:TabGroup({Name = "Universal"}), ThirdTabGroup = _o8040:TabGroup({Name = "Utilities"}), FourthTabGroup = _o8040:TabGroup({Name = "Settings"})}
    local _o8042 = {Movement = _o8041.MainTabGroup:Tab({Name = "Movement", Image = "rbxassetid://10747382750"}), PvP = _o8041.MainTabGroup:Tab({Name = "PvP", Image = "rbxassetid://10734975692"}), Assists = _o8041.MainTabGroup:Tab({Name = "Assists", Image = "rbxassetid://10734977012"}), Visuals = _o8041.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o8041.SecondaryTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o8041.SecondaryTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o8041.SecondaryTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Teleport = _o8041.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Server = _o8041.ThirdTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o8041.ThirdTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o8041.FourthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o8041.FourthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o8043 = {["Client Movement"] = _o8042.Movement:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o8042.Movement:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o8042.Movement:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Auto Kill"] = _o8042.PvP:Section({Side = "Left"}), ["Quality Of Life"] = _o8042.PvP:Section({Side = "Right"}), ["Auto Parry"] = _o8042.PvP:Section({Side = "Right"}), ["Auto Frozen Soul"] = _o8042.Assists:Section({Side = "Left"}), ["Damage Indicators"] = _o8042.Assists:Section({Side = "Right"}), ["Lock On"] = _o8042.Assists:Section({Side = "Left"}), ["Core Visuals"] = _o8042.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o8042.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o8042.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Player Flinging"] = _o8042.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o8042.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Camera Modifications"] = _o8042.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Crosshairs"] = _o8042.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o8042.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o8042.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o8042.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o8042.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o8042.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o8042.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o8042.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o8042.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o8042.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o8042.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Teleports"] = _o8042.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o8042.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Session"] = _o8042.Server:Section({Side = "Left"}), ["Server Information"] = _o8042.Server:Section({Side = "Left"}), ["Player Information"] = _o8042.Server:Section({Side = "Left"}), ["Staff Watch"] = _o8042.Server:Section({Side = "Right"}), ["Server Logs"] = _o8042.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o8042.Server:Section({Side = "Right"}), ["Developer Mode"] = _o8042.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o8042.Debug:Section({Side = "Right"}), ["Log Reports"] = _o8042.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o8042.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o8042.Settings:Section({Side = "Right"})}
    return {TabGroups = _o8041, AvailableTabs = _o8042, Sections = _o8043}
  end
end
_o7815["Games/The Strongest Battlegrounds/Pre.lua"] = function(...)
  getgenv().StrongestLibrary = require("Games/The Strongest Battlegrounds/Library/StrongestLibrary.lua")
end
if type(_o7813) == "function" then
  _o7813(_o7815, _o7814, _o7816, _o7817)
end
return true
