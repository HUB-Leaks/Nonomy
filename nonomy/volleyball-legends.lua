local _o3454 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o3455 = {}
local _o3456 = {}
local _o3457 = {["Games/Volleyball Legends/Features/Auto Claim.lua"] = "Auto Claim", ["Games/Volleyball Legends/Features/Auto Spin.lua"] = "Auto Spin", ["Games/Volleyball Legends/Features/Ball Modifier.lua"] = "Ball Modifier", ["Games/Volleyball Legends/Features/Character Enhancements.lua"] = "Character Enhancements", ["Games/Volleyball Legends/Features/Silent Aim.lua"] = "Silent Aim", ["Games/Volleyball Legends/Features/Stat Modifier.lua"] = "Stat Modifier", ["Games/Volleyball Legends/Features/Unlock All.lua"] = "Unlock All"}
local _o3458 = {["Games/Volleyball Legends/Features/Auto Claim.lua"] = {}, ["Games/Volleyball Legends/Features/Auto Spin.lua"] = {}, ["Games/Volleyball Legends/Features/Ball Modifier.lua"] = {}, ["Games/Volleyball Legends/Features/Character Enhancements.lua"] = {"getgc"}, ["Games/Volleyball Legends/Features/Silent Aim.lua"] = {}, ["Games/Volleyball Legends/Features/Stat Modifier.lua"] = {}, ["Games/Volleyball Legends/Features/Unlock All.lua"] = {}}
_o3456["Games/Volleyball Legends/Features/Auto Claim.lua"] = function(...)
  local _o3459 = "Auto Claim"
  Sections[_o3459]:Toggle({Name = "Auto Claim Rewards", KeybindEnabled = true, Default = false, Callback = function(_o3460)
    if not _o3460 then
      Utility:KillMaidInstance("AutoClaimRewards")
      return
    end
    Maid.AutoClaimRewards = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Claim_Rewards"].State do
        local _o3461 = NonomyLibrary:ReturnFeatures()
        if _o3461["Claim_Quests"].State then
          pcall(VolleyBallLegendsUtility.ClaimQuests, VolleyBallLegendsUtility)
        end
        if _o3461["Claim_Level_Rewards"].State then
          pcall(VolleyBallLegendsUtility.ClaimLevelRewards, VolleyBallLegendsUtility)
        end
        if _o3461["Claim_Challenge_Rewards"].State then
          pcall(VolleyBallLegendsUtility.ClaimChallengeRewards, VolleyBallLegendsUtility)
        end
        task.wait(10)
      end
    end)
  end}, "WriteHere")
  Sections[_o3459]:CheckBox({Name = "Claim Quests", Default = true, Callback = function(_o3462)
  end}, "WriteHere")
  Sections[_o3459]:CheckBox({Name = "Claim Level Rewards", Default = true, Callback = function(_o3463)
  end}, "WriteHere")
  Sections[_o3459]:CheckBox({Name = "Claim Challenge Rewards", Default = true, Callback = function(_o3464)
  end}, "WriteHere")
end
_o3456["Games/Volleyball Legends/Features/Auto Spin.lua"] = function(...)
  local _o3465 = "Auto Spin"
  Sections[_o3465]:Toggle({Name = "Auto Spin Styles", KeybindEnabled = true, Default = false, Callback = function(_o3466)
    if not _o3466 then
      Utility:KillMaidInstance("AutoSpinStyles")
      return
    end
    Maid.AutoSpinStyles = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Spin_Styles"].State do
        local _o3467 = NonomyLibrary:ReturnFeatures()
        local _o3468, _o3469 = _o3467["Use_Lucky_Style_Spins"].State, VolleyBallLegendsUtility.RarityValues[_o3467["Style_Stop_Rarity"]:GetSelected()]
        if VolleyBallLegendsUtility:GetCurrentRarity("Style") <= _o3469 then
          Utility:Notify("Auto Spin", "Your style already meets the target rarity.")
          _o3467["Auto_Spin_Styles"]:UpdateState(false, true)
          break
        end
        if VolleyBallLegendsUtility:GetSpinCount("Style", _o3468) <= 0 then
          Utility:Notify("Auto Spin", "Out of style spins.")
          _o3467["Auto_Spin_Styles"]:UpdateState(false, true)
          break
        end
        local _o3470 = VolleyBallLegendsUtility:RollSpin("Style", _o3468)
        if _o3470 and VolleyBallLegendsUtility:GetRarityOf("Style", _o3470) <= _o3469 then
          Utility:Notify("Auto Spin", "Landed " .. tostring(_o3470) .. ".")
          _o3467["Auto_Spin_Styles"]:UpdateState(false, true)
          break
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o3465]:CheckBox({Name = "Use Lucky Style Spins", Default = false, Callback = function(_o3471)
  end}, "WriteHere")
  Sections[_o3465]:Dropdown({Name = "Style Stop Rarity", Search = false, Multi = false, Required = true, Options = VolleyBallLegendsUtility.RarityOptions, Default = 3, Callback = function(_o3472)
  end}, "WriteHere")
  Sections[_o3465]:Divider()
  Sections[_o3465]:Toggle({Name = "Auto Spin Abilities", KeybindEnabled = true, Default = false, Callback = function(_o3473)
    if not _o3473 then
      Utility:KillMaidInstance("AutoSpinAbilities")
      return
    end
    Maid.AutoSpinAbilities = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Spin_Abilities"].State do
        local _o3474 = NonomyLibrary:ReturnFeatures()
        local _o3475, _o3476 = _o3474["Use_Lucky_Ability_Spins"].State, VolleyBallLegendsUtility.RarityValues[_o3474["Ability_Stop_Rarity"]:GetSelected()]
        if VolleyBallLegendsUtility:GetCurrentRarity("Ability") <= _o3476 then
          Utility:Notify("Auto Spin", "Your ability already meets the target rarity.")
          _o3474["Auto_Spin_Abilities"]:UpdateState(false, true)
          break
        end
        if VolleyBallLegendsUtility:GetSpinCount("Ability", _o3475) <= 0 then
          Utility:Notify("Auto Spin", "Out of ability spins.")
          _o3474["Auto_Spin_Abilities"]:UpdateState(false, true)
          break
        end
        local _o3477 = VolleyBallLegendsUtility:RollSpin("Ability", _o3475)
        if _o3477 and VolleyBallLegendsUtility:GetRarityOf("Ability", _o3477) <= _o3476 then
          Utility:Notify("Auto Spin", "Landed " .. tostring(_o3477) .. ".")
          _o3474["Auto_Spin_Abilities"]:UpdateState(false, true)
          break
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o3465]:CheckBox({Name = "Use Lucky Ability Spins", Default = false, Callback = function(_o3478)
  end}, "WriteHere")
  Sections[_o3465]:Dropdown({Name = "Ability Stop Rarity", Search = false, Multi = false, Required = true, Options = VolleyBallLegendsUtility.RarityOptions, Default = 3, Callback = function(_o3479)
  end}, "WriteHere")
end
_o3456["Games/Volleyball Legends/Features/Ball Modifier.lua"] = function(...)
  local _o3480 = "Ball Modifier"
  Sections[_o3480]:Toggle({Name = "Change Ball Hitbox", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o3481)
    if not _o3481 then
      Utility:KillMaidInstance("ChangeBallHitbox")
      Utility:KillMaidInstance("FakeBall")
      Utility:KillMaidInstance("BallWeld")
      return
    end
    Maid.ChangeBallHitbox = Services.RunService.Heartbeat:Connect(function()
      local _o3482, _o3483, _o3484, _o3485 = NonomyLibrary:ReturnFeatures()["Ball_Hitbox_Size"]:GetValue() + 2.5670000000000002, NonomyLibrary:ReturnFeatures()["Ball_Hitbox_Transparency"]:GetValue(), NonomyLibrary:ReturnFeatures()["Visualize_Changes"].State, VolleyBallLegendsUtility:GetBall(true)
      if _o3485 then
        if not _o3484 then
          if not Maid.FakeBall or not Maid.FakeBall.Parent then
            Maid.FakeBall = _o3485:Clone()
            Maid.FakeBall.Name = "FakeBall"
            Maid.FakeBall.Parent = VolleyBallLegendsUtility:GetBall()
            Maid.BallWeld = Instance.new("WeldConstraint")
            Maid.BallWeld.Part0 = _o3485
            Maid.BallWeld.Part1 = Maid.FakeBall
            Maid.BallWeld.Parent = _o3485
            _o3485.Transparency = _o3483
          end
        else
          if Maid.FakeBall and Maid.FakeBall.Parent then
            Utility:KillMaidInstance("FakeBall")
          end
          if Maid.BallWeld and Maid.BallWeld.Parent then
            Utility:KillMaidInstance("BallWeld")
          end
        end
        if Maid.FakeBall and _o3485 then
          _o3485.Transparency = _o3483
        end
        _o3485.Size = Vector3.new(_o3482, _o3482, _o3482)
      end
    end)
  end}, "WriteHere")
  Sections[_o3480]:Toggle({Name = "Visualize Changes", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o3486)
  end}, "WriteHere")
  Sections[_o3480]:Divider()
  Sections[_o3480]:Slider({Name = "Ball Hitbox Size", PremiumFeature = true, Default = 12, Minimum = 1, Maximum = 30, DisplayMethod = "Tenths", Callback = function(_o3487)
  end}, "WriteHere")
  Sections[_o3480]:Slider({Name = "Ball Hitbox Transparency", PremiumFeature = true, Default = 1, Minimum = 0, Maximum = 1, DisplayMethod = "Tenths", Callback = function(_o3488)
  end}, "WriteHere")
  Sections[_o3480]:Divider()
  Sections[_o3480]:Label({Name = "Action Hitbox Configuration"})
  Sections[_o3480]:Toggle({Name = "Change Action Hitbox", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o3489)
    if not _o3489 then
      Utility:KillMaidInstance("ChangeActionHitbox")
      if Maid.PreviousActionHitboxSizes then
        for _o3490, _o3491 in pairs(Maid.PreviousActionHitboxSizes) do
          VolleyBallLegendsUtility:SetAssemblySize(_o3490, _o3491)
        end
        Maid.PreviousActionHitboxSizes = nil
      end
      return
    end
    local _o3492, _o3493 = {{Action = "Spike", Flag = "Spike_Hitbox_Size"}, {Action = "Bump", Flag = "Bump_Hitbox_Size"}, {Action = "Dive", Flag = "Dive_Hitbox_Size"}, {Action = "Set", Flag = "Set_Hitbox_Size"}, {Action = "Serve", Flag = "Serve_Hitbox_Size"}, {Action = "BumpServe", Flag = "Serve_Hitbox_Size"}, {Action = "Block", Flag = "Block_Hitbox_Size"}, {Action = "SteelBlock", Flag = "Block_Hitbox_Size"}, {Action = "JumpSet", Flag = "Jump_Set_Hitbox_Size"}}, {}
    for _o3494, _o3495 in ipairs(_o3492) do
      for _o3496, _o3497 in ipairs(VolleyBallLegendsUtility:GetActionAssemblies(_o3495.Action)) do
        _o3493[_o3497] = VolleyBallLegendsUtility:GetAssemblySize(_o3497)
      end
    end
    Maid.PreviousActionHitboxSizes = _o3493
    Maid.ChangeActionHitbox = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Change_Action_Hitbox"].State do
        for _o3498, _o3499 in ipairs(_o3492) do
          local _o3500 = NonomyLibrary:ReturnFeatures()[_o3499.Flag]:GetValue()
          for _o3501, _o3502 in ipairs(VolleyBallLegendsUtility:GetActionAssemblies(_o3499.Action)) do
            VolleyBallLegendsUtility:SetAssemblySize(_o3502, Vector3.new(_o3500, _o3500, _o3500))
          end
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o3480]:Slider({Name = "Master Hitbox Size", Default = 10, Minimum = 1, Maximum = 30, DisplayMethod = "Tenths", Callback = function(_o3503)
    local _o3504 = {"Spike_Hitbox_Size", "Bump_Hitbox_Size", "Dive_Hitbox_Size", "Set_Hitbox_Size", "Serve_Hitbox_Size", "Block_Hitbox_Size", "Jump_Set_Hitbox_Size"}
    for _o3505, _o3506 in ipairs(_o3504) do
      local _o3507 = NonomyLibrary:ReturnFeatures()[_o3506]
      if _o3507 then
        _o3507:UpdateValue(_o3503)
      end
    end
  end}, "WriteHere")
  Sections[_o3480]:Divider()
  Sections[_o3480]:Slider({Name = "Spike Hitbox Size", Default = 10, Minimum = 1, Maximum = 30, DisplayMethod = "Tenths", Callback = function(_o3508)
  end}, "WriteHere")
  Sections[_o3480]:Slider({Name = "Bump Hitbox Size", Default = 10, Minimum = 1, Maximum = 30, DisplayMethod = "Tenths", Callback = function(_o3509)
  end}, "WriteHere")
  Sections[_o3480]:Slider({Name = "Dive Hitbox Size", Default = 10, Minimum = 1, Maximum = 30, DisplayMethod = "Tenths", Callback = function(_o3510)
  end}, "WriteHere")
  Sections[_o3480]:Slider({Name = "Set Hitbox Size", Default = 10, Minimum = 1, Maximum = 30, DisplayMethod = "Tenths", Callback = function(_o3511)
  end}, "WriteHere")
  Sections[_o3480]:Slider({Name = "Serve Hitbox Size", Default = 10, Minimum = 1, Maximum = 30, DisplayMethod = "Tenths", Callback = function(_o3512)
  end}, "WriteHere")
  Sections[_o3480]:Slider({Name = "Block Hitbox Size", Default = 10, Minimum = 1, Maximum = 30, DisplayMethod = "Tenths", Callback = function(_o3513)
  end}, "WriteHere")
  Sections[_o3480]:Slider({Name = "Jump Set Hitbox Size", Default = 10, Minimum = 1, Maximum = 30, DisplayMethod = "Tenths", Callback = function(_o3514)
  end}, "WriteHere")
end
_o3456["Games/Volleyball Legends/Features/Character Enhancements.lua"] = function(...)
  local _o3515 = "Character Enhancements"
  Sections[_o3515]:Toggle({Name = "Remove All States", KeybindEnabled = true, Default = false, Callback = function(_o3516)
    if not _o3516 then
      if Maid.RemoveAllStates and Maid.RemoveAllStates.GameController then
        if Maid.RemoveAllStates.OriginalIsBusy and Maid.RemoveAllStates.GameController.IsBusy then
          Maid.RemoveAllStates.GameController.IsBusy.get = Maid.RemoveAllStates.OriginalIsBusy
        end
        if Maid.RemoveAllStates.OriginalIsStunned and Maid.RemoveAllStates.GameController.IsStunned then
          Maid.RemoveAllStates.GameController.IsStunned.get = Maid.RemoveAllStates.OriginalIsStunned
        end
      end
      Maid.RemoveAllStates = nil
      return
    end
    if Maid.RemoveAllStates then
      return
    end
    Maid.RemoveAllStates = {GameController = nil, OriginalIsBusy = nil, OriginalIsStunned = nil, HookInstalled = false}
    if not Maid.RemoveAllStates.HookInstalled then
      Utility:HookGetAttribute(function(_o3517)
        local _o3518 = NonomyLibrary:ReturnFeatures()
        if not _o3518["Remove_All_States"].State then
          return false
        end
        if type(_o3517) == "string" then
          if _o3518["State_Options"]:IsSelected("Stunned") and _o3517:find("StunTimestamp") or _o3518["State_Options"]:IsSelected("Debounce") and _o3517:find("Debounce") or _o3518["State_Options"]:IsSelected("Cooldown") and _o3517:find("Cooldown") or _o3518["State_Options"]:IsSelected("Charge") and _o3517 == "ChargeJumpDisabled" then
            return true
          end
        end
        return false
      end)
      Maid.RemoveAllStates.HookInstalled = true
    end
    task.spawn(function()
      for _o3519, _o3520 in pairs(getgc(true)) do
        if type(_o3520) == "table" and rawget(_o3520, "Name") == "GameController" then
          Maid.RemoveAllStates.GameController = _o3520
          break
        end
      end
      local _o3521 = Maid.RemoveAllStates.GameController
      if not _o3521 then
        return
      end
      if _o3521.IsBusy and type(_o3521.IsBusy) == "table" and _o3521.IsBusy.get and not Maid.RemoveAllStates.OriginalIsBusy then
        Maid.RemoveAllStates.OriginalIsBusy = _o3521.IsBusy.get
        _o3521.IsBusy.get = function(...)
          local _o3522 = NonomyLibrary:ReturnFeatures()
          if _o3522["Remove_All_States"].State and _o3522["State_Options"]:IsSelected("Busy") then
            return false
          end
          return Maid.RemoveAllStates.OriginalIsBusy(...)
        end
      end
      if _o3521.IsStunned and type(_o3521.IsStunned) == "table" and _o3521.IsStunned.get and not Maid.RemoveAllStates.OriginalIsStunned then
        Maid.RemoveAllStates.OriginalIsStunned = _o3521.IsStunned.get
        _o3521.IsStunned.get = function(...)
          local _o3523 = NonomyLibrary:ReturnFeatures()
          if _o3523["Remove_All_States"].State and _o3523["State_Options"]:IsSelected("Stunned") then
            return false
          end
          return Maid.RemoveAllStates.OriginalIsStunned(...)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o3515]:Dropdown({Name = "State Options", Search = false, Multi = true, Required = true, Options = {"Stunned", "Debounce", "Cooldown", "Busy", "Charge"}, Default = 1, Callback = function(_o3524)
  end}, "WriteHere")
  Sections[_o3515]:Divider()
  Sections[_o3515]:Toggle({Name = "Remove All Restrictions", KeybindEnabled = true, Default = false, Callback = function(_o3525)
    if not _o3525 then
      Utility:KillMaidInstance("RemoveAllRestrictions")
      Utility:KillMaidInstance("RemoveAllRestrictionsAerial")
      local _o3526 = Utility:GetHumanoid()
      if _o3526 and _o3526.FloorMaterial == Enum.Material.Air then
        _o3526.AutoRotate = false
      end
      return
    end
    Maid.RemoveAllRestrictions = Services.RunService.RenderStepped:Connect(function()
      local _o3527 = NonomyLibrary:ReturnFeatures()
      local _o3528, _o3529 = _o3527["Restriction_Options"], Utility:GetCharacterTimeout() and Utility:GetHumanoid()
      if _o3529 and _o3528:IsSelected("Rotation") then
        _o3529.AutoRotate = true
      end
    end)
    Maid.RemoveAllRestrictionsAerial = Services.RunService.Heartbeat:Connect(function(_o3530)
      local _o3531 = NonomyLibrary:ReturnFeatures()
      if not _o3531["Restriction_Options"]:IsSelected("Aerial") then
        return
      end
      if VolleyBallLegendsUtility:IsJumping(Utility:GetCharacterTimeout() or nil) then
        VolleyBallLegendsUtility:ApplyAirControl(VolleyBallLegendsUtility.AirControl.Acceleration, VolleyBallLegendsUtility.AirControl.MaxSpeedScale, _o3530)
      end
    end)
  end}, "WriteHere")
  Sections[_o3515]:Dropdown({Name = "Restriction Options", Search = false, Multi = true, Required = true, Options = {"Rotation", "Aerial"}, Default = 1, Callback = function(_o3532)
  end}, "WriteHere")
  Sections[_o3515]:Divider()
  Sections[_o3515]:Toggle({Name = "Change Serve Power", KeybindEnabled = true, Default = false, Callback = function(_o3533)
    if not _o3533 then
      Utility:RemoveMethod("InvokeServer", "Serve")
      return
    end
    Utility:UpdateMethod("InvokeServer", "Serve", 2, function()
      local _o3534 = NonomyLibrary:ReturnFeatures()
      return _o3534["Spoof_Serve_Power"]:GetValue() / 100
    end, function()
        local _o3535 = NonomyLibrary:ReturnFeatures()
        return _o3535["Change_Serve_Power"].State
      end)
  end}, "WriteHere")
  Sections[_o3515]:Slider({Name = "Serve Power", DisplayMethod = "Round", Minimum = 1, Maximum = 100, Default = 100, Callback = function(_o3536)
  end}, "Spoof_Serve_Power")
  Sections[_o3515]:Divider()
  Sections[_o3515]:Label({Text = "Adjust to your characters scale."})
  Sections[_o3515]:Toggle({Name = "No Faulty Foot", KeybindEnabled = true, Default = false, Callback = function(_o3537)
    if not _o3537 then
      Utility:KillMaidInstance("NoFaultyFoot")
      local _o3538 = Utility:GetHumanoid()
      if _o3538 and Maid.PreviousHeight then
        _o3538.HipHeight = Maid.PreviousHeight
      end
      Maid.PreviousHeight = nil
      return
    end
    Maid.PreviousHeight = Utility:GetHumanoid().HipHeight
    Maid.NoFaultyFoot = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["No_Faulty_Foot"].State do
        local _o3539 = Utility:GetHumanoid()
        if _o3539 then
          _o3539.HipHeight = NonomyLibrary:ReturnFeatures()["Scale_Height"]:GetValue()
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o3515]:Slider({Name = "Scale Height", DisplayMethod = "Round", Minimum = 1, Maximum = 15, Default = 5, Callback = function(_o3540)
  end}, "WriteHere")
end
_o3456["Games/Volleyball Legends/Features/Silent Aim.lua"] = function(...)
  local _o3541 = "Silent Aim"
  Sections[_o3541]:Toggle({Name = "Enable Silent Hit", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o3542)
    if not _o3542 then
      Utility:KillMaidInstance("SilentHit")
      return
    end
    Maid.SilentHit = task.spawn(function()
      local _o3543 = 0
      while NonomyLibrary:ReturnFeatures()["Enable_Silent_Hit"].State do
        local _o3544, _o3545, _o3546, _o3547 = NonomyLibrary:ReturnFeatures(), VolleyBallLegendsUtility:GetBall(true), Utility:GetHumanoidRootPart(), Utility:GetHumanoid()
        if _o3545 and _o3546 and _o3547 and Utility:GetPlayer():GetAttribute("Gameplay_InGame") and Services.ReplicatedStorage:GetAttribute("IsBallInPlay") and os.clock() - _o3543 >= _o3544["Silent_Hit_Cooldown"]:GetValue() then
          local _o3548, _o3549 = _o3544["Silent_Hit_Reach"]:GetValue(), _o3544["Silent_Hit_Move"]:GetSelected()
          if _o3549 == "Auto" then
            _o3549 = VolleyBallLegendsUtility:GetHitMove(_o3545.Position, _o3546.CFrame, _o3547.FloorMaterial == Enum.Material.Air, _o3548)
          elseif not VolleyBallLegendsUtility:IsBallInMoveReach(_o3549, _o3545.Position, _o3546.CFrame, _o3548) then
            _o3549 = nil
          end
          if _o3549 then
            _o3543 = os.clock()
            VolleyBallLegendsUtility:PressMove(_o3549, true)
            task.wait(0.050000000000000003)
            VolleyBallLegendsUtility:PressMove(_o3549, false)
          end
        end
        task.wait(0.029999999999999999)
      end
    end)
  end}, "WriteHere")
  Sections[_o3541]:Divider()
  Sections[_o3541]:Slider({Name = "Silent Hit Reach", PremiumFeature = true, Default = 1, Minimum = 0, Maximum = 6, DisplayMethod = "Tenths", Callback = function(_o3550)
  end}, "WriteHere")
  Sections[_o3541]:Slider({Name = "Silent Hit Cooldown", PremiumFeature = true, Default = 0.59999999999999998, Minimum = 0.20000000000000001, Maximum = 2, DisplayMethod = "Tenths", Callback = function(_o3551)
  end}, "WriteHere")
  Sections[_o3541]:Dropdown({Name = "Silent Hit Move", PremiumFeature = true, Multi = false, Required = true, Options = {"Auto", "Bump", "Set", "Spike", "JumpSet"}, Default = 1, Callback = function(_o3552)
  end}, "WriteHere")
end
_o3456["Games/Volleyball Legends/Features/Stat Modifier.lua"] = function(...)
  local _o3553 = "Stat Modifier"
  Sections[_o3553]:SubLabel({Name = "Stats may be customized via Slider Editor."})
  Sections[_o3553]:Toggle({Name = "Change Stats", KeybindEnabled = true, Default = false, Callback = function(_o3554)
    if not _o3554 then
      Utility:KillMaidInstance("ChangeStats")
      if Maid.PreviousStatValues then
        for _o3555, _o3556 in pairs(Maid.PreviousStatValues) do
          VolleyBallLegendsUtility:SetPlayerAttribute(_o3555, _o3556)
        end
        Maid.PreviousStatValues = nil
        VolleyBallLegendsUtility:RefreshCharacterMultipliers()
      end
      return
    end
    local _o3557 = {{Attribute = "Multiplier_SpikePower", Flag = "Spike_Power"}, {Attribute = "Multiplier_ServePower", Flag = "Serve_Power"}, {Attribute = "Multiplier_SetPower", Flag = "Set_Power"}, {Attribute = "Multiplier_DiveSpeed", Flag = "Dive_Speed"}, {Attribute = "Multiplier_JumpPower", Flag = "Jump_Power"}, {Attribute = "Multiplier_Speed", Flag = "Speed"}, {Attribute = "Multiplier_BlockPower", Flag = "Block_Power"}, {Attribute = "Multiplier_BumpPower", Flag = "Bump_Power"}, {Attribute = "Multiplier_TiltPower", Flag = "Tilt_Power"}}
    Maid.PreviousStatValues = {}
    for _o3558, _o3559 in ipairs(_o3557) do
      Maid.PreviousStatValues[_o3559.Attribute] = VolleyBallLegendsUtility:GetPlayerAttribute(_o3559.Attribute) or 1
    end
    Maid.ChangeStats = task.spawn(function()
      local _o3560 = ""
      while NonomyLibrary:ReturnFeatures()["Change_Stats"].State do
        for _o3561, _o3562 in ipairs(_o3557) do
          local _o3563 = NonomyLibrary:ReturnFeatures()[_o3562.Flag]:GetValue()
          VolleyBallLegendsUtility:SetPlayerAttribute(_o3562.Attribute, _o3563)
        end
        local _o3564 = NonomyLibrary:ReturnFeatures()["Speed"]:GetValue() .. "|" .. NonomyLibrary:ReturnFeatures()["Jump_Power"]:GetValue() .. "|" .. tostring(Utility:GetHumanoid())
        if _o3564 ~= _o3560 then
          _o3560 = _o3564
          VolleyBallLegendsUtility:RefreshCharacterMultipliers()
        end
        task.wait()
      end
    end)
  end}, "Change_Stats")
  Sections[_o3553]:Slider({Name = "Master Stat Multiplier", Default = 1, Minimum = 0, Maximum = 500, DisplayMethod = "Tenths", Callback = function(_o3565)
    local _o3566 = {"Spike_Power", "Serve_Power", "Set_Power", "Block_Power", "Bump_Power", "Tilt_Power"}
    for _o3567, _o3568 in ipairs(_o3566) do
      local _o3569 = NonomyLibrary:ReturnFeatures()[_o3568]
      if _o3569 then
        _o3569:UpdateValue(_o3565)
      end
    end
  end}, "WriteHere")
  Sections[_o3553]:Divider()
  Sections[_o3553]:Slider({Name = "Spike Power", Default = 1, Minimum = 0, Maximum = 500, DisplayMethod = "Tenths", Callback = function(_o3570)
  end}, "Spike_Power")
  Sections[_o3553]:Slider({Name = "Serve Power", Default = 1, Minimum = 0, Maximum = 500, DisplayMethod = "Tenths", Callback = function(_o3571)
  end}, "Serve_Power")
  Sections[_o3553]:Slider({Name = "Set Power", Default = 1, Minimum = 0, Maximum = 500, DisplayMethod = "Tenths", Callback = function(_o3572)
  end}, "Set_Power")
  Sections[_o3553]:Divider()
  Sections[_o3553]:Slider({Name = "Dive Speed", Default = 1, Minimum = 0, Maximum = 5, DisplayMethod = "Tenths", Callback = function(_o3573)
  end}, "Dive_Speed")
  Sections[_o3553]:Slider({Name = "Jump Power", Default = 1, Minimum = 0, Maximum = 5, DisplayMethod = "Tenths", Callback = function(_o3574)
  end}, "Jump_Power")
  Sections[_o3553]:Slider({Name = "Speed", Default = 1, Minimum = 0, Maximum = 1.5, DisplayMethod = "Tenths", Callback = function(_o3575)
  end}, "Speed")
  Sections[_o3553]:Divider()
  Sections[_o3553]:Slider({Name = "Block Power", Default = 1, Minimum = 0, Maximum = 500, DisplayMethod = "Tenths", Callback = function(_o3576)
  end}, "Block_Power")
  Sections[_o3553]:Slider({Name = "Bump Power", Default = 1, Minimum = 0, Maximum = 500, DisplayMethod = "Tenths", Callback = function(_o3577)
  end}, "Bump_Power")
  Sections[_o3553]:Slider({Name = "Tilt Power", Default = 1, Minimum = 0, Maximum = 500, DisplayMethod = "Tenths", Callback = function(_o3578)
  end}, "Tilt_Power")
end
_o3456["Games/Volleyball Legends/Features/Unlock All.lua"] = function(...)
  local _o3579 = "Unlock All"
  Sections[_o3579]:Toggle({Name = "Unlock All Items", KeybindEnabled = true, Default = false, Callback = function(_o3580)
    if not _o3580 then
      Utility:KillMaidInstance("UnlockAllItems")
      if Maid.UnlockAllState then
        local _o3581 = Maid.UnlockAllState
        for _o3582, _o3583 in ipairs(_o3581.Hooks) do
          VolleyBallLegendsUtility:UnhookMethod(_o3583)
        end
        VolleyBallLegendsUtility:RestoreBallSkins(_o3581.BallSkins)
        VolleyBallLegendsUtility:GetInventoryState():set(_o3581.Inventory)
        VolleyBallLegendsUtility:GetEquippedState():set(_o3581.ServerEquipped)
        VolleyBallLegendsUtility:SyncEquippedViews(_o3581.ServerEquipped)
        Utility:GetPlayer():SetAttribute("User_Title", _o3581.Title)
        pcall(VolleyBallLegendsUtility.ApplyJersey, VolleyBallLegendsUtility, _o3581.ServerEquipped.Jersey)
        Maid.UnlockAllState = nil
      end
      return
    end
    local _o3584, _o3585, _o3586, _o3587 = VolleyBallLegendsUtility:GetInventoryState(), VolleyBallLegendsUtility:GetEquippedState(), VolleyBallLegendsUtility:GetInventoryService(), require(VolleyBallLegendsUtility:GetKnit())
    local _o3588 = {Inventory = table.clone(_o3584:get()), ServerEquipped = _o3585:get(), Title = Utility:GetPlayer():GetAttribute("User_Title"), BallSkins = VolleyBallLegendsUtility:SnapshotBallSkins(), Overrides = {}, Hooks = {}}
    Maid.UnlockAllState = _o3588
    table.insert(_o3588.Hooks, VolleyBallLegendsUtility:HookMethod(_o3586, "Equip", function(_o3589, _o3590, _o3591, _o3592)
      if (_o3588.Inventory[_o3591] or 0) > 0 then
        _o3588.Overrides = VolleyBallLegendsUtility:ClearEquipOverride(_o3588.Overrides, _o3591)
        return _o3589(_o3590, _o3591, _o3592)
      end
      _o3588.Overrides = VolleyBallLegendsUtility:BuildEquipOverrides(_o3588.Overrides, _o3585:get(), _o3591, _o3592)
      return VolleyBallLegendsUtility:ResolvedPromise()
    end))
    table.insert(_o3588.Hooks, VolleyBallLegendsUtility:HookMethod(_o3586, "Use", function(_o3593, _o3594, _o3595, ...)
      local _o3596 = VolleyBallLegendsUtility:GetItem(_o3595)
      if (_o3588.Inventory[_o3595] or 0) > 0 or not _o3596 or not VolleyBallLegendsUtility.EquipSlotKeys[_o3596.Type] then
        return _o3593(_o3594, _o3595, ...)
      end
      if _o3596.Type == "ChatBubble" then
        VolleyBallLegendsUtility:ShowChatBubble(_o3595)
      end
      return VolleyBallLegendsUtility:ResolvedPromise()
    end))
    table.insert(_o3588.Hooks, VolleyBallLegendsUtility:HookMethod(require(Services.ReplicatedStorage.Tools.Jersey), "set", function(_o3597, _o3598)
      local _o3599 = _o3588.Overrides.Jersey
      if _o3599 and VolleyBallLegendsUtility:IsLocalCharacter(_o3598.Character) then
        _o3598.Id = _o3599
      end
      return _o3597(_o3598)
    end))
    table.insert(_o3588.Hooks, VolleyBallLegendsUtility:HookMethod(_o3587.GetController("EffectController"), "PlayScoreEffect", function(_o3600, _o3601, _o3602)
      local _o3603 = _o3588.Overrides.ScoreEffect
      if _o3603 and VolleyBallLegendsUtility:IsLocalCharacter(_o3602.Character) then
        _o3602.Item = VolleyBallLegendsUtility:GetItem(_o3603)
      end
      return _o3600(_o3601, _o3602)
    end))
    table.insert(_o3588.Hooks, VolleyBallLegendsUtility:HookMethod(_o3587.GetController("PlayerCardController"), "DisplayFlashCard", function(_o3604, _o3605, _o3606)
      local _o3607 = _o3588.Overrides.PlayerCard
      if _o3607 and _o3606.Player == Utility:GetPlayer() then
        _o3606.PlayerCardItemId = _o3607
      end
      return _o3604(_o3605, _o3606)
    end))
    table.insert(_o3588.Hooks, VolleyBallLegendsUtility:HookMethod(require(Services.ReplicatedFirst.Controllers.GameController.Components.Screens.WinCutscene), "play", function(_o3608, _o3609, _o3610)
      local _o3611 = _o3588.Overrides.WinScreen
      if _o3611 then
        _o3609.CutsceneId = _o3611
      end
      return _o3608(_o3609, _o3610)
    end))
    Maid.UnlockAllItems = task.spawn(function()
      local _o3612, _o3613, _o3614, _o3615 = "", nil, nil, nil
      while NonomyLibrary:ReturnFeatures()["Unlock_All_Items"].State do
        local _o3616 = NonomyLibrary:ReturnFeatures()["Unlock_Categories"]:GetSelected()
        local _o3617 = type(_o3616) == "table" and table.concat(_o3616, "|") or tostring(_o3616)
        if _o3617 ~= _o3612 or _o3584:get() ~= _o3613 then
          _o3612 = _o3617
          _o3613 = VolleyBallLegendsUtility:BuildUnlockedInventory(_o3588.Inventory, _o3616)
          _o3584:set(_o3613)
        end
        if _o3585:get() ~= _o3614 or _o3588.Overrides ~= _o3615 then
          if _o3585:get() ~= _o3614 then
            _o3588.ServerEquipped = _o3585:get()
          end
          _o3615 = _o3588.Overrides
          _o3614 = VolleyBallLegendsUtility:MergeEquipped(_o3588.ServerEquipped, _o3615)
          _o3585:set(_o3614)
          VolleyBallLegendsUtility:SyncEquippedViews(_o3614)
          if _o3615.Ball then
            VolleyBallLegendsUtility:SetBallSkin(_o3588.BallSkins, _o3615.Ball)
          else
            VolleyBallLegendsUtility:RestoreBallSkins(_o3588.BallSkins)
          end
          if _o3615.Title ~= nil then
            Utility:GetPlayer():SetAttribute("User_Title", _o3615.Title and VolleyBallLegendsUtility:BuildTitleText(_o3615.Title) or _o3588.Title)
          end
          if _o3615.Jersey ~= nil then
            pcall(VolleyBallLegendsUtility.ApplyJersey, VolleyBallLegendsUtility, _o3614.Jersey)
          end
        end
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o3579]:Dropdown({Name = "Unlock Categories", Search = false, Multi = true, Required = true, Options = VolleyBallLegendsUtility.ItemCategoryOptions, Default = VolleyBallLegendsUtility.ItemCategoryOptions, Callback = function(_o3618)
  end}, "WriteHere")
end
_o3456["Games/Volleyball Legends/Library/VolleyBallLegendsUtility.lua"] = function(...)
  local _o3619 = {}
  _o3619.BallPrefix = "CLIENT_BALL_"
  _o3619.RarityValues = {Common = 5, Rare = 4, Epic = 3, Legendary = 2, Godly = 1, Secret = 0, Ultra = -1, Evo = -2}
  _o3619.RarityOptions = {"Rare", "Epic", "Legendary", "Godly", "Secret", "Ultra", "Evo"}
  _o3619.MoveKeys = {Set = Enum.KeyCode.Q, Block = Enum.KeyCode.Q, JumpSet = Enum.KeyCode.E, Dive = Enum.KeyCode.LeftControl}
  _o3619.SpinKinds = {Style = {Controller = "StyleController", Data = "StyleData", Service = "StyleService"}, Ability = {Controller = "AbilityController", Data = "AbilityData", Service = "AbilityService"}}
  _o3619.ItemCategories = {Balls = "Ball", Cards = "PlayerCard", Emotes = "Emote", Jerseys = "Jersey", ["Chat Bubbles"] = "ChatBubble", ["Profile Art"] = "ProfileArt", ["Score Effects"] = "ScoreEffect", Titles = "Title", ["Win Screens"] = "WinScreen"}
  _o3619.ItemCategoryOptions = {"Balls", "Cards", "Emotes", "Jerseys", "Chat Bubbles", "Profile Art", "Score Effects", "Titles", "Win Screens"}
  function _o3619.GetKnit(_o3620)
    return Services.ReplicatedStorage.Packages._Index["sleitnick_knit@1.7.0"].knit
  end
  function _o3619.GetController(_o3621, _o3622)
    return require(_o3621:GetKnit()).GetController(_o3622)
  end
  function _o3619.GetRemote(_o3623, _o3624, _o3625)
    return _o3623:GetKnit().Services[_o3624].RF[_o3625]
  end
  function _o3619.GetBall(_o3626, _o3627)
    for _o3628, _o3629 in pairs(workspace:GetChildren()) do
      if _o3629:IsA("Model") and _o3629.Name:match(_o3626.BallPrefix) then
        return _o3627 and _o3629:FindFirstChildWhichIsA("BasePart") or _o3629
      end
    end
    return nil
  end
  function _o3619.SetPlayerAttribute(_o3630, _o3631, _o3632)
    Utility:GetPlayer():SetAttribute(_o3631, _o3632)
  end
  function _o3619.GetPlayerAttribute(_o3633, _o3634)
    return Utility:GetPlayer():GetAttribute(_o3634)
  end
  function _o3619.RefreshCharacterMultipliers(_o3635)
    local _o3636 = require(Services.ReplicatedStorage.Tools.Character)
    _o3636.setFromPlayerMultipliers(Utility:GetPlayer())
  end
  _o3619.AirControl = {Acceleration = 1.2, MaxSpeedScale = 1.25}
  function _o3619.IsJumping(_o3637, _o3638)
    return _o3638 ~= nil and _o3638:GetAttribute("Jumping") == true
  end
  function _o3619.ApplyAirControl(_o3639, _o3640, _o3641, _o3642)
    local _o3643 = require(Services.ReplicatedFirst.Controllers.GameController.Actions)
    _o3643.Jump.applyAirControl(_o3640, _o3641, _o3642)
  end
  function _o3619.GetActionAssemblies(_o3644, _o3645)
    local _o3646, _o3647 = {}, Services.ReplicatedStorage.Assets.HitboxesNew
    local _o3648 = _o3647.Default.Assemblies:FindFirstChild(_o3645)
    if _o3648 then
      table.insert(_o3646, _o3648)
    end
    for _o3649, _o3650 in ipairs(_o3647.BySpecial:GetChildren()) do
      local _o3651 = _o3650.Assemblies:FindFirstChild(_o3645)
      if _o3651 then
        table.insert(_o3646, _o3651)
      end
    end
    return _o3646
  end
  function _o3619.GetAssemblySize(_o3652, _o3653)
    local _o3654 = _o3653:FindFirstChild("Part")
    return _o3654 and _o3654.Size
  end
  function _o3619.SetAssemblySize(_o3655, _o3656, _o3657)
    local _o3658 = _o3656:FindFirstChild("Part")
    if not _o3658 then
      return false
    end
    _o3658.Size = _o3657
    local _o3659 = require(Services.ReplicatedStorage.Tools.Hitbox)
    local _o3660 = type(_o3659) == "table" and _o3659.Hitboxes[_o3656]
    if _o3660 then
      _o3660.Size = _o3657
    end
    return true
  end
  function _o3619.IsBallInMoveReach(_o3661, _o3662, _o3663, _o3664, _o3665)
    local _o3666 = require(Services.ReplicatedStorage.Tools.Hitbox)
    local _o3667 = type(_o3666) == "table" and _o3666.get({MoveId = _o3662})
    if not _o3667 then
      return false
    end
    local _o3668, _o3669 = (_o3664 * _o3667.Offset):PointToObjectSpace(_o3663), _o3667.Size / 2 + Vector3.new(_o3665, _o3665, _o3665)
    return math.abs(_o3668.X) <= _o3669.X and math.abs(_o3668.Y) <= _o3669.Y and math.abs(_o3668.Z) <= _o3669.Z
  end
  function _o3619.GetHitMove(_o3670, _o3671, _o3672, _o3673, _o3674)
    for _o3675, _o3676 in ipairs(_o3673 and {"Spike", "JumpSet"} or {"Bump", "Set"}) do
      if _o3670:IsBallInMoveReach(_o3676, _o3671, _o3672, _o3674) then
        return _o3676
      end
    end
    return nil
  end
  function _o3619.PressMove(_o3677, _o3678, _o3679)
    local _o3680 = _o3677.MoveKeys[_o3678]
    if _o3680 then
      VirtualInputMachine:SendKeyEvent(_o3679, _o3680, false, game)
      return
    end
    local _o3681 = Services.UserInputService:GetMouseLocation()
    VirtualInputMachine:SendMouseButtonEvent(_o3681.X, _o3681.Y, 0, _o3679, game, 1)
  end
  function _o3619.GetSpinCount(_o3682, _o3683, _o3684)
    local _o3685 = _o3682:GetController(_o3682.SpinKinds[_o3683].Controller)
    return (_o3684 and _o3685.LuckySpins or _o3685.Spins):get()
  end
  function _o3619.GetCurrentRarity(_o3686, _o3687)
    local _o3688 = _o3686:GetController(_o3686.SpinKinds[_o3687].Controller)
    return _o3688[_o3686.SpinKinds[_o3687].Data]:get().Rarity
  end
  function _o3619.GetRarityOf(_o3689, _o3690, _o3691)
    if _o3690 == "Style" then
      return require(Services.ReplicatedStorage.Content.Style):Get(_o3691).Rarity
    end
    return require(Services.ReplicatedStorage.Content.Ability[_o3691]).Rarity
  end
  function _o3619.RollSpin(_o3692, _o3693, _o3694)
    local _o3695, _o3696 = _o3692:GetRemote(_o3692.SpinKinds[_o3693].Service, "Roll"):InvokeServer(_o3694)
    if _o3695 and type(_o3696) == "table" then
      return _o3696[#_o3696]
    end
    return nil
  end
  function _o3619.GetInventoryState(_o3697)
    return _o3697:GetController("InventoryController").Inventory
  end
  _o3619.EquipSlotKeys = {Emote = "Emotes", ChatBubble = "ChatBubbles"}
  function _o3619.GetInventoryService(_o3698)
    return require(_o3698:GetKnit()).GetService("InventoryService")
  end
  function _o3619.GetEquippedState(_o3699)
    return _o3699:GetController("InventoryController").Equipped
  end
  function _o3619.ResolvedPromise(_o3700)
    return require(Services.ReplicatedStorage.Packages.Promise).resolve()
  end
  function _o3619.GetItem(_o3701, _o3702)
    return require(Services.ReplicatedStorage.Content.Item):Get(_o3702)
  end
  function _o3619.BuildEquipOverrides(_o3703, _o3704, _o3705, _o3706, _o3707)
    local _o3708 = _o3703:GetItem(_o3706)
    if not _o3708 then
      return _o3704
    end
    local _o3709, _o3710 = table.clone(_o3704), _o3703.EquipSlotKeys[_o3708.Type]
    if _o3710 then
      local _o3711 = table.clone(_o3705[_o3710] or {})
      _o3711[_o3707 or 1] = _o3706
      _o3709[_o3710] = _o3711
    else
      _o3709[_o3708.Type] = _o3705[_o3708.Type] ~= _o3706 and _o3706 or false
    end
    return _o3709
  end
  function _o3619.ClearEquipOverride(_o3712, _o3713, _o3714)
    local _o3715 = _o3712:GetItem(_o3714)
    if not _o3715 then
      return _o3713
    end
    local _o3716 = table.clone(_o3713)
    _o3716[_o3712.EquipSlotKeys[_o3715.Type] or _o3715.Type] = nil
    return _o3716
  end
  function _o3619.SyncEquippedViews(_o3717, _o3718)
    _o3717:GetEmoteState():set(_o3718.Emotes)
    local _o3719 = _o3717:GetPersistenceData().Equipped
    if _o3719 then
      _o3719:set(_o3718)
    end
  end
  function _o3619.MergeEquipped(_o3720, _o3721, _o3722)
    local _o3723 = table.clone(_o3721)
    for _o3724, _o3725 in pairs(_o3722) do
      _o3723[_o3724] = _o3725 or nil
    end
    return _o3723
  end
  function _o3619.HookMethod(_o3726, _o3727, _o3728, _o3729)
    local _o3730 = _o3727[_o3728]
    _o3727[_o3728] = function(...)
      return _o3729(_o3730, ...)
    end
    return {Target = _o3727, Name = _o3728, Original = _o3730}
  end
  function _o3619.UnhookMethod(_o3731, _o3732)
    _o3732.Target[_o3732.Name] = _o3732.Original
  end
  function _o3619.GetPersistenceData(_o3733)
    return require(Services.ReplicatedFirst.Components.Persistence).Data
  end
  function _o3619.GetEmoteState(_o3734)
    return _o3734:GetController("EmoteController").Emotes
  end
  function _o3619.ShowChatBubble(_o3735, _o3736)
    require(Services.ReplicatedFirst.Components.ChatBubble).new({Player = Utility:GetPlayer(), ItemId = _o3736})
  end
  function _o3619.IsLocalCharacter(_o3737, _o3738)
    return _o3738 ~= nil and _o3738 == Utility:GetCharacter()
  end
  function _o3619.ApplyJersey(_o3739, _o3740)
    local _o3741 = Utility:GetPlayer()
    local _o3742 = _o3741.Team
    require(Services.ReplicatedStorage.Tools.Jersey).set({Character = Utility:GetCharacter(), Player = _o3741, Id = _o3740 or "ClassicJersey", TeamName = _o3742 and _o3742.Name or nil})
  end
  function _o3619.BuildTitleText(_o3743, _o3744)
    local _o3745 = _o3743:GetItem(_o3744)
    local _o3746 = _o3745.Metadata and _o3745.Metadata.Color or Color3.new(1, 1, 1)
    return string.format("<font color='#%s'>[%s]</font>", _o3746:ToHex(), _o3745.DisplayName)
  end
  function _o3619.SnapshotBallSkins(_o3747)
    local _o3748 = {}
    for _o3749, _o3750 in ipairs(Services.ReplicatedStorage.Assets.Ball:GetChildren()) do
      if _o3750.Name ~= "UltraFastModeBall" then
        _o3748[_o3750.Name] = _o3750
      end
    end
    return _o3748
  end
  function _o3619.SetBallSkin(_o3751, _o3752, _o3753)
    local _o3754, _o3755 = Services.ReplicatedStorage.Assets.Ball, _o3752[_o3753]
    if not _o3755 then
      return false
    end
    for _o3756, _o3757 in pairs(_o3752) do
      local _o3758 = _o3754:FindFirstChild(_o3756)
      if _o3758 and _o3758 ~= _o3757 then
        _o3758:Destroy()
      end
      _o3757.Parent = nil
      local _o3759 = _o3755:Clone()
      _o3759.Name = _o3756
      _o3759.Parent = _o3754
    end
    return true
  end
  function _o3619.RestoreBallSkins(_o3760, _o3761)
    local _o3762 = Services.ReplicatedStorage.Assets.Ball
    for _o3763, _o3764 in pairs(_o3761) do
      local _o3765 = _o3762:FindFirstChild(_o3763)
      if _o3765 and _o3765 ~= _o3764 then
        _o3765:Destroy()
      end
      _o3764.Parent = _o3762
    end
  end
  function _o3619.BuildUnlockedInventory(_o3766, _o3767, _o3768)
    local _o3769, _o3770 = table.clone(_o3767), require(Services.ReplicatedStorage.Content.Item)
    if type(_o3768) == "string" then
      _o3768 = {_o3768}
    end
    for _o3771, _o3772 in ipairs(_o3768) do
      local _o3773 = _o3766.ItemCategories[_o3772]
      if _o3773 then
        for _o3774, _o3775 in pairs(_o3770:GetAllIdsFromType(_o3773)) do
          if not _o3769[_o3775] then
            _o3769[_o3775] = 1
          end
        end
      end
    end
    return _o3769
  end
  function _o3619.ClaimQuests(_o3776)
    local _o3777 = _o3776:GetRemote("QuestService", "ClaimAll")
    _o3777:InvokeServer(false)
    _o3777:InvokeServer(true)
  end
  function _o3619.ClaimLevelRewards(_o3778)
    _o3778:GetRemote("LevelService", "ClaimLevelRewards"):InvokeServer()
  end
  function _o3619.ClaimChallengeRewards(_o3779)
    local _o3780, _o3781 = _o3779:GetController("ChallengeController").ChallengesData:get(), _o3779:GetRemote("ChallengeService", "ClaimReward")
    for _o3782 = 1, _o3780.Wins or 0 do
      if _o3780.Claimed[_o3782] ~= true and not table.find(_o3780.Claimed, _o3782) then
        _o3781:InvokeServer(_o3782)
      end
    end
  end
  return _o3619
end
_o3456["Games/Volleyball Legends/Loader.lua"] = function(...)
  return function(_o3783)
    local _o3784 = {MainTabGroup = _o3783:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o3783:TabGroup({Name = "Player"}), ThirdTabGroup = _o3783:TabGroup({Name = "Universal"}), FourthTabGroup = _o3783:TabGroup({Name = "Utilities"}), FifthTabGroup = _o3783:TabGroup({Name = "Settings"})}
    local _o3785 = {Ball = _o3784.MainTabGroup:Tab({Name = "Ball", Image = "rbxassetid://132040173307146"}), Rewards = _o3784.MainTabGroup:Tab({Name = "Rewards", Image = "rbxassetid://10723396402"}), Player = _o3784.MainTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Combat = _o3784.SecondaryTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Visuals = _o3784.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o3784.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o3784.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o3784.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Teleport = _o3784.ThirdTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Server = _o3784.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o3784.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o3784.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o3784.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o3786 = {["Silent Aim"] = _o3785.Ball:Section({Side = "Right"}), ["Ball Modifier"] = _o3785.Ball:Section({Side = "Left"}), ["Stat Modifier"] = _o3785.Ball:Section({Side = "Right"}), ["Character Enhancements"] = _o3785.Rewards:Section({Side = "Left"}), ["Auto Spin"] = _o3785.Rewards:Section({Side = "Right"}), ["Auto Claim"] = _o3785.Rewards:Section({Side = "Right"}), ["Unlock All"] = _o3785.Rewards:Section({Side = "Left"}), ["Client Movement"] = _o3785.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o3785.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o3785.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Universal Aimbot"] = _o3785.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o3785.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Triggerbot"] = _o3785.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Aim Assist"] = _o3785.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Core Visuals"] = _o3785.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o3785.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o3785.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Camera Modifications"] = _o3785.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o3785.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o3785.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o3785.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o3785.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o3785.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o3785.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o3785.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o3785.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o3785.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o3785.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o3785.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o3785.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o3785.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Teleports"] = _o3785.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o3785.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Session"] = _o3785.Server:Section({Side = "Left"}), ["Server Information"] = _o3785.Server:Section({Side = "Left"}), ["Player Information"] = _o3785.Server:Section({Side = "Left"}), ["Staff Watch"] = _o3785.Server:Section({Side = "Right"}), ["Server Logs"] = _o3785.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o3785.Server:Section({Side = "Right"}), ["Developer Mode"] = _o3785.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o3785.Debug:Section({Side = "Right"}), ["Log Reports"] = _o3785.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o3785.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o3785.Settings:Section({Side = "Right"})}
    return {TabGroups = _o3784, AvailableTabs = _o3785, Sections = _o3786}
  end
end
_o3456["Games/Volleyball Legends/Pre.lua"] = function(...)
  getgenv().VolleyBallLegendsUtility = require("Games/Volleyball Legends/Library/VolleyBallLegendsUtility.lua")
end
if type(_o3454) == "function" then
  _o3454(_o3456, _o3455, _o3457, _o3458)
end
return true
