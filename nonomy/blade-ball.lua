local _o5053 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o5054 = {}
local _o5055 = {}
local _o5056 = {["Games/Blade Ball/Features/AI Player.lua"] = "AI Player", ["Games/Blade Ball/Features/Ability ESP.lua"] = "Ability ESP", ["Games/Blade Ball/Features/Auto Claim Rewards.lua"] = "Auto Claim Rewards", ["Games/Blade Ball/Features/Auto Parry.lua"] = "Auto Parry", ["Games/Blade Ball/Features/Unlock All.lua"] = "Unlock All", ["Games/Blade Ball/Features/Visualizer.lua"] = "Visualizer"}
local _o5057 = {["Games/Blade Ball/Features/AI Player.lua"] = {}, ["Games/Blade Ball/Features/Ability ESP.lua"] = {}, ["Games/Blade Ball/Features/Auto Claim Rewards.lua"] = {"firesignal"}, ["Games/Blade Ball/Features/Auto Parry.lua"] = {}, ["Games/Blade Ball/Features/Unlock All.lua"] = {"getconnections"}, ["Games/Blade Ball/Features/Visualizer.lua"] = {}}
_o5055["Games/Blade Ball/Features/AI Player.lua"] = function(...)
  local _o5058, _o5059 = "AI Player", {CurrentTarget = nil, TargetSetTime = 0, LastTurnTime = 0, IdleTargetAngle = 0, IsIdle = false, IdleUntil = 0, LastIdleRoll = 0, BlockedLocations = {}, BlockedTime = {}, LastStuckPosition = nil, LastStuckCheck = 0, LastPatternTime = 0, LastJumpRoll = 0, Busy = false, LastCharacter = nil, BaselineWalkSpeed = 16, AvoidZones = {}, LastZoneScan = 0}
  Sections[_o5058]:Toggle({Name = "Enable AI Player", KeybindEnabled = true, Default = false, Callback = function(_o5060)
    if not _o5060 then
      Utility:KillMaidInstance("AIPlayerLoop")
      Utility:KillMaidInstance("AIPatternAction")
      local _o5061 = Utility:GetHumanoid()
      if _o5061 then
        _o5061.WalkSpeed = _o5059.BaselineWalkSpeed
      end
      _o5059.CurrentTarget = nil
      _o5059.IsIdle = false
      _o5059.Busy = false
      _o5059.LastCharacter = nil
      _o5059.BlockedLocations = {}
      _o5059.BlockedTime = {}
      return
    end
    Maid.AIPlayerLoop = Services.RunService.Heartbeat:Connect(function()
      if _o5059.Busy then
        return
      end
      local _o5062, _o5063, _o5064 = Utility:GetCharacterTimeout(), Utility:GetCharacterTimeout() and Utility:GetHumanoid(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if not _o5063 or not _o5064 then
        return
      end
      if _o5059.LastCharacter ~= _o5062 then
        _o5059.LastCharacter = _o5062
        _o5059.BaselineWalkSpeed = _o5063.WalkSpeed
      end
      local _o5065, _o5066 = NonomyLibrary:ReturnFeatures(), tick()
      local _o5067 = _o5065["Use_Playstyles"].State
      local _o5068, _o5069 = _o5067 and (BladeLibrary.PlaystyleConfig[_o5065["AI_Playstyle"]:GetSelected()] or BladeLibrary.PlaystyleConfig.Passive) or nil, _o5065["AI_Movement_Speed_Multiplier"]:GetValue()
      local _o5070 = _o5059.BaselineWalkSpeed * (_o5067 and _o5068.MoveSpeed or 1)
      _o5063.WalkSpeed = _o5070 * _o5069
      for _o5071, _o5072 in pairs(_o5059.BlockedTime) do
        if _o5066 - _o5072 > 10 then
          _o5059.BlockedLocations[_o5071] = nil
          _o5059.BlockedTime[_o5071] = nil
        end
      end
      if _o5066 - _o5059.LastZoneScan > 5 then
        _o5059.LastZoneScan = _o5066
        _o5059.AvoidZones = BladeLibrary.FindInteractiveAvoidZones()
      end
      if not _o5059.IsIdle and _o5066 - _o5059.LastIdleRoll > 1 then
        _o5059.LastIdleRoll = _o5066
        local _o5073 = _o5067 and _o5068.IdleChance or 0.14999999999999999
        if _o5073 > 0 and math.random() < _o5073 then
          _o5059.IsIdle = true
          _o5059.IdleUntil = _o5066 + math.random(2, 5)
        end
      end
      if _o5059.IsIdle then
        if _o5066 > _o5059.IdleUntil then
          _o5059.IsIdle = false
        else
          if _o5066 - _o5059.LastTurnTime > _o5065["AI_Turn_Cooldown"]:GetValue() then
            _o5059.LastTurnTime = _o5066
            local _o5074, _o5075 = _o5064.CFrame:ToOrientation()
            _o5059.IdleTargetAngle = _o5075 + math.rad(math.random(-150, 150))
          end
          BladeLibrary.TurnTowards(_o5064, _o5059.IdleTargetAngle, 0.050000000000000003)
          return
        end
      end
      local _o5076 = _o5067 and BladeLibrary.GetNearestPlayer(_o5062, _o5068.DetectionRadius) or nil
      if _o5076 then
        if _o5068.ChaseBehavior then
          _o5059.CurrentTarget = _o5076.Position
        elseif _o5068.AvoidPlayers then
          local _o5077 = (_o5064.Position - _o5076.Position).Unit
          _o5059.CurrentTarget = _o5064.Position + _o5077 * 100
        end
      else
        local _o5078 = not _o5059.CurrentTarget or (_o5064.Position - _o5059.CurrentTarget).Magnitude < 5 or _o5066 - _o5059.TargetSetTime > _o5065["AI_Target_Timeout"]:GetValue()
        if _o5078 then
          _o5059.CurrentTarget = BladeLibrary.FindRoamTarget(_o5064.Position, _o5065["AI_Roam_Radius"]:GetValue(), _o5059.BlockedLocations, _o5059.AvoidZones, 15)
          _o5059.TargetSetTime = _o5066
        end
      end
      if _o5059.CurrentTarget and _o5063.WalkSpeed > 0 then
        _o5063:MoveTo(_o5059.CurrentTarget)
      end
      if _o5065["Smart_Player"].State and _o5059.CurrentTarget then
        if _o5066 - _o5059.LastStuckCheck > 0.5 then
          local _o5079 = _o5059.LastStuckPosition and (_o5064.Position - _o5059.LastStuckPosition).Magnitude or math.huge
          if _o5079 < 1 and (_o5064.Position - _o5059.CurrentTarget).Magnitude > 5 then
            local _o5080 = BladeLibrary.GetLocationKey(_o5059.CurrentTarget)
            _o5059.BlockedLocations[_o5080] = true
            _o5059.BlockedTime[_o5080] = _o5066
            _o5059.CurrentTarget = nil
          end
          _o5059.LastStuckPosition = _o5064.Position
          _o5059.LastStuckCheck = _o5066
        end
      end
      local _o5081 = _o5063:GetState() ~= Enum.HumanoidStateType.Jumping and _o5063:GetState() ~= Enum.HumanoidStateType.Flying and _o5063:GetState() ~= Enum.HumanoidStateType.Freefall
      if _o5065["Allow_Jumps"].State and _o5081 and _o5066 - _o5059.LastJumpRoll > 1 then
        _o5059.LastJumpRoll = _o5066
        local _o5082 = _o5067 and _o5068.JumpChance or _o5065["AI_Jump_Chance"]:GetValue()
        if math.random() < _o5082 then
          _o5063:ChangeState(Enum.HumanoidStateType.Jumping)
        end
      end
      local _o5083 = _o5067 and _o5068.PatternChance or _o5065["AI_Pattern_Chance"]:GetValue()
      if _o5065["Allow_Patterns"].State and _o5066 - _o5059.LastPatternTime > _o5065["AI_Pattern_Cooldown"]:GetValue() and math.random() < _o5083 then
        local _o5084 = _o5065["Enabled_Patterns"]:GetSelected()
        if _o5084 and #_o5084 > 0 then
          _o5059.LastPatternTime = _o5066
          _o5059.Busy = true
          local _o5085 = _o5084[math.random(1, #_o5084)]
          Maid.AIPatternAction = task.spawn(function()
            BladeLibrary.PerformPattern(_o5062, _o5085)
            _o5059.Busy = false
          end)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5058]:CheckBox({Name = "Smart Player", Default = false, Callback = function(_o5086)
  end}, "WriteHere")
  Sections[_o5058]:Divider()
  Sections[_o5058]:SubLabel({Name = "Note: These are your AI Player's Settings."})
  Sections[_o5058]:CheckBox({Name = "Allow Jumps", Default = false, Callback = function(_o5087)
  end}, "WriteHere")
  Sections[_o5058]:CheckBox({Name = "Allow Patterns", Default = false, Callback = function(_o5088)
  end}, "WriteHere")
  Sections[_o5058]:Dropdown({Name = "Enabled Patterns", Multi = true, Required = false, Options = {"Spins", "Helix", "Confident"}, Default = {"Spins"}, Callback = function(_o5089)
  end}, "WriteHere")
  Sections[_o5058]:Divider()
  Sections[_o5058]:CheckBox({Name = "Use Playstyles", Default = false, Callback = function(_o5090)
  end}, "WriteHere")
  Sections[_o5058]:Dropdown({Name = "AI Playstyle", Multi = false, Required = true, Options = {"Aggressive", "Passive", "Idle", "Scared", "Hacker"}, Default = 2, Callback = function(_o5091)
  end}, "WriteHere")
  Sections[_o5058]:Divider()
  Sections[_o5058]:SubLabel({Name = "Advanced Settings"})
  Sections[_o5058]:Slider({Name = "AI Movement Speed Multiplier", DisplayMethod = "Round", Minimum = 0.10000000000000001, Maximum = 5, Default = 1, Callback = function(_o5092)
  end}, "WriteHere")
  Sections[_o5058]:Slider({Name = "AI Jump Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 1, Default = 0.20000000000000001, Callback = function(_o5093)
  end}, "WriteHere")
  Sections[_o5058]:Slider({Name = "AI Pattern Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 1, Default = 0.29999999999999999, Callback = function(_o5094)
  end}, "WriteHere")
  Sections[_o5058]:Slider({Name = "AI Pattern Cooldown", DisplayMethod = "Round", Minimum = 1, Maximum = 15, Default = 5, Callback = function(_o5095)
  end}, "WriteHere")
  Sections[_o5058]:Slider({Name = "AI Target Timeout", DisplayMethod = "Round", Minimum = 1, Maximum = 10, Default = 3, Callback = function(_o5096)
  end}, "WriteHere")
  Sections[_o5058]:Slider({Name = "AI Roam Radius", DisplayMethod = "Round", Minimum = 10, Maximum = 200, Default = 50, Callback = function(_o5097)
  end}, "WriteHere")
  Sections[_o5058]:Slider({Name = "AI Turn Cooldown", DisplayMethod = "Round", Minimum = 1, Maximum = 10, Default = 3, Callback = function(_o5098)
  end}, "WriteHere")
end
_o5055["Games/Blade Ball/Features/Ability ESP.lua"] = function(...)
  local _o5099 = "Ability ESP"
  Sections[_o5099]:Toggle({Name = "Enable Ability ESP", KeybindEnabled = true, Default = false, Callback = function(_o5100)
    if not _o5100 then
      Utility:KillMaidInstance("AbilityESPLoop")
      BladeLibrary.ClearAbilityESP()
      return
    end
    Maid.AbilityESPLoop = Services.RunService.Heartbeat:Connect(function()
      for _o5101, _o5102 in pairs(Services.Players:GetPlayers()) do
        local _o5103 = false
        repeat
          if _o5102 == Utility:GetPlayer() then
            _o5103 = true
            break
          end
          local _o5104 = _o5102.Character and _o5102.Character:FindFirstChild("Head")
          if not _o5104 then
            _o5103 = true
            break
          end
          local _o5105 = _o5104:FindFirstChild("AbilityESP")
          local _o5106 = _o5105 and _o5105:FindFirstChildWhichIsA("TextLabel") or BladeLibrary.CreateAbilityLabel(_o5102)
          if _o5106 then
            local _o5107 = _o5102:GetAttribute("EquippedAbility")
            _o5106.Text = _o5107 and _o5102.DisplayName .. " [" .. _o5107 .. "]" or _o5102.DisplayName
          end
          _o5103 = true
        until true
        if not _o5103 then
          break
        end
      end
    end)
  end}, "WriteHere")
end
_o5055["Games/Blade Ball/Features/Auto Claim Rewards.lua"] = function(...)
  local _o5108 = "Auto Claim Rewards"
  Sections[_o5108]:Toggle({Name = "Auto Claim Daily Reward", KeybindEnabled = true, Default = false, Callback = function(_o5109)
    if not _o5109 then
      Utility:KillMaidInstance("DailyLoginAward")
      return
    end
    local _o5110, _o5111 = Utility:GetPlayer().PlayerGui["DailyLogin_Legacy_Rewards"], {}
    Maid.DailyLoginAward = Services.RunService.RenderStepped:Connect(function()
      if not _o5110:FindFirstChild("Frame") then
        return
      end
      local _o5112 = _o5110.Frame.Content:GetChildren()
      if _o5112 == nil then
        return
      end
      local _o5113 = tick()
      for _o5114, _o5115 in pairs(_o5112) do
        if _o5115:IsA("Frame") then
          local _o5116 = _o5115:FindFirstChild("ClaimButton")
          if _o5116.Visible and _o5113 - (_o5111[_o5115] or 0) > 2 then
            _o5111[_o5115] = _o5113
            task.spawn(firesignal, _o5116.MouseButton1Down)
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5108]:Toggle({Name = "Auto Claim Login Reward", KeybindEnabled = true, Default = false, Callback = function(_o5117)
    if not _o5117 then
      Utility:KillMaidInstance("LoginReward")
      return
    end
    local _o5118, _o5119 = Utility:GetPlayer().PlayerGui["BattlepassDailyLogin"], {}
    Maid.LoginReward = Services.RunService.RenderStepped:Connect(function()
      local _o5120 = _o5118:FindFirstChild("Background") and _o5118.Background:FindFirstChild("Frame") and _o5118.Background.Frame:FindFirstChild("ScrollingFrame")
      if not _o5120 then
        return
      end
      local _o5121 = tick()
      for _o5122, _o5123 in pairs(_o5120:GetChildren()) do
        if _o5123:IsA("ImageButton") and _o5123:GetAttribute("State") == "Claimable" and _o5121 - (_o5119[_o5123] or 0) > 2 then
          local _o5124 = _o5123:FindFirstChild("Claim")
          if _o5124 then
            _o5119[_o5123] = _o5121
            task.spawn(firesignal, _o5124.Activated)
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5108]:Toggle({Name = "Auto Claim Playtime Reward", KeybindEnabled = true, Default = false, Callback = function(_o5125)
    if not _o5125 then
      Utility:KillMaidInstance("PlaytimeAward")
      return
    end
    local _o5126, _o5127 = Utility:GetPlayer().PlayerGui["PlaytimeRewards"], {}
    Maid.PlaytimeAward = Services.RunService.RenderStepped:Connect(function()
      if not _o5126:FindFirstChild("PlaytimeRewards") then
        return
      end
      local _o5128 = _o5126.PlaytimeRewards.Page.List.RewardsList:GetChildren()
      if _o5128 == nil then
        return
      end
      local _o5129 = tick()
      for _o5130, _o5131 in pairs(_o5128) do
        if _o5131:IsA("ImageButton") then
          local _o5132 = _o5131:FindFirstChild("ClaimButton")
          if _o5132.Visible and _o5129 - (_o5127[_o5131] or 0) > 2 then
            _o5127[_o5131] = _o5129
            task.spawn(firesignal, _o5132.Activated)
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5108]:Divider()
  Sections[_o5108]:Toggle({Name = "Auto Spin Wheel", KeybindEnabled = true, Default = false, Callback = function(_o5133)
    if not _o5133 then
      Utility:KillMaidInstance("AutoSpinWheel")
      return
    end
    local _o5134 = Utility:GetPlayer().PlayerGui["Wheel"]
    Maid.AutoSpinWheel = Services.RunService.RenderStepped:Connect(function()
      local _o5135 = NonomyLibrary:ReturnFeatures()["Hide_Wheel"].State
      if _o5135 and _o5134.Enabled then
        _o5134.Enabled = false
      end
      local _o5136 = {[1] = "SpinWheel"}
      Services.ReplicatedStorage:WaitForChild("Remote"):WaitForChild("RemoteFunction"):InvokeServer(unpack(_o5136))
    end)
  end}, "WriteHere")
  Sections[_o5108]:Toggle({Name = "Hide Wheel", KeybindEnabled = true, Default = false, Callback = function(_o5137)
  end}, "WriteHere")
  Sections[_o5108]:Divider()
  Sections[_o5108]:Toggle({Name = "Auto Spin Crates", KeybindEnabled = true, Default = false, Callback = function(_o5138)
    if not _o5138 then
      Utility:KillMaidInstance("AutoSpinCrates")
      return
    end
    local _o5139 = Utility:GetPlayer().PlayerGui["UnboxGui"]
    Maid.AutoSpinCrates = Services.RunService.RenderStepped:Connect(function()
      local _o5140 = NonomyLibrary:ReturnFeatures()["Hide_Crates"].State
      if _o5140 and _o5139.UnboxGui.Visible then
        _o5139.UnboxGui.Visible = false
      end
      local _o5141 = {[1] = "PromptPurchaseCrate", [2] = workspace:WaitForChild("Spawn"):WaitForChild("Crates"):WaitForChild("NormalSwordCrate")}
      Services.ReplicatedStorage:WaitForChild("Remote"):WaitForChild("RemoteFunction"):InvokeServer(unpack(_o5141))
    end)
  end}, "WriteHere")
  Sections[_o5108]:Toggle({Name = "Hide Crates", KeybindEnabled = true, Default = false, Callback = function(_o5142)
  end}, "WriteHere")
  Sections[_o5108]:Divider()
  Sections[_o5108]:Toggle({Name = "Auto Redeem Group Crate", KeybindEnabled = true, Default = false, Callback = function(_o5143)
    if not _o5143 then
      return
    end
    local _o5144 = require(Services.ReplicatedStorage.Packages.Net)
    _o5144:RemoteEvent("RedeemGroupCrate"):FireServer()
  end}, "WriteHere")
  Sections[_o5108]:SubLabel({Name = "Note: One-time reward for being in the game's Roblox group. Toggle on to redeem."})
end
_o5055["Games/Blade Ball/Features/Auto Parry.lua"] = function(...)
  local _o5145, _o5146 = "Auto Parry", Services.ReplicatedStorage.Packages._Index["sleitnick_net@0.1.0"].net
  BladeLibrary.InitializeParryPatch()
  BladeLibrary.StartHumanizerLoop()
  Maid.DetectInfinity = Services.ReplicatedStorage.Remotes.InfinityBall.OnClientEvent:Connect(function(_o5147, _o5148)
    BladeLibrary.DetectionState.Infinity = _o5148 or false
  end)
  Maid.DetectDeathSlash = Services.ReplicatedStorage.Remotes.DeathBall.OnClientEvent:Connect(function(_o5149, _o5150)
    BladeLibrary.DetectionState.DeathSlash = _o5150 or false
  end)
  Maid.DetectTimeHoleStart = _o5146["RE/TimeHoleActivate"].OnClientEvent:Connect(function()
    BladeLibrary.DetectionState.TimeHole = true
  end)
  Maid.DetectTimeHoleEnd = _o5146["RE/TimeHoleDeactivate"].OnClientEvent:Connect(function()
    BladeLibrary.DetectionState.TimeHole = false
  end)
  Maid.DetectSlashesStart = _o5146["RE/SlashesOfFuryActivate"].OnClientEvent:Connect(function()
    BladeLibrary.DetectionState.SlashesOfFury = true
  end)
  Maid.DetectSlashesEnd = _o5146["RE/SlashesOfFuryEnd"].OnClientEvent:Connect(function()
    BladeLibrary.DetectionState.SlashesOfFury = false
  end)
  local function _o5151(_o5152, _o5153)
    if _o5152["Parry_Mode"]:IsSelected("Keypress") then
      BladeLibrary.Parry()
      return
    end
    BladeLibrary.FireParryRemote(_o5153)
  end
  Sections[_o5145]:Toggle({Name = "Enable Auto Parry", KeybindEnabled = true, Default = false, Callback = function(_o5154)
    if not _o5154 then
      Utility:KillMaidInstance("BallMonitor")
      Utility:KillMaidInstance("AntiPhantom")
      return
    end
    Maid.BallMonitor = Services.RunService.PreSimulation:Connect(function()
      local _o5155 = Utility:GetCharacterTimeout()
      local _o5156 = _o5155 and _o5155:FindFirstChild("HumanoidRootPart")
      if not _o5155 or not _o5156 then
        return
      end
      if BladeLibrary.Properties.TriggerbotEnabled then
        return
      end
      local _o5157, _o5158 = NonomyLibrary:ReturnFeatures(), Utility:GetPlayer().Name
      for _o5159, _o5160 in pairs(BladeLibrary.GetActiveBalls()) do
        local _o5161 = false
        repeat
          local _o5162 = _o5160:FindFirstChild("zoomies")
          if not _o5162 then
            _o5161 = true
            break
          end
          _o5160:GetAttributeChangedSignal("target"):Once(function()
            BladeLibrary.Properties.Parried = false
          end)
          if BladeLibrary.Properties.Parried then
            _o5161 = true
            break
          end
          local _o5163, _o5164, _o5165 = _o5160:GetAttribute("target"), (_o5156.Position - _o5160.Position).Magnitude, BladeLibrary.GetParryAccuracy(_o5160)
          if BladeLibrary.ShouldSkipParryAttempt(_o5160, _o5155) then
            _o5161 = true
            break
          end
          if _o5157["Detection"]:IsSelected("Infinity") and BladeLibrary.DetectionState.Infinity then
            _o5161 = true
            break
          end
          if _o5157["Detection"]:IsSelected("Death Slash") and BladeLibrary.DetectionState.DeathSlash then
            _o5161 = true
            break
          end
          if _o5157["Detection"]:IsSelected("Time Hole") and BladeLibrary.DetectionState.TimeHole then
            _o5161 = true
            break
          end
          if _o5157["Detection"]:IsSelected("Slashes Of Fury") and BladeLibrary.DetectionState.SlashesOfFury then
            _o5161 = true
            break
          end
          if _o5157["Detection"]:IsSelected("Dribble") and BladeLibrary.IsDribbleActive() then
            _o5161 = true
            break
          end
          if _o5163 == _o5158 and _o5164 <= _o5165 then
            if _o5157["Cooldown_Protection"].State and BladeLibrary.IsBlockOffCooldown() then
              Services.ReplicatedStorage.Remotes.AbilityButtonPress:Fire()
              _o5161 = true
              break
            end
            if _o5157["Auto_Ability"].State and BladeLibrary.TryFireBackupAbility() then
              BladeLibrary.Properties.Parried = true
              _o5161 = true
              break
            end
          end
          if _o5163 == _o5158 and _o5164 <= _o5165 then
            _o5151(_o5157, _o5156)
            BladeLibrary.Properties.Parried = true
          end
          local _o5166 = tick()
          repeat
            Services.RunService.Stepped:Wait()
          until tick() - _o5166 >= 1 or not BladeLibrary.Properties.Parried
          BladeLibrary.Properties.Parried = false
          _o5161 = true
        until true
        if not _o5161 then
          break
        end
      end
      local _o5167 = BladeLibrary.GetActiveTrainingBall()
      if not _o5167 then
        return
      end
      local _o5168 = _o5167:FindFirstChild("zoomies")
      if not _o5168 then
        return
      end
      _o5167:GetAttributeChangedSignal("target"):Once(function()
        BladeLibrary.Properties.TrainingParried = false
      end)
      if BladeLibrary.Properties.TrainingParried then
        return
      end
      local _o5169, _o5170, _o5171 = _o5167:GetAttribute("target"), (_o5156.Position - _o5167.Position).Magnitude, BladeLibrary.GetParryAccuracy(_o5167)
      if _o5169 == _o5158 and _o5170 <= _o5171 then
        _o5151(_o5157, _o5156)
        BladeLibrary.Properties.TrainingParried = true
        local _o5172 = tick()
        repeat
          Services.RunService.Stepped:Wait()
        until tick() - _o5172 >= 1 or not BladeLibrary.Properties.TrainingParried
        BladeLibrary.Properties.TrainingParried = false
      end
    end)
    local _o5173 = Services.Workspace:FindFirstChild("Runtime")
    if _o5173 then
      Maid.AntiPhantom = _o5173.ChildAdded:Connect(function(_o5174)
        if NonomyLibrary:ReturnFeatures()["Detection"]:IsSelected("Anti-Phantom") then
          BladeLibrary.HandlePhantomTransmission(_o5174)
        end
      end)
    end
  end}, "Enable_Auto_Parry")
  Sections[_o5145]:Dropdown({Name = "Parry Mode", Multi = false, Required = true, Options = {"Remote", "Keypress"}, Default = 1, Callback = function(_o5175)
  end}, "Parry_Mode")
  Sections[_o5145]:Dropdown({Name = "Curve Mode", Multi = false, Required = true, Options = BladeLibrary.CurveNames, Default = 1, Callback = function(_o5176)
    local _o5177 = table.find(BladeLibrary.CurveNames, _o5176)
    if _o5177 then
      BladeLibrary.Properties.CurveMode = _o5177
    end
  end}, "Curve_Mode")
  Sections[_o5145]:Toggle({Name = "Curve Hotkey", KeybindEnabled = true, Default = false, Callback = function(_o5178)
    if not _o5178 then
      Utility:KillMaidInstance("CurveHotkey")
      return
    end
    Maid.CurveHotkey = Services.UserInputService.InputBegan:Connect(function(_o5179, _o5180)
      if _o5180 then
        return
      end
      local _o5181 = {[Enum.KeyCode.One] = 1, [Enum.KeyCode.Two] = 2, [Enum.KeyCode.Three] = 3, [Enum.KeyCode.Four] = 4, [Enum.KeyCode.Five] = 5, [Enum.KeyCode.Six] = 6, [Enum.KeyCode.Seven] = 7, [Enum.KeyCode.Eight] = 8}
      local _o5182 = _o5181[_o5179.KeyCode]
      if not _o5182 then
        return
      end
      NonomyLibrary:ReturnFeatures()["Curve_Mode"]:UpdateSelection(_o5182)
    end)
  end}, "Curve_Hotkey")
  Sections[_o5145]:Slider({Name = "Parry Accuracy", Default = 50, Minimum = 1, Maximum = 50, DisplayMethod = "Round", Callback = function(_o5183)
    if not BladeLibrary.Properties.HumanizerEnabled then
      BladeLibrary.Properties.Accuracy = _o5183
      BladeLibrary.UpdateDivisorMultiplier()
    end
  end}, "Parry_Accuracy")
  Sections[_o5145]:CheckBox({Name = "Humanizer", Default = false, Callback = function(_o5184)
    BladeLibrary.Properties.HumanizerEnabled = _o5184
    if _o5184 then
      BladeLibrary.UpdateRandomizedAccuracy(BladeLibrary.Properties.HumanizerMinAccuracy, BladeLibrary.Properties.HumanizerMaxAccuracy)
    end
  end}, "Humanizer")
  Sections[_o5145]:RangeSlider({Name = "Humanizer Accuracy Range", Minimum = 1, Maximum = 50, DefaultMin = 1, DefaultMax = 50, DisplayMethod = "Round", Callback = function(_o5185, _o5186)
    BladeLibrary.Properties.HumanizerMinAccuracy = _o5185
    BladeLibrary.Properties.HumanizerMaxAccuracy = _o5186
  end, OnInputComplete = function(_o5187, _o5188)
    end}, "Humanizer_Accuracy_Range")
  Sections[_o5145]:Divider()
  Sections[_o5145]:Toggle({Name = "Spam Parry", KeybindEnabled = true, Default = false, Callback = function(_o5189)
    if not _o5189 then
      Utility:KillMaidInstance("SpamParry")
      return
    end
    Maid.SpamParry = task.spawn(function()
      local _o5190 = 0
      while true do
        local _o5191, _o5192 = Services.RunService.Heartbeat:Wait(), NonomyLibrary:ReturnFeatures()
        local _o5193 = 1 / math.max(1, _o5192["Manual_Spam_CPS"]:GetValue())
        _o5190 = _o5190 + _o5191
        if _o5190 >= _o5193 then
          _o5190 = 0
          local _o5194, _o5195 = Utility:GetCharacterTimeout(), Services.Workspace:FindFirstChild("Alive")
          local _o5196 = _o5194 and _o5194:FindFirstChild("HumanoidRootPart")
          if _o5194 and _o5195 and _o5194.Parent == _o5195 and _o5196 then
            BladeLibrary.FireParryRemote(_o5196)
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5145]:Slider({Name = "Manual Spam CPS", Default = 10, Minimum = 1, Maximum = 50, DisplayMethod = "Round", Callback = function(_o5197)
  end}, "Manual_Spam_CPS")
  Sections[_o5145]:Toggle({Name = "Triggerbot", KeybindEnabled = true, Default = false, Callback = function(_o5198)
    if not _o5198 then
      BladeLibrary.Properties.TriggerbotEnabled = false
      Utility:KillMaidInstance("Triggerbot")
      return
    end
    BladeLibrary.Properties.TriggerbotEnabled = true
    local _o5199, _o5200 = false, 0
    Maid.Triggerbot = Services.RunService.Heartbeat:Connect(function()
      if _o5199 then
        return
      end
      local _o5201, _o5202 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
      if not _o5202 then
        return
      end
      local _o5203 = _o5202:FindFirstChild("HumanoidRootPart")
      if not _o5203 or _o5203:FindFirstChild("SingularityCape") then
        return
      end
      if _o5200 >= _o5201["Max_Triggerbot_Parries"]:GetValue() then
        return
      end
      for _o5204, _o5205 in pairs(BladeLibrary.GetActiveBalls()) do
        if _o5205:GetAttribute("target") == Utility:GetPlayer().Name then
          _o5199 = true
          _o5200 = _o5200 + 1
          BladeLibrary.FireParryRemote(_o5203)
          task.delay(_o5201["Triggerbot_Delay"]:GetValue(), function()
            _o5200 = math.max(0, _o5200 - 1)
          end)
          local _o5206
          _o5206 = _o5205:GetAttributeChangedSignal("target"):Once(function()
            _o5199 = false
            if _o5206 then
              _o5206:Disconnect()
            end
          end)
          task.delay(1, function()
            _o5199 = false
          end)
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5145]:Slider({Name = "Triggerbot Delay", Default = 0.5, Minimum = 0.050000000000000003, Maximum = 2, DisplayMethod = "Hundredths", Callback = function(_o5207)
  end}, "Triggerbot_Delay")
  Sections[_o5145]:Slider({Name = "Max Triggerbot Parries", Default = 10, Minimum = 1, Maximum = 50, DisplayMethod = "Round", Callback = function(_o5208)
  end}, "Max_Triggerbot_Parries")
  Sections[_o5145]:Divider()
  Sections[_o5145]:Dropdown({Name = "Detection", Multi = true, Required = false, Options = {"Infinity", "Death Slash", "Time Hole", "Slashes Of Fury", "Dribble", "Anti-Phantom"}, Default = {}, Callback = function(_o5209)
  end}, "WriteHere")
  Sections[_o5145]:SubLabel({Name = "Note: Skips auto parry attempts while these abilities are active."})
  Sections[_o5145]:Divider()
  Sections[_o5145]:CheckBox({Name = "Cooldown Protection", Default = false, Callback = function(_o5210)
  end}, "WriteHere")
  Sections[_o5145]:SubLabel({Name = "Note: Fires your block ability the moment it's off cooldown."})
  Sections[_o5145]:Divider()
  Sections[_o5145]:CheckBox({Name = "Auto Ability", PremiumFeature = true, Default = false, Callback = function(_o5211)
  end}, "WriteHere")
  Sections[_o5145]:SubLabel({Name = "Note: Will use your Ability as a backup."})
end
_o5055["Games/Blade Ball/Features/Unlock All.lua"] = function(...)
  local _o5212, _o5213, _o5214, _o5215, _o5216, _o5217, _o5218, _o5219, _o5220, _o5221, _o5222, _o5223 = "Unlock All", {}, {}, {}, {}, {}, {}, {}, {}, "", false, 0
  local function _o5224()
    return NonomyLibrary:ReturnFeatures()["Unlock_All"].State
  end
  local function _o5225(_o5226, _o5227)
    if _o5227 then
      table.insert(_o5226, _o5227)
    end
    return _o5227
  end
  local function _o5228(_o5229)
    for _o5230, _o5231 in pairs(_o5229) do
      pcall(function()
        _o5231:Disconnect()
      end)
    end
    table.clear(_o5229)
  end
  local function _o5232()
    for _o5233, _o5234 in pairs(_o5218) do
      pcall(function()
        _o5234:Enable()
      end)
    end
    table.clear(_o5218)
    table.clear(_o5219)
  end
  local function _o5235()
    local _o5236, _o5237 = UnlockLibrary.State.EquippedSword, Utility:GetCharacterTimeout()
    if _o5236 == "" or not _o5237 or UnlockLibrary.State.ApplyingSword then
      return
    end
    UnlockLibrary.State.ApplyingSword = true
    task.spawn(function()
      BladeLibrary.NeutralizeSwordEquipGuard()
      BladeLibrary.EquipSwordVisual(_o5237, _o5236)
      local _o5238 = os.clock() + 5
      while os.clock() < _o5238 and not _o5237:FindFirstChild(_o5236) do
        task.wait(0.10000000000000001)
      end
      if _o5237:FindFirstChild(_o5236) then
        BladeLibrary.RemoveStraySwordModels(_o5237, _o5236)
      end
      local _o5239 = BladeLibrary.FindSwordsController()
      if _o5239 then
        BladeLibrary.ApplySwordAnimation(_o5239, _o5236)
        BladeLibrary.ApplySwordFX(_o5239, _o5236)
      end
      pcall(function()
        local _o5240 = Services.ReplicatedStorage:FindFirstChild("Remotes")
        local _o5241 = _o5240 and _o5240:FindFirstChild("FireSwordInfo")
        if _o5241 then
          _o5241:FireServer(_o5236)
        end
      end)
      UnlockLibrary.State.ApplyingSword = false
    end)
  end
  local function _o5242()
    local _o5243, _o5244 = Utility:GetCharacterTimeout(), Utility:GetPlayer():GetAttribute("CurrentlyEquippedSword")
    if _o5243 and _o5244 then
      BladeLibrary.EquipSwordVisual(_o5243, _o5244)
      BladeLibrary.RemoveStraySwordModels(_o5243, _o5244)
    end
  end
  local function _o5245()
    local _o5246 = UnlockLibrary.ResolveExplosionName(UnlockLibrary.State.EquippedExplosion)
    if _o5246 == "" then
      return false
    end
    UnlockLibrary.State.EquippedExplosion = _o5246
    UnlockLibrary.ApplyExplosionAttributes(_o5246)
    local _o5247 = false
    for _o5248, _o5249 in pairs(UnlockLibrary.FindExplosionEquipRemotes()) do
      _o5247 = UnlockLibrary.InvokeExplosionRemote(_o5249, _o5246) or _o5247
    end
    return _o5247
  end
  local function _o5250()
    for _o5251, _o5252 in pairs({Services.Workspace:FindFirstChild("Runtime"), Services.Workspace}) do
      if _o5252 then
        for _o5253, _o5254 in pairs(_o5252:GetChildren()) do
          if UnlockLibrary.ShouldHideNativeExplosionObject(_o5254) then
            UnlockLibrary.HideNativeExplosionVisual(_o5254)
          end
        end
      end
    end
  end
  local function _o5255(_o5256)
    if not UnlockLibrary.ShouldHideNativeExplosionObject(_o5256) then
      return
    end
    UnlockLibrary.HideNativeExplosionVisual(_o5256)
    for _o5257, _o5258 in pairs({0.029999999999999999, 0.12, 0.29999999999999999}) do
      task.delay(_o5258, function()
        UnlockLibrary.HideNativeExplosionVisual(_o5256)
      end)
    end
  end
  local function _o5259()
    local _o5260 = UnlockLibrary.State
    if _o5260.EquippedExplosion == "" or not _o5260.PendingPosition then
      return false
    end
    if os.clock() - _o5260.PendingAt > 3 then
      _o5260.PendingPosition = nil
      _o5260.PendingAt = 0
      return false
    end
    local _o5261 = _o5260.PendingPosition
    _o5260.PendingPosition = nil
    _o5260.PendingAt = 0
    _o5260.KillWindowUntil = os.clock() + 1.25
    if _o5260.LastExplosionPosition and os.clock() - _o5260.LastExplosionAt < 0.25 and (_o5260.LastExplosionPosition - _o5261).Magnitude < 8 then
      return false
    end
    _o5260.LastExplosionAt = os.clock()
    _o5260.LastExplosionPosition = _o5261
    return UnlockLibrary.PlayLocalExplosion(_o5261, _o5260.EquippedExplosion)
  end
  local function _o5262(_o5263)
    local _o5264 = UnlockLibrary.State
    _o5264.PendingPosition = _o5263
    _o5264.PendingAt = os.clock()
    if os.clock() - _o5264.LastLocalKill <= 2.5 then
      _o5259()
    end
  end
  local function _o5265(_o5266)
    local _o5267 = UnlockLibrary.State
    _o5267.LastLocalKill = os.clock()
    _o5267.KillWindowUntil = os.clock() + 1.25
    if _o5266 then
      _o5267.PendingPosition = _o5266
      _o5267.PendingAt = os.clock()
    end
    _o5250()
    return _o5259()
  end
  local function _o5268()
    local _o5269 = UnlockLibrary.State
    _o5269.PlayToken = _o5269.PlayToken + 1
    local _o5270, _o5271, _o5272, _o5273 = _o5269.ActiveTrack, _o5269.ActiveSounds, _o5269.ActiveSelected, _o5269.ActiveOriginal
    _o5269.ActiveTrack = nil
    _o5269.ActiveSounds = {}
    _o5269.ActiveOriginal = nil
    _o5269.ActiveSelected = nil
    _o5269.OverrideUntil = 0
    _o5269.FiredMediaCues = {}
    _o5269.PlayedSoundKeys = {}
    Utility:KillMaidInstance("UnlockEmoteRunning")
    _o5228(_o5217)
    task.defer(function()
      if _o5270 then
        pcall(function()
          _o5270.Looped = false
          _o5270:AdjustWeight(0, 0)
          _o5270:Stop(0)
        end)
      end
      pcall(function()
        local _o5274 = Utility:GetPlayer().Character
        local _o5275 = _o5274 and _o5274:FindFirstChildOfClass("Humanoid")
        local _o5276 = _o5275 and _o5275:FindFirstChildOfClass("Animator")
        if not _o5276 then
          return
        end
        local _o5277 = {}
        for _o5278, _o5279 in pairs({_o5272, _o5273}) do
          local _o5280 = _o5279 and _o5279.Animation and EmoteLibrary.AssetId(_o5279.Animation.AnimationId)
          if _o5280 then
            _o5277[_o5280] = true
          end
        end
        for _o5281, _o5282 in pairs(_o5276:GetPlayingAnimationTracks()) do
          local _o5283 = EmoteLibrary.AssetId(_o5282.Animation and _o5282.Animation.AnimationId)
          if _o5282 == _o5270 or _o5283 and _o5277[_o5283] or EmoteLibrary.Normalize(_o5282.Name):find("emote", 1, true) then
            pcall(function()
              _o5282.Looped = false
              _o5282:AdjustWeight(0, 0)
              _o5282:Stop(0)
            end)
          end
        end
      end)
      for _o5284, _o5285 in pairs(_o5271) do
        pcall(function()
          _o5285:Stop()
          _o5285:Destroy()
        end)
      end
      EmoteLibrary.ClearVFXStorage()
    end)
  end
  local function _o5286(_o5287, _o5288, _o5289, _o5290)
    local _o5291 = UnlockLibrary.State
    if _o5291.Destroyed or _o5291.PlayToken ~= _o5289 then
      return false
    end
    if _o5291.MediaCueToken ~= _o5289 then
      EmoteLibrary.ResetMediaCues(_o5289)
    end
    if _o5290 and EmoteLibrary.MediaCueFired(_o5289, _o5290) then
      return true
    end
    if _o5287 == "VFX" then
      if _o5290 and _o5291.LastVFXCueKey and _o5291.LastVFXCueKey ~= _o5290 then
        EmoteLibrary.ClearVFXStorage()
      end
      local _o5292 = EmoteLibrary.StartDirectVFX(_o5288, _o5289)
      if _o5292 then
        _o5291.FiredMediaCues[_o5290 or EmoteLibrary.MakeMediaCueKey(_o5287, nil, "Direct")] = true
        _o5291.LastVFXCueKey = _o5290 or _o5291.LastVFXCueKey
      end
      return _o5292
    end
    if _o5290 then
      _o5291.FiredMediaCues[_o5290] = true
    end
    return EmoteLibrary.PlayAssociatedSounds(_o5288, _o5290 ~= nil and not tostring(_o5290):find(":Loose", 1, true), _o5289)
  end
  local function _o5293(_o5294, _o5295, _o5296)
    local _o5297 = EmoteLibrary.GetMediaCueSpec(_o5295, _o5294)
    local _o5298 = EmoteLibrary.MakeMediaCueKey(_o5294, _o5297, "Loose")
    if _o5297.Marker and not _o5297.Time then
      return
    end
    local _o5299, _o5300 = math.max(os.clock() - (UnlockLibrary.State.MediaStartedAt or os.clock()), 0), nil
    if _o5297.Time then
      _o5300 = math.max(_o5297.Time - _o5299, 0)
    else
      local _o5301 = os.clock() + 0.20000000000000001
      while UnlockLibrary.State.PlayToken == _o5296 and not UnlockLibrary.State.Destroyed and not UnlockLibrary.State.ActiveTrack and os.clock() < _o5301 do
        Services.RunService.Heartbeat:Wait()
      end
      local _o5302 = UnlockLibrary.State.ActiveTrack
      if _o5294 == "VFX" then
        _o5300 = math.max(0.14999999999999999 - _o5299, 0)
      elseif _o5302 and tonumber(_o5302.Length) and _o5302.Length > 0 then
        _o5300 = math.max(_o5302.Length * 0.23999999999999999 - _o5299, 0)
      else
        _o5300 = 0.22
      end
    end
    task.delay(_o5300, function()
      _o5286(_o5294, _o5295, _o5296, _o5298)
    end)
  end
  local function _o5303(_o5304, _o5305, _o5306)
    local _o5307 = Utility:GetPlayer().Character
    local _o5308 = _o5307 and _o5307:FindFirstChild("HumanoidRootPart")
    if not _o5308 then
      return
    end
    local _o5309, _o5310 = EmoteLibrary.GetMediaCueSpec(_o5306, "VFX"), EmoteLibrary.GetMediaCueSpec(_o5306, "Sound")
    local function _o5311(_o5312, _o5313)
      if not _o5313.Time then
        return
      end
      local _o5314 = EmoteLibrary.MakeMediaCueKey(_o5312, _o5313, "Time")
      task.spawn(function()
        while UnlockLibrary.State.PlayToken == _o5305 and not UnlockLibrary.State.Destroyed and _o5304 do
          if _o5304.TimePosition >= _o5313.Time then
            break
          end
          if not _o5304.IsPlaying and _o5304.TimePosition > 0 then
            return
          end
          Services.RunService.Heartbeat:Wait()
        end
        if UnlockLibrary.State.PlayToken == _o5305 and not UnlockLibrary.State.Destroyed then
          _o5286(_o5312, _o5306, _o5305, _o5314)
        end
      end)
    end
    _o5311("VFX", _o5309)
    _o5311("Sound", _o5310)
    _o5225(_o5217, _o5304.KeyframeReached:Connect(function(_o5315)
      if UnlockLibrary.State.PlayToken ~= _o5305 then
        return
      end
      if EmoteLibrary.CueNameMatches("VFX", _o5309, _o5315) then
        _o5286("VFX", _o5306, _o5305, EmoteLibrary.MakeMediaCueKey("VFX", _o5309, _o5315))
      end
      if EmoteLibrary.CueNameMatches("Sound", _o5310, _o5315) then
        _o5286("Sound", _o5306, _o5305, EmoteLibrary.MakeMediaCueKey("Sound", _o5310, _o5315))
      end
    end))
    for _o5316, _o5317 in pairs({"Sound", "SFX", "Audio", "Music", "PlaySound", "VFX", "Effect", "PlayVFX"}) do
      _o5225(_o5217, _o5304:GetMarkerReachedSignal(_o5317):Connect(function(_o5318)
        if UnlockLibrary.State.PlayToken ~= _o5305 then
          return
        end
        if _o5317 == "VFX" or _o5317 == "Effect" or _o5317 == "PlayVFX" then
          _o5286("VFX", _o5306, _o5305, EmoteLibrary.MakeMediaCueKey("VFX", _o5309, _o5317))
        elseif _o5318 ~= nil and tostring(_o5318) ~= "" then
          EmoteLibrary.PlaySoundValue(_o5318, _o5308, true)
          if UnlockLibrary.State.MediaCueToken ~= _o5305 then
            EmoteLibrary.ResetMediaCues(_o5305)
          end
          UnlockLibrary.State.FiredMediaCues[EmoteLibrary.MakeMediaCueKey("Sound", _o5310, _o5317 .. ":" .. tostring(_o5318))] = true
        else
          _o5286("Sound", _o5306, _o5305, EmoteLibrary.MakeMediaCueKey("Sound", _o5310, _o5317))
        end
      end))
    end
    for _o5319, _o5320 in pairs(EmoteLibrary.GetAnimationMarkerSpecs(_o5306)) do
      local _o5321 = tostring(_o5320.Name or "")
      if _o5321 ~= "" then
        local _o5322 = EmoteLibrary.MakeMediaCueKey("Sound", _o5310, "Animation:" .. _o5321 .. ":" .. tostring(_o5320.Time or 0))
        local function _o5323(_o5324)
          local _o5325 = _o5324
          if _o5325 == nil or tostring(_o5325) == "" then
            _o5325 = _o5320.Value
          end
          local _o5326 = false
          if _o5325 ~= nil and tostring(_o5325) ~= "" then
            _o5326 = EmoteLibrary.PlaySoundValue(_o5325, _o5308, true)
          end
          if not _o5326 then
            _o5326 = EmoteLibrary.PlaySoundValue(_o5321, _o5308, true)
          end
          if _o5326 then
            if UnlockLibrary.State.MediaCueToken ~= _o5305 then
              EmoteLibrary.ResetMediaCues(_o5305)
            end
            UnlockLibrary.State.FiredMediaCues[_o5322] = true
          elseif EmoteLibrary.CueNameMatches("Sound", _o5310, _o5321) then
            _o5286("Sound", _o5306, _o5305, _o5322)
          end
        end
        _o5225(_o5217, _o5304:GetMarkerReachedSignal(_o5321):Connect(function(_o5327)
          if UnlockLibrary.State.PlayToken == _o5305 then
            _o5323(_o5327)
          end
        end))
        if _o5320.Time and _o5320.Time > 0 then
          task.spawn(function()
            while UnlockLibrary.State.PlayToken == _o5305 and not UnlockLibrary.State.Destroyed and _o5304 do
              if _o5304.TimePosition >= _o5320.Time then
                break
              end
              if not _o5304.IsPlaying and _o5304.TimePosition > 0 then
                return
              end
              Services.RunService.Heartbeat:Wait()
            end
            if UnlockLibrary.State.PlayToken == _o5305 and not UnlockLibrary.State.Destroyed and not EmoteLibrary.MediaCueFired(_o5305, _o5322) then
              _o5323(nil)
            end
          end)
        end
      end
    end
  end
  local function _o5328(_o5329, _o5330, _o5331, _o5332)
    task.spawn(function()
      local _o5333 = _o5330
      while UnlockLibrary.State.PlayToken == _o5332 and not UnlockLibrary.State.Destroyed and _o5333 and _o5333.Length <= 0 do
        task.wait(0.10000000000000001)
      end
      if UnlockLibrary.State.PlayToken ~= _o5332 or UnlockLibrary.State.Destroyed or not _o5333 or _o5333.Length <= 0 then
        return
      end
      local _o5334, _o5335 = math.max(_o5333.Length - 2.5, _o5333.Length * 0.5), math.clamp(_o5333.Length * 0.16, 0.32000000000000001, 0.59999999999999998)
      local _o5336 = math.clamp(_o5333.Length * 0.22, _o5335 + 0.080000000000000002, 0.84999999999999998)
      while UnlockLibrary.State.PlayToken == _o5332 and not UnlockLibrary.State.Destroyed and _o5333 and _o5333.IsPlaying do
        if _o5333.Length <= 0 then
          task.wait(0.10000000000000001)
        elseif _o5333.TimePosition >= _o5333.Length - _o5336 then
          local _o5337, _o5338 = pcall(function()
            return _o5329:LoadAnimation(_o5331.Animation)
          end)
          if _o5337 and _o5338 then
            _o5338.Priority = _o5333.Priority
            _o5338.Looped = true
            _o5338:Play(0, 0.001, 1)
            _o5338.TimePosition = _o5334
            _o5338:AdjustWeight(1, _o5335)
            local _o5339 = _o5333
            UnlockLibrary.State.ActiveTrack = _o5338
            _o5333 = _o5338
            pcall(function()
              _o5339.Looped = false
              _o5339:AdjustWeight(0, _o5335)
              _o5339:Stop(_o5335)
            end)
          else
            _o5333:AdjustSpeed(0.34999999999999998)
            task.wait(0.080000000000000002)
            _o5333.TimePosition = _o5334
            _o5333:AdjustSpeed(1)
          end
          task.wait(_o5335)
        else
          Services.RunService.Heartbeat:Wait()
        end
      end
    end)
  end
  local function _o5340(_o5341, _o5342)
    task.spawn(function()
      local _o5343 = os.clock() + 1.5
      while not UnlockLibrary.State.Destroyed and UnlockLibrary.State.PlayToken == _o5342 and os.clock() <= _o5343 do
        local _o5344 = Utility:GetPlayer().Character
        local _o5345 = _o5344 and _o5344:FindFirstChildOfClass("Humanoid")
        local _o5346 = _o5345 and _o5345:FindFirstChildOfClass("Animator")
        if _o5346 then
          local _o5347 = EmoteLibrary.AssetId(_o5341.Animation.AnimationId)
          for _o5348, _o5349 in pairs(_o5346:GetPlayingAnimationTracks()) do
            if _o5347 and EmoteLibrary.AssetId(_o5349.Animation and _o5349.Animation.AnimationId) == _o5347 then
              UnlockLibrary.State.ActiveTrack = _o5349
              _o5349.Looped = true
              _o5303(_o5349, _o5342, _o5341)
              _o5328(_o5346, _o5349, _o5341, _o5342)
              return
            end
          end
        end
        Services.RunService.Heartbeat:Wait()
      end
    end)
  end
  local function _o5350(_o5351, _o5352)
    local _o5353 = Utility:GetPlayer().Character
    local _o5354 = _o5353 and _o5353:FindFirstChildOfClass("Humanoid")
    if not _o5354 then
      return false
    end
    local _o5355 = _o5354:FindFirstChildOfClass("Animator")
    if not _o5355 then
      _o5355 = Instance.new("Animator")
      _o5355.Parent = _o5354
    end
    local _o5356, _o5357 = EmoteLibrary.AssetId(_o5351.Animation and _o5351.Animation.AnimationId), UnlockLibrary.State.ActiveOriginal and UnlockLibrary.State.ActiveOriginal.Animation and EmoteLibrary.AssetId(UnlockLibrary.State.ActiveOriginal.Animation.AnimationId)
    for _o5358, _o5359 in pairs(_o5355:GetPlayingAnimationTracks()) do
      local _o5360 = EmoteLibrary.AssetId(_o5359.Animation and _o5359.Animation.AnimationId)
      if _o5360 ~= _o5356 and (EmoteLibrary.Normalize(_o5359.Name):find("emote", 1, true) or _o5357 and _o5360 == _o5357) then
        pcall(function()
          _o5359.Looped = false
          _o5359:AdjustWeight(0, 0)
          _o5359:Stop(0)
        end)
      end
    end
    local _o5361, _o5362 = pcall(function()
      return _o5355:LoadAnimation(_o5351.Animation)
    end)
    if not _o5361 or not _o5362 then
      return false
    end
    UnlockLibrary.State.ActiveTrack = _o5362
    _o5362.Priority = Enum.AnimationPriority.Action4
    _o5362.Looped = true
    _o5362:Play(0.14999999999999999)
    _o5303(_o5362, _o5352, _o5351)
    _o5328(_o5355, _o5362, _o5351, _o5352)
    return true
  end
  local function _o5363(_o5364)
    _o5268()
    local _o5365 = EmoteLibrary.ResolveEntry(_o5364)
    if not _o5365 then
      return false
    end
    local _o5366 = Utility:GetPlayer().Character
    local _o5367 = _o5366 and _o5366:FindFirstChildOfClass("Humanoid")
    if not _o5367 or _o5367.Health <= 0 then
      return false
    end
    local _o5368 = UnlockLibrary.State
    _o5368.PlayToken = _o5368.PlayToken + 1
    local _o5369 = _o5368.PlayToken
    _o5368.SelectedEmote = _o5365.Name
    _o5368.ActiveSelected = _o5365
    _o5368.MediaStartedAt = os.clock()
    EmoteLibrary.ResetMediaCues(_o5369)
    Maid.UnlockEmoteRunning = _o5367.Running:Connect(function(_o5370)
      if _o5370 > 0.10000000000000001 then
        _o5268()
      end
    end)
    task.defer(function()
      if _o5368.Destroyed or _o5368.PlayToken ~= _o5369 then
        return
      end
      local _o5371, _o5372 = EmoteLibrary.InstallAnimationHooks(), _o5368.NativeDispatcher
      if _o5372 then
        local _o5373 = false
        pcall(function()
          _o5373 = _o5372.Content and _o5372.Content.Parent ~= nil
        end)
        if not (_o5373 and typeof(_o5372.Callbacks) == "table" and #_o5372.Callbacks > 0 and EmoteLibrary.SameEntry(_o5372.Original, _o5365)) then
          _o5372 = nil
        end
      end
      if _o5368.Destroyed or _o5368.PlayToken ~= _o5369 then
        return
      end
      local _o5374 = false
      if _o5372 and _o5371 then
        _o5368.ActiveOriginal = _o5372.Original
        _o5368.OverrideUntil = os.clock() + 8
        task.defer(function()
          if _o5368.Destroyed or _o5368.PlayToken ~= _o5369 then
            return
          end
          local _o5375, _o5376 = EmoteLibrary.CollectNativeSoundCues(_o5372, _o5365), Utility:GetPlayer().Character and Utility:GetPlayer().Character:FindFirstChild("HumanoidRootPart")
          if not _o5376 then
            return
          end
          for _o5377 = 1, math.min(#_o5375, 18) do
            local _o5378 = _o5375[_o5377]
            local _o5379 = math.max(tonumber(_o5378.Delay) or 0.45000000000000001 + (_o5377 - 1) * 0.69999999999999996, 0.17999999999999999)
            task.delay(_o5379, function()
              if _o5368.Destroyed or _o5368.PlayToken ~= _o5369 then
                return
              end
              local _o5380 = typeof(_o5378.Value) == "Instance" and EmoteLibrary.GetSoundKey(_o5378.Value) or tostring(_o5378.Value)
              EmoteLibrary.PlaySoundValue(_o5378.Value, _o5376, false, _o5380 .. ":" .. tostring(math.floor(_o5379 * 1000 + 0.5)))
            end)
          end
        end)
        _o5374 = EmoteLibrary.FireNativeDispatcher(_o5372)
        _o5340(_o5365, _o5369)
      else
        _o5293("Sound", _o5365, _o5369)
      end
      if not _o5374 then
        _o5293("VFX", _o5365, _o5369)
      end
      task.delay(0.17999999999999999, function()
        if _o5368.Destroyed or _o5368.PlayToken ~= _o5369 then
          return
        end
        EmoteLibrary.PlayAssociatedSounds(_o5365, false, _o5369)
      end)
      task.delay(_o5374 and 0.55000000000000004 or 0.22, function()
        if _o5368.Destroyed or _o5368.PlayToken ~= _o5369 then
          return
        end
        local _o5381 = EmoteLibrary.MakeMediaCueKey("VFX", EmoteLibrary.GetMediaCueSpec(_o5365, "VFX"), "Loose")
        if #_o5368.ActiveVFX > 0 or EmoteLibrary.MediaCueFired(_o5369, _o5381) then
          return
        end
        if _o5374 then
          if not EmoteLibrary.StartDirectVFX(_o5365, _o5369) then
            task.delay(0.65000000000000002, function()
              if _o5368.Destroyed or _o5368.PlayToken ~= _o5369 or #_o5368.ActiveVFX > 0 or EmoteLibrary.MediaCueFired(_o5369, _o5381) then
                return
              end
              _o5293("VFX", _o5365, _o5369)
            end)
          end
        else
          _o5293("VFX", _o5365, _o5369)
        end
      end)
      task.delay(8, function()
        if _o5368.Destroyed or _o5368.PlayToken ~= _o5369 then
          return
        end
        _o5368.ActiveOriginal = nil
        _o5368.OverrideUntil = 0
      end)
      task.delay(_o5374 and 0.34999999999999998 or 0.14999999999999999, function()
        if _o5368.Destroyed or _o5368.PlayToken ~= _o5369 then
          return
        end
        if not _o5368.ActiveTrack then
          _o5350(_o5365, _o5369)
        end
      end)
    end)
    return true
  end
  local function _o5382(_o5383, _o5384, _o5385, _o5386)
    _o5225(_o5216, _o5384.Activated:Connect(function()
      UnlockLibrary.State.SelectedEmote = _o5386.Name
      local _o5387 = EmoteLibrary.GetNativeSelectedSlot()
      if _o5387 then
        UnlockLibrary.State.SlotEmotes[_o5387] = _o5386.Name
        UnlockLibrary.State.SlotStore = UnlockLibrary.State.SlotStore or {}
        UnlockLibrary.State.SlotStore[tostring(_o5387)] = {Name = _o5386.Name, Id = _o5386.Id or _o5386.Name}
        EmoteLibrary.SaveSlots()
        task.spawn(function()
          EmoteLibrary.EquipEmoteToSlot(_o5387, _o5386.Id or _o5386.Name)
        end)
      else
        task.defer(function()
          _o5363(_o5386.Name)
        end)
      end
    end))
    if _o5385 and _o5385:IsA("GuiButton") then
      local function _o5388()
        pcall(function()
          _o5385.ImageTransparency = UnlockLibrary.State.Favorites[_o5386.Name] and 0 or 0.55000000000000004
        end)
      end
      _o5388()
      _o5225(_o5216, _o5385.MouseButton1Click:Connect(function()
        if UnlockLibrary.State.Favorites[_o5386.Name] then
          UnlockLibrary.State.Favorites[_o5386.Name] = nil
        else
          local _o5389 = 0
          for _o5390 in pairs(UnlockLibrary.State.Favorites) do
            _o5389 = _o5389 + 1
          end
          if _o5389 < 8 then
            UnlockLibrary.State.Favorites[_o5386.Name] = true
          else
            Utility:Notify("Unlock All", "You can only favorite up to 8 emotes.", 3)
          end
        end
        _o5388()
        EmoteLibrary.SaveFavorites()
      end))
    end
  end
  local function _o5391()
    if UnlockLibrary.State.Destroyed or _o5222 then
      return false
    end
    local _o5392 = EmoteLibrary.GetWheelContent()
    if not _o5392 then
      return false
    end
    _o5222 = true
    local _o5406, _o5407 = pcall(function()
      if _o5392:GetAttribute("NonomyCatalogSignature") == UnlockLibrary.State.CatalogSignature then
        local _o5393 = 0
        for _o5394, _o5395 in pairs(_o5392:GetChildren()) do
          if _o5395:IsA("GuiObject") and _o5395:GetAttribute("NonomyEmoteCard") then
            _o5393 = _o5393 + 1
          end
        end
        if _o5393 >= #EmoteLibrary.GetCatalog() then
          return
        end
      end
      if not UnlockLibrary.State.NativeDispatcher then
        EmoteLibrary.CaptureNativeDispatcher(_o5392)
      end
      EmoteLibrary.CaptureNativeCardTemplate(_o5392)
      EmoteLibrary.ClearNonomyCards(_o5392)
      local _o5396, _o5397 = EmoteLibrary.GetNativeCardNames(_o5392), {}
      for _o5398, _o5399 in ipairs(EmoteLibrary.GetCatalog()) do
        if not _o5396[EmoteLibrary.Normalize(_o5399.Name)] then
          table.insert(_o5397, _o5399)
        end
      end
      if #_o5397 == 0 then
        return
      end
      EmoteLibrary.ApplyGridProperties(_o5392)
      for _o5400, _o5401 in ipairs(_o5397) do
        local _o5402, _o5403, _o5404 = EmoteLibrary.BuildEmoteCard(_o5392, _o5401, _o5400)
        _o5382(_o5402, _o5403, _o5404, _o5401)
        if _o5400 % 12 == 0 then
          task.wait()
        end
      end
      pcall(function()
        _o5392:SetAttribute("NonomyCatalogSignature", UnlockLibrary.State.CatalogSignature)
      end)
      local _o5405 = EmoteLibrary.FindWheelSearchBox(_o5392)
      if _o5405 then
        _o5225(_o5216, _o5405:GetPropertyChangedSignal("Text"):Connect(function()
          EmoteLibrary.ApplyWheelSearch(_o5392, _o5405.Text)
        end))
      end
    end)
    _o5222 = false
    if not _o5406 then
      Utility:Encounter({Title = "Unlock All", Description = tostring(_o5407)})
      return false
    end
    return true
  end
  local function _o5408()
    local _o5409 = UnlockLibrary.State.SlotStore
    if typeof(_o5409) ~= "table" then
      return true
    end
    local _o5410 = false
    for _o5411, _o5412 in pairs(_o5409) do
      local _o5413 = tonumber(_o5411)
      if _o5413 and typeof(_o5412) == "table" then
        if _o5412.Name then
          UnlockLibrary.State.SlotEmotes[_o5413] = _o5412.Name
        end
        local _o5414 = _o5412.Id or _o5412.Name
        if _o5414 and not EmoteLibrary.EquipEmoteToSlot(_o5413, _o5414) then
          _o5410 = true
        end
      end
    end
    return not _o5410
  end
  Sections[_o5212]:Toggle({Name = "Unlock All", KeybindEnabled = true, Default = false, Callback = function(_o5415)
    if not _o5415 then
      Utility:KillMaidInstance("UnlockInventoryLoop")
      Utility:KillMaidInstance("UnlockShopLoop")
      Utility:KillMaidInstance("UnlockSwordHookLoop")
      Utility:KillMaidInstance("UnlockSwordPersistLoop")
      Utility:KillMaidInstance("UnlockSwordRespawn")
      Utility:KillMaidInstance("UnlockExplosionDeathHook")
      Utility:KillMaidInstance("UnlockExplosionRuntimeHook")
      Utility:KillMaidInstance("UnlockExplosionWorkspaceHook")
      Utility:KillMaidInstance("UnlockExplosionHookLoop")
      Utility:KillMaidInstance("UnlockExplosionStatLoop")
      Utility:KillMaidInstance("UnlockExplosionRespawn")
      Utility:KillMaidInstance("UnlockWheelLoop")
      Utility:KillMaidInstance("UnlockEmoteRespawn")
      Utility:KillMaidInstance("UnlockEmoteDied")
      Utility:KillMaidInstance("UnlockEmoteRunning")
      _o5268()
      _o5232()
      _o5228(_o5213)
      _o5228(_o5214)
      _o5228(_o5215)
      _o5228(_o5216)
      table.clear(_o5220)
      local _o5416 = EmoteLibrary.GetWheelContent()
      if _o5416 then
        EmoteLibrary.ClearNonomyCards(_o5416)
        pcall(function()
          _o5416:SetAttribute("NonomyCatalogSignature", nil)
        end)
      end
      for _o5417, _o5418 in pairs({"Sword", "Explosion", "Emote"}) do
        UnlockLibrary.ClearInjectedInventory(_o5418)
      end
      UnlockLibrary.State.EquippedSword = ""
      UnlockLibrary.State.EquippedExplosion = ""
      UnlockLibrary.State.KillWindowUntil = 0
      _o5242()
      return
    end
    UnlockLibrary.State.Destroyed = false
    _o5221 = ""
    EmoteLibrary.LoadFavorites()
    EmoteLibrary.LoadSlots()
    Maid.UnlockInventoryLoop = task.spawn(function()
      while _o5224() do
        for _o5419, _o5420 in pairs({"Sword", "Explosion", "Emote"}) do
          local _o5421 = UnlockLibrary.GetAllItemNames(_o5420)
          if #_o5421 > 0 then
            UnlockLibrary.InjectInventoryItems(_o5420, _o5421)
            UnlockLibrary.InjectLegacyUnlocked(_o5420, _o5421)
          end
        end
        task.wait(1)
      end
    end)
    Maid.UnlockShopLoop = task.spawn(function()
      while _o5224() do
        local _o5422 = UnlockLibrary.GetShopGui()
        if _o5422 then
          for _o5423, _o5424 in pairs(UnlockLibrary.ShopPages) do
            local _o5425 = UnlockLibrary.GetShopPage(_o5422, _o5424)
            if _o5425 then
              local _o5426 = _o5425:FindFirstChild("HeaderTitle")
              if _o5426 then
                _o5426.Visible = false
              end
              for _o5427, _o5428 in pairs(_o5425:GetDescendants()) do
                if _o5428.Name == "Lock" and _o5428:IsA("GuiObject") then
                  local _o5429 = UnlockLibrary.UnlockShopCard(_o5428, _o5425)
                  if _o5429 and not _o5429:GetAttribute("NonomyShopHook") then
                    _o5429:SetAttribute("NonomyShopHook", true)
                    local _o5430 = UnlockLibrary.GetShopCardName(_o5429)
                    _o5225(_o5213, _o5429.InputEnded:Connect(function(_o5431)
                      if _o5431.UserInputType == Enum.UserInputType.MouseButton1 or _o5431.UserInputType == Enum.UserInputType.Touch then
                        _o5221 = _o5430
                      end
                    end))
                  end
                end
              end
            end
            local _o5432 = UnlockLibrary.GetShopEquipButton(_o5422, _o5424)
            if _o5432 then
              _o5432.Visible = true
              _o5432.Active = true
              if not _o5432:GetAttribute("NonomyShopHook") then
                _o5432:SetAttribute("NonomyShopHook", true)
                local _o5433 = _o5424
                _o5225(_o5213, _o5432.Activated:Connect(function()
                  local _o5434 = UnlockLibrary.GetShopItemName(_o5422, _o5433, _o5221)
                  if _o5434 == "" or _o5434 == "Name" or _o5434 == "Title" then
                    return
                  end
                  if UnlockLibrary.IsSwordName(_o5434) then
                    UnlockLibrary.State.EquippedSword = _o5434
                    task.spawn(_o5235)
                  else
                    UnlockLibrary.State.EquippedExplosion = _o5434
                    task.spawn(_o5245)
                  end
                  UnlockLibrary.SetShopButtonText(_o5432, "Equipped")
                  task.spawn(function()
                    local _o5435 = os.clock() + 2.5
                    while _o5432.Parent and os.clock() < _o5435 do
                      UnlockLibrary.SetShopButtonText(_o5432, "Equipped")
                      task.wait(0.050000000000000003)
                    end
                  end)
                end))
              end
            end
          end
        end
        task.wait(0.14999999999999999)
      end
    end)
    Maid.UnlockSwordHookLoop = task.spawn(function()
      while _o5224() do
        local _o5436 = Services.ReplicatedStorage:FindFirstChild("Remotes")
        if _o5436 then
          for _o5437, _o5438 in pairs(UnlockLibrary.SwordRemotes) do
            local _o5439 = _o5436:FindFirstChild(_o5438)
            if _o5439 and _o5439:IsA("RemoteEvent") then
              local _o5440, _o5441 = pcall(getconnections, _o5439.OnClientEvent)
              if _o5440 and typeof(_o5441) == "table" then
                for _o5442, _o5443 in pairs(_o5441) do
                  local _o5444
                  pcall(function()
                    _o5444 = _o5443.Function
                  end)
                  if _o5444 and not _o5219[_o5444] then
                    _o5219[_o5444] = true
                    pcall(function()
                      _o5443:Disable()
                    end)
                    table.insert(_o5218, _o5443)
                    local _o5445 = _o5444
                    local function _o5446(...)
                      local _o5447, _o5448 = {...}, UnlockLibrary.State.EquippedSword
                      if _o5448 ~= "" and UnlockLibrary.ArgumentsMentionLocalPlayer(_o5447) then
                        _o5447 = UnlockLibrary.RewriteSwordArguments(_o5447, _o5448)
                      end
                      if setthreadidentity then
                        pcall(setthreadidentity, 2)
                      end
                      pcall(_o5445, unpack(_o5447))
                    end
                    _o5219[_o5446] = true
                    _o5225(_o5214, _o5439.OnClientEvent:Connect(_o5446))
                  end
                end
              end
            end
          end
        end
        task.wait(1)
      end
    end)
    Maid.UnlockSwordPersistLoop = task.spawn(function()
      while _o5224() do
        local _o5449, _o5450 = UnlockLibrary.State.EquippedSword, Utility:GetCharacterTimeout()
        if _o5449 ~= "" and _o5450 then
          if not _o5450:FindFirstChild(_o5449) then
            _o5235()
          else
            BladeLibrary.RemoveStraySwordModels(_o5450, _o5449)
          end
        end
        task.wait(1)
      end
    end)
    Maid.UnlockSwordRespawn = Utility:GetPlayer().CharacterAdded:Connect(function()
      task.wait(2)
      if _o5224() and UnlockLibrary.State.EquippedSword ~= "" then
        _o5235()
      end
    end)
    local _o5451 = Services.Workspace:FindFirstChild("Dead")
    if _o5451 then
      Maid.UnlockExplosionDeathHook = _o5451.ChildAdded:Connect(function(_o5452)
        if UnlockLibrary.State.EquippedExplosion == "" then
          return
        end
        task.wait(0.050000000000000003)
        if _o5452 == Utility:GetPlayer().Character then
          return
        end
        local _o5453 = _o5452 and (_o5452:FindFirstChild("HumanoidRootPart") or _o5452.PrimaryPart)
        if not _o5453 then
          return
        end
        table.insert(_o5220, {Position = _o5453.Position, Time = os.clock()})
        local _o5454, _o5455 = _o5452:FindFirstChild("creator", true) or _o5452:FindFirstChild("Creator", true), Services.Players:GetPlayerFromCharacter(_o5452) or Services.Players:FindFirstChild(tostring(_o5452.Name))
        if _o5454 and (_o5454.Value == Utility:GetPlayer() or _o5454.Value == Utility:GetPlayer().Name) then
          _o5265(_o5453.Position)
        elseif not _o5455 then
          _o5265(_o5453.Position)
        else
          _o5262(_o5453.Position)
        end
      end)
    end
    local _o5456 = Services.Workspace:FindFirstChild("Runtime")
    if _o5456 then
      Maid.UnlockExplosionRuntimeHook = _o5456.ChildAdded:Connect(_o5255)
    end
    Maid.UnlockExplosionWorkspaceHook = Services.Workspace.ChildAdded:Connect(function(_o5457)
      if _o5457.Name == "Runtime" then
        Utility:KillMaidInstance("UnlockExplosionRuntimeHook")
        Maid.UnlockExplosionRuntimeHook = _o5457.ChildAdded:Connect(_o5255)
      end
      _o5255(_o5457)
    end)
    Maid.UnlockExplosionStatLoop = task.spawn(function()
      while _o5224() do
        local _o5458 = UnlockLibrary.GetLocalKillStatTotal()
        if _o5458 then
          if UnlockLibrary.State.LastKillStatTotal == nil then
            UnlockLibrary.State.LastKillStatTotal = _o5458
          elseif _o5458 > UnlockLibrary.State.LastKillStatTotal then
            UnlockLibrary.State.LastKillStatTotal = _o5458
            if UnlockLibrary.State.EquippedExplosion ~= "" then
              _o5265()
            end
          elseif _o5458 < UnlockLibrary.State.LastKillStatTotal then
            UnlockLibrary.State.LastKillStatTotal = _o5458
          end
        end
        for _o5459 = #_o5220, 1, -1 do
          if os.clock() - _o5220[_o5459].Time > 2 then
            table.remove(_o5220, _o5459)
          end
        end
        task.wait(0.59999999999999998)
      end
    end)
    Maid.UnlockExplosionHookLoop = task.spawn(function()
      while _o5224() do
        local _o5460 = Services.ReplicatedStorage:FindFirstChild("Remotes")
        if _o5460 then
          for _o5461, _o5462 in pairs(UnlockLibrary.ExplosionRemotes) do
            local _o5463 = _o5460:FindFirstChild(_o5462)
            if _o5463 and _o5463:IsA("RemoteEvent") then
              local _o5464, _o5465 = pcall(getconnections, _o5463.OnClientEvent)
              if _o5464 and typeof(_o5465) == "table" then
                for _o5466, _o5467 in pairs(_o5465) do
                  local _o5468
                  pcall(function()
                    _o5468 = _o5467.Function
                  end)
                  if _o5468 and not _o5219[_o5468] and not (isourclosure and isourclosure(_o5468)) then
                    _o5219[_o5468] = true
                    pcall(function()
                      _o5467:Disable()
                    end)
                    table.insert(_o5218, _o5467)
                    local _o5469, _o5470 = _o5468, _o5462
                    local function _o5471(...)
                      local _o5472 = {...}
                      local _o5473 = _o5472
                      if UnlockLibrary.State.EquippedExplosion ~= "" then
                        local _o5474, _o5475 = UnlockLibrary.GetExplosionPositionFromArguments(_o5472), UnlockLibrary.ArgumentsIndicateLocalKill(_o5472, _o5470)
                        _o5473 = UnlockLibrary.PatchExplosionArguments(_o5470, _o5472, UnlockLibrary.State.EquippedExplosion, _o5475)
                        if _o5475 then
                          _o5265(_o5474)
                        elseif _o5470 ~= "PlayExplosionEffect" then
                          _o5262(_o5474)
                        end
                        if _o5470 == "PlayExplosionEffect" and (_o5475 or UnlockLibrary.State.KillWindowUntil > os.clock()) then
                          return
                        end
                      end
                      if setthreadidentity then
                        pcall(setthreadidentity, 2)
                      end
                      pcall(_o5469, unpack(_o5473))
                    end
                    _o5219[_o5471] = true
                    _o5225(_o5215, _o5463.OnClientEvent:Connect(_o5471))
                  end
                end
              end
            end
          end
        end
        task.wait(1)
      end
    end)
    Maid.UnlockExplosionRespawn = Utility:GetPlayer().CharacterAdded:Connect(function(_o5476)
      task.wait(0.75)
      if _o5224() and UnlockLibrary.State.EquippedExplosion ~= "" then
        pcall(function()
          _o5476:SetAttribute("CurrentlyEquippedExplosion", UnlockLibrary.State.EquippedExplosion)
        end)
        _o5245()
      end
    end)
    EmoteLibrary.InstallAnimationHooks()
    Maid.UnlockWheelLoop = task.spawn(function()
      EmoteLibrary.RefreshCatalog()
      local _o5477 = 0
      while _o5224() do
        if EmoteLibrary.GetWheelContent() and os.clock() - _o5223 >= 0.34999999999999998 then
          _o5223 = os.clock()
          _o5391()
        end
        if _o5477 < 60 and not _o5408() then
          _o5477 = _o5477 + 1
        else
          _o5477 = 60
        end
        task.wait(3)
      end
    end)
    Maid.UnlockEmoteRespawn = Utility:GetPlayer().CharacterAdded:Connect(function(_o5478)
      _o5268()
      local _o5479 = _o5478:WaitForChild("Humanoid", 10)
      if _o5479 then
        Utility:KillMaidInstance("UnlockEmoteDied")
        Maid.UnlockEmoteDied = _o5479.Died:Connect(_o5268)
      end
    end)
    local _o5480 = Utility:GetCharacterTimeout()
    local _o5481 = _o5480 and _o5480:FindFirstChildOfClass("Humanoid")
    if _o5481 then
      Maid.UnlockEmoteDied = _o5481.Died:Connect(_o5268)
    end
  end}, "WriteHere")
  Sections[_o5212]:SubLabel({Name = "Unlocks the in-game Shop and Emote Wheel. Click a card there to equip. Visual only."})
end
_o5055["Games/Blade Ball/Features/Visualizer.lua"] = function(...)
  local _o5482 = "Visualizer"
  Sections[_o5482]:Toggle({Name = "Visualize Ring", KeybindEnabled = true, Default = false, Callback = function(_o5483)
    if not _o5483 then
      Utility:KillMaidInstance("RingVisualize")
      Utility:KillMaidInstance("RingVisualizerPart")
      return
    end
    Maid.RingVisualizerPart = BladeLibrary.CreateVisualizerPart("RingVisualizer", Color3.fromRGB(0, 0, 255))
    Maid.RingVisualize = Services.RunService.RenderStepped:Connect(function()
      local _o5484, _o5485 = BladeLibrary.GetCurrentBall(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      Maid.RingVisualizerPart.Transparency = NonomyLibrary:ReturnFeatures()["Ring_Transparency"]:GetValue()
      if _o5484 and _o5485 then
        BladeLibrary.ResizeVisualizerTo(Maid.RingVisualizerPart, _o5484.Position, _o5485)
      end
    end)
  end}, "WriteHere")
  Sections[_o5482]:Slider({Name = "Ring Transparency", Default = 0.80000000000000004, Minimum = 0, Maximum = 1, DisplayMethod = "Tenths", Callback = function(_o5486)
  end}, "WriteHere")
  Sections[_o5482]:Divider()
  Sections[_o5482]:Toggle({Name = "Visualize Ping", KeybindEnabled = true, Default = false, Callback = function(_o5487)
    if not _o5487 then
      Utility:KillMaidInstance("PingVisualize")
      Utility:KillMaidInstance("PingVisualizerPart")
      return
    end
    Maid.PingVisualizerPart = BladeLibrary.CreateVisualizerPart("PingVisualizer", Color3.fromRGB(250, 250, 100))
    Maid.PingVisualize = Services.RunService.RenderStepped:Connect(function()
      local _o5488, _o5489 = BladeLibrary.GetCurrentBall(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      Maid.PingVisualizerPart.Transparency = NonomyLibrary:ReturnFeatures()["Ping_Transparency"]:GetValue()
      if _o5488 and _o5489 then
        BladeLibrary.ResizeVisualizerTo(Maid.PingVisualizerPart, BladeLibrary.GetPredictedBallPosition(_o5488), _o5489)
      end
    end)
  end}, "WriteHere")
  Sections[_o5482]:Slider({Name = "Ping Transparency", Default = 0.84999999999999998, Minimum = 0, Maximum = 1, DisplayMethod = "Tenths", Callback = function(_o5490)
  end}, "WriteHere")
  Sections[_o5482]:Divider()
  Sections[_o5482]:Toggle({Name = "Ball Distance", KeybindEnabled = true, Default = false, Callback = function(_o5491)
    if not _o5491 then
      Utility:KillMaidInstance("BallDistance")
      if not NonomyLibrary:ReturnFeatures()["Ball_Speed"].State then
        BladeLibrary.ClearBallInformation()
      end
      return
    end
    Maid.BallDistance = Services.RunService.RenderStepped:Connect(function()
      local _o5492 = NonomyLibrary:ReturnFeatures()
      BladeLibrary.UpdateBallInformation(BladeLibrary.GetCurrentBall(), _o5492["Ball_Distance"].State, _o5492["Ball_Speed"].State, _o5492["Text_Transparency"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o5482]:Toggle({Name = "Ball Speed", KeybindEnabled = true, Default = false, Callback = function(_o5493)
    if not _o5493 then
      Utility:KillMaidInstance("BallSpeed")
      if not NonomyLibrary:ReturnFeatures()["Ball_Distance"].State then
        BladeLibrary.ClearBallInformation()
      end
      return
    end
    Maid.BallSpeed = Services.RunService.RenderStepped:Connect(function()
      local _o5494 = NonomyLibrary:ReturnFeatures()
      BladeLibrary.UpdateBallInformation(BladeLibrary.GetCurrentBall(), _o5494["Ball_Distance"].State, _o5494["Ball_Speed"].State, _o5494["Text_Transparency"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o5482]:Slider({Name = "Text Transparency", Default = 0, Minimum = 0, Maximum = 1, DisplayMethod = "Tenths", Callback = function(_o5495)
  end}, "WriteHere")
  Sections[_o5482]:Divider()
  Sections[_o5482]:Toggle({Name = "No Render", KeybindEnabled = true, Default = false, Callback = function(_o5496)
    local _o5497 = Utility:GetPlayer().PlayerScripts:FindFirstChild("EffectScripts")
    local _o5498 = _o5497 and _o5497:FindFirstChild("ClientFX")
    if not _o5496 then
      Utility:KillMaidInstance("NoRender")
      if _o5498 then
        _o5498.Disabled = false
      end
      return
    end
    if _o5498 then
      _o5498.Disabled = true
    end
    Maid.NoRender = Services.Workspace.Runtime.ChildAdded:Connect(function(_o5499)
      Services.Debris:AddItem(_o5499, 0)
    end)
  end}, "WriteHere")
end
_o5055["Games/Blade Ball/Library/BladeLibrary.lua"] = function(...)
  local _o5500 = {}
  _o5500.DetectionState = {Infinity = false, DeathSlash = false, TimeHole = false, SlashesOfFury = false}
  _o5500.LastParryTime = 0
  _o5500.SmartMode = false
  _o5500.ActiveEmoteTrack = nil
  _o5500.CurveNames = {"Camera", "Random", "Accelerated", "Backwards", "Slow", "High", "Left", "Right"}
  _o5500.ParryPatch = {KeyTable = nil, TransformFunction = nil, ParryHash = nil, ParryRemote = nil, Ready = false}
  _o5500.Properties = {Parried = false, TrainingParried = false, TornadoTime = tick(), CurveMode = 1, Accuracy = 50, DivisorMultiplier = 0.87323232323232147, TriggerbotEnabled = false, HumanizerEnabled = false, HumanizerMinAccuracy = 1, HumanizerMaxAccuracy = 50, HumanizerLastUpdate = 0, HumanizerNextChange = 0}
  _o5500.BallProperties = {LastWarping = tick(), LerpRadians = 0, Curving = tick()}
  _o5500.PlaystyleConfig = {Aggressive = {MoveSpeed = 1.5, JumpChance = 0.40000000000000002, PatternChance = 0.5, DetectionRadius = 80, ChaseBehavior = true, IdleChance = 0}, Passive = {MoveSpeed = 0.80000000000000004, JumpChance = 0.10000000000000001, PatternChance = 0.20000000000000001, DetectionRadius = 0, ChaseBehavior = false, IdleChance = 0.10000000000000001}, Idle = {MoveSpeed = 0, JumpChance = 0.050000000000000003, PatternChance = 0.050000000000000003, DetectionRadius = 0, ChaseBehavior = false, IdleChance = 0.69999999999999996}, Scared = {MoveSpeed = 2, JumpChance = 0.59999999999999998, PatternChance = 0.10000000000000001, DetectionRadius = 100, ChaseBehavior = false, AvoidPlayers = true, IdleChance = 0}, Hacker = {MoveSpeed = 3, JumpChance = 0.29999999999999999, PatternChance = 0.80000000000000004, DetectionRadius = 50, ChaseBehavior = false, IdleChance = 0}}
  function _o5500.GetRandomPosition(_o5501)
    local _o5502, _o5503 = math.random() * math.pi * 2, math.random(5, _o5501)
    return Vector3.new(math.cos(_o5502) * _o5503, 0, math.sin(_o5502) * _o5503)
  end
  function _o5500.GetLocationKey(_o5504)
    return math.floor(_o5504.X / 10) .. "," .. math.floor(_o5504.Z / 10)
  end
  function _o5500.IsPathClear(_o5505, _o5506)
    local _o5507, _o5508 = Vector3.new(0, 3, 0), _o5506 - _o5505
    local _o5509 = _o5508.Magnitude
    if _o5509 <= 0.10000000000000001 then
      return true
    end
    local _o5510 = RaycastParams.new()
    _o5510.FilterType = Enum.RaycastFilterType.Exclude
    _o5510.FilterDescendantsInstances = {Utility:GetCharacter()}
    local _o5511 = Services.Workspace:Raycast(_o5505 + _o5507, _o5508.Unit * _o5509, _o5510)
    return _o5511 == nil
  end
  function _o5500.IsNearAnyZone(_o5512, _o5513, _o5514)
    for _o5515, _o5516 in pairs(_o5513) do
      if (_o5512 - _o5516).Magnitude < _o5514 then
        return true
      end
    end
    return false
  end
  function _o5500.FindInteractiveAvoidZones()
    local _o5517, _o5518 = {}, Services.Workspace:FindFirstChild("Spawn")
    if not _o5518 then
      return _o5517
    end
    for _o5519, _o5520 in pairs(_o5518:GetDescendants()) do
      if _o5520:IsA("ProximityPrompt") and _o5520.Enabled or _o5520:IsA("TouchTransmitter") then
        local _o5521 = _o5520.Parent
        if _o5521 and _o5521:IsA("BasePart") then
          table.insert(_o5517, _o5521.Position)
        end
      elseif _o5520:IsA("Humanoid") then
        local _o5522 = _o5520.Parent
        local _o5523 = _o5522 and _o5522:FindFirstChild("HumanoidRootPart")
        if _o5523 and not Services.Players:GetPlayerFromCharacter(_o5522) then
          table.insert(_o5517, _o5523.Position)
        end
      end
    end
    return _o5517
  end
  function _o5500.FindRoamTarget(_o5524, _o5525, _o5526, _o5527, _o5528)
    for _o5529 = 1, 10 do
      local _o5530 = _o5524 + _o5500.GetRandomPosition(_o5525)
      local _o5531, _o5532 = _o5526[_o5500.GetLocationKey(_o5530)], _o5527 and _o5500.IsNearAnyZone(_o5530, _o5527, _o5528 or 15)
      if not _o5531 and not _o5532 and _o5500.IsPathClear(_o5524, _o5530) then
        return _o5530
      end
    end
    return _o5524 + _o5500.GetRandomPosition(_o5525)
  end
  function _o5500.TurnTowards(_o5533, _o5534, _o5535)
    local _o5536 = _o5533.CFrame
    local _o5537 = CFrame.new(_o5536.Position) * CFrame.Angles(0, _o5534, 0)
    _o5533.CFrame = _o5536:Lerp(_o5537, _o5535)
  end
  function _o5500.PerformPattern(_o5538, _o5539)
    local _o5540 = _o5538:FindFirstChild("HumanoidRootPart")
    if not _o5540 then
      return
    end
    if _o5539 == "Spins" then
      for _o5541 = 1, 3 do
        _o5540.CFrame = _o5540.CFrame * CFrame.Angles(0, math.rad(120), 0)
        wait(0.10000000000000001)
      end
    elseif _o5539 == "Helix" then
      local _o5542 = _o5540.Position
      for _o5543 = 1, 10 do
        local _o5544, _o5545 = _o5543 / 10 * math.pi * 2, _o5543 * 0.5
        local _o5546, _o5547 = math.cos(_o5544) * 5, math.sin(_o5544) * 5
        _o5540.CFrame = CFrame.new(_o5542 + Vector3.new(_o5546, _o5545, _o5547))
        wait(0.10000000000000001)
      end
    elseif _o5539 == "Confident" then
      local _o5548 = _o5538:FindFirstChild("Humanoid")
      if _o5548 then
        _o5548:ChangeState(Enum.HumanoidStateType.Jumping)
        wait(0.20000000000000001)
        _o5540.CFrame = _o5540.CFrame * CFrame.Angles(math.rad(45), 0, 0)
        wait(0.29999999999999999)
      end
    end
  end
  function _o5500.GetNearestPlayer(_o5549, _o5550)
    local _o5551 = _o5549:FindFirstChild("HumanoidRootPart")
    if not _o5551 then
      return nil
    end
    local _o5552, _o5553 = nil, _o5550
    for _o5554, _o5555 in pairs(Services.Players:GetPlayers()) do
      if _o5555 ~= Utility:GetPlayer() and _o5555.Character then
        local _o5556 = _o5555.Character:FindFirstChild("HumanoidRootPart")
        if _o5556 then
          local _o5557 = (_o5551.Position - _o5556.Position).Magnitude
          if _o5557 < _o5553 then
            _o5552 = _o5556
            _o5553 = _o5557
          end
        end
      end
    end
    return _o5552
  end
  function _o5500.GetActiveBalls()
    local _o5558, _o5559 = {}, Services.Workspace:FindFirstChild("Balls")
    if not _o5559 then
      return _o5558
    end
    for _o5560, _o5561 in pairs(_o5559:GetChildren()) do
      if _o5561:GetAttribute("realBall") then
        _o5561.CanCollide = false
        table.insert(_o5558, _o5561)
      end
    end
    return _o5558
  end
  function _o5500.GetActiveTrainingBall()
    local _o5562 = Services.Workspace:FindFirstChild("TrainingBalls")
    if not _o5562 then
      return nil
    end
    for _o5563, _o5564 in pairs(_o5562:GetChildren()) do
      if _o5564:GetAttribute("realBall") then
        return _o5564
      end
    end
    return nil
  end
  function _o5500.GetCurrentBall()
    return _o5500.GetActiveBalls()[1]
  end
  function _o5500.CreateVisualizerPart(_o5565, _o5566)
    local _o5567 = Instance.new("Part")
    _o5567.Name = _o5565
    _o5567.Size = Vector3.new(1, 1, 1)
    _o5567.Anchored = true
    _o5567.CanCollide = false
    _o5567.Transparency = 0.20000000000000001
    _o5567.CastShadow = false
    _o5567.Material = Enum.Material.ForceField
    _o5567.Color = _o5566
    _o5567.Shape = Enum.PartType.Ball
    _o5567.Parent = Services.Workspace
    return _o5567
  end
  function _o5500.ResizeVisualizerTo(_o5568, _o5569, _o5570)
    local _o5571 = (_o5569 - _o5570.Position).Magnitude
    _o5568.Size = Vector3.new(_o5571, _o5571, _o5571)
    _o5568.CFrame = CFrame.new(_o5570.Position) * CFrame.Angles(math.rad(90), 0, 0)
  end
  function _o5500.GetPing()
    local _o5572 = Services.Stats:FindFirstChild("Network")
    local _o5573 = _o5572 and _o5572:FindFirstChild("ServerStatsItem")
    local _o5574 = _o5573 and _o5573:FindFirstChild("Data Ping")
    if not _o5574 then
      return 0
    end
    local _o5575, _o5576 = pcall(function()
      return _o5574:GetValue()
    end)
    return _o5575 and _o5576 or 0
  end
  function _o5500.GetPredictedBallPosition(_o5577)
    local _o5578 = _o5500.GetPing()
    return _o5577.Position + _o5577.Velocity * (_o5578 / 1000)
  end
  function _o5500.CreateBallInformation(_o5579)
    local _o5580 = Instance.new("BillboardGui")
    _o5580.Name = "BallInformation"
    _o5580.Size = UDim2.new(4, 0, 1, 0)
    _o5580.StudsOffset = Vector3.new(-1.8, 5, 0)
    _o5580.Adornee = _o5579
    _o5580.Parent = _o5579
    local _o5581 = Instance.new("TextLabel")
    _o5581.Size = UDim2.new(2, 0, 2, 0)
    _o5581.BackgroundTransparency = 1
    _o5581.TextColor3 = Color3.fromRGB(0, 0, 0)
    _o5581.TextScaled = true
    _o5581.Font = Enum.Font.SourceSansBold
    _o5581.Parent = _o5580
    return _o5581
  end
  function _o5500.UpdateBallInformation(_o5582, _o5583, _o5584, _o5585)
    local _o5586 = Utility:GetHumanoidRootPart()
    if not _o5582 or not _o5586 then
      return
    end
    local _o5587 = {}
    if _o5584 then
      table.insert(_o5587, "Speed: " .. math.floor(_o5582.Velocity.Magnitude))
    end
    if _o5583 then
      table.insert(_o5587, "Distance: " .. math.floor((_o5582.Position - _o5586.Position).Magnitude))
    end
    local _o5588 = _o5582:FindFirstChild("BallInformation")
    local _o5589 = _o5588 and _o5588:FindFirstChildWhichIsA("TextLabel")
    if not _o5589 then
      _o5589 = _o5500.CreateBallInformation(_o5582)
    end
    _o5589.Text = table.concat(_o5587, "\n")
    _o5589.TextTransparency = _o5585
  end
  function _o5500.ClearBallInformation()
    for _o5590, _o5591 in pairs(Services.Workspace.Balls:GetChildren()) do
      local _o5592 = _o5591:FindFirstChild("BallInformation")
      if _o5592 then
        _o5592:Destroy()
      end
    end
  end
  function _o5500.CreateAbilityLabel(_o5593)
    local _o5594 = _o5593.Character and _o5593.Character:FindFirstChild("Head")
    if not _o5594 then
      return nil
    end
    local _o5595 = Instance.new("BillboardGui")
    _o5595.Name = "AbilityESP"
    _o5595.Adornee = _o5594
    _o5595.Size = UDim2.new(0, 150, 0, 30)
    _o5595.StudsOffset = Vector3.new(0, 2.5, 0)
    _o5595.AlwaysOnTop = true
    _o5595.Parent = _o5594
    local _o5596 = Instance.new("TextLabel")
    _o5596.Size = UDim2.new(1, 0, 1, 0)
    _o5596.BackgroundTransparency = 1
    _o5596.TextColor3 = Color3.fromRGB(255, 255, 255)
    _o5596.TextStrokeTransparency = 0.5
    _o5596.Font = Enum.Font.GothamBold
    _o5596.TextSize = 14
    _o5596.Parent = _o5595
    return _o5596
  end
  function _o5500.ClearAbilityESP()
    for _o5597, _o5598 in pairs(Services.Players:GetPlayers()) do
      local _o5599 = _o5598.Character and _o5598.Character:FindFirstChild("Head")
      local _o5600 = _o5599 and _o5599:FindFirstChild("AbilityESP")
      if _o5600 then
        _o5600:Destroy()
      end
    end
  end
  function _o5500.Parry()
    local _o5601 = tick()
    if _o5601 - _o5500.LastParryTime < 0.014999999999999999 then
      return false
    end
    _o5500.LastParryTime = _o5601
    Utility:SendKey("F", 0.029999999999999999)
    return true
  end
  function _o5500.GetSwordsModule()
    return require(cloneref(Services.ReplicatedStorage.Shared.ReplicatedInstances.Swords))
  end
  function _o5500.NeutralizeSwordEquipGuard()
    local _o5602 = _o5500.GetSwordsModule()
    local _o5603 = rawget(_o5602, "EquipSwordTo")
    if typeof(_o5603) ~= "function" then
      return
    end
    local _o5604 = debug.getupvalues(_o5603)
    for _o5605, _o5606 in pairs(_o5604) do
      if typeof(_o5606) == "boolean" then
        debug.setupvalue(_o5603, _o5605, false)
        break
      end
    end
  end
  function _o5500.EquipSwordVisual(_o5607, _o5608)
    local _o5609 = _o5500.GetSwordsModule()
    pcall(function()
      _o5609:EquipSwordTo(_o5607, _o5608)
    end)
  end
  function _o5500.RemoveStraySwordModels(_o5610, _o5611)
    for _o5612, _o5613 in pairs(_o5610:GetChildren()) do
      if _o5613:IsA("Model") and _o5613.Name ~= _o5611 then
        _o5613:Destroy()
      end
    end
  end
  function _o5500.GetAllSwordNames()
    local _o5614, _o5615 = _o5500.GetSwordsModule(), {}
    for _o5616, _o5617 in pairs(_o5614._swordListByRarity) do
      for _o5618 in pairs(_o5617) do
        table.insert(_o5615, _o5618)
      end
    end
    table.sort(_o5615)
    return _o5615
  end
  function _o5500.GetExplosionNames()
    local _o5619, _o5620 = Services.ReplicatedStorage.Misc:FindFirstChild("DataExplosions"), {}
    if not _o5619 then
      return _o5620
    end
    for _o5621, _o5622 in pairs(_o5619:GetChildren()) do
      table.insert(_o5620, _o5622.Name)
    end
    table.sort(_o5620)
    return _o5620
  end
  function _o5500.GetExplosionTemplate(_o5623)
    local _o5624 = Services.ReplicatedStorage.Shared.ReplicatedInstances.Explosions
    local _o5625 = _o5624:FindFirstChild("GetInstance")
    if not _o5625 or not _o5623 then
      return nil
    end
    local _o5626, _o5627 = pcall(function()
      return _o5625:Invoke(_o5623)
    end)
    return _o5626 and typeof(_o5627) == "Instance" and _o5627 or nil
  end
  function _o5500.SpawnExplosionEffect(_o5628, _o5629)
    local _o5630 = _o5500.GetExplosionTemplate(_o5629)
    if not _o5630 then
      return
    end
    local _o5631 = _o5630:Clone()
    local _o5632 = _o5631:IsA("BasePart") and _o5631 or _o5631:FindFirstChildWhichIsA("BasePart", true)
    if _o5632 then
      _o5632.Anchored = true
      _o5632.CanCollide = false
      _o5632.CFrame = CFrame.new(_o5628)
    end
    _o5631.Parent = Services.Workspace:FindFirstChild("Runtime") or Services.Workspace
    for _o5633, _o5634 in pairs(_o5631:GetDescendants()) do
      if _o5634:IsA("ParticleEmitter") then
        _o5634:Emit(_o5634:GetAttribute("EmitCount") or 40)
      elseif _o5634:IsA("Sound") then
        _o5634:Play()
      elseif _o5634:IsA("PointLight") or _o5634:IsA("SpotLight") then
        _o5634.Enabled = true
      end
    end
    Services.Debris:AddItem(_o5631, 3)
  end
  function _o5500.GetEmoteCatalog()
    local _o5635, _o5636 = Services.ReplicatedStorage.Misc:FindFirstChild("Emotes"), {}
    if not _o5635 then
      return _o5636
    end
    for _o5637, _o5638 in pairs(_o5635:GetDescendants()) do
      if _o5638:IsA("Animation") then
        table.insert(_o5636, {Name = _o5638:GetAttribute("EmoteName") or _o5638.Name, Animation = _o5638})
      end
    end
    table.sort(_o5636, function(_o5639, _o5640)
      return _o5639.Name < _o5640.Name
    end)
    return _o5636
  end
  function _o5500.GetEmoteNames(_o5641)
    local _o5642 = {}
    for _o5643, _o5644 in pairs(_o5641) do
      table.insert(_o5642, _o5644.Name)
    end
    return _o5642
  end
  function _o5500.FindEmoteEntry(_o5645, _o5646)
    for _o5647, _o5648 in pairs(_o5645) do
      if _o5648.Name == _o5646 then
        return _o5648
      end
    end
    return nil
  end
  function _o5500.PlayEmoteAnimation(_o5649, _o5650)
    local _o5651 = _o5649 and _o5649:FindFirstChildOfClass("Humanoid")
    local _o5652 = _o5651 and _o5651:FindFirstChildOfClass("Animator")
    if not _o5652 or not _o5650 then
      return nil
    end
    local _o5653, _o5654 = pcall(function()
      return _o5652:LoadAnimation(_o5650.Animation)
    end)
    if not _o5653 or not _o5654 then
      return nil
    end
    _o5654.Priority = Enum.AnimationPriority.Action4
    _o5654.Looped = true
    _o5654:Play(0.14999999999999999)
    for _o5655, _o5656 in pairs(_o5650.Animation:GetDescendants()) do
      if _o5656:IsA("Sound") then
        _o5656:Play()
      end
    end
    return _o5654
  end
  function _o5500.StopEmoteAnimation(_o5657)
    if not _o5657 then
      return
    end
    _o5657.Looped = false
    _o5657:Stop(0.20000000000000001)
  end
  function _o5500.FindSwordsController()
    local _o5658 = Services.ReplicatedStorage:FindFirstChild("Remotes")
    local _o5659 = _o5658 and _o5658:FindFirstChild("FireSwordInfo")
    if not _o5659 then
      return nil
    end
    for _o5660, _o5661 in pairs(getconnections(_o5659.OnClientEvent)) do
      if _o5661.Function and islclosure(_o5661.Function) then
        local _o5662 = debug.getupvalues(_o5661.Function)
        if #_o5662 == 1 and typeof(_o5662[1]) == "table" then
          return _o5662[1]
        end
      end
    end
    return nil
  end
  function _o5500.ApplySwordAnimation(_o5663, _o5664)
    if typeof(_o5663.SetSword) ~= "function" then
      return
    end
    pcall(function()
      _o5663:SetSword(_o5664)
    end)
  end
  function _o5500.ApplySwordFX(_o5665, _o5666)
    pcall(function()
      if _o5665.currentSword ~= nil then
        _o5665.currentSword = _o5666
      end
      if _o5665.SwordFX ~= nil then
        _o5665.SwordFX = _o5666
      end
    end)
  end
  function _o5500.InitializeParryPatch()
    task.spawn(function()
      local _o5667 = Services.ReplicatedStorage:WaitForChild("Controllers", 15)
      if not _o5667 then
        return
      end
      local _o5668
      for _o5669, _o5670 in pairs(_o5667:GetChildren()) do
        if _o5670.Name:sub(1, 16) == "SwordsController" then
          _o5668 = _o5670
          break
        end
      end
      if not _o5668 then
        return
      end
      local _o5671 = _o5668:WaitForChild("PRY", 15)
      if not _o5671 then
        return
      end
      local _o5672 = require(_o5671)
      local _o5673 = debug.getupvalues(_o5672)
      if not _o5673 or #_o5673 < 8 then
        return
      end
      _o5500.ParryPatch.KeyTable = _o5673[3]
      _o5500.ParryPatch.TransformFunction = _o5673[4]
      _o5500.ParryPatch.ParryHash = _o5673[8]
    end)
    local _o5674, _o5675 = {}, {}
    local function _o5676(_o5677)
      return #_o5677 == 8 and type(_o5677[2]) == "string" and type(_o5677[3]) == "string" and type(_o5677[4]) == "number" and typeof(_o5677[5]) == "CFrame" and type(_o5677[6]) == "table" and type(_o5677[7]) == "table" and type(_o5677[8]) == "boolean"
    end
    local function _o5678(_o5679)
      if _o5674[_o5679] then
        return
      end
      local _o5680 = getrawmetatable(_o5679)
      if _o5675[_o5680] then
        return
      end
      _o5675[_o5680] = true
      setreadonly(_o5680, false)
      local _o5681 = _o5680.__index
      _o5680.__index = function(_o5682, _o5683)
        if _o5683 == "FireServer" and _o5682:IsA("RemoteEvent") or _o5683 == "InvokeServer" and _o5682:IsA("RemoteFunction") then
          return function(_o5684, ...)
            local _o5685 = {...}
            if _o5676(_o5685) and not _o5674[_o5682] then
              _o5674[_o5682] = _o5685
              _o5500.ParryPatch.Ready = true
              _o5500.ParryPatch.ParryRemote = _o5682
            end
            return _o5681(_o5682, _o5683)(_o5684, unpack(_o5685))
          end
        end
        return _o5681(_o5682, _o5683)
      end
      setreadonly(_o5680, true)
    end
    for _o5686, _o5687 in pairs(Services.ReplicatedStorage:GetDescendants()) do
      if _o5687:IsA("RemoteEvent") or _o5687:IsA("RemoteFunction") then
        _o5678(_o5687)
      end
    end
  end
  function _o5500.FireParry(_o5688, _o5689, _o5690)
    local _o5691 = _o5500.ParryPatch
    if not _o5691.Ready or not _o5691.KeyTable then
      return false
    end
    local _o5692 = _o5691.KeyTable[1]
    local _o5693 = _o5691.KeyTable[2] and _o5691.KeyTable[2][_o5692]
    if not _o5693 then
      return false
    end
    local _o5694, _o5695 = pcall(_o5691.TransformFunction, _o5693, "TIME")
    if not _o5694 or not _o5695 then
      _o5694, _o5695 = pcall(_o5691.TransformFunction, _o5693)
      if not _o5694 or not _o5695 then
        return false
      end
    end
    local _o5696 = Services.Workspace:GetServerTimeNow() * 100
    local _o5697, _o5698 = tostring(math.floor(_o5696)), {}
    for _o5699 = 1, #_o5697 do
      local _o5700 = (_o5699 - 1) % #_o5695 + 1
      local _o5701, _o5702 = string.byte(_o5695, _o5700), (string.byte(_o5697, _o5699) + _o5699) % 256
      _o5698[_o5699] = string.char(bit32.bxor(_o5702, _o5701))
    end
    local _o5703 = table.concat(_o5698)
    return pcall(function()
      _o5691.ParryRemote:FireServer(_o5691.ParryHash, _o5693, _o5703, 0.5, _o5688, _o5689, _o5690, false)
    end)
  end
  function _o5500.GetClosestPlayerToCursor()
    local _o5704, _o5705 = Utility:GetCamera(), Utility:GetHumanoidRootPart()
    if not _o5705 then
      return nil
    end
    local _o5706, _o5707 = pcall(function()
      return Services.UserInputService:GetMouseLocation()
    end)
    if not _o5706 then
      return nil
    end
    local _o5708 = _o5704:ScreenPointToRay(_o5707.X, _o5707.Y)
    local _o5709, _o5710, _o5711 = CFrame.lookAt(_o5708.Origin, _o5708.Origin + _o5708.Direction), -math.huge
    for _o5712, _o5713 in pairs(Services.Players:GetPlayers()) do
      local _o5714 = false
      repeat
        if _o5713 == Utility:GetPlayer() or not _o5713.Character then
          _o5714 = true
          break
        end
        local _o5715 = _o5713.Character:FindFirstChild("HumanoidRootPart")
        if not _o5715 then
          _o5714 = true
          break
        end
        local _o5716 = (_o5715.Position - _o5704.CFrame.Position).Unit
        local _o5717 = _o5709.LookVector:Dot(_o5716)
        if _o5717 > _o5710 then
          _o5710 = _o5717
          _o5711 = _o5715
        end
        _o5714 = true
      until true
      if not _o5714 then
        break
      end
    end
    return _o5711
  end
  function _o5500.GetCurveTargetPosition(_o5718, _o5719)
    local _o5720 = _o5500.GetClosestPlayerToCursor()
    return _o5720 and _o5720.Position or _o5718.Position + _o5719.CFrame.LookVector * 100
  end
  function _o5500.GetCurveCFrame(_o5721, _o5722, _o5723)
    local _o5724 = _o5500.GetCurveTargetPosition(_o5722, _o5723)
    local _o5734 = {function()
      return _o5723.CFrame
    end, function()
        local _o5725, _o5726, _o5727, _o5728, _o5729 = (_o5724 - _o5722.Position).Unit, nil, nil, nil, 0
        repeat
          _o5726 = Vector3.new(math.random(-4000, 4000), math.random(-4000, 4000), math.random(-4000, 4000))
          _o5727 = (_o5724 + _o5726 - _o5722.Position).Unit
          _o5728 = _o5725:Dot(_o5727)
          _o5729 = _o5729 + 1
        until _o5728 < 0.94999999999999996 or _o5729 > 10
        return CFrame.new(_o5722.Position, _o5724 + _o5726)
      end, function()
          return CFrame.new(_o5722.Position, _o5724 + Vector3.new(0, 5, 0))
        end, function()
            local _o5730 = (_o5722.Position - _o5724).Unit
            local _o5731 = _o5722.Position + _o5730 * 10000 + Vector3.new(0, 1000, 0)
            return CFrame.new(_o5723.CFrame.Position, _o5731)
          end, function()
              return CFrame.new(_o5722.Position, _o5724 + Vector3.new(0, -9e+018, 0))
            end, function()
                return CFrame.new(_o5722.Position, _o5724 + Vector3.new(0, 9e+018, 0))
              end, function()
                  local _o5732 = -_o5723.CFrame.RightVector * 10000
                  return CFrame.new(_o5722.Position, _o5722.Position + _o5732)
                end, function()
                    local _o5733 = _o5723.CFrame.RightVector * 10000
                    return CFrame.new(_o5722.Position, _o5722.Position + _o5733)
                  end}
    local _o5735 = _o5734[_o5721]
    return _o5735 and _o5735() or _o5723.CFrame
  end
  function _o5500.GetMouseLocationTable(_o5736)
    local _o5737, _o5738 = pcall(function()
      return Services.UserInputService:GetMouseLocation()
    end)
    if _o5737 and _o5738 then
      return {_o5738.X, _o5738.Y}
    end
    local _o5739 = _o5736.ViewportSize
    return {_o5739.X / 2, _o5739.Y / 2}
  end
  function _o5500.GetScreenPositions(_o5740)
    local _o5741, _o5742 = {}, Services.Workspace:FindFirstChild("Alive")
    if not _o5742 then
      return _o5741
    end
    for _o5743, _o5744 in pairs(_o5742:GetChildren()) do
      if _o5744.PrimaryPart then
        local _o5745, _o5746 = pcall(function()
          return _o5740:WorldToScreenPoint(_o5744.PrimaryPart.Position)
        end)
        if _o5745 then
          _o5741[_o5744.Name] = _o5746
        end
      end
    end
    return _o5741
  end
  function _o5500.FireParryRemote(_o5747)
    local _o5748 = Utility:GetCamera()
    local _o5749, _o5750, _o5751 = _o5500.GetCurveCFrame(_o5500.Properties.CurveMode, _o5747, _o5748), _o5500.GetScreenPositions(_o5748), _o5500.GetMouseLocationTable(_o5748)
    if _o5500.FireParry(_o5749, _o5750, _o5751) then
      return true
    end
    return _o5500.Parry()
  end
  function _o5500.UpdateDivisorMultiplier()
    _o5500.Properties.DivisorMultiplier = 0.69999999999999996 + (_o5500.Properties.Accuracy - 1) * 0.0035353535353535
  end
  function _o5500.UpdateRandomizedAccuracy(_o5752, _o5753)
    local _o5754 = _o5500.Properties
    if not _o5754.HumanizerEnabled then
      return
    end
    local _o5755 = os.clock()
    if _o5755 < _o5754.HumanizerLastUpdate + _o5754.HumanizerNextChange then
      return
    end
    _o5754.HumanizerLastUpdate = _o5755
    local _o5756, _o5757, _o5758 = _o5500.GetPing(), math.clamp(_o5752, 1, 50), math.clamp(_o5753, 1, 50)
    if _o5757 > _o5758 then
      _o5757, _o5758 = _o5758, _o5757
    end
    local _o5759, _o5760, _o5761, _o5762, _o5763 = math.clamp(_o5754.Accuracy, _o5757, _o5758), math.max(1, _o5758 - _o5757), _o5756 >= 90 and 0.75 or (_o5756 <= 50 and 1.25 or 1), math.random(1, 100), nil
    if _o5756 >= 90 then
      _o5763 = math.clamp(_o5759 + math.random(-1, 1), _o5757, _o5758)
    elseif _o5762 <= 45 then
      _o5763 = math.clamp(_o5759 + math.random(-2, 2), _o5757, _o5758)
    elseif _o5762 <= 80 then
      local _o5764 = math.random(2, math.max(3, math.floor(_o5760 * 0.20000000000000001)))
      local _o5765 = math.random() < 0.5 and -_o5764 or _o5764
      _o5763 = math.clamp(_o5759 + _o5765, _o5757, _o5758)
    else
      _o5763 = math.random(_o5757, _o5758)
    end
    if _o5763 then
      _o5754.Accuracy = _o5763
      _o5754.HumanizerNextChange = math.random(70, 140) / 100 / _o5761
      _o5500.UpdateDivisorMultiplier()
    end
  end
  function _o5500.StartHumanizerLoop()
    task.spawn(function()
      while task.wait(0.10000000000000001) do
        if _o5500.Properties.HumanizerEnabled then
          pcall(_o5500.UpdateRandomizedAccuracy, _o5500.Properties.HumanizerMinAccuracy, _o5500.Properties.HumanizerMaxAccuracy)
        end
      end
    end)
  end
  function _o5500.IsBallCurved()
    local _o5766, _o5767 = _o5500.BallProperties, _o5500.GetCurrentBall()
    if not _o5767 then
      return false
    end
    local _o5768 = Utility:GetCharacterTimeout()
    local _o5769 = _o5768 and _o5768.PrimaryPart
    if not _o5769 then
      return false
    end
    local _o5770 = _o5767:FindFirstChild("zoomies")
    if not _o5770 then
      return false
    end
    local _o5771 = _o5770.VectorVelocity or Vector3.new()
    local _o5772 = _o5771.Magnitude
    if _o5772 == 0 then
      return false
    end
    local _o5773, _o5774 = _o5771.Unit, _o5769.Position - _o5767.Position
    if _o5774.Magnitude == 0 then
      return false
    end
    local _o5775 = _o5774.Unit
    local _o5776, _o5777, _o5778, _o5779 = _o5775:Dot(_o5773), math.min(_o5772 / 100, 40), _o5773 - _o5771, 0
    if _o5778.Magnitude > 0 then
      _o5779 = _o5775:Dot(_o5778.Unit)
    end
    local _o5780, _o5781, _o5782 = _o5776 - _o5779, (_o5769.Position - _o5767.Position).Magnitude, _o5500.GetPing()
    local _o5783, _o5784, _o5785, _o5786 = 0.5 - _o5782 / 1000, _o5781 / _o5772 - _o5782 / 1000, 15 - math.min(_o5781 / 1000, 15) + _o5777, math.clamp(_o5776, -1, 1)
    local _o5787 = math.rad(math.asin(_o5786))
    _o5766.LerpRadians = Utility:LerpReturn(_o5766.LerpRadians, _o5787, 0.80000000000000004)
    if _o5772 > 0 and _o5784 > _o5782 / 10 then
      _o5785 = math.max(_o5785 - 15, 15)
    end
    if _o5781 < _o5785 then
      return false
    end
    if _o5780 < _o5783 then
      return true
    end
    if _o5766.LerpRadians < 0.017999999999999999 then
      _o5766.LastWarping = tick()
    end
    if tick() - _o5766.LastWarping < _o5784 / 1.5 then
      return true
    end
    if tick() - _o5766.Curving < _o5784 / 1.5 then
      return true
    end
    return _o5776 < _o5783
  end
  function _o5500.GetParryAccuracy(_o5788)
    local _o5789 = _o5788:FindFirstChild("zoomies")
    local _o5790, _o5791 = _o5789 and _o5789.VectorVelocity or Vector3.new(), _o5500.GetPing() / 10
    local _o5792, _o5793 = math.clamp(_o5791 / 10, 5, 17), _o5790.Magnitude
    local _o5794 = math.min(math.max(_o5793 - 9.5, 0), 650)
    local _o5795 = (2.3999999999999999 + _o5794 * 0.002) * _o5500.Properties.DivisorMultiplier
    return _o5792 + math.max(_o5793 / _o5795, 9.5)
  end
  function _o5500.ShouldSkipParryAttempt(_o5796, _o5797)
    local _o5798 = _o5796:FindFirstChild("AeroDynamicSlashVFX")
    if _o5798 then
      _o5798:Destroy()
      _o5500.Properties.TornadoTime = tick()
    end
    local _o5799 = Services.Workspace:FindFirstChild("Runtime")
    local _o5800 = _o5799 and _o5799:FindFirstChild("Tornado")
    if _o5800 then
      local _o5801 = (_o5800:GetAttribute("TornadoTime") or 1) + 0.31415900000000002
      if tick() - _o5500.Properties.TornadoTime < _o5801 then
        return true
      end
    end
    local _o5802 = _o5500.GetCurrentBall()
    if _o5802 and _o5802:GetAttribute("target") == Utility:GetPlayer().Name and _o5500.IsBallCurved() then
      return true
    end
    if _o5796:FindFirstChild("ComboCounter") then
      return true
    end
    local _o5803 = _o5797 and _o5797:FindFirstChild("HumanoidRootPart")
    if _o5803 and _o5803:FindFirstChild("SingularityCape") then
      return true
    end
    return false
  end
  function _o5500.IsDribbleActive()
    local _o5804 = Services.Workspace:FindFirstChild("Balls")
    if not _o5804 then
      return false
    end
    for _o5805, _o5806 in pairs(_o5804:GetChildren()) do
      if _o5806:GetAttribute("dribble") or _o5806:GetAttribute("Dribble") or _o5806:FindFirstChild("Dribble") or _o5806:FindFirstChild("Dribbling") then
        return true
      end
    end
    return false
  end
  function _o5500.HandlePhantomTransmission(_o5807)
    if _o5807.Name ~= "maxTransmission" and _o5807.Name ~= "transmissionpart" then
      return
    end
    local _o5808 = _o5807:FindFirstChildWhichIsA("WeldConstraint")
    if not _o5808 then
      return
    end
    local _o5809 = Utility:GetCharacter()
    local _o5810 = _o5809 and _o5809:FindFirstChild("HumanoidRootPart")
    if not _o5810 or _o5808.Part1 ~= _o5810 then
      return
    end
    local _o5811 = _o5500.GetCurrentBall()
    _o5808:Destroy()
    if not _o5811 then
      return
    end
    local _o5812
    _o5812 = Services.RunService.RenderStepped:Connect(function()
      local _o5813 = _o5811:GetAttribute("highlighted")
      if _o5813 == true then
        Services.ReplicatedStorage.Remotes.AbilityButtonPress:Fire()
      elseif _o5813 == false then
        _o5812:Disconnect()
      end
    end)
    task.delay(3, function()
      if _o5812.Connected then
        _o5812:Disconnect()
      end
    end)
  end
  function _o5500.IsBlockOffCooldown()
    local _o5814 = Utility:GetUserInterface()
    local _o5815 = _o5814:FindFirstChild("Hotbar")
    local _o5816 = _o5815 and _o5815:FindFirstChild("Block")
    local _o5817 = _o5816 and _o5816:FindFirstChild("UIGradient")
    return _o5817 ~= nil and _o5817.Offset.Y < 0.40000000000000002
  end
  function _o5500.TryFireBackupAbility()
    local _o5818 = Utility:GetCharacter()
    local _o5819 = _o5818 and _o5818:FindFirstChild("Abilities")
    if not _o5819 then
      return false
    end
    local _o5820 = Utility:GetUserInterface()
    local _o5821 = _o5820:FindFirstChild("Hotbar")
    local _o5822 = _o5821 and _o5821:FindFirstChild("Ability")
    local _o5823 = _o5822 and _o5822:FindFirstChild("UIGradient")
    if not _o5823 or _o5823.Offset.Y ~= 0.5 then
      return false
    end
    local _o5824 = {"Raging Deflection", "Rapture", "Calming Deflection", "Aerodynamic Slash", "Fracture", "Death Slash"}
    for _o5825, _o5826 in pairs(_o5824) do
      local _o5827 = _o5819:FindFirstChild(_o5826)
      if _o5827 and _o5827.Enabled then
        Services.ReplicatedStorage.Remotes.AbilityButtonPress:Fire()
        if _o5826 == "Death Slash" then
          local _o5828 = Services.ReplicatedStorage.Remotes:FindFirstChild("DeathSlashShootActivation")
          if _o5828 then
            task.wait(2.4319999999999999)
            _o5828:FireServer(true)
          end
        end
        return true
      end
    end
    return false
  end
  return _o5500
end
_o5055["Games/Blade Ball/Library/EmoteLibrary.lua"] = function(...)
  local _o5829 = {}
  _o5829.SoundMarkers = {"Sound", "SFX", "Audio", "Music", "PlaySound"}
  _o5829.VFXMarkers = {"VFX", "Effect", "PlayVFX"}
  _o5829.VFXTimeAttributes = {"AzureVFXTime", "VFXTime", "EffectTime", "StartTime", "CueTime", "VFXDelay", "EffectDelay"}
  _o5829.VFXCleanupAttributes = {"AzureVFXDuration", "VFXDuration", "EffectDuration", "Duration", "Lifetime", "LifeTime", "DestroyAfter", "RemoveAfter", "CleanupTime"}
  _o5829.VFXMarkerAttributes = {"AzureVFXMarker", "VFXMarker", "EffectMarker", "CueMarker"}
  _o5829.SoundTimeAttributes = {"AzureSoundTime", "AzureSoundDelay", "SoundTime", "SoundDelay", "SFXTime", "AudioTime", "MusicTime", "StartTime", "Delay", "Time", "CueTime"}
  _o5829.SoundMarkerAttributes = {"AzureSoundMarker", "SoundMarker", "SFXMarker", "AudioMarker", "PlaySoundMarker", "CueMarker"}
  function _o5829.Normalize(_o5830)
    return UnlockLibrary.NormalizeName(_o5830)
  end
  function _o5829.AssetId(_o5831)
    return UnlockLibrary.AssetId(_o5831)
  end
  function _o5829.GetEmoteFolders()
    local _o5832, _o5833 = {}, Services.ReplicatedStorage:FindFirstChild("Misc")
    local _o5834 = _o5833 and _o5833:FindFirstChild("Emotes")
    if _o5834 then
      table.insert(_o5832, _o5834)
    end
    local _o5835 = Services.ReplicatedStorage:FindFirstChild("Shared")
    local _o5836 = Services.ReplicatedStorage:FindFirstChild("ReplicatedInstances") or _o5835 and _o5835:FindFirstChild("ReplicatedInstances")
    if _o5836 then
      local _o5837 = _o5836:FindFirstChild("Emotes")
      if _o5837 and not table.find(_o5832, _o5837) then
        table.insert(_o5832, _o5837)
      end
    end
    for _o5838, _o5839 in pairs(Services.ReplicatedStorage:GetDescendants()) do
      if _o5839:IsA("Folder") and _o5839.Name == "Emotes" and not table.find(_o5832, _o5839) then
        table.insert(_o5832, _o5839)
      end
    end
    return _o5832
  end
  function _o5829.RefreshCatalog()
    local _o5840, _o5841 = {}, {}
    for _o5842, _o5843 in pairs(_o5829.GetEmoteFolders()) do
      local _o5844 = _o5843:GetDescendants()
      for _o5845, _o5846 in ipairs(_o5844) do
        if _o5845 % 25 == 0 then
          task.wait()
        end
        if _o5846:IsA("Animation") then
          local _o5847 = _o5846:GetAttribute("EmoteName") or _o5846.Name
          if typeof(_o5847) == "string" and _o5847 ~= "" and not _o5841[_o5847] then
            local _o5848 = {Name = _o5847, Id = _o5846.Name, Animation = _o5846, Attributes = _o5846:GetAttributes()}
            table.insert(_o5840, _o5848)
            _o5841[_o5847] = _o5848
          end
        end
      end
    end
    table.sort(_o5840, function(_o5849, _o5850)
      return _o5849.Name:lower() < _o5850.Name:lower()
    end)
    local _o5851 = {}
    for _o5852, _o5853 in pairs(_o5840) do
      table.insert(_o5851, _o5853.Name)
    end
    UnlockLibrary.Cache.Catalog = _o5840
    UnlockLibrary.Cache.CatalogByName = _o5841
    UnlockLibrary.State.CatalogSignature = table.concat(_o5851, "|")
    table.clear(UnlockLibrary.Cache.NamedVFX)
    table.clear(UnlockLibrary.Cache.Accessories)
    table.clear(UnlockLibrary.Cache.EntrySounds)
    table.clear(UnlockLibrary.Cache.VFXPayloads)
    UnlockLibrary.Cache.VFXRoots = nil
    UnlockLibrary.Cache.VFXRootsAt = 0
    return _o5851
  end
  function _o5829.GetCatalog()
    if #UnlockLibrary.Cache.Catalog == 0 then
      _o5829.RefreshCatalog()
    end
    return UnlockLibrary.Cache.Catalog
  end
  function _o5829.ResolveEntry(_o5854)
    if not _o5854 then
      return nil
    end
    if UnlockLibrary.Cache.CatalogByName[_o5854] then
      return UnlockLibrary.Cache.CatalogByName[_o5854]
    end
    local _o5855 = _o5829.Normalize(_o5854)
    for _o5856, _o5857 in pairs(_o5829.GetCatalog()) do
      if _o5829.Normalize(_o5857.Name) == _o5855 or _o5829.Normalize(_o5857.Id) == _o5855 or _o5829.Normalize(_o5857.Animation.AnimationId) == _o5855 then
        return _o5857
      end
      for _o5858, _o5859 in pairs(_o5857.Attributes or {}) do
        if _o5829.Normalize(_o5859) == _o5855 then
          return _o5857
        end
      end
    end
    return nil
  end
  function _o5829.SameEntry(_o5860, _o5861)
    if not _o5860 or not _o5861 then
      return false
    end
    if _o5860 == _o5861 then
      return true
    end
    return _o5829.Normalize(_o5860.Name) == _o5829.Normalize(_o5861.Name) or _o5829.Normalize(_o5860.Id) == _o5829.Normalize(_o5861.Id) or _o5829.AssetId(_o5860.Animation and _o5860.Animation.AnimationId) == _o5829.AssetId(_o5861.Animation and _o5861.Animation.AnimationId)
  end
  function _o5829.GetEntryAttribute(_o5862, _o5863)
    if _o5862 and _o5862.Attributes then
      for _o5864, _o5865 in pairs(_o5863) do
        local _o5866 = _o5862.Attributes[_o5865]
        if _o5866 ~= nil and tostring(_o5866) ~= "" then
          return _o5866
        end
      end
    end
    return _o5862 and UnlockLibrary.GetAttributeFromNames(_o5862.Animation, _o5863) or nil
  end
  function _o5829.RebuildSoundIndex()
    local _o5867 = {}
    pcall(function()
      for _o5868, _o5869 in pairs({Services.ReplicatedStorage, Services.SoundService}) do
        for _o5870, _o5871 in pairs(_o5869:GetDescendants()) do
          if _o5871:IsA("Sound") then
            local _o5872 = _o5829.Normalize(_o5871.Name)
            if not _o5867[_o5872] then
              _o5867[_o5872] = _o5871
            end
          end
        end
      end
    end)
    UnlockLibrary.Cache.SoundsByName = _o5867
    UnlockLibrary.Cache.SoundsAt = os.clock()
  end
  function _o5829.GetSoundByName(_o5873)
    if os.clock() - UnlockLibrary.Cache.SoundsAt > 15 or not next(UnlockLibrary.Cache.SoundsByName) then
      _o5829.RebuildSoundIndex()
    end
    return UnlockLibrary.Cache.SoundsByName[_o5829.Normalize(_o5873)]
  end
  function _o5829.GetSoundKey(_o5874, _o5875)
    if typeof(_o5874) ~= "Instance" or not _o5874:IsA("Sound") then
      return tostring(_o5875 or "")
    end
    local _o5876 = _o5874.Name
    pcall(function()
      _o5876 = _o5874:GetFullName()
    end)
    return table.concat({"Template", _o5876, _o5829.AssetId(_o5874.SoundId) or _o5829.Normalize(_o5874.SoundId), _o5875 or ""}, ":")
  end
  function _o5829.TrackSound(_o5877)
    if not _o5877 or not _o5877:IsA("Sound") then
      return
    end
    table.insert(UnlockLibrary.State.ActiveSounds, _o5877)
    pcall(function()
      if _o5877.Volume <= 0 then
        _o5877.Volume = tonumber(_o5877:GetAttribute("Volume")) or tonumber(_o5877:GetAttribute("TargetVolume")) or 1
      end
      if _o5877.RollOffMaxDistance < 40 then
        _o5877.RollOffMaxDistance = 80
      end
      if not _o5877.SoundGroup then
        local _o5878 = Services.SoundService:FindFirstChild("SFX")
        if _o5878 and _o5878:IsA("SoundGroup") then
          _o5877.SoundGroup = _o5878
        end
      end
      _o5877.TimePosition = 0
      _o5877:Play()
    end)
    task.delay(0.25, function()
      if UnlockLibrary.State.Destroyed or not _o5877 or not _o5877.Parent then
        return
      end
      pcall(function()
        if not _o5877.IsPlaying and _o5877.SoundId ~= "" then
          _o5877.TimePosition = 0
          _o5877:Play()
        end
      end)
    end)
  end
  function _o5829.PlaySoundTemplate(_o5879, _o5880, _o5881, _o5882)
    if typeof(_o5879) ~= "Instance" or not _o5879:IsA("Sound") then
      return false
    end
    local _o5883 = _o5882 or _o5829.GetSoundKey(_o5879)
    if not _o5881 and UnlockLibrary.State.PlayedSoundKeys and UnlockLibrary.State.PlayedSoundKeys[_o5883] then
      return false
    end
    local _o5884, _o5885 = pcall(function()
      return _o5879:Clone()
    end)
    if not _o5884 or not _o5885 then
      return false
    end
    if not _o5881 then
      UnlockLibrary.State.PlayedSoundKeys = UnlockLibrary.State.PlayedSoundKeys or {}
      UnlockLibrary.State.PlayedSoundKeys[_o5883] = true
    end
    _o5885.Parent = _o5880
    _o5829.TrackSound(_o5885)
    return true
  end
  function _o5829.PlaySoundValue(_o5886, _o5887, _o5888, _o5889)
    if typeof(_o5886) == "Instance" and _o5886:IsA("Sound") then
      return _o5829.PlaySoundTemplate(_o5886, _o5887, _o5888, _o5889)
    end
    local _o5890 = tostring(_o5886 or "")
    if _o5890 == "" then
      return false
    end
    local _o5891 = _o5829.AssetId(_o5890)
    local _o5892 = _o5889 or (_o5891 and "Id:" .. _o5891 or "Name:" .. _o5829.Normalize(_o5890))
    UnlockLibrary.State.PlayedSoundKeys = UnlockLibrary.State.PlayedSoundKeys or {}
    if not _o5888 and UnlockLibrary.State.PlayedSoundKeys[_o5892] then
      return false
    end
    if not _o5891 then
      local _o5893 = _o5829.GetSoundByName(_o5890)
      if _o5893 then
        return _o5829.PlaySoundTemplate(_o5893, _o5887, _o5888, _o5892)
      end
      return false
    end
    local _o5894 = Instance.new("Sound")
    _o5894.SoundId = "rbxassetid://" .. _o5891
    _o5894.Volume = 1
    if not _o5888 then
      UnlockLibrary.State.PlayedSoundKeys[_o5892] = true
    end
    _o5894.Parent = _o5887
    _o5829.TrackSound(_o5894)
    return true
  end
  function _o5829.GetVFXRoots()
    local _o5895 = os.clock()
    if UnlockLibrary.Cache.VFXRoots and _o5895 - UnlockLibrary.Cache.VFXRootsAt < 5 then
      local _o5896 = {}
      for _o5897, _o5898 in pairs(UnlockLibrary.Cache.VFXRoots) do
        if typeof(_o5898) == "Instance" and _o5898.Parent then
          table.insert(_o5896, _o5898)
        end
      end
      if #_o5896 > 0 then
        return _o5896
      end
    end
    local _o5899, _o5900 = {}, {}
    local function _o5901(_o5902)
      if _o5902 and not _o5900[_o5902] then
        _o5900[_o5902] = true
        table.insert(_o5899, _o5902)
      end
    end
    local _o5903 = Services.ReplicatedStorage:FindFirstChild("Shared")
    local _o5904 = Services.ReplicatedStorage:FindFirstChild("ReplicatedInstances") or _o5903 and _o5903:FindFirstChild("ReplicatedInstances")
    _o5901(Services.ReplicatedStorage:FindFirstChild("DeserializedInstances"))
    if _o5904 then
      _o5901(_o5904:FindFirstChild("EmoteVFX"))
      _o5901(_o5904:FindFirstChild("Emotes"))
      _o5901(_o5904:FindFirstChild("Effects"))
      _o5901(_o5904:FindFirstChild("EmoteAccessory"))
    end
    if _o5903 then
      _o5901(_o5903:FindFirstChild("EmoteVFX", true))
    end
    local _o5905 = Services.ReplicatedStorage:FindFirstChild("Misc")
    local _o5906 = _o5905 and _o5905:FindFirstChild("Emotes")
    if _o5906 then
      _o5901(_o5906:FindFirstChild("VFX"))
      _o5901(_o5906:FindFirstChild("Effects"))
      _o5901(_o5906)
    end
    local _o5907 = 0
    for _o5908, _o5909 in pairs(Services.ReplicatedStorage:GetDescendants()) do
      _o5907 = _o5907 + 1
      if _o5907 > 2500 or #_o5899 >= 12 then
        break
      end
      if _o5909:IsA("Folder") or _o5909:IsA("Model") then
        local _o5910 = _o5909.Name:lower()
        if _o5910:find("emotevfx", 1, true) or _o5910:find("emote_vfx", 1, true) then
          _o5901(_o5909)
        end
      end
    end
    _o5907 = 0
    for _o5911, _o5912 in pairs(Services.Workspace:GetDescendants()) do
      _o5907 = _o5907 + 1
      if _o5907 > 3500 or #_o5899 >= 18 then
        break
      end
      if _o5912:IsA("Folder") or _o5912:IsA("Model") then
        local _o5913 = _o5912.Name:lower()
        if _o5913:find("emotevfx", 1, true) or _o5913:find("emote_vfx", 1, true) or _o5913 == "emotevfx_storage" then
          _o5901(_o5912)
        end
      end
    end
    local _o5914 = Utility:GetUserInterface()
    if _o5914 then
      local _o5915 = _o5914:FindFirstChild("ReplicatedInstances", true)
      if _o5915 then
        _o5901(_o5915:FindFirstChild("EmoteVFX"))
        _o5901(_o5915:FindFirstChild("Emotes"))
      end
      _o5901(_o5914:FindFirstChild("EmoteVFX", true))
    end
    UnlockLibrary.Cache.VFXRoots = _o5899
    UnlockLibrary.Cache.VFXRootsAt = _o5895
    return _o5899
  end
  function _o5829.CollectPayloadInstances(_o5916, _o5917, _o5918, _o5919)
    if typeof(_o5916) == "Instance" then
      if _o5916:IsA("Animation") or _o5916:IsA("ModuleScript") or _o5916:IsA("Script") or _o5916:IsA("LocalScript") or _o5916:IsA("BindableFunction") or _o5916:IsA("BindableEvent") or _o5916:IsA("RemoteEvent") or _o5916:IsA("RemoteFunction") then
        return
      end
      if not _o5919[_o5916] then
        _o5919[_o5916] = true
        table.insert(_o5917, _o5916)
      end
      return
    end
    if typeof(_o5916) ~= "table" or _o5918[_o5916] then
      return
    end
    _o5918[_o5916] = true
    for _o5920, _o5921 in pairs(_o5916) do
      _o5829.CollectPayloadInstances(_o5921, _o5917, _o5918, _o5919)
    end
  end
  function _o5829.CollectSuccessfulReturns(_o5922)
    if typeof(_o5922) ~= "table" or not _o5922[1] then
      return nil
    end
    local _o5923 = {}
    for _o5924 = 2, _o5922.n or #_o5922 do
      if _o5922[_o5924] ~= nil then
        table.insert(_o5923, _o5922[_o5924])
      end
    end
    if #_o5923 == 1 then
      return _o5923[1]
    end
    if #_o5923 > 1 then
      return _o5923
    end
    return nil
  end
  function _o5829.GetEntryValues(_o5925)
    local _o5926 = {_o5925.Id, _o5925.Name, _o5925.Animation, _o5925.Animation and _o5925.Animation.AnimationId}
    for _o5927, _o5928 in pairs(_o5925.Attributes or {}) do
      local _o5929 = _o5829.Normalize(_o5927)
      if _o5929:find("emote", 1, true) or _o5929:find("vfx", 1, true) or _o5929:find("effect", 1, true) or _o5929:find("animation", 1, true) or _o5929 == "id" or _o5929 == "name" then
        table.insert(_o5926, _o5928)
      end
    end
    return _o5926
  end
  function _o5829.CallBindableViaConnections(_o5930, ...)
    if typeof(getconnections) ~= "function" then
      return nil
    end
    local _o5931, _o5932 = pcall(getconnections, _o5930.OnInvoke)
    if not _o5931 or typeof(_o5932) ~= "table" then
      return nil
    end
    local _o5933 = table.pack(...)
    for _o5934, _o5935 in pairs(_o5932) do
      local _o5936
      pcall(function()
        _o5936 = _o5935.Function
      end)
      if typeof(_o5936) == "function" then
        local _o5937 = _o5829.CollectSuccessfulReturns(table.pack(pcall(_o5936, unpack(_o5933, 1, _o5933.n))))
        if _o5937 ~= nil then
          return _o5937
        end
      end
    end
    return nil
  end
  function _o5829.InvokeGetEmoteVFX(_o5938)
    local _o5939, _o5940 = Utility:GetPlayer().Character, _o5829.GetEntryValues(_o5938)
    local _o5941 = {_o5939, Utility:GetPlayer()}
    for _o5942, _o5943 in pairs(_o5829.GetVFXRoots()) do
      for _o5944, _o5945 in pairs({"GetInstance", "GetEmoteVFX"}) do
        local _o5946 = _o5943:FindFirstChild(_o5945, true)
        if _o5946 and _o5946:IsA("BindableFunction") then
          for _o5947, _o5948 in pairs(_o5940) do
            local _o5949 = {{_o5948}}
            for _o5950, _o5951 in pairs(_o5941) do
              if _o5951 then
                table.insert(_o5949, {_o5948, _o5951})
                table.insert(_o5949, {_o5951, _o5948})
              end
            end
            for _o5952, _o5953 in pairs(_o5949) do
              local _o5954 = _o5829.CollectSuccessfulReturns(table.pack(pcall(function()
                return _o5946:Invoke(unpack(_o5953))
              end)))
              if _o5954 ~= nil then
                return _o5954
              end
              local _o5955 = _o5829.CallBindableViaConnections(_o5946, unpack(_o5953))
              if _o5955 ~= nil then
                return _o5955
              end
            end
          end
        end
      end
      local _o5956 = _o5943:IsA("ModuleScript") and _o5943 or _o5943:FindFirstChild("EmoteVFX", true)
      if _o5956 and _o5956:IsA("ModuleScript") then
        local _o5957, _o5958 = pcall(require, _o5956)
        if _o5957 then
          if typeof(_o5958) == "function" then
            for _o5959, _o5960 in pairs(_o5940) do
              local _o5961 = {{_o5960}}
              for _o5962, _o5963 in pairs(_o5941) do
                if _o5963 then
                  table.insert(_o5961, {_o5960, _o5963})
                  table.insert(_o5961, {_o5963, _o5960})
                end
              end
              for _o5964, _o5965 in pairs(_o5961) do
                local _o5966 = _o5829.CollectSuccessfulReturns(table.pack(pcall(_o5958, unpack(_o5965))))
                if _o5966 ~= nil then
                  return _o5966
                end
              end
            end
          elseif typeof(_o5958) == "table" then
            if typeof(debug.getupvalues) == "function" then
              for _o5967, _o5968 in pairs(_o5958) do
                if typeof(_o5968) == "function" then
                  local _o5969, _o5970 = pcall(debug.getupvalues, _o5968)
                  if _o5969 and typeof(_o5970) == "table" then
                    for _o5971, _o5972 in pairs(_o5970) do
                      if typeof(_o5972) == "table" and typeof(_o5972.VFX) == "table" then
                        for _o5973, _o5974 in pairs(_o5940) do
                          local _o5975 = _o5972.VFX[_o5974] or _o5972.VFX[_o5829.Normalize(_o5974)]
                          if _o5975 ~= nil then
                            return _o5975
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
            for _o5976, _o5977 in pairs(_o5940) do
              local _o5978 = _o5958[_o5977] or _o5958[_o5829.Normalize(_o5977)]
              if _o5978 ~= nil then
                return _o5978
              end
            end
            for _o5979, _o5980 in pairs({"GetEmoteVFX", "GetVFX", "Get", "Find", "Resolve"}) do
              local _o5981 = _o5958[_o5980]
              if typeof(_o5981) == "function" then
                for _o5982, _o5983 in pairs(_o5940) do
                  local _o5984 = {{_o5958, _o5983}, {_o5983}}
                  for _o5985, _o5986 in pairs(_o5941) do
                    if _o5986 then
                      table.insert(_o5984, {_o5958, _o5983, _o5986})
                      table.insert(_o5984, {_o5958, _o5986, _o5983})
                      table.insert(_o5984, {_o5983, _o5986})
                      table.insert(_o5984, {_o5986, _o5983})
                    end
                  end
                  for _o5987, _o5988 in pairs(_o5984) do
                    local _o5989 = _o5829.CollectSuccessfulReturns(table.pack(pcall(_o5981, unpack(_o5988))))
                    if _o5989 ~= nil then
                      return _o5989
                    end
                  end
                end
              end
            end
          end
        end
      end
      for _o5990, _o5991 in pairs(_o5943:GetDescendants()) do
        if _o5991:IsA("ModuleScript") and _o5991 ~= _o5956 then
          local _o5992, _o5993 = pcall(require, _o5991)
          if _o5992 and typeof(_o5993) == "table" then
            for _o5994, _o5995 in pairs(_o5940) do
              if _o5993[_o5995] ~= nil then
                return _o5993[_o5995]
              end
            end
          end
        end
      end
    end
    return nil
  end
  function _o5829.GetAccessoryPayload(_o5996)
    local _o5997 = tostring(_o5996 and (_o5996.Animation and _o5996.Animation.AnimationId or _o5996.Id or _o5996.Name) or "")
    if UnlockLibrary.Cache.Accessories[_o5997] ~= nil then
      local _o5998 = UnlockLibrary.Cache.Accessories[_o5997]
      return _o5998 ~= false and _o5998 or nil
    end
    local function _o5999(_o6000)
      UnlockLibrary.Cache.Accessories[_o5997] = _o6000 ~= nil and _o6000 or false
      return _o6000
    end
    local _o6001 = Services.ReplicatedStorage:FindFirstChild("Shared")
    local _o6002 = Services.ReplicatedStorage:FindFirstChild("ReplicatedInstances") or _o6001 and _o6001:FindFirstChild("ReplicatedInstances")
    local _o6003 = _o6002 and _o6002:FindFirstChild("EmoteAccessories")
    if not _o6003 then
      return _o5999(nil)
    end
    local _o6004 = _o5829.GetEntryValues(_o5996)
    table.insert(_o6004, tostring(_o5996.Id))
    table.insert(_o6004, tostring(_o5996.Name))
    local function _o6005(_o6006)
      if not _o6006 then
        return false
      end
      local _o6007 = _o5829.Normalize(_o6006)
      for _o6008, _o6009 in pairs(_o6004) do
        local _o6010 = tostring(_o6009)
        if _o6010 ~= "" and _o6010 ~= "nil" then
          local _o6011 = _o5829.Normalize(_o6010)
          if _o6011 ~= "" and (_o6007 == _o6011 or _o6007:find(_o6011, 1, true) or _o6011:find(_o6007, 1, true)) then
            return true
          end
        end
      end
      return false
    end
    for _o6012, _o6013 in pairs(_o6003:GetDescendants()) do
      if _o6013:IsA("BindableFunction") then
        for _o6014, _o6015 in pairs(_o6004) do
          local _o6016 = _o5829.CollectSuccessfulReturns(table.pack(pcall(function()
            return _o6013:Invoke(_o6015)
          end)))
          if _o6016 ~= nil then
            return _o5999(_o6016)
          end
        end
      end
    end
    local _o6017 = {}
    if _o6003:IsA("ModuleScript") then
      table.insert(_o6017, _o6003)
    end
    for _o6018, _o6019 in pairs(_o6003:GetDescendants()) do
      if _o6019:IsA("ModuleScript") then
        table.insert(_o6017, _o6019)
      end
    end
    for _o6020, _o6021 in pairs(_o6017) do
      local _o6022, _o6023 = pcall(require, _o6021)
      if _o6022 then
        if typeof(_o6023) == "function" then
          for _o6024, _o6025 in pairs(_o6004) do
            local _o6026, _o6027 = pcall(_o6023, _o6025)
            if _o6026 and _o6027 and (typeof(_o6027) == "Instance" or typeof(_o6027) == "table") then
              return _o5999(_o6027)
            end
          end
        elseif typeof(_o6023) == "table" then
          for _o6028, _o6029 in pairs(_o6023) do
            if (typeof(_o6029) == "Instance" or typeof(_o6029) == "table") and _o6005(_o6028) then
              return _o5999(_o6029)
            end
          end
          for _o6030, _o6031 in pairs({"GetInstance", "GetEmoteAccessory", "Get", "Find", "Resolve"}) do
            local _o6032 = _o6023[_o6031]
            if typeof(_o6032) == "function" then
              for _o6033, _o6034 in pairs(_o6004) do
                local _o6035, _o6036 = pcall(_o6032, _o6023, _o6034)
                if not _o6035 then
                  _o6035, _o6036 = pcall(_o6032, _o6034)
                end
                if _o6035 and _o6036 and (typeof(_o6036) == "Instance" or typeof(_o6036) == "table") then
                  return _o5999(_o6036)
                end
              end
            end
          end
        end
      end
    end
    for _o6037, _o6038 in pairs(_o6003:GetChildren()) do
      if (_o6038:IsA("Model") or _o6038:IsA("Folder") or _o6038:IsA("Accessory")) and _o6005(_o6038.Name) then
        return _o5999(_o6038)
      end
    end
    return _o5999(nil)
  end
  function _o5829.CollectPayloadAliases(_o6039, _o6040, _o6041)
    if typeof(_o6039) == "string" then
      local _o6042 = _o5829.Normalize(_o6039)
      if _o6042 ~= "" then
        _o6040[_o6042] = true
      end
      return
    end
    if typeof(_o6039) ~= "table" then
      return
    end
    _o6041 = _o6041 or {}
    if _o6041[_o6039] then
      return
    end
    _o6041[_o6039] = true
    for _o6043, _o6044 in pairs(_o6039) do
      _o5829.CollectPayloadAliases(_o6043, _o6040, _o6041)
      _o5829.CollectPayloadAliases(_o6044, _o6040, _o6041)
    end
  end
  function _o5829.FindNamedVFX(_o6045, _o6046)
    local _o6047 = tostring(_o6045 and (_o6045.Animation and _o6045.Animation.AnimationId or _o6045.Id or _o6045.Name) or "") .. ":" .. tostring(_o6046)
    if UnlockLibrary.Cache.NamedVFX[_o6047] then
      return UnlockLibrary.Cache.NamedVFX[_o6047]
    end
    local _o6048, _o6049 = {[_o5829.Normalize(_o6045.Name)] = true, [_o5829.Normalize(_o6045.Id)] = true}, {_o6045.Id, _o6045.Name}
    for _o6050, _o6051 in pairs(_o6045.Attributes or {}) do
      local _o6052 = _o5829.Normalize(_o6050)
      if _o6052:find("emote", 1, true) or _o6052:find("vfx", 1, true) or _o6052:find("effect", 1, true) or _o6052:find("animation", 1, true) or _o6052 == "id" or _o6052 == "name" then
        _o6048[_o5829.Normalize(tostring(_o6051))] = true
        table.insert(_o6049, _o6051)
      end
    end
    _o5829.CollectPayloadAliases(_o6046, _o6048)
    local _o6053, _o6054 = {}, {}
    for _o6055, _o6056 in pairs(_o5829.GetVFXRoots()) do
      for _o6057, _o6058 in pairs(_o6049) do
        if _o6058 ~= nil and tostring(_o6058) ~= "" then
          local _o6059 = _o6056:FindFirstChild(tostring(_o6058), true)
          if _o6059 and not _o6054[_o6059] and not _o6059:IsA("Animation") and not _o6059:IsA("ModuleScript") and not _o6059:IsA("Script") and not _o6059:IsA("LocalScript") then
            _o6054[_o6059] = true
            table.insert(_o6053, _o6059)
          end
        end
      end
    end
    if #_o6053 > 0 then
      UnlockLibrary.Cache.NamedVFX[_o6047] = _o6053
      return _o6053
    end
    for _o6060, _o6061 in pairs(_o5829.GetVFXRoots()) do
      for _o6062, _o6063 in pairs(_o6061:GetDescendants()) do
        if not _o6063:IsA("Animation") and not _o6063:IsA("ModuleScript") and not _o6063:IsA("Script") and not _o6063:IsA("LocalScript") then
          if _o6048[_o5829.Normalize(_o6063.Name)] then
            table.insert(_o6053, _o6063)
          else
            local _o6064, _o6065 = pcall(function()
              return _o6063:GetAttributes()
            end)
            if _o6064 and _o6065 then
              for _o6066, _o6067 in pairs(_o6065) do
                local _o6068 = _o5829.Normalize(_o6066)
                if (_o6068:find("emote", 1, true) or _o6068:find("id", 1, true) or _o6068:find("name", 1, true)) and _o6048[_o5829.Normalize(tostring(_o6067))] then
                  table.insert(_o6053, _o6063)
                  break
                end
              end
            end
          end
        end
      end
    end
    if #_o6053 > 0 then
      UnlockLibrary.Cache.NamedVFX[_o6047] = _o6053
    end
    return _o6053
  end
  function _o5829.RunVFXModule(_o6069, _o6070)
    local _o6071 = Utility:GetPlayer().Character
    if not _o6071 then
      return false
    end
    for _o6072, _o6073 in pairs(_o5829.GetVFXRoots()) do
      local _o6074 = _o6073:IsA("ModuleScript") and _o6073 or _o6073:FindFirstChild("EmoteVFX", true)
      if _o6074 and _o6074:IsA("ModuleScript") then
        local _o6075, _o6076 = pcall(require, _o6074)
        if _o6075 and typeof(_o6076) == "table" then
          for _o6077, _o6078 in pairs({"Play", "Create", "Spawn", "Start", "Apply", "Emit", "PlayEmoteVFX", "CreateEmoteVFX"}) do
            local _o6079 = _o6076[_o6078]
            if typeof(_o6079) == "function" then
              local _o6080 = {}
              if _o6070 then
                table.insert(_o6080, {_o6076, _o6071, _o6070})
                table.insert(_o6080, {_o6076, _o6070, _o6071})
                table.insert(_o6080, {_o6071, _o6070})
                table.insert(_o6080, {_o6070, _o6071})
              end
              table.insert(_o6080, {_o6076, _o6071, _o6069.Id})
              table.insert(_o6080, {_o6076, _o6069.Id, _o6071})
              table.insert(_o6080, {_o6076, _o6071, _o6069.Name})
              table.insert(_o6080, {_o6076, _o6069.Name, _o6071})
              table.insert(_o6080, {_o6071, _o6069.Id})
              table.insert(_o6080, {_o6069.Id, _o6071})
              for _o6081, _o6082 in pairs(_o6080) do
                if pcall(_o6079, unpack(_o6082)) then
                  return true
                end
              end
            end
          end
        end
      end
    end
    return false
  end
  function _o5829.RemapRigPartName(_o6083, _o6084)
    if _o6084 == "Torso" and _o6083:FindFirstChild("UpperTorso") then
      return "UpperTorso", true
    elseif _o6084 == "Left Arm" and _o6083:FindFirstChild("LeftUpperArm") then
      return "LeftUpperArm", true
    elseif _o6084 == "Right Arm" and _o6083:FindFirstChild("RightUpperArm") then
      return "RightUpperArm", true
    elseif _o6084 == "Left Leg" and _o6083:FindFirstChild("LeftUpperLeg") then
      return "LeftUpperLeg", true
    elseif _o6084 == "Right Leg" and _o6083:FindFirstChild("RightUpperLeg") then
      return "RightUpperLeg", true
    end
    local _o6085 = _o6083:FindFirstChild(_o6084)
    return _o6084, _o6085 and _o6085:IsA("BasePart")
  end
  function _o5829.HideRigAnchor(_o6086)
    _o6086.Transparency = 1
    _o6086.LocalTransparencyModifier = 1
    _o6086.CanCollide = false
    _o6086.CanTouch = false
    _o6086.CanQuery = false
    _o6086.Massless = true
    _o6086.CastShadow = false
    for _o6087, _o6088 in pairs(_o6086:GetDescendants()) do
      if _o6088:IsA("Decal") or _o6088:IsA("Texture") then
        _o6088.Transparency = 1
      elseif _o6088:IsA("SpecialMesh") then
        _o6088.VertexColor = Vector3.new(0, 0, 0)
      end
    end
  end
  function _o5829.WeldAccessory(_o6089, _o6090)
    local _o6091 = _o6090:FindFirstChild("Handle")
    if not _o6091 then
      return
    end
    local _o6092
    for _o6093, _o6094 in pairs(_o6091:GetChildren()) do
      if _o6094:IsA("Attachment") then
        _o6092 = _o6094
        break
      end
    end
    if not _o6092 then
      return
    end
    local _o6095
    for _o6096, _o6097 in pairs(_o6089:GetDescendants()) do
      if _o6097:IsA("Attachment") and _o6097.Name == _o6092.Name and _o6097.Parent:IsA("BasePart") then
        _o6095 = _o6097
        break
      end
    end
    if not _o6095 then
      return
    end
    _o6091.CFrame = _o6095.Parent.CFrame * _o6095.CFrame * _o6092.CFrame:Inverse()
    local _o6098 = Instance.new("WeldConstraint")
    _o6098.Part0 = _o6095.Parent
    _o6098.Part1 = _o6091
    _o6098.Parent = _o6091
    _o6091.Anchored = false
  end
  function _o5829.AttachVFXToCharacter(_o6099, _o6100)
    for _o6101, _o6102 in pairs(_o6100:GetDescendants()) do
      if _o6102:IsA("Weld") or _o6102:IsA("Motor6D") or _o6102:IsA("WeldConstraint") then
        local _o6103 = _o6102.Parent
        if _o6103 and _o6103:IsA("BasePart") then
          local _o6104 = _o5829.RemapRigPartName(_o6099, _o6103.Name)
          local _o6105 = _o6099:FindFirstChild(_o6104)
          if _o6105 then
            if _o6102.Part0 == nil or _o6102.Part0 == _o6103 then
              _o6102.Part0 = _o6105
            end
            if _o6102.Part1 == _o6103 then
              _o6102.Part1 = _o6105
            end
          end
        end
      end
    end
    for _o6106, _o6107 in pairs(_o6100:GetDescendants()) do
      local _o6108 = false
      repeat
        if _o6107:FindFirstAncestorWhichIsA("Accessory") or _o6107:IsA("Accessory") then
          _o6108 = true
          break
        end
        if _o6107:IsA("BasePart") then
          _o6107.CanCollide = false
          _o6107.CanTouch = false
          _o6107.CanQuery = false
          _o6107.Massless = true
          _o6107.CastShadow = false
          local _o6109, _o6110 = _o5829.RemapRigPartName(_o6099, _o6107.Name)
          local _o6111 = _o6099:FindFirstChild(_o6109)
          if _o6111 and _o6111:IsA("BasePart") then
            if _o6110 then
              _o5829.HideRigAnchor(_o6107)
            end
            _o6107.CFrame = _o6111.CFrame
            local _o6112 = Instance.new("WeldConstraint")
            _o6112.Part0 = _o6111
            _o6112.Part1 = _o6107
            _o6112.Parent = _o6107
          else
            local _o6113 = _o6099:FindFirstChild("HumanoidRootPart")
            if _o6113 then
              local _o6114 = false
              for _o6115, _o6116 in pairs(_o6100:GetDescendants()) do
                if (_o6116:IsA("Weld") or _o6116:IsA("Motor6D") or _o6116:IsA("WeldConstraint")) and (_o6116.Part0 == _o6107 or _o6116.Part1 == _o6107) then
                  _o6114 = true
                  break
                end
              end
              if not _o6114 then
                local _o6117 = Instance.new("WeldConstraint")
                _o6117.Part0 = _o6113
                _o6117.Part1 = _o6107
                _o6117.Parent = _o6107
              end
            end
          end
          _o6107.Anchored = false
        elseif _o6107:IsA("Attachment") then
          local _o6118 = _o5829.RemapRigPartName(_o6099, _o6107.Name)
          local _o6119 = _o6099:FindFirstChild(_o6118)
          if _o6119 and _o6119:IsA("BasePart") and not _o6107.Parent:IsA("BasePart") then
            _o6107.Parent = _o6119
          end
        end
        _o6108 = true
      until true
      if not _o6108 then
        break
      end
    end
  end
  function _o5829.GetVFXNodeMode(_o6120, _o6121)
    local _o6122, _o6123, _o6124 = _o6120, nil, nil
    while _o6122 and _o6122 ~= _o6121.Parent do
      local _o6125, _o6126, _o6127, _o6128 = tostring(_o6122.Name or ""):lower(), _o6122:GetAttributes(), false, false
      for _o6129 in pairs(_o6126) do
        if tostring(_o6129):match("^EmitFrame%d*$") then
          _o6127 = true
        elseif _o6129 == "EnableFrame" or _o6129 == "DisableFrame" then
          _o6128 = true
        end
      end
      if _o6127 and _o6128 then
        return "Mixed", _o6122
      end
      if _o6127 then
        return "Emit", _o6122
      end
      if _o6128 then
        return "Enable", _o6122
      end
      if _o6122:IsA("Folder") then
        if _o6125:find("emit", 1, true) then
          return "Emit", _o6122
        elseif _o6125:find("enable", 1, true) or _o6125:find("loop", 1, true) then
          return "Enable", _o6122
        end
      elseif not _o6123 then
        if _o6125:find("emit", 1, true) then
          _o6123, _o6124 = "Emit", _o6122
        elseif _o6125:find("enable", 1, true) or _o6125:find("loop", 1, true) then
          _o6123, _o6124 = "Enable", _o6122
        end
      end
      _o6122 = _o6122.Parent
    end
    return _o6123, _o6124
  end
  function _o5829.GetVFXFrameSchedule(_o6130, _o6131)
    local _o6132, _o6133 = _o5829.GetVFXNodeMode(_o6130, _o6131)
    local _o6134, _o6135 = {}, nil
    if not _o6133 then
      return _o6132, _o6134, _o6135
    end
    local _o6136 = {}
    for _o6137, _o6138 in pairs(_o6133:GetAttributes()) do
      local _o6139 = UnlockLibrary.ParseNumber(_o6138)
      if _o6139 then
        if tostring(_o6137):match("^EmitFrame%d*$") then
          local _o6140 = math.max(_o6139 / 60, 0)
          if not _o6136[_o6140] then
            _o6136[_o6140] = true
            table.insert(_o6134, _o6140)
          end
        elseif _o6137 == "DisableFrame" then
          _o6135 = math.max(_o6139 / 60, 0)
        end
      end
    end
    table.sort(_o6134)
    return _o6132, _o6134, _o6135
  end
  function _o5829.GetEmoteAttribute(_o6141, _o6142)
    local _o6143, _o6144 = _o6141, 0
    while _o6143 and _o6144 < 6 do
      for _o6145, _o6146 in pairs(_o6142) do
        local _o6147, _o6148 = pcall(function()
          return _o6143:GetAttribute(_o6146)
        end)
        if _o6147 and _o6148 ~= nil then
          return _o6148, _o6143
        end
      end
      _o6143 = _o6143.Parent
      _o6144 = _o6144 + 1
    end
    return nil
  end
  function _o5829.GetVFXObjectCueSpec(_o6149)
    local _o6150, _o6151, _o6152 = UnlockLibrary.ParseNumber(UnlockLibrary.GetAttributeFromNames(_o6149, _o5829.VFXTimeAttributes)), UnlockLibrary.ParseNumber(UnlockLibrary.GetAttributeFromNames(_o6149, _o5829.VFXCleanupAttributes)), UnlockLibrary.GetAttributeFromNames(_o6149, _o5829.VFXMarkerAttributes)
    if _o6152 ~= nil then
      _o6152 = tostring(_o6152)
    end
    return {Time = _o6150 and math.max(_o6150, 0) or nil, CleanupTime = _o6151 and math.max(_o6151, 0) or nil, Marker = _o6152 and _o6152 ~= "" and _o6152 or nil}
  end
  function _o5829.GetVFXDelay(_o6153)
    local _o6154 = _o5829.GetVFXObjectCueSpec(_o6153)
    local _o6155 = _o6154.Time
    if _o6155 == nil then
      local _o6156 = UnlockLibrary.ParseNumber(_o5829.GetEmoteAttribute(_o6153, {"AzureEnableFrame", "EnableFrame", "Frame", "StartFrame"}))
      if _o6156 then
        _o6155 = math.max(_o6156 / 60, 0)
      end
    end
    local _o6157 = math.max(os.clock() - (UnlockLibrary.State.MediaStartedAt or os.clock()), 0)
    return math.max((_o6155 or 0) - _o6157, 0), _o6154
  end
  function _o5829.EmoteTween(_o6158, _o6159, _o6160, _o6161)
    if not _o6158 or not next(_o6161) then
      return
    end
    task.delay(math.max(tonumber(_o6159) or 0, 0), function()
      if not _o6158 or not _o6158.Parent then
        return
      end
      pcall(function()
        Services.TweenService:Create(_o6158, TweenInfo.new(math.max(tonumber(_o6160) or 0.17999999999999999, 0.050000000000000003), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), _o6161):Play()
      end)
    end)
  end
  function _o5829.ApplyVFXObject(_o6162, _o6163, _o6164)
    if UnlockLibrary.State.Destroyed or UnlockLibrary.State.PlayToken ~= _o6164 then
      return
    end
    if not _o6162 or not _o6162.Parent then
      return
    end
    if _o6162:IsA("Sound") then
      if not _o6162:GetAttribute("NonomyPlayed") then
        _o6162:SetAttribute("NonomyPlayed", true)
        _o5829.TrackSound(_o6162)
      end
    elseif _o6162:IsA("ParticleEmitter") then
      local _o6165, _o6166, _o6167 = _o5829.GetVFXNodeMode(_o6162, _o6163), UnlockLibrary.ParseNumber(_o6162:GetAttribute("EmitCount")) or UnlockLibrary.ParseNumber(_o6162:GetAttribute("ParticleCount")) or UnlockLibrary.ParseNumber(_o6162:GetAttribute("Count")), UnlockLibrary.ParseNumber(_o6162:GetAttribute("EmitDelay")) or UnlockLibrary.ParseNumber(_o6162:GetAttribute("Delay")) or 0
      if _o6165 == "Emit" or _o6165 == "Mixed" then
        _o6162.Enabled = false
        task.delay(math.max(_o6167, 0), function()
          if _o6162 and _o6162.Parent and UnlockLibrary.State.PlayToken == _o6164 and not UnlockLibrary.State.Destroyed then
            if _o6166 == nil or _o6166 > 0 then
              pcall(function()
                _o6162:Emit(math.max(math.floor(_o6166 or 1), 1))
              end)
            elseif _o6165 == "Mixed" then
              pcall(function()
                _o6162.Enabled = true
              end)
            end
          end
        end)
      elseif _o6165 == "Enable" then
        task.delay(math.max(_o6167, 0), function()
          if _o6162 and _o6162.Parent and UnlockLibrary.State.PlayToken == _o6164 and not UnlockLibrary.State.Destroyed then
            if _o6166 and _o6166 > 0 then
              _o6162.Enabled = false
              pcall(function()
                _o6162:Emit(math.max(math.floor(_o6166), 1))
              end)
            else
              pcall(function()
                _o6162.Enabled = true
              end)
            end
          end
        end)
      elseif _o6166 and _o6166 > 0 then
        _o6162.Enabled = false
        task.delay(math.max(_o6167, 0), function()
          if _o6162 and _o6162.Parent and UnlockLibrary.State.PlayToken == _o6164 and not UnlockLibrary.State.Destroyed then
            pcall(function()
              _o6162:Emit(math.max(math.floor(_o6166), 1))
            end)
          end
        end)
      else
        task.delay(math.max(_o6167, 0), function()
          if _o6162 and _o6162.Parent and UnlockLibrary.State.PlayToken == _o6164 and not UnlockLibrary.State.Destroyed then
            pcall(function()
              _o6162.Enabled = true
            end)
          end
        end)
      end
    elseif _o6162:IsA("Beam") or _o6162:IsA("Trail") then
      _o6162.Enabled = true
      if _o6162:IsA("Beam") then
        local _o6168, _o6169, _o6170 = {}, UnlockLibrary.ParseNumber(_o6162:GetAttribute("TargetWidth0")) or UnlockLibrary.ParseNumber(_o6162:GetAttribute("Width0")), UnlockLibrary.ParseNumber(_o6162:GetAttribute("TargetWidth1")) or UnlockLibrary.ParseNumber(_o6162:GetAttribute("Width1"))
        if _o6169 then
          _o6168.Width0 = _o6169
        end
        if _o6170 then
          _o6168.Width1 = _o6170
        end
        _o5829.EmoteTween(_o6162, 0, UnlockLibrary.ParseNumber(_o6162:GetAttribute("Duration")) or 0.25, _o6168)
      end
    elseif _o6162:IsA("Light") then
      _o6162.Enabled = true
      local _o6171, _o6172, _o6173 = {}, UnlockLibrary.ParseNumber(_o6162:GetAttribute("TargetRange")) or UnlockLibrary.ParseNumber(_o6162:GetAttribute("Range_Target")), UnlockLibrary.ParseNumber(_o6162:GetAttribute("TargetBrightness")) or UnlockLibrary.ParseNumber(_o6162:GetAttribute("Brightness_Target"))
      if _o6172 then
        _o6171.Range = _o6172
      end
      if _o6173 then
        _o6171.Brightness = _o6173
      end
      _o5829.EmoteTween(_o6162, 0, UnlockLibrary.ParseNumber(_o6162:GetAttribute("Duration")) or 0.25, _o6171)
    elseif _o6162:IsA("BasePart") then
      _o6162.CanCollide = false
      _o6162.CanTouch = false
      _o6162.CanQuery = false
      _o6162.Massless = true
      local _o6174, _o6175 = {}, UnlockLibrary.ParseNumber(_o6162:GetAttribute("Transparency_Target")) or UnlockLibrary.ParseNumber(_o6162:GetAttribute("TargetTransparency"))
      if _o6175 then
        _o6174.Transparency = _o6175
      end
      _o5829.EmoteTween(_o6162, 0, UnlockLibrary.ParseNumber(_o6162:GetAttribute("Duration")) or 0.25, _o6174)
    end
  end
  function _o5829.CleanupVFXObject(_o6176, _o6177)
    if UnlockLibrary.State.Destroyed or UnlockLibrary.State.PlayToken ~= _o6177 then
      return
    end
    if not _o6176 or not _o6176.Parent then
      return
    end
    if _o6176:IsA("Sound") then
      pcall(function()
        _o6176:Stop()
      end)
    elseif _o6176:IsA("ParticleEmitter") or _o6176:IsA("Beam") or _o6176:IsA("Trail") or _o6176:IsA("Light") then
      pcall(function()
        _o6176.Enabled = false
      end)
    end
  end
  function _o5829.ActivateVFX(_o6178, _o6179)
    local _o6180 = Utility:GetPlayer().Character
    local _o6181 = _o6180 and _o6180:FindFirstChild("HumanoidRootPart")
    if not _o6178 or not _o6181 then
      return
    end
    local _o6182 = {_o6178}
    for _o6183, _o6184 in pairs(_o6178:GetDescendants()) do
      table.insert(_o6182, _o6184)
    end
    for _o6185, _o6186 in pairs(_o6182) do
      local _o6187, _o6188 = _o5829.GetVFXDelay(_o6186)
      local _o6189, _o6190, _o6191 = _o5829.GetVFXFrameSchedule(_o6186, _o6178)
      local _o6192, _o6193 = math.max(os.clock() - (UnlockLibrary.State.MediaStartedAt or os.clock()), 0), (_o6189 == "Emit" or _o6189 == "Mixed" and _o6186:IsA("ParticleEmitter")) and #_o6190 > 0 and (not _o6186:IsA("ParticleEmitter") or UnlockLibrary.ParseNumber(_o6186:GetAttribute("EmitCount")) ~= 0)
      if _o6193 then
        for _o6194, _o6195 in pairs(_o6190) do
          task.delay(math.max(_o6195 - _o6192, 0), function()
            _o5829.ApplyVFXObject(_o6186, _o6178, _o6179)
          end)
        end
      elseif _o6187 > 0 then
        task.delay(_o6187, function()
          _o5829.ApplyVFXObject(_o6186, _o6178, _o6179)
        end)
      else
        _o5829.ApplyVFXObject(_o6186, _o6178, _o6179)
      end
      if _o6191 then
        task.delay(math.max(_o6191 - _o6192, 0), function()
          _o5829.CleanupVFXObject(_o6186, _o6179)
        end)
      elseif _o6188.CleanupTime then
        task.delay(math.max(_o6187 + _o6188.CleanupTime, 0), function()
          _o5829.CleanupVFXObject(_o6186, _o6179)
        end)
      elseif _o6186:IsA("Sound") then
        task.delay(_o6187, function()
          if UnlockLibrary.State.Destroyed or UnlockLibrary.State.PlayToken ~= _o6179 or not _o6186.Parent or _o6186.Looped then
            return
          end
          pcall(function()
            if not _o6186.IsLoaded then
              _o6186.Loaded:Wait()
            end
          end)
          local _o6196 = tonumber(_o6186.TimeLength) or 0
          if _o6196 <= 0 then
            return
          end
          task.wait(_o6196 + 0.5)
          if UnlockLibrary.State.Destroyed or UnlockLibrary.State.PlayToken ~= _o6179 or not _o6186.Parent or _o6186.IsPlaying then
            return
          end
          pcall(function()
            _o6186:Destroy()
          end)
        end)
      elseif _o6186:IsA("ParticleEmitter") and _o6186.Rate <= 0 and _o6189 ~= "Enable" then
        task.delay(math.max(_o6187 + 2.5, 0), function()
          _o5829.CleanupVFXObject(_o6186, _o6179)
        end)
      end
    end
  end
  function _o5829.FadeOutVFX(_o6197)
    if typeof(_o6197) ~= "Instance" then
      return
    end
    local _o6198, _o6199 = 0.28000000000000003, {_o6197}
    for _o6200, _o6201 in pairs(_o6197:GetDescendants()) do
      table.insert(_o6199, _o6201)
    end
    for _o6202, _o6203 in pairs(_o6199) do
      if _o6203 and _o6203.Parent then
        if _o6203:IsA("ParticleEmitter") or _o6203:IsA("Beam") or _o6203:IsA("Trail") then
          pcall(function()
            _o6203.Enabled = false
          end)
        elseif _o6203:IsA("Light") then
          _o5829.EmoteTween(_o6203, 0, _o6198, {Brightness = 0, Range = 0})
          task.delay(_o6198, function()
            if _o6203 and _o6203.Parent then
              _o6203.Enabled = false
            end
          end)
        elseif _o6203:IsA("BasePart") then
          _o5829.EmoteTween(_o6203, 0, _o6198, {Transparency = 1, LocalTransparencyModifier = 1})
        elseif _o6203:IsA("Sound") then
          _o5829.EmoteTween(_o6203, 0, _o6198, {Volume = 0})
          task.delay(_o6198, function()
            if _o6203 and _o6203.Parent then
              pcall(function()
                _o6203:Stop()
              end)
            end
          end)
        end
      end
    end
    task.delay(_o6198 + 0.12, function()
      if _o6197 and _o6197.Parent then
        pcall(function()
          _o6197:Destroy()
        end)
      end
    end)
  end
  function _o5829.ClearVFXStorage()
    local _o6204 = {}
    for _o6205, _o6206 in pairs(UnlockLibrary.State.ActiveVFX) do
      table.insert(_o6204, _o6206)
    end
    table.clear(UnlockLibrary.State.ActiveVFX)
    for _o6207, _o6208 in pairs(_o6204) do
      if typeof(_o6208) == "Instance" and _o6208.Parent then
        _o5829.FadeOutVFX(_o6208)
      end
    end
  end
  function _o5829.MaterializeVFXPayload(_o6209, _o6210, _o6211, _o6212)
    if not _o6209 then
      return false
    end
    local _o6213 = Utility:GetPlayer().Character
    if not _o6213 then
      return false
    end
    local _o6214, _o6215 = pcall(function()
      return _o6209:Clone()
    end)
    if not _o6214 or not _o6215 then
      return false
    end
    _o6215:SetAttribute("NonomyEmoteVFX", true)
    _o5829.AttachVFXToCharacter(_o6213, _o6215)
    for _o6216, _o6217 in pairs(_o6215:GetDescendants()) do
      if _o6217:IsA("Script") or _o6217:IsA("LocalScript") then
        pcall(function()
          _o6217:Destroy()
        end)
      end
      if _o6217:IsA("BasePart") then
        _o6217.CanCollide = false
        _o6217.CanTouch = false
        _o6217.CanQuery = false
        _o6217.Massless = true
        _o6217.CastShadow = false
      end
    end
    if _o6215:IsA("Accessory") then
      _o5829.WeldAccessory(_o6213, _o6215)
    else
      for _o6218, _o6219 in pairs(_o6215:GetChildren()) do
        if _o6219:IsA("Accessory") then
          _o5829.WeldAccessory(_o6213, _o6219)
        end
      end
    end
    _o6211 = _o6211 == "Emote_Storage" and "Emote_Storage" or "EmoteVFX_Storage"
    local _o6220 = _o6213:FindFirstChild(_o6211)
    if not _o6220 or not _o6220:IsA("Folder") then
      _o6220 = Instance.new("Folder")
      _o6220.Name = _o6211
      _o6220.Parent = _o6213
    end
    _o6215.Parent = _o6220
    table.insert(UnlockLibrary.State.ActiveVFX, _o6215)
    _o5829.ActivateVFX(_o6215, _o6212)
    return true
  end
  function _o5829.StartDirectVFX(_o6221, _o6222)
    local _o6223, _o6224 = tostring(_o6221 and (_o6221.Animation and _o6221.Animation.AnimationId or _o6221.Id or _o6221.Name) or ""), nil
    if UnlockLibrary.Cache.VFXPayloads[_o6223] ~= nil and UnlockLibrary.Cache.VFXPayloads[_o6223] ~= false then
      _o6224 = UnlockLibrary.Cache.VFXPayloads[_o6223]
    else
      pcall(function()
        _o6224 = _o5829.InvokeGetEmoteVFX(_o6221)
      end)
      UnlockLibrary.Cache.VFXPayloads[_o6223] = _o6224 ~= nil and _o6224 or false
    end
    local _o6225, _o6226 = {}, false
    local function _o6227(_o6228, _o6229)
      local _o6230 = {}
      _o5829.CollectPayloadInstances(_o6228, _o6230, {}, {})
      for _o6231, _o6232 in pairs(_o6230) do
        local _o6233 = false
        for _o6234, _o6235 in pairs(_o6230) do
          if _o6232 ~= _o6235 and _o6232:IsDescendantOf(_o6235) then
            _o6233 = true
            break
          end
        end
        if not _o6233 and not _o6225[_o6232] and _o5829.MaterializeVFXPayload(_o6232, _o6221, _o6229, _o6222) then
          _o6225[_o6232] = true
          _o6226 = true
        end
      end
    end
    _o6227(_o6224, "EmoteVFX_Storage")
    local _o6236 = _o5829.GetAccessoryPayload(_o6221)
    if _o6236 then
      _o6227(_o6236, "Emote_Storage")
    end
    local _o6237 = _o5829.FindNamedVFX(_o6221, _o6224)
    if typeof(_o6237) == "table" then
      for _o6238, _o6239 in pairs(_o6237) do
        local _o6240 = tostring(_o6239.Name or ""):lower()
        local _o6241 = (_o6239:IsA("Accessory") or _o6240:find("accessor", 1, true) or _o6240:find("prop", 1, true)) and "Emote_Storage" or "EmoteVFX_Storage"
        if not _o6225[_o6239] and _o5829.MaterializeVFXPayload(_o6239, _o6221, _o6241, _o6222) then
          _o6225[_o6239] = true
          _o6226 = true
        end
      end
    end
    if _o6226 then
      return true
    end
    return _o5829.RunVFXModule(_o6221, _o6224)
  end
  function _o5829.GetMediaCueSpec(_o6242, _o6243)
    local _o6244, _o6245
    if _o6243 == "VFX" then
      _o6244 = {"AzureVFXTime", "AzureVFXDelay", "VFXTime", "VFXDelay", "EffectTime", "EffectDelay", "AzureCueTime", "CueTime"}
      _o6245 = {"AzureVFXMarker", "VFXMarker", "EffectMarker", "PlayVFXMarker", "AzureCueMarker", "CueMarker"}
    else
      _o6244 = {"AzureSoundTime", "AzureSoundDelay", "SoundTime", "SoundDelay", "SFXTime", "AudioTime", "AzureCueTime", "CueTime"}
      _o6245 = {"AzureSoundMarker", "SoundMarker", "SFXMarker", "AudioMarker", "PlaySoundMarker", "AzureCueMarker", "CueMarker"}
    end
    local _o6246, _o6247 = UnlockLibrary.ParseNumber(_o5829.GetEntryAttribute(_o6242, _o6244)), _o5829.GetEntryAttribute(_o6242, _o6245)
    if _o6247 ~= nil then
      _o6247 = tostring(_o6247)
    end
    return {Time = _o6246 and math.max(_o6246, 0) or nil, Marker = _o6247 and _o6247 ~= "" and _o6247 or nil}
  end
  function _o5829.MakeMediaCueKey(_o6248, _o6249, _o6250)
    local _o6251, _o6252 = _o6249 and _o6249.Time ~= nil and tostring(math.floor(_o6249.Time * 1000 + 0.5)) or "None", _o6249 and _o6249.Marker or "None"
    return table.concat({_o6248, _o6251, _o6252, _o6250 or ""}, ":")
  end
  function _o5829.ResetMediaCues(_o6253)
    UnlockLibrary.State.MediaCueToken = _o6253
    UnlockLibrary.State.FiredMediaCues = {}
    UnlockLibrary.State.PlayedSoundKeys = {}
    UnlockLibrary.State.LastVFXCueKey = nil
  end
  function _o5829.MediaCueFired(_o6254, _o6255)
    return UnlockLibrary.State.MediaCueToken == _o6254 and UnlockLibrary.State.FiredMediaCues and _o6255 ~= nil and UnlockLibrary.State.FiredMediaCues[_o6255] == true
  end
  function _o5829.CueNameMatches(_o6256, _o6257, _o6258)
    local _o6259 = _o5829.Normalize(_o6258)
    if _o6259 == "" then
      return false
    end
    if _o6257.Marker and _o5829.Normalize(_o6257.Marker) == _o6259 then
      return true
    end
    if _o6256 == "VFX" then
      return _o6259:find("vfx", 1, true) or _o6259:find("effect", 1, true) or _o6259:find("particle", 1, true) or _o6259:find("trail", 1, true)
    end
    return _o6259:find("sound", 1, true) or _o6259:find("sfx", 1, true) or _o6259:find("audio", 1, true) or _o6259:find("music", 1, true)
  end
  function _o5829.PlayAssociatedSounds(_o6260, _o6261, _o6262)
    local _o6263 = Utility:GetPlayer().Character
    local _o6264 = _o6263 and _o6263:FindFirstChild("HumanoidRootPart")
    if not _o6264 then
      return false
    end
    local _o6265, _o6266 = false, {[_o5829.Normalize(_o6260.Name)] = true, [_o5829.Normalize(_o6260.Id)] = true, [_o5829.Normalize(_o6260.Animation.AnimationId)] = true}
    for _o6267, _o6268 in pairs(_o6260.Attributes or {}) do
      _o6266[_o5829.Normalize(tostring(_o6268))] = true
    end
    local function _o6269(_o6270)
      local _o6271, _o6272 = _o6270, 0
      while _o6271 and _o6271 ~= Services.ReplicatedStorage and _o6272 < 8 do
        if _o6266[_o5829.Normalize(_o6271.Name)] then
          return true
        end
        local _o6273, _o6274 = pcall(function()
          return _o6271:GetAttributes()
        end)
        if _o6273 and _o6274 then
          for _o6275, _o6276 in pairs(_o6274) do
            local _o6277 = _o5829.Normalize(_o6275)
            if (_o6277:find("emote", 1, true) or _o6277:find("animation", 1, true) or _o6277:find("id", 1, true) or _o6277:find("name", 1, true)) and _o6266[_o5829.Normalize(tostring(_o6276))] then
              return true
            end
          end
        end
        _o6271 = _o6271.Parent
        _o6272 = _o6272 + 1
      end
      return false
    end
    local function _o6278(_o6279)
      local _o6280, _o6281 = _o6279, 0
      while _o6280 and _o6280 ~= Services.ReplicatedStorage and _o6281 < 5 do
        local _o6282 = UnlockLibrary.ParseNumber(UnlockLibrary.GetAttributeFromNames(_o6280, _o5829.SoundTimeAttributes))
        if _o6282 then
          return math.max(_o6282, 0)
        end
        _o6280 = _o6280.Parent
        _o6281 = _o6281 + 1
      end
      return 0
    end
    local _o6283 = {}
    local function _o6284(_o6285, _o6286)
      local _o6287 = _o5829.GetSoundKey(_o6285, _o6286)
      if _o6283[_o6287] then
        return false
      end
      _o6283[_o6287] = true
      local _o6288 = _o6278(_o6285)
      if _o6288 > 0 then
        task.delay(_o6288, function()
          if UnlockLibrary.State.Destroyed or UnlockLibrary.State.PlayToken ~= _o6262 then
            return
          end
          _o5829.PlaySoundTemplate(_o6285, _o6264, _o6261, _o6287)
        end)
        return true
      end
      return _o5829.PlaySoundTemplate(_o6285, _o6264, _o6261, _o6287)
    end
    for _o6289, _o6290 in pairs(_o6260.Animation:GetDescendants()) do
      if _o6290:IsA("Sound") then
        _o6265 = _o6284(_o6290, "Animation") or _o6265
      end
    end
    for _o6291, _o6292 in pairs(_o6260.Animation:GetAttributes()) do
      local _o6293 = tostring(_o6291):lower()
      if _o6293:find("sound", 1, true) or _o6293:find("audio", 1, true) or _o6293:find("music", 1, true) or _o6293:find("sfx", 1, true) then
        _o6265 = _o5829.PlaySoundValue(_o6292, _o6264, _o6261) or _o6265
      end
    end
    local _o6294 = tostring(_o6260.Animation and _o6260.Animation.AnimationId or _o6260.Id or _o6260.Name)
    local _o6295 = UnlockLibrary.Cache.EntrySounds[_o6294]
    if not _o6295 then
      _o6295 = {}
      if os.clock() - UnlockLibrary.Cache.SoundsAt > 15 or not next(UnlockLibrary.Cache.SoundsByName) then
        _o5829.RebuildSoundIndex()
      end
      for _o6296, _o6297 in pairs(UnlockLibrary.Cache.SoundsByName) do
        if _o6269(_o6297) then
          table.insert(_o6295, _o6297)
        end
      end
      UnlockLibrary.Cache.EntrySounds[_o6294] = _o6295
    end
    for _o6298, _o6299 in pairs(_o6295) do
      if typeof(_o6299) == "Instance" and _o6299.Parent then
        _o6265 = _o6284(_o6299, "Replicated") or _o6265
      end
    end
    return _o6265
  end
  function _o5829.GetAnimationMarkerSpecs(_o6300)
    local _o6301 = _o6300 and _o6300.Animation and _o5829.AssetId(_o6300.Animation.AnimationId)
    if not _o6301 then
      return {}
    end
    if UnlockLibrary.Cache.AnimationMarkers[_o6301] then
      return UnlockLibrary.Cache.AnimationMarkers[_o6301]
    end
    local _o6302, _o6303, _o6304 = {}, false, nil
    task.spawn(function()
      local _o6305, _o6306 = pcall(function()
        return Services.KeyframeSequenceProvider:GetKeyframeSequenceAsync("rbxassetid://" .. _o6301)
      end)
      if _o6305 then
        _o6304 = _o6306
      end
      _o6303 = true
    end)
    local _o6307 = os.clock() + 1
    while not _o6303 and os.clock() < _o6307 do
      Services.RunService.Heartbeat:Wait()
    end
    if _o6304 then
      pcall(function()
        for _o6308, _o6309 in pairs(_o6304:GetKeyframes()) do
          local _o6310 = {}
          pcall(function()
            _o6310 = _o6309:GetMarkers()
          end)
          for _o6311, _o6312 in pairs(_o6310) do
            table.insert(_o6302, {Name = _o6312.Name, Value = _o6312.Value, Time = _o6309.Time})
          end
        end
      end)
      pcall(function()
        _o6304:Destroy()
      end)
    end
    table.sort(_o6302, function(_o6313, _o6314)
      return (_o6313.Time or 0) < (_o6314.Time or 0)
    end)
    UnlockLibrary.Cache.AnimationMarkers[_o6301] = _o6302
    return _o6302
  end
  function _o5829.RewriteValue(_o6315, _o6316, _o6317, _o6318, _o6319)
    if not _o6316 or not _o6317 or _o6318 > 5 then
      return _o6315
    end
    if typeof(_o6315) == "string" then
      local _o6320 = _o5829.Normalize(_o6315)
      if _o6320 == _o5829.Normalize(_o6316.Name) then
        return _o6317.Name
      end
      if _o6320 == _o5829.Normalize(_o6316.Id) then
        return _o6317.Id
      end
      if _o6320 == _o5829.Normalize(_o6316.Animation.AnimationId) then
        return _o6317.Animation.AnimationId
      end
      for _o6321, _o6322 in pairs(_o6316.Attributes or {}) do
        if _o6320 == _o5829.Normalize(_o6322) then
          local _o6323 = _o6317.Attributes and _o6317.Attributes[_o6321]
          if _o6323 ~= nil then
            return _o6323
          end
        end
      end
      return _o6315
    end
    if typeof(_o6315) == "number" then
      if tonumber(_o6316.Id) and _o6315 == tonumber(_o6316.Id) then
        return tonumber(_o6317.Id) or _o6315
      end
      local _o6324 = tonumber(_o5829.AssetId(_o6317.Animation.AnimationId))
      if _o6315 == tonumber(_o5829.AssetId(_o6316.Animation.AnimationId)) and _o6324 then
        return _o6324
      end
      for _o6325, _o6326 in pairs(_o6316.Attributes or {}) do
        if _o6315 == tonumber(_o6326) then
          local _o6327 = _o6317.Attributes and tonumber(_o6317.Attributes[_o6325])
          if _o6327 then
            return _o6327
          end
        end
      end
      return _o6315
    end
    if typeof(_o6315) == "Instance" and _o6315:IsA("Animation") then
      if _o6315 == _o6316.Animation or _o5829.Normalize(_o6315.Name) == _o5829.Normalize(_o6316.Id) or _o5829.Normalize(_o6315.AnimationId) == _o5829.Normalize(_o6316.Animation.AnimationId) then
        return _o6317.Animation
      end
      return _o6315
    end
    if typeof(_o6315) ~= "table" then
      return _o6315
    end
    _o6319 = _o6319 or {}
    if _o6319[_o6315] then
      return _o6319[_o6315]
    end
    local _o6328 = {}
    _o6319[_o6315] = _o6328
    for _o6329, _o6330 in pairs(_o6315) do
      _o6328[_o5829.RewriteValue(_o6329, _o6316, _o6317, _o6318 + 1, _o6319)] = _o5829.RewriteValue(_o6330, _o6316, _o6317, _o6318 + 1, _o6319)
    end
    return _o6328
  end
  function _o5829.GetActiveOverride()
    local _o6331 = UnlockLibrary.State
    if _o6331.Destroyed or not _o6331.ActiveOriginal or not _o6331.ActiveSelected or os.clock() > _o6331.OverrideUntil then
      return nil
    end
    return _o6331
  end
  function _o5829.ResolveHookedAnimation(_o6332, _o6333)
    local _o6334 = _o5829.GetActiveOverride()
    if not _o6334 or typeof(_o6333) ~= "Instance" or not _o6333:IsA("Animation") then
      return _o6333
    end
    local _o6335 = Utility:GetPlayer().Character
    if not _o6335 or typeof(_o6332) ~= "Instance" or not _o6332:IsDescendantOf(_o6335) then
      return _o6333
    end
    local _o6336 = _o6334.ActiveOriginal
    if _o6333 == _o6336.Animation or _o5829.Normalize(_o6333.Name) == _o5829.Normalize(_o6336.Id) or _o5829.Normalize(_o6333.AnimationId) == _o5829.Normalize(_o6336.Animation.AnimationId) then
      return _o6334.ActiveSelected.Animation
    end
    return _o6333
  end
  function _o5829.InstallAnimationHooks()
    local _o6337 = Utility:GetHookRegistry()
    _o6337.Handlers = _o6337.Handlers or {}
    _o6337.Handlers.BladeBallAnimation = _o5829.ResolveHookedAnimation
    if _o6337.BladeBallAnimationHooked then
      UnlockLibrary.Hooks.Animator = true
      UnlockLibrary.Hooks.Humanoid = true
      return true
    end
    if typeof(hookfunction) ~= "function" then
      return false
    end
    local _o6339 = typeof(newcclosure) == "function" and newcclosure or function(_o6338)
      return _o6338
    end
    local function _o6340(_o6341, _o6342)
      local _o6343 = _o6337.Handlers
      local _o6344 = _o6343 and _o6343.BladeBallAnimation
      if _o6344 then
        return _o6344(_o6341, _o6342)
      end
      return _o6342
    end
    local _o6345, _o6346, _o6347 = Instance.new("Animator"), Instance.new("Humanoid"), nil
    UnlockLibrary.Hooks.Animator = pcall(function()
      _o6347 = hookfunction(_o6345.LoadAnimation, _o6339(function(_o6348, _o6349, ...)
        return _o6347(_o6348, _o6340(_o6348, _o6349), ...)
      end))
    end)
    local _o6350
    UnlockLibrary.Hooks.Humanoid = pcall(function()
      _o6350 = hookfunction(_o6346.LoadAnimation, _o6339(function(_o6351, _o6352, ...)
        return _o6350(_o6351, _o6340(_o6351, _o6352), ...)
      end))
    end)
    _o6345:Destroy()
    _o6346:Destroy()
    _o6337.BladeBallAnimationHooked = UnlockLibrary.Hooks.Animator or UnlockLibrary.Hooks.Humanoid
    return _o6337.BladeBallAnimationHooked
  end
  function _o5829.GetWheelContent()
    local _o6353 = Utility:GetUserInterface()
    local _o6354 = _o6353 and _o6353:FindFirstChild("EmoteWheel", true)
    local _o6355 = _o6354 and _o6354:FindFirstChild("List", true)
    return _o6355 and _o6355:FindFirstChild("Content", true)
  end
  function _o5829.GetButton(_o6356)
    if _o6356:IsA("GuiButton") then
      return _o6356
    end
    return _o6356:FindFirstChildWhichIsA("GuiButton", true)
  end
  function _o5829.GetEntryImage(_o6357)
    local _o6358 = _o5829.GetEntryAttribute(_o6357, {"Icon", "Image", "ImageId", "Thumbnail", "ThumbnailId", "EmoteIcon", "EmoteImage"})
    if not _o6358 then
      return nil
    end
    local _o6359 = tostring(_o6358)
    if _o6359:find("rbxassetid://", 1, true) then
      return _o6359
    end
    local _o6360 = _o5829.AssetId(_o6359)
    return _o6360 and "rbxassetid://" .. _o6360 or nil
  end
  function _o5829.CaptureNativeCardTemplate(_o6361)
    if _o6361 and not UnlockLibrary.State.NativeGridProperties then
      pcall(function()
        local _o6362
        for _o6363, _o6364 in pairs(_o6361:GetDescendants()) do
          if _o6364:IsA("UIGridLayout") then
            _o6362 = _o6364
            break
          end
        end
        if not _o6362 and _o6361:IsA("UIGridLayout") then
          _o6362 = _o6361
        end
        if _o6362 then
          UnlockLibrary.State.NativeGridProperties = {CellSize = _o6362.CellSize, CellPadding = _o6362.CellPadding, FillDirection = _o6362.FillDirection, FillDirectionMaxCells = _o6362.FillDirectionMaxCells, StartCorner = _o6362.StartCorner, HorizontalAlignment = _o6362.HorizontalAlignment, VerticalAlignment = _o6362.VerticalAlignment, SortOrder = _o6362.SortOrder}
        end
      end)
    end
    if _o6361 and not UnlockLibrary.State.NativeCardSize then
      pcall(function()
        for _o6365, _o6366 in pairs(_o6361:GetDescendants()) do
          if _o6366:IsA("GuiButton") and _o6366.Name ~= "TEMPLATE" and not _o6366:GetAttribute("NonomyEmoteCard") and (_o6366:FindFirstChild("ItemName") or _o6366:FindFirstChild("Square")) then
            if _o6366.AbsoluteSize.X > 20 and _o6366.AbsoluteSize.Y > 20 then
              UnlockLibrary.State.NativeCardSize = UDim2.fromOffset(math.floor(_o6366.AbsoluteSize.X), math.floor(_o6366.AbsoluteSize.Y))
              break
            end
          end
        end
      end)
    end
    if UnlockLibrary.State.NativeCardTemplate then
      return UnlockLibrary.State.NativeCardTemplate
    end
    if not _o6361 then
      return nil
    end
    local _o6367
    pcall(function()
      for _o6368, _o6369 in pairs(_o6361:GetDescendants()) do
        if _o6369.Name == "TEMPLATE" and _o6369:IsA("GuiButton") and (_o6369:FindFirstChild("ItemName") or _o6369:FindFirstChild("Square")) then
          _o6367 = _o6369
          break
        end
      end
      if not _o6367 then
        for _o6370, _o6371 in pairs(_o6361:GetDescendants()) do
          if _o6371:IsA("GuiButton") and not _o6371:GetAttribute("NonomyEmoteCard") and (_o6371:FindFirstChild("ItemName") or _o6371:FindFirstChild("Square")) then
            _o6367 = _o6371
            break
          end
        end
      end
      if not _o6367 and _o6361:IsA("GuiButton") and not _o6361:GetAttribute("NonomyEmoteCard") and (_o6361:FindFirstChild("ItemName") or _o6361:FindFirstChild("Square")) then
        _o6367 = _o6361
      end
    end)
    if _o6367 then
      pcall(function()
        local _o6372 = _o6367:Clone()
        _o6372:SetAttribute("EmoteName", nil)
        _o6372:SetAttribute("AnimationId", nil)
        local _o6373 = _o6372:FindFirstChild("_SCALE")
        if _o6373 and _o6373:IsA("UIScale") then
          _o6373.Scale = 1
        end
        UnlockLibrary.State.NativeCardTemplate = _o6372
      end)
    end
    return UnlockLibrary.State.NativeCardTemplate
  end
  function _o5829.BuildFallbackCard()
    local _o6374 = Instance.new("TextButton")
    _o6374.AutoButtonColor = false
    _o6374.Text = ""
    _o6374.BackgroundColor3 = Color3.fromRGB(16, 24, 55)
    _o6374.BorderSizePixel = 0
    _o6374.ClipsDescendants = true
    local _o6375 = Instance.new("UICorner")
    _o6375.CornerRadius = UDim.new(0, 12)
    _o6375.Parent = _o6374
    return _o6374
  end
  function _o5829.BuildEmoteCard(_o6376, _o6377, _o6378)
    local _o6379 = UnlockLibrary.State.NativeCardTemplate
    local _o6380, _o6381 = _o6379 and _o6379:Clone() or _o5829.BuildFallbackCard(), _o6379 ~= nil
    _o6380.Name = "NonomyEmote_" .. tostring(_o6378)
    _o6380:SetAttribute("NonomyEmoteCard", true)
    _o6380:SetAttribute("EmoteName", _o6377.Name)
    if _o6377.Animation then
      _o6380:SetAttribute("AnimationId", _o6377.Animation.AnimationId)
    end
    _o6380.LayoutOrder = _o6378
    _o6380.Visible = true
    pcall(function()
      _o6380.Active = true
    end)
    local _o6382 = _o5829.GetEntryImage(_o6377)
    if _o6381 then
      local _o6383 = _o6380:FindFirstChild("ItemName", true)
      if _o6383 and _o6383:IsA("TextLabel") then
        _o6383.Text = _o6377.Name
      end
      for _o6384, _o6385 in pairs({"Lock", "Stack"}) do
        local _o6386 = _o6380:FindFirstChild(_o6385)
        if _o6386 then
          pcall(function()
            _o6386.Visible = false
          end)
        end
      end
      if _o6382 then
        pcall(function()
          local _o6387 = _o6380:FindFirstChild("Square")
          local _o6388 = _o6387 or _o6380
          if _o6387 then
            _o6387.ClipsDescendants = true
          end
          local _o6389 = _o6388:FindFirstChild("NonomyIcon")
          if not _o6389 then
            _o6389 = Instance.new("ImageLabel")
            _o6389.Name = "NonomyIcon"
            _o6389.BackgroundTransparency = 1
            _o6389.BorderSizePixel = 0
            _o6389.Size = UDim2.fromScale(1, 1)
            _o6389.Position = UDim2.fromScale(0, 0)
            _o6389.ScaleType = Enum.ScaleType.Crop
            _o6389.ZIndex = 3
            _o6389.Parent = _o6388
          end
          _o6389.Image = _o6382
          _o6389.Visible = true
          local _o6390 = _o6380:FindFirstChild("Vector")
          if _o6390 and _o6390:IsA("ImageLabel") then
            _o6390.Image = _o6382
          end
        end)
      end
    else
      if _o6382 then
        local _o6391 = Instance.new("ImageLabel")
        _o6391.BackgroundTransparency = 1
        _o6391.Image = _o6382
        _o6391.ScaleType = Enum.ScaleType.Fit
        _o6391.Position = UDim2.fromScale(0.080000000000000002, 0.059999999999999998)
        _o6391.Size = UDim2.fromScale(0.83999999999999997, 0.62)
        _o6391.Parent = _o6380
      end
      local _o6392 = Instance.new("TextLabel")
      _o6392.BackgroundTransparency = 1
      _o6392.Position = UDim2.fromScale(0.040000000000000001, 0.64000000000000001)
      _o6392.Size = UDim2.fromScale(0.92000000000000004, 0.33000000000000002)
      _o6392.Font = Enum.Font.GothamBold
      _o6392.Text = _o6377.Name
      _o6392.TextColor3 = Color3.fromRGB(255, 255, 255)
      _o6392.TextStrokeTransparency = 1
      _o6392.TextWrapped = true
      _o6392.TextScaled = true
      _o6392.ZIndex = 5
      _o6392.Parent = _o6380
      local _o6393 = Instance.new("UITextSizeConstraint")
      _o6393.MinTextSize = 10
      _o6393.MaxTextSize = 18
      _o6393.Parent = _o6392
    end
    _o6380.Parent = _o6376
    local _o6394 = _o5829.GetButton(_o6380)
    if not _o6394 then
      _o6394 = Instance.new("TextButton")
      _o6394.Name = "NonomyEmoteHitbox"
      _o6394.BackgroundTransparency = 1
      _o6394.Text = ""
      _o6394.Size = UDim2.fromScale(1, 1)
      _o6394.ZIndex = 100
      _o6394.Parent = _o6380
    end
    local _o6395 = _o6380:FindFirstChild("Favorite")
    if _o6395 and _o6395:IsA("GuiObject") then
      pcall(function()
        _o6395.Active = true
        _o6395.ZIndex = 160
      end)
    end
    return _o6380, _o6394, _o6395
  end
  function _o5829.ApplyGridProperties(_o6396)
    local _o6397 = _o6396:FindFirstChildOfClass("UIGridLayout")
    if not _o6397 then
      _o6397 = Instance.new("UIGridLayout")
      _o6397.Parent = _o6396
    end
    local _o6398 = UnlockLibrary.State.NativeGridProperties
    if _o6398 then
      pcall(function()
        if _o6398.CellSize then
          _o6397.CellSize = _o6398.CellSize
        end
        if _o6398.CellPadding then
          _o6397.CellPadding = _o6398.CellPadding
        end
        if _o6398.StartCorner then
          _o6397.StartCorner = _o6398.StartCorner
        end
        if _o6398.HorizontalAlignment then
          _o6397.HorizontalAlignment = _o6398.HorizontalAlignment
        end
        if _o6398.VerticalAlignment then
          _o6397.VerticalAlignment = _o6398.VerticalAlignment
        end
        _o6397.SortOrder = _o6398.SortOrder or Enum.SortOrder.LayoutOrder
      end)
    else
      _o6397.CellSize = UDim2.fromOffset(118, 118)
      _o6397.CellPadding = UDim2.fromOffset(8, 8)
      _o6397.SortOrder = Enum.SortOrder.LayoutOrder
      _o6397.HorizontalAlignment = Enum.HorizontalAlignment.Center
    end
    pcall(function()
      _o6397.FillDirection = Enum.FillDirection.Horizontal
      _o6397.FillDirectionMaxCells = 2
    end)
    local _o6399 = _o6396:FindFirstChildOfClass("UIPadding")
    if not _o6399 then
      _o6399 = Instance.new("UIPadding")
      _o6399.Parent = _o6396
    end
    _o6399.PaddingTop = UDim.new(0, 8)
    _o6399.PaddingBottom = UDim.new(0, 8)
    _o6399.PaddingLeft = UDim.new(0, 8)
    _o6399.PaddingRight = UDim.new(0, 8)
    if _o6396:IsA("ScrollingFrame") then
      _o6396.AutomaticCanvasSize = Enum.AutomaticSize.Y
      _o6396.CanvasSize = UDim2.fromScale(0, 0)
      _o6396.ScrollBarThickness = 6
      _o6396.ScrollBarImageColor3 = Color3.fromRGB(150, 180, 235)
      _o6396.ScrollBarImageTransparency = 0.10000000000000001
    end
    return _o6397
  end
  function _o5829.GetNativeCardNames(_o6400)
    local _o6401 = {}
    for _o6402, _o6403 in pairs(_o6400:GetChildren()) do
      if _o6403:IsA("GuiObject") and not _o6403:GetAttribute("NonomyEmoteCard") then
        local _o6404 = _o5829.EntryFromWheelItem(_o6403)
        if _o6404 then
          _o6401[_o5829.Normalize(_o6404.Name)] = true
        end
      end
    end
    return _o6401
  end
  function _o5829.ClearNonomyCards(_o6405)
    for _o6406, _o6407 in pairs(_o6405:GetChildren()) do
      if _o6407:IsA("GuiObject") and _o6407:GetAttribute("NonomyEmoteCard") then
        pcall(function()
          _o6407:Destroy()
        end)
      end
    end
  end
  function _o5829.FindWheelSearchBox(_o6408)
    local _o6409 = _o6408
    while _o6409 do
      if _o6409.Name == "EmoteWheel" then
        break
      end
      _o6409 = _o6409.Parent
    end
    _o6409 = _o6409 or _o6408.Parent and _o6408.Parent.Parent or _o6408
    local _o6410
    for _o6411, _o6412 in pairs(_o6409:GetDescendants()) do
      if _o6412:IsA("TextBox") then
        local _o6413 = _o5829.Normalize((_o6412.Name or "") .. " " .. (_o6412.PlaceholderText or ""))
        if _o6413:find("search", 1, true) then
          return _o6412
        end
        _o6410 = _o6410 or _o6412
      end
    end
    return _o6410
  end
  function _o5829.CardMatchesQuery(_o6414, _o6415)
    if _o6415 == "" then
      return true
    end
    local _o6416 = _o6414:GetAttribute("NonomySearchKey")
    if not _o6416 then
      local _o6417 = {_o6414:GetAttribute("EmoteName") or "", _o6414:GetAttribute("AnimationId") or "", _o6414.Name or ""}
      for _o6418, _o6419 in pairs(_o6414:GetChildren()) do
        if _o6419:IsA("TextLabel") then
          table.insert(_o6417, _o6419.Text or "")
        end
      end
      _o6416 = _o5829.Normalize(table.concat(_o6417, " "))
      _o6414:SetAttribute("NonomySearchKey", _o6416)
    end
    return _o6416:find(_o6415, 1, true) ~= nil
  end
  function _o5829.ApplyWheelSearch(_o6420, _o6421)
    local _o6422 = _o5829.Normalize(_o6421 or "")
    for _o6423, _o6424 in pairs(_o6420:GetChildren()) do
      if _o6424:IsA("GuiObject") and _o6424:GetAttribute("NonomyEmoteCard") then
        local _o6425 = _o5829.CardMatchesQuery(_o6424, _o6422)
        if _o6424.Visible ~= _o6425 then
          _o6424.Visible = _o6425
        end
      end
    end
  end
  function _o5829.GetWheelController()
    local _o6426 = Services.ReplicatedStorage:FindFirstChild("Controllers")
    local _o6427 = _o6426 and _o6426:FindFirstChild("EmoteWheelController")
    if not _o6427 then
      return nil
    end
    local _o6428, _o6429 = pcall(require, _o6427)
    return _o6428 and _o6429 or nil
  end
  function _o5829.FindEmoteReplion()
    if UnlockLibrary.State.EmoteReplion and UnlockLibrary.State.GetEquippedList then
      return UnlockLibrary.State.EmoteReplion, UnlockLibrary.State.GetEquippedList
    end
    local _o6430 = _o5829.GetWheelController()
    if not _o6430 then
      return nil, nil
    end
    local _o6431 = {}
    for _o6432, _o6433 in pairs({"UpdateHolderEmotes", "handleWheelLoadout", "populateEmoteList", "UpdateMenuContentEmotes"}) do
      local _o6434 = _o6430[_o6433]
      if typeof(_o6434) == "function" and typeof(debug.getupvalues) == "function" then
        local _o6435, _o6436 = pcall(debug.getupvalues, _o6434)
        if _o6435 then
          for _o6437, _o6438 in pairs(_o6436) do
            if typeof(_o6438) == "table" then
              table.insert(_o6431, _o6438)
            end
          end
        end
      end
    end
    local function _o6439(_o6440, _o6441)
      local _o6442, _o6443 = pcall(function()
        return _o6440[_o6441]
      end)
      if _o6442 and typeof(_o6443) == "function" then
        return _o6443
      end
      return nil
    end
    for _o6444, _o6445 in pairs(_o6431) do
      local _o6446 = _o6439(_o6445, "GetEquippedList")
      if _o6446 then
        UnlockLibrary.State.EmoteReplion = _o6445
        UnlockLibrary.State.GetEquippedList = _o6446
        return _o6445, _o6446
      end
      for _o6447, _o6448 in pairs({"Data", "Client"}) do
        local _o6449, _o6450 = pcall(function()
          return _o6445[_o6448]
        end)
        if _o6449 and typeof(_o6450) == "table" then
          local _o6451 = _o6439(_o6450, "GetEquippedList")
          if _o6451 then
            UnlockLibrary.State.EmoteReplion = _o6450
            UnlockLibrary.State.GetEquippedList = _o6451
            return _o6450, _o6451
          end
        end
      end
    end
    return nil, nil
  end
  function _o5829.EquipEmoteToSlot(_o6452, _o6453)
    _o6452 = tonumber(_o6452)
    if not _o6452 or not _o6453 then
      return false
    end
    local _o6454, _o6455 = _o5829.FindEmoteReplion()
    if not _o6454 or not _o6455 then
      return false
    end
    local _o6456, _o6457 = pcall(function()
      return _o6455(_o6454, "Emote")
    end)
    if not _o6456 or typeof(_o6457) ~= "table" then
      return false
    end
    local _o6458, _o6459 = _o5829.GetWheelController(), 1
    pcall(function()
      _o6459 = tonumber(_o6458 and _o6458.page) or 1
    end)
    local _o6460 = _o6457[(_o6459 - 1) * 8 + _o6452] or _o6457[_o6452]
    if not _o6460 then
      return false
    end
    pcall(function()
      _o6460.Name = tostring(_o6453)
    end)
    pcall(function()
      if _o6458 and _o6458.UpdateHolderEmotes then
        _o6458:UpdateHolderEmotes()
      end
    end)
    pcall(function()
      if _o6458 and _o6458.UpdateMenuContentEmotes then
        _o6458:UpdateMenuContentEmotes()
      end
    end)
    return true
  end
  function _o5829.GetNativeSelectedSlot()
    local _o6461 = _o5829.GetWheelController()
    local _o6462, _o6463 = pcall(function()
      return _o6461 and _o6461.selected
    end)
    if _o6462 and typeof(_o6463) == "number" then
      return _o6463
    end
    return nil
  end
  function _o5829.ReadJsonFile(_o6464, _o6465)
    local _o6466 = _o6465
    pcall(function()
      if isfile and isfile(_o6464) then
        local _o6467 = Services.HttpService:JSONDecode(readfile(_o6464))
        if typeof(_o6467) == "table" then
          _o6466 = _o6467
        end
      end
    end)
    return _o6466
  end
  function _o5829.WriteJsonFile(_o6468, _o6469)
    pcall(function()
      local _o6470 = _o6468:match("^(.*)/[^/]+$")
      if _o6470 and isfolder and makefolder then
        local _o6471 = ""
        for _o6472 in _o6470:gmatch("[^/]+") do
          _o6471 = _o6471 == "" and _o6472 or _o6471 .. "/" .. _o6472
          if not isfolder(_o6471) then
            makefolder(_o6471)
          end
        end
      end
      if writefile then
        writefile(_o6468, Services.HttpService:JSONEncode(_o6469 or {}))
      end
    end)
  end
  function _o5829.LoadFavorites()
    local _o6473 = {}
    for _o6474, _o6475 in pairs(_o5829.ReadJsonFile(UnlockLibrary.FavoritesFile, {})) do
      if typeof(_o6475) == "string" and _o6475 ~= "" then
        _o6473[_o6475] = true
      end
    end
    UnlockLibrary.State.Favorites = _o6473
    return _o6473
  end
  function _o5829.SaveFavorites()
    local _o6476 = {}
    for _o6477 in pairs(UnlockLibrary.State.Favorites or {}) do
      table.insert(_o6476, _o6477)
    end
    table.sort(_o6476)
    _o5829.WriteJsonFile(UnlockLibrary.FavoritesFile, _o6476)
  end
  function _o5829.LoadSlots()
    UnlockLibrary.State.SlotStore = _o5829.ReadJsonFile(UnlockLibrary.SlotsFile, {})
    return UnlockLibrary.State.SlotStore
  end
  function _o5829.SaveSlots()
    _o5829.WriteJsonFile(UnlockLibrary.SlotsFile, UnlockLibrary.State.SlotStore or {})
  end
  function _o5829.EntryFromWheelItem(_o6478)
    for _o6479, _o6480 in pairs({_o6478:GetAttribute("EmoteName"), _o6478:GetAttribute("AnimationId"), _o6478.Name}) do
      local _o6481 = _o5829.ResolveEntry(_o6480)
      if _o6481 then
        return _o6481
      end
    end
    for _o6482, _o6483 in pairs(_o6478:GetChildren()) do
      if _o6483:IsA("TextLabel") or _o6483:IsA("TextButton") then
        local _o6484 = _o5829.ResolveEntry(_o6483.Text)
        if _o6484 then
          return _o6484
        end
      elseif _o6483:IsA("Animation") then
        local _o6485 = _o5829.ResolveEntry(_o6483.Name) or _o5829.ResolveEntry(_o6483.AnimationId)
        if _o6485 then
          return _o6485
        end
      end
    end
    return nil
  end
  function _o5829.CaptureNativeDispatcher(_o6486)
    if typeof(getconnections) ~= "function" or not _o6486 then
      return nil
    end
    local _o6487 = 0
    for _o6488, _o6489 in pairs(_o6486:GetChildren()) do
      if _o6489:IsA("GuiObject") and not _o6489:GetAttribute("NonomyEmoteCard") then
        _o6487 = _o6487 + 1
        if _o6487 > 6 then
          break
        end
        local _o6490 = _o5829.GetButton(_o6489)
        if _o6490 then
          for _o6491, _o6492 in pairs({_o6490.Activated, _o6490.MouseButton1Click}) do
            local _o6493, _o6494 = pcall(getconnections, _o6492)
            if _o6493 and typeof(_o6494) == "table" then
              local _o6495 = {}
              for _o6496, _o6497 in pairs(_o6494) do
                local _o6498
                pcall(function()
                  _o6498 = _o6497.Function
                end)
                if typeof(_o6498) == "function" and not (isourclosure and isourclosure(_o6498)) then
                  table.insert(_o6495, _o6498)
                end
              end
              if #_o6495 > 0 then
                local _o6499 = _o5829.EntryFromWheelItem(_o6489)
                if _o6499 then
                  UnlockLibrary.State.NativeDispatcher = {Content = _o6486, Signal = _o6492, Connections = _o6494, Callbacks = _o6495, Original = _o6499}
                  return UnlockLibrary.State.NativeDispatcher
                end
              end
            end
          end
        end
      end
    end
    return nil
  end
  function _o5829.FireNativeDispatcher(_o6500)
    for _o6501, _o6502 in pairs(_o6500.Callbacks) do
      if pcall(_o6502) then
        return true
      end
    end
    for _o6503, _o6504 in pairs(_o6500.Connections) do
      local _o6505 = pcall(function()
        if typeof(_o6504.Fire) == "function" then
          _o6504:Fire()
        end
      end)
      if _o6505 then
        return true
      end
    end
    if typeof(firesignal) == "function" and pcall(firesignal, _o6500.Signal) then
      return true
    end
    return false
  end
  function _o5829.CollectNativeSoundCues(_o6506, _o6507)
    if not _o6506 then
      return {}
    end
    _o6506.SoundCues = _o6506.SoundCues or {}
    local _o6508 = tostring(_o6507.Name)
    if _o6506.SoundCues[_o6508] then
      return _o6506.SoundCues[_o6508]
    end
    if typeof(debug.getupvalues) ~= "function" then
      return {}
    end
    local _o6509 = {[_o5829.Normalize(_o6507.Name)] = true, [_o5829.Normalize(_o6507.Id)] = true, [_o5829.Normalize(_o6507.Animation.AnimationId)] = true}
    for _o6510, _o6511 in pairs(_o6507.Attributes or {}) do
      _o6509[_o5829.Normalize(tostring(_o6511))] = true
    end
    local _o6512, _o6513, _o6514, _o6515, _o6516 = {}, {}, {}, {}, 0
    local function _o6517(_o6518)
      local _o6519 = _o5829.Normalize(_o6518)
      return _o6519 ~= "" and _o6509[_o6519] == true
    end
    local function _o6520(_o6521)
      local _o6522 = _o5829.Normalize(_o6521)
      return _o6522:find("sound", 1, true) or _o6522:find("audio", 1, true) or _o6522:find("music", 1, true) or _o6522:find("sfx", 1, true) or _o6522:find("song", 1, true) or _o6522:find("track", 1, true)
    end
    local function _o6523(_o6524)
      local _o6525 = _o5829.Normalize(_o6524)
      return _o6525 == "time" or _o6525 == "delay" or _o6525 == "start" or _o6525 == "starttime" or _o6525 == "soundtime" or _o6525 == "timestamp"
    end
    local function _o6526(_o6527, _o6528)
      local _o6529 = tostring(_o6527 or "")
      if _o6529 == "" then
        return false
      end
      local _o6530 = typeof(_o6527) == "Instance" and _o6527:IsA("Sound")
      if _o6530 then
        _o6529 = tostring(_o6527.SoundId or _o6527.Name or "")
      end
      local _o6531, _o6532 = _o5829.AssetId(_o6529), _o6529
      if _o6530 then
        _o6532 = _o6527
      elseif _o6531 and #_o6531 >= 5 then
        _o6532 = "rbxassetid://" .. _o6531
      elseif typeof(_o6527) == "number" and _o6527 >= 10000 then
        _o6532 = "rbxassetid://" .. tostring(math.floor(_o6527 + 0.5))
      elseif typeof(_o6527) ~= "string" and typeof(_o6527) ~= "Instance" then
        return false
      end
      _o6528 = tonumber(_o6528)
      if _o6528 then
        _o6528 = math.clamp(_o6528, 0, 30)
      else
        _o6528 = 0.45000000000000001 + #_o6512 * 0.69999999999999996
      end
      local _o6533 = (_o6530 and _o5829.GetSoundKey(_o6527) or _o5829.Normalize(_o6532)) .. ":" .. tostring(math.floor(_o6528 * 100 + 0.5))
      if _o6513[_o6533] then
        return false
      end
      _o6513[_o6533] = true
      table.insert(_o6512, {Value = _o6532, Delay = _o6528})
      return true
    end
    local function _o6534(_o6535, _o6536, _o6537, _o6538, _o6539)
      if _o6536 > 4 or _o6516 > 400 then
        return
      end
      _o6516 = _o6516 + 1
      if typeof(_o6535) == "Instance" then
        if _o6515[_o6535] then
          return
        end
        _o6515[_o6535] = true
        local _o6540 = _o6517(_o6535.Name)
        if _o6535:IsA("Sound") then
          if _o6537 or _o6539 or _o6540 or _o6520(_o6535.Name) then
            _o6526(_o6535, _o6538)
          end
          return
        end
        local _o6541 = {}
        pcall(function()
          _o6541 = _o6535:GetAttributes()
        end)
        local _o6542 = _o6539 or _o6540
        for _o6543, _o6544 in pairs(_o6541) do
          local _o6545, _o6546 = _o6537 or _o6520(_o6543), _o6538
          if _o6523(_o6543) then
            _o6546 = tonumber(_o6544) or _o6538
          end
          if _o6545 or _o6542 then
            _o6534(_o6544, _o6536 + 1, _o6545, _o6546, _o6542)
          end
        end
        if _o6542 or _o6520(_o6535.Name) then
          local _o6547 = 0
          for _o6548, _o6549 in pairs(_o6535:GetChildren()) do
            _o6534(_o6549, _o6536 + 1, _o6537 or _o6520(_o6535.Name), _o6538, _o6542)
            _o6547 = _o6547 + 1
            if _o6547 >= 80 then
              break
            end
          end
        end
        return
      end
      if typeof(_o6535) == "table" then
        if _o6514[_o6535] then
          return
        end
        _o6514[_o6535] = true
        local _o6550, _o6551, _o6552, _o6553 = _o6539, _o6537, _o6538, 0
        for _o6554, _o6555 in pairs(_o6535) do
          _o6553 = _o6553 + 1
          if _o6553 > 150 then
            break
          end
          if _o6517(_o6554) or _o6517(_o6555) then
            _o6550 = true
          end
          if _o6520(_o6554) then
            _o6551 = true
          end
          if _o6523(_o6554) then
            _o6552 = tonumber(_o6555) or _o6552
          elseif typeof(_o6554) == "number" and _o6554 >= 0 and _o6554 <= 30 then
            _o6552 = _o6554
          end
        end
        _o6553 = 0
        for _o6556, _o6557 in pairs(_o6535) do
          _o6553 = _o6553 + 1
          if _o6553 > 150 then
            break
          end
          local _o6558, _o6559, _o6560 = _o6551 or _o6520(_o6556), _o6550 or _o6517(_o6556) or _o6517(_o6557), _o6552
          if _o6523(_o6556) then
            _o6560 = tonumber(_o6557) or _o6560
          elseif typeof(_o6556) == "number" and _o6556 >= 0 and _o6556 <= 30 then
            _o6560 = _o6556
          end
          if _o6558 or _o6559 then
            if not _o6526(_o6557, _o6560) then
              _o6534(_o6557, _o6536 + 1, _o6558, _o6560, _o6559)
            end
          elseif typeof(_o6557) == "table" or typeof(_o6557) == "Instance" then
            _o6534(_o6557, _o6536 + 1, false, _o6560, false)
          end
        end
        return
      end
      if _o6537 or _o6539 then
        _o6526(_o6535, _o6538)
      end
    end
    for _o6561, _o6562 in pairs(_o6506.Callbacks or {}) do
      local _o6563, _o6564 = pcall(debug.getupvalues, _o6562)
      if _o6563 and typeof(_o6564) == "table" then
        for _o6565, _o6566 in pairs(_o6564) do
          _o6534(_o6566, 0, false, nil, false)
        end
      end
    end
    table.sort(_o6512, function(_o6567, _o6568)
      return (_o6567.Delay or 0) < (_o6568.Delay or 0)
    end)
    _o6506.SoundCues[_o6508] = _o6512
    return _o6512
  end
  return _o5829
end
_o5055["Games/Blade Ball/Library/UnlockLibrary.lua"] = function(...)
  local _o6569 = {}
  _o6569.State = {EquippedSword = "", ApplyingSword = false, EquippedExplosion = "", SelectedEmote = "", KillWindowUntil = 0, LastLocalKill = 0, LastExplosionAt = 0, LastExplosionPosition = nil, PendingPosition = nil, PendingAt = 0, LastKillStatTotal = nil, ActiveTrack = nil, ActiveSounds = {}, ActiveVFX = {}, ActiveOriginal = nil, ActiveSelected = nil, OverrideUntil = 0, PlayToken = 0, MediaStartedAt = 0, MediaCueToken = 0, FiredMediaCues = {}, LastVFXCueKey = nil, NativeDispatcher = nil, NativeCardTemplate = nil, NativeGridProperties = nil, NativeCardSize = nil, SlotEmotes = {}, SlotStore = {}, Favorites = {}, PlayedSoundKeys = {}, EmoteReplion = nil, GetEquippedList = nil, CatalogSignature = "", Destroyed = false}
  _o6569.Hooks = {Animator = false, Humanoid = false, Bindable = false}
  _o6569.Cache = {Catalog = {}, CatalogByName = {}, VFXRoots = nil, VFXRootsAt = 0, VFXPayloads = {}, NamedVFX = {}, Accessories = {}, EntrySounds = {}, AnimationMarkers = {}, SoundsByName = {}, SoundsAt = 0, ExplosionModule = nil}
  _o6569.ShopPages = {"Swords", "Explosions", "Sword", "Explosion"}
  _o6569.ShopPageKinds = {Swords = "Sword", Explosions = "Explosion", Sword = "Sword", Explosion = "Explosion"}
  _o6569.SwordRemotes = {"ParrySuccessAll", "ParryAttempt", "ParrySuccess", "PlaySound", "PlayVisuals"}
  _o6569.ExplosionRemotes = {"PlayExplosionEffect", "Killed", "OnPlayerKilled", "OnDeath"}
  _o6569.KillStatNames = {"PlayerElims", "Elims", "Eliminations", "Kills", "KillCount", "Knockouts"}
  _o6569.FavoritesFile = Utility.Storage:GamePreferencePath("Blade Ball", "EmoteFavorites.json")
  _o6569.SlotsFile = Utility.Storage:GamePreferencePath("Blade Ball", "EmoteSlots.json")
  function _o6569.NormalizeName(_o6570)
    return tostring(_o6570 or ""):lower():gsub("[^%w]", "")
  end
  function _o6569.AssetId(_o6571)
    return tostring(_o6571 or ""):match("%d+")
  end
  function _o6569.ParseNumber(_o6572)
    if _o6572 == nil then
      return nil
    end
    if typeof(_o6572) == "string" then
      _o6572 = _o6572:gsub(",", ".")
    end
    return tonumber(_o6572)
  end
  function _o6569.GetAttributeFromNames(_o6573, _o6574)
    if typeof(_o6573) ~= "Instance" then
      return nil
    end
    for _o6575, _o6576 in pairs(_o6574) do
      local _o6577, _o6578 = pcall(function()
        return _o6573:GetAttribute(_o6576)
      end)
      if _o6577 and _o6578 ~= nil and tostring(_o6578) ~= "" then
        return _o6578
      end
    end
    return nil
  end
  _o6569.InventoryTypes = {"Sword", "Explosion", "Emote", "Ability", "Booth"}
  _o6569.InjectedPrefix = "Nonomy_"
  function _o6569.GetReplion(_o6579)
    local _o6580, _o6581 = pcall(function()
      return require(Services.ReplicatedStorage.Packages.Replion)
    end)
    if not _o6580 or not _o6581 then
      return nil
    end
    local _o6582, _o6583 = pcall(function()
      return _o6581.Client:WaitReplion(_o6579, 5)
    end)
    return _o6582 and _o6583 or nil
  end
  function _o6569.GetInventoryVersion()
    local _o6584, _o6585 = pcall(function()
      return require(Services.ReplicatedStorage.Shared.Inventory).Client:GetInventoryVersion()
    end)
    return _o6584 and tostring(_o6585) or "Unknown"
  end
  function _o6569.GetInventoryTable(_o6586)
    local _o6587 = _o6569.GetReplion("Inventory")
    if not _o6587 then
      return nil
    end
    local _o6588, _o6589 = pcall(function()
      return _o6587:Get({"Inventory"})
    end)
    if not _o6588 or typeof(_o6589) ~= "table" then
      return nil
    end
    return _o6589[_o6586]
  end
  function _o6569.GetLegacyUnlockedList(_o6590)
    local _o6591, _o6592 = _o6569.GetReplion("Data"), _o6569.LegacyInventoryPaths[_o6590]
    if not _o6591 or not _o6592 then
      return nil
    end
    local _o6593, _o6594 = pcall(function()
      return _o6591:Get({_o6592, "Unlocked"})
    end)
    return _o6593 and typeof(_o6594) == "table" and _o6594 or nil
  end
  _o6569.LegacyInventoryPaths = {Sword = "SwordSkins", Explosion = "ExplosionSkins", Emote = "Emotes", Ability = "Abilities", Booth = "Booths"}
  function _o6569.GetOwnedInventoryNames(_o6595)
    local _o6596, _o6597 = {}, _o6569.GetInventoryTable(_o6595)
    if _o6597 then
      for _o6598, _o6599 in pairs(_o6597) do
        if typeof(_o6599) == "table" and _o6599.Name then
          _o6596[_o6599.Name] = true
        end
      end
    end
    return _o6596
  end
  function _o6569.InjectInventoryItems(_o6600, _o6601)
    local _o6602 = _o6569.GetInventoryTable(_o6600)
    if not _o6602 then
      return 0
    end
    local _o6603, _o6604 = _o6569.GetOwnedInventoryNames(_o6600), 0
    for _o6605, _o6606 in pairs(_o6601) do
      if typeof(_o6606) == "string" and _o6606 ~= "" and not _o6603[_o6606] then
        _o6602[_o6569.InjectedPrefix .. _o6600 .. "_" .. _o6569.NormalizeName(_o6606)] = {Name = _o6606, Id = _o6606, TradeLock = {Type = "Permanent", Value = true}}
        _o6603[_o6606] = true
        _o6604 = _o6604 + 1
      end
    end
    return _o6604
  end
  function _o6569.InjectLegacyUnlocked(_o6607, _o6608)
    local _o6609 = _o6569.GetLegacyUnlockedList(_o6607)
    if not _o6609 then
      return 0
    end
    local _o6610 = {}
    for _o6611, _o6612 in pairs(_o6609) do
      _o6610[_o6612] = true
    end
    local _o6613 = 0
    for _o6614, _o6615 in pairs(_o6608) do
      if typeof(_o6615) == "string" and _o6615 ~= "" and not _o6610[_o6615] then
        table.insert(_o6609, _o6615)
        _o6610[_o6615] = true
        _o6613 = _o6613 + 1
      end
    end
    return _o6613
  end
  function _o6569.ClearInjectedInventory(_o6616)
    local _o6617, _o6618 = 0, _o6569.GetInventoryTable(_o6616)
    if _o6618 then
      for _o6619 in pairs(_o6618) do
        if typeof(_o6619) == "string" and _o6619:sub(1, #_o6569.InjectedPrefix) == _o6569.InjectedPrefix then
          _o6618[_o6619] = nil
          _o6617 = _o6617 + 1
        end
      end
    end
    return _o6617
  end
  function _o6569.GetAllItemNames(_o6620)
    if _o6620 == "Sword" then
      return BladeLibrary.GetAllSwordNames()
    end
    if _o6620 == "Explosion" then
      return BladeLibrary.GetExplosionNames()
    end
    if _o6620 == "Emote" then
      return EmoteLibrary.RefreshCatalog()
    end
    return {}
  end
  function _o6569.GetShopGui()
    local _o6621 = Utility:GetUserInterface()
    local _o6622 = {_o6621:FindFirstChild("Shop"), _o6621:FindFirstChild("NewShop")}
    for _o6623, _o6624 in pairs(_o6622) do
      if _o6624 and _o6624.Enabled then
        return _o6624
      end
    end
    for _o6625, _o6626 in pairs(_o6622) do
      if _o6626 then
        return _o6626
      end
    end
    return nil
  end
  function _o6569.GetShopPage(_o6627, _o6628)
    local _o6629 = _o6627 and _o6627:FindFirstChild("Holder")
    local _o6630 = _o6629 and _o6629:FindFirstChild("Pages")
    local _o6631 = _o6630 and _o6630:FindFirstChild(_o6628)
    if not _o6631 then
      return nil
    end
    return _o6631:FindFirstChild("List") or _o6631
  end
  function _o6569.GetShopCardName(_o6632)
    local _o6633 = _o6632:FindFirstChild("Title", true) or _o6632:FindFirstChild("ItemName", true) or _o6632:FindFirstChild("Name", true)
    if _o6633 and _o6633:IsA("TextLabel") then
      return _o6633.Text
    end
    return _o6632.Name
  end
  function _o6569.UnlockShopCard(_o6634, _o6635)
    _o6634.Visible = false
    local _o6636 = _o6634.Parent
    if not _o6636 or not _o6636:IsA("GuiObject") then
      return nil
    end
    _o6636.LayoutOrder = 0
    if _o6636.Parent and _o6636.Parent.Name == "Unowned" then
      local _o6637 = _o6635:FindFirstChild("Owned", true)
      if _o6637 and _o6637:IsA("GuiObject") then
        _o6636.Parent = _o6637
      end
    end
    return _o6636
  end
  function _o6569.GetShopPageInfo(_o6638, _o6639)
    local _o6640 = _o6638 and _o6638:FindFirstChild("Holder")
    local _o6641 = _o6640 and _o6640:FindFirstChild("Pages")
    local _o6642 = _o6641 and _o6641:FindFirstChild(_o6639)
    return _o6642 and _o6642:FindFirstChild("Info")
  end
  function _o6569.GetLegacyShopInfo(_o6643)
    local _o6644 = _o6643 and _o6643:FindFirstChild("Holder")
    return _o6644 and _o6644:FindFirstChild("InfoBG")
  end
  function _o6569.GetShopEquipButton(_o6645, _o6646)
    local _o6647 = _o6569.GetShopPageInfo(_o6645, _o6646)
    local _o6648 = _o6647 and _o6647:FindFirstChild("Equip")
    if _o6648 and _o6648:IsA("GuiButton") then
      return _o6648
    end
    local _o6649 = _o6569.GetLegacyShopInfo(_o6645)
    if not _o6649 then
      return nil
    end
    _o6648 = _o6649:FindFirstChild("BuyButton") or _o6649:FindFirstChild("EquipButton")
    if _o6648 then
      return _o6648
    end
    for _o6650, _o6651 in pairs(_o6649:GetChildren()) do
      if (_o6651:IsA("TextButton") or _o6651:IsA("ImageButton")) and not _o6651.Name:lower():find("close", 1, true) then
        return _o6651
      end
    end
    return nil
  end
  function _o6569.GetShopItemName(_o6652, _o6653, _o6654)
    local _o6655 = _o6569.GetShopPageInfo(_o6652, _o6653)
    local _o6656 = _o6655 and _o6655:FindFirstChild("Title")
    if _o6656 and _o6656:IsA("TextLabel") and _o6656.Text ~= "" and _o6656.Text ~= "Name" then
      return _o6656.Text
    end
    local _o6657 = _o6569.GetLegacyShopInfo(_o6652)
    local _o6658 = _o6657 and _o6657:FindFirstChild("Namer")
    if _o6658 and _o6658:IsA("TextLabel") and _o6658.Text ~= "" and _o6658.Text ~= "Title" then
      return _o6658.Text
    end
    return _o6654 or ""
  end
  function _o6569.SetShopButtonText(_o6659, _o6660)
    if not _o6659 then
      return
    end
    local _o6661 = _o6659:FindFirstChild("PriceTag")
    local _o6662 = _o6661 and _o6661:FindFirstChild("TextLabel")
    if _o6662 and _o6662:IsA("TextLabel") then
      _o6662.Text = _o6660
      local _o6663 = _o6661:FindFirstChild("Price")
      if _o6663 and _o6663:IsA("GuiObject") then
        _o6663.Visible = false
      end
      return
    end
    for _o6664, _o6665 in pairs(_o6659:GetDescendants()) do
      if _o6665:IsA("TextLabel") or _o6665:IsA("TextButton") or _o6665:IsA("TextBox") then
        _o6665.Text = _o6660
      end
    end
    if _o6659:IsA("TextButton") then
      _o6659.Text = _o6660
    end
  end
  function _o6569.IsSwordName(_o6666)
    local _o6667, _o6668 = pcall(function()
      return BladeLibrary.GetSwordsModule():GetSword(_o6666) ~= nil
    end)
    return _o6667 and _o6668
  end
  function _o6569.GetSlashName(_o6669)
    if not _o6669 or _o6669 == "" then
      return "SlashEffect"
    end
    local _o6670, _o6671 = pcall(function()
      return BladeLibrary.GetSwordsModule():GetSword(_o6669)
    end)
    return _o6670 and _o6671 and _o6671.SlashName or "SlashEffect"
  end
  function _o6569.IsSwordInstanceName(_o6672)
    local _o6673, _o6674 = pcall(function()
      return Services.ReplicatedStorage.Shared.ReplicatedInstances.Swords:FindFirstChild(_o6672) ~= nil
    end)
    return _o6673 and _o6674
  end
  function _o6569.ArgumentsMentionLocalPlayer(_o6675)
    local _o6676 = Utility:GetPlayer()
    local _o6677 = _o6676.Character
    for _o6678, _o6679 in pairs(_o6675) do
      if tostring(_o6679) == _o6676.Name then
        return true
      end
      if typeof(_o6679) == "Instance" and (_o6679 == _o6676 or _o6679 == _o6677) then
        return true
      end
    end
    return false
  end
  function _o6569.RewriteSwordArguments(_o6680, _o6681)
    if not _o6681 or _o6681 == "" then
      return _o6680
    end
    local _o6682, _o6683, _o6684, _o6685 = _o6569.GetSlashName(_o6681), Utility:GetPlayer():GetAttribute("CurrentlyEquippedSword"), false, false
    for _o6686, _o6687 in ipairs(_o6680) do
      if typeof(_o6687) == "string" then
        if not _o6684 and (_o6687:match("Slash") or _o6687 == "Default" or _o6687:match("Effect")) then
          _o6680[_o6686] = _o6682
          _o6684 = true
        elseif not _o6685 and (_o6569.IsSwordInstanceName(_o6687) or _o6687 == _o6683) then
          _o6680[_o6686] = _o6681
          _o6685 = true
        end
      end
    end
    if not _o6684 and typeof(_o6680[1]) == "string" then
      _o6680[1] = _o6682
    end
    if not _o6685 and typeof(_o6680[3]) == "string" then
      _o6680[3] = _o6681
    end
    return _o6680
  end
  function _o6569.GetExplosionInstances()
    local _o6688 = Services.ReplicatedStorage:FindFirstChild("Shared")
    local _o6689 = _o6688 and _o6688:FindFirstChild("ReplicatedInstances")
    return _o6689 and _o6689:FindFirstChild("Explosions")
  end
  function _o6569.GetExplosionDataFolder()
    local _o6690 = Services.ReplicatedStorage:FindFirstChild("Misc")
    return _o6690 and _o6690:FindFirstChild("DataExplosions")
  end
  function _o6569.GetExplosionEffectsFolder()
    return Services.ReplicatedStorage:FindFirstChild("ExplosionEffects")
  end
  function _o6569.GetExplosionModule()
    if _o6569.Cache.ExplosionModule ~= nil then
      return _o6569.Cache.ExplosionModule
    end
    local _o6691 = _o6569.GetExplosionInstances()
    if _o6691 and _o6691:IsA("ModuleScript") then
      local _o6692, _o6693 = pcall(require, _o6691)
      _o6569.Cache.ExplosionModule = _o6692 and _o6693 or false
    else
      _o6569.Cache.ExplosionModule = false
    end
    return _o6569.Cache.ExplosionModule
  end
  function _o6569.FindExplosionDataConfig(_o6694)
    if typeof(_o6694) ~= "string" or _o6694 == "" then
      return nil
    end
    local _o6695 = _o6569.GetExplosionDataFolder()
    if not _o6695 then
      return nil
    end
    local _o6696 = _o6695:FindFirstChild(_o6694, true)
    if _o6696 then
      return _o6696
    end
    local _o6697 = _o6569.NormalizeName(_o6694)
    for _o6698, _o6699 in pairs(_o6695:GetDescendants()) do
      if _o6569.NormalizeName(_o6699.Name) == _o6697 then
        return _o6699
      end
      for _o6700, _o6701 in pairs(_o6699:GetAttributes()) do
        if typeof(_o6701) == "string" and _o6569.NormalizeName(_o6701) == _o6697 then
          return _o6699
        end
      end
    end
    return nil
  end
  function _o6569.GetExplosionAliases(_o6702)
    local _o6703, _o6704 = {}, {}
    local function _o6705(_o6706)
      if typeof(_o6706) ~= "string" or _o6706 == "" then
        return
      end
      local _o6707 = _o6569.NormalizeName(_o6706)
      if _o6707 == "" or _o6704[_o6707] then
        return
      end
      _o6704[_o6707] = true
      table.insert(_o6703, _o6706)
    end
    _o6705(_o6702)
    local _o6708 = _o6569.FindExplosionDataConfig(_o6702)
    if _o6708 then
      _o6705(_o6708.Name)
      local _o6709 = _o6569.GetAttributeFromNames(_o6708, {"Title", "TitleText", "DisplayName", "ExplosionName", "EffectName", "FXName", "VFXName", "ItemName"})
      _o6705(_o6709)
      local _o6710 = 0
      for _o6711, _o6712 in pairs(_o6708:GetDescendants()) do
        if _o6712:IsA("StringValue") then
          _o6705(_o6712.Value)
          _o6710 = _o6710 + 1
          if _o6710 >= 20 then
            break
          end
        end
      end
    end
    return _o6703
  end
  function _o6569.IsPlayableExplosionTemplate(_o6713)
    if typeof(_o6713) ~= "Instance" then
      return false
    end
    if _o6713:IsA("Configuration") or _o6713:IsA("ModuleScript") or _o6713:IsA("Script") or _o6713:IsA("LocalScript") or _o6713:IsA("BindableFunction") or _o6713:IsA("BindableEvent") or _o6713:IsA("ObjectValue") then
      return false
    end
    return _o6713:IsA("Folder") or _o6713:IsA("Model") or _o6713:IsA("BasePart") or _o6713:IsA("Attachment") or _o6713:IsA("Accessory") or _o6713:IsA("Tool") or _o6713:FindFirstChildWhichIsA("BasePart", true) ~= nil or _o6713:FindFirstChildWhichIsA("ParticleEmitter", true) ~= nil or _o6713:FindFirstChildWhichIsA("Beam", true) ~= nil or _o6713:FindFirstChildWhichIsA("Trail", true) ~= nil
  end
  function _o6569.FirstPlayableExplosionValue(_o6714, _o6715, _o6716)
    if _o6714 == nil or _o6715 > 4 then
      return nil
    end
    if typeof(_o6714) == "Instance" then
      return _o6569.IsPlayableExplosionTemplate(_o6714) and _o6714 or nil
    end
    if typeof(_o6714) ~= "table" then
      return nil
    end
    _o6716 = _o6716 or {}
    if _o6716[_o6714] then
      return nil
    end
    _o6716[_o6714] = true
    for _o6717, _o6718 in pairs({"VFX", "Effect", "Effects", "Instance", "Model", "Folder", "Explosion", "Object", "Template"}) do
      local _o6719 = _o6569.FirstPlayableExplosionValue(_o6714[_o6718], _o6715 + 1, _o6716)
      if _o6719 then
        return _o6719
      end
    end
    for _o6720, _o6721 in pairs(_o6714) do
      local _o6722 = _o6569.FirstPlayableExplosionValue(_o6721, _o6715 + 1, _o6716)
      if _o6722 then
        return _o6722
      end
    end
    return nil
  end
  function _o6569.GetReplicatedExplosionTemplate(_o6723)
    local _o6724 = _o6569.GetExplosionInstances()
    if not _o6724 then
      return nil
    end
    local _o6725 = _o6569.GetExplosionAliases(_o6723)
    for _o6726, _o6727 in pairs(_o6725) do
      local _o6728 = _o6724:FindFirstChild(_o6727, true)
      if _o6569.IsPlayableExplosionTemplate(_o6728) then
        return _o6728
      end
    end
    local _o6729 = _o6724:FindFirstChild("GetInstance")
    if _o6729 and _o6729:IsA("BindableFunction") then
      for _o6730, _o6731 in pairs(_o6725) do
        local _o6732, _o6733 = pcall(function()
          return _o6729:Invoke(_o6731)
        end)
        local _o6734 = _o6732 and _o6569.FirstPlayableExplosionValue(_o6733, 0, {}) or nil
        if _o6734 then
          return _o6734
        end
      end
    end
    local _o6735 = _o6569.GetExplosionModule()
    if typeof(_o6735) == "table" then
      for _o6736, _o6737 in pairs(_o6725) do
        local _o6738 = _o6569.FirstPlayableExplosionValue(_o6735[_o6737] or _o6735[_o6569.NormalizeName(_o6737)], 0, {})
        if _o6738 then
          return _o6738
        end
        for _o6739, _o6740 in pairs({"GetInstance", "GetExplosion", "GetExplosionVFX", "GetEffect", "Get"}) do
          local _o6741 = _o6735[_o6740]
          if typeof(_o6741) == "function" then
            for _o6742, _o6743 in pairs({true, false}) do
              local _o6744, _o6745 = pcall(function()
                if _o6743 then
                  return _o6741(_o6735, _o6737)
                end
                return _o6741(_o6737)
              end)
              local _o6746 = _o6744 and _o6569.FirstPlayableExplosionValue(_o6745, 0, {}) or nil
              if _o6746 then
                return _o6746
              end
            end
          end
        end
      end
    end
    return nil
  end
  function _o6569.ResolveExplosionTemplate(_o6747)
    if typeof(_o6747) ~= "string" or _o6747 == "" then
      return nil
    end
    local _o6748 = _o6569.GetReplicatedExplosionTemplate(_o6747)
    if _o6748 then
      return _o6748
    end
    local _o6749 = _o6569.GetExplosionEffectsFolder()
    if not _o6749 then
      return nil
    end
    local _o6750 = _o6569.GetExplosionAliases(_o6747)
    for _o6751, _o6752 in pairs(_o6750) do
      local _o6753 = _o6749:FindFirstChild(_o6752, true)
      if _o6753 and _o6569.IsPlayableExplosionTemplate(_o6753) then
        return _o6753
      end
    end
    for _o6754, _o6755 in pairs(_o6750) do
      local _o6756 = _o6569.NormalizeName(_o6755)
      for _o6757, _o6758 in pairs(_o6749:GetDescendants()) do
        if _o6569.IsPlayableExplosionTemplate(_o6758) and _o6569.NormalizeName(_o6758.Name) == _o6756 then
          return _o6758
        end
      end
    end
    local _o6759, _o6760 = 0
    for _o6761, _o6762 in pairs(_o6749:GetDescendants()) do
      if _o6569.IsPlayableExplosionTemplate(_o6762) then
        local _o6763, _o6764 = _o6569.NormalizeName(_o6762.Name), 0
        for _o6765, _o6766 in pairs(_o6750) do
          local _o6767 = _o6569.NormalizeName(_o6766)
          if _o6767:find(_o6763, 1, true) or _o6763:find(_o6767, 1, true) then
            _o6764 = math.max(_o6764, math.min(#_o6763, #_o6767))
          else
            for _o6768 in tostring(_o6766):gmatch("[%w]+") do
              local _o6769 = _o6569.NormalizeName(_o6768)
              if #_o6769 >= 4 and _o6763:find(_o6769, 1, true) then
                _o6764 = _o6764 + #_o6769
              end
            end
          end
        end
        if _o6764 > _o6759 then
          _o6760, _o6759 = _o6762, _o6764
        end
      end
    end
    if _o6760 then
      return _o6760
    end
    return _o6749:FindFirstChild("Explosion", true) or _o6749:FindFirstChild("Normal", true) or _o6749:FindFirstChildWhichIsA("Folder", true) or _o6749:FindFirstChildWhichIsA("Model", true) or _o6749:FindFirstChildWhichIsA("BasePart", true)
  end
  function _o6569.ResolveExplosionName(_o6770)
    if typeof(_o6770) ~= "string" or _o6770 == "" then
      return ""
    end
    local _o6771 = _o6569.FindExplosionDataConfig(_o6770)
    return _o6771 and _o6771.Name or _o6770
  end
  function _o6569.ParseVector3Attribute(_o6772)
    if typeof(_o6772) == "Vector3" then
      return _o6772
    end
    if typeof(_o6772) ~= "string" then
      return nil
    end
    local _o6773 = {}
    for _o6774 in _o6772:gmatch("[-+]?%d+%.?%d*") do
      table.insert(_o6773, tonumber(_o6774))
      if #_o6773 >= 3 then
        break
      end
    end
    if #_o6773 >= 3 then
      return Vector3.new(_o6773[1], _o6773[2], _o6773[3])
    end
    return nil
  end
  function _o6569.GetNumberAttribute(_o6775, _o6776)
    for _o6777, _o6778 in pairs(_o6776) do
      local _o6779 = tonumber(_o6775:GetAttribute(_o6778))
      if _o6779 then
        return _o6779
      end
    end
    return nil
  end
  function _o6569.DelayedTween(_o6780, _o6781, _o6782, _o6783)
    if not next(_o6783) then
      return
    end
    task.delay(_o6781 or 0, function()
      if _o6780 and _o6780.Parent then
        pcall(function()
          Services.TweenService:Create(_o6780, TweenInfo.new(math.max(_o6782 or 0.050000000000000003, 0.050000000000000003), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), _o6783):Play()
        end)
      end
    end)
  end
  function _o6569.ActivateExplosionObject(_o6784)
    local _o6785 = {_o6784}
    for _o6786, _o6787 in pairs(_o6784:GetDescendants()) do
      table.insert(_o6785, _o6787)
    end
    for _o6788, _o6789 in pairs(_o6785) do
      local _o6790, _o6791 = tonumber(_o6789:GetAttribute("EmitDelay")) or tonumber(_o6789:GetAttribute("Delay")) or 0, tonumber(_o6789:GetAttribute("Duration")) or tonumber(_o6789:GetAttribute("Time")) or 0.34999999999999998
      if _o6789:IsA("BasePart") then
        _o6789.Anchored = true
        _o6789.CanCollide = false
        _o6789.CanTouch = false
        _o6789.CanQuery = false
        local _o6792, _o6793, _o6794 = {}, _o6569.ParseVector3Attribute(_o6789:GetAttribute("Size_Target")) or _o6569.ParseVector3Attribute(_o6789:GetAttribute("Size")), tonumber(_o6789:GetAttribute("Transparency_Target")) or tonumber(_o6789:GetAttribute("Transparency"))
        if _o6793 then
          _o6792.Size = _o6793
        end
        if _o6794 then
          _o6792.Transparency = _o6794
        end
        _o6569.DelayedTween(_o6789, _o6790, _o6569.GetNumberAttribute(_o6789, {"Size_Time", "Transparency_Time", "Time", "Duration"}), _o6792)
      elseif _o6789:IsA("ParticleEmitter") then
        local _o6795, _o6796, _o6797 = tonumber(_o6789:GetAttribute("EmitCount")) or tonumber(_o6789:GetAttribute("ParticleCount")) or tonumber(_o6789:GetAttribute("Count")), tonumber(_o6789:GetAttribute("EmitDuration")) or tonumber(_o6789:GetAttribute("DisableIn")), tonumber(_o6789:GetAttribute("Rate_Target"))
        task.delay(_o6790, function()
          if not _o6789 or not _o6789.Parent then
            return
          end
          if _o6795 and _o6795 > 0 then
            pcall(function()
              _o6789:Emit(_o6795)
            end)
          else
            pcall(function()
              _o6789.Enabled = true
            end)
            if _o6796 and _o6796 > 0 then
              task.delay(_o6796, function()
                if _o6789 and _o6789.Parent then
                  _o6789.Enabled = false
                end
              end)
            end
          end
          if _o6797 then
            _o6569.DelayedTween(_o6789, 0, _o6791, {Rate = _o6797})
          end
        end)
      elseif _o6789:IsA("Beam") then
        task.delay(_o6790, function()
          if _o6789 and _o6789.Parent then
            _o6789.Enabled = true
          end
        end)
        local _o6798, _o6799, _o6800 = {}, tonumber(_o6789:GetAttribute("Width0")), tonumber(_o6789:GetAttribute("Width1"))
        if _o6799 then
          _o6798.Width0 = _o6799
        end
        if _o6800 then
          _o6798.Width1 = _o6800
        end
        _o6569.DelayedTween(_o6789, _o6790, _o6791, _o6798)
      elseif _o6789:IsA("Trail") then
        task.delay(_o6790, function()
          if _o6789 and _o6789.Parent then
            _o6789.Enabled = true
          end
        end)
        local _o6801 = tonumber(_o6789:GetAttribute("Lifetime"))
        if _o6801 then
          _o6789.Lifetime = _o6801
        end
      elseif _o6789:IsA("Light") then
        task.delay(_o6790, function()
          if _o6789 and _o6789.Parent then
            _o6789.Enabled = true
          end
        end)
        local _o6802, _o6803, _o6804 = {}, tonumber(_o6789:GetAttribute("Range_Target")), tonumber(_o6789:GetAttribute("Brightness_Target"))
        if _o6803 then
          _o6802.Range = _o6803
        end
        if _o6804 then
          _o6802.Brightness = _o6804
        end
        _o6569.DelayedTween(_o6789, _o6569.GetNumberAttribute(_o6789, {"DelayTime", "Delay"}) or _o6790, _o6569.GetNumberAttribute(_o6789, {"Range_Time", "Brightness_Time", "Time", "Duration"}), _o6802)
      elseif _o6789:IsA("Sound") then
        task.delay(tonumber(_o6789:GetAttribute("Delay")) or _o6790, function()
          if not _o6789 or not _o6789.Parent then
            return
          end
          pcall(function()
            _o6789:Play()
          end)
          local _o6805 = tonumber(_o6789:GetAttribute("Volume_Target"))
          if _o6805 then
            _o6569.DelayedTween(_o6789, 0, _o6791, {Volume = _o6805})
          end
        end)
      end
    end
  end
  function _o6569.PlaySyntheticExplosion(_o6806)
    local _o6807 = Instance.new("Folder")
    _o6807.Name = "NonomyExplosion_Fallback"
    _o6807.Parent = Services.Workspace:FindFirstChild("Runtime") or Services.Workspace
    local _o6808 = Instance.new("Part")
    _o6808.Name = "Burst"
    _o6808.Anchored = true
    _o6808.CanCollide = false
    _o6808.CanTouch = false
    _o6808.CanQuery = false
    _o6808.Material = Enum.Material.Neon
    _o6808.Shape = Enum.PartType.Ball
    _o6808.Size = Vector3.new(1, 1, 1)
    _o6808.Color = Color3.fromRGB(120, 180, 255)
    _o6808.Transparency = 1
    _o6808.CFrame = CFrame.new(_o6806 or Vector3.zero)
    _o6808.Parent = _o6807
    local _o6809 = Instance.new("Attachment")
    _o6809.Parent = _o6808
    local _o6810 = Instance.new("ParticleEmitter")
    _o6810.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    _o6810.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(90, 130, 255))
    _o6810.LightEmission = 1
    _o6810.Lifetime = NumberRange.new(0.34999999999999998, 0.90000000000000002)
    _o6810.Speed = NumberRange.new(28, 58)
    _o6810.SpreadAngle = Vector2.new(180, 180)
    _o6810.Drag = 4
    _o6810.Rate = 0
    _o6810.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.80000000000000004), NumberSequenceKeypoint.new(1, 0)})
    _o6810.Parent = _o6809
    _o6810:Emit(90)
    local _o6811 = Instance.new("PointLight")
    _o6811.Color = _o6808.Color
    _o6811.Brightness = 5
    _o6811.Range = 18
    _o6811.Parent = _o6808
    Services.TweenService:Create(_o6808, TweenInfo.new(0.34999999999999998, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = Vector3.new(9, 9, 9), Transparency = 1}):Play()
    Services.TweenService:Create(_o6811, TweenInfo.new(0.45000000000000001), {Brightness = 0, Range = 0}):Play()
    Services.Debris:AddItem(_o6807, 2)
    return true
  end
  function _o6569.PlayLocalExplosion(_o6812, _o6813)
    local _o6814 = _o6569.ResolveExplosionName(_o6813)
    if _o6814 == "" then
      return false
    end
    local _o6815 = _o6569.ResolveExplosionTemplate(_o6814)
    if not _o6815 then
      return _o6569.PlaySyntheticExplosion(_o6812)
    end
    local _o6816 = _o6815:Clone()
    _o6816.Name = "NonomyExplosion_" .. _o6814
    local _o6817, _o6818 = Services.Workspace:FindFirstChild("Runtime") or Services.Workspace, CFrame.new(_o6812 or Vector3.zero)
    if _o6816:IsA("Attachment") then
      local _o6819 = Instance.new("Folder")
      _o6819.Name = "NonomyExplosion_" .. _o6814
      _o6819.Parent = _o6817
      local _o6820 = Instance.new("Part")
      _o6820.Name = "NonomyExplosionAnchor"
      _o6820.Anchored = true
      _o6820.CanCollide = false
      _o6820.CanTouch = false
      _o6820.CanQuery = false
      _o6820.Transparency = 1
      _o6820.Size = Vector3.new(1, 1, 1)
      _o6820.CFrame = _o6818
      _o6820.Parent = _o6819
      _o6816.Parent = _o6820
      _o6816 = _o6819
    else
      _o6816.Parent = _o6817
    end
    if _o6816:IsA("Model") then
      pcall(function()
        _o6816:PivotTo(_o6818)
      end)
    elseif _o6816:IsA("BasePart") then
      _o6816.CFrame = _o6818
    elseif _o6816:IsA("Accessory") or _o6816:IsA("Tool") then
      local _o6821 = _o6816:FindFirstChild("Handle") or _o6816:FindFirstChildWhichIsA("BasePart", true)
      if _o6821 then
        local _o6822 = _o6818.Position - _o6821.Position
        for _o6823, _o6824 in pairs(_o6816:GetDescendants()) do
          if _o6824:IsA("BasePart") then
            _o6824.CFrame = _o6824.CFrame + _o6822
          end
        end
      end
    elseif _o6816:IsA("Folder") then
      local _o6825 = _o6816:FindFirstChildWhichIsA("BasePart", true)
      if _o6825 then
        local _o6826 = _o6818.Position - _o6825.Position
        for _o6827, _o6828 in pairs(_o6816:GetDescendants()) do
          if _o6828:IsA("BasePart") then
            _o6828.CFrame = _o6828.CFrame + _o6826
          end
        end
      else
        local _o6829 = Instance.new("Part")
        _o6829.Name = "NonomyExplosionAnchor"
        _o6829.Anchored = true
        _o6829.CanCollide = false
        _o6829.CanTouch = false
        _o6829.CanQuery = false
        _o6829.Transparency = 1
        _o6829.Size = Vector3.new(1, 1, 1)
        _o6829.CFrame = _o6818
        _o6829.Parent = _o6816
        for _o6830, _o6831 in pairs(_o6816:GetDescendants()) do
          if _o6831:IsA("Attachment") and not _o6831.Parent:IsA("BasePart") then
            _o6831.Parent = _o6829
          end
        end
      end
    end
    _o6569.ActivateExplosionObject(_o6816)
    Services.Debris:AddItem(_o6816, 8)
    return true
  end
  function _o6569.IsNonomyExplosionObject(_o6832)
    local _o6833 = _o6832
    while _o6833 and _o6833 ~= Services.Workspace do
      if typeof(_o6833.Name) == "string" and _o6833.Name:find("NonomyExplosion", 1, true) then
        return true
      end
      _o6833 = _o6833.Parent
    end
    return false
  end
  function _o6569.HideNativeExplosionVisual(_o6834)
    if not _o6834 or _o6569.IsNonomyExplosionObject(_o6834) then
      return
    end
    local _o6835 = {_o6834}
    for _o6836, _o6837 in pairs(_o6834:GetDescendants()) do
      table.insert(_o6835, _o6837)
    end
    for _o6838, _o6839 in pairs(_o6835) do
      pcall(function()
        if _o6839:IsA("BasePart") then
          _o6839.Transparency = 1
          _o6839.LocalTransparencyModifier = 1
          _o6839.CanCollide = false
          _o6839.CanTouch = false
          _o6839.CanQuery = false
        elseif _o6839:IsA("ParticleEmitter") then
          _o6839.Enabled = false
          _o6839.Rate = 0
          _o6839:Clear()
        elseif _o6839:IsA("Beam") or _o6839:IsA("Trail") then
          _o6839.Enabled = false
        elseif _o6839:IsA("Light") then
          _o6839.Enabled = false
          _o6839.Brightness = 0
          _o6839.Range = 0
        elseif _o6839:IsA("Sound") then
          _o6839.Volume = 0
          _o6839:Stop()
        end
      end)
    end
  end
  function _o6569.ShouldHideNativeExplosionObject(_o6840)
    if _o6569.State.KillWindowUntil <= os.clock() then
      return false
    end
    if _o6569.IsNonomyExplosionObject(_o6840) then
      return false
    end
    local _o6841 = _o6569.NormalizeName(_o6840 and _o6840.Name or "")
    if _o6841:find("explosion", 1, true) or _o6841:find("explode", 1, true) or _o6841:find("effect", 1, true) or _o6841:find("vfx", 1, true) or _o6841:find("burst", 1, true) or _o6841:find("kill", 1, true) then
      return true
    end
    local _o6842 = _o6840 and _o6840.Parent
    local _o6843 = _o6569.NormalizeName(_o6842 and _o6842.Name or "")
    return _o6843 == "runtime" and (_o6840:IsA("Folder") or _o6840:IsA("Model") or _o6840:IsA("BasePart") or _o6840:IsA("Attachment"))
  end
  function _o6569.ValueMentionsLocalPlayer(_o6844, _o6845)
    if _o6845 > 4 or _o6844 == nil then
      return false
    end
    local _o6846 = Utility:GetPlayer()
    local _o6847 = _o6846.Character
    if _o6844 == _o6846 or _o6844 == _o6847 or _o6844 == _o6846.Name then
      return true
    end
    if typeof(_o6844) == "Instance" then
      if _o6844:IsA("Player") then
        return _o6844 == _o6846 or _o6844.Name == _o6846.Name or _o6844.DisplayName == _o6846.DisplayName
      end
      return _o6847 and _o6844:IsDescendantOf(_o6847) or false
    elseif typeof(_o6844) == "string" then
      return _o6844 == _o6846.Name or _o6844 == _o6846.DisplayName
    elseif typeof(_o6844) == "table" then
      for _o6848, _o6849 in pairs(_o6844) do
        if _o6569.ValueMentionsLocalPlayer(_o6849, _o6845 + 1) then
          return true
        end
      end
    end
    return false
  end
  function _o6569.TableIndicatesLocalKill(_o6850, _o6851)
    if typeof(_o6850) ~= "table" or _o6851 > 4 then
      return false
    end
    for _o6852, _o6853 in pairs(_o6850) do
      local _o6854 = tostring(_o6852):lower()
      local _o6855, _o6856 = _o6854:find("killer", 1, true) or _o6854:find("attacker", 1, true) or _o6854:find("creator", 1, true) or _o6854:find("source", 1, true) or _o6854:find("from", 1, true) or _o6854:find("dealer", 1, true) or _o6854:find("owner", 1, true), _o6854:find("victim", 1, true) or _o6854:find("dead", 1, true) or _o6854:find("killed", 1, true) or _o6854:find("target", 1, true)
      if _o6855 and _o6569.ValueMentionsLocalPlayer(_o6853, 0) then
        return true
      end
      if _o6856 and _o6569.ValueMentionsLocalPlayer(_o6853, 0) then
        return false
      end
    end
    for _o6857, _o6858 in pairs(_o6850) do
      if _o6569.TableIndicatesLocalKill(_o6858, _o6851 + 1) then
        return true
      end
    end
    return false
  end
  function _o6569.TableIndicatesLocalDeath(_o6859, _o6860)
    if typeof(_o6859) ~= "table" or _o6860 > 4 then
      return false
    end
    for _o6861, _o6862 in pairs(_o6859) do
      local _o6863 = tostring(_o6861):lower()
      local _o6864 = _o6863:find("victim", 1, true) or _o6863:find("dead", 1, true) or _o6863:find("killed", 1, true) or _o6863:find("target", 1, true)
      if _o6864 and _o6569.ValueMentionsLocalPlayer(_o6862, 0) then
        return true
      end
    end
    for _o6865, _o6866 in pairs(_o6859) do
      if _o6569.TableIndicatesLocalDeath(_o6866, _o6860 + 1) then
        return true
      end
    end
    return false
  end
  function _o6569.ArgumentsIndicateLocalDeath(_o6867)
    for _o6868, _o6869 in pairs(_o6867) do
      if _o6569.TableIndicatesLocalDeath(_o6869, 0) then
        return true
      end
    end
    return false
  end
  function _o6569.ArgumentsIndicateLocalKill(_o6870, _o6871)
    for _o6872, _o6873 in pairs(_o6870) do
      if _o6569.TableIndicatesLocalKill(_o6873, 0) then
        return true
      end
    end
    local _o6874, _o6875, _o6876 = _o6870[1], _o6870[2], _o6870[3]
    if _o6569.ValueMentionsLocalPlayer(_o6875, 0) and not _o6569.ValueMentionsLocalPlayer(_o6874, 0) then
      return true
    end
    if _o6569.ValueMentionsLocalPlayer(_o6876, 0) and not _o6569.ValueMentionsLocalPlayer(_o6874, 0) then
      return true
    end
    if _o6569.ValueMentionsLocalPlayer(_o6874, 0) and not _o6569.ValueMentionsLocalPlayer(_o6875, 0) then
      return true
    end
    local _o6877 = tostring(_o6871 or ""):lower()
    local _o6878 = _o6877:find("kill", 1, true) or _o6877:find("death", 1, true) or _o6877:find("dead", 1, true)
    return _o6878 and _o6569.ArgumentsMentionLocalPlayer(_o6870) and not _o6569.ArgumentsIndicateLocalDeath(_o6870)
  end
  function _o6569.IsLocalExplosionPosition(_o6879)
    if typeof(_o6879) ~= "Vector3" then
      return false
    end
    local _o6880 = Utility:GetPlayer().Character
    local _o6881 = _o6880 and (_o6880:FindFirstChild("HumanoidRootPart") or _o6880.PrimaryPart)
    return _o6881 and (_o6879 - _o6881.Position).Magnitude <= 4 or false
  end
  function _o6569.GetPositionFromExplosionValue(_o6882, _o6883)
    if _o6883 > 3 or _o6882 == nil then
      return nil
    end
    if typeof(_o6882) == "Vector3" then
      return _o6882
    end
    if typeof(_o6882) == "CFrame" then
      return _o6882.Position
    end
    if typeof(_o6882) == "Instance" then
      local _o6884 = Utility:GetPlayer()
      local _o6885 = _o6884.Character
      if _o6882 == _o6884 or _o6882 == _o6885 then
        return nil
      end
      if _o6885 and _o6882:IsDescendantOf(_o6885) then
        return nil
      end
      if _o6882:IsA("BasePart") then
        return _o6882.Position
      end
      if _o6882:IsA("Player") then
        local _o6886 = _o6882.Character
        local _o6887 = _o6886 and (_o6886:FindFirstChild("HumanoidRootPart") or _o6886.PrimaryPart)
        return _o6887 and _o6887.Position or nil
      end
      if _o6882:IsA("Model") then
        local _o6888 = _o6882:FindFirstChild("HumanoidRootPart") or _o6882.PrimaryPart
        if _o6888 then
          return _o6888.Position
        end
        local _o6889, _o6890 = pcall(function()
          return _o6882:GetPivot()
        end)
        if _o6889 and _o6890 then
          return _o6890.Position
        end
      end
    elseif typeof(_o6882) == "table" then
      for _o6891, _o6892 in pairs(_o6882) do
        local _o6893 = _o6569.GetPositionFromExplosionValue(_o6892, _o6883 + 1)
        if _o6893 then
          return _o6893
        end
      end
    end
    return nil
  end
  function _o6569.GetExplosionPositionFromArguments(_o6894)
    for _o6895, _o6896 in pairs(_o6894) do
      local _o6897 = _o6569.GetPositionFromExplosionValue(_o6896, 0)
      if _o6897 and not _o6569.IsLocalExplosionPosition(_o6897) then
        return _o6897
      end
    end
    return nil
  end
  function _o6569.IsPlayerString(_o6898)
    if typeof(_o6898) ~= "string" then
      return false
    end
    for _o6899, _o6900 in pairs(Services.Players:GetPlayers()) do
      if _o6898 == _o6900.Name or _o6898 == _o6900.DisplayName then
        return true
      end
    end
    return false
  end
  function _o6569.IsKnownExplosionName(_o6901)
    if typeof(_o6901) ~= "string" or _o6901 == "" then
      return false
    end
    local _o6902 = _o6569.GetExplosionInstances()
    if _o6902 then
      local _o6903 = _o6902:FindFirstChild("GetInstance")
      if _o6903 and _o6903:IsA("BindableFunction") then
        local _o6904, _o6905 = pcall(function()
          return _o6903:Invoke(_o6901)
        end)
        if _o6904 and _o6905 then
          return true
        end
      end
      if _o6902:FindFirstChild(_o6901, true) then
        return true
      end
    end
    if _o6569.FindExplosionDataConfig(_o6901) then
      return true
    end
    local _o6906 = _o6569.GetExplosionModule()
    if typeof(_o6906) == "table" then
      if _o6906[_o6901] ~= nil then
        return true
      end
      for _o6907, _o6908 in pairs({"GetExplosion", "GetInstance", "Get"}) do
        if typeof(_o6906[_o6908]) == "function" then
          local _o6909, _o6910 = pcall(function()
            return _o6906[_o6908](_o6906, _o6901)
          end)
          if _o6909 and _o6910 then
            return true
          end
        end
      end
    end
    return false
  end
  function _o6569.PatchExplosionTable(_o6911, _o6912, _o6913)
    if typeof(_o6911) ~= "table" or _o6913 > 2 then
      return false
    end
    local _o6914 = false
    for _o6915, _o6916 in pairs(_o6911) do
      local _o6917 = tostring(_o6915):lower()
      if typeof(_o6916) == "string" then
        local _o6918 = _o6917:find("explosion", 1, true) or _o6917:find("effect", 1, true) or _o6917:find("fx", 1, true)
        if _o6918 or _o6569.IsKnownExplosionName(_o6916) then
          _o6911[_o6915] = _o6912
          _o6914 = true
        end
      elseif typeof(_o6916) == "table" then
        _o6914 = _o6569.PatchExplosionTable(_o6916, _o6912, _o6913 + 1) or _o6914
      end
    end
    return _o6914
  end
  function _o6569.PatchExplosionArguments(_o6919, _o6920, _o6921, _o6922)
    local _o6923 = _o6569.ResolveExplosionName(_o6921)
    if _o6923 == "" or not _o6922 then
      return _o6920
    end
    local _o6924 = tostring(_o6919):lower()
    local _o6925, _o6926, _o6927 = _o6924:find("explosion", 1, true) ~= nil, _o6569.ArgumentsMentionLocalPlayer(_o6920), false
    for _o6928, _o6929 in ipairs(_o6920) do
      if typeof(_o6929) == "string" and not _o6569.IsPlayerString(_o6929) then
        local _o6930 = _o6929:lower()
        local _o6931 = _o6569.IsKnownExplosionName(_o6929) or _o6925 or _o6926 and (_o6930:find("explosion", 1, true) or _o6930:find("effect", 1, true) or _o6930:find("fx", 1, true))
        if _o6931 then
          _o6920[_o6928] = _o6923
          _o6927 = true
        end
      elseif typeof(_o6929) == "table" then
        _o6927 = _o6569.PatchExplosionTable(_o6929, _o6923, 0) or _o6927
      end
    end
    if _o6925 and not _o6927 then
      for _o6932, _o6933 in ipairs(_o6920) do
        if typeof(_o6933) == "string" and not _o6569.IsPlayerString(_o6933) then
          _o6920[_o6932] = _o6923
          break
        end
      end
    end
    return _o6920
  end
  function _o6569.GetNetFolder()
    local _o6934 = Services.ReplicatedStorage:FindFirstChild("Packages")
    local _o6935 = _o6934 and _o6934:FindFirstChild("_Index")
    local _o6936 = _o6935 and _o6935:FindFirstChild("sleitnick_net@0.1.0")
    return _o6936 and _o6936:FindFirstChild("net")
  end
  function _o6569.FindExplosionEquipRemotes()
    local _o6937, _o6938 = {}, Services.ReplicatedStorage:FindFirstChild("Remotes")
    local _o6939, _o6940 = _o6938 and _o6938:FindFirstChild("Store"), _o6569.GetNetFolder()
    local function _o6941(_o6942)
      if not _o6942 then
        return
      end
      for _o6943, _o6944 in pairs(_o6937) do
        if _o6944 == _o6942 then
          return
        end
      end
      table.insert(_o6937, _o6942)
    end
    if _o6939 then
      for _o6945, _o6946 in pairs({"RequestEquipExplosionFX", "RequestEquipExplosion", "RequestEquipExplosionEffect", "RequestEquipExplosionSkin", "RequestEquipKillEffect", "RequestEquipKillExplosion"}) do
        _o6941(_o6939:FindFirstChild(_o6946))
      end
    end
    if _o6940 then
      _o6941(_o6940:FindFirstChild("RF/RequestEquipExplosion") or _o6940:FindFirstChild("RE/RequestEquipExplosion") or _o6940:FindFirstChild("RF/RequestEquipExplosionFX") or _o6940:FindFirstChild("RE/RequestEquipExplosionFX"))
    end
    if #_o6937 == 0 then
      for _o6947, _o6948 in pairs(Services.ReplicatedStorage:GetDescendants()) do
        if _o6948:IsA("RemoteFunction") or _o6948:IsA("RemoteEvent") then
          local _o6949 = _o6948.Name:lower()
          if _o6949:find("requestequip", 1, true) and _o6949:find("explosion", 1, true) then
            _o6941(_o6948)
          end
        end
      end
    end
    return _o6937
  end
  function _o6569.InvokeExplosionRemote(_o6950, _o6951)
    if not _o6950 or typeof(_o6951) ~= "string" or _o6951 == "" then
      return false
    end
    local _o6952 = false
    for _o6953, _o6954 in pairs({{_o6951}, {"Explosion", _o6951}, {"ExplosionFX", _o6951}, {"KillEffect", _o6951}, {_o6951, "Explosion"}, {_o6951, "ExplosionFX"}}) do
      local _o6955 = pcall(function()
        if _o6950:IsA("RemoteFunction") then
          _o6950:InvokeServer(unpack(_o6954))
        elseif _o6950:IsA("RemoteEvent") then
          _o6950:FireServer(unpack(_o6954))
        end
      end)
      _o6952 = _o6955 or _o6952
    end
    return _o6952
  end
  _o6569.ExplosionAttributes = {"CurrentlyEquippedExplosion", "CurrentlyEquippedExplosionFX", "EquippedExplosion", "EquippedExplosionFX", "SelectedExplosion", "SelectedExplosionFX", "CurrentExplosion", "CurrentExplosionFX", "KillEffect", "EquippedKillEffect"}
  function _o6569.ApplyExplosionAttributes(_o6956)
    local _o6957 = Utility:GetPlayer()
    local _o6958 = _o6957.Character
    for _o6959, _o6960 in pairs(_o6569.ExplosionAttributes) do
      pcall(function()
        _o6957:SetAttribute(_o6960, _o6956)
      end)
      if _o6958 then
        pcall(function()
          _o6958:SetAttribute(_o6960, _o6956)
        end)
      end
    end
  end
  function _o6569.IsKillStatName(_o6961)
    local _o6962 = tostring(_o6961 or ""):lower()
    return _o6962 == "elims" or _o6962 == "elim" or _o6962 == "eliminations" or _o6962 == "kills" or _o6962 == "kill" or _o6962 == "kos" or _o6962 == "knockouts"
  end
  function _o6569.NumericStatValue(_o6963)
    if typeof(_o6963) == "number" then
      return _o6963
    end
    if typeof(_o6963) == "string" then
      return tonumber(_o6963)
    end
    if typeof(_o6963) == "Instance" and (_o6963:IsA("IntValue") or _o6963:IsA("NumberValue") or _o6963:IsA("StringValue")) then
      return tonumber(_o6963.Value)
    end
    return nil
  end
  function _o6569.GetLocalKillStatTotal()
    local _o6964, _o6965, _o6966 = Utility:GetPlayer(), 0, false
    local _o6967 = _o6964:FindFirstChild("leaderstats")
    if _o6967 then
      for _o6968, _o6969 in pairs(_o6967:GetChildren()) do
        if _o6569.IsKillStatName(_o6969.Name) then
          local _o6970 = _o6569.NumericStatValue(_o6969)
          if _o6970 then
            _o6965 = _o6965 + _o6970
            _o6966 = true
          end
        end
      end
    end
    for _o6971, _o6972 in pairs(_o6569.KillStatNames) do
      local _o6973 = _o6569.NumericStatValue(_o6964:GetAttribute(_o6972))
      if _o6973 then
        _o6965 = _o6965 + _o6973
        _o6966 = true
      end
    end
    return _o6966 and _o6965 or nil
  end
  function _o6569.IsExplosionBindable(_o6974)
    if typeof(_o6974) ~= "Instance" or not _o6974:IsA("BindableFunction") then
      return false
    end
    local _o6975 = _o6569.NormalizeName(_o6974.Name)
    if _o6975 == "getinstance" or _o6975 == "getexplosion" then
      local _o6976 = _o6974.Parent
      while _o6976 and _o6976 ~= Services.ReplicatedStorage do
        if _o6569.NormalizeName(_o6976.Name):find("explosion", 1, true) then
          return true
        end
        _o6976 = _o6976.Parent
      end
    end
    local _o6977, _o6978 = pcall(function()
      return _o6974:GetFullName()
    end)
    if not _o6977 then
      return false
    end
    local _o6979 = _o6569.NormalizeName(_o6978)
    return _o6979:find("replicatedinstancesexplosions", 1, true) ~= nil or _o6979:find("miscexplosions", 1, true) ~= nil or _o6979:find("miscdataexplosions", 1, true) ~= nil
  end
  return _o6569
end
_o5055["Games/Blade Ball/Loader.lua"] = function(...)
  return function(_o6980)
    local _o6981 = {MainTabGroup = _o6980:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o6980:TabGroup({Name = "Player"}), ThirdTabGroup = _o6980:TabGroup({Name = "Universal"}), FourthTabGroup = _o6980:TabGroup({Name = "Utilities"}), FifthTabGroup = _o6980:TabGroup({Name = "Settings"})}
    local _o6982 = {AutoParry = _o6981.MainTabGroup:Tab({Name = "Auto Parry", Image = "rbxassetid://10734951847"}), Rewards = _o6981.MainTabGroup:Tab({Name = "Rewards", Image = "rbxassetid://10723396402"}), Player = _o6981.MainTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Combat = _o6981.SecondaryTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Visuals = _o6981.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Teleport = _o6981.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Universal = _o6981.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o6981.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o6981.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o6981.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o6981.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o6981.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o6981.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o6983 = {["Auto Parry"] = _o6982.AutoParry:Section({Side = "Left"}), ["Visualizer"] = _o6982.AutoParry:Section({Side = "Right"}), ["Auto Claim Rewards"] = _o6982.Rewards:Section({Side = "Right"}), ["AI Player"] = _o6982.Rewards:Section({Side = "Left"}), ["Unlock All"] = _o6982.Rewards:Section({Side = "Right"}), ["Client Movement"] = _o6982.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o6982.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o6982.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Universal Aimbot"] = _o6982.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o6982.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Triggerbot"] = _o6982.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Aim Assist"] = _o6982.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Core Visuals"] = _o6982.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o6982.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o6982.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Ability ESP"] = _o6982.Visuals:Section({Side = "Left"}), ["Camera Modifications"] = _o6982.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o6982.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o6982.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o6982.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o6982.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o6982.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o6982.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o6982.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o6982.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o6982.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o6982.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o6982.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o6982.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o6982.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Teleports"] = _o6982.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o6982.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Session"] = _o6982.Server:Section({Side = "Left"}), ["Server Information"] = _o6982.Server:Section({Side = "Left"}), ["Player Information"] = _o6982.Server:Section({Side = "Left"}), ["Staff Watch"] = _o6982.Server:Section({Side = "Right"}), ["Server Logs"] = _o6982.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o6982.Server:Section({Side = "Right"}), ["Developer Mode"] = _o6982.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o6982.Debug:Section({Side = "Right"}), ["Log Reports"] = _o6982.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o6982.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o6982.Settings:Section({Side = "Right"})}
    return {TabGroups = _o6981, AvailableTabs = _o6982, Sections = _o6983}
  end
end
_o5055["Games/Blade Ball/Pre.lua"] = function(...)
  getgenv().BladeLibrary = require("Games/Blade Ball/Library/BladeLibrary.lua")
  getgenv().UnlockLibrary = require("Games/Blade Ball/Library/UnlockLibrary.lua")
  getgenv().EmoteLibrary = require("Games/Blade Ball/Library/EmoteLibrary.lua")
end
if type(_o5053) == "function" then
  _o5053(_o5055, _o5054, _o5056, _o5057)
end
return true
