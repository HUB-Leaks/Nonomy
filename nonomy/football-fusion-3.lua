local _o5212 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o5213 = {}
local _o5214 = {}
local _o5215 = {["Games/Football Fusion 3/Features/Blocking Assist.lua"] = "Blocking Assist", ["Games/Football Fusion 3/Features/Coverage Assist.lua"] = "Coverage Assist", ["Games/Football Fusion 3/Features/Kicking Assist.lua"] = "Kicking Assist", ["Games/Football Fusion 3/Features/Match Utilities.lua"] = "Match Utilities", ["Games/Football Fusion 3/Features/Pass Rush.lua"] = "Pass Rush", ["Games/Football Fusion 3/Features/Passing Assist.lua"] = "Passing Assist", ["Games/Football Fusion 3/Features/Perception Options.lua"] = "Perception Options", ["Games/Football Fusion 3/Features/Receiving Assist.lua"] = "Receiving Assist", ["Games/Football Fusion 3/Features/Tackle Assist.lua"] = "Tackle Assist"}
local _o5216 = {["Games/Football Fusion 3/Features/Blocking Assist.lua"] = {}, ["Games/Football Fusion 3/Features/Coverage Assist.lua"] = {}, ["Games/Football Fusion 3/Features/Kicking Assist.lua"] = {}, ["Games/Football Fusion 3/Features/Match Utilities.lua"] = {}, ["Games/Football Fusion 3/Features/Pass Rush.lua"] = {}, ["Games/Football Fusion 3/Features/Passing Assist.lua"] = {}, ["Games/Football Fusion 3/Features/Perception Options.lua"] = {}, ["Games/Football Fusion 3/Features/Receiving Assist.lua"] = {}, ["Games/Football Fusion 3/Features/Tackle Assist.lua"] = {}}
_o5214["Games/Football Fusion 3/Addons/UniversalAddon.lua"] = function(...)
  local _o5217 = {}
  function _o5217.PauseWalkspeed(_o5218)
    return _o5218.PlatformStand
  end
  return _o5217
end
_o5214["Games/Football Fusion 3/Features/Blocking Assist.lua"] = function(...)
  local _o5219 = "Blocking Assist"
  Sections[_o5219]:Toggle({Name = "Enable Auto Block", KeybindEnabled = true, Default = false, Callback = function(_o5220)
    if not _o5220 then
      Utility:KillMaidInstance("AutoBlock")
      return
    end
    Maid.AutoBlock = task.spawn(function()
      local _o5221, _o5222 = -math.huge, nil
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Block"].State do
        local _o5223, _o5224, _o5225 = NonomyLibrary:ReturnFeatures(), FootballFusionLibrary:GetLocalRoot(), os.clock()
        local _o5226 = _o5224 and _o5225 - _o5221 >= FootballFusionLibrary.BlockCooldown and FootballFusionLibrary:IsPlayLive() and FootballFusionLibrary:IsBlockAllowed() and FootballFusionLibrary:GetBlockTarget(_o5224, _o5223["Block_Range"]:GetValue(), _o5223["Block_Target_Priority"]:GetSelected())
        if not _o5226 then
          _o5222 = nil
        else
          _o5222 = _o5222 or _o5225 + FootballFusionLibrary:GetReactionDelay(_o5223["Block_Reaction_Delay"]:GetMinimum(), _o5223["Block_Reaction_Delay"]:GetMaximum())
          if _o5225 >= _o5222 then
            _o5221 = _o5225
            _o5222 = nil
            Utility:SendKey("X")
          end
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o5219]:Slider({Name = "Block Range", DisplayMethod = "Tenths", Minimum = 3, Maximum = 25, Default = 6, Suffix = " studs", Callback = function(_o5227)
  end}, "WriteHere")
  Sections[_o5219]:RangeSlider({Name = "Block Reaction Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, DefaultMin = 0.10000000000000001, DefaultMax = 0.29999999999999999, Suffix = "s", Callback = function(_o5228, _o5229)
  end}, "WriteHere")
  Sections[_o5219]:Dropdown({Name = "Block Target Priority", Search = false, Multi = false, Required = true, Options = {"Nearest", "Nearest To Carrier"}, Default = 1, Callback = function(_o5230)
  end}, "WriteHere")
end
_o5214["Games/Football Fusion 3/Features/Coverage Assist.lua"] = function(...)
  local _o5231 = "Coverage Assist"
  Sections[_o5231]:Toggle({Name = "Enable Auto Swat", KeybindEnabled = true, Default = false, Callback = function(_o5232)
    if not _o5232 then
      Utility:KillMaidInstance("AutoSwat")
      return
    end
    local _o5233, _o5234 = {}, -math.huge
    Maid.AutoSwat = Services.RunService.Heartbeat:Connect(function()
      local _o5235, _o5236 = NonomyLibrary:ReturnFeatures(), Services.Players.LocalPlayer
      local _o5237 = _o5236.Character
      local _o5238, _o5239, _o5240 = _o5237 and _o5237:FindFirstChildOfClass("Humanoid"), FootballFusionLibrary:GetRootOf(_o5237), os.clock()
      if not _o5239 or FootballFusionLibrary:IsCarrier(_o5237) or FootballFusionLibrary:IsBenched(_o5236) or FootballFusionLibrary:IsActionCooling(_o5234, _o5240) then
        return
      end
      local _o5241, _o5242, _o5243 = {Mode = _o5235["Swat_Mode"]:GetSelected(), Action = _o5235["Defend_Action"]:GetSelected(), MissChance = _o5235["Swat_Miss_Chance"]:GetValue(), InterceptChance = _o5235["Intercept_Chance"]:GetValue(), DelayMin = _o5235["Swat_Reaction_Delay"]:GetMinimum(), DelayMax = _o5235["Swat_Reaction_Delay"]:GetMaximum()}, {Timing = FootballFusionLibrary.SwatTiming, PingCompensation = _o5235["Swat_Ping_Compensation"].State, Distance = _o5235["Swat_Distance"]:GetValue(), HandReach = FootballFusionLibrary.SwatHandReach, AutoJump = false}, FootballFusionLibrary:GetLiveBalls()
      local _o5244 = FootballFusionLibrary:GetRaycastIgnore(_o5243)
      for _o5245, _o5246 in ipairs(_o5243) do
        local _o5247 = FootballFusionLibrary:IsSwatBall(_o5246) and FootballFusionLibrary:PredictBallLanding(_o5246, _o5244)
        local _o5248 = _o5247 and FootballFusionLibrary:GetDefendRoll(_o5233, _o5246, _o5241, _o5240)
        if _o5248 and not _o5248.Skip and _o5240 >= _o5248.Ready and FootballFusionLibrary:GetCatchWindow(_o5247, _o5238, _o5239, _o5242) then
          if _o5248.Action == "Intercept" then
            FootballFusionLibrary:PressCatch(_o5235["Swat_Method"]:GetSelected())
          else
            FootballFusionLibrary:PressSwat(_o5235["Swat_Method"]:GetSelected())
          end
          _o5234 = _o5240
          return
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5231]:CheckBox({Name = "Swat Ping Compensation", Default = true, Callback = function(_o5249)
  end}, "WriteHere")
  Sections[_o5231]:Slider({Name = "Swat Distance", DisplayMethod = "Tenths", Minimum = 2, Maximum = 30, Default = 6, Suffix = " studs", Callback = function(_o5250)
  end}, "WriteHere")
  Sections[_o5231]:Slider({Name = "Swat Miss Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 15, Callback = function(_o5251)
  end}, "WriteHere")
  Sections[_o5231]:Slider({Name = "Intercept Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 35, Callback = function(_o5252)
  end}, "WriteHere")
  Sections[_o5231]:RangeSlider({Name = "Swat Reaction Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, DefaultMin = 0.10000000000000001, DefaultMax = 0.29999999999999999, Suffix = "s", Callback = function(_o5253, _o5254)
  end}, "WriteHere")
  Sections[_o5231]:Dropdown({Name = "Swat Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o5255)
  end}, "WriteHere")
  Sections[_o5231]:Dropdown({Name = "Defend Action", Search = false, Multi = false, Required = true, Options = {"Swat", "Intercept", "Mixed"}, Default = 1, Callback = function(_o5256)
  end}, "WriteHere")
  Sections[_o5231]:Dropdown({Name = "Swat Method", Search = false, Multi = false, Required = true, Options = {"Key", "Remote"}, Default = 1, Callback = function(_o5257)
  end}, "WriteHere")
  Sections[_o5231]:Divider()
  Sections[_o5231]:Toggle({Name = "Enable Man Coverage", KeybindEnabled = true, Default = false, Callback = function(_o5258)
    if not _o5258 then
      Utility:KillMaidInstance("ManCoverage")
      Utility:KillMaidInstance("ManCoverageRestore")
      return
    end
    Utility:KillMaidInstance("ManCoverageRestore")
    local _o5259, _o5260, _o5261, _o5262 = nil, {}, 0, nil
    Maid.ManCoverageRestore = function()
      pcall(Services.RunService.UnbindFromRenderStep, Services.RunService, FootballFusionLibrary.SteerBindName .. "ManCoverage")
      FootballFusionLibrary:ReleaseSteer("Coverage")
    end
    Services.RunService:BindToRenderStep(FootballFusionLibrary.SteerBindName .. "ManCoverage", Enum.RenderPriority.Input.Value + 1, function()
      FootballFusionLibrary:StepSteering()
    end)
    Maid.ManCoverage = Services.RunService.PreSimulation:Connect(function(_o5263)
      local _o5264, _o5265 = NonomyLibrary:ReturnFeatures(), Services.Players.LocalPlayer.Character
      local _o5266, _o5267, _o5268 = _o5265 and _o5265:FindFirstChildOfClass("Humanoid"), FootballFusionLibrary:GetRootOf(_o5265), os.clock()
      local _o5269 = not FootballFusionLibrary:GetCoverageBlock(_o5265, _o5266, _o5267) and FootballFusionLibrary:GetCoverageTarget(_o5264["Coverage_Target"]:GetSelected(), _o5264["Coverage_Player"]:GetSelectedPlayers()[1], _o5259, _o5267)
      if not _o5269 then
        _o5259 = nil
        FootballFusionLibrary:ReleaseSteer("Coverage")
        return
      end
      local _o5270, _o5271, _o5272 = _o5264["Coverage_Mode"]:IsSelected("Blatant"), _o5264["Coverage_Overrides_Movement_Keys"].State, false
      if _o5269 ~= _o5259 then
        _o5259 = _o5269
        _o5260 = {}
        _o5261 = _o5270 and 0 or FootballFusionLibrary:GetReactionDelay(_o5264["Coverage_Reaction_Delay"]:GetMinimum(), _o5264["Coverage_Reaction_Delay"]:GetMaximum())
      end
      if not _o5271 then
        _o5272, _o5262 = FootballFusionLibrary:IsUserOverriding("Coverage", _o5266, _o5262, _o5268)
      end
      if _o5272 then
        return
      end
      local _o5273 = FootballFusionLibrary:GetLaggedSample(_o5260, _o5261, _o5259, _o5268)
      local _o5274 = FootballFusionLibrary:GetCoveragePoint(_o5273, _o5268 - _o5273.Time, _o5267, _o5264["Coverage_Cushion"]:GetValue())
      if FootballFusionLibrary:IsPathWalled(_o5267.Position, _o5274) then
        FootballFusionLibrary:ReleaseSteer("Coverage")
        return
      end
      FootballFusionLibrary:SteerToward("Coverage", _o5266, _o5267, _o5274, _o5270 and math.max(_o5264["Coverage_Speed"]:GetValue(), _o5266.WalkSpeed) or _o5266.WalkSpeed, _o5270, _o5263, FootballFusionLibrary.CoverageSlowRadius, _o5271)
    end)
  end}, "WriteHere")
  Sections[_o5231]:CheckBox({Name = "Coverage Overrides Movement Keys", Default = true, Callback = function(_o5275)
  end}, "WriteHere")
  Sections[_o5231]:Slider({Name = "Coverage Cushion", DisplayMethod = "Tenths", Minimum = 1, Maximum = 20, Default = 4, Suffix = " studs", Callback = function(_o5276)
  end}, "WriteHere")
  Sections[_o5231]:Slider({Name = "Coverage Speed", DisplayMethod = "Round", Minimum = 16, Maximum = 80, Default = 30, Suffix = " studs/s", Callback = function(_o5277)
  end}, "WriteHere")
  Sections[_o5231]:RangeSlider({Name = "Coverage Reaction Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, DefaultMin = 0.20000000000000001, DefaultMax = 0.40000000000000002, Suffix = "s", Callback = function(_o5278, _o5279)
  end}, "WriteHere")
  Sections[_o5231]:Dropdown({Name = "Coverage Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o5280)
  end}, "WriteHere")
  Sections[_o5231]:Dropdown({Name = "Coverage Target", Search = false, Multi = false, Required = true, Options = {"Nearest Receiver", "Selected Player"}, Default = 1, Callback = function(_o5281)
  end}, "WriteHere")
  Sections[_o5231]:PlayerDropdown({Name = "Coverage Player", Search = true, Multi = false, Required = false, IncludeSelf = false, Callback = function(_o5282)
  end}, "WriteHere")
end
_o5214["Games/Football Fusion 3/Features/Kicking Assist.lua"] = function(...)
  local _o5283 = "Kicking Assist"
  Sections[_o5283]:Toggle({Name = "Enable Perfect Kick", KeybindEnabled = true, Default = false, Callback = function(_o5284)
    if not _o5284 then
      Utility:KillMaidInstance("PerfectKick")
      return
    end
    local _o5285 = {}
    Maid.PerfectKick = Services.RunService.Heartbeat:Connect(function()
      local _o5286, _o5287 = NonomyLibrary:ReturnFeatures(), Services.Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
      local _o5288 = _o5287 and _o5287:FindFirstChild("KickerGui")
      if not _o5288 then
        table.clear(_o5285)
        return
      end
      local _o5289 = {Mode = _o5286["Kick_Mode"]:GetSelected(), Power = _o5286["Kick_Power"]:GetSelected(), Arc = _o5286["Field_Goal_Arc"]:GetSelected(), Clearance = _o5286["Field_Goal_Clearance"]:GetValue(), LongAngle = _o5286["Long_Kick_Angle"]:GetValue(), AccuracyError = _o5286["Kick_Accuracy_Error"]:GetValue(), Delay = _o5286["Auto_Kick_Delay"]:GetValue()}
      if _o5285.Gui ~= _o5288 then
        FootballFusionLibrary:BeginKick(_o5288, _o5289, _o5285)
      end
      if not _o5285.Meter then
        return
      end
      if not _o5285.Plan then
        _o5285.Plan = FootballFusionLibrary:PlanKick(_o5289, _o5285.Section)
        if not _o5285.Plan then
          return
        end
        Utility:Notify(false, _o5285.Plan.InRange and "Kicking at " .. _o5285.Plan.Angle .. " degrees with " .. math.floor(_o5285.Plan.Power) .. " power!" or "This field goal is out of range!")
      end
      local _o5290 = os.clock()
      local _o5291 = not _o5286["Auto_Set_Kick_Angle"].State or _o5290 - _o5285.Seen >= FootballFusionLibrary.KickAngleTimeout or FootballFusionLibrary:StepKickAngle(_o5285, _o5285.Plan.Angle, _o5290)
      if not _o5286["Auto_Click_Meter"].State then
        return
      end
      local _o5292, _o5293 = FootballFusionLibrary:ReadKickCursor(_o5285)
      if not _o5292 or _o5285.AccuracyDone then
        return
      end
      if not _o5285.PowerDone then
        if _o5293 ~= 0 then
          _o5285.Direction = math.sign(_o5293)
        end
        FootballFusionLibrary:StepKickPower(_o5289, _o5285, _o5292, _o5293, _o5291, _o5290)
        return
      end
      if _o5293 ~= 0 and _o5285.Direction and math.sign(_o5293) ~= _o5285.Direction and FootballFusionLibrary:HasKickCursorArrived(_o5292, _o5293, _o5285.Latency, FootballFusionLibrary.KickCenter + _o5285.AccuracyOffset) then
        _o5285.AccuracyDone = true
        FootballFusionLibrary:ClickMouse()
      end
    end)
  end}, "WriteHere")
  Sections[_o5283]:CheckBox({Name = "Auto Set Kick Angle", Default = true, Callback = function(_o5294)
  end}, "WriteHere")
  Sections[_o5283]:CheckBox({Name = "Auto Click Meter", Default = true, Callback = function(_o5295)
  end}, "WriteHere")
  Sections[_o5283]:Slider({Name = "Field Goal Clearance", DisplayMethod = "Round", Minimum = 0, Maximum = 30, Default = 6, Suffix = " studs", Callback = function(_o5296)
  end}, "WriteHere")
  Sections[_o5283]:Slider({Name = "Long Kick Angle", DisplayMethod = "Degrees", Minimum = 25, Maximum = 49, Default = 27, Callback = function(_o5297)
  end}, "WriteHere")
  Sections[_o5283]:Slider({Name = "Kick Accuracy Error", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 15, Callback = function(_o5298)
  end}, "WriteHere")
  Sections[_o5283]:Slider({Name = "Auto Kick Delay", DisplayMethod = "Tenths", Minimum = 0.59999999999999998, Maximum = 5, Default = 1.5, Suffix = "s", Callback = function(_o5299)
  end}, "WriteHere")
  Sections[_o5283]:Dropdown({Name = "Kick Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o5300)
  end}, "WriteHere")
  Sections[_o5283]:Dropdown({Name = "Kick Power", Search = false, Multi = false, Required = true, Options = {"Perfect", "Strong", "Medium", "Weak"}, Default = 1, Callback = function(_o5301)
  end}, "WriteHere")
  Sections[_o5283]:Dropdown({Name = "Field Goal Arc", Search = false, Multi = false, Required = true, Options = {"High", "Low"}, Default = 1, Callback = function(_o5302)
  end}, "WriteHere")
  Sections[_o5283]:Divider()
  Sections[_o5283]:Toggle({Name = "Enable Auto Fair Catch", KeybindEnabled = true, Default = false, Callback = function(_o5303)
    if not _o5303 then
      Utility:KillMaidInstance("AutoFairCatch")
      return
    end
    Maid.AutoFairCatch = task.spawn(function()
      local _o5304, _o5305 = nil, false
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Fair_Catch"].State do
        local _o5306 = NonomyLibrary:ReturnFeatures()
        if not FootballFusionLibrary:IsFairCatchBound() then
          _o5304 = nil
          _o5305 = false
        elseif _o5304 == nil then
          local _o5307 = FootballFusionLibrary:GetIncomingKick()
          if _o5307 and _o5307.Time <= FootballFusionLibrary.FairCatchDecide then
            if _o5307.Time >= FootballFusionLibrary.FairCatchMinLead then
              _o5304 = _o5306["Always_Fair_Catch"].State or FootballFusionLibrary:IsDefenderNear(_o5307.Landing, _o5307.Time, _o5306["Fair_Catch_Defender_Range"]:GetValue())
              if _o5304 then
                task.spawn(Utility.SendKey, Utility, "V")
              end
            elseif not _o5305 then
              _o5305 = true
              Utility:Notify(false, "This kick came down too fast to call a fair catch safely!")
            end
          end
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o5283]:CheckBox({Name = "Always Fair Catch", Default = false, Callback = function(_o5308)
  end}, "WriteHere")
  Sections[_o5283]:Slider({Name = "Fair Catch Defender Range", DisplayMethod = "Round", Minimum = 5, Maximum = 60, Default = 15, Suffix = " studs", Callback = function(_o5309)
  end}, "WriteHere")
end
_o5214["Games/Football Fusion 3/Features/Match Utilities.lua"] = function(...)
  local _o5310 = "Match Utilities"
  Sections[_o5310]:Toggle({Name = "Enable No Bench", KeybindEnabled = true, Default = false, Callback = function(_o5311)
    if not _o5311 then
      Utility:KillMaidInstance("NoBench")
      return
    end
    Maid.NoBench = task.spawn(function()
      local _o5312, _o5313 = nil, false
      while NonomyLibrary:ReturnFeatures()["Enable_No_Bench"].State do
        local _o5314 = FootballFusionLibrary:IsMatch() and FootballFusionLibrary:GetIdleTimers()
        if _o5314 and #_o5314 > 0 then
          _o5312 = nil
          FootballFusionLibrary:RefreshIdleTimers(_o5314)
        elseif _o5314 then
          _o5312 = _o5312 or os.clock()
          if not _o5313 and os.clock() - _o5312 >= FootballFusionLibrary.IdleMissingWarn then
            _o5313 = true
            Utility:Notify(false, "Couldn't find the game's idle timer, so No Bench can't stop idle benches!")
          end
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o5310]:Divider()
  Sections[_o5310]:Toggle({Name = "Enable Auto Unbench", KeybindEnabled = true, Default = false, Callback = function(_o5315)
    if not _o5315 then
      Utility:KillMaidInstance("AutoUnbench")
      return
    end
    Maid.AutoUnbench = task.spawn(function()
      local _o5316, _o5317, _o5318, _o5319, _o5320 = false, false, nil, 0, -math.huge
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Unbench"].State do
        local _o5321 = NonomyLibrary:ReturnFeatures()
        if FootballFusionLibrary:IsMatch() then
          local _o5322, _o5323 = FootballFusionLibrary:GetBenchState()
          local _o5324 = os.clock()
          if _o5322 == "Timed" then
            if not _o5316 then
              _o5316 = true
              Utility:Notify(false, "The server benched you for " .. _o5323 .. (_o5323 == 1 and " minute" or " minutes") .. " and Auto Unbench can't undo that!")
            end
            _o5318 = nil
          elseif _o5322 ~= "Benched" then
            _o5316 = false
            _o5318 = nil
            _o5317 = _o5317 or _o5322 == "Playing"
          else
            _o5316 = false
            if not _o5318 then
              local _o5325 = FootballFusionLibrary:GetReactionDelay(_o5321["Unbench_Delay"]:GetMinimum(), _o5321["Unbench_Delay"]:GetMaximum())
              _o5318 = _o5324
              _o5319 = _o5317 and _o5325 or math.max(_o5325, FootballFusionLibrary.UnbenchGrace)
            end
            if _o5324 - _o5318 >= _o5319 and _o5324 - _o5320 >= FootballFusionLibrary.UnbenchRetry then
              _o5320 = _o5324
              FootballFusionLibrary:FireGameRemote("Game", "ToggleBench")
            end
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o5310]:RangeSlider({Name = "Unbench Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, DefaultMin = 2, DefaultMax = 4, Suffix = "s", Callback = function(_o5326, _o5327)
  end}, "WriteHere")
end
_o5214["Games/Football Fusion 3/Features/Pass Rush.lua"] = function(...)
  local _o5328 = "Pass Rush"
  Sections[_o5328]:Toggle({Name = "Enable Auto Rush QB", KeybindEnabled = true, Default = false, Callback = function(_o5329)
    if not _o5329 then
      Utility:KillMaidInstance("AutoRush")
      Utility:KillMaidInstance("AutoRushRestore")
      return
    end
    if not FootballFusionLibrary:IsMatch() then
      Utility:Notify(false, "Auto Rush QB only acts in a match!")
    end
    Utility:KillMaidInstance("AutoRushRestore")
    local _o5330 = {}
    Maid.AutoRushRestore = function()
      pcall(Services.RunService.UnbindFromRenderStep, Services.RunService, FootballFusionLibrary.SteerBindName .. "AutoRush")
      FootballFusionLibrary:ReleaseSteer("Rush")
    end
    Services.RunService:BindToRenderStep(FootballFusionLibrary.SteerBindName .. "AutoRush", Enum.RenderPriority.Input.Value + 1, function()
      FootballFusionLibrary:StepSteering()
    end)
    Maid.AutoRush = Services.RunService.PreSimulation:Connect(function(_o5331)
      local _o5332 = NonomyLibrary:ReturnFeatures()
      FootballFusionLibrary:PursueStep("Rush", {Mode = _o5332["Rush_Mode"]:GetSelected(), OverrideInput = _o5332["Rush_Overrides_Movement_Keys"].State, Speed = _o5332["Rush_Speed"]:GetValue(), Lead = _o5332["Rush_Lead_Amount"]:GetValue(), MaxDistance = _o5332["Max_Rush_Distance"]:GetValue(), DelayMin = _o5332["Rush_Reaction_Delay"]:GetMinimum(), DelayMax = _o5332["Rush_Reaction_Delay"]:GetMaximum()}, _o5330, _o5331, true)
    end)
  end}, "WriteHere")
  Sections[_o5328]:CheckBox({Name = "Rush Overrides Movement Keys", Default = true, Callback = function(_o5333)
  end}, "WriteHere")
  Sections[_o5328]:Slider({Name = "Rush Speed", DisplayMethod = "Round", Minimum = 16, Maximum = 80, Default = 32, Suffix = " studs/s", Callback = function(_o5334)
  end}, "WriteHere")
  Sections[_o5328]:Slider({Name = "Rush Lead Amount", DisplayMethod = "Round", Minimum = 0, Maximum = 150, Default = 50, Suffix = "%", Callback = function(_o5335)
  end}, "WriteHere")
  Sections[_o5328]:Slider({Name = "Max Rush Distance", DisplayMethod = "Round", Minimum = 10, Maximum = 300, Default = 80, Suffix = " studs", Callback = function(_o5336)
  end}, "WriteHere")
  Sections[_o5328]:RangeSlider({Name = "Rush Reaction Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, DefaultMin = 0.20000000000000001, DefaultMax = 0.5, Suffix = "s", Callback = function(_o5337, _o5338)
  end}, "WriteHere")
  Sections[_o5328]:Dropdown({Name = "Rush Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o5339)
  end}, "WriteHere")
end
_o5214["Games/Football Fusion 3/Features/Passing Assist.lua"] = function(...)
  local _o5340 = "Passing Assist"
  Sections[_o5340]:Toggle({Name = "Enable Throw Aimbot", KeybindEnabled = true, Default = false, Callback = function(_o5341)
    if not _o5341 then
      Utility:KillMaidInstance("ThrowAimbot")
      Utility:KillMaidInstance("ThrowAimbotCircle")
      Utility:KillMaidInstance("ThrowAimbotCircleUpdate")
      return
    end
    Utility:KillMaidInstance("ThrowAimbot")
    Utility:KillMaidInstance("ThrowAimbotCircle")
    local _o5342, _o5343 = {}, FootballFusionLibrary:GetSharedState()
    Maid.ThrowAimbot = function()
      pcall(Services.RunService.UnbindFromRenderStep, Services.RunService, FootballFusionLibrary.ThrowBindName)
      FootballFusionLibrary:EndThrowAim(_o5342)
    end
    Maid.ThrowAimbotCircle = ScreenLibrary.FOV.Create(FootballFusionLibrary:GetFieldCircleOptions(NonomyLibrary:ReturnFeatures()["Throw_Field_Radius"]:GetValue(), false))
    Maid.ThrowAimbotCircleUpdate = Services.RunService.RenderStepped:Connect(function()
      local _o5344 = NonomyLibrary:ReturnFeatures()
      Maid.ThrowAimbotCircle.Edit({Visible = _o5344["Throw_Use_Field_Circle"].State, Radius = _o5344["Throw_Field_Radius"]:GetValue()})
    end)
    Services.RunService:BindToRenderStep(FootballFusionLibrary.ThrowBindName, Enum.RenderPriority.Camera.Value + 1, function(_o5345)
      local _o5346 = NonomyLibrary:ReturnFeatures()
      local _o5347, _o5348, _o5349 = {Mode = _o5346["Throw_Aim_Mode"]:GetSelected(), Priority = _o5346["Throw_Target_Priority"]:GetSelected(), Arc = _o5346["Throw_Arc"]:GetSelected(), Preferred = _o5346["Preferred_Receivers"]:GetSelectedPlayers(), Bind = _o5346["Throw_Aim_Key"]:GetBind(), AutoPower = _o5346["Auto_Set_Power"].State, AimWithoutKey = _o5346["Aim_Without_Key"].State, KeepInBounds = _o5346["Keep_Throws_In_Bounds"].State, InBoundsMargin = _o5346["In_Bounds_Margin"]:GetValue(), SidelineHeight = _o5346["Sideline_Catch_Height"]:GetValue(), FieldRadius = _o5346["Throw_Use_Field_Circle"].State and _o5346["Throw_Field_Radius"]:GetValue() or nil, AimOrigin = AimbotLibrary.GetAimOrigin(), AimSpeed = _o5346["Camera_Aim_Speed"]:GetValue(), Lead = _o5346["Throw_Lead_Amount"]:GetValue(), AimError = _o5346["Throw_Aim_Error"]:GetValue(), PowerJitter = _o5346["Throw_Power_Jitter"]:GetValue(), OpenDistance = _o5346["Open_Receiver_Distance"]:GetValue(), MaxDistance = _o5346["Max_Throw_Distance"]:GetValue(), TargetHeight = _o5346["Throw_Target_Height"]:GetValue(), LowAngle = _o5346["Low_Arc_Angle"]:GetValue(), HighAngle = _o5346["High_Arc_Angle"]:GetValue()}, FootballFusionLibrary:GetHeldBall(), os.clock()
      local _o5350, _o5351 = FootballFusionLibrary:IsBindHeld(_o5347.Bind), Services.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
      if _o5342.Aiming and _o5351 and not _o5342.Clicking then
        _o5342.ClickedAt = _o5349
      end
      _o5342.Clicking = _o5351
      if not _o5348 or not FootballFusionLibrary:CanThrow() or not (_o5347.AimWithoutKey or _o5350 or _o5349 - (_o5342.ClickedAt or -math.huge) <= FootballFusionLibrary.ThrowClickHold) then
        _o5343.ThrowPlan = nil
        _o5342.Aiming = false
        _o5342.Roll = nil
        _o5342.Target = nil
        _o5342.Warned = nil
        if _o5347.AimWithoutKey or not _o5350 then
          FootballFusionLibrary:ReturnThrowView(FootballFusionLibrary:GetCameraBlend(_o5347, _o5345), _o5342)
        else
          FootballFusionLibrary:HoldPowerKey(nil, _o5342)
        end
        return
      end
      _o5342.Aiming = true
      _o5342.Roll = _o5342.Roll or FootballFusionLibrary:RollThrow(_o5347)
      local _o5352, _o5353 = FootballFusionLibrary:GetThrowPlan(_o5348, _o5347, _o5342)
      _o5343.ThrowPlan = _o5352
      if not _o5352 then
        _o5342.Target = nil
        FootballFusionLibrary:HoldPowerKey(nil, _o5342)
        if _o5350 and not _o5342.Warned then
          _o5342.Warned = true
          Utility:Notify(false, FootballFusionLibrary:DescribeMissingReceiver(_o5353, _o5347))
        end
        return
      end
      _o5342.Target = _o5352.Target.Root
      FootballFusionLibrary:RememberThrowView(_o5347, _o5342)
      if _o5347.AutoPower then
        FootballFusionLibrary:SetThrowPower(_o5352.Power, _o5342)
      else
        FootballFusionLibrary:HoldPowerKey(nil, _o5342)
      end
      FootballFusionLibrary:AimCamera(_o5352, _o5347, _o5345)
    end)
  end}, "WriteHere")
  Sections[_o5340]:CheckBox({Name = "Auto Set Power", Default = true, Callback = function(_o5354)
  end}, "WriteHere")
  Sections[_o5340]:CheckBox({Name = "Aim Without Key", Default = false, Callback = function(_o5355)
  end}, "WriteHere")
  Sections[_o5340]:CheckBox({Name = "Keep Throws In Bounds", Default = true, Callback = function(_o5356)
  end}, "WriteHere")
  Sections[_o5340]:Keybind({Name = "Throw Aim Key", Default = Enum.KeyCode.Q, Callback = function(_o5357)
  end}, "WriteHere")
  Sections[_o5340]:Slider({Name = "Camera Aim Speed", DisplayMethod = "Round", Minimum = 1, Maximum = 40, Default = 12, Callback = function(_o5358)
  end}, "WriteHere")
  Sections[_o5340]:Slider({Name = "Throw Lead Amount", DisplayMethod = "Round", Minimum = 0, Maximum = 150, Default = 100, Suffix = "%", Callback = function(_o5359)
  end}, "WriteHere")
  Sections[_o5340]:Slider({Name = "Throw Aim Error", DisplayMethod = "Tenths", Minimum = 0, Maximum = 10, Default = 1.5, Suffix = " studs", Callback = function(_o5360)
  end}, "WriteHere")
  Sections[_o5340]:Slider({Name = "Throw Power Jitter", DisplayMethod = "Tenths", Minimum = 0, Maximum = 10, Default = 1.5, Callback = function(_o5361)
  end}, "WriteHere")
  Sections[_o5340]:Slider({Name = "Open Receiver Distance", DisplayMethod = "Tenths", Minimum = 2, Maximum = 20, Default = 6, Suffix = " studs", Callback = function(_o5362)
  end}, "WriteHere")
  Sections[_o5340]:Slider({Name = "Max Throw Distance", DisplayMethod = "Round", Minimum = 20, Maximum = 400, Default = 180, Suffix = " studs", Callback = function(_o5363)
  end}, "WriteHere")
  Sections[_o5340]:Slider({Name = "Throw Target Height", DisplayMethod = "Tenths", Minimum = 0, Maximum = 10, Default = 3, Suffix = " studs", Callback = function(_o5364)
  end}, "WriteHere")
  Sections[_o5340]:Slider({Name = "Low Arc Angle", DisplayMethod = "Degrees", Minimum = 3, Maximum = 45, Default = 12, Callback = function(_o5365)
  end}, "WriteHere")
  Sections[_o5340]:Slider({Name = "High Arc Angle", DisplayMethod = "Degrees", Minimum = 15, Maximum = 75, Default = 38, Callback = function(_o5366)
  end}, "WriteHere")
  Sections[_o5340]:Slider({Name = "In Bounds Margin", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 15, Default = 5, Suffix = " studs", Callback = function(_o5367)
  end}, "WriteHere")
  Sections[_o5340]:Slider({Name = "Sideline Catch Height", DisplayMethod = "Tenths", Minimum = 3, Maximum = 16, Default = 12, Suffix = " studs", Callback = function(_o5368)
  end}, "WriteHere")
  Sections[_o5340]:Dropdown({Name = "Throw Aim Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o5369)
  end}, "WriteHere")
  Sections[_o5340]:Dropdown({Name = "Throw Target Priority", Search = false, Multi = false, Required = true, Options = {"Closest To Mouse", "Most Open", "Deepest Open"}, Default = 1, Callback = function(_o5370)
  end}, "WriteHere")
  Sections[_o5340]:Dropdown({Name = "Throw Arc", Search = false, Multi = false, Required = true, Options = {"Low", "High"}, Default = 1, Callback = function(_o5371)
  end}, "WriteHere")
  Sections[_o5340]:PlayerDropdown({Name = "Preferred Receivers", Search = true, Multi = true, Required = false, IncludeSelf = false, Callback = function(_o5372)
  end}, "WriteHere")
  Sections[_o5340]:Divider()
  Sections[_o5340]:Button({Name = "Customize Field Circle", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Throw_Customize_Field_Circle")
  Sections[_o5340]:CheckBox({Name = "Use Field Circle", Default = true, Callback = function(_o5373)
  end}, "Throw_Use_Field_Circle")
  Sections[_o5340]:Slider({Name = "Field Radius", DisplayMethod = "Round", Minimum = 1, Maximum = 1500, Default = 150, Callback = function(_o5374)
  end}, "Throw_Field_Radius")
  Sections[_o5340]:Divider()
  Sections[_o5340]:Toggle({Name = "Enable Throw Preview", KeybindEnabled = true, Default = false, Callback = function(_o5375)
    if not _o5375 then
      Utility:KillMaidInstance("ThrowPreview")
      Utility:KillMaidInstance("ThrowPreviewVisuals")
      return
    end
    Utility:KillMaidInstance("ThrowPreviewVisuals")
    local _o5376 = FootballFusionLibrary:CreateThrowPreview()
    Maid.ThrowPreviewVisuals = _o5376
    Maid.ThrowPreview = Services.RunService.RenderStepped:Connect(function()
      local _o5377 = NonomyLibrary:ReturnFeatures()
      FootballFusionLibrary:UpdateThrowPreview(_o5376, {Color = _o5377["Preview_Color"].Color, ShowLanding = _o5377["Show_Preview_Landing"].State})
    end)
  end}, "WriteHere")
  Sections[_o5340]:CheckBox({Name = "Show Preview Landing", Default = true, Callback = function(_o5378)
  end}, "WriteHere")
  Sections[_o5340]:ColorPicker({Name = "Preview Color", Default = Color3.fromRGB(85, 200, 255), Callback = function(_o5379)
  end}, "WriteHere")
end
_o5214["Games/Football Fusion 3/Features/Perception Options.lua"] = function(...)
  local _o5380 = "Perception Options"
  Sections[_o5380]:Toggle({Name = "Enable Landing Marker", KeybindEnabled = true, Default = false, Callback = function(_o5381)
    if not _o5381 then
      Utility:KillMaidInstance("LandingMarker")
      Utility:KillMaidInstance("LandingMarkerVisuals")
      return
    end
    Utility:KillMaidInstance("LandingMarkerVisuals")
    local _o5382 = FootballFusionLibrary:CreateLandingMarker()
    Maid.LandingMarkerVisuals = _o5382
    Maid.LandingMarker = Services.RunService.RenderStepped:Connect(function()
      local _o5383 = NonomyLibrary:ReturnFeatures()
      FootballFusionLibrary:UpdateLandingMarker(_o5382, {Size = _o5383["Landing_Marker_Size"]:GetValue(), Color = _o5383["Landing_Marker_Color"].Color, ShowArc = _o5383["Show_Flight_Arc"].State, ShowTime = _o5383["Show_Time_To_Land"].State, ShowSpot = _o5383["Show_Jump_Spot"].State, ShowTimer = _o5383["Show_Catch_Timer"].State, SpotColor = _o5383["Jump_Spot_Color"].Color, HandReach = _o5383["Catch_Hand_Reach"]:GetValue(), CatchRange = _o5383["Catch_Distance"]:GetValue(), JumpTiming = _o5383["Catch_Timing"]:GetValue()})
    end)
  end}, "WriteHere")
  Sections[_o5380]:CheckBox({Name = "Show Flight Arc", Default = true, Callback = function(_o5384)
  end}, "WriteHere")
  Sections[_o5380]:CheckBox({Name = "Show Time To Land", Default = true, Callback = function(_o5385)
  end}, "WriteHere")
  Sections[_o5380]:CheckBox({Name = "Show Jump Spot", Default = true, Callback = function(_o5386)
  end}, "WriteHere")
  Sections[_o5380]:CheckBox({Name = "Show Catch Timer", Default = true, Callback = function(_o5387)
  end}, "WriteHere")
  Sections[_o5380]:Slider({Name = "Landing Marker Size", DisplayMethod = "Tenths", Minimum = 1, Maximum = 10, Default = 3, Suffix = " studs", Callback = function(_o5388)
  end}, "WriteHere")
  Sections[_o5380]:ColorPicker({Name = "Landing Marker Color", Default = Color3.fromRGB(255, 215, 0), Callback = function(_o5389)
  end}, "WriteHere")
  Sections[_o5380]:ColorPicker({Name = "Jump Spot Color", Default = Color3.fromRGB(0, 230, 255), Callback = function(_o5390)
  end}, "WriteHere")
  Sections[_o5380]:Divider()
  Sections[_o5380]:Toggle({Name = "Enable Ball Highlight", KeybindEnabled = true, Default = false, Callback = function(_o5391)
    if not _o5391 then
      Utility:KillMaidInstance("BallHighlight")
      Utility:KillMaidInstance("BallHighlightController")
      Utility:KillMaidInstance("CarrierHighlightController")
      return
    end
    Utility:KillMaidInstance("CarrierHighlightController")
    local _o5396 = PerceptionLibrary.AddEntityFolder(Services.Workspace, "FootballCarrier", {ShowName = false, ShowChams = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Carrier_Highlight_Color"].Color}, {ConfirmTarget = function(_o5392)
      local _o5393 = Services.Players:GetPlayerFromCharacter(_o5392)
      return _o5393 ~= nil and _o5393 ~= Services.Players.LocalPlayer
    end, GetPosition = function(_o5394)
        if not NonomyLibrary:ReturnFeatures()["Highlight_Carrier"].State or not FootballFusionLibrary:IsCarrier(_o5394) then
          return nil
        end
        local _o5395 = _o5394:FindFirstChild("HumanoidRootPart")
        return _o5395 and _o5395.Position
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Carrier_Highlight_Color"].Color
        end})
    Maid.CarrierHighlightController = _o5396 and _o5396.Disable
    Maid.BallHighlight = task.spawn(function()
      local _o5397
      while NonomyLibrary:ReturnFeatures()["Enable_Ball_Highlight"].State do
        local _o5398 = NonomyLibrary:ReturnFeatures()
        local _o5399 = _o5398["Show_Ball_Distance"].State
        if _o5399 ~= _o5397 then
          _o5397 = _o5399
          Utility:KillMaidInstance("BallHighlightController")
          local _o5402 = PerceptionLibrary.AddEntityFolder(Services.Workspace, "FootballBalls", {ShowName = true, ShowDistance = _o5399, ShowChams = true, DefaultESPColor = _o5398["Ball_Highlight_Color"].Color}, {ConfirmTarget = function(_o5400)
            return FootballFusionLibrary:IsBallPart(_o5400)
          end, GetPosition = function(_o5401)
              return _o5401.Position
            end, GetName = function()
                return "Football"
              end, GetEntityColor = function()
                  return NonomyLibrary:ReturnFeatures()["Ball_Highlight_Color"].Color
                end})
          Maid.BallHighlightController = _o5402 and _o5402.Disable
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o5380]:CheckBox({Name = "Highlight Carrier", Default = true, Callback = function(_o5403)
  end}, "WriteHere")
  Sections[_o5380]:CheckBox({Name = "Show Ball Distance", Default = true, Callback = function(_o5404)
  end}, "WriteHere")
  Sections[_o5380]:ColorPicker({Name = "Ball Highlight Color", Default = Color3.fromRGB(255, 140, 0), Callback = function(_o5405)
  end}, "WriteHere")
  Sections[_o5380]:ColorPicker({Name = "Carrier Highlight Color", Default = Color3.fromRGB(255, 85, 85), Callback = function(_o5406)
  end}, "WriteHere")
end
_o5214["Games/Football Fusion 3/Features/Receiving Assist.lua"] = function(...)
  local _o5407 = "Receiving Assist"
  Sections[_o5407]:Toggle({Name = "Enable Auto Catch", KeybindEnabled = true, Default = false, Callback = function(_o5408)
    if not _o5408 then
      Utility:KillMaidInstance("AutoCatch")
      return
    end
    local _o5409, _o5410 = {}, -math.huge
    Maid.AutoCatch = Services.RunService.Heartbeat:Connect(function()
      local _o5411, _o5412 = NonomyLibrary:ReturnFeatures(), Services.Players.LocalPlayer.Character
      local _o5413, _o5414 = _o5412 and _o5412:FindFirstChildOfClass("Humanoid"), _o5412 and _o5412:FindFirstChild("HumanoidRootPart")
      if not _o5413 or not _o5414 or _o5413.Health <= 0 or FootballFusionLibrary:IsCarrier(_o5412) then
        return
      end
      local _o5415, _o5416, _o5417, _o5418 = {Mode = _o5411["Catch_Mode"]:GetSelected(), Distance = _o5411["Catch_Distance"]:GetValue(), HandReach = _o5411["Catch_Hand_Reach"]:GetValue(), Timing = _o5411["Catch_Timing"]:GetValue(), MissChance = _o5411["Catch_Miss_Chance"]:GetValue(), DelayMin = _o5411["Catch_Reaction_Delay"]:GetMinimum(), DelayMax = _o5411["Catch_Reaction_Delay"]:GetMaximum(), PingCompensation = _o5411["Catch_Ping_Compensation"].State, AutoJump = _o5411["Jump_For_High_Balls"].State, JumpAbove = _o5411["Jump_Above_Height"]:GetValue()}, _o5411["Catch_Sources"]:GetOptions(), _o5411["Enable_Auto_Swat"].State, os.clock()
      local _o5419, _o5420 = FootballFusionLibrary:IsActionCooling(_o5410, _o5418), FootballFusionLibrary:GetLiveBalls()
      local _o5421 = FootballFusionLibrary:GetRaycastIgnore(_o5420)
      for _o5422, _o5423 in ipairs(_o5420) do
        local _o5424 = FootballFusionLibrary:GetBallSource(_o5423)
        local _o5425 = _o5424 and _o5416[_o5424] and not (_o5417 and _o5424 == "Enemy Passes") and FootballFusionLibrary:PredictBallLanding(_o5423, _o5421)
        if _o5425 and not (_o5424 == "Own Throws" and _o5425.Velocity.Y > 0) then
          local _o5426 = FootballFusionLibrary:GetCatchRoll(_o5409, _o5423, _o5415, _o5418)
          _o5426.Ready = _o5426.Ready or _o5418 + _o5426.Delay
          if not _o5426.Skip and _o5418 >= _o5426.Ready then
            local _o5427 = FootballFusionLibrary:GetCatchWindow(_o5425, _o5413, _o5414, _o5415)
            FootballFusionLibrary:StepCatchJump(_o5425, _o5413, _o5414, _o5415, _o5427, _o5426)
            if _o5427 and not _o5419 then
              FootballFusionLibrary:PressCatch(_o5411["Catch_Method"]:GetSelected())
              _o5410 = _o5418
              return
            end
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5407]:CheckBox({Name = "Catch Ping Compensation", Default = true, Callback = function(_o5428)
  end}, "WriteHere")
  Sections[_o5407]:CheckBox({Name = "Jump For High Balls", Default = true, Callback = function(_o5429)
  end}, "WriteHere")
  Sections[_o5407]:Slider({Name = "Catch Distance", DisplayMethod = "Tenths", Minimum = 2, Maximum = 30, Default = 6, Suffix = " studs", Callback = function(_o5430)
  end}, "WriteHere")
  Sections[_o5407]:Slider({Name = "Catch Hand Reach", DisplayMethod = "Tenths", Minimum = 1, Maximum = 10, Default = 4, Suffix = " studs", Callback = function(_o5431)
  end}, "WriteHere")
  Sections[_o5407]:Slider({Name = "Jump Above Height", DisplayMethod = "Tenths", Minimum = 4, Maximum = 9, Default = 5.5, Suffix = " studs", Callback = function(_o5432)
  end}, "WriteHere")
  Sections[_o5407]:Slider({Name = "Catch Timing", DisplayMethod = "Hundredths", Minimum = 0, Maximum = 0.59999999999999998, Default = 0.19, Suffix = "s", Callback = function(_o5433)
  end}, "WriteHere")
  Sections[_o5407]:Slider({Name = "Catch Miss Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 10, Callback = function(_o5434)
  end}, "WriteHere")
  Sections[_o5407]:RangeSlider({Name = "Catch Reaction Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, DefaultMin = 0.10000000000000001, DefaultMax = 0.29999999999999999, Suffix = "s", Callback = function(_o5435, _o5436)
  end}, "WriteHere")
  Sections[_o5407]:Dropdown({Name = "Catch Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o5437)
  end}, "WriteHere")
  Sections[_o5407]:Dropdown({Name = "Catch Method", Search = false, Multi = false, Required = true, Options = {"Key", "Remote"}, Default = 1, Callback = function(_o5438)
  end}, "WriteHere")
  Sections[_o5407]:Dropdown({Name = "Catch Sources", Search = false, Multi = true, Required = false, Options = {"Team Passes", "Enemy Passes", "Kicks", "Loose Balls", "Own Throws"}, Default = {"Team Passes", "Enemy Passes", "Kicks", "Loose Balls", "Own Throws"}, Callback = function(_o5439)
  end}, "WriteHere")
  Sections[_o5407]:Divider()
  Sections[_o5407]:Toggle({Name = "Enable Catch Reach", KeybindEnabled = true, Default = false, Callback = function(_o5440)
    if not _o5440 then
      Utility:KillMaidInstance("CatchReach")
      Utility:KillMaidInstance("CatchReachInput")
      return
    end
    Maid.CatchReachInput = Services.UserInputService.InputBegan:Connect(function(_o5441, _o5442)
      if _o5441.KeyCode == Enum.KeyCode.C and not _o5442 then
        FootballFusionLibrary:MarkCatchPress()
      end
    end)
    Maid.CatchReach = task.spawn(function()
      local _o5443, _o5444, _o5445, _o5446 = false, false, -math.huge, false
      while NonomyLibrary:ReturnFeatures()["Enable_Catch_Reach"].State do
        local _o5447, _o5448 = NonomyLibrary:ReturnFeatures(), FootballFusionLibrary:GetBallInPlay()
        if _o5448 and not _o5443 then
          _o5444 = math.random(1, 100) <= _o5447["Reach_Chance"]:GetValue()
        end
        _o5443 = _o5448 ~= nil
        if _o5448 and (_o5447["Reach_Mode"]:IsSelected("Blatant") or _o5444 and FootballFusionLibrary:IsCatchPressActive()) and os.clock() - _o5445 >= FootballFusionLibrary.ReachTouchGap then
          local _o5449, _o5450 = FootballFusionLibrary:TouchCatchReach(_o5448, _o5447["Reach_Distance"]:GetValue())
          if _o5449 then
            _o5445 = os.clock()
          elseif _o5450 == "no touch listener" and not _o5446 then
            _o5446 = true
            Utility:Notify(false, "Catch Reach can't help here because the game isn't listening for touches on this ball!")
          end
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o5407]:Slider({Name = "Reach Distance", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 5, Default = 1.5, Suffix = " studs", Callback = function(_o5451)
  end}, "WriteHere")
  Sections[_o5407]:Slider({Name = "Reach Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 75, Callback = function(_o5452)
  end}, "WriteHere")
  Sections[_o5407]:Dropdown({Name = "Reach Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o5453)
  end}, "WriteHere")
  Sections[_o5407]:Divider()
  Sections[_o5407]:Toggle({Name = "Enable Ball Pursuit", KeybindEnabled = true, Default = false, Callback = function(_o5454)
    if not _o5454 then
      Utility:KillMaidInstance("BallPursuit")
      Utility:KillMaidInstance("BallPursuitRestore")
      return
    end
    Utility:KillMaidInstance("BallPursuitRestore")
    local _o5455, _o5456, _o5457 = nil, 0, nil
    Maid.BallPursuitRestore = function()
      pcall(Services.RunService.UnbindFromRenderStep, Services.RunService, FootballFusionLibrary.SteerBindName .. "BallPursuit")
      FootballFusionLibrary:ReleaseSteer("Pursuit")
    end
    Services.RunService:BindToRenderStep(FootballFusionLibrary.SteerBindName .. "BallPursuit", Enum.RenderPriority.Input.Value + 1, function()
      FootballFusionLibrary:StepSteering()
    end)
    Maid.BallPursuit = Services.RunService.PreSimulation:Connect(function(_o5458)
      local _o5459, _o5460 = NonomyLibrary:ReturnFeatures(), Services.Players.LocalPlayer.Character
      local _o5461, _o5462, _o5463, _o5464 = _o5460 and _o5460:FindFirstChildOfClass("Humanoid"), FootballFusionLibrary:GetRootOf(_o5460), os.clock(), false
      if not _o5462 or FootballFusionLibrary:IsCarrier(_o5460) or _o5461.PlatformStand or _o5461.WalkSpeed <= 0 then
        FootballFusionLibrary:ReleaseSteer("Pursuit")
        return
      end
      _o5464, _o5457 = FootballFusionLibrary:IsUserOverriding("Pursuit", _o5461, _o5457, _o5463)
      if _o5464 then
        return
      end
      local _o5465, _o5466 = FootballFusionLibrary:GetReceivableBalls(_o5459["Pursue_Enemy_Passes"].State)
      local _o5467, _o5468 = FootballFusionLibrary:GetFlyingBall(_o5465, _o5466, _o5455), _o5459["Pursuit_Mode"]:IsSelected("Blatant")
      if not _o5467 then
        _o5455 = nil
        FootballFusionLibrary:ReleaseSteer("Pursuit")
        return
      end
      if _o5467.Ball ~= _o5455 then
        _o5455 = _o5467.Ball
        _o5456 = _o5463 + (_o5468 and 0 or FootballFusionLibrary:GetReactionDelay(_o5459["Pursuit_Reaction_Delay"]:GetMinimum(), _o5459["Pursuit_Reaction_Delay"]:GetMaximum()))
      end
      local _o5469 = _o5468 and _o5459["Pursuit_Speed"]:GetValue() or _o5461.WalkSpeed
      local _o5470 = FootballFusionLibrary:PlanCatch(_o5467, _o5460, FootballFusionLibrary.PursuitReach, 0, _o5469)
      local _o5471 = _o5470 and _o5470.Point or _o5467.Landing
      local _o5472 = FootballFusionLibrary:GetFlatDistance(_o5471, _o5462.Position)
      if _o5472 > _o5459["Max_Pursuit_Distance"]:GetValue() or _o5463 < _o5456 or _o5459["Stop_When_Teammate_Closer"].State and FootballFusionLibrary:IsTeammateCloser(_o5471, _o5472) then
        FootballFusionLibrary:ReleaseSteer("Pursuit")
        return
      end
      FootballFusionLibrary:SteerToward("Pursuit", _o5461, _o5462, _o5471, _o5469, _o5468, _o5458, FootballFusionLibrary.CoverageSlowRadius)
    end)
  end}, "WriteHere")
  Sections[_o5407]:CheckBox({Name = "Stop When Teammate Closer", Default = true, Callback = function(_o5473)
  end}, "WriteHere")
  Sections[_o5407]:CheckBox({Name = "Pursue Enemy Passes", Default = false, Callback = function(_o5474)
  end}, "WriteHere")
  Sections[_o5407]:Slider({Name = "Pursuit Speed", DisplayMethod = "Round", Minimum = 16, Maximum = 32, Default = 24, Suffix = " studs/s", Callback = function(_o5475)
  end}, "WriteHere")
  Sections[_o5407]:Slider({Name = "Max Pursuit Distance", DisplayMethod = "Round", Minimum = 10, Maximum = 250, Default = 70, Suffix = " studs", Callback = function(_o5476)
  end}, "WriteHere")
  Sections[_o5407]:RangeSlider({Name = "Pursuit Reaction Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, DefaultMin = 0.20000000000000001, DefaultMax = 0.40000000000000002, Suffix = "s", Callback = function(_o5477, _o5478)
  end}, "WriteHere")
  Sections[_o5407]:Dropdown({Name = "Pursuit Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o5479)
  end}, "WriteHere")
  Sections[_o5407]:Divider()
  Sections[_o5407]:Toggle({Name = "Enable Auto Dive", KeybindEnabled = true, Default = false, Callback = function(_o5480)
    if not _o5480 then
      Utility:KillMaidInstance("AutoDive")
      Utility:KillMaidInstance("AutoDiveRestore")
      return
    end
    Utility:KillMaidInstance("AutoDiveRestore")
    Maid.AutoDiveRestore = function()
      pcall(Services.RunService.UnbindFromRenderStep, Services.RunService, FootballFusionLibrary.SteerBindName .. "AutoDive")
      FootballFusionLibrary:ReleaseSteer("Dive")
    end
    Services.RunService:BindToRenderStep(FootballFusionLibrary.SteerBindName .. "AutoDive", Enum.RenderPriority.Input.Value + 1, function()
      FootballFusionLibrary:StepSteering()
    end)
    Maid.AutoDive = task.spawn(function()
      local _o5481 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Dive"].State do
        local _o5482, _o5483 = NonomyLibrary:ReturnFeatures(), Services.Players.LocalPlayer.Character
        local _o5484, _o5485, _o5486 = _o5483 and _o5483:FindFirstChildOfClass("Humanoid"), FootballFusionLibrary:GetRootOf(_o5483), os.clock()
        for _o5487, _o5488 in pairs(_o5481) do
          if not _o5487.Parent or _o5486 - _o5488 > FootballFusionLibrary.CatchRollExpiry then
            _o5481[_o5487] = nil
          end
        end
        if _o5485 and not FootballFusionLibrary:IsCarrier(_o5483) and not _o5484.PlatformStand and _o5484.WalkSpeed > 0 and FootballFusionLibrary:GetStateValue("Throwable") ~= true then
          local _o5489, _o5490 = FootballFusionLibrary:GetReceivableBalls(false)
          for _o5491, _o5492 in ipairs(_o5489) do
            local _o5493 = FootballFusionLibrary:PredictBallLanding(_o5492, _o5490)
            if _o5493 and _o5481[_o5492] then
              _o5481[_o5492] = _o5486
            elseif _o5493 then
              local _o5494 = FootballFusionLibrary:SolveFallTime(_o5493.Start.Y, _o5493.Velocity.Y, _o5493.Gravity, _o5493.Ground + FootballFusionLibrary.DiveCatchHeight)
              local _o5495 = _o5494 and FootballFusionLibrary:PredictBallPosition(_o5493, _o5494)
              local _o5496 = _o5495 and FootballFusionLibrary:GetFlatDistance(_o5495, _o5485.Position)
              local _o5497 = _o5496 and _o5496 >= _o5482["Auto_Dive_Distance"]:GetMinimum() and _o5496 <= _o5482["Auto_Dive_Distance"]:GetMaximum()
              local _o5498 = _o5497 and not (_o5482["Dive_Only_When_Late"].State and _o5496 <= _o5484.WalkSpeed * _o5494)
              if _o5498 and _o5494 <= math.max(_o5496 - FootballFusionLibrary.DiveReach, 0) / (_o5484.WalkSpeed + FootballFusionLibrary.DiveSpeed) + FootballFusionLibrary.DiveMargin + FootballFusionLibrary.DiveAimTime then
                _o5481[_o5492] = _o5486
                if math.random(1, 100) <= _o5482["Auto_Dive_Chance"]:GetValue() then
                  FootballFusionLibrary:DiveToward(_o5484, _o5485, _o5495)
                  break
                end
              end
            end
          end
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o5407]:CheckBox({Name = "Dive Only When Late", Default = true, Callback = function(_o5499)
  end}, "WriteHere")
  Sections[_o5407]:Slider({Name = "Auto Dive Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 85, Callback = function(_o5500)
  end}, "WriteHere")
  Sections[_o5407]:RangeSlider({Name = "Auto Dive Distance", DisplayMethod = "Tenths", Minimum = 2, Maximum = 20, DefaultMin = 5, DefaultMax = 12, Suffix = " studs", Callback = function(_o5501, _o5502)
  end}, "WriteHere")
end
_o5214["Games/Football Fusion 3/Features/Tackle Assist.lua"] = function(...)
  local _o5503 = "Tackle Assist"
  Sections[_o5503]:Toggle({Name = "Enable Auto Tackle", KeybindEnabled = true, Default = false, Callback = function(_o5504)
    if not _o5504 then
      Utility:KillMaidInstance("AutoTackle")
      Utility:KillMaidInstance("AutoTackleRestore")
      return
    end
    if not FootballFusionLibrary:IsMatch() then
      Utility:Notify(false, "Auto Tackle only acts in a match!")
    end
    Utility:KillMaidInstance("AutoTackleRestore")
    local _o5505 = {}
    Maid.AutoTackleRestore = function()
      pcall(Services.RunService.UnbindFromRenderStep, Services.RunService, FootballFusionLibrary.SteerBindName .. "AutoTackle")
      FootballFusionLibrary:ReleaseSteer("Tackle")
    end
    Services.RunService:BindToRenderStep(FootballFusionLibrary.SteerBindName .. "AutoTackle", Enum.RenderPriority.Input.Value + 1, function()
      FootballFusionLibrary:StepSteering()
    end)
    Maid.AutoTackle = Services.RunService.PreSimulation:Connect(function()
      local _o5506, _o5507 = NonomyLibrary:ReturnFeatures(), Services.Players.LocalPlayer
      local _o5508 = _o5507.Character
      local _o5509, _o5510, _o5511 = _o5508 and _o5508:FindFirstChildOfClass("Humanoid"), FootballFusionLibrary:GetRootOf(_o5508), os.clock()
      if _o5505.AimedAt then
        FootballFusionLibrary:StepTackleDive(_o5509, _o5505, _o5511)
        return
      end
      local _o5512 = FootballFusionLibrary:IsPlayLive() and FootballFusionLibrary:GetEnemyCarrier()
      local _o5513 = _o5512 and FootballFusionLibrary:GetRootOf(_o5512.Character)
      if not _o5510 or not _o5513 or FootballFusionLibrary:IsBenched(_o5507) then
        _o5505.Carrier = nil
        _o5505.ReadyAt = nil
        return
      end
      local _o5514, _o5515 = _o5506["Auto_Tackle_Mode"]:IsSelected("Blatant"), _o5506["Auto_Tackle_Dive_Range"]:GetValue()
      if _o5512 ~= _o5505.Carrier then
        _o5505.Carrier = _o5512
        _o5505.Skip = not _o5514 and math.random(1, 100) <= _o5506["Auto_Tackle_Miss_Chance"]:GetValue()
        _o5505.ReadyAt = nil
      end
      local _o5516 = FootballFusionLibrary:GetFlatDistance(_o5513.Position, _o5510.Position)
      if FootballFusionLibrary:GetTackleBlock(_o5515, _o5505, _o5509, _o5510, _o5513, _o5516) then
        _o5505.ReadyAt = nil
        return
      end
      _o5505.ReadyAt = _o5505.ReadyAt or _o5511 + (_o5514 and 0 or FootballFusionLibrary:GetReactionDelay(_o5506["Auto_Tackle_Reaction_Delay"]:GetMinimum(), _o5506["Auto_Tackle_Reaction_Delay"]:GetMaximum()))
      if _o5511 < _o5505.ReadyAt or _o5516 <= FootballFusionLibrary.TackleContactRange or _o5516 > _o5515 then
        return
      end
      local _o5517 = _o5516 / (_o5509.WalkSpeed + FootballFusionLibrary.DiveSpeed) * _o5506["Auto_Tackle_Lead"]:GetValue() / 100
      local _o5518 = FootballFusionLibrary:GetFlatDirection(_o5510.Position, FootballFusionLibrary:GetCarrierLead(_o5513, _o5517))
      if _o5518 and FootballFusionLibrary:Steer("Tackle", _o5509, _o5518, FootballFusionLibrary.DiveSteerLock) then
        _o5505.Direction = _o5518
        _o5505.AimedAt = _o5511
        _o5505.ReadyAt = nil
      end
    end)
  end}, "WriteHere")
  Sections[_o5503]:Slider({Name = "Auto Tackle Dive Range", DisplayMethod = "Tenths", Minimum = 4, Maximum = 20, Default = 10, Suffix = " studs", Callback = function(_o5519)
  end}, "WriteHere")
  Sections[_o5503]:Slider({Name = "Auto Tackle Lead", DisplayMethod = "Round", Minimum = 0, Maximum = 150, Default = 100, Suffix = "%", Callback = function(_o5520)
  end}, "WriteHere")
  Sections[_o5503]:Slider({Name = "Auto Tackle Miss Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 10, Callback = function(_o5521)
  end}, "WriteHere")
  Sections[_o5503]:RangeSlider({Name = "Auto Tackle Reaction Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, DefaultMin = 0.20000000000000001, DefaultMax = 0.40000000000000002, Suffix = "s", Callback = function(_o5522, _o5523)
  end}, "WriteHere")
  Sections[_o5503]:Dropdown({Name = "Auto Tackle Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o5524)
  end}, "WriteHere")
  Sections[_o5503]:Divider()
  Sections[_o5503]:Toggle({Name = "Enable Tackle Reach", KeybindEnabled = true, Default = false, Callback = function(_o5525)
    if not _o5525 then
      Utility:KillMaidInstance("TackleReach")
      return
    end
    if not FootballFusionLibrary:IsMatch() then
      Utility:Notify(false, "Tackle Reach only acts in a match!")
    end
    Maid.TackleReach = task.spawn(function()
      local _o5526, _o5527, _o5528, _o5529, _o5530 = nil, -math.huge, nil, 0, false
      while NonomyLibrary:ReturnFeatures()["Enable_Tackle_Reach"].State do
        local _o5531, _o5532 = NonomyLibrary:ReturnFeatures(), Services.Players.LocalPlayer
        local _o5533, _o5534 = _o5532.Character, FootballFusionLibrary:IsPlayLive() and FootballFusionLibrary:GetEnemyCarrier()
        local _o5535, _o5536, _o5537, _o5538 = _o5534 and FootballFusionLibrary:GetRootOf(_o5533) and FootballFusionLibrary:GetRootOf(_o5534.Character) and not FootballFusionLibrary:IsBenched(_o5532), math.huge
        local _o5539 = os.clock()
        if _o5528 and _o5539 - _o5528.At >= FootballFusionLibrary.TackleConfirmWindow then
          _o5529 = FootballFusionLibrary:WasTackled(_o5528.Carrier) and 0 or _o5529 + 1
          _o5528 = nil
          if _o5529 >= FootballFusionLibrary.TackleConfirmLimit and not _o5530 then
            _o5530 = true
            Utility:Notify(false, "Tackle Reach is sending tackles, but the server isn't counting them! Try a lower Tackle Range.")
          end
        end
        if _o5535 then
          _o5537, _o5538, _o5536 = FootballFusionLibrary:GetTacklePair(_o5533, _o5534.Character, _o5531["Tackle_Part"]:GetSelected())
        end
        if not _o5537 or _o5536 > _o5531["Tackle_Range"]:GetValue() then
          _o5526 = nil
        else
          _o5526 = _o5526 or FootballFusionLibrary:RollTackle(_o5531["Tackle_Mode"]:IsSelected("Blatant"), _o5531["Tackle_Miss_Chance"]:GetValue(), _o5531["Tackle_Reaction_Delay"]:GetMinimum(), _o5531["Tackle_Reaction_Delay"]:GetMaximum())
          if not _o5526.Skip and _o5539 >= _o5526.Ready and _o5539 - _o5527 >= FootballFusionLibrary.TackleTouchGap then
            _o5527 = _o5539
            if FootballFusionLibrary:SendTackleTouch(_o5537, _o5538, _o5531["Tackle_Method"]:GetSelected()) and not _o5528 then
              _o5528 = {Carrier = _o5534, At = _o5539}
            end
          end
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o5503]:Slider({Name = "Tackle Range", DisplayMethod = "Tenths", Minimum = 2, Maximum = 30, Default = 4, Suffix = " studs", Callback = function(_o5540)
  end}, "WriteHere")
  Sections[_o5503]:Slider({Name = "Tackle Miss Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 10, Callback = function(_o5541)
  end}, "WriteHere")
  Sections[_o5503]:RangeSlider({Name = "Tackle Reaction Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 0.5, DefaultMin = 0.10000000000000001, DefaultMax = 0.20000000000000001, Suffix = "s", Callback = function(_o5542, _o5543)
  end}, "WriteHere")
  Sections[_o5503]:Dropdown({Name = "Tackle Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o5544)
  end}, "WriteHere")
  Sections[_o5503]:Dropdown({Name = "Tackle Method", Search = false, Multi = false, Required = true, Options = {"Touch", "Remote"}, Default = 1, Callback = function(_o5545)
  end}, "WriteHere")
  Sections[_o5503]:Dropdown({Name = "Tackle Part", Search = false, Multi = false, Required = true, Options = {"Closest", "Torso"}, Default = 1, Callback = function(_o5546)
  end}, "WriteHere")
  Sections[_o5503]:Divider()
  Sections[_o5503]:Toggle({Name = "Enable Carrier Chase", KeybindEnabled = true, Default = false, Callback = function(_o5547)
    if not _o5547 then
      Utility:KillMaidInstance("CarrierChase")
      Utility:KillMaidInstance("CarrierChaseRestore")
      return
    end
    if not FootballFusionLibrary:IsMatch() then
      Utility:Notify(false, "Carrier Chase only acts in a match!")
    end
    Utility:KillMaidInstance("CarrierChaseRestore")
    local _o5548 = {}
    Maid.CarrierChaseRestore = function()
      pcall(Services.RunService.UnbindFromRenderStep, Services.RunService, FootballFusionLibrary.SteerBindName .. "CarrierChase")
      FootballFusionLibrary:ReleaseSteer("Chase")
    end
    Services.RunService:BindToRenderStep(FootballFusionLibrary.SteerBindName .. "CarrierChase", Enum.RenderPriority.Input.Value + 1, function()
      FootballFusionLibrary:StepSteering()
    end)
    Maid.CarrierChase = Services.RunService.PreSimulation:Connect(function(_o5549)
      local _o5550 = NonomyLibrary:ReturnFeatures()
      FootballFusionLibrary:PursueStep("Chase", {Mode = _o5550["Chase_Mode"]:GetSelected(), OverrideInput = _o5550["Chase_Overrides_Movement_Keys"].State, Speed = _o5550["Chase_Speed"]:GetValue(), Lead = _o5550["Chase_Lead_Amount"]:GetValue(), MaxDistance = _o5550["Max_Chase_Distance"]:GetValue(), DelayMin = _o5550["Chase_Reaction_Delay"]:GetMinimum(), DelayMax = _o5550["Chase_Reaction_Delay"]:GetMaximum()}, _o5548, _o5549, false)
    end)
  end}, "WriteHere")
  Sections[_o5503]:CheckBox({Name = "Chase Overrides Movement Keys", Default = true, Callback = function(_o5551)
  end}, "WriteHere")
  Sections[_o5503]:Slider({Name = "Chase Speed", DisplayMethod = "Round", Minimum = 16, Maximum = 80, Default = 32, Suffix = " studs/s", Callback = function(_o5552)
  end}, "WriteHere")
  Sections[_o5503]:Slider({Name = "Chase Lead Amount", DisplayMethod = "Round", Minimum = 0, Maximum = 150, Default = 60, Suffix = "%", Callback = function(_o5553)
  end}, "WriteHere")
  Sections[_o5503]:Slider({Name = "Max Chase Distance", DisplayMethod = "Round", Minimum = 10, Maximum = 300, Default = 90, Suffix = " studs", Callback = function(_o5554)
  end}, "WriteHere")
  Sections[_o5503]:RangeSlider({Name = "Chase Reaction Delay", DisplayMethod = "Hundredths", Minimum = 0, Maximum = 1, DefaultMin = 0.14999999999999999, DefaultMax = 0.34999999999999998, Suffix = "s", Callback = function(_o5555, _o5556)
  end}, "WriteHere")
  Sections[_o5503]:Dropdown({Name = "Chase Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o5557)
  end}, "WriteHere")
end
_o5214["Games/Football Fusion 3/Library/DebugLog.lua"] = function(...)
  local _o5558 = {}
  _o5558.Interval = 0.5
  _o5558.MaxSize = 1000000
  _o5558.ProbeLimit = 5
  _o5558.DumpLimit = 40
  _o5558.HiddenFolderMinimum = 10
  _o5558.Probes = 0
  _o5558.Written = 0
  _o5558.Labels = {}
  _o5558.Wrapped = {}
  _o5558.Steps = {"PursueStep"}
  _o5558.Walls = {"LineDownWall", "ScrambleWall", "LineDown", "LineTogo"}
  _o5558.Flags = {"Status", "PlayType", "Throwable", "Thrown", "Fumble"}
  local function _o5559(_o5560)
    local _o5561 = string.format("[%.2f] %s\n", os.clock(), _o5560)
    _o5558.Written = _o5558.Written + #_o5561
    if _o5558.Written > _o5558.MaxSize then
      _o5558.Written = #_o5561
      pcall(writefile, _o5558.Path, "")
    end
    if not pcall(appendfile, _o5558.Path, _o5561) then
      pcall(function()
        writefile(_o5558.Path, (isfile(_o5558.Path) and readfile(_o5558.Path) or "") .. _o5561)
      end)
    end
  end
  local function _o5562(_o5563)
    return string.format("%.2f %.2f %.2f", _o5563.X, _o5563.Y, _o5563.Z)
  end
  local function _o5564(_o5565)
    if typeof(_o5565) ~= "Instance" or not _o5565:IsA("Player") then
      return "none"
    end
    return _o5565.Name .. "/" .. tostring(_o5565.Team)
  end
  local function _o5566(_o5567)
    local _o5568 = Services.Workspace:FindFirstChild(_o5567)
    if not _o5568 or not _o5568:IsA("BasePart") then
      return _o5567 .. " missing"
    end
    return string.format("%s collide %s z %.1f", _o5567, tostring(_o5568.CanCollide), _o5568.Position.Z)
  end
  function _o5558.DescribeState(_o5569)
    local _o5570 = Services.Players.LocalPlayer
    local _o5571 = _o5570.Character
    local _o5572, _o5573, _o5574 = _o5571 and _o5571:FindFirstChildOfClass("Humanoid"), _o5571 and _o5571:FindFirstChild("HumanoidRootPart"), {}
    for _o5575, _o5576 in ipairs(_o5569.Flags) do
      table.insert(_o5574, _o5576 .. " " .. tostring(FootballFusionLibrary:GetStateValue(_o5576)))
    end
    table.insert(_o5574, "carrier " .. _o5564(FootballFusionLibrary:GetStateValue("Carrier")))
    table.insert(_o5574, "qb " .. _o5564(FootballFusionLibrary:GetStateValue("QB")))
    table.insert(_o5574, "me " .. _o5564(_o5570))
    table.insert(_o5574, "match " .. tostring(FootballFusionLibrary:IsMatch()) .. " benched " .. tostring(FootballFusionLibrary:IsBenched(_o5570)))
    table.insert(_o5574, _o5573 and "pos " .. _o5562(_o5573.Position) or "no root")
    if _o5572 then
      table.insert(_o5574, string.format("speed %.1f stand %s move %s", _o5572.WalkSpeed, tostring(_o5572.PlatformStand), _o5562(_o5572.MoveDirection)))
    end
    for _o5577, _o5578 in ipairs(_o5569.Walls) do
      table.insert(_o5574, _o5566(_o5578))
    end
    return table.concat(_o5574, " | ")
  end
  function _o5558.WrapStep(_o5579, _o5580)
    local _o5581 = FootballFusionLibrary[_o5580]
    if _o5579.Wrapped[_o5581] then
      return
    end
    local function _o5589(_o5582, ...)
      local _o5583, _o5584, _o5585 = pcall(_o5581, _o5582, ...)
      local _o5586 = not _o5583 and "ERROR " .. tostring(_o5584) or _o5585 or (_o5584 and "acting" or "idle")
      if _o5579.Labels[_o5580] ~= _o5586 then
        _o5579.Labels[_o5580] = _o5586
        local _o5587, _o5588 = pcall(_o5579.DescribeState, _o5579)
        _o5559(string.format("%s: %s | %s", _o5580, tostring(_o5586), _o5587 and _o5588 or "state unavailable: " .. tostring(_o5588)))
      end
      if not _o5583 then
        error(_o5584, 0)
      end
      return _o5584, _o5585
    end
    _o5579.Wrapped[_o5589] = true
    FootballFusionLibrary[_o5580] = _o5589
  end
  function _o5558.WrapSteer(_o5590)
    local _o5591 = FootballFusionLibrary.Steer
    if _o5590.Wrapped[_o5591] then
      return
    end
    local function _o5601(_o5592, _o5593, _o5594, _o5595, ...)
      local _o5596, _o5597 = _o5594.MoveDirection, _o5591(_o5592, _o5593, _o5594, _o5595, ...)
      if _o5597 and _o5590.Probes < _o5590.ProbeLimit then
        local _o5598 = _o5594.MoveDirection
        _o5590.Probes = _o5590.Probes + 1
        task.spawn(function()
          Services.RunService.Heartbeat:Wait()
          local _o5599 = _o5594.RootPart
          local _o5600 = _o5599 and _o5599.AssemblyLinearVelocity.Magnitude or 0
          _o5559(string.format("MOVE PROBE %s wanted %s | before %s | after call %s | after physics %s | root speed %.1f | controls %s", _o5593, _o5562(_o5595), _o5562(_o5596), _o5562(_o5598), _o5562(_o5594.MoveDirection), _o5600, tostring(_o5592:GetControls() ~= nil)))
        end)
      end
      return _o5597
    end
    _o5590.Wrapped[_o5601] = true
    FootballFusionLibrary.Steer = _o5601
  end
  function _o5558.DescribeFeatures(_o5602)
    local _o5603 = {}
    for _o5604, _o5605 in pairs(NonomyLibrary:ReturnFeatures()) do
      if typeof(_o5605) == "table" and _o5605.State == true then
        table.insert(_o5603, _o5604)
      end
    end
    table.sort(_o5603)
    return table.concat(_o5603, ", ")
  end
  function _o5558.DescribeStateFolder(_o5606)
    local _o5607 = FootballFusionLibrary:GetStateFolder()
    if not _o5607 then
      return "none"
    end
    return _o5607.Parent and _o5607:GetFullName() or "hidden (no parent) " .. _o5607.Name
  end
  function _o5558.DescribeChildren(_o5608, _o5609)
    local _o5610 = {}
    for _o5611, _o5612 in ipairs(_o5609:GetChildren()) do
      if _o5611 > _o5608.DumpLimit then
        break
      end
      table.insert(_o5610, _o5612.Name .. ":" .. _o5612.ClassName)
    end
    return table.concat(_o5610, ", ")
  end
  function _o5558.DescribeHiddenFolders(_o5613)
    local _o5614 = {}
    for _o5615, _o5616 in ipairs(FootballFusionLibrary:GetHiddenInstances()) do
      if #_o5614 >= _o5613.DumpLimit then
        break
      end
      if _o5616:IsA("Folder") and #_o5616:GetChildren() >= _o5613.HiddenFolderMinimum then
        table.insert(_o5614, string.format("%s(%d): %s", _o5616.Name, #_o5616:GetChildren(), _o5613:DescribeChildren(_o5616)))
      end
    end
    return table.concat(_o5614, " || ")
  end
  function _o5558.WriteStateFolder(_o5617, _o5618)
    _o5559("STATE FOLDER: " .. _o5618)
    if _o5618 ~= "none" then
      return
    end
    local _o5619, _o5620 = pcall(_o5617.DescribeChildren, _o5617, Services.ReplicatedStorage)
    local _o5621, _o5622 = pcall(_o5617.DescribeHiddenFolders, _o5617)
    _o5559("STORAGE CHILDREN: " .. tostring(_o5620) .. (_o5619 and "" or " (failed)"))
    _o5559("HIDDEN FOLDERS: " .. tostring(_o5622) .. (_o5621 and "" or " (failed)"))
  end
  function _o5558.Start(_o5623)
    _o5623.Path = Utility:DataPath("Debug.log")
    local _o5624 = isfile(_o5623.Path) and readfile(_o5623.Path) or nil
    if not _o5624 or #_o5624 > _o5623.MaxSize then
      writefile(_o5623.Path, "")
      _o5624 = ""
    end
    _o5623.Written = #_o5624
    _o5559("DEBUG LOG STARTED " .. os.date("%Y-%m-%d %H:%M:%S"))
    if not isfile(_o5623.Path) then
      warn("[Nonomy] Football Fusion 3 debug log could not be created at " .. _o5623.Path)
    end
    _o5559(string.format("PlaceId %d match %s", game.PlaceId, tostring(FootballFusionLibrary:IsMatch())))
    for _o5625, _o5626 in ipairs(_o5623.Steps) do
      if typeof(FootballFusionLibrary[_o5626]) == "function" then
        _o5623:WrapStep(_o5626)
      end
    end
    _o5623:WrapSteer()
    Maid.FootballDebugLoop = task.spawn(function()
      local _o5627, _o5628
      while true do
        local _o5629, _o5630 = pcall(_o5623.DescribeStateFolder, _o5623)
        if _o5629 and _o5630 ~= _o5628 then
          _o5628 = _o5630
          _o5623:WriteStateFolder(_o5630)
        end
        local _o5631, _o5632 = pcall(_o5623.DescribeFeatures, _o5623)
        if _o5631 and _o5632 ~= _o5627 then
          _o5627 = _o5632
          _o5559("FEATURES ON: " .. _o5632)
        end
        task.wait(_o5623.Interval)
      end
    end)
  end
  return _o5558
end
_o5214["Games/Football Fusion 3/Library/FootballFusionLibrary.lua"] = function(...)
  local _o5633 = {}
  _o5633.FlightMinSpeed = 2
  _o5633.FlightMinHeight = 1
  _o5633.ThinWallHeight = 10
  _o5633.ThinWallThickness = 1
  _o5633.ArcSegments = 30
  _o5633.TrackWindow = 1.2
  _o5633.TrackMinSpan = 0.080000000000000002
  _o5633.TrackMinSamples = 4
  _o5633.TrackStillTime = 0.25
  _o5633.TrackMaxSpeed = 600
  _o5633.TrackTimeout = 2
  _o5633.TrackBreakDistance = 4
  _o5633.TrackBreakAge = 0.25
  _o5633.TrackBreakSpeed = 1
  _o5633.TrackPruneDistance = 2.5
  _o5633.LiveTime = 0.5
  _o5633.AttributeLiveChanges = 2
  _o5633.EngineLiveChanges = 3
  _o5633.LaunchTolerance = 3
  _o5633.LaunchToleranceScale = 0.20000000000000001
  _o5633.ClockMinSpeed = 8
  _o5633.ClockMinSpan = 0.080000000000000002
  _o5633.ClockMinSamples = 4
  _o5633.SwitchRatio = 0.69999999999999996
  _o5633.SwitchMargin = 5
  _o5633.CatchStep = 0.016666666666666666
  _o5633.DescentLead = 0.22
  _o5633.CatchCooldown = 1.05
  _o5633.SpotRadius = 0.59999999999999998
  _o5633.DefaultBallGravity = 28
  _o5633.DefaultThrowPower = 60
  _o5633.ThrowMinPower = 15
  _o5633.ThrowMaxPower = 95
  _o5633.ThrowAimDistance = 10000
  _o5633.ThrowStep = 0.033333333333333333
  _o5633.ThrowMaxTime = 8
  _o5633.ThrowBisections = 12
  _o5633.ThrowFirstGuess = 0.5
  _o5633.ThrowGuessRounds = 6
  _o5633.ThrowAltBarFloor = 40
  _o5633.ThrowBindName = "NonomyThrowAimbot"
  _o5633.ThrowMaxPitch = math.rad(80)
  _o5633.ThrowClickHold = 0.34999999999999998
  _o5633.ThrowReturnTolerance = math.rad(0.5)
  _o5633.ReachTouchGap = 0.29999999999999999
  _o5633.ReachPressWindow = 1
  _o5633.PreviewRadius = 2
  _o5633.PreviewSegments = 40
  _o5633.PreviewPlanAge = 0.25
  _o5633.PreviewFallback = 100
  _o5633.PursuitReach = 4
  _o5633.PursuitArrive = 0.5
  _o5633.DiveReach = 4
  _o5633.DiveCatchHeight = 3
  _o5633.DiveSpeed = 23
  _o5633.DiveMargin = 0.10000000000000001
  _o5633.DiveSettle = 0.10000000000000001
  _o5633.BlockLineMargin = 15
  _o5633.BlockCooldown = 1.05
  _o5633.TacklePartNames = {"Torso", "Head", "Left Leg", "Right Leg"}
  _o5633.TackleTouchGap = 0.25
  _o5633.TackleConfirmWindow = 1
  _o5633.TackleConfirmLimit = 3
  _o5633.TackleDiveLock = 2.5
  _o5633.ChaseMaxLead = 1.5
  _o5633.TackleContactRange = 2
  _o5633.TacklePrepRange = 8
  _o5633.DiveAimTime = 0.050000000000000003
  _o5633.DiveConfirmWindow = 0.34999999999999998
  _o5633.DiveRetryDelay = 0.59999999999999998
  _o5633.DiveSteerLock = 0.34999999999999998
  _o5633.SteerInputThreshold = 0.050000000000000003
  _o5633.SteerUserGrace = 0.40000000000000002
  _o5633.SteerMinDistance = 0.10000000000000001
  _o5633.SteerAlignment = 0.98999999999999999
  _o5633.SteerStaleTime = 0.25
  _o5633.SteerBindName = "NonomyFootballSteer"
  _o5633.ControlsRetry = 1
  _o5633.HiddenRetry = 2
  _o5633.StateFolderNames = {"GameState", "Flags"}
  _o5633.FlagMarkers = {"Status", "Carrier", "Throwable"}
  _o5633.GameRemoteName = "CharacterSoundEvent"
  _o5633.FieldWallNames = {"LineDownWall", "ScrambleWall"}
  _o5633.ThrowRankKeys = {"Kept", "Preferred", "InView", "Qualified"}
  _o5633.BoundaryModelName = "Boundaries"
  _o5633.SidelineMinSpeed = 2
  _o5633.RootGroundOffset = 3
  _o5633.JumpKeyHold = 0.050000000000000003
  _o5633.JumpPressDelay = 0.050000000000000003
  _o5633.JumpConfirmFrames = 2
  _o5633.CatchRollExpiry = 1
  _o5633.KickMinAngle = 25
  _o5633.KickMaxAngle = 49
  _o5633.KickAngleGap = 0.033333333333333333
  _o5633.KickAngleTimeout = 3
  _o5633.KickStartLock = 0.59999999999999998
  _o5633.KickBasePower = 69
  _o5633.KickPowerRange = 27.5
  _o5633.KickSpeedScale = 0.74196891191709835
  _o5633.KickGravity = 31.600000000000001
  _o5633.KickMaxGravity = 60
  _o5633.KickCenter = 0.5
  _o5633.KickAccuracyBound = 0.050999999999999997
  _o5633.KickClickHold = 0.050000000000000003
  _o5633.KickClickTimeout = 0.40000000000000002
  _o5633.KickMaxLatency = 2
  _o5633.KickLegitAngleSpread = 3
  _o5633.KickLegitPowerSpread = 0.34999999999999998
  _o5633.KickSectionValues = {0, 0.5, 0.79000000000000004, 1}
  _o5633.KickPowerSections = {Perfect = 4, Strong = 3, Medium = 2, Weak = 1}
  _o5633.IdleTimerScript = "MainGuiScript"
  _o5633.IdleTimerMaxUpvalues = 3
  _o5633.IdleRefreshAfter = 20
  _o5633.IdleMissingWarn = 10
  _o5633.UnbenchGrace = 3
  _o5633.UnbenchRetry = 10
  _o5633.SwatTiming = 0.19
  _o5633.SwatHandReach = 4
  _o5633.CoverageHistory = 1.5
  _o5633.CoverageSlowRadius = 3
  _o5633.FairCatchDecide = 1.5
  _o5633.FairCatchMinLead = 0.59999999999999998
  _o5633.FairCatchAction = "AutoDown"
  _o5633.FairCatchTitle = "Fair Catch"
  local _o5634, _o5635, _o5636, _o5637 = {}, {Flags = nil, FlagsTried = -math.huge, Remote = nil, RemoteTried = -math.huge}, RaycastParams.new(), RaycastParams.new()
  _o5636.FilterType = Enum.RaycastFilterType.Exclude
  _o5636.RespectCanCollide = true
  _o5636.IgnoreWater = true
  _o5637.FilterType = Enum.RaycastFilterType.Include
  local function _o5638(_o5639, _o5640)
    if _o5634[_o5639] then
      return _o5634[_o5639]
    end
    local _o5641, _o5642 = pcall(_o5640)
    if _o5641 and _o5642 then
      _o5634[_o5639] = _o5642
    end
    return _o5634[_o5639]
  end
  function _o5633.GetSharedState(_o5643)
    local _o5644 = Utility:GetHookRegistry()
    _o5644.FootballFusion = _o5644.FootballFusion or {BallTracks = {}, Presses = {}, Steering = {LockedUntil = 0, Forced = false, UpdatedAt = 0, ControlsTried = -math.huge}}
    return _o5644.FootballFusion
  end
  function _o5633.GetLocalSave(_o5645)
    return _o5638("LocalSave", function()
      return require(Services.ReplicatedFirst.LocalSave)
    end)
  end
  function _o5633.DisableErrorConnections(_o5646)
    if typeof(getconnections) ~= "function" then
      return false
    end
    local _o5647, _o5648 = pcall(getconnections, Services.ScriptContext.Error)
    if not _o5647 or typeof(_o5648) ~= "table" then
      return false
    end
    for _o5649, _o5650 in ipairs(_o5648) do
      pcall(function()
        _o5650:Disable()
      end)
    end
    return true
  end
  function _o5633.GetHiddenInstances(_o5651)
    local _o5652, _o5653 = pcall(function()
      return getnilinstances()
    end)
    return _o5652 and typeof(_o5653) == "table" and _o5653 or {}
  end
  function _o5633.IsFlagsFolder(_o5654, _o5655)
    if typeof(_o5655) ~= "Instance" or not _o5655:IsA("Folder") then
      return false
    end
    for _o5656, _o5657 in ipairs(_o5654.FlagMarkers) do
      if not _o5655:FindFirstChild(_o5657) then
        return false
      end
    end
    return true
  end
  function _o5633.FindHiddenFlags(_o5658)
    local _o5659 = os.clock()
    if _o5635.Flags and _o5635.Flags:FindFirstChild(_o5658.FlagMarkers[1]) then
      return _o5635.Flags
    end
    if _o5659 - _o5635.FlagsTried < _o5658.HiddenRetry then
      return nil
    end
    _o5635.Flags = nil
    _o5635.FlagsTried = _o5659
    for _o5660, _o5661 in ipairs(Services.ReplicatedStorage:GetChildren()) do
      if _o5658:IsFlagsFolder(_o5661) then
        _o5635.Flags = _o5661
        return _o5661
      end
    end
    for _o5662, _o5663 in ipairs(_o5658:GetHiddenInstances()) do
      if _o5658:IsFlagsFolder(_o5663) then
        _o5635.Flags = _o5663
        return _o5663
      end
    end
    return nil
  end
  function _o5633.GetFlagsFolder(_o5664)
    for _o5665, _o5666 in ipairs(_o5664.StateFolderNames) do
      local _o5667 = Services.ReplicatedStorage:FindFirstChild(_o5666)
      if _o5667 then
        return _o5667
      end
    end
    if Services.ReplicatedStorage:FindFirstChild("Values") then
      return nil
    end
    return _o5664:FindHiddenFlags()
  end
  function _o5633.IsMatch(_o5668)
    return _o5668:GetFlagsFolder() ~= nil
  end
  function _o5633.GetStateFolder(_o5669)
    return _o5669:GetFlagsFolder() or Services.ReplicatedStorage:FindFirstChild("Values")
  end
  function _o5633.GetStateValue(_o5670, _o5671)
    local _o5672 = _o5670:GetStateFolder()
    local _o5673 = _o5672 and _o5672:FindFirstChild(_o5671)
    if not _o5673 then
      return nil
    end
    return _o5673.Value
  end
  function _o5633.GetCatchAction(_o5674)
    if _o5674:IsMatch() then
      return "catch"
    end
    return "catch "
  end
  function _o5633.GetGameRemote(_o5675)
    local _o5676 = Services.ReplicatedStorage:FindFirstChild("Remotes")
    local _o5677, _o5678 = _o5676 and _o5676:FindFirstChild(_o5675.GameRemoteName), os.clock()
    if _o5677 or _o5635.Remote or _o5678 - _o5635.RemoteTried < _o5675.HiddenRetry then
      return _o5677 or _o5635.Remote
    end
    _o5635.RemoteTried = _o5678
    for _o5679, _o5680 in ipairs(_o5675:GetHiddenInstances()) do
      if _o5680.Name == _o5675.GameRemoteName and _o5680:IsA("RemoteEvent") then
        _o5635.Remote = _o5680
        break
      end
    end
    return _o5635.Remote
  end
  function _o5633.FireGameRemote(_o5681, _o5682, ...)
    local _o5683 = _o5681:GetGameRemote()
    if not _o5683 then
      return false
    end
    _o5683:fireServer(_o5682, ...)
    return true
  end
  function _o5633.GetBallRemote(_o5684, _o5685)
    if not _o5685 then
      return nil
    end
    local _o5686 = _o5685:FindFirstChild("Handle")
    return _o5685:FindFirstChild("RemoteEvent") or _o5686 and _o5686:FindFirstChild("RemoteEvent")
  end
  function _o5633.GetLocalRoot(_o5687)
    local _o5688 = Services.Players.LocalPlayer.Character
    return _o5688 and _o5688:FindFirstChild("HumanoidRootPart")
  end
  function _o5633.GetFlatDistance(_o5689, _o5690, _o5691)
    return Vector3.new(_o5690.X - _o5691.X, 0, _o5690.Z - _o5691.Z).Magnitude
  end
  function _o5633.IsBallPart(_o5692, _o5693)
    return typeof(_o5693) == "Instance" and _o5693:IsA("BasePart") and (_o5693.Name == "Football" or _o5693.Name == "KickerBall")
  end
  function _o5633.GetLiveBalls(_o5694)
    local _o5695, _o5696 = {}, _o5694:GetStateValue("Ball")
    _o5694:PruneBallTracks()
    if typeof(_o5696) == "Instance" and _o5696:IsA("BasePart") then
      table.insert(_o5695, _o5696)
    end
    for _o5697, _o5698 in ipairs(Services.Workspace:GetChildren()) do
      if _o5698 ~= _o5696 and _o5694:IsBallPart(_o5698) then
        table.insert(_o5695, _o5698)
      end
    end
    return _o5695
  end
  function _o5633.IsBallFree(_o5699, _o5700)
    if not _o5700:IsDescendantOf(Services.Workspace) or _o5700:FindFirstAncestorWhichIsA("Tool") then
      return false
    end
    if _o5700.AssemblyRootPart and _o5700.AssemblyRootPart ~= _o5700 then
      return false
    end
    return not (_o5700 == _o5699:GetStateValue("Ball") and _o5699:GetStateValue("Carrier"))
  end
  function _o5633.IsOwnThrow(_o5701, _o5702)
    local _o5703, _o5704 = Services.Players.LocalPlayer, _o5702:FindFirstChild("ThrownBy")
    if _o5704 and _o5704:IsA("ObjectValue") and _o5704.Value then
      return tostring(_o5704.Value) == _o5703.Name
    end
    return _o5701:IsMatch() and _o5701:GetStateValue("Thrown") == true and _o5701:GetStateValue("QB") == _o5703
  end
  function _o5633.GetBallSource(_o5705, _o5706)
    if _o5705:IsOwnThrow(_o5706) then
      return "Own Throws"
    end
    if _o5706.Name == "KickerBall" then
      return "Kicks"
    end
    if not _o5705:IsMatch() then
      return "Team Passes"
    end
    local _o5707 = _o5705:GetStateValue("PlayType")
    if _o5705:GetStateValue("Thrown") == true then
      local _o5708 = _o5705:GetStateValue("QB")
      if typeof(_o5708) == "Instance" and _o5708:IsA("Player") and _o5708.Team ~= Services.Players.LocalPlayer.Team then
        return "Enemy Passes"
      end
      return "Team Passes"
    end
    if _o5707 == "fieldgoal" then
      return nil
    end
    if _o5707 == "kickoff" or _o5707 == "punt" then
      return "Kicks"
    end
    return "Loose Balls"
  end
  function _o5633.CreateTrack(_o5709, _o5710, _o5711)
    return {Samples = {}, Position = _o5710.Position, Moved = -math.huge, Seen = _o5711, Attribute = {Value = _o5710:GetAttribute("v"), Changed = -math.huge, Count = 0}, Engine = {Value = _o5710.AssemblyLinearVelocity, Changed = -math.huge, Count = 0}}
  end
  function _o5633.UpdateTrackSource(_o5712, _o5713, _o5714, _o5715)
    if _o5714 == _o5713.Value then
      return false
    end
    local _o5716 = _o5713.Value
    _o5713.Count = _o5715 - _o5713.Changed <= _o5712.LiveTime and _o5713.Count + 1 or 1
    _o5713.Changed = _o5715
    _o5713.Value = _o5714
    return typeof(_o5716) == "Vector3" and typeof(_o5714) == "Vector3" and _o5712:GetFlatDistance(_o5716, _o5714) > _o5712.TrackBreakSpeed
  end
  function _o5633.GetLiveSource(_o5717, _o5718, _o5719, _o5720)
    if typeof(_o5718.Value) ~= "Vector3" or _o5718.Count < _o5719 or _o5720 - _o5718.Changed > _o5717.LiveTime then
      return nil
    end
    return _o5718.Value
  end
  function _o5633.ResetTrack(_o5721, _o5722)
    table.clear(_o5722.Samples)
    _o5722.Estimate = nil
  end
  function _o5633.GetTrackDeviation(_o5723, _o5724, _o5725, _o5726)
    local _o5727 = _o5724.Velocity
    local _o5728, _o5729, _o5730 = Vector3.new(_o5727.X, 0, _o5727.Z).Magnitude, _o5725 - _o5724.Position, _o5726
    if _o5728 >= _o5723.ClockMinSpeed then
      _o5730 = (_o5729.X * _o5727.X + _o5729.Z * _o5727.Z) / (_o5728 * _o5728)
    end
    local _o5731 = _o5724.Position + _o5727 * _o5730 - Vector3.new(0, _o5724.Gravity * _o5730 * _o5730 / 2, 0)
    return (_o5725 - _o5731).Magnitude
  end
  function _o5633.IsTrackBreak(_o5732, _o5733, _o5734, _o5735)
    local _o5736 = _o5733.Estimate
    if not _o5736 or _o5735 - _o5736.Time > _o5732.TrackBreakAge then
      return false
    end
    return _o5732:GetTrackDeviation(_o5736, _o5734, _o5735 - _o5736.Sample.Time) > _o5732.TrackBreakDistance
  end
  function _o5633.FitSamples(_o5737, _o5738, _o5739, _o5740, _o5741)
    local _o5742, _o5743, _o5744, _o5745, _o5746, _o5747 = _o5738[_o5740], _o5740 - _o5739 + 1, 0, 0, Vector3.zero, Vector3.zero
    for _o5748 = _o5739, _o5740 do
      local _o5749 = _o5738[_o5748]
      local _o5750 = _o5749.Time - _o5742.Time
      local _o5751 = _o5749.Position - _o5742.Position + Vector3.new(0, _o5741 * _o5750 * _o5750 / 2, 0)
      _o5744 = _o5744 + _o5750
      _o5745 = _o5745 + _o5750 * _o5750
      _o5746 = _o5746 + _o5751
      _o5747 = _o5747 + _o5751 * _o5750
    end
    local _o5752 = _o5743 * _o5745 - _o5744 * _o5744
    if _o5752 <= 0 then
      return nil
    end
    return (_o5747 * _o5743 - _o5746 * _o5744) / _o5752
  end
  function _o5633.PruneTrackStart(_o5753, _o5754, _o5755)
    local _o5756, _o5757 = _o5754.Samples, _o5753.TrackMinSamples
    while #_o5756 >= _o5757 do
      local _o5758 = _o5753:FitSamples(_o5756, 2, _o5757, _o5755)
      if not _o5758 then
        return
      end
      local _o5759 = _o5756[1].Time - _o5756[_o5757].Time
      local _o5760 = _o5756[_o5757].Position + _o5758 * _o5759 - Vector3.new(0, _o5755 * _o5759 * _o5759 / 2, 0)
      if (_o5756[1].Position - _o5760).Magnitude <= _o5753.TrackPruneDistance then
        return
      end
      table.remove(_o5756, 1)
    end
  end
  function _o5633.AddTrackSample(_o5761, _o5762, _o5763, _o5764, _o5765)
    local _o5766 = _o5762.Samples
    local _o5767 = _o5766[#_o5766]
    if _o5767 and ((_o5763 - _o5767.Position).Magnitude > _o5761.TrackMaxSpeed * math.max(_o5764 - _o5767.Time, 0.016666666666666666) or _o5761:IsTrackBreak(_o5762, _o5763, _o5764)) then
      _o5761:ResetTrack(_o5762)
    end
    table.insert(_o5766, {Time = _o5764, Position = _o5763})
    while _o5764 - _o5766[1].Time > _o5761.TrackWindow do
      table.remove(_o5766, 1)
    end
    _o5761:PruneTrackStart(_o5762, _o5765)
  end
  function _o5633.TrackBall(_o5768, _o5769)
    local _o5770, _o5771 = os.clock(), _o5768:GetSharedState().BallTracks
    local _o5772 = _o5771[_o5769]
    if not _o5772 or _o5770 - _o5772.Seen > _o5768.TrackWindow then
      _o5772 = _o5768:CreateTrack(_o5769, _o5770)
      _o5771[_o5769] = _o5772
    end
    local _o5773 = _o5769.Position
    _o5772.Seen = _o5770
    if _o5768:UpdateTrackSource(_o5772.Attribute, _o5769:GetAttribute("v"), _o5770) then
      _o5768:ResetTrack(_o5772)
    end
    _o5768:UpdateTrackSource(_o5772.Engine, _o5769.AssemblyLinearVelocity, _o5770)
    if not _o5768:IsBallFree(_o5769) then
      _o5768:ResetTrack(_o5772)
      _o5772.Position = _o5773
      return _o5772
    end
    local _o5774 = (_o5773 - _o5772.Position).Magnitude > 0.001
    if _o5774 then
      _o5772.Position = _o5773
      _o5772.Moved = _o5770
    end
    if _o5774 or #_o5772.Samples == 0 then
      _o5768:AddTrackSample(_o5772, _o5773, _o5770, _o5768:GetBallGravity(_o5769))
    end
    return _o5772
  end
  function _o5633.PruneBallTracks(_o5775)
    local _o5776, _o5777 = os.clock(), _o5775:GetSharedState().BallTracks
    for _o5778, _o5779 in pairs(_o5777) do
      if not _o5778.Parent or _o5776 - _o5779.Seen > _o5775.TrackTimeout then
        _o5777[_o5778] = nil
      end
    end
  end
  function _o5633.MeasureBallVelocity(_o5780, _o5781, _o5782)
    local _o5783 = _o5781.Samples
    local _o5784 = #_o5783
    if _o5784 < _o5780.TrackMinSamples or _o5783[_o5784].Time - _o5783[1].Time < _o5780.TrackMinSpan then
      return nil
    end
    return _o5780:FitSamples(_o5783, 1, _o5784, _o5782)
  end
  function _o5633.GetLaunchVelocity(_o5785, _o5786, _o5787)
    local _o5788 = _o5786.Engine.Value
    if typeof(_o5788) ~= "Vector3" or not _o5787 then
      return nil
    end
    local _o5789, _o5790 = Vector3.new(_o5788.X, 0, _o5788.Z), Vector3.new(_o5787.X, 0, _o5787.Z)
    local _o5791 = _o5789.Magnitude
    if _o5791 < _o5785.FlightMinSpeed or (_o5789 - _o5790).Magnitude > _o5785.LaunchTolerance + _o5791 * _o5785.LaunchToleranceScale then
      return nil
    end
    return _o5789
  end
  function _o5633.FitVerticalVelocity(_o5792, _o5793, _o5794, _o5795)
    local _o5796 = Vector3.new(_o5794.X, 0, _o5794.Z).Magnitude
    if _o5796 < _o5792.ClockMinSpeed then
      return nil
    end
    local _o5797 = _o5793.Samples
    local _o5798, _o5799, _o5800, _o5801, _o5802, _o5803, _o5804 = _o5797[#_o5797].Position, 0, 0, 0, 0, 0, 0
    for _o5805, _o5806 in ipairs(_o5797) do
      local _o5807 = _o5806.Position - _o5798
      local _o5808 = (_o5807.X * _o5794.X + _o5807.Z * _o5794.Z) / (_o5796 * _o5796)
      if _o5808 >= -_o5792.TrackWindow then
        local _o5809 = _o5807.Y + _o5795 * _o5808 * _o5808 / 2
        _o5799 = _o5799 + 1
        _o5800 = math.min(_o5800, _o5808)
        _o5801 = _o5801 + _o5808
        _o5802 = _o5802 + _o5808 * _o5808
        _o5803 = _o5803 + _o5809
        _o5804 = _o5804 + _o5809 * _o5808
      end
    end
    local _o5810 = _o5799 * _o5802 - _o5801 * _o5801
    if _o5799 < _o5792.ClockMinSamples or -_o5800 < _o5792.ClockMinSpan or _o5810 <= 0 then
      return nil
    end
    local _o5811 = (_o5799 * _o5804 - _o5801 * _o5803) / _o5810
    return _o5811, _o5798.Y + (_o5803 - _o5811 * _o5801) / _o5799
  end
  function _o5633.EstimateBallState(_o5812, _o5813)
    local _o5814, _o5815 = _o5812:TrackBall(_o5813), os.clock()
    local _o5816 = _o5814.Samples[#_o5814.Samples]
    if not _o5816 or _o5815 - _o5814.Moved > _o5812.TrackStillTime then
      return {Position = _o5813.Position, Velocity = Vector3.zero, Source = "still"}
    end
    local _o5817, _o5818, _o5819 = _o5814.Estimate, _o5812:GetLiveSource(_o5814.Attribute, _o5812.AttributeLiveChanges, _o5815), _o5812:GetLiveSource(_o5814.Engine, _o5812.EngineLiveChanges, _o5815)
    if _o5817 and _o5817.Sample == _o5816 and _o5817.Attribute == _o5818 and _o5817.Engine == _o5819 then
      return _o5817
    end
    local _o5820 = _o5812:GetBallGravity(_o5813)
    local _o5821 = _o5812:MeasureBallVelocity(_o5814, _o5820)
    local _o5822 = not _o5818 and not _o5819 and _o5812:GetLaunchVelocity(_o5814, _o5821)
    local _o5823, _o5824, _o5825, _o5826 = _o5818 or _o5819 or _o5822 or _o5821, _o5818 and "attribute" or (_o5819 and "engine" or (_o5822 and "launch" or "measured")), _o5816.Position, nil
    if _o5823 then
      local _o5827, _o5828 = _o5812:FitVerticalVelocity(_o5814, _o5823, _o5820)
      if _o5827 then
        _o5825 = Vector3.new(_o5825.X, _o5828, _o5825.Z)
        _o5826 = Vector3.new(_o5823.X, _o5827, _o5823.Z)
        _o5824 = _o5824 .. "+clock"
      elseif _o5821 then
        _o5826 = Vector3.new(_o5823.X, _o5821.Y, _o5823.Z)
        _o5824 = _o5824 .. "+time"
      end
    end
    _o5826 = _o5826 or _o5818 or _o5819
    if not _o5826 then
      return nil, "measuring"
    end
    _o5814.Estimate = {Sample = _o5816, Attribute = _o5818, Engine = _o5819, Time = _o5815, Position = _o5825, Velocity = _o5826, Gravity = _o5820, Source = _o5824}
    return _o5814.Estimate
  end
  function _o5633.GetBallVelocity(_o5829, _o5830)
    local _o5831 = _o5829:EstimateBallState(_o5830)
    return _o5831 and _o5831.Velocity or Vector3.zero
  end
  function _o5633.GetBallGravity(_o5832, _o5833)
    local _o5834 = _o5833:FindFirstChild("Configuration")
    local _o5835 = _o5834 and _o5834:FindFirstChild("Gravity")
    if _o5835 and _o5835:IsA("NumberValue") and _o5835.Value ~= 0 then
      return math.abs(_o5835.Value)
    end
    local _o5836, _o5837 = _o5833:FindFirstChildOfClass("BodyForce"), _o5833.AssemblyMass
    if _o5836 and _o5837 > 0 and _o5836.Force.Y > 0 then
      local _o5838 = Services.Workspace.Gravity - _o5836.Force.Y / _o5837
      if _o5838 > 0 then
        return _o5838
      end
    end
    return Services.Workspace.Gravity
  end
  function _o5633.IsThinWall(_o5839, _o5840)
    local _o5841 = _o5840.Size
    return _o5841.Y >= _o5839.ThinWallHeight and math.min(_o5841.X, _o5841.Z) <= _o5839.ThinWallThickness
  end
  function _o5633.GetGroundHeight(_o5842, _o5843, _o5844)
    local _o5845
    _o5636.FilterDescendantsInstances = _o5844
    for _o5846 = 1, 4 do
      _o5845 = Services.Workspace:Raycast(_o5843, Vector3.new(0, -1000, 0), _o5636)
      if not _o5845 or not _o5842:IsThinWall(_o5845.Instance) then
        break
      end
      _o5636:AddToFilter(_o5845.Instance)
    end
    return _o5845 and _o5845.Position.Y or nil
  end
  function _o5633.GetRaycastIgnore(_o5847, _o5848)
    local _o5849 = {}
    for _o5850, _o5851 in ipairs(Services.Players:GetPlayers()) do
      if _o5851.Character then
        table.insert(_o5849, _o5851.Character)
      end
    end
    for _o5852, _o5853 in ipairs(_o5848) do
      table.insert(_o5849, _o5853)
    end
    return _o5849
  end
  function _o5633.SolveFallTime(_o5854, _o5855, _o5856, _o5857, _o5858)
    local _o5859 = _o5856 * _o5856 + 2 * _o5857 * (_o5855 - _o5858)
    if _o5857 <= 0 or _o5859 < 0 then
      return nil
    end
    local _o5860 = (_o5856 + math.sqrt(_o5859)) / _o5857
    if _o5860 <= 0 then
      return nil
    end
    return _o5860
  end
  function _o5633.PredictBallPosition(_o5861, _o5862, _o5863)
    return _o5862.Start + _o5862.Velocity * _o5863 + Vector3.new(0, -_o5862.Gravity * _o5863 * _o5863 / 2, 0)
  end
  function _o5633.GetBallVelocityAt(_o5864, _o5865, _o5866)
    return _o5865.Velocity - Vector3.new(0, _o5865.Gravity * _o5866, 0)
  end
  function _o5633.PredictBallLanding(_o5867, _o5868, _o5869)
    if not _o5867:IsBallFree(_o5868) then
      return nil, "held"
    end
    local _o5870, _o5871 = _o5867:EstimateBallState(_o5868)
    if not _o5870 then
      return nil, _o5871
    end
    local _o5872 = _o5870.Velocity
    if _o5872.Magnitude < _o5867.FlightMinSpeed then
      return nil, "slow"
    end
    local _o5873, _o5874 = _o5870.Position, math.min(_o5868.Size.X, _o5868.Size.Y, _o5868.Size.Z) / 2
    local _o5875 = _o5867:GetGroundHeight(_o5873, _o5869)
    if not _o5875 then
      return nil, "no ground"
    end
    if _o5873.Y - _o5875 - _o5874 < _o5867.FlightMinHeight then
      return nil, "on ground"
    end
    local _o5876 = {Ball = _o5868, Start = _o5873, Velocity = _o5872, Gravity = _o5870.Gravity or _o5867:GetBallGravity(_o5868), Ground = _o5875, Source = _o5870.Source}
    _o5876.Time = _o5867:SolveFallTime(_o5873.Y, _o5872.Y, _o5876.Gravity, _o5875 + _o5874)
    if not _o5876.Time then
      return nil, "no landing"
    end
    _o5876.Landing = _o5867:PredictBallPosition(_o5876, _o5876.Time)
    local _o5877 = Vector3.new(_o5876.Landing.X, math.max(_o5873.Y, _o5876.Landing.Y + 2), _o5876.Landing.Z)
    local _o5878 = _o5867:GetGroundHeight(_o5877, _o5869)
    if _o5878 and math.abs(_o5878 - _o5875) > 0.050000000000000003 then
      local _o5879 = _o5867:SolveFallTime(_o5873.Y, _o5872.Y, _o5876.Gravity, _o5878 + _o5874)
      if _o5879 then
        _o5876.Ground = _o5878
        _o5876.Time = _o5879
        _o5876.Landing = _o5867:PredictBallPosition(_o5876, _o5879)
      end
    end
    return _o5876
  end
  function _o5633.GetFlyingBall(_o5880, _o5881, _o5882, _o5883)
    local _o5884, _o5885, _o5886, _o5887, _o5888, _o5889 = _o5880:GetLocalRoot(), _o5880:GetStateValue("Ball"), nil, math.huge, nil, math.huge
    for _o5890, _o5891 in ipairs(_o5881) do
      local _o5892 = _o5880:PredictBallLanding(_o5891, _o5882)
      if _o5892 and _o5891 == _o5885 then
        return _o5892
      end
      if _o5892 then
        local _o5893 = _o5884 and _o5880:GetFlatDistance(_o5892.Landing, _o5884.Position) or 0
        if _o5891 == _o5883 then
          _o5888 = _o5892
          _o5889 = _o5893
        end
        if _o5893 < _o5887 then
          _o5886 = _o5892
          _o5887 = _o5893
        end
      end
    end
    if _o5888 and _o5887 >= _o5889 * _o5880.SwitchRatio - _o5880.SwitchMargin then
      return _o5888
    end
    return _o5886
  end
  function _o5633.GetJumpProfile(_o5894, _o5895, _o5896)
    local _o5897 = _o5895.RigType == Enum.HumanoidRigType.R6 and _o5895.Parent:FindFirstChild("Left Leg")
    local _o5898, _o5899 = (_o5897 and _o5897.Size.Y or _o5895.HipHeight) + _o5896.Size.Y / 2, Services.Workspace.Gravity
    local _o5900 = _o5895.UseJumpPower and _o5895.JumpPower * _o5895.JumpPower / (2 * _o5899) or _o5895.JumpHeight
    return _o5898, _o5900
  end
  function _o5633.GetCatchLead(_o5901, _o5902, _o5903, _o5904)
    local _o5905 = _o5903
    if _o5902.Magnitude > 0 then
      _o5905 = _o5905 - _o5902.Unit.Y * _o5901.DescentLead
    end
    if _o5904 then
      _o5905 = _o5905 + Utility:GetPing() / 2000
    end
    return math.max(_o5905, 0)
  end
  function _o5633.PlanCatch(_o5906, _o5907, _o5908, _o5909, _o5910, _o5911)
    local _o5912, _o5913 = _o5908 and _o5908:FindFirstChildOfClass("Humanoid"), _o5908 and _o5908:FindFirstChild("HumanoidRootPart")
    if not _o5912 or not _o5913 then
      return nil
    end
    local _o5914, _o5915 = _o5906:GetJumpProfile(_o5912, _o5913)
    local _o5916 = _o5914 + _o5909
    local _o5917, _o5918, _o5919 = _o5916 + _o5915, _o5913.Position, math.ceil(_o5907.Time / _o5906.CatchStep)
    for _o5920 = 0, _o5919 do
      local _o5921 = math.min(_o5920 * _o5906.CatchStep, _o5907.Time)
      local _o5922 = _o5906:PredictBallPosition(_o5907, _o5921)
      local _o5923 = _o5922.Y - _o5907.Ground
      if _o5923 <= _o5917 and _o5906:GetFlatDistance(_o5922, _o5918) <= _o5910 + (_o5911 or _o5912.WalkSpeed) * _o5921 then
        return {Time = _o5921, Point = _o5922, Jump = _o5923 > _o5916}
      end
    end
    return nil
  end
  function _o5633.CreateLandingMarker(_o5924)
    local _o5925, _o5926, _o5927, _o5928, _o5929, _o5930, _o5931, _o5932 = Instance.new("Folder"), Instance.new("CylinderHandleAdornment"), Instance.new("BillboardGui"), Instance.new("TextLabel"), Instance.new("SphereHandleAdornment"), Instance.new("BillboardGui"), Instance.new("TextLabel"), {}
    _o5925.Name = "LandingMarker"
    _o5926.Name = "Marker"
    _o5926.Adornee = Services.Workspace.Terrain
    _o5926.AlwaysOnTop = true
    _o5926.Height = 0.10000000000000001
    _o5926.Transparency = 0.34999999999999998
    _o5926.Visible = false
    _o5926.Parent = _o5925
    for _o5933 = 1, _o5924.ArcSegments do
      local _o5934 = Instance.new("CylinderHandleAdornment")
      _o5934.Name = "Arc"
      _o5934.Adornee = Services.Workspace.Terrain
      _o5934.AlwaysOnTop = true
      _o5934.Radius = 0.10000000000000001
      _o5934.Transparency = 0.25
      _o5934.Visible = false
      _o5934.Parent = _o5925
      table.insert(_o5932, _o5934)
    end
    _o5927.Name = "Billboard"
    _o5927.Adornee = Services.Workspace.Terrain
    _o5927.AlwaysOnTop = true
    _o5927.LightInfluence = 0
    _o5927.Size = UDim2.fromOffset(80, 28)
    _o5927.Enabled = false
    _o5927.Parent = _o5925
    _o5928.BackgroundTransparency = 1
    _o5928.Size = UDim2.fromScale(1, 1)
    _o5928.Font = Enum.Font.GothamBold
    _o5928.TextSize = 18
    _o5928.TextStrokeTransparency = 0.40000000000000002
    _o5928.Parent = _o5927
    _o5929.Name = "Spot"
    _o5929.Adornee = Services.Workspace.Terrain
    _o5929.AlwaysOnTop = true
    _o5929.Radius = _o5924.SpotRadius
    _o5929.Transparency = 0.14999999999999999
    _o5929.Visible = false
    _o5929.Parent = _o5925
    _o5930.Name = "SpotBillboard"
    _o5930.Adornee = Services.Workspace.Terrain
    _o5930.AlwaysOnTop = true
    _o5930.LightInfluence = 0
    _o5930.Size = UDim2.fromOffset(130, 28)
    _o5930.Enabled = false
    _o5930.Parent = _o5925
    _o5931.BackgroundTransparency = 1
    _o5931.Size = UDim2.fromScale(1, 1)
    _o5931.Font = Enum.Font.GothamBold
    _o5931.TextSize = 18
    _o5931.TextStrokeTransparency = 0.40000000000000002
    _o5931.Parent = _o5930
    _o5925.Parent = gethui()
    return {Folder = _o5925, Marker = _o5926, Segments = _o5932, Billboard = _o5927, Label = _o5928, Spot = _o5929, SpotBillboard = _o5930, SpotLabel = _o5931, Destroy = function(_o5935)
      _o5935.Folder:Destroy()
    end}
  end
  function _o5633.HideCatchSpot(_o5936, _o5937)
    _o5937.Spot.Visible = false
    _o5937.SpotBillboard.Enabled = false
  end
  function _o5633.HideLandingMarker(_o5938, _o5939)
    _o5939.Marker.Visible = false
    _o5939.Billboard.Enabled = false
    for _o5940, _o5941 in ipairs(_o5939.Segments) do
      _o5941.Visible = false
    end
    _o5938:HideCatchSpot(_o5939)
  end
  function _o5633.UpdateCatchSpot(_o5942, _o5943, _o5944, _o5945)
    local _o5946 = _o5945.ShowSpot or _o5945.ShowTimer
    if not _o5946 or _o5942:IsOwnThrow(_o5944.Ball) and _o5944.Velocity.Y > 0 then
      _o5942:HideCatchSpot(_o5943)
      return
    end
    local _o5947 = _o5942:PlanCatch(_o5944, Services.Players.LocalPlayer.Character, _o5945.HandReach, _o5945.CatchRange)
    if not _o5947 then
      _o5942:HideCatchSpot(_o5943)
      return
    end
    local _o5948, _o5949, _o5950 = Vector3.new(_o5947.Point.X, _o5944.Ground + _o5942.SpotRadius, _o5947.Point.Z), _o5947.Time - _o5942:GetCatchLead(_o5942:GetBallVelocityAt(_o5944, _o5947.Time), _o5945.JumpTiming, false), _o5947.Jump and "JUMP" or "CATCH"
    _o5943.Spot.CFrame = CFrame.new(_o5948)
    _o5943.Spot.Color3 = _o5945.SpotColor
    _o5943.Spot.Visible = _o5945.ShowSpot
    _o5943.SpotBillboard.StudsOffsetWorldSpace = _o5948 + Vector3.new(0, 4, 0)
    _o5943.SpotLabel.Text = _o5949 > 0 and string.format("%s %.2fs", _o5950, _o5949) or _o5950 .. "!"
    _o5943.SpotLabel.TextColor3 = _o5945.SpotColor
    _o5943.SpotBillboard.Enabled = _o5945.ShowTimer
  end
  function _o5633.UpdateLandingMarker(_o5951, _o5952, _o5953)
    local _o5954 = _o5951:GetLiveBalls()
    local _o5955 = _o5951:GetFlyingBall(_o5954, _o5951:GetRaycastIgnore(_o5954), _o5952.Ball)
    _o5952.Ball = _o5955 and _o5955.Ball
    if not _o5955 then
      _o5951:HideLandingMarker(_o5952)
      return
    end
    local _o5956, _o5957 = Vector3.new(_o5955.Landing.X, _o5955.Ground + 0.050000000000000003, _o5955.Landing.Z), _o5955.Start
    _o5952.Marker.CFrame = CFrame.new(_o5956) * CFrame.Angles(math.pi / 2, 0, 0)
    _o5952.Marker.Radius = _o5953.Size / 2
    _o5952.Marker.Color3 = _o5953.Color
    _o5952.Marker.Visible = true
    for _o5958, _o5959 in ipairs(_o5952.Segments) do
      local _o5960 = _o5951:PredictBallPosition(_o5955, _o5955.Time * _o5958 / #_o5952.Segments)
      _o5959.CFrame = CFrame.lookAt((_o5957 + _o5960) / 2, _o5960)
      _o5959.Height = (_o5960 - _o5957).Magnitude
      _o5959.Color3 = _o5953.Color
      _o5959.Visible = _o5953.ShowArc
      _o5957 = _o5960
    end
    _o5952.Billboard.StudsOffsetWorldSpace = _o5956 + Vector3.new(0, 2.5, 0)
    _o5952.Label.Text = string.format("%.1fs", _o5955.Time)
    _o5952.Label.TextColor3 = _o5953.Color
    _o5952.Billboard.Enabled = _o5953.ShowTime
    _o5951:UpdateCatchSpot(_o5952, _o5955, _o5953)
  end
  function _o5633.IsCarrier(_o5961, _o5962)
    local _o5963 = _o5961:GetStateFolder()
    local _o5964 = _o5963 and _o5963:FindFirstChild("Carrier")
    if _o5964 and _o5964:IsA("ObjectValue") then
      local _o5965 = _o5964.Value
      return typeof(_o5965) == "Instance" and _o5965:IsA("Player") and _o5965.Character == _o5962
    end
    return _o5962:FindFirstChild("Football") ~= nil
  end
  function _o5633.CanJump(_o5966, _o5967)
    return _o5967:GetStateEnabled(Enum.HumanoidStateType.Jumping) and not _o5967.PlatformStand and _o5967.FloorMaterial ~= Enum.Material.Air
  end
  function _o5633.GetCatchWindow(_o5968, _o5969, _o5970, _o5971, _o5972)
    local _o5973 = _o5968:GetCatchLead(_o5969.Velocity, _o5972.Timing, _o5972.PingCompensation)
    local _o5974 = math.min(_o5973, _o5969.Time)
    local _o5975, _o5976 = _o5968:PredictBallPosition(_o5969, _o5974), _o5971.AssemblyLinearVelocity
    local _o5977 = _o5971.Position + Vector3.new(_o5976.X, 0, _o5976.Z) * _o5974
    local _o5978 = _o5968:GetFlatDistance(_o5975, _o5977)
    if _o5978 > _o5972.Distance then
      return nil
    end
    local _o5979, _o5980 = _o5968:GetJumpProfile(_o5970, _o5971)
    local _o5981, _o5982, _o5983 = _o5975.Y - _o5969.Ground, _o5979 + _o5972.HandReach, _o5970.FloorMaterial == Enum.Material.Air
    if _o5983 then
      local _o5984 = _o5971.Position.Y - _o5969.Ground + _o5976.Y * _o5974 - Services.Workspace.Gravity * _o5974 * _o5974 / 2
      _o5982 = math.max(_o5982, _o5984 + _o5972.HandReach)
    end
    if _o5981 <= _o5982 then
      return {Jump = false, Distance = _o5978, Height = _o5981, Lead = _o5973}
    end
    if _o5972.AutoJump and not _o5983 and _o5981 <= _o5982 + _o5980 and _o5968:CanJump(_o5970) then
      return {Jump = true, Distance = _o5978, Height = _o5981, Lead = _o5973}
    end
    return nil
  end
  function _o5633.GetBallArrival(_o5985, _o5986, _o5987)
    local _o5988, _o5989 = _o5987.AssemblyLinearVelocity, _o5986.Start - _o5987.Position
    local _o5990, _o5991 = Vector3.new(_o5989.X, 0, _o5989.Z), Vector3.new(_o5986.Velocity.X - _o5988.X, 0, _o5986.Velocity.Z - _o5988.Z)
    local _o5992, _o5993 = _o5991:Dot(_o5991), _o5986.Time
    if _o5992 > 0 then
      _o5993 = math.clamp(-_o5990:Dot(_o5991) / _o5992, 0, _o5986.Time)
    end
    return _o5993, (_o5990 + _o5991 * _o5993).Magnitude, _o5985:PredictBallPosition(_o5986, _o5993).Y - _o5986.Ground
  end
  function _o5633.GetJumpRiseTime(_o5994, _o5995, _o5996)
    local _o5997 = Services.Workspace.Gravity
    local _o5998 = 2 * _o5997 * _o5995
    return (math.sqrt(_o5998) - math.sqrt(math.max(_o5998 - 2 * _o5997 * _o5996, 0))) / _o5997
  end
  function _o5633.WantsCatchJump(_o5999, _o6000, _o6001, _o6002, _o6003, _o6004)
    if _o6004 and _o6004.Jump then
      return true
    end
    local _o6005, _o6006, _o6007 = _o5999:GetBallArrival(_o6000, _o6002)
    local _o6008, _o6009 = _o5999:GetJumpProfile(_o6001, _o6002)
    if _o6005 <= 0 or _o6006 > _o6003.Distance or _o6007 <= _o6003.JumpAbove or _o6007 > _o6008 + _o6003.HandReach + _o6009 then
      return false
    end
    local _o6010, _o6011 = _o6003.PingCompensation and Utility:GetPing() / 2000 or 0, _o5999:GetJumpRiseTime(_o6009, math.min(_o6007 - _o6003.JumpAbove, _o6009))
    return _o6005 <= math.min(_o6011 + _o5999.JumpPressDelay, _o5999:GetJumpRiseTime(_o6009, _o6009)) + _o6010
  end
  function _o5633.PressJump(_o6012, _o6013)
    task.spawn(function()
      Utility:SendKey("Space", _o6012.JumpKeyHold)
      if _o6012:CanJump(_o6013) then
        _o6013:ChangeState(Enum.HumanoidStateType.Jumping)
      end
    end)
  end
  function _o5633.StepCatchJump(_o6014, _o6015, _o6016, _o6017, _o6018, _o6019, _o6020)
    if not _o6018.AutoJump or _o6020.Jumped or not _o6014:CanJump(_o6016) then
      return
    end
    if not _o6014:WantsCatchJump(_o6015, _o6016, _o6017, _o6018, _o6019) then
      _o6020.JumpFrames = 0
      return
    end
    _o6020.JumpFrames = (_o6020.JumpFrames or 0) + 1
    if _o6020.JumpFrames >= _o6014.JumpConfirmFrames then
      _o6020.Jumped = true
      _o6014:PressJump(_o6016)
    end
  end
  function _o5633.PressCatch(_o6021, _o6022)
    local _o6023 = _o6021:GetSharedState().Presses
    _o6023.Catch = os.clock()
    _o6023.Action = _o6023.Catch
    if _o6022 == "Remote" then
      return _o6021:FireGameRemote("PlayerActions", _o6021:GetCatchAction())
    end
    task.spawn(Utility.SendKey, Utility, "C")
    return true
  end
  function _o5633.PressSwat(_o6024, _o6025)
    _o6024:GetSharedState().Presses.Action = os.clock()
    if _o6025 == "Remote" then
      return _o6024:FireGameRemote("PlayerActions", "swat")
    end
    task.spawn(Utility.SendKey, Utility, "R")
    return true
  end
  function _o5633.IsActionCooling(_o6026, _o6027, _o6028)
    return _o6028 - math.max(_o6027, _o6026:GetSharedState().Presses.Action or -math.huge) < _o6026.CatchCooldown
  end
  function _o5633.GetReactionDelay(_o6029, _o6030, _o6031)
    return _o6030 + math.random() * (_o6031 - _o6030)
  end
  function _o5633.GetCatchRoll(_o6032, _o6033, _o6034, _o6035, _o6036)
    for _o6037 in pairs(_o6033) do
      if not _o6037.Parent then
        _o6033[_o6037] = nil
      end
    end
    local _o6038 = _o6033[_o6034]
    if not _o6038 or _o6036 - _o6038.Seen > _o6032.CatchRollExpiry then
      local _o6039 = _o6035.Mode == "Blatant"
      _o6038 = {Skip = not _o6039 and math.random(1, 100) <= _o6035.MissChance, Delay = _o6039 and 0 or _o6032:GetReactionDelay(_o6035.DelayMin, _o6035.DelayMax)}
      _o6033[_o6034] = _o6038
    end
    _o6038.Seen = _o6036
    return _o6038
  end
  function _o5633.GetCatchParts(_o6040, _o6041)
    local _o6042 = {}
    for _o6043, _o6044 in ipairs({"CatchL", "CatchR"}) do
      local _o6045 = _o6041 and _o6041:FindFirstChild(_o6044)
      if _o6045 and _o6045:IsA("BasePart") then
        table.insert(_o6042, _o6045)
      end
    end
    return _o6042
  end
  function _o5633.GetBallInPlay(_o6046)
    if _o6046:GetStateValue("Carrier") then
      return nil
    end
    for _o6047, _o6048 in ipairs(_o6046:GetLiveBalls()) do
      if _o6046:IsBallFree(_o6048) and _o6046:GetBallVelocity(_o6048).Magnitude >= _o6046.FlightMinSpeed then
        return _o6048
      end
    end
    return nil
  end
  function _o5633.IsInCatchReach(_o6049, _o6050, _o6051, _o6052)
    local _o6053, _o6054 = _o6050.CFrame:PointToObjectSpace(_o6051.Position), _o6050.Size / 2 + Vector3.one * (_o6052 + math.min(_o6051.Size.X, _o6051.Size.Y, _o6051.Size.Z) / 2)
    return math.abs(_o6053.X) <= _o6054.X and math.abs(_o6053.Y) <= _o6054.Y and math.abs(_o6053.Z) <= _o6054.Z
  end
  function _o5633.HasTouchListener(_o6055, _o6056)
    return _o6056:FindFirstChildWhichIsA("TouchTransmitter") ~= nil
  end
  function _o5633.TouchCatchReach(_o6057, _o6058, _o6059)
    if typeof(firetouchinterest) ~= "function" then
      return false, "no touch support"
    end
    local _o6060 = _o6057:HasTouchListener(_o6058)
    for _o6061, _o6062 in ipairs(_o6057:GetCatchParts(Services.Players.LocalPlayer.Character)) do
      if _o6057:IsInCatchReach(_o6062, _o6058, _o6059) then
        if not _o6060 and not _o6057:HasTouchListener(_o6062) then
          return false, "no touch listener"
        end
        local _o6063, _o6064 = _o6060 and _o6062 or _o6058, _o6060 and _o6058 or _o6062
        firetouchinterest(_o6063, _o6064, 0)
        task.wait()
        firetouchinterest(_o6063, _o6064, 1)
        return true
      end
    end
    return false, "ball out of reach"
  end
  function _o5633.MarkCatchPress(_o6065)
    _o6065:GetSharedState().Presses.Catch = os.clock()
  end
  function _o5633.IsCatchPressActive(_o6066)
    return os.clock() - (_o6066:GetSharedState().Presses.Catch or -math.huge) <= _o6066.ReachPressWindow
  end
  function _o5633.GetRootOf(_o6067, _o6068)
    local _o6069, _o6070 = _o6068 and _o6068:FindFirstChildOfClass("Humanoid"), _o6068 and _o6068:FindFirstChild("HumanoidRootPart")
    if not _o6069 or not _o6070 or _o6069.Health <= 0 then
      return nil
    end
    return _o6070
  end
  function _o5633.GetPlayerTeam(_o6071, _o6072)
    if _o6072.Neutral then
      return nil
    end
    return _o6072.Team
  end
  function _o5633.UsesTeams(_o6073)
    return _o6073:IsMatch() or _o6073:GetPlayerTeam(Services.Players.LocalPlayer) ~= nil
  end
  function _o5633.IsTeammate(_o6074, _o6075)
    if not _o6074:UsesTeams() then
      return true
    end
    local _o6076 = _o6074:GetPlayerTeam(Services.Players.LocalPlayer)
    return _o6076 ~= nil and _o6074:GetPlayerTeam(_o6075) == _o6076
  end
  function _o5633.IsOpponent(_o6077, _o6078)
    if not _o6077:UsesTeams() then
      return true
    end
    local _o6079, _o6080 = _o6077:GetPlayerTeam(Services.Players.LocalPlayer), _o6077:GetPlayerTeam(_o6078)
    return _o6079 ~= nil and _o6080 ~= nil and _o6080 ~= _o6079
  end
  function _o5633.IsBenched(_o6081, _o6082)
    local _o6083 = _o6082:FindFirstChild("BenchTag")
    return _o6083 ~= nil and _o6083:IsA("StringValue") and _o6083.Value ~= "False"
  end
  function _o5633.GetOpponentRoots(_o6084)
    local _o6085, _o6086 = {}, Services.Players.LocalPlayer
    for _o6087, _o6088 in ipairs(Services.Players:GetPlayers()) do
      local _o6089 = _o6084:GetRootOf(_o6088.Character)
      if _o6088 ~= _o6086 and _o6089 and _o6084:IsOpponent(_o6088) and not _o6084:IsBenched(_o6088) then
        table.insert(_o6085, _o6089)
      end
    end
    return _o6085
  end
  function _o5633.GetPracticeBots(_o6090, _o6091)
    local _o6092, _o6093 = {}, Services.Workspace:FindFirstChild("npcwr")
    if not _o6093 then
      return _o6092
    end
    for _o6094, _o6095 in ipairs(_o6093:GetChildren()) do
      for _o6096, _o6097 in ipairs(_o6095:GetChildren()) do
        local _o6098, _o6099 = _o6097:FindFirstChild("WR"), _o6090:GetRootOf(_o6097)
        if _o6098 and _o6099 and _o6098.Value == _o6091 then
          table.insert(_o6092, _o6097)
        end
      end
    end
    return _o6092
  end
  function _o5633.GetReceiverTeam(_o6100)
    local _o6101 = Services.Players.LocalPlayer
    if _o6101.Team then
      return _o6101.Team.Name
    end
    local _o6102 = _o6100:GetStateValue("PossessionTag")
    if _o6100:GetStateValue("Carrier") == _o6101 and typeof(_o6102) == "string" and _o6102 ~= "" then
      return _o6102
    end
    return nil
  end
  function _o5633.IsReceiver(_o6103, _o6104, _o6105)
    if not _o6105 then
      return true
    end
    return _o6104.Team ~= nil and _o6104.Team.Name == _o6105
  end
  function _o5633.GetThrowTargets(_o6106)
    local _o6107, _o6108 = Services.Players.LocalPlayer, _o6106:UsesTeams()
    local _o6109, _o6110 = _o6108 and _o6106:GetReceiverTeam() or nil, {}
    local _o6111 = {Match = _o6108, Team = _o6109, Players = 0, Bots = 0, Benched = 0, Missing = 0, TooFar = 0, NoArc = 0}
    if _o6108 and not _o6109 then
      return _o6110, _o6111
    end
    for _o6112, _o6113 in ipairs(Services.Players:GetPlayers()) do
      if _o6113 ~= _o6107 and _o6106:IsReceiver(_o6113, _o6109) then
        local _o6114 = _o6106:GetRootOf(_o6113.Character)
        _o6111.Players = _o6111.Players + 1
        if _o6106:IsBenched(_o6113) then
          _o6111.Benched = _o6111.Benched + 1
        elseif not _o6114 then
          _o6111.Missing = _o6111.Missing + 1
        else
          table.insert(_o6110, {Name = _o6113.DisplayName, Player = _o6113, Root = _o6114})
        end
      end
    end
    for _o6115, _o6116 in ipairs(_o6106:GetPracticeBots(true)) do
      _o6111.Bots = _o6111.Bots + 1
      table.insert(_o6110, {Name = _o6116.Name, Root = _o6106:GetRootOf(_o6116)})
    end
    return _o6110, _o6111
  end
  function _o5633.GetThrowDefenders(_o6117)
    local _o6118 = {}
    if _o6117:UsesTeams() then
      return _o6117:GetOpponentRoots()
    end
    for _o6119, _o6120 in ipairs(_o6117:GetPracticeBots(false)) do
      table.insert(_o6118, _o6117:GetRootOf(_o6120))
    end
    return _o6118
  end
  function _o5633.GetOpenDistance(_o6121, _o6122, _o6123)
    local _o6124 = math.huge
    for _o6125, _o6126 in ipairs(_o6123) do
      _o6124 = math.min(_o6124, _o6121:GetFlatDistance(_o6122.Position, _o6126.Position))
    end
    return _o6124
  end
  function _o5633.GetDownfieldDistance(_o6127, _o6128, _o6129)
    local _o6130, _o6131 = Services.Workspace:FindFirstChild("LineDown"), Services.Workspace:FindFirstChild("LineTogo")
    if _o6127:IsMatch() and _o6130 and _o6131 and _o6130.Position.Z ~= _o6131.Position.Z then
      local _o6132 = _o6131.Position.Z > _o6130.Position.Z and 1 or -1
      return (_o6128.Z - _o6129.Z) * _o6132
    end
    return _o6127:GetFlatDistance(_o6128, _o6129)
  end
  function _o5633.GetHeldBall(_o6133)
    local _o6134 = Services.Players.LocalPlayer.Character
    local _o6135 = _o6134 and _o6134:FindFirstChild("Football")
    if _o6135 and _o6133:GetBallRemote(_o6135) then
      return _o6135
    end
    return nil
  end
  function _o5633.CanThrow(_o6136)
    local _o6137 = Services.Players.LocalPlayer.Character
    local _o6138 = _o6137 and _o6137:FindFirstChildOfClass("Humanoid")
    if not _o6138 or _o6138.Health <= 0 or _o6138.PlatformStand or not _o6137:FindFirstChild("Head") then
      return false
    end
    return not Services.Players.LocalPlayer:GetAttribute("ZoneQB") and _o6136:GetStateValue("Throwable") ~= false
  end
  function _o5633.IsPlayLive(_o6139)
    local _o6140 = _o6139:GetStateValue("Status")
    return _o6140 == nil or _o6140 == "InPlay"
  end
  function _o5633.GetThrowGravity(_o6141, _o6142)
    local _o6143 = _o6142:FindFirstChild("Configuration", true)
    local _o6144 = _o6143 and _o6143:FindFirstChild("Gravity")
    if _o6144 and _o6144:IsA("NumberValue") and _o6144.Value ~= 0 then
      return math.abs(_o6144.Value)
    end
    return _o6141.DefaultBallGravity
  end
  function _o5633.GetPasserSave(_o6145)
    local _o6146 = _o6145:GetLocalSave()
    return _o6146 and _o6146.Save and _o6146.Save.Passer2
  end
  function _o5633.GetPowerBar(_o6147)
    local _o6148 = Services.Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local _o6149 = _o6148 and _o6148:FindFirstChild("BallGui")
    if not _o6149 then
      return nil
    end
    for _o6150, _o6151 in ipairs({"Frame0", "Frame40"}) do
      local _o6152 = _o6149:FindFirstChild(_o6151)
      if _o6152 and _o6152.Visible then
        return _o6152
      end
    end
    return nil
  end
  function _o5633.GetThrowPower(_o6153)
    local _o6154 = _o6153:GetPowerBar()
    local _o6155 = _o6154 and _o6154:FindFirstChild("Disp")
    local _o6156 = _o6155 and tonumber(_o6155.Text)
    if _o6156 then
      return _o6156
    end
    local _o6157 = _o6153:GetPasserSave()
    if _o6157 then
      return _o6157.last or _o6157.Default or _o6153.DefaultThrowPower
    end
    return _o6153.DefaultThrowPower
  end
  function _o5633.GetMouseDirection(_o6158)
    local _o6159 = Services.UserInputService:GetMouseLocation()
    return Services.Workspace.CurrentCamera:ViewportPointToRay(_o6159.X, _o6159.Y).Direction
  end
  function _o5633.IsBindHeld(_o6160, _o6161)
    if typeof(_o6161) ~= "EnumItem" or Services.UserInputService:GetFocusedTextBox() then
      return false
    end
    if _o6161.EnumType == Enum.UserInputType then
      return Services.UserInputService:IsMouseButtonPressed(_o6161)
    end
    if _o6161.EnumType ~= Enum.KeyCode or _o6161 == Enum.KeyCode.Unknown then
      return false
    end
    return Services.UserInputService:IsKeyDown(_o6161)
  end
  function _o5633.GetFieldCircleOptions(_o6162, _o6163, _o6164)
    return {Radius = _o6163, Visible = _o6164, FollowMouse = not Utility:IsMobileDevice(), ZIndex = 10}
  end
  function _o5633.IsInsideFieldCircle(_o6165, _o6166, _o6167, _o6168)
    local _o6169 = Services.Workspace.CurrentCamera
    if not _o6169 or typeof(_o6167) ~= "Vector2" then
      return false
    end
    local _o6170, _o6171 = _o6169:WorldToViewportPoint(_o6166)
    return _o6171 and (Vector2.new(_o6170.X, _o6170.Y) - _o6167).Magnitude <= _o6168
  end
  function _o5633.GetPartExtents(_o6172, _o6173)
    local _o6174, _o6175 = _o6173.CFrame, _o6173.Size / 2
    local _o6176, _o6177 = math.abs(_o6174.RightVector.X) * _o6175.X + math.abs(_o6174.UpVector.X) * _o6175.Y + math.abs(_o6174.LookVector.X) * _o6175.Z, math.abs(_o6174.RightVector.Z) * _o6175.X + math.abs(_o6174.UpVector.Z) * _o6175.Y + math.abs(_o6174.LookVector.Z) * _o6175.Z
    return _o6174.Position.X - _o6176, _o6174.Position.X + _o6176, _o6174.Position.Z - _o6177, _o6174.Position.Z + _o6177
  end
  function _o5633.GetFieldBounds(_o6178)
    local _o6179 = Services.Workspace:FindFirstChild("Models")
    local _o6180 = _o6179 and _o6179:FindFirstChild(_o6178.BoundaryModelName)
    if not _o6180 then
      return nil
    end
    local _o6181, _o6182, _o6183, _o6184, _o6185 = {}, math.huge, -math.huge, math.huge, -math.huge
    for _o6186, _o6187 in ipairs(_o6180:GetChildren()) do
      if _o6187:IsA("BasePart") then
        local _o6188, _o6189, _o6190, _o6191 = _o6178:GetPartExtents(_o6187)
        _o6182 = math.min(_o6182, _o6188)
        _o6183 = math.max(_o6183, _o6189)
        _o6184 = math.min(_o6184, _o6190)
        _o6185 = math.max(_o6185, _o6191)
        table.insert(_o6181, {MinX = _o6188, MaxX = _o6189, MinZ = _o6190, MaxZ = _o6191})
      end
    end
    local _o6192, _o6193, _o6194 = (_o6182 + _o6183) / 2, (_o6184 + _o6185) / 2, {MinX = -math.huge, MaxX = math.huge, MinZ = -math.huge, MaxZ = math.huge}
    for _o6195, _o6196 in ipairs(_o6181) do
      if _o6196.MaxX - _o6196.MinX < _o6196.MaxZ - _o6196.MinZ then
        if (_o6196.MinX + _o6196.MaxX) / 2 < _o6192 then
          _o6194.MinX = math.max(_o6194.MinX, _o6196.MaxX)
        else
          _o6194.MaxX = math.min(_o6194.MaxX, _o6196.MinX)
        end
      elseif (_o6196.MinZ + _o6196.MaxZ) / 2 < _o6193 then
        _o6194.MinZ = math.max(_o6194.MinZ, _o6196.MaxZ)
      else
        _o6194.MaxZ = math.min(_o6194.MaxZ, _o6196.MinZ)
      end
    end
    if #_o6181 == 0 or _o6194.MinX >= _o6194.MaxX or _o6194.MinZ >= _o6194.MaxZ then
      return nil
    end
    return _o6194
  end
  function _o5633.ShrinkBounds(_o6197, _o6198, _o6199)
    local _o6200 = math.max(math.min(_o6199, (_o6198.MaxX - _o6198.MinX) / 2 - 1, (_o6198.MaxZ - _o6198.MinZ) / 2 - 1), 0)
    return {MinX = _o6198.MinX + _o6200, MaxX = _o6198.MaxX - _o6200, MinZ = _o6198.MinZ + _o6200, MaxZ = _o6198.MaxZ - _o6200}
  end
  function _o5633.IsOutsideBounds(_o6201, _o6202, _o6203)
    return _o6202.X < _o6203.MinX or _o6202.X > _o6203.MaxX or _o6202.Z < _o6203.MinZ or _o6202.Z > _o6203.MaxZ
  end
  function _o5633.ClampToBounds(_o6204, _o6205, _o6206)
    return Vector3.new(math.clamp(_o6205.X, _o6206.MinX, _o6206.MaxX), _o6205.Y, math.clamp(_o6205.Z, _o6206.MinZ, _o6206.MaxZ))
  end
  function _o5633.IsHeadingOut(_o6207, _o6208, _o6209, _o6210, _o6211, _o6212)
    if _o6207:IsOutsideBounds(_o6208, _o6211) then
      return true
    end
    local _o6213 = _o6207.SidelineMinSpeed
    return _o6209.X > _o6212.MaxX and _o6210.X > _o6213 or _o6209.X < _o6212.MinX and _o6210.X < -_o6213 or _o6209.Z > _o6212.MaxZ and _o6210.Z > _o6213 or _o6209.Z < _o6212.MinZ and _o6210.Z < -_o6213
  end
  function _o5633.GetTargetGround(_o6214, _o6215)
    return _o6214:GetGroundHeight(_o6215.Position, _o6214:GetRaycastIgnore({})) or _o6215.Position.Y - _o6214.RootGroundOffset
  end
  function _o5633.GetLeadPoint(_o6216, _o6217, _o6218, _o6219, _o6220)
    local _o6221 = _o6217 + _o6218 * _o6219
    if _o6220 then
      return _o6216:ClampToBounds(_o6221, _o6220)
    end
    return _o6221
  end
  function _o5633.GetThrowVelocity(_o6222, _o6223, _o6224, _o6225, _o6226, _o6227, _o6228)
    return (_o6222:GetLeadPoint(_o6224, _o6225, _o6227, _o6228) - _o6223) / _o6227 + Vector3.new(0, _o6226 * _o6227 / 2, 0)
  end
  function _o5633.SolveThrowTimes(_o6229, _o6230, _o6231, _o6232, _o6233, _o6234, _o6235)
    local _o6236, _o6237 = {}, _o6229.ThrowStep
    local _o6238, _o6239 = _o6229:GetThrowVelocity(_o6230, _o6231, _o6232, _o6233, _o6237, _o6235).Magnitude - _o6234, _o6237 + _o6229.ThrowStep
    while _o6239 <= _o6229.ThrowMaxTime do
      local _o6240 = _o6229:GetThrowVelocity(_o6230, _o6231, _o6232, _o6233, _o6239, _o6235).Magnitude - _o6234
      if _o6240 <= 0 ~= (_o6238 <= 0) then
        local _o6241, _o6242, _o6243 = _o6237, _o6239, _o6238
        for _o6244 = 1, _o6229.ThrowBisections do
          local _o6245 = (_o6241 + _o6242) / 2
          local _o6246 = _o6229:GetThrowVelocity(_o6230, _o6231, _o6232, _o6233, _o6245, _o6235).Magnitude - _o6234
          if _o6246 <= 0 == (_o6243 <= 0) then
            _o6241 = _o6245
            _o6243 = _o6246
          else
            _o6242 = _o6245
          end
        end
        table.insert(_o6236, (_o6241 + _o6242) / 2)
      end
      _o6237 = _o6239
      _o6238 = _o6240
      _o6239 = _o6239 + _o6229.ThrowStep
    end
    return _o6236
  end
  function _o5633.GetAutoThrowPower(_o6247, _o6248, _o6249, _o6250, _o6251, _o6252, _o6253)
    local _o6254, _o6255 = math.tan(math.rad(_o6252)), _o6247.ThrowFirstGuess
    for _o6256 = 1, _o6247.ThrowGuessRounds do
      local _o6257 = _o6247:GetLeadPoint(_o6249, _o6250, _o6255, _o6253)
      local _o6258 = _o6247:GetFlatDistance(_o6257, _o6248) * _o6254 - (_o6257.Y - _o6248.Y)
      if _o6258 <= 0 then
        return _o6247.ThrowMaxPower, nil
      end
      _o6255 = math.sqrt(2 * _o6258 / _o6251)
    end
    local _o6259 = _o6247:GetThrowVelocity(_o6248, _o6249, _o6250, _o6251, _o6255, _o6253).Magnitude
    return math.clamp(math.ceil(_o6259), _o6247.ThrowMinPower, _o6247.ThrowMaxPower), _o6255
  end
  function _o5633.SolveThrow(_o6260, _o6261, _o6262, _o6263, _o6264, _o6265, _o6266)
    local _o6267, _o6268 = _o6260:GetThrowPower(), nil
    if _o6265.AutoPower then
      local _o6269 = _o6265.Arc == "High" and _o6265.HighAngle or _o6265.LowAngle
      _o6267, _o6268 = _o6260:GetAutoThrowPower(_o6261, _o6262, _o6263, _o6264, _o6269, _o6266)
    end
    local _o6270 = _o6260:SolveThrowTimes(_o6261, _o6262, _o6263, _o6264, _o6267, _o6266)
    if #_o6270 == 0 and _o6265.AutoPower and _o6267 < _o6260.ThrowMaxPower then
      _o6267 = _o6260.ThrowMaxPower
      _o6268 = nil
      _o6270 = _o6260:SolveThrowTimes(_o6261, _o6262, _o6263, _o6264, _o6267, _o6266)
    end
    if #_o6270 == 0 then
      return nil
    end
    local _o6271 = _o6265.Arc == "High" and _o6270[#_o6270] or _o6270[1]
    if _o6268 then
      for _o6272, _o6273 in ipairs(_o6270) do
        if math.abs(_o6273 - _o6268) < math.abs(_o6271 - _o6268) then
          _o6271 = _o6273
        end
      end
    end
    return {Power = _o6267, Time = _o6271, Velocity = _o6260:GetThrowVelocity(_o6261, _o6262, _o6263, _o6264, _o6271, _o6266)}
  end
  function _o5633.IsBetterThrowTarget(_o6274, _o6275, _o6276)
    for _o6277, _o6278 in ipairs(_o6274.ThrowRankKeys) do
      if _o6275[_o6278] ~= _o6276[_o6278] then
        return _o6275[_o6278]
      end
    end
    return _o6275.Score > _o6276.Score
  end
  function _o5633.RankThrowTargets(_o6279, _o6280, _o6281, _o6282)
    local _o6283, _o6284, _o6285, _o6286, _o6287 = _o6279:GetThrowDefenders(), _o6279:GetMouseDirection(), Services.Workspace.CurrentCamera.CFrame.Position, _o6279:GetThrowTargets()
    local _o6288, _o6289 = {}, {}
    for _o6290, _o6291 in ipairs(_o6281.Preferred) do
      _o6288[_o6291] = true
    end
    for _o6292, _o6293 in ipairs(_o6286) do
      if _o6279:GetFlatDistance(_o6293.Root.Position, _o6280) > _o6281.MaxDistance then
        _o6287.TooFar = _o6287.TooFar + 1
      else
        local _o6294 = _o6293.Root.Position - _o6285
        local _o6295 = _o6294.Magnitude > 0.01 and math.deg(math.acos(math.clamp(_o6294.Unit:Dot(_o6284), -1, 1))) or 0
        _o6293.Angle = _o6295
        _o6293.Open = _o6279:GetOpenDistance(_o6293.Root, _o6283)
        _o6293.Deep = _o6279:GetDownfieldDistance(_o6293.Root.Position, _o6280)
        _o6293.Kept = _o6293.Root == _o6282
        _o6293.Preferred = _o6293.Player ~= nil and _o6288[_o6293.Player] == true
        _o6293.InView = _o6281.Mode == "Blatant" or not _o6281.FieldRadius or _o6279:IsInsideFieldCircle(_o6293.Root.Position, _o6281.AimOrigin, _o6281.FieldRadius)
        _o6293.Qualified = _o6281.Priority == "Closest To Mouse" or _o6293.Open >= _o6281.OpenDistance
        _o6293.Score = -_o6295
        if _o6281.Priority == "Most Open" then
          _o6293.Score = math.min(_o6293.Open, _o6279.ThrowAimDistance)
        elseif _o6281.Priority == "Deepest Open" then
          _o6293.Score = _o6293.Deep
        end
        table.insert(_o6289, _o6293)
      end
    end
    table.sort(_o6289, function(_o6296, _o6297)
      return _o6279:IsBetterThrowTarget(_o6296, _o6297)
    end)
    return _o6289, _o6287
  end
  function _o5633.GetThrowPlan(_o6298, _o6299, _o6300, _o6301)
    local _o6302 = Services.Players.LocalPlayer.Character
    local _o6303 = _o6302 and _o6302:FindFirstChild("Head")
    if not _o6303 then
      return nil, nil
    end
    local _o6304, _o6305 = _o6303.Position, _o6298:GetThrowGravity(_o6299)
    local _o6306, _o6307 = _o6298:RankThrowTargets(_o6304, _o6300, _o6301.Target)
    local _o6308 = _o6300.KeepInBounds and _o6298:GetFieldBounds() or nil
    local _o6309 = _o6308 and _o6298:ShrinkBounds(_o6308, _o6300.InBoundsMargin) or nil
    for _o6310, _o6311 in ipairs(_o6306) do
      local _o6312, _o6313 = _o6298:SolveTargetThrow(_o6304, _o6311, _o6305, _o6300, _o6301, _o6308, _o6309)
      if _o6312 then
        local _o6314 = _o6312.Power
        if _o6300.AutoPower then
          _o6314 = math.clamp(math.floor(_o6314 + _o6301.Roll.Power + 0.5), 0, _o6298.ThrowMaxPower)
        end
        return {Target = _o6311, Origin = _o6304, Gravity = _o6305, Velocity = _o6312.Velocity, Direction = _o6312.Velocity.Unit, Time = _o6312.Time, Power = _o6314, Open = _o6311.Open, Sideline = _o6313, Created = os.clock()}, _o6307
      end
      _o6307.NoArc = _o6307.NoArc + 1
    end
    return nil, _o6307
  end
  function _o5633.SolveTargetThrow(_o6315, _o6316, _o6317, _o6318, _o6319, _o6320, _o6321, _o6322)
    local _o6323 = _o6317.Root.AssemblyLinearVelocity
    local _o6324 = Vector3.new(_o6323.X, 0, _o6323.Z)
    local _o6325, _o6326 = _o6324 * (_o6319.Lead / 100), _o6317.Root.Position + Vector3.new(0, _o6319.TargetHeight, 0) + _o6320.Roll.Offset
    local _o6327 = _o6315:SolveThrow(_o6316, _o6326, _o6325, _o6318, _o6319)
    if not _o6322 then
      return _o6327, false
    end
    local _o6328 = _o6327 and _o6327.Time or _o6315:GetFlatDistance(_o6326, _o6316) / _o6315.ThrowMaxPower
    if not _o6315:IsHeadingOut(_o6317.Root.Position, _o6326 + _o6325 * _o6328, _o6324, _o6321, _o6322) then
      return _o6327, false
    end
    local _o6329 = Vector3.new(_o6326.X, _o6315:GetTargetGround(_o6317.Root) + _o6319.SidelineHeight, _o6326.Z)
    return _o6315:SolveThrow(_o6316, _o6329, _o6325, _o6318, _o6319, _o6322), true
  end
  function _o5633.DescribeMissingReceiver(_o6330, _o6331, _o6332)
    if not _o6331 then
      return "Couldn't find your character's head to throw from!"
    end
    if _o6331.Match and not _o6331.Team then
      return "Couldn't tell which team you're on, so Throw Aimbot won't pick a receiver!"
    end
    local _o6333, _o6334 = _o6331.Team and "on " .. _o6331.Team or "here", _o6331.Players + _o6331.Bots
    if _o6334 == 0 then
      return "There's nobody else " .. _o6333 .. " to throw to!"
    end
    local _o6335 = {}
    for _o6336, _o6337 in ipairs({{_o6331.Benched, "benched"}, {_o6331.Missing, "not spawned in"}, {_o6331.TooFar, "past Max Throw Distance (" .. _o6332.MaxDistance .. " studs)"}, {_o6331.NoArc, "out of reach even at full power"}}) do
      if _o6337[1] > 0 then
        table.insert(_o6335, _o6337[1] .. " " .. _o6337[2])
      end
    end
    return "No receiver " .. _o6333 .. " (" .. _o6334 .. " found: " .. table.concat(_o6335, ", ") .. ")!"
  end
  function _o5633.RollThrow(_o6338, _o6339)
    if _o6339.Mode == "Blatant" then
      return {Offset = Vector3.zero, Power = 0}
    end
    local _o6340, _o6341 = math.random() * math.pi * 2, math.random() * _o6339.AimError
    return {Offset = Vector3.new(math.cos(_o6340) * _o6341, 0, math.sin(_o6340) * _o6341), Power = (math.random() * 2 - 1) * _o6339.PowerJitter}
  end
  function _o5633.GetPowerButton(_o6342, _o6343)
    local _o6344 = _o6342:GetPowerBar()
    if not _o6344 or _o6344.Name == "Frame40" and _o6343 <= _o6342.ThrowAltBarFloor then
      return nil
    end
    return _o6344:FindFirstChild(tostring(_o6343))
  end
  function _o5633.GetPowerKeyStep(_o6345)
    local _o6346 = _o6345:GetPasserSave()
    return math.max(_o6346 and _o6346.Change or 1, 1)
  end
  function _o5633.HoldPowerKey(_o6347, _o6348, _o6349)
    if _o6349.PowerKey == _o6348 then
      return
    end
    if _o6349.PowerKey then
      VirtualInputMachine:SendKeyEvent(false, _o6349.PowerKey, false, game)
    end
    _o6349.PowerKey = _o6348
    if _o6348 then
      VirtualInputMachine:SendKeyEvent(true, _o6348, false, game)
    end
  end
  function _o5633.SetThrowPower(_o6350, _o6351, _o6352)
    local _o6353 = _o6351 - _o6350:GetThrowPower()
    if not _o6350:GetPowerBar() or _o6353 == 0 then
      _o6350:HoldPowerKey(nil, _o6352)
      return true
    end
    local _o6354 = _o6350:GetPowerButton(_o6351)
    if _o6354 and typeof(firesignal) == "function" and pcall(firesignal, _o6354.MouseButton1Click) then
      _o6350:HoldPowerKey(nil, _o6352)
      return true
    end
    if math.abs(_o6353) < _o6350:GetPowerKeyStep() then
      _o6350:HoldPowerKey(nil, _o6352)
      return true
    end
    _o6350:HoldPowerKey(_o6353 > 0 and Enum.KeyCode.R or Enum.KeyCode.F, _o6352)
    return false
  end
  function _o5633.RestoreThrowPower(_o6355, _o6356)
    if not _o6356.SavedPower then
      _o6355:HoldPowerKey(nil, _o6356)
      return
    end
    if _o6355:GetPowerBar() then
      if _o6355:SetThrowPower(_o6356.SavedPower, _o6356) then
        _o6356.SavedPower = nil
      end
      return
    end
    local _o6357 = _o6355:GetPasserSave()
    if _o6357 then
      _o6357.last = _o6356.SavedPower
    end
    _o6356.SavedPower = nil
    _o6355:HoldPowerKey(nil, _o6356)
  end
  function _o5633.WrapAngle(_o6358, _o6359)
    return (_o6359 + math.pi) % (math.pi * 2) - math.pi
  end
  function _o5633.SolveCameraAngles(_o6360, _o6361, _o6362)
    local _o6363 = math.sqrt(_o6361.Y * _o6361.Y + _o6361.Z * _o6361.Z)
    local _o6364 = -math.acos(math.clamp(_o6362.Y / _o6363, -1, 1)) - math.atan2(_o6361.Z, _o6361.Y)
    local _o6365 = math.clamp(_o6360:WrapAngle(_o6364), -_o6360.ThrowMaxPitch, _o6360.ThrowMaxPitch)
    local _o6366 = _o6361.Y * math.sin(_o6365) + _o6361.Z * math.cos(_o6365)
    local _o6367 = math.atan2(_o6362.X, _o6362.Z) - math.atan2(_o6361.X, _o6366)
    return _o6365, _o6367
  end
  function _o5633.GetThrowCamera(_o6368)
    local _o6369 = Utility:GetCamera()
    if not _o6369 or _o6369.CameraType == Enum.CameraType.Scriptable then
      return nil
    end
    return _o6369
  end
  function _o5633.GetCameraBlend(_o6370, _o6371, _o6372)
    if _o6371.Mode == "Blatant" then
      return 1
    end
    return 1 - math.exp(-_o6371.AimSpeed * _o6372)
  end
  function _o5633.TurnCamera(_o6373, _o6374, _o6375, _o6376, _o6377)
    local _o6378 = _o6374.CFrame
    local _o6379, _o6380 = _o6378:ToEulerAnglesYXZ()
    local _o6381, _o6382 = CFrame.fromOrientation(_o6379 + _o6373:WrapAngle(_o6375 - _o6379) * _o6377, _o6380 + _o6373:WrapAngle(_o6376 - _o6380) * _o6377, 0), _o6374.Focus.Position
    local _o6383 = (_o6378.Position - _o6382).Magnitude
    _o6374.CFrame = _o6381 + (_o6382 - _o6381.LookVector * _o6383)
  end
  function _o5633.AimCamera(_o6384, _o6385, _o6386, _o6387)
    local _o6388 = _o6384:GetThrowCamera()
    if not _o6388 then
      return
    end
    local _o6389 = _o6388.CFrame
    local _o6390, _o6391 = (_o6385.Origin + _o6385.Direction * _o6384.ThrowAimDistance - _o6389.Position).Unit, _o6389:VectorToObjectSpace(_o6384:GetMouseDirection())
    local _o6392, _o6393 = _o6384:SolveCameraAngles(_o6391, _o6390)
    _o6384:TurnCamera(_o6388, _o6392, _o6393, _o6384:GetCameraBlend(_o6386, _o6387))
  end
  function _o5633.RememberThrowView(_o6394, _o6395, _o6396)
    local _o6397 = _o6394:GetThrowCamera()
    if _o6397 and not _o6396.SavedPitch then
      _o6396.SavedPitch, _o6396.SavedYaw = _o6397.CFrame:ToEulerAnglesYXZ()
    end
    if _o6395.AutoPower and not _o6396.SavedPower then
      _o6396.SavedPower = _o6394:GetThrowPower()
    end
  end
  function _o5633.ReturnThrowView(_o6398, _o6399, _o6400)
    local _o6401 = _o6400.SavedPitch and _o6398:GetThrowCamera()
    if _o6401 then
      local _o6402, _o6403 = _o6401.CFrame:ToEulerAnglesYXZ()
      local _o6404 = _o6398.ThrowReturnTolerance
      local _o6405 = math.abs(_o6398:WrapAngle(_o6400.SavedPitch - _o6402)) <= _o6404 and math.abs(_o6398:WrapAngle(_o6400.SavedYaw - _o6403)) <= _o6404
      _o6398:TurnCamera(_o6401, _o6400.SavedPitch, _o6400.SavedYaw, _o6405 and 1 or _o6399)
      if _o6405 or _o6399 >= 1 then
        _o6400.SavedPitch = nil
        _o6400.SavedYaw = nil
      end
    else
      _o6400.SavedPitch = nil
      _o6400.SavedYaw = nil
    end
    _o6398:RestoreThrowPower(_o6400)
  end
  function _o5633.EndThrowAim(_o6406, _o6407)
    _o6406:GetSharedState().ThrowPlan = nil
    _o6406:ReturnThrowView(1, _o6407)
    _o6406:HoldPowerKey(nil, _o6407)
  end
  function _o5633.CreateThrowPreview(_o6408)
    local _o6409, _o6410, _o6411, _o6412, _o6413 = Instance.new("Folder"), Instance.new("CylinderHandleAdornment"), Instance.new("BillboardGui"), Instance.new("TextLabel"), {}
    _o6409.Name = "ThrowPreview"
    _o6410.Name = "Marker"
    _o6410.Adornee = Services.Workspace.Terrain
    _o6410.AlwaysOnTop = true
    _o6410.Height = 0.10000000000000001
    _o6410.Radius = _o6408.PreviewRadius
    _o6410.Transparency = 0.34999999999999998
    _o6410.Visible = false
    _o6410.Parent = _o6409
    for _o6414 = 1, _o6408.PreviewSegments do
      local _o6415 = Instance.new("CylinderHandleAdornment")
      _o6415.Name = "Arc"
      _o6415.Adornee = Services.Workspace.Terrain
      _o6415.AlwaysOnTop = true
      _o6415.Radius = 0.10000000000000001
      _o6415.Transparency = 0.25
      _o6415.Visible = false
      _o6415.Parent = _o6409
      table.insert(_o6413, _o6415)
    end
    _o6411.Name = "Billboard"
    _o6411.Adornee = Services.Workspace.Terrain
    _o6411.AlwaysOnTop = true
    _o6411.LightInfluence = 0
    _o6411.Size = UDim2.fromOffset(150, 28)
    _o6411.Enabled = false
    _o6411.Parent = _o6409
    _o6412.BackgroundTransparency = 1
    _o6412.Size = UDim2.fromScale(1, 1)
    _o6412.Font = Enum.Font.GothamBold
    _o6412.TextSize = 18
    _o6412.TextStrokeTransparency = 0.40000000000000002
    _o6412.Parent = _o6411
    _o6409.Parent = gethui()
    return {Folder = _o6409, Marker = _o6410, Segments = _o6413, Billboard = _o6411, Label = _o6412, Destroy = function(_o6416)
      _o6416.Folder:Destroy()
    end}
  end
  function _o5633.HideThrowPreview(_o6417, _o6418)
    _o6418.Marker.Visible = false
    _o6418.Billboard.Enabled = false
    for _o6419, _o6420 in ipairs(_o6418.Segments) do
      _o6420.Visible = false
    end
  end
  function _o5633.GetPreviewArc(_o6421, _o6422)
    local _o6423 = _o6421:GetSharedState().ThrowPlan
    if _o6423 and os.clock() - _o6423.Created <= _o6421.PreviewPlanAge then
      return {Start = _o6423.Origin, Velocity = _o6423.Direction * _o6423.Power, Gravity = _o6423.Gravity, Power = _o6423.Power, Label = _o6423.Sideline and _o6423.Target.Name .. " (sideline)" or _o6423.Target.Name}
    end
    local _o6424 = Services.Players.LocalPlayer.Character
    local _o6425, _o6426 = _o6424 and _o6424:FindFirstChild("Head"), _o6421:GetThrowPower()
    if not _o6425 or _o6426 <= 0 then
      return nil
    end
    return {Start = _o6425.Position, Velocity = _o6421:GetMouseDirection() * _o6426, Gravity = _o6421:GetThrowGravity(_o6422), Power = _o6426, Label = "Power"}
  end
  function _o5633.UpdateThrowPreview(_o6427, _o6428, _o6429)
    local _o6430 = _o6427:GetHeldBall()
    local _o6431 = _o6430 and _o6427:CanThrow() and _o6427:GetPreviewArc(_o6430)
    if not _o6431 then
      _o6427:HideThrowPreview(_o6428)
      return
    end
    local _o6432 = _o6427:GetRaycastIgnore(_o6427:GetLiveBalls())
    local _o6433 = _o6427:GetGroundHeight(_o6431.Start, _o6432) or _o6431.Start.Y - _o6427.PreviewFallback
    local _o6434 = _o6427:SolveFallTime(_o6431.Start.Y, _o6431.Velocity.Y, _o6431.Gravity, _o6433)
    if not _o6434 then
      _o6427:HideThrowPreview(_o6428)
      return
    end
    local _o6435 = _o6431.Start
    for _o6436, _o6437 in ipairs(_o6428.Segments) do
      local _o6438 = _o6427:PredictBallPosition(_o6431, _o6434 * _o6436 / #_o6428.Segments)
      _o6437.CFrame = CFrame.lookAt((_o6435 + _o6438) / 2, _o6438)
      _o6437.Height = (_o6438 - _o6435).Magnitude
      _o6437.Color3 = _o6429.Color
      _o6437.Visible = true
      _o6435 = _o6438
    end
    local _o6439 = _o6427:PredictBallPosition(_o6431, _o6434)
    local _o6440 = Vector3.new(_o6439.X, _o6433 + 0.050000000000000003, _o6439.Z)
    _o6428.Marker.CFrame = CFrame.new(_o6440) * CFrame.Angles(math.pi / 2, 0, 0)
    _o6428.Marker.Color3 = _o6429.Color
    _o6428.Marker.Visible = _o6429.ShowLanding
    _o6428.Billboard.StudsOffsetWorldSpace = _o6440 + Vector3.new(0, 2.5, 0)
    _o6428.Label.Text = string.format("%s %d | %.1fs", _o6431.Label, _o6431.Power, _o6434)
    _o6428.Label.TextColor3 = _o6429.Color
    _o6428.Billboard.Enabled = _o6429.ShowLanding
  end
  function _o5633.GetReceivableBalls(_o6441, _o6442)
    local _o6443, _o6444 = _o6441:GetLiveBalls(), {}
    for _o6445, _o6446 in ipairs(_o6443) do
      local _o6447 = _o6441:GetBallSource(_o6446)
      if _o6447 and _o6447 ~= "Own Throws" and (_o6442 or _o6447 ~= "Enemy Passes") then
        table.insert(_o6444, _o6446)
      end
    end
    return _o6444, _o6441:GetRaycastIgnore(_o6443)
  end
  function _o5633.IsTeammateCloser(_o6448, _o6449, _o6450)
    local _o6451 = Services.Players.LocalPlayer
    for _o6452, _o6453 in ipairs(Services.Players:GetPlayers()) do
      local _o6454 = _o6453 ~= _o6451 and _o6448:IsTeammate(_o6453) and _o6448:GetRootOf(_o6453.Character)
      if _o6454 and _o6448:GetFlatDistance(_o6454.Position, _o6449) < _o6450 then
        return true
      end
    end
    return false
  end
  function _o5633.IsUserOverriding(_o6455, _o6456, _o6457, _o6458, _o6459)
    if _o6455:IsPlayerSteering(_o6457) then
      _o6458 = _o6459 + _o6455.SteerUserGrace
    end
    if _o6459 < (_o6458 or 0) then
      _o6455:YieldSteer(_o6456)
      return true, _o6458
    end
    return false, _o6458
  end
  function _o5633.SteerToward(_o6460, _o6461, _o6462, _o6463, _o6464, _o6465, _o6466, _o6467, _o6468, _o6469)
    local _o6470 = _o6460:GetFlatDistance(_o6464, _o6463.Position)
    local _o6471 = _o6470 > _o6460.PursuitArrive and _o6460:GetFlatDirection(_o6463.Position, _o6464)
    if not _o6471 then
      _o6460:ReleaseSteer(_o6461)
      return false
    end
    local _o6472 = _o6468 and math.clamp(_o6470 / _o6468, 0.20000000000000001, 1) or 1
    if not _o6460:Steer(_o6461, _o6462, _o6471 * _o6472, nil, _o6469) then
      return false
    end
    local _o6473 = (_o6465 - _o6462.WalkSpeed) * _o6467
    if _o6466 and _o6473 > 0 then
      _o6463.CFrame = _o6463.CFrame + _o6471 * math.min(_o6473, _o6470 - _o6460.PursuitArrive)
    end
    return true
  end
  function _o5633.PressDive(_o6474, _o6475, _o6476)
    _o6475:Move(_o6476, false)
    task.spawn(Utility.SendKey, Utility, "E")
  end
  function _o5633.DiveToward(_o6477, _o6478, _o6479, _o6480)
    local _o6481 = _o6477:GetFlatDirection(_o6479.Position, _o6480)
    if not _o6481 or not _o6477:Steer("Dive", _o6478, _o6481, _o6477.DiveSteerLock) then
      return false, "steering locked"
    end
    local _o6482, _o6483 = os.clock(), false
    while _o6478.Parent and not _o6478.PlatformStand and os.clock() - _o6482 <= _o6477.DiveAimTime + _o6477.DiveConfirmWindow do
      Services.RunService.PreSimulation:Wait()
      _o6477:Steer("Dive", _o6478, _o6481, _o6477.DiveSteerLock)
      if not _o6483 and os.clock() - _o6482 >= _o6477.DiveAimTime then
        _o6483 = true
        _o6477:PressDive(_o6478, _o6481)
      end
    end
    _o6477:ReleaseSteer("Dive")
    task.wait(_o6477.DiveSettle)
    return _o6478.PlatformStand, _o6478.PlatformStand and "dove" or "dive not confirmed"
  end
  function _o5633.IsBlockAllowed(_o6484)
    local _o6485 = Services.Players.LocalPlayer.Character
    if not _o6485 or _o6484:IsCarrier(_o6485) then
      return false
    end
    if not _o6484:IsMatch() then
      return true
    end
    if _o6484:GetStateValue("Carrier") and _o6484:GetStateValue("Throwable") == false or _o6484:GetStateValue("Fumble") then
      return true
    end
    local _o6486, _o6487, _o6488 = _o6485:FindFirstChild("Torso"), Services.Workspace:FindFirstChild("LineDown"), Services.Workspace:FindFirstChild("LineTogo")
    if not _o6486 or not _o6487 or not _o6488 then
      return false
    end
    if _o6488.Position.Z < _o6487.Position.Z then
      return _o6487.Position.Z - _o6484.BlockLineMargin < _o6486.Position.Z
    end
    return _o6486.Position.Z < _o6487.Position.Z + _o6484.BlockLineMargin
  end
  function _o5633.GetBlockTarget(_o6489, _o6490, _o6491, _o6492)
    local _o6493 = _o6489:GetStateValue("Carrier")
    local _o6494, _o6495, _o6496 = typeof(_o6493) == "Instance" and _o6493:IsA("Player") and _o6489:GetRootOf(_o6493.Character), nil, math.huge
    for _o6497, _o6498 in ipairs(_o6489:GetOpponentRoots()) do
      local _o6499 = _o6489:GetFlatDistance(_o6498.Position, _o6490.Position)
      if _o6499 <= _o6491 then
        local _o6500 = _o6499
        if _o6492 == "Nearest To Carrier" and _o6494 and _o6498 ~= _o6494 then
          _o6500 = _o6489:GetFlatDistance(_o6498.Position, _o6494.Position)
        end
        if _o6500 < _o6496 then
          _o6495 = _o6498
          _o6496 = _o6500
        end
      end
    end
    return _o6495
  end
  function _o5633.GetEnemyCarrier(_o6501)
    local _o6502, _o6503 = _o6501:GetStateValue("Carrier"), Services.Players.LocalPlayer
    if not _o6501:IsMatch() or typeof(_o6502) ~= "Instance" or not _o6502:IsA("Player") then
      return nil
    end
    if _o6502 == _o6503 or _o6502.Team == _o6503.Team then
      return nil
    end
    return _o6502
  end
  function _o5633.GetTackleParts(_o6504, _o6505)
    local _o6506 = {}
    for _o6507, _o6508 in ipairs(_o6504.TacklePartNames) do
      local _o6509 = _o6505:FindFirstChild(_o6508)
      if _o6509 and _o6509:IsA("BasePart") then
        table.insert(_o6506, _o6509)
      end
    end
    return _o6506
  end
  function _o5633.GetTacklePair(_o6510, _o6511, _o6512, _o6513)
    local _o6514, _o6515, _o6516, _o6517, _o6518 = _o6510:GetTackleParts(_o6511), _o6510:GetTackleParts(_o6512), nil, nil, math.huge
    for _o6519, _o6520 in ipairs(_o6514) do
      for _o6521, _o6522 in ipairs(_o6515) do
        local _o6523, _o6524 = _o6513 ~= "Torso" or _o6520.Name == "Torso" and _o6522.Name == "Torso", (_o6520.Position - _o6522.Position).Magnitude
        if _o6523 and _o6524 < _o6518 then
          _o6516 = _o6520
          _o6517 = _o6522
          _o6518 = _o6524
        end
      end
    end
    return _o6516, _o6517, _o6518
  end
  function _o5633.GetTouchListeners(_o6525, _o6526)
    if typeof(getconnections) ~= "function" then
      return nil
    end
    local _o6527, _o6528 = pcall(getconnections, _o6526.Touched)
    return _o6527 and typeof(_o6528) == "table" and _o6528 or nil
  end
  function _o5633.FireTackleListeners(_o6529, _o6530, _o6531)
    local _o6532 = false
    for _o6533, _o6534 in ipairs(_o6529:GetTouchListeners(_o6530) or {}) do
      local _o6535, _o6536 = pcall(function()
        return _o6534.Function
      end)
      if _o6535 and typeof(_o6536) == "function" then
        _o6532 = true
        task.spawn(_o6536, _o6531)
      end
    end
    return _o6532
  end
  function _o5633.SendTackleTouch(_o6537, _o6538, _o6539, _o6540)
    if _o6540 ~= "Remote" and _o6537:FireTackleListeners(_o6538, _o6539) then
      return true, "Touch"
    end
    return _o6537:FireGameRemote("Game", "TackleTouch", _o6539.Name, _o6538.Name), "Remote"
  end
  function _o5633.RollTackle(_o6541, _o6542, _o6543, _o6544, _o6545)
    return {Skip = not _o6542 and math.random(1, 100) <= _o6543, Ready = os.clock() + (_o6542 and 0 or _o6541:GetReactionDelay(_o6544, _o6545))}
  end
  function _o5633.WasTackled(_o6546, _o6547)
    return _o6546:GetStateValue("Status") ~= "InPlay" or _o6546:GetStateValue("Carrier") ~= _o6547
  end
  function _o5633.CanDiveTackle(_o6548, _o6549, _o6550)
    if _o6549.PlatformStand or _o6549.WalkSpeed <= 0 then
      return false
    end
    if _o6548:GetStateValue("Throwable") == true or _o6548:GetStateValue("PlayType") == "fieldgoal" then
      return false
    end
    return os.clock() - (_o6550.DivedAt or -math.huge) >= _o6548.TackleDiveLock
  end
  function _o5633.GetCarrierLead(_o6551, _o6552, _o6553)
    local _o6554 = _o6552.AssemblyLinearVelocity
    return _o6552.Position + Vector3.new(_o6554.X, 0, _o6554.Z) * _o6553
  end
  function _o5633.GetFlatDirection(_o6555, _o6556, _o6557)
    local _o6558 = Vector3.new(_o6557.X - _o6556.X, 0, _o6557.Z - _o6556.Z)
    if _o6558.Magnitude < _o6555.SteerMinDistance then
      return nil
    end
    return _o6558.Unit
  end
  function _o5633.GetControls(_o6559)
    local _o6560, _o6561 = _o6559:GetSharedState().Steering, os.clock()
    if _o6560.Controls or _o6561 - _o6560.ControlsTried < _o6559.ControlsRetry then
      return _o6560.Controls
    end
    _o6560.ControlsTried = _o6561
    local _o6562 = Services.Players.LocalPlayer:FindFirstChild("PlayerScripts")
    local _o6563 = _o6562 and _o6562:FindFirstChild("PlayerModule")
    local _o6564, _o6565 = pcall(function()
      return _o6563 and require(_o6563):GetControls()
    end)
    if _o6564 and typeof(_o6565) == "table" and typeof(_o6565.GetMoveVector) == "function" then
      _o6560.Controls = _o6565
    end
    return _o6560.Controls
  end
  function _o5633.IsPlayerSteering(_o6566, _o6567)
    local _o6568, _o6569 = _o6566:GetSharedState().Steering, _o6566:GetControls()
    local _o6570, _o6571 = pcall(function()
      return _o6569 and _o6569:GetMoveVector()
    end)
    if _o6570 and typeof(_o6571) == "Vector3" then
      return _o6571.Magnitude > _o6566.SteerInputThreshold
    end
    local _o6572 = _o6567.MoveDirection
    if _o6572.Magnitude < _o6566.SteerInputThreshold then
      return false
    end
    return _o6568.Direction == nil or _o6572.Unit:Dot(_o6568.Direction.Unit) < _o6566.SteerAlignment
  end
  function _o5633.Steer(_o6573, _o6574, _o6575, _o6576, _o6577, _o6578)
    local _o6579, _o6580 = _o6573:GetSharedState().Steering, os.clock()
    if _o6579.Owner ~= nil and _o6579.Owner ~= _o6574 and _o6580 < _o6579.LockedUntil then
      return false
    end
    _o6579.Owner = _o6574
    _o6579.Direction = _o6576
    _o6579.LockedUntil = _o6580 + (_o6577 or 0)
    _o6579.Forced = _o6578 == true
    _o6579.UpdatedAt = _o6580
    _o6575:Move(_o6576, false)
    return true
  end
  function _o5633.StepSteering(_o6581)
    local _o6582, _o6583 = _o6581:GetSharedState().Steering, Services.Players.LocalPlayer.Character
    local _o6584, _o6585 = _o6583 and _o6583:FindFirstChildOfClass("Humanoid"), os.clock()
    if not _o6584 or not _o6582.Owner then
      return
    end
    if _o6585 - _o6582.UpdatedAt > _o6581.SteerStaleTime then
      _o6581:YieldSteer(_o6582.Owner)
      return
    end
    if not _o6582.Forced and _o6585 >= _o6582.LockedUntil and _o6581:IsPlayerSteering(_o6584) then
      return
    end
    _o6584:Move(_o6582.Direction, false)
  end
  function _o5633.YieldSteer(_o6586, _o6587)
    local _o6588 = _o6586:GetSharedState().Steering
    if _o6588.Owner ~= _o6587 then
      return false
    end
    _o6588.Owner = nil
    _o6588.Direction = nil
    _o6588.LockedUntil = 0
    _o6588.Forced = false
    return true
  end
  function _o5633.ReleaseSteer(_o6589, _o6590)
    if not _o6589:YieldSteer(_o6590) then
      return
    end
    local _o6591 = Services.Players.LocalPlayer.Character
    local _o6592 = _o6591 and _o6591:FindFirstChildOfClass("Humanoid")
    if _o6592 then
      _o6592:Move(Vector3.zero, false)
    end
  end
  function _o5633.IsPathWalled(_o6593, _o6594, _o6595)
    local _o6596 = {}
    for _o6597, _o6598 in ipairs(_o6593.FieldWallNames) do
      local _o6599 = Services.Workspace:FindFirstChild(_o6598)
      if _o6599 and _o6599:IsA("BasePart") and _o6599.CanCollide then
        table.insert(_o6596, _o6599)
      end
    end
    if #_o6596 == 0 then
      return false
    end
    _o5637.FilterDescendantsInstances = _o6596
    return Services.Workspace:Raycast(_o6594, Vector3.new(_o6595.X - _o6594.X, 0, _o6595.Z - _o6594.Z), _o5637) ~= nil
  end
  function _o5633.DescribeCarrierGap(_o6600)
    if not _o6600:IsMatch() then
      return "not in a match"
    end
    if not _o6600:IsPlayLive() then
      return "play not live"
    end
    return "no enemy ball carrier"
  end
  function _o5633.GetPursuitBlock(_o6601, _o6602, _o6603, _o6604, _o6605)
    if not _o6602 then
      return "no character"
    end
    if _o6601:IsBenched(Services.Players.LocalPlayer) then
      return "benched"
    end
    if not _o6604 then
      return _o6601:DescribeCarrierGap()
    end
    if _o6601:GetStateValue("Throwable") == true ~= _o6605 then
      return _o6605 and "quarterback is out of the pocket" or "quarterback is still in the pocket"
    end
    if _o6603.PlatformStand or _o6603.WalkSpeed <= 0 then
      return "can't move"
    end
    return nil
  end
  function _o5633.PursueStep(_o6606, _o6607, _o6608, _o6609, _o6610, _o6611)
    local _o6612 = Services.Players.LocalPlayer.Character
    local _o6613, _o6614, _o6615 = _o6612 and _o6612:FindFirstChildOfClass("Humanoid"), _o6606:GetRootOf(_o6612), _o6606:IsPlayLive() and _o6606:GetEnemyCarrier()
    local _o6616 = _o6615 and _o6606:GetRootOf(_o6615.Character)
    local _o6617 = _o6606:GetPursuitBlock(_o6614, _o6613, _o6616, _o6611)
    if _o6617 then
      _o6609.Carrier = nil
      _o6606:ReleaseSteer(_o6607)
      return nil, _o6617
    end
    local _o6618, _o6619 = os.clock(), _o6608.Mode == "Blatant"
    if _o6615 ~= _o6609.Carrier then
      _o6609.Carrier = _o6615
      _o6609.Ready = _o6618 + (_o6619 and 0 or _o6606:GetReactionDelay(_o6608.DelayMin, _o6608.DelayMax))
    end
    if not _o6608.OverrideInput then
      local _o6620
      _o6620, _o6609.UserUntil = _o6606:IsUserOverriding(_o6607, _o6613, _o6609.UserUntil, _o6618)
      if _o6620 then
        return nil, "your movement input"
      end
    end
    if _o6618 < _o6609.Ready then
      _o6606:ReleaseSteer(_o6607)
      return nil, "reaction delay"
    end
    if _o6606:GetFlatDistance(_o6616.Position, _o6614.Position) > _o6608.MaxDistance then
      _o6606:ReleaseSteer(_o6607)
      return nil, "carrier too far"
    end
    if _o6606:IsPathWalled(_o6614.Position, _o6616.Position) then
      _o6606:ReleaseSteer(_o6607)
      return nil, "line wall in the way"
    end
    local _o6621 = _o6619 and math.max(_o6608.Speed, _o6613.WalkSpeed) or _o6613.WalkSpeed
    local _o6622 = _o6606:GetInterceptPoint(_o6614.Position, _o6621, _o6616, _o6608.Lead)
    local _o6623 = _o6606:GetFlatDirection(_o6614.Position, _o6622) or _o6606:GetFlatDirection(_o6614.Position, _o6616.Position)
    if not _o6623 then
      return nil, "already at the carrier"
    end
    if not _o6606:Steer(_o6607, _o6613, _o6623, nil, _o6608.OverrideInput) then
      return nil, "steering locked by a dive"
    end
    local _o6624 = (_o6621 - _o6613.WalkSpeed) * _o6610
    if _o6619 and _o6624 > 0 then
      _o6614.CFrame = _o6614.CFrame + _o6623 * math.min(_o6624, _o6606:GetFlatDistance(_o6622, _o6614.Position))
    end
    return _o6622
  end
  function _o5633.GetInterceptTime(_o6625, _o6626, _o6627, _o6628)
    local _o6629, _o6630, _o6631 = _o6627:Dot(_o6627) - _o6628 * _o6628, 2 * _o6626:Dot(_o6627), _o6626:Dot(_o6626)
    if math.abs(_o6629) < 0.001 then
      return _o6630 < 0 and -_o6631 / _o6630 or nil
    end
    local _o6632 = _o6630 * _o6630 - 4 * _o6629 * _o6631
    if _o6632 < 0 then
      return nil
    end
    local _o6633 = math.sqrt(_o6632)
    local _o6634, _o6635 = (-_o6630 - _o6633) / (2 * _o6629), (-_o6630 + _o6633) / (2 * _o6629)
    local _o6636, _o6637 = math.min(_o6634, _o6635), math.max(_o6634, _o6635)
    if _o6636 > 0 then
      return _o6636
    end
    return _o6637 > 0 and _o6637 or nil
  end
  function _o5633.GetInterceptPoint(_o6638, _o6639, _o6640, _o6641, _o6642)
    local _o6643 = _o6641.AssemblyLinearVelocity
    local _o6644, _o6645 = Vector3.new(_o6643.X, 0, _o6643.Z), Vector3.new(_o6641.Position.X - _o6639.X, 0, _o6641.Position.Z - _o6639.Z)
    local _o6646 = _o6638:GetInterceptTime(_o6645, _o6644, _o6640) or _o6638.ChaseMaxLead
    return _o6641.Position + _o6644 * math.min(_o6646, _o6638.ChaseMaxLead) * _o6642 / 100
  end
  function _o5633.StepTackleDive(_o6647, _o6648, _o6649, _o6650)
    if _o6648 and _o6648.PlatformStand then
      _o6649.AimedAt = nil
      _o6649.PressedAt = nil
      _o6649.DivedAt = _o6650
      _o6647:ReleaseSteer("Tackle")
      return "dove"
    end
    if not _o6648 or _o6649.PressedAt and _o6650 - _o6649.PressedAt > _o6647.DiveConfirmWindow then
      _o6649.AimedAt = nil
      _o6649.PressedAt = nil
      _o6649.RetryAt = _o6650 + _o6647.DiveRetryDelay
      _o6647:ReleaseSteer("Tackle")
      return "dive not confirmed"
    end
    _o6647:Steer("Tackle", _o6648, _o6649.Direction, _o6647.DiveSteerLock)
    if _o6649.PressedAt then
      return "waiting for the dive"
    end
    if _o6650 - _o6649.AimedAt < _o6647.DiveAimTime then
      return "aiming the dive"
    end
    _o6649.PressedAt = _o6650
    _o6647:PressDive(_o6648, _o6649.Direction)
    return "pressed dive"
  end
  function _o5633.GetTackleBlock(_o6651, _o6652, _o6653, _o6654, _o6655, _o6656, _o6657)
    if _o6653.Skip then
      return "skipped by miss chance"
    end
    if _o6657 > _o6652 + _o6651.TacklePrepRange then
      return "carrier out of range"
    end
    if os.clock() < (_o6653.RetryAt or 0) then
      return "retry delay"
    end
    if not _o6651:CanDiveTackle(_o6654, _o6653) then
      return "can't dive right now"
    end
    if _o6651:IsPathWalled(_o6655.Position, _o6656.Position) then
      return "line wall in the way"
    end
    return nil
  end
  function _o5633.IsSwatBall(_o6658, _o6659)
    local _o6660 = _o6658:GetBallSource(_o6659)
    if _o6658:IsMatch() then
      return _o6660 == "Enemy Passes"
    end
    return _o6660 == "Team Passes"
  end
  function _o5633.PickDefendAction(_o6661, _o6662)
    if _o6662.Action == "Mixed" then
      return math.random(1, 100) <= _o6662.InterceptChance and "Intercept" or "Swat"
    end
    return _o6662.Action == "Intercept" and "Intercept" or "Swat"
  end
  function _o5633.GetDefendRoll(_o6663, _o6664, _o6665, _o6666, _o6667)
    for _o6668, _o6669 in pairs(_o6664) do
      if not _o6668.Parent or _o6667 - _o6669.Seen > _o6663.CatchRollExpiry then
        _o6664[_o6668] = nil
      end
    end
    local _o6670 = _o6664[_o6665]
    if not _o6670 then
      local _o6671 = _o6666.Mode == "Blatant"
      _o6670 = {Skip = not _o6671 and math.random(1, 100) <= _o6666.MissChance, Ready = _o6667 + (_o6671 and 0 or _o6663:GetReactionDelay(_o6666.DelayMin, _o6666.DelayMax)), Action = _o6663:PickDefendAction(_o6666)}
      _o6664[_o6665] = _o6670
    end
    _o6670.Seen = _o6667
    return _o6670
  end
  function _o5633.GetDownfieldSign(_o6672)
    local _o6673, _o6674 = Services.Workspace:FindFirstChild("LineDown"), Services.Workspace:FindFirstChild("LineTogo")
    if not _o6672:IsMatch() or not _o6673 or not _o6674 or _o6673.Position.Z == _o6674.Position.Z then
      return nil
    end
    return _o6674.Position.Z > _o6673.Position.Z and 1 or -1
  end
  function _o5633.GetCoverageCandidates(_o6675)
    local _o6676, _o6677, _o6678, _o6679 = {}, Services.Players.LocalPlayer, _o6675:GetStateValue("Carrier"), _o6675:GetStateValue("QB")
    for _o6680, _o6681 in ipairs(Services.Players:GetPlayers()) do
      local _o6682 = _o6675:GetRootOf(_o6681.Character)
      if _o6682 and _o6681 ~= _o6677 and _o6681 ~= _o6678 and _o6681 ~= _o6679 and _o6675:IsOpponent(_o6681) and not _o6675:IsBenched(_o6681) then
        table.insert(_o6676, _o6682)
      end
    end
    for _o6683, _o6684 in ipairs(_o6675:GetPracticeBots(true)) do
      table.insert(_o6676, _o6675:GetRootOf(_o6684))
    end
    return _o6676
  end
  function _o5633.GetCoverageTarget(_o6685, _o6686, _o6687, _o6688, _o6689)
    if _o6686 == "Selected Player" then
      return _o6687 and _o6687 ~= Services.Players.LocalPlayer and _o6685:GetRootOf(_o6687.Character) or nil
    end
    local _o6690 = _o6685:GetCoverageCandidates()
    if _o6688 and table.find(_o6690, _o6688) then
      return _o6688
    end
    local _o6691, _o6692 = nil, math.huge
    for _o6693, _o6694 in ipairs(_o6690) do
      local _o6695 = _o6685:GetFlatDistance(_o6694.Position, _o6689.Position)
      if _o6695 < _o6692 then
        _o6691 = _o6694
        _o6692 = _o6695
      end
    end
    return _o6691
  end
  function _o5633.GetCoverageBlock(_o6696, _o6697, _o6698, _o6699)
    if not _o6699 then
      return "no character"
    end
    if _o6696:IsBenched(Services.Players.LocalPlayer) then
      return "benched"
    end
    if _o6696:IsCarrier(_o6697) then
      return "you have the ball"
    end
    if _o6698.PlatformStand or _o6698.WalkSpeed <= 0 then
      return "can't move"
    end
    if not _o6696:IsMatch() then
      return nil
    end
    if not _o6696:IsPlayLive() then
      return "play not live"
    end
    if _o6696:GetStateValue("Throwable") ~= true then
      return "quarterback is out of the pocket"
    end
    if not _o6696:GetEnemyCarrier() then
      return "your team has the ball"
    end
    return nil
  end
  function _o5633.GetLaggedSample(_o6700, _o6701, _o6702, _o6703, _o6704)
    local _o6705 = _o6703.AssemblyLinearVelocity
    table.insert(_o6701, {Time = _o6704, Position = _o6703.Position, Velocity = Vector3.new(_o6705.X, 0, _o6705.Z)})
    while #_o6701 > 1 and _o6704 - _o6701[2].Time >= _o6702 do
      table.remove(_o6701, 1)
    end
    while #_o6701 > 1 and _o6704 - _o6701[1].Time > _o6700.CoverageHistory do
      table.remove(_o6701, 1)
    end
    return _o6701[1]
  end
  function _o5633.GetCoveragePoint(_o6706, _o6707, _o6708, _o6709, _o6710)
    local _o6711, _o6712 = _o6707.Position + _o6707.Velocity * _o6708, _o6706:GetDownfieldSign()
    if _o6712 then
      return _o6711 + Vector3.new(0, 0, _o6712 * _o6710)
    end
    local _o6713 = _o6706:GetFlatDirection(_o6711, _o6709.Position)
    return _o6713 and _o6711 + _o6713 * _o6710 or _o6711
  end
  function _o5633.GetKickBall(_o6714)
    local _o6715 = Services.Workspace:FindFirstChild("KickerBall")
    if _o6715 then
      return _o6715
    end
    local _o6716 = _o6714:GetStateValue("Ball")
    return typeof(_o6716) == "Instance" and _o6716:IsA("BasePart") and _o6716 or nil
  end
  function _o5633.GetKickGoal(_o6717, _o6718)
    local _o6719, _o6720, _o6721, _o6722 = Services.Workspace:FindFirstChild("Models"), _o6717:IsMatch(), nil, math.huge
    if not _o6719 then
      return nil
    end
    for _o6723, _o6724 in ipairs(_o6719:GetChildren()) do
      if _o6724.Name == "Uprights1" or _o6720 and string.match(_o6724.Name, "^Uprights") then
        for _o6725, _o6726 in ipairs(_o6724:GetChildren()) do
          if _o6726:IsA("BasePart") and string.match(_o6726.Name, "^Fieldgoal") then
            local _o6727 = _o6717:GetFlatDistance(_o6726.Position, _o6718.Position)
            if _o6727 < _o6722 then
              _o6721 = _o6726
              _o6722 = _o6727
            end
          end
        end
      end
    end
    return _o6721
  end
  function _o5633.GetKickGravity(_o6728, _o6729)
    local _o6730 = _o6728:GetBallGravity(_o6729)
    if _o6730 >= _o6728.KickMaxGravity then
      return _o6728.KickGravity
    end
    return _o6730
  end
  function _o5633.IsFieldGoalKick(_o6731)
    if not _o6731:IsMatch() then
      return true
    end
    return _o6731:GetStateValue("PlayType") == "fieldgoal" or _o6731:GetStateValue("StatusTag") == "PAT"
  end
  function _o5633.GetKickHeight(_o6732, _o6733, _o6734, _o6735, _o6736, _o6737)
    local _o6738 = math.rad(_o6737)
    local _o6739 = _o6732:GetFlatDistance(_o6734, _o6733) / (_o6735 * math.cos(_o6738))
    return _o6733.Y + _o6735 * math.sin(_o6738) * _o6739 - _o6736 * _o6739 * _o6739 / 2
  end
  function _o5633.PickFieldGoalAngle(_o6740, _o6741, _o6742, _o6743, _o6744)
    local _o6745, _o6746, _o6747, _o6748, _o6749, _o6750 = _o6743 * _o6740.KickSpeedScale, _o6740:GetKickGravity(_o6741), _o6742.Position.Y - _o6742.Size.Y / 2, {}, _o6740.KickMinAngle, -math.huge
    for _o6751 = _o6740.KickMinAngle, _o6740.KickMaxAngle do
      local _o6752 = _o6740:GetKickHeight(_o6741.Position, _o6742.Position, _o6745, _o6746, _o6751)
      if _o6752 > _o6750 then
        _o6749 = _o6751
        _o6750 = _o6752
      end
      if _o6752 - _o6747 >= _o6744.Clearance then
        table.insert(_o6748, _o6751)
      end
    end
    local _o6753, _o6754 = _o6744.Arc == "Low" and _o6748[1] or _o6749, {}
    for _o6755, _o6756 in ipairs(_o6748) do
      if _o6744.Mode ~= "Blatant" and math.abs(_o6756 - _o6753) <= _o6740.KickLegitAngleSpread then
        table.insert(_o6754, _o6756)
      end
    end
    return #_o6754 > 0 and _o6754[math.random(1, #_o6754)] or _o6753, _o6750 - _o6747
  end
  function _o5633.PlanKick(_o6757, _o6758, _o6759)
    local _o6760 = _o6757:GetKickBall()
    if not _o6760 then
      return nil
    end
    local _o6761, _o6762 = _o6757.KickBasePower + _o6757.KickPowerRange * _o6757.KickSectionValues[_o6759], _o6757:IsFieldGoalKick() and _o6757:GetKickGoal(_o6760)
    if _o6762 then
      local _o6763, _o6764 = _o6757:PickFieldGoalAngle(_o6760, _o6762, _o6761, _o6758)
      return {Angle = _o6763, Power = _o6761, InRange = _o6764 >= 0}
    end
    local _o6765 = _o6758.Mode == "Blatant" and 0 or math.random(-_o6757.KickLegitAngleSpread, _o6757.KickLegitAngleSpread)
    return {Angle = math.clamp(math.round(_o6758.LongAngle) + _o6765, _o6757.KickMinAngle, _o6757.KickMaxAngle), Power = _o6761, InRange = true}
  end
  function _o5633.GetKickMeter(_o6766, _o6767)
    local _o6768 = Services.Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local _o6769, _o6770 = _o6768 and _o6768:FindFirstChild("KickerCompanion"), _o6767:FindFirstChild("Frame")
    local _o6771 = {Gui = _o6767, Buttons = _o6769 and _o6769:FindFirstChild("AngleBtns"), Cursors = {}}
    if not _o6770 then
      return nil
    end
    for _o6772, _o6773 in ipairs(_o6770:GetChildren()) do
      if _o6773:FindFirstChild("s4") then
        _o6771.Masks = _o6773
      elseif _o6773:IsA("Frame") then
        table.insert(_o6771.Cursors, _o6773)
      end
    end
    return _o6771.Masks and _o6771 or nil
  end
  function _o5633.CountKickMasks(_o6774, _o6775)
    local _o6776 = 0
    for _o6777, _o6778 in ipairs(_o6775.Masks:GetChildren()) do
      if _o6778:IsA("GuiObject") and string.sub(_o6778.Name, 1, 1) == "m" and _o6778.Visible then
        _o6776 = _o6776 + 1
      end
    end
    return _o6776
  end
  function _o5633.BeginKick(_o6779, _o6780, _o6781, _o6782)
    local _o6783, _o6784 = _o6781.Mode == "Blatant", _o6779:GetKickMeter(_o6780)
    table.clear(_o6782)
    _o6782.Gui = _o6780
    _o6782.Meter = _o6784
    _o6782.Seen = os.clock()
    _o6782.Section = _o6779.KickPowerSections[_o6781.Power] or _o6779.KickPowerSections.Perfect
    _o6782.Latency = 0
    _o6782.CursorSeen = {}
    _o6782.Masks = _o6784 and _o6779:CountKickMasks(_o6784) or 0
    _o6782.PowerSpread = _o6783 and 0 or (math.random() * 2 - 1) * _o6779.KickLegitPowerSpread
    _o6782.AccuracyOffset = _o6783 and 0 or (math.random() * 2 - 1) * _o6781.AccuracyError / 100 * _o6779.KickAccuracyBound
  end
  function _o5633.GetKickAngle(_o6785, _o6786)
    local _o6787 = _o6786.Buttons and _o6786.Buttons:FindFirstChild("TextLabel")
    return _o6787 and tonumber(string.match(_o6787.Text, "%d+")) or nil
  end
  function _o5633.StepKickAngle(_o6788, _o6789, _o6790, _o6791)
    local _o6792 = _o6788:GetKickAngle(_o6789.Meter)
    if not _o6792 or _o6792 == _o6790 or typeof(firesignal) ~= "function" then
      return true
    end
    if _o6791 - (_o6789.AngleAt or -math.huge) < _o6788.KickAngleGap then
      return false
    end
    local _o6793 = _o6789.Meter.Buttons:FindFirstChild(_o6792 < _o6790 and "Up" or "Down")
    _o6789.AngleAt = _o6791
    if _o6793 then
      pcall(firesignal, _o6793.MouseButton1Down)
      pcall(firesignal, _o6793.MouseButton1Up)
    end
    return false
  end
  function _o5633.ReadKickCursor(_o6794, _o6795)
    if not _o6795.Cursor then
      for _o6796, _o6797 in ipairs(_o6795.Meter.Cursors) do
        local _o6798, _o6799 = _o6797.Position.X.Scale, _o6795.CursorSeen[_o6797]
        _o6795.CursorSeen[_o6797] = _o6798
        if _o6799 and _o6799 ~= _o6798 then
          _o6795.Cursor = _o6797
          _o6795.CursorAt = _o6799
        end
      end
      if not _o6795.Cursor then
        return nil, 0
      end
    end
    local _o6800 = _o6795.Cursor.Position.X.Scale
    local _o6801 = _o6800 - _o6795.CursorAt
    _o6795.CursorAt = _o6800
    return _o6800, _o6801
  end
  function _o5633.GetKickSectionRange(_o6802, _o6803, _o6804)
    local _o6805, _o6806 = _o6803.Masks:FindFirstChild("s" .. _o6804), _o6803.Gui.AbsoluteSize.X
    if not _o6805 or _o6806 <= 0 then
      return nil
    end
    return _o6805.AbsolutePosition.X / _o6806, (_o6805.AbsolutePosition.X + _o6805.AbsoluteSize.X) / _o6806
  end
  function _o5633.HasKickCursorArrived(_o6807, _o6808, _o6809, _o6810, _o6811)
    local _o6812 = _o6808 + _o6809 * _o6810
    return (_o6811 - _o6812) * math.sign(_o6809) <= math.abs(_o6809) / 2, _o6812
  end
  function _o5633.IsKickPowerReady(_o6813, _o6814, _o6815, _o6816)
    if _o6816 == 0 then
      return false
    end
    for _o6817, _o6818 in ipairs({_o6814.Section, 8 - _o6814.Section}) do
      local _o6819, _o6820 = _o6813:GetKickSectionRange(_o6814.Meter, _o6818)
      if _o6819 then
        local _o6821 = (_o6819 + _o6820) / 2 + (_o6820 - _o6819) / 2 * _o6814.PowerSpread
        local _o6822, _o6823 = _o6813:HasKickCursorArrived(_o6815, _o6816, _o6814.Latency, _o6821)
        if _o6822 and _o6823 >= _o6819 and _o6823 < _o6820 then
          return true
        end
      end
    end
    return false
  end
  function _o5633.ClickMouse(_o6824)
    local _o6825 = Services.UserInputService:GetMouseLocation()
    VirtualInputMachine:SendMouseButtonEvent(_o6825.X, _o6825.Y, 0, true, game, 1)
    task.delay(_o6824.KickClickHold, function()
      VirtualInputMachine:SendMouseButtonEvent(_o6825.X, _o6825.Y, 0, false, game, 1)
    end)
  end
  function _o5633.StepKickPower(_o6826, _o6827, _o6828, _o6829, _o6830, _o6831, _o6832)
    if _o6826:CountKickMasks(_o6828.Meter) > _o6828.Masks then
      _o6828.PowerDone = true
      if _o6828.ClickFrames then
        _o6828.Latency = math.clamp(_o6828.ClickFrames, 0, _o6826.KickMaxLatency)
      end
      return
    end
    if _o6828.ClickedAt then
      _o6828.ClickFrames = _o6828.ClickFrames + 1
      if _o6832 - _o6828.ClickedAt > _o6826.KickClickTimeout then
        _o6828.ClickedAt = nil
        _o6828.ClickFrames = nil
      end
      return
    end
    if _o6831 and _o6832 - _o6828.Seen >= math.max(_o6827.Delay, _o6826.KickStartLock) and _o6826:IsKickPowerReady(_o6828, _o6829, _o6830) then
      _o6828.ClickedAt = _o6832
      _o6828.ClickFrames = 0
      _o6826:ClickMouse()
    end
  end
  function _o5633.IsFairCatchBound(_o6833)
    local _o6834, _o6835 = pcall(function()
      return Services.ContextActionService:GetBoundActionInfo(_o6833.FairCatchAction)
    end)
    return _o6834 and typeof(_o6835) == "table" and _o6835.title == _o6833.FairCatchTitle
  end
  function _o5633.GetIncomingKick(_o6836)
    local _o6837 = _o6836:GetLiveBalls()
    local _o6838 = _o6836:GetRaycastIgnore(_o6837)
    for _o6839, _o6840 in ipairs(_o6837) do
      if _o6836:GetBallSource(_o6840) == "Kicks" then
        local _o6841 = _o6836:PredictBallLanding(_o6840, _o6838)
        if _o6841 then
          return _o6841
        end
      end
    end
    return nil
  end
  function _o5633.IsDefenderNear(_o6842, _o6843, _o6844, _o6845)
    for _o6846, _o6847 in ipairs(_o6842:GetOpponentRoots()) do
      local _o6848 = _o6847.AssemblyLinearVelocity
      local _o6849 = _o6847.Position + Vector3.new(_o6848.X, 0, _o6848.Z) * _o6844
      if _o6842:GetFlatDistance(_o6849, _o6843) <= _o6845 then
        return true
      end
    end
    return false
  end
  function _o5633.IsIdleTimerScript(_o6850, _o6851)
    local _o6852, _o6853 = pcall(debug.info, _o6851, "s")
    if _o6852 and typeof(_o6853) == "string" and _o6853:sub(-#_o6850.IdleTimerScript) == _o6850.IdleTimerScript then
      return true
    end
    local _o6854, _o6855 = pcall(getfenv, _o6851)
    local _o6856 = _o6854 and typeof(_o6855) == "table" and rawget(_o6855, "script")
    return typeof(_o6856) == "Instance" and _o6856.Name == _o6850.IdleTimerScript
  end
  function _o5633.GetIdleTimerSlot(_o6857, _o6858)
    if not _o6857:IsIdleTimerScript(_o6858) then
      return nil
    end
    local _o6859, _o6860 = pcall(debug.getupvalues, _o6858)
    if not _o6859 or typeof(_o6860) ~= "table" then
      return nil
    end
    local _o6861, _o6862 = 0, nil
    for _o6863, _o6864 in pairs(_o6860) do
      _o6861 = _o6861 + 1
      if typeof(_o6864) == "number" then
        if _o6862 then
          return nil
        end
        _o6862 = _o6863
      end
    end
    if _o6861 > _o6857.IdleTimerMaxUpvalues then
      return nil
    end
    return _o6862
  end
  function _o5633.GetIdleTimers(_o6865)
    local _o6866 = {}
    if typeof(getconnections) ~= "function" or typeof(debug.getupvalues) ~= "function" or typeof(debug.getupvalue) ~= "function" or typeof(debug.setupvalue) ~= "function" then
      return _o6866
    end
    for _o6867, _o6868 in ipairs({Services.UserInputService.LastInputTypeChanged, Services.UserInputService.InputBegan}) do
      local _o6869, _o6870 = pcall(getconnections, _o6868)
      if _o6869 and typeof(_o6870) == "table" then
        for _o6871, _o6872 in ipairs(_o6870) do
          local _o6873, _o6874 = pcall(function()
            return _o6872.Function
          end)
          local _o6875 = _o6873 and typeof(_o6874) == "function" and _o6865:GetIdleTimerSlot(_o6874)
          if _o6875 then
            table.insert(_o6866, {Function = _o6874, Slot = _o6875})
          end
        end
      end
    end
    return _o6866
  end
  function _o5633.RefreshIdleTimers(_o6876, _o6877)
    local _o6878 = tick()
    for _o6879, _o6880 in ipairs(_o6877) do
      local _o6881, _o6882 = pcall(debug.getupvalue, _o6880.Function, _o6880.Slot)
      if _o6881 and typeof(_o6882) == "number" and _o6878 - _o6882 > _o6876.IdleRefreshAfter then
        pcall(debug.setupvalue, _o6880.Function, _o6880.Slot, _o6878)
      end
    end
  end
  function _o5633.GetBenchState(_o6883)
    local _o6884 = Services.Players.LocalPlayer:FindFirstChild("BenchTag")
    if not _o6884 or not _o6884:IsA("StringValue") then
      return nil
    end
    if _o6884.Value == "False" then
      return "Playing"
    end
    if _o6884.Value == "True" then
      return "Benched"
    end
    local _o6885 = tonumber(_o6884.Value)
    return _o6885 and "Timed" or nil, _o6885
  end
  return _o5633
end
_o5214["Games/Football Fusion 3/Loader.lua"] = function(...)
  return function(_o6886)
    local _o6887 = {MainTabGroup = _o6886:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o6886:TabGroup({Name = "Player"}), ThirdTabGroup = _o6886:TabGroup({Name = "Universal"}), FourthTabGroup = _o6886:TabGroup({Name = "Utilities"}), FifthTabGroup = _o6886:TabGroup({Name = "Settings"})}
    local _o6888 = {Offense = _o6887.MainTabGroup:Tab({Name = "Offense", Image = "rbxassetid://10734977012"}), Defense = _o6887.MainTabGroup:Tab({Name = "Defense", Image = "rbxassetid://10734951847"}), SpecialTeams = _o6887.MainTabGroup:Tab({Name = "Special Teams", Image = "rbxassetid://10709782230"}), Player = _o6887.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o6887.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o6887.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o6887.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o6887.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o6887.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o6887.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o6887.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o6887.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o6887.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o6889 = {["Passing Assist"] = _o6888.Offense:Section({Side = "Left"}), ["Blocking Assist"] = _o6888.Offense:Section({Side = "Left"}), ["Receiving Assist"] = _o6888.Offense:Section({Side = "Right"}), ["Tackle Assist"] = _o6888.Defense:Section({Side = "Left"}), ["Coverage Assist"] = _o6888.Defense:Section({Side = "Right"}), ["Pass Rush"] = _o6888.Defense:Section({Side = "Right"}), ["Kicking Assist"] = _o6888.SpecialTeams:Section({Side = "Left"}), ["Match Utilities"] = _o6888.Player:Section({Side = "Left"}), ["Client Movement"] = _o6888.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o6888.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o6888.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o6888.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o6888.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Perception Options"] = _o6888.Visuals:Section({Side = "Right"}), ["Extrasensory Perception"] = _o6888.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o6888.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o6888.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o6888.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o6888.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o6888.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o6888.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o6888.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o6888.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o6888.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o6888.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o6888.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o6888.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o6888.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o6888.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o6888.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o6888.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o6888.Server:Section({Side = "Left"}), ["Server Information"] = _o6888.Server:Section({Side = "Left"}), ["Player Information"] = _o6888.Server:Section({Side = "Left"}), ["Staff Watch"] = _o6888.Server:Section({Side = "Right"}), ["Server Logs"] = _o6888.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o6888.Server:Section({Side = "Right"}), ["Developer Mode"] = _o6888.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o6888.Debug:Section({Side = "Right"}), ["Log Reports"] = _o6888.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o6888.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o6888.Settings:Section({Side = "Right"})}
    return {TabGroups = _o6887, AvailableTabs = _o6888, Sections = _o6889}
  end
end
_o5214["Games/Football Fusion 3/Pre.lua"] = function(...)
  getgenv().FootballFusionLibrary = require("Games/Football Fusion 3/Library/FootballFusionLibrary.lua")
  FootballFusionLibrary:DisableErrorConnections()
  if Utility:IsSetting("DeveloperMode") then
    require("Games/Football Fusion 3/Library/DebugLog.lua"):Start()
  end
end
if type(_o5212) == "function" then
  _o5212(_o5214, _o5213, _o5215, _o5216)
end
return true
