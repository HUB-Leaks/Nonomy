local _o8323 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o8324 = {}
local _o8325 = {}
local _o8326 = {["Games/Arsenal/Features/Auto Deploy.lua"] = "Auto Deploy", ["Games/Arsenal/Features/Bullet Tracers.lua"] = "Bullet Tracers", ["Games/Arsenal/Features/Character Enhancements.lua"] = "Character Enhancements", ["Games/Arsenal/Features/Damage Modifications.lua"] = "Damage Modifications", ["Games/Arsenal/Features/Drop Collector.lua"] = "Drop Collector", ["Games/Arsenal/Features/Gun Modifications.lua"] = "Gun Modifications", ["Games/Arsenal/Features/Hitbox Extender.lua"] = "Hitbox Extender", ["Games/Arsenal/Features/Identity Masking.lua"] = "Identity Masking", ["Games/Arsenal/Features/Kill Aura.lua"] = "Kill Aura", ["Games/Arsenal/Features/Silent Aim.lua"] = "Silent Aim", ["Games/Arsenal/Features/Unlock All.lua"] = "Unlock All"}
local _o8327 = {["Games/Arsenal/Features/Auto Deploy.lua"] = {}, ["Games/Arsenal/Features/Bullet Tracers.lua"] = {}, ["Games/Arsenal/Features/Character Enhancements.lua"] = {}, ["Games/Arsenal/Features/Damage Modifications.lua"] = {}, ["Games/Arsenal/Features/Drop Collector.lua"] = {}, ["Games/Arsenal/Features/Gun Modifications.lua"] = {}, ["Games/Arsenal/Features/Hitbox Extender.lua"] = {}, ["Games/Arsenal/Features/Identity Masking.lua"] = {}, ["Games/Arsenal/Features/Kill Aura.lua"] = {}, ["Games/Arsenal/Features/Silent Aim.lua"] = {}, ["Games/Arsenal/Features/Unlock All.lua"] = {}}
_o8325["Games/Arsenal/Addons/AimbotAddon.lua"] = function(...)
  local function _o8328(_o8329)
    if not _o8329 then
      return false
    end
    local _o8330 = _o8329:FindFirstChild("NRPBS")
    if not _o8330 then
      return false
    end
    local _o8331 = _o8330:FindFirstChild("Health")
    return _o8331 ~= nil and _o8331.Value > 0
  end
  local function _o8332(_o8333, _o8334, _o8335, _o8336)
    local _o8337, _o8338, _o8339, _o8340 = Utility:GetCamera(), _o8333.MousePosition or Vector2.new(Utility:GetMouse().X, Utility:GetMouse().Y), math.huge, nil
    for _o8341, _o8342 in ipairs(Utility:GetAllPlayers()) do
      local _o8343 = false
      repeat
        if _o8333.TeamCheck then
          if _o8333.TeamCheckCallback and _o8333.TeamCheckCallback(_o8342) then
            _o8343 = true
            break
          elseif ArsenalLibrary:IsTeammate(_o8342) then
            _o8343 = true
            break
          end
        end
        if not _o8342.Character or not _o8328(_o8342) then
          _o8343 = true
          break
        end
        local _o8344 = _o8342.Character:FindFirstChild("HumanoidRootPart")
        if not _o8344 then
          _o8343 = true
          break
        end
        local _o8345, _o8346 = _o8337:WorldToViewportPoint(_o8344.Position)
        if not _o8346 then
          _o8343 = true
          break
        end
        local _o8347, _o8348 = (_o8338 - Vector2.new(_o8345.X, _o8345.Y)).Magnitude, (_o8344.Position - _o8337.CFrame.Position).Magnitude
        if _o8334 and _o8347 > _o8334 then
          _o8343 = true
          break
        end
        if _o8336 and _o8348 > _o8336 then
          _o8343 = true
          break
        end
        if _o8335 and _o8348 < _o8335 then
          _o8343 = true
          break
        end
        if _o8347 < _o8339 then
          _o8339 = _o8347
          _o8340 = _o8342
        end
        _o8343 = true
      until true
      if not _o8343 then
        break
      end
    end
    return _o8340
  end
  return {FindTarget = function(_o8349)
    return _o8332(_o8349, _o8349.UseFOV and (_o8349.FOVRadius or 10000) or nil, nil, _o8349.MaxDistance or 100000)
  end, FindAssistTarget = function(_o8350)
      return _o8332(_o8350, _o8350.AssistRadius, _o8350.MinDistance, _o8350.MaxDistance)
    end, ValidateTarget = function(_o8351)
        if not _o8351 or not _o8351.Character then
          return false
        end
        if not _o8351.Character:FindFirstChild("HumanoidRootPart") then
          return false
        end
        return _o8328(_o8351)
      end}
end
_o8325["Games/Arsenal/Addons/ESPAddon.lua"] = function(...)
  local function _o8352(_o8353)
    local _o8354 = _o8353 and Services.Players:GetPlayerFromCharacter(_o8353)
    local _o8355 = _o8354 and _o8354:FindFirstChild("NRPBS")
    local _o8356, _o8357 = _o8355 and _o8355:FindFirstChild("Health"), _o8355 and _o8355:FindFirstChild("MaxHealth")
    if not _o8356 or not _o8357 then
      return nil, nil
    end
    return math.round(_o8356.Value), math.round(_o8357.Value)
  end
  return {GetHealth = function(_o8358)
    local _o8359, _o8360 = _o8352(_o8358)
    if not _o8359 then
      return "0/0"
    end
    return _o8359 .. "/" .. _o8360
  end, GetHealthBar = function(_o8361)
      local _o8362, _o8363 = _o8352(_o8361)
      if not _o8362 or _o8363 <= 0 then
        return 0
      end
      return math.clamp(_o8362 / _o8363, 0, 1)
    end}
end
_o8325["Games/Arsenal/Addons/UniversalAddon.lua"] = function(...)
  local _o8364 = {}
  function _o8364.PrepareMover(_o8365)
    if _o8365:IsA("BodyVelocity") then
      _o8365.Name = "WindEffect"
    end
  end
  function _o8364.GetMoveDirection(_o8366)
    local _o8367, _o8368 = ArsenalLibrary:GetMoveVector(), Utility:GetCamera()
    local _o8369, _o8370 = _o8368.CFrame.LookVector * Vector3.new(1, 0, 1), _o8368.CFrame.RightVector * Vector3.new(1, 0, 1)
    if not _o8367 or _o8369.Magnitude == 0 or _o8370.Magnitude == 0 then
      return _o8366.MoveDirection
    end
    local _o8371 = _o8369.Unit * -_o8367.Z + _o8370.Unit * _o8367.X
    return _o8371.Magnitude > 1 and _o8371.Unit or _o8371
  end
  function _o8364.ApplyAirControl()
    local _o8372 = ArsenalLibrary:GetMoveFunctionHolders()
    for _o8373, _o8374 in ipairs(_o8372) do
      local _o8375 = _o8374.Original
      _o8374.Wrapper = function(_o8376, _o8377, ...)
        if ArsenalLibrary:IsAirborne() then
          _o8377 = ArsenalLibrary:GetMoveVector() or _o8377
        end
        return _o8375(_o8376, _o8377, ...)
      end
      debug.setupvalue(_o8374.Function, _o8374.Index, _o8374.Wrapper)
    end
    return _o8372
  end
  function _o8364.RestoreAirControl(_o8378)
    for _o8379, _o8380 in ipairs(_o8378 or {}) do
      if debug.getupvalue(_o8380.Function, _o8380.Index) == _o8380.Wrapper then
        debug.setupvalue(_o8380.Function, _o8380.Index, _o8380.Original)
      end
    end
  end
  function _o8364.ApplySpinBot(_o8381, _o8382)
    if not _o8381 then
      local _o8383 = ArsenalLibrary:GetSchedulerEntry("CharacterLookUpdate")
      local _o8384, _o8385 = _o8383 and _o8383.func, Services.Workspace.CurrentCamera
      local _o8386 = _o8384 and ArsenalLibrary:GetUpvalueIndex(_o8384, _o8385)
      if not _o8386 then
        return nil
      end
      _o8381 = {Entry = _o8383, Original = _o8384, Yaw = 0, Clock = os.clock()}
      local _o8387 = ArsenalLibrary:CreateCameraProxy(_o8385, function()
        return _o8381.LookCFrame
      end)
      _o8381.Wrapper = function(...)
        local _o8388 = debug.getupvalue(_o8384, _o8386)
        debug.setupvalue(_o8384, _o8386, _o8387)
        local _o8389, _o8390 = pcall(_o8384, ...)
        debug.setupvalue(_o8384, _o8386, _o8388)
        if not _o8389 then
          error(_o8390, 0)
        end
      end
      _o8383.func = _o8381.Wrapper
    end
    local _o8391, _o8392 = os.clock(), Utility:GetCharacterTimeout()
    local _o8393, _o8394 = _o8392 and _o8392:FindFirstChildOfClass("Humanoid"), _o8392 and _o8392:FindFirstChild("HumanoidRootPart")
    _o8381.Yaw = (_o8381.Yaw + math.rad(_o8382) * 60 * (_o8391 - _o8381.Clock)) % (math.pi * 2)
    _o8381.Clock = _o8391
    _o8381.LookCFrame = ArsenalLibrary:GetSpinLookCFrame(Utility:GetCamera().CFrame.Position, _o8381.Yaw)
    if _o8393 and _o8394 then
      _o8393.AutoRotate = false
      _o8394.CFrame = CFrame.new(_o8394.Position) * CFrame.Angles(0, _o8381.Yaw, 0)
      _o8381.Humanoid = _o8393
    end
    return _o8381
  end
  function _o8364.RestoreSpinBot(_o8395)
    if not _o8395 then
      return
    end
    if _o8395.Entry.func == _o8395.Wrapper then
      _o8395.Entry.func = _o8395.Original
    end
    if _o8395.Humanoid then
      _o8395.Humanoid.AutoRotate = true
    end
  end
  function _o8364.SetMouseUnlocked(_o8396)
    local _o8397 = Utility:GetPlayer():FindFirstChildOfClass("PlayerGui")
    if not _o8397 then
      return false
    end
    if _o8364.MenuMarker then
      pcall(_o8364.MenuMarker.Destroy, _o8364.MenuMarker)
      _o8364.MenuMarker = nil
    end
    if _o8396 then
      local _o8398 = Instance.new("ScreenGui")
      _o8398.Name = "Flags"
      _o8398.Enabled = true
      _o8398.ResetOnSpawn = false
      _o8398.Parent = _o8397
      _o8364.MenuMarker = _o8398
    end
    return true
  end
  return _o8364
end
_o8325["Games/Arsenal/Features/Auto Deploy.lua"] = function(...)
  local _o8399 = "Auto Deploy"
  Sections[_o8399]:Toggle({Name = "Enable Auto Deploy", KeybindEnabled = true, Default = false, Callback = function(_o8400)
    if not _o8400 then
      Utility:KillMaidInstance("AutoDeploy")
      return
    end
    Maid.AutoDeploy = task.spawn(function()
      local _o8401
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Deploy"].State do
        local _o8402 = NonomyLibrary:ReturnFeatures()
        if ArsenalLibrary:IsDeployed() then
          _o8401 = nil
        else
          _o8401 = _o8401 or os.clock()
          if os.clock() - _o8401 >= _o8402["Deploy_Delay"]:GetValue() then
            local _o8403 = ArsenalLibrary:GetTeamButton(_o8402["Deploy_Team"]:GetSelected())
            local _o8404 = not _o8403 and ArsenalLibrary:GetPlayButton()
            if _o8403 then
              ArsenalLibrary:FireButton(_o8403, "MouseButton1Down")
              task.wait(2)
            elseif _o8404 then
              ArsenalLibrary:FireButton(_o8404, "MouseButton1Click")
              task.wait(1)
            end
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o8399]:Slider({Name = "Deploy Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 10, Default = 0, Callback = function(_o8405)
  end}, "WriteHere")
  Sections[_o8399]:Dropdown({Name = "Deploy Team", Search = false, Multi = false, Required = true, Options = {"Any", "Blue", "Red", "Green", "Yellow"}, Default = 1, Callback = function(_o8406)
  end}, "WriteHere")
end
_o8325["Games/Arsenal/Features/Bullet Tracers.lua"] = function(...)
  local _o8407 = "Bullet Tracers"
  Sections[_o8407]:Toggle({Name = "Enable Bullet Tracers", KeybindEnabled = true, Default = false, Callback = function(_o8408)
    if not _o8408 then
      Utility:KillMaidInstance("BulletTracers")
      Utility:KillMaidInstance("BulletTracerContainer")
      Utility:KillMaidInstance("BulletTracerCastHook")
      return
    end
    local _o8409 = ArsenalLibrary:GetCastModule()
    if not _o8409 then
      Utility:Notify(false, "Couldn't find the game's bullet cast.")
      return
    end
    local _o8410, _o8411, _o8412 = Instance.new("Folder"), {}, {}
    _o8410.Name = "NonomyBulletTracers"
    _o8410.Parent = Services.Workspace
    Maid.BulletTracerContainer = _o8410
    Utility:KillMaidInstance("BulletTracerCastHook")
    Utility:HookField(_o8409, "cast", "ArsenalBulletTracers", function(_o8413, _o8414, _o8415)
      local _o8416 = table.pack(_o8413(_o8414, _o8415))
      if ArsenalLibrary:IsBulletRay(_o8414) then
        local _o8417 = _o8412[#_o8412]
        if _o8417 and _o8417.Origin == _o8414.Origin and _o8417.Direction == _o8414.Direction then
          table.remove(_o8412)
        end
        table.insert(_o8412, {Origin = _o8414.Origin, Direction = _o8414.Direction, EndPoint = _o8416[2]})
      end
      return table.unpack(_o8416, 1, _o8416.n)
    end)
    Maid.BulletTracerCastHook = function()
      Utility:HookField(_o8409, "cast", "ArsenalBulletTracers", nil)
    end
    Maid.BulletTracers = Services.RunService.RenderStepped:Connect(function()
      local _o8418 = NonomyLibrary:ReturnFeatures()
      if #_o8412 > 0 then
        local _o8419 = {Thickness = _o8418["Bullet_Tracer_Thickness"]:GetValue(), Transparency = _o8418["Bullet_Tracer_Transparency"]:GetValue(), Material = _o8418["Bullet_Tracer_Material"]:GetSelected(), Color = _o8418["Bullet_Tracer_Effects"]:IsSelected("Rainbow") and ScreenLibrary.GetRainbow(_o8418["Bullet_Tracer_Rainbow_Speed"]:GetValue()) or _o8418["Bullet_Tracer_Color"].Color, StartOffset = _o8418["Bullet_Tracer_Start_Offset"]:GetValue(), Limit = _o8418["Bullet_Tracer_Limit"]:GetValue()}
        for _o8420, _o8421 in ipairs(_o8412) do
          UniversalLibrary.SpawnTracer(_o8411, _o8410, _o8421.Origin, _o8421.EndPoint, _o8419)
        end
        table.clear(_o8412)
      end
      UniversalLibrary.StepTracers(_o8411, _o8418["Bullet_Tracer_Duration"]:GetValue(), _o8418["Bullet_Tracer_Fade"].State, _o8418["Bullet_Tracer_Effects"]:IsSelected("Shrink"))
    end)
  end}, "WriteHere")
  Sections[_o8407]:Button({Name = "Customize Bullet Tracers", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "WriteHere")
  Sections[_o8407]:Slider({Name = "Start Offset", DisplayMethod = "Tenths", Minimum = 0, Maximum = 25, Default = 6, Callback = function(_o8422)
  end}, "Bullet_Tracer_Start_Offset")
  Sections[_o8407]:Slider({Name = "Tracer Limit", DisplayMethod = "Round", Minimum = 5, Maximum = 300, Default = 80, Callback = function(_o8423)
  end}, "Bullet_Tracer_Limit")
end
_o8325["Games/Arsenal/Features/Character Enhancements.lua"] = function(...)
  local _o8424 = "Character Enhancements"
  Sections[_o8424]:Toggle({Name = "Enable No Knockback", KeybindEnabled = true, Default = false, Callback = function(_o8425)
    if not _o8425 then
      Utility:KillMaidInstance("NoKnockback")
      Utility:KillMaidInstance("NoKnockbackMarker")
      return
    end
    Maid.NoKnockback = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_No_Knockback"].State do
        local _o8426 = ArsenalLibrary:EnsureCharacterMarker(ArsenalLibrary.KnockbackMarkerName)
        if _o8426 then
          Maid.NoKnockbackMarker = _o8426
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o8424]:Toggle({Name = "Enable No Stun", KeybindEnabled = true, Default = false, Callback = function(_o8427)
    if not _o8427 then
      Utility:KillMaidInstance("NoStun")
      return
    end
    Maid.NoStun = Services.RunService.Heartbeat:Connect(function()
      ArsenalLibrary:ClearCharacterMarkers(ArsenalLibrary.StunMarkerName)
    end)
  end}, "WriteHere")
end
_o8325["Games/Arsenal/Features/Damage Modifications.lua"] = function(...)
  local _o8428 = "Damage Modifications"
  Sections[_o8428]:Toggle({Name = "Enable Pellet Change", KeybindEnabled = true, Default = false, Callback = function(_o8429)
    if not _o8429 then
      Utility:KillMaidInstance("PelletChange")
      Utility:KillMaidInstance("PelletChangeRestore")
      Utility:KillMaidInstance("PelletChangeProjectiles")
      return
    end
    Utility:KillMaidInstance("PelletChangeRestore")
    Utility:KillMaidInstance("PelletChangeProjectiles")
    local _o8430 = {}
    ArsenalLibrary:SaveValues(ArsenalLibrary:GetWeaponValues(ArsenalLibrary.PelletValueNames), _o8430)
    Maid.PelletChangeRestore = function()
      ArsenalLibrary:RestoreValues(_o8430)
    end
    local _o8431, _o8432, _o8433 = ArsenalLibrary:GetProjectileShooter()
    if _o8431 then
      local _o8434
      _o8434 = function(...)
        local _o8435 = NonomyLibrary:ReturnFeatures()
        local _o8436 = _o8435["Pellet_Type"]:IsSelected("All Guns") and _o8435["Pellet_Multiplier"]:GetValue() or 1
        for _o8437 = 1, _o8436 do
          _o8433(...)
        end
      end
      debug.setupvalue(_o8431, _o8432, _o8434)
      Maid.PelletChangeProjectiles = function()
        if debug.getupvalue(_o8431, _o8432) == _o8434 then
          debug.setupvalue(_o8431, _o8432, _o8433)
        end
      end
    end
    Maid.PelletChange = task.spawn(function()
      local _o8438, _o8439
      while NonomyLibrary:ReturnFeatures()["Enable_Pellet_Change"].State do
        local _o8440 = NonomyLibrary:ReturnFeatures()
        local _o8441, _o8442 = _o8440["Pellet_Multiplier"]:GetValue(), _o8440["Pellet_Type"]:IsSelected("Shotguns Only")
        if _o8441 ~= _o8438 or _o8442 ~= _o8439 then
          _o8438, _o8439 = _o8441, _o8442
          ArsenalLibrary:ScalePelletValues(_o8430, _o8441, _o8442)
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8428]:Slider({Name = "Pellet Multiplier", DisplayMethod = "Round", Minimum = 1, Maximum = 5, Default = 2, Callback = function(_o8443)
  end}, "WriteHere")
  Sections[_o8428]:Dropdown({Name = "Pellet Type", Search = false, Multi = false, Required = true, Options = {"Shotguns Only", "All Guns"}, Default = 1, Callback = function(_o8444)
  end}, "WriteHere")
  Sections[_o8428]:Divider()
  Sections[_o8428]:Toggle({Name = "Enable Crit Headshots", KeybindEnabled = true, Default = false, Callback = function(_o8445)
    if not _o8445 then
      Utility:KillMaidInstance("CritHeadshotsRestore")
      return
    end
    Utility:KillMaidInstance("CritHeadshotsRestore")
    local _o8446 = ArsenalLibrary.CritMarker
    local _o8447 = ArsenalLibrary:AddWeaponMarkers(_o8446.Name, _o8446.ClassName, _o8446.Value)
    Maid.CritHeadshotsRestore = function()
      ArsenalLibrary:RemoveInstances(_o8447)
    end
  end}, "WriteHere")
  Sections[_o8428]:Toggle({Name = "Enable Penetration", KeybindEnabled = true, Default = false, Callback = function(_o8448)
    if not _o8448 then
      Utility:KillMaidInstance("PenetrationRestore")
      return
    end
    Utility:KillMaidInstance("PenetrationRestore")
    local _o8449 = ArsenalLibrary.PenetrationMarker
    local _o8450 = ArsenalLibrary:AddWeaponMarkers(_o8449.Name, _o8449.ClassName, _o8449.Value)
    Maid.PenetrationRestore = function()
      ArsenalLibrary:RemoveInstances(_o8450)
    end
  end}, "WriteHere")
  Sections[_o8428]:Divider()
  Sections[_o8428]:Toggle({Name = "Enable Melee Reach", KeybindEnabled = true, Default = false, Callback = function(_o8451)
    if not _o8451 then
      Utility:KillMaidInstance("MeleeReach")
      Utility:KillMaidInstance("MeleeReachRestore")
      return
    end
    Utility:KillMaidInstance("MeleeReachRestore")
    local _o8452 = {}
    ArsenalLibrary:SaveValues(ArsenalLibrary:GetMeleeRangeValues(), _o8452)
    Maid.MeleeReachRestore = function()
      ArsenalLibrary:RestoreValues(_o8452)
    end
    Maid.MeleeReach = task.spawn(function()
      local _o8453
      while NonomyLibrary:ReturnFeatures()["Enable_Melee_Reach"].State do
        local _o8454 = NonomyLibrary:ReturnFeatures()["Melee_Reach_Distance"]:GetValue()
        if _o8454 ~= _o8453 then
          _o8453 = _o8454
          ArsenalLibrary:RaiseValues(_o8452, _o8454)
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8428]:Slider({Name = "Melee Reach Distance", DisplayMethod = "Tenths", Minimum = 6, Maximum = 14, Default = 12, Callback = function(_o8455)
  end}, "WriteHere")
end
_o8325["Games/Arsenal/Features/Drop Collector.lua"] = function(...)
  local _o8456 = "Drop Collector"
  Sections[_o8456]:Toggle({Name = "Enable Drop Collector", KeybindEnabled = true, Default = false, Callback = function(_o8457)
    if not _o8457 then
      Utility:KillMaidInstance("DropCollector")
      return
    end
    Maid.DropCollector = task.spawn(function()
      local _o8458 = setmetatable({}, {__mode = "k"})
      while NonomyLibrary:ReturnFeatures()["Enable_Drop_Collector"].State do
        local _o8459 = NonomyLibrary:ReturnFeatures()
        local _o8460, _o8461, _o8462 = _o8459["Only_When_Needed"].State, {Health = ArsenalLibrary:GetHealthPercent() < _o8459["Health_Threshold"]:GetValue(), Ammo = ArsenalLibrary:GetAmmoPercent() < _o8459["Ammo_Threshold"]:GetValue()}, {}
        for _o8463, _o8464 in pairs(_o8459["Collect_Drops"]:GetOptions()) do
          if _o8464 and (not _o8460 or _o8461[_o8463]) then
            _o8462[ArsenalLibrary.DropNames[_o8463]] = true
          end
        end
        local _o8465 = next(_o8462) and ArsenalLibrary:IsAlive(Utility:GetPlayer()) and ArsenalLibrary:GetClosestDrop(_o8462, _o8459["Max_Collect_Distance"]:GetValue(), _o8458)
        if _o8465 then
          ArsenalLibrary:CollectDrop(_o8465, _o8459["Collect_Method"]:GetSelected(), _o8459["Return_After_Collecting"].State)
          _o8458[_o8465] = os.clock() + 3
        end
        task.wait(_o8459["Collect_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8456]:CheckBox({Name = "Only When Needed", Default = true, Callback = function(_o8466)
  end}, "WriteHere")
  Sections[_o8456]:CheckBox({Name = "Return After Collecting", Default = true, Callback = function(_o8467)
  end}, "WriteHere")
  Sections[_o8456]:Slider({Name = "Health Threshold", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 80, Callback = function(_o8468)
  end}, "WriteHere")
  Sections[_o8456]:Slider({Name = "Ammo Threshold", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o8469)
  end}, "WriteHere")
  Sections[_o8456]:Slider({Name = "Max Collect Distance", DisplayMethod = "Round", Minimum = 10, Maximum = 2000, Default = 500, Callback = function(_o8470)
  end}, "WriteHere")
  Sections[_o8456]:Slider({Name = "Collect Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.29999999999999999, Callback = function(_o8471)
  end}, "WriteHere")
  Sections[_o8456]:Dropdown({Name = "Collect Method", Search = false, Multi = false, Required = true, Options = {"Touch", "Teleport"}, Default = 1, Callback = function(_o8472)
  end}, "WriteHere")
  Sections[_o8456]:Dropdown({Name = "Collect Drops", Search = false, Multi = true, Required = true, Options = {"Health", "Ammo"}, Default = {"Health", "Ammo"}, Callback = function(_o8473)
  end}, "WriteHere")
end
_o8325["Games/Arsenal/Features/Gun Modifications.lua"] = function(...)
  local _o8474 = "Gun Modifications"
  Sections[_o8474]:Toggle({Name = "Enable Fire Rate Change", KeybindEnabled = true, Default = false, Callback = function(_o8475)
    if not _o8475 then
      Utility:KillMaidInstance("FireRateChange")
      Utility:KillMaidInstance("FireRateChangeRestore")
      return
    end
    Utility:KillMaidInstance("FireRateChangeRestore")
    local _o8476 = {}
    ArsenalLibrary:SaveValues(ArsenalLibrary:GetWeaponValues(ArsenalLibrary.FireRateValueNames), _o8476)
    Maid.FireRateChangeRestore = function()
      ArsenalLibrary:RestoreValues(_o8476)
    end
    Maid.FireRateChange = task.spawn(function()
      local _o8477
      while NonomyLibrary:ReturnFeatures()["Enable_Fire_Rate_Change"].State do
        local _o8478 = NonomyLibrary:ReturnFeatures()
        local _o8479 = _o8478["Fire_Rate_Type"]:IsSelected("No Cooldown") and 0 or 1 - _o8478["Reduced_Fire_Cooldown"]:GetValue() / 100
        if _o8479 ~= _o8477 then
          _o8477 = _o8479
          ArsenalLibrary:ScaleValues(_o8476, _o8479, ArsenalLibrary.MinimumFireRate)
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8474]:Slider({Name = "Reduced Fire Cooldown", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o8480)
  end}, "WriteHere")
  Sections[_o8474]:Dropdown({Name = "Fire Rate Type", Search = false, Multi = false, Required = true, Options = {"No Cooldown", "Reduced Cooldown"}, Default = 1, Callback = function(_o8481)
  end}, "WriteHere")
  Sections[_o8474]:Divider()
  Sections[_o8474]:Toggle({Name = "Enable Reload Change", KeybindEnabled = true, Default = false, Callback = function(_o8482)
    if not _o8482 then
      Utility:KillMaidInstance("ReloadChange")
      Utility:KillMaidInstance("ReloadChangeRestore")
      return
    end
    Utility:KillMaidInstance("ReloadChangeRestore")
    local _o8483 = {}
    ArsenalLibrary:SaveValues(ArsenalLibrary:GetWeaponValues(ArsenalLibrary.ReloadValueNames), _o8483)
    Maid.ReloadChangeRestore = function()
      ArsenalLibrary:RestoreValues(_o8483)
    end
    Maid.ReloadChange = task.spawn(function()
      local _o8484
      while NonomyLibrary:ReturnFeatures()["Enable_Reload_Change"].State do
        local _o8485 = NonomyLibrary:ReturnFeatures()
        local _o8486 = _o8485["Reload_Type"]:IsSelected("Instant Reload") and 0 or 1 - _o8485["Reduced_Reload_Amount"]:GetValue() / 100
        if _o8486 ~= _o8484 then
          _o8484 = _o8486
          ArsenalLibrary:ScaleValues(_o8483, _o8486)
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8474]:Slider({Name = "Reduced Reload Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o8487)
  end}, "WriteHere")
  Sections[_o8474]:Dropdown({Name = "Reload Type", Search = false, Multi = false, Required = true, Options = {"Instant Reload", "Reduced Reload"}, Default = 1, Callback = function(_o8488)
  end}, "WriteHere")
  Sections[_o8474]:Divider()
  Sections[_o8474]:Toggle({Name = "Enable Equip Change", KeybindEnabled = true, Default = false, Callback = function(_o8489)
    if not _o8489 then
      Utility:KillMaidInstance("EquipChange")
      Utility:KillMaidInstance("EquipChangeRestore")
      return
    end
    Utility:KillMaidInstance("EquipChangeRestore")
    local _o8490 = {}
    ArsenalLibrary:SaveValues(ArsenalLibrary:GetWeaponValues(ArsenalLibrary.EquipValueNames), _o8490)
    Maid.EquipChangeRestore = function()
      ArsenalLibrary:RestoreValues(_o8490)
    end
    Maid.EquipChange = task.spawn(function()
      local _o8491
      while NonomyLibrary:ReturnFeatures()["Enable_Equip_Change"].State do
        local _o8492 = NonomyLibrary:ReturnFeatures()
        local _o8493 = _o8492["Equip_Type"]:IsSelected("Instant Equip") and 0 or 1 - _o8492["Reduced_Equip_Amount"]:GetValue() / 100
        if _o8493 ~= _o8491 then
          _o8491 = _o8493
          ArsenalLibrary:ScaleValues(_o8490, _o8493)
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8474]:Slider({Name = "Reduced Equip Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o8494)
  end}, "WriteHere")
  Sections[_o8474]:Dropdown({Name = "Equip Type", Search = false, Multi = false, Required = true, Options = {"Instant Equip", "Reduced Equip"}, Default = 1, Callback = function(_o8495)
  end}, "WriteHere")
  Sections[_o8474]:Divider()
  Sections[_o8474]:Toggle({Name = "Enable Recoil Change", KeybindEnabled = true, Default = false, Callback = function(_o8496)
    if not _o8496 then
      Utility:KillMaidInstance("RecoilChange")
      Utility:KillMaidInstance("RecoilChangeRestore")
      return
    end
    Utility:KillMaidInstance("RecoilChangeRestore")
    local _o8497 = {}
    ArsenalLibrary:SaveValues(ArsenalLibrary:GetWeaponValues(ArsenalLibrary.RecoilValueNames), _o8497)
    Maid.RecoilChangeRestore = function()
      ArsenalLibrary:RestoreValues(_o8497)
    end
    Maid.RecoilChange = task.spawn(function()
      local _o8498
      while NonomyLibrary:ReturnFeatures()["Enable_Recoil_Change"].State do
        local _o8499 = NonomyLibrary:ReturnFeatures()
        local _o8500 = _o8499["Recoil_Type"]:IsSelected("No Recoil") and 0 or 1 - _o8499["Reduced_Recoil_Amount"]:GetValue() / 100
        if _o8500 ~= _o8498 then
          _o8498 = _o8500
          ArsenalLibrary:ScaleValues(_o8497, _o8500)
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8474]:Slider({Name = "Reduced Recoil Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o8501)
  end}, "WriteHere")
  Sections[_o8474]:Dropdown({Name = "Recoil Type", Search = false, Multi = false, Required = true, Options = {"No Recoil", "Reduced Recoil"}, Default = 1, Callback = function(_o8502)
  end}, "WriteHere")
  Sections[_o8474]:Divider()
  Sections[_o8474]:Toggle({Name = "Enable Spread Change", KeybindEnabled = true, Default = false, Callback = function(_o8503)
    if not _o8503 then
      Utility:KillMaidInstance("SpreadChange")
      Utility:KillMaidInstance("SpreadChangeRestore")
      return
    end
    Utility:KillMaidInstance("SpreadChangeRestore")
    local _o8504 = {}
    ArsenalLibrary:SaveValues(ArsenalLibrary:GetWeaponValues(ArsenalLibrary.SpreadValueNames), _o8504)
    Maid.SpreadChangeRestore = function()
      ArsenalLibrary:RestoreValues(_o8504)
    end
    Maid.SpreadChange = task.spawn(function()
      local _o8505
      while NonomyLibrary:ReturnFeatures()["Enable_Spread_Change"].State do
        local _o8506 = NonomyLibrary:ReturnFeatures()
        local _o8507 = _o8506["Spread_Type"]:IsSelected("No Spread") and 0 or 1 - _o8506["Reduced_Spread_Amount"]:GetValue() / 100
        if _o8507 ~= _o8505 then
          _o8505 = _o8507
          ArsenalLibrary:ScaleValues(_o8504, _o8507)
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8474]:Slider({Name = "Reduced Spread Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o8508)
  end}, "WriteHere")
  Sections[_o8474]:Dropdown({Name = "Spread Type", Search = false, Multi = false, Required = true, Options = {"No Spread", "Reduced Spread"}, Default = 1, Callback = function(_o8509)
  end}, "WriteHere")
  Sections[_o8474]:Divider()
  Sections[_o8474]:Toggle({Name = "Enable Force Auto", KeybindEnabled = true, Default = false, Callback = function(_o8510)
    if not _o8510 then
      Utility:KillMaidInstance("ForceAuto")
      Utility:KillMaidInstance("ForceAutoRestore")
      return
    end
    Utility:KillMaidInstance("ForceAutoRestore")
    local _o8511, _o8512, _o8513 = {}, ArsenalLibrary:GetWeaponValues(ArsenalLibrary.AutoValueNames), ArsenalLibrary.ChargeMarker
    local _o8514 = ArsenalLibrary:AddWeaponMarkers(_o8513.Name, nil, nil, _o8513.RequiredChild)
    Maid.ForceAutoRestore = function()
      ArsenalLibrary:RestoreValues(_o8511)
      ArsenalLibrary:RemoveInstances(_o8514)
      ArsenalLibrary:SyncFireMode()
    end
    ArsenalLibrary:SaveValues(_o8512, _o8511)
    ArsenalLibrary:SetValues(_o8512, true)
    Maid.ForceAuto = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Force_Auto"].State do
        ArsenalLibrary:SyncFireMode()
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8474]:Toggle({Name = "Enable Infinite Ammo", KeybindEnabled = true, Default = false, Callback = function(_o8515)
    if not _o8515 then
      Utility:KillMaidInstance("InfiniteAmmoRestore")
      return
    end
    Utility:KillMaidInstance("InfiniteAmmoRestore")
    local _o8516 = ArsenalLibrary:AddWeaponMarkers(ArsenalLibrary.InfiniteMarkerName)
    Maid.InfiniteAmmoRestore = function()
      ArsenalLibrary:RemoveInstances(_o8516)
    end
  end}, "WriteHere")
end
_o8325["Games/Arsenal/Features/Hitbox Extender.lua"] = function(...)
  local _o8517 = "Hitbox Extender"
  Sections[_o8517]:Toggle({Name = "Enable Hitbox Extender", KeybindEnabled = true, Default = false, Callback = function(_o8518)
    if not _o8518 then
      Utility:KillMaidInstance("HitboxExtender")
      Utility:KillMaidInstance("HitboxExtenderCastHook")
      Utility:KillMaidInstance("HitboxExtenderContainer")
      return
    end
    local _o8519 = ArsenalLibrary:GetCastModule()
    if not _o8519 then
      Utility:Notify(false, "Couldn't find the game's bullet cast.")
      return
    end
    local _o8520, _o8521, _o8522 = Instance.new("Folder"), {}, {}
    _o8520.Name = "NonomyHitboxes"
    _o8520.Parent = Services.Workspace
    Maid.HitboxExtenderContainer = _o8520
    Utility:KillMaidInstance("HitboxExtenderCastHook")
    Utility:HookField(_o8519, "cast", "ArsenalHitboxExtender", function(_o8523, _o8524, _o8525)
      local _o8526 = Maid.KillAuraState
      if _o8526 and _o8526.Part or (_o8524.Origin - Utility:GetCamera().CFrame.Position).Magnitude > ArsenalLibrary.CameraOriginTolerance then
        return _o8523(_o8524, _o8525)
      end
      local _o8527, _o8528 = ArsenalLibrary:FindVirtualHit(_o8524, _o8521, NonomyLibrary:ReturnFeatures()["Hitbox_Size"]:GetValue())
      if not _o8527 or not ArsenalLibrary:IsPathClear(_o8524.Origin, _o8524.Direction.Unit, _o8528, _o8525, _o8527.Parent) then
        return _o8523(_o8524, _o8525)
      end
      return _o8523(ArsenalLibrary:RedirectCast(_o8524, _o8525, _o8527))
    end)
    Maid.HitboxExtenderCastHook = function()
      Utility:HookField(_o8519, "cast", "ArsenalHitboxExtender", nil)
    end
    Maid.HitboxExtender = Services.RunService.Heartbeat:Connect(function()
      local _o8529 = NonomyLibrary:ReturnFeatures()
      local _o8530, _o8531 = _o8529["Hitbox_Size"]:GetValue(), {}
      _o8521 = ArsenalLibrary:GetHitboxCandidates(_o8529["Hitbox_Parts"]:GetOptions(), _o8529["Max_Hitbox_Distance"]:GetValue(), _o8529["Hitbox_Team_Check"].State, _o8529["Ignore_Dead_Players"].State, _o8529["Hitbox_Ignored_Players"]:GetSelectedPlayers())
      for _o8532, _o8533 in ipairs(_o8521) do
        _o8531[_o8533] = true
        _o8522[_o8533] = ArsenalLibrary:UpdateHitboxAdornment(_o8522[_o8533], _o8533, _o8530, _o8529["Hitbox_Color"].Color, _o8529["Hitbox_Transparency"]:GetValue(), _o8529["Show_Hitbox"].State, _o8520)
      end
      for _o8534, _o8535 in pairs(_o8522) do
        if not _o8531[_o8534] then
          _o8535:Destroy()
          _o8522[_o8534] = nil
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8517]:CheckBox({Name = "Team Check", Default = true, Callback = function(_o8536)
  end}, "Hitbox_Team_Check")
  Sections[_o8517]:CheckBox({Name = "Ignore Dead Players", Default = true, Callback = function(_o8537)
  end}, "WriteHere")
  Sections[_o8517]:Slider({Name = "Max Hitbox Distance", DisplayMethod = "Round", Minimum = 10, Maximum = 2000, Default = 1000, Callback = function(_o8538)
  end}, "WriteHere")
  Sections[_o8517]:Dropdown({Name = "Hitbox Parts", Search = false, Multi = true, Required = true, Options = {"Head", "Body"}, Default = {"Head"}, Callback = function(_o8539)
  end}, "WriteHere")
  Sections[_o8517]:PlayerDropdown({Name = "Hitbox Ignored Players", Search = true, Multi = true, Required = false, IncludeSelf = false, Callback = function(_o8540)
  end}, "WriteHere")
  Sections[_o8517]:Divider()
  Sections[_o8517]:CheckBox({Name = "Show Hitbox", Default = true, Callback = function(_o8541)
  end}, "WriteHere")
  Sections[_o8517]:Slider({Name = "Hitbox Size", DisplayMethod = "Tenths", Minimum = 1, Maximum = 15, Default = 10, Callback = function(_o8542)
  end}, "WriteHere")
  Sections[_o8517]:Slider({Name = "Hitbox Transparency", DisplayMethod = "Hundredths", Minimum = 0, Maximum = 1, Default = 0.90000000000000002, Callback = function(_o8543)
  end}, "WriteHere")
  Sections[_o8517]:ColorPicker({Name = "Hitbox Color", Default = Color3.fromRGB(255, 0, 0), Callback = function(_o8544)
  end}, "WriteHere")
end
_o8325["Games/Arsenal/Features/Identity Masking.lua"] = function(...)
  local _o8545 = "Identity Masking"
  Sections[_o8545]:Toggle({Name = "Enable Hide Identity", KeybindEnabled = true, Default = false, Callback = function(_o8546)
    if not _o8546 then
      Utility:KillMaidInstance("HideIdentity")
      Utility:KillMaidInstance("HideIdentityRestore")
      return
    end
    Utility:KillMaidInstance("HideIdentity")
    Utility:KillMaidInstance("HideIdentityRestore")
    local _o8547 = {Settings = nil, Connections = {}, Watched = setmetatable({}, {__mode = "k"}), Originals = setmetatable({}, {__mode = "k"}), Shown = setmetatable({}, {__mode = "k"})}
    Maid.HideIdentityRestore = function()
      ArsenalLibrary:RestoreIdentity(_o8547)
    end
    Maid.HideIdentity = task.spawn(function()
      local _o8548
      while NonomyLibrary:ReturnFeatures()["Enable_Hide_Identity"].State do
        local _o8549 = NonomyLibrary:ReturnFeatures()
        local _o8550 = _o8549["Spoof_Name"].State and _o8549["Spoofed_Name"]:GetInput() or ""
        local _o8551 = ArsenalLibrary:GetIdentitySettings(_o8549["Hide_Other_Players"].State, _o8549["Hide_Level"].State, _o8549["Hide_Avatar"].State, _o8550 ~= "" and _o8550 or "Hidden")
        if _o8548 ~= _o8551.Key then
          _o8548 = _o8551.Key
          _o8547.Settings = _o8551
          if #_o8547.Connections == 0 then
            for _o8552, _o8553 in ipairs(ArsenalLibrary:GetIdentityRoots()) do
              table.insert(_o8547.Connections, _o8553.DescendantAdded:Connect(function(_o8554)
                ArsenalLibrary:WatchIdentityObject(_o8554, _o8547)
              end))
              for _o8555, _o8556 in ipairs(_o8553:GetDescendants()) do
                ArsenalLibrary:WatchIdentityObject(_o8556, _o8547)
              end
            end
          end
          for _o8557 in pairs(_o8547.Watched) do
            ArsenalLibrary:MaskIdentityObject(_o8557, _o8547)
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o8545]:CheckBox({Name = "Hide Other Players", Default = false, Callback = function(_o8558)
  end}, "WriteHere")
  Sections[_o8545]:CheckBox({Name = "Hide Level", Default = true, Callback = function(_o8559)
  end}, "WriteHere")
  Sections[_o8545]:CheckBox({Name = "Hide Avatar", Default = true, Callback = function(_o8560)
  end}, "WriteHere")
  Sections[_o8545]:CheckBox({Name = "Spoof Name", Default = false, Callback = function(_o8561)
  end}, "WriteHere")
  Sections[_o8545]:Input({Name = "Spoofed Name", Placeholder = "Builderman", AcceptedCharacters = "All", Callback = function(_o8562)
  end}, "WriteHere")
end
_o8325["Games/Arsenal/Features/Kill Aura.lua"] = function(...)
  local _o8563 = "Kill Aura"
  Sections[_o8563]:Toggle({Name = "Enable Kill Aura", KeybindEnabled = true, Default = false, Callback = function(_o8564)
    if not _o8564 then
      Utility:KillMaidInstance("KillAura")
      Utility:KillMaidInstance("KillAuraFace")
      Utility:KillMaidInstance("KillAuraFire")
      Utility:KillMaidInstance("KillAuraState")
      Utility:KillMaidInstance("KillAuraCastHook")
      return
    end
    local _o8565 = ArsenalLibrary:GetCastModule()
    if not _o8565 then
      Utility:Notify(false, "Couldn't find the game's bullet cast.")
      return
    end
    local _o8566 = {Part = nil, FacePart = nil, Holding = false}
    Maid.KillAuraState = _o8566
    Utility:KillMaidInstance("KillAuraCastHook")
    Utility:HookField(_o8565, "cast", "ArsenalKillAura", function(_o8567, _o8568, _o8569)
      return _o8567(ArsenalLibrary:RedirectCast(_o8568, _o8569, _o8566.Part))
    end)
    Maid.KillAuraCastHook = function()
      Utility:HookField(_o8565, "cast", "ArsenalKillAura", nil)
    end
    Maid.KillAuraFire = function()
      if _o8566.Holding then
        ArsenalLibrary:SetFireHeld(false)
      end
    end
    Maid.KillAuraFace = function()
      Services.RunService:UnbindFromRenderStep("NonomyKillAuraFace")
    end
    Services.RunService:BindToRenderStep("NonomyKillAuraFace", Enum.RenderPriority.Camera.Value + 1, function()
      local _o8570, _o8571 = NonomyLibrary:ReturnFeatures(), _o8566.FacePart
      if not _o8570["Aura_Face_Target"].State or not _o8571 or not _o8571.Parent then
        return
      end
      if _o8570["Aura_Face_Mode"]:IsSelected("Camera") then
        local _o8572 = Utility:GetCamera()
        local _o8573 = ArsenalLibrary:GetFacingCFrame(_o8572.CFrame.Position, _o8571.Position, false)
        if _o8573 then
          _o8572.CFrame = _o8573
        end
        return
      end
      local _o8574 = Utility:GetCharacterTimeout()
      local _o8575 = _o8574 and _o8574:FindFirstChild("HumanoidRootPart")
      local _o8576 = _o8575 and ArsenalLibrary:GetFacingCFrame(_o8575.Position, _o8571.Position, true)
      if _o8576 then
        _o8575.CFrame = _o8576
      end
    end)
    Maid.KillAura = task.spawn(function()
      local _o8577, _o8578, _o8579, _o8580 = nil, nil, 0, 0
      while NonomyLibrary:ReturnFeatures()["Enable_Kill_Aura"].State do
        local _o8581, _o8582, _o8583, _o8584 = NonomyLibrary:ReturnFeatures(), os.clock(), nil, nil
        if _o8577 and not ArsenalLibrary:IsAlive(_o8577) then
          _o8577 = nil
          _o8580 = _o8582 + _o8581["Aura_Kill_Delay"]:GetValue()
        end
        if ArsenalLibrary:IsGunEquipped() and _o8582 >= _o8580 then
          _o8583, _o8584 = ArsenalLibrary:GetGunAuraTarget(_o8581["Aura_Range"]:GetValue(), _o8581["Aura_Target_Priority"]:GetSelected(), _o8581["Aura_Team_Check"].State, _o8581["Aura_Aim_Part"]:GetSelected(), _o8581["Aura_Ignored_Players"]:GetSelectedPlayers())
        end
        if _o8583 and _o8583 ~= _o8578 then
          _o8579 = _o8582
        end
        _o8578 = _o8583
        _o8577 = _o8583 or _o8577
        local _o8585 = _o8583 ~= nil and _o8582 - _o8579 >= _o8581["Aura_Reaction_Delay"]:GetValue()
        _o8566.FacePart = _o8584
        _o8566.Part = _o8585 and _o8584 or nil
        if _o8585 then
          ArsenalLibrary:SetFireHeld(true)
          _o8566.Holding = true
        elseif _o8566.Holding then
          ArsenalLibrary:SetFireHeld(false)
          _o8566.Holding = false
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o8563]:CheckBox({Name = "Aura Team Check", Default = true, Callback = function(_o8586)
  end}, "WriteHere")
  Sections[_o8563]:Slider({Name = "Aura Range", DisplayMethod = "Round", Minimum = 25, Maximum = 10000, Default = 1500, Callback = function(_o8587)
  end}, "WriteHere")
  Sections[_o8563]:Dropdown({Name = "Aura Target Priority", Search = false, Multi = false, Required = true, Options = {"Closest", "Lowest Health", "Highest Health"}, Default = 1, Callback = function(_o8588)
  end}, "WriteHere")
  Sections[_o8563]:Dropdown({Name = "Aura Aim Part", Search = false, Multi = false, Required = true, Options = {"Head", "Body"}, Default = 1, Callback = function(_o8589)
  end}, "WriteHere")
  Sections[_o8563]:PlayerDropdown({Name = "Aura Ignored Players", Search = true, Multi = true, Required = false, IncludeSelf = false, Callback = function(_o8590)
  end}, "WriteHere")
  Sections[_o8563]:Divider()
  Sections[_o8563]:Slider({Name = "Aura Reaction Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 2, Default = 0, Callback = function(_o8591)
  end}, "WriteHere")
  Sections[_o8563]:Slider({Name = "Aura Kill Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 5, Default = 0, Callback = function(_o8592)
  end}, "WriteHere")
  Sections[_o8563]:Divider()
  Sections[_o8563]:CheckBox({Name = "Aura Face Target", Default = false, Callback = function(_o8593)
  end}, "WriteHere")
  Sections[_o8563]:Dropdown({Name = "Aura Face Mode", Search = false, Multi = false, Required = true, Options = {"Body", "Camera"}, Default = 1, Callback = function(_o8594)
  end}, "WriteHere")
end
_o8325["Games/Arsenal/Features/Silent Aim.lua"] = function(...)
  local _o8595 = "Silent Aim"
  Sections[_o8595]:Toggle({Name = "Enable Silent Aim", KeybindEnabled = true, Default = false, Callback = function(_o8596)
    if not _o8596 then
      Utility:KillMaidInstance("SilentAim")
      Utility:KillMaidInstance("SilentAimHitRoll")
      Utility:KillMaidInstance("SilentAimFieldCircle")
      Utility:KillMaidInstance("SilentAimString")
      Utility:KillMaidInstance("SilentAimCastHook")
      return
    end
    local _o8597 = ArsenalLibrary:GetCastModule()
    if not _o8597 then
      Utility:Notify(false, "Couldn't find the game's bullet cast.")
      return
    end
    local _o8598 = {HitRoll = true, Target = nil, Part = nil, LastTargetUpdate = 0}
    Utility:KillMaidInstance("SilentAimCastHook")
    Utility:HookField(_o8597, "cast", "ArsenalSilentAim", function(_o8599, _o8600, _o8601)
      local _o8602 = Maid.KillAuraState
      if _o8602 and _o8602.Part then
        return _o8599(_o8600, _o8601)
      end
      return _o8599(ArsenalLibrary:RedirectCast(_o8600, _o8601, _o8598.HitRoll and _o8598.Part or nil))
    end)
    Maid.SilentAimCastHook = function()
      Utility:HookField(_o8597, "cast", "ArsenalSilentAim", nil)
    end
    Maid.SilentAimHitRoll = Services.UserInputService.InputBegan:Connect(function(_o8603)
      if _o8603.UserInputType == Enum.UserInputType.MouseButton1 or _o8603.UserInputType == Enum.UserInputType.Touch then
        _o8598.HitRoll = math.random(1, 100) <= NonomyLibrary:ReturnFeatures()["Silent_Hit_Chance"]:GetValue()
      end
    end)
    Maid.SilentAimString = AimbotLibrary.CreateString()
    Maid.SilentAimFieldCircle = ScreenLibrary.FOV.Create(ArsenalLibrary:GetFieldCircleOptions(NonomyLibrary:ReturnFeatures()["Silent_Field_Radius"]:GetValue(), false))
    Maid.SilentAim = Services.RunService.RenderStepped:Connect(function()
      local _o8604, _o8605 = NonomyLibrary:ReturnFeatures(), AimbotLibrary.GetAimOrigin()
      local _o8606 = _o8604["Silent_Field_Radius"]:GetValue()
      Maid.SilentAimFieldCircle.Edit({Visible = _o8604["Silent_Use_Field_Circle"].State, Radius = _o8606})
      if tick() - _o8598.LastTargetUpdate >= 0.050000000000000003 then
        _o8598.LastTargetUpdate = tick()
        _o8598.Target = AimbotLibrary.FindPriorityTarget({MousePosition = _o8605, TeamCheck = _o8604["Silent_Team_Check"].State, TeamCheckCallback = function(_o8607)
          return ArsenalLibrary:IsTeammate(_o8607)
        end, VisibilityCheck = _o8604["Silent_Visibility_Check"].State, WallCheck = _o8604["Silent_Wall_Check"].State, MaxDistance = _o8604["Silent_Max_Distance"]:GetValue(), AssistRadius = _o8604["Silent_Use_Field_Circle"].State and _o8606 or nil, TargetPriority = _o8604["Silent_Target_Priority"]:GetSelected()})
      end
      local _o8608, _o8609 = AimbotLibrary.GetSilentAimPoint(_o8598.Target, _o8604["Silent_Limb_Choice"]:GetOptions(), _o8605, false)
      _o8598.Part = _o8598.Target and ArsenalLibrary:IsAlive(_o8598.Target) and _o8609 or nil
      AimbotLibrary.ReportCrosshairTarget(_o8598.Part and _o8608)
      AimbotLibrary.RenderTargetLine(Maid.SilentAimString, _o8604["Silent_Target_Line"].State and _o8608 or nil)
    end)
  end}, "WriteHere")
  Sections[_o8595]:CheckBox({Name = "Team Check", Default = true, Callback = function(_o8610)
  end}, "Silent_Team_Check")
  Sections[_o8595]:CheckBox({Name = "Visibility Check", Default = false, Callback = function(_o8611)
  end}, "Silent_Visibility_Check")
  Sections[_o8595]:CheckBox({Name = "Wall Check", Default = false, Callback = function(_o8612)
  end}, "Silent_Wall_Check")
  Sections[_o8595]:Slider({Name = "Hit Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 100, Callback = function(_o8613)
  end}, "Silent_Hit_Chance")
  Sections[_o8595]:Slider({Name = "Max Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 2000, Default = 1000, Callback = function(_o8614)
  end}, "Silent_Max_Distance")
  Sections[_o8595]:Dropdown({Name = "Target Priority", Search = false, Multi = false, Required = true, Options = {"Crosshair", "Distance", "Health"}, Default = 1, Callback = function(_o8615)
  end}, "Silent_Target_Priority")
  Sections[_o8595]:Dropdown({Name = "Limb Choice", Search = false, Multi = true, Required = true, Options = {"Head", "Torso", "Arm", "Leg"}, Default = {"Head"}, Callback = function(_o8616)
  end}, "Silent_Limb_Choice")
  Sections[_o8595]:Divider()
  Sections[_o8595]:Button({Name = "Customize Field Circle", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Silent_Customize_Field_Circle")
  Sections[_o8595]:CheckBox({Name = "Use Field Circle", Default = false, Callback = function(_o8617)
  end}, "Silent_Use_Field_Circle")
  Sections[_o8595]:Slider({Name = "Field Radius", DisplayMethod = "Round", Minimum = 1, Maximum = 1500, Default = 150, Callback = function(_o8618)
  end}, "Silent_Field_Radius")
  Sections[_o8595]:Divider()
  Sections[_o8595]:Button({Name = "Customize Target Line", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Silent_Customize_Target_Line")
  Sections[_o8595]:CheckBox({Name = "Target Line", Default = false, Callback = function(_o8619)
  end}, "Silent_Target_Line")
end
_o8325["Games/Arsenal/Features/Unlock All.lua"] = function(...)
  local _o8620 = "Unlock All"
  Sections[_o8620]:Toggle({Name = "Enable Unlock All", KeybindEnabled = true, Default = false, Callback = function(_o8621)
    if not _o8621 then
      Utility:KillMaidInstance("UnlockAll")
      Utility:KillMaidInstance("UnlockAllRestore")
      return
    end
    Utility:KillMaidInstance("UnlockAll")
    Utility:KillMaidInstance("UnlockAllRestore")
    Maid.UnlockAll = task.spawn(function()
      local _o8622, _o8623, _o8624, _o8625 = NonomyLibrary:ReturnFeatures(), ArsenalLibrary:GetPlayerData(), ArsenalLibrary:GetLoadoutSender()
      if not _o8623 or not _o8624 then
        Utility:Notify(false, "Couldn't find the game's locker.")
        return
      end
      local _o8626 = {}
      for _o8627, _o8628 in pairs(_o8622["Item_Categories"]:GetOptions()) do
        if _o8628 then
          table.insert(_o8626, ArsenalLibrary.ItemCategories[_o8627])
        end
      end
      local _o8629, _o8630, _o8631, _o8632 = ArsenalLibrary:GetItemCatalog(_o8626), _o8623.Data.Items, nil, ArsenalLibrary:CopyLoadout(_o8623.Data.Loadout)
      local _o8633, _o8634 = ArsenalLibrary:ApplySelections(_o8623.Data.Loadout, ArsenalLibrary:LoadSavedLoadout(), _o8629)
      local _o8637, _o8638, _o8639, _o8640 = ArsenalLibrary:GetLoadoutValues(), {}, {}, ArsenalLibrary:CreateLoadoutProxy(function(_o8635, _o8636)
        if type(_o8636) == "table" and _o8636[1] == "UpdateLoadout" and type(_o8636[2]) == "table" then
          _o8633 = ArsenalLibrary:CopyLoadout(_o8636[2])
          _o8632 = ArsenalLibrary:CleanLoadout(_o8636[2], _o8630, _o8632)
          if NonomyLibrary:ReturnFeatures()["Save_Equipped_Items"].State then
            ArsenalLibrary:WriteSavedLoadout(ArsenalLibrary:GetFakeSelections(_o8633, _o8630))
          end
          return _o8635:FireServer({"UpdateLoadout", _o8632})
        end
        return _o8635:FireServer(_o8636)
      end)
      debug.setupvalue(_o8624, _o8625, _o8640)
      Maid.UnlockAllRestore = function()
        if debug.getupvalue(_o8624, _o8625) == _o8640 then
          debug.setupvalue(_o8624, _o8625, Services.ReplicatedStorage)
        end
        for _o8641 in pairs(_o8639) do
          pcall(function()
            _o8641.Value = _o8638[_o8641]
          end)
        end
        if _o8623.Data.Items == _o8631 then
          _o8623.Data.Items = _o8630
        end
        _o8623.Data.Loadout = ArsenalLibrary:CleanLoadout(_o8623.Data.Loadout, _o8630, _o8632)
        ArsenalLibrary:RunAsGame(_o8623.Updated.Fire, _o8623.Updated, "Loadout", _o8623.Data.Loadout)
      end
      local _o8642 = 0
      for _o8643, _o8644 in pairs(_o8629) do
        for _o8645, _o8646 in ipairs(_o8644) do
          if ArsenalLibrary:IsFakeItem(_o8630, _o8643, _o8646) then
            _o8642 = _o8642 + 1
          end
        end
      end
      Utility:Notify(false, "Unlocked " .. _o8642 .. " items. Open the Locker to equip them.")
      while NonomyLibrary:ReturnFeatures()["Enable_Unlock_All"].State do
        if _o8623.Data.Items ~= _o8631 then
          _o8630 = _o8623.Data.Items
          _o8631 = ArsenalLibrary:MergeItems(_o8630, _o8629)
          _o8623.Data.Items = _o8631
          if _o8634 > 0 then
            _o8634 = 0
            _o8623.Data.Loadout = ArsenalLibrary:CopyLoadout(_o8633)
            ArsenalLibrary:RunAsGame(_o8623.Updated.Fire, _o8623.Updated, "Loadout", _o8623.Data.Loadout)
          end
        end
        local _o8647 = NonomyLibrary:ReturnFeatures()["Show_In_Game"].State
        for _o8648, _o8649 in pairs(_o8637) do
          local _o8650 = _o8649.Slot and (_o8633.Emotes and _o8633.Emotes[_o8649.Slot]) or _o8633[_o8649.Field]
          local _o8651, _o8652 = _o8647 and ArsenalLibrary:IsFakeItem(_o8630, ArsenalLibrary.LoadoutCategories[_o8649.Field], _o8650), _o8648.Value
          if _o8639[_o8648] ~= _o8652 then
            _o8638[_o8648] = _o8652
            _o8639[_o8648] = nil
          end
          if _o8651 and _o8652 ~= _o8650 then
            _o8648.Value = _o8650
            _o8639[_o8648] = _o8650
          elseif not _o8651 and _o8639[_o8648] then
            _o8648.Value = _o8638[_o8648]
            _o8639[_o8648] = nil
          end
        end
        if _o8647 and ArsenalLibrary:IsFakeItem(_o8630, "Melees", _o8633.Melee) then
          ArsenalLibrary:SyncMeleeModel(_o8633.Melee)
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8620]:Button({Name = "Clear Saved Items", Callback = function()
    ArsenalLibrary:WriteSavedLoadout({})
    Utility:Notify(false, "Cleared your saved Unlock All items.")
  end}, "WriteHere")
  Sections[_o8620]:CheckBox({Name = "Save Equipped Items", Default = true, Callback = function(_o8653)
  end}, "WriteHere")
  Sections[_o8620]:CheckBox({Name = "Show In Game", Default = true, Callback = function(_o8654)
  end}, "WriteHere")
  Sections[_o8620]:Dropdown({Name = "Item Categories", Search = false, Multi = true, Required = true, Options = ArsenalLibrary.ItemCategoryOrder, Default = ArsenalLibrary.ItemCategoryOrder, Callback = function(_o8655)
  end}, "WriteHere")
end
_o8325["Games/Arsenal/Library/ArsenalLibrary.lua"] = function(...)
  local _o8656 = {}
  _o8656.ReloadValueNames = {"ReloadTime", "EReload", "EReloadTime", "SReload", "AReload"}
  _o8656.FireRateValueNames = {"FireRate", "BFireRate"}
  _o8656.SpreadValueNames = {"Spread", "MaxSpread"}
  _o8656.RecoilValueNames = {"RecoilControl"}
  _o8656.PelletValueNames = {"Bullets"}
  _o8656.AutoValueNames = {"Auto"}
  _o8656.EquipValueNames = {"EquipTime"}
  _o8656.KnockbackMarkerName = "NoKnockback"
  _o8656.StunMarkerName = "Stunned"
  _o8656.DropNames = {Health = "DeadHP", Ammo = "DeadAmmo"}
  _o8656.DropTouchTime = 0.14999999999999999
  _o8656.MinimumFireRate = 0.02
  _o8656.InfiniteMarkerName = "Infinite"
  _o8656.ChargeMarker = {Name = "ChargeDone", RequiredChild = "ChargeTime"}
  _o8656.PenetrationMarker = {Name = "Penetration", ClassName = "IntValue", Value = 100}
  _o8656.CritMarker = {Name = "Crit", ClassName = "BoolValue", Value = true}
  _o8656.AimPartNames = {Head = "HeadHB", Body = "Hitbox"}
  _o8656.CameraOriginTolerance = 0.5
  _o8656.HitParts = {HeadHB = true, Hitbox = true}
  _o8656.ItemCategoryOrder = {"Skins", "Weapon Skins", "Melees", "Kill Effects", "Emotes", "Announcers", "Cards", "Themes"}
  _o8656.ItemCategories = {Skins = "Skins", ["Weapon Skins"] = "WeaponSkins", Melees = "Melees", ["Kill Effects"] = "KillEffects", Emotes = "Emotes", Announcers = "Announcers", Cards = "Cards", Themes = "Themes"}
  _o8656.LoadoutCategories = {Skin = "Skins", WeaponSkins = "WeaponSkins", Melee = "Melees", KillEffect = "KillEffects", Announcer = "Announcers", Card = "Cards", Theme = "Themes", Emotes = "Emotes"}
  _o8656.TeamButtonNames = {Blue = "Blu", Red = "Rd", Green = "Grn", Yellow = "Ylw"}
  _o8656.TeamButtonOrder = {"Blu", "Rd", "Grn", "Ylw"}
  function _o8656.GetWeaponsFolder(_o8657)
    return Services.ReplicatedStorage:FindFirstChild("Weapons")
  end
  function _o8656.GetModule(_o8658, _o8659)
    local _o8660 = Services.ReplicatedStorage:FindFirstChild("Modules")
    local _o8661 = _o8660 and _o8660:FindFirstChild(_o8659)
    if not _o8661 then
      return nil
    end
    local _o8662, _o8663 = pcall(require, _o8661)
    return _o8662 and _o8663 or nil
  end
  function _o8656.GetClientModule(_o8664, _o8665, _o8666)
    local _o8667 = Services.ReplicatedFirst:FindFirstChild("Client")
    local _o8668 = _o8667 and _o8667:FindFirstChild(_o8666 or "Utility")
    local _o8669 = _o8668 and _o8668:FindFirstChild(_o8665)
    if not _o8669 then
      return nil
    end
    local _o8670, _o8671 = pcall(require, _o8669)
    return _o8670 and _o8671 or nil
  end
  function _o8656.GetMoveFunctionHolders(_o8672)
    local _o8673 = {}
    for _o8674, _o8675 in ipairs(getgc()) do
      if type(_o8675) == "function" and not isexecutorclosure(_o8675) and string.find(debug.info(_o8675, "s"), "ControlModule$") then
        for _o8676, _o8677 in ipairs(debug.getupvalues(_o8675)) do
          if type(_o8677) == "function" and debug.info(_o8677, "n") == "moveFunc" then
            table.insert(_o8673, {Function = _o8675, Index = _o8676, Original = _o8677})
          end
        end
      end
    end
    return _o8673
  end
  function _o8656.GetSchedulerEntry(_o8678, _o8679)
    local _o8680 = _o8678:GetClientModule("Scheduler")
    if not _o8680 then
      return nil
    end
    for _o8681, _o8682 in pairs(debug.getupvalues(_o8680.Add)) do
      if type(_o8682) == "table" then
        for _o8683, _o8684 in pairs(_o8682) do
          if type(_o8684) == "table" and _o8684.name == _o8679 then
            return _o8684
          end
        end
      end
    end
    return nil
  end
  function _o8656.GetUpvalueIndex(_o8685, _o8686, _o8687)
    for _o8688, _o8689 in pairs(debug.getupvalues(_o8686)) do
      if _o8689 == _o8687 then
        return _o8688
      end
    end
    return nil
  end
  function _o8656.CreateCameraProxy(_o8690, _o8691, _o8692)
    return setmetatable({}, {__index = function(_o8693, _o8694)
      if _o8694 == "CFrame" or _o8694 == "CoordinateFrame" then
        return _o8692() or _o8691.CFrame
      end
      local _o8695 = _o8691[_o8694]
      if type(_o8695) == "function" then
        return function(_o8696, ...)
          return _o8695(_o8691, ...)
        end
      end
      return _o8695
    end})
  end
  function _o8656.GetSpinLookCFrame(_o8697, _o8698, _o8699)
    return CFrame.new(_o8698) * CFrame.fromEulerAnglesYXZ(-math.pi / 2 + 0.01, _o8699, 0)
  end
  function _o8656.IsAirborne(_o8700)
    local _o8701 = Utility:GetCharacterTimeout()
    local _o8702 = _o8701 and _o8701:FindFirstChildOfClass("Humanoid")
    local _o8703 = _o8702 and _o8702:GetState()
    return _o8703 == Enum.HumanoidStateType.Jumping or _o8703 == Enum.HumanoidStateType.Freefall
  end
  function _o8656.GetMoveVector(_o8704)
    local _o8705 = _o8704:GetClientModule("ControlModule", "Game")
    local _o8706, _o8707 = pcall(function()
      return _o8705:GetMoveVector()
    end)
    return _o8706 and typeof(_o8707) == "Vector3" and _o8707 or nil
  end
  function _o8656.RunAsGame(_o8708, _o8709, ...)
    local _o8710 = table.pack(...)
    task.spawn(function()
      setthreadidentity(2)
      _o8709(table.unpack(_o8710, 1, _o8710.n))
    end)
  end
  function _o8656.GetPlayerData(_o8711)
    return _o8711:GetClientModule("PlayerData")
  end
  function _o8656.GetItemCatalog(_o8712, _o8713)
    local _o8714, _o8715 = Services.ReplicatedStorage.ItemData.Images, {}
    for _o8716, _o8717 in ipairs(_o8713) do
      local _o8718 = _o8714:FindFirstChild(_o8717)
      _o8715[_o8717] = {}
      for _o8719, _o8720 in ipairs(_o8718 and _o8718:GetChildren() or {}) do
        table.insert(_o8715[_o8717], _o8720.Name)
      end
    end
    return _o8715
  end
  function _o8656.MergeItems(_o8721, _o8722, _o8723)
    local _o8724 = table.clone(_o8722)
    for _o8725, _o8726 in pairs(_o8723) do
      local _o8727 = type(_o8722[_o8725]) == "table" and table.clone(_o8722[_o8725]) or {}
      for _o8728, _o8729 in ipairs(_o8726) do
        _o8727[_o8729] = _o8727[_o8729] or 1
      end
      _o8724[_o8725] = _o8727
    end
    return _o8724
  end
  function _o8656.IsFakeItem(_o8730, _o8731, _o8732, _o8733)
    local _o8734 = _o8731[_o8732]
    return type(_o8733) == "string" and not (type(_o8734) == "table" and _o8734[_o8733])
  end
  function _o8656.CleanLoadout(_o8735, _o8736, _o8737, _o8738)
    local _o8739 = table.clone(_o8736)
    for _o8740, _o8741 in pairs(_o8735.LoadoutCategories) do
      if _o8740 == "Emotes" and type(_o8736.Emotes) == "table" then
        _o8739.Emotes = table.clone(_o8736.Emotes)
        for _o8742, _o8743 in pairs(_o8736.Emotes) do
          if _o8735:IsFakeItem(_o8737, _o8741, _o8743) then
            _o8739.Emotes[_o8742] = _o8738.Emotes and _o8738.Emotes[_o8742] or "None"
          end
        end
      elseif _o8735:IsFakeItem(_o8737, _o8741, _o8736[_o8740]) then
        _o8739[_o8740] = _o8738[_o8740]
      end
    end
    return _o8739
  end
  function _o8656.CopyLoadout(_o8744, _o8745)
    local _o8746 = table.clone(_o8745)
    if type(_o8745.Emotes) == "table" then
      _o8746.Emotes = table.clone(_o8745.Emotes)
    end
    return _o8746
  end
  function _o8656.GetUnlockSavePath(_o8747)
    return Utility:GamePreferencePath("UnlockAll.json")
  end
  function _o8656.LoadSavedLoadout(_o8748)
    local _o8749, _o8750 = pcall(function()
      return Services.HttpService:JSONDecode(readfile(_o8748:GetUnlockSavePath()))
    end)
    return _o8749 and type(_o8750) == "table" and _o8750 or {}
  end
  function _o8656.WriteSavedLoadout(_o8751, _o8752)
    pcall(function()
      local _o8753, _o8754 = _o8751:GetUnlockSavePath(), ""
      for _o8755 in _o8753:match("^(.*)/[^/]+$"):gmatch("[^/]+") do
        _o8754 = _o8754 == "" and _o8755 or _o8754 .. "/" .. _o8755
        if not isfolder(_o8754) then
          makefolder(_o8754)
        end
      end
      writefile(_o8753, Services.HttpService:JSONEncode(_o8752))
    end)
  end
  function _o8656.GetFakeSelections(_o8756, _o8757, _o8758)
    local _o8759 = {}
    for _o8760, _o8761 in pairs(_o8756.LoadoutCategories) do
      if _o8760 == "Emotes" and type(_o8757.Emotes) == "table" then
        for _o8762, _o8763 in pairs(_o8757.Emotes) do
          if _o8756:IsFakeItem(_o8758, _o8761, _o8763) then
            _o8759.Emotes = _o8759.Emotes or {}
            _o8759.Emotes[tostring(_o8762)] = _o8763
          end
        end
      elseif _o8760 ~= "Emotes" and _o8756:IsFakeItem(_o8758, _o8761, _o8757[_o8760]) then
        _o8759[_o8760] = _o8757[_o8760]
      end
    end
    return _o8759
  end
  function _o8656.ApplySelections(_o8764, _o8765, _o8766, _o8767)
    local _o8768, _o8769 = _o8764:CopyLoadout(_o8765), 0
    for _o8770, _o8771 in pairs(_o8764.LoadoutCategories) do
      local _o8772, _o8773 = _o8767[_o8771], _o8766[_o8770]
      if _o8772 and _o8770 == "Emotes" and type(_o8773) == "table" and type(_o8768.Emotes) == "table" then
        for _o8774, _o8775 in pairs(_o8773) do
          local _o8776 = tonumber(_o8774)
          if _o8776 and _o8768.Emotes[_o8776] ~= nil and table.find(_o8772, _o8775) then
            _o8768.Emotes[_o8776] = _o8775
            _o8769 = _o8769 + 1
          end
        end
      elseif _o8772 and type(_o8773) == "string" and table.find(_o8772, _o8773) then
        _o8768[_o8770] = _o8773
        _o8769 = _o8769 + 1
      end
    end
    return _o8768, _o8769
  end
  function _o8656.GetLoadoutSender(_o8777)
    for _o8778, _o8779 in ipairs(getgc()) do
      if type(_o8779) == "function" and not isexecutorclosure(_o8779) and debug.info(_o8779, "n") == "LeaveEquip" then
        for _o8780, _o8781 in ipairs(debug.getupvalues(_o8779)) do
          if _o8781 == Services.ReplicatedStorage then
            return _o8779, _o8780
          end
        end
      end
    end
    return nil, nil
  end
  function _o8656.CreateLoadoutProxy(_o8782, _o8783)
    local _o8784 = Services.ReplicatedStorage
    local _o8785, _o8786 = _o8784.Events.UpdateLoadout, {}
    function _o8786.FireServer(_o8787, _o8788)
      return _o8783(_o8785, _o8788)
    end
    local _o8791 = setmetatable({}, {__index = function(_o8789, _o8790)
      return _o8790 == "UpdateLoadout" and _o8786 or _o8784.Events[_o8790]
    end})
    return setmetatable({}, {__index = function(_o8792, _o8793)
      return _o8793 == "Events" and _o8791 or _o8784[_o8793]
    end})
  end
  function _o8656.SyncMeleeModel(_o8794, _o8795)
    local _o8796, _o8797, _o8798 = _o8794:GetClientModule("State"), _o8794:GetModule("ItemUtil"), Services.Workspace:FindFirstChild("HWRAP_" .. Utility:GetPlayer().Name)
    local _o8799 = _o8798 and _o8798:FindFirstChild("Gun")
    if not _o8796 or _o8796.equipped ~= "melee" or not _o8797 or not _o8799 or not _o8799:IsA("BasePart") then
      return
    end
    local _o8800 = _o8797.GetInfo(_o8795, "Melees"):unwrapOr(_o8797.FALLBACK_ITEM)
    local _o8801 = Services.ReplicatedStorage.Melees:FindFirstChild(_o8800.Name)
    local _o8802 = _o8801 and _o8801:FindFirstChild("Model")
    if _o8802 and (_o8799.Size - _o8802.Size).Magnitude >= 0.01 then
      _o8799.Size = _o8802.Size
    end
  end
  function _o8656.GetLoadoutValues(_o8803)
    local _o8804, _o8805 = Utility:GetPlayer():FindFirstChild("Data"), {}
    if not _o8804 then
      return _o8805
    end
    for _o8806 in pairs(_o8803.LoadoutCategories) do
      local _o8807 = _o8804:FindFirstChild(_o8806)
      if _o8806 == "Emotes" and _o8807 then
        for _o8808, _o8809 in ipairs(_o8807:GetChildren()) do
          if _o8809:IsA("StringValue") then
            _o8805[_o8809] = {Field = _o8806, Slot = tonumber(_o8809.Name)}
          end
        end
      elseif _o8807 and _o8807:IsA("StringValue") then
        _o8805[_o8807] = {Field = _o8806}
      end
    end
    return _o8805
  end
  function _o8656.IsDeployed(_o8810)
    local _o8811 = Utility:GetPlayer():FindFirstChild("Status")
    local _o8812 = _o8811 and _o8811:FindFirstChild("Team")
    return _o8812 ~= nil and _o8812.Value ~= "Spectator"
  end
  function _o8656.GetPlayButton(_o8813)
    local _o8814 = Utility:GetPlayer():FindFirstChildOfClass("PlayerGui")
    local _o8815 = _o8814 and _o8814:FindFirstChild("Menew_Main")
    local _o8816 = _o8815 and _o8815:FindFirstChild("Container")
    local _o8817, _o8818 = _o8816 and _o8816:FindFirstChild("Play"), Services.ReplicatedStorage:FindFirstChild("NoDeploy")
    if not _o8817 or not _o8815.Enabled or not _o8817.Visible or not Services.Workspace:FindFirstChild("Map") or _o8818 and _o8818.Value then
      return nil
    end
    return _o8817
  end
  function _o8656.IsTeamButtonOpen(_o8819, _o8820)
    local _o8821 = _o8820 and _o8820:FindFirstChild("lock")
    return _o8820 ~= nil and _o8820.Visible and not (_o8821 and _o8821.Visible)
  end
  function _o8656.GetTeamButton(_o8822, _o8823)
    local _o8824 = Utility:GetPlayer():FindFirstChildOfClass("PlayerGui")
    local _o8825 = _o8824 and _o8824:FindFirstChild("GUI")
    local _o8826 = _o8825 and _o8825:FindFirstChild("TeamSelection")
    if not _o8826 or not _o8825.Enabled or not _o8826.Visible then
      return nil
    end
    if _o8826.ButtonsFFA.Visible then
      return _o8826.ButtonsFFA:FindFirstChild("FFA")
    end
    local _o8827 = _o8826.Buttons
    local _o8828 = _o8827:FindFirstChild(_o8822.TeamButtonNames[_o8823] or "")
    if _o8822:IsTeamButtonOpen(_o8828) then
      return _o8828
    end
    for _o8829, _o8830 in ipairs(_o8822.TeamButtonOrder) do
      local _o8831 = _o8827:FindFirstChild(_o8830)
      if _o8822:IsTeamButtonOpen(_o8831) then
        return _o8831
      end
    end
    return nil
  end
  function _o8656.FireButton(_o8832, _o8833, _o8834)
    for _o8835, _o8836 in ipairs(getconnections(_o8833[_o8834])) do
      task.spawn(_o8836.Fire, _o8836)
    end
  end
  function _o8656.IsGunEquipped(_o8837)
    local _o8838 = _o8837:GetClientModule("State")
    return _o8838 ~= nil and _o8838.deployed and (_o8838.equipped == "primary" or _o8838.equipped == "secondary") and _o8838.gun ~= nil and _o8838.gun:FindFirstChild("Melee") == nil
  end
  function _o8656.SyncFireMode(_o8839)
    local _o8840 = _o8839:GetClientModule("State")
    local _o8841 = _o8840 and _o8840.gun and _o8840.gun:FindFirstChild("Auto")
    if _o8841 and not _o8840.gun:FindFirstChild("Melee") then
      _o8840.mode = (_o8841.Value or _o8840.istouch) and "automatic" or "semi"
    end
  end
  function _o8656.SetFireHeld(_o8842, _o8843)
    local _o8844 = _o8842:GetClientModule("State")
    if _o8844 then
      _o8844.Held1 = _o8843
    end
  end
  function _o8656.IsPartVisible(_o8845, _o8846)
    local _o8847, _o8848 = Utility:GetCamera(), RaycastParams.new()
    _o8848.FilterType = Enum.RaycastFilterType.Exclude
    _o8848.FilterDescendantsInstances = {_o8847, Utility:GetCharacterTimeout() or _o8847}
    local _o8849 = Services.Workspace:Raycast(_o8847.CFrame.Position, _o8846.Position - _o8847.CFrame.Position, _o8848)
    return not _o8849 or _o8849.Instance:IsDescendantOf(_o8846.Parent)
  end
  function _o8656.GetAimPart(_o8850, _o8851, _o8852)
    return _o8851:FindFirstChild(_o8850.AimPartNames[_o8852] or "HeadHB")
  end
  function _o8656.GetGunAuraTarget(_o8853, _o8854, _o8855, _o8856, _o8857, _o8858)
    for _o8859, _o8860 in ipairs(_o8853:GetAuraTargets(_o8854, _o8855, _o8856, _o8858)) do
      local _o8861 = _o8853:GetAimPart(_o8860.Character, _o8857)
      if _o8861 and _o8853:IsPartVisible(_o8861) then
        return _o8860, _o8861
      end
    end
    return nil, nil
  end
  function _o8656.GetAuraTargets(_o8862, _o8863, _o8864, _o8865, _o8866)
    local _o8867 = {}
    for _o8868, _o8869 in ipairs(_o8862:GetOtherPlayers(_o8866)) do
      local _o8870 = false
      repeat
        local _o8871 = _o8869.Character:FindFirstChild("HumanoidRootPart")
        if not _o8871 or not _o8862:IsAlive(_o8869) or _o8865 and _o8862:IsTeammate(_o8869) then
          _o8870 = true
          break
        end
        local _o8872 = _o8862:GetDistanceFromSelf(_o8871.Position)
        if _o8872 > _o8863 then
          _o8870 = true
          break
        end
        local _o8873 = _o8869:FindFirstChild("NRPBS")
        local _o8874 = _o8873 and _o8873:FindFirstChild("Health")
        table.insert(_o8867, {Player = _o8869, Distance = _o8872, Health = _o8874 and _o8874.Value or 100})
        _o8870 = true
      until true
      if not _o8870 then
        break
      end
    end
    table.sort(_o8867, function(_o8875, _o8876)
      if _o8864 == "Lowest Health" then
        return _o8875.Health < _o8876.Health
      elseif _o8864 == "Highest Health" then
        return _o8875.Health > _o8876.Health
      end
      return _o8875.Distance < _o8876.Distance
    end)
    local _o8877 = {}
    for _o8878, _o8879 in ipairs(_o8867) do
      table.insert(_o8877, _o8879.Player)
    end
    return _o8877
  end
  function _o8656.GetWeaponValues(_o8880, _o8881)
    local _o8882, _o8883 = _o8880:GetWeaponsFolder(), {}
    if not _o8882 then
      return _o8883
    end
    for _o8884, _o8885 in ipairs(_o8882:GetChildren()) do
      for _o8886, _o8887 in ipairs(_o8881) do
        local _o8888 = _o8885:FindFirstChild(_o8887)
        if _o8888 and _o8888:IsA("ValueBase") then
          table.insert(_o8883, _o8888)
        end
      end
    end
    return _o8883
  end
  function _o8656.GetMeleeRangeValues(_o8889)
    local _o8890, _o8891 = _o8889:GetWeaponsFolder(), {}
    for _o8892, _o8893 in ipairs(_o8890 and _o8890:GetChildren() or {}) do
      local _o8894 = _o8893:FindFirstChild("Range")
      if _o8893:FindFirstChild("Melee") and _o8894 and _o8894:IsA("ValueBase") then
        table.insert(_o8891, _o8894)
      end
    end
    return _o8891
  end
  function _o8656.SaveValues(_o8895, _o8896, _o8897)
    for _o8898, _o8899 in ipairs(_o8896) do
      if _o8897[_o8899] == nil then
        _o8897[_o8899] = _o8899.Value
      end
    end
  end
  function _o8656.SetValues(_o8900, _o8901, _o8902)
    for _o8903, _o8904 in ipairs(_o8901) do
      pcall(function()
        _o8904.Value = _o8902
      end)
    end
  end
  function _o8656.ScaleValues(_o8905, _o8906, _o8907, _o8908)
    for _o8909, _o8910 in pairs(_o8906) do
      pcall(function()
        _o8909.Value = math.max(_o8910 * _o8907, _o8908 or 0)
      end)
    end
  end
  function _o8656.RestoreValues(_o8911, _o8912)
    for _o8913, _o8914 in pairs(_o8912) do
      pcall(function()
        _o8913.Value = _o8914
      end)
      _o8912[_o8913] = nil
    end
  end
  function _o8656.AddWeaponMarkers(_o8915, _o8916, _o8917, _o8918, _o8919)
    local _o8920, _o8921 = _o8915:GetWeaponsFolder(), {}
    if not _o8920 then
      return _o8921
    end
    for _o8922, _o8923 in ipairs(_o8920:GetChildren()) do
      if not _o8923:FindFirstChild(_o8916) and not _o8923:FindFirstChild("Melee") and (not _o8919 or _o8923:FindFirstChild(_o8919)) then
        local _o8924 = Instance.new(_o8917 or "Folder")
        _o8924.Name = _o8916
        if _o8918 ~= nil then
          _o8924.Value = _o8918
        end
        _o8924.Parent = _o8923
        table.insert(_o8921, _o8924)
      end
    end
    return _o8921
  end
  function _o8656.RaiseValues(_o8925, _o8926, _o8927)
    for _o8928, _o8929 in pairs(_o8926) do
      pcall(function()
        _o8928.Value = math.max(_o8929, _o8927)
      end)
    end
  end
  function _o8656.EnsureCharacterMarker(_o8930, _o8931)
    local _o8932 = Utility:GetCharacterTimeout()
    if not _o8932 or _o8932:FindFirstChild(_o8931) then
      return nil
    end
    local _o8933 = Instance.new("Folder")
    _o8933.Name = _o8931
    _o8933.Parent = _o8932
    return _o8933
  end
  function _o8656.ClearCharacterMarkers(_o8934, _o8935)
    local _o8936 = Utility:GetCharacterTimeout()
    for _o8937, _o8938 in ipairs(_o8936 and _o8936:GetChildren() or {}) do
      if _o8938.Name == _o8935 then
        _o8938:Destroy()
      end
    end
  end
  function _o8656.ScalePelletValues(_o8939, _o8940, _o8941, _o8942)
    for _o8943, _o8944 in pairs(_o8940) do
      pcall(function()
        _o8943.Value = (not _o8942 or _o8944 > 1) and math.floor(_o8944 * _o8941) or _o8944
      end)
    end
  end
  function _o8656.RemoveInstances(_o8945, _o8946)
    for _o8947, _o8948 in ipairs(_o8946) do
      pcall(function()
        _o8948:Destroy()
      end)
    end
    table.clear(_o8946)
  end
  function _o8656.IsTeammate(_o8949, _o8950)
    local _o8951 = _o8949:GetModule("TeamCheck")
    if not _o8951 or not _o8950.Character then
      return false
    end
    local _o8952, _o8953 = pcall(_o8951.isteam, Utility:GetPlayer(), _o8950.Character)
    return _o8952 and _o8953 == true
  end
  function _o8656.IsAlive(_o8954, _o8955)
    local _o8956 = _o8955.Character
    local _o8957 = _o8956 and _o8956:FindFirstChildOfClass("Humanoid")
    if not _o8957 or _o8957.Health <= 0 then
      return false
    end
    local _o8958 = _o8955:FindFirstChild("NRPBS")
    local _o8959 = _o8958 and _o8958:FindFirstChild("Health")
    return not _o8959 or _o8959.Value > 0
  end
  function _o8656.GetOtherPlayers(_o8960, _o8961)
    local _o8962, _o8963 = Utility:GetPlayer(), {}
    for _o8964, _o8965 in ipairs(Services.Players:GetPlayers()) do
      if _o8965 ~= _o8962 and _o8965.Character and not table.find(_o8961 or {}, _o8965) then
        table.insert(_o8963, _o8965)
      end
    end
    return _o8963
  end
  function _o8656.GetHitboxPart(_o8966, _o8967, _o8968)
    local _o8969 = _o8966.AimPartNames[_o8968]
    return _o8969 and _o8967:FindFirstChild(_o8969) or nil
  end
  function _o8656.GetDistanceFromSelf(_o8970, _o8971)
    local _o8972 = Utility:GetCharacterTimeout()
    local _o8973 = _o8972 and _o8972:FindFirstChild("HumanoidRootPart")
    local _o8974 = _o8973 and _o8973.Position or Utility:GetCamera().CFrame.Position
    return (_o8971 - _o8974).Magnitude
  end
  function _o8656.GetHitboxCandidates(_o8975, _o8976, _o8977, _o8978, _o8979, _o8980)
    local _o8981 = {}
    for _o8982, _o8983 in ipairs(_o8975:GetOtherPlayers(_o8980)) do
      local _o8984 = false
      repeat
        if _o8978 and _o8975:IsTeammate(_o8983) or _o8979 and not _o8975:IsAlive(_o8983) then
          _o8984 = true
          break
        end
        for _o8985, _o8986 in pairs(_o8976) do
          local _o8987 = _o8986 and _o8975:GetHitboxPart(_o8983.Character, _o8985)
          if _o8987 and _o8975:GetDistanceFromSelf(_o8987.Position) <= _o8977 then
            table.insert(_o8981, _o8987)
          end
        end
        _o8984 = true
      until true
      if not _o8984 then
        break
      end
    end
    return _o8981
  end
  function _o8656.GetVirtualHitboxSize(_o8988, _o8989, _o8990)
    return Vector3.new(math.max(_o8990, _o8989.Size.X), math.max(_o8990, _o8989.Size.Y), math.max(_o8990, _o8989.Size.Z))
  end
  function _o8656.RayBoxDistance(_o8991, _o8992, _o8993, _o8994, _o8995)
    local _o8996, _o8997, _o8998, _o8999, _o9000 = _o8994:PointToObjectSpace(_o8992), _o8994:VectorToObjectSpace(_o8993), _o8995 / 2, -math.huge, math.huge
    for _o9001, _o9002 in ipairs({"X", "Y", "Z"}) do
      local _o9003, _o9004, _o9005 = _o8996[_o9002], _o8997[_o9002], _o8998[_o9002]
      if math.abs(_o9004) < 1e-008 then
        if _o9003 < -_o9005 or _o9003 > _o9005 then
          return nil
        end
      else
        local _o9006, _o9007 = (-_o9005 - _o9003) / _o9004, (_o9005 - _o9003) / _o9004
        _o8999 = math.max(_o8999, math.min(_o9006, _o9007))
        _o9000 = math.min(_o9000, math.max(_o9006, _o9007))
        if _o8999 > _o9000 then
          return nil
        end
      end
    end
    if _o9000 < 0 then
      return nil
    end
    return math.max(_o8999, 0)
  end
  function _o8656.FindVirtualHit(_o9008, _o9009, _o9010, _o9011)
    local _o9012, _o9013, _o9014 = _o9009.Direction.Unit, _o9009.Direction.Magnitude
    for _o9015, _o9016 in ipairs(_o9010) do
      local _o9017 = _o9016.Parent and _o9008:RayBoxDistance(_o9009.Origin, _o9012, _o9016.CFrame, _o9008:GetVirtualHitboxSize(_o9016, _o9011))
      if _o9017 and _o9017 < _o9013 then
        _o9014, _o9013 = _o9016, _o9017
      end
    end
    return _o9014, _o9013
  end
  function _o8656.IsPathClear(_o9018, _o9019, _o9020, _o9021, _o9022, _o9023)
    local _o9024 = RaycastParams.new()
    _o9024.FilterType = Enum.RaycastFilterType.Exclude
    _o9024.FilterDescendantsInstances = type(_o9022) == "table" and _o9022 or {}
    _o9024.IgnoreWater = true
    local _o9025 = Services.Workspace:Raycast(_o9019, _o9020 * _o9021, _o9024)
    return not _o9025 or _o9025.Instance:IsDescendantOf(_o9023)
  end
  function _o8656.UpdateHitboxAdornment(_o9026, _o9027, _o9028, _o9029, _o9030, _o9031, _o9032, _o9033)
    _o9027 = _o9027 or Instance.new("BoxHandleAdornment")
    _o9027.Adornee = _o9028
    _o9027.Size = _o9026:GetVirtualHitboxSize(_o9028, _o9029)
    _o9027.Color3 = _o9030
    _o9027.Transparency = _o9031
    _o9027.Visible = _o9032
    _o9027.ZIndex = 0
    _o9027.Parent = _o9033
    return _o9027
  end
  function _o8656.GetFacingCFrame(_o9034, _o9035, _o9036, _o9037)
    local _o9038 = _o9037 and Vector3.new(_o9036.X, _o9035.Y, _o9036.Z) or _o9036
    if (_o9038 - _o9035).Magnitude <= 0 then
      return nil
    end
    return CFrame.lookAt(_o9035, _o9038)
  end
  function _o8656.RedirectRay(_o9039, _o9040, _o9041, _o9042)
    if (_o9040.Origin - _o9042).Magnitude > _o9039.CameraOriginTolerance then
      return nil
    end
    return Ray.new(_o9040.Origin, (_o9041 - _o9040.Origin).Unit * _o9040.Direction.Magnitude)
  end
  function _o8656.GetCastModule(_o9043)
    local _o9044 = _o9043:GetModule("GeneralFunctions")
    return _o9044 and type(_o9044.cast) == "function" and _o9044 or nil
  end
  function _o8656.GetProjectileShooter(_o9045)
    for _o9046, _o9047 in ipairs(getgc()) do
      if type(_o9047) == "function" and not isexecutorclosure(_o9047) and debug.info(_o9047, "n") == "firebullet" then
        for _o9048, _o9049 in ipairs(debug.getupvalues(_o9047)) do
          if type(_o9049) == "function" and debug.info(_o9049, "n") == "shootprojectile" then
            return _o9047, _o9048, _o9049
          end
        end
      end
    end
    return nil, nil, nil
  end
  function _o8656.RedirectCast(_o9050, _o9051, _o9052, _o9053)
    local _o9054 = _o9053 and _o9053.Parent and _o9050:RedirectRay(_o9051, _o9053.Position, Utility:GetCamera().CFrame.Position)
    if not _o9054 then
      return _o9051, _o9052
    end
    return _o9054, _o9050:GetAimIgnoreList(_o9052, _o9053)
  end
  function _o8656.IsBulletRay(_o9055, _o9056)
    local _o9057 = _o9055:GetClientModule("State")
    local _o9058 = _o9055:IsGunEquipped() and _o9057.gun:FindFirstChild("Range")
    return _o9058 ~= nil and math.abs(_o9056.Direction.Magnitude - _o9058.Value) < 0.01 and (_o9056.Origin - Utility:GetCamera().CFrame.Position).Magnitude <= _o9055.CameraOriginTolerance
  end
  function _o8656.GetAimIgnoreList(_o9059, _o9060, _o9061)
    local _o9062 = type(_o9060) == "table" and table.clone(_o9060) or {}
    for _o9063, _o9064 in ipairs(_o9061.Parent:GetChildren()) do
      if _o9064:IsA("BasePart") and _o9064 ~= _o9061 and not _o9059.HitParts[_o9064.Name] then
        table.insert(_o9062, _o9064)
      end
    end
    return _o9062
  end
  function _o8656.GetFieldCircleOptions(_o9065, _o9066, _o9067)
    return {Radius = _o9066, Visible = _o9067, FollowMouse = not Utility:IsMobileDevice(), ZIndex = 10}
  end
  function _o8656.GetHealthPercent(_o9068)
    local _o9069 = Utility:GetPlayer():FindFirstChild("NRPBS")
    local _o9070, _o9071 = _o9069 and _o9069:FindFirstChild("Health"), _o9069 and _o9069:FindFirstChild("MaxHealth")
    if not _o9070 or not _o9071 or _o9071.Value <= 0 then
      return 100
    end
    return _o9070.Value / _o9071.Value * 100
  end
  function _o8656.GetAmmoPercent(_o9072)
    local _o9073 = _o9072:GetClientModule("State")
    local _o9074 = _o9073 and _o9073.gun
    local _o9075, _o9076, _o9077 = _o9074 and _o9074:FindFirstChild("Ammo"), _o9074 and _o9074:FindFirstChild("StoredAmmo"), _o9073 and _o9073[tostring(_o9073.equipped) .. "stored"]
    if not _o9075 or not _o9076 or type(_o9077) ~= "number" or _o9074:FindFirstChild("Infinite") or _o9075.Value + _o9076.Value <= 0 then
      return 100
    end
    return (_o9073.ammocount + _o9077) / (_o9075.Value + _o9076.Value) * 100
  end
  function _o8656.GetClosestDrop(_o9078, _o9079, _o9080, _o9081)
    local _o9082 = Utility:GetCharacterTimeout()
    local _o9083, _o9084, _o9085 = _o9082 and _o9082:FindFirstChild("HumanoidRootPart"), _o9080
    if not _o9083 then
      return nil
    end
    for _o9086, _o9087 in ipairs(Services.CollectionService:GetTagged("Pickupable")) do
      local _o9088 = (_o9087.Position - _o9083.Position).Magnitude
      if _o9087:IsA("BasePart") and _o9079[_o9087.Name] and _o9088 <= _o9084 and not (_o9081[_o9087] and _o9081[_o9087] > os.clock()) then
        _o9085, _o9084 = _o9087, _o9088
      end
    end
    return _o9085
  end
  function _o8656.CollectDrop(_o9089, _o9090, _o9091, _o9092)
    local _o9093 = Utility:GetCharacterTimeout()
    local _o9094 = _o9093 and _o9093:FindFirstChild("HumanoidRootPart")
    if not _o9094 or not _o9090.Parent then
      return
    end
    if _o9091 == "Touch" then
      firetouchinterest(_o9094, _o9090, 0)
      task.wait()
      firetouchinterest(_o9094, _o9090, 1)
      return
    end
    local _o9095 = _o9093:GetPivot()
    _o9093:PivotTo(CFrame.new(_o9090.Position) * _o9095.Rotation)
    firetouchinterest(_o9094, _o9090, 0)
    task.wait(_o9089.DropTouchTime)
    firetouchinterest(_o9094, _o9090, 1)
    if _o9092 and _o9093.Parent then
      _o9093:PivotTo(_o9095)
    end
  end
  function _o8656.GetIdentityRoots(_o9096)
    local _o9097 = {Utility:GetPlayer():FindFirstChildOfClass("PlayerGui")}
    for _o9098, _o9099 in ipairs({"PlayerList", "ExperienceChat"}) do
      table.insert(_o9097, Services.CoreGui:FindFirstChild(_o9099))
    end
    return _o9097
  end
  function _o8656.GetIdentitySettings(_o9100, _o9101, _o9102, _o9103, _o9104)
    local _o9105 = Utility:GetPlayer()
    local _o9106, _o9107 = {Replacements = {}, UserIds = {}, OwnNames = {_o9105.Name, _o9105.DisplayName}, HideLevel = _o9102, Key = tostring(_o9102) .. tostring(_o9103)}, {}
    for _o9108, _o9109 in ipairs(Services.Players:GetPlayers()) do
      local _o9110 = _o9109 == _o9105
      if _o9110 or _o9101 then
        if _o9103 then
          _o9106.UserIds[tostring(_o9109.UserId)] = true
        end
        for _o9111, _o9112 in ipairs({_o9109.Name, _o9109.DisplayName, _o9110 and tostring(_o9109.UserId) or nil}) do
          if #_o9112 > 1 and not _o9107[_o9112] then
            _o9107[_o9112] = true
            table.insert(_o9106.Replacements, {Name = _o9112, Replacement = _o9110 and _o9104 or "Hidden"})
          end
        end
      end
    end
    table.sort(_o9106.Replacements, function(_o9113, _o9114)
      return #_o9113.Name > #_o9114.Name
    end)
    for _o9115, _o9116 in ipairs(_o9106.Replacements) do
      _o9106.Key = _o9106.Key .. "|" .. _o9116.Name .. "=" .. _o9116.Replacement
    end
    return _o9106
  end
  function _o8656.MaskIdentityText(_o9117, _o9118, _o9119)
    if _o9119.HideLevel then
      for _o9120, _o9121 in ipairs(_o9119.OwnNames) do
        if string.find(_o9118, _o9121, 1, true) then
          _o9118 = string.gsub(_o9118, "(Level:?%s*)%d+", "%1??")
          break
        end
      end
    end
    for _o9122, _o9123 in ipairs(_o9119.Replacements) do
      _o9118 = string.gsub(_o9118, "%f[%w_]" .. string.gsub(_o9123.Name, "%p", "%%%0") .. "%f[^%w_]", (string.gsub(_o9123.Replacement, "%%", "%%%%")))
    end
    return _o9118
  end
  function _o8656.MaskIdentityImage(_o9124, _o9125, _o9126)
    local _o9127 = string.match(_o9125, "[Uu]ser[Ii]d=(%d+)") or string.match(_o9125, "AvatarHeadShot&id=(%d+)")
    return _o9127 and _o9126.UserIds[_o9127] and "" or _o9125
  end
  function _o8656.MaskIdentityObject(_o9128, _o9129, _o9130)
    local _o9131 = (_o9129:IsA("ImageLabel") or _o9129:IsA("ImageButton")) and "Image" or "Text"
    local _o9132 = _o9129[_o9131]
    local _o9133 = _o9130.Shown[_o9129] == _o9132 and _o9130.Originals[_o9129] or _o9132
    local _o9134 = _o9131 == "Image" and _o9128:MaskIdentityImage(_o9133, _o9130.Settings) or _o9128:MaskIdentityText(_o9133, _o9130.Settings)
    _o9130.Originals[_o9129] = _o9134 ~= _o9133 and _o9133 or nil
    _o9130.Shown[_o9129] = _o9134 ~= _o9133 and _o9134 or nil
    if _o9132 ~= _o9134 then
      _o9129[_o9131] = _o9134
    end
  end
  function _o8656.WatchIdentityObject(_o9135, _o9136, _o9137)
    if _o9137.Watched[_o9136] or not (_o9136:IsA("TextLabel") or _o9136:IsA("TextButton") or _o9136:IsA("ImageLabel") or _o9136:IsA("ImageButton")) then
      return
    end
    _o9137.Watched[_o9136] = _o9136:GetPropertyChangedSignal((_o9136:IsA("ImageLabel") or _o9136:IsA("ImageButton")) and "Image" or "Text"):Connect(function()
      _o9135:MaskIdentityObject(_o9136, _o9137)
    end)
    _o9135:MaskIdentityObject(_o9136, _o9137)
  end
  function _o8656.RestoreIdentity(_o9138, _o9139)
    for _o9140, _o9141 in ipairs(_o9139.Connections) do
      _o9141:Disconnect()
    end
    for _o9142, _o9143 in pairs(_o9139.Watched) do
      _o9143:Disconnect()
      if _o9139.Shown[_o9142] then
        pcall(function()
          local _o9144 = (_o9142:IsA("ImageLabel") or _o9142:IsA("ImageButton")) and "Image" or "Text"
          if _o9142[_o9144] == _o9139.Shown[_o9142] then
            _o9142[_o9144] = _o9139.Originals[_o9142]
          end
        end)
      end
    end
    table.clear(_o9139.Connections)
    table.clear(_o9139.Watched)
  end
  return _o8656
end
_o8325["Games/Arsenal/Loader.lua"] = function(...)
  return function(_o9145)
    local _o9146 = {MainTabGroup = _o9145:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o9145:TabGroup({Name = "Player"}), ThirdTabGroup = _o9145:TabGroup({Name = "Universal"}), FourthTabGroup = _o9145:TabGroup({Name = "Utilities"}), FifthTabGroup = _o9145:TabGroup({Name = "Settings"})}
    local _o9147 = {Combat = _o9146.MainTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Guns = _o9146.MainTabGroup:Tab({Name = "Guns", Image = "rbxassetid://10734977012"}), Rage = _o9146.MainTabGroup:Tab({Name = "Rage", Image = "rbxassetid://10723376114"}), Assists = _o9146.MainTabGroup:Tab({Name = "Assists", Image = "rbxassetid://10723417608"}), Player = _o9146.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o9146.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o9146.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o9146.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o9146.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o9146.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o9146.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o9146.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o9146.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o9146.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o9148 = {["Universal Aimbot"] = _o9147.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o9147.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Triggerbot"] = _o9147.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Aim Assist"] = _o9147.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Silent Aim"] = _o9147.Guns:Section({Side = "Left"}), ["Damage Modifications"] = _o9147.Guns:Section({Side = "Left"}), ["Gun Modifications"] = _o9147.Guns:Section({Side = "Right"}), ["Bullet Tracers"] = _o9147.Guns:Section({Side = "Right"}), ["Hitbox Extender"] = _o9147.Rage:Section({Side = "Left"}), ["Kill Aura"] = _o9147.Rage:Section({Side = "Right"}), ["Unlock All"] = _o9147.Assists:Section({Side = "Left"}), ["Drop Collector"] = _o9147.Assists:Section({Side = "Left"}), ["Identity Masking"] = _o9147.Assists:Section({Side = "Right"}), ["Auto Deploy"] = _o9147.Assists:Section({Side = "Right"}), ["Character Enhancements"] = _o9147.Assists:Section({Side = "Right"}), ["Client Movement"] = _o9147.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o9147.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o9147.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o9147.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o9147.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Extrasensory Perception"] = _o9147.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o9147.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o9147.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o9147.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o9147.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o9147.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o9147.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o9147.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o9147.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o9147.Preferences:Section({Side = "Left"}), ["Bullet Tracer Preferences"] = _o9147.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o9147.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o9147.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o9147.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o9147.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o9147.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o9147.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o9147.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o9147.Server:Section({Side = "Left"}), ["Server Information"] = _o9147.Server:Section({Side = "Left"}), ["Player Information"] = _o9147.Server:Section({Side = "Left"}), ["Staff Watch"] = _o9147.Server:Section({Side = "Right"}), ["Server Logs"] = _o9147.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o9147.Server:Section({Side = "Right"}), ["Developer Mode"] = _o9147.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o9147.Debug:Section({Side = "Right"}), ["Log Reports"] = _o9147.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o9147.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o9147.Settings:Section({Side = "Right"})}
    return {TabGroups = _o9146, AvailableTabs = _o9147, Sections = _o9148}
  end
end
_o8325["Games/Arsenal/Pre.lua"] = function(...)
  getgenv().ArsenalLibrary = require("Games/Arsenal/Library/ArsenalLibrary.lua")
end
if type(_o8323) == "function" then
  _o8323(_o8325, _o8324, _o8326, _o8327)
end
return true
