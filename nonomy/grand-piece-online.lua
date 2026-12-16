local _o4019 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o4020 = {}
local _o4021 = {}
local _o4022 = {["Games/Grand Piece Online/Features/Auto Fishing.lua"] = "Auto Fishing", ["Games/Grand Piece Online/Features/Auto Progress.lua"] = "Auto Progress", ["Games/Grand Piece Online/Features/Auto Stat.lua"] = "Auto Stat", ["Games/Grand Piece Online/Features/Automate Levels.lua"] = "Automate Levels", ["Games/Grand Piece Online/Features/Baal Farm.lua"] = "Baal Farm", ["Games/Grand Piece Online/Features/Battle Royale.lua"] = "Battle Royale", ["Games/Grand Piece Online/Features/Candy Shop.lua"] = "Candy Shop", ["Games/Grand Piece Online/Features/Character Enhancements.lua"] = "Character Enhancements", ["Games/Grand Piece Online/Features/Devil Fruits.lua"] = "Devil Fruits", ["Games/Grand Piece Online/Features/Dungeon Farm.lua"] = "Dungeon Farm", ["Games/Grand Piece Online/Features/Haki Enhancements.lua"] = "Haki Enhancements", ["Games/Grand Piece Online/Features/Halloween Candy.lua"] = "Halloween Candy", ["Games/Grand Piece Online/Features/Identity Masking.lua"] = "Identity Masking", ["Games/Grand Piece Online/Features/Island Teleports.lua"] = "Island Teleports", ["Games/Grand Piece Online/Features/NPC Teleports.lua"] = "NPC Teleports", ["Games/Grand Piece Online/Features/Perception Options.lua"] = "Perception Options", ["Games/Grand Piece Online/Features/Sea One.lua"] = "Sea One", ["Games/Grand Piece Online/Features/Teleport Strikes.lua"] = "Teleport Strikes", ["Games/Grand Piece Online/Features/Traveling Merchant.lua"] = "Traveling Merchant", ["Games/Grand Piece Online/Features/Water Cheats.lua"] = "Water Cheats", ["Games/Grand Piece Online/Features/Webhooks.lua"] = "Webhooks"}
local _o4023 = {["Games/Grand Piece Online/Features/Auto Fishing.lua"] = {}, ["Games/Grand Piece Online/Features/Auto Progress.lua"] = {}, ["Games/Grand Piece Online/Features/Auto Stat.lua"] = {}, ["Games/Grand Piece Online/Features/Automate Levels.lua"] = {}, ["Games/Grand Piece Online/Features/Baal Farm.lua"] = {"firetouchinterest"}, ["Games/Grand Piece Online/Features/Battle Royale.lua"] = {}, ["Games/Grand Piece Online/Features/Candy Shop.lua"] = {}, ["Games/Grand Piece Online/Features/Character Enhancements.lua"] = {}, ["Games/Grand Piece Online/Features/Devil Fruits.lua"] = {}, ["Games/Grand Piece Online/Features/Dungeon Farm.lua"] = {}, ["Games/Grand Piece Online/Features/Haki Enhancements.lua"] = {}, ["Games/Grand Piece Online/Features/Halloween Candy.lua"] = {}, ["Games/Grand Piece Online/Features/Identity Masking.lua"] = {}, ["Games/Grand Piece Online/Features/Island Teleports.lua"] = {}, ["Games/Grand Piece Online/Features/NPC Teleports.lua"] = {}, ["Games/Grand Piece Online/Features/Perception Options.lua"] = {}, ["Games/Grand Piece Online/Features/Sea One.lua"] = {}, ["Games/Grand Piece Online/Features/Teleport Strikes.lua"] = {}, ["Games/Grand Piece Online/Features/Traveling Merchant.lua"] = {}, ["Games/Grand Piece Online/Features/Water Cheats.lua"] = {}, ["Games/Grand Piece Online/Features/Webhooks.lua"] = {}}
_o4021["Games/Grand Piece Online/Addons/AutoFarmAddon.lua"] = function(...)
  local _o4024
  local function _o4025()
    local _o4026 = Utility:GetCharacterTimeout()
    local _o4027 = _o4026 and _o4026:FindFirstChild("HumanoidRootPart")
    if not _o4027 then
      return _o4024
    end
    if not _o4024 or _o4024.Parent ~= _o4027 then
      if _o4024 then
        _o4024:Destroy()
      end
      _o4024 = GPOLibrary:CreateFloat()
    end
    return _o4024
  end
  local _o4028, _o4029, _o4030, _o4031, _o4032, _o4033, _o4034, _o4035, _o4036, _o4037, _o4038, _o4039, _o4040, _o4041, _o4042, _o4043, _o4044, _o4045, _o4046, _o4047, _o4048, _o4049, _o4050, _o4051, _o4052, _o4053, _o4054, _o4055, _o4056, _o4057, _o4058, _o4059 = 2, 60, 4, 6, 6, 3, 10, 12, 150, 120, 600, 10, 3, 0.75, 6, 30, 10, 0, 0, 60, 15, 20, 1.5, 3, 0.75, 10, 0.84999999999999998, 4, 3, 0, {}, nil
  local function _o4060(_o4061)
    if not _o4061 then
      if Maid.GPONoclip then
        Maid.GPONoclip:Disconnect()
        Maid.GPONoclip = nil
      end
      for _o4062 in pairs(_o4058) do
        if _o4062.Parent then
          _o4062.CanCollide = true
        end
      end
      _o4058 = {}
      _o4059 = nil
      return false
    end
    if Maid.GPONoclip then
      return false
    end
    local _o4063 = Utility:GetCharacter()
    if not _o4063 then
      return false
    end
    local function _o4064(_o4065)
      _o4058 = {}
      _o4059 = _o4065
      for _o4066, _o4067 in pairs(_o4065:GetDescendants()) do
        if _o4067:IsA("BasePart") and _o4067.CanCollide then
          _o4058[_o4067] = true
          _o4067.CanCollide = false
        end
      end
    end
    _o4064(_o4063)
    Maid.GPONoclip = Services.RunService.Stepped:Connect(function()
      local _o4068 = Utility:GetCharacterTimeout()
      if not _o4068 then
        return
      end
      if _o4068 ~= _o4059 then
        _o4064(_o4068)
        return
      end
      for _o4069 in pairs(_o4058) do
        local _o4070 = false
        repeat
          if not _o4069.Parent then
            _o4058[_o4069] = nil
            _o4070 = true
            break
          end
          _o4069.CanCollide = false
          _o4070 = true
        until true
        if not _o4070 then
          break
        end
      end
    end)
    return true
  end
  local function _o4071(_o4072, _o4073, _o4074)
    local _o4075, _o4076 = _o4072:FindFirstChild("HumanoidRootPart"), _o4072:FindFirstChildOfClass("Humanoid")
    if not _o4075 or not _o4076 or _o4076.FloorMaterial == Enum.Material.Air or _o4073 >= _o4075.Position.Y - _o4032 or tick() < _o4045 then
      return false
    end
    local _o4077 = GPOLibrary:GetDropThroughRoute(_o4072, _o4073, _o4044)
    local _o4078 = _o4077 ~= nil
    _o4077 = _o4077 or GPOLibrary:GetUncountedDropRoute(_o4072, _o4073, _o4044)
    if not _o4077 then
      return false
    end
    _o4045 = tick() + 2
    _o4074.Velocity = Vector3.zero
    if _o4078 then
      GPOLibrary:RequestDashGrant()
      local _o4079 = tick()
      repeat
        task.wait()
      until _o4072:GetAttribute("NoclipBypass") or tick() - _o4079 > 1
      if not _o4072:GetAttribute("NoclipBypass") then
        return false
      end
    end
    for _o4080, _o4081 in ipairs(_o4077) do
      _o4075.AssemblyLinearVelocity = Vector3.zero
      _o4075.CFrame = _o4075.CFrame.Rotation + _o4081
      task.wait(0.10000000000000001)
    end
    return true
  end
  local function _o4082(_o4083, _o4084, _o4085)
    local _o4086 = _o4083:FindFirstChild("HumanoidRootPart")
    if not _o4086 then
      return false
    end
    _o4085.Velocity = Vector3.zero
    GPOLibrary:RequestDashGrant()
    local _o4087 = tick()
    repeat
      task.wait()
    until _o4083:GetAttribute("NoclipBypass") or tick() - _o4087 > 1
    if not _o4083:GetAttribute("NoclipBypass") then
      return false
    end
    local _o4088 = _o4086.Position
    local _o4089 = math.ceil((_o4084 - _o4088).Magnitude / _o4044)
    for _o4090 = 1, _o4089 do
      _o4086.AssemblyLinearVelocity = Vector3.zero
      _o4086.CFrame = _o4086.CFrame.Rotation + _o4088:Lerp(_o4084, _o4090 / _o4089)
      task.wait(0.10000000000000001)
    end
    return true
  end
  local function _o4091(_o4092, _o4093, _o4094)
    local _o4095, _o4096 = _o4092:FindFirstChild("HumanoidRootPart"), GPOLibrary:GetGroundSnapCFrame(_o4092)
    if not _o4095 or not _o4096 or _o4095.Position.Y - _o4096.Y > 12 then
      return false
    end
    _o4094.Velocity = Vector3.zero
    _o4095.AssemblyLinearVelocity = Vector3.zero
    _o4095.CFrame = _o4096
    task.wait(0.20000000000000001)
    local _o4097 = GPOLibrary:GetWallPassPoint(_o4092, _o4093, _o4047)
    if not _o4097 then
      return false
    end
    return _o4082(_o4092, _o4097, _o4094)
  end
  local function _o4098(_o4099, _o4100, _o4101)
    local _o4102, _o4103 = _o4099:FindFirstChild("HumanoidRootPart"), GPOLibrary:GetGroundSnapCFrame(_o4099)
    if not _o4102 or not _o4103 or tick() < _o4046 or not GPOLibrary:GetClimbPoint(_o4099, _o4100) then
      return false
    end
    _o4046 = tick() + 2
    _o4101.Velocity = Vector3.zero
    _o4102.AssemblyLinearVelocity = Vector3.zero
    _o4102.CFrame = _o4103
    task.wait(0.20000000000000001)
    local _o4104 = GPOLibrary:GetClimbPoint(_o4099, _o4100)
    return _o4104 ~= nil and _o4082(_o4099, _o4104, _o4101)
  end
  local function _o4105(_o4106, _o4107, _o4108)
    local _o4109 = _o4106:FindFirstChild("HumanoidRootPart")
    local _o4110 = _o4109 and tick() >= _o4057 and GPOLibrary:GetBlockingHouse(_o4106, _o4107, _o4055)
    local _o4111 = _o4110 and GPOLibrary:GetRoofRoute(_o4106, _o4110, _o4107, _o4056)
    if not _o4111 then
      return false
    end
    _o4057 = tick() + 1
    _o4108.Velocity = Vector3.zero
    local _o4112 = _o4109.Position
    for _o4113, _o4114 in ipairs(_o4111) do
      _o4109.AssemblyLinearVelocity = Vector3.zero
      _o4109.CFrame = _o4109.CFrame.Rotation + _o4114
      task.wait(math.abs(_o4114.Y - _o4112.Y) > 6 and 0.40000000000000002 or 0.20000000000000001)
      _o4112 = _o4114
    end
    return true
  end
  local _o4115, _o4116, _o4117, _o4118, _o4119
  local function _o4120(_o4121, _o4122, _o4123, _o4124)
    local _o4125, _o4126, _o4127 = Utility:GetCharacter(), Utility:GetHumanoidRootPart(), Utility:GetHumanoid()
    if not _o4126 or not _o4127 or not _o4125 then
      return false
    end
    local _o4128, _o4129 = GPOLibrary:IsOnSandora(_o4121), GPOLibrary:IsOnSandora(_o4126.Position, true)
    if _o4119 ~= coroutine.running() and (_o4128 ~= _o4129 or not _o4128 and GPOLibrary:CrossesSandora(_o4126.Position, _o4121)) then
      if not _o4118(_o4121, _o4124) then
        return false
      end
      _o4126 = Utility:GetHumanoidRootPart()
      if not _o4126 then
        return false
      end
    end
    local _o4130, _o4131 = GPOLibrary:IsOnFishmanIsland(_o4121), GPOLibrary:IsInFishmanCave(_o4126.Position)
    if _o4131 or _o4130 ~= GPOLibrary:IsOnFishmanIsland(_o4126.Position) then
      local _o4132, _o4133 = _o4060(true), nil
      if _o4130 then
        _o4133 = _o4115(_o4124)
      elseif _o4131 then
        _o4133 = _o4117(_o4124)
      else
        _o4133 = _o4116(_o4124)
      end
      if _o4132 then
        _o4060(false)
      end
      if not _o4133 then
        return false
      end
      _o4126 = Utility:GetHumanoidRootPart()
      if not _o4126 then
        return false
      end
    end
    _o4122 = math.min(_o4122 or 50, _o4029)
    local _o4134, _o4135, _o4136 = not GPOLibrary:IsOnFishmanIsland(_o4126.Position) and GPOLibrary:GetSeaLevel() or nil, _o4127.HipHeight + _o4126.Size.Y / 2, RaycastParams.new()
    _o4136.FilterType = Enum.RaycastFilterType.Exclude
    _o4136.RespectCanCollide = true
    local _o4137 = {_o4125}
    for _o4138, _o4139 in ipairs(GPOLibrary:ExclusionList()) do
      table.insert(_o4137, _o4139)
    end
    _o4136.FilterDescendantsInstances = _o4137
    local _o4140 = tick()
    _o4123 = _o4123 or math.max(15, (_o4121 - _o4126.Position).Magnitude / _o4122 * 4)
    local _o4141, _o4142, _o4143, _o4144, _o4145, _o4146, _o4147, _o4148, _o4149, _o4150, _o4151 = false, nil, false, 0, 0, nil, 0, math.huge, tick(), _o4060(true), GPOLibrary:GetAirStepSkill() ~= nil
    repeat
      local _o4152 = false
      repeat
        _o4126 = Utility:GetHumanoidRootPart()
        if not _o4126 or _o4127.Health <= 0 then
          break
        end
        local _o4153 = _o4126.Position
        local _o4154 = Vector3.new(_o4121.X - _o4153.X, 0, _o4121.Z - _o4153.Z)
        local _o4155 = _o4154.Magnitude
        if _o4155 <= _o4030 and math.abs(_o4153.Y - _o4121.Y) <= _o4031 then
          _o4141 = true
          break
        end
        local _o4156 = (_o4121 - _o4153).Magnitude
        if _o4156 < _o4148 - 0.5 then
          _o4148 = _o4156
          _o4149 = tick()
        end
        if _o4156 <= _o4049 and tick() - _o4149 >= _o4050 then
          _o4124.Velocity = Vector3.new(0, 0, 0)
          _o4126.CFrame = _o4126.CFrame.Rotation + _o4121
          _o4126.AssemblyLinearVelocity = Vector3.zero
          _o4141 = true
          break
        end
        if _o4155 <= _o4035 and _o4121.Y < _o4153.Y - _o4032 and tick() - _o4149 >= _o4050 then
          _o4149 = tick()
          if _o4082(_o4125, _o4121, _o4124) then
            _o4141 = true
            break
          end
        end
        if _o4155 <= _o4035 and _o4071(_o4125, _o4121.Y, _o4124) then
          _o4152 = true
          break
        end
        local _o4157, _o4158, _o4159 = workspace:Raycast(_o4153 + Vector3.new(0, _o4032, 0), Vector3.new(0, -1000, 0), _o4136), nil, nil
        if _o4134 and (not _o4157 or _o4157.Position.Y <= _o4134 + 0.5) then
          _o4158 = _o4134 + _o4028 + _o4135
          _o4159 = _o4158
        else
          _o4158 = (_o4157 and _o4157.Position.Y or _o4153.Y - _o4135) + _o4135
          _o4159 = _o4158
          if not GPOLibrary:IsNoclipObstructed(_o4125) then
            _o4158 = _o4158 + _o4033
          end
        end
        if _o4155 <= _o4035 or _o4151 and _o4121.Y > _o4158 then
          _o4158 = _o4121.Y
        end
        if _o4134 then
          _o4158 = math.max(_o4158, _o4134 + _o4028 + _o4135)
        end
        local _o4160, _o4161, _o4162, _o4163 = _o4158 - _o4153.Y, _o4155 > _o4030 and _o4154.Unit or Vector3.new(0, 0, 0), _o4122, nil
        if not _o4142 and _o4160 > _o4032 and GPOLibrary:IsClimbBlocked(_o4125, _o4160 + _o4032) then
          if tick() >= _o4144 then
            _o4142 = GPOLibrary:FindOpenSky(_o4125, _o4160 + _o4032, _o4038)
            _o4144 = _o4142 and 0 or tick() + 1
          end
          _o4143 = false
          if not _o4142 then
            _o4158 = math.min(_o4158, _o4153.Y)
          end
        end
        if _o4142 then
          local _o4164 = (_o4142 - _o4153) * Vector3.new(1, 0, 1)
          if _o4164.Magnitude < 2 then
            _o4142 = nil
            _o4143 = true
          else
            _o4161 = _o4164.Unit
            _o4158 = math.max(_o4159, math.min(_o4158, _o4153.Y))
          end
        end
        _o4160 = _o4158 - _o4153.Y
        if not _o4142 and _o4155 > _o4030 then
          _o4163 = GPOLibrary:GetObstructionAhead(_o4125, _o4161, math.min(_o4155, _o4034))
        end
        local _o4165 = GPOLibrary:GetHoverBob(_o4125, _o4051, _o4052)
        if _o4163 and not _o4151 and _o4105(_o4125, _o4121, _o4124) then
          _o4149 = tick()
          _o4152 = true
          break
        end
        if _o4163 and not _o4151 then
          _o4158 = _o4159
          _o4165 = 0
          if not _o4125:GetAttribute("NoclipBypass") and _o4163 <= 3 then
            _o4162 = 0
            if tick() - _o4149 >= _o4050 and tick() >= _o4145 then
              _o4145 = tick() + 2
              local _o4166 = GPOLibrary:GetWallPassPoint(_o4125, _o4121, _o4048) or GPOLibrary:GetClimbPoint(_o4125, _o4121)
              if _o4166 and ((_o4166 - _o4153) * Vector3.new(1, 0, 1)).Magnitude <= _o4048 and math.abs(_o4166.Y - _o4153.Y) <= _o4048 then
                _o4124.Velocity = Vector3.zero
                _o4126.AssemblyLinearVelocity = Vector3.zero
                _o4126.CFrame = _o4126.CFrame.Rotation + _o4166
                _o4149 = tick()
                task.wait()
                _o4152 = true
                break
              end
            end
          end
          _o4160 = _o4158 - _o4153.Y
        elseif _o4163 then
          local _o4167 = _o4153 + _o4161 * _o4163
          local _o4168 = GPOLibrary:CastCounted(Vector3.new(_o4167.X, _o4153.Y + _o4036, _o4167.Z), Vector3.new(0, -_o4036, 0))
          local _o4169 = _o4168 and _o4168.Position.Y or _o4153.Y + _o4032
          if GPOLibrary:IsRoofed(_o4125, _o4169 - _o4153.Y + _o4032) then
            _o4142 = GPOLibrary:FindOpenSky(_o4125, _o4169 - _o4153.Y + _o4032, _o4037)
            if not _o4142 and tick() >= _o4145 then
              _o4145 = tick() + 2
              if _o4091(_o4125, _o4121, _o4124) then
                _o4152 = true
                break
              end
            end
            _o4161 = _o4142 and ((_o4142 - _o4153) * Vector3.new(1, 0, 1)).Unit or Vector3.new(0, 0, 0)
            _o4158 = math.max(_o4153.Y, _o4158)
          else
            _o4158 = math.max(_o4158, _o4169 + _o4135 + _o4033)
            _o4146 = _o4158
            _o4147 = tick() + 3
            if _o4158 - _o4153.Y > _o4032 then
              _o4162 = _o4163 <= 3 and 0 or _o4122 * 0.25
            end
          end
          _o4160 = _o4158 - _o4153.Y
        end
        if _o4146 and not _o4163 then
          if _o4153.Y >= _o4146 - 1 or tick() >= _o4147 then
            _o4146 = nil
          else
            _o4158 = math.max(_o4158, _o4146)
            _o4160 = _o4158 - _o4153.Y
          end
        end
        if _o4143 then
          if _o4160 > _o4032 then
            _o4162 = 0
          else
            _o4143 = false
          end
        end
        _o4160 = _o4160 + _o4165
        if _o4127.FloorMaterial ~= Enum.Material.Air then
          _o4162 = math.min(_o4162, GPOLibrary:GetGroundSpeedLimit(_o4125) * _o4054)
        end
        local _o4170 = _o4161 * _o4155
        local _o4171 = _o4170.Magnitude > 0.050000000000000003 and _o4170.Unit * math.min(_o4162, _o4170.Magnitude * 8) or Vector3.zero
        _o4124.Velocity = _o4171 + Vector3.new(0, math.clamp(_o4160 * 8, -_o4122, _o4122), 0)
        if _o4161.Magnitude > 0.10000000000000001 then
          _o4126.CFrame = CFrame.new(_o4153, _o4153 + _o4161)
        end
        task.wait()
        _o4152 = true
      until true
      if not _o4152 then
        break
      end
    until tick() - _o4140 > _o4123
    _o4124.Velocity = Vector3.new(0, 0, 0)
    if _o4150 then
      _o4060(false)
    end
    return _o4141
  end
  _o4118 = function(_o4172, _o4173)
    local _o4174 = Utility:GetHumanoidRootPart()
    if not _o4174 then
      return false
    end
    local _o4175 = GPOLibrary.SandoraRoute
    local _o4176, _o4177, _o4178 = _o4175.Ring[_o4175.Dock], {}, _o4174.Position
    local _o4179 = GPOLibrary:IsOnSandora(_o4172) and _o4176 or _o4172
    if GPOLibrary:IsOnSandora(_o4178, true) then
      _o4177 = {_o4175.Beach}
      _o4178 = _o4176
    elseif GPOLibrary:IsInSandoraBounds(_o4178) then
      _o4178 = GPOLibrary:GetSandoraOffshorePoint(_o4178)
      table.insert(_o4177, _o4178)
    end
    for _o4180, _o4181 in ipairs(GPOLibrary:GetSandoraRingPath(_o4178, _o4179)) do
      table.insert(_o4177, _o4181)
    end
    if _o4179 == _o4176 then
      table.insert(_o4177, _o4175.Beach)
    end
    _o4119 = coroutine.running()
    for _o4182, _o4183 in ipairs(_o4177) do
      local _o4184, _o4185 = pcall(_o4120, _o4183, 50, nil, _o4173)
      if not _o4184 or not _o4185 then
        _o4119 = nil
        return false
      end
    end
    _o4119 = nil
    return true
  end
  local function _o4186(_o4187, _o4188, _o4189, _o4190, _o4191)
    for _o4192 = 1, _o4042 do
      local _o4193 = Utility:GetHumanoidRootPart()
      if not _o4193 then
        return false
      end
      local _o4194 = GPOLibrary:PlanHopRoute(Vector3.new(_o4193.Position.X, _o4188.Y, _o4193.Position.Z), _o4188, _o4039, _o4040, 30000, true, _o4190, _o4191)
      if not _o4194 then
        Utility:Notify("Automate Levels", "Couldn't find a way through the Fishman Cave maze.", 5)
        return false
      end
      local _o4195 = false
      for _o4196, _o4197 in ipairs(_o4194) do
        _o4193 = Utility:GetHumanoidRootPart()
        if not _o4193 then
          return false
        end
        _o4187.Velocity = Vector3.zero
        _o4193.AssemblyLinearVelocity = Vector3.zero
        _o4193.CFrame = _o4193.CFrame.Rotation + _o4197
        task.wait(_o4041)
        if _o4189 and _o4189(_o4193.Position) then
          return true
        end
        if (_o4193.Position - _o4197).Magnitude > 6 then
          _o4195 = true
          break
        end
      end
      if not _o4195 then
        return true
      end
      Utility:Notify("Automate Levels", "Got pulled back in the Fishman Cave maze, readjusting.", 3)
      _o4187.Velocity = Vector3.zero
      task.wait(_o4041)
    end
    return false
  end
  _o4115 = function(_o4198)
    local _o4199, _o4200 = Utility:GetHumanoidRootPart(), GPOLibrary:GetFishmanTeleporterPosition()
    if not _o4199 then
      return false
    end
    if not GPOLibrary:IsInFishmanCave(_o4199.Position) then
      if GPOLibrary:HasDevilFruit() and not GPOLibrary:HasCoatBubble() and GPOLibrary:ReturnUserData().Stats.Peli.Value >= GPOLibrary.FishmanRoute.BubblePrice then
        if _o4120(GPOLibrary.FishmanRoute.Brad + Vector3.new(0, 3, 0), 50, nil, _o4198) then
          GPOLibrary:BuyCoatBubble()
          local _o4201 = tick()
          repeat
            task.wait(0.10000000000000001)
          until GPOLibrary:HasCoatBubble() or tick() - _o4201 > 3
        end
      end
      if not _o4120(GPOLibrary.FishmanRoute.DivePoint + Vector3.new(0, 3, 0), 50, nil, _o4198) then
        return false
      end
      _o4199 = Utility:GetHumanoidRootPart()
      if not _o4199 or GPOLibrary:CastFlightPath(_o4199.Position, Vector3.new(_o4199.Position.X, _o4200.Y, _o4199.Position.Z)) then
        Utility:Notify("Automate Levels", "The way down into the Fishman Cave is blocked.", 5)
        return false
      end
    end
    local _o4202 = tick()
    repeat
      _o4199 = Utility:GetHumanoidRootPart()
      if not _o4199 then
        return false
      end
      local _o4203 = _o4199.Position.Y - _o4200.Y
      _o4198.Velocity = Vector3.new(0, -math.clamp(_o4203 * 8, 0, _o4043), 0)
      task.wait()
    until _o4203 <= 0.5 or tick() - _o4202 > 20
    _o4198.Velocity = Vector3.zero
    if not _o4186(_o4198, _o4200, function(_o4204)
      return GPOLibrary:IsOnFishmanIsland(_o4204)
    end) then
      return false
    end
    local _o4205 = tick()
    repeat
      task.wait(0.10000000000000001)
      _o4199 = Utility:GetHumanoidRootPart()
    until _o4199 and GPOLibrary:IsOnFishmanIsland(_o4199.Position) or tick() - _o4205 > 5
    return _o4199 ~= nil and GPOLibrary:IsOnFishmanIsland(_o4199.Position)
  end
  _o4117 = function(_o4206)
    local _o4207, _o4208 = Utility:GetHumanoidRootPart(), GPOLibrary.FishmanRoute.DivePoint
    if not _o4207 then
      return false
    end
    if not _o4186(_o4206, Vector3.new(_o4208.X, _o4207.Position.Y, _o4208.Z), nil, GPOLibrary:GetFishmanTeleporterPosition(), 8) then
      return false
    end
    _o4207 = Utility:GetHumanoidRootPart()
    if not _o4207 or GPOLibrary:CastFlightPath(_o4207.Position, Vector3.new(_o4207.Position.X, _o4208.Y + 3, _o4207.Position.Z), true) then
      Utility:Notify("Automate Levels", "The way up out of the Fishman Cave is blocked.", 5)
      return false
    end
    local _o4209 = tick()
    repeat
      _o4207 = Utility:GetHumanoidRootPart()
      if not _o4207 then
        return false
      end
      local _o4210 = _o4208.Y + 3 - _o4207.Position.Y
      _o4206.Velocity = Vector3.new(0, math.clamp(_o4210 * 8, 0, _o4043), 0)
      task.wait()
    until _o4210 <= 0.5 or tick() - _o4209 > 20
    _o4206.Velocity = Vector3.zero
    return true
  end
  _o4116 = function(_o4211)
    local _o4212 = GPOLibrary:GetFishmanExitPad()
    if not _o4120(_o4212, 50, nil, _o4211) then
      return false
    end
    local _o4213 = Utility:GetHumanoidRootPart()
    if not _o4213 or (_o4213.Position - _o4212).Magnitude > 15 then
      return false
    end
    _o4211.Velocity = Vector3.zero
    _o4213.AssemblyLinearVelocity = Vector3.zero
    _o4213.CFrame = _o4213.CFrame.Rotation + _o4212
    local _o4214 = tick()
    repeat
      task.wait(0.10000000000000001)
      _o4213 = Utility:GetHumanoidRootPart()
    until _o4213 and not GPOLibrary:IsOnFishmanIsland(_o4213.Position) or tick() - _o4214 > 6
    if not _o4213 or GPOLibrary:IsOnFishmanIsland(_o4213.Position) then
      Utility:Notify("Automate Levels", "The Fishman Island exit didn't take you out.", 5)
      return false
    end
    task.wait(0.5)
    if not GPOLibrary:IsInFishmanCave(_o4213.Position) then
      return true
    end
    return _o4117(_o4211)
  end
  local function _o4215(_o4216)
    local _o4217, _o4218 = _o4216 and GPOLibrary.QuestApproaches[_o4216.QuestName], Utility:GetHumanoidRootPart()
    if not _o4217 or not _o4218 then
      return false
    end
    local _o4219 = _o4217[#_o4217]
    if _o4218.Position.Y > _o4219.Y - 10 or ((_o4219 - _o4218.Position) * Vector3.new(1, 0, 1)).Magnitude > 400 then
      return false
    end
    for _o4220, _o4221 in ipairs(_o4217) do
      if not _o4120(_o4221 + Vector3.new(0, 6, 0), 50, nil, _o4025()) then
        return false
      end
    end
    return true
  end
  local _o4222 = false
  local function _o4223(_o4224)
    local _o4225, _o4226, _o4227 = GPOLibrary.QuestDescents[_o4224], Utility:GetHumanoidRootPart(), Utility:GetHumanoid()
    if _o4222 or not _o4225 or not _o4226 or not _o4227 then
      return false
    end
    local _o4228 = _o4225[1]
    if _o4226.Position.Y < _o4228.Y - 6 or ((_o4228 - _o4226.Position) * Vector3.new(1, 0, 1)).Magnitude > 80 then
      return false
    end
    _o4222 = true
    if _o4024 then
      _o4024:Destroy()
      _o4024 = nil
    end
    _o4060(false)
    local _o4229 = NonomyLibrary:ReturnFeatures()["Enable_Noclip"]
    local _o4230 = _o4229 and _o4229.State
    if _o4230 then
      _o4229:UpdateState(false, true)
    end
    for _o4231, _o4232 in ipairs(_o4225) do
      local _o4233 = os.clock()
      _o4227:MoveTo(_o4232)
      repeat
        task.wait(0.10000000000000001)
      until ((_o4232 - _o4226.Position) * Vector3.new(1, 0, 1)).Magnitude < 2 or os.clock() - _o4233 > 8 or not _o4226.Parent
      repeat
        task.wait(0.10000000000000001)
      until _o4227.FloorMaterial ~= Enum.Material.Air or os.clock() - _o4233 > 10 or not _o4226.Parent
    end
    if _o4230 and not _o4229.State then
      _o4229:UpdateState(true, true)
    end
    _o4222 = false
    return true
  end
  local _o4234, _o4235, _o4236, _o4237 = false, true, false, 0
  local function _o4238()
    local _o4239 = NonomyLibrary:ReturnFeatures()["AutomateLevels_Weapon_Choice"]:GetSelected()
    if GPOLibrary:ReturnCurrentWeaponInfo() == _o4239 or tick() - _o4237 < 0.5 then
      return
    end
    _o4237 = tick()
    GPOLibrary:EquipWeaponType(_o4239)
  end
  local _o4240, _o4241, _o4242, _o4243, _o4244, _o4245, _o4246, _o4247, _o4248, _o4249, _o4250, _o4251, _o4252, _o4253, _o4254, _o4255, _o4256, _o4257, _o4258, _o4259, _o4260, _o4261, _o4262, _o4263 = {HitDelay = 0.14999999999999999, CurrentPunch = 1}, 6, 20, 0.25, 25, {}, {}, false, nil, 0, 0, tick(), 30, nil, {}, {Name = nil, Since = 0, Last = 0}, 0, {}, nil, false, setmetatable({}, {__mode = "k"}), nil, 5, 2
  local function _o4264()
    local _o4265 = NonomyLibrary:ReturnFeatures()["Target_Settings"]
    return _o4265 and _o4265:GetOptions() or nil
  end
  local function _o4266()
    local _o4267 = NonomyLibrary:ReturnFeatures()["Lock_Nearest_Quest"]
    return _o4267 ~= nil and _o4267.State == true
  end
  local function _o4268()
    local _o4269 = NonomyLibrary:ReturnFeatures()
    local _o4270, _o4271, _o4272 = _o4269["Chain_Aggro"], _o4269["Aggro_Range"], _o4269["Max_Aggro"]
    if not _o4270 or not _o4271 or not _o4272 then
      return false, 0, 0
    end
    return _o4270.State, _o4271:GetValue(), _o4272:GetValue()
  end
  local function _o4273()
    local _o4274 = NonomyLibrary:ReturnFeatures()
    if not _o4274["Retreat"].State or not _o4258 then
      return false
    end
    local _o4275 = _o4274["Retreat_Height"]:GetValue() * 0.5 / math.max(_o4274["Farming_Speed"]:GetValue(), 1)
    return _o4258 - tick() > _o4275
  end
  local function _o4276(_o4277)
    if _o4277 ~= _o4259 then
      _o4259 = _o4277
      GPOLibrary:SetBlockHeld(_o4277)
    end
  end
  local function _o4278(_o4279, _o4280)
    local _o4281 = Utility:GetHumanoidRootPart()
    if not _o4281 then
      return nil
    end
    for _o4282, _o4283 in pairs(_o4279) do
      local _o4284 = false
      repeat
        local _o4285 = _o4283:FindFirstChild("HumanoidRootPart")
        if not _o4285 or not GPOLibrary:IsRagdollStuck(_o4283) then
          _o4260[_o4283] = nil
          _o4284 = true
          break
        end
        _o4260[_o4283] = _o4260[_o4283] or tick()
        if tick() - _o4260[_o4283] >= _o4262 and (_o4285.Position - _o4281.Position).Magnitude <= _o4280 then
          return _o4283
        end
        _o4284 = true
      until true
      if not _o4284 then
        break
      end
    end
    return nil
  end
  local function _o4286()
    _o4261 = nil
    _o4258 = nil
    _o4276(false)
    _o4245 = {}
    _o4246 = {}
    _o4247 = false
    _o4248 = nil
    _o4250 = 0
    _o4251 = tick()
    _o4249 = 0
    _o4253 = nil
    Maid.LastAttackTime = nil
    GPOLibrary.LastAttackEnemy = nil
  end
  local function _o4287()
    for _o4288, _o4289 in pairs(_o4245) do
      if tick() > _o4289 or not _o4288.Parent then
        _o4245[_o4288] = nil
      end
    end
  end
  local function _o4290(_o4291, _o4292, _o4293)
    if not _o4293 and _o4246.Snapshot and _o4246.MobName == _o4291 and tick() - _o4246.Time < _o4243 then
      return _o4246.Snapshot
    end
    _o4246.Snapshot = GPOLibrary:GetAggroSnapshot(_o4291, _o4292, nil, NonomyLibrary:ReturnFeatures()["Prioritize_Ranged_Enemies"].State)
    _o4246.MobName = _o4291
    _o4246.Time = tick()
    return _o4246.Snapshot
  end
  local function _o4294(_o4295, _o4296)
    if #_o4295.Aggroed >= _o4296 then
      return nil
    end
    for _o4297, _o4298 in ipairs(_o4295.Unaggroed) do
      if not _o4298.Ranged and not _o4245[_o4298.Enemy] then
        return _o4298.Enemy
      end
    end
    return nil
  end
  local function _o4299(_o4300)
    for _o4301, _o4302 in ipairs(_o4300.Aggroed) do
      if _o4302.Ranged then
        return _o4302.Enemy
      end
    end
    for _o4303, _o4304 in ipairs(_o4300.Unaggroed) do
      if _o4304.Ranged and not _o4245[_o4304.Enemy] then
        return _o4304.Enemy
      end
    end
    return nil
  end
  local function _o4305(_o4306)
    local _o4307, _o4308, _o4309 = _o4268()
    if not _o4307 then
      return nil
    end
    _o4287()
    local _o4310 = _o4290(GPOLibrary:GetQuestMobName(_o4306), _o4308, true)
    local _o4311 = _o4294(_o4310, _o4309) or _o4299(_o4310)
    if not _o4311 then
      local _o4312 = _o4310.Aggroed[1] or _o4310.Unaggroed[1]
      _o4311 = _o4312 and _o4312.Enemy
    end
    local _o4313 = _o4311 and _o4311:FindFirstChildOfClass("Humanoid")
    _o4248 = _o4311
    _o4250 = _o4313 and _o4313.Health or 0
    _o4251 = tick()
    _o4249 = 0
    return _o4311
  end
  return {FlyToPosition = _o4120, NoclipCharacter = _o4060, GetEnemies = function()
    return GPOLibrary:ReturnAllEnemies()
  end, SelectTarget = function(_o4314, _o4315, _o4316)
      _o4247 = false
      _o4215(_o4315)
      local _o4317 = _o4278(_o4315 and GPOLibrary:GetEnemiesByName(GPOLibrary:GetQuestMobName(_o4315)) or GPOLibrary:GetFarmTargets(_o4264()), NonomyLibrary:ReturnFeatures()["Aggro_Range"]:GetValue())
      _o4261 = _o4317
      if _o4317 then
        return _o4317
      end
      if _o4315 and _o4316 and _o4316.AggroChain then
        local _o4318 = _o4305(_o4315)
        if _o4318 then
          _o4247 = true
          return _o4318
        end
      end
      local _o4319, _o4320, _o4321 = NonomyLibrary:ReturnFeatures(), _o4315 and GPOLibrary:GetEnemiesByName(GPOLibrary:GetQuestMobName(_o4315)) or GPOLibrary:GetFarmTargets(_o4264()), Utility:GetHumanoidRootPart()
      local _o4322 = _o4321 and GPOLibrary:GetReachableEnemies(_o4320, _o4321.Position) or {}
      _o4320 = #_o4322 > 0 and _o4322 or _o4320
      local _o4323 = GPOLibrary:GetEnemiesTargetingUs(_o4320)
      return GPOLibrary:GetPriorityEnemy(#_o4323 > 0 and _o4323 or _o4320, _o4319["Prioritize_Ranged_Enemies"].State, _o4319["Aggro_Range"]:GetValue())
    end, ShouldAbort = function(_o4324, _o4325, _o4326)
        local _o4327 = Utility:GetCharacterTimeout()
        local _o4328 = _o4327 and _o4327:FindFirstChild("Humanoid")
        if not _o4328 or _o4328.Health <= 0 then
          return true
        end
        if not _o4324 or not _o4325 or _o4325 ~= _o4248 or _o4325 == _o4261 or _o4326 and not _o4326.AggroChain then
          return false
        end
        local _o4329, _o4330, _o4331 = _o4268()
        if not _o4329 then
          return false
        end
        local _o4332, _o4333 = _o4290(GPOLibrary:GetQuestMobName(_o4324), _o4330), NonomyLibrary:ReturnFeatures()["Prioritize_Ranged_Enemies"].State
        if _o4333 and GPOLibrary:IsRangedEnemy(_o4325) and GPOLibrary:IsEnemyTargetingUs(_o4325) then
          return false
        end
        if GPOLibrary:IsEnemyTargetingUs(_o4325) then
          return _o4294(_o4332, _o4331) ~= nil
        end
        if _o4247 and _o4249 > 0 and tick() - _o4249 >= _o4241 then
          _o4245[_o4325] = tick() + _o4242
          return true
        end
        return false
      end, OnAttackTick = function(_o4334)
          local _o4335, _o4336 = _o4334:FindFirstChild("HumanoidRootPart"), Utility:GetHumanoidRootPart()
          local _o4337 = _o4335 and _o4336 and ((_o4335.Position - _o4336.Position) * Vector3.new(1, 0, 1)).Magnitude <= _o4244
          _o4276(_o4337 and _o4273() or false)
          local _o4338 = _o4334:FindFirstChildOfClass("Humanoid")
          local _o4339 = _o4338 and _o4338.Health or 0
          if _o4334 ~= _o4248 then
            _o4248 = _o4334
            _o4249 = 0
            _o4251 = tick()
          elseif _o4339 < _o4250 then
            _o4251 = tick()
          end
          _o4250 = _o4339
          if _o4249 > 0 then
            return
          end
          if _o4335 and _o4336 and (_o4335.Position - _o4336.Position).Magnitude <= _o4244 then
            _o4249 = tick()
          end
        end, GetFarmCFrame = function(_o4340, _o4341)
              local _o4342 = _o4340:FindFirstChild("HumanoidRootPart")
              if not _o4342 then
                return nil
              end
              if _o4340 == _o4248 and tick() - _o4251 >= _o4252 then
                return CFrame.new(_o4342.Position)
              end
              local _o4343 = NonomyLibrary:ReturnFeatures()
              local _o4344, _o4345, _o4346 = _o4343["X-Offset"]:GetValue(), _o4341 and _o4341.YOffset or _o4343["Y-Offset"]:GetValue(), _o4343["Z-Offset"]:GetValue()
              local _o4347 = _o4340 == _o4261 and _o4263 or _o4345 + (_o4273() and _o4343["Retreat_Height"]:GetValue() or 0)
              local _o4348 = _o4342.Position + Vector3.new(_o4344, _o4347, _o4346)
              if _o4343["Orientate_Enemy"].State then
                return CFrame.new(_o4348, Vector3.new(_o4342.Position.X, _o4348.Y, _o4342.Position.Z))
              end
              return CFrame.new(_o4348)
            end, MoveMethod = function(_o4349)
                local _o4350 = Utility:GetHumanoidRootPart()
                if not _o4350 then
                  return
                end
                local _o4351 = _o4025()
                if not _o4351 then
                  return
                end
                local _o4352, _o4353 = NonomyLibrary:ReturnFeatures()["Farming_Speed"]:GetValue(), _o4350.Parent
                local _o4354, _o4355, _o4356 = _o4353:FindFirstChildOfClass("Humanoid"), _o4349.Position, nil
                if _o4071(_o4353, _o4355.Y, _o4351) then
                  return
                end
                if not _o4235 then
                  local _o4357 = GPOLibrary:GetGroundSnapCFrame(_o4353)
                  _o4356 = _o4357 and _o4357.Y + _o4053 - _o4051
                  _o4355 = _o4356 and Vector3.new(_o4355.X, math.min(_o4355.Y, _o4356), _o4355.Z) or _o4355
                end
                local _o4358 = GPOLibrary:GetFlightWaypoint(_o4353, _o4355, _o4033 + 3, _o4356)
                if not _o4358 and not _o4235 and _o4105(_o4353, _o4349.Position, _o4351) then
                  return
                end
                if not _o4358 and not _o4235 and _o4098(_o4353, _o4349.Position, _o4351) then
                  return
                end
                _o4358 = _o4358 or _o4355
                local _o4359 = _o4358 + Vector3.new(0, GPOLibrary:GetHoverBob(_o4353, _o4051, _o4052), 0) - _o4350.Position
                local _o4360 = _o4359.Magnitude
                if _o4354 and _o4354.FloorMaterial ~= Enum.Material.Air then
                  _o4352 = math.min(_o4352, GPOLibrary:GetGroundSpeedLimit(_o4353) * _o4054)
                end
                if _o4360 > 0.10000000000000001 then
                  _o4351.Velocity = _o4359.Unit * math.min(_o4352, _o4360 * 8)
                else
                  _o4351.Velocity = Vector3.new(0, 0, 0)
                end
                if NonomyLibrary:ReturnFeatures()["Orientate_Enemy"].State then
                  _o4350.CFrame = CFrame.new(_o4350.Position, _o4349.Position)
                end
              end, DamageEnemyMethod = function(_o4361)
                    if NonomyLibrary:ReturnFeatures()["Retreat"].State and _o4258 and tick() < _o4258 then
                      return
                    end
                    Maid.LastAttackTime = tick()
                    GPOLibrary.LastAttackEnemy = _o4361
                    local _o4362 = Utility:GetHumanoidRootPart()
                    if _o4362 and NonomyLibrary:ReturnFeatures()["Knock_Towards_Spawn"].State then
                      local _o4363 = GPOLibrary:GetSpawnFacingCFrame(_o4361, _o4362.Position)
                      if _o4363 then
                        _o4362.CFrame = _o4363
                      end
                    end
                    _o4238()
                    local _o4364 = _o4240.CurrentPunch
                    GPOLibrary:PerformKillAuraSwing(_o4240)
                    if _o4364 >= GPOLibrary:GetComboLength() and _o4240.CurrentPunch == 1 then
                      _o4258 = _o4240.NextSwingTime
                      if _o4361 == _o4261 then
                        _o4261 = nil
                        _o4260[_o4361] = nil
                      end
                    end
                  end, PreTick = function()
                          _o4276(false)
                          local _o4365 = Utility:GetCharacterTimeout()
                          local _o4366 = _o4365 and _o4365:FindFirstChild("Humanoid")
                          if not _o4366 or _o4366.Health <= 0 then
                            return
                          end
                          local _o4367 = NonomyLibrary:ReturnFeatures()
                          _o4238()
                          GPOLibrary:EnableArmHaki()
                          local _o4368 = _o4367["Set_Spawn"].State and tick() - _o4256 >= 15 and GPOLibrary:GetQuestData(GPOLibrary:GetQuestState())
                          local _o4369 = _o4368 and GPOLibrary:GetNPCPosition(_o4368.NPC)
                          if _o4369 then
                            local _o4370 = GPOLibrary:GetSpawnIsland(_o4369.Position)
                            local _o4371, _o4372 = GPOLibrary:GetSpawnRobo(_o4370)
                            if _o4370 and GPOLibrary:GetCurrentSpawnPoint() ~= _o4372 and tick() >= (_o4257[_o4370] or 0) then
                              _o4256 = tick()
                              local _o4373 = false
                              if not _o4371 then
                                local _o4374 = GPOLibrary:GetIslandSpawnPoint(_o4370)
                                if not _o4374 and _o4120(_o4369.Position + Vector3.new(0, 3, 0), 50, nil, _o4025()) then
                                  _o4373 = true
                                  _o4371, _o4372 = GPOLibrary:GetSpawnRobo(_o4370)
                                  _o4374 = not _o4371 and GPOLibrary:GetIslandSpawnPoint(_o4370)
                                end
                                if not _o4371 and _o4374 and _o4120(_o4374 + Vector3.new(0, 3, 0), 50, nil, _o4025()) then
                                  _o4373 = true
                                end
                                local _o4375 = tick()
                                while _o4373 and not _o4371 and tick() - _o4375 < 3 do
                                  task.wait(0.10000000000000001)
                                  _o4371, _o4372 = GPOLibrary:GetSpawnRobo(_o4370)
                                end
                                _o4373 = _o4373 and not _o4371
                              end
                              if _o4373 then
                                _o4257[_o4370] = math.huge
                                Utility:Notify("Automate Levels", _o4370 .. " has no spawn point to set.", 5)
                              end
                              if _o4371 and _o4120((_o4371.HumanoidRootPart.CFrame * CFrame.new(0, 3, -6)).Position, 50, nil, _o4025()) then
                                GPOLibrary:RequestSetSpawn(_o4371)
                                local _o4376 = tick()
                                repeat
                                  task.wait(0.10000000000000001)
                                until GPOLibrary:GetCurrentSpawnPoint() == _o4372 or tick() - _o4376 > 3
                              end
                              if not _o4373 and GPOLibrary:GetCurrentSpawnPoint() ~= _o4372 then
                                _o4257[_o4370] = tick() + 120
                                Utility:Notify("Automate Levels", "Couldn't set spawn at " .. _o4370 .. ", trying again in 2 minutes.", 5)
                              end
                            end
                          end
                          _o4223(GPOLibrary:GetQuestState())
                        end, ResolveGoal = function(_o4377)
                            if _o4377 and _o4377.Goal then
                              local _o4378, _o4379 = _o4377.Goal(), GPOLibrary:GetQuestState()
                              if _o4378 and _o4379 ~= "None" and _o4379 ~= _o4378.QuestName then
                                GPOLibrary:AbandonQuest()
                              end
                              return _o4378
                            end
                            local _o4380, _o4381 = nil, NonomyLibrary:ReturnFeatures()
                            local _o4382, _o4383 = _o4381["Include_Boss_Quests"].State, {}
                            for _o4384, _o4385 in pairs(_o4254) do
                              if _o4385 > os.clock() then
                                _o4383[_o4384] = true
                              else
                                _o4254[_o4384] = nil
                              end
                            end
                            local _o4386 = GPOLibrary:GetAirStepSkill() ~= nil
                            for _o4387, _o4388 in ipairs(GPOLibrary.RecommendedModule.Routes[GPOLibrary:GetCurrentSea()] or {}) do
                              if GPOLibrary:IsBannedQuest(_o4388) or not _o4386 and GPOLibrary:IsSkyQuest(_o4388) then
                                _o4383[_o4388.QuestName] = true
                              end
                            end
                            if _o4253 and (_o4383[_o4253.QuestName] or not _o4382 and GPOLibrary:IsBossQuest(_o4253)) then
                              _o4253 = nil
                            end
                            if _o4377 and _o4377.NearestQuest then
                              local _o4389 = _o4266()
                              if not _o4389 then
                                _o4253 = nil
                              end
                              if _o4253 then
                                _o4380 = _o4253
                              else
                                _o4380 = GPOLibrary:GetNearestQuest(_o4382, _o4383)
                                if _o4389 and _o4380 and _o4380 ~= "None" then
                                  _o4253 = _o4380
                                end
                              end
                            else
                              _o4380 = GPOLibrary:GetRecommendedQuest(_o4382, _o4383)
                            end
                            if _o4380 == "None" then
                              return nil
                            end
                            if not _o4380 then
                              return nil
                            end
                            local _o4390 = GPOLibrary:GetQuestState()
                            if _o4390 ~= "None" and _o4390 ~= _o4380.QuestName then
                              GPOLibrary:AbandonQuest()
                            end
                            return _o4380
                          end, IsQuestActive = function(_o4391)
                              local _o4392 = GPOLibrary:GetQuestState()
                              if _o4392 ~= _o4391.QuestName then
                                return false
                              end
                              local _o4393 = GPOLibrary:IsQuestCompleted(_o4391.QuestName)
                              return not _o4393
                            end, GrabQuestMethod = function(_o4394)
                                local _o4395 = Utility:GetHumanoidRootPart()
                                if not _o4395 then
                                  return false
                                end
                                local _o4396 = GPOLibrary:GetNPCPosition(_o4394.NPC)
                                if not _o4396 then
                                  return false
                                end
                                local _o4397 = GPOLibrary.QuestApproaches[_o4394.QuestName]
                                if _o4397 and _o4396.Position.Y > _o4397[#_o4397].Y - 10 then
                                  _o4215(_o4394)
                                end
                                _o4120(_o4396.Position + Vector3.new(0, 3, 0), 50, nil, _o4025())
                                local _o4398 = GPOLibrary.Events:FindFirstChild("Quest")
                                _o4398:InvokeServer({"npcChat", true})
                                task.wait(0.29999999999999999)
                                _o4398:InvokeServer({"takequest", _o4394.QuestName})
                                task.wait(0.29999999999999999)
                                _o4398:InvokeServer({"npcChat", false})
                                return true
                              end, OnNoTarget = function(_o4399)
                                  if not _o4399 then
                                    return
                                  end
                                  if GPOLibrary:IsBossQuest(_o4399) then
                                    if _o4255.Name ~= _o4399.QuestName or os.clock() - _o4255.Last > 4 then
                                      _o4255.Name = _o4399.QuestName
                                      _o4255.Since = os.clock()
                                    end
                                    _o4255.Last = os.clock()
                                    local _o4400, _o4401 = NonomyLibrary:ReturnFeatures()["Max_Boss_Wait"]:GetValue(), GPOLibrary:GetBossRespawnRemaining(_o4399.MobName)
                                    if _o4401 and _o4401 > _o4400 or not _o4401 and os.clock() - _o4255.Since > _o4400 then
                                      _o4254[_o4399.QuestName] = os.clock() + math.max(_o4401 or 60, 30)
                                      _o4255.Name = nil
                                      _o4253 = nil
                                      Utility:Notify("Automate Levels", _o4399.MobName .. (_o4401 and " respawns in " .. math.ceil(_o4401) .. "s" or " hasn't spawned") .. ", farming the next best quest.", 5)
                                      return
                                    end
                                  end
                                  local _o4402 = GPOLibrary.QuestApproaches[_o4399.QuestName]
                                  if _o4402 then
                                    if not _o4215(_o4399) then
                                      _o4120(_o4402[#_o4402] + Vector3.new(0, 3, 0), 50, nil, _o4025())
                                    end
                                    return
                                  end
                                  local _o4403 = GPOLibrary:GetNPCPosition(_o4399.NPC)
                                  if not _o4403 then
                                    return
                                  end
                                  local _o4404 = GPOLibrary:GetQuestArea(_o4399)
                                  if _o4404 and not GPOLibrary:IsInsidePart(_o4404, _o4403.Position) then
                                    local _o4405, _o4406 = Utility:GetHumanoidRootPart(), GPOLibrary:GetQuestIdlePosition(_o4399, _o4404)
                                    if _o4405 and (_o4406 - _o4405.Position).Magnitude > 50 then
                                      _o4120(_o4406, 50, nil, _o4025())
                                    end
                                    return
                                  end
                                  _o4120(_o4403.Position + Vector3.new(0, 3, 0), 50, nil, _o4025())
                                end, OnStart = function()
                                    _o4286()
                                    _o4235 = GPOLibrary:GetAirStepSkill() ~= nil
                                    local _o4407 = NonomyLibrary:ReturnFeatures()["Enable_Movement_Bypass"]
                                    if _o4407 and not _o4407.State then
                                      _o4407:UpdateState(true, true)
                                      _o4234 = true
                                    end
                                    local _o4408 = Utility:LoadAddon("UniversalAddon")
                                    _o4236 = _o4408.EnsureNoclip()
                                    Utility:KillMaidInstance("AutoFarmNoclip")
                                    Maid.AutoFarmNoclip = Services.RunService.Heartbeat:Connect(function()
                                      if _o4222 then
                                        return
                                      end
                                      _o4236 = _o4408.EnsureNoclip() or _o4236
                                    end)
                                  end, OnStop = function()
                                        _o4286()
                                        _o4060(false)
                                        Utility:KillMaidInstance("AutoFarmNoclip")
                                        local _o4409 = NonomyLibrary:ReturnFeatures()["Enable_Movement_Bypass"]
                                        if _o4234 and _o4409 and _o4409.State then
                                          _o4409:UpdateState(false, true)
                                        end
                                        _o4234 = false
                                        local _o4410 = NonomyLibrary:ReturnFeatures()["Enable_Noclip"]
                                        if _o4236 and _o4410 and _o4410.State then
                                          _o4410:UpdateState(false, true)
                                        end
                                        _o4236 = false
                                        if _o4024 then
                                          _o4024:Destroy()
                                          _o4024 = nil
                                        end
                                      end}
end
_o4021["Games/Grand Piece Online/Addons/DungeonFarmAddon.lua"] = function(...)
  local _o4411, _o4412, _o4413, _o4414, _o4415, _o4416, _o4417, _o4418, _o4419 = nil, nil, nil, nil, 1, 2, nil, false, {CurrentPunch = 1}
  local function _o4420()
    local _o4421 = Utility:GetCharacterTimeout()
    local _o4422 = _o4421 and _o4421:FindFirstChild("HumanoidRootPart")
    if not _o4422 then
      return _o4411
    end
    if not _o4411 or _o4411.Parent ~= _o4422 then
      if _o4411 then
        _o4411:Destroy()
      end
      _o4411 = GPOLibrary:CreateFloat()
    end
    return _o4411
  end
  return {GetEnemies = function()
    return GPOLibrary:GetEnemiesInRadius(450, true)
  end, SelectTarget = function(_o4423)
      local _o4424 = NonomyLibrary:ReturnFeatures()
      if _o4424["Farm_Priority"]:GetSelected() == "Danger" then
        local _o4425 = GPOLibrary:GetPriorityTarget()
        if _o4425 then
          return _o4425
        end
      end
      return _o4423[1]
    end, ShouldAbort = function(_o4426, _o4427)
        local _o4428, _o4429 = _o4427:FindFirstChild("HumanoidRootPart"), _o4427:FindFirstChild("Humanoid")
        if not _o4428 or not _o4429 or _o4429.Health <= 0 then
          return true
        end
        return not GPOLibrary:IsPositionValid(_o4428.Position)
      end, GetFarmCFrame = function(_o4430)
          local _o4431, _o4432, _o4433 = Utility:GetCharacter(), Utility:GetHumanoidRootPart(), _o4430:FindFirstChild("HumanoidRootPart")
          if not _o4431 or not _o4432 or not _o4433 then
            return nil
          end
          local _o4434 = NonomyLibrary:ReturnFeatures()
          local _o4435, _o4436, _o4437, _o4438, _o4439, _o4440 = _o4434["Farm_Height"]:GetValue(), _o4434["Farm_Re-Height"]:GetValue(), _o4434["Reposition_Hits"].State and _o4419.RepositionHits, {_o4431, _o4430}, _o4432.Position.Y, (Vector3.new(_o4433.Position.X, 0, _o4433.Position.Z) - Vector3.new(_o4432.Position.X, 0, _o4432.Position.Z)).Magnitude
          if _o4430 ~= _o4417 then
            _o4417 = _o4430
            _o4418 = _o4440 > _o4412.RetraceTriggerDistance
          end
          if _o4418 and _o4414 then
            local _o4441 = (Vector3.new(_o4414.X, 0, _o4414.Z) - Vector3.new(_o4432.Position.X, 0, _o4432.Position.Z)).Magnitude
            if _o4441 <= _o4412.RetraceArriveDistance then
              _o4418 = false
            else
              local _o4442 = GPOLibrary:GetHoverTargetY(_o4414, _o4435, _o4413, _o4438, _o4439)
              _o4415 = 1
              _o4416 = 2
              return CFrame.new(_o4414.X, _o4442, _o4414.Z)
            end
          end
          local _o4443 = _o4437 and _o4440 <= 15
          local _o4444 = _o4443 and _o4435 - _o4436 or _o4435
          local _o4445 = GPOLibrary:GetHoverTargetY(_o4433.Position, _o4444, _o4413, _o4438, _o4439)
          _o4415 = 1
          _o4416 = 2
          return CFrame.new(_o4433.Position.X, _o4445, _o4433.Position.Z)
        end, MoveMethod = function(_o4446)
            local _o4447 = Utility:GetHumanoidRootPart()
            if not _o4447 then
              return
            end
            local _o4448 = _o4420()
            if not _o4448 then
              return
            end
            local _o4449 = NonomyLibrary:ReturnFeatures()["Farm_Speed"]:GetValue()
            GPOLibrary:SteerFloatTowards(_o4448, _o4447, _o4446.Position, _o4449 * _o4415, _o4416)
            GPOLibrary:FaceEnemy(_o4447, _o4446.Position)
          end, OnAttackTick = function(_o4450)
              local _o4451 = NonomyLibrary:ReturnFeatures()["Weapon_Choice"]:GetSelected()
              if _o4451 ~= GPOLibrary:ReturnCurrentWeaponInfo() then
                GPOLibrary:EquipWeaponType(_o4451)
              end
              GPOLibrary:EnableArmHaki()
            end, DamageEnemyMethod = function(_o4452)
                GPOLibrary:PerformKillAuraSwing(_o4419)
              end, OnNoTarget = function()
                  if _o4411 then
                    _o4411.Velocity = Vector3.new(0, 0, 0)
                  end
                end, OnStart = function()
                      _o4412 = GPOLibrary:GetDungeonFarmSettings()
                      _o4413 = GPOLibrary:GetDungeonSafeYLevel()
                      _o4414 = GPOLibrary:GetDungeonSpawnPosition()
                      _o4415 = 1
                      _o4416 = 2
                      _o4417 = nil
                      _o4418 = false
                      _o4419.CurrentPunch = 1
                      _o4419.NextSwingTime = nil
                    end, OnStop = function()
                        _o4417 = nil
                        _o4418 = false
                        if _o4411 then
                          _o4411:Destroy()
                          _o4411 = nil
                        end
                      end}
end
_o4021["Games/Grand Piece Online/Addons/UniversalAddon.lua"] = function(...)
  local _o4453 = {}
  function _o4453.EnsureNoclip()
    local _o4454 = NonomyLibrary:ReturnFeatures()["Enable_Noclip"]
    if _o4454 and not _o4454.State then
      _o4454:UpdateState(true, true)
      return true
    end
    return false
  end
  function _o4453.TeleportToPosition(_o4455)
    if Maid.TeleportTravelFloat or not Utility:GetHumanoidRootPart() then
      return false
    end
    local _o4456 = NonomyLibrary:ReturnFeatures()["Enable_Movement_Bypass"]
    local _o4457 = _o4456 and not _o4456.State
    if _o4457 then
      _o4456:UpdateState(true, true)
    end
    local _o4458 = _o4453.EnsureNoclip()
    Maid.TeleportTravelRestore = function()
      Utility:LoadAddon("AutoFarmAddon").NoclipCharacter(false)
      if _o4458 and not Maid.AutoFarmNoclip then
        NonomyLibrary:ReturnFeatures()["Enable_Noclip"]:UpdateState(false, true)
      end
      if _o4457 and _o4456.State then
        _o4456:UpdateState(false, true)
      end
    end
    Maid.TeleportTravelFloat = GPOLibrary:CreateFloat()
    local _o4459 = Utility:LoadAddon("AutoFarmAddon").FlyToPosition(_o4455, Utility:Value("Teleport_Speed"), nil, Maid.TeleportTravelFloat)
    Utility:KillMaidInstance("TeleportTravelFloat")
    Utility:KillMaidInstance("TeleportTravelRestore")
    return _o4459
  end
  function _o4453.IsTeleporting()
    return Maid.TeleportTravel ~= nil and coroutine.status(Maid.TeleportTravel) ~= "dead"
  end
  function _o4453.CancelTeleport()
    Utility:KillMaidInstance("TeleportTravel")
    Utility:KillMaidInstance("TeleportTravelFloat")
    Utility:KillMaidInstance("TeleportTravelRestore")
  end
  function _o4453.TeleportToPlayer(_o4460)
    local _o4461 = Utility:GetPlayerRoot(_o4460, 3)
    if not _o4461 then
      return false
    end
    return _o4453.TeleportToPosition(_o4461.Position)
  end
  function _o4453.RejoinServer(_o4462)
    _o4462 = _o4462 and _o4462 ~= "" and _o4462 or GPOLibrary:GetPrivateServerCode()
    if _o4462 == "" then
      return false
    end
    MemoryLibrary:Set(GPOLibrary.PrivateRejoinKey, {Code = _o4462, Sea = GPOLibrary:GetRejoinSea(NonomyLibrary:ReturnFeatures()["Private_Server_Sea"]:GetSelected())})
    if not getgenv().QueuedTeleport then
      Utility:QueueScript(GameLoading)
    end
    Services.TeleportService:Teleport(GPOLibrary.MainMenuPlaceId, Utility:GetPlayer())
    return true
  end
  function _o4453.CreateSavedServersPanel()
    local _o4463 = Utility:GetPlayer():WaitForChild("PlayerGui"):WaitForChild("PrivateServers", 60)
    local _o4464 = _o4463 and _o4463:WaitForChild("PrivateServersPanel", 10)
    if not _o4464 then
      return
    end
    local _o4465 = _o4464:WaitForChild("ServerCodeBox")
    local _o4466, _o4467, _o4468 = _o4465:WaitForChild("TextBox"), _o4464:Clone(), false
    for _o4469, _o4470 in ipairs(_o4467:GetChildren()) do
      if _o4470.Name ~= "Title" and _o4470.Name ~= "Text" and _o4470.Name ~= "Outline" and not _o4470:IsA("UICorner") then
        _o4470:Destroy()
      end
    end
    _o4467.Name = "NonomySavedServers"
    _o4467.AnchorPoint = Vector2.new(0.5, 0.5)
    _o4467.Position = UDim2.fromScale(1.3, 0.5)
    _o4467.Size = UDim2.fromScale(0.5, 1)
    _o4467.ScaleType = Enum.ScaleType.Stretch
    _o4467.Title.Text = "Saved Servers"
    _o4467.Title.Size = UDim2.fromScale(0.78000000000000003, 0.070000000000000007)
    _o4467.Text.Text = "Click to join!"
    _o4467.Text.Size = UDim2.fromScale(0.69999999999999996, 0.050000000000000003)
    _o4467.Text.Position = UDim2.fromScale(0.5, 0.16)
    local _o4471 = Instance.new("ScrollingFrame")
    _o4471.Name = "List"
    _o4471.AnchorPoint = Vector2.new(0.5, 0)
    _o4471.Position = UDim2.fromScale(0.5, 0.26000000000000001)
    _o4471.Size = UDim2.fromScale(0.85999999999999999, 0.66000000000000003)
    _o4471.BackgroundTransparency = 1
    _o4471.BorderSizePixel = 0
    _o4471.ScrollBarThickness = 4
    _o4471.ScrollBarImageColor3 = Color3.new(1, 1, 1)
    _o4471.CanvasSize = UDim2.new()
    _o4471.Parent = _o4467
    local _o4472 = Instance.new("UIListLayout")
    _o4472.HorizontalAlignment = Enum.HorizontalAlignment.Center
    _o4472.SortOrder = Enum.SortOrder.LayoutOrder
    _o4472.Padding = UDim.new(0, 8)
    _o4472.Parent = _o4471
    _o4472:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
      _o4471.CanvasSize = UDim2.fromOffset(0, _o4472.AbsoluteContentSize.Y)
    end)
    local function _o4473(_o4474, _o4475)
      local _o4476, _o4477, _o4478 = _o4465:Clone(), Instance.new("TextButton"), Instance.new("UIAspectRatioConstraint")
      _o4476.Name = "Entry"
      _o4476.LayoutOrder = _o4475
      _o4476.AnchorPoint = Vector2.zero
      _o4476.Size = UDim2.new(1, -10, 0, 1000)
      _o4476.TextBox:Destroy()
      _o4478.AspectRatio = 4.5
      _o4478.DominantAxis = Enum.DominantAxis.Width
      _o4478.Parent = _o4476
      _o4477.Name = "Code"
      _o4477.AnchorPoint = _o4466.AnchorPoint
      _o4477.Position = _o4466.Position
      _o4477.Size = _o4466.Size
      _o4477.BackgroundTransparency = 1
      _o4477.AutoButtonColor = false
      _o4477.FontFace = _o4466.FontFace
      _o4477.TextColor3 = _o4466.TextColor3
      _o4477.TextScaled = true
      _o4477.Text = _o4474
      _o4477.Parent = _o4476
      _o4476.Parent = _o4471
      return _o4477
    end
    local _o4479 = GPOLibrary:GetSortedPrivateServers()
    if #_o4479 == 0 then
      _o4473("No saved servers", 1).Active = false
    end
    for _o4480, _o4481 in ipairs(_o4479) do
      local _o4482 = GPOLibrary:MaskPrivateServerCode(_o4481.Code)
      local _o4483 = _o4473(_o4482, _o4480)
      _o4483.Activated:Connect(function()
        if _o4468 then
          return
        end
        _o4468 = true
        _o4483.Text = "Sending..."
        local _o4484, _o4485 = pcall(function()
          return Services.ReplicatedStorage.Events.reserved:InvokeServer(_o4481.Code)
        end)
        if _o4484 and _o4485 ~= nil then
          _o4466.Text = string.gsub(tostring(_o4485), _o4481.Code, _o4482)
        end
        _o4483.Text = _o4482
        _o4468 = false
      end)
    end
    _o4467.Parent = _o4464
    return _o4467
  end
  function _o4453.ResumePrivateRejoin()
    local _o4486 = MemoryLibrary:Get(GPOLibrary.PrivateRejoinKey)
    MemoryLibrary:Set(GPOLibrary.PrivateRejoinKey, nil)
    if type(_o4486) ~= "table" then
      return
    end
    local _o4487, _o4488, _o4489, _o4490, _o4491, _o4492 = Services.ReplicatedStorage:WaitForChild("Events"), Utility:GetPlayer():WaitForChild("PlayerGui"), os.clock(), false, 0, 0
    task.spawn(function()
      _o4487:WaitForChild("reserved"):InvokeServer(_o4486.Code)
      _o4490 = true
    end)
    while os.clock() - _o4489 < 240 do
      local _o4493 = false
      repeat
        local _o4494 = _o4488:FindFirstChild("ConfirmationPrompt")
        local _o4495, _o4496 = _o4494 and _o4494:FindFirstChild("OptionsFrame", true) and _o4494:FindFirstChild("OptionsFrame", true):FindFirstChild(_o4486.Sea or ""), _o4488:FindFirstChild("chooseType")
        local _o4497 = _o4496 and _o4496:FindFirstChild("Frame")
        local _o4498, _o4499 = _o4497 and _o4497:FindFirstChild("Options") and _o4497.Options:FindFirstChild("Regular"), _o4497 and _o4497:FindFirstChild("RemoteEvent")
        if _o4495 then
          if os.clock() - _o4492 < 3 then
            task.wait(0.25)
            _o4493 = true
            break
          end
          _o4492 = os.clock()
          for _o4500, _o4501 in ipairs(getconnections(_o4495.MouseButton1Click)) do
            _o4501:Fire()
          end
        elseif _o4498 and _o4496.Enabled and _o4498.Visible and _o4497.Visible then
          for _o4502, _o4503 in ipairs(getconnections(_o4498.MouseButton1Click)) do
            _o4503:Fire()
          end
        elseif _o4499 then
          _o4499:FireServer(true)
        elseif _o4490 and os.clock() - _o4491 >= 2 then
          _o4491 = os.clock()
          _o4487:WaitForChild("playgame"):FireServer("Main Game")
        end
        task.wait(0.25)
        _o4493 = true
      until true
      if not _o4493 then
        break
      end
    end
  end
  return _o4453
end
_o4021["Games/Grand Piece Online/Features/Auto Fishing.lua"] = function(...)
  local _o4504 = "Auto Fishing"
  Sections[_o4504]:Toggle({Name = "Enable Auto Fish", KeybindEnabled = true, Default = false, Callback = function(_o4505)
    if not _o4505 then
      Utility:KillMaidInstance("AutoFish")
      Utility:KillMaidInstance("FishingModuleHook")
      Utility:KillMaidInstance("AutoFishFreeze")
      Utility:KillMaidInstance("AutoFishFreezeHold")
      GPOLibrary:DestroyFishingInstance(Maid.CurrentFishingInstance)
      GPOLibrary:ClearFishingUI()
      Utility:KillMaidInstance("CurrentFishingInstance")
      return
    end
    Utility:KillMaidInstance("FishingModuleHook")
    Utility:SecureCallFunction(function()
      local _o4506 = require(Services.ReplicatedStorage.Fishing.Assets.Client)
      local _o4507, _o4508 = rawget(_o4506, "_fishCaught"), nil
      Maid.FishingModuleHook = function()
        if rawget(_o4506, "_fishCaught") == _o4508 then
          _o4506._fishCaught = _o4507
        end
      end
      _o4508 = newcclosure(function(_o4509, ...)
        if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Fish"].State or GPOLibrary:IsScreenTransitioning() then
          return _o4507(_o4509, ...)
        end
        pcall(function()
          if not _o4509.Bobble or _o4509.Animations.Reel.IsPlaying then
            return
          end
          local _o4510 = NonomyLibrary:ReturnFeatures()
          local _o4511, _o4512, _o4513, _o4514 = _o4510["Auto_Fish_Mode"]:GetSelected() == "Blatant", _o4510["Legit_Lerp_Speed"]:GetValue(), GPOLibrary:CreateFishingMinigame(_o4509), false
          _o4509.Cleaner.Update = Services.RunService.RenderStepped:Connect(function(_o4515)
            pcall(function()
              if _o4514 or GPOLibrary:IsScreenTransitioning() then
                return
              end
              local _o4516 = _o4509.Bobble and GPOLibrary:StepFishingMinigame(_o4509, _o4513, _o4515, _o4511, _o4512) or 0
              if _o4516 > 0 and _o4516 < 1 then
                return
              end
              _o4514 = true
              GPOLibrary:CleanupFishingMinigame(_o4513, _o4509)
              if _o4516 >= 1 and _o4509:_invokeFishingAction("Reel") then
                _o4509:_reelBack(true)
              else
                _o4509:_reelBack()
              end
            end)
          end)
        end)
      end)
      _o4506._fishCaught = _o4508
      Maid.AutoFish = task.spawn(function()
        local _o4517
        while NonomyLibrary:ReturnFeatures()["Enable_Auto_Fish"].State and task.wait(0.5) do
          pcall(function()
            local _o4518, _o4519 = NonomyLibrary:ReturnFeatures(), Maid.CurrentFishingInstance
            if Maid.MerchantTrip and coroutine.status(Maid.MerchantTrip) ~= "dead" then
              return
            end
            if GPOLibrary:IsScreenTransitioning() then
              Utility:KillMaidInstance("AutoFishFreeze")
              Utility:KillMaidInstance("AutoFishFreezeHold")
              GPOLibrary:DestroyFishingInstance(_o4519)
              Utility:KillMaidInstance("CurrentFishingInstance")
              _o4517 = nil
              return
            end
            if _o4519 and (_o4519.Bobble or Utility:GetUserInterface():FindFirstChild("FishingUIBill")) then
              task.wait(0.5)
              return
            end
            local _o4520 = Utility:GetCharacter()
            if not _o4520 then
              task.wait(1)
              return
            end
            local _o4521 = _o4520:FindFirstChildOfClass("Tool")
            if not _o4521 or not string.match(_o4521.Name, "Rod") then
              Utility:KillMaidInstance("AutoFishFreeze")
              Utility:KillMaidInstance("AutoFishFreezeHold")
              GPOLibrary:DestroyFishingInstance(_o4519)
              Utility:KillMaidInstance("CurrentFishingInstance")
              _o4517 = nil
              task.wait(1)
              return
            end
            if _o4521 ~= _o4517 then
              GPOLibrary:DestroyFishingInstance(_o4519)
              Utility:KillMaidInstance("CurrentFishingInstance")
              _o4517 = _o4521
              _o4519 = nil
            end
            if not _o4519 then
              GPOLibrary:ClearFishingUI()
              _o4519 = _o4506.new(_o4521)
              Maid.CurrentFishingInstance = _o4519
            end
            local _o4522 = Utility:GetHumanoidRootPart()
            if _o4522 and (not Maid.AutoFishFreeze or Maid.AutoFishFreeze.Parent ~= _o4522) then
              local _o4523 = GPOLibrary:GetWaterFacing(_o4522.CFrame, 15)
              _o4522.CFrame = _o4523
              Maid.AutoFishFreeze = UniversalLibrary.CreateFreezeVelocity()
              Maid.AutoFishFreezeHold = Services.RunService.Heartbeat:Connect(function()
                if not _o4522.Parent or GPOLibrary:IsScreenTransitioning() then
                  return
                end
                _o4522.AssemblyLinearVelocity = Vector3.zero
                _o4522.AssemblyAngularVelocity = Vector3.zero
                _o4522.CFrame = _o4523
              end)
            end
            local _o4524 = _o4518["Bait_Choices"]:GetSelected()
            if typeof(_o4524) == "table" then
              _o4524 = _o4524[math.random(1, #_o4524)]
            end
            _o4519.SelectedBait = _o4524
            _o4519.FishCaught = nil
            _o4519:_charge()
            if not _o4519.IsCharging then
              task.wait(_o4518["Fish_Delay_Interval"]:GetValue())
              return
            end
            task.wait(0.5)
            _o4519:_throw()
            local _o4525 = tick()
            while not _o4519.FishingSessionKey and not _o4519.Bobble and tick() - _o4525 < 1.5 do
              task.wait(0.10000000000000001)
            end
            if not _o4519.FishingSessionKey and not _o4519.Bobble then
              _o4519:_spawnBobble()
            end
            local _o4526 = tick()
            while not _o4519.Bobble and tick() - _o4526 < 5 do
              task.wait(0.10000000000000001)
            end
            if not _o4519.Bobble then
              task.wait(_o4518["Fish_Delay_Interval"]:GetValue())
              return
            end
            local _o4527 = tick()
            while Maid.CurrentFishingInstance == _o4519 and _o4519.Bobble and tick() - _o4527 < 60 and not GPOLibrary:IsScreenTransitioning() do
              if not _o4519.FishCaught and tick() - _o4527 >= 30 then
                break
              end
              task.wait(0.10000000000000001)
            end
            if _o4519.Bobble and not GPOLibrary:IsScreenTransitioning() then
              _o4519:_reelBack(false)
            end
            task.wait(_o4518["Fish_Delay_Interval"]:GetValue())
          end)
        end
      end)
    end)
  end}, "WriteHere")
  Sections[_o4504]:Toggle({Name = "Enable Character Freeze", KeybindEnabled = true, Default = false, Callback = function(_o4528)
    if not _o4528 then
      Utility:KillMaidInstance("BodyVelocity")
      return
    end
    Maid.BodyVelocity = UniversalLibrary.CreateFreezeVelocity()
  end}, "Freeze_Character")
  Sections[_o4504]:Toggle({Name = "Enable Anti Retract", KeybindEnabled = true, Default = false, Callback = function(_o4529)
    if not _o4529 then
      Utility:KillMaidInstance("AntiRetractHook")
      Utility:KillMaidInstance("AntiRetractStunWatch")
      return
    end
    Utility:KillMaidInstance("AntiRetractHook")
    Maid.AntiRetractStunWatch = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Anti_Retract"].State and task.wait() do
        local _o4530 = Utility:GetCharacter()
        local _o4531 = _o4530 and _o4530:FindFirstChild("Stun")
        if _o4531 then
          _o4531:Destroy()
        end
      end
    end)
    Utility:SecureCallFunction(function()
      local _o4532, _o4533, _o4534 = require(Services.ReplicatedStorage.Fishing.Assets.Client), require(Services.ReplicatedStorage.Modules.Client.Notification), require(Services.ReplicatedStorage.Modules.Client.Managers.InventorySnapshotManager)
      local _o4535, _o4536, _o4537, _o4538 = rawget(_o4532, "_reelBack"), rawget(_o4532, "_charge"), nil, nil
      Maid.AntiRetractHook = function()
        if rawget(_o4532, "_reelBack") == _o4537 then
          _o4532._reelBack = _o4535
        end
        if rawget(_o4532, "_charge") == _o4538 then
          _o4532._charge = _o4536
        end
      end
      _o4537 = newcclosure(function(_o4539, ...)
        local _o4540 = debug.info(3, "n")
        if NonomyLibrary:ReturnFeatures()["Enable_Anti_Retract"].State and (_o4540 == "OnMovement" or _o4540 == "InputBegan") then
          return
        end
        return _o4535(_o4539, ...)
      end)
      _o4538 = newcclosure(function(_o4541, ...)
        if not NonomyLibrary:ReturnFeatures()["Enable_Anti_Retract"].State then
          return _o4536(_o4541, ...)
        end
        if _o4541.IsCharging == true then
          return
        end
        if _o4541.SelectedBait == "None" then
          _o4533.DisplayMessage("<Color=Red>Please select a bait!")
          return
        end
        if _o4534:GetCount(_o4541.SelectedBait) <= 0 then
          _o4533.DisplayMessage(string.format("<Color=Red>You do not have any %s!", tostring(_o4541.SelectedBait)))
          return
        end
        _o4541.IsCharging = true
        _o4541.Cleaner:AddTask(task.spawn(function()
          _o4541.ChargeClock = os.clock()
          local _o4542 = _o4541:_play("Throw")
          task.wait(0.42999999999999999)
          _o4542:AdjustSpeed(0)
        end))
        _o4541.Cleaner:AddTask(task.delay(1.5, _o4541._throw, _o4541))
      end)
      _o4532._reelBack = _o4537
      _o4532._charge = _o4538
    end)
  end}, "WriteHere")
  Sections[_o4504]:Slider({Name = "Legit Lerp Speed", DisplayMethod = "Tenths", Minimum = 1, Maximum = 10, Default = 2, Callback = function(_o4543)
  end}, "WriteHere")
  Sections[_o4504]:Slider({Name = "Fish Delay Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 15, Default = 0.25, Callback = function(_o4544)
  end}, "WriteHere")
  Sections[_o4504]:Dropdown({Name = "Bait Choices", Search = true, Multi = true, Required = true, Options = {"Common Fish Bait", "Rare Fish Bait", "Legendary Fish Bait"}, Default = 1, Callback = function(_o4545)
  end}, "WriteHere")
  Sections[_o4504]:Dropdown({Name = "Auto Fish Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o4546)
  end}, "WriteHere")
  Sections[_o4504]:SubLabel({Text = "Blatant may void your fish due to behaviour."})
  Sections[_o4504]:Divider()
  Sections[_o4504]:Toggle({Name = "Enable Instant Cast", KeybindEnabled = true, Default = false, Callback = function(_o4547)
    Utility:KillMaidInstance("InstantCastHook")
    if not _o4547 then
      return
    end
    Utility:SecureCallFunction(function()
      local _o4548 = require(Services.ReplicatedStorage.Fishing.Assets.Client)
      local _o4549, _o4550 = rawget(_o4548, "_spawnBobble"), nil
      Maid.InstantCastHook = function()
        if rawget(_o4548, "_spawnBobble") == _o4550 then
          _o4548._spawnBobble = _o4549
        end
      end
      _o4550 = newcclosure(function(_o4551, ...)
        if not NonomyLibrary:ReturnFeatures()["Enable_Instant_Cast"].State then
          return _o4549(_o4551, ...)
        end
        local _o4552
        pcall(function()
          _o4552 = GPOLibrary:GetFishingCastCFrame(NonomyLibrary:ReturnFeatures()["Instant_Cast_Distance"]:GetValue())
          if not _o4552 then
            return
          end
          getrenv()._G.MouseCF = _o4552
        end)
        local _o4553, _o4554 = pcall(_o4549, _o4551, ...)
        if not _o4553 then
          return
        end
        if _o4552 then
          pcall(GPOLibrary.SnapBobbleToCast, GPOLibrary, _o4551, _o4552)
        end
        return _o4554
      end)
      _o4548._spawnBobble = _o4550
    end)
  end}, "WriteHere")
  Sections[_o4504]:Slider({Name = "Instant Cast Distance", DisplayMethod = "Tenths", Minimum = 1, Maximum = 150, Default = 5, Callback = function(_o4555)
  end}, "WriteHere")
  Sections[_o4504]:Divider()
  Sections[_o4504]:Toggle({Name = "Enable Equip Rod", KeybindEnabled = true, Default = false, Callback = function(_o4556)
    if not _o4556 then
      Utility:KillMaidInstance("AutoEquipRod")
      return
    end
    Maid.AutoEquipRod = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Equip_Rod"].State and task.wait() do
        pcall(function()
          local _o4557, _o4558 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacter()
          if not _o4558 or Maid.MerchantTrip and coroutine.status(Maid.MerchantTrip) ~= "dead" then
            task.wait()
            return
          end
          local _o4559 = _o4558:FindFirstChildWhichIsA("Tool")
          if not _o4559 or not _o4559.Name:match("Rod") then
            local _o4560 = GPOLibrary:GetRodFromBackpack()
            if _o4560 then
              Utility:GetHumanoid():EquipTool(_o4560)
            end
          end
          task.wait(_o4557["Auto_Equip_Delay"]:GetValue())
        end)
      end
    end)
  end}, "WriteHere")
  Sections[_o4504]:Slider({Name = "Auto Equip Delay", DisplayMethod = "Round", Minimum = 1, Maximum = 15, Default = 1, Callback = function(_o4561)
  end}, "WriteHere")
  Sections[_o4504]:Divider()
  Sections[_o4504]:Toggle({Name = "Enable Auto Buy Bait", KeybindEnabled = true, Default = false, Callback = function(_o4562)
    if not _o4562 then
      Utility:KillMaidInstance("AutoBuyBait")
      return
    end
    Maid.AutoBuyBait = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Buy_Bait"].State and task.wait() do
        pcall(function()
          GPOLibrary:BuyBait("Common Fish Bait", 1)
          task.wait(NonomyLibrary:ReturnFeatures()["Auto_Buy_Interval"]:GetValue())
        end)
      end
    end)
  end}, "Auto_Buy_Bait")
  Sections[_o4504]:Toggle({Name = "Enable Auto Craft Bait", KeybindEnabled = true, Default = false, Callback = function(_o4563)
    if not _o4563 then
      Utility:KillMaidInstance("AutoCraftBait")
      return
    end
    Maid.AutoCraftBait = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Craft_Bait"].State and task.wait() do
        pcall(function()
          local _o4564 = NonomyLibrary:ReturnFeatures()
          local _o4565, _o4566 = _o4564["Bait_Craft_Choices"]:GetSelected(), _o4564["Bait_Choices"]:GetSelected()
          if typeof(_o4566) ~= "table" then
            _o4566 = {_o4566}
          end
          if _o4564["Only_Craft_When_Empty"].State then
            local _o4567 = 0
            for _o4568, _o4569 in ipairs(_o4566) do
              _o4567 = _o4567 + GPOLibrary:GetItemCount(_o4569)
            end
            if _o4567 > 0 then
              task.wait(1)
              return
            end
          end
          if typeof(_o4565) ~= "table" then
            _o4565 = {_o4565}
          end
          for _o4570, _o4571 in pairs(_o4565) do
            GPOLibrary:CraftBaitFromInventory(_o4571)
            task.wait(_o4564["Auto_Craft_Interval"]:GetValue())
          end
        end)
      end
    end)
  end}, "Auto_Craft_Bait")
  Sections[_o4504]:CheckBox({Name = "Only Craft When Empty", Default = false, Callback = function(_o4572)
  end}, "WriteHere")
  Sections[_o4504]:Slider({Name = "Auto Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 300, Default = 5, Callback = function(_o4573)
  end}, "WriteHere")
  Sections[_o4504]:Slider({Name = "Auto Craft Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 300, Default = 5, Callback = function(_o4574)
  end}, "WriteHere")
  Sections[_o4504]:Dropdown({Name = "Bait Craft Choices", Search = true, Multi = true, Required = true, Options = {"Common", "Rare", "Legendary"}, Default = 1, Callback = function(_o4575)
  end}, "WriteHere")
  Sections[_o4504]:Divider()
  Sections[_o4504]:Toggle({Name = "Enable Auto Sell Fish", KeybindEnabled = true, Default = false, Callback = function(_o4576)
    if not _o4576 then
      Utility:KillMaidInstance("AutoSellFish")
      return
    end
    Maid.AutoSellFish = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["FishAutoSellEnabled"].State and task.wait(1) do
        pcall(function()
          local _o4577 = NonomyLibrary:ReturnFeatures()
          local _o4578 = _o4577["Fish_Sell_Choices"]:GetSelected()
          if _o4577["Only_Sell_When_Max"].State then
            for _o4579, _o4580 in pairs(typeof(_o4578) == "table" and _o4578 or {_o4578}) do
              local _o4581 = GPOLibrary:GetFishMax(_o4580)
              if _o4581 and GPOLibrary:GetItemCount(_o4580) >= _o4581 then
                GPOLibrary:SellFish(_o4580, true)
              end
            end
            return
          end
          if typeof(_o4578) == "string" then
            GPOLibrary:SellFish(_o4578, false)
          else
            for _o4582, _o4583 in pairs(_o4578) do
              GPOLibrary:SellFish(_o4583, true)
            end
          end
          task.wait(_o4577["Auto_Sell_Interval"]:GetValue())
        end)
      end
    end)
  end}, "FishAutoSellEnabled")
  Sections[_o4504]:CheckBox({Name = "Only Sell When Max", Default = false, Callback = function(_o4584)
  end}, "WriteHere")
  Sections[_o4504]:Slider({Name = "Auto Sell Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 300, Default = 5, Callback = function(_o4585)
  end}, "WriteHere")
  Sections[_o4504]:Dropdown({Name = "Fish Sell Choices", Search = true, Multi = true, Required = false, Options = GPOLibrary:GetFishTable("All", true), Default = {}, Callback = function(_o4586)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Auto Progress.lua"] = function(...)
  local _o4587 = "Auto Progress"
  Sections[_o4587]:Toggle({Name = "Enable Auto Progress", KeybindEnabled = true, Default = false, Callback = function(_o4588)
    if not _o4588 then
      Utility:KillMaidInstance("AutoProgress")
      Utility:LoadAddon("UniversalAddon").CancelTeleport()
      local _o4589 = NonomyLibrary:ReturnFeatures()
      for _o4590, _o4591 in ipairs({"Enable_Level_Farming", "Learn_Geppo", "Learn_Armament_Haki", "Unlock_Second_Sea", "Enable_Auto_Fish", "Enable_Equip_Rod"}) do
        if _o4589[_o4591] and _o4589[_o4591].State then
          _o4589[_o4591]:UpdateState(false, true)
        end
      end
      return
    end
    Maid.AutoProgress = task.spawn(function()
      local _o4592, _o4593, _o4594, _o4595, _o4596, _o4597, _o4598, _o4599 = NonomyLibrary:ReturnFeatures(), Utility:LoadAddon("UniversalAddon"), GPOLibrary.PeliFishing, {}, nil, false, 0, 0
      while _o4592["Enable_Auto_Progress"].State do
        local _o4600 = false
        repeat
          if not GPOLibrary:IsUserDataReady() then
            task.wait(1)
            _o4600 = true
            break
          end
          local _o4601, _o4602, _o4603 = GPOLibrary:ReturnUserData().Stats, nil, nil
          if _o4596 and not _o4592[_o4596.Flag].State then
            if GPOLibrary:IsProgressQuestReady(_o4596.Name) then
              _o4595[_o4596.Name] = os.clock() + _o4592["Retry_Delay"]:GetValue()
            end
            _o4596 = nil
          end
          if not _o4596 then
            for _o4604, _o4605 in ipairs(GPOLibrary.ProgressQuests) do
              if _o4592[_o4605.Flag].State then
                _o4596 = _o4605
                break
              end
              if _o4592["Progress_Quests"]:GetOptions()[_o4605.Name] and os.clock() >= (_o4595[_o4605.Name] or 0) then
                if GPOLibrary:IsProgressQuestReady(_o4605.Name) then
                  _o4602 = _o4605
                  break
                end
                if _o4592["Farm_Needed_Peli"].State and GPOLibrary:GetProgressQuestCost(_o4605.Name) then
                  _o4603 = GPOLibrary:GetProgressQuestCost(_o4605.Name)
                  break
                end
              end
            end
          end
          local _o4606, _o4607 = _o4603 and not GPOLibrary:HasRod(), _o4603 and GPOLibrary:GetItemCount(_o4594.Bait) <= 0
          if _o4606 and _o4601.Peli.Value < _o4594.RodPrice or _o4607 and _o4601.Peli.Value < _o4594.BaitPrice + (_o4606 and _o4594.RodPrice or 0) then
            _o4603 = nil
          end
          if _o4597 and not _o4603 then
            _o4597 = false
            for _o4608, _o4609 in ipairs({"Enable_Auto_Fish", "Enable_Equip_Rod"}) do
              if _o4592[_o4609].State then
                _o4592[_o4609]:UpdateState(false, true)
              end
            end
            if Utility:GetHumanoid() then
              Utility:GetHumanoid():UnequipTools()
            end
          end
          if _o4602 or _o4603 then
            for _o4610, _o4611 in ipairs({"Enable_Level_Farming", "Enable_Farm_Nearest", "Enable_Nearest_Quest"}) do
              if _o4592[_o4611].State then
                _o4592[_o4611]:UpdateState(false, true)
              end
            end
          end
          if _o4602 then
            Utility:Notify("Auto Progress", "Pausing level farming to do " .. _o4602.Name .. ".", 5)
            _o4596 = _o4602
            _o4592[_o4602.Flag]:UpdateState(true, true)
          elseif _o4603 then
            local _o4612 = Utility:GetHumanoidRootPart()
            if not _o4597 then
              _o4597 = true
              Utility:Notify("Auto Progress", "Fishing at Shells Town until you have " .. _o4603 .. " Peli.", 5)
            end
            if not _o4612 or _o4612.Anchored then
              task.wait(1)
              _o4600 = true
              break
            end
            if _o4606 or _o4607 then
              if _o4592["Enable_Auto_Fish"].State then
                _o4592["Enable_Auto_Fish"]:UpdateState(false, true)
              end
              if (_o4594.Shop - _o4612.Position).Magnitude > 8 then
                _o4593.TeleportToPosition(_o4594.Shop)
              elseif _o4606 then
                GPOLibrary:BuyBait(_o4594.Rod, 1)
              else
                GPOLibrary:BuyBait(_o4594.Bait, math.min(_o4592["Bait_Amount"]:GetValue(), math.floor((_o4601.Peli.Value - (_o4606 and _o4594.RodPrice or 0)) / _o4594.BaitPrice)))
              end
            elseif (_o4594.Dock - _o4612.Position).Magnitude > 12 then
              if _o4592["Enable_Auto_Fish"].State then
                _o4592["Enable_Auto_Fish"]:UpdateState(false, true)
              end
              _o4593.TeleportToPosition(_o4594.Dock)
            elseif not GPOLibrary:IsRodInBackpack() then
              if _o4592["Enable_Auto_Fish"].State then
                _o4592["Enable_Auto_Fish"]:UpdateState(false, true)
              end
              if os.clock() - _o4599 > 10 then
                _o4599 = os.clock()
                GPOLibrary:EquipInventoryItem(_o4594.Rod)
              end
            else
              for _o4613, _o4614 in ipairs({"Enable_Equip_Rod", "Enable_Auto_Fish"}) do
                if not _o4592[_o4614].State then
                  _o4592[_o4614]:UpdateState(true, true)
                end
              end
              if os.clock() - _o4598 > 30 then
                _o4598 = os.clock()
                for _o4615, _o4616 in ipairs(GPOLibrary:GetOwnedFish()) do
                  GPOLibrary:SellFish(_o4616, true)
                  task.wait(0.5)
                end
              end
            end
          elseif not _o4596 and not _o4592["Enable_Level_Farming"].State then
            _o4592["Enable_Level_Farming"]:UpdateState(true, true)
          end
          task.wait(2)
          _o4600 = true
        until true
        if not _o4600 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4587]:Slider({Name = "Retry Delay", DisplayMethod = "Round", Minimum = 30, Maximum = 900, Default = 300, Callback = function(_o4617)
  end}, "WriteHere")
  Sections[_o4587]:Dropdown({Name = "Progress Quests", Search = true, Multi = true, Required = true, Options = {"Geppo", "Armament Haki", "Second Sea"}, Default = {"Geppo", "Armament Haki", "Second Sea"}, Callback = function(_o4618)
  end}, "WriteHere")
  Sections[_o4587]:Divider()
  Sections[_o4587]:CheckBox({Name = "Farm Needed Peli", Default = false, Callback = function(_o4619)
  end}, "WriteHere")
  Sections[_o4587]:Slider({Name = "Bait Amount", DisplayMethod = "Round", Minimum = 1, Maximum = 100, Default = 20, Callback = function(_o4620)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Auto Stat.lua"] = function(...)
  local _o4621 = "Auto Stat"
  Sections[_o4621]:Toggle({Name = "Enable Auto Allocate Stats", Default = false, KeybindEnabled = true, Callback = function(_o4622)
    if not _o4622 then
      Utility:KillMaidInstance("AutoAllocateStats")
      return
    end
    Maid.AutoAllocateStats = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Allocate_Stats"].State do
        local _o4623 = false
        repeat
          local _o4624 = GPOLibrary:ReturnUserData()
          local _o4625 = _o4624 and _o4624:FindFirstChild("Stats")
          local _o4626, _o4627, _o4628 = _o4625 and _o4625:FindFirstChild("FightingStyle"), _o4625 and _o4625:FindFirstChild("DF"), _o4625 and _o4625:FindFirstChild("SkillPoints")
          if not _o4626 or not _o4627 or not _o4628 then
            task.wait(1)
            _o4623 = true
            break
          end
          local _o4629, _o4630, _o4631, _o4632 = _o4626.Value ~= "", _o4627.Value ~= "", _o4628.Value, false
          for _o4633, _o4634 in ipairs(GPOLibrary.StatAllocationOrder) do
            local _o4635 = false
            repeat
              if not NonomyLibrary:ReturnFeatures()["Auto_Allocate_Stats"].State then
                return
              end
              if _o4631 <= 0 then
                break
              end
              if _o4634.RequiresFightingStyle and not _o4629 then
                _o4635 = true
                break
              end
              if _o4634.RequiresDevilFruit and not _o4630 then
                _o4635 = true
                break
              end
              local _o4636 = tonumber(NonomyLibrary:ReturnFeatures()[_o4634.Flag]:GetInput()) or 0
              if _o4636 <= 0 then
                _o4635 = true
                break
              end
              local _o4637 = _o4625:FindFirstChild(_o4634.Type)
              if not _o4637 then
                _o4635 = true
                break
              end
              local _o4638 = _o4636 - _o4637.Value
              if _o4638 <= 0 then
                _o4635 = true
                break
              end
              local _o4639 = math.min(_o4638, _o4631)
              Services.ReplicatedStorage.Events.stats:FireServer(_o4634.Type, nil, _o4639)
              _o4631 = _o4631 - _o4639
              _o4632 = true
              task.wait(0.20000000000000001)
              _o4635 = true
            until true
            if not _o4635 then
              break
            end
          end
          if not _o4632 then
            task.wait(1)
          end
          _o4623 = true
        until true
        if not _o4623 then
          break
        end
      end
    end)
  end}, "Auto_Allocate_Stats")
  Sections[_o4621]:Divider()
  Sections[_o4621]:Label({Text = "Amounts are target totals, not points to add. Leave 0 to skip a stat."})
  Sections[_o4621]:Input({Name = "Strength Amount", Default = "0", Placeholder = "0", AcceptedCharacters = "Numeric", Callback = function(_o4640)
  end})
  Sections[_o4621]:Input({Name = "Defense Amount", Default = "0", Placeholder = "0", AcceptedCharacters = "Numeric", Callback = function(_o4641)
  end})
  Sections[_o4621]:Input({Name = "Stamina Amount", Default = "0", Placeholder = "0", AcceptedCharacters = "Numeric", Callback = function(_o4642)
  end})
  Sections[_o4621]:Input({Name = "Sword Mastery Amount", Default = "0", Placeholder = "0", AcceptedCharacters = "Numeric", Callback = function(_o4643)
  end})
  Sections[_o4621]:Input({Name = "Gun Mastery Amount", Default = "0", Placeholder = "0", AcceptedCharacters = "Numeric", Callback = function(_o4644)
  end})
  Sections[_o4621]:Input({Name = "Fighting Style Mastery Amount", Default = "0", Placeholder = "0", AcceptedCharacters = "Numeric", Callback = function(_o4645)
  end})
  Sections[_o4621]:Input({Name = "Devil Fruit Mastery Amount", Default = "0", Placeholder = "0", AcceptedCharacters = "Numeric", Callback = function(_o4646)
  end})
end
_o4021["Games/Grand Piece Online/Features/Automate Levels.lua"] = function(...)
  local _o4647 = "Automate Levels"
  Sections[_o4647]:SubLabel({Name = "Note: This may be unstable and can disconnect you often. It's recommended you use Nearest instead."})
  Sections[_o4647]:Toggle({Name = "Enable Level Farming", KeybindEnabled = true, Default = false, Callback = function(_o4648)
    if not _o4648 then
      Utility:KillMaidInstance("AutoFarmLevels")
      return
    end
    for _o4649, _o4650 in ipairs({"Enable_Farm_Nearest", "Enable_Nearest_Quest", "Learn_Armament_Haki"}) do
      if NonomyLibrary:ReturnFeatures()[_o4650].State then
        NonomyLibrary:ReturnFeatures()[_o4650]:UpdateState(false, true)
      end
    end
    local _o4651 = GPOLibrary:GetBestWeaponType()
    if _o4651 then
      NonomyLibrary:ReturnFeatures()["AutomateLevels_Weapon_Choice"]:UpdateSelection(_o4651)
    end
    Maid.AutoFarmLevels = AutoFarmLibrary.Initialize({EnableQuestGate = true, AggroChain = true, AttackTickRate = 0.029999999999999999, AttackRange = 20}, Utility:LoadAddon("AutoFarmAddon"))
    Maid.AutoFarmLevels.Start()
  end}, "WriteHere")
  Sections[_o4647]:Toggle({Name = "Enable Farm Nearest", KeybindEnabled = true, Default = false, Callback = function(_o4652)
    if not _o4652 then
      Utility:KillMaidInstance("FarmNearest")
      return
    end
    for _o4653, _o4654 in ipairs({"Enable_Level_Farming", "Enable_Nearest_Quest", "Learn_Armament_Haki"}) do
      if NonomyLibrary:ReturnFeatures()[_o4654].State then
        NonomyLibrary:ReturnFeatures()[_o4654]:UpdateState(false, true)
      end
    end
    local _o4655 = GPOLibrary:GetBestWeaponType()
    if _o4655 then
      NonomyLibrary:ReturnFeatures()["AutomateLevels_Weapon_Choice"]:UpdateSelection(_o4655)
    end
    Maid.FarmNearest = AutoFarmLibrary.Initialize({EnableQuestGate = false, AttackTickRate = 0.029999999999999999, AttackRange = 20}, Utility:LoadAddon("AutoFarmAddon"))
    Maid.FarmNearest.Start()
  end}, "WriteHere")
  Sections[_o4647]:Toggle({Name = "Enable Nearest Quest", KeybindEnabled = true, Default = false, Callback = function(_o4656)
    if not _o4656 then
      Utility:KillMaidInstance("NearestQuest")
      return
    end
    for _o4657, _o4658 in ipairs({"Enable_Level_Farming", "Enable_Farm_Nearest", "Learn_Armament_Haki"}) do
      if NonomyLibrary:ReturnFeatures()[_o4658].State then
        NonomyLibrary:ReturnFeatures()[_o4658]:UpdateState(false, true)
      end
    end
    local _o4659 = GPOLibrary:GetBestWeaponType()
    if _o4659 then
      NonomyLibrary:ReturnFeatures()["AutomateLevels_Weapon_Choice"]:UpdateSelection(_o4659)
    end
    Maid.NearestQuest = AutoFarmLibrary.Initialize({EnableQuestGate = true, NearestQuest = true, AggroChain = true, AttackTickRate = 0.029999999999999999, AttackRange = 20}, Utility:LoadAddon("AutoFarmAddon"))
    Maid.NearestQuest.Start()
  end}, "WriteHere")
  Sections[_o4647]:CheckBox({Name = "Lock Nearest Quest", Default = false, Callback = function(_o4660)
  end}, "WriteHere")
  Sections[_o4647]:CheckBox({Name = "Set Spawn", Default = true, Callback = function(_o4661)
  end}, "WriteHere")
  Sections[_o4647]:SubLabel({Name = "Note: Sticks to the quest picked when you started, even if another one gets closer."})
  Sections[_o4647]:Divider()
  Sections[_o4647]:CheckBox({Name = "Include Boss Quests", Default = false, Callback = function(_o4662)
  end}, "WriteHere")
  Sections[_o4647]:Slider({Name = "Max Boss Wait", DisplayMethod = "Round", Minimum = 10, Maximum = 600, Default = 60, Callback = function(_o4663)
  end}, "WriteHere")
  Sections[_o4647]:Divider()
  Sections[_o4647]:CheckBox({Name = "Chain Enemies", Default = true, Callback = function(_o4664)
  end}, "Chain_Aggro")
  Sections[_o4647]:CheckBox({Name = "Prioritize Ranged Enemies", Default = true, Callback = function(_o4665)
  end}, "WriteHere")
  Sections[_o4647]:Slider({Name = "Enemy Range", DisplayMethod = "Round", Minimum = 20, Maximum = 300, Default = 150, Callback = function(_o4666)
  end}, "Aggro_Range")
  Sections[_o4647]:Slider({Name = "Max Chain", DisplayMethod = "Round", Minimum = 1, Maximum = 20, Default = 6, Callback = function(_o4667)
  end}, "Max_Aggro")
  Sections[_o4647]:Divider()
  Sections[_o4647]:Slider({Name = "Farming Speed", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 100, Default = 50, Callback = function(_o4668)
  end}, "WriteHere")
  Sections[_o4647]:Dropdown({Name = "Weapon Choice", Search = true, Multi = false, Required = true, Options = {"Melee", "Weapon", "Devil Fruit", "Gun"}, Default = 1, Callback = function(_o4669)
  end}, "AutomateLevels_Weapon_Choice")
  Sections[_o4647]:Divider()
  Sections[_o4647]:Dropdown({Name = "Target Settings", Search = true, Multi = true, Required = true, Options = {"Regular", "Bosses"}, Default = {"Regular"}, Callback = function(_o4670)
  end}, "WriteHere")
  Sections[_o4647]:Divider()
  Sections[_o4647]:CheckBox({Name = "Orientate Enemy", Default = false, Callback = function(_o4671)
  end}, "WriteHere")
  Sections[_o4647]:CheckBox({Name = "Knock Towards Spawn", Default = true, Callback = function(_o4672)
  end}, "WriteHere")
  Sections[_o4647]:Slider({Name = "X-Offset", DisplayMethod = "Tenths", Minimum = -10, Maximum = 10, Default = 0, Callback = function(_o4673)
  end}, "WriteHere")
  Sections[_o4647]:Slider({Name = "Y-Offset", DisplayMethod = "Tenths", Minimum = 0, Maximum = 15, Default = 7, Callback = function(_o4674)
  end}, "WriteHere")
  Sections[_o4647]:Slider({Name = "Z-Offset", DisplayMethod = "Tenths", Minimum = -10, Maximum = 10, Default = 0, Callback = function(_o4675)
  end}, "WriteHere")
  Sections[_o4647]:Divider()
  Sections[_o4647]:CheckBox({Name = "Retreat", Default = true, Callback = function(_o4676)
  end}, "WriteHere")
  Sections[_o4647]:Slider({Name = "Retreat Height", DisplayMethod = "Round", Minimum = 5, Maximum = 50, Default = 15, Callback = function(_o4677)
  end}, "WriteHere")
  Sections[_o4647]:Divider()
  Sections[_o4647]:Toggle({Name = "Enable Skill Usage", KeybindEnabled = true, Default = false, Callback = function(_o4678)
    if not _o4678 then
      Utility:KillMaidInstance("AutomateLevelsSkills")
      return
    end
    Maid.AutomateLevelsSkills = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["AutomateLevels_Use_Skills"].State do
        local _o4679 = false
        repeat
          local _o4680 = NonomyLibrary:ReturnFeatures()
          local _o4681 = _o4680["Enable_Level_Farming"].State or _o4680["Enable_Nearest_Quest"].State or _o4680["Enable_Farm_Nearest"].State or _o4680["Learn_Armament_Haki"].State
          if not _o4681 then
            task.wait(0.25)
            _o4679 = true
            break
          end
          if tick() - (Maid.LastAttackTime or 0) > 0.75 then
            task.wait(0.25)
            _o4679 = true
            break
          end
          local _o4682 = _o4680["AutomateLevels_Skill_Choices"]:GetSelected()
          if typeof(_o4682) ~= "table" then
            _o4682 = {_o4682}
          end
          local _o4683, _o4684 = _o4680["Skill_Hold"]:GetValue(), _o4680["Skill_Delay"]:GetValue()
          for _o4685, _o4686 in pairs(_o4682) do
            if tick() - (Maid.LastAttackTime or 0) > 0.75 then
              break
            end
            Utility:SendKey(_o4686, _o4683)
            task.wait(_o4684)
          end
          task.wait()
          _o4679 = true
        until true
        if not _o4679 then
          break
        end
      end
    end)
  end}, "AutomateLevels_Use_Skills")
  Sections[_o4647]:Slider({Name = "Skill Hold", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 3, Callback = function(_o4687)
  end}, "WriteHere")
  Sections[_o4647]:Slider({Name = "Skill Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 3, Callback = function(_o4688)
  end}, "WriteHere")
  Sections[_o4647]:Dropdown({Name = "Skill Choices", Search = true, Multi = true, Required = true, Options = {"E", "R", "Z", "X", "C", "V"}, Default = {"E", "R", "Z", "X", "C", "V"}, Callback = function(_o4689)
  end}, "AutomateLevels_Skill_Choices")
end
_o4021["Games/Grand Piece Online/Features/Baal Farm.lua"] = function(...)
  local _o4690 = "Baal Farm"
  Sections[_o4690]:Toggle({Name = "Enable Baal Farm", KeybindEnabled = true, Default = false, Callback = function(_o4691)
    if not _o4691 then
      Utility:KillMaidInstance("BaalFarm")
      Utility:KillMaidInstance("BaalFarmFloat")
      Utility:KillMaidInstance("BaalFarmInvite")
      Utility:KillMaidInstance("BaalFarmGrounded")
      Utility:KillMaidInstance("BaalFarmBypass")
      Utility:KillMaidInstance("BaalFarmRoar")
      Utility:KillMaidInstance("BaalFarmAim")
      Utility:KillMaidInstance("BaalFarmKeys")
      Utility:KillMaidInstance("BaalFarmFace")
      Utility:LoadAddon("UniversalAddon").CancelTeleport()
      GPOLibrary:SetBlockHeld(false)
      return
    end
    local _o4692, _o4693, _o4694 = NonomyLibrary:ReturnFeatures(), Utility:LoadAddon("UniversalAddon"), GPOLibrary.TrueBaal
    local _o4695 = _o4692["Enable_Movement_Bypass"]
    if _o4695 and not _o4695.State then
      _o4695:UpdateState(true, true)
      Maid.BaalFarmBypass = function()
        if _o4695.State then
          _o4695:UpdateState(false, true)
        end
      end
    end
    local function _o4696(_o4697)
      if not GPOLibrary:IsBaalInvite(_o4697) then
        return
      end
      task.wait(1)
      local _o4698 = os.clock()
      while _o4697.Parent and _o4692["Enable_Baal_Farm"].State and _o4692["Accept_Hell_Invite"].State and os.clock() - _o4698 < 45 do
        local _o4699 = Utility:GetHumanoidRootPart()
        if _o4699 and GPOLibrary:IsInHell(_o4699.Position) then
          return
        end
        _o4693.CancelTeleport()
        _o4697:FireServer()
        task.wait(2)
      end
    end
    Maid.BaalFarmInvite = Services.ReplicatedStorage.Events.ChildAdded:Connect(_o4696)
    local _o4700, _o4701 = {}, 0
    for _o4702, _o4703 in pairs(_o4694.DangerMoves) do
      local _o4704 = GPOLibrary:GetBaalMoveModule(_o4702)
      local _o4705 = _o4704 and _o4704.start
      if _o4705 then
        _o4704.start = function(_o4706, _o4707, _o4708, _o4709, ...)
          if _o4708 ~= "stop" and type(_o4709) == "table" then
            local _o4710 = _o4709.timestamp and _o4709.duration and _o4709.timestamp + (_o4709.delay or 0) + _o4709.duration - Services.Workspace:GetServerTimeNow() or 0
            _o4701 = math.max(_o4701, os.clock() + math.max(_o4710, _o4703) + _o4694.RoarPadding)
          end
          return _o4705(_o4706, _o4707, _o4708, _o4709, ...)
        end
        _o4700[_o4704] = _o4705
      end
    end
    Maid.BaalFarmRoar = function()
      for _o4711, _o4712 in pairs(_o4700) do
        _o4711.start = _o4712
      end
    end
    local _o4713 = GPOLibrary:GetSkillBase()
    local _o4714, _o4715, _o4716 = _o4713 and _o4713.GetMouseCFrame, _o4713 and _o4713.GetMousePosition, nil
    if _o4714 and _o4715 then
      _o4713.GetMouseCFrame = function(_o4717, ...)
        if _o4716 and _o4716.Parent then
          return CFrame.new(_o4716.Position)
        end
        return _o4714(_o4717, ...)
      end
      _o4713.GetMousePosition = function(_o4718, ...)
        if _o4716 and _o4716.Parent then
          return _o4716.Position
        end
        return _o4715(_o4718, ...)
      end
      Maid.BaalFarmAim = function()
        _o4713.GetMouseCFrame = _o4714
        _o4713.GetMousePosition = _o4715
      end
    end
    local _o4719, _o4720 = {}, getrenv()._G.keysetup
    local _o4721 = type(_o4720) == "table" and _o4720.setup
    if type(_o4721) == "function" then
      _o4720.setup = function(_o4722, _o4723, _o4724, ...)
        if type(_o4723) == "string" then
          _o4719[_o4723] = GPOLibrary:ReadSkillKeys(_o4724)
        end
        return _o4721(_o4722, _o4723, _o4724, ...)
      end
      Maid.BaalFarmKeys = function()
        _o4720.setup = _o4721
      end
    end
    Maid.BaalFarmFace = Services.RunService.Heartbeat:Connect(function()
      local _o4725 = _o4716 and _o4716.Parent and Utility:GetHumanoidRootPart()
      if _o4725 then
        GPOLibrary:FaceEnemy(_o4725, _o4716.Position)
      end
    end)
    Maid.BaalFarm = task.spawn(function()
      local _o4726, _o4727, _o4728, _o4729, _o4730, _o4731, _o4732 = {CurrentPunch = 1}, nil, 0, Vector3.zero, os.clock(), false, {}
      while _o4692["Enable_Baal_Farm"].State do
        local _o4733 = false
        repeat
          local _o4734 = Utility:GetCharacterTimeout()
          local _o4735, _o4736 = _o4734 and _o4734:FindFirstChild("HumanoidRootPart"), _o4734 and _o4734:FindFirstChildOfClass("Humanoid")
          if not _o4735 or not _o4736 or _o4736.Health <= 0 then
            Utility:KillMaidInstance("BaalFarmFloat")
            task.wait(1)
            _o4733 = true
            break
          end
          if _o4734 ~= _o4727 then
            _o4727 = _o4734
            Maid.BaalFarmGrounded = _o4734:GetAttributeChangedSignal("Grounded"):Connect(function()
              if _o4734:GetAttribute("Grounded") ~= nil then
                _o4693.CancelTeleport()
                Utility:KillMaidInstance("BaalFarmFloat")
              end
            end)
          end
          if _o4695 and not _o4695.State then
            _o4695:UpdateState(true, true)
          end
          local _o4737, _o4738 = GPOLibrary:GetTrueBaal(), GPOLibrary:IsInHell(_o4735.Position)
          local _o4739 = _o4738 and GPOLibrary:IsEnemyAlive(_o4737) == true or not _o4738 and (_o4737 ~= nil or GPOLibrary:IsHellPortalOpen())
          if not _o4739 then
            Utility:KillMaidInstance("BaalFarmFloat")
            GPOLibrary:SetBlockHeld(false)
            task.wait(0.5)
            _o4733 = true
            break
          end
          if not _o4738 then
            local _o4740 = _o4692["Return_Through_Portal"].State and not (_o4692["Accept_Hell_Invite"].State and GPOLibrary:HasBaalInvite()) and GPOLibrary:GetHellPortal()
            Utility:KillMaidInstance("BaalFarmFloat")
            if _o4740 and _o4734:GetAttribute("Grounded") == nil then
              local _o4741 = _o4740.Position + _o4740.CFrame.LookVector * _o4694.PortalOffset
              if (_o4735.Position - _o4741).Magnitude > _o4694.PortalReach then
                _o4693.TeleportToPosition(_o4741)
              else
                _o4735.CFrame = _o4740.CFrame
                if firetouchinterest then
                  firetouchinterest(_o4735, _o4740, 0)
                  task.wait()
                  firetouchinterest(_o4735, _o4740, 1)
                end
              end
            end
            task.wait(0.5)
            _o4733 = true
            break
          end
          if not GPOLibrary:IsEnemyAlive(_o4737) then
            Utility:KillMaidInstance("BaalFarmFloat")
            GPOLibrary:SetBlockHeld(false)
            task.wait(0.5)
            _o4733 = true
            break
          end
          local _o4742, _o4743, _o4744 = _o4737.HumanoidRootPart, _o4692["Dodge_Margin"]:GetValue(), _o4692["Dodge_Warnings"].State and GPOLibrary:GetBaalWarnings() or {}
          if _o4734:GetAttribute("Grounded") ~= nil then
            Utility:KillMaidInstance("BaalFarmFloat")
            local _o4745 = GPOLibrary:GetEscapePosition(_o4735.Position, _o4744, _o4743)
            if _o4745 then
              _o4736:MoveTo(_o4745)
            end
            GPOLibrary:FaceEnemy(_o4735, _o4742.Position)
            GPOLibrary:SetBlockHeld(_o4692["Block_While_Grounded"].State)
            task.wait()
            _o4733 = true
            break
          end
          GPOLibrary:SetBlockHeld(false)
          if os.clock() < _o4701 then
            local _o4746 = GPOLibrary:GetBaalEscapeDirection(_o4735.Position, _o4742.Position)
            _o4693.CancelTeleport()
            Maid.BaalFarmFloat = Maid.BaalFarmFloat or GPOLibrary:CreateFloat()
            GPOLibrary:SteerFloatTowards(Maid.BaalFarmFloat, _o4735, _o4746 and _o4735.Position + _o4746 * 50 or _o4735.Position, _o4694.RoarSpeed, 1)
            task.wait()
            _o4733 = true
            break
          end
          local _o4747, _o4748 = GPOLibrary:GetBaalFloor(_o4742, _o4734), GPOLibrary:GetHealthPercent()
          if _o4692["Retreat_When_Low"].State and _o4748 < _o4692["Retreat_Health"]:GetValue() then
            _o4731 = true
          elseif _o4748 >= _o4694.RecoveredHealth then
            _o4731 = false
          end
          local _o4749 = _o4731 and _o4694.RetreatDistance or GPOLibrary:IsEnemyTargetingUs(_o4737) and _o4694.TargetedDistance or _o4692["Attack_Distance"]:GetValue()
          local _o4750 = GPOLibrary:GetBaalStandPosition(_o4742, _o4747, _o4749, _o4692["Hover_Height"]:GetValue(), _o4744, _o4743, _o4735.Position)
          local _o4751 = (_o4750 - _o4735.Position).Magnitude
          if _o4751 > _o4694.StuckGap and (_o4735.Position - _o4729).Magnitude > 2 then
            _o4729, _o4730 = _o4735.Position, os.clock()
          elseif _o4751 <= _o4694.StuckGap then
            _o4730 = os.clock()
          end
          if _o4751 > _o4694.TeleportGap or os.clock() - _o4730 > 1 then
            Utility:KillMaidInstance("BaalFarmFloat")
            _o4693.TeleportToPosition(_o4750)
            _o4730 = os.clock()
            _o4733 = true
            break
          end
          Maid.BaalFarmFloat = Maid.BaalFarmFloat or GPOLibrary:CreateFloat()
          local _o4752 = _o4692["Baal_Weapon"]:GetSelected()
          if GPOLibrary:ReturnCurrentWeaponInfo() ~= _o4752 and os.clock() - _o4728 > 0.5 then
            _o4728 = os.clock()
            GPOLibrary:EquipWeaponType(_o4752)
          end
          GPOLibrary:SteerFloatTowards(Maid.BaalFarmFloat, _o4735, _o4750, _o4694.SteerSpeed, 1)
          GPOLibrary:FaceEnemy(_o4735, _o4742.Position)
          if (_o4742.Position - _o4735.Position).Magnitude <= _o4694.SwingReach then
            local _o4753 = _o4726.CurrentPunch
            GPOLibrary:PerformKillAuraSwing(_o4726, {_o4742})
            local _o4754 = _o4692["Use_Ranged_Skills"].State and _o4753 > 1 and _o4726.CurrentPunch == 1 and GPOLibrary:GetReadyRangedSkills(_o4732, _o4719) or {}
            if #_o4754 > 0 and os.clock() >= _o4701 then
              local _o4755 = getrenv()._G
              local function _o4756()
                local _o4757 = os.clock()
                repeat
                  task.wait()
                until _o4755.canuse ~= false and os.clock() - _o4757 >= _o4694.SkillGap or os.clock() - _o4757 > _o4694.SkillTimeout or os.clock() < _o4701
              end
              Maid.BaalFarmFloat.Velocity = Vector3.zero
              _o4716 = _o4742
              GPOLibrary:EquipWeaponType("Devil Fruit")
              _o4756()
              for _o4758, _o4759 in ipairs(_o4754) do
                if os.clock() < _o4701 then
                  break
                end
                Utility:SendKey(_o4759.Key, _o4759.Hold)
                _o4732[_o4759.Name] = os.clock()
                _o4756()
              end
              _o4716 = nil
              _o4728 = 0
            end
          end
          task.wait()
          _o4733 = true
        until true
        if not _o4733 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4690]:CheckBox({Name = "Accept Hell Invite", Default = true, Callback = function(_o4760)
  end}, "WriteHere")
  Sections[_o4690]:CheckBox({Name = "Return Through Portal", Default = true, Callback = function(_o4761)
  end}, "WriteHere")
  Sections[_o4690]:CheckBox({Name = "Dodge Warnings", Default = true, Callback = function(_o4762)
  end}, "WriteHere")
  Sections[_o4690]:CheckBox({Name = "Block While Grounded", Default = true, Callback = function(_o4763)
  end}, "WriteHere")
  Sections[_o4690]:CheckBox({Name = "Use Ranged Skills", Default = true, Callback = function(_o4764)
  end}, "WriteHere")
  Sections[_o4690]:CheckBox({Name = "Retreat When Low", Default = true, Callback = function(_o4765)
  end}, "WriteHere")
  Sections[_o4690]:Slider({Name = "Attack Distance", DisplayMethod = "Round", Minimum = 40, Maximum = 180, Default = 70, Callback = function(_o4766)
  end}, "WriteHere")
  Sections[_o4690]:Slider({Name = "Hover Height", DisplayMethod = "Round", Minimum = 0, Maximum = 80, Default = 50, Callback = function(_o4767)
  end}, "WriteHere")
  Sections[_o4690]:Slider({Name = "Dodge Margin", DisplayMethod = "Round", Minimum = 0, Maximum = 40, Default = 15, Callback = function(_o4768)
  end}, "WriteHere")
  Sections[_o4690]:Slider({Name = "Retreat Health", DisplayMethod = "Round", Minimum = 10, Maximum = 90, Default = 50, Callback = function(_o4769)
  end}, "WriteHere")
  Sections[_o4690]:Dropdown({Name = "Baal Weapon", Search = true, Multi = false, Required = true, Options = {"Melee", "Weapon", "Devil Fruit", "Gun"}, Default = 2, Callback = function(_o4770)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Battle Royale.lua"] = function(...)
  local _o4771 = "Battle Royale"
  Sections[_o4771]:Divider()
  Sections[_o4771]:Header({Name = "Auto Loot"})
  Sections[_o4771]:Toggle({Name = "Enable Auto Loot", KeybindEnabled = true, Default = false, Callback = function(_o4772)
    if not _o4772 then
      Utility:KillMaidInstance("AutoLoot")
      return
    end
    Maid.AutoLoot = task.spawn(function()
      local _o4773 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Loot"].State do
        local _o4774 = false
        repeat
          task.wait(0.10000000000000001)
          local _o4775 = NonomyLibrary:ReturnFeatures()
          local _o4776, _o4777, _o4778, _o4779, _o4780, _o4781 = _o4775["Loot_Rarities"]:GetOptions(), _o4775["Loot_Types"]:GetOptions(), _o4775["Aura_Range"]:GetValue(), _o4775["Pause_When_Contested"].State, _o4775["Contest_Range"]:GetValue(), Utility:GetHumanoidRootPart()
          if not _o4781 then
            _o4774 = true
            break
          end
          if _o4779 and GPOLibrary:IsPlayerNearPosition(_o4781.Position, _o4780) then
            _o4774 = true
            break
          end
          for _o4782, _o4783 in ipairs(GPOLibrary:GetLootCandidates(_o4778)) do
            local _o4784 = false
            repeat
              if _o4783.Category == "Chests" or _o4783.Distance > _o4783.Reach then
                _o4784 = true
                break
              end
              if _o4773[_o4783.Prompt] and tick() < _o4773[_o4783.Prompt] then
                _o4784 = true
                break
              end
              if not _o4776[_o4783.Rarity] or not _o4777[_o4783.Category] then
                _o4784 = true
                break
              end
              _o4773[_o4783.Prompt] = tick() + 5
              GPOLibrary:HoldProximityPrompt(_o4783.Prompt)
              break
            until true
            if not _o4784 then
              break
            end
          end
          _o4774 = true
        until true
        if not _o4774 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4771]:Slider({Name = "Aura Range", DisplayMethod = "Round", Minimum = 3, Maximum = 15, Default = 15, Callback = function(_o4785)
  end}, "WriteHere")
  Sections[_o4771]:Dropdown({Name = "Loot Rarities", Search = true, Multi = true, Required = true, Options = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical", "Collectable"}, Default = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical", "Collectable"}, Callback = function(_o4786)
  end}, "WriteHere")
  Sections[_o4771]:Dropdown({Name = "Loot Types", Search = true, Multi = true, Required = true, Options = {"Devil Fruits", "Swords", "Guns", "Fighting Styles", "Accessories", "Consumables", "Cosmetics"}, Default = {"Devil Fruits", "Swords", "Guns", "Fighting Styles", "Accessories", "Consumables"}, Callback = function(_o4787)
  end}, "WriteHere")
  Sections[_o4771]:Divider()
  Sections[_o4771]:CheckBox({Name = "Pause When Contested", Default = true, Callback = function(_o4788)
  end}, "WriteHere")
  Sections[_o4771]:Slider({Name = "Contest Range", DisplayMethod = "Round", Minimum = 20, Maximum = 300, Default = 100, Callback = function(_o4789)
  end}, "WriteHere")
  Sections[_o4771]:Divider()
  Sections[_o4771]:Header({Name = "Auto Chests"})
  Sections[_o4771]:Toggle({Name = "Enable Auto Open Chests", KeybindEnabled = true, Default = false, Callback = function(_o4790)
    if not _o4790 then
      Utility:KillMaidInstance("AutoChests")
      return
    end
    Maid.AutoChests = task.spawn(function()
      local _o4791 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Chests"].State do
        task.wait(0.10000000000000001)
        local _o4792 = NonomyLibrary:ReturnFeatures()
        local _o4793, _o4794 = _o4792["Chest_Rarities"]:GetOptions(), _o4792["Chest_Aura_Range"]:GetValue()
        for _o4795, _o4796 in ipairs(GPOLibrary:GetLootCandidates(_o4794)) do
          local _o4797 = false
          repeat
            if _o4796.Category ~= "Chests" or _o4796.Distance > _o4796.Reach then
              _o4797 = true
              break
            end
            if _o4791[_o4796.Prompt] and tick() < _o4791[_o4796.Prompt] then
              _o4797 = true
              break
            end
            if not _o4793[_o4796.Rarity] then
              _o4797 = true
              break
            end
            _o4791[_o4796.Prompt] = tick() + 5
            GPOLibrary:HoldProximityPrompt(_o4796.Prompt)
            break
          until true
          if not _o4797 then
            break
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4771]:Slider({Name = "Chest Aura Range", DisplayMethod = "Round", Minimum = 3, Maximum = 10, Default = 10, Callback = function(_o4798)
  end}, "WriteHere")
  Sections[_o4771]:Dropdown({Name = "Chest Rarities", Search = true, Multi = true, Required = true, Options = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical"}, Default = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical"}, Callback = function(_o4799)
  end}, "WriteHere")
  Sections[_o4771]:Divider()
  Sections[_o4771]:Header({Name = "Auto Drop"})
  Sections[_o4771]:Toggle({Name = "Enable Auto Drop", KeybindEnabled = true, Default = false, Callback = function(_o4800)
    if not _o4800 then
      Utility:KillMaidInstance("AutoDrop")
      return
    end
    Maid.AutoDrop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Drop"].State do
        local _o4801 = false
        repeat
          task.wait(1)
          if not GPOLibrary:IsBattleRoyale() then
            _o4801 = true
            break
          end
          local _o4802 = NonomyLibrary:ReturnFeatures()
          local _o4803, _o4804, _o4805, _o4806, _o4807 = GPOLibrary:GetRarityRank(_o4802["Minimum_Keep_Rarity"]:GetSelected()), _o4802["Keep_Per_Type"]:GetValue(), _o4802["Protected_Types"]:GetOptions(), _o4802["Drop_Delay"]:GetValue(), {}
          for _o4808, _o4809 in ipairs(GPOLibrary:GetInventoryTools()) do
            local _o4810 = false
            repeat
              if _o4805[_o4809.Category] then
                _o4810 = true
                break
              end
              _o4807[_o4809.Type] = _o4807[_o4809.Type] or {}
              table.insert(_o4807[_o4809.Type], _o4809)
              _o4810 = true
            until true
            if not _o4810 then
              break
            end
          end
          local _o4811 = {}
          for _o4812, _o4813 in pairs(_o4807) do
            table.sort(_o4813, function(_o4814, _o4815)
              return _o4814.Rank > _o4815.Rank
            end)
            for _o4816, _o4817 in ipairs(_o4813) do
              if _o4817.Droppable and (_o4816 > _o4804 or _o4817.Rank < _o4803) then
                table.insert(_o4811, _o4817)
              end
            end
          end
          for _o4818, _o4819 in ipairs(_o4811) do
            if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Drop"].State then
              break
            end
            GPOLibrary:DropTool(_o4819.Tool)
            task.wait(_o4806)
          end
          _o4801 = true
        until true
        if not _o4801 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4771]:Slider({Name = "Keep Per Type", DisplayMethod = "Round", Minimum = 1, Maximum = 5, Default = 1, Callback = function(_o4820)
  end}, "WriteHere")
  Sections[_o4771]:Slider({Name = "Drop Delay", DisplayMethod = "Tenths", Minimum = 0.20000000000000001, Maximum = 3, Default = 0.59999999999999998, Callback = function(_o4821)
  end}, "WriteHere")
  Sections[_o4771]:Dropdown({Name = "Minimum Keep Rarity", Search = true, Multi = false, Required = true, Options = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical", "Collectable"}, Default = 3, Callback = function(_o4822)
  end}, "WriteHere")
  Sections[_o4771]:Dropdown({Name = "Protected Types", Search = true, Multi = true, Required = false, Options = {"Chests", "Devil Fruits", "Swords", "Guns", "Fighting Styles", "Accessories", "Consumables", "Cosmetics"}, Default = {"Devil Fruits", "Fighting Styles"}, Callback = function(_o4823)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Candy Shop.lua"] = function(...)
  local _o4824 = "Candy Shop"
  Sections[_o4824]:Toggle({Name = "Enable Auto Spend Candy", KeybindEnabled = true, Default = false, Callback = function(_o4825)
    if not _o4825 then
      Utility:KillMaidInstance("CandyAutoSpend")
      if Maid.CandyShopTrip and coroutine.status(Maid.CandyShopTrip) ~= "dead" then
        Utility:LoadAddon("UniversalAddon").CancelTeleport()
      end
      Utility:KillMaidInstance("CandyShopTrip")
      return
    end
    Maid.CandyAutoSpend = task.spawn(function()
      local _o4826, _o4827, _o4828, _o4829 = Utility:LoadAddon("UniversalAddon"), NonomyLibrary:ReturnFeatures(), GPOLibrary.HalloweenCandy, {}
      local function _o4830()
        return GPOLibrary:GetHalloweenCandy() - _o4827["Candy_Reserve"]:GetValue()
      end
      while _o4827["Enable_Auto_Spend_Candy"].State do
        local _o4831 = false
        repeat
          task.wait(2)
          if Maid.CandyShopTrip and coroutine.status(Maid.CandyShopTrip) ~= "dead" or Maid.MerchantTrip and coroutine.status(Maid.MerchantTrip) ~= "dead" then
            _o4831 = true
            break
          end
          local _o4832, _o4833 = GPOLibrary:GetCandyBag(_o4827["Equip_Bag"]:GetSelected())
          if _o4827["Spend_When_Bag_Full"].State and (not _o4832 or GPOLibrary:GetHalloweenCandy() < _o4833) then
            _o4831 = true
            break
          end
          if _o4827["Enable_Auto_Upgrade_Bag"].State and GPOLibrary:GetNextCandyBag(_o4827["Upgrade_Target"]:GetSelected()) then
            _o4831 = true
            break
          end
          local _o4834, _o4835 = GPOLibrary:GetCandyShoppingList(_o4827["Spend_Choices"]:GetOptions(), _o4827["Spend_Order"]:GetSelected(), _o4829), false
          for _o4836, _o4837 in ipairs(_o4834) do
            if _o4837.Price <= _o4830() then
              _o4835 = true
              break
            end
          end
          if not _o4835 then
            _o4831 = true
            break
          end
          Maid.CandyShopTrip = task.spawn(function()
            local _o4838 = os.clock()
            repeat
              task.wait(0.20000000000000001)
            until not Maid.TeleportTravelFloat and not Maid.HalloweenCandyFloat or os.clock() - _o4838 > 30
            if not _o4826.TeleportToPosition(_o4828.WitchPot + Vector3.new(0, 3, 0)) then
              return
            end
            for _o4839, _o4840 in ipairs(_o4834) do
              while _o4827["Enable_Auto_Spend_Candy"].State and _o4830() >= _o4840.Price and not GPOLibrary:IsHalloweenItemCapped(_o4840.Name) do
                if not GPOLibrary:BuyHalloweenItem(_o4840.Name) then
                  _o4829[_o4840.Name] = os.clock() + 600
                  break
                end
                Utility:Notify("Candy Shop", "Bought " .. _o4840.Name .. ".", 5)
                if _o4827["Enable_Candy_Logging"].State and _o4827["Notify_On_Purchase"].State and Webhook:ValidateInput(_o4827["DiscordWebhookLink"]:GetInput()) then
                  task.spawn(Webhook.SendEventMessage, Webhook, _o4827["DiscordWebhookLink"]:GetInput(), "Alert", {Source = "Grand Piece Online", Title = "Bought " .. _o4840.Name, Message = "Candy Left: " .. GPOLibrary:GetHalloweenCandy(), Type = "Success"})
                end
                task.wait(0.40000000000000002)
              end
            end
          end)
          while Maid.CandyShopTrip and coroutine.status(Maid.CandyShopTrip) ~= "dead" do
            task.wait(0.5)
          end
          _o4831 = true
        until true
        if not _o4831 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4824]:CheckBox({Name = "Spend When Bag Full", Default = true, Callback = function(_o4841)
  end}, "WriteHere")
  Sections[_o4824]:Slider({Name = "Candy Reserve", DisplayMethod = "Round", Minimum = 0, Maximum = 500, Default = 0, Callback = function(_o4842)
  end}, "WriteHere")
  Sections[_o4824]:Dropdown({Name = "Spend Choices", Search = true, Multi = true, Required = false, Options = GPOLibrary.HalloweenCandy.Redeemables, Default = {}, Callback = function(_o4843)
  end}, "WriteHere")
  Sections[_o4824]:Dropdown({Name = "Spend Order", Search = false, Multi = false, Required = true, Options = {"In Order", "Cheapest First", "Priciest First"}, Default = 1, Callback = function(_o4844)
  end}, "WriteHere")
  Sections[_o4824]:Divider()
  Sections[_o4824]:Toggle({Name = "Enable Auto Upgrade Bag", KeybindEnabled = true, Default = false, Callback = function(_o4845)
    if not _o4845 then
      Utility:KillMaidInstance("CandyAutoUpgrade")
      if Maid.CandyShopTrip and coroutine.status(Maid.CandyShopTrip) ~= "dead" then
        Utility:LoadAddon("UniversalAddon").CancelTeleport()
      end
      Utility:KillMaidInstance("CandyShopTrip")
      return
    end
    Maid.CandyAutoUpgrade = task.spawn(function()
      local _o4846, _o4847, _o4848, _o4849 = Utility:LoadAddon("UniversalAddon"), NonomyLibrary:ReturnFeatures(), GPOLibrary.HalloweenCandy, 0
      while _o4847["Enable_Auto_Upgrade_Bag"].State do
        local _o4850 = false
        repeat
          task.wait(2)
          if os.clock() < _o4849 or Maid.CandyShopTrip and coroutine.status(Maid.CandyShopTrip) ~= "dead" or Maid.MerchantTrip and coroutine.status(Maid.MerchantTrip) ~= "dead" or not GPOLibrary:GetNextCandyBag(_o4847["Upgrade_Target"]:GetSelected()) then
            _o4850 = true
            break
          end
          Maid.CandyShopTrip = task.spawn(function()
            local _o4851 = os.clock()
            repeat
              task.wait(0.20000000000000001)
            until not Maid.TeleportTravelFloat and not Maid.HalloweenCandyFloat or os.clock() - _o4851 > 30
            if not _o4846.TeleportToPosition(_o4848.WitchPot + Vector3.new(0, 3, 0)) then
              return
            end
            local _o4852 = GPOLibrary:GetNextCandyBag(_o4847["Upgrade_Target"]:GetSelected())
            while _o4852 and _o4847["Enable_Auto_Upgrade_Bag"].State do
              local _o4853 = GPOLibrary:GetCandyBagTier()
              if not GPOLibrary:BuyHalloweenItem(_o4852) then
                _o4849 = os.clock() + 30
                return
              end
              local _o4854 = os.clock()
              repeat
                task.wait(0.20000000000000001)
              until GPOLibrary:GetCandyBagTier() > _o4853 or os.clock() - _o4854 > 4
              if GPOLibrary:GetCandyBagTier() <= _o4853 then
                _o4849 = os.clock() + 30
                return
              end
              Utility:Notify("Candy Shop", "Upgraded to the " .. _o4852 .. ".", 5)
              if _o4847["Enable_Candy_Logging"].State and _o4847["Notify_On_Upgrade"].State and Webhook:ValidateInput(_o4847["DiscordWebhookLink"]:GetInput()) then
                task.spawn(Webhook.SendEventMessage, Webhook, _o4847["DiscordWebhookLink"]:GetInput(), "Alert", {Source = "Grand Piece Online", Title = "Bag Upgraded", Message = "Now using the " .. _o4852 .. ".", Type = "Success"})
              end
              _o4852 = GPOLibrary:GetNextCandyBag(_o4847["Upgrade_Target"]:GetSelected())
            end
          end)
          while Maid.CandyShopTrip and coroutine.status(Maid.CandyShopTrip) ~= "dead" do
            task.wait(0.5)
          end
          _o4850 = true
        until true
        if not _o4850 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4824]:Toggle({Name = "Enable Auto Equip Bag", KeybindEnabled = true, Default = false, Callback = function(_o4855)
    if not _o4855 then
      Utility:KillMaidInstance("CandyAutoEquip")
      return
    end
    Maid.CandyAutoEquip = task.spawn(function()
      local _o4856, _o4857 = NonomyLibrary:ReturnFeatures(), 0
      while _o4856["Enable_Auto_Equip_Bag"].State do
        local _o4858 = false
        repeat
          task.wait(1)
          local _o4859 = GPOLibrary:GetWantedCandyBag(_o4856["Equip_Bag"]:GetSelected())
          if not _o4859 or os.clock() < _o4857 or Maid.MerchantTrip and coroutine.status(Maid.MerchantTrip) ~= "dead" or table.find(GPOLibrary:GetEquippedItems(), _o4859) then
            _o4858 = true
            break
          end
          if not GPOLibrary:EquipItem(_o4859) then
            _o4857 = os.clock() + 10
            _o4858 = true
            break
          end
          local _o4860 = os.clock()
          repeat
            task.wait(0.20000000000000001)
          until table.find(GPOLibrary:GetEquippedItems(), _o4859) or os.clock() - _o4860 > 4
          if table.find(GPOLibrary:GetEquippedItems(), _o4859) then
            Utility:Notify("Candy Shop", "Equipped the " .. _o4859 .. ".", 5)
          else
            _o4857 = os.clock() + 10
          end
          _o4858 = true
        until true
        if not _o4858 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4824]:Dropdown({Name = "Upgrade Target", Search = false, Multi = false, Required = true, Options = {"Next", "Pumpkin Bag", "Pumpkin Basket", "Candy Corn Basket"}, Default = 1, Callback = function(_o4861)
  end}, "WriteHere")
  Sections[_o4824]:Dropdown({Name = "Equip Bag", Search = false, Multi = false, Required = true, Options = {"Next", "Pumpkin Bag", "Pumpkin Basket", "Candy Corn Basket"}, Default = 1, Callback = function(_o4862)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Character Enhancements.lua"] = function(...)
  local _o4863 = "Character Enhancements"
  Sections[_o4863]:SubLabel({Text = "Be careful, some of these are blatant features."})
  Sections[_o4863]:Toggle({Name = "Enable Movement Bypass", KeybindEnabled = true, Default = false, Callback = function(_o4864)
    if not _o4864 then
      Utility:KillMaidInstance("MovementBypass")
      Utility:KillMaidInstance("MovementBypassStates")
      Utility:KillMaidInstance("MovementBypassWallBoost")
      return
    end
    Maid.MovementBypassWallBoost = Services.RunService.Heartbeat:Connect(function(_o4865)
      local _o4866 = Utility:GetCharacterTimeout()
      local _o4867, _o4868 = _o4866 and _o4866:FindFirstChildOfClass("Humanoid"), _o4866 and _o4866:FindFirstChild("HumanoidRootPart")
      if not _o4867 or not _o4868 or not _o4866:GetAttribute("NoclipBypass") or not GPOLibrary:IsNoclipObstructed(_o4866) then
        return
      end
      local _o4869 = _o4868.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
      local _o4870 = _o4867.MoveDirection.Magnitude > 0.10000000000000001 and _o4867.MoveDirection or _o4869
      if _o4870.Magnitude < 1 and _o4867.WalkToPoint ~= Vector3.zero then
        _o4870 = _o4867.WalkToPoint - _o4868.Position
      end
      _o4870 = _o4870 * Vector3.new(1, 0, 1)
      if _o4870.Magnitude < 1 then
        return
      end
      _o4868.CFrame = _o4868.CFrame + _o4870.Unit * math.max(0, 45 - _o4869.Magnitude) * _o4865
    end)
    Maid.MovementBypassStates = function()
      local _o4871 = Utility:GetHumanoid()
      if _o4871 then
        _o4871:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
        _o4871:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
      end
    end
    if not GPOLibrary:GetAirStepSkill() then
      Utility:Notify("Grand Piece Online", "Movement Bypass needs Geppo or Sky Walk for air cover, only ground cover is active.", 5)
    end
    Maid.MovementBypass = task.spawn(function()
      local _o4872, _o4873, _o4874, _o4875, _o4876, _o4877, _o4878, _o4879, _o4880, _o4881 = 0, 0, nil, {}, nil, nil, nil, nil, nil, nil
      Maid.MovementBypassLog = Maid.MovementBypassLog or {}
      while NonomyLibrary:ReturnFeatures()["Enable_Movement_Bypass"].State do
        pcall(function()
          local _o4882 = Utility:GetCharacterTimeout()
          local _o4883, _o4884 = _o4882 and _o4882:FindFirstChildOfClass("Humanoid"), _o4882 and _o4882:FindFirstChild("HumanoidRootPart")
          if _o4883 and _o4884 then
            local _o4885, _o4886 = tick(), _o4884.Position
            if _o4882 ~= _o4876 then
              table.clear(_o4875)
              _o4876 = _o4882
              _o4879 = nil
              _o4880 = nil
            end
            while #_o4875 > 1 and _o4885 - _o4875[2].Time >= 0.5 do
              table.remove(_o4875, 1)
            end
            local _o4887 = _o4875[1]
            local _o4888, _o4889 = _o4887 and _o4885 - _o4887.Time >= 0.29999999999999999 and ((_o4886 - _o4887.Position) * Vector3.new(1, 0, 1)).Magnitude / (_o4885 - _o4887.Time) or 0, NonomyLibrary:ReturnFeatures()
            local _o4890, _o4891, _o4892 = _o4888 > GPOLibrary:GetFreeSpeedLimit(_o4882), GPOLibrary:IsNoclipObstructed(_o4882)
            local _o4893, _o4894 = _o4891, not GPOLibrary:IsGrounded(_o4882)
            local _o4895, _o4896, _o4897, _o4898, _o4899 = _o4894, "none", _o4883:GetState() == Enum.HumanoidStateType.Swimming or _o4883.SeatPart ~= nil, (_o4883.MoveDirection.Magnitude > 0.10000000000000001 and _o4883.MoveDirection or _o4884.AssemblyLinearVelocity) * Vector3.new(1, 0, 1), _o4875[#_o4875]
            local _o4900 = _o4899 and _o4885 - _o4899.Time > 0.01 and (_o4886 - _o4899.Position) / (_o4885 - _o4899.Time) or Vector3.zero
            local _o4901, _o4902 = _o4900.Magnitude > _o4884.AssemblyLinearVelocity.Magnitude and _o4900 or _o4884.AssemblyLinearVelocity, _o4889["Enable_Noclip"] and _o4889["Enable_Noclip"].State or Maid.GPONoclip ~= nil
            local _o4903, _o4904, _o4905 = _o4902 or _o4889["Enable_Fly"] and _o4889["Enable_Fly"].State or false, _o4902 and _o4889["Sensitive_Noclip"].State, _o4882:GetAttribute("AntiCheatTriggers") or 0
            local _o4906, _o4907, _o4908, _o4909 = _o4877 ~= nil and _o4905 > _o4877, _o4903 and GPOLibrary:GetBodyContact(_o4882) or nil, nil, nil
            if _o4903 and not _o4907 then
              _o4908, _o4909 = GPOLibrary:PredictBodyContact(_o4882, _o4901, 1)
            end
            local _o4910, _o4911, _o4912 = _o4907 ~= nil, _o4908 ~= nil, _o4904 and GPOLibrary:GetSunkenFloorCFrame(_o4882, 3.5)
            if _o4912 then
              _o4884.CFrame = _o4912
              _o4884.AssemblyLinearVelocity = _o4884.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
              _o4891 = GPOLibrary:IsNoclipObstructed(_o4882)
              _o4896 = "lift"
            end
            _o4883:SetStateEnabled(Enum.HumanoidStateType.Climbing, not _o4891 and not _o4911 and not _o4910)
            _o4883:SetStateEnabled(Enum.HumanoidStateType.Jumping, not _o4891 and not _o4910)
            if (_o4891 or _o4906) and _o4894 then
              local _o4913 = GPOLibrary:GetGroundSnapCFrame(_o4882)
              if _o4913 and _o4884.Position.Y - _o4913.Y <= 6 then
                _o4884.CFrame = _o4913
                _o4884.AssemblyLinearVelocity = Vector3.zero
                _o4894 = false
                _o4896 = "snap"
              end
            end
            if _o4891 and not _o4894 then
              local _o4914 = GPOLibrary:GetWallExitCFrame(_o4882, _o4898, 3)
              if _o4914 then
                _o4884.CFrame = _o4914
                _o4891 = false
                _o4896 = _o4896 == "none" and "hop" or _o4896 .. "+hop"
              end
            end
            if not _o4891 then
              _o4879 = _o4884.CFrame
              _o4880 = nil
            else
              _o4880 = _o4880 or _o4885
              if _o4885 - _o4880 >= 0.34999999999999998 and not _o4882:GetAttribute("NoclipBypass") and _o4879 and (_o4879.Position - _o4884.Position).Magnitude < 20 then
                _o4884.CFrame = _o4879
                _o4884.AssemblyLinearVelocity = Vector3.zero
                _o4891 = false
                _o4880 = nil
                _o4896 = _o4896 == "none" and "escape" or _o4896 .. "+escape"
              end
            end
            table.insert(_o4875, {Time = _o4885, Position = _o4884.Position})
            _o4894 = _o4894 and not _o4897
            _o4874 = _o4894 and (_o4874 or _o4885) or nil
            if _o4894 then
              local _o4915 = GPOLibrary:GetGroundHeight(_o4882, 13)
              local _o4916 = _o4915 == nil or _o4915 > 13
              local _o4917 = (_o4916 or _o4885 - _o4874 >= 1.5) and _o4885 - _o4873 >= 1.5 and GPOLibrary:GetAirStepSkill()
              if _o4917 and GPOLibrary:RequestAirStep(_o4917) then
                _o4873 = _o4885
                _o4896 = "airstep"
                if _o4889["Log_Bypass_Decisions"].State then
                  print(string.format("[Movement Bypass] Aerial: %s (height=%s, airborne=%.1fs, JumpBypass=%s, SpeedBypass=%s)", _o4917, _o4915 and string.format("%.1f", _o4915) or ">13", _o4885 - _o4874, tostring(_o4882:GetAttribute("JumpBypass")), tostring(_o4882:GetAttribute("SpeedBypass"))))
                end
              end
            elseif not _o4897 then
              local _o4918, _o4919 = (_o4891 or _o4910 or _o4911) and not _o4882:GetAttribute("NoclipBypass"), _o4890 and (_o4882:GetAttribute("SpeedBypass") or 0) == 0
              local _o4920 = _o4906 and "Strike" or _o4918 and (_o4891 and "Inside Wall: " .. (_o4892 and _o4892.Name or "?") or _o4910 and "Touching: " .. _o4907.Name or string.format("Predicted: %s in %.2fs", _o4908.Name, _o4909)) or _o4919 and "Speed" or nil
              if _o4920 and (_o4906 or _o4918 and _o4885 - _o4872 >= 0.5 or _o4885 - _o4872 >= 1.5) then
                _o4872 = _o4885
                GPOLibrary:RequestDashGrant()
                _o4896 = _o4896 .. "+grant"
                if _o4889["Log_Bypass_Decisions"].State then
                  print(string.format("[Movement Bypass] Dash: %s (speed=%.1f, NoclipBypass=%s, SpeedBypass=%s)", _o4920, _o4888, tostring(_o4882:GetAttribute("NoclipBypass")), tostring(_o4882:GetAttribute("SpeedBypass"))))
                end
              end
            end
            if _o4889["Log_Bypass_Decisions"].State then
              local _o4921, _o4922 = _o4882:GetAttribute("MovementCorrection"), _o4882:GetAttribute("NoclipBypass")
              local _o4923 = string.format("%.0f,%.0f,%.0f|%s|%s|%s|%s|%s", _o4886.X, _o4886.Y, _o4886.Z, tostring(_o4893), tostring(_o4911), _o4896, tostring(_o4905), tostring(_o4922))
              if _o4923 ~= _o4881 and (_o4893 or _o4911 or _o4910 or _o4922 or _o4896 ~= "none" or _o4905 ~= _o4877 or _o4921 ~= _o4878) then
                _o4881 = _o4923
                table.insert(Maid.MovementBypassLog, string.format("%.2f pos=%.1f,%.1f,%.1f spd=%.1f air=%s state=%s obst=%s appr=%s touch=%s nb=%s sb=%s act=%s stam=%s strikes=%s%s", _o4885 % 1000, _o4886.X, _o4886.Y, _o4886.Z, _o4888, tostring(_o4895), _o4883:GetState().Name, _o4893 and _o4892 and _o4892:GetFullName() or "no", _o4911 and string.format("%s@%.2fs", _o4908:GetFullName(), _o4909) or "no", _o4910 and _o4907:GetFullName() or "no", tostring(_o4922), tostring(_o4882:GetAttribute("SpeedBypass")), _o4896, tostring(GPOLibrary:ReturnUserData() and GPOLibrary:ReturnUserData():FindFirstChild("Stamina") and math.floor(GPOLibrary:ReturnUserData().Stamina.Value)), tostring(_o4905), _o4921 ~= _o4878 and " CORRECTION=" .. tostring(_o4921) or ""))
                if #Maid.MovementBypassLog > 400 then
                  table.remove(Maid.MovementBypassLog, 1)
                end
              end
              if _o4877 ~= nil and _o4905 ~= _o4877 then
                warn("[Movement Bypass] Strike " .. tostring(_o4877) .. " -> " .. tostring(_o4905) .. " at " .. tostring(_o4886) .. " obst=" .. (_o4893 and _o4892 and _o4892:GetFullName() or "no"))
              end
            end
            _o4877 = _o4882:GetAttribute("AntiCheatTriggers") or 0
            _o4878 = _o4882:GetAttribute("MovementCorrection")
          end
        end)
        task.wait(0.050000000000000003)
      end
    end)
  end}, "WriteHere")
  Sections[_o4863]:CheckBox({Name = "Sensitive Noclip", Default = true, Callback = function(_o4924)
  end}, "WriteHere")
  Sections[_o4863]:CheckBox({Name = "Log Bypass Decisions", Default = false, Callback = function(_o4925)
  end}, "WriteHere")
  Sections[_o4863]:Divider()
  Sections[_o4863]:Toggle({Name = "Enable Geppo", KeybindEnabled = true, Default = false, Callback = function(_o4926)
    Utility:KillMaidInstance("InfiniteGeppo")
    if not _o4926 then
      return
    end
    local _o4927 = getrenv()._G.MeetReq
    Maid.InfiniteGeppo = function()
      Utility:HookIndex("Geppo", nil)
      getrenv()._G.MeetReq = _o4927
    end
    getrenv()._G.MeetReq = newcclosure(function()
      return true
    end)
    Utility:HookIndex("Geppo", function(_o4928, _o4929)
      if _o4929 ~= "Value" then
        return false
      end
      local _o4930 = GPOLibrary:GetGeppoValueOverride(_o4928)
      return _o4930 ~= nil, _o4930
    end)
  end}, "Allow_Geppo")
  Sections[_o4863]:Toggle({Name = "Enable Jump", KeybindEnabled = true, Default = false, Callback = function(_o4931)
    if not _o4931 then
      Utility:KillMaidInstance("NoJumpStunHook")
      Utility:KillMaidInstance("NoJumpStunCharacterAdded")
      return
    end
    local _o4932 = {}
    Maid.NoJumpStunCharacterAdded = Utility:GetPlayer().CharacterAdded:Connect(function()
      task.wait(0.10000000000000001)
      GPOLibrary:CacheHumanoidJumpPower(_o4932)
    end)
    GPOLibrary:CacheHumanoidJumpPower(_o4932)
    Maid.NoJumpStunHook = function()
      Utility:HookNewIndex("Jump", nil)
    end
    Utility:HookNewIndex("Jump", function(_o4933, _o4934, _o4935)
      if _o4934 ~= "JumpPower" and _o4934 ~= "Jump" or not _o4933:IsA("Humanoid") then
        return false
      end
      local _o4936 = Utility:GetCharacter()
      if not _o4936 or not _o4933:IsDescendantOf(_o4936) then
        return false
      end
      if _o4934 == "Jump" then
        return _o4935 == false, nil
      end
      if _o4935 == 0 then
        return true, _o4932[_o4933] or 50
      end
      _o4932[_o4933] = _o4935
      return false
    end)
  end}, "Allow_Jump")
  Sections[_o4863]:Divider()
  Sections[_o4863]:Toggle({Name = "Enable No Climb Limit", KeybindEnabled = true, Default = false, Callback = function(_o4937)
    if not _o4937 then
      Utility:KillMaidInstance("InfiniteClimbLoop")
      return
    end
    local _o4938 = GPOLibrary:GetClimbTables()
    Maid.InfiniteClimbLoop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["No_Climb_Limit"].State and task.wait(0.10000000000000001) do
        GPOLibrary:ExtendClimbTime(_o4938, 20)
      end
    end)
  end}, "No_Climb_Limit")
  Sections[_o4863]:Toggle({Name = "Enable No Stun", KeybindEnabled = true, Default = false, Callback = function(_o4939)
    Utility:KillMaidInstance("NoStunHook")
    if not _o4939 then
      Utility:KillMaidInstance("NoStunRender")
      return
    end
    local _o4940 = GPOLibrary.HumanoidChecks
    local _o4941 = rawget(_o4940, "inspect")
    Maid.NoStunHook = function()
      _o4940.inspect = _o4941
    end
    _o4940.inspect = newcclosure(function()
      return true
    end)
    Maid.NoStunRender = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["No_Stun"].State and task.wait(0.10000000000000001) do
        GPOLibrary:ClearStunFlags()
      end
    end)
  end}, "No_Stun")
  Sections[_o4863]:Divider()
  Sections[_o4863]:Toggle({Name = "Enable No Dash Cooldown", KeybindEnabled = true, Default = false, Callback = function(_o4942)
    Utility:KillMaidInstance("NoDashCooldown")
    if not _o4942 then
      return
    end
    local _o4943 = require(Utility:GetUserBackpack().InputCallbacks.Dash)
    local _o4944, _o4945 = _o4943.PC_Activate, 0
    Maid.NoDashCooldown = function()
      _o4943.PC_Activate = _o4944
    end
    _o4943.PC_Activate = newcclosure(function(_o4946)
      local _o4947 = NonomyLibrary:ReturnFeatures()
      if not _o4947["No_Dash_Cooldown"].State then
        return _o4944(_o4946)
      end
      if tick() - _o4945 >= _o4947["Dash_Cooldown"]:GetValue() then
        _o4945 = tick()
        _o4946.Handler.dashcd = false
      else
        _o4946.Handler.dashcd = true
      end
      return _o4944(_o4946)
    end)
  end}, "No_Dash_Cooldown")
  Sections[_o4863]:Slider({Name = "Dash Cooldown", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 15, Default = 0.10000000000000001, Callback = function(_o4948)
  end}, "WriteHere")
  Sections[_o4863]:Divider()
  Sections[_o4863]:Toggle({Name = "Enable Dash Visual Changer", KeybindEnabled = true, Default = false, Callback = function(_o4949)
    Utility:KillMaidInstance("ChangeDashVisual")
    if not _o4949 then
      return
    end
    local _o4950 = Services.ReplicatedStorage.Util.Movement.DashTypes
    local _o4951, _o4952, _o4953 = require(_o4950), getrenv()._G, Utility:GetPlayer()
    local _o4954, _o4955 = rawget(_o4951, "dash"), nil
    Maid.ChangeDashVisual = function()
      if rawget(_o4951, "dash") == _o4955 then
        _o4951.dash = _o4954
      end
    end
    _o4955 = newcclosure(function(_o4956, _o4957, ...)
      local _o4958 = NonomyLibrary:ReturnFeatures()
      local _o4959, _o4960 = GPOLibrary.DashVisuals[_o4958["Dash_Visual_Choice"]:GetSelected()], Utility:GetCharacterTimeout()
      if not _o4958["Change_Dash_Visual"].State or not _o4959 or not _o4960 or _o4960:GetAttribute("flyMode") or _o4952.blocking == true or not GPOLibrary:IsGrounded(_o4960) then
        return _o4954(_o4956, _o4957, ...)
      end
      local _o4961, _o4962 = _o4960:FindFirstChildOfClass("Humanoid"), _o4960:FindFirstChild("HumanoidRootPart")
      if not _o4961 or not _o4962 then
        return _o4954(_o4956, _o4957, ...)
      end
      if _o4959.Style == "Blink" then
        local _o4963, _o4964 = GPOLibrary:GetBlinkDashCFrame(_o4960, 15)
        if not _o4963 then
          return _o4954(_o4956, _o4957, ...)
        end
        GPOLibrary:RequestDashGrant()
        _o4960:PivotTo(_o4964)
        GPOLibrary:PlayDashVisual(_o4959, _o4960, _o4963)
        task.wait(0.75)
        return true
      end
      GPOLibrary:RequestDashGrant()
      GPOLibrary:PlayDashVisual(_o4959, _o4960)
      if _o4959.Style == "Soru" then
        local _o4965 = _o4961.Health / _o4961.MaxHealth
        local _o4966, _o4967 = 75 * (_o4965 > 0.29999999999999999 and 1 or _o4965), tick()
        _o4952.soruDashing = true
        _o4953:SetAttribute("soruDash", true)
        while tick() - _o4967 < 0.40000000000000002 and _o4961.Parent and _o4952.blocking ~= true do
          _o4961.WalkSpeed = _o4966
          Services.RunService.RenderStepped:Wait()
        end
        _o4953:SetAttribute("soruDash", nil)
        _o4952.soruDashing = nil
        _o4961.WalkSpeed = _o4952.running == false and 16 or 25
        task.wait(1)
        return true
      end
      if _o4959.Style == "Roll" then
        local _o4968, _o4969 = (_o4961.MoveDirection.Magnitude > 0.10000000000000001 and _o4961.MoveDirection or _o4962.CFrame.LookVector) * Vector3.new(1, 0, 1), Instance.new("BodyVelocity")
        GPOLibrary:PlayDashAnimation(_o4960, _o4959.Animation)
        _o4961.AutoRotate = false
        _o4962.CFrame = CFrame.lookAt(_o4962.Position, _o4962.Position + _o4968.Unit)
        _o4969.Name = "rolling"
        _o4969.MaxForce = Vector3.new(1000000, 1000000, 1000000)
        _o4969.Velocity = _o4968.Unit * (_o4952.running == true and 100 or 85)
        _o4969.Parent = _o4962
        task.delay(0.20000000000000001, _o4969.Destroy, _o4969)
        task.wait(0.40000000000000002)
        _o4961.AutoRotate = true
        task.wait(0.75)
        return true
      end
      task.wait(0.5)
      return true
    end)
    _o4951.dash = _o4955
  end}, "Change_Dash_Visual")
  Sections[_o4863]:Dropdown({Name = "Dash Visual Choice", Search = true, Multi = false, Required = true, Options = GPOLibrary:ReturnAllDashTypes(), Default = 1, Callback = function(_o4970)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Devil Fruits.lua"] = function(...)
  local _o4971 = "Devil Fruits"
  Sections[_o4971]:Toggle({Name = "Enable Auto Fruit Storage", KeybindEnabled = true, Default = false, Callback = function(_o4972)
    if not _o4972 then
      Utility:KillMaidInstance("AutoStoreFruits")
      Utility:KillMaidInstance("UnstorableFruits")
      return
    end
    Maid.UnstorableFruits = Maid.UnstorableFruits or {}
    Maid.AutoStoreFruits = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Store_Fruits"].State and task.wait() do
        pcall(function()
          local _o4973, _o4974 = NonomyLibrary:ReturnFeatures(), Utility:GetUserBackpack()
          local _o4975, _o4976, _o4977 = _o4973["Filter_By_Rarity"].State, _o4973["Rarity_Choices"]:GetOptions(), _o4973["Fruits_Choices"]:GetOptions()
          if not _o4974 then
            return
          end
          local _o4978
          for _o4979, _o4980 in pairs(_o4974:GetChildren()) do
            local _o4981 = false
            repeat
              if not GPOLibrary:VerifyFruit(_o4980) or Maid.UnstorableFruits[_o4980.Name] then
                _o4981 = true
                break
              end
              local _o4982, _o4983 = GPOLibrary:GetFruitRarity(_o4980.Name), _o4977[GPOLibrary:GetFruitBaseName(_o4980.Name)]
              if _o4975 then
                _o4983 = _o4976[_o4982]
              end
              if _o4982 and not _o4983 then
                _o4981 = true
                break
              end
              _o4978 = _o4980
              break
            until true
            if not _o4981 then
              break
            end
          end
          if not _o4978 then
            return
          end
          local _o4984, _o4985 = _o4978.Name, GPOLibrary:StoreFruit(_o4978)
          if _o4985 == false then
            Maid.UnstorableFruits[_o4984] = true
          end
          local _o4986 = _o4973["DiscordWebhookLink"]:GetInput()
          if _o4985 and _o4973["WebhookEnabled"].State and Webhook:ValidateInput(_o4986) then
            task.spawn(Webhook.SendEventMessage, Webhook, _o4986, "Alert", {Source = "Grand Piece Online", Title = "Stored " .. _o4984, Message = "Rarity: " .. (GPOLibrary:GetFruitRarity(_o4984) or "Unknown"), Type = "Success"})
          end
        end)
      end
    end)
  end}, "Auto_Store_Fruits")
  Sections[_o4971]:CheckBox({Name = "Filter By Rarity", Default = false, Callback = function(_o4987)
  end}, "WriteHere")
  Sections[_o4971]:Dropdown({Name = "Rarity Choices", Search = true, Multi = true, Required = true, Options = {"Common", "Rare", "Epic", "Legendary", "Mythical"}, Default = {"Common", "Rare", "Epic", "Legendary", "Mythical"}, Callback = function(_o4988)
  end}, "WriteHere")
  Sections[_o4971]:Dropdown({Name = "Fruits Choices", Search = true, Multi = true, Required = true, Options = GPOLibrary:ReturnFruitsNames(), Default = GPOLibrary:ReturnFruitsNames(), Callback = function(_o4989)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Dungeon Farm.lua"] = function(...)
  local _o4990 = "Dungeon Farm"
  Sections[_o4990]:Toggle({Name = "Enable Dungeon Farm", KeybindEnabled = true, Default = false, Callback = function(_o4991)
    if not _o4991 then
      Utility:KillMaidInstance("AutoDungeonFarm")
      return
    end
    local _o4992 = GPOLibrary:GetDungeonFarmSettings()
    Maid.AutoDungeonFarm = AutoFarmLibrary.Initialize({AttackTickRate = _o4992.KillAuraHitDelay, AttackRange = 20}, Utility:LoadAddon("DungeonFarmAddon"))
    Maid.AutoDungeonFarm.Start()
  end}, "WriteHere")
  Sections[_o4990]:CheckBox({Name = "Reposition Hits", Default = true, Callback = function(_o4993)
  end}, "WriteHere")
  Sections[_o4990]:SubLabel({Text = "Goes down to the enemy when about to hit."})
  Sections[_o4990]:Divider()
  Sections[_o4990]:Dropdown({Name = "Weapon Choice", Search = true, Multi = false, Required = true, Options = {"Melee", "Weapon", "Devil Fruit", "Gun"}, Default = 2, Callback = function(_o4994)
  end}, "WriteHere")
  Sections[_o4990]:Dropdown({Name = "Farm Priority", Search = true, Multi = false, Required = true, Options = {"Range", "Danger"}, Default = 1, Callback = function(_o4995)
  end}, "WriteHere")
  Sections[_o4990]:Divider()
  Sections[_o4990]:Slider({Name = "Farm Speed", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 100, Default = 50, Callback = function(_o4996)
  end}, "WriteHere")
  Sections[_o4990]:Slider({Name = "Farm Height", DisplayMethod = "Round", Minimum = 1, Maximum = 15, Default = 13, Callback = function(_o4997)
  end}, "WriteHere")
  Sections[_o4990]:Slider({Name = "Farm Re-Height", DisplayMethod = "Round", Minimum = 1, Maximum = 15, Default = 6, Callback = function(_o4998)
  end}, "WriteHere")
  Sections[_o4990]:Divider()
  Sections[_o4990]:Toggle({Name = "Enable Skill Usage", KeybindEnabled = true, Default = false, Callback = function(_o4999)
    if not _o4999 then
      Utility:KillMaidInstance("AutoUseSkills")
      return
    end
    Maid.AutoUseSkills = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Use_Skills"].State do
        local _o5000 = false
        repeat
          local _o5001 = NonomyLibrary:ReturnFeatures()
          if not _o5001["Enable_Dungeon_Farm"].State then
            task.wait(0.25)
            _o5000 = true
            break
          end
          local _o5002 = _o5001["Skill_Choices"]:GetSelected()
          if typeof(_o5002) ~= "table" then
            _o5002 = {_o5002}
          end
          local _o5003, _o5004 = _o5001["Dungeon_Skill_Hold"]:GetValue(), _o5001["Dungeon_Skill_Delay"]:GetValue()
          for _o5005, _o5006 in pairs(_o5002) do
            Utility:SendKey(_o5006, _o5003)
            task.wait(_o5004)
          end
          task.wait()
          _o5000 = true
        until true
        if not _o5000 then
          break
        end
      end
    end)
  end}, "Use_Skills")
  Sections[_o4990]:Slider({Name = "Skill Hold", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 3, Callback = function(_o5007)
  end}, "Dungeon_Skill_Hold")
  Sections[_o4990]:Slider({Name = "Skill Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 3, Callback = function(_o5008)
  end}, "Dungeon_Skill_Delay")
  Sections[_o4990]:Dropdown({Name = "Skill Choices", Search = true, Multi = true, Required = true, Options = {"E", "R", "Z", "X", "C", "V"}, Default = {"E", "R", "Z", "X", "C", "V"}, Callback = function(_o5009)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Haki Enhancements.lua"] = function(...)
  local _o5010 = "Haki Enhancements"
  Sections[_o5010]:Toggle({Name = "Enable Auto Buso", KeybindEnabled = true, Default = false, Callback = function(_o5011)
    if not _o5011 then
      Utility:KillMaidInstance("AutoBuso")
      return
    end
    Maid.AutoBuso = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buso"].State do
        local _o5012 = Utility:GetCharacter()
        if _o5012 and _o5012:FindFirstChildWhichIsA("Tool") and GPOLibrary:EnableArmHaki() then
          task.wait(2)
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o5010]:Toggle({Name = "Enable Auto Ken", KeybindEnabled = true, Default = false, Callback = function(_o5013)
    if not _o5013 then
      Utility:KillMaidInstance("AutoKen")
      return
    end
    Maid.AutoKen = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Ken"].State do
        if GPOLibrary:EnableObservationHaki() then
          task.wait(2)
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Halloween Candy.lua"] = function(...)
  local _o5014 = "Halloween Candy"
  Sections[_o5014]:Toggle({Name = "Enable Candy Farm", KeybindEnabled = true, Default = false, Callback = function(_o5015)
    if not _o5015 then
      Utility:KillMaidInstance("HalloweenCandy")
      Utility:KillMaidInstance("HalloweenCandyFloat")
      Utility:LoadAddon("UniversalAddon").CancelTeleport()
      return
    end
    Maid.HalloweenCandy = task.spawn(function()
      local _o5016, _o5017, _o5018, _o5019, _o5020, _o5021, _o5022 = Utility:LoadAddon("UniversalAddon"), NonomyLibrary:ReturnFeatures(), GPOLibrary.HalloweenCandy, {CurrentPunch = 1}, {}, setmetatable({}, {__mode = "k"}), setmetatable({}, {__mode = "k"})
      local function _o5023(_o5024)
        Utility:Notify("Halloween Candy", _o5024, 5)
        _o5017["Enable_Candy_Farm"]:UpdateState(false, true)
      end
      local function _o5025()
        return _o5017["Heal_When_Low"].State and GPOLibrary:GetHealthPercent() < _o5017["Heal_Health"]:GetValue()
      end
      while _o5017["Enable_Candy_Farm"].State do
        local _o5026 = false
        repeat
          if Maid.CandyShopTrip and coroutine.status(Maid.CandyShopTrip) ~= "dead" or Maid.MerchantTrip and coroutine.status(Maid.MerchantTrip) ~= "dead" then
            Utility:KillMaidInstance("HalloweenCandyFloat")
            task.wait(0.5)
            _o5026 = true
            break
          end
          local _o5027 = Utility:GetCharacterTimeout()
          local _o5028, _o5029 = _o5027 and _o5027:FindFirstChild("HumanoidRootPart"), _o5027 and _o5027:FindFirstChildOfClass("Humanoid")
          if not _o5028 or not _o5029 or _o5029.Health <= 0 then
            task.wait(1)
            _o5026 = true
            break
          end
          local _o5030, _o5031 = GPOLibrary:GetCandyBag(_o5017["Equip_Bag"]:GetSelected())
          if not _o5030 then
            return _o5023("You need a candy bag from the Witch of Halloween.")
          end
          if _o5017["Stop_When_Full"].State and GPOLibrary:GetHalloweenCandy() >= _o5031 then
            return _o5023("Your " .. _o5030.Name .. " is full.")
          end
          local _o5032 = _o5017["Fight_Bosses"].State
          if _o5025() then
            Utility:KillMaidInstance("HalloweenCandyFloat")
            _o5016.TeleportToPosition(_o5018.WitchPot + Vector3.new(0, 3, 0))
            local _o5033 = os.clock()
            repeat
              task.wait(0.5)
            until not _o5017["Enable_Candy_Farm"].State or _o5029.Health <= 0 or GPOLibrary:GetHealthPercent() >= _o5018.RecoveredHealth or os.clock() - _o5033 > _o5018.RecoverLimit
            _o5026 = true
            break
          end
          if not _o5032 and GPOLibrary:GetBossDistance(_o5028.Position, true) < _o5018.BossRadius then
            local _o5034 = GPOLibrary:GetBossRefuge()
            if _o5034 then
              Utility:KillMaidInstance("HalloweenCandyFloat")
              _o5016.TeleportToPosition(_o5034)
              task.wait(0.5)
              _o5026 = true
              break
            end
          end
          local _o5035 = _o5017["Kill_Attackers"].State and GPOLibrary:GetHalloweenAttacker(_o5032, _o5021) or _o5032 and GPOLibrary:GetNearestHalloweenBoss()
          if _o5035 then
            local _o5036, _o5037, _o5038, _o5039 = os.clock(), 0, 0, GPOLibrary:IsHalloweenBoss(_o5035)
            while _o5017["Enable_Candy_Farm"].State and GPOLibrary:IsEnemyAlive(_o5035) and _o5029.Health > 0 and not _o5025() and not (Maid.MerchantTrip and coroutine.status(Maid.MerchantTrip) ~= "dead") do
              local _o5040 = false
              repeat
                local _o5041 = _o5035:FindFirstChild("HumanoidRootPart")
                if not _o5041 then
                  break
                end
                if not _o5039 and os.clock() - _o5036 > _o5017["Fight_Timeout"]:GetValue() and not GPOLibrary:IsEnemyTargetingUs(_o5035) then
                  _o5021[_o5035] = os.clock() + _o5018.IgnoreFor
                  break
                end
                local _o5042 = _o5041.Position + Vector3.new(0, _o5017["Attack_Height"]:GetValue(), 0)
                if (_o5042 - _o5028.Position).Magnitude > 12 then
                  Utility:KillMaidInstance("HalloweenCandyFloat")
                  _o5016.TeleportToPosition(_o5042)
                  _o5040 = true
                  break
                end
                Maid.HalloweenCandyFloat = Maid.HalloweenCandyFloat or GPOLibrary:CreateFloat()
                local _o5043 = _o5017["Attacker_Weapon"]:GetSelected()
                if GPOLibrary:ReturnCurrentWeaponInfo() ~= _o5043 and os.clock() - _o5037 > 0.5 then
                  _o5037 = os.clock()
                  GPOLibrary:EquipWeaponType(_o5043)
                end
                if _o5017["Auto_Activate_Haki"].State and os.clock() - _o5038 > 2 then
                  _o5038 = os.clock()
                  GPOLibrary:EnableArmHaki()
                end
                GPOLibrary:SteerFloatTowards(Maid.HalloweenCandyFloat, _o5028, _o5042, 60, 1)
                GPOLibrary:FaceEnemy(_o5028, _o5041.Position)
                GPOLibrary:PerformKillAuraSwing(_o5019)
                task.wait()
                _o5040 = true
              until true
              if not _o5040 then
                break
              end
            end
            Utility:KillMaidInstance("HalloweenCandyFloat")
            _o5026 = true
            break
          end
          local _o5044 = _o5017["Collect_Souls"].State and GPOLibrary:GetNearestSoulOrb(_o5022)
          if _o5044 then
            _o5022[_o5044] = true
            Utility:KillMaidInstance("HalloweenCandyFloat")
            _o5016.TeleportToPosition(_o5044.Parent.Position)
            GPOLibrary:HoldProximityPrompt(_o5044)
            task.wait(0.5)
            _o5026 = true
            break
          end
          local _o5045 = GPOLibrary:GetKnockDoors()
          if #_o5045 == 0 then
            local _o5046 = GPOLibrary:GetIslandLandingPosition(_o5018.Island)
            if not _o5046 then
              return _o5023("Couldn't find " .. _o5018.Island .. ".")
            end
            _o5016.TeleportToPosition(_o5046)
            task.wait(1)
            _o5026 = true
            break
          end
          local _o5047, _o5048, _o5049 = math.huge, false
          for _o5050, _o5051 in ipairs(_o5045) do
            local _o5052 = false
            repeat
              if _o5020[_o5051] then
                _o5052 = true
                break
              end
              _o5048 = true
              local _o5053 = (_o5051.Parent.Position - _o5028.Position).Magnitude
              if _o5051.Enabled and _o5053 < _o5047 and (_o5032 or GPOLibrary:GetBossDistance(_o5051.Parent.Position, true) >= _o5018.BossClearance) then
                _o5049, _o5047 = _o5051, _o5053
              end
              _o5052 = true
            until true
            if not _o5052 then
              break
            end
          end
          if not _o5048 then
            table.clear(_o5020)
            _o5026 = true
            break
          end
          if not _o5049 then
            task.wait(0.5)
            _o5026 = true
            break
          end
          _o5016.TeleportToPosition(GPOLibrary:GetDoorStandPosition(_o5049))
          if not _o5049.Enabled or GPOLibrary:GetHalloweenAttacker(_o5032, _o5021) then
            _o5026 = true
            break
          end
          _o5020[_o5049] = true
          if _o5030.Parent ~= _o5027 then
            _o5029:UnequipTools()
            _o5029:EquipTool(_o5030)
            task.wait(0.29999999999999999)
          end
          GPOLibrary:HoldProximityPrompt(_o5049)
          local _o5054 = os.clock()
          repeat
            task.wait(0.10000000000000001)
          until not _o5049.Enabled or os.clock() - _o5054 > 1.5
          if _o5049.Enabled then
            _o5026 = true
            break
          end
          repeat
            task.wait(0.10000000000000001)
          until _o5049.Enabled or GPOLibrary:GetHalloweenAttacker(_o5032, _o5021) or os.clock() - _o5054 > 12
          task.wait(_o5017["Knock_Delay"]:GetValue())
          _o5026 = true
        until true
        if not _o5026 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5014]:CheckBox({Name = "Collect Souls", Default = true, Callback = function(_o5055)
  end}, "WriteHere")
  Sections[_o5014]:CheckBox({Name = "Stop When Full", Default = true, Callback = function(_o5056)
  end}, "WriteHere")
  Sections[_o5014]:Slider({Name = "Knock Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 5, Default = 0.5, Callback = function(_o5057)
  end}, "WriteHere")
  Sections[_o5014]:Divider()
  Sections[_o5014]:CheckBox({Name = "Kill Attackers", Default = true, Callback = function(_o5058)
  end}, "WriteHere")
  Sections[_o5014]:CheckBox({Name = "Fight Bosses", Default = false, Callback = function(_o5059)
  end}, "WriteHere")
  Sections[_o5014]:CheckBox({Name = "Heal When Low", Default = true, Callback = function(_o5060)
  end}, "WriteHere")
  Sections[_o5014]:CheckBox({Name = "Auto Activate Haki", Default = true, Callback = function(_o5061)
  end}, "WriteHere")
  Sections[_o5014]:Slider({Name = "Attack Height", DisplayMethod = "Round", Minimum = 0, Maximum = 10, Default = 7, Callback = function(_o5062)
  end}, "WriteHere")
  Sections[_o5014]:Slider({Name = "Fight Timeout", DisplayMethod = "Round", Minimum = 5, Maximum = 120, Default = 30, Callback = function(_o5063)
  end}, "WriteHere")
  Sections[_o5014]:Slider({Name = "Heal Health", DisplayMethod = "Round", Minimum = 5, Maximum = 90, Default = 30, Callback = function(_o5064)
  end}, "WriteHere")
  Sections[_o5014]:Dropdown({Name = "Attacker Weapon", Search = true, Multi = false, Required = true, Options = {"Melee", "Weapon", "Devil Fruit", "Gun"}, Default = 1, Callback = function(_o5065)
  end}, "WriteHere")
  Sections[_o5014]:Divider()
  Sections[_o5014]:Toggle({Name = "Accept Tung Tung Club", KeybindEnabled = true, Default = false, Callback = function(_o5066)
    if not _o5066 then
      Utility:KillMaidInstance("TungTungAccept")
      return
    end
    local _o5067 = Utility:GetPlayer():WaitForChild("PlayerGui")
    local function _o5068(_o5069)
      task.wait(0.20000000000000001)
      local _o5070, _o5071 = NonomyLibrary:ReturnFeatures(), GPOLibrary.HalloweenCandy.TungTungClub
      if not (_o5070["Accept_Tung_Tung_Club"].State and GPOLibrary:IsPromptAsking(_o5069, _o5071) and GPOLibrary:AnswerPrompt(_o5069, true)) then
        return
      end
      Utility:Notify("Halloween Candy", "Accepted the " .. _o5071 .. ".", 8)
      local _o5072 = _o5070["DiscordWebhookLink"]:GetInput()
      if not (_o5070["Enable_Candy_Logging"].State and _o5070["Notify_On_Tung_Tung_Club"].State and Webhook:ValidateInput(_o5072)) then
        return
      end
      local _o5073 = os.clock()
      repeat
        task.wait(0.25)
      until GPOLibrary:GetOwnedItemCount(_o5071) > 0 or os.clock() - _o5073 > 6
      local _o5074 = GPOLibrary:GetOwnedItemCount(_o5071) > 0
      Webhook:SendEventMessage(_o5072, "Alert", {Source = "Grand Piece Online", Title = _o5074 and "Got the " .. _o5071 or "Accepted the " .. _o5071, Message = _o5074 and "Your Thunder Club was exchanged." or "Accepted the exchange, but it hasn't shown up in your inventory yet.", Type = _o5074 and "Success" or "Warning"})
    end
    Maid.TungTungAccept = _o5067.ChildAdded:Connect(_o5068)
    for _o5075, _o5076 in ipairs(_o5067:GetChildren()) do
      task.spawn(_o5068, _o5076)
    end
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Identity Masking.lua"] = function(...)
  local _o5077 = "Identity Masking"
  Sections[_o5077]:Toggle({Name = "Enable Hide Identity", KeybindEnabled = true, Default = false, Callback = function(_o5078)
    if not _o5078 then
      Utility:KillMaidInstance("HideIdentity")
      Utility:KillMaidInstance("HideIdentityConnections")
      Utility:KillMaidInstance("HideIdentityRestore")
      return
    end
    local _o5079, _o5080, _o5081, _o5082, _o5083 = NonomyLibrary:ReturnFeatures(), {}, {}, {}, {}
    Maid.HideIdentityConnections = Maid.New()
    Maid.HideIdentityRestore = function()
      for _o5084 in pairs(_o5080) do
        if _o5082[_o5084] and _o5084.Text == _o5082[_o5084] then
          _o5084.Text = _o5081[_o5084]
        end
      end
    end
    local function _o5085(_o5086)
      if _o5080[_o5086] or not (_o5086:IsA("TextLabel") or _o5086:IsA("TextButton")) then
        return
      end
      _o5080[_o5086] = true
      Maid.HideIdentityConnections[_o5086] = _o5086:GetPropertyChangedSignal("Text"):Connect(function()
        GPOLibrary:ApplyIdentityMask(_o5086, _o5079["Hide_Level"]:GetSelected(), _o5083, _o5081, _o5082)
      end)
      GPOLibrary:ApplyIdentityMask(_o5086, _o5079["Hide_Level"]:GetSelected(), _o5083, _o5081, _o5082)
    end
    for _o5087, _o5088 in ipairs(GPOLibrary:GetIdentityNames(_o5079["Hide_Level"]:GetSelected())) do
      _o5083[_o5088] = true
    end
    for _o5089, _o5090 in ipairs(GPOLibrary:GetIdentityRoots()) do
      Maid.HideIdentityConnections:GiveTask(_o5090.DescendantAdded:Connect(_o5085))
    end
    for _o5091, _o5092 in ipairs(GPOLibrary:GetIdentityLabels()) do
      _o5085(_o5092)
    end
    Maid.HideIdentity = task.spawn(function()
      local _o5093
      while _o5079["Enable_Hide_Identity"].State do
        local _o5094, _o5095 = _o5079["Hide_Level"]:GetSelected(), 0
        if _o5094 == "Low" then
          table.clear(_o5083)
        end
        for _o5096, _o5097 in ipairs(GPOLibrary:GetIdentityNames(_o5094)) do
          _o5083[_o5097] = true
        end
        for _o5098 in pairs(_o5083) do
          _o5095 = _o5095 + 1
        end
        if _o5093 ~= _o5094 .. _o5095 then
          _o5093 = _o5094 .. _o5095
          for _o5099 in pairs(_o5080) do
            GPOLibrary:ApplyIdentityMask(_o5099, _o5094, _o5083, _o5081, _o5082)
          end
        end
        for _o5100 in pairs(_o5080) do
          if not _o5100.Parent then
            Maid.HideIdentityConnections[_o5100] = nil
            _o5080[_o5100] = nil
            _o5081[_o5100] = nil
            _o5082[_o5100] = nil
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o5077]:Dropdown({Name = "Hide Level", Search = false, Multi = false, Required = true, Options = {"Low", "High", "Extreme"}, Default = 1, Callback = function(_o5101)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Island Teleports.lua"] = function(...)
  local _o5102 = "Island Teleports"
  Sections[_o5102]:Button({Name = "Teleport To Island", KeybindEnabled = true, Callback = function()
    local _o5103 = Utility:LoadAddon("UniversalAddon")
    if _o5103.IsTeleporting() then
      _o5103.CancelTeleport()
      Utility:Notify("Island Teleports", "Teleport cancelled.", 3)
      return
    end
    local _o5104 = GPOLibrary:GetIslandLandingPosition(NonomyLibrary:ReturnFeatures()["Island_Destination"]:GetSelected())
    if _o5104 then
      Maid.TeleportTravel = task.spawn(_o5103.TeleportToPosition, _o5104)
    end
  end}, "WriteHere")
  Sections[_o5102]:Dropdown({Name = "Island Destination", Search = true, Multi = false, Required = true, Options = GPOLibrary:ReturnTravelIslands(), Default = 1, Callback = function(_o5105)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/NPC Teleports.lua"] = function(...)
  local _o5106 = "NPC Teleports"
  Sections[_o5106]:Button({Name = "Teleport To NPC", KeybindEnabled = true, Callback = function()
    local _o5107 = Utility:LoadAddon("UniversalAddon")
    if _o5107.IsTeleporting() then
      _o5107.CancelTeleport()
      Utility:Notify("NPC Teleports", "Teleport cancelled.", 3)
      return
    end
    local _o5108 = GPOLibrary:GetNPCPosition(NonomyLibrary:ReturnFeatures()["NPC_Destination"]:GetSelected())
    if _o5108 then
      Maid.TeleportTravel = task.spawn(_o5107.TeleportToPosition, _o5108.Position + Vector3.new(0, 3, 0))
    end
  end}, "WriteHere")
  Sections[_o5106]:Dropdown({Name = "NPC Destination", Search = true, Multi = false, Required = true, Options = GPOLibrary:ReturnTravelNPCs(), Default = 1, Callback = function(_o5109)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Perception Options.lua"] = function(...)
  local _o5110 = "Perception Options"
  Sections[_o5110]:Toggle({Name = "Enable Area Perception", KeybindEnabled = true, Default = false, Callback = function(_o5111)
    if not _o5111 then
      if Maid.AreaESP ~= nil then
        Maid.AreaESP.Disable()
      end
      Maid.AreaESP = nil
      return
    end
    Maid.AreaESP = PerceptionLibrary.AddEntityFolder(function()
      return GPOLibrary:ReturnAllIslands()
    end, "Areas", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Area_Color"].Color}, {GetEntityColor = function()
        return NonomyLibrary:ReturnFeatures()["Area_Color"].Color
      end})
  end}, "Area_Perception")
  Sections[_o5110]:ColorPicker({Name = "Area Color", Default = Color3.fromRGB(0, 0, 255), Callback = function(_o5112)
  end}, "WriteHere")
  Sections[_o5110]:Divider()
  Sections[_o5110]:Toggle({Name = "Enable Mob Perception", KeybindEnabled = true, Default = false, Callback = function(_o5113)
    if not _o5113 then
      if Maid.MobESP ~= nil then
        Maid.MobESP.Disable()
      end
      Maid.MobESP = nil
      return
    end
    Maid.MobESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.NPCs, "Mobs", {ShowBoxes = true, ShowName = true, ShowHealth = true, ShowDistance = true, ShowHealthbar = true, ShowSkeletons = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Mob_Color"].Color}, {GetPosition = function(_o5114)
      return _o5114:FindFirstChild("HumanoidRootPart") and _o5114:FindFirstChild("HumanoidRootPart").Position or nil
    end, ConfirmTarget = function(_o5115)
        return GPOLibrary:IsHostileEnemy(_o5115)
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Mob_Color"].Color
        end})
  end}, "Mob_Perception")
  Sections[_o5110]:ColorPicker({Name = "Mob Color", Default = Color3.fromRGB(255, 0, 0), Callback = function(_o5116)
  end}, "WriteHere")
  Sections[_o5110]:Divider()
  Sections[_o5110]:Toggle({Name = "Enable NPC Perception", KeybindEnabled = true, Default = false, Callback = function(_o5117)
    if not _o5117 then
      if Maid.NPCESP ~= nil then
        Maid.NPCESP.Disable()
      end
      Maid.NPCESP = nil
      return
    end
    Maid.NPCESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.NPCs, "NPCs", {ShowBoxes = true, ShowName = true, ShowDistance = true, ShowSkeletons = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["NPC_Color"].Color}, {GetPosition = function(_o5118)
      return _o5118:FindFirstChild("HumanoidRootPart") and _o5118:FindFirstChild("HumanoidRootPart").Position or nil
    end, ConfirmTarget = function(_o5119)
        return not GPOLibrary:IsHostileEnemy(_o5119)
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["NPC_Color"].Color
        end})
  end}, "NPC_Perception")
  Sections[_o5110]:ColorPicker({Name = "NPC Color", Default = Color3.fromRGB(0, 255, 0), Callback = function(_o5120)
  end}, "WriteHere")
  Sections[_o5110]:Divider()
  Sections[_o5110]:Toggle({Name = "Enable Fruit Perception", KeybindEnabled = true, Default = false, Callback = function(_o5121)
    if not _o5121 then
      if Maid.FruitESP ~= nil then
        Maid.FruitESP.Disable()
      end
      Maid.FruitESP = nil
      return
    end
    Maid.FruitESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "Fruits", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Fruit_Color"].Color}, {GetPosition = function(_o5122)
      local _o5123 = _o5122:FindFirstChildWhichIsA("BasePart")
      return _o5123 and _o5123.Position or nil
    end, ConfirmTarget = function(_o5124)
        return _o5124:IsA("Tool")
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Fruit_Color"].Color
        end})
  end}, "Fruit_Perception")
  Sections[_o5110]:ColorPicker({Name = "Fruit Color", Default = Color3.fromRGB(190, 200, 50), Callback = function(_o5125)
  end}, "WriteHere")
  Sections[_o5110]:Divider()
  Sections[_o5110]:Header({Name = "Game Mode Visuals"})
  Sections[_o5110]:Toggle({Name = "Enable Item Perception", KeybindEnabled = true, Default = false, Callback = function(_o5126)
    if not _o5126 then
      if Maid.ItemsESP ~= nil then
        Maid.ItemsESP.Disable()
      end
      Maid.ItemsESP = nil
      return
    end
    Maid.ItemsESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.Effects, "DroppedItems", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Item_Color"].Color, Update = {UpdateInterval = 0.5}, Independant = true}, {ConfirmTarget = function(_o5127)
      if _o5127:IsA("Model") and _o5127:FindFirstChildWhichIsA("ProximityPrompt", true) then
        local _o5128 = _o5127:FindFirstChildWhichIsA("ProximityPrompt", true)
        if _o5128.ObjectText:find("Chest") and not _o5127:GetAttribute("FightingStyle") then
          return false
        end
        return true
      end
      return false
    end, GetPosition = function(_o5129)
        local _o5130 = _o5129:GetAttribute("pos")
        if _o5130 then
          return _o5130
        end
        local _o5131 = _o5129:FindFirstChildWhichIsA("BasePart")
        if _o5131 then
          return _o5131.Position
        end
        return Vector3.new(0, 0, 0)
      end, GetName = function(_o5132)
          if _o5132:FindFirstChildWhichIsA("ProximityPrompt", true) then
            return _o5132:FindFirstChildWhichIsA("ProximityPrompt", true).ObjectText
          end
          return "Item"
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Item_Color"].Color
          end})
  end}, "Items_Perception")
  Sections[_o5110]:ColorPicker({Name = "Item Color", Default = Color3.fromRGB(168, 50, 102), Callback = function(_o5133)
  end}, "WriteHere")
  Sections[_o5110]:Divider()
  Sections[_o5110]:Toggle({Name = "Enable Medal Perception", KeybindEnabled = true, Default = false, Callback = function(_o5134)
    if not _o5134 then
      if Maid.MedalESP ~= nil then
        Maid.MedalESP.Disable()
      end
      Maid.MedalESP = nil
      return
    end
    Maid.MedalESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.Effects, "Medals", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Medal_Color"].Color, Independant = true}, {ConfirmTarget = function(_o5135)
      if _o5135:IsA("Model") and _o5135:GetAttribute("FightingStyle") then
        return true
      end
      return false
    end, GetPosition = function(_o5136)
        local _o5137 = _o5136:FindFirstChildWhichIsA("BasePart")
        if _o5137 then
          return _o5137.Position
        end
        return Vector3.new(0, 0, 0)
      end, GetName = function(_o5138)
          if _o5138:GetAttribute("FightingStyle") then
            return _o5138:GetAttribute("FightingStyle")
          end
          return "Medal"
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Medal_Color"].Color
          end})
  end}, "Medals_Perception")
  Sections[_o5110]:ColorPicker({Name = "Medal Color", Default = Color3.fromRGB(255, 36, 3), Callback = function(_o5139)
  end}, "WriteHere")
  Sections[_o5110]:Divider()
  Sections[_o5110]:Toggle({Name = "Enable Chest Perception", KeybindEnabled = true, Default = false, Callback = function(_o5140)
    if not _o5140 then
      if Maid.ChestESP ~= nil then
        Maid.ChestESP.Disable()
      end
      Maid.ChestESP = nil
      return
    end
    Maid.ChestESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "Chests", {ShowName = true, ShowDistance = true, DefaultESPColor = Color3.fromRGB(255, 255, 255), Update = {UpdateInterval = 0.5}, Independant = true}, {ConfirmTarget = function(_o5141)
      local _o5142 = NonomyLibrary:ReturnFeatures()
      if _o5141:IsA("Model") and _o5141:FindFirstChildWhichIsA("ProximityPrompt", true) then
        local _o5143 = _o5141:FindFirstChildWhichIsA("ProximityPrompt", true)
        if not _o5143.ObjectText:find("Chest") then
          return false
        end
        local _o5144 = _o5142["Chest_Options"]:GetSelected()
        if typeof(_o5144) == "table" then
          for _o5145, _o5146 in pairs(_o5144) do
            if _o5143.ObjectText == _o5146 then
              return true
            end
          end
        elseif tostring(_o5144) == _o5143.ObjectText then
          return true
        end
      end
      return false
    end, GetPosition = function(_o5147)
        local _o5148 = _o5147:GetAttribute("pos")
        if _o5148 then
          return _o5148
        end
        local _o5149 = _o5147:FindFirstChildWhichIsA("BasePart")
        if _o5149 then
          return _o5149.Position
        end
        return Vector3.new(0, 0, 0)
      end, GetName = function(_o5150)
          if _o5150:FindFirstChildWhichIsA("ProximityPrompt", true) then
            return _o5150:FindFirstChildWhichIsA("ProximityPrompt", true).ObjectText
          end
          return "Opened Chest"
        end, GetEntityColor = function(_o5151)
            if _o5151:FindFirstChildWhichIsA("ProximityPrompt", true) then
              return GPOLibrary.ChestColors[_o5151:FindFirstChildWhichIsA("ProximityPrompt", true).ObjectText] or Color3.fromRGB(255, 255, 255)
            end
            return
          end}, true)
  end}, "Chest_Perception")
  Sections[_o5110]:Dropdown({Name = "Chest Options", Search = true, Multi = true, Required = false, Options = {"Common Chest", "Uncommon Chest", "Rare Chest", "Epic Chest", "Legendary Chest", "Mythical Chest"}, Default = {"Common Chest", "Uncommon Chest", "Rare Chest", "Epic Chest", "Legendary Chest", "Mythical Chest"}, Callback = function(_o5152)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Sea One.lua"] = function(...)
  local _o5153 = "Sea One"
  Sections[_o5153]:Divider()
  Sections[_o5153]:Header({Name = "Second Sea"})
  Sections[_o5153]:Toggle({Name = "Unlock Second Sea", KeybindEnabled = true, Default = false, Callback = function(_o5154)
    if not _o5154 then
      Utility:KillMaidInstance("SecondSeaQuest")
      Utility:KillMaidInstance("SecondSeaChat")
      Utility:LoadAddon("UniversalAddon").CancelTeleport()
      return
    end
    Maid.SecondSeaQuest = task.spawn(function()
      local _o5155, _o5156, _o5157 = GPOLibrary.SecondSeaQuest, Utility:LoadAddon("UniversalAddon"), NonomyLibrary:ReturnFeatures()
      local _o5158, _o5159, _o5160 = _o5157["Second_Sea_Progress"], false, -math.huge
      while _o5157["Unlock_Second_Sea"].State do
        local _o5161 = false
        repeat
          local _o5162, _o5163 = GPOLibrary:GetSecondSeaStep(GPOLibrary:GetQuestProgress("Second Sea").Talked), Utility:GetCharacterTimeout()
          local _o5164 = _o5163 and _o5163:FindFirstChild("HumanoidRootPart")
          _o5158:UpdateName(_o5155.Steps[_o5162] or "Completed")
          _o5158:SetProgress(_o5162 - 1)
          if _o5162 > #_o5155.Steps then
            Utility:Notify("Sea One", "The Second Sea is unlocked.", 5)
            _o5157["Unlock_Second_Sea"]:UpdateState(false, true)
            return
          end
          if not GPOLibrary:MeetsSecondSeaLevel() then
            Utility:Notify("Sea One", "Reach level " .. _o5155.LevelRequirement .. " to unlock the Second Sea.", 5)
            _o5157["Unlock_Second_Sea"]:UpdateState(false, true)
            return
          end
          if not _o5164 or _o5164.Anchored then
            task.wait(1)
            _o5161 = true
            break
          end
          if _o5162 == 1 or _o5162 == 3 then
            if (GPOLibrary:GetGatekeeperPosition() - _o5164.Position).Magnitude > 25 then
              _o5156.TeleportToPosition(GPOLibrary:GetGatekeeperPosition())
              task.wait(1)
              _o5161 = true
              break
            end
            if not GPOLibrary:IsReverseGateLoaded() then
              task.wait(1)
              _o5161 = true
              break
            end
            Maid.SecondSeaChat = task.spawn(GPOLibrary.StartNPCChat, GPOLibrary, _o5155.Gatekeeper)
            local _o5165, _o5166 = os.clock(), false
            repeat
              task.wait(0.5)
              _o5166 = GPOLibrary:PressNPCChat() or _o5166
            until os.clock() - _o5165 > 3 and not GPOLibrary:IsNPCChatOpen() or os.clock() - _o5165 > 60
            if not _o5166 then
              Utility:Notify("Sea One", "Couldn't talk to Gatekeeper Puff.", 5)
              _o5157["Unlock_Second_Sea"]:UpdateState(false, true)
              return
            end
            if _o5162 == 1 then
              GPOLibrary:SetQuestProgress("Second Sea", "Talked", true)
            else
              repeat
                task.wait(0.5)
              until GPOLibrary:IsReverseGateOpen() and not _o5164.Anchored or os.clock() - _o5165 > 90
            end
          elseif _o5162 == 2 then
            local _o5167, _o5168 = GPOLibrary:GetWorldScrollPrompt(), (_o5155.WorldScroll - _o5164.Position).Magnitude
            if _o5168 > 8 and math.abs(_o5164.Position.Z - _o5155.WorldScroll.Z) > 6 then
              _o5156.TeleportToPosition(_o5155.ShrineApproach)
            elseif _o5168 > 8 then
              _o5156.TeleportToPosition(_o5155.WorldScroll + Vector3.new(0, 3, 0))
            elseif not _o5167 then
              if not _o5159 then
                _o5159 = true
                Utility:Notify("Sea One", "Waiting for the World Scroll to respawn.", 5)
              end
              task.wait(2)
            else
              _o5159 = false
              GPOLibrary:HoldProximityPrompt(_o5167)
              local _o5169 = os.clock()
              repeat
                task.wait(0.5)
              until GPOLibrary:HasItem("World Scroll") or os.clock() - _o5169 > 5
            end
          elseif _o5162 == 4 then
            if _o5163:FindFirstChild("inCombat") then
              task.wait(1)
              _o5161 = true
              break
            end
            if os.clock() - _o5160 > 20 then
              _o5160 = os.clock()
              Utility:AutoLoadTeleportOnce()
              GPOLibrary:TeleportToSea(_o5155.PlaceId)
            end
          end
          task.wait(1)
          _o5161 = true
        until true
        if not _o5161 then
          break
        end
      end
    end)
  end}, "WriteHere")
  local _o5170, _o5171 = pcall(GPOLibrary.GetSecondSeaStep, GPOLibrary, GPOLibrary:GetQuestProgress("Second Sea").Talked)
  _o5171 = _o5170 and _o5171 or 1
  Sections[_o5153]:ProgressBar({Name = GPOLibrary.SecondSeaQuest.Steps[_o5171] or "Completed", Default = _o5171 - 1, Minimum = 0, Maximum = #GPOLibrary.SecondSeaQuest.Steps, DisplayMethod = "Round", Suffix = "/" .. #GPOLibrary.SecondSeaQuest.Steps, Callback = function()
  end}, "Second_Sea_Progress")
  Sections[_o5153]:Divider()
  Sections[_o5153]:Header({Name = "Road To Armament"})
  Sections[_o5153]:Toggle({Name = "Learn Armament Haki", KeybindEnabled = true, Default = false, Callback = function(_o5172)
    if not _o5172 then
      Utility:KillMaidInstance("ArmamentQuest")
      Utility:KillMaidInstance("ArmamentFarm")
      return
    end
    local _o5173 = NonomyLibrary:ReturnFeatures()
    if not GPOLibrary:WaitForUserData() then
      Utility:Notify("Sea One", "Your data hasn't loaded yet, try again in a moment.", 5)
      _o5173["Learn_Armament_Haki"]:UpdateState(false, true)
      return
    end
    local _o5174, _o5175, _o5176 = GPOLibrary.RecommendedModule.ArmamentTraining, GPOLibrary:ReturnUserData().Stats, nil
    if GPOLibrary:IsArmamentLearned() then
      _o5176 = "You already know Armament Haki."
    elseif GPOLibrary:GetCurrentSea() ~= "FirstSea" then
      _o5176 = "Road to Armament is only in the First Sea."
    elseif _o5175.Level.Value < _o5174.LevelRequirement then
      _o5176 = "Reach level " .. _o5174.LevelRequirement .. " to take Road to Armament."
    elseif GPOLibrary:GetQuestState() ~= _o5174.QuestName and _o5175.Peli.Value < _o5174.Cost then
      _o5176 = "You need " .. _o5174.Cost .. " Peli to pay Ray."
    end
    if _o5176 then
      Utility:Notify("Sea One", _o5176, 5)
      _o5173["Learn_Armament_Haki"]:UpdateState(false, true)
      return
    end
    for _o5177, _o5178 in ipairs({"Enable_Level_Farming", "Enable_Farm_Nearest", "Enable_Nearest_Quest"}) do
      if _o5173[_o5178].State then
        _o5173[_o5178]:UpdateState(false, true)
      end
    end
    local _o5179 = false
    Maid.ArmamentFarm = AutoFarmLibrary.Initialize({EnableQuestGate = true, AggroChain = false, YOffset = 10, AttackTickRate = 0.029999999999999999, AttackRange = 20, Goal = function()
      local _o5180, _o5181 = GPOLibrary:GetQuestState()
      _o5179 = _o5179 or _o5180 == _o5174.QuestName and _o5181 >= _o5174.Amount or GPOLibrary:IsArmamentLearned()
      if _o5179 or _o5180 ~= _o5174.QuestName and _o5175.Peli.Value < _o5174.Cost then
        return nil
      end
      return _o5174
    end}, Utility:LoadAddon("AutoFarmAddon"))
    Maid.ArmamentFarm.Start()
    Maid.ArmamentQuest = task.spawn(function()
      while _o5173["Learn_Armament_Haki"].State do
        local _o5182 = false
        repeat
          local _o5183, _o5184 = GPOLibrary:GetQuestState()
          if _o5183 == _o5174.QuestName then
            _o5173["Armament_Progress"]:SetProgress(math.min(_o5184, _o5174.Amount))
          end
          if GPOLibrary:IsArmamentLearned() then
            _o5173["Armament_Progress"]:SetProgress(_o5174.Amount)
            Utility:Notify("Sea One", "Learned Armament Haki.", 5)
            _o5173["Learn_Armament_Haki"]:UpdateState(false, true)
            return
          end
          if _o5179 and _o5183 ~= _o5174.QuestName then
            task.wait(3)
            if GPOLibrary:IsArmamentLearned() then
              _o5182 = true
              break
            end
            Utility:Notify("Sea One", "Road to Armament ended without Armament Haki, check Ray.", 5)
            _o5173["Learn_Armament_Haki"]:UpdateState(false, true)
            return
          end
          if _o5183 ~= _o5174.QuestName and _o5175.Peli.Value < _o5174.Cost then
            Utility:Notify("Sea One", "You need " .. _o5174.Cost .. " Peli to pay Ray.", 5)
            _o5173["Learn_Armament_Haki"]:UpdateState(false, true)
            return
          end
          task.wait(1)
          _o5182 = true
        until true
        if not _o5182 then
          break
        end
      end
    end)
  end}, "WriteHere")
  local _o5185 = GPOLibrary.RecommendedModule and GPOLibrary.RecommendedModule.ArmamentTraining
  local _o5186 = _o5185 and _o5185.Amount or 25
  local _o5189, _o5190 = pcall(function()
    if GPOLibrary:IsArmamentLearned() then
      return _o5186
    end
    local _o5187, _o5188 = GPOLibrary:GetQuestState()
    return _o5187 == _o5185.QuestName and math.min(_o5188, _o5186) or 0
  end)
  Sections[_o5153]:ProgressBar({Name = "Yetis Defeated", Default = _o5189 and _o5190 or 0, Minimum = 0, Maximum = _o5186, DisplayMethod = "Round", Suffix = "/" .. _o5186, Callback = function()
  end}, "Armament_Progress")
  Sections[_o5153]:Divider()
  Sections[_o5153]:Header({Name = "Sky Walk"})
  Sections[_o5153]:Toggle({Name = "Learn Geppo", KeybindEnabled = true, Default = false, Callback = function(_o5191)
    if not _o5191 then
      Utility:KillMaidInstance("SkyWalkQuest")
      Utility:KillMaidInstance("SkyWalkChat")
      Utility:LoadAddon("UniversalAddon").CancelTeleport()
      return
    end
    local _o5192 = NonomyLibrary:ReturnFeatures()
    if not GPOLibrary:WaitForUserData() then
      Utility:Notify("Sea One", "Your data hasn't loaded yet, try again in a moment.", 5)
      _o5192["Learn_Geppo"]:UpdateState(false, true)
      return
    end
    local _o5193, _o5194, _o5195, _o5196 = GPOLibrary.SkyWalkQuest, GPOLibrary:ReturnUserData().Stats, _o5192["Sky_Walk_Progress"], nil
    _o5195:UpdateName(_o5193.Steps[GPOLibrary:GetSkyWalkStep()] or "Completed")
    _o5195:SetProgress(GPOLibrary:GetSkyWalkStep() - 1)
    if GPOLibrary:IsSkyWalkLearned() then
      _o5196 = "You already know Sky Walk."
    elseif GPOLibrary:GetCurrentSea() ~= "FirstSea" then
      _o5196 = "Yi teaches Sky Walk in the First Sea."
    elseif _o5194.Level.Value < _o5193.LevelRequirement then
      _o5196 = "Reach level " .. _o5193.LevelRequirement .. " to learn Sky Walk."
    elseif _o5194.Peli.Value < _o5193.Cost then
      _o5196 = "You need " .. _o5193.Cost .. " Peli to pay Yi."
    end
    if _o5196 then
      Utility:Notify("Sea One", _o5196, 5)
      _o5192["Learn_Geppo"]:UpdateState(false, true)
      return
    end
    Maid.SkyWalkQuest = task.spawn(function()
      local _o5197 = Utility:LoadAddon("UniversalAddon")
      while _o5192["Learn_Geppo"].State do
        local _o5198 = false
        repeat
          local _o5199, _o5200 = Utility:GetHumanoidRootPart(), Utility:GetHumanoid()
          if not _o5199 or not _o5200 or _o5199.Anchored then
            task.wait(1)
            _o5198 = true
            break
          end
          if (GPOLibrary:GetNPCWorldPosition(_o5193.Trainer, _o5193.TrainerFallback) - _o5199.Position).Magnitude > _o5193.TalkDistance then
            local _o5201 = _o5193.Approach[1]
            if (Vector3.new(_o5201.X, 0, _o5201.Z) - _o5199.Position * Vector3.new(1, 0, 1)).Magnitude > 6 then
              _o5197.TeleportToPosition(_o5201 + Vector3.new(0, 3, 0))
              task.wait(1)
              _o5198 = true
              break
            end
            for _o5202, _o5203 in ipairs(_o5193.Approach) do
              local _o5204 = os.clock()
              _o5200:MoveTo(_o5203)
              repeat
                task.wait(0.10000000000000001)
              until (Vector3.new(_o5203.X, 0, _o5203.Z) - _o5199.Position * Vector3.new(1, 0, 1)).Magnitude < 2 or os.clock() - _o5204 > 6 or not _o5192["Learn_Geppo"].State
            end
            if (GPOLibrary:GetNPCWorldPosition(_o5193.Trainer, _o5193.TrainerFallback) - _o5199.Position).Magnitude > _o5193.TalkDistance then
              Utility:Notify("Sea One", "Couldn't walk up to Yi.", 5)
              _o5192["Learn_Geppo"]:UpdateState(false, true)
              return
            end
          end
          if not Services.Workspace.NPCs:FindFirstChild(_o5193.Trainer) then
            task.wait(1)
            _o5198 = true
            break
          end
          Maid.SkyWalkChat = task.spawn(GPOLibrary.StartNPCChat, GPOLibrary, _o5193.Trainer)
          local _o5205, _o5206 = os.clock(), false
          repeat
            task.wait(0.5)
            _o5206 = GPOLibrary:PressNPCChat() or _o5206
          until os.clock() - _o5205 > 3 and not GPOLibrary:IsNPCChatOpen() or os.clock() - _o5205 > 60
          repeat
            task.wait(0.5)
          until GPOLibrary:IsSkyWalkLearned() or os.clock() - _o5205 > 65
          _o5195:UpdateName(_o5193.Steps[GPOLibrary:GetSkyWalkStep()] or "Completed")
          _o5195:SetProgress(GPOLibrary:GetSkyWalkStep() - 1)
          if GPOLibrary:IsSkyWalkLearned() then
            Utility:Notify("Sea One", "Learned Sky Walk.", 5)
          else
            Utility:Notify("Sea One", _o5206 and "Yi didn't teach Sky Walk, check your level and Peli." or "Couldn't talk to Yi.", 5)
          end
          _o5192["Learn_Geppo"]:UpdateState(false, true)
          return
        until true
        if not _o5198 then
          break
        end
      end
    end)
  end}, "WriteHere")
  local _o5207, _o5208 = pcall(GPOLibrary.GetSkyWalkStep, GPOLibrary)
  _o5208 = _o5207 and _o5208 or 1
  Sections[_o5153]:ProgressBar({Name = GPOLibrary.SkyWalkQuest.Steps[_o5208] or "Completed", Default = _o5208 - 1, Minimum = 0, Maximum = #GPOLibrary.SkyWalkQuest.Steps, DisplayMethod = "Round", Suffix = "/" .. #GPOLibrary.SkyWalkQuest.Steps, Callback = function()
  end}, "Sky_Walk_Progress")
end
_o4021["Games/Grand Piece Online/Features/Teleport Strikes.lua"] = function(...)
  local _o5209 = "Teleport Strikes"
  Sections[_o5209]:Toggle({Name = "Enable Strike Server Hop", KeybindEnabled = true, Default = false, Callback = function(_o5210)
    if not _o5210 then
      Utility:KillMaidInstance("StrikeServerHop")
      return
    end
    Maid.StrikeServerHop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Strike_Server_Hop"].State do
        local _o5211, _o5212 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
        local _o5213 = _o5212 and _o5212:GetAttribute("AntiCheatTriggers") or 0
        if _o5213 >= _o5211["Strike_Threshold"]:GetValue() then
          if _o5211["Save_Features"].State then
            Utility:AutoLoadTeleportOnce()
          end
          if _o5211["Strike_Action"]:GetSelected() == "Rejoin Private Server" and Utility:LoadAddon("UniversalAddon").RejoinServer(_o5211["Private_Server_Code"]:GetInput()) then
            Utility:Notify("Teleport Strikes", "Reached " .. _o5213 .. " strikes, rejoining private server.", 5)
          else
            Utility:Notify("Teleport Strikes", "Reached " .. _o5213 .. " strikes, hopping servers.", 5)
            _o5211["Session_ServerHop"]:RunCallback()
          end
          task.wait(10)
        end
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o5209]:CheckBox({Name = "Save Features", Default = true, Callback = function(_o5214)
  end}, "WriteHere")
  Sections[_o5209]:Slider({Name = "Strike Threshold", DisplayMethod = "Round", Minimum = 1, Maximum = 15, Default = 10, Callback = function(_o5215)
  end}, "WriteHere")
  Sections[_o5209]:Dropdown({Name = "Strike Action", Multi = false, Required = true, Options = {"Server Hop", "Rejoin Private Server"}, Default = 1, Callback = function(_o5216)
  end}, "WriteHere")
  Sections[_o5209]:Dropdown({Name = "Private Server Sea", Multi = false, Required = true, Options = {"Current Sea", "First Sea", "Second Sea"}, Default = 1, Callback = function(_o5217)
  end}, "WriteHere")
  Sections[_o5209]:Input({Name = "Private Server Code", Default = "", Placeholder = "Xy7Kp2Qa9L", Callback = function(_o5218)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Traveling Merchant.lua"] = function(...)
  local _o5219 = "Traveling Merchant"
  Sections[_o5219]:Toggle({Name = "Enable Auto Buy Merchant", KeybindEnabled = true, Default = false, Callback = function(_o5220)
    if not _o5220 then
      Utility:KillMaidInstance("MerchantAutoBuy")
      if Maid.MerchantTrip and coroutine.status(Maid.MerchantTrip) ~= "dead" then
        Utility:LoadAddon("UniversalAddon").CancelTeleport()
      end
      Utility:KillMaidInstance("MerchantTrip")
      return
    end
    Maid.MerchantAutoBuy = task.spawn(function()
      local _o5221, _o5222, _o5223, _o5224, _o5225, _o5226 = Utility:LoadAddon("UniversalAddon"), NonomyLibrary:ReturnFeatures(), {}, {}, {}
      local function _o5227()
        return GPOLibrary:GetPeli() - _o5222["Peli_Reserve"]:GetValue()
      end
      local function _o5228(_o5229)
        if _o5226 and workspace:GetServerTimeNow() >= _o5226 then
          _o5226, _o5223, _o5224, _o5225 = nil, {}, {}, {}
        end
        for _o5230, _o5231 in pairs(_o5229) do
          if _o5231 and (not _o5223[_o5230] or _o5224[_o5230] and _o5227() >= _o5224[_o5230]) then
            return true
          end
        end
        return false
      end
      while _o5222["Enable_Auto_Buy_Merchant"].State do
        local _o5232 = false
        repeat
          task.wait(3)
          local _o5233, _o5234 = GPOLibrary:GetMerchantPosition(), _o5222["Merchant_Items"]:GetOptions()
          if not _o5233 or not _o5228(_o5234) then
            _o5232 = true
            break
          end
          Maid.MerchantTrip = task.spawn(function()
            local _o5235, _o5236, _o5237 = GPOLibrary:GetMerchantPhone(), nil, nil
            if _o5235 then
              _o5236, _o5237 = GPOLibrary:OpenMerchantPhone(_o5235), true
            else
              local _o5238 = Utility:GetHumanoidRootPart()
              if _o5238 and (_o5238.Position - _o5233).Magnitude > 15 and not _o5221.TeleportToPosition(_o5233 + Vector3.new(0, 3, 0)) then
                return
              end
              _o5236, _o5237 = GPOLibrary:OpenMerchantShop()
            end
            if not _o5236 then
              return
            end
            local _o5239, _o5240 = GPOLibrary:GetMerchantStock(_o5236), _o5236:GetAttribute("NextRefresh")
            if _o5226 ~= _o5240 then
              _o5226, _o5223, _o5224, _o5225 = _o5240, {}, {}, {}
            end
            for _o5241, _o5242 in pairs(_o5234) do
              local _o5243 = _o5242 and _o5239[_o5241]
              _o5223[_o5241] = true
              _o5224[_o5241] = nil
              while _o5243 and _o5243.remaining > 0 and _o5222["Enable_Auto_Buy_Merchant"].State do
                if _o5243.priceType == "Peli" and _o5227() < _o5243.price then
                  _o5224[_o5241] = _o5243.price
                  if not _o5225[_o5241] then
                    _o5225[_o5241] = true
                    Utility:Notify("Traveling Merchant", "Not enough Peli for " .. _o5241 .. ", you need " .. _o5243.price - _o5227() .. " more.", 5)
                  end
                  break
                end
                local _o5244, _o5245, _o5246 = GPOLibrary:BuyMerchantItem(_o5236, _o5241)
                if not _o5244 then
                  Utility:Notify("Traveling Merchant", _o5246 or "Could not buy " .. _o5241 .. ".", 5)
                  break
                end
                _o5243.remaining = _o5245 or _o5243.remaining - 1
                Utility:Notify("Traveling Merchant", "Bought " .. _o5241 .. " for " .. _o5243.price .. " " .. _o5243.priceType .. ".", 5)
                local _o5247 = _o5222["DiscordWebhookLink"]:GetInput()
                if Webhook:ValidateInput(_o5247) then
                  task.spawn(Webhook.SendEventMessage, Webhook, _o5247, "Alert", {Source = "Grand Piece Online", Title = "Bought " .. _o5241, Message = "Price: " .. _o5243.price .. " " .. _o5243.priceType .. "\nPeli Left: " .. GPOLibrary:GetPeli(), Type = "Success"})
                end
                task.wait(0.40000000000000002)
              end
            end
            if _o5237 then
              GPOLibrary:CloseMerchantShop(_o5236)
            end
            if _o5235 and Utility:GetHumanoid() then
              Utility:GetHumanoid():UnequipTools()
            end
          end)
          while Maid.MerchantTrip and coroutine.status(Maid.MerchantTrip) ~= "dead" do
            task.wait(0.5)
          end
          _o5232 = true
        until true
        if not _o5232 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5219]:Slider({Name = "Peli Reserve", DisplayMethod = "Round", Minimum = 0, Maximum = 1000000, Default = 0, Callback = function(_o5248)
  end}, "WriteHere")
  Sections[_o5219]:Dropdown({Name = "Merchant Items", Search = true, Multi = true, Required = false, Options = GPOLibrary.MerchantItems, Default = {}, Callback = function(_o5249)
  end}, "WriteHere")
end
_o4021["Games/Grand Piece Online/Features/Water Cheats.lua"] = function(...)
  local _o5250 = "Water Cheats"
  Sections[_o5250]:SubLabel({Text = "Warning, water logias are client sided."})
  Sections[_o5250]:Toggle({Name = "Enable Logia Water Walk", KeybindEnabled = true, Default = false, Callback = function(_o5251)
    Utility:KillMaidInstance("WaterWalkLogia")
    if not _o5251 then
      return
    end
    local _o5252, _o5253 = Utility:GetPlayer(), {}
    for _o5254, _o5255 in ipairs(Services.ReplicatedStorage.Util.WaterLogia:GetChildren()) do
      local _o5256 = false
      repeat
        if not _o5255:IsA("ModuleScript") or not _o5255.Name:match("-") then
          _o5256 = true
          break
        end
        local _o5257 = require(_o5255)
        local _o5258 = rawget(_o5257, "start")
        if typeof(_o5258) ~= "function" then
          _o5256 = true
          break
        end
        local _o5261 = newcclosure(function(_o5259, _o5260, ...)
          if _o5260 == _o5252 and NonomyLibrary:ReturnFeatures()["Water_Walk_Logia"].State then
            _o5260 = nil
          end
          return _o5258(_o5259, _o5260, ...)
        end)
        _o5253[_o5257] = {Owned = _o5258, Wrapped = _o5261}
        _o5257.start = _o5261
        _o5256 = true
      until true
      if not _o5256 then
        break
      end
    end
    Maid.WaterWalkLogia = function()
      for _o5262, _o5263 in pairs(_o5253) do
        if rawget(_o5262, "start") == _o5263.Wrapped then
          _o5262.start = _o5263.Owned
        end
      end
      Utility:HookIndex("WaterWalkLogia", nil)
      GPOLibrary:RefreshDevilFruitListeners()
    end
    Utility:HookIndex("WaterWalkLogia", function(_o5264, _o5265)
      if _o5265 ~= "Value" or tostring(_o5264) ~= "DF" or not GPOLibrary:IsCallFromSource({"WaterLogia"}) then
        return false
      end
      return true, NonomyLibrary:ReturnFeatures()["Water_Logia_Choice"]:GetSelected() or "Magu-Magu"
    end)
    GPOLibrary:RefreshDevilFruitListeners()
  end}, "Water_Walk_Logia")
  Sections[_o5250]:Dropdown({Name = "Water Logia Choice", Search = true, Multi = false, Required = true, Options = GPOLibrary:ReturnAllWaterLogias(), Default = 1, Callback = function(_o5266)
  end}, "WriteHere")
  Sections[_o5250]:Divider()
  Sections[_o5250]:Toggle({Name = "Enable No Drown", KeybindEnabled = true, Default = false, Callback = function(_o5267)
    Utility:KillMaidInstance("NoDrown")
    Utility:KillMaidInstance("NoDrownSurface")
    if not _o5267 then
      return
    end
    local _o5268, _o5269 = getrenv()._G, false
    Maid.NoDrown = function()
      Utility:HookIndex("NoDrown", nil)
      if _o5269 then
        _o5268.swimmingAscension = false
      end
    end
    Utility:HookIndex("NoDrown", function(_o5270, _o5271)
      if _o5271 ~= "Value" or tostring(_o5270) ~= "DF" or not GPOLibrary:IsCallFromSource({"Swim"}) then
        return false
      end
      return true, ""
    end)
    Maid.NoDrownSurface = Services.RunService.Heartbeat:Connect(function()
      local _o5272, _o5273 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), Utility:GetCharacterTimeout() and Utility:GetHumanoid()
      local _o5274 = _o5272 and _o5268.swimming == true and _o5268.getWavePosition and _o5272.Position.Y - _o5268.getWavePosition(_o5272.Position)
      if _o5274 and _o5274 < -2 then
        _o5269 = true
        _o5268.swimmingAscension = true
        if _o5273 and _o5273.FloorMaterial ~= Enum.Material.Air then
          _o5272.CFrame = _o5272.CFrame + Vector3.new(0, -1.5 - _o5274, 0)
        end
      elseif _o5269 and (not _o5274 or _o5274 > -1.5) then
        _o5269 = false
        _o5268.swimmingAscension = false
      end
    end)
  end}, "No_Drown")
end
_o4021["Games/Grand Piece Online/Features/Webhooks.lua"] = function(...)
  local _o5275 = "Webhooks"
  Sections[_o5275]:Toggle({Name = "Enable Fish Logging", KeybindEnabled = true, Default = false, Callback = function(_o5276)
    if not _o5276 then
      Utility:KillMaidInstance("FishWebhookLogs")
      Utility:KillMaidInstance("FishInventoryConnection")
      return
    end
    Maid.FishWebhookLogs = task.spawn(function()
      local _o5277 = GPOLibrary:GetInventory(true)
      local _o5278 = Services.HttpService:JSONDecode(_o5277.Value)
      Maid.FishInventoryConnection = _o5277:GetPropertyChangedSignal("Value"):Connect(function()
        local _o5279, _o5280 = Services.HttpService:JSONDecode(_o5277.Value), NonomyLibrary:ReturnFeatures()
        local _o5281 = _o5280["DiscordWebhookLink"]:GetInput()
        for _o5282, _o5283 in pairs(_o5279) do
          local _o5284, _o5285 = _o5278[_o5282] or 0, GPOLibrary:GetFishInfo(_o5282)
          if _o5285 and _o5283 > _o5284 and Webhook:ValidateInput(_o5281) then
            task.spawn(Webhook.SendEventMessage, Webhook, _o5281, "Alert", {Source = "Grand Piece Online", Title = "Caught " .. _o5282, Message = "Rarity: " .. _o5285 .. "\nTotal: " .. _o5283, Type = "Info"})
          end
        end
        _o5278 = _o5279
      end)
    end)
  end}, "Enable_Webhook_Logging")
  Sections[_o5275]:Toggle({Name = "Enable Candy Logging", KeybindEnabled = true, Default = false, Callback = function(_o5286)
    if not _o5286 then
      Utility:KillMaidInstance("CandyWebhookLogs")
      return
    end
    Maid.CandyWebhookLogs = task.spawn(function()
      local _o5287, _o5288, _o5289, _o5290, _o5291, _o5292 = NonomyLibrary:ReturnFeatures(), GPOLibrary:GetHalloweenCandy(), false, false, 0, os.clock()
      local function _o5293(_o5294, _o5295, _o5296)
        local _o5297 = _o5287["DiscordWebhookLink"]:GetInput()
        if Webhook:ValidateInput(_o5297) then
          task.spawn(Webhook.SendEventMessage, Webhook, _o5297, "Alert", {Source = "Grand Piece Online", Title = _o5294, Message = _o5295, Type = _o5296})
        end
      end
      while _o5287["Enable_Candy_Logging"].State do
        task.wait(1)
        local _o5298, _o5299, _o5300 = GPOLibrary:GetHalloweenCandy(), GPOLibrary:GetCandyBag(_o5287["Equip_Bag"]:GetSelected())
        local _o5301 = Utility:GetHumanoid()
        local _o5302, _o5303, _o5304 = _o5301 ~= nil and _o5301.Health <= 0, _o5299 ~= nil and _o5298 >= _o5300, _o5299 and _o5299.Name .. " (" .. _o5298 .. "/" .. _o5300 .. ")" or "No bag"
        _o5291 = _o5291 + math.max(_o5298 - _o5288, 0)
        _o5288 = _o5298
        if _o5303 and not _o5289 and _o5287["Notify_On_Bag_Full"].State then
          _o5293("Candy Bag Full", "Bag: " .. _o5304, "Warning")
        end
        if _o5302 and not _o5290 and _o5287["Notify_On_Death"].State then
          _o5293("You Died", "Candy: " .. _o5298, "Error")
        end
        _o5289, _o5290 = _o5303, _o5302
        local _o5305 = _o5287["Candy_Report_Interval"]:GetValue()
        if _o5305 > 0 and os.clock() - _o5292 >= _o5305 * 60 then
          _o5293("Candy Report", "Bag: " .. _o5304 .. "\nGained: +" .. _o5291, "Info")
          _o5291, _o5292 = 0, os.clock()
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5275]:Toggle({Name = "Enable Item Logging", KeybindEnabled = true, Default = false, Callback = function(_o5306)
    if not _o5306 then
      Utility:KillMaidInstance("ItemInventoryConnection")
      return
    end
    local _o5307 = GPOLibrary:GetInventory(true)
    local _o5308 = Services.HttpService:JSONDecode(_o5307.Value)
    Maid.ItemInventoryConnection = _o5307:GetPropertyChangedSignal("Value"):Connect(function()
      local _o5309, _o5310 = pcall(Services.HttpService.JSONDecode, Services.HttpService, _o5307.Value)
      if not _o5309 or type(_o5310) ~= "table" then
        return
      end
      local _o5311 = NonomyLibrary:ReturnFeatures()
      local _o5312, _o5313 = _o5311["DiscordWebhookLink"]:GetInput(), _o5311["Watched_Items"]:GetSelected()
      for _o5314, _o5315 in ipairs(typeof(_o5313) == "table" and _o5313 or {_o5313}) do
        if (tonumber(_o5310[_o5315]) or 0) > (tonumber(_o5308[_o5315]) or 0) and Webhook:ValidateInput(_o5312) then
          task.spawn(Webhook.SendEventMessage, Webhook, _o5312, "Alert", {Source = "Grand Piece Online", Title = "Obtained " .. _o5315, Message = "Item: " .. _o5315, Type = "Success"})
        end
      end
      _o5308 = _o5310
    end)
  end}, "WriteHere")
  Sections[_o5275]:Button({Name = "Test Discord Webhook", KeybindEnabled = true, Callback = function()
    Webhook:TestDiscordWebhook(NonomyLibrary:ReturnFeatures()["DiscordWebhookLink"]:GetInput())
  end}, "WriteHere")
  Sections[_o5275]:CheckBox({Name = "Notify On Fruit Stored", PreferenceGroup = "Webhooks", Default = false, Callback = function(_o5316)
  end}, "WebhookEnabled"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "WebhookEnabled"))
  Sections[_o5275]:CheckBox({Name = "Notify On Bag Full", Default = true, Callback = function(_o5317)
  end}, "WriteHere")
  Sections[_o5275]:CheckBox({Name = "Notify On Purchase", Default = true, Callback = function(_o5318)
  end}, "WriteHere")
  Sections[_o5275]:CheckBox({Name = "Notify On Upgrade", Default = true, Callback = function(_o5319)
  end}, "WriteHere")
  Sections[_o5275]:CheckBox({Name = "Notify On Tung Tung Club", Default = true, Callback = function(_o5320)
  end}, "WriteHere")
  Sections[_o5275]:CheckBox({Name = "Notify On Death", Default = false, Callback = function(_o5321)
  end}, "WriteHere")
  Sections[_o5275]:Slider({Name = "Candy Report Interval", DisplayMethod = "Round", Minimum = 0, Maximum = 120, Default = 30, Callback = function(_o5322)
  end}, "WriteHere")
  Sections[_o5275]:Dropdown({Name = "Watched Items", Search = true, Multi = true, Required = false, Options = {"Verity", "Nightfall Aura", "Brand of Sacrifice"}, Default = {"Verity", "Nightfall Aura", "Brand of Sacrifice"}, Callback = function(_o5323)
  end}, "WriteHere")
  Sections[_o5275]:Input({Name = "Discord Webhook URL", PreferenceGroup = "Webhooks", Placeholder = "https://discord.com/api/webhooks/...", AcceptedCharacters = "All", Callback = function(_o5324)
  end}, "DiscordWebhookLink"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "DiscordWebhookLink"))
end
_o4021["Games/Grand Piece Online/Library/GPOLibrary.lua"] = function(...)
  local _o5325 = {}
  _o5325.CachedQuestGivers = {}
  _o5325.CachedQuestTypes = {}
  _o5325.CachedQuestStages = {}
  _o5325.BannedQuestMobs = {"Gravito", "Marine Fort", "Zombie Knight", "Monkey", "Gorilla King", "Krieg Pirate", "Scientist", "Crab Minion"}
  local function _o5326(_o5327, ...)
    local _o5328 = _o5327
    for _o5329, _o5330 in ipairs({...}) do
      if not _o5328 then
        return nil
      end
      _o5328 = _o5328:FindFirstChild(_o5330)
    end
    return _o5328
  end
  local function _o5331(_o5332, ...)
    local _o5333 = _o5326(_o5332, ...)
    if not _o5333 or not _o5333:IsA("ModuleScript") then
      return nil
    end
    local _o5334, _o5335 = pcall(require, _o5333)
    if not _o5334 then
      return nil
    end
    return _o5335
  end
  _o5325.ResolveInstance = _o5326
  _o5325.ResolveModule = _o5331
  _o5325.Modules = Services.ReplicatedStorage:FindFirstChild("Modules")
  _o5325.Events = Services.ReplicatedStorage:FindFirstChild("Events")
  _o5325.ToolInformation = _o5331(_o5325.Modules, "ToolDesc") or {}
  _o5325.HumanoidChecks = _o5331(_o5325.Modules, "HumanoidChecks") or {}
  _o5325.RecommendedModule = _o5331(_o5325.Modules, "Client", "UIController", "Guis", "Core", "QuestTracker", "Recommended")
  setmetatable(_o5325, {__index = function(_o5336, _o5337)
    if _o5337 == "RecommendedModule" then
      local _o5338 = _o5331(rawget(_o5336, "Modules") or Services.ReplicatedStorage:FindFirstChild("Modules"), "Client", "UIController", "Guis", "Core", "QuestTracker", "Recommended")
      rawset(_o5336, _o5337, _o5338)
      return _o5338
    end
  end})
  local function _o5339()
    local _o5340 = _o5326(_o5325.Events, "Quest")
    if not _o5340 then
      return {}
    end
    local _o5341, _o5342 = pcall(function()
      return _o5340:InvokeServer({"getQuestLocations"})
    end)
    if _o5341 and _o5342 then
      return _o5342
    end
    return {}
  end
  _o5325.CachedPositions = _o5339()
  function _o5325.GetNPCPosition(_o5343, _o5344)
    if not _o5344 then
      return nil
    end
    local _o5345 = _o5325.CachedPositions[_o5344]
    if _o5345 then
      return _o5345
    end
    _o5325.CachedPositions = _o5339()
    return _o5325.CachedPositions[_o5344]
  end
  local _o5346, _o5347, _o5348, _o5349, _o5350, _o5351, _o5352, _o5353, _o5354, _o5355, _o5356, _o5357, _o5358, _o5359, _o5360, _o5361 = {["Kilo"] = "Common", ["Suke"] = "Common", ["Spin"] = "Common", ["Heal"] = "Common", ["Bari"] = "Rare", ["Barrier"] = "Rare", ["Mero"] = "Rare", ["Love"] = "Rare", ["Horo"] = "Rare", ["Hollow"] = "Rare", ["Gomu"] = "Rare", ["Rubber"] = "Rare", ["Bomu"] = "Rare", ["Bomb"] = "Rare", ["Yomi"] = "Epic", ["Revive"] = "Epic", ["Spring"] = "Epic", ["Bane"] = "Epic", ["Kira"] = "Epic", ["Diamond"] = "Epic", ["Mera"] = "Legendary", ["Flame"] = "Legendary", ["Pika"] = "Legendary", ["Light"] = "Legendary", ["Hie"] = "Legendary", ["Ice"] = "Legendary", ["Magu"] = "Legendary", ["Magma"] = "Legendary", ["Goro"] = "Legendary", ["Gura"] = "Legendary", ["Tremor"] = "Legendary", ["Zushi"] = "Legendary", ["Gravity"] = "Legendary", ["Suna"] = "Legendary", ["Sand"] = "Legendary", ["Ito"] = "Legendary", ["String"] = "Legendary", ["Paw"] = "Legendary", ["Nikyu"] = "Legendary", ["Yuki"] = "Legendary", ["Snow"] = "Legendary", ["Kage"] = "Legendary", ["Shadow"] = "Legendary", ["Yami"] = "Legendary", ["Dark"] = "Legendary", ["Goru"] = "Legendary", ["Gold"] = "Legendary", ["Moku"] = "Legendary", ["Smoke"] = "Legendary", ["Biscuit"] = "Legendary", ["Tori"] = "Mythical", ["Phoenix"] = "Mythical", ["Mochi"] = "Mythical", ["Ope"] = "Mythical", ["Operation"] = "Mythical", ["Venom"] = "Mythical", ["Doku"] = "Mythical", ["Buddha"] = "Mythical", ["Daibutsu"] = "Mythical", ["Pteranodon"] = "Mythical", ["Dragon"] = "Mythical", ["Soul"] = "Mythical", ["Leopard"] = "Mythical"}, {Common = Color3.fromRGB(140, 140, 140), Rare = Color3.fromRGB(120, 197, 255), Epic = Color3.fromRGB(150, 120, 255), Legendary = Color3.fromRGB(239, 255, 120)}, {[3978370137] = "FirstSea", [7465136166] = "SecondSea"}, {["skyWalk"] = true, ["Rokushiki"] = 10, ["BlackLeg"] = 10}, {"Geppo", "InputCallbacks"}, {"Stun", "knockback", "Dizzed", "frozen"}, 0.25, 0.14999999999999999, 1.5, 2, 5, 4, {DragonHybird = "Dragon-Dragon", BuddhaHybird = "Buddha-Buddha"}, {"BuddhaMode", "PteraMode", "ToriFullForm", "VenomDemon", "LeopardHybird", "BiscuitCommander"}, {BuddhaMode = 1, PteraMode = 0.37, ToriFullForm = 0.37, VenomDemon = 1.1000000000000001, VenomDemonModel = 1.1000000000000001, BlackLeg = 0.28999999999999998, FishmanKarate = 0.28999999999999998, DragonClaw = 0.28999999999999998, ["Iron Fist"] = 0.29999999999999999, ["Abyssal Karate"] = 0.28999999999999998, ["MochiV2-MochiV2"] = 0.26000000000000001, LeopardHybird = 0.57999999999999996, BiscuitCommander = 0.59999999999999998}, {MaximumHoverHeight = 15, KillAuraHitDelay = 0.029999999999999999, RetraceTriggerDistance = 80, RetraceArriveDistance = 20}
  function _o5325.ReturnUserData(_o5362)
    return Services.ReplicatedStorage:FindFirstChild("Stats" .. Utility:GetPlayer().Name)
  end
  function _o5325.IsUserDataReady(_o5363)
    local _o5364 = _o5363:ReturnUserData()
    return _o5364 ~= nil and _o5364:FindFirstChild("Stats") ~= nil and _o5363.RecommendedModule ~= nil
  end
  function _o5325.WaitForUserData(_o5365, _o5366)
    local _o5367 = os.clock() + (_o5366 or 30)
    while not _o5365:IsUserDataReady() and os.clock() < _o5367 do
      task.wait(0.5)
    end
    return _o5365:IsUserDataReady()
  end
  function _o5325.GetInventory(_o5368, _o5369)
    return _o5369 and _o5368:ReturnUserData().Inventory.Inventory or _o5368:ReturnUserData().Inventory.Inventory.Value
  end
  function _o5325.ReturnCurrentWeaponInfo(_o5370)
    if not Utility:GetCharacter():FindFirstChildWhichIsA("Tool") then
      return
    end
    local _o5371 = Utility:GetCharacter():FindFirstChildWhichIsA("Tool")
    if not _o5371:GetAttribute("Category") or _o5371:GetAttribute("Category") ~= "Weapons" then
      return
    end
    if _o5371:GetAttribute("devilFruit") then
      return "Devil Fruit"
    end
    if _o5325.ToolInformation[_o5371.Name] and _o5325.ToolInformation[_o5371.Name].Type ~= "Gun" then
      return "Weapon"
    elseif _o5325.ToolInformation[_o5371.Name] and _o5325.ToolInformation[_o5371.Name].Type == "Gun" then
      return "Gun"
    end
    return "Melee"
  end
  _o5325.WeaponTypeStats = {Melee = "Strength", Weapon = "SwordMastery", ["Devil Fruit"] = "DevilFruitMastery", Gun = "GunMastery"}
  function _o5325.GetBestWeaponType(_o5372)
    if not _o5372:IsUserDataReady() then
      return
    end
    local _o5373 = {Melee = true}
    for _o5374, _o5375 in ipairs({Utility:GetUserBackpack(), Utility:GetCharacter()}) do
      for _o5376, _o5377 in ipairs(_o5375 and _o5375:GetChildren() or {}) do
        local _o5378 = false
        repeat
          if not _o5377:IsA("Tool") or _o5377:GetAttribute("Category") ~= "Weapons" then
            _o5378 = true
            break
          end
          local _o5379 = _o5325.ToolInformation[_o5377.Name]
          if _o5377:GetAttribute("devilFruit") then
            _o5373["Devil Fruit"] = true
          elseif _o5379 and _o5379.Type == "Gun" then
            _o5373.Gun = true
          elseif _o5379 then
            _o5373.Weapon = true
          end
          _o5378 = true
        until true
        if not _o5378 then
          break
        end
      end
    end
    local _o5380, _o5381, _o5382 = _o5372:ReturnUserData().Stats, "Melee", -1
    for _o5383, _o5384 in pairs(_o5325.WeaponTypeStats) do
      local _o5385 = _o5380:FindFirstChild(_o5384)
      local _o5386 = _o5385 and _o5385.Value or 0
      if _o5373[_o5383] and (_o5386 > _o5382 or _o5386 == _o5382 and _o5383 == "Melee") then
        _o5381, _o5382 = _o5383, _o5386
      end
    end
    return _o5381
  end
  function _o5325.EquipWeaponType(_o5387, _o5388)
    if not Utility:GetCharacter() then
      return
    end
    local _o5389 = Utility:GetHumanoid()
    if not _o5389 then
      return
    end
    _o5389:UnequipTools()
    for _o5390, _o5391 in pairs(Utility:GetUserBackpack():GetChildren()) do
      local _o5392 = false
      repeat
        if not _o5391:GetAttribute("Category") or _o5391:GetAttribute("Category") ~= "Weapons" then
          _o5392 = true
          break
        end
        if _o5388 == "Devil Fruit" then
          if _o5391:GetAttribute("devilFruit") then
            _o5389:EquipTool(_o5391)
            break
          end
        elseif _o5388 == "Weapon" then
          if _o5325.ToolInformation[_o5391.Name] and _o5325.ToolInformation[_o5391.Name].Type ~= "Gun" and not _o5391:GetAttribute("devilFruit") then
            _o5389:EquipTool(_o5391)
            break
          end
        elseif _o5388 == "Gun" then
          if _o5325.ToolInformation[_o5391.Name] and _o5325.ToolInformation[_o5391.Name].Type == "Gun" then
            _o5389:EquipTool(_o5391)
            break
          end
        else
          if not _o5325.ToolInformation[_o5391.Name] and not _o5391:GetAttribute("devilFruit") then
            _o5389:EquipTool(_o5391)
            break
          end
        end
        _o5392 = true
      until true
      if not _o5392 then
        break
      end
    end
  end
  function _o5325.EnableArmHaki(_o5393)
    local _o5394 = _o5393:ReturnUserData()
    if not _o5394 then
      return false
    end
    if _o5394.Stats.BusoMastery.Value <= 0 or _o5394.BusoBar.Value < _o5394.BusoBar.MaxValue * 0.10000000000000001 then
      return false
    end
    local _o5395 = Utility:GetCharacter()
    if not _o5395 then
      return false
    end
    if _o5395:FindFirstChild("BusoMelee") then
      return false
    end
    Services.ReplicatedStorage:FindFirstChild("Events"):FindFirstChild("Haki"):FireServer("Buso")
    return true
  end
  function _o5325.EnableObservationHaki(_o5396)
    local _o5397 = _o5396:ReturnUserData()
    if not _o5397 then
      return false
    end
    if _o5397.Stats.KenMastery.Value < 1 or _o5397.KenBar.Value < 1 then
      return false
    end
    local _o5398, _o5399 = _o5331(Services.ReplicatedStorage, "KenHaki"), _o5396:GetInputCallback("Ken")
    if not _o5398 or _o5398.On or not _o5399 then
      return false
    end
    _o5399:PC_Activate()
    return true
  end
  function _o5325.HasItem(_o5400, _o5401)
    local _o5402 = Utility:GetPlayer()
    if _o5402.Backpack:FindFirstChild(_o5401) or _o5402.Character and _o5402.Character:FindFirstChild(_o5401) then
      return true
    end
    local _o5403, _o5404 = pcall(Services.HttpService.JSONDecode, Services.HttpService, _o5400:GetInventory())
    return _o5403 and type(_o5404) == "table" and (tonumber(_o5404[_o5401]) or 0) > 0
  end
  function _o5325.GetDungeonFarmSettings(_o5405)
    return _o5361
  end
  function _o5325.IsPositionValid(_o5406, _o5407)
    if not _o5407 then
      return false
    end
    if _o5407.X ~= _o5407.X or _o5407.Y ~= _o5407.Y or _o5407.Z ~= _o5407.Z then
      return false
    end
    if math.abs(_o5407.X) == math.huge or math.abs(_o5407.Y) == math.huge or math.abs(_o5407.Z) == math.huge then
      return false
    end
    return math.abs(_o5407.Y) <= 10000
  end
  function _o5325.GetSafeTargetY(_o5408, _o5409, _o5410, _o5411, _o5412)
    if _o5409 ~= _o5409 or math.abs(_o5409) == math.huge then
      return _o5410 and _o5410 + _o5411 or _o5412
    end
    if _o5410 and (_o5409 > _o5410 + 50 or _o5409 < _o5410 - 20) then
      return _o5410 + _o5411
    end
    return _o5409
  end
  function _o5325.GetHoverTargetY(_o5413, _o5414, _o5415, _o5416, _o5417, _o5418)
    local _o5419 = _o5413:GetFloorHeight(_o5414, _o5417) or _o5416 or _o5418
    local _o5420 = _o5419 + _o5361.MaximumHoverHeight
    return _o5413:GetSafeTargetY(math.min(_o5414.Y + _o5415, _o5420), _o5416, _o5415, _o5418)
  end
  function _o5325.SteerFloatTowards(_o5421, _o5422, _o5423, _o5424, _o5425, _o5426)
    local _o5427 = _o5424 - _o5423.Position
    if _o5427.Magnitude > _o5426 and _o5427.Magnitude > 0.10000000000000001 then
      _o5422.Velocity = _o5427.Unit * _o5425
      return false
    end
    _o5422.Velocity = Vector3.new(0, 0, 0)
    return true
  end
  function _o5325.FaceEnemy(_o5428, _o5429, _o5430)
    local _o5431 = _o5429.Position
    local _o5432 = Vector3.new(_o5430.X - _o5431.X, 0, _o5430.Z - _o5431.Z)
    if _o5432.Magnitude <= 0.10000000000000001 then
      return
    end
    _o5429.CFrame = CFrame.new(_o5431, Vector3.new(_o5430.X, _o5431.Y, _o5430.Z))
  end
  function _o5325.GetDungeonSafeYLevel(_o5433)
    local _o5434 = Services.Workspace.Islands:FindFirstChild("SpawnPoint", true)
    if _o5434 then
      return _o5434.Position.Y
    end
    local _o5435 = Utility:GetHumanoidRootPart()
    return _o5435 and _o5435.Position.Y or nil
  end
  function _o5325.GetDungeonSpawnPosition(_o5436)
    local _o5437 = Services.Workspace.Islands:FindFirstChild("SpawnPoint", true)
    if _o5437 then
      return _o5437.Position
    end
    local _o5438 = Utility:GetHumanoidRootPart()
    return _o5438 and _o5438.Position or nil
  end
  function _o5325.IsCallFromSource(_o5439, _o5440, _o5441)
    for _o5442 = 2, _o5441 or 10 do
      local _o5443, _o5444 = pcall(debug.getinfo, _o5442, "s")
      if not _o5443 or not _o5444 or not _o5444.source then
        return false
      end
      for _o5445, _o5446 in ipairs(_o5440) do
        if _o5444.source:find(_o5446) then
          return true
        end
      end
    end
    return false
  end
  function _o5325.GetGeppoValueOverride(_o5447, _o5448)
    local _o5449 = _o5349[tostring(_o5448)]
    if _o5449 == nil then
      return nil
    end
    if not _o5447:IsCallFromSource(_o5350) then
      return nil
    end
    return _o5449
  end
  function _o5325.GetInputCallback(_o5450, _o5451)
    local _o5456, _o5457 = pcall(function()
      local _o5452 = Utility:GetPlayer()
      local _o5453 = _o5452 and _o5452:FindFirstChild("Backpack")
      local _o5454 = _o5453 and _o5453:FindFirstChild("InputCallbacks")
      if not _o5454 then
        return nil
      end
      local _o5455 = require(_o5454)
      return _o5455 and _o5455.Callbacks and _o5455.Callbacks[_o5451]
    end)
    if not _o5456 then
      return nil
    end
    return _o5457
  end
  function _o5325.IsNoclipCountedPart(_o5458, _o5459)
    if _o5459:IsA("Part") then
      return _o5459.Shape == Enum.PartType.Block
    end
    return _o5459:IsA("MeshPart") and _o5459.CollisionFidelity == Enum.CollisionFidelity.Box
  end
  function _o5325.GetFreeSpeedLimit(_o5460, _o5461)
    if _o5461:GetAttribute("MovementSprintActive") ~= true then
      return 19.199999999999999
    end
    return (_o5461:GetAttribute("sulongTransformed") == true and 35 or 25) * 1.2
  end
  function _o5325.GetGroundSpeedLimit(_o5462, _o5463)
    local _o5464, _o5465 = _o5462:GetFreeSpeedLimit(_o5463) / 1.2, tonumber(_o5463:GetAttribute("SpeedBypass")) or 0
    if _o5465 > 0 or _o5463:GetAttribute("NoclipBypass") then
      _o5464 = math.max(_o5464, 45) + _o5465 * 0.80000000000000004
    end
    return _o5464
  end
  function _o5325.IsGrounded(_o5466, _o5467)
    local _o5468, _o5469 = _o5467:FindFirstChild("HumanoidRootPart"), _o5467:FindFirstChildOfClass("Humanoid")
    if not _o5468 or not _o5469 then
      return false
    end
    local _o5470 = RaycastParams.new()
    _o5470.FilterDescendantsInstances = {_o5467}
    return Services.Workspace:Raycast(_o5468.Position, Vector3.new(0, -(_o5468.Size.Y / 2 + _o5469.HipHeight + 1), 0), _o5470) ~= nil
  end
  function _o5325.GetGroundHeight(_o5471, _o5472, _o5473)
    local _o5474, _o5475 = _o5472:FindFirstChild("HumanoidRootPart"), _o5472:FindFirstChildOfClass("Humanoid")
    if not _o5474 or not _o5475 then
      return nil
    end
    local _o5476 = RaycastParams.new()
    _o5476.FilterDescendantsInstances = {_o5472}
    local _o5477 = _o5474.Size.Y / 2 + _o5475.HipHeight
    local _o5478 = Services.Workspace:Raycast(_o5474.Position, Vector3.new(0, -(_o5477 + _o5473), 0), _o5476)
    return _o5478 and math.max(0, _o5474.Position.Y - _o5477 - _o5478.Position.Y) or nil
  end
  function _o5325.GetObstructionAhead(_o5479, _o5480, _o5481, _o5482)
    local _o5483 = _o5481 * Vector3.new(1, 0, 1)
    if _o5483.Magnitude < 0.10000000000000001 then
      return nil
    end
    for _o5484 = 1, _o5482, 1 do
      if _o5479:IsNoclipObstructed(_o5480, _o5483.Unit * _o5484) then
        return _o5484
      end
    end
    return nil
  end
  function _o5325.IsRoofed(_o5485, _o5486, _o5487)
    local _o5488 = _o5486:FindFirstChild("HumanoidRootPart")
    if not _o5488 then
      return false
    end
    return _o5485:CastCounted(_o5488.Position + Vector3.new(0, 3, 0), Vector3.new(0, _o5487, 0)) ~= nil
  end
  function _o5325.IsClimbBlocked(_o5489, _o5490, _o5491)
    local _o5492 = _o5490:FindFirstChild("HumanoidRootPart")
    if not _o5492 then
      return false
    end
    for _o5493 = 1, 3 do
      if _o5489:IsNoclipObstructed(_o5490, Vector3.new(0, _o5493, 0)) then
        return true
      end
    end
    return _o5489:CastFlightPath(_o5492.Position, _o5492.Position + Vector3.new(0, _o5491, 0), true) ~= nil
  end
  function _o5325.FindOpenSky(_o5494, _o5495, _o5496, _o5497)
    local _o5498 = _o5495:FindFirstChild("HumanoidRootPart")
    if not _o5498 then
      return nil
    end
    local _o5499 = 8
    while _o5499 <= _o5497 do
      for _o5500 = 0, 337.5, 22.5 do
        local _o5501 = false
        repeat
          local _o5502 = CFrame.fromAxisAngle(Vector3.yAxis, math.rad(_o5500)):VectorToWorldSpace(Vector3.zAxis) * _o5499
          local _o5503 = _o5498.Position + _o5502
          if _o5494:IsNoclipObstructed(_o5495, _o5502) or _o5494:CastFlightPath(_o5503, _o5503 + Vector3.new(0, _o5496, 0), true) then
            _o5501 = true
            break
          end
          local _o5504 = true
          for _o5505 = 2, _o5499, math.max(2, _o5499 / 16) do
            if _o5494:IsNoclipObstructed(_o5495, _o5502.Unit * _o5505) then
              _o5504 = false
              break
            end
          end
          if _o5504 then
            return _o5503
          end
          _o5501 = true
        until true
        if not _o5501 then
          break
        end
      end
      _o5499 = _o5499 < 64 and _o5499 + 8 or _o5499 * 1.5
    end
    return nil
  end
  function _o5325.GetWallExitCFrame(_o5506, _o5507, _o5508, _o5509)
    local _o5510, _o5511 = _o5507:FindFirstChild("HumanoidRootPart"), _o5508 * Vector3.new(1, 0, 1)
    if not _o5510 or _o5511.Magnitude < 0.10000000000000001 then
      return nil
    end
    local _o5512 = OverlapParams.new()
    _o5512.FilterDescendantsInstances = {_o5507}
    _o5512.RespectCanCollide = true
    for _o5513 = 0.5, _o5509, 0.5 do
      local _o5514 = _o5510.CFrame + _o5511.Unit * _o5513
      if #Services.Workspace:GetPartBoundsInBox(_o5514 * CFrame.new(0, 1.25, 0), Vector3.new(2, 2.5, 1), _o5512) == 0 then
        return _o5514
      end
    end
    return nil
  end
  function _o5325.GetGroundSnapCFrame(_o5515, _o5516)
    local _o5517, _o5518 = _o5516:FindFirstChild("HumanoidRootPart"), _o5516:FindFirstChildOfClass("Humanoid")
    if not _o5517 or not _o5518 then
      return nil
    end
    local _o5519 = RaycastParams.new()
    _o5519.FilterDescendantsInstances = {_o5516}
    local _o5520 = Services.Workspace:Raycast(_o5517.Position, Vector3.new(0, -100, 0), _o5519)
    if not _o5520 then
      return nil
    end
    return _o5517.CFrame.Rotation + Vector3.new(_o5517.Position.X, _o5520.Position.Y + _o5518.HipHeight + _o5517.Size.Y / 2, _o5517.Position.Z)
  end
  function _o5325.GetBodyContact(_o5521, _o5522, _o5523)
    local _o5524 = Services.Workspace:FindFirstChild("Islands")
    if not _o5524 then
      return nil
    end
    local _o5525 = OverlapParams.new()
    _o5525.FilterType = Enum.RaycastFilterType.Include
    _o5525.FilterDescendantsInstances = {_o5524}
    _o5525.RespectCanCollide = true
    _o5525.MaxParts = 1
    for _o5526, _o5527 in ipairs(_o5522:GetChildren()) do
      if _o5527:IsA("BasePart") then
        _o5525.CollisionGroup = _o5527.CollisionGroup
        local _o5528 = Services.Workspace:GetPartBoundsInBox(_o5527.CFrame + (_o5523 or Vector3.zero), _o5527.Size + Vector3.new(0.10000000000000001, -0.20000000000000001, 0.10000000000000001), _o5525)[1]
        if _o5528 then
          return _o5528
        end
      end
    end
    return nil
  end
  function _o5325.PredictBodyContact(_o5529, _o5530, _o5531, _o5532)
    local _o5533 = _o5531.Magnitude * _o5532
    if _o5533 < 0.25 then
      return nil
    end
    local _o5534 = math.clamp(math.ceil(_o5533), 1, 20)
    for _o5535 = 1, _o5534 do
      local _o5536 = _o5532 * _o5535 / _o5534
      local _o5537 = _o5529:GetBodyContact(_o5530, _o5531 * _o5536)
      if _o5537 then
        return _o5537, _o5536
      end
    end
    return nil
  end
  function _o5325.GetSunkenFloorCFrame(_o5538, _o5539, _o5540)
    local _o5541, _o5542, _o5543 = Services.Workspace:FindFirstChild("Islands"), _o5539:FindFirstChild("HumanoidRootPart"), _o5539:FindFirstChildOfClass("Humanoid")
    if not _o5541 or not _o5542 or not _o5543 then
      return nil
    end
    local _o5544, _o5545 = _o5543.HipHeight + _o5542.Size.Y / 2, _o5542.Position
    local _o5546, _o5547 = _o5545.Y - _o5544, OverlapParams.new()
    _o5547.FilterType = Enum.RaycastFilterType.Include
    _o5547.FilterDescendantsInstances = {_o5541}
    _o5547.RespectCanCollide = true
    _o5547.CollisionGroup = _o5542.CollisionGroup
    local _o5548, _o5549 = _o5544 - 0.29999999999999999, nil
    for _o5550, _o5551 in ipairs(Services.Workspace:GetPartBoundsInBox(CFrame.new(_o5545.X, _o5546 + 0.29999999999999999 + _o5548 / 2, _o5545.Z), Vector3.new(1.5, _o5548, 1.5), _o5547)) do
      local _o5552 = false
      repeat
        if not _o5538:IsNoclipCountedPart(_o5551) then
          _o5552 = true
          break
        end
        local _o5553 = RaycastParams.new()
        _o5553.FilterType = Enum.RaycastFilterType.Include
        _o5553.FilterDescendantsInstances = {_o5551}
        local _o5554 = _o5551.Size.Magnitude
        local _o5555 = Services.Workspace:Raycast(Vector3.new(_o5545.X, _o5545.Y + _o5554, _o5545.Z), Vector3.new(0, -_o5554 * 2, 0), _o5553)
        if _o5555 and _o5555.Position.Y > _o5546 + 0.20000000000000001 and _o5555.Position.Y - _o5546 <= _o5540 then
          _o5549 = math.max(_o5549 or -math.huge, _o5555.Position.Y)
        end
        _o5552 = true
      until true
      if not _o5552 then
        break
      end
    end
    if not _o5549 then
      return nil
    end
    return _o5542.CFrame + Vector3.new(0, _o5549 + _o5544 - _o5545.Y, 0)
  end
  function _o5325.IsNoclipObstructed(_o5556, _o5557, _o5558)
    local _o5559, _o5560, _o5561 = Services.Workspace:FindFirstChild("Islands"), _o5557:FindFirstChild("HumanoidRootPart"), _o5557:FindFirstChild("Head")
    if not _o5559 or not _o5560 or not _o5561 or not _o5561:IsA("BasePart") then
      return false
    end
    local _o5562 = OverlapParams.new()
    _o5562.FilterType = Enum.RaycastFilterType.Include
    _o5562.FilterDescendantsInstances = {_o5559}
    _o5562.RespectCanCollide = true
    _o5562.CollisionGroup = _o5560.CollisionGroup
    local _o5563, _o5564 = _o5558 or Vector3.zero, {}
    for _o5565, _o5566 in ipairs(Services.Workspace:GetPartBoundsInBox(_o5560.CFrame + _o5563, Vector3.new(1, 1, 0.5), _o5562)) do
      if _o5556:IsNoclipCountedPart(_o5566) then
        _o5564[_o5566] = true
      end
    end
    if not next(_o5564) then
      return false
    end
    _o5562.CollisionGroup = _o5561.CollisionGroup
    for _o5567, _o5568 in ipairs(Services.Workspace:GetPartBoundsInBox(_o5561.CFrame * CFrame.new(0, -0.14999999999999999 + _o5561.Size.Y * 0.050000000000000003, 0) + _o5563, _o5561.Size * 0.10000000000000001, _o5562)) do
      if _o5564[_o5568] then
        return true, _o5568
      end
    end
    return false
  end
  function _o5325.GetHoverBob(_o5569, _o5570, _o5571, _o5572)
    local _o5573 = _o5570:FindFirstChildOfClass("Humanoid")
    if _o5570:GetAttribute("JumpBypass") or _o5573 and (_o5573.SeatPart or _o5573:GetState() == Enum.HumanoidStateType.Swimming) then
      return 0
    end
    local _o5574 = os.clock() / _o5572 % 1
    return _o5571 * (_o5574 < 0.5 and 2 * _o5574 or 2 - 2 * _o5574)
  end
  function _o5325.CastCounted(_o5575, _o5576, _o5577, _o5578)
    local _o5579, _o5580, _o5581 = Services.Workspace:FindFirstChild("Islands"), {Services.Workspace.Terrain}, RaycastParams.new()
    _o5581.FilterType = Enum.RaycastFilterType.Exclude
    _o5581.RespectCanCollide = true
    for _o5582 = 1, 32 do
      _o5581.FilterDescendantsInstances = _o5580
      local _o5583 = _o5578 and Services.Workspace:Blockcast(CFrame.new(_o5576), _o5578, _o5577, _o5581) or Services.Workspace:Raycast(_o5576, _o5577, _o5581)
      if not _o5583 or _o5579 and _o5583.Instance:IsDescendantOf(_o5579) and _o5575:IsNoclipCountedPart(_o5583.Instance) then
        return _o5583
      end
      table.insert(_o5580, _o5583.Instance)
    end
    return nil
  end
  function _o5325.CastFlightPath(_o5584, _o5585, _o5586, _o5587)
    local _o5588, _o5589 = Services.Workspace:FindFirstChild("Islands"), _o5586 - _o5585
    if not _o5588 or _o5589.Magnitude < 0.10000000000000001 then
      return nil
    end
    local _o5590 = RaycastParams.new()
    _o5590.FilterType = Enum.RaycastFilterType.Include
    _o5590.FilterDescendantsInstances = {_o5588}
    _o5590.RespectCanCollide = true
    local _o5591, _o5592 = _o5589.Magnitude, 0
    while _o5592 < _o5591 do
      local _o5593, _o5594, _o5595 = math.min(_o5591 - _o5592, 1000), _o5585 + _o5589.Unit * _o5592 + Vector3.new(0, 0.5, 0), nil
      if _o5587 then
        _o5595 = _o5584:CastCounted(_o5594, _o5589.Unit * _o5593, Vector3.new(2, 5, 2))
      else
        _o5595 = Services.Workspace:Blockcast(CFrame.new(_o5594), Vector3.new(2, 5, 2), _o5589.Unit * _o5593, _o5590)
      end
      if _o5595 then
        return _o5595
      end
      _o5592 = _o5592 + _o5593
    end
    return nil
  end
  function _o5325.GetFlightWaypoint(_o5596, _o5597, _o5598, _o5599, _o5600)
    local _o5601 = _o5597:FindFirstChild("HumanoidRootPart")
    if not _o5601 then
      return _o5598
    end
    local _o5602 = _o5601.Position
    local _o5603 = _o5596:CastFlightPath(_o5602, _o5598)
    if not _o5603 then
      return _o5598
    end
    local _o5604 = RaycastParams.new()
    _o5604.FilterType = Enum.RaycastFilterType.Include
    _o5604.FilterDescendantsInstances = {_o5603.Instance}
    local _o5605 = Vector3.new(_o5603.Position.X, math.max(_o5602.Y, _o5598.Y) + 200, _o5603.Position.Z)
    local _o5606, _o5607 = Services.Workspace:Raycast(_o5605, Vector3.new(0, -400, 0), _o5604), {_o5598.Y}
    if math.max(_o5602.Y, _o5598.Y) <= (_o5600 or math.huge) then
      table.insert(_o5607, math.max(_o5602.Y, _o5598.Y))
    end
    if _o5606 and _o5606.Position.Y + _o5599 <= (_o5600 or math.huge) then
      table.insert(_o5607, _o5606.Position.Y + _o5599)
    end
    if _o5600 then
      table.insert(_o5607, _o5600)
    end
    for _o5608, _o5609 in ipairs(_o5607) do
      local _o5610, _o5611, _o5612 = Vector3.new(_o5602.X, _o5609, _o5602.Z), Vector3.new(_o5598.X, _o5609, _o5598.Z), math.abs(_o5602.Y - _o5609) < 4
      if _o5612 or not _o5596:CastFlightPath(_o5602, _o5610) then
        if not _o5596:CastFlightPath(_o5610, _o5598) then
          return _o5612 and _o5598 or _o5610
        end
        if not _o5596:CastFlightPath(_o5610, _o5611) and not _o5596:CastFlightPath(_o5611, _o5598) then
          return _o5612 and _o5611 or _o5610
        end
      end
    end
    return nil
  end
  _o5325.AirStepSkills = {Rokushiki = {Skill = "Geppo", MasteryName = "Rokushiki", Mastery = 4}, BlackLeg = {Skill = "Sky Walk", MasteryName = "BlackLeg", Mastery = 3}, Kamishiki = {Skill = "KamishikiGeppo"}}
  function _o5325.GetAirStepSkill(_o5613)
    local _o5614, _o5615 = nil, false
    task.spawn(function()
      local _o5621, _o5622 = pcall(function()
        local _o5616 = Services.ReplicatedStorage:FindFirstChild("Stats" .. Utility:GetPlayer().Name)
        local _o5617, _o5618 = _o5325.AirStepSkills[_o5616.Stats.FightingStyle.Value], nil
        if _o5617 then
          if _o5617.Mastery and _o5616.Skills[_o5617.MasteryName].Value < _o5617.Mastery then
            return nil
          end
          _o5618 = _o5617.Skill
        elseif _o5616.Skills.skyWalk.Value == true then
          _o5618 = "Sky Walk2"
        else
          return nil
        end
        local _o5619 = Services.ReplicatedStorage.Modules:FindFirstChild("Skills")
        local _o5620 = _o5619 and require(_o5619).GetM(_o5618)
        if _o5620 and _o5620.statreq and getrenv()._G.MeetReq(_o5620.statreq, nil, true) == false then
          return nil
        end
        return _o5618
      end)
      _o5614 = _o5621 and _o5622 or nil
      _o5615 = true
    end)
    while not _o5615 do
      task.wait()
    end
    return _o5614
  end
  function _o5325.RequestAirStep(_o5623, _o5624)
    local _o5625, _o5626 = Utility:GetCharacter(), Utility:GetHumanoidRootPart()
    local _o5627 = _o5625 and _o5625:FindFirstChildOfClass("Humanoid")
    if not _o5625 or not _o5626 or not _o5627 or getrenv()._G.blocking == true then
      return false
    end
    local _o5628 = _o5627.MoveDirection * Vector3.new(1, 0, 1)
    local _o5629 = _o5628.Magnitude > 0.10000000000000001 and _o5628.Unit * 50 + Vector3.new(0, 25, 0) or _o5626.CFrame.UpVector * 50
    task.spawn(pcall, function()
      Services.ReplicatedStorage.Events.Skill:InvokeServer(_o5624, {char = _o5625, cf = CFrame.lookAt(_o5626.Position, _o5626.Position + _o5629)})
    end)
    return true
  end
  _o5325.FishmanRoute = {DivePoint = Vector3.new(1837.9770000000001, 2.6909999999999998, -12196.688), Teleporter = Vector3.new(1793.7270000000001, -92.762, -12327.454), ExitPad = Vector3.new(8585.8160000000007, -2136.123, -17087.813999999998), IslandCenter = Vector3.new(8117.8000000000002, -2239.8000000000002, -17723.200000000001), IslandRadius = 2000, CaveRadius = 300, Brad = Vector3.new(1821, 4.4000000000000004, -12181), BubblePrice = 2000}
  function _o5325.HasDevilFruit(_o5630)
    local _o5631 = _o5630:ReturnUserData().Stats:FindFirstChild("DF")
    return _o5631 ~= nil and _o5631.Value ~= ""
  end
  function _o5325.HasCoatBubble(_o5632)
    local _o5633 = Utility:GetCharacter()
    return _o5633 ~= nil and _o5633:FindFirstChild("coatBubble") ~= nil
  end
  function _o5325.BuyCoatBubble(_o5634)
    Services.ReplicatedStorage.Events.Bubble:FireServer()
  end
  function _o5325.IsOnFishmanIsland(_o5635, _o5636)
    return (_o5636 - _o5635.FishmanRoute.IslandCenter).Magnitude <= _o5635.FishmanRoute.IslandRadius
  end
  function _o5325.IsInFishmanCave(_o5637, _o5638)
    local _o5639 = _o5637.FishmanRoute.DivePoint
    return _o5638.Y < _o5639.Y - 10 and Vector2.new(_o5638.X - _o5639.X, _o5638.Z - _o5639.Z).Magnitude <= _o5637.FishmanRoute.CaveRadius
  end
  _o5325.SandoraRoute = {Min = Vector3.new(-2160, 0, -3727), Max = Vector3.new(-1460, 0, -2978), Beach = Vector3.new(-1535, 4.5, -3352), Dock = 2, Ring = {Vector3.new(-1400, 3, -2920), Vector3.new(-1400, 3, -3352), Vector3.new(-1400, 3, -3790), Vector3.new(-2220, 3, -3790), Vector3.new(-2220, 3, -2920)}}
  function _o5325.IsInSandoraBounds(_o5640, _o5641)
    local _o5642 = _o5640.SandoraRoute
    return _o5641.X >= _o5642.Min.X and _o5641.X <= _o5642.Max.X and _o5641.Z >= _o5642.Min.Z and _o5641.Z <= _o5642.Max.Z
  end
  function _o5325.IsOnSandora(_o5643, _o5644, _o5645)
    local _o5646 = Services.Workspace:FindFirstChild("Islands") and Services.Workspace.Islands:FindFirstChild("Sandora")
    if not _o5643:IsInSandoraBounds(_o5644) then
      return false
    end
    if not _o5645 then
      return true
    end
    if not _o5646 then
      return false
    end
    local _o5647 = RaycastParams.new()
    _o5647.FilterType = Enum.RaycastFilterType.Include
    _o5647.FilterDescendantsInstances = {_o5646}
    _o5647.RespectCanCollide = true
    local _o5648 = Services.Workspace:Raycast(_o5644 + Vector3.new(0, 5, 0), Vector3.new(0, -100, 0), _o5647)
    return _o5648 ~= nil and _o5648.Position.Y > _o5643:GetSeaLevel()
  end
  function _o5325.GetSandoraOffshorePoint(_o5649, _o5650)
    local _o5651 = _o5649.SandoraRoute
    local _o5652 = {{_o5650.X - _o5651.Min.X, Vector3.new(_o5651.Min.X - 60, 3, _o5650.Z)}, {_o5651.Max.X - _o5650.X, Vector3.new(_o5651.Max.X + 60, 3, _o5650.Z)}, {_o5650.Z - _o5651.Min.Z, Vector3.new(_o5650.X, 3, _o5651.Min.Z - 60)}, {_o5651.Max.Z - _o5650.Z, Vector3.new(_o5650.X, 3, _o5651.Max.Z + 60)}}
    table.sort(_o5652, function(_o5653, _o5654)
      return _o5653[1] < _o5654[1]
    end)
    return _o5652[1][2]
  end
  function _o5325.GetSandoraRingPath(_o5655, _o5656, _o5657)
    local _o5658, _o5659, _o5660 = _o5655.SandoraRoute.Ring, 1, 1
    for _o5661, _o5662 in ipairs(_o5658) do
      if ((_o5662 - _o5656) * Vector3.new(1, 0, 1)).Magnitude < ((_o5658[_o5659] - _o5656) * Vector3.new(1, 0, 1)).Magnitude then
        _o5659 = _o5661
      end
      if ((_o5662 - _o5657) * Vector3.new(1, 0, 1)).Magnitude < ((_o5658[_o5660] - _o5657) * Vector3.new(1, 0, 1)).Magnitude then
        _o5660 = _o5661
      end
    end
    local _o5663 = (_o5660 - _o5659) % #_o5658
    local _o5664, _o5665 = _o5663 <= #_o5658 - _o5663 and 1 or -1, {_o5658[_o5659]}
    while _o5659 ~= _o5660 do
      _o5659 = (_o5659 - 1 + _o5664) % #_o5658 + 1
      table.insert(_o5665, _o5658[_o5659])
    end
    while #_o5665 > 1 and _o5665[1] ~= _o5656 and not _o5655:CrossesSandora(_o5656, _o5665[2]) do
      table.remove(_o5665, 1)
    end
    while #_o5665 > 1 and _o5665[#_o5665] ~= _o5657 and not _o5655:CrossesSandora(_o5665[#_o5665 - 1], _o5657) do
      table.remove(_o5665)
    end
    return _o5665
  end
  function _o5325.CrossesSandora(_o5666, _o5667, _o5668)
    local _o5669 = math.ceil(((_o5668 - _o5667) * Vector3.new(1, 0, 1)).Magnitude / 10)
    for _o5670 = 1, _o5669 - 1 do
      if _o5666:IsInSandoraBounds(_o5667:Lerp(_o5668, _o5670 / _o5669)) then
        return true
      end
    end
    return false
  end
  function _o5325.GetFishmanExitPad(_o5671)
    local _o5672 = Services.Workspace:FindFirstChild("AreaTeleporters")
    local _o5673 = _o5672 and _o5672:FindFirstChild("FirstSea")
    local _o5674 = _o5673 and _o5673:FindFirstChild("Fishman")
    local _o5675 = _o5674 and _o5674:FindFirstChild("Part2")
    return _o5675 and _o5675.Position or _o5671.FishmanRoute.ExitPad
  end
  function _o5325.GetFishmanTeleporterPosition(_o5676)
    local _o5677 = Services.Workspace:FindFirstChild("AreaTeleporters")
    local _o5678 = _o5677 and _o5677:FindFirstChild("FirstSea")
    local _o5679 = _o5678 and _o5678:FindFirstChild("Fishman")
    local _o5680 = _o5679 and _o5679:FindFirstChildWhichIsA("BasePart")
    return _o5680 and _o5680.Position or _o5676.FishmanRoute.Teleporter
  end
  function _o5325.IsSpaceClear(_o5681, _o5682)
    local _o5683 = Services.Workspace:FindFirstChild("Islands")
    if not _o5683 then
      return true
    end
    local _o5684 = OverlapParams.new()
    _o5684.FilterType = Enum.RaycastFilterType.Include
    _o5684.FilterDescendantsInstances = {_o5683}
    _o5684.RespectCanCollide = true
    for _o5685, _o5686 in ipairs({{_o5682, Vector3.new(1, 1, 1)}, {_o5682 + Vector3.new(0, 1.5, 0), Vector3.new(0.29999999999999999, 0.29999999999999999, 0.29999999999999999)}}) do
      for _o5687, _o5688 in ipairs(Services.Workspace:GetPartBoundsInBox(CFrame.new(_o5686[1]), _o5686[2], _o5684)) do
        if _o5681:IsNoclipCountedPart(_o5688) then
          return false
        end
      end
    end
    return true
  end
  function _o5325.GetWallPassPoint(_o5689, _o5690, _o5691, _o5692)
    local _o5693 = _o5690:FindFirstChild("HumanoidRootPart")
    local _o5694 = _o5693 and (_o5691 - _o5693.Position) * Vector3.new(1, 0, 1)
    if not _o5694 or _o5694.Magnitude < 0.10000000000000001 then
      return nil
    end
    local _o5695, _o5696 = math.huge
    for _o5697, _o5698 in ipairs({0, 20, -20, 40, -40, 60, -60, 80, -80, 90, -90}) do
      local _o5699, _o5700 = CFrame.fromAxisAngle(Vector3.yAxis, math.rad(_o5698)):VectorToWorldSpace(_o5694.Unit), false
      for _o5701 = 1, _o5692 do
        local _o5702 = _o5693.Position + _o5699 * _o5701
        if not _o5689:IsSpaceClear(_o5702) then
          _o5700 = true
        elseif _o5700 then
          local _o5703 = (_o5702 - _o5691).Magnitude
          if _o5703 < _o5695 then
            _o5696, _o5695 = _o5702, _o5703
          end
          break
        end
      end
    end
    return _o5696
  end
  function _o5325.GetClimbPoint(_o5704, _o5705, _o5706)
    local _o5707, _o5708 = _o5705:FindFirstChild("HumanoidRootPart"), _o5705:FindFirstChildOfClass("Humanoid")
    local _o5709 = _o5707 and _o5708 and _o5704:CastFlightPath(_o5707.Position, _o5706)
    if not _o5709 then
      return nil
    end
    local _o5710 = (_o5706 - _o5707.Position) * Vector3.new(1, 0, 1)
    if _o5710.Magnitude < 0.10000000000000001 then
      return nil
    end
    local _o5711 = RaycastParams.new()
    _o5711.FilterType = Enum.RaycastFilterType.Include
    _o5711.FilterDescendantsInstances = {_o5709.Instance}
    local _o5712 = _o5709.Position + _o5710.Unit * 3
    local _o5713 = Services.Workspace:Raycast(Vector3.new(_o5712.X, _o5709.Position.Y + 200, _o5712.Z), Vector3.new(0, -400, 0), _o5711)
    if not _o5713 then
      return nil
    end
    local _o5714 = _o5713.Position + Vector3.new(0, _o5708.HipHeight + _o5707.Size.Y / 2 + 0.5, 0)
    if _o5714.Y - _o5707.Position.Y > 60 or not _o5704:IsSpaceClear(_o5714) then
      return nil
    end
    return _o5714
  end
  function _o5325.GetBlockingHouse(_o5715, _o5716, _o5717, _o5718)
    local _o5719, _o5720 = _o5716:FindFirstChild("HumanoidRootPart"), Services.Workspace:FindFirstChild("Islands")
    if not _o5719 or not _o5720 then
      return nil
    end
    local _o5721 = (_o5717 - _o5719.Position) * Vector3.new(1, 0, 1)
    if _o5721.Magnitude < 1 then
      return nil
    end
    local _o5722 = _o5715:CastFlightPath(_o5719.Position, _o5719.Position + _o5721.Unit * math.min(_o5721.Magnitude, _o5718))
    local _o5723 = _o5722 and _o5722.Instance
    while _o5723 and _o5723.Parent and _o5723.Parent.Parent ~= _o5720 do
      _o5723 = _o5723.Parent
    end
    if not _o5723 or not _o5723.Parent or not _o5723:IsA("Model") or not _o5715.RoofHopIslands[_o5723.Parent.Name] or not _o5723:FindFirstChildWhichIsA("WedgePart", true) then
      return nil
    end
    local _o5724, _o5725 = _o5723:GetBoundingBox()
    return math.min(_o5725.X, _o5725.Z) >= 15 and _o5723 or nil
  end
  function _o5325.GetRoofRoute(_o5726, _o5727, _o5728, _o5729, _o5730)
    local _o5731, _o5732 = _o5727:FindFirstChild("HumanoidRootPart"), _o5727:FindFirstChildOfClass("Humanoid")
    if not _o5731 or not _o5732 then
      return nil
    end
    local _o5733, _o5734 = _o5732.HipHeight + _o5731.Size.Y / 2 + 0.5, _o5731.Position
    local _o5735, _o5736 = ((_o5729 - _o5734) * Vector3.new(1, 0, 1)).Unit, RaycastParams.new()
    _o5736.FilterType = Enum.RaycastFilterType.Include
    _o5736.FilterDescendantsInstances = {_o5728}
    _o5736.RespectCanCollide = true
    local _o5737 = {_o5727, _o5728}
    for _o5738, _o5739 in ipairs(_o5726:ExclusionList()) do
      table.insert(_o5737, _o5739)
    end
    local _o5740 = RaycastParams.new()
    _o5740.FilterDescendantsInstances = _o5737
    _o5740.RespectCanCollide = true
    local _o5741, _o5742 = {}, _o5734
    for _o5743 = _o5730, 120, _o5730 do
      local _o5744 = _o5734 + _o5735 * _o5743
      local _o5745, _o5746 = Services.Workspace:Raycast(Vector3.new(_o5744.X, _o5734.Y + 300, _o5744.Z), Vector3.new(0, -400, 0), _o5736), nil
      if _o5745 then
        _o5746 = _o5745.Position + Vector3.new(0, _o5733, 0)
        if not _o5726:IsSpaceClear(_o5746) then
          return nil
        end
      elseif #_o5741 > 0 then
        local _o5747 = Services.Workspace:Raycast(Vector3.new(_o5744.X, _o5742.Y, _o5744.Z), Vector3.new(0, -200, 0), _o5740)
        _o5746 = _o5747 and _o5747.Position + Vector3.new(0, _o5733, 0)
        if _o5746 and _o5726:IsSpaceClear(_o5746) and not _o5726:GetBodyContact(_o5727, _o5746 - _o5734) then
          if (_o5746 - _o5742).Magnitude > 23.5 then
            return nil
          end
          table.insert(_o5741, _o5746)
          return _o5741
        end
        _o5746 = nil
      elseif _o5743 > 12 then
        return nil
      end
      if _o5746 then
        if (_o5746 - _o5742).Magnitude > 23.5 then
          return nil
        end
        table.insert(_o5741, _o5746)
        _o5742 = _o5746
      end
    end
    return nil
  end
  function _o5325.GetDropThroughRoute(_o5748, _o5749, _o5750, _o5751)
    local _o5752 = _o5749:FindFirstChild("HumanoidRootPart")
    if not _o5752 then
      return nil
    end
    local _o5753 = _o5752.Position
    local _o5754 = Vector3.new(_o5753.X, _o5750, _o5753.Z)
    local _o5755 = _o5748:CastCounted(_o5753, _o5754 - _o5753)
    if not _o5755 then
      return nil
    end
    local _o5756 = RaycastParams.new()
    _o5756.FilterType = Enum.RaycastFilterType.Include
    _o5756.FilterDescendantsInstances = {_o5755.Instance}
    local _o5757 = Services.Workspace:Raycast(_o5754, Vector3.new(0, _o5753.Y - _o5750, 0), _o5756)
    if not _o5757 then
      return nil
    end
    local _o5758 = Vector3.new(_o5753.X, _o5757.Position.Y - 3.5, _o5753.Z)
    if _o5758.Y < _o5750 or not _o5748:IsSpaceClear(_o5758) then
      return nil
    end
    local _o5759, _o5760 = {}, math.ceil((_o5753.Y - _o5758.Y) / _o5751)
    for _o5761 = 1, _o5760 do
      table.insert(_o5759, _o5753:Lerp(_o5758, _o5761 / _o5760))
    end
    return _o5759
  end
  function _o5325.GetUncountedDropRoute(_o5762, _o5763, _o5764, _o5765)
    local _o5766, _o5767 = _o5763:FindFirstChild("HumanoidRootPart"), Services.Workspace:FindFirstChild("Islands")
    if not _o5766 or not _o5767 then
      return nil
    end
    local _o5768 = _o5766.Position
    local _o5769 = Vector3.new(_o5768.X, _o5764, _o5768.Z)
    if _o5762:CastCounted(_o5768, _o5769 - _o5768) or not _o5762:IsSpaceClear(_o5769) then
      return nil
    end
    local _o5770 = RaycastParams.new()
    _o5770.FilterType = Enum.RaycastFilterType.Include
    _o5770.FilterDescendantsInstances = {_o5767}
    _o5770.RespectCanCollide = true
    if not Services.Workspace:Raycast(_o5768, _o5769 - _o5768, _o5770) then
      return nil
    end
    local _o5771, _o5772 = {}, math.ceil((_o5768.Y - _o5769.Y) / _o5765)
    for _o5773 = 1, _o5772 do
      table.insert(_o5771, _o5768:Lerp(_o5769, _o5773 / _o5772))
    end
    return _o5771
  end
  function _o5325.PlanHopRoute(_o5774, _o5775, _o5776, _o5777, _o5778, _o5779, _o5780, _o5781, _o5782)
    local _o5783, _o5784 = math.floor(_o5777 / _o5778), {}
    for _o5785 = -_o5783, _o5783 do
      for _o5786 = _o5780 and 0 or -_o5783, _o5780 and 0 or _o5783 do
        for _o5787 = -_o5783, _o5783 do
          local _o5788 = Vector3.new(_o5785, _o5786, _o5787)
          if _o5788.Magnitude > 0 and _o5788.Magnitude * _o5778 <= _o5777 then
            table.insert(_o5784, _o5788)
          end
        end
      end
    end
    local _o5789, _o5790, _o5791, _o5792, _o5793, _o5794 = Vector3.new(math.min(_o5775.X, _o5776.X), math.min(_o5775.Y, _o5776.Y), math.min(_o5775.Z, _o5776.Z)) - Vector3.one * 60, Vector3.new(math.max(_o5775.X, _o5776.X), math.max(_o5775.Y, _o5776.Y), math.max(_o5775.Z, _o5776.Z)) + Vector3.one * 60, {}, {}, {[Vector3.zero] = 0}, {}
    local function _o5795(_o5796)
      return _o5775 + _o5796 * _o5778
    end
    local function _o5797(_o5798)
      table.insert(_o5794, {_o5798, _o5793[_o5798] + (_o5795(_o5798) - _o5776).Magnitude / _o5777 * 3})
      local _o5799 = #_o5794
      while _o5799 > 1 and _o5794[math.floor(_o5799 / 2)][2] > _o5794[_o5799][2] do
        _o5794[_o5799], _o5794[math.floor(_o5799 / 2)] = _o5794[math.floor(_o5799 / 2)], _o5794[_o5799]
        _o5799 = math.floor(_o5799 / 2)
      end
    end
    local function _o5800()
      local _o5801, _o5802 = _o5794[1], table.remove(_o5794)
      if #_o5794 > 0 then
        _o5794[1] = _o5802
        local _o5803 = 1
        while true do
          local _o5804 = _o5803
          for _o5805, _o5806 in ipairs({_o5803 * 2, _o5803 * 2 + 1}) do
            if _o5794[_o5806] and _o5794[_o5806][2] < _o5794[_o5804][2] then
              _o5804 = _o5806
            end
          end
          if _o5804 == _o5803 then
            break
          end
          _o5794[_o5803], _o5794[_o5804] = _o5794[_o5804], _o5794[_o5803]
          _o5803 = _o5804
        end
      end
      return _o5801 and _o5801[1]
    end
    _o5797(Vector3.zero)
    local function _o5807(_o5808)
      if _o5791[_o5808] == nil then
        local _o5809 = _o5795(_o5808)
        _o5791[_o5808] = _o5809.X >= _o5789.X and _o5809.Y >= _o5789.Y and _o5809.Z >= _o5789.Z and _o5809.X <= _o5790.X and _o5809.Y <= _o5790.Y and _o5809.Z <= _o5790.Z and (not _o5781 or (_o5809 - _o5781).Magnitude > _o5782) and _o5774:IsSpaceClear(_o5809)
      end
      return _o5791[_o5808]
    end
    local _o5810 = {}
    for _o5811 = 1, _o5779 do
      local _o5812 = false
      repeat
        local _o5813 = _o5800()
        if not _o5813 then
          return nil
        end
        if _o5810[_o5813] then
          _o5812 = true
          break
        end
        _o5810[_o5813] = true
        if (_o5795(_o5813) - _o5776).Magnitude <= _o5777 then
          local _o5814 = {_o5776}
          while _o5813 ~= Vector3.zero do
            table.insert(_o5814, 1, _o5795(_o5813))
            _o5813 = _o5792[_o5813]
          end
          return _o5814
        end
        for _o5815, _o5816 in ipairs(_o5784) do
          local _o5817, _o5818 = _o5813 + _o5816, _o5793[_o5813] + 1
          if not _o5810[_o5817] and (_o5793[_o5817] == nil or _o5818 < _o5793[_o5817]) and _o5807(_o5817) then
            _o5793[_o5817] = _o5818
            _o5792[_o5817] = _o5813
            _o5797(_o5817)
          end
        end
        _o5812 = true
      until true
      if not _o5812 then
        break
      end
    end
    return nil
  end
  function _o5325.RequestDashGrant(_o5819)
    local _o5820, _o5821, _o5822 = Utility:GetHumanoidRootPart(), Services.ReplicatedStorage:FindFirstChild("Stats" .. Utility:GetPlayer().Name), getrenv()._G.dashPercentAmmount
    if _o5820 and _o5821 and _o5822 then
      Services.ReplicatedStorage.Events.takestam:FireServer(_o5821.Stamina.MaxValue * _o5822, "dash", _o5820.CFrame)
    end
  end
  function _o5325.PlayDashAnimation(_o5823, _o5824, _o5825)
    local _o5826, _o5827 = _o5824:FindFirstChildOfClass("Humanoid"), Services.ReplicatedStorage.Util.Movement.DashTypes["Bomb-Bomb"]:FindFirstChild(_o5825)
    if not _o5826 or not _o5827 then
      return
    end
    local _o5828 = _o5826:LoadAnimation(_o5827)
    _o5828.Priority = Enum.AnimationPriority.Action2
    _o5828:Play()
  end
  function _o5325.CacheHumanoidJumpPower(_o5829, _o5830)
    local _o5831 = Utility:GetCharacter()
    local _o5832 = _o5831 and _o5831:FindFirstChild("Humanoid")
    if not _o5832 then
      return
    end
    _o5830[_o5832] = _o5832.JumpPower
  end
  function _o5325.GetClimbTables(_o5833)
    local _o5834 = {}
    for _o5835, _o5836 in pairs(getgc(true)) do
      if type(_o5836) == "table" then
        local _o5837, _o5838 = pcall(function()
          return _o5836.climbingtime
        end)
        if _o5837 and type(_o5838) == "number" then
          table.insert(_o5834, _o5836)
        end
      end
    end
    return _o5834
  end
  function _o5325.ExtendClimbTime(_o5839, _o5840, _o5841)
    for _o5842, _o5843 in pairs(_o5840) do
      pcall(function()
        if _o5843.Enabled == true and _o5843.climbingtime < _o5841 then
          _o5843.climbingtime = _o5841
        end
      end)
    end
  end
  function _o5325.ClearStunFlags(_o5844)
    local _o5845 = Utility:GetCharacter()
    if not _o5845 then
      return
    end
    for _o5846, _o5847 in ipairs(_o5351) do
      local _o5848 = _o5845:FindFirstChild(_o5847, true)
      if _o5848 then
        _o5848:Destroy()
      end
    end
  end
  function _o5325.ReturnAllIslands(_o5849)
    local _o5850, _o5851 = {}, Services.ReplicatedStorage:FindFirstChild("CompassGuider")
    for _o5852, _o5853 in pairs(_o5851 and _o5851:GetChildren() or {}) do
      _o5850[_o5853.Name] = CFrame.new(_o5853.Value)
    end
    return _o5850
  end
  function _o5325.ReturnIslandLocation(_o5854, _o5855)
    if not _o5855 then
      return
    end
    return _o5854:ReturnAllIslands()[_o5855]
  end
  _o5325.MainMenuPlaceId = 1730877806
  _o5325.PublicReservedCodes = {["checking"] = true, ["arena"] = true, ["UniHub"] = true, ["TRADINGHUB"] = true}
  function _o5325.GetPrivateServerCode(_o5856)
    local _o5857 = Services.ReplicatedStorage:FindFirstChild("reservedCode")
    local _o5858 = _o5857 and _o5857.Value or ""
    if _o5325.PublicReservedCodes[_o5858] then
      return ""
    end
    return _o5858
  end
  _o5325.PrivateRejoinKey = "GPOPrivateRejoin"
  function _o5325.GetRejoinSea(_o5859, _o5860)
    if _o5860 == "Current Sea" then
      return _o5859:GetCurrentSea() == "SecondSea" and "Second Sea" or "First Sea"
    end
    return _o5860
  end
  _o5325.PrivateServersFolder = Utility.Storage:DataPath("Grand Piece Online")
  _o5325.PrivateServersPath = _o5325.PrivateServersFolder .. "/PrivateServers.json"
  function _o5325.GetSavedPrivateServers(_o5861)
    local _o5862, _o5863 = pcall(function()
      return Services.HttpService:JSONDecode(readfile(_o5325.PrivateServersPath))
    end)
    return _o5862 and type(_o5863) == "table" and _o5863 or {}
  end
  function _o5325.GetSortedPrivateServers(_o5864)
    local _o5865 = {}
    for _o5866, _o5867 in pairs(_o5864:GetSavedPrivateServers()) do
      if not _o5325.PublicReservedCodes[_o5866] then
        table.insert(_o5865, {Code = _o5866, LastJoined = tonumber(_o5867.LastJoined) or 0})
      end
    end
    table.sort(_o5865, function(_o5868, _o5869)
      return _o5868.LastJoined > _o5869.LastJoined
    end)
    return _o5865
  end
  function _o5325.MaskPrivateServerCode(_o5870, _o5871)
    return string.sub(_o5871, 1, 3) .. string.rep("*", math.max(#_o5871 - 3, 0))
  end
  function _o5325.SavePrivateServer(_o5872, _o5873, _o5874)
    if not _o5873 or _o5873 == "" then
      return false
    end
    local _o5875 = _o5872:GetSavedPrivateServers()
    local _o5876 = _o5875[_o5873] or {}
    _o5876.OwnerId = _o5874 or _o5876.OwnerId
    _o5876.PlaceId = game.PlaceId
    _o5876.LastJoined = os.time()
    _o5875[_o5873] = _o5876
    return pcall(function()
      local _o5877
      for _o5878 in string.gmatch(_o5325.PrivateServersFolder, "[^/]+") do
        _o5877 = _o5877 and _o5877 .. "/" .. _o5878 or _o5878
        if not isfolder(_o5877) then
          makefolder(_o5877)
        end
      end
      writefile(_o5325.PrivateServersPath, Services.HttpService:JSONEncode(_o5875))
    end)
  end
  function _o5325.IsTravelReachable(_o5879, _o5880)
    return _o5880.Y > -500 and _o5880.Y < 1000
  end
  function _o5325.ReturnTravelIslands(_o5881)
    local _o5882 = {}
    for _o5883, _o5884 in pairs(_o5881:ReturnAllIslands()) do
      if _o5881:IsTravelReachable(_o5884.Position) then
        table.insert(_o5882, _o5883)
      end
    end
    table.sort(_o5882)
    return _o5882
  end
  function _o5325.ReturnTravelNPCs(_o5885)
    local _o5886 = {}
    for _o5887, _o5888 in pairs(_o5325.CachedPositions) do
      if _o5885:IsTravelReachable(_o5888.Position) then
        table.insert(_o5886, _o5887)
      end
    end
    table.sort(_o5886)
    return _o5886
  end
  function _o5325.GetIslandLandingPosition(_o5889, _o5890)
    local _o5891 = _o5889:ReturnIslandLocation(_o5890)
    if not _o5891 then
      return nil
    end
    local _o5892 = Utility:GetPlayer()
    pcall(_o5892.RequestStreamAroundAsync, _o5892, _o5891.Position, 5)
    local _o5893 = RaycastParams.new()
    _o5893.FilterType = Enum.RaycastFilterType.Exclude
    _o5893.RespectCanCollide = true
    local _o5894 = {Utility:GetCharacter()}
    for _o5895, _o5896 in ipairs(_o5889:ExclusionList()) do
      table.insert(_o5894, _o5896)
    end
    _o5893.FilterDescendantsInstances = _o5894
    local _o5897 = workspace:Raycast(_o5891.Position + Vector3.new(0, 200, 0), Vector3.new(0, -400, 0), _o5893)
    return (_o5897 and _o5897.Position or _o5891.Position) + Vector3.new(0, 3, 0)
  end
  _o5325.DashVisuals = {["Bomb-Bomb"] = {Effect = "BombDash", Style = "Roll", Animation = "front"}, ["Goro-Goro"] = {Effect = "GoroDash", Style = "Blink", Sound = "DashSound"}, ["Kamishiki Soru"] = {Effect = "KamishikiSoru", Style = "Soru"}, ["Moonlit Electro"] = {Effect = "SulongDash", Style = "Blink"}, ["Paw-Paw"] = {Effect = "PawDash", Style = "Blink"}, ["Pika-Pika"] = {Effect = "PikaDash", Style = "Blink"}, ["PikaV2-PikaV2"] = {Effect = "PikaDashV2", Style = "Blink"}, ["Soru"] = {Impact = "Soru", Style = "Soru"}, ["Spring-Spring"] = {Effect = "SpringDash", Style = "Spring"}}
  function _o5325.ReturnAllDashTypes(_o5898)
    local _o5899 = {}
    for _o5900 in pairs(_o5325.DashVisuals) do
      table.insert(_o5899, _o5900)
    end
    table.sort(_o5899)
    return _o5899
  end
  function _o5325.GetBlinkDashCFrame(_o5901, _o5902, _o5903)
    local _o5904, _o5905 = _o5902:FindFirstChild("HumanoidRootPart"), _o5902:FindFirstChildOfClass("Humanoid")
    if not _o5904 or not _o5905 then
      return nil
    end
    local _o5906 = _o5904.CFrame
    local _o5907 = (_o5905.MoveDirection.Magnitude > 0.10000000000000001 and _o5905.MoveDirection or _o5906.LookVector) * Vector3.new(1, 0, 1)
    if _o5907.Magnitude < 0.10000000000000001 then
      return nil
    end
    local _o5908 = RaycastParams.new()
    _o5908.FilterType = Enum.RaycastFilterType.Include
    _o5908.FilterDescendantsInstances = {Services.Workspace.Islands, Services.Workspace.Ships, Services.Workspace.Env}
    local _o5909 = Services.Workspace:Raycast(_o5906.Position, _o5907.Unit * _o5903, _o5908)
    local _o5910 = _o5909 and _o5909.Position or _o5906.Position + _o5907.Unit * _o5903
    local _o5911 = ((_o5910 - _o5906.Position) * Vector3.new(1, 0, 1)).Magnitude
    if _o5911 < 2 then
      return nil
    end
    local _o5912 = CFrame.lookAt(_o5906.Position, Vector3.new(_o5910.X, _o5906.Y, _o5910.Z)) * CFrame.new(0, 0, -_o5911)
    if _o5909 then
      _o5912 = _o5912 * CFrame.new(0, 1, 0)
    end
    return _o5906, _o5912
  end
  function _o5325.PlayDashVisual(_o5913, _o5914, _o5915, _o5916)
    local _o5917, _o5918 = getrenv()._G, _o5915:FindFirstChild("HumanoidRootPart")
    if not _o5918 then
      return
    end
    if _o5914.Impact then
      local _o5919 = Services.ReplicatedStorage.ClientImpacts:FindFirstChild(_o5914.Impact)
      local _o5920 = _o5919 and _o5917.clientimpacts and _o5917.clientimpacts[_o5919]
      if _o5920 then
        task.spawn(_o5920.start, _o5920, {char = _o5915})
      end
      return
    end
    if _o5914.Style == "Blink" then
      _o5917.PlayEffect(_o5914.Effect, nil, _o5916, _o5918.CFrame, _o5915, _o5914.Sound, _o5918)
    elseif _o5914.Style == "Roll" then
      _o5917.PlayEffect(_o5914.Effect, nil, _o5918.CFrame, _o5915, nil)
    else
      _o5917.PlayEffect(_o5914.Effect, nil, _o5915)
    end
  end
  function _o5325.ReturnAllWaterLogias(_o5921)
    local _o5922 = {}
    pcall(function()
      for _o5923, _o5924 in pairs(Services.ReplicatedStorage.Util.WaterLogia:GetChildren()) do
        if _o5924.Name:find("-") then
          table.insert(_o5922, _o5924.Name)
        end
      end
    end)
    return _o5922
  end
  function _o5325.RefreshDevilFruitListeners(_o5925)
    local _o5926 = _o5925:ReturnUserData()
    local _o5927 = _o5926 and _o5926.Stats:FindFirstChild("DF")
    if not _o5927 then
      return
    end
    for _o5928, _o5929 in pairs(getconnections(_o5927.Changed)) do
      pcall(function()
        _o5929.Function()
      end)
    end
  end
  function _o5325.ReturnFruitsNames(_o5930)
    local _o5931 = {}
    for _o5932, _o5933 in pairs(_o5346) do
      table.insert(_o5931, _o5932)
    end
    return _o5931
  end
  function _o5325.VerifyFruit(_o5934, _o5935)
    if _o5935:FindFirstChild("FruitEater") then
      return true
    end
    return false
  end
  function _o5325.GetFruitBaseName(_o5936, _o5937)
    return string.match(_o5937, "^%a+")
  end
  function _o5325.GetFruitRarity(_o5938, _o5939)
    return _o5346[_o5938:GetFruitBaseName(_o5939)]
  end
  function _o5325.StoreFruit(_o5940, _o5941)
    local _o5942 = Utility:GetCharacterTimeout()
    local _o5943, _o5944 = _o5942 and _o5942:FindFirstChildOfClass("Humanoid"), Services.ReplicatedStorage:FindFirstChild("Events")
    local _o5945 = _o5944 and _o5944:FindFirstChild("FruitStorage")
    if not _o5943 or not _o5945 then
      return nil
    end
    if _o5942:FindFirstChildWhichIsA("Tool") then
      _o5943:UnequipTools()
      task.wait(0.20000000000000001)
    end
    if not pcall(function()
      _o5941.Parent = _o5942
    end) then
      return nil
    end
    local _o5946 = tick()
    while _o5941.Parent ~= _o5942 and tick() - _o5946 < 2 do
      task.wait()
    end
    if _o5941.Parent ~= _o5942 then
      return nil
    end
    task.wait(0.10000000000000001)
    pcall(_o5945.InvokeServer, _o5945, true)
    task.wait(3)
    return _o5941.Parent ~= _o5942
  end
  function _o5325.ClearFishingUI(_o5947)
    for _o5948, _o5949 in pairs(Utility:GetUserInterface():GetChildren()) do
      if _o5949.Name == "FishingUIBill" then
        _o5949:Destroy()
      end
    end
  end
  function _o5325.IsScreenTransitioning(_o5950)
    local _o5951 = Utility:GetUserInterface():FindFirstChild("DungeonTransitionScreen")
    return _o5951 ~= nil and _o5951.Enabled
  end
  function _o5325.DestroyFishingInstance(_o5952, _o5953)
    if not _o5953 then
      return
    end
    pcall(function()
      _o5953.Cleaner:Destroy()
    end)
  end
  function _o5325.GetFishingWaterLevel(_o5954)
    local _o5955 = Services.Workspace:FindFirstChild("Env")
    local _o5956 = _o5955 and _o5955:FindFirstChild("WaterStuff")
    local _o5957 = _o5956 and _o5956:FindFirstChild("Falls")
    return _o5957 and _o5957.Position.Y or nil
  end
  function _o5325.GetFishingCastCFrame(_o5958, _o5959)
    local _o5960, _o5961 = Utility:GetHumanoidRootPart(), _o5958:GetFishingWaterLevel()
    if not _o5960 or not _o5961 then
      return nil
    end
    return _o5960.CFrame * CFrame.new(0, _o5961 - _o5960.Position.Y, -_o5959)
  end
  function _o5325.SnapBobbleToCast(_o5962, _o5963, _o5964)
    local _o5965 = _o5963 and _o5963.Bobble
    local _o5966, _o5967 = _o5965 and _o5965.Model, _o5962:GetFishingWaterLevel()
    if not _o5966 or not _o5967 then
      return false
    end
    _o5966.CFrame = CFrame.new(_o5964.Position.X, _o5967 + 2, _o5964.Position.Z)
    _o5966.AssemblyLinearVelocity = Vector3.new(0, -25, 0)
    return true
  end
  function _o5325.CleanupFishingMinigame(_o5968, _o5969, _o5970)
    if _o5969 and _o5969.Parent then
      _o5969:Destroy()
    end
    if _o5970.Cleaner.Update then
      _o5970.Cleaner.Update:Disconnect()
      _o5970.Cleaner.Update = nil
    end
  end
  function _o5325.CreateFishingMinigame(_o5971, _o5972)
    _o5972:_play("Reel")
    _o5972.Velocity = 0
    _o5972.MaxVelocity = 2
    _o5972.Acceleration = _o5972.Tool:GetAttribute("Acceleration")
    _o5972.Max = 2
    _o5972.BarPosition = _o5972.Max * 0.5
    _o5972.BarRadius = 0.25
    _o5972.FishTime = 2
    _o5972.MaxFishTime = 7.5
    _o5972.GameSeed = _o5972.Bobble.Model:GetAttribute("Seed")
    _o5972.GameRNG = Random.new(_o5972.GameSeed)
    _o5972.MinigameStartTime = os.clock()
    _o5972.MinigameUpdateCount = 0
    local _o5973 = Services.ReplicatedStorage.Fishing.Assets.UI.FishingUIBill:Clone()
    local _o5974 = _o5973.Frame.Player
    _o5974.Size = UDim2.new(_o5974.Size.X.Scale, _o5974.Size.X.Offset, _o5972.BarRadius, 0)
    _o5973.Adornee = _o5972.Character.PrimaryPart
    _o5973.Enabled = true
    _o5973.Parent = Services.Players.LocalPlayer.PlayerGui
    _o5972.Cleaner.UI = _o5973
    _o5972.UpdateClock = os.clock()
    _o5972.UpdateTime = _o5972.GameRNG:NextNumber(1, 3) / (_o5972.Bobble.Model:GetAttribute("MoveMultiplier") or 1)
    return _o5973
  end
  function _o5325.StepFishingMinigame(_o5975, _o5976, _o5977, _o5978, _o5979, _o5980)
    local _o5981 = _o5977.Frame
    local _o5982 = _o5981.Goal
    local _o5983 = _o5982.Position.Y.Scale
    if os.clock() - _o5976.UpdateClock >= _o5976.UpdateTime then
      _o5976.MinigameUpdateCount = _o5976.MinigameUpdateCount + 1
      _o5976.UpdateClock = os.clock()
      _o5976.UpdateTime = _o5976.GameRNG:NextNumber(1, 3) / (_o5976.Bobble.Model:GetAttribute("MoveMultiplier") or 1)
      Services.TweenService:Create(_o5982, TweenInfo.new(_o5976.UpdateTime / 2), {Position = UDim2.fromScale(0.5, _o5976.GameRNG:NextNumber())}):Play()
    end
    if _o5979 then
      _o5976.BarPosition = _o5983
    else
      _o5976.BarPosition = _o5976.BarPosition + (_o5983 - _o5976.BarPosition) * (_o5980 * _o5978)
    end
    _o5981.Player.Position = UDim2.fromScale(0.5, _o5976.BarPosition)
    local _o5984 = math.abs(_o5976.BarPosition - _o5983) <= _o5976.BarRadius / 2
    _o5976.FishTime = math.clamp(_o5976.FishTime + _o5978 * (_o5984 and 1 or -0.75), 0, _o5976.MaxFishTime)
    if _o5984 then
      _o5982.icon.ImageColor3 = Color3.fromRGB(172, 255, 127)
      _o5981.InfoText.Text = ""
    else
      _o5982.icon.ImageColor3 = Color3.fromRGB(255, 255, 255)
      _o5981.InfoText.Text = _o5976.BarPosition > _o5983 and "HOLD CLICK" or "RELEASE CLICK"
    end
    local _o5985 = math.clamp(_o5976.FishTime / _o5976.MaxFishTime, 0, 1)
    _o5981.Time.Fill.Size = UDim2.new(_o5981.Time.Fill.Size.X.Scale, _o5981.Time.Fill.Size.X.Offset, _o5985, 0)
    return _o5985
  end
  function _o5325.GetWaterFacing(_o5986, _o5987, _o5988)
    local _o5989 = _o5986:GetFishingWaterLevel()
    if not _o5989 then
      return _o5987
    end
    local _o5990 = RaycastParams.new()
    _o5990.FilterDescendantsInstances = {Utility:GetCharacterTimeout() or nil}
    for _o5991 = 0, 15 do
      local _o5992 = math.rad(math.ceil(_o5991 / 2) * 22.5 * (_o5991 % 2 == 0 and -1 or 1))
      local _o5993 = (_o5987 * CFrame.Angles(0, _o5992, 0)).LookVector
      local _o5994 = Services.Workspace:Raycast(_o5987.Position + _o5993 * _o5988 + Vector3.new(0, 50, 0), Vector3.new(0, -150, 0), _o5990)
      if not _o5994 or _o5994.Position.Y <= _o5989 + 1 then
        return CFrame.lookAt(_o5987.Position, _o5987.Position + Vector3.new(_o5993.X, 0, _o5993.Z))
      end
    end
    return _o5987
  end
  function _o5325.GetRodFromBackpack(_o5995)
    for _o5996, _o5997 in pairs(Utility:GetUserBackpack():GetChildren()) do
      if _o5997:IsA("Tool") and _o5997.Name:match("Rod") then
        return _o5997
      end
    end
    return nil
  end
  function _o5325.CraftBaitFromInventory(_o5998, _o5999)
    local _o6000, _o6001 = Services.HttpService:JSONDecode(_o5998:GetInventory()), _o5998:GetFishTable(_o5999)
    for _o6002 in pairs(_o6000) do
      if table.find(_o6001, _o6002) then
        Services.ReplicatedStorage:WaitForChild("CraftingRemote"):InvokeServer(unpack(_o5998:GetFishArguments(_o5999, _o6002)))
      end
    end
  end
  function _o5325.GetFishMax(_o6003, _o6004)
    local _o6005 = _o5331(_o5325.Modules, "ToolDesc", "Categories", "Fishing")
    local _o6006 = _o6005 and _o6005[_o6004]
    return _o6006 and tonumber(_o6006.Max)
  end
  function _o5325.SellFish(_o6007, _o6008, _o6009)
    Services.ReplicatedStorage:WaitForChild("FishingShopRemote"):InvokeServer({Fish = _o6008, All = _o6009, Method = "SellFish"})
  end
  function _o5325.BuyBait(_o6010, _o6011, _o6012)
    local _o6013 = Utility:GetCharacter()
    local _o6014 = _o6013 and _o6013:FindFirstChild("HumanoidRootPart")
    if not _o6014 then
      return
    end
    local _o6015 = Services.Workspace:FindFirstChild("BuyableItems")
    if not _o6015 then
      return
    end
    local _o6016, _o6017 = nil, math.huge
    for _o6018, _o6019 in ipairs(_o6015:GetChildren()) do
      if _o6019.Name == _o6011 then
        local _o6020 = (_o6019:GetPivot().Position - _o6014.Position).Magnitude
        if _o6020 < _o6017 then
          _o6016 = _o6019
          _o6017 = _o6020
        end
      end
    end
    if not _o6016 then
      return
    end
    Services.ReplicatedStorage:FindFirstChild("Events"):FindFirstChild("Shop"):InvokeServer(_o6016, _o6012 or 1)
  end
  function _o5325.GetFishTable(_o6021, _o6022, _o6023)
    local _o6024, _o6025 = _o5331(_o5325.Modules, "ToolDesc", "Categories", "Fishing"), {}
    if not _o6024 then
      return _o6025
    end
    for _o6026, _o6027 in pairs(_o6024) do
      if _o6027.Type == "Fish" then
        if _o6022 == "All" then
          table.insert(_o6025, _o6023 and {Name = _o6026, Color = _o5347[_o6027.Rare] or Color3.fromRGB(0, 0, 0)} or _o6026)
        elseif _o6027.Rare == _o6022 then
          table.insert(_o6025, _o6026)
        end
      end
    end
    return _o6025
  end
  function _o5325.GetFishArguments(_o6028, _o6029, _o6030)
    local _o6031 = {{BlueprintItem = string.format("%s Fish Bait", _o6029), Method = "Craft", ExtraData = {[string.format("%s Fish", _o6029)] = _o6030}}}
    return _o6031
  end
  function _o5325.GetFishInfo(_o6032, _o6033)
    if table.find(_o6032:GetFishTable("Common"), _o6033) then
      return "Common"
    end
    if table.find(_o6032:GetFishTable("Rare"), _o6033) then
      return "Rare"
    end
    if table.find(_o6032:GetFishTable("Legendary"), _o6033) then
      return "Legendary"
    end
    return
  end
  function _o5325.GetCurrentSea(_o6034)
    return _o5348[game.PlaceId]
  end
  function _o5325.ReturnQuestTypes(_o6035)
    if next(_o5325.CachedQuestTypes) then
      return _o5325.CachedQuestTypes
    end
    for _o6036, _o6037 in pairs(_o5325.Modules.NPCInteractions.Talks:GetDescendants()) do
      local _o6038 = false
      repeat
        if not _o6037:IsA("ModuleScript") then
          _o6038 = true
          break
        end
        local _o6039, _o6040 = pcall(require, _o6037)
        if not _o6039 or type(_o6040) ~= "table" then
          _o6038 = true
          break
        end
        if _o6040.QuestName and _o6040.QuestInfo and _o6040.QuestInfo.Type then
          _o5325.CachedQuestTypes[_o6040.QuestName] = _o6040.QuestInfo.Type
          _o5325.CachedQuestStages[_o6040.QuestName] = _o6040.QuestInfo.MultiQuest
        end
        _o6038 = true
      until true
      if not _o6038 then
        break
      end
    end
    return _o5325.CachedQuestTypes
  end
  function _o5325.IsCombatQuest(_o6041, _o6042)
    local _o6043 = _o5325:ReturnQuestTypes()[_o6042.QuestName]
    if not _o6043 then
      return tostring(_o6042.DisplayName):find("Defeat") ~= nil or tostring(_o6042.Description):find("Defeat") ~= nil
    end
    return _o6043 == "Defeat"
  end
  function _o5325.GetRecommendedQuest(_o6044, _o6045, _o6046)
    local _o6047, _o6048, _o6049 = _o5325:ReturnUserData().Stats.Level.Value, "None", "None"
    for _o6050, _o6051 in ipairs(_o5325.RecommendedModule.Routes[_o5325:GetCurrentSea()]) do
      local _o6052 = false
      repeat
        if not _o5325:IsCombatQuest(_o6051) then
          _o6052 = true
          break
        end
        if _o6046 and _o6046[_o6051.QuestName] or not _o6045 and _o5325:IsBossQuest(_o6051) then
          _o6052 = true
          break
        end
        if _o6047 >= _o6051.LevelRequirement then
          _o6049 = _o6051
        end
        if _o6047 >= _o6051.LevelRequirement and _o6047 < _o6051.UntilLevel then
          _o6048 = _o6051
          break
        end
        _o6052 = true
      until true
      if not _o6052 then
        break
      end
    end
    if _o6048 == "None" then
      _o6048 = _o6049
    end
    return _o6048
  end
  function _o5325.GetNearestQuest(_o6053, _o6054, _o6055)
    local _o6056 = Utility:GetHumanoidRootPart()
    if not _o6056 then
      return nil
    end
    local _o6057, _o6058, _o6059 = _o5325:GetQuestState(), math.huge
    local _o6060
    for _o6061, _o6062 in ipairs(_o5325.RecommendedModule.Routes[_o5325:GetCurrentSea()]) do
      local _o6063 = false
      repeat
        if not _o5325:IsCombatQuest(_o6062) then
          _o6063 = true
          break
        end
        if _o6055 and _o6055[_o6062.QuestName] or not _o6054 and _o5325:IsBossQuest(_o6062) then
          _o6063 = true
          break
        end
        local _o6064 = _o5325:GetNPCPosition(_o6062.NPC)
        if _o6064 then
          local _o6065 = (_o6064.Position - _o6056.Position).Magnitude
          if _o6065 < _o6058 then
            _o6058 = _o6065
            _o6059 = _o6062
          end
        end
        if _o6062.QuestName == _o6057 then
          _o6060 = _o6062
        end
        _o6063 = true
      until true
      if not _o6063 then
        break
      end
    end
    if _o6060 and not _o5325:IsQuestCompleted(_o6060.QuestName) then
      return _o6060
    end
    return _o6059
  end
  function _o5325.GetQuestState(_o6066)
    local _o6067 = _o6066:ReturnUserData()
    local _o6068 = _o6067 and _o6067:FindFirstChild("Quest")
    if not _o6068 then
      return "None", 0
    end
    local _o6069, _o6070 = _o6068:FindFirstChild("CurrentQuest"), _o6068:FindFirstChild("QuestProgress")
    return _o6069 and _o6069.Value or "None", _o6070 and _o6070.Value or 0
  end
  function _o5325.GetQuestMobName(_o6071, _o6072)
    _o6071:ReturnQuestTypes()
    local _o6073 = _o5325.CachedQuestStages[_o6072.QuestName]
    local _o6074 = _o6073 and _o6071:ReturnUserData()
    local _o6075 = _o6074 and _o6074:FindFirstChild("Quest")
    local _o6076 = _o6075 and _o6075:FindFirstChild("MultiQuestProgress")
    local _o6077 = _o6076 and _o6071:GetQuestState() == _o6072.QuestName and _o6073[tonumber(_o6076.Value)]
    return _o6077 and _o6077.MobName or _o6072.MobName
  end
  function _o5325.IsQuestCompleted(_o6078, _o6079)
    local _o6080 = _o6078:ReturnUserData()
    local _o6081 = _o6080 and _o6080:FindFirstChild("Quest")
    local _o6082 = _o6081 and _o6081:FindFirstChild("CompletedQuests")
    if not _o6082 then
      warn("[IsQuestCompleted] No CompletedQuests StringValue found")
      return false
    end
    local _o6083, _o6084 = pcall(function()
      return Services.HttpService:JSONDecode(_o6082.Value)
    end)
    if not _o6083 or not _o6084 then
      return false
    end
    for _o6085, _o6086 in ipairs(_o6084) do
      if _o6086 == _o6079 then
        return true
      end
    end
    return false
  end
  function _o5325.AbandonQuest(_o6087)
    Services.ReplicatedStorage:FindFirstChild("Events"):FindFirstChild("Quest"):InvokeServer({"quit"})
  end
  function _o5325.GetEnemiesByName(_o6088, _o6089)
    local _o6090 = {}
    for _o6091, _o6092 in pairs(_o6088:ReturnAllEnemies()) do
      if _o6092.Name == _o6089 then
        table.insert(_o6090, _o6092)
      end
    end
    return _o6090
  end
  function _o5325.IsEnemyTargetingUs(_o6093, _o6094)
    if not _o6094 then
      return false
    end
    local _o6095 = Utility:GetCharacter()
    if not _o6095 then
      return false
    end
    local _o6096 = _o6094:FindFirstChild("Info")
    local _o6097 = _o6096 and _o6096:FindFirstChild("Target")
    local _o6098 = _o6097 and _o6097.Value
    if not _o6098 then
      return false
    end
    return _o6098 == _o6095 or _o6098:IsDescendantOf(_o6095)
  end
  function _o5325.GetSpawnFacingCFrame(_o6099, _o6100, _o6101)
    local _o6102 = _o6100:FindFirstChild("Info")
    local _o6103, _o6104 = _o6102 and _o6102:FindFirstChild("SpawnCFrame"), _o6100:FindFirstChild("HumanoidRootPart")
    if not _o6103 or not _o6104 then
      return nil
    end
    local _o6105 = (_o6103.Value.Position - _o6104.Position) * Vector3.new(1, 0, 1)
    if _o6105.Magnitude < 3 then
      return nil
    end
    return CFrame.lookAt(_o6101, _o6101 + _o6105.Unit)
  end
  function _o5325.IsRangedEnemy(_o6106, _o6107)
    local _o6108 = _o6107:FindFirstChild("Info")
    local _o6109 = _o6108 and _o6108:FindFirstChild("CombatType")
    return _o6109 ~= nil and _o6109.Value == "Gun"
  end
  function _o5325.GetReachableEnemies(_o6110, _o6111, _o6112)
    local _o6113 = {}
    for _o6114, _o6115 in pairs(_o6111) do
      local _o6116 = _o6115:FindFirstChild("HumanoidRootPart")
      if _o6116 and not _o6110:CastFlightPath(_o6112, _o6116.Position + Vector3.new(0, 3, 0), true) then
        table.insert(_o6113, _o6115)
      end
    end
    return _o6113
  end
  function _o5325.GetEnemiesTargetingUs(_o6117, _o6118)
    local _o6119 = {}
    for _o6120, _o6121 in pairs(_o6118) do
      if _o6117:IsEnemyAlive(_o6121) and _o6117:IsEnemyTargetingUs(_o6121) then
        table.insert(_o6119, _o6121)
      end
    end
    return _o6119
  end
  function _o5325.GetPriorityEnemy(_o6122, _o6123, _o6124, _o6125)
    if _o6124 then
      local _o6126, _o6127 = Utility:GetHumanoidRootPart(), {}
      for _o6128, _o6129 in pairs(_o6123) do
        local _o6130 = _o6129:FindFirstChild("HumanoidRootPart")
        if _o6130 and _o6126 and _o6122:IsRangedEnemy(_o6129) and (_o6130.Position - _o6126.Position).Magnitude <= _o6125 then
          table.insert(_o6127, _o6129)
        end
      end
      if #_o6127 > 0 then
        return _o6122:SortDistances(_o6127)
      end
    end
    return _o6122:SortDistances(_o6123)
  end
  function _o5325.GetAggroSnapshot(_o6131, _o6132, _o6133, _o6134, _o6135)
    local _o6136, _o6137 = {Aggroed = {}, Unaggroed = {}}, Utility:GetHumanoidRootPart()
    if not _o6137 then
      return _o6136
    end
    for _o6138, _o6139 in pairs(_o6131:FilterByTargetSettings(_o6131:GetEnemiesByName(_o6132), _o6134)) do
      local _o6140 = false
      repeat
        local _o6141 = _o6139:FindFirstChild("HumanoidRootPart")
        if not _o6141 then
          _o6140 = true
          break
        end
        local _o6142 = (_o6141.Position - _o6137.Position).Magnitude
        if _o6133 and _o6142 > _o6133 then
          _o6140 = true
          break
        end
        local _o6143 = {Enemy = _o6139, Distance = _o6142, Ranged = _o6135 and _o6131:IsRangedEnemy(_o6139) or false}
        if _o6131:IsEnemyTargetingUs(_o6139) then
          table.insert(_o6136.Aggroed, _o6143)
        else
          table.insert(_o6136.Unaggroed, _o6143)
        end
        _o6140 = true
      until true
      if not _o6140 then
        break
      end
    end
    local function _o6144(_o6145, _o6146)
      return _o6145.Distance < _o6146.Distance
    end
    table.sort(_o6136.Aggroed, function(_o6147, _o6148)
      if _o6147.Ranged ~= _o6148.Ranged then
        return _o6147.Ranged
      end
      return _o6147.Distance < _o6148.Distance
    end)
    table.sort(_o6136.Unaggroed, _o6144)
    return _o6136
  end
  function _o5325.GetSeaLevel(_o6149)
    if _o5325.CachedSeaLevel ~= nil then
      return _o5325.CachedSeaLevel or nil
    end
    local _o6150 = workspace:FindFirstChild("Ocean")
    local _o6151 = _o6150 and _o6150:FindFirstChild("FarPlane", true)
    _o5325.CachedSeaLevel = _o6151 and _o6151.Position.Y or false
    return _o5325.CachedSeaLevel or nil
  end
  function _o5325.ExclusionList(_o6152)
    if _o5325.CachedExclusionList then
      return _o5325.CachedExclusionList
    end
    local _o6153, _o6154 = {}, workspace:FindFirstChild("Env") and workspace.Env:FindFirstChild("Trees")
    if _o6154 then
      table.insert(_o6153, _o6154)
    end
    local _o6155 = workspace:FindFirstChild("Islands")
    if _o6155 then
      for _o6156, _o6157 in ipairs(_o6155:GetChildren()) do
        local _o6158 = _o6157:FindFirstChild("Tree")
        if _o6158 then
          table.insert(_o6153, _o6158)
        end
      end
    end
    _o5325.CachedExclusionList = _o6153
    return _o6153
  end
  function _o5325.ReturnAllEnemies(_o6159)
    local _o6160 = {}
    for _o6161, _o6162 in pairs(Services.Workspace.NPCs:GetChildren()) do
      local _o6163 = false
      repeat
        if not _o6159:IsHostileEnemy(_o6162) or not _o6159:IsEnemyAlive(_o6162) then
          _o6163 = true
          break
        end
        table.insert(_o6160, _o6162)
        _o6163 = true
      until true
      if not _o6163 then
        break
      end
    end
    return _o6160
  end
  function _o5325.IsEnemyAlive(_o6164, _o6165)
    if not _o6165 then
      return
    end
    local _o6166, _o6167 = _o6165:FindFirstChild("Humanoid"), _o6165:FindFirstChild("HumanoidRootPart")
    if not _o6166 or not _o6167 then
      return false
    end
    if _o6166.Health <= 0 then
      return false
    end
    return true
  end
  function _o5325.IsHostileEnemy(_o6168, _o6169)
    if not _o6169 then
      return
    end
    local _o6170 = _o6169:FindFirstChild("Info")
    if not _o6170 then
      return
    end
    local _o6171 = _o6170:FindFirstChild("Hostile")
    if not _o6171 then
      return false
    end
    return _o6171.Value
  end
  function _o5325.IsRagdollStuck(_o6172, _o6173)
    local _o6174 = _o6173:FindFirstChildOfClass("Humanoid")
    return _o6174 ~= nil and _o6174.Health > 0 and _o6174:GetAttribute("isRagdolled") == true and _o6174:GetState() == Enum.HumanoidStateType.Physics
  end
  function _o5325.IsBossQuest(_o6175, _o6176)
    return _o6176.AppliesUntilNPCKilled ~= nil or _o6175:IsBossMob(_o6176.MobName)
  end
  _o5325.QuestAreaOverrides = {["Clear the Forest"] = {Area = "Whole Cake Forest", Height = 30}}
  function _o5325.GetQuestIdlePosition(_o6177, _o6178, _o6179)
    local _o6180 = _o5325.QuestAreaOverrides[_o6178.QuestName]
    return _o6180 and _o6180.Height and Vector3.new(_o6179.Position.X, _o6180.Height, _o6179.Position.Z) or _o6179.Position
  end
  function _o5325.GetQuestArea(_o6181, _o6182)
    local _o6183 = Services.Workspace:FindFirstChild("Effects")
    local _o6184, _o6185 = _o6183 and _o6183:FindFirstChild("Areas"), _o5325.QuestAreaOverrides[_o6182.QuestName]
    local _o6186 = _o6185 and _o6185.Area or _o6182.AreaName
    local _o6187 = _o6186 and _o6184 and _o6184:FindFirstChild(_o6186)
    return _o6187 and _o6187:IsA("BasePart") and _o6187 or nil
  end
  function _o5325.IsInsidePart(_o6188, _o6189, _o6190)
    local _o6191, _o6192 = _o6189.CFrame:PointToObjectSpace(_o6190), _o6189.Size / 2
    return math.abs(_o6191.X) <= _o6192.X and math.abs(_o6191.Y) <= _o6192.Y and math.abs(_o6191.Z) <= _o6192.Z
  end
  function _o5325.GetBossRespawnRemaining(_o6193, _o6194)
    for _o6195, _o6196 in ipairs(Services.Workspace:GetDescendants()) do
      local _o6197 = false
      repeat
        if _o6196.ClassName ~= "TextLabel" or string.sub(_o6196.Text, 1, #_o6194) ~= _o6194 then
          _o6197 = true
          break
        end
        local _o6198, _o6199 = string.match(_o6196.Text, "Respawns%s+in:%s*(%d+):(%d+)")
        if _o6198 then
          return tonumber(_o6198) * 60 + tonumber(_o6199)
        end
        _o6197 = true
      until true
      if not _o6197 then
        break
      end
    end
    return nil
  end
  function _o5325.IsBossEnemy(_o6200, _o6201)
    if not _o6201 then
      return false
    end
    return _o6201:FindFirstChild("Boss") ~= nil
  end
  function _o5325.IsBossMob(_o6202, _o6203)
    local _o6204 = Services.ReplicatedStorage:FindFirstChild("Replication")
    local _o6205 = _o6204 and _o6204:FindFirstChild("Bosses")
    if _o6205 and _o6205:FindFirstChild(_o6203) then
      return true
    end
    for _o6206, _o6207 in pairs(_o6202:GetEnemiesByName(_o6203)) do
      if _o6202:IsBossEnemy(_o6207) then
        return true
      end
    end
    return false
  end
  function _o5325.PassesTargetSettings(_o6208, _o6209, _o6210)
    if not _o6210 then
      return true
    end
    if _o6209 then
      return _o6210["Bosses"] == true
    end
    return _o6210["Regular"] == true
  end
  function _o5325.FilterByTargetSettings(_o6211, _o6212, _o6213)
    if not _o6213 then
      return _o6212
    end
    local _o6214 = {}
    for _o6215, _o6216 in pairs(_o6212) do
      if _o6211:PassesTargetSettings(_o6211:IsBossEnemy(_o6216), _o6213) then
        table.insert(_o6214, _o6216)
      end
    end
    return _o6214
  end
  function _o5325.GetFarmTargets(_o6217, _o6218)
    return _o6217:FilterByTargetSettings(_o6217:ReturnAllEnemies(), _o6218)
  end
  function _o5325.SortDistances(_o6219, _o6220)
    if not _o6220 then
      _o6220 = _o6219:ReturnAllEnemies()
    end
    local _o6221 = {}
    for _o6222, _o6223 in pairs(_o6220) do
      local _o6224 = false
      repeat
        local _o6225 = _o6223:FindFirstChild("HumanoidRootPart")
        if not _o6225 then
          _o6224 = true
          break
        end
        if not _o6221.Target or (_o6225.Position - Utility:GetHumanoidRootPart().Position).Magnitude < _o6221.Distance then
          _o6221.Distance = (_o6225.Position - Utility:GetHumanoidRootPart().Position).Magnitude
          _o6221.Target = _o6223
        end
        _o6224 = true
      until true
      if not _o6224 then
        break
      end
    end
    return _o6221.Target
  end
  function _o5325.GetEnemiesInRadius(_o6226, _o6227, _o6228)
    _o6227 = _o6227 or 35
    local _o6229, _o6230 = {}, Utility:GetHumanoidRootPart()
    if not _o6230 then
      return {}
    end
    local _o6231 = _o6226:ReturnAllEnemies()
    if not _o6231 then
      return {}
    end
    for _o6232, _o6233 in pairs(_o6231) do
      local _o6234 = _o6233:FindFirstChild("HumanoidRootPart")
      if _o6234 then
        local _o6235 = (_o6234.Position - _o6230.Position).Magnitude
        if _o6235 <= _o6227 then
          table.insert(_o6229, {Root = _o6228 and _o6233 or _o6234, Distance = _o6235})
        end
      end
    end
    table.sort(_o6229, function(_o6236, _o6237)
      return _o6236.Distance < _o6237.Distance
    end)
    local _o6238 = {}
    for _o6239, _o6240 in ipairs(_o6229) do
      _o6238[_o6239] = _o6240.Root
    end
    return _o6238
  end
  function _o5325.GetPriorityTarget(_o6241)
    local _o6242, _o6243, _o6244, _o6245 = {[1] = "Shotgun", [2] = "Bazooka", [3] = "Pistol", [4] = "*"}, _o6241:ReturnAllEnemies(), nil, math.huge
    for _o6246, _o6247 in pairs(_o6243) do
      local _o6248, _o6249 = _o6247:FindFirstChild("Info") and _o6247.Info:FindFirstChild("Weapon") and _o6247.Info.Weapon.Value, nil
      if _o6248 then
        for _o6250, _o6251 in ipairs(_o6242) do
          if _o6251 == _o6248 then
            _o6249 = _o6250
            break
          end
        end
      end
      if not _o6249 then
        _o6249 = #_o6242
      end
      if _o6249 < _o6245 then
        _o6245 = _o6249
        _o6244 = _o6247
      end
    end
    if not _o6244 and #_o6243 > 0 then
      _o6244 = _o6241:SortDistances(_o6243)
    end
    return _o6244
  end
  function _o5325.ReturnSwordInformation(_o6252)
    return require(_o5325.Modules.SwordHandle.SwordInfo)
  end
  function _o5325.GetTrueCooldown(_o6253, _o6254)
    if table.find(_o5359, _o6254) then
      return _o5360[_o6254]
    end
    local _o6255 = _o5325:ReturnSwordInformation()[_o6254]
    local _o6256 = _o6255 and _o6255.cooldown or _o5352
    if _o5360[_o6254] then
      _o6256 = _o5360[_o6254]
    end
    return _o6256
  end
  function _o5325.GetWeaponCooldown(_o6257)
    local _o6258 = Utility:GetCharacter()
    if not _o6258 then
      return _o5352
    end
    local _o6259, _o6260, _o6261 = _o5325:ReturnSwordInformation(), _o6258:FindFirstChildWhichIsA("Tool"), _o6258:GetAttribute("customM1")
    local _o6262 = _o6260 and _o6260.Name or ""
    local _o6263 = _o6259[_o6262]
    if _o6261 and _o6260 and _o5358[_o6261] and _o5358[_o6261] ~= _o6260.Name then
      _o6261 = nil
    end
    local _o6264 = _o6260 and _o6260:FindFirstChild("weaponOverride")
    if _o6264 then
      _o6262 = _o6264.Value
      _o6263 = _o6259[_o6262]
    end
    local _o6265 = _o5325:ReturnUserData()
    local _o6266 = _o6265 and _o6265.Stats.FightingStyle.Value
    if not _o6261 and _o6260 and not _o6263 and _o6266 and _o6266 ~= "" and Services.ReplicatedStorage.CombatAnimations:FindFirstChild(_o6266) and _o6260:GetAttribute("MeleeTool") ~= nil then
      local _o6267 = Utility:GetPlayer().Backpack:FindFirstChild(_o6266) or _o6260
      _o6262 = _o6267.Name
      _o6263 = _o6259[_o6262]
    end
    if _o6260 and _o6260:GetAttribute("Offhand") and _o6263 and _o6263.offhandData then
      _o6263 = _o6263.offhandData
    end
    if not _o6261 and _o6263 and _o6263.cooldown then
      return _o6263.cooldown
    end
    return _o5325:GetTrueCooldown(_o6261 or _o6262)
  end
  function _o5325.GetComboLength(_o6268)
    local _o6269 = Utility:GetCharacter()
    if _o6269 and _o6269:GetAttribute("customM1") == "LeopardHybird" then
      return _o5357
    end
    return _o5356
  end
  function _o5325.GetComboRecovery(_o6270)
    local _o6271, _o6272 = Utility:GetCharacter(), _o5325:GetWeaponCooldown() + _o5353 + _o5354
    if _o6271 and _o6271:FindFirstChild("VenomDemonModel") then
      _o6272 = _o6272 + _o5355
    end
    return _o6272
  end
  function _o5325.GetM1Profile(_o6273, _o6274)
    local _o6275 = Utility:GetCharacter()
    local _o6276, _o6277 = _o6275 and _o6275:FindFirstChildWhichIsA("Tool"), Services.ReplicatedStorage:FindFirstChild("CombatAnimations")
    local _o6278 = _o6277.Melee:FindFirstChild("Punch" .. _o6274)
    if not _o6276 or _o6275:GetAttribute("customM1") then
      return "Melee", _o6278
    end
    local _o6279 = _o6273:ReturnUserData().Stats.FightingStyle.Value
    if _o6279 ~= "" and _o6277:FindFirstChild(_o6279) and _o6276:GetAttribute("MeleeTool") ~= nil then
      _o6276 = Utility:GetPlayer().Backpack:FindFirstChild(_o6279) or _o6276
    end
    local _o6280 = _o6276:FindFirstChild("weaponOverride")
    if _o6273:ReturnSwordInformation()[_o6276.Name] or _o6280 then
      local _o6281 = Services.ReplicatedStorage.Modules.SwordHandle.Swords
      local _o6282 = _o6281:FindFirstChild(_o6276.Name) or _o6280 and _o6281:FindFirstChild(_o6280.Value)
      local _o6283 = _o6282 and (_o6276:GetAttribute("Offhand") and _o6282:FindFirstChild("OffhandSlashes") or _o6282:FindFirstChild("Slashes"))
      return "Sword", _o6283 and _o6283:FindFirstChild("Slash" .. _o6274) or _o6278
    end
    local _o6284 = _o6277:FindFirstChild(_o6276.Name)
    if _o6284 then
      if _o6276.Name == "BlackLeg" and _o6275:FindFirstChild("Diable") then
        _o6284 = _o6277.Diable
      end
      return _o6276.Name, _o6284:FindFirstChild("Punch" .. _o6274) or _o6278
    end
    return "Melee", _o6278
  end
  function _o5325.PerformKillAuraSwing(_o6285, _o6286, _o6287)
    local _o6288 = _o6287 or _o5325:GetEnemiesInRadius(15)
    if not _o6288 or #_o6288 == 0 then
      if _o6286.CurrentPunch ~= 1 then
        Services.ReplicatedStorage:FindFirstChild("Events"):FindFirstChild("CombatRegister"):InvokeServer({"cancelSwing"})
        _o6286.CurrentPunch = 1
      end
      _o6286.RepositionHits = false
      _o6286.NextSwingTime = nil
      task.wait()
      return
    end
    if _o6286.NextSwingTime and tick() < _o6286.NextSwingTime then
      return
    end
    local _o6289, _o6290 = Services.ReplicatedStorage:FindFirstChild("Events"):FindFirstChild("CombatRegister"), _o6286.CurrentPunch
    local _o6291, _o6292 = _o5325:GetM1Profile(_o6290)
    task.spawn(_o6289.InvokeServer, _o6289, {"swingsfx", _o6291, _o6290, "Ground", false, _o6292, 5, 2})
    _o6286.RepositionHits = true
    task.spawn(_o6289.InvokeServer, _o6289, {[1] = "damage", [2] = _o6288, [3] = _o6291, [4] = {_o6290, "Ground", _o6291}, [5] = true, [6] = Utility:GetHumanoidRootPart().CFrame, ["aircombo"] = "Ground"})
    if _o6286.CurrentPunch >= _o5325:GetComboLength() then
      _o6286.CurrentPunch = 1
      _o6286.RepositionHits = false
      _o6286.NextSwingTime = tick() + (_o6286.ComboRecovery or _o5325:GetComboRecovery())
    else
      _o6286.CurrentPunch = _o6286.CurrentPunch + 1
      _o6286.NextSwingTime = tick() + _o5325:GetWeaponCooldown()
    end
  end
  function _o5325.SetBlockHeld(_o6293, _o6294)
    getrenv()._G.HoldingBlockKey = _o6294
  end
  function _o5325.CreateFloat(_o6295)
    local _o6296 = Instance.new("BodyVelocity")
    if protectinstance then
      protectinstance(_o6296)
    end
    _o6296.MaxForce = Vector3.new(100000, 100000, 100000)
    _o6296.Velocity = Vector3.new(0, 0, 0)
    _o6296.Parent = Utility:GetHumanoidRootPart()
    return _o6296
  end
  _o5325.StatAllocationOrder = {{Type = "Strength", Flag = "Strength_Amount"}, {Type = "Defense", Flag = "Defense_Amount"}, {Type = "Stamina", Flag = "Stamina_Amount"}, {Type = "SwordMastery", Flag = "Sword_Mastery_Amount"}, {Type = "GunMastery", Flag = "Gun_Mastery_Amount"}, {Type = "FightingStyleMastery", Flag = "Fighting_Style_Mastery_Amount", RequiresFightingStyle = true}, {Type = "DevilFruitMastery", Flag = "Devil_Fruit_Mastery_Amount", RequiresDevilFruit = true}}
  _o5325.ChestColors = {["Common Chest"] = Color3.fromRGB(163, 162, 165), ["Uncommon Chest"] = Color3.fromRGB(85, 255, 0), ["Rare Chest"] = Color3.fromRGB(0, 170, 255), ["Epic Chest"] = Color3.fromRGB(150, 120, 255), ["Legendary Chest"] = Color3.fromRGB(255, 170, 0), ["Mythical Chest"] = Color3.fromRGB(170, 0, 255)}
  _o5325.RarityOrder = {Common = 1, Uncommon = 2, Rare = 3, Epic = 4, Legendary = 5, Mythical = 6, Collectable = 7}
  _o5325.LootCategories = {Fruit = "Devil Fruits", Katana = "Swords", Katana2 = "Swords", Hammer = "Swords", Grip = "Fighting Styles", Gun = "Guns", Cannonball = "Guns", Drink = "Consumables", Food = "Consumables", Artifact = "Accessories", Essence = "Accessories", Item = "Accessories", Key = "Accessories", Core = "Accessories", ETPose = "Accessories"}
  function _o5325.GetRarityRank(_o6297, _o6298)
    return _o5325.RarityOrder[_o6298] or 0
  end
  function _o5325.IsBattleRoyale(_o6299)
    local _o6300 = Services.ReplicatedStorage:FindFirstChild("reservedCode")
    return _o6300 ~= nil and _o6300:GetAttribute("battleRoyale") ~= nil
  end
  function _o5325.GetLootInfo(_o6301, _o6302)
    if _o6302.ActionText ~= "Open" and _o6302.ActionText ~= "Grab" then
      return nil
    end
    local _o6303 = _o6302.Parent
    if not _o6303 or not _o6303:IsA("BasePart") then
      return nil
    end
    local _o6304 = _o6303:FindFirstAncestorWhichIsA("Model") or _o6303
    local _o6305 = {Prompt = _o6302, Part = _o6303, Model = _o6304, Name = _o6302.ObjectText, Position = _o6303.Position, Reach = _o6302.MaxActivationDistance}
    if _o6305.Name:find("Chest") then
      _o6305.Category = "Chests"
      _o6305.Rarity = _o6305.Name:gsub(" Chest", "")
      _o6305.Rank = _o5325:GetRarityRank(_o6305.Rarity)
      return _o6305
    end
    local _o6306 = _o6304:GetAttribute("FightingStyle")
    if _o6306 then
      _o6305.Name = _o6306
      _o6305.Category = "Fighting Styles"
    end
    local _o6307 = _o5325.ToolInformation[_o6305.Name]
    _o6305.Rarity = _o6307 and _o6307.Rare or "Common"
    _o6305.Category = _o6305.Category or _o6307 and _o5325.LootCategories[_o6307.Type] or "Cosmetics"
    _o6305.Rank = _o5325:GetRarityRank(_o6305.Rarity)
    return _o6305
  end
  function _o5325.GetLootCandidates(_o6308, _o6309)
    local _o6310, _o6311 = Utility:GetHumanoidRootPart(), Services.Workspace:FindFirstChild("Effects")
    if not _o6310 or not _o6311 then
      return {}
    end
    local _o6312 = {}
    for _o6313, _o6314 in ipairs(_o6311:GetDescendants()) do
      local _o6315 = false
      repeat
        if not _o6314:IsA("ProximityPrompt") or not _o6314.Enabled then
          _o6315 = true
          break
        end
        local _o6316 = _o5325:GetLootInfo(_o6314)
        if not _o6316 then
          _o6315 = true
          break
        end
        _o6316.Distance = (_o6316.Position - _o6310.Position).Magnitude
        if _o6309 and _o6316.Distance > _o6309 then
          _o6315 = true
          break
        end
        table.insert(_o6312, _o6316)
        _o6315 = true
      until true
      if not _o6315 then
        break
      end
    end
    table.sort(_o6312, function(_o6317, _o6318)
      if _o6317.Rank ~= _o6318.Rank then
        return _o6317.Rank > _o6318.Rank
      end
      return _o6317.Distance < _o6318.Distance
    end)
    return _o6312
  end
  function _o5325.IsPlayerNearPosition(_o6319, _o6320, _o6321)
    local _o6322 = Utility:GetCharacter()
    for _o6323, _o6324 in pairs(Services.Players:GetPlayers()) do
      local _o6325 = false
      repeat
        local _o6326 = _o6324.Character
        if not _o6326 or _o6326 == _o6322 then
          _o6325 = true
          break
        end
        local _o6327, _o6328 = _o6326:FindFirstChild("HumanoidRootPart"), _o6326:FindFirstChildOfClass("Humanoid")
        if _o6327 and _o6328 and _o6328.Health > 0 and (_o6327.Position - _o6320).Magnitude <= _o6321 then
          return true
        end
        _o6325 = true
      until true
      if not _o6325 then
        break
      end
    end
    return false
  end
  function _o5325.GetInventoryTools(_o6329)
    local _o6330 = {}
    local function _o6331(_o6332)
      if not _o6332 then
        return
      end
      for _o6333, _o6334 in pairs(_o6332:GetChildren()) do
        local _o6335 = false
        repeat
          if not _o6334:IsA("Tool") then
            _o6335 = true
            break
          end
          local _o6336 = _o5325.ToolInformation[_o6334.Name]
          local _o6337 = _o6336 and _o6336.Type or "Item"
          table.insert(_o6330, {Tool = _o6334, Name = _o6334.Name, Type = _o6337, Rarity = _o6336 and _o6336.Rare or "Common", Rank = _o5325:GetRarityRank(_o6336 and _o6336.Rare), Category = _o5325.LootCategories[_o6337] or "Cosmetics", Droppable = _o6334:FindFirstChild("CanBeDropped") ~= nil})
          _o6335 = true
        until true
        if not _o6335 then
          break
        end
      end
    end
    _o6331(Utility:GetUserBackpack())
    _o6331(Utility:GetCharacter())
    return _o6330
  end
  function _o5325.DropTool(_o6338, _o6339)
    local _o6340, _o6341 = Utility:GetCharacter(), Utility:GetHumanoid()
    if not _o6339 or not _o6339.Parent or not _o6340 or not _o6341 then
      return false
    end
    if _o6339.Parent ~= _o6340 then
      _o6341:EquipTool(_o6339)
      local _o6342 = 0
      while _o6339.Parent ~= _o6340 and _o6342 < 1 do
        _o6342 = _o6342 + task.wait()
      end
    end
    if _o6339.Parent ~= _o6340 or not _o6339:FindFirstChild("CanBeDropped") then
      return false
    end
    return pcall(function()
      _o5325.Events.Tools:InvokeServer("drop", _o6339)
    end)
  end
  function _o5325.HoldProximityPrompt(_o6343, _o6344, _o6345)
    if not _o6344 or not _o6344.Parent or not _o6344.Enabled then
      return false
    end
    _o6344:InputHoldBegin()
    local _o6346, _o6347 = _o6344.HoldDuration, 0
    while _o6347 < _o6346 + (_o6345 or 0.14999999999999999) do
      if not _o6344.Parent then
        return false
      end
      _o6347 = _o6347 + task.wait()
    end
    _o6344:InputHoldEnd()
    return true
  end
  function _o5325.GetQuestData(_o6348, _o6349)
    for _o6350, _o6351 in ipairs(_o5325.RecommendedModule.Routes[_o5325:GetCurrentSea()] or {}) do
      if _o6351.QuestName == _o6349 then
        return _o6351
      end
    end
    if _o5325.RecommendedModule.ArmamentTraining.QuestName == _o6349 then
      return _o5325.RecommendedModule.ArmamentTraining
    end
    return nil
  end
  function _o5325.IsBannedQuest(_o6352, _o6353)
    if not _o6353 then
      return false
    end
    for _o6354, _o6355 in ipairs(_o5325.BannedQuestMobs) do
      if string.sub(_o6353.MobName, 1, #_o6355) == _o6355 then
        return true
      end
    end
    return false
  end
  function _o5325.IsSkyQuest(_o6356, _o6357)
    local _o6358 = _o6357 and _o5325:GetNPCPosition(_o6357.NPC)
    return _o6358 ~= nil and _o6358.Position.Y > 1000
  end
  function _o5325.GetSpawnIsland(_o6359, _o6360)
    local _o6361, _o6362, _o6363, _o6364 = Services.Workspace:FindFirstChild("Islands"), math.huge
    for _o6365, _o6366 in ipairs(_o6361 and _o6361:GetChildren() or {}) do
      local _o6367 = _o6366:IsA("Model") and _o6366:GetPivot().Position
      if _o6367 and (_o6367 - _o6360).Magnitude < _o6362 then
        _o6363 = _o6366.Name
        _o6364 = _o6367
        _o6362 = (_o6367 - _o6360).Magnitude
      end
    end
    return _o6363, _o6364
  end
  function _o5325.GetIslandSpawnPoint(_o6368, _o6369)
    local _o6370 = _o5326(Services.Workspace, "Islands", _o6369, "SpawnPoint")
    return _o6370 and (_o6370:IsA("BasePart") and _o6370.Position or _o6370:GetPivot().Position) or nil
  end
  function _o5325.GetSpawnRobo(_o6371, _o6372)
    local _o6373 = Services.Workspace:FindFirstChild("NPCs")
    local _o6374 = table.clone(_o6373 and _o6373:GetChildren() or {})
    for _o6375, _o6376 in ipairs(getnilinstances()) do
      table.insert(_o6374, _o6376)
    end
    for _o6377, _o6378 in ipairs(_o6374) do
      local _o6379 = _o6378.Name == "Robo" and _o6378:FindFirstChild("HumanoidRootPart")
      if _o6379 and _o6371:GetSpawnIsland(_o6379.Position) == _o6372 then
        local _o6380 = _o6378:FindFirstChild("forceSpawn")
        return _o6378, _o6380 and _o6380:IsA("StringValue") and _o6380.Value ~= "" and _o6380.Value or _o6372
      end
    end
    return nil, _o6372
  end
  function _o5325.GetCurrentSpawnPoint(_o6381)
    local _o6382 = _o6381:ReturnUserData()
    local _o6383 = _o6382 and _o6382.Stats:FindFirstChild("SpawnPoint")
    return _o6383 and _o6383.Value or nil
  end
  function _o5325.RequestSetSpawn(_o6384, _o6385)
    Services.ReplicatedStorage.Events.SetSpawn:FireServer(nil, _o6385)
  end
  function _o5325.GetFloorHeight(_o6386, _o6387, _o6388)
    local _o6389 = RaycastParams.new()
    _o6389.FilterType = Enum.RaycastFilterType.Exclude
    _o6389.FilterDescendantsInstances = _o6388 or {}
    local _o6390 = workspace:Raycast(_o6387, Vector3.new(0, -500, 0), _o6389)
    return _o6390 and _o6390.Position.Y or 0
  end
  _o5325.IdentityStatLabels = {Level = true, Bounty = true}
  _o5325.IdentityStatParents = {Peli = true, Level = true, Bounty = true}
  _o5325.IdentityNameLabels = {CrewName = true}
  function _o5325.GetIdentityRoots(_o6391)
    local _o6392, _o6393 = {Utility:GetPlayer():FindFirstChildOfClass("PlayerGui"), Services.CoreGui:FindFirstChild("PlayerList"), Services.CoreGui:FindFirstChild("ExperienceChat"), Services.Workspace:FindFirstChild("PlayerCharacters")}, {}
    for _o6394 = 1, 4 do
      if _o6392[_o6394] then
        table.insert(_o6393, _o6392[_o6394])
      end
    end
    return _o6393
  end
  function _o5325.GetIdentityLabels(_o6395)
    local _o6396, _o6397 = {}, _o6395:GetIdentityRoots()
    for _o6398, _o6399 in ipairs(Services.Players:GetPlayers()) do
      if _o6399.Character then
        table.insert(_o6397, _o6399.Character)
      end
    end
    for _o6400, _o6401 in ipairs(_o6397) do
      for _o6402, _o6403 in ipairs(_o6401:GetDescendants()) do
        if _o6403:IsA("TextLabel") or _o6403:IsA("TextButton") then
          table.insert(_o6396, _o6403)
        end
      end
    end
    return _o6396
  end
  function _o5325.GetIdentityNames(_o6404, _o6405)
    local _o6406 = Utility:GetPlayer()
    local _o6407 = {tostring(_o6406.UserId)}
    for _o6408, _o6409 in ipairs(Services.Players:GetPlayers()) do
      if _o6405 ~= "Low" or _o6409 == _o6406 then
        table.insert(_o6407, _o6409.Name)
        table.insert(_o6407, _o6409.DisplayName)
      end
    end
    return _o6407
  end
  function _o5325.MaskIdentityText(_o6410, _o6411, _o6412, _o6413, _o6414)
    local _o6415 = _o6411.Parent
    if _o6413 ~= "Low" and (_o6410.IdentityNameLabels[_o6411.Name] or _o6415 and _o6410.IdentityNameLabels[_o6415.Name]) then
      return "Hidden"
    end
    if _o6413 == "Extreme" and (_o6410.IdentityStatLabels[_o6411.Name] or _o6415 and _o6410.IdentityStatParents[_o6415.Name] or _o6411:FindFirstAncestor("Peli") or _o6411.Name == "Progress" and _o6411:FindFirstAncestor("Experience") or _o6415 and _o6415.Name == "Progress" and _o6415:FindFirstAncestor("Experience")) then
      _o6412 = string.gsub(_o6412, "%d[%d,%.]*[KMBTkmbt]?%+?", "???")
    end
    for _o6416 in pairs(_o6414) do
      _o6412 = string.gsub(_o6412, "%f[%w_]" .. string.gsub(_o6416, "%p", "%%%0") .. "%f[^%w_]", "Hidden")
    end
    return _o6412
  end
  function _o5325.ApplyIdentityMask(_o6417, _o6418, _o6419, _o6420, _o6421, _o6422)
    local _o6423 = _o6422[_o6418] == _o6418.Text and _o6421[_o6418] or _o6418.Text
    local _o6424 = _o6417:MaskIdentityText(_o6418, _o6423, _o6419, _o6420)
    _o6421[_o6418] = _o6424 ~= _o6423 and _o6423 or nil
    _o6422[_o6418] = _o6424 ~= _o6423 and _o6424 or nil
    if _o6418.Text ~= _o6424 then
      _o6418.Text = _o6424
    end
  end
  _o5325.QuestProgressPath = _o5325.PrivateServersFolder .. "/QuestProgress.json"
  _o5325.SecondSeaQuest = {LevelRequirement = 325, PlaceId = 7465136166, Gatekeeper = "Gatekeeper Puff", GatekeeperFallback = Vector3.new(-8011.3999999999996, 69.599999999999994, -8540.1000000000004), WorldScroll = Vector3.new(-7348.8999999999996, 0.40000000000000002, -14950.200000000001), ShrineApproach = Vector3.new(-7328, 3.5, -14950.200000000001), Steps = {"Talk To Gatekeeper Puff", "Grab World Scroll", "Open The Gate", "Enter Second Sea"}}
  _o5325.RoofHopIslands = {["Shark Park"] = true}
  _o5325.QuestDescents = {["Road to Armament"] = {Vector3.new(-4268, 166.40000000000001, -2988), Vector3.new(-4292, 166.40000000000001, -2960), Vector3.new(-4300, 115.40000000000001, -2952), Vector3.new(-4304, 115.40000000000001, -2908), Vector3.new(-4324, 115.40000000000001, -2888), Vector3.new(-4334, 74.400000000000006, -2884)}}
  _o5325.QuestApproaches = {["Help Robert"] = {Vector3.new(-1440, 5, -5118), Vector3.new(-1455, 12, -5118), Vector3.new(-1467, 22, -5118), Vector3.new(-1479, 32, -5118), Vector3.new(-1491, 42, -5118), Vector3.new(-1503, 52, -5118), Vector3.new(-1511, 55, -5118)}, ["Help Kevin"] = {Vector3.new(-1238, 5, -5120), Vector3.new(-1226, 11, -5120), Vector3.new(-1214, 22, -5120), Vector3.new(-1202, 33, -5120), Vector3.new(-1190, 44, -5120), Vector3.new(-1178, 55, -5120), Vector3.new(-1170, 55, -5120)}}
  _o5325.SkyWalkQuest = {LevelRequirement = 125, Cost = 50000, Trainer = "Yi", TrainerFallback = Vector3.new(-3086.0999999999999, 94.599999999999994, -11755.5), TalkDistance = 12, Approach = {Vector3.new(-3153, 5.5, -11739), Vector3.new(-3112, 46.5, -11739), Vector3.new(-3095, 46.5, -11739), Vector3.new(-3095, 46.5, -11750), Vector3.new(-3082, 46, -11750), Vector3.new(-3082, 46.5, -11764), Vector3.new(-3077, 46.5, -11766), Vector3.new(-3077, 58.5, -11778), Vector3.new(-3077, 58.5, -11796), Vector3.new(-3068, 58.5, -11797), Vector3.new(-3068, 58.5, -11831), Vector3.new(-3073, 58.5, -11831), Vector3.new(-3089, 74.5, -11831), Vector3.new(-3104, 89.5, -11830), Vector3.new(-3105, 91.5, -11828), Vector3.new(-3105, 92.5, -11757), Vector3.new(-3087, 91.5, -11756)}, Steps = {"Reach Level 125", "Collect 50000 Peli", "Talk To Yi"}}
  function _o5325.IsSkyWalkLearned(_o6425)
    return _o6425:ReturnUserData().Skills.skyWalk.Value == true
  end
  function _o5325.GetSkyWalkStep(_o6426)
    local _o6427 = _o6426:ReturnUserData().Stats
    if _o6426:IsSkyWalkLearned() then
      return #_o6426.SkyWalkQuest.Steps + 1
    end
    if _o6427.Level.Value < _o6426.SkyWalkQuest.LevelRequirement then
      return 1
    end
    return _o6427.Peli.Value < _o6426.SkyWalkQuest.Cost and 2 or 3
  end
  function _o5325.GetNPCWorldPosition(_o6428, _o6429, _o6430)
    local _o6431, _o6432 = _o5326(Services.Workspace, "NPCs", _o6429, "HumanoidRootPart"), _o6428:GetNPCPosition(_o6429)
    return _o6431 and _o6431.Position or _o6432 and _o6432.Position or _o6430
  end
  function _o5325.GetQuestProgress(_o6433, _o6434)
    local _o6435, _o6436 = pcall(function()
      return Services.HttpService:JSONDecode(readfile(_o5325.QuestProgressPath))
    end)
    local _o6437 = _o6435 and type(_o6436) == "table" and _o6436[tostring(Utility:GetPlayer().UserId)]
    return type(_o6437) == "table" and type(_o6437[_o6434]) == "table" and _o6437[_o6434] or {}
  end
  function _o5325.SetQuestProgress(_o6438, _o6439, _o6440, _o6441)
    local _o6442, _o6443 = pcall(function()
      return Services.HttpService:JSONDecode(readfile(_o5325.QuestProgressPath))
    end)
    _o6443 = _o6442 and type(_o6443) == "table" and _o6443 or {}
    local _o6444 = tostring(Utility:GetPlayer().UserId)
    _o6443[_o6444] = type(_o6443[_o6444]) == "table" and _o6443[_o6444] or {}
    _o6443[_o6444][_o6439] = type(_o6443[_o6444][_o6439]) == "table" and _o6443[_o6444][_o6439] or {}
    _o6443[_o6444][_o6439][_o6440] = _o6441
    return pcall(function()
      local _o6445
      for _o6446 in string.gmatch(_o5325.PrivateServersFolder, "[^/]+") do
        _o6445 = _o6445 and _o6445 .. "/" .. _o6446 or _o6446
        if not isfolder(_o6445) then
          makefolder(_o6445)
        end
      end
      writefile(_o5325.QuestProgressPath, Services.HttpService:JSONEncode(_o6443))
    end)
  end
  function _o5325.IsArmamentLearned(_o6447)
    return _o6447:ReturnUserData().Stats.BusoMastery.Value >= 1 or _o6447:IsQuestCompleted(_o6447.RecommendedModule.ArmamentTraining.QuestName)
  end
  function _o5325.IsReverseGateOpen(_o6448)
    local _o6449 = _o5326(Services.Workspace, "Islands", "Reverse Mountain", "Gate", "Barrier")
    return _o6449 ~= nil and _o6449.CastShadow == false
  end
  function _o5325.IsReverseGateLoaded(_o6450)
    return _o5326(Services.Workspace, "Islands", "Reverse Mountain", "Gate", "Barrier") ~= nil and _o5326(Services.Workspace, "NPCs", _o6450.SecondSeaQuest.Gatekeeper) ~= nil
  end
  function _o5325.GetSecondSeaStep(_o6451, _o6452)
    local _o6453 = _o6451:ReturnUserData().Stats
    local _o6454 = _o6453:FindFirstChild("2ndSea")
    if _o6451:GetCurrentSea() == "SecondSea" or _o6454 and _o6454.Value == true then
      return #_o6451.SecondSeaQuest.Steps + 1
    end
    if _o6451:HasItem("World Scroll") then
      return _o6451:IsReverseGateOpen() and 4 or 3
    end
    return _o6452 and 2 or 1
  end
  function _o5325.MeetsSecondSeaLevel(_o6455)
    return _o6455:ReturnUserData().Stats.Level.Value >= _o6455.SecondSeaQuest.LevelRequirement
  end
  function _o5325.GetWorldScrollPrompt(_o6456)
    local _o6457 = _o5326(Services.Workspace, "Effects", "World Scroll")
    return _o6457 and _o6457:FindFirstChildWhichIsA("ProximityPrompt", true) or nil
  end
  function _o5325.GetGatekeeperPosition(_o6458)
    local _o6459, _o6460 = _o5326(Services.Workspace, "NPCs", _o6458.SecondSeaQuest.Gatekeeper, "HumanoidRootPart"), _o6458:GetNPCPosition(_o6458.SecondSeaQuest.Gatekeeper)
    return _o6459 and _o6459.Position or _o6460 and _o6460.Position or _o6458.SecondSeaQuest.GatekeeperFallback
  end
  function _o5325.StartNPCChat(_o6461, _o6462)
    local _o6463, _o6464 = _o5326(Services.Workspace, "NPCs", _o6462), _o5331(_o5325.Modules, "NPCInteractions")
    if not _o6463 or not _o6464 then
      return false
    end
    setthreadidentity(2)
    return pcall(_o6464.startchat, _o6464, _o6463)
  end
  function _o5325.IsNPCChatOpen(_o6465)
    return Utility:GetPlayer().PlayerGui:FindFirstChild("NPCCHAT") ~= nil
  end
  function _o5325.PressNPCChat(_o6466)
    local _o6467 = Utility:GetPlayer().PlayerGui:FindFirstChild("NPCCHAT")
    local _o6468 = _o6467 and _o6467:FindFirstChild("Frame")
    if not _o6468 then
      return false
    end
    for _o6469, _o6470 in ipairs({"endChat", "go"}) do
      local _o6471 = _o6468:FindFirstChild(_o6470)
      if _o6471 and _o6471.Visible and _o6471.TextTransparency < 0.5 and (_o6470 == "endChat" or _o6471.Text ~= "") then
        local _o6472 = getconnections(_o6471.Activated)
        for _o6473, _o6474 in ipairs(#_o6472 > 0 and _o6472 or getconnections(_o6471.MouseButton1Click)) do
          _o6474:Fire()
        end
        return true
      end
    end
    return false
  end
  function _o5325.TeleportToSea(_o6475, _o6476)
    Services.TeleportService:Teleport(_o6476, Utility:GetPlayer())
  end
  _o5325.ProgressQuests = {{Name = "Geppo", Flag = "Learn_Geppo"}, {Name = "Armament Haki", Flag = "Learn_Armament_Haki"}, {Name = "Second Sea", Flag = "Unlock_Second_Sea"}}
  function _o5325.IsProgressQuestReady(_o6477, _o6478)
    local _o6479 = _o6477:ReturnUserData().Stats
    if _o6477:GetCurrentSea() ~= "FirstSea" then
      return false
    end
    if _o6478 == "Geppo" then
      return not _o6477:IsSkyWalkLearned() and _o6479.Level.Value >= _o6477.SkyWalkQuest.LevelRequirement and _o6479.Peli.Value >= _o6477.SkyWalkQuest.Cost
    elseif _o6478 == "Armament Haki" then
      local _o6480 = _o6477.RecommendedModule.ArmamentTraining
      return not _o6477:IsArmamentLearned() and _o6479.Level.Value >= _o6480.LevelRequirement and (_o6477:GetQuestState() == _o6480.QuestName or _o6479.Peli.Value >= _o6480.Cost)
    elseif _o6478 == "Second Sea" then
      return _o6477:MeetsSecondSeaLevel() and _o6477:GetSecondSeaStep(_o6477:GetQuestProgress("Second Sea").Talked) <= #_o6477.SecondSeaQuest.Steps
    end
    return false
  end
  function _o5325.GetProgressQuestCost(_o6481, _o6482)
    local _o6483 = _o6481:ReturnUserData().Stats
    if _o6481:GetCurrentSea() ~= "FirstSea" then
      return nil
    end
    if _o6482 == "Geppo" and not _o6481:IsSkyWalkLearned() and _o6483.Level.Value >= _o6481.SkyWalkQuest.LevelRequirement then
      return _o6481.SkyWalkQuest.Cost
    elseif _o6482 == "Armament Haki" then
      local _o6484 = _o6481.RecommendedModule.ArmamentTraining
      if not _o6481:IsArmamentLearned() and _o6483.Level.Value >= _o6484.LevelRequirement and _o6481:GetQuestState() ~= _o6484.QuestName then
        return _o6484.Cost
      end
    end
    return nil
  end
  _o5325.PeliFishing = {Shop = Vector3.new(-1340, 4, -4984), Dock = Vector3.new(-1277, 4, -4934), Rod = "Fishing Rod", RodPrice = 50, Bait = "Common Fish Bait", BaitPrice = 45}
  function _o5325.GetItemCount(_o6485, _o6486)
    local _o6487, _o6488 = pcall(Services.HttpService.JSONDecode, Services.HttpService, _o6485:GetInventory())
    return _o6487 and type(_o6488) == "table" and tonumber(_o6488[_o6486]) or 0
  end
  function _o5325.HasRod(_o6489)
    return _o6489:IsRodInBackpack() or _o6489:HasItem(_o6489.PeliFishing.Rod)
  end
  function _o5325.IsRodInBackpack(_o6490)
    local _o6491 = Utility:GetCharacterTimeout()
    local _o6492 = _o6491 and _o6491:FindFirstChildOfClass("Tool")
    return _o6492 and _o6492.Name:match("Rod") ~= nil or _o6490:GetRodFromBackpack() ~= nil
  end
  function _o5325.EquipInventoryItem(_o6493, _o6494)
    return _o6493.Events.Tools:InvokeServer("equip", _o6494)
  end
  function _o5325.GetOwnedFish(_o6495)
    local _o6496, _o6497 = pcall(Services.HttpService.JSONDecode, Services.HttpService, _o6495:GetInventory())
    local _o6498 = {}
    if not _o6496 or type(_o6497) ~= "table" then
      return _o6498
    end
    for _o6499, _o6500 in ipairs(_o6495:GetFishTable("All")) do
      if (tonumber(_o6497[_o6500]) or 0) > 0 then
        table.insert(_o6498, _o6500)
      end
    end
    return _o6498
  end
  _o5325.TrueBaal = {Name = "True Demon Ba'al", InvitePrefix = "^TrueBaalTeleportInvite_", HellHeight = 5000, Warning = "skillIndicator", ArenaFloor = 8118, TargetedDistance = 160, RoarSpeed = 90, EscapeAngles = {0, 45, -45, 90, -90, 135, -135}, EscapeClearance = 120, DangerMoves = {BaalRoar = 0, BaalFlameBreath = 2.3999999999999999}, SkillGap = 0.40000000000000002, SkillTimeout = 3, SkillHold = 0.59999999999999998, UltimateHold = 1.2, RetreatDistance = 300, PortalOffset = 8, PortalReach = 15, RecoveredHealth = 65, RoarPadding = 0.5, TeleportGap = 120, StuckGap = 20, SteerSpeed = 60, SwingReach = 190, Angles = {0, 30, -30, 60, -60, 90, -90, 120, -120, 150, -150, 180}}
  function _o5325.GetTrueBaal(_o6501)
    return Services.Workspace.NPCs:FindFirstChild(_o6501.TrueBaal.Name)
  end
  _o5325.RangedSkills = {["Bomb-Bomb"] = {{"Explosive Swipe", "R"}}, ["Magu-Magu"] = {{"Magma Fist", "Z"}, {"Magma Hound", "X"}, {"Magma Rain", "C"}}, ["Mera-Mera"] = {{"Hiken", "Z"}, {"Firefly"}, {"Dai Enkai: Entei", "C"}}, ["Hie-Hie"] = {{"Ice Partisan", "E"}, {"Pheasant Beak", "R"}}, ["Goro-Goro"] = {{"Lightning Wrath", "Z"}, {"Lightning Dragon", "X"}, {"Thunder Greeting", "C"}}, ["Paw-Paw"] = {{"Paw Cannon", "E"}, {"Paw Bomb", "Z"}, {"Paw Barrage", "X"}, {"Ursus Shock", "C"}}, ["Gura-Gura"] = {{"Sea Quake", "C"}}, ["Zushi-Zushi"] = {{"Meteor Strike", "X"}, {"Meteor Fury", "C"}}, ["Pika-Pika"] = {{"Light Kick", "R"}, {"Light Ray", "Z"}, {"Jewels of Light", "C"}}, ["PikaV2-PikaV2"] = {{"Radiant Kick", "R"}, {"Radiant Ray", "Z"}}, ["Suke-Suke"] = {{"Invisible Rock Throw", "Z"}}, ["Mero-Mero"] = {{"Love Pistol", "E"}, {"Love Wave", "Z"}, {"Love Burst", "X"}}, ["Yami-Yami"] = {{"Cruel Burst", "R"}, {"Black Star", "C"}}, ["Yuki-Yuki"] = {{"Snow Gust", "E"}}, ["Horo-Horo"] = {{"Negative Hollow", "E"}, {"Kamikaze Hollow", "C"}}, ["Bari-Bari"] = {{"Barrier Spikes", "C"}}, ["Kage-Kage"] = {{"Shadows Grasp"}, {"Shadow Trap"}}, ["Ope-Ope"] = {{"Tact", "Z"}, {"Thorn", "R"}}, ["Suna-Suna"] = {{"Desert Storm", "Z"}, {"Desert Spada", "X"}, {"Desert Railgun", "C"}}, ["Mochi-Mochi"] = {{"Mochi Barrage", "E"}, {"Power Mochi", "R"}, {"Chestnut Mochi", "Z"}, {"Burning Mochi Punch", "X"}}, ["MochiV2-MochiV2"] = {{"Burning Power Mochi", "R"}, {"Burning Mochi Rocket", "X"}}, ["Venom-Venom"] = {{"Venom Spit", "E"}, {"Venom Hydra", "R"}}, ["Tori-Tori"] = {{"Phoenix Burst", "X"}}, ["Ito-Ito"] = {{"String Bullet", "E"}, {"Birdcage"}}, ["Smoke-Smoke"] = {{"White Barrage", "E"}}, ["Soul-Soul"] = {{"Thunder Drop", "R"}, {"Prominence Ray", "Z"}, {"Zigzag Bolt", "Z"}, {"Bon-Bon Bomb", "X"}, {"Sunfall Cataclysm", "X"}, {"Divine Thunderfall", "X"}, {"Bon-Bon Fireball"}}, ["Leopard-Leopard"] = {{"Shigan: Fire Bullet", "R"}, {"Rankyaku: Rebound", "R"}}, ["Dragon-Dragon"] = {{"Hellfire Ray", "C"}, {"Hellfire Blast Breath"}}, ["Kira-Kira"] = {{"Rock Toss", "Z"}}}
  function _o5325.GetDevilFruitTool(_o6502)
    for _o6503, _o6504 in ipairs({Utility:GetCharacter(), Utility:GetUserBackpack()}) do
      for _o6505, _o6506 in ipairs(_o6504 and _o6504:GetChildren() or {}) do
        if _o6506:IsA("Tool") and _o6506:GetAttribute("devilFruit") then
          return _o6506
        end
      end
    end
  end
  function _o5325.GetSkillBase(_o6507)
    local _o6508, _o6509 = pcall(require, Services.ReplicatedStorage.SkillCallbacks.MobileBase)
    return _o6508 and type(_o6509) == "table" and _o6509 or nil
  end
  function _o5325.GetReadyRangedSkills(_o6510, _o6511, _o6512)
    local _o6513 = _o6510:GetDevilFruitTool()
    local _o6514, _o6515, _o6516 = _o6513 and _o6510.RangedSkills[_o6513.Name], pcall(require, Services.ReplicatedStorage.Modules.Skills)
    local _o6517 = {}
    if not _o6514 or not _o6515 then
      return _o6517
    end
    local _o6518 = _o6512[_o6513.Name]
    for _o6519, _o6520 in ipairs(_o6514) do
      local _o6521 = _o6520[1]
      local _o6522, _o6523 = _o6518 and _o6518[_o6521] or _o6520[2], _o6516.GetM(_o6521)
      if _o6522 and _o6523 and (not _o6518 or _o6518[_o6521]) and os.clock() - (_o6511[_o6521] or 0) > (_o6523.cd or 0) + 0.5 then
        table.insert(_o6517, {Name = _o6521, Key = string.upper(_o6522), Hold = _o6523.ULT and _o6510.TrueBaal.UltimateHold or _o6510.TrueBaal.SkillHold})
      end
    end
    return _o6517
  end
  function _o5325.ReadSkillKeys(_o6524, _o6525)
    local _o6526 = {}
    for _o6527, _o6528 in ipairs(type(_o6525) == "table" and _o6525 or {}) do
      if type(_o6528) == "table" and type(_o6528[1]) == "string" and type(_o6528[2]) == "string" and #_o6528[2] == 1 then
        _o6526[_o6528[1]] = _o6528[2]
      end
    end
    return _o6526
  end
  function _o5325.GetBaalMoveModule(_o6529, _o6530)
    local _o6531 = Services.ReplicatedStorage.Effects.TrueBaal:FindFirstChild(_o6530)
    local _o6532, _o6533 = pcall(require, _o6531)
    return _o6532 and type(_o6533) == "table" and _o6533 or nil
  end
  function _o5325.GetBaalFloor(_o6534, _o6535, _o6536)
    return math.max(_o6534:GetFloorHeight(_o6535.Position, {Services.Workspace.NPCs, Services.Workspace.Effects, Services.Workspace.PlayerCharacters, _o6536}), _o6534.TrueBaal.ArenaFloor)
  end
  function _o5325.HasBaalInvite(_o6537)
    for _o6538, _o6539 in ipairs(Services.ReplicatedStorage.Events:GetChildren()) do
      if _o6537:IsBaalInvite(_o6539) then
        return true
      end
    end
    return false
  end
  function _o5325.IsBaalInvite(_o6540, _o6541)
    return _o6541:IsA("RemoteEvent") and string.find(_o6541.Name, _o6540.TrueBaal.InvitePrefix) ~= nil
  end
  function _o5325.IsInHell(_o6542, _o6543)
    return _o6543.Y > _o6542.TrueBaal.HellHeight
  end
  function _o5325.GetHellPortal(_o6544)
    local _o6545 = Services.Workspace:FindFirstChild("AreaTeleporters")
    local _o6546 = _o6545 and _o6545:FindFirstChild("Haloween", true)
    return _o6546 and _o6546:FindFirstChild("Trans")
  end
  function _o5325.IsHellPortalOpen(_o6547)
    local _o6548 = _o6547:GetHellPortal()
    if not _o6548 then
      return false
    end
    for _o6549, _o6550 in ipairs(_o6548:GetDescendants()) do
      if _o6550:IsA("ParticleEmitter") and _o6550.Enabled or _o6550:IsA("Sound") and _o6550.Volume > 0 then
        return true
      end
    end
    return false
  end
  function _o5325.GetBaalWarnings(_o6551)
    local _o6552 = {}
    for _o6553, _o6554 in ipairs(Services.Workspace.Effects:GetChildren()) do
      local _o6555 = _o6554.Name == _o6551.TrueBaal.Warning and _o6554:FindFirstChildOfClass("SpecialMesh")
      if _o6555 then
        table.insert(_o6552, {Position = _o6554.Position, Radius = math.max(_o6555.Scale.X, _o6555.Scale.Z) / 2})
      end
    end
    return _o6552
  end
  function _o5325.IsInsideWarning(_o6556, _o6557, _o6558, _o6559)
    for _o6560, _o6561 in ipairs(_o6558) do
      if ((_o6557 - _o6561.Position) * Vector3.new(1, 0, 1)).Magnitude < _o6561.Radius + _o6559 then
        return true
      end
    end
    return false
  end
  function _o5325.GetBaalStandPosition(_o6562, _o6563, _o6564, _o6565, _o6566, _o6567, _o6568, _o6569)
    local _o6570 = (_o6569 - _o6563.Position) * Vector3.new(1, 0, 1)
    if _o6570.Magnitude < 0.10000000000000001 then
      _o6570 = -_o6563.CFrame.LookVector * Vector3.new(1, 0, 1)
    end
    if _o6570.Magnitude < 0.10000000000000001 then
      _o6570 = Vector3.new(0, 0, 1)
    end
    local _o6571, _o6572 = Vector3.new(_o6563.Position.X, _o6564 + _o6566, _o6563.Position.Z), RaycastParams.new()
    _o6572.FilterType = Enum.RaycastFilterType.Exclude
    _o6572.FilterDescendantsInstances = {Services.Workspace.NPCs, Services.Workspace.Effects, Services.Workspace.PlayerCharacters}
    for _o6573, _o6574 in ipairs(_o6562.TrueBaal.Angles) do
      local _o6575 = _o6571 + CFrame.Angles(0, math.rad(_o6574), 0) * _o6570.Unit * _o6565
      if not _o6562:IsInsideWarning(_o6575, _o6567, _o6568) and not Services.Workspace:Raycast(_o6575, _o6563.Position + Vector3.new(0, _o6563.Size.Y / 2, 0) - _o6575, _o6572) then
        return _o6575
      end
    end
    return _o6571 + _o6570.Unit * (_o6565 * 1.5)
  end
  function _o5325.GetBaalEscapeDirection(_o6576, _o6577, _o6578)
    local _o6579, _o6580 = (_o6577 - _o6578) * Vector3.new(1, 0, 1), RaycastParams.new()
    _o6580.FilterType = Enum.RaycastFilterType.Exclude
    _o6580.FilterDescendantsInstances = {Services.Workspace.NPCs, Services.Workspace.Effects, Services.Workspace.PlayerCharacters}
    if _o6579.Magnitude < 0.10000000000000001 then
      _o6579 = Vector3.new(0, 0, 1)
    end
    for _o6581, _o6582 in ipairs(_o6576.TrueBaal.EscapeAngles) do
      local _o6583 = CFrame.Angles(0, math.rad(_o6582), 0) * _o6579.Unit
      if not Services.Workspace:Raycast(_o6577, _o6583 * _o6576.TrueBaal.EscapeClearance, _o6580) then
        return _o6583
      end
    end
  end
  function _o5325.GetEscapePosition(_o6584, _o6585, _o6586, _o6587)
    for _o6588, _o6589 in ipairs(_o6586) do
      local _o6590 = (_o6585 - _o6589.Position) * Vector3.new(1, 0, 1)
      if _o6590.Magnitude < _o6589.Radius + _o6587 then
        local _o6591 = _o6590.Magnitude > 0.10000000000000001 and _o6590.Unit or Vector3.new(1, 0, 0)
        return Vector3.new(_o6589.Position.X, _o6585.Y, _o6589.Position.Z) + _o6591 * (_o6589.Radius + _o6587 + 5)
      end
    end
  end
  _o5325.HalloweenCandy = {Island = "Spooksville", Currency = "Halloween26Candy", DoorOffset = 4, ContactRange = 25, AggroRange = 60, SoulOrb = "Soul", WitchPot = Vector3.new(-7466, 39.100000000000001, -592.60000000000002), BossHealth = 400, BossRadius = 70, BossClearance = 100, IslandRadius = 1500, IgnoreFor = 30, RecoverLimit = 60, RecoveredHealth = 90, Bags = {"Pumpkin Bag", "Pumpkin Basket", "Candy Corn Basket"}, TungTungClub = "Tung Tung Thunder Club", Redeemables = {"SP Reset Essence", "Race Reroll x5", "Dark Root", "Lantern", "Spirit Color Essence", "Ghost Face Costume", "Joker Costume", "Plague Doctor Costume", "Mummy Wrappings", "Trading Sign", "Legendary Fruit Chest Blueprint", "Devil Fruit Journal", "Wizard Costume", "Frankenstein Costume", "Shark Costume", "13th Costume", "Scarecrow Costume", "Beetlejuice Costume", "Spare Fruit Bag", "Rare Fruit Chest", "Blood Scythe", "Tung Sahur Costume"}, Prices = {["Pumpkin Bag"] = {price = 5000, priceType = "Peli"}, ["Pumpkin Basket"] = {price = 100, priceType = "Candy"}, ["Candy Corn Basket"] = {price = 250, priceType = "Candy"}, ["SP Reset Essence"] = {price = 10, priceType = "Candy"}, ["Race Reroll x5"] = {price = 25, priceType = "Candy"}, ["Dark Root"] = {price = 25, priceType = "Candy"}, ["Lantern"] = {price = 50, priceType = "Candy"}, ["Spirit Color Essence"] = {price = 50, priceType = "Candy"}, ["Ghost Face Costume"] = {price = 100, priceType = "Candy"}, ["Joker Costume"] = {price = 100, priceType = "Candy"}, ["Plague Doctor Costume"] = {price = 100, priceType = "Candy"}, ["Mummy Wrappings"] = {price = 100, priceType = "Candy"}, ["Trading Sign"] = {price = 100, priceType = "Candy"}, ["Legendary Fruit Chest Blueprint"] = {price = 100, priceType = "Candy"}, ["Devil Fruit Journal"] = {price = 125, priceType = "Candy"}, ["Wizard Costume"] = {price = 175, priceType = "Candy"}, ["Frankenstein Costume"] = {price = 175, priceType = "Candy"}, ["Shark Costume"] = {price = 175, priceType = "Candy"}, ["13th Costume"] = {price = 175, priceType = "Candy"}, ["Scarecrow Costume"] = {price = 175, priceType = "Candy"}, ["Beetlejuice Costume"] = {price = 175, priceType = "Candy"}, ["Spare Fruit Bag"] = {price = 250, priceType = "Candy"}, ["Rare Fruit Chest"] = {price = 250, priceType = "Candy"}, ["Blood Scythe"] = {price = 500, priceType = "Candy"}, ["Tung Sahur Costume"] = {price = 500, priceType = "Candy"}}}
  function _o5325.GetNearestSoulOrb(_o6592, _o6593)
    local _o6594 = Utility:GetHumanoidRootPart()
    if not _o6594 then
      return nil
    end
    local _o6595, _o6596 = math.huge
    for _o6597, _o6598 in ipairs(Services.Workspace.Effects:GetChildren()) do
      local _o6599 = _o6598.Name == _o6592.HalloweenCandy.SoulOrb and _o6598:FindFirstChild("Handle")
      local _o6600 = _o6599 and _o6599:FindFirstChildOfClass("ProximityPrompt")
      local _o6601 = _o6600 and _o6600.Enabled and (_o6599.Position - _o6594.Position).Magnitude
      if _o6601 and _o6601 < _o6595 and not (_o6593 and _o6593[_o6600]) then
        _o6596, _o6595 = _o6600, _o6601
      end
    end
    return _o6596
  end
  function _o5325.GetCandyBag(_o6602, _o6603)
    local _o6604, _o6605 = 0
    for _o6606, _o6607 in ipairs({Utility:GetCharacter(), Utility:GetUserBackpack()}) do
      for _o6608, _o6609 in ipairs(_o6607 and _o6607:GetChildren() or {}) do
        local _o6610 = _o6609:IsA("Tool") and _o6602.ToolInformation[_o6609.Name]
        if _o6610 and _o6610.MaxCandy then
          if _o6609.Name == _o6603 then
            return _o6609, _o6610.MaxCandy
          end
          if _o6610.MaxCandy > _o6604 then
            _o6605, _o6604 = _o6609, _o6610.MaxCandy
          end
        end
      end
    end
    return _o6605, _o6605 and _o6604
  end
  function _o5325.GetOwnedItemCount(_o6611, _o6612)
    local _o6613, _o6614 = pcall(function()
      return Services.HttpService:JSONDecode(_o6611:GetInventory())
    end)
    local _o6615 = _o6613 and type(_o6614) == "table" and tonumber(_o6614[_o6612]) or 0
    for _o6616, _o6617 in ipairs({Utility:GetCharacter(), Utility:GetUserBackpack()}) do
      if _o6617 and _o6617:FindFirstChild(_o6612) then
        _o6615 = math.max(_o6615, 1)
      end
    end
    return _o6615
  end
  function _o5325.GetEquippedItems(_o6618)
    local _o6619 = _o5326(_o6618:ReturnUserData(), "Inventory", "Equiped")
    local _o6620, _o6621 = pcall(function()
      return Services.HttpService:JSONDecode(_o6619.Value)
    end)
    return _o6620 and type(_o6621) == "table" and _o6621 or {}
  end
  function _o5325.EquipItem(_o6622, _o6623)
    local _o6624, _o6625 = pcall(function()
      return Services.ReplicatedStorage.Events.Tools:InvokeServer("equip", _o6623)
    end)
    return _o6624 and _o6625 ~= false
  end
  function _o5325.GetWantedCandyBag(_o6626, _o6627)
    local _o6628
    for _o6629, _o6630 in ipairs(_o6626.HalloweenCandy.Bags) do
      if _o6626:GetOwnedItemCount(_o6630) > 0 then
        if _o6630 == _o6627 then
          return _o6630
        end
        _o6628 = _o6630
      end
    end
    return _o6628
  end
  function _o5325.GetCandyBagTier(_o6631)
    local _o6632 = 0
    for _o6633, _o6634 in ipairs(_o6631.HalloweenCandy.Bags) do
      if _o6631:GetOwnedItemCount(_o6634) > 0 then
        _o6632 = _o6633
      end
    end
    return _o6632
  end
  function _o5325.GetHalloweenShopPrices(_o6635)
    local _o6636 = Utility:GetPlayer().PlayerGui:FindFirstChild("HalloweenShop")
    local _o6637 = _o6636 and _o6636:GetAttribute("Prices")
    if _o6637 then
      local _o6638, _o6639 = pcall(Services.HttpService.JSONDecode, Services.HttpService, _o6637)
      if _o6638 and type(_o6639) == "table" then
        return _o6639
      end
    end
    return _o6635.HalloweenCandy.Prices
  end
  function _o5325.GetPeli(_o6640)
    local _o6641 = _o5326(_o6640:ReturnUserData(), "Stats", "Peli")
    return _o6641 and _o6641.Value or 0
  end
  function _o5325.GetNextCandyBag(_o6642, _o6643)
    local _o6644 = pcall(function()
      return next(Services.HttpService:JSONDecode(_o6642:GetInventory())) ~= nil or error()
    end)
    if not _o6644 then
      return nil
    end
    local _o6645, _o6646 = table.find(_o6642.HalloweenCandy.Bags, _o6643) or #_o6642.HalloweenCandy.Bags, _o6642:GetCandyBagTier() + 1
    if _o6646 > _o6645 then
      return nil
    end
    local _o6647 = _o6642.HalloweenCandy.Bags[_o6646]
    if _o6642:GetOwnedItemCount(_o6647) > 0 then
      return nil
    end
    local _o6648 = _o6642:GetHalloweenShopPrices()[_o6647] or _o6642.HalloweenCandy.Prices[_o6647]
    local _o6649 = _o6648.priceType == "Peli" and _o6642:GetPeli() or _o6642:GetHalloweenCandy()
    return _o6649 >= _o6648.price and _o6647 or nil, _o6648.price
  end
  function _o5325.IsHalloweenItemCapped(_o6650, _o6651)
    local _o6652 = Utility:GetPlayer().PlayerGui:FindFirstChild("HalloweenShop")
    local _o6653 = _o6652 and _o5326(_o6652, "Main", "List", "Redeemables", _o6651, "Main", "Owned")
    if _o6653 and _o6653.Visible then
      return true
    end
    local _o6654 = _o6650.ToolInformation[_o6651]
    return _o6654 and _o6654.Max and _o6650:GetOwnedItemCount(_o6651) >= _o6654.Max or false
  end
  function _o5325.GetCandyShoppingList(_o6655, _o6656, _o6657, _o6658)
    local _o6659, _o6660 = _o6655:GetHalloweenShopPrices(), {}
    for _o6661, _o6662 in ipairs(_o6655.HalloweenCandy.Redeemables) do
      local _o6663 = _o6659[_o6662]
      if _o6656[_o6662] and _o6663 and _o6663.priceType == "Candy" and os.clock() >= (_o6658[_o6662] or 0) and not _o6655:IsHalloweenItemCapped(_o6662) then
        table.insert(_o6660, {Name = _o6662, Price = _o6663.price})
      end
    end
    if _o6657 == "Cheapest First" then
      table.sort(_o6660, function(_o6664, _o6665)
        return _o6664.Price < _o6665.Price
      end)
    elseif _o6657 == "Priciest First" then
      table.sort(_o6660, function(_o6666, _o6667)
        return _o6666.Price > _o6667.Price
      end)
    end
    return _o6660
  end
  function _o5325.GetBossRefuge(_o6668)
    local _o6669, _o6670 = 0
    for _o6671, _o6672 in ipairs(_o6668:GetKnockDoors()) do
      local _o6673 = _o6668:GetDoorStandPosition(_o6672)
      local _o6674 = _o6668:GetBossDistance(_o6673, false)
      if _o6674 > _o6669 then
        _o6670, _o6669 = _o6673, _o6674
      end
    end
    return _o6670
  end
  function _o5325.IsPromptAsking(_o6675, _o6676, _o6677)
    local _o6678 = _o6676 and _o6676:IsA("ScreenGui") and _o6676:FindFirstChild("Main")
    local _o6679 = _o6678 and _o6678:FindFirstChild("TextLabel")
    if not _o6679 or not _o6676:FindFirstChild("RemoteEvent") then
      return false
    end
    local _o6680 = string.lower(string.gsub(_o6679.Text, "<[^>]->", ""))
    return string.find(_o6680, string.lower(_o6677), 1, true) ~= nil
  end
  function _o5325.AnswerPrompt(_o6681, _o6682, _o6683)
    local _o6684 = _o6682 and _o6682:FindFirstChild("RemoteEvent")
    if not _o6684 then
      return false
    end
    _o6684:FireServer(_o6683)
    _o6682:Destroy()
    return true
  end
  function _o5325.BuyHalloweenItem(_o6685, _o6686)
    local _o6687, _o6688 = pcall(function()
      return Services.ReplicatedStorage:WaitForChild("HalloweenShopRemote", 5):InvokeServer(_o6686)
    end)
    return _o6687 and _o6688 == true
  end
  _o5325.MerchantItems = {"All Seeing Shamrock", "Angel of Time Costume", "Ape Prince's Costume", "Ape Warrior's Costume", "Bari", "Biscuit", "Bisento", "Black Bull Costume", "Blood Sorcerer Costume", "Blossom Skirt", "Bomb", "Bomi's Log Pose", "Bulma's Costume", "Bunny Costume", "Cabin Boy Attire", "Candy Cane Outfit", "Chill Hoodie", "Coffin Boat", "Commodore's Garb", "Crab Cutlass", "Crimson Nightcoat", "Dark Root", "Demon Corps Costume", "Desert Merchant Outfit", "Eggsplorer Jacket", "Eggventurer's Attire", "Fallen Ape Warrior's Costume", "Festive Merry Dress", "Festive Snow Dress", "Frost Scout Outfit", "Frostspire Dress", "Frostspire Marshal Outfit", "Frostspire Noble Outfit", "Frosty Festive Dress", "Frozen Star's Kimono", "Future Swordsman's Costume", "Gingerbread Costume", "God of Destruction's Costume", "Golden Hook", "Golden Staff", "Gomu", "Goro", "Goru", "Gravity Blade", "Green Monster Outfit", "Grimmjow Outfit", "Gura", "Happy Elf Outfit", "Heal", "Hero's Costume", "Hie", "Holly Jolly Coat", "Holly Jolly Female Outfit", "Holly Jolly Male Outfit", "Honored Sorcerer Costume", "Horo", "Hoverboard", "Hunter's Journal", "Ichigo Robes", "Ichigo War Outfit", "Itadori Costume", "Ito", "Jitte", "Kage", "Karoo Mount", "Kenpachi Outfit", "Kessui", "Kilo", "King Of Curses Costume", "Kira", "Kisuke Outfit", "Knight's Gauntlet", "Krakatoa Curse Costume", "Legendary Fish Bait", "Legendary Fruit Chest", "Leprechaun Outfit", "Leprechaun Tophat", "Lifa's Outfit", "Magu", "Martial Guardian's Costume", "Mera", "Merchants Banana Rod", "Mero", "Merry Dress", "Mythical Fruit Chest", "Ninja Costume", "Nutcracker's Outfit", "Panda Costume", "Paw", "Pika", "Pirate's Eyepatch", "Platinum Coat", "Powderpunk Outfit", "Prodigy Sorcerer Costume", "Quartermaster Garb", "Race Reroll", "Raiui", "Rare Fish Bait", "Rare Fruit Chest", "Raylo's Outfit", "Recon Scout Uniform", "Red Cloud Costume", "Reindeer Costume", "SP Reset Essence", "Sabo's Costume", "Santa's Outfit Dripped", "Scout Trainee Uniform", "Sea-Breeze Haori", "Sea-Breeze Skirt", "Shadowrunner Mask", "Shadowrunner's Outfit", "Shamrock Roots", "Smoke", "Snow Detective Outfit", "Snowfall Santa Outfit", "Sorcerer Hunter Costume", "Soul Captain Outfit", "Soul Trainer Outfit", "Soul Trainer Robes", "Spare Fruit Bag", "Special Tailor Token", "Spin", "Spirit Color Essence", "Spring", "Starry Bunny Pajamas", "Street Enforcer Outfit", "Striker", "Suke", "Suna", "Tari's Karoo Coat", "Ten Tails Jinchuriki Costume", "Thrilled Ship", "Thunder Haori", "Traveling Merchant Snail Phone", "Tropical Parrot", "Twin-Soul Ape's Outfit", "Ulquiorra Outfit", "Wastelander Goggles", "Xmas Outfit", "Yami", "Yomi", "Yuki", "Zushi"}
  function _o5325.GetMerchantPosition(_o6689)
    local _o6690 = Services.ReplicatedStorage:FindFirstChild("CompassGuider")
    local _o6691 = _o6690 and _o6690:FindFirstChild("Traveling Merchant")
    if not _o6691 or _o6691.Value.Magnitude < 1 then
      return
    end
    return _o6691.Value
  end
  function _o5325.OpenMerchantShop(_o6692)
    local _o6693 = Utility:GetPlayer():FindFirstChildOfClass("PlayerGui")
    local _o6694 = _o6693:FindFirstChild("MerchentShop")
    if _o6694 then
      return _o6694, false
    end
    local _o6695, _o6696 = pcall(function()
      return Services.ReplicatedStorage.Events.TravelingMerchentRemote:InvokeServer("OpenShop")
    end)
    if not _o6695 or _o6696 ~= true then
      return
    end
    return _o6693:WaitForChild("MerchentShop", 5), true
  end
  function _o5325.GetMerchantPhone(_o6697)
    local _o6698 = "Traveling Merchant Snail Phone"
    for _o6699, _o6700 in ipairs({Utility:GetCharacter(), Utility:GetUserBackpack()}) do
      if _o6700 and _o6700:FindFirstChild(_o6698) then
        return _o6700[_o6698]
      end
    end
    if _o6697:GetOwnedItemCount(_o6698) <= 0 or not _o6697:EquipItem(_o6698) then
      return
    end
    local _o6701 = Utility:GetUserBackpack()
    return _o6701 and _o6701:WaitForChild(_o6698, 5)
  end
  function _o5325.OpenMerchantPhone(_o6702, _o6703)
    local _o6704, _o6705 = Utility:GetHumanoid(), Utility:GetPlayer():FindFirstChildOfClass("PlayerGui")
    if not _o6704 then
      return
    end
    if _o6703.Parent ~= Utility:GetCharacter() then
      _o6704:EquipTool(_o6703)
      task.wait(0.29999999999999999)
    end
    _o6703:Activate()
    local _o6706 = _o6705:WaitForChild("MerchentShop", 5)
    if _o6706 and _o6706:GetAttribute("AlertsOnly") == true then
      _o6702:CloseMerchantShop(_o6706)
      return
    end
    return _o6706
  end
  function _o5325.GetMerchantStock(_o6707, _o6708)
    local _o6709, _o6710 = pcall(Services.HttpService.JSONDecode, Services.HttpService, _o6708:GetAttribute("Prices"))
    return _o6709 and _o6710 or {}
  end
  function _o5325.BuyMerchantItem(_o6711, _o6712, _o6713)
    local _o6714, _o6715, _o6716, _o6717 = pcall(function()
      return Services.ReplicatedStorage.Events.TravelingMerchentRemote:InvokeServer(_o6713, _o6712:GetAttribute("Seed"), _o6712:GetAttribute("SessionKey"))
    end)
    return _o6714 and _o6715 == true, _o6716, type(_o6717) == "string" and _o6717 or nil
  end
  function _o5325.CloseMerchantShop(_o6718, _o6719)
    pcall(function()
      Services.ReplicatedStorage.Events.TravelingMerchentRemote:InvokeServer("Close", _o6719:GetAttribute("Seed"), _o6719:GetAttribute("SessionKey"))
    end)
    _o6719:Destroy()
  end
  function _o5325.GetHealthPercent(_o6720)
    local _o6721 = Utility:GetHumanoid()
    if not _o6721 or _o6721.MaxHealth <= 0 then
      return 100
    end
    return _o6721.Health / _o6721.MaxHealth * 100
  end
  function _o5325.IsHalloweenBoss(_o6722, _o6723)
    local _o6724 = _o6723 and _o6723:FindFirstChildOfClass("Humanoid")
    return _o6724 ~= nil and _o6724.MaxHealth >= _o6722.HalloweenCandy.BossHealth
  end
  function _o5325.IsEnemyHunting(_o6725, _o6726)
    local _o6727 = _o6726 and _o6726:FindFirstChild("Info")
    local _o6728 = _o6727 and _o6727:FindFirstChild("Target")
    return _o6728 ~= nil and _o6728.Value ~= nil
  end
  function _o5325.GetHalloweenBosses(_o6729, _o6730)
    local _o6731 = {}
    for _o6732, _o6733 in ipairs(_o6729:ReturnAllEnemies()) do
      if _o6729:IsHalloweenBoss(_o6733) and (not _o6730 or _o6729:IsEnemyHunting(_o6733)) then
        table.insert(_o6731, _o6733)
      end
    end
    return _o6731
  end
  function _o5325.GetBossDistance(_o6734, _o6735, _o6736)
    local _o6737 = math.huge
    for _o6738, _o6739 in ipairs(_o6734:GetHalloweenBosses(_o6736)) do
      local _o6740 = _o6739:FindFirstChild("HumanoidRootPart")
      local _o6741 = _o6740 and _o6740.Position - _o6735
      if _o6741 then
        _o6737 = math.min(_o6737, Vector3.new(_o6741.X, 0, _o6741.Z).Magnitude)
      end
    end
    return _o6737
  end
  function _o5325.GetNearestHalloweenBoss(_o6742)
    local _o6743, _o6744, _o6745 = Utility:GetHumanoidRootPart(), math.huge
    for _o6746, _o6747 in ipairs(_o6743 and _o6742:GetHalloweenBosses(false) or {}) do
      local _o6748 = _o6747:FindFirstChild("HumanoidRootPart")
      local _o6749 = _o6748 and (_o6748.Position - _o6743.Position).Magnitude
      if _o6749 and _o6749 < _o6744 and (_o6748.Position - _o6742.HalloweenCandy.WitchPot).Magnitude <= _o6742.HalloweenCandy.IslandRadius then
        _o6745, _o6744 = _o6747, _o6749
      end
    end
    return _o6745
  end
  function _o5325.GetHalloweenCandy(_o6750)
    local _o6751 = _o5326(_o6750:ReturnUserData(), "Inventory", _o6750.HalloweenCandy.Currency)
    return _o6751 and _o6751.Value or 0
  end
  function _o5325.GetKnockDoors(_o6752)
    local _o6753, _o6754 = _o5326(Services.Workspace, "Islands", _o6752.HalloweenCandy.Island), {}
    for _o6755, _o6756 in ipairs(_o6753 and _o6753:GetDescendants() or {}) do
      if _o6756:IsA("ProximityPrompt") and _o6756.ActionText == "Knock" and _o6756.Parent:IsA("BasePart") then
        table.insert(_o6754, _o6756)
      end
    end
    return _o6754
  end
  function _o5325.GetDoorStandPosition(_o6757, _o6758)
    return _o6758.Parent.Position + _o6758.Parent.CFrame.LookVector * _o6757.HalloweenCandy.DoorOffset
  end
  function _o5325.GetHalloweenAttacker(_o6759, _o6760, _o6761)
    local _o6762 = Utility:GetHumanoidRootPart()
    if not _o6762 then
      return nil
    end
    local _o6763, _o6764 = math.huge
    for _o6765, _o6766 in ipairs(_o6759:ReturnAllEnemies()) do
      local _o6767 = false
      repeat
        local _o6768 = _o6766:FindFirstChild("HumanoidRootPart")
        local _o6769, _o6770 = _o6768 and (_o6768.Position - _o6762.Position).Magnitude, _o6759:IsEnemyTargetingUs(_o6766)
        if _o6760 == false and _o6759:IsHalloweenBoss(_o6766) then
          _o6767 = true
          break
        end
        if _o6761 and _o6761[_o6766] and os.clock() < _o6761[_o6766] and not _o6770 then
          _o6767 = true
          break
        end
        if _o6769 and _o6769 < _o6763 and (_o6770 and _o6769 <= _o6759.HalloweenCandy.AggroRange or _o6769 <= _o6759.HalloweenCandy.ContactRange) then
          _o6764, _o6763 = _o6766, _o6769
        end
        _o6767 = true
      until true
      if not _o6767 then
        break
      end
    end
    return _o6764
  end
  return _o5325
end
_o4021["Games/Grand Piece Online/Loader.lua"] = function(...)
  return function(_o6771)
    local _o6772 = {MainTabGroup = _o6771:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o6771:TabGroup({Name = "Player"}), ThirdTabGroup = _o6771:TabGroup({Name = "Universal"}), FourthTabGroup = _o6771:TabGroup({Name = "Utilities"}), FifthTabGroup = _o6771:TabGroup({Name = "Settings"})}
    local _o6773 = {Character = _o6772.MainTabGroup:Tab({Name = "Character", Image = "rbxassetid://10747372167"}), AutoFarm = _o6772.MainTabGroup:Tab({Name = "Auto Farm", Image = "rbxassetid://10747363465"}), GameModes = _o6772.MainTabGroup:Tab({Name = "Game Modes", Image = "rbxassetid://76639611611253"}), Quests = _o6772.MainTabGroup:Tab({Name = "Quests", Image = "rbxassetid://10734943448"}), Player = _o6772.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o6772.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Combat = _o6772.SecondaryTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Visuals = _o6772.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o6772.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o6772.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o6772.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o6772.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o6772.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o6772.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o6772.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o6774 = {["Character Enhancements"] = _o6773.Character:Section({Side = "Left"}), ["Auto Stat"] = _o6773.Character:Section({Side = "Left"}), ["Water Cheats"] = _o6773.Character:Section({Side = "Right"}), ["Haki Enhancements"] = _o6773.Character:Section({Side = "Right"}), ["Devil Fruits"] = _o6773.Character:Section({Side = "Right"}), ["Identity Masking"] = _o6773.Character:Section({Side = "Right"}), ["Automate Levels"] = _o6773.AutoFarm:Section({Side = "Left"}), ["Auto Fishing"] = _o6773.AutoFarm:Section({Side = "Right"}), ["Traveling Merchant"] = _o6773.AutoFarm:Section({Side = "Right"}), ["Webhooks"] = _o6773.AutoFarm:Section({Side = "Right"}), ["Dungeon Farm"] = _o6773.GameModes:Section({Side = "Left"}), ["Halloween Candy"] = _o6773.GameModes:Section({Side = "Left"}), ["Candy Shop"] = _o6773.GameModes:Section({Side = "Right"}), ["Baal Farm"] = _o6773.GameModes:Section({Side = "Right"}), ["Battle Royale"] = _o6773.GameModes:Section({Side = "Right"}), ["Sea One"] = _o6773.Quests:Section({Side = "Left"}), ["Auto Progress"] = _o6773.Quests:Section({Side = "Right"}), ["Sea Two"] = _o6773.Quests:Section({Side = "Right"}), ["Client Movement"] = _o6773.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o6773.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o6773.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Universal Aimbot"] = _o6773.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o6773.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Triggerbot"] = _o6773.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Aim Assist"] = _o6773.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Perception Options"] = _o6773.Visuals:Section({Side = "Right"}), ["Core Visuals"] = _o6773.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Extrasensory Perception"] = _o6773.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Camera Modifications"] = _o6773.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Performance Mode"] = _o6773.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Player Flinging"] = _o6773.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o6773.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o6773.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o6773.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o6773.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o6773.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o6773.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o6773.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o6773.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o6773.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o6773.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o6773.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o6773.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Teleport Strikes"] = _o6773.Teleport:Section({Side = "Left"}), ["Teleports"] = _o6773.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Island Teleports"] = _o6773.Teleport:Section({Side = "Right"}), ["NPC Teleports"] = _o6773.Teleport:Section({Side = "Right"}), ["Waypoints"] = _o6773.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Session"] = _o6773.Server:Section({Side = "Left"}), ["Server Information"] = _o6773.Server:Section({Side = "Left"}), ["Player Information"] = _o6773.Server:Section({Side = "Left"}), ["Staff Watch"] = _o6773.Server:Section({Side = "Right"}), ["Server Logs"] = _o6773.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o6773.Server:Section({Side = "Right"}), ["Developer Mode"] = _o6773.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o6773.Debug:Section({Side = "Right"}), ["Log Reports"] = _o6773.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o6773.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o6773.Settings:Section({Side = "Right"})}
    return {TabGroups = _o6772, AvailableTabs = _o6773, Sections = _o6774}
  end
end
_o4021["Games/Grand Piece Online/Pre.lua"] = function(...)
  if Utility:CancelIfMissing({"hookfunction", "getconnections", "getgc", "newcclosure", "getconstants", "islclosure"}) then
    return false
  end
  getgenv().GPOLibrary = require("Games/Grand Piece Online/Library/GPOLibrary.lua")
  if game.PlaceId == GPOLibrary.MainMenuPlaceId then
    task.spawn(function()
      local _o6775 = Utility:LoadAddon("UniversalAddon")
      if _o6775 then
        Maid.SavedServersPanel = _o6775.CreateSavedServersPanel()
      end
      if _o6775 and _o6775.ResumePrivateRejoin then
        _o6775.ResumePrivateRejoin()
      end
    end)
  else
    task.spawn(function()
      local _o6776 = Services.ReplicatedStorage:WaitForChild("reservedCode", 60)
      if not _o6776 then
        return
      end
      local function _o6777()
        GPOLibrary:SavePrivateServer(GPOLibrary:GetPrivateServerCode(), _o6776:GetAttribute("ownerID"))
      end
      Maid.SavePrivateServerCode = _o6776:GetPropertyChangedSignal("Value"):Connect(_o6777)
      _o6777()
    end)
  end
  if not getgenv().ActorGuardHooked then
    getgenv().ActorGuardHooked = true
    local function _o6778(_o6779)
      local _o6780 = false
      for _o6781, _o6782 in pairs(getconnections(_o6779)) do
        if _o6782.ForeignState then
          if _o6782.Enabled then
            _o6782:Disable()
          end
          _o6780 = true
        end
      end
      return _o6780
    end
    local function _o6783(_o6784)
      local _o6785 = _o6784:WaitForChild("Humanoid", 60)
      if not _o6785 then
        return
      end
      local _o6786, _o6787 = tick(), _o6785:GetPropertyChangedSignal("WalkSpeed")
      while _o6784.Parent and tick() - _o6786 < 120 do
        _o6778(_o6787)
        if _o6778(_o6785.Changed) then
          return
        end
        task.wait()
      end
    end
    Utility:GetPlayer().CharacterAdded:Connect(_o6783)
    if Utility:GetPlayer().Character then
      task.spawn(_o6783, Utility:GetPlayer().Character)
    end
    task.spawn(function()
      local _o6788 = game:GetService("ScriptContext")
      while true do
        _o6778(_o6788.Error)
        task.wait(5)
      end
    end)
  end
  if getgenv().AdonisHooked then
    return
  end
  getgenv().AdonisHooked = true
  pcall(function()
    setfflag("HumanoidParallelRemoveNoPhysics", "False")
    setfflag("HumanoidParallelRemoveNoPhysicsNoSimulate2", "False")
    setsimulationradius(1000000)
  end)
  local _o6789 = {}
  local function _o6790(_o6791, _o6792, _o6793)
    if not _o6791 then
      return false
    end
    local _o6794 = pcall(function()
      rawset(_o6791, _o6792, _o6793)
    end)
    return _o6794
  end
  task.spawn(function()
    local _o6795, _o6796 = {Client = nil, Services = {}, Anti = nil, Core = nil, Remote = nil, Process = nil, Variables = nil, UI = nil, Functions = {Detectors = {}}, Modules = {}}, getgc(true)
    for _o6797, _o6798 in pairs(_o6796) do
      if typeof(_o6798) == "table" then
        pcall(function()
          if rawget(_o6798, "Anti") and rawget(_o6798, "Variables") and rawget(_o6798, "Remote") and rawget(_o6798, "Core") then
            _o6795.Client = _o6798
            for _o6799, _o6800 in ipairs({"Anti", "Variables", "Remote", "Core", "UI", "Process"}) do
              local _o6801 = rawget(_o6798, _o6800)
              if not _o6795[_o6800] and type(_o6801) == "table" then
                _o6795[_o6800] = _o6801
              end
            end
          end
          if type(rawget(_o6798, "StartLoop")) == "function" and type(rawget(_o6798, "StopLoop")) == "function" and rawget(_o6798, "Debounce") then
            table.insert(_o6795.Services, _o6798)
          end
          if type(rawget(_o6798, "Detected")) == "function" and rawget(_o6798, "Detectors") and rawget(_o6798, "Launch") then
            _o6795.Anti = _o6798
          end
          if rawget(_o6798, "Encrypt") and rawget(_o6798, "Decrypt") and type(rawget(_o6798, "Send")) == "function" then
            _o6795.Remote = _o6798
          end
          if rawget(_o6798, "Key") and rawget(_o6798, "RemoteEvent") and type(rawget(_o6798, "LoadCode")) == "function" then
            _o6795.Core = _o6798
          end
          if rawget(_o6798, "RateLimits") and rawget(_o6798, "CharacterAdded") and type(rawget(_o6798, "Remote")) == "function" then
            _o6795.Process = _o6798
          end
        end)
      end
    end
    local _o6802 = getgc(false)
    for _o6803, _o6804 in pairs(_o6802) do
      if type(_o6804) == "function" and islclosure(_o6804) and not _o6789[_o6804] and string.sub(debug.info(_o6804, "s"), 1, 1) == "." then
        pcall(function()
          local _o6805, _o6806 = pcall(debug.getconstants, _o6804)
          if not _o6805 then
            return
          end
          for _o6807, _o6808 in pairs(_o6806) do
            if _o6808 == "Speed exploiting" then
              _o6795.Functions.Speed = _o6804
            elseif _o6808 == "NoClipping" then
              _o6795.Functions.HumanoidState = _o6804
            elseif _o6808 == "Disallowed Services Detected" then
              _o6795.Functions.MainDetection = _o6804
            elseif _o6808 == "kick" or _o6808 == "kill" then
              if not table.find(_o6795.Functions.Detectors, _o6804) then
                table.insert(_o6795.Functions.Detectors, _o6804)
              end
            elseif _o6808 == "Player is Roblox Locked" then
              _o6795.Functions.RLocked = _o6804
            elseif _o6808 == "RemoteEvent Not Found" or _o6808 == "RemoteFunction Not Found" then
              _o6795.Functions.RemoteCheck = _o6804
            elseif _o6808 == "Disconnected from server" then
              _o6795.Functions.Disconnected = _o6804
            elseif _o6808 == "ClientCheck" then
              _o6795.Functions.ClientCheck = _o6804
            elseif _o6808 == "_G API is disabled" then
              _o6795.Functions.APIDisabled = _o6804
            end
          end
        end)
      end
    end
    if not _o6795.Client and not _o6795.Anti then
      return
    end
    local _o6809, _o6810, _o6811, _o6812, _o6813, _o6814 = _o6795.Anti, _o6795.Remote, _o6795.Client, _o6795.Core, _o6795.Process, _o6795.Functions
    if _o6809 then
      pcall(function()
        if rawget(_o6809, "Detected") then
          _o6790(_o6809, "Detected", newcclosure(function()
            return
          end))
        end
        if rawget(_o6809, "Launch") then
          _o6790(_o6809, "Launch", newcclosure(function()
            return
          end))
        end
        if rawget(_o6809, "RLocked") then
          _o6790(_o6809, "RLocked", newcclosure(function()
            return false
          end))
        end
        if rawget(_o6809, "Detectors") then
          local _o6815 = rawget(_o6809, "Detectors")
          if typeof(_o6815) == "table" then
            for _o6816, _o6817 in pairs(_o6815) do
              _o6790(_o6815, _o6816, newcclosure(function()
                return
              end))
            end
          end
        end
        if rawget(_o6809, "AddDetector") then
          _o6790(_o6809, "AddDetector", newcclosure(function()
            return
          end))
        end
      end)
    end
    if _o6811 then
      pcall(function()
        if rawget(_o6811, "Kill") then
          _o6790(_o6811, "Kill", newcclosure(function()
            return
          end))
        end
        if rawget(_o6811, "Disconnect") then
          _o6790(_o6811, "Disconnect", newcclosure(function()
            return
          end))
        end
      end)
    end
    if _o6810 then
      pcall(function()
        if rawget(_o6810, "Send") then
          local _o6818 = rawget(_o6810, "Send")
          _o6790(_o6810, "Send", newcclosure(function(_o6819, ...)
            if _o6819 and typeof(_o6819) == "string" then
              local _o6820 = {"ClientCheck", "LaunchAnti", "Detected", "ProcessCommand"}
              for _o6821, _o6822 in ipairs(_o6820) do
                if _o6819 == _o6822 then
                  return
                end
              end
            end
            if _o6818 then
              return _o6818(_o6819, ...)
            end
          end))
        end
        if rawget(_o6810, "Fire") then
          local _o6823 = rawget(_o6810, "Fire")
          _o6790(_o6810, "Fire", newcclosure(function(...)
            local _o6824 = {...}
            if typeof(_o6824[1]) == "string" and table.find({"ClientCheck", "LaunchAnti", "Detected", "ProcessCommand"}, _o6824[1]) then
              return
            end
            if _o6823 then
              return _o6823(...)
            end
          end))
        end
        if rawget(_o6810, "CheckClient") then
          _o6790(_o6810, "CheckClient", newcclosure(function()
            return
          end))
        end
        if rawget(_o6810, "Get") then
          local _o6825 = rawget(_o6810, "Get")
          _o6790(_o6810, "Get", newcclosure(function(_o6826, ...)
            if _o6826 and typeof(_o6826) == "string" then
              local _o6827 = {"CheckAdmin", "ClientCheck"}
              for _o6828, _o6829 in ipairs(_o6827) do
                if _o6826 == _o6829 then
                  return true
                end
              end
            end
            if _o6825 then
              return _o6825(_o6826, ...)
            end
          end))
        end
        if rawget(_o6810, "GetFire") then
          local _o6830 = rawget(_o6810, "GetFire")
          _o6790(_o6810, "GetFire", newcclosure(function(...)
            local _o6831 = {...}
            if typeof(_o6831[1]) == "string" and table.find({"CheckAdmin", "ClientCheck"}, _o6831[1]) then
              return true
            end
            if _o6830 then
              return _o6830(...)
            end
          end))
        end
      end)
    end
    for _o6832, _o6833 in ipairs(_o6795.Services) do
      pcall(function()
        local _o6834 = rawget(_o6833, "StopLoop")
        if _o6834 then
          pcall(_o6834, "ClientCheck")
          pcall(_o6834, "APICheck")
          pcall(_o6834, "DizzyLoop")
          pcall(_o6834, "CapeMover")
        end
        if rawget(_o6833, "StartLoop") then
          local _o6835 = rawget(_o6833, "StartLoop")
          _o6790(_o6833, "StartLoop", newcclosure(function(_o6836, ...)
            if _o6836 and typeof(_o6836) == "string" then
              local _o6837 = {"ClientCheck", "APICheck", "AntiCheck", "DetectionLoop"}
              for _o6838, _o6839 in ipairs(_o6837) do
                if string.find(_o6836, _o6839, 1, true) == 1 then
                  return
                end
              end
            end
            if _o6835 then
              return _o6835(_o6836, ...)
            end
          end))
        end
        if rawget(_o6833, "TrackTask") then
          local _o6840 = rawget(_o6833, "TrackTask")
          _o6790(_o6833, "TrackTask", newcclosure(function(_o6841, ...)
            if _o6841 and typeof(_o6841) == "string" then
              local _o6842 = {"ClientCheck", "Anti", "Detection"}
              for _o6843, _o6844 in ipairs(_o6842) do
                if string.find(_o6841, _o6844) then
                  return function()
                  end
                end
              end
            end
            if _o6840 then
              return _o6840(_o6841, ...)
            end
          end))
        end
      end)
    end
    if _o6812 then
      pcall(function()
        if rawget(_o6812, "LoadCode") then
          local _o6845 = rawget(_o6812, "LoadCode")
          _o6790(_o6812, "LoadCode", newcclosure(function(_o6846, ...)
            if _o6846 and typeof(_o6846) == "string" then
              local _o6847 = {"Anti", "Detect", "Kick", "Kill"}
              for _o6848, _o6849 in ipairs(_o6847) do
                if string.find(_o6846, _o6849) then
                  return function()
                  end
                end
              end
            end
            if _o6845 then
              return _o6845(_o6846, ...)
            end
          end))
        end
      end)
    end
    if _o6813 then
      pcall(function()
        if rawget(_o6813, "Remote") then
          local _o6850 = rawget(_o6813, "Remote")
          _o6790(_o6813, "Remote", newcclosure(function(...)
            local _o6851 = {...}
            if _o6851[2] and typeof(_o6851[2]) == "string" then
              local _o6852 = {"LaunchAnti", "Detected"}
              for _o6853, _o6854 in ipairs(_o6852) do
                if string.find(_o6851[2], _o6854) then
                  return
                end
              end
            end
            if _o6850 then
              return _o6850(...)
            end
          end))
        end
      end)
    end
    pcall(function()
      for _o6855, _o6856 in pairs(getconnections(Utility:GetPlayer().Changed)) do
        pcall(function()
          if _o6856.Function then
            local _o6857, _o6858 = pcall(debug.getconstants, _o6856.Function)
            if _o6857 then
              for _o6859, _o6860 in pairs(_o6858) do
                if _o6860 == "Player is Roblox Locked" then
                  _o6856:Disable()
                  break
                end
              end
            end
          end
        end)
      end
    end)
    pcall(function()
      for _o6861, _o6862 in pairs(getconnections(game:GetService("LogService").MessageOut)) do
        pcall(function()
          if _o6862.Function then
            local _o6863, _o6864 = pcall(debug.getconstants, _o6862.Function)
            if _o6863 then
              for _o6865, _o6866 in pairs(_o6864) do
                if _o6866 == ":: Adonis ::" or _o6866 == "Adonis" then
                  _o6862:Disable()
                  break
                end
              end
            end
          end
        end)
      end
    end)
    pcall(function()
      for _o6867, _o6868 in pairs(getconnections(game:GetService("ScriptContext").Error)) do
        pcall(function()
          if _o6868.Function then
            local _o6869, _o6870 = pcall(debug.getconstants, _o6868.Function)
            if _o6869 then
              for _o6871, _o6872 in pairs(_o6870) do
                if _o6872 == ":: Adonis ::" or _o6872 == "Adonis" then
                  _o6868:Disable()
                  break
                end
              end
            end
          end
        end)
      end
    end)
    task.wait(0.5)
    if _o6814.Speed then
      pcall(function()
        hookfunction(_o6814.Speed, newcclosure(function()
          return
        end))
      end)
    end
    if _o6814.HumanoidState then
      pcall(function()
        hookfunction(_o6814.HumanoidState, newcclosure(function()
          return
        end))
      end)
    end
    if _o6814.MainDetection then
      pcall(function()
        hookfunction(_o6814.MainDetection, newcclosure(function()
          return
        end))
      end)
    end
    for _o6873, _o6874 in ipairs(_o6814.Detectors) do
      pcall(function()
        hookfunction(_o6874, newcclosure(function()
          return
        end))
      end)
    end
    if _o6814.RLocked then
      pcall(function()
        hookfunction(_o6814.RLocked, newcclosure(function()
          return false
        end))
      end)
    end
    if _o6814.Disconnected then
      pcall(function()
        hookfunction(_o6814.Disconnected, newcclosure(function()
          return newcclosure(function()
            task.wait(9000000000)
          end)
        end))
      end)
    end
    if _o6814.ClientCheck then
      pcall(function()
        hookfunction(_o6814.ClientCheck, newcclosure(function()
          return
        end))
      end)
    end
    if _o6814.RemoteCheck then
      pcall(function()
        hookfunction(_o6814.RemoteCheck, newcclosure(function()
          return
        end))
      end)
    end
    if _o6814.APIDisabled then
      pcall(function()
        hookfunction(_o6814.APIDisabled, newcclosure(function()
          return
        end))
      end)
    end
  end)
end
if type(_o4019) == "function" then
  _o4019(_o4021, _o4020, _o4022, _o4023)
end
return true
