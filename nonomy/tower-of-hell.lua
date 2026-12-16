local _o7277 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o7278 = {}
local _o7279 = {}
local _o7280 = {["Games/Tower of Hell/Features/Box Opening.lua"] = "Box Opening", ["Games/Tower of Hell/Features/Coil Modifications.lua"] = "Coil Modifications", ["Games/Tower of Hell/Features/Conveyor Modifications.lua"] = "Conveyor Modifications", ["Games/Tower of Hell/Features/Game Teleports.lua"] = "Game Teleports", ["Games/Tower of Hell/Features/Gear Shop.lua"] = "Gear Shop", ["Games/Tower of Hell/Features/Hook Modifications.lua"] = "Hook Modifications", ["Games/Tower of Hell/Features/Mutator Shop.lua"] = "Mutator Shop", ["Games/Tower of Hell/Features/Perception Options.lua"] = "Perception Options", ["Games/Tower of Hell/Features/Skill Management.lua"] = "Skill Management", ["Games/Tower of Hell/Features/Stock Shop.lua"] = "Stock Shop", ["Games/Tower of Hell/Features/Tower Climbing.lua"] = "Tower Climbing", ["Games/Tower of Hell/Features/Tower Protection.lua"] = "Tower Protection", ["Games/Tower of Hell/Features/Trowel Modifications.lua"] = "Trowel Modifications", ["Games/Tower of Hell/Features/Wind Modifications.lua"] = "Wind Modifications"}
local _o7281 = {["Games/Tower of Hell/Features/Box Opening.lua"] = {}, ["Games/Tower of Hell/Features/Coil Modifications.lua"] = {}, ["Games/Tower of Hell/Features/Conveyor Modifications.lua"] = {}, ["Games/Tower of Hell/Features/Game Teleports.lua"] = {}, ["Games/Tower of Hell/Features/Gear Shop.lua"] = {}, ["Games/Tower of Hell/Features/Hook Modifications.lua"] = {}, ["Games/Tower of Hell/Features/Mutator Shop.lua"] = {}, ["Games/Tower of Hell/Features/Perception Options.lua"] = {}, ["Games/Tower of Hell/Features/Skill Management.lua"] = {}, ["Games/Tower of Hell/Features/Stock Shop.lua"] = {}, ["Games/Tower of Hell/Features/Tower Climbing.lua"] = {}, ["Games/Tower of Hell/Features/Tower Protection.lua"] = {}, ["Games/Tower of Hell/Features/Trowel Modifications.lua"] = {}, ["Games/Tower of Hell/Features/Wind Modifications.lua"] = {}}
_o7279["Games/Tower of Hell/Features/Box Opening.lua"] = function(...)
  local _o7282 = "Box Opening"
  Sections[_o7282]:Toggle({Name = "Enable Auto Open Boxes", KeybindEnabled = true, Default = false, Callback = function(_o7283)
    if not _o7283 then
      Utility:KillMaidInstance("AutoOpenBoxes")
      return
    end
    Maid.AutoOpenBoxes = task.spawn(function()
      local _o7284 = 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Boxes"].State do
        local _o7285 = NonomyLibrary:ReturnFeatures()
        local _o7286 = _o7285["Box_Type"]:GetSelected()
        if _o7286 and TowerOfHellLibrary:OpenBox(_o7286, _o7285["Box_Coin_Reserve"]:GetValue()) then
          _o7284 = _o7284 + 1
          if _o7285["Box_Notifications"].State then
            Utility:Notify(false, "Opened a " .. _o7286 .. " box!")
          end
          if _o7285["Stop_At_Max_Boxes"].State and _o7284 >= _o7285["Max_Boxes"]:GetValue() then
            Utility:Notify(false, "Opened " .. _o7284 .. " boxes, stopping!")
            _o7285["Enable_Auto_Open_Boxes"]:UpdateState(false, true)
            return
          end
        end
        task.wait(_o7285["Box_Open_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7282]:CheckBox({Name = "Box Notifications", Default = true, Callback = function(_o7287)
  end}, "WriteHere")
  Sections[_o7282]:CheckBox({Name = "Stop At Max Boxes", Default = false, Callback = function(_o7288)
  end}, "WriteHere")
  Sections[_o7282]:Slider({Name = "Box Open Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o7289)
  end}, "WriteHere")
  Sections[_o7282]:Slider({Name = "Max Boxes", DisplayMethod = "Round", Minimum = 1, Maximum = 100, Default = 10, Callback = function(_o7290)
  end}, "WriteHere")
  Sections[_o7282]:Slider({Name = "Box Coin Reserve", DisplayMethod = "Round", Minimum = 0, Maximum = 100000, Default = 0, Callback = function(_o7291)
  end}, "WriteHere")
  Sections[_o7282]:Dropdown({Name = "Box Type", Search = false, Multi = false, Required = true, Options = TowerOfHellLibrary:GetBoxNames(), Default = 1, Callback = function(_o7292)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Coil Modifications.lua"] = function(...)
  local _o7293 = "Coil Modifications"
  Sections[_o7293]:Toggle({Name = "Enable Custom Coil Speed", KeybindEnabled = true, Default = false, Callback = function(_o7294)
    if not _o7294 then
      Utility:KillMaidInstance("CustomCoilSpeed")
      Utility:KillMaidInstance("CustomCoilSpeedRestore")
      return
    end
    local _o7295, _o7296 = TowerOfHellLibrary:CreateValueStore()
    Maid.CustomCoilSpeedRestore = _o7296
    Maid.CustomCoilSpeed = Services.RunService.Heartbeat:Connect(function()
      local _o7297 = NonomyLibrary:ReturnFeatures()
      TowerOfHellLibrary:OverrideCoilValue(_o7295, "speed", {"Speed", "speedMult"}, _o7297["Coil_Speed_Multiplier"]:GetValue(), _o7297["Apply_Speed_To_Fusion_Coil"].State)
    end)
  end}, "WriteHere")
  Sections[_o7293]:CheckBox({Name = "Apply Speed To Fusion Coil", Default = true, Callback = function(_o7298)
  end}, "WriteHere")
  Sections[_o7293]:Slider({Name = "Coil Speed Multiplier", DisplayMethod = "Tenths", Minimum = 1, Maximum = 5, Default = 2, Callback = function(_o7299)
  end}, "WriteHere")
  Sections[_o7293]:Divider()
  Sections[_o7293]:Toggle({Name = "Enable Custom Coil Gravity", KeybindEnabled = true, Default = false, Callback = function(_o7300)
    if not _o7300 then
      Utility:KillMaidInstance("CustomCoilGravity")
      Utility:KillMaidInstance("CustomCoilGravityRestore")
      return
    end
    local _o7301, _o7302 = TowerOfHellLibrary:CreateValueStore()
    Maid.CustomCoilGravityRestore = _o7302
    Maid.CustomCoilGravity = Services.RunService.Heartbeat:Connect(function()
      local _o7303 = NonomyLibrary:ReturnFeatures()
      TowerOfHellLibrary:OverrideCoilValue(_o7301, "gravity", {"Gravity", "gravityDecrease"}, _o7303["Coil_Gravity_Reduction"]:GetValue() / 100, _o7303["Apply_Gravity_To_Fusion_Coil"].State)
    end)
  end}, "WriteHere")
  Sections[_o7293]:CheckBox({Name = "Apply Gravity To Fusion Coil", Default = true, Callback = function(_o7304)
  end}, "WriteHere")
  Sections[_o7293]:Slider({Name = "Coil Gravity Reduction", DisplayMethod = "Percent", Minimum = 0, Maximum = 90, Default = 60, Callback = function(_o7305)
  end}, "WriteHere")
  Sections[_o7293]:Divider()
  Sections[_o7293]:Toggle({Name = "Enable Custom Coil Jump Power", KeybindEnabled = true, Default = false, Callback = function(_o7306)
    if not _o7306 then
      Utility:KillMaidInstance("CustomCoilJumpPower")
      Utility:KillMaidInstance("CustomCoilJumpPowerRestore")
      return
    end
    local _o7307, _o7308 = TowerOfHellLibrary:CreateValueStore()
    Maid.CustomCoilJumpPowerRestore = _o7308
    Maid.CustomCoilJumpPower = Services.RunService.Heartbeat:Connect(function()
      local _o7309 = NonomyLibrary:ReturnFeatures()
      TowerOfHellLibrary:OverrideCoilValue(_o7307, "gravity", {"Gravity", "jumpPowerIncrease"}, _o7309["Coil_Jump_Power_Bonus"]:GetValue(), _o7309["Apply_Jump_Power_To_Fusion_Coil"].State)
    end)
  end}, "WriteHere")
  Sections[_o7293]:CheckBox({Name = "Apply Jump Power To Fusion Coil", Default = true, Callback = function(_o7310)
  end}, "WriteHere")
  Sections[_o7293]:Slider({Name = "Coil Jump Power Bonus", DisplayMethod = "Round", Minimum = 0, Maximum = 100, Default = 20, Callback = function(_o7311)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Conveyor Modifications.lua"] = function(...)
  local _o7312 = "Conveyor Modifications"
  Sections[_o7312]:Toggle({Name = "Enable Conveyor Change", KeybindEnabled = true, Default = false, Callback = function(_o7313)
    if not _o7313 then
      Utility:KillMaidInstance("ConveyorChange")
      Utility:KillMaidInstance("ConveyorChangeRestore")
      return
    end
    local _o7314 = TowerOfHellLibrary.Tags.Conveyor
    Maid.ConveyorChangeRestore = function()
      for _o7315, _o7316 in ipairs(Services.CollectionService:GetTagged(_o7314)) do
        TowerOfHellLibrary:SetConveyorSpeed(_o7316, 1)
      end
    end
    Maid.ConveyorChange = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Conveyor_Change"].State do
        local _o7317 = NonomyLibrary:ReturnFeatures()
        local _o7318 = 1 - _o7317["Reduced_Conveyor_Amount"]:GetValue() / 100
        if _o7317["Conveyor_Type"]:IsSelected("No Conveyors") then
          _o7318 = 0
        end
        for _o7319, _o7320 in ipairs(Services.CollectionService:GetTagged(_o7314)) do
          TowerOfHellLibrary:SetConveyorSpeed(_o7320, _o7318)
        end
        task.wait(_o7317["Conveyor_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7312]:Slider({Name = "Conveyor Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o7321)
  end}, "WriteHere")
  Sections[_o7312]:Slider({Name = "Reduced Conveyor Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o7322)
  end}, "WriteHere")
  Sections[_o7312]:Dropdown({Name = "Conveyor Type", Search = false, Multi = false, Required = true, Options = {"No Conveyors", "Reduced Conveyors"}, Default = 1, Callback = function(_o7323)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Game Teleports.lua"] = function(...)
  local _o7324 = "Game Teleports"
  Sections[_o7324]:Button({Name = "Teleport To Location", KeybindEnabled = true, Callback = function()
    local _o7325 = NonomyLibrary:ReturnFeatures()
    local _o7326, _o7327, _o7328 = _o7325["Teleport_Location"]:GetSelected(), _o7325["Game_Teleport_Method"]:GetSelected(), {}
    Maid.GameTeleportKillbrickFlag = TowerOfHellLibrary:CreateKillbrickFlag()
    Maid.GameTeleportRestore = function()
      TowerOfHellLibrary:RestoreCollisions(_o7328)
    end
    Maid.GameTeleport = task.spawn(function()
      local _o7329, _o7330 = TowerOfHellLibrary:GetTeleportPosition(_o7326), false
      if not _o7329 then
        Utility:Notify(false, "Couldn't find " .. tostring(_o7326) .. "!")
      elseif _o7327 == "Instant" then
        _o7330 = TowerOfHellLibrary:TeleportTo(_o7329)
        Utility:Notify(false, _o7330 and "Teleported to " .. _o7326 .. "!" or "Teleport was interrupted!")
      else
        repeat
          local _o7331, _o7332 = Services.RunService.Stepped:Wait()
          _o7330 = TowerOfHellLibrary:FlyStep(_o7329, _o7325["Game_Teleport_Speed"]:GetValue(), _o7332, _o7328)
        until _o7330 ~= false
        Utility:Notify(false, _o7330 and "Teleported to " .. _o7326 .. "!" or "Teleport was interrupted!")
      end
      Utility:KillMaidInstance("GameTeleportRestore")
      Utility:KillMaidInstance("GameTeleportKillbrickFlag")
    end)
  end}, "WriteHere")
  Sections[_o7324]:Slider({Name = "Game Teleport Speed", DisplayMethod = "Round", Minimum = 10, Maximum = 150, Default = 30, Callback = function(_o7333)
  end}, "WriteHere")
  Sections[_o7324]:Dropdown({Name = "Teleport Location", Search = false, Multi = false, Required = true, Options = TowerOfHellLibrary.TeleportLocations, Default = 1, Callback = function(_o7334)
  end}, "WriteHere")
  Sections[_o7324]:Dropdown({Name = "Game Teleport Method", Search = false, Multi = false, Required = true, Options = TowerOfHellLibrary.TeleportMethods, Default = 1, Callback = function(_o7335)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Gear Shop.lua"] = function(...)
  local _o7336 = "Gear Shop"
  Sections[_o7336]:Toggle({Name = "Enable Auto Buy Gear", KeybindEnabled = true, Default = false, Callback = function(_o7337)
    if not _o7337 then
      Utility:KillMaidInstance("AutoBuyGear")
      return
    end
    Maid.AutoBuyGear = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Gear"].State do
        local _o7338 = NonomyLibrary:ReturnFeatures()
        for _o7339, _o7340 in pairs(_o7338["Gear_Items"]:GetOptions()) do
          local _o7341 = _o7340 and TowerOfHellLibrary:GetShopItemKey("gear", _o7339)
          if _o7341 and not TowerOfHellLibrary:HasGear(_o7341) and TowerOfHellLibrary:BuyShopItem("gear", _o7341, _o7338["Gear_Coin_Reserve"]:GetValue()) then
            if _o7338["Gear_Notifications"].State then
              Utility:Notify(false, "Bought " .. _o7339 .. "!")
            end
            task.wait(_o7338["Gear_Buy_Delay"]:GetValue())
          end
        end
        task.wait(_o7338["Gear_Buy_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7336]:CheckBox({Name = "Gear Notifications", Default = true, Callback = function(_o7342)
  end}, "WriteHere")
  Sections[_o7336]:Slider({Name = "Gear Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o7343)
  end}, "WriteHere")
  Sections[_o7336]:Slider({Name = "Gear Buy Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.20000000000000001, Callback = function(_o7344)
  end}, "WriteHere")
  Sections[_o7336]:Slider({Name = "Gear Coin Reserve", DisplayMethod = "Round", Minimum = 0, Maximum = 100000, Default = 0, Callback = function(_o7345)
  end}, "WriteHere")
  Sections[_o7336]:Dropdown({Name = "Gear Items", Search = true, Multi = true, Required = false, Options = TowerOfHellLibrary:GetShopItemNames("gear"), Default = {}, Callback = function(_o7346)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Hook Modifications.lua"] = function(...)
  local _o7347 = "Hook Modifications"
  Sections[_o7347]:Toggle({Name = "Enable Custom Hook Range", KeybindEnabled = true, Default = false, Callback = function(_o7348)
    if not _o7348 then
      Utility:KillMaidInstance("CustomHookRange")
      Utility:KillMaidInstance("CustomHookRangeRestore")
      return
    end
    local _o7349, _o7350 = TowerOfHellLibrary:CreateValueStore()
    Maid.CustomHookRangeRestore = _o7350
    Maid.CustomHookRange = Services.RunService.Heartbeat:Connect(function()
      TowerOfHellLibrary:OverrideGearValue(_o7349, "hook", {"Range"}, NonomyLibrary:ReturnFeatures()["Hook_Range"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o7347]:Slider({Name = "Hook Range", DisplayMethod = "Round", Minimum = 50, Maximum = 1000, Default = 150, Callback = function(_o7351)
  end}, "WriteHere")
  Sections[_o7347]:Divider()
  Sections[_o7347]:Toggle({Name = "Enable Custom Swing Force", KeybindEnabled = true, Default = false, Callback = function(_o7352)
    if not _o7352 then
      Utility:KillMaidInstance("CustomSwingForce")
      Utility:KillMaidInstance("CustomSwingForceRestore")
      return
    end
    local _o7353, _o7354 = TowerOfHellLibrary:CreateValueStore()
    Maid.CustomSwingForceRestore = _o7354
    Maid.CustomSwingForce = Services.RunService.Heartbeat:Connect(function()
      TowerOfHellLibrary:OverrideGearValue(_o7353, "hook", {"SwingForce"}, NonomyLibrary:ReturnFeatures()["Hook_Swing_Force"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o7347]:Slider({Name = "Hook Swing Force", DisplayMethod = "Round", Minimum = 200, Maximum = 2000, Default = 400, Callback = function(_o7355)
  end}, "WriteHere")
  Sections[_o7347]:Divider()
  Sections[_o7347]:Toggle({Name = "Enable Hook Cooldown Change", KeybindEnabled = true, Default = false, Callback = function(_o7356)
    if not _o7356 then
      Utility:KillMaidInstance("HookCooldownChange")
      return
    end
    local _o7357 = 0
    Maid.HookCooldownChange = Services.RunService.Heartbeat:Connect(function()
      local _o7358, _o7359 = NonomyLibrary:ReturnFeatures(), TowerOfHellLibrary:GetHookCooldown()
      if _o7358["Hook_Cooldown_Type"]:IsSelected("No Cooldown") then
        if _o7359 ~= 0 then
          TowerOfHellLibrary:SetHookCooldown(0)
        end
        return
      end
      if _o7359 > _o7357 then
        _o7357 = _o7359 - TowerOfHellLibrary.HookCooldownDuration + _o7358["Reduced_Hook_Cooldown"]:GetValue()
        TowerOfHellLibrary:SetHookCooldown(_o7357)
      end
    end)
  end}, "WriteHere")
  Sections[_o7347]:Slider({Name = "Reduced Hook Cooldown", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 0.80000000000000004, Default = 0.40000000000000002, Callback = function(_o7360)
  end}, "WriteHere")
  Sections[_o7347]:Dropdown({Name = "Hook Cooldown Type", Search = false, Multi = false, Required = true, Options = {"No Cooldown", "Reduced Cooldown"}, Default = 1, Callback = function(_o7361)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Mutator Shop.lua"] = function(...)
  local _o7362 = "Mutator Shop"
  Sections[_o7362]:Toggle({Name = "Enable Auto Buy Mutators", KeybindEnabled = true, Default = false, Callback = function(_o7363)
    if not _o7363 then
      Utility:KillMaidInstance("AutoBuyMutators")
      return
    end
    Maid.AutoBuyMutators = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Mutators"].State do
        local _o7364, _o7365 = NonomyLibrary:ReturnFeatures(), nil
        for _o7366, _o7367 in pairs(_o7364["Mutator_Items"]:GetOptions()) do
          local _o7368 = _o7367 and TowerOfHellLibrary:GetShopItemKey("mutator", _o7366)
          _o7365 = _o7365 or _o7368 and TowerOfHellLibrary:GetActiveMutators()
          if _o7368 and not _o7365[_o7368] and TowerOfHellLibrary:BuyShopItem("mutator", _o7368, _o7364["Mutator_Coin_Reserve"]:GetValue()) then
            if _o7364["Mutator_Notifications"].State then
              Utility:Notify(false, "Bought the " .. _o7366 .. " mutator!")
            end
            task.wait(_o7364["Mutator_Buy_Delay"]:GetValue())
          end
        end
        task.wait(_o7364["Mutator_Buy_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7362]:CheckBox({Name = "Mutator Notifications", Default = true, Callback = function(_o7369)
  end}, "WriteHere")
  Sections[_o7362]:Slider({Name = "Mutator Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o7370)
  end}, "WriteHere")
  Sections[_o7362]:Slider({Name = "Mutator Buy Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.20000000000000001, Callback = function(_o7371)
  end}, "WriteHere")
  Sections[_o7362]:Slider({Name = "Mutator Coin Reserve", DisplayMethod = "Round", Minimum = 0, Maximum = 100000, Default = 0, Callback = function(_o7372)
  end}, "WriteHere")
  Sections[_o7362]:Dropdown({Name = "Mutator Items", Search = true, Multi = true, Required = false, Options = TowerOfHellLibrary:GetShopItemNames("mutator"), Default = {}, Callback = function(_o7373)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Perception Options.lua"] = function(...)
  local _o7374 = "Perception Options"
  Sections[_o7374]:Toggle({Name = "Enable Kill Brick ESP", KeybindEnabled = true, Default = false, Callback = function(_o7375)
    if not _o7375 then
      Utility:KillMaidInstance("KillBrickESP")
      Utility:KillMaidInstance("KillBrickESPController")
      return
    end
    Maid.KillBrickESP = task.spawn(function()
      local _o7376, _o7377, _o7378, _o7379 = nil, 0, 0
      while NonomyLibrary:ReturnFeatures()["Enable_Kill_Brick_ESP"].State do
        local _o7380, _o7381 = NonomyLibrary:ReturnFeatures(), TowerOfHellLibrary:GetTower()
        if _o7381 ~= _o7376 then
          _o7376 = _o7381
          local _o7387 = _o7381 and PerceptionLibrary.AddEntityFolder(_o7381, "KillBricks", {ShowName = true, ShowDistance = true, ShowBoxes = true, DefaultESPColor = _o7380["Kill_Brick_ESP_Color"].Color}, {ConfirmTarget = function(_o7382)
            return TowerOfHellLibrary:IsKillBrick(_o7382)
          end, GetPosition = function(_o7383)
              if os.clock() - _o7378 >= 0.10000000000000001 then
                local _o7384 = Utility:GetCharacterTimeout()
                _o7379 = _o7384 and _o7384:FindFirstChild("HumanoidRootPart")
                _o7377 = NonomyLibrary:ReturnFeatures()["Kill_Brick_ESP_Distance"]:GetValue()
                _o7378 = os.clock()
              end
              if _o7379 and (_o7379.Position - _o7383.Position).Magnitude > _o7377 then
                return nil
              end
              return _o7383.Position
            end, GetName = function(_o7385)
                return "Kill Brick"
              end, GetEntityColor = function(_o7386)
                  return NonomyLibrary:ReturnFeatures()["Kill_Brick_ESP_Color"].Color
                end}, true)
          Maid.KillBrickESPController = _o7387 and _o7387.Disable or nil
        end
        task.wait(_o7380["Kill_Brick_Scan_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7374]:Slider({Name = "Kill Brick ESP Distance", DisplayMethod = "Round", Minimum = 25, Maximum = 500, Default = 150, Callback = function(_o7388)
  end}, "WriteHere")
  Sections[_o7374]:Slider({Name = "Kill Brick Scan Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o7389)
  end}, "WriteHere")
  Sections[_o7374]:ColorPicker({Name = "Kill Brick ESP Color", Default = Color3.fromRGB(255, 60, 60), Callback = function(_o7390)
  end}, "WriteHere")
  Sections[_o7374]:Divider()
  Sections[_o7374]:Toggle({Name = "Enable Finish ESP", KeybindEnabled = true, Default = false, Callback = function(_o7391)
    if not _o7391 then
      Utility:KillMaidInstance("FinishESP")
      Utility:KillMaidInstance("FinishESPController")
      return
    end
    Maid.FinishESP = task.spawn(function()
      local _o7392
      while NonomyLibrary:ReturnFeatures()["Enable_Finish_ESP"].State do
        local _o7393, _o7394 = NonomyLibrary:ReturnFeatures(), TowerOfHellLibrary:GetFinishFolder()
        if _o7394 ~= _o7392 then
          _o7392 = _o7394
          local _o7399 = _o7394 and PerceptionLibrary.AddEntityFolder(_o7394, "Finishes", {ShowName = true, ShowDistance = true, ShowChams = true, DefaultESPColor = _o7393["Finish_ESP_Color"].Color}, {ConfirmTarget = function(_o7395)
            return _o7395:IsA("BasePart")
          end, GetPosition = function(_o7396)
              return _o7396.Position
            end, GetName = function(_o7397)
                return "Finish"
              end, GetEntityColor = function(_o7398)
                  return NonomyLibrary:ReturnFeatures()["Finish_ESP_Color"].Color
                end})
          Maid.FinishESPController = _o7399 and _o7399.Disable or nil
        end
        task.wait(_o7393["Finish_Scan_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7374]:Slider({Name = "Finish Scan Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o7400)
  end}, "WriteHere")
  Sections[_o7374]:ColorPicker({Name = "Finish ESP Color", Default = Color3.fromRGB(255, 215, 0), Callback = function(_o7401)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Skill Management.lua"] = function(...)
  local _o7402 = "Skill Management"
  Sections[_o7402]:Toggle({Name = "Enable Auto Buy Skills", KeybindEnabled = true, Default = false, Callback = function(_o7403)
    if not _o7403 then
      Utility:KillMaidInstance("AutoBuySkills")
      return
    end
    Maid.AutoBuySkills = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Skills"].State do
        local _o7404 = NonomyLibrary:ReturnFeatures()
        local _o7405 = TowerOfHellLibrary:GetPreferredSkills(_o7404["Preferred_Branches"]:GetOptions())
        for _o7406, _o7407 in pairs(_o7404["Skill_Trees"]:GetOptions()) do
          local _o7408 = _o7407 and TowerOfHellLibrary:GetSkillTreeKey(_o7406)
          for _o7409, _o7410 in ipairs(_o7408 and TowerOfHellLibrary:GetBuyableSkills(_o7408, _o7405) or {}) do
            if TowerOfHellLibrary:BuySkill(_o7410) then
              if _o7404["Activate_After_Buying"].State then
                TowerOfHellLibrary:ActivateSkill(_o7410)
              end
              if _o7404["Skill_Notifications"].State then
                Utility:Notify(false, "Bought the " .. _o7406 .. " skill " .. string.match(_o7410, "/(.+)$") .. "!")
              end
              task.wait(_o7404["Skill_Buy_Delay"]:GetValue())
            end
          end
        end
        task.wait(_o7404["Skill_Buy_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7402]:CheckBox({Name = "Activate After Buying", Default = true, Callback = function(_o7411)
  end}, "WriteHere")
  Sections[_o7402]:CheckBox({Name = "Skill Notifications", Default = true, Callback = function(_o7412)
  end}, "WriteHere")
  Sections[_o7402]:Slider({Name = "Skill Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o7413)
  end}, "WriteHere")
  Sections[_o7402]:Slider({Name = "Skill Buy Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.20000000000000001, Callback = function(_o7414)
  end}, "WriteHere")
  Sections[_o7402]:Dropdown({Name = "Skill Trees", Search = true, Multi = true, Required = false, Options = TowerOfHellLibrary:GetSkillTreeNames(), Default = {}, Callback = function(_o7415)
  end}, "WriteHere")
  Sections[_o7402]:Dropdown({Name = "Preferred Branches", Search = true, Multi = true, Required = false, Options = TowerOfHellLibrary:GetBranchNames(), Default = {}, Callback = function(_o7416)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Stock Shop.lua"] = function(...)
  local _o7417 = "Stock Shop"
  Sections[_o7417]:Toggle({Name = "Enable Auto Buy Stock", KeybindEnabled = true, Default = false, Callback = function(_o7418)
    if not _o7418 then
      Utility:KillMaidInstance("AutoBuyStock")
      return
    end
    Maid.AutoBuyStock = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Stock"].State do
        local _o7419 = NonomyLibrary:ReturnFeatures()
        for _o7420, _o7421 in ipairs(TowerOfHellLibrary:GetStockSlots()) do
          if TowerOfHellLibrary:BuyStock(_o7421, _o7419["Stock_Coin_Reserve"]:GetValue()) then
            if _o7419["Stock_Notifications"].State then
              Utility:Notify(false, "Bought " .. _o7421.Name .. " from the stock!")
            end
            task.wait(_o7419["Stock_Buy_Delay"]:GetValue())
          end
        end
        task.wait(_o7419["Stock_Buy_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7417]:CheckBox({Name = "Stock Notifications", Default = true, Callback = function(_o7422)
  end}, "WriteHere")
  Sections[_o7417]:Slider({Name = "Stock Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o7423)
  end}, "WriteHere")
  Sections[_o7417]:Slider({Name = "Stock Buy Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.20000000000000001, Callback = function(_o7424)
  end}, "WriteHere")
  Sections[_o7417]:Slider({Name = "Stock Coin Reserve", DisplayMethod = "Round", Minimum = 0, Maximum = 100000, Default = 0, Callback = function(_o7425)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Tower Climbing.lua"] = function(...)
  local _o7426 = "Tower Climbing"
  Sections[_o7426]:Toggle({Name = "Enable Auto Complete", KeybindEnabled = true, Default = false, Callback = function(_o7427)
    if not _o7427 then
      Utility:KillMaidInstance("AutoComplete")
      Utility:KillMaidInstance("AutoCompleteWins")
      Utility:KillMaidInstance("AutoCompleteRestore")
      Utility:KillMaidInstance("AutoCompleteKillbrickFlag")
      return
    end
    local _o7428, _o7429, _o7430 = {}, false, TowerOfHellLibrary:GetRemote("Game", "playerWonEvent")
    Maid.AutoCompleteWins = _o7430 and _o7430.OnClientEvent:Connect(function(_o7431)
      if _o7431 == Utility:GetPlayer() then
        _o7429 = true
      end
    end) or nil
    Maid.AutoCompleteKillbrickFlag = TowerOfHellLibrary:CreateKillbrickFlag()
    Maid.AutoCompleteRestore = function()
      TowerOfHellLibrary:StopMoving()
      TowerOfHellLibrary:RestoreCollisions(_o7428)
    end
    Maid.AutoComplete = task.spawn(function()
      local _o7432, _o7433 = nil, 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Complete"].State do
        local _o7434 = NonomyLibrary:ReturnFeatures()
        local _o7435, _o7436, _o7437 = _o7434["Climb_Mode"]:GetSelected(), TowerOfHellLibrary:GetAliveCharacter()
        local _o7438, _o7439, _o7440 = TowerOfHellLibrary:GetTowerKey(), false
        local _o7441 = false
        if _o7437 and _o7438 ~= "" and _o7438 ~= _o7432 and not TowerOfHellLibrary:IsTowerRegenerating() then
          _o7440, _o7439 = TowerOfHellLibrary:GetClimbTarget(_o7437.Position.Y)
          if not _o7440 then
            TowerOfHellLibrary:RequestStream(_o7437.Position + Vector3.new(0, 50, 0))
          end
        end
        if _o7440 and _o7439 then
          _o7429 = false
          task.wait(_o7434["Finish_Delay"]:GetValue())
        end
        if _o7440 and _o7435 == "Blatant" then
          _o7441 = TowerOfHellLibrary:TeleportTo(_o7440)
          task.wait(_o7434["Blatant_Step_Delay"]:GetValue())
        end
        if _o7440 and _o7435 == "Legit" then
          local _o7442, _o7443, _o7444, _o7445 = os.clock() + _o7434["Legit_Timeout"]:GetValue(), os.clock() + 1, false
          repeat
            local _o7446
            _o7441, _o7446 = TowerOfHellLibrary:WalkStep(_o7440, _o7444)
            if _o7446 and os.clock() >= _o7443 then
              _o7444 = _o7445 ~= nil and (_o7446 - _o7445).Magnitude < 1
              _o7445 = _o7446
              _o7443 = os.clock() + 1
            end
            task.wait(0.10000000000000001)
          until _o7441 ~= false or os.clock() >= _o7442
        end
        if _o7440 and (_o7435 == "Semi-Legit" or _o7435 == "Legit" and _o7441 == false and _o7434["Fall_Back_When_Stuck"].State) then
          repeat
            local _o7447, _o7448 = Services.RunService.Stepped:Wait()
            _o7441 = TowerOfHellLibrary:FlyStep(_o7440, _o7434["Climb_Speed"]:GetValue(), _o7448, _o7428)
          until _o7441 ~= false
        end
        if not _o7441 then
          task.wait(0.5)
        elseif _o7439 then
          local _o7449 = os.clock() + 5
          repeat
            task.wait(0.10000000000000001)
          until _o7429 or os.clock() > _o7449
          TowerOfHellLibrary:RestoreCollisions(_o7428)
          _o7432 = _o7438
          _o7433 = _o7433 + (_o7429 and 1 or 0)
          if _o7434["Completion_Notifications"].State then
            Utility:Notify(false, _o7429 and "Completed the tower!" or "Reached the finish, but no win was registered!")
          end
          if not _o7434["Repeat_Every_Tower"].State or _o7434["Stop_At_Max_Completions"].State and _o7433 >= _o7434["Max_Completions"]:GetValue() then
            Utility:Notify(false, "Auto Complete finished after " .. _o7433 .. " completions!")
            _o7434["Enable_Auto_Complete"]:UpdateState(false, true)
            return
          end
        end
        task.wait(_o7434["Climb_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7426]:CheckBox({Name = "Repeat Every Tower", Default = true, Callback = function(_o7450)
  end}, "WriteHere")
  Sections[_o7426]:CheckBox({Name = "Completion Notifications", Default = true, Callback = function(_o7451)
  end}, "WriteHere")
  Sections[_o7426]:CheckBox({Name = "Stop At Max Completions", Default = false, Callback = function(_o7452)
  end}, "WriteHere")
  Sections[_o7426]:Slider({Name = "Max Completions", DisplayMethod = "Round", Minimum = 1, Maximum = 100, Default = 10, Callback = function(_o7453)
  end}, "WriteHere")
  Sections[_o7426]:Slider({Name = "Finish Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o7454)
  end}, "WriteHere")
  Sections[_o7426]:Slider({Name = "Climb Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.10000000000000001, Callback = function(_o7455)
  end}, "WriteHere")
  Sections[_o7426]:Dropdown({Name = "Climb Mode", Search = false, Multi = false, Required = true, Options = TowerOfHellLibrary.ClimbModes, Default = 1, Callback = function(_o7456)
  end}, "WriteHere")
  Sections[_o7426]:Divider()
  Sections[_o7426]:CheckBox({Name = "Fall Back When Stuck", Default = true, Callback = function(_o7457)
  end}, "WriteHere")
  Sections[_o7426]:Slider({Name = "Legit Timeout", DisplayMethod = "Tenths", Minimum = 1, Maximum = 60, Default = 15, Callback = function(_o7458)
  end}, "WriteHere")
  Sections[_o7426]:Divider()
  Sections[_o7426]:Slider({Name = "Climb Speed", DisplayMethod = "Round", Minimum = 10, Maximum = 150, Default = 30, Callback = function(_o7459)
  end}, "WriteHere")
  Sections[_o7426]:Slider({Name = "Blatant Step Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o7460)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Tower Protection.lua"] = function(...)
  local _o7461 = "Tower Protection"
  Sections[_o7461]:Toggle({Name = "Enable God Mode", KeybindEnabled = true, Default = false, Callback = function(_o7462)
    if not _o7462 then
      Utility:KillMaidInstance("GodMode")
      return
    end
    Maid.GodMode = TowerOfHellLibrary:CreateKillbrickFlag()
  end}, "WriteHere")
  Sections[_o7461]:Toggle({Name = "Enable No Jump Trap", KeybindEnabled = true, Default = false, Callback = function(_o7463)
    if not _o7463 then
      Utility:KillMaidInstance("NoJumpTrap")
      Utility:KillMaidInstance("NoJumpTrapRestore")
      return
    end
    local _o7464 = TowerOfHellLibrary:GetJumpFlag()
    if not _o7464 then
      Utility:Notify(false, "Couldn't find the jump trap flag!")
      NonomyLibrary:ReturnFeatures()["Enable_No_Jump_Trap"]:UpdateState(false, true)
      return
    end
    Utility:KillMaidInstance("NoJumpTrap")
    Utility:KillMaidInstance("NoJumpTrapRestore")
    local _o7465 = _o7464.Value
    Maid.NoJumpTrapRestore = function()
      if _o7464.Parent then
        _o7464.Value = _o7465
      end
    end
    Maid.NoJumpTrap = _o7464.Changed:Connect(function(_o7466)
      if _o7466 ~= 0 then
        _o7465 = _o7466
        _o7464.Value = 0
      end
    end)
    _o7464.Value = 0
  end}, "WriteHere")
  Sections[_o7461]:Toggle({Name = "Enable Keep Platforms", KeybindEnabled = true, Default = false, Callback = function(_o7467)
    if not _o7467 then
      Utility:KillMaidInstance("KeepPlatforms")
      Utility:KillMaidInstance("KeepPlatformsRestore")
      return
    end
    Utility:KillMaidInstance("KeepPlatforms")
    Utility:KillMaidInstance("KeepPlatformsRestore")
    local _o7468, _o7469 = TowerOfHellLibrary.Tags.Platform, setmetatable({}, {__mode = "k"})
    Maid.KeepPlatformsRestore = function()
      TowerOfHellLibrary:RestoreTags(_o7469, _o7468)
    end
    Maid.KeepPlatforms = Services.CollectionService:GetInstanceAddedSignal(_o7468):Connect(function(_o7470)
      TowerOfHellLibrary:SuppressTagged(_o7470, _o7468, _o7469, true)
    end)
    for _o7471, _o7472 in ipairs(Services.CollectionService:GetTagged(_o7468)) do
      TowerOfHellLibrary:SuppressTagged(_o7472, _o7468, _o7469, true)
    end
  end}, "WriteHere")
  Sections[_o7461]:Divider()
  Sections[_o7461]:Toggle({Name = "Enable Freeze Tower", KeybindEnabled = true, Default = false, Callback = function(_o7473)
    if not _o7473 then
      Utility:KillMaidInstance("FreezeTower")
      Utility:KillMaidInstance("FreezeTowerRestore")
      return
    end
    Utility:KillMaidInstance("FreezeTower")
    Utility:KillMaidInstance("FreezeTowerRestore")
    local _o7474, _o7475, _o7476, _o7477, _o7478 = setmetatable({}, {__mode = "k"}), setmetatable({}, {__mode = "k"}), TowerOfHellLibrary.Tags.Platform, TowerOfHellLibrary.Tags.Conveyor, false
    Maid.FreezeTowerRestore = function()
      TowerOfHellLibrary:ReleaseParts(_o7474)
      TowerOfHellLibrary:RestoreTags(_o7475, _o7476)
      if _o7478 then
        for _o7479, _o7480 in ipairs(Services.CollectionService:GetTagged(_o7477)) do
          TowerOfHellLibrary:SetConveyorSpeed(_o7480, 1)
        end
      end
    end
    Maid.FreezeTower = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Freeze_Tower"].State do
        local _o7481 = NonomyLibrary:ReturnFeatures()
        local _o7482 = _o7481["Freeze_Targets"]:GetOptions()
        for _o7483, _o7484 in pairs(TowerOfHellLibrary:GetMovingParts(_o7474)) do
          if _o7482[_o7484 and "Kill Bricks" or "Moving Platforms"] then
            TowerOfHellLibrary:FreezePart(_o7483, _o7474)
          elseif _o7474[_o7483] then
            TowerOfHellLibrary:ReleasePart(_o7483, _o7474)
          end
        end
        if _o7482["Disappearing Platforms"] then
          for _o7485, _o7486 in ipairs(Services.CollectionService:GetTagged(_o7476)) do
            TowerOfHellLibrary:SuppressTagged(_o7486, _o7476, _o7475, false)
          end
        else
          TowerOfHellLibrary:RestoreTags(_o7475, _o7476)
        end
        if _o7482["Conveyors"] or _o7478 then
          for _o7487, _o7488 in ipairs(Services.CollectionService:GetTagged(_o7477)) do
            TowerOfHellLibrary:SetConveyorSpeed(_o7488, _o7482["Conveyors"] and 0 or 1)
          end
          _o7478 = _o7482["Conveyors"] == true
        end
        task.wait(_o7481["Freeze_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7461]:Slider({Name = "Freeze Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o7489)
  end}, "WriteHere")
  Sections[_o7461]:Dropdown({Name = "Freeze Targets", Search = false, Multi = true, Required = false, Options = TowerOfHellLibrary.FreezeTargets, Default = {"Kill Bricks", "Moving Platforms", "Disappearing Platforms", "Conveyors"}, Callback = function(_o7490)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Trowel Modifications.lua"] = function(...)
  local _o7491 = "Trowel Modifications"
  Sections[_o7491]:Toggle({Name = "Enable Trowel Charges Change", KeybindEnabled = true, Default = false, Callback = function(_o7492)
    if not _o7492 then
      Utility:KillMaidInstance("TrowelChargesChange")
      Utility:KillMaidInstance("TrowelChargesChangeRestore")
      return
    end
    Utility:KillMaidInstance("TrowelChargesChange")
    Utility:KillMaidInstance("TrowelChargesChangeRestore")
    local _o7493 = TowerOfHellLibrary:GetTrowelScript()
    local _o7494 = _o7493 and _o7493:GetAttribute("recharge_time")
    Maid.TrowelChargesChangeRestore = function()
      TowerOfHellLibrary:SetTrowelRechargeTime(_o7493, _o7494)
    end
    Maid.TrowelChargesChange = Services.RunService.Heartbeat:Connect(function()
      local _o7495 = NonomyLibrary:ReturnFeatures()
      if _o7495["Trowel_Charges_Type"]:IsSelected("Infinite Charges") then
        TowerOfHellLibrary:SetTrowelRechargeTime(_o7493, _o7494)
        TowerOfHellLibrary:RefillTrowelCharges()
      else
        TowerOfHellLibrary:SetTrowelRechargeTime(_o7493, _o7495["Trowel_Recharge_Time"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7491]:Slider({Name = "Trowel Recharge Time", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 1, Callback = function(_o7496)
  end}, "WriteHere")
  Sections[_o7491]:Dropdown({Name = "Trowel Charges Type", Search = false, Multi = false, Required = true, Options = {"Infinite Charges", "Faster Recharge"}, Default = 1, Callback = function(_o7497)
  end}, "WriteHere")
  Sections[_o7491]:Divider()
  Sections[_o7491]:Toggle({Name = "Enable Custom Trowel Range", KeybindEnabled = true, Default = false, Callback = function(_o7498)
    if not _o7498 then
      Utility:KillMaidInstance("CustomTrowelRange")
      Utility:KillMaidInstance("CustomTrowelRangeRestore")
      return
    end
    local _o7499, _o7500 = TowerOfHellLibrary:CreateValueStore()
    Maid.CustomTrowelRangeRestore = _o7500
    Maid.CustomTrowelRange = Services.RunService.Heartbeat:Connect(function()
      TowerOfHellLibrary:OverrideGearValue(_o7499, "trowel", {"range"}, NonomyLibrary:ReturnFeatures()["Trowel_Range"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o7491]:Slider({Name = "Trowel Range", DisplayMethod = "Round", Minimum = 8, Maximum = 200, Default = 40, Callback = function(_o7501)
  end}, "WriteHere")
  Sections[_o7491]:Divider()
  Sections[_o7491]:Toggle({Name = "Enable Custom Trowel Lifetime", KeybindEnabled = true, Default = false, Callback = function(_o7502)
    if not _o7502 then
      Utility:KillMaidInstance("CustomTrowelLifetime")
      Utility:KillMaidInstance("CustomTrowelLifetimeRestore")
      return
    end
    local _o7503, _o7504 = TowerOfHellLibrary:CreateValueStore()
    Maid.CustomTrowelLifetimeRestore = _o7504
    Maid.CustomTrowelLifetime = Services.RunService.Heartbeat:Connect(function()
      TowerOfHellLibrary:OverrideGearValue(_o7503, "trowel", {"lifetime"}, NonomyLibrary:ReturnFeatures()["Trowel_Part_Lifetime"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o7491]:Slider({Name = "Trowel Part Lifetime", DisplayMethod = "Tenths", Minimum = 1, Maximum = 60, Default = 10, Callback = function(_o7505)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Features/Wind Modifications.lua"] = function(...)
  local _o7506 = "Wind Modifications"
  Sections[_o7506]:Toggle({Name = "Enable Wind Change", KeybindEnabled = true, Default = false, Callback = function(_o7507)
    if not _o7507 then
      Utility:KillMaidInstance("WindChange")
      Utility:KillMaidInstance("WindChangeRestore")
      return
    end
    Utility:KillMaidInstance("WindChange")
    Utility:KillMaidInstance("WindChangeRestore")
    local _o7508, _o7509, _o7510 = TowerOfHellLibrary.Tags.Wind, setmetatable({}, {__mode = "k"}), setmetatable({}, {__mode = "k"})
    Maid.WindChangeRestore = function()
      TowerOfHellLibrary:RestoreTags(_o7509, _o7508)
      TowerOfHellLibrary:RestoreAttributes(_o7510)
    end
    Maid.WindChange = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Wind_Change"].State do
        local _o7511 = NonomyLibrary:ReturnFeatures()
        if _o7511["Wind_Type"]:IsSelected("No Wind") then
          for _o7512, _o7513 in ipairs(Services.CollectionService:GetTagged(_o7508)) do
            TowerOfHellLibrary:SuppressTagged(_o7513, _o7508, _o7509, false)
          end
        else
          TowerOfHellLibrary:RestoreTags(_o7509, _o7508)
          for _o7514, _o7515 in ipairs(Services.CollectionService:GetTagged(_o7508)) do
            TowerOfHellLibrary:ScaleAttributes(_o7515, TowerOfHellLibrary.WindForceAttributes, 1 - _o7511["Reduced_Wind_Amount"]:GetValue() / 100, _o7510)
          end
        end
        task.wait(_o7511["Wind_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7506]:Slider({Name = "Wind Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o7516)
  end}, "WriteHere")
  Sections[_o7506]:Slider({Name = "Reduced Wind Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o7517)
  end}, "WriteHere")
  Sections[_o7506]:Dropdown({Name = "Wind Type", Search = false, Multi = false, Required = true, Options = {"No Wind", "Reduced Wind"}, Default = 1, Callback = function(_o7518)
  end}, "WriteHere")
end
_o7279["Games/Tower of Hell/Library/TowerOfHellLibrary.lua"] = function(...)
  local _o7519 = {}
  _o7519.DoorwayInset = 3
  _o7519.FinishReachHeight = 3
  _o7519.HookCooldownDuration = 0.84999999999999998
  _o7519.ClimbModes = {"Semi-Legit", "Legit", "Blatant"}
  _o7519.TeleportLocations = {"Lobby", "Finish", "Next Section", "Highest Section"}
  _o7519.TeleportMethods = {"Fly", "Instant"}
  _o7519.WindForceAttributes = {"wind_force", "wind_channel_force"}
  _o7519.FreezeTargets = {"Kill Bricks", "Moving Platforms", "Disappearing Platforms", "Conveyors"}
  _o7519.Tags = {KillBrick = "KillBrick", Wind = "WindRegion", Conveyor = "Conveyor", Platform = "DisappearingPlatform"}
  local function _o7520(_o7521, _o7522)
    local _o7523 = _o7521
    for _o7524, _o7525 in ipairs(_o7522) do
      _o7523 = _o7523 and _o7523:FindFirstChild(_o7525)
    end
    return _o7523
  end
  local function _o7526()
    return _o7520(Services.ReplicatedStorage, {"data", tostring(Utility:GetPlayer().UserId)})
  end
  local function _o7527()
    return Services.ReplicatedStorage:FindFirstChild("Configuration")
  end
  local function _o7528(_o7529)
    if _o7529 == "gear" then
      return _o7520(Services.ReplicatedStorage, {"Assets", "Gear"})
    end
    return Services.ReplicatedStorage:FindFirstChild("Mutators")
  end
  local function _o7530(_o7531, _o7532)
    local _o7533 = _o7528(_o7531)
    return _o7533 and _o7533:FindFirstChild(_o7532)
  end
  local function _o7534(_o7535, _o7536)
    local _o7537 = _o7520(_o7535, {"Configuration", _o7536})
    return _o7537 and _o7537.Value or nil
  end
  local function _o7538(_o7539)
    if not _o7520(_o7539, {"Configuration"}) then
      return false
    end
    return not _o7534(_o7539, "hidden") and not _o7534(_o7539, "disabled") and not _o7534(_o7539, "productId")
  end
  local function _o7540()
    return _o7520(Services.StarterGui, {"levels", "skills"})
  end
  local function _o7541(_o7542)
    local _o7543 = {}
    if not _o7542 then
      return _o7543
    end
    for _o7544, _o7545 in ipairs(string.split(_o7542.Value, ";")) do
      if _o7545 ~= "" then
        _o7543[_o7545] = true
      end
    end
    return _o7543
  end
  local function _o7546(_o7547)
    local _o7548 = Vector3.new(-_o7547.Position.X, 0, -_o7547.Position.Z)
    if _o7548.Magnitude < 0.10000000000000001 then
      return _o7547.Position
    end
    return _o7547.Position + _o7548.Unit * _o7519.DoorwayInset
  end
  local function _o7549(_o7550)
    local _o7551 = _o7550:FindFirstChild("stockPrice")
    if _o7551 then
      return _o7551.Value
    end
    local _o7552 = _o7550:FindFirstChild("rarity")
    local _o7553 = _o7552 and _o7520(_o7527(), {"Effects", "Rarities", tostring(_o7552.Value), "price"})
    return _o7553 and _o7553.Value or nil
  end
  local function _o7554(_o7555)
    local _o7556, _o7557, _o7558 = _o7520(Services.ReplicatedStorage, {"Library", "Utility", "Functions", "getEffectBox"}), false
    if _o7556 then
      _o7557, _o7558 = pcall(function()
        return require(_o7556)(_o7555)
      end)
    end
    if _o7557 and _o7558 then
      return _o7558.Name
    end
    local _o7559 = _o7555:FindFirstChild("stockType")
    return _o7559 and _o7559.Value or nil
  end
  function _o7519.GetRemote(_o7560, _o7561, _o7562)
    return _o7520(Services.ReplicatedStorage, {"Remotes", _o7561, _o7562})
  end
  function _o7519.GetTower(_o7563)
    return Services.Workspace:FindFirstChild("tower")
  end
  function _o7519.GetSections(_o7564)
    local _o7565, _o7566 = _o7520(Services.Workspace, {"tower", "sections"}), {}
    if not _o7565 then
      return _o7566
    end
    for _o7567, _o7568 in ipairs(_o7565:GetChildren()) do
      local _o7569 = _o7568:FindFirstChild("i")
      if _o7569 and _o7569:IsA("IntValue") then
        table.insert(_o7566, _o7568)
      end
    end
    table.sort(_o7566, function(_o7570, _o7571)
      return _o7570.i.Value < _o7571.i.Value
    end)
    return _o7566
  end
  function _o7519.GetTowerKey(_o7572)
    local _o7573 = {}
    for _o7574, _o7575 in ipairs(_o7572:GetSections()) do
      local _o7576 = _o7575:FindFirstChild("id")
      table.insert(_o7573, _o7576 and _o7576.Value or _o7575.Name)
    end
    return table.concat(_o7573, "|")
  end
  function _o7519.IsTowerRegenerating(_o7577)
    local _o7578 = _o7520(Services.ReplicatedStorage, {"GameValues", "towerRegenerating"})
    return _o7578 ~= nil and _o7578.Value == true
  end
  function _o7519.GetFinishFolder(_o7579)
    return _o7520(Services.Workspace, {"tower", "finishes"})
  end
  function _o7519.GetFinishPart(_o7580, _o7581)
    local _o7582, _o7583, _o7584 = _o7580:GetFinishFolder(), nil, nil
    if not _o7582 then
      return nil
    end
    for _o7585, _o7586 in ipairs(_o7582:GetChildren()) do
      if _o7586:IsA("BasePart") then
        local _o7587 = (_o7586.Position - _o7581).Magnitude
        if not _o7584 or _o7587 < _o7584 then
          _o7583 = _o7586
          _o7584 = _o7587
        end
      end
    end
    return _o7583
  end
  function _o7519.GetJumpFlag(_o7588)
    return _o7520(_o7526(), {"jump"})
  end
  function _o7519.GetTimeFreeze(_o7589)
    return Utility:GetPlayerScripts():FindFirstChild("timefreeze")
  end
  function _o7519.GetCoins(_o7590)
    local _o7591 = _o7520(_o7526(), {"coins"})
    return _o7591 and _o7591.Value or 0
  end
  function _o7519.IsShopLocked(_o7592)
    local _o7593 = _o7520(_o7527(), {"shopLocked"})
    return _o7593 ~= nil and _o7593.Value == true
  end
  function _o7519.IsShopDataLoaded(_o7594)
    return _o7528("gear") ~= nil and _o7528("mutator") ~= nil and _o7520(_o7527(), {"Effects", "Boxes"}) ~= nil and _o7540() ~= nil
  end
  function _o7519.GetGearTool(_o7595, _o7596)
    local _o7597, _o7598 = Utility:GetPlayer():FindFirstChildOfClass("Backpack"), Utility:GetPlayer().Character
    for _o7599, _o7600 in ipairs({_o7598, _o7597}) do
      local _o7601 = _o7600 and _o7600:FindFirstChild(_o7596)
      if _o7601 and _o7601:IsA("Tool") then
        return _o7601
      end
    end
    return nil
  end
  function _o7519.GetGearValue(_o7602, _o7603, _o7604)
    return _o7520(_o7602:GetGearTool(_o7603), _o7604)
  end
  function _o7519.HasGear(_o7605, _o7606)
    return _o7605:GetGearTool(_o7606) ~= nil
  end
  function _o7519.GetGameGlobals(_o7607)
    local _o7608, _o7609 = pcall(function()
      return getrenv()._G
    end)
    return _o7608 and _o7609 or _G
  end
  function _o7519.GetClimbTarget(_o7610, _o7611)
    local _o7612
    for _o7613, _o7614 in ipairs(_o7610:GetSections()) do
      for _o7615, _o7616 in ipairs({"start", "stop"}) do
        local _o7617 = _o7614:FindFirstChild(_o7616)
        if _o7617 and _o7617:IsA("BasePart") then
          if _o7617.Position.Y > _o7611 + 1 then
            return _o7546(_o7617), false
          end
          if _o7614.Name == "finish" and _o7616 == "start" then
            _o7612 = _o7617
          end
        end
      end
    end
    if not _o7612 or _o7611 < _o7612.Position.Y - _o7610.FinishReachHeight then
      return nil, false
    end
    local _o7618 = _o7610:GetFinishPart(_o7612.Position)
    return _o7618 and _o7618.Position or nil, _o7618 ~= nil
  end
  function _o7519.GetAliveCharacter(_o7619)
    local _o7620 = Utility:GetCharacterTimeout()
    local _o7621, _o7622 = _o7620 and _o7620:FindFirstChild("HumanoidRootPart"), _o7620 and _o7620:FindFirstChildOfClass("Humanoid")
    if not _o7621 or not _o7622 or _o7622.Health <= 0 then
      return nil
    end
    return _o7620, _o7621, _o7622
  end
  function _o7519.GetStandingPosition(_o7623, _o7624, _o7625, _o7626)
    local _o7627 = _o7626.RigType == Enum.HumanoidRigType.R15 and _o7626.HipHeight or 2
    return _o7624 + Vector3.new(0, _o7625.Size.Y / 2 + _o7627, 0)
  end
  function _o7519.RequestStream(_o7628, _o7629)
    pcall(function()
      Utility:GetPlayer():RequestStreamAroundAsync(_o7629)
    end)
  end
  function _o7519.DisableCollisions(_o7630, _o7631, _o7632)
    for _o7633, _o7634 in ipairs(_o7631:GetDescendants()) do
      if _o7634:IsA("BasePart") and _o7634.CanCollide then
        if _o7632[_o7634] == nil then
          _o7632[_o7634] = true
        end
        _o7634.CanCollide = false
      end
    end
  end
  function _o7519.RestoreCollisions(_o7635, _o7636)
    for _o7637, _o7638 in pairs(_o7636) do
      if _o7637.Parent then
        _o7637.CanCollide = _o7638
      end
    end
    table.clear(_o7636)
  end
  function _o7519.StopMoving(_o7639)
    local _o7640, _o7641, _o7642 = _o7639:GetAliveCharacter()
    if _o7640 then
      _o7642:MoveTo(_o7641.Position)
    end
  end
  function _o7519.FlyStep(_o7643, _o7644, _o7645, _o7646, _o7647)
    local _o7648, _o7649, _o7650 = _o7643:GetAliveCharacter()
    if not _o7648 then
      return nil
    end
    local _o7651 = _o7643:GetStandingPosition(_o7644, _o7649, _o7650) - _o7649.Position
    if _o7651.Magnitude <= 0.5 then
      _o7649.AssemblyLinearVelocity = Vector3.zero
      return true
    end
    _o7643:DisableCollisions(_o7648, _o7647)
    local _o7652, _o7653 = _o7649.Position + _o7651.Unit * math.min(_o7645 * math.min(_o7646, 0.10000000000000001), _o7651.Magnitude), Vector3.new(_o7651.X, 0, _o7651.Z)
    _o7649.CFrame = _o7653.Magnitude > 0.10000000000000001 and CFrame.lookAt(_o7652, _o7652 + _o7653) or CFrame.new(_o7652) * _o7649.CFrame.Rotation
    _o7649.AssemblyLinearVelocity = Vector3.zero
    return false
  end
  function _o7519.TeleportTo(_o7654, _o7655)
    local _o7656, _o7657, _o7658 = _o7654:GetAliveCharacter()
    if not _o7656 then
      return false
    end
    _o7657.CFrame = CFrame.new(_o7654:GetStandingPosition(_o7655, _o7657, _o7658)) * _o7657.CFrame.Rotation
    _o7657.AssemblyLinearVelocity = Vector3.zero
    return true
  end
  function _o7519.WalkStep(_o7659, _o7660, _o7661)
    local _o7662, _o7663, _o7664 = _o7659:GetAliveCharacter()
    if not _o7662 then
      return nil
    end
    if (_o7660 - _o7663.Position).Magnitude <= 4 then
      return true
    end
    _o7664:MoveTo(_o7660)
    if _o7664.FloorMaterial ~= Enum.Material.Air and (_o7660.Y - _o7663.Position.Y > 2 or _o7661) then
      _o7664.Jump = true
    end
    return false, _o7663.Position
  end
  function _o7519.CreateKillbrickFlag(_o7665)
    local _o7666 = Instance.new("Folder")
    _o7666.Name = "KillbrickFlag"
    _o7666.Parent = Services.Workspace
    return _o7666
  end
  function _o7519.ReleaseValue(_o7667, _o7668, _o7669)
    if not _o7668 then
      return
    end
    local _o7670 = _o7669.Originals[_o7668]
    if _o7670 ~= nil and _o7668.Parent and _o7668.Value == _o7669.Applied[_o7668] then
      _o7668.Value = _o7670
    end
    _o7669.Originals[_o7668] = nil
    _o7669.Applied[_o7668] = nil
  end
  function _o7519.OverrideValue(_o7671, _o7672, _o7673, _o7674)
    if not _o7672 then
      return
    end
    if _o7674.Applied[_o7672] ~= _o7672.Value then
      _o7674.Originals[_o7672] = _o7672.Value
    end
    if _o7672.Value ~= _o7673 then
      _o7672.Value = _o7673
    end
    _o7674.Applied[_o7672] = _o7673
  end
  function _o7519.OverrideGearValue(_o7675, _o7676, _o7677, _o7678, _o7679)
    _o7675:OverrideValue(_o7675:GetGearValue(_o7677, _o7678), _o7679, _o7676)
  end
  function _o7519.OverrideCoilValue(_o7680, _o7681, _o7682, _o7683, _o7684, _o7685)
    local _o7686 = _o7680:GetGearValue("fusion", _o7683)
    _o7680:OverrideGearValue(_o7681, _o7682, _o7683, _o7684)
    if _o7685 then
      _o7680:OverrideValue(_o7686, _o7684, _o7681)
    else
      _o7680:ReleaseValue(_o7686, _o7681)
    end
  end
  function _o7519.GetHookCooldown(_o7687)
    return _o7687:GetGameGlobals().tohhookcooldown or 0
  end
  function _o7519.SetHookCooldown(_o7688, _o7689)
    _o7688:GetGameGlobals().tohhookcooldown = _o7689
  end
  function _o7519.RefillTrowelCharges(_o7690)
    local _o7691 = _o7690:GetGameGlobals()
    if _o7691.trowelGearMaxCharges then
      _o7691.trowelGearCurrentCharges = _o7691.trowelGearMaxCharges
    end
  end
  function _o7519.GetTrowelScript(_o7692)
    return Utility:GetPlayerScripts():FindFirstChild("trowelscript")
  end
  function _o7519.SetTrowelRechargeTime(_o7693, _o7694, _o7695)
    if _o7694 and typeof(_o7695) == "number" and _o7694:GetAttribute("recharge_time") ~= _o7695 then
      _o7694:SetAttribute("recharge_time", _o7695)
    end
  end
  function _o7519.ScaleAttributes(_o7696, _o7697, _o7698, _o7699, _o7700)
    local _o7701 = _o7700[_o7697]
    if not _o7701 then
      _o7701 = {}
      for _o7702, _o7703 in ipairs(_o7698) do
        _o7701[_o7703] = _o7697:GetAttribute(_o7703)
      end
      _o7700[_o7697] = _o7701
    end
    for _o7704, _o7705 in pairs(_o7701) do
      if typeof(_o7705) == "number" and _o7697:GetAttribute(_o7704) ~= _o7705 * _o7699 then
        _o7697:SetAttribute(_o7704, _o7705 * _o7699)
      end
    end
  end
  function _o7519.RestoreAttributes(_o7706, _o7707)
    for _o7708, _o7709 in pairs(_o7707) do
      if _o7708.Parent then
        for _o7710, _o7711 in pairs(_o7709) do
          _o7708:SetAttribute(_o7710, _o7711)
        end
      end
    end
    table.clear(_o7707)
  end
  function _o7519.SetConveyorSpeed(_o7712, _o7713, _o7714)
    local _o7715, _o7716 = _o7713:GetAttribute("ConveyorSpeed"), _o7712:GetTimeFreeze()
    if typeof(_o7715) ~= "number" or not _o7713:IsA("BasePart") then
      return
    end
    if _o7716 and _o7716.Value then
      _o7714 = 0
    end
    _o7713.AssemblyLinearVelocity = _o7713.CFrame.LookVector * _o7715 * _o7714
  end
  function _o7519.IsKillBrick(_o7717, _o7718)
    return _o7718:IsA("BasePart") and Services.CollectionService:HasTag(_o7718, _o7717.Tags.KillBrick)
  end
  function _o7519.GetMovingParts(_o7719, _o7720)
    local _o7721, _o7722, _o7723 = _o7719:GetTower(), {}, {}
    if not _o7721 then
      return _o7723
    end
    for _o7724, _o7725 in ipairs(_o7721:GetDescendants()) do
      if _o7725:IsA("BasePart") and (not _o7725.Anchored or _o7720[_o7725]) then
        local _o7726 = _o7725.AssemblyRootPart or _o7725
        _o7722[_o7726] = _o7722[_o7726] or _o7719:IsKillBrick(_o7725)
        _o7723[_o7725] = _o7726
      end
    end
    for _o7727, _o7728 in pairs(_o7723) do
      _o7723[_o7727] = _o7722[_o7728]
    end
    return _o7723
  end
  function _o7519.FreezePart(_o7729, _o7730, _o7731)
    if _o7731[_o7730] then
      return
    end
    _o7731[_o7730] = true
    _o7730.Anchored = true
    _o7730.AssemblyLinearVelocity = Vector3.zero
    _o7730.AssemblyAngularVelocity = Vector3.zero
  end
  function _o7519.ReleasePart(_o7732, _o7733, _o7734)
    _o7734[_o7733] = nil
    if _o7733.Parent then
      _o7733.Anchored = false
    end
  end
  function _o7519.ReleaseParts(_o7735, _o7736)
    for _o7737 in pairs(_o7736) do
      _o7735:ReleasePart(_o7737, _o7736)
    end
  end
  function _o7519.CreateValueStore(_o7738)
    local _o7739 = {Originals = setmetatable({}, {__mode = "k"}), Applied = setmetatable({}, {__mode = "k"})}
    return _o7739, function()
      for _o7740 in pairs(_o7739.Originals) do
        _o7738:ReleaseValue(_o7740, _o7739)
      end
      table.clear(_o7739.Originals)
      table.clear(_o7739.Applied)
    end
  end
  function _o7519.SuppressTagged(_o7741, _o7742, _o7743, _o7744, _o7745)
    _o7744[_o7742] = true
    Services.CollectionService:RemoveTag(_o7742, _o7743)
    if _o7745 then
      task.defer(function()
        if _o7742:IsA("BasePart") and _o7742.Parent then
          _o7742.CanCollide = true
          _o7742.Transparency = 0
        end
      end)
    end
  end
  function _o7519.RestoreTags(_o7746, _o7747, _o7748)
    for _o7749 in pairs(_o7747) do
      if _o7749.Parent then
        Services.CollectionService:AddTag(_o7749, _o7748)
      end
    end
    table.clear(_o7747)
  end
  function _o7519.GetShopItemNames(_o7750, _o7751)
    local _o7752, _o7753, _o7754 = _o7528(_o7751), {}, {}
    if not _o7752 then
      return _o7754
    end
    for _o7755, _o7756 in ipairs(_o7752:GetChildren()) do
      if _o7538(_o7756) and _o7534(_o7756, "itemName") then
        table.insert(_o7753, _o7756)
      end
    end
    table.sort(_o7753, function(_o7757, _o7758)
      return (_o7534(_o7757, "layoutOrder") or 0) < (_o7534(_o7758, "layoutOrder") or 0)
    end)
    for _o7759, _o7760 in ipairs(_o7753) do
      table.insert(_o7754, _o7534(_o7760, "itemName"))
    end
    return _o7754
  end
  function _o7519.GetShopItemKey(_o7761, _o7762, _o7763)
    local _o7764 = _o7528(_o7762)
    if not _o7764 then
      return nil
    end
    for _o7765, _o7766 in ipairs(_o7764:GetChildren()) do
      if _o7534(_o7766, "itemName") == _o7763 then
        return _o7766.Name
      end
    end
    return nil
  end
  function _o7519.GetShopItemName(_o7767, _o7768, _o7769)
    return _o7534(_o7530(_o7768, _o7769), "itemName") or _o7769
  end
  function _o7519.GetBoxNames(_o7770)
    local _o7771, _o7772 = _o7520(_o7527(), {"Effects", "Boxes"}), {}
    if not _o7771 then
      return _o7772
    end
    for _o7773, _o7774 in ipairs(_o7771:GetChildren()) do
      if _o7774:FindFirstChild("boxPrice") and not _o7774:FindFirstChild("productId") then
        table.insert(_o7772, _o7774.Name)
      end
    end
    table.sort(_o7772)
    return _o7772
  end
  function _o7519.GetItemPrice(_o7775, _o7776, _o7777)
    local _o7778 = _o7520(_o7526(), {"prices", _o7776, _o7777})
    if not _o7778 then
      return nil, nil
    end
    local _o7779, _o7780 = _o7520(_o7527(), {"Sales", _o7776, "item"}), _o7520(_o7527(), {"Sales", _o7776, "factor"})
    if _o7779 and _o7780 and _o7779.Value == _o7777 then
      return math.round(_o7778.Value * _o7780.Value), "sale"
    end
    return _o7778.Value, "regular"
  end
  function _o7519.GetActiveMutators(_o7781)
    local _o7782, _o7783, _o7784, _o7785 = {}, _o7781:GetRemote("Game", "fetchMutators"), false
    if _o7783 then
      _o7784, _o7785 = pcall(function()
        return _o7783:InvokeServer()
      end)
    end
    if _o7784 and typeof(_o7785) == "table" then
      for _o7786, _o7787 in pairs(_o7785) do
        _o7782[_o7787] = true
      end
    end
    return _o7782
  end
  function _o7519.GetBoxPrice(_o7788, _o7789)
    local _o7790 = _o7520(_o7527(), {"Effects", "Boxes", _o7789})
    local _o7791 = _o7790 and _o7790:FindFirstChild("boxPrice")
    if not _o7791 or _o7790:FindFirstChild("productId") then
      return nil
    end
    return _o7791.Value
  end
  function _o7519.GetStockSlots(_o7792)
    local _o7793, _o7794 = {}, _o7526()
    local _o7795, _o7796 = _o7794 and _o7794:FindFirstChild("Stocks"), _o7520(Services.ReplicatedStorage, {"Assets", "Effects"})
    if not _o7795 or not _o7796 then
      return _o7793
    end
    local _o7797 = _o7541(_o7794:FindFirstChild("effects"))
    for _o7798 = 1, #_o7795:GetChildren() do
      local _o7799 = _o7795:FindFirstChild(tostring(_o7798))
      local _o7800 = _o7799 and _o7796:FindFirstChild(_o7799.Value)
      if _o7800 then
        table.insert(_o7793, {Slot = _o7798, Name = _o7800.Name, Price = _o7549(_o7800), Owned = _o7797[_o7800.Name] == true, Premium = _o7554(_o7800) == "Premium"})
      end
    end
    return _o7793
  end
  function _o7519.BuyShopItem(_o7801, _o7802, _o7803, _o7804)
    local _o7805 = _o7520(_o7530(_o7802, _o7803), {"Configuration"})
    local _o7806, _o7807, _o7808, _o7809 = _o7805 and _o7805:FindFirstChild("disabled"), _o7801:GetRemote("Economy", "buyShopItem"), _o7801:GetItemPrice(_o7802, _o7803)
    local _o7810 = _o7801:GetCoins()
    if not _o7805 or not _o7807 or not _o7808 or _o7801:IsShopLocked() then
      return false
    end
    if _o7805:FindFirstChild("productId") or _o7806 and _o7806.Value or _o7810 - _o7808 < _o7804 then
      return false
    end
    local _o7811 = pcall(function()
      _o7807:InvokeServer({kind = _o7802, sale = _o7802, source = "physical-shop", item = _o7803, method = _o7809})
    end)
    return _o7811 and _o7801:GetCoins() < _o7810
  end
  function _o7519.OpenBox(_o7812, _o7813, _o7814)
    local _o7815, _o7816, _o7817 = _o7812:GetBoxPrice(_o7813), _o7812:GetRemote("Economy", "openBox"), _o7812:GetCoins()
    if not _o7815 or not _o7816 or _o7817 - _o7815 < _o7814 then
      return false
    end
    local _o7818 = pcall(function()
      _o7816:InvokeServer(_o7813)
    end)
    return _o7818 and _o7812:GetCoins() < _o7817
  end
  function _o7519.BuyStock(_o7819, _o7820, _o7821)
    local _o7822, _o7823 = _o7520(_o7526(), {"Stocks", tostring(_o7820.Slot)}), _o7819:GetRemote("Economy", "purchaseStock")
    if not _o7822 or not _o7823 or _o7820.Owned or _o7820.Premium or not _o7820.Price then
      return false
    end
    if _o7819:GetCoins() - _o7820.Price < _o7821 then
      return false
    end
    local _o7824, _o7825 = _o7819:GetCoins(), os.clock() + 2
    _o7823:FireServer(_o7820.Slot, _o7822:GetAttribute("sales"))
    repeat
      task.wait(0.10000000000000001)
    until _o7819:GetCoins() < _o7824 or os.clock() > _o7825
    return _o7819:GetCoins() < _o7824
  end
  function _o7519.GetSkillTreeNames(_o7826)
    local _o7827, _o7828 = _o7540(), {}
    if not _o7827 then
      return _o7828
    end
    for _o7829, _o7830 in ipairs(_o7827:GetChildren()) do
      if _o7830:FindFirstChild("base") then
        table.insert(_o7828, _o7826:GetShopItemName("gear", _o7830.Name))
      end
    end
    table.sort(_o7828)
    return _o7828
  end
  function _o7519.GetSkillTreeKey(_o7831, _o7832)
    local _o7833 = _o7540()
    if not _o7833 then
      return nil
    end
    for _o7834, _o7835 in ipairs(_o7833:GetChildren()) do
      if _o7835:FindFirstChild("base") and _o7831:GetShopItemName("gear", _o7835.Name) == _o7832 then
        return _o7835.Name
      end
    end
    return nil
  end
  function _o7519.GetSkillBranches(_o7836)
    local _o7837, _o7838 = _o7540(), {}
    if not _o7837 then
      return _o7838
    end
    for _o7839, _o7840 in ipairs(_o7837:GetChildren()) do
      local _o7841 = _o7840:FindFirstChild("base") and _o7836:GetShopItemName("gear", _o7840.Name)
      for _o7842, _o7843 in ipairs(_o7841 and _o7840:GetChildren() or {}) do
        local _o7844 = _o7843:FindFirstChild("unlocks")
        local _o7845 = _o7844 and _o7844:GetChildren() or {}
        if #_o7845 > 1 then
          for _o7846, _o7847 in ipairs(_o7845) do
            local _o7848 = _o7847:GetChildren()[1]
            local _o7849 = _o7848 and _o7520(_o7840, {_o7848.Value, "desc"})
            if _o7849 then
              table.insert(_o7838, {Name = _o7841 .. " - " .. _o7849.Value, SkillId = _o7840.Name .. "/" .. _o7848.Value})
            end
          end
        end
      end
    end
    table.sort(_o7838, function(_o7850, _o7851)
      return _o7850.Name < _o7851.Name
    end)
    return _o7838
  end
  function _o7519.GetBranchNames(_o7852)
    local _o7853 = {}
    for _o7854, _o7855 in ipairs(_o7852:GetSkillBranches()) do
      table.insert(_o7853, _o7855.Name)
    end
    return _o7853
  end
  function _o7519.GetBranchSkill(_o7856, _o7857)
    for _o7858, _o7859 in ipairs(_o7856:GetSkillBranches()) do
      if _o7859.Name == _o7857 then
        return _o7859.SkillId
      end
    end
    return nil
  end
  function _o7519.GetSkillPoints(_o7860)
    local _o7861 = _o7526()
    local _o7862, _o7863, _o7864 = _o7861 and _o7861:FindFirstChild("xp"), _o7861 and _o7861:FindFirstChild("levelsSpent"), _o7520(Services.ReplicatedStorage, {"Library", "Utility", "XPUtil"})
    if not _o7862 or not _o7863 or not _o7864 then
      return 0
    end
    local _o7865, _o7866 = pcall(function()
      return require(_o7864).getLevel(_o7862.Value)
    end)
    return _o7865 and _o7866 - _o7863.Value or 0
  end
  function _o7519.IsSkillOwned(_o7867, _o7868)
    local _o7869 = _o7526()
    return _o7541(_o7869 and _o7869:FindFirstChild("skills"))[_o7868] == true or _o7541(_o7869 and _o7869:FindFirstChild("activeskills"))[_o7868] == true
  end
  function _o7519.GetBuyableSkills(_o7870, _o7871, _o7872)
    local _o7873, _o7874 = _o7520(Services.StarterGui, {"levels", "skills", _o7871}), {}
    if not _o7873 then
      return _o7874
    end
    local function _o7875(_o7876)
      local _o7877, _o7878, _o7879, _o7880 = _o7520(_o7873, {_o7876, "unlocks"}), nil, nil, nil
      if not _o7877 then
        return
      end
      for _o7881, _o7882 in ipairs(_o7877:GetChildren()) do
        _o7880 = _o7880 or _o7882
        for _o7883, _o7884 in ipairs(_o7882:GetChildren()) do
          local _o7885 = _o7871 .. "/" .. _o7884.Value
          if _o7870:IsSkillOwned(_o7885) then
            _o7878 = _o7882
          elseif _o7872[_o7885] then
            _o7879 = _o7879 or _o7882
          end
        end
      end
      local _o7886 = _o7878 or _o7879 or _o7880
      for _o7887, _o7888 in ipairs(_o7886 and _o7886:GetChildren() or {}) do
        local _o7889 = _o7871 .. "/" .. _o7888.Value
        if _o7870:IsSkillOwned(_o7889) then
          _o7875(_o7888.Value)
        else
          table.insert(_o7874, _o7889)
        end
      end
    end
    _o7875("base")
    return _o7874
  end
  function _o7519.BuySkill(_o7890, _o7891)
    local _o7892 = _o7890:GetRemote("Skills", "buySkill")
    if not _o7892 or _o7890:GetSkillPoints() < 1 then
      return false
    end
    local _o7893 = pcall(function()
      _o7892:InvokeServer(_o7891)
    end)
    return _o7893 and _o7890:IsSkillOwned(_o7891)
  end
  function _o7519.ActivateSkill(_o7894, _o7895)
    local _o7896 = _o7894:GetRemote("Skills", "activateSkill")
    if not _o7896 then
      return false
    end
    return (pcall(function()
      _o7896:InvokeServer(_o7895)
    end))
  end
  function _o7519.GetPreferredSkills(_o7897, _o7898)
    local _o7899 = {}
    for _o7900, _o7901 in pairs(_o7898) do
      local _o7902 = _o7901 and _o7897:GetBranchSkill(_o7900)
      if _o7902 then
        _o7899[_o7902] = true
      end
    end
    return _o7899
  end
  function _o7519.GetTeleportPosition(_o7903, _o7904)
    local _o7905, _o7906 = _o7903:GetAliveCharacter()
    local _o7907 = _o7906 and _o7906.Position.Y or 0
    if _o7904 == "Lobby" then
      local _o7908 = _o7520(Services.Workspace, {"tower", "sections", "lobby"})
      local _o7909 = _o7908 and _o7908:FindFirstChildWhichIsA("SpawnLocation", true)
      return _o7909 and _o7909.Position + Vector3.new(0, 3, 0) or nil
    end
    if _o7904 == "Next Section" then
      local _o7910, _o7911 = _o7903:GetClimbTarget(_o7907)
      return not _o7911 and _o7910 or nil
    end
    local _o7912
    if _o7904 == "Highest Section" then
      local _o7913 = _o7520(_o7526(), {"highestSection"})
      _o7912 = _o7913 and _o7913.Value or nil
    end
    for _o7914, _o7915 in ipairs(_o7903:GetSections()) do
      local _o7916, _o7917 = _o7915:FindFirstChild("start"), _o7904 == "Finish" and _o7915.Name == "finish" or _o7912 ~= nil and _o7915.i.Value == _o7912
      if _o7917 and _o7915.Name == "lobby" then
        return _o7903:GetTeleportPosition("Lobby")
      end
      if _o7917 and _o7916 and _o7916:IsA("BasePart") then
        return _o7546(_o7916)
      end
    end
    return nil
  end
  return _o7519
end
_o7279["Games/Tower of Hell/Loader.lua"] = function(...)
  return function(_o7918)
    local _o7919 = {MainTabGroup = _o7918:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o7918:TabGroup({Name = "Player"}), ThirdTabGroup = _o7918:TabGroup({Name = "Universal"}), FourthTabGroup = _o7918:TabGroup({Name = "Utilities"}), FifthTabGroup = _o7918:TabGroup({Name = "Settings"})}
    local _o7920 = {Climbing = _o7919.MainTabGroup:Tab({Name = "Climbing", Image = "rbxassetid://10734897956"}), Gear = _o7919.MainTabGroup:Tab({Name = "Gear", Image = "rbxassetid://10723405360"}), ShopAndSkills = _o7919.MainTabGroup:Tab({Name = "Shop & Skills", Image = "rbxassetid://133906257086628"}), Player = _o7919.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o7919.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o7919.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o7919.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o7919.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o7919.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o7919.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o7919.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o7919.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o7919.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o7921 = {["Tower Climbing"] = _o7920.Climbing:Section({Side = "Left"}), ["Tower Protection"] = _o7920.Climbing:Section({Side = "Right"}), ["Wind Modifications"] = _o7920.Climbing:Section({Side = "Right"}), ["Conveyor Modifications"] = _o7920.Climbing:Section({Side = "Right"}), ["Hook Modifications"] = _o7920.Gear:Section({Side = "Left"}), ["Trowel Modifications"] = _o7920.Gear:Section({Side = "Left"}), ["Coil Modifications"] = _o7920.Gear:Section({Side = "Right"}), ["Gear Shop"] = _o7920.ShopAndSkills:Section({Side = "Left"}), ["Mutator Shop"] = _o7920.ShopAndSkills:Section({Side = "Left"}), ["Stock Shop"] = _o7920.ShopAndSkills:Section({Side = "Left"}), ["Box Opening"] = _o7920.ShopAndSkills:Section({Side = "Right"}), ["Skill Management"] = _o7920.ShopAndSkills:Section({Side = "Right"}), ["Client Movement"] = _o7920.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o7920.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o7920.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o7920.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Game Teleports"] = _o7920.Teleport:Section({Side = "Right"}), ["Waypoints"] = _o7920.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Perception Options"] = _o7920.Visuals:Section({Side = "Right"}), ["Extrasensory Perception"] = _o7920.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o7920.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o7920.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o7920.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o7920.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o7920.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o7920.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o7920.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o7920.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o7920.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o7920.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o7920.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o7920.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o7920.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o7920.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o7920.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o7920.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o7920.Server:Section({Side = "Left"}), ["Server Information"] = _o7920.Server:Section({Side = "Left"}), ["Player Information"] = _o7920.Server:Section({Side = "Left"}), ["Staff Watch"] = _o7920.Server:Section({Side = "Right"}), ["Server Logs"] = _o7920.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o7920.Server:Section({Side = "Right"}), ["Developer Mode"] = _o7920.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o7920.Debug:Section({Side = "Right"}), ["Log Reports"] = _o7920.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o7920.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o7920.Settings:Section({Side = "Right"})}
    return {TabGroups = _o7919, AvailableTabs = _o7920, Sections = _o7921}
  end
end
_o7279["Games/Tower of Hell/Pre.lua"] = function(...)
  getgenv().TowerOfHellLibrary = require("Games/Tower of Hell/Library/TowerOfHellLibrary.lua")
  local _o7922 = os.clock() + 30
  while not TowerOfHellLibrary:IsShopDataLoaded() and os.clock() < _o7922 do
    task.wait(0.10000000000000001)
  end
end
if type(_o7277) == "function" then
  _o7277(_o7279, _o7278, _o7280, _o7281)
end
return true
