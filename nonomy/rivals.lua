local _o8316 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o8317 = {}
local _o8318 = {}
local _o8319 = {["Games/Rivals/Features/Bullet Tracers.lua"] = "Bullet Tracers", ["Games/Rivals/Features/Desync Character.lua"] = "Desync Character", ["Games/Rivals/Features/Device Spoof.lua"] = "Device Spoof", ["Games/Rivals/Features/Gargoyle Kill Aura.lua"] = "Gargoyle Kill Aura", ["Games/Rivals/Features/Gargoyle Utility.lua"] = "Gargoyle Utility", ["Games/Rivals/Features/Identity Masking.lua"] = "Identity Masking", ["Games/Rivals/Features/Movement Enhancements.lua"] = "Movement Enhancements", ["Games/Rivals/Features/Perception Options.lua"] = "Perception Options", ["Games/Rivals/Features/Player Spoofer.lua"] = "Player Spoofer", ["Games/Rivals/Features/Ragebot.lua"] = "Ragebot", ["Games/Rivals/Features/Silent Aim.lua"] = "Silent Aim", ["Games/Rivals/Features/Third Person.lua"] = "Third Person", ["Games/Rivals/Features/Unlock All.lua"] = "Unlock All", ["Games/Rivals/Features/Utility Cheats.lua"] = "Utility Cheats", ["Games/Rivals/Features/Weapon Modifications.lua"] = "Weapon Modifications"}
local _o8320 = {["Games/Rivals/Features/Bullet Tracers.lua"] = {}, ["Games/Rivals/Features/Desync Character.lua"] = {}, ["Games/Rivals/Features/Device Spoof.lua"] = {}, ["Games/Rivals/Features/Gargoyle Kill Aura.lua"] = {}, ["Games/Rivals/Features/Gargoyle Utility.lua"] = {"fireproximityprompt", "firetouchinterest"}, ["Games/Rivals/Features/Identity Masking.lua"] = {}, ["Games/Rivals/Features/Movement Enhancements.lua"] = {}, ["Games/Rivals/Features/Perception Options.lua"] = {}, ["Games/Rivals/Features/Player Spoofer.lua"] = {}, ["Games/Rivals/Features/Ragebot.lua"] = {}, ["Games/Rivals/Features/Silent Aim.lua"] = {}, ["Games/Rivals/Features/Third Person.lua"] = {}, ["Games/Rivals/Features/Unlock All.lua"] = {}, ["Games/Rivals/Features/Utility Cheats.lua"] = {}, ["Games/Rivals/Features/Weapon Modifications.lua"] = {}}
_o8318["Games/Rivals/Addons/AimbotAddon.lua"] = function(...)
  return {ApplyAim = function(_o8321, _o8322)
    RivalsLibrary:CalculateCamera(_o8321)
  end, ApplyAssist = function(_o8323, _o8324)
      RivalsLibrary:CalculateCameraAssist(_o8323, _o8324.AssistStrength)
    end, IsTeammate = function(_o8325)
        return RivalsLibrary:IsTeammate(_o8325)
      end, GetFlickPart = function(_o8326, _o8327)
          local _o8328 = _o8326.Character
          return _o8328 and (_o8327.EnabledLimbs.Head and _o8328:FindFirstChild("PhysicalHitboxHead") or _o8328:FindFirstChild("HitboxBody"))
        end}
end
_o8318["Games/Rivals/Addons/ESPAddon.lua"] = function(...)
  return {IsTeammate = function(_o8329)
    return RivalsLibrary:IsTeammate(_o8329)
  end, GetTeamColor = function(_o8330)
      return RivalsLibrary:GetTeamColor(_o8330)
    end}
end
_o8318["Games/Rivals/Addons/UniversalAddon.lua"] = function(...)
  local _o8331 = {}
  function _o8331.GetWalkspeed()
    local _o8332 = RivalsLibrary:GetConstants()
    return _o8332 and rawget(_o8332, "BASE_WALKSPEED") or 16
  end
  function _o8331.SetWalkspeed(_o8333)
    local _o8334 = RivalsLibrary:GetConstants()
    if _o8334 and rawget(_o8334, "BASE_WALKSPEED") ~= _o8333 then
      _o8334.BASE_WALKSPEED = _o8333
    end
  end
  function _o8331.GetJumpPower()
    local _o8335 = RivalsLibrary:GetConstants()
    return _o8335 and rawget(_o8335, "BASE_JUMPPOWER") or 20
  end
  function _o8331.SetJumpPower(_o8336)
    local _o8337, _o8338 = RivalsLibrary:GetConstants(), Utility:GetCharacterTimeout() and Utility:GetHumanoid()
    if _o8337 and rawget(_o8337, "BASE_JUMPPOWER") ~= _o8336 then
      _o8337.BASE_JUMPPOWER = _o8336
    end
    if _o8338 and _o8338.JumpPower ~= _o8336 then
      _o8338.JumpPower = _o8336
    end
  end
  return _o8331
end
_o8318["Games/Rivals/Features/Bullet Tracers.lua"] = function(...)
  local _o8339 = "Bullet Tracers"
  Sections[_o8339]:Toggle({Name = "Enable Bullet Tracers", KeybindEnabled = true, Default = false, Callback = function(_o8340)
    if not _o8340 then
      Utility:KillMaidInstance("BulletTracers")
      Utility:KillMaidInstance("BulletTracerHook")
      Utility:KillMaidInstance("BulletTracerShotHook")
      Utility:KillMaidInstance("BulletTracerProjectileHook")
      Utility:KillMaidInstance("BulletTracerTrails")
      Utility:KillMaidInstance("BulletTracerContainer")
      AimbotLibrary.RemoveShotListener("BulletTracers")
      return
    end
    local _o8341 = RivalsLibrary:GetGunModule()
    if not _o8341 then
      Utility:Notify(false, "Couldn't find the game's gun module.")
      return
    end
    local _o8342, _o8343, _o8344, _o8345, _o8346 = Instance.new("Folder"), {}, {}, {}, {}
    _o8342.Name = "NonomyBulletTracers"
    _o8342.Parent = Services.Workspace
    Maid.BulletTracerContainer = _o8342
    Maid.BulletTracerTrails = function()
      for _o8347, _o8348 in ipairs(_o8346) do
        for _o8349, _o8350 in ipairs(_o8348) do
          _o8350:Destroy()
        end
      end
      table.clear(_o8346)
    end
    AimbotLibrary.AddShotListener("BulletTracers", function(_o8351, _o8352)
      table.insert(_o8344, {Origin = RivalsLibrary:GetLocalMuzzlePosition() or _o8351, EndPoint = _o8352, Reported = true})
    end)
    Maid.BulletTracerHook = RivalsLibrary:HookFunction(_o8341, "_Tracers", function(_o8353, _o8354, _o8355, ...)
      if type(_o8355) == "table" and _o8355.IsLocal and type(_o8355.RaycastResults) == "table" then
        local _o8356 = RivalsLibrary:GetMuzzlePosition(_o8354) or Utility:GetCamera().CFrame.Position
        for _o8357, _o8358 in pairs(_o8355.RaycastResults) do
          if type(_o8358) == "table" and typeof(_o8358.Position) == "Vector3" then
            table.insert(_o8344, {Origin = typeof(_o8358.StartPosition) == "Vector3" and _o8358.StartPosition or _o8356, EndPoint = _o8358.Position, Time = os.clock()})
          end
        end
      end
      return _o8353(_o8354, _o8355, ...)
    end)
    Maid.BulletTracerShotHook = RivalsLibrary:HookFunction(_o8341, "StartShooting", function(_o8359, _o8360, ...)
      local _o8361, _o8362 = table.pack(_o8359(_o8360, ...)), _o8360.Info
      local _o8363 = _o8361[3]
      if _o8361[1] == true and type(_o8363) == "table" and _o8362 and _o8362.IsRaycast and _o8362.DisableTracerEffects and _o8360.ClientFighter and _o8360.ClientFighter.IsLocalPlayer then
        local _o8364, _o8365, _o8366, _o8367 = _o8363[utf8.char(0)], _o8363[utf8.char(1)], _o8363[utf8.char(2)], _o8363[utf8.char(3)]
        if typeof(_o8364) == "CFrame" and typeof(_o8365) == "CFrame" then
          table.insert(_o8344, {Origin = RivalsLibrary:GetMuzzlePosition(_o8360) or _o8364.Position, EndPoint = typeof(_o8366) == "Instance" and typeof(_o8367) == "CFrame" and (_o8366.CFrame * _o8367).Position or nil, Direction = _o8365.LookVector, Distance = 1000, Time = os.clock()})
        end
      end
      return table.unpack(_o8361, 1, _o8361.n)
    end)
    Maid.BulletTracerProjectileHook = RivalsLibrary:HookFunction(_o8341, "_ProjectileEffect", function(_o8368, _o8369, _o8370, ...)
      if typeof(_o8370) == "Instance" and _o8370:IsA("BasePart") and _o8369.ClientFighter and _o8369.ClientFighter.IsLocalPlayer then
        table.insert(_o8345, _o8370)
      end
      return _o8368(_o8369, _o8370, ...)
    end)
    Maid.BulletTracers = Services.RunService.RenderStepped:Connect(function()
      local _o8371 = NonomyLibrary:ReturnFeatures()
      if #_o8344 > 0 or #_o8345 > 0 then
        local _o8372 = {Thickness = _o8371["Bullet_Tracer_Thickness"]:GetValue(), Transparency = _o8371["Bullet_Tracer_Transparency"]:GetValue(), Material = _o8371["Bullet_Tracer_Material"]:GetSelected(), Color = _o8371["Bullet_Tracer_Effects"]:IsSelected("Rainbow") and ScreenLibrary.GetRainbow(_o8371["Bullet_Tracer_Rainbow_Speed"]:GetValue()) or _o8371["Bullet_Tracer_Color"].Color, StartOffset = _o8371["Bullet_Tracer_Start_Offset"]:GetValue(), Limit = _o8371["Bullet_Tracer_Limit"]:GetValue(), Duration = _o8371["Bullet_Tracer_Duration"]:GetValue(), Fade = _o8371["Bullet_Tracer_Fade"].State, Shrink = _o8371["Bullet_Tracer_Effects"]:IsSelected("Shrink")}
        for _o8373, _o8374 in ipairs(_o8344) do
          if _o8374.Reported or not AimbotLibrary.WasShotReported(_o8374.Time) then
            UniversalLibrary.SpawnTracer(_o8343, _o8342, _o8374.Origin, _o8374.EndPoint or UniversalLibrary.GetShotEndPoint(_o8374.Origin, _o8374.Direction, _o8374.Distance, {Utility:GetCamera(), _o8342, Utility:GetCharacterTimeout() or nil}), _o8372)
          end
        end
        for _o8375 = #_o8346, 1, -1 do
          if not _o8346[_o8375][1].Parent then
            table.remove(_o8346, _o8375)
          end
        end
        for _o8376, _o8377 in ipairs(_o8345) do
          if _o8377.Parent then
            table.insert(_o8346, UniversalLibrary.AttachTracerTrail(_o8377, _o8372))
          end
        end
        table.clear(_o8344)
        table.clear(_o8345)
      end
      UniversalLibrary.StepTracers(_o8343, _o8371["Bullet_Tracer_Duration"]:GetValue(), _o8371["Bullet_Tracer_Fade"].State, _o8371["Bullet_Tracer_Effects"]:IsSelected("Shrink"))
    end)
  end}, "WriteHere")
  Sections[_o8339]:Button({Name = "Customize Bullet Tracers", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "WriteHere")
  Sections[_o8339]:Slider({Name = "Start Offset", DisplayMethod = "Tenths", Minimum = 0, Maximum = 25, Default = 0, Callback = function(_o8378)
  end}, "Bullet_Tracer_Start_Offset")
  Sections[_o8339]:Slider({Name = "Tracer Limit", DisplayMethod = "Round", Minimum = 5, Maximum = 300, Default = 80, Callback = function(_o8379)
  end}, "Bullet_Tracer_Limit")
end
_o8318["Games/Rivals/Features/Desync Character.lua"] = function(...)
  local _o8380 = "Desync Character"
  Sections[_o8380]:Toggle({Name = "Enable Desync", KeybindEnabled = true, Default = false, Callback = function(_o8381)
    if not _o8381 then
      Utility:KillMaidInstance("DesyncCharacter")
      Utility:KillMaidInstance("DesyncRestore")
      Utility:KillMaidInstance("DesyncGhost")
      return
    end
    Utility:KillMaidInstance("DesyncRestore")
    local _o8382, _o8383, _o8384, _o8385, _o8386, _o8387, _o8388, _o8389, _o8390 = nil, nil, os.clock(), nil, {}, nil, {}, false, false
    local function _o8391(_o8392)
      for _o8393, _o8394 in ipairs(_o8388) do
        if _o8394.Limb.Parent and _o8394.Rest and _o8392 then
          _o8394.Limb.CFrame = _o8392 * _o8394.Rest
          _o8394.Limb.AssemblyLinearVelocity = Vector3.zero
          _o8394.Limb.AssemblyAngularVelocity = Vector3.zero
        end
        _o8394.Constraint.Enabled = true
        _o8394.Rest = nil
      end
      _o8390 = false
    end
    local function _o8395()
      if _o8383 and _o8382 and _o8382.Parent then
        _o8382.CFrame = _o8383
      end
      if _o8389 then
        for _o8396, _o8397 in ipairs(_o8388) do
          if _o8397.Real and _o8397.Limb.Parent then
            _o8397.Limb.CFrame = _o8397.Real
          end
          _o8397.Constraint.Enabled = true
          _o8397.Real = nil
        end
      end
      _o8383 = nil
      _o8389 = false
    end
    Services.RunService:UnbindFromRenderStep("NonomyDesyncCharacter")
    Services.RunService:BindToRenderStep("NonomyDesyncCharacter", Enum.RenderPriority.First.Value, _o8395)
    Maid.DesyncRestore = function()
      Services.RunService:UnbindFromRenderStep("NonomyDesyncCharacter")
      _o8395()
      if _o8390 then
        _o8391(_o8382 and _o8382.Parent and _o8382.CFrame)
      end
    end
    Maid.DesyncCharacter = Services.RunService.Heartbeat:Connect(function()
      local _o8398, _o8399 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
      local _o8400 = _o8399 and _o8399:FindFirstChildOfClass("Humanoid")
      _o8382 = _o8399 and _o8399:FindFirstChild("HumanoidRootPart")
      if not _o8382 or not _o8400 or _o8400.Health <= 0 then
        return
      end
      local _o8401, _o8402, _o8403, _o8404, _o8405, _o8406 = _o8398["Desync_Animation"]:GetSelected(), os.clock() - _o8384, _o8398["Desync_Radius"]:GetValue(), _o8398["Desync_Speed"]:GetValue(), _o8398["Desync_Height"]:GetValue(), _o8398["Scatter_Limbs"].State
      local _o8407, _o8408 = _o8406 and _o8398["Visible_Limbs"].State, _o8382.CFrame
      if _o8387 ~= _o8399 then
        _o8388 = RivalsLibrary:GetLimbJoints(_o8399)
        _o8387 = _o8399
        _o8390 = false
      end
      if _o8390 and not _o8407 then
        _o8391(_o8408)
      end
      if _o8406 and not _o8390 then
        for _o8409, _o8410 in ipairs(_o8388) do
          _o8410.Real = _o8410.Limb.CFrame
          _o8410.Rest = _o8408:ToObjectSpace(_o8410.Limb.CFrame)
        end
        for _o8411, _o8412 in ipairs(_o8388) do
          _o8412.Constraint.Enabled = false
        end
        _o8390 = _o8407
        _o8389 = not _o8407
      end
      _o8383 = _o8408
      _o8382.CFrame = RivalsLibrary:GetDesyncCFrame(_o8401, _o8408, _o8402, _o8403, _o8404, _o8405)
      if _o8406 then
        local _o8413 = _o8398["Limb_Spread"]:GetValue()
        for _o8414, _o8415 in ipairs(_o8388) do
          _o8415.Limb.CFrame = RivalsLibrary:GetLimbScatterCFrame(_o8401, _o8408, _o8414, #_o8388, _o8402, _o8403, _o8404, _o8405, _o8413)
          _o8415.Limb.AssemblyLinearVelocity = Vector3.zero
          _o8415.Limb.AssemblyAngularVelocity = Vector3.zero
        end
      end
      if _o8398["Show_Desync_Position"].State and not _o8407 then
        if _o8385 ~= _o8399 or not Maid.DesyncGhost or not Maid.DesyncGhost.Parent then
          Maid.DesyncGhost, _o8386 = RivalsLibrary:BuildDesyncGhost(_o8399, _o8398["Desync_Color"].Color)
          _o8385 = _o8399
        end
        RivalsLibrary:PoseDesyncGhost(_o8386, _o8398["Desync_Color"].Color)
      elseif Maid.DesyncGhost then
        _o8385 = nil
        Utility:KillMaidInstance("DesyncGhost")
      end
    end)
  end}, "WriteHere")
  Sections[_o8380]:CheckBox({Name = "Show Desync Position", Default = true, Callback = function(_o8416)
  end}, "WriteHere")
  Sections[_o8380]:CheckBox({Name = "Scatter Limbs", Default = true, Callback = function(_o8417)
  end}, "WriteHere")
  Sections[_o8380]:CheckBox({Name = "Visible Limbs", Default = true, Callback = function(_o8418)
  end}, "WriteHere")
  Sections[_o8380]:Slider({Name = "Desync Radius", DisplayMethod = "Tenths", Minimum = 0, Maximum = 50, Default = 6, Callback = function(_o8419)
  end}, "WriteHere")
  Sections[_o8380]:Slider({Name = "Desync Speed", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1.5, Callback = function(_o8420)
  end}, "WriteHere")
  Sections[_o8380]:Slider({Name = "Desync Height", DisplayMethod = "Tenths", Minimum = 0, Maximum = 30, Default = 4, Callback = function(_o8421)
  end}, "WriteHere")
  Sections[_o8380]:Slider({Name = "Limb Spread", DisplayMethod = "Tenths", Minimum = 0, Maximum = 20, Default = 3, Callback = function(_o8422)
  end}, "WriteHere")
  Sections[_o8380]:Dropdown({Name = "Desync Animation", Search = false, Multi = false, Required = true, Options = RivalsLibrary.DesyncAnimations, Default = 1, Callback = function(_o8423)
  end}, "WriteHere")
  Sections[_o8380]:ColorPicker({Name = "Desync Color", Default = Color3.fromRGB(255, 120, 200), Callback = function(_o8424)
  end}, "WriteHere")
end
_o8318["Games/Rivals/Features/Device Spoof.lua"] = function(...)
  local _o8425 = "Device Spoof"
  Sections[_o8425]:Toggle({Name = "Enable Device Spoof", KeybindEnabled = true, Default = false, Callback = function(_o8426)
    if not _o8426 then
      Utility:KillMaidInstance("DeviceSpoof")
      Utility:KillMaidInstance("DeviceSpoofRestore")
      return
    end
    Utility:KillMaidInstance("DeviceSpoofRestore")
    local _o8427, _o8428, _o8429, _o8430 = RivalsLibrary:GetControlsReplicator()
    if not _o8427 then
      Utility:Notify(false, "Device Spoof could not find the controls replicator.")
      return
    end
    local _o8431 = RivalsLibrary.ControlsMap[NonomyLibrary:ReturnFeatures()["Spoof_Type"]:GetSelected()]
    Maid.DeviceSpoofRestore = function()
      pcall(debug.setupvalue, _o8427, _o8428, _o8429)
      pcall(_o8427, _o8430)
    end
    pcall(debug.setupvalue, _o8427, _o8428, setmetatable({}, {__index = function(_o8432, _o8433)
      if _o8433 == "CurrentControls" then
        return _o8431
      end
      return _o8429[_o8433]
    end}))
    Maid.DeviceSpoof = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Device_Spoof"].State do
        local _o8434 = NonomyLibrary:ReturnFeatures()
        _o8431 = RivalsLibrary.ControlsMap[_o8434["Spoof_Type"]:GetSelected()]
        pcall(_o8427, _o8430)
        task.wait(_o8434["Device_Spoof_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8425]:Slider({Name = "Device Spoof Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o8435)
  end}, "WriteHere")
  Sections[_o8425]:Dropdown({Name = "Spoof Type", Search = false, Multi = false, Required = true, Options = {"VR", "Desktop", "Mobile", "Console"}, Default = 1, Callback = function(_o8436)
  end}, "WriteHere")
end
_o8318["Games/Rivals/Features/Gargoyle Kill Aura.lua"] = function(...)
  local _o8437 = "Gargoyle Kill Aura"
  Sections[_o8437]:Toggle({Name = "Kill Aura", KeybindEnabled = true, Default = false, Callback = function(_o8438)
    if not _o8438 then
      Utility:KillMaidInstance("TowerKillAura")
      Utility:KillMaidInstance("TowerKillAuraRestore")
      Utility:KillMaidInstance("TowerKillAuraGunHook")
      Utility:KillMaidInstance("TowerKillAuraMeleeHook")
      Utility:KillMaidInstance("TowerKillAuraReloadHook")
      Utility:KillMaidInstance("TowerKillAuraBossHooks")
      return
    end
    Utility:KillMaidInstance("TowerKillAura")
    Utility:KillMaidInstance("TowerKillAuraRestore")
    Utility:KillMaidInstance("TowerKillAuraGunHook")
    Utility:KillMaidInstance("TowerKillAuraMeleeHook")
    Utility:KillMaidInstance("TowerKillAuraReloadHook")
    Utility:KillMaidInstance("TowerKillAuraBossHooks")
    local _o8439 = {Shot = nil, RootPart = nil, RealCFrame = nil, RealVelocity = nil, Engaged = 0, LastAttack = 0, LastEquip = 0, ReturnSlot = nil, Blasts = {}, Strikes = {}}
    local function _o8440()
      if _o8439.RealCFrame and _o8439.RootPart and _o8439.RootPart.Parent then
        _o8439.RootPart.CFrame = _o8439.RealCFrame
        _o8439.RootPart.AssemblyLinearVelocity = _o8439.RealVelocity or Vector3.zero
      end
      _o8439.RealCFrame = nil
    end
    Services.RunService:UnbindFromRenderStep("NonomyTowerKillAuraRestore")
    Services.RunService:BindToRenderStep("NonomyTowerKillAuraRestore", Enum.RenderPriority.First.Value, _o8440)
    Maid.TowerKillAuraRestore = function()
      Services.RunService:UnbindFromRenderStep("NonomyTowerKillAuraRestore")
      _o8440()
    end
    local function _o8441(_o8442, _o8443, ...)
      local _o8444 = table.pack(pcall(_o8442, _o8443, ...))
      if not _o8444[1] then
        error(_o8444[2], 0)
      end
      local _o8445, _o8446 = _o8439.Shot, _o8444[4]
      if _o8445 and _o8444[2] == true and typeof(_o8446) == "table" and _o8443.ClientFighter and _o8443.ClientFighter.IsLocalPlayer and _o8445.Part.Parent then
        local _o8447 = _o8445.Eye or RivalsLibrary:DecodeShotPosition(_o8446[utf8.char(0)])
        if _o8447 then
          pcall(RivalsLibrary.BuildSilentShot, RivalsLibrary, _o8446, _o8447, _o8445.Part, _o8445.HitPoint, false, 0.070000000000000007)
        end
      end
      return table.unpack(_o8444, 2, _o8444.n)
    end
    local _o8448, _o8449 = RivalsLibrary:GetGunModule(), RivalsLibrary:GetMeleeModule()
    if _o8448 then
      Maid.TowerKillAuraGunHook = RivalsLibrary:HookFunction(_o8448, "StartShooting", _o8441)
    end
    if _o8449 then
      Maid.TowerKillAuraMeleeHook = RivalsLibrary:HookFunction(_o8449, "StartShooting", _o8441)
    end
    if _o8448 then
      Maid.TowerKillAuraReloadHook = RivalsLibrary:HookFunction(_o8448, "StartReloading", function(_o8450, _o8451, ...)
        local _o8452, _o8453 = _o8451.Info, NonomyLibrary:ReturnFeatures()
        if not _o8452 or not _o8453["Tower_Preferred_Weapon"]:IsSelected("Smart") or _o8453["Enable_Reload_Speed_Change"].State then
          return _o8450(_o8451, ...)
        end
        local _o8454, _o8455 = RivalsLibrary:ScaleReload(_o8451, _o8452, RivalsLibrary.SmartReloadScale), table.pack(pcall(_o8450, _o8451, ...))
        RivalsLibrary:RestoreReload(_o8454)
        return table.unpack(_o8455, 2, _o8455.n)
      end)
    end
    local _o8456 = {}
    for _o8457, _o8458 in pairs(RivalsLibrary.BossStrikes) do
      local _o8459 = RivalsLibrary:GetClientModule("ClientReplicatedClasses", "Enemies", _o8457)
      if _o8459 then
        table.insert(_o8456, RivalsLibrary:HookFunction(_o8459, "ReplicateFromServer", function(_o8460, _o8461, _o8462, ...)
          local _o8463, _o8464 = _o8458[_o8462], _o8461.RootPart
          if _o8463 and _o8464 and _o8439.RootPart and (_o8464.Position - _o8439.RootPart.Position).Magnitude <= RivalsLibrary.BossStrikeRange then
            table.insert(_o8439.Strikes, {Time = os.clock() + RivalsLibrary:GetStrikeDelay(_o8463, ...)})
          end
          return _o8460(_o8461, _o8462, ...)
        end))
      end
    end
    Maid.TowerKillAuraBossHooks = function()
      for _o8465, _o8466 in ipairs(_o8456) do
        _o8466()
      end
    end
    local function _o8467(_o8468, _o8469)
      _o8439.Engaged = 0
      if not _o8469 and not RivalsLibrary:IsNearBlast(_o8439.RealCFrame.Position, _o8439.Blasts, RivalsLibrary.BlastAvoidRadius) then
        return
      end
      local _o8470 = RivalsLibrary:GetHideCFrame(_o8439.RealCFrame, _o8468)
      if _o8470 then
        _o8439.RootPart.CFrame = _o8470
      end
    end
    Maid.TowerKillAura = Services.RunService.Heartbeat:Connect(function()
      local _o8471, _o8472 = NonomyLibrary:ReturnFeatures(), RivalsLibrary:GetLocalFighter()
      local _o8473 = _o8472 and _o8472.Entity
      local _o8474 = _o8473 and _o8473.RootPart
      _o8439.Shot = nil
      if not _o8474 or not _o8474.Parent or not _o8473:IsAlive() or RivalsLibrary:IsBusyFor(Maid.TowerBusy, "KillAura") then
        _o8439.Engaged = 0
        return
      end
      local _o8475, _o8476 = os.clock(), RivalsLibrary:GetWallWhitelist()
      _o8439.RootPart = _o8474
      _o8439.RealCFrame = _o8439.RealCFrame or _o8474.CFrame
      _o8439.RealVelocity = _o8474.AssemblyLinearVelocity
      for _o8477 = #_o8439.Blasts, 1, -1 do
        if _o8475 - _o8439.Blasts[_o8477].Time > RivalsLibrary.BlastAvoidTime then
          table.remove(_o8439.Blasts, _o8477)
        end
      end
      for _o8478 = #_o8439.Strikes, 1, -1 do
        if _o8475 > _o8439.Strikes[_o8478].Time + RivalsLibrary.BossStrikeTail then
          table.remove(_o8439.Strikes, _o8478)
        end
      end
      if RivalsLibrary:IsStrikeActive(_o8439.Strikes, _o8475) then
        return _o8467(_o8476, true)
      end
      local _o8479, _o8480, _o8481 = RivalsLibrary:GetShotEye(_o8473), _o8471["Tower_Prefer_Head"].State, RivalsLibrary:FindItemSlot(_o8472, _o8471["Tower_Preferred_Weapon"]:GetSelected()) or _o8439.ReturnSlot
      local _o8482, _o8483 = _o8481 and _o8472.Items[_o8481] or _o8472.EquippedItem, RivalsLibrary:FindItemSlot(_o8472, "Melee")
      local _o8484, _o8485 = _o8471["Tower_Melee_Helmeted_Zombies"].State and _o8483 ~= nil, _o8471["Tower_Preferred_Weapon"]:IsSelected("Smart")
      local _o8486, _o8487, _o8488, _o8489, _o8490 = _o8485 and RivalsLibrary:FindItemSlotByType(_o8472, "Gun"), false
      if _o8485 and _o8483 then
        _o8481 = _o8483
        _o8482 = _o8472.Items[_o8483]
      end
      for _o8491, _o8492 in ipairs(RivalsLibrary:GetEnemyCandidates(_o8474.Position, _o8471["Tower_Max_Distance"]:GetValue())) do
        local _o8493 = _o8486 and RivalsLibrary:IsAnyEnemyClass(_o8492.Enemy, RivalsLibrary.GunOnlyEnemyClasses)
        local _o8494 = not _o8493 and _o8484 and RivalsLibrary:IsAnyEnemyClass(_o8492.Enemy, RivalsLibrary.HeadImmuneEnemyClasses)
        local _o8495 = not _o8493 and (_o8494 or _o8482 and _o8482.Info and _o8482.Info.Type == "Melee")
        local _o8496 = _o8495 and _o8492.Root.Position or _o8479
        if not RivalsLibrary:IsNearBlast(_o8496, _o8439.Blasts, RivalsLibrary.BlastAvoidRadius + (_o8495 and 3 or 0)) then
          if _o8495 then
            _o8489 = RivalsLibrary:GetEnemyHitboxes(_o8492, _o8494 and _o8472.Items[_o8483] or _o8482, _o8480)[1]
            _o8490 = _o8489 and _o8489.Position
          else
            _o8489, _o8490 = RivalsLibrary:FindEnemyShot(_o8492, _o8493 and _o8472.Items[_o8486] or _o8472.EquippedItem, _o8479, _o8480, _o8476)
          end
          if _o8489 then
            _o8488, _o8487 = _o8492, _o8495
            if _o8493 then
              _o8481 = _o8486
            end
            if _o8494 and _o8481 ~= _o8483 then
              _o8439.ReturnSlot = _o8439.ReturnSlot or table.find(_o8472.Items, _o8472.EquippedItem)
              _o8481 = _o8483
            end
            break
          end
        end
      end
      local _o8497 = _o8481 and _o8472.Items[_o8481]
      if _o8497 and not _o8497.IsEquipped and _o8475 - _o8439.LastEquip > 0.10000000000000001 then
        _o8439.LastEquip = _o8475
        RivalsLibrary:RunElevated(function()
          _o8472:EquipItem(_o8481)
        end)
      end
      if _o8497 and not _o8497.IsEquipped then
        return _o8467(_o8476)
      end
      if _o8481 == _o8439.ReturnSlot then
        _o8439.ReturnSlot = nil
      end
      local _o8498 = _o8472.EquippedItem
      local _o8499 = _o8498 and _o8498.Info
      if not _o8488 or not _o8499 or _o8499.Type ~= "Gun" and _o8499.Type ~= "Melee" or _o8487 and _o8499.Type ~= "Melee" then
        return _o8467(_o8476)
      end
      local _o8500
      _o8439.Engaged = _o8439.Engaged + 1
      if _o8487 then
        local _o8501 = RivalsLibrary:GetGlueCFrame(_o8488.Root, _o8489, "Behind", 3, 1, _o8475, false, _o8476)
        _o8474.CFrame = _o8501
        _o8474.AssemblyLinearVelocity = Vector3.zero
        _o8500 = _o8501.Position + RivalsLibrary.RootEyeOffset
      end
      local _o8502 = _o8471["Tower_Bypass_Cooldown"].State
      if _o8439.Engaged <= 1 or _o8502 and _o8475 - _o8439.LastAttack < 1 / _o8471["Tower_Attack_Rate"]:GetValue() or not _o8502 and not RivalsLibrary:IsItemReady(_o8498) then
        return
      end
      _o8439.Shot = {Part = _o8489, HitPoint = _o8490, Eye = _o8500}
      if _o8502 then
        RivalsLibrary:ClearItemCooldowns(_o8498)
      end
      _o8439.LastAttack = _o8475
      if RivalsLibrary:IsEnemyClass(_o8488.Enemy, "ClientExplosiveZombie") then
        table.insert(_o8439.Blasts, {Position = _o8488.Root.Position, Time = _o8475})
      end
      RivalsLibrary:RunElevated(function()
        _o8472:Input("StartShooting")
      end)
    end)
  end}, "WriteHere")
  Sections[_o8437]:CheckBox({Name = "Prefer Head", Default = true, Callback = function(_o8503)
  end}, "Tower_Prefer_Head")
  Sections[_o8437]:CheckBox({Name = "Melee Helmeted Zombies", Default = true, Callback = function(_o8504)
  end}, "Tower_Melee_Helmeted_Zombies")
  Sections[_o8437]:Slider({Name = "Max Distance", DisplayMethod = "Round", Minimum = 5, Maximum = 500, Default = 300, Callback = function(_o8505)
  end}, "Tower_Max_Distance")
  Sections[_o8437]:Dropdown({Name = "Preferred Weapon", Search = false, Multi = false, Required = true, Options = {"Current", "Primary", "Secondary", "Melee", "Smart"}, Default = 1, Callback = function(_o8506)
  end}, "Tower_Preferred_Weapon")
  Sections[_o8437]:Divider()
  Sections[_o8437]:CheckBox({Name = "Bypass Cooldown", Default = true, Callback = function(_o8507)
  end}, "Tower_Bypass_Cooldown")
  Sections[_o8437]:Slider({Name = "Attack Rate", DisplayMethod = "Round", Minimum = 1, Maximum = 60, Default = 50, Callback = function(_o8508)
  end}, "Tower_Attack_Rate")
end
_o8318["Games/Rivals/Features/Gargoyle Utility.lua"] = function(...)
  local _o8509 = "Gargoyle Utility"
  Sections[_o8509]:Toggle({Name = "Auto Pickup", KeybindEnabled = true, Default = false, Callback = function(_o8510)
    if not _o8510 then
      Utility:KillMaidInstance("TowerPickup")
      Utility:KillMaidInstance("TowerPickupMove")
      Utility:KillMaidInstance("TowerPickupRestore")
      Utility:KillMaidInstance("TowerBusy")
      return
    end
    Utility:KillMaidInstance("TowerPickupMove")
    Utility:KillMaidInstance("TowerPickupRestore")
    local _o8511 = {Drop = nil, RootPart = nil, RealCFrame = nil}
    local function _o8512()
      if _o8511.RealCFrame and _o8511.RootPart and _o8511.RootPart.Parent then
        _o8511.RootPart.CFrame = _o8511.RealCFrame
      end
      _o8511.RealCFrame = nil
    end
    Services.RunService:UnbindFromRenderStep("NonomyTowerPickupRestore")
    Services.RunService:BindToRenderStep("NonomyTowerPickupRestore", Enum.RenderPriority.First.Value, _o8512)
    Maid.TowerPickupRestore = function()
      Services.RunService:UnbindFromRenderStep("NonomyTowerPickupRestore")
      _o8512()
    end
    Maid.TowerPickupMove = Services.RunService.Heartbeat:Connect(function()
      local _o8513, _o8514 = _o8511.Drop, RivalsLibrary:GetLocalFighter()
      local _o8515 = _o8514 and _o8514.Entity and _o8514.Entity.RootPart
      if not _o8513 or not _o8515 or not _o8513.Part.Parent then
        return
      end
      _o8511.RootPart = _o8515
      _o8511.RealCFrame = _o8511.RealCFrame or _o8515.CFrame
      _o8515.CFrame = CFrame.new(_o8513.Part.Position) * _o8511.RealCFrame.Rotation
      _o8515.AssemblyLinearVelocity = Vector3.zero
      pcall(firetouchinterest, _o8515, _o8513.Part, 0)
      pcall(firetouchinterest, _o8515, _o8513.Part, 1)
      if _o8513.Prompt then
        pcall(fireproximityprompt, _o8513.Prompt)
      end
    end)
    Maid.TowerPickup = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Pickup"].State do
        local _o8516, _o8517 = NonomyLibrary:ReturnFeatures(), RivalsLibrary:GetLocalFighter()
        local _o8518 = _o8517 and _o8517.Entity
        local _o8519, _o8520, _o8521 = _o8518 and _o8518.RootPart, _o8518 and _o8518.Humanoid, {}
        if _o8520 and _o8520.Health >= _o8520.MaxHealth then
          table.insert(_o8521, "Health")
        end
        if _o8517 and RivalsLibrary:IsAmmoFull(_o8517) then
          table.insert(_o8521, "Ammo")
        end
        local _o8522 = _o8519 and _o8518:IsAlive() and RivalsLibrary:GetDrops(_o8519.Position, _o8516["Pickup_Range"]:GetValue(), _o8516["Pickup_Filter"]:GetSelected(), _o8521)[1]
        if _o8522 then
          Maid.TowerBusy = {Owner = "Pickup"}
          _o8511.Drop = _o8522
          local _o8523 = os.clock()
          repeat
            task.wait()
          until not _o8522.Part.Parent or os.clock() - _o8523 > 1
          _o8511.Drop = nil
          Utility:KillMaidInstance("TowerBusy")
        end
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o8509]:Slider({Name = "Pickup Range", DisplayMethod = "Round", Minimum = 5, Maximum = 300, Default = 100, Callback = function(_o8524)
  end}, "WriteHere")
  Sections[_o8509]:Dropdown({Name = "Pickup Filter", Search = false, Multi = true, Required = true, Options = {"Health", "Ammo", "Weapons", "Revive"}, Default = {"Health", "Ammo", "Weapons", "Revive"}, Callback = function(_o8525)
  end}, "WriteHere")
  Sections[_o8509]:Divider()
  Sections[_o8509]:Toggle({Name = "Projectile Protection", KeybindEnabled = true, Default = false, Callback = function(_o8526)
    if not _o8526 then
      Utility:KillMaidInstance("TowerProjectileProtection")
      return
    end
    local function _o8527(_o8528)
      local _o8529 = RivalsLibrary:GetProjectileHitbox(_o8528)
      if _o8529 then
        RivalsLibrary:DisarmProjectile(_o8529)
      end
    end
    Maid.TowerProjectileProtection = Services.Workspace.ChildAdded:Connect(function(_o8530)
      task.spawn(_o8527, _o8530)
    end)
    for _o8531, _o8532 in ipairs(Services.Workspace:GetChildren()) do
      task.spawn(_o8527, _o8532)
    end
  end}, "WriteHere")
end
_o8318["Games/Rivals/Features/Identity Masking.lua"] = function(...)
  local _o8533 = "Identity Masking"
  Sections[_o8533]:Toggle({Name = "Enable Hide Identity", KeybindEnabled = true, Default = false, Callback = function(_o8534)
    if not _o8534 then
      Utility:KillMaidInstance("HideIdentity")
      Utility:KillMaidInstance("HideIdentityRestore")
      return
    end
    Utility:KillMaidInstance("HideIdentityRestore")
    local _o8535, _o8536, _o8537, _o8538, _o8539, _o8540 = NonomyLibrary:ReturnFeatures(), {}, {}, {}, {}, {}
    local function _o8541(_o8542)
      local _o8543 = _o8538[_o8542] == _o8542.Text and _o8537[_o8542] or _o8542.Text
      local _o8544 = RivalsLibrary:MaskIdentityText(_o8542, _o8543, _o8535["Hide_Level"]:GetSelected(), _o8539)
      _o8537[_o8542] = _o8544 ~= _o8543 and _o8543 or nil
      _o8538[_o8542] = _o8544 ~= _o8543 and _o8544 or nil
      if _o8542.Text ~= _o8544 then
        _o8542.Text = _o8544
      end
    end
    local function _o8545(_o8546)
      if _o8536[_o8546] or not (_o8546:IsA("TextLabel") or _o8546:IsA("TextButton")) then
        return
      end
      _o8536[_o8546] = _o8546:GetPropertyChangedSignal("Text"):Connect(function()
        _o8541(_o8546)
      end)
      _o8541(_o8546)
    end
    Maid.HideIdentityRestore = function()
      for _o8547, _o8548 in ipairs(_o8540) do
        _o8548:Disconnect()
      end
      for _o8549, _o8550 in pairs(_o8536) do
        _o8550:Disconnect()
        if _o8538[_o8549] and _o8549.Text == _o8538[_o8549] then
          _o8549.Text = _o8537[_o8549]
        end
      end
    end
    for _o8551, _o8552 in ipairs(RivalsLibrary:GetIdentityRoots()) do
      table.insert(_o8540, _o8552.DescendantAdded:Connect(_o8545))
    end
    table.insert(_o8540, Services.Workspace.DescendantAdded:Connect(_o8545))
    Maid.HideIdentity = task.spawn(function()
      local _o8553
      while _o8535["Enable_Hide_Identity"].State do
        local _o8554, _o8555 = _o8535["Hide_Level"]:GetSelected(), _o8535["Spoof_Name"].State and _o8535["Spoofed_Name"]:GetInput() or ""
        local _o8556, _o8557 = RivalsLibrary:GetIdentityReplacements(_o8554, _o8555 ~= "" and _o8555 or "Hidden"), _o8554
        for _o8558, _o8559 in ipairs(_o8556) do
          _o8557 = _o8557 .. "|" .. _o8559.Name .. "=" .. _o8559.Replacement
        end
        if _o8553 ~= _o8557 then
          _o8553 = _o8557
          table.clear(_o8539)
          table.move(_o8556, 1, #_o8556, 1, _o8539)
          for _o8560, _o8561 in ipairs(RivalsLibrary:GetIdentityLabels()) do
            _o8545(_o8561)
          end
          for _o8562 in pairs(_o8536) do
            _o8541(_o8562)
          end
        end
        for _o8563, _o8564 in pairs(_o8536) do
          if not _o8563.Parent then
            _o8564:Disconnect()
            _o8536[_o8563] = nil
            _o8537[_o8563] = nil
            _o8538[_o8563] = nil
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o8533]:CheckBox({Name = "Spoof Name", Default = false, Callback = function(_o8565)
  end}, "WriteHere")
  Sections[_o8533]:Input({Name = "Spoofed Name", Placeholder = "Builderman", AcceptedCharacters = "All", Callback = function(_o8566)
  end}, "WriteHere")
  Sections[_o8533]:Dropdown({Name = "Hide Level", Search = false, Multi = false, Required = true, Options = {"Low", "High", "Extreme"}, Default = 1, Callback = function(_o8567)
  end}, "WriteHere")
end
_o8318["Games/Rivals/Features/Movement Enhancements.lua"] = function(...)
  local _o8568 = "Movement Enhancements"
  Sections[_o8568]:Toggle({Name = "Enable Slide Speed", KeybindEnabled = true, Default = false, Callback = function(_o8569)
    Utility:KillMaidInstance("SlideSpeed")
    if not _o8569 then
      return
    end
    local _o8570, _o8571, _o8572 = RivalsLibrary:GetWalkSpeedGetter()
    if not _o8570 then
      Utility:Notify(false, "Slide Speed could not find the movement constants.")
      return
    end
    Maid.SlideSpeed = function()
      pcall(debug.setupvalue, _o8570, _o8571, _o8572)
    end
    debug.setupvalue(_o8570, _o8571, setmetatable({}, {__index = function(_o8573, _o8574)
      local _o8575 = rawget(_o8572, _o8574)
      if _o8574 == "BASE_WALKSPEED" and debug.info(3, "n") == "Slide" then
        return _o8575 * (NonomyLibrary:ReturnFeatures()["Slide_Speed_Multiplier"]:GetValue() / 100)
      end
      return _o8575
    end, __newindex = function(_o8576, _o8577, _o8578)
        _o8572[_o8577] = _o8578
      end}))
  end}, "WriteHere")
  Sections[_o8568]:Slider({Name = "Slide Speed Multiplier", DisplayMethod = "Round", Minimum = 0, Maximum = 1000, Default = 150, Suffix = "%", Callback = function(_o8579)
  end}, "WriteHere")
  Sections[_o8568]:Divider()
  Sections[_o8568]:Toggle({Name = "Enable Auto Strafe", KeybindEnabled = true, Default = false, Callback = function(_o8580)
    if not _o8580 then
      Utility:KillMaidInstance("AutoStrafe")
      return
    end
    Maid.AutoStrafe = Services.RunService.Heartbeat:Connect(function(_o8581)
      local _o8582 = Utility:GetCharacterTimeout()
      local _o8583, _o8584 = _o8582 and _o8582:FindFirstChild("HumanoidRootPart"), _o8582 and _o8582:FindFirstChildOfClass("Humanoid")
      if not _o8583 or not _o8584 or _o8584.Health <= 0 or not Services.UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        return
      end
      local _o8585 = NonomyLibrary:ReturnFeatures()["Auto_Strafe_Speed"]:GetValue()
      _o8583.CFrame = _o8583.CFrame + RivalsLibrary:GetStrafeDirection() * (_o8585 / 100) * _o8581 * 60
      _o8583.AssemblyLinearVelocity = _o8583.AssemblyLinearVelocity * Vector3.new(0, 1, 0)
    end)
  end}, "WriteHere")
  Sections[_o8568]:Slider({Name = "Auto Strafe Speed", DisplayMethod = "Round", Minimum = 0, Maximum = 500, Default = 50, Suffix = "%", Callback = function(_o8586)
  end}, "WriteHere")
  Sections[_o8568]:Divider()
  Sections[_o8568]:Button({Name = "Long Jump", KeybindEnabled = true, Callback = function()
    local _o8587 = NonomyLibrary:ReturnFeatures()
    RivalsLibrary:LaunchLongJump(_o8587["Long_Jump_Force"]:GetValue(), _o8587["Long_Jump_Upward_Velocity"]:GetValue(), _o8587["Long_Jump_Mode"]:GetSelected(), _o8587["Long_Jump_Under_Feet_Offset"]:GetValue())
  end}, "WriteHere")
  Sections[_o8568]:Slider({Name = "Long Jump Force", DisplayMethod = "Round", Minimum = 0, Maximum = 200, Default = 60, Callback = function(_o8588)
  end}, "WriteHere")
  Sections[_o8568]:Slider({Name = "Long Jump Upward Velocity", DisplayMethod = "Round", Minimum = 0, Maximum = 100, Default = 20, Callback = function(_o8589)
  end}, "WriteHere")
  Sections[_o8568]:Slider({Name = "Long Jump Under Feet Offset", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 8, Callback = function(_o8590)
  end}, "WriteHere")
  Sections[_o8568]:Dropdown({Name = "Long Jump Mode", Search = false, Multi = false, Required = true, Options = {"Default", "Under Feet"}, Default = 1, Callback = function(_o8591)
  end}, "WriteHere")
end
_o8318["Games/Rivals/Features/Perception Options.lua"] = function(...)
  local _o8592 = "Perception Options"
  Sections[_o8592]:Toggle({Name = "Enable Pickup ESP", KeybindEnabled = true, Default = false, Callback = function(_o8593)
    if not _o8593 then
      if Maid.HealthPickupESP ~= nil then
        Maid.HealthPickupESP.Disable()
      end
      if Maid.AmmoPickupESP ~= nil then
        Maid.AmmoPickupESP.Disable()
      end
      Maid.HealthPickupESP = nil
      Maid.AmmoPickupESP = nil
      return
    end
    Maid.HealthPickupESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "HealthPickups", {ShowName = true, ChosenName = "Health", ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Health_Pickup_Color"].Color}, {ConfirmTarget = function(_o8594)
      return _o8594:IsA("BasePart") and _o8594.Name == "_drop" and _o8594:FindFirstChild("Health") ~= nil
    end, GetPosition = function(_o8595)
        return _o8595.Position
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Health_Pickup_Color"].Color
        end}, true)
    Maid.AmmoPickupESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "AmmoPickups", {ShowName = true, ChosenName = "Ammo", ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Ammo_Pickup_Color"].Color}, {ConfirmTarget = function(_o8596)
      return _o8596:IsA("BasePart") and _o8596.Name == "_drop" and (_o8596:FindFirstChild("AmmoBalanced") ~= nil or _o8596:FindFirstChild("Ammo") ~= nil)
    end, GetPosition = function(_o8597)
        return _o8597.Position
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Ammo_Pickup_Color"].Color
        end}, true)
  end}, "WriteHere")
  Sections[_o8592]:ColorPicker({Name = "Health Pickup Color", Default = Color3.fromRGB(0, 255, 0), Callback = function(_o8598)
  end}, "WriteHere")
  Sections[_o8592]:ColorPicker({Name = "Ammo Pickup Color", Default = Color3.fromRGB(255, 255, 0), Callback = function(_o8599)
  end}, "WriteHere")
  Sections[_o8592]:Divider()
  Sections[_o8592]:Toggle({Name = "Enable Throwable ESP", KeybindEnabled = true, Default = false, Callback = function(_o8600)
    if not _o8600 then
      if Maid.ThrowableESP ~= nil then
        Maid.ThrowableESP.Disable()
      end
      Maid.ThrowableESP = nil
      return
    end
    Maid.ThrowableESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "Throwables", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Throwable_Color"].Color}, {ConfirmTarget = function(_o8601)
      return (_o8601:IsA("BasePart") or _o8601:IsA("Model")) and RivalsLibrary.ThrowableNames[_o8601.Name] == true
    end, GetPosition = function(_o8602)
        if _o8602:IsA("BasePart") then
          return _o8602.Position
        end
        local _o8603 = _o8602.PrimaryPart or _o8602:FindFirstChildWhichIsA("BasePart")
        return _o8603 and _o8603.Position
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Throwable_Color"].Color
        end}, true)
  end}, "WriteHere")
  Sections[_o8592]:ColorPicker({Name = "Throwable Color", Default = Color3.fromRGB(255, 80, 80), Callback = function(_o8604)
  end}, "WriteHere")
end
_o8318["Games/Rivals/Features/Player Spoofer.lua"] = function(...)
  local _o8605 = "Player Spoofer"
  Sections[_o8605]:Toggle({Name = "Enable Player Spoofer", KeybindEnabled = true, Default = false, Callback = function(_o8606)
    if not _o8606 then
      Utility:KillMaidInstance("PlayerSpoofer")
      Utility:KillMaidInstance("PlayerSpooferRestore")
      return
    end
    local _o8607, _o8608, _o8609, _o8610 = Utility:GetPlayer(), {}, {}, {}
    Utility:KillMaidInstance("PlayerSpooferRestore")
    Maid.PlayerSpooferRestore = function()
      for _o8611 in pairs(_o8608) do
        _o8607:SetAttribute(_o8611, _o8609[_o8611])
      end
    end
    Maid.PlayerSpoofer = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Player_Spoofer"].State do
        local _o8612 = NonomyLibrary:ReturnFeatures()
        local _o8613, _o8614 = _o8612["Spoofed_Fields"]:GetOptions(), {Winstreak = _o8612["Winstreak_Value"]:GetValue(), Level = _o8612["Level_Value"]:GetValue(), ["Ranked ELO"] = _o8612["Ranked_ELO_Value"]:GetValue(), ["Nametag Status"] = _o8612["Nametag_Status"]:GetSelected()}
        for _o8615, _o8616 in pairs(RivalsLibrary.SpooferAttributes) do
          local _o8617 = _o8607:GetAttribute(_o8616)
          if _o8608[_o8616] and _o8617 ~= _o8610[_o8616] then
            _o8609[_o8616] = _o8617
          end
          if _o8613[_o8615] then
            local _o8618 = _o8614[_o8615]
            if _o8618 == nil then
              _o8618 = RivalsLibrary.SpooferFixedValues[_o8615]
            end
            if not _o8608[_o8616] then
              _o8608[_o8616] = true
              _o8609[_o8616] = _o8617
            end
            if _o8617 ~= _o8618 then
              _o8607:SetAttribute(_o8616, _o8618)
            end
            _o8610[_o8616] = _o8618
          elseif _o8608[_o8616] then
            _o8607:SetAttribute(_o8616, _o8609[_o8616])
            _o8608[_o8616] = nil
            _o8609[_o8616] = nil
            _o8610[_o8616] = nil
          end
        end
        task.wait(_o8612["Spoof_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8605]:Slider({Name = "Winstreak Value", DisplayMethod = "Round", Minimum = 0, Maximum = 999, Default = 999, Callback = function(_o8619)
  end}, "WriteHere")
  Sections[_o8605]:Slider({Name = "Level Value", DisplayMethod = "Round", Minimum = 0, Maximum = 999, Default = 999, Callback = function(_o8620)
  end}, "WriteHere")
  Sections[_o8605]:Slider({Name = "Ranked ELO Value", DisplayMethod = "Round", Minimum = 0, Maximum = 9999, Default = 3600, Callback = function(_o8621)
  end}, "WriteHere")
  Sections[_o8605]:Slider({Name = "Spoof Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o8622)
  end}, "WriteHere")
  Sections[_o8605]:Dropdown({Name = "Spoofed Fields", Search = false, Multi = true, Required = false, Options = {"Winstreak", "Level", "Ranked ELO", "Nametag Status", "Influencer", "Roblox Employee", "Group Rank"}, Default = {"Influencer", "Roblox Employee"}, Callback = function(_o8623)
  end}, "WriteHere")
  Sections[_o8605]:Dropdown({Name = "Nametag Status", Search = false, Multi = false, Required = true, Options = {"Prime", "Contraband", "None"}, Default = 1, Callback = function(_o8624)
  end}, "WriteHere")
end
_o8318["Games/Rivals/Features/Ragebot.lua"] = function(...)
  local _o8625 = "Ragebot"
  Sections[_o8625]:Toggle({Name = "Enable Ragebot", KeybindEnabled = true, Default = false, Callback = function(_o8626)
    if not _o8626 then
      Utility:KillMaidInstance("Ragebot")
      Utility:KillMaidInstance("RagebotRestore")
      Utility:KillMaidInstance("RagebotGunHook")
      Utility:KillMaidInstance("RagebotMeleeHook")
      Utility:KillMaidInstance("RagebotState")
      Utility:KillMaidInstance("RagebotLine")
      Utility:KillMaidInstance("RagebotString")
      return
    end
    Utility:KillMaidInstance("Ragebot")
    Utility:KillMaidInstance("RagebotRestore")
    Utility:KillMaidInstance("RagebotGunHook")
    Utility:KillMaidInstance("RagebotMeleeHook")
    local _o8627 = {Shot = nil, RootPart = nil, RealCFrame = nil, RealVelocity = nil, Target = nil, TargetSince = 0, Engaged = 0, LastAttack = 0, LastEquip = 0, LinePosition = nil}
    Maid.RagebotState = _o8627
    Maid.RagebotString = AimbotLibrary.CreateString()
    Maid.RagebotLine = Services.RunService.RenderStepped:Connect(function()
      AimbotLibrary.RenderTargetLine(Maid.RagebotString, NonomyLibrary:ReturnFeatures()["Rage_Target_Line"].State and _o8627.LinePosition or nil)
    end)
    local function _o8628()
      if _o8627.RealCFrame and _o8627.RootPart and _o8627.RootPart.Parent then
        _o8627.RootPart.CFrame = _o8627.RealCFrame
        _o8627.RootPart.AssemblyLinearVelocity = _o8627.RealVelocity or Vector3.zero
      end
      _o8627.RealCFrame = nil
    end
    Services.RunService:UnbindFromRenderStep("NonomyRagebotRestore")
    Services.RunService:BindToRenderStep("NonomyRagebotRestore", Enum.RenderPriority.First.Value, _o8628)
    Maid.RagebotRestore = function()
      Services.RunService:UnbindFromRenderStep("NonomyRagebotRestore")
      _o8628()
    end
    local function _o8629(_o8630, _o8631, ...)
      local _o8632 = table.pack(pcall(_o8630, _o8631, ...))
      if not _o8632[1] then
        error(_o8632[2], 0)
      end
      local _o8633, _o8634 = _o8627.Shot, _o8632[4]
      if _o8633 and _o8632[2] == true and typeof(_o8634) == "table" and _o8631.ClientFighter and _o8631.ClientFighter.IsLocalPlayer and _o8633.Part.Parent then
        local _o8635 = _o8633.Eye or RivalsLibrary:DecodeShotPosition(_o8634[utf8.char(0)])
        if _o8635 then
          pcall(RivalsLibrary.BuildSilentShot, RivalsLibrary, _o8634, _o8635, _o8633.Part, _o8633.HitPoint, false, 0.070000000000000007)
          if _o8631.Info and _o8631.Info.Type == "Gun" then
            AimbotLibrary.ReportShot(_o8635, _o8633.HitPoint)
          end
        end
      end
      return table.unpack(_o8632, 2, _o8632.n)
    end
    local _o8636, _o8637 = RivalsLibrary:GetGunModule(), RivalsLibrary:GetMeleeModule()
    if _o8636 then
      Maid.RagebotGunHook = RivalsLibrary:HookFunction(_o8636, "StartShooting", _o8629)
    end
    if _o8637 then
      Maid.RagebotMeleeHook = RivalsLibrary:HookFunction(_o8637, "StartShooting", _o8629)
    end
    local function _o8638(_o8639)
      _o8627.Engaged = 0
      if not NonomyLibrary:ReturnFeatures()["Ragebot_Mode"]:IsSelected("Blatant") then
        return
      end
      local _o8640 = RivalsLibrary:GetHideCFrame(_o8627.RealCFrame, _o8639)
      if _o8640 then
        _o8627.RootPart.CFrame = _o8640
      end
    end
    Maid.Ragebot = Services.RunService.Heartbeat:Connect(function()
      local _o8641, _o8642 = NonomyLibrary:ReturnFeatures(), RivalsLibrary:GetLocalFighter()
      local _o8643 = _o8642 and _o8642.Entity
      local _o8644 = _o8643 and _o8643.RootPart
      _o8627.Shot = nil
      _o8627.LinePosition = nil
      if not _o8644 or not _o8644.Parent or not _o8643:IsAlive() then
        _o8627.Target = nil
        _o8627.Engaged = 0
        return
      end
      local _o8645, _o8646 = os.clock(), RivalsLibrary:GetWallWhitelist()
      _o8627.RootPart = _o8644
      _o8627.RealCFrame = _o8627.RealCFrame or _o8644.CFrame
      _o8627.RealVelocity = _o8644.AssemblyLinearVelocity
      local _o8647 = RivalsLibrary:FindItemSlot(_o8642, _o8641["Rage_Preferred_Weapon"]:GetSelected())
      local _o8648 = _o8647 and _o8642.Items and _o8642.Items[_o8647]
      if _o8648 and not _o8648.IsEquipped and _o8645 - _o8627.LastEquip > 0.5 then
        _o8627.LastEquip = _o8645
        RivalsLibrary:RunElevated(function()
          _o8642:EquipItem(_o8647)
        end)
      end
      local _o8649 = _o8642.EquippedItem
      local _o8650 = _o8649 and _o8649.Info
      if not _o8650 or _o8650.Type ~= "Gun" and _o8650.Type ~= "Melee" then
        return _o8638(_o8646)
      end
      local _o8651, _o8652 = _o8641["Ragebot_Mode"]:IsSelected("Blatant"), _o8641["Rage_Disengage_Health"]:GetValue()
      if _o8651 and _o8652 > 0 and _o8643.Humanoid and _o8643.Humanoid.Health <= _o8652 then
        return _o8638(_o8646)
      end
      local _o8653, _o8654, _o8655, _o8656, _o8657, _o8658, _o8659 = RivalsLibrary:GetShotEye(_o8643), _o8641["Rage_Prefer_Head"].State, RivalsLibrary:GetRageCandidates({From = _o8644.Position, MaxDistance = _o8641["Rage_Max_Distance"]:GetValue(), Priority = _o8641["Rage_Target_Priority"]:GetSelected(), TeamCheck = _o8641["Rage_Team_Check"].State, SkipInvincible = _o8641["Rage_Skip_Invincible_Targets"].State, AvoidDeflect = _o8641["Rage_Avoid_Deflecting_Katanas"].State, Ignored = _o8641["Rage_Ignored_Players"]:GetSelectedPlayers()}), nil, nil, nil, nil
      if _o8651 then
        _o8656 = _o8655[1]
        if _o8656 then
          local _o8660 = RivalsLibrary:GetRageHitboxes(_o8656.Character, _o8649, _o8654)
          _o8657 = _o8660[1]
          _o8658 = _o8657 and _o8657.Position
        end
      else
        local _o8661 = _o8641["Rage_Wallbang"].State and _o8641["Rage_Max_Origin_Shift"]:GetValue() or nil
        for _o8662, _o8663 in ipairs(_o8655) do
          _o8657, _o8658, _o8659 = RivalsLibrary:FindRageShot(_o8663, _o8649, _o8653, _o8654, _o8661, _o8646)
          if _o8657 then
            _o8656 = _o8663
            break
          end
        end
      end
      if not _o8656 or not _o8657 then
        _o8627.Target = nil
        return _o8638(_o8646)
      end
      if _o8656.Player ~= _o8627.Target then
        _o8627.Target = _o8656.Player
        _o8627.TargetSince = _o8645
        _o8627.Engaged = 0
      end
      AimbotLibrary.ReportCrosshairTarget(_o8657.Position)
      _o8627.LinePosition = _o8657.Position
      local _o8664 = _o8641["Rage_Bypass_Cooldown"].State
      local _o8665 = _o8664 and _o8645 - _o8627.LastAttack >= 1 / _o8641["Rage_Attack_Rate"]:GetValue() or not _o8664 and RivalsLibrary:IsItemReady(_o8649)
      if not _o8665 or not _o8651 and _o8645 - _o8627.TargetSince < _o8641["Rage_Reaction_Delay"]:GetValue() then
        return _o8638(_o8646)
      end
      if _o8651 then
        local _o8666 = RivalsLibrary:GetGlueCFrame(_o8656.Root, _o8657, _o8641["Rage_Glue_Position"]:GetSelected(), _o8641["Rage_Glue_Distance"]:GetValue(), _o8641["Rage_Glue_Height"]:GetValue(), _o8645, _o8641["Rage_Dodge_Melee_Holders"].State and RivalsLibrary:IsHoldingMelee(_o8656.Player), _o8646)
        _o8627.Engaged = _o8627.Engaged + 1
        _o8644.CFrame = _o8666
        _o8644.AssemblyLinearVelocity = Vector3.zero
        _o8659 = _o8666.Position + RivalsLibrary.RootEyeOffset
        if _o8627.Engaged <= _o8641["Rage_Settle_Frames"]:GetValue() then
          return
        end
      end
      _o8627.Shot = {Part = _o8657, HitPoint = _o8658, Eye = (_o8651 or _o8659 ~= _o8653) and _o8659 or nil}
      _o8627.Engaged = 0
      if _o8664 then
        RivalsLibrary:ClearItemCooldowns(_o8649)
      end
      _o8627.LastAttack = _o8645
      RivalsLibrary:RunElevated(function()
        _o8642:Input("StartShooting")
      end)
    end)
  end}, "WriteHere")
  Sections[_o8625]:CheckBox({Name = "Team Check", Default = true, Callback = function(_o8667)
  end}, "Rage_Team_Check")
  Sections[_o8625]:CheckBox({Name = "Skip Invincible Targets", Default = true, Callback = function(_o8668)
  end}, "Rage_Skip_Invincible_Targets")
  Sections[_o8625]:CheckBox({Name = "Avoid Deflecting Katanas", Default = true, Callback = function(_o8669)
  end}, "Rage_Avoid_Deflecting_Katanas")
  Sections[_o8625]:Slider({Name = "Max Distance", DisplayMethod = "Round", Minimum = 10, Maximum = 500, Default = 400, Callback = function(_o8670)
  end}, "Rage_Max_Distance")
  Sections[_o8625]:Dropdown({Name = "Ragebot Mode", Search = false, Multi = false, Required = true, Options = {"Auto Shoot", "Blatant"}, Default = 1, Callback = function(_o8671)
  end}, "Ragebot_Mode")
  Sections[_o8625]:Dropdown({Name = "Target Priority", Search = false, Multi = false, Required = true, Options = {"Distance", "Health"}, Default = 1, Callback = function(_o8672)
  end}, "Rage_Target_Priority")
  Sections[_o8625]:Dropdown({Name = "Preferred Weapon", Search = false, Multi = false, Required = true, Options = {"Current", "Primary", "Secondary", "Melee"}, Default = 1, Callback = function(_o8673)
  end}, "Rage_Preferred_Weapon")
  Sections[_o8625]:PlayerDropdown({Name = "Ignored Players", Search = true, Multi = true, Required = false, IncludeSelf = false, Callback = function(_o8674)
  end}, "Rage_Ignored_Players")
  Sections[_o8625]:Divider()
  Sections[_o8625]:CheckBox({Name = "Prefer Head", Default = true, Callback = function(_o8675)
  end}, "Rage_Prefer_Head")
  Sections[_o8625]:CheckBox({Name = "Wallbang", Default = false, Callback = function(_o8676)
  end}, "Rage_Wallbang")
  Sections[_o8625]:Slider({Name = "Max Origin Shift", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 30, Default = 4, Callback = function(_o8677)
  end}, "Rage_Max_Origin_Shift")
  Sections[_o8625]:Slider({Name = "Reaction Delay", DisplayMethod = "Hundredths", Minimum = 0, Maximum = 1, Default = 0, Callback = function(_o8678)
  end}, "Rage_Reaction_Delay")
  Sections[_o8625]:Divider()
  Sections[_o8625]:CheckBox({Name = "Bypass Cooldown", Default = false, Callback = function(_o8679)
  end}, "Rage_Bypass_Cooldown")
  Sections[_o8625]:Slider({Name = "Attack Rate", DisplayMethod = "Round", Minimum = 1, Maximum = 60, Default = 15, Callback = function(_o8680)
  end}, "Rage_Attack_Rate")
  Sections[_o8625]:Divider()
  Sections[_o8625]:CheckBox({Name = "Dodge Melee Holders", Default = true, Callback = function(_o8681)
  end}, "Rage_Dodge_Melee_Holders")
  Sections[_o8625]:Slider({Name = "Glue Distance", DisplayMethod = "Tenths", Minimum = 1, Maximum = 15, Default = 3, Callback = function(_o8682)
  end}, "Rage_Glue_Distance")
  Sections[_o8625]:Slider({Name = "Glue Height", DisplayMethod = "Tenths", Minimum = -3, Maximum = 10, Default = 1, Callback = function(_o8683)
  end}, "Rage_Glue_Height")
  Sections[_o8625]:Slider({Name = "Settle Frames", DisplayMethod = "Round", Minimum = 0, Maximum = 10, Default = 1, Callback = function(_o8684)
  end}, "Rage_Settle_Frames")
  Sections[_o8625]:Slider({Name = "Disengage Health", DisplayMethod = "Round", Minimum = 0, Maximum = 100, Default = 0, Callback = function(_o8685)
  end}, "Rage_Disengage_Health")
  Sections[_o8625]:Dropdown({Name = "Glue Position", Search = false, Multi = false, Required = true, Options = {"Behind", "Above", "Orbit", "Random"}, Default = 1, Callback = function(_o8686)
  end}, "Rage_Glue_Position")
  Sections[_o8625]:Divider()
  Sections[_o8625]:Button({Name = "Customize Target Line", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Rage_Customize_Target_Line")
  Sections[_o8625]:CheckBox({Name = "Target Line", Default = false, Callback = function(_o8687)
  end}, "Rage_Target_Line")
end
_o8318["Games/Rivals/Features/Silent Aim.lua"] = function(...)
  local _o8688 = "Silent Aim"
  Sections[_o8688]:Toggle({Name = "Enable Silent Aim", KeybindEnabled = true, Default = false, Callback = function(_o8689)
    if not _o8689 then
      Utility:KillMaidInstance("SilentAimHook")
      Utility:KillMaidInstance("SilentAimTracerHook")
      Utility:KillMaidInstance("SilentAimLoop")
      Utility:KillMaidInstance("SilentAimFieldCircle")
      Utility:KillMaidInstance("SilentAimString")
      return
    end
    local _o8690 = RivalsLibrary:GetGunModule()
    if not _o8690 then
      Utility:Notify(false, "Silent Aim could not find the gun module.")
      return
    end
    local _o8691, _o8692, _o8693, _o8694, _o8695, _o8696 = setmetatable({}, {__mode = "k"}), setmetatable({}, {__mode = "k"}), setmetatable({}, {__mode = "k"}), nil, nil, 0
    Maid.SilentAimString = AimbotLibrary.CreateString()
    Maid.SilentAimFieldCircle = ScreenLibrary.FOV.Create({Id = "SilentAim", Radius = NonomyLibrary:ReturnFeatures()["Silent_Field_Radius"]:GetValue(), Visible = false, FollowMouse = false, ZIndex = 10})
    Maid.SilentAimLoop = Services.RunService.RenderStepped:Connect(function()
      local _o8697, _o8698 = NonomyLibrary:ReturnFeatures(), os.clock()
      if _o8697["Silent_Prediction"].State then
        for _o8699, _o8700 in ipairs(Utility:GetAllPlayers()) do
          local _o8701 = _o8700.Character and _o8700.Character:FindFirstChild("HumanoidRootPart")
          if _o8701 then
            local _o8702 = _o8693[_o8700]
            if _o8692[_o8700] and _o8702 and _o8698 > _o8702 then
              _o8691[_o8700] = (_o8701.Position - _o8692[_o8700]) / (_o8698 - _o8702)
            end
            _o8692[_o8700] = _o8701.Position
            _o8693[_o8700] = _o8698
          end
        end
      end
      if _o8698 - _o8696 >= 0.050000000000000003 then
        _o8696 = _o8698
        _o8694, _o8695 = RivalsLibrary:FindSilentTarget({MaxDistance = _o8697["Silent_Max_Distance"]:GetValue(), FieldRadius = _o8697["Silent_Use_Field_Circle"].State and _o8697["Silent_Field_Radius"]:GetValue() or nil, TeamCheck = _o8697["Silent_Team_Check"].State, VisibilityCheck = _o8697["Silent_Visibility_Check"].State, AvoidDeflect = _o8697["Silent_Avoid_Deflecting_Katanas"].State, SkipInvincible = _o8697["Silent_Skip_Invincible_Targets"].State, IncludeRange = _o8697["Silent_Include_Range_Targets"].State, LimbChoice = _o8697["Silent_Limb_Choice"]:GetSelected(), TargetPriority = _o8697["Silent_Target_Priority"]:GetSelected(), StickyTarget = _o8694, StickyBonus = _o8697["Silent_Stickiness"]:GetValue()})
      end
      Maid.SilentAimFieldCircle.Edit({Visible = _o8697["Silent_Use_Field_Circle"].State, Radius = _o8697["Silent_Field_Radius"]:GetValue()})
      AimbotLibrary.ReportCrosshairTarget(_o8695 and _o8695.Position)
      AimbotLibrary.RenderTargetLine(Maid.SilentAimString, _o8697["Silent_Target_Line"].State and _o8695 and _o8695.Position or nil)
    end)
    local _o8703
    Utility:KillMaidInstance("SilentAimHook")
    Utility:KillMaidInstance("SilentAimTracerHook")
    Maid.SilentAimHook = RivalsLibrary:HookFunction(_o8690, "StartShooting", function(_o8704, _o8705, ...)
      if Maid.RagebotState and Maid.RagebotState.Shot then
        return _o8704(_o8705, ...)
      end
      local _o8706
      pcall(function()
        local _o8707, _o8708 = NonomyLibrary:ReturnFeatures(), RivalsLibrary:GetTargetCharacter(_o8694)
        if not _o8708 or not _o8695 or not _o8695.Parent or math.random(1, 100) > _o8707["Silent_Hit_Chance"]:GetValue() then
          return
        end
        local _o8709, _o8710 = Utility:GetCamera().CFrame.Position, RivalsLibrary:ResolveShotPart(_o8708, _o8695, _o8707["Silent_Multipoint_Visibility"].State, _o8707["Silent_Multipoint_Samples"]:GetValue(), _o8707["Silent_Torso_Fallback"].State, _o8707["Silent_Body_Mix_Chance"]:GetValue())
        local _o8711 = _o8710.Position
        if _o8707["Silent_Prediction"].State then
          _o8711 = _o8711 + RivalsLibrary:CalculatePredictiveLead(_o8708, _o8709, RivalsLibrary:ResolveTargetVelocity(_o8708, _o8691[_o8694]), Utility:GetPlayer():GetNetworkPing(), _o8707["Silent_Server_Processing_Delay"]:GetValue(), _o8707["Silent_Lead_Cap"]:GetValue(), _o8707["Silent_Projectile_Prediction"].State and _o8707["Silent_Projectile_Speed"]:GetValue() or nil)
        end
        _o8711 = RivalsLibrary:ApplyJitterCone(_o8711, _o8709, _o8710.Position, _o8707["Silent_Jitter_Cone"]:GetValue())
        _o8706 = {Part = _o8710, HitPoint = RivalsLibrary:GetShotHitPoint(_o8710, _o8711, _o8707["Silent_Randomize_Hit_Point"].State), RedirectTracers = _o8707["Silent_Redirect_Tracers"].State, WallbangShift = _o8707["Silent_Wallbang"].State and _o8707["Silent_Max_Origin_Shift"]:GetValue() or nil}
      end)
      _o8703 = _o8706
      local _o8712 = table.pack(pcall(_o8704, _o8705, ...))
      _o8703 = nil
      if not _o8712[1] then
        error(_o8712[2], 0)
      end
      if _o8706 and _o8712[2] and typeof(_o8712[4]) == "table" then
        pcall(function()
          local _o8713 = _o8712[4]
          local _o8714 = RivalsLibrary:DecodeShotPosition(_o8713[utf8.char(0)])
          if _o8714 then
            if _o8706.WallbangShift then
              _o8714 = RivalsLibrary:FindWallbangOrigin(_o8714, _o8706.HitPoint, _o8706.WallbangShift) or _o8714
            end
            RivalsLibrary:BuildSilentShot(_o8713, _o8714, _o8706.Part, _o8706.HitPoint, false, 0.070000000000000007)
            AimbotLibrary.ReportShot(_o8714, _o8706.HitPoint)
          end
        end)
      end
      return table.unpack(_o8712, 2, _o8712.n)
    end)
    Maid.SilentAimTracerHook = RivalsLibrary:HookFunction(_o8690, "_LocalTracers", function(_o8715, _o8716, ...)
      local _o8717 = _o8703
      if not _o8717 or not _o8717.RedirectTracers then
        return _o8715(_o8716, ...)
      end
      local _o8718 = {}
      for _o8719 = 1, _o8716.Info.ShootPellets or 1 do
        table.insert(_o8718, {Position = _o8717.HitPoint})
      end
      table.insert(_o8716._local_tracers, _o8718)
      task.delay(1, function()
        local _o8720 = table.find(_o8716._local_tracers, _o8718)
        if _o8720 then
          table.remove(_o8716._local_tracers, _o8720)
        end
      end)
      _o8716:_Tracers({IsEnemy = false, IsLocal = true, RaycastResults = _o8718})
    end)
  end}, "WriteHere")
  Sections[_o8688]:CheckBox({Name = "Team Check", Default = true, Callback = function(_o8721)
  end}, "Silent_Team_Check")
  Sections[_o8688]:CheckBox({Name = "Visibility Check", Default = false, Callback = function(_o8722)
  end}, "Silent_Visibility_Check")
  Sections[_o8688]:CheckBox({Name = "Avoid Deflecting Katanas", Default = true, Callback = function(_o8723)
  end}, "Silent_Avoid_Deflecting_Katanas")
  Sections[_o8688]:CheckBox({Name = "Skip Invincible Targets", Default = true, Callback = function(_o8724)
  end}, "Silent_Skip_Invincible_Targets")
  Sections[_o8688]:CheckBox({Name = "Include Range Targets", Default = true, Callback = function(_o8725)
  end}, "Silent_Include_Range_Targets")
  Sections[_o8688]:Slider({Name = "Hit Chance", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 100, Callback = function(_o8726)
  end}, "Silent_Hit_Chance")
  Sections[_o8688]:Slider({Name = "Max Distance", DisplayMethod = "Round", Minimum = 0, Maximum = 5000, Default = 1200, Callback = function(_o8727)
  end}, "Silent_Max_Distance")
  Sections[_o8688]:Slider({Name = "Stickiness", DisplayMethod = "Hundredths", Minimum = 0, Maximum = 0.5, Default = 0.050000000000000003, Callback = function(_o8728)
  end}, "Silent_Stickiness")
  Sections[_o8688]:Dropdown({Name = "Target Priority", Search = false, Multi = false, Required = true, Options = {"Crosshair", "Distance", "Health"}, Default = 1, Callback = function(_o8729)
  end}, "Silent_Target_Priority")
  Sections[_o8688]:Dropdown({Name = "Limb Choice", Search = false, Multi = false, Required = true, Options = {"Head", "Torso", "Closest"}, Default = 1, Callback = function(_o8730)
  end}, "Silent_Limb_Choice")
  Sections[_o8688]:Divider()
  Sections[_o8688]:CheckBox({Name = "Prediction", Default = true, Callback = function(_o8731)
  end}, "Silent_Prediction")
  Sections[_o8688]:CheckBox({Name = "Projectile Prediction", Default = false, Callback = function(_o8732)
  end}, "Silent_Projectile_Prediction")
  Sections[_o8688]:Slider({Name = "Lead Cap", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 15, Callback = function(_o8733)
  end}, "Silent_Lead_Cap")
  Sections[_o8688]:Slider({Name = "Server Processing Delay", DisplayMethod = "Round", Minimum = 0, Maximum = 200, Default = 30, Suffix = "ms", Callback = function(_o8734)
  end}, "Silent_Server_Processing_Delay")
  Sections[_o8688]:Slider({Name = "Projectile Speed", DisplayMethod = "Round", Minimum = 50, Maximum = 2000, Default = 300, Callback = function(_o8735)
  end}, "Silent_Projectile_Speed")
  Sections[_o8688]:Divider()
  Sections[_o8688]:CheckBox({Name = "Multipoint Visibility", Default = false, Callback = function(_o8736)
  end}, "Silent_Multipoint_Visibility")
  Sections[_o8688]:CheckBox({Name = "Torso Fallback", Default = false, Callback = function(_o8737)
  end}, "Silent_Torso_Fallback")
  Sections[_o8688]:Slider({Name = "Multipoint Samples", DisplayMethod = "Round", Minimum = 1, Maximum = 12, Default = 5, Callback = function(_o8738)
  end}, "Silent_Multipoint_Samples")
  Sections[_o8688]:Divider()
  Sections[_o8688]:CheckBox({Name = "Wallbang", Default = false, Callback = function(_o8739)
  end}, "Silent_Wallbang")
  Sections[_o8688]:Slider({Name = "Max Origin Shift", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 30, Default = 4, Callback = function(_o8740)
  end}, "Silent_Max_Origin_Shift")
  Sections[_o8688]:Divider()
  Sections[_o8688]:CheckBox({Name = "Randomize Hit Point", Default = true, Callback = function(_o8741)
  end}, "Silent_Randomize_Hit_Point")
  Sections[_o8688]:Slider({Name = "Jitter Cone", DisplayMethod = "Tenths", Minimum = 0, Maximum = 10, Default = 1.5, Callback = function(_o8742)
  end}, "Silent_Jitter_Cone")
  Sections[_o8688]:Slider({Name = "Body Mix Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 0, Callback = function(_o8743)
  end}, "Silent_Body_Mix_Chance")
  Sections[_o8688]:Divider()
  Sections[_o8688]:Button({Name = "Customize Field Circle", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Silent_Customize_Field_Circle")
  Sections[_o8688]:CheckBox({Name = "Use Field Circle", Default = false, Callback = function(_o8744)
  end}, "Silent_Use_Field_Circle")
  Sections[_o8688]:Slider({Name = "Field Radius", DisplayMethod = "Round", Minimum = 1, Maximum = 1500, Default = 250, Callback = function(_o8745)
  end}, "Silent_Field_Radius")
  Sections[_o8688]:Divider()
  Sections[_o8688]:Button({Name = "Customize Target Line", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Silent_Customize_Target_Line")
  Sections[_o8688]:CheckBox({Name = "Target Line", Default = false, Callback = function(_o8746)
  end}, "Silent_Target_Line")
  Sections[_o8688]:CheckBox({Name = "Redirect Tracers", Default = true, Callback = function(_o8747)
  end}, "Silent_Redirect_Tracers")
end
_o8318["Games/Rivals/Features/Third Person.lua"] = function(...)
  local _o8748 = "Third Person"
  Sections[_o8748]:Toggle({Name = "Enable Third Person", KeybindEnabled = true, Default = false, Callback = function(_o8749)
    if not _o8749 then
      Utility:KillMaidInstance("ThirdPerson")
      Utility:KillMaidInstance("ThirdPersonRestore")
      return
    end
    local _o8750 = RivalsLibrary:GetController("CameraController")
    local _o8751 = _o8750 and _o8750.CameraState
    if not _o8751 or type(_o8750.SetThirdPersonOverride) ~= "function" then
      Utility:Notify(false, "Third Person could not find the camera controller.")
      return
    end
    local _o8752 = _o8751.States
    local _o8753, _o8754 = {["Over Shoulder"] = _o8752.ThirdPerson, ["Mirrored Shoulder"] = _o8752.ThirdPersonMirrored, ["Free Mouse"] = _o8752.ThirdPersonUnlockedMouse}, nil
    Utility:KillMaidInstance("ThirdPersonRestore")
    Maid.ThirdPersonRestore = function()
      local _o8755 = RivalsLibrary:GetLocalFighter()
      local _o8756, _o8757 = pcall(function()
        return _o8755 and _o8755:Get("ThirdPersonOverride")
      end)
      pcall(_o8750.SetThirdPersonOverride, _o8750, _o8756 and _o8757 or nil)
      if not _o8750:HasThirdPersonAccess() then
        pcall(_o8751._SetPOVState, _o8751, _o8752.FirstPerson)
      end
    end
    Maid.ThirdPerson = Services.RunService.RenderStepped:Connect(function()
      local _o8758 = NonomyLibrary:ReturnFeatures()
      local _o8759 = _o8758["Third_Person_Mode"]:GetSelected()
      local _o8760 = _o8753[_o8759] or _o8752.ThirdPerson
      if rawget(_o8750, "_third_person_override") ~= true then
        _o8750:SetThirdPersonOverride(true)
      end
      if _o8759 ~= _o8754 or _o8758["Lock_Third_Person"].State and _o8751._pov_state == _o8752.FirstPerson then
        _o8754 = _o8759
        _o8751:_SetPOVState(_o8760)
      end
      if _o8758["Use_Custom_Offset"].State and _o8751._pov_state ~= _o8752.FirstPerson and _o8750._pov_spring then
        local _o8761 = _o8758["Horizontal_Offset"]:GetValue()
        if _o8751._pov_state == _o8752.ThirdPersonMirrored then
          _o8761 = -_o8761
        end
        _o8750._pov_spring.Target = Vector3.new(_o8761, _o8758["Vertical_Offset"]:GetValue(), _o8758["Third_Person_Distance"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8748]:CheckBox({Name = "Lock Third Person", Default = true, Callback = function(_o8762)
  end}, "WriteHere")
  Sections[_o8748]:Dropdown({Name = "Third Person Mode", Search = false, Multi = false, Required = true, Options = {"Over Shoulder", "Mirrored Shoulder", "Free Mouse"}, Default = 1, Callback = function(_o8763)
  end}, "WriteHere")
  Sections[_o8748]:Divider()
  Sections[_o8748]:CheckBox({Name = "Use Custom Offset", Default = false, Callback = function(_o8764)
  end}, "WriteHere")
  Sections[_o8748]:Slider({Name = "Third Person Distance", DisplayMethod = "Tenths", Minimum = 2, Maximum = 30, Default = 7.5, Callback = function(_o8765)
  end}, "WriteHere")
  Sections[_o8748]:Slider({Name = "Horizontal Offset", DisplayMethod = "Tenths", Minimum = -10, Maximum = 10, Default = 3, Callback = function(_o8766)
  end}, "WriteHere")
  Sections[_o8748]:Slider({Name = "Vertical Offset", DisplayMethod = "Tenths", Minimum = -5, Maximum = 10, Default = 1.5, Callback = function(_o8767)
  end}, "WriteHere")
end
_o8318["Games/Rivals/Features/Unlock All.lua"] = function(...)
  local _o8768 = "Unlock All"
  Sections[_o8768]:Toggle({Name = "Enable Unlock All", KeybindEnabled = true, Default = false, Callback = function(_o8769)
    if not _o8769 then
      Utility:KillMaidInstance("UnlockAllHooks")
      Utility:KillMaidInstance("UnlockAllCosmetics")
      return
    end
    Utility:KillMaidInstance("UnlockAllHooks")
    Utility:KillMaidInstance("UnlockAllCosmetics")
    local _o8770 = RivalsLibrary:GetController("PlayerDataController")
    local _o8771 = _o8770 and rawget(_o8770, "CurrentData")
    local _o8772, _o8773 = _o8771 and rawget(_o8771, "Data"), RivalsLibrary:BuildUnlockedInventory()
    if not _o8772 or not _o8773 then
      Utility:Notify(false, "Unlock All could not find your player data.")
      return
    end
    local _o8774, _o8775, _o8776, _o8777, _o8778 = RivalsLibrary:LoadSavedSelections(), setmetatable({}, {__mode = "k"}), {}, RivalsLibrary:GetClientModule("ClientReplicatedClasses", "ClientFighter", "ClientItem"), RivalsLibrary:GetSharedModule("PlayerDataUtility")
    Maid.UnlockAllCosmetics = function()
      RivalsLibrary:RestoreWeaponCosmetics(_o8775)
    end
    _o8771.Data = setmetatable({}, {__index = function(_o8779, _o8780)
      if _o8780 == "CosmeticInventory" then
        return _o8773
      end
      return _o8772[_o8780]
    end, __newindex = function(_o8781, _o8782, _o8783)
        _o8772[_o8782] = _o8783
      end})
    table.insert(_o8776, function()
      _o8771.Data = _o8772
    end)
    local _o8784 = RivalsLibrary:GetEquipmentInterface()
    if _o8784 then
      table.insert(_o8776, RivalsLibrary:HookFunction(_o8784, "SelectCosmetic", function(_o8785, _o8786, _o8787, ...)
        local _o8788 = _o8786.SelectedWeapon
        if _o8787 ~= nil and _o8787 ~= "RANDOM_COSMETIC" and RivalsLibrary:RecordCosmeticSelection(_o8774, _o8788, _o8786.CustomizingType, _o8787 ~= "NONE_COSMETIC" and _o8787 or nil) then
          RivalsLibrary:WriteSavedSelections(_o8774)
          task.spawn(RivalsLibrary.ApplyWeaponCosmetics, RivalsLibrary, _o8788, _o8774[_o8788], _o8775)
        end
        return _o8785(_o8786, _o8787, ...)
      end))
    end
    if _o8777 then
      table.insert(_o8776, RivalsLibrary:HookFunction(_o8777, "new", function(_o8789, ...)
        local _o8790 = _o8789(...)
        if _o8790 and _o8790.Name and _o8774[_o8790.Name] then
          task.defer(function()
            if RivalsLibrary:FindWeaponItem(_o8790.Name) == _o8790 then
              RivalsLibrary:ApplyWeaponCosmetics(_o8790.Name, _o8774[_o8790.Name], _o8775)
            end
          end)
        end
        return _o8790
      end))
    end
    if _o8778 then
      table.insert(_o8776, RivalsLibrary:HookFunction(_o8778, "GetWeaponData", function(_o8791, _o8792, _o8793, _o8794, ...)
        local _o8795, _o8796 = _o8791(_o8792, _o8793, _o8794, ...)
        RivalsLibrary:ApplySelectionToWeaponData(_o8795, _o8774[_o8794])
        return _o8795, _o8796
      end))
    end
    Maid.UnlockAllHooks = function()
      for _o8797, _o8798 in ipairs(_o8776) do
        _o8798()
      end
    end
    for _o8799, _o8800 in pairs(_o8774) do
      task.spawn(RivalsLibrary.ApplyWeaponCosmetics, RivalsLibrary, _o8799, _o8800, _o8775)
    end
  end}, "WriteHere")
  Sections[_o8768]:Divider()
  Sections[_o8768]:Toggle({Name = "Enable Skinned Tripmines", KeybindEnabled = true, Default = false, Callback = function(_o8801)
    if not _o8801 then
      Utility:KillMaidInstance("TripmineAdded")
      Utility:KillMaidInstance("TripmineRemoved")
      Utility:KillMaidInstance("TripmineRestore")
      return
    end
    local _o8802 = {}
    Utility:KillMaidInstance("TripmineRestore")
    Maid.TripmineRestore = function()
      for _o8803, _o8804 in pairs(_o8802) do
        RivalsLibrary:RestoreWorldTripmine(_o8804)
        _o8802[_o8803] = nil
      end
    end
    Maid.TripmineAdded = Services.CollectionService:GetInstanceAddedSignal("SubspaceTripmine"):Connect(function(_o8805)
      local _o8806 = RivalsLibrary:LoadSavedSelections()["Subspace Tripmine"]
      _o8802[_o8805] = RivalsLibrary:ApplyWorldTripmine(_o8805, _o8806 and _o8806.Skin)
    end)
    Maid.TripmineRemoved = Services.CollectionService:GetInstanceRemovedSignal("SubspaceTripmine"):Connect(function(_o8807)
      RivalsLibrary:RestoreWorldTripmine(_o8802[_o8807])
      _o8802[_o8807] = nil
    end)
    task.spawn(function()
      local _o8808 = RivalsLibrary:LoadSavedSelections()["Subspace Tripmine"]
      for _o8809, _o8810 in ipairs(Services.CollectionService:GetTagged("SubspaceTripmine")) do
        _o8802[_o8810] = RivalsLibrary:ApplyWorldTripmine(_o8810, _o8808 and _o8808.Skin)
      end
    end)
  end}, "WriteHere")
end
_o8318["Games/Rivals/Features/Utility Cheats.lua"] = function(...)
  local _o8811 = "Utility Cheats"
  Sections[_o8811]:Toggle({Name = "Enable Utility Cooldown Change", KeybindEnabled = true, Default = false, Callback = function(_o8812)
    if not _o8812 then
      Utility:KillMaidInstance("UtilityCooldownChange")
      Utility:KillMaidInstance("UtilityCooldownRestore")
      return
    end
    local _o8813 = setmetatable({}, {__mode = "k"})
    Utility:KillMaidInstance("UtilityCooldownRestore")
    Maid.UtilityCooldownRestore = function()
      for _o8814, _o8815 in pairs(_o8813) do
        RivalsLibrary:RestoreInfoFields(_o8814, _o8815)
      end
    end
    Maid.UtilityCooldownChange = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Utility_Cooldown_Change"].State do
        local _o8816 = NonomyLibrary:ReturnFeatures()
        local _o8817 = _o8816["Utility_Cooldown_Type"]:IsSelected("No Utility Cooldown") and 0 or 1 - _o8816["Reduced_Utility_Cooldown_Amount"]:GetValue() / 100
        for _o8818, _o8819 in pairs(RivalsLibrary:GetFighterItems(RivalsLibrary:GetLocalFighter()) or {}) do
          local _o8820 = _o8819.Info
          if _o8820 then
            RivalsLibrary:ApplyScaledFields(_o8820, RivalsLibrary.UtilityCooldownFields, _o8817, _o8813)
            RivalsLibrary:ApplyScaledFields(_o8820, RivalsLibrary.UtilityItemCooldownFields[_o8819.Name], _o8817, _o8813)
          end
        end
        task.wait(_o8816["Utility_Refresh_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8811]:Slider({Name = "Reduced Utility Cooldown Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 75, Callback = function(_o8821)
  end}, "WriteHere")
  Sections[_o8811]:Slider({Name = "Utility Refresh Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o8822)
  end}, "WriteHere")
  Sections[_o8811]:Dropdown({Name = "Utility Cooldown Type", Search = false, Multi = false, Required = true, Options = {"No Utility Cooldown", "Reduced Utility Cooldown"}, Default = 2, Callback = function(_o8823)
  end}, "WriteHere")
  Sections[_o8811]:Divider()
  Sections[_o8811]:Toggle({Name = "Enable Utility Speed Change", KeybindEnabled = true, Default = false, Callback = function(_o8824)
    if not _o8824 then
      Utility:KillMaidInstance("UtilitySpeedChange")
      Utility:KillMaidInstance("UtilitySpeedRestore")
      Utility:KillMaidInstance("UtilityMaulHook")
      Utility:KillMaidInstance("UtilitySlamDrive")
      return
    end
    local _o8825 = setmetatable({}, {__mode = "k"})
    Utility:KillMaidInstance("UtilitySpeedRestore")
    Utility:KillMaidInstance("UtilityMaulHook")
    Maid.UtilitySpeedRestore = function()
      for _o8826, _o8827 in pairs(_o8825) do
        RivalsLibrary:RestoreInfoFields(_o8826, _o8827)
      end
    end
    local _o8828 = RivalsLibrary:GetClientModule("Items", "Maul")
    if _o8828 then
      Maid.UtilityMaulHook = RivalsLibrary:HookFunction(_o8828, "StartAiming", function(_o8829, _o8830, ...)
        local _o8831 = NonomyLibrary:ReturnFeatures()
        local _o8832, _o8833, _o8834 = 1 + _o8831["Leap_Power_Boost"]:GetValue() / 100, 1 + _o8831["Slam_Speed_Boost"]:GetValue() / 100, _o8830.ClientFighter and _o8830.ClientFighter.Entity
        local _o8835 = _o8834 and _o8832 ~= 1 and rawget(_o8834, "AirborneTrigger") == nil
        if _o8835 then
          local _o8836 = _o8834.AirborneTrigger
          rawset(_o8834, "AirborneTrigger", function(_o8837, _o8838, ...)
            return _o8836(_o8837, _o8838 * _o8832, ...)
          end)
        end
        local _o8839 = table.pack(pcall(_o8829, _o8830, ...))
        if _o8835 then
          rawset(_o8834, "AirborneTrigger", nil)
        end
        if not _o8839[1] then
          error(_o8839[2], 0)
        end
        local _o8840 = _o8834 and _o8834.RootPart
        if _o8839[2] and _o8839[4] == true and _o8840 and _o8833 ~= 1 then
          local _o8841 = _o8840.Velocity.Y * _o8833
          Maid.UtilitySlamDrive = Services.RunService.Heartbeat:Connect(function()
            if not _o8830._is_slamming or not _o8840.Parent then
              Utility:KillMaidInstance("UtilitySlamDrive")
              return
            end
            local _o8842 = _o8840.Velocity
            if _o8842.Y > _o8841 then
              _o8840.Velocity = Vector3.new(_o8842.X, _o8841, _o8842.Z)
            end
          end)
        end
        return table.unpack(_o8839, 2, _o8839.n)
      end)
    end
    Maid.UtilitySpeedChange = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Utility_Speed_Change"].State do
        local _o8843 = NonomyLibrary:ReturnFeatures()
        local _o8844 = 1 + _o8843["Dash_Speed_Boost"]:GetValue() / 100
        for _o8845, _o8846 in pairs(RivalsLibrary:GetFighterItems(RivalsLibrary:GetLocalFighter()) or {}) do
          local _o8847 = _o8846.Info
          if _o8847 then
            RivalsLibrary:ApplyScaledFields(_o8847, {"DashSpeed"}, _o8844, _o8825)
          end
        end
        task.wait(_o8843["Speed_Refresh_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8811]:Slider({Name = "Dash Speed Boost", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 50, Callback = function(_o8848)
  end}, "WriteHere")
  Sections[_o8811]:Slider({Name = "Slam Speed Boost", DisplayMethod = "Percent", Minimum = 0, Maximum = 200, Default = 100, Callback = function(_o8849)
  end}, "WriteHere")
  Sections[_o8811]:Slider({Name = "Leap Power Boost", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 50, Callback = function(_o8850)
  end}, "WriteHere")
  Sections[_o8811]:Slider({Name = "Speed Refresh Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o8851)
  end}, "WriteHere")
end
_o8318["Games/Rivals/Features/Weapon Modifications.lua"] = function(...)
  local _o8852 = "Weapon Modifications"
  Sections[_o8852]:Toggle({Name = "Enable Fire Rate Change", KeybindEnabled = true, Default = false, Callback = function(_o8853)
    Utility:KillMaidInstance("FireRateChange")
    if not _o8853 then
      return
    end
    local _o8854, _o8855 = {{Module = RivalsLibrary:GetGunModule(), Fields = RivalsLibrary.CooldownFields.Gun}, {Module = RivalsLibrary:GetMeleeModule(), Fields = RivalsLibrary.CooldownFields.Melee}, {Module = RivalsLibrary:GetGunbladeModule(), Fields = RivalsLibrary.CooldownFields.Gunblade, BladeOnly = true}}, {}
    for _o8856, _o8857 in ipairs(_o8854) do
      if _o8857.Module then
        table.insert(_o8855, RivalsLibrary:HookFunction(_o8857.Module, "StartShooting", function(_o8858, _o8859, ...)
          local _o8860 = _o8859.Info
          if not _o8860 or _o8857.BladeOnly and not (_o8859.Get and _o8859:Get("Mode") == "Blade") then
            return _o8858(_o8859, ...)
          end
          local _o8861 = math.clamp(NonomyLibrary:ReturnFeatures()["Fire_Rate_Boost"]:GetValue(), 0, 85)
          local _o8862, _o8863 = RivalsLibrary:ScaleInfoFields(_o8860, _o8857.Fields, 1 / (1 + _o8861 / 100), 0.001), table.pack(pcall(_o8858, _o8859, ...))
          RivalsLibrary:RestoreInfoFields(_o8860, _o8862)
          return table.unpack(_o8863, 2, _o8863.n)
        end))
      end
    end
    Maid.FireRateChange = function()
      for _o8864, _o8865 in ipairs(_o8855) do
        _o8865()
      end
    end
  end}, "WriteHere")
  Sections[_o8852]:Slider({Name = "Fire Rate Boost", DisplayMethod = "Percent", Minimum = 0, Maximum = 85, Default = 85, Callback = function(_o8866)
  end}, "WriteHere")
  Sections[_o8852]:Divider()
  Sections[_o8852]:Toggle({Name = "Enable Reload Speed Change", KeybindEnabled = true, Default = false, Callback = function(_o8867)
    Utility:KillMaidInstance("ReloadSpeedChange")
    if not _o8867 then
      return
    end
    local _o8868 = RivalsLibrary:GetGunModule()
    if not _o8868 then
      return
    end
    Maid.ReloadSpeedChange = RivalsLibrary:HookFunction(_o8868, "StartReloading", function(_o8869, _o8870, ...)
      local _o8871 = _o8870.Info
      if not _o8871 then
        return _o8869(_o8870, ...)
      end
      local _o8872 = math.clamp(NonomyLibrary:ReturnFeatures()["Reload_Speed_Boost"]:GetValue(), 0, 20)
      local _o8873, _o8874 = RivalsLibrary:ScaleReload(_o8870, _o8871, 1 - _o8872 / 100), table.pack(pcall(_o8869, _o8870, ...))
      RivalsLibrary:RestoreReload(_o8873)
      return table.unpack(_o8874, 2, _o8874.n)
    end)
  end}, "WriteHere")
  Sections[_o8852]:Slider({Name = "Reload Speed Boost", DisplayMethod = "Percent", Minimum = 0, Maximum = 20, Default = 20, Callback = function(_o8875)
  end}, "WriteHere")
  Sections[_o8852]:Divider()
  Sections[_o8852]:Toggle({Name = "Enable Recoil Change", KeybindEnabled = true, Default = false, Callback = function(_o8876)
    Utility:KillMaidInstance("RecoilChange")
    if not _o8876 then
      return
    end
    local _o8877 = RivalsLibrary:GetGunModule()
    if not _o8877 then
      return
    end
    Maid.RecoilChange = RivalsLibrary:HookFunction(_o8877, "_Recoil", function(_o8878, _o8879, _o8880, ...)
      local _o8881 = NonomyLibrary:ReturnFeatures()
      if _o8881["Recoil_Type"]:IsSelected("No Recoil") then
        return
      end
      local _o8882 = (_o8880 or 1) * (1 - _o8881["Reduced_Recoil_Amount"]:GetValue() / 100)
      if _o8882 <= 0.001 then
        return
      end
      return _o8878(_o8879, _o8882, ...)
    end)
  end}, "WriteHere")
  Sections[_o8852]:Slider({Name = "Reduced Recoil Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o8883)
  end}, "WriteHere")
  Sections[_o8852]:Dropdown({Name = "Recoil Type", Search = false, Multi = false, Required = true, Options = {"No Recoil", "Reduced Recoil"}, Default = 1, Callback = function(_o8884)
  end}, "WriteHere")
  Sections[_o8852]:Divider()
  Sections[_o8852]:Toggle({Name = "Enable Aim Speed Change", KeybindEnabled = true, Default = false, Callback = function(_o8885)
    Utility:KillMaidInstance("AimSpeedChange")
    if not _o8885 then
      return
    end
    local _o8886 = RivalsLibrary:GetGunModule()
    if not _o8886 then
      return
    end
    Maid.AimSpeedChange = RivalsLibrary:HookFunction(_o8886, "GetAimSpeed", function(_o8887, _o8888, ...)
      local _o8889 = math.clamp(NonomyLibrary:ReturnFeatures()["Aim_Speed_Boost"]:GetValue(), 0, 85)
      return math.max(1, _o8887(_o8888, ...) * (1 + _o8889 / 100))
    end)
  end}, "WriteHere")
  Sections[_o8852]:Slider({Name = "Aim Speed Boost", DisplayMethod = "Percent", Minimum = 0, Maximum = 85, Default = 85, Callback = function(_o8890)
  end}, "WriteHere")
  Sections[_o8852]:Divider()
  Sections[_o8852]:Toggle({Name = "Enable Equip Speed Change", KeybindEnabled = true, Default = false, Callback = function(_o8891)
    Utility:KillMaidInstance("EquipSpeedChange")
    if not _o8891 then
      return
    end
    local _o8892 = RivalsLibrary:GetGunModule()
    if not _o8892 then
      return
    end
    Maid.EquipSpeedChange = RivalsLibrary:HookFunction(_o8892, "Equip", function(_o8893, _o8894, ...)
      local _o8895 = table.pack(pcall(_o8893, _o8894, ...))
      if _o8894._equip_cooldown then
        local _o8896, _o8897 = math.clamp(NonomyLibrary:ReturnFeatures()["Equip_Speed_Boost"]:GetValue(), 0, 80), tick()
        _o8894._equip_cooldown = _o8897 + math.max(_o8894._equip_cooldown - _o8897, 0) / (1 + _o8896 / 100)
      end
      return table.unpack(_o8895, 2, _o8895.n)
    end)
  end}, "WriteHere")
  Sections[_o8852]:Slider({Name = "Equip Speed Boost", DisplayMethod = "Percent", Minimum = 0, Maximum = 80, Default = 80, Callback = function(_o8898)
  end}, "WriteHere")
  Sections[_o8852]:Divider()
  Sections[_o8852]:Toggle({Name = "Enable Automatic Weapons", KeybindEnabled = true, Default = false, Callback = function(_o8899)
    if not _o8899 then
      Utility:KillMaidInstance("AutomaticWeapons")
      Utility:KillMaidInstance("AutomaticWeaponsRestore")
      return
    end
    local _o8900 = setmetatable({}, {__mode = "k"})
    Utility:KillMaidInstance("AutomaticWeaponsRestore")
    Maid.AutomaticWeaponsRestore = function()
      for _o8901, _o8902 in pairs(_o8900) do
        _o8901.InputSpammingEnabled = _o8902
      end
    end
    Maid.AutomaticWeapons = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Automatic_Weapons"].State do
        for _o8903, _o8904 in pairs(RivalsLibrary:GetFighterItems(RivalsLibrary:GetLocalFighter()) or {}) do
          local _o8905 = _o8904.Info
          if _o8905 and not _o8900[_o8905] and _o8905.InputSpammingEnabled then
            local _o8906 = table.clone(_o8905.InputSpammingEnabled)
            _o8900[_o8905] = _o8905.InputSpammingEnabled
            _o8906.StartShooting = 0
            _o8906.StartReloading = 0
            _o8905.InputSpammingEnabled = _o8906
          end
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Automatic_Refresh_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8852]:Slider({Name = "Automatic Refresh Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o8907)
  end}, "WriteHere")
end
_o8318["Games/Rivals/Library/RivalsLibrary.lua"] = function(...)
  local _o8908, _o8909, _o8910 = {}, {}, setmetatable({}, {__mode = "k"})
  _o8908.LobbyEnvironment = "\223\191"
  _o8908.ThrowableNames = {["Throwable - Grenade"] = true, ["Throwable - Flashbang"] = true, ["Throwable - Molotov"] = true, ["Throwable - Smoke"] = true, ["Smoke Grenade"] = true, ["Satchel"] = true, ["SubspaceTripmineHitbox"] = true, ["Flare Gun"] = true}
  _o8908.ProjectileWeapons = {["Grenade Launcher"] = true, ["Slingshot"] = true, ["Flare Gun"] = true, ["Daggers"] = true, ["Scepter"] = true, ["Freeze Ray"] = true, ["Paintball Gun"] = true, ["RPG"] = true, ["Bow"] = true}
  _o8908.ControlsMap = {Desktop = "MouseKeyboard", Mobile = "Touch", Console = "Gamepad", VR = "VR"}
  _o8908.SpooferAttributes = {Winstreak = "StatisticDuelsWinStreak", Level = "Level", ["Ranked ELO"] = "DisplayELO", ["Nametag Status"] = "PlayerStatus", Influencer = "IsInfluencer", ["Roblox Employee"] = "IsRobloxEmployee", ["Group Rank"] = "GroupRank"}
  _o8908.SpooferFixedValues = {Influencer = true, ["Roblox Employee"] = true, ["Group Rank"] = 255}
  _o8908.IdentityStatParents = {Streak = true, Level = true, Leaderstat = true}
  _o8908.CooldownFields = {Gun = {"ShootCooldown", "ShootBurstCooldown", "QuickShotCooldown"}, Melee = {"AttackCooldown"}, Gunblade = {"BladeCooldown"}}
  _o8908.RageHitboxes = {Regular = {Head = "HitboxHead", Body = "HitboxBody"}, Small = {Head = "HitboxHeadSmall", Body = "HitboxBodySmall"}}
  _o8908.HitboxSampleOffsets = {Vector3.new(0, 0, 0), Vector3.new(0, 0.40000000000000002, 0), Vector3.new(0, -0.40000000000000002, 0), Vector3.new(0.40000000000000002, 0, 0), Vector3.new(-0.40000000000000002, 0, 0), Vector3.new(0, 0, 0.40000000000000002), Vector3.new(0, 0, -0.40000000000000002), Vector3.new(0.40000000000000002, 0.40000000000000002, 0.40000000000000002), Vector3.new(-0.40000000000000002, 0.40000000000000002, 0.40000000000000002), Vector3.new(0.40000000000000002, 0.40000000000000002, -0.40000000000000002), Vector3.new(-0.40000000000000002, 0.40000000000000002, -0.40000000000000002), Vector3.new(0.40000000000000002, -0.40000000000000002, 0.40000000000000002), Vector3.new(-0.40000000000000002, -0.40000000000000002, 0.40000000000000002), Vector3.new(0.40000000000000002, -0.40000000000000002, -0.40000000000000002), Vector3.new(-0.40000000000000002, -0.40000000000000002, -0.40000000000000002)}
  _o8908.ItemCooldownKeys = {"_shoot_cooldown", "_attack_cooldown", "_use_cooldown", "_equip_cooldown"}
  _o8908.ItemBlockingKeys = {"_shoot_cooldown", "_attack_cooldown", "_use_cooldown", "_reload_cooldown", "_shoot_cooldown_no_ammo"}
  _o8908.RootEyeOffset = Vector3.new(0, 1.5, 0)
  _o8908.HideDepths = {12, 20, 30, 9, 7}
  _o8908.BlastAvoidRadius = 16
  _o8908.BlastAvoidTime = 0.34999999999999998
  _o8908.HeadImmuneEnemyClasses = {"ClientHelmetZombie", "ClientChargerZombie", "ClientShockerZombie"}
  _o8908.IgnoredEnemyClasses = {"ClientSpleefTile", "ClientSatchelEntity", "ClientStoredMonster"}
  _o8908.GunOnlyEnemyClasses = {"ClientExplosiveZombie"}
  _o8908.SmartReloadScale = 0.80000000000000004
  _o8908.BossStrikes = {ClientGiantGargoyle = {ClawAttack = {1}}, ClientGiantAcidicGargoyle = {AcidSlam = {1}}, ClientGiantChombie = {SlamEffect = {3, 4}}}
  _o8908.ProjectileHitboxes = {Skeleton = "Hitbox"}
  _o8908.BossStrikeRange = 80
  _o8908.BossStrikeLead = 0.29999999999999999
  _o8908.BossStrikeTail = 0.40000000000000002
  _o8908.TowerBusyPriority = {Pickup = 2, KillAura = 1}
  _o8908.DropFilters = {Health = {"Health"}, Ammo = {"Ammo", "AmmoBalanced"}, Weapons = {"Weapon"}, Revive = {"Revive"}}
  _o8908.UtilityCooldownFields = {"DashCooldown", "LeapCooldown", "SlamCooldown"}
  _o8908.UtilityItemCooldownFields = {Maul = {"SlamEndLag"}, ["Jump Pad"] = {"Cooldown"}, Warper = {"ShootCooldown"}}
  _o8908.HeadParts = {"PhysicalHitboxHead", "HitboxHead", "HitboxHeadSmall", "Head"}
  _o8908.ClosestParts = {"PhysicalHitboxHead", "HitboxHead", "Head", "HitboxBody", "UpperTorso", "LowerTorso", "HumanoidRootPart", "LeftHand", "RightHand", "LeftFoot", "RightFoot", "LeftUpperArm", "RightUpperArm", "LeftUpperLeg", "RightUpperLeg"}
  _o8908.FallbackParts = {"HitboxBody", "PhysicalHitboxHead"}
  _o8908.KatanaWeaponNames = {"katana", "saber", "lightning bolt", "evil trident", "tridant", "devil's trident", "linked sword", "keytana", "cutlass", "swordfish", "riptide"}
  _o8908.DeflectAnimationIds = {["14761240825"] = true, ["14761220206"] = true, ["14761234917"] = true, ["14761221711"] = true, ["14761223422"] = true, ["14761225204"] = true, ["14761232380"] = true, ["90436105114997"] = true, ["90797895557136"] = true, ["77995180947430"] = true, ["111943779640553"] = true, ["131072510521727"] = true, ["132022220827223"] = true, ["116315405171252"] = true, ["110358509711635"] = true, ["98242486936084"] = true, ["81132288854196"] = true, ["123293403148826"] = true, ["136354716301184"] = true, ["120567011479119"] = true, ["92502373956550"] = true, ["83541611040586"] = true, ["92773106977434"] = true, ["75844592081515"] = true, ["75381142568185"] = true}
  local function _o8911(_o8912, ...)
    local _o8913 = _o8912
    for _o8914, _o8915 in ipairs({...}) do
      if not _o8913 then
        return nil
      end
      _o8913 = cloneref(_o8913):FindFirstChild(_o8915)
    end
    return _o8913
  end
  local function _o8916(_o8917, ...)
    local _o8918 = _o8911(_o8917, ...)
    if not _o8918 or not _o8918:IsA("ModuleScript") then
      return nil
    end
    local _o8919 = _o8918:GetFullName()
    if _o8909[_o8919] == nil then
      local _o8920, _o8921 = pcall(require, cloneref(_o8918))
      _o8909[_o8919] = _o8920 and _o8921 or false
    end
    return _o8909[_o8919] or nil
  end
  local function _o8922(_o8923, _o8924)
    local _o8925 = _o8924 - _o8923
    if _o8925.Magnitude < 0.0001 then
      _o8925 = Vector3.new(0, 0, -1)
    end
    return CFrame.lookAt(_o8923, _o8923 + _o8925)
  end
  local function _o8926(_o8927)
    local _o8928 = Vector3.new(_o8927.X, 0, _o8927.Z)
    return _o8928.Magnitude > 0 and _o8928.Unit or Vector3.zero
  end
  function _o8908.GetController(_o8929, _o8930)
    return _o8916(Utility:GetPlayerScripts(), "Controllers", _o8930)
  end
  function _o8908.GetClientModule(_o8931, ...)
    return _o8916(Utility:GetPlayerScripts(), "Modules", ...)
  end
  function _o8908.GetEquipmentInterface(_o8932)
    local _o8933 = _o8911(Utility:GetPlayerScripts(), "Modules", "UserInterface", "Equipment")
    local _o8934 = _o8933 and _o8933:GetDescendants() or {}
    table.insert(_o8934, 1, _o8933)
    for _o8935, _o8936 in ipairs(_o8934) do
      local _o8937 = _o8936:IsA("ModuleScript") and _o8916(_o8936)
      if type(_o8937) == "table" and rawget(_o8937, "SelectCosmetic") and rawget(_o8937, "SelectWeapon") then
        return _o8937
      end
    end
    return nil
  end
  function _o8908.GetSharedModule(_o8938, _o8939)
    return _o8916(Services.ReplicatedStorage, "Modules", _o8939)
  end
  function _o8908.GetRemote(_o8940, ...)
    local _o8941 = _o8911(Services.ReplicatedStorage, "Remotes", ...)
    return _o8941 and cloneref(_o8941) or nil
  end
  function _o8908.CalculateCamera(_o8942, _o8943)
    local _o8944 = _o8942:GetController("CameraController")
    if not _o8944 then
      return
    end
    local _o8945, _o8946 = CFrame.lookAt(Utility:GetCamera().CFrame.Position, _o8943):ToOrientation()
    _o8944:SetRotation(Vector2.new(_o8945, _o8946))
  end
  function _o8908.CalculateCameraAssist(_o8947, _o8948, _o8949)
    local _o8950 = _o8947:GetController("CameraController")
    if not _o8950 then
      return
    end
    local _o8951 = Utility:GetCamera()
    local _o8952 = _o8951.CFrame.LookVector:Lerp((_o8948 - _o8951.CFrame.Position).Unit, _o8949 or 0.10000000000000001)
    local _o8953, _o8954 = CFrame.lookAt(_o8951.CFrame.Position, _o8951.CFrame.Position + _o8952):ToOrientation()
    _o8950:SetRotation(Vector2.new(_o8953, _o8954))
  end
  function _o8908.GetFighterController(_o8955)
    if _o8909.FighterController then
      return _o8909.FighterController
    end
    for _o8956, _o8957 in pairs(getgc(true)) do
      if typeof(_o8957) == "table" and rawget(_o8957, "Objects") ~= nil and rawget(_o8957, "_player_to_fighter") ~= nil then
        _o8909.FighterController = _o8957
        return _o8957
      end
    end
    return nil
  end
  function _o8908.GetFighterPrototype(_o8958)
    local _o8959 = _o8958:GetFighterController()
    local _o8960 = _o8959 and getmetatable(_o8959)
    return _o8960 and rawget(_o8960, "__index") or nil
  end
  function _o8908.GetFighter(_o8961, _o8962)
    local _o8963 = _o8961:GetFighterController()
    if not _o8963 then
      return nil
    end
    if _o8962 == Utility:GetPlayer() then
      local _o8964 = rawget(_o8963, "LocalFighter")
      return type(_o8964) == "table" and _o8964.Value ~= nil and _o8964.Value or _o8964
    end
    local _o8965 = rawget(_o8963, "_player_to_fighter")
    return _o8965 and _o8965[_o8962] or nil
  end
  function _o8908.GetLocalFighter(_o8966)
    return _o8966:GetFighter(Utility:GetPlayer())
  end
  function _o8908.GetMuzzlePosition(_o8967, _o8968)
    local _o8969 = _o8968 and _o8968.ViewModel
    local _o8970, _o8971 = pcall(function()
      return _o8969:GetMuzzlePosition()
    end)
    return _o8970 and typeof(_o8971) == "Vector3" and _o8971 or nil
  end
  function _o8908.GetLocalMuzzlePosition(_o8972)
    local _o8973 = _o8972:GetLocalFighter()
    return _o8973 and _o8972:GetMuzzlePosition(_o8973.EquippedItem) or nil
  end
  function _o8908.GetFighterItems(_o8974, _o8975)
    return _o8975 and (rawget(_o8975, "Items") or _o8975.Items) or nil
  end
  function _o8908.FindItemSlot(_o8976, _o8977, _o8978)
    for _o8979, _o8980 in pairs(_o8976:GetFighterItems(_o8977) or {}) do
      if type(_o8980) == "table" and _o8980.Info and _o8980.Info.Class == _o8978 then
        return _o8979
      end
    end
    return nil
  end
  function _o8908.FindItemSlotByType(_o8981, _o8982, _o8983)
    for _o8984, _o8985 in ipairs(_o8981:GetFighterItems(_o8982) or {}) do
      if type(_o8985) == "table" and _o8985.Info and _o8985.Info.Type == _o8983 then
        return _o8984
      end
    end
    return nil
  end
  function _o8908.GetDuel(_o8986)
    local _o8987 = _o8986:GetController("DuelController")
    return _o8987 and _o8987:GetDuel(Utility:GetPlayer()) or nil
  end
  function _o8908.GetTeamID(_o8988, _o8989)
    local _o8990 = _o8988:GetDuel()
    local _o8991 = _o8990 and _o8990:GetDueler(_o8989)
    return _o8991 and _o8991:Get("TeamID") or nil
  end
  function _o8908.GetEnvironmentId(_o8992, _o8993)
    local _o8996, _o8997 = pcall(function()
      local _o8994 = _o8992:GetFighter(_o8993)
      if not _o8994 then
        return nil
      end
      local _o8995 = _o8994:Get("EnvironmentID")
      if _o8995 == nil and _o8994.Entity ~= nil then
        _o8995 = _o8994.Entity:Get("EnvironmentID")
      end
      return _o8995
    end)
    return _o8996 and _o8997 or nil
  end
  function _o8908.IsTeammate(_o8998, _o8999)
    local _o9000, _o9001 = Utility:GetPlayer(), typeof(_o8999) == "Instance" and _o8999:IsA("Player") and _o8999 or Services.Players:GetPlayerFromCharacter(_o8999)
    if not _o9001 then
      return false
    end
    if _o9001 == _o9000 then
      return true
    end
    local _o9002, _o9003 = _o8998:GetEnvironmentId(_o9000), _o8998:GetEnvironmentId(_o9001)
    if _o9002 ~= nil and _o9003 ~= nil and _o9002 ~= _o9003 then
      return true
    end
    local _o9004, _o9005 = cloneref(_o9000):GetAttribute("EnvironmentID"), cloneref(_o9001):GetAttribute("EnvironmentID")
    if _o9004 ~= _o9005 then
      return true
    end
    if _o9005 == _o8998.LobbyEnvironment then
      return false
    end
    local _o9006, _o9007 = cloneref(_o9000):GetAttribute("TeamID"), cloneref(_o9001):GetAttribute("TeamID")
    if _o9006 == nil or _o9007 == nil then
      if _o9000.Team and _o9001.Team then
        return _o9000.Team == _o9001.Team
      end
      return false
    end
    return _o9006 == _o9007
  end
  function _o8908.IsSpawnProtected(_o9008, _o9009)
    local _o9012, _o9013 = pcall(function()
      local _o9010 = _o9008:GetFighter(_o9009)
      local _o9011 = _o9010 and _o9010.Entity
      return _o9011 and _o9011:Get("IsInvincible") == true
    end)
    return _o9012 and _o9013 == true
  end
  function _o8908.GetTeamColor(_o9014, _o9015)
    local _o9016, _o9017 = _o9014:GetSharedModule("DuelLibrary"), _o9014:GetTeamID(_o9015)
    if not _o9016 or not _o9017 then
      return Color3.fromRGB(255, 255, 255)
    end
    return _o9016:GetTeamColor(_o9017)
  end
  function _o8908.GetEquippedWeaponName(_o9018, _o9019)
    local _o9022, _o9023 = pcall(function()
      local _o9020 = _o9018:GetFighter(_o9019)
      local _o9021 = _o9020 and _o9020.EquippedItem
      return _o9021 and (_o9021.Name or _o9021.Info and _o9021.Info.Name) or nil
    end)
    return _o9022 and _o9023 or nil
  end
  function _o8908.IsDeflecting(_o9024, _o9025)
    local _o9026 = _o9025 and _o9025.Character
    local _o9027 = _o9026 and _o9026:FindFirstChildOfClass("Humanoid")
    local _o9028 = _o9027 and _o9027:FindFirstChildOfClass("Animator")
    if not _o9028 then
      return false
    end
    for _o9029, _o9030 in ipairs(_o9028:GetPlayingAnimationTracks()) do
      if _o9030.Name:lower():find("deflect") then
        return true
      end
      local _o9031 = _o9030.Animation and _o9030.Animation.AnimationId
      local _o9032 = _o9031 and _o9031:match("(%d+)")
      if _o9032 and _o9024.DeflectAnimationIds[_o9032] then
        return true
      end
    end
    return false
  end
  function _o8908.IsKatana(_o9033, _o9034)
    if _o9033:IsDeflecting(_o9034) then
      return true
    end
    local _o9035 = _o9033:GetEquippedWeaponName(_o9034)
    if not _o9035 then
      return false
    end
    _o9035 = _o9035:lower()
    for _o9036, _o9037 in ipairs(_o9033.KatanaWeaponNames) do
      if _o9035:find(_o9037, 1, true) then
        return true
      end
    end
    return false
  end
  function _o8908.IsSanePosition(_o9038, _o9039)
    return _o9039 == _o9039 and math.abs(_o9039.X) < 100000 and math.abs(_o9039.Y) < 100000 and math.abs(_o9039.Z) < 100000
  end
  function _o8908.IsPositionVisible(_o9040, _o9041)
    local _o9042, _o9043, _o9044 = Utility:GetCamera().CFrame.Position, Utility:GetCharacterTimeout(), RaycastParams.new()
    _o9044.FilterType = Enum.RaycastFilterType.Exclude
    _o9044.FilterDescendantsInstances = _o9043 and {_o9043} or {}
    _o9044.IgnoreWater = true
    local _o9045 = Services.Workspace:Raycast(_o9042, _o9041 - _o9042, _o9044)
    return not _o9045 or (_o9045.Position - _o9041).Magnitude < 3
  end
  function _o8908.GetWallWhitelist(_o9046)
    return Services.CollectionService:GetTagged("RaycastWhitelist" .. tostring(_o9046:GetEnvironmentId(Utility:GetPlayer()) or ""))
  end
  function _o8908.IsLineClear(_o9047, _o9048, _o9049, _o9050)
    local _o9051 = RaycastParams.new()
    _o9051.FilterType = Enum.RaycastFilterType.Include
    _o9051.FilterDescendantsInstances = _o9050
    _o9051.IgnoreWater = true
    return Services.Workspace:Raycast(_o9048, _o9049 - _o9048, _o9051) == nil
  end
  function _o8908.IsBusyFor(_o9052, _o9053, _o9054)
    return type(_o9053) == "table" and (_o9052.TowerBusyPriority[_o9053.Owner] or 0) > (_o9052.TowerBusyPriority[_o9054] or 0)
  end
  function _o8908.IsAmmoFull(_o9055, _o9056)
    for _o9057, _o9058 in ipairs(_o9055:GetFighterItems(_o9056) or {}) do
      local _o9059, _o9060 = type(_o9058) == "table" and _o9058.Info, type(_o9058) == "table" and _o9058.Data
      if _o9059 and _o9060 and _o9059.MaxAmmo and ((_o9060.Ammo or 0) < _o9059.MaxAmmo or _o9059.MaxAmmoReserve and (_o9060.AmmoReserve or 0) < _o9059.MaxAmmoReserve) then
        return false
      end
    end
    return true
  end
  function _o8908.GetDrops(_o9061, _o9062, _o9063, _o9064, _o9065)
    local _o9066, _o9067 = {}, {}
    for _o9068, _o9069 in ipairs(type(_o9064) == "table" and _o9064 or {_o9064}) do
      for _o9070, _o9071 in ipairs(not table.find(_o9065 or {}, _o9069) and _o9061.DropFilters[_o9069] or {}) do
        _o9066[_o9071] = true
      end
    end
    for _o9072, _o9073 in ipairs(Services.Workspace:GetDescendants()) do
      local _o9074 = _o9073.Parent
      if _o9066[_o9073.Name] and _o9073:IsA("Model") and _o9073:FindFirstChild("Primary") and _o9074 and _o9074:IsA("BasePart") then
        local _o9075 = (_o9074.Position - _o9062).Magnitude
        if _o9075 <= _o9063 then
          table.insert(_o9067, {Part = _o9074, Type = _o9073.Name, Prompt = _o9074:FindFirstChildWhichIsA("ProximityPrompt", true), Distance = _o9075})
        end
      end
    end
    table.sort(_o9067, function(_o9076, _o9077)
      return _o9076.Distance < _o9077.Distance
    end)
    return _o9067
  end
  function _o8908.GetFloorVolume(_o9078, _o9079)
    local _o9080 = _o9078:GetDuel()
    local _o9081 = _o9080 and _o9080.Map
    local _o9082 = _o9081 and _o9081.Model and _o9081.Model:FindFirstChild("Floors")
    for _o9083, _o9084 in ipairs(_o9082 and _o9082:GetChildren() or {}) do
      local _o9085 = _o9084:FindFirstChild("Important")
      for _o9086, _o9087 in ipairs(_o9085 and _o9085:GetChildren() or {}) do
        if _o9087.Name == "Volume" and _o9087:IsA("BasePart") and _o9078:IsInsideVolume(_o9087, _o9079, 0) then
          return _o9087
        end
      end
    end
    return nil
  end
  function _o8908.IsInsideVolume(_o9088, _o9089, _o9090, _o9091)
    local _o9092, _o9093 = _o9089.CFrame:PointToObjectSpace(_o9090), _o9089.Size / 2 - Vector3.new(_o9091, _o9091, _o9091)
    return math.abs(_o9092.X) <= _o9093.X and math.abs(_o9092.Y) <= _o9093.Y and math.abs(_o9092.Z) <= _o9093.Z
  end
  function _o8908.GetHideCFrame(_o9094, _o9095, _o9096)
    local _o9097, _o9098, _o9099, _o9100, _o9101 = _o9094:GetSharedModule("GameplayUtility"), _o9094:GetFloorVolume(_o9095.Position), RaycastParams.new(), {}, _o9095.Position
    _o9099.FilterType = Enum.RaycastFilterType.Include
    _o9099.FilterDescendantsInstances = _o9096
    _o9099.IgnoreWater = true
    for _o9102 = 1, 10 do
      local _o9103 = Services.Workspace:Raycast(_o9101, Vector3.new(0, -500, 0), _o9099)
      if not _o9103 then
        break
      end
      table.insert(_o9100, 1, _o9103.Position.Y)
      _o9101 = _o9103.Position - Vector3.new(0, 0.050000000000000003, 0)
    end
    for _o9104, _o9105 in ipairs(_o9098 and {_o9100[#_o9100]} or {_o9100[1], _o9100[#_o9100]}) do
      for _o9106, _o9107 in ipairs(_o9094.HideDepths) do
        local _o9108 = Vector3.new(_o9095.X, _o9105 - _o9107, _o9095.Z)
        if _o9108.Y > Services.Workspace.FallenPartsDestroyHeight + 50 and not (_o9098 and not _o9094:IsInsideVolume(_o9098, _o9108, 3)) and not (_o9097 and _o9097:IsWithinOOBPart(_o9108)) then
          return _o9095.Rotation + _o9108
        end
      end
    end
    return nil
  end
  function _o8908.FindWallbangOrigin(_o9109, _o9110, _o9111, _o9112)
    local _o9113 = _o9109:GetWallWhitelist()
    if _o9109:IsLineClear(_o9110, _o9111, _o9113) then
      return _o9110
    end
    local _o9114 = CFrame.lookAt(_o9110, _o9111)
    local _o9115 = {_o9114.LookVector, _o9114.UpVector, _o9114.RightVector, -_o9114.RightVector, (_o9114.LookVector + _o9114.UpVector).Unit, (_o9114.UpVector + _o9114.RightVector).Unit, (_o9114.UpVector - _o9114.RightVector).Unit, -_o9114.UpVector}
    for _o9116 = 1, 4 do
      local _o9117 = _o9112 * _o9116 / 4
      for _o9118, _o9119 in ipairs(_o9115) do
        local _o9120 = _o9110 + _o9119 * _o9117
        if _o9109:IsLineClear(_o9120, _o9111, _o9113) then
          return _o9120
        end
      end
    end
    return nil
  end
  function _o8908.GetRageHitboxes(_o9121, _o9122, _o9123, _o9124)
    local _o9125 = _o9123 and _o9123.Info
    local _o9126 = _o9121.RageHitboxes[_o9125 and _o9125.RaycastGrabSmallHitboxes and "Small" or "Regular"]
    local _o9127, _o9128 = _o9124 and {_o9126.Head, _o9126.Body} or {_o9126.Body, _o9126.Head}, {}
    for _o9129, _o9130 in ipairs(_o9127) do
      local _o9131 = _o9122:FindFirstChild(_o9130) or _o9122:FindFirstChild(_o9130:gsub("Small$", ""))
      if _o9131 then
        table.insert(_o9128, _o9131)
      end
    end
    return _o9128
  end
  function _o8908.FindVisibleHitPoint(_o9132, _o9133, _o9134, _o9135)
    for _o9136, _o9137 in ipairs(_o9134) do
      for _o9138, _o9139 in ipairs(_o9132.HitboxSampleOffsets) do
        local _o9140 = _o9137.CFrame:PointToWorldSpace(_o9137.Size * _o9139)
        if _o9132:IsLineClear(_o9133, _o9140, _o9135) then
          return _o9137, _o9140
        end
      end
    end
    return nil, nil
  end
  function _o8908.GetShotEye(_o9141, _o9142)
    local _o9143, _o9144 = Utility:GetCamera().CFrame.Position, _o9142 and _o9142.Head
    if _o9144 and (_o9143 - _o9144.Position).Magnitude > 3 then
      return _o9144.Position
    end
    return _o9143
  end
  function _o8908.IsHoldingMelee(_o9145, _o9146)
    local _o9147 = _o9145:GetFighter(_o9146)
    local _o9148 = _o9147 and _o9147.EquippedItem
    local _o9149 = _o9148 and _o9148.Info
    return _o9149 ~= nil and _o9149.Type == "Melee"
  end
  function _o8908.GetRageCandidates(_o9150, _o9151)
    local _o9152 = Utility:GetPlayer()
    local _o9153, _o9154 = _o9150:GetEnvironmentId(_o9152), {}
    for _o9155, _o9156 in ipairs(Services.Players:GetPlayers()) do
      local _o9157 = false
      repeat
        local _o9158 = _o9156 ~= _o9152 and _o9156.Character
        local _o9159, _o9160 = _o9158 and _o9158:FindFirstChild("HumanoidRootPart"), _o9158 and _o9158:FindFirstChildOfClass("Humanoid")
        if not _o9159 or not _o9160 or _o9160.Health <= 0 or table.find(_o9151.Ignored or {}, _o9156) or not _o9150:IsSanePosition(_o9159.Position) then
          _o9157 = true
          break
        end
        local _o9161, _o9162 = _o9150:GetEnvironmentId(_o9156), (_o9159.Position - _o9151.From).Magnitude
        if _o9153 ~= nil and _o9161 ~= nil and _o9153 ~= _o9161 or _o9162 > _o9151.MaxDistance then
          _o9157 = true
          break
        end
        if _o9151.TeamCheck and _o9150:IsTeammate(_o9156) or _o9151.SkipInvincible and _o9150:IsSpawnProtected(_o9156) or _o9151.AvoidDeflect and _o9150:IsDeflecting(_o9156) then
          _o9157 = true
          break
        end
        table.insert(_o9154, {Player = _o9156, Character = _o9158, Root = _o9159, Score = _o9151.Priority == "Health" and _o9160.Health or _o9162})
        _o9157 = true
      until true
      if not _o9157 then
        break
      end
    end
    table.sort(_o9154, function(_o9163, _o9164)
      return _o9163.Score < _o9164.Score
    end)
    return _o9154
  end
  function _o8908.FindRageShot(_o9165, _o9166, _o9167, _o9168, _o9169, _o9170, _o9171)
    local _o9172 = _o9165:GetRageHitboxes(_o9166.Character, _o9167, _o9169)
    local _o9173, _o9174 = _o9165:FindVisibleHitPoint(_o9168, _o9172, _o9171)
    if _o9173 then
      return _o9173, _o9174, _o9168
    end
    if not _o9170 then
      return nil
    end
    for _o9175, _o9176 in ipairs(_o9172) do
      local _o9177 = _o9165:FindWallbangOrigin(_o9168, _o9176.Position, _o9170)
      if _o9177 then
        return _o9176, _o9176.Position, _o9177
      end
    end
    return nil
  end
  function _o8908.GetGlueCFrame(_o9178, _o9179, _o9180, _o9181, _o9182, _o9183, _o9184, _o9185, _o9186)
    local _o9187 = _o9179.CFrame
    local _o9188, _o9189, _o9190, _o9191 = _o9187:VectorToWorldSpace(Vector3.new(0, _o9183, _o9182)), Vector3.new(0, _o9182 + _o9183, 0), _o9181 == "Orbit" and _o9184 * 6 or math.random() * math.pi * 2, {}
    if _o9185 or _o9181 == "Above" then
      table.insert(_o9191, _o9189)
    elseif _o9181 == "Orbit" or _o9181 == "Random" then
      table.insert(_o9191, Vector3.new(math.cos(_o9190) * _o9182, _o9183, math.sin(_o9190) * _o9182))
    end
    table.insert(_o9191, _o9188)
    table.insert(_o9191, _o9189)
    table.insert(_o9191, _o9187:VectorToWorldSpace(Vector3.new(_o9182, _o9183, 0)))
    table.insert(_o9191, _o9187:VectorToWorldSpace(Vector3.new(-_o9182, _o9183, 0)))
    local _o9192 = _o9179.Position + _o9191[1]
    for _o9193, _o9194 in ipairs(_o9191) do
      local _o9195 = _o9179.Position + _o9194
      if _o9178:IsLineClear(_o9195 + _o9178.RootEyeOffset, _o9180.Position, _o9186) then
        _o9192 = _o9195
        break
      end
    end
    local _o9196 = Vector3.new(_o9180.Position.X, _o9192.Y, _o9180.Position.Z)
    if (_o9196 - _o9192).Magnitude < 0.10000000000000001 then
      return CFrame.new(_o9192) * _o9187.Rotation
    end
    return CFrame.lookAt(_o9192, _o9196)
  end
  function _o8908.IsItemReady(_o9197, _o9198)
    local _o9199 = tick()
    for _o9200, _o9201 in ipairs(_o9197.ItemBlockingKeys) do
      local _o9202 = rawget(_o9198, _o9201)
      if type(_o9202) == "number" and _o9199 < _o9202 then
        return false
      end
    end
    local _o9203, _o9204 = pcall(function()
      return _o9198:IsEquipping()
    end)
    return not (_o9203 and _o9204)
  end
  function _o8908.ClearItemCooldowns(_o9205, _o9206)
    for _o9207, _o9208 in ipairs(_o9205.ItemCooldownKeys) do
      if type(rawget(_o9206, _o9208)) == "number" then
        rawset(_o9206, _o9208, 0)
      end
    end
  end
  function _o8908.IsPartVisible(_o9209, _o9210, _o9211, _o9212)
    if not _o9210 then
      return false
    end
    if _o9209:IsPositionVisible(_o9210.Position) then
      return true
    end
    if not _o9211 then
      return false
    end
    local _o9213, _o9214 = math.max(1, math.floor(_o9212)), math.min(_o9210.Size.X, _o9210.Size.Y, _o9210.Size.Z) * 0.40000000000000002
    for _o9215 = 1, _o9213 do
      local _o9216 = _o9215 / _o9213 * math.pi * 2
      local _o9217 = Vector3.new(math.cos(_o9216) * _o9214, (_o9215 % 2 == 0 and 0.5 or -0.5) * _o9214, math.sin(_o9216) * _o9214)
      if _o9209:IsPositionVisible(_o9210.Position + _o9217) then
        return true
      end
    end
    return false
  end
  function _o8908.ResolveShotPart(_o9218, _o9219, _o9220, _o9221, _o9222, _o9223, _o9224)
    if not _o9218:IsPartVisible(_o9220, _o9221, _o9222) then
      local _o9225 = false
      for _o9226, _o9227 in ipairs(_o9218.FallbackParts) do
        local _o9228 = _o9219:FindFirstChild(_o9227)
        if _o9228 and _o9228 ~= _o9220 and _o9218:IsPartVisible(_o9228, _o9221, _o9222) then
          _o9220 = _o9228
          _o9225 = true
          break
        end
      end
      if not _o9225 and _o9223 then
        local _o9229 = _o9219:FindFirstChild("HumanoidRootPart")
        if _o9229 and _o9218:IsPartVisible(_o9229, _o9221, _o9222) then
          _o9220 = _o9229
        end
      end
    end
    if math.random(1, 100) <= _o9224 then
      local _o9230 = _o9219:FindFirstChild("HitboxBody")
      if _o9230 and _o9218:IsPartVisible(_o9230, _o9221, _o9222) then
        _o9220 = _o9230
      end
    end
    return _o9220
  end
  function _o8908.ApplyJitterCone(_o9231, _o9232, _o9233, _o9234, _o9235)
    if _o9235 <= 0 then
      return _o9232
    end
    local _o9236 = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5)
    if _o9236.Magnitude <= 0.0001 then
      return _o9232
    end
    local _o9237 = (_o9234 - _o9233).Magnitude
    local _o9238 = math.min(math.tan(math.rad(_o9235)) * _o9237, 3) * (math.random() * 0.5)
    return _o9232 + _o9236.Unit * _o9238
  end
  function _o8908.ResolveTargetVelocity(_o9239, _o9240, _o9241)
    local _o9242 = _o9240 and _o9240:FindFirstChild("HumanoidRootPart")
    if not _o9242 then
      return _o9241 or Vector3.zero
    end
    local _o9243 = _o9242.AssemblyLinearVelocity
    if _o9241 then
      if (_o9243 - _o9241).Magnitude > 25 then
        _o9243 = _o9241
      end
    elseif _o9243.Magnitude > 100 then
      _o9243 = Vector3.zero
    end
    if _o9243.Magnitude > 120 then
      _o9243 = Vector3.zero
    end
    return _o9243
  end
  function _o8908.CalculatePredictiveLead(_o9244, _o9245, _o9246, _o9247, _o9248, _o9249, _o9250, _o9251)
    local _o9252, _o9253 = _o9245 and _o9245:FindFirstChildOfClass("Humanoid"), _o9245 and _o9245:FindFirstChild("HumanoidRootPart")
    if not _o9252 or not _o9253 or not _o9247 then
      return Vector3.zero
    end
    local _o9254 = _o9248 + _o9249 / 1000
    if _o9251 and _o9251 > 0 then
      _o9254 = _o9254 + (_o9253.Position - _o9246).Magnitude / _o9251
    end
    local _o9255 = Vector3.new(0, _o9247.Y * _o9254, 0)
    if _o9252.MoveDirection.Magnitude > 0.10000000000000001 then
      _o9255 = _o9255 + Vector3.new(_o9247.X, 0, _o9247.Z) * _o9254
    end
    if _o9255.Magnitude > _o9250 then
      _o9255 = _o9255.Unit * _o9250
    end
    return _o9255
  end
  function _o8908.EncodeShotTransform(_o9256, _o9257)
    local _o9258 = _o9256:GetSharedModule("Utility")
    local _o9259, _o9260 = pcall(function()
      return _o9258:EncodeCFrame(_o9257)
    end)
    if _o9259 and typeof(_o9260) == "table" then
      return _o9260
    end
    local _o9261, _o9262, _o9263, _o9264 = _o9257.Position, _o9257:ToOrientation()
    return {[utf8.char(0)] = _o9261.X, [utf8.char(1)] = _o9261.Y, [utf8.char(2)] = _o9261.Z, [utf8.char(3)] = _o9262, [utf8.char(4)] = _o9263, [utf8.char(5)] = _o9264}
  end
  function _o8908.DecodeShotPosition(_o9265, _o9266)
    if typeof(_o9266) ~= "table" then
      return nil
    end
    local _o9267, _o9268, _o9269 = _o9266[utf8.char(0)], _o9266[utf8.char(1)], _o9266[utf8.char(2)]
    if typeof(_o9267) ~= "number" or typeof(_o9268) ~= "number" or typeof(_o9269) ~= "number" then
      return nil
    end
    return Vector3.new(_o9267, _o9268, _o9269)
  end
  function _o8908.GetShotOffset(_o9270, _o9271, _o9272, _o9273)
    local _o9274, _o9275 = _o9271.Size * 0.45000000000000001, _o9271.CFrame:PointToObjectSpace(_o9272)
    _o9275 = Vector3.new(math.clamp(_o9275.X, -_o9274.X, _o9274.X), math.clamp(_o9275.Y, -_o9274.Y, _o9274.Y), math.clamp(_o9275.Z, -_o9274.Z, _o9274.Z))
    if _o9273 then
      _o9275 = Vector3.new(math.clamp(_o9275.X + (math.random() - 0.5) * _o9274.X, -_o9274.X, _o9274.X), math.clamp(_o9275.Y + (math.random() - 0.5) * _o9274.Y, -_o9274.Y, _o9274.Y), math.clamp(_o9275.Z + (math.random() - 0.5) * _o9274.Z, -_o9274.Z, _o9274.Z))
    end
    return _o9275
  end
  function _o8908.GetShotHitPoint(_o9276, _o9277, _o9278, _o9279)
    return _o9277.CFrame:PointToWorldSpace(_o9276:GetShotOffset(_o9277, _o9278, _o9279))
  end
  function _o8908.BuildSilentShot(_o9280, _o9281, _o9282, _o9283, _o9284, _o9285, _o9286)
    local _o9287 = _o8922(_o9282, _o9284)
    local _o9288, _o9289 = _o9282 + _o9287.RightVector * 0.20000000000000001 - Vector3.new(0, _o9286 or 0.070000000000000007, 0), _o9280:GetShotOffset(_o9283, _o9284, _o9285)
    _o9281[utf8.char(0)] = _o9280:EncodeShotTransform(_o9287)
    _o9281[utf8.char(1)] = _o9280:EncodeShotTransform(_o8922(_o9288, _o9284))
    _o9281[utf8.char(2)] = _o9283
    _o9281[utf8.char(3)] = {[utf8.char(0)] = _o9289.X, [utf8.char(1)] = _o9289.Y, [utf8.char(2)] = _o9289.Z, [utf8.char(3)] = 0, [utf8.char(4)] = 0, [utf8.char(5)] = 0}
  end
  function _o8908.GetAcquirePart(_o9290, _o9291, _o9292, _o9293, _o9294, _o9295)
    if _o9293 == "Head" then
      for _o9296, _o9297 in ipairs(_o9290.HeadParts) do
        local _o9298 = _o9291:FindFirstChild(_o9297)
        if _o9298 then
          return _o9298
        end
      end
      return _o9292
    end
    if _o9293 ~= "Closest" then
      return _o9292
    end
    local _o9299, _o9300 = _o9292, math.huge
    for _o9301, _o9302 in ipairs(_o9290.ClosestParts) do
      local _o9303 = _o9291:FindFirstChild(_o9302)
      if _o9303 then
        local _o9304, _o9305 = _o9294:WorldToViewportPoint(_o9303.Position)
        local _o9306 = (_o9295 - Vector2.new(_o9304.X, _o9304.Y)).Magnitude
        if _o9305 and _o9306 < _o9300 then
          _o9300 = _o9306
          _o9299 = _o9303
        end
      end
    end
    return _o9299
  end
  function _o8908.GetRangeTargets(_o9307)
    local _o9308 = _o9307:GetController("EnemyController")
    local _o9309, _o9310, _o9311 = _o9308 and rawget(_o9308, "_model_to_enemy"), _o9307:GetEnvironmentId(Utility:GetPlayer()), {}
    for _o9312, _o9313 in pairs(type(_o9309) == "table" and _o9309 or {}) do
      local _o9314, _o9315 = type(_o9313) == "table" and type(_o9313.Data) == "table" and _o9313.Data.EnvironmentID, _o9312:GetAttribute("Health")
      if _o9312.Parent and (_o9310 == nil or _o9314 == _o9310) and (_o9315 == nil or _o9315 > 0) then
        table.insert(_o9311, _o9312)
      end
    end
    return _o9311
  end
  function _o8908.GetEnemyCandidates(_o9316, _o9317, _o9318)
    local _o9319 = _o9316:GetController("EnemyController")
    local _o9320, _o9321, _o9322 = _o9319 and rawget(_o9319, "_model_to_enemy"), _o9316:GetEnvironmentId(Utility:GetPlayer()), {}
    for _o9323, _o9324 in pairs(type(_o9320) == "table" and _o9320 or {}) do
      local _o9325 = type(_o9324) == "table" and _o9324.RootPart
      local _o9326 = _o9325 and type(_o9324.Data) == "table" and _o9324.Data.EnvironmentID
      if _o9325 and _o9325.Parent and _o9323.Parent and _o9326 == _o9321 and _o9324:IsAlive() and not _o9316:IsAnyEnemyClass(_o9324, _o9316.IgnoredEnemyClasses) then
        local _o9327 = (_o9325.Position - _o9317).Magnitude
        if _o9327 <= _o9318 then
          table.insert(_o9322, {Enemy = _o9324, Character = _o9323, Root = _o9325, Score = _o9327})
        end
      end
    end
    table.sort(_o9322, function(_o9328, _o9329)
      return _o9328.Score < _o9329.Score
    end)
    return _o9322
  end
  function _o8908.IsEnemyClass(_o9330, _o9331, _o9332)
    local _o9333 = _o9330:GetClientModule("ClientReplicatedClasses", "Enemies", _o9332)
    return _o9333 ~= nil and getmetatable(_o9331) == _o9333
  end
  function _o8908.IsAnyEnemyClass(_o9334, _o9335, _o9336)
    for _o9337, _o9338 in ipairs(_o9336) do
      if _o9334:IsEnemyClass(_o9335, _o9338) then
        return true
      end
    end
    return false
  end
  function _o8908.GetProjectileHitbox(_o9339, _o9340)
    local _o9341, _o9342 = _o9339.ProjectileHitboxes[_o9340.Name], _o9339:GetController("EnemyController")
    local _o9343 = _o9342 and rawget(_o9342, "_model_to_enemy")
    if not _o9341 or not _o9340:IsA("Model") or _o9340.Parent ~= Services.Workspace or type(_o9343) == "table" and _o9343[_o9340] then
      return nil
    end
    return _o9340:WaitForChild(_o9341, 1)
  end
  function _o8908.DisarmProjectile(_o9344, _o9345)
    _o9345.CanTouch = false
    local _o9346 = _o9345:FindFirstChildWhichIsA("TouchTransmitter")
    if _o9346 then
      _o9346:Destroy()
    end
  end
  function _o8908.GetStrikeDelay(_o9347, _o9348, ...)
    local _o9349, _o9350 = table.pack(...), 0
    for _o9351, _o9352 in ipairs(_o9348) do
      _o9350 = _o9350 + (tonumber(_o9349[_o9352]) or 0)
    end
    return _o9350
  end
  function _o8908.IsStrikeActive(_o9353, _o9354, _o9355)
    for _o9356, _o9357 in ipairs(_o9354) do
      if _o9355 >= _o9357.Time - _o9353.BossStrikeLead and _o9355 <= _o9357.Time + _o9353.BossStrikeTail then
        return true
      end
    end
    return false
  end
  function _o8908.IsNearBlast(_o9358, _o9359, _o9360, _o9361)
    for _o9362, _o9363 in ipairs(_o9360) do
      if (_o9359 - _o9363.Position).Magnitude < _o9361 then
        return true
      end
    end
    return false
  end
  function _o8908.GetEnemyHitboxes(_o9364, _o9365, _o9366, _o9367)
    local _o9368, _o9369, _o9370 = _o9366 and _o9366.Info, _o9364:IsAnyEnemyClass(_o9365.Enemy, _o9364.HeadImmuneEnemyClasses), {}
    for _o9371, _o9372 in ipairs(_o9365.Enemy:GetHitboxes(_o9368 and _o9368.RaycastGrabSmallHitboxes)) do
      if not (_o9369 and _o9372.Name:find("Head")) then
        table.insert(_o9370, _o9372)
      end
    end
    table.sort(_o9370, function(_o9373, _o9374)
      return _o9373.Name:find("Head") ~= nil == _o9367 and _o9374.Name:find("Head") ~= nil ~= _o9367
    end)
    return _o9370
  end
  function _o8908.FindEnemyShot(_o9375, _o9376, _o9377, _o9378, _o9379, _o9380)
    return _o9375:FindVisibleHitPoint(_o9378, _o9375:GetEnemyHitboxes(_o9376, _o9377, _o9379), _o9380)
  end
  function _o8908.GetTargetCharacter(_o9381, _o9382)
    if typeof(_o9382) ~= "Instance" then
      return nil
    end
    return _o9382:IsA("Player") and _o9382.Character or _o9382
  end
  function _o8908.FindSilentTarget(_o9383, _o9384)
    local _o9385 = Utility:GetCamera()
    local _o9386, _o9387, _o9388, _o9389, _o9390 = _o9385.ViewportSize / 2, math.huge, nil, nil, Utility:GetAllPlayers()
    if _o9384.IncludeRange then
      for _o9391, _o9392 in ipairs(_o9383:GetRangeTargets()) do
        table.insert(_o9390, _o9392)
      end
    end
    for _o9393, _o9394 in ipairs(_o9390) do
      local _o9395 = false
      repeat
        local _o9396, _o9397 = _o9394:IsA("Player"), _o9383:GetTargetCharacter(_o9394)
        local _o9398, _o9399 = _o9397 and _o9397:FindFirstChild("HumanoidRootPart"), _o9397 and _o9397:FindFirstChildOfClass("Humanoid")
        if not _o9398 or _o9399 and _o9399.Health <= 0 or not _o9383:IsSanePosition(_o9398.Position) then
          _o9395 = true
          break
        end
        if _o9396 and _o9384.TeamCheck and _o9383:IsTeammate(_o9394) then
          _o9395 = true
          break
        end
        if _o9396 and (_o9384.AvoidDeflect and _o9383:IsKatana(_o9394) or _o9384.SkipInvincible and _o9383:IsSpawnProtected(_o9394)) then
          _o9395 = true
          break
        end
        local _o9400 = _o9383:GetAcquirePart(_o9397, _o9398, _o9384.LimbChoice, _o9385, _o9386)
        local _o9401, _o9402 = _o9385:WorldToViewportPoint(_o9400.Position)
        local _o9403, _o9404 = (_o9386 - Vector2.new(_o9401.X, _o9401.Y)).Magnitude, (_o9398.Position - _o9385.CFrame.Position).Magnitude
        if not _o9402 or _o9404 > _o9384.MaxDistance or _o9384.FieldRadius and _o9403 > _o9384.FieldRadius then
          _o9395 = true
          break
        end
        if _o9384.VisibilityCheck and not _o9383:IsPositionVisible(_o9400.Position) then
          _o9395 = true
          break
        end
        local _o9405 = _o9403
        if _o9384.TargetPriority == "Distance" then
          _o9405 = _o9404
        elseif _o9384.TargetPriority == "Health" then
          _o9405 = _o9399 and _o9399.Health or _o9397:GetAttribute("Health") or math.huge
        end
        if _o9394 == _o9384.StickyTarget then
          _o9405 = _o9405 * (1 - _o9384.StickyBonus)
        end
        if _o9405 < _o9387 then
          _o9387 = _o9405
          _o9388 = _o9394
          _o9389 = _o9400
        end
        _o9395 = true
      until true
      if not _o9395 then
        break
      end
    end
    return _o9388, _o9389
  end
  function _o8908.GetPlayerFromPart(_o9406, _o9407)
    local _o9408 = _o9407 and _o9407:FindFirstAncestorOfClass("Model")
    while _o9408 do
      local _o9409 = Services.Players:GetPlayerFromCharacter(_o9408)
      if _o9409 then
        return _o9409, _o9408
      end
      _o9408 = _o9408.Parent and _o9408.Parent:FindFirstAncestorOfClass("Model")
    end
    return nil
  end
  function _o8908.HookFunction(_o9410, _o9411, _o9412, _o9413)
    local _o9414, _o9415 = _o9411[_o9412], {Active = true, Owned = rawget(_o9411, _o9412)}
    local function _o9416(...)
      if not _o9415.Active then
        return _o9414(...)
      end
      return _o9413(_o9414, ...)
    end
    _o8910[_o9416] = _o9415
    _o9411[_o9412] = _o9416
    return function()
      _o9415.Active = false
      if rawget(_o9411, _o9412) ~= _o9416 then
        return
      end
      local _o9417 = _o9415.Owned
      while _o8910[_o9417] and not _o8910[_o9417].Active do
        _o9417 = _o8910[_o9417].Owned
      end
      _o9411[_o9412] = _o9417
    end
  end
  function _o8908.GetGunModule(_o9418)
    return _o9418:GetClientModule("ItemTypes", "Gun")
  end
  function _o8908.GetMeleeModule(_o9419)
    return _o9419:GetClientModule("ItemTypes", "Melee")
  end
  function _o8908.GetGunbladeModule(_o9420)
    return _o9420:GetClientModule("Items", "Gunblade")
  end
  function _o8908.ScaleInfoFields(_o9421, _o9422, _o9423, _o9424, _o9425)
    local _o9426 = {}
    for _o9427, _o9428 in ipairs(_o9423) do
      if _o9422[_o9428] then
        _o9426[_o9428] = _o9422[_o9428]
        _o9422[_o9428] = math.max(_o9422[_o9428] * _o9424, _o9425 or 0)
      end
    end
    return _o9426
  end
  function _o8908.RestoreInfoFields(_o9429, _o9430, _o9431)
    for _o9432, _o9433 in pairs(_o9431) do
      _o9430[_o9432] = _o9433
    end
  end
  function _o8908.ApplyScaledFields(_o9434, _o9435, _o9436, _o9437, _o9438)
    local _o9439 = _o9438[_o9435] or {}
    for _o9440, _o9441 in ipairs(_o9436 or {}) do
      if _o9439[_o9441] == nil and type(_o9435[_o9441]) == "number" then
        _o9439[_o9441] = _o9435[_o9441]
      end
      if _o9439[_o9441] ~= nil then
        _o9435[_o9441] = _o9439[_o9441] * _o9437
      end
    end
    if next(_o9439) then
      _o9438[_o9435] = _o9439
    end
  end
  function _o8908.GetReloadFields(_o9442, _o9443, _o9444)
    local _o9445, _o9446 = pcall(function()
      return _o9443.Get and _o9443:Get("Ammo")
    end)
    local _o9447 = _o9445 and type(_o9446) == "number" and _o9446 <= 0 and _o9444.HasEmptyReload and "EmptyReload" or "Reload"
    if _o9444.ReloadType == "Segmented" then
      return {_o9447 .. "StartLength", _o9447 .. "StartActionTimestamp", _o9447 .. "SegmentLength", _o9447 .. "SegmentActionTimestamp", _o9447 .. "FinishLength", _o9447 .. "FinishActionTimestamp"}
    elseif _o9444.ReloadType == "Regular" then
      return {_o9447 .. "Length", _o9447 .. "ActionTimestamp"}
    end
    return {}
  end
  function _o8908.ScaleReload(_o9448, _o9449, _o9450, _o9451)
    local _o9452 = {Info = _o9450, Fields = _o9448:ScaleInfoFields(_o9450, _o9448:GetReloadFields(_o9449, _o9450), _o9451), Files = {}}
    for _o9453, _o9454 in ipairs({"Reload", "EmptyReload"}) do
      for _o9455, _o9456 in pairs(type(_o9450.ReloadFiles) == "table" and type(_o9450.ReloadFiles[_o9454]) == "table" and _o9450.ReloadFiles[_o9454] or {}) do
        for _o9457, _o9458 in pairs(type(_o9456) == "table" and _o9456 or {}) do
          if type(_o9458) == "number" and (tostring(_o9457):find("Length") or tostring(_o9457):find("Timestamp")) then
            table.insert(_o9452.Files, {Entry = _o9456, Field = _o9457, Value = _o9458})
            _o9456[_o9457] = _o9458 * _o9451
          end
        end
      end
    end
    return _o9452
  end
  function _o8908.RestoreReload(_o9459, _o9460)
    _o9459:RestoreInfoFields(_o9460.Info, _o9460.Fields)
    for _o9461, _o9462 in ipairs(_o9460.Files) do
      _o9462.Entry[_o9462.Field] = _o9462.Value
    end
  end
  function _o8908.GetControlsReplicator(_o9463)
    local _o9464, _o9465 = _o9463:GetFighterController(), _o9463:GetFighterPrototype()
    local _o9466 = _o9465 and rawget(_o9465, "_ReplicateControls")
    if not _o9464 or typeof(_o9466) ~= "function" then
      return nil
    end
    local _o9467, _o9468 = pcall(debug.getupvalues, _o9466)
    for _o9469, _o9470 in pairs(_o9467 and _o9468 or {}) do
      if typeof(_o9470) == "table" then
        local _o9471, _o9472 = pcall(function()
          return _o9470.CurrentControls
        end)
        if _o9471 and typeof(_o9472) == "string" then
          return _o9466, _o9469, _o9470, _o9464
        end
      end
    end
    return nil
  end
  function _o8908.BuildUnlockedInventory(_o9473)
    if _o8909.UnlockedInventory then
      return _o8909.UnlockedInventory
    end
    local _o9474, _o9475 = _o9473:GetSharedModule("CosmeticLibrary"), _o9473:GetSharedModule("ItemLibrary")
    if not _o9474 or not _o9475 then
      return nil
    end
    local _o9476 = {}
    for _o9477 in pairs(_o9475.Items) do
      _o9476[_o9477] = true
    end
    local _o9478 = {}
    for _o9479, _o9480 in pairs(_o9474.Cosmetics) do
      if _o9480.Type == "Wrap" or _o9480.Type == "Charm" or _o9480.Type == "Finisher" then
        _o9478[_o9479] = _o9476
      else
        _o9478[_o9479] = true
      end
    end
    _o8909.UnlockedInventory = _o9478
    return _o9478
  end
  function _o8908.GetSelectionsPath(_o9481)
    return Utility:GamePreferencePath("UnlockAll.json")
  end
  function _o8908.GetLegacySelectionsPath(_o9482)
    return Utility:DataPath("UnlockAll", Utility:GetPlayer().UserId .. ".json")
  end
  function _o8908.LoadSavedSelections(_o9483)
    local _o9484 = {}
    pcall(function()
      local _o9485 = _o9483:GetSelectionsPath()
      if not isfile(_o9485) then
        _o9485 = _o9483:GetLegacySelectionsPath()
      end
      if not isfile(_o9485) then
        return
      end
      local _o9486 = Services.HttpService:JSONDecode(readfile(_o9485))
      for _o9487, _o9488 in pairs(type(_o9486) == "table" and _o9486 or {}) do
        if type(_o9487) == "string" and type(_o9488) == "table" then
          _o9484[_o9487] = {Skin = type(_o9488.Skin) == "string" and _o9488.Skin or nil, Charm = type(_o9488.Charm) == "string" and _o9488.Charm or nil, Wrap = type(_o9488.Wrap) == "table" and type(_o9488.Wrap.Name) == "string" and {Name = _o9488.Wrap.Name} or nil}
        end
      end
    end)
    return _o9484
  end
  function _o8908.WriteSavedSelections(_o9489, _o9490)
    pcall(function()
      local _o9491, _o9492 = _o9489:GetSelectionsPath(), ""
      for _o9493 in _o9491:match("^(.*)/[^/]+$"):gmatch("[^/]+") do
        _o9492 = _o9492 == "" and _o9493 or _o9492 .. "/" .. _o9493
        if not isfolder(_o9492) then
          makefolder(_o9492)
        end
      end
      writefile(_o9491, Services.HttpService:JSONEncode(_o9490))
    end)
  end
  function _o8908.RecordCosmeticSelection(_o9494, _o9495, _o9496, _o9497, _o9498)
    if type(_o9496) ~= "string" then
      return false
    end
    local _o9499 = _o9495[_o9496] or {}
    _o9495[_o9496] = _o9499
    if _o9497 == "Skin" then
      _o9499.Skin = _o9498
    elseif _o9497 == "Wrap" then
      _o9499.Wrap = _o9498 and {Name = _o9498} or nil
    elseif _o9497 == "Charm" then
      _o9499.Charm = _o9498
    end
    return true
  end
  function _o8908.ApplySelectionToWeaponData(_o9500, _o9501, _o9502)
    if not _o9501 or not _o9502 then
      return
    end
    if _o9502.Skin then
      _o9501.Skin = {Name = _o9502.Skin}
    end
    if _o9502.Wrap then
      _o9501.Wrap = _o9502.Wrap
    end
    if _o9502.Charm then
      _o9501.Charm = {Name = _o9502.Charm}
    end
  end
  function _o8908.EncodeKey(_o9503, _o9504)
    local _o9505 = _o9503:GetSharedModule("EnumLibrary")
    return _o9505 and _o9505._to_enum and _o9505._to_enum[_o9504] or _o9504
  end
  function _o8908.EncodeTable(_o9506, _o9507)
    local _o9508 = {}
    for _o9509, _o9510 in pairs(_o9507) do
      _o9508[type(_o9509) == "string" and _o9506:EncodeKey(_o9509) or _o9509] = _o9510
    end
    return _o9508
  end
  function _o8908.RunElevated(_o9511, _o9512)
    local _o9513
    task.spawn(function()
      setthreadidentity(2)
      _o9513 = table.pack(pcall(_o9512))
    end)
    if not _o9513 or not _o9513[1] then
      return nil
    end
    return table.unpack(_o9513, 2, _o9513.n)
  end
  function _o8908.FindWeaponItem(_o9514, _o9515)
    local _o9516 = _o9514:GetLocalFighter()
    for _o9517, _o9518 in pairs(_o9514:GetFighterItems(_o9516) or {}) do
      if _o9518.Name == _o9515 then
        return _o9518, _o9516
      end
    end
    return nil
  end
  function _o8908.RebuildViewModel(_o9519, _o9520, _o9521, _o9522)
    local _o9523, _o9524 = rawget(_o9520, "ViewModel"), _o9519:GetClientModule("ClientReplicatedClasses", "ClientFighter", "ClientItem", "ClientViewModel")
    if not _o9523 or not _o9524 or not _o9522 then
      return
    end
    _o9519:RunElevated(function()
      _o9524.Destroy(_o9523)
    end)
    local _o9525, _o9526 = _o9520._CreateViewModel, _o9519:EncodeTable({Data = _o9519:EncodeTable(_o9521)})
    local _o9527 = _o9519:RunElevated(function()
      return _o9525(_o9520, _o9526)
    end)
    if not _o9527 then
      return
    end
    rawset(_o9520, "ViewModel", _o9527)
    local _o9528 = table.pack(_o9522:GetArmsData())
    _o9519:RunElevated(function()
      _o9527:SetArmsData(table.unpack(_o9528, 1, _o9528.n))
      _o9527:Equip(true)
    end)
    local _o9529 = rawget(_o9527, "_equip_spring")
    if _o9529 then
      _o9529._position0 = 0
      _o9529._velocity0 = 0
    end
  end
  function _o8908.ApplyWeaponCosmetics(_o9530, _o9531, _o9532, _o9533)
    local _o9534, _o9535 = _o9530:FindWeaponItem(_o9531)
    local _o9536 = _o9534 and rawget(_o9534, "ViewModel")
    local _o9537 = _o9536 and rawget(_o9536, "Data")
    if not _o9537 then
      return
    end
    if not _o9533[_o9534] then
      _o9533[_o9534] = table.clone(_o9537)
    end
    if not _o9532 then
      return
    end
    local _o9538 = {Name = _o9531}
    if _o9532.Skin then
      _o9538[_o9530:EncodeKey("Name")] = _o9532.Skin
    end
    if _o9532.Wrap then
      _o9538[_o9530:EncodeKey("Wrap")] = _o9532.Wrap
    end
    if _o9532.Charm then
      _o9538[_o9530:EncodeKey("Charm")] = {Name = _o9532.Charm}
    end
    _o9530:RebuildViewModel(_o9534, _o9538, _o9535)
  end
  function _o8908.RestoreWeaponCosmetics(_o9539, _o9540)
    local _o9541 = _o9539:GetLocalFighter()
    for _o9542, _o9543 in pairs(_o9540) do
      _o9539:RebuildViewModel(_o9542, table.clone(_o9543), _o9541)
    end
  end
  function _o8908.GetSkinSourceModel(_o9544, _o9545)
    local _o9546 = _o8911(Utility:GetPlayerScripts(), "Assets", "ViewModels")
    return _o9546 and _o9546:FindFirstChild(_o9545, true) or nil
  end
  function _o8908.HideTripmineDescendant(_o9547, _o9548, _o9549)
    if not _o9549 or _o9549 == _o9548.Hitbox or _o9549:IsDescendantOf(_o9548.Hitbox) then
      return
    end
    if _o9548.Clone and (_o9549 == _o9548.Clone or _o9549:IsDescendantOf(_o9548.Clone)) then
      return
    end
    local _o9550
    if _o9549:IsA("BasePart") then
      _o9550 = {Transparency = _o9549.Transparency, CastShadow = _o9549.CastShadow}
      _o9549.Transparency = 1
      _o9549.CastShadow = false
    elseif _o9549:IsA("Decal") or _o9549:IsA("Texture") then
      _o9550 = {Transparency = _o9549.Transparency}
      _o9549.Transparency = 1
    elseif _o9549:IsA("ParticleEmitter") or _o9549:IsA("Trail") or _o9549:IsA("Beam") then
      _o9550 = {Enabled = _o9549.Enabled}
      _o9549.Enabled = false
    end
    if _o9550 and _o9548.OriginalProperties[_o9549] == nil then
      _o9548.OriginalProperties[_o9549] = _o9550
    end
  end
  function _o8908.ApplyWorldTripmine(_o9551, _o9552, _o9553)
    if tonumber(_o9552:GetAttribute("PlacedByUserID")) ~= Utility:GetPlayer().UserId or not _o9553 then
      return nil
    end
    local _o9554 = _o9552:WaitForChild("Hitbox", 5)
    local _o9555 = _o9554 and _o9551:GetSkinSourceModel(_o9553)
    if not _o9555 then
      return nil
    end
    local _o9556, _o9557 = pcall(function()
      return _o9555:Clone()
    end)
    if not _o9556 or not _o9557 then
      return nil
    end
    local _o9558 = {Clone = _o9557, Hitbox = _o9554, OriginalProperties = setmetatable({}, {__mode = "k"})}
    _o9557.Name = "__NonomyTripmineSkin"
    pcall(function()
      _o9557:PivotTo(_o9554.CFrame)
    end)
    _o9557.Parent = _o9552
    for _o9559, _o9560 in ipairs(_o9557:GetDescendants()) do
      if _o9560:IsA("BasePart") then
        _o9560.Anchored = false
        _o9560.CanCollide = false
        _o9560.CanTouch = false
        _o9560.CanQuery = false
        _o9560.Massless = true
        local _o9561 = Instance.new("WeldConstraint")
        _o9561.Part0 = _o9554
        _o9561.Part1 = _o9560
        _o9561.Parent = _o9560
      end
    end
    for _o9562, _o9563 in ipairs(_o9552:GetDescendants()) do
      _o9551:HideTripmineDescendant(_o9558, _o9563)
    end
    return _o9558
  end
  function _o8908.RestoreWorldTripmine(_o9564, _o9565)
    if not _o9565 then
      return
    end
    for _o9566, _o9567 in pairs(_o9565.OriginalProperties) do
      for _o9568, _o9569 in pairs(_o9567) do
        pcall(function()
          _o9566[_o9568] = _o9569
        end)
      end
    end
    pcall(function()
      _o9565.Clone:Destroy()
    end)
  end
  function _o8908.GetWalkSpeedGetter(_o9570)
    local _o9571 = _o9570:GetController("MechanicsController")
    local _o9572 = _o9571 and getmetatable(_o9571)
    local _o9573 = type(_o9572) == "table" and rawget(_o9572, "__index")
    local _o9574 = type(_o9573) == "table" and rawget(_o9573, "_GetWalkSpeed")
    if type(_o9574) ~= "function" then
      return nil
    end
    local _o9575 = _o9570:GetConstants()
    for _o9576, _o9577 in pairs(debug.getupvalues(_o9574)) do
      if _o9577 == _o9575 then
        return _o9574, _o9576, _o9577
      end
    end
    return nil
  end
  function _o8908.GetConstants(_o9578)
    return _o9578:GetSharedModule("CONSTANTS")
  end
  function _o8908.GetControlsMoveVector(_o9579)
    local _o9580 = _o8916(Utility:GetPlayerScripts(), "PlayerModule")
    local _o9581, _o9582 = pcall(function()
      return _o9580:GetControls():GetMoveVector()
    end)
    return _o9581 and typeof(_o9582) == "Vector3" and _o9582 or Vector3.zero
  end
  function _o8908.GetStrafeDirection(_o9583)
    if Services.UserInputService:GetFocusedTextBox() then
      return Vector3.zero
    end
    local _o9584 = Utility:GetCamera().CFrame
    local _o9585, _o9586, _o9587 = _o8926(_o9584.LookVector), _o8926(_o9584.RightVector), Vector3.zero
    if Services.UserInputService.KeyboardEnabled then
      if Services.UserInputService:IsKeyDown(Enum.KeyCode.W) then
        _o9587 = _o9587 + _o9585
      end
      if Services.UserInputService:IsKeyDown(Enum.KeyCode.S) then
        _o9587 = _o9587 - _o9585
      end
      if Services.UserInputService:IsKeyDown(Enum.KeyCode.D) then
        _o9587 = _o9587 + _o9586
      end
      if Services.UserInputService:IsKeyDown(Enum.KeyCode.A) then
        _o9587 = _o9587 - _o9586
      end
    else
      local _o9588 = _o9583:GetControlsMoveVector()
      _o9587 = _o9585 * -_o9588.Z + _o9586 * _o9588.X
    end
    return _o9587.Magnitude > 0 and _o9587.Unit or Vector3.zero
  end
  function _o8908.LaunchLongJump(_o9589, _o9590, _o9591, _o9592, _o9593)
    local _o9594 = _o9589:GetLocalFighter()
    local _o9595, _o9596 = _o9594 and rawget(_o9594, "Entity"), Utility:GetCharacterTimeout()
    local _o9597, _o9598 = _o9596 and _o9596:FindFirstChild("HumanoidRootPart"), _o9596 and _o9596:FindFirstChildOfClass("Humanoid")
    if type(_o9595) ~= "table" or not _o9597 or not _o9598 or _o9598.Health <= 0 then
      return false
    end
    if type(_o9595.AirborneCancel) ~= "function" or type(_o9595.AirborneTrigger) ~= "function" then
      return false
    end
    local _o9599 = _o8926(Utility:GetCamera().CFrame.LookVector)
    if _o9599.Magnitude < 0.001 then
      _o9599 = _o8926(_o9597.CFrame.LookVector)
    end
    if _o9592 == "Under Feet" then
      _o9599 = (_o9599 * _o9593 + Vector3.new(0, 4, 0)).Unit
    end
    pcall(_o9595.AirborneCancel, _o9595)
    return pcall(_o9595.AirborneTrigger, _o9595, _o9599 * _o9590 + Vector3.new(0, _o9591, 0), 4)
  end
  _o8908.DesyncGhostIgnored = {HumanoidRootPart = true, FakeMass = true}
  _o8908.DesyncAnimations = {"Tornado", "Orbit", "Spin", "Jitter", "Upside Down", "Underground", "Sky"}
  function _o8908.GetDesyncCFrame(_o9600, _o9601, _o9602, _o9603, _o9604, _o9605, _o9606)
    local _o9607, _o9608 = _o9603 * _o9605 * math.pi * 2, _o9602.Position
    if _o9601 == "Tornado" then
      local _o9609 = (math.sin(_o9603 * _o9605 * 0.5) + 1) * 0.5
      local _o9610 = _o9604 * (0.34999999999999998 + _o9609 * 0.65000000000000002)
      return CFrame.new(_o9608 + Vector3.new(math.cos(_o9607) * _o9610, _o9609 * _o9606, math.sin(_o9607) * _o9610)) * CFrame.Angles(_o9607 * 1.3, _o9607 * 2, _o9607 * 0.69999999999999996)
    elseif _o9601 == "Orbit" then
      local _o9611 = Vector3.new(math.cos(_o9607) * _o9604, 0, math.sin(_o9607) * _o9604)
      return CFrame.lookAt(_o9608 + _o9611, _o9608 + _o9611 * 2)
    elseif _o9601 == "Spin" then
      return _o9602 * CFrame.Angles(0, _o9607, 0)
    elseif _o9601 == "Jitter" then
      local _o9612 = Vector3.new(math.random() - 0.5, (math.random() - 0.5) * (_o9606 / math.max(_o9604, 0.10000000000000001)), math.random() - 0.5) * _o9604 * 2
      return CFrame.new(_o9608 + _o9612) * CFrame.Angles(math.random() * math.pi * 2, math.random() * math.pi * 2, math.random() * math.pi * 2)
    elseif _o9601 == "Upside Down" then
      return _o9602 * CFrame.new(0, _o9606 * 0.25, 0) * CFrame.Angles(math.pi, _o9607 * 0.25, 0)
    elseif _o9601 == "Underground" then
      return _o9602 - Vector3.new(0, _o9606, 0)
    elseif _o9601 == "Sky" then
      return _o9602 + Vector3.new(0, _o9606, 0)
    end
    return _o9602
  end
  function _o8908.GetLimbJoints(_o9613, _o9614)
    local _o9615 = {}
    for _o9616, _o9617 in ipairs(_o9614:GetDescendants()) do
      local _o9618 = _o9617:IsA("AnimationConstraint") and _o9617.Attachment1 and _o9617.Attachment1.Parent
      if _o9618 and _o9618:IsA("BasePart") and _o9618.Name ~= "HumanoidRootPart" then
        table.insert(_o9615, {Constraint = _o9617, Limb = _o9618})
      end
    end
    return _o9615
  end
  function _o8908.GetLimbScatterCFrame(_o9619, _o9620, _o9621, _o9622, _o9623, _o9624, _o9625, _o9626, _o9627, _o9628)
    local _o9629 = _o9622 / math.max(_o9623, 1)
    local _o9630, _o9631, _o9632, _o9633 = _o9629 * math.pi * 2, _o9619:GetDesyncCFrame(_o9620, _o9621, _o9624 + _o9629 / math.max(_o9626, 0.10000000000000001), _o9625, _o9626, _o9627), math.sin(_o9624 * _o9626 * 3 + _o9622) * _o9628 * 0.5, _o9624 * _o9626 * (2 + _o9622 % 3)
    return CFrame.new(_o9631.Position + Vector3.new(math.cos(_o9630) * _o9628, _o9632, math.sin(_o9630) * _o9628)) * CFrame.Angles(_o9633, _o9633 * 1.5, _o9622)
  end
  function _o8908.BuildDesyncGhost(_o9634, _o9635, _o9636)
    local _o9637, _o9638 = Instance.new("Model"), {}
    _o9637.Name = "NonomyDesyncGhost"
    for _o9639, _o9640 in ipairs(_o9635:GetDescendants()) do
      if _o9640:IsA("BasePart") and not _o9634.DesyncGhostIgnored[_o9640.Name] and not _o9640.Name:find("Hitbox") then
        local _o9641 = _o9640.Archivable
        _o9640.Archivable = true
        local _o9642 = _o9640:Clone()
        _o9640.Archivable = _o9641
        if _o9642 then
          for _o9643, _o9644 in ipairs(_o9642:GetDescendants()) do
            if not (_o9644:IsA("SpecialMesh") or _o9644:IsA("Decal")) then
              _o9644:Destroy()
            end
          end
          _o9642.Anchored = true
          _o9642.CanCollide = false
          _o9642.CanQuery = false
          _o9642.CanTouch = false
          _o9642.CastShadow = false
          _o9642.Massless = true
          _o9642.Material = Enum.Material.ForceField
          _o9642.Color = _o9636
          _o9642.Transparency = 0
          _o9642.Parent = _o9637
          table.insert(_o9638, {Real = _o9640, Ghost = _o9642})
        end
      end
    end
    _o9637.Parent = Services.Workspace
    return _o9637, _o9638
  end
  function _o8908.PoseDesyncGhost(_o9645, _o9646, _o9647)
    for _o9648, _o9649 in ipairs(_o9646) do
      local _o9650 = _o9649.Real.Parent ~= nil
      _o9649.Ghost.Transparency = _o9650 and 0 or 1
      if _o9650 then
        _o9649.Ghost.CFrame = _o9649.Real.CFrame
      end
      if _o9649.Ghost.Color ~= _o9647 then
        _o9649.Ghost.Color = _o9647
      end
    end
  end
  function _o8908.GetIdentityRoots(_o9651)
    local _o9652 = {}
    for _o9653, _o9654 in ipairs({Utility:GetPlayer():FindFirstChildOfClass("PlayerGui"), Services.CoreGui:FindFirstChild("PlayerList"), Services.CoreGui:FindFirstChild("ExperienceChat")}) do
      table.insert(_o9652, _o9654)
    end
    return _o9652
  end
  function _o8908.GetIdentityLabels(_o9655)
    local _o9656, _o9657 = {}, _o9655:GetIdentityRoots()
    for _o9658, _o9659 in ipairs(Services.Players:GetPlayers()) do
      if _o9659.Character then
        table.insert(_o9657, _o9659.Character)
      end
    end
    for _o9660, _o9661 in ipairs(_o9657) do
      for _o9662, _o9663 in ipairs(_o9661:GetDescendants()) do
        if _o9663:IsA("TextLabel") or _o9663:IsA("TextButton") then
          table.insert(_o9656, _o9663)
        end
      end
    end
    return _o9656
  end
  function _o8908.GetIdentityReplacements(_o9664, _o9665, _o9666)
    local _o9667, _o9668, _o9669 = Utility:GetPlayer(), {}, {}
    for _o9670, _o9671 in ipairs(Services.Players:GetPlayers()) do
      local _o9672 = false
      repeat
        local _o9673 = _o9671 == _o9667
        if not _o9673 and _o9665 == "Low" then
          _o9672 = true
          break
        end
        for _o9674, _o9675 in ipairs({_o9671.Name, _o9671.DisplayName, _o9673 and tostring(_o9671.UserId) or nil}) do
          if #_o9675 > 1 and not _o9669[_o9675] then
            _o9669[_o9675] = true
            table.insert(_o9668, {Name = _o9675, Replacement = _o9673 and _o9666 or "Hidden"})
          end
        end
        _o9672 = true
      until true
      if not _o9672 then
        break
      end
    end
    table.sort(_o9668, function(_o9676, _o9677)
      return #_o9676.Name > #_o9677.Name
    end)
    return _o9668
  end
  function _o8908.MaskIdentityText(_o9678, _o9679, _o9680, _o9681, _o9682)
    if _o9681 == "Extreme" and _o9679.Parent and _o9678.IdentityStatParents[_o9679.Parent.Name] then
      _o9680 = string.gsub(_o9680, "%d[%d,%.]*[KMBTkmbt]?", "???")
    end
    for _o9683, _o9684 in ipairs(_o9682) do
      _o9680 = string.gsub(_o9680, "%f[%w_]" .. string.gsub(_o9684.Name, "%p", "%%%0") .. "%f[^%w_]", (string.gsub(_o9684.Replacement, "%%", "%%%%")))
    end
    return _o9680
  end
  return _o8908
end
_o8318["Games/Rivals/Loader.lua"] = function(...)
  return function(_o9685)
    local _o9686 = {MainTabGroup = _o9685:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o9685:TabGroup({Name = "Player"}), ThirdTabGroup = _o9685:TabGroup({Name = "Universal"}), FourthTabGroup = _o9685:TabGroup({Name = "Utilities"}), FifthTabGroup = _o9685:TabGroup({Name = "Settings"})}
    local _o9687 = {Combat = _o9686.MainTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Assists = _o9686.MainTabGroup:Tab({Name = "Assists", Image = "rbxassetid://10734977012"}), Rage = _o9686.MainTabGroup:Tab({Name = "Rage", Image = "rbxassetid://10723376114"}), Unlocks = _o9686.MainTabGroup:Tab({Name = "Unlocks", Image = "rbxassetid://10723416652"}), Events = _o9686.MainTabGroup:Tab({Name = "Events", Image = "rbxassetid://10734966248"}), Player = _o9686.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o9686.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o9686.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o9686.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o9686.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o9686.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o9686.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o9686.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o9686.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o9686.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o9688 = {["Universal Aimbot"] = _o9687.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Aim Assist"] = _o9687.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Silent Aim"] = _o9687.Assists:Section({Side = "Left"}), ["Universal Triggerbot"] = _o9687.Assists:Section({Side = "Right", DisplayTitle = "Triggerbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Flickbot"] = _o9687.Assists:Section({Side = "Right", DisplayTitle = "Flickbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Bullet Tracers"] = _o9687.Assists:Section({Side = "Right"}), ["Ragebot"] = _o9687.Rage:Section({Side = "Left"}), ["Desync Character"] = _o9687.Rage:Section({Side = "Left"}), ["Weapon Modifications"] = _o9687.Rage:Section({Side = "Right"}), ["Utility Cheats"] = _o9687.Rage:Section({Side = "Right"}), ["Unlock All"] = _o9687.Unlocks:Section({Side = "Left"}), ["Identity Masking"] = _o9687.Unlocks:Section({Side = "Left"}), ["Player Spoofer"] = _o9687.Unlocks:Section({Side = "Right"}), ["Device Spoof"] = _o9687.Unlocks:Section({Side = "Right"}), ["Zombie Tower"] = _o9687.Events:Section({Side = "Left"}), ["Gargoyle Kill Aura"] = _o9687.Events:Section({Side = "Right"}), ["Gargoyle Utility"] = _o9687.Events:Section({Side = "Right"}), ["Movement Enhancements"] = _o9687.Player:Section({Side = "Left"}), ["Client Movement"] = _o9687.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o9687.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o9687.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o9687.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o9687.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Perception Options"] = _o9687.Visuals:Section({Side = "Right"}), ["Third Person"] = _o9687.Visuals:Section({Side = "Right"}), ["Extrasensory Perception"] = _o9687.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o9687.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o9687.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o9687.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o9687.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o9687.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o9687.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o9687.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o9687.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o9687.Preferences:Section({Side = "Left"}), ["Bullet Tracer Preferences"] = _o9687.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o9687.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o9687.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o9687.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o9687.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o9687.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o9687.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o9687.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o9687.Server:Section({Side = "Left"}), ["Server Information"] = _o9687.Server:Section({Side = "Left"}), ["Player Information"] = _o9687.Server:Section({Side = "Left"}), ["Staff Watch"] = _o9687.Server:Section({Side = "Right"}), ["Server Logs"] = _o9687.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o9687.Server:Section({Side = "Right"}), ["Developer Mode"] = _o9687.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o9687.Debug:Section({Side = "Right"}), ["Log Reports"] = _o9687.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o9687.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o9687.Settings:Section({Side = "Right"})}
    return {TabGroups = _o9686, AvailableTabs = _o9687, Sections = _o9688}
  end
end
_o8318["Games/Rivals/Pre.lua"] = function(...)
  if not getgenv()["779e613a-332c-4121-9e5a-5a11134dccaf"] then
    getgenv()["779e613a-332c-4121-9e5a-5a11134dccaf"] = true
    if getgenv().__NonomyRivalsSetmtBP ~= game and hookfunction and newcclosure and getrenv then
      getgenv().__NonomyRivalsSetmtBP = game
      local _o9696 = pcall(function()
        local _o9689, _o9690, _o9691, _o9692, _o9693 = nil, rawget, rawlen, type, game:GetService("Players").LocalPlayer
        _o9689 = hookfunction(getrenv().setmetatable, newcclosure(function(_o9694, _o9695)
          if _o9692(_o9695) == "table" and _o9690(_o9695, "__mode") == "kv" and _o9692(_o9694) == "table" and _o9691(_o9694) == 4 and _o9692(_o9690(_o9694, 1)) == "table" and _o9690(_o9694, 2) == 1 and _o9690(_o9694, 3) == "String" and _o9692(_o9690(_o9694, 4)) == "userdata" then
            return {false, 1, "String", _o9690(_o9694, 4) == _o9693 and _o9693 or nil}
          end
          return _o9689(_o9694, _o9695)
        end))
      end)
      if not _o9696 then
        getgenv().__NonomyRivalsSetmtBP = nil
      end
    end
  end
  getgenv().RivalsLibrary = require("Games/Rivals/Library/RivalsLibrary.lua")
end
if type(_o8316) == "function" then
  _o8316(_o8318, _o8317, _o8319, _o8320)
end
return true
