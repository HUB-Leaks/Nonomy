local _o1559 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o1560 = {}
local _o1561 = {}
local _o1562 = {["Games/Combat Warriors/Features/Airdrop Collector.lua"] = "Airdrop Collector", ["Games/Combat Warriors/Features/Auto Parry.lua"] = "Auto Parry", ["Games/Combat Warriors/Features/Character Enhancements.lua"] = "Character Enhancements", ["Games/Combat Warriors/Features/Combat Alerts.lua"] = "Combat Alerts", ["Games/Combat Warriors/Features/Combat Enhancements.lua"] = "Combat Enhancements", ["Games/Combat Warriors/Features/Hitbox Extender.lua"] = "Hitbox Extender", ["Games/Combat Warriors/Features/Kill Aura.lua"] = "Kill Aura", ["Games/Combat Warriors/Features/Perception Options.lua"] = "Perception Options", ["Games/Combat Warriors/Features/Respawn Options.lua"] = "Respawn Options", ["Games/Combat Warriors/Features/Weapon Modifications.lua"] = "Weapon Modifications"}
local _o1563 = {["Games/Combat Warriors/Features/Airdrop Collector.lua"] = {}, ["Games/Combat Warriors/Features/Auto Parry.lua"] = {}, ["Games/Combat Warriors/Features/Character Enhancements.lua"] = {}, ["Games/Combat Warriors/Features/Combat Alerts.lua"] = {}, ["Games/Combat Warriors/Features/Combat Enhancements.lua"] = {"hookfunction"}, ["Games/Combat Warriors/Features/Hitbox Extender.lua"] = {}, ["Games/Combat Warriors/Features/Kill Aura.lua"] = {}, ["Games/Combat Warriors/Features/Perception Options.lua"] = {}, ["Games/Combat Warriors/Features/Respawn Options.lua"] = {}, ["Games/Combat Warriors/Features/Weapon Modifications.lua"] = {}}
_o1561["Games/Combat Warriors/Features/Airdrop Collector.lua"] = function(...)
  local _o1564 = "Airdrop Collector"
  Sections[_o1564]:Toggle({Name = "Enable Auto Collect Airdrop", KeybindEnabled = true, Default = false, Callback = function(_o1565)
  end}, "WriteHere")
  Sections[_o1564]:CheckBox({Name = "Return After Collect", Default = true, Callback = function(_o1566)
  end}, "WriteHere")
  Sections[_o1564]:CheckBox({Name = "Skip Contested Airdrops", Default = true, Callback = function(_o1567)
  end}, "WriteHere")
  Sections[_o1564]:Slider({Name = "Airdrop Max Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 5000, Default = 1000, Callback = function(_o1568)
  end}, "WriteHere")
  Sections[_o1564]:Slider({Name = "Airdrop Tween Speed", DisplayMethod = "Round", Minimum = 16, Maximum = 200, Default = 60, Callback = function(_o1569)
  end}, "WriteHere")
  Sections[_o1564]:Slider({Name = "Airdrop Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o1570)
  end}, "WriteHere")
  Sections[_o1564]:Dropdown({Name = "Airdrop Travel Method", Search = false, Multi = false, Required = true, Options = {"Tween", "Teleport"}, Default = 1, Callback = function(_o1571)
  end}, "WriteHere")
end
_o1561["Games/Combat Warriors/Features/Auto Parry.lua"] = function(...)
  local _o1572 = "Auto Parry"
  Sections[_o1572]:Toggle({Name = "Enable Auto Parry", KeybindEnabled = true, Default = false, Callback = function(_o1573)
    if not _o1573 then
      Utility:KillMaidInstance("AutoParry")
      return
    end
    local _o1574, _o1575, _o1576 = CombatWarriorsLibrary:GetAnimationIds(CombatWarriorsLibrary.AttackAnimationPrefixes), setmetatable({}, {__mode = "k"}), 0
    Maid.AutoParry = Services.RunService.Heartbeat:Connect(function()
      local _o1577 = NonomyLibrary:ReturnFeatures()
      local _o1578, _o1579, _o1580 = _o1577["Detection_Range"]:GetValue(), _o1577["Parry_Range"]:GetValue(), CombatWarriorsLibrary:GetLocalRoot()
      if not _o1580 then
        return
      end
      for _o1581, _o1582 in ipairs(CombatWarriorsLibrary:GetOtherCharacters(_o1577["Parry_Ignored_Players"]:GetSelectedPlayers())) do
        local _o1583 = false
        repeat
          local _o1584 = _o1582:FindFirstChild("HumanoidRootPart")
          local _o1585 = _o1584 and CombatWarriorsLibrary:GetDistanceFromSelf(_o1584.Position)
          if not _o1585 or _o1585 > _o1578 or not CombatWarriorsLibrary:IsAlive(_o1582) then
            _o1583 = true
            break
          end
          for _o1586, _o1587 in ipairs(CombatWarriorsLibrary:GetPlayingTracks(_o1582)) do
            local _o1588 = false
            repeat
              if _o1575[_o1587] or not _o1587.Animation or not _o1574[_o1587.Animation.AnimationId] then
                _o1588 = true
                break
              end
              _o1575[_o1587] = true
              local _o1589 = CombatWarriorsLibrary:GetPredictedPosition(_o1582, _o1577["Movement_Prediction"]:GetValue())
              local _o1590 = _o1589 and CombatWarriorsLibrary:GetDistanceFromSelf(_o1589) or _o1585
              local _o1591, _o1592, _o1593, _o1594 = math.min(_o1590, _o1585) <= _o1579, not _o1577["Check_If_Facing"].State or CombatWarriorsLibrary:IsFacing(_o1582, _o1580.Position, _o1577["Facing_Threshold"]:GetValue() / 50 - 1), math.random(1, 100) <= _o1577["Parry_Chance"]:GetValue(), tick() - _o1576 > 0.40000000000000002
              local _o1595 = _o1591 and _o1592 and _o1593 and _o1594
              if _o1577["Debug_Mode"].State then
                Utility:Notify("Auto Parry", CombatWarriorsLibrary:FormatParryReport(_o1582.Name, _o1579, _o1590, _o1595), 3)
                if _o1589 then
                  Services.Debris:AddItem(CombatWarriorsLibrary:CreateMarker(_o1589), 1)
                end
              end
              if not _o1595 then
                _o1588 = true
                break
              end
              _o1576 = tick()
              task.spawn(function()
                local _o1596 = _o1577["Parry_Reaction_Delay"]:GetMinimum()
                local _o1597 = _o1596 + math.random() * (_o1577["Parry_Reaction_Delay"]:GetMaximum() - _o1596)
                if _o1577["Ping_Compensation"].State then
                  _o1597 = math.max(_o1597 - CombatWarriorsLibrary:GetPing(), 0)
                end
                if _o1577["Auto_Equip_Weapon"].State then
                  CombatWarriorsLibrary:EquipWeapon()
                end
                if _o1597 > 0 then
                  task.wait(_o1597)
                end
                if Utility:OptionSelected(_o1577["Parry_Method"]:GetOptions()) == "Key Press" then
                  CombatWarriorsLibrary:PressKey(_o1577["Parry_Key"]:GetBind(), _o1577["Parry_Hold_Time"]:GetValue())
                else
                  CombatWarriorsLibrary:Parry()
                end
              end)
              _o1588 = true
            until true
            if not _o1588 then
              break
            end
          end
          _o1583 = true
        until true
        if not _o1583 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o1572]:CheckBox({Name = "Auto Equip Weapon", Default = false, Callback = function(_o1598)
  end}, "WriteHere")
  Sections[_o1572]:CheckBox({Name = "Check If Facing", Default = false, Callback = function(_o1599)
  end}, "WriteHere")
  Sections[_o1572]:CheckBox({Name = "Ping Compensation", Default = false, Callback = function(_o1600)
  end}, "WriteHere")
  Sections[_o1572]:CheckBox({Name = "Debug Mode", Default = false, Callback = function(_o1601)
  end}, "WriteHere")
  Sections[_o1572]:Keybind({Name = "Parry Key", Default = Enum.KeyCode.F, Callback = function(_o1602)
  end}, "WriteHere")
  Sections[_o1572]:Slider({Name = "Parry Range", DisplayMethod = "Tenths", Minimum = 1, Maximum = 50, Default = 13, Callback = function(_o1603)
  end}, "WriteHere")
  Sections[_o1572]:Slider({Name = "Detection Range", DisplayMethod = "Round", Minimum = 10, Maximum = 150, Default = 50, Callback = function(_o1604)
  end}, "WriteHere")
  Sections[_o1572]:Slider({Name = "Movement Prediction", DisplayMethod = "Tenths", Minimum = 0, Maximum = 20, Default = 4, Callback = function(_o1605)
  end}, "WriteHere")
  Sections[_o1572]:Slider({Name = "Parry Chance", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 100, Callback = function(_o1606)
  end}, "WriteHere")
  Sections[_o1572]:Slider({Name = "Facing Threshold", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o1607)
  end}, "WriteHere")
  Sections[_o1572]:Slider({Name = "Parry Hold Time", DisplayMethod = "Hundredths", Minimum = 0, Maximum = 1, Default = 0, Callback = function(_o1608)
  end}, "WriteHere")
  Sections[_o1572]:RangeSlider({Name = "Parry Reaction Delay", DisplayMethod = "Hundredths", Minimum = 0, Maximum = 1, DefaultMin = 0.14999999999999999, DefaultMax = 0.29999999999999999, Callback = function(_o1609, _o1610)
  end}, "WriteHere")
  Sections[_o1572]:Dropdown({Name = "Parry Method", Search = false, Multi = false, Required = true, Options = {"Remote", "Key Press"}, Default = 1, Callback = function(_o1611)
  end}, "WriteHere")
  Sections[_o1572]:PlayerDropdown({Name = "Parry Ignored Players", Search = true, Multi = true, Required = false, IncludeSelf = false, Callback = function(_o1612)
  end}, "WriteHere")
end
_o1561["Games/Combat Warriors/Features/Character Enhancements.lua"] = function(...)
  local _o1613 = "Character Enhancements"
  Sections[_o1613]:Toggle({Name = "Enable Stamina Change", KeybindEnabled = true, Default = false, Callback = function(_o1614)
    if not _o1614 then
      Utility:KillMaidInstance("StaminaChange")
      Utility:KillMaidInstance("StaminaChangeRestore")
      return
    end
    local _o1615 = CombatWarriorsLibrary:GetBaseStaminaDrain()
    Maid.StaminaChangeRestore = function()
      CombatWarriorsLibrary:SetStaminaDrain(_o1615)
    end
    Maid.StaminaChange = Services.RunService.Heartbeat:Connect(function()
      local _o1616 = NonomyLibrary:ReturnFeatures()
      if Utility:OptionSelected(_o1616["Stamina_Type"]:GetOptions()) == "Reduced Drain" then
        CombatWarriorsLibrary:SetStaminaDrain(_o1615 and _o1615 * (1 - _o1616["Reduced_Drain_Amount"]:GetValue() / 100))
      else
        CombatWarriorsLibrary:SetStaminaDrain(_o1615)
        CombatWarriorsLibrary:FillStamina()
      end
    end)
  end}, "WriteHere")
  Sections[_o1613]:Slider({Name = "Reduced Drain Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o1617)
  end}, "WriteHere")
  Sections[_o1613]:Dropdown({Name = "Stamina Type", Search = false, Multi = false, Required = true, Options = {"Infinite Stamina", "Reduced Drain"}, Default = 1, Callback = function(_o1618)
  end}, "WriteHere")
  Sections[_o1613]:Divider()
  Sections[_o1613]:Toggle({Name = "Enable Always Jump", KeybindEnabled = true, Default = false, Callback = function(_o1619)
  end}, "WriteHere")
  Sections[_o1613]:CheckBox({Name = "Remove Jump Cooldown", Default = true, Callback = function(_o1620)
  end}, "WriteHere")
  Sections[_o1613]:CheckBox({Name = "Jump Without Stamina", Default = true, Callback = function(_o1621)
  end}, "WriteHere")
  Sections[_o1613]:Divider()
  Sections[_o1613]:Toggle({Name = "Enable Dash Change", KeybindEnabled = true, Default = false, Callback = function(_o1622)
    if not _o1622 then
      Utility:KillMaidInstance("DashChange")
      Utility:KillMaidInstance("DashChangeRestore")
      return
    end
    local _o1623 = CombatWarriorsLibrary:GetDashCooldown()
    Maid.DashChangeRestore = function()
      CombatWarriorsLibrary:SetDashCooldown(_o1623)
    end
    Maid.DashChange = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Dash_Change"].State do
        local _o1624 = NonomyLibrary:ReturnFeatures()
        if Utility:OptionSelected(_o1624["Dash_Type"]:GetOptions()) == "Custom Cooldown" then
          CombatWarriorsLibrary:SetDashCooldown(_o1624["Dash_Cooldown"]:GetValue())
        else
          CombatWarriorsLibrary:SetDashCooldown(0)
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o1613]:Slider({Name = "Dash Cooldown", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o1625)
  end}, "WriteHere")
  Sections[_o1613]:Dropdown({Name = "Dash Type", Search = false, Multi = false, Required = true, Options = {"No Cooldown", "Custom Cooldown"}, Default = 1, Callback = function(_o1626)
  end}, "WriteHere")
  Sections[_o1613]:Divider()
  Sections[_o1613]:Toggle({Name = "Enable Always Sprint", KeybindEnabled = true, Default = false, Callback = function(_o1627)
  end}, "WriteHere")
  Sections[_o1613]:CheckBox({Name = "Sprint Without Stamina", Default = true, Callback = function(_o1628)
  end}, "WriteHere")
  Sections[_o1613]:Divider()
  Sections[_o1613]:Toggle({Name = "Enable No Fall Damage", KeybindEnabled = true, Default = false, Callback = function(_o1629)
    if not _o1629 then
      Utility:KillMaidInstance("NoFallDamage")
      return
    end
    CombatWarriorsLibrary:SetFallDamageDisabled(true)
    Maid.NoFallDamage = function()
      CombatWarriorsLibrary:SetFallDamageDisabled(false)
    end
  end}, "WriteHere")
  Sections[_o1613]:Toggle({Name = "Enable Anti Swim", KeybindEnabled = true, Default = false, Callback = function(_o1630)
  end}, "WriteHere")
  Sections[_o1613]:Dropdown({Name = "Anti Swim Method", Search = false, Multi = false, Required = true, Options = {"Walk On Water", "Disable Swimming"}, Default = 1, Callback = function(_o1631)
  end}, "WriteHere")
  Sections[_o1613]:Toggle({Name = "Enable Anti Traps", KeybindEnabled = true, Default = false, Callback = function(_o1632)
    if not _o1632 then
      Utility:KillMaidInstance("AntiTraps")
      Utility:KillMaidInstance("AntiTrapsRestore")
      return
    end
    local _o1633 = {}
    Maid.AntiTrapsRestore = function()
      for _o1634 in pairs(_o1633) do
        if _o1634.Parent then
          _o1634.CanTouch = true
        end
      end
      table.clear(_o1633)
    end
    Maid.AntiTraps = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Anti_Traps"].State do
        local _o1635, _o1636 = CombatWarriorsLibrary:GetSelectedList(NonomyLibrary:ReturnFeatures()["Avoided_Trap_Types"]:GetOptions()), {}
        for _o1637, _o1638 in ipairs(CombatWarriorsLibrary:GetTraps(_o1635)) do
          local _o1639 = CombatWarriorsLibrary:GetTrapHitbox(_o1638)
          if _o1639 then
            _o1636[_o1639] = true
            _o1633[_o1639] = true
            _o1639.CanTouch = false
          end
        end
        for _o1640 in pairs(_o1633) do
          if not _o1636[_o1640] then
            if _o1640.Parent then
              _o1640.CanTouch = true
            end
            _o1633[_o1640] = nil
          end
        end
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o1613]:Dropdown({Name = "Avoided Trap Types", Search = false, Multi = true, Required = false, Options = {"Bear Trap", "Claymore"}, Default = {}, Callback = function(_o1641)
  end}, "WriteHere")
end
_o1561["Games/Combat Warriors/Features/Combat Alerts.lua"] = function(...)
  local _o1642 = "Combat Alerts"
  Sections[_o1642]:Toggle({Name = "Enable Kill Notify", KeybindEnabled = true, Default = false, Callback = function(_o1643)
    if not _o1643 then
      Utility:KillMaidInstance("KillNotify")
      return
    end
    Maid.KillNotify = CombatWarriorsLibrary:BindEvent("KilledPlayer", function(_o1644)
      local _o1645 = CombatWarriorsLibrary:GetPlayerFromUserId(_o1644 and _o1644.playerOrMockUserIdThatDied)
      Utility:Notify("Kill Notify", string.format("You killed %s", _o1645 and _o1645.DisplayName or "a player"), 3)
      if NonomyLibrary:ReturnFeatures()["Play_Kill_Sound"].State then
        CombatWarriorsLibrary:PlayGameSound("Shared.Assets.Damage.Sounds.CriticalKill")
      end
    end)
  end}, "WriteHere")
  Sections[_o1642]:CheckBox({Name = "Play Kill Sound", Default = false, Callback = function(_o1646)
  end}, "WriteHere")
  Sections[_o1642]:Divider()
  Sections[_o1642]:Toggle({Name = "Enable Low Health Alert", KeybindEnabled = true, Default = false, Callback = function(_o1647)
    if not _o1647 then
      Utility:KillMaidInstance("LowHealthAlert")
      return
    end
    local _o1648 = false
    Maid.LowHealthAlert = Services.RunService.Heartbeat:Connect(function()
      local _o1649, _o1650 = NonomyLibrary:ReturnFeatures(), CombatWarriorsLibrary:GetLocalHumanoid()
      if not _o1650 or _o1650.Health <= 0 or _o1650.MaxHealth <= 0 then
        _o1648 = false
        return
      end
      local _o1651 = _o1650.Health / _o1650.MaxHealth * 100
      if _o1651 > _o1649["Low_Health_Threshold"]:GetValue() then
        _o1648 = false
        return
      end
      if _o1648 then
        return
      end
      _o1648 = true
      Utility:Notify("Low Health Alert", string.format("Low health: %d%%", math.floor(_o1651)), 3)
      if _o1649["Play_Alert_Sound"].State then
        CombatWarriorsLibrary:PlayGameSound("Shared.Assets.Sounds.Heartbeat")
      end
    end)
  end}, "WriteHere")
  Sections[_o1642]:CheckBox({Name = "Play Alert Sound", Default = true, Callback = function(_o1652)
  end}, "WriteHere")
  Sections[_o1642]:Slider({Name = "Low Health Threshold", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 30, Callback = function(_o1653)
  end}, "WriteHere")
  Sections[_o1642]:Divider()
  Sections[_o1642]:Toggle({Name = "Enable Airdrop Notify", KeybindEnabled = true, Default = false, Callback = function(_o1654)
  end}, "WriteHere")
  Sections[_o1642]:Divider()
  Sections[_o1642]:Toggle({Name = "Enable Targeted Alert", KeybindEnabled = true, Default = false, Callback = function(_o1655)
    if not _o1655 then
      Utility:KillMaidInstance("TargetedAlert")
      return
    end
    local _o1656, _o1657 = CombatWarriorsLibrary:GetAnimationIds(CombatWarriorsLibrary.AttackAnimationPrefixes), setmetatable({}, {__mode = "k"})
    Maid.TargetedAlert = Services.RunService.Heartbeat:Connect(function()
      local _o1658 = NonomyLibrary:ReturnFeatures()["Targeted_Alert_Range"]:GetValue()
      for _o1659, _o1660 in ipairs(CombatWarriorsLibrary:GetOtherCharacters()) do
        local _o1661 = false
        repeat
          local _o1662 = _o1660:FindFirstChild("HumanoidRootPart")
          local _o1663 = _o1662 and CombatWarriorsLibrary:GetDistanceFromSelf(_o1662.Position)
          if not _o1663 or _o1663 > _o1658 then
            _o1661 = true
            break
          end
          for _o1664, _o1665 in ipairs(CombatWarriorsLibrary:GetPlayingTracks(_o1660)) do
            local _o1666 = false
            repeat
              if _o1657[_o1665] or not _o1665.Animation or not _o1656[_o1665.Animation.AnimationId] then
                _o1666 = true
                break
              end
              _o1657[_o1665] = true
              Utility:Notify("Targeted Alert", string.format("%s is swinging at you (%.0f studs)", _o1660.Name, _o1663), 2)
              _o1666 = true
            until true
            if not _o1666 then
              break
            end
          end
          _o1661 = true
        until true
        if not _o1661 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o1642]:Slider({Name = "Targeted Alert Range", DisplayMethod = "Round", Minimum = 5, Maximum = 100, Default = 30, Callback = function(_o1667)
  end}, "WriteHere")
end
_o1561["Games/Combat Warriors/Features/Combat Enhancements.lua"] = function(...)
  local _o1668 = "Combat Enhancements"
  Sections[_o1668]:Toggle({Name = "Enable No Parry Stun", KeybindEnabled = true, Default = false, Callback = function(_o1669)
  end}, "WriteHere")
  Sections[_o1668]:Toggle({Name = "Enable No Parry Slowdown", KeybindEnabled = true, Default = false, Callback = function(_o1670)
  end}, "WriteHere")
  Sections[_o1668]:Toggle({Name = "Enable No Attack Slowdown", KeybindEnabled = true, Default = false, Callback = function(_o1671)
  end}, "WriteHere")
  Sections[_o1668]:Divider()
  Sections[_o1668]:Toggle({Name = "Enable No Knockback", KeybindEnabled = true, Default = false, Callback = function(_o1672)
    Utility:KillMaidInstance("NoKnockback")
    if not _o1672 then
      return
    end
    local _o1673 = CombatWarriorsLibrary:GetGameModule("Shared.Source.Knockback.KnockbackHandler")
    if not _o1673 then
      return
    end
    local _o1674, _o1675
    _o1675, _o1674 = pcall(hookfunction, _o1673.knockbackCharacterPart, function(_o1676, _o1677, _o1678)
      if CombatWarriorsLibrary:IsLocalTarget(_o1676) and typeof(_o1678) == "table" and typeof(_o1678.velocity) == "Vector3" then
        local _o1679 = NonomyLibrary:ReturnFeatures()["Knockback_Reduction"]:GetValue() / 100
        if _o1679 >= 1 then
          return
        end
        _o1678 = table.clone(_o1678)
        _o1678.velocity = _o1678.velocity * (1 - _o1679)
      end
      return _o1674(_o1676, _o1677, _o1678)
    end)
    if not _o1675 then
      return
    end
    Maid.NoKnockback = function()
      pcall(hookfunction, _o1673.knockbackCharacterPart, _o1674)
    end
  end}, "WriteHere")
  Sections[_o1668]:Slider({Name = "Knockback Reduction", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 100, Callback = function(_o1680)
  end}, "WriteHere")
  Sections[_o1668]:Divider()
  Sections[_o1668]:Toggle({Name = "Enable No Ragdoll", KeybindEnabled = true, Default = false, Callback = function(_o1681)
    if not _o1681 then
      Utility:KillMaidInstance("NoRagdoll")
      Utility:KillMaidInstance("NoRagdollRestore")
      return
    end
    local _o1682, _o1683 = CombatWarriorsLibrary:GetGameModule("Shared.Source.Ragdoll.RagdollHandler"), nil
    if not _o1682 then
      return
    end
    Maid.NoRagdollRestore = function()
      if _o1683 and _o1683.Parent then
        _o1682.toggleCanRagdoll(true, _o1683)
      end
      _o1683 = nil
    end
    Maid.NoRagdoll = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_No_Ragdoll"].State do
        local _o1684 = CombatWarriorsLibrary:GetLocalHumanoid()
        if _o1684 and _o1684 ~= _o1683 then
          _o1682.toggleCanRagdoll(false, _o1684)
          _o1683 = _o1684
        end
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o1668]:CheckBox({Name = "Instant Get Up", Default = true, Callback = function(_o1685)
  end}, "WriteHere")
end
_o1561["Games/Combat Warriors/Features/Hitbox Extender.lua"] = function(...)
  local _o1686 = "Hitbox Extender"
  Sections[_o1686]:Toggle({Name = "Enable Hitbox Extender", KeybindEnabled = true, Default = false, Callback = function(_o1687)
    if not _o1687 then
      Utility:KillMaidInstance("HitboxExtender")
      Utility:KillMaidInstance("HitboxExtenderRestore")
      return
    end
    local _o1688 = {}
    Maid.HitboxExtenderRestore = function()
      for _o1689, _o1690 in pairs(_o1688) do
        CombatWarriorsLibrary:RestoreHitbox(_o1689, _o1690)
      end
      table.clear(_o1688)
    end
    Maid.HitboxExtender = Services.RunService.Heartbeat:Connect(function()
      local _o1691 = NonomyLibrary:ReturnFeatures()
      local _o1692, _o1693, _o1694, _o1695 = _o1691["Hitbox_Size"]:GetValue(), _o1691["Max_Hitbox_Distance"]:GetValue(), _o1691["Ignore_Dead_Players"].State, {}
      for _o1696, _o1697 in ipairs(CombatWarriorsLibrary:GetOtherCharacters(_o1691["Hitbox_Ignored_Players"]:GetSelectedPlayers())) do
        local _o1698 = false
        repeat
          local _o1699 = CombatWarriorsLibrary:GetHitboxPart(_o1697)
          local _o1700 = _o1699 and CombatWarriorsLibrary:GetDistanceFromSelf(_o1699.Position)
          if not _o1700 or _o1700 > _o1693 then
            _o1698 = true
            break
          end
          if _o1694 and not CombatWarriorsLibrary:IsAlive(_o1697) then
            _o1698 = true
            break
          end
          if not _o1688[_o1699] then
            _o1688[_o1699] = CombatWarriorsLibrary:CaptureHitbox(_o1699)
          end
          _o1695[_o1699] = true
          CombatWarriorsLibrary:ApplyHitbox(_o1699, Vector3.new(_o1692, _o1692, _o1692), _o1691["Hitbox_Transparency"]:GetValue(), _o1691["Hitbox_Color"].Color, _o1691["Show_Hitbox"].State)
          _o1698 = true
        until true
        if not _o1698 then
          break
        end
      end
      for _o1701, _o1702 in pairs(_o1688) do
        if not _o1695[_o1701] then
          if _o1701.Parent then
            CombatWarriorsLibrary:RestoreHitbox(_o1701, _o1702)
          end
          _o1688[_o1701] = nil
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o1686]:CheckBox({Name = "Show Hitbox", Default = true, Callback = function(_o1703)
  end}, "WriteHere")
  Sections[_o1686]:CheckBox({Name = "Ignore Dead Players", Default = true, Callback = function(_o1704)
  end}, "WriteHere")
  Sections[_o1686]:Slider({Name = "Hitbox Size", DisplayMethod = "Tenths", Minimum = 1, Maximum = 25, Default = 2.5, Callback = function(_o1705)
  end}, "WriteHere")
  Sections[_o1686]:Slider({Name = "Hitbox Transparency", DisplayMethod = "Hundredths", Minimum = 0, Maximum = 1, Default = 0.80000000000000004, Callback = function(_o1706)
  end}, "WriteHere")
  Sections[_o1686]:Slider({Name = "Max Hitbox Distance", DisplayMethod = "Round", Minimum = 10, Maximum = 1000, Default = 250, Callback = function(_o1707)
  end}, "WriteHere")
  Sections[_o1686]:PlayerDropdown({Name = "Hitbox Ignored Players", Search = true, Multi = true, Required = false, IncludeSelf = false, Callback = function(_o1708)
  end}, "WriteHere")
  Sections[_o1686]:ColorPicker({Name = "Hitbox Color", Default = Color3.fromRGB(139, 0, 255), Callback = function(_o1709)
  end}, "WriteHere")
end
_o1561["Games/Combat Warriors/Features/Kill Aura.lua"] = function(...)
  local _o1710 = "Kill Aura"
  Sections[_o1710]:Toggle({Name = "Enable Kill Aura", KeybindEnabled = true, Default = false, Callback = function(_o1711)
  end}, "WriteHere")
  Sections[_o1710]:CheckBox({Name = "Aura Auto Equip", Default = true, Callback = function(_o1712)
  end}, "WriteHere")
  Sections[_o1710]:CheckBox({Name = "Face Aura Target", Default = false, Callback = function(_o1713)
  end}, "WriteHere")
  Sections[_o1710]:CheckBox({Name = "Skip Parrying Targets", Default = true, Callback = function(_o1714)
  end}, "WriteHere")
  Sections[_o1710]:CheckBox({Name = "Skip Ragdolled Targets", Default = false, Callback = function(_o1715)
  end}, "WriteHere")
  Sections[_o1710]:Slider({Name = "Aura Range", DisplayMethod = "Tenths", Minimum = 1, Maximum = 25, Default = 12, Callback = function(_o1716)
  end}, "WriteHere")
  Sections[_o1710]:Slider({Name = "Aura Swing Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.29999999999999999, Callback = function(_o1717)
  end}, "WriteHere")
  Sections[_o1710]:Slider({Name = "Aura Max Targets", DisplayMethod = "Round", Minimum = 1, Maximum = 10, Default = 1, Callback = function(_o1718)
  end}, "WriteHere")
  Sections[_o1710]:Dropdown({Name = "Aura Target Priority", Search = false, Multi = false, Required = true, Options = {"Closest", "Lowest Health", "Highest Health"}, Default = 1, Callback = function(_o1719)
  end}, "WriteHere")
  Sections[_o1710]:PlayerDropdown({Name = "Aura Ignored Players", Search = true, Multi = true, Required = false, IncludeSelf = false, Callback = function(_o1720)
  end}, "WriteHere")
end
_o1561["Games/Combat Warriors/Features/Perception Options.lua"] = function(...)
  local _o1721 = "Perception Options"
  Sections[_o1721]:Toggle({Name = "Enable Airdrop ESP", KeybindEnabled = true, Default = false, Callback = function(_o1722)
  end}, "WriteHere")
  Sections[_o1721]:Slider({Name = "Airdrop ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 5000, Default = 2000, Callback = function(_o1723)
  end}, "WriteHere")
  Sections[_o1721]:ColorPicker({Name = "Airdrop ESP Color", Default = Color3.fromRGB(255, 200, 0), Callback = function(_o1724)
  end}, "WriteHere")
  Sections[_o1721]:Divider()
  Sections[_o1721]:Toggle({Name = "Enable Trap ESP", KeybindEnabled = true, Default = false, Callback = function(_o1725)
    if not _o1725 then
      Utility:KillMaidInstance("TrapESP")
      Utility:KillMaidInstance("TrapESPRestore")
      return
    end
    local _o1726 = {}
    Maid.TrapESPRestore = function()
      for _o1727, _o1728 in pairs(_o1726) do
        _o1728.Disable()
      end
      table.clear(_o1726)
    end
    Maid.TrapESP = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Trap_ESP"].State do
        local _o1729 = {}
        for _o1730, _o1731 in ipairs(CombatWarriorsLibrary:GetTraps(CombatWarriorsLibrary:GetSelectedList(NonomyLibrary:ReturnFeatures()["Trap_Types"]:GetOptions()))) do
          _o1729[_o1731] = true
          if not _o1726[_o1731] then
            local _o1735 = PerceptionLibrary.AddCustomEntity(_o1731, {ShowName = true, ChosenName = CombatWarriorsLibrary:GetTrapType(_o1731), ShowDistance = true, ShowBoxes = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Trap_ESP_Color"].Color}, {GetPosition = function(_o1732)
              local _o1733 = CombatWarriorsLibrary:GetInstancePosition(_o1732)
              local _o1734 = _o1733 and CombatWarriorsLibrary:GetDistanceFromSelf(_o1733)
              if not _o1734 or _o1734 > NonomyLibrary:ReturnFeatures()["Trap_ESP_Distance"]:GetValue() then
                return nil
              end
              return _o1733
            end, GetEntityColor = function()
                return NonomyLibrary:ReturnFeatures()["Trap_ESP_Color"].Color
              end})
            if _o1735 then
              _o1726[_o1731] = _o1735
            end
          end
        end
        for _o1736, _o1737 in pairs(_o1726) do
          if not _o1729[_o1736] then
            _o1737.Disable()
            _o1726[_o1736] = nil
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o1721]:Slider({Name = "Trap ESP Distance", DisplayMethod = "Round", Minimum = 10, Maximum = 1000, Default = 150, Callback = function(_o1738)
  end}, "WriteHere")
  Sections[_o1721]:Dropdown({Name = "Trap Types", Search = false, Multi = true, Required = false, Options = {"Bear Trap", "Claymore"}, Default = {}, Callback = function(_o1739)
  end}, "WriteHere")
  Sections[_o1721]:ColorPicker({Name = "Trap ESP Color", Default = Color3.fromRGB(255, 60, 60), Callback = function(_o1740)
  end}, "WriteHere")
  Sections[_o1721]:Divider()
  Sections[_o1721]:Toggle({Name = "Enable Weapon ESP", KeybindEnabled = true, Default = false, Callback = function(_o1741)
  end}, "WriteHere")
  Sections[_o1721]:Slider({Name = "Weapon ESP Distance", DisplayMethod = "Round", Minimum = 10, Maximum = 1000, Default = 250, Callback = function(_o1742)
  end}, "WriteHere")
  Sections[_o1721]:ColorPicker({Name = "Weapon ESP Color", Default = Color3.fromRGB(255, 255, 255), Callback = function(_o1743)
  end}, "WriteHere")
  Sections[_o1721]:Divider()
  Sections[_o1721]:Toggle({Name = "Enable Parry Indicator", KeybindEnabled = true, Default = false, Callback = function(_o1744)
  end}, "WriteHere")
  Sections[_o1721]:Slider({Name = "Parry Indicator Distance", DisplayMethod = "Round", Minimum = 10, Maximum = 500, Default = 100, Callback = function(_o1745)
  end}, "WriteHere")
  Sections[_o1721]:ColorPicker({Name = "Parry Indicator Color", Default = Color3.fromRGB(0, 170, 255), Callback = function(_o1746)
  end}, "WriteHere")
end
_o1561["Games/Combat Warriors/Features/Respawn Options.lua"] = function(...)
  local _o1747 = "Respawn Options"
  Sections[_o1747]:Toggle({Name = "Enable Fast Respawn", KeybindEnabled = true, Default = false, Callback = function(_o1748)
    if not _o1748 then
      Utility:KillMaidInstance("FastRespawn")
      return
    end
    local _o1749 = not CombatWarriorsLibrary:IsInMainMenu()
    Maid.FastRespawn = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Fast_Respawn"].State do
        local _o1750 = NonomyLibrary:ReturnFeatures()
        if not CombatWarriorsLibrary:IsInMainMenu() then
          _o1749 = true
        elseif _o1749 or _o1750["Auto_Spawn_On_Join"].State then
          task.wait(_o1750["Respawn_Delay"]:GetValue())
          if CombatWarriorsLibrary:IsInMainMenu() then
            CombatWarriorsLibrary:SpawnCharacter()
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o1747]:CheckBox({Name = "Skip Death Screen", Default = true, Callback = function(_o1751)
  end}, "WriteHere")
  Sections[_o1747]:CheckBox({Name = "Auto Spawn On Join", Default = true, Callback = function(_o1752)
  end}, "WriteHere")
  Sections[_o1747]:Slider({Name = "Respawn Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 0.10000000000000001, Callback = function(_o1753)
  end}, "WriteHere")
end
_o1561["Games/Combat Warriors/Features/Weapon Modifications.lua"] = function(...)
  local _o1754 = "Weapon Modifications"
  Sections[_o1754]:Toggle({Name = "Enable Attack Speed", KeybindEnabled = true, Default = false, Callback = function(_o1755)
    if not _o1755 then
      Utility:KillMaidInstance("AttackSpeed")
      Utility:KillMaidInstance("AttackSpeedRestore")
      return
    end
    Maid.AttackSpeedRestore = function()
      CombatWarriorsLibrary:SetSwingCooldownMultiplier("NonomyAttackSpeed", nil)
    end
    Maid.AttackSpeed = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Attack_Speed"].State do
        CombatWarriorsLibrary:SetSwingCooldownMultiplier("NonomyAttackSpeed", 1 / NonomyLibrary:ReturnFeatures()["Attack_Speed_Multiplier"]:GetValue())
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o1754]:Slider({Name = "Attack Speed Multiplier", DisplayMethod = "Tenths", Minimum = 1, Maximum = 3, Default = 1.5, Callback = function(_o1756)
  end}, "WriteHere")
  Sections[_o1754]:Divider()
  Sections[_o1754]:Toggle({Name = "Enable Instant Charge", KeybindEnabled = true, Default = false, Callback = function(_o1757)
  end}, "WriteHere")
  Sections[_o1754]:CheckBox({Name = "Charge Ranged Weapons", Default = true, Callback = function(_o1758)
  end}, "WriteHere")
  Sections[_o1754]:Divider()
  Sections[_o1754]:Toggle({Name = "Enable Weapon Color", KeybindEnabled = true, Default = false, Callback = function(_o1759)
    if not _o1759 then
      Utility:KillMaidInstance("WeaponColor")
      Utility:KillMaidInstance("WeaponColorRestore")
      return
    end
    local _o1760 = {}
    Maid.WeaponColorRestore = function()
      for _o1761, _o1762 in pairs(_o1760) do
        CombatWarriorsLibrary:RestoreWeaponLook(_o1762)
      end
      table.clear(_o1760)
    end
    Maid.WeaponColor = Services.RunService.Heartbeat:Connect(function()
      local _o1763, _o1764 = NonomyLibrary:ReturnFeatures(), CombatWarriorsLibrary:GetEquippedWeapon()
      if not _o1764 then
        return
      end
      if not _o1760[_o1764] then
        _o1760[_o1764] = CombatWarriorsLibrary:CaptureWeaponLook(_o1764)
      end
      local _o1765 = _o1763["Weapon_Color"].Color
      if _o1763["Rainbow_Weapon"].State then
        _o1765 = Color3.fromHSV(tick() * _o1763["Rainbow_Speed"]:GetValue() / 5 % 1, 1, 1)
      end
      CombatWarriorsLibrary:ApplyWeaponLook(_o1760[_o1764], _o1765, Enum.Material[Utility:OptionSelected(_o1763["Weapon_Material"]:GetOptions()) or "ForceField"])
    end)
  end}, "WriteHere")
  Sections[_o1754]:CheckBox({Name = "Rainbow Weapon", Default = false, Callback = function(_o1766)
  end}, "WriteHere")
  Sections[_o1754]:Slider({Name = "Rainbow Speed", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 1, Callback = function(_o1767)
  end}, "WriteHere")
  Sections[_o1754]:Dropdown({Name = "Weapon Material", Search = false, Multi = false, Required = true, Options = {"ForceField", "Neon", "Glass", "SmoothPlastic"}, Default = 1, Callback = function(_o1768)
  end}, "WriteHere")
  Sections[_o1754]:ColorPicker({Name = "Weapon Color", Default = Color3.fromRGB(139, 0, 255), Callback = function(_o1769)
  end}, "WriteHere")
end
_o1561["Games/Combat Warriors/Library/CombatWarriorsLibrary.lua"] = function(...)
  local _o1770 = {}
  _o1770.TrapTags = {["Bear Trap"] = "OpenBearTrapPart", ["Claymore"] = "ClaymorePart"}
  _o1770.AttackAnimationPrefixes = {"Slash", "Swing"}
  function _o1770.GetCharacterFolder(_o1771)
    return Services.Workspace:FindFirstChild("PlayerCharacters")
  end
  function _o1770.GetLocalRoot(_o1772)
    local _o1773 = Utility:GetCharacterTimeout()
    return _o1773 and _o1773:FindFirstChild("HumanoidRootPart") or nil
  end
  function _o1770.GetLocalHumanoid(_o1774)
    local _o1775 = Utility:GetCharacterTimeout()
    return _o1775 and _o1775:FindFirstChildOfClass("Humanoid") or nil
  end
  function _o1770.IsAlive(_o1776, _o1777)
    local _o1778 = _o1777 and _o1777:FindFirstChildOfClass("Humanoid")
    return _o1778 ~= nil and _o1778.Health > 0
  end
  function _o1770.GetOtherCharacters(_o1779, _o1780)
    local _o1781, _o1782, _o1783, _o1784 = _o1779:GetCharacterFolder(), Utility:GetPlayer().Character, {}, {}
    if not _o1781 then
      return _o1784
    end
    for _o1785, _o1786 in ipairs(_o1780 or {}) do
      _o1783[_o1786] = true
    end
    for _o1787, _o1788 in ipairs(_o1781:GetChildren()) do
      local _o1789 = false
      repeat
        if _o1788 == _o1782 then
          _o1789 = true
          break
        end
        local _o1790 = Services.Players:GetPlayerFromCharacter(_o1788)
        if _o1790 and not _o1783[_o1790] then
          table.insert(_o1784, _o1788)
        end
        _o1789 = true
      until true
      if not _o1789 then
        break
      end
    end
    return _o1784
  end
  function _o1770.GetDistanceFromSelf(_o1791, _o1792)
    local _o1793 = _o1791:GetLocalRoot()
    if not _o1793 or not _o1792 then
      return nil
    end
    return (_o1792 - _o1793.Position).Magnitude
  end
  function _o1770.FindWeapon(_o1794, _o1795)
    local _o1796 = _o1795:FindFirstChildWhichIsA("Tool")
    if _o1796 and _o1796:FindFirstChild("Hitboxes") then
      return _o1796, true
    end
    local _o1797 = _o1795:FindFirstChild("ItemsAttached")
    local _o1798 = _o1797 and _o1797:FindFirstChildWhichIsA("Model")
    local _o1799 = _o1798 and _o1798:FindFirstChildWhichIsA("ObjectValue")
    if _o1799 and _o1799.Value then
      return _o1799.Value, false
    end
    return nil, false
  end
  function _o1770.EquipWeapon(_o1800)
    local _o1801, _o1802 = Utility:GetCharacterTimeout(), _o1800:GetLocalHumanoid()
    if not _o1801 or not _o1802 then
      return
    end
    local _o1803, _o1804 = _o1800:FindWeapon(_o1801)
    if _o1803 and not _o1804 then
      _o1802:EquipTool(_o1803)
    end
  end
  function _o1770.GetPredictedPosition(_o1805, _o1806, _o1807)
    local _o1808, _o1809 = _o1806:FindFirstChild("HumanoidRootPart"), _o1806:FindFirstChildOfClass("Humanoid")
    if not _o1808 then
      return nil
    end
    if not _o1809 or _o1809.MoveDirection.Magnitude == 0 then
      return _o1808.Position
    end
    local _o1810 = Vector3.new(_o1809.MoveDirection.X, 0, _o1809.MoveDirection.Z)
    if _o1810.Magnitude == 0 then
      return _o1808.Position
    end
    return _o1808.Position + _o1810.Unit * _o1807
  end
  function _o1770.IsFacing(_o1811, _o1812, _o1813, _o1814)
    local _o1815 = _o1812:FindFirstChild("HumanoidRootPart")
    if not _o1815 or not _o1813 then
      return false
    end
    local _o1816, _o1817 = Vector3.new(_o1813.X - _o1815.Position.X, 0, _o1813.Z - _o1815.Position.Z), Vector3.new(_o1815.CFrame.LookVector.X, 0, _o1815.CFrame.LookVector.Z)
    if _o1816.Magnitude == 0 or _o1817.Magnitude == 0 then
      return true
    end
    return _o1817.Unit:Dot(_o1816.Unit) >= _o1814
  end
  function _o1770.PressKey(_o1818, _o1819, _o1820)
    Services.VirtualInputManager:SendKeyEvent(true, _o1819, false, game)
    task.wait(_o1820 or 0)
    Services.VirtualInputManager:SendKeyEvent(false, _o1819, false, game)
  end
  function _o1770.CreateMarker(_o1821, _o1822)
    local _o1823 = Instance.new("Part")
    _o1823.Name = "__ParryMarker"
    _o1823.Anchored = true
    _o1823.CanCollide = false
    _o1823.CanQuery = false
    _o1823.CanTouch = false
    _o1823.Size = Vector3.new(1.5, 1.5, 1.5)
    _o1823.Color = Color3.fromRGB(255, 0, 0)
    _o1823.Material = Enum.Material.Neon
    _o1823.Transparency = 0.69999999999999996
    _o1823.Position = _o1822
    _o1823.Parent = Services.Workspace
    return _o1823
  end
  function _o1770.FormatParryReport(_o1824, _o1825, _o1826, _o1827, _o1828)
    return string.format("Player: %s\nRange: %.1f\nDistance: %.1f\nParried: %s", _o1825, _o1826, _o1827, _o1828 and "Yes" or "No")
  end
  function _o1770.GetHitboxPart(_o1829, _o1830)
    return _o1830:FindFirstChild("Head")
  end
  function _o1770.CaptureHitbox(_o1831, _o1832)
    return {Size = _o1832.Size, Transparency = _o1832.Transparency, CanCollide = _o1832.CanCollide, Massless = _o1832.Massless}
  end
  function _o1770.ApplyHitbox(_o1833, _o1834, _o1835, _o1836, _o1837, _o1838)
    _o1834.Size = _o1835
    _o1834.Transparency = 1
    _o1834.CanCollide = false
    _o1834.Massless = true
    local _o1839 = _o1834:FindFirstChild("__ShowHitboxPart")
    if not _o1839 then
      _o1839 = Instance.new("Part")
      _o1839.Name = "__ShowHitboxPart"
      _o1839.CanCollide = false
      _o1839.CanQuery = false
      _o1839.CanTouch = false
      _o1839.Massless = true
      _o1839.Material = Enum.Material.Neon
      _o1839.CFrame = _o1834.CFrame
      _o1839.Parent = _o1834
      local _o1840 = Instance.new("Weld")
      _o1840.Name = "__HitboxPartWeld"
      _o1840.Part0 = _o1834
      _o1840.Part1 = _o1839
      _o1840.Parent = _o1834
    end
    _o1839.Size = _o1835
    _o1839.Color = _o1837
    _o1839.Transparency = _o1838 and _o1836 or 1
  end
  function _o1770.RestoreHitbox(_o1841, _o1842, _o1843)
    for _o1844, _o1845 in ipairs({"__ShowHitboxPart", "__HitboxPartWeld"}) do
      local _o1846 = _o1842:FindFirstChild(_o1845)
      if _o1846 then
        _o1846:Destroy()
      end
    end
    if not _o1843 then
      return
    end
    _o1842.Size = _o1843.Size
    _o1842.Transparency = _o1843.Transparency
    _o1842.CanCollide = _o1843.CanCollide
    _o1842.Massless = _o1843.Massless
  end
  function _o1770.GetReplicatedInstance(_o1847, _o1848)
    local _o1849 = Services.ReplicatedStorage
    for _o1850, _o1851 in ipairs(string.split(_o1848, ".")) do
      _o1849 = _o1849 and _o1849:FindFirstChild(_o1851)
    end
    return _o1849
  end
  function _o1770.GetGameModule(_o1852, _o1853)
    local _o1854 = _o1852:GetReplicatedInstance(_o1853)
    if not _o1854 then
      return nil
    end
    local _o1855, _o1856 = pcall(require, _o1854)
    return _o1855 and _o1856 or nil
  end
  function _o1770.GetStore(_o1857)
    local _o1858 = _o1857:GetGameModule("Shared.Source.Rodux.RoduxStore")
    return _o1858 and _o1858.store or nil
  end
  function _o1770.GetState(_o1859)
    local _o1860 = _o1859:GetStore()
    return _o1860 and _o1860:getState() or nil
  end
  function _o1770.Dispatch(_o1861, _o1862)
    local _o1863 = _o1861:GetStore()
    if _o1863 then
      _o1863:dispatch({type = _o1862})
    end
  end
  function _o1770.FireServer(_o1864, _o1865, ...)
    local _o1866 = _o1864:GetGameModule("Shared.Vendor.Network")
    if _o1866 then
      _o1866:FireServer(_o1865, ...)
    end
  end
  function _o1770.BindEvent(_o1867, _o1868, _o1869)
    local _o1870 = _o1867:GetGameModule("Shared.Vendor.Network")
    if not _o1870 then
      return nil
    end
    return _o1870:BindEvents({[_o1868] = _o1869})[_o1868]
  end
  function _o1770.PlayGameSound(_o1871, _o1872)
    local _o1873 = _o1871:GetReplicatedInstance(_o1872)
    if _o1873 and _o1873:IsA("Sound") then
      Services.SoundService:PlayLocalSound(_o1873)
    end
  end
  function _o1770.GetSelectedList(_o1874, _o1875)
    local _o1876 = {}
    for _o1877, _o1878 in pairs(_o1875 or {}) do
      if _o1878 then
        table.insert(_o1876, _o1877)
      end
    end
    return _o1876
  end
  function _o1770.GetPlayerFromUserId(_o1879, _o1880)
    local _o1881 = tonumber(_o1880)
    return _o1881 and Services.Players:GetPlayerByUserId(_o1881) or nil
  end
  function _o1770.GetInstancePosition(_o1882, _o1883)
    if _o1883:IsA("BasePart") then
      return _o1883.Position
    end
    if _o1883:IsA("Model") then
      return _o1883:GetPivot().Position
    end
    local _o1884 = _o1883:FindFirstChildWhichIsA("BasePart", true)
    return _o1884 and _o1884.Position or nil
  end
  function _o1770.GetAnimationIds(_o1885, _o1886)
    local _o1887, _o1888 = {}, _o1885:GetReplicatedInstance("Shared.Assets.Melee")
    if not _o1888 then
      return _o1887
    end
    for _o1889, _o1890 in ipairs(_o1888:GetDescendants()) do
      if _o1890:IsA("Animation") then
        for _o1891, _o1892 in ipairs(_o1886) do
          if string.sub(_o1890.Name, 1, #_o1892) == _o1892 then
            _o1887[_o1890.AnimationId] = true
            break
          end
        end
      end
    end
    return _o1887
  end
  function _o1770.GetPlayingTracks(_o1893, _o1894)
    local _o1895 = _o1894:FindFirstChildOfClass("Humanoid")
    local _o1896 = _o1895 and _o1895:FindFirstChildOfClass("Animator")
    return _o1896 and _o1896:GetPlayingAnimationTracks() or {}
  end
  function _o1770.IsLocalTarget(_o1897, _o1898)
    local _o1899 = Utility:GetPlayer()
    local _o1900 = _o1899.Character
    if typeof(_o1898) ~= "Instance" then
      return false
    end
    if _o1898 == _o1899 or _o1898 == _o1900 then
      return true
    end
    return _o1900 ~= nil and _o1898:IsDescendantOf(_o1900)
  end
  function _o1770.Parry(_o1901)
    _o1901:FireServer("Parry")
  end
  function _o1770.GetPing(_o1902)
    return Utility:GetPlayer():GetNetworkPing()
  end
  function _o1770.GetTraps(_o1903, _o1904)
    local _o1905 = {}
    for _o1906, _o1907 in ipairs(_o1904) do
      local _o1908 = _o1903.TrapTags[_o1907]
      if _o1908 then
        for _o1909, _o1910 in ipairs(Services.CollectionService:GetTagged(_o1908)) do
          table.insert(_o1905, _o1910)
        end
      end
    end
    return _o1905
  end
  function _o1770.GetTrapHitbox(_o1911, _o1912)
    local _o1913 = _o1912:FindFirstChild("WeldParts")
    return _o1912:FindFirstChild("Hitbox") or _o1913 and _o1913:FindFirstChild("Hitbox") or nil
  end
  function _o1770.GetTrapType(_o1914, _o1915)
    for _o1916, _o1917 in pairs(_o1914.TrapTags) do
      if _o1915:HasTag(_o1917) then
        return _o1916
      end
    end
    return "Trap"
  end
  function _o1770.SetFallDamageDisabled(_o1918, _o1919)
    _o1918:Dispatch(_o1919 and "FALL_DAMAGE_DISABLED_COUNT_ADD" or "FALL_DAMAGE_DISABLED_COUNT_REMOVE")
  end
  function _o1770.FillStamina(_o1920)
    local _o1921 = _o1920:GetGameModule("Client.Source.DefaultStamina.DefaultStaminaHandlerClient")
    local _o1922 = _o1921 and _o1921.getDefaultStamina()
    if _o1922 and _o1922:getStamina() < _o1922:getMaxStamina() then
      _o1922:setStamina(_o1922:getMaxStamina())
    end
  end
  function _o1770.GetBaseStaminaDrain(_o1923)
    local _o1924 = _o1923:GetGameModule("Shared.Source.Sprint.SprintConstants")
    return _o1924 and _o1924.STAMINA_DRAIN_PER_SECOND or nil
  end
  function _o1770.SetStaminaDrain(_o1925, _o1926)
    local _o1927 = _o1925:GetGameModule("Client.Source.DefaultStamina.DefaultStaminaHandlerClient")
    if _o1927 and _o1926 then
      _o1927.staminaDrainPerSecond = _o1926
    end
  end
  function _o1770.GetDashCooldown(_o1928)
    local _o1929 = _o1928:GetGameModule("Shared.Source.Dash.DashConstants")
    return _o1929 and _o1929.DASH_COOLDOWN or nil
  end
  function _o1770.SetDashCooldown(_o1930, _o1931)
    local _o1932 = _o1930:GetGameModule("Shared.Source.Dash.DashConstants")
    if _o1932 and _o1931 then
      _o1932.DASH_COOLDOWN = _o1931
    end
  end
  function _o1770.SetSwingCooldownMultiplier(_o1933, _o1934, _o1935)
    local _o1936 = _o1933:GetGameModule("Client.Source.Melee.MeleeWeaponClient")
    local _o1937 = _o1936 and _o1936.getValueContainer()
    if not _o1937 then
      return
    end
    if _o1935 then
      _o1937:addBaseValueMultiplier(_o1934, _o1935)
    else
      _o1937:removeBaseValueMultiplier(_o1934)
    end
  end
  function _o1770.IsInMainMenu(_o1938)
    local _o1939 = _o1938:GetState()
    return _o1939 ~= nil and _o1939.mainMenuClient.isIn and not _o1939.spawnClient.isLoading
  end
  function _o1770.SpawnCharacter(_o1940)
    local _o1941 = _o1940:GetGameModule("Client.Source.Spawn.SpawnHandlerClient")
    if _o1941 then
      pcall(_o1941.spawnCharacter, true)
    end
  end
  function _o1770.GetEquippedWeapon(_o1942)
    local _o1943 = Utility:GetPlayer().Character
    if not _o1943 then
      return nil
    end
    local _o1944, _o1945 = _o1942:FindWeapon(_o1943)
    return _o1945 and _o1944 or nil
  end
  function _o1770.CaptureWeaponLook(_o1946, _o1947)
    local _o1948 = {}
    for _o1949, _o1950 in ipairs(_o1947:GetDescendants()) do
      if _o1950:IsA("BasePart") and _o1950.Transparency < 1 then
        _o1948[_o1950] = {Color = _o1950.Color, Material = _o1950.Material}
      end
    end
    return _o1948
  end
  function _o1770.ApplyWeaponLook(_o1951, _o1952, _o1953, _o1954)
    for _o1955 in pairs(_o1952) do
      _o1955.Color = _o1953
      _o1955.Material = _o1954
    end
  end
  function _o1770.RestoreWeaponLook(_o1956, _o1957)
    for _o1958, _o1959 in pairs(_o1957) do
      if _o1958.Parent then
        _o1958.Color = _o1959.Color
        _o1958.Material = _o1959.Material
      end
    end
  end
  return _o1770
end
_o1561["Games/Combat Warriors/Loader.lua"] = function(...)
  return function(_o1960)
    local _o1961 = {MainTabGroup = _o1960:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o1960:TabGroup({Name = "Player"}), ThirdTabGroup = _o1960:TabGroup({Name = "Universal"}), FourthTabGroup = _o1960:TabGroup({Name = "Utilities"}), FifthTabGroup = _o1960:TabGroup({Name = "Settings"})}
    local _o1962 = {Melee = _o1961.MainTabGroup:Tab({Name = "Melee", Image = "rbxassetid://10734975692"}), Assists = _o1961.MainTabGroup:Tab({Name = "Assists", Image = "rbxassetid://10723417608"}), Player = _o1961.MainTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o1961.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o1961.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Combat = _o1961.SecondaryTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Universal = _o1961.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o1961.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o1961.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o1961.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o1961.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o1961.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o1961.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o1963 = {["Auto Parry"] = _o1962.Melee:Section({Side = "Left"}), ["Combat Enhancements"] = _o1962.Melee:Section({Side = "Left"}), ["Hitbox Extender"] = _o1962.Melee:Section({Side = "Right"}), ["Kill Aura"] = _o1962.Melee:Section({Side = "Right"}), ["Character Enhancements"] = _o1962.Melee:Section({Side = "Right"}), ["Weapon Modifications"] = _o1962.Assists:Section({Side = "Left"}), ["Respawn Options"] = _o1962.Assists:Section({Side = "Left"}), ["Combat Alerts"] = _o1962.Assists:Section({Side = "Right"}), ["Airdrop Collector"] = _o1962.Assists:Section({Side = "Right"}), ["Client Movement"] = _o1962.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o1962.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o1962.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o1962.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o1962.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Perception Options"] = _o1962.Visuals:Section({Side = "Right"}), ["Extrasensory Perception"] = _o1962.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o1962.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o1962.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o1962.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Universal Aimbot"] = _o1962.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o1962.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Triggerbot"] = _o1962.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Aim Assist"] = _o1962.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Player Flinging"] = _o1962.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o1962.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o1962.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o1962.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o1962.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o1962.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o1962.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o1962.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o1962.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o1962.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o1962.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o1962.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o1962.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o1962.Server:Section({Side = "Left"}), ["Server Information"] = _o1962.Server:Section({Side = "Left"}), ["Player Information"] = _o1962.Server:Section({Side = "Left"}), ["Staff Watch"] = _o1962.Server:Section({Side = "Right"}), ["Server Logs"] = _o1962.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o1962.Server:Section({Side = "Right"}), ["Developer Mode"] = _o1962.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o1962.Debug:Section({Side = "Right"}), ["Log Reports"] = _o1962.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o1962.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o1962.Settings:Section({Side = "Right"})}
    return {TabGroups = _o1961, AvailableTabs = _o1962, Sections = _o1963}
  end
end
_o1561["Games/Combat Warriors/Pre.lua"] = function(...)
  if Utility:CancelIfMissing({"hookfunction", "getgc", "newcclosure"}) then
    return false
  end
  getgenv().CombatWarriorsLibrary = require("Games/Combat Warriors/Library/CombatWarriorsLibrary.lua")
  if not getgenv().CombatWarriorsHeartbeatHooked then
    local _o1964
    for _o1965, _o1966 in ipairs(Services.ReplicatedStorage:GetChildren()) do
      if _o1966:IsA("RemoteFunction") and _o1966.Name == "" then
        _o1964 = _o1966
      end
    end
    if _o1964 then
      local _o1967, _o1968, _o1969, _o1970, _o1971 = {{5, 3, 1, 2, 4, 5, 3, 1, 4, 5, 2, 3}, {1, 4, 5, 1, 4, 5, 2, 3, 1, 4, 5, 3}, {2, 1, 4, 5, 3, 1, 4, 5, 2, 1, 4, 5}, {3, 1, 4, 5, 2, 3, 1, 4, 5, 2, 3, 1}, {4, 5, 1, 4, 5, 3, 2, 1, 4, 5, 3, 1}, {4, 5, 2, 3, 1, 4, 5, 2, 1, 4, 5, 3}, {1, 4, 5, 2, 3, 1, 4, 5, 3, 1, 4, 5}, {2, 1, 4, 5, 3, 2, 1, 4, 5, 3, 1, 4}, {5, 2, 3, 1, 4, 5, 1, 4, 5, 2, 3, 1}, {4, 5, 3, 2, 1, 4, 5, 3, 1, 4, 5, 2}, {1, 4, 5, 3, 2, 1, 4, 5, 3, 1, 4, 5}, {2, 3, 1, 4, 5, 1, 4, 5, 3, 2, 1, 4}, {5, 3, 2, 1, 4, 5, 3, 1, 4, 5, 2, 1}, {4, 5, 3, 1, 4, 5, 2, 3, 1, 4, 5, 3}, {2, 1, 4, 5, 1, 4, 5, 3, 2, 1, 4, 5}, {3, 1, 4, 5, 2, 3, 1, 4, 5, 2, 1, 4}}, nil, {}, 0, nil
      local function _o1972(_o1973)
        if type(_o1973) ~= "table" or rawget(_o1973, 7) ~= nil then
          return nil
        end
        local _o1974, _o1975 = nil, {}
        for _o1976 = 1, 6 do
          local _o1977 = rawget(_o1973, _o1976)
          if type(_o1977) == "table" then
            local _o1978 = {}
            for _o1979 = 1, 5 do
              local _o1980 = rawget(_o1977, _o1979)
              if type(_o1980) == "number" and _o1980 >= 0 and _o1980 < 256 then
                _o1978[_o1979] = _o1980
              end
            end
            if #_o1978 == 5 and rawget(_o1977, 6) == nil then
              _o1974 = _o1978
            end
          elseif type(_o1977) == "number" and _o1977 >= 0 and _o1977 < 64 then
            table.insert(_o1975, _o1977)
          end
        end
        if _o1974 and #_o1975 == 2 then
          return {Alphabet = _o1974, Offsets = _o1975}
        end
        return nil
      end
      local function _o1981()
        if os.clock() - _o1970 < 2 then
          return
        end
        _o1970 = os.clock()
        _o1969 = {}
        for _o1982, _o1983 in ipairs(getgc(true)) do
          if type(_o1983) == "table" and rawget(_o1983, 6) ~= nil then
            local _o1984 = _o1972(_o1983)
            if _o1984 then
              table.insert(_o1969, _o1984)
            end
          elseif type(_o1983) == "table" and rawget(_o1983, 5) ~= nil and rawget(_o1983, 6) == nil then
            local _o1985, _o1986 = {}, 0
            for _o1987 = 1, 5 do
              local _o1988 = rawget(_o1983, _o1987)
              if type(_o1988) == "number" and _o1988 >= 0 and _o1988 < 256 and _o1988 % 1 == 0 then
                _o1985[_o1987] = _o1988
                _o1986 = _o1986 + _o1988
              end
            end
            if #_o1985 == 5 and _o1986 > 0 then
              table.insert(_o1969, {Alphabet = _o1985})
            end
          end
        end
      end
      local function _o1989(_o1990, _o1991)
        local _o1992, _o1993 = _o1990.Offsets[1], _o1990.Offsets[2]
        if _o1991 then
          _o1992, _o1993 = _o1993, _o1992
        end
        local _o1994 = {}
        for _o1995 = 1, 4 do
          _o1994[_o1995] = (_o1990.Alphabet[_o1995] + _o1992) % 256
        end
        _o1994[5] = (_o1990.Alphabet[5] + _o1993) % 256
        return _o1994
      end
      local function _o1996(_o1997, _o1998)
        for _o1999, _o2000 in ipairs(_o1997) do
          if not table.find(_o1998, _o2000) then
            return false
          end
        end
        return true
      end
      local function _o2001(_o2002, _o2003)
        local _o2004 = {}
        for _o2005, _o2006 in ipairs(_o2003) do
          if _o2006.Offsets then
            for _o2007, _o2008 in ipairs({false, true}) do
              local _o2009 = _o1989(_o2006, _o2008)
              if _o1996(_o2002, _o2009) then
                _o2004[table.concat(_o2009, ",")] = _o2009
              end
            end
          else
            for _o2010 = 0, 63 do
              local _o2011 = {}
              for _o2012 = 1, 4 do
                _o2011[_o2012] = (_o2006.Alphabet[_o2012] + _o2010) % 256
              end
              local _o2013
              for _o2014, _o2015 in ipairs(_o2002) do
                if not table.find(_o2011, _o2015) then
                  if _o2013 and _o2013 ~= _o2015 then
                    _o2013 = false
                    break
                  end
                  _o2013 = _o2015
                end
              end
              if _o2013 and (_o2013 - _o2006.Alphabet[5]) % 256 < 64 then
                _o2011[5] = _o2013
                _o2004[table.concat(_o2011, ",")] = _o2011
              end
            end
          end
        end
        local _o2016, _o2017 = nil, 0
        for _o2018, _o2019 in pairs(_o2004) do
          _o2016 = _o2019
          _o2017 = _o2017 + 1
        end
        if _o2017 == 1 then
          return _o2016
        end
        return nil
      end
      local function _o2020(_o2021)
        if _o1968 then
          local _o2022 = _o2001(_o2021, {_o1968})
          if _o2022 then
            return _o2022
          end
        end
        _o1981()
        return _o2001(_o2021, _o1969)
      end
      local _o2023
      local function _o2024(_o2025, ...)
        local _o2026 = table.pack(_o2023(_o2025, ...))
        local _o2027 = _o1972(_o2026[1])
        if _o2027 then
          _o1968 = _o2027
          _o1971 = nil
        end
        return table.unpack(_o2026, 1, _o2026.n)
      end
      _o2023 = hookfunction(_o1964.InvokeServer, newcclosure(function(_o2028, ...)
        if not rawequal(_o2028, _o1964) then
          return _o2023(_o2028, ...)
        end
        local _o2029 = ...
        if typeof(_o2029) ~= "buffer" or buffer.len(_o2029) ~= 16 or buffer.readu8(_o2029, 0) == 0 then
          return _o2024(_o2028, ...)
        end
        local _o2030, _o2031 = buffer.readu16(_o2029, 10) ~= 300, 12
        if not _o2030 then
          _o2031 = 0
          while _o2031 < 10 and buffer.readu8(_o2029, _o2031) ~= 0 do
            _o2031 = _o2031 + 1
          end
        end
        if _o2031 <= 1 then
          return _o2024(_o2028, ...)
        end
        local _o2032 = {}
        for _o2033 = 1, _o2031 do
          _o2032[_o2033] = buffer.readu8(_o2029, _o2033 - 1)
        end
        local _o2034 = _o2020(_o2032)
        if not _o2034 then
          task.wait(0.12)
          if _o2030 then
            coroutine.yield()
          end
          return
        end
        local _o2035, _o2036 = table.find(_o2034, _o2032[1]), table.concat(_o2034, ",")
        if not _o1971 or _o1971.Key ~= _o2036 or _o1971.Start ~= _o2035 then
          local _o2037 = {}
          for _o2038, _o2039 in ipairs(_o1967) do
            if _o2039[1] == _o2035 then
              table.insert(_o2037, _o2039)
            end
          end
          _o1971 = {Key = _o2036, Start = _o2035, Template = _o2037[math.random(1, #_o2037)]}
        end
        local _o2040 = buffer.create(16)
        buffer.copy(_o2040, 0, _o2029, 0, 16)
        for _o2041 = 1, _o2031 do
          buffer.writeu8(_o2040, _o2041 - 1, _o2034[_o1971.Template[_o2041]])
        end
        local _o2042 = 0
        for _o2043 = 0, 15 do
          _o2042 = _o2042 + buffer.readu8(_o2040, _o2043) * (_o2043 + 1)
        end
        local _o2044 = table.pack(...)
        _o2044[1] = _o2040
        _o2044[2] = _o2042
        if _o2030 then
          _o1971 = nil
        end
        return _o2024(_o2028, table.unpack(_o2044, 1, _o2044.n))
      end))
      getgenv().CombatWarriorsHeartbeatHooked = true
    end
  end
end
if type(_o1559) == "function" then
  _o1559(_o1561, _o1560, _o1562, _o1563)
end
return true
