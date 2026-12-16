local _o5549 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o5550 = {}
local _o5551 = {}
local _o5552 = {["Games/Ink Games/Features/Christmas Event.lua"] = "Christmas Event", ["Games/Ink Games/Features/Dalgona.lua"] = "Dalgona", ["Games/Ink Games/Features/Glass Bridge.lua"] = "Glass Bridge", ["Games/Ink Games/Features/Guard Mode.lua"] = "Guard Mode", ["Games/Ink Games/Features/Halloween Event.lua"] = "Halloween Event", ["Games/Ink Games/Features/Hide And Seek.lua"] = "Hide And Seek", ["Games/Ink Games/Features/Jump Rope.lua"] = "Jump Rope", ["Games/Ink Games/Features/Last Dinner.lua"] = "Last Dinner", ["Games/Ink Games/Features/Lights Out.lua"] = "Lights Out", ["Games/Ink Games/Features/Mingle.lua"] = "Mingle", ["Games/Ink Games/Features/Pentathlon.lua"] = "Pentathlon", ["Games/Ink Games/Features/Powers & Boosts.lua"] = "Powers & Boosts", ["Games/Ink Games/Features/Rebellion.lua"] = "Rebellion", ["Games/Ink Games/Features/Red Light Green Light.lua"] = "Red Light Green Light", ["Games/Ink Games/Features/Sky Squid Game.lua"] = "Sky Squid Game", ["Games/Ink Games/Features/Squid Game.lua"] = "Squid Game", ["Games/Ink Games/Features/Tug Of War.lua"] = "Tug Of War", ["Games/Ink Games/Features/Vault.lua"] = "Vault"}
local _o5553 = {["Games/Ink Games/Features/Christmas Event.lua"] = {}, ["Games/Ink Games/Features/Dalgona.lua"] = {}, ["Games/Ink Games/Features/Glass Bridge.lua"] = {}, ["Games/Ink Games/Features/Guard Mode.lua"] = {}, ["Games/Ink Games/Features/Halloween Event.lua"] = {}, ["Games/Ink Games/Features/Hide And Seek.lua"] = {}, ["Games/Ink Games/Features/Jump Rope.lua"] = {}, ["Games/Ink Games/Features/Last Dinner.lua"] = {}, ["Games/Ink Games/Features/Lights Out.lua"] = {}, ["Games/Ink Games/Features/Mingle.lua"] = {}, ["Games/Ink Games/Features/Pentathlon.lua"] = {}, ["Games/Ink Games/Features/Powers & Boosts.lua"] = {}, ["Games/Ink Games/Features/Rebellion.lua"] = {}, ["Games/Ink Games/Features/Red Light Green Light.lua"] = {}, ["Games/Ink Games/Features/Sky Squid Game.lua"] = {}, ["Games/Ink Games/Features/Squid Game.lua"] = {}, ["Games/Ink Games/Features/Tug Of War.lua"] = {}, ["Games/Ink Games/Features/Vault.lua"] = {}}
_o5551["Games/Ink Games/Addons/UniversalAddon.lua"] = function(...)
  local _o5554 = {}
  function _o5554.SetMouseUnlocked(_o5555)
    local _o5556, _o5557 = Services.UserInputService, Utility:GetPlayer().PlayerScripts:FindFirstChild("SmoothShiftLock")
    local _o5558 = _o5557 and require(_o5557)
    if not _o5555 then
      local _o5559 = _o5554.MouseState
      _o5554.MouseState = nil
      if not _o5559 then
        return true
      end
      for _o5560, _o5561 in _o5559.Connections do
        _o5561:Enable()
      end
      _o5556.MouseIconEnabled = _o5559.MouseIconEnabled
      if _o5559.ShiftLocked and _o5558 then
        task.spawn(_o5558.ToggleShiftLock, _o5558, true)
      end
      return true
    end
    local _o5562 = {Connections = {}, MouseIconEnabled = _o5556.MouseIconEnabled, ShiftLocked = _o5558 and _o5558:CurrentlyShiftlocked()}
    _o5554.MouseState = _o5562
    for _o5563, _o5564 in {Services.RunService.RenderStepped, _o5556.InputChanged} do
      for _o5565, _o5566 in getconnections(_o5564) do
        local _o5567 = _o5566.Enabled and _o5566.Function and debug.info(_o5566.Function, "s")
        if _o5567 and string.find(_o5567, "FirstPersonCamera", 1, true) then
          _o5566:Disable()
          table.insert(_o5562.Connections, _o5566)
        end
      end
    end
    if _o5562.ShiftLocked then
      task.spawn(_o5558.ToggleShiftLock, _o5558, false)
    end
    _o5556.MouseBehavior = Enum.MouseBehavior.Default
    _o5556.MouseIconEnabled = true
    return true
  end
  return _o5554
end
_o5551["Games/Ink Games/Features/Christmas Event.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Dalgona.lua"] = function(...)
  local _o5568 = "Dalgona"
  Sections[_o5568]:Toggle({Name = "Enable Auto Complete", KeybindEnabled = true, Default = false, Callback = function(_o5569)
    if not _o5569 then
      Utility:KillMaidInstance("DalgonaTracker")
      Utility:KillMaidInstance("DalgonaTrackerUnreliable")
      return
    end
    local _o5570
    local function _o5571(_o5572)
      if not _o5572.NewRem or _o5572.NewRem == _o5570 then
        return
      end
      _o5570 = _o5572.NewRem
      task.spawn(function()
        task.wait(NonomyLibrary:ReturnFeatures()["Complete_Delay"]:GetValue())
        local _o5573, _o5574 = NonomyLibrary:ReturnFeatures(), false
        if _o5573["Enable_Auto_Complete"].State and InkGamesLibrary:IsCurrentGame("Dalgona") then
          if _o5573["Complete_Method"]:IsSelected("Game Script") then
            local _o5575, _o5576, _o5577 = InkGamesLibrary:FindDalgonaProgress()
            if _o5575 then
              debug.setupvalue(_o5575, _o5576, _o5577)
              _o5574 = true
            end
          end
          if not _o5574 and _o5572.NewRem.Parent then
            _o5572.NewRem:FireServer({Completed = true})
            _o5574 = true
          end
          if _o5574 and _o5573["Notify_On_Complete"].State then
            Utility:Notify(false, "Dalgona completed.")
          end
        end
        if not _o5574 and _o5570 == _o5572.NewRem then
          _o5570 = nil
        end
      end)
    end
    Maid.DalgonaTracker = InkGamesLibrary:TrackGameModule("EffectsCharacter", "DalgonaClient", _o5571)
    Maid.DalgonaTrackerUnreliable = InkGamesLibrary:TrackGameModule("EffectsCharUnreliable", "DalgonaClient", _o5571)
  end}, "WriteHere")
  Sections[_o5568]:CheckBox({Name = "Notify On Complete", Default = true, Callback = function(_o5578)
  end}, "WriteHere")
  Sections[_o5568]:Slider({Name = "Complete Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 15, Default = 3, Callback = function(_o5579)
  end}, "WriteHere")
  Sections[_o5568]:Dropdown({Name = "Complete Method", Search = false, Multi = false, Required = true, Options = {"Game Script", "Remote"}, Default = 1, Callback = function(_o5580)
  end}, "WriteHere")
  Sections[_o5568]:Divider()
  Sections[_o5568]:Toggle({Name = "Enable Crack Protection", KeybindEnabled = true, Default = false, Callback = function(_o5581)
    if not _o5581 then
      Utility:KillMaidInstance("CrackProtection")
      Utility:KillMaidInstance("CrackProtectionRestore")
      return
    end
    Utility:KillMaidInstance("CrackProtectionRestore")
    local _o5582 = {}
    Maid.CrackProtectionRestore = function()
      for _o5583, _o5584 in pairs(_o5582) do
        for _o5585, _o5586 in ipairs(InkGamesLibrary:GetUpvalueHolders(_o5584)) do
          InkGamesLibrary:SwapUpvalue(_o5586, _o5584, _o5583)
        end
      end
    end
    Maid.CrackProtection = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Crack_Protection"].State do
        if InkGamesLibrary:IsCurrentGame("Dalgona") then
          for _o5587, _o5588 in ipairs(InkGamesLibrary:GetDalgonaCrackHandlers()) do
            if not _o5582[_o5588] then
              _o5582[_o5588] = function(...)
                local _o5589 = NonomyLibrary:ReturnFeatures()
                if _o5589["Enable_Crack_Protection"].State and (_o5589["Protection_Mode"]:IsSelected("No Crack") or InkGamesLibrary:IsFatalDalgonaCrack(InkGamesLibrary:GetDalgonaCrackCount(_o5588))) then
                  return
                end
                return _o5588(...)
              end
            end
            for _o5590, _o5591 in ipairs(InkGamesLibrary:GetUpvalueHolders(_o5588)) do
              InkGamesLibrary:SwapUpvalue(_o5591, _o5588, _o5582[_o5588])
            end
          end
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o5568]:Dropdown({Name = "Protection Mode", Search = false, Multi = false, Required = true, Options = {"No Crack", "No Fail"}, Default = 1, Callback = function(_o5592)
  end}, "WriteHere")
  Sections[_o5568]:Divider()
  Sections[_o5568]:Toggle({Name = "Enable Free Lighter", KeybindEnabled = true, Default = false, Callback = function(_o5593)
    if not _o5593 then
      Utility:KillMaidInstance("FreeLighter")
      Utility:KillMaidInstance("FreeLighterRestore")
      return
    end
    Utility:KillMaidInstance("FreeLighterRestore")
    local _o5594 = Utility:GetPlayer()
    local _o5595 = _o5594:GetAttribute("HasLighter")
    Maid.FreeLighterRestore = function()
      _o5594:SetAttribute("HasLighter", _o5595)
    end
    Maid.FreeLighter = Services.RunService.Heartbeat:Connect(function()
      if not _o5594:GetAttribute("HasLighter") then
        _o5594:SetAttribute("HasLighter", true)
      end
    end)
  end}, "WriteHere")
end
_o5551["Games/Ink Games/Features/Glass Bridge.lua"] = function(...)
  local _o5596 = "Glass Bridge"
  Sections[_o5596]:Toggle({Name = "Enable Glass ESP", KeybindEnabled = true, Default = false, Callback = function(_o5597)
    if not _o5597 then
      Utility:KillMaidInstance("GlassESP")
      Utility:KillMaidInstance("GlassESPController")
      return
    end
    Maid.GlassESP = task.spawn(function()
      local _o5598
      while NonomyLibrary:ReturnFeatures()["Enable_Glass_ESP"].State do
        local _o5599 = InkGamesLibrary:GetGlassHolder()
        if _o5599 ~= _o5598 then
          _o5598 = _o5599
          local _o5605 = _o5599 and PerceptionLibrary.AddEntityFolder(_o5599, "GlassPanes", {ShowName = true, ShowDistance = true, ShowBoxes = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Safe_Pane_Color"].Color}, {ConfirmTarget = function(_o5600)
            return InkGamesLibrary:IsGlassPane(_o5600, _o5599)
          end, GetPosition = function(_o5601)
              local _o5602 = NonomyLibrary:ReturnFeatures()
              if not _o5601.PrimaryPart or not _o5602[InkGamesLibrary:IsFakeGlassPane(_o5601) and "Show_Fake_Panes" or "Show_Safe_Panes"].State then
                return nil
              end
              return _o5601.PrimaryPart.Position
            end, GetName = function(_o5603)
                return InkGamesLibrary:IsFakeGlassPane(_o5603) and "Fake" or "Safe"
              end, GetEntityColor = function(_o5604)
                  return NonomyLibrary:ReturnFeatures()[InkGamesLibrary:IsFakeGlassPane(_o5604) and "Fake_Pane_Color" or "Safe_Pane_Color"].Color
                end}, true)
          Maid.GlassESPController = _o5605 and _o5605.Disable or nil
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Glass_Refresh_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o5596]:CheckBox({Name = "Show Fake Panes", Default = true, Callback = function(_o5606)
  end}, "WriteHere")
  Sections[_o5596]:CheckBox({Name = "Show Safe Panes", Default = true, Callback = function(_o5607)
  end}, "WriteHere")
  Sections[_o5596]:Slider({Name = "Glass Refresh Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 1, Callback = function(_o5608)
  end}, "WriteHere")
  Sections[_o5596]:ColorPicker({Name = "Fake Pane Color", Default = Color3.fromRGB(255, 60, 60), Callback = function(_o5609)
  end}, "WriteHere")
  Sections[_o5596]:ColorPicker({Name = "Safe Pane Color", Default = Color3.fromRGB(60, 255, 120), Callback = function(_o5610)
  end}, "WriteHere")
end
_o5551["Games/Ink Games/Features/Guard Mode.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Halloween Event.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Hide And Seek.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Jump Rope.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Last Dinner.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Lights Out.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Mingle.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Pentathlon.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Powers & Boosts.lua"] = function(...)
  local _o5611 = "Powers & Boosts"
  Sections[_o5611]:Toggle({Name = "Enable Power Spoof", KeybindEnabled = true, Default = false, Callback = function(_o5612)
    if not _o5612 then
      Utility:KillMaidInstance("PowerSpoof")
      Utility:KillMaidInstance("PowerSpoofRestore")
      return
    end
    Utility:KillMaidInstance("PowerSpoofRestore")
    local _o5613, _o5614 = InkGamesLibrary:GetEquippedPower(), nil
    Maid.PowerSpoofRestore = function()
      if _o5614 and _o5614.Parent then
        _o5614.Enabled = true
      end
      InkGamesLibrary:SetEquippedPower(_o5613)
    end
    Maid.PowerSpoof = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Power_Spoof"].State do
        local _o5615 = NonomyLibrary:ReturnFeatures()
        local _o5616 = _o5615["Spoofed_Power"]:GetSelected()
        if typeof(_o5616) == "string" and InkGamesLibrary:GetEquippedPower() ~= _o5616 then
          _o5614 = InkGamesLibrary:GetCharacterScript()
          if _o5614 then
            _o5614.Enabled = false
          end
          InkGamesLibrary:SetEquippedPower(_o5616)
          if _o5614 then
            task.wait(0.5)
            _o5614.Enabled = true
            _o5614 = nil
          end
        end
        task.wait(_o5615["Power_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o5611]:Slider({Name = "Power Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o5617)
  end}, "WriteHere")
  Sections[_o5611]:Dropdown({Name = "Spoofed Power", Search = true, Multi = false, Required = true, Options = InkGamesLibrary:GetPowerNames(), Default = 1, Callback = function(_o5618)
  end}, "WriteHere")
  Sections[_o5611]:Divider()
  Sections[_o5611]:Toggle({Name = "Enable Max Sprint Boost", KeybindEnabled = true, Default = false, Callback = function(_o5619)
    if not _o5619 then
      Utility:KillMaidInstance("MaxSprintBoost")
      Utility:KillMaidInstance("MaxSprintDash")
      Utility:KillMaidInstance("MaxSprintDashBurst")
      Utility:KillMaidInstance("MaxSprintDisableDash")
      Utility:KillMaidInstance("MaxSprintBoostRestore")
      return
    end
    Utility:KillMaidInstance("MaxSprintBoostRestore")
    local _o5620, _o5621, _o5622 = Services.Workspace:GetAttribute("MaxSpeedBoosts"), InkGamesLibrary.DashBurst, 0
    Maid.MaxSprintBoostRestore = function()
      Services.Workspace:SetAttribute("MaxSpeedBoosts", _o5620)
    end
    Maid.MaxSprintDash = Services.UserInputService.InputBegan:Connect(function(_o5623, _o5624)
      if _o5624 or _o5623.KeyCode ~= Enum.KeyCode.Q or os.clock() - _o5622 < _o5621.Cooldown then
        return
      end
      local _o5625 = Utility:GetCharacterTimeout()
      local _o5626, _o5627 = _o5625 and _o5625:FindFirstChild("HumanoidRootPart"), _o5625 and _o5625:FindFirstChildOfClass("Humanoid")
      if not _o5626 or not _o5627 or _o5627.Health <= 0 or InkGamesLibrary:IsDashDisabled(_o5625, Maid.MaxSprintDisableDash) then
        return
      end
      _o5622 = os.clock()
      local _o5628, _o5629 = InkGamesLibrary:GetDashDirection(_o5627.MoveDirection, _o5626.CFrame)
      local _o5630, _o5631, _o5632, _o5633 = InkGamesLibrary:GetDashAnimation(_o5628), _o5627:FindFirstChildOfClass("Animator"), NonomyLibrary:ReturnFeatures()["Dash_Speed"]:GetValue(), os.clock()
      if _o5630 and _o5631 then
        _o5631:LoadAnimation(_o5630):Play()
      end
      Maid.MaxSprintDashBurst = Services.RunService.RenderStepped:Connect(function()
        local _o5634 = os.clock() - _o5633
        if _o5634 >= _o5621.Duration or not _o5626.Parent then
          Utility:KillMaidInstance("MaxSprintDashBurst")
          return
        end
        local _o5635 = _o5629 * _o5632 * InkGamesLibrary:GetDashFalloff(_o5634)
        _o5625:SetAttribute("EffectTime", Services.Workspace:GetAttribute("Tick"))
        _o5626.AssemblyLinearVelocity = Vector3.new(_o5635.X, _o5626.AssemblyLinearVelocity.Y, _o5635.Z)
      end)
    end)
    Maid.MaxSprintBoost = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Max_Sprint_Boost"].State do
        if not Services.Workspace:GetAttribute("MaxSpeedBoosts") then
          Services.Workspace:SetAttribute("MaxSpeedBoosts", true)
        end
        local _o5636, _o5637 = Utility:GetCharacterTimeout(), Maid.MaxSprintDisableDash
        if _o5636 and not (_o5637 and _o5637.Parent == _o5636) then
          local _o5638 = Instance.new("Folder")
          _o5638.Name = "DisableDash"
          _o5638.Parent = _o5636
          Maid.MaxSprintDisableDash = _o5638
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Sprint_Boost_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o5611]:Slider({Name = "Sprint Boost Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o5639)
  end}, "WriteHere")
  Sections[_o5611]:Slider({Name = "Dash Speed", Minimum = 40, Maximum = 200, Default = 114, Callback = function(_o5640)
  end}, "WriteHere")
end
_o5551["Games/Ink Games/Features/Rebellion.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Red Light Green Light.lua"] = function(...)
  local _o5641 = "Red Light Green Light"
  Sections[_o5641]:Toggle({Name = "Enable No Injury", KeybindEnabled = true, Default = false, Callback = function(_o5642)
    if not _o5642 then
      Utility:KillMaidInstance("NoInjury")
      return
    end
    Maid.NoInjury = Services.RunService.Heartbeat:Connect(function()
      local _o5643 = Utility:GetCharacterTimeout()
      if not _o5643 then
        return
      end
      if NonomyLibrary:ReturnFeatures()["Only_During_Red_Light_Green_Light"].State and not InkGamesLibrary:IsCurrentGame("RedLightGreenLight") then
        return
      end
      for _o5644, _o5645 in ipairs(_o5643:GetChildren()) do
        if InkGamesLibrary:IsInjuryInstance(_o5645) then
          _o5645:Destroy()
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5641]:CheckBox({Name = "Only During Red Light Green Light", Default = true, Callback = function(_o5646)
  end}, "WriteHere")
  Sections[_o5641]:Divider()
  Sections[_o5641]:Toggle({Name = "Enable Auto Finish", KeybindEnabled = true, Default = false, Callback = function(_o5647)
    if not _o5647 then
      Utility:KillMaidInstance("AutoFinish")
      return
    end
    Maid.AutoFinish = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Finish"].State do
        local _o5648, _o5649 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
        local _o5650 = _o5649 and _o5649:FindFirstChild("HumanoidRootPart")
        if _o5650 and InkGamesLibrary:IsCurrentGame("RedLightGreenLight") and (_o5650.Position - InkGamesLibrary.FinishLineCFrame.Position).Magnitude > 10 then
          task.wait(_o5648["Finish_Delay"]:GetValue())
          if _o5650.Parent and NonomyLibrary:ReturnFeatures()["Enable_Auto_Finish"].State and InkGamesLibrary:IsCurrentGame("RedLightGreenLight") then
            _o5650.CFrame = InkGamesLibrary.FinishLineCFrame
          end
        end
        task.wait(_o5648["Finish_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o5641]:Button({Name = "Teleport To Finish Line", KeybindEnabled = true, Callback = function()
    local _o5651 = Utility:GetCharacterTimeout()
    local _o5652 = _o5651 and _o5651:FindFirstChild("HumanoidRootPart")
    if _o5652 then
      _o5652.CFrame = InkGamesLibrary.FinishLineCFrame
    end
  end}, "WriteHere")
  Sections[_o5641]:Slider({Name = "Finish Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 1, Callback = function(_o5653)
  end}, "WriteHere")
  Sections[_o5641]:Slider({Name = "Finish Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o5654)
  end}, "WriteHere")
  Sections[_o5641]:Divider()
  Sections[_o5641]:Toggle({Name = "Enable Carry Injured Players", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o5655)
    if not _o5655 then
      Utility:KillMaidInstance("CarryPlayers")
      Utility:KillMaidInstance("CarryPlayersRestore")
      return
    end
    Utility:KillMaidInstance("CarryPlayersRestore")
    local _o5656 = InkGamesLibrary:GetSharedFunctions()
    local _o5657 = _o5656 and rawget(_o5656, "encode")
    if not _o5657 then
      Utility:Notify(false, "The position encoder was not found.")
      return
    end
    local _o5658
    Maid.CarryPlayersRestore = function()
      Utility:HookField(_o5656, "encode", "InkGamesCarry", nil)
    end
    Utility:HookField(_o5656, "encode", "InkGamesCarry", function(_o5659, _o5660, ...)
      local _o5661 = Utility:GetCharacterTimeout()
      local _o5662, _o5663 = _o5661 and _o5661:FindFirstChild("HumanoidRootPart"), _o5658 and typeof(_o5660) == "CFrame" and NonomyLibrary:ReturnFeatures()["Enable_Carry_Injured_Players"].State and _o5658 or nil
      return InkGamesLibrary:Encode(_o5659, _o5662, _o5660, _o5663, ...)
    end)
    Maid.CarryPlayers = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Carry_Injured_Players"].State do
        local _o5664, _o5665 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
        local _o5666 = _o5665 and _o5665:FindFirstChild("HumanoidRootPart")
        if _o5666 and InkGamesLibrary:IsCurrentGame("RedLightGreenLight") then
          local _o5667 = InkGamesLibrary:GetInjuredCarryPrompts(_o5664["Carry_Safe_Players"]:GetSelectedPlayers(), _o5664["Carry_Target_Players"]:GetSelectedPlayers(), _o5664["Only_Carry_Targets"].State, _o5666.Position, _o5664["Max_Carry_Distance"]:GetValue())
          for _o5668, _o5669 in ipairs(_o5667) do
            if not NonomyLibrary:ReturnFeatures()["Enable_Carry_Injured_Players"].State or not _o5666.Parent then
              break
            end
            local _o5670 = os.clock()
            _o5658 = InkGamesLibrary.CarryDestinations[_o5664["Carry_Destination"]:GetSelected()]
            repeat
              if _o5669.Parent then
                _o5666.CFrame = _o5669.Parent.CFrame
              end
              InkGamesLibrary:FireCarryPrompt(_o5669)
              task.wait()
            until InkGamesLibrary:IsCarrying(_o5669) or not _o5669.Parent or os.clock() - _o5670 > _o5664["Carry_Timeout"]:GetValue() or not NonomyLibrary:ReturnFeatures()["Enable_Carry_Injured_Players"].State
            if InkGamesLibrary:IsCarrying(_o5669) then
              task.wait(_o5664["Carry_Delay"]:GetValue())
              InkGamesLibrary:ReleaseCarried()
            end
            _o5658 = nil
            task.wait(_o5664["Carry_Delay"]:GetValue())
          end
        end
        task.wait(_o5664["Carry_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o5641]:CheckBox({Name = "Only Carry Targets", PremiumFeature = true, Default = false, Callback = function(_o5671)
  end}, "WriteHere")
  Sections[_o5641]:Slider({Name = "Carry Interval", PremiumFeature = true, DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o5672)
  end}, "WriteHere")
  Sections[_o5641]:Slider({Name = "Carry Delay", PremiumFeature = true, DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o5673)
  end}, "WriteHere")
  Sections[_o5641]:Slider({Name = "Carry Timeout", PremiumFeature = true, DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 10, Default = 3, Callback = function(_o5674)
  end}, "WriteHere")
  Sections[_o5641]:Slider({Name = "Max Carry Distance", PremiumFeature = true, DisplayMethod = "Round", Minimum = 50, Maximum = 2000, Default = 1500, Callback = function(_o5675)
  end}, "WriteHere")
  Sections[_o5641]:Dropdown({Name = "Carry Destination", PremiumFeature = true, Search = false, Multi = false, Required = true, Options = {"Finish Line", "Start Line", "Void"}, Default = 1, Callback = function(_o5676)
  end}, "WriteHere")
  Sections[_o5641]:PlayerDropdown({Name = "Carry Safe Players", PremiumFeature = true, Search = true, Multi = true, Required = false, IncludeSelf = false, Callback = function(_o5677)
  end}, "WriteHere")
  Sections[_o5641]:PlayerDropdown({Name = "Carry Target Players", PremiumFeature = true, Search = true, Multi = true, Required = false, IncludeSelf = false, Callback = function(_o5678)
  end}, "WriteHere")
end
_o5551["Games/Ink Games/Features/Sky Squid Game.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Squid Game.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Tug Of War.lua"] = function(...)
end
_o5551["Games/Ink Games/Features/Vault.lua"] = function(...)
end
_o5551["Games/Ink Games/Library/InkGamesLibrary.lua"] = function(...)
  local _o5679, _o5680 = {}, {}
  _o5679.FinishLineCFrame = CFrame.new(-45.043674500000002, 1025.34656, 112.159569)
  _o5679.StartLineCFrame = CFrame.new(1.41057074, 1024.41345, -582.65216099999998)
  _o5679.VoidCFrame = CFrame.new(3, 900000000000, -525)
  _o5679.CarryDestinations = {["Finish Line"] = _o5679.FinishLineCFrame, ["Start Line"] = _o5679.StartLineCFrame, ["Void"] = _o5679.VoidCFrame}
  _o5679.DashBurst = {Cooldown = 1.5, Duration = 0.5, Hold = 0.10000000000000001}
  _o5679.InjuryNames = {InjuredWalking = true, Stun = true}
  function _o5679.GetModule(_o5681, _o5682)
    if _o5680[_o5682] then
      return _o5680[_o5682]
    end
    local _o5683 = Services.ReplicatedStorage
    for _o5684 in _o5682:gmatch("[^%.]+") do
      _o5683 = _o5683 and _o5683:FindFirstChild(_o5684)
    end
    if not _o5683 then
      return nil
    end
    local _o5685, _o5686 = pcall(require, _o5683)
    if _o5685 then
      _o5680[_o5682] = _o5686
      return _o5686
    end
    return nil
  end
  function _o5679.GetSharedFunctions(_o5687)
    return _o5687:GetModule("Modules.SharedFunctions")
  end
  function _o5679.GetShopData(_o5688)
    return _o5688:GetModule("Effects.Modules.ShopData")
  end
  function _o5679.GetValue(_o5689, _o5690)
    local _o5691 = Services.Workspace:FindFirstChild("Values")
    local _o5692 = _o5691 and _o5691:FindFirstChild(_o5690)
    return _o5692 and _o5692.Value
  end
  function _o5679.GetCurrentGame(_o5693)
    return _o5693:GetValue("CurrentGame") or ""
  end
  function _o5679.IsCurrentGame(_o5694, _o5695)
    return _o5694:GetCurrentGame() == _o5695
  end
  function _o5679.Encode(_o5696, _o5697, _o5698, _o5699, _o5700, ...)
    if not _o5700 or not _o5698 then
      return _o5697(_o5699, ...)
    end
    local _o5701 = _o5698.CFrame
    _o5698.CFrame = _o5700
    local _o5702, _o5703 = pcall(_o5697, _o5698.CFrame, ...)
    _o5698.CFrame = _o5701
    return _o5702 and _o5703 or nil
  end
  function _o5679.GetRemote(_o5704, _o5705)
    local _o5706 = Services.ReplicatedStorage:FindFirstChild("Remotes")
    return _o5706 and _o5706:FindFirstChild(_o5705)
  end
  function _o5679.GetPowerNames(_o5707)
    local _o5708, _o5709 = _o5707:GetShopData(), {}
    if not _o5708 or typeof(_o5708.Powers) ~= "table" then
      return _o5709
    end
    for _o5710, _o5711 in pairs(_o5708.Powers) do
      if typeof(_o5711) == "table" and typeof(_o5711.Name) == "string" then
        table.insert(_o5709, _o5711.Name)
      end
    end
    table.sort(_o5709)
    return _o5709
  end
  function _o5679.GetEquippedPower(_o5712)
    return Utility:GetPlayer():GetAttribute("_EquippedPower")
  end
  function _o5679.SetEquippedPower(_o5713, _o5714)
    if _o5713:GetEquippedPower() ~= _o5714 then
      Utility:GetPlayer():SetAttribute("_EquippedPower", _o5714)
    end
  end
  function _o5679.GetCharacterScript(_o5715)
    local _o5716 = Utility:GetCharacterTimeout()
    return _o5716 and _o5716:FindFirstChild("Main")
  end
  function _o5679.IsDashDisabled(_o5717, _o5718, _o5719)
    if _o5717:IsCurrentGame("GlassBridge") then
      return true
    end
    for _o5720, _o5721 in ipairs(_o5718:GetChildren()) do
      if _o5721.Name == "DisableDash" and _o5721 ~= _o5719 then
        return true
      end
    end
    return false
  end
  function _o5679.GetDashDirection(_o5722, _o5723, _o5724)
    local _o5725 = Vector3.new(_o5723.X, 0, _o5723.Z)
    if _o5725.Magnitude < 0.10000000000000001 then
      local _o5726 = _o5724.LookVector
      return "Forward", Vector3.new(_o5726.X, 0, _o5726.Z).Unit
    end
    local _o5727 = _o5724:VectorToObjectSpace(_o5725)
    if math.abs(_o5727.Z) >= math.abs(_o5727.X) then
      return _o5727.Z < 0 and "Forward" or "Backwards", _o5725.Unit
    end
    return _o5727.X > 0 and "Right" or "Left", _o5725.Unit
  end
  function _o5679.GetDashAnimation(_o5728, _o5729)
    local _o5730 = Services.ReplicatedStorage:FindFirstChild("Animations")
    local _o5731 = _o5730 and _o5730:FindFirstChild("Dashing")
    return _o5731 and _o5731:FindFirstChild(_o5729)
  end
  function _o5679.GetDashFalloff(_o5732, _o5733)
    if _o5733 <= _o5732.DashBurst.Hold then
      return 1
    end
    return math.max(1 - (_o5733 - _o5732.DashBurst.Hold) / (_o5732.DashBurst.Duration - _o5732.DashBurst.Hold), 0)
  end
  function _o5679.IsInjuryInstance(_o5734, _o5735)
    return _o5734.InjuryNames[_o5735.Name] == true
  end
  function _o5679.GetInjuredCarryPrompts(_o5736, _o5737, _o5738, _o5739, _o5740, _o5741)
    local _o5742, _o5743 = {}, Utility:GetPlayer()
    for _o5744, _o5745 in ipairs(Services.Players:GetPlayers()) do
      local _o5746 = _o5745.Character
      local _o5747 = _o5746 and _o5746:FindFirstChild("HumanoidRootPart")
      local _o5748 = _o5747 and _o5747:FindFirstChild("CarryPrompt")
      if _o5745 ~= _o5743 and _o5748 and _o5748.Enabled and not _o5746:FindFirstChild("SafeRedLightGreenLight") and not table.find(_o5737, _o5745) and (not _o5739 or table.find(_o5738, _o5745)) then
        local _o5749 = _o5740 and (_o5747.Position - _o5740).Magnitude or 0
        if _o5749 <= _o5741 then
          table.insert(_o5742, {Prompt = _o5748, Distance = _o5749})
        end
      end
    end
    table.sort(_o5742, function(_o5750, _o5751)
      return _o5750.Distance < _o5751.Distance
    end)
    for _o5752, _o5753 in ipairs(_o5742) do
      _o5742[_o5752] = _o5753.Prompt
    end
    return _o5742
  end
  function _o5679.IsCarrying(_o5754, _o5755)
    return _o5755.Parent ~= nil and not _o5755.Enabled
  end
  function _o5679.FireCarryPrompt(_o5756, _o5757)
    fireproximityprompt(_o5757)
  end
  function _o5679.ReleaseCarried(_o5758)
    local _o5759 = _o5758:GetRemote("ClickedButton")
    if _o5759 then
      _o5759:FireServer({tryingtoleave = true})
    end
  end
  function _o5679.TrackGameModule(_o5760, _o5761, _o5762, _o5763)
    local _o5764 = _o5760:GetRemote(_o5761)
    if not _o5764 then
      return nil
    end
    return _o5764.OnClientEvent:Connect(function(_o5765)
      if typeof(_o5765) == "table" and _o5765.GameModule == _o5762 then
        _o5763(_o5765)
      end
    end)
  end
  function _o5679.GetUpvalueHolders(_o5766, _o5767)
    return filtergc("function", {Upvalues = {_o5767}}) or {}
  end
  function _o5679.SwapUpvalue(_o5768, _o5769, _o5770, _o5771)
    for _o5772 = 1, debug.getinfo(_o5769).nups do
      if debug.getupvalue(_o5769, _o5772) == _o5770 then
        debug.setupvalue(_o5769, _o5772, _o5771)
      end
    end
  end
  function _o5679.GetDalgonaCrackHandlers(_o5773)
    return filtergc("function", {Constants = {"dalgona rework failed crack"}}) or {}
  end
  function _o5679.GetDalgonaCrackCount(_o5774, _o5775)
    for _o5776 = 1, debug.getinfo(_o5775).nups - 1 do
      local _o5777, _o5778 = debug.getupvalue(_o5775, _o5776), debug.getupvalue(_o5775, _o5776 + 1)
      if typeof(_o5777) == "number" and typeof(_o5778) == "Instance" and _o5778:IsA("NumberValue") then
        return _o5777
      end
    end
    return 0
  end
  function _o5679.IsFatalDalgonaCrack(_o5779, _o5780)
    local _o5781 = getrenv().shared.DalgonaRework and 5 or 3
    return _o5780 + (_o5779:GetValue("HardcoreMode") and 2 or 1) >= _o5781
  end
  function _o5679.FindDalgonaProgress(_o5782)
    for _o5783, _o5784 in ipairs(filtergc("function", {Constants = {"Completed"}}) or {}) do
      if string.find(debug.info(_o5784, "s"), "DalgonaClient", 1, true) then
        local _o5785, _o5786 = debug.getinfo(_o5784).nups, {}
        for _o5787 = 1, _o5785 do
          _o5786[_o5787] = debug.getupvalue(_o5784, _o5787)
        end
        for _o5788 = 1, _o5785 - 1 do
          local _o5789, _o5790 = _o5786[_o5788], _o5786[_o5788 + 1]
          if typeof(_o5789) == "number" and typeof(_o5790) == "number" and _o5790 > 0 and _o5789 <= _o5790 then
            for _o5791 = 1, _o5785 do
              local _o5792 = _o5786[_o5791]
              if typeof(_o5792) == "Instance" and _o5792:IsA("Model") and #_o5792:GetChildren() == _o5790 then
                return _o5784, _o5788, _o5790
              end
            end
          end
        end
      end
    end
    return nil
  end
  function _o5679.GetGlassHolder(_o5793)
    local _o5794 = Services.Workspace:FindFirstChild("GlassBridge")
    return _o5794 and _o5794:FindFirstChild("GlassHolder")
  end
  function _o5679.IsGlassPane(_o5795, _o5796, _o5797)
    return _o5796:IsA("Model") and _o5796.PrimaryPart ~= nil and _o5796.Parent ~= nil and _o5796.Parent.Parent == _o5797
  end
  function _o5679.IsFakeGlassPane(_o5798, _o5799)
    return _o5799.PrimaryPart ~= nil and _o5799.PrimaryPart:GetAttribute("exploitingisevil") and true or false
  end
  return _o5679
end
_o5551["Games/Ink Games/Loader.lua"] = function(...)
  return function(_o5800)
    local _o5801 = {MainTabGroup = _o5800:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o5800:TabGroup({Name = "Player"}), ThirdTabGroup = _o5800:TabGroup({Name = "Universal"}), FourthTabGroup = _o5800:TabGroup({Name = "Utilities"}), FifthTabGroup = _o5800:TabGroup({Name = "Settings"})}
    local _o5802 = {Games = _o5801.MainTabGroup:Tab({Name = "Games", Image = "rbxassetid://76639611611253"}), Events = _o5801.MainTabGroup:Tab({Name = "Events", Image = "rbxassetid://10734966248"}), Utility = _o5801.MainTabGroup:Tab({Name = "Utility", Image = "rbxassetid://10723417608"}), Player = _o5801.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o5801.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o5801.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o5801.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o5801.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o5801.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o5801.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o5801.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o5801.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o5801.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o5803 = {["Red Light Green Light"] = _o5802.Games:Section({Side = "Left"}), ["Dalgona"] = _o5802.Games:Section({Side = "Right"}), ["Tug Of War"] = _o5802.Games:Section({Side = "Left"}), ["Hide And Seek"] = _o5802.Games:Section({Side = "Right"}), ["Jump Rope"] = _o5802.Games:Section({Side = "Left"}), ["Glass Bridge"] = _o5802.Games:Section({Side = "Right"}), ["Mingle"] = _o5802.Games:Section({Side = "Left"}), ["Lights Out"] = _o5802.Games:Section({Side = "Right"}), ["Pentathlon"] = _o5802.Games:Section({Side = "Left"}), ["Sky Squid Game"] = _o5802.Games:Section({Side = "Right"}), ["Squid Game"] = _o5802.Games:Section({Side = "Left"}), ["Rebellion"] = _o5802.Events:Section({Side = "Left"}), ["Last Dinner"] = _o5802.Events:Section({Side = "Right"}), ["Vault"] = _o5802.Events:Section({Side = "Left"}), ["Guard Mode"] = _o5802.Events:Section({Side = "Right"}), ["Halloween Event"] = _o5802.Events:Section({Side = "Left"}), ["Christmas Event"] = _o5802.Events:Section({Side = "Right"}), ["Powers & Boosts"] = _o5802.Utility:Section({Side = "Left"}), ["Client Movement"] = _o5802.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o5802.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o5802.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o5802.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o5802.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Extrasensory Perception"] = _o5802.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o5802.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o5802.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o5802.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o5802.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o5802.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o5802.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o5802.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o5802.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o5802.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o5802.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o5802.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o5802.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o5802.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o5802.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o5802.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o5802.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o5802.Server:Section({Side = "Left"}), ["Server Information"] = _o5802.Server:Section({Side = "Left"}), ["Player Information"] = _o5802.Server:Section({Side = "Left"}), ["Staff Watch"] = _o5802.Server:Section({Side = "Right"}), ["Server Logs"] = _o5802.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o5802.Server:Section({Side = "Right"}), ["Developer Mode"] = _o5802.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o5802.Debug:Section({Side = "Right"}), ["Log Reports"] = _o5802.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o5802.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o5802.Settings:Section({Side = "Right"})}
    return {TabGroups = _o5801, AvailableTabs = _o5802, Sections = _o5803}
  end
end
_o5551["Games/Ink Games/Pre.lua"] = function(...)
  if Utility:CancelIfMissing({"hookfunction", "getconnections", "filtergc"}) then
    return false
  end
  getgenv().InkGamesLibrary = require("Games/Ink Games/Library/InkGamesLibrary.lua")
  local _o5804 = Services.ReplicatedFirst:FindFirstChild("LocalScript")
  if _o5804 and _o5804:IsA("LocalScript") then
    _o5804.Enabled = false
  end
  for _o5805, _o5806 in getconnections(Services.ContentProvider:GetAssetFetchStatusChangedSignal("6023565895")) do
    _o5806:Disable()
  end
  Maid.InkGamesNukeGuard = task.spawn(function()
    local _o5807 = filtergc("function", {Name = "nuking"}, true)
    while not _o5807 do
      task.wait(1)
      _o5807 = filtergc("function", {Name = "nuking"}, true)
    end
    hookfunction(_o5807, function()
    end)
  end)
  local function _o5808()
  end
  local function _o5809()
    for _o5810 = 1, 30 do
      local _o5811 = false
      for _o5812, _o5813 in filtergc("table", {Keys = {"antiDashNoclip", "AntiNoclipUntilDestroy"}}) do
        if _o5813.antiDashNoclip ~= _o5808 then
          _o5813.antiDashNoclip = _o5808
        end
        _o5811 = true
      end
      if _o5811 then
        return
      end
      task.wait(1)
    end
  end
  Maid.InkGamesAntiDashNoclip = task.spawn(_o5809)
  Maid.InkGamesAntiDashNoclipRespawn = Utility:GetPlayer().CharacterAdded:Connect(function()
    Maid.InkGamesAntiDashNoclip = task.spawn(_o5809)
  end)
  Maid.InkGamesMenuKeySink = function()
    Services.ContextActionService:UnbindAction("NonomyMenuKeySink")
  end
  Services.ContextActionService:BindActionAtPriority("NonomyMenuKeySink", function(_o5814, _o5815, _o5816)
    if _o5816 and _o5816.KeyCode == Maid.SetMenuKeybind or NonomyLibrary and NonomyLibrary:GetState() then
      return Enum.ContextActionResult.Sink
    end
    return Enum.ContextActionResult.Pass
  end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.LeftAlt, Enum.KeyCode.LeftControl, Enum.KeyCode.RightShift)
end
if type(_o5549) == "function" then
  _o5549(_o5551, _o5550, _o5552, _o5553)
end
return true
