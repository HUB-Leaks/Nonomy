local _o4876 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o4877 = {}
local _o4878 = {}
local _o4879 = {["Games/untitled boxing game/Features/Ability Automation.lua"] = "Ability Automation", ["Games/untitled boxing game/Features/Animation Changer.lua"] = "Animation Changer", ["Games/untitled boxing game/Features/Attack Indicators.lua"] = "Attack Indicators", ["Games/untitled boxing game/Features/Auto Attack.lua"] = "Auto Attack", ["Games/untitled boxing game/Features/Auto Block.lua"] = "Auto Block", ["Games/untitled boxing game/Features/Auto Counter.lua"] = "Auto Counter", ["Games/untitled boxing game/Features/Auto Dodge.lua"] = "Auto Dodge", ["Games/untitled boxing game/Features/Auto Feint.lua"] = "Auto Feint", ["Games/untitled boxing game/Features/Auto Spin.lua"] = "Auto Spin", ["Games/untitled boxing game/Features/Cosmetics.lua"] = "Cosmetics", ["Games/untitled boxing game/Features/Defense Priority.lua"] = "Defense Priority", ["Games/untitled boxing game/Features/Fight Camera.lua"] = "Fight Camera", ["Games/untitled boxing game/Features/Lock On.lua"] = "Lock On", ["Games/untitled boxing game/Features/Reach.lua"] = "Reach", ["Games/untitled boxing game/Features/Reward Claiming.lua"] = "Reward Claiming", ["Games/untitled boxing game/Features/Ring Queue.lua"] = "Ring Queue", ["Games/untitled boxing game/Features/Stat Changer.lua"] = "Stat Changer", ["Games/untitled boxing game/Features/Status Protection.lua"] = "Status Protection", ["Games/untitled boxing game/Features/Unlock All.lua"] = "Unlock All"}
local _o4880 = {["Games/untitled boxing game/Features/Ability Automation.lua"] = {}, ["Games/untitled boxing game/Features/Animation Changer.lua"] = {}, ["Games/untitled boxing game/Features/Attack Indicators.lua"] = {}, ["Games/untitled boxing game/Features/Auto Attack.lua"] = {}, ["Games/untitled boxing game/Features/Auto Block.lua"] = {}, ["Games/untitled boxing game/Features/Auto Counter.lua"] = {}, ["Games/untitled boxing game/Features/Auto Dodge.lua"] = {}, ["Games/untitled boxing game/Features/Auto Feint.lua"] = {}, ["Games/untitled boxing game/Features/Auto Spin.lua"] = {}, ["Games/untitled boxing game/Features/Cosmetics.lua"] = {}, ["Games/untitled boxing game/Features/Defense Priority.lua"] = {}, ["Games/untitled boxing game/Features/Fight Camera.lua"] = {}, ["Games/untitled boxing game/Features/Lock On.lua"] = {}, ["Games/untitled boxing game/Features/Reach.lua"] = {}, ["Games/untitled boxing game/Features/Reward Claiming.lua"] = {}, ["Games/untitled boxing game/Features/Ring Queue.lua"] = {}, ["Games/untitled boxing game/Features/Stat Changer.lua"] = {}, ["Games/untitled boxing game/Features/Status Protection.lua"] = {}, ["Games/untitled boxing game/Features/Unlock All.lua"] = {"getsenv"}}
_o4878["Games/untitled boxing game/Features/Ability Automation.lua"] = function(...)
  local _o4881 = "Ability Automation"
  Sections[_o4881]:Toggle({Name = "Auto Ultimate", KeybindEnabled = true, Default = false, Callback = function(_o4882)
    if not _o4882 then
      Utility:KillMaidInstance("AutoUltimate")
      return
    end
    Maid.AutoUltimate = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Ultimate"].State do
        local _o4883, _o4884 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
        local _o4885 = UntitledBoxingGameLibrary:GetState(_o4884, "CharacterData")
        local _o4886 = _o4885 and _o4885.UltimateEnergy.Value >= UntitledBoxingGameLibrary.EnergyReady and UntitledBoxingGameLibrary:GetBestTarget(_o4884, _o4883["Ultimate_Range"]:GetValue(), "Closest", {SkipKnocked = true, RingOnly = _o4883["Ultimate_Ring_Opponent_Only"].State})
        if _o4886 and (not _o4883["Only_On_Stunned_Target"].State or UntitledBoxingGameLibrary:IsStunned(_o4886)) and UntitledBoxingGameLibrary:GetEnergyPercent(_o4886, "Health") <= _o4883["Target_Health_Threshold"]:GetValue() then
          if math.random(1, 100) <= _o4883["Ultimate_Chance"]:GetValue() then
            UntitledBoxingGameLibrary:FaceTarget(_o4884:FindFirstChild("HumanoidRootPart"), _o4886)
            UntitledBoxingGameLibrary:Attack("Ultimate")
          end
          task.wait(UntitledBoxingGameLibrary.AbilityRollCooldown)
        end
        task.wait(0.050000000000000003)
      end
    end)
  end}, "WriteHere")
  Sections[_o4881]:CheckBox({Name = "Only On Stunned Target", Default = true, Callback = function(_o4887)
  end}, "WriteHere")
  Sections[_o4881]:CheckBox({Name = "Ring Opponent Only", Default = false, Callback = function(_o4888)
  end}, "Ultimate_Ring_Opponent_Only")
  Sections[_o4881]:Slider({Name = "Ultimate Range", DisplayMethod = "Round", Minimum = 3, Maximum = 25, Default = 8, Callback = function(_o4889)
  end}, "WriteHere")
  Sections[_o4881]:Slider({Name = "Ultimate Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 100, Callback = function(_o4890)
  end}, "WriteHere")
  Sections[_o4881]:Slider({Name = "Target Health Threshold", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 100, Callback = function(_o4891)
  end}, "WriteHere")
  Sections[_o4881]:Divider()
  Sections[_o4881]:Toggle({Name = "Auto Special", KeybindEnabled = true, Default = false, Callback = function(_o4892)
    if not _o4892 then
      Utility:KillMaidInstance("AutoSpecial")
      return
    end
    Maid.AutoSpecial = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Special"].State do
        local _o4893, _o4894 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
        local _o4895 = UntitledBoxingGameLibrary:GetState(_o4894, "CharacterData")
        local _o4896 = _o4895 and _o4895.AbilityEnergy.Value >= UntitledBoxingGameLibrary.EnergyReady and UntitledBoxingGameLibrary:GetBestTarget(_o4894, _o4893["Special_Range"]:GetValue(), "Closest", {SkipKnocked = true})
        if _o4896 and (not _o4893["Only_Mid_Combo"].State or (_o4894:GetAttribute("CurrentPunch") or 1) > 1) then
          if math.random(1, 100) <= _o4893["Special_Chance"]:GetValue() then
            UntitledBoxingGameLibrary:FaceTarget(_o4894:FindFirstChild("HumanoidRootPart"), _o4896)
            UntitledBoxingGameLibrary:Attack("Special")
          end
          task.wait(UntitledBoxingGameLibrary.AbilityRollCooldown)
        end
        task.wait(0.050000000000000003)
      end
    end)
  end}, "WriteHere")
  Sections[_o4881]:CheckBox({Name = "Only Mid Combo", Default = false, Callback = function(_o4897)
  end}, "WriteHere")
  Sections[_o4881]:Slider({Name = "Special Range", DisplayMethod = "Round", Minimum = 3, Maximum = 40, Default = 12, Callback = function(_o4898)
  end}, "WriteHere")
  Sections[_o4881]:Slider({Name = "Special Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 100, Callback = function(_o4899)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Animation Changer.lua"] = function(...)
  local _o4900 = "Animation Changer"
  Sections[_o4900]:Toggle({Name = "Enable Animation Changer", KeybindEnabled = true, Default = false, Callback = function(_o4901)
    if not _o4901 then
      Utility:KillMaidInstance("AnimationChangerLoop")
      Utility:KillMaidInstance("AnimationChangerRestore")
      return
    end
    Utility:KillMaidInstance("AnimationChangerRestore")
    local _o4902 = {Restores = {}, Signature = nil}
    local function _o4903()
      for _o4904, _o4905 in ipairs(_o4902.Restores) do
        _o4905()
      end
      _o4902.Restores = {}
    end
    Maid.AnimationChangerRestore = _o4903
    Maid.AnimationChangerLoop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Animation_Changer"].State do
        local _o4906, _o4907 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
        local _o4908, _o4909 = UntitledBoxingGameLibrary:GetCurrentStyle(_o4907)
        local _o4910 = _o4906["Animation_Style"]:GetSelected()
        local _o4911, _o4912, _o4913, _o4914, _o4915 = UntitledBoxingGameLibrary:GetStyles()[_o4910], _o4906["Movement_Animations"].State, _o4906["Attack_Animations"].State, _o4906["Block_Animations"].State, _o4906["Ultimate_Animations"].State
        local _o4916 = table.concat({tostring(_o4907), tostring(_o4908), tostring(_o4910), tostring(_o4912), tostring(_o4913), tostring(_o4914), tostring(_o4915)}, "|")
        if _o4909 and _o4911 and _o4916 ~= _o4902.Signature then
          _o4903()
          _o4902.Signature = _o4916
          if _o4908 ~= _o4910 then
            if _o4913 then
              for _o4917, _o4918 in ipairs(UntitledBoxingGameLibrary.AttackAnimationGroups) do
                local _o4919 = UntitledBoxingGameLibrary:MapAnimationIds(UntitledBoxingGameLibrary:CollectAnimationTables(_o4909[_o4918]), UntitledBoxingGameLibrary:CollectAnimationTables(_o4911[_o4918]))
                table.insert(_o4902.Restores, function()
                  UntitledBoxingGameLibrary:RestoreNumbers(_o4919, "AnimId")
                end)
              end
            end
            if _o4915 then
              local _o4920 = UntitledBoxingGameLibrary:MapAnimationIds(UntitledBoxingGameLibrary:CollectAnimationTables(_o4909.UltimateInfo), UntitledBoxingGameLibrary:CollectAnimationTables(_o4911.UltimateInfo))
              table.insert(_o4902.Restores, function()
                UntitledBoxingGameLibrary:RestoreNumbers(_o4920, "AnimId")
              end)
            end
            if _o4914 and _o4909.BlockAnimations then
              local _o4921 = _o4909.BlockAnimations
              local _o4922 = UntitledBoxingGameLibrary:CopyFields(_o4921, _o4911.BlockAnimations)
              table.insert(_o4902.Restores, function()
                for _o4923, _o4924 in pairs(_o4922) do
                  _o4921[_o4923] = _o4924
                end
              end)
            end
            if _o4912 then
              local _o4925, _o4926 = UntitledBoxingGameLibrary:GetAnimationCache(_o4907)
              if _o4925 and _o4926 and not _o4925[_o4910] then
                pcall(_o4926, _o4910)
              end
              if _o4925 and _o4925[_o4910] and _o4925[_o4908] then
                local _o4927 = _o4925[_o4908]
                UntitledBoxingGameLibrary:StopMovementTracks(_o4927)
                _o4925[_o4908] = _o4925[_o4910]
                table.insert(_o4902.Restores, function()
                  UntitledBoxingGameLibrary:StopMovementTracks(_o4925[_o4908])
                  _o4925[_o4908] = _o4927
                end)
              end
            end
          end
        end
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o4900]:Divider()
  Sections[_o4900]:CheckBox({Name = "Movement Animations", Default = true, Callback = function(_o4928)
  end}, "WriteHere")
  Sections[_o4900]:CheckBox({Name = "Attack Animations", Default = true, Callback = function(_o4929)
  end}, "WriteHere")
  Sections[_o4900]:CheckBox({Name = "Block Animations", Default = true, Callback = function(_o4930)
  end}, "WriteHere")
  Sections[_o4900]:CheckBox({Name = "Ultimate Animations", Default = false, Callback = function(_o4931)
  end}, "WriteHere")
  Sections[_o4900]:Divider()
  Sections[_o4900]:Dropdown({Name = "Animation Style", Search = true, Multi = false, Required = true, Options = UntitledBoxingGameLibrary:GetStyleNames(), Default = 1, Callback = function(_o4932)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Attack Indicators.lua"] = function(...)
  local _o4933 = "Attack Indicators"
  Sections[_o4933]:Toggle({Name = "Enable Attack Indicators", KeybindEnabled = true, Default = false, Callback = function(_o4934)
    if not _o4934 then
      Utility:KillMaidInstance("AttackIndicatorEvent")
      Utility:KillMaidInstance("AttackIndicatorStep")
      Utility:KillMaidInstance("AttackIndicatorFolder")
      return
    end
    local _o4935 = Instance.new("Folder")
    _o4935.Name = "AttackIndicators"
    _o4935.Parent = gethui and gethui() or Services.CoreGui
    Maid.AttackIndicatorFolder = _o4935
    local _o4936, _o4937 = {}, {}
    Maid.AttackIndicatorEvent = Services.ReplicatedStorage.RemoteEvents.ReplicateTryAttack.OnClientEvent:Connect(function(_o4938)
      local _o4939, _o4940 = NonomyLibrary:ReturnFeatures(), UntitledBoxingGameLibrary:DecodeAttack(_o4938)
      if not _o4940 or _o4940.Character == Utility:GetCharacterTimeout() then
        return
      end
      local _o4941, _o4942 = _o4940.Type ~= "Lights", _o4940.IsFeint and _o4939["Show_Feints"].State or _o4940.Type == "Lights" and _o4939["Show_Lights"].State or _o4940.Type == "Ultimates" and _o4939["Show_Ultimates"].State or (_o4940.Type == "Heavies" or _o4940.Type == "Specials") and _o4939["Show_Heavies"].State
      if not _o4942 then
        return
      end
      _o4936[_o4940.Character] = {Name = _o4940.IsFeint and "FEINT" or UntitledBoxingGameLibrary.IndicatorTypeNames[_o4940.Type], Color = _o4940.IsFeint and _o4939["Feint_Color"].Color or _o4941 and _o4939["Heavy_Color"].Color or _o4939["Light_Color"].Color, Impact = os.clock() + _o4940.Remaining}
    end)
    Maid.AttackIndicatorStep = Services.RunService.Heartbeat:Connect(function()
      local _o4943, _o4944 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
      local _o4945, _o4946, _o4947, _o4948, _o4949 = _o4944 and _o4944:FindFirstChild("HumanoidRootPart"), Services.Workspace:FindFirstChild("Live"), _o4943["Indicator_Range"]:GetValue(), _o4943["Indicator_Size"]:GetValue() / 100, {}
      for _o4950, _o4951 in ipairs(_o4945 and _o4946 and _o4946:GetChildren() or {}) do
        local _o4952 = _o4951:FindFirstChild("Head")
        if _o4951 ~= _o4944 and _o4952 and _o4951.PrimaryPart and (_o4951.PrimaryPart.Position - _o4945.Position).Magnitude <= _o4947 then
          local _o4953, _o4954 = UntitledBoxingGameLibrary:GetIndicatorLines(_o4951, _o4943["Show_Opponent_Stamina"].State, _o4943["Show_Opponent_Block_Energy"].State, _o4943["Show_Opponent_Style"].State), _o4936[_o4951]
          if _o4954 and os.clock() < _o4954.Impact + UntitledBoxingGameLibrary.IndicatorLinger then
            table.insert(_o4953, 1, UntitledBoxingGameLibrary:ColorTag(string.format("%s %.2f", _o4954.Name, math.max(_o4954.Impact - os.clock(), 0)), _o4954.Color))
          else
            _o4936[_o4951] = nil
          end
          if #_o4953 > 0 then
            local _o4955 = _o4937[_o4951]
            if not _o4955 or not _o4955.Parent or _o4955.Adornee ~= _o4952 then
              _o4955 = UntitledBoxingGameLibrary:CreateIndicator(_o4935, _o4952)
              _o4937[_o4951] = _o4955
            end
            _o4955.Size = UDim2.fromOffset(UntitledBoxingGameLibrary.IndicatorSize.X * _o4948, UntitledBoxingGameLibrary.IndicatorSize.Y * _o4948)
            _o4955.Label.Text = table.concat(_o4953, "\n")
            _o4949[_o4951] = true
          end
        end
      end
      for _o4956, _o4957 in pairs(_o4937) do
        if not _o4949[_o4956] then
          _o4957:Destroy()
          _o4937[_o4956] = nil
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4933]:Divider()
  Sections[_o4933]:CheckBox({Name = "Show Lights", Default = true, Callback = function(_o4958)
  end}, "WriteHere")
  Sections[_o4933]:CheckBox({Name = "Show Heavies", Default = true, Callback = function(_o4959)
  end}, "WriteHere")
  Sections[_o4933]:CheckBox({Name = "Show Ultimates", Default = true, Callback = function(_o4960)
  end}, "WriteHere")
  Sections[_o4933]:CheckBox({Name = "Show Feints", Default = true, Callback = function(_o4961)
  end}, "WriteHere")
  Sections[_o4933]:Divider()
  Sections[_o4933]:CheckBox({Name = "Show Opponent Stamina", Default = true, Callback = function(_o4962)
  end}, "WriteHere")
  Sections[_o4933]:CheckBox({Name = "Show Opponent Block Energy", Default = false, Callback = function(_o4963)
  end}, "WriteHere")
  Sections[_o4933]:CheckBox({Name = "Show Opponent Style", Default = false, Callback = function(_o4964)
  end}, "WriteHere")
  Sections[_o4933]:Divider()
  Sections[_o4933]:Slider({Name = "Indicator Range", DisplayMethod = "Round", Minimum = 10, Maximum = 100, Default = 30, Callback = function(_o4965)
  end}, "WriteHere")
  Sections[_o4933]:Slider({Name = "Indicator Size", DisplayMethod = "Percent", Minimum = 50, Maximum = 200, Default = 100, Callback = function(_o4966)
  end}, "WriteHere")
  Sections[_o4933]:Divider()
  Sections[_o4933]:ColorPicker({Name = "Light Color", Default = Color3.fromRGB(124, 233, 255), Callback = function(_o4967)
  end}, "WriteHere")
  Sections[_o4933]:ColorPicker({Name = "Heavy Color", Default = Color3.fromRGB(255, 170, 60), Callback = function(_o4968)
  end}, "WriteHere")
  Sections[_o4933]:ColorPicker({Name = "Feint Color", Default = Color3.fromRGB(255, 103, 106), Callback = function(_o4969)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Auto Attack.lua"] = function(...)
  local _o4970 = "Auto Attack"
  Sections[_o4970]:Toggle({Name = "Enable Auto Attack", KeybindEnabled = true, Default = false, Callback = function(_o4971)
    if not _o4971 then
      Utility:KillMaidInstance("AutoAttack")
      return
    end
    Maid.AutoAttack = task.spawn(function()
      local _o4972 = 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Attack"].State do
        local _o4973, _o4974 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
        local _o4975, _o4976, _o4977 = _o4974 and _o4974:FindFirstChild("HumanoidRootPart"), {RingOnly = _o4973["Ring_Opponent_Only"].State, SkipBlocking = _o4973["Skip_Blocking_Targets"].State, SkipKnocked = _o4973["Skip_Knocked_Targets"].State}, nil
        if _o4975 then
          if _o4973["Require_Lock_On"].State then
            _o4977 = UntitledBoxingGameLibrary:GetLockedTarget(_o4974)
            _o4977 = _o4977 and UntitledBoxingGameLibrary:IsValidTarget(_o4974, _o4977, _o4973["Attack_Range"]:GetValue(), _o4976) and _o4977 or nil
          else
            _o4977 = UntitledBoxingGameLibrary:GetBestTarget(_o4974, _o4973["Attack_Range"]:GetValue(), _o4973["Attack_Target_Priority"]:GetSelected(), _o4976)
          end
        end
        local _o4978 = _o4977 and _o4973["Stop_On_Low_Stamina"].State and UntitledBoxingGameLibrary:GetEnergyPercent(_o4974, "Stamina") < _o4973["Low_Stamina_Threshold"]:GetValue()
        if _o4977 and not _o4978 then
          _o4972 = _o4972 + 1
          if _o4973["Face_Target"].State then
            UntitledBoxingGameLibrary:FaceTarget(_o4975, _o4977)
          end
          UntitledBoxingGameLibrary:Attack(UntitledBoxingGameLibrary:PickAttackKind(_o4973["Attack_Pattern"]:GetSelected(), _o4973["Heavy_Chance"]:GetValue(), _o4972))
          task.wait(UntitledBoxingGameLibrary:RandomBetween(_o4973["Attack_Delay_Range"]:GetMinimum(), _o4973["Attack_Delay_Range"]:GetMaximum()))
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o4970]:Divider()
  Sections[_o4970]:CheckBox({Name = "Require Lock On", Default = false, Callback = function(_o4979)
  end}, "WriteHere")
  Sections[_o4970]:CheckBox({Name = "Face Target", Default = true, Callback = function(_o4980)
  end}, "WriteHere")
  Sections[_o4970]:CheckBox({Name = "Ring Opponent Only", Default = false, Callback = function(_o4981)
  end}, "WriteHere")
  Sections[_o4970]:CheckBox({Name = "Skip Blocking Targets", Default = false, Callback = function(_o4982)
  end}, "WriteHere")
  Sections[_o4970]:CheckBox({Name = "Skip Knocked Targets", Default = true, Callback = function(_o4983)
  end}, "WriteHere")
  Sections[_o4970]:Divider()
  Sections[_o4970]:Slider({Name = "Attack Range", DisplayMethod = "Round", Minimum = 3, Maximum = 25, Default = 10, Callback = function(_o4984)
  end}, "WriteHere")
  Sections[_o4970]:Dropdown({Name = "Attack Target Priority", Search = false, Multi = false, Required = true, Options = UntitledBoxingGameLibrary.TargetPriorities, Default = 1, Callback = function(_o4985)
  end}, "WriteHere")
  Sections[_o4970]:Divider()
  Sections[_o4970]:Slider({Name = "Heavy Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 20, Callback = function(_o4986)
  end}, "WriteHere")
  Sections[_o4970]:RangeSlider({Name = "Attack Delay Range", Minimum = 0, Maximum = 1, DefaultMin = 0.050000000000000003, DefaultMax = 0.14999999999999999, DisplayMethod = "Hundredths", Callback = function(_o4987, _o4988)
  end, OnInputComplete = function(_o4989, _o4990)
  end}, "WriteHere")
  Sections[_o4970]:Dropdown({Name = "Attack Pattern", Search = false, Multi = false, Required = true, Options = UntitledBoxingGameLibrary.AttackPatterns, Default = 1, Callback = function(_o4991)
  end}, "WriteHere")
  Sections[_o4970]:Divider()
  Sections[_o4970]:CheckBox({Name = "Stop On Low Stamina", Default = true, Callback = function(_o4992)
  end}, "WriteHere")
  Sections[_o4970]:Slider({Name = "Low Stamina Threshold", DisplayMethod = "Round", Minimum = 0, Maximum = 100, Default = 20, Callback = function(_o4993)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Auto Block.lua"] = function(...)
  local _o4994 = "Auto Block"
  Sections[_o4994]:Toggle({Name = "Enable Auto Block", KeybindEnabled = true, Default = false, Callback = function(_o4995)
    if not _o4995 then
      Utility:KillMaidInstance("AutoBlockAttack")
      Utility:KillMaidInstance("AutoBlockRelease")
      if not UntitledBoxingGameLibrary:IsBlockKeyHeld() then
        UntitledBoxingGameLibrary:SetBlock(false)
      end
      return
    end
    local _o4996 = 0
    Maid.AutoBlockAttack = Services.ReplicatedStorage.RemoteEvents.ReplicateTryAttack.OnClientEvent:Connect(function(_o4997)
      local _o4998, _o4999 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
      local _o5000, _o5001 = _o4999 and _o4999:FindFirstChild("HumanoidRootPart"), UntitledBoxingGameLibrary:DecodeAttack(_o4997)
      local _o5002 = _o5001 and _o5001.Character.PrimaryPart
      if not _o5000 or not _o5002 or _o5001.Character == _o4999 then
        return
      end
      local _o5003 = (_o5002.Position - _o5000.Position).Magnitude
      _o5001.Remaining = UntitledBoxingGameLibrary:GetImpactDelay(_o5001, _o5003)
      local _o5004 = UntitledBoxingGameLibrary:PickDefense(UntitledBoxingGameLibrary:GetAttackRoll(_o5001), {{"Block", _o4998["Block_Chance"]:GetValue(), _o4998["Block_Against"]:IsSelected(_o5001.Type) and UntitledBoxingGameLibrary:IsThreatInRange(_o5001, _o5003, _o4998["Block_Range"]:GetValue()) and (not _o4998["Block_Ring_Opponent_Only"].State or UntitledBoxingGameLibrary:IsOpponent(_o4999, _o5001.Character))}, {"Dodge", _o4998["Dodge_Chance"]:GetValue(), _o4998["Enable_Auto_Dodge"].State and _o4998["Dodge_Against"]:IsSelected(_o5001.Type) and UntitledBoxingGameLibrary:IsThreatInRange(_o5001, _o5003, _o4998["Dodge_Range"]:GetValue()) and not (_o5001.IsFeint and _o4998["Dodge_Ignore_Feints"].State), UntitledBoxingGameLibrary:CanDodgeAttack(_o4999, _o5001, _o4998["Dodge_Direction"]:GetSelected(), _o4998["Save_Dash_Stamina"].State and _o4998["Dash_Stamina_Threshold"]:GetValue() or 0)}, {"Counter", _o4998["Counter_Chance"]:GetValue(), _o4998["Enable_Auto_Counter"].State and _o4998["Counter_Against"]:IsSelected(_o5001.Type) and _o5003 <= _o4998["Counter_Range"]:GetValue(), not UntitledBoxingGameLibrary:IsStunned(_o4999) and UntitledBoxingGameLibrary:CanCounterInTime(_o4999, _o5001, _o4998["Counter_With"]:GetSelected())}})
      if _o5004 ~= "Block" then
        return
      end
      local _o5005, _o5006 = os.clock() + _o5001.Remaining, UntitledBoxingGameLibrary:RandomBetween(_o4998["Block_Lead_Range"]:GetMinimum(), _o4998["Block_Lead_Range"]:GetMaximum())
      if _o4998["Compensate_Ping"].State then
        _o5006 = _o5006 + UntitledBoxingGameLibrary:GetHalfPing()
      end
      task.delay(math.max(_o5001.Remaining - _o5006, 0), function()
        local _o5007, _o5008 = NonomyLibrary:ReturnFeatures(), UntitledBoxingGameLibrary:GetState(_o4999, "Occupied")
        if not _o5007["Enable_Auto_Block"].State or not _o5008 then
          return
        end
        if _o5007["Block_Ignore_Feints"].State and not UntitledBoxingGameLibrary:IsAttackCurrent(_o5001) then
          return
        end
        if _o5007["Avoid_Block_Break"].State and UntitledBoxingGameLibrary:WouldBreakBlock(_o4999, _o5001, _o5007["Break_Safety_Margin"]:GetValue()) then
          if _o5008.Blocking.Value and not UntitledBoxingGameLibrary:IsBlockKeyHeld() then
            UntitledBoxingGameLibrary:SetBlock(false)
          end
          local _o5009 = UntitledBoxingGameLibrary:GetPanicDodgeDirection(_o4999)
          if _o5007["Dodge_On_Break"].State and UntitledBoxingGameLibrary:CanDashAt(_o4999, _o5009, Services.Workspace:GetServerTimeNow(), 0) then
            UntitledBoxingGameLibrary:FaceTarget(_o5000, _o5001.Character)
            UntitledBoxingGameLibrary:Dash(_o4999, _o5009)
          end
          return
        end
        if _o5007["Face_Attacker"].State then
          UntitledBoxingGameLibrary:FaceTarget(_o5000, _o5001.Character)
        end
        UntitledBoxingGameLibrary:SetBlock(true)
        _o4996 = math.max(_o4996, _o5005 + _o5001.ActiveTime + _o5007["Block_Hold_Time"]:GetValue())
        Maid.AutoBlockRelease = task.delay(math.max(_o4996 - os.clock(), 0), function()
          UntitledBoxingGameLibrary:WaitWhileCharging(_o5001.Character)
          if not UntitledBoxingGameLibrary:IsBlockKeyHeld() then
            UntitledBoxingGameLibrary:SetBlock(false)
          end
        end)
      end)
    end)
  end}, "WriteHere")
  Sections[_o4994]:Divider()
  Sections[_o4994]:CheckBox({Name = "Ignore Feints", Default = true, Callback = function(_o5010)
  end}, "Block_Ignore_Feints")
  Sections[_o4994]:CheckBox({Name = "Face Attacker", Default = true, Callback = function(_o5011)
  end}, "WriteHere")
  Sections[_o4994]:CheckBox({Name = "Ring Opponent Only", Default = false, Callback = function(_o5012)
  end}, "Block_Ring_Opponent_Only")
  Sections[_o4994]:Divider()
  Sections[_o4994]:CheckBox({Name = "Compensate Ping", Default = true, Callback = function(_o5013)
  end}, "WriteHere")
  Sections[_o4994]:Slider({Name = "Block Range", DisplayMethod = "Round", Minimum = 5, Maximum = 30, Default = 12, Callback = function(_o5014)
  end}, "WriteHere")
  Sections[_o4994]:RangeSlider({Name = "Block Lead Range", Minimum = 0.02, Maximum = 0.5, DefaultMin = 0.080000000000000002, DefaultMax = 0.12, DisplayMethod = "Hundredths", Callback = function(_o5015, _o5016)
  end, OnInputComplete = function(_o5017, _o5018)
  end}, "WriteHere")
  Sections[_o4994]:Slider({Name = "Block Hold Time", DisplayMethod = "Hundredths", Minimum = 0.10000000000000001, Maximum = 1.5, Default = 0.29999999999999999, Callback = function(_o5019)
  end}, "WriteHere")
  Sections[_o4994]:Divider()
  Sections[_o4994]:CheckBox({Name = "Avoid Block Break", Default = true, Callback = function(_o5020)
  end}, "WriteHere")
  Sections[_o4994]:CheckBox({Name = "Dodge On Break", Default = true, Callback = function(_o5021)
  end}, "WriteHere")
  Sections[_o4994]:Slider({Name = "Break Safety Margin", DisplayMethod = "Tenths", Minimum = 0, Maximum = 20, Default = 1, Callback = function(_o5022)
  end}, "WriteHere")
  Sections[_o4994]:Divider()
  Sections[_o4994]:Dropdown({Name = "Block Against", Search = false, Multi = true, Required = true, Options = UntitledBoxingGameLibrary.AttackTypes, Default = {"Lights", "Heavies", "Ultimates", "Specials"}, Callback = function(_o5023)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Auto Counter.lua"] = function(...)
  local _o5024 = "Auto Counter"
  Sections[_o5024]:Toggle({Name = "Enable Auto Counter", KeybindEnabled = true, Default = false, Callback = function(_o5025)
    if not _o5025 then
      Utility:KillMaidInstance("AutoCounterAttack")
      return
    end
    Maid.AutoCounterAttack = Services.ReplicatedStorage.RemoteEvents.ReplicateTryAttack.OnClientEvent:Connect(function(_o5026)
      local _o5027, _o5028 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
      local _o5029, _o5030 = _o5028 and _o5028:FindFirstChild("HumanoidRootPart"), UntitledBoxingGameLibrary:DecodeAttack(_o5026)
      local _o5031 = _o5030 and _o5030.Character.PrimaryPart
      if not _o5029 or not _o5031 or _o5030.Character == _o5028 then
        return
      end
      local _o5032 = (_o5031.Position - _o5029.Position).Magnitude
      _o5030.Remaining = UntitledBoxingGameLibrary:GetImpactDelay(_o5030, _o5032)
      local _o5033 = UntitledBoxingGameLibrary:PickDefense(UntitledBoxingGameLibrary:GetAttackRoll(_o5030), {{"Block", _o5027["Block_Chance"]:GetValue(), _o5027["Enable_Auto_Block"].State and _o5027["Block_Against"]:IsSelected(_o5030.Type) and UntitledBoxingGameLibrary:IsThreatInRange(_o5030, _o5032, _o5027["Block_Range"]:GetValue()) and (not _o5027["Block_Ring_Opponent_Only"].State or UntitledBoxingGameLibrary:IsOpponent(_o5028, _o5030.Character))}, {"Dodge", _o5027["Dodge_Chance"]:GetValue(), _o5027["Enable_Auto_Dodge"].State and _o5027["Dodge_Against"]:IsSelected(_o5030.Type) and UntitledBoxingGameLibrary:IsThreatInRange(_o5030, _o5032, _o5027["Dodge_Range"]:GetValue()) and not (_o5030.IsFeint and _o5027["Dodge_Ignore_Feints"].State), UntitledBoxingGameLibrary:CanDodgeAttack(_o5028, _o5030, _o5027["Dodge_Direction"]:GetSelected(), _o5027["Save_Dash_Stamina"].State and _o5027["Dash_Stamina_Threshold"]:GetValue() or 0)}, {"Counter", _o5027["Counter_Chance"]:GetValue(), _o5027["Counter_Against"]:IsSelected(_o5030.Type) and _o5032 <= _o5027["Counter_Range"]:GetValue(), not UntitledBoxingGameLibrary:IsStunned(_o5028) and UntitledBoxingGameLibrary:CanCounterInTime(_o5028, _o5030, _o5027["Counter_With"]:GetSelected())}})
      if _o5033 ~= "Counter" then
        return
      end
      task.spawn(function()
        local _o5034 = os.clock() + _o5030.Remaining
        local _o5035 = _o5034 - UntitledBoxingGameLibrary.CounterGiveUpLead
        while os.clock() < _o5035 and not UntitledBoxingGameLibrary:IsStunned(_o5028) and not UntitledBoxingGameLibrary:IsCounterWindowOpen(_o5030.Character) do
          task.wait()
        end
        if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Counter"].State then
          return
        end
        if os.clock() < _o5035 and not UntitledBoxingGameLibrary:IsStunned(_o5028) then
          local _o5036 = UntitledBoxingGameLibrary:GetState(_o5028, "Occupied")
          if _o5036 and _o5036.Blocking.Value then
            UntitledBoxingGameLibrary:SetBlock(false)
          end
          UntitledBoxingGameLibrary:FaceTarget(_o5029, _o5030.Character)
          UntitledBoxingGameLibrary:Attack(_o5027["Counter_With"]:GetSelected())
          return
        end
        if not _o5027["Block_If_Counter_Unavailable"].State or os.clock() >= _o5034 then
          return
        end
        UntitledBoxingGameLibrary:SetBlock(true)
        task.wait(_o5034 - os.clock() + _o5030.ActiveTime + UntitledBoxingGameLibrary.FallbackBlockTail)
        UntitledBoxingGameLibrary:WaitWhileCharging(_o5030.Character)
        if not UntitledBoxingGameLibrary:IsBlockKeyHeld() and not (Maid.AutoBlockRelease and coroutine.status(Maid.AutoBlockRelease) == "suspended") then
          UntitledBoxingGameLibrary:SetBlock(false)
        end
      end)
    end)
  end}, "WriteHere")
  Sections[_o5024]:CheckBox({Name = "Block If Counter Unavailable", Default = true, Callback = function(_o5037)
  end}, "WriteHere")
  Sections[_o5024]:Slider({Name = "Counter Range", DisplayMethod = "Round", Minimum = 3, Maximum = 20, Default = 8, Callback = function(_o5038)
  end}, "WriteHere")
  Sections[_o5024]:Dropdown({Name = "Counter Against", Search = false, Multi = true, Required = true, Options = UntitledBoxingGameLibrary.CounterTypes, Default = {"Heavies", "Ultimates"}, Callback = function(_o5039)
  end}, "WriteHere")
  Sections[_o5024]:Dropdown({Name = "Counter With", Search = false, Multi = false, Required = true, Options = UntitledBoxingGameLibrary.CounterAttacks, Default = 1, Callback = function(_o5040)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Auto Dodge.lua"] = function(...)
  local _o5041 = "Auto Dodge"
  Sections[_o5041]:Toggle({Name = "Enable Auto Dodge", KeybindEnabled = true, Default = false, Callback = function(_o5042)
    if not _o5042 then
      Utility:KillMaidInstance("AutoDodgeAttack")
      return
    end
    Maid.AutoDodgeAttack = Services.ReplicatedStorage.RemoteEvents.ReplicateTryAttack.OnClientEvent:Connect(function(_o5043)
      local _o5044, _o5045 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
      local _o5046, _o5047 = _o5045 and _o5045:FindFirstChild("HumanoidRootPart"), UntitledBoxingGameLibrary:DecodeAttack(_o5043)
      local _o5048 = _o5047 and _o5047.Character.PrimaryPart
      if not _o5046 or not _o5048 or _o5047.Character == _o5045 then
        return
      end
      if not _o5044["Dodge_Against"]:IsSelected(_o5047.Type) or _o5047.IsFeint and _o5044["Dodge_Ignore_Feints"].State then
        return
      end
      local _o5049 = (_o5048.Position - _o5046.Position).Magnitude
      _o5047.Remaining = UntitledBoxingGameLibrary:GetImpactDelay(_o5047, _o5049)
      local _o5050 = UntitledBoxingGameLibrary:PickDefense(UntitledBoxingGameLibrary:GetAttackRoll(_o5047), {{"Block", _o5044["Block_Chance"]:GetValue(), _o5044["Enable_Auto_Block"].State and _o5044["Block_Against"]:IsSelected(_o5047.Type) and UntitledBoxingGameLibrary:IsThreatInRange(_o5047, _o5049, _o5044["Block_Range"]:GetValue()) and (not _o5044["Block_Ring_Opponent_Only"].State or UntitledBoxingGameLibrary:IsOpponent(_o5045, _o5047.Character))}, {"Dodge", _o5044["Dodge_Chance"]:GetValue(), _o5044["Dodge_Against"]:IsSelected(_o5047.Type) and UntitledBoxingGameLibrary:IsThreatInRange(_o5047, _o5049, _o5044["Dodge_Range"]:GetValue()) and not (_o5047.IsFeint and _o5044["Dodge_Ignore_Feints"].State), UntitledBoxingGameLibrary:CanDodgeAttack(_o5045, _o5047, _o5044["Dodge_Direction"]:GetSelected(), _o5044["Save_Dash_Stamina"].State and _o5044["Dash_Stamina_Threshold"]:GetValue() or 0)}, {"Counter", _o5044["Counter_Chance"]:GetValue(), _o5044["Enable_Auto_Counter"].State and _o5044["Counter_Against"]:IsSelected(_o5047.Type) and _o5049 <= _o5044["Counter_Range"]:GetValue(), not UntitledBoxingGameLibrary:IsStunned(_o5045) and UntitledBoxingGameLibrary:CanCounterInTime(_o5045, _o5047, _o5044["Counter_With"]:GetSelected())}})
      if _o5050 ~= "Dodge" then
        return
      end
      task.spawn(function()
        local _o5051, _o5052, _o5053 = os.clock() + _o5047.Remaining, _o5044["Dodge_Timing_Offset"]:GetValue(), _o5044["Perfect_Dodge_Timing"].State
        local _o5054 = _o5051 - UntitledBoxingGameLibrary.PerfectDodgeLead + _o5052
        while os.clock() < _o5054 and not (_o5053 and _o5045:GetAttribute("Perfect")) do
          task.wait()
        end
        local _o5055 = UntitledBoxingGameLibrary:ResolveDodgeDirection(_o5044["Dodge_Direction"]:GetSelected(), UntitledBoxingGameLibrary:CanDashAt(_o5045, "Back", Services.Workspace:GetServerTimeNow(), 0))
        if _o5053 and _o5045:GetAttribute("Perfect") then
          _o5055 = _o5045:GetAttribute("NeededDirection") or _o5055
          if _o5052 > 0 then
            task.wait(_o5052)
          end
        end
        if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Dodge"].State then
          return
        end
        if _o5044["Dodge_Ignore_Feints"].State and _o5047.Character:GetAttribute("IsFeinting") then
          return
        end
        local _o5056 = _o5044["Save_Dash_Stamina"].State and _o5044["Dash_Stamina_Threshold"]:GetValue() or 0
        if UntitledBoxingGameLibrary:CanDashAt(_o5045, _o5055, Services.Workspace:GetServerTimeNow(), _o5056) then
          UntitledBoxingGameLibrary:FaceTarget(_o5046, _o5047.Character)
          if UntitledBoxingGameLibrary:Dash(_o5045, _o5055) then
            return
          end
        end
        if not _o5044["Block_If_Dodge_Unavailable"].State then
          return
        end
        UntitledBoxingGameLibrary:SetBlock(true)
        task.wait(math.max(_o5051 - os.clock(), 0) + _o5047.ActiveTime + UntitledBoxingGameLibrary.FallbackBlockTail)
        UntitledBoxingGameLibrary:WaitWhileCharging(_o5047.Character)
        if not UntitledBoxingGameLibrary:IsBlockKeyHeld() and not (Maid.AutoBlockRelease and coroutine.status(Maid.AutoBlockRelease) == "suspended") then
          UntitledBoxingGameLibrary:SetBlock(false)
        end
      end)
    end)
  end}, "WriteHere")
  Sections[_o5041]:Divider()
  Sections[_o5041]:CheckBox({Name = "Perfect Dodge Timing", Default = true, Callback = function(_o5057)
  end}, "WriteHere")
  Sections[_o5041]:CheckBox({Name = "Ignore Feints", Default = true, Callback = function(_o5058)
  end}, "Dodge_Ignore_Feints")
  Sections[_o5041]:CheckBox({Name = "Block If Dodge Unavailable", Default = true, Callback = function(_o5059)
  end}, "WriteHere")
  Sections[_o5041]:Divider()
  Sections[_o5041]:Slider({Name = "Dodge Range", DisplayMethod = "Round", Minimum = 5, Maximum = 30, Default = 12, Callback = function(_o5060)
  end}, "WriteHere")
  Sections[_o5041]:Slider({Name = "Dodge Timing Offset", DisplayMethod = "Hundredths", Minimum = -0.20000000000000001, Maximum = 0.20000000000000001, Default = 0, Callback = function(_o5061)
  end}, "WriteHere")
  Sections[_o5041]:Divider()
  Sections[_o5041]:CheckBox({Name = "Save Dash Stamina", Default = true, Callback = function(_o5062)
  end}, "WriteHere")
  Sections[_o5041]:Slider({Name = "Dash Stamina Threshold", DisplayMethod = "Round", Minimum = 0, Maximum = 100, Default = 25, Callback = function(_o5063)
  end}, "WriteHere")
  Sections[_o5041]:Divider()
  Sections[_o5041]:Dropdown({Name = "Dodge Direction", Search = false, Multi = false, Required = true, Options = UntitledBoxingGameLibrary.DodgeDirections, Default = 1, Callback = function(_o5064)
  end}, "WriteHere")
  Sections[_o5041]:Dropdown({Name = "Dodge Against", Search = false, Multi = true, Required = true, Options = UntitledBoxingGameLibrary.AttackTypes, Default = {"Heavies", "Ultimates", "Specials"}, Callback = function(_o5065)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Auto Feint.lua"] = function(...)
  local _o5066 = "Auto Feint"
  Sections[_o5066]:Toggle({Name = "Enable Auto Feint", KeybindEnabled = true, Default = false, Callback = function(_o5067)
    if not _o5067 then
      Utility:KillMaidInstance("AutoFeintLoop")
      return
    end
    Maid.AutoFeintLoop = task.spawn(function()
      local _o5068, _o5069
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Feint"].State do
        local _o5070 = false
        repeat
          local _o5071, _o5072 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
          if _o5072 and (not _o5068 or _o5068.Character ~= _o5072) then
            _o5068 = UntitledBoxingGameLibrary:GetCombatController(_o5072)
            if not _o5068 then
              task.wait(1)
              _o5070 = true
              break
            end
            _o5069 = _o5068.TimeForFeint
          end
          local _o5073, _o5074 = _o5068 and _o5068.TimeForFeint or 0, _o5068 and _o5068.LastAttackType
          if _o5073 ~= _o5069 and _o5073 > tick() then
            _o5069 = _o5073
            local _o5075, _o5076, _o5077 = not _o5068.GeneralFeintDebounce and (_o5074 == "Heavy" or _o5074 == "Light" and _o5068.CurrentPunch == 1) and _o5071["Feint_On"]:IsSelected(_o5074), not _o5071["Only_On_Blocking_Target"].State or UntitledBoxingGameLibrary:IsBlocking(UntitledBoxingGameLibrary:GetLockedTarget(_o5072) or UntitledBoxingGameLibrary:GetBestTarget(_o5072, UntitledBoxingGameLibrary.FeintTargetRange, "Closest", {})), math.min(UntitledBoxingGameLibrary:RandomBetween(_o5071["Feint_Delay_Range"]:GetMinimum(), _o5071["Feint_Delay_Range"]:GetMaximum()), _o5073 - tick() - UntitledBoxingGameLibrary.FeintSafetyMargin)
            if _o5075 and _o5076 and _o5077 >= 0 and math.random(1, 100) <= _o5071["Feint_Chance"]:GetValue() then
              task.wait(_o5077)
              UntitledBoxingGameLibrary:Attack(_o5074 == "Heavy" and "Light" or "Heavy")
              if _o5071["Follow_Up_After_Feint"].State then
                task.wait(UntitledBoxingGameLibrary.FeintFollowUpDelay)
                UntitledBoxingGameLibrary:Attack(_o5071["Follow_Up_With"]:GetSelected())
              end
            end
          end
          task.wait()
          _o5070 = true
        until true
        if not _o5070 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5066]:Divider()
  Sections[_o5066]:CheckBox({Name = "Only On Blocking Target", Default = true, Callback = function(_o5078)
  end}, "WriteHere")
  Sections[_o5066]:CheckBox({Name = "Follow Up After Feint", Default = true, Callback = function(_o5079)
  end}, "WriteHere")
  Sections[_o5066]:Divider()
  Sections[_o5066]:Slider({Name = "Feint Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 30, Callback = function(_o5080)
  end}, "WriteHere")
  Sections[_o5066]:RangeSlider({Name = "Feint Delay Range", Minimum = 0, Maximum = 0.5, DefaultMin = 0.050000000000000003, DefaultMax = 0.14999999999999999, DisplayMethod = "Hundredths", Callback = function(_o5081, _o5082)
  end, OnInputComplete = function(_o5083, _o5084)
  end}, "WriteHere")
  Sections[_o5066]:Dropdown({Name = "Feint On", Search = false, Multi = true, Required = true, Options = {"Light", "Heavy"}, Default = {"Heavy"}, Callback = function(_o5085)
  end}, "WriteHere")
  Sections[_o5066]:Dropdown({Name = "Follow Up With", Search = false, Multi = false, Required = true, Options = UntitledBoxingGameLibrary.CounterAttacks, Default = 1, Callback = function(_o5086)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Auto Spin.lua"] = function(...)
  local _o5087 = "Auto Spin"
  Sections[_o5087]:Toggle({Name = "Enable Auto Spin", KeybindEnabled = true, Default = false, Callback = function(_o5088)
    if not _o5088 then
      Utility:KillMaidInstance("AutoSpin")
      return
    end
    Maid.AutoSpin = task.spawn(function()
      local _o5089, _o5090 = 0, nil
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Spin"].State do
        local _o5091, _o5092 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
        local _o5093, _o5094 = UntitledBoxingGameLibrary:GetState(_o5092, "PlayerData"), UntitledBoxingGameLibrary:GetSpinInfo()
        if _o5093 and _o5094 then
          local _o5095 = _o5093.Style.Value
          if _o5091["Stop_On_Target"].State and UntitledBoxingGameLibrary:IsSpinTarget(_o5095, _o5091["Target_Styles"]:GetOptions(), _o5091["Target_Rarities"]:GetOptions()) then
            _o5090 = "Got " .. _o5095 .. "!"
          elseif _o5089 >= _o5091["Max_Spins"]:GetValue() then
            _o5090 = "Reached the max spin count."
          elseif _o5094.Locked then
            _o5090 = "The current style slot is locked."
          elseif _o5094.SpinsLeft <= 0 and UntitledBoxingGameLibrary:GetCash(_o5092) - _o5094.Price < _o5091["Cash_Reserve"]:GetValue() then
            _o5090 = "Out of spins and another spin would go below the cash reserve."
          end
          if _o5090 then
            break
          end
          UntitledBoxingGameLibrary:FireBridge("TrySpin")
          _o5089 = _o5089 + 1
          local _o5096 = os.clock() + UntitledBoxingGameLibrary.SpinResultTimeout
          while _o5093.Style.Value == _o5095 and os.clock() < _o5096 do
            task.wait(0.10000000000000001)
          end
          if _o5093.Style.Value ~= _o5095 and _o5091["Notify_On_Rare_Spin"].State and UntitledBoxingGameLibrary:IsRareStyle(_o5093.Style.Value) then
            Utility:Notify(false, "Spun " .. _o5093.Style.Value .. "!")
          end
          task.wait(_o5091["Spin_Delay"]:GetValue())
        else
          task.wait(1)
        end
      end
      if _o5090 then
        Utility:Notify(false, "Auto Spin stopped: " .. _o5090)
        task.defer(function()
          NonomyLibrary:ReturnFeatures()["Enable_Auto_Spin"]:UpdateState(false, true)
        end)
      end
    end)
  end}, "WriteHere")
  Sections[_o5087]:Divider()
  Sections[_o5087]:CheckBox({Name = "Stop On Target", Default = true, Callback = function(_o5097)
  end}, "WriteHere")
  Sections[_o5087]:CheckBox({Name = "Notify On Rare Spin", Default = true, Callback = function(_o5098)
  end}, "WriteHere")
  Sections[_o5087]:Divider()
  Sections[_o5087]:Slider({Name = "Spin Delay", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 5, Default = 1, Callback = function(_o5099)
  end}, "WriteHere")
  Sections[_o5087]:Slider({Name = "Max Spins", DisplayMethod = "Round", Minimum = 1, Maximum = 500, Default = 100, Callback = function(_o5100)
  end}, "WriteHere")
  Sections[_o5087]:Slider({Name = "Cash Reserve", DisplayMethod = "Round", Minimum = 0, Maximum = 100000, Default = 0, Callback = function(_o5101)
  end}, "WriteHere")
  Sections[_o5087]:Divider()
  Sections[_o5087]:Dropdown({Name = "Target Styles", Search = true, Multi = true, Required = false, Options = UntitledBoxingGameLibrary:GetStyleNames(), Default = {}, Callback = function(_o5102)
  end}, "WriteHere")
  Sections[_o5087]:Dropdown({Name = "Target Rarities", Search = false, Multi = true, Required = false, Options = UntitledBoxingGameLibrary.Rarities, Default = {"Legendary"}, Callback = function(_o5103)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Cosmetics.lua"] = function(...)
  local _o5104 = "Cosmetics"
  Sections[_o5104]:Toggle({Name = "Enable Glove Changer", KeybindEnabled = true, Default = false, Callback = function(_o5105)
    if not _o5105 then
      Utility:KillMaidInstance("GloveChangerLoop")
      Utility:KillMaidInstance("GloveChangerRestore")
      return
    end
    Utility:KillMaidInstance("GloveChangerRestore")
    local _o5106 = Utility:GetCharacterTimeout()
    local _o5107 = UntitledBoxingGameLibrary:GetState(_o5106, "PlayerData")
    local _o5108 = _o5107 and _o5107.Gloves.Value
    Maid.GloveChangerRestore = function()
      if _o5108 then
        UntitledBoxingGameLibrary:SetPlayerDataValue(_o5106, "Gloves", _o5108)
      end
    end
    Maid.GloveChangerLoop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Glove_Changer"].State do
        local _o5109 = NonomyLibrary:ReturnFeatures()["Glove"]:GetSelected()
        UntitledBoxingGameLibrary:SetPlayerDataValue(Utility:GetCharacterTimeout(), "Gloves", _o5109 .. "|" .. _o5109)
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o5104]:Dropdown({Name = "Glove", Search = true, Multi = false, Required = true, Options = UntitledBoxingGameLibrary:GetGloveNames(), Default = 1, Callback = function(_o5110)
  end}, "WriteHere")
  Sections[_o5104]:Divider()
  Sections[_o5104]:Button({Name = "Play Emote", Callback = function()
    Utility:KillMaidInstance("EmoteLoop")
    local _o5111 = Utility:GetCharacterTimeout()
    if not _o5111 then
      return
    end
    UntitledBoxingGameLibrary:PlayEmote(_o5111, NonomyLibrary:ReturnFeatures()["Emote"]:GetSelected())
    Maid.EmoteLoop = task.spawn(function()
      task.wait(UntitledBoxingGameLibrary.EmoteStartDelay)
      while _o5111.Parent do
        local _o5112, _o5113 = NonomyLibrary:ReturnFeatures(), UntitledBoxingGameLibrary:GetEmoteTracks(_o5111)
        for _o5114, _o5115 in ipairs(_o5113) do
          _o5115:AdjustSpeed(_o5112["Emote_Speed"]:GetValue() / 100)
        end
        if #_o5113 == 0 then
          if not _o5112["Loop_Emote"].State then
            break
          end
          UntitledBoxingGameLibrary:PlayEmote(_o5111, _o5112["Emote"]:GetSelected())
          task.wait(UntitledBoxingGameLibrary.EmoteStartDelay)
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o5104]:Button({Name = "Stop Emote", Callback = function()
    Utility:KillMaidInstance("EmoteLoop")
    UntitledBoxingGameLibrary:StopEmote(Utility:GetCharacterTimeout())
  end}, "WriteHere")
  Sections[_o5104]:CheckBox({Name = "Loop Emote", Default = false, Callback = function(_o5116)
  end}, "WriteHere")
  Sections[_o5104]:Slider({Name = "Emote Speed", DisplayMethod = "Percent", Minimum = 50, Maximum = 200, Default = 100, Callback = function(_o5117)
  end}, "WriteHere")
  Sections[_o5104]:Dropdown({Name = "Emote", Search = true, Multi = false, Required = true, Options = UntitledBoxingGameLibrary:GetEmoteNames(), Default = 1, Callback = function(_o5118)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Defense Priority.lua"] = function(...)
  local _o5119 = "Defense Priority"
  for _o5120, _o5121 in ipairs(UntitledBoxingGameLibrary.DefenseResponses) do
    Sections[_o5119]:Slider({Name = _o5121 .. " Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = UntitledBoxingGameLibrary.DefenseChanceDefaults[_o5121], Callback = function(_o5122)
      local _o5123, _o5124 = NonomyLibrary:ReturnFeatures(), {}
      for _o5125, _o5126 in ipairs(UntitledBoxingGameLibrary.DefenseResponses) do
        local _o5127 = _o5123[_o5126 .. "_Chance"]
        if _o5126 ~= _o5121 and _o5127 then
          _o5124[_o5126 .. "_Chance"] = _o5127:GetValue()
        end
      end
      for _o5128, _o5129 in pairs(UntitledBoxingGameLibrary:FitChances(_o5122, _o5124)) do
        _o5123[_o5128]:UpdateValue(_o5129, true)
      end
    end}, "WriteHere")
  end
end
_o4878["Games/untitled boxing game/Features/Fight Camera.lua"] = function(...)
  local _o5130 = "Fight Camera"
  Sections[_o5130]:Toggle({Name = "Enable Camera Override", KeybindEnabled = true, Default = false, Callback = function(_o5131)
    if not _o5131 then
      Utility:KillMaidInstance("CameraOverrideHook")
      return
    end
    Utility:KillMaidInstance("CameraOverrideHook")
    local _o5132 = UntitledBoxingGameLibrary:GetBroadcastCamera()
    if not _o5132 then
      Utility:Notify(false, "Couldn't find the fight camera, try again in a moment.")
      return
    end
    Utility:HookField(_o5132, "IsEnabled", "CameraOverride", function(_o5133, ...)
      local _o5134 = Utility:GetCharacterTimeout()
      if not _o5134 then
        return _o5133(...)
      end
      if NonomyLibrary:ReturnFeatures()["Camera_Type"]:IsSelected("Normal Camera") then
        return false
      end
      return UntitledBoxingGameLibrary:IsEquipped(_o5134)
    end)
    Maid.CameraOverrideHook = function()
      Utility:HookField(_o5132, "IsEnabled", "CameraOverride", nil)
    end
  end}, "WriteHere")
  Sections[_o5130]:Dropdown({Name = "Camera Type", Search = false, Multi = false, Required = true, Options = UntitledBoxingGameLibrary.CameraTypes, Default = 1, Callback = function(_o5135)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Lock On.lua"] = function(...)
  local _o5136 = "Lock On"
  Sections[_o5136]:Toggle({Name = "Enable Auto Lock On", KeybindEnabled = true, Default = false, Callback = function(_o5137)
    if not _o5137 then
      Utility:KillMaidInstance("AutoLockOn")
      return
    end
    Maid.AutoLockOn = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Lock_On"].State do
        local _o5138, _o5139 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
        local _o5140, _o5141 = UntitledBoxingGameLibrary:GetState(_o5139, "Occupied"), _o5138["Lock_On_Range"]:GetValue()
        if _o5140 and _o5140.Equipped.Value and not (_o5138["Keep_Lock_While_Blocking"].State and _o5140.Blocking.Value and _o5140.LockedOn.Value) then
          local _o5142, _o5143, _o5144 = _o5140.LockedOn.Value, {SkipKnocked = _o5138["Switch_On_Knockdown"].State}, _o5138["Prefer_Ring_Opponent"].State and UntitledBoxingGameLibrary:GetState(_o5139, "CharacterData").Opponent.Value
          if _o5144 and UntitledBoxingGameLibrary:IsValidTarget(_o5139, _o5144, _o5141, _o5143) then
            UntitledBoxingGameLibrary:SetLockedTarget(_o5139, _o5144)
          elseif not _o5142 or not UntitledBoxingGameLibrary:IsValidTarget(_o5139, _o5142, _o5141, _o5143) then
            UntitledBoxingGameLibrary:SetLockedTarget(_o5139, UntitledBoxingGameLibrary:GetBestTarget(_o5139, _o5141, _o5138["Lock_On_Priority"]:GetSelected(), _o5143))
          end
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o5136]:Divider()
  Sections[_o5136]:CheckBox({Name = "Prefer Ring Opponent", Default = true, Callback = function(_o5145)
  end}, "WriteHere")
  Sections[_o5136]:CheckBox({Name = "Switch On Knockdown", Default = true, Callback = function(_o5146)
  end}, "WriteHere")
  Sections[_o5136]:CheckBox({Name = "Keep Lock While Blocking", Default = true, Callback = function(_o5147)
  end}, "WriteHere")
  Sections[_o5136]:Divider()
  Sections[_o5136]:Slider({Name = "Lock On Range", DisplayMethod = "Round", Minimum = 5, Maximum = 100, Default = 30, Callback = function(_o5148)
  end}, "WriteHere")
  Sections[_o5136]:Dropdown({Name = "Lock On Priority", Search = false, Multi = false, Required = true, Options = UntitledBoxingGameLibrary.TargetPriorities, Default = 1, Callback = function(_o5149)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Reach.lua"] = function(...)
  local _o5150 = "Reach"
  Sections[_o5150]:Toggle({Name = "Enable Reach", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o5151)
    if not _o5151 then
      Utility:KillMaidInstance("ReachLoop")
      Utility:KillMaidInstance("ReachRestore")
      Utility:KillMaidInstance("ReachHitbox")
      return
    end
    Utility:KillMaidInstance("ReachRestore")
    local _o5152 = {Originals = {}, Signature = nil}
    Maid.ReachRestore = function()
      UntitledBoxingGameLibrary:RestoreNumbers(_o5152.Originals, "MaxDistance")
      _o5152.Originals = {}
    end
    Maid.ReachLoop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Reach"].State do
        local _o5153, _o5154 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
        local _o5155, _o5156, _o5157 = _o5154 and _o5154:FindFirstChild("HumanoidRootPart"), UntitledBoxingGameLibrary:GetCurrentStyle(_o5154)
        local _o5158, _o5159 = _o5153["Apply_Reach_To"]:GetOptions(), _o5153["Reach_Multiplier"]:GetValue()
        local _o5160 = tostring(_o5156) .. _o5159 .. tostring(_o5158.Lights) .. tostring(_o5158.Heavies) .. tostring(_o5158.Ultimates)
        if _o5157 and _o5160 ~= _o5152.Signature then
          UntitledBoxingGameLibrary:RestoreNumbers(_o5152.Originals, "MaxDistance")
          _o5152.Originals = UntitledBoxingGameLibrary:ScaleNumbers(UntitledBoxingGameLibrary:GetReachTables(_o5157, _o5158), "MaxDistance", _o5159)
          _o5152.Signature = _o5160
        end
        if _o5153["Show_Hitbox"].State and _o5155 and _o5157 and _o5157.HitboxInfo then
          local _o5161 = Maid.ReachHitbox
          if not _o5161 or _o5161.Adornee ~= _o5155 then
            _o5161 = Instance.new("BoxHandleAdornment")
            _o5161.AlwaysOnTop = true
            _o5161.ZIndex = 5
            _o5161.Transparency = UntitledBoxingGameLibrary.HitboxTransparency
            _o5161.Adornee = _o5155
            _o5161.Parent = _o5155
            Maid.ReachHitbox = _o5161
          end
          local _o5162, _o5163 = _o5157.HitboxInfo.Size, _o5157.DefaultMoverInfo and _o5157.DefaultMoverInfo.MaxDistance or 0
          _o5161.Size = _o5162
          _o5161.CFrame = CFrame.new(0, 0, -(_o5162.Z / 2 + _o5163))
          _o5161.Color3 = _o5153["Hitbox_Color"].Color
        elseif Maid.ReachHitbox then
          Utility:KillMaidInstance("ReachHitbox")
        end
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o5150]:Divider()
  Sections[_o5150]:CheckBox({Name = "Show Hitbox", Default = false, Callback = function(_o5164)
  end}, "WriteHere")
  Sections[_o5150]:Slider({Name = "Reach Multiplier", DisplayMethod = "Tenths", Minimum = 1, Maximum = 3, Default = 1.3, Callback = function(_o5165)
  end}, "WriteHere")
  Sections[_o5150]:Dropdown({Name = "Apply Reach To", Search = false, Multi = true, Required = true, Options = UntitledBoxingGameLibrary.ReachAttacks, Default = {"Lights", "Heavies"}, Callback = function(_o5166)
  end}, "WriteHere")
  Sections[_o5150]:ColorPicker({Name = "Hitbox Color", Default = Color3.fromRGB(255, 103, 106), Callback = function(_o5167)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Reward Claiming.lua"] = function(...)
  local _o5168 = "Reward Claiming"
  Sections[_o5168]:Toggle({Name = "Auto Claim Quests", KeybindEnabled = true, Default = false, Callback = function(_o5169)
    if not _o5169 then
      Utility:KillMaidInstance("AutoClaimQuests")
      return
    end
    Maid.AutoClaimQuests = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Claim_Quests"].State do
        UntitledBoxingGameLibrary:ClaimAllQuests()
        task.wait(NonomyLibrary:ReturnFeatures()["Claim_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o5168]:Slider({Name = "Claim Interval", DisplayMethod = "Round", Minimum = 5, Maximum = 300, Default = 30, Callback = function(_o5170)
  end}, "WriteHere")
  Sections[_o5168]:Divider()
  Sections[_o5168]:Toggle({Name = "Auto Open Crates", KeybindEnabled = true, Default = false, Callback = function(_o5171)
    if not _o5171 then
      Utility:KillMaidInstance("AutoOpenCrates")
      return
    end
    Maid.AutoOpenCrates = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Open_Crates"].State do
        local _o5172, _o5173, _o5174, _o5175 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout(), UntitledBoxingGameLibrary:GetCrates(), false
        for _o5176, _o5177 in pairs(_o5172["Crates"]:GetOptions()) do
          local _o5178 = false
          repeat
            local _o5179 = _o5177 and _o5174[_o5176]
            if not _o5179 then
              _o5178 = true
              break
            end
            if _o5172["Use_Lucky_Crates"].State and (Utility:GetPlayer():GetAttribute("LuckyCrates") or 0) > 0 then
              UntitledBoxingGameLibrary:OpenCrate(_o5176, true)
              _o5175 = true
            elseif _o5172["Spend_Cash"].State and UntitledBoxingGameLibrary:GetCash(_o5173) - _o5179.Price >= _o5172["Crate_Cash_Reserve"]:GetValue() then
              UntitledBoxingGameLibrary:OpenCrate(_o5176, false)
              _o5175 = true
            end
            if _o5175 then
              break
            end
            _o5178 = true
          until true
          if not _o5178 then
            break
          end
        end
        task.wait(_o5175 and _o5172["Crate_Open_Delay"]:GetValue() or 2)
      end
    end)
  end}, "WriteHere")
  Sections[_o5168]:CheckBox({Name = "Use Lucky Crates", Default = true, Callback = function(_o5180)
  end}, "WriteHere")
  Sections[_o5168]:CheckBox({Name = "Spend Cash", Default = false, Callback = function(_o5181)
  end}, "WriteHere")
  Sections[_o5168]:Slider({Name = "Crate Open Delay", DisplayMethod = "Tenths", Minimum = 2, Maximum = 10, Default = 3, Callback = function(_o5182)
  end}, "WriteHere")
  Sections[_o5168]:Slider({Name = "Crate Cash Reserve", DisplayMethod = "Round", Minimum = 0, Maximum = 100000, Default = 0, Callback = function(_o5183)
  end}, "WriteHere")
  Sections[_o5168]:Dropdown({Name = "Crates", Search = true, Multi = true, Required = false, Options = UntitledBoxingGameLibrary:GetCrateNames(), Default = {}, Callback = function(_o5184)
  end}, "WriteHere")
  Sections[_o5168]:Divider()
  Sections[_o5168]:Button({Name = "Redeem All Codes", Callback = function()
    Utility:KillMaidInstance("RedeemCodes")
    Maid.RedeemCodes = task.spawn(function()
      for _o5185, _o5186 in ipairs(UntitledBoxingGameLibrary.Codes) do
        UntitledBoxingGameLibrary:FireBridge("TryCode", _o5186)
        task.wait(UntitledBoxingGameLibrary.CodeDelay)
      end
      Utility:Notify(false, "Finished redeeming " .. #UntitledBoxingGameLibrary.Codes .. " codes.")
    end)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Ring Queue.lua"] = function(...)
  local _o5187 = "Ring Queue"
  Sections[_o5187]:Toggle({Name = "Enable Auto Queue", KeybindEnabled = true, Default = false, Callback = function(_o5188)
    if not _o5188 then
      Utility:KillMaidInstance("AutoQueueLoop")
      Utility:KillMaidInstance("AutoQueueWalk")
      return
    end
    Maid.AutoQueueLoop = task.spawn(function()
      local _o5189 = false
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Queue"].State do
        local _o5190, _o5191 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
        local _o5192, _o5193, _o5194 = _o5191 and _o5191:FindFirstChild("HumanoidRootPart"), _o5191 and _o5191:FindFirstChildOfClass("Humanoid"), UntitledBoxingGameLibrary:GetState(_o5191, "CharacterData")
        if _o5194 and _o5194.Opponent.Value then
          _o5189 = true
          Utility:KillMaidInstance("AutoQueueWalk")
        elseif _o5189 and not _o5190["Requeue_After_Match"].State then
          break
        elseif _o5192 and _o5193 then
          if _o5189 then
            _o5189 = false
            task.wait(_o5190["Queue_Delay"]:GetValue())
          end
          local _o5195 = UntitledBoxingGameLibrary:GetQueuePad(_o5191, _o5190["Ring_Choice"]:GetSelected(), _o5190["Prefer_Waiting_Players"].State)
          if _o5195 and not UntitledBoxingGameLibrary:IsInsidePad(_o5195, _o5192.Position) then
            local _o5196 = "NonomyAutoQueue"
            Services.RunService:BindToRenderStep(_o5196, Enum.RenderPriority.Character.Value + 1, function()
              local _o5197 = (_o5195.Bounds.Position - _o5192.Position) * Vector3.new(1, 0, 1)
              if _o5197.Magnitude > 0.5 then
                _o5193:Move(_o5197.Unit, false)
              end
            end)
            Maid.AutoQueueWalk = function()
              Services.RunService:UnbindFromRenderStep(_o5196)
              _o5193:Move(Vector3.zero)
            end
            local _o5198 = os.clock() + UntitledBoxingGameLibrary.QueueWalkTimeout
            while os.clock() < _o5198 and _o5195.Parent and not UntitledBoxingGameLibrary:IsInsidePad(_o5195, _o5192.Position) and not _o5195.IsActive.Value and NonomyLibrary:ReturnFeatures()["Enable_Auto_Queue"].State do
              task.wait(0.10000000000000001)
            end
            Utility:KillMaidInstance("AutoQueueWalk")
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o5187]:CheckBox({Name = "Requeue After Match", Default = true, Callback = function(_o5199)
  end}, "WriteHere")
  Sections[_o5187]:CheckBox({Name = "Prefer Waiting Players", Default = true, Callback = function(_o5200)
  end}, "WriteHere")
  Sections[_o5187]:Slider({Name = "Queue Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 10, Default = 1, Callback = function(_o5201)
  end}, "WriteHere")
  Sections[_o5187]:Dropdown({Name = "Ring Choice", Search = false, Multi = false, Required = true, Options = UntitledBoxingGameLibrary.RingChoices, Default = 1, Callback = function(_o5202)
  end}, "WriteHere")
  Sections[_o5187]:Divider()
  Sections[_o5187]:Toggle({Name = "Enable PvP Lock", KeybindEnabled = true, Default = false, Callback = function(_o5203)
    if not _o5203 then
      Utility:KillMaidInstance("PvPLock")
      return
    end
    Maid.PvPLock = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_PvP_Lock"].State do
        local _o5204, _o5205 = Utility:GetCharacterTimeout(), NonomyLibrary:ReturnFeatures()["PvP_State"]:GetSelected() == "Enabled"
        if _o5204 and UntitledBoxingGameLibrary:IsPvPEnabled(_o5204) ~= _o5205 then
          UntitledBoxingGameLibrary:FireBridge("SwitchPvP")
          task.wait(UntitledBoxingGameLibrary.PvPSwitchCooldown)
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o5187]:Dropdown({Name = "PvP State", Search = false, Multi = false, Required = true, Options = UntitledBoxingGameLibrary.PvPStates, Default = 1, Callback = function(_o5206)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Stat Changer.lua"] = function(...)
  local _o5207 = "Stat Changer"
  Sections[_o5207]:Toggle({Name = "Enable Stat Changer", KeybindEnabled = true, Default = false, Callback = function(_o5208)
    if not _o5208 then
      Utility:KillMaidInstance("StatChangerLoop")
      Utility:KillMaidInstance("StatChangerRestore")
      return
    end
    Utility:KillMaidInstance("StatChangerRestore")
    local _o5209 = {Restores = {}, Signature = nil}
    local function _o5210()
      for _o5211, _o5212 in ipairs(_o5209.Restores) do
        UntitledBoxingGameLibrary:RestoreNumbers(_o5212.Originals, _o5212.Key)
      end
      _o5209.Restores = {}
    end
    Maid.StatChangerRestore = _o5210
    Maid.StatChangerLoop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Stat_Changer"].State do
        local _o5213, _o5214 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
        local _o5215, _o5216, _o5217, _o5218, _o5219 = UntitledBoxingGameLibrary:GetCurrentStyle(_o5214), _o5213["Apply_To_All_Styles"].State, _o5213["Style_Walk_Speed"]:GetValue(), _o5213["Blocking_Walk_Speed"]:GetValue(), _o5213["Dash_Distance"]:GetValue() / 100
        local _o5220 = table.concat({tostring(_o5215), tostring(_o5216), _o5217, _o5218, _o5219}, "|")
        if _o5215 and _o5220 ~= _o5209.Signature then
          _o5210()
          local _o5221, _o5222 = {}, {}
          for _o5223, _o5224 in pairs(UntitledBoxingGameLibrary:GetPatchStyles(_o5214, _o5216)) do
            _o5221[_o5224.CoreInfo] = true
            UntitledBoxingGameLibrary:CollectNumberTables(_o5224.DashInfo, "MaxDistance", _o5222)
          end
          table.insert(_o5209.Restores, {Key = "WalkSpeed", Originals = UntitledBoxingGameLibrary:SetNumbers(_o5221, "WalkSpeed", _o5217)})
          table.insert(_o5209.Restores, {Key = "BlockingWalkSpeed", Originals = UntitledBoxingGameLibrary:SetNumbers(_o5221, "BlockingWalkSpeed", _o5218)})
          table.insert(_o5209.Restores, {Key = "MaxDistance", Originals = UntitledBoxingGameLibrary:ScaleNumbers(_o5222, "MaxDistance", _o5219)})
          _o5209.Signature = _o5220
        end
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o5207]:CheckBox({Name = "Apply To All Styles", Default = false, Callback = function(_o5225)
  end}, "WriteHere")
  Sections[_o5207]:Divider()
  Sections[_o5207]:Slider({Name = "Style Walk Speed", DisplayMethod = "Round", Minimum = 5, Maximum = 30, Default = 9, Callback = function(_o5226)
  end}, "WriteHere")
  Sections[_o5207]:Slider({Name = "Blocking Walk Speed", DisplayMethod = "Round", Minimum = 2, Maximum = 20, Default = 5, Callback = function(_o5227)
  end}, "WriteHere")
  Sections[_o5207]:Divider()
  Sections[_o5207]:Slider({Name = "Dash Distance", DisplayMethod = "Percent", Minimum = 50, Maximum = 300, Default = 100, Callback = function(_o5228)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Status Protection.lua"] = function(...)
  local _o5229 = "Status Protection"
  Sections[_o5229]:Toggle({Name = "Enable Knockback Change", KeybindEnabled = true, Default = false, Callback = function(_o5230)
    if not _o5230 then
      Utility:KillMaidInstance("KnockbackChangeHook")
      return
    end
    Utility:KillMaidInstance("KnockbackChangeHook")
    local _o5231 = UntitledBoxingGameLibrary:GetSimulateEnvironment()
    if not _o5231 then
      return
    end
    Utility:HookField(_o5231, "SimulateKnockback", "KnockbackChange", function(_o5232, _o5233, ...)
      local _o5234 = Utility:GetCharacterTimeout()
      if type(_o5233) == "table" and _o5234 and _o5233.Victim == _o5234 and _o5233.Source and _o5233.Source ~= _o5234 then
        local _o5235 = NonomyLibrary:ReturnFeatures()
        UntitledBoxingGameLibrary:ScaleKnockback(_o5233, UntitledBoxingGameLibrary:GetChangeScale(_o5235["Knockback_Type"]:IsSelected("No Knockback"), _o5235["Reduced_Knockback_Amount"]:GetValue()))
      end
      return _o5232(_o5233, ...)
    end)
    Maid.KnockbackChangeHook = function()
      Utility:HookField(_o5231, "SimulateKnockback", "KnockbackChange", nil)
    end
  end}, "WriteHere")
  Sections[_o5229]:Slider({Name = "Reduced Knockback Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o5236)
  end}, "WriteHere")
  Sections[_o5229]:Dropdown({Name = "Knockback Type", Search = false, Multi = false, Required = true, Options = {"No Knockback", "Reduced Knockback"}, Default = 1, Callback = function(_o5237)
  end}, "WriteHere")
  Sections[_o5229]:Divider()
  Sections[_o5229]:Toggle({Name = "Enable Stun Change", KeybindEnabled = true, Default = false, Callback = function(_o5238)
    if not _o5238 then
      Utility:KillMaidInstance("StunChangeHook")
      return
    end
    Utility:KillMaidInstance("StunChangeHook")
    local _o5239 = UntitledBoxingGameLibrary:GetSimulateEnvironment()
    if not _o5239 then
      return
    end
    Utility:HookField(_o5239, "SetStunned", "StunChange", function(_o5240, _o5241, _o5242, ...)
      if _o5241 and _o5241 == Utility:GetCharacterTimeout() then
        local _o5243 = NonomyLibrary:ReturnFeatures()
        _o5242 = (_o5242 or 1) * UntitledBoxingGameLibrary:GetChangeScale(_o5243["Stun_Type"]:IsSelected("No Stun"), _o5243["Reduced_Stun_Amount"]:GetValue())
      end
      return _o5240(_o5241, _o5242, ...)
    end)
    Maid.StunChangeHook = function()
      Utility:HookField(_o5239, "SetStunned", "StunChange", nil)
    end
  end}, "WriteHere")
  Sections[_o5229]:Slider({Name = "Reduced Stun Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o5244)
  end}, "WriteHere")
  Sections[_o5229]:Dropdown({Name = "Stun Type", Search = false, Multi = false, Required = true, Options = {"No Stun", "Reduced Stun"}, Default = 1, Callback = function(_o5245)
  end}, "WriteHere")
  Sections[_o5229]:Divider()
  Sections[_o5229]:Toggle({Name = "Enable Slowdown Change", KeybindEnabled = true, Default = false, Callback = function(_o5246)
    if not _o5246 then
      Utility:KillMaidInstance("SlowdownChangeStep")
      return
    end
    local _o5247 = "NonomySlowdownChange"
    Services.RunService:BindToRenderStep(_o5247, Enum.RenderPriority.Character.Value + 2, function()
      local _o5248 = Utility:GetCharacterTimeout()
      local _o5249, _o5250 = _o5248 and _o5248:FindFirstChildOfClass("Humanoid"), UntitledBoxingGameLibrary:GetSlowdownFactor(_o5248)
      if not _o5249 or _o5249.WalkSpeed <= 0 or _o5250 >= 1 or _o5250 < UntitledBoxingGameLibrary.MinimumSlowdownFactor or UntitledBoxingGameLibrary:IsStunned(_o5248) then
        return
      end
      local _o5251 = NonomyLibrary:ReturnFeatures()
      local _o5252 = UntitledBoxingGameLibrary:GetChangeScale(_o5251["Slowdown_Type"]:IsSelected("No Slowdown"), _o5251["Reduced_Slowdown_Amount"]:GetValue())
      _o5249.WalkSpeed = _o5249.WalkSpeed / _o5250 * (1 - (1 - _o5250) * _o5252)
    end)
    Maid.SlowdownChangeStep = function()
      Services.RunService:UnbindFromRenderStep(_o5247)
    end
  end}, "WriteHere")
  Sections[_o5229]:Slider({Name = "Reduced Slowdown Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o5253)
  end}, "WriteHere")
  Sections[_o5229]:Dropdown({Name = "Slowdown Type", Search = false, Multi = false, Required = true, Options = {"No Slowdown", "Reduced Slowdown"}, Default = 1, Callback = function(_o5254)
  end}, "WriteHere")
  Sections[_o5229]:Divider()
  Sections[_o5229]:Toggle({Name = "Enable Guard Break Change", KeybindEnabled = true, Default = false, Callback = function(_o5255)
    if not _o5255 then
      Utility:KillMaidInstance("GuardBreakChange")
      return
    end
    local _o5256
    Maid.GuardBreakChange = Services.RunService.Heartbeat:Connect(function()
      local _o5257 = Utility:GetCharacterTimeout()
      local _o5258 = _o5257 and _o5257:GetAttribute("BlockBroken") and _o5257:GetAttribute("BlockBrokenUntil")
      if type(_o5258) ~= "number" or _o5258 == _o5256 then
        return
      end
      _o5256 = _o5258
      local _o5259 = NonomyLibrary:ReturnFeatures()
      local _o5260 = UntitledBoxingGameLibrary:GetChangeScale(_o5259["Guard_Break_Type"]:IsSelected("No Guard Break"), _o5259["Reduced_Guard_Break_Amount"]:GetValue())
      task.delay(math.max(_o5258 - Services.Workspace:GetServerTimeNow(), 0) * _o5260, function()
        if NonomyLibrary:ReturnFeatures()["Enable_Guard_Break_Change"].State and _o5257:GetAttribute("BlockBrokenUntil") == _o5258 then
          UntitledBoxingGameLibrary:ClearGuardBreak(_o5257)
        end
      end)
    end)
  end}, "WriteHere")
  Sections[_o5229]:Slider({Name = "Reduced Guard Break Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o5261)
  end}, "WriteHere")
  Sections[_o5229]:Dropdown({Name = "Guard Break Type", Search = false, Multi = false, Required = true, Options = {"No Guard Break", "Reduced Guard Break"}, Default = 1, Callback = function(_o5262)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Features/Unlock All.lua"] = function(...)
  local _o5263 = "Unlock All"
  Sections[_o5263]:Toggle({Name = "Unlock All Emotes", KeybindEnabled = true, Default = false, Callback = function(_o5264)
    if not _o5264 then
      Utility:KillMaidInstance("UnlockEmotesLoop")
      Utility:KillMaidInstance("UnlockEmotesRestore")
      return
    end
    Utility:KillMaidInstance("UnlockEmotesRestore")
    local _o5265 = UntitledBoxingGameLibrary:GetEmoteMenuScript()
    local _o5266, _o5267, _o5268, _o5269 = _o5265 and UntitledBoxingGameLibrary:FindScriptFunction(_o5265, "CheckHasAllPossibleEmotes"), _o5265 and UntitledBoxingGameLibrary:FindScriptFunction(_o5265, "RefreshPreview"), pcall(getsenv, _o5265)
    local _o5272, _o5273, _o5274, _o5275 = Services.ReplicatedStorage.UnreliableRemoteEvents:FindFirstChild("UseEmote"), UntitledBoxingGameLibrary:GetBridge("SwapEmote"), _o5266 and UntitledBoxingGameLibrary:FindUpvalue(_o5266, function(_o5270)
      return UntitledBoxingGameLibrary:IsNameList(_o5270)
    end), _o5267 and UntitledBoxingGameLibrary:FindUpvalue(_o5267, function(_o5271)
        return UntitledBoxingGameLibrary:IsNameList(_o5271)
      end)
    if not _o5268 or not _o5274 or not _o5275 or not _o5272 or not _o5273 then
      Utility:Notify(false, "Couldn't find the emote menu, open it once and try again.")
      return
    end
    local _o5276, _o5277 = UntitledBoxingGameLibrary:GetAllEmoteNames(), {RealOwned = debug.getupvalue(_o5266, _o5274), Merged = nil, LocalSlots = {}}
    local _o5284 = setmetatable({}, {__index = function(_o5278, _o5279)
      if _o5279 ~= "FireServer" then
        return _o5272[_o5279]
      end
      return function(_o5280, _o5281)
        local _o5282 = debug.getupvalue(_o5267, _o5275)
        local _o5283 = _o5277.LocalSlots[_o5281] or type(_o5282) == "table" and _o5282[_o5281]
        if _o5283 and not table.find(_o5277.RealOwned, _o5283) then
          UntitledBoxingGameLibrary:PlayEmote(Utility:GetCharacterTimeout(), UntitledBoxingGameLibrary:GetEmoteModuleName(_o5283))
        else
          _o5272:FireServer(_o5281)
        end
      end
    end})
    _o5277.Proxied = UntitledBoxingGameLibrary:ReplaceScriptUpvalues(_o5265, _o5272, _o5284)
    Utility:HookField(_o5273, "Fire", "UnlockEmotes", function(_o5285, _o5286, _o5287, ...)
      if type(_o5287) == "table" and _o5287[2] and not table.find(_o5277.RealOwned, _o5287[2]) then
        _o5277.LocalSlots[_o5287[1]] = _o5287[2]
        return
      end
      if type(_o5287) == "table" then
        _o5277.LocalSlots[_o5287[1]] = nil
      end
      return _o5285(_o5286, _o5287, ...)
    end)
    Maid.UnlockEmotesRestore = function()
      Utility:HookField(_o5273, "Fire", "UnlockEmotes", nil)
      UntitledBoxingGameLibrary:RestoreUpvalues(_o5277.Proxied, _o5272)
      if debug.getupvalue(_o5266, _o5274) == _o5277.Merged then
        debug.setupvalue(_o5266, _o5274, _o5277.RealOwned)
      end
      UntitledBoxingGameLibrary:RunAsGame(_o5269.UpdateEmoteList)
    end
    Maid.UnlockEmotesLoop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Unlock_All_Emotes"].State do
        local _o5288 = debug.getupvalue(_o5266, _o5274)
        if _o5288 ~= _o5277.Merged then
          _o5277.RealOwned = _o5288
          _o5277.Merged = UntitledBoxingGameLibrary:MergeNames(_o5288, _o5276)
          debug.setupvalue(_o5266, _o5274, _o5277.Merged)
          local _o5289 = debug.getupvalue(_o5267, _o5275)
          for _o5290, _o5291 in pairs(_o5277.LocalSlots) do
            if type(_o5289) == "table" then
              _o5289[_o5290] = _o5291
            end
          end
          UntitledBoxingGameLibrary:RunAsGame(_o5269.UpdateEmoteList)
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o5263]:Toggle({Name = "Unlock All Gloves", KeybindEnabled = true, Default = false, Callback = function(_o5292)
    if not _o5292 then
      Utility:KillMaidInstance("UnlockGlovesLoop")
      Utility:KillMaidInstance("UnlockGlovesRestore")
      return
    end
    Utility:KillMaidInstance("UnlockGlovesRestore")
    local _o5293 = UntitledBoxingGameLibrary:GetGloveShopScript()
    local _o5294, _o5295 = _o5293 and UntitledBoxingGameLibrary:FindScriptFunction(_o5293, "InitOwnedGloves"), UntitledBoxingGameLibrary:GetBridge("EquipGloves")
    local _o5297 = _o5294 and UntitledBoxingGameLibrary:FindUpvalue(_o5294, function(_o5296)
      return type(_o5296) == "table" and type(_o5296[1]) == "table" and _o5296[1].GloveId ~= nil
    end)
    if not _o5297 or not _o5295 then
      Utility:Notify(false, "Couldn't find the glove shop, open it once and try again.")
      return
    end
    local _o5298 = Utility:GetCharacterTimeout()
    local _o5299 = UntitledBoxingGameLibrary:GetState(_o5298, "PlayerData")
    local _o5300 = {Original = _o5299 and _o5299.Gloves.Value, FakeNames = {}}
    Utility:HookField(_o5295, "Fire", "UnlockGloves", function(_o5301, _o5302, _o5303, ...)
      local _o5304 = _o5300.FakeNames[tonumber(_o5303) or 0]
      if _o5304 then
        local _o5305 = NonomyLibrary:ReturnFeatures()
        if _o5305["Enable_Glove_Changer"].State then
          _o5305["Glove"]:UpdateSelection(_o5304)
        end
        UntitledBoxingGameLibrary:SetPlayerDataValue(Utility:GetCharacterTimeout(), "Gloves", _o5304 .. "|" .. _o5304)
        return
      end
      return _o5301(_o5302, _o5303, ...)
    end)
    Maid.UnlockGlovesRestore = function()
      Utility:HookField(_o5295, "Fire", "UnlockGloves", nil)
      UntitledBoxingGameLibrary:RemoveFakeGloves(debug.getupvalue(_o5294, _o5297))
      UntitledBoxingGameLibrary:RebuildShopRows(_o5293, _o5294, "GlovesRow")
      if _o5300.Original then
        UntitledBoxingGameLibrary:SetPlayerDataValue(Utility:GetCharacterTimeout(), "Gloves", _o5300.Original)
      end
    end
    Maid.UnlockGlovesLoop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Unlock_All_Gloves"].State do
        local _o5306 = debug.getupvalue(_o5294, _o5297)
        if type(_o5306) == "table" and not UntitledBoxingGameLibrary:HasFakeGloves(_o5306) then
          _o5300.FakeNames = UntitledBoxingGameLibrary:GetFakeGloveNames(_o5306)
          UntitledBoxingGameLibrary:InjectFakeGloves(_o5306, _o5300.FakeNames)
          UntitledBoxingGameLibrary:RebuildShopRows(_o5293, _o5294, "GlovesRow")
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o5263]:Toggle({Name = "Unlock Shop Items", KeybindEnabled = true, Default = false, Callback = function(_o5307)
    if not _o5307 then
      Utility:KillMaidInstance("UnlockShopLoop")
      Utility:KillMaidInstance("UnlockShopRestore")
      return
    end
    Utility:KillMaidInstance("UnlockShopRestore")
    local _o5308, _o5309 = UntitledBoxingGameLibrary:GetGloveShopScript(), {}
    local function _o5310(_o5311)
      local _o5312 = _o5309[_o5311]
      if not _o5312 then
        return
      end
      _o5309[_o5311] = nil
      Utility:HookField(_o5312.Bridge, "Fire", _o5312.HookName, nil)
      if debug.getupvalue(_o5312.Initialize, _o5312.Index) == _o5312.Merged then
        debug.setupvalue(_o5312.Initialize, _o5312.Index, _o5312.RealOwned)
        UntitledBoxingGameLibrary:RebuildShopRows(_o5308, _o5312.Initialize, _o5312.Info.Row)
      end
      if _o5312.Original then
        UntitledBoxingGameLibrary:SetPlayerDataValue(Utility:GetCharacterTimeout(), _o5312.Info.Value, _o5312.Original)
      end
    end
    Maid.UnlockShopRestore = function()
      for _o5313 in pairs(_o5309) do
        _o5310(_o5313)
      end
    end
    Maid.UnlockShopLoop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Unlock_Shop_Items"].State do
        local _o5314 = NonomyLibrary:ReturnFeatures()["Unlock_Categories"]:GetOptions()
        for _o5315, _o5316 in pairs(UntitledBoxingGameLibrary.ShopCategories) do
          local _o5317 = _o5309[_o5315]
          if not _o5314[_o5315] then
            _o5310(_o5315)
          elseif not _o5317 and _o5308 then
            local _o5318 = UntitledBoxingGameLibrary:FindScriptFunction(_o5308, _o5316.Init)
            local _o5320, _o5321 = _o5318 and UntitledBoxingGameLibrary:FindUpvalue(_o5318, function(_o5319)
              return UntitledBoxingGameLibrary:IsNameList(_o5319)
            end), UntitledBoxingGameLibrary:GetBridge(_o5316.Bridge)
            if _o5320 and _o5321 then
              local _o5322 = {Info = _o5316, Initialize = _o5318, Index = _o5320, Bridge = _o5321, HookName = "UnlockShop" .. _o5316.Value, Catalog = UntitledBoxingGameLibrary:GetShopCatalog(_o5315), Original = UntitledBoxingGameLibrary:GetPlayerDataValue(Utility:GetCharacterTimeout(), _o5316.Value)}
              Utility:HookField(_o5321, "Fire", _o5322.HookName, function(_o5323, _o5324, _o5325, ...)
                if type(_o5325) == "string" and _o5322.RealOwned and not table.find(_o5322.RealOwned, _o5325) and table.find(_o5322.Catalog, _o5325) then
                  UntitledBoxingGameLibrary:SetPlayerDataValue(Utility:GetCharacterTimeout(), _o5316.Value, _o5325)
                  return
                end
                return _o5323(_o5324, _o5325, ...)
              end)
              _o5309[_o5315] = _o5322
              _o5317 = _o5322
            end
          end
          if _o5317 and _o5314[_o5315] then
            local _o5326 = debug.getupvalue(_o5317.Initialize, _o5317.Index)
            if _o5326 ~= _o5317.Merged then
              _o5317.RealOwned = _o5326
              _o5317.Merged = UntitledBoxingGameLibrary:MergeNames(_o5326, _o5317.Catalog)
              debug.setupvalue(_o5317.Initialize, _o5317.Index, _o5317.Merged)
              UntitledBoxingGameLibrary:RebuildShopRows(_o5308, _o5317.Initialize, _o5316.Row)
            end
          end
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o5263]:Dropdown({Name = "Unlock Categories", Search = false, Multi = true, Required = false, Options = UntitledBoxingGameLibrary.ShopCategoryNames, Default = {"Titles", "Entrances", "Maps", "Knockdown Sets"}, Callback = function(_o5327)
  end}, "WriteHere")
end
_o4878["Games/untitled boxing game/Library/UntitledBoxingGameLibrary.lua"] = function(...)
  local _o5328 = {}
  _o5328.AttackTypes = {"Lights", "Heavies", "Ultimates", "Specials"}
  _o5328.AttackPatterns = {"Light Combo", "Heavy Only", "Light Into Heavy", "Random"}
  _o5328.ReachAttacks = {"Lights", "Heavies", "Ultimates"}
  _o5328.TargetPriorities = {"Closest", "Lowest Health", "Crosshair"}
  _o5328.CounterAttacks = {"Light", "Heavy", "Special"}
  _o5328.CounterTypes = {"Lights", "Heavies", "Ultimates", "Specials"}
  _o5328.ProjectileReachPadding = 2
  _o5328.DefenseResponses = {"Block", "Dodge", "Counter"}
  _o5328.DefenseChanceDefaults = {Block = 50, Dodge = 25, Counter = 25}
  _o5328.DefenseFallback = "Block"
  _o5328.CounterGiveUpLead = 0.14999999999999999
  _o5328.FallbackBlockTail = 0.29999999999999999
  _o5328.DodgeDirections = {"Back", "Left", "Right", "Random"}
  _o5328.PerfectDodgeLead = 0.10000000000000001
  _o5328.BlockEnergyMultiplier = 2.5
  _o5328.MaxPingCompensation = 0.25
  _o5328.PanicDodgeDirection = "Back"
  _o5328.HeavyReleaseDelay = 0.10000000000000001
  _o5328.SlowDownWeight = 0.45000000000000001
  _o5328.LightIntoHeavyLength = 4
  _o5328.EnergyReady = 100
  _o5328.HitboxTransparency = 0.59999999999999998
  _o5328.EmoteTrackName = "Emote"
  _o5328.IndicatorOffset = Vector3.new(0, 3.5, 0)
  _o5328.IndicatorSize = Vector2.new(140, 60)
  _o5328.IndicatorLinger = 0.29999999999999999
  _o5328.IndicatorTypeNames = {Lights = "LIGHT", Heavies = "HEAVY", Ultimates = "ULTIMATE", Specials = "SPECIAL"}
  _o5328.FakeGloveBase = 9000000
  _o5328.ShopCategoryNames = {"Titles", "Entrances", "Maps", "Knockdown Sets"}
  _o5328.ShopCategories = {Titles = {Init = "InitOwnedTitles", Row = "TitlesRow", Bridge = "EquipTitle", Value = "Title"}, Entrances = {Init = "InitOwnedEntrances", Row = "EntrancesRow", Bridge = "EquipEntrance", Value = "Entrance"}, Maps = {Init = "InitMaps", Row = "MapsRow", Bridge = "EquipMap", Value = "Map"}, ["Knockdown Sets"] = {Init = "InitKnockdowns", Row = "KnockdownsRow", Bridge = "EquipKnockdownSet", Value = "KnockdownSet"}}
  _o5328.RareRarities = {"Mythic", "Legendary", "Limited"}
  _o5328.SpinResultTimeout = 6
  _o5328.QuestTabs = {"Daily", "Weekly", "Style"}
  _o5328.CodeDelay = 1.5
  _o5328.Codes = {"akuma", "ragingdemon", "streetfighter", "ryu", "deimos", "terror", "thedoctorwillseeyousoon", "surgeon", "3years", "lynn", "imtired", "justtakethecash", "ubgliveson", "joeisreal", "vexthegoat", "whitecash", "dualemotes", "freeemoteforall", "lovefromubg", "loveintheair", "godspeed", "supernova", "superpity", "ultrapity", "berto", "nanomachines", "adrenaline", "disjoints", "chimera", "machinelove", "fastservers", "jumpscare", "shotgunrework", "ubgforever", "freecrates", "avatar", "matchmaking", "lovereturns", "imbald", "baldboyspins", "takeover", "morespinswhynot", "bringus", "void", "newyear", "greenscreen", "jolly2", "morefeints"}
  _o5328.PadHeight = 8
  _o5328.QueueWalkTimeout = 20
  _o5328.PvPSwitchCooldown = 5
  _o5328.EmoteStartDelay = 0.5
  _o5328.AttackAnimationGroups = {"Combos", "HeavyAttacks"}
  _o5328.ReachGroups = {Lights = "Combos", Heavies = "HeavyAttacks", Ultimates = "UltimateInfo"}
  _o5328.FeintTargetRange = 15
  _o5328.FeintSafetyMargin = 0.029999999999999999
  _o5328.FeintFollowUpDelay = 0.29999999999999999
  _o5328.AbilityRollCooldown = 1
  _o5328.MinimumSlowdownFactor = 0.02
  _o5328.DashVectors = {Back = Vector3.new(0, 0, 1), Backward = Vector3.new(0, 0, 1), Left = Vector3.new(-1, 0, 0), Right = Vector3.new(1, 0, 0)}
  _o5328.DashBlockingAttributes = {"BlockBroken", "StaminaBroken", "DenyDash", "NoDash", "Rooted", "SpecialHoldRooted", "UsingSpecial", "RiceballChanneling", "ChargeDashLocked", "LocalChargeDashLocked", "LocalSlowMo"}
  _o5328.BackdashDenyPadding = 0.25
  _o5328.BackdashRepeatPadding = 0.69999999999999996
  _o5328.DashReadyPadding = 0.029999999999999999
  _o5328.Rarities = {"Uncommon", "Rare", "Mythic", "Legendary", "Limited"}
  _o5328.RingChoices = {"Nearest", "Random"}
  _o5328.PvPStates = {"Enabled", "Disabled"}
  _o5328.CameraTypes = {"Side Camera", "Normal Camera"}
  local function _o5329(_o5330, _o5331)
    local _o5332 = {}
    if not _o5330 then
      return _o5332
    end
    for _o5333, _o5334 in ipairs(_o5330:GetChildren()) do
      if not _o5331 or _o5334:IsA(_o5331) then
        table.insert(_o5332, _o5334.Name)
      end
    end
    table.sort(_o5332)
    return _o5332
  end
  function _o5328.GetStyles(_o5335)
    local _o5336 = Services.ReplicatedStorage:FindFirstChild("Modules")
    local _o5337 = _o5336 and _o5336:FindFirstChild("Styles")
    local _o5338, _o5339 = pcall(require, _o5337)
    return _o5338 and type(_o5339) == "table" and _o5339 or {}
  end
  function _o5328.GetStyleNames(_o5340)
    local _o5341 = {}
    for _o5342, _o5343 in pairs(_o5340:GetStyles()) do
      if type(_o5343) == "table" and _o5343.Rarity and not _o5343.Unobtainable then
        table.insert(_o5341, _o5342)
      end
    end
    table.sort(_o5341)
    return _o5341
  end
  function _o5328.GetGloveNames(_o5344)
    return _o5329(Services.ReplicatedStorage:FindFirstChild("Gloves"))
  end
  function _o5328.GetEmoteNames(_o5345)
    local _o5346 = Services.ReplicatedStorage:FindFirstChild("Modules")
    return _o5329(_o5346 and _o5346:FindFirstChild("Emotes"), "ModuleScript")
  end
  function _o5328.GetModule(_o5347, ...)
    local _o5348 = Services.ReplicatedStorage
    for _o5349, _o5350 in ipairs({...}) do
      _o5348 = _o5348 and _o5348:FindFirstChild(_o5350)
    end
    local _o5351, _o5352 = pcall(require, _o5348)
    return _o5351 and _o5352 or nil
  end
  function _o5328.GetState(_o5353, _o5354, _o5355)
    local _o5356 = Services.Workspace:FindFirstChild("States")
    local _o5357 = _o5354 and _o5356 and _o5356:FindFirstChild(_o5354.Name)
    return _o5357 and _o5357:FindFirstChild(_o5355)
  end
  function _o5328.GetAttackType(_o5358, _o5359)
    if _o5359.IsUltimate then
      return "Ultimates"
    end
    if not _o5359.IsHeavy then
      return "Lights"
    end
    local _o5360 = _o5358:GetModule("Modules", "Combat", "PerfectDodgeAbilityGuard")
    return _o5360 and _o5360.IsSpecialAttack(_o5359.CurrentPunch) and "Specials" or "Heavies"
  end
  function _o5328.DecodeAttack(_o5361, _o5362)
    local _o5363, _o5364, _o5365 = type(_o5362) == "table" and _o5362[2], _o5361:GetModule("Buwic"), _o5361:GetModule("InfoToString")
    if typeof(_o5363) ~= "Instance" or not _o5364 or not _o5365 then
      return
    end
    local _o5369, _o5370 = pcall(function()
      local _o5366 = _o5364.fromBuffer(_o5362[1])
      local _o5367, _o5368 = _o5366:readu16(), _o5365.DeconvertAttack({_o5366:readString()})
      return {Character = _o5363, Id = _o5367, Info = _o5368, Remaining = _o5366:readf32(), IsFeint = _o5368.IsFeint == "1", Charge = type(_o5362[6]) == "number" and _o5362[6] or nil}
    end)
    if not _o5369 then
      return
    end
    _o5370.Type = _o5361:GetAttackType(_o5370.Info)
    local _o5371, _o5372, _o5373 = _o5361:GetAttackEntry(_o5370)
    local _o5374 = _o5371.Startup or _o5372.Startup or 0
    _o5370.IsChargeStart = _o5370.Info.IsCharge and _o5370.Info.IsStart
    _o5370.Projectile = type(_o5371.ProjectileInfo) == "table" and _o5371.ProjectileInfo or nil
    _o5370.ActiveTime = tonumber(_o5371.Spin) or 0
    if _o5370.Info.IsCharge and not _o5370.Info.IsStart then
      _o5370.Remaining = math.max(_o5374 - (_o5371.FireAnimTime or _o5372.FireAnimTime or _o5374 - 0.033333333333333333), 0)
    else
      _o5370.Remaining = (_o5370.Remaining or _o5374) / _o5361:GetStartupMult(_o5370, _o5373)
    end
    return _o5370
  end
  function _o5328.GetStartupMult(_o5375, _o5376, _o5377)
    local _o5378, _o5379, _o5380 = _o5375:GetModule("Modules", "Styles", "GameplaySettings"), false
    if _o5378 then
      _o5379, _o5380 = pcall(_o5378.CalculateStartupMult, {Character = _o5376.Character, CurrentPunch = _o5376.Info.CurrentPunch, IsFeint = _o5376.IsFeint, IsHeavy = _o5376.Info.IsHeavy, IsUltimate = _o5376.Info.IsUltimate, IsSpecial = _o5376.Type == "Specials", StyleInfo = _o5377})
    end
    return _o5379 and type(_o5380) == "number" and _o5380 > 0 and _o5380 or 1
  end
  function _o5328.GetImpactDelay(_o5381, _o5382, _o5383)
    local _o5384 = _o5382.Projectile
    if not _o5384 then
      return _o5382.Remaining
    end
    return _o5382.Remaining + math.max(_o5383 - (_o5384.StartOffset or 0), 0) / math.max(_o5384.Speed or 32, 1)
  end
  function _o5328.IsThreatInRange(_o5385, _o5386, _o5387, _o5388)
    local _o5389 = _o5386.Projectile
    return _o5387 <= _o5388 or _o5389 ~= nil and _o5387 <= (_o5389.Range or 18) + (_o5389.StartOffset or 0) + _o5385.ProjectileReachPadding
  end
  function _o5328.GetOwnStartup(_o5390, _o5391, _o5392)
    local _o5393, _o5394 = _o5390:GetCurrentStyle(_o5391)
    if not _o5394 or _o5392 == "Special" then
      return 0
    end
    local _o5395 = _o5392 == "Heavy" and _o5394.HeavyAttacks or _o5394.Combos and _o5394.Combos[1]
    local _o5396, _o5397 = _o5395 and _o5395[1] or {}, _o5395 and _o5395.DefaultPunchInfo or _o5394.DefaultPunchInfo or {}
    local _o5398 = _o5396.Startup or _o5397.Startup or 0
    return _o5398 / _o5390:GetStartupMult({Character = _o5391, Info = {CurrentPunch = 1, IsHeavy = _o5392 == "Heavy"}, Type = _o5392 == "Heavy" and "Heavies" or "Lights"}, _o5394)
  end
  function _o5328.CanCounterInTime(_o5399, _o5400, _o5401, _o5402)
    return _o5399:GetOwnStartup(_o5400, _o5402) + _o5399:GetHalfPing() < _o5401.Remaining
  end
  function _o5328.WaitWhileCharging(_o5403, _o5404)
    while _o5404.Parent and _o5404:GetAttribute("Charging") do
      task.wait()
    end
  end
  function _o5328.GetAttackEntry(_o5405, _o5406)
    local _o5407 = _o5405:GetState(_o5406.Character, "PlayerData")
    local _o5408 = _o5407 and _o5405:GetStyles()[_o5407.Style.Value]
    if not _o5408 then
      return {}, {}, nil
    end
    local _o5409 = _o5406.Info
    local _o5410 = _o5408.Combos and _o5408.Combos[_o5409.CurrentCombo]
    local _o5411 = _o5410 and _o5410[_o5409.CurrentPunch]
    if _o5409.IsUltimate then
      _o5410 = _o5408.UltimateInfo
      _o5411 = _o5410 and _o5410[1]
    elseif _o5409.IsHeavy then
      _o5410 = _o5408.HeavyAttacks
      _o5411 = _o5410 and _o5410[_o5409.CurrentPunch]
      local _o5412 = _o5406.Charge and _o5411 and _o5405:GetModule("Modules", "Combat", "HoldChargeSettings")
      if _o5412 then
        local _o5413, _o5414 = pcall(_o5412.Resolve, _o5411, _o5406.Charge)
        _o5411 = _o5413 and type(_o5414) == "table" and _o5414 or _o5411
      end
    end
    return type(_o5411) == "table" and _o5411 or {}, _o5410 and _o5410.DefaultPunchInfo or _o5408.DefaultPunchInfo or {}, _o5408
  end
  function _o5328.GetAttackValue(_o5415, _o5416, _o5417)
    local _o5418, _o5419 = _o5415:GetAttackEntry(_o5416)
    if _o5418[_o5417] ~= nil then
      return _o5418[_o5417]
    end
    return _o5419[_o5417]
  end
  function _o5328.GetBlockDrain(_o5420, _o5421)
    local _o5422 = _o5420:GetAttackValue(_o5421, "BlockDamage") or _o5420:GetAttackValue(_o5421, "Damage") or 0
    return _o5422 * _o5420.BlockEnergyMultiplier
  end
  function _o5328.WouldBreakBlock(_o5423, _o5424, _o5425, _o5426)
    local _o5427 = _o5423:GetState(_o5424, "CharacterData")
    return _o5427 ~= nil and _o5427.BlockEnergy.Value - _o5423:GetBlockDrain(_o5425) <= _o5426
  end
  function _o5328.GetPanicDodgeDirection(_o5428, _o5429)
    return _o5429:GetAttribute("Perfect") and _o5429:GetAttribute("NeededDirection") or _o5428.PanicDodgeDirection
  end
  function _o5328.GetHalfPing(_o5430)
    local _o5431 = Services.Workspace:FindFirstChild("Ping")
    return _o5431 and math.clamp(_o5431.Value / 2, 0, _o5430.MaxPingCompensation) or 0
  end
  function _o5328.IsAttackCurrent(_o5432, _o5433)
    local _o5434 = _o5433.Character:GetAttribute("TryAttack")
    return _o5434 == nil or _o5434 == _o5433.Id
  end
  function _o5328.GetEnergyPercent(_o5435, _o5436, _o5437)
    local _o5438 = _o5435:GetState(_o5436, "CharacterData")
    local _o5439, _o5440 = _o5438 and _o5438:FindFirstChild(_o5437), _o5438 and _o5438:FindFirstChild("Max" .. _o5437)
    if not _o5439 or not _o5440 or _o5440.Value <= 0 then
      return 100
    end
    return _o5439.Value / _o5440.Value * 100
  end
  function _o5328.IsOpponent(_o5441, _o5442, _o5443)
    local _o5444 = _o5441:GetState(_o5442, "CharacterData")
    local _o5445 = _o5444 and _o5444:FindFirstChild("Opponent")
    return _o5445 ~= nil and _o5445.Value == _o5443
  end
  function _o5328.IsBlockKeyHeld(_o5446)
    local _o5447 = _o5446:GetModule("Keybinds")
    local _o5448 = _o5447 and _o5447.GetKeybind("Block")
    return typeof(_o5448) == "EnumItem" and Services.UserInputService:IsKeyDown(_o5448)
  end
  function _o5328.SetBlock(_o5449, _o5450)
    local _o5451 = Services.ReplicatedStorage:FindFirstChild("MobileEvents")
    local _o5452 = _o5451 and _o5451:FindFirstChild("SetBlock")
    if _o5452 then
      _o5452:Fire(_o5450)
    end
  end
  function _o5328.FaceTarget(_o5453, _o5454, _o5455)
    local _o5456 = _o5455 and _o5455.PrimaryPart
    if _o5454 and _o5456 then
      _o5454.CFrame = CFrame.lookAt(_o5454.Position, Vector3.new(_o5456.Position.X, _o5454.Position.Y, _o5456.Position.Z))
    end
  end
  function _o5328.Dash(_o5457, _o5458, _o5459)
    local _o5460 = Services.ReplicatedStorage:FindFirstChild("Events")
    local _o5461, _o5462 = _o5460 and _o5460:FindFirstChild("ForceDash"), _o5457.DashVectors[_o5459]
    if not _o5461 or not _o5462 then
      return false
    end
    local _o5463 = _o5458:GetAttribute("LocalDashTime")
    _o5461:Fire({MoveVector = _o5462})
    task.wait()
    return _o5458:GetAttribute("LocalDashTime") ~= _o5463
  end
  function _o5328.GetStunEnd(_o5464, _o5465)
    local _o5466, _o5467 = _o5464:GetState(_o5465, "Occupied"), _o5464:GetState(_o5465, "CharacterData")
    if not _o5466 or not _o5467 or not (_o5466.Stunned.Value or _o5467.Stunned.Value) then
      return 0
    end
    local _o5468 = math.max(tonumber(_o5465:GetAttribute("LocalStunnedUntil")) or 0, tonumber(_o5465:GetAttribute("StunnedUntil")) or 0)
    return _o5468 > Services.Workspace:GetServerTimeNow() and _o5468 or math.huge
  end
  function _o5328.GetDashReadyTime(_o5469, _o5470, _o5471)
    local _o5472, _o5473 = _o5469:GetCurrentStyle(_o5470)
    local _o5474 = _o5473 and _o5473.DashInfo
    local _o5475, _o5476, _o5477 = _o5474 and _o5474.DefaultInfo or {}, _o5474 and _o5474.Backward or {}, tonumber(_o5470:GetAttribute("LocalDashTime")) or 0
    local _o5478 = _o5477 + (_o5475.GeneralDebounce or 0)
    if _o5470:GetAttribute("LocalDashDirection") == "Backward" then
      local _o5479 = _o5469:GetState(_o5470, "CharacterData")
      local _o5480, _o5481 = _o5479 and _o5479.BackdashDegrade.Value / 100 or 0, _o5476.AttackTime or _o5475.AttackTime or (_o5476.DashTime or _o5475.DashTime or 0) * 0.80000000000000004
      local _o5482 = (_o5481 + 0.14999999999999999 + 0.25 * _o5480) * (1 + 0.20000000000000001 * _o5480) + _o5469.BackdashDenyPadding
      _o5478 = math.max(_o5478, _o5477 + _o5482 + (_o5471 and _o5469.BackdashRepeatPadding or 0))
    end
    return _o5478 + _o5469.DashReadyPadding
  end
  function _o5328.CanDashAt(_o5483, _o5484, _o5485, _o5486, _o5487)
    local _o5488, _o5489, _o5490 = _o5483:GetState(_o5484, "Occupied"), _o5483:GetState(_o5484, "CharacterData"), _o5483:GetState(_o5484, "PlayerData")
    if not _o5488 or not _o5489 or not _o5490 or not _o5488.Equipped.Value or _o5489.Cutscene.Value or _o5489.Toxic.Value or _o5490.Disable.Value then
      return false
    end
    if _o5489.Stamina.Value <= 1 or _o5483:GetEnergyPercent(_o5484, "Stamina") < _o5487 or _o5484:HasTag("DashDisabled") then
      return false
    end
    local _o5491 = _o5483:GetModule("Modules", "Combat", "PerfectDodgeAbilityGuard")
    if _o5491 and _o5491.IsDashBlocked(_o5484) then
      return false
    end
    for _o5492, _o5493 in ipairs(_o5483.DashBlockingAttributes) do
      if _o5484:GetAttribute(_o5493) then
        return false
      end
    end
    local _o5494 = _o5485 == "Back" or _o5485 == "Backward"
    return _o5483:GetStunEnd(_o5484) <= _o5486 and _o5483:GetDashReadyTime(_o5484, _o5494) <= _o5486
  end
  function _o5328.CanDodgeAttack(_o5495, _o5496, _o5497, _o5498, _o5499)
    return _o5495:CanDashAt(_o5496, _o5498, Services.Workspace:GetServerTimeNow() + _o5497.Remaining - _o5495.PerfectDodgeLead, _o5499)
  end
  function _o5328.Attack(_o5500, _o5501)
    local _o5502 = Services.ReplicatedStorage:FindFirstChild("MobileEvents")
    local _o5503, _o5504 = _o5502 and _o5502:FindFirstChild("TryPunch"), _o5502 and _o5502:FindFirstChild("UseSpecial")
    if not _o5503 or not _o5504 then
      return
    end
    if _o5501 == "Special" then
      _o5504:Fire()
    elseif _o5501 == "Ultimate" then
      _o5503:Fire({IsUltimate = true})
    elseif _o5501 == "Heavy" then
      _o5503:Fire({IsHeavy = true})
      task.delay(_o5500.HeavyReleaseDelay, function()
        _o5503:Fire({StopHoldingDownHeavy = true, InputType = "Heavy"})
      end)
    else
      _o5503:Fire()
    end
  end
  function _o5328.GetCombatController(_o5505, _o5506)
    for _o5507, _o5508 in pairs(getgc(true)) do
      if type(_o5508) == "table" and rawget(_o5508, "TimeForFeint") ~= nil and rawget(_o5508, "Character") == _o5506 then
        return _o5508
      end
    end
  end
  function _o5328.GetBroadcastCamera(_o5509)
    for _o5510, _o5511 in pairs(getgc(true)) do
      if type(_o5511) == "table" and type(rawget(_o5511, "IsEnabled")) == "function" and type(rawget(_o5511, "GetSelectedSideCameraStyle")) == "function" then
        return _o5511
      end
    end
  end
  function _o5328.IsEquipped(_o5512, _o5513)
    local _o5514 = _o5512:GetState(_o5513, "Occupied")
    return _o5514 ~= nil and _o5514.Equipped.Value == true
  end
  function _o5328.GetAttackRoll(_o5515, _o5516)
    return Random.new(_o5516.Id):NextNumber(0, 100)
  end
  function _o5328.PickDefense(_o5517, _o5518, _o5519)
    local _o5520, _o5521, _o5522, _o5523 = 0, 0, {}, false
    for _o5524, _o5525 in ipairs(_o5519) do
      _o5523 = _o5523 or _o5525[1] == _o5517.DefenseFallback and _o5525[3] and _o5525[4] ~= false
    end
    for _o5526, _o5527 in ipairs(_o5519) do
      local _o5528 = _o5527[3] and (_o5527[4] ~= false and _o5527[1] or _o5523 and _o5517.DefenseFallback)
      _o5520 = _o5520 + _o5527[2]
      if _o5528 then
        _o5522[_o5528] = (_o5522[_o5528] or 0) + _o5527[2]
        _o5521 = _o5521 + _o5527[2]
      end
    end
    if _o5518 >= _o5520 or _o5521 <= 0 then
      return
    end
    local _o5529 = _o5518 / _o5520 * _o5521
    for _o5530, _o5531 in ipairs(_o5519) do
      _o5529 = _o5529 - (_o5522[_o5531[1]] or 0)
      if _o5529 < 0 then
        return _o5531[1]
      end
    end
  end
  function _o5328.FitChances(_o5532, _o5533, _o5534)
    local _o5535 = 0
    for _o5536, _o5537 in pairs(_o5534) do
      _o5535 = _o5535 + _o5537
    end
    local _o5538, _o5539 = _o5533 + _o5535 - 100, {}
    if _o5538 <= 0 or _o5535 <= 0 then
      return _o5539
    end
    for _o5540, _o5541 in pairs(_o5534) do
      _o5539[_o5540] = math.max(math.floor(_o5541 - _o5538 * _o5541 / _o5535), 0)
    end
    return _o5539
  end
  function _o5328.IsCounterWindowOpen(_o5542, _o5543)
    local _o5544 = _o5542:GetModule("Modules", "Combat", "CounterWindow")
    return _o5544 ~= nil and _o5544.IsOpen(_o5543) == true
  end
  function _o5328.IsStunned(_o5545, _o5546)
    local _o5547, _o5548 = _o5545:GetState(_o5546, "Occupied"), _o5545:GetState(_o5546, "CharacterData")
    return _o5547 ~= nil and _o5548 ~= nil and (_o5547.Stunned.Value or _o5548.Stunned.Value)
  end
  function _o5328.GetSimulateEnvironment(_o5549)
    local _o5550 = Utility:GetPlayer():FindFirstChild("PlayerScripts")
    local _o5551 = _o5550 and _o5550:FindFirstChild("SimulateLocally")
    local _o5552, _o5553 = pcall(getsenv, _o5551)
    return _o5552 and _o5553 or nil
  end
  function _o5328.GetChangeScale(_o5554, _o5555, _o5556)
    return _o5555 and 0 or 1 - _o5556 / 100
  end
  function _o5328.ScaleKnockback(_o5557, _o5558, _o5559)
    if typeof(_o5558.TargetVector) ~= "Vector3" then
      return
    end
    _o5558.TargetVector = _o5558.TargetVector * _o5559
    if _o5558.EndPosition and typeof(_o5558.ClampOrigin or _o5558.VictimPosition) == "Vector3" then
      _o5558.EndPosition = (_o5558.ClampOrigin or _o5558.VictimPosition) + _o5558.TargetVector
    end
  end
  function _o5328.GetSlowdownFactor(_o5560, _o5561)
    local _o5562, _o5563 = _o5560:GetState(_o5561, "Occupied"), _o5560:GetState(_o5561, "CharacterData")
    if not _o5562 or not _o5563 then
      return 1
    end
    return (1 - math.clamp(_o5562.SpeedMult.Value, 0, 1)) * (1 - _o5560.SlowDownWeight * _o5563.SlowDown.Value)
  end
  function _o5328.ClearGuardBreak(_o5564, _o5565)
    local _o5566 = _o5564:GetState(_o5565, "Occupied")
    _o5565:SetAttribute("BlockBroken", nil)
    _o5565:SetAttribute("BlockBrokenUntil", nil)
    if _o5566 and _o5566.Stunned.Value then
      _o5565:SetAttribute("LocalStunnedUntil", nil)
      _o5566.Stunned.Value = false
    end
  end
  function _o5328.IsKnocked(_o5567, _o5568)
    local _o5569, _o5570 = _o5567:GetState(_o5568, "CharacterData"), _o5568:FindFirstChildOfClass("Humanoid")
    return not _o5570 or _o5570.Health <= 0 or _o5569 ~= nil and (_o5569.Health.Value <= 0 or _o5569.Cutscene.Value)
  end
  function _o5328.IsBlocking(_o5571, _o5572)
    local _o5573 = _o5571:GetState(_o5572, "CharacterData")
    return _o5573 ~= nil and _o5573.Blocking.Value
  end
  function _o5328.GetTargetScore(_o5574, _o5575, _o5576, _o5577, _o5578)
    if _o5578 == "Lowest Health" then
      local _o5579 = _o5574:GetState(_o5577, "CharacterData")
      return _o5579 and _o5579.Health.Value or math.huge
    end
    if _o5578 == "Crosshair" then
      local _o5580 = Services.Workspace.CurrentCamera
      return _o5580 and -_o5580.CFrame.LookVector:Dot((_o5576.Position - _o5580.CFrame.Position).Unit) or 0
    end
    return (_o5576.Position - _o5575.Position).Magnitude
  end
  function _o5328.IsValidTarget(_o5581, _o5582, _o5583, _o5584, _o5585)
    local _o5586, _o5587 = _o5582:FindFirstChild("HumanoidRootPart"), _o5583 and _o5583.PrimaryPart
    if not _o5586 or not _o5587 or _o5583 == _o5582 or not _o5583.Parent then
      return false
    end
    if (_o5587.Position - _o5586.Position).Magnitude > _o5584 then
      return false
    end
    if _o5585.RingOnly and not _o5581:IsOpponent(_o5582, _o5583) then
      return false
    end
    if _o5585.SkipKnocked and _o5581:IsKnocked(_o5583) then
      return false
    end
    return not (_o5585.SkipBlocking and _o5581:IsBlocking(_o5583))
  end
  function _o5328.GetBestTarget(_o5588, _o5589, _o5590, _o5591, _o5592)
    local _o5593, _o5594, _o5595, _o5596 = Services.Workspace:FindFirstChild("Live"), _o5589 and _o5589:FindFirstChild("HumanoidRootPart"), math.huge
    if not _o5593 or not _o5594 then
      return
    end
    for _o5597, _o5598 in ipairs(_o5593:GetChildren()) do
      if _o5598:IsA("Model") and _o5588:IsValidTarget(_o5589, _o5598, _o5590, _o5592) then
        local _o5599 = _o5588:GetTargetScore(_o5594, _o5598.PrimaryPart, _o5598, _o5591)
        if _o5599 < _o5595 then
          _o5596, _o5595 = _o5598, _o5599
        end
      end
    end
    return _o5596
  end
  function _o5328.SetLockedTarget(_o5600, _o5601, _o5602)
    local _o5603 = _o5600:GetState(_o5601, "Occupied")
    if _o5603 and _o5603.LockedOn.Value ~= _o5602 then
      _o5603.LockedOn.Value = _o5602
    end
  end
  function _o5328.PickAttackKind(_o5604, _o5605, _o5606, _o5607)
    if _o5605 == "Heavy Only" then
      return "Heavy"
    end
    if _o5605 == "Light Into Heavy" then
      return _o5607 % _o5604.LightIntoHeavyLength == 0 and "Heavy" or "Light"
    end
    if _o5605 == "Random" then
      return math.random(1, 100) <= _o5606 and "Heavy" or "Light"
    end
    return "Light"
  end
  function _o5328.GetCurrentStyle(_o5608, _o5609)
    local _o5610 = _o5608:GetState(_o5609, "PlayerData")
    local _o5611 = _o5610 and _o5610.Style.Value
    return _o5611, _o5611 and _o5608:GetStyles()[_o5611]
  end
  function _o5328.CollectMoverInfos(_o5612, _o5613, _o5614)
    _o5614 = _o5614 or {}
    if type(_o5613) ~= "table" then
      return _o5614
    end
    for _o5615, _o5616 in pairs(_o5613) do
      if type(_o5616) == "table" then
        if (_o5615 == "MoverInfo" or _o5615 == "DefaultMoverInfo") and type(_o5616.MaxDistance) == "number" then
          _o5614[_o5616] = true
        else
          _o5612:CollectMoverInfos(_o5616, _o5614)
        end
      end
    end
    return _o5614
  end
  function _o5328.GetReachTables(_o5617, _o5618, _o5619)
    local _o5620 = {}
    if _o5618.DefaultMoverInfo then
      _o5620[_o5618.DefaultMoverInfo] = true
    end
    for _o5621, _o5622 in pairs(_o5619) do
      local _o5623 = _o5622 and _o5617.ReachGroups[_o5621]
      if _o5623 then
        _o5617:CollectMoverInfos(_o5618[_o5623], _o5620)
      end
    end
    return _o5620
  end
  function _o5328.ScaleNumbers(_o5624, _o5625, _o5626, _o5627)
    local _o5628 = {}
    for _o5629 in pairs(_o5625) do
      if type(_o5629[_o5626]) == "number" then
        _o5628[_o5629] = _o5629[_o5626]
        _o5629[_o5626] = _o5629[_o5626] * _o5627
      end
    end
    return _o5628
  end
  function _o5328.CollectNumberTables(_o5630, _o5631, _o5632, _o5633)
    _o5633 = _o5633 or {}
    if type(_o5631) ~= "table" then
      return _o5633
    end
    if type(_o5631[_o5632]) == "number" then
      _o5633[_o5631] = true
    end
    for _o5634, _o5635 in pairs(_o5631) do
      if type(_o5635) == "table" then
        _o5630:CollectNumberTables(_o5635, _o5632, _o5633)
      end
    end
    return _o5633
  end
  function _o5328.SetNumbers(_o5636, _o5637, _o5638, _o5639)
    local _o5640 = {}
    for _o5641 in pairs(_o5637) do
      if type(_o5641[_o5638]) == "number" then
        _o5640[_o5641] = _o5641[_o5638]
        _o5641[_o5638] = _o5639
      end
    end
    return _o5640
  end
  function _o5328.GetPatchStyles(_o5642, _o5643, _o5644)
    local _o5645, _o5646 = _o5642:GetCurrentStyle(_o5643)
    if not _o5644 then
      return {[_o5645 or ""] = _o5646}
    end
    local _o5647 = {}
    for _o5648, _o5649 in pairs(_o5642:GetStyles()) do
      if type(_o5649) == "table" and type(_o5649.CoreInfo) == "table" then
        _o5647[_o5648] = _o5649
      end
    end
    return _o5647
  end
  function _o5328.GetAnimationCache(_o5650, _o5651)
    local _o5652 = _o5651 and _o5651:FindFirstChild("Animate2")
    local _o5653, _o5654, _o5655 = _o5652 and _o5650:FindScriptFunction(_o5652, "UpdateMovement"), nil, nil
    for _o5656, _o5657 in pairs(_o5653 and debug.getupvalues(_o5653) or {}) do
      if type(_o5657) == "table" and type(_o5657.Generic) == "table" and _o5657.Generic.Movement then
        _o5654 = _o5657
      elseif type(_o5657) == "function" and debug.info(_o5657, "a") == 1 and debug.info(_o5657, "n") == "" then
        _o5655 = _o5657
      end
    end
    return _o5654, _o5655
  end
  function _o5328.StopMovementTracks(_o5658, _o5659)
    for _o5660, _o5661 in pairs(type(_o5659) == "table" and _o5659.Movement or {}) do
      if typeof(_o5661) == "Instance" and _o5661:IsA("AnimationTrack") and _o5661.IsPlaying then
        _o5661:Stop(0.10000000000000001)
      end
    end
  end
  function _o5328.CollectAnimationTables(_o5662, _o5663, _o5664)
    _o5664 = _o5664 or {}
    if type(_o5663) ~= "table" then
      return _o5664
    end
    if _o5663.AnimId ~= nil then
      table.insert(_o5664, _o5663)
    end
    local _o5665 = {}
    for _o5666, _o5667 in pairs(_o5663) do
      if type(_o5666) == "number" and type(_o5667) == "table" then
        table.insert(_o5665, _o5666)
      end
    end
    table.sort(_o5665)
    for _o5668, _o5669 in ipairs(_o5665) do
      _o5662:CollectAnimationTables(_o5663[_o5669], _o5664)
    end
    return _o5664
  end
  function _o5328.MapAnimationIds(_o5670, _o5671, _o5672)
    local _o5673 = {}
    if #_o5672 == 0 then
      return _o5673
    end
    for _o5674, _o5675 in ipairs(_o5671) do
      _o5673[_o5675] = _o5675.AnimId
      _o5675.AnimId = _o5672[(_o5674 - 1) % #_o5672 + 1].AnimId
    end
    return _o5673
  end
  function _o5328.CopyFields(_o5676, _o5677, _o5678)
    local _o5679 = {}
    if type(_o5677) ~= "table" or type(_o5678) ~= "table" then
      return _o5679
    end
    for _o5680, _o5681 in pairs(_o5678) do
      if _o5677[_o5680] ~= nil and type(_o5681) ~= "table" then
        _o5679[_o5680] = _o5677[_o5680]
        _o5677[_o5680] = _o5681
      end
    end
    return _o5679
  end
  function _o5328.PlayEmote(_o5682, _o5683, _o5684)
    local _o5685 = _o5682:GetModule("Modules", "Emotes", _o5684)
    if not _o5685 or type(_o5685.Use) ~= "function" then
      return
    end
    task.spawn(function()
      setthreadidentity(2)
      pcall(_o5685.Use, _o5683)
    end)
  end
  function _o5328.GetEmoteTracks(_o5686, _o5687)
    local _o5688 = _o5687 and _o5687:FindFirstChildOfClass("Humanoid")
    local _o5689, _o5690 = _o5688 and _o5688:FindFirstChildOfClass("Animator"), {}
    for _o5691, _o5692 in ipairs(_o5689 and _o5689:GetPlayingAnimationTracks() or {}) do
      if _o5692.Name == _o5686.EmoteTrackName then
        table.insert(_o5690, _o5692)
      end
    end
    return _o5690
  end
  function _o5328.StopEmote(_o5693, _o5694)
    for _o5695, _o5696 in ipairs(_o5693:GetEmoteTracks(_o5694)) do
      _o5696:Stop(0.20000000000000001)
    end
  end
  function _o5328.SetPlayerDataValue(_o5697, _o5698, _o5699, _o5700)
    local _o5701 = _o5697:GetState(_o5698, "PlayerData")
    local _o5702 = _o5701 and _o5701:FindFirstChild(_o5699)
    if _o5702 and _o5702.Value ~= _o5700 then
      _o5702.Value = _o5700
    end
  end
  function _o5328.GetPlayerDataValue(_o5703, _o5704, _o5705)
    local _o5706 = _o5703:GetState(_o5704, "PlayerData")
    local _o5707 = _o5706 and _o5706:FindFirstChild(_o5705)
    return _o5707 and _o5707.Value
  end
  function _o5328.IsInsidePad(_o5708, _o5709, _o5710)
    local _o5711 = _o5709 and _o5709:FindFirstChild("Bounds")
    if not _o5711 then
      return false
    end
    local _o5712 = _o5711.CFrame:PointToObjectSpace(_o5710)
    return math.abs(_o5712.X) <= _o5711.Size.X / 2 and math.abs(_o5712.Z) <= _o5711.Size.Z / 2 and math.abs(_o5712.Y) <= _o5708.PadHeight
  end
  function _o5328.IsPadOccupied(_o5713, _o5714, _o5715)
    local _o5716 = Services.Workspace:FindFirstChild("Live")
    for _o5717, _o5718 in ipairs(_o5716 and _o5716:GetChildren() or {}) do
      if _o5718 ~= _o5715 and _o5718.PrimaryPart and _o5713:IsInsidePad(_o5714, _o5718.PrimaryPart.Position) then
        return true
      end
    end
    return false
  end
  function _o5328.GetQueuePad(_o5719, _o5720, _o5721, _o5722)
    local _o5723, _o5724, _o5725 = Services.Workspace:FindFirstChild("Rings"), _o5720 and _o5720:FindFirstChild("HumanoidRootPart"), {}
    if not _o5723 or not _o5724 then
      return
    end
    for _o5726, _o5727 in ipairs(_o5723:GetChildren()) do
      local _o5728 = {_o5727:FindFirstChild("Pad1"), _o5727:FindFirstChild("Pad2")}
      for _o5729, _o5730 in ipairs(_o5728) do
        local _o5731, _o5732 = _o5728[3 - _o5729], _o5730:FindFirstChild("IsActive")
        if _o5732 and not _o5732.Value and _o5730:FindFirstChild("Bounds") and not _o5719:IsPadOccupied(_o5730, _o5720) then
          table.insert(_o5725, {Pad = _o5730, Waiting = _o5731 ~= nil and _o5719:IsPadOccupied(_o5731, _o5720), Distance = (_o5730.Bounds.Position - _o5724.Position).Magnitude})
        end
      end
    end
    if #_o5725 == 0 then
      return
    end
    if _o5721 == "Random" then
      local _o5733 = _o5725[math.random(1, #_o5725)]
      return _o5733.Pad
    end
    table.sort(_o5725, function(_o5734, _o5735)
      if _o5722 and _o5734.Waiting ~= _o5735.Waiting then
        return _o5734.Waiting
      end
      return _o5734.Distance < _o5735.Distance
    end)
    return _o5725[1].Pad
  end
  function _o5328.GetBridge(_o5736, _o5737)
    local _o5738 = Services.ReplicatedFirst:FindFirstChild("BridgeNet2")
    local _o5739, _o5740 = pcall(require, _o5738)
    return _o5739 and _o5740 and _o5740.ReferenceBridge(_o5737) or nil
  end
  function _o5328.FireBridge(_o5741, _o5742, ...)
    local _o5743 = _o5741:GetBridge(_o5742)
    if _o5743 then
      _o5743:Fire(...)
    end
  end
  function _o5328.IsPvPEnabled(_o5744, _o5745)
    local _o5746 = _o5744:GetState(_o5745, "CharacterData")
    return _o5746 ~= nil and not _o5746.PvPOff.Value
  end
  function _o5328.RestoreNumbers(_o5747, _o5748, _o5749)
    for _o5750, _o5751 in pairs(_o5748) do
      _o5750[_o5749] = _o5751
    end
  end
  function _o5328.GetLockedTarget(_o5752, _o5753)
    local _o5754, _o5755 = _o5752:GetState(_o5753, "Occupied"), _o5752:GetState(_o5753, "CharacterData")
    return _o5754 and _o5754.LockedOn.Value or _o5755 and _o5755.Opponent.Value
  end
  function _o5328.ResolveDodgeDirection(_o5756, _o5757, _o5758)
    if _o5757 == "Random" then
      return _o5756.DodgeDirections[math.random(_o5758 and 1 or 2, 3)]
    end
    return _o5757
  end
  function _o5328.RandomBetween(_o5759, _o5760, _o5761)
    return _o5760 + math.random() * (_o5761 - _o5760)
  end
  function _o5328.GetCrates(_o5762)
    return _o5762:GetModule("Modules", "Crates") or {}
  end
  function _o5328.GetCrateNames(_o5763)
    local _o5764 = {}
    for _o5765, _o5766 in pairs(_o5763:GetCrates()) do
      if type(_o5766) == "table" and type(_o5766.Price) == "number" and not _o5766.Limited and not _o5766.IsGameRewardFormat then
        table.insert(_o5764, _o5765)
      end
    end
    table.sort(_o5764)
    return _o5764
  end
  function _o5328.GetCash(_o5767, _o5768)
    local _o5769 = _o5767:GetState(_o5768, "PlayerData")
    return _o5769 and _o5769.Cash.Value or 0
  end
  function _o5328.OpenCrate(_o5770, _o5771, _o5772)
    _o5770:FireBridge("PurchaseCrate", _o5772 and {_o5771, true} or {_o5771})
  end
  function _o5328.GetSpinInfo(_o5773)
    local _o5774 = Utility:GetUserInterface():FindFirstChild("Main")
    local _o5775 = _o5774 and _o5774:FindFirstChild("StyleShop")
    local _o5776 = _o5775 and _o5775:FindFirstChild("Spin")
    if not _o5776 then
      return
    end
    local _o5777, _o5778, _o5779 = _o5776:FindFirstChild("SpinsLeft"), _o5776:FindFirstChild("Price"), _o5775:FindFirstChild("CurrentSlotLocked")
    return {SpinsLeft = _o5777 and _o5777.Visible and tonumber((_o5777.Text:gsub("%D", ""))) or 0, Price = _o5778 and tonumber((_o5778.Text:gsub("%D", ""))) or math.huge, Locked = _o5779 ~= nil and _o5779.Value}
  end
  function _o5328.IsSpinTarget(_o5780, _o5781, _o5782, _o5783)
    local _o5784 = _o5780:GetStyles()[_o5781]
    return _o5782[_o5781] == true or _o5784 ~= nil and _o5784.Rarity ~= nil and _o5783[_o5784.Rarity] == true
  end
  function _o5328.IsRareStyle(_o5785, _o5786)
    local _o5787 = _o5785:GetStyles()[_o5786]
    return _o5787 ~= nil and table.find(_o5785.RareRarities, _o5787.Rarity) ~= nil
  end
  function _o5328.CreateIndicator(_o5788, _o5789, _o5790)
    local _o5791 = Instance.new("BillboardGui")
    _o5791.AlwaysOnTop = true
    _o5791.LightInfluence = 0
    _o5791.StudsOffset = _o5788.IndicatorOffset
    _o5791.Adornee = _o5790
    _o5791.Parent = _o5789
    local _o5792 = Instance.new("TextLabel")
    _o5792.Name = "Label"
    _o5792.BackgroundTransparency = 1
    _o5792.Size = UDim2.fromScale(1, 1)
    _o5792.Font = Enum.Font.GothamBold
    _o5792.TextScaled = true
    _o5792.RichText = true
    _o5792.TextStrokeTransparency = 0.40000000000000002
    _o5792.TextColor3 = Color3.new(1, 1, 1)
    _o5792.Parent = _o5791
    return _o5791
  end
  function _o5328.ColorTag(_o5793, _o5794, _o5795)
    return string.format("<font color=\"#%s\">%s</font>", _o5795:ToHex(), _o5794)
  end
  function _o5328.GetIndicatorLines(_o5796, _o5797, _o5798, _o5799, _o5800)
    local _o5801, _o5802 = {}, _o5796:GetState(_o5797, "PlayerData")
    if _o5800 and _o5802 then
      table.insert(_o5801, _o5802.Style.Value)
    end
    if _o5798 then
      table.insert(_o5801, string.format("STA %d%%", _o5796:GetEnergyPercent(_o5797, "Stamina")))
    end
    if _o5799 then
      table.insert(_o5801, string.format("BLK %d%%", _o5796:GetEnergyPercent(_o5797, "BlockEnergy")))
    end
    return _o5801
  end
  function _o5328.FindScriptFunction(_o5803, _o5804, _o5805)
    for _o5806, _o5807 in pairs(getgc()) do
      if type(_o5807) == "function" and islclosure(_o5807) and debug.info(_o5807, "n") == _o5805 then
        local _o5808, _o5809 = pcall(getfenv, _o5807)
        if _o5808 and rawget(_o5809, "script") == _o5804 then
          return _o5807
        end
      end
    end
  end
  function _o5328.FindUpvalue(_o5810, _o5811, _o5812)
    for _o5813, _o5814 in pairs(debug.getupvalues(_o5811)) do
      if _o5812(_o5814) then
        return _o5813, _o5814
      end
    end
  end
  function _o5328.ReplaceScriptUpvalues(_o5815, _o5816, _o5817, _o5818)
    local _o5819 = {}
    for _o5820, _o5821 in pairs(getgc()) do
      if type(_o5821) == "function" and islclosure(_o5821) then
        local _o5822, _o5823 = pcall(getfenv, _o5821)
        if _o5822 and rawget(_o5823, "script") == _o5816 then
          for _o5824, _o5825 in pairs(debug.getupvalues(_o5821)) do
            if _o5825 == _o5817 then
              debug.setupvalue(_o5821, _o5824, _o5818)
              table.insert(_o5819, {_o5821, _o5824})
            end
          end
        end
      end
    end
    return _o5819
  end
  function _o5328.RestoreUpvalues(_o5826, _o5827, _o5828)
    for _o5829, _o5830 in ipairs(_o5827) do
      debug.setupvalue(_o5830[1], _o5830[2], _o5828)
    end
  end
  function _o5328.IsNameList(_o5831, _o5832)
    return type(_o5832) == "table" and (next(_o5832) == nil or type(_o5832[1]) == "string")
  end
  function _o5328.RunAsGame(_o5833, _o5834, ...)
    local _o5835 = table.pack(...)
    task.spawn(function()
      setthreadidentity(2)
      pcall(_o5834, table.unpack(_o5835, 1, _o5835.n))
    end)
  end
  function _o5328.GetShopCatalog(_o5836, _o5837)
    local _o5838 = Services.ReplicatedStorage:FindFirstChild("Modules")
    local _o5839, _o5840 = _o5838 and _o5838:FindFirstChild("EffectHelper"), {}
    if _o5837 == "Titles" or _o5837 == "Entrances" then
      local _o5841 = _o5837 == "Titles" and _o5836:GetModule("Titles", "List") or _o5836:GetModule("Modules", "EffectHelper", "Entrances")
      for _o5842 in pairs(type(_o5841) == "table" and _o5841 or {}) do
        if type(_o5842) == "string" then
          table.insert(_o5840, _o5842)
        end
      end
    else
      local _o5843 = _o5837 == "Maps" and _o5838 and _o5838:FindFirstChild("Maps") or _o5839 and _o5839:FindFirstChild("Knockdowns")
      for _o5844, _o5845 in ipairs(_o5843 and _o5843:GetChildren() or {}) do
        table.insert(_o5840, _o5845.Name)
      end
    end
    table.sort(_o5840)
    return _o5840
  end
  function _o5328.RebuildShopRows(_o5846, _o5847, _o5848, _o5849)
    _o5846:RunAsGame(function()
      _o5848()
      local _o5850, _o5851 = pcall(getsenv, _o5847)
      if _o5850 and type(_o5851.AdjustRowSpacer) == "function" then
        _o5851.AdjustRowSpacer(_o5849)
      end
    end)
  end
  function _o5328.GetEmoteMenuScript(_o5852)
    local _o5853 = Utility:GetUserInterface():FindFirstChild("Common")
    local _o5854 = _o5853 and _o5853:FindFirstChild("EmoteMenu")
    return _o5854 and _o5854:FindFirstChild("EmoteScript")
  end
  function _o5328.GetGloveShopScript(_o5855)
    local _o5856 = Utility:GetUserInterface():FindFirstChild("Main")
    local _o5857 = _o5856
    for _o5858, _o5859 in ipairs({"GloveShop", "Tab", "Container", "Scroll", "Shop"}) do
      _o5857 = _o5857 and _o5857:FindFirstChild(_o5859)
    end
    return _o5857
  end
  function _o5328.GetAllEmoteNames(_o5860)
    local _o5861, _o5862 = {}, Services.ReplicatedStorage:FindFirstChild("Modules")
    for _o5863, _o5864 in ipairs(_o5862 and _o5862.Emotes:GetChildren() or {}) do
      local _o5865 = _o5864:IsA("ModuleScript") and _o5860:GetModule("Modules", "Emotes", _o5864.Name)
      if _o5865 and _o5865.Metadata and _o5865.Metadata.Name then
        table.insert(_o5861, _o5865.Metadata.Name)
      end
    end
    return _o5861
  end
  function _o5328.GetEmoteModuleName(_o5866, _o5867)
    local _o5868 = Services.ReplicatedStorage:FindFirstChild("Modules")
    for _o5869, _o5870 in ipairs(_o5868 and _o5868.Emotes:GetChildren() or {}) do
      local _o5871 = _o5870:IsA("ModuleScript") and _o5866:GetModule("Modules", "Emotes", _o5870.Name)
      if _o5871 and _o5871.Metadata and _o5871.Metadata.Name == _o5867 then
        return _o5870.Name
      end
    end
    return _o5867
  end
  function _o5328.MergeNames(_o5872, _o5873, _o5874)
    local _o5875 = table.clone(_o5873)
    for _o5876, _o5877 in ipairs(_o5874) do
      if not table.find(_o5875, _o5877) then
        table.insert(_o5875, _o5877)
      end
    end
    return _o5875
  end
  function _o5328.InjectFakeGloves(_o5878, _o5879, _o5880)
    for _o5881, _o5882 in pairs(_o5880) do
      table.insert(_o5879, {Name = _o5882, GloveId = _o5881, SellPrice = 0, Count = 1})
    end
  end
  function _o5328.RemoveFakeGloves(_o5883, _o5884)
    for _o5885 = #_o5884, 1, -1 do
      if type(_o5884[_o5885]) == "table" and (_o5884[_o5885].GloveId or 0) >= _o5883.FakeGloveBase then
        table.remove(_o5884, _o5885)
      end
    end
  end
  function _o5328.HasFakeGloves(_o5886, _o5887)
    for _o5888, _o5889 in ipairs(_o5887) do
      if type(_o5889) == "table" and (_o5889.GloveId or 0) >= _o5886.FakeGloveBase then
        return true
      end
    end
    return false
  end
  function _o5328.GetFakeGloveNames(_o5890, _o5891)
    local _o5892, _o5893, _o5894 = {}, {}, _o5890.FakeGloveBase
    for _o5895, _o5896 in ipairs(_o5891) do
      if type(_o5896) == "table" and _o5896.Name then
        _o5892[_o5896.Name] = true
      end
    end
    for _o5897, _o5898 in ipairs(_o5890:GetGloveNames()) do
      if not _o5892[_o5898] then
        _o5893[_o5894] = _o5898
        _o5894 = _o5894 + 1
      end
    end
    return _o5893
  end
  function _o5328.ClaimAllQuests(_o5899)
    for _o5900, _o5901 in ipairs(_o5899.QuestTabs) do
      _o5899:FireBridge("QuestAction", {Action = "ClaimAllRewards", Payload = {soundOnly = true, tab = _o5901}})
    end
  end
  return _o5328
end
_o4878["Games/untitled boxing game/Loader.lua"] = function(...)
  return function(_o5902)
    local _o5903 = {MainTabGroup = _o5902:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o5902:TabGroup({Name = "Player"}), ThirdTabGroup = _o5902:TabGroup({Name = "Universal"}), FourthTabGroup = _o5902:TabGroup({Name = "Utilities"}), FifthTabGroup = _o5902:TabGroup({Name = "Settings"})}
    local _o5904 = {Offense = _o5903.MainTabGroup:Tab({Name = "Offense", Image = "rbxassetid://10734977012"}), Defense = _o5903.MainTabGroup:Tab({Name = "Defense", Image = "rbxassetid://10734951847"}), Styles = _o5903.MainTabGroup:Tab({Name = "Styles", Image = "rbxassetid://104472628475842"}), Rewards = _o5903.MainTabGroup:Tab({Name = "Rewards", Image = "rbxassetid://10723396402"}), Player = _o5903.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o5903.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o5903.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o5903.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o5903.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o5903.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o5903.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o5903.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o5903.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o5903.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o5905 = {["Auto Attack"] = _o5904.Offense:Section({Side = "Left"}), ["Auto Feint"] = _o5904.Offense:Section({Side = "Left"}), ["Lock On"] = _o5904.Offense:Section({Side = "Right"}), ["Ability Automation"] = _o5904.Offense:Section({Side = "Right"}), ["Reach"] = _o5904.Offense:Section({Side = "Right"}), ["Auto Block"] = _o5904.Defense:Section({Side = "Left"}), ["Auto Counter"] = _o5904.Defense:Section({Side = "Left"}), ["Defense Priority"] = _o5904.Defense:Section({Side = "Left"}), ["Auto Dodge"] = _o5904.Defense:Section({Side = "Right"}), ["Status Protection"] = _o5904.Defense:Section({Side = "Right"}), ["Stat Changer"] = _o5904.Styles:Section({Side = "Left"}), ["Animation Changer"] = _o5904.Styles:Section({Side = "Left"}), ["Cosmetics"] = _o5904.Styles:Section({Side = "Right"}), ["Unlock All"] = _o5904.Styles:Section({Side = "Right"}), ["Fight Camera"] = _o5904.Styles:Section({Side = "Right"}), ["Auto Spin"] = _o5904.Rewards:Section({Side = "Left"}), ["Ring Queue"] = _o5904.Rewards:Section({Side = "Left"}), ["Reward Claiming"] = _o5904.Rewards:Section({Side = "Right"}), ["Client Movement"] = _o5904.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o5904.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o5904.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o5904.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o5904.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Extrasensory Perception"] = _o5904.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o5904.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o5904.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o5904.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Attack Indicators"] = _o5904.Visuals:Section({Side = "Right"}), ["Player Flinging"] = _o5904.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o5904.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o5904.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o5904.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o5904.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o5904.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o5904.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o5904.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o5904.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o5904.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o5904.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o5904.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o5904.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o5904.Server:Section({Side = "Left"}), ["Server Information"] = _o5904.Server:Section({Side = "Left"}), ["Player Information"] = _o5904.Server:Section({Side = "Left"}), ["Staff Watch"] = _o5904.Server:Section({Side = "Right"}), ["Server Logs"] = _o5904.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o5904.Server:Section({Side = "Right"}), ["Developer Mode"] = _o5904.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o5904.Debug:Section({Side = "Right"}), ["Log Reports"] = _o5904.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o5904.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o5904.Settings:Section({Side = "Right"})}
    return {TabGroups = _o5903, AvailableTabs = _o5904, Sections = _o5905}
  end
end
_o4878["Games/untitled boxing game/Pre.lua"] = function(...)
  getgenv().UntitledBoxingGameLibrary = require("Games/untitled boxing game/Library/UntitledBoxingGameLibrary.lua")
end
if type(_o4876) == "function" then
  _o4876(_o4878, _o4877, _o4879, _o4880)
end
return true
