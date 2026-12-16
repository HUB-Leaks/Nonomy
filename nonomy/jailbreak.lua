local _o3829 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o3830 = {}
local _o3831 = {}
local _o3832 = {["Games/Jailbreak/Features/Auto Combat.lua"] = "Auto Combat", ["Games/Jailbreak/Features/Auto Farm Police.lua"] = "Auto Farm Police", ["Games/Jailbreak/Features/Auto Farm Prisoner.lua"] = "Auto Farm Prisoner", ["Games/Jailbreak/Features/Bullet Tracers.lua"] = "Bullet Tracers", ["Games/Jailbreak/Features/Character Enhancements.lua"] = "Character Enhancements", ["Games/Jailbreak/Features/Gamepass Spoofing.lua"] = "Gamepass Spoofing", ["Games/Jailbreak/Features/Gun Modifications.lua"] = "Gun Modifications", ["Games/Jailbreak/Features/Police Automation.lua"] = "Police Automation", ["Games/Jailbreak/Features/Robbery Assists.lua"] = "Robbery Assists", ["Games/Jailbreak/Features/Route Editor.lua"] = "Route Editor", ["Games/Jailbreak/Features/Silent Aim.lua"] = "Silent Aim", ["Games/Jailbreak/Features/Vehicle Enhancements.lua"] = "Vehicle Enhancements", ["Games/Jailbreak/Features/Wallbang.lua"] = "Wallbang"}
local _o3833 = {["Games/Jailbreak/Features/Auto Combat.lua"] = {}, ["Games/Jailbreak/Features/Auto Farm Police.lua"] = {}, ["Games/Jailbreak/Features/Auto Farm Prisoner.lua"] = {}, ["Games/Jailbreak/Features/Bullet Tracers.lua"] = {}, ["Games/Jailbreak/Features/Character Enhancements.lua"] = {}, ["Games/Jailbreak/Features/Gamepass Spoofing.lua"] = {}, ["Games/Jailbreak/Features/Gun Modifications.lua"] = {}, ["Games/Jailbreak/Features/Police Automation.lua"] = {}, ["Games/Jailbreak/Features/Robbery Assists.lua"] = {}, ["Games/Jailbreak/Features/Route Editor.lua"] = {}, ["Games/Jailbreak/Features/Silent Aim.lua"] = {}, ["Games/Jailbreak/Features/Vehicle Enhancements.lua"] = {}, ["Games/Jailbreak/Features/Wallbang.lua"] = {}}
_o3831["Games/Jailbreak/Addons/UniversalAddon.lua"] = function(...)
  local _o3834 = {}
  function _o3834.ApplyPromptHolds(_o3835, _o3836)
    local _o3837 = JailbreakLibrary:GetModule("UI")
    for _o3838, _o3839 in pairs(_o3837 and _o3837.CircleAction.Specs or {}) do
      if _o3839.Timed and type(_o3839.Duration) == "number" then
        local _o3840 = _o3836[_o3839]
        if not _o3840 or _o3839.Duration ~= _o3840.Applied then
          _o3840 = {Original = _o3839.Duration}
          _o3836[_o3839] = _o3840
        end
        _o3840.Applied = _o3840.Original * _o3835
        _o3839.Duration = _o3840.Applied
        _o3839.OriginalDuration = _o3840.Original
      end
    end
  end
  function _o3834.RestorePromptHolds(_o3841)
    for _o3842, _o3843 in pairs(_o3841) do
      if _o3842.Duration == _o3843.Applied then
        _o3842.Duration = _o3843.Original
      end
      _o3842.OriginalDuration = nil
    end
    table.clear(_o3841)
  end
  return _o3834
end
_o3831["Games/Jailbreak/Features/Auto Combat.lua"] = function(...)
  local _o3844 = "Auto Combat"
  Sections[_o3844]:Toggle({Name = "Enable Punch Aura", KeybindEnabled = true, Default = false, Callback = function(_o3845)
    if not _o3845 then
      Utility:KillMaidInstance("PunchAura")
      Utility:KillMaidInstance("PunchAuraFace")
      Utility:KillMaidInstance("PunchAuraFaceHeartbeat")
      Utility:KillMaidInstance("PunchAuraRestore")
      Utility:KillMaidInstance("PunchKeyHook")
      return
    end
    Utility:KillMaidInstance("PunchAuraRestore")
    Utility:KillMaidInstance("PunchKeyHook")
    local _o3846, _o3847, _o3848 = {Part = nil, Rotation = nil}, JailbreakLibrary:GetNetwork(), {Key = nil}
    if _o3847 then
      Maid.PunchKeyHook = function()
        Utility:HookField(_o3847, "FireServer", "PunchAura", nil)
      end
      Utility:HookField(_o3847, "FireServer", "PunchAura", function(_o3849, _o3850, _o3851, ...)
        if JailbreakLibrary:GetNetworkCaller(_o3847) == "attemptPunch" then
          _o3848.Key = _o3851
        end
        return _o3849(_o3850, _o3851, ...)
      end)
    end
    Maid.PunchAuraRestore = function()
      Services.RunService:UnbindFromRenderStep("NonomyPunchAuraRestore")
      local _o3852 = JailbreakLibrary:GetRoot(Utility:GetCharacterTimeout())
      if _o3852 and _o3846.Rotation then
        _o3852.CFrame = CFrame.new(_o3852.Position) * _o3846.Rotation
      end
    end
    Maid.PunchAuraFace = Services.RunService.Stepped:Connect(function()
      local _o3853, _o3854 = JailbreakLibrary:GetRoot(Utility:GetCharacterTimeout()), _o3846.Part
      if not _o3853 or not _o3854 or not _o3854.Parent then
        return
      end
      _o3846.Rotation = _o3846.Rotation or _o3853.CFrame.Rotation
      _o3853.CFrame = JailbreakLibrary:GetFacingCFrame(_o3853, _o3854.Position)
    end)
    Maid.PunchAuraFaceHeartbeat = Services.RunService.Heartbeat:Connect(function()
      local _o3855, _o3856 = JailbreakLibrary:GetRoot(Utility:GetCharacterTimeout()), _o3846.Part
      if _o3855 and _o3856 and _o3856.Parent and _o3846.Rotation then
        _o3855.CFrame = JailbreakLibrary:GetFacingCFrame(_o3855, _o3856.Position)
      end
    end)
    Services.RunService:BindToRenderStep("NonomyPunchAuraRestore", Enum.RenderPriority.First.Value, function()
      local _o3857 = JailbreakLibrary:GetRoot(Utility:GetCharacterTimeout())
      if _o3857 and _o3846.Rotation then
        _o3857.CFrame = CFrame.new(_o3857.Position) * _o3846.Rotation
      end
      _o3846.Rotation = nil
    end)
    Maid.PunchAura = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Punch_Aura"].State do
        local _o3858 = NonomyLibrary:ReturnFeatures()
        local _o3859 = JailbreakLibrary:GetPunchTarget(_o3858["Aura_Range"]:GetValue(), _o3858["Aura_Targets"]:GetOptions(), _o3858["Aura_Team_Check"].State)
        if _o3859 and Utility:GetCharacterTimeout() and not JailbreakLibrary:GetEquipped() then
          if _o3858["Silent_Face_Target"].State then
            _o3846.Part = _o3859
            task.wait(_o3858["Face_Lead_Time"]:GetValue())
          end
          if _o3858["Hide_Punch_Animation"].State and _o3848.Key then
            JailbreakLibrary:FirePunch(_o3848.Key)
          else
            JailbreakLibrary:Punch()
          end
          if _o3846.Part then
            task.wait(_o3858["Face_Lead_Time"]:GetValue())
            _o3846.Part = nil
          end
        end
        task.wait(_o3858["Punch_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o3844]:CheckBox({Name = "Silent Face Target", Default = true, Callback = function(_o3860)
  end}, "WriteHere")
  Sections[_o3844]:CheckBox({Name = "Hide Punch Animation", Default = true, Callback = function(_o3861)
  end}, "WriteHere")
  Sections[_o3844]:CheckBox({Name = "Aura Team Check", Default = true, Callback = function(_o3862)
  end}, "WriteHere")
  Sections[_o3844]:Slider({Name = "Aura Range", DisplayMethod = "Tenths", Minimum = 1, Maximum = 25, Default = 8, Callback = function(_o3863)
  end}, "WriteHere")
  Sections[_o3844]:Slider({Name = "Face Lead Time", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, Default = 0.20000000000000001, Callback = function(_o3864)
  end}, "WriteHere")
  Sections[_o3844]:Slider({Name = "Punch Interval", DisplayMethod = "Tenths", Minimum = 0, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o3865)
  end}, "WriteHere")
  Sections[_o3844]:Dropdown({Name = "Aura Targets", Search = false, Multi = true, Required = true, Options = {"Players", "Wireboxes"}, Default = {"Players", "Wireboxes"}, Callback = function(_o3866)
  end}, "WriteHere")
  Sections[_o3844]:Divider()
  Sections[_o3844]:Toggle({Name = "Enable Auto Pop", KeybindEnabled = true, Default = false, Callback = function(_o3867)
    if not _o3867 then
      Utility:KillMaidInstance("AutoPop")
      Utility:KillMaidInstance("PopSwap")
      Utility:KillMaidInstance("PopKeyHook")
      return
    end
    Utility:KillMaidInstance("PopKeyHook")
    local _o3868 = JailbreakLibrary:GetNetwork()
    if not _o3868 then
      return
    end
    local _o3869 = {Vehicle = nil, Key = nil}
    Maid.PopKeyHook = function()
      Utility:HookField(_o3868, "FireServer", "AutoPop", nil)
    end
    Utility:HookField(_o3868, "FireServer", "AutoPop", function(_o3870, _o3871, _o3872, _o3873, _o3874, ...)
      if _o3869.Vehicle and _o3873 == _o3869.Vehicle and type(_o3874) == "string" then
        _o3869.Key = _o3872
      end
      return _o3870(_o3871, _o3872, _o3873, _o3874, ...)
    end)
    Maid.AutoPop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Pop"].State do
        local _o3875, _o3876 = NonomyLibrary:ReturnFeatures(), JailbreakLibrary:IsSwapping(Maid.ArrestSwap, Maid.TazeSwap, Maid.PopSwap)
        local _o3877, _o3878 = _o3876 and {} or JailbreakLibrary:GetPoppableVehicles(_o3875["Pop_Range"]:GetValue(), _o3875["Pop_Targets"]:GetOptions()), JailbreakLibrary:IsGun(JailbreakLibrary:GetEquipped())
        local _o3879 = not _o3878 and JailbreakLibrary:FindGunItem()
        if #_o3877 > 0 and (_o3878 or _o3879) then
          local _o3880, _o3881, _o3882 = _o3875["Pop_Burst_Time"]:GetValue(), _o3875["Pop_Hit_Delay"]:GetValue(), _o3875["Pop_Method"]:IsSelected("Remote")
          Maid.PopSwap = task.spawn(function()
            local _o3883, _o3884 = JailbreakLibrary:GetEquippedClass(), _o3878 and JailbreakLibrary:GetEquipped() or JailbreakLibrary:EquipItem(_o3879, 0.29999999999999999)
            for _o3885, _o3886 in ipairs(_o3884 and _o3877 or {}) do
              local _o3887 = false
              repeat
                if not _o3886.PrimaryPart then
                  _o3887 = true
                  break
                end
                local _o3888 = os.clock()
                if _o3882 then
                  if not _o3869.Key then
                    _o3869.Vehicle = _o3886
                    JailbreakLibrary:HitVehicleSurface(_o3884, _o3886)
                    while not _o3869.Key and os.clock() - _o3888 < 0.5 do
                      task.wait()
                    end
                    _o3869.Vehicle = nil
                  end
                  local _o3889, _o3890 = JailbreakLibrary:GetTireHealth(_o3886), os.clock()
                  while _o3869.Key and os.clock() - _o3890 < 0.80000000000000004 and os.clock() - _o3888 < _o3880 and JailbreakLibrary:GetEquipped() == _o3884 and JailbreakLibrary:GetTireHealth(_o3886) > 0 do
                    JailbreakLibrary:HitVehicleTires(_o3869.Key, _o3886, _o3884.__ClassName)
                    task.wait(_o3881)
                    local _o3891 = JailbreakLibrary:GetTireHealth(_o3886)
                    if _o3891 < _o3889 then
                      _o3890 = os.clock()
                    end
                    _o3889 = _o3891
                  end
                else
                  JailbreakLibrary:AimItemAt(_o3884, _o3886.PrimaryPart.Position)
                  while os.clock() - _o3888 < _o3880 and JailbreakLibrary:GetEquipped() == _o3884 and JailbreakLibrary:GetTireHealth(_o3886) > 0 do
                    pcall(_o3884.InputBegan, _o3884, {UserInputType = Enum.UserInputType.MouseButton1})
                    task.wait(0.050000000000000003)
                  end
                  pcall(_o3884.InputEnded, _o3884, {UserInputType = Enum.UserInputType.MouseButton1})
                  JailbreakLibrary:ClearItemAim(_o3884)
                end
                _o3887 = true
              until true
              if not _o3887 then
                break
              end
            end
            if not _o3878 then
              JailbreakLibrary:RestoreItem(_o3879, _o3883)
            end
          end)
        end
        task.wait(_o3875["Pop_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o3844]:Slider({Name = "Pop Range", DisplayMethod = "Round", Minimum = 1, Maximum = 1000, Default = 600, Callback = function(_o3892)
  end}, "WriteHere")
  Sections[_o3844]:Slider({Name = "Pop Burst Time", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 1.5, Callback = function(_o3893)
  end}, "WriteHere")
  Sections[_o3844]:Slider({Name = "Pop Hit Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, Default = 0.10000000000000001, Callback = function(_o3894)
  end}, "WriteHere")
  Sections[_o3844]:Slider({Name = "Pop Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o3895)
  end}, "WriteHere")
  Sections[_o3844]:Dropdown({Name = "Pop Method", Search = false, Multi = false, Required = true, Options = {"Remote", "Shoot"}, Default = 1, Callback = function(_o3896)
  end}, "WriteHere")
  Sections[_o3844]:Dropdown({Name = "Pop Targets", Search = false, Multi = true, Required = false, Options = {"Occupied Vehicles", "Empty Vehicles", "My Vehicle", "Teammate Vehicles"}, Default = {"Occupied Vehicles", "Empty Vehicles", "Teammate Vehicles"}, Callback = function(_o3897)
  end}, "WriteHere")
end
_o3831["Games/Jailbreak/Features/Auto Farm Police.lua"] = function(...)
  local _o3898 = "Auto Farm Police"
  Sections[_o3898]:Toggle({Name = "Enable Police Farm", KeybindEnabled = true, Default = false, Callback = function(_o3899)
  end}, "WriteHere")
  Sections[_o3898]:CheckBox({Name = "Auto Join Police", Default = true, Callback = function(_o3900)
  end}, "WriteHere")
  Sections[_o3898]:CheckBox({Name = "Farm Arrests", Default = true, Callback = function(_o3901)
  end}, "WriteHere")
  Sections[_o3898]:CheckBox({Name = "Farm Taze Assists", Default = true, Callback = function(_o3902)
  end}, "WriteHere")
  Sections[_o3898]:CheckBox({Name = "Pop Criminal Vehicles", Default = true, Callback = function(_o3903)
  end}, "WriteHere")
  Sections[_o3898]:CheckBox({Name = "Skip Armed Criminals", Default = false, Callback = function(_o3904)
  end}, "WriteHere")
  Sections[_o3898]:Slider({Name = "Police Target Range", DisplayMethod = "Round", Minimum = 50, Maximum = 5000, Default = 1500, Callback = function(_o3905)
  end}, "WriteHere")
  Sections[_o3898]:Slider({Name = "Minimum Bounty", DisplayMethod = "Round", Minimum = 0, Maximum = 50000, Default = 0, Callback = function(_o3906)
  end}, "WriteHere")
  Sections[_o3898]:Dropdown({Name = "Police Farm Mode", Search = false, Multi = false, Required = true, Options = {"Bounty Hunting", "Robbery Patrol", "Escapee Hunting", "Mixed"}, Default = 1, Callback = function(_o3907)
  end}, "WriteHere")
  Sections[_o3898]:Dropdown({Name = "Police Target Priority", Search = false, Multi = false, Required = true, Options = {"Highest Bounty", "Closest", "Lowest Health", "On Foot First"}, Default = 1, Callback = function(_o3908)
  end}, "WriteHere")
  Sections[_o3898]:Dropdown({Name = "Police Travel Method", Search = false, Multi = false, Required = true, Options = {"Teleport", "Fly", "Vehicle"}, Default = 1, Callback = function(_o3909)
  end}, "WriteHere")
  Sections[_o3898]:Dropdown({Name = "Patrolled Robberies", Search = true, Multi = true, Required = false, Options = JailbreakLibrary.RobberyOrder, Default = {"Bank", "Jewelry Store", "Museum", "Power Plant", "Mansion", "Oil Rig"}, Callback = function(_o3910)
  end}, "WriteHere")
  Sections[_o3898]:PlayerDropdown({Name = "Police Ignored Players", Search = true, Multi = true, Required = false, IncludeSelf = false, Callback = function(_o3911)
  end}, "WriteHere")
  Sections[_o3898]:Divider()
  Sections[_o3898]:Toggle({Name = "Enable Police Safety", KeybindEnabled = true, Default = true, Callback = function(_o3912)
  end}, "WriteHere")
  Sections[_o3898]:CheckBox({Name = "Retreat On Low Health", Default = true, Callback = function(_o3913)
  end}, "WriteHere")
  Sections[_o3898]:CheckBox({Name = "Avoid Criminal Groups", Default = false, Callback = function(_o3914)
  end}, "WriteHere")
  Sections[_o3898]:Slider({Name = "Police Retreat Health", DisplayMethod = "Round", Minimum = 5, Maximum = 95, Default = 35, Callback = function(_o3915)
  end}, "WriteHere")
  Sections[_o3898]:Slider({Name = "Criminal Group Size", DisplayMethod = "Round", Minimum = 2, Maximum = 8, Default = 3, Callback = function(_o3916)
  end}, "WriteHere")
  Sections[_o3898]:Divider()
  Sections[_o3898]:Toggle({Name = "Enable Police Server Hop", KeybindEnabled = true, Default = false, Callback = function(_o3917)
  end}, "WriteHere")
  Sections[_o3898]:CheckBox({Name = "Hop When No Criminals", Default = true, Callback = function(_o3918)
  end}, "WriteHere")
  Sections[_o3898]:CheckBox({Name = "Hop When Police Full", Default = true, Callback = function(_o3919)
  end}, "WriteHere")
  Sections[_o3898]:Slider({Name = "Police Idle Hop Delay", DisplayMethod = "Round", Minimum = 10, Maximum = 300, Default = 60, Callback = function(_o3920)
  end}, "WriteHere")
  Sections[_o3898]:RangeSlider({Name = "Police Server Size", Minimum = 1, Maximum = 30, DefaultMin = 8, DefaultMax = 30, DisplayMethod = "Round", Callback = function(_o3921, _o3922)
  end}, "WriteHere")
end
_o3831["Games/Jailbreak/Features/Auto Farm Prisoner.lua"] = function(...)
  local _o3923 = "Auto Farm Prisoner"
  Sections[_o3923]:Toggle({Name = "Enable Prisoner Farm", KeybindEnabled = true, Default = false, Callback = function(_o3924)
    if not _o3924 then
      Utility:KillMaidInstance("PrisonerFarm")
      Utility:KillMaidInstance("PrisonerFarmIdle")
      Utility:KillMaidInstance("PrisonerFarmPlane")
      Utility:HoldFeature("Enable_No_Lasers", false)
      Utility:HoldFeature("Enable_Noclip", false)
      Utility:HoldFeature("Enable_No_Ragdoll", false)
      Utility:HoldFeature("Enable_Fall_Damage_Change", false)
      JailbreakLibrary:SetSeatingEnabled(Utility:GetCharacterTimeout() and Utility:GetCharacterTimeout():FindFirstChildOfClass("Humanoid"), true)
      return
    end
    Maid.PrisonerFarmIdle = Utility:GetPlayer().Idled:Connect(function()
      JailbreakLibrary:ClickIdle()
    end)
    local _o3925
    Maid.PrisonerFarmPlane = Services.Workspace.ChildAdded:Connect(function(_o3926)
      if _o3926.Name == "Plane" then
        _o3925 = os.clock()
      end
    end)
    Maid.PrisonerFarm = task.spawn(function()
      local _o3927 = NonomyLibrary:ReturnFeatures()
      local _o3928, _o3929, _o3930, _o3931, _o3932 = _o3927["Farm_Status"], {}, {}, 0, os.clock()
      local function _o3933()
        return _o3927["Enable_Prisoner_Farm"].State
      end
      local function _o3934(_o3935, _o3936)
        _o3928:UpdateName(_o3935)
        _o3928:SetProgress(_o3936 or 0)
      end
      while _o3933() do
        local _o3937 = false
        repeat
          Utility:HoldFeature("Enable_No_Ragdoll", true)
          Utility:HoldFeature("Enable_Fall_Damage_Change", true)
          local _o3938 = Utility:GetCharacterTimeout()
          local _o3939, _o3940, _o3941, _o3942, _o3943, _o3944, _o3945, _o3946, _o3947 = _o3938 and _o3938:FindFirstChildOfClass("Humanoid"), JailbreakLibrary:GetRoot(_o3938), _o3927["Travel_Speed"]:GetValue(), _o3927["Walk_Speed"]:GetValue(), _o3927["Prisoner_Travel_Method"]:IsSelected("Vehicle"), _o3927["Robbery_Step_Delay"]:GetValue(), _o3927["Enable_Police_Evasion"].State, _o3927["Police_Avoid_Range"]:GetValue(), _o3927["Enable_Prisoner_Server_Hop"].State
          if JailbreakLibrary:IsChoosingTeam() then
            _o3934("Choosing Team")
            JailbreakLibrary:ChooseCriminalTeam()
            task.wait(3)
            _o3937 = true
            break
          end
          if not _o3940 or not _o3939 or _o3939.Health <= 0 then
            _o3934("Waiting For Character")
            task.wait(1)
            _o3937 = true
            break
          end
          if JailbreakLibrary:IsHandcuffed() then
            _o3934("Handcuffed")
            task.wait(1)
            _o3937 = true
            break
          end
          if JailbreakLibrary:GetTeamName() == "Prisoner" then
            local _o3948 = false
            for _o3949, _o3950 in pairs(_o3927["Robbery_Targets"]:GetOptions()) do
              _o3948 = _o3948 or _o3950 and JailbreakLibrary.RobberyPayouts[_o3949] ~= nil and JailbreakLibrary:IsRobberyAvailable(_o3949)
            end
            if not _o3948 and _o3947 and _o3927["Hop_When_All_Closed"].State then
              local _o3951 = _o3927["Prisoner_Server_Size"]
              local _o3952 = JailbreakLibrary:FindHopServer(_o3951.MinValue, _o3951.MaxValue)
              _o3934("Hopping: No Robberies")
              if _o3952 then
                JailbreakLibrary:HopTo(_o3952)
                task.wait(15)
              end
              task.wait(3)
              _o3937 = true
              break
            end
            if not _o3927["Auto_Escape_Prison"].State then
              _o3934("Waiting In Prison")
              task.wait(1)
              _o3937 = true
              break
            end
            _o3934("Escaping Prison", 25)
            if JailbreakLibrary:EscapePrison(_o3933, _o3942) then
              _o3931 = 0
            else
              _o3931 = _o3931 + 1
              if _o3931 >= 3 then
                _o3931 = 0
                _o3939.Health = 0
              end
              task.wait(1)
            end
            _o3937 = true
            break
          end
          if JailbreakLibrary:GetTeamName() ~= "Criminal" then
            _o3934("Not A Criminal")
            task.wait(2)
            _o3937 = true
            break
          end
          if _o3947 and _o3927["Hop_When_Police_Heavy"].State and JailbreakLibrary:CountPolice() >= _o3927["Police_Heavy_Count"]:GetValue() then
            _o3934("Hopping: Too Many Police")
            local _o3953 = _o3927["Prisoner_Server_Size"]
            local _o3954 = JailbreakLibrary:FindHopServer(_o3953.MinValue, _o3953.MaxValue)
            if _o3954 then
              JailbreakLibrary:HopTo(_o3954)
              task.wait(15)
            end
            task.wait(5)
            _o3937 = true
            break
          end
          if _o3945 and _o3939.Health < _o3927["Prisoner_Retreat_Health"]:GetValue() then
            local _o3955 = JailbreakLibrary.CriminalBases["City Base"]
            _o3934("Retreating To Heal")
            JailbreakLibrary:TravelTo(_o3955, _o3941, _o3943, _o3933, _o3942)
            while _o3933() and _o3939.Parent and _o3939.Health < _o3939.MaxHealth * 0.90000000000000002 do
              task.wait(1)
            end
            _o3937 = true
            break
          end
          local _o3956, _o3957, _o3958, _o3959, _o3960 = _o3927["Robbery_Targets"]:GetOptions(), _o3927["Prisoner_Farm_Mode"]:GetSelected(), {}, JailbreakLibrary:GetCargoPlaneTimes()
          local _o3961 = JailbreakLibrary:GetHubPosition("Cargo Plane")
          local _o3962 = _o3925 and _o3960 and _o3961 and JailbreakLibrary:GetCargoPlane() and os.clock() + (_o3961 - _o3940.Position).Magnitude / (_o3930["Cargo Plane"] or _o3941) < _o3925 + _o3960 - 12
          for _o3963, _o3964 in ipairs(JailbreakLibrary.RobberyOrder) do
            if _o3929[_o3964] == math.huge and JailbreakLibrary:GetRobberyStatus(_o3964) == 3 then
              _o3929[_o3964] = nil
            end
            local _o3965 = JailbreakLibrary.RobberyPayouts[_o3964] ~= nil and (not JailbreakLibrary.PathRobberies[_o3964] or JailbreakLibrary:GetRobberyPath(JailbreakLibrary:PickRobberyVariant(_o3964, _o3940.Position)) ~= nil) and (_o3964 ~= "Bank" or JailbreakLibrary:HasKeycard() and JailbreakLibrary:GetBankLayoutPath() ~= nil)
            local _o3966 = _o3965 and _o3956[_o3964] and (_o3929[_o3964] or 0) < os.clock() and JailbreakLibrary:IsRobberyAvailable(_o3964) and (_o3964 == "Cargo Plane" and (_o3962 and _o3961) or _o3964 ~= "Cargo Plane" and JailbreakLibrary:GetRobberyPosition(_o3964))
            if _o3966 then
              local _o3967, _o3968 = (_o3966 - _o3940.Position).Magnitude, JailbreakLibrary.RobberyPayouts[_o3964]
              local _o3969 = JailbreakLibrary.RobberyDurations[_o3964] + _o3967 / (_o3930[_o3964] or _o3941)
              local _o3970 = _o3957 == "Listed Order" and -_o3963 or _o3957 == "Closest First" and -_o3967 or _o3957 == "Highest Payout" and _o3968 or _o3968 / _o3969
              table.insert(_o3958, {Name = _o3964, Position = _o3966, Score = _o3970})
            end
          end
          table.sort(_o3958, function(_o3971, _o3972)
            return _o3971.Score > _o3972.Score
          end)
          local _o3973 = _o3958[1]
          if not _o3973 then
            _o3934("Waiting For Robberies")
            if _o3947 and _o3927["Hop_When_All_Closed"].State and os.clock() - _o3932 >= _o3927["Prisoner_Idle_Hop_Delay"]:GetValue() then
              local _o3974 = _o3927["Prisoner_Server_Size"]
              local _o3975 = JailbreakLibrary:FindHopServer(_o3974.MinValue, _o3974.MaxValue)
              _o3934("Hopping: No Robberies")
              if _o3975 then
                JailbreakLibrary:HopTo(_o3975)
                task.wait(15)
              end
              _o3932 = os.clock()
            end
            task.wait(1)
            _o3937 = true
            break
          end
          _o3932 = os.clock()
          local _o3976 = _o3973.Position
          _o3934("Traveling: " .. _o3973.Name, 10)
          JailbreakLibrary:RequestStream(_o3976)
          local _o3977 = JailbreakLibrary:PickRobberyVariant(_o3973.Name, _o3940.Position)
          local _o3978 = JailbreakLibrary.PathRobberies[_o3973.Name] and JailbreakLibrary:GetRobberyPath(_o3977)
          local _o3979 = _o3978 and JailbreakLibrary:GetHubPosition(_o3973.Name)
          _o3976 = _o3979 or _o3976
          local _o3980, _o3981 = os.clock(), (_o3976 - _o3940.Position).Magnitude
          if not JailbreakLibrary:TravelTo(_o3976, _o3941, _o3943, function()
            return _o3933() and JailbreakLibrary:IsRobberyAvailable(_o3973.Name)
          end, _o3942) then
            if _o3933() and not JailbreakLibrary:IsRobberyAvailable(_o3973.Name) then
              _o3934("Closed: " .. _o3973.Name)
              task.wait(1)
              _o3937 = true
              break
            end
            _o3929[_o3973.Name] = os.clock() + 180
            _o3930[_o3973.Name] = (_o3930[_o3973.Name] or _o3941) * 0.5
            task.wait(1)
            _o3937 = true
            break
          end
          _o3930[_o3973.Name] = _o3981 / math.max(os.clock() - _o3980, 1)
          if not JailbreakLibrary:IsRobberyAvailable(_o3973.Name) then
            _o3934("Closed: " .. _o3973.Name)
            _o3937 = true
            break
          end
          if _o3945 and _o3927["Skip_Guarded_Robberies"].State and JailbreakLibrary:CountPoliceNear(_o3973.Position, _o3946) > 0 then
            _o3934("Skipping Guarded: " .. _o3973.Name)
            _o3929[_o3973.Name] = os.clock() + 60
            _o3937 = true
            break
          end
          local function _o3982()
            return _o3945 and _o3927["Abort_Robbery_On_Police"].State and JailbreakLibrary:CountPoliceNear(JailbreakLibrary:GetRoot(Utility:GetCharacterTimeout()) and JailbreakLibrary:GetRoot(Utility:GetCharacterTimeout()).Position or _o3973.Position, _o3946) > 0
          end
          local function _o3983()
            return _o3933() and not _o3982() and not JailbreakLibrary:IsHandcuffed()
          end
          local _o3984, _o3985, _o3986 = JailbreakLibrary:GetCash(), JailbreakLibrary:GetRouteData().Robberies, _o3973.Name == "Bank" and JailbreakLibrary:GetBankLayoutPath()
          local _o3987 = _o3986 and not JailbreakLibrary:GetRobberyPath(_o3986) and JailbreakLibrary:GenerateBankLayoutPath()
          if _o3986 and not _o3987 and not JailbreakLibrary:GetRobberyPath(_o3986) then
            _o3934("No Path For " .. _o3986)
            _o3929[_o3973.Name] = os.clock() + 180
            _o3937 = true
            break
          end
          _o3934("Robbing: " .. _o3973.Name, 40)
          if not JailbreakLibrary:LeaveVehicle() then
            _o3934("Stuck In Vehicle")
            task.wait(1)
            _o3937 = true
            break
          end
          task.wait(_o3944)
          if JailbreakLibrary.PathRobberies[_o3973.Name] then
            Utility:HoldFeature("Enable_No_Ragdoll", JailbreakLibrary:GetRobberyBase(_o3973.Name) ~= "Tomb")
            local _o3988, _o3989 = JailbreakLibrary:GetRobberyAction(_o3973.Name, _o3942, _o3983)
            if _o3987 then
              _o3985[_o3986] = _o3987
            end
            if _o3988 and _o3978 then
              local _o3995, _o3996 = JailbreakLibrary:WalkRobberyPath(_o3977, _o3942, _o3983, function(_o3990, _o3991, _o3992)
                task.wait(_o3944)
                return _o3988(_o3990, _o3991, _o3992)
              end, _o3989, function(_o3993, _o3994)
                  Utility:HoldFeature("Enable_No_Lasers", _o3993)
                  Utility:HoldFeature("Enable_Noclip", _o3994)
                end)
              if _o3987 and _o3995 and _o3996 and JailbreakLibrary:IsCarryingLoot() then
                JailbreakLibrary:SaveRoutes()
                Utility:Notify("Auto Farm Prisoner", "Robbed " .. _o3986 .. " with a new path and saved it for next time.")
                _o3987 = nil
              end
            end
            if _o3987 then
              _o3985[_o3986] = nil
            end
            if _o3978 and _o3943 and _o3933() then
              _o3934("Leaving: " .. _o3973.Name, 70)
              JailbreakLibrary:EnsureVehicle(_o3933, _o3942, 50)
            end
            local _o3997 = JailbreakLibrary.RobberyCashOut[_o3973.Name]
            if _o3997 and _o3933() and JailbreakLibrary:IsCarryingLoot() then
              _o3934("Cashing Out: " .. _o3997, 85)
              JailbreakLibrary:TravelTo(JailbreakLibrary.CriminalBases[_o3997], _o3941, _o3943, _o3933, _o3942)
              local _o3998 = 0
              while _o3933() and JailbreakLibrary:IsCarryingLoot() and _o3998 < 15 do
                _o3998 = _o3998 + task.wait(0.5)
              end
            end
            _o3929[_o3973.Name] = JailbreakLibrary:GetCash() > _o3984 and math.huge or os.clock() + 30
          end
          if _o3973.Name == "Cargo Plane" then
            local _o3999, _o4000 = JailbreakLibrary:GetCargoPlane(), _o3925
            local function _o4001()
              return _o3983() and _o3999.Parent ~= nil
            end
            if _o3999 and _o4000 then
              _o3934("Waiting For Plane", 45)
              while _o4001() and os.clock() - _o4000 < _o3959 do
                task.wait(0.25)
              end
              local _o4002, _o4003 = _o3999.PrimaryPart.CFrame * Vector3.new(0, 0, 75), JailbreakLibrary:GetRoot(Utility:GetCharacterTimeout())
              _o3934("Boarding Plane", 50)
              local _o4004 = _o4001() and os.clock() - _o4000 < _o3960 and _o4003 and (JailbreakLibrary:WalkTo(Vector3.new(_o4002.X, _o4003.Position.Y, _o4002.Z), _o3942, _o4001) or JailbreakLibrary:MoveTo(Vector3.new(_o4002.X, _o4003.Position.Y, _o4002.Z), _o3942, _o4001)) and JailbreakLibrary:MoveTo(_o3999.PrimaryPart.CFrame * Vector3.new(0, 5.5999999999999996, 30), _o3942, _o4001)
              local _o4005 = _o4004 and JailbreakLibrary:GetCargoCrate(_o3999, _o4003.Position)
              if _o4005 then
                JailbreakLibrary:MoveTo(_o4005.Part.Position + Vector3.new(0, _o4005.Part.Size.Y / 2 + 3, 0), _o3942, _o4001)
                _o3934("Inspecting Crate", 60)
                JailbreakLibrary:PerformSpec(_o4005)
              end
              if _o4005 and JailbreakLibrary:IsInCargoPlane(_o3999) then
                _o3934("Waiting For Takeoff", 65)
                while _o4001() and os.clock() - _o4000 < _o3960 + 4 do
                  task.wait(0.25)
                end
                local _o4006 = _o3999:FindFirstChild("Lever") and _o3999.Lever.PrimaryPart
                local _o4007 = _o4006 and JailbreakLibrary:GetSpec(_o4006)
                _o3934("Opening Cargo Door", 70)
                if _o4007 and JailbreakLibrary:WalkInPlane(_o3999, _o3999.PrimaryPart.CFrame:PointToObjectSpace(_o4006.Position) * Vector3.new(1, 0, 1) + Vector3.new(0, 5.5999999999999996, 0), _o4001, 8) and JailbreakLibrary:PerformSpec(_o4007) then
                  task.wait(3.5)
                  _o3934("Jumping Out", 75)
                  JailbreakLibrary:WalkInPlane(_o3999, Vector3.new(0, 5.5999999999999996, 90), _o4001, 8)
                end
                local _o4008 = 0
                while _o3933() and _o4008 < 30 and (_o3999.Parent and JailbreakLibrary:IsInCargoPlane(_o3999) or _o3939.FloorMaterial == Enum.Material.Air) do
                  _o4008 = _o4008 + task.wait(0.25)
                end
              end
              local _o4009 = JailbreakLibrary:GetCargoDropPosition()
              if _o4009 and _o3933() and JailbreakLibrary:IsCarryingLoot() and not (_o3999.Parent and JailbreakLibrary:IsInCargoPlane(_o3999)) then
                _o3934("Delivering Cargo", 85)
                JailbreakLibrary:TravelTo(_o4009, _o3941, _o3943, _o3933, _o3942)
                local _o4010 = 0
                while _o3933() and JailbreakLibrary:IsCarryingLoot() and _o4010 < 15 do
                  _o4010 = _o4010 + task.wait(0.5)
                end
              end
            end
            _o3929[_o3973.Name] = JailbreakLibrary:GetCash() > _o3984 and math.huge or os.clock() + 30
          end
          if _o3982() then
            local _o4011 = _o3927["Evasion_Method"]:GetSelected()
            _o3934("Evading Police")
            _o3929[_o3973.Name] = os.clock() + 90
            if _o4011 == "Hide At Base" then
              JailbreakLibrary:TravelTo(JailbreakLibrary.CriminalBases["City Base"], _o3941, _o3943, _o3933, _o3942)
              task.wait(10)
            elseif _o4011 == "Server Hop" and _o3947 then
              local _o4012 = _o3927["Prisoner_Server_Size"]
              local _o4013 = JailbreakLibrary:FindHopServer(_o4012.MinValue, _o4012.MaxValue)
              if _o4013 then
                JailbreakLibrary:HopTo(_o4013)
                task.wait(15)
              end
            end
            _o3937 = true
            break
          end
          local _o4014 = JailbreakLibrary:GetBag()
          if _o4014 and _o3927["Cash_Out_When_Full"].State then
            local _o4015 = _o3927["Cash_Out_Location"]:GetSelected()
            local _o4016 = JailbreakLibrary.CriminalBases[_o4015]
            if not _o4016 then
              local _o4017 = JailbreakLibrary:GetRoot(Utility:GetCharacterTimeout())
              for _o4018, _o4019 in pairs(JailbreakLibrary.CriminalBases) do
                if not _o4016 or _o4017 and (_o4019 - _o4017.Position).Magnitude < (_o4016 - _o4017.Position).Magnitude then
                  _o4016 = _o4019
                end
              end
            end
            _o3934("Cashing Out", 80)
            JailbreakLibrary:TravelTo(_o4016, _o3941, _o3943, _o3933, _o3942)
            local _o4020 = 0
            while _o3933() and JailbreakLibrary:GetBag() and _o4020 < 15 do
              _o4020 = _o4020 + task.wait(0.5)
            end
          end
          local _o4021 = 0
          while JailbreakLibrary:GetCash() == _o3984 and _o4021 < 3 do
            _o4021 = _o4021 + task.wait(0.25)
          end
          _o3934("Earned $" .. math.max(JailbreakLibrary:GetCash() - _o3984, 0) .. " From " .. _o3973.Name, 100)
          task.wait(_o3944)
          _o3937 = true
        until true
        if not _o3937 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o3923]:CheckBox({Name = "Auto Escape Prison", Default = true, Callback = function(_o4022)
  end}, "WriteHere")
  Sections[_o3923]:CheckBox({Name = "Cash Out When Full", Default = true, Callback = function(_o4023)
  end}, "WriteHere")
  Sections[_o3923]:CheckBox({Name = "Skip Guarded Robberies", Default = true, Callback = function(_o4024)
  end}, "WriteHere")
  Sections[_o3923]:Slider({Name = "Robbery Step Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.29999999999999999, Callback = function(_o4025)
  end}, "WriteHere")
  Sections[_o3923]:Dropdown({Name = "Prisoner Farm Mode", Search = false, Multi = false, Required = true, Options = {"Smart Rotation", "Listed Order", "Closest First", "Highest Payout"}, Default = 1, Callback = function(_o4026)
  end}, "WriteHere")
  Sections[_o3923]:Dropdown({Name = "Prisoner Travel Method", Search = false, Multi = false, Required = true, Options = {"Vehicle", "On Foot"}, Default = 1, Callback = function(_o4027)
  end}, "WriteHere")
  Sections[_o3923]:Dropdown({Name = "Robbery Targets", Search = true, Multi = true, Required = true, Options = JailbreakLibrary.RobberyOrder, Default = JailbreakLibrary.RobberyOrder, Callback = function(_o4028)
  end}, "WriteHere")
  Sections[_o3923]:Dropdown({Name = "Cash Out Location", Search = false, Multi = false, Required = true, Options = {"Closest Base", "Volcano Base", "City Base"}, Default = 1, Callback = function(_o4029)
  end}, "WriteHere")
  Sections[_o3923]:Divider()
  Sections[_o3923]:Toggle({Name = "Enable Police Evasion", KeybindEnabled = true, Default = true, Callback = function(_o4030)
  end}, "WriteHere")
  Sections[_o3923]:CheckBox({Name = "Abort Robbery On Police", Default = true, Callback = function(_o4031)
  end}, "WriteHere")
  Sections[_o3923]:Slider({Name = "Police Avoid Range", DisplayMethod = "Round", Minimum = 20, Maximum = 500, Default = 120, Callback = function(_o4032)
  end}, "WriteHere")
  Sections[_o3923]:Slider({Name = "Prisoner Retreat Health", DisplayMethod = "Round", Minimum = 5, Maximum = 95, Default = 35, Callback = function(_o4033)
  end}, "WriteHere")
  Sections[_o3923]:Dropdown({Name = "Evasion Method", Search = false, Multi = false, Required = true, Options = {"Next Robbery", "Hide At Base", "Server Hop"}, Default = 1, Callback = function(_o4034)
  end}, "WriteHere")
  Sections[_o3923]:Divider()
  Sections[_o3923]:Toggle({Name = "Enable Prisoner Server Hop", KeybindEnabled = true, Default = false, Callback = function(_o4035)
  end}, "WriteHere")
  Sections[_o3923]:CheckBox({Name = "Hop When All Closed", Default = true, Callback = function(_o4036)
  end}, "WriteHere")
  Sections[_o3923]:CheckBox({Name = "Hop When Police Heavy", Default = false, Callback = function(_o4037)
  end}, "WriteHere")
  Sections[_o3923]:Slider({Name = "Prisoner Idle Hop Delay", DisplayMethod = "Round", Minimum = 10, Maximum = 300, Default = 60, Callback = function(_o4038)
  end}, "WriteHere")
  Sections[_o3923]:Slider({Name = "Police Heavy Count", DisplayMethod = "Round", Minimum = 1, Maximum = 15, Default = 6, Callback = function(_o4039)
  end}, "WriteHere")
  Sections[_o3923]:RangeSlider({Name = "Prisoner Server Size", Minimum = 1, Maximum = 30, DefaultMin = 8, DefaultMax = 30, DisplayMethod = "Round", Callback = function(_o4040, _o4041)
  end}, "WriteHere")
  Sections[_o3923]:Divider()
  Sections[_o3923]:Toggle({Name = "Show Farm Routes", KeybindEnabled = true, Default = false, Callback = function(_o4042)
    if not _o4042 then
      Utility:KillMaidInstance("PrisonerRouteView")
      Utility:KillMaidInstance("PrisonerRouteFolder")
      return
    end
    local _o4043, _o4044, _o4045 = Instance.new("Folder"), Instance.new("Folder"), nil
    _o4043.Name = "NonomyFarmRoutes"
    _o4044.Parent = _o4043
    _o4043.Parent = Services.Workspace
    Maid.PrisonerRouteFolder = _o4043
    JailbreakLibrary:DrawRouteNetwork(_o4043)
    Maid.PrisonerRouteView = Services.RunService.Heartbeat:Connect(function()
      local _o4046 = NonomyLibrary:ReturnFeatures()["Enable_Prisoner_Farm"].State and JailbreakLibrary.ActivePath or nil
      if _o4046 == _o4045 then
        return
      end
      _o4045 = _o4046
      _o4044:ClearAllChildren()
      for _o4047 = 2, #(_o4046 or {}) do
        JailbreakLibrary:DrawRouteLine(_o4046[_o4047 - 1].Position, _o4046[_o4047].Position, Color3.fromRGB(0, 255, 140), 1.3999999999999999, _o4044)
      end
    end)
  end}, "WriteHere")
  Sections[_o3923]:Divider()
  Sections[_o3923]:ProgressBar({Name = "Farm Status", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Farm_Status")
end
_o3831["Games/Jailbreak/Features/Bullet Tracers.lua"] = function(...)
  local _o4048 = "Bullet Tracers"
  Sections[_o4048]:Toggle({Name = "Enable Bullet Tracers", KeybindEnabled = true, Default = false, Callback = function(_o4049)
    if not _o4049 then
      Utility:KillMaidInstance("BulletTracers")
      Utility:KillMaidInstance("BulletTracerHook")
      Utility:KillMaidInstance("BulletTracerContainer")
      AimbotLibrary.RemoveShotListener("BulletTracers")
      return
    end
    local _o4050, _o4051, _o4052 = Instance.new("Folder"), {}, {}
    _o4050.Name = "NonomyBulletTracers"
    _o4050.Parent = Services.Workspace
    Maid.BulletTracerContainer = _o4050
    AimbotLibrary.AddShotListener("BulletTracers", function(_o4053, _o4054)
      table.insert(_o4052, {Origin = _o4053, EndPoint = _o4054, Reported = true})
    end)
    Maid.BulletTracers = Services.RunService.RenderStepped:Connect(function()
      local _o4055 = NonomyLibrary:ReturnFeatures()
      if not Maid.BulletTracerHook then
        local _o4056 = JailbreakLibrary:GetEquipped()
        local _o4057 = JailbreakLibrary:IsGun(_o4056) and JailbreakLibrary:FindMethodOwner(_o4056.BulletEmitter, "Emit")
        if _o4057 then
          local _o4058 = rawget(_o4057, "Emit")
          local function _o4063(_o4059, _o4060, _o4061, _o4062, ...)
            if typeof(_o4060) == "Vector3" and typeof(_o4061) == "Vector3" and _o4061.Magnitude > 0 then
              table.insert(_o4052, {Origin = _o4060, Direction = _o4061, Distance = math.min((tonumber(_o4062) or 1000) * (tonumber(_o4059.LifeSpan) or 1), 2000), Time = os.clock()})
            end
            return _o4058(_o4059, _o4060, _o4061, _o4062, ...)
          end
          Maid.BulletTracerHook = function()
            if rawget(_o4057, "Emit") == _o4063 then
              _o4057.Emit = _o4058
            end
          end
          _o4057.Emit = _o4063
        end
      end
      if #_o4052 > 0 then
        local _o4064 = {Thickness = _o4055["Bullet_Tracer_Thickness"]:GetValue(), Transparency = _o4055["Bullet_Tracer_Transparency"]:GetValue(), Material = _o4055["Bullet_Tracer_Material"]:GetSelected(), Color = _o4055["Bullet_Tracer_Effects"]:IsSelected("Rainbow") and ScreenLibrary.GetRainbow(_o4055["Bullet_Tracer_Rainbow_Speed"]:GetValue()) or _o4055["Bullet_Tracer_Color"].Color, StartOffset = _o4055["Bullet_Tracer_Start_Offset"]:GetValue(), Limit = _o4055["Bullet_Tracer_Limit"]:GetValue()}
        for _o4065, _o4066 in ipairs(_o4052) do
          if _o4066.Reported or not AimbotLibrary.WasShotReported(_o4066.Time) then
            UniversalLibrary.SpawnTracer(_o4051, _o4050, _o4066.Origin, _o4066.EndPoint or UniversalLibrary.GetShotEndPoint(_o4066.Origin, _o4066.Direction, _o4066.Distance, {Utility:GetCamera(), _o4050, Utility:GetCharacterTimeout() or nil}), _o4064)
          end
        end
        table.clear(_o4052)
      end
      UniversalLibrary.StepTracers(_o4051, _o4055["Bullet_Tracer_Duration"]:GetValue(), _o4055["Bullet_Tracer_Fade"].State, _o4055["Bullet_Tracer_Effects"]:IsSelected("Shrink"))
    end)
  end}, "WriteHere")
  Sections[_o4048]:Button({Name = "Customize Bullet Tracers", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "WriteHere")
  Sections[_o4048]:Slider({Name = "Start Offset", DisplayMethod = "Tenths", Minimum = 0, Maximum = 25, Default = 6, Callback = function(_o4067)
  end}, "Bullet_Tracer_Start_Offset")
  Sections[_o4048]:Slider({Name = "Tracer Limit", DisplayMethod = "Round", Minimum = 5, Maximum = 300, Default = 80, Callback = function(_o4068)
  end}, "Bullet_Tracer_Limit")
end
_o3831["Games/Jailbreak/Features/Character Enhancements.lua"] = function(...)
  local _o4069 = "Character Enhancements"
  Sections[_o4069]:Toggle({Name = "Enable No Ragdoll", KeybindEnabled = true, Default = false, Callback = function(_o4070)
    if not _o4070 then
      Utility:KillMaidInstance("NoRagdollHook")
      return
    end
    Utility:KillMaidInstance("NoRagdollHook")
    local _o4071, _o4072 = JailbreakLibrary:GetModule("Falling"), JailbreakLibrary:GetModule("TagUtils")
    if not _o4071 or not _o4072 then
      return
    end
    local _o4073, _o4074 = rawget(_o4071, "StartRagdolling"), rawget(_o4072, "isPointInTag")
    Maid.NoRagdollHook = function()
      _o4071.StartRagdolling = _o4073
      _o4072.isPointInTag = _o4074
    end
    _o4071.StartRagdolling = function()
      return false
    end
    _o4072.isPointInTag = function(_o4075, _o4076, ...)
      if _o4076 == "NoRagdoll" then
        return true
      end
      return _o4074(_o4075, _o4076, ...)
    end
  end}, "WriteHere")
  Sections[_o4069]:Divider()
  Sections[_o4069]:Toggle({Name = "Enable Fall Damage Change", KeybindEnabled = true, Default = false, Callback = function(_o4077)
    if not _o4077 then
      Utility:KillMaidInstance("FallDamageHook")
      return
    end
    Utility:KillMaidInstance("FallDamageHook")
    local _o4078 = JailbreakLibrary:GetNetwork()
    if not _o4078 then
      return
    end
    Maid.FallDamageHook = function()
      Utility:HookField(_o4078, "FireServer", "FallDamage", nil)
    end
    Utility:HookField(_o4078, "FireServer", "FallDamage", function(_o4079, _o4080, _o4081, _o4082, ...)
      if type(_o4082) ~= "number" or JailbreakLibrary:GetNetworkCaller(_o4078) ~= "StopFalling" then
        return _o4079(_o4080, _o4081, _o4082, ...)
      end
      local _o4083 = NonomyLibrary:ReturnFeatures()
      if _o4083["Fall_Damage_Type"]:IsSelected("No Fall Damage") or _o4083["Enable_Prisoner_Farm"].State or JailbreakLibrary.RouteTesting then
        return
      end
      return _o4079(_o4080, _o4081, _o4082 * (1 - _o4083["Reduced_Fall_Damage"]:GetValue() / 100), ...)
    end)
  end}, "WriteHere")
  Sections[_o4069]:Slider({Name = "Reduced Fall Damage", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o4084)
  end}, "WriteHere")
  Sections[_o4069]:Dropdown({Name = "Fall Damage Type", Search = false, Multi = false, Required = true, Options = {"No Fall Damage", "Reduced Fall Damage"}, Default = 1, Callback = function(_o4085)
  end}, "WriteHere")
  Sections[_o4069]:Divider()
  Sections[_o4069]:Toggle({Name = "Enable No Lasers", KeybindEnabled = true, Default = false, Callback = function(_o4086)
    if not _o4086 then
      Utility:KillMaidInstance("NoLasers")
      Utility:KillMaidInstance("NoLasersAdded")
      Utility:KillMaidInstance("NoLasersRestore")
      return
    end
    Utility:KillMaidInstance("NoLasersRestore")
    local _o4087, _o4088 = setmetatable({}, {__mode = "k"}), JailbreakLibrary:GetNamedHazardParts()
    Maid.NoLasersRestore = function()
      for _o4089, _o4090 in pairs(_o4087) do
        _o4089.CanTouch = _o4090
      end
    end
    Maid.NoLasersAdded = Services.Workspace.DescendantAdded:Connect(function(_o4091)
      if JailbreakLibrary:IsNamedHazard(_o4091) then
        _o4088[_o4091] = true
      end
    end)
    Maid.NoLasers = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_No_Lasers"].State do
        for _o4092, _o4093 in ipairs({_o4088, JailbreakLibrary:GetTaggedHazardParts()}) do
          for _o4094 in pairs(_o4093) do
            local _o4095 = false
            repeat
              if not _o4094.Parent then
                _o4088[_o4094] = nil
                _o4095 = true
                break
              end
              if _o4087[_o4094] == nil then
                _o4087[_o4094] = _o4094.CanTouch
              end
              _o4094.CanTouch = false
              _o4095 = true
            until true
            if not _o4095 then
              break
            end
          end
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Laser_Scan_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o4069]:Slider({Name = "Laser Scan Interval", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 30, Default = 3, Callback = function(_o4096)
  end}, "WriteHere")
end
_o3831["Games/Jailbreak/Features/Gamepass Spoofing.lua"] = function(...)
  local _o4097 = "Gamepass Spoofing"
  Sections[_o4097]:Toggle({Name = "Enable Gamepass Spoof", KeybindEnabled = true, Default = false, Callback = function(_o4098)
    if not _o4098 then
      Utility:KillMaidInstance("GamepassSpoof")
      Utility:KillMaidInstance("GamepassSpoofRestore")
      return
    end
    Utility:KillMaidInstance("GamepassSpoofRestore")
    local _o4099 = {}
    Maid.GamepassSpoofRestore = function()
      for _o4100 in pairs(_o4099) do
        JailbreakLibrary:UnspoofGamepass(_o4100)
      end
    end
    Maid.GamepassSpoof = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Gamepass_Spoof"].State do
        local _o4101 = NonomyLibrary:ReturnFeatures()["Spoofed_Gamepasses"]:GetOptions()
        for _o4102, _o4103 in ipairs(JailbreakLibrary:GetGamepassNames()) do
          local _o4104 = _o4101[_o4103] and not JailbreakLibrary:OwnsGamepass(_o4103)
          if _o4104 and not _o4099[_o4103] then
            JailbreakLibrary:SpoofGamepass(_o4103)
            _o4099[_o4103] = true
          elseif not _o4104 and _o4099[_o4103] then
            JailbreakLibrary:UnspoofGamepass(_o4103)
            _o4099[_o4103] = nil
          end
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o4097]:Dropdown({Name = "Spoofed Gamepasses", Search = false, Multi = true, Required = false, Options = JailbreakLibrary:GetGamepassNames(), Default = {"BOSS"}, Callback = function(_o4105)
  end}, "WriteHere")
end
_o3831["Games/Jailbreak/Features/Gun Modifications.lua"] = function(...)
  local _o4106 = "Gun Modifications"
  Sections[_o4106]:Toggle({Name = "Enable Fire Rate Change", KeybindEnabled = true, Default = false, Callback = function(_o4107)
    if not _o4107 then
      Utility:KillMaidInstance("FireRateHook")
      return
    end
    Utility:KillMaidInstance("FireRateHook")
    local _o4108 = JailbreakLibrary:GetModule("Gun")
    if not _o4108 then
      return
    end
    local _o4109 = rawget(_o4108, "CheckNextShotPossible")
    Maid.FireRateHook = function()
      _o4108.CheckNextShotPossible = _o4109
    end
    _o4108.CheckNextShotPossible = function(_o4110, ...)
      local _o4111 = NonomyLibrary:ReturnFeatures()
      if _o4111["Fire_Rate_Type"]:IsSelected("No Cooldown") then
        return true
      end
      return JailbreakLibrary:IsShotReady(_o4110, _o4111["Reduced_Fire_Cooldown"]:GetValue() / 100)
    end
  end}, "WriteHere")
  Sections[_o4106]:Slider({Name = "Reduced Fire Cooldown", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o4112)
  end}, "WriteHere")
  Sections[_o4106]:Dropdown({Name = "Fire Rate Type", Search = false, Multi = false, Required = true, Options = {"No Cooldown", "Reduced Cooldown"}, Default = 1, Callback = function(_o4113)
  end}, "WriteHere")
  Sections[_o4106]:Divider()
  Sections[_o4106]:Toggle({Name = "Enable Recoil Change", KeybindEnabled = true, Default = false, Callback = function(_o4114)
    if not _o4114 then
      Utility:KillMaidInstance("RecoilChange")
      Utility:KillMaidInstance("RecoilChangeRestore")
      return
    end
    Utility:KillMaidInstance("RecoilChangeRestore")
    local _o4115 = {}
    Maid.RecoilChangeRestore = function()
      for _o4116, _o4117 in pairs(_o4115) do
        _o4116.CamShakeMagnitude = _o4117.Magnitude
      end
    end
    Maid.RecoilChange = Services.RunService.Heartbeat:Connect(function()
      local _o4118, _o4119 = NonomyLibrary:ReturnFeatures(), JailbreakLibrary:GetEquipped()
      local _o4120 = JailbreakLibrary:IsGun(_o4119) and _o4119.Config
      if not _o4120 then
        return
      end
      if _o4115[_o4120] == nil then
        _o4115[_o4120] = {Magnitude = _o4120.CamShakeMagnitude}
      end
      if _o4118["Recoil_Type"]:IsSelected("No Recoil") then
        _o4120.CamShakeMagnitude = 0
      else
        _o4120.CamShakeMagnitude = (_o4115[_o4120].Magnitude or 0) * (1 - _o4118["Reduced_Recoil_Amount"]:GetValue() / 100)
      end
    end)
  end}, "WriteHere")
  Sections[_o4106]:Slider({Name = "Reduced Recoil Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o4121)
  end}, "WriteHere")
  Sections[_o4106]:Dropdown({Name = "Recoil Type", Search = false, Multi = false, Required = true, Options = {"No Recoil", "Reduced Recoil"}, Default = 1, Callback = function(_o4122)
  end}, "WriteHere")
  Sections[_o4106]:Divider()
  Sections[_o4106]:Toggle({Name = "Enable Spread Change", KeybindEnabled = true, Default = false, Callback = function(_o4123)
    if not _o4123 then
      Utility:KillMaidInstance("SpreadChange")
      Utility:KillMaidInstance("SpreadChangeRestore")
      return
    end
    Utility:KillMaidInstance("SpreadChangeRestore")
    local _o4124 = {}
    Maid.SpreadChangeRestore = function()
      for _o4125, _o4126 in pairs(_o4124) do
        _o4125.BulletSpread = _o4126.Spread
      end
    end
    Maid.SpreadChange = Services.RunService.Heartbeat:Connect(function()
      local _o4127, _o4128 = NonomyLibrary:ReturnFeatures(), JailbreakLibrary:GetEquipped()
      if not JailbreakLibrary:IsGun(_o4128) or not _o4128.Config then
        return
      end
      local _o4129, _o4130 = _o4128.Config, _o4127["Spread_Type"]:IsSelected("No Spread") and 0 or 1 - _o4127["Reduced_Spread_Amount"]:GetValue() / 100
      if _o4124[_o4129] == nil then
        _o4124[_o4129] = {Spread = _o4129.BulletSpread}
      end
      _o4129.BulletSpread = (_o4124[_o4129].Spread or 0) * _o4130
    end)
  end}, "WriteHere")
  Sections[_o4106]:Slider({Name = "Reduced Spread Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o4131)
  end}, "WriteHere")
  Sections[_o4106]:Dropdown({Name = "Spread Type", Search = false, Multi = false, Required = true, Options = {"No Spread", "Reduced Spread"}, Default = 1, Callback = function(_o4132)
  end}, "WriteHere")
  Sections[_o4106]:Divider()
  Sections[_o4106]:Toggle({Name = "Enable Spoof Headshot", KeybindEnabled = true, Default = false, Callback = function(_o4133)
    if not _o4133 then
      Utility:KillMaidInstance("SpoofHeadshot")
      Utility:KillMaidInstance("SpoofHeadshotRestore")
      return
    end
    Utility:KillMaidInstance("SpoofHeadshotRestore")
    local _o4134 = setmetatable({}, {__mode = "k"})
    Maid.SpoofHeadshotRestore = function()
      for _o4135, _o4136 in pairs(_o4134) do
        if rawget(_o4135, "Emit") == _o4136 then
          _o4135.Emit = nil
        end
      end
    end
    Maid.SpoofHeadshot = Services.RunService.RenderStepped:Connect(function()
      local _o4137 = JailbreakLibrary:GetEquipped()
      if not JailbreakLibrary:IsGun(_o4137) or rawget(_o4137.BulletEmitter, "Emit") ~= nil then
        return
      end
      local _o4138 = _o4137.BulletEmitter
      local _o4139 = _o4138.Emit
      _o4134[_o4138] = function(_o4140, _o4141, _o4142, _o4143, ...)
        if math.random(1, 100) <= NonomyLibrary:ReturnFeatures()["Headshot_Chance"]:GetValue() then
          _o4142 = JailbreakLibrary:GetHeadshotDirection(_o4141, _o4142, _o4143) or _o4142
        end
        return _o4139(_o4140, _o4141, _o4142, _o4143, ...)
      end
      _o4138.Emit = _o4134[_o4138]
    end)
  end}, "WriteHere")
  Sections[_o4106]:Slider({Name = "Headshot Chance", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 100, Callback = function(_o4144)
  end}, "WriteHere")
end
_o3831["Games/Jailbreak/Features/Police Automation.lua"] = function(...)
  local _o4145 = "Police Automation"
  Sections[_o4145]:Toggle({Name = "Enable Auto Arrest", KeybindEnabled = true, Default = false, Callback = function(_o4146)
    if not _o4146 then
      Utility:KillMaidInstance("AutoArrest")
      Utility:KillMaidInstance("ArrestSwap")
      return
    end
    Maid.AutoArrest = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Arrest"].State do
        local _o4147, _o4148, _o4149 = NonomyLibrary:ReturnFeatures(), JailbreakLibrary:IsSwapping(Maid.ArrestSwap, Maid.TazeSwap, Maid.PopSwap), JailbreakLibrary:GetEquippedClass() == "Handcuffs"
        if not _o4148 and (_o4149 or _o4147["Passive_Arrest"].State) then
          local _o4150, _o4151 = JailbreakLibrary:GetArrestTargets(_o4147["Arrest_Range"]:GetValue()), _o4147["Arrest_Delay"]:GetValue()
          if #_o4150 > 0 then
            Maid.ArrestSwap = task.spawn(function()
              local _o4152, _o4153 = JailbreakLibrary:GetInventoryItem("Handcuffs"), JailbreakLibrary:GetEquippedClass()
              if JailbreakLibrary:EquipItem(_o4152, JailbreakLibrary.SwapDelay) then
                for _o4154, _o4155 in ipairs(_o4150) do
                  JailbreakLibrary:ArrestPlayer(_o4155.Player)
                  task.wait(_o4151)
                end
              end
              JailbreakLibrary:RestoreItem(_o4152, _o4153)
            end)
          end
        end
        task.wait(_o4147["Arrest_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o4145]:CheckBox({Name = "Passive Arrest", Default = false, Callback = function(_o4156)
  end}, "WriteHere")
  Sections[_o4145]:Slider({Name = "Arrest Range", DisplayMethod = "Tenths", Minimum = 1, Maximum = 10, Default = 10, Callback = function(_o4157)
  end}, "WriteHere")
  Sections[_o4145]:Slider({Name = "Arrest Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.59999999999999998, Callback = function(_o4158)
  end}, "WriteHere")
  Sections[_o4145]:Slider({Name = "Arrest Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o4159)
  end}, "WriteHere")
  Sections[_o4145]:Divider()
  Sections[_o4145]:Toggle({Name = "Enable Auto Taze", KeybindEnabled = true, Default = false, Callback = function(_o4160)
    if not _o4160 then
      Utility:KillMaidInstance("AutoTaze")
      Utility:KillMaidInstance("TazeSwap")
      return
    end
    Maid.AutoTaze = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Taze"].State do
        local _o4161, _o4162, _o4163 = NonomyLibrary:ReturnFeatures(), JailbreakLibrary:IsSwapping(Maid.ArrestSwap, Maid.TazeSwap, Maid.PopSwap), JailbreakLibrary:GetEquippedClass() == "Taser"
        if not _o4162 and (_o4163 or _o4161["Passive_Taze"].State) and JailbreakLibrary:IsTaserReady() then
          local _o4164 = JailbreakLibrary:GetTazeTarget(_o4161["Taze_Range"]:GetValue(), _o4161["Taze_Wall_Check"].State)
          if _o4164 then
            Maid.TazeSwap = task.spawn(function()
              local _o4165, _o4166 = JailbreakLibrary:GetInventoryItem("Taser"), JailbreakLibrary:GetEquippedClass()
              local _o4167 = JailbreakLibrary:EquipItem(_o4165, JailbreakLibrary.SwapDelay)
              if _o4167 then
                JailbreakLibrary:TazePlayer(_o4167, _o4164)
              end
              JailbreakLibrary:RestoreItem(_o4165, _o4166)
            end)
          end
        end
        task.wait(_o4161["Taze_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o4145]:CheckBox({Name = "Passive Taze", Default = false, Callback = function(_o4168)
  end}, "WriteHere")
  Sections[_o4145]:CheckBox({Name = "Taze Wall Check", Default = true, Callback = function(_o4169)
  end}, "WriteHere")
  Sections[_o4145]:Slider({Name = "Taze Range", DisplayMethod = "Round", Minimum = 1, Maximum = 85, Default = 85, Callback = function(_o4170)
  end}, "WriteHere")
  Sections[_o4145]:Slider({Name = "Taze Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o4171)
  end}, "WriteHere")
  Sections[_o4145]:Divider()
  Sections[_o4145]:Toggle({Name = "Enable Auto Eject", KeybindEnabled = true, Default = false, Callback = function(_o4172)
    if not _o4172 then
      Utility:KillMaidInstance("AutoEject")
      return
    end
    Maid.AutoEject = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Eject"].State do
        local _o4173 = NonomyLibrary:ReturnFeatures()
        for _o4174, _o4175 in ipairs(JailbreakLibrary:GetVehiclesNear(_o4173["Eject_Range"]:GetValue(), _o4173["Eject_Team_Check"].State, _o4173["Only_Eject_Criminals"].State)) do
          JailbreakLibrary:EjectVehicle(_o4175)
        end
        task.wait(_o4173["Eject_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o4145]:CheckBox({Name = "Only Eject Criminals", Default = true, Callback = function(_o4176)
  end}, "WriteHere")
  Sections[_o4145]:CheckBox({Name = "Eject Team Check", Default = true, Callback = function(_o4177)
  end}, "WriteHere")
  Sections[_o4145]:Slider({Name = "Eject Range", DisplayMethod = "Round", Minimum = 1, Maximum = 600, Default = 600, Callback = function(_o4178)
  end}, "WriteHere")
  Sections[_o4145]:Slider({Name = "Eject Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o4179)
  end}, "WriteHere")
end
_o3831["Games/Jailbreak/Features/Robbery Assists.lua"] = function(...)
  local _o4180 = "Robbery Assists"
  Sections[_o4180]:Toggle({Name = "Auto Power Plant Puzzle", KeybindEnabled = true, Default = false, Callback = function(_o4181)
    if not _o4181 then
      Utility:KillMaidInstance("AutoPowerPlantPuzzle")
      return
    end
    local _o4182 = Utility:GetPlayer():WaitForChild("PlayerGui")
    Maid.AutoPowerPlantPuzzle = _o4182.ChildAdded:Connect(function(_o4183)
      if _o4183.Name == "FlowGui" then
        task.defer(function()
          JailbreakLibrary:SkipFlowPuzzle()
        end)
      end
    end)
    JailbreakLibrary:SkipFlowPuzzle()
  end}, "WriteHere")
  Sections[_o4180]:Toggle({Name = "Auto Casino Code", KeybindEnabled = true, Default = false, Callback = function(_o4184)
    if not _o4184 then
      Utility:KillMaidInstance("AutoCasinoCode")
      return
    end
    Maid.AutoCasinoCode = task.spawn(function()
      local _o4185 = 0
      while NonomyLibrary:ReturnFeatures()["Auto_Casino_Code"].State do
        if os.clock() - _o4185 > 2 and JailbreakLibrary:OpenCasinoKeypad() then
          _o4185 = os.clock()
          task.wait(0.10000000000000001)
        end
        local _o4186 = JailbreakLibrary:SubmitOpenCasinoKeypad()
        if _o4186 then
          Utility:Notify("Casino", "Entered the code " .. _o4186 .. ".")
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o4180]:Divider()
  Sections[_o4180]:Toggle({Name = "Train Notifications", KeybindEnabled = true, Default = false, Callback = function(_o4187)
    if not _o4187 then
      Utility:KillMaidInstance("TrainNotifications")
      return
    end
    local _o4188, _o4189 = {"is here and open to rob", "is being robbed", "has left"}, {}
    Maid.TrainNotifications = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Train_Notifications"].State do
        for _o4190, _o4191 in ipairs({"Passenger Train", "Cargo Train"}) do
          local _o4192 = JailbreakLibrary:GetRobberyStatus(_o4191)
          if _o4192 ~= _o4189[_o4191] and _o4188[_o4192] and (_o4189[_o4191] ~= nil or _o4192 ~= 3) then
            local _o4193, _o4194 = JailbreakLibrary:GetTrainPosition(_o4191), JailbreakLibrary:GetRoot(Utility:GetCharacterTimeout())
            local _o4195 = _o4193 and _o4194 and _o4192 ~= 3 and string.format(", %d studs away", (_o4193 - _o4194.Position).Magnitude) or ""
            Utility:Notify("Train", _o4191 .. " " .. _o4188[_o4192] .. _o4195 .. ".")
          end
          _o4189[_o4191] = _o4192
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
end
_o3831["Games/Jailbreak/Features/Route Editor.lua"] = function(...)
  local _o4196, _o4197 = "Route Editor", Utility:IsSetting("DeveloperMode") and not Utility:IsMobileDevice()
  local _o4198, _o4199, _o4200, _o4201, _o4202 = not _o4197 and {true, "Enable Developer Mode in Startup Settings to unlock this."} or nil, "Nonomy-Core/Games/Jailbreak/Library/JailbreakRoutes.lua", {"Prison Exit", "City Base", "Volcano Base", "Jewelry Store", "Bank", "Museum", "Power Plant", "Gas Station", "Donut Store", "Grocery Store", "Tomb", "Crown Jewel", "Mansion", "Oil Rig"}, {"Gas Station", "Donut Store", "Grocery Store", "Power Plant", "Bank", "Jewelry Store Left", "Jewelry Store Right", "Jewelry Leave", "Museum", "Tomb", "Crown Jewel", "Crown Jewel Security", "Crown Jewel Vault", "Mansion", "Cargo Plane"}, JailbreakLibrary:GetBankLayoutPath()
  for _o4203 in pairs(JailbreakLibrary:GetRouteData().Robberies or {}) do
    if string.match(_o4203, "^Bank %d") and not table.find(_o4201, _o4203) then
      table.insert(_o4201, _o4203)
    end
  end
  if _o4202 and not table.find(_o4201, _o4202) then
    table.insert(_o4201, _o4202)
  end
  local _o4204, _o4205, _o4206 = {P = "Destinations", S = "Shared Positions", E = "Routes", R = "Robbery Paths"}, {}, {["Gas Station"] = Color3.fromRGB(255, 170, 0), ["Donut Store"] = Color3.fromRGB(255, 90, 200), ["Grocery Store"] = Color3.fromRGB(0, 255, 140), ["Power Plant"] = Color3.fromRGB(0, 200, 255), ["Bank"] = Color3.fromRGB(255, 230, 0), ["Jewelry Store Left"] = Color3.fromRGB(160, 90, 255), ["Jewelry Store Right"] = Color3.fromRGB(110, 140, 255), ["Jewelry Leave"] = Color3.fromRGB(255, 255, 140), ["Museum"] = Color3.fromRGB(255, 60, 60), ["Tomb"] = Color3.fromRGB(200, 140, 70), ["Crown Jewel"] = Color3.fromRGB(120, 255, 255), ["Crown Jewel Security"] = Color3.fromRGB(255, 120, 120), ["Crown Jewel Vault"] = Color3.fromRGB(255, 200, 80), ["Mansion"] = Color3.fromRGB(150, 255, 60)}
  local function _o4207(_o4208, _o4209, _o4210)
    for _o4211, _o4212 in ipairs(_o4208) do
      if _o4212.GoTo and _o4212.GoTo >= _o4209 then
        _o4212.GoTo = math.max(_o4212.GoTo + _o4210, 1)
      end
    end
  end
  local function _o4213()
    local _o4214 = {"None"}
    for _o4215, _o4216 in ipairs(JailbreakLibrary:GetRouteData().Shared or {}) do
      table.insert(_o4214, _o4216.Name)
    end
    return _o4214
  end
  local function _o4217()
    local _o4218, _o4219 = table.clone(_o4200), JailbreakLibrary:GetRouteData()
    for _o4220 in pairs(_o4219.Endpoints or {}) do
      if not table.find(_o4218, _o4220) then
        table.insert(_o4218, _o4220)
      end
    end
    for _o4221, _o4222 in ipairs(_o4219.Shared or {}) do
      if not table.find(_o4218, _o4222.Last) then
        table.insert(_o4218, _o4222.Last)
      end
    end
    return _o4218
  end
  Sections[_o4196]:Toggle({Name = "Enable Route Editor", KeybindEnabled = true, Default = false, Hidden = _o4198, Callback = function(_o4223)
    if not _o4223 then
      Utility:KillMaidInstance("RouteEditorRender")
      Utility:KillMaidInstance("RouteEditorInput")
      Utility:KillMaidInstance("RouteEditorFolder")
      Utility:KillMaidInstance("RouteEditorGui")
      Utility:KillMaidInstance("RouteEditorMenu")
      if _o4205.StopTest then
        _o4205.StopTest()
      end
      JailbreakLibrary:SetSeatingEnabled(Utility:GetHumanoid(), true)
      Utility:HoldFeature("Enable_No_Lasers", false)
      Utility:HoldFeature("Enable_Noclip", false)
      table.clear(_o4205)
      return
    end
    local _o4224, _o4225, _o4226, _o4227, _o4228, _o4229, _o4230, _o4231, _o4232, _o4233, _o4234, _o4235, _o4236, _o4237, _o4238, _o4239, _o4240, _o4241, _o4242, _o4243, _o4244, _o4245, _o4246, _o4247, _o4248 = JailbreakLibrary:GetRouteData(), Instance.new("Folder"), Instance.new("ScreenGui"), Instance.new("TextLabel"), Instance.new("Handles"), Instance.new("BillboardGui"), Instance.new("UIListLayout"), Vector3.new(0, 3, 0), {}, {}, {}, {}, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, {}, JailbreakLibrary.RouteRevision, 0
    _o4224.Shared = _o4224.Shared or {}
    _o4224.Endpoints = _o4224.Endpoints or {}
    _o4224.Robberies = _o4224.Robberies or {}
    _o4225.Name = "NonomyRouteEditor"
    _o4225.Parent = Services.Workspace
    _o4226.Name = "NonomyRouteEditor"
    _o4226.IgnoreGuiInset = true
    _o4226.Parent = gethui()
    _o4227.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
    _o4227.BackgroundTransparency = 0.14999999999999999
    _o4227.BorderSizePixel = 0
    _o4227.AutomaticSize = Enum.AutomaticSize.X
    _o4227.Size = UDim2.fromOffset(0, 24)
    _o4227.Font = Enum.Font.GothamBold
    _o4227.TextSize = 14
    _o4227.RichText = true
    _o4227.TextXAlignment = Enum.TextXAlignment.Left
    _o4227.LineHeight = 1.1000000000000001
    _o4227.Visible = false
    _o4227.Parent = _o4226
    _o4228.Style = Enum.HandlesStyle.Movement
    _o4228.Color3 = Color3.fromRGB(255, 255, 255)
    _o4228.Parent = _o4226
    _o4229.Name = "NonomyRouteEditorMenu"
    _o4229.Size = UDim2.fromOffset(1130, 30)
    _o4229.SizeOffset = Vector2.new(0, -1.6000000000000001)
    _o4229.AlwaysOnTop = true
    _o4229.Active = true
    _o4229.Enabled = false
    _o4229.Parent = gethui()
    _o4230.FillDirection = Enum.FillDirection.Horizontal
    _o4230.HorizontalAlignment = Enum.HorizontalAlignment.Center
    _o4230.Padding = UDim.new(0, 4)
    _o4230.Parent = _o4229
    Maid.RouteEditorFolder = _o4225
    Maid.RouteEditorGui = _o4226
    Maid.RouteEditorMenu = _o4229
    local function _o4249(_o4250, _o4251)
      local _o4252, _o4253, _o4254 = Instance.new("TextButton"), Instance.new("UICorner"), Instance.new("UIPadding")
      _o4252.Size = UDim2.fromOffset(0, 30)
      _o4252.AutomaticSize = Enum.AutomaticSize.X
      _o4252.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
      _o4252.BackgroundTransparency = 0.10000000000000001
      _o4252.AutoButtonColor = true
      _o4252.Font = Enum.Font.GothamBold
      _o4252.TextSize = 13
      _o4252.TextColor3 = Color3.fromRGB(255, 255, 255)
      _o4252.Text = _o4250
      _o4252.Parent = _o4229
      _o4253.CornerRadius = UDim.new(0, 6)
      _o4253.Parent = _o4252
      _o4254.PaddingLeft = UDim.new(0, 12)
      _o4254.PaddingRight = UDim.new(0, 12)
      _o4254.Parent = _o4252
      _o4252.Activated:Connect(function()
        if _o4205[_o4251] then
          _o4205[_o4251]()
        end
      end)
    end
    _o4249("Add Before", "AddBefore")
    _o4249("Add After", "AddDot")
    _o4249("Delete", "DeleteDot")
    _o4249("Test Going Up", "TestUp")
    _o4249("Test Going Down", "TestDown")
    _o4249("Wait For Door", "ToggleDoor")
    _o4249("Rob Here", "ToggleRob")
    _o4249("Go To Dot", "PickGoTo")
    _o4249("Ride Elevator", "CycleElevator")
    _o4249("Call Elevator", "ToggleCallElevator")
    local _o4255, _o4256 = Instance.new("TextBox"), Instance.new("UICorner")
    _o4255.Size = UDim2.fromOffset(84, 30)
    _o4255.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
    _o4255.BackgroundTransparency = 0.10000000000000001
    _o4255.Font = Enum.Font.GothamBold
    _o4255.TextSize = 13
    _o4255.TextColor3 = Color3.fromRGB(255, 255, 255)
    _o4255.PlaceholderText = "Wait (s)"
    _o4255.PlaceholderColor3 = Color3.fromRGB(150, 150, 160)
    _o4255.ClearTextOnFocus = false
    _o4255.Text = ""
    _o4255.Parent = _o4229
    _o4256.CornerRadius = UDim.new(0, 6)
    _o4256.Parent = _o4255
    _o4255.FocusLost:Connect(function()
      if _o4205.SetWait then
        _o4205.SetWait(tonumber(_o4255.Text))
      end
    end)
    local _o4257 = _o4255:Clone()
    _o4257.Size = UDim2.fromOffset(260, 30)
    _o4257.PlaceholderText = "Note"
    _o4257.Text = ""
    _o4257.Parent = _o4229
    _o4257.FocusLost:Connect(function()
      if _o4205.SetNote then
        _o4205.SetNote(_o4257.Text)
      end
    end)
    local function _o4258(_o4259)
      return Vector3.new(_o4259[1], _o4259[2], _o4259[3])
    end
    local function _o4260(_o4261)
      for _o4262, _o4263 in ipairs(_o4224.Shared) do
        if _o4263.Name == _o4261 then
          return _o4263
        end
      end
      return nil
    end
    local function _o4264(_o4265, _o4266)
      for _o4267, _o4268 in ipairs(_o4224.Edges) do
        if _o4268.Shared == _o4265.Name and _o4268.To == _o4266 then
          return _o4267
        end
      end
      return nil
    end
    local function _o4269(_o4270)
      local _o4271 = 0
      for _o4272, _o4273 in ipairs(_o4224.Edges) do
        if _o4273.Shared == _o4270 then
          _o4271 = _o4271 + 1
        end
      end
      return _o4271
    end
    local function _o4274(_o4275)
      if string.sub(_o4275, 1, 1) == "P" then
        local _o4276 = string.sub(_o4275, 2)
        local _o4277 = _o4224.Endpoints[_o4276]
        return _o4277 and {Key = _o4275, Points = {_o4277}, Endpoint = _o4276, Thickness = 0, Color = Color3.fromRGB(255, 70, 200), Label = _o4276 .. " destination"}
      end
      if string.sub(_o4275, 1, 1) == "R" then
        local _o4278 = string.sub(_o4275, 2)
        local _o4279, _o4280 = _o4224.Robberies[_o4278], _o4206[_o4278] or Color3.fromRGB(255, 255, 255)
        return _o4279 and {Key = _o4275, Points = _o4279, Robbery = _o4278, Thickness = 0.34999999999999998, Color = _o4280, Label = _o4278 .. " robbery path"}
      end
      local _o4281 = tonumber(string.sub(_o4275, 2))
      if string.sub(_o4275, 1, 1) == "S" then
        local _o4282 = _o4224.Shared[_o4281]
        return _o4282 and {Key = _o4275, Points = _o4282.Points, Shared = _o4282, Thickness = 0.90000000000000002, Color = Color3.fromHSV((_o4281 * 0.61799999999999999 + 0.33000000000000002) % 1, 0.29999999999999999, 1), Label = "Shared: " .. _o4282.Name}
      end
      local _o4283 = _o4224.Edges[_o4281]
      local _o4284 = _o4283 and _o4283.Shared and _o4260(_o4283.Shared)
      return _o4283 and {Key = _o4275, Points = _o4283.Points, Edge = _o4283, Base = _o4284, Thickness = 0.5, Color = Color3.fromHSV(_o4281 * 0.61799999999999999 % 1, 0.80000000000000004, 1), Label = _o4283.From .. " > " .. _o4283.To .. (_o4284 and "  (after " .. _o4284.Name .. ")" or "")}
    end
    local function _o4285(_o4286)
      local _o4287 = NonomyLibrary:ReturnFeatures()["Show_Paths"]
      return not _o4287 or _o4287:IsSelected(_o4204[_o4286])
    end
    local function _o4288()
      return tostring(_o4285("P")) .. tostring(_o4285("S")) .. tostring(_o4285("E")) .. tostring(_o4285("R"))
    end
    local function _o4289()
      local _o4290 = {}
      if _o4285("P") then
        for _o4291 in pairs(_o4224.Endpoints) do
          table.insert(_o4290, _o4274("P" .. _o4291))
        end
      end
      if _o4285("S") then
        for _o4292 in ipairs(_o4224.Shared) do
          table.insert(_o4290, _o4274("S" .. _o4292))
        end
      end
      if _o4285("E") then
        for _o4293 in ipairs(_o4224.Edges) do
          table.insert(_o4290, _o4274("E" .. _o4293))
        end
      end
      if _o4285("R") then
        for _o4294, _o4295 in pairs(_o4224.Robberies) do
          if #_o4295 > 0 then
            table.insert(_o4290, _o4274("R" .. _o4294))
          end
        end
      end
      return _o4290
    end
    local function _o4296(_o4297)
      local _o4298 = _o4297.Robbery and JailbreakLibrary:GetParentPath(_o4297.Robbery)
      if _o4298 then
        return _o4224.Robberies[_o4298][#_o4224.Robberies[_o4298]]
      end
      local _o4299 = _o4297.Edge and _o4297.Edge.From or _o4297.Shared and _o4297.Shared.Host or _o4297.Robbery and not JailbreakLibrary.RobberyLeaves[_o4297.Robbery] and JailbreakLibrary:GetRobberyBase(_o4297.Robbery)
      return _o4299 and _o4224.Endpoints[_o4299] or nil
    end
    local function _o4300(_o4301)
      local _o4302 = _o4301.Robbery and _o4301.Points.Leave and _o4224.Robberies[JailbreakLibrary:GetLeaveName(_o4301.Points.Leave)]
      return _o4301.Edge and _o4224.Endpoints[_o4301.Edge.To] or _o4302 and _o4302[1]
    end
    local function _o4303(_o4304)
      local _o4305 = {_o4296(_o4304)}
      if _o4304.Base then
        table.move(_o4304.Base.Points, 1, #_o4304.Base.Points, #_o4305 + 1, _o4305)
      end
      local _o4306 = #_o4305
      table.move(_o4304.Points, 1, #_o4304.Points, _o4306 + 1, _o4305)
      _o4305[#_o4305 + 1] = _o4300(_o4304)
      return _o4305, _o4306
    end
    local function _o4307(_o4308)
      return _o4308.Base and _o4308.Base.Points[#_o4308.Base.Points] or _o4296(_o4308)
    end
    local function _o4309(_o4310)
      local _o4311 = _o4310.Points
      return _o4311[#_o4311] and _o4311[#_o4311].GoTo and _o4311[1] or _o4311[#_o4311] or _o4307(_o4310)
    end
    local function _o4312(_o4313, _o4314, _o4315, _o4316)
      local _o4317 = UniversalLibrary.BuildTracerPart(_o4313, _o4314, _o4316, _o4315, "Neon", 0.20000000000000001)
      if _o4317 then
        _o4317.Parent = _o4225
      end
      return _o4317
    end
    local function _o4318()
      _o4245 = _o4288()
      _o4225:ClearAllChildren()
      table.clear(_o4233)
      table.clear(_o4234)
      table.clear(_o4235)
      for _o4319, _o4320 in ipairs(_o4289()) do
        local _o4321, _o4322, _o4323 = _o4320.Key, _o4320.Color, _o4320.Points
        _o4234[_o4321], _o4235[_o4321] = {}, {}
        for _o4324, _o4325 in ipairs(_o4323) do
          local _o4326, _o4327, _o4328, _o4329 = _o4258(_o4325) + _o4231, _o4237 and _o4237.Key == _o4321 and _o4237.Dot == _o4324, _o4323[_o4324 - 1] or _o4324 == 1 and _o4307(_o4320), _o4323[_o4324 + 1]
          local _o4330, _o4331 = (_o4329 and _o4258(_o4329) - _o4258(_o4325) or _o4328 and _o4258(_o4325) - _o4258(_o4328) or Vector3.zAxis) * Vector3.new(1, 0, 1), Instance.new("Part")
          _o4331.Shape = _o4320.Endpoint and Enum.PartType.Block or Enum.PartType.Ball
          _o4331.Anchored, _o4331.CanCollide, _o4331.CanQuery, _o4331.CanTouch, _o4331.CastShadow = true, false, false, false, false
          _o4331.Material = Enum.Material.Neon
          _o4331.Color = _o4327 and Color3.fromRGB(255, 255, 255) or _o4322
          _o4331.Size = Vector3.one * (_o4320.Endpoint and 3.5 or _o4327 and 3.5 or 2.5)
          _o4331.CFrame = _o4243 and _o4330.Magnitude > 0.01 and CFrame.lookAt(_o4326, _o4326 + _o4330) or CFrame.new(_o4326)
          _o4331.Parent = _o4225
          if _o4320.Endpoint then
            local _o4332, _o4333 = Instance.new("BillboardGui"), Instance.new("TextLabel")
            _o4332.Size = UDim2.fromOffset(160, 20)
            _o4332.StudsOffset = Vector3.new(0, 3.5, 0)
            _o4332.AlwaysOnTop = true
            _o4333.Size = UDim2.fromScale(1, 1)
            _o4333.BackgroundTransparency = 1
            _o4333.Font = Enum.Font.GothamBold
            _o4333.TextSize = 14
            _o4333.TextColor3 = Color3.fromRGB(255, 255, 255)
            _o4333.TextStrokeTransparency = 0.29999999999999999
            _o4333.Text = _o4320.Endpoint
            _o4333.Parent = _o4332
            _o4332.Parent = _o4331
          end
          local _o4334 = _o4320.Robbery and JailbreakLibrary.RobberyLeaves[_o4320.Robbery] and (_o4324 == 1 and _o4320.Robbery or _o4324 == #_o4323 and (_o4323.Leave and "to " .. _o4323.Leave or "Exit")) or _o4320.Robbery and (_o4324 == 1 and (_o4323.Return and "Entry, Exit" or "Entry") .. (_o4323.Noclip ~= false and ", noclip" or "") or _o4324 == #_o4323 and (_o4323.Leave and "to " .. _o4323.Leave or _o4323.Return and "Return" or "Exit"))
          if _o4325.Wait or _o4325.Door or _o4325.Note or _o4325.Rob or _o4325.Window or _o4325.GoTo or _o4325.Elevator or _o4325.CallElevator or _o4334 then
            local _o4335, _o4336 = Instance.new("BillboardGui"), Instance.new("TextLabel")
            _o4335.Size = UDim2.fromOffset(_o4325.Note and 320 or 120, 18)
            _o4335.StudsOffset = Vector3.new(0, 2.5, 0)
            _o4335.AlwaysOnTop = true
            _o4336.Size = UDim2.fromScale(1, 1)
            _o4336.BackgroundTransparency = 1
            _o4336.Font = Enum.Font.GothamBold
            _o4336.TextSize = 13
            _o4336.TextColor3 = _o4322
            _o4336.TextStrokeTransparency = 0.29999999999999999
            local _o4337 = {_o4334 or nil}
            if _o4325.Rob then
              table.insert(_o4337, "rob")
            end
            if _o4325.Window then
              table.insert(_o4337, "window")
            end
            if _o4325.GoTo then
              table.insert(_o4337, "go to dot " .. _o4325.GoTo .. ", then backwards")
            end
            if _o4325.Elevator then
              table.insert(_o4337, "elevator to " .. _o4325.Elevator)
            end
            if _o4325.CallElevator then
              table.insert(_o4337, "call elevator")
            end
            if _o4325.Wait then
              table.insert(_o4337, _o4325.Wait .. "s")
            end
            if _o4325.Door then
              table.insert(_o4337, "door")
            end
            if _o4325.Note then
              table.insert(_o4337, _o4325.Note)
            end
            _o4336.Text = table.concat(_o4337, ", ")
            _o4336.Parent = _o4335
            _o4335.Parent = _o4331
          end
          _o4234[_o4321][_o4324] = _o4331
          table.insert(_o4233, {Kind = "Dot", Key = _o4321, Dot = _o4324, Position = _o4326, Size = _o4331.Size.X})
          if _o4328 then
            local _o4338 = _o4258(_o4328) + _o4231
            _o4235[_o4321][_o4324] = _o4312(_o4338, _o4326, _o4322, _o4320.Thickness)
            table.insert(_o4233, {Kind = "Line", Key = _o4321, Dot = _o4324 - 1, From = _o4338, To = _o4326})
          end
        end
        local _o4339, _o4340 = _o4300(_o4320), _o4309(_o4320)
        if _o4339 and _o4340 then
          local _o4341, _o4342 = _o4258(_o4340) + _o4231, _o4258(_o4339) + _o4231
          _o4235[_o4321][#_o4323 + 1] = _o4312(_o4341, _o4342, _o4322, _o4320.Thickness)
          table.insert(_o4233, {Kind = "Line", Key = _o4321, Dot = table.find(_o4323, _o4340) or #_o4323, From = _o4341, To = _o4342, Finish = true})
        end
      end
      local _o4343 = _o4237 and _o4237.Dot == 0 and _o4274(_o4237.Key)
      local _o4344 = _o4343 and _o4343.Base and table.find(_o4224.Shared, _o4343.Base)
      local _o4345 = _o4344 and _o4234["S" .. _o4344] or _o4343 and _o4343.Edge and _o4234["P" .. _o4343.Edge.From]
      _o4228.Adornee = _o4237 and _o4234[_o4237.Key] and _o4234[_o4237.Key][_o4237.Dot] or nil
      _o4229.Adornee = _o4228.Adornee or _o4345 and _o4345[#_o4345]
      _o4229.Enabled = _o4229.Adornee ~= nil
      local _o4346 = _o4228.Adornee and _o4274(_o4237.Key)
      local _o4347 = _o4346 and _o4346.Points[_o4237.Dot]
      _o4255.Text = _o4347 and _o4347.Wait and tostring(_o4347.Wait) or ""
      _o4257.Text = _o4347 and _o4347.Note or ""
    end
    local function _o4348(_o4349)
      local _o4350 = {}
      for _o4351, _o4352 in ipairs(_o4349) do
        _o4350[_o4351] = table.clone(_o4352)
      end
      return _o4350
    end
    local function _o4353()
      local _o4354, _o4355, _o4356, _o4357 = {}, {}, {}, {}
      for _o4358, _o4359 in pairs(_o4224.Endpoints) do
        _o4356[_o4358] = table.clone(_o4359)
      end
      for _o4360, _o4361 in pairs(_o4224.Robberies) do
        _o4357[_o4360] = _o4348(_o4361)
        _o4357[_o4360].Return = _o4361.Return
        _o4357[_o4360].Noclip = _o4361.Noclip
        _o4357[_o4360].Leave = _o4361.Leave
      end
      for _o4362, _o4363 in ipairs(_o4224.Shared) do
        table.insert(_o4354, {Name = _o4363.Name, Host = _o4363.Host, Last = _o4363.Last, Points = _o4348(_o4363.Points)})
      end
      for _o4364, _o4365 in ipairs(_o4224.Edges) do
        table.insert(_o4355, {From = _o4365.From, To = _o4365.To, Shared = _o4365.Shared, Points = _o4348(_o4365.Points)})
      end
      table.insert(_o4232, {Shared = _o4354, Edges = _o4355, Endpoints = _o4356, Robberies = _o4357})
      if #_o4232 > 100 then
        table.remove(_o4232, 1)
      end
    end
    local function _o4366(_o4367)
      local _o4368 = NonomyLibrary:ReturnFeatures()["Shared_Position"]
      _o4368:ReplaceOptions(_o4213())
      _o4368:UpdateSelection(_o4367 or "None")
    end
    local function _o4369()
      for _o4370, _o4371 in ipairs({"Route_Start", "Route_End"}) do
        local _o4372 = NonomyLibrary:ReturnFeatures()[_o4371]
        local _o4373 = _o4372:GetSelected()
        _o4372:ReplaceOptions(_o4217())
        _o4372:UpdateSelection(_o4373)
      end
    end
    local function _o4374()
      local _o4375 = NonomyLibrary:ReturnFeatures()["Shared_Position"]:GetSelected()
      return _o4375 ~= "None" and _o4260(_o4375) or nil
    end
    local function _o4376()
      _o4318()
      JailbreakLibrary:RefreshRoutes()
      _o4247 = JailbreakLibrary.RouteRevision
      if isfile(_o4199) then
        writefile(_o4199, JailbreakLibrary:SerializeRoutes())
      end
    end
    local function _o4377()
      local _o4378 = _o4237 and _o4274(_o4237.Key)
      if not _o4378 then
        Utility:Notify(false, "Select a route dot first.")
      end
      return _o4378
    end
    local function _o4379()
      local _o4380 = JailbreakLibrary:GetRoot(Utility:GetCharacter())
      if not _o4380 then
        return nil
      end
      local _o4381 = Services.Workspace:Raycast(_o4380.Position, Vector3.new(0, -50, 0), JailbreakLibrary:CreateTravelParams({JailbreakLibrary:GetLocalVehicle()}))
      return _o4381 and _o4381.Position or _o4380.Position, _o4380
    end
    _o4228.MouseEnter:Connect(function()
      _o4242 = true
    end)
    _o4228.MouseLeave:Connect(function()
      _o4242 = false
    end)
    _o4228.MouseButton1Down:Connect(function()
      local _o4382 = _o4237 and _o4274(_o4237.Key)
      local _o4383 = _o4382 and _o4382.Points[_o4237.Dot]
      if _o4383 then
        _o4353()
        _o4241 = true
        _o4239 = _o4258(_o4383)
        _o4240 = _o4234[_o4237.Key][_o4237.Dot].CFrame.Rotation
      end
    end)
    _o4228.MouseDrag:Connect(function(_o4384, _o4385)
      local _o4386 = _o4241 and _o4274(_o4237.Key)
      if not _o4386 then
        return
      end
      local _o4387, _o4388 = _o4239 + _o4240:VectorToWorldSpace(Vector3.FromNormalId(_o4384)) * _o4385, _o4386.Points[_o4237.Dot]
      _o4388[1], _o4388[2], _o4388[3] = _o4387.X, _o4387.Y, _o4387.Z
      _o4234[_o4237.Key][_o4237.Dot].Position = _o4387 + _o4231
      for _o4389, _o4390 in ipairs({_o4237.Dot, _o4237.Dot + 1, #_o4386.Points + 1}) do
        local _o4391, _o4392, _o4393 = _o4235[_o4237.Key][_o4390], _o4390 == #_o4386.Points + 1 and _o4309(_o4386) or _o4386.Points[_o4390 - 1] or _o4390 == 1 and _o4307(_o4386), _o4386.Points[_o4390] or _o4390 == #_o4386.Points + 1 and _o4300(_o4386)
        if _o4391 then
          _o4391:Destroy()
        end
        if _o4392 and _o4393 then
          _o4235[_o4237.Key][_o4390] = _o4312(_o4258(_o4392) + _o4231, _o4258(_o4393) + _o4231, _o4386.Color, _o4386.Thickness)
        end
      end
    end)
    _o4228.MouseButton1Up:Connect(function()
      if _o4241 then
        _o4241 = false
        _o4376()
      end
    end)
    local function _o4394(_o4395)
      local _o4396 = _o4377()
      if not _o4396 or not _o4395 and _o4237.Dot == 0 then
        return
      end
      if _o4396.Endpoint then
        Utility:Notify("Route Editor", "A destination is a single spot. Press F to start a route from it.")
        return
      end
      local _o4397, _o4398 = _o4303(_o4396)
      local _o4399 = _o4398 + _o4237.Dot
      local _o4400, _o4401, _o4402 = _o4258(_o4397[_o4399]), _o4397[_o4399 + (_o4395 and 1 or -1)], _o4397[_o4399 + (_o4395 and -1 or 1)]
      local _o4403, _o4404 = _o4401 and _o4400:Lerp(_o4258(_o4401), 0.5) or _o4402 and _o4400 + (_o4400 - _o4258(_o4402)).Unit * 20 or _o4400 + Vector3.new(20, 0, 0), _o4395 and _o4237.Dot + 1 or _o4237.Dot
      _o4353()
      _o4207(_o4396.Points, _o4404, 1)
      table.insert(_o4396.Points, _o4404, {_o4403.X, _o4403.Y, _o4403.Z})
      _o4237.Dot = _o4404
      _o4376()
    end
    _o4205.AddDot = function()
      _o4394(true)
    end
    _o4205.AddBefore = function()
      _o4394(false)
    end
    _o4205.DeleteDot = function()
      local _o4405 = _o4377()
      if not _o4405 or not _o4405.Points[_o4237.Dot] then
        return
      end
      if _o4405.Endpoint then
        _o4353()
        _o4224.Endpoints[_o4405.Endpoint] = nil
        _o4237 = nil
        _o4376()
        Utility:Notify("Route Editor", "Removed the " .. _o4405.Endpoint .. " destination.")
        return
      end
      local _o4406 = _o4405.Base and 0 or _o4307(_o4405) and 1 or 2
      if _o4405.Shared and #_o4405.Points <= _o4406 and _o4269(_o4405.Shared.Name) > 0 then
        Utility:Notify("Route Editor", _o4405.Shared.Name .. " is used by " .. _o4269(_o4405.Shared.Name) .. " routes, so it can't lose its last dot.")
        return
      end
      _o4353()
      table.remove(_o4405.Points, _o4237.Dot)
      _o4207(_o4405.Points, _o4237.Dot, -1)
      if _o4405.Robbery then
        _o4237 = #_o4405.Points > 0 and {Key = _o4405.Key, Dot = math.max(_o4237.Dot - 1, 1)} or nil
      elseif #_o4405.Points < _o4406 then
        table.remove(_o4405.Shared and _o4224.Shared or _o4224.Edges, tonumber(string.sub(_o4237.Key, 2)))
        _o4237 = nil
        if _o4405.Shared then
          _o4366()
        end
      else
        _o4237.Dot = math.min(_o4237.Dot, #_o4405.Points)
      end
      _o4376()
    end
    _o4205.Drop = function()
      local _o4407 = _o4379()
      if not _o4407 then
        return
      end
      local _o4408 = _o4237 and _o4274(_o4237.Key)
      local _o4409 = _o4408 and _o4408.Endpoint
      _o4353()
      if _o4408 and not _o4409 then
        _o4207(_o4408.Points, _o4237.Dot + 1, 1)
        table.insert(_o4408.Points, _o4237.Dot + 1, {_o4407.X, _o4407.Y, _o4407.Z})
        _o4237.Dot = _o4237.Dot + 1
      else
        local _o4410, _o4411 = NonomyLibrary:ReturnFeatures(), not _o4409 and _o4374()
        local _o4412, _o4413 = _o4409 or _o4411 and _o4411.Host or _o4410["Route_Start"]:GetSelected(), _o4410["Route_End"]:GetSelected()
        local _o4414, _o4415 = _o4411 and _o4264(_o4411, _o4413), not _o4411 and _o4224.Endpoints[_o4412]
        if _o4414 then
          table.insert(_o4224.Edges[_o4414].Points, {_o4407.X, _o4407.Y, _o4407.Z})
          _o4237 = {Key = "E" .. _o4414, Dot = #_o4224.Edges[_o4414].Points}
          Utility:Notify("Route Editor", "Continuing " .. _o4412 .. " > " .. _o4413 .. " after " .. _o4411.Name .. ". Press F to add the next dot.")
        else
          local _o4416 = {{_o4407.X, _o4407.Y, _o4407.Z}}
          table.insert(_o4224.Edges, {From = _o4412, To = _o4413, Shared = _o4411 and _o4411.Name or nil, Points = _o4416})
          _o4237 = {Key = "E" .. #_o4224.Edges, Dot = #_o4416}
          Utility:Notify("Route Editor", "Started " .. _o4412 .. " > " .. _o4413 .. (_o4411 and " after " .. _o4411.Name or _o4415 and " from the " .. _o4412 .. " destination" or "") .. ". Press F to add the next dot.")
        end
      end
      _o4376()
    end
    _o4205.SetWait = function(_o4417)
      local _o4418 = _o4237 and _o4274(_o4237.Key)
      local _o4419, _o4420 = _o4418 and not _o4418.Endpoint and _o4418.Points[_o4237.Dot], _o4417 and _o4417 > 0 and _o4417 or nil
      if not _o4419 or _o4419.Wait == _o4420 then
        return
      end
      _o4353()
      _o4419.Wait = _o4420
      _o4376()
    end
    _o4205.SetNote = function(_o4421)
      local _o4422 = _o4237 and _o4274(_o4237.Key)
      local _o4423, _o4424 = _o4422 and not _o4422.Endpoint and _o4422.Points[_o4237.Dot], _o4421 and _o4421:match("^%s*(.-)%s*$") or ""
      _o4424 = _o4424 ~= "" and _o4424 or nil
      if not _o4423 or _o4423.Note == _o4424 then
        return
      end
      _o4353()
      _o4423.Note = _o4424
      _o4376()
    end
    _o4205.ToggleDoor = function()
      local _o4425 = _o4237 and _o4274(_o4237.Key)
      local _o4426 = _o4425 and not _o4425.Endpoint and _o4425.Points[_o4237.Dot]
      if not _o4426 then
        return
      end
      _o4353()
      _o4426.Door = not _o4426.Door or nil
      _o4376()
      Utility:Notify("Route Editor", _o4426.Door and "The car stops here until the door to the next dot is open." or "The car no longer waits for a door here.")
    end
    _o4205.ToggleRob = function()
      local _o4427 = _o4237 and _o4274(_o4237.Key)
      local _o4428 = _o4427 and _o4427.Robbery and _o4427.Points[_o4237.Dot]
      if not _o4428 then
        Utility:Notify("Route Editor", "Rob Here only works on a robbery path dot.")
        return
      end
      _o4353()
      _o4428.Rob = not _o4428.Rob or nil
      _o4376()
      Utility:Notify("Route Editor", _o4428.Rob and "The robbery happens at this dot, then it walks on to the next one." or "No longer robbing at this dot.")
    end
    _o4205.ToggleCallElevator = function()
      local _o4429 = _o4237 and _o4274(_o4237.Key)
      local _o4430 = _o4429 and _o4429.Robbery and _o4429.Points[_o4237.Dot]
      if not _o4430 then
        Utility:Notify("Route Editor", "Call Elevator only works on a robbery path dot.")
        return
      end
      _o4353()
      _o4430.CallElevator = not _o4430.CallElevator or nil
      _o4376()
      Utility:Notify("Route Editor", _o4430.CallElevator and "When the next dot rides the elevator, it presses the nearest call button here and waits until the car is here with its doors open." or "No longer calls the elevator here.")
    end
    _o4205.CycleElevator = function()
      local _o4431 = _o4237 and _o4274(_o4237.Key)
      local _o4432, _o4433 = _o4431 and _o4431.Robbery and _o4431.Points[_o4237.Dot], {"Vaults", "Ground", "Security", "The Roof"}
      if not _o4432 then
        Utility:Notify("Route Editor", "Ride Elevator only works on a robbery path dot.")
        return
      end
      _o4353()
      _o4432.Elevator = _o4433[(table.find(_o4433, _o4432.Elevator) or 0) + 1]
      _o4376()
      Utility:Notify("Route Editor", _o4432.Elevator and "At this dot it presses " .. string.upper(_o4432.Elevator) .. " in the casino elevator and waits for the doors to close and open again." or "No longer rides the elevator here.")
    end
    _o4205.PickGoTo = function()
      local _o4434 = _o4237 and _o4274(_o4237.Key)
      local _o4435 = _o4434 and _o4434.Robbery and _o4434.Points[_o4237.Dot]
      if not _o4435 then
        Utility:Notify("Route Editor", "Go To Dot only works on a robbery path dot.")
        return
      end
      if _o4435.GoTo then
        _o4353()
        _o4435.GoTo = nil
        _o4236 = nil
        _o4376()
        Utility:Notify("Route Editor", "Dot " .. _o4237.Dot .. " no longer jumps to another dot.")
        return
      end
      _o4236 = {Key = _o4237.Key, Dot = _o4237.Dot}
      Utility:Notify("Route Editor", "Click the dot on this path to go to after dot " .. _o4237.Dot .. ". It walks backwards from there.")
    end
    local function _o4436()
      local _o4437 = NonomyLibrary:ReturnFeatures()
      return _o4437["Travel_Speed"]:GetValue(), _o4437["Walk_Speed"]:GetValue()
    end
    local function _o4438(_o4439)
      local _o4440, _o4441 = JailbreakLibrary.ThrottledSpeed, JailbreakLibrary.RouteResets or 0
      return (_o4440 and " Set " .. _o4439 .. ", the server pulled it down to " .. math.floor(_o4440) .. "." or " Held " .. _o4439 .. " with no pullbacks.") .. (_o4441 > 0 and " Went back to a checkpoint " .. _o4441 .. " time" .. (_o4441 == 1 and "" or "s") .. "." or "")
    end
    _o4205.StopTest = function()
      if _o4244 then
        _o4244 = nil
        Utility:Notify("Route Editor", "Stopped the test.")
      end
    end
    local function _o4442(_o4443)
      if _o4244 then
        _o4205.StopTest()
        return
      end
      local _o4444 = {}
      _o4244 = _o4444
      JailbreakLibrary.ThrottledSpeed = nil
      JailbreakLibrary.RouteResets = 0
      JailbreakLibrary.RouteTesting = true
      Utility:HoldFeature("Enable_No_Ragdoll", true)
      Utility:HoldFeature("Enable_Fall_Damage_Change", true)
      task.spawn(function()
        local _o4445, _o4446 = pcall(_o4443, function()
          return _o4244 == _o4444
        end)
        if _o4244 == _o4444 or not _o4244 then
          JailbreakLibrary.RouteTesting = nil
          Utility:HoldFeature("Enable_No_Ragdoll", false)
          Utility:HoldFeature("Enable_Fall_Damage_Change", false)
        end
        if _o4244 == _o4444 then
          _o4244 = nil
          Utility:Notify("Route Editor", _o4445 and _o4446 or "The test stopped with an error: " .. tostring(_o4446))
        end
      end)
    end
    local function _o4447(_o4448, _o4449, _o4450)
      local _o4451 = JailbreakLibrary:GetRoot(Utility:GetCharacter())
      if not _o4451 or not JailbreakLibrary:LeaveVehicle() then
        return false, "Could not get out of the vehicle."
      end
      if (_o4451.Position - _o4448[1]).Magnitude > 15 and not JailbreakLibrary:WalkTo(_o4448[1], _o4449, _o4450) then
        return false, "Could not walk to the first dot."
      end
      return JailbreakLibrary:FollowWaypoints(_o4448, _o4449, _o4450, Utility:GetHumanoid())
    end
    local function _o4452(_o4453)
      if _o4244 then
        _o4205.StopTest()
        return
      end
      local _o4454, _o4455, _o4456 = _o4237 and _o4274(_o4237.Key), nil, nil
      if _o4454 and _o4454.Endpoint then
        Utility:Notify("Route Editor", "A destination is a single spot. Select a dot on a route or robbery path.")
        return
      end
      if _o4454 then
        local _o4457, _o4458 = _o4303(_o4454)
        local _o4459, _o4460 = _o4458 + _o4237.Dot, _o4453 > 0 and #_o4457 or 1
        _o4455 = string.format("%s, dots %d to %d", _o4454.Label, _o4459, _o4460)
        _o4456 = {}
        for _o4461 = _o4459, _o4460, _o4453 do
          table.insert(_o4456, {Position = _o4258(_o4457[_o4461]), Scale = 1, Wait = _o4457[_o4461].Wait, Door = _o4457[_o4453 > 0 and _o4461 or _o4461 - 1] and _o4457[_o4453 > 0 and _o4461 or _o4461 - 1].Door})
        end
        if #_o4456 < 2 then
          Utility:Notify("Route Editor", "There are no dots " .. (_o4453 > 0 and "after" or "before") .. " this one.")
          return
        end
      else
        local _o4462 = NonomyLibrary:ReturnFeatures()
        local _o4463, _o4464 = _o4462["Route_Start"]:GetSelected(), _o4462["Route_End"]:GetSelected()
        if _o4453 < 0 then
          _o4463, _o4464 = _o4464, _o4463
        end
        local _o4465, _o4466 = JailbreakLibrary:GetHubPosition(_o4463), JailbreakLibrary:GetHubPosition(_o4464)
        _o4455 = _o4463 .. " > " .. _o4464
        _o4456 = _o4465 and _o4466 and JailbreakLibrary:FindRoutePath(_o4465, _o4466)
        if not _o4456 then
          Utility:Notify("Route Editor", "There is no route from " .. _o4463 .. " to " .. _o4464 .. " yet.")
          return
        end
        Utility:Notify("Route Editor", "Testing " .. _o4455 .. " (" .. #_o4456 .. " dots).")
      end
      _o4442(function(_o4467)
        local _o4468, _o4469 = _o4436()
        if _o4454 and _o4454.Robbery then
          local _o4470 = {}
          for _o4471, _o4472 in ipairs(_o4456) do
            _o4470[_o4471] = _o4472.Position + _o4231
          end
          if JailbreakLibrary.PillarPaths[_o4454.Robbery] then
            _o4470 = JailbreakLibrary:AvoidPillars(_o4470)
          end
          Utility:HoldFeature("Enable_No_Lasers", true)
          Utility:HoldFeature("Enable_Noclip", _o4454.Points.Noclip ~= false)
          local _o4473, _o4474 = _o4447(_o4470, _o4469, _o4467)
          Utility:HoldFeature("Enable_No_Lasers", false)
          Utility:HoldFeature("Enable_Noclip", false)
          return _o4474 or (_o4473 and "Finished " or "Blocked on ") .. _o4455 .. " at walk speed " .. _o4469 .. "."
        end
        local _o4475 = false
        if JailbreakLibrary:EnsureVehicle(_o4467, _o4469) then
          local _o4476 = JailbreakLibrary:GetLocalVehicle().PrimaryPart
          if ((_o4476.Position - _o4456[1].Position) * Vector3.new(1, 0, 1)).Magnitude <= 30 or JailbreakLibrary:DriveTo(_o4456[1].Position, _o4468, _o4467) then
            _o4475 = JailbreakLibrary:FollowRoute(_o4456, _o4468, _o4467)
          end
        end
        return (_o4475 and "Finished " or "Stopped ") .. _o4455 .. "." .. _o4438(_o4468)
      end)
    end
    _o4205.TestUp = function()
      _o4452(1)
    end
    _o4205.TestDown = function()
      _o4452(-1)
    end
    local function _o4477()
      return NonomyLibrary:ReturnFeatures()["Pathing_Robbery"]:GetSelected()
    end
    _o4205.RecordRobbery = function()
      local _o4478, _o4479 = _o4477(), _o4379()
      if not _o4479 or JailbreakLibrary:IsInVehicle() then
        Utility:Notify("Route Editor", "Get out of the vehicle and stand where the robbery dot should go.")
        return
      end
      local _o4480 = _o4237 and _o4274(_o4237.Key)
      _o4353()
      _o4224.Robberies[_o4478] = _o4224.Robberies[_o4478] or {}
      local _o4481 = _o4224.Robberies[_o4478]
      local _o4482 = _o4480 and _o4480.Robbery == _o4478 and _o4237.Dot + 1 or #_o4481 + 1
      _o4207(_o4481, _o4482, 1)
      table.insert(_o4481, _o4482, {_o4479.X, _o4479.Y, _o4479.Z})
      _o4237 = {Key = "R" .. _o4478, Dot = _o4482}
      _o4376()
      Utility:Notify("Route Editor", _o4478 .. ": " .. (_o4482 == 1 and "Entry" or _o4482 == #_o4481 and (_o4481.Return and "Return" or "Exit") or "dot " .. _o4482) .. " recorded (" .. #_o4481 .. " dots). Mark where to rob with Rob Here.")
    end
    _o4205.ToggleNoclip = function()
      local _o4483 = _o4477()
      local _o4484 = _o4224.Robberies[_o4483]
      if not _o4484 or #_o4484 == 0 then
        Utility:Notify("Route Editor", _o4483 .. " has no robbery path yet.")
        return
      end
      _o4353()
      if _o4484.Noclip ~= false then
        _o4484.Noclip = false
      else
        _o4484.Noclip = nil
      end
      _o4376()
      Utility:Notify("Route Editor", _o4483 .. (_o4484.Noclip ~= false and ": noclip stays on for the whole robbery." or ": noclip is off for this robbery."))
    end
    _o4205.ToggleReturn = function()
      local _o4485 = _o4477()
      local _o4486 = _o4224.Robberies[_o4485]
      if not _o4486 or #_o4486 == 0 then
        Utility:Notify("Route Editor", _o4485 .. " has no robbery path yet.")
        return
      end
      _o4353()
      _o4486.Return = not _o4486.Return or nil
      _o4376()
      Utility:Notify("Route Editor", _o4485 .. (_o4486.Return and ": walks back the same dots and leaves through the Entry." or ": walks on to the Exit, the last dot."))
    end
    _o4205.ClearRobbery = function()
      local _o4487 = _o4477()
      if not _o4224.Robberies[_o4487] or #_o4224.Robberies[_o4487] == 0 then
        Utility:Notify("Route Editor", _o4487 .. " has no robbery path to clear.")
        return
      end
      if os.clock() - _o4248 > 3 then
        _o4248 = os.clock()
        Utility:Notify("Route Editor", "Press Clear Robbery Path again within 3 seconds to delete the " .. _o4487 .. " path.")
        return
      end
      _o4248 = 0
      _o4353()
      _o4224.Robberies[_o4487] = nil
      if _o4237 and _o4237.Key == "R" .. _o4487 then
        _o4237 = nil
      end
      _o4376()
      Utility:Notify("Route Editor", "Cleared the " .. _o4487 .. " robbery path. Undo Edit brings it back.")
    end
    _o4205.TestRobbery = function()
      local _o4488 = _o4477()
      _o4442(function(_o4489)
        local _o4490, _o4491 = _o4436()
        local _o4492, _o4493 = JailbreakLibrary:GetRobberyBase(_o4488), JailbreakLibrary:GetRobberyPath(_o4488)
        local _o4494, _o4495, _o4496 = JailbreakLibrary:GetHubPosition(_o4492), JailbreakLibrary:GetRoot(Utility:GetCharacter()), ""
        if not _o4494 or not _o4495 then
          return _o4488 .. " has no destination yet. Set one with Final Destination."
        end
        if ((_o4494 - _o4495.Position) * Vector3.new(1, 0, 1)).Magnitude > 100 then
          local _o4497 = JailbreakLibrary:TravelTo(_o4494, _o4490, true, _o4489, _o4491)
          _o4496 = _o4438(_o4490)
          if not _o4497 then
            return "Could not reach the " .. _o4488 .. " destination." .. _o4496
          end
        end
        if not _o4493 then
          return "At the " .. _o4488 .. " destination. It has no robbery path yet, so get out and record the dots from here." .. _o4496
        end
        Utility:HoldFeature("Enable_No_Ragdoll", JailbreakLibrary:GetRobberyBase(_o4492) ~= "Tomb")
        local _o4498, _o4499 = JailbreakLibrary:GetRobberyAction(_o4492, _o4491, _o4489)
        local _o4500 = false
        local _o4506, _o4507 = JailbreakLibrary:WalkRobberyPath(_o4488, _o4491, _o4489, _o4498 and function(_o4501, _o4502, _o4503)
          _o4500 = true
          return _o4498(_o4501, _o4502, _o4503)
        end, _o4499, function(_o4504, _o4505)
            Utility:HoldFeature("Enable_No_Lasers", _o4504)
            Utility:HoldFeature("Enable_Noclip", _o4505)
          end)
        if not _o4506 then
          return _o4488 .. ": path blocked." .. _o4496
        end
        local _o4508, _o4509 = _o4489() and JailbreakLibrary:EnsureVehicle(_o4489, _o4491, 50), JailbreakLibrary.RobberyCashOut[_o4492]
        local _o4510 = _o4509 and _o4508 and JailbreakLibrary:TravelTo(JailbreakLibrary.CriminalBases[_o4509], _o4490, true, _o4489, _o4491)
        return _o4488 .. ": " .. (not _o4498 and "walked to the Exit" or not _o4500 and "walked to the Exit without a Rob Here dot" or _o4507 and "robbed and reached the Exit" or "reached the Exit, the robbery was closed") .. ", " .. (_o4508 and "got in a car" or "no car to get in") .. (_o4509 and (_o4510 and ", drove to " .. _o4509 or ", could not reach " .. _o4509) or "") .. "." .. _o4496
      end)
    end
    local function _o4511(_o4512)
      local _o4513, _o4514 = NonomyLibrary:ReturnFeatures(), _o4217()
      if _o4512.Robbery and table.find(_o4201, _o4512.Robbery) then
        _o4513["Pathing_Robbery"]:UpdateSelection(_o4512.Robbery)
      end
      if _o4512.Shared then
        _o4513["Shared_Position"]:UpdateSelection(_o4512.Shared.Name)
      end
      if _o4512.Edge and table.find(_o4514, _o4512.Edge.From) and table.find(_o4514, _o4512.Edge.To) then
        _o4513["Route_Start"]:UpdateSelection(_o4512.Edge.From)
        _o4513["Route_End"]:UpdateSelection(_o4512.Edge.To)
      end
    end
    _o4205.Undo = function()
      local _o4515 = table.remove(_o4232)
      if not _o4515 then
        Utility:Notify(false, "Nothing to undo.")
        return
      end
      table.clear(_o4224.Shared)
      table.clear(_o4224.Edges)
      table.clear(_o4224.Endpoints)
      table.move(_o4515.Shared, 1, #_o4515.Shared, 1, _o4224.Shared)
      table.move(_o4515.Edges, 1, #_o4515.Edges, 1, _o4224.Edges)
      for _o4516, _o4517 in pairs(_o4515.Endpoints) do
        _o4224.Endpoints[_o4516] = _o4517
      end
      table.clear(_o4224.Robberies)
      for _o4518, _o4519 in pairs(_o4515.Robberies) do
        _o4224.Robberies[_o4518] = _o4519
      end
      local _o4520 = _o4237 and _o4274(_o4237.Key)
      if not (_o4520 and (_o4520.Points[_o4237.Dot] or _o4520.Base and _o4237.Dot == 0)) then
        _o4237 = nil
      end
      _o4366()
      _o4376()
    end
    _o4205.CreateRoute = function()
      local _o4521, _o4522, _o4523, _o4524 = NonomyLibrary:ReturnFeatures(), _o4374(), _o4379()
      if not _o4523 then
        return
      end
      _o4353()
      if _o4522 then
        local _o4525 = _o4521["Route_End"]:GetSelected()
        local _o4526 = _o4264(_o4522, _o4525)
        if not _o4526 then
          table.insert(_o4224.Edges, {From = _o4522.Host, To = _o4525, Shared = _o4522.Name, Points = {}})
          _o4526 = #_o4224.Edges
        end
        _o4237 = {Key = "E" .. _o4526, Dot = #_o4224.Edges[_o4526].Points}
        Utility:Notify("Route Editor", _o4522.Host .. " > " .. _o4525 .. " continues after " .. _o4522.Name .. ". Press F or Add Route Dot to add the next dot.")
      else
        local _o4527, _o4528 = _o4521["Route_Start"]:GetSelected(), _o4521["Route_End"]:GetSelected()
        local _o4529 = _o4224.Endpoints[_o4527]
        if _o4529 then
          table.insert(_o4224.Edges, {From = _o4527, To = _o4528, Points = {}})
          _o4237 = {Key = "E" .. #_o4224.Edges, Dot = 0}
          Utility:Notify("Route Editor", _o4527 .. " > " .. _o4528 .. " starts at the " .. _o4527 .. " destination. Press F or Add Route Dot for the next dot.")
        else
          local _o4530 = _o4523 + (_o4524.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit * 20
          table.insert(_o4224.Edges, {From = _o4527, To = _o4528, Points = {{_o4523.X, _o4523.Y, _o4523.Z}, {_o4530.X, _o4530.Y, _o4530.Z}}})
          _o4237 = {Key = "E" .. #_o4224.Edges, Dot = 2}
        end
      end
      _o4376()
    end
    local function _o4531(_o4532)
      local _o4533, _o4534 = _o4258(_o4224.Endpoints[_o4532]), 0
      for _o4535, _o4536 in ipairs(_o4224.Edges) do
        local _o4537 = _o4536.From == _o4532 and not _o4536.Shared and #_o4536.Points > 1 and _o4536.Points[1]
        if _o4537 and (_o4258(_o4537) - _o4533).Magnitude < 30 then
          table.remove(_o4536.Points, 1)
          _o4534 = _o4534 + 1
        end
        local _o4538 = _o4536.To == _o4532 and #_o4536.Points > 1 and _o4536.Points[#_o4536.Points]
        if _o4538 and (_o4258(_o4538) - _o4533).Magnitude < 30 then
          table.remove(_o4536.Points)
          _o4534 = _o4534 + 1
        end
      end
      for _o4539, _o4540 in ipairs(_o4224.Shared) do
        local _o4541 = _o4540.Host == _o4532 and #_o4540.Points > 1 and _o4540.Points[1]
        if _o4541 and (_o4258(_o4541) - _o4533).Magnitude < 30 then
          table.remove(_o4540.Points, 1)
          _o4534 = _o4534 + 1
        end
      end
      return _o4534 > 0 and " It replaced the old start or end dot on " .. _o4534 .. " route" .. (_o4534 > 1 and "s" or "") .. "." or ""
    end
    _o4205.FinalEndpoint = function()
      local _o4542 = _o4237 and _o4274(_o4237.Key)
      if _o4542 and _o4542.Edge then
        local _o4543 = _o4542.Edge.To
        if _o4224.Endpoints[_o4543] then
          Utility:Notify("Route Editor", _o4542.Label .. " already ends at the " .. _o4543 .. " destination. Drag the destination to move it.")
          return
        end
        local _o4544 = _o4303(_o4542)
        local _o4545 = _o4542.Points[_o4237.Dot] or _o4544[#_o4544]
        _o4353()
        _o4224.Endpoints[_o4543] = {_o4545[1], _o4545[2], _o4545[3]}
        _o4237 = {Key = "P" .. _o4543, Dot = 1}
        local _o4546 = _o4531(_o4543)
        _o4376()
        Utility:Notify("Route Editor", "Saved this dot as the " .. _o4543 .. " destination." .. _o4546)
        return
      end
      local _o4547 = _o4379()
      if not _o4547 then
        return
      end
      local _o4548 = NonomyLibrary:ReturnFeatures()["Route_End"]:GetSelected()
      _o4353()
      _o4224.Endpoints[_o4548] = {_o4547.X, _o4547.Y, _o4547.Z}
      _o4237 = {Key = "P" .. _o4548, Dot = 1}
      local _o4549 = _o4531(_o4548)
      _o4376()
      Utility:Notify("Route Editor", "Saved the " .. _o4548 .. " destination where you are standing." .. _o4549)
    end
    _o4205.MakeShared = function()
      local _o4550 = _o4377()
      if not _o4550 then
        return
      end
      if not _o4550.Edge or _o4550.Base then
        Utility:Notify("Route Editor", "Pick a dot on a route that does not already use a shared position.")
        return
      end
      if _o4237.Dot < 2 then
        Utility:Notify("Route Editor", "Select the dot where the shared part ends.")
        return
      end
      local _o4551 = NonomyLibrary:ReturnFeatures()["Shared_Last_Location"]:GetInput()
      if not _o4551 or _o4551 == "" then
        Utility:Notify("Route Editor", "Type the last location in Shared Last Location first.")
        return
      end
      local _o4552 = _o4550.Edge.From .. " > " .. _o4551
      if _o4260(_o4552) then
        Utility:Notify("Route Editor", _o4552 .. " already exists.")
        return
      end
      local _o4553 = {}
      _o4353()
      for _o4554 = 1, _o4237.Dot do
        table.insert(_o4553, table.remove(_o4550.Points, 1))
      end
      table.insert(_o4224.Shared, {Name = _o4552, Host = _o4550.Edge.From, Last = _o4551, Points = _o4553})
      _o4550.Edge.Shared = _o4552
      _o4237 = {Key = "S" .. #_o4224.Shared, Dot = #_o4553}
      _o4366(_o4552)
      _o4369()
      _o4376()
      Utility:Notify("Route Editor", "Made shared position " .. _o4552 .. ".")
    end
    _o4205.UseShared = function()
      local _o4555 = _o4377()
      if not _o4555 then
        return
      end
      if not _o4555.Edge then
        Utility:Notify("Route Editor", "Select a dot on a route, not on a shared position.")
        return
      end
      local _o4556, _o4557 = _o4555.Edge, _o4374()
      _o4353()
      if _o4555.Base then
        for _o4558 = #_o4555.Base.Points, 1, -1 do
          table.insert(_o4556.Points, 1, table.clone(_o4555.Base.Points[_o4558]))
        end
        _o4556.Shared = nil
      end
      if _o4557 then
        local _o4559, _o4560, _o4561 = _o4258(_o4557.Points[#_o4557.Points]), 0, 80
        for _o4562, _o4563 in ipairs(_o4556.Points) do
          local _o4564 = (_o4258(_o4563) - _o4559).Magnitude
          if _o4564 < _o4561 then
            _o4560, _o4561 = _o4562, _o4564
          end
        end
        for _o4565 = 1, _o4560 do
          table.remove(_o4556.Points, 1)
        end
        _o4556.Shared, _o4556.From = _o4557.Name, _o4557.Host
      end
      _o4237 = {Key = _o4555.Key, Dot = math.min(1, #_o4556.Points)}
      _o4376()
      Utility:Notify("Route Editor", _o4557 and _o4556.From .. " > " .. _o4556.To .. " now starts with " .. _o4557.Name .. "." or _o4556.From .. " > " .. _o4556.To .. " has its own dots again.")
    end
    _o4205.MakeSharedEnding = function()
      local _o4566 = _o4377()
      if not _o4566 then
        return
      end
      if not _o4566.Edge or not _o4566.Points[_o4237.Dot] or _o4237.Dot == #_o4566.Points then
        Utility:Notify("Route Editor", "Select the dot on a route where the other routes join it, before its last dot.")
        return
      end
      local _o4567 = NonomyLibrary:ReturnFeatures()["Shared_Last_Location"]:GetInput()
      if not _o4567 or _o4567 == "" then
        Utility:Notify("Route Editor", "Type a name for the meeting point in Shared Last Location first.")
        return
      end
      if _o4224.Endpoints[_o4567] or table.find(_o4217(), _o4567) then
        Utility:Notify("Route Editor", _o4567 .. " is already a location. Type a new name.")
        return
      end
      local _o4568, _o4569 = _o4566.Edge, _o4258(_o4566.Points[_o4237.Dot])
      local _o4570 = _o4568.To
      local _o4571, _o4572 = {From = _o4567, To = _o4570, Points = {}}, 0
      _o4353()
      table.move(_o4568.Points, _o4237.Dot + 1, #_o4568.Points, 1, _o4571.Points)
      for _o4573 = #_o4568.Points, _o4237.Dot, -1 do
        _o4568.Points[_o4573] = nil
      end
      _o4224.Endpoints[_o4567] = {_o4569.X, _o4569.Y, _o4569.Z}
      _o4568.To = _o4567
      for _o4574, _o4575 in ipairs(_o4224.Edges) do
        local _o4576 = _o4575 ~= _o4568 and _o4575.Points[#_o4575.Points]
        if _o4576 and (_o4258(_o4576) - _o4569).Magnitude < 30 then
          if #_o4575.Points > 1 then
            table.remove(_o4575.Points)
          end
          _o4575.To = _o4567
          _o4572 = _o4572 + 1
        end
      end
      table.insert(_o4224.Edges, _o4571)
      _o4237 = {Key = "P" .. _o4567, Dot = 1}
      _o4369()
      _o4376()
      Utility:Notify("Route Editor", _o4568.From .. " > " .. _o4567 .. " and " .. _o4572 .. " other route" .. (_o4572 == 1 and "" or "s") .. " now share " .. _o4567 .. " > " .. _o4570 .. ".")
    end
    Maid.RouteEditorRender = Services.RunService.RenderStepped:Connect(function()
      if (_o4247 ~= JailbreakLibrary.RouteRevision or _o4245 ~= _o4288()) and not _o4241 then
        _o4247 = JailbreakLibrary.RouteRevision
        _o4318()
      end
      local _o4577, _o4578 = Utility:GetCamera(), Services.UserInputService:GetMouseLocation()
      local _o4579, _o4580, _o4581, _o4582, _o4583 = _o4577.ViewportSize.Y / (2 * math.tan(math.rad(_o4577.FieldOfView) / 2)), math.huge, 8
      for _o4584, _o4585 in ipairs(_o4233) do
        if _o4585.Kind == "Dot" then
          local _o4586 = _o4577:WorldToViewportPoint(_o4585.Position)
          local _o4587 = _o4586.Z > 0 and math.max(_o4585.Size / 2 * _o4579 / _o4586.Z, 4) + 4
          if _o4587 and _o4586.Z < _o4580 and (Vector2.new(_o4586.X, _o4586.Y) - _o4578).Magnitude <= _o4587 then
            _o4582, _o4580 = _o4585, _o4586.Z
          end
        elseif not _o4582 then
          local _o4588, _o4589 = _o4577:WorldToViewportPoint(_o4585.From), _o4577:WorldToViewportPoint(_o4585.To)
          if _o4588.Z > 0 and _o4589.Z > 0 then
            local _o4590, _o4591 = Vector2.new(_o4588.X, _o4588.Y), Vector2.new(_o4589.X, _o4589.Y)
            local _o4592 = _o4591 - _o4590
            local _o4593 = _o4592.Magnitude > 0 and math.clamp((_o4578 - _o4590):Dot(_o4592) / _o4592.Magnitude ^ 2, 0, 1) or 0
            local _o4594 = (_o4590 + _o4592 * _o4593 - _o4578).Magnitude
            if _o4594 < _o4581 then
              _o4583, _o4581 = _o4585, _o4594
            end
          end
        end
      end
      _o4582 = _o4582 or _o4583
      _o4238 = _o4582
      _o4227.Visible = _o4582 ~= nil
      local function _o4595(_o4596)
        local _o4597 = _o4274(_o4596.Key)
        if _o4597 then
          local _o4598 = _o4596.Kind == "Dot" and _o4597.Points[_o4596.Dot]
          local _o4599 = (_o4598 and _o4598.Rob and "  |  Robs here" or "") .. (_o4598 and _o4598.Wait and "  |  Waits " .. _o4598.Wait .. "s" or "") .. (_o4598 and _o4598.Door and "  |  Waits for door" or "") .. (_o4598 and _o4598.Note and "  |  Note: " .. _o4598.Note or "") .. (_o4597.Shared and "  |  Used by " .. _o4269(_o4597.Shared.Name) or "")
          if not _o4597.Endpoint then
            local _o4600, _o4601, _o4602 = _o4303(_o4597), _o4436()
            local _o4603 = 0
            for _o4604 = 2, #_o4600 do
              _o4603 = _o4603 + (_o4258(_o4600[_o4604]) - _o4258(_o4600[_o4604 - 1])).Magnitude
            end
            _o4599 = _o4599 .. string.format("  |  %d studs, %.1fs at %d", _o4603, _o4603 / (_o4597.Robbery and _o4602 or _o4601), _o4597.Robbery and _o4602 or _o4601)
          end
          local _o4605 = _o4596.Kind == "Dot" and string.format("%s  |  Dot %d of %d%s", _o4597.Label, _o4596.Dot, #_o4597.Points, _o4599) or string.format("%s  |  Line %s to %s", _o4597.Label, _o4596.Dot == 0 and (_o4597.Base and "shared end" or "destination") or tostring(_o4596.Dot), _o4596.Finish and (_o4597.Points.Leave or "destination") or tostring(_o4596.Dot + 1))
          return string.format("<font color=\"#%s\">%s</font>", _o4597.Color:ToHex(), _o4605:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
        end
        return nil
      end
      _o4246 = {_o4582}
      for _o4606, _o4607 in ipairs(_o4582 and _o4582.Kind == "Dot" and _o4233 or {}) do
        if _o4607 ~= _o4582 and _o4607.Kind == "Dot" and (_o4607.Position - _o4582.Position).Magnitude < 0.5 then
          table.insert(_o4246, _o4607)
        end
      end
      table.sort(_o4246, function(_o4608, _o4609)
        return _o4608.Key < _o4609.Key or _o4608.Key == _o4609.Key and _o4608.Dot < _o4609.Dot
      end)
      if _o4582 then
        local _o4610 = {}
        for _o4611, _o4612 in ipairs(_o4246) do
          table.insert(_o4610, _o4595(_o4612))
        end
        _o4227.Text = "  " .. table.concat(_o4610, "  \n  ") .. "  "
        _o4227.Size = UDim2.fromOffset(0, 6 + 18 * math.max(#_o4610, 1))
        _o4227.Position = UDim2.fromOffset(_o4578.X + 18, _o4578.Y - 30)
      end
    end)
    Maid.RouteEditorInput = Services.UserInputService.InputBegan:Connect(function(_o4613, _o4614)
      if _o4613.KeyCode == Enum.KeyCode.F and not Services.UserInputService:GetFocusedTextBox() and NonomyLibrary:ReturnFeatures()["Keybind_Create"].State then
        _o4205.Drop()
        return
      end
      if _o4614 then
        return
      end
      if _o4613.KeyCode == Enum.KeyCode.Y and not _o4241 then
        _o4243 = not _o4243
        Utility:Notify("Route Editor", _o4243 and "Arrows follow the route." or "Arrows follow the world axes.")
        _o4318()
        return
      end
      if _o4613.UserInputType ~= Enum.UserInputType.MouseButton1 then
        return
      end
      task.defer(function()
        if _o4241 or _o4242 or not (_o4238 or _o4237) then
          return
        end
        local _o4615 = _o4238
        if _o4238 and _o4238.Kind == "Dot" and #_o4246 > 1 then
          local _o4616 = 0
          for _o4617, _o4618 in ipairs(_o4246) do
            if _o4237 and _o4618.Key == _o4237.Key and _o4618.Dot == _o4237.Dot then
              _o4616 = _o4617
            end
          end
          _o4615 = _o4246[_o4616 % #_o4246 + 1]
        end
        _o4237 = _o4615 and _o4615.Kind == "Dot" and {Key = _o4615.Key, Dot = _o4615.Dot} or _o4615 and {Key = _o4615.Key, Dot = math.max(_o4615.Dot, 1)} or nil
        local _o4619 = _o4236 and _o4274(_o4236.Key)
        local _o4620 = _o4619 and _o4619.Points[_o4236.Dot]
        _o4236 = nil
        if _o4620 and _o4237 and _o4237.Key == _o4619.Key and _o4615.Kind == "Dot" then
          _o4353()
          _o4620.GoTo = _o4237.Dot
          _o4376()
          Utility:Notify("Route Editor", "After dot " .. table.find(_o4619.Points, _o4620) .. " it goes to dot " .. _o4237.Dot .. " and walks backwards from there.")
        elseif _o4620 then
          Utility:Notify("Route Editor", "Go To Dot cancelled, pick a dot on the same path.")
        end
        local _o4621 = _o4237 and _o4274(_o4237.Key)
        if _o4621 then
          _o4511(_o4621)
        end
        _o4318()
      end)
    end)
    _o4318()
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Add Route Dot", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.AddDot then
      _o4205.AddDot()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Delete Route Dot", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.DeleteDot then
      _o4205.DeleteDot()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Undo Edit", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.Undo then
      _o4205.Undo()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Test Going Up", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.TestUp then
      _o4205.TestUp()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Test Going Down", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.TestDown then
      _o4205.TestDown()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Stop Test", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.StopTest then
      _o4205.StopTest()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Create Route", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.CreateRoute then
      _o4205.CreateRoute()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Final Destination", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.FinalEndpoint then
      _o4205.FinalEndpoint()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Make Shared Position", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.MakeShared then
      _o4205.MakeShared()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Use Shared Position", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.UseShared then
      _o4205.UseShared()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Make Shared Ending", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.MakeSharedEnding then
      _o4205.MakeSharedEnding()
    end
  end}, "WriteHere")
  Sections[_o4196]:CheckBox({Name = "Keybind Create", Default = false, Hidden = _o4198, Callback = function(_o4622)
  end}, "WriteHere")
  Sections[_o4196]:Slider({Name = "Travel Speed", DisplayMethod = "Round", Minimum = 60, Maximum = 400, Default = 160, Hidden = _o4198, Callback = function(_o4623)
  end}, "WriteHere")
  Sections[_o4196]:Slider({Name = "Walk Speed", DisplayMethod = "Round", Minimum = 10, Maximum = 100, Default = 22, Hidden = _o4198, Callback = function(_o4624)
  end}, "WriteHere")
  Sections[_o4196]:Dropdown({Name = "Show Paths", Search = false, Multi = true, Required = false, Hidden = _o4198, Options = {"Routes", "Shared Positions", "Destinations", "Robbery Paths"}, Default = {"Routes", "Shared Positions", "Destinations", "Robbery Paths"}, Callback = function(_o4625)
  end}, "WriteHere")
  Sections[_o4196]:Dropdown({Name = "Route Start", Search = true, Multi = false, Required = true, Hidden = _o4198, Options = _o4217(), Default = 1, Callback = function(_o4626)
  end}, "WriteHere")
  Sections[_o4196]:Dropdown({Name = "Route End", Search = true, Multi = false, Required = true, Hidden = _o4198, Options = _o4217(), Default = 2, Callback = function(_o4627)
  end}, "WriteHere")
  Sections[_o4196]:Dropdown({Name = "Shared Position", Search = true, Multi = false, Required = true, Hidden = _o4198, Options = _o4213(), Default = 1, Callback = function(_o4628)
  end}, "WriteHere")
  Sections[_o4196]:Input({Name = "Shared Last Location", Default = "", PlaceholderText = "City 4-Way", AcceptedCharacters = "All", ClearOnFocus = false, Hidden = _o4198, Callback = function(_o4629)
  end}, "WriteHere")
  Sections[_o4196]:Divider()
  Sections[_o4196]:Button({Name = "Record Robbery Dot", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.RecordRobbery then
      _o4205.RecordRobbery()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Clear Robbery Path", KeybindEnabled = false, Hidden = _o4198, Callback = function()
    if _o4205.ClearRobbery then
      _o4205.ClearRobbery()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Toggle Noclip Path", KeybindEnabled = false, Hidden = _o4198, Callback = function()
    if _o4205.ToggleNoclip then
      _o4205.ToggleNoclip()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Toggle Return Path", KeybindEnabled = false, Hidden = _o4198, Callback = function()
    if _o4205.ToggleReturn then
      _o4205.ToggleReturn()
    end
  end}, "WriteHere")
  Sections[_o4196]:Button({Name = "Test Robbery Path", KeybindEnabled = true, Hidden = _o4198, Callback = function()
    if _o4205.TestRobbery then
      _o4205.TestRobbery()
    end
  end}, "WriteHere")
  Sections[_o4196]:Dropdown({Name = "Pathing Robbery", Search = true, Multi = false, Required = true, Hidden = _o4198, Options = _o4201, Default = 1, Callback = function(_o4630)
  end}, "WriteHere")
end
_o3831["Games/Jailbreak/Features/Silent Aim.lua"] = function(...)
  local _o4631 = "Silent Aim"
  Sections[_o4631]:Toggle({Name = "Enable Silent Aim", KeybindEnabled = true, Default = false, Callback = function(_o4632)
    if not _o4632 then
      Utility:KillMaidInstance("SilentAim")
      Utility:KillMaidInstance("SilentAimHook")
      Utility:KillMaidInstance("SilentAimHitRoll")
      Utility:KillMaidInstance("SilentAimFieldCircle")
      Utility:KillMaidInstance("SilentAimString")
      return
    end
    Utility:KillMaidInstance("SilentAimHook")
    local _o4633 = JailbreakLibrary:GetModule("Gun")
    if not _o4633 then
      return
    end
    local _o4634, _o4635, _o4636 = rawget(_o4633, "TransformLocalMousePosition"), _o4633.TransformLocalMousePosition, {HitRoll = true, Target = nil, Part = nil, LastTargetUpdate = 0}
    Maid.SilentAimHook = function()
      _o4633.TransformLocalMousePosition = _o4634
    end
    _o4633.TransformLocalMousePosition = function(_o4637, _o4638)
      local _o4639, _o4640 = NonomyLibrary:ReturnFeatures(), _o4636.Part
      if not _o4636.HitRoll or not _o4640 or not _o4640.Parent or not _o4637.Tip or not _o4637.Config or not _o4637.BulletEmitter then
        return _o4635(_o4637, _o4638)
      end
      local _o4641 = _o4637.Config.BulletSpeed or 1000
      if (_o4637.Tip.Position - _o4640.Position).Magnitude / _o4641 >= _o4637.BulletEmitter.LifeSpan then
        return _o4635(_o4637, _o4638)
      end
      if _o4639["Silent_Prediction"].State and not _o4639["Silent_Hitscan_Bullets"].State then
        return JailbreakLibrary:PredictPosition(_o4640, _o4637.Tip.Position, _o4641)
      end
      return _o4640.Position
    end
    Maid.SilentAimHitRoll = Services.UserInputService.InputBegan:Connect(function(_o4642)
      if _o4642.UserInputType == Enum.UserInputType.MouseButton1 or _o4642.UserInputType == Enum.UserInputType.Touch then
        _o4636.HitRoll = math.random(1, 100) <= NonomyLibrary:ReturnFeatures()["Silent_Hit_Chance"]:GetValue()
      end
    end)
    Maid.SilentAimString = AimbotLibrary.CreateString()
    Maid.SilentAimFieldCircle = ScreenLibrary.FOV.Create({Id = "SilentAim", Radius = NonomyLibrary:ReturnFeatures()["Silent_Field_Radius"]:GetValue(), Visible = false, FollowMouse = not Utility:IsMobileDevice(), ZIndex = 10})
    Maid.SilentAim = Services.RunService.RenderStepped:Connect(function()
      local _o4643, _o4644 = NonomyLibrary:ReturnFeatures(), AimbotLibrary.GetAimOrigin()
      Maid.SilentAimFieldCircle.Edit({Visible = _o4643["Silent_Use_Field_Circle"].State, Radius = _o4643["Silent_Field_Radius"]:GetValue()})
      if _o4636.Target and not AimbotLibrary.ValidateTarget(_o4636.Target) then
        _o4636.Target = nil
      end
      if tick() - _o4636.LastTargetUpdate >= 0.050000000000000003 then
        _o4636.LastTargetUpdate = tick()
        _o4636.Target = AimbotLibrary.FindPriorityTarget({MousePosition = _o4644, TeamCheck = _o4643["Silent_Team_Check"].State, TeamCheckCallback = function(_o4645)
          return JailbreakLibrary:IsTeammate(_o4645)
        end, VisibilityCheck = _o4643["Silent_Visibility_Check"].State, WallCheck = _o4643["Silent_Wall_Check"].State, MaxDistance = _o4643["Silent_Max_Distance"]:GetValue(), AssistRadius = _o4643["Silent_Use_Field_Circle"].State and _o4643["Silent_Field_Radius"]:GetValue() or nil, TargetPriority = _o4643["Silent_Target_Priority"]:GetSelected()})
      end
      local _o4646, _o4647 = AimbotLibrary.GetSilentAimPoint(_o4636.Target, _o4643["Silent_Limb_Choice"]:GetOptions(), _o4644, false)
      _o4636.Part = _o4647
      AimbotLibrary.ReportCrosshairTarget(_o4646)
      if _o4646 and _o4643["Silent_Hitscan_Bullets"].State then
        local _o4648 = JailbreakLibrary:GetEquipped()
        if JailbreakLibrary:IsGun(_o4648) then
          rawset(_o4648.BulletEmitter, "LastUpdate", tick() - (_o4648.BulletEmitter.LifeSpan - 0.10000000000000001))
        end
      end
      AimbotLibrary.RenderTargetLine(Maid.SilentAimString, _o4643["Silent_Target_Line"].State and _o4646 or nil)
    end)
  end}, "WriteHere")
  Sections[_o4631]:CheckBox({Name = "Team Check", Default = false, Callback = function(_o4649)
  end}, "Silent_Team_Check")
  Sections[_o4631]:CheckBox({Name = "Visibility Check", Default = false, Callback = function(_o4650)
  end}, "Silent_Visibility_Check")
  Sections[_o4631]:CheckBox({Name = "Wall Check", Default = false, Callback = function(_o4651)
  end}, "Silent_Wall_Check")
  Sections[_o4631]:Divider()
  Sections[_o4631]:CheckBox({Name = "Prediction", Default = true, Callback = function(_o4652)
  end}, "Silent_Prediction")
  Sections[_o4631]:CheckBox({Name = "Hitscan Bullets", Default = false, Callback = function(_o4653)
  end}, "Silent_Hitscan_Bullets")
  Sections[_o4631]:Slider({Name = "Hit Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 100, Callback = function(_o4654)
  end}, "Silent_Hit_Chance")
  Sections[_o4631]:Slider({Name = "Max Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 5000, Default = 1000, Callback = function(_o4655)
  end}, "Silent_Max_Distance")
  Sections[_o4631]:Divider()
  Sections[_o4631]:Dropdown({Name = "Target Priority", Search = false, Multi = false, Required = true, Options = {"Crosshair", "Distance", "Health"}, Default = 1, Callback = function(_o4656)
  end}, "Silent_Target_Priority")
  Sections[_o4631]:Dropdown({Name = "Limb Choice", Search = false, Multi = true, Required = true, Options = {"Head", "Torso", "Arm", "Leg"}, Default = {"Torso"}, Callback = function(_o4657)
  end}, "Silent_Limb_Choice")
  Sections[_o4631]:Divider()
  Sections[_o4631]:Button({Name = "Customize Field Circle", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Silent_Customize_Field_Circle")
  Sections[_o4631]:CheckBox({Name = "Use Field Circle", Default = false, Callback = function(_o4658)
  end}, "Silent_Use_Field_Circle")
  Sections[_o4631]:Slider({Name = "Field Radius", DisplayMethod = "Round", Minimum = 1, Maximum = 1500, Default = 150, Callback = function(_o4659)
  end}, "Silent_Field_Radius")
  Sections[_o4631]:Divider()
  Sections[_o4631]:Button({Name = "Customize Target Line", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Silent_Customize_Target_Line")
  Sections[_o4631]:CheckBox({Name = "Target Line", Default = false, Callback = function(_o4660)
  end}, "Silent_Target_Line")
end
_o3831["Games/Jailbreak/Features/Vehicle Enhancements.lua"] = function(...)
  local _o4661 = "Vehicle Enhancements"
  Sections[_o4661]:Toggle({Name = "Enable Vehicle Fly", KeybindEnabled = true, Default = false, Callback = function(_o4662)
    if not _o4662 then
      Utility:KillMaidInstance("VehicleFly")
      Utility:KillMaidInstance("VehicleFlyControls")
      return
    end
    local _o4663
    Maid.VehicleFly = Services.RunService.Heartbeat:Connect(function(_o4664)
      local _o4665 = NonomyLibrary:ReturnFeatures()["Mobile_Fly_Controls"].State
      if _o4665 and not Maid.VehicleFlyControls then
        Maid.VehicleFlyControls, _o4663 = JailbreakLibrary:CreateFlyControls()
      elseif not _o4665 and Maid.VehicleFlyControls then
        Utility:KillMaidInstance("VehicleFlyControls")
        _o4663 = nil
      end
      local _o4666 = JailbreakLibrary:GetVehicleRoot(JailbreakLibrary:GetLocalVehicle())
      if not _o4666 then
        return
      end
      local _o4667 = Utility:GetCamera()
      local _o4668 = JailbreakLibrary:GetFlyDirection(_o4667, _o4663 and _o4663.Move)
      _o4666.AssemblyLinearVelocity = Vector3.zero
      _o4666.AssemblyAngularVelocity = Vector3.zero
      if _o4668.Magnitude <= 0 then
        return
      end
      local _o4669, _o4670 = _o4666.Position + _o4668.Unit * NonomyLibrary:ReturnFeatures()["Vehicle_Fly_Speed"]:GetValue() * _o4664, Vector3.new(_o4667.CFrame.LookVector.X, 0, _o4667.CFrame.LookVector.Z)
      if _o4670.Magnitude > 0 then
        _o4666.CFrame = CFrame.new(_o4669, _o4669 + _o4670.Unit)
      else
        _o4666.CFrame = CFrame.new(_o4669) * _o4666.CFrame.Rotation
      end
    end)
  end}, "WriteHere")
  Sections[_o4661]:CheckBox({Name = "Mobile Fly Controls", Default = Utility:IsMobileDevice(), Callback = function(_o4671)
  end}, "WriteHere")
  Sections[_o4661]:Slider({Name = "Vehicle Fly Speed", DisplayMethod = "Round", Minimum = 1, Maximum = 1000, Default = 100, Callback = function(_o4672)
  end}, "WriteHere")
  Sections[_o4661]:Divider()
  Sections[_o4661]:Toggle({Name = "Enable Car Speed Boost", KeybindEnabled = true, Default = false, Callback = function(_o4673)
    if not _o4673 then
      Utility:KillMaidInstance("CarSpeedBoost")
      return
    end
    Maid.CarSpeedBoost = Services.RunService.Heartbeat:Connect(function(_o4674)
      local _o4675 = JailbreakLibrary:GetVehicleRoot(JailbreakLibrary:GetLocalVehicle())
      if not _o4675 then
        return
      end
      local _o4676, _o4677, _o4678 = NonomyLibrary:ReturnFeatures(), _o4675.AssemblyLinearVelocity, _o4675.AssemblyAngularVelocity
      if _o4677.Magnitude > 1 then
        _o4675.CFrame = _o4675.CFrame + _o4677 * (_o4676["Speed_Multiplier"]:GetValue() - 1) * _o4674
      end
      if math.abs(_o4678.Y) > 0.050000000000000003 then
        _o4675.CFrame = _o4675.CFrame * CFrame.Angles(0, _o4678.Y * (_o4676["Turn_Speed_Multiplier"]:GetValue() - 1) * _o4674, 0)
      end
    end)
  end}, "WriteHere")
  Sections[_o4661]:Slider({Name = "Speed Multiplier", DisplayMethod = "Tenths", Minimum = 1, Maximum = 10, Default = 2, Callback = function(_o4679)
  end}, "WriteHere")
  Sections[_o4661]:Slider({Name = "Turn Speed Multiplier", DisplayMethod = "Tenths", Minimum = 1, Maximum = 10, Default = 2, Callback = function(_o4680)
  end}, "WriteHere")
  Sections[_o4661]:Divider()
  Sections[_o4661]:Toggle({Name = "Enable Infinite Nitro", KeybindEnabled = true, Default = false, Callback = function(_o4681)
    if not _o4681 then
      Utility:KillMaidInstance("InfiniteNitro")
      Utility:KillMaidInstance("InfiniteNitroRestore")
      return
    end
    Utility:KillMaidInstance("InfiniteNitroRestore")
    local _o4682 = JailbreakLibrary:GetNitroTable()
    if not _o4682 then
      return
    end
    local _o4683 = _o4682.Nitro
    Maid.InfiniteNitroRestore = function()
      _o4682.Nitro = _o4683
      JailbreakLibrary:SetNitroBar(_o4683 / 250)
    end
    JailbreakLibrary:SetNitroBar(NonomyLibrary:ReturnFeatures()["Nitro_Amount"]:GetValue() / 250)
    Maid.InfiniteNitro = Services.RunService.Heartbeat:Connect(function()
      _o4682.Nitro = NonomyLibrary:ReturnFeatures()["Nitro_Amount"]:GetValue()
    end)
  end}, "WriteHere")
  Sections[_o4661]:Slider({Name = "Nitro Amount", DisplayMethod = "Round", Minimum = 1, Maximum = 250, Default = 250, Callback = function(_o4684)
  end}, "WriteHere")
  Sections[_o4661]:Divider()
  Sections[_o4661]:Toggle({Name = "Enable Anti Flip", KeybindEnabled = true, Default = false, Callback = function(_o4685)
    if not _o4685 then
      Utility:KillMaidInstance("AntiFlip")
      return
    end
    Maid.AntiFlip = Services.RunService.Heartbeat:Connect(function()
      local _o4686 = JailbreakLibrary:GetVehicleRoot(JailbreakLibrary:GetLocalVehicle())
      if not _o4686 or JailbreakLibrary:GetTiltAngle(_o4686) <= NonomyLibrary:ReturnFeatures()["Max_Tilt_Angle"]:GetValue() then
        return
      end
      _o4686.CFrame = JailbreakLibrary:GetUprightCFrame(_o4686, 3)
      _o4686.AssemblyAngularVelocity = Vector3.zero
    end)
  end}, "WriteHere")
  Sections[_o4661]:Slider({Name = "Max Tilt Angle", DisplayMethod = "Round", Minimum = 30, Maximum = 150, Default = 70, Callback = function(_o4687)
  end}, "WriteHere")
end
_o3831["Games/Jailbreak/Features/Wallbang.lua"] = function(...)
  local _o4688 = "Wallbang"
  Sections[_o4688]:Toggle({Name = "Enable Wallbang", KeybindEnabled = true, Default = false, Callback = function(_o4689)
    if not _o4689 then
      Utility:KillMaidInstance("Wallbang")
      Utility:KillMaidInstance("WallbangRestore")
      return
    end
    Utility:KillMaidInstance("Wallbang")
    Utility:KillMaidInstance("WallbangRestore")
    local _o4690, _o4691 = setmetatable({}, {__mode = "k"}), setmetatable({}, {__mode = "k"})
    Maid.WallbangRestore = function()
      for _o4692, _o4693 in pairs(_o4690) do
        _o4692._customCollidableFunc = _o4693 or nil
      end
      for _o4694, _o4695 in pairs(_o4691) do
        _o4694._customCollideFunc = _o4695.Collide
        if _o4695.Aim and rawget(_o4694, "UpdateMousePosition") == _o4695.Aim then
          _o4694.UpdateMousePosition = nil
        end
      end
    end
    Maid.Wallbang = Services.RunService.RenderStepped:Connect(function()
      local _o4696 = JailbreakLibrary:GetEquipped()
      if not JailbreakLibrary:IsGun(_o4696) then
        return
      end
      local _o4697 = _o4696.BulletEmitter
      if not _o4697 then
        return
      end
      if not _o4690[_o4697] then
        local _o4698 = _o4697._customCollidableFunc
        _o4690[_o4697] = _o4698 or false
        _o4697._customCollidableFunc = function(_o4699)
          if JailbreakLibrary:IsWallbangPart(_o4699, NonomyLibrary:ReturnFeatures()["Shoot_Through_Vehicles"].State) then
            return false
          end
          if _o4698 then
            return _o4698(_o4699)
          end
          return _o4699.CanCollide
        end
      end
      if not _o4691[_o4696] then
        local _o4700 = rawget(_o4696, "_customCollideFunc")
        _o4691[_o4696] = {Collide = _o4700}
        _o4696._customCollideFunc = function(_o4701)
          if JailbreakLibrary:IsWallbangPart(_o4701, NonomyLibrary:ReturnFeatures()["Shoot_Through_Vehicles"].State) then
            return false
          end
          if _o4700 then
            return _o4700(_o4701)
          end
          return _o4701.CanCollide
        end
      end
      if rawget(_o4696, "UpdateMousePosition") == nil then
        local _o4702 = _o4696.UpdateMousePosition
        _o4691[_o4696].Aim = function(_o4703)
          local _o4704 = JailbreakLibrary:GetCharacterMousePosition(_o4703)
          if not _o4704 then
            return _o4702(_o4703)
          end
          _o4703.MousePosition = _o4703:TransformLocalMousePosition(_o4704)
        end
        _o4696.UpdateMousePosition = _o4691[_o4696].Aim
      end
    end)
  end}, "Wallbang")
  Sections[_o4688]:CheckBox({Name = "Shoot Through Vehicles", Default = false, Callback = function(_o4705)
  end}, "Shoot_Through_Vehicles")
end
_o3831["Games/Jailbreak/Library/JailbreakRoutes.lua"] = function(...)
  local _o4706 = {}
  _o4706.PlaceVersion = 1589
  _o4706.SnapRange = 200
  _o4706.Endpoints = {["Bank"] = {31.600000000000001, 15.300000000000001, 775.39999999999998}, ["Bridge"] = {-1345, 36.100000000000001, 1516.5999999999999}, ["Cargo Plane"] = {-1460.2, 38.399999999999999, 2877.8000000000002}, ["Cargo Plane Turn"] = {-1279.5999999999999, 48.700000000000003, 2615.0999999999999}, ["Crown Jewel"] = {987.39999999999998, 20.5, -3782.3000000000002}, ["Donut Store"] = {113.8, 19.5, -1601.9000000000001}, ["Gas Station"] = {-1567.5999999999999, 15.4, 709.70000000000005}, ["Grocery Store"] = {1567.8, 20.5, -4168.5}, ["Jewelry Store"] = {77.200000000000003, 15.300000000000001, 1310.2}, ["Museum"] = {1129.5, 101, 1215.0999999999999}, ["Power Plant"] = {589.89999999999998, 33.100000000000001, 2620.5999999999999}, ["Prison Exit"] = {-1060.9000000000001, 15.9, -1380.9000000000001}, ["Railtracks"] = {1427.9000000000001, 15, 386.60000000000002}, ["Tomb"] = {585, 18, -476.30000000000001}, ["Volcano Base"] = {1763.5999999999999, 37.200000000000003, -2036.2}, ["Volcano Road"] = {1610.3, 34.899999999999999, -1483.4000000000001}}
  _o4706.Shared = {{Name = "Prison Exit > City 4-Way", Host = "Prison Exit", Last = "City 4-Way", Points = {{-1010.6, 16.199999999999999, -1387.5999999999999}, {-969.39999999999998, 16.199999999999999, -1388.0999999999999}, {-940.20000000000005, 16.199999999999999, -1385.9000000000001}, {-931.70000000000005, 16.199999999999999, -1366.7}, {-905.20000000000005, 16.199999999999999, -1250.5999999999999}, {-886.60000000000002, 16.199999999999999, -1191.5}, {-867.20000000000005, 16.699999999999999, -1137.3}, {-847.60000000000002, 19.600000000000001, -1082.9000000000001}, {-835.20000000000005, 22.600000000000001, -1048.2}, {-822.29999999999995, 26.600000000000001, -1012}, {-811.79999999999995, 29.899999999999999, -982.10000000000002}, {-798.10000000000002, 33.399999999999999, -943.39999999999998}, {-785.5, 35.600000000000001, -908.20000000000005}, {-772.60000000000002, 36.899999999999999, -872.20000000000005}, {-759.70000000000005, 36.899999999999999, -836.20000000000005}, {-747.29999999999995, 36, -802.39999999999998}, {-729.79999999999995, 33.799999999999997, -763.39999999999998}, {-713.29999999999995, 29.5, -715.5}, {-698.20000000000005, 24.899999999999999, -673.89999999999998}, {-679.70000000000005, 20.100000000000001, -625.60000000000002}, {-657.70000000000005, 16.399999999999999, -514}, {-645.5, 16.5, -428.69999999999999}, {-642.60000000000002, 16.699999999999999, -351.30000000000001}, {-680.89999999999998, 18, -109.09999999999999}, {-701.20000000000005, 19.600000000000001, -43.399999999999999}, {-745.79999999999995, 29.300000000000001, 82.799999999999997}, {-783.5, 36.200000000000003, 163.30000000000001}, {-812.60000000000002, 41, 241.19999999999999}, {-832.60000000000002, 41.100000000000001, 325.19999999999999}, {-849.60000000000002, 41.100000000000001, 397.39999999999998}, {-863, 41.100000000000001, 473}, {-865.39999999999998, 41.100000000000001, 540.29999999999995}, {-856.29999999999995, 41.100000000000001, 608.10000000000002}, {-808.20000000000005, 41.100000000000001, 766.89999999999998}, {-778.5, 41.100000000000001, 814.60000000000002}, {-730.70000000000005, 41.100000000000001, 865.79999999999995}, {-620.79999999999995, 35, 976.5}, {-582.89999999999998, 32.5, 993.10000000000002}, {-530, 29.100000000000001, 1009.2}, {-466.10000000000002, 24.699999999999999, 1025.3}, {-399.10000000000002, 20.199999999999999, 1040.2}, {-345.80000000000001, 16.699999999999999, 1049.9000000000001}, {-228.09999999999999, 15.300000000000001, 1070.9000000000001}, {-166.30000000000001, 15.300000000000001, 1075.3}, {-104.2, 15.300000000000001, 1074.7}, {-32, 15.300000000000001, 1073.9000000000001}, {10.4, 15.300000000000001, 1073.5}}}, {Name = "Prison Exit > Mountain 4-Way", Host = "Prison Exit", Last = "Mountain 4-Way", Points = {{-1043.4000000000001, 16, -1387.3}, {-977.5, 16.199999999999999, -1398.4000000000001}, {-911.10000000000002, 16.199999999999999, -1402.9000000000001}, {-844.89999999999998, 16.199999999999999, -1411.5}, {-755, 16.199999999999999, -1425.4000000000001}, {-647.5, 16.199999999999999, -1466.8}, {-565.29999999999995, 16.199999999999999, -1515}, {-448.5, 16.199999999999999, -1566.0999999999999}, {-244.40000000000001, 16.199999999999999, -1612.8}, {-157.40000000000001, 16.199999999999999, -1635.0999999999999}, {-64.099999999999994, 16.199999999999999, -1648.2}, {25.800000000000001, 16.199999999999999, -1649.5999999999999}, {97.700000000000003, 16.199999999999999, -1644.2}, {173.09999999999999, 16.199999999999999, -1623.4000000000001}, {179.09999999999999, 16.199999999999999, -1620.5999999999999}}}, {Name = "Prison Exit > Sidewalk", Host = "Prison Exit", Last = "Sidewalk", Points = {{-1129.5999999999999, 15.300000000000001, -1371.2}, {-1224.8, 15.199999999999999, -1367.8}, {-1310.5999999999999, 15.4, -1343.5}, {-1419.4000000000001, 15.4, -1232.0999999999999}, {-1492.5, 15.4, -1156.8}, {-1571.5, 15.4, -1064.4000000000001}, {-1658.7, 15.4, -978.5}, {-1748.7, 15.4, -867.89999999999998}, {-1798, 15.4, -742.39999999999998}, {-1806, 18, -612.39999999999998}, {-1797.3, 20.899999999999999, -512.10000000000002}, {-1782.9000000000001, 20.899999999999999, -419.5}, {-1748.0999999999999, 20.899999999999999, -351.69999999999999}, {-1690.8, 21, -300.10000000000002}, {-1527.5999999999999, 25.300000000000001, -87.599999999999994}, {-1492.2, 25.300000000000001, 72.400000000000006}, {-1490.8, 21.800000000000001, 231.80000000000001}, {-1486.3, 17.800000000000001, 334.5}, {-1491.3, 15.4, 430.30000000000001}, {-1486.0999999999999, 15.4, 535.10000000000002}, {-1489, 15.4, 597.20000000000005}}}, {Name = "Jewelry Store > Large Parking", Host = "Jewelry Store", Last = "Large Parking", Points = {{54.5, 15.6, 1354.9000000000001}, {7.4000000000000004, 15.300000000000001, 1365.8}, {-159.80000000000001, 15.300000000000001, 1385.8}}}}
  _o4706.Edges = {{From = "Prison Exit", To = "Donut Store", Shared = "Prison Exit > Mountain 4-Way", Points = {{170.90000000000001, 17.300000000000001, -1589.4000000000001}}}, {From = "Power Plant", To = "Jewelry Store", Points = {{568.70000000000005, 33.100000000000001, 2558}, {482.89999999999998, 30.5, 2179.5999999999999}, {461.5, 31.399999999999999, 2076.6999999999998}, {441.80000000000001, 23.399999999999999, 1982.2}, {422, 16.5, 1887.3}, {402.30000000000001, 14.4, 1792.4000000000001}, {324, 15.300000000000001, 1416}, {316, 15.300000000000001, 1404}, {88, 15.300000000000001, 1356}}}, {From = "Prison Exit", To = "Jewelry Store", Shared = "Prison Exit > City 4-Way", Points = {{40.5, 15.300000000000001, 1114.5}}}, {From = "Prison Exit", To = "Bridge", Shared = "Prison Exit > Sidewalk", Points = {{-1475.5999999999999, 15.4, 660.70000000000005}, {-1455.9000000000001, 15.4, 778.5}, {-1427.5, 17.100000000000001, 886.29999999999995}, {-1371.3, 29.5, 1135.8}, {-1340.3, 32.100000000000001, 1257.3}, {-1328.3, 33.799999999999997, 1460.3}}}, {From = "Prison Exit", To = "Museum", Shared = "Prison Exit > City 4-Way", Points = {{100.3, 15.300000000000001, 1073.5}, {306.30000000000001, 19.600000000000001, 1058.7}, {402.39999999999998, 26.300000000000001, 1052.5999999999999}, {549.70000000000005, 36.600000000000001, 1050.0999999999999}, {657.20000000000005, 41.700000000000003, 1032.7}, {739.60000000000002, 41.700000000000003, 1013.2}, {856.89999999999998, 42.100000000000001, 971.39999999999998}, {962.29999999999995, 78, 1017.2}, {990.79999999999995, 83.900000000000006, 1029.5}, {1017.5, 104.5, 1051.3}, {1018.9, 102.5, 1076.7}}}, {From = "Prison Exit", To = "Gas Station", Shared = "Prison Exit > Sidewalk", Points = {{-1528.2, 15.4, 601.39999999999998}, {-1547.3, 15.4, 622}, {-1556.5, 15.4, 639.89999999999998}, {-1562.5999999999999, 15.4, 656.70000000000005}, {-1569.2, 15.4, 677.39999999999998}, {-1569.7, 15.4, 699}}}, {From = "Prison Exit", To = "Volcano Road", Shared = "Prison Exit > Mountain 4-Way", Points = {{236.90000000000001, 16.199999999999999, -1602}, {295.39999999999998, 16.199999999999999, -1582.4000000000001}, {470.10000000000002, 16.199999999999999, -1534.4000000000001}, {591.79999999999995, 16.199999999999999, -1495.4000000000001}, {725.79999999999995, 16.199999999999999, -1454.2}, {862.20000000000005, 15.300000000000001, -1436}, {985.39999999999998, 15.300000000000001, -1440.7}, {1108.5999999999999, 19.100000000000001, -1452.7}, {1208.8, 22.5, -1439.2}, {1294.7, 25.300000000000001, -1417}, {1372.4000000000001, 28, -1419.9000000000001}, {1444.5, 30.600000000000001, -1442.0999999999999}, {1498.5, 32.600000000000001, -1466.9000000000001}, {1558.9000000000001, 34, -1476.5}}}, {From = "Prison Exit", To = "Bank", Shared = "Prison Exit > City 4-Way", Points = {{4.2000000000000002, 15.300000000000001, 1015.2}, {-7.7000000000000002, 15.300000000000001, 933.60000000000002}, {-17.899999999999999, 15.300000000000001, 854}, {-20.800000000000001, 15.300000000000001, 809.5}, {-21.800000000000001, 15.300000000000001, 779.79999999999995}}}, {From = "Museum", To = "Railtracks", Points = {{1174.8, 101.5, 1130.2}, {1195.8, 102, 1090.7}, {1242.8, 76.700000000000003, 1011.7}, {1290.9000000000001, 78, 932.29999999999995}, {1317.9000000000001, 96.900000000000006, 859.60000000000002}, {1324.8, 98, 841.10000000000002}, {1334, 96.900000000000006, 815}, {1359.5999999999999, 54.799999999999997, 742}, {1380.8, 68.400000000000006, 702.39999999999998}, {1399.2, 68.5, 667.79999999999995}, {1407.2, 67.799999999999997, 648.20000000000005}, {1433.7, 35.299999999999997, 583.89999999999998}, {1429.4000000000001, 21.800000000000001, 526.70000000000005}}}, {From = "Volcano Road", To = "Volcano Base", Points = {{1656.8, 35.700000000000003, -1498.5999999999999}, {1699.5, 36.5, -1518.0999999999999}, {1720.5, 37.200000000000003, -1543}, {1729.2, 37.399999999999999, -1569.5}, {1731.9000000000001, 36.799999999999997, -1596.3}, {1728.5, 36.799999999999997, -1627.5999999999999}, {1720.4000000000001, 37.100000000000001, -1659.8}, {1712.0999999999999, 37.100000000000001, -1688.7}, {1706.4000000000001, 37.100000000000001, -1706.7, Door = true}, {1687.3, 37.100000000000001, -1762.0999999999999}, {1681.0999999999999, 37.100000000000001, -1799.0999999999999}, {1677.5999999999999, 37.100000000000001, -1846}, {1677.7, 37.100000000000001, -1899.9000000000001}, {1682.3, 37.100000000000001, -1939.3}, {1687.5, 37.100000000000001, -1972.0999999999999}, {1739.4000000000001, 37.100000000000001, -2013.2}}}, {From = "Jewelry Store", To = "City Base", Shared = "Jewelry Store > Large Parking", Points = {{-165.5, 15.300000000000001, 1439.8}, {-168.19999999999999, 15.300000000000001, 1504}, {-173.90000000000001, 15.300000000000001, 1560.4000000000001}, {-180.40000000000001, 15.300000000000001, 1596.3}, {-198.69999999999999, 32.899999999999999, 1586.2}, {-222.69999999999999, 33.100000000000001, 1580}, {-235.59999999999999, 35.799999999999997, 1600.3}, {-248.59999999999999, 15.300000000000001, 1620.5999999999999}, {-288.80000000000001, 15.300000000000001, 1611.0999999999999}, {-315.39999999999998, 15.300000000000001, 1604.9000000000001}, {-345.60000000000002, 15.300000000000001, 1597.8}}}, {From = "Power Plant", To = "Railtracks", Points = {{589.5, 33.100000000000001, 2578.0999999999999}, {620.79999999999995, 33.399999999999999, 2501}, {632.20000000000005, 33.799999999999997, 2448.5}, {721.39999999999998, 41.799999999999997, 2340.9000000000001}, {793.79999999999995, 48.899999999999999, 2269.0999999999999}, {883.89999999999998, 58, 2176.6999999999998}, {1006.8, 70.299999999999997, 2049.9000000000001}, {1127.5, 82.599999999999994, 1922.9000000000001}, {1264.5999999999999, 89, 1773.4000000000001}, {1373.5999999999999, 83.599999999999994, 1654.3}, {1523.4000000000001, 75.400000000000006, 1498.5}, {1651.5999999999999, 69.799999999999997, 1400.0999999999999}, {1777.0999999999999, 69.099999999999994, 1224.3}, {1787.8, 69.099999999999994, 1153.4000000000001}, {1722, 68.799999999999997, 893.29999999999995}, {1702, 69.5, 835.29999999999995}, {1683.4000000000001, 70, 781.79999999999995}, {1666, 68.700000000000003, 733.70000000000005}, {1649.5999999999999, 69.599999999999994, 685.79999999999995}, {1650.9000000000001, 46.899999999999999, 661}, {1660.0999999999999, 45.700000000000003, 644.89999999999998}, {1606.0999999999999, 16.899999999999999, 590.89999999999998}, {1552.0999999999999, 15, 536.89999999999998}}}, {From = "Railtracks", To = "Volcano Road", Points = {{1431.2, 15.300000000000001, 333.19999999999999}, {1449.0999999999999, 15.300000000000001, 254.30000000000001}, {1467.9000000000001, 15.300000000000001, 171.30000000000001}, {1483, 15.300000000000001, 78.299999999999997}, {1481.8, 15.300000000000001, -10.1}, {1470.5999999999999, 15.300000000000001, -98.5}, {1446, 15.300000000000001, -175.90000000000001}, {1425.8, 15.300000000000001, -257.10000000000002}, {1385.7, 15.300000000000001, -458.39999999999998}, {1401, 15.300000000000001, -540.29999999999995}, {1434.4000000000001, 15.300000000000001, -619.10000000000002}, {1522.7, 29.100000000000001, -766.70000000000005}, {1596.5999999999999, 33.200000000000003, -944.5}, {1604.2, 34.200000000000003, -1040.2}, {1611.7, 34, -1123.8}, {1611.5, 34, -1209.7}, {1615.5, 34, -1292.9000000000001}}}, {From = "Jewelry Store", To = "Bridge", Shared = "Jewelry Store > Large Parking", Points = {{-214.5, 15.300000000000001, 1379.5999999999999}, {-323, 15.300000000000001, 1386.2}, {-448.10000000000002, 16.899999999999999, 1384.2}, {-575.60000000000002, 21.600000000000001, 1381.8}, {-728.89999999999998, 26.600000000000001, 1378.5999999999999}, {-846.29999999999995, 29.5, 1384.2}, {-928.79999999999995, 29.199999999999999, 1406.2}, {-998.39999999999998, 29.199999999999999, 1432.7}, {-1056, 30.600000000000001, 1458.4000000000001}, {-1108.7, 29.399999999999999, 1482.4000000000001}, {-1153.5999999999999, 30.5, 1503.0999999999999}, {-1197, 31.800000000000001, 1517}, {-1231.7, 32.600000000000001, 1523}, {-1265.2, 33.299999999999997, 1524.3}, {-1301.8, 34.899999999999999, 1522.2}}}, {From = "Bridge", To = "Cargo Plane Turn", Points = {{-1374.0999999999999, 40.100000000000001, 1614.3}, {-1404.8, 47, 1746.0999999999999}, {-1432.4000000000001, 52.5, 1853.5}, {-1443.7, 57.600000000000001, 1963.2}, {-1431.4000000000001, 59.200000000000003, 2065.1999999999998}, {-1419.4000000000001, 60.200000000000003, 2165.3000000000002}, {-1409.2, 56.100000000000001, 2281.5}, {-1383.7, 51.899999999999999, 2406.1999999999998}, {-1353.3, 48.899999999999999, 2511.4000000000001}}}, {From = "Bank", To = "Tomb", Points = {{65.799999999999997, 15.300000000000001, 760.79999999999995}, {167.09999999999999, 15.300000000000001, 766.89999999999998}, {271.39999999999998, 15.300000000000001, 770}, {365, 15.300000000000001, 772.70000000000005}, {459.19999999999999, 15.300000000000001, 775.5}, {539.39999999999998, 15.300000000000001, 777.79999999999995}, {606.79999999999995, 15.300000000000001, 772.5}, {677.39999999999998, 15.300000000000001, 755.29999999999995}, {737.70000000000005, 15.300000000000001, 736}, {776.60000000000002, 14.9, 710.10000000000002}, {776, 17.100000000000001, 675.39999999999998}, {753.79999999999995, 18, 596.39999999999998}, {748.70000000000005, 18, 526.70000000000005}, {773.10000000000002, 18, 462.60000000000002}, {803.5, 17.199999999999999, 417}, {817.60000000000002, 16.800000000000001, 366.69999999999999}, {828.60000000000002, 16.800000000000001, 294.80000000000001}, {846.10000000000002, 18.100000000000001, 174.90000000000001}, {861.60000000000002, 18, 45.899999999999999}, {844.89999999999998, 19.399999999999999, -66.599999999999994}, {827.39999999999998, 22, -165.80000000000001}, {813.60000000000002, 22, -242.09999999999999}, {803.79999999999995, 22, -297.5}, {787.10000000000002, 22, -355.10000000000002}, {762.29999999999995, 22, -398.10000000000002}, {734.70000000000005, 21.800000000000001, -424.80000000000001}, {699.20000000000005, 20.199999999999999, -447.30000000000001}, {656.5, 18, -464.80000000000001}}}, {From = "Prison Exit", To = "Crown Jewel", Points = {{-998, 16.100000000000001, -1438.5999999999999}, {-970.10000000000002, 16.899999999999999, -1485.5}, {-950, 18.199999999999999, -1533.8}, {-926.60000000000002, 22.300000000000001, -1592.4000000000001}, {-908.29999999999995, 29.100000000000001, -1652.5}, {-889.20000000000005, 37, -1721.4000000000001}, {-873.5, 42, -1764}, {-857.39999999999998, 46.799999999999997, -1803.5}, {-841.10000000000002, 51.5, -1843}, {-826.20000000000005, 54.299999999999997, -1883.0999999999999}, {-813.79999999999995, 57, -1928.5}, {-803.89999999999998, 58.700000000000003, -1968.4000000000001}, {-784.70000000000005, 59.299999999999997, -2007.9000000000001}, {-760.5, 60.100000000000001, -2066}, {-742.79999999999995, 58.799999999999997, -2112.1999999999998}, {-712.20000000000005, 54.5, -2187.3000000000002}, {-686.39999999999998, 51, -2248.9000000000001}, {-658.10000000000002, 47.299999999999997, -2313.4000000000001}, {-633.29999999999995, 45.600000000000001, -2364.8000000000002}, {-613.5, 44.799999999999997, -2405.4000000000001}, {-594.10000000000002, 44.799999999999997, -2440.8000000000002}, {-571.79999999999995, 44.799999999999997, -2478.4000000000001}, {-554.39999999999998, 44.799999999999997, -2507.6999999999998}, {-543.39999999999998, 44.799999999999997, -2526.0999999999999}, {-517.89999999999998, 44.799999999999997, -2560.4000000000001}, {-498.69999999999999, 44.5, -2583.5999999999999}, {-462.5, 43.5, -2627.4000000000001}, {-432.39999999999998, 42.600000000000001, -2663.8000000000002}, {-393.39999999999998, 41.600000000000001, -2712}, {-349, 40.200000000000003, -2775}, {-304.30000000000001, 38.799999999999997, -2840.1999999999998}, {-243.80000000000001, 37, -2928.5}, {-190.90000000000001, 35.399999999999999, -3005.8000000000002}, {-145.40000000000001, 35.399999999999999, -3072.4000000000001}, {-99.400000000000006, 35.399999999999999, -3139.6999999999998}, {-71.5, 35.399999999999999, -3180.4000000000001}, {-12.800000000000001, 32.700000000000003, -3246.6999999999998}, {32.399999999999999, 28.899999999999999, -3283.3000000000002}, {237.40000000000001, 20.800000000000001, -3464.6999999999998}, {442.39999999999998, 20.5, -3646.0999999999999}, {520.10000000000002, 20.5, -3681.5}, {615, 20.5, -3703.5999999999999}, {714.5, 20.5, -3724}, {806.39999999999998, 20.100000000000001, -3745.5}, {936.89999999999998, 20.5, -3783.5}, {974.10000000000002, 20.5, -3786.9000000000001}}}, {From = "Crown Jewel", To = "Volcano Base", Points = {{965.5, 20.800000000000001, -3751.9000000000001}, {936, 20.5, -3695.9000000000001}, {946.39999999999998, 20.5, -3640.0999999999999}, {985.20000000000005, 20.5, -3594.6999999999998}, {1071.0999999999999, 20.5, -3518.8000000000002}, {1167.5999999999999, 20.5, -3443}, {1247.2, 20.5, -3402.8000000000002}, {1326.7, 20.5, -3372.0999999999999}, {1399.5, 20.5, -3342.5}, {1472.0999999999999, 20.5, -3318.9000000000001}, {1520.4000000000001, 20.5, -3215.4000000000001}, {1584.4000000000001, 20.100000000000001, -3084.6999999999998}, {1720.5, 20.300000000000001, -3001.5999999999999}, {1738.2, 20.699999999999999, -2949.3000000000002}, {1738.4000000000001, 23.100000000000001, -2915.9000000000001, Door = true}, {1735, 25, -2866.8000000000002}, {1729, 25.899999999999999, -2817.5999999999999}, {1722.4000000000001, 26.600000000000001, -2780}, {1711.7, 27.100000000000001, -2749.3000000000002}, {1693.7, 28, -2699.1999999999998}, {1679.5999999999999, 29.100000000000001, -2636.9000000000001}, {1669.7, 30.5, -2557.1999999999998}, {1673.3, 31.5, -2499.5}, {1682.2, 32.5, -2448}, {1693.4000000000001, 34.399999999999999, -2395.1999999999998}, {1700.3, 35.5, -2362.4000000000001}, {1709.4000000000001, 37.100000000000001, -2318.5999999999999}, {1716.4000000000001, 37.100000000000001, -2267.6999999999998}, {1716.9000000000001, 37.100000000000001, -2219.5999999999999}, {1715.0999999999999, 37, -2166.3000000000002}, {1718.5999999999999, 37.100000000000001, -2126.9000000000001}, {1730.2, 37.100000000000001, -2093.3000000000002}, {1742.8, 37.100000000000001, -2069.9000000000001}, {1755.5999999999999, 37.100000000000001, -2049.1999999999998}}}, {From = "Crown Jewel", To = "Grocery Store", Points = {{1014, 20.5, -3813.3000000000002}, {1031.4000000000001, 20.5, -3829.0999999999999}, {1064.3, 20.5, -3837.4000000000001}, {1110.8, 20.5, -3813.1999999999998}, {1166.5, 20.5, -3753.3000000000002}, {1239.5999999999999, 20.5, -3679.1999999999998}, {1294.8, 20.5, -3626.4000000000001}, {1344, 20.5, -3579.3000000000002}, {1382, 20.5, -3563.3000000000002}, {1403.0999999999999, 20.899999999999999, -3610.0999999999999}, {1403.5999999999999, 20.5, -3670.6999999999998}, {1403.9000000000001, 20.5, -3728.9000000000001}, {1404.2, 20.5, -3790.3000000000002}, {1402.7, 20.5, -3853.6999999999998}, {1399.4000000000001, 20.5, -3908.3000000000002}, {1397.9000000000001, 20.5, -3960.5999999999999}, {1397.9000000000001, 20.5, -4003.0999999999999}, {1397.8, 20.5, -4041}, {1397.8, 20.5, -4075.5999999999999}, {1397.8, 20.5, -4122.6000000000004}, {1397.7, 20.5, -4166.1000000000004}, {1432.8, 23.699999999999999, -4183.6999999999998}, {1473.3, 20.5, -4178.3000000000002}, {1503.7, 20.5, -4173}, {1544.4000000000001, 20.5, -4169.8999999999996}}}, {From = "Cargo Plane Turn", To = "Power Plant", Points = {{-1149.9000000000001, 46.899999999999999, 2672}, {-1002.4, 52.299999999999997, 2722}, {-676.70000000000005, 67.799999999999997, 2789.0999999999999}, {-567.20000000000005, 71.299999999999997, 2809.4000000000001}, {-453.60000000000002, 73.299999999999997, 2824.9000000000001}, {-329.69999999999999, 72.5, 2841.1999999999998}, {-195.19999999999999, 69.700000000000003, 2851.4000000000001}, {-69.900000000000006, 66, 2853.8000000000002}, {77.400000000000006, 60.600000000000001, 2828.5999999999999}, {212, 54.399999999999999, 2778.0999999999999}, {348.19999999999999, 46.700000000000003, 2699.3000000000002}, {472.5, 40.100000000000001, 2650}, {518, 33.100000000000001, 2645.9000000000001}}}, {From = "Cargo Plane Turn", To = "Cargo Plane", Points = {}}}
  _o4706.Robberies = {["Bank"] = {Return = true, Leave = "Bank Layout", {27.800000000000001, 15.6, 791.70000000000005}, {30, 15.9, 811.10000000000002}, {32.299999999999997, 16.199999999999999, 831}, {34.600000000000001, 16.5, 850.89999999999998}, {36.899999999999999, 16.899999999999999, 870.70000000000005}, {40.5, 17.199999999999999, 890.60000000000002, Note = "must have keycard to rob bank, check before attempting to rob bank"}, {41.700000000000003, 17.300000000000001, 897.5}, {43.299999999999997, 15.6, 908.20000000000005}}, ["Bank 04Remastered"] = {Return = true, {53.700000000000003, 16, 920.79999999999995}, {98.700000000000003, -1, 916.5}, {91.299999999999997, -1, 881.70000000000005}, {27.899999999999999, -1, 886.79999999999995, Rob = true, Note = "touch the vault, back off 8 studs, wait for the blast"}, {14.4, -1.8999999999999999, 887.79999999999995, Rob = true, Note = "stand in the gold room until the bag is full"}}, ["Crown Jewel"] = {Return = true, Leave = "Crown Jewel Security", {1003.4, 20.5, -3798.1999999999998}, {1008.3, 20.600000000000001, -3793.8000000000002}, {1014.9, 20.800000000000001, -3793.1999999999998}, {1023, 20.800000000000001, -3780.3000000000002}, {1037.7, 20.800000000000001, -3758.6999999999998}, {1057.9000000000001, 19.899999999999999, -3733.6999999999998}, {1070, 19.899999999999999, -3706.5}, {1067.4000000000001, 19.899999999999999, -3665.4000000000001}, {1081.9000000000001, 21.899999999999999, -3635.5999999999999}, {1112.5, 21.899999999999999, -3599.8000000000002}, {1144.8, 21.399999999999999, -3567.1999999999998}, {1156.5999999999999, 20.899999999999999, -3563.9000000000001}, {1173.7, 20.899999999999999, -3576.1999999999998, Rob = true, Note = "Input the casino code to unlock the door"}, {1177.8, 20.899999999999999, -3572.8000000000002}, {1184.8, 20.800000000000001, -3580.0999999999999}, {1172.5, 20.800000000000001, -3649.8000000000002, CallElevator = true}, {1180.5999999999999, 20.899999999999999, -3657.5999999999999, Elevator = "Security"}}, ["Crown Jewel Security"] = {Leave = "Crown Jewel Vault", {1180.5999999999999, 72.400000000000006, -3657.8000000000002, Elevator = "Vaults"}, {1169.0999999999999, 72.400000000000006, -3646, CallElevator = true}, {1103.0999999999999, 72.400000000000006, -3648.6999999999998}, {1085.4000000000001, 70.5, -3631}, {1093.0999999999999, 70.5, -3625.5999999999999}, {1092.7, 74, -3626, Note = "dot before computers"}, {1108.4000000000001, 74, -3610.3000000000002, Rob = true}, {1134, 74, -3584, Rob = true}, {1113.8, 74.099999999999994, -3564.1999999999998, Rob = true}, {1131.9000000000001, 74.099999999999994, -3546.1999999999998, Rob = true}, {1140.5, 74.099999999999994, -3537.8000000000002, Rob = true}, {1096.5, 74, -3582.5999999999999, Rob = true}, {1089.5, 74, -3589.5, Rob = true}, {1076.2, 74, -3602, Rob = true}, {1058.7, 74, -3619.1999999999998, Rob = true}, {1048.9000000000001, 74, -3628.9000000000001, Rob = true}, {1034.0999999999999, 74, -3643.4000000000001, Rob = true}, {1009.5, 74, -3667.5999999999999, Rob = true, GoTo = 6, Note = "Last computer, skip to dot after this dot if hacked computer found"}}, ["Crown Jewel Vault"] = {Return = true, {1181, -73.400000000000006, -3657.3000000000002}, {1179.5, -73.5, -3655.9000000000001}, {1178, -73.700000000000003, -3654.5}, {1176.5999999999999, -73.700000000000003, -3653.1999999999998}, {1175.2, -73.599999999999994, -3651.9000000000001}, {1173.8, -73.599999999999994, -3650.5}, {1172.4000000000001, -73.599999999999994, -3649.1999999999998}, {1188.7, -74.700000000000003, -3628.0999999999999, Rob = true, Note = "break glass"}, {1194, -74.900000000000006, -3622.5999999999999}, {1179.5, -75.5, -3601.3000000000002}, {1168.9000000000001, -76.299999999999997, -3585.9000000000001}, {1153.4000000000001, -76.299999999999997, -3569.5999999999999}, {1135.5999999999999, -76.299999999999997, -3560.9000000000001}, {1123.5, -76.299999999999997, -3564.3000000000002}, {1110.2, -76.299999999999997, -3574.5999999999999}, {1097.4000000000001, -76.299999999999997, -3571.4000000000001}, {1087.9000000000001, -76.299999999999997, -3561.9000000000001}, {1073, -76.099999999999994, -3547.0999999999999}, {1061.4000000000001, -76.099999999999994, -3529.6999999999998}, {1051.3, -76.099999999999994, -3510}, {1045.5, -76.099999999999994, -3489.0999999999999}, {1042.8, -76.099999999999994, -3466.3000000000002}, {1045.8, -76.099999999999994, -3445}, {1053.3, -76.099999999999994, -3424.4000000000001}, {1062.2, -76, -3406.8000000000002}, {1072.7, -76, -3388.5999999999999}, {1079.0999999999999, -75.099999999999994, -3377, Rob = true, Note = "crack the safe, then move to the side"}, {1085.0999999999999, -74.799999999999997, -3366.1999999999998}, {1091.5, -76, -3353.6999999999998}, {1110, -76, -3315, Rob = true, Note = "collect the cash around the crown"}, {1078.0999999999999, -75.599999999999994, -3261.4000000000001, Rob = true, Note = "crack the slider if the bag is not full"}, {1074, -76.299999999999997, -3237, Rob = true, Note = "collect"}, {1078.0999999999999, -75.599999999999994, -3261.4000000000001}, {1140.7, -75.599999999999994, -3250.9000000000001, Rob = true, Note = "crack the slider if the bag is not full"}, {1153, -76.299999999999997, -3238, Rob = true, Note = "collect"}, {1140.7, -75.599999999999994, -3250.9000000000001}, {1181.0999999999999, -75.599999999999994, -3299.6999999999998, Rob = true, Note = "crack the slider if the bag is not full"}, {1201, -76.299999999999997, -3297, Rob = true, Note = "collect"}, {1181.0999999999999, -75.599999999999994, -3299.6999999999998}}, ["Donut Store"] = {Return = true, {112, 20.199999999999999, -1596.4000000000001}, {108.90000000000001, 21, -1585}, {78.200000000000003, 19.199999999999999, -1594.3}}, ["Gas Station"] = {Return = true, {-1577.9000000000001, 15.5, 708.5, Wait = 0.29999999999999999}, {-1583.2, 15.5, 708.70000000000005}, {-1597.4000000000001, 15.5, 708.79999999999995}, {-1599.9000000000001, 15.5, 684.39999999999998}}, ["Grocery Store"] = {Return = true, {1568.2, 20.899999999999999, -4175.6000000000004}, {1568, 20.899999999999999, -4196}, {1561.4000000000001, 20.899999999999999, -4212.3000000000002}, {1537.0999999999999, 20.899999999999999, -4216.8999999999996}, {1522.0999999999999, 20.899999999999999, -4227}, {1488.5999999999999, 20.899999999999999, -4228.1000000000004}, {1482.7, 20.899999999999999, -4222.3000000000002}}, ["Jewelry Leave"] = {{117, 15.5, 1278.4000000000001}, {121.8, 15.300000000000001, 1276.8}, {137, 21.5, 1275.2}, {151.19999999999999, 24.5, 1273.3}, {152.09999999999999, 25.600000000000001, 1282}, {155.30000000000001, 33.100000000000001, 1301.7}, {158.30000000000001, 40.200000000000003, 1320.2}, {161.30000000000001, 42.799999999999997, 1338.7}, {147, 45.299999999999997, 1340.0999999999999}, {125.8, 45.200000000000003, 1342}, {116.5, 44.899999999999999, 1289.7}, {110.09999999999999, 41.299999999999997, 1284.4000000000001}, {115, 40.700000000000003, 1278.2}, {121.2, 41.299999999999997, 1277}, {127.40000000000001, 43.799999999999997, 1275.7}, {145.5, 49.600000000000001, 1272}, {149.69999999999999, 49.700000000000003, 1276.9000000000001}, {158.30000000000001, 67.5, 1324.5999999999999}, {161.59999999999999, 67.700000000000003, 1338.7}, {147.59999999999999, 69.900000000000006, 1340.2}, {122.7, 70.700000000000003, 1342.4000000000001}, {116.8, 71.299999999999997, 1322.0999999999999}, {107.8, 71.799999999999997, 1302.9000000000001}, {111.8, 72.400000000000006, 1284.8}, {113.7, 67.900000000000006, 1278.7}, {123.5, 68, 1277.7}, {142.59999999999999, 73.900000000000006, 1274.3}, {149.80000000000001, 75, 1273}, {150.80000000000001, 75.099999999999994, 1277.8}, {160.30000000000001, 93.599999999999994, 1325.5999999999999}, {163, 93.599999999999994, 1339.3}, {131.09999999999999, 92.700000000000003, 1339.5999999999999}, {123.5, 111.3, 1289.7}, {118.3, 111.09999999999999, 1290.5999999999999, Wait = 0.29999999999999999}, {110.09999999999999, 111, 1291.4000000000001}, {100.40000000000001, 111, 1318.7}, {97.599999999999994, 116.3, 1320.3}, {90.299999999999997, 114.8, 1324.7}, {83, 113.8, 1329}, {70.900000000000006, 111.8, 1336.2}, {58.899999999999999, 109.8, 1343.5}, {46.799999999999997, 107.8, 1350.7}, {34.700000000000003, 105.8, 1357.9000000000001}, {22.699999999999999, 103.8, 1365.2}, {10.6, 101.8, 1372.4000000000001}, {-1.5, 99.799999999999997, 1379.7}, {-13.6, 97.900000000000006, 1386.9000000000001}, {-25.600000000000001, 95.900000000000006, 1394.0999999999999}, {-37.700000000000003, 93.900000000000006, 1401.4000000000001}, {-49.799999999999997, 91.900000000000006, 1408.5999999999999}, {-61.799999999999997, 89.900000000000006, 1415.9000000000001}, {-73.900000000000006, 87.900000000000006, 1423.0999999999999}, {-86, 85.900000000000006, 1430.3}, {-98, 83.900000000000006, 1437.5999999999999}, {-110.09999999999999, 81.900000000000006, 1444.8}, {-122.2, 79.900000000000006, 1452}, {-134.19999999999999, 77.900000000000006, 1459.3}, {-146.30000000000001, 75.900000000000006, 1466.5}, {-158.40000000000001, 73.900000000000006, 1473.8}, {-170.40000000000001, 71.900000000000006, 1481}, {-182.5, 69.900000000000006, 1488.2}, {-194.59999999999999, 67.900000000000006, 1495.5}, {-206.69999999999999, 65.900000000000006, 1502.7}, {-218.69999999999999, 64, 1509.9000000000001}, {-230.80000000000001, 62, 1517.2}, {-242.90000000000001, 60, 1524.4000000000001}, {-254.90000000000001, 58, 1531.5999999999999}, {-267, 56, 1538.9000000000001}, {-279.10000000000002, 54, 1546.0999999999999}, {-291.10000000000002, 52, 1553.4000000000001}, {-303.19999999999999, 50, 1560.5999999999999}, {-295.5, 33.399999999999999, 1577.8}, {-287.5, 34.100000000000001, 1587}, {-287.39999999999998, 15.300000000000001, 1597.4000000000001}}, ["Jewelry Store Left"] = {Leave = "Jewelry Leave", {91.200000000000003, 15.6, 1306.8, Window = true}, {95.400000000000006, 14.1, 1306.5999999999999}, {105, 15.6, 1304.4000000000001}, {98.5, 15.5, 1284.3, Rob = true}, {100.90000000000001, 15.5, 1281.4000000000001, Rob = true}, {104.90000000000001, 15.5, 1283.3, Rob = true}, {106.2, 15.5, 1289.5, Rob = true}, {112.5, 15.5, 1297.9000000000001, Rob = true}, {127.2, 15.5, 1296.2, Rob = true}, {133.80000000000001, 15.5, 1294.9000000000001, Rob = true}, {141.30000000000001, 15.5, 1292.9000000000001, Rob = true}, {130.5, 15.5, 1300.4000000000001, Rob = true}, {124.40000000000001, 15.5, 1301.7, Rob = true}, {119.59999999999999, 15.5, 1302.9000000000001}, {120.59999999999999, 15.5, 1308.3, Rob = true}, {116.40000000000001, 15.5, 1309.5999999999999, Rob = true}, {116.7, 15.5, 1315.7, Rob = true}, {118.2, 15.5, 1321.3, Rob = true}, {119.3, 15.5, 1327.2, Rob = true}, {124.09999999999999, 15.5, 1326.4000000000001, Rob = true}, {122.59999999999999, 15.5, 1319.8}, {126.7, 15.5, 1320.0999999999999, Rob = true}, {125.8, 15.5, 1313.5, Rob = true}, {132.69999999999999, 15.5, 1312, Rob = true}, {133.40000000000001, 15.5, 1319.0999999999999, Rob = true}, {144.40000000000001, 15.5, 1304.8, Rob = true}, {145.40000000000001, 15.5, 1310.9000000000001, Rob = true}, {146.80000000000001, 15.5, 1317.3, Rob = true}, {147.80000000000001, 15.5, 1322.7, Rob = true}, {139.40000000000001, 15.5, 1324.4000000000001, Rob = true}, {140.80000000000001, 15.5, 1329.5999999999999}, {134.90000000000001, 15.5, 1330.5, Rob = true}, {129.30000000000001, 15.5, 1332, Rob = true}, {109.90000000000001, 15.5, 1340.5999999999999, Rob = true}, {107.8, 15.5, 1333.7, Rob = true}, {106.59999999999999, 15.5, 1326.5999999999999, Rob = true}, {101.5, 17.899999999999999, 1284.7}}, ["Jewelry Store Right"] = {Leave = "Jewelry Leave", {86, 15.300000000000001, 1355}, {143.69999999999999, 15.6, 1353, Window = true}, {140.80000000000001, 15.5, 1329.5999999999999}, {139.40000000000001, 15.5, 1324.4000000000001, Rob = true}, {134.90000000000001, 15.5, 1330.5, Rob = true}, {129.30000000000001, 15.5, 1332, Rob = true}, {124.09999999999999, 15.5, 1326.4000000000001, Rob = true}, {119.3, 15.5, 1327.2, Rob = true}, {109.90000000000001, 15.5, 1340.5999999999999, Rob = true}, {107.8, 15.5, 1333.7, Rob = true}, {106.59999999999999, 15.5, 1326.5999999999999, Rob = true}, {118.2, 15.5, 1321.3, Rob = true}, {122.59999999999999, 15.5, 1319.8}, {126.7, 15.5, 1320.0999999999999, Rob = true}, {125.8, 15.5, 1313.5, Rob = true}, {132.69999999999999, 15.5, 1312, Rob = true}, {133.40000000000001, 15.5, 1319.0999999999999, Rob = true}, {147.80000000000001, 15.5, 1322.7, Rob = true}, {146.80000000000001, 15.5, 1317.3, Rob = true}, {145.40000000000001, 15.5, 1310.9000000000001, Rob = true}, {144.40000000000001, 15.5, 1304.8, Rob = true}, {141.30000000000001, 15.5, 1292.9000000000001, Rob = true}, {133.80000000000001, 15.5, 1294.9000000000001, Rob = true}, {130.5, 15.5, 1300.4000000000001, Rob = true}, {127.2, 15.5, 1296.2, Rob = true}, {124.40000000000001, 15.5, 1301.7, Rob = true}, {119.59999999999999, 15.5, 1302.9000000000001}, {120.59999999999999, 15.5, 1308.3, Rob = true}, {116.7, 15.5, 1315.7, Rob = true}, {116.40000000000001, 15.5, 1309.5999999999999, Rob = true}, {112.5, 15.5, 1297.9000000000001, Rob = true}, {106.2, 15.5, 1289.5, Rob = true}, {98.5, 15.5, 1284.3, Rob = true}, {100.90000000000001, 15.5, 1281.4000000000001, Rob = true}, {104.90000000000001, 15.5, 1283.3, Rob = true}, {101.40000000000001, 17.5, 1284.7}}, ["Museum"] = {Return = true, {1134.0999999999999, 99.200000000000003, 1242.3}, {1134.7, 137.5, 1241.9000000000001}, {1114.3, 136.5, 1272.4000000000001}, {1081.5999999999999, 136.5, 1310.9000000000001}, {1079.7, 121.8, 1310.0999999999999}, {1093.9000000000001, 122.59999999999999, 1321.0999999999999}, {1086.7, 122.8, 1329.5999999999999}, {1093.9000000000001, 123.09999999999999, 1321.5999999999999}, {1073.8, 123.09999999999999, 1344.9000000000001}, {1061, 123.5, 1360.3}, {1056.5999999999999, 123.8, 1365.5, Rob = true}, {1073.2, 123.59999999999999, 1377.7, Rob = true}, {1084.9000000000001, 123.5, 1386.4000000000001, Rob = true}, {1098.2, 123.2, 1381.2, Rob = true}, {1113.5, 122.8, 1361.5, Rob = true}, {1083.4000000000001, 122.59999999999999, 1335.0999999999999}, {1099.7, 122.59999999999999, 1314.8}, {1099, 107.09999999999999, 1314.4000000000001}, {1089.9000000000001, 107.3, 1326.2}, {1133.2, 109.5, 1348.3}, {1173.0999999999999, 108.7, 1298}, {1116.8, 114.3, 1272}}, ["Power Plant"] = {{553, 33.100000000000001, 2661.1999999999998}, {557.79999999999995, 33.399999999999999, 2667, Rob = true, Note = "do the puzzle machine, make sure the UI appears because sometimes it doesnt"}, {550.60000000000002, 33.399999999999999, 2674.4000000000001}, {553.70000000000005, 39.700000000000003, 2677.9000000000001}, {558.70000000000005, 33.5, 2682.4000000000001}, {568.39999999999998, 33.5, 2691.5999999999999}, {582, 33.5, 2706.1999999999998}, {581.60000000000002, 25.899999999999999, 2705.8000000000002}, {582.39999999999998, -17.300000000000001, 2706.6999999999998}, {579.60000000000002, -17.199999999999999, 2703.5999999999999}, {576.70000000000005, -17.100000000000001, 2700.5}, {573.79999999999995, -17, 2697.4000000000001}, {571, -16.899999999999999, 2694.3000000000002}, {566.79999999999995, -17.100000000000001, 2690.0999999999999}, {562.70000000000005, -33.700000000000003, 2685.8000000000002}, {558.5, -17.5, 2681.5999999999999}, {554.29999999999995, -17.699999999999999, 2677.3000000000002}, {540.10000000000002, -18.399999999999999, 2663.0999999999999}, {530.89999999999998, -19.399999999999999, 2653.0999999999999}, {532.39999999999998, -27.699999999999999, 2651.5999999999999}, {536.79999999999995, -28.199999999999999, 2647.1999999999998}, {559.20000000000005, -30.899999999999999, 2625.3000000000002}, {572.5, -32.700000000000003, 2610.5999999999999}, {565.89999999999998, -31.199999999999999, 2589.0999999999999}, {564.79999999999995, -31.199999999999999, 2579.0999999999999}, {565.20000000000005, -31.199999999999999, 2568.4000000000001, Rob = true, Note = "this here is another puzzle, it will start the counter so make sure to do this one too."}, {593.39999999999998, -35.600000000000001, 2580}, {597, -35.399999999999999, 2581.4000000000001}, {600.60000000000002, -35.100000000000001, 2582.9000000000001}, {604.10000000000002, -34.899999999999999, 2584.4000000000001}, {607.70000000000005, -33.399999999999999, 2585.8000000000002}, {641.70000000000005, 4.2000000000000002, 2610.4000000000001}, {648.89999999999998, 4.0999999999999996, 2617.3000000000002}, {641.20000000000005, 10.6, 2633.0999999999999}, {621.5, 21.699999999999999, 2654.4000000000001}, {610.89999999999998, 26.399999999999999, 2662.1999999999998}, {610.10000000000002, 30, 2660.1999999999998}, {609.29999999999995, 33.600000000000001, 2658.1999999999998}, {603.70000000000005, 33.600000000000001, 2635.8000000000002, Wait = 0.29999999999999999}, {592.70000000000005, 33.399999999999999, 2623.6999999999998, Note = "power plant is finished, start going to the powerplant to railtracks point from here, all the way to volcano base to cashout."}}, ["Tomb"] = {{575.5, 18.100000000000001, -477.60000000000002}, {560.20000000000005, 26.899999999999999, -480.30000000000001}, {541.10000000000002, 22.800000000000001, -501.19999999999999}, {544, 22.800000000000001, -529.10000000000002}, {545.20000000000005, 23.399999999999999, -538.89999999999998}, {544.89999999999998, -62.399999999999999, -542, Wait = 10}, {542.10000000000002, -62.399999999999999, -521.60000000000002}, {541.29999999999995, -60.5, -514.5}, {528.89999999999998, -62, -410.39999999999998}, {528.39999999999998, -62.399999999999999, -403.80000000000001}, {524.5, -62.399999999999999, -370}, {525, -62.5, -343.10000000000002}, {531.29999999999995, -62.200000000000003, -325.10000000000002}, {538.79999999999995, -62.5, -311}, {546.10000000000002, -64.799999999999997, -298.69999999999999}, {563, -72.900000000000006, -273.5}, {578.29999999999995, -75, -254.09999999999999}, {594.20000000000005, -75.400000000000006, -239.5}, {609.79999999999995, -75.400000000000006, -232.19999999999999}, {625.70000000000005, -75.200000000000003, -228.69999999999999}, {638.79999999999995, -75.200000000000003, -226.80000000000001}, {650.10000000000002, -76.299999999999997, -225.40000000000001}, {659.39999999999998, -81.099999999999994, -230.69999999999999}, {668.70000000000005, -83.900000000000006, -237.59999999999999}, {681.89999999999998, -84.900000000000006, -241.40000000000001}, {708, -90.299999999999997, -205.5}, {792.89999999999998, -93.700000000000003, -200.80000000000001}, {800.39999999999998, -93.700000000000003, -205.40000000000001}, {814.79999999999995, -90.900000000000006, -204.5}, {829.5, -87.5, -203.09999999999999}, {835.60000000000002, -87.5, -202.59999999999999}, {930.39999999999998, -88.299999999999997, -191}, {939.29999999999995, -87.5, -190.09999999999999}, {945.79999999999995, -88, -189.40000000000001, Wait = 4}, {966.89999999999998, -88, -187.19999999999999, Wait = 4}, {977.20000000000005, -88, -186.19999999999999, Note = "Grab Diamond"}, {977.29999999999995, -88, -177.90000000000001, Rob = true}, {971.5, -88, -175.69999999999999, Rob = true}, {973.39999999999998, -88, -193.90000000000001, Rob = true}, {976.89999999999998, -88, -197.5, Rob = true}, {983.70000000000005, -88, -200.90000000000001, Rob = true}, {989.60000000000002, -88, -198.30000000000001, Rob = true}, {996.89999999999998, -88, -199.19999999999999, Rob = true}, {983.70000000000005, -88, -169.59999999999999, Rob = true}, {990.70000000000005, -88, -169.40000000000001, Rob = true}, {997.5, -88, -184.09999999999999, Wait = 5}, {1008.3, -88, -182.69999999999999}, {1012.6, -86.700000000000003, -180.5}, {1011.4, -87.700000000000003, -169.19999999999999}, {1010.9, -87.799999999999997, -160.09999999999999}, {1012.7, -87.700000000000003, -149.30000000000001}, {1025.7, -87.700000000000003, -137.30000000000001}, {1043.7, -87.799999999999997, -132.59999999999999}, {1059.8, -87.700000000000003, -138.59999999999999}, {1070.5999999999999, -87.799999999999997, -155.40000000000001}, {1070.2, -87.799999999999997, -173.19999999999999}, {1058.5999999999999, -87.700000000000003, -188.40000000000001}, {1042.7, -89.099999999999994, -195.30000000000001}, {1030.8, -95.099999999999994, -199.80000000000001}, {1021.8, -100.7, -203.40000000000001}, {1013.2, -106.09999999999999, -207}, {1005.8, -110.09999999999999, -210}, {997, -113.09999999999999, -213.40000000000001}, {987.29999999999995, -114.3, -217}, {976.10000000000002, -114.59999999999999, -221.30000000000001}, {958.5, -114.59999999999999, -227.90000000000001}, {941.60000000000002, -114.59999999999999, -232.59999999999999}, {927.20000000000005, -111.3, -236.69999999999999}, {916.70000000000005, -108.8, -239}, {904.39999999999998, -105.40000000000001, -241.40000000000001}, {893, -102, -243.09999999999999}, {880.79999999999995, -98.700000000000003, -245.5}, {868.39999999999998, -95.299999999999997, -248}, {856.60000000000002, -93.400000000000006, -250.19999999999999}, {846.29999999999995, -93, -252.30000000000001}, {836.60000000000002, -86.599999999999994, -254.19999999999999}, {832, -87.099999999999994, -255.5}, {829, -93.299999999999997, -255.40000000000001}, {797.79999999999995, -93.299999999999997, -261.30000000000001}, {785.70000000000005, -93.299999999999997, -263.60000000000002}, {777.20000000000005, -93.299999999999997, -265.30000000000001}, {766.29999999999995, -93.299999999999997, -267.39999999999998}, {755.89999999999998, -93.299999999999997, -269.30000000000001}, {744.79999999999995, -93.299999999999997, -271.39999999999998}, {733.20000000000005, -93, -274.19999999999999}, {722, -93.099999999999994, -278.69999999999999}, {710.89999999999998, -93.299999999999997, -286.80000000000001}, {699.29999999999995, -93.5, -288.60000000000002}, {685.89999999999998, -93.299999999999997, -286.80000000000001}, {676.39999999999998, -93.299999999999997, -286.10000000000002}, {665.79999999999995, -93.200000000000003, -285.19999999999999}, {655, -93.200000000000003, -284.5}, {643.5, -93.200000000000003, -283.69999999999999}, {633.29999999999995, -93.299999999999997, -283.10000000000002}, {623.39999999999998, -93.299999999999997, -282}, {611.79999999999995, -93.200000000000003, -279.19999999999999}, {601.29999999999995, -93, -275.5}, {592.20000000000005, -93.200000000000003, -272.10000000000002}, {582.70000000000005, -93.200000000000003, -266.5}, {573, -93.299999999999997, -259.39999999999998}, {565.10000000000002, -93.200000000000003, -252.59999999999999}, {557.39999999999998, -93.299999999999997, -244.09999999999999}, {551.29999999999995, -93.299999999999997, -235.69999999999999}, {545.89999999999998, -93.200000000000003, -225.90000000000001}, {542, -93.299999999999997, -216.5}, {538.70000000000005, -93.200000000000003, -206.19999999999999}, {536.5, -93.299999999999997, -196}, {535.5, -93.299999999999997, -185.59999999999999}, {535.20000000000005, -93.200000000000003, -174.90000000000001}, {536.29999999999995, -93.299999999999997, -165}, {538.5, -93.200000000000003, -155.59999999999999}, {541.10000000000002, -93.299999999999997, -147}, {541.60000000000002, -87.099999999999994, -144.40000000000001}, {544.39999999999998, -87, -138.30000000000001}, {545, -93.299999999999997, -137.69999999999999}, {548.70000000000005, -93.299999999999997, -128.09999999999999}, {552.39999999999998, -93.299999999999997, -120}, {556.5, -93.200000000000003, -110.5}, {560.60000000000002, -93.200000000000003, -101.5}, {565.29999999999995, -93.200000000000003, -91.099999999999994}, {569.5, -93.299999999999997, -81.599999999999994}, {573.29999999999995, -93.299999999999997, -72.5}, {578.20000000000005, -92.200000000000003, -61.5}, {583.10000000000002, -90, -50.700000000000003}, {587.20000000000005, -88.5, -41.899999999999999}, {590.29999999999995, -85.900000000000006, -35.100000000000001}, {592.70000000000005, -83.799999999999997, -29.800000000000001}, {595.79999999999995, -81.099999999999994, -23.100000000000001}, {598.79999999999995, -78.400000000000006, -16.5}, {601.70000000000005, -75.900000000000006, -10.1}, {604.39999999999998, -73.5, -4}, {608.10000000000002, -70.299999999999997, 3.7000000000000002}, {611.79999999999995, -67.200000000000003, 11.5}, {614.89999999999998, -64.400000000000006, 18.399999999999999}, {617.5, -62.100000000000001, 24.199999999999999}, {623.39999999999998, -60, 27.800000000000001}, {624.60000000000002, -57.799999999999997, 33.600000000000001}, {625.60000000000002, -54.299999999999997, 43.899999999999999}, {629.29999999999995, -51.200000000000003, 51.700000000000003}, {633, -47.899999999999999, 59.899999999999999}, {636.5, -44.700000000000003, 67.900000000000006}, {640.70000000000005, -40.899999999999999, 77.5}, {644.20000000000005, -37.799999999999997, 85.400000000000006}, {648.20000000000005, -34.299999999999997, 94.400000000000006}, {651.60000000000002, -31.199999999999999, 102.40000000000001}, {655.20000000000005, -27.699999999999999, 111.09999999999999}, {658.5, -24.800000000000001, 118.5}, {662.60000000000002, -22.600000000000001, 128}, {666.70000000000005, -20.800000000000001, 137.30000000000001}, {672.10000000000002, -19.300000000000001, 149.59999999999999}, {675.70000000000005, -19.300000000000001, 157.59999999999999}, {679.89999999999998, -19.300000000000001, 167.19999999999999}, {683, -19.199999999999999, 174.40000000000001}, {687.60000000000002, -19.199999999999999, 184.90000000000001}, {691.70000000000005, -19.199999999999999, 194.30000000000001}, {696, -19.199999999999999, 204.30000000000001}, {699.89999999999998, -19.100000000000001, 213.09999999999999}, {704.10000000000002, -19.199999999999999, 222.80000000000001}, {707.79999999999995, -19.300000000000001, 230.90000000000001}, {712.29999999999995, -19.300000000000001, 239.90000000000001}, {717.5, -19.300000000000001, 247.90000000000001}, {723.29999999999995, -19.199999999999999, 256.19999999999999}, {729.39999999999998, -19.300000000000001, 264.60000000000002}, {736.10000000000002, -19.199999999999999, 272.30000000000001}, {743.79999999999995, -19.199999999999999, 280}, {751.60000000000002, -19.199999999999999, 286.69999999999999}, {758.89999999999998, -19.199999999999999, 292.69999999999999}, {766.79999999999995, -19.300000000000001, 299.10000000000002}, {774.20000000000005, -19.300000000000001, 305.19999999999999}, {780.79999999999995, -19.199999999999999, 311}, {786.5, -19.300000000000001, 316.5}, {793.70000000000005, -19.199999999999999, 323.30000000000001}, {800.29999999999995, -19.199999999999999, 329.60000000000002}, {807.10000000000002, -19.300000000000001, 336.80000000000001}, {813.39999999999998, -19.199999999999999, 344.39999999999998}, {819.39999999999998, -19.199999999999999, 351.60000000000002}, {826.39999999999998, -19.300000000000001, 360.5}, {833, -19.199999999999999, 369.39999999999998}, {839, -19.300000000000001, 378.10000000000002}, {845, -19.199999999999999, 387.39999999999998}, {850.60000000000002, -19.100000000000001, 397.19999999999999}, {855.5, -19.300000000000001, 407.5}, {860, -19.199999999999999, 418.10000000000002}, {863.29999999999995, -19.300000000000001, 426.89999999999998}, {867.60000000000002, -19.199999999999999, 438.89999999999998}, {870.89999999999998, -19.199999999999999, 448.39999999999998}, {874.39999999999998, -19.300000000000001, 459.10000000000002}, {877.10000000000002, -19.199999999999999, 469.60000000000002}, {879.5, -19.300000000000001, 480}, {881.89999999999998, -19.199999999999999, 490.80000000000001}, {883.5, -19.199999999999999, 503}}}
  return _o4706
end
_o3831["Games/Jailbreak/Library/JailbreakLibrary.lua"] = function(...)
  local _o4707, _o4708 = {}, require("Games/Jailbreak/Library/JailbreakRoutes.lua")
  _o4707.SwapDelay = 0.20000000000000001
  _o4707.ModulePaths = {ItemSystem = {"Game", "ItemSystem", "ItemSystem"}, InventoryItemSystem = {"Inventory", "InventoryItemSystem"}, Gun = {"Game", "Item", "Gun"}, GunUtils = {"Game", "GunShop", "GunUtils"}, UI = {"Module", "UI"}, VehicleUtils = {"Vehicle", "VehicleUtils"}, DefaultActions = {"Game", "DefaultActions"}, Falling = {"Game", "Falling"}, TagUtils = {"Tag", "TagUtils"}, GamepassSystem = {"Gamepass", "GamepassSystem"}, GamepassUtils = {"Gamepass", "GamepassUtils"}, RobberyConsts = {"Robbery", "RobberyConsts"}, CharacterUtil = {"Game", "CharacterUtil"}, DuffelBagUtils = {"Game", "DuffelBag", "DuffelBagUtils"}, PuzzleFlow = {"Game", "Robbery", "PuzzleFlow"}, AppStore = {"App", "store"}, CargoPlaneShared = {"Game", "Robbery", "RobberyCargoPlaneShared"}}
  _o4707.VehicleMinSpeed = 100
  _o4707.VehicleRideHeight = 2.5
  _o4707.VehicleMaxSlope = 0.80000000000000004
  _o4707.RouteRange = 600
  _o4707.RouteMargin = 160
  _o4707.VehicleStepHeight = 6
  _o4707.VehicleAirborneHeight = 10
  _o4707.FootSpeed = 22
  _o4707.RobberyOrder = {"Bank", "Jewelry Store", "Museum", "Power Plant", "Passenger Train", "Cargo Train", "Cargo Ship", "Cargo Plane", "Gas Station", "Donut Store", "Grocery Store", "Money Truck", "Home Vault", "Tomb", "Crown Jewel", "Mansion", "Oil Rig"}
  _o4707.CriminalBases = {["City Base"] = Vector3.new(-293, 15, 1589), ["Volcano Base"] = Vector3.new(1771, 37, -2032)}
  _o4707.SmallStores = {["Gas Station"] = "STORE_GAS", ["Donut Store"] = "STORE_DONUT", ["Grocery Store"] = "STORE_GROCERY"}
  _o4707.RobberyPayouts = {["Jewelry Store"] = 4000, ["Gas Station"] = 1500, ["Donut Store"] = 750, ["Grocery Store"] = 1500, ["Power Plant"] = 5700, ["Bank"] = 5000, ["Cargo Plane"] = 4000}
  _o4707.RobberyDurations = {["Jewelry Store"] = 45, ["Gas Station"] = 20, ["Donut Store"] = 20, ["Grocery Store"] = 20, ["Power Plant"] = 150, ["Bank"] = 120, ["Cargo Plane"] = 90}
  _o4707.PathRobberies = {["Gas Station"] = true, ["Donut Store"] = true, ["Grocery Store"] = true, ["Power Plant"] = true, ["Jewelry Store"] = true, ["Bank"] = true}
  _o4707.RobberyVariants = {["Jewelry Store"] = {"Jewelry Store Left", "Jewelry Store Right"}}
  _o4707.RobberyLeaves = {["Jewelry Leave"] = "Jewelry Store", ["Crown Jewel Security"] = "Crown Jewel", ["Crown Jewel Vault"] = "Crown Jewel"}
  _o4707.PillarPaths = {["Jewelry Leave"] = true}
  _o4707.RobberyCashOut = {["Power Plant"] = "Volcano Base", ["Bank"] = "City Base"}
  local _o4709 = {}
  local function _o4710(_o4711, ...)
    local _o4712 = _o4711
    for _o4713, _o4714 in ipairs({...}) do
      _o4712 = _o4712 and _o4712:FindFirstChild(_o4714)
    end
    if not _o4712 or not _o4712:IsA("ModuleScript") then
      return nil
    end
    local _o4715, _o4716 = pcall(require, _o4712)
    return _o4715 and _o4716 or nil
  end
  local function _o4717(_o4718, _o4719)
    return _o4718 ~= nil and _o4719 ~= nil and (_o4718.inventoryItemValue == _o4719.obj or _o4718.__ClassName == tostring(_o4719.obj))
  end
  local _o4720
  local function _o4721(_o4722, _o4723)
    return ((_o4722 - _o4723) * Vector3.new(1, 0, 1)).Magnitude
  end
  local function _o4724()
    local _o4725, _o4726, _o4727, _o4728 = _o4708.Endpoints or {}, {}, {}, {}
    for _o4729, _o4730 in ipairs(_o4708.Shared or {}) do
      _o4726[_o4730.Name] = _o4730
    end
    local function _o4731(_o4732, _o4733, _o4734, _o4735)
      local _o4736 = {_o4734}
      table.move(_o4735, 1, #_o4735, #_o4736 + 1, _o4736)
      _o4736[#_o4736 + 1] = _o4725[_o4733]
      table.insert(_o4728, {From = _o4732, To = _o4733, Points = _o4736})
    end
    for _o4737, _o4738 in ipairs(_o4708.Edges) do
      local _o4739 = _o4726[_o4738.Shared]
      if _o4739 then
        local _o4740 = _o4739.Points[#_o4739.Points]
        if not _o4727[_o4739.Name] then
          _o4727[_o4739.Name] = true
          _o4731(_o4739.Host, _o4739.Last, _o4725[_o4739.Host], _o4739.Points)
        end
        _o4731(_o4739.Last, _o4738.To, _o4740 and {_o4740[1], _o4740[2], _o4740[3]}, _o4738.Points)
      else
        _o4731(_o4738.From, _o4738.To, _o4725[_o4738.From], _o4738.Points)
      end
    end
    return _o4728
  end
  local function _o4741(_o4742, _o4743)
    local _o4744, _o4745 = coroutine.running(), nil
    _o4745 = Services.RunService.Heartbeat:Connect(function(_o4746)
      if coroutine.status(_o4744) == "dead" then
        _o4745:Disconnect()
        if _o4743 then
          _o4743()
        end
        return
      end
      _o4742(_o4746)
    end)
    return _o4745
  end
  local function _o4747()
    if _o4720 then
      return _o4720
    end
    _o4720 = {}
    for _o4748, _o4749 in ipairs(_o4724()) do
      local _o4750 = false
      repeat
        local _o4751 = _o4749.Points
        if #_o4751 < 2 then
          _o4750 = true
          break
        end
        local _o4752, _o4753, _o4754, _o4755, _o4756 = {}, {}, {}, {}, {0}
        for _o4757, _o4758 in ipairs(_o4751) do
          _o4752[_o4757] = Vector3.new(_o4758[1], _o4758[2], _o4758[3])
          _o4753[_o4757] = _o4758[4] or 1
          _o4754[_o4757] = _o4758.Wait
          _o4755[_o4757] = _o4758.Door
          if _o4757 > 1 then
            _o4756[_o4757] = _o4756[_o4757 - 1] + _o4721(_o4752[_o4757], _o4752[_o4757 - 1])
          end
        end
        table.insert(_o4720, {From = _o4749.From, To = _o4749.To, Points = _o4752, Scales = _o4753, Waits = _o4754, Doors = _o4755, Lengths = _o4756})
        _o4750 = true
      until true
      if not _o4750 then
        break
      end
    end
    return _o4720
  end
  local function _o4759(_o4760, _o4761, _o4762, _o4763, _o4764)
    for _o4765 = _o4761, _o4762, _o4763 do
      table.insert(_o4764, {Position = _o4760.Points[_o4765], Scale = _o4760.Scales[_o4765], Wait = _o4760.Waits[_o4765], Door = _o4760.Doors[_o4763 > 0 and _o4765 or _o4765 - 1]})
    end
  end
  local function _o4766(_o4767, _o4768)
    local _o4769
    for _o4770, _o4771 in ipairs(_o4767) do
      for _o4772 = 1, #_o4771.Points - 1 do
        local _o4773, _o4774 = _o4771.Points[_o4772], _o4771.Points[_o4772 + 1]
        local _o4775 = (_o4774 - _o4773) * Vector3.new(1, 0, 1)
        local _o4776 = _o4775.Magnitude > 0 and math.clamp(((_o4768 - _o4773) * Vector3.new(1, 0, 1)):Dot(_o4775) / _o4775.Magnitude ^ 2, 0, 1) or 0
        local _o4777 = _o4773:Lerp(_o4774, _o4776)
        local _o4778 = _o4721(_o4777, _o4768)
        if not _o4769 or _o4778 < _o4769.Distance then
          _o4769 = {Edge = _o4771, Index = _o4772, Point = _o4777, Along = _o4771.Lengths[_o4772] + _o4721(_o4777, _o4773), Distance = _o4778}
        end
      end
    end
    return _o4769
  end
  function _o4707.GetModule(_o4779, _o4780)
    if _o4709[_o4780] then
      return _o4709[_o4780]
    end
    local _o4781 = _o4779.ModulePaths[_o4780]
    local _o4782 = _o4781 and _o4710(Services.ReplicatedStorage, table.unpack(_o4781))
    _o4709[_o4780] = _o4782
    return _o4782
  end
  function _o4707.GetItemConfig(_o4783, _o4784)
    return _o4710(Services.ReplicatedStorage, "Game", "ItemConfig", _o4784)
  end
  function _o4707.GetNetwork(_o4785)
    local _o4786 = _o4785:GetModule("VehicleUtils")
    if not _o4786 then
      return nil
    end
    local _o4787, _o4788 = pcall(debug.getupvalue, _o4786.toggleLocalLocked, 2)
    return _o4787 and type(_o4788) == "table" and type(_o4788.FireServer) == "function" and _o4788 or nil
  end
  function _o4707.GetNetworkCaller(_o4789, _o4790)
    local _o4791 = _o4790.FireServer
    for _o4792 = 2, 40 do
      local _o4793 = debug.info(_o4792, "f")
      if not _o4793 then
        return nil
      end
      if _o4793 == _o4791 then
        return debug.info(_o4792 + 1, "n")
      end
    end
    return nil
  end
  function _o4707.GetRoot(_o4794, _o4795)
    return _o4795 and (_o4795:FindFirstChild("HumanoidRootPart") or _o4795.PrimaryPart)
  end
  function _o4707.GetEquipped(_o4796)
    local _o4797 = _o4796:GetModule("ItemSystem")
    return _o4797 and _o4797.GetLocalEquipped() or nil
  end
  function _o4707.GetEquippedClass(_o4798)
    local _o4799 = _o4798:GetEquipped()
    return _o4799 and _o4799.__ClassName or nil
  end
  function _o4707.IsGun(_o4800, _o4801)
    return _o4801 ~= nil and _o4801.BulletEmitter ~= nil
  end
  function _o4707.FindMethodOwner(_o4802, _o4803, _o4804)
    local _o4805 = _o4803
    for _o4806 = 1, 8 do
      local _o4807 = getmetatable(_o4805)
      local _o4808 = type(_o4807) == "table" and rawget(_o4807, "__index")
      if type(_o4808) ~= "table" then
        return nil
      end
      if rawget(_o4808, _o4804) ~= nil then
        return _o4808
      end
      _o4805 = _o4808
    end
    return nil
  end
  function _o4707.IsWallbangPart(_o4809, _o4810, _o4811)
    local _o4812 = Services.Workspace:FindFirstChild("Vehicles")
    if _o4812 and _o4810:IsDescendantOf(_o4812) then
      return _o4811
    end
    local _o4813 = _o4810:FindFirstAncestorOfClass("Model")
    return not (_o4813 and _o4813:FindFirstChildOfClass("Humanoid"))
  end
  function _o4707.GetCharacterMousePosition(_o4814, _o4815)
    local _o4816 = {}
    for _o4817, _o4818 in ipairs(Services.Players:GetPlayers()) do
      if _o4818 ~= Utility:GetPlayer() and _o4818.Character then
        table.insert(_o4816, _o4818.Character)
      end
    end
    local _o4819 = _o4815:GetMouseLocation()
    local _o4820, _o4821 = Services.Workspace.CurrentCamera:ViewportPointToRay(_o4819.X, _o4819.Y), RaycastParams.new()
    _o4821.FilterType = Enum.RaycastFilterType.Include
    _o4821.FilterDescendantsInstances = _o4816
    local _o4822 = Services.Workspace:Raycast(_o4820.Origin, _o4820.Direction * 999, _o4821)
    return _o4822 and _o4822.Position
  end
  function _o4707.IsShotReady(_o4823, _o4824, _o4825)
    local _o4826, _o4827 = _o4823:GetModule("GunUtils"), _o4824.Config and _o4824.Config.FireFreq
    if not _o4826 or not _o4827 then
      return true
    end
    return Services.Workspace:GetServerTimeNow() >= _o4826.getNextShotPossible(_o4824.Player) - _o4825 / _o4827
  end
  function _o4707.GetInventoryItems(_o4828)
    local _o4829 = _o4828:GetModule("InventoryItemSystem")
    return _o4829 and _o4829.getInventoryItemsFor(Utility:GetPlayer()) or {}
  end
  function _o4707.GetInventoryItem(_o4830, _o4831)
    for _o4832, _o4833 in pairs(_o4830:GetInventoryItems()) do
      if tostring(_o4833.obj) == _o4831 then
        return _o4833
      end
    end
    return nil
  end
  function _o4707.IsGunItem(_o4834, _o4835)
    local _o4836 = _o4835 and _o4834:GetItemConfig(tostring(_o4835.obj))
    return type(_o4836) == "table" and _o4836.BulletSpeed ~= nil and _o4836.MagSize ~= nil
  end
  function _o4707.FindGunItem(_o4837)
    for _o4838, _o4839 in pairs(_o4837:GetInventoryItems()) do
      if _o4837:IsGunItem(_o4839) then
        return _o4839
      end
    end
    return nil
  end
  function _o4707.ToggleEquip(_o4840, _o4841)
    local _o4842 = _o4840:GetModule("InventoryItemSystem")
    if _o4842 and _o4841 then
      _o4842.toggleEquip(_o4841)
    end
  end
  function _o4707.EquipItem(_o4843, _o4844, _o4845)
    if not _o4844 then
      return nil
    end
    if not _o4717(_o4843:GetEquipped(), _o4844) then
      task.spawn(_o4843.ToggleEquip, _o4843, _o4844)
      task.wait(_o4845)
    end
    local _o4846 = _o4843:GetEquipped()
    return _o4717(_o4846, _o4844) and _o4846 or nil
  end
  function _o4707.RestoreItem(_o4847, _o4848, _o4849)
    if not _o4848 or _o4849 == tostring(_o4848.obj) then
      return
    end
    local _o4850 = _o4849 and _o4847:GetInventoryItem(_o4849)
    if _o4850 then
      task.spawn(_o4847.ToggleEquip, _o4847, _o4850)
    elseif _o4717(_o4847:GetEquipped(), _o4848) then
      task.spawn(_o4847.ToggleEquip, _o4847, _o4848)
    end
  end
  function _o4707.IsSwapping(_o4851, ...)
    for _o4852 = 1, select("#", ...) do
      local _o4853 = select(_o4852, ...)
      if type(_o4853) == "thread" and coroutine.status(_o4853) ~= "dead" then
        return true
      end
    end
    return false
  end
  function _o4707.AimItemAt(_o4854, _o4855, _o4856)
    _o4855.UpdateMousePosition = function(_o4857)
      _o4857.MousePosition = _o4856
    end
  end
  function _o4707.ClearItemAim(_o4858, _o4859)
    _o4859.UpdateMousePosition = nil
  end
  function _o4707.IsIllegal(_o4860, _o4861)
    if not _o4861 or not _o4861.Team then
      return false
    end
    if _o4861.Team.Name == "Criminal" then
      return true
    end
    if _o4861.Team.Name ~= "Prisoner" then
      return false
    end
    local _o4862 = _o4861:FindFirstChild("CurrentInventory")
    _o4862 = _o4862 and _o4862.Value
    if _o4862 then
      for _o4863, _o4864 in ipairs(_o4862:GetChildren()) do
        if _o4864.Name ~= "MansionInvite" then
          return true
        end
      end
    end
    local _o4865 = _o4861.Character and _o4861.Character:FindFirstChild("Humanoid")
    return _o4865 ~= nil and _o4865.Sit
  end
  function _o4707.IsTeammate(_o4866, _o4867)
    local _o4868, _o4869 = Utility:GetPlayer():FindFirstChild("TeamValue"), _o4867:FindFirstChild("TeamValue")
    return _o4868 ~= nil and _o4869 ~= nil and _o4868.Value == _o4869.Value
  end
  function _o4707.IsArrestable(_o4870, _o4871)
    local _o4872 = _o4871.Character
    local _o4873, _o4874 = _o4872 and _o4872:FindFirstChild("Humanoid"), _o4871:FindFirstChild("TeamValue")
    if not _o4873 or _o4873.Health <= 0 or not _o4874 or _o4874.Value ~= "Prisoner" then
      return false
    end
    if _o4872:GetAttribute("HasHandcuffs") or _o4872:GetAttribute("InVehicle") then
      return false
    end
    return _o4870:IsIllegal(_o4871)
  end
  function _o4707.HasLineOfSight(_o4875, _o4876, _o4877, _o4878)
    local _o4879 = _o4875:GetRoot(_o4877)
    if not _o4879 then
      return false
    end
    local _o4880 = RaycastParams.new()
    _o4880.FilterType = Enum.RaycastFilterType.Exclude
    _o4880.FilterDescendantsInstances = {_o4877, _o4878, Services.Workspace.CurrentCamera}
    return Services.Workspace:Raycast(_o4876, _o4879.Position - _o4876, _o4880) == nil
  end
  function _o4707.GetArrestTargets(_o4881, _o4882)
    local _o4883, _o4884 = _o4881:GetRoot(Utility:GetCharacterTimeout()), {}
    if not _o4883 then
      return _o4884
    end
    for _o4885, _o4886 in ipairs(Services.Players:GetPlayers()) do
      local _o4887 = _o4886 ~= Utility:GetPlayer() and _o4881:GetRoot(_o4886.Character)
      if _o4887 and _o4881:IsArrestable(_o4886) then
        local _o4888 = (_o4887.Position - _o4883.Position).Magnitude
        if _o4888 <= _o4882 then
          table.insert(_o4884, {Player = _o4886, Distance = _o4888})
        end
      end
    end
    table.sort(_o4884, function(_o4889, _o4890)
      return _o4889.Distance < _o4890.Distance
    end)
    return _o4884
  end
  function _o4707.GetTazeTarget(_o4891, _o4892, _o4893)
    local _o4894 = Utility:GetCharacterTimeout()
    local _o4895, _o4896, _o4897 = _o4891:GetRoot(_o4894), _o4892
    if not _o4895 then
      return nil
    end
    for _o4898, _o4899 in ipairs(Services.Players:GetPlayers()) do
      local _o4900 = _o4899 ~= Utility:GetPlayer() and _o4891:GetRoot(_o4899.Character)
      if _o4900 and _o4891:IsArrestable(_o4899) then
        local _o4901 = (_o4900.Position - _o4895.Position).Magnitude
        if _o4901 < _o4896 and (not _o4893 or _o4891:HasLineOfSight(_o4895.Position, _o4899.Character, _o4894)) then
          _o4897, _o4896 = _o4899, _o4901
        end
      end
    end
    return _o4897
  end
  function _o4707.PredictPosition(_o4902, _o4903, _o4904, _o4905)
    local _o4906 = (_o4903.Position - _o4904).Magnitude / (_o4905 or 1000)
    return _o4903.Position + _o4903.AssemblyLinearVelocity * _o4906
  end
  function _o4707.GetHeadshotDirection(_o4907, _o4908, _o4909, _o4910)
    local _o4911, _o4912, _o4913 = _o4909.Unit, math.huge
    for _o4914, _o4915 in ipairs(Services.Players:GetPlayers()) do
      local _o4916 = false
      repeat
        local _o4917 = _o4915 ~= Utility:GetPlayer() and _o4915.Character
        local _o4918, _o4919, _o4920 = _o4917 and _o4917:FindFirstChild("HumanoidRootPart"), _o4917 and _o4917:FindFirstChild("Head"), _o4917 and _o4917:FindFirstChild("Humanoid")
        if not _o4918 or not _o4919 or not _o4920 or _o4920.Health <= 0 then
          _o4916 = true
          break
        end
        local _o4921 = _o4918.Position - _o4908
        local _o4922 = _o4921:Dot(_o4911)
        if _o4922 > 0 and _o4922 < _o4912 and (_o4921 - _o4911 * _o4922).Magnitude <= (_o4918:GetAttribute("HitRadius") or 3) then
          _o4913, _o4912 = _o4919, _o4922
        end
        _o4916 = true
      until true
      if not _o4916 then
        break
      end
    end
    return _o4913 and (_o4907:PredictPosition(_o4913, _o4908, _o4910) - _o4908).Unit
  end
  function _o4707.GetPlayerSpec(_o4923, _o4924)
    local _o4925 = _o4923:GetModule("UI")
    for _o4926, _o4927 in pairs(_o4925 and _o4925.CircleAction.Specs or {}) do
      if _o4927.IsPlayer and _o4927.PlayerName == _o4924.Name then
        return _o4927
      end
    end
    return nil
  end
  function _o4707.ArrestPlayer(_o4928, _o4929)
    local _o4930 = _o4928:GetPlayerSpec(_o4929)
    if not _o4930 or type(_o4930.Callback) ~= "function" then
      return false
    end
    local _o4931, _o4932 = _o4930.ShouldArrest, _o4930.ShouldTrade
    _o4930.ShouldArrest = true
    _o4930.ShouldTrade = false
    local _o4933, _o4934 = pcall(_o4930.Callback, _o4930, true)
    _o4930.ShouldArrest = _o4931
    _o4930.ShouldTrade = _o4932
    return _o4933 and _o4934 == true
  end
  function _o4707.IsTaserReady(_o4935)
    local _o4936 = _o4935:GetInventoryItem("Taser")
    local _o4937 = _o4936 and _o4936.obj:GetAttribute("NextUse")
    return _o4936 ~= nil and (not _o4937 or os.clock() >= _o4937)
  end
  function _o4707.TazePlayer(_o4938, _o4939, _o4940)
    local _o4941 = _o4940.Character and _o4940.Character.PrimaryPart
    if not _o4941 or type(_o4939.Tase) ~= "function" then
      return false
    end
    _o4938:AimItemAt(_o4939, _o4941.Position)
    local _o4942, _o4943 = pcall(_o4939.Tase, _o4939, {UserInputType = Enum.UserInputType.MouseButton1, KeyCode = Enum.KeyCode.Unknown})
    _o4938:ClearItemAim(_o4939)
    return _o4942 and _o4943 == true
  end
  function _o4707.Punch(_o4944)
    local _o4945 = _o4944:GetModule("DefaultActions")
    local _o4946 = _o4945 and _o4945.punchButton
    if _o4946 and type(_o4946.onPressed) == "function" then
      pcall(_o4946.onPressed)
    end
  end
  function _o4707.FirePunch(_o4947, _o4948)
    local _o4949 = _o4947:GetNetwork()
    if _o4949 and _o4948 then
      _o4949:FireServer(_o4948)
    end
  end
  function _o4707.GetNearestPlayer(_o4950, _o4951, _o4952)
    local _o4953, _o4954, _o4955 = _o4950:GetRoot(Utility:GetCharacterTimeout()), _o4951
    if not _o4953 then
      return nil
    end
    for _o4956, _o4957 in ipairs(Services.Players:GetPlayers()) do
      local _o4958 = false
      repeat
        local _o4959 = _o4957 ~= Utility:GetPlayer() and _o4950:GetRoot(_o4957.Character)
        local _o4960 = _o4959 and _o4957.Character:FindFirstChild("Humanoid")
        if not _o4960 or _o4960.Health <= 0 or _o4952 and _o4950:IsTeammate(_o4957) then
          _o4958 = true
          break
        end
        local _o4961 = (_o4959.Position - _o4953.Position).Magnitude
        if _o4961 <= _o4954 then
          _o4955, _o4954 = _o4957, _o4961
        end
        _o4958 = true
      until true
      if not _o4958 then
        break
      end
    end
    return _o4955
  end
  function _o4707.GetWireboxPunchPart(_o4962, _o4963)
    local _o4964 = _o4963:FindFirstAncestor("Wirebox")
    if not _o4964 or _o4964:GetAttribute("WireBoxPunches") == nil or _o4964:GetAttribute("WireBoxFriedAndFinished") then
      return nil
    end
    return _o4964:FindFirstChild("Punch") or _o4964:FindFirstChild("Body") or _o4964.PrimaryPart
  end
  function _o4707.GetNearestWirebox(_o4965, _o4966)
    local _o4967, _o4968, _o4969 = _o4965:GetRoot(Utility:GetCharacterTimeout()), _o4966
    if not _o4967 then
      return nil
    end
    for _o4970, _o4971 in ipairs(Services.Workspace:GetPartBoundsInRadius(_o4967.Position, _o4966)) do
      local _o4972 = _o4965:GetWireboxPunchPart(_o4971)
      local _o4973 = _o4972 and (_o4972.Position - _o4967.Position).Magnitude
      if _o4973 and _o4973 <= _o4968 then
        _o4969, _o4968 = _o4972, _o4973
      end
    end
    return _o4969
  end
  function _o4707.GetPunchTarget(_o4974, _o4975, _o4976, _o4977)
    local _o4978, _o4979 = _o4974:GetRoot(Utility:GetCharacterTimeout()), _o4976.Players and _o4974:GetNearestPlayer(_o4975, _o4977)
    local _o4980, _o4981 = _o4979 and _o4974:GetRoot(_o4979.Character), _o4976.Wireboxes and _o4974:GetNearestWirebox(_o4975)
    if not _o4978 or not _o4980 or not _o4981 then
      return _o4980 or _o4981
    end
    if (_o4980.Position - _o4978.Position).Magnitude <= (_o4981.Position - _o4978.Position).Magnitude then
      return _o4980
    end
    return _o4981
  end
  function _o4707.GetFacingCFrame(_o4982, _o4983, _o4984)
    local _o4985 = Vector3.new(_o4984.X, _o4983.Position.Y, _o4984.Z)
    if (_o4985 - _o4983.Position).Magnitude < 0.10000000000000001 then
      return _o4983.CFrame
    end
    return CFrame.lookAt(_o4983.Position, _o4985)
  end
  function _o4707.HitVehicleSurface(_o4986, _o4987, _o4988)
    local _o4989 = _o4988.PrimaryPart
    if _o4989 and _o4986:IsGun(_o4987) then
      pcall(function()
        _o4987.BulletEmitter.OnHitSurface:Fire(_o4989, _o4989.Position, Vector3.yAxis, Enum.Material.Metal)
      end)
    end
  end
  function _o4707.HitVehicleTires(_o4990, _o4991, _o4992, _o4993)
    local _o4994 = _o4990:GetNetwork()
    if _o4994 and _o4991 then
      _o4994:FireServer(_o4991, _o4992, _o4993)
    end
  end
  function _o4707.GetTireHealth(_o4995, _o4996)
    return _o4996:GetAttribute("VehicleTireHealth") or 0
  end
  function _o4707.GetPoppableVehicles(_o4997, _o4998, _o4999)
    local _o5000, _o5001, _o5002 = _o4997:GetRoot(Utility:GetCharacterTimeout()), Utility:GetPlayer(), {}
    if not _o5000 then
      return _o5002
    end
    for _o5003, _o5004 in ipairs(Services.CollectionService:GetTagged("Vehicle")) do
      local _o5005 = false
      repeat
        if not _o5004.PrimaryPart or _o4997:GetTireHealth(_o5004) <= 0 or (_o5004.PrimaryPart.Position - _o5000.Position).Magnitude > _o4998 then
          _o5005 = true
          break
        end
        local _o5006 = _o4997:GetVehicleOccupants(_o5004)
        local _o5007 = _o4999[#_o5006 > 0 and "Occupied Vehicles" or "Empty Vehicles"]
        if _o5004:GetAttribute("LastDriverId") == _o5001.UserId and not _o4999["My Vehicle"] then
          _o5007 = false
        end
        for _o5008, _o5009 in ipairs(_o5006) do
          if _o5009 == _o5001 or _o4997:IsTeammate(_o5009) and not _o4999["Teammate Vehicles"] then
            _o5007 = false
          end
        end
        if _o5007 then
          table.insert(_o5002, _o5004)
        end
        _o5005 = true
      until true
      if not _o5005 then
        break
      end
    end
    table.sort(_o5002, function(_o5010, _o5011)
      return (_o5010.PrimaryPart.Position - _o5000.Position).Magnitude < (_o5011.PrimaryPart.Position - _o5000.Position).Magnitude
    end)
    return _o5002
  end
  function _o4707.GetVehicleOccupants(_o5012, _o5013)
    local _o5014 = {}
    for _o5015, _o5016 in ipairs(_o5013:GetChildren()) do
      local _o5017 = (_o5016.Name == "Seat" or _o5016.Name == "Passenger") and _o5016:FindFirstChild("PlayerName")
      local _o5018 = _o5017 and _o5017.Value ~= "" and Services.Players:FindFirstChild(_o5017.Value)
      if _o5018 then
        table.insert(_o5014, _o5018)
      end
    end
    return _o5014
  end
  function _o4707.GetVehiclesNear(_o5019, _o5020, _o5021, _o5022)
    local _o5023, _o5024, _o5025 = _o5019:GetRoot(Utility:GetCharacterTimeout()), Utility:GetPlayer(), {}
    if not _o5023 then
      return _o5025
    end
    for _o5026, _o5027 in ipairs(Services.CollectionService:GetTagged("Vehicle")) do
      local _o5028 = false
      repeat
        if not _o5027.PrimaryPart or (_o5027.PrimaryPart.Position - _o5023.Position).Magnitude > _o5020 then
          _o5028 = true
          break
        end
        local _o5029 = _o5019:GetVehicleOccupants(_o5027)
        local _o5030, _o5031 = #_o5029 > 0, false
        for _o5032, _o5033 in ipairs(_o5029) do
          if _o5033 == _o5024 or _o5021 and _o5024.Team and _o5033.Team == _o5024.Team then
            _o5030 = false
          end
          _o5031 = _o5031 or _o5019:IsIllegal(_o5033)
        end
        if _o5030 and (not _o5022 or _o5031) then
          table.insert(_o5025, _o5027)
        end
        _o5028 = true
      until true
      if not _o5028 then
        break
      end
    end
    return _o5025
  end
  function _o4707.GetVehicleSpec(_o5034, _o5035)
    local _o5036 = _o5034:GetModule("UI")
    for _o5037, _o5038 in pairs(_o5036 and _o5036.CircleAction.Specs or {}) do
      if _o5038.IsVehicle and _o5038.Part and _o5038.Part.Parent == _o5035 and _o5038.Part.Name == "Seat" then
        return _o5038
      end
    end
    return nil
  end
  function _o4707.EjectVehicle(_o5039, _o5040)
    local _o5041 = _o5039:GetVehicleSpec(_o5040)
    if not _o5041 or type(_o5041.Callback) ~= "function" then
      return false
    end
    local _o5042, _o5043 = _o5041.ShouldEject, _o5041.ShouldHotwire
    _o5041.ShouldEject = true
    _o5041.ShouldHotwire = false
    local _o5044 = pcall(_o5041.Callback, _o5041, true)
    _o5041.ShouldEject = _o5042
    _o5041.ShouldHotwire = _o5043
    return _o5044
  end
  function _o4707.GetLocalVehicle(_o5045)
    local _o5046 = _o5045:GetModule("VehicleUtils")
    local _o5047, _o5048 = pcall(function()
      return _o5046.GetLocalVehiclePacket()
    end)
    if _o5047 and type(_o5048) == "table" and typeof(_o5048.Model) == "Instance" then
      return _o5048.Model
    end
    local _o5049 = Services.Workspace.CurrentCamera.CameraSubject
    local _o5050 = _o5049 and _o5049.Parent
    return _o5050 and _o5050:FindFirstChild("Seat") and _o5050 or nil
  end
  function _o4707.GetVehicleRoot(_o5051, _o5052)
    local _o5053 = _o5052 and _o5052:FindFirstChild("Seat")
    return _o5053 and _o5053.AssemblyRootPart or _o5052 and _o5052.PrimaryPart
  end
  function _o4707.GetTiltAngle(_o5054, _o5055)
    return math.deg(math.acos(math.clamp(_o5055.CFrame.UpVector.Y, -1, 1)))
  end
  function _o4707.GetUprightCFrame(_o5056, _o5057, _o5058)
    local _o5059, _o5060 = _o5057.CFrame:ToOrientation()
    return CFrame.new(_o5057.Position + Vector3.new(0, _o5058, 0)) * CFrame.Angles(0, _o5060, 0)
  end
  function _o4707.GetFlyDirection(_o5061, _o5062, _o5063)
    local _o5064, _o5065, _o5066, _o5067 = _o5062.CFrame.LookVector, _o5062.CFrame.RightVector, _o5062.CFrame.UpVector, Vector3.zero
    local _o5068 = {[Enum.KeyCode.W] = _o5064, [Enum.KeyCode.S] = -_o5064, [Enum.KeyCode.A] = -_o5065, [Enum.KeyCode.D] = _o5065, [Enum.KeyCode.E] = _o5066, [Enum.KeyCode.Q] = -_o5066}
    for _o5069, _o5070 in pairs(_o5068) do
      if Services.UserInputService:IsKeyDown(_o5069) then
        _o5067 = _o5067 + _o5070
      end
    end
    if _o5063 then
      _o5067 = _o5067 + (_o5064 * _o5063.Z + _o5065 * _o5063.X + _o5066 * _o5063.Y)
    end
    return _o5067
  end
  function _o4707.DrawRouteLine(_o5071, _o5072, _o5073, _o5074, _o5075, _o5076)
    local _o5077 = UniversalLibrary.BuildTracerPart(_o5072 + Vector3.new(0, 3, 0), _o5073 + Vector3.new(0, 3, 0), _o5075, _o5074, "Neon", 0.25)
    if _o5077 then
      _o5077.Parent = _o5076
    end
  end
  function _o4707.DrawRouteNetwork(_o5078, _o5079)
    for _o5080, _o5081 in ipairs(_o5078:GetRouteNetwork()) do
      for _o5082, _o5083 in ipairs(_o5081.Points) do
        local _o5084, _o5085, _o5086 = Instance.new("Part"), Instance.new("BillboardGui"), Instance.new("TextLabel")
        _o5084.Shape = Enum.PartType.Ball
        _o5084.Anchored, _o5084.CanCollide, _o5084.CanQuery, _o5084.CanTouch, _o5084.CastShadow = true, false, false, false, false
        _o5084.Material = Enum.Material.Neon
        _o5084.Color = Color3.fromRGB(255, 255, 255)
        _o5084.Size = Vector3.one * 3
        _o5084.Position = _o5083 + Vector3.new(0, 3, 0)
        _o5085.Size = UDim2.fromOffset(160, 20)
        _o5085.StudsOffset = Vector3.new(0, 3, 0)
        _o5085.AlwaysOnTop = true
        _o5085.MaxDistance = 600
        _o5086.Size = UDim2.fromScale(1, 1)
        _o5086.BackgroundTransparency = 1
        _o5086.Font = Enum.Font.GothamBold
        _o5086.TextSize = 14
        _o5086.TextColor3 = Color3.fromRGB(255, 255, 255)
        _o5086.TextStrokeTransparency = 0.40000000000000002
        _o5086.Text = _o5082 == 1 and _o5081.From or _o5082 == #_o5081.Points and _o5081.To or tostring(_o5082)
        _o5086.Parent = _o5085
        _o5085.Parent = _o5084
        _o5084.Parent = _o5079
        if _o5082 > 1 then
          _o5078:DrawRouteLine(_o5081.Points[_o5082 - 1], _o5083, Color3.fromRGB(255, 255, 255), 0.59999999999999998, _o5079)
        end
      end
    end
  end
  function _o4707.CreateFlyControls(_o5087)
    local _o5088, _o5089, _o5090 = {Move = Vector3.zero}, 35, Instance.new("ScreenGui")
    _o5090.Name = "VehicleFlyMobileControls"
    _o5090.ResetOnSpawn = false
    _o5090.IgnoreGuiInset = true
    _o5090.DisplayOrder = 98
    local _o5091 = Instance.new("Frame")
    _o5091.Name = "JoystickBase"
    _o5091.AnchorPoint = Vector2.new(0, 1)
    _o5091.Position = UDim2.new(0, 40, 1, -40)
    _o5091.Size = UDim2.fromOffset(120, 120)
    _o5091.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    _o5091.BackgroundTransparency = 0.5
    _o5091.BorderSizePixel = 0
    _o5091.Active = true
    _o5091.Parent = _o5090
    Instance.new("UICorner", _o5091).CornerRadius = UDim.new(1, 0)
    local _o5092 = Instance.new("UIStroke")
    _o5092.Color = Color3.fromRGB(255, 255, 255)
    _o5092.Transparency = 0.69999999999999996
    _o5092.Parent = _o5091
    local _o5093 = Instance.new("Frame")
    _o5093.Name = "Thumb"
    _o5093.AnchorPoint = Vector2.new(0.5, 0.5)
    _o5093.Position = UDim2.fromScale(0.5, 0.5)
    _o5093.Size = UDim2.fromOffset(50, 50)
    _o5093.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _o5093.BackgroundTransparency = 0.29999999999999999
    _o5093.BorderSizePixel = 0
    _o5093.Parent = _o5091
    Instance.new("UICorner", _o5093).CornerRadius = UDim.new(1, 0)
    local _o5094
    _o5091.InputBegan:Connect(function(_o5095)
      if _o5095.UserInputType ~= Enum.UserInputType.Touch then
        return
      end
      _o5094 = _o5095
      local _o5096
      _o5096 = _o5095.Changed:Connect(function()
        if _o5095.UserInputState ~= Enum.UserInputState.End then
          return
        end
        if _o5094 == _o5095 then
          _o5094 = nil
          _o5093.Position = UDim2.fromScale(0.5, 0.5)
          _o5088.Move = Vector3.new(0, _o5088.Move.Y, 0)
        end
        _o5096:Disconnect()
      end)
    end)
    _o5091.InputChanged:Connect(function(_o5097)
      if _o5097 ~= _o5094 then
        return
      end
      local _o5098 = _o5091.AbsolutePosition + _o5091.AbsoluteSize / 2
      local _o5099 = Vector2.new(_o5097.Position.X, _o5097.Position.Y) - _o5098
      if _o5099.Magnitude > _o5089 then
        _o5099 = _o5099.Unit * _o5089
      end
      _o5093.Position = UDim2.fromScale(0.5, 0.5) + UDim2.fromOffset(_o5099.X, _o5099.Y)
      _o5088.Move = Vector3.new(_o5099.X / _o5089, _o5088.Move.Y, -_o5099.Y / _o5089)
    end)
    for _o5100, _o5101 in ipairs({{"Up", "+", UDim2.new(1, -20, 1, -100), 1}, {"Down", "-", UDim2.new(1, -20, 1, -30), -1}}) do
      local _o5102 = Instance.new("TextButton")
      _o5102.Name = _o5101[1]
      _o5102.AnchorPoint = Vector2.new(1, 1)
      _o5102.Position = _o5101[3]
      _o5102.Size = UDim2.fromOffset(50, 50)
      _o5102.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
      _o5102.BackgroundTransparency = 0.5
      _o5102.BorderSizePixel = 0
      _o5102.AutoButtonColor = false
      _o5102.Text = _o5101[2]
      _o5102.TextColor3 = Color3.fromRGB(255, 255, 255)
      _o5102.TextSize = 24
      _o5102.Font = Enum.Font.SourceSansBold
      _o5102.Active = true
      _o5102.Parent = _o5090
      Instance.new("UICorner", _o5102).CornerRadius = UDim.new(1, 0)
      _o5102.InputBegan:Connect(function(_o5103)
        if _o5103.UserInputType == Enum.UserInputType.Touch or _o5103.UserInputType == Enum.UserInputType.MouseButton1 then
          _o5088.Move = Vector3.new(_o5088.Move.X, _o5101[4], _o5088.Move.Z)
        end
      end)
      _o5102.InputEnded:Connect(function(_o5104)
        if _o5104.UserInputType == Enum.UserInputType.Touch or _o5104.UserInputType == Enum.UserInputType.MouseButton1 then
          _o5088.Move = Vector3.new(_o5088.Move.X, 0, _o5088.Move.Z)
        end
      end)
    end
    _o5090.Parent = gethui()
    return _o5090, _o5088
  end
  function _o4707.GetNitroTable(_o5105)
    local _o5106 = _o5105:GetModule("VehicleUtils")
    local _o5107, _o5108 = pcall(debug.getupvalues, _o5106 and _o5106.NitroShopVisible)
    for _o5109, _o5110 in pairs(_o5107 and _o5108 or {}) do
      if type(_o5110) == "table" and _o5110.Nitro ~= nil then
        return _o5110
      end
    end
    return nil
  end
  function _o4707.SetNitroBar(_o5111, _o5112)
    local _o5113 = _o5111:GetModule("VehicleUtils")
    if _o5113 and type(_o5113.updateSpdBarRatio) == "function" then
      pcall(_o5113.updateSpdBarRatio, _o5112)
    end
  end
  function _o4707.IsNamedHazard(_o5114, _o5115)
    return (_o5115.Name == "Laser" or _o5115.Name == "BarbedWire") and _o5115:IsA("BasePart")
  end
  function _o4707.GetNamedHazardParts(_o5116)
    local _o5117 = {}
    for _o5118, _o5119 in ipairs(Services.Workspace:GetDescendants()) do
      if _o5116:IsNamedHazard(_o5119) then
        _o5117[_o5119] = true
      end
    end
    return _o5117
  end
  function _o4707.GetTaggedHazardParts(_o5120)
    local _o5121 = {}
    for _o5122, _o5123 in ipairs({"BarbedWireClient", "LaserTrap", "MilitaryLasers"}) do
      for _o5124, _o5125 in ipairs(Services.CollectionService:GetTagged(_o5123)) do
        if _o5125:IsA("BasePart") then
          _o5121[_o5125] = true
        end
        for _o5126, _o5127 in ipairs(_o5125:GetDescendants()) do
          if _o5127:IsA("BasePart") then
            _o5121[_o5127] = true
          end
        end
      end
    end
    return _o5121
  end
  function _o4707.GetGamepassNames(_o5128)
    local _o5129 = _o5128:GetModule("GamepassUtils")
    return _o5129 and table.clone(_o5129.ListGamepassTitle) or {}
  end
  function _o4707.GetGamepassEnum(_o5130, _o5131)
    local _o5132 = _o5130:GetModule("GamepassUtils")
    return _o5132 and table.find(_o5132.ListGamepassTitle, _o5131) and _o5132.EnumGamepass[_o5131] or nil
  end
  function _o4707.OwnsGamepass(_o5133, _o5134)
    local _o5135, _o5136 = _o5133:GetModule("GamepassSystem"), _o5133:GetGamepassEnum(_o5134)
    return _o5135 ~= nil and _o5136 ~= nil and _o5135.doesPlayerOwnCached(Utility:GetPlayer(), _o5136)
  end
  function _o4707.SpoofGamepass(_o5137, _o5138)
    local _o5139, _o5140 = _o5137:GetModule("GamepassSystem"), _o5137:GetGamepassEnum(_o5138)
    if _o5139 and _o5140 then
      pcall(_o5139.SetOwned, _o5140)
    end
  end
  function _o4707.UnspoofGamepass(_o5141, _o5142)
    local _o5143, _o5144 = _o5141:GetModule("GamepassSystem"), _o5141:GetGamepassEnum(_o5142)
    local _o5145, _o5146 = pcall(debug.getupvalue, _o5143 and _o5143.DoesPlayerOwn, 1)
    if _o5145 and type(_o5146) == "table" and _o5144 and not _o5141:OwnsGamepass(_o5142) then
      _o5146[_o5144] = nil
    end
  end
  function _o4707.GetRobberyId(_o5147, _o5148)
    local _o5149 = _o5147:GetModule("RobberyConsts")
    return _o5149 and table.find(_o5149.PRETTY_NAME, _o5148) or nil
  end
  function _o4707.GetRobberyStatus(_o5150, _o5151)
    local _o5152, _o5153 = _o5150:GetRobberyId(_o5151), Services.ReplicatedStorage:FindFirstChild("RobberyState")
    local _o5154 = _o5152 and _o5153 and _o5153:FindFirstChild(tostring(_o5152))
    return _o5154 and _o5154.Value or nil
  end
  function _o4707.IsRobberyAvailable(_o5155, _o5156)
    local _o5157 = _o5155:GetRobberyStatus(_o5156)
    return _o5157 == 1 or _o5157 == 2
  end
  function _o4707.GetRobberyPosition(_o5158, _o5159)
    local _o5160, _o5161 = _o5158:GetModule("RobberyConsts"), _o5158:GetRobberyId(_o5159)
    local _o5162, _o5163 = _o5161 and _o5160.DATA_ROBBERY[_o5161], Services.Workspace:FindFirstChild("RobberyMarkers")
    local _o5164 = _o5162 and _o5163 and _o5163:FindFirstChild(_o5162.markerName)
    return _o5164 and _o5164:IsA("BasePart") and _o5164.Position or nil
  end
  function _o4707.OpenCasinoKeypad(_o5165)
    local _o5166 = Services.Workspace:FindFirstChild("Casino")
    local _o5167 = _o5166 and _o5166:FindFirstChild("RobberyDoor")
    local _o5168, _o5169 = _o5167 and _o5167:FindFirstChild("Door"), Services.CollectionService:GetTagged("CasinoKeypadPrompt")[1]
    local _o5170, _o5171, _o5172 = _o5169 and _o5165:GetSpec(_o5169), _o5165:GetRoot(Utility:GetCharacter()), _o5165:GetModule("AppStore")
    if not _o5170 or not _o5171 or not _o5168 or _o5168:GetAttribute("DoorOpen") or not _o5166:GetAttribute("CasinoRobberyOpen") then
      return false
    end
    if (_o5169.Position - _o5171.Position).Magnitude > (_o5170.Dist or 8) or _o5172 and _o5172:getState().casinoKeypadVisible then
      return false
    end
    return (pcall(_o5170.Callback, _o5170, true))
  end
  function _o4707.SubmitOpenCasinoKeypad(_o5173)
    local _o5174 = _o5173:GetModule("AppStore")
    local _o5175 = _o5174 and _o5174:getState()
    local _o5176 = _o5175 and _o5175.casinoKeypadVisible and type(_o5175.casinoKeypadCallback) == "function" and _o5173:GetCasinoCode()
    if not _o5176 then
      return nil
    end
    pcall(_o5175.casinoKeypadCallback, _o5176)
    _o5174:dispatch({type = "setCasinoKeypadVisible", visible = false})
    return _o5176
  end
  function _o4707.IsCarryingLoot(_o5177)
    return Utility:GetPlayer().PlayerGui:FindFirstChild("PowerPlantRobberyGui") ~= nil or _o5177:GetBagFill(_o5177:GetBag()) > 0
  end
  function _o4707.HasKeycard(_o5178)
    local _o5179 = _o5178:GetModule("InventoryItemSystem")
    local _o5180, _o5181 = pcall(function()
      return _o5179.playerHasItem(Utility:GetPlayer(), "Key")
    end)
    return _o5180 and _o5181 == true
  end
  function _o4707.GetBankLayout(_o5182)
    local _o5183 = Services.Workspace:FindFirstChild("Banks")
    local _o5184 = _o5183 and _o5183:FindFirstChild("Bank")
    local _o5185 = _o5184 and _o5184:FindFirstChild("Layout")
    return _o5185 and _o5185:GetChildren()[1]
  end
  function _o4707.GetBankLayoutPath(_o5186)
    local _o5187 = _o5186:GetBankLayout()
    return _o5187 and "Bank " .. _o5187.Name or nil
  end
  function _o4707.GetLeaveName(_o5188, _o5189)
    return _o5189 == "Bank Layout" and _o5188:GetBankLayoutPath() or _o5189
  end
  function _o4707.IsBankVaultOpen(_o5190)
    local _o5191 = _o5190:GetBankLayout()
    local _o5192 = _o5191 and _o5191:FindFirstChild("Door")
    local _o5193, _o5194 = _o5192 and _o5192:FindFirstChild("Model"), _o5192 and _o5192:FindFirstChild("Closed")
    if not _o5193 or not _o5194 then
      return false
    end
    return (_o5193:GetBoundingBox().Position - _o5194.Position).Magnitude > 5
  end
  function _o4707.BlowBankVault(_o5195, _o5196, _o5197, _o5198, _o5199)
    local _o5200, _o5201, _o5202, _o5203 = _o5196[_o5197 + 1], {}, {}, 0
    if _o5195:IsBankVaultOpen() then
      return true
    end
    task.wait(0.5)
    local _o5204 = _o5200
    for _o5205 = _o5197, 1, -1 do
      local _o5206 = _o5196[_o5205]
      if (_o5206 - _o5200).Magnitude >= 10 then
        for _o5207 = 1, 20 do
          local _o5208 = _o5204:Lerp(_o5206, _o5207 / 20)
          if (_o5208 - _o5200).Magnitude >= 10 then
            table.insert(_o5201, _o5208)
            break
          end
        end
        break
      end
      table.insert(_o5201, _o5206)
      _o5204 = _o5206
    end
    if not _o5195:FollowWaypoints(_o5201, _o5198, _o5199, Utility:GetHumanoid()) then
      return "Fail"
    end
    while not _o5195:IsBankVaultOpen() and _o5203 < 15 and (not _o5199 or _o5199()) do
      _o5203 = _o5203 + task.wait(0.25)
    end
    if not _o5195:IsBankVaultOpen() then
      Utility:Notify("Bank", "The vault did not open, leaving the bank.")
      return "Fail"
    end
    for _o5209 = #_o5201 - 1, 1, -1 do
      table.insert(_o5202, _o5201[_o5209])
    end
    table.insert(_o5202, _o5200)
    return _o5195:FollowWaypoints(_o5202, _o5198, _o5199, Utility:GetHumanoid()) or "Fail"
  end
  function _o4707.GenerateBankLayoutPath(_o5210)
    local _o5211 = _o5210:GetBankLayout()
    local _o5212, _o5213, _o5214 = _o5211 and _o5211:FindFirstChild("TriggerDoor"), _o5211 and _o5211:FindFirstChild("Money"), _o4708.Robberies and _o4708.Robberies["Bank"]
    local _o5215, _o5216 = _o5214 and _o5214[#_o5214], _o5211 and _o5211:FindFirstChild("Lasers")
    local _o5217 = _o5210:CreateTravelParams({_o5216})
    _o5217.RespectCanCollide = true
    local _o5218, _o5219 = _o5212 and Services.Workspace:Raycast(_o5212.Position + Vector3.new(0, 2, 0), Vector3.new(0, -20, 0), _o5217), _o5213 and Services.Workspace:Raycast(_o5213.Position, Vector3.new(0, -20, 0), _o5217)
    if not _o5218 or not _o5219 or not _o5215 then
      return nil
    end
    local function _o5220(_o5221, _o5222)
      local _o5223 = (_o5222 - _o5221) * Vector3.new(1, 0, 1)
      if _o5223.Magnitude < 0.10000000000000001 or math.abs(_o5222.Y - _o5221.Y) >= 1.5 then
        return true
      end
      local _o5224 = _o5221 + Vector3.new(0, 0.5, 0)
      return Services.Workspace:Blockcast(CFrame.lookAt(_o5224, _o5224 + _o5223), Vector3.new(5, 3, 1), _o5222 - _o5221, _o5217) == nil
    end
    local function _o5225(_o5226)
      local _o5227, _o5228 = math.huge, Vector3.zero
      for _o5229 = 0, 31 do
        local _o5230 = _o5229 / 32 * math.pi * 2
        local _o5231 = Vector3.new(math.cos(_o5230), 0, math.sin(_o5230))
        local _o5232 = Services.Workspace:Raycast(_o5226 + Vector3.new(0, 0.5, 0), _o5231 * 12, _o5217)
        if _o5232 then
          _o5227 = math.min(_o5227, _o5232.Distance)
          if _o5232.Distance < 4 then
            _o5228 = _o5228 - _o5231 * (4 - _o5232.Distance)
          end
        end
      end
      return _o5227, _o5228
    end
    local _o5233 = {}
    for _o5234, _o5235 in ipairs(_o5216 and _o5216:GetDescendants() or {}) do
      if _o5235:IsA("BasePart") and _o5235.CanCollide then
        _o5235.CanCollide = false
        table.insert(_o5233, _o5235)
      end
    end
    local function _o5236(_o5237, _o5238)
      for _o5239, _o5240 in ipairs({3.5, 3, 2.5}) do
        local _o5241 = Services.PathfindingService:CreatePath({AgentRadius = _o5240, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 4})
        local _o5242 = pcall(_o5241.ComputeAsync, _o5241, _o5237, _o5238)
        if _o5242 and _o5241.Status == Enum.PathStatus.Success then
          return _o5241:GetWaypoints()
        end
      end
      return nil
    end
    local _o5243, _o5244, _o5245, _o5246 = _o5211:FindFirstChild("Zipline") and _o5211.Zipline:FindFirstChild("Rail"), _o5218.Position + Vector3.new(0, 3, 0), {Vector3.new(_o5215[1], _o5215[2], _o5215[3])}, {}
    if _o5243 then
      local _o5247 = _o5243.CFrame.RightVector * (_o5243.Size.X / 2)
      local _o5248, _o5249 = _o5243.Position + _o5247, _o5243.Position - _o5247
      local _o5250, _o5251 = _o5248.Y > _o5249.Y and _o5248 or _o5249, _o5248.Y > _o5249.Y and _o5249 or _o5248
      local _o5252 = Services.Workspace:Raycast(_o5251 + Vector3.new(0, 4, 0), Vector3.new(0, -30, 0), _o5217)
      local _o5253 = _o5252 and _o5252.Position or _o5251
      local _o5254 = _o5236(_o5253 + Vector3.new(0, 1, 0), _o5244)
      if _o5254 and #_o5254 >= 2 then
        _o5245[2] = Vector3.new(_o5250.X, _o5215[2], _o5250.Z)
        _o5245[3] = _o5253
        _o5246[2], _o5246[3] = true, true
        for _o5255 = 2, #_o5254 do
          table.insert(_o5245, _o5254[_o5255].Position)
        end
      end
    end
    if #_o5245 < 2 then
      local _o5256 = _o5236(Vector3.new(_o5215[1], _o5215[2] + 1, _o5215[3]), _o5244)
      for _o5257 = 2, _o5256 and #_o5256 or 0 do
        table.insert(_o5245, _o5256[_o5257].Position)
      end
    end
    for _o5258, _o5259 in ipairs(_o5233) do
      _o5259.CanCollide = true
    end
    if #_o5245 < 3 then
      return nil
    end
    local _o5260, _o5261 = {}, {}
    for _o5262, _o5263 in ipairs(_o5245) do
      _o5260[_o5262] = _o5263 + Vector3.new(0, 3, 0)
      if _o5246[_o5262] then
        table.insert(_o5261, _o5260[_o5262])
      end
    end
    local _o5264 = {_o5260[1]}
    for _o5265 = 2, #_o5260 - 1 do
      local _o5266, _o5267 = (_o5260[_o5265] - _o5264[#_o5264]) * Vector3.new(1, 0, 1), (_o5260[_o5265 + 1] - _o5260[_o5265]) * Vector3.new(1, 0, 1)
      if _o5246[_o5265] or _o5266.Magnitude > 0.10000000000000001 and _o5267.Magnitude > 0.10000000000000001 and _o5266.Unit:Dot(_o5267.Unit) < 0.96999999999999997 then
        table.insert(_o5264, _o5260[_o5265])
      end
    end
    table.insert(_o5264, _o5260[#_o5260])
    local function _o5268(_o5269)
      for _o5270, _o5271 in ipairs(_o5261) do
        if (_o5271 - _o5269).Magnitude < 0.01 then
          return true
        end
      end
      return false
    end
    local _o5272 = 2
    while _o5272 <= #_o5264 - 2 do
      local _o5273 = _o5272
      while _o5273 < #_o5264 - 1 and ((_o5264[_o5273 + 1] - _o5264[_o5273]) * Vector3.new(1, 0, 1)).Magnitude < 6 do
        _o5273 = _o5273 + 1
      end
      if _o5273 > _o5272 and not _o5268(_o5264[_o5272]) and math.abs(_o5264[_o5272].Y - _o5264[_o5273].Y) < 1.5 then
        local _o5274, _o5275, _o5276, _o5277 = Vector2.new(_o5264[_o5272 - 1].X, _o5264[_o5272 - 1].Z), Vector2.new(_o5264[_o5272].X - _o5264[_o5272 - 1].X, _o5264[_o5272].Z - _o5264[_o5272 - 1].Z), Vector2.new(_o5264[_o5273].X, _o5264[_o5273].Z), Vector2.new(_o5264[_o5273 + 1].X - _o5264[_o5273].X, _o5264[_o5273 + 1].Z - _o5264[_o5273].Z)
        local _o5278 = _o5275.X * _o5277.Y - _o5275.Y * _o5277.X
        if math.abs(_o5278) > 0.001 then
          local _o5279 = ((_o5276.X - _o5274.X) * _o5277.Y - (_o5276.Y - _o5274.Y) * _o5277.X) / _o5278
          local _o5280 = _o5274 + _o5275 * _o5279
          local _o5281 = Vector3.new(_o5280.X, _o5264[_o5272].Y, _o5280.Y)
          if _o5279 > 0.5 and _o5225(_o5281) >= 3 and _o5220(_o5264[_o5272], _o5281) and _o5220(_o5281, _o5264[_o5273 + 1]) then
            for _o5282 = _o5272, _o5273 do
              table.remove(_o5264, _o5272)
            end
            table.insert(_o5264, _o5272, _o5281)
          end
        end
      end
      _o5272 = _o5272 + 1
    end
    for _o5283 = 2, #_o5264 - 1 do
      for _o5284 = 1, 4 do
        local _o5285, _o5286 = _o5225(_o5264[_o5283])
        if _o5268(_o5264[_o5283]) or _o5285 >= 4 or _o5286.Magnitude < 0.050000000000000003 then
          break
        end
        local _o5287 = _o5264[_o5283] + _o5286.Unit * math.min(_o5286.Magnitude, 4 - _o5285 + 0.20000000000000001)
        if not _o5220(_o5264[_o5283 - 1], _o5287) or not _o5220(_o5287, _o5264[_o5283 + 1]) then
          break
        end
        _o5264[_o5283] = _o5287
      end
    end
    local _o5288 = {Return = true}
    for _o5289 = 2, #_o5264 do
      table.insert(_o5288, {math.floor(_o5264[_o5289].X * 10 + 0.5) / 10, math.floor((_o5264[_o5289].Y - 3) * 10 + 0.5) / 10, math.floor(_o5264[_o5289].Z * 10 + 0.5) / 10})
    end
    _o5288[#_o5288].Rob = true
    table.insert(_o5288, {math.floor(_o5219.Position.X * 10 + 0.5) / 10, math.floor(_o5219.Position.Y * 10 + 0.5) / 10, math.floor(_o5219.Position.Z * 10 + 0.5) / 10, Rob = true})
    return _o5288
  end
  function _o4707.SaveRoutes(_o5290)
    local _o5291 = "Nonomy-Core/Games/Jailbreak/Library/JailbreakRoutes.lua"
    _o5290:RefreshRoutes()
    if isfile and isfile(_o5291) then
      writefile(_o5291, _o5290:SerializeRoutes())
    end
  end
  function _o4707.FillBankBag(_o5292, _o5293)
    local _o5294 = 0
    while not _o5292:IsBagFull() and _o5294 < 90 and (not _o5293 or _o5293()) do
      _o5294 = _o5294 + task.wait(0.25)
    end
    return true
  end
  function _o4707.SolvePowerPlantBox(_o5295, _o5296, _o5297)
    local _o5298, _o5299, _o5300, _o5301 = _o5295:GetRoot(Utility:GetCharacter()), Services.Workspace:FindFirstChild("PowerPlant"), _o5295:GetFlowBoard(), nil
    for _o5302, _o5303 in ipairs({"Box1", "Box2"}) do
      local _o5304 = _o5299 and _o5299:FindFirstChild(_o5303)
      if _o5304 and _o5298 and (not _o5301 or (_o5304.Position - _o5298.Position).Magnitude < (_o5301.Position - _o5298.Position).Magnitude) then
        _o5301 = _o5304
      end
    end
    if not _o5301 or not _o5300 then
      return false
    end
    local _o5305 = _o5298.Position
    local _o5306 = Vector3.new(_o5301.Position.X, _o5305.Y, _o5301.Position.Z)
    for _o5307 = 1, 3 do
      _o5295:MoveTo(_o5306, _o5296, _o5297)
      local _o5308 = 0
      while not _o5300.IsOpen and _o5308 < 2.5 and _o5298.Parent and (not _o5297 or _o5297()) do
        _o5295:HoldRoot(_o5298, _o5306)
        _o5308 = _o5308 + task.wait()
      end
      if _o5300.IsOpen or _o5297 and not _o5297() then
        break
      end
      _o5295:MoveTo(_o5305, _o5296, _o5297)
      task.wait(0.5)
    end
    if not _o5300.IsOpen then
      return false
    end
    task.wait(0.20000000000000001)
    _o5295:SkipFlowPuzzle()
    local _o5309 = 0
    while _o5300.IsOpen and _o5309 < 3 do
      _o5309 = _o5309 + task.wait(0.10000000000000001)
    end
    return not _o5300.IsOpen
  end
  function _o4707.GetHackedCasinoComputer(_o5310)
    for _o5311, _o5312 in ipairs(Services.CollectionService:GetTagged("CasinoComputer")) do
      local _o5313 = _o5312:FindFirstChild("Display", true)
      local _o5314 = _o5313 and _o5313:IsA("BasePart") and _o5313.Color
      if _o5312:GetAttribute("ShowDisableSecurityPrompt") or _o5314 and _o5314.R > 0.69999999999999996 and _o5314.G < 0.40000000000000002 and _o5314.B < 0.40000000000000002 then
        return _o5312
      end
    end
    return nil
  end
  function _o4707.IsCasinoSecurityDone(_o5315)
    local _o5316 = Services.CollectionService:GetTagged("CasinoComputer")
    for _o5317, _o5318 in ipairs(_o5316) do
      if _o5318:GetAttribute("ComputerActive") or _o5318:GetAttribute("ShowDisableSecurityPrompt") then
        return false
      end
    end
    return #_o5316 > 0
  end
  function _o4707.DisableCasinoSecurity(_o5319, _o5320, _o5321, _o5322)
    local _o5323, _o5324 = _o5319:GetSpec(_o5320.PrimaryPart), 0
    while not _o5320:GetAttribute("ComputerActive") and _o5324 < 2 do
      _o5324 = _o5324 + task.wait(0.10000000000000001)
    end
    return _o5323 ~= nil and _o5319:ReachPart(_o5320.PrimaryPart, 6, _o5321, _o5322) and _o5319:PerformSpec(_o5323)
  end
  function _o4707.IsCasinoDoorOpen(_o5325)
    local _o5326 = Services.Workspace:FindFirstChild("Casino")
    local _o5327 = _o5326 and _o5326:FindFirstChild("RobberyDoor")
    local _o5328 = _o5327 and _o5327:FindFirstChild("Door")
    return _o5328 ~= nil and _o5328:GetAttribute("DoorOpen") == true
  end
  function _o4707.UnlockCasinoDoor(_o5329, _o5330, _o5331, _o5332)
    local _o5333, _o5334 = _o5329:GetCasinoKeypad(), _o5329:GetModule("AppStore")
    for _o5335 = 1, 10 do
      if _o5329:IsCasinoDoorOpen() or not _o5333 or not _o5334 or _o5332 and not _o5332() then
        break
      end
      if _o5329:ReachPart(_o5333, 4, _o5331, _o5332) and _o5329:OpenCasinoKeypad() then
        local _o5336 = 0
        while not _o5334:getState().casinoKeypadVisible and _o5336 < 2 do
          _o5336 = _o5336 + task.wait(0.10000000000000001)
        end
        _o5329:SubmitOpenCasinoKeypad()
      end
      local _o5337 = 0
      while not _o5329:IsCasinoDoorOpen() and _o5337 < 2 do
        _o5337 = _o5337 + task.wait(0.10000000000000001)
      end
      if not _o5329:IsCasinoDoorOpen() then
        _o5329:MoveTo(_o5330, _o5331, _o5332)
        task.wait(0.5)
      end
    end
    return _o5329:IsCasinoDoorOpen()
  end
  function _o4707.CallCasinoElevator(_o5338, _o5339)
    local _o5340 = Services.Workspace:FindFirstChild("Casino")
    local _o5341 = _o5340 and _o5340:FindFirstChild("Elevator")
    local _o5342 = _o5341 and _o5341:FindFirstChild("Car")
    local _o5343 = _o5342 and _o5342:FindFirstChild("InnerModel")
    local _o5344, _o5345, _o5346, _o5347 = _o5343 and _o5343:FindFirstChild("Floor"), _o5338:GetRoot(Utility:GetCharacter()), math.huge
    for _o5348, _o5349 in ipairs(_o5341 and _o5341:FindFirstChild("Floors") and _o5341.Floors:GetChildren() or {}) do
      local _o5350 = _o5349:FindFirstChild("Call")
      local _o5351 = _o5350 and _o5345 and (_o5350.Position - _o5345.Position).Magnitude
      if _o5351 and _o5351 < _o5346 and _o5349:FindFirstChild("Height") and _o5349:FindFirstChild("DoorLeft") then
        _o5347, _o5346 = _o5349, _o5351
      end
    end
    if not _o5347 or not _o5344 then
      return false
    end
    local function _o5352()
      return math.abs(_o5344.Position.Y - _o5347.Height.Position.Y) < 2 and _o5347.DoorLeft:GetAttribute("DoorOpen") == true
    end
    local _o5353, _o5354 = 0, 0
    while not _o5352() and _o5353 < 60 and (not _o5339 or _o5339()) do
      if _o5353 >= _o5354 * 4 and _o5354 < 3 then
        _o5354 = _o5354 + 1
        fireclickdetector(_o5347.Call:FindFirstChildWhichIsA("ClickDetector"))
      end
      _o5353 = _o5353 + task.wait(0.10000000000000001)
    end
    return _o5352()
  end
  function _o4707.RideCasinoElevator(_o5355, _o5356, _o5357)
    local _o5358 = Services.Workspace:FindFirstChild("Casino")
    local _o5359 = _o5358 and _o5358:FindFirstChild("Elevator") and _o5358.Elevator:FindFirstChild("Car")
    local _o5360 = _o5359 and _o5359:FindFirstChild("InnerModel")
    local _o5361, _o5362, _o5363 = _o5360 and _o5360:FindFirstChild("DoorLeft"), _o5360 and _o5360:FindFirstChild("Calls"), nil
    for _o5364, _o5365 in ipairs(_o5362 and _o5362:GetChildren() or {}) do
      local _o5366 = _o5365:FindFirstChildWhichIsA("SurfaceGui")
      local _o5367 = _o5366 and _o5366:FindFirstChildWhichIsA("TextLabel")
      if _o5367 and string.upper(_o5367.Text) == string.upper(_o5356) then
        _o5363 = _o5365:FindFirstChildWhichIsA("ClickDetector")
      end
    end
    if not _o5363 or not _o5361 then
      return false
    end
    local function _o5368(_o5369, _o5370)
      local _o5371 = 0
      while _o5361:GetAttribute("DoorOpen") ~= _o5369 and _o5371 < _o5370 and (not _o5357 or _o5357()) do
        _o5371 = _o5371 + task.wait(0.10000000000000001)
      end
      return _o5361:GetAttribute("DoorOpen") == _o5369
    end
    for _o5372 = 1, 3 do
      fireclickdetector(_o5363)
      if _o5368(false, 4) then
        break
      end
    end
    return _o5368(false, 1) and _o5368(true, 40)
  end
  function _o4707.GetCasinoGlass(_o5373, _o5374)
    local _o5375, _o5376 = 10
    for _o5377, _o5378 in ipairs(Services.CollectionService:GetTagged("CuttableGlass")) do
      local _o5379 = _o5378:IsA("BasePart") and (_o5378.Position - _o5374).Magnitude
      if _o5379 and _o5379 < _o5375 then
        _o5376, _o5375 = _o5378, _o5379
      end
    end
    return _o5376
  end
  function _o4707.BreakCasinoGlass(_o5380, _o5381, _o5382, _o5383)
    local _o5384, _o5385, _o5386 = _o5380:GetModule("UI"), nil, 0
    if _o5381:GetAttribute("IsCut") then
      return true
    end
    for _o5387, _o5388 in pairs(_o5384 and _o5384.CircleAction.Specs or {}) do
      if _o5388.ValidRoot == _o5381 or _o5388.Part == _o5381 then
        _o5385 = _o5388
      end
    end
    if not _o5385 or not _o5380:ReachPart(_o5381, 6, _o5382, _o5383) then
      return false
    end
    _o5380:PerformSpec(_o5385)
    while not _o5381:GetAttribute("IsCut") and _o5386 < 2 do
      _o5386 = _o5386 + task.wait(0.10000000000000001)
    end
    return _o5381:GetAttribute("IsCut") == true
  end
  function _o4707.GetCasinoSafe(_o5389, _o5390)
    local _o5391, _o5392 = 20
    for _o5393, _o5394 in ipairs(Services.CollectionService:GetTagged("VaultDoorPuzzle")) do
      local _o5395 = _o5394:FindFirstAncestor("VaultDoorSlider")
      local _o5396 = (_o5395 or _o5394:FindFirstAncestor("VaultDoorMain")) and _o5394.PrimaryPart
      local _o5397 = _o5396 and (_o5396.Position - _o5390).Magnitude
      if _o5397 and _o5397 < (_o5395 and 8 or _o5391) and _o5397 < _o5391 then
        _o5392, _o5391 = _o5394, _o5397
      end
    end
    return _o5392
  end
  function _o4707.CrackCasinoSafe(_o5398, _o5399, _o5400, _o5401)
    local _o5402, _o5403 = _o5399:FindFirstAncestor("VaultDoorMain") or _o5399:FindFirstAncestor("VaultDoorSlider"), _o5399:FindFirstChild("InnerModel") and _o5399.InnerModel:FindFirstChild("LightPtr")
    local _o5404, _o5405, _o5406 = _o5403 and _o5403.Value, _o5398:GetRoot(Utility:GetCharacter()), Utility:GetPlayer().UserId
    local _o5407, _o5408 = _o5405 and _o5405.Position, 0
    if not _o5402 or not _o5404 or not _o5407 then
      return false
    end
    if _o5402:GetAttribute("DoorOpen") then
      return true
    end
    while not _o5402:GetAttribute("DoorOpen") and _o5408 < 120 and (not _o5401 or _o5401()) do
      local _o5409, _o5410, _o5411 = 0, false, 0
      if not _o5398:ReachPart(_o5399.PrimaryPart, 6, _o5400, _o5401) then
        return false
      end
      _o5399.RequestHack:FireServer()
      while _o5411 < 2 and _o5399:GetAttribute("VaultHackerId") ~= _o5406 do
        _o5411 = _o5411 + task.wait(0.10000000000000001)
      end
      while _o5399:GetAttribute("VaultHackerId") == _o5406 and (not _o5401 or _o5401()) do
        local _o5412 = _o5404.Color.G > 0.29999999999999999
        if _o5412 and not _o5410 then
          _o5399.UpdateDirection:FireServer()
          _o5409 = _o5409 + 1
        end
        _o5410 = _o5412
        task.wait()
      end
      if _o5409 > 0 then
        local _o5413, _o5414 = _o5398:GetRoot(Utility:GetCharacter()), _o5399.PrimaryPart.CFrame.RightVector * Vector3.new(1, 0, 1)
        local _o5415 = _o5414:Dot(_o5413.Position - _o5399.PrimaryPart.Position) < 0 and -1 or 1
        if _o5402:GetAttribute("DoorShouldSwing") then
          _o5398:MoveTo(_o5413.Position + _o5414.Unit * _o5415 * 12, _o5400, _o5401)
        end
        local _o5416 = 0
        while not _o5402:GetAttribute("DoorOpen") and _o5416 < 4 do
          _o5416 = _o5416 + task.wait(0.25)
        end
      end
      _o5408 = _o5408 + 4
      task.wait(3)
    end
    if not _o5402:GetAttribute("DoorOpen") then
      return false
    end
    return _o5398:MoveTo(_o5407, _o5400, _o5401)
  end
  function _o4707.HasCasinoLoot(_o5417, _o5418)
    for _o5419, _o5420 in ipairs(Services.CollectionService:GetTagged("CasinoLoot")) do
      if _o5420:IsA("BasePart") and (_o5420.Position - _o5418).Magnitude < 30 then
        return true
      end
    end
    return false
  end
  function _o4707.FillCasinoBag(_o5421, _o5422, _o5423, _o5424)
    local _o5425, _o5426 = {}, os.clock()
    while not _o5421:IsBagFull() and os.clock() - _o5426 < 120 and (not _o5424 or _o5424()) do
      local _o5427, _o5428, _o5429, _o5430 = _o5421:GetRoot(Utility:GetCharacter()), math.huge
      for _o5431, _o5432 in ipairs(_o5427 and Services.CollectionService:GetTagged("CasinoLoot") or {}) do
        local _o5433 = _o5432:IsA("BasePart") and not _o5425[_o5432] and (_o5432.Position - _o5422).Magnitude < 30 and (_o5432.Position - _o5427.Position).Magnitude
        if _o5433 and _o5433 < _o5428 then
          local _o5434 = _o5421:GetSpec(_o5432)
          if _o5434 and _o5421:IsSpecEnabled(_o5434) then
            _o5429, _o5430, _o5428 = _o5432, _o5434, _o5433
          end
        end
      end
      if not _o5429 then
        break
      end
      if _o5421:ReachPart(_o5429, 6, _o5423, _o5424) then
        _o5421:PerformSpec(_o5430)
      else
        _o5425[_o5429] = true
      end
    end
    return _o5421:IsBagFull() and "Skip" or true
  end
  function _o4707.HackCasinoComputer(_o5435, _o5436, _o5437, _o5438)
    local _o5439, _o5440 = 10
    for _o5441, _o5442 in ipairs(Services.CollectionService:GetTagged("CasinoComputer")) do
      local _o5443 = _o5442.PrimaryPart and (_o5442.PrimaryPart.Position - _o5436).Magnitude
      if _o5443 and _o5443 < _o5439 then
        _o5440, _o5439 = _o5442, _o5443
      end
    end
    if not _o5440 then
      return false
    end
    if _o5435:GetHackedCasinoComputer() == _o5440 then
      return _o5435:DisableCasinoSecurity(_o5440, _o5437, _o5438) and "Skip" or false
    end
    local _o5444 = _o5440:GetAttribute("ComputerActive") and _o5435:GetSpec(_o5440.PrimaryPart)
    if not _o5444 or not _o5435:ReachPart(_o5440.PrimaryPart, 6, _o5437, _o5438) then
      return false
    end
    _o5435:PerformSpec(_o5444)
    local _o5445 = 0
    while _o5440:GetAttribute("ComputerActive") and not _o5435:GetHackedCasinoComputer() and _o5445 < 1.5 do
      _o5445 = _o5445 + task.wait(0.10000000000000001)
    end
    if _o5435:GetHackedCasinoComputer() ~= _o5440 then
      return false
    end
    return _o5435:DisableCasinoSecurity(_o5440, _o5437, _o5438) and "Skip" or false
  end
  function _o4707.IsJewelryWindowBroken(_o5446, _o5447)
    local _o5448 = _o5447:FindFirstChild("LaserWindowFull")
    return _o5448 ~= nil and not _o5448.CanCollide
  end
  function _o4707.PickJewelryWindow(_o5449, _o5450)
    local _o5451, _o5452, _o5453 = _o5449:GetJewelry(), math.huge
    for _o5454, _o5455 in ipairs(_o5451 and _o5451:GetChildren() or {}) do
      local _o5456 = _o5455.Name == "WindowEntry" and _o5455:FindFirstChild("LaserWindowFull")
      if _o5456 then
        local _o5457 = _o5449:IsJewelryWindowBroken(_o5455) and -1 or (_o5456.Position - _o5450).Magnitude
        if _o5457 < _o5452 then
          _o5453, _o5452 = _o5455, _o5457
        end
      end
    end
    return _o5453
  end
  function _o4707.EnterJewelryWindow(_o5458, _o5459, _o5460)
    local _o5461, _o5462 = _o5458:GetRoot(Utility:GetCharacter()), _o5458:GetJewelry()
    local _o5463, _o5464 = _o5461 and _o5458:PickJewelryWindow(_o5461.Position), _o5462 and _o5462:FindFirstChild("Boxes")
    if not _o5463 or not _o5464 then
      return false
    end
    local _o5465 = _o5463.LaserWindowFull
    local _o5466, _o5467 = Vector3.new(_o5465.Position.X, _o5461.Position.Y, _o5465.Position.Z), _o5465.Size
    local _o5468 = (_o5467.X <= _o5467.Z and _o5465.CFrame.RightVector or _o5465.CFrame.LookVector) * Vector3.new(1, 0, 1)
    local _o5469 = _o5468.Unit * math.sign(_o5468:Dot(_o5464:GetPivot().Position - _o5466))
    local _o5470, _o5471 = _o5466 - _o5469 * 5, _o5466 + _o5469 * 5
    if ((_o5470 - _o5461.Position) * Vector3.new(1, 0, 1)).Magnitude > 8 then
      _o5458:WalkTo(_o5470, _o5459, _o5460)
    end
    if not _o5458:IsJewelryWindowBroken(_o5463) then
      for _o5472, _o5473 in ipairs(_o5458:GetJewelryButtons()) do
        local _o5474 = _o5458:GetSpec(_o5473)
        if _o5474 and (_o5473.Position - _o5465.Position).Magnitude < 40 and _o5458:ReachPart(_o5473, 7, _o5459, _o5460) then
          _o5458:PerformSpec(_o5474)
        end
      end
      local _o5475 = 0
      while not _o5458:IsJewelryWindowBroken(_o5463) and _o5475 < 6 and (not _o5460 or _o5460()) do
        _o5475 = _o5475 + task.wait(0.20000000000000001)
      end
    end
    if not _o5458:IsJewelryWindowBroken(_o5463) then
      return false
    end
    _o5458:MoveTo(_o5466, _o5459, _o5460)
    _o5458:MoveTo(_o5471, _o5459, _o5460)
    return "Inside"
  end
  function _o4707.IsBagFull(_o5476)
    local _o5477, _o5478 = _o5476:GetBagFill(_o5476:GetBag())
    return _o5478 > 0 and _o5477 >= _o5478
  end
  function _o4707.RobJewelryCase(_o5479, _o5480, _o5481)
    local _o5482, _o5483, _o5484, _o5485 = _o5479:GetRoot(Utility:GetCharacter()), _o5479:GetJewelry(), nil, false
    if _o5479:IsBagFull() then
      return "Skip"
    end
    for _o5486, _o5487 in ipairs(_o5482 and _o5483 and _o5479:GetJewelryCases(_o5483, _o5482.Position) or {}) do
      if math.abs(_o5487.Position.Y - _o5482.Position.Y) < 8 then
        _o5484 = _o5487
        break
      end
    end
    if _o5484 and (_o5484.Position - _o5482.Position).Magnitude < 12 and _o5479:ReachPart(_o5484, 4, _o5480, _o5481) then
      for _o5488 = 1, 8 do
        if (_o5484:GetAttribute("Health") or 0) <= 0 or _o5481 and not _o5481() then
          break
        end
        _o5479:PunchPart(_o5482, _o5484)
        task.wait(0.55000000000000004)
      end
    end
    for _o5489, _o5490 in ipairs(_o5482 and _o5479:GetJewelryJewels(_o5482.Position) or {}) do
      if (_o5490.Part.Position - _o5482.Position).Magnitude > 12 or _o5479:IsBagFull() or _o5481 and not _o5481() then
        break
      end
      if _o5479:ReachPart(_o5490.Part, 7, _o5480, _o5481) then
        _o5485 = _o5479:PerformSpec(_o5490.Spec) or _o5485
      end
    end
    return _o5479:IsBagFull() and "Skip" or _o5485
  end
  function _o4707.GetCargoPlane(_o5491)
    local _o5492 = Services.Workspace:FindFirstChild("Plane")
    return _o5492 and _o5492.PrimaryPart and _o5492:FindFirstChild("Crates") and _o5492 or nil
  end
  function _o4707.GetCargoPlaneTimes(_o5493)
    local _o5494 = _o5493:GetModule("CargoPlaneShared")
    local _o5495, _o5496 = pcall(function()
      return _o5494.GetFlightData()
    end)
    if not _o5495 or not _o5496 then
      return nil, nil
    end
    local _o5497 = _o5496.SeqsLayout
    local _o5498 = _o5497[1][2] + _o5497[2][2] + _o5497[3][2]
    return _o5498, _o5498 + _o5497[4][2] + _o5497[5][2]
  end
  function _o4707.GetCargoDropPosition(_o5499)
    local _o5500 = Services.Workspace:FindFirstChild("CargoPlaneDropRegion")
    local _o5501 = _o5500 and _o5500:FindFirstChild("Region")
    return _o5501 and _o5501.Position or nil
  end
  function _o4707.GetCargoCrate(_o5502, _o5503, _o5504)
    local _o5505, _o5506 = math.huge
    for _o5507, _o5508 in ipairs(_o5503.Crates:GetChildren()) do
      local _o5509 = _o5508:FindFirstChild("1")
      local _o5510, _o5511 = _o5509 and _o5502:GetSpec(_o5509), _o5509 and (_o5509.Position - _o5504).Magnitude
      if _o5510 and not _o5510.Kill and _o5511 < _o5505 then
        _o5506, _o5505 = _o5510, _o5511
      end
    end
    return _o5506
  end
  function _o4707.WalkInPlane(_o5512, _o5513, _o5514, _o5515, _o5516)
    local _o5517, _o5518, _o5519 = _o5512:GetRoot(Utility:GetCharacter()), Utility:GetHumanoid(), 0
    while _o5517 and _o5518 and _o5513.Parent and _o5519 < (_o5516 or 8) and (not _o5515 or _o5515()) do
      local _o5520 = _o5513.PrimaryPart.CFrame:PointToObjectSpace(_o5517.Position)
      if ((_o5520 - _o5514) * Vector3.new(1, 0, 1)).Magnitude < 1.5 then
        return true
      end
      _o5518:MoveTo(_o5513.PrimaryPart.CFrame * _o5514)
      _o5519 = _o5519 + task.wait()
    end
    return false
  end
  function _o4707.IsInCargoPlane(_o5521, _o5522)
    local _o5523 = _o5521:GetRoot(Utility:GetCharacter())
    local _o5524 = _o5523 and _o5522.Parent and _o5522.PrimaryPart.CFrame:PointToObjectSpace(_o5523.Position)
    return _o5524 ~= nil and math.abs(_o5524.X) < 10 and _o5524.Y > 0 and _o5524.Y < 14 and _o5524.Z > -30 and _o5524.Z < 45
  end
  function _o4707.GrabTombGem(_o5525, _o5526, _o5527, _o5528)
    local _o5529, _o5530 = 12
    for _o5531, _o5532 in ipairs(Services.CollectionService:GetTagged("TombGem")) do
      local _o5533 = _o5532.PrimaryPart
      local _o5534, _o5535 = _o5533 and _o5525:GetSpec(_o5533), _o5533 and (_o5533.Position - _o5526).Magnitude
      if _o5534 and _o5535 < _o5529 and _o5525:IsSpecEnabled(_o5534) then
        _o5530, _o5529 = _o5534, _o5535
      end
    end
    if not _o5530 or not _o5525:ReachPart(_o5530.Part, 5, _o5527, _o5528) then
      return false
    end
    local _o5536, _o5537 = getgenv().VirtualInputMachine, 0
    task.wait(0.5)
    _o5536:SendKeyEvent(true, Enum.KeyCode.E, false, game)
    task.wait(0.14999999999999999)
    _o5536:SendKeyEvent(false, Enum.KeyCode.E, false, game)
    while _o5530.Part.Transparency < 0.90000000000000002 and _o5537 < 1.5 do
      _o5537 = _o5537 + task.wait(0.10000000000000001)
    end
    if _o5530.Part.Transparency < 0.90000000000000002 then
      return false
    end
    return "Skip"
  end
  function _o4707.GetRobberyAction(_o5538, _o5539, _o5540, _o5541)
    _o5539 = _o5538:GetRobberyBase(_o5539)
    if _o5539 == "Jewelry Store" then
      return function(_o5542)
        if _o5542 and _o5542.Window then
          return _o5538:EnterJewelryWindow(_o5540, _o5541)
        end
        return _o5538:RobJewelryCase(_o5540, _o5541)
      end, nil
    end
    if _o5539 == "Crown Jewel" then
      return function(_o5543)
        local _o5544, _o5545 = Vector3.new(_o5543[1], _o5543[2], _o5543[3]), _o5538:GetCasinoKeypad()
        if _o5545 and (_o5545.Position - _o5544).Magnitude < 10 then
          return _o5538:UnlockCasinoDoor(_o5544, _o5540, _o5541)
        end
        local _o5546 = _o5538:GetCasinoSafe(_o5544)
        if _o5546 then
          if _o5546:FindFirstAncestor("VaultDoorSlider") then
            return _o5538:IsBagFull() and "Skip" or _o5538:CrackCasinoSafe(_o5546, _o5540, _o5541) or true
          end
          return _o5538:CrackCasinoSafe(_o5546, _o5540, _o5541) or "Fail"
        end
        local _o5547 = _o5538:GetCasinoGlass(_o5544)
        if _o5547 then
          return _o5538:BreakCasinoGlass(_o5547, _o5540, _o5541) or "Fail"
        end
        if _o5538:HasCasinoLoot(_o5544) then
          return _o5538:FillCasinoBag(_o5544, _o5540, _o5541)
        end
        if _o5538:IsCasinoSecurityDone() then
          return "Skip"
        end
        local _o5548 = _o5538:HackCasinoComputer(_o5544, _o5540, _o5541)
        if _o5543.GoTo and _o5548 ~= "Skip" and not _o5538:GetHackedCasinoComputer() then
          Utility:Notify("Crown Jewel", "No computer could be hacked, stopping before the vault.")
          return "Fail"
        end
        return _o5548
      end, nil
    end
    if _o5539 == "Tomb" then
      return function(_o5549)
        return _o5538:GrabTombGem(Vector3.new(_o5549[1], _o5549[2], _o5549[3]), _o5540, _o5541)
      end, nil
    end
    if _o5539 == "Power Plant" then
      return function()
        return _o5538:SolvePowerPlantBox(_o5540, _o5541)
      end, nil
    end
    if _o5539 == "Bank" then
      return function(_o5550, _o5551, _o5552)
        local _o5553 = _o5538:GetBankLayout()
        local _o5554 = _o5553 and _o5553:FindFirstChild("TriggerDoor")
        if _o5554 and _o5551 and (_o5554.Position - Vector3.new(_o5550[1], _o5554.Position.Y, _o5550[3])).Magnitude < 8 then
          return _o5538:BlowBankVault(_o5551, _o5552, _o5540, _o5541)
        end
        return _o5538:FillBankBag(_o5541)
      end, nil
    end
    local _o5555 = _o5538.SmallStores[_o5539] and _o5538:GetSmallStore(_o5539)
    local _o5556 = _o5555 and _o5555:FindFirstChild("Prompt")
    local _o5557 = _o5556 and _o5538:GetSpec(_o5556)
    if not _o5557 then
      return nil, nil
    end
    return function()
      return _o5538:IsSpecEnabled(_o5557) and _o5538:ReachPart(_o5556, 8, _o5540, _o5541) and _o5538:PerformSpec(_o5557)
    end, _o5556.Position
  end
  function _o4707.GetTrainPosition(_o5558, _o5559)
    local _o5560 = Services.Workspace:FindFirstChild("Trains")
    local _o5561 = _o5560 and _o5560:FindFirstChildWhichIsA("Model")
    return _o5558:GetRobberyPosition(_o5559) or _o5561 and _o5561:GetPivot().Position or nil
  end
  function _o4707.GetSpec(_o5562, _o5563)
    local _o5564 = _o5562:GetModule("UI")
    for _o5565, _o5566 in pairs(_o5564 and _o5564.CircleAction.Specs or {}) do
      if _o5566.Part == _o5563 then
        return _o5566
      end
    end
    return nil
  end
  function _o4707.IsSpecEnabled(_o5567, _o5568)
    if type(_o5568.PreUpdateFun) == "function" then
      pcall(_o5568.PreUpdateFun, _o5568)
    end
    return _o5568.Enabled ~= false
  end
  function _o4707.PerformSpec(_o5569, _o5570)
    pcall(_o5570.Callback, _o5570, false)
    if _o5570.Timed then
      task.wait((_o5570.OriginalDuration or _o5570.Duration or 0) + 0.25)
    end
    local _o5571, _o5572 = pcall(_o5570.Callback, _o5570, true)
    if type(_o5570.ReleaseCallback) == "function" then
      pcall(_o5570.ReleaseCallback, _o5570, true)
    end
    return _o5571 and _o5572 ~= false
  end
  function _o4707.CreateTravelParams(_o5573, _o5574)
    local _o5575, _o5576 = RaycastParams.new(), {Utility:GetCharacter()}
    for _o5577, _o5578 in ipairs(_o5574 or {}) do
      table.insert(_o5576, _o5578)
    end
    _o5575.FilterType = Enum.RaycastFilterType.Exclude
    _o5575.FilterDescendantsInstances = _o5576
    _o5575.RespectCanCollide = true
    return _o5575
  end
  function _o4707.GetSurfaceHeight(_o5579, _o5580, _o5581, _o5582)
    local _o5583 = Services.Workspace:Raycast(Vector3.new(_o5580, 700, _o5581), Vector3.new(0, -900, 0), _o5582)
    return _o5583 and _o5583.Position.Y or 0
  end
  function _o4707.GetGroundSample(_o5584, _o5585, _o5586, _o5587)
    local _o5588 = Services.Workspace:Raycast(Vector3.new(_o5585, 700, _o5586), Vector3.new(0, -900, 0), _o5587)
    if not _o5588 then
      return nil
    end
    return _o5588.Position.Y, _o5588.Material == Enum.Material.Water
  end
  function _o4707.PlanRoute(_o5589, _o5590, _o5591, _o5592, _o5593)
    local _o5594, _o5595 = 16, (_o5591 - _o5590) * Vector3.new(1, 0, 1)
    local _o5596 = _o5595.Magnitude > _o5589.RouteRange and _o5590 + _o5595.Unit * _o5589.RouteRange or Vector3.new(_o5591.X, _o5590.Y, _o5591.Z)
    local _o5597, _o5598 = math.min(_o5590.X, _o5596.X) - _o5589.RouteMargin, math.min(_o5590.Z, _o5596.Z) - _o5589.RouteMargin
    local _o5599, _o5600, _o5601, _o5602, _o5603, _o5604, _o5605 = math.floor((math.max(_o5590.X, _o5596.X) + _o5589.RouteMargin - _o5597) / _o5594) + 1, math.floor((math.max(_o5590.Z, _o5596.Z) + _o5589.RouteMargin - _o5598) / _o5594) + 1, {}, {}, {}, {}, {}
    local function _o5606(_o5607, _o5608)
      return _o5608 * _o5599 + _o5607
    end
    local function _o5609(_o5610, _o5611)
      return _o5597 + _o5610 * _o5594, _o5598 + _o5611 * _o5594
    end
    local function _o5612(_o5613, _o5614)
      local _o5615 = _o5606(_o5613, _o5614)
      if _o5601[_o5615] == nil then
        local _o5616, _o5617 = _o5609(_o5613, _o5614)
        local _o5618, _o5619 = _o5589:GetGroundSample(_o5616, _o5617, _o5592)
        local _o5620 = false
        for _o5621, _o5622 in ipairs(_o5593 or {}) do
          if (_o5622.X - _o5616) ^ 2 + (_o5622.Z - _o5617) ^ 2 < 144 then
            _o5620 = true
            break
          end
        end
        _o5601[_o5615] = _o5618 and not _o5619 and not _o5620 and _o5618 or false
      end
      return _o5601[_o5615]
    end
    local function _o5623(_o5624)
      table.insert(_o5605, _o5624)
      local _o5625 = #_o5605
      while _o5625 > 1 do
        local _o5626 = math.floor(_o5625 / 2)
        if _o5605[_o5626][1] <= _o5605[_o5625][1] then
          break
        end
        _o5605[_o5626], _o5605[_o5625] = _o5605[_o5625], _o5605[_o5626]
        _o5625 = _o5626
      end
    end
    local function _o5627()
      local _o5628, _o5629 = _o5605[1], table.remove(_o5605)
      if #_o5605 > 0 then
        _o5605[1] = _o5629
        local _o5630 = 1
        while true do
          local _o5631, _o5632, _o5633 = _o5630 * 2, _o5630 * 2 + 1, _o5630
          if _o5605[_o5631] and _o5605[_o5631][1] < _o5605[_o5633][1] then
            _o5633 = _o5631
          end
          if _o5605[_o5632] and _o5605[_o5632][1] < _o5605[_o5633][1] then
            _o5633 = _o5632
          end
          if _o5633 == _o5630 then
            break
          end
          _o5605[_o5633], _o5605[_o5630] = _o5605[_o5630], _o5605[_o5633]
          _o5630 = _o5633
        end
      end
      return _o5628
    end
    local _o5634, _o5635, _o5636, _o5637, _o5638, _o5639 = math.floor((_o5590.X - _o5597) / _o5594 + 0.5), math.floor((_o5590.Z - _o5598) / _o5594 + 0.5), math.floor((_o5596.X - _o5597) / _o5594 + 0.5), math.floor((_o5596.Z - _o5598) / _o5594 + 0.5), math.huge
    _o5601[_o5606(_o5634, _o5635)] = _o5590.Y - _o5589.VehicleRideHeight
    _o5602[_o5606(_o5634, _o5635)] = 0
    _o5623({0, _o5634, _o5635})
    while #_o5605 > 0 and #_o5605 < 20000 do
      local _o5640 = _o5627()
      local _o5641, _o5642 = _o5640[2], _o5640[3]
      local _o5643 = _o5606(_o5641, _o5642)
      if not _o5604[_o5643] then
        _o5604[_o5643] = true
        local _o5644 = math.sqrt((_o5641 - _o5636) ^ 2 + (_o5642 - _o5637) ^ 2)
        if _o5644 < _o5638 then
          _o5639, _o5638 = _o5643, _o5644
        end
        if _o5644 < 1 then
          break
        end
        for _o5645 = -1, 1 do
          for _o5646 = -1, 1 do
            local _o5647, _o5648 = _o5641 + _o5645, _o5642 + _o5646
            if (_o5645 ~= 0 or _o5646 ~= 0) and _o5647 >= 0 and _o5648 >= 0 and _o5647 < _o5599 and _o5648 < _o5600 and not _o5604[_o5606(_o5647, _o5648)] then
              local _o5649, _o5650, _o5651 = _o5612(_o5641, _o5642), _o5612(_o5647, _o5648), _o5645 ~= 0 and _o5646 ~= 0 and 1.4139999999999999 or 1
              if _o5649 and _o5650 and math.abs(_o5650 - _o5649) <= _o5594 * _o5651 * _o5589.VehicleMaxSlope then
                local _o5652, _o5653 = _o5606(_o5647, _o5648), _o5602[_o5643] + _o5651 + math.abs(_o5650 - _o5649) / _o5594
                if not _o5602[_o5652] or _o5653 < _o5602[_o5652] then
                  _o5602[_o5652] = _o5653
                  _o5603[_o5652] = _o5643
                  _o5623({_o5653 + math.sqrt((_o5647 - _o5636) ^ 2 + (_o5648 - _o5637) ^ 2), _o5647, _o5648})
                end
              end
            end
          end
        end
      end
    end
    local _o5654, _o5655 = {}, _o5639
    while _o5655 and _o5603[_o5655] do
      local _o5656, _o5657 = _o5655 % _o5599, math.floor(_o5655 / _o5599)
      local _o5658, _o5659 = _o5609(_o5656, _o5657)
      table.insert(_o5654, 1, Vector3.new(_o5658, _o5601[_o5655] or _o5590.Y, _o5659))
      _o5655 = _o5603[_o5655]
    end
    return _o5654
  end
  function _o4707.GetFootprintHeight(_o5660, _o5661, _o5662, _o5663, _o5664)
    local _o5665 = -math.huge
    for _o5666 = -math.min(_o5663, 6), _o5663, 3 do
      local _o5667 = _o5661 + _o5662 * _o5666
      _o5665 = math.max(_o5665, _o5660:GetSurfaceHeight(_o5667.X, _o5667.Z, _o5664))
    end
    return _o5665
  end
  function _o4707.IsHeadingBlocked(_o5668, _o5669, _o5670, _o5671, _o5672, _o5673)
    for _o5674 = 3, _o5672, 3 do
      local _o5675 = _o5669 + _o5670 * _o5674
      if _o5668:GetSurfaceHeight(_o5675.X, _o5675.Z, _o5673) - _o5671 > math.max(_o5668.VehicleStepHeight, _o5674 * _o5668.VehicleMaxSlope) then
        return true
      end
    end
    return false
  end
  function _o4707.GetClearHeading(_o5676, _o5677, _o5678, _o5679, _o5680, _o5681, _o5682)
    if _o5680 < 4 or not _o5676:IsHeadingBlocked(_o5677, _o5678, _o5679, _o5680, _o5681) then
      return _o5678
    end
    local _o5683 = _o5682.Side or 1
    for _o5684, _o5685 in ipairs({30, 60, 90, 120, 150, -30, -60, -90}) do
      local _o5686 = CFrame.Angles(0, math.rad(_o5685 * _o5683), 0):VectorToWorldSpace(_o5678)
      if not _o5676:IsHeadingBlocked(_o5677, _o5686, _o5679, _o5680, _o5681) then
        _o5682.Side = _o5685 > 0 and _o5683 or -_o5683
        return _o5686
      end
    end
    return _o5678
  end
  function _o4707.RampSpeed(_o5687, _o5688)
    local _o5689 = os.clock()
    if not _o5687.RampUpdated or _o5689 - _o5687.RampUpdated > 0.25 then
      _o5687.RampStarted = _o5689
    end
    _o5687.RampUpdated = _o5689
    return math.min(_o5688, 10 * math.max(_o5688 / 10, 1) ^ ((_o5689 - _o5687.RampStarted) / 1.5))
  end
  function _o4707.StepSurface(_o5690, _o5691, _o5692, _o5693, _o5694, _o5695, _o5696, _o5697, _o5698)
    local _o5699 = _o5692.Position
    local _o5700 = (_o5693 - _o5699) * Vector3.new(1, 0, 1)
    if _o5700.Magnitude < 4 then
      return true
    end
    local _o5701, _o5702 = _o5691:IsA("Model") and 9 or 1, _o5690:GetSurfaceHeight(_o5699.X, _o5699.Z, _o5696) + _o5697
    local _o5703 = _o5690:GetClearHeading(_o5699, _o5700.Unit, _o5702, math.min(_o5700.Magnitude, 24), _o5696, _o5698)
    local _o5704 = _o5690:GetFootprintHeight(_o5699, _o5703, _o5701, _o5696) + _o5697
    if _o5699.Y - _o5704 > _o5690.VehicleAirborneHeight then
      _o5692.AssemblyLinearVelocity = Vector3.new(0, math.min(_o5692.AssemblyLinearVelocity.Y, 0), 0)
      _o5692.AssemblyAngularVelocity = Vector3.zero
      return false
    end
    local _o5705 = _o5699 + _o5703 * math.min(_o5694 * _o5695, _o5700.Magnitude)
    local _o5706 = _o5690:GetFootprintHeight(_o5705, _o5703, _o5701, _o5696) + _o5697 - _o5699.Y
    if _o5706 > _o5690.VehicleStepHeight then
      _o5698.Blocked = _o5699 + _o5703 * _o5701
      return false
    elseif _o5706 < -_o5690.VehicleAirborneHeight then
      _o5706 = 0
    end
    _o5691:PivotTo(_o5691:GetPivot() + Vector3.new(_o5705.X - _o5699.X, _o5706, _o5705.Z - _o5699.Z))
    _o5692.AssemblyLinearVelocity = Vector3.zero
    _o5692.AssemblyAngularVelocity = Vector3.zero
    return false
  end
  function _o4707.StepRoot(_o5707, _o5708, _o5709, _o5710, _o5711)
    local _o5712 = _o5709 - _o5708.Position
    if _o5712.Magnitude < 1.2 then
      _o5708.AssemblyLinearVelocity = Vector3.zero
      return true
    end
    _o5708.CFrame = CFrame.new(_o5708.Position + _o5712.Unit * math.min(_o5710 * _o5711, _o5712.Magnitude)) * (_o5708.CFrame - _o5708.Position)
    _o5708.AssemblyLinearVelocity = Vector3.zero
    return false
  end
  function _o4707.HoldRoot(_o5713, _o5714, _o5715)
    _o5714.CFrame = CFrame.new(_o5715) * (_o5714.CFrame - _o5714.Position)
    _o5714.AssemblyLinearVelocity = Vector3.zero
  end
  function _o4707.ComputePath(_o5716, _o5717, _o5718)
    local _o5719 = Services.PathfindingService:CreatePath({AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, AgentCanClimb = true, WaypointSpacing = 6})
    local _o5720 = pcall(_o5719.ComputeAsync, _o5719, _o5717, _o5718)
    if not _o5720 or _o5719.Status ~= Enum.PathStatus.Success then
      return nil
    end
    local _o5721 = {}
    for _o5722, _o5723 in ipairs(_o5719:GetWaypoints()) do
      table.insert(_o5721, _o5723.Position + Vector3.new(0, 3, 0))
    end
    return _o5721
  end
  function _o4707.ReleaseSeat(_o5724, _o5725)
    local _o5726 = _o5725 and _o5725.SeatPart
    local _o5727 = _o5726 and _o5726:FindFirstChild("SeatWeld")
    if _o5726 then
      _o5725.Sit = false
    end
    if _o5727 then
      _o5727:Destroy()
    end
  end
  function _o4707.SetSeatingEnabled(_o5728, _o5729, _o5730)
    if _o5729 then
      _o5729:SetStateEnabled(Enum.HumanoidStateType.Seated, _o5730)
    end
    local _o5731 = Utility:GetHookRegistry()
    if _o5730 then
      for _o5732 in pairs(_o5731.JailbreakBlockedSeats or {}) do
        _o5732.CanTouch = true
      end
      _o5731.JailbreakBlockedSeats = nil
    elseif not _o5731.JailbreakBlockedSeats then
      local _o5733 = Services.Workspace:FindFirstChild("Vehicles")
      _o5731.JailbreakBlockedSeats = {}
      for _o5734, _o5735 in ipairs(Services.Workspace:GetDescendants()) do
        if _o5735:IsA("Seat") and _o5735.CanTouch and not (_o5733 and _o5735:IsDescendantOf(_o5733)) then
          _o5735.CanTouch = false
          _o5731.JailbreakBlockedSeats[_o5735] = true
        end
      end
    end
  end
  function _o4707.WalkTo(_o5736, _o5737, _o5738, _o5739)
    local _o5740, _o5741 = _o5736:GetRoot(Utility:GetCharacter()), Utility:GetHumanoid()
    local _o5742 = _o5740 and _o5736:ComputePath(_o5740.Position, _o5737)
    if not _o5742 then
      return false
    end
    return _o5736:FollowWaypoints(_o5742, _o5738, _o5739, _o5741)
  end
  function _o4707.IgnoreOwnVehicle(_o5743, _o5744)
    local _o5745, _o5746 = _o5743:GetOwnVehicle(), Instance.new("Folder")
    for _o5747, _o5748 in ipairs(_o5745 and _o5744 and _o5745:GetDescendants() or {}) do
      if _o5748:IsA("BasePart") and _o5748.CanCollide then
        for _o5749, _o5750 in ipairs(_o5744:GetDescendants()) do
          if _o5750:IsA("BasePart") then
            local _o5751 = Instance.new("NoCollisionConstraint")
            _o5751.Part0, _o5751.Part1 = _o5748, _o5750
            _o5751.Parent = _o5746
          end
        end
      end
    end
    _o5746.Parent = Utility:GetCamera()
    return _o5746
  end
  function _o4707.FollowWaypoints(_o5752, _o5753, _o5754, _o5755, _o5756)
    local _o5757, _o5758, _o5759, _o5760 = _o5752:GetRoot(Utility:GetCharacter()), 1, 0, 10
    if not _o5757 then
      return false
    end
    for _o5761 = 2, #_o5753 do
      _o5760 = _o5760 + (_o5753[_o5761] - _o5753[_o5761 - 1]).Magnitude / _o5754
    end
    _o5752:SetSeatingEnabled(_o5756, false)
    local _o5762 = _o5752:IgnoreOwnVehicle(_o5757.Parent)
    local function _o5763()
      _o5762:Destroy()
      _o5752:SetSeatingEnabled(_o5756, true)
    end
    local _o5764, _o5765, _o5766 = _o5752:CreateTravelParams({_o5757.Parent}), nil, nil
    local _o5775 = _o4741(function(_o5767)
      _o5759 = _o5759 + _o5767
      _o5752:ReleaseSeat(_o5756)
      local _o5768 = _o5757.Position
      if _o5765 and (_o5768 - _o5765).Magnitude > _o5754 * _o5767 + 4 then
        local _o5769, _o5770, _o5771, _o5772 = _o5758, math.huge, math.huge
        for _o5773 = 1, math.min(_o5758, #_o5753) do
          local _o5774 = (_o5753[_o5773] - _o5768).Magnitude
          if _o5774 < _o5770 then
            _o5769, _o5770 = _o5773, _o5774
          end
          if _o5774 < _o5771 and _o5752:IsRouteClear(_o5768, _o5753[_o5773], _o5764) then
            _o5772, _o5771 = _o5773, _o5774
          end
        end
        _o5758 = _o5772 or _o5769
        _o5766 = _o5759 + 0.5
        _o5760 = _o5760 + 5
        _o5752.RouteResets = (_o5752.RouteResets or 0) + 1
      end
      if _o5766 and _o5759 < _o5766 then
        _o5757.AssemblyLinearVelocity = Vector3.zero
        _o5765 = _o5757.Position
        return
      end
      if _o5753[_o5758] and _o5752:StepRoot(_o5757, _o5753[_o5758], _o5754, _o5767) then
        _o5758 = _o5758 + 1
      end
      _o5765 = _o5757.Position
    end, _o5763)
    while _o5758 <= #_o5753 and _o5759 < _o5760 and _o5757.Parent and (not _o5755 or _o5755()) do
      task.wait()
    end
    _o5775:Disconnect()
    _o5763()
    return _o5758 > #_o5753
  end
  function _o4707.MoveTo(_o5776, _o5777, _o5778, _o5779)
    return _o5776:FollowWaypoints({_o5777}, _o5778, _o5779, Utility:GetHumanoid())
  end
  function _o4707.GetDoorTouches(_o5780, _o5781, _o5782)
    local _o5783 = {}
    for _o5784, _o5785 in ipairs(Services.CollectionService:GetTagged("Door")) do
      local _o5786 = _o5785:FindFirstChild("Touch")
      local _o5787, _o5788 = _o5786 and (_o5786:IsA("BasePart") and _o5786 or _o5786:IsA("ObjectValue") and _o5786.Value), _o5785:FindFirstChild("Settings")
      if _o5787 and _o5787:IsA("BasePart") and (_o5787.Position - _o5781).Magnitude <= _o5782 and not (_o5788 and string.find(_o5788.Value, "Key:true", 1, true)) then
        table.insert(_o5783, _o5787)
      end
    end
    table.sort(_o5783, function(_o5789, _o5790)
      return (_o5789.Position - _o5781).Magnitude < (_o5790.Position - _o5781).Magnitude
    end)
    return _o5783
  end
  function _o4707.OpenDoor(_o5791, _o5792, _o5793, _o5794)
    local _o5795 = _o5791:GetRoot(Utility:GetCharacter())
    if not _o5795 then
      return false
    end
    local _o5796 = (_o5795.Position - _o5792.Position) * Vector3.new(1, 0, 1)
    local _o5797 = _o5792.Position + (_o5796.Magnitude > 0.10000000000000001 and _o5796.Unit or Vector3.xAxis) * (math.max(_o5792.Size.X, _o5792.Size.Z) / 2 + 3)
    if not _o5791:WalkTo(_o5797, _o5793, _o5794) then
      return false
    end
    _o5791:MoveTo(Vector3.new(_o5792.Position.X, _o5795.Position.Y, _o5792.Position.Z), 12, _o5794)
    task.wait(0.29999999999999999)
    return true
  end
  function _o4707.IsLineClear(_o5798, _o5799, _o5800)
    local _o5801 = _o5798:CreateTravelParams()
    for _o5802, _o5803 in ipairs({0, -1.8}) do
      local _o5804 = Vector3.new(0, _o5803, 0)
      if Services.Workspace:Raycast(_o5799 + _o5804, _o5800 - _o5799, _o5801) then
        return false
      end
    end
    return true
  end
  function _o4707.IsIndoors(_o5805, _o5806)
    return Services.Workspace:Raycast(_o5806, Vector3.new(0, 60, 0), _o5805:CreateTravelParams()) ~= nil
  end
  function _o4707.LeaveBuilding(_o5807, _o5808, _o5809)
    local _o5810 = _o5807:GetRoot(Utility:GetCharacter())
    if not _o5810 or not _o5807:IsIndoors(_o5810.Position) then
      return true
    end
    for _o5811, _o5812 in ipairs(_o5807:GetDoorTouches(_o5810.Position, 50)) do
      local _o5813 = Vector3.new(_o5812.Position.X, _o5810.Position.Y, _o5812.Position.Z)
      local _o5814 = (_o5810.Position - _o5813) * Vector3.new(1, 0, 1)
      local _o5815 = _o5813 + (_o5814.Magnitude > 0.10000000000000001 and _o5814.Unit or Vector3.xAxis) * 3
      if _o5807:IsLineClear(_o5810.Position, _o5815) or _o5807:WalkTo(_o5815, _o5808, _o5809) then
        _o5807:MoveTo(_o5815, _o5808, _o5809)
        _o5807:MoveTo(_o5813, 12, _o5809)
        task.wait(0.40000000000000002)
        local _o5816 = _o5813 - (_o5815 - _o5813).Unit * 8
        if _o5807:IsLineClear(_o5810.Position, _o5816) then
          _o5807:MoveTo(_o5816, _o5808, _o5809)
        end
        if not _o5807:IsIndoors(_o5810.Position) then
          return true
        end
      end
    end
    return not _o5807:IsIndoors(_o5810.Position)
  end
  function _o4707.NudgeToward(_o5817, _o5818, _o5819, _o5820, _o5821)
    local _o5822 = (_o5819 - _o5818.Position) * Vector3.new(1, 0, 1)
    if _o5822.Magnitude < 1 then
      return
    end
    local _o5823, _o5824 = _o5817:CreateTravelParams(), _o5822.Magnitude
    for _o5825, _o5826 in ipairs({0, -1.8}) do
      local _o5827 = Services.Workspace:Raycast(_o5818.Position + Vector3.new(0, _o5826, 0), _o5822, _o5823)
      if _o5827 then
        _o5824 = math.min(_o5824, (_o5827.Position - (_o5818.Position + Vector3.new(0, _o5826, 0))).Magnitude)
      end
    end
    if _o5824 > 2 then
      _o5817:MoveTo(_o5818.Position + _o5822.Unit * (_o5824 - 1.5), _o5820, _o5821)
    end
  end
  function _o4707.HasSight(_o5828, _o5829, _o5830)
    local _o5831 = Services.Workspace:Raycast(_o5829, _o5830.Position - _o5829, _o5828:CreateTravelParams())
    return _o5831 == nil or _o5831.Instance == _o5830 or _o5831.Instance:IsDescendantOf(_o5830.Parent) or (_o5831.Position - _o5830.Position).Magnitude < 3
  end
  function _o4707.CanReach(_o5832, _o5833, _o5834, _o5835)
    return (_o5834.Position - _o5833.Position).Magnitude <= _o5835 + 1 and _o5832:HasSight(_o5833.Position + Vector3.new(0, 2.5, 0), _o5834)
  end
  function _o4707.ReachPart(_o5836, _o5837, _o5838, _o5839, _o5840)
    local _o5841 = _o5836:GetRoot(Utility:GetCharacter())
    if not _o5841 then
      return false
    end
    if _o5836:CanReach(_o5841, _o5837, _o5838) then
      return true
    end
    local _o5842 = {}
    for _o5843 = 3, 13.5, 1.5 do
      for _o5844 = 0, 15 do
        local _o5845 = _o5844 / 16 * math.pi * 2
        local _o5846 = _o5837.Position + Vector3.new(math.cos(_o5845) * _o5843, 4, math.sin(_o5845) * _o5843)
        local _o5847 = Services.Workspace:Raycast(_o5846, Vector3.new(0, -14, 0), _o5836:CreateTravelParams())
        local _o5848 = _o5847 and _o5847.Position + Vector3.new(0, 1.5, 0)
        if _o5848 and _o5847.Position.Y < _o5837.Position.Y - 1 and _o5836:HasSight(_o5848 + Vector3.new(0, 3, 0), _o5837) then
          table.insert(_o5842, _o5848)
        end
      end
    end
    table.sort(_o5842, function(_o5849, _o5850)
      return (_o5849 - _o5841.Position).Magnitude < (_o5850 - _o5841.Position).Magnitude
    end)
    for _o5851 = 1, 2 do
      if _o5851 == 2 then
        for _o5852, _o5853 in ipairs(_o5836:GetDoorTouches(_o5837.Position, 60)) do
          _o5836:OpenDoor(_o5853, _o5839, _o5840)
        end
      end
      local _o5854 = 0
      for _o5855, _o5856 in ipairs(_o5842) do
        local _o5857 = Vector3.new(_o5856.X, _o5841.Position.Y, _o5856.Z)
        local _o5858 = _o5836:IsLineClear(_o5841.Position, _o5857) and {_o5857}
        if not _o5858 and _o5854 < 10 then
          _o5854 = _o5854 + 1
          _o5858 = _o5836:ComputePath(_o5841.Position, _o5856)
        end
        if _o5858 then
          _o5836:FollowWaypoints(_o5858, _o5839, _o5840, Utility:GetHumanoid())
          for _o5859, _o5860 in ipairs(_o5842) do
            if _o5836:CanReach(_o5841, _o5837, _o5838) then
              return true
            end
            local _o5861 = Vector3.new(_o5860.X, _o5841.Position.Y, _o5860.Z)
            if (_o5860 - _o5837.Position).Magnitude < (_o5841.Position - _o5837.Position).Magnitude and _o5836:IsLineClear(_o5841.Position, _o5861) then
              _o5836:MoveTo(_o5861, _o5839, _o5840)
            end
          end
          _o5836:NudgeToward(_o5841, _o5837.Position, _o5839, _o5840)
          if _o5836:CanReach(_o5841, _o5837, _o5838) then
            return true
          end
        end
      end
    end
    return _o5836:CanReach(_o5841, _o5837, _o5838)
  end
  function _o4707.DriveTo(_o5862, _o5863, _o5864, _o5865)
    local _o5866 = _o5862:GetLocalVehicle()
    local _o5867 = _o5866 and _o5866.PrimaryPart
    if not _o5867 then
      return false
    end
    local _o5868, _o5869, _o5870, _o5871, _o5872, _o5873 = _o5862:CreateTravelParams({_o5866}), {}, false, 0, (_o5863 - _o5867.Position).Magnitude / _o5864 * 3 + 20, {}
    local _o5874, _o5875, _o5876, _o5877, _o5878 = _o5862:PlanRoute(_o5867.Position, _o5863, _o5868, _o5873), 1, math.huge, 0, false
    local _o5884 = _o4741(function(_o5879)
      _o5871 = _o5871 + _o5879
      if _o5870 or _o5878 or not _o5866.PrimaryPart then
        return
      end
      local _o5880 = _o5866.PrimaryPart.Position
      local _o5881 = ((_o5863 - _o5880) * Vector3.new(1, 0, 1)).Magnitude
      if _o5869.Last and ((_o5880 - _o5869.Last) * Vector3.new(1, 0, 1)).Magnitude > _o5864 * _o5879 + 20 then
        _o5864 = math.max(_o5864 * 0.84999999999999998, _o5862.VehicleMinSpeed)
        _o5862.ThrottledSpeed = _o5864
      end
      _o5869.Last = _o5880
      if _o5881 < _o5876 - 15 then
        _o5876, _o5877 = _o5881, _o5871
      elseif _o5871 - _o5877 > 4 then
        if _o5881 < 30 then
          _o5870 = true
          return
        end
        table.insert(_o5873, _o5874[_o5875] or _o5880 + ((_o5863 - _o5880) * Vector3.new(1, 0, 1)).Unit * 12)
        _o5869.Side = -(_o5869.Side or 1)
        _o5876, _o5877 = _o5881, _o5871
        _o5878 = true
        return
      end
      if _o5869.Blocked then
        table.insert(_o5873, _o5869.Blocked)
        _o5869.Blocked = nil
        _o5869.Side = -(_o5869.Side or 1)
        _o5878 = _o5871 - (_o5869.PlannedAt or -10) > 0.5
        if _o5878 then
          _o5869.PlannedAt = _o5871
          return
        end
      end
      local _o5882 = _o5874[_o5875]
      while _o5882 and ((_o5882 - _o5880) * Vector3.new(1, 0, 1)).Magnitude < 10 do
        _o5875 = _o5875 + 1
        _o5882 = _o5874[_o5875]
      end
      if not _o5882 and _o5881 > _o5862.RouteRange * 0.5 and #_o5874 > 0 then
        _o5878 = true
        return
      end
      local _o5883 = _o5862:StepSurface(_o5866, _o5866.PrimaryPart, _o5882 or _o5863, _o5862:RampSpeed(_o5864), _o5879, _o5868, _o5862.VehicleRideHeight, _o5869)
      _o5870 = _o5883 and not _o5882
    end)
    while not _o5870 and _o5871 < _o5872 and _o5862:GetLocalVehicle() == _o5866 and (not _o5865 or _o5865()) do
      if _o5878 and _o5866.PrimaryPart then
        _o5874 = _o5862:PlanRoute(_o5866.PrimaryPart.Position, _o5863, _o5868, _o5873)
        _o5875 = 1
        _o5878 = false
      end
      task.wait()
    end
    _o5884:Disconnect()
    return _o5870
  end
  function _o4707.GetRouteNetwork(_o5885)
    return _o4747()
  end
  function _o4707.GetRouteData(_o5886)
    return _o4708
  end
  function _o4707.GetHubPosition(_o5887, _o5888)
    local _o5889 = _o4708.Endpoints and _o4708.Endpoints[_o5888]
    if _o5889 then
      return Vector3.new(_o5889[1], _o5889[2], _o5889[3])
    end
    for _o5890, _o5891 in ipairs(_o5887:GetRouteNetwork()) do
      if _o5891.From == _o5888 then
        return _o5891.Points[1]
      elseif _o5891.To == _o5888 then
        return _o5891.Points[#_o5891.Points]
      end
    end
    return nil
  end
  function _o4707.GetRobberyBase(_o5892, _o5893)
    if _o5892.RobberyLeaves[_o5893] then
      return _o5892.RobberyLeaves[_o5893]
    end
    if string.match(_o5893, "^Bank %d") then
      return "Bank"
    end
    for _o5894, _o5895 in pairs(_o5892.RobberyVariants) do
      if table.find(_o5895, _o5893) then
        return _o5894
      end
    end
    return _o5893
  end
  function _o4707.PickRobberyVariant(_o5896, _o5897, _o5898)
    local _o5899, _o5900, _o5901 = _o5896.RobberyVariants[_o5897], _o5897, math.huge
    _o5898 = _o5896:GetHubPosition(_o5897) or _o5898
    for _o5902, _o5903 in ipairs(_o5899 or {}) do
      local _o5904, _o5905 = _o4708.Robberies and _o4708.Robberies[_o5903], nil
      for _o5906, _o5907 in ipairs(_o5904 or {}) do
        if _o5907.Window then
          _o5905 = Vector3.new(_o5907[1], _o5907[2], _o5907[3])
          break
        end
      end
      local _o5908 = _o5905 and _o5896:PickJewelryWindow(_o5905)
      local _o5909 = _o5908 and _o5908:FindFirstChild("LaserWindowFull")
      local _o5910 = _o5909 and _o5896:IsJewelryWindowBroken(_o5908) and (_o5909.Position - _o5905).Magnitude < 25
      local _o5911 = _o5905 and (_o5910 and -1 or (_o5905 - _o5898).Magnitude)
      if _o5911 and _o5911 < _o5901 then
        _o5900, _o5901 = _o5903, _o5911
      end
    end
    return _o5900
  end
  function _o4707.GetRobberyPath(_o5912, _o5913)
    local _o5914, _o5915 = _o4708.Robberies and _o4708.Robberies[_o5913], _o5912:GetParentPath(_o5913)
    local _o5916 = _o5915 and _o4708.Robberies[_o5915][#_o4708.Robberies[_o5915]]
    local _o5917 = _o5916 and Vector3.new(_o5916[1], _o5916[2], _o5916[3]) or _o5912:GetHubPosition(_o5912:GetRobberyBase(_o5913))
    if not _o5914 or #_o5914 == 0 or not _o5917 then
      return nil
    end
    local _o5918 = {_o5917 + Vector3.new(0, 3, 0)}
    for _o5919, _o5920 in ipairs(_o5914) do
      _o5918[_o5919 + 1] = Vector3.new(_o5920[1], _o5920[2] + 3, _o5920[3])
    end
    return _o5918
  end
  function _o4707.CastBody(_o5921, _o5922, _o5923, _o5924, _o5925)
    local _o5926 = (_o5923 - _o5922) * Vector3.new(1, 0, 1)
    if _o5926.Magnitude < 0.10000000000000001 then
      return nil
    end
    local _o5927 = _o5922 + Vector3.new(0, _o5925 and -0.59999999999999998 or 0.5, 0)
    return Services.Workspace:Blockcast(CFrame.lookAt(_o5927, _o5927 + _o5926), Vector3.new(3, _o5925 and 4 or 3.5, 1), _o5923 - _o5922, _o5924)
  end
  function _o4707.IsPillar(_o5928, _o5929)
    return _o5929:IsA("BasePart") and (_o5929.Size.Y >= 6 and _o5929.Size.X <= 20 and _o5929.Size.Z <= 20 or _o5929:IsA("MeshPart") and _o5929.Material == Enum.Material.Glass and string.match(_o5929.Name, "^%d+$") ~= nil)
  end
  function _o4707.GetPillarDetour(_o5930, _o5931, _o5932, _o5933, _o5934)
    local _o5935, _o5936 = (_o5932 - _o5931) * Vector3.new(1, 0, 1), math.abs(_o5932.Y - _o5931.Y) < 1.5 and _o5930:CastBody(_o5931, _o5932, _o5934 or _o5933, _o5934 ~= nil)
    if not _o5936 or not _o5930:IsPillar(_o5936.Instance) then
      return nil
    end
    local _o5937 = _o5935.Unit
    local _o5938, _o5939 = _o5937:Cross(Vector3.yAxis), _o5935.Magnitude
    for _o5940, _o5941 in ipairs({5, 3.5}) do
      local _o5942 = {_o5936.Instance}
      for _o5943 = 1, 4 do
        local _o5944, _o5945, _o5946, _o5947 = math.huge, -math.huge, math.huge, -math.huge
        for _o5948, _o5949 in ipairs(_o5942) do
          for _o5950 = -1, 1, 2 do
            for _o5951 = -1, 1, 2 do
              local _o5952 = (_o5949.CFrame * CFrame.new(_o5949.Size.X / 2 * _o5950, 0, _o5949.Size.Z / 2 * _o5951)).Position - _o5931
              _o5944, _o5945 = math.min(_o5944, _o5952:Dot(_o5937)), math.max(_o5945, _o5952:Dot(_o5937))
              _o5946, _o5947 = math.min(_o5946, _o5952:Dot(_o5938)), math.max(_o5947, _o5952:Dot(_o5938))
            end
          end
        end
        _o5944, _o5945 = math.max(_o5944 - _o5941, 0), math.min(_o5945 + _o5941, _o5939)
        local _o5953, _o5954, _o5955
        for _o5956, _o5957 in ipairs({_o5947 + _o5941, _o5946 - _o5941}) do
          local _o5958, _o5959, _o5960 = {_o5931 + _o5937 * _o5944, _o5931 + _o5937 * _o5944 + _o5938 * _o5957, _o5931 + _o5937 * _o5945 + _o5938 * _o5957, _o5931 + _o5937 * _o5945}, _o5931, true
          for _o5961, _o5962 in ipairs({_o5958[1], _o5958[2], _o5958[3], _o5958[4], _o5932}) do
            local _o5963 = _o5930:CastBody(_o5959, _o5962, _o5933)
            if _o5963 then
              _o5955, _o5960 = _o5955 or _o5963.Instance, false
              break
            end
            _o5959 = _o5962
          end
          if _o5960 and math.abs(_o5957) < (_o5954 or math.huge) then
            _o5953, _o5954 = _o5958, math.abs(_o5957)
          end
        end
        if _o5953 then
          return _o5953
        end
        if not _o5955 or table.find(_o5942, _o5955) or not _o5930:IsPillar(_o5955) then
          break
        end
        table.insert(_o5942, _o5955)
      end
    end
    return nil
  end
  function _o4707.AvoidPillars(_o5964, _o5965)
    local _o5966 = _o5964:GetJewelry()
    local _o5967, _o5968, _o5969, _o5970, _o5971 = _o5966 and _o5966:FindFirstChild("Floors"), RaycastParams.new(), RaycastParams.new(), {_o5965[1]}, {}
    _o5968.FilterType = Enum.RaycastFilterType.Include
    _o5968.FilterDescendantsInstances = {_o5967}
    _o5968.RespectCanCollide = true
    for _o5972, _o5973 in ipairs(_o5967 and _o5967:GetDescendants() or {}) do
      if _o5973:IsA("BasePart") and _o5973.CanCollide and _o5964:IsPillar(_o5973) then
        table.insert(_o5971, _o5973)
      end
    end
    _o5969.FilterType = Enum.RaycastFilterType.Include
    _o5969.FilterDescendantsInstances = _o5971
    for _o5974 = 2, #_o5965 do
      for _o5975, _o5976 in ipairs(_o5967 and _o5964:GetPillarDetour(_o5965[_o5974 - 1], _o5965[_o5974], _o5968, _o5969) or {}) do
        table.insert(_o5970, _o5976)
      end
      table.insert(_o5970, _o5965[_o5974])
    end
    return _o5970
  end
  function _o4707.GetParentPath(_o5977, _o5978)
    for _o5979, _o5980 in pairs(_o4708.Robberies or {}) do
      if _o5979 ~= _o5978 and _o5980.Return and (_o5980.Leave == _o5978 or _o5980.Leave == "Bank Layout" and string.match(_o5978, "^Bank %d")) then
        return _o5979
      end
    end
    return nil
  end
  function _o4707.WalkRobberyPath(_o5981, _o5982, _o5983, _o5984, _o5985, _o5986, _o5987)
    _o5982 = _o5981:GetParentPath(_o5982) or _o5982
    local _o5988 = _o4708.Robberies and _o4708.Robberies[_o5982]
    _o5987(true, not _o5988 or _o5988.Noclip ~= false)
    local _o5989, _o5990, _o5991 = pcall(_o5981.FollowRobberyPath, _o5981, _o5982, _o5983, _o5984, _o5985, _o5986)
    _o5987(false, false)
    if not _o5989 then
      error(_o5990, 0)
    end
    return _o5990, _o5991
  end
  function _o4707.FollowRobberyPath(_o5992, _o5993, _o5994, _o5995, _o5996, _o5997, _o5998)
    local _o5999, _o6000, _o6001, _o6002, _o6003 = _o4708.Robberies and _o4708.Robberies[_o5993], _o5992:GetRobberyPath(_o5993), _o5992:GetRoot(Utility:GetCharacter()), {}, false
    if not _o6000 or not _o6001 or not _o5992:LeaveVehicle() then
      return false, false
    end
    if _o5998 then
      _o6000[1] = _o6001.Position
    end
    for _o6004, _o6005 in ipairs(_o5999) do
      _o6002[_o6004] = _o6005.Rob or _o6005.Window
    end
    if _o5996 and _o5997 and not next(_o6002) then
      local _o6006 = 1
      for _o6007 = 2, #_o5999 do
        if (_o6000[_o6007 + 1] - _o5997).Magnitude < (_o6000[_o6006 + 1] - _o5997).Magnitude then
          _o6006 = _o6007
        end
      end
      _o6002[_o6006] = true
    end
    if (_o6001.Position - _o6000[1]).Magnitude > 15 and not _o5992:WalkTo(_o6000[1], _o5994, _o5995) then
      return false, false
    end
    local _o6008, _o6009, _o6010, _o6011 = {_o6000[1]}, 0, 1, 1
    for _o6012 in pairs(_o6002) do
      _o6009 = math.max(_o6009, _o6012)
    end
    while _o6010 >= 1 and _o6010 <= #_o5999 do
      local _o6013, _o6014, _o6015 = _o5999[_o6010], _o5998 and _o6011 > 0 and _o6010 == 1, _o6011 > 0 and _o6002[_o6010]
      local _o6016, _o6017, _o6018 = _o6011 > 0 and _o6013.GoTo, _o6013.CallElevator and _o5999[_o6010 + _o6011] and _o5999[_o6010 + _o6011].Elevator, not _o6014 and _o6013.Elevator
      table.insert(_o6008, _o6000[_o6010 + 1])
      if _o6013.Wait or _o6017 or _o6018 or _o6015 or _o6016 or _o6010 == (_o6011 > 0 and #_o5999 or 1) then
        if not _o5992:FollowWaypoints(_o5992.PillarPaths[_o5993] and _o5992:AvoidPillars(_o6008) or _o6008, _o5994, _o5995, Utility:GetHumanoid()) then
          return false, _o6003
        end
        local _o6019 = _o6015 and _o5996 and _o5996(_o6013, _o6000, _o6010)
        if _o6019 == "Fail" then
          return false, _o6003
        end
        _o6003 = _o6019 and true or _o6003
        if _o6015 and _o5996 and _o6019 ~= "Inside" then
          _o5992:MoveTo(_o6000[_o6010 + 1], _o5994, _o5995)
        end
        if _o6013.Wait then
          task.wait(_o6013.Wait)
        end
        if _o6017 and not _o5992:CallCasinoElevator(_o5995) then
          return false, _o6003
        end
        if _o6018 then
          if not _o5992:RideCasinoElevator(_o6018, _o5995) then
            return false, _o6003
          end
          _o6008 = {_o6001.Position}
        else
          _o6008 = _o6019 == "Inside" and {} or {_o6000[_o6010 + 1]}
        end
        if _o6019 == "Skip" then
          _o6010, _o6016 = _o6009, _o5999[_o6009].GoTo
        end
      end
      if _o6016 then
        _o6010, _o6011 = math.clamp(_o6016, 1, #_o5999), -1
      else
        _o6010 = _o6010 + _o6011
      end
    end
    local _o6020 = _o5992:GetLeaveName(_o5999.Leave)
    local _o6021 = _o6020 and _o6020 ~= _o5993 and _o4708.Robberies[_o6020]
    if _o6021 and #_o6021 > 0 then
      local _o6022, _o6023 = _o5992:FollowRobberyPath(_o6020, _o5994, _o5995, _o5996, nil, true)
      _o6003 = _o6023 or _o6003
      if not _o6022 then
        return false, _o6003
      end
      _o6008 = {}
    end
    if _o5999.Return and _o6011 > 0 then
      for _o6024 = _o6021 and #_o6000 or #_o6000 - 1, 2, -1 do
        table.insert(_o6008, _o6000[_o6024])
      end
      if not _o5992:FollowWaypoints(_o6008, _o5994, _o5995, Utility:GetHumanoid()) then
        return false, _o6003
      end
    end
    return true, _o6003
  end
  _o4707.RouteRevision = 0
  function _o4707.RefreshRoutes(_o6025)
    _o4720 = nil
    _o6025.RouteRevision = _o6025.RouteRevision + 1
  end
  function _o4707.SerializeRoutes(_o6026)
    local _o6027, _o6028 = {}, {}
    local function _o6029(_o6030)
      local _o6031 = {}
      for _o6032, _o6033 in ipairs(_o6030) do
        local _o6034 = {}
        for _o6035, _o6036 in ipairs(_o6033) do
          _o6034[_o6035] = tostring(math.floor(_o6036 * 10 + 0.5) / 10)
        end
        if _o6033.Wait then
          table.insert(_o6034, "Wait = " .. tostring(math.floor(_o6033.Wait * 10 + 0.5) / 10))
        end
        if _o6033.Door then
          table.insert(_o6034, "Door = true")
        end
        if _o6033.Rob then
          table.insert(_o6034, "Rob = true")
        end
        if _o6033.Window then
          table.insert(_o6034, "Window = true")
        end
        if _o6033.GoTo then
          table.insert(_o6034, "GoTo = " .. _o6033.GoTo)
        end
        if _o6033.Elevator then
          table.insert(_o6034, string.format("Elevator = %q", _o6033.Elevator))
        end
        if _o6033.CallElevator then
          table.insert(_o6034, "CallElevator = true")
        end
        if _o6033.Note then
          table.insert(_o6034, string.format("Note = %q", _o6033.Note))
        end
        table.insert(_o6031, "{" .. table.concat(_o6034, ", ") .. "}")
      end
      return table.concat(_o6031, ", ")
    end
    for _o6037, _o6038 in ipairs(_o4708.Shared or {}) do
      table.insert(_o6028, string.format("\t{Name = %q, Host = %q, Last = %q, Points = {%s}},", _o6038.Name, _o6038.Host, _o6038.Last, _o6029(_o6038.Points)))
    end
    for _o6039, _o6040 in ipairs(_o4708.Edges) do
      table.insert(_o6027, string.format("\t{From = %q, To = %q, %sPoints = {%s}},", _o6040.From, _o6040.To, _o6040.Shared and string.format("Shared = %q, ", _o6040.Shared) or "", _o6029(_o6040.Points)))
    end
    local _o6041, _o6042 = {}, {}
    for _o6043 in pairs(_o4708.Endpoints or {}) do
      table.insert(_o6042, _o6043)
    end
    table.sort(_o6042)
    for _o6044, _o6045 in ipairs(_o6042) do
      local _o6046 = _o4708.Endpoints[_o6045]
      table.insert(_o6041, string.format("\t[%q] = %s,", _o6045, _o6029({{_o6046[1], _o6046[2], _o6046[3]}})))
    end
    local _o6047, _o6048 = {}, {}
    for _o6049 in pairs(_o4708.Robberies or {}) do
      table.insert(_o6048, _o6049)
    end
    table.sort(_o6048)
    for _o6050, _o6051 in ipairs(_o6048) do
      if #_o4708.Robberies[_o6051] > 0 then
        table.insert(_o6047, string.format("\t[%q] = {%s%s},", _o6051, (_o4708.Robberies[_o6051].Return and "Return = true, " or "") .. (_o4708.Robberies[_o6051].Noclip == false and "Noclip = false, " or "") .. (_o4708.Robberies[_o6051].Leave and string.format("Leave = %q, ", _o4708.Robberies[_o6051].Leave) or ""), _o6029(_o4708.Robberies[_o6051])))
      end
    end
    return table.concat({"local JailbreakRoutes = {}", "", "JailbreakRoutes.PlaceVersion = " .. _o4708.PlaceVersion, "JailbreakRoutes.SnapRange = " .. _o4708.SnapRange, "", "JailbreakRoutes.Endpoints = {", table.concat(_o6041, "\n"), "}", "", "JailbreakRoutes.Shared = {", table.concat(_o6028, "\n"), "}", "", "JailbreakRoutes.Edges = {", table.concat(_o6027, "\n"), "}", "", "JailbreakRoutes.Robberies = {", table.concat(_o6047, "\n"), "}", "", "return JailbreakRoutes", ""}, "\n")
  end
  function _o4707.FindRoutePath(_o6052, _o6053, _o6054)
    local _o6055 = _o6052:GetRouteNetwork()
    local _o6056, _o6057 = _o4766(_o6055, _o6053), _o4766(_o6055, _o6054)
    if not _o6056 or _o6057.Distance > _o4708.SnapRange or _o6056.Distance + _o6057.Distance >= _o4721(_o6054, _o6053) then
      return nil
    end
    local _o6058, _o6059, _o6060 = {}, {}, {}
    local function _o6061(_o6062, _o6063, _o6064)
      if _o6063 < (_o6058[_o6062] or math.huge) then
        _o6058[_o6062], _o6059[_o6062] = _o6063, _o6064
      end
    end
    local _o6065 = _o6056.Edge.Lengths
    _o6061(_o6056.Edge.From, _o6056.Along, {Forward = false})
    _o6061(_o6056.Edge.To, _o6065[#_o6065] - _o6056.Along, {Forward = true})
    while true do
      local _o6066
      for _o6067, _o6068 in pairs(_o6058) do
        if not _o6060[_o6067] and (not _o6066 or _o6068 < _o6058[_o6066]) then
          _o6066 = _o6067
        end
      end
      if not _o6066 then
        break
      end
      _o6060[_o6066] = true
      for _o6069, _o6070 in ipairs(_o6055) do
        local _o6071 = _o6070.Lengths[#_o6070.Lengths]
        if _o6070.From == _o6066 then
          _o6061(_o6070.To, _o6058[_o6066] + _o6071, {Edge = _o6070, Forward = true, Node = _o6066})
        elseif _o6070.To == _o6066 then
          _o6061(_o6070.From, _o6058[_o6066] + _o6071, {Edge = _o6070, Forward = false, Node = _o6066})
        end
      end
    end
    local _o6072 = _o6057.Edge.Lengths
    local _o6073 = {{Node = _o6057.Edge.From, Cost = (_o6058[_o6057.Edge.From] or math.huge) + _o6057.Along, Forward = true}, {Node = _o6057.Edge.To, Cost = (_o6058[_o6057.Edge.To] or math.huge) + _o6072[#_o6072] - _o6057.Along, Forward = false}}
    if _o6056.Edge == _o6057.Edge then
      table.insert(_o6073, {Cost = math.abs(_o6057.Along - _o6056.Along), Forward = _o6057.Along >= _o6056.Along})
    end
    table.sort(_o6073, function(_o6074, _o6075)
      return _o6074.Cost < _o6075.Cost
    end)
    local _o6076 = _o6073[1]
    if _o6076.Cost == math.huge then
      return nil
    end
    local _o6077 = {{Position = _o6056.Point, Scale = 1, Door = _o6056.Edge.Doors[_o6056.Index]}}
    if not _o6076.Node then
      if _o6076.Forward then
        _o4759(_o6056.Edge, _o6056.Index + 1, _o6057.Index, 1, _o6077)
      else
        _o4759(_o6056.Edge, _o6056.Index, _o6057.Index + 1, -1, _o6077)
      end
    else
      local _o6078, _o6079 = {}, _o6076.Node
      while _o6079 do
        table.insert(_o6078, 1, _o6059[_o6079])
        _o6079 = _o6059[_o6079].Node
      end
      for _o6080, _o6081 in ipairs(_o6078) do
        local _o6082 = _o6081.Edge or _o6056.Edge
        local _o6083 = #_o6082.Points
        if not _o6081.Edge then
          _o4759(_o6082, _o6081.Forward and _o6056.Index + 1 or _o6056.Index, _o6081.Forward and _o6083 or 1, _o6081.Forward and 1 or -1, _o6077)
        else
          _o4759(_o6082, _o6081.Forward and 1 or _o6083, _o6081.Forward and _o6083 or 1, _o6081.Forward and 1 or -1, _o6077)
        end
      end
      if _o6076.Forward then
        _o4759(_o6057.Edge, 1, _o6057.Index, 1, _o6077)
      else
        _o4759(_o6057.Edge, #_o6072, _o6057.Index + 1, -1, _o6077)
      end
    end
    table.insert(_o6077, {Position = _o6057.Point, Scale = 1})
    return _o6077
  end
  function _o4707.IsRouteClear(_o6084, _o6085, _o6086, _o6087)
    local _o6088 = (_o6086 - _o6085) * Vector3.new(1, 0, 1)
    if _o6088.Magnitude < 0.10000000000000001 then
      return true
    end
    local _o6089 = _o6088.Unit:Cross(Vector3.yAxis) * 3
    for _o6090, _o6091 in ipairs({2, 5, 8}) do
      for _o6092 = -1, 1 do
        if Services.Workspace:Raycast(_o6085 + Vector3.new(0, _o6091, 0) + _o6089 * _o6092, _o6086 - _o6085, _o6087) then
          return false
        end
      end
    end
    return true
  end
  function _o4707.FollowRoute(_o6093, _o6094, _o6095, _o6096)
    local _o6097 = _o6093:GetLocalVehicle()
    if not _o6097 or not _o6097.PrimaryPart then
      return false
    end
    local _o6098, _o6099, _o6100, _o6101, _o6102, _o6103, _o6104, _o6105, _o6106, _o6107, _o6108 = Vector3.new(0, _o6093.VehicleRideHeight, 0), _o6093:CreateTravelParams({_o6097}), 1, false, 0, 20, 0, false, 0, nil, nil
    for _o6109 = 2, #_o6094 do
      _o6103 = _o6103 + ((_o6094[_o6109].Position - _o6094[_o6109 - 1].Position).Magnitude / _o6095 * 3 + (_o6094[_o6109 - 1].Wait or 0) + (_o6094[_o6109 - 1].Door and 30 or 0))
    end
    local _o6121 = _o4741(function(_o6110)
      _o6102 = _o6102 + _o6110
      local _o6111 = _o6097.PrimaryPart
      if _o6101 or not _o6111 then
        return
      end
      if _o6105 and _o6102 >= _o6104 and _o6102 - _o6106 >= 0.14999999999999999 then
        _o6106 = _o6102
        _o6105 = not _o6093:IsRouteClear(_o6094[_o6100 - 1].Position, _o6094[_o6100].Position, _o6099)
      end
      if _o6102 < _o6104 or _o6105 then
        _o6093.RampUpdated = nil
        _o6111.AssemblyLinearVelocity = Vector3.zero
        _o6111.AssemblyAngularVelocity = Vector3.zero
        _o6107 = _o6111.Position
        return
      end
      local _o6112 = _o6111.Position
      if _o6107 and (_o6112 - _o6107).Magnitude > _o6095 * _o6110 + 20 then
        local _o6113, _o6114 = math.huge
        for _o6115 = 1, _o6100 do
          local _o6116 = (_o6094[_o6115].Position + _o6098 - _o6112).Magnitude
          if _o6116 < _o6113 and _o6093:IsRouteClear(_o6112 - _o6098, _o6094[_o6115].Position, _o6099) then
            _o6114, _o6113 = _o6115, _o6116
          end
        end
        _o6095 = math.max(_o6095 * 0.84999999999999998, _o6093.VehicleMinSpeed)
        _o6093.ThrottledSpeed = _o6095
        _o6093.RouteResets = (_o6093.RouteResets or 0) + 1
        _o6100 = _o6114 or _o6100
        _o6105, _o6108 = false, nil
        _o6104 = _o6102 + 2
        _o6103 = _o6103 + 5
        _o6107 = _o6112
        return
      end
      if _o6108 and _o6102 - _o6108 >= 0.29999999999999999 then
        _o6101 = true
        return
      end
      local _o6117, _o6118 = _o6093:RampSpeed(_o6095) * _o6094[_o6100].Scale * _o6110, _o6112
      while _o6117 > 0 do
        local _o6119 = _o6094[_o6100].Position + _o6098 - _o6118
        if _o6119.Magnitude > _o6117 then
          _o6118 = _o6118 + _o6119.Unit * _o6117
          _o6117 = 0
        else
          _o6118 = _o6118 + _o6119
          _o6117 = _o6117 - _o6119.Magnitude
          if not _o6094[_o6100 + 1] then
            _o6108 = _o6108 or _o6102
            break
          end
          _o6100 = _o6100 + 1
          _o6105 = _o6094[_o6100 - 1].Door == true
          if (_o6094[_o6100 - 1].Wait or 0) > 0 then
            _o6104 = _o6102 + _o6094[_o6100 - 1].Wait
          end
          if _o6105 or _o6102 < _o6104 then
            break
          end
        end
      end
      local _o6120 = (_o6094[_o6100].Position + _o6098 - _o6118) * Vector3.new(1, 0, 1)
      _o6097:PivotTo(_o6120.Magnitude > 0.10000000000000001 and CFrame.lookAt(_o6118, _o6118 + _o6120) or _o6097:GetPivot() + (_o6118 - _o6112))
      _o6111.AssemblyLinearVelocity = Vector3.zero
      _o6111.AssemblyAngularVelocity = Vector3.zero
      _o6107 = _o6118
    end)
    while not _o6101 and _o6102 < _o6103 and _o6093:GetLocalVehicle() == _o6097 and (not _o6096 or _o6096()) do
      task.wait()
    end
    _o6121:Disconnect()
    return _o6101
  end
  function _o4707.DriveRoute(_o6122, _o6123, _o6124, _o6125)
    local _o6126 = _o6122:GetLocalVehicle()
    local _o6127 = _o6126 and _o6126.PrimaryPart
    local _o6128 = _o6127 and _o6122:FindRoutePath(_o6127.Position, _o6123)
    if not _o6128 then
      return _o6122:DriveTo(_o6123, _o6124, _o6125)
    end
    _o6122.ActivePath = _o6128
    local _o6129 = (_o4721(_o6128[1].Position, _o6127.Position) <= 30 or _o6122:DriveTo(_o6128[1].Position, _o6124, _o6125)) and _o6122:FollowRoute(_o6128, _o6124, _o6125)
    _o6122.ActivePath = nil
    if not _o6129 then
      return false
    end
    return _o4721(_o6123, _o6128[#_o6128].Position) < 15 or _o6122:DriveTo(_o6123, _o6124, _o6125)
  end
  function _o4707.RunTo(_o6130, _o6131, _o6132, _o6133)
    local _o6134, _o6135 = _o6130:GetRoot(Utility:GetCharacter()), Utility:GetHumanoid()
    if not _o6134 then
      return false
    end
    local _o6136, _o6137, _o6138, _o6139, _o6140 = _o6130:CreateTravelParams(), {}, false, 0, (_o6131 - _o6134.Position).Magnitude / _o6132 * 2 + 10
    _o6130:SetSeatingEnabled(_o6135, false)
    local _o6142 = _o4741(function(_o6141)
      _o6139 = _o6139 + _o6141
      _o6130:ReleaseSeat(_o6135)
      if not _o6138 and _o6134.Parent then
        _o6138 = _o6130:StepSurface(_o6134, _o6134, _o6131, _o6132, _o6141, _o6136, 3, _o6137)
      end
    end)
    while not _o6138 and _o6139 < _o6140 and _o6134.Parent and (not _o6133 or _o6133()) do
      task.wait()
    end
    _o6142:Disconnect()
    _o6130:SetSeatingEnabled(_o6135, true)
    return _o6138
  end
  function _o4707.GetFreeVehicle(_o6143, _o6144)
    local _o6145, _o6146, _o6147 = _o6143:GetRoot(Utility:GetCharacter()), math.huge
    for _o6148, _o6149 in ipairs(_o6145 and Services.Workspace.Vehicles:GetChildren() or {}) do
      local _o6150 = _o6149:FindFirstChild("Seat")
      local _o6151, _o6152 = _o6150 and _o6149:GetAttribute("CurrentGear") ~= nil and not _o6149:GetAttribute("Locked") and not _o6149:GetAttribute("VehicleHasDriver") and _o6143:GetSpec(_o6150), _o6150 and (_o6150.Position - _o6145.Position).Magnitude
      if _o6151 and _o6152 < math.min(_o6144, _o6146) and _o6143:IsSpecEnabled(_o6151) then
        _o6147, _o6146 = _o6149, _o6152
      end
    end
    return _o6147, _o6146
  end
  function _o4707.EnsureVehicle(_o6153, _o6154, _o6155, _o6156)
    local _o6157 = _o6155 or _o6153.FootSpeed
    if _o6153:IsInVehicle() then
      return true
    end
    local _o6158, _o6159
    if _o6156 then
      _o6158, _o6159 = _o6153:GetFreeVehicle(_o6156)
    end
    if not _o6158 then
      _o6158, _o6159 = _o6153:GetOwnVehicle()
    end
    local _o6160, _o6161 = _o6153:GetRoot(Utility:GetCharacter()), _o6158 and _o6159 < math.max(_o6156 or 0, 150) and _o6158.Seat.Position + Vector3.new(0, 3, 0)
    local _o6162 = _o6161 and _o6160 and ((_o6161 - _o6160.Position).Magnitude < 15 or _o6153:WalkTo(_o6161, _o6157, _o6154) or _o6153:IsLineClear(_o6160.Position, _o6161) and _o6153:MoveTo(_o6161, _o6157, _o6154))
    if _o6162 then
      for _o6163 = 1, 6 do
        _o6153:EnterVehicle(_o6158)
        task.wait(0.59999999999999998)
        if _o6153:IsInVehicle() then
          return true
        end
      end
    end
    while _o6153:GetSpawnCooldown() > 0 and (not _o6154 or _o6154()) do
      task.wait(0.5)
    end
    _o6153:SpawnVehicle("Camaro")
    local _o6164 = 0
    while _o6164 < 4 and not _o6153:IsInVehicle() do
      _o6164 = _o6164 + task.wait(0.10000000000000001)
    end
    return _o6153:IsInVehicle()
  end
  function _o4707.TravelTo(_o6165, _o6166, _o6167, _o6168, _o6169, _o6170)
    local _o6171, _o6172 = _o6170 or _o6165.FootSpeed, _o6165:GetRoot(Utility:GetCharacter())
    if not _o6172 then
      return false
    end
    if ((_o6166 - _o6172.Position) * Vector3.new(1, 0, 1)).Magnitude < 100 then
      _o6165:ExitVehicle()
      return _o6165:WalkTo(_o6166, _o6171, _o6169) or _o6165:RunTo(_o6166, _o6171, _o6169)
    end
    if not _o6165:IsInVehicle() then
      _o6165:LeaveBuilding(_o6171, _o6169)
    end
    if not _o6168 then
      _o6165:ExitVehicle()
      return _o6165:RunTo(_o6166, _o6171 + 4, _o6169)
    end
    for _o6173 = 1, 5 do
      if _o6165:EnsureVehicle(_o6169, _o6171) then
        if _o6165:DriveRoute(_o6166, _o6167, _o6169) then
          return true
        end
      else
        task.wait(2)
      end
      if _o6169 and not _o6169() then
        return false
      end
    end
    return false
  end
  function _o4707.EscapePrison(_o6174, _o6175, _o6176)
    local _o6177, _o6178, _o6179, _o6180, _o6181 = _o6176 or _o6174.FootSpeed, _o6174:GetRoot(Utility:GetCharacter()), _o6174:GetHatch("StuckInPrisonTutorialHatch2a"), nil, nil
    for _o6182, _o6183 in ipairs({"StuckInPrisonTutorialHatch1a", "StuckInPrisonTutorialHatch1b"}) do
      local _o6184 = _o6174:GetHatch(_o6183)
      _o6181 = _o6184 and _o6178 and _o6174:ComputePath(_o6178.Position, _o6184.SewerHatch.Position + Vector3.new(4, 0, 0))
      if _o6181 then
        _o6180 = _o6184
        break
      end
    end
    if not _o6180 or not _o6179 then
      return false
    end
    local _o6185, _o6186 = _o6180.SewerHatch.Position, _o6179.SewerHatch.Position
    if not _o6174:FollowWaypoints(_o6181, _o6177, _o6175, Utility:GetHumanoid()) then
      return false
    end
    local _o6187 = _o6174:GetSpec(_o6180.SewerHatch)
    if not _o6187 then
      return false
    end
    task.spawn(_o6174.PerformSpec, _o6174, _o6187)
    local _o6188 = 0
    while not _o6174:IsHatchOpen(_o6180, _o6185) and _o6188 < 6 do
      _o6188 = _o6188 + task.wait()
    end
    if not _o6174:IsHatchOpen(_o6180, _o6185) then
      return false
    end
    _o6174:MoveTo(_o6185 + Vector3.new(0, 2, 0), 30, _o6175)
    _o6174:MoveTo(Vector3.new(_o6185.X, -11, _o6185.Z), 30, _o6175)
    if not _o6174:WalkTo(Vector3.new(-1179, -10, -1433), _o6177, _o6175) then
      return false
    end
    _o6174:MoveTo(_o6179.Touch.Position, 20, _o6175)
    _o6188 = 0
    while _o6178.Parent and not _o6174:IsHatchOpen(_o6179, _o6186) and _o6188 < 4 do
      _o6174:HoldRoot(_o6178, _o6179.Touch.Position)
      _o6188 = _o6188 + task.wait()
    end
    _o6174:MoveTo(_o6186 + Vector3.new(0, 5, 0), 30, _o6175)
    _o6174:MoveTo(_o6186 + Vector3.new(5, 4, 0), 20, _o6175)
    _o6174:WalkTo(Vector3.new(-1055, 18, -1365), _o6177, _o6175)
    _o6188 = 0
    while _o6174:GetTeamName() == "Prisoner" and _o6188 < 6 do
      _o6188 = _o6188 + task.wait(0.20000000000000001)
    end
    return _o6174:GetTeamName() ~= "Prisoner"
  end
  function _o4707.FindHopServer(_o6189, _o6190, _o6191)
    local _o6192, _o6193 = nil, {}
    for _o6194 = 1, 3 do
      local _o6195, _o6196 = Utility:GetPublicServers(game.PlaceId, "Desc", _o6192)
      for _o6197, _o6198 in ipairs(_o6195 or {}) do
        if _o6198.id ~= game.JobId and _o6198.playing and _o6198.maxPlayers and _o6198.playing >= _o6190 and _o6198.playing <= _o6191 and _o6198.playing < _o6198.maxPlayers then
          table.insert(_o6193, _o6198.id)
        end
      end
      _o6192 = _o6196
      if not _o6192 or #_o6193 >= 10 then
        break
      end
    end
    return #_o6193 > 0 and _o6193[math.random(1, #_o6193)] or nil
  end
  function _o4707.HopTo(_o6199, _o6200)
    Utility:AutoLoadTeleportOnce()
    Utility:QueueScript(GameLoading)
    Services.TeleportService:TeleportToPlaceInstance(game.PlaceId, _o6200, Utility:GetPlayer())
  end
  function _o4707.IsInVehicle(_o6201)
    local _o6202 = _o6201:GetModule("VehicleUtils")
    local _o6203, _o6204 = pcall(function()
      return _o6202.GetLocalVehiclePacket()
    end)
    return _o6203 and _o6204 ~= nil
  end
  function _o4707.GetOwnVehicle(_o6205)
    local _o6206, _o6207, _o6208, _o6209 = _o6205:GetRoot(Utility:GetCharacter()), Utility:GetPlayer().UserId, math.huge
    if not _o6206 then
      return nil
    end
    for _o6210, _o6211 in ipairs(Services.Workspace.Vehicles:GetChildren()) do
      local _o6212 = _o6211:FindFirstChild("Seat")
      if _o6212 and _o6211:GetAttribute("LastDriverId") == _o6207 and not _o6211:GetAttribute("VehicleHasDriver") then
        local _o6213 = (_o6212.Position - _o6206.Position).Magnitude
        if _o6213 < _o6208 then
          _o6209, _o6208 = _o6211, _o6213
        end
      end
    end
    return _o6209, _o6208
  end
  function _o4707.GetSpawnCooldown(_o6214)
    local _o6215 = Utility:GetPlayer():FindFirstChild("LastVehicleSpawnedAt")
    return _o6215 and 91 - (Services.Workspace:GetServerTimeNow() - _o6215.Value) or 0
  end
  function _o4707.SpawnVehicle(_o6216, _o6217)
    local _o6218 = Services.ReplicatedStorage:FindFirstChild("GarageSpawnVehicle")
    if _o6218 then
      _o6218:FireServer("Chassis", _o6217)
    end
  end
  function _o4707.EnterVehicle(_o6219, _o6220)
    local _o6221 = _o6220 and _o6220:FindFirstChild("Seat")
    local _o6222 = _o6221 and _o6219:GetSpec(_o6221)
    if _o6222 then
      pcall(_o6222.Callback, _o6222, true)
    end
  end
  function _o4707.ExitVehicle(_o6223)
    local _o6224 = _o6223:GetModule("CharacterUtil")
    if _o6224 and _o6223:IsInVehicle() then
      pcall(_o6224.OnJump)
    end
  end
  function _o4707.LeaveVehicle(_o6225)
    local _o6226 = 0
    local function _o6227()
      local _o6228 = Utility:GetHumanoid()
      return _o6225:IsInVehicle() or _o6228 and _o6228.SeatPart ~= nil
    end
    while _o6227() and _o6226 < 3 do
      _o6225:ExitVehicle()
      _o6226 = _o6226 + task.wait(0.29999999999999999)
    end
    return not _o6227()
  end
  function _o4707.GetHatch(_o6229, _o6230)
    local _o6231 = Services.Workspace:FindFirstChild("EscapeRoutes")
    local _o6232 = _o6231 and _o6231:FindFirstChild("SewerHatches")
    return _o6232 and _o6232:FindFirstChild(_o6230)
  end
  function _o4707.IsHatchOpen(_o6233, _o6234, _o6235)
    return (_o6234.SewerHatch.Position - _o6235).Magnitude > 2
  end
  function _o4707.IsChoosingTeam(_o6236)
    local _o6237 = Utility:GetPlayer():FindFirstChild("ChoosingTeam")
    return _o6237 ~= nil and _o6237.Value == true
  end
  function _o4707.ChooseCriminalTeam(_o6238)
    local _o6239 = Utility:GetPlayer().PlayerGui:FindFirstChild("TeamSelectGui")
    for _o6240, _o6241 in ipairs(_o6239 and _o6239:GetDescendants() or {}) do
      if _o6241.Name == "Criminal" and _o6241:IsA("GuiButton") then
        for _o6242, _o6243 in ipairs({_o6241.Activated, _o6241.MouseButton1Click}) do
          for _o6244, _o6245 in ipairs(getconnections(_o6243)) do
            pcall(_o6245.Fire, _o6245)
          end
        end
        return
      end
    end
  end
  function _o4707.GetTeamName(_o6246)
    local _o6247 = Utility:GetPlayer().Team
    return _o6247 and _o6247.Name or nil
  end
  function _o4707.GetCash(_o6248)
    return Utility:GetPlayer():GetAttribute("Cash") or 0
  end
  function _o4707.GetBag(_o6249)
    local _o6250 = _o6249:GetModule("DuffelBagUtils")
    local _o6251, _o6252 = pcall(function()
      return _o6250.getBag(Utility:GetPlayer())
    end)
    return _o6251 and _o6252 and _o6252:IsHeld() and _o6252._obj or nil
  end
  function _o4707.GetBagFill(_o6253, _o6254)
    local _o6255, _o6256, _o6257, _o6258 = _o6254 and _o6254:FindFirstChild("Amount"), _o6254 and _o6254:FindFirstChild("Maximum"), _o6254 and _o6254:FindFirstChild("Mult"), _o6254 and _o6254:FindFirstChild("MultEnabled")
    if not _o6255 or not _o6256 then
      return 0, 0
    end
    local _o6259 = _o6258 and _o6258.Value and _o6257 and math.ceil(_o6256.Value * _o6257.Value) or _o6256.Value
    return _o6255.Value, _o6259
  end
  function _o4707.GetSmallStore(_o6260, _o6261)
    local _o6262 = _o6260.SmallStores[_o6261]
    for _o6263, _o6264 in ipairs(Services.CollectionService:GetTagged("SmallStore")) do
      if _o6264.Name == _o6262 then
        return _o6264
      end
    end
    return nil
  end
  function _o4707.GetFlowBoard(_o6265)
    local _o6266 = _o6265:GetModule("PuzzleFlow")
    local _o6267, _o6268 = pcall(debug.getupvalues, _o6266 and _o6266.Init)
    for _o6269, _o6270 in pairs(_o6267 and _o6268 or {}) do
      if type(_o6270) == "table" and rawget(_o6270, "SetGrid") then
        return _o6270
      end
    end
    return nil
  end
  function _o4707.SolveFlowGrid(_o6271, _o6272, _o6273)
    local _o6274, _o6275, _o6276, _o6277, _o6278, _o6279, _o6280 = #_o6272, #_o6272[1], {}, {}, {}, {{1, 0}, {-1, 0}, {0, 1}, {0, -1}}, 300000
    for _o6281 = 1, _o6274 do
      _o6276[_o6281] = table.clone(_o6272[_o6281])
      for _o6282 = 1, _o6275 do
        local _o6283 = _o6272[_o6281][_o6282]
        if _o6283 >= 0 then
          _o6277[_o6283] = _o6277[_o6283] or {}
          table.insert(_o6277[_o6283], {_o6282, _o6281})
        end
      end
    end
    for _o6284, _o6285 in pairs(_o6277) do
      if #_o6285 == 2 then
        table.insert(_o6278, _o6284)
      end
    end
    table.sort(_o6278, function(_o6286, _o6287)
      local _o6288, _o6289 = _o6277[_o6286], _o6277[_o6287]
      return math.abs(_o6288[1][1] - _o6288[2][1]) + math.abs(_o6288[1][2] - _o6288[2][2]) < math.abs(_o6289[1][1] - _o6289[2][1]) + math.abs(_o6289[1][2] - _o6289[2][2])
    end)
    local function _o6290(_o6291, _o6292, _o6293)
      local _o6294, _o6295, _o6296 = {[_o6292 * 1000 + _o6291] = true}, {{_o6291, _o6292}}, 1
      while _o6295[_o6296] do
        local _o6297, _o6298 = _o6295[_o6296][1], _o6295[_o6296][2]
        _o6296 = _o6296 + 1
        for _o6299, _o6300 in ipairs(_o6279) do
          local _o6301, _o6302 = _o6297 + _o6300[1], _o6298 + _o6300[2]
          if _o6301 == _o6293[1] and _o6302 == _o6293[2] then
            return true
          end
          if _o6301 >= 1 and _o6301 <= _o6275 and _o6302 >= 1 and _o6302 <= _o6274 and _o6276[_o6302][_o6301] < 0 and not _o6294[_o6302 * 1000 + _o6301] then
            _o6294[_o6302 * 1000 + _o6301] = true
            table.insert(_o6295, {_o6301, _o6302})
          end
        end
      end
      return false
    end
    local function _o6303(_o6304)
      for _o6305 = _o6304, #_o6278 do
        local _o6306 = _o6277[_o6278[_o6305]]
        if not _o6290(_o6306[1][1], _o6306[1][2], _o6306[2]) then
          return false
        end
      end
      return true
    end
    local _o6307
    local function _o6308(_o6309, _o6310, _o6311)
      local _o6312 = _o6278[_o6309]
      local _o6313 = _o6277[_o6312][2]
      _o6280 = _o6280 - 1
      if _o6280 <= 0 then
        return false
      end
      for _o6314, _o6315 in ipairs(_o6279) do
        local _o6316, _o6317 = _o6310 + _o6315[1], _o6311 + _o6315[2]
        if _o6316 == _o6313[1] and _o6317 == _o6313[2] then
          if _o6307(_o6309 + 1) then
            return true
          end
        elseif _o6316 >= 1 and _o6316 <= _o6275 and _o6317 >= 1 and _o6317 <= _o6274 and _o6276[_o6317][_o6316] < 0 then
          local _o6318 = false
          for _o6319, _o6320 in ipairs(_o6279) do
            local _o6321, _o6322 = _o6316 + _o6320[1], _o6317 + _o6320[2]
            if (_o6321 ~= _o6310 or _o6322 ~= _o6311) and (_o6321 ~= _o6313[1] or _o6322 ~= _o6313[2]) and _o6276[_o6322] and _o6276[_o6322][_o6321] == _o6312 then
              _o6318 = true
            end
          end
          if not _o6318 then
            _o6276[_o6317][_o6316] = _o6312
            if _o6290(_o6316, _o6317, _o6313) and _o6303(_o6309 + 1) and _o6308(_o6309, _o6316, _o6317) then
              return true
            end
            _o6276[_o6317][_o6316] = _o6272[_o6317][_o6316]
          end
        end
      end
      return false
    end
    _o6307 = function(_o6323)
      if _o6323 > #_o6278 then
        if not _o6273 then
          return true
        end
        for _o6324 = 1, _o6274 do
          for _o6325 = 1, _o6275 do
            if _o6276[_o6324][_o6325] < 0 then
              return false
            end
          end
        end
        return true
      end
      local _o6326 = _o6277[_o6278[_o6323]][1]
      return _o6308(_o6323, _o6326[1], _o6326[2])
    end
    return _o6307(1) and _o6276 or nil
  end
  function _o4707.SkipFlowPuzzle(_o6327)
    local _o6328 = _o6327:GetFlowBoard()
    local _o6329 = _o6328 and _o6328.IsOpen and _o6328.GridClean
    local _o6330 = _o6329 and (_o6327:SolveFlowGrid(_o6329, true) or _o6327:SolveFlowGrid(_o6329, false))
    if not _o6330 then
      return false
    end
    for _o6331, _o6332 in ipairs(_o6330) do
      for _o6333, _o6334 in ipairs(_o6332) do
        _o6328.Grid[_o6331][_o6333] = _o6334
      end
    end
    pcall(_o6328.Draw, _o6328)
    return (pcall(_o6328.OnConnection))
  end
  function _o4707.GetCasinoCode(_o6335)
    local _o6336 = Services.Workspace:FindFirstChild("Casino")
    local _o6337 = _o6336 and _o6336:FindFirstChild("RobberyDoor")
    local _o6338 = _o6337 and _o6337:FindFirstChild("Codes")
    for _o6339, _o6340 in ipairs(_o6338 and _o6338:GetChildren() or {}) do
      local _o6341 = {}
      for _o6342, _o6343 in ipairs(_o6340:GetChildren()) do
        local _o6344 = _o6343:IsA("BasePart") and _o6343:FindFirstChildOfClass("SurfaceGui")
        local _o6345 = _o6344 and _o6344:FindFirstChildOfClass("TextLabel")
        if _o6345 and _o6345.Text:match("^%s*%d%s*$") then
          table.insert(_o6341, {Part = _o6343, Text = _o6345.Text:match("%d")})
        end
      end
      if #_o6341 > 0 then
        local _o6346 = _o6341[1].Part.CFrame.RightVector
        table.sort(_o6341, function(_o6347, _o6348)
          return _o6347.Part.Position:Dot(_o6346) > _o6348.Part.Position:Dot(_o6346)
        end)
        local _o6349 = {}
        for _o6350, _o6351 in ipairs(_o6341) do
          _o6349[_o6350] = _o6351.Text
        end
        return table.concat(_o6349)
      end
    end
    return nil
  end
  function _o4707.GetCasinoKeypad(_o6352)
    return Services.CollectionService:GetTagged("CasinoKeypadPrompt")[1]
  end
  function _o4707.GetJewelry(_o6353)
    local _o6354 = Services.Workspace:FindFirstChild("Jewelrys")
    return _o6354 and _o6354:FindFirstChild("Jewelry")
  end
  function _o4707.GetJewelryButtons(_o6355)
    local _o6356 = {}
    for _o6357, _o6358 in ipairs(Services.CollectionService:GetTagged("RobberyJewelryJewel")) do
      if _o6358:GetAttribute("LaserButton") then
        table.insert(_o6356, _o6358)
      end
    end
    return _o6356
  end
  function _o4707.GetJewelryJewels(_o6359, _o6360)
    local _o6361 = {}
    for _o6362, _o6363 in ipairs(Services.CollectionService:GetTagged("RobberyJewelryJewel")) do
      local _o6364 = not _o6363:GetAttribute("LaserButton") and _o6359:GetSpec(_o6363)
      if _o6364 and _o6359:IsSpecEnabled(_o6364) then
        table.insert(_o6361, {Part = _o6363, Spec = _o6364})
      end
    end
    table.sort(_o6361, function(_o6365, _o6366)
      return (_o6365.Part.Position - _o6360).Magnitude < (_o6366.Part.Position - _o6360).Magnitude
    end)
    return _o6361
  end
  function _o4707.GetJewelryCases(_o6367, _o6368, _o6369)
    local _o6370, _o6371 = {}, _o6368:FindFirstChild("Boxes")
    for _o6372, _o6373 in ipairs(_o6371 and _o6371:GetChildren() or {}) do
      if _o6373:IsA("BasePart") and (_o6373:GetAttribute("Health") or 0) > 0 then
        table.insert(_o6370, _o6373)
      end
    end
    table.sort(_o6370, function(_o6374, _o6375)
      return (_o6374.Position - _o6369).Magnitude < (_o6375.Position - _o6369).Magnitude
    end)
    return _o6370
  end
  function _o4707.PunchPart(_o6376, _o6377, _o6378)
    _o6377.CFrame = _o6376:GetFacingCFrame(_o6377, _o6378.Position)
    _o6376:Punch()
  end
  function _o4707.CountPoliceNear(_o6379, _o6380, _o6381)
    local _o6382 = 0
    for _o6383, _o6384 in ipairs(Services.Players:GetPlayers()) do
      local _o6385 = _o6384 ~= Utility:GetPlayer() and _o6384.Team and _o6384.Team.Name == "Police" and _o6379:GetRoot(_o6384.Character)
      if _o6385 and (_o6385.Position - _o6380).Magnitude <= _o6381 then
        _o6382 = _o6382 + 1
      end
    end
    return _o6382
  end
  function _o4707.CountPolice(_o6386)
    local _o6387 = 0
    for _o6388, _o6389 in ipairs(Services.Players:GetPlayers()) do
      if _o6389.Team and _o6389.Team.Name == "Police" then
        _o6387 = _o6387 + 1
      end
    end
    return _o6387
  end
  function _o4707.IsHandcuffed(_o6390)
    return _o6390:GetEquippedClass() == "Cuffed"
  end
  function _o4707.ClickIdle(_o6391)
    local _o6392 = Services.VirtualUser
    _o6392:CaptureController()
    _o6392:ClickButton2(Vector2.new())
  end
  function _o4707.RequestStream(_o6393, _o6394)
    pcall(Utility:GetPlayer().RequestStreamAroundAsync, Utility:GetPlayer(), _o6394)
  end
  return _o4707
end
_o3831["Games/Jailbreak/Loader.lua"] = function(...)
  return function(_o6395)
    local _o6396 = {MainTabGroup = _o6395:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o6395:TabGroup({Name = "Player"}), ThirdTabGroup = _o6395:TabGroup({Name = "Universal"}), FourthTabGroup = _o6395:TabGroup({Name = "Utilities"}), FifthTabGroup = _o6395:TabGroup({Name = "Settings"})}
    local _o6397 = {Guns = _o6396.MainTabGroup:Tab({Name = "Guns", Image = "rbxassetid://10734977012"}), Rage = _o6396.MainTabGroup:Tab({Name = "Rage", Image = "rbxassetid://10723376114"}), Assists = _o6396.MainTabGroup:Tab({Name = "Assists", Image = "rbxassetid://10709789810"}), Automation = _o6396.MainTabGroup:Tab({Name = "Automation", Image = "rbxassetid://10709782230"}), Player = _o6396.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o6396.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o6396.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Combat = _o6396.ThirdTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Universal = _o6396.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o6396.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o6396.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o6396.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o6396.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o6396.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o6396.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o6398 = {["Silent Aim"] = _o6397.Guns:Section({Side = "Left"}), ["Bullet Tracers"] = _o6397.Guns:Section({Side = "Left"}), ["Wallbang"] = _o6397.Guns:Section({Side = "Right"}), ["Gun Modifications"] = _o6397.Guns:Section({Side = "Right"}), ["Police Automation"] = _o6397.Rage:Section({Side = "Left"}), ["Auto Combat"] = _o6397.Rage:Section({Side = "Right"}), ["Vehicle Enhancements"] = _o6397.Assists:Section({Side = "Left"}), ["Robbery Assists"] = _o6397.Assists:Section({Side = "Left"}), ["Character Enhancements"] = _o6397.Assists:Section({Side = "Right"}), ["Gamepass Spoofing"] = _o6397.Assists:Section({Side = "Right"}), ["Auto Farm Police"] = _o6397.Automation:Section({Side = "Left"}), ["Auto Farm Prisoner"] = _o6397.Automation:Section({Side = "Right"}), ["Client Movement"] = _o6397.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o6397.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o6397.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o6397.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o6397.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Extrasensory Perception"] = _o6397.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o6397.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o6397.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o6397.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Universal Aimbot"] = _o6397.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o6397.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Triggerbot"] = _o6397.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Aim Assist"] = _o6397.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Player Flinging"] = _o6397.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o6397.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o6397.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o6397.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o6397.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o6397.Preferences:Section({Side = "Left"}), ["Bullet Tracer Preferences"] = _o6397.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o6397.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o6397.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o6397.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o6397.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o6397.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o6397.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o6397.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o6397.Server:Section({Side = "Left"}), ["Server Information"] = _o6397.Server:Section({Side = "Left"}), ["Player Information"] = _o6397.Server:Section({Side = "Left"}), ["Staff Watch"] = _o6397.Server:Section({Side = "Right"}), ["Server Logs"] = _o6397.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o6397.Server:Section({Side = "Right"}), ["Developer Mode"] = _o6397.Debug:Section({Side = "Left"}), ["Route Editor"] = _o6397.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o6397.Debug:Section({Side = "Right"}), ["Log Reports"] = _o6397.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o6397.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o6397.Settings:Section({Side = "Right"})}
    return {TabGroups = _o6396, AvailableTabs = _o6397, Sections = _o6398}
  end
end
_o3831["Games/Jailbreak/Pre.lua"] = function(...)
  getgenv().JailbreakLibrary = require("Games/Jailbreak/Library/JailbreakLibrary.lua")
end
if type(_o3829) == "function" then
  _o3829(_o3831, _o3830, _o3832, _o3833)
end
return true
