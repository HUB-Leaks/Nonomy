local _o3677 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o3678 = {}
local _o3679 = {}
local _o3680 = {["Games/BedWars/Features/Auto Shoot.lua"] = "Auto Shoot", ["Games/BedWars/Features/Bed Breaker.lua"] = "Bed Breaker", ["Games/BedWars/Features/Bed Protection.lua"] = "Bed Protection", ["Games/BedWars/Features/Damage Control.lua"] = "Damage Control", ["Games/BedWars/Features/Enhance Charge.lua"] = "Enhance Charge", ["Games/BedWars/Features/Kill Aura.lua"] = "Kill Aura", ["Games/BedWars/Features/Loot Collection.lua"] = "Loot Collection", ["Games/BedWars/Features/Ore Farming.lua"] = "Ore Farming", ["Games/BedWars/Features/Perception Options.lua"] = "Perception Options", ["Games/BedWars/Features/Player Utilities.lua"] = "Player Utilities", ["Games/BedWars/Features/Projectile Redirect.lua"] = "Projectile Redirect", ["Games/BedWars/Features/Queue Automation.lua"] = "Queue Automation", ["Games/BedWars/Features/Scaffold Builder.lua"] = "Scaffold Builder", ["Games/BedWars/Features/Shop Automation.lua"] = "Shop Automation"}
local _o3681 = {["Games/BedWars/Features/Auto Shoot.lua"] = {}, ["Games/BedWars/Features/Bed Breaker.lua"] = {}, ["Games/BedWars/Features/Bed Protection.lua"] = {}, ["Games/BedWars/Features/Damage Control.lua"] = {}, ["Games/BedWars/Features/Enhance Charge.lua"] = {}, ["Games/BedWars/Features/Kill Aura.lua"] = {}, ["Games/BedWars/Features/Loot Collection.lua"] = {}, ["Games/BedWars/Features/Ore Farming.lua"] = {}, ["Games/BedWars/Features/Perception Options.lua"] = {}, ["Games/BedWars/Features/Player Utilities.lua"] = {}, ["Games/BedWars/Features/Projectile Redirect.lua"] = {}, ["Games/BedWars/Features/Queue Automation.lua"] = {}, ["Games/BedWars/Features/Scaffold Builder.lua"] = {}, ["Games/BedWars/Features/Shop Automation.lua"] = {}}
_o3679["Games/BedWars/Addons/AimbotAddon.lua"] = function(...)
  local _o3682 = setmetatable({}, {__mode = "k"})
  local function _o3683(_o3684)
    local _o3685 = _o3682[_o3684]
    if not _o3685 then
      _o3685 = {Character = _o3684, Name = _o3684.Name}
      _o3682[_o3684] = _o3685
    end
    return _o3685
  end
  local function _o3686(_o3687)
    if typeof(_o3687) == "table" then
      return _o3687.Character
    end
    if typeof(_o3687) == "Instance" and _o3687:IsA("Player") then
      return _o3687.Character
    end
    return typeof(_o3687) == "Instance" and _o3687 or nil
  end
  local function _o3688(_o3689, _o3690, _o3691, _o3692)
    if _o3690 == "Distance" then
      return _o3692
    elseif _o3690 == "Health" then
      return BedWarsLibrary:GetEntityHealth(_o3689)
    end
    return _o3691
  end
  local function _o3693(_o3694, _o3695)
    local _o3696 = Services.Players:GetPlayerFromCharacter(_o3694)
    return _o3696 ~= nil and _o3695.TeamCheckCallback ~= nil and _o3695.TeamCheckCallback(_o3696) == true
  end
  local function _o3697(_o3698)
    local _o3699 = _o3686(_o3698)
    local _o3700 = BedWarsLibrary:GetEntityRoot(_o3699)
    return _o3700 ~= nil and BedWarsLibrary:IsPathClear(Utility:GetCamera().CFrame.Position, _o3700.Position, _o3699)
  end
  local function _o3701(_o3702, _o3703)
    local _o3704, _o3705, _o3706, _o3707 = Utility:GetCamera(), _o3702.MousePosition or AimbotLibrary.GetAimOrigin(), math.huge, nil
    for _o3708, _o3709 in ipairs(BedWarsLibrary:GetAimableEntities(_o3702.TeamCheck)) do
      local _o3710 = false
      repeat
        local _o3711 = BedWarsLibrary:GetEntityRoot(_o3709)
        if not _o3711 or _o3702.TeamCheck and _o3693(_o3709, _o3702) then
          _o3710 = true
          break
        end
        local _o3712, _o3713 = _o3704:WorldToViewportPoint(_o3711.Position)
        if not _o3713 then
          _o3710 = true
          break
        end
        local _o3714, _o3715 = (_o3705 - Vector2.new(_o3712.X, _o3712.Y)).Magnitude, (_o3711.Position - _o3704.CFrame.Position).Magnitude
        if _o3703 and _o3714 > _o3703 or _o3702.MaxDistance and _o3715 > _o3702.MaxDistance or _o3702.MinDistance and _o3715 < _o3702.MinDistance then
          _o3710 = true
          break
        end
        if (_o3702.VisibilityCheck or _o3702.WallCheck) and not _o3697(_o3709) then
          _o3710 = true
          break
        end
        local _o3716 = _o3688(_o3709, _o3702.TargetPriority, _o3714, _o3715)
        if _o3716 < _o3706 then
          _o3706 = _o3716
          _o3707 = _o3709
        end
        _o3710 = true
      until true
      if not _o3710 then
        break
      end
    end
    return _o3707 and _o3683(_o3707) or nil
  end
  return {FindTarget = function(_o3717)
    return _o3701(_o3717, _o3717.UseFOV and _o3717.FOVRadius or nil)
  end, FindAssistTarget = function(_o3718)
      return _o3701(_o3718, _o3718.AssistRadius)
    end, ValidateTarget = function(_o3719)
        local _o3720 = _o3686(_o3719)
        return _o3720 ~= nil and _o3720.Parent ~= nil and BedWarsLibrary:GetEntityRoot(_o3720) ~= nil and BedWarsLibrary:IsEntityAlive(_o3720)
      end, GetRootPart = function(_o3721)
          return BedWarsLibrary:GetEntityRoot(_o3686(_o3721))
        end, CheckVisibility = _o3697, CheckWallVisibility = _o3697}
end
_o3679["Games/BedWars/Features/Auto Shoot.lua"] = function(...)
  local _o3722 = "Auto Shoot"
  Sections[_o3722]:Toggle({Name = "Enable Auto Shoot", KeybindEnabled = true, Default = false, Callback = function(_o3723)
    if not _o3723 then
      Utility:KillMaidInstance("AutoShoot")
      Utility:KillMaidInstance("AutoShootCancel")
      return
    end
    local _o3724, _o3725 = nil, false
    Maid.AutoShootCancel = function()
      if _o3725 and _o3724 and BedWarsLibrary:IsProjectileCharging(_o3724) then
        BedWarsLibrary:CancelProjectileCharge(_o3724)
      end
    end
    Maid.AutoShoot = task.spawn(function()
      local _o3726, _o3727, _o3728, _o3729 = 0, nil, 0, 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Shoot"].State do
        local _o3730, _o3731, _o3732 = NonomyLibrary:ReturnFeatures(), BedWarsLibrary:GetHeldProjectileSource(), BedWarsLibrary:IsShootHeld()
        local _o3733 = _o3730["Auto_Shoot_Mode"]:IsSelected("Legit")
        if _o3731 and not BedWarsLibrary:IsProjectileSourceInstance(_o3724) and os.clock() - _o3726 >= 0.5 then
          _o3724 = BedWarsLibrary:FindProjectileSourceInstance()
          _o3726 = os.clock()
          _o3727 = nil
          _o3725 = false
        end
        if _o3732 then
          _o3725 = false
        end
        local _o3734, _o3735 = _o3724 ~= nil and BedWarsLibrary:IsProjectileCharging(_o3724), _o3730["Mouse_Hold_Shoot"].State
        local _o3736 = _o3731 ~= nil and _o3724 ~= nil and (_o3732 and _o3735 or not _o3732 and not _o3735 and (_o3725 or BedWarsLibrary:HasShootTarget({Mode = _o3730["Auto_Shoot_Mode"]:GetSelected(), Range = _o3730["Shoot_Range"]:GetValue(), FieldOfView = _o3730["Shoot_FOV"]:GetValue()})))
        if _o3725 and _o3734 and not _o3736 then
          BedWarsLibrary:CancelProjectileCharge(_o3724)
          _o3725 = false
        end
        if not _o3736 or not _o3734 then
          _o3727 = nil
        end
        if _o3736 and _o3734 then
          if not _o3727 then
            _o3727 = os.clock()
            _o3728 = (_o3731.maxStrengthChargeSec or 0) * _o3730["Charge_Percent"]:GetValue() / 100 / (not _o3730["Enable_Enhance_Charge"].State and 1 or _o3730["Charge_Mode"]:IsSelected("Instant") and math.huge or _o3730["Charge_Speed"]:GetValue())
            if _o3733 and not _o3732 then
              _o3728 = _o3728 + math.random() * BedWarsLibrary.InputHoldBuffer
            end
          end
          if os.clock() - _o3727 >= _o3728 then
            BedWarsLibrary:ReleaseProjectileCharge(_o3724)
            _o3727 = nil
            _o3725 = false
            _o3729 = os.clock()
          end
        elseif _o3736 and os.clock() - _o3729 >= (_o3731.fireDelaySec or 0) + BedWarsLibrary.InputHoldBuffer and (_o3732 or os.clock() - _o3729 >= _o3730["Shoot_Interval"]:GetValue()) then
          _o3725 = BedWarsLibrary:BeginProjectileCharge(_o3724) and not _o3732
        end
        task.wait(_o3736 and 0 or 0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o3722]:CheckBox({Name = "Mouse Hold Shoot", Default = true, Callback = function(_o3737)
  end}, "WriteHere")
  Sections[_o3722]:Slider({Name = "Shoot Range", DisplayMethod = "Round", Minimum = 10, Maximum = 200, Default = 80, Suffix = " studs", Callback = function(_o3738)
  end}, "WriteHere")
  Sections[_o3722]:Slider({Name = "Shoot FOV", DisplayMethod = "Degrees", Minimum = 10, Maximum = 360, Default = 90, Callback = function(_o3739)
  end}, "WriteHere")
  Sections[_o3722]:Slider({Name = "Charge Percent", DisplayMethod = "Percent", Minimum = 10, Maximum = 100, Default = 100, Callback = function(_o3740)
  end}, "WriteHere")
  Sections[_o3722]:Slider({Name = "Shoot Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.80000000000000004, Callback = function(_o3741)
  end}, "WriteHere")
  Sections[_o3722]:Dropdown({Name = "Auto Shoot Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o3742)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Features/Bed Breaker.lua"] = function(...)
  local _o3743 = "Bed Breaker"
  Sections[_o3743]:Toggle({Name = "Enable Bed Breaker", KeybindEnabled = true, Default = false, Callback = function(_o3744)
    if not _o3744 then
      Utility:KillMaidInstance("BedBreaker")
      return
    end
    if not BedWarsLibrary:GetController("BlockBreakController") then
      Utility:Notify(false, "The game's block breaker hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Bed_Breaker"]:UpdateState(false, true)
      return
    end
    Maid.BedBreaker = task.spawn(function()
      local _o3745
      while NonomyLibrary:ReturnFeatures()["Enable_Bed_Breaker"].State do
        local _o3746, _o3747, _o3748 = NonomyLibrary:ReturnFeatures(), BedWarsLibrary:GetBlockBreaker(), BedWarsLibrary:GetHead()
        if _o3747 and _o3748 then
          local _o3749 = _o3746["Breaker_Mode"]:IsSelected("Legit") and _o3746["Break_FOV"]:GetValue() or 360
          local _o3750 = BedWarsLibrary:GetClosestEnemyBed(BedWarsLibrary:GetBreakRange(_o3747, _o3746["Break_Range"]:GetValue()), _o3749)
          local _o3751 = _o3750 and BedWarsLibrary:GetBreakTarget(_o3748.Position, _o3750)
          local _o3752 = _o3751 and _o3751 ~= _o3750 and not _o3751:IsDescendantOf(_o3750)
          if not _o3751 or _o3752 and not _o3746["Break_Bed_Cover"].State then
            if _o3745 ~= nil and _o3746["Switch_Back_After_Breaking"].State then
              BedWarsLibrary:SelectHotbarSlot(_o3745)
            end
            _o3745 = nil
          else
            local _o3753 = _o3746["Auto_Switch_Tool"].State and BedWarsLibrary:EquipBreakingTool(_o3751) or nil
            if _o3753 ~= nil then
              _o3745 = _o3745 == nil and _o3753 or _o3745
            elseif BedWarsLibrary:IsBreakReady(_o3747) then
              BedWarsLibrary:HitBlock(_o3747, _o3748.Position, _o3750.Position)
            end
          end
        end
        task.wait(_o3746["Break_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o3743]:CheckBox({Name = "Break Bed Cover", Default = true, Callback = function(_o3754)
  end}, "WriteHere")
  Sections[_o3743]:CheckBox({Name = "Auto Switch Tool", Default = true, Callback = function(_o3755)
  end}, "WriteHere")
  Sections[_o3743]:CheckBox({Name = "Switch Back After Breaking", Default = true, Callback = function(_o3756)
  end}, "WriteHere")
  Sections[_o3743]:Slider({Name = "Break Range", DisplayMethod = "Tenths", Minimum = 3, Maximum = 30, Default = 14, Suffix = " studs", Callback = function(_o3757)
  end}, "WriteHere")
  Sections[_o3743]:Slider({Name = "Break FOV", DisplayMethod = "Degrees", Minimum = 30, Maximum = 360, Default = 120, Callback = function(_o3758)
  end}, "WriteHere")
  Sections[_o3743]:Slider({Name = "Break Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, Default = 0.20000000000000001, Callback = function(_o3759)
  end}, "WriteHere")
  Sections[_o3743]:Dropdown({Name = "Breaker Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o3760)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Features/Bed Protection.lua"] = function(...)
  local _o3761 = "Bed Protection"
  Sections[_o3761]:Toggle({Name = "Enable Bed Protection", KeybindEnabled = true, Default = false, Callback = function(_o3762)
    if not _o3762 then
      Utility:KillMaidInstance("BedProtection")
      return
    end
    if not BedWarsLibrary:GetController("BlockPlacementController") or not BedWarsLibrary:GetBlockEngine() then
      Utility:Notify(false, "The game's block placer hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Bed_Protection"]:UpdateState(false, true)
      return
    end
    Maid.BedProtection = task.spawn(function()
      local _o3763
      while NonomyLibrary:ReturnFeatures()["Enable_Bed_Protection"].State do
        local _o3764, _o3765, _o3766 = NonomyLibrary:ReturnFeatures(), BedWarsLibrary:GetOwnBed(), BedWarsLibrary:GetRoot()
        local _o3767, _o3768, _o3769 = _o3765 ~= nil and _o3766 ~= nil and (_o3765.Position - _o3766.Position).Magnitude <= _o3764["Protection_Range"]:GetValue(), {}, 0
        if _o3767 then
          _o3768, _o3769 = BedWarsLibrary:GetOpenCoverPositions(_o3765, _o3764["Protection_Layers"]:GetValue(), _o3766)
        end
        if #_o3768 == 0 then
          if _o3763 ~= nil and _o3764["Switch_Back_After_Placing"].State then
            BedWarsLibrary:SelectHotbarSlot(_o3763)
          end
          _o3763 = nil
          if _o3767 and _o3769 == 0 and not _o3764["Repair_Broken_Cover"].State then
            Utility:Notify(false, "Your bed is fully covered!")
            _o3764["Enable_Bed_Protection"]:UpdateState(false, true)
            return
          end
        else
          local _o3770 = BedWarsLibrary:GetBlockPlacer()
          if not _o3770 then
            local _o3771 = BedWarsLibrary:SwitchHotbarSlot(BedWarsLibrary:FindHotbarSlot("Blocks", _o3764["Protection_Block"]:GetSelected()))
            _o3763 = _o3763 == nil and _o3771 or _o3763
          elseif BedWarsLibrary:IsPlaceReady() then
            BedWarsLibrary:PlaceFirstOpenBlock(_o3770, _o3768, _o3764["Protection_Mode"]:IsSelected("Legit"))
          end
        end
        task.wait(_o3764["Protection_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o3761]:CheckBox({Name = "Repair Broken Cover", Default = true, Callback = function(_o3772)
  end}, "WriteHere")
  Sections[_o3761]:CheckBox({Name = "Switch Back After Placing", Default = true, Callback = function(_o3773)
  end}, "WriteHere")
  Sections[_o3761]:Slider({Name = "Protection Layers", DisplayMethod = "Round", Minimum = 1, Maximum = 3, Default = 1, Suffix = " layers", Callback = function(_o3774)
  end}, "WriteHere")
  Sections[_o3761]:Slider({Name = "Protection Range", DisplayMethod = "Round", Minimum = 5, Maximum = 30, Default = 12, Suffix = " studs", Callback = function(_o3775)
  end}, "WriteHere")
  Sections[_o3761]:Slider({Name = "Protection Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.29999999999999999, Callback = function(_o3776)
  end}, "WriteHere")
  Sections[_o3761]:Dropdown({Name = "Protection Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o3777)
  end}, "WriteHere")
  Sections[_o3761]:Dropdown({Name = "Protection Block", Search = false, Multi = false, Required = true, Options = {"Held Block", "Cheapest Block", "Strongest Block"}, Default = 1, Callback = function(_o3778)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Features/Damage Control.lua"] = function(...)
  local _o3779 = "Damage Control"
  Sections[_o3779]:Toggle({Name = "Enable Knockback Control", KeybindEnabled = true, Default = false, Callback = function(_o3780)
    if not _o3780 then
      Utility:KillMaidInstance("KnockbackControl")
      return
    end
    local _o3781 = BedWarsLibrary:GetKnockbackUtil()
    if not _o3781 or typeof(_o3781.applyKnockback) ~= "function" then
      Utility:Notify(false, "The game's knockback handler hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Knockback_Control"]:UpdateState(false, true)
      return
    end
    Utility:KillMaidInstance("KnockbackControl")
    local _o3782, _o3783 = _o3781.applyKnockback, nil
    Maid.KnockbackControl = function()
      if _o3781.applyKnockback == _o3783 then
        _o3781.applyKnockback = _o3782
      end
    end
    _o3783 = function(_o3784, _o3785, _o3786, _o3787, ...)
      local _o3788 = NonomyLibrary:ReturnFeatures()
      if not _o3788["Enable_Knockback_Control"].State then
        return _o3782(_o3784, _o3785, _o3786, _o3787, ...)
      end
      local _o3789, _o3790, _o3791 = pcall(BedWarsLibrary.GetKnockbackConfig, BedWarsLibrary, _o3787, {Mode = _o3788["Knockback_Mode"]:GetSelected(), Horizontal = _o3788["Horizontal_Knockback"]:GetValue(), Vertical = _o3788["Vertical_Knockback"]:GetValue(), Chance = _o3788["Knockback_Chance"]:GetValue(), Variation = _o3788["Knockback_Variation"]:GetValue()})
      if not _o3789 then
        return _o3782(_o3784, _o3785, _o3786, _o3787, ...)
      end
      if _o3791 then
        return Vector3.zero
      end
      return _o3782(_o3784, _o3785, _o3786, _o3790, ...)
    end
    _o3781.applyKnockback = _o3783
  end}, "WriteHere")
  Sections[_o3779]:Slider({Name = "Horizontal Knockback", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 50, Callback = function(_o3792)
  end}, "WriteHere")
  Sections[_o3779]:Slider({Name = "Vertical Knockback", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 75, Callback = function(_o3793)
  end}, "WriteHere")
  Sections[_o3779]:Slider({Name = "Knockback Chance", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 100, Callback = function(_o3794)
  end}, "WriteHere")
  Sections[_o3779]:Slider({Name = "Knockback Variation", DisplayMethod = "Percent", Minimum = 0, Maximum = 30, Default = 10, Callback = function(_o3795)
  end}, "WriteHere")
  Sections[_o3779]:Dropdown({Name = "Knockback Mode", Search = false, Multi = false, Required = true, Options = {"Blatant", "Legit"}, Default = 1, Callback = function(_o3796)
  end}, "WriteHere")
  Sections[_o3779]:Divider()
  Sections[_o3779]:Toggle({Name = "Enable No Fall Damage", KeybindEnabled = true, Default = false, Callback = function(_o3797)
    if not _o3797 then
      Utility:KillMaidInstance("NoFallDamage")
      return
    end
    local _o3798, _o3799, _o3800 = nil, 0, false
    Maid.NoFallDamage = Services.RunService.Heartbeat:Connect(function()
      local _o3801, _o3802, _o3803 = NonomyLibrary:ReturnFeatures(), BedWarsLibrary:GetRoot(), BedWarsLibrary:GetHumanoid()
      if not _o3802 or not _o3803 then
        return
      end
      if _o3803.FloorMaterial ~= Enum.Material.Air then
        _o3798 = nil
        _o3799 = 0
        _o3800 = false
        return
      end
      local _o3804, _o3805, _o3806 = _o3802.AssemblyLinearVelocity, _o3802.Position.Y, _o3801["Brake_Speed"]:GetValue()
      _o3798 = math.max(_o3798 or _o3805, _o3805)
      if not _o3800 and os.clock() >= _o3799 and _o3798 - _o3805 >= _o3801["Brake_Distance"]:GetValue() then
        if _o3801["Fall_Damage_Mode"]:IsSelected("Slow Fall") then
          _o3800 = true
        else
          _o3799 = os.clock() + _o3801["Brake_Time"]:GetValue()
        end
      end
      if _o3800 or os.clock() < _o3799 then
        _o3798 = _o3805
        if _o3804.Y < -_o3806 then
          _o3802.AssemblyLinearVelocity = Vector3.new(_o3804.X, -_o3806, _o3804.Z)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o3779]:Slider({Name = "Brake Distance", DisplayMethod = "Round", Minimum = 5, Maximum = 20, Default = 15, Suffix = " studs", Callback = function(_o3807)
  end}, "WriteHere")
  Sections[_o3779]:Slider({Name = "Brake Time", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.59999999999999998, Callback = function(_o3808)
  end}, "WriteHere")
  Sections[_o3779]:Slider({Name = "Brake Speed", DisplayMethod = "Round", Minimum = 1, Maximum = 15, Default = 5, Suffix = " studs/s", Callback = function(_o3809)
  end}, "WriteHere")
  Sections[_o3779]:Dropdown({Name = "Fall Damage Mode", Search = false, Multi = false, Required = true, Options = {"Pulse", "Slow Fall"}, Default = 1, Callback = function(_o3810)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Features/Enhance Charge.lua"] = function(...)
  local _o3811 = "Enhance Charge"
  Sections[_o3811]:Toggle({Name = "Enable Enhance Charge", KeybindEnabled = true, Default = false, Callback = function(_o3812)
    if not _o3812 then
      Utility:KillMaidInstance("EnhanceCharge")
      return
    end
    local _o3813 = BedWarsLibrary:GetController("ProjectileController")
    if not _o3813 or typeof(_o3813.calculateImportantLaunchValues) ~= "function" then
      Utility:Notify(false, "The game's projectile controller hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Enhance_Charge"]:UpdateState(false, true)
      return
    end
    Maid.EnhanceCharge = function()
      Utility:HookField(_o3813, "calculateImportantLaunchValues", "BedWarsEnhanceCharge", nil)
    end
    Utility:HookField(_o3813, "calculateImportantLaunchValues", "BedWarsEnhanceCharge", function(_o3814, _o3815, _o3816, _o3817, ...)
      local _o3818 = NonomyLibrary:ReturnFeatures()
      if not _o3818["Enable_Enhance_Charge"].State then
        return _o3814(_o3815, _o3816, _o3817, ...)
      end
      local _o3819, _o3820 = BedWarsLibrary:GetScaledCharge(_o3816, _o3818["Charge_Mode"]:IsSelected("Instant") and math.huge or _o3818["Charge_Speed"]:GetValue())
      if not _o3819 then
        return _o3814(_o3815, _o3816, _o3817, ...)
      end
      local _o3821, _o3822 = _o3816.drawDurationSeconds, _o3816.velocityMultiplier
      _o3816.drawDurationSeconds, _o3816.velocityMultiplier = _o3819, _o3820
      local _o3823, _o3824 = pcall(_o3814, _o3815, _o3816, _o3817, ...)
      _o3816.drawDurationSeconds, _o3816.velocityMultiplier = _o3821, _o3822
      if not _o3823 then
        error(_o3824, 0)
      end
      return _o3824
    end)
  end}, "WriteHere")
  Sections[_o3811]:Slider({Name = "Charge Speed", DisplayMethod = "Tenths", Minimum = 1, Maximum = 20, Default = 3, Suffix = "x", Callback = function(_o3825)
  end}, "WriteHere")
  Sections[_o3811]:Dropdown({Name = "Charge Mode", Search = false, Multi = false, Required = true, Options = {"Multiple", "Instant"}, Default = 1, Callback = function(_o3826)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Features/Kill Aura.lua"] = function(...)
  local _o3827 = "Kill Aura"
  Sections[_o3827]:Toggle({Name = "Enable Kill Aura", KeybindEnabled = true, Default = false, Callback = function(_o3828)
    if not _o3828 then
      Utility:KillMaidInstance("KillAura")
      return
    end
    if not BedWarsLibrary:GetController("SwordController") then
      Utility:Notify(false, "The game's sword controller hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Kill_Aura"]:UpdateState(false, true)
      return
    end
    Maid.KillAura = task.spawn(function()
      local _o3829, _o3830, _o3831, _o3832, _o3833 = {}, {}, nil, 0, 0
      while NonomyLibrary:ReturnFeatures()["Enable_Kill_Aura"].State do
        local _o3834, _o3835, _o3836 = NonomyLibrary:ReturnFeatures(), BedWarsLibrary:GetController("SwordController"), BedWarsLibrary:GetRoot()
        local _o3837 = _o3834["Attack_Interval"]:GetValue()
        local _o3838, _o3839 = _o3837, nil
        if _o3835 and _o3836 then
          local _o3840, _o3841 = _o3834["Aura_Mode"]:IsSelected("Legit"), BedWarsLibrary:GetHeldSword(_o3835)
          local _o3842 = {Range = math.min(_o3834["Aura_Range"]:GetValue(), BedWarsLibrary:GetSwordRange(_o3841) + BedWarsLibrary.SwordRangeAllowance), FieldOfView = 360, Priority = _o3834["Aura_Target_Priority"]:GetSelected(), Players = _o3834["Aura_Targets"]:IsSelected("Players"), Others = _o3834["Aura_Targets"]:IsSelected("Dummies"), RequireSight = _o3840, TeamCheck = _o3834["Aura_Team_Check"].State}
          local _o3843 = BedWarsLibrary:GetReadyTargets(BedWarsLibrary:GetTargets(_o3842), _o3829, _o3840 and _o3834["Aura_Reaction_Delay"]:GetValue() or 0)
          local _o3844 = _o3843[1]
          if _o3831 and os.clock() - _o3831.At >= BedWarsLibrary.HitConfirmWindow then
            _o3832 = BedWarsLibrary:HasHitLanded(_o3831) and 0 or _o3832 + 1
            _o3831 = nil
            if _o3832 >= BedWarsLibrary.HitConfirmLimit then
              _o3839 = "Kill Aura is sending hits, but the server isn't counting them!"
            end
          end
          if not _o3844 then
            _o3839 = _o3839 or BedWarsLibrary:GetSkippedTargetProblem(_o3842)
          elseif not _o3841 then
            if _o3834["Equip_Weapon"].State then
              BedWarsLibrary:EquipCategory("Sword")
            end
          elseif BedWarsLibrary:GetSwingCooldown(_o3835, _o3841) <= 0 and os.clock() - _o3833 >= _o3837 and BedWarsLibrary:HasRemoteBudget("SwordHit") then
            _o3835.lastAttack = Services.Workspace:GetServerTimeNow()
            _o3833 = os.clock()
            if not _o3840 or math.random(1, 100) <= _o3834["Aura_Hit_Chance"]:GetValue() then
              if BedWarsLibrary:SendSwordHits(_o3835, _o3843, _o3840 and 1 or _o3834["Max_Targets"]:GetValue()) > 0 and not _o3831 then
                _o3831 = BedWarsLibrary:GetDamageMark(_o3844)
              end
            end
            if _o3840 then
              task.spawn(BedWarsLibrary.PlaySwordSwing, BedWarsLibrary, _o3835, _o3841)
            end
          end
          if _o3844 and _o3841 then
            _o3838 = math.max(BedWarsLibrary:GetSwingCooldown(_o3835, _o3841), _o3833 + _o3837 - os.clock(), 0)
          end
        end
        if _o3839 and not _o3830[_o3839] then
          _o3830[_o3839] = true
          Utility:Notify(false, _o3839)
        end
        task.wait(_o3838)
      end
    end)
  end}, "WriteHere")
  Sections[_o3827]:CheckBox({Name = "Aura Team Check", Default = true, Callback = function(_o3845)
  end}, "WriteHere")
  Sections[_o3827]:CheckBox({Name = "Equip Weapon", Default = true, Callback = function(_o3846)
  end}, "WriteHere")
  Sections[_o3827]:Slider({Name = "Aura Range", DisplayMethod = "Tenths", Minimum = 3, Maximum = 22, Default = 12, Suffix = " studs", Callback = function(_o3847)
  end}, "WriteHere")
  Sections[_o3827]:Slider({Name = "Max Targets", DisplayMethod = "Round", Minimum = 1, Maximum = 10, Default = 1, Callback = function(_o3848)
  end}, "WriteHere")
  Sections[_o3827]:Slider({Name = "Aura Hit Chance", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 100, Callback = function(_o3849)
  end}, "WriteHere")
  Sections[_o3827]:Slider({Name = "Attack Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, Default = 0.10000000000000001, Callback = function(_o3850)
  end}, "WriteHere")
  Sections[_o3827]:Slider({Name = "Aura Reaction Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 0.5, Default = 0.10000000000000001, Callback = function(_o3851)
  end}, "WriteHere")
  Sections[_o3827]:Dropdown({Name = "Aura Targets", Search = false, Multi = true, Required = false, Options = {"Players", "Dummies"}, Default = {"Players", "Dummies"}, Callback = function(_o3852)
  end}, "WriteHere")
  Sections[_o3827]:Dropdown({Name = "Aura Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o3853)
  end}, "WriteHere")
  Sections[_o3827]:Dropdown({Name = "Aura Target Priority", Search = false, Multi = false, Required = true, Options = {"Closest", "Lowest Health"}, Default = 1, Callback = function(_o3854)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Features/Loot Collection.lua"] = function(...)
  local _o3855 = "Loot Collection"
  Sections[_o3855]:Toggle({Name = "Enable Auto Pickup", KeybindEnabled = true, Default = false, Callback = function(_o3856)
    if not _o3856 then
      Utility:KillMaidInstance("AutoPickup")
      return
    end
    if not BedWarsLibrary:GetNetClient("PickupItemDrop") then
      Utility:Notify(false, "The game's pickup remote hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Pickup"]:UpdateState(false, true)
      return
    end
    Maid.AutoPickup = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Pickup"].State do
        local _o3857 = NonomyLibrary:ReturnFeatures()
        BedWarsLibrary:PickupNearbyDrops({Range = _o3857["Pickup_Range"]:GetValue(), MaxDrops = _o3857["Pickup_Mode"]:IsSelected("Legit") and 1 or BedWarsLibrary.PickupBatchSize, SkipFull = _o3857["Skip_Full_Stacks"].State})
        task.wait(_o3857["Pickup_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o3855]:CheckBox({Name = "Skip Full Stacks", Default = true, Callback = function(_o3858)
  end}, "WriteHere")
  Sections[_o3855]:Slider({Name = "Pickup Range", DisplayMethod = "Round", Minimum = 1, Maximum = 30, Default = 8, Suffix = " studs", Callback = function(_o3859)
  end}, "WriteHere")
  Sections[_o3855]:Slider({Name = "Pickup Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.29999999999999999, Callback = function(_o3860)
  end}, "WriteHere")
  Sections[_o3855]:Dropdown({Name = "Pickup Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o3861)
  end}, "WriteHere")
  Sections[_o3855]:Divider()
  Sections[_o3855]:Toggle({Name = "Enable Chest Stealer", KeybindEnabled = true, Default = false, Callback = function(_o3862)
    if not _o3862 then
      Utility:KillMaidInstance("ChestStealer")
      return
    end
    if not BedWarsLibrary:GetNetClient("ChestGetItem", "Inventory") then
      Utility:Notify(false, "The game's chest remote hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Chest_Stealer"]:UpdateState(false, true)
      return
    end
    Maid.ChestStealer = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Chest_Stealer"].State do
        local _o3863 = NonomyLibrary:ReturnFeatures()
        BedWarsLibrary:StealNearestChest({Mode = _o3863["Stealer_Mode"]:GetSelected(), Range = _o3863["Steal_Range"]:GetValue(), Delay = _o3863["Steal_Delay"]:GetValue(), Close = _o3863["Close_Chest_After"].State})
        task.wait(_o3863["Stealer_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o3855]:CheckBox({Name = "Close Chest After", Default = true, Callback = function(_o3864)
  end}, "WriteHere")
  Sections[_o3855]:Slider({Name = "Steal Range", DisplayMethod = "Round", Minimum = 5, Maximum = 20, Default = 10, Suffix = " studs", Callback = function(_o3865)
  end}, "WriteHere")
  Sections[_o3855]:Slider({Name = "Steal Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, Default = 0.20000000000000001, Callback = function(_o3866)
  end}, "WriteHere")
  Sections[_o3855]:Slider({Name = "Stealer Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 1, Callback = function(_o3867)
  end}, "WriteHere")
  Sections[_o3855]:Dropdown({Name = "Stealer Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o3868)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Features/Ore Farming.lua"] = function(...)
  local _o3869 = "Ore Farming"
  Sections[_o3869]:Toggle({Name = "Enable Ore Farming", KeybindEnabled = true, Default = false, Callback = function(_o3870)
    if not _o3870 then
      Utility:KillMaidInstance("OreFarming")
      return
    end
    if not BedWarsLibrary:GetController("BlockPlacementController") or not BedWarsLibrary:GetBlockEngine() then
      Utility:Notify(false, "The game's block placer hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Ore_Farming"]:UpdateState(false, true)
      return
    end
    local _o3871, _o3872, _o3873, _o3874, _o3875, _o3876, _o3877, _o3878, _o3879, _o3880, _o3881, _o3882, _o3883 = nil, false, false, 0, nil, 0, nil, nil, nil, 0, false, nil, nil
    Utility:KillMaidInstance("OreFarming")
    Maid.OreFarming = function()
      local _o3884 = BedWarsLibrary:GetHumanoid()
      Services.RunService:UnbindFromRenderStep("NonomyOreFarming")
      if _o3884 then
        _o3884:Move(Vector3.zero, false)
      end
    end
    Services.RunService:BindToRenderStep("NonomyOreFarming", Enum.RenderPriority.Character.Value + 1, function()
      local _o3885, _o3886, _o3887 = NonomyLibrary:ReturnFeatures(), BedWarsLibrary:GetRoot(), BedWarsLibrary:GetHumanoid()
      local _o3888, _o3889 = BedWarsLibrary:GetOreGenerators(_o3885["Farm_Ores"]:GetOptions()), nil
      if _o3886 and _o3887 and #_o3888 == 0 then
        _o3889 = "Couldn't find any of the selected generators!"
      elseif _o3886 and _o3887 then
        if _o3873 and os.clock() >= _o3874 or not BedWarsLibrary:IsOreTargetValid(_o3871, _o3888) then
          local _o3890 = BedWarsLibrary:PickOreGenerator(_o3888, _o3886, _o3885["Generator_Choice"]:GetSelected())
          if not _o3871 or _o3890.Instance ~= _o3871.Instance then
            _o3872 = false
            _o3877 = nil
          end
          _o3871 = _o3890
          _o3874 = os.clock() + BedWarsLibrary.OreRepickInterval
        end
        local _o3891, _o3892, _o3893 = _o3885["Farm_Mode"]:IsSelected("Blatant"), _o3885["Stop_Distance"]:GetValue(), ((_o3871.Position - _o3886.Position) * Vector3.new(1, 0, 1)).Magnitude
        _o3873 = false
        if _o3891 and _o3893 > _o3892 + 2 then
          _o3872 = false
        end
        if _o3891 and not _o3872 then
          local _o3894 = os.clock()
          _o3872 = BedWarsLibrary:StepRootToward(_o3871.Position + Vector3.new(0, BedWarsLibrary.OreArrivalLift, 0), _o3885["Travel_Method"]:IsSelected("Teleport"), _o3885["Travel_Speed"]:GetValue(), math.min(_o3894 - (_o3875 or _o3894), BedWarsLibrary.TravelMaxStep), _o3885["Cruise_Height"]:GetValue())
          _o3875 = _o3894
        elseif not _o3891 and _o3893 > _o3892 then
          local _o3895, _o3896 = ((_o3871.Position - _o3886.Position) * Vector3.new(1, 0, 1)).Unit, BedWarsLibrary:GetWalkParams()
          local _o3897, _o3898 = BedWarsLibrary:IsWalkBlocked(_o3886, _o3887, _o3895, _o3896), _o3885["Bridge_Block"]:GetSelected()
          _o3887:Move(_o3895, false)
          _o3879 = _o3897 and (_o3879 or os.clock()) or nil
          if _o3897 and _o3887.FloorMaterial ~= Enum.Material.Air then
            _o3887.Jump = true
          end
          local _o3899 = _o3879 ~= nil and os.clock() - _o3879 >= BedWarsLibrary.WalkTowerDelay
          if _o3899 or not BedWarsLibrary:HasGroundAhead(_o3886, _o3887, _o3895, _o3885["Safe_Drop"]:GetValue(), _o3896) then
            local _o3900 = BedWarsLibrary:GetBlockPlacer()
            if not _o3900 and not BedWarsLibrary:FindHotbarSlot("Blocks", _o3898) then
              _o3889 = "Ore Farming needs blocks in your hotbar to bridge!"
            elseif not _o3900 then
              BedWarsLibrary:EquipCategory("Blocks", _o3898)
            elseif not _o3881 and os.clock() >= _o3880 and BedWarsLibrary:IsPlaceReady() then
              local _o3901, _o3902 = nil, _o3885["Bridge_Interval"]:GetValue()
              _o3901, _o3882 = BedWarsLibrary:GetScaffoldTargets(1, _o3899, _o3882, true)
              _o3881 = true
              task.spawn(function()
                if BedWarsLibrary:PlaceFirstOpenBlock(_o3900, _o3901, true) then
                  _o3880 = os.clock() + _o3902 * (1 + math.random() * BedWarsLibrary.PlaceJitter)
                end
                _o3881 = false
              end)
            end
          end
          if not _o3877 or (_o3886.Position - _o3878).Magnitude >= BedWarsLibrary.StuckProgress then
            _o3877 = os.clock()
            _o3878 = _o3886.Position
          elseif not _o3889 and os.clock() - _o3877 >= BedWarsLibrary.StuckTimeout then
            _o3889 = "Ore Farming got stuck, move it along a bit!"
          end
        else
          _o3873 = true
          _o3875 = nil
          _o3877 = nil
          _o3887:Move(Vector3.zero, false)
          if _o3891 and os.clock() >= _o3876 then
            _o3876 = os.clock() + BedWarsLibrary.PickupAttemptCooldown
            BedWarsLibrary:PickupNearbyDrops({Range = _o3885["Farm_Pickup_Range"]:GetValue(), MaxDrops = BedWarsLibrary.PickupBatchSize, SkipFull = false})
          end
        end
      end
      if _o3889 ~= _o3883 then
        _o3883 = _o3889
        if _o3889 then
          Utility:Notify(false, _o3889)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o3869]:Button({Name = "Test Blatant Travel", Callback = function()
    local _o3903, _o3904 = NonomyLibrary:ReturnFeatures(), BedWarsLibrary:GetRoot()
    if not _o3904 then
      Utility:Notify(false, "Your character hasn't loaded yet!")
      return
    end
    local _o3905 = BedWarsLibrary:FindTravelTestSpot(_o3904)
    if not _o3905 then
      Utility:Notify(false, "Couldn't find safe ground nearby to test on!")
      return
    end
    local _o3906 = os.clock()
    local _o3907 = _o3906
    while os.clock() - _o3906 < BedWarsLibrary.TravelTestTimeout do
      local _o3908 = os.clock()
      if BedWarsLibrary:StepRootToward(_o3905, _o3903["Travel_Method"]:IsSelected("Teleport"), _o3903["Travel_Speed"]:GetValue(), math.min(_o3908 - _o3907, BedWarsLibrary.TravelMaxStep), _o3903["Cruise_Height"]:GetValue()) then
        break
      end
      _o3907 = _o3908
      Services.RunService.PreSimulation:Wait()
    end
    task.wait(BedWarsLibrary.TravelTestWait)
    local _o3909 = BedWarsLibrary:GetRoot()
    if _o3909 and (_o3909.Position - _o3905).Magnitude <= BedWarsLibrary.TravelTestTolerance then
      Utility:Notify(false, "Travel worked, the server didn't pull you back!")
    else
      Utility:Notify(false, "The server pulled you back, so Blatant travel won't work at this speed!")
    end
  end}, "WriteHere")
  Sections[_o3869]:Slider({Name = "Stop Distance", DisplayMethod = "Round", Minimum = 2, Maximum = 8, Default = 3, Suffix = " studs", Callback = function(_o3910)
  end}, "WriteHere")
  Sections[_o3869]:Slider({Name = "Safe Drop", DisplayMethod = "Round", Minimum = 3, Maximum = 30, Default = 9, Suffix = " studs", Callback = function(_o3911)
  end}, "WriteHere")
  Sections[_o3869]:Slider({Name = "Bridge Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 0.5, Default = 0.10000000000000001, Callback = function(_o3912)
  end}, "WriteHere")
  Sections[_o3869]:Slider({Name = "Travel Speed", DisplayMethod = "Round", Minimum = 10, Maximum = 150, Default = 30, Suffix = " studs/s", Callback = function(_o3913)
  end}, "WriteHere")
  Sections[_o3869]:Slider({Name = "Cruise Height", DisplayMethod = "Round", Minimum = 0, Maximum = 30, Default = 6, Suffix = " studs", Callback = function(_o3914)
  end}, "WriteHere")
  Sections[_o3869]:Slider({Name = "Farm Pickup Range", DisplayMethod = "Round", Minimum = 4, Maximum = 20, Default = 10, Suffix = " studs", Callback = function(_o3915)
  end}, "WriteHere")
  Sections[_o3869]:Dropdown({Name = "Farm Ores", Search = false, Multi = true, Required = false, Options = {"Diamond", "Emerald"}, Default = {"Diamond", "Emerald"}, Callback = function(_o3916)
  end}, "WriteHere")
  Sections[_o3869]:Dropdown({Name = "Generator Choice", Search = false, Multi = false, Required = true, Options = {"Closest", "Most Drops", "Safest"}, Default = 1, Callback = function(_o3917)
  end}, "WriteHere")
  Sections[_o3869]:Dropdown({Name = "Bridge Block", Search = false, Multi = false, Required = true, Options = {"Cheapest Block", "Strongest Block"}, Default = 1, Callback = function(_o3918)
  end}, "WriteHere")
  Sections[_o3869]:Dropdown({Name = "Travel Method", Search = false, Multi = false, Required = true, Options = {"Tween", "Teleport"}, Default = 1, Callback = function(_o3919)
  end}, "WriteHere")
  Sections[_o3869]:Dropdown({Name = "Farm Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o3920)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Features/Perception Options.lua"] = function(...)
  local _o3921 = "Perception Options"
  Sections[_o3921]:Toggle({Name = "Enable Bed ESP", KeybindEnabled = true, Default = false, Callback = function(_o3922)
    if not _o3922 then
      Utility:KillMaidInstance("BedESP")
      Utility:KillMaidInstance("BedESPController")
      return
    end
    Maid.BedESP = task.spawn(function()
      local _o3923
      while NonomyLibrary:ReturnFeatures()["Enable_Bed_ESP"].State do
        local _o3924 = NonomyLibrary:ReturnFeatures()
        local _o3925 = _o3924["Show_Bed_Distance"].State
        if _o3925 ~= _o3923 then
          local _o3926, _o3927 = nil, 0
          _o3923 = _o3925
          Utility:KillMaidInstance("BedESPController")
          local _o3933 = PerceptionLibrary.AddEntityFolder(Services.Workspace, "BedWarsBeds", {ShowName = true, ShowDistance = _o3925, ShowChams = true, DefaultESPColor = _o3924["Bed_ESP_Color"].Color}, {ConfirmTarget = function(_o3928)
            return _o3928:IsA("BasePart") and Services.CollectionService:HasTag(_o3928, "bed")
          end, GetPosition = function(_o3929)
              local _o3930 = NonomyLibrary:ReturnFeatures()
              if os.clock() - _o3927 >= 0.10000000000000001 then
                _o3926 = BedWarsLibrary:GetRoot()
                _o3927 = os.clock()
              end
              if _o3930["Hide_Own_Bed"].State and BedWarsLibrary:IsOwnBed(_o3929) then
                return nil
              end
              if _o3926 and (_o3926.Position - _o3929.Position).Magnitude > _o3930["Bed_ESP_Distance"]:GetValue() then
                return nil
              end
              return _o3929.Position
            end, GetName = function(_o3931)
                return BedWarsLibrary:GetBedName(_o3931)
              end, GetEntityColor = function(_o3932)
                  return NonomyLibrary:ReturnFeatures()["Bed_ESP_Color"].Color
                end})
          Maid.BedESPController = _o3933 and _o3933.Disable or nil
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o3921]:CheckBox({Name = "Show Bed Distance", Default = true, Callback = function(_o3934)
  end}, "WriteHere")
  Sections[_o3921]:CheckBox({Name = "Hide Own Bed", Default = true, Callback = function(_o3935)
  end}, "WriteHere")
  Sections[_o3921]:Slider({Name = "Bed ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 2000, Default = 1000, Suffix = " studs", Callback = function(_o3936)
  end}, "WriteHere")
  Sections[_o3921]:ColorPicker({Name = "Bed ESP Color", Default = Color3.fromRGB(255, 85, 85), Callback = function(_o3937)
  end}, "WriteHere")
  Sections[_o3921]:Divider()
  Sections[_o3921]:Toggle({Name = "Enable Drop ESP", KeybindEnabled = true, Default = false, Callback = function(_o3938)
    if not _o3938 then
      Utility:KillMaidInstance("DropESP")
      Utility:KillMaidInstance("DropESPController")
      return
    end
    Maid.DropESP = task.spawn(function()
      local _o3939, _o3940
      while NonomyLibrary:ReturnFeatures()["Enable_Drop_ESP"].State do
        local _o3941, _o3942 = NonomyLibrary:ReturnFeatures(), Services.Workspace:FindFirstChild("ItemDrops")
        local _o3943 = _o3941["Show_Drop_Distance"].State
        if _o3942 ~= _o3939 or _o3943 ~= _o3940 then
          local _o3944, _o3945, _o3946 = nil, 0, nil
          _o3939 = _o3942
          _o3940 = _o3943
          Utility:KillMaidInstance("DropESPController")
          if _o3942 then
            _o3946 = PerceptionLibrary.AddEntityFolder(_o3942, "BedWarsDrops", {ShowName = true, ShowDistance = _o3943, ShowBoxes = true, DefaultESPColor = _o3941["Drop_ESP_Color"].Color}, {ConfirmTarget = function(_o3947)
              return _o3947:IsA("BasePart") or _o3947:IsA("Model")
            end, GetPosition = function(_o3948)
                if os.clock() - _o3945 >= 0.10000000000000001 then
                  _o3944 = BedWarsLibrary:GetRoot()
                  _o3945 = os.clock()
                end
                local _o3949 = _o3948.Parent and BedWarsLibrary:GetInstancePosition(_o3948)
                if not _o3949 or _o3944 and (_o3944.Position - _o3949).Magnitude > NonomyLibrary:ReturnFeatures()["Drop_ESP_Distance"]:GetValue() then
                  return nil
                end
                return _o3949
              end, GetName = function(_o3950)
                  return BedWarsLibrary:GetDropName(_o3950)
                end, GetEntityColor = function(_o3951)
                    return NonomyLibrary:ReturnFeatures()["Drop_ESP_Color"].Color
                  end})
          end
          Maid.DropESPController = _o3946 and _o3946.Disable or nil
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o3921]:CheckBox({Name = "Show Drop Distance", Default = true, Callback = function(_o3952)
  end}, "WriteHere")
  Sections[_o3921]:Slider({Name = "Drop ESP Distance", DisplayMethod = "Round", Minimum = 25, Maximum = 1000, Default = 300, Suffix = " studs", Callback = function(_o3953)
  end}, "WriteHere")
  Sections[_o3921]:ColorPicker({Name = "Drop ESP Color", Default = Color3.fromRGB(85, 200, 255), Callback = function(_o3954)
  end}, "WriteHere")
  Sections[_o3921]:Divider()
  Sections[_o3921]:Toggle({Name = "Enable World ESP", KeybindEnabled = true, Default = false, Callback = function(_o3955)
    if not _o3955 then
      Utility:KillMaidInstance("WorldESP")
      Utility:KillMaidInstance("WorldESPController")
      return
    end
    Maid.WorldESP = task.spawn(function()
      local _o3956
      while NonomyLibrary:ReturnFeatures()["Enable_World_ESP"].State do
        local _o3957 = NonomyLibrary:ReturnFeatures()
        local _o3958 = _o3957["Show_World_Distance"].State
        if _o3958 ~= _o3956 then
          _o3956 = _o3958
          Utility:KillMaidInstance("WorldESPController")
          local _o3962 = PerceptionLibrary.AddEntityFolder(function()
            local _o3959 = NonomyLibrary:ReturnFeatures()
            return BedWarsLibrary:GetWorldObjects(_o3959["World_ESP_Types"]:GetOptions(), _o3959["World_ESP_Distance"]:GetValue())
          end, "BedWarsWorld", {ShowName = true, ShowDistance = _o3958, DefaultESPColor = _o3957["World_ESP_Color"].Color, Update = {UpdateInterval = 1}}, {GetPosition = function(_o3960)
              return _o3960.Position
            end, GetEntityColor = function(_o3961)
                return NonomyLibrary:ReturnFeatures()["World_ESP_Color"].Color
              end})
          Maid.WorldESPController = _o3962 and _o3962.Disable or nil
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o3921]:CheckBox({Name = "Show World Distance", Default = true, Callback = function(_o3963)
  end}, "WriteHere")
  Sections[_o3921]:Slider({Name = "World ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 2000, Default = 600, Suffix = " studs", Callback = function(_o3964)
  end}, "WriteHere")
  Sections[_o3921]:Dropdown({Name = "World ESP Types", Search = false, Multi = true, Required = false, Options = {"Generators", "Item Shops", "Upgrade Shops", "Team Crates"}, Default = {"Generators", "Item Shops", "Upgrade Shops", "Team Crates"}, Callback = function(_o3965)
  end}, "WriteHere")
  Sections[_o3921]:ColorPicker({Name = "World ESP Color", Default = Color3.fromRGB(255, 215, 0), Callback = function(_o3966)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Features/Player Utilities.lua"] = function(...)
  local _o3967 = "Player Utilities"
  Sections[_o3967]:Toggle({Name = "Enable Auto Consume", KeybindEnabled = true, Default = false, Callback = function(_o3968)
    if not _o3968 then
      Utility:KillMaidInstance("AutoConsume")
      Utility:KillMaidInstance("AutoConsumeRelease")
      return
    end
    if not BedWarsLibrary:GetClientStore() then
      Utility:Notify(false, "The game's inventory hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Consume"]:UpdateState(false, true)
      return
    end
    Maid.AutoConsumeRelease = BedWarsLibrary:BuildMouseRelease()
    Maid.AutoConsume = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Consume"].State do
        local _o3969 = NonomyLibrary:ReturnFeatures()
        BedWarsLibrary:TryConsume({Threshold = _o3969["Health_Threshold"]:GetValue(), Priority = _o3969["Consume_Priority"]:GetSelected()})
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o3967]:Slider({Name = "Health Threshold", DisplayMethod = "Percent", Minimum = 5, Maximum = 100, Default = 50, Callback = function(_o3970)
  end}, "WriteHere")
  Sections[_o3967]:Dropdown({Name = "Consume Priority", Search = false, Multi = false, Required = true, Options = {"Strongest First", "Weakest First"}, Default = 1, Callback = function(_o3971)
  end}, "WriteHere")
  Sections[_o3967]:Divider()
  Sections[_o3967]:Toggle({Name = "Enable Auto Hotbar", KeybindEnabled = true, Default = false, Callback = function(_o3972)
    if not _o3972 then
      Utility:KillMaidInstance("AutoHotbar")
      return
    end
    if not BedWarsLibrary:GetDependency(BedWarsLibrary.InventoryDraggingId) or not BedWarsLibrary:GetClientStore() then
      Utility:Notify(false, "The game's inventory hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Hotbar"]:UpdateState(false, true)
      return
    end
    Maid.AutoHotbar = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Hotbar"].State do
        local _o3973, _o3974 = NonomyLibrary:ReturnFeatures(), {}
        for _o3975 = 1, 9 do
          table.insert(_o3974, _o3973["Hotbar_Slot_" .. _o3975]:GetSelected())
        end
        BedWarsLibrary:SortHotbar(_o3974)
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o3967]:Dropdown({Name = "Hotbar Slot 1", Search = false, Multi = false, Required = true, Options = {"None", "Sword", "Blocks", "Pickaxe", "Axe", "Shears", "Bow", "Projectile", "Consumable", "Utility"}, Default = 2, Callback = function(_o3976)
  end}, "WriteHere")
  Sections[_o3967]:Dropdown({Name = "Hotbar Slot 2", Search = false, Multi = false, Required = true, Options = {"None", "Sword", "Blocks", "Pickaxe", "Axe", "Shears", "Bow", "Projectile", "Consumable", "Utility"}, Default = 3, Callback = function(_o3977)
  end}, "WriteHere")
  Sections[_o3967]:Dropdown({Name = "Hotbar Slot 3", Search = false, Multi = false, Required = true, Options = {"None", "Sword", "Blocks", "Pickaxe", "Axe", "Shears", "Bow", "Projectile", "Consumable", "Utility"}, Default = 4, Callback = function(_o3978)
  end}, "WriteHere")
  Sections[_o3967]:Dropdown({Name = "Hotbar Slot 4", Search = false, Multi = false, Required = true, Options = {"None", "Sword", "Blocks", "Pickaxe", "Axe", "Shears", "Bow", "Projectile", "Consumable", "Utility"}, Default = 5, Callback = function(_o3979)
  end}, "WriteHere")
  Sections[_o3967]:Dropdown({Name = "Hotbar Slot 5", Search = false, Multi = false, Required = true, Options = {"None", "Sword", "Blocks", "Pickaxe", "Axe", "Shears", "Bow", "Projectile", "Consumable", "Utility"}, Default = 7, Callback = function(_o3980)
  end}, "WriteHere")
  Sections[_o3967]:Dropdown({Name = "Hotbar Slot 6", Search = false, Multi = false, Required = true, Options = {"None", "Sword", "Blocks", "Pickaxe", "Axe", "Shears", "Bow", "Projectile", "Consumable", "Utility"}, Default = 1, Callback = function(_o3981)
  end}, "WriteHere")
  Sections[_o3967]:Dropdown({Name = "Hotbar Slot 7", Search = false, Multi = false, Required = true, Options = {"None", "Sword", "Blocks", "Pickaxe", "Axe", "Shears", "Bow", "Projectile", "Consumable", "Utility"}, Default = 1, Callback = function(_o3982)
  end}, "WriteHere")
  Sections[_o3967]:Dropdown({Name = "Hotbar Slot 8", Search = false, Multi = false, Required = true, Options = {"None", "Sword", "Blocks", "Pickaxe", "Axe", "Shears", "Bow", "Projectile", "Consumable", "Utility"}, Default = 1, Callback = function(_o3983)
  end}, "WriteHere")
  Sections[_o3967]:Dropdown({Name = "Hotbar Slot 9", Search = false, Multi = false, Required = true, Options = {"None", "Sword", "Blocks", "Pickaxe", "Axe", "Shears", "Bow", "Projectile", "Consumable", "Utility"}, Default = 1, Callback = function(_o3984)
  end}, "WriteHere")
  Sections[_o3967]:Divider()
  Sections[_o3967]:Toggle({Name = "Enable Auto Sprint", KeybindEnabled = true, Default = false, Callback = function(_o3985)
    if not _o3985 then
      Utility:KillMaidInstance("AutoSprint")
      return
    end
    if not BedWarsLibrary:GetController("SprintController") then
      Utility:Notify(false, "The game's sprint controller hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Sprint"]:UpdateState(false, true)
      return
    end
    Maid.AutoSprint = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Sprint"].State do
        BedWarsLibrary:StartSprint()
        task.wait()
      end
    end)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Features/Projectile Redirect.lua"] = function(...)
  local _o3986 = "Projectile Redirect"
  Sections[_o3986]:Toggle({Name = "Enable Projectile Redirect", KeybindEnabled = true, Default = false, Callback = function(_o3987)
    if not _o3987 then
      Utility:KillMaidInstance("ProjectileRedirect")
      Utility:KillMaidInstance("ProjectileRedirectCircle")
      Utility:KillMaidInstance("ProjectileRedirectCircleUpdate")
      return
    end
    local _o3988 = BedWarsLibrary:GetController("ProjectileController")
    if not _o3988 or typeof(_o3988.calculateImportantLaunchValues) ~= "function" then
      Utility:Notify(false, "The game's projectile controller hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Projectile_Redirect"]:UpdateState(false, true)
      return
    end
    Maid.ProjectileRedirect = function()
      Utility:HookField(_o3988, "calculateImportantLaunchValues", "BedWarsProjectileRedirect", nil)
    end
    Utility:HookField(_o3988, "calculateImportantLaunchValues", "BedWarsProjectileRedirect", function(_o3989, _o3990, _o3991, _o3992, ...)
      local _o3993, _o3994 = _o3989(_o3990, _o3991, _o3992, ...), NonomyLibrary:ReturnFeatures()
      if typeof(_o3993) ~= "table" or not _o3994["Enable_Projectile_Redirect"].State or _o3992 and not _o3994["Show_Redirect_Path"].State then
        return _o3993
      end
      local _o3995, _o3996 = pcall(BedWarsLibrary.GetAimVelocity, BedWarsLibrary, _o3993, {Range = _o3994["Redirect_Range"]:GetValue(), Priority = _o3994["Redirect_Priority"]:GetSelected(), Prediction = _o3994["Use_Prediction"].State, Strength = _o3994["Prediction_Strength"]:GetValue(), Chance = _o3994["Redirect_Chance"]:GetValue(), Visible = _o3994["Visible_Targets_Only"].State, FieldRadius = _o3994["Redirect_Use_Field_Circle"].State and _o3994["Redirect_Field_Radius"]:GetValue() or nil, AimOrigin = AimbotLibrary.GetAimOrigin()}, _o3992)
      if _o3995 and _o3996 then
        _o3993.initialVelocity = _o3996
      end
      return _o3993
    end)
    Maid.ProjectileRedirectCircle = ScreenLibrary.FOV.Create(BedWarsLibrary:GetFieldCircleOptions(NonomyLibrary:ReturnFeatures()["Redirect_Field_Radius"]:GetValue(), false))
    Maid.ProjectileRedirectCircleUpdate = Services.RunService.RenderStepped:Connect(function()
      local _o3997 = NonomyLibrary:ReturnFeatures()
      Maid.ProjectileRedirectCircle.Edit({Visible = _o3997["Redirect_Use_Field_Circle"].State, Radius = _o3997["Redirect_Field_Radius"]:GetValue()})
    end)
  end}, "WriteHere")
  Sections[_o3986]:CheckBox({Name = "Use Prediction", Default = true, Callback = function(_o3998)
  end}, "WriteHere")
  Sections[_o3986]:CheckBox({Name = "Visible Targets Only", Default = true, Callback = function(_o3999)
  end}, "WriteHere")
  Sections[_o3986]:CheckBox({Name = "Show Redirect Path", Default = true, Callback = function(_o4000)
  end}, "WriteHere")
  Sections[_o3986]:Slider({Name = "Redirect Range", DisplayMethod = "Round", Minimum = 20, Maximum = 300, Default = 120, Suffix = " studs", Callback = function(_o4001)
  end}, "WriteHere")
  Sections[_o3986]:Slider({Name = "Prediction Strength", DisplayMethod = "Round", Minimum = 0, Maximum = 200, Default = 100, Suffix = "%", Callback = function(_o4002)
  end}, "WriteHere")
  Sections[_o3986]:Slider({Name = "Redirect Chance", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 100, Callback = function(_o4003)
  end}, "WriteHere")
  Sections[_o3986]:Dropdown({Name = "Redirect Priority", Search = false, Multi = false, Required = true, Options = {"Closest To Crosshair", "Closest", "Lowest Health"}, Default = 1, Callback = function(_o4004)
  end}, "WriteHere")
  Sections[_o3986]:Divider()
  Sections[_o3986]:Button({Name = "Customize Field Circle", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Redirect_Customize_Field_Circle")
  Sections[_o3986]:CheckBox({Name = "Use Field Circle", Default = false, Callback = function(_o4005)
  end}, "Redirect_Use_Field_Circle")
  Sections[_o3986]:Slider({Name = "Field Radius", DisplayMethod = "Round", Minimum = 1, Maximum = 1500, Default = 150, Callback = function(_o4006)
  end}, "Redirect_Field_Radius")
end
_o3679["Games/BedWars/Features/Queue Automation.lua"] = function(...)
  local _o4007 = "Queue Automation"
  Sections[_o4007]:Toggle({Name = "Enable Auto Queue", KeybindEnabled = true, Default = false, Callback = function(_o4008)
    if not _o4008 then
      Utility:KillMaidInstance("AutoQueue")
      return
    end
    if not BedWarsLibrary:GetController("QueueController") or not BedWarsLibrary:GetClientStore() then
      Utility:Notify(false, "The game's queue controller hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Queue"]:UpdateState(false, true)
      return
    end
    Maid.AutoQueue = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Queue"].State do
        local _o4009 = NonomyLibrary:ReturnFeatures()
        local _o4010 = BedWarsLibrary:GetAutoQueueType(_o4009["Queue_Mode"]:GetSelected(), _o4009["Requeue_After_Match"].State)
        if _o4010 then
          task.wait(_o4009["Queue_Delay"]:GetValue())
          if BedWarsLibrary:GetAutoQueueType(_o4009["Queue_Mode"]:GetSelected(), _o4009["Requeue_After_Match"].State) == _o4010 then
            BedWarsLibrary:JoinQueue(_o4010)
          end
        end
        task.wait(_o4009["Queue_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o4007]:CheckBox({Name = "Requeue After Match", Default = true, Callback = function(_o4011)
  end}, "WriteHere")
  Sections[_o4007]:Slider({Name = "Queue Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 3, Callback = function(_o4012)
  end}, "WriteHere")
  Sections[_o4007]:Slider({Name = "Queue Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o4013)
  end}, "WriteHere")
  Sections[_o4007]:Dropdown({Name = "Queue Mode", Search = true, Multi = false, Required = true, Options = BedWarsLibrary:GetQueueNames(), Default = 1, Callback = function(_o4014)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Features/Scaffold Builder.lua"] = function(...)
  local _o4015 = "Scaffold Builder"
  Sections[_o4015]:Toggle({Name = "Enable Scaffold", KeybindEnabled = true, Default = false, Callback = function(_o4016)
    if not _o4016 then
      Utility:KillMaidInstance("Scaffold")
      return
    end
    if not BedWarsLibrary:GetController("BlockPlacementController") or not BedWarsLibrary:GetBlockEngine() then
      Utility:Notify(false, "The game's block placer hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Scaffold"]:UpdateState(false, true)
      return
    end
    Maid.Scaffold = task.spawn(function()
      local _o4017, _o4018 = 0, nil
      while NonomyLibrary:ReturnFeatures()["Enable_Scaffold"].State do
        local _o4019, _o4020 = NonomyLibrary:ReturnFeatures(), BedWarsLibrary:GetBlockPlacer()
        local _o4021, _o4022 = _o4019["Scaffold_Mode"]:IsSelected("Legit"), false
        if not _o4020 then
          if _o4019["Auto_Switch_Blocks"].State then
            BedWarsLibrary:EquipCategory("Blocks", _o4019["Block_Choice"]:GetSelected())
          end
        elseif os.clock() >= _o4017 and (not _o4021 or BedWarsLibrary:IsPlaceReady()) then
          if not _o4021 then
            BedWarsLibrary:ClearPlaceCooldown()
          end
          local _o4023 = BedWarsLibrary:GetHumanoid()
          local _o4024, _o4025, _o4026 = _o4019["Tower_Up"].State and Services.UserInputService:IsKeyDown(Enum.KeyCode.Space) and _o4023 and _o4023.MoveDirection.Magnitude < 0.10000000000000001, _o4019["Predict_Movement"].State and (_o4019["Prediction_Time"]:GetValue() + Utility:GetPing()) / 1000 or 0, nil
          _o4026, _o4018 = BedWarsLibrary:GetScaffoldTargets(_o4021 and 1 or math.max(_o4019["Extend_Distance"]:GetValue(), 1), _o4024, _o4018, _o4021, _o4025)
          _o4022 = BedWarsLibrary:PlaceFirstOpenBlock(_o4020, _o4026, _o4021)
          if _o4022 and _o4021 then
            _o4017 = os.clock() + _o4019["Place_Interval"]:GetValue() * (1 + math.random() * BedWarsLibrary.PlaceJitter)
          end
        end
        if not _o4022 then
          task.wait()
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4015]:CheckBox({Name = "Tower Up", Default = false, Callback = function(_o4027)
  end}, "WriteHere")
  Sections[_o4015]:CheckBox({Name = "Auto Switch Blocks", Default = true, Callback = function(_o4028)
  end}, "WriteHere")
  Sections[_o4015]:CheckBox({Name = "Predict Movement", Default = true, Callback = function(_o4029)
  end}, "WriteHere")
  Sections[_o4015]:Slider({Name = "Prediction Time", DisplayMethod = "Round", Minimum = 0, Maximum = 1000, Default = 300, Suffix = "ms", Callback = function(_o4030)
  end}, "WriteHere")
  Sections[_o4015]:Slider({Name = "Place Interval", DisplayMethod = "Hundredths", Minimum = 0.01, Maximum = 1, Default = 0.01, Callback = function(_o4031)
  end}, "WriteHere")
  Sections[_o4015]:Slider({Name = "Extend Distance", DisplayMethod = "Round", Minimum = 1, Maximum = 6, Default = 2, Suffix = " blocks", Callback = function(_o4032)
  end}, "WriteHere")
  Sections[_o4015]:Dropdown({Name = "Scaffold Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o4033)
  end}, "WriteHere")
  Sections[_o4015]:Dropdown({Name = "Block Choice", Search = false, Multi = false, Required = true, Options = {"Held Block", "Cheapest Block", "Strongest Block"}, Default = 1, Callback = function(_o4034)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Features/Shop Automation.lua"] = function(...)
  local _o4035 = "Shop Automation"
  Sections[_o4035]:Toggle({Name = "Enable Auto Buy", KeybindEnabled = true, Default = false, Callback = function(_o4036)
    if not _o4036 then
      Utility:KillMaidInstance("AutoBuy")
      return
    end
    if not BedWarsLibrary:GetBedwarsShop() or not BedWarsLibrary:GetController("BedwarsShopController") then
      Utility:Notify(false, "The game's shop hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy"]:UpdateState(false, true)
      return
    end
    Maid.AutoBuy = task.spawn(function()
      local _o4037 = false
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy"].State do
        local _o4038 = NonomyLibrary:ReturnFeatures()
        local _o4039, _o4040 = BedWarsLibrary:BuyNextItem({Selected = _o4038["Buy_Items"]:GetOptions(), OnlyNear = _o4038["Only_Near_Shop"].State, Range = _o4038["Shop_Range"]:GetValue(), IronReserve = _o4038["Iron_Reserve"]:GetValue()})
        if _o4039 and _o4038["Buy_Notifications"].State then
          Utility:Notify(false, "Bought " .. _o4039 .. "!")
        end
        if _o4040 and not _o4037 then
          _o4037 = true
          Utility:Notify(false, "The shop refused a purchase, try standing closer to it!")
        end
        task.wait(_o4038["Buy_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o4035]:CheckBox({Name = "Only Near Shop", Default = true, Callback = function(_o4041)
  end}, "WriteHere")
  Sections[_o4035]:CheckBox({Name = "Buy Notifications", Default = false, Callback = function(_o4042)
  end}, "WriteHere")
  Sections[_o4035]:Slider({Name = "Shop Range", DisplayMethod = "Round", Minimum = 5, Maximum = 60, Default = 20, Suffix = " studs", Callback = function(_o4043)
  end}, "WriteHere")
  Sections[_o4035]:Slider({Name = "Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o4044)
  end}, "WriteHere")
  Sections[_o4035]:Slider({Name = "Iron Reserve", DisplayMethod = "Round", Minimum = 0, Maximum = 200, Default = 0, Callback = function(_o4045)
  end}, "WriteHere")
  Sections[_o4035]:Dropdown({Name = "Buy Items", Search = true, Multi = true, Required = false, Options = BedWarsLibrary:GetShopItemNames(), Default = {}, Callback = function(_o4046)
  end}, "WriteHere")
  Sections[_o4035]:Divider()
  Sections[_o4035]:Toggle({Name = "Enable Auto Team Upgrades", KeybindEnabled = true, Default = false, Callback = function(_o4047)
    if not _o4047 then
      Utility:KillMaidInstance("AutoTeamUpgrades")
      return
    end
    if not BedWarsLibrary:GetController("TeamUpgradeController") or not BedWarsLibrary:GetTeamUpgradeMeta() then
      Utility:Notify(false, "The game's team upgrades haven't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Team_Upgrades"]:UpdateState(false, true)
      return
    end
    Maid.AutoTeamUpgrades = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Team_Upgrades"].State do
        local _o4048 = NonomyLibrary:ReturnFeatures()
        local _o4049 = BedWarsLibrary:BuyNextTeamUpgrade({Selected = _o4048["Team_Upgrades"]:GetOptions(), OnlyNear = _o4048["Only_Near_Upgrades"].State, Range = _o4048["Upgrade_Range"]:GetValue(), DiamondReserve = _o4048["Diamond_Reserve"]:GetValue()})
        if _o4049 and _o4048["Buy_Notifications"].State then
          Utility:Notify(false, "Upgraded " .. _o4049 .. "!")
        end
        task.wait(_o4048["Upgrade_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o4035]:CheckBox({Name = "Only Near Upgrades", Default = true, Callback = function(_o4050)
  end}, "WriteHere")
  Sections[_o4035]:Slider({Name = "Upgrade Range", DisplayMethod = "Round", Minimum = 5, Maximum = 60, Default = 20, Suffix = " studs", Callback = function(_o4051)
  end}, "WriteHere")
  Sections[_o4035]:Slider({Name = "Upgrade Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 2, Callback = function(_o4052)
  end}, "WriteHere")
  Sections[_o4035]:Slider({Name = "Diamond Reserve", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 0, Callback = function(_o4053)
  end}, "WriteHere")
  Sections[_o4035]:Dropdown({Name = "Team Upgrades", Search = true, Multi = true, Required = false, Options = BedWarsLibrary:GetTeamUpgradeNames(), Default = {}, Callback = function(_o4054)
  end}, "WriteHere")
end
_o3679["Games/BedWars/Library/BedWarsLibrary.lua"] = function(...)
  local _o4055 = {}
  _o4055.RemoteLimit = 300
  _o4055.RemoteLimits = {ProjectileFire = 1200, SwordSwingMiss = 1200}
  _o4055.RemoteBudgetShare = 0.80000000000000004
  _o4055.RemoteWindow = 61
  _o4055.RemoteHistoryLimit = 600
  _o4055.WatchedRemotes = {"SwordHit", "PickupItemDrop", "BedwarsPurchaseItem", "RequestPurchaseTeamUpgrade", "ChestGetItem", "SetObservedChest", "TransactSlots", "StartConsume", "ConsumeItem"}
  _o4055.PickupAttemptCooldown = 0.29999999999999999
  _o4055.SwordRangeAllowance = 1.8999999999999999
  _o4055.HandSwitchTimeout = 1
  _o4055.InputHoldBuffer = 0.14999999999999999
  _o4055.ChestOpenDelay = 0.14999999999999999
  _o4055.PickupBatchSize = 5
  _o4055.PlaceCooldownShare = 1.05
  _o4055.FallbackPlaceCooldown = 0.10000000000000001
  _o4055.PlaceJitter = 0.29999999999999999
  _o4055.ScaffoldDropTolerance = 0.5
  _o4055.ScaffoldMinimumSpeed = 2
  _o4055.ScaffoldLookahead = 0.29999999999999999
  _o4055.CellClearance = 0.40000000000000002
  _o4055.InventoryDraggingId = "client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"
  _o4055.CoverClearance = 4.5
  _o4055.CoverLookahead = 0.34999999999999998
  _o4055.OreGeneratorTag = "Generator"
  _o4055.OreDropRadius = 8
  _o4055.OreDangerRadius = 30
  _o4055.OreRepickInterval = 6
  _o4055.OreArrivalLift = 3
  _o4055.WalkProbeDistance = 2.5
  _o4055.WalkTowerDelay = 0.59999999999999998
  _o4055.StuckTimeout = 5
  _o4055.StuckProgress = 1
  _o4055.TravelMaxStep = 0.10000000000000001
  _o4055.TravelTestDistance = 18
  _o4055.TravelTestWait = 1.5
  _o4055.TravelTestTimeout = 6
  _o4055.TravelTestTolerance = 4
  _o4055.HitConfirmWindow = 0.80000000000000004
  _o4055.HitConfirmLimit = 6
  local _o4056 = {}
  local function _o4057(_o4058, _o4059)
    if _o4056[_o4058] then
      return _o4056[_o4058]
    end
    local _o4060, _o4061 = pcall(_o4059)
    if _o4060 and _o4061 then
      _o4056[_o4058] = _o4061
    end
    return _o4056[_o4058]
  end
  function _o4055.GetKnitClient(_o4062)
    return _o4057("KnitClient", function()
      return require(Services.ReplicatedStorage.rbxts_include.node_modules["@easy-games"].knit.src).KnitClient
    end)
  end
  function _o4055.GetController(_o4063, _o4064)
    local _o4065 = _o4063:GetKnitClient()
    local _o4066 = _o4065 and _o4065.Controllers
    return _o4066 and _o4066[_o4064]
  end
  function _o4055.GetFlamework(_o4067)
    return _o4057("Flamework", function()
      return require(Services.ReplicatedStorage.rbxts_include.node_modules["@flamework"].core.out).Flamework
    end)
  end
  function _o4055.GetDependency(_o4068, _o4069)
    local _o4070 = _o4068:GetFlamework()
    if not _o4070 then
      return nil
    end
    local _o4071, _o4072 = pcall(_o4070.resolveDependency, _o4069)
    return _o4071 and _o4072 or nil
  end
  function _o4055.GetNet(_o4073)
    return _o4057("Net", function()
      return require(Services.ReplicatedStorage.TS.remotes).default
    end)
  end
  function _o4055.GetNetClient(_o4074, _o4075, _o4076)
    local _o4077 = _o4074:GetNet()
    if not _o4077 then
      return nil
    end
    local _o4079, _o4080 = pcall(function()
      local _o4078 = _o4076 and _o4077.Client:GetNamespace(_o4076) or _o4077.Client
      return _o4078:Get(_o4075)
    end)
    return _o4079 and _o4080 or nil
  end
  function _o4055.GetClientModule(_o4081, ...)
    local _o4082, _o4083 = {...}, Utility:GetPlayer():FindFirstChild("PlayerScripts")
    for _o4084, _o4085 in ipairs(_o4082) do
      _o4083 = _o4083 and _o4083:FindFirstChild(_o4085)
    end
    if _o4083 and _o4083:IsA("ModuleScript") then
      return _o4083
    end
    if typeof(getloadedmodules) ~= "function" then
      return nil
    end
    for _o4086, _o4087 in ipairs(getloadedmodules()) do
      local _o4088, _o4089 = _o4087, true
      for _o4090 = #_o4082, 1, -1 do
        if not _o4088 or _o4088.Name ~= _o4082[_o4090] then
          _o4089 = false
          break
        end
        _o4088 = _o4088.Parent
      end
      if _o4089 then
        return _o4087
      end
    end
    return nil
  end
  function _o4055.GetClientStore(_o4091)
    return _o4057("ClientStore", function()
      return require(_o4091:GetClientModule("TS", "ui", "store")).ClientStore
    end)
  end
  function _o4055.GetEntityUtil(_o4092)
    return _o4057("EntityUtil", function()
      return require(Services.ReplicatedStorage.TS.entity["entity-util"]).EntityUtil
    end)
  end
  function _o4055.GetGameQueryUtil(_o4093)
    return _o4057("GameQueryUtil", function()
      return require(Services.ReplicatedStorage.rbxts_include.node_modules["@easy-games"]["game-core"].out).GameQueryUtil
    end)
  end
  function _o4055.GetKnockbackUtil(_o4094)
    return _o4057("KnockbackUtil", function()
      return require(Services.ReplicatedStorage.TS.damage["knockback-util"]).KnockbackUtil
    end)
  end
  function _o4055.GetBlockEngineModule(_o4095)
    return _o4057("BlockEngineModule", function()
      return require(Services.ReplicatedStorage.rbxts_include.node_modules["@easy-games"]["block-engine"].out)
    end)
  end
  function _o4055.GetBlockEngine(_o4096)
    local _o4097 = _o4096:GetBlockEngineModule()
    return _o4097 and _o4097.BlockEngine
  end
  function _o4055.GetBlockSize(_o4098)
    local _o4099 = _o4057("BlockConstants", function()
      return require(Services.ReplicatedStorage.TS.block["block-constants"])
    end)
    return _o4099 and _o4099.BLOCK_SIZE or 0
  end
  function _o4055.GetPlaceCooldown(_o4100)
    local _o4101 = _o4057("CpsConstants", function()
      return require(Services.ReplicatedStorage.TS["shared-constants"]).CpsConstants
    end)
    local _o4102 = _o4101 and _o4101.BLOCK_PLACE_CPS
    if typeof(_o4102) ~= "number" or _o4102 <= 0 then
      return _o4100.FallbackPlaceCooldown
    end
    return 1 / _o4102
  end
  function _o4055.GetInventoryUtil(_o4103)
    return _o4057("InventoryUtil", function()
      return require(Services.ReplicatedStorage.TS.inventory["inventory-util"]).InventoryUtil
    end)
  end
  function _o4055.GetShopUtil(_o4104)
    return _o4057("ShopUtil", function()
      return require(Services.ReplicatedStorage.TS.shop["shop-util"]).ShopUtil
    end)
  end
  function _o4055.GetBedwarsShop(_o4105)
    return _o4057("BedwarsShop", function()
      return require(Services.ReplicatedStorage.TS.games.bedwars.shop["bedwars-shop"]).BedwarsShop
    end)
  end
  function _o4055.GetItemTypes(_o4106)
    return _o4057("ItemTypes", function()
      return require(Services.ReplicatedStorage.TS.item["item-type"]).ItemType
    end)
  end
  function _o4055.GetItemMetaModule(_o4107)
    return _o4057("ItemMeta", function()
      return require(Services.ReplicatedStorage.TS.item["item-meta"])
    end)
  end
  function _o4055.GetItemMeta(_o4108, _o4109)
    local _o4110 = _o4108:GetItemMetaModule()
    if not _o4110 or not _o4109 then
      return nil
    end
    local _o4111, _o4112 = pcall(_o4110.getItemMeta, _o4109)
    return _o4111 and _o4112 or nil
  end
  function _o4055.GetCombatConstant(_o4113)
    return _o4057("CombatConstant", function()
      return require(Services.ReplicatedStorage.TS.combat["combat-constant"]).CombatConstant
    end)
  end
  function _o4055.GetTeamUpgradeMeta(_o4114)
    return _o4057("TeamUpgradeMeta", function()
      return require(Services.ReplicatedStorage.TS.games.bedwars["team-upgrade"]["team-upgrade-meta"])
    end)
  end
  function _o4055.GetTeamUpgradeUtil(_o4115)
    return _o4057("TeamUpgradeUtil", function()
      return require(Services.ReplicatedStorage.TS.games.bedwars["team-upgrade"]["team-upgrade-util"]).TeamUpgradeUtil
    end)
  end
  function _o4055.GetChestRange(_o4116)
    local _o4117 = _o4057("ChestConstants", function()
      return require(Services.ReplicatedStorage.TS.inventory["chest-constants"]).ChestConstants
    end)
    return _o4117 and _o4117.MAX_DISTANCE_FROM_CHEST or 0
  end
  function _o4055.GetPlaceUtil(_o4118)
    return _o4057("PlaceUtil", function()
      return require(Services.ReplicatedStorage.TS.util["place-util"]).PlaceUtil
    end)
  end
  function _o4055.GetMatchStates(_o4119)
    return _o4057("MatchStates", function()
      return require(Services.ReplicatedStorage.TS.match["match-state"]).MatchState
    end)
  end
  function _o4055.GetQueueStates(_o4120)
    return _o4057("QueueStates", function()
      return require(Services.ReplicatedStorage.rbxts_include.node_modules["@easy-games"].lobby.out).QueueState
    end)
  end
  function _o4055.GetQueueTypes(_o4121)
    return _o4057("QueueTypes", function()
      return require(Services.ReplicatedStorage.TS.game["queue-type"]).QueueType
    end)
  end
  function _o4055.GetQueueMetaModule(_o4122)
    return _o4057("QueueMeta", function()
      return require(Services.ReplicatedStorage.TS.game["queue-meta"])
    end)
  end
  function _o4055.IsWatchedRemote(_o4123, _o4124, _o4125)
    return (_o4125 == "FireServer" or _o4125 == "InvokeServer") and typeof(_o4124) == "Instance" and table.find(_o4123.WatchedRemotes, _o4124.Name) ~= nil
  end
  function _o4055.GetRemoteHistory(_o4126, _o4127)
    local _o4128 = Utility:GetHookRegistry()
    _o4128.BedWarsRemoteUses = _o4128.BedWarsRemoteUses or {}
    _o4128.BedWarsRemoteUses[_o4127] = _o4128.BedWarsRemoteUses[_o4127] or {}
    return _o4128.BedWarsRemoteUses[_o4127]
  end
  function _o4055.GetRemoteLimit(_o4129, _o4130)
    return _o4129.RemoteLimits[_o4130] or _o4129.RemoteLimit
  end
  function _o4055.TrackRemote(_o4131, _o4132)
    local _o4133 = _o4131:GetRemoteHistory(_o4132)
    table.insert(_o4133, os.clock())
    if #_o4133 > _o4131.RemoteHistoryLimit then
      table.remove(_o4133, 1)
    end
  end
  function _o4055.GetRemoteUses(_o4134, _o4135)
    local _o4136, _o4137 = _o4134:GetRemoteHistory(_o4135), os.clock() - _o4134.RemoteWindow
    while _o4136[1] and _o4136[1] < _o4137 do
      table.remove(_o4136, 1)
    end
    return #_o4136
  end
  function _o4055.HasRemoteBudget(_o4138, _o4139, _o4140)
    return _o4138:GetRemoteUses(_o4139) + (_o4140 or 1) <= math.floor(_o4138:GetRemoteLimit(_o4139) * _o4138.RemoteBudgetShare)
  end
  function _o4055.GetRoot(_o4141)
    return Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
  end
  function _o4055.GetHumanoid(_o4142)
    return Utility:GetCharacterTimeout() and Utility:GetHumanoid()
  end
  function _o4055.GetLocalEntity(_o4143)
    local _o4144 = _o4143:GetEntityUtil()
    local _o4145, _o4146 = pcall(function()
      return _o4144:getLocalPlayerEntity()
    end)
    return _o4145 and _o4146 or nil
  end
  function _o4055.GetHealthPercent(_o4147)
    local _o4148 = _o4147:GetLocalEntity()
    local _o4149, _o4150, _o4151 = pcall(function()
      return _o4148:getHealth(), _o4148:getMaxHealth()
    end)
    if not _o4149 or typeof(_o4150) ~= "number" or typeof(_o4151) ~= "number" or _o4151 <= 0 then
      return 100
    end
    return _o4150 / _o4151 * 100
  end
  function _o4055.GetLocalTeam(_o4152)
    local _o4153 = _o4152:GetController("TeamController")
    local _o4154, _o4155 = pcall(function()
      return _o4153:getPlayerTeam(Utility:GetPlayer())
    end)
    if _o4154 and _o4155 and _o4155.id ~= nil then
      return tostring(_o4155.id)
    end
    local _o4156 = Utility:GetPlayer():GetAttribute("Team")
    return _o4156 ~= nil and tostring(_o4156) or nil
  end
  function _o4055.GetTeamName(_o4157, _o4158)
    local _o4159 = _o4157:GetController("TeamController")
    local _o4160, _o4161 = pcall(function()
      return _o4159:getTeamById(_o4158)
    end)
    if _o4160 and typeof(_o4161) == "table" then
      return _o4161.name or _o4161.displayName
    end
    return nil
  end
  function _o4055.GetInstancePosition(_o4162, _o4163)
    if _o4163:IsA("BasePart") then
      return _o4163.Position
    elseif _o4163:IsA("Model") then
      return _o4163:GetPivot().Position
    end
    return nil
  end
  function _o4055.GetNearestTagged(_o4164, _o4165, _o4166)
    local _o4167, _o4168, _o4169 = _o4164:GetRoot(), _o4166
    if not _o4167 then
      return nil
    end
    for _o4170, _o4171 in ipairs(Services.CollectionService:GetTagged(_o4165)) do
      local _o4172 = _o4164:GetInstancePosition(_o4171)
      local _o4173 = _o4172 and (_o4172 - _o4167.Position).Magnitude
      if _o4173 and _o4173 <= _o4168 then
        _o4169, _o4168 = _o4171, _o4173
      end
    end
    return _o4169
  end
  function _o4055.GetMouseDistance(_o4174, _o4175)
    local _o4176 = Services.Workspace.CurrentCamera
    if not _o4176 then
      return math.huge
    end
    local _o4177, _o4178 = _o4176:WorldToViewportPoint(_o4175)
    if not _o4178 then
      return math.huge
    end
    return (Vector2.new(_o4177.X, _o4177.Y) - AimbotLibrary.GetAimOrigin()).Magnitude
  end
  function _o4055.GetViewAngle(_o4179, _o4180)
    local _o4181 = Services.Workspace.CurrentCamera
    if not _o4181 then
      return 0
    end
    local _o4182, _o4183 = _o4181.CFrame.LookVector * Vector3.new(1, 0, 1), (_o4180 - _o4181.CFrame.Position) * Vector3.new(1, 0, 1)
    if _o4182.Magnitude == 0 or _o4183.Magnitude == 0 then
      return 0
    end
    return math.deg(math.acos(math.clamp(_o4182.Unit:Dot(_o4183.Unit), -1, 1)))
  end
  function _o4055.CastRay(_o4184, _o4185, _o4186, _o4187)
    local _o4188 = _o4184:GetGameQueryUtil()
    if _o4188 then
      local _o4189, _o4190 = pcall(_o4188.raycast, _o4188, _o4185, _o4186, _o4187)
      if _o4189 then
        return _o4190
      end
    end
    return Services.Workspace:Raycast(_o4185, _o4186, _o4187)
  end
  function _o4055.IsPathClear(_o4191, _o4192, _o4193, _o4194)
    local _o4195, _o4196, _o4197 = RaycastParams.new(), {Services.Workspace.CurrentCamera}, Utility:GetCharacterTimeout()
    if _o4197 then
      table.insert(_o4196, _o4197)
    end
    if _o4194 then
      table.insert(_o4196, _o4194)
    end
    _o4195.FilterType = Enum.RaycastFilterType.Exclude
    _o4195.FilterDescendantsInstances = _o4196
    return _o4191:CastRay(_o4192, _o4193 - _o4192, _o4195) == nil
  end
  function _o4055.GetCurrencyTypes(_o4198)
    local _o4199, _o4200 = {}, _o4198:GetBedwarsShop()
    for _o4201, _o4202 in ipairs(_o4200 and _o4200.ShopItems or {}) do
      if typeof(_o4202) == "table" and _o4202.currency then
        _o4199[_o4202.currency] = true
      end
    end
    return _o4199
  end
  function _o4055.GetItemCategory(_o4203, _o4204)
    local _o4205 = _o4203:GetItemMeta(_o4204)
    if not _o4205 then
      return "None"
    end
    if _o4205.sword then
      return "Sword"
    elseif _o4205.block then
      return "Blocks"
    end
    if _o4205.breakBlock then
      local _o4206 = _o4203:GetBlockEngineModule()
      local _o4207 = _o4206 and _o4206.BreakBlockDamageType
      if _o4207 and _o4205.breakBlock[_o4207.STONE] then
        return "Pickaxe"
      elseif _o4207 and _o4205.breakBlock[_o4207.WOOD] then
        return "Axe"
      elseif _o4207 and _o4205.breakBlock[_o4207.WOOL] then
        return "Shears"
      end
    end
    if _o4205.projectileSource then
      return _o4205.projectileSource.ammoItemTypes and "Bow" or "Projectile"
    elseif _o4205.consumable then
      return "Consumable"
    elseif _o4203:GetCurrencyTypes()[_o4204] then
      return "Currency"
    end
    return "Utility"
  end
  function _o4055.GetBlockStrength(_o4208, _o4209)
    local _o4210 = _o4208:GetItemMeta(_o4209)
    local _o4211 = _o4210 and _o4210.block
    return _o4211 and typeof(_o4211.health) == "number" and _o4211.health or 0
  end
  function _o4055.GetInventoryItems(_o4212)
    local _o4213 = _o4212:GetInventoryUtil()
    if not _o4213 then
      return {}
    end
    local _o4214, _o4215 = pcall(_o4213.getInventory, Utility:GetPlayer())
    return _o4214 and _o4215 and _o4215.items or {}
  end
  function _o4055.GetItemAmount(_o4216, _o4217)
    for _o4218, _o4219 in ipairs(_o4216:GetInventoryItems()) do
      if _o4219.itemType == _o4217 then
        return _o4219.amount or 0
      end
    end
    return 0
  end
  function _o4055.IsFullStack(_o4220, _o4221)
    local _o4222 = _o4220:GetShopUtil()
    local _o4223, _o4224 = pcall(function()
      return _o4222:getMaxStackForPlayer(Utility:GetPlayer(), _o4221)
    end)
    return _o4223 and typeof(_o4224) == "number" and _o4220:GetItemAmount(_o4221) >= _o4224
  end
  function _o4055.GetHandItemType(_o4225)
    local _o4226 = Utility:GetCharacterTimeout()
    local _o4227 = _o4226 and _o4226:FindFirstChild("HandInvItem")
    local _o4228 = _o4227 and _o4227.Value
    return _o4228 and _o4228.Name or nil
  end
  function _o4055.GetObservedInventory(_o4229)
    local _o4230 = _o4229:GetClientStore()
    if not _o4230 then
      return nil, nil
    end
    local _o4231, _o4232 = pcall(function()
      return _o4230:getState()
    end)
    local _o4233 = _o4231 and _o4232 and _o4232.Inventory
    return _o4233 and _o4233.observedInventory or nil, _o4233 or nil
  end
  function _o4055.GetHotbarSlots(_o4234)
    local _o4235 = _o4234:GetObservedInventory()
    return _o4235 and _o4235.hotbar or {}
  end
  function _o4055.GetSelectedHotbarSlot(_o4236)
    local _o4237 = _o4236:GetObservedInventory()
    return _o4237 and _o4237.hotbarSlot or nil
  end
  function _o4055.SelectHotbarSlot(_o4238, _o4239)
    local _o4240 = _o4238:GetClientStore()
    if not _o4240 or typeof(_o4239) ~= "number" then
      return false
    end
    return pcall(_o4240.dispatch, _o4240, {type = "InventorySelectHotbarSlot", slot = _o4239})
  end
  function _o4055.FindHotbarSlot(_o4241, _o4242, _o4243)
    local _o4244, _o4245
    for _o4246, _o4247 in ipairs(_o4241:GetHotbarSlots()) do
      local _o4248 = typeof(_o4247) == "table" and _o4247.item
      if _o4248 and _o4241:GetItemCategory(_o4248.itemType) == _o4242 then
        local _o4249 = 0
        if _o4243 == "Cheapest Block" then
          _o4249 = -_o4241:GetBlockStrength(_o4248.itemType)
        elseif _o4243 == "Strongest Block" then
          _o4249 = _o4241:GetBlockStrength(_o4248.itemType)
        end
        if _o4245 == nil or _o4249 > _o4245 then
          _o4244, _o4245 = _o4246 - 1, _o4249
        end
      end
    end
    return _o4244
  end
  function _o4055.EquipCategory(_o4250, _o4251, _o4252)
    local _o4253 = _o4250:GetHandItemType()
    if _o4253 and _o4250:GetItemCategory(_o4253) == _o4251 then
      return true
    end
    local _o4254 = _o4250:FindHotbarSlot(_o4251, _o4252)
    if _o4254 then
      _o4250:SelectHotbarSlot(_o4254)
    end
    return false
  end
  function _o4055.SwitchHotbarSlot(_o4255, _o4256)
    local _o4257 = _o4255:GetSelectedHotbarSlot()
    if _o4256 == nil or _o4256 == _o4257 then
      return nil
    end
    _o4255:SelectHotbarSlot(_o4256)
    return _o4257
  end
  function _o4055.GetBreakDamage(_o4258, _o4259, _o4260)
    local _o4261 = _o4258:GetItemMeta(_o4259)
    local _o4262 = _o4261 and _o4261.breakBlock and _o4261.breakBlock[_o4260]
    return typeof(_o4262) == "number" and _o4262 or 0
  end
  function _o4055.FindBreakingSlot(_o4263, _o4264)
    local _o4265, _o4266 = 0
    for _o4267, _o4268 in ipairs(_o4263:GetHotbarSlots()) do
      local _o4269 = typeof(_o4268) == "table" and _o4268.item
      local _o4270 = _o4269 and _o4263:GetBreakDamage(_o4269.itemType, _o4264) or 0
      if _o4270 > _o4265 then
        _o4266, _o4265 = _o4267 - 1, _o4270
      end
    end
    return _o4266
  end
  function _o4055.WaitForHandItem(_o4271, _o4272, _o4273)
    local _o4274 = os.clock()
    while os.clock() - _o4274 < _o4273 do
      if _o4271:GetHandItemType() == _o4272 then
        return true
      end
      task.wait()
    end
    return _o4271:GetHandItemType() == _o4272
  end
  function _o4055.PressMouse(_o4275, _o4276)
    local _o4277, _o4278 = Utility:GetPlayer():GetMouse(), Services.GuiService:GetGuiInset()
    pcall(Services.VirtualInputManager.SendMouseButtonEvent, Services.VirtualInputManager, _o4277.X + _o4278.X, _o4277.Y + _o4278.Y, 0, _o4276, game, 1)
  end
  function _o4055.HoldMouse(_o4279, _o4280)
    _o4279:PressMouse(true)
    task.wait(_o4280)
    _o4279:PressMouse(false)
  end
  function _o4055.BuildMouseRelease(_o4281)
    return function()
      _o4281:PressMouse(false)
    end
  end
  function _o4055.GetSwordRange(_o4282, _o4283)
    local _o4284 = _o4282:GetItemMeta(_o4283)
    local _o4285 = _o4284 and _o4284.sword and _o4284.sword.attackRange
    if typeof(_o4285) ~= "number" or _o4285 <= 0 then
      local _o4286 = _o4282:GetCombatConstant()
      _o4285 = _o4286 and _o4286.RAYCAST_SWORD_CHARACTER_DISTANCE or 0
    end
    return _o4285
  end
  function _o4055.GetHeldSword(_o4287, _o4288)
    local _o4289, _o4290 = pcall(_o4288.getHandItem, _o4288)
    local _o4291 = _o4289 and typeof(_o4290) == "table" and _o4290.itemType
    if _o4291 and _o4287:GetItemCategory(_o4291) == "Sword" then
      return _o4291
    end
    return nil
  end
  function _o4055.PlaySwordSwing(_o4292, _o4293, _o4294)
    local _o4295 = _o4292:GetItemMeta(_o4294)
    if _o4295 then
      pcall(_o4293.playSwordEffect, _o4293, _o4295, false, {playAnimation = true, playSound = true})
    end
  end
  function _o4055.SendSwordHit(_o4296, _o4297, _o4298, _o4299)
    local _o4300 = pcall(_o4297.sendServerRequest, _o4297, _o4298.Entity, 0, {rayDirection = (_o4298.Part.Position - _o4299).Unit})
    if _o4300 then
      _o4296:TrackRemote("SwordHit")
    end
    return _o4300
  end
  function _o4055.GetReadyTargets(_o4301, _o4302, _o4303, _o4304)
    local _o4305, _o4306, _o4307 = os.clock(), {}, {}
    for _o4308, _o4309 in ipairs(_o4302) do
      _o4306[_o4309.Instance] = true
      _o4303[_o4309.Instance] = _o4303[_o4309.Instance] or _o4305
      if _o4305 - _o4303[_o4309.Instance] >= _o4304 then
        table.insert(_o4307, _o4309)
      end
    end
    for _o4310 in pairs(_o4303) do
      if not _o4306[_o4310] then
        _o4303[_o4310] = nil
      end
    end
    return _o4307
  end
  function _o4055.EvaluateTarget(_o4311, _o4312, _o4313, _o4314, _o4315, _o4316)
    local _o4317, _o4318 = _o4312:getEntity(_o4313), _o4313.PrimaryPart
    if not _o4317 or not _o4318 then
      return nil
    end
    local _o4319, _o4320, _o4321 = _o4317:isPlayer(), (_o4318.Position - _o4314.Position).Magnitude, _o4311:GetViewAngle(_o4318.Position)
    if not (_o4319 and _o4315.Players or not _o4319 and _o4315.Others) or _o4320 > _o4315.Range or _o4321 > _o4315.FieldOfView / 2 or _o4316 and not _o4316:canSee(_o4317) then
      return nil
    end
    return {Entity = _o4317, Instance = _o4313, Part = _o4318, Distance = _o4320, Angle = _o4321, MouseDistance = _o4311:GetMouseDistance(_o4318.Position), Health = _o4317:getHealth()}
  end
  function _o4055.GetTargets(_o4322, _o4323)
    local _o4324, _o4325, _o4326, _o4327 = {}, _o4322:GetEntityUtil(), _o4322:GetLocalEntity(), _o4322:GetRoot()
    if not _o4325 or not _o4326 or not _o4327 then
      return _o4324
    end
    local _o4328 = _o4323.RequireSight and _o4322:GetController("SwordController") or nil
    for _o4329, _o4330 in ipairs(_o4322:GetAimableEntities(_o4323.TeamCheck ~= false)) do
      local _o4331, _o4332 = pcall(_o4322.EvaluateTarget, _o4322, _o4325, _o4330, _o4327, _o4323, _o4328)
      if _o4331 and _o4332 then
        table.insert(_o4324, _o4332)
      end
    end
    table.sort(_o4324, function(_o4333, _o4334)
      if _o4323.Priority == "Lowest Health" then
        return _o4333.Health < _o4334.Health
      elseif _o4323.Priority == "Closest To Crosshair" then
        return _o4333.MouseDistance < _o4334.MouseDistance
      end
      return _o4333.Distance < _o4334.Distance
    end)
    return _o4324
  end
  function _o4055.GetEntityRoot(_o4335, _o4336)
    return _o4336 and (_o4336.PrimaryPart or _o4336:FindFirstChild("HumanoidRootPart")) or nil
  end
  function _o4055.IsEntityAlive(_o4337, _o4338)
    local _o4339 = _o4337:GetEntityUtil()
    local _o4341, _o4342 = pcall(function()
      local _o4340 = _o4339:getEntity(_o4338)
      return _o4340 ~= nil and _o4340:isAlive()
    end)
    return _o4341 and _o4342 == true
  end
  function _o4055.GetEntityHealth(_o4343, _o4344)
    local _o4345 = _o4343:GetEntityUtil()
    local _o4346, _o4347 = pcall(function()
      return _o4345:getEntity(_o4344):getHealth()
    end)
    return _o4346 and typeof(_o4347) == "number" and _o4347 or math.huge
  end
  function _o4055.GetAimableEntities(_o4348, _o4349)
    local _o4350, _o4351, _o4352 = _o4348:GetEntityUtil(), _o4348:GetLocalEntity(), Utility:GetCharacterTimeout()
    local _o4353, _o4354 = pcall(function()
      if _o4349 then
        return _o4350:getAliveEnemyEntityInstances(_o4351)
      end
      return _o4350:getAliveEntityInstances()
    end)
    local _o4355 = {}
    for _o4356, _o4357 in ipairs(_o4353 and _o4354 or {}) do
      if _o4357 ~= _o4352 and _o4357:IsA("Model") then
        table.insert(_o4355, _o4357)
      end
    end
    return _o4355
  end
  function _o4055.GetSkippedTargetProblem(_o4358, _o4359)
    if _o4359.Players and _o4359.Others then
      return nil
    end
    local _o4360 = _o4358:GetTargets({Range = _o4359.Range, FieldOfView = _o4359.FieldOfView, Priority = _o4359.Priority, Players = not _o4359.Players, Others = not _o4359.Others, RequireSight = _o4359.RequireSight, TeamCheck = _o4359.TeamCheck})[1]
    if not _o4360 then
      return nil
    end
    return _o4360.Entity:isPlayer() and "A player is in range, but Players isn't selected in Aura Targets!" or "A dummy is in range, but Dummies isn't selected in Aura Targets!"
  end
  function _o4055.GetDamageMark(_o4361, _o4362)
    local _o4363, _o4364 = pcall(_o4362.Entity.getHealth, _o4362.Entity)
    return {Target = _o4362, Damaged = _o4362.Instance:GetAttribute("LastDamageTakenTime"), Health = _o4363 and _o4364 or nil, At = os.clock()}
  end
  function _o4055.HasHitLanded(_o4365, _o4366)
    local _o4367 = _o4365:GetDamageMark(_o4366.Target)
    return not _o4366.Target.Instance.Parent or _o4367.Damaged ~= _o4366.Damaged or _o4367.Health ~= nil and _o4366.Health ~= nil and _o4367.Health < _o4366.Health
  end
  function _o4055.GetSwingCooldown(_o4368, _o4369, _o4370)
    local _o4371, _o4372 = pcall(_o4369.getRemainingSwingCooldown, _o4369, _o4370)
    return _o4371 and typeof(_o4372) == "number" and _o4372 or 0
  end
  function _o4055.SendSwordHits(_o4373, _o4374, _o4375, _o4376)
    local _o4377, _o4378 = Services.Workspace.CurrentCamera, _o4373:GetRoot()
    local _o4379, _o4380 = _o4377 and _o4377.CFrame.Position or _o4378 and _o4378.Position, 0
    if not _o4379 then
      return 0
    end
    for _o4381 = 1, math.min(_o4376, #_o4375) do
      if _o4381 > 1 and not _o4373:HasRemoteBudget("SwordHit") then
        break
      end
      if _o4373:SendSwordHit(_o4374, _o4375[_o4381], _o4379) then
        _o4380 = _o4380 + 1
      end
    end
    return _o4380
  end
  function _o4055.GetKnockbackConfig(_o4382, _o4383, _o4384)
    if _o4384.Mode == "Blatant" then
      return _o4383, true
    end
    if math.random(1, 100) > _o4384.Chance then
      return _o4383, false
    end
    local _o4385 = (math.random() * 2 - 1) * _o4384.Variation / 100
    local _o4386, _o4387, _o4388 = math.clamp(_o4384.Horizontal / 100 + _o4385, 0, 1), math.clamp(_o4384.Vertical / 100 + _o4385, 0, 1), {}
    if typeof(_o4383) == "table" then
      for _o4389, _o4390 in pairs(_o4383) do
        _o4388[_o4389] = _o4390
      end
    end
    _o4388.horizontal = (typeof(_o4388.horizontal) == "number" and _o4388.horizontal or 1) * _o4386
    _o4388.vertical = (typeof(_o4388.vertical) == "number" and _o4388.vertical or 1) * _o4387
    return _o4388, _o4386 == 0 and _o4387 == 0
  end
  function _o4055.GetBallisticDirection(_o4391, _o4392, _o4393, _o4394, _o4395)
    local _o4396 = _o4393 - _o4392
    local _o4397 = Vector3.new(_o4396.X, 0, _o4396.Z)
    local _o4398 = _o4397.Magnitude
    if _o4395 <= 0 or _o4398 < 0.5 then
      return _o4396.Unit, _o4396.Magnitude / _o4394
    end
    local _o4399 = _o4394 * _o4394
    local _o4400 = _o4399 * _o4399 - _o4395 * (_o4395 * _o4398 * _o4398 + 2 * _o4396.Y * _o4399)
    if _o4400 < 0 then
      return nil, nil
    end
    local _o4401 = math.atan((_o4399 - math.sqrt(_o4400)) / (_o4395 * _o4398))
    return _o4397.Unit * math.cos(_o4401) + Vector3.new(0, math.sin(_o4401), 0), _o4398 / (_o4394 * math.cos(_o4401))
  end
  function _o4055.PredictTargetPosition(_o4402, _o4403, _o4404)
    local _o4405 = _o4403.Part
    local _o4406, _o4407 = _o4405.AssemblyLinearVelocity, _o4403.Instance:FindFirstChildOfClass("Humanoid")
    local _o4408 = _o4405.Position + Vector3.new(_o4406.X, 0, _o4406.Z) * _o4404
    if not _o4407 or _o4407.FloorMaterial ~= Enum.Material.Air then
      return _o4408
    end
    local _o4409 = _o4406.Y * _o4404 - Services.Workspace.Gravity * _o4404 * _o4404 / 2
    if _o4409 >= 0 then
      return _o4408 + Vector3.new(0, _o4409, 0)
    end
    local _o4410, _o4411 = RaycastParams.new(), _o4407.HipHeight + _o4405.Size.Y / 2
    _o4410.FilterType = Enum.RaycastFilterType.Exclude
    _o4410.FilterDescendantsInstances = {_o4403.Instance, Utility:GetCharacterTimeout()}
    local _o4412 = _o4402:CastRay(_o4408, Vector3.new(0, _o4409 - _o4411, 0), _o4410)
    local _o4413 = _o4412 and _o4412.Position.Y + _o4411 or -math.huge
    return Vector3.new(_o4408.X, math.max(_o4408.Y + _o4409, _o4413), _o4408.Z)
  end
  function _o4055.GetAimVelocity(_o4414, _o4415, _o4416, _o4417)
    local _o4418, _o4419, _o4420 = _o4415.initialVelocity, _o4415.positionFrom, _o4415.gravitationalAcceleration or 0
    if typeof(_o4418) ~= "Vector3" or typeof(_o4419) ~= "Vector3" or _o4418.Magnitude == 0 then
      return nil
    end
    if not _o4417 and math.random(1, 100) > _o4416.Chance then
      return nil
    end
    local _o4421, _o4422 = _o4418.Magnitude, _o4414:GetTargets({Range = _o4416.Range, FieldOfView = 360, Priority = _o4416.Priority, Players = true, Others = true, RequireSight = false})
    for _o4423, _o4424 in ipairs(_o4422) do
      local _o4425 = _o4424.Part.Position
      if (not _o4416.FieldRadius or _o4414:IsInsideFieldCircle(_o4425, _o4416.AimOrigin, _o4416.FieldRadius)) and (not _o4416.Visible or _o4414:IsPathClear(_o4419, _o4425, _o4424.Instance)) then
        local _o4426, _o4427 = _o4414:GetBallisticDirection(_o4419, _o4425, _o4421, _o4420)
        if _o4426 and _o4416.Prediction then
          local _o4428 = _o4416.Strength / 100
          for _o4429 = 1, 3 do
            _o4426, _o4427 = _o4414:GetBallisticDirection(_o4419, _o4414:PredictTargetPosition(_o4424, _o4427 * _o4428), _o4421, _o4420)
            if not _o4426 then
              break
            end
          end
        end
        if _o4426 then
          return _o4426 * _o4421
        end
      end
    end
    return nil
  end
  function _o4055.GetHeldProjectileSource(_o4430)
    local _o4431 = _o4430:GetHandItemType()
    local _o4432 = _o4431 and _o4430:GetItemMeta(_o4431)
    return _o4432 and _o4432.projectileSource or nil
  end
  function _o4055.HasShootTarget(_o4433, _o4434)
    local _o4435 = _o4434.Mode == "Legit"
    local _o4436, _o4437 = _o4433:GetTargets({Range = _o4434.Range, FieldOfView = _o4435 and _o4434.FieldOfView or 360, Priority = "Closest To Crosshair", Players = true, Others = true, RequireSight = false})[1], _o4433:GetRoot()
    return _o4436 ~= nil and _o4437 ~= nil and (not _o4435 or _o4433:IsPathClear(_o4437.Position, _o4436.Part.Position, _o4436.Instance))
  end
  function _o4055.GetFieldCircleOptions(_o4438, _o4439, _o4440)
    return {Radius = _o4439, Visible = _o4440, FollowMouse = not Utility:IsMobileDevice(), ZIndex = 10}
  end
  function _o4055.IsInsideFieldCircle(_o4441, _o4442, _o4443, _o4444)
    local _o4445 = Services.Workspace.CurrentCamera
    if not _o4445 or typeof(_o4443) ~= "Vector2" then
      return false
    end
    local _o4446, _o4447 = _o4445:WorldToViewportPoint(_o4442)
    return _o4447 and (Vector2.new(_o4446.X, _o4446.Y) - _o4443).Magnitude <= _o4444
  end
  function _o4055.GetScaledCharge(_o4448, _o4449, _o4450)
    local _o4451 = _o4448:GetHeldProjectileSource()
    if typeof(_o4449) ~= "table" or typeof(_o4449.drawDurationSeconds) ~= "number" or not _o4451 then
      return nil, nil
    end
    local _o4452 = _o4451.maxStrengthChargeSec or 0
    if _o4452 <= 0 then
      return nil, nil
    end
    local _o4453 = _o4450 == math.huge and _o4452 or math.min(_o4449.drawDurationSeconds * _o4450, _o4452)
    local _o4454 = _o4453 / _o4452
    return _o4453, _o4454 + (1 - _o4454) * (_o4451.minStrengthScalar or 0.5)
  end
  function _o4055.IsShootHeld(_o4455)
    return _o4455:GetHeldProjectileSource() ~= nil and Services.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
  end
  function _o4055.IsProjectileSourceInstance(_o4456, _o4457)
    if typeof(_o4457) ~= "table" or rawget(_o4457, "aimingMaid") == nil or typeof(_o4457.releaseChargeInput) ~= "function" then
      return false
    end
    local _o4458, _o4459 = pcall(_o4457.getHandItem, _o4457)
    return _o4458 and typeof(_o4459) == "table" and _o4459.itemType == _o4456:GetHandItemType()
  end
  function _o4055.FindProjectileSourceInstance(_o4460)
    local _o4461 = _o4460:GetKnitClient()
    for _o4462, _o4463 in pairs(_o4461 and _o4461.Controllers or {}) do
      if _o4460:IsProjectileSourceInstance(_o4463) then
        return _o4463
      end
    end
    return nil
  end
  function _o4055.IsProjectileCharging(_o4464, _o4465)
    return _o4465.projectileHandler ~= nil
  end
  function _o4055.ReleaseProjectileCharge(_o4466, _o4467)
    return pcall(_o4467.releaseChargeInput, _o4467, _o4467.aimingMaid, function()
      return true
    end, nil)
  end
  function _o4055.CancelProjectileCharge(_o4468, _o4469)
    return pcall(function()
      _o4469.aimingMaid:DoCleaning()
      _o4469:clearProjectileHandler()
    end)
  end
  function _o4055.BeginProjectileCharge(_o4470, _o4471)
    local _o4472, _o4473 = pcall(_o4471.getHandItem, _o4471)
    return _o4472 and _o4473 ~= nil and pcall(_o4471.beginHolding, _o4471, _o4473, nil, _o4471.aimingMaid, false)
  end
  function _o4055.GetBlockPlacer(_o4474)
    local _o4475 = _o4474:GetController("BlockPlacementController")
    local _o4476, _o4477 = pcall(function()
      return _o4475:getBlockPlacer()
    end)
    return _o4476 and _o4477 or nil
  end
  function _o4055.GetBlockInstance(_o4478, _o4479)
    local _o4480 = _o4478:GetBlockEngine()
    local _o4481, _o4482 = pcall(function()
      return _o4480:getStore():getBlockAt(_o4479)
    end)
    return _o4481 and _o4482 or nil
  end
  function _o4055.IsBlockAt(_o4483, _o4484)
    local _o4485 = _o4483:GetBlockEngine()
    local _o4486, _o4487 = pcall(function()
      return _o4485:getStore():getBlockAt(_o4484)
    end)
    return not _o4486 or _o4487 ~= nil
  end
  function _o4055.IsCellOpen(_o4488, _o4489)
    if _o4488:IsBlockAt(_o4489) then
      return false
    end
    local _o4490, _o4491, _o4492 = _o4488:GetBlockSize(), OverlapParams.new(), {}
    for _o4493, _o4494 in ipairs(Services.Players:GetPlayers()) do
      if _o4494.Character then
        table.insert(_o4492, _o4494.Character)
      end
    end
    _o4491.FilterType = Enum.RaycastFilterType.Exclude
    _o4491.FilterDescendantsInstances = _o4492
    _o4491.RespectCanCollide = true
    local _o4495 = Vector3.one * (_o4490 - _o4488.CellClearance)
    return #Services.Workspace:GetPartBoundsInBox(CFrame.new(_o4489 * _o4490), _o4495, _o4491) == 0
  end
  function _o4055.GetPlacementInfo(_o4496, _o4497)
    local _o4498 = _o4496:GetBlockSize()
    for _o4499, _o4500 in ipairs(Enum.NormalId:GetEnumItems()) do
      local _o4501 = Vector3.FromNormalId(_o4500)
      local _o4502 = _o4497 - _o4501
      local _o4503 = _o4496:GetBlockInstance(_o4502)
      if _o4503 then
        return {target = {blockInstance = _o4503, blockRef = {blockPosition = _o4502}, hitPosition = (_o4502 + _o4501 / 2) * _o4498, hitNormal = _o4501}, placementPosition = _o4497}
      end
    end
    return {placementPosition = _o4497}
  end
  function _o4055.IsPlaceReady(_o4504)
    local _o4505 = _o4504:GetController("BlockCpsController")
    local _o4506 = _o4505 and _o4505.lastPlaceTimestamp
    if typeof(_o4506) ~= "number" then
      return true
    end
    return Services.Workspace:GetServerTimeNow() - _o4506 >= _o4504:GetPlaceCooldown() * _o4504.PlaceCooldownShare
  end
  function _o4055.ClearPlaceCooldown(_o4507)
    local _o4508 = _o4507:GetController("BlockCpsController")
    if _o4508 then
      _o4508.lastPlaceTimestamp = 0
    end
  end
  function _o4055.CanPlaceAt(_o4509, _o4510, _o4511, _o4512)
    local _o4513 = _o4509:GetBlockEngine()
    local _o4514, _o4515 = pcall(function()
      return _o4513:isAllowedPlacement(Utility:GetPlayer(), _o4510:getBlockType(), _o4511, 0, _o4512)
    end)
    return _o4514 and _o4515 == true
  end
  function _o4055.GetScaffoldVelocity(_o4516, _o4517, _o4518)
    local _o4519 = _o4517.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
    if _o4519.Magnitude >= _o4516.ScaffoldMinimumSpeed then
      return _o4519
    end
    local _o4520 = _o4518.MoveDirection * Vector3.new(1, 0, 1)
    return _o4520.Magnitude > 0.10000000000000001 and _o4520.Unit * _o4518.WalkSpeed or Vector3.zero
  end
  function _o4055.GetScaffoldTargets(_o4521, _o4522, _o4523, _o4524, _o4525, _o4526)
    local _o4527, _o4528, _o4529, _o4530 = _o4521:GetRoot(), _o4521:GetHumanoid(), _o4521:GetBlockEngine(), {}
    if not _o4527 or not _o4528 or not _o4529 then
      return _o4530, _o4524
    end
    local _o4531, _o4532 = _o4521:GetBlockSize(), _o4527.Position - Vector3.new(0, _o4527.Size.Y / 2 + _o4528.HipHeight, 0)
    local _o4533, _o4534 = _o4529:getBlockPosition(_o4532 - Vector3.new(0, _o4531 / 2, 0)), _o4528.FloorMaterial ~= Enum.Material.Air
    if _o4523 and not _o4534 then
      if _o4532.Y >= _o4533.Y * _o4531 + _o4531 / 2 then
        table.insert(_o4530, _o4533)
      end
      return _o4530, nil
    end
    if _o4534 or not _o4524 or _o4532.Y < _o4524 * _o4531 + _o4531 / 2 - _o4521.ScaffoldDropTolerance then
      _o4524 = _o4533.Y
    end
    local _o4535 = _o4521:GetScaffoldVelocity(_o4527, _o4528)
    local _o4536 = _o4535.Magnitude > 0 and _o4535.Unit or Vector3.zero
    local _o4537, _o4538, _o4539 = _o4536 == Vector3.zero and 0 or math.max(_o4522 * _o4531, _o4535.Magnitude * (_o4526 or _o4521.ScaffoldLookahead)), {}, nil
    for _o4540 = 0, math.ceil(_o4537 / (_o4531 / 3)) do
      local _o4541 = _o4529:getBlockPosition(_o4527.Position + _o4536 * math.min(_o4540 * _o4531 / 3, _o4537))
      local _o4542 = Vector3.new(_o4541.X, _o4524, _o4541.Z)
      if _o4539 and _o4539.X ~= _o4542.X and _o4539.Z ~= _o4542.Z then
        local _o4543 = Vector3.new(_o4542.X, _o4524, _o4539.Z)
        if _o4525 and not table.find(_o4530, _o4543) then
          table.insert(_o4530, _o4543)
        elseif not _o4525 then
          table.insert(_o4538, _o4543)
        end
      end
      if not table.find(_o4530, _o4542) then
        table.insert(_o4530, _o4542)
      end
      _o4539 = _o4542
    end
    for _o4544, _o4545 in ipairs(_o4538) do
      if not table.find(_o4530, _o4545) then
        table.insert(_o4530, _o4545)
      end
    end
    return _o4530, _o4524
  end
  function _o4055.PlaceBlock(_o4546, _o4547, _o4548, _o4549)
    local _o4550 = _o4546:GetPlacementInfo(_o4548)
    if _o4549 and not _o4550.target or not _o4546:IsCellOpen(_o4548) or not _o4546:CanPlaceAt(_o4547, _o4548, _o4550) then
      return false
    end
    return pcall(_o4547.placeBlock, _o4547, _o4548, _o4550) and _o4546:IsBlockAt(_o4548)
  end
  function _o4055.PlaceFirstOpenBlock(_o4551, _o4552, _o4553, _o4554)
    for _o4555, _o4556 in ipairs(_o4553) do
      if not _o4551:IsBlockAt(_o4556) and _o4551:PlaceBlock(_o4552, _o4556, _o4554) then
        return true
      end
    end
    return false
  end
  function _o4055.GetBeds(_o4557)
    local _o4558 = {}
    for _o4559, _o4560 in ipairs(Services.CollectionService:GetTagged("bed")) do
      if _o4560:IsA("BasePart") then
        table.insert(_o4558, _o4560)
      end
    end
    return _o4558
  end
  function _o4055.IsOwnBed(_o4561, _o4562)
    local _o4563, _o4564 = _o4561:GetLocalTeam(), _o4562:GetAttribute("TeamId")
    return _o4563 ~= nil and _o4564 ~= nil and tostring(_o4564) == _o4563
  end
  function _o4055.GetOwnBed(_o4565)
    for _o4566, _o4567 in ipairs(_o4565:GetBeds()) do
      if _o4565:IsOwnBed(_o4567) then
        return _o4567
      end
    end
    return nil
  end
  function _o4055.GetBedName(_o4568, _o4569)
    local _o4570 = _o4569:GetAttribute("TeamId")
    local _o4571 = _o4570 ~= nil and _o4568:GetTeamName(_o4570)
    return _o4571 and _o4571 .. " Bed" or "Bed"
  end
  function _o4055.GetClosestEnemyBed(_o4572, _o4573, _o4574)
    local _o4575, _o4576, _o4577 = _o4572:GetRoot(), _o4573
    if not _o4575 then
      return nil
    end
    for _o4578, _o4579 in ipairs(_o4572:GetBeds()) do
      local _o4580 = (_o4579.Position - _o4575.Position).Magnitude
      if not _o4572:IsOwnBed(_o4579) and _o4580 <= _o4576 and _o4572:GetViewAngle(_o4579.Position) <= _o4574 / 2 then
        _o4577, _o4576 = _o4579, _o4580
      end
    end
    return _o4577
  end
  function _o4055.GetBreakTarget(_o4581, _o4582, _o4583)
    local _o4584, _o4585 = RaycastParams.new(), Utility:GetCharacterTimeout()
    _o4584.FilterType = Enum.RaycastFilterType.Exclude
    _o4584.FilterDescendantsInstances = _o4585 and {_o4585} or {}
    local _o4586 = Services.Workspace:Raycast(_o4582, _o4583.Position - _o4582, _o4584)
    return _o4586 and _o4586.Instance or _o4583
  end
  function _o4055.GetHead(_o4587)
    local _o4588 = Utility:GetCharacterTimeout()
    return _o4588 and _o4588:FindFirstChild("Head") or nil
  end
  function _o4055.GetBlockBreaker(_o4589)
    local _o4590 = _o4589:GetController("BlockBreakController")
    return _o4590 and _o4590.blockBreaker or nil
  end
  function _o4055.GetBreakRange(_o4591, _o4592, _o4593)
    local _o4594, _o4595 = pcall(_o4592.getRange, _o4592)
    return _o4594 and typeof(_o4595) == "number" and math.min(_o4593, _o4595) or _o4593
  end
  function _o4055.IsBreakReady(_o4596, _o4597)
    local _o4598, _o4599 = pcall(_o4597.getCooldown, _o4597)
    return _o4598 and typeof(_o4599) == "number" and tick() - (_o4597.lastHitTime or 0) >= _o4599
  end
  function _o4055.HitBlock(_o4600, _o4601, _o4602, _o4603)
    return pcall(_o4601.hitBlock, _o4601, _o4601.maid, Ray.new(_o4602, (_o4603 - _o4602).Unit))
  end
  function _o4055.EquipBreakingTool(_o4604, _o4605)
    local _o4606 = _o4604:GetItemMeta(_o4605.Name)
    local _o4607 = _o4606 and _o4606.block and _o4606.block.breakType
    return _o4607 ~= nil and _o4604:SwitchHotbarSlot(_o4604:FindBreakingSlot(_o4607)) or nil
  end
  function _o4055.GetBedCoverPositions(_o4608, _o4609, _o4610)
    local _o4611, _o4612 = {}, _o4608:GetBlockEngine()
    local _o4613, _o4614 = pcall(function()
      return _o4612:getBlockPosition(_o4609.Position)
    end)
    if not _o4613 or not _o4614 then
      return _o4611
    end
    for _o4615 = 1, _o4610 do
      for _o4616 = -_o4615, _o4615 do
        for _o4617 = 0, _o4615 do
          for _o4618 = -_o4615, _o4615 do
            if math.abs(_o4616) + _o4617 + math.abs(_o4618) == _o4615 then
              table.insert(_o4611, _o4614 + Vector3.new(_o4616, _o4617, _o4618))
            end
          end
        end
      end
    end
    return _o4611
  end
  function _o4055.IsNearCharacter(_o4619, _o4620, _o4621)
    local _o4622, _o4623 = _o4620 * _o4619:GetBlockSize(), _o4621.Position + _o4621.AssemblyLinearVelocity * Vector3.new(1, 0, 1) * _o4619.CoverLookahead
    return (_o4622 - _o4621.Position).Magnitude < _o4619.CoverClearance or (_o4622 - _o4623).Magnitude < _o4619.CoverClearance
  end
  function _o4055.GetOpenCoverPositions(_o4624, _o4625, _o4626, _o4627)
    local _o4628, _o4629 = {}, 0
    for _o4630, _o4631 in ipairs(_o4624:GetBedCoverPositions(_o4625, _o4626)) do
      if not _o4624:IsBlockAt(_o4631) then
        _o4629 = _o4629 + 1
        if not _o4624:IsNearCharacter(_o4631, _o4627) and _o4624:IsCellOpen(_o4631) then
          table.insert(_o4628, _o4631)
        end
      end
    end
    return _o4628, _o4629
  end
  function _o4055.GetShopItems(_o4632)
    local _o4633 = _o4632:GetBedwarsShop()
    return _o4633 and _o4633.ShopItems or {}
  end
  function _o4055.GetShopItemName(_o4634, _o4635)
    local _o4636 = _o4634:GetItemMeta(_o4635.itemType)
    return _o4636 and _o4636.displayName or _o4635.itemType
  end
  function _o4055.GetShopItemNames(_o4637)
    local _o4638, _o4639 = {}, {}
    for _o4640, _o4641 in ipairs(_o4637:GetShopItems()) do
      local _o4642 = typeof(_o4641) == "table" and _o4637:GetShopItemName(_o4641)
      if typeof(_o4642) == "string" and not _o4639[_o4642] then
        _o4639[_o4642] = true
        table.insert(_o4638, _o4642)
      end
    end
    return #_o4638 > 0 and _o4638 or {"None"}
  end
  function _o4055.CanBuyShopItem(_o4643, _o4644, _o4645, _o4646)
    local _o4647 = _o4644.alreadyPurchasedMap
    if typeof(_o4647) == "table" and _o4647[_o4645.itemType] ~= nil then
      return false
    end
    local _o4648, _o4649 = pcall(_o4644.getDisabledStatus, _o4644, _o4645)
    if not _o4648 or _o4649 ~= nil or not _o4645.currency then
      return false
    end
    local _o4650 = _o4643:GetItemTypes()
    local _o4651 = _o4650 and _o4645.currency == _o4650.IRON and _o4646 or 0
    return _o4643:GetItemAmount(_o4645.currency) - (_o4645.price or 0) >= _o4651
  end
  function _o4055.BuyNextItem(_o4652, _o4653)
    local _o4654, _o4655, _o4656 = _o4652:GetBedwarsShop(), _o4652:GetController("BedwarsShopController"), _o4652:GetNetClient("BedwarsPurchaseItem")
    if not _o4654 or not _o4655 or not _o4656 or not _o4652:HasRemoteBudget("BedwarsPurchaseItem") then
      return nil
    end
    local _o4657 = _o4652:GetNearestTagged("BedwarsItemShop", _o4653.OnlyNear and _o4653.Range or math.huge)
    if _o4653.OnlyNear and not _o4657 then
      return nil
    end
    local _o4658 = _o4657 and _o4657:GetAttribute("Id") or nil
    for _o4659, _o4660 in ipairs(_o4652:GetShopItems()) do
      local _o4661 = typeof(_o4660) == "table" and _o4652:GetShopItemName(_o4660)
      if _o4661 and _o4653.Selected[_o4661] then
        local _o4662, _o4663 = pcall(_o4654.getShopItem, _o4660.itemType, Utility:GetPlayer(), {shopId = _o4658})
        if _o4662 and typeof(_o4663) == "table" and _o4652:CanBuyShopItem(_o4655, _o4663, _o4653.IronReserve) then
          _o4652:TrackRemote("BedwarsPurchaseItem")
          local _o4664, _o4665 = pcall(_o4656.CallServer, _o4656, {shopItem = _o4663, shopId = _o4658})
          if _o4664 and _o4665 then
            return _o4661, false
          end
          return nil, true
        end
      end
    end
    return nil, false
  end
  function _o4055.GetTeamUpgradeNames(_o4666)
    local _o4667 = _o4666:GetTeamUpgradeMeta()
    if not _o4667 then
      return {"None"}
    end
    local _o4668, _o4669 = pcall(_o4667.getSortedTeamUpgrades)
    local _o4670, _o4671 = pcall(_o4667.getTeamUpgradeMetaForQueue)
    if not _o4668 or not _o4670 or typeof(_o4669) ~= "table" or typeof(_o4671) ~= "table" then
      return {"None"}
    end
    local _o4672 = {}
    for _o4673, _o4674 in ipairs(_o4669) do
      local _o4675 = _o4671[_o4674]
      if _o4675 and typeof(_o4675.name) == "string" then
        table.insert(_o4672, _o4675.name)
      end
    end
    return #_o4672 > 0 and _o4672 or {"None"}
  end
  function _o4055.BuyNextTeamUpgrade(_o4676, _o4677)
    local _o4678, _o4679, _o4680 = _o4676:GetController("TeamUpgradeController"), _o4676:GetTeamUpgradeMeta(), _o4676:GetTeamUpgradeUtil()
    if not _o4678 or not _o4679 or not _o4680 or not _o4676:HasRemoteBudget("RequestPurchaseTeamUpgrade") then
      return nil
    end
    if _o4677.OnlyNear and not _o4676:GetNearestTagged("TeamUpgradeShopkeeper", _o4677.Range) then
      return nil
    end
    local _o4681, _o4682 = pcall(_o4679.getSortedTeamUpgrades)
    local _o4683, _o4684 = pcall(_o4679.getTeamUpgradeMetaForQueue)
    local _o4685, _o4686 = pcall(_o4678.getCurrentTeamUpgrades, _o4678)
    if not _o4681 or not _o4683 or typeof(_o4682) ~= "table" or typeof(_o4684) ~= "table" then
      return nil
    end
    if not _o4685 or typeof(_o4686) ~= "table" then
      _o4686 = {}
    end
    for _o4687, _o4688 in ipairs(_o4682) do
      local _o4689 = _o4684[_o4688]
      if _o4689 and _o4677.Selected[_o4689.name] then
        local _o4690 = typeof(_o4686[_o4688]) == "number" and _o4686[_o4688] or 0
        local _o4691 = typeof(_o4689.tiers) == "table" and _o4689.tiers[_o4690 + 1]
        if _o4691 and _o4676:GetItemAmount(_o4680.TEAM_UPGRADE_RESOURCE) - (_o4691.cost or 0) >= _o4677.DiamondReserve then
          _o4676:TrackRemote("RequestPurchaseTeamUpgrade")
          local _o4692, _o4693 = pcall(_o4678.requestPurchaseTeamUpgrade, _o4678, _o4688)
          return _o4692 and _o4693 and _o4689.name or nil
        end
      end
    end
    return nil
  end
  function _o4055.FindHealingSlot(_o4694, _o4695)
    local _o4696, _o4697, _o4698
    for _o4699, _o4700 in ipairs(_o4694:GetHotbarSlots()) do
      local _o4701 = typeof(_o4700) == "table" and _o4700.item
      local _o4702 = _o4701 and _o4694:GetItemMeta(_o4701.itemType)
      local _o4703 = _o4702 and _o4702.consumable
      if _o4703 and _o4703.requiresMissingHealth and typeof(_o4703.consumeTime) == "number" then
        local _o4704 = _o4697 == nil
        if not _o4704 and _o4695 == "Weakest First" then
          _o4704 = _o4703.consumeTime < _o4697
        elseif not _o4704 then
          _o4704 = _o4703.consumeTime > _o4697
        end
        if _o4704 then
          _o4696, _o4697, _o4698 = _o4699 - 1, _o4703.consumeTime, _o4701.itemType
        end
      end
    end
    return _o4696, _o4698, _o4697
  end
  function _o4055.TryConsume(_o4705, _o4706)
    if _o4705:GetHealthPercent() > _o4706.Threshold or not _o4705:HasRemoteBudget("StartConsume") or not _o4705:HasRemoteBudget("ConsumeItem") then
      return false
    end
    local _o4707, _o4708, _o4709 = _o4705:FindHealingSlot(_o4706.Priority)
    if not _o4707 then
      return false
    end
    local _o4710 = _o4705:GetSelectedHotbarSlot()
    _o4705:SelectHotbarSlot(_o4707)
    if not _o4705:WaitForHandItem(_o4708, _o4705.HandSwitchTimeout) then
      _o4705:SelectHotbarSlot(_o4710)
      return false
    end
    task.wait(_o4705.InputHoldBuffer)
    _o4705:TrackRemote("StartConsume")
    _o4705:TrackRemote("ConsumeItem")
    _o4705:HoldMouse(_o4709 + _o4705.InputHoldBuffer)
    task.wait(_o4705.InputHoldBuffer)
    _o4705:SelectHotbarSlot(_o4710)
    return true
  end
  function _o4055.GetSlotState(_o4711)
    local _o4712, _o4713, _o4714 = _o4711:GetDependency(_o4711.InventoryDraggingId), _o4711:GetObservedInventory()
    local _o4715 = _o4714 and _o4714.slotSnapshot
    local _o4716 = _o4715 and _o4715.player
    return _o4712, _o4716 and _o4716.slots or nil
  end
  function _o4055.IsSortedHotbarSlot(_o4717, _o4718, _o4719)
    local _o4720 = _o4718.container == "hotbar" and _o4719[_o4718.index + 1]
    return _o4720 ~= nil and _o4720 ~= "None" and _o4717:GetItemCategory(_o4718.itemType) == _o4720
  end
  function _o4055.SwapNextHotbarItem(_o4721, _o4722)
    local _o4723, _o4724 = _o4721:GetSlotState()
    if not _o4723 then
      return false
    end
    if not _o4724 then
      pcall(function()
        _o4723:refresh():await()
      end)
      return false
    end
    for _o4725, _o4726 in ipairs(_o4722) do
      local _o4727, _o4728 = _o4725 - 1, nil
      for _o4729, _o4730 in ipairs(_o4724) do
        if _o4730.container == "hotbar" and _o4730.index == _o4727 and _o4730.itemType then
          _o4728 = _o4730
          break
        end
      end
      if _o4726 ~= "None" and not (_o4728 and _o4721:GetItemCategory(_o4728.itemType) == _o4726) then
        for _o4731, _o4732 in ipairs(_o4724) do
          local _o4733 = _o4732.itemType and (_o4732.container == "hotbar" or _o4732.container == "inventory" or _o4732.container == "backpack")
          if _o4733 and not _o4721:IsSortedHotbarSlot(_o4732, _o4722) and _o4721:GetItemCategory(_o4732.itemType) == _o4726 then
            if not _o4721:HasRemoteBudget("TransactSlots") then
              return false
            end
            _o4721:TrackRemote("TransactSlots")
            return pcall(function()
              return _o4723:transact({operation = "swap_hotbar", slot = {container = _o4732.container, index = _o4732.index}, target = {container = "hotbar", index = _o4727}}):await()
            end)
          end
        end
      end
    end
    return false
  end
  function _o4055.SortHotbar(_o4734, _o4735)
    local _o4736 = 0
    for _o4737 = 1, #_o4735 do
      if not _o4734:SwapNextHotbarItem(_o4735) then
        break
      end
      _o4736 = _o4736 + 1
    end
    return _o4736
  end
  function _o4055.StartSprint(_o4738)
    local _o4739, _o4740 = _o4738:GetController("SprintController"), _o4738:GetHumanoid()
    if not _o4739 or not _o4740 or _o4740.MoveDirection.Magnitude < 0.10000000000000001 or _o4739.blockSprint then
      return false
    end
    local _o4741, _o4742 = pcall(_o4739.isSprinting, _o4739)
    if not _o4741 or _o4742 then
      return false
    end
    return pcall(_o4739.startSprinting, _o4739)
  end
  function _o4055.PickupNearbyDrops(_o4743, _o4744)
    local _o4745, _o4746, _o4747 = _o4743:GetRoot(), _o4743:GetNetClient("PickupItemDrop"), {}
    if not _o4745 or not _o4746 then
      return 0
    end
    for _o4748, _o4749 in ipairs(Services.CollectionService:GetTagged("ItemDrop")) do
      local _o4750, _o4751 = _o4743:GetInstancePosition(_o4749), _o4749:GetAttribute("ClientPickupAttemptTime")
      local _o4752 = _o4750 and (_o4750 - _o4745.Position).Magnitude
      if _o4752 and _o4752 <= _o4744.Range and (typeof(_o4751) ~= "number" or tick() - _o4751 > _o4743.PickupAttemptCooldown) and (not _o4744.SkipFull or not _o4743:IsFullStack(_o4749.Name)) then
        table.insert(_o4747, {Drop = _o4749, Distance = _o4752})
      end
    end
    table.sort(_o4747, function(_o4753, _o4754)
      return _o4753.Distance < _o4754.Distance
    end)
    local _o4755 = 0
    for _o4756, _o4757 in ipairs(_o4747) do
      if _o4755 >= _o4744.MaxDrops or not _o4743:HasRemoteBudget("PickupItemDrop") then
        break
      end
      _o4757.Drop:SetAttribute("ClientPickupAttemptTime", tick())
      _o4743:TrackRemote("PickupItemDrop")
      pcall(_o4746.CallServerAsync, _o4746, {itemDrop = _o4757.Drop})
      _o4755 = _o4755 + 1
    end
    return _o4755
  end
  function _o4055.GetObservedChest(_o4758)
    local _o4759 = Utility:GetCharacterTimeout()
    local _o4760 = _o4759 and _o4759:FindFirstChild("ObservedChestFolder")
    return _o4760 and _o4760.Value or nil
  end
  function _o4055.TakeChestItems(_o4761, _o4762, _o4763)
    local _o4764, _o4765 = _o4761:GetNetClient("ChestGetItem", "Inventory"), 0
    if not _o4764 then
      return 0
    end
    for _o4766, _o4767 in ipairs(_o4762:GetChildren()) do
      if not _o4761:HasRemoteBudget("ChestGetItem") then
        break
      end
      _o4761:TrackRemote("ChestGetItem")
      local _o4768, _o4769 = pcall(_o4764.CallServer, _o4764, _o4762, _o4767)
      if _o4768 and _o4769 then
        _o4765 = _o4765 + 1
      end
      task.wait(_o4763)
    end
    return _o4765
  end
  function _o4055.StealNearestChest(_o4770, _o4771)
    if _o4771.Mode == "Legit" then
      local _o4772 = _o4770:GetObservedChest()
      return _o4772 and #_o4772:GetChildren() > 0 and _o4770:TakeChestItems(_o4772, _o4771.Delay) or 0
    end
    local _o4773, _o4774, _o4775, _o4776 = _o4770:GetRoot(), _o4770:GetNetClient("SetObservedChest", "Inventory"), _o4770:GetItemTypes(), math.min(_o4771.Range, _o4770:GetChestRange())
    if not _o4773 or not _o4774 then
      return 0
    end
    for _o4777, _o4778 in ipairs(Services.CollectionService:GetTagged("chest")) do
      local _o4779 = _o4778:FindFirstChild("ChestFolderValue")
      local _o4780, _o4781 = _o4779 and _o4779.Value, _o4770:GetInstancePosition(_o4778)
      if _o4780 and _o4781 and not (_o4775 and _o4778.Name == _o4775.TEAM_CRATE) and (_o4781 - _o4773.Position).Magnitude <= _o4776 and #_o4780:GetChildren() > 0 and _o4770:HasRemoteBudget("SetObservedChest", 2) then
        _o4770:TrackRemote("SetObservedChest")
        pcall(_o4774.SendToServer, _o4774, _o4780)
        task.wait(_o4770.ChestOpenDelay)
        local _o4782 = _o4770:TakeChestItems(_o4780, _o4771.Delay)
        if _o4771.Close then
          _o4770:TrackRemote("SetObservedChest")
          pcall(_o4774.SendToServer, _o4774, nil)
        end
        return _o4782
      end
    end
    return 0
  end
  function _o4055.GetOreGenerators(_o4783, _o4784)
    local _o4785 = {}
    for _o4786, _o4787 in ipairs(Services.CollectionService:GetTagged(_o4783.OreGeneratorTag)) do
      local _o4788 = _o4787:GetAttribute("Id")
      local _o4789 = typeof(_o4788) == "string" and _o4788:match("^(%a+)_%d+$")
      if _o4789 and _o4784[_o4789:sub(1, 1):upper() .. _o4789:sub(2)] and _o4787:IsA("BasePart") then
        table.insert(_o4785, {Instance = _o4787, Ore = _o4789, Position = _o4787.Position})
      end
    end
    return _o4785
  end
  function _o4055.CountOreDrops(_o4790, _o4791)
    local _o4792 = 0
    for _o4793, _o4794 in ipairs(Services.CollectionService:GetTagged("ItemDrop")) do
      local _o4795 = _o4794.Name == _o4791.Ore and _o4790:GetInstancePosition(_o4794)
      if _o4795 and (_o4795 - _o4791.Position).Magnitude <= _o4790.OreDropRadius then
        _o4792 = _o4792 + 1
      end
    end
    return _o4792
  end
  function _o4055.CountEnemiesNear(_o4796, _o4797)
    local _o4798, _o4799, _o4800 = _o4796:GetEntityUtil(), _o4796:GetLocalEntity(), 0
    if not _o4798 or not _o4799 then
      return 0
    end
    local _o4801, _o4802 = pcall(_o4798.getAliveEnemyEntityInstances, _o4798, _o4799)
    for _o4803, _o4804 in ipairs(_o4801 and _o4802 or {}) do
      local _o4805 = _o4804.PrimaryPart
      if _o4805 and Services.Players:GetPlayerFromCharacter(_o4804) and (_o4805.Position - _o4797).Magnitude <= _o4796.OreDangerRadius then
        _o4800 = _o4800 + 1
      end
    end
    return _o4800
  end
  function _o4055.PickOreGenerator(_o4806, _o4807, _o4808, _o4809)
    local _o4810, _o4811
    for _o4812, _o4813 in ipairs(_o4807) do
      local _o4814 = (_o4813.Position - _o4808.Position).Magnitude
      local _o4815 = -_o4814
      if _o4809 == "Most Drops" then
        _o4815 = _o4806:CountOreDrops(_o4813) * 1000 - _o4814
      elseif _o4809 == "Safest" then
        _o4815 = -_o4806:CountEnemiesNear(_o4813.Position) * 1000 - _o4814
      end
      if _o4811 == nil or _o4815 > _o4811 then
        _o4810, _o4811 = _o4813, _o4815
      end
    end
    return _o4810
  end
  function _o4055.IsOreTargetValid(_o4816, _o4817, _o4818)
    if not _o4817 or not _o4817.Instance.Parent then
      return false
    end
    for _o4819, _o4820 in ipairs(_o4818) do
      if _o4820.Instance == _o4817.Instance then
        return true
      end
    end
    return false
  end
  function _o4055.GetWalkParams(_o4821)
    local _o4822, _o4823 = RaycastParams.new(), {}
    for _o4824, _o4825 in ipairs(Services.Players:GetPlayers()) do
      if _o4825.Character then
        table.insert(_o4823, _o4825.Character)
      end
    end
    _o4822.FilterType = Enum.RaycastFilterType.Exclude
    _o4822.FilterDescendantsInstances = _o4823
    return _o4822
  end
  function _o4055.IsWalkBlocked(_o4826, _o4827, _o4828, _o4829, _o4830)
    local _o4831 = _o4827.Position - Vector3.new(0, _o4827.Size.Y / 2 + _o4828.HipHeight - 1, 0)
    return Services.Workspace:Raycast(_o4831, _o4829 * _o4826.WalkProbeDistance, _o4830) ~= nil
  end
  function _o4055.HasGroundAhead(_o4832, _o4833, _o4834, _o4835, _o4836, _o4837)
    local _o4838, _o4839 = _o4833.Size.Y / 2 + _o4834.HipHeight, _o4833.Position + _o4835 * _o4832:GetBlockSize()
    return Services.Workspace:Raycast(_o4839, Vector3.new(0, -(_o4838 + _o4836), 0), _o4837) ~= nil
  end
  function _o4055.GetTravelWaypoint(_o4840, _o4841, _o4842, _o4843)
    local _o4844, _o4845 = Vector3.new(_o4842.X - _o4841.X, 0, _o4842.Z - _o4841.Z), _o4842.Y + _o4843
    if _o4844.Magnitude <= 0.5 then
      return _o4842
    elseif _o4841.Y < _o4845 - 0.5 then
      return Vector3.new(_o4841.X, _o4845, _o4841.Z)
    end
    return Vector3.new(_o4842.X, _o4841.Y, _o4842.Z)
  end
  function _o4055.StepRootToward(_o4846, _o4847, _o4848, _o4849, _o4850, _o4851)
    local _o4852 = _o4846:GetRoot()
    if not _o4852 then
      return false
    end
    local _o4853 = _o4848 and _o4847 or _o4846:GetTravelWaypoint(_o4852.Position, _o4847, _o4851)
    local _o4854 = _o4853 - _o4852.Position
    local _o4855 = _o4848 and _o4854.Magnitude or _o4849 * _o4850
    local _o4856 = _o4854.Magnitude <= _o4855 and _o4853 or _o4852.Position + _o4854.Unit * _o4855
    _o4852.CFrame = CFrame.new(_o4856) * _o4852.CFrame.Rotation
    _o4852.AssemblyLinearVelocity = Vector3.zero
    return _o4856 == _o4847
  end
  function _o4055.FindTravelTestSpot(_o4857, _o4858)
    local _o4859, _o4860 = _o4857:GetHumanoid(), _o4857:GetWalkParams()
    local _o4861 = _o4858.Size.Y / 2 + (_o4859 and _o4859.HipHeight or 2)
    for _o4862 = 0, 7 do
      local _o4863 = math.rad(_o4862 * 45)
      local _o4864 = _o4858.Position + Vector3.new(math.cos(_o4863), 0, math.sin(_o4863)) * _o4857.TravelTestDistance
      local _o4865 = Services.Workspace:Raycast(_o4864 + Vector3.new(0, 6, 0), Vector3.new(0, -(12 + _o4861), 0), _o4860)
      if _o4865 then
        return _o4865.Position + Vector3.new(0, _o4861, 0)
      end
    end
    return nil
  end
  function _o4055.GetDropName(_o4866, _o4867)
    local _o4868 = _o4866:GetItemMeta(_o4867.Name)
    return _o4868 and _o4868.displayName or _o4867.Name
  end
  function _o4055.GetWorldObjectType(_o4869, _o4870)
    local _o4871 = _o4869:GetItemTypes()
    if _o4870.Name == "GeneratorAdornee" then
      return "Generators"
    elseif Services.CollectionService:HasTag(_o4870, "BedwarsItemShop") then
      return "Item Shops"
    elseif Services.CollectionService:HasTag(_o4870, "TeamUpgradeShopkeeper") then
      return "Upgrade Shops"
    elseif _o4871 and _o4870.Name == _o4871.TEAM_CRATE then
      return "Team Crates"
    end
    return nil
  end
  function _o4055.GetWorldObjects(_o4872, _o4873, _o4874)
    local _o4875, _o4876, _o4877, _o4878 = {}, {}, _o4872:GetRoot(), {}
    if not _o4877 then
      return _o4875
    end
    for _o4879, _o4880 in ipairs(Services.Workspace:GetChildren()) do
      table.insert(_o4878, _o4880)
    end
    for _o4881, _o4882 in ipairs({"BedwarsItemShop", "TeamUpgradeShopkeeper"}) do
      for _o4883, _o4884 in ipairs(Services.CollectionService:GetTagged(_o4882)) do
        if _o4884.Parent ~= Services.Workspace then
          table.insert(_o4878, _o4884)
        end
      end
    end
    for _o4885, _o4886 in ipairs(_o4878) do
      local _o4887 = _o4872:GetWorldObjectType(_o4886)
      if _o4887 then
        local _o4888 = _o4872:GetInstancePosition(_o4886)
        _o4876[_o4887] = (_o4876[_o4887] or 0) + 1
        if _o4873[_o4887] and _o4888 and (_o4888 - _o4877.Position).Magnitude <= _o4874 then
          _o4875[string.sub(_o4887, 1, -2) .. " " .. _o4876[_o4887]] = _o4888
        end
      end
    end
    return _o4875
  end
  function _o4055.GetQueueNames(_o4889)
    local _o4890, _o4891, _o4892 = _o4889:GetQueueTypes(), _o4889:GetQueueMetaModule(), {}
    if not _o4890 or not _o4891 then
      return {"None"}
    end
    for _o4893, _o4894 in pairs(_o4890) do
      local _o4895, _o4896 = pcall(_o4891.getQueueMeta, _o4894)
      if _o4895 and typeof(_o4896) == "table" and typeof(_o4896.title) == "string" and not _o4896.disabled and not table.find(_o4892, _o4896.title) then
        table.insert(_o4892, _o4896.title)
      end
    end
    table.sort(_o4892)
    return #_o4892 > 0 and _o4892 or {"None"}
  end
  function _o4055.GetQueueTypeByName(_o4897, _o4898)
    local _o4899, _o4900 = _o4897:GetQueueTypes(), _o4897:GetQueueMetaModule()
    if not _o4899 or not _o4900 then
      return nil
    end
    for _o4901, _o4902 in pairs(_o4899) do
      local _o4903, _o4904 = pcall(_o4900.getQueueMeta, _o4902)
      if _o4903 and typeof(_o4904) == "table" and _o4904.title == _o4898 and not _o4904.disabled then
        return _o4902
      end
    end
    return nil
  end
  function _o4055.IsQueueIdle(_o4905)
    local _o4906, _o4907 = _o4905:GetClientStore(), _o4905:GetQueueStates()
    local _o4908, _o4909 = pcall(function()
      return _o4906:getState().Party
    end)
    if not _o4908 or typeof(_o4909) ~= "table" or not _o4907 then
      return false
    end
    local _o4910 = _o4909.leader
    local _o4911 = typeof(_o4910) ~= "table" or _o4910.userId == Utility:GetPlayer().UserId
    return _o4911 and _o4909.queueState == _o4907.NONE
  end
  function _o4055.GetAutoQueueType(_o4912, _o4913, _o4914)
    local _o4915 = _o4912:GetPlaceUtil()
    if not _o4915 or not _o4912:IsQueueIdle() then
      return nil
    end
    local _o4916, _o4917 = pcall(_o4915.isLobbyServer)
    if _o4916 and _o4917 then
      return _o4912:GetQueueTypeByName(_o4913)
    end
    local _o4918, _o4919 = _o4912:GetController("MatchController"), _o4912:GetMatchStates()
    if not _o4914 or not _o4918 or not _o4919 then
      return nil
    end
    local _o4920, _o4921, _o4922 = pcall(function()
      return _o4918:getMatchState(), _o4918:getQueueType()
    end)
    return _o4920 and _o4921 == _o4919.POST and _o4922 or nil
  end
  function _o4055.JoinQueue(_o4923, _o4924)
    local _o4925 = _o4923:GetController("QueueController")
    return _o4925 ~= nil and pcall(_o4925.joinQueue, _o4925, _o4924)
  end
  return _o4055
end
_o3679["Games/BedWars/Loader.lua"] = function(...)
  return function(_o4926)
    local _o4927 = {MainTabGroup = _o4926:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o4926:TabGroup({Name = "Player"}), ThirdTabGroup = _o4926:TabGroup({Name = "Universal"}), FourthTabGroup = _o4926:TabGroup({Name = "Utilities"}), FifthTabGroup = _o4926:TabGroup({Name = "Settings"})}
    local _o4928 = {Fighting = _o4927.MainTabGroup:Tab({Name = "Fighting", Image = "rbxassetid://10734975692"}), Building = _o4927.MainTabGroup:Tab({Name = "Building", Image = "rbxassetid://10709810463"}), Farming = _o4927.MainTabGroup:Tab({Name = "Farming", Image = "rbxassetid://10723396000"}), Assists = _o4927.MainTabGroup:Tab({Name = "Assists", Image = "rbxassetid://10709782230"}), Player = _o4927.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleports = _o4927.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o4927.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Combat = _o4927.SecondaryTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Universal = _o4927.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o4927.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o4927.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o4927.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o4927.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o4927.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o4927.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o4929 = {["Kill Aura"] = _o4928.Fighting:Section({Side = "Left"}), ["Projectile Redirect"] = _o4928.Fighting:Section({Side = "Left"}), ["Damage Control"] = _o4928.Fighting:Section({Side = "Right"}), ["Enhance Charge"] = _o4928.Fighting:Section({Side = "Right"}), ["Auto Shoot"] = _o4928.Fighting:Section({Side = "Right"}), ["Scaffold Builder"] = _o4928.Building:Section({Side = "Left"}), ["Bed Breaker"] = _o4928.Building:Section({Side = "Right"}), ["Bed Protection"] = _o4928.Building:Section({Side = "Right"}), ["Ore Farming"] = _o4928.Farming:Section({Side = "Left"}), ["Shop Automation"] = _o4928.Farming:Section({Side = "Left"}), ["Loot Collection"] = _o4928.Farming:Section({Side = "Right"}), ["Player Utilities"] = _o4928.Assists:Section({Side = "Left"}), ["Queue Automation"] = _o4928.Assists:Section({Side = "Right"}), ["Client Movement"] = _o4928.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o4928.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o4928.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o4928.Teleports:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o4928.Teleports:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Perception Options"] = _o4928.Visuals:Section({Side = "Right"}), ["Extrasensory Perception"] = _o4928.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o4928.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o4928.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o4928.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Universal Aimbot"] = _o4928.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Aim Assist"] = _o4928.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Player Flinging"] = _o4928.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o4928.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o4928.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o4928.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o4928.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o4928.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o4928.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o4928.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o4928.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o4928.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o4928.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o4928.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o4928.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o4928.Server:Section({Side = "Left"}), ["Server Information"] = _o4928.Server:Section({Side = "Left"}), ["Player Information"] = _o4928.Server:Section({Side = "Left"}), ["Staff Watch"] = _o4928.Server:Section({Side = "Right"}), ["Server Logs"] = _o4928.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o4928.Server:Section({Side = "Right"}), ["Developer Mode"] = _o4928.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o4928.Debug:Section({Side = "Right"}), ["Log Reports"] = _o4928.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o4928.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o4928.Settings:Section({Side = "Right"})}
    return {TabGroups = _o4927, AvailableTabs = _o4928, Sections = _o4929}
  end
end
_o3679["Games/BedWars/Pre.lua"] = function(...)
  getgenv().BedWarsLibrary = require("Games/BedWars/Library/BedWarsLibrary.lua")
  Utility:HookNamecall("BedWarsRemoteWatch", function(_o4930, _o4931)
    if checkcaller() or not BedWarsLibrary:IsWatchedRemote(_o4930, _o4931) then
      return false
    end
    BedWarsLibrary:TrackRemote(_o4930.Name)
    return false
  end)
end
if type(_o3677) == "function" then
  _o3677(_o3679, _o3678, _o3680, _o3681)
end
return true
