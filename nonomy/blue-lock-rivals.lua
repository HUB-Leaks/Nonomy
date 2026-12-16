local _o5821 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o5822 = {}
local _o5823 = {}
local _o5824 = {["Games/Blue Lock Rivals/Features/Ability Cheats.lua"] = "Ability Cheats", ["Games/Blue Lock Rivals/Features/Auto Goal Keeper.lua"] = "Auto Goal Keeper", ["Games/Blue Lock Rivals/Features/Auto Spin.lua"] = "Auto Spin", ["Games/Blue Lock Rivals/Features/Ball Aimbot.lua"] = "Ball Aimbot", ["Games/Blue Lock Rivals/Features/Flow Selector.lua"] = "Flow Selector", ["Games/Blue Lock Rivals/Features/Level Auto Farm.lua"] = "Level Auto Farm", ["Games/Blue Lock Rivals/Features/Style Selector.lua"] = "Style Selector"}
local _o5825 = {["Games/Blue Lock Rivals/Features/Ability Cheats.lua"] = {}, ["Games/Blue Lock Rivals/Features/Auto Goal Keeper.lua"] = {}, ["Games/Blue Lock Rivals/Features/Auto Spin.lua"] = {}, ["Games/Blue Lock Rivals/Features/Ball Aimbot.lua"] = {}, ["Games/Blue Lock Rivals/Features/Flow Selector.lua"] = {}, ["Games/Blue Lock Rivals/Features/Level Auto Farm.lua"] = {}, ["Games/Blue Lock Rivals/Features/Style Selector.lua"] = {}}
_o5823["Games/Blue Lock Rivals/Features/Ability Cheats.lua"] = function(...)
  local _o5826 = "Ability Cheats"
  Sections[_o5826]:Toggle({Name = "Enable No Cooldowns", KeybindEnabled = true, Default = false, Callback = function(_o5827)
    if not _o5827 then
      BlueLockUtility:RestoreAbilityCooldown()
      return
    end
    BlueLockUtility:DisableAbilityCooldown()
  end}, "WriteHere")
  Sections[_o5826]:Toggle({Name = "No Stamina Cost", KeybindEnabled = true, Default = false, Callback = function(_o5828)
    if not _o5828 then
      BlueLockUtility:RestoreStaminaBlock()
      return
    end
    BlueLockUtility:EnsureStaminaBlock()
  end}, "WriteHere")
  Sections[_o5826]:Divider()
  Sections[_o5826]:Toggle({Name = "Auto Grab Ball", KeybindEnabled = true, Default = false, Callback = function(_o5829)
    if not _o5829 then
      Utility:KillMaidInstance("AutoGrabBall")
      return
    end
    Maid.AutoGrabBall = Services.RunService.Heartbeat:Connect(function()
      if not BlueLockUtility:IsInGame() or BlueLockUtility:IsScored() then
        return
      end
      if BlueLockUtility:HasBall() then
        return
      end
      BlueLockUtility:GrabBall()
    end)
  end}, "WriteHere")
  Sections[_o5826]:Button({Name = "Instant Grab Ball", Callback = function()
    BlueLockUtility:GrabBall()
  end}, "WriteHere")
end
_o5823["Games/Blue Lock Rivals/Features/Auto Goal Keeper.lua"] = function(...)
  local _o5830 = "Auto Goal Keeper"
  Sections[_o5830]:Toggle({Name = "Defensive Mode", KeybindEnabled = true, Default = false, Callback = function(_o5831)
    if not _o5831 then
      Utility:KillMaidInstance("DefensiveMode")
      return
    end
    Maid.DefensiveMode = Services.RunService.Heartbeat:Connect(function()
      local _o5832, _o5833 = BlueLockUtility:GetClosestPlayer()
      if _o5832 and _o5832.Character then
        local _o5834, _o5835 = _o5832.Character:FindFirstChild("HumanoidRootPart"), _o5832.Character:FindFirstChild("Football")
        if _o5834 and _o5835 and _o5833 <= 50 then
          local _o5836 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
          if _o5836 then
            _o5836.CFrame = _o5834.CFrame
          end
          BlueLockUtility:SlideTackle()
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5830]:Divider()
  Sections[_o5830]:Toggle({Name = "Instant Goal Keeper", KeybindEnabled = true, Default = false, Callback = function(_o5837)
    if not _o5837 then
      Utility:KillMaidInstance("InstantGK")
      Utility:KillMaidInstance("GKVisual")
      return
    end
    local _o5838 = Utility:GetHumanoidRootPart()
    Maid.GKVisual = Instance.new("Part")
    Maid.GKVisual.Shape = Enum.PartType.Ball
    Maid.GKVisual.Material = Enum.Material.ForceField
    Maid.GKVisual.Size = Vector3.new(120, 120, 120)
    Maid.GKVisual.Color = Color3.fromRGB(255, 0, 0)
    Maid.GKVisual.CastShadow = false
    Maid.GKVisual.Anchored = true
    Maid.GKVisual.CanCollide = false
    Maid.GKVisual.CanTouch = false
    Maid.GKVisual.CanQuery = false
    Maid.GKVisual.Transparency = 0.5
    Maid.GKVisual.Parent = Services.Workspace
    Maid.InstantGK = Services.RunService.Heartbeat:Connect(function()
      if _o5838 and Maid.GKVisual then
        Maid.GKVisual.Position = _o5838.Position
      end
      local _o5839, _o5840 = BlueLockUtility:GetFootball(), Utility:GetCharacterTimeout()
      if _o5839 and _o5838 and not _o5839.Anchored and _o5839.Char.Value ~= _o5840 then
        local _o5841 = BlueLockUtility:GetBallDistance()
        if _o5841 <= 120 and _o5839.AssemblyLinearVelocity.Magnitude > 5 then
          _o5838.CFrame = CFrame.new(_o5839.Position)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5830]:Toggle({Name = "Smooth Goal Keeper", KeybindEnabled = true, Default = false, Callback = function(_o5842)
    if not _o5842 then
      Utility:KillMaidInstance("SmoothGK")
      Utility:KillMaidInstance("SmoothGKVisual")
      return
    end
    local _o5843 = Utility:GetHumanoidRootPart()
    Maid.SmoothGKVisual = Instance.new("Part")
    Maid.SmoothGKVisual.Shape = Enum.PartType.Ball
    Maid.SmoothGKVisual.Material = Enum.Material.ForceField
    Maid.SmoothGKVisual.Size = Vector3.new(120, 120, 120)
    Maid.SmoothGKVisual.Color = Color3.fromRGB(0, 255, 0)
    Maid.SmoothGKVisual.CastShadow = false
    Maid.SmoothGKVisual.Anchored = true
    Maid.SmoothGKVisual.CanCollide = false
    Maid.SmoothGKVisual.CanTouch = false
    Maid.SmoothGKVisual.CanQuery = false
    Maid.SmoothGKVisual.Transparency = 0.5
    Maid.SmoothGKVisual.Parent = Services.Workspace
    Maid.SmoothGK = Services.RunService.Heartbeat:Connect(function()
      if _o5843 and Maid.SmoothGKVisual then
        Maid.SmoothGKVisual.Position = _o5843.Position
      end
      local _o5844, _o5845 = BlueLockUtility:GetFootball(), Utility:GetCharacterTimeout()
      if _o5844 and _o5843 and not _o5844.Anchored and _o5844.Char.Value ~= _o5845 then
        local _o5846 = BlueLockUtility:GetBallDistance()
        if _o5846 <= 120 and _o5844.AssemblyLinearVelocity.Magnitude > 5 then
          local _o5847 = BlueLockUtility:PredictBallPosition(2)
          if _o5847 then
            local _o5848 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
            if _o5848 then
              local _o5849 = TweenInfo.new(1, Enum.EasingStyle.Linear)
              local _o5850 = Services.TweenService:Create(_o5848, _o5849, {CFrame = CFrame.new(_o5847)})
              _o5850:Play()
            end
          end
        end
      end
    end)
  end}, "WriteHere")
end
_o5823["Games/Blue Lock Rivals/Features/Auto Spin.lua"] = function(...)
  local _o5851, _o5852 = "Auto Spin", {LastSpinTime = 0, TotalSpins = 0}
  Sections[_o5851]:SubLabel({Text = "Automatically spin for styles and flows with customizable settings"})
  Sections[_o5851]:Toggle({Name = "Enable Style Spins", KeybindEnabled = true, Default = false, Callback = function(_o5853)
    if not _o5853 then
      Utility:KillMaidInstance("AutoSpin")
      return
    end
    Maid.AutoSpin = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Style_Spins"].State do
        local _o5854 = NonomyLibrary:ReturnFeatures()
        local _o5855, _o5856, _o5857, _o5858, _o5859, _o5860 = _o5854["Spin_Delay"]:GetValue(), _o5854["Spin_Choice"]:GetSelected(), _o5854["Spin_Style_Selection"]:GetOptions(), _o5854["Spin_Flow_Selection"]:GetOptions(), {}, {}
        for _o5861, _o5862 in pairs(_o5857) do
          if _o5862 then
            table.insert(_o5859, _o5861)
          end
        end
        for _o5863, _o5864 in pairs(_o5858) do
          if _o5864 then
            table.insert(_o5860, _o5863)
          end
        end
        local _o5865, _o5866 = BlueLockUtility:ReturnCurrentStyle(), BlueLockUtility:ReturnCurrentFlow()
        if _o5856 == "Style" then
          local _o5867 = false
          for _o5868, _o5869 in ipairs(_o5859) do
            if _o5865 == _o5869 then
              _o5867 = true
              break
            end
          end
          if _o5867 then
            Utility:Notify({Title = "Auto Spin", Description = "Got desired style: " .. _o5865, Duration = 3})
            break
          end
          local _o5870 = Utility:OptionSelected(_o5854["Spin_Type"]:GetOptions())
          if _o5859[1] then
            task.spawn(function()
              pcall(BlueLockUtility.SetTargetRollStyle, _o5859[1])
            end)
          end
          BlueLockUtility.SpinStyle(_o5870)
          _o5852.LastSpinTime = tick()
          _o5852.TotalSpins = _o5852.TotalSpins + 1
          task.wait(1)
          local _o5871 = BlueLockUtility:ReturnCurrentStyle()
          if _o5871 ~= _o5865 then
            local _o5872 = false
            for _o5873, _o5874 in ipairs(_o5859) do
              if _o5871 == _o5874 then
                _o5872 = true
                break
              end
            end
            if _o5872 then
              Utility:Notify({Title = "Auto Spin", Description = "Got desired style: " .. _o5871 .. " after " .. _o5852.TotalSpins .. " spins!", Duration = 5})
              break
            end
          end
        elseif _o5856 == "Flow" then
          local _o5875 = false
          for _o5876, _o5877 in ipairs(_o5860) do
            if _o5866 == _o5877 then
              _o5875 = true
              break
            end
          end
          if _o5875 then
            Utility:Notify({Title = "Auto Spin", Description = "Got desired flow: " .. _o5866, Duration = 3})
            break
          end
          local _o5878 = Utility:OptionSelected(_o5854["Spin_Type"]:GetOptions())
          if _o5860[1] then
            task.spawn(function()
              pcall(BlueLockUtility.SetTargetRollFlow, _o5860[1])
            end)
          end
          BlueLockUtility.SpinFlow(_o5878)
          _o5852.LastSpinTime = tick()
          _o5852.TotalSpins = _o5852.TotalSpins + 1
          task.wait(1)
          local _o5879 = BlueLockUtility:ReturnCurrentFlow()
          if _o5879 ~= _o5866 then
            local _o5880 = false
            for _o5881, _o5882 in ipairs(_o5860) do
              if _o5879 == _o5882 then
                _o5880 = true
                break
              end
            end
            if _o5880 then
              Utility:Notify({Title = "Auto Spin", Description = "Got desired flow: " .. _o5879 .. " after " .. _o5852.TotalSpins .. " spins!", Duration = 5})
              break
            end
          end
        end
        task.wait(_o5855)
      end
      _o5852.TotalSpins = 0
    end)
  end}, "WriteHere")
  Sections[_o5851]:Divider()
  Sections[_o5851]:Dropdown({Name = "Spin Style Selection", Search = true, Multi = true, Required = true, Options = BlueLockUtility.ReturnStyles(), Default = 1, Callback = function(_o5883)
  end}, "WriteHere")
  Sections[_o5851]:Dropdown({Name = "Spin Flow Selection", Search = true, Multi = true, Required = true, Options = BlueLockUtility.ReturnFlows(), Default = 1, Callback = function(_o5884)
  end}, "WriteHere")
  Sections[_o5851]:Divider()
  Sections[_o5851]:Slider({Name = "Spin Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 5, Callback = function(_o5885)
  end}, "WriteHere")
  Sections[_o5851]:Dropdown({Name = "Spin Type", Multi = false, Search = false, Required = true, Options = {"Normal", "Lucky"}, Default = 1, Callback = function(_o5886)
  end}, "WriteHere")
  Sections[_o5851]:Dropdown({Name = "Spin Choice", Multi = false, Search = false, Required = true, Options = {"Style", "Flow"}, Default = 1, Callback = function(_o5887)
  end}, "WriteHere")
  Sections[_o5851]:Divider()
  Sections[_o5851]:SubLabel({Text = "Manual Spin Controls"})
  Sections[_o5851]:Button({Name = "Spin Normal Style", Callback = function()
    BlueLockUtility.SpinStyle("Normal")
    Utility:Notify({Title = "Manual Spin", Description = "Spinning for style (Normal)", Duration = 2})
  end}, "WriteHere")
  Sections[_o5851]:Button({Name = "Spin Lucky Style", Callback = function()
    BlueLockUtility.SpinStyle("Lucky")
    Utility:Notify({Title = "Manual Spin", Description = "Spinning for style (Lucky)", Duration = 2})
  end}, "WriteHere")
  Sections[_o5851]:Button({Name = "Spin Normal Flow", Callback = function()
    BlueLockUtility.SpinFlow("Normal")
    Utility:Notify({Title = "Manual Spin", Description = "Spinning for flow (Normal)", Duration = 2})
  end}, "WriteHere")
  Sections[_o5851]:Button({Name = "Spin Lucky Flow", Callback = function()
    BlueLockUtility.SpinFlow("Lucky")
    Utility:Notify({Title = "Manual Spin", Description = "Spinning for flow (Lucky)", Duration = 2})
  end}, "WriteHere")
end
_o5823["Games/Blue Lock Rivals/Features/Ball Aimbot.lua"] = function(...)
  local _o5888 = "Ball Aimbot"
  Sections[_o5888]:Toggle({Name = "Enable Ball Aimbot", KeybindEnabled = true, Default = false, Callback = function(_o5889)
    if not _o5889 then
      Utility:KillMaidInstance("BallAimbot")
      return
    end
    Maid.BallAimbot = Services.RunService.Heartbeat:Connect(function()
      local _o5890 = Utility:GetCharacterTimeout()
      local _o5891, _o5892 = _o5890 and _o5890:FindFirstChild("Football"), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if not _o5891 or not _o5892 then
        return
      end
      local _o5893, _o5894, _o5895, _o5896, _o5897, _o5898 = NonomyLibrary:ReturnFeatures()["Aimbot_Target"]:GetSelected(), NonomyLibrary:ReturnFeatures()["Aim_Type"]:GetSelected(), NonomyLibrary:ReturnFeatures()["Avoid_Nearby_Players"]:GetToggle(), NonomyLibrary:ReturnFeatures()["Avoidance_Range"]:GetValue(), NonomyLibrary:ReturnFeatures()["Aimbot_Force"]:GetValue(), {}
      for _o5899, _o5900 in ipairs(Services.Players:GetPlayers()) do
        if _o5900 ~= Utility:GetPlayer() and _o5900.Character then
          local _o5901 = _o5900.Character:FindFirstChild("HumanoidRootPart")
          if _o5901 then
            table.insert(_o5898, _o5901)
          end
        end
      end
      if #_o5898 == 0 then
        return
      end
      local _o5902
      if _o5893 == "Closest Player" then
        local _o5903 = math.huge
        for _o5904, _o5905 in ipairs(_o5898) do
          local _o5906 = (_o5905.Position - _o5892.Position).Magnitude
          if _o5906 < _o5903 then
            _o5903 = _o5906
            _o5902 = _o5905
          end
        end
      elseif _o5893 == "Furthest Player" then
        local _o5907 = 0
        for _o5908, _o5909 in ipairs(_o5898) do
          local _o5910 = (_o5909.Position - _o5892.Position).Magnitude
          if _o5910 > _o5907 then
            _o5907 = _o5910
            _o5902 = _o5909
          end
        end
      elseif _o5893 == "Goalkeeper" then
        local _o5911 = BlueLockUtility:GetOpponentTeamGoal()
        if _o5911 then
          local _o5912 = math.huge
          for _o5913, _o5914 in ipairs(_o5898) do
            local _o5915 = (_o5914.Position - _o5911.Position).Magnitude
            if _o5915 < _o5912 then
              _o5912 = _o5915
              _o5902 = _o5914
            end
          end
        end
      end
      if not _o5902 then
        return
      end
      if _o5895 then
        local _o5916 = 0
        for _o5917, _o5918 in ipairs(_o5898) do
          if _o5918 ~= _o5902 then
            local _o5919 = (_o5918.Position - _o5892.Position).Magnitude
            if _o5919 <= _o5896 then
              _o5916 = _o5916 + 1
            end
          end
        end
        if _o5916 > 0 then
          return
        end
      end
      local _o5920 = _o5902.Position
      if _o5894 == "Predict Position" then
        local _o5921, _o5922 = _o5891.AssemblyLinearVelocity.Magnitude, (_o5902.Position - _o5891.Position).Magnitude
        local _o5923 = _o5922 / math.max(_o5921, 1)
        _o5920 = _o5902.Position + _o5902.AssemblyLinearVelocity * _o5923
      elseif _o5894 == "Lead Shot" then
        local _o5924, _o5925 = _o5891.AssemblyLinearVelocity.Magnitude, (_o5902.Position - _o5891.Position).Magnitude
        local _o5926 = _o5925 / math.max(_o5897, 1)
        _o5920 = _o5902.Position + _o5902.AssemblyLinearVelocity * _o5926 * 1.5
      end
      local _o5927 = (_o5920 - _o5891.Position).Unit
      _o5891.AssemblyLinearVelocity = _o5927 * _o5897
    end)
  end}, "WriteHere")
  Sections[_o5888]:Toggle({Name = "Avoid Nearby Players", Default = true, Callback = function(_o5928)
  end}, "WriteHere")
  Sections[_o5888]:Divider()
  Sections[_o5888]:Slider({Name = "Avoidance Range", Default = 30, Minimum = 5, Maximum = 100, DisplayMethod = "Round", Callback = function(_o5929)
  end}, "WriteHere")
  Sections[_o5888]:Slider({Name = "Aimbot Force", Default = 100, Minimum = 20, Maximum = 500, DisplayMethod = "Round", Callback = function(_o5930)
  end}, "WriteHere")
  Sections[_o5888]:Divider()
  Sections[_o5888]:Dropdown({Name = "Aimbot Target", Multi = false, Search = true, Required = true, Options = {"Closest Player", "Furthest Player", "Goalkeeper"}, Default = 1, Callback = function(_o5931)
  end}, "WriteHere")
  Sections[_o5888]:Dropdown({Name = "Aim Type", Multi = false, Search = true, Required = true, Options = {"Direct Hit", "Predict Position", "Lead Shot"}, Default = 1, Callback = function(_o5932)
  end}, "WriteHere")
end
_o5823["Games/Blue Lock Rivals/Features/Flow Selector.lua"] = function(...)
  local _o5933 = "Flow Selector"
  Sections[_o5933]:Button({Name = "Set Flow", Callback = function()
    BlueLockUtility:SetFlow(Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Flow_Selection"]:GetOptions()))
  end}, "WriteHere")
  Sections[_o5933]:Button({Name = "Set Custom Flow", Callback = function()
    local _o5934 = NonomyLibrary:ReturnFeatures()["Custom_Flow_Name"]:GetInput()
    if _o5934 and _o5934 ~= "" then
      BlueLockUtility:SetFlow(_o5934)
    end
  end}, "WriteHere")
  Sections[_o5933]:Divider()
  Sections[_o5933]:Dropdown({Name = "Flow Selection", Search = true, Multi = false, Required = true, Options = BlueLockUtility.ReturnFlows(), Default = 1, Callback = function(_o5935)
  end}, "WriteHere")
  Sections[_o5933]:Input({Name = "Custom Flow Name", Placeholder = "Enter custom flow name", AcceptedCharacters = "All", Callback = function(_o5936)
  end}, "WriteHere")
end
_o5823["Games/Blue Lock Rivals/Features/Level Auto Farm.lua"] = function(...)
  local _o5937 = "Level Auto Farm"
  Sections[_o5937]:SubLabel({Text = "You may get reported and banned for using these features below"})
  Sections[_o5937]:Toggle({Name = "Enable Auto Farm", KeybindEnabled = true, Default = false, Callback = function(_o5938)
    if not _o5938 then
      Utility:KillMaidInstance("FullAutoFarm")
      BlueLockUtility:ResetStuckCounter()
      return
    end
    Maid.FullAutoFarm = Services.RunService.Heartbeat:Connect(function()
      local _o5939 = NonomyLibrary:ReturnFeatures()
      local _o5940 = Utility:OptionSelected(_o5939["Farm_Mode"]:GetOptions())
      local _o5941 = _o5940 == "Smooth"
      BlueLockUtility:JoinGame()
      if BlueLockUtility:IsVisitor() and not BlueLockUtility:IsInGame() then
        return
      end
      if not BlueLockUtility:IsInGame() or BlueLockUtility:IsScored() then
        BlueLockUtility:ResetStuckCounter()
        return
      end
      if not BlueLockUtility:CanPerformAction() then
        return
      end
      local _o5942, _o5943 = BlueLockUtility:GetFootball(), Utility:GetCharacterTimeout()
      if BlueLockUtility.FarmConfig.AntiStuck and BlueLockUtility:IsStuck() then
        local _o5944 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o5944 then
          local _o5945 = BladeLibrary.GetRandomPosition(20)
          _o5944:PivotTo(_o5944.CFrame + _o5945)
          BlueLockUtility:ResetStuckCounter()
        end
      end
      if _o5942 and not _o5942.Anchored and _o5942.Char.Value ~= _o5943 then
        BlueLockUtility:SmartTeleportToBall(_o5941)
        BlueLockUtility.FarmState.CurrentPhase = "acquiring"
        BlueLockUtility:UpdateAction()
      end
      if BlueLockUtility.FarmConfig.SmartStealing and not BlueLockUtility:HasBall() then
        if BlueLockUtility:SmartStealBall(_o5941) then
          BlueLockUtility.FarmState.StealAttempts = BlueLockUtility.FarmState.StealAttempts + 1
          BlueLockUtility:UpdateAction()
        end
      end
      if BlueLockUtility:HasBall() then
        BlueLockUtility.FarmState.CurrentPhase = "scoring"
        local _o5946, _o5947 = BlueLockUtility:GetOpponentTeamGoal(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o5946 and _o5947 then
          local _o5948 = (_o5946.Position - _o5947.Position).Magnitude
          if _o5948 > BlueLockUtility.FarmConfig.OptimalShootDistance then
            local _o5949 = _o5946.CFrame * CFrame.new(0, 0, BlueLockUtility.FarmConfig.OptimalShootDistance)
            if _o5941 then
              local _o5950 = TweenInfo.new(0.80000000000000004, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
              local _o5951 = Services.TweenService:Create(_o5947, _o5950, {CFrame = _o5949})
              _o5951:Play()
            else
              _o5947:PivotTo(_o5949)
            end
          else
            if tick() - BlueLockUtility.FarmState.LastShootTime > 0.5 then
              BlueLockUtility:SmartShootBall()
            end
          end
          if _o5939["Enable_Ball_Teleport"].State then
            BlueLockUtility:TeleportBallToGoal()
          end
        end
        BlueLockUtility:UpdateAction()
      end
      if BlueLockUtility:HasBall() then
        BlueLockUtility.FarmState.StealAttempts = 0
      end
    end)
  end}, "WriteHere")
  Sections[_o5937]:Toggle({Name = "Enable Legit Mode", KeybindEnabled = true, Default = false, Callback = function(_o5952)
    if not _o5952 then
      Utility:KillMaidInstance("LegitMode")
      return
    end
    Maid.LegitMode = Services.RunService.Heartbeat:Connect(function()
      BlueLockUtility:JoinGame()
      if BlueLockUtility:IsVisitor() and not BlueLockUtility:IsInGame() then
        return
      end
      if not BlueLockUtility:IsInGame() or BlueLockUtility:IsScored() then
        return
      end
      local _o5953 = NonomyLibrary:ReturnFeatures()
      local _o5954 = BlueLockUtility:GetLegitPlaystyle(Utility:OptionSelected(_o5953["Legit_Playstyle"]:GetOptions()))
      BlueLockUtility:LegitMovement(_o5954, _o5953["Legit_Roam_Radius"]:GetValue(), _o5953["Legit_Pattern_Cooldown"]:GetValue(), _o5953["Legit_Allow_Patterns"].State and _o5953["Legit_Enabled_Patterns"]:GetOptions() or nil)
      BlueLockUtility:LegitBallInteraction()
    end)
  end}, "WriteHere")
  Sections[_o5937]:Divider()
  Sections[_o5937]:Toggle({Name = "Enable Ball Teleport", KeybindEnabled = true, Default = true, Callback = function(_o5955)
  end}, "WriteHere")
  Sections[_o5937]:Dropdown({Name = "Farm Mode", Multi = false, Search = true, Required = true, Options = {"Teleport", "Smooth"}, Default = 2, Callback = function(_o5956)
  end}, "WriteHere")
  Sections[_o5937]:Divider()
  Sections[_o5937]:Toggle({Name = "Auto Steal Ball", KeybindEnabled = true, Default = false, Callback = function(_o5957)
    if not _o5957 then
      Utility:KillMaidInstance("AutoSteal")
      return
    end
    Maid.AutoSteal = Services.RunService.Heartbeat:Connect(function()
      local _o5958 = NonomyLibrary:ReturnFeatures()
      local _o5959 = Utility:OptionSelected(_o5958["Farm_Mode"]:GetOptions())
      local _o5960 = _o5959 == "Smooth"
      if not BlueLockUtility:IsInGame() or BlueLockUtility:IsScored() then
        return
      end
      BlueLockUtility:SmartStealBall(_o5960)
    end)
  end}, "WriteHere")
  Sections[_o5937]:Toggle({Name = "Auto Goal", KeybindEnabled = true, Default = false, Callback = function(_o5961)
    if not _o5961 then
      Utility:KillMaidInstance("AutoGoal")
      return
    end
    Maid.AutoGoal = Services.RunService.Heartbeat:Connect(function()
      local _o5962 = NonomyLibrary:ReturnFeatures()
      local _o5963 = Utility:OptionSelected(_o5962["Farm_Mode"]:GetOptions())
      local _o5964, _o5965 = _o5963 == "Smooth", Utility:GetCharacterTimeout()
      local _o5966 = _o5965 and _o5965:FindFirstChild("Football")
      if _o5966 then
        if _o5964 then
          local _o5967, _o5968 = BlueLockUtility:GetOpponentTeamGoal(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
          if _o5967 and _o5968 then
            local _o5969 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
            local _o5970 = Services.TweenService:Create(_o5968, _o5969, {CFrame = _o5967.CFrame})
            _o5970:Play()
          end
        else
          local _o5971, _o5972 = BlueLockUtility:GetOpponentTeamGoal(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
          if _o5971 and _o5972 then
            _o5972:PivotTo(_o5971.CFrame)
          end
        end
        BlueLockUtility:SmartShootBall()
      end
    end)
  end}, "WriteHere")
  Sections[_o5937]:Toggle({Name = "Ball Magnet", KeybindEnabled = true, Default = false, Callback = function(_o5973)
    if not _o5973 then
      Utility:KillMaidInstance("BallMagnet")
      return
    end
    Maid.BallMagnet = Services.RunService.Heartbeat:Connect(function()
      local _o5974, _o5975, _o5976 = NonomyLibrary:ReturnFeatures(), BlueLockUtility:GetFootball(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if _o5975 and _o5976 and not _o5975.Anchored then
        local _o5977, _o5978 = (_o5975.Position - _o5976.Position).Magnitude, _o5974["Ball_Magnet_Range"]:GetValue()
        if _o5977 <= _o5978 then
          _o5975.CFrame = _o5976.CFrame * CFrame.new(0, 2, -3)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5937]:Slider({Name = "Ball Magnet Range", DisplayMethod = "Round", Minimum = 10, Maximum = 100, Default = 50, Callback = function(_o5979)
  end}, "WriteHere")
  Sections[_o5937]:Divider()
  Sections[_o5937]:SubLabel({Text = "Legit Mode Settings (Human-like Gameplay)"})
  Sections[_o5937]:Toggle({Name = "Legit Allow Patterns", KeybindEnabled = true, Default = false, Callback = function(_o5980)
  end}, "WriteHere")
  Sections[_o5937]:Slider({Name = "Legit Roam Radius", DisplayMethod = "Round", Minimum = 20, Maximum = 150, Default = 60, Callback = function(_o5981)
  end}, "WriteHere")
  Sections[_o5937]:Slider({Name = "Legit Pattern Cooldown", DisplayMethod = "Round", Minimum = 3, Maximum = 20, Default = 8, Callback = function(_o5982)
  end}, "WriteHere")
  Sections[_o5937]:Dropdown({Name = "Legit Playstyle", Multi = false, Search = true, Required = true, Options = {"Aggressive", "Passive", "Idle", "Scared", "Hacker"}, Default = 2, Callback = function(_o5983)
  end}, "WriteHere")
  Sections[_o5937]:Dropdown({Name = "Legit Enabled Patterns", Multi = true, Required = false, Options = {"Spins", "Helix", "Confident"}, Default = {}, Callback = function(_o5984)
  end}, "WriteHere")
  Sections[_o5937]:Divider()
  Sections[_o5937]:SubLabel({Text = "Manual Controls"})
  Sections[_o5937]:Button({Name = "Teleport to Ball", Callback = function()
    BlueLockUtility:TeleportToBall(false)
  end}, "WriteHere")
  Sections[_o5937]:Button({Name = "Teleport to Goal", Callback = function()
    BlueLockUtility:TeleportToGoal()
  end}, "WriteHere")
  Sections[_o5937]:Button({Name = "Slide Tackle", Callback = function()
    BlueLockUtility:SlideTackle()
  end}, "WriteHere")
  Sections[_o5937]:Button({Name = "Shoot Ball", Callback = function()
    BlueLockUtility:SmartShootBall()
  end}, "WriteHere")
end
_o5823["Games/Blue Lock Rivals/Features/Style Selector.lua"] = function(...)
  local _o5985 = "Style Selector"
  Sections[_o5985]:Button({Name = "Set Style", Callback = function()
    BlueLockUtility:SetStyle(Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Style_Selection"]:GetOptions()))
  end}, "WriteHere")
  Sections[_o5985]:Button({Name = "Set Custom Style", Callback = function()
    local _o5986 = NonomyLibrary:ReturnFeatures()["Custom_Style_Name"]:GetInput()
    if _o5986 and _o5986 ~= "" then
      BlueLockUtility:SetStyle(_o5986)
    end
  end}, "WriteHere")
  Sections[_o5985]:Divider()
  Sections[_o5985]:Dropdown({Name = "Style Selection", Search = true, Multi = false, Required = true, Options = BlueLockUtility.ReturnStyles(), Default = 1, Callback = function(_o5987)
  end}, "WriteHere")
  Sections[_o5985]:Input({Name = "Custom Style Name", Placeholder = "Enter custom style name", AcceptedCharacters = "All", Callback = function(_o5988)
  end}, "WriteHere")
end
_o5823["Games/Blue Lock Rivals/Library/BlueLockUtility.lua"] = function(...)
  local _o5989 = {}
  _o5989.Shared = Services.ReplicatedStorage.Shared
  _o5989.Packages = Services.ReplicatedStorage.Packages
  _o5989.FlowData = require(_o5989.Shared.Flows)
  _o5989.StyleData = require(_o5989.Shared.PlrStyles)
  _o5989.PlayerStats = Utility:GetPlayer():WaitForChild("PlayerStats")
  function _o5989.ReturnFlows()
    local _o5990 = {}
    for _o5991, _o5992 in pairs(_o5989.FlowData) do
      table.insert(_o5990, _o5991)
    end
    return _o5990
  end
  function _o5989.ReturnStyles()
    local _o5993 = {}
    for _o5994, _o5995 in pairs(_o5989.StyleData) do
      table.insert(_o5993, _o5994)
    end
    return _o5993
  end
  function _o5989.ReturnCurrentStyle()
    return _o5989.PlayerStats.Style.Value
  end
  function _o5989.ReturnCurrentFlow()
    return _o5989.PlayerStats.Flow.Value
  end
  function _o5989.SpinFlow(_o5996)
    _o5989.FindFlowService():WaitForChild("RF"):WaitForChild("SpinFlow"):InvokeServer(_o5996)
  end
  function _o5989.SpinStyle(_o5997)
    _o5989.FindStyleService():WaitForChild("RF"):WaitForChild("SpinStyle"):InvokeServer(_o5997)
  end
  function _o5989.FindFlowService()
    return _o5989.Packages:FindFirstChild("FlowService", true)
  end
  function _o5989.FindStyleService()
    return _o5989.Packages:FindFirstChild("StyleService", true)
  end
  function _o5989.IsInGame(_o5998)
    return Services.ReplicatedStorage.GameValues.State.Value == "Playing"
  end
  function _o5989.IsScored(_o5999)
    return Services.ReplicatedStorage.GameValues.Scored.Value
  end
  function _o5989.IsVisitor(_o6000)
    return Utility:GetPlayer().Team.Name == "Visitor"
  end
  function _o5989.GetFootball(_o6001)
    return Services.Workspace:FindFirstChild("Football")
  end
  function _o5989.GetGoals(_o6002)
    local _o6003 = Services.Workspace.Goals
    return _o6003.Away, _o6003.Home
  end
  function _o5989.GetPlayerTeamGoal(_o6004)
    local _o6005, _o6006 = _o6004:GetGoals()
    return Utility:GetPlayer().Team.Name == "Away" and _o6005 or _o6006
  end
  function _o5989.GetOpponentTeamGoal(_o6007)
    local _o6008, _o6009 = _o6007:GetGoals()
    return Utility:GetPlayer().Team.Name == "Away" and _o6009 or _o6008
  end
  function _o5989.JoinGame(_o6010)
    if not _o6010:IsVisitor() then
      return
    end
    for _o6011, _o6012 in ipairs(Services.ReplicatedStorage.Teams:GetDescendants()) do
      if _o6012:IsA("ObjectValue") and _o6012.Value == nil then
        local _o6013 = {string.sub(_o6012.Parent.Name, 1, #_o6012.Parent.Name - 4), _o6012.Name}
        Services.ReplicatedStorage.Packages.Knit.Services.TeamService.RE.Select:FireServer(unpack(_o6013))
      end
    end
  end
  function _o5989.HasBall(_o6014)
    local _o6015 = Utility:GetCharacter()
    return _o6015 and _o6015:FindFirstChild("Football")
  end
  function _o5989.GetBallDistance(_o6016)
    local _o6017, _o6018 = _o6016:GetFootball(), Utility:GetHumanoidRootPart()
    if _o6017 and _o6018 then
      return (_o6017.Position - _o6018.Position).Magnitude
    end
    return math.huge
  end
  function _o5989.TeleportToBall(_o6019, _o6020)
    local _o6021, _o6022 = _o6019:GetFootball(), Utility:GetHumanoidRootPart()
    if _o6021 and _o6022 then
      local _o6023 = CFrame.new(_o6021.Position.X, 9, _o6021.Position.Z)
      if _o6020 then
        local _o6024 = TweenInfo.new(0.25, Enum.EasingStyle.Linear)
        local _o6025 = Services.TweenService:Create(_o6022, _o6024, {CFrame = _o6023})
        _o6025:Play()
      else
        _o6022:PivotTo(_o6023)
      end
    end
  end
  function _o5989.TeleportToGoal(_o6026)
    local _o6027, _o6028 = _o6026:GetPlayerTeamGoal(), Utility:GetHumanoidRootPart()
    if _o6027 and _o6028 then
      _o6028:PivotTo(_o6027.CFrame)
    end
  end
  function _o5989.SlideTackle(_o6029)
    local _o6030 = Services.ReplicatedStorage.Packages.Knit.Services.BallService.RE.Slide
    _o6030:FireServer()
  end
  function _o5989.ShootBall(_o6031, _o6032, _o6033)
    local _o6034 = Services.ReplicatedStorage.Packages.Knit.Services.BallService.RE.Shoot
    _o6032 = _o6032 or 60
    _o6033 = _o6033 or Vector3.new(-0.69762647151947021, -0.39053446054458618, -0.60066646337509155)
    _o6034:FireServer(_o6032, nil, nil, _o6033)
  end
  function _o5989.StealFromPlayers(_o6035, _o6036)
    Utility:GetCharacter()
    local _o6037 = Utility:GetHumanoidRootPart()
    for _o6038, _o6039 in ipairs(Services.Players:GetPlayers()) do
      if _o6039 ~= Utility:GetPlayer() and _o6039.Team ~= Utility:GetPlayer().Team then
        local _o6040 = _o6039.Character
        local _o6041, _o6042 = _o6040 and _o6040:FindFirstChild("Football"), _o6040 and _o6040:FindFirstChild("HumanoidRootPart")
        if _o6041 and _o6042 and _o6037 then
          local _o6043 = _o6041.CFrame * CFrame.new(0, 3, 0)
          if _o6036 then
            local _o6044 = TweenInfo.new(1, Enum.EasingStyle.Linear)
            local _o6045 = Services.TweenService:Create(_o6037, _o6044, {CFrame = _o6043})
            _o6045:Play()
          else
            _o6037:PivotTo(_o6043)
          end
          _o6035:SlideTackle()
          break
        end
      end
    end
  end
  function _o5989.TeleportBallToGoal(_o6046)
    local _o6047, _o6048, _o6049 = _o6046:GetFootball(), _o6046:GetPlayerTeamGoal(), Utility:GetCharacter()
    if _o6047 and _o6048 and _o6047.Char.Value == _o6049 then
      if _o6047:FindFirstChild("BodyVelocity") then
        _o6047.BodyVelocity:Destroy()
      end
      local _o6050 = Instance.new("BodyVelocity")
      _o6050.Velocity = Vector3.new(0, 0, 0)
      _o6050.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
      _o6050.Parent = _o6047
      _o6047.CFrame = _o6048.CFrame
      task.delay(0.10000000000000001, function()
        _o6050:Destroy()
      end)
    end
  end
  function _o5989.SetStyle(_o6051, _o6052)
    local _o6053 = Utility:GetPlayer()
    if _o6053 and _o6053:FindFirstChild("PlayerStats") and _o6053.PlayerStats:FindFirstChild("Style") then
      _o6053.PlayerStats.Style.Value = _o6052
    end
  end
  function _o5989.SetFlow(_o6054, _o6055)
    local _o6056 = Utility:GetPlayer()
    if _o6056 and _o6056:FindFirstChild("PlayerStats") and _o6056.PlayerStats:FindFirstChild("Flow") then
      _o6056.PlayerStats.Flow.Value = _o6055
    end
  end
  function _o5989.GetPlayerStats(_o6057)
    local _o6058, _o6059 = Utility:GetPlayer(), {}
    if _o6058 and _o6058:FindFirstChild("ProfileStats") then
      local _o6060 = _o6058.ProfileStats
      _o6059.EventCurrency = _o6060.EventCurrency.Value
      _o6059.Experience = _o6060.Exp.Value
      _o6059.FlowSpins = _o6060.FlowSpins.Value
      _o6059.LuckySpins = _o6060.GachaLuckySpins.Value
      _o6059.GachaSpins = _o6060.GachaSpins.Value
      _o6059.Level = _o6060.Level.Value
      _o6059.Money = _o6060.Money.Value
      _o6059.Spins = _o6060.Spins.Value
      _o6059.SpinwheelSpins = _o6060.SpinwheelSpins.Value
    end
    if _o6058 and _o6058:FindFirstChild("PlayerStats") then
      local _o6061 = _o6058.PlayerStats
      _o6059.FlowBar = _o6061.FlowBar.Value
      _o6059.AwakeningBar = _o6061.AwakeningBar.Value
      _o6059.Flow = _o6061.Flow.Value
      _o6059.FlowRNG = _o6061.FlowRNG.Value
      _o6059.HasShot = _o6061.HasShot.Value
      _o6059.InAwakening = _o6061.InAwakening.Value
      _o6059.InFlow = _o6061.InFlow.Value
      _o6059.LastEventJoin = _o6061.LastEventJoin.Value
      _o6059.LastJoin = _o6061.LastJoin.Value
      _o6059.PlayTimer = _o6061.PlayTimer.Value
      _o6059.Stamina = _o6061.Stamina.Value
      _o6059.Style = _o6061.Style.Value
    end
    if _o6058 and _o6058:FindFirstChild("GameStats") then
      local _o6062 = _o6058.GameStats
      _o6059.Assists = _o6062.Assists.Value
      _o6059.Goals = _o6062.Goals.Value
      _o6059.Ping = _o6062.Ping.Value
      _o6059.Points = _o6062.Points.Value
      _o6059.Saves = _o6062.Saves.Value
      _o6059.Steals = _o6062.Steals.Value
    end
    return _o6059
  end
  function _o5989.CreateESPPart(_o6063, _o6064, _o6065, _o6066)
    local _o6067 = Instance.new("BoxHandleAdornment")
    _o6067.Name = "ESP"
    _o6067.Size = _o6065
    _o6067.Color3 = _o6066
    _o6067.AlwaysOnTop = true
    _o6067.ZIndex = 5
    _o6067.Transparency = 0
    _o6067.Adornee = _o6064
    _o6067.Parent = _o6064
    return _o6067
  end
  function _o5989.GetTracerOrigin(_o6068)
    local _o6069 = Utility:GetHumanoidRootPart()
    if not _o6069 then
      return nil
    end
    local _o6070 = _o6069:FindFirstChild("TracerOrigin")
    if _o6070 then
      return _o6070
    end
    local _o6071 = Instance.new("Attachment")
    _o6071.Name = "TracerOrigin"
    _o6071.Parent = _o6069
    return _o6071
  end
  function _o5989.CreateTracer(_o6072, _o6073)
    local _o6074 = _o6072:GetTracerOrigin()
    if not _o6074 then
      return nil
    end
    local _o6075 = Instance.new("Attachment")
    _o6075.Parent = _o6073
    local _o6076 = Instance.new("Beam")
    _o6076.AlwaysOnTop = true
    _o6076.Name = "Tracer"
    _o6076.FaceCamera = true
    _o6076.Width0 = 0.20000000000000001
    _o6076.Width1 = 0.20000000000000001
    _o6076.Color = ColorSequence.new(Color3.fromRGB(255, 165, 0))
    _o6076.Attachment0 = _o6075
    _o6076.Attachment1 = _o6074
    _o6076.Parent = _o6073
    return _o6076
  end
  function _o5989.ClearESP(_o6077)
    local _o6078 = _o6077:GetFootball()
    if _o6078 then
      local _o6079, _o6080, _o6081 = _o6078:FindFirstChild("ESP"), _o6078:FindFirstChild("Tracer"), _o6078:FindFirstChild("Attachment")
      if _o6079 then
        _o6079:Destroy()
      end
      if _o6080 then
        _o6080:Destroy()
      end
      if _o6081 then
        _o6081:Destroy()
      end
    end
    for _o6082, _o6083 in pairs(Services.Players:GetPlayers()) do
      if _o6083.Character then
        local _o6084 = _o6083.Character:FindFirstChild("HumanoidRootPart")
        if _o6084 then
          local _o6085 = _o6084:FindFirstChild("ESP")
          if _o6085 then
            _o6085:Destroy()
          end
          local _o6086 = _o6084:FindFirstChild("TracerOrigin")
          if _o6086 then
            _o6086:Destroy()
          end
        end
      end
    end
  end
  function _o5989.DisableAbilityCooldown(_o6087)
    local _o6088, _o6089 = require(Services.ReplicatedStorage.Controllers.AbilityController), require(Services.ReplicatedStorage.Controllers.AbilityController.LegacyFunctions)
    local _o6090 = _o6088.legacy
    if not _o6090._OriginalAbilityCooldown then
      _o6090._OriginalAbilityCooldown = _o6090.AbilityCooldown
    end
    if not _o6089._OriginalAbilityCooldown then
      _o6089._OriginalAbilityCooldown = _o6089.AbilityCooldown
    end
    _o6090.AbilityCooldown = function(_o6091, _o6092, _o6093, ...)
      return _o6090._OriginalAbilityCooldown(_o6091, _o6092, 0, ...)
    end
    _o6089.AbilityCooldown = function(_o6094, _o6095, _o6096, _o6097, _o6098)
      return _o6089._OriginalAbilityCooldown(_o6094, _o6095, _o6096, 0, _o6098)
    end
    _o6090.AbilityOne = 0
    _o6090.AbilityTwo = 0
    _o6090.AbilityThree = 0
  end
  function _o5989.RestoreAbilityCooldown(_o6099)
    local _o6100, _o6101 = require(Services.ReplicatedStorage.Controllers.AbilityController), require(Services.ReplicatedStorage.Controllers.AbilityController.LegacyFunctions)
    local _o6102 = _o6100.legacy
    if _o6102._OriginalAbilityCooldown then
      _o6102.AbilityCooldown = _o6102._OriginalAbilityCooldown
      _o6102._OriginalAbilityCooldown = nil
    end
    if _o6101._OriginalAbilityCooldown then
      _o6101.AbilityCooldown = _o6101._OriginalAbilityCooldown
      _o6101._OriginalAbilityCooldown = nil
    end
  end
  function _o5989.EnsureStaminaBlock(_o6103)
    if _o5989._OriginalNamecall then
      return
    end
    local _o6104, _o6105 = Services.ReplicatedStorage.Packages.Knit.Services.StaminaService.RE.DecreaseStamina, nil
    _o6105 = hookmetamethod(game, "__namecall", newcclosure(function(_o6106, ...)
      local _o6107 = getnamecallmethod()
      if _o6106 == _o6104 and _o6107 == "FireServer" then
        return
      end
      return _o6105(_o6106, ...)
    end))
    _o5989._OriginalNamecall = _o6105
  end
  function _o5989.RestoreStaminaBlock(_o6108)
    if _o5989._OriginalNamecall then
      hookmetamethod(game, "__namecall", _o5989._OriginalNamecall)
    end
    _o5989._OriginalNamecall = nil
  end
  function _o5989.GrabBall(_o6109)
    local _o6110 = Services.ReplicatedStorage.Packages.Knit.Services.BallService.RE.GOD_GrabBall
    _o6110:FireServer()
  end
  function _o5989.SetTargetRollStyle(_o6111)
    _o5989.FindStyleService():WaitForChild("RF"):WaitForChild("SetTargetRollStyle"):InvokeServer(_o6111)
  end
  function _o5989.SetTargetRollFlow(_o6112)
    _o5989.FindFlowService():WaitForChild("RF"):WaitForChild("SetTargetRollStyle"):InvokeServer(_o6112)
  end
  function _o5989.PredictBallPosition(_o6113, _o6114)
    local _o6115 = _o6113:GetFootball()
    if _o6115 then
      local _o6116 = _o6115.Velocity.Unit
      return _o6115.Position + _o6116 * (_o6114 or 2)
    end
    return nil
  end
  function _o5989.GetClosestPlayer(_o6117)
    local _o6118, _o6119, _o6120 = Utility:GetHumanoidRootPart(), nil, math.huge
    for _o6121, _o6122 in pairs(Services.Players:GetPlayers()) do
      if _o6122 ~= Utility:GetPlayer() and _o6122.Character then
        local _o6123 = _o6122.Character:FindFirstChild("HumanoidRootPart")
        if _o6123 and _o6118 then
          local _o6124 = (_o6123.Position - _o6118.Position).Magnitude
          if _o6124 < _o6120 then
            _o6120 = _o6124
            _o6119 = _o6122
          end
        end
      end
    end
    return _o6119, _o6120
  end
  _o5989.FarmState = {LastAction = 0, ActionCooldown = 0.5, CurrentPhase = "idle", StealAttempts = 0, MaxStealAttempts = 3, LastPositionCheck = 0, StuckCounter = 0, LastPosition = nil, LastShootTime = 0}
  _o5989.LegitState = {CurrentTarget = nil, LastIdleTime = 0, IdleDuration = 0, LastActionTime = 0, ReactionDelay = 0.29999999999999999, IsPositioning = false, BlockedLocations = {}, BlockedTime = {}, LastMovementPattern = 0, CurrentPlaystyle = "Passive"}
  _o5989.FarmConfig = {SmartStealing = true, PredictiveShooting = true, AntiStuck = true, SafeDistance = 10, OptimalShootDistance = 30, StealRange = 50}
  function _o5989.CanPerformAction(_o6125)
    return tick() - _o6125.FarmState.LastAction >= _o6125.FarmState.ActionCooldown
  end
  function _o5989.UpdateAction(_o6126)
    _o6126.FarmState.LastAction = tick()
  end
  function _o5989.IsStuck(_o6127)
    local _o6128 = Utility:GetHumanoidRootPart()
    if not _o6128 then
      return false
    end
    local _o6129 = tick()
    if _o6129 - _o6127.FarmState.LastPositionCheck < 2 then
      return false
    end
    if _o6127.FarmState.LastPosition then
      local _o6130 = (_o6128.Position - _o6127.FarmState.LastPosition).Magnitude
      if _o6130 < 2 then
        _o6127.FarmState.StuckCounter = _o6127.FarmState.StuckCounter + 1
      else
        _o6127.FarmState.StuckCounter = 0
      end
    end
    _o6127.FarmState.LastPosition = _o6128.Position
    _o6127.FarmState.LastPositionCheck = _o6129
    return _o6127.FarmState.StuckCounter >= 3
  end
  function _o5989.ResetStuckCounter(_o6131)
    _o6131.FarmState.StuckCounter = 0
    _o6131.FarmState.LastPosition = nil
  end
  function _o5989.SmartTeleportToBall(_o6132, _o6133)
    local _o6134, _o6135 = _o5989:GetFootball(), Utility:GetHumanoidRootPart()
    if not _o6134 or not _o6135 then
      return false
    end
    local _o6136, _o6137 = _o6134.Velocity.Magnitude, _o6134.Position
    if _o6132.FarmConfig.PredictiveShooting and _o6136 > 5 then
      local _o6138 = (_o6134.Position - _o6135.Position).Magnitude
      local _o6139 = _o6138 / 50
      _o6137 = _o6134.Position + _o6134.Velocity * _o6139
    end
    local _o6140 = CFrame.new(_o6137.X, 9, _o6137.Z)
    if _o6133 then
      local _o6141 = (_o6135.Position - _o6137).Magnitude
      local _o6142 = math.clamp(_o6141 / 100, 0.14999999999999999, 0.5)
      local _o6143 = TweenInfo.new(_o6142, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
      local _o6144 = Services.TweenService:Create(_o6135, _o6143, {CFrame = _o6140})
      _o6144:Play()
    else
      _o6135:PivotTo(_o6140)
    end
    return true
  end
  function _o5989.SmartStealBall(_o6145, _o6146)
    local _o6147 = Utility:GetHumanoidRootPart()
    if not _o6147 then
      return false
    end
    local _o6148, _o6149 = nil, math.huge
    for _o6150, _o6151 in ipairs(Services.Players:GetPlayers()) do
      if _o6151 ~= Utility:GetPlayer() and _o6151.Team ~= Utility:GetPlayer().Team then
        local _o6152 = _o6151.Character
        local _o6153, _o6154 = _o6152 and _o6152:FindFirstChild("Football"), _o6152 and _o6152:FindFirstChild("HumanoidRootPart")
        if _o6153 and _o6154 then
          local _o6155 = (_o6154.Position - _o6147.Position).Magnitude
          if _o6155 < _o6149 and _o6155 <= _o6145.FarmConfig.StealRange then
            _o6149 = _o6155
            _o6148 = {HRP = _o6154, Football = _o6153}
          end
        end
      end
    end
    if _o6148 then
      local _o6156 = _o6148.Football.CFrame * CFrame.new(0, 3, 0)
      if _o6146 then
        local _o6157 = TweenInfo.new(0.29999999999999999, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
        local _o6158 = Services.TweenService:Create(_o6147, _o6157, {CFrame = _o6156})
        _o6158:Play()
        task.wait(0.25)
      else
        _o6147:PivotTo(_o6156)
        task.wait(0.050000000000000003)
      end
      _o5989:SlideTackle()
      return true
    end
    return false
  end
  function _o5989.SmartShootBall(_o6159)
    local _o6160, _o6161, _o6162 = _o5989:GetFootball(), _o5989:GetOpponentTeamGoal(), Utility:GetHumanoidRootPart()
    if not _o6160 or not _o6161 or not _o6162 then
      return false
    end
    local _o6163, _o6164 = (_o6161.Position - _o6162.Position).Magnitude, (_o6161.Position - _o6162.Position).Unit
    local _o6165, _o6166 = math.clamp(_o6163 * 0.80000000000000004, 40, 100), Vector3.new(math.random(-10, 10) / 100, math.random(-5, 5) / 100, math.random(-10, 10) / 100)
    local _o6167 = (_o6164 + _o6166).Unit
    _o5989:ShootBall(_o6165, _o6167)
    _o6159.FarmState.LastShootTime = tick()
    return true
  end
  function _o5989.GetLegitPlaystyle(_o6168, _o6169)
    return BladeLibrary.PlaystyleConfig[_o6169] or BladeLibrary.PlaystyleConfig.Passive
  end
  function _o5989.LegitMovement(_o6170, _o6171, _o6172, _o6173, _o6174)
    local _o6175, _o6176, _o6177 = Utility:GetCharacter(), Utility:GetHumanoid(), Utility:GetHumanoidRootPart()
    if not _o6176 or not _o6177 then
      return
    end
    local _o6178 = tick()
    for _o6179, _o6180 in pairs(_o6170.LegitState.BlockedTime) do
      if _o6178 - _o6180 > 15 then
        _o6170.LegitState.BlockedLocations[_o6179] = nil
        _o6170.LegitState.BlockedTime[_o6179] = nil
      end
    end
    if math.random() < _o6171.IdleChance then
      _o6170.LegitState.LastIdleTime = _o6178
      _o6170.LegitState.IdleDuration = math.random(1, 3)
    end
    if _o6178 - _o6170.LegitState.LastIdleTime < _o6170.LegitState.IdleDuration then
      if math.random() < 0.29999999999999999 then
        local _o6181 = math.rad(math.random(-45, 45))
        _o6177.CFrame = _o6177.CFrame * CFrame.Angles(0, _o6181, 0)
      end
      return
    end
    local _o6182 = BladeLibrary.GetNearestPlayer(_o6175, _o6171.DetectionRadius)
    if _o6182 then
      if _o6171.ChaseBehavior then
        _o6170.LegitState.CurrentTarget = _o6182.Position
      elseif _o6171.AvoidPlayers then
        local _o6183 = (_o6177.Position - _o6182.Position).Unit
        _o6170.LegitState.CurrentTarget = _o6177.Position + _o6183 * 80
      end
    else
      if not _o6170.LegitState.CurrentTarget or (_o6177.Position - _o6170.LegitState.CurrentTarget).Magnitude < 8 then
        local _o6184, _o6185 = nil, 0
        while not _o6184 and _o6185 < 10 do
          local _o6186 = BladeLibrary.GetRandomPosition(_o6172)
          _o6184 = _o6177.Position + _o6186
          local _o6187 = math.floor(_o6184.X / 10) .. "," .. math.floor(_o6184.Z / 10)
          if _o6170.LegitState.BlockedLocations[_o6187] then
            _o6184 = nil
          end
          _o6185 = _o6185 + 1
        end
        if _o6184 then
          _o6170.LegitState.CurrentTarget = _o6184
        end
      end
    end
    if _o6170.LegitState.CurrentTarget then
      _o6176:MoveTo(_o6170.LegitState.CurrentTarget)
      local _o6188 = _o6177.Position
      task.wait(0.14999999999999999)
      local _o6189 = _o6177.Position
      local _o6190 = (_o6189 - _o6188).Magnitude
      if _o6190 < 0.29999999999999999 and (_o6177.Position - _o6170.LegitState.CurrentTarget).Magnitude > 8 then
        local _o6191 = math.floor(_o6170.LegitState.CurrentTarget.X / 10) .. "," .. math.floor(_o6170.LegitState.CurrentTarget.Z / 10)
        _o6170.LegitState.BlockedLocations[_o6191] = true
        _o6170.LegitState.BlockedTime[_o6191] = _o6178
        _o6170.LegitState.CurrentTarget = nil
      end
    end
    local _o6192 = _o6176:GetState() ~= Enum.HumanoidStateType.Jumping and _o6176:GetState() ~= Enum.HumanoidStateType.Flying and _o6176:GetState() ~= Enum.HumanoidStateType.Freefall
    if math.random() < _o6171.JumpChance and _o6192 then
      _o6176:ChangeState(Enum.HumanoidStateType.Jumping)
    end
    if _o6174 and math.random() < _o6171.PatternChance then
      if _o6178 - _o6170.LegitState.LastMovementPattern > _o6173 then
        if #_o6174 > 0 then
          local _o6193 = _o6174[math.random(1, #_o6174)]
          BladeLibrary.PerformPattern(_o6175, _o6193)
          _o6170.LegitState.LastMovementPattern = _o6178
        end
      end
    end
  end
  function _o5989.LegitBallInteraction(_o6194)
    local _o6195, _o6196, _o6197 = _o5989:GetFootball(), Utility:GetHumanoidRootPart(), Utility:GetCharacter()
    if not _o6195 or not _o6196 then
      return
    end
    local _o6198, _o6199 = tick(), _o5989:GetBallDistance()
    if _o6198 - _o6194.LegitState.LastActionTime < _o6194.LegitState.ReactionDelay then
      return
    end
    if _o6199 < 30 and not _o6195.Anchored and _o6195.Char.Value ~= _o6197 then
      local _o6200 = Utility:GetHumanoid()
      if _o6200 then
        _o6200:MoveTo(_o6195.Position)
        _o6194.LegitState.LastActionTime = _o6198
        _o6194.LegitState.ReactionDelay = math.random(20, 40) / 100
      end
    end
    for _o6201, _o6202 in ipairs(Services.Players:GetPlayers()) do
      if _o6202 ~= Utility:GetPlayer() and _o6202.Team ~= Utility:GetPlayer().Team then
        local _o6203 = _o6202.Character
        local _o6204, _o6205 = _o6203 and _o6203:FindFirstChild("Football"), _o6203 and _o6203:FindFirstChild("HumanoidRootPart")
        if _o6204 and _o6205 and _o6196 then
          local _o6206 = (_o6205.Position - _o6196.Position).Magnitude
          if _o6206 < 15 then
            local _o6207 = Utility:GetHumanoid()
            if _o6207 then
              _o6207:MoveTo(_o6205.Position)
              task.wait(0.10000000000000001)
              _o5989:SlideTackle()
              _o6194.LegitState.LastActionTime = _o6198
              _o6194.LegitState.ReactionDelay = math.random(30, 50) / 100
              break
            end
          end
        end
      end
    end
    if _o5989:HasBall() then
      local _o6208 = _o5989:GetOpponentTeamGoal()
      if _o6208 then
        local _o6209 = (_o6208.Position - _o6196.Position).Magnitude
        if _o6209 > 40 then
          local _o6210 = Utility:GetHumanoid()
          if _o6210 then
            local _o6211 = (_o6208.Position - _o6196.Position).Unit
            local _o6212 = _o6196.Position + _o6211 * 20
            _o6210:MoveTo(_o6212)
          end
        else
          task.wait(math.random(10, 30) / 100)
          _o5989:ShootBall()
          _o6194.LegitState.LastActionTime = _o6198
          _o6194.LegitState.ReactionDelay = math.random(50, 80) / 100
        end
      end
    end
  end
  return _o5989
end
_o5823["Games/Blue Lock Rivals/Loader.lua"] = function(...)
  return function(_o6213)
    local _o6214 = {MainTabGroup = _o6213:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o6213:TabGroup({Name = "Player"}), ThirdTabGroup = _o6213:TabGroup({Name = "Utilities"}), FourthTabGroup = _o6213:TabGroup({Name = "Settings"})}
    local _o6215 = {AutoPlay = _o6214.MainTabGroup:Tab({Name = "Auto Play", Image = "rbxassetid://10709782230"}), Styles = _o6214.MainTabGroup:Tab({Name = "Styles", Image = "rbxassetid://104472628475842"}), Player = _o6214.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o6214.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o6214.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o6214.SecondaryTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o6214.SecondaryTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), Server = _o6214.ThirdTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o6214.ThirdTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o6214.FourthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o6214.FourthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o6216 = {["Level Auto Farm"] = _o6215.AutoPlay:Section({Side = "Left"}), ["Ability Cheats"] = _o6215.AutoPlay:Section({Side = "Left"}), ["Auto Goal Keeper"] = _o6215.AutoPlay:Section({Side = "Right"}), ["Ball Aimbot"] = _o6215.AutoPlay:Section({Side = "Right"}), ["Auto Spin"] = _o6215.Styles:Section({Side = "Left"}), ["Style Selector"] = _o6215.Styles:Section({Side = "Right"}), ["Flow Selector"] = _o6215.Styles:Section({Side = "Right"}), ["Client Movement"] = _o6215.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o6215.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o6215.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o6215.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o6215.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Core Visuals"] = _o6215.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o6215.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o6215.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Player Flinging"] = _o6215.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o6215.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o6215.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o6215.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o6215.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o6215.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o6215.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o6215.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o6215.Preferences:Section({Side = "Right"}), ["Session"] = _o6215.Server:Section({Side = "Left"}), ["Server Information"] = _o6215.Server:Section({Side = "Left"}), ["Player Information"] = _o6215.Server:Section({Side = "Left"}), ["Staff Watch"] = _o6215.Server:Section({Side = "Right"}), ["Server Logs"] = _o6215.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o6215.Server:Section({Side = "Right"}), ["Developer Mode"] = _o6215.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o6215.Debug:Section({Side = "Right"}), ["Log Reports"] = _o6215.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o6215.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o6215.Settings:Section({Side = "Right"})}
    return {TabGroups = _o6214, AvailableTabs = _o6215, Sections = _o6216}
  end
end
_o5823["Games/Blue Lock Rivals/Pre.lua"] = function(...)
  getgenv().BlueLockUtility = require("Games/Blue Lock Rivals/Library/BlueLockUtility.lua")
end
if type(_o5821) == "function" then
  _o5821(_o5823, _o5822, _o5824, _o5825)
end
return true
