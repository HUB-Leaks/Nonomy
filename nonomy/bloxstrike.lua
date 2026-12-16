local _o4023 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o4024 = {}
local _o4025 = {}
local _o4026 = {["Games/BloxStrike/Features/Bullet Tracers.lua"] = "Bullet Tracers", ["Games/BloxStrike/Features/Hidden Enemies.lua"] = "Hidden Enemies", ["Games/BloxStrike/Features/Hitbox Expander.lua"] = "Hitbox Expander", ["Games/BloxStrike/Features/Hitmarkers.lua"] = "Hitmarkers", ["Games/BloxStrike/Features/Ragebot.lua"] = "Ragebot", ["Games/BloxStrike/Features/Screen Visuals.lua"] = "Screen Visuals", ["Games/BloxStrike/Features/Silent Aim.lua"] = "Silent Aim", ["Games/BloxStrike/Features/Third Person.lua"] = "Third Person", ["Games/BloxStrike/Features/Unlock All.lua"] = "Unlock All", ["Games/BloxStrike/Features/Weapon Mods.lua"] = "Weapon Mods"}
local _o4027 = {["Games/BloxStrike/Features/Bullet Tracers.lua"] = {}, ["Games/BloxStrike/Features/Hidden Enemies.lua"] = {}, ["Games/BloxStrike/Features/Hitbox Expander.lua"] = {}, ["Games/BloxStrike/Features/Hitmarkers.lua"] = {}, ["Games/BloxStrike/Features/Ragebot.lua"] = {}, ["Games/BloxStrike/Features/Screen Visuals.lua"] = {"hookfunction"}, ["Games/BloxStrike/Features/Silent Aim.lua"] = {}, ["Games/BloxStrike/Features/Third Person.lua"] = {}, ["Games/BloxStrike/Features/Unlock All.lua"] = {}, ["Games/BloxStrike/Features/Weapon Mods.lua"] = {"hookfunction"}}
_o4025["Games/BloxStrike/Addons/AimbotAddon.lua"] = function(...)
  local function _o4028(_o4029)
    return BloxStrikeLibrary.ResolveCharacterModel(_o4029)
  end
  local function _o4030(_o4031)
    local _o4032 = _o4031 and _o4028(_o4031)
    return BloxStrikeLibrary.IsCharacterAlive(_o4032)
  end
  local function _o4033(_o4034)
    local _o4035 = _o4028(_o4034)
    if not _o4035 then
      return nil
    end
    return {Player = _o4034, Character = _o4035, Name = BloxStrikeLibrary.GetParticipantName(_o4034)}
  end
  local function _o4036(_o4037)
    local _o4038, _o4039, _o4040, _o4041, _o4042, _o4043, _o4044 = Utility:GetCamera(), Utility:GetPlayer(), _o4037.MousePosition or Vector2.new(Utility:GetMouse().X, Utility:GetMouse().Y), _o4037.MaxDistance or 100000, _o4037.FOVRadius or 10000, math.huge, nil
    for _o4045, _o4046 in ipairs(BloxStrikeLibrary.GetParticipants()) do
      if _o4046 ~= _o4039 and not (_o4037.TeamCheck and BloxStrikeLibrary.IsTeammate(_o4046)) and _o4030(_o4046) then
        local _o4047 = _o4028(_o4046)
        local _o4048 = _o4047 and _o4047:FindFirstChild("HumanoidRootPart")
        if _o4048 then
          local _o4049, _o4050 = _o4038:WorldToViewportPoint(_o4048.Position)
          if _o4050 then
            local _o4051, _o4052 = (_o4040 - Vector2.new(_o4049.X, _o4049.Y)).Magnitude, (_o4048.Position - _o4038.CFrame.Position).Magnitude
            local _o4053 = _o4037.UseFOV and _o4051 > _o4042
            if not _o4053 and _o4052 <= _o4041 and _o4051 < _o4043 then
              _o4043 = _o4051
              _o4044 = _o4046
            end
          end
        end
      end
    end
    return _o4044
  end
  return {FindTarget = function(_o4054)
    local _o4055 = _o4036(_o4054)
    return _o4055 and _o4033(_o4055)
  end, FindAssistTarget = function(_o4056)
      if not _o4030(Utility:GetPlayer()) then
        return nil
      end
      local _o4057 = _o4036({TeamCheck = _o4056.TeamCheck, MaxDistance = _o4056.MaxDistance, FOVRadius = _o4056.AssistRadius, UseFOV = _o4056.AssistRadius ~= nil, MousePosition = _o4056.MousePosition})
      return _o4057 and _o4033(_o4057)
    end, ValidateTarget = function(_o4058)
        return _o4058 ~= nil and _o4058.Character ~= nil and _o4058.Character.Parent ~= nil and _o4030(_o4058.Player)
      end, GetRootPart = function(_o4059)
          return _o4059 and _o4059.Character and _o4059.Character:FindFirstChild("HumanoidRootPart")
        end, ApplyAim = function(_o4060, _o4061)
            if typeof(_o4060) == "Instance" then
              _o4060 = _o4060.Position
            end
            local _o4062 = BloxStrikeLibrary.Camera.GetBaseCFrame()
            local _o4063 = (_o4060 - _o4062.Position).Unit
            if _o4061.Smoothing and _o4061.SmoothingValue then
              _o4063 = _o4062.LookVector:Lerp(_o4063, 1 - _o4061.SmoothingValue).Unit
            end
            BloxStrikeLibrary.Camera.SetBaseCFrame(CFrame.lookAt(_o4062.Position, _o4062.Position + _o4063))
          end, ApplyAssist = function(_o4064, _o4065)
              if typeof(_o4064) == "Instance" then
                _o4064 = _o4064.Position
              end
              if not mousemoverel then
                return
              end
              local _o4066 = Utility:GetCamera()
              local _o4067, _o4068 = BloxStrikeLibrary.WeaponMods.ComputeMouseDeltaToTarget(_o4066, _o4064), _o4065.AssistStrength or 0.10000000000000001
              mousemoverel(_o4067.X * _o4068, _o4067.Y * _o4068)
            end, GetTriggerTarget = function()
                local _o4069 = AimbotLibrary.GetCrosshairPart({_o4028(Utility:GetPlayer()), Services.Workspace:FindFirstChild("Debris")})
                local _o4070, _o4071 = _o4069 and _o4069:FindFirstAncestorOfClass("Model"), _o4069 and BloxStrikeLibrary.WeaponMods.HitPartGroups[_o4069.Name]
                return _o4071 and BloxStrikeLibrary.IsCharacterModel(_o4070) and {Character = _o4070, Part = _o4069, Hitbox = _o4071}
              end, ValidateTriggerTarget = function(_o4072)
                  return _o4072.Character ~= _o4028(Utility:GetPlayer()) and BloxStrikeLibrary.IsCharacterAlive(_o4072.Character)
                end, IsTeammate = function(_o4073)
                    return BloxStrikeLibrary.IsTeammate(_o4073)
                  end, TriggerFire = function()
                      return BloxStrikeLibrary.WeaponMods.TryAutoFire()
                    end, FlickFire = function()
                        BloxStrikeLibrary.WeaponMods.TryAutoFire()
                      end}
end
_o4025["Games/BloxStrike/Addons/ESPAddon.lua"] = function(...)
  return {GetPlayers = function()
    return BloxStrikeLibrary.GetAllLiveCharacterModels()
  end, IsTeammate = function(_o4074)
      return BloxStrikeLibrary.IsTeammate(_o4074)
    end, GetTeamColor = function(_o4075)
        return BloxStrikeLibrary.GetTeamColor(_o4075)
      end, GetEntityColor = function(_o4076, _o4077, _o4078)
          local _o4079 = _o4077.CustomColors and _o4077.CustomColors[_o4076.Name]
          if _o4079 then
            return _o4079
          end
          if _o4077.UseTeamColors then
            return BloxStrikeLibrary.GetTeamColor(_o4076)
          end
          return _o4077.DefaultESPColor or Color3.fromRGB(124, 233, 255)
        end, ValidateTarget = function(_o4080)
            return BloxStrikeLibrary.IsCharacterModel(_o4080) and BloxStrikeLibrary.IsCharacterAlive(_o4080)
          end, GetHumanoid = function(_o4081)
              return true
            end, GetHealth = function(_o4082)
                local _o4083, _o4084 = BloxStrikeLibrary.GetCharacterHealth(_o4082)
                return math.floor(_o4083) .. "/" .. math.floor(_o4084)
              end, GetHealthBar = function(_o4085)
                  local _o4086, _o4087 = BloxStrikeLibrary.GetCharacterHealth(_o4085)
                  if _o4087 <= 0 then
                    return 0
                  end
                  return math.clamp(_o4086 / _o4087, 0, 1)
                end}
end
_o4025["Games/BloxStrike/Addons/UniversalAddon.lua"] = function(...)
  local _o4088 = {}
  function _o4088.ApplySpinBot(_o4089, _o4090)
    if not _o4089 then
      local _o4091 = BloxStrikeLibrary.Movement
      local _o4092 = _o4091.ResolveCharacterClass()
      if type(_o4092) ~= "table" or type(_o4092.SampleInput) ~= "function" then
        return nil
      end
      _o4089 = {CharacterClass = _o4092, Speed = _o4090, Yaw = 0}
      Utility:HookField(_o4092, "SampleInput", "UniversalSpinBot", function(_o4093, _o4094, _o4095, ...)
        local _o4096 = _o4093(_o4094, _o4095, ...)
        if type(_o4096) == "table" and type(_o4096.LookYaw) == "number" and typeof(_o4096.Move) == "Vector2" then
          _o4089.Yaw = (_o4089.Yaw + math.rad(_o4089.Speed) * 60 * (type(_o4095) == "table" and _o4095.StepSeconds or 0.016666666666666666)) % (math.pi * 2)
          _o4096.Move = _o4091.RotateCommandMove(_o4096.Move, _o4096.LookYaw, _o4089.Yaw)
          _o4096.LookYaw = _o4089.Yaw
          _o4096.VerticalLook = -1
        end
        return _o4096
      end)
    end
    _o4089.Speed = _o4090
    return _o4089
  end
  function _o4088.RestoreSpinBot(_o4097)
    if _o4097 then
      Utility:HookField(_o4097.CharacterClass, "SampleInput", "UniversalSpinBot", nil)
    end
  end
  function _o4088.ApplyBunnyHop(_o4098, _o4099, _o4100, _o4101)
    if not _o4098 then
      local _o4102 = BloxStrikeLibrary.Movement
      local _o4103 = _o4102.ResolveCharacterClass()
      if type(_o4103) ~= "table" or type(_o4103.SampleInput) ~= "function" then
        return nil
      end
      _o4098 = {CharacterClass = _o4103, PreviousPressed = false}
      Utility:HookField(_o4103, "SampleInput", "UniversalBunnyHop", function(_o4104, _o4105, _o4106, ...)
        local _o4107 = type(_o4105) == "table" and _o4105.JumpInputDown == true or Services.UserInputService:IsKeyDown(Enum.KeyCode.Space) or Services.UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA)
        if type(_o4105) ~= "table" or type(_o4106) ~= "table" or type(_o4106.State) ~= "table" then
          _o4098.PreviousPressed = false
          return _o4104(_o4105, _o4106, ...)
        end
        local _o4108 = _o4106.State
        local _o4109, _o4110, _o4111, _o4112 = _o4108.OnGround == true, _o4105.JumpInputDown, _o4098.FastStop and typeof(_o4105.CurrentFrameMoveVector) == "Vector2" and _o4105.CurrentFrameMoveVector.Magnitude < 0.01, nil
        if _o4098.RequireJumpHeld and not _o4107 then
          _o4098.PreviousPressed = false
          _o4112 = _o4104(_o4105, _o4106, ...)
        else
          local _o4113 = _o4102.ResolveBunnyHopJump(_o4109, _o4102.UsesJumpBuffer(), _o4098.PreviousPressed)
          _o4105.JumpInputDown = _o4113
          local _o4114, _o4115 = pcall(_o4104, _o4105, _o4106, ...)
          _o4105.JumpInputDown = _o4110
          _o4098.PreviousPressed = _o4113
          if not _o4114 then
            error(_o4115, 0)
          end
          _o4112 = _o4115
        end
        if type(_o4112) == "table" and not _o4109 and (_o4111 or _o4098.AutoStrafe) then
          local _o4116 = _o4102.ResolveMovementConfig()
          if _o4116 and _o4111 then
            _o4112.Move = _o4102.ResolveFastStopMove(_o4112.LookYaw, _o4108, _o4116, _o4106.StepSeconds)
          elseif _o4116 then
            _o4112.Move = _o4102.ResolveStrafeMove(_o4112.Move, _o4112.LookYaw, _o4108, _o4116, _o4106.StepSeconds)
          end
        end
        return _o4112
      end)
    end
    _o4098.AutoStrafe = _o4099
    _o4098.RequireJumpHeld = _o4100
    _o4098.FastStop = _o4101
    return _o4098
  end
  function _o4088.SetMouseUnlocked(_o4117)
    local _o4118 = BloxStrikeLibrary.CosmeticsUnlock.ResolveModule({"Controllers", "CameraController"})
    if type(_o4118) ~= "table" or type(_o4118.setForceLockOverride) ~= "function" then
      return false
    end
    _o4118.setForceLockOverride("Nonomy", _o4117)
    return true
  end
  function _o4088.RestoreBunnyHop(_o4119)
    if _o4119 then
      Utility:HookField(_o4119.CharacterClass, "SampleInput", "UniversalBunnyHop", nil)
    end
  end
  return _o4088
end
_o4025["Games/BloxStrike/Features/Bullet Tracers.lua"] = function(...)
  local _o4120 = "Bullet Tracers"
  Sections[_o4120]:Toggle({Name = "Enable Bullet Tracers", KeybindEnabled = true, Default = false, Callback = function(_o4121)
    Utility:KillMaidInstance("BloxStrikeBulletTracers")
    Utility:KillMaidInstance("BloxStrikeBulletTracersShootHook")
    Utility:KillMaidInstance("BloxStrikeBulletTracersContainer")
    if not _o4121 then
      return
    end
    local _o4122, _o4123 = BloxStrikeLibrary.Tracers, BloxStrikeLibrary.WeaponMods.ResolveShootPacket()
    if not _o4123 then
      return
    end
    local _o4124, _o4125, _o4126 = Instance.new("Folder"), {}, {}
    _o4124.Name = "NonomyBulletTracers"
    _o4124.Parent = Services.Workspace
    Maid.BloxStrikeBulletTracersContainer = _o4124
    Utility:HookField(_o4123, "Send", "BloxStrikeBulletTracers", function(_o4127, _o4128, ...)
      local _o4129 = table.pack(_o4127(_o4128, ...))
      if type(_o4128) == "table" and type(_o4128.Bullets) == "table" then
        for _o4130, _o4131 in ipairs(_o4128.Bullets) do
          if typeof(_o4131.Origin) == "Vector3" and typeof(_o4131.Direction) == "Vector3" then
            table.insert(_o4126, {Origin = _o4131.Origin, EndPoint = _o4122.ResolveEndPoint(_o4131)})
          end
        end
      end
      return table.unpack(_o4129, 1, _o4129.n)
    end)
    Maid.BloxStrikeBulletTracersShootHook = function()
      Utility:HookField(_o4123, "Send", "BloxStrikeBulletTracers", nil)
    end
    Maid.BloxStrikeBulletTracers = Services.RunService.RenderStepped:Connect(function()
      local _o4132 = NonomyLibrary:ReturnFeatures()
      if #_o4126 > 0 then
        local _o4133 = {Thickness = _o4132["Bullet_Tracer_Thickness"]:GetValue(), Transparency = _o4132["Bullet_Tracer_Transparency"]:GetValue(), Material = _o4132["Bullet_Tracer_Material"]:GetSelected(), Color = _o4132["Bullet_Tracer_Effects"]:IsSelected("Rainbow") and ScreenLibrary.GetRainbow(_o4132["Bullet_Tracer_Rainbow_Speed"]:GetValue()) or _o4132["Bullet_Tracer_Color"].Color, StartOffset = _o4132["BloxStrike_Tracer_Start_Offset"]:GetValue(), Limit = _o4132["BloxStrike_Tracer_Limit"]:GetValue()}
        for _o4134, _o4135 in ipairs(_o4126) do
          UniversalLibrary.SpawnTracer(_o4125, _o4124, _o4135.Origin, _o4135.EndPoint, _o4133)
        end
        table.clear(_o4126)
      end
      UniversalLibrary.StepTracers(_o4125, math.max(_o4132["Bullet_Tracer_Duration"]:GetValue(), 0.050000000000000003), _o4132["Bullet_Tracer_Fade"].State, _o4132["Bullet_Tracer_Effects"]:IsSelected("Shrink"))
    end)
  end}, "BloxStrike_Bullet_Tracers")
  Sections[_o4120]:Button({Name = "Customize Bullet Tracers", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "WriteHere")
  Sections[_o4120]:Slider({Name = "Start Offset", Default = 6, Minimum = 0, Maximum = 25, DisplayMethod = "Tenths", Callback = function(_o4136)
  end}, "BloxStrike_Tracer_Start_Offset")
  Sections[_o4120]:Slider({Name = "Tracer Limit", Default = 80, Minimum = 5, Maximum = 300, DisplayMethod = "Round", Callback = function(_o4137)
  end}, "BloxStrike_Tracer_Limit")
end
_o4025["Games/BloxStrike/Features/Hidden Enemies.lua"] = function(...)
  local _o4138 = "Hidden Enemies"
  Sections[_o4138]:Toggle({Name = "Gunshot Pings", KeybindEnabled = true, Default = false, Callback = function(_o4139)
    if not _o4139 then
      Utility:KillMaidInstance("BloxStrikeGunshotPings")
      Utility:KillMaidInstance("BloxStrikeGunshotPingListener")
      Utility:KillMaidInstance("BloxStrikeGunshotPingContainer")
      return
    end
    local _o4140 = BloxStrikeLibrary.HiddenEnemies
    local _o4141 = _o4140.ResolveSoundPacket()
    if not _o4141 then
      Utility:Notify(false, "Gunshot Pings could not find the sound packet.")
      return
    end
    local _o4142 = Instance.new("Folder")
    _o4142.Name = "NonomyGunshotPings"
    _o4142.Parent = Services.Workspace
    local _o4143 = {}
    Maid.BloxStrikeGunshotPingContainer = _o4142
    Maid.BloxStrikeGunshotPingListener = _o4141.Listen(function(_o4144)
      if not _o4140.IsEnemyGunshot(_o4144, 8) then
        return
      end
      local _o4145, _o4146 = _o4140.FindNearbyPing(_o4143, _o4144.Position, 6)
      if _o4146 then
        _o4146.Position = _o4144.Position
        _o4146.Born = os.clock()
        return
      end
      local _o4147, _o4148 = _o4140.BuildMarker(_o4142, NonomyLibrary:ReturnFeatures()["BloxStrike_Ping_Color"].Color)
      _o4143[_o4147] = {Label = _o4148, Position = _o4144.Position, Born = os.clock()}
    end)
    Maid.BloxStrikeGunshotPings = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["BloxStrike_Gunshot_Pings"].State do
        local _o4149 = NonomyLibrary:ReturnFeatures()
        local _o4150, _o4151 = _o4149["BloxStrike_Ping_Duration"]:GetValue(), _o4149["BloxStrike_Ping_Color"].Color
        for _o4152, _o4153 in next, _o4143 do
          local _o4154 = os.clock() - _o4153.Born
          if _o4154 >= _o4150 or _o4152.Parent == nil then
            _o4143[_o4152] = nil
            _o4152:Destroy()
          else
            _o4140.UpdateMarker(_o4152, _o4153.Label, _o4153.Position, "Gunshot", _o4154, _o4151, _o4154 / _o4150)
          end
        end
        task.wait()
      end
    end)
  end}, "BloxStrike_Gunshot_Pings")
  Sections[_o4138]:Slider({Name = "Ping Duration", Default = 3, Minimum = 0.5, Maximum = 10, DisplayMethod = "Tenths", Callback = function(_o4155)
  end}, "BloxStrike_Ping_Duration")
  Sections[_o4138]:ColorPicker({Name = "Ping Color", Default = Color3.fromRGB(255, 95, 95), Callback = function(_o4156)
  end}, "BloxStrike_Ping_Color")
  Sections[_o4138]:Divider()
  Sections[_o4138]:Toggle({Name = "Last Seen Ghosts", KeybindEnabled = true, Default = false, Callback = function(_o4157)
    if not _o4157 then
      Utility:KillMaidInstance("BloxStrikeLastSeenGhosts")
      Utility:KillMaidInstance("BloxStrikeGhostContainer")
      return
    end
    local _o4158, _o4159 = BloxStrikeLibrary.HiddenEnemies, Instance.new("Folder")
    _o4159.Name = "NonomyLastSeenGhosts"
    _o4159.Parent = Services.Workspace
    Maid.BloxStrikeGhostContainer = _o4159
    Maid.BloxStrikeLastSeenGhosts = task.spawn(function()
      local _o4160 = {}
      while NonomyLibrary:ReturnFeatures()["BloxStrike_Last_Seen_Ghosts"].State do
        local _o4161 = NonomyLibrary:ReturnFeatures()
        local _o4162, _o4163, _o4164 = _o4161["BloxStrike_Ghost_Duration"]:GetValue(), _o4161["BloxStrike_Ghost_Color"].Color, {}
        for _o4165, _o4166 in ipairs(_o4158.GetCulledEnemies()) do
          local _o4167 = _o4160[_o4166]
          if not _o4167 then
            local _o4168, _o4169 = _o4158.BuildMarker(_o4159, _o4163)
            _o4167 = {Anchor = _o4168, Label = _o4169, Since = os.clock()}
            _o4160[_o4166] = _o4167
          end
          local _o4170, _o4171 = os.clock() - _o4167.Since, _o4166:FindFirstChild("HumanoidRootPart")
          if _o4171 and _o4170 < _o4162 then
            _o4164[_o4166] = true
            _o4158.UpdateMarker(_o4167.Anchor, _o4167.Label, _o4171.Position, _o4166.Name, _o4170, _o4163, 0.14999999999999999)
          end
        end
        for _o4172, _o4173 in next, _o4160 do
          if _o4164[_o4172] then
            _o4173.Anchor.Parent = _o4159
          elseif _o4172.Parent and _o4172.Parent.Name == "_PVS_CulledCharacters" and _o4172:GetAttribute("Dead") ~= true then
            _o4173.Anchor.Parent = nil
          else
            _o4160[_o4172] = nil
            _o4173.Anchor:Destroy()
          end
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "BloxStrike_Last_Seen_Ghosts")
  Sections[_o4138]:Slider({Name = "Ghost Duration", Default = 20, Minimum = 2, Maximum = 60, DisplayMethod = "Round", Callback = function(_o4174)
  end}, "BloxStrike_Ghost_Duration")
  Sections[_o4138]:ColorPicker({Name = "Ghost Color", Default = Color3.fromRGB(255, 200, 90), Callback = function(_o4175)
  end}, "BloxStrike_Ghost_Color")
end
_o4025["Games/BloxStrike/Features/Hitbox Expander.lua"] = function(...)
  local _o4176 = "Hitbox Expander"
  Sections[_o4176]:Toggle({Name = "Enable Hitbox Expander", KeybindEnabled = true, Default = false, Callback = function(_o4177)
    Utility:KillMaidInstance("BloxStrikeHitboxLoop")
    Utility:KillMaidInstance("BloxStrikeHitboxShootHook")
    if not _o4177 then
      BloxStrikeLibrary.WeaponMods.RestoreHitboxExpansion()
      return
    end
    local _o4178 = BloxStrikeLibrary.WeaponMods
    local _o4179 = _o4178.ResolveShootPacket()
    if not _o4179 then
      return
    end
    Utility:HookField(_o4179, "Send", "BloxStrikeHitboxExpander", function(_o4180, _o4181, ...)
      if type(_o4181) == "table" and type(_o4181.Bullets) == "table" then
        local _o4182, _o4183 = BloxStrikeLibrary.Tracers.GetWeaponRange(), NonomyLibrary:ReturnFeatures()
        local _o4184, _o4185 = _o4183["BloxStrike_Hitbox_Hit_Part"]:GetSelected(), _o4183["BloxStrike_Hitbox_Team_Check"].State
        for _o4186, _o4187 in ipairs(_o4181.Bullets) do
          if typeof(_o4187.Origin) == "Vector3" and typeof(_o4187.Direction) == "Vector3" and _o4187.Direction.Magnitude > 0 then
            local _o4188 = _o4178.FindExpandedHitboxTarget(_o4187.Origin, _o4187.Direction, _o4182, _o4184, _o4185)
            if _o4188 then
              _o4187.Direction = (_o4188.Position - _o4187.Origin).Unit
            end
          end
        end
      end
      return _o4180(_o4181, ...)
    end)
    Maid.BloxStrikeHitboxShootHook = function()
      Utility:HookField(_o4179, "Send", "BloxStrikeHitboxExpander", nil)
    end
    local _o4189 = tick()
    Maid.BloxStrikeHitboxLoop = Services.RunService.Heartbeat:Connect(function()
      if tick() - _o4189 < _o4178.HitboxSafeDelay then
        return
      end
      local _o4190 = NonomyLibrary:ReturnFeatures()
      _o4178.ApplyHitboxExpansion(_o4190["BloxStrike_Hitbox_Size"]:GetValue(), _o4190["BloxStrike_Hitbox_Transparency"]:GetValue(), _o4190["BloxStrike_Hitbox_Color"].Color, _o4190["BloxStrike_Hitbox_Team_Check"].State)
    end)
  end}, "BloxStrike_Hitbox_Expander")
  Sections[_o4176]:CheckBox({Name = "Team Check", Default = true, Callback = function(_o4191)
  end}, "BloxStrike_Hitbox_Team_Check")
  Sections[_o4176]:Slider({Name = "Hitbox Size", Default = 7, Minimum = 1, Maximum = 28, DisplayMethod = "Round", Callback = function(_o4192)
  end}, "BloxStrike_Hitbox_Size")
  Sections[_o4176]:Slider({Name = "Hitbox Transparency", Default = 0, Minimum = 0, Maximum = 1, DisplayMethod = "Hundredths", Callback = function(_o4193)
  end}, "BloxStrike_Hitbox_Transparency")
  Sections[_o4176]:Dropdown({Name = "Hit Selection", Multi = false, Required = true, Options = {"UpperTorso", "Head", "LowerTorso"}, Default = 1, Callback = function(_o4194)
  end}, "BloxStrike_Hitbox_Hit_Part")
  Sections[_o4176]:ColorPicker({Name = "Hitbox Color", Default = Color3.fromRGB(255, 70, 70), Callback = function(_o4195)
  end}, "BloxStrike_Hitbox_Color")
end
_o4025["Games/BloxStrike/Features/Hitmarkers.lua"] = function(...)
  local _o4196 = "Hitmarkers"
  Sections[_o4196]:Toggle({Name = "Enable Hitmarkers", KeybindEnabled = true, Default = false, Callback = function(_o4197)
    Utility:KillMaidInstance("BloxStrikeHitmarkerTracker")
    Utility:KillMaidInstance("BloxStrikeHitmarkerObservers")
    if not _o4197 then
      return
    end
    local _o4198 = BloxStrikeLibrary.Hitmarkers
    local _o4199, _o4200, _o4201 = _o4198.ResolveHitPackets()
    if not _o4199 or not _o4200 then
      return
    end
    local _o4202, _o4203, _o4204, _o4205 = 0.80000000000000004, {}, {}, {}
    for _o4206, _o4207 in pairs({[_o4199] = _o4198.CollectShotVictims, [_o4200] = _o4198.CollectMeleeVictims}) do
      Utility:HookField(_o4206, "Send", "BloxStrikeHitmarkers", function(_o4208, _o4209, ...)
        local _o4210, _o4211, _o4212 = table.pack(_o4208(_o4209, ...)), pcall(_o4207, _o4209)
        if _o4211 then
          _o4198.AddClaims(_o4204, _o4212, os.clock())
        end
        return table.unpack(_o4210, 1, _o4210.n)
      end)
      table.insert(_o4205, function()
        Utility:HookField(_o4206, "Send", "BloxStrikeHitmarkers", nil)
      end)
    end
    if _o4201 then
      table.insert(_o4205, _o4201.Listen(function(_o4213)
        local _o4214 = type(_o4213) == "table" and _o4213.Headshot and _o4198.ResolveVictimCharacter(_o4213.VictimUserId)
        local _o4215 = _o4214 and _o4204[_o4214]
        if _o4215 and _o4215[1] then
          _o4215[1].Headshot = true
        end
      end))
    end
    Maid.BloxStrikeHitmarkerObservers = function()
      for _o4216, _o4217 in ipairs(_o4205) do
        pcall(_o4217)
      end
    end
    Maid.BloxStrikeHitmarkerTracker = Services.RunService.Heartbeat:Connect(function()
      local _o4218, _o4219 = os.clock(), {}
      _o4198.PruneClaims(_o4204, _o4218, _o4202)
      for _o4220, _o4221 in ipairs(BloxStrikeLibrary.GetAllLiveCharacterModels()) do
        local _o4222, _o4223, _o4224 = _o4198.GetHealthValue(_o4221), _o4203[_o4221], _o4204[_o4221]
        if _o4222 and _o4223 and _o4222 < _o4223 and _o4224 and _o4224[1] then
          local _o4225, _o4226 = table.remove(_o4224, 1), NonomyLibrary:ReturnFeatures()
          _o4198.Display(_o4223 - _o4222, _o4225.Headshot, _o4225.Position, _o4226["BloxStrike_Hitmarker_Show"].State and {Id = "BloxStrikeHitmarker", Size = _o4226["BloxStrike_Hitmarker_Size"]:GetValue(), Thickness = _o4226["BloxStrike_Hitmarker_Thickness"]:GetValue(), Gap = _o4226["BloxStrike_Hitmarker_Gap"]:GetValue(), Duration = _o4226["BloxStrike_Hitmarker_Duration"]:GetValue(), Color = _o4226["BloxStrike_Hitmarker_Color"].Color, Outline = _o4226["BloxStrike_Hitmarker_Outline"].State, OutlineColor = _o4226["BloxStrike_Hitmarker_Outline_Color"].Color, OutlineThickness = _o4226["BloxStrike_Hitmarker_Outline_Thickness"]:GetValue()}, _o4226["BloxStrike_Hitmarker_Damage"].State and {FontName = Utility:OptionSelected(_o4226["BloxStrike_Damage_Font_Type"]:GetOptions()), TextSize = _o4226["BloxStrike_Damage_Font_Size"]:GetValue(), Color = _o4226["BloxStrike_Damage_Color"].Color, HeadshotColor = _o4226["BloxStrike_Headshot_Damage_Color"].Color, Duration = _o4226["BloxStrike_Damage_Duration"]:GetValue()})
        end
        _o4203[_o4221] = _o4222
        _o4219[_o4221] = true
      end
      for _o4227 in pairs(_o4203) do
        if not _o4219[_o4227] then
          _o4203[_o4227] = nil
        end
      end
    end)
  end}, "BloxStrike_Hitmarkers")
  Sections[_o4196]:CheckBox({Name = "Hitmarker", Default = true, Callback = function(_o4228)
  end}, "BloxStrike_Hitmarker_Show")
  Sections[_o4196]:CheckBox({Name = "Hitmarker Damage", Default = true, Callback = function(_o4229)
  end}, "BloxStrike_Hitmarker_Damage")
  Sections[_o4196]:Button({Name = "Test Hitmarker", KeybindEnabled = true, Callback = function()
    local _o4230, _o4231 = Services.Workspace.CurrentCamera, NonomyLibrary:ReturnFeatures()
    BloxStrikeLibrary.Hitmarkers.Display(math.random(18, 100), math.random(1, 3) == 1, _o4230.CFrame.Position + _o4230.CFrame.LookVector * 10, _o4231["BloxStrike_Hitmarker_Show"].State and {Id = "BloxStrikeHitmarker", Size = _o4231["BloxStrike_Hitmarker_Size"]:GetValue(), Thickness = _o4231["BloxStrike_Hitmarker_Thickness"]:GetValue(), Gap = _o4231["BloxStrike_Hitmarker_Gap"]:GetValue(), Duration = _o4231["BloxStrike_Hitmarker_Duration"]:GetValue(), Color = _o4231["BloxStrike_Hitmarker_Color"].Color, Outline = _o4231["BloxStrike_Hitmarker_Outline"].State, OutlineColor = _o4231["BloxStrike_Hitmarker_Outline_Color"].Color, OutlineThickness = _o4231["BloxStrike_Hitmarker_Outline_Thickness"]:GetValue()}, _o4231["BloxStrike_Hitmarker_Damage"].State and {FontName = Utility:OptionSelected(_o4231["BloxStrike_Damage_Font_Type"]:GetOptions()), TextSize = _o4231["BloxStrike_Damage_Font_Size"]:GetValue(), Color = _o4231["BloxStrike_Damage_Color"].Color, HeadshotColor = _o4231["BloxStrike_Headshot_Damage_Color"].Color, Duration = _o4231["BloxStrike_Damage_Duration"]:GetValue()})
  end}, "BloxStrike_Test_Hitmarker")
  Sections[_o4196]:Divider()
  Sections[_o4196]:ColorPicker({Name = "Hitmarker Color", Default = Color3.fromRGB(255, 255, 255), Callback = function(_o4232)
  end}, "BloxStrike_Hitmarker_Color")
  Sections[_o4196]:Slider({Name = "Hitmarker Size", Default = 8, Minimum = 4, Maximum = 30, DisplayMethod = "Round", Callback = function(_o4233)
  end}, "BloxStrike_Hitmarker_Size")
  Sections[_o4196]:Slider({Name = "Hitmarker Thickness", Default = 1, Minimum = 1, Maximum = 6, DisplayMethod = "Round", Callback = function(_o4234)
  end}, "BloxStrike_Hitmarker_Thickness")
  Sections[_o4196]:Slider({Name = "Hitmarker Gap", Default = 4, Minimum = 0, Maximum = 20, DisplayMethod = "Round", Callback = function(_o4235)
  end}, "BloxStrike_Hitmarker_Gap")
  Sections[_o4196]:Slider({Name = "Hitmarker Duration", Default = 0.29999999999999999, Minimum = 0.10000000000000001, Maximum = 2, DisplayMethod = "Tenths", Callback = function(_o4236)
  end}, "BloxStrike_Hitmarker_Duration")
  Sections[_o4196]:CheckBox({Name = "Hitmarker Outline", Default = true, Callback = function(_o4237)
  end}, "BloxStrike_Hitmarker_Outline")
  Sections[_o4196]:ColorPicker({Name = "Outline Color", Default = Color3.fromRGB(0, 0, 0), Callback = function(_o4238)
  end}, "BloxStrike_Hitmarker_Outline_Color")
  Sections[_o4196]:Slider({Name = "Outline Thickness", Default = 1, Minimum = 1, Maximum = 4, DisplayMethod = "Round", Callback = function(_o4239)
  end}, "BloxStrike_Hitmarker_Outline_Thickness")
  Sections[_o4196]:Divider()
  Sections[_o4196]:Dropdown({Name = "Damage Font Type", Multi = false, Required = true, Options = {"Code", "SourceSans", "Gotham", "GothamMedium", "GothamBold", "Arial", "ArialBold", "SourceSansBold", "Bodoni", "Cartoon"}, Default = 1, Callback = function(_o4240)
  end}, "BloxStrike_Damage_Font_Type")
  Sections[_o4196]:Slider({Name = "Damage Font Size", Default = 20, Minimum = 8, Maximum = 48, DisplayMethod = "Round", Callback = function(_o4241)
  end}, "BloxStrike_Damage_Font_Size")
  Sections[_o4196]:ColorPicker({Name = "Damage Color", Default = Color3.fromRGB(255, 255, 255), Callback = function(_o4242)
  end}, "BloxStrike_Damage_Color")
  Sections[_o4196]:ColorPicker({Name = "Headshot Damage Color", Default = Color3.fromRGB(255, 70, 70), Callback = function(_o4243)
  end}, "BloxStrike_Headshot_Damage_Color")
  Sections[_o4196]:Slider({Name = "Damage Duration", Default = 0.59999999999999998, Minimum = 0.20000000000000001, Maximum = 3, DisplayMethod = "Tenths", Callback = function(_o4244)
  end}, "BloxStrike_Damage_Duration")
end
_o4025["Games/BloxStrike/Features/Ragebot.lua"] = function(...)
  local _o4245 = "Ragebot"
  Sections[_o4245]:Toggle({Name = "Enable Ragebot", KeybindEnabled = true, Default = false, Callback = function(_o4246)
    Utility:KillMaidInstance("BloxStrikeRagebotTargetLoop")
    Utility:KillMaidInstance("BloxStrikeRagebotFireLoop")
    Utility:KillMaidInstance("BloxStrikeRagebotShootHook")
    Utility:KillMaidInstance("BloxStrikeRagebotString")
    if not _o4246 then
      return
    end
    local _o4247 = BloxStrikeLibrary.WeaponMods
    local _o4248 = _o4247.ResolveShootPacket()
    if not _o4248 then
      return
    end
    local _o4249, _o4250, _o4251 = nil, nil, 0
    Utility:HookField(_o4248, "Send", "BloxStrikeRagebot", function(_o4252, _o4253, ...)
      if _o4249 then
        _o4247.RedirectBullets(_o4253, _o4249.Position)
      end
      return _o4252(_o4253, ...)
    end)
    local _o4254 = _o4247.ResolvePerformRaycast()
    Utility:HookNamecall("BloxStrikeRagebot", function(_o4255, _o4256)
      return _o4247.ResolveAimedRay(_o4255, _o4256, _o4254, _o4249 and _o4249.Position)
    end, 1)
    Maid.BloxStrikeRagebotShootHook = function()
      Utility:HookField(_o4248, "Send", "BloxStrikeRagebot", nil)
      Utility:HookNamecall("BloxStrikeRagebot", nil)
    end
    Maid.BloxStrikeRagebotString = AimbotLibrary.CreateString()
    Maid.BloxStrikeRagebotTargetLoop = Services.RunService.Heartbeat:Connect(function()
      local _o4257 = NonomyLibrary:ReturnFeatures()
      _o4249 = _o4247.FindRageTarget({TeamCheck = _o4257["BloxStrike_Ragebot_Team_Check"].State, VisibleCheck = _o4257["BloxStrike_Ragebot_Visible_Check"].State, WallCheck = _o4257["BloxStrike_Ragebot_Wall_Check"].State, HitPart = _o4257["BloxStrike_Ragebot_Hit_Part"]:GetSelected(), PreferredCharacter = _o4250})
      AimbotLibrary.ReportCrosshairTarget(_o4249 and _o4249.Position)
      Maid.BloxStrikeRagebotString = AimbotLibrary.RenderTargetLine(Maid.BloxStrikeRagebotString, _o4257["BloxStrike_Ragebot_Target_Line"].State and _o4249 and _o4249.Position or nil)
    end)
    Maid.BloxStrikeRagebotFireLoop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["BloxStrike_Ragebot"].State do
        local _o4258 = NonomyLibrary:ReturnFeatures()
        if _o4249 then
          local _o4259 = _o4249:FindFirstAncestorOfClass("Model")
          if _o4259 ~= _o4250 then
            _o4250 = _o4259
            _o4251 = _o4247.ComputeHitsToKill(_o4259, _o4249.Name)
          end
          if _o4251 > 0 and _o4247.TryAutoFire() then
            _o4251 = _o4251 - 1
            if _o4251 <= 0 then
              _o4249 = nil
              _o4250 = nil
            end
          end
        end
        task.wait(_o4258["BloxStrike_Ragebot_Delay"]:GetValue())
      end
    end)
  end}, "BloxStrike_Ragebot")
  Sections[_o4245]:CheckBox({Name = "Team Check", Default = true, Callback = function(_o4260)
  end}, "BloxStrike_Ragebot_Team_Check")
  Sections[_o4245]:CheckBox({Name = "Visible Check", Default = false, Callback = function(_o4261)
  end}, "BloxStrike_Ragebot_Visible_Check")
  Sections[_o4245]:CheckBox({Name = "Wall Check", Default = true, Callback = function(_o4262)
  end}, "BloxStrike_Ragebot_Wall_Check")
  Sections[_o4245]:Divider()
  Sections[_o4245]:Slider({Name = "Delay", Default = 0.10000000000000001, Minimum = 0.050000000000000003, Maximum = 1, DisplayMethod = "Hundredths", Callback = function(_o4263)
  end}, "BloxStrike_Ragebot_Delay")
  Sections[_o4245]:Dropdown({Name = "Hit Selection", Multi = false, Required = true, Options = {"HumanoidRootPart", "Head", "LeftLowerArm", "LowerTorso", "RightHand", "RightLowerArm", "LeftFoot", "LeftHand", "RightFoot", "RightLowerLeg", "LeftLowerLeg", "RightUpperArm", "LeftUpperArm", "UpperTorso", "RightUpperLeg", "LeftUpperLeg"}, Default = 2, Callback = function(_o4264)
  end}, "BloxStrike_Ragebot_Hit_Part")
  Sections[_o4245]:Divider()
  Sections[_o4245]:Button({Name = "Customize Target Line", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "BloxStrike_Ragebot_Customize_Target_Line")
  Sections[_o4245]:CheckBox({Name = "Target Line", Default = false, Callback = function(_o4265)
  end}, "BloxStrike_Ragebot_Target_Line")
end
_o4025["Games/BloxStrike/Features/Screen Visuals.lua"] = function(...)
  local _o4266 = "Screen Visuals"
  Sections[_o4266]:Toggle({Name = "Enable No Flashbang", KeybindEnabled = true, Default = false, Callback = function(_o4267)
    Utility:KillMaidInstance("BloxStrikeNoFlashbang")
    local _o4268 = _o4267 and BloxStrikeLibrary.WeaponMods.ResolveHookTargets().Flash
    if not _o4268 then
      return
    end
    local _o4269, _o4270 = pcall(hookfunction, _o4268, function()
    end)
    if _o4269 then
      Maid.BloxStrikeNoFlashbang = function()
        pcall(hookfunction, _o4268, _o4270)
      end
    end
  end}, "BloxStrike_No_Flashbang")
  Sections[_o4266]:Toggle({Name = "Enable No Smoke", KeybindEnabled = true, Default = false, Callback = function(_o4271)
    Utility:KillMaidInstance("BloxStrikeNoSmoke")
    local _o4272 = _o4271 and BloxStrikeLibrary.WeaponMods.ResolveHookTargets().CreateVoxelSmoke
    if not _o4272 then
      return
    end
    local _o4273, _o4274 = pcall(hookfunction, _o4272, function()
    end)
    if _o4273 then
      Maid.BloxStrikeNoSmoke = function()
        pcall(hookfunction, _o4272, _o4274)
      end
    end
  end}, "BloxStrike_No_Smoke")
  Sections[_o4266]:Divider()
  Sections[_o4266]:Toggle({Name = "Enable Field Of View", KeybindEnabled = true, Default = false, Callback = function(_o4275)
    if not _o4275 then
      Utility:KillMaidInstance("BloxStrikeFieldOfView")
      return
    end
    local _o4276 = "NonomyBloxStrikeFieldOfView"
    Services.RunService:BindToRenderStep(_o4276, Enum.RenderPriority.Camera.Value + 10, function()
      local _o4277 = workspace.CurrentCamera
      if not _o4277 then
        return
      end
      if BloxStrikeLibrary.Camera.IsScoped() then
        return
      end
      _o4277.FieldOfView = NonomyLibrary:ReturnFeatures()["BloxStrike_Field_Of_View_Value"]:GetValue()
    end)
    Maid.BloxStrikeFieldOfView = function()
      Services.RunService:UnbindFromRenderStep(_o4276)
    end
  end}, "BloxStrike_Field_Of_View")
  Sections[_o4266]:Slider({Name = "Field Of View Value", Default = 70, Minimum = 40, Maximum = 120, DisplayMethod = "Round", Callback = function(_o4278)
  end}, "BloxStrike_Field_Of_View_Value")
  Sections[_o4266]:Divider()
  Sections[_o4266]:Toggle({Name = "Enable Arm Color", KeybindEnabled = true, Default = false, Callback = function(_o4279)
    if not _o4279 then
      Utility:KillMaidInstance("BloxStrikeArmChams")
      Utility:KillMaidInstance("BloxStrikeArmChamsRestore")
      return
    end
    local _o4280, _o4281 = BloxStrikeLibrary.Viewmodel, {}
    Maid.BloxStrikeArmChamsRestore = function()
      _o4280.RestoreChams(_o4281)
    end
    Maid.BloxStrikeArmChams = Services.RunService.RenderStepped:Connect(function()
      local _o4282 = NonomyLibrary:ReturnFeatures()
      local _o4283, _o4284 = _o4282["BloxStrike_Arm_Color"].Color, _o4280.ResolveMaterial(Utility:OptionSelected(_o4282["BloxStrike_Arm_Material"]:GetOptions()))
      for _o4285, _o4286 in ipairs(_o4280.ResolveViewmodels()) do
        for _o4287, _o4288 in ipairs(_o4280.CollectParts(_o4286, false)) do
          _o4280.ApplyChams(_o4288, _o4283, _o4284, _o4281)
        end
      end
      _o4280.PruneChams(_o4281)
    end)
  end}, "BloxStrike_Arm_Chams")
  Sections[_o4266]:ColorPicker({Name = "Arm Color", Default = Color3.fromRGB(124, 233, 255), Callback = function(_o4289)
  end}, "BloxStrike_Arm_Color")
  Sections[_o4266]:Dropdown({Name = "Arm Material", Multi = false, Required = true, Options = table.clone(BloxStrikeLibrary.Viewmodel.Materials), Default = 1, Callback = function(_o4290)
  end}, "BloxStrike_Arm_Material")
  Sections[_o4266]:Divider()
  Sections[_o4266]:Toggle({Name = "Enable Gun Color", KeybindEnabled = true, Default = false, Callback = function(_o4291)
    if not _o4291 then
      Utility:KillMaidInstance("BloxStrikeGunChams")
      Utility:KillMaidInstance("BloxStrikeGunChamsRestore")
      return
    end
    local _o4292, _o4293 = BloxStrikeLibrary.Viewmodel, {}
    Maid.BloxStrikeGunChamsRestore = function()
      _o4292.RestoreChams(_o4293)
    end
    Maid.BloxStrikeGunChams = Services.RunService.RenderStepped:Connect(function()
      local _o4294 = NonomyLibrary:ReturnFeatures()
      local _o4295, _o4296 = _o4294["BloxStrike_Gun_Color"].Color, _o4292.ResolveMaterial(Utility:OptionSelected(_o4294["BloxStrike_Gun_Material"]:GetOptions()))
      for _o4297, _o4298 in ipairs(_o4292.ResolveViewmodels()) do
        for _o4299, _o4300 in ipairs(_o4292.CollectParts(_o4298, true)) do
          _o4292.ApplyChams(_o4300, _o4295, _o4296, _o4293)
        end
      end
      _o4292.PruneChams(_o4293)
    end)
  end}, "BloxStrike_Gun_Chams")
  Sections[_o4266]:ColorPicker({Name = "Gun Color", Default = Color3.fromRGB(255, 120, 200), Callback = function(_o4301)
  end}, "BloxStrike_Gun_Color")
  Sections[_o4266]:Dropdown({Name = "Gun Material", Multi = false, Required = true, Options = table.clone(BloxStrikeLibrary.Viewmodel.Materials), Default = 1, Callback = function(_o4302)
  end}, "BloxStrike_Gun_Material")
end
_o4025["Games/BloxStrike/Features/Silent Aim.lua"] = function(...)
  local _o4303 = "Silent Aim"
  Sections[_o4303]:Toggle({Name = "Enable Silent Aim", KeybindEnabled = true, Default = false, Callback = function(_o4304)
    Utility:KillMaidInstance("BloxStrikeSilentAimLoop")
    Utility:KillMaidInstance("BloxStrikeSilentAimShootHook")
    Utility:KillMaidInstance("BloxStrikeSilentAimString")
    if not _o4304 then
      return
    end
    local _o4305 = BloxStrikeLibrary.WeaponMods
    local _o4306 = _o4305.ResolveShootPacket()
    if not _o4306 then
      return
    end
    local _o4307
    Utility:HookField(_o4306, "Send", "BloxStrikeSilentAim", function(_o4308, _o4309, ...)
      if _o4307 then
        _o4305.RedirectBullets(_o4309, _o4307.Position)
      end
      return _o4308(_o4309, ...)
    end)
    local _o4310 = _o4305.ResolvePerformRaycast()
    Utility:HookNamecall("BloxStrikeSilentAim", function(_o4311, _o4312)
      return _o4305.ResolveAimedRay(_o4311, _o4312, _o4310, _o4307 and _o4307.Position)
    end, 1)
    Maid.BloxStrikeSilentAimShootHook = function()
      Utility:HookField(_o4306, "Send", "BloxStrikeSilentAim", nil)
      Utility:HookNamecall("BloxStrikeSilentAim", nil)
    end
    Maid.BloxStrikeSilentAimString = AimbotLibrary.CreateString()
    Maid.BloxStrikeSilentAimLoop = Services.RunService.Heartbeat:Connect(function()
      local _o4313 = NonomyLibrary:ReturnFeatures()
      _o4307 = _o4305.FindSilentTarget({TeamCheck = _o4313["BloxStrike_Silent_Team_Check"].State, Wallbang = _o4313["BloxStrike_Silent_Wallbang"].State, UseFOV = _o4313["BloxStrike_Silent_Use_FOV"].State, FOVRadius = _o4313["BloxStrike_Silent_FOV_Radius"]:GetValue(), HitPart = _o4313["BloxStrike_Silent_Hit_Part"]:GetSelected()})
      AimbotLibrary.ReportCrosshairTarget(_o4307 and _o4307.Position)
      Maid.BloxStrikeSilentAimString = AimbotLibrary.RenderTargetLine(Maid.BloxStrikeSilentAimString, _o4313["BloxStrike_Silent_Target_Line"].State and _o4307 and _o4307.Position or nil)
    end)
  end}, "BloxStrike_Silent_Aim")
  Sections[_o4303]:CheckBox({Name = "Team Check", Default = true, Callback = function(_o4314)
  end}, "BloxStrike_Silent_Team_Check")
  Sections[_o4303]:CheckBox({Name = "Wallbang", Default = false, Callback = function(_o4315)
  end}, "BloxStrike_Silent_Wallbang")
  Sections[_o4303]:Divider()
  Sections[_o4303]:Toggle({Name = "Use Field Circle", Default = false, Callback = function(_o4316)
    if not _o4316 then
      if Maid.BloxStrikeSilentAimFieldCircle then
        Maid.BloxStrikeSilentAimFieldCircle.Destroy()
        Maid.BloxStrikeSilentAimFieldCircle = nil
      end
      return
    end
    local _o4317 = NonomyLibrary:ReturnFeatures()
    Maid.BloxStrikeSilentAimFieldCircle = ScreenLibrary.FOV.Create({Id = "BloxStrikeSilentAim", Radius = _o4317["BloxStrike_Silent_FOV_Radius"]:GetValue(), Visible = true, FollowMouse = false, ZIndex = 10})
    if not _o4317["BloxStrike_Silent_Field_Always_On"].State then
      Maid.BloxStrikeSilentAimFieldCircle.Hide()
    end
  end}, "BloxStrike_Silent_Use_FOV")
  Sections[_o4303]:Button({Name = "Customize Field Circle", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "BloxStrike_Silent_Customize_Field_Circle")
  Sections[_o4303]:CheckBox({Name = "Field Always On", Default = true, Callback = function(_o4318)
    if not Maid.BloxStrikeSilentAimFieldCircle then
      return
    end
    if _o4318 then
      Maid.BloxStrikeSilentAimFieldCircle.Show()
    else
      Maid.BloxStrikeSilentAimFieldCircle.Hide()
    end
  end}, "BloxStrike_Silent_Field_Always_On")
  Sections[_o4303]:Slider({Name = "Field Radius", Default = 50, Minimum = 0, Maximum = 800, DisplayMethod = "Round", Callback = function(_o4319)
    if Maid.BloxStrikeSilentAimFieldCircle then
      Maid.BloxStrikeSilentAimFieldCircle.Edit({Radius = _o4319})
    end
  end}, "BloxStrike_Silent_FOV_Radius")
  Sections[_o4303]:Dropdown({Name = "Hit Selection", Multi = false, Required = true, Options = {"HumanoidRootPart", "Head", "LeftLowerArm", "LowerTorso", "RightHand", "RightLowerArm", "LeftFoot", "LeftHand", "RightFoot", "RightLowerLeg", "LeftLowerLeg", "RightUpperArm", "LeftUpperArm", "UpperTorso", "RightUpperLeg", "LeftUpperLeg"}, Default = 2, Callback = function(_o4320)
  end}, "BloxStrike_Silent_Hit_Part")
  Sections[_o4303]:Divider()
  Sections[_o4303]:Button({Name = "Customize Target Line", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "BloxStrike_Silent_Customize_Target_Line")
  Sections[_o4303]:CheckBox({Name = "Target Line", Default = false, Callback = function(_o4321)
  end}, "BloxStrike_Silent_Target_Line")
end
_o4025["Games/BloxStrike/Features/Third Person.lua"] = function(...)
  local _o4322 = "Third Person"
  Sections[_o4322]:Toggle({Name = "Enable Third Person", KeybindEnabled = true, Default = false, Callback = function(_o4323)
    Utility:KillMaidInstance("BloxStrikeThirdPerson")
    Utility:KillMaidInstance("BloxStrikeThirdPersonRestore")
    if not _o4323 then
      return
    end
    local _o4324, _o4325 = BloxStrikeLibrary.WeaponMods, BloxStrikeLibrary.CosmeticsUnlock.ResolveModule({"Controllers", "CameraController"})
    local _o4326 = _o4324.ResolvePerformRaycast()
    if type(_o4325) ~= "table" or type(_o4325.setPerspective) ~= "function" then
      Utility:Notify(false, "Third Person could not find the camera controller.")
      return
    end
    local _o4327 = {}
    Utility:HookField(_o4325, "setPerspective", "BloxStrikeThirdPerson", function(_o4328, _o4329, _o4330, _o4331)
      if _o4329 == true and not _o4330 then
        return _o4328(false, false, NonomyLibrary:ReturnFeatures()["BloxStrike_Third_Person_Distance"]:GetValue())
      end
      return _o4328(_o4329, _o4330, _o4331)
    end)
    Utility:HookNamecall("BloxStrikeThirdPerson", function(_o4332, _o4333)
      return _o4324.ResolveCrosshairRay(_o4332, _o4333, _o4326)
    end)
    Maid.BloxStrikeThirdPersonRestore = function()
      Utility:HookField(_o4325, "setPerspective", "BloxStrikeThirdPerson", nil)
      Utility:HookNamecall("BloxStrikeThirdPerson", nil)
      for _o4334, _o4335 in pairs(_o4327) do
        if _o4334.Parent then
          _o4334.LocalTransparencyModifier = _o4335
        end
      end
      pcall(_o4325.setPerspective, true, _o4325.isForceLockOverrideActive())
    end
    Maid.BloxStrikeThirdPerson = Services.RunService.RenderStepped:Connect(function()
      local _o4336 = NonomyLibrary:ReturnFeatures()["BloxStrike_Third_Person_Hide_Viewmodel"].State
      for _o4337, _o4338 in ipairs(BloxStrikeLibrary.Viewmodel.ResolveViewmodels()) do
        for _o4339, _o4340 in ipairs(_o4338:GetDescendants()) do
          if _o4340:IsA("BasePart") then
            if _o4336 then
              if _o4327[_o4340] == nil then
                _o4327[_o4340] = _o4340.LocalTransparencyModifier
              end
              _o4340.LocalTransparencyModifier = 1
            elseif _o4327[_o4340] ~= nil then
              _o4340.LocalTransparencyModifier = _o4327[_o4340]
              _o4327[_o4340] = nil
            end
          end
        end
      end
      for _o4341 in pairs(_o4327) do
        if not _o4341.Parent then
          _o4327[_o4341] = nil
        end
      end
    end)
  end}, "BloxStrike_Third_Person")
  Sections[_o4322]:CheckBox({Name = "Hide Viewmodel", Default = true, Callback = function(_o4342)
  end}, "BloxStrike_Third_Person_Hide_Viewmodel")
  Sections[_o4322]:Slider({Name = "Third Person Distance", Default = 8, Minimum = 2, Maximum = 25, DisplayMethod = "Tenths", Callback = function(_o4343)
  end}, "BloxStrike_Third_Person_Distance")
end
_o4025["Games/BloxStrike/Features/Unlock All.lua"] = function(...)
  local _o4344 = "Unlock All"
  Sections[_o4344]:SubLabel({Text = "Grants every skin, knife and glove locally, equip them from the game's own Loadout and Inventory menus. Equipped skins are saved and restored automatically."})
  Sections[_o4344]:Toggle({Name = "Enable Unlock All", KeybindEnabled = true, Default = false, Callback = function(_o4345)
    Utility:KillMaidInstance("BloxStrikeUnlockAll")
    if not _o4345 then
      return
    end
    local _o4346 = BloxStrikeLibrary.CosmeticsUnlock
    local _o4347, _o4348 = _o4346.ResolveSkinsLibrary(), _o4346.ResolveRemotes()
    local _o4349, _o4350, _o4351, _o4352 = _o4348 and _o4348.Inventory, _o4346.ResolveViewmodelClass(), _o4346.ResolveCharacterAnimatorClass(), _o4346.ResolveCreateWeaponModel()
    local _o4353 = _o4352 and getmetatable(_o4352)
    if not _o4347 or not _o4349 or not _o4350 or not _o4351 or type(_o4353) ~= "table" then
      return
    end
    local _o4354, _o4355, _o4356 = _o4346.CollectInventoryIdentifiers(), _o4346.BuildCatalogueItems(), {}
    _o4346.InjectInventory(_o4355)
    local _o4357, _o4358, _o4359, _o4360, _o4361, _o4362, _o4363 = _o4347.GetCharacterModel, _o4350.new, _o4350.addAttachments, _o4351.new, _o4353.__call, _o4349.EquipSpecialItem.Send, _o4349.EquipLoadoutSkin.Send
    _o4347.GetCharacterModel = function(_o4364, _o4365, _o4366, _o4367, _o4368, _o4369, _o4370, _o4371)
      local _o4372 = not _o4346.IsSharedWeaponCall() and _o4346.ResolveReplacementItem(_o4364, _o4365, _o4354)
      if _o4372 then
        return _o4357(_o4372.Name, _o4372.Skin, _o4372.Float, _o4372.StatTrack, _o4372.NameTag, _o4369, _o4372.Stickers, _o4371)
      end
      return _o4357(_o4364, _o4365, _o4366, _o4367, _o4368, _o4369, _o4370, _o4371)
    end
    _o4350.new = function(_o4373, _o4374, _o4375, _o4376, ...)
      if not _o4376 and type(_o4373) == "table" and not _o4373.ViewmodelCameraWeapon and _o4346.IsLocalPlayer(_o4373.Player) then
        local _o4377 = _o4346.ResolveReplacementItem(_o4374, _o4375, _o4354)
        if _o4377 then
          _o4373.ViewmodelCameraWeapon = _o4377.Name ~= _o4374 and _o4377.Name or nil
          _o4375 = _o4377.Skin
        end
      end
      return _o4358(_o4373, _o4374, _o4375, _o4376, ...)
    end
    _o4350.addAttachments = function(_o4378, _o4379, ...)
      if type(_o4378) == "table" and _o4346.IsLocalPlayer(_o4378.Player) then
        local _o4380 = _o4346.ResolveEquippedGloves(_o4378.Team)
        if _o4380 then
          _o4379 = {SkinIdentifier = _o4380._id, Name = _o4380.Name, Skin = _o4380.Skin, Float = _o4380.Float}
        end
      end
      return _o4359(_o4378, _o4379, ...)
    end
    _o4351.new = function(_o4381, _o4382, ...)
      if _o4346.IsLocalPlayer(_o4381) and _o4346.GetWeaponClass(_o4382) == "Melee" then
        local _o4383 = _o4346.ResolveDisplayItem(_o4382)
        if _o4383 then
          _o4382 = _o4383.Name
        end
      end
      return _o4360(_o4381, _o4382, ...)
    end
    _o4353.__call = function(_o4384, _o4385, _o4386, _o4387, ...)
      if _o4346.IsLocalPlayer(_o4385) then
        _o4386 = _o4346.ReplaceEquippedData(_o4386, _o4354)
        _o4387 = _o4346.ReplaceSlotData(_o4387, _o4354)
      end
      return _o4361(_o4384, _o4385, _o4386, _o4387, ...)
    end
    local function _o4388()
      _o4346.SaveOverrides(_o4356)
      _o4346.RefreshLoadoutInterface()
      task.spawn(_o4346.RefreshMenuCharacter)
      _o4346.RefreshLocalViewmodels(_o4354)
    end
    _o4349.EquipSpecialItem.Send = function(_o4389)
      Maid.BloxStrikeUnlockAllReskin = task.defer(_o4388)
      return _o4346.InterceptEquip(_o4389, "Special", _o4362, _o4356, _o4354)
    end
    _o4349.EquipLoadoutSkin.Send = function(_o4390)
      Maid.BloxStrikeUnlockAllReskin = task.defer(_o4388)
      return _o4346.InterceptEquip(_o4390, "Loadout", _o4363, _o4356, _o4354)
    end
    local _o4393, _o4394 = _o4346.CreateDataListener("Inventory", function()
      _o4346.InjectInventory(_o4355)
    end), _o4346.CreateDataListener("Loadout", function()
        for _o4391, _o4392 in pairs(_o4356) do
          _o4346.ApplyByKind[_o4392.Kind](_o4392.Payload)
        end
      end)
    if _o4346.LoadSavedOverrides(_o4356, _o4354) then
      task.spawn(_o4346.RefreshMenuCharacter)
    end
    _o4346.RefreshLoadoutInterface()
    _o4346.RefreshLocalViewmodels(_o4354)
    Maid.BloxStrikeUnlockAll = function()
      Utility:KillMaidInstance("BloxStrikeUnlockAllReskin")
      _o4346.RemoveDataListener("Inventory", _o4393)
      _o4346.RemoveDataListener("Loadout", _o4394)
      _o4347.GetCharacterModel = _o4357
      _o4350.new = _o4358
      _o4350.addAttachments = _o4359
      _o4351.new = _o4360
      _o4353.__call = _o4361
      _o4349.EquipSpecialItem.Send = _o4362
      _o4349.EquipLoadoutSkin.Send = _o4363
      _o4346.RefreshLoadoutInterface()
      _o4346.RefreshLocalViewmodels({})
    end
  end}, "BloxStrike_Unlock_All")
  Sections[_o4344]:Button({Name = "Randomize Skins", KeybindEnabled = true, Callback = function()
    local _o4395 = BloxStrikeLibrary.CosmeticsUnlock.ResolveRemotes()
    local _o4396 = _o4395 and _o4395.Inventory
    if not _o4396 then
      return
    end
    local _o4397 = {Loadout = _o4396.EquipLoadoutSkin, Special = _o4396.EquipSpecialItem}
    for _o4398, _o4399 in ipairs(BloxStrikeLibrary.CosmeticsUnlock.CollectRandomSkinPayloads()) do
      _o4397[_o4399.Kind].Send(_o4399.Payload)
    end
  end}, "WriteHere")
end
_o4025["Games/BloxStrike/Features/Weapon Mods.lua"] = function(...)
  local _o4400 = "Weapon Mods"
  Sections[_o4400]:Toggle({Name = "Enable No Recoil", KeybindEnabled = true, Default = false, Callback = function(_o4401)
    Utility:KillMaidInstance("BloxStrikeNoRecoil")
    if not _o4401 then
      return
    end
    local _o4402, _o4403, _o4404 = BloxStrikeLibrary.WeaponMods.ResolveHookTargets(), {}, {}
    if _o4402.RecoilTable then
      _o4403[_o4402.RecoilTable.setWeaponRecoil] = function()
      end
    end
    if _o4402.KickTable then
      _o4403[_o4402.KickTable.weaponKick] = function()
      end
    end
    if _o4402.CalculateRecoilOffset then
      _o4403[_o4402.CalculateRecoilOffset] = function()
        return UDim2.new()
      end
    end
    for _o4405, _o4406 in pairs(_o4403) do
      local _o4407, _o4408 = pcall(hookfunction, _o4405, _o4406)
      if _o4407 then
        _o4404[_o4405] = _o4408
      end
    end
    Maid.BloxStrikeNoRecoil = function()
      for _o4409, _o4410 in pairs(_o4404) do
        pcall(hookfunction, _o4409, _o4410)
      end
    end
  end}, "BloxStrike_No_Recoil")
  Sections[_o4400]:Toggle({Name = "Enable No Spread", KeybindEnabled = true, Default = false, Callback = function(_o4411)
    Utility:KillMaidInstance("BloxStrikeNoSpread")
    local _o4412 = _o4411 and BloxStrikeLibrary.WeaponMods.ResolveHookTargets().SpreadTable
    if not _o4412 then
      return
    end
    local _o4413 = _o4412.getTrueSpread
    local _o4414, _o4415 = pcall(hookfunction, _o4413, function()
      return 0
    end)
    if _o4414 then
      Maid.BloxStrikeNoSpread = function()
        pcall(hookfunction, _o4413, _o4415)
      end
    end
  end}, "BloxStrike_No_Spread")
  Sections[_o4400]:Divider()
  Sections[_o4400]:Toggle({Name = "Enable No Scope Blur", KeybindEnabled = true, Default = false, Callback = function(_o4416)
    if not _o4416 then
      Utility:KillMaidInstance("BloxStrikeNoScopeBlurLoop")
      return
    end
    Maid.BloxStrikeNoScopeBlurLoop = Services.RunService.Heartbeat:Connect(function()
      BloxStrikeLibrary.WeaponMods.SuppressScopeBlur()
    end)
  end}, "BloxStrike_No_Scope_Blur")
  Sections[_o4400]:Toggle({Name = "Enable No Scope Sway", KeybindEnabled = true, Default = false, Callback = function(_o4417)
    Utility:KillMaidInstance("BloxStrikeNoScopeSway")
    if not _o4417 then
      return
    end
    local _o4418, _o4419 = BloxStrikeLibrary.WeaponMods.ResolveZoomSpring(), BloxStrikeLibrary.WeaponMods.ResolveZoomSpringState()
    if not _o4418 or not _o4419 then
      return
    end
    local _o4420, _o4421 = _o4418.SetZoomParameters, nil
    local _o4425 = pcall(function()
      _o4421 = hookfunction(_o4420, function(_o4422, _o4423)
        local _o4424 = _o4421(_o4422, _o4423)
        pcall(function()
          _o4419.x = _o4419.goal
          _o4419.v = 0
        end)
        return _o4424
      end)
    end)
    if _o4425 then
      Maid.BloxStrikeNoScopeSway = function()
        pcall(hookfunction, _o4420, _o4421)
      end
    end
  end}, "BloxStrike_No_Scope_Sway")
  Sections[_o4400]:Toggle({Name = "Enable Wallbang Penetration", KeybindEnabled = true, Default = false, Callback = function(_o4426)
    Utility:KillMaidInstance("BloxStrikeNoPenetrationFalloff")
    local _o4427 = _o4426 and BloxStrikeLibrary.WeaponMods.ResolveApplyMapMinPenetration()
    if not _o4427 then
      return
    end
    local _o4428, _o4429 = pcall(hookfunction, _o4427, function()
      return math.huge
    end)
    if _o4428 then
      Maid.BloxStrikeNoPenetrationFalloff = function()
        pcall(hookfunction, _o4427, _o4429)
      end
    end
  end}, "BloxStrike_No_Penetration_Falloff")
  Sections[_o4400]:Divider()
  Sections[_o4400]:Toggle({Name = "Enable Firerate Changer", KeybindEnabled = true, Default = false, Callback = function(_o4430)
    Utility:KillMaidInstance("BloxStrikeFirerateLoop")
    Utility:KillMaidInstance("BloxStrikeFirerateRestore")
    if not _o4430 then
      return
    end
    local _o4431 = BloxStrikeLibrary.WeaponMods
    local _o4432 = _o4431.ResolveFireRateObjects()
    local _o4433 = _o4431.CaptureFireRates(_o4432)
    Maid.BloxStrikeFirerateRestore = function()
      for _o4434, _o4435 in pairs(_o4433) do
        _o4431.SetFireRate(_o4434, _o4435)
      end
    end
    Maid.BloxStrikeFirerateLoop = Services.RunService.Heartbeat:Connect(function()
      local _o4436 = math.max(NonomyLibrary:ReturnFeatures()["Toggle_BloxStrike_Firerate_Value"]:GetValue(), 0.01)
      for _o4437, _o4438 in ipairs(_o4432) do
        _o4431.SetFireRate(_o4438, _o4436)
      end
    end)
  end}, "BloxStrike_Firerate")
  Sections[_o4400]:Slider({Name = "Firerate", Default = 0.01, Minimum = 0, Maximum = 1, DisplayMethod = "Decimal", Callback = function(_o4439)
  end}, "Toggle_BloxStrike_Firerate_Value")
end
_o4025["Games/BloxStrike/Library/BloxStrikeLibrary.lua"] = function(...)
  local _o4440, _o4441, _o4442 = {}, {["Terrorists"] = Color3.fromRGB(204, 170, 80), ["Counter-Terrorists"] = Color3.fromRGB(100, 149, 200)}, Color3.new(1, 1, 1)
  function _o4440.GetPlayerTeam(_o4443)
    if not _o4443 then
      return nil
    end
    return _o4443:GetAttribute("Team")
  end
  function _o4440.IsParticipant(_o4444)
    return typeof(_o4444) == "Instance" and (_o4444:IsA("Player") or _o4444:IsA("Folder"))
  end
  function _o4440.GetParticipants()
    local _o4445, _o4446 = Services.Players:GetPlayers(), Services.ReplicatedStorage:FindFirstChild("Combatants")
    if _o4446 then
      for _o4447, _o4448 in ipairs(_o4446:GetChildren()) do
        if _o4448:IsA("Folder") then
          table.insert(_o4445, _o4448)
        end
      end
    end
    return _o4445
  end
  function _o4440.GetParticipantName(_o4449)
    return _o4449:GetAttribute("DisplayName") or _o4449.Name
  end
  function _o4440.ResolveParticipantFromKey(_o4450)
    local _o4451 = tonumber(_o4450)
    if not _o4451 or _o4451 == 0 then
      return nil
    end
    if _o4451 > -1000 then
      return Services.Players:GetPlayerByUserId(_o4451)
    end
    local _o4452 = Services.ReplicatedStorage:FindFirstChild("Combatants")
    return _o4452 and _o4452:FindFirstChild(tostring(-_o4451 - 1000))
  end
  function _o4440.ResolvePlayerFromCharacter(_o4453)
    if not _o4453 then
      return nil
    end
    if _o4453:GetAttribute("Bot") then
      local _o4454, _o4455 = Services.ReplicatedStorage:FindFirstChild("Combatants"), _o4453:GetAttribute("CombatantId")
      return _o4454 and _o4455 ~= nil and _o4454:FindFirstChild(tostring(_o4455)) or nil
    end
    return Services.Players:GetPlayerFromCharacter(_o4453) or Services.Players:FindFirstChild(_o4453.Name)
  end
  function _o4440.IsTeammate(_o4456)
    local _o4457, _o4458 = Utility:GetPlayer(), _o4440.IsParticipant(_o4456) and _o4456 or _o4440.ResolvePlayerFromCharacter(_o4456)
    if not _o4458 or _o4458 == _o4457 then
      return false
    end
    local _o4459, _o4460 = _o4440.GetPlayerTeam(_o4457), _o4440.GetPlayerTeam(_o4458)
    if not _o4459 or not _o4460 then
      return false
    end
    return _o4459 == _o4460
  end
  function _o4440.GetTeamColor(_o4461)
    local _o4462 = _o4440.IsParticipant(_o4461) and _o4461 or _o4440.ResolvePlayerFromCharacter(_o4461)
    local _o4463 = _o4440.GetPlayerTeam(_o4462)
    return _o4463 and _o4441[_o4463] or _o4442
  end
  function _o4440.ResolveCharactersFolder()
    if _o4440.CharactersFolder and _o4440.CharactersFolder.Parent then
      return _o4440.CharactersFolder
    end
    _o4440.CharactersFolder = Services.Workspace:FindFirstChild("Characters")
    return _o4440.CharactersFolder
  end
  function _o4440.IsCharacterModel(_o4464)
    return _o4464 ~= nil and _o4464:IsA("Model") and _o4464:GetAttribute("Dead") ~= nil and _o4464:FindFirstChild("HumanoidRootPart") ~= nil
  end
  function _o4440.IsCharacterAlive(_o4465)
    return _o4465 ~= nil and _o4465:GetAttribute("Dead") == false
  end
  function _o4440.GetCharacterHealth(_o4466)
    if not _o4466 then
      return 0, 100
    end
    return _o4466:GetAttribute("Health") or 0, _o4466:GetAttribute("MaxHealth") or 100
  end
  function _o4440.ResolveCharacterModel(_o4467)
    local _o4468 = _o4440.ResolveCharactersFolder()
    if not _o4468 or not _o4467 then
      return nil
    end
    if _o4467:IsA("Folder") then
      for _o4469, _o4470 in ipairs(_o4468:GetDescendants()) do
        if _o4470:GetAttribute("Bot") and tostring(_o4470:GetAttribute("CombatantId")) == _o4467.Name and _o4440.IsCharacterModel(_o4470) then
          return _o4470
        end
      end
      return nil
    end
    local _o4471 = _o4468:FindFirstChild(_o4467.Name, true)
    if _o4440.IsCharacterModel(_o4471) then
      return _o4471
    end
    return nil
  end
  function _o4440.CollectCharacterModels(_o4472, _o4473, _o4474)
    for _o4475, _o4476 in ipairs(_o4472:GetChildren()) do
      if _o4476:IsA("Folder") then
        _o4440.CollectCharacterModels(_o4476, _o4473, _o4474)
      elseif _o4440.IsCharacterModel(_o4476) then
        local _o4477 = _o4440.ResolvePlayerFromCharacter(_o4476)
        if _o4477 and _o4477 ~= _o4473 then
          table.insert(_o4474, _o4476)
        end
      end
    end
    return _o4474
  end
  function _o4440.GetAllLiveCharacterModels()
    local _o4478 = _o4440.ResolveCharactersFolder()
    if not _o4478 then
      return {}
    end
    return _o4440.CollectCharacterModels(_o4478, Utility:GetPlayer(), {})
  end
  _o4440.WeaponMods = {HookTargets = nil, FireRateObjects = nil}
  local _o4479, _o4480 = _o4440.WeaponMods, 0.050000000000000003
  function _o4479.ComputeMouseDeltaToTarget(_o4481, _o4482)
    local _o4483 = _o4481.CFrame
    local _o4484 = _o4482 - _o4483.Position
    if _o4484.Magnitude < 0.01 then
      return Vector2.new(0, 0)
    end
    local _o4485 = Services.UserInputService.MouseDeltaSensitivity
    if not _o4485 or _o4485 <= 0 then
      return Vector2.new(0, 0)
    end
    local _o4486 = _o4483:VectorToObjectSpace(_o4484.Unit)
    local _o4487, _o4488, _o4489 = math.atan2(-_o4486.X, -_o4486.Z), math.atan2(_o4486.Y, -_o4486.Z), _o4480 * _o4485
    return Vector2.new(-math.deg(_o4487) / _o4489, -math.deg(_o4488) / _o4489)
  end
  function _o4479.ResolveHookTargets()
    if _o4479.HookTargets then
      return _o4479.HookTargets
    end
    local _o4490 = {}
    for _o4491, _o4492 in next, getgc(true) do
      if type(_o4492) == "table" then
        if not _o4490.RecoilTable and rawget(_o4492, "setWeaponRecoil") then
          _o4490.RecoilTable = _o4492
        end
        if not _o4490.KickTable and rawget(_o4492, "weaponKick") then
          _o4490.KickTable = _o4492
        end
        if not _o4490.SpreadTable and rawget(_o4492, "getTrueSpread") then
          _o4490.SpreadTable = _o4492
        end
      elseif type(_o4492) == "function" then
        if not _o4490.CalculateRecoilOffset or not _o4490.Flash or not _o4490.CreateVoxelSmoke then
          local _o4493, _o4494 = pcall(debug.getinfo, _o4492)
          if _o4493 and _o4494 then
            if _o4494.name == "calculateRecoilOffset" then
              _o4490.CalculateRecoilOffset = _o4492
            elseif _o4494.name == "Flash" then
              _o4490.Flash = _o4492
            elseif _o4494.name == "CreateVoxel" and not _o4490.CreateVoxelSmoke then
              local _o4495, _o4496 = pcall(debug.getupvalue, _o4492, 1)
              if _o4495 and tostring(_o4496) == "Smoke" then
                _o4490.CreateVoxelSmoke = _o4492
              end
            end
          end
        end
      end
    end
    _o4479.HookTargets = _o4490
    return _o4490
  end
  function _o4479.ResolveFireRateObjects()
    if _o4479.FireRateObjects then
      return _o4479.FireRateObjects
    end
    local _o4497 = {}
    for _o4498, _o4499 in next, getgc(true) do
      if type(_o4499) == "table" and rawget(_o4499, "FireRate") ~= nil then
        table.insert(_o4497, _o4499)
      end
    end
    _o4479.FireRateObjects = _o4497
    return _o4497
  end
  function _o4479.CaptureFireRates(_o4500)
    local _o4501 = {}
    for _o4502, _o4503 in ipairs(_o4500) do
      _o4501[_o4503] = rawget(_o4503, "FireRate")
    end
    return _o4501
  end
  function _o4479.SetFireRate(_o4504, _o4505)
    pcall(function()
      setreadonly(_o4504, false)
      rawset(_o4504, "FireRate", _o4505)
      setreadonly(_o4504, true)
    end)
  end
  function _o4479.ResolveDepthOfField()
    if _o4479.DepthOfField and _o4479.DepthOfField.Parent then
      return _o4479.DepthOfField
    end
    _o4479.DepthOfField = Services.Lighting:FindFirstChild("DepthOfField")
    return _o4479.DepthOfField
  end
  function _o4479.ResolveSniperScopeGui()
    if _o4479.SniperScopeGui and _o4479.SniperScopeGui.Parent then
      return _o4479.SniperScopeGui
    end
    local _o4506 = Utility:GetPlayer()
    local _o4507 = _o4506 and _o4506:FindFirstChild("PlayerGui")
    local _o4508 = _o4507 and _o4507:FindFirstChild("MainGui")
    local _o4509 = _o4508 and _o4508:FindFirstChild("Gameplay")
    local _o4510 = _o4509 and _o4509:FindFirstChild("Middle")
    local _o4511 = _o4510 and _o4510:FindFirstChild("SniperScope")
    _o4479.SniperScopeGui = _o4511
    return _o4511
  end
  function _o4479.SuppressScopeBlur()
    local _o4512 = _o4479.ResolveDepthOfField()
    if _o4512 then
      _o4512.Enabled = false
    end
    local _o4513 = _o4479.ResolveSniperScopeGui()
    if _o4513 then
      local _o4514, _o4515 = _o4513:FindFirstChild("Sharp"), _o4513:FindFirstChild("Blur")
      if _o4514 then
        _o4514.ImageTransparency = 0
      end
      if _o4515 then
        _o4515.ImageTransparency = 1
      end
    end
  end
  function _o4479.ResolveApplyMapMinPenetration()
    if _o4479.ApplyMapMinPenetrationFn then
      return _o4479.ApplyMapMinPenetrationFn
    end
    for _o4516, _o4517 in next, getgc() do
      if type(_o4517) == "function" then
        local _o4518, _o4519 = pcall(debug.getinfo, _o4517)
        if _o4518 and _o4519 and _o4519.name == "applyMapMinPenetration" then
          _o4479.ApplyMapMinPenetrationFn = _o4517
          return _o4517
        end
      end
    end
    return nil
  end
  function _o4479.ResolveZoomSpring()
    if _o4479.ZoomSpring then
      return _o4479.ZoomSpring
    end
    for _o4520, _o4521 in next, getgc() do
      if type(_o4521) == "function" then
        local _o4522, _o4523 = pcall(debug.getinfo, _o4521)
        if _o4522 and _o4523 and _o4523.name == "StepZoom" then
          local _o4524, _o4525 = pcall(debug.getupvalues, _o4521)
          if _o4524 then
            for _o4526, _o4527 in pairs(_o4525) do
              if type(_o4527) == "table" and rawget(_o4527, "SetZoomParameters") and rawget(_o4527, "Update") then
                _o4479.ZoomSpring = _o4527
                return _o4527
              end
            end
          end
        end
      end
    end
    return nil
  end
  function _o4479.ResolveZoomSpringState()
    if _o4479.ZoomSpringState then
      return _o4479.ZoomSpringState
    end
    local _o4528 = _o4479.ResolveZoomSpring()
    if not _o4528 then
      return nil
    end
    local _o4529, _o4530 = pcall(debug.getupvalues, _o4528.Update)
    if not _o4529 then
      return nil
    end
    for _o4531, _o4532 in pairs(_o4530) do
      if type(_o4532) == "table" and rawget(_o4532, "goal") ~= nil and rawget(_o4532, "freq") ~= nil then
        _o4479.ZoomSpringState = _o4532
        return _o4532
      end
    end
    return nil
  end
  _o4479.HitboxSafeDelay = 5
  local _o4533 = Vector3.new(2, 2, 2)
  function _o4479.ApplyHitboxExpansion(_o4534, _o4535, _o4536, _o4537)
    local _o4538 = Vector3.new(_o4534, _o4534, _o4534)
    for _o4539, _o4540 in ipairs(_o4440.GetAllLiveCharacterModels()) do
      local _o4541 = false
      repeat
        local _o4542 = _o4540:FindFirstChild("HumanoidRootPart")
        if not _o4542 then
          _o4541 = true
          break
        end
        if _o4537 and _o4440.IsTeammate(_o4540) then
          if _o4542.Size ~= _o4533 then
            _o4542.Size = _o4533
            _o4542.Transparency = 1
            _o4542.Material = Enum.Material.Plastic
          end
          _o4541 = true
          break
        end
        _o4542.Size = _o4538
        _o4542.Transparency = _o4535
        _o4542.Material = Enum.Material.ForceField
        _o4542.Color = _o4536
        _o4541 = true
      until true
      if not _o4541 then
        break
      end
    end
  end
  function _o4479.RayBoxDistance(_o4543, _o4544, _o4545, _o4546)
    local _o4547, _o4548, _o4549, _o4550, _o4551 = _o4545:PointToObjectSpace(_o4543), _o4545:VectorToObjectSpace(_o4544), _o4546 / 2, -math.huge, math.huge
    for _o4552, _o4553 in ipairs({"X", "Y", "Z"}) do
      local _o4554, _o4555, _o4556 = _o4547[_o4553], _o4548[_o4553], _o4549[_o4553]
      if math.abs(_o4555) < 1e-008 then
        if _o4554 < -_o4556 or _o4554 > _o4556 then
          return nil
        end
      else
        local _o4557, _o4558 = (-_o4556 - _o4554) / _o4555, (_o4556 - _o4554) / _o4555
        _o4550 = math.max(_o4550, math.min(_o4557, _o4558))
        _o4551 = math.min(_o4551, math.max(_o4557, _o4558))
        if _o4550 > _o4551 then
          return nil
        end
      end
    end
    if _o4551 < 0 then
      return nil
    end
    return math.max(_o4550, 0)
  end
  function _o4479.FindExpandedHitboxTarget(_o4559, _o4560, _o4561, _o4562, _o4563)
    local _o4564, _o4565, _o4566 = _o4560.Unit, _o4561
    for _o4567, _o4568 in ipairs(_o4440.GetAllLiveCharacterModels()) do
      if _o4440.IsCharacterAlive(_o4568) and not (_o4563 and _o4440.IsTeammate(_o4568)) then
        local _o4569 = _o4568:FindFirstChild("HumanoidRootPart")
        local _o4570 = _o4569 and _o4479.RayBoxDistance(_o4559, _o4564, _o4569.CFrame, _o4569.Size)
        if _o4570 and _o4570 < _o4565 then
          _o4566 = _o4568:FindFirstChild(_o4562) or _o4568:FindFirstChild("UpperTorso")
          _o4565 = _o4570
        end
      end
    end
    return _o4566
  end
  function _o4479.RestoreHitboxExpansion()
    for _o4571, _o4572 in ipairs(_o4440.GetAllLiveCharacterModels()) do
      local _o4573 = _o4572:FindFirstChild("HumanoidRootPart")
      if _o4573 and _o4573.Size ~= _o4533 then
        _o4573.Size = _o4533
        _o4573.Transparency = 1
        _o4573.Material = Enum.Material.Plastic
      end
    end
  end
  function _o4479.ResolveGunClass()
    if _o4479.GunClass then
      return _o4479.GunClass
    end
    for _o4574, _o4575 in next, getgc(true) do
      if type(_o4575) == "table" and rawget(_o4575, "shoot") and typeof(_o4575.shoot) == "function" and rawget(_o4575, "getSpread") then
        _o4479.GunClass = _o4575
        return _o4575
      end
    end
    return nil
  end
  function _o4479.GetCurrentWeaponInstance()
    local _o4576 = _o4440.CosmeticsUnlock.ResolveModule({"Controllers", "InventoryController"})
    local _o4577, _o4578 = pcall(function()
      return _o4576.peekCurrentEquippedForMovement()
    end)
    if _o4577 and type(_o4578) == "table" and type(_o4578.Properties) == "table" and not _o4578.IsDestroyed then
      return _o4578
    end
    return nil
  end
  function _o4479.TryAutoFire()
    local _o4579 = _o4479.GetCurrentWeaponInstance()
    if not _o4579 or type(_o4579.shoot) ~= "function" then
      return false
    end
    local _o4580, _o4581 = _o4579.IsShooting == true, _o4579.Rounds
    if type(_o4581) == "number" and _o4581 <= 0 then
      return false
    end
    if not _o4479.CleanShoot then
      _o4479.CleanShoot = loadstring("local Instance = ... Instance:shoot()")
      setfenv(_o4479.CleanShoot, {})
    end
    task.spawn(_o4479.CleanShoot, _o4579)
    return not _o4580 and _o4579.IsShooting == true or type(_o4581) == "number" and type(_o4579.Rounds) == "number" and _o4579.Rounds < _o4581
  end
  function _o4479.ResolveShootPacket()
    local _o4582 = _o4440.CosmeticsUnlock.ResolveRemotes()
    return _o4582 and _o4582.Inventory and _o4582.Inventory.ShootWeapon
  end
  function _o4479.RedirectBullets(_o4583, _o4584)
    if type(_o4583) ~= "table" or type(_o4583.Bullets) ~= "table" then
      return
    end
    for _o4585, _o4586 in ipairs(_o4583.Bullets) do
      if _o4586.Origin then
        _o4586.Direction = (_o4584 - _o4586.Origin).Unit
      end
    end
  end
  function _o4479.IsEnemyUnderMouse()
    local _o4587 = Utility:GetMouse()
    local _o4588 = _o4587 and _o4587.Target
    local _o4589 = _o4588 and _o4588:FindFirstAncestorOfClass("Model")
    return _o4589 ~= nil and _o4440.IsCharacterModel(_o4589) and not _o4440.IsTeammate(_o4589) and _o4440.IsCharacterAlive(_o4589)
  end
  _o4479.HitPartGroups = {Head = "Head", HumanoidRootPart = "Torso", UpperTorso = "Torso", LowerTorso = "Torso", LeftUpperArm = "Arms", LeftLowerArm = "Arms", LeftHand = "Arms", RightUpperArm = "Arms", RightLowerArm = "Arms", RightHand = "Arms", LeftUpperLeg = "Legs", LeftLowerLeg = "Legs", LeftFoot = "Legs", RightUpperLeg = "Legs", RightLowerLeg = "Legs", RightFoot = "Legs"}
  function _o4479.IsPartVisible(_o4590, _o4591)
    local _o4592, _o4593 = Utility:GetCharacterTimeout(), Services.Workspace.CurrentCamera
    local _o4594 = {_o4593}
    if _o4592 then
      table.insert(_o4594, _o4592)
    end
    local _o4595 = _o4440.ResolveCharacterModel(Utility:GetPlayer())
    if _o4595 then
      table.insert(_o4594, _o4595)
    end
    local _o4596 = Services.Workspace:FindFirstChild("Debris")
    if _o4596 then
      table.insert(_o4594, _o4596)
    end
    local _o4597 = RaycastParams.new()
    _o4597.FilterType = Enum.RaycastFilterType.Exclude
    _o4597.FilterDescendantsInstances = _o4594
    _o4597.IgnoreWater = true
    local _o4598 = _o4479.ResolveShotOrigin(_o4593)
    local _o4599 = Services.Workspace:Raycast(_o4598, _o4591.Position - _o4598, _o4597)
    return not _o4599 or _o4599.Instance:IsDescendantOf(_o4590)
  end
  function _o4479.IsPartOnScreen(_o4600)
    local _o4601, _o4602 = Services.Workspace.CurrentCamera:WorldToViewportPoint(_o4600.Position)
    return _o4602
  end
  function _o4479.ResolveVisiblePart(_o4603, _o4604, _o4605, _o4606)
    local _o4607 = _o4603:FindFirstChild(_o4604) or _o4603:FindFirstChild("HumanoidRootPart")
    local _o4608 = {_o4607}
    for _o4609, _o4610 in ipairs(_o4603:GetChildren()) do
      if _o4610 ~= _o4607 and _o4610:IsA("BasePart") and _o4479.HitPartGroups[_o4610.Name] then
        table.insert(_o4608, _o4610)
      end
    end
    for _o4611, _o4612 in ipairs(_o4608) do
      if (not _o4605 or _o4479.IsPartOnScreen(_o4612)) and (not _o4606 or _o4479.IsPartVisible(_o4603, _o4612)) then
        return _o4612
      end
    end
    return nil
  end
  function _o4479.ResolveRageHitPart(_o4613, _o4614)
    if _o4614.TeamCheck and _o4440.IsTeammate(_o4613) then
      return nil
    end
    if not _o4440.IsCharacterAlive(_o4613) then
      return nil
    end
    return _o4479.ResolveVisiblePart(_o4613, _o4614.HitPart, _o4614.VisibleCheck, _o4614.WallCheck)
  end
  function _o4479.FindRageTarget(_o4615)
    local _o4616 = Utility:GetCharacterTimeout()
    local _o4617 = _o4616 and _o4616:FindFirstChild("Head")
    if not _o4617 then
      return nil
    end
    if _o4615.PreferredCharacter and _o4615.PreferredCharacter.Parent then
      local _o4618 = _o4479.ResolveRageHitPart(_o4615.PreferredCharacter, _o4615)
      if _o4618 then
        return _o4618
      end
    end
    local _o4619, _o4620 = math.huge
    for _o4621, _o4622 in ipairs(_o4440.GetAllLiveCharacterModels()) do
      local _o4623 = _o4479.ResolveRageHitPart(_o4622, _o4615)
      if _o4623 then
        local _o4624 = (_o4617.Position - _o4623.Position).Magnitude
        if _o4624 < _o4619 then
          _o4619 = _o4624
          _o4620 = _o4623
        end
      end
    end
    return _o4620
  end
  function _o4479.FindSilentTarget(_o4625)
    local _o4626 = Services.Workspace.CurrentCamera
    local _o4627, _o4628, _o4629 = _o4626.ViewportSize / 2, math.huge
    for _o4630, _o4631 in ipairs(_o4440.GetAllLiveCharacterModels()) do
      local _o4632 = false
      repeat
        if _o4625.TeamCheck and _o4440.IsTeammate(_o4631) then
          _o4632 = true
          break
        end
        if not _o4440.IsCharacterAlive(_o4631) then
          _o4632 = true
          break
        end
        local _o4633 = _o4479.ResolveVisiblePart(_o4631, _o4625.HitPart, true, not _o4625.Wallbang)
        if not _o4633 then
          _o4632 = true
          break
        end
        local _o4634 = _o4626:WorldToViewportPoint(_o4633.Position)
        local _o4635 = (Vector2.new(_o4634.X, _o4634.Y) - _o4627).Magnitude
        if _o4625.UseFOV and _o4635 > _o4625.FOVRadius then
          _o4632 = true
          break
        end
        if _o4635 < _o4628 then
          _o4628 = _o4635
          _o4629 = _o4633
        end
        _o4632 = true
      until true
      if not _o4632 then
        break
      end
    end
    return _o4629
  end
  function _o4479.ResolvePerformRaycast()
    local _o4636 = _o4479.ResolveHookTargets().SpreadTable
    return _o4636 and rawget(_o4636, "_performRaycast")
  end
  function _o4479.IsCalledFrom(_o4637, _o4638)
    for _o4639 = 2, _o4638 do
      local _o4640 = debug.info(_o4639, "f")
      if not _o4640 then
        return false
      end
      if _o4640 == _o4637 then
        return true
      end
    end
    return false
  end
  function _o4479.ResolveShotOrigin(_o4641)
    local _o4642 = _o4440.ResolveCharacterModel(Utility:GetPlayer())
    local _o4643 = _o4642 and _o4642:FindFirstChild("CameraPart")
    if _o4643 and (_o4643.Position - _o4641.CFrame.Position).Magnitude > 1.5 then
      return _o4643.Position
    end
    return _o4641.CFrame.Position
  end
  function _o4479.IsBulletRayCall(_o4644, _o4645, _o4646)
    return _o4645 == "ViewportPointToRay" and _o4646 ~= nil and _o4644 == Services.Workspace.CurrentCamera and _o4479.IsCalledFrom(_o4646, 10)
  end
  function _o4479.ResolveAimedRay(_o4647, _o4648, _o4649, _o4650)
    if not _o4650 or not _o4479.IsBulletRayCall(_o4647, _o4648, _o4649) then
      return false
    end
    local _o4651 = _o4479.ResolveShotOrigin(_o4647)
    return true, Ray.new(_o4651, (_o4650 - _o4651).Unit)
  end
  function _o4479.ResolveCrosshairRay(_o4652, _o4653, _o4654)
    if not _o4479.IsBulletRayCall(_o4652, _o4653, _o4654) then
      return false
    end
    local _o4655, _o4656 = _o4479.ResolveShotOrigin(_o4652), _o4652.CFrame
    if _o4655 == _o4656.Position then
      return false
    end
    local _o4657, _o4658 = {_o4652}, _o4440.ResolveCharacterModel(Utility:GetPlayer())
    if _o4658 then
      table.insert(_o4657, _o4658)
    end
    local _o4659 = RaycastParams.new()
    _o4659.FilterType = Enum.RaycastFilterType.Exclude
    _o4659.FilterDescendantsInstances = _o4657
    local _o4660 = _o4656.LookVector * 2000
    local _o4661 = Services.Workspace:Raycast(_o4656.Position, _o4660, _o4659)
    local _o4662 = _o4661 and _o4661.Position or _o4656.Position + _o4660
    return true, Ray.new(_o4655, (_o4662 - _o4655).Unit)
  end
  function _o4479.GetEquippedWeaponProperties()
    local _o4663 = _o4479.GetCurrentWeaponInstance()
    return _o4663 and _o4663.Properties
  end
  function _o4479.GetHitPartDamage(_o4664)
    local _o4665 = _o4479.GetEquippedWeaponProperties()
    local _o4666 = _o4665 and _o4665.DamagePerPart
    if not _o4666 then
      return nil
    end
    local _o4667 = _o4479.HitPartGroups[_o4664] or "Torso"
    return _o4666[_o4667]
  end
  function _o4479.ComputeHitsToKill(_o4668, _o4669)
    local _o4670 = _o4479.GetHitPartDamage(_o4669)
    if not _o4670 or _o4670 <= 0 then
      return 1
    end
    local _o4671 = _o4440.GetCharacterHealth(_o4668)
    return math.max(1, math.ceil(_o4671 / _o4670))
  end
  _o4440.Movement = {}
  local _o4672 = _o4440.Movement
  function _o4672.ResolveCharacterClass()
    _o4672.CharacterClass = _o4672.CharacterClass or _o4440.CosmeticsUnlock.ResolveModule({"Classes", "Character"})
    return _o4672.CharacterClass
  end
  function _o4672.ResolveMovementConfig()
    local _o4673 = _o4440.CosmeticsUnlock.ResolveModule({"MovementV2", "Simulation", "RuntimeSettings"})
    if not _o4673 then
      return nil
    end
    local _o4674, _o4675 = pcall(_o4673.getMovementConfig)
    return _o4674 and _o4675 or nil
  end
  function _o4672.UsesJumpBuffer()
    local _o4676 = _o4672.ResolveMovementConfig()
    return _o4676 ~= nil and (_o4676.BunnyHopInputBufferTicks or 0) > 0
  end
  function _o4672.ResolveBunnyHopJump(_o4677, _o4678, _o4679)
    if _o4677 then
      return true
    end
    if _o4678 then
      return not _o4679
    end
    return false
  end
  function _o4672.MoveVectorToWorld(_o4680, _o4681)
    local _o4682, _o4683, _o4684 = math.sin(_o4681), math.cos(_o4681), -_o4680.Y
    local _o4685 = Vector2.new(_o4683 * _o4680.X - _o4682 * _o4684, -_o4682 * _o4680.X - _o4683 * _o4684)
    return _o4685.Magnitude > 0 and _o4685.Unit or _o4685
  end
  function _o4672.WorldToMoveVector(_o4686, _o4687)
    local _o4688, _o4689 = math.sin(_o4687), math.cos(_o4687)
    local _o4690 = -_o4688 * _o4686.X - _o4689 * _o4686.Y
    return Vector2.new(_o4689 * _o4686.X - _o4688 * _o4686.Y, -_o4690)
  end
  function _o4672.RotateCommandMove(_o4691, _o4692, _o4693)
    if _o4691.Magnitude <= 0 then
      return _o4691
    end
    return _o4672.WorldToMoveVector(_o4672.MoveVectorToWorld(_o4691, _o4692), _o4693)
  end
  function _o4672.ResolveAirLimits(_o4694, _o4695, _o4696, _o4697)
    if _o4694.BunnyHopAirAccelerate > 0 and _o4694.BunnyHopAirSpeedCap > _o4694.PositionSnapEpsilon then
      local _o4698 = math.min(_o4695, _o4694.BunnyHopAirSpeedCap)
      return _o4698, _o4694.BunnyHopAirAccelerate * _o4698 * _o4696
    end
    return math.min(_o4695, _o4694.AirSpeedCap), _o4694.AirAccelerate * _o4695 * _o4696 * _o4697
  end
  function _o4672.ResolveStrafeWish(_o4699, _o4700, _o4701, _o4702)
    local _o4703 = _o4699.Magnitude
    if _o4703 < 0.10000000000000001 then
      return _o4700
    end
    local _o4704, _o4705 = _o4699 / _o4703, math.acos(math.clamp(math.max(_o4701 - _o4702, 0) / _o4703, 0, 1))
    local _o4706 = math.atan2(_o4704.X * _o4700.Y - _o4704.Y * _o4700.X, _o4704:Dot(_o4700))
    local _o4707 = math.clamp(math.abs(_o4706), _o4705, math.pi / 2) * (_o4706 < 0 and -1 or 1)
    local _o4708, _o4709 = math.sin(_o4707), math.cos(_o4707)
    return Vector2.new(_o4704.X * _o4709 - _o4704.Y * _o4708, _o4704.X * _o4708 + _o4704.Y * _o4709)
  end
  function _o4672.ResolveStrafeMove(_o4710, _o4711, _o4712, _o4713, _o4714)
    local _o4715, _o4716, _o4717 = _o4672.MoveVectorToWorld(_o4710.Magnitude > 0.01 and _o4710 or Vector2.new(0, -1), _o4711), Vector2.new(_o4712.Velocity.X, _o4712.Velocity.Z), _o4712.BaseMoveSpeed > 0 and math.min(_o4712.BaseMoveSpeed, _o4713.MaxBaseMoveSpeed or math.huge) or _o4713.MaxSpeed
    local _o4718, _o4719 = _o4672.ResolveAirLimits(_o4713, _o4717, _o4714, _o4712.VelocityModifier or 1)
    return _o4672.WorldToMoveVector(_o4672.ResolveStrafeWish(_o4716, _o4715, _o4718, _o4719), _o4711)
  end
  function _o4672.ResolveFastStopMove(_o4720, _o4721, _o4722, _o4723)
    local _o4724, _o4725 = Vector2.new(_o4721.Velocity.X, _o4721.Velocity.Z), _o4721.BaseMoveSpeed > 0 and math.min(_o4721.BaseMoveSpeed, _o4722.MaxBaseMoveSpeed or math.huge) or _o4722.MaxSpeed
    local _o4726, _o4727 = _o4672.ResolveAirLimits(_o4722, _o4725, _o4723, _o4721.VelocityModifier or 1)
    if _o4724.Magnitude <= _o4727 then
      return Vector2.zero
    end
    return _o4672.WorldToMoveVector(-_o4724.Unit, _o4720)
  end
  _o4440.CosmeticsUnlock = {}
  local _o4728, _o4729 = _o4440.CosmeticsUnlock, {["T Knife"] = "Terrorists", ["CT Knife"] = "Counter-Terrorists"}
  function _o4728.ResolveModule(_o4730)
    local _o4731 = Services.ReplicatedStorage
    for _o4732, _o4733 in ipairs(_o4730) do
      _o4731 = _o4731 and _o4731:FindFirstChild(_o4733)
    end
    if not _o4731 then
      return nil
    end
    local _o4734, _o4735 = pcall(require, _o4731)
    if not _o4734 then
      return nil
    end
    return _o4735
  end
  function _o4728.ResolveSkinsLibrary()
    _o4728.SkinsLibrary = _o4728.SkinsLibrary or _o4728.ResolveModule({"Database", "Components", "Libraries", "Skins"})
    return _o4728.SkinsLibrary
  end
  function _o4728.ResolveDataController()
    _o4728.DataController = _o4728.DataController or _o4728.ResolveModule({"Controllers", "DataController"})
    return _o4728.DataController
  end
  function _o4728.ResolveRemotes()
    _o4728.Remotes = _o4728.Remotes or _o4728.ResolveModule({"Database", "Security", "Remotes"})
    return _o4728.Remotes
  end
  function _o4728.ResolveLoadoutInterface()
    _o4728.LoadoutInterface = _o4728.LoadoutInterface or _o4728.ResolveModule({"Interface", "Screens", "Menu", "Loadout"})
    return _o4728.LoadoutInterface
  end
  function _o4728.ResolveMenuSceneController()
    _o4728.MenuSceneController = _o4728.MenuSceneController or _o4728.ResolveModule({"Controllers", "MenuSceneController"})
    return _o4728.MenuSceneController
  end
  function _o4728.GetWeaponClass(_o4736)
    _o4728.WeaponClasses = _o4728.WeaponClasses or {}
    local _o4737 = _o4728.WeaponClasses[_o4736]
    if _o4737 ~= nil then
      return _o4737 or nil
    end
    local _o4738 = Services.ReplicatedStorage:FindFirstChild("Database")
    _o4738 = _o4738 and _o4738:FindFirstChild("Custom")
    _o4738 = _o4738 and _o4738:FindFirstChild("Weapons")
    local _o4739, _o4740 = _o4738 and _o4738:FindFirstChild(_o4736), false
    if _o4739 then
      local _o4741, _o4742 = pcall(require, _o4739)
      if _o4741 and type(_o4742) == "table" and _o4742.Class then
        _o4740 = _o4742.Class
      end
    end
    _o4728.WeaponClasses[_o4736] = _o4740
    return _o4740 or nil
  end
  function _o4728.BuildCatalogueItems()
    if _o4728.CatalogueItems then
      return _o4728.CatalogueItems
    end
    local _o4743, _o4744 = _o4728.ResolveSkinsLibrary(), Services.ReplicatedStorage:FindFirstChild("Database")
    _o4744 = _o4744 and _o4744:FindFirstChild("Custom")
    _o4744 = _o4744 and _o4744:FindFirstChild("Weapons")
    if not _o4743 or not _o4744 then
      return {}
    end
    local _o4745 = {}
    for _o4746, _o4747 in ipairs(_o4744:GetChildren()) do
      local _o4748, _o4749 = pcall(_o4743.GetAllSkinsForWeapon, _o4747.Name)
      if _o4748 and type(_o4749) == "table" then
        for _o4750, _o4751 in ipairs(_o4749) do
          if _o4751.isEnabled ~= false and type(_o4751.skin) == "string" and _o4751.skin ~= "" then
            table.insert(_o4745, {Serial = 0, Injected = true, Skin = _o4751.skin, Float = _o4751.floatRange and _o4751.floatRange.min or 0, StatTrack = false, IsTradeable = false, NameTag = false, Charm = false, _id = _o4751.name .. "_" .. _o4751.skin, Type = _o4751.type, Name = _o4751.name, Stickers = {}, MetaData = {LastTradeAt = 0, CreatedAt = 0, OriginalOwner = 0, Owner = 0, Origin = "Stock", TradeHistory = {}}})
          end
        end
      end
    end
    _o4728.CatalogueItems = _o4745
    return _o4745
  end
  function _o4728.IsCatalogueIdentifier(_o4752)
    if not _o4728.CatalogueIdentifiers then
      local _o4753 = {}
      for _o4754, _o4755 in ipairs(_o4728.BuildCatalogueItems()) do
        _o4753[_o4755._id] = true
      end
      _o4728.CatalogueIdentifiers = _o4753
    end
    return _o4728.CatalogueIdentifiers[_o4752] == true
  end
  function _o4728.ResolveSaveFilePath()
    return Utility:GamePreferencePath("UnlockAll.json")
  end
  function _o4728.ResolveLegacySaveFilePath()
    return Utility:DataPath("UnlockAll", Utility:GetPlayer().UserId .. ".json")
  end
  function _o4728.ReadSavedOverrides()
    local _o4756 = {}
    pcall(function()
      local _o4757 = _o4728.ResolveSaveFilePath()
      if not isfile(_o4757) then
        _o4757 = _o4728.ResolveLegacySaveFilePath()
      end
      if isfile(_o4757) then
        local _o4758 = Services.HttpService:JSONDecode(readfile(_o4757))
        if type(_o4758) == "table" then
          _o4756 = _o4758
        end
      end
    end)
    return _o4756
  end
  function _o4728.WriteSavedOverrides(_o4759)
    pcall(function()
      local _o4760, _o4761 = _o4728.ResolveSaveFilePath(), ""
      for _o4762 in _o4760:match("^(.*)/[^/]+$"):gmatch("[^/]+") do
        _o4761 = _o4761 == "" and _o4762 or _o4761 .. "/" .. _o4762
        if not isfolder(_o4761) then
          makefolder(_o4761)
        end
      end
      writefile(_o4760, Services.HttpService:JSONEncode(_o4759 or {}))
    end)
  end
  function _o4728.IsValidSavedOverride(_o4763)
    if type(_o4763) ~= "table" or type(_o4763.Payload) ~= "table" then
      return false
    end
    local _o4764 = _o4763.Payload
    if type(_o4764.Team) ~= "string" or not _o4728.IsCatalogueIdentifier(_o4764.Identifier) then
      return false
    end
    if _o4763.Kind == "Special" then
      return type(_o4764.Path) == "string"
    end
    return _o4763.Kind == "Loadout" and type(_o4764.Type) == "string" and type(_o4764.Slot) == "number"
  end
  function _o4728.GetInventory()
    local _o4765 = _o4728.ResolveDataController()
    if not _o4765 then
      return nil
    end
    local _o4766, _o4767 = pcall(_o4765.Get, Utility:GetPlayer(), "Inventory")
    return _o4766 and _o4767 or nil
  end
  function _o4728.GetLoadout()
    local _o4768 = _o4728.ResolveDataController()
    if not _o4768 then
      return nil
    end
    local _o4769, _o4770 = pcall(_o4768.Get, Utility:GetPlayer(), "Loadout")
    return _o4769 and _o4770 or nil
  end
  function _o4728.InjectInventory(_o4771)
    local _o4772 = _o4728.ResolveDataController()
    if not _o4772 or not _o4771 then
      return false
    end
    return (pcall(_o4772.ApplyInventoryDelta, Utility:GetPlayer(), _o4771))
  end
  function _o4728.CollectInventoryIdentifiers()
    local _o4773, _o4774 = {}, _o4728.GetInventory()
    if _o4774 then
      for _o4775, _o4776 in ipairs(_o4774) do
        if _o4776 and _o4776._id and not _o4776.Injected then
          _o4773[_o4776._id] = true
        end
      end
    end
    return _o4773
  end
  function _o4728.FindInventoryItem(_o4777)
    if type(_o4777) ~= "string" or _o4777 == "" then
      return nil
    end
    local _o4778 = _o4728.GetInventory()
    if not _o4778 then
      return nil
    end
    local _o4779 = _o4728.ItemCache
    if not _o4779 or _o4779.Source ~= _o4778 or _o4779.Count ~= #_o4778 then
      _o4779 = {Source = _o4778, Count = #_o4778, Map = {}}
      for _o4780, _o4781 in ipairs(_o4778) do
        if _o4781 and _o4781._id then
          _o4779.Map[_o4781._id] = _o4781
        end
      end
      _o4728.ItemCache = _o4779
    end
    return _o4779.Map[_o4777]
  end
  function _o4728.ResolveLocalTeam()
    local _o4782 = Utility:GetPlayer()
    local _o4783 = _o4782 and _o4782:GetAttribute("Team")
    if _o4783 == "Terrorists" or _o4783 == "Counter-Terrorists" then
      return _o4783
    end
    return nil
  end
  function _o4728.ResolveEquippedMelee(_o4784)
    local _o4785 = _o4728.GetLoadout()
    local _o4786 = _o4785 and _o4785[_o4784]
    local _o4787 = _o4786 and _o4786.Equipped
    return _o4728.FindInventoryItem(_o4787 and _o4787["Equipped Melee"])
  end
  function _o4728.ResolveEquippedGloves(_o4788)
    local _o4789 = _o4728.GetLoadout()
    local _o4790 = _o4789 and _o4789[_o4788 or _o4728.ResolveLocalTeam()]
    local _o4791 = _o4790 and _o4790.Equipped
    return _o4728.FindInventoryItem(_o4791 and _o4791["Equipped Gloves"])
  end
  function _o4728.ResolveEquippedWeapon(_o4792, _o4793)
    local _o4794 = _o4728.GetLoadout()
    local _o4795 = _o4794 and _o4794[_o4793]
    local _o4796 = _o4795 and _o4795.Loadout
    if type(_o4796) ~= "table" then
      return nil
    end
    for _o4797, _o4798 in pairs(_o4796) do
      if type(_o4798) == "table" and type(_o4798.Options) == "table" then
        for _o4799, _o4800 in ipairs(_o4798.Options) do
          local _o4801 = _o4728.FindInventoryItem(_o4800)
          if _o4801 and _o4801.Name == _o4792 then
            return _o4801
          end
        end
      end
    end
    return nil
  end
  function _o4728.ResolveDisplayItem(_o4802)
    if type(_o4802) ~= "string" or _o4802 == "" then
      return nil
    end
    if _o4728.GetWeaponClass(_o4802) == "Melee" then
      return _o4728.ResolveEquippedMelee(_o4729[_o4802] or _o4728.ResolveLocalTeam())
    end
    local _o4803 = _o4728.ResolveLocalTeam()
    if _o4803 then
      return _o4728.ResolveEquippedWeapon(_o4802, _o4803)
    end
    return _o4728.ResolveEquippedWeapon(_o4802, "Counter-Terrorists") or _o4728.ResolveEquippedWeapon(_o4802, "Terrorists")
  end
  function _o4728.ResolveViewmodelClass()
    _o4728.ViewmodelClass = _o4728.ViewmodelClass or _o4728.ResolveModule({"Classes", "WeaponComponent", "Classes", "Viewmodel"})
    return _o4728.ViewmodelClass
  end
  function _o4728.ResolveCharacterAnimatorClass()
    _o4728.CharacterAnimatorClass = _o4728.CharacterAnimatorClass or _o4728.ResolveModule({"Classes", "WeaponComponent", "Classes", "CharacterAnimator"})
    return _o4728.CharacterAnimatorClass
  end
  function _o4728.ResolveCreateWeaponModel()
    _o4728.CreateWeaponModel = _o4728.CreateWeaponModel or _o4728.ResolveModule({"Controllers", "Observers", "Players", "Components", "CreateWeaponModel"})
    return _o4728.CreateWeaponModel
  end
  function _o4728.IsLocalPlayer(_o4804)
    return _o4804 ~= nil and _o4804 == Utility:GetPlayer()
  end
  function _o4728.ResolveReplacementItem(_o4805, _o4806, _o4807)
    if type(_o4805) ~= "string" or not _o4807[_o4805 .. "_" .. tostring(_o4806)] then
      return nil
    end
    local _o4808 = _o4728.ResolveDisplayItem(_o4805)
    if not _o4808 or _o4808.Name == _o4805 and _o4808.Skin == _o4806 then
      return nil
    end
    return _o4808
  end
  function _o4728.ReplaceEquippedData(_o4809, _o4810)
    if type(_o4809) ~= "table" then
      return _o4809
    end
    local _o4811 = _o4728.ResolveReplacementItem(_o4809.Name, _o4809.Skin, _o4810)
    if not _o4811 then
      return _o4809
    end
    local _o4812 = table.clone(_o4809)
    _o4812.Name = _o4811.Name
    _o4812.Skin = _o4811.Skin
    _o4812.Float = _o4811.Float
    _o4812.StatTrack = _o4811.StatTrack
    _o4812.NameTag = _o4811.NameTag
    _o4812.Stickers = _o4811.Stickers
    return _o4812
  end
  function _o4728.ReplaceSlotData(_o4813, _o4814)
    if type(_o4813) ~= "table" then
      return _o4813
    end
    local _o4815 = table.clone(_o4813)
    for _o4816, _o4817 in pairs(_o4813) do
      if type(_o4817) == "table" then
        local _o4818 = _o4728.ResolveReplacementItem(_o4817.Weapon, _o4817.Skin, _o4814)
        if _o4818 then
          local _o4819 = table.clone(_o4817)
          _o4819.Weapon = _o4818.Name
          _o4819.Skin = _o4818.Skin
          _o4819.Float = _o4818.Float
          _o4819.StatTrack = _o4818.StatTrack
          _o4819.NameTag = _o4818.NameTag
          _o4819.Stickers = _o4818.Stickers
          _o4815[_o4816] = _o4819
        end
      end
    end
    return _o4815
  end
  function _o4728.IsSharedWeaponCall()
    for _o4820 = 2, 10 do
      local _o4821, _o4822 = pcall(debug.info, _o4820, "s")
      if not _o4821 then
        return false
      end
      if type(_o4822) == "string" and string.find(_o4822, "CreateWeaponModel", 1, true) then
        return true
      end
    end
    return false
  end
  function _o4728.ApplySpecialEquip(_o4823)
    if type(_o4823) ~= "table" then
      return false
    end
    local _o4824 = _o4728.GetLoadout()
    local _o4825 = _o4824 and _o4824[_o4823.Team]
    if not _o4825 or type(_o4825.Equipped) ~= "table" or type(_o4823.Path) ~= "string" then
      return false
    end
    _o4825.Equipped[_o4823.Path] = _o4823.Identifier
    return true
  end
  function _o4728.ApplyLoadoutEquip(_o4826)
    if type(_o4826) ~= "table" or type(_o4826.Slot) ~= "number" then
      return false
    end
    local _o4827 = _o4728.GetLoadout()
    local _o4828 = _o4827 and _o4827[_o4826.Team]
    local _o4829 = _o4828 and _o4828.Loadout
    local _o4830 = type(_o4829) == "table" and _o4829[_o4826.Type]
    if type(_o4830) ~= "table" or type(_o4830.Options) ~= "table" then
      return false
    end
    _o4830.Options[_o4826.Slot + 1] = _o4826.Identifier
    return true
  end
  function _o4728.CreateDataListener(_o4831, _o4832)
    local _o4833 = _o4728.ResolveDataController()
    if not _o4833 then
      return nil
    end
    local _o4834, _o4835 = pcall(_o4833.CreateListener, Utility:GetPlayer(), _o4831, _o4832)
    return _o4834 and _o4835 or nil
  end
  function _o4728.RemoveDataListener(_o4836, _o4837)
    local _o4838 = _o4728.ResolveDataController()
    if not _o4838 or not _o4837 then
      return
    end
    pcall(_o4838.RemoveListener, Utility:GetPlayer(), _o4836, _o4837)
  end
  function _o4728.RefreshLoadoutInterface()
    local _o4839 = _o4728.ResolveLoadoutInterface()
    if not _o4839 then
      return
    end
    pcall(_o4839.UpdateInventoryContainer)
    local _o4840 = _o4728.GetLoadout()
    if _o4840 then
      pcall(_o4839.UpdateLoadoutContainer, _o4840)
      pcall(_o4839.UpdateSidebarFrames, _o4840, "Counter-Terrorists")
      pcall(_o4839.UpdateSidebarFrames, _o4840, "Terrorists")
    end
  end
  function _o4728.CollectLocalWeaponComponents()
    local _o4841, _o4842 = Utility:GetPlayer(), {}
    for _o4843, _o4844 in next, getgc(true) do
      if type(_o4844) == "table" and rawget(_o4844, "Player") == _o4841 and rawget(_o4844, "Slot") ~= nil and type(rawget(_o4844, "Viewmodel")) == "table" and rawget(_o4844, "CharacterAnimator") ~= nil then
        table.insert(_o4842, _o4844)
      end
    end
    return _o4842
  end
  function _o4728.ReskinViewmodel(_o4845, _o4846)
    local _o4847, _o4848 = _o4845.Viewmodel, _o4845.Character or Utility:GetPlayer().Character
    if type(_o4847) ~= "table" or _o4847.IsDestroyed or _o4847.Inspecting or not _o4848 then
      return
    end
    local _o4849 = _o4728.ResolveReplacementItem(_o4845.Name, _o4845.Skin, _o4846)
    local _o4850, _o4851 = _o4849 and _o4849.Skin or _o4845.Skin, _o4849 and _o4849.Name or _o4845.Name
    if _o4847.Skin == _o4850 and _o4847.CameraModelWeapon == _o4851 then
      return
    end
    _o4845.ViewmodelCameraWeapon = _o4851 ~= _o4845.Name and _o4851 or nil
    _o4847.Skin = _o4850
    _o4847.CameraModelWeapon = _o4851
    _o4847.Float = _o4849 and _o4849.Float or _o4845.Float
    if pcall(_o4847.construct, _o4847, _o4848, _o4845) and _o4847.IsEquipped then
      pcall(_o4847.equip, _o4847, true)
    end
  end
  function _o4728.RefreshLocalViewmodels(_o4852)
    for _o4853, _o4854 in ipairs(_o4728.CollectLocalWeaponComponents()) do
      _o4728.ReskinViewmodel(_o4854, _o4852)
    end
  end
  function _o4728.RefreshMenuCharacter()
    local _o4855 = _o4728.ResolveMenuSceneController()
    if not _o4855 then
      return
    end
    local _o4856, _o4857 = pcall(_o4855.IsActive)
    if not _o4856 or not _o4857 then
      return
    end
    pcall(_o4855.HideMenuScene)
    task.wait(0.10000000000000001)
    pcall(_o4855.ShowMenuScene)
  end
  _o4728.ApplyByKind = {Special = _o4728.ApplySpecialEquip, Loadout = _o4728.ApplyLoadoutEquip}
  function _o4728.ResolveOverrideKey(_o4858)
    return tostring(_o4858.Team) .. "/" .. tostring(_o4858.Path or _o4858.Type) .. "/" .. tostring(_o4858.Slot)
  end
  function _o4728.SaveOverrides(_o4859)
    local _o4860 = {}
    for _o4861, _o4862 in pairs(_o4859) do
      _o4860[_o4861] = {Kind = _o4862.Kind, Payload = _o4862.Payload}
    end
    _o4728.WriteSavedOverrides(_o4860)
  end
  function _o4728.LoadSavedOverrides(_o4863, _o4864)
    local _o4865 = false
    for _o4866, _o4867 in pairs(_o4728.ReadSavedOverrides()) do
      if _o4728.IsValidSavedOverride(_o4867) and not _o4864[_o4867.Payload.Identifier] then
        local _o4868 = {Team = _o4867.Payload.Team, Path = _o4867.Payload.Path, Type = _o4867.Payload.Type, Slot = _o4867.Payload.Slot, Identifier = _o4867.Payload.Identifier}
        _o4728.ApplyByKind[_o4867.Kind](_o4868)
        _o4863[_o4728.ResolveOverrideKey(_o4868)] = {Kind = _o4867.Kind, Payload = _o4868}
        _o4865 = true
      end
    end
    _o4728.SaveOverrides(_o4863)
    return _o4865
  end
  function _o4728.InterceptEquip(_o4869, _o4870, _o4871, _o4872, _o4873)
    if type(_o4869) ~= "table" then
      return
    end
    local _o4874 = _o4873[_o4869.Identifier] == true
    _o4728.ApplyByKind[_o4870](_o4869)
    _o4872[_o4728.ResolveOverrideKey(_o4869)] = not _o4874 and {Kind = _o4870, Payload = _o4869} or nil
    if _o4874 then
      return _o4871(_o4869)
    end
  end
  function _o4728.PickRandomItem(_o4875, _o4876, _o4877)
    local _o4878 = {}
    for _o4879, _o4880 in ipairs(_o4875[_o4876] or {}) do
      if _o4880._id ~= _o4877 and _o4880.Skin ~= "Stock" then
        table.insert(_o4878, _o4880)
      end
    end
    return _o4878[1] and _o4878[math.random(#_o4878)] or nil
  end
  function _o4728.CollectRandomSkinPayloads()
    local _o4881, _o4882, _o4883 = _o4728.GetLoadout(), _o4728.GetInventory(), {}
    if not _o4881 or not _o4882 then
      return _o4883
    end
    local _o4884, _o4885 = {}, {}
    for _o4886, _o4887 in ipairs(_o4882) do
      if _o4887 and _o4887._id and _o4887.Name then
        _o4884[_o4887.Name] = _o4884[_o4887.Name] or {}
        _o4885[tostring(_o4887.Type)] = _o4885[tostring(_o4887.Type)] or {}
        table.insert(_o4884[_o4887.Name], _o4887)
        table.insert(_o4885[tostring(_o4887.Type)], _o4887)
      end
    end
    for _o4888, _o4889 in ipairs({"Counter-Terrorists", "Terrorists"}) do
      local _o4890 = _o4881[_o4889]
      if type(_o4890) == "table" and type(_o4890.Loadout) == "table" then
        for _o4891, _o4892 in pairs(_o4890.Loadout) do
          for _o4893, _o4894 in ipairs(type(_o4892) == "table" and _o4892.Options or {}) do
            local _o4895 = _o4728.FindInventoryItem(_o4894)
            local _o4896 = _o4895 and _o4728.PickRandomItem(_o4884, _o4895.Name, _o4894)
            if _o4896 then
              table.insert(_o4883, {Kind = "Loadout", Payload = {Team = _o4889, Type = _o4891, Slot = _o4893 - 1, Identifier = _o4896._id}})
            end
          end
        end
      end
      if type(_o4890) == "table" and type(_o4890.Equipped) == "table" then
        for _o4897, _o4898 in pairs({["Equipped Melee"] = "Melee", ["Equipped Gloves"] = "Glove"}) do
          local _o4899 = _o4728.PickRandomItem(_o4885, _o4898, _o4890.Equipped[_o4897])
          if _o4899 then
            table.insert(_o4883, {Kind = "Special", Payload = {Team = _o4889, Path = _o4897, Identifier = _o4899._id}})
          end
        end
      end
    end
    return _o4883
  end
  _o4440.Hitmarkers = {}
  local _o4900 = _o4440.Hitmarkers
  function _o4900.ResolveHitPackets()
    local _o4901 = _o4728.ResolveRemotes()
    if not _o4901 then
      return nil, nil, nil
    end
    return _o4901.Inventory and _o4901.Inventory.ShootWeapon, _o4901.Melee and _o4901.Melee.MeleeAttack, _o4901.Character and _o4901.Character.CharacterDamaged
  end
  function _o4900.ResolveVictimCharacter(_o4902)
    local _o4903 = _o4440.ResolveParticipantFromKey(_o4902)
    if not _o4903 or _o4903 == Utility:GetPlayer() then
      return nil
    end
    return _o4440.ResolveCharacterModel(_o4903)
  end
  function _o4900.ResolveCharacterFromPart(_o4904)
    local _o4905 = typeof(_o4904) == "Instance" and _o4904.Parent or nil
    while _o4905 and _o4905 ~= Services.Workspace do
      if _o4440.IsCharacterModel(_o4905) then
        if _o4440.ResolvePlayerFromCharacter(_o4905) == Utility:GetPlayer() then
          return nil
        end
        return _o4905
      end
      _o4905 = _o4905.Parent
    end
    return nil
  end
  function _o4900.CastCharacterHits(_o4906)
    if typeof(_o4906.Origin) ~= "Vector3" or typeof(_o4906.Direction) ~= "Vector3" or _o4906.Direction.Magnitude <= 0 then
      return nil
    end
    local _o4907 = RaycastParams.new()
    _o4907.FilterType = Enum.RaycastFilterType.Include
    _o4907.FilterDescendantsInstances = _o4440.GetAllLiveCharacterModels()
    local _o4908 = Services.Workspace:Raycast(_o4906.Origin, _o4906.Direction.Unit * _o4440.Tracers.GetWeaponRange(), _o4907)
    return _o4908 and {{Instance = _o4908.Instance, Position = _o4908.Position}} or nil
  end
  function _o4900.CollectShotVictims(_o4909)
    local _o4910 = {}
    if type(_o4909) ~= "table" or type(_o4909.Bullets) ~= "table" then
      return _o4910
    end
    for _o4911, _o4912 in ipairs(_o4909.Bullets) do
      local _o4913 = type(_o4912) == "table" and (_o4912.Hits or _o4900.CastCharacterHits(_o4912))
      if type(_o4913) == "table" then
        for _o4914, _o4915 in ipairs(_o4913) do
          local _o4916 = type(_o4915) == "table" and _o4900.ResolveCharacterFromPart(_o4915.Instance)
          if _o4916 then
            local _o4917, _o4918 = _o4910[_o4916], _o4915.Instance.Name == "Head"
            if not _o4917 then
              _o4910[_o4916] = {Headshot = _o4918, Position = _o4915.Position}
            elseif _o4918 and not _o4917.Headshot then
              _o4917.Headshot = true
              _o4917.Position = _o4915.Position
            end
          end
        end
      end
    end
    return _o4910
  end
  function _o4900.CollectMeleeVictims(_o4919)
    local _o4920, _o4921 = {}, type(_o4919) == "table" and _o4900.ResolveCharacterFromPart(_o4919.Instance)
    if _o4921 then
      _o4920[_o4921] = {Headshot = _o4919.Instance.Name == "Head", Position = _o4919.Position}
    end
    return _o4920
  end
  function _o4900.AddClaims(_o4922, _o4923, _o4924)
    for _o4925, _o4926 in pairs(_o4923) do
      _o4922[_o4925] = _o4922[_o4925] or {}
      table.insert(_o4922[_o4925], {Time = _o4924, Headshot = _o4926.Headshot, Position = _o4926.Position})
    end
  end
  function _o4900.PruneClaims(_o4927, _o4928, _o4929)
    for _o4930, _o4931 in pairs(_o4927) do
      while _o4931[1] and _o4928 - _o4931[1].Time > _o4929 do
        table.remove(_o4931, 1)
      end
      if not _o4931[1] then
        _o4927[_o4930] = nil
      end
    end
  end
  function _o4900.Display(_o4932, _o4933, _o4934, _o4935, _o4936)
    if _o4935 then
      ScreenLibrary.HitMarker.Create(_o4935).Show()
    end
    if _o4934 and _o4936 then
      ScreenLibrary.DamageText.ShowWorld({Text = math.round(_o4932), Font = _o4900.ResolveFont(_o4936.FontName), TextSize = _o4936.TextSize, Color = _o4933 and _o4936.HeadshotColor or _o4936.Color, Duration = _o4936.Duration, Position = _o4934 + Vector3.new((math.random() - 0.5) * 0.59999999999999998, 0.40000000000000002, (math.random() - 0.5) * 0.59999999999999998)})
    end
  end
  function _o4900.GetHealthValue(_o4937)
    local _o4938 = _o4937 and _o4937:GetAttribute("Health")
    return type(_o4938) == "number" and _o4938 or nil
  end
  function _o4900.ResolveFont(_o4939)
    local _o4940, _o4941 = pcall(function()
      return Enum.Font[_o4939]
    end)
    return _o4940 and _o4941 or Enum.Font.Code
  end
  _o4440.Viewmodel = {}
  local _o4942, _o4943 = _o4440.Viewmodel, {HumanoidRootPart = true, ViewmodelLight = true}
  _o4942.Materials = {"ForceField", "Neon", "SmoothPlastic", "Glass", "Plastic", "Metal", "Foil", "DiamondPlate", "Ice", "Marble"}
  function _o4942.ResolveViewmodels()
    local _o4944, _o4945 = {}, Services.Workspace.CurrentCamera
    if not _o4945 then
      return _o4944
    end
    for _o4946, _o4947 in ipairs(_o4945:GetChildren()) do
      if _o4947:IsA("Model") and _o4947:FindFirstChild("AnimationController") and _o4947:FindFirstChild("Weapon") then
        table.insert(_o4944, _o4947)
      end
    end
    return _o4944
  end
  function _o4942.CollectParts(_o4948, _o4949)
    local _o4950, _o4951 = {}, _o4948:FindFirstChild("Weapon")
    for _o4952, _o4953 in ipairs(_o4948:GetDescendants()) do
      if _o4953:IsA("BasePart") and not _o4943[_o4953.Name] then
        local _o4954 = _o4951 ~= nil and _o4953:IsDescendantOf(_o4951)
        if _o4954 == _o4949 then
          table.insert(_o4950, _o4953)
        end
      end
    end
    return _o4950
  end
  function _o4942.ResolveMaterial(_o4955)
    local _o4956, _o4957 = pcall(function()
      return Enum.Material[_o4955]
    end)
    return _o4956 and _o4957 or Enum.Material.SmoothPlastic
  end
  function _o4942.ApplyChams(_o4958, _o4959, _o4960, _o4961)
    local _o4962 = _o4961[_o4958]
    if not _o4962 then
      _o4962 = {Color = _o4958.Color, Material = _o4958.Material, TextureID = _o4958:IsA("MeshPart") and _o4958.TextureID or nil, Appearances = {}}
      for _o4963, _o4964 in ipairs(_o4958:GetChildren()) do
        if _o4964:IsA("SurfaceAppearance") then
          table.insert(_o4962.Appearances, _o4964)
          _o4964.Parent = nil
        end
      end
      _o4961[_o4958] = _o4962
    end
    if _o4962.TextureID and _o4962.TextureID ~= "" and _o4958.TextureID ~= "" then
      _o4958.TextureID = ""
    end
    if _o4958.Color ~= _o4959 then
      _o4958.Color = _o4959
    end
    if _o4958.Material ~= _o4960 then
      _o4958.Material = _o4960
    end
  end
  function _o4942.RestoreChams(_o4965)
    for _o4966, _o4967 in pairs(_o4965) do
      if _o4966.Parent then
        pcall(function()
          _o4966.Color = _o4967.Color
          _o4966.Material = _o4967.Material
          if _o4967.TextureID then
            _o4966.TextureID = _o4967.TextureID
          end
          for _o4968, _o4969 in ipairs(_o4967.Appearances) do
            _o4969.Parent = _o4966
          end
        end)
      end
      _o4965[_o4966] = nil
    end
  end
  function _o4942.PruneChams(_o4970)
    for _o4971 in pairs(_o4970) do
      if not _o4971.Parent then
        _o4970[_o4971] = nil
      end
    end
  end
  _o4440.Camera = {}
  local _o4972 = _o4440.Camera
  function _o4972.ResolveCameraController()
    if _o4972.CameraController then
      return _o4972.CameraController
    end
    local _o4973 = Services.ReplicatedStorage:FindFirstChild("Controllers")
    local _o4974 = _o4973 and _o4973:FindFirstChild("CameraController")
    if not _o4974 then
      return nil
    end
    local _o4975, _o4976 = pcall(require, _o4974)
    if not _o4975 then
      return nil
    end
    _o4972.CameraController = _o4976
    return _o4976
  end
  function _o4972.GetBaseCFrame()
    local _o4977 = _o4972.ResolveCameraController()
    local _o4978, _o4979 = pcall(debug.getupvalue, _o4977 and _o4977.setBaseCameraCFrame, 1)
    if _o4978 and typeof(_o4979) == "CFrame" then
      return _o4979
    end
    return Services.Workspace.CurrentCamera.CFrame
  end
  function _o4972.SetBaseCFrame(_o4980)
    local _o4981 = _o4972.ResolveCameraController()
    if _o4981 and _o4981.setBaseCameraCFrame then
      _o4981.setBaseCameraCFrame(_o4980)
    end
    Services.Workspace.CurrentCamera.CFrame = _o4980
  end
  function _o4972.GetDefaultFieldOfView()
    if _o4972.DefaultFieldOfView then
      return _o4972.DefaultFieldOfView
    end
    local _o4982 = Services.ReplicatedStorage:FindFirstChild("Database")
    local _o4983 = _o4982 and _o4982:FindFirstChild("Custom")
    local _o4984 = _o4983 and _o4983:FindFirstChild("Constants")
    if _o4984 then
      local _o4985, _o4986 = pcall(require, _o4984)
      if _o4985 and type(_o4986) == "table" and tonumber(_o4986.DEFAULT_CAMERA_FOV) then
        _o4972.DefaultFieldOfView = _o4986.DEFAULT_CAMERA_FOV
        return _o4972.DefaultFieldOfView
      end
    end
    _o4972.DefaultFieldOfView = 70
    return _o4972.DefaultFieldOfView
  end
  function _o4972.GetTargetFieldOfView()
    local _o4987 = _o4972.ResolveCameraController()
    if not _o4987 or not _o4987.getTargetFOV then
      return nil
    end
    local _o4988, _o4989 = pcall(_o4987.getTargetFOV)
    if not _o4988 then
      return nil
    end
    return tonumber(_o4989)
  end
  function _o4972.IsScoped()
    local _o4990 = _o4972.GetTargetFieldOfView()
    if not _o4990 then
      return false
    end
    return _o4990 < _o4972.GetDefaultFieldOfView()
  end
  _o4440.Tracers = {}
  local _o4991, _o4992 = _o4440.Tracers, 2000
  function _o4991.GetWeaponRange()
    local _o4993 = _o4479.GetEquippedWeaponProperties()
    local _o4994 = _o4993 and tonumber(_o4993.Range)
    if not _o4994 or _o4994 <= 0 then
      return _o4992
    end
    return _o4994
  end
  function _o4991.ResolveEndPoint(_o4995)
    local _o4996 = _o4995.Hits
    if _o4996 then
      for _o4997 = #_o4996, 1, -1 do
        local _o4998 = _o4996[_o4997]
        if _o4998 and _o4998.Position then
          return _o4998.Position
        end
      end
    end
    local _o4999 = _o4995.Direction
    if _o4999.Magnitude <= 0 then
      return _o4995.Origin
    end
    local _o5000 = RaycastParams.new()
    _o5000.FilterType = Enum.RaycastFilterType.Exclude
    _o5000.FilterDescendantsInstances = {Services.Workspace.CurrentCamera, Utility:GetCharacter(), Services.Workspace:FindFirstChild("Debris")}
    local _o5001 = _o4999.Unit * _o4991.GetWeaponRange()
    local _o5002 = Services.Workspace:Raycast(_o4995.Origin, _o5001, _o5000)
    return _o5002 and _o5002.Position or _o4995.Origin + _o5001
  end
  _o4440.SpectateTracker = {}
  local _o5003 = _o4440.SpectateTracker
  function _o5003.ResolvePackets()
    local _o5004 = _o4728.ResolveRemotes()
    local _o5005 = _o5004 and _o5004.Spectate
    if not _o5005 then
      return nil, nil, nil
    end
    return _o5005.SpectatePlayer, _o5005.UpdateCameraCFrame, _o5005.StopSpectating
  end
  function _o5003.ResolveParticipants()
    _o5003.Participants = _o5003.Participants or _o4728.ResolveModule({"Components", "Common", "Participants"})
    return _o5003.Participants
  end
  function _o5003.GetTargets(_o5006, _o5007)
    local _o5008 = _o5003.ResolveParticipants()
    if not _o5008 then
      return {}
    end
    local _o5009 = Utility:GetPlayer()
    local _o5010, _o5011 = _o4440.GetPlayerTeam(_o5009), {}
    for _o5012, _o5013 in ipairs(_o5008.GetAll()) do
      local _o5014, _o5015 = _o5008.IsBot(_o5013), _o5010 ~= nil and _o5013:GetAttribute("Team") == _o5010
      if _o5013 ~= _o5009 and (_o5006 or not _o5014) and (_o5007 or not _o5015) and _o5008.IsAlive(_o5013) then
        table.insert(_o5011, _o5013)
      end
    end
    return _o5011
  end
  function _o5003.GetTargetKey(_o5016)
    local _o5017 = _o5003.ResolveParticipants()
    return _o5017 and _o5017.Key(_o5016)
  end
  function _o5003.GetSpectateName(_o5018)
    local _o5019 = _o5003.ResolveParticipants()
    if not _o5019 then
      return nil
    end
    if _o5019.IsBot(_o5018) then
      return tostring(_o5019.Key(_o5018))
    end
    return _o5018.Name
  end
  function _o5003.GetDisplayName(_o5020)
    local _o5021 = _o5003.ResolveParticipants()
    return _o5021 and _o5021.Name(_o5020) or _o5020.Name
  end
  _o4440.HiddenEnemies = {}
  local _o5022 = _o4440.HiddenEnemies
  function _o5022.ResolveSoundPacket()
    local _o5023 = _o4728.ResolveRemotes()
    return _o5023 and _o5023.Sound and _o5023.Sound.ReplicateSound
  end
  function _o5022.IsEnemyGunshot(_o5024, _o5025)
    if type(_o5024) ~= "table" or _o5024.Name ~= "Shoot" or typeof(_o5024.Position) ~= "Vector3" then
      return false
    end
    local _o5026 = Utility:GetHumanoidRootPart()
    if _o5026 and (_o5026.Position - _o5024.Position).Magnitude <= _o5025 then
      return false
    end
    for _o5027, _o5028 in ipairs(_o4440.GetAllLiveCharacterModels()) do
      local _o5029 = _o5028:FindFirstChild("HumanoidRootPart")
      if _o5029 and (_o5029.Position - _o5024.Position).Magnitude <= _o5025 then
        return false
      end
    end
    return true
  end
  function _o5022.FindNearbyPing(_o5030, _o5031, _o5032)
    for _o5033, _o5034 in next, _o5030 do
      if (_o5034.Position - _o5031).Magnitude <= _o5032 then
        return _o5033, _o5034
      end
    end
    return nil
  end
  function _o5022.GetCulledEnemies()
    local _o5035, _o5036 = Services.ReplicatedStorage:FindFirstChild("_PVS_CulledCharacters"), {}
    if not _o5035 then
      return _o5036
    end
    for _o5037, _o5038 in ipairs(_o5035:GetChildren()) do
      local _o5039 = _o4440.IsCharacterModel(_o5038) and _o4440.ResolvePlayerFromCharacter(_o5038)
      if _o5039 and _o5039 ~= Utility:GetPlayer() and _o5039:GetAttribute("Dead") ~= true and not _o4440.IsTeammate(_o5039) then
        table.insert(_o5036, _o5038)
      end
    end
    return _o5036
  end
  function _o5022.BuildMarker(_o5040, _o5041)
    local _o5042 = Instance.new("Part")
    _o5042.Name = "HiddenEnemyMarker"
    _o5042.Anchored = true
    _o5042.CanCollide = false
    _o5042.CanTouch = false
    _o5042.CanQuery = false
    _o5042.CastShadow = false
    _o5042.Transparency = 1
    _o5042.Size = Vector3.new(0.5, 0.5, 0.5)
    _o5042.Parent = _o5040
    local _o5043 = Instance.new("BillboardGui")
    _o5043.Name = "Tag"
    _o5043.AlwaysOnTop = true
    _o5043.Size = UDim2.fromOffset(160, 36)
    _o5043.StudsOffset = Vector3.new(0, 1, 0)
    _o5043.Adornee = _o5042
    _o5043.Parent = _o5042
    local _o5044 = Instance.new("TextLabel")
    _o5044.BackgroundTransparency = 1
    _o5044.Size = UDim2.fromScale(1, 1)
    _o5044.Font = Enum.Font.GothamBold
    _o5044.TextSize = 14
    _o5044.TextColor3 = _o5041
    _o5044.TextStrokeTransparency = 0.40000000000000002
    _o5044.Parent = _o5043
    return _o5042, _o5044
  end
  function _o5022.UpdateMarker(_o5045, _o5046, _o5047, _o5048, _o5049, _o5050, _o5051)
    local _o5052 = Services.Workspace.CurrentCamera
    local _o5053 = _o5052 and (_o5052.CFrame.Position - _o5047).Magnitude or 0
    _o5045.Position = _o5047
    _o5046.Text = string.format("%s\n%d studs | %.1fs", _o5048, math.floor(_o5053), _o5049)
    _o5046.TextColor3 = _o5050
    _o5046.TextTransparency = _o5051
    _o5046.TextStrokeTransparency = 0.40000000000000002 + 0.59999999999999998 * _o5051
  end
  return _o4440
end
_o4025["Games/BloxStrike/Loader.lua"] = function(...)
  return function(_o5054)
    local _o5055 = {MainTabGroup = _o5054:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o5054:TabGroup({Name = "Player"}), ThirdTabGroup = _o5054:TabGroup({Name = "Utilities"}), FourthTabGroup = _o5054:TabGroup({Name = "Settings"}), FifthTabGroup = _o5054:TabGroup({Name = "Settings"})}
    local _o5056 = {Combat = _o5055.MainTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Rage = _o5055.MainTabGroup:Tab({Name = "Rage", Image = "rbxassetid://10723376114"}), Misc = _o5055.MainTabGroup:Tab({Name = "Misc", Image = "rbxassetid://10723345749"}), Player = _o5055.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Universal = _o5055.SecondaryTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o5055.SecondaryTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), Visuals = _o5055.ThirdTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Teleport = _o5055.ThirdTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Server = _o5055.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o5055.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o5055.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o5055.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o5057 = {["Universal Aimbot"] = _o5056.Combat:Section({Side = "Left", DisplayTitle = "Aimbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o5056.Combat:Section({Side = "Left", DisplayTitle = "Flickbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Aim Assist"] = _o5056.Combat:Section({Side = "Right", DisplayTitle = "Aim Assist", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Universal Triggerbot"] = _o5056.Combat:Section({Side = "Right", DisplayTitle = "Triggerbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Weapon Mods"] = _o5056.Rage:Section({Side = "Left"}), ["Hitbox Expander"] = _o5056.Rage:Section({Side = "Left"}), ["Silent Aim"] = _o5056.Rage:Section({Side = "Right"}), ["Ragebot"] = _o5056.Rage:Section({Side = "Right"}), ["Unlock All"] = _o5056.Misc:Section({Side = "Left"}), ["Screen Visuals"] = _o5056.Misc:Section({Side = "Left"}), ["Hitmarkers"] = _o5056.Misc:Section({Side = "Right"}), ["Bullet Tracers"] = _o5056.Misc:Section({Side = "Right"}), ["Third Person"] = _o5056.Misc:Section({Side = "Right"}), ["Client Movement"] = _o5056.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o5056.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o5056.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Player Flinging"] = _o5056.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o5056.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o5056.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o5056.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o5056.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o5056.Preferences:Section({Side = "Left"}), ["Bullet Tracer Preferences"] = _o5056.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o5056.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o5056.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o5056.Preferences:Section({Side = "Right"}), ["Core Visuals"] = _o5056.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o5056.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o5056.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Hidden Enemies"] = _o5056.Visuals:Section({Side = "Left"}), ["Camera Modifications"] = _o5056.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Teleports"] = _o5056.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o5056.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Session"] = _o5056.Server:Section({Side = "Left"}), ["Server Information"] = _o5056.Server:Section({Side = "Left"}), ["Player Information"] = _o5056.Server:Section({Side = "Left"}), ["Staff Watch"] = _o5056.Server:Section({Side = "Right"}), ["Server Logs"] = _o5056.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o5056.Server:Section({Side = "Right"}), ["Developer Mode"] = _o5056.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o5056.Debug:Section({Side = "Right"}), ["Log Reports"] = _o5056.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o5056.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o5056.Settings:Section({Side = "Right"})}
    return {TabGroups = _o5055, AvailableTabs = _o5056, Sections = _o5057}
  end
end
_o4025["Games/BloxStrike/Pre.lua"] = function(...)
  getgenv().BloxStrikeLibrary = require("Games/BloxStrike/Library/BloxStrikeLibrary.lua")
end
if type(_o4023) == "function" then
  _o4023(_o4025, _o4024, _o4026, _o4027)
end
return true
