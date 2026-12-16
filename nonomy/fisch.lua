local _o6301 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o6302 = {}
local _o6303 = {}
local _o6304 = {["Games/Fisch/Features/Auto Fish Pools.lua"] = "Auto Fish Pools", ["Games/Fisch/Features/Auto Fishing.lua"] = "Auto Fishing", ["Games/Fisch/Features/Boat Management.lua"] = "Boat Management", ["Games/Fisch/Features/Boat Movement.lua"] = "Boat Movement", ["Games/Fisch/Features/Boat Orbit.lua"] = "Boat Orbit", ["Games/Fisch/Features/Catch Logs.lua"] = "Catch Logs", ["Games/Fisch/Features/Character Enhancements.lua"] = "Character Enhancements", ["Games/Fisch/Features/Event Alerts.lua"] = "Event Alerts", ["Games/Fisch/Features/Game Teleports.lua"] = "Game Teleports", ["Games/Fisch/Features/Identity Masking.lua"] = "Identity Masking", ["Games/Fisch/Features/Inventory Management.lua"] = "Inventory Management", ["Games/Fisch/Features/Island Teleports.lua"] = "Island Teleports", ["Games/Fisch/Features/Item Teleports.lua"] = "Item Teleports", ["Games/Fisch/Features/Mock Mode.lua"] = "Mock Mode", ["Games/Fisch/Features/NPC Teleports.lua"] = "NPC Teleports", ["Games/Fisch/Features/Perception Options.lua"] = "Perception Options", ["Games/Fisch/Features/Rod Enchanting.lua"] = "Rod Enchanting", ["Games/Fisch/Features/Rod Teleports.lua"] = "Rod Teleports", ["Games/Fisch/Features/Shop Purchases.lua"] = "Shop Purchases", ["Games/Fisch/Features/Totem Teleports.lua"] = "Totem Teleports", ["Games/Fisch/Features/Treasure Maps.lua"] = "Treasure Maps", ["Games/Fisch/Features/Webhooks.lua"] = "Webhooks"}
local _o6305 = {["Games/Fisch/Features/Auto Fish Pools.lua"] = {}, ["Games/Fisch/Features/Auto Fishing.lua"] = {}, ["Games/Fisch/Features/Boat Management.lua"] = {}, ["Games/Fisch/Features/Boat Movement.lua"] = {}, ["Games/Fisch/Features/Boat Orbit.lua"] = {}, ["Games/Fisch/Features/Catch Logs.lua"] = {}, ["Games/Fisch/Features/Character Enhancements.lua"] = {}, ["Games/Fisch/Features/Event Alerts.lua"] = {}, ["Games/Fisch/Features/Game Teleports.lua"] = {}, ["Games/Fisch/Features/Identity Masking.lua"] = {}, ["Games/Fisch/Features/Inventory Management.lua"] = {}, ["Games/Fisch/Features/Island Teleports.lua"] = {}, ["Games/Fisch/Features/Item Teleports.lua"] = {}, ["Games/Fisch/Features/Mock Mode.lua"] = {}, ["Games/Fisch/Features/NPC Teleports.lua"] = {}, ["Games/Fisch/Features/Perception Options.lua"] = {}, ["Games/Fisch/Features/Quests.lua"] = {"fireclickdetector"}, ["Games/Fisch/Features/Rod Enchanting.lua"] = {}, ["Games/Fisch/Features/Rod Teleports.lua"] = {}, ["Games/Fisch/Features/Shop Purchases.lua"] = {}, ["Games/Fisch/Features/Totem Teleports.lua"] = {}, ["Games/Fisch/Features/Treasure Maps.lua"] = {}, ["Games/Fisch/Features/Webhooks.lua"] = {}}
_o6303["Games/Fisch/Addons/ESPAddon.lua"] = function(...)
  local _o6306 = {Index = 0, Pending = false, Started = 0, Last = 0, Stalled = false}
  local function _o6307(_o6308)
    local _o6309 = _o6308:FindFirstChild("HumanoidRootPart")
    if _o6309 then
      return _o6309.Position
    end
    local _o6310, _o6311 = pcall(_o6308.GetPivot, _o6308)
    return _o6310 and _o6311.Position or nil
  end
  local function _o6312(_o6313)
    local _o6314 = os.clock()
    if _o6306.Stalled or #_o6313 == 0 or _o6314 - _o6306.Last < 5 then
      return
    end
    if _o6306.Pending then
      _o6306.Stalled = _o6314 - _o6306.Started > 15
      return
    end
    _o6306.Index = _o6306.Index % #_o6313 + 1
    _o6306.Pending = true
    _o6306.Started = _o6314
    _o6306.Last = _o6314
    local _o6315, _o6316 = Utility:GetPlayer(), _o6307(_o6313[_o6306.Index])
    task.spawn(function()
      pcall(_o6315.RequestStreamAroundAsync, _o6315, _o6316, 3)
      _o6306.Pending = false
    end)
  end
  return {GetPlayers = function()
    local _o6317, _o6318, _o6319 = {}, {}, Utility:GetPlayer()
    for _o6320, _o6321 in ipairs(Services.Players:GetPlayers()) do
      local _o6322 = _o6321 ~= _o6319 and _o6321.Character
      if _o6322 then
        table.insert(_o6317, _o6322)
        if not _o6322:FindFirstChild("HumanoidRootPart") then
          table.insert(_o6318, _o6322)
        end
      end
    end
    _o6312(_o6318)
    return _o6317
  end, ValidateTarget = function(_o6323)
      return _o6307(_o6323) ~= nil and _o6323:FindFirstChildOfClass("Humanoid") ~= nil
    end, GetRootPart = function(_o6324)
        local _o6325 = _o6324:FindFirstChild("HumanoidRootPart")
        if _o6325 then
          return _o6325
        end
        local _o6326 = _o6307(_o6324)
        return _o6326 and {Position = _o6326} or nil
      end, GetHumanoid = function(_o6327)
          return _o6327:FindFirstChildOfClass("Humanoid")
        end, GetName = function(_o6328)
            return _o6328:FindFirstChild("HumanoidRootPart") and _o6328.Name or _o6328.Name .. " (Last Seen)"
          end, GetHeadPosition = function(_o6329)
              local _o6330 = _o6329:FindFirstChild("Head")
              if _o6330 then
                return _o6330.Position
              end
              local _o6331 = _o6307(_o6329)
              return _o6331 and _o6331 + Vector3.new(0, 2, 0) or nil
            end, GetDistance = function(_o6332, _o6333)
                local _o6334, _o6335 = _o6307(_o6333), typeof(_o6332) == "Vector3" and _o6332 or typeof(_o6332) == "Instance" and _o6307(_o6332)
                return _o6334 and _o6335 and math.round((_o6335 - _o6334).Magnitude) or 0
              end}
end
_o6303["Games/Fisch/Features/Auto Fish Pools.lua"] = function(...)
  local _o6336 = "Auto Fish Pools"
  Sections[_o6336]:Toggle({Name = "Enable Auto Fish Pools", KeybindEnabled = true, Default = false, Callback = function(_o6337)
    if not _o6337 then
      Utility:KillMaidInstance("AutoFishPools")
      Utility:KillMaidInstance("AutoFishPoolsHold")
      Utility:KillMaidInstance("AutoFishPoolsFreeze")
      Utility:KillMaidInstance("AutoFishPoolsMessages")
      Utility:KillMaidInstance("AutoFishPoolsRestore")
      if Maid.BusyTrip == "Auto Fish Pools" then
        if Maid.BusyTripHome then
          FischLibrary:TeleportTo(Maid.BusyTripHome, "Instant", 0)
        end
        Utility:KillMaidInstance("BusyTrip")
      end
      return
    end
    Maid.AutoFishPools = task.spawn(function()
      local _o6338 = NonomyLibrary:ReturnFeatures()
      local _o6339 = _o6338["Fish_Pool"]:GetSelected()
      local _o6340, _o6341 = FischLibrary:GetPoolZoneData(_o6339)
      local _o6342, _o6343 = FischLibrary:GetPoolRod(_o6341, _o6338["Equip_Rod"]:GetSelected())
      local _o6344 = FischLibrary.Locations.Islands[_o6339]
      if not _o6340 or not _o6344 or not _o6342 then
        Utility:Notify(false, tostring(_o6339) .. " " .. (_o6343 or "has no fish pool."))
        _o6338["Enable_Auto_Fish_Pools"]:UpdateState(false, true)
        return
      end
      local _o6345, _o6346 = {}, _o6338["Equip_Rod"]:GetSelected()
      _o6338["Equip_Rod"]:ReplaceOptions(FischLibrary:GetOwnedRods())
      _o6338["Equip_Rod"]:UpdateSelection(_o6342)
      Maid.AutoFishPoolsRestore = function()
        for _o6347, _o6348 in ipairs(_o6345) do
          _o6338[_o6348]:UpdateState(false, true)
        end
        if _o6346 and _o6346 ~= _o6342 and table.find(_o6338["Equip_Rod"].Settings.Options, _o6346) then
          _o6338["Equip_Rod"]:UpdateSelection(_o6346)
        end
      end
      local _o6349, _o6350 = 0
      Maid.AutoFishPoolsMessages = FischLibrary:GetNet("RE/Notification").OnClientEvent:Connect(function(_o6351)
        _o6349 = _o6351 == _o6350 and _o6349 + 1 or 1
        _o6350 = _o6351
      end)
      local _o6352, _o6353, _o6354, _o6355 = (os.clock())
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Fish_Pools"].State do
        local _o6356 = false
        repeat
          if not _o6353 or not _o6353.Parent or not _o6354 or not _o6354.Parent then
            repeat
              task.wait(0.20000000000000001)
            until not Maid.BusyTrip and not FischLibrary:IsHooked()
            Maid.BusyTrip = "Auto Fish Pools"
            Maid.BusyTripHome = (Maid.AutoCast or Maid.LoopTeleport or Maid.FreezeCharacterRender or FischLibrary:IsFishing()) and Utility:GetHumanoidRootPart() and Utility:GetHumanoidRootPart().CFrame or nil
            FischLibrary:ReelIn()
            Utility:KillMaidInstance("AutoFishPoolsHold")
            Utility:KillMaidInstance("AutoFishPoolsFreeze")
            FischLibrary:TeleportTo(CFrame.new(_o6344), "Instant", 0)
            local _o6357 = os.clock()
            repeat
              task.wait(0.5)
            until #FischLibrary:GetPoolParts(_o6340, _o6344, 1000) > 0 or os.clock() - _o6357 > 10
            task.wait(1.5)
            local _o6358
            _o6354, _o6355 = nil, nil
            for _o6359, _o6360 in ipairs(FischLibrary:GetPoolParts(_o6340, _o6344, 1000)) do
              _o6358, _o6355 = FischLibrary:GetPoolStand(_o6360, Utility:GetCharacter())
              _o6354 = _o6354 or _o6360
              if _o6358 then
                _o6354 = _o6360
                break
              end
            end
            if not _o6354 and _o6353 then
              Utility:KillMaidInstance("BusyTrip")
              Utility:Notify(false, "Lost the " .. _o6339 .. " fish pool, retrying.")
              task.wait(5)
              _o6356 = true
              break
            end
            if not _o6354 then
              Utility:KillMaidInstance("BusyTrip")
              Utility:Notify(false, "No " .. _o6339 .. " fish pool is loaded at its spot right now.")
              _o6338["Enable_Auto_Fish_Pools"]:UpdateState(false, true)
              return
            end
            _o6353 = Utility:GetHumanoidRootPart()
            local _o6361, _o6362
            _o6358 = _o6358 or FischLibrary:GetShallowStand(_o6354, Utility:GetCharacter())
            if not _o6358 then
              local _o6363 = FischLibrary:GetMyBoat()
              if not _o6363 then
                local _o6364, _o6365 = FischLibrary:GetOwnedBoats(), _o6338["Boat_Choice"]:GetSelected()
                _o6365 = table.find(_o6364, _o6365) and _o6365 or _o6364[1]
                if not _o6365 then
                  Utility:KillMaidInstance("BusyTrip")
                  Utility:Notify(false, _o6339 .. " has no shore, you need a boat to fish it.")
                  _o6338["Enable_Auto_Fish_Pools"]:UpdateState(false, true)
                  return
                end
                if FischLibrary:TalkAndChoose("Moosewood Shipwright", "ships", 5, false) then
                  FischLibrary:SpawnBoat(_o6365)
                end
                FischLibrary:CloseShipwright()
                local _o6366 = os.clock()
                repeat
                  task.wait(0.10000000000000001)
                  _o6363 = FischLibrary:GetMyBoat()
                until _o6363 or os.clock() - _o6366 > 5
                task.wait(0.5)
                Utility:GetHumanoid().Sit = false
                task.wait(0.29999999999999999)
              end
              _o6361 = _o6363 and _o6363:FindFirstChild("Base")
              if not _o6361 then
                Utility:KillMaidInstance("BusyTrip")
                Utility:Notify(false, "Could not spawn a boat for " .. _o6339 .. ".")
                _o6338["Enable_Auto_Fish_Pools"]:UpdateState(false, true)
                return
              end
              local _o6367, _o6368 = _o6354.Position.Y + _o6354.Size.Y / 2, _o6354.CFrame:PointToWorldSpace(Vector3.new(math.min(20, math.max(_o6354.Size.X / 2 - 2, 0)), 0, 0))
              _o6355 = Vector3.new(_o6368.X, _o6367, _o6368.Z)
              _o6362 = CFrame.lookAt(Vector3.new(_o6354.Position.X, _o6367 + _o6361.Size.Y / 2, _o6354.Position.Z), Vector3.new(_o6355.X, _o6367 + _o6361.Size.Y / 2, _o6355.Z))
              _o6361.AssemblyLinearVelocity = Vector3.zero
              _o6361.CFrame = _o6362
              task.wait(0.5)
              FischQuests:StandOnBoat(_o6363)
              _o6358 = Utility:GetHumanoidRootPart().Position
            end
            local _o6369 = FischQuests:GetGroundedCFrame(FischQuests:GetWaterFacing(CFrame.new(_o6358 or _o6354.Position + Vector3.new(0, _o6354.Size.Y / 2 + 3, 0)), _o6355 or _o6354.Position))
            _o6353.CFrame = _o6369
            Maid.AutoFishPoolsFreeze = UniversalLibrary.CreateFreezeVelocity()
            Maid.AutoFishPoolsHold = Services.RunService.Heartbeat:Connect(function()
              if not _o6353.Parent or Maid.BusyTrip then
                return
              end
              if _o6361 and _o6361.Parent then
                _o6361.AssemblyLinearVelocity = Vector3.zero
                _o6361.AssemblyAngularVelocity = Vector3.zero
                _o6361.CFrame = _o6362
              end
              _o6353.AssemblyLinearVelocity = Vector3.zero
              _o6353.AssemblyAngularVelocity = Vector3.zero
              _o6353.CFrame = _o6369
            end)
            for _o6370, _o6371 in ipairs({"Enable_Auto_Equip_Rod", "Enable_Auto_Cast", "Enable_Auto_Shake", "Enable_Auto_Reel"}) do
              if not _o6338[_o6371].State then
                _o6338[_o6371]:UpdateState(true, true)
                table.insert(_o6345, _o6371)
              end
            end
            _o6349 = 0
            _o6352 = os.clock()
            Utility:KillMaidInstance("BusyTrip")
          end
          local _o6372 = FischLibrary:GetRodInHand()
          local _o6373 = _o6372 and _o6372:FindFirstChild("bobber")
          if _o6373 or Maid.BusyTrip or FischLibrary:IsHooked() then
            _o6352 = os.clock()
          elseif os.clock() - _o6352 > 30 then
            Utility:Notify(false, "Could not cast at " .. _o6339 .. ", stopping.")
            _o6338["Enable_Auto_Fish_Pools"]:UpdateState(false, true)
            return
          end
          if _o6373 and not Maid.BusyTrip and FischLibrary:GetRodState(_o6372) == 5 and not FischQuests:IsInsideZone(_o6354, _o6373.Position) then
            local _o6374 = FischLibrary:GetBobberLanding(_o6355 or _o6354.Position)
            if _o6374 then
              _o6373.AssemblyLinearVelocity = Vector3.zero
              _o6373.CFrame = CFrame.new(_o6374)
            end
          end
          if _o6349 >= 3 then
            Utility:Notify(false, _o6339 .. ": " .. tostring(_o6350))
            _o6338["Enable_Auto_Fish_Pools"]:UpdateState(false, true)
            return
          end
          task.wait(0.10000000000000001)
          _o6356 = true
        until true
        if not _o6356 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6336]:Dropdown({Name = "Fish Pool", Search = true, Multi = false, Required = true, Options = FischLibrary:GetFishPoolNames(), Default = 1, Callback = function(_o6375)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Auto Fishing.lua"] = function(...)
  local _o6376 = "Auto Fishing"
  Sections[_o6376]:Toggle({Name = "Enable Auto Equip Rod", KeybindEnabled = true, Default = false, Callback = function(_o6377)
    if not _o6377 then
      Utility:KillMaidInstance("AutoEquipRod")
      return
    end
    Maid.AutoEquipRod = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Equip_Rod"].State do
        local _o6378 = false
        repeat
          if Maid.BusyTrip then
            task.wait(0.20000000000000001)
            _o6378 = true
            break
          end
          local _o6379 = NonomyLibrary:ReturnFeatures()
          local _o6380, _o6381 = _o6379["Equip_Rod"]:GetSelected(), FischLibrary:GetOwnedRods()
          if #_o6381 ~= #_o6379["Equip_Rod"].Settings.Options then
            _o6379["Equip_Rod"]:ReplaceOptions(_o6381)
            _o6379["Equip_Rod"]:UpdateSelection(table.find(_o6381, _o6380) and _o6380 or _o6381[1])
          end
          if typeof(_o6380) == "string" and FischLibrary:GetEquippedRod() ~= _o6380 then
            FischLibrary:EquipRod(_o6380)
            local _o6382 = os.clock()
            repeat
              task.wait(0.10000000000000001)
            until FischLibrary:GetEquippedRod() == _o6380 or os.clock() - _o6382 > 5
            if FischLibrary:GetEquippedRod() ~= _o6380 then
              Utility:Notify(false, "Could not equip " .. _o6380 .. ".")
              _o6379["Enable_Auto_Equip_Rod"]:UpdateState(false, true)
              return
            end
            Utility:GetUserBackpack():WaitForChild(_o6380, 5)
          end
          if not FischLibrary:GetHeldTool() then
            local _o6383, _o6384 = FischLibrary:GetRodInBackpack(), Utility:GetCharacterTimeout() and Utility:GetHumanoid()
            if _o6383 and _o6384 then
              _o6384:EquipTool(_o6383)
            end
          end
          task.wait(_o6379["Equip_Rod_Delay"]:GetValue())
          _o6378 = true
        until true
        if not _o6378 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6376]:Slider({Name = "Equip Rod Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o6385)
  end}, "WriteHere")
  Sections[_o6376]:Dropdown({Name = "Equip Rod", Search = true, Multi = false, Required = true, Options = FischLibrary:GetOwnedRods(), Default = table.find(FischLibrary:GetOwnedRods(), FischLibrary:GetEquippedRod()) or 1, Callback = function(_o6386)
  end}, "WriteHere")
  Sections[_o6376]:Divider()
  Sections[_o6376]:Toggle({Name = "Enable Auto Cast", KeybindEnabled = true, Default = false, Callback = function(_o6387)
    if not _o6387 then
      Utility:KillMaidInstance("AutoCast")
      return
    end
    Maid.AutoCast = task.spawn(function()
      local _o6388
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Cast"].State do
        local _o6389 = false
        repeat
          local _o6390, _o6391 = NonomyLibrary:ReturnFeatures(), FischLibrary:GetRodInHand()
          local _o6392 = _o6391 and FischLibrary:GetRodState(_o6391)
          if _o6391 and not FischLibrary:GetShakeUI() and (_o6392 == 4 or _o6392 == 5 or _o6392 == 3 and FischLibrary:IsCasted(_o6391)) then
            _o6388 = _o6388 or os.clock()
            if os.clock() - _o6388 > _o6390["Cast_Timeout"]:GetValue() then
              local _o6393 = Utility:GetHumanoid()
              _o6388 = nil
              if _o6393 then
                _o6393:UnequipTools()
                task.wait(0.40000000000000002 + math.random() * 0.40000000000000002)
                if _o6391.Parent == Utility:GetUserBackpack() then
                  _o6393:EquipTool(_o6391)
                end
              end
            end
          else
            _o6388 = nil
          end
          if _o6391 and not Maid.BusyTrip and not FischLibrary:GetNukeBalance() and not FischLibrary:IsCasted(_o6391) and not FischLibrary:GetShakeUI() and FischLibrary:GetRodState(_o6391) == 3 then
            task.wait(_o6390["Cast_Interval"]:GetValue() + math.random() * 0.40000000000000002)
            if FischLibrary:GetRodInHand() ~= _o6391 or Maid.BusyTrip or FischLibrary:IsCasted(_o6391) or FischLibrary:GetShakeUI() or FischLibrary:GetRodState(_o6391) ~= 3 or not NonomyLibrary:ReturnFeatures()["Enable_Auto_Cast"].State then
              _o6389 = true
              break
            end
            FischLibrary:CastRod(FischLibrary:GetCastPower(_o6390["Cast_Mode"]:GetSelected()))
            if _o6390["Instant_Bobber"].State then
              local _o6394 = os.clock()
              repeat
                task.wait()
              until FischLibrary:GetRodState(_o6391) == 5 or os.clock() - _o6394 > 2
              local _o6395, _o6396 = _o6391:FindFirstChild("bobber"), Utility:GetHumanoidRootPart()
              local _o6397 = _o6395 and FischLibrary:GetRodState(_o6391) == 5 and (FischLibrary:GetBobberLanding(_o6395.Position) or _o6396 and FischLibrary:GetNearestZonePoint(_o6396.Position, 40))
              if _o6397 then
                _o6395.AssemblyLinearVelocity = Vector3.zero
                _o6395.CFrame = CFrame.new(_o6397)
              end
            end
          end
          task.wait(0.10000000000000001)
          _o6389 = true
        until true
        if not _o6389 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6376]:CheckBox({Name = "Instant Bobber", Default = false, Callback = function(_o6398)
  end}, "WriteHere")
  Sections[_o6376]:Slider({Name = "Cast Interval", DisplayMethod = "Tenths", Minimum = 0.59999999999999998, Maximum = 10, Default = 0.90000000000000002, Callback = function(_o6399)
  end}, "WriteHere")
  Sections[_o6376]:Slider({Name = "Cast Timeout", DisplayMethod = "Tenths", Minimum = 1, Maximum = 30, Default = 3, Callback = function(_o6400)
  end}, "WriteHere")
  Sections[_o6376]:Dropdown({Name = "Cast Mode", Search = false, Multi = false, Required = true, Options = {"Perfect", "Legit", "Random"}, Default = 1, Callback = function(_o6401)
  end}, "WriteHere")
  Sections[_o6376]:Divider()
  Sections[_o6376]:Toggle({Name = "Enable Auto Shake", KeybindEnabled = true, Default = false, Callback = function(_o6402)
    if not _o6402 then
      Utility:KillMaidInstance("AutoShake")
      Utility:KillMaidInstance("AutoShakeHook")
      return
    end
    Utility:KillMaidInstance("AutoShakeHook")
    local _o6403 = FischLibrary:GetLureShakeController()
    if not _o6403 then
      Utility:Notify(false, "Could not find the shake controller.")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Shake"]:UpdateState(false, true)
      return
    end
    local _o6404, _o6405, _o6406, _o6407 = rawget(_o6403, "StartMinigame"), _o6403.StartMinigame, FischLibrary:GetOpenShakeInterval() or 0.25, 0
    Maid.AutoShakeHook = function()
      _o6403.StartMinigame = _o6404
    end
    _o6403.StartMinigame = function(_o6408, _o6409, ...)
      local _o6410 = NonomyLibrary:ReturnFeatures()
      _o6406 = FischLibrary:GetShakeInterval(_o6409)
      _o6407 = os.clock() + (_o6410["Shake_Mode"]:IsSelected("Fastest") and _o6406 + 0.02 or math.max(_o6410["Shake_Delay"]:GetValue(), _o6406 + 0.02) + math.random() * 0.14999999999999999)
      return _o6405(_o6408, _o6409, ...)
    end
    Maid.AutoShake = task.spawn(function()
      local _o6411
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Shake"].State do
        local _o6412, _o6413 = NonomyLibrary:ReturnFeatures(), Maid.MockShakeHandle
        if _o6413 ~= _o6411 then
          _o6411 = _o6413
          if _o6413 then
            _o6406 = FischLibrary:GetShakeInterval(_o6413)
            _o6407 = os.clock() + (_o6412["Shake_Mode"]:IsSelected("Fastest") and _o6406 + 0.02 or math.max(_o6412["Shake_Delay"]:GetValue(), _o6406 + 0.02) + math.random() * 0.14999999999999999)
          end
        end
        if (_o6413 or FischLibrary:GetShakeUI()) and os.clock() >= _o6407 then
          if math.random(1, 100) > _o6412["Shake_Miss_Chance"]:GetValue() then
            if _o6413 then
              FischLibrary:ClickMockShake(_o6413)
            else
              FischLibrary:Shake()
            end
          end
          if _o6412["Shake_Mode"]:IsSelected("Fastest") then
            _o6407 = os.clock() + _o6406 + 0.02
          else
            _o6407 = os.clock() + math.max(_o6412["Shake_Delay"]:GetValue(), _o6406 + 0.02) + math.random() * 0.14999999999999999
          end
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o6376]:Slider({Name = "Shake Delay", DisplayMethod = "Tenths", Minimum = 0.40000000000000002, Maximum = 2, Default = 0.5, Callback = function(_o6414)
  end}, "WriteHere")
  Sections[_o6376]:Slider({Name = "Shake Miss Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 0, Callback = function(_o6415)
  end}, "WriteHere")
  Sections[_o6376]:Dropdown({Name = "Shake Mode", Search = false, Multi = false, Required = true, Options = {"Fastest", "Legit"}, Default = 2, Callback = function(_o6416)
  end}, "WriteHere")
  Sections[_o6376]:Divider()
  Sections[_o6376]:Toggle({Name = "Enable Auto Reel", KeybindEnabled = true, Default = false, Callback = function(_o6417)
    if not _o6417 then
      Utility:KillMaidInstance("AutoReel")
      Utility:KillMaidInstance("AutoReelFollow")
      Utility:KillMaidInstance("AutoReelSubs")
      Utility:KillMaidInstance("AutoReelHooks")
      return
    end
    Maid.AutoReel = task.spawn(function()
      local _o6418
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Reel"].State do
        local _o6419 = false
        repeat
          local _o6420, _o6421 = NonomyLibrary:ReturnFeatures(), Maid.MockReelHandle
          local _o6422 = FischLibrary:GetActiveReel() or _o6421 and _o6421.Reel
          if not _o6422 or _o6422 == _o6418 or FischLibrary:IsReelOver(_o6422) then
            task.wait(0.10000000000000001)
            _o6419 = true
            break
          end
          _o6418 = _o6422
          local _o6423, _o6424, _o6425, _o6426 = FischLibrary:GetReelController(), os.clock(), {_o6422}, _o6420["Reel_Mode"]:IsSelected("Blatant")
          local _o6427 = _o6426 and _o6420["Boss_Damage_Taken"]:GetValue() / 100 or 1
          local _o6428, _o6429, _o6430, _o6431, _o6432, _o6433, _o6434, _o6435 = {FischLibrary:HookReelChecks(_o6422, _o6427, _o6426)}, {}, {}, {}, {}, {Notes = {}, Done = {}}, 0, 0.90000000000000002 + math.random() * 0.080000000000000002
          Maid.AutoReelHooks = function()
            for _o6436, _o6437 in ipairs(_o6428) do
              _o6437()
            end
          end
          if _o6423 and typeof(_o6423.OnReelCreated) == "table" then
            Maid.AutoReelSubs = _o6423.OnReelCreated:Connect(function(_o6438)
              if typeof(_o6438) == "table" and _o6438 ~= _o6422 and _o6438.mock and _o6438.mock ~= FischLibrary.MockName then
                table.insert(_o6425, _o6438)
                task.defer(function()
                  table.insert(_o6428, FischLibrary:HookReelChecks(_o6438, _o6427, _o6426))
                end)
              end
            end)
          end
          if typeof(_o6422.OnRenderStep) == "table" then
            Maid.AutoReelFollow = _o6422.OnRenderStep:Connect(function(_o6439)
              local _o6440 = NonomyLibrary:ReturnFeatures()
              local _o6441, _o6442, _o6443 = _o6440["Reel_Mode"]:GetSelected(), os.clock(), _o6440["Use_Reel_Abilities"].State and FischLibrary:GetRhythmBoard()
              for _o6444, _o6445 in ipairs(_o6443 and FischLibrary:GetRhythmPresses(_o6443, _o6433, 0.02) or {}) do
                task.spawn(Utility.SendKey, Utility, _o6445, 0.029999999999999999)
              end
              for _o6446, _o6447 in ipairs(_o6425) do
                if _o6447.active then
                  local _o6448, _o6449 = FischLibrary:GetReelTarget(_o6447), FischLibrary:GetReelDanger(_o6447)
                  if _o6449 >= 80 then
                    _o6429[_o6447] = true
                  elseif _o6449 <= 45 then
                    _o6429[_o6447] = nil
                  end
                  if _o6429[_o6447] then
                    _o6448 = _o6448 > 0.5 and math.max(_o6448 - 0.45000000000000001, 0) or math.min(_o6448 + 0.45000000000000001, 1)
                  end
                  local _o6450 = FischLibrary:GetReelOverrideTarget(_o6447)
                  if _o6450 then
                    _o6448 = _o6450
                  end
                  local _o6451, _o6452, _o6453, _o6454 = _o6441 ~= "Blatant" and FischLibrary:GetReelHazards(_o6447) or {}, {}, false, false
                  if _o6441 ~= "Blatant" then
                    _o6432[_o6447] = _o6432[_o6447] or {}
                    local _o6455, _o6456 = FischLibrary:GetReelObjects(_o6447, _o6432[_o6447])
                    _o6452 = _o6455
                    for _o6457, _o6458 in ipairs(_o6456) do
                      table.insert(_o6451, _o6458)
                    end
                    local _o6459 = FischLibrary:GetReelNoteTarget(_o6447, 16)
                    local _o6460 = _o6459 or FischLibrary:GetCollectReelTarget(_o6447, _o6448, _o6452)
                    local _o6461 = FischLibrary:GetSafeReelTarget(_o6447, _o6460, _o6451)
                    _o6453 = _o6450 ~= nil or _o6459 ~= nil or math.abs(_o6461 - _o6460) > 0.001
                    _o6454 = math.abs(_o6461 - _o6460) > 0.001
                    _o6448 = _o6461
                  end
                  local _o6462, _o6463, _o6464 = FischLibrary:GetReelInputRules(_o6447)
                  local _o6465 = FischLibrary:GetReelChargeHold(_o6447)
                  if _o6441 == "Natural" then
                    _o6431[_o6447] = _o6431[_o6447] or {Notes = {}, LastSwitch = 0}
                    local _o6466 = _o6431[_o6447]
                    local _o6467 = FischLibrary:GetReelNotes(_o6447, _o6466.Notes)
                    if _o6442 - _o6466.LastSwitch >= math.max(FischLibrary.ReelPlanSettings.Dwell, _o6462 or 0) then
                      local _o6468 = FischLibrary:IsSwitchTowardFish(_o6447)
                      local _o6469, _o6470 = _o6464 and _o6447.onbar and not _o6468 and _o6447.core.rod.CurrentInputDirection == 1, FischLibrary:PlanReelInput(_o6447, _o6448, _o6451, not _o6429[_o6447] and not _o6454 and not _o6450, _o6467, _o6452, _o6463 ~= nil and _o6468 and _o6442 - _o6466.LastSwitch > _o6463, nil, _o6462)
                      if _o6470 and _o6470 ~= _o6447.core.rod.CurrentInputDirection and not (_o6469 and _o6470 == -1) and FischLibrary:ApplyReelInput(_o6447, _o6470) then
                        _o6466.LastSwitch = _o6442
                      end
                    end
                  elseif _o6441 == "Legit" then
                    _o6430[_o6447] = _o6430[_o6447] or {Velocity = 0, FishVelocity = 0}
                    FischLibrary:StepLegitReel(_o6447, _o6448, _o6430[_o6447], _o6439, _o6440["Legit_Reel_Speed"]:GetValue() / 28, _o6453)
                    FischLibrary:StepLegitInput(_o6447, _o6430[_o6447], _o6442, _o6462, _o6463, _o6465)
                  elseif _o6440["Human_Reel_Time"].State then
                    FischLibrary:FollowReelFish(_o6447, 1, _o6448)
                  end
                  if _o6440["Use_Reel_Abilities"].State then
                    local _o6471 = FischLibrary:GetReelPassives(_o6447)
                    if _o6471.MiguRodClient and FischLibrary:FinishMiguCounter(_o6471.MiguRodClient, _o6435) then
                      _o6435 = 0.90000000000000002 + math.random() * 0.080000000000000002
                    end
                    if _o6471.StellarwaveMelody_ZodiacWheel and _o6442 >= _o6434 and FischLibrary:ClickZodiacSign(_o6471.StellarwaveMelody_ZodiacWheel) then
                      _o6434 = _o6442 + 0.34999999999999998 + math.random() * 0.34999999999999998
                    end
                    if _o6471.RecordBreaker then
                      FischLibrary:SubmitRecordDisc(_o6471.RecordBreaker)
                    end
                  end
                end
              end
            end)
          end
          if _o6420["Reel_Mode"]:IsSelected("Blatant") then
            local _o6472 = _o6420["Reel_Delay"]:GetValue()
            if _o6420["Human_Reel_Time"].State then
              repeat
                task.wait()
              until _o6422.ready or FischLibrary:IsReelOver(_o6422) or os.clock() - _o6424 > 2
              _o6472 = math.max(_o6472, FischLibrary:GetPerfectReelTime(_o6422) + 0.29999999999999999 + math.random() * 1.2)
            end
            while not FischLibrary:IsReelOver(_o6422) and os.clock() - _o6424 < _o6472 and NonomyLibrary:ReturnFeatures()["Enable_Auto_Reel"].State do
              task.wait()
            end
            for _o6473, _o6474 in ipairs(_o6425) do
              if not FischLibrary:IsReelOver(_o6474) then
                FischLibrary:ForceReelProgress(_o6474)
              end
            end
          end
          while not FischLibrary:IsReelOver(_o6422) and NonomyLibrary:ReturnFeatures()["Enable_Auto_Reel"].State and os.clock() - _o6424 < 180 do
            task.wait()
          end
          Utility:KillMaidInstance("AutoReelFollow")
          Utility:KillMaidInstance("AutoReelSubs")
          Utility:KillMaidInstance("AutoReelHooks")
          _o6419 = true
        until true
        if not _o6419 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6376]:CheckBox({Name = "Human Reel Time", Default = true, Callback = function(_o6475)
  end}, "WriteHere")
  Sections[_o6376]:CheckBox({Name = "Use Reel Abilities", Default = true, Callback = function(_o6476)
  end}, "WriteHere")
  Sections[_o6376]:Slider({Name = "Reel Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 0.5, Callback = function(_o6477)
  end}, "WriteHere")
  Sections[_o6376]:Slider({Name = "Legit Reel Speed", DisplayMethod = "Round", Minimum = 20, Maximum = 60, Default = 25, Callback = function(_o6478)
  end}, "WriteHere")
  Sections[_o6376]:Slider({Name = "Boss Damage Taken", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 25, Callback = function(_o6479)
  end}, "WriteHere")
  Sections[_o6376]:Dropdown({Name = "Reel Mode", Search = false, Multi = false, Required = true, Options = {"Blatant", "Legit", "Natural"}, Default = 1, Callback = function(_o6480)
  end}, "WriteHere")
  Sections[_o6376]:Divider()
  Sections[_o6376]:Toggle({Name = "Enable Auto Nuke", KeybindEnabled = true, Default = false, Callback = function(_o6481)
    if not _o6481 then
      Utility:KillMaidInstance("AutoNuke")
      return
    end
    Maid.AutoNuke = task.spawn(function()
      local _o6482
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Nuke"].State do
        local _o6483 = FischLibrary:GetNukeBalance()
        if _o6483 then
          _o6482 = _o6482 or os.clock()
        elseif _o6482 then
          local _o6484 = NonomyLibrary:ReturnFeatures()
          local _o6485, _o6486, _o6487 = _o6484["Webhook_Link"]:GetInput(), _o6484["Webhook_Ping_Mode"]:GetSelected(), os.clock() - _o6482 >= 9.5999999999999996
          _o6482 = nil
          if _o6487 then
            Utility:Notify(false, "Nuke balanced and stored in your inventory.")
            if _o6484["Webhook_Nuke_Stored"].State and Webhook:ValidateInput(_o6485) then
              task.spawn(Webhook.SendEventMessage, Webhook, _o6485, "Alert", {Source = "Fisch", Type = "Success", Title = "Nuke Stored", Message = "Balanced a nuke and stored it in your inventory."}, {Mode = _o6486 == "Specific User ID" and "UserId" or _o6486, UserId = _o6484["Webhook_Ping_User_ID"]:GetInput()})
            end
          end
        end
        if _o6483 and math.abs(_o6483) > 3 + math.random() * 3 then
          Utility:SendKey(_o6483 > 0 and "Q" or "E", 0.014999999999999999 + math.random() * 0.014999999999999999)
          task.wait(math.abs(_o6483) > 10 and 0.01 + math.random() * 0.014999999999999999 or 0.029999999999999999 + math.random() * 0.029999999999999999)
        else
          task.wait()
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6376]:Divider()
  Sections[_o6376]:Toggle({Name = "Enable Auto Bait", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o6488)
    if not _o6488 then
      Utility:KillMaidInstance("AutoBait")
      return
    end
    Maid.AutoBait = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Bait"].State do
        local _o6489, _o6490 = NonomyLibrary:ReturnFeatures(), {}
        for _o6491, _o6492 in ipairs(_o6489["Bait_Choice"].Settings.Options) do
          if _o6489["Bait_Choice"]:IsSelected(_o6492) then
            table.insert(_o6490, _o6492)
          end
        end
        local _o6493 = FischLibrary:GetStat("bait")
        local _o6494 = FischLibrary:PickBait(_o6490, _o6489["Bait_Order"]:GetSelected(), _o6493 and _o6493.Value)
        if not _o6494 then
          Utility:Notify(false, "Out of every selected bait.")
          _o6489["Enable_Auto_Bait"]:UpdateState(false, true)
          return
        end
        FischLibrary:EquipBait(_o6494)
        task.wait(_o6489["Bait_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o6376]:Slider({Name = "Bait Check Interval", PremiumFeature = true, DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o6495)
  end}, "WriteHere")
  Sections[_o6376]:Dropdown({Name = "Bait Choice", PremiumFeature = true, Search = true, Multi = true, Required = true, Options = FischLibrary:GetBaitNames(), Default = {FischLibrary:GetBaitNames()[1]}, Callback = function(_o6496)
  end}, "WriteHere")
  Sections[_o6376]:Dropdown({Name = "Bait Order", PremiumFeature = true, Search = false, Multi = false, Required = true, Options = {"In Order", "Random", "Highest Amount", "Lowest Amount"}, Default = 1, Callback = function(_o6497)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Boat Management.lua"] = function(...)
  local _o6498 = "Boat Management"
  Sections[_o6498]:Button({Name = "Open Shipwright", KeybindEnabled = true, Callback = function()
    repeat
      task.wait(0.20000000000000001)
    until not Maid.BusyTrip and not FischLibrary:IsHooked()
    Maid.BusyTrip = "Open Shipwright"
    FischLibrary:ReelIn()
    local _o6499, _o6500 = FischLibrary:TalkAndChoose("Moosewood Shipwright", "ships", 5, NonomyLibrary:ReturnFeatures()["Return_After_Shipwright"].State)
    Utility:KillMaidInstance("BusyTrip")
    if not _o6499 and _o6500 then
      Utility:Notify(false, _o6500)
    end
  end}, "WriteHere")
  Sections[_o6498]:Button({Name = "Spawn Boat", KeybindEnabled = true, Callback = function()
    local _o6501, _o6502 = NonomyLibrary:ReturnFeatures(), FischLibrary:GetOwnedBoats()
    local _o6503 = _o6501["Boat_Choice"]:GetSelected()
    if #_o6502 ~= #_o6501["Boat_Choice"].Settings.Options then
      _o6503 = table.find(_o6502, _o6503) and _o6503 or _o6502[1]
      _o6501["Boat_Choice"]:ReplaceOptions(_o6502)
      _o6501["Boat_Choice"]:UpdateSelection(_o6503)
    end
    if typeof(_o6503) ~= "string" then
      Utility:Notify(false, "You do not own any boats.")
      return
    end
    repeat
      task.wait(0.20000000000000001)
    until not Maid.BusyTrip and not FischLibrary:IsHooked()
    Maid.BusyTrip = "Spawn Boat"
    FischLibrary:ReelIn()
    local _o6504, _o6505 = FischLibrary:TalkAndChoose("Moosewood Shipwright", "ships", 5, _o6501["Return_After_Shipwright"].State)
    Utility:KillMaidInstance("BusyTrip")
    if not _o6504 then
      Utility:Notify(false, _o6505 or "The Shipwright did not respond.")
      return
    end
    local _o6506, _o6507 = Utility:GetHumanoidRootPart().CFrame, FischLibrary:SpawnBoat(_o6503)
    FischLibrary:CloseShipwright()
    if not _o6507 then
      Utility:Notify(false, "Could not spawn " .. _o6503 .. ".")
      return
    end
    local _o6508 = os.clock()
    repeat
      task.wait(0.10000000000000001)
    until FischLibrary:IsSeatedInBoat(FischLibrary:GetMyBoat()) or os.clock() - _o6508 > 3
    if FischLibrary:IsSeatedInBoat(FischLibrary:GetMyBoat()) then
      Utility:GetHumanoid().Sit = false
      task.wait(0.20000000000000001)
      Utility:GetHumanoidRootPart().CFrame = _o6506
    end
  end}, "WriteHere")
  Sections[_o6498]:CheckBox({Name = "Return After Shipwright", Default = true, Callback = function(_o6509)
  end}, "WriteHere")
  Sections[_o6498]:Dropdown({Name = "Boat Choice", Search = true, Multi = false, Required = true, Options = FischLibrary:GetOwnedBoats(), Default = 1, Callback = function(_o6510)
  end}, "WriteHere")
  Sections[_o6498]:Divider()
  Sections[_o6498]:Button({Name = "Teleport Boat To Me", KeybindEnabled = true, Callback = function()
    local _o6511, _o6512 = FischLibrary:GetMyBoat(), Utility:GetHumanoidRootPart()
    local _o6513 = _o6511 and _o6511:FindFirstChild("Base")
    if not _o6513 or not _o6512 then
      Utility:Notify(false, "Spawn a boat first.")
      return
    end
    if FischLibrary:IsSeatedInBoat(_o6511) then
      return
    end
    FischLibrary:MoveBoatTo(_o6511, _o6512.Position + _o6512.CFrame.LookVector * Vector3.new(1, 0, 1) * 10)
  end}, "WriteHere")
  Sections[_o6498]:Button({Name = "Teleport Boat To Player", KeybindEnabled = true, Callback = function()
    local _o6514 = NonomyLibrary:ReturnFeatures()["Boat_Teleport_Target"]:GetSelectedPlayers()[1]
    local _o6515 = _o6514 and Utility:GetPlayerRoot(_o6514, 3)
    local _o6516, _o6517 = _o6515 and _o6515.CFrame or _o6514 and _o6514.Character and _o6514.Character:GetPivot(), FischLibrary:GetMyBoat()
    if not _o6517 or not _o6516 then
      Utility:Notify(false, _o6517 and "Pick a player to teleport your boat to." or "Spawn a boat first.")
      return
    end
    FischLibrary:MoveBoatTo(_o6517, _o6516.Position - _o6516.LookVector * Vector3.new(1, 0, 1) * 10)
  end}, "WriteHere")
  Sections[_o6498]:Button({Name = "Break Boat", KeybindEnabled = true, Callback = function()
    local _o6518 = FischLibrary:StripBoatDrive(FischLibrary:GetMyBoat())
    local _o6519 = _o6518 and _o6518:FindFirstChild("Rot")
    if not _o6519 then
      Utility:Notify(false, "Spawn a boat first.")
      return
    end
    _o6519.D = 0
    _o6519.P = 99999999999999
  end}, "WriteHere")
  Sections[_o6498]:Button({Name = "Fix Boat", KeybindEnabled = true, Callback = function()
    local _o6520, _o6521 = NonomyLibrary:ReturnFeatures(), FischLibrary:GetMyBoat()
    local _o6522, _o6523 = _o6521 and _o6521:FindFirstChild("Base"), _o6521 and _o6521.Name or _o6520["Boat_Choice"]:GetSelected()
    local _o6524, _o6525 = _o6522 and _o6522.CFrame, _o6521 and FischLibrary:IsSeatedInBoat(_o6521)
    if typeof(_o6523) ~= "string" then
      return
    end
    if _o6525 then
      Utility:GetHumanoid().Sit = false
      task.wait(0.29999999999999999)
    end
    repeat
      task.wait(0.20000000000000001)
    until not Maid.BusyTrip and not FischLibrary:IsHooked()
    Maid.BusyTrip = "Fix Boat"
    FischLibrary:ReelIn()
    local _o6526, _o6527 = FischLibrary:TalkAndChoose("Moosewood Shipwright", "ships", 6, true)
    Utility:KillMaidInstance("BusyTrip")
    if not _o6526 then
      Utility:Notify(false, _o6527 or "The Shipwright did not respond.")
      return
    end
    if _o6521 then
      local _o6528 = FischLibrary:GetNet("RE/Boats/Despawn")
      if _o6528 then
        _o6528:FireServer()
      end
      local _o6529 = os.clock()
      repeat
        task.wait(0.10000000000000001)
      until not FischLibrary:GetMyBoat() or os.clock() - _o6529 > 3
    end
    local _o6530 = FischLibrary:SpawnBoat(_o6523)
    FischLibrary:CloseShipwright()
    local _o6531, _o6532 = nil, os.clock()
    repeat
      task.wait(0.10000000000000001)
      _o6531 = FischLibrary:GetMyBoat()
    until _o6531 or os.clock() - _o6532 > 5
    if not _o6530 or not _o6531 then
      Utility:Notify(false, "Could not respawn " .. _o6523 .. ".")
      return
    end
    local _o6533 = _o6531:WaitForChild("Base", 5)
    if _o6524 and _o6533 then
      task.wait(0.5)
      _o6533.AssemblyLinearVelocity = Vector3.zero
      _o6533.CFrame = _o6524
    end
    if _o6525 and _o6531:FindFirstChild("owner") then
      task.wait(0.29999999999999999)
      Utility:GetHumanoidRootPart().CFrame = _o6531.owner.CFrame + Vector3.new(0, 2, 0)
      task.wait(0.20000000000000001)
      _o6531.owner:Sit(Utility:GetHumanoid())
    end
  end}, "WriteHere")
  Sections[_o6498]:PlayerDropdown({Name = "Boat Teleport Target", Search = true, Multi = false, Required = false, IncludeSelf = false, Callback = function(_o6534)
  end}, "WriteHere")
  Sections[_o6498]:Divider()
  Sections[_o6498]:Toggle({Name = "Enable Boat Fling", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o6535)
    if not _o6535 then
      Utility:KillMaidInstance("BoatFling")
      Utility:KillMaidInstance("BoatFlingRestore")
      return
    end
    Utility:KillMaidInstance("BoatFlingRestore")
    local _o6536 = NonomyLibrary:ReturnFeatures()
    local _o6537 = _o6536["Fling_Target"]:GetSelectedPlayers()[1]
    local _o6538, _o6539 = _o6537 and Utility:GetPlayerRoot(_o6537, 3), FischLibrary:GetMyBoat()
    local _o6540 = _o6539 and _o6539:FindFirstChild("Base")
    for _o6541, _o6542 in ipairs(_o6538 and _o6540 and FischLibrary.BoatSuspendFlags or {}) do
      if _o6542 ~= "Enable_Boat_Fling" and _o6536[_o6542].State then
        _o6536[_o6542]:UpdateState(false, true)
      end
    end
    local _o6543 = _o6538 and _o6540 and FischLibrary:SuspendBoat(_o6539)
    if not _o6543 then
      Utility:Notify(false, "Pick a target and spawn a boat first.")
      _o6536["Enable_Boat_Fling"]:UpdateState(false, true)
      return
    end
    local _o6544, _o6545 = _o6540.CFrame, Services.Workspace.FallenPartsDestroyHeight
    Maid.BoatFlingRestore = function()
      _o6543()
      Services.Workspace.FallenPartsDestroyHeight = _o6545
      if _o6540.Parent then
        _o6540.AssemblyLinearVelocity = Vector3.zero
        _o6540.AssemblyAngularVelocity = Vector3.zero
        _o6540.CFrame = _o6544
      end
    end
    Services.Workspace.FallenPartsDestroyHeight = 0 / 0
    Maid.BoatFling = task.spawn(function()
      local _o6546, _o6547, _o6548 = os.clock(), 0, false
      while NonomyLibrary:ReturnFeatures()["Enable_Boat_Fling"].State do
        local _o6549 = NonomyLibrary:ReturnFeatures()
        local _o6550 = _o6549["Boat_Fling_Power"]:GetValue()
        if not _o6538.Parent or not _o6540.Parent or os.clock() - _o6546 > _o6549["Boat_Fling_Duration"]:GetValue() then
          break
        end
        if os.clock() - _o6546 > 0.29999999999999999 and _o6538.AssemblyLinearVelocity.Magnitude > _o6549["Fling_Stop_Speed"]:GetValue() then
          break
        end
        _o6547 = _o6547 + 100
        _o6548 = not _o6548
        local _o6551 = _o6538.AssemblyLinearVelocity * Vector3.new(1, 0, 1) * _o6549["Fling_Prediction"]:GetValue()
        _o6540.CFrame = CFrame.new(_o6538.Position + _o6551 + Vector3.new(0, _o6548 and 1.5 or -1.5, 0)) * CFrame.Angles(0, math.rad(_o6547), 0)
        _o6540.AssemblyLinearVelocity = Vector3.new(_o6550, _o6550, _o6550)
        _o6540.AssemblyAngularVelocity = Vector3.new(0, _o6550, 0)
        Services.RunService.RenderStepped:Wait()
        if _o6540.Parent then
          _o6540.AssemblyLinearVelocity = Vector3.zero
          _o6540.AssemblyAngularVelocity = Vector3.zero
        end
        Services.RunService.Heartbeat:Wait()
      end
      NonomyLibrary:ReturnFeatures()["Enable_Boat_Fling"]:UpdateState(false, true)
    end)
  end}, "WriteHere")
  Sections[_o6498]:Toggle({Name = "Enable Mouse Fling", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o6552)
    if not _o6552 then
      Utility:KillMaidInstance("MouseFling")
      Utility:KillMaidInstance("MouseFlingRestore")
      return
    end
    Utility:KillMaidInstance("MouseFlingRestore")
    local _o6553, _o6554 = NonomyLibrary:ReturnFeatures(), FischLibrary:GetMyBoat()
    local _o6555 = _o6554 and _o6554:FindFirstChild("Base")
    for _o6556, _o6557 in ipairs(_o6555 and FischLibrary.BoatSuspendFlags or {}) do
      if _o6557 ~= "Enable_Mouse_Fling" and _o6553[_o6557].State then
        _o6553[_o6557]:UpdateState(false, true)
      end
    end
    if not _o6555 then
      Utility:Notify(false, "Spawn a boat first.")
      _o6553["Enable_Mouse_Fling"]:UpdateState(false, true)
      return
    end
    local _o6558, _o6559 = {}, Services.Workspace.FallenPartsDestroyHeight
    Maid.MouseFlingRestore = function()
      Services.Workspace.FallenPartsDestroyHeight = _o6559
      if _o6558.Resume then
        _o6558.Resume()
        _o6558.Resume = nil
        if _o6555.Parent then
          _o6555.AssemblyLinearVelocity = Vector3.zero
          _o6555.AssemblyAngularVelocity = Vector3.zero
          _o6555.CFrame = _o6558.Home
        end
      end
    end
    Maid.MouseFling = task.spawn(function()
      local _o6560, _o6561 = 0, false
      while NonomyLibrary:ReturnFeatures()["Enable_Mouse_Fling"].State do
        if not _o6555.Parent then
          break
        end
        local _o6562 = Services.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and not Services.UserInputService:GetFocusedTextBox()
        local _o6563 = _o6562 and FischLibrary:GetMouseWorldPosition({_o6554, Utility:GetCharacterTimeout()})
        if _o6563 and not _o6558.Resume then
          _o6558.Home = _o6555.CFrame
          _o6558.Resume = FischLibrary:SuspendBoat(_o6554)
          Services.Workspace.FallenPartsDestroyHeight = 0 / 0
        end
        if _o6563 and _o6558.Resume then
          local _o6564 = NonomyLibrary:ReturnFeatures()
          local _o6565, _o6566, _o6567 = _o6564["Boat_Fling_Power"]:GetValue(), FischLibrary:GetNearestPlayerRoot(_o6563, 12), _o6563 + Vector3.new(0, 3, 0)
          if _o6566 then
            _o6567 = _o6566.Position + _o6566.AssemblyLinearVelocity * Vector3.new(1, 0, 1) * _o6564["Fling_Prediction"]:GetValue()
          end
          _o6560 = _o6560 + 100
          _o6561 = not _o6561
          _o6555.CFrame = CFrame.new(_o6567 + Vector3.new(0, _o6561 and 1.5 or -1.5, 0)) * CFrame.Angles(0, math.rad(_o6560), 0)
          _o6555.AssemblyLinearVelocity = Vector3.new(_o6565, _o6565, _o6565)
          _o6555.AssemblyAngularVelocity = Vector3.new(0, _o6565, 0)
          Services.RunService.RenderStepped:Wait()
          if _o6555.Parent then
            _o6555.AssemblyLinearVelocity = Vector3.zero
            _o6555.AssemblyAngularVelocity = Vector3.zero
          end
        elseif not _o6563 and _o6558.Resume then
          _o6558.Resume()
          _o6558.Resume = nil
          Services.Workspace.FallenPartsDestroyHeight = _o6559
          _o6555.AssemblyLinearVelocity = Vector3.zero
          _o6555.AssemblyAngularVelocity = Vector3.zero
          _o6555.CFrame = _o6558.Home
        end
        Services.RunService.Heartbeat:Wait()
      end
      NonomyLibrary:ReturnFeatures()["Enable_Mouse_Fling"]:UpdateState(false, true)
    end)
  end}, "WriteHere")
  Sections[_o6498]:Slider({Name = "Boat Fling Power", PremiumFeature = true, DisplayMethod = "Round", Minimum = 1000, Maximum = 100000, Default = 50000, Callback = function(_o6568)
  end}, "WriteHere")
  Sections[_o6498]:Slider({Name = "Boat Fling Duration", PremiumFeature = true, DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 15, Default = 5, Callback = function(_o6569)
  end}, "WriteHere")
  Sections[_o6498]:Slider({Name = "Fling Stop Speed", PremiumFeature = true, DisplayMethod = "Round", Minimum = 50, Maximum = 2000, Default = 300, Callback = function(_o6570)
  end}, "WriteHere")
  Sections[_o6498]:Slider({Name = "Fling Prediction", PremiumFeature = true, DisplayMethod = "Tenths", Minimum = 0, Maximum = 1, Default = 0.20000000000000001, Callback = function(_o6571)
  end}, "WriteHere")
  Sections[_o6498]:PlayerDropdown({Name = "Fling Target", PremiumFeature = true, Search = true, Multi = false, Required = false, IncludeSelf = false, Callback = function(_o6572)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Boat Movement.lua"] = function(...)
  local _o6573 = "Boat Movement"
  Sections[_o6573]:Toggle({Name = "Enable Boat Fly", KeybindEnabled = true, Default = false, Callback = function(_o6574)
    if not _o6574 then
      Utility:KillMaidInstance("BoatFly")
      Utility:KillMaidInstance("BoatFlyMover")
      Utility:KillMaidInstance("BoatFlyRestore")
      return
    end
    Utility:KillMaidInstance("BoatFlyRestore")
    local _o6575 = FischLibrary:GetMyBoat()
    local _o6576 = _o6575 and _o6575:FindFirstChild("Base")
    local _o6577 = _o6576 and FischLibrary:IsSeatedInBoat(_o6575)
    for _o6578, _o6579 in ipairs(_o6577 and FischLibrary.BoatSuspendFlags or {}) do
      if _o6579 ~= "Enable_Boat_Fly" and NonomyLibrary:ReturnFeatures()[_o6579].State then
        NonomyLibrary:ReturnFeatures()[_o6579]:UpdateState(false, true)
      end
    end
    local _o6580 = _o6577 and FischLibrary:SuspendBoat(_o6575)
    if not _o6580 then
      Utility:Notify(false, "Sit in your boat first.")
      NonomyLibrary:ReturnFeatures()["Enable_Boat_Fly"]:UpdateState(false, true)
      return
    end
    local _o6581 = Services.Workspace.CurrentCamera
    local _o6582 = _o6581.CameraSubject
    _o6581.CameraSubject = Utility:GetHumanoid()
    Maid.BoatFlyRestore = function()
      _o6580()
      if _o6582 and _o6582.Parent then
        _o6581.CameraSubject = _o6582
      end
    end
    local _o6583, _o6584, _o6585, _o6586 = Instance.new("Attachment"), Instance.new("LinearVelocity"), Instance.new("AlignOrientation"), CFrame.new(Vector3.zero, _o6576.CFrame.LookVector * Vector3.new(1, 0, 1))
    _o6583.Name = "NonomyBoatFly"
    _o6583.Parent = _o6576
    _o6584.Attachment0 = _o6583
    _o6584.RelativeTo = Enum.ActuatorRelativeTo.World
    _o6584.MaxForce = _o6576.AssemblyMass * Services.Workspace.Gravity * 20
    _o6584.VectorVelocity = Vector3.zero
    _o6584.Parent = _o6583
    _o6585.Mode = Enum.OrientationAlignmentMode.OneAttachment
    _o6585.Attachment0 = _o6583
    _o6585.RigidityEnabled = true
    _o6585.MaxTorque = math.huge
    _o6585.CFrame = _o6586
    _o6585.Parent = _o6583
    Maid.BoatFlyMover = _o6583
    Maid.BoatFly = Services.RunService.RenderStepped:Connect(function()
      if not _o6583.Parent or not FischLibrary:IsSeatedInBoat(_o6575) then
        NonomyLibrary:ReturnFeatures()["Enable_Boat_Fly"]:UpdateState(false, true)
        return
      end
      local _o6587, _o6588 = Services.UserInputService, Services.Workspace.CurrentCamera.CFrame
      local _o6589, _o6590 = _o6588.LookVector * Vector3.new(1, 0, 1), Vector3.zero
      if not _o6587:GetFocusedTextBox() then
        local _o6591, _o6592, _o6593 = (_o6587:IsKeyDown(Enum.KeyCode.W) and 1 or 0) - (_o6587:IsKeyDown(Enum.KeyCode.S) and 1 or 0), (_o6587:IsKeyDown(Enum.KeyCode.D) and 1 or 0) - (_o6587:IsKeyDown(Enum.KeyCode.A) and 1 or 0), ((_o6587:IsKeyDown(Enum.KeyCode.E) or _o6587:IsKeyDown(Enum.KeyCode.Space)) and 1 or 0) - ((_o6587:IsKeyDown(Enum.KeyCode.Q) or _o6587:IsKeyDown(Enum.KeyCode.LeftControl)) and 1 or 0)
        _o6590 = _o6588.LookVector * _o6591 + _o6588.RightVector * _o6592 + Vector3.yAxis * _o6593
      end
      if _o6589.Magnitude > 0.01 then
        _o6586 = CFrame.new(Vector3.zero, _o6589)
      end
      _o6585.CFrame = _o6586
      _o6584.VectorVelocity = _o6590.Magnitude > 0 and _o6590.Unit * NonomyLibrary:ReturnFeatures()["Boat_Fly_Speed"]:GetValue() or Vector3.zero
    end)
  end}, "WriteHere")
  Sections[_o6573]:Slider({Name = "Boat Fly Speed", DisplayMethod = "Round", Minimum = 10, Maximum = 500, Default = 100, Callback = function(_o6594)
  end}, "WriteHere")
  Sections[_o6573]:Divider()
  Sections[_o6573]:Toggle({Name = "Enable Boat Speed", KeybindEnabled = true, Default = false, Callback = function(_o6595)
    if not _o6595 then
      Utility:KillMaidInstance("BoatSpeed")
      Utility:KillMaidInstance("BoatSpeedRestore")
      return
    end
    Utility:KillMaidInstance("BoatSpeedRestore")
    local _o6596 = FischLibrary:GetBoatPhysics()
    if not _o6596 then
      Utility:Notify(false, "Could not find the boat physics controller.")
      NonomyLibrary:ReturnFeatures()["Enable_Boat_Speed"]:UpdateState(false, true)
      return
    end
    local _o6597 = {}
    Maid.BoatSpeedRestore = function()
      for _o6598, _o6599 in pairs(_o6597) do
        _o6598.MaxSpeed = _o6599.MaxSpeed
        _o6598.Accel = _o6599.Accel
      end
    end
    Maid.BoatSpeed = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Boat_Speed"].State do
        local _o6600 = _o6596.currentBoatData
        if typeof(_o6600) == "table" and typeof(_o6600.MaxSpeed) == "number" and math.isfinite(_o6600.MaxSpeed) then
          if not _o6597[_o6600] then
            _o6597[_o6600] = {MaxSpeed = _o6600.MaxSpeed, Accel = _o6600.Accel}
          end
          local _o6601, _o6602 = _o6597[_o6600], NonomyLibrary:ReturnFeatures()["Boat_Speed"]:GetValue()
          _o6600.MaxSpeed = _o6602
          _o6600.Accel = _o6601.Accel * math.max(_o6602 / math.max(_o6601.MaxSpeed, 1), 1)
        end
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o6573]:Slider({Name = "Boat Speed", DisplayMethod = "Round", Minimum = 10, Maximum = 1000, Default = 150, Callback = function(_o6603)
  end}, "WriteHere")
  Sections[_o6573]:Divider()
  Sections[_o6573]:Toggle({Name = "Enable Boat Turn Speed", KeybindEnabled = true, Default = false, Callback = function(_o6604)
    if not _o6604 then
      Utility:KillMaidInstance("BoatTurnSpeed")
      Utility:KillMaidInstance("BoatTurnSpeedRestore")
      return
    end
    Utility:KillMaidInstance("BoatTurnSpeedRestore")
    local _o6605 = FischLibrary:GetBoatPhysics()
    if not _o6605 then
      Utility:Notify(false, "Could not find the boat physics controller.")
      NonomyLibrary:ReturnFeatures()["Enable_Boat_Turn_Speed"]:UpdateState(false, true)
      return
    end
    local _o6606 = {}
    Maid.BoatTurnSpeedRestore = function()
      for _o6607, _o6608 in pairs(_o6606) do
        _o6607.TurningSpeed = _o6608
      end
    end
    Maid.BoatTurnSpeed = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Boat_Turn_Speed"].State do
        local _o6609 = _o6605.currentBoatData
        if typeof(_o6609) == "table" and typeof(_o6609.TurningSpeed) == "number" then
          if not _o6606[_o6609] then
            _o6606[_o6609] = _o6609.TurningSpeed
          end
          _o6609.TurningSpeed = _o6606[_o6609] * NonomyLibrary:ReturnFeatures()["Turn_Speed_Multiplier"]:GetValue()
        end
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o6573]:Slider({Name = "Turn Speed Multiplier", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 2, Callback = function(_o6610)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Boat Orbit.lua"] = function(...)
  local _o6611 = "Boat Orbit"
  Sections[_o6611]:Toggle({Name = "Enable Boat Orbit", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o6612)
    if not _o6612 then
      Utility:KillMaidInstance("BoatOrbit")
      Utility:KillMaidInstance("BoatOrbitRestore")
      return
    end
    Utility:KillMaidInstance("BoatOrbitRestore")
    local _o6613 = FischLibrary:GetMyBoat()
    local _o6614 = _o6613 and _o6613:FindFirstChild("Base")
    if not _o6614 or FischLibrary:IsSeatedInBoat(_o6613) then
      Utility:Notify(false, _o6614 and "Get out of your boat first." or "Spawn a boat first.")
      NonomyLibrary:ReturnFeatures()["Enable_Boat_Orbit"]:UpdateState(false, true)
      return
    end
    for _o6615, _o6616 in ipairs(FischLibrary.BoatSuspendFlags) do
      if _o6616 ~= "Enable_Boat_Orbit" and NonomyLibrary:ReturnFeatures()[_o6616].State then
        NonomyLibrary:ReturnFeatures()[_o6616]:UpdateState(false, true)
      end
    end
    local _o6617 = FischLibrary:SuspendBoat(_o6613)
    if not _o6617 then
      NonomyLibrary:ReturnFeatures()["Enable_Boat_Orbit"]:UpdateState(false, true)
      return
    end
    local _o6618 = _o6614.CFrame
    Maid.BoatOrbitRestore = function()
      _o6617()
      if _o6614.Parent then
        _o6614.AssemblyLinearVelocity = Vector3.zero
        _o6614.AssemblyAngularVelocity = Vector3.zero
        if NonomyLibrary:ReturnFeatures()["Return_Boat_After_Orbit"].State then
          _o6614.CFrame = _o6618
        end
      end
    end
    local _o6619 = 0
    Maid.BoatOrbit = Services.RunService.Heartbeat:Connect(function(_o6620)
      local _o6621, _o6622 = NonomyLibrary:ReturnFeatures(), nil
      if not _o6614.Parent then
        _o6621["Enable_Boat_Orbit"]:UpdateState(false, true)
        return
      end
      if _o6621["Orbit_Center"]:IsSelected("Player") then
        local _o6623 = _o6621["Orbit_Player"]:GetSelectedPlayers()[1]
        local _o6624 = _o6623 and Utility:GetPlayerRoot(_o6623)
        if _o6624 then
          _o6622 = _o6624.Position
        elseif _o6623 and _o6623.Character then
          _o6622 = _o6623.Character:GetPivot().Position
        end
      else
        local _o6625 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        _o6622 = _o6625 and _o6625.Position
      end
      if not _o6622 then
        return
      end
      _o6619 = _o6619 + _o6620 * _o6621["Orbit_Speed"]:GetValue()
      local _o6626, _o6627, _o6628 = _o6621["Orbit_Animation"]:GetSelected(), _o6621["Orbit_Radius"]:GetValue(), _o6621["Orbit_Height"]:GetValue()
      local _o6629, _o6630 = FischLibrary:GetOrbitOffset(_o6626, _o6619, _o6627, _o6628), FischLibrary:GetOrbitOffset(_o6626, _o6619 + 0.050000000000000003, _o6627, _o6628)
      local _o6631, _o6632 = _o6622 + _o6629, nil
      if _o6621["Face_Orbit_Direction"].State and (_o6630 - _o6629).Magnitude > 0.001 then
        _o6632 = CFrame.lookAt(_o6631, _o6622 + _o6630)
      else
        _o6632 = CFrame.lookAt(_o6631, Vector3.new(_o6622.X, _o6631.Y, _o6622.Z))
      end
      _o6614.CFrame = _o6632 * FischLibrary:GetOrbitTilt(_o6626, _o6619)
      _o6614.AssemblyLinearVelocity = Vector3.zero
      _o6614.AssemblyAngularVelocity = Vector3.zero
    end)
  end}, "WriteHere")
  Sections[_o6611]:CheckBox({Name = "Face Orbit Direction", PremiumFeature = true, Default = true, Callback = function(_o6633)
  end}, "WriteHere")
  Sections[_o6611]:CheckBox({Name = "Return Boat After Orbit", PremiumFeature = true, Default = true, Callback = function(_o6634)
  end}, "WriteHere")
  Sections[_o6611]:Slider({Name = "Orbit Radius", PremiumFeature = true, DisplayMethod = "Round", Minimum = 5, Maximum = 150, Default = 25, Callback = function(_o6635)
  end}, "WriteHere")
  Sections[_o6611]:Slider({Name = "Orbit Speed", PremiumFeature = true, DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 15, Default = 2, Callback = function(_o6636)
  end}, "WriteHere")
  Sections[_o6611]:Slider({Name = "Orbit Height", PremiumFeature = true, DisplayMethod = "Round", Minimum = -20, Maximum = 100, Default = 5, Callback = function(_o6637)
  end}, "WriteHere")
  Sections[_o6611]:Dropdown({Name = "Orbit Animation", PremiumFeature = true, Search = false, Multi = false, Required = true, Options = FischLibrary.OrbitAnimations, Default = 1, Callback = function(_o6638)
  end}, "WriteHere")
  Sections[_o6611]:Dropdown({Name = "Orbit Center", PremiumFeature = true, Search = false, Multi = false, Required = true, Options = {"Myself", "Player"}, Default = 1, Callback = function(_o6639)
  end}, "WriteHere")
  Sections[_o6611]:PlayerDropdown({Name = "Orbit Player", PremiumFeature = true, Search = true, Multi = false, Required = false, IncludeSelf = false, Callback = function(_o6640)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Catch Logs.lua"] = function(...)
  local _o6641 = "Catch Logs"
  Sections[_o6641]:Toggle({Name = "Enable Catch Logs", KeybindEnabled = true, Default = false, Callback = function(_o6642)
    if not _o6642 then
      Utility:KillMaidInstance("CatchLogs")
      return
    end
    local _o6643 = FischLibrary:GetEvent("anno_catch")
    if not _o6643 then
      Utility:Notify(false, "Could not find the catch event.")
      NonomyLibrary:ReturnFeatures()["Enable_Catch_Logs"]:UpdateState(false, true)
      return
    end
    Maid.CatchLogs = _o6643.OnClientEvent:Connect(function(_o6644)
      if typeof(_o6644) ~= "table" or not _o6644.Name or _o6644.NotCaught then
        return
      end
      local _o6645, _o6646, _o6647 = NonomyLibrary:ReturnFeatures(), FischLibrary:GetFishRarity(_o6644.Name) or "Unknown", _o6644.Shiny or _o6644.Sparkling or _o6644.Mutation
      if not _o6645["Log_Rarities"]:GetOptions()[_o6646] and not (_o6647 and _o6645["Always_Log_Special"].State) then
        return
      end
      if _o6645["Notify_In_Game"].State then
        Utility:Notify(false, "Caught " .. (_o6644.Mutation and tostring(_o6644.Mutation) .. " " or "") .. _o6644.Name .. " (" .. _o6646 .. ")")
      end
      local _o6648, _o6649 = _o6645["Webhook_Link"]:GetInput(), _o6645["Webhook_Ping_Mode"]:GetSelected()
      if not _o6645["Webhook_Catch_Logs"].State or not Webhook:ValidateInput(_o6648) then
        return
      end
      task.spawn(Webhook.SendEventMessage, Webhook, _o6648, "FishCatch", {Name = _o6644.Name, Rarity = _o6646, Weight = _o6644.Weight or _o6644.SubValues and _o6644.SubValues.Weight or "N/A", Mutation = _o6644.Mutation and tostring(_o6644.Mutation) or nil, Shiny = _o6644.Shiny or _o6644.Sparkling, Location = Utility:GetPlayer():GetAttribute("LastIsland") or "Unknown"}, {Mode = _o6649 == "Specific User ID" and "UserId" or _o6649, UserId = _o6645["Webhook_Ping_User_ID"]:GetInput()})
    end)
  end}, "WriteHere")
  Sections[_o6641]:CheckBox({Name = "Notify In Game", Default = true, Callback = function(_o6650)
  end}, "WriteHere")
  Sections[_o6641]:CheckBox({Name = "Always Log Special", Default = true, Callback = function(_o6651)
  end}, "WriteHere")
  Sections[_o6641]:Dropdown({Name = "Log Rarities", Search = true, Multi = true, Required = false, Options = FischLibrary:GetRarityNames(), Default = {"Legendary", "Mythical", "Exotic", "Secret"}, Callback = function(_o6652)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Character Enhancements.lua"] = function(...)
  local _o6653 = "Character Enhancements"
  Sections[_o6653]:Toggle({Name = "Enable No Drown", KeybindEnabled = true, Default = false, Callback = function(_o6654)
    if not _o6654 then
      Utility:KillMaidInstance("NoDrown")
      Utility:KillMaidInstance("NoDrownRestore")
      return
    end
    Maid.NoDrownRestore = function()
      local _o6655 = Utility:GetHumanoid()
      if _o6655 then
        _o6655:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
      end
    end
    Maid.NoDrown = Services.RunService.Stepped:Connect(function()
      local _o6656 = Utility:GetCharacterTimeout() and Utility:GetHumanoid()
      if not _o6656 or Maid.NoHeatCooling then
        return
      end
      if _o6656:GetStateEnabled(Enum.HumanoidStateType.Swimming) then
        _o6656:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
      end
      if _o6656:GetState() == Enum.HumanoidStateType.Swimming then
        _o6656:ChangeState(Enum.HumanoidStateType.Running)
      end
    end)
  end}, "WriteHere")
  Sections[_o6653]:Divider()
  Sections[_o6653]:Toggle({Name = "Enable No Heat", KeybindEnabled = true, Default = false, Callback = function(_o6657)
    if not _o6657 then
      Utility:KillMaidInstance("NoHeat")
      Utility:KillMaidInstance("NoHeatRevert")
      Utility:KillMaidInstance("NoHeatCooling")
      return
    end
    local _o6658, _o6659 = false
    Maid.NoHeatRevert = function()
      Services.RunService:UnbindFromRenderStep("NonomyNoHeat")
    end
    Services.RunService:BindToRenderStep("NonomyNoHeat", Enum.RenderPriority.First.Value, function()
      local _o6660 = Utility:GetHumanoid()
      if _o6658 and _o6660 and _o6660:GetState() == Enum.HumanoidStateType.Swimming then
        _o6660:ChangeState(_o6659)
      end
      _o6658 = false
    end)
    Maid.NoHeat = Services.RunService.Heartbeat:Connect(function()
      local _o6661, _o6662, _o6663, _o6664 = Utility:GetCharacterTimeout() and Utility:GetHumanoid(), FischLibrary:GetEnvironmentValue("Heat")
      local _o6665 = FischLibrary:GetEnvironmentValue("Oxygen")
      if not _o6661 or not _o6662 or not _o6665 then
        return
      end
      if Maid.NoHeatCooling then
        if _o6662 <= _o6663 + 0.20000000000000001 or _o6665 < 30 then
          Utility:KillMaidInstance("NoHeatCooling")
          return
        end
      elseif _o6662 > NonomyLibrary:ReturnFeatures()["Heat_Limit"]:GetValue() and _o6665 >= 30 then
        Maid.NoHeatCooling = true
      else
        return
      end
      local _o6666 = _o6661:GetState()
      if _o6661.MoveDirection.Magnitude > 0 and _o6662 < _o6664 - 1 then
        return
      end
      if _o6661.Sit or _o6666 == Enum.HumanoidStateType.Swimming or _o6666 == Enum.HumanoidStateType.Climbing or _o6666 == Enum.HumanoidStateType.Dead then
        return
      end
      _o6659 = (_o6666 == Enum.HumanoidStateType.Jumping or _o6666 == Enum.HumanoidStateType.Freefall) and Enum.HumanoidStateType.Freefall or Enum.HumanoidStateType.Running
      _o6658 = true
      _o6661:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
      _o6661:ChangeState(Enum.HumanoidStateType.Swimming)
    end)
  end}, "WriteHere")
  Sections[_o6653]:Slider({Name = "Heat Limit", DisplayMethod = "Tenths", Minimum = 37.5, Maximum = 43.5, Default = 38, Callback = function(_o6667)
  end}, "WriteHere")
  Sections[_o6653]:Divider()
  Sections[_o6653]:Toggle({Name = "Enable No Cold", KeybindEnabled = true, Default = false, Callback = function(_o6668)
    if not _o6668 then
      Utility:KillMaidInstance("NoCold")
      Utility:KillMaidInstance("NoColdVisit")
      if Maid.BusyTrip == "No Cold" then
        Utility:KillMaidInstance("BusyTrip")
      end
      return
    end
    Maid.NoCold = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_No_Cold"].State do
        local _o6669, _o6670, _o6671 = FischLibrary:GetEnvironmentValue("Cold")
        local _o6672, _o6673 = Utility:GetHumanoidRootPart(), Utility:GetHumanoid()
        if _o6669 and _o6672 and _o6673 and not _o6673.Sit and not Maid.BusyTrip and _o6669 < NonomyLibrary:ReturnFeatures()["Cold_Limit"]:GetValue() and (_o6669 <= _o6670 + 1 or not FischLibrary:IsFishing()) then
          local _o6674 = FischLibrary:GetNearestWarmSpot(_o6672.Position)
          if _o6674 then
            Maid.BusyTrip = "No Cold"
            local _o6675 = Services.Workspace.CurrentCamera
            local _o6676, _o6677, _o6678, _o6679 = _o6672.CFrame, _o6672.AssemblyLinearVelocity, _o6675.CameraType, os.clock()
            Maid.NoColdVisit = function()
              _o6675.CameraType = _o6678
              if _o6672.Parent then
                _o6672.CFrame = _o6676
                _o6672.AssemblyLinearVelocity = _o6677
              end
            end
            _o6675.CameraType = Enum.CameraType.Scriptable
            repeat
              _o6672.CFrame = _o6674
              task.wait(0.25)
            until (FischLibrary:GetEnvironmentValue("Cold") or _o6671) >= _o6671 - 0.050000000000000003 or os.clock() - _o6679 > 3
            Utility:KillMaidInstance("NoColdVisit")
            Utility:KillMaidInstance("BusyTrip")
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o6653]:Slider({Name = "Cold Limit", DisplayMethod = "Tenths", Minimum = 32.5, Maximum = 36.5, Default = 36, Callback = function(_o6680)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Event Alerts.lua"] = function(...)
  local _o6681 = "Event Alerts"
  Sections[_o6681]:Toggle({Name = "Enable Event Alerts", KeybindEnabled = true, Default = false, Callback = function(_o6682)
    Utility:KillMaidInstance("EventAlertsChat")
    for _o6683 in pairs(FischLibrary.WorldAlerts) do
      Utility:KillMaidInstance("EventAlerts" .. _o6683)
    end
    if not _o6682 then
      return
    end
    local _o6684 = FischLibrary:GetEvent("chat")
    if _o6684 then
      Maid.EventAlertsChat = _o6684.OnClientEvent:Connect(function(_o6685)
        if typeof(_o6685) ~= "table" or _o6685.MessageType ~= "Event" or typeof(_o6685.Text) ~= "string" then
          return
        end
        local _o6686, _o6687, _o6688 = NonomyLibrary:ReturnFeatures(), typeof(_o6685.Prefix) == "string" and _o6685.Prefix or "", string.gsub(_o6685.Text, "<[^>]+>", "")
        local _o6689 = _o6686["Alert_Events"]:GetOptions()
        for _o6690, _o6691 in ipairs(FischLibrary:GetMatchingEvents(_o6687, _o6688)) do
          local _o6692 = _o6687 ~= "" and _o6687 or _o6691 ~= "Other Events" and _o6691 or "Event"
          if _o6689[_o6691] then
            local _o6693, _o6694 = _o6686["Webhook_Link"]:GetInput(), _o6686["Webhook_Ping_Mode"]:GetSelected()
            Utility:Notify(_o6692, _o6688, _o6686["Alert_Duration"]:GetValue())
            if _o6686["Webhook_Event_Alerts"].State and Webhook:ValidateInput(_o6693) then
              task.spawn(Webhook.SendEventMessage, Webhook, _o6693, "Alert", {Source = "Fisch", Type = "Info", Title = _o6692, Message = _o6688}, {Mode = _o6694 == "Specific User ID" and "UserId" or _o6694, UserId = _o6686["Webhook_Ping_User_ID"]:GetInput()})
            end
            return
          end
        end
      end)
    end
    for _o6695, _o6696 in pairs(FischLibrary.WorldAlerts) do
      local _o6697 = FischLibrary:GetWorldValue(_o6696)
      if _o6697 then
        Maid["EventAlerts" .. _o6695] = _o6697.Changed:Connect(function(_o6698)
          local _o6699 = NonomyLibrary:ReturnFeatures()
          if not _o6699["Alert_World_Changes"]:GetOptions()[_o6695] then
            return
          end
          if _o6699["Ignore_Ended_Events"].State and (_o6698 == "None" or _o6698 == "" or _o6698 == 0 or _o6695 == "Server Luck" and _o6698 == 1) then
            return
          end
          Utility:Notify(false, _o6695 .. ": " .. tostring(_o6698), _o6699["Alert_Duration"]:GetValue())
        end)
      end
    end
  end}, "WriteHere")
  Sections[_o6681]:CheckBox({Name = "Ignore Ended Events", Default = true, Callback = function(_o6700)
  end}, "WriteHere")
  Sections[_o6681]:Slider({Name = "Alert Duration", DisplayMethod = "Round", Minimum = 1, Maximum = 30, Default = 8, Callback = function(_o6701)
  end}, "WriteHere")
  Sections[_o6681]:Dropdown({Name = "Alert Events", Search = true, Multi = true, Required = false, Options = FischLibrary.EventNames, Default = FischLibrary.EventNames, Callback = function(_o6702)
  end}, "WriteHere")
  Sections[_o6681]:Dropdown({Name = "Alert World Changes", Search = false, Multi = true, Required = false, Options = {"World Event", "Admin Event", "Weather", "Day Cycle", "Server Luck"}, Default = {"Admin Event", "Server Luck"}, Callback = function(_o6703)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Game Teleports.lua"] = function(...)
  local _o6704 = "Game Teleports"
  Sections[_o6704]:Toggle({Name = "Enable Loop Teleport", KeybindEnabled = true, Default = false, Callback = function(_o6705)
    if not _o6705 then
      Utility:KillMaidInstance("LoopTeleport")
      return
    end
    if not Maid.LastGameTeleport then
      Utility:Notify(false, "Teleport somewhere first, loop teleport repeats your last destination.")
    end
    Maid.LoopTeleport = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Loop_Teleport"].State do
        local _o6706 = Maid.LastGameTeleport
        local _o6707 = _o6706 and FischLibrary:ResolveDestination(_o6706.Category, _o6706.Name)
        if _o6707 and not Maid.BusyTrip then
          FischLibrary:TeleportTo(_o6707.CFrame, "Instant", 0)
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Loop_Teleport_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o6704]:Slider({Name = "Loop Teleport Interval", DisplayMethod = "Tenths", Minimum = 0, Maximum = 10, Default = 0.5, Callback = function(_o6708)
  end}, "WriteHere")
  Sections[_o6704]:Slider({Name = "Tween Speed", DisplayMethod = "Round", Minimum = 16, Maximum = 500, Default = 150, Callback = function(_o6709)
  end}, "WriteHere")
  Sections[_o6704]:Dropdown({Name = "Game Teleport Method", Search = false, Multi = false, Required = true, Options = {"Instant", "Tween"}, Default = 1, Callback = function(_o6710)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Identity Masking.lua"] = function(...)
  local _o6711 = "Identity Masking"
  Sections[_o6711]:Toggle({Name = "Enable Hide Identity", KeybindEnabled = true, Default = false, Callback = function(_o6712)
    if not _o6712 then
      Utility:KillMaidInstance("HideIdentity")
      Utility:KillMaidInstance("HideIdentityRestore")
      return
    end
    local _o6713, _o6714, _o6715, _o6716, _o6717, _o6718 = NonomyLibrary:ReturnFeatures(), {}, {}, {}, {}, {}
    local function _o6719(_o6720)
      local _o6721 = _o6716[_o6720] == _o6720.Text and _o6715[_o6720] or _o6720.Text
      local _o6722 = FischLibrary:MaskIdentityText(_o6720, _o6721, _o6713["Hide_Level"]:GetSelected(), _o6717)
      _o6715[_o6720] = _o6722 ~= _o6721 and _o6721 or nil
      _o6716[_o6720] = _o6722 ~= _o6721 and _o6722 or nil
      if _o6720.Text ~= _o6722 then
        _o6720.Text = _o6722
      end
    end
    local function _o6723(_o6724)
      if _o6714[_o6724] or not (_o6724:IsA("TextLabel") or _o6724:IsA("TextButton")) then
        return
      end
      _o6714[_o6724] = _o6724:GetPropertyChangedSignal("Text"):Connect(function()
        _o6719(_o6724)
      end)
      _o6719(_o6724)
    end
    Maid.HideIdentityRestore = function()
      for _o6725, _o6726 in ipairs(_o6718) do
        _o6726:Disconnect()
      end
      for _o6727, _o6728 in pairs(_o6714) do
        _o6728:Disconnect()
        if _o6716[_o6727] and _o6727.Text == _o6716[_o6727] then
          _o6727.Text = _o6715[_o6727]
        end
      end
    end
    for _o6729, _o6730 in ipairs(FischLibrary:GetIdentityNames(_o6713["Hide_Level"]:GetSelected())) do
      _o6717[_o6730] = true
    end
    for _o6731, _o6732 in ipairs(FischLibrary:GetIdentityRoots()) do
      table.insert(_o6718, _o6732.DescendantAdded:Connect(_o6723))
    end
    table.insert(_o6718, Services.Workspace.DescendantAdded:Connect(_o6723))
    for _o6733, _o6734 in ipairs(FischLibrary:GetIdentityLabels()) do
      _o6723(_o6734)
    end
    Maid.HideIdentity = task.spawn(function()
      local _o6735
      while _o6713["Enable_Hide_Identity"].State do
        local _o6736, _o6737 = _o6713["Hide_Level"]:GetSelected(), 0
        if _o6736 == "Low" then
          table.clear(_o6717)
        end
        for _o6738, _o6739 in ipairs(FischLibrary:GetIdentityNames(_o6736)) do
          _o6717[_o6739] = true
        end
        for _o6740 in pairs(_o6717) do
          _o6737 = _o6737 + 1
        end
        if _o6735 ~= _o6736 .. _o6737 then
          _o6735 = _o6736 .. _o6737
          for _o6741 in pairs(_o6714) do
            _o6719(_o6741)
          end
        end
        for _o6742, _o6743 in pairs(_o6714) do
          if not _o6742.Parent then
            _o6743:Disconnect()
            _o6714[_o6742] = nil
            _o6715[_o6742] = nil
            _o6716[_o6742] = nil
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o6711]:Dropdown({Name = "Hide Level", Search = false, Multi = false, Required = true, Options = {"Low", "High", "Extreme"}, Default = 1, Callback = function(_o6744)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Inventory Management.lua"] = function(...)
  local _o6745 = "Inventory Management"
  Sections[_o6745]:Toggle({Name = "Enable Auto Sell", KeybindEnabled = true, Default = false, Callback = function(_o6746)
    if not _o6746 then
      Utility:KillMaidInstance("AutoSell")
      if Maid.BusyTrip == "Auto Sell" then
        if Maid.BusyTripHome then
          FischLibrary:TeleportTo(Maid.BusyTripHome, "Instant", 0)
        end
        Utility:KillMaidInstance("BusyTrip")
      end
      return
    end
    Maid.AutoSell = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Sell"].State do
        repeat
          task.wait(0.20000000000000001)
        until not Maid.BusyTrip and not FischLibrary:IsHooked()
        Maid.BusyTrip = "Auto Sell"
        Maid.BusyTripHome = (Maid.AutoCast or Maid.LoopTeleport or Maid.FreezeCharacterRender or FischLibrary:IsFishing()) and Utility:GetHumanoidRootPart() and Utility:GetHumanoidRootPart().CFrame or nil
        FischLibrary:ReelIn()
        local _o6747 = NonomyLibrary:ReturnFeatures()
        FischLibrary:TalkAndChoose("Marc Merchant", "inventory", 5, _o6747["Return_To_Spot"].State)
        Utility:KillMaidInstance("BusyTrip")
        task.wait(_o6747["Sell_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o6745]:Button({Name = "Sell Inventory", KeybindEnabled = true, Callback = function()
    repeat
      task.wait(0.20000000000000001)
    until not Maid.BusyTrip and not FischLibrary:IsHooked()
    Maid.BusyTrip = "Sell Inventory"
    FischLibrary:ReelIn()
    local _o6748, _o6749 = FischLibrary:TalkAndChoose("Marc Merchant", "inventory", 5, NonomyLibrary:ReturnFeatures()["Return_To_Spot"].State)
    Utility:KillMaidInstance("BusyTrip")
    if not _o6748 and _o6749 then
      Utility:Notify(false, _o6749)
    end
  end}, "WriteHere")
  Sections[_o6745]:CheckBox({Name = "Return To Spot", Default = true, Callback = function(_o6750)
  end}, "WriteHere")
  Sections[_o6745]:Slider({Name = "Sell Interval", DisplayMethod = "Round", Minimum = 5, Maximum = 600, Default = 60, Callback = function(_o6751)
  end}, "WriteHere")
  Sections[_o6745]:Divider()
  Sections[_o6745]:Toggle({Name = "Enable Auto Appraise", KeybindEnabled = true, Default = false, Callback = function(_o6752)
    if not _o6752 then
      Utility:KillMaidInstance("AutoAppraise")
      if Maid.BusyTrip == "Auto Appraise" then
        if Maid.BusyTripHome then
          FischLibrary:TeleportTo(Maid.BusyTripHome, "Instant", 0)
        end
        Utility:KillMaidInstance("BusyTrip")
      end
      return
    end
    Maid.AutoAppraise = task.spawn(function()
      repeat
        task.wait(0.20000000000000001)
      until not Maid.BusyTrip and not FischLibrary:IsHooked()
      Maid.BusyTrip = "Auto Appraise"
      Maid.BusyTripHome = (Maid.AutoCast or Maid.LoopTeleport or Maid.FreezeCharacterRender or FischLibrary:IsFishing()) and Utility:GetHumanoidRootPart() and Utility:GetHumanoidRootPart().CFrame or nil
      FischLibrary:ReelIn()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Appraise"].State do
        local _o6753, _o6754 = NonomyLibrary:ReturnFeatures(), FischLibrary:GetHeldTool()
        if not _o6754 or FischLibrary:IsRod(_o6754) then
          Utility:KillMaidInstance("BusyTrip")
          Utility:Notify(false, "Hold the fish you want to appraise.")
          _o6753["Enable_Auto_Appraise"]:UpdateState(false, true)
          return
        end
        for _o6755, _o6756 in ipairs(FischLibrary:GetItemTraits(_o6754)) do
          if _o6753["Target_Mutations"]:GetOptions()[_o6756] then
            Utility:KillMaidInstance("BusyTrip")
            Utility:Notify(false, _o6754.Name .. " got " .. _o6756 .. ".")
            _o6753["Enable_Auto_Appraise"]:UpdateState(false, true)
            return
          end
        end
        local _o6757, _o6758 = FischLibrary:TalkAndChoose("Appraiser", {"appraise this fish", "yes!"}, 5, NonomyLibrary:ReturnFeatures()["Return_To_Spot"].State)
        if not _o6757 then
          Utility:KillMaidInstance("BusyTrip")
          Utility:Notify(false, _o6758 or "The Appraiser refused, check your money.")
          _o6753["Enable_Auto_Appraise"]:UpdateState(false, true)
          return
        end
        task.wait(_o6753["Appraise_Delay"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o6745]:Button({Name = "Appraise Held Item", KeybindEnabled = true, Callback = function()
    repeat
      task.wait(0.20000000000000001)
    until not Maid.BusyTrip and not FischLibrary:IsHooked()
    Maid.BusyTrip = "Appraise Held Item"
    FischLibrary:ReelIn()
    local _o6759, _o6760 = FischLibrary:TalkAndChoose("Appraiser", {"appraise this fish", "yes!"}, 5, NonomyLibrary:ReturnFeatures()["Return_To_Spot"].State)
    Utility:KillMaidInstance("BusyTrip")
    if not _o6759 then
      Utility:Notify(false, _o6760 or "The Appraiser refused, check your money.")
    end
  end}, "WriteHere")
  Sections[_o6745]:Slider({Name = "Appraise Delay", DisplayMethod = "Tenths", Minimum = 1.5, Maximum = 10, Default = 2, Callback = function(_o6761)
  end}, "WriteHere")
  Sections[_o6745]:Dropdown({Name = "Target Mutations", Search = true, Multi = true, Required = false, Options = FischLibrary:GetMutationNames(), Default = {}, Callback = function(_o6762)
  end}, "WriteHere")
  Sections[_o6745]:Divider()
  Sections[_o6745]:Toggle({Name = "Enable Auto Open Crates", KeybindEnabled = true, Default = false, Callback = function(_o6763)
    if not _o6763 then
      Utility:KillMaidInstance("AutoOpenCrates")
      Utility:KillMaidInstance("AutoOpenCratesHook")
      if Maid.BusyTrip == "Auto Open Crates" then
        if Utility:GetHumanoid() then
          Utility:GetHumanoid():UnequipTools()
        end
        if Maid.BusyTripHome then
          FischLibrary:TeleportTo(Maid.BusyTripHome, "Instant", 0)
        end
        Utility:KillMaidInstance("BusyTrip")
      end
      return
    end
    local _o6764 = FischLibrary:GetEvent("PromptAmount")
    if not _o6764 then
      Utility:Notify(false, "Could not find the crate prompt.")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Crates"]:UpdateState(false, true)
      return
    end
    Utility:KillMaidInstance("AutoOpenCratesHook")
    local _o6765, _o6766 = pcall(getcallbackvalue, _o6764, "OnClientInvoke")
    Maid.AutoOpenCratesHook = function()
      _o6764.OnClientInvoke = _o6765 and _o6766 or nil
    end
    _o6764.OnClientInvoke = function(_o6767, _o6768)
      local _o6769 = FischLibrary:GetOwnedCrates()[_o6767]
      if not _o6769 then
        return _o6768 or 1, false
      end
      return math.clamp(_o6769.Count, 1, 1000), _o6769.Entries > 1
    end
    Maid.AutoOpenCrates = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Crates"].State do
        local _o6770, _o6771 = next(FischLibrary:GetOwnedCrates())
        local _o6772 = Utility:GetCharacterTimeout()
        if _o6770 and _o6772 then
          repeat
            task.wait(0.20000000000000001)
          until not Maid.BusyTrip and not FischLibrary:IsHooked()
          Maid.BusyTrip = "Auto Open Crates"
          Maid.BusyTripHome = (Maid.AutoCast or Maid.LoopTeleport or Maid.FreezeCharacterRender or FischLibrary:IsFishing()) and Utility:GetHumanoidRootPart() and Utility:GetHumanoidRootPart().CFrame or nil
          FischLibrary:ReelIn()
          local _o6773 = _o6772:FindFirstChild(_o6770)
          if not _o6773 then
            Utility:GetHumanoid():UnequipTools()
            FischLibrary:EquipInventoryItem(_o6771.Key)
            _o6773 = _o6772:WaitForChild(_o6770, 3)
          end
          if _o6773 then
            _o6773:Activate()
            local _o6774 = os.clock()
            repeat
              task.wait(0.20000000000000001)
            until (FischLibrary:GetOwnedCrates()[_o6770] or {Count = 0}).Count < _o6771.Count or os.clock() - _o6774 > 5
          end
          Utility:GetHumanoid():UnequipTools()
          Utility:KillMaidInstance("BusyTrip")
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Crate_Open_Delay"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o6745]:Slider({Name = "Crate Open Delay", DisplayMethod = "Tenths", Minimum = 0.59999999999999998, Maximum = 5, Default = 1, Callback = function(_o6775)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Island Teleports.lua"] = function(...)
  local _o6776 = "Island Teleports"
  Sections[_o6776]:Button({Name = "Teleport To Island", KeybindEnabled = true, Callback = function()
    local _o6777 = NonomyLibrary:ReturnFeatures()
    local _o6778 = _o6777["Island_Destination"]:GetSelected()
    local _o6779 = FischLibrary:ResolveDestination("Islands", _o6778)
    if not _o6779 then
      return
    end
    Maid.LastGameTeleport = {Category = "Islands", Name = _o6778}
    task.spawn(function()
      FischLibrary:TeleportTo(_o6779.CFrame, _o6777["Game_Teleport_Method"]:GetSelected(), _o6777["Tween_Speed"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o6776]:Dropdown({Name = "Island Destination", Search = true, Multi = false, Required = true, Options = FischLibrary:GetLocationNames("Islands"), Default = 1, Callback = function(_o6780)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Item Teleports.lua"] = function(...)
  local _o6781 = "Item Teleports"
  Sections[_o6781]:Button({Name = "Teleport To Item", KeybindEnabled = true, Callback = function()
    local _o6782 = NonomyLibrary:ReturnFeatures()
    local _o6783 = _o6782["Item_Destination"]:GetSelected()
    local _o6784 = FischLibrary:ResolveDestination("Items", _o6783)
    if not _o6784 then
      return
    end
    Maid.LastGameTeleport = {Category = "Items", Name = _o6783}
    task.spawn(function()
      FischLibrary:TeleportTo(_o6784.CFrame, _o6782["Game_Teleport_Method"]:GetSelected(), _o6782["Tween_Speed"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o6781]:Dropdown({Name = "Item Destination", Search = true, Multi = false, Required = true, Options = FischLibrary:GetLocationNames("Items"), Default = 1, Callback = function(_o6785)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Mock Mode.lua"] = function(...)
  local _o6786 = "Mock Mode"
  Sections[_o6786]:Toggle({Name = "Enable Override Reel", KeybindEnabled = true, Default = false, Callback = function(_o6787)
    if not _o6787 then
      Utility:KillMaidInstance("OverrideReelRestore")
      return
    end
    Utility:KillMaidInstance("OverrideReelRestore")
    local _o6788 = FischLibrary:GetReelController()
    if not _o6788 or typeof(_o6788.StartReel) ~= "function" then
      Utility:Notify(false, "Could not find the reel controller.")
      NonomyLibrary:ReturnFeatures()["Enable_Override_Reel"]:UpdateState(false, true)
      return
    end
    local _o6789, _o6790 = FischLibrary:GetOverridePassives(NonomyLibrary:ReturnFeatures()["Reel_Rod"]:GetSelected())
    if #_o6790 > 0 then
      Utility:Notify(false, "Not overriding: " .. table.concat(_o6790, ", "))
    end
    local _o6791, _o6792 = rawget(_o6788, "StartReel"), _o6788.StartReel
    Maid.OverrideReelRestore = function()
      _o6788.StartReel = _o6791
    end
    _o6788.StartReel = function(_o6793, ...)
      if typeof(_o6793) == "table" and not _o6793.mock then
        pcall(function()
          local _o6794 = NonomyLibrary:ReturnFeatures()
          local _o6795 = _o6794["Reel_Rod"]:GetSelected()
          local _o6796 = FischLibrary:GetOverridePassives(_o6795)
          FischLibrary:OverrideReelParams(_o6793, _o6796, FischLibrary:ResolveReelStyle(_o6795, _o6794["Reel_Style"]:GetSelected()))
        end)
      end
      return _o6792(_o6793, ...)
    end
  end}, "WriteHere")
  Sections[_o6786]:Button({Name = "Run Mock", KeybindEnabled = true, Callback = function()
    if Maid.MockRun and coroutine.status(Maid.MockRun) ~= "dead" then
      Utility:Notify(false, "A mock is already running.")
      return
    end
    Maid.MockRun = task.spawn(function()
      local _o6797 = NonomyLibrary:ReturnFeatures()
      if FischLibrary:GetActiveReel() or FischLibrary:IsFishing() then
        Utility:Notify(false, "Stop fishing before running a mock.")
        return
      end
      local _o6798, _o6799 = FischLibrary:BuildMockReel(_o6797["Reel_Rod"]:GetSelected(), _o6797["Mock_Fish"]:GetSelected(), _o6797["Reel_Style"]:GetSelected())
      if not _o6798 then
        Utility:Notify(false, _o6799)
        return
      end
      if #_o6799 > 0 then
        Utility:Notify(false, "Skipped server passives: " .. table.concat(_o6799, ", "))
      end
      if _o6797["Mock_Shake"].State then
        local _o6800 = FischLibrary:StartMockShake(_o6798.seed)
        if not _o6800 then
          Utility:Notify(false, "Could not build the mock shake.")
          return
        end
        Maid.MockShakeCleanup = function()
          FischLibrary:StopMockShake(_o6800)
        end
        Maid.MockShakeClick = _o6800.Button.Activated:Connect(function()
          FischLibrary:ClickMockShake(_o6800)
        end)
        Maid.MockShakeHandle = _o6800
        local _o6801 = os.clock()
        repeat
          FischLibrary:TickMockShake(_o6800, task.wait())
        until _o6800.Done or FischLibrary:GetActiveReel() or os.clock() - _o6801 > 60
        Utility:KillMaidInstance("MockShakeHandle")
        Utility:KillMaidInstance("MockShakeClick")
        Utility:KillMaidInstance("MockShakeCleanup")
        if not _o6800.Done then
          return
        end
      end
      local _o6802 = FischLibrary:StartMockReel(_o6798)
      if not _o6802 then
        Utility:Notify(false, "Could not start the mock reel.")
        return
      end
      Maid.MockReelCleanup = function()
        FischLibrary:DestroyMockReel(_o6802)
      end
      Maid.MockReelHandle = {Reel = _o6802}
      local _o6803 = os.clock()
      repeat
        task.wait(0.10000000000000001)
      until FischLibrary:IsReelOver(_o6802) or FischLibrary:GetActiveReel() or os.clock() - _o6803 > 180
      task.wait(1.25)
      Utility:KillMaidInstance("MockReelHandle")
      Utility:KillMaidInstance("MockReelCleanup")
    end)
  end}, "WriteHere")
  Sections[_o6786]:CheckBox({Name = "Mock Shake", Default = true, Callback = function(_o6804)
  end}, "WriteHere")
  Sections[_o6786]:Dropdown({Name = "Reel Rod", Search = true, Multi = false, Required = true, Options = FischLibrary:GetMockRodNames(), Default = table.find(FischLibrary:GetMockRodNames(), FischLibrary:GetEquippedRod()) or 1, Callback = function(_o6805)
  end}, "WriteHere")
  Sections[_o6786]:Dropdown({Name = "Reel Style", Search = true, Multi = false, Required = true, Options = FischLibrary:GetReelStyles(), Default = 1, Callback = function(_o6806)
  end}, "WriteHere")
  Sections[_o6786]:Dropdown({Name = "Mock Fish", Search = true, Multi = false, Required = true, Options = FischLibrary:GetMockFishNames(), Default = 1, Callback = function(_o6807)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/NPC Teleports.lua"] = function(...)
  local _o6808 = "NPC Teleports"
  Sections[_o6808]:Button({Name = "Teleport To NPC", KeybindEnabled = true, Callback = function()
    local _o6809 = NonomyLibrary:ReturnFeatures()
    local _o6810 = _o6809["NPC_Destination"]:GetSelected()
    local _o6811 = FischLibrary:ResolveDestination("NPCs", _o6810)
    if not _o6811 then
      return
    end
    Maid.LastGameTeleport = {Category = "NPCs", Name = _o6810}
    task.spawn(function()
      FischLibrary:TeleportTo(_o6811.CFrame, _o6809["Game_Teleport_Method"]:GetSelected(), _o6809["Tween_Speed"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o6808]:Dropdown({Name = "NPC Destination", Search = true, Multi = false, Required = true, Options = FischLibrary:GetLocationNames("NPCs"), Default = 1, Callback = function(_o6812)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Perception Options.lua"] = function(...)
  local _o6813 = "Perception Options"
  Sections[_o6813]:Toggle({Name = "Enable Fish Radar", KeybindEnabled = true, Default = false, Callback = function(_o6814)
    if not _o6814 then
      Utility:KillMaidInstance("FishRadar")
      Utility:KillMaidInstance("FishRadarRestore")
      return
    end
    local _o6815 = {}
    Maid.FishRadarRestore = function()
      for _o6816 in pairs(_o6815) do
        _o6816.Enabled = false
      end
    end
    Maid.FishRadar = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Fish_Radar"].State do
        for _o6817, _o6818 in ipairs(Services.CollectionService:GetTagged("radarTag")) do
          if (_o6818:IsA("BillboardGui") or _o6818:IsA("SurfaceGui")) and not _o6818.Enabled then
            _o6815[_o6818] = true
            _o6818.Enabled = true
          end
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o6813]:Divider()
  Sections[_o6813]:Toggle({Name = "Enable NPC ESP", KeybindEnabled = true, Default = false, Callback = function(_o6819)
    if not _o6819 then
      if Maid.NPCESP ~= nil then
        Maid.NPCESP.Disable()
      end
      Maid.NPCESP = nil
      return
    end
    local _o6820 = FischLibrary:GetLocations()["NPCs"]
    Maid.NPCESP = PerceptionLibrary.AddEntityFolder(function()
      return _o6820
    end, "NPCs", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["NPC_ESP_Color"].Color}, {GetPosition = function(_o6821)
        local _o6822 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o6822 and (_o6822.Position - _o6821.Position).Magnitude > NonomyLibrary:ReturnFeatures()["NPC_ESP_Distance"]:GetValue() then
          return nil
        end
        return _o6821.Position
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["NPC_ESP_Color"].Color
        end})
  end}, "WriteHere")
  Sections[_o6813]:Slider({Name = "NPC ESP Distance", DisplayMethod = "Round", Minimum = 100, Maximum = 25000, Default = 5000, Callback = function(_o6823)
  end}, "WriteHere")
  Sections[_o6813]:ColorPicker({Name = "NPC ESP Color", Default = Color3.fromRGB(80, 200, 255), Callback = function(_o6824)
  end}, "WriteHere")
  Sections[_o6813]:Divider()
  Sections[_o6813]:Toggle({Name = "Enable Island ESP", KeybindEnabled = true, Default = false, Callback = function(_o6825)
    if not _o6825 then
      if Maid.IslandsESP ~= nil then
        Maid.IslandsESP.Disable()
      end
      Maid.IslandsESP = nil
      return
    end
    local _o6826 = FischLibrary:GetLocations()["Islands"]
    Maid.IslandsESP = PerceptionLibrary.AddEntityFolder(function()
      return _o6826
    end, "Islands", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Island_ESP_Color"].Color}, {GetPosition = function(_o6827)
        local _o6828 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o6828 and (_o6828.Position - _o6827.Position).Magnitude > NonomyLibrary:ReturnFeatures()["Island_ESP_Distance"]:GetValue() then
          return nil
        end
        return _o6827.Position
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Island_ESP_Color"].Color
        end})
  end}, "WriteHere")
  Sections[_o6813]:Slider({Name = "Island ESP Distance", DisplayMethod = "Round", Minimum = 100, Maximum = 25000, Default = 15000, Callback = function(_o6829)
  end}, "WriteHere")
  Sections[_o6813]:ColorPicker({Name = "Island ESP Color", Default = Color3.fromRGB(255, 200, 80), Callback = function(_o6830)
  end}, "WriteHere")
  Sections[_o6813]:Divider()
  Sections[_o6813]:Toggle({Name = "Enable Rod ESP", KeybindEnabled = true, Default = false, Callback = function(_o6831)
    if not _o6831 then
      if Maid.RodESP ~= nil then
        Maid.RodESP.Disable()
      end
      Maid.RodESP = nil
      return
    end
    local _o6832 = FischLibrary:GetLocations()["Rods"]
    Maid.RodESP = PerceptionLibrary.AddEntityFolder(function()
      return _o6832
    end, "Rods", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Rod_ESP_Color"].Color}, {GetPosition = function(_o6833)
        local _o6834 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o6834 and (_o6834.Position - _o6833.Position).Magnitude > NonomyLibrary:ReturnFeatures()["Rod_ESP_Distance"]:GetValue() then
          return nil
        end
        return _o6833.Position
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Rod_ESP_Color"].Color
        end})
  end}, "WriteHere")
  Sections[_o6813]:Slider({Name = "Rod ESP Distance", DisplayMethod = "Round", Minimum = 100, Maximum = 25000, Default = 5000, Callback = function(_o6835)
  end}, "WriteHere")
  Sections[_o6813]:ColorPicker({Name = "Rod ESP Color", Default = Color3.fromRGB(255, 120, 120), Callback = function(_o6836)
  end}, "WriteHere")
  Sections[_o6813]:Divider()
  Sections[_o6813]:Toggle({Name = "Enable Item ESP", KeybindEnabled = true, Default = false, Callback = function(_o6837)
    if not _o6837 then
      if Maid.ItemESP ~= nil then
        Maid.ItemESP.Disable()
      end
      Maid.ItemESP = nil
      return
    end
    local _o6838 = FischLibrary:GetLocations()["Items"]
    Maid.ItemESP = PerceptionLibrary.AddEntityFolder(function()
      return _o6838
    end, "Items", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Item_ESP_Color"].Color}, {GetPosition = function(_o6839)
        local _o6840 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o6840 and (_o6840.Position - _o6839.Position).Magnitude > NonomyLibrary:ReturnFeatures()["Item_ESP_Distance"]:GetValue() then
          return nil
        end
        return _o6839.Position
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Item_ESP_Color"].Color
        end})
  end}, "WriteHere")
  Sections[_o6813]:Slider({Name = "Item ESP Distance", DisplayMethod = "Round", Minimum = 100, Maximum = 25000, Default = 5000, Callback = function(_o6841)
  end}, "WriteHere")
  Sections[_o6813]:ColorPicker({Name = "Item ESP Color", Default = Color3.fromRGB(120, 255, 150), Callback = function(_o6842)
  end}, "WriteHere")
  Sections[_o6813]:Divider()
  Sections[_o6813]:Toggle({Name = "Enable Totem ESP", KeybindEnabled = true, Default = false, Callback = function(_o6843)
    if not _o6843 then
      if Maid.TotemESP ~= nil then
        Maid.TotemESP.Disable()
      end
      Maid.TotemESP = nil
      return
    end
    local _o6844 = FischLibrary:GetLocations()["Totems"]
    Maid.TotemESP = PerceptionLibrary.AddEntityFolder(function()
      return _o6844
    end, "Totems", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Totem_ESP_Color"].Color}, {GetPosition = function(_o6845)
        local _o6846 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o6846 and (_o6846.Position - _o6845.Position).Magnitude > NonomyLibrary:ReturnFeatures()["Totem_ESP_Distance"]:GetValue() then
          return nil
        end
        return _o6845.Position
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Totem_ESP_Color"].Color
        end})
  end}, "WriteHere")
  Sections[_o6813]:Slider({Name = "Totem ESP Distance", DisplayMethod = "Round", Minimum = 100, Maximum = 25000, Default = 8000, Callback = function(_o6847)
  end}, "WriteHere")
  Sections[_o6813]:ColorPicker({Name = "Totem ESP Color", Default = Color3.fromRGB(190, 120, 255), Callback = function(_o6848)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Quests.lua"] = function(...)
  Sections["Minor Quests"]:Dropdown({Name = "Quest Area", Multi = false, Required = true, Options = FischQuests:GetQuestAreas("Minor Quests"), Default = 1, Callback = function(_o6849)
    local _o6850 = NonomyLibrary:ReturnFeatures()
    for _o6851, _o6852 in ipairs(FischQuests.QuestOrder) do
      local _o6853, _o6854, _o6855 = FischQuests.QuestAreas[_o6852], string.gsub(_o6852, " ", "_"), FischQuests.QuestGuides[_o6852].Budget
      for _o6856, _o6857 in ipairs(_o6853 and {"Complete_" .. _o6854, _o6854 .. "_Progress", _o6854 .. "_Divider", _o6855 and string.gsub(_o6855, " ", "_")} or {}) do
        if _o6850[_o6857] then
          _o6850[_o6857]:SetVisibility(_o6853 == _o6849)
        end
      end
    end
  end}, "WriteHere")
  Sections["Minor Quests"]:Divider()
  for _o6858, _o6859 in ipairs(FischQuests.QuestOrder) do
    local _o6860, _o6861 = FischQuests.QuestGuides[_o6859].Section, FischQuests.QuestOrder[_o6858 - 1]
    if _o6861 and FischQuests.QuestGuides[_o6861].Section == _o6860 and FischQuests.QuestAreas[_o6861] == FischQuests.QuestAreas[_o6859] then
      Sections[_o6860]:Divider(string.gsub(_o6859, " ", "_") .. "_Divider")
    end
    Sections[_o6860]:Button({Name = "Complete " .. _o6859, Callback = function()
      local _o6862 = NonomyLibrary:ReturnFeatures()
      local _o6863 = _o6862[string.gsub(_o6859, " ", "_") .. "_Progress"]
      if Maid.QuestRunner and coroutine.status(Maid.QuestRunner) ~= "dead" then
        local _o6864 = Maid.QuestRunnerName
        Utility:KillMaidInstance("QuestRunner")
        Utility:KillMaidInstance("QuestMessages")
        Utility:KillMaidInstance("QuestFishing")
        Utility:KillMaidInstance("QuestHold")
        Utility:KillMaidInstance("QuestNoDrown")
        if Maid.BusyTrip == "Quests" then
          if Maid.BusyTripHome then
            FischLibrary:TeleportTo(Maid.BusyTripHome, "Instant", 0)
          end
          Utility:KillMaidInstance("BusyTrip")
        end
        if _o6864 == _o6859 then
          Utility:Notify(false, "Stopped " .. _o6859 .. ".")
          return
        end
      end
      local _o6865, _o6866 = FischQuests:CheckRequirements(_o6859)
      if not _o6865 then
        Utility:Notify(false, _o6866)
        return
      end
      Maid.QuestRunnerName = _o6859
      Maid.QuestRunner = task.spawn(function()
        local _o6867, _o6868, _o6869 = nil, 0, {}
        while true do
          local _o6870, _o6871, _o6872 = FischQuests:GetGuideIndex(_o6859, _o6869), FischQuests:ResolveStep(_o6859, _o6869)
          _o6863:UpdateName(_o6871 and _o6871.Name or "Completed")
          _o6863:SetProgress(_o6870 - 1)
          if not _o6871 then
            Utility:Notify(false, _o6859 .. " is completed.")
            break
          end
          if _o6871 == _o6867 and not _o6871.Zones then
            Utility:Notify(false, _o6859 .. " stopped at " .. _o6871.Name .. ".")
            break
          end
          _o6867 = _o6871
          if _o6871.Type == "Buy" and FischQuests.QuestGuides[_o6872].Budget then
            local _o6873, _o6874 = FischQuests.QuestGuides[_o6872].Budget, FischLibrary:GetLibraryModule("items")
            local _o6875 = _o6874 and _o6874.Items and _o6874.Items[_o6871.Item]
            if _o6868 + (_o6875 and _o6875.Price or 0) * (_o6871.Amount or 1) > _o6862[string.gsub(_o6873, " ", "_")]:GetValue() then
              Utility:Notify(false, _o6859 .. " reached its " .. _o6873 .. ".")
              break
            end
          end
          if Maid.BusyTrip ~= "Quests" then
            repeat
              task.wait(0.20000000000000001)
            until not Maid.BusyTrip and not FischLibrary:IsHooked()
            Maid.BusyTrip = "Quests"
            Maid.BusyTripHome = (Maid.AutoCast or Maid.LoopTeleport or Maid.FreezeCharacterRender or FischLibrary:IsFishing()) and Utility:GetHumanoidRootPart() and Utility:GetHumanoidRootPart().CFrame or nil
            FischLibrary:ReelIn()
          end
          local _o6876, _o6877 = _o6871.Location, _o6871.Face
          if _o6871.Underwater and not _o6862["Enable_No_Drown"].State then
            _o6862["Enable_No_Drown"]:UpdateState(true, true)
            Maid.QuestNoDrown = function()
              _o6862["Enable_No_Drown"]:UpdateState(false, true)
            end
          elseif not _o6871.Underwater then
            Utility:KillMaidInstance("QuestNoDrown")
          end
          if _o6871.Abundance then
            _o6876, _o6877 = FischQuests:FindShoreStand(FischQuests:FindAbundance(_o6871.Abundance))
            if not _o6876 then
              Utility:Notify(false, _o6871.Name .. ": could not find the " .. _o6871.Abundance .. " abundance.")
              break
            end
          end
          if _o6876 then
            FischQuests:TravelTo(_o6876)
          end
          if _o6871.Zones then
            local _o6878 = FischQuests:FindZonePart(_o6871.Zones)
            for _o6879, _o6880 in ipairs(not _o6878 and _o6871.Summon or {}) do
              if FischQuests:OwnsItem(_o6880) then
                task.wait(1.5)
                FischQuests:ThrowItem(_o6880, _o6877 or FischLibrary:GetNearestZonePoint(Utility:GetHumanoidRootPart().Position, 40))
                local _o6881 = os.clock()
                repeat
                  task.wait(0.5)
                  _o6878 = FischQuests:FindZonePart(_o6871.Zones)
                until _o6878 or os.clock() - _o6881 > 10
                break
              end
            end
            if not _o6878 then
              Utility:Notify(false, _o6871.Name .. ": waiting for the event to spawn.")
              repeat
                task.wait(5)
                _o6878 = FischQuests:FindZonePart(_o6871.Zones)
              until _o6878
            end
            if _o6871.Boat then
              local _o6882 = FischLibrary:GetMyBoat()
              if not _o6882 then
                local _o6883, _o6884 = FischLibrary:GetOwnedBoats(), _o6862["Boat_Choice"]:GetSelected()
                _o6884 = table.find(_o6883, _o6884) and _o6884 or _o6883[1]
                if not _o6884 then
                  Utility:Notify(false, _o6871.Name .. " needs a boat.")
                  break
                end
                if FischLibrary:TalkAndChoose("Moosewood Shipwright", "ships", 5, false) then
                  FischLibrary:SpawnBoat(_o6884)
                end
                FischLibrary:CloseShipwright()
                local _o6885 = os.clock()
                repeat
                  task.wait(0.10000000000000001)
                  _o6882 = FischLibrary:GetMyBoat()
                until _o6882 or os.clock() - _o6885 > 5
                if not _o6882 then
                  Utility:Notify(false, _o6871.Name .. ": could not spawn " .. _o6884 .. ".")
                  break
                end
                task.wait(0.5)
                Utility:GetHumanoid().Sit = false
                task.wait(0.29999999999999999)
              end
              FischLibrary:MoveBoatTo(_o6882, _o6878.Position + (_o6871.BoatOffset or Vector3.zero))
              task.wait(1)
              FischQuests:StandOnBoat(_o6882, _o6871.BoatOffset and _o6878.Position)
              task.wait(1)
              _o6877 = _o6877 or _o6878.Position
            else
              _o6876, _o6877 = FischQuests:FindShoreStand(_o6878)
              FischQuests:TravelTo(_o6876 or _o6878.Position + Vector3.new(0, _o6878.Size.Y / 2 + 3, 0))
            end
          end
          if _o6871.Type == "Talk" then
            if _o6871.Hold and not FischQuests:HoldItem(_o6871.Hold) then
              Utility:Notify(false, _o6871.Name .. " needs a " .. _o6871.Hold .. ".")
              break
            end
            FischQuests:CloseDialog()
            if not _o6871.Hold then
              Utility:GetHumanoid():UnequipTools()
              task.wait(0.5)
            end
            local _o6886 = FischQuests:OpenDialog(FischQuests:ResolveNPC(_o6871), 8)
            if _o6886 then
              for _o6887, _o6888 in ipairs(_o6871.Choices or {}) do
                if not FischQuests:ChooseDialogOption(_o6888, 10) then
                  break
                end
              end
              task.wait(2)
            end
            FischQuests:CloseDialog()
            if _o6871.Once and _o6886 then
              _o6869[_o6871] = true
            end
          elseif _o6871.Type == "Buy" then
            task.wait(0.5)
            if FischQuests:ApproachPrompt(FischQuests:WaitForWorldObject("interactables." .. _o6871.Item)) then
              local _o6889 = FischLibrary:GetStat("coins").Value
              FischLibrary:PurchaseItem(_o6871.Item, _o6871.Amount or 1)
              task.wait(2)
              _o6868 = _o6868 + (_o6889 - FischLibrary:GetStat("coins").Value)
            end
          elseif _o6871.Type == "Keystone" then
            local _o6890, _o6891 = os.clock(), FischQuests:FindKeystone(_o6871.Keystone)
            while not _o6891 and os.clock() - _o6890 < 6 do
              task.wait(0.29999999999999999)
              _o6891 = FischQuests:FindKeystone(_o6871.Keystone)
            end
            local _o6892 = _o6891 and _o6891:FindFirstChildWhichIsA("ProximityPrompt", true)
            if _o6892 then
              local _o6893, _o6894 = Utility:GetHumanoidRootPart(), CFrame.lookAt(_o6892.Parent.Position + Vector3.new(4, 1, 0), _o6892.Parent.Position)
              Maid.QuestHold = Services.RunService.Heartbeat:Connect(function()
                _o6893.AssemblyLinearVelocity = Vector3.zero
                _o6893.CFrame = _o6894
              end)
              task.wait(0.80000000000000004)
              FischLibrary:PressPrompt(_o6892)
              task.wait(2)
              Utility:KillMaidInstance("QuestHold")
            end
          elseif _o6871.Type == "Pedestals" then
            local _o6895, _o6896 = os.clock(), FischQuests:FindWorldObject(_o6871.Folder)
            while not (_o6896 and #_o6896:GetChildren() > 0) and os.clock() - _o6895 < 8 do
              task.wait(0.29999999999999999)
              _o6896 = FischQuests:FindWorldObject(_o6871.Folder)
            end
            for _o6897, _o6898 in ipairs(_o6896 and _o6896:GetChildren() or {}) do
              local _o6899 = FischQuests:GetPedestalKeystone(_o6898)
              local _o6900, _o6901 = _o6899 and FischLibrary:FindBackpackTool(_o6899), _o6898:FindFirstChildWhichIsA("ProximityPrompt", true)
              if _o6900 and _o6901 then
                local _o6902, _o6903 = Utility:GetHumanoidRootPart(), CFrame.lookAt(_o6901.Parent.Position + Vector3.new(4, 1, 0), _o6901.Parent.Position)
                Maid.QuestHold = Services.RunService.Heartbeat:Connect(function()
                  _o6902.AssemblyLinearVelocity = Vector3.zero
                  _o6902.CFrame = _o6903
                end)
                Utility:GetHumanoid():EquipTool(_o6900)
                task.wait(1.2)
                FischLibrary:PressPrompt(_o6901)
                task.wait(2)
                Utility:GetHumanoid():UnequipTools()
                Utility:KillMaidInstance("QuestHold")
              end
            end
          elseif _o6871.Type == "Travel" then
            task.wait(1)
          elseif _o6871.Type == "Clicks" then
            local _o6904 = Utility:GetHumanoidRootPart()
            for _o6905, _o6906 in ipairs(FischQuests:WaitForWorldObject(_o6871.Folder):GetChildren()) do
              for _o6907, _o6908 in ipairs(_o6906:GetChildren()) do
                local _o6909 = _o6908:IsA("BasePart") and _o6908:FindFirstChildWhichIsA("ClickDetector")
                for _o6910, _o6911 in ipairs(_o6909 and {-_o6908.CFrame.LookVector, _o6908.CFrame.LookVector, Vector3.new(0, -1, 0), Vector3.new(0, 1, 0)} or {}) do
                  if _o6908.Material == Enum.Material.Neon then
                    break
                  end
                  local _o6912 = CFrame.lookAt(_o6908.Position + _o6911 * 5, _o6908.Position)
                  Maid.QuestHold = Services.RunService.Heartbeat:Connect(function()
                    _o6904.AssemblyLinearVelocity = Vector3.zero
                    _o6904.CFrame = _o6912
                  end)
                  task.wait(0.25)
                  fireclickdetector(_o6909)
                  task.wait(0.34999999999999998)
                  Utility:KillMaidInstance("QuestHold")
                end
                if _o6908.Material == Enum.Material.Neon then
                  break
                end
              end
            end
            local _o6913 = os.clock()
            repeat
              task.wait(0.5)
            until FischQuests:IsStepDone(_o6871) or os.clock() - _o6913 > 8
          elseif _o6871.Type == "Harvest" then
            local _o6914 = FischQuests:WaitForWorldObject(_o6871.Folder)
            repeat
              for _o6915, _o6916 in ipairs(_o6914 and _o6914:GetChildren() or {}) do
                local _o6917 = _o6916:FindFirstChildWhichIsA("ProximityPrompt", true)
                if _o6917 and _o6917.Enabled and not FischQuests:IsStepDone(_o6871) and FischQuests:ApproachPrompt(_o6916) then
                  FischLibrary:PressPrompt(_o6917)
                  task.wait(1)
                end
              end
              task.wait(5)
            until FischQuests:IsStepDone(_o6871)
          elseif _o6871.Type == "Cage" then
            local _o6918, _o6919 = FischQuests:GetCageId(_o6871.Item), FischLibrary:FindBackpackTool(_o6871.Item)
            if not _o6919 and _o6871.Restock then
              FischQuests:TravelTo(_o6871.Restock)
              task.wait(0.5)
              if FischQuests:ApproachPrompt(FischQuests:WaitForWorldObject("interactables." .. _o6871.Item)) then
                FischLibrary:PurchaseItem(_o6871.Item, _o6871.Amount or 1)
                task.wait(2)
              end
              FischQuests:TravelTo(_o6876)
              _o6919 = FischLibrary:FindBackpackTool(_o6871.Item)
            end
            local _o6920 = Utility:GetHumanoidRootPart()
            task.wait(1.5)
            if _o6919 then
              Utility:GetHumanoid():EquipTool(_o6919)
              task.wait(1)
              for _o6921, _o6922 in ipairs(FischQuests:GetCageSpots(_o6920.Position, _o6918, 12)) do
                if not Utility:GetCharacter():FindFirstChild(_o6871.Item) then
                  break
                end
                local _o6923, _o6924 = FischQuests:PlaceCage(_o6922, _o6918)
                if not _o6923 and _o6924 then
                  Utility:Notify(false, _o6871.Name .. ": " .. tostring(_o6924))
                  break
                end
                task.wait(0.40000000000000002)
              end
              Utility:GetHumanoid():UnequipTools()
              task.wait(2)
            end
            repeat
              task.wait(1)
            until _o6871.Background or FischQuests:CollectCages(_o6920.Position, 30) == 0 or FischQuests:IsStepDone(_o6871)
          elseif _o6871.Type == "Accessory" then
            FischQuests:WearTool(_o6871.Item)
          elseif _o6871.Type == "Prompt" then
            local _o6925 = FischQuests:WaitForWorldObject(_o6871.Target)
            local _o6926 = _o6925 and _o6925:FindFirstChildWhichIsA("ProximityPrompt", true)
            if _o6926 then
              local _o6927, _o6928 = Utility:GetHumanoidRootPart(), _o6926.Parent:IsA("BasePart") and _o6926.Parent.Position or _o6925:GetPivot().Position
              local _o6929 = CFrame.lookAt(_o6928 + Vector3.new(4, 1, 0), _o6928)
              Maid.QuestHold = Services.RunService.Heartbeat:Connect(function()
                _o6927.AssemblyLinearVelocity = Vector3.zero
                _o6927.CFrame = _o6929
              end)
              task.wait(0.80000000000000004)
              FischLibrary:PressPrompt(_o6926)
              task.wait(1.5)
              Utility:KillMaidInstance("QuestHold")
            end
          elseif _o6871.Type == "Place" then
            for _o6930, _o6931 in ipairs(_o6871.Items) do
              if FischQuests:OwnsItem(_o6931) then
                FischQuests:PlaceItem(_o6871.Model, _o6871.Prompt, _o6931)
                task.wait(1)
              end
            end
          elseif _o6871.Type == "Catch" then
            local _o6932 = {}
            if _o6871.Time and FischLibrary:GetWorldValue("cycle").Value ~= _o6871.Time then
              Utility:Notify(false, _o6871.Name .. ": waiting for " .. _o6871.Time .. ".")
              repeat
                task.wait(5)
              until FischLibrary:GetWorldValue("cycle").Value == _o6871.Time
            end
            local _o6933 = FischQuests:GetZoneDurability(_o6877 or _o6876 or Utility:GetHumanoidRootPart().Position)
            local _o6934 = _o6871.Rod or _o6933 > 0 and FischQuests:GetRodWithDurability(_o6933) or FischLibrary:GetStat("rod").Value
            if _o6933 > 0 and not _o6871.Rod and not FischQuests:GetRodWithDurability(_o6933) then
              Utility:Notify(false, _o6871.Name .. " needs a rod with " .. _o6933 .. " durability.")
              break
            end
            if not FischQuests:HoldRod(_o6934) then
              Utility:Notify(false, _o6871.Name .. " needs the " .. _o6934 .. ".")
              break
            end
            if _o6871.Bait then
              FischLibrary:EquipBait(_o6871.Bait)
            end
            local _o6935 = Utility:GetHumanoidRootPart()
            local _o6936 = FischQuests:GetGroundedCFrame(FischQuests:GetWaterFacing(_o6935.CFrame, _o6877))
            _o6935.CFrame = _o6936
            Maid.QuestFreeze = UniversalLibrary.CreateFreezeVelocity()
            Maid.QuestFreezeHold = Services.RunService.Heartbeat:Connect(function()
              if not _o6935.Parent or Maid.BusyTrip then
                return
              end
              _o6935.AssemblyLinearVelocity = Vector3.zero
              _o6935.AssemblyAngularVelocity = Vector3.zero
              _o6935.CFrame = _o6936
            end)
            Utility:KillMaidInstance("BusyTrip")
            for _o6937, _o6938 in ipairs({"Enable_Auto_Cast", "Enable_Auto_Shake", "Enable_Auto_Reel"}) do
              if not _o6862[_o6938].State then
                _o6862[_o6938]:UpdateState(true, true)
                table.insert(_o6932, _o6938)
              end
            end
            Maid.QuestFishing = function()
              for _o6939, _o6940 in ipairs(_o6932) do
                _o6862[_o6940]:UpdateState(false, true)
              end
              Utility:KillMaidInstance("QuestFreezeHold")
              Utility:KillMaidInstance("QuestFreeze")
              Utility:KillMaidInstance("QuestBobber")
            end
            if _o6871.BobberZone then
              Maid.QuestBobber = task.spawn(function()
                while true do
                  local _o6941 = FischLibrary:GetRodInHand()
                  local _o6942, _o6943 = _o6941 and _o6941:FindFirstChild("bobber"), FischQuests:FindZonePart({_o6871.BobberZone})
                  if _o6942 and _o6943 and FischLibrary:GetRodState(_o6941) == 5 and not FischQuests:IsInsideZone(_o6943, _o6942.Position) then
                    local _o6944 = FischLibrary:GetBobberLanding(_o6935.Position:Lerp(Vector3.new(_o6943.Position.X, _o6935.Position.Y, _o6943.Position.Z), 0.5))
                    if _o6944 then
                      _o6942.AssemblyLinearVelocity = Vector3.zero
                      _o6942.CFrame = CFrame.new(_o6944)
                    end
                  end
                  task.wait(0.10000000000000001)
                end
              end)
            end
            local _o6945, _o6946 = 0
            Maid.QuestMessages = FischLibrary:GetNet("RE/Notification").OnClientEvent:Connect(function(_o6947)
              _o6945 = _o6947 == _o6946 and _o6945 + 1 or 1
              _o6946 = _o6947
            end)
            repeat
              task.wait(1)
              if _o6871.Collect then
                FischQuests:CollectCages(_o6935.Position, 30)
              end
            until FischQuests:IsStepDone(_o6871) or _o6945 >= 3 or _o6871.Zones and (not FischQuests:FindZonePart(_o6871.Zones) or _o6877 and ((FischQuests:FindZonePart(_o6871.Zones).Position - _o6877) * Vector3.new(1, 0, 1)).Magnitude > 15) or FischQuests:ResolveStep(_o6859, _o6869) ~= _o6871
            Utility:KillMaidInstance("QuestMessages")
            Utility:KillMaidInstance("QuestFishing")
            if _o6945 >= 3 then
              Utility:Notify(false, _o6871.Name .. ": " .. tostring(_o6946))
              break
            end
          else
            Utility:Notify(false, _o6871.Name .. ": " .. _o6871.Note)
            break
          end
          task.wait(1.5)
        end
        Utility:KillMaidInstance("QuestHold")
        Utility:KillMaidInstance("QuestNoDrown")
        if Maid.BusyTrip == "Quests" then
          Utility:KillMaidInstance("BusyTrip")
        end
      end)
    end}, "WriteHere")
    if FischQuests.QuestGuides[_o6859].Budget then
      Sections[_o6860]:Slider({Name = FischQuests.QuestGuides[_o6859].Budget, DisplayMethod = "Round", Minimum = 1000, Maximum = 1000000, Default = 50000, Callback = function(_o6948)
      end}, "WriteHere")
    end
    Sections[_o6860]:ProgressBar({Name = FischQuests:ResolveStep(_o6859) and FischQuests:ResolveStep(_o6859).Name or "Completed", Default = FischQuests:GetGuideIndex(_o6859) - 1, Minimum = 0, Maximum = #FischQuests.QuestGuides[_o6859].Steps, DisplayMethod = "Round", Suffix = "/" .. #FischQuests.QuestGuides[_o6859].Steps, Callback = function()
    end}, string.gsub(_o6859, " ", "_") .. "_Progress")
  end
  NonomyLibrary:ReturnFeatures()["Quest_Area"].Settings.Callback(NonomyLibrary:ReturnFeatures()["Quest_Area"]:GetSelected())
  Maid.QuestProgress = task.spawn(function()
    while true do
      task.wait(5)
      local _o6949 = NonomyLibrary:ReturnFeatures()
      for _o6950, _o6951 in ipairs(FischQuests.QuestOrder) do
        local _o6952, _o6953 = _o6949[string.gsub(_o6951, " ", "_") .. "_Progress"], FischQuests:ResolveStep(_o6951)
        if _o6952 then
          _o6952:UpdateName(_o6953 and _o6953.Name or "Completed")
          _o6952:SetProgress(FischQuests:GetGuideIndex(_o6951) - 1)
        end
      end
    end
  end)
end
_o6303["Games/Fisch/Features/Rod Enchanting.lua"] = function(...)
  local _o6954 = "Rod Enchanting"
  Sections[_o6954]:Toggle({Name = "Enable Auto Enchant", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o6955)
    if not _o6955 then
      Utility:KillMaidInstance("AutoEnchant")
      Utility:KillMaidInstance("AutoEnchantConfirm")
      if Maid.BusyTrip == "Auto Enchant" then
        if Utility:GetHumanoid() then
          Utility:GetHumanoid():UnequipTools()
        end
        if Maid.BusyTripHome then
          FischLibrary:TeleportTo(Maid.BusyTripHome, "Instant", 0)
        end
        Utility:KillMaidInstance("BusyTrip")
      end
      return
    end
    Utility:KillMaidInstance("AutoEnchantConfirm")
    local _o6956 = FischLibrary:GetNet("RF/Enchant/ConfirmTarget")
    if _o6956 then
      local _o6957, _o6958 = pcall(getcallbackvalue, _o6956, "OnClientInvoke")
      Maid.AutoEnchantConfirm = function()
        _o6956.OnClientInvoke = _o6957 and _o6958 or nil
      end
      _o6956.OnClientInvoke = function()
        return true
      end
    end
    Maid.AutoEnchant = task.spawn(function()
      local _o6959, _o6960, _o6961 = {}, 0, nil
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Enchant"].State do
        local _o6962 = false
        repeat
          local _o6963 = NonomyLibrary:ReturnFeatures()
          local _o6964, _o6965, _o6966 = _o6963["Target_Enchants"]:GetOptions(), FischLibrary:GetRodEnchants(FischLibrary:GetEquippedRod())
          local _o6967, _o6968, _o6969 = _o6964[_o6965] and _o6965 or _o6964[_o6966] and _o6966, nil, nil
          for _o6970, _o6971 in ipairs(_o6963["Relic_Choice"].Settings.Options) do
            _o6969 = _o6963["Relic_Choice"]:IsSelected(_o6971) and (FischLibrary:FindBackpackTool(_o6971) or FischLibrary:GetInventoryKey(_o6971))
            if _o6969 then
              _o6968 = _o6971
              break
            end
          end
          local _o6972 = FischLibrary:GetWorldValue("cycle")
          local _o6973 = not _o6972 or _o6972.Value == "Night"
          local _o6974 = _o6967 and "Your rod rolled " .. tostring(_o6967) .. "." or _o6960 >= 3 and "The Enchant Altar refused 3 times in a row." or not _o6969 and "You have none of the selected relics, waiting for more." or not _o6973 and "The Enchant Altar only works at night, waiting."
          if _o6974 then
            if Maid.BusyTrip == "Auto Enchant" then
              local _o6975 = Utility:GetHumanoid()
              if _o6975 then
                _o6975:UnequipTools()
              end
              if _o6961 and _o6963["Return_After_Enchant"].State then
                FischLibrary:TeleportTo(_o6961, "Instant", 0)
              end
              Utility:KillMaidInstance("BusyTrip")
            end
            if not _o6959[_o6974] then
              _o6959 = {[_o6974] = true}
              Utility:Notify(false, _o6974)
            end
            if _o6967 or _o6960 >= 3 then
              _o6963["Enable_Auto_Enchant"]:UpdateState(false, true)
              return
            end
            task.wait(1)
            _o6962 = true
            break
          end
          _o6959 = {}
          if Maid.BusyTrip ~= "Auto Enchant" then
            repeat
              task.wait(0.20000000000000001)
            until not Maid.BusyTrip and not FischLibrary:IsHooked()
            Maid.BusyTrip = "Auto Enchant"
            Maid.BusyTripHome = (Maid.AutoCast or Maid.LoopTeleport or Maid.FreezeCharacterRender or FischLibrary:IsFishing()) and Utility:GetHumanoidRootPart() and Utility:GetHumanoidRootPart().CFrame or nil
            FischLibrary:ReelIn()
            _o6961 = Utility:GetHumanoidRootPart() and Utility:GetHumanoidRootPart().CFrame
          end
          local _o6976 = Utility:GetHumanoidRootPart()
          if _o6976 and (_o6976.Position - FischLibrary.EnchantAltar.Position).Magnitude > 25 then
            FischLibrary:TeleportTo(FischLibrary.EnchantAltar, "Instant", 0)
            task.wait(1)
          end
          local _o6977 = Utility:GetCharacterTimeout()
          local _o6978 = _o6977 and Utility:GetHumanoid()
          if not _o6978 then
            task.wait(1)
            _o6962 = true
            break
          end
          if not _o6977:FindFirstChild(_o6968) then
            _o6978:UnequipTools()
            if typeof(_o6969) == "Instance" then
              _o6978:EquipTool(_o6969)
            else
              FischLibrary:EquipInventoryItem(_o6969)
            end
            _o6977:WaitForChild(_o6968, 3)
            task.wait(0.29999999999999999)
          end
          local _o6979, _o6980 = FischLibrary:OfferRelic(_o6968)
          if _o6980 and _o6963["Enchant_Notifications"].State then
            Utility:Notify(false, tostring(_o6980))
          end
          _o6960 = _o6979 and 0 or _o6960 + 1
          task.wait(_o6963["Enchant_Delay"]:GetValue())
          _o6962 = true
        until true
        if not _o6962 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6954]:CheckBox({Name = "Enchant Notifications", PremiumFeature = true, Default = false, Callback = function(_o6981)
  end}, "WriteHere")
  Sections[_o6954]:CheckBox({Name = "Return After Enchant", PremiumFeature = true, Default = true, Callback = function(_o6982)
  end}, "WriteHere")
  Sections[_o6954]:Slider({Name = "Enchant Delay", PremiumFeature = true, DisplayMethod = "Tenths", Minimum = 1.5, Maximum = 10, Default = 2.5, Callback = function(_o6983)
  end}, "WriteHere")
  Sections[_o6954]:Dropdown({Name = "Relic Choice", PremiumFeature = true, Search = true, Multi = true, Required = true, Options = FischLibrary:GetRelicNames(), Default = {"Enchant Relic"}, Callback = function(_o6984)
  end}, "WriteHere")
  Sections[_o6954]:Dropdown({Name = "Target Enchants", PremiumFeature = true, Search = true, Multi = true, Required = false, Options = FischLibrary:GetEnchantNames(), Default = {}, Callback = function(_o6985)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Rod Teleports.lua"] = function(...)
  local _o6986 = "Rod Teleports"
  Sections[_o6986]:Button({Name = "Teleport To Rod", KeybindEnabled = true, Callback = function()
    local _o6987 = NonomyLibrary:ReturnFeatures()
    local _o6988 = _o6987["Rod_Destination"]:GetSelected()
    local _o6989 = FischLibrary:ResolveDestination("Rods", _o6988)
    if not _o6989 then
      return
    end
    Maid.LastGameTeleport = {Category = "Rods", Name = _o6988}
    task.spawn(function()
      FischLibrary:TeleportTo(_o6989.CFrame, _o6987["Game_Teleport_Method"]:GetSelected(), _o6987["Tween_Speed"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o6986]:Dropdown({Name = "Rod Destination", Search = true, Multi = false, Required = true, Options = FischLibrary:GetLocationNames("Rods"), Default = 1, Callback = function(_o6990)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Shop Purchases.lua"] = function(...)
  local _o6991 = "Shop Purchases"
  Sections[_o6991]:Button({Name = "Purchase Item", KeybindEnabled = true, Callback = function()
    local _o6992 = NonomyLibrary:ReturnFeatures()
    local _o6993 = _o6992["Shop_Item"]:GetSelected()
    if typeof(_o6993) ~= "string" then
      return
    end
    repeat
      task.wait(0.20000000000000001)
    until not Maid.BusyTrip and not FischLibrary:IsHooked()
    Maid.BusyTrip = "Purchase Item"
    FischLibrary:ReelIn()
    local _o6994 = Utility:GetHumanoidRootPart()
    local _o6995, _o6996 = _o6994 and _o6994.CFrame, FischLibrary:GetLocationCFrame("Items", _o6993) or FischLibrary:GetLocationCFrame("Totems", _o6993)
    if _o6996 then
      FischLibrary:TeleportTo(_o6996)
      task.wait(0.29999999999999999)
    end
    local _o6997 = FischLibrary:PurchaseItem(_o6993, _o6992["Purchase_Amount"]:GetValue())
    task.wait(0.5)
    if _o6995 and _o6992["Return_After_Purchase"].State then
      Utility:GetHumanoidRootPart().CFrame = _o6995
    end
    Utility:KillMaidInstance("BusyTrip")
    if not _o6997 then
      Utility:Notify(false, "Could not reach " .. _o6993 .. ".")
    end
  end}, "WriteHere")
  Sections[_o6991]:CheckBox({Name = "Return After Purchase", Default = true, Callback = function(_o6998)
  end}, "WriteHere")
  Sections[_o6991]:Slider({Name = "Purchase Amount", DisplayMethod = "Round", Minimum = 1, Maximum = 500, Default = 1, Callback = function(_o6999)
  end}, "WriteHere")
  Sections[_o6991]:Dropdown({Name = "Shop Item", Search = true, Multi = false, Required = true, Options = FischLibrary:GetShopNames(), Default = 1, Callback = function(_o7000)
  end}, "WriteHere")
  Sections[_o6991]:Divider()
  Sections[_o6991]:Button({Name = "Buy From Merlin", KeybindEnabled = true, Callback = function()
    local _o7001 = NonomyLibrary:ReturnFeatures()
    local _o7002 = _o7001["Merlin_Purchase"]:IsSelected("Relics") and "relic" or "luck"
    repeat
      task.wait(0.20000000000000001)
    until not Maid.BusyTrip and not FischLibrary:IsHooked()
    Maid.BusyTrip = "Buy From Merlin"
    FischLibrary:ReelIn()
    for _o7003 = 1, _o7001["Merlin_Amount"]:GetValue() do
      local _o7004, _o7005 = FischLibrary:TalkAndChoose("Merlin", _o7002, 5, _o7003 == _o7001["Merlin_Amount"]:GetValue() and _o7001["Return_After_Merlin"].State)
      if not _o7004 then
        Utility:KillMaidInstance("BusyTrip")
        Utility:Notify(false, _o7005 or "Merlin refused the purchase.")
        return
      end
      task.wait(_o7001["Merlin_Delay"]:GetValue())
    end
    Utility:KillMaidInstance("BusyTrip")
  end}, "WriteHere")
  Sections[_o6991]:CheckBox({Name = "Return After Merlin", Default = true, Callback = function(_o7006)
  end}, "WriteHere")
  Sections[_o6991]:Slider({Name = "Merlin Amount", DisplayMethod = "Round", Minimum = 1, Maximum = 50, Default = 1, Callback = function(_o7007)
  end}, "WriteHere")
  Sections[_o6991]:Slider({Name = "Merlin Delay", DisplayMethod = "Tenths", Minimum = 0.59999999999999998, Maximum = 5, Default = 1, Callback = function(_o7008)
  end}, "WriteHere")
  Sections[_o6991]:Dropdown({Name = "Merlin Purchase", Search = false, Multi = false, Required = true, Options = {"Relics", "Luck"}, Default = 1, Callback = function(_o7009)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Totem Teleports.lua"] = function(...)
  local _o7010 = "Totem Teleports"
  Sections[_o7010]:Button({Name = "Teleport To Totem", KeybindEnabled = true, Callback = function()
    local _o7011 = NonomyLibrary:ReturnFeatures()
    local _o7012 = _o7011["Totem_Destination"]:GetSelected()
    local _o7013 = FischLibrary:ResolveDestination("Totems", _o7012)
    if not _o7013 then
      return
    end
    Maid.LastGameTeleport = {Category = "Totems", Name = _o7012}
    task.spawn(function()
      FischLibrary:TeleportTo(_o7013.CFrame, _o7011["Game_Teleport_Method"]:GetSelected(), _o7011["Tween_Speed"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o7010]:Dropdown({Name = "Totem Destination", Search = true, Multi = false, Required = true, Options = FischLibrary:GetLocationNames("Totems"), Default = 1, Callback = function(_o7014)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Treasure Maps.lua"] = function(...)
  local _o7015 = "Treasure Maps"
  Sections[_o7015]:Toggle({Name = "Enable Auto Repair Maps", KeybindEnabled = true, Default = false, Callback = function(_o7016)
    if not _o7016 then
      Utility:KillMaidInstance("AutoRepairMaps")
      if Maid.BusyTrip == "Auto Repair Maps" then
        if Maid.BusyTripHome then
          FischLibrary:TeleportTo(Maid.BusyTripHome, "Instant", 0)
        end
        Utility:KillMaidInstance("BusyTrip")
      end
      return
    end
    Maid.AutoRepairMaps = task.spawn(function()
      local _o7017 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Repair_Maps"].State do
        local _o7018, _o7019, _o7020 = NonomyLibrary:ReturnFeatures(), 0
        local _o7021 = {}
        for _o7022, _o7023 in ipairs(FischLibrary:GetTreasureMaps(false)) do
          if not _o7017[_o7023.Link] then
            table.insert(_o7021, _o7023)
          end
        end
        if #_o7021 > 0 then
          repeat
            task.wait(0.20000000000000001)
          until not Maid.BusyTrip and not FischLibrary:IsHooked()
          Maid.BusyTrip = "Auto Repair Maps"
          Maid.BusyTripHome = (Maid.AutoCast or Maid.LoopTeleport or Maid.FreezeCharacterRender or FischLibrary:IsFishing()) and Utility:GetHumanoidRootPart() and Utility:GetHumanoidRootPart().CFrame or nil
          FischLibrary:ReelIn()
        end
        local _o7024 = Utility:GetHumanoidRootPart()
        local _o7025 = _o7024 and _o7024.CFrame
        if _o7025 and #_o7021 > 0 then
          for _o7026, _o7027 in ipairs(_o7021) do
            if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Repair_Maps"].State then
              break
            end
            if not _o7017[_o7027.Link] and _o7027.Tool.Parent then
              local _o7028, _o7029 = FischLibrary:RepairTreasureMap(_o7027.Tool)
              if not _o7028 then
                _o7020 = _o7029 or "Jack Marrow refused, check your money."
                break
              end
              _o7017[_o7027.Link] = true
              _o7019 = _o7019 + 1
              task.wait(_o7018["Repair_Delay"]:GetValue())
            end
          end
        end
        if _o7019 > 0 or _o7020 then
          Utility:GetHumanoid():UnequipTools()
          if _o7018["Return_After_Treasure"].State and _o7024.Parent then
            _o7024.CFrame = _o7025
          end
          Utility:Notify(false, "Repaired " .. _o7019 .. " treasure maps.")
        end
        if Maid.BusyTrip == "Auto Repair Maps" then
          Utility:KillMaidInstance("BusyTrip")
        end
        if _o7020 then
          Utility:Notify(false, _o7020)
          _o7018["Enable_Auto_Repair_Maps"]:UpdateState(false, true)
          return
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o7015]:Button({Name = "Repair Held Map", KeybindEnabled = true, Callback = function()
    local _o7030, _o7031 = FischLibrary:GetTreasureMap(FischLibrary:GetHeldTool()), Utility:GetHumanoidRootPart()
    if not _o7030 or _o7030.Data.Repaired or not _o7031 then
      Utility:Notify(false, "Hold an unrepaired treasure map.")
      return
    end
    repeat
      task.wait(0.20000000000000001)
    until not Maid.BusyTrip and not FischLibrary:IsHooked()
    Maid.BusyTrip = "Repair Held Map"
    FischLibrary:ReelIn()
    local _o7032, _o7033, _o7034 = _o7031.CFrame, FischLibrary:RepairTreasureMap(_o7030.Tool)
    if NonomyLibrary:ReturnFeatures()["Return_After_Treasure"].State then
      _o7031.CFrame = _o7032
    end
    Utility:KillMaidInstance("BusyTrip")
    if not _o7033 then
      Utility:Notify(false, _o7034 or "Jack Marrow refused, check your money.")
    end
  end}, "WriteHere")
  Sections[_o7015]:Slider({Name = "Repair Delay", DisplayMethod = "Tenths", Minimum = 0.59999999999999998, Maximum = 5, Default = 1, Callback = function(_o7035)
  end}, "WriteHere")
  Sections[_o7015]:Divider()
  Sections[_o7015]:Toggle({Name = "Enable Auto Claim Treasures", KeybindEnabled = true, Default = false, Callback = function(_o7036)
    if not _o7036 then
      Utility:KillMaidInstance("AutoClaimTreasures")
      if Maid.BusyTrip == "Auto Claim Treasures" then
        if Maid.BusyTripHome then
          FischLibrary:TeleportTo(Maid.BusyTripHome, "Instant", 0)
        end
        Utility:KillMaidInstance("BusyTrip")
      end
      return
    end
    Maid.AutoClaimTreasures = task.spawn(function()
      local _o7037 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Claim_Treasures"].State do
        local _o7038, _o7039, _o7040, _o7041 = NonomyLibrary:ReturnFeatures(), 0, 0, {}
        for _o7042, _o7043 in ipairs(FischLibrary:GetTreasureMaps(true)) do
          if not _o7037[_o7043.Link] and FischLibrary:FindTreasureChest(_o7043.Link) then
            table.insert(_o7041, _o7043)
          end
        end
        if #_o7041 > 0 then
          repeat
            task.wait(0.20000000000000001)
          until not Maid.BusyTrip and not FischLibrary:IsHooked()
          Maid.BusyTrip = "Auto Claim Treasures"
          Maid.BusyTripHome = (Maid.AutoCast or Maid.LoopTeleport or Maid.FreezeCharacterRender or FischLibrary:IsFishing()) and Utility:GetHumanoidRootPart() and Utility:GetHumanoidRootPart().CFrame or nil
          FischLibrary:ReelIn()
        end
        local _o7044 = Utility:GetHumanoidRootPart()
        local _o7045 = _o7044 and _o7044.CFrame
        if _o7045 and #_o7041 > 0 then
          for _o7046, _o7047 in ipairs(_o7041) do
            if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Claim_Treasures"].State then
              break
            end
            local _o7048 = FischLibrary:FindTreasureChest(_o7047.Link)
            if _o7048 then
              _o7037[_o7047.Link] = true
              _o7040 = _o7040 + 1
              if FischLibrary:ClaimTreasureChest(_o7048, 5) then
                _o7039 = _o7039 + 1
              end
              task.wait(_o7038["Claim_Delay"]:GetValue())
            end
          end
        end
        if _o7040 > 0 then
          if _o7038["Return_After_Treasure"].State and _o7044.Parent then
            _o7044.CFrame = _o7045
          end
          Utility:Notify(false, "Claimed " .. _o7039 .. " of " .. _o7040 .. " treasure chests.")
        end
        if Maid.BusyTrip == "Auto Claim Treasures" then
          Utility:KillMaidInstance("BusyTrip")
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o7015]:Button({Name = "Claim Held Treasure", KeybindEnabled = true, Callback = function()
    local _o7049 = FischLibrary:GetTreasureMap(FischLibrary:GetHeldTool())
    local _o7050, _o7051 = _o7049 and FischLibrary:FindTreasureChest(_o7049.Link), Utility:GetHumanoidRootPart()
    if not _o7050 or not _o7051 then
      Utility:Notify(false, _o7049 and "This map's chest has not appeared yet." or "Hold a repaired treasure map.")
      return
    end
    repeat
      task.wait(0.20000000000000001)
    until not Maid.BusyTrip and not FischLibrary:IsHooked()
    Maid.BusyTrip = "Claim Held Treasure"
    FischLibrary:ReelIn()
    local _o7052, _o7053 = _o7051.CFrame, FischLibrary:ClaimTreasureChest(_o7050, 5)
    if NonomyLibrary:ReturnFeatures()["Return_After_Treasure"].State then
      _o7051.CFrame = _o7052
    end
    Utility:KillMaidInstance("BusyTrip")
    if not _o7053 then
      Utility:Notify(false, "Could not open the treasure chest.")
    end
  end}, "WriteHere")
  Sections[_o7015]:Slider({Name = "Claim Delay", DisplayMethod = "Tenths", Minimum = 0.59999999999999998, Maximum = 5, Default = 1, Callback = function(_o7054)
  end}, "WriteHere")
  Sections[_o7015]:Divider()
  Sections[_o7015]:CheckBox({Name = "Return After Treasure", Default = true, Callback = function(_o7055)
  end}, "WriteHere")
end
_o6303["Games/Fisch/Features/Webhooks.lua"] = function(...)
  local _o7056 = "Webhooks"
  Sections[_o7056]:Paragraph({Header = "Setting it up!", Body = "To obtain your webhook link, navigate to the Discord server, edit the channel, and then go to integrations and add a new webhook."})
  Sections[_o7056]:Button({Name = "Test Discord Webhook", KeybindEnabled = true, Callback = function()
    Webhook:TestDiscordWebhook(NonomyLibrary:ReturnFeatures()["Webhook_Link"]:GetInput())
  end}, "WriteHere")
  Sections[_o7056]:Input({Name = "Discord Webhook", PreferenceGroup = "Webhooks", Placeholder = "https://discord.com/api/webhooks/...", AcceptedCharacters = "All", Callback = function(_o7057)
  end}, "Webhook_Link"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Link"))
  Sections[_o7056]:Divider()
  Sections[_o7056]:CheckBox({Name = "Webhook Catch Logs", PreferenceGroup = "Webhooks", Default = true, Callback = function(_o7058)
  end}, "WriteHere"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Catch_Logs"))
  Sections[_o7056]:CheckBox({Name = "Webhook Event Alerts", PreferenceGroup = "Webhooks", Default = true, Callback = function(_o7059)
  end}, "WriteHere"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Event_Alerts"))
  Sections[_o7056]:CheckBox({Name = "Webhook Nuke Stored", PreferenceGroup = "Webhooks", Default = true, Callback = function(_o7060)
  end}, "WriteHere"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Nuke_Stored"))
  Sections[_o7056]:Dropdown({Name = "Webhook Ping Mode", PreferenceGroup = "Webhooks", Search = false, Multi = false, Required = true, Options = {"None", "Everyone", "Specific User ID"}, Default = 1, Callback = function(_o7061)
  end}, "WriteHere"):UpdateSelection(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_Mode"))
  Sections[_o7056]:Input({Name = "Discord User ID To Ping", PreferenceGroup = "Webhooks", Placeholder = "123456789012345678", AcceptedCharacters = "All", Callback = function(_o7062)
  end}, "Webhook_Ping_User_ID"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_User_ID"))
end
_o6303["Games/Fisch/Library/FischMemory.lua"] = function(...)
  local _o7063 = {}
  _o7063.Islands = {{{"Above the Clouds", Vector3.new(1489, 2608, -1731)}, {"Abyssal Zenith", Vector3.new(-13549, -11043, 126)}, {"Ancient Archives", Vector3.new(-3160, -742, 1878)}, {"Ancient Archives Entrance", Vector3.new(5957, 154, 482)}, {"Ancient Isle", Vector3.new(5882, 147, -4)}, {"Atlantean Storm", Vector3.new(-3584, 149, 478)}, {"Atlantis", Vector3.new(-4295, -596, 1840)}, {"Atlantis Ocean", Vector3.new(-4373.6000000000004, -751, 1856)}, {"Boreal Pines", Vector3.new(21385, 138, 4112)}, {"Brine Pool", Vector3.new(-1797, -138, -3394)}, {"Calm Zone", Vector3.new(-4331, -11171, 3212)}, {"Carrot Garden", Vector3.new(3717, -1121, -1085)}, {"Carrot Garden Entrance", Vector3.new(2675, 130, -642)}, {"Castaway Cliffs", Vector3.new(461, 211, -1875)}, {"Challenger's Deep", Vector3.new(-738, -3277, -703)}, {"Collapsed Ruins", Vector3.new(3136, -1099, 1630)}, {"Coral Bastion", Vector3.new(2549.1999999999998, -1097.7, 847.29999999999995)}, {"Crimson Cavern", Vector3.new(-1007.5, -342, -4892.3000000000002)}, {"Crowned Ruins", Vector3.new(3131.9000000000001, -1128.0999999999999, 2037.4000000000001)}, {"Cryogenic Canal", Vector3.new(20084.700000000001, 1223.5, 5391)}, {"Crystal Cove", Vector3.new(1370.4000000000001, -611.10000000000002, 2455.5999999999999)}, {"Cultist Lair", Vector3.new(4266.3000000000002, -1998, -4675.6000000000004)}, {"Cultist Lair Entrance", Vector3.new(47, 154, 1988)}, {"Cursed Isle", Vector3.new(1860, 135, 1210)}, {"Deep Ocean", Vector3.new(-2574.9000000000001, 26.399999999999999, 2600.6999999999998)}, {"Desolate Deep", Vector3.new(-1457.9000000000001, -295.80000000000001, -2885.0999999999999)}, {"Desolate Deep Buoy", Vector3.new(-787, 133, -3104)}, {"Drylands", Vector3.new(-6325.8000000000002, 193, -1435)}, {"Drylands Sand", Vector3.new(-5640.6000000000004, 141.09999999999999, -874.60000000000002)}, {"Enchant Altar", Vector3.new(1309.8, -800.89999999999998, -82.700000000000003)}, {"Enchanted Crevice", Vector3.new(683.5, -750.29999999999995, -477.69999999999999)}, {"Ethereal Abyss", Vector3.new(-3804.3000000000002, -566.60000000000002, 1835.9000000000001)}, {"Everturn Forest", Vector3.new(2524.5999999999999, 168, -2598.3000000000002)}, {"Forsaken Shores", Vector3.new(-2500.4000000000001, 134.40000000000001, 1548.5999999999999)}, {"Forsaken Shores Ocean", Vector3.new(-3263.0999999999999, 150.09999999999999, 1489.4000000000001)}, {"Forsaken Veil", Vector3.new(-2367.5999999999999, -11180.1, 7179.1999999999998)}, {"Frigid Cavern", Vector3.new(19858, 422.60000000000002, 5371.1000000000004)}, {"Glacial Grotto", Vector3.new(20022.299999999999, 1136.2, 5538.3999999999996)}, {"Gloomy Crevice", Vector3.new(-39.5, -2647.8000000000002, -11661.5)}, {"Grand Reef", Vector3.new(-3581.1999999999998, 146.90000000000001, 478.30000000000001)}, {"Harvesters Spike", Vector3.new(-1272.5, 171, 1570.8)}, {"Heart Of Zeus TNT Spot", Vector3.new(-3828, -101, 528)}, {"Keepers Altar", Vector3.new(1296.5, -805.39999999999998, -290.39999999999998)}, {"Kraken Lair", Vector3.new(-4319.8999999999996, -984.60000000000002, 2179.3000000000002)}, {"Kraken Pools Entrance", Vector3.new(-4316, -890, 1831)}, {"Living Garden", Vector3.new(-2405.1999999999998, -320.19999999999999, -2953)}, {"Lost Jungle", Vector3.new(-2711.0999999999999, 152.40000000000001, -2050.4000000000001)}, {"Lower Deep", Vector3.new(1623.2, -2829.6999999999998, -11758.200000000001)}, {"Luminescent Cavern", Vector3.new(-1059, -334.69999999999999, -4257.6999999999998)}, {"Mariana's Veil", Vector3.new(-5725.5, -7310.3999999999996, 424.80000000000001)}, {"Mineshaft", Vector3.new(-407.69999999999999, -865, -136)}, {"Moosewood", Vector3.new(387.19999999999999, 133.09999999999999, 258.69999999999999)}, {"Moosewood Docks", Vector3.new(346.60000000000002, 131.30000000000001, 266.30000000000001)}, {"Moosewood Ocean", Vector3.new(315.5, 129.59999999999999, 56.100000000000001)}, {"Moosewood Ocean Mythical", Vector3.new(225.09999999999999, 137.40000000000001, 24.800000000000001)}, {"Moosewood Pond", Vector3.new(518.29999999999995, 150.5, 316.19999999999999)}, {"Mushgrove", Vector3.new(2451.5, 132.59999999999999, -668.70000000000005)}, {"Mushgrove Swamp", Vector3.new(2444, 130, -680)}, {"Nectar Den", Vector3.new(-2024.9000000000001, -295.89999999999998, -3221.6999999999998)}, {"Obsidian Trench", Vector3.new(-1658.7, -12351.9, 59.200000000000003)}, {"Ocean", Vector3.new(-564.10000000000002, 136.5, 591.70000000000005)}, {"Oil Rig", Vector3.new(-1770, 132, -483)}, {"Outer Deep", Vector3.new(529.70000000000005, -2067.8000000000002, -13295.4)}, {"Overgrowth Caves", Vector3.new(20280.099999999999, 125.59999999999999, 5380.3000000000002)}, {"Poseidon Pool", Vector3.new(-4036.5, -558.5, 929)}, {"Poseidon Temple", Vector3.new(-3843.3000000000002, -547.20000000000005, 1016.9)}, {"Roslit", Vector3.new(-1453.0999999999999, 135.30000000000001, 720.70000000000005)}, {"Roslit Bay", Vector3.new(-1480.4000000000001, 135.69999999999999, 386.5)}, {"Roslit Bay Ocean", Vector3.new(-1469.3, 131.5, 531.60000000000002)}, {"Roslit Volcano", Vector3.new(-1959.7, 194.69999999999999, 272.5)}, {"Scallop Ocean", Vector3.new(23.199999999999999, 98.900000000000006, 738.70000000000005)}, {"Scoria Reach", Vector3.new(-5515.5, 497.10000000000002, -1606)}, {"Shimmer", Vector3.new(-96.299999999999997, -655.29999999999995, 987.20000000000005)}, {"Skycrest", Vector3.new(3284.6999999999998, 1681.7, 1023.5)}, {"Snowburrow", Vector3.new(2807.0999999999999, 139.5, 2563.0999999999999)}, {"Snowburrow Entrance", Vector3.new(2860, 41, 2556)}, {"Snowcap Island", Vector3.new(2612, 135, 2397)}, {"Snowcap Ocean", Vector3.new(2295.8000000000002, 131.30000000000001, 2652.5)}, {"Statue Elevator", Vector3.new(-20, 136.09999999999999, -1130)}, {"Statue Of Sovereignty", Vector3.new(33.600000000000001, 160.80000000000001, -1021.7)}, {"Sunken Depths", Vector3.new(-4975.8000000000002, -712.70000000000005, 1813.4000000000001)}, {"Sunken Reliquary", Vector3.new(2961, -1100.9000000000001, -0.20000000000000001)}, {"Sunstone", Vector3.new(-970.70000000000005, 225, -976.89999999999998)}, {"Sunstone Hidden", Vector3.new(-1148.3, 135.80000000000001, -1060.0999999999999)}, {"Sunstone Island", Vector3.new(-927.5, 134.30000000000001, -1116.3)}, {"Terrapin", Vector3.new(-207.09999999999999, 143.5, 1952)}, {"Terrapin Island", Vector3.new(54.200000000000003, 217.69999999999999, 2062.5999999999999)}, {"Terrapin Ocean", Vector3.new(187.69999999999999, 142.30000000000001, 1832.4000000000001)}, {"Terrapin Olm", Vector3.new(-54.899999999999999, 135.69999999999999, 2036.7)}, {"The Arch", Vector3.new(1078.8, 306.19999999999999, -1215)}, {"The Deep", Vector3.new(3269.3000000000002, -4124.1000000000004, -20020.400000000001)}, {"The Depths", Vector3.new(947.10000000000002, -709, 1246.7)}, {"The Shady Bazaar", Vector3.new(-2962.1999999999998, -1021, 6081)}, {"Tidefall", Vector3.new(3162.3000000000002, -1099.9000000000001, 762.20000000000005)}, {"Toxic Grove", Vector3.new(-2606.0999999999999, -298.89999999999998, -2516.0999999999999)}, {"Treasure Island", Vector3.new(8385.7999999999993, 202.40000000000001, -17297)}, {"Underground Music Venue", Vector3.new(2040.7, -645, 2475.1999999999998)}, {"Veil of the Forsaken", Vector3.new(-2349.4000000000001, -11171.1, 7156.6000000000004)}, {"Vertigo", Vector3.new(-107.5, -505, 1071.5)}, {"Volcanic Vents", Vector3.new(-3480.8000000000002, -2248.0999999999999, 3856.4000000000001)}}, {{"Deep Sea Fragment", Vector3.new(5838, 76, 389)}, {"Earth Fragment", Vector3.new(5972, 274, 844)}, {"Solar Fragment", Vector3.new(6072, 443, 684)}}, {{"Apollo's Song of Light", Vector3.new(-8838, -2901, 519)}, {"Bellona's Frenzy of War", Vector3.new(-8724, -2357, 761)}, {"Hades' Underworld of Indefinite", Vector3.new(-8834.2000000000007, -4239.3000000000002, 160.59999999999999)}, {"Poseidon's Storm of Floods", Vector3.new(-8831.2999999999993, -3156.4000000000001, 603.79999999999995)}, {"Zeus's Thunder of Chaos", Vector3.new(-9029.3999999999996, -3530, 706.5)}, {"Zeus's Sanctuary", Vector3.new(-4292.6999999999998, -615, 2675.0999999999999)}, {"Olympian Fissure", Vector3.new(-8825.8999999999996, -4239.5, -252.30000000000001)}}}
  _o7063.NPCs = {{{"..?", Vector3.new(694.70000000000005, 168.09999999999999, 302.19999999999999)}, {"???", Vector3.new(-91.099999999999994, -514.79999999999995, 1135.8)}, {"Agaric", Vector3.new(2589.5999999999999, 134.5, -726.39999999999998)}, {"Alfredrickus", Vector3.new(-1495.4000000000001, 143.19999999999999, 765.89999999999998)}, {"Appraiser", Vector3.new(441.39999999999998, 151.90000000000001, 208.30000000000001)}, {"Architect Brickshell", Vector3.new(-1924.5999999999999, 224.90000000000001, -434.60000000000002)}, {"Arnold", Vector3.new(320.10000000000002, 134, 264.30000000000001)}, {"Ashe", Vector3.new(-1706.2, 151.19999999999999, 735.5)}, {"Asher", Vector3.new(829.20000000000005, -755.79999999999995, -66.599999999999994)}, {"Aspicientis", Vector3.new(1210.2, -706.70000000000005, 1316.2)}, {"Astronomer Vega", Vector3.new(-1964, 227, -465.80000000000001)}, {"Axel", Vector3.new(-972.89999999999998, 203.5, -1073.5)}, {"Brindle Oakshade", Vector3.new(2511.5999999999999, 134.09999999999999, -2514)}, {"Caleb", Vector3.new(785.89999999999998, -753.29999999999995, -197)}, {"Captain Ahab", Vector3.new(431.10000000000002, 138.19999999999999, 358.80000000000001)}, {"Captain Neptune", Vector3.new(-3818.1999999999998, 135, 574.60000000000002)}, {"Chiseler", Vector3.new(6076.3999999999996, 195.69999999999999, 294.5)}, {"Chloe", Vector3.new(-917.39999999999998, 207.90000000000001, -1051.8)}, {"Claudia", Vector3.new(-7.7000000000000002, 158.5, -1071.5)}, {"Cole", Vector3.new(-23.5, 137.40000000000001, -1126.7)}, {"Colton", Vector3.new(816.79999999999995, -752.79999999999995, -331.19999999999999)}, {"Daily Shopkeeper", Vector3.new(221.69999999999999, 141.30000000000001, 32.100000000000001)}, {"Daisy", Vector3.new(559.5, 168.09999999999999, 217.40000000000001)}, {"Dead Man Joe", Vector3.new(-2942.6999999999998, 186.69999999999999, 1618.0999999999999)}, {"Disco Dan", Vector3.new(-1056.2, 208.80000000000001, -934.70000000000005)}, {"Divine Hunter", Vector3.new(-1527.7, 130.30000000000001, 2196.3000000000002)}, {"Doug", Vector3.new(-1863.9000000000001, 226.19999999999999, -603.10000000000002)}, {"Dr Glimmerfin", Vector3.new(-1941.9000000000001, 132.5, -365.5)}, {"Dr. Crookspine", Vector3.new(-1926.7, 227.59999999999999, -533.60000000000002)}, {"Drew", Vector3.new(-32.100000000000001, 142.09999999999999, -1104.5)}, {"Drowned", Vector3.new(1379.9000000000001, -608.5, 2374.9000000000001)}, {"Evelyn", Vector3.new(800.10000000000002, -757.29999999999995, -460.5)}, {"Fabulous Deity", Vector3.new(-4313.8999999999996, -11001.200000000001, 3657.6999999999998)}, {"Fisher", Vector3.new(635.5, 166.5, 201)}, {"Furnisher", Vector3.new(-982.89999999999998, 226.09999999999999, -993.20000000000005)}, {"Gianni", Vector3.new(784.10000000000002, -755.79999999999995, -244.59999999999999)}, {"Glorp", Vector3.new(-1534.3, 142.30000000000001, 334.5)}, {"Harris", Vector3.new(-3810.1999999999998, 136, 566.39999999999998)}, {"Henry", Vector3.new(478.39999999999998, 151.59999999999999, 240.80000000000001)}, {"Ignis", Vector3.new(-3153.5, -2034.0999999999999, 4140.6999999999998)}, {"Jack", Vector3.new(-175.80000000000001, 146, 1948.3)}, {"Jack Marrow", Vector3.new(-2827.4000000000001, 213.90000000000001, 1517.3)}, {"James", Vector3.new(778.5, -756.10000000000002, -253.80000000000001)}, {"John", Vector3.new(-2889.4000000000001, 254.59999999999999, -2082.3000000000002)}, {"Joseph", Vector3.new(-931.60000000000002, 188.09999999999999, -1060.3)}, {"Kenith", Vector3.new(-1147.5, 134.09999999999999, -1071.4000000000001)}, {"Lucas", Vector3.new(442.80000000000001, 183.19999999999999, 177)}, {"Lulled Ghost", Vector3.new(-1005.4, -225.40000000000001, -2690.5999999999999)}, {"Luminis", Vector3.new(-4232.1999999999998, -11183.299999999999, 3698.6999999999998)}, {"Man Working On Rowboat", Vector3.new(-1454.8, 134.90000000000001, 703.60000000000002)}, {"Marina", Vector3.new(61.5, 159, -1040.5999999999999)}, {"Marlon Friend", Vector3.new(359.39999999999998, 133.69999999999999, 204.30000000000001)}, {"Merlin", Vector3.new(-959.60000000000002, 223.30000000000001, -985.60000000000002)}, {"Mermaid", Vector3.new(-3549.8000000000002, 130.09999999999999, 566.29999999999995)}, {"Meteoriticist", Vector3.new(5917.6999999999998, 262.19999999999999, 590.20000000000005)}, {"Minish", Vector3.new(-1325.5999999999999, 140.30000000000001, 1541.5999999999999)}, {"Nick", Vector3.new(1261.5999999999999, -724.39999999999998, 1290.9000000000001)}, {"Occultus", Vector3.new(1020.5, -704.5, 1560.7)}, {"Oddie", Vector3.new(-938.89999999999998, 202.59999999999999, -917.10000000000002)}, {"Old Man", Vector3.new(-1433.3, 132.90000000000001, 718.70000000000005)}, {"Oliver", Vector3.new(-2973.0999999999999, 142.59999999999999, -2163.6999999999998)}, {"Orc", Vector3.new(-1850.9000000000001, 164.80000000000001, 160)}, {"Paul", Vector3.new(373.89999999999998, 134.5, 325.80000000000001)}, {"Perditus", Vector3.new(768.10000000000002, -729, 1379)}, {"Phineas", Vector3.new(467.5, 150.69999999999999, 273.69999999999999)}, {"Pierre", Vector3.new(387.39999999999998, 136.69999999999999, 202.80000000000001)}, {"Rhea", Vector3.new(-1045.3, 203.30000000000001, -1114.5999999999999)}, {"Roddy", Vector3.new(-1001.8, -244.19999999999999, -2733.5)}, {"RoRed", Vector3.new(-1925, 262.69999999999999, 116)}, {"Submersus", Vector3.new(1207.7, -1014, 1323.0999999999999)}, {"Tenebris", Vector3.new(1055.0999999999999, -631.20000000000005, 1313.0999999999999)}, {"Thalor Virewood", Vector3.new(2397.3000000000002, 146.80000000000001, -2439.5)}, {"Thomas", Vector3.new(-956.10000000000002, 203.09999999999999, -917.70000000000005)}, {"Todd", Vector3.new(500.60000000000002, 155.5, 219.59999999999999)}, {"Totem Carver", Vector3.new(-1028.3, 207.90000000000001, -931.5)}, {"Vaelor", Vector3.new(-1415.2, 133.90000000000001, 477.89999999999998)}, {"Volcano Submariner", Vector3.new(-3356.9000000000001, -2269, 3791.1999999999998)}, {"Wilson", Vector3.new(2931.3000000000002, 282.30000000000001, 2565.8000000000002)}}, {{"Ancient Shipwright", Vector3.new(5860.3000000000002, 143.5, 7.4000000000000004)}, {"Forsaken Shipwright", Vector3.new(-2723.0999999999999, 135.90000000000001, 1172.5999999999999)}, {"Grand Reef Shipwright", Vector3.new(-3643.0999999999999, 132.59999999999999, 771.20000000000005)}, {"Laboratory Shipwright", Vector3.new(-1831.3, 134.30000000000001, -442.5)}, {"Lost Jungle Shipwright", Vector3.new(-2374.8000000000002, 131.09999999999999, -2040.9000000000001)}, {"Moosewood Shipwright", Vector3.new(361.39999999999998, 134.30000000000001, 257.60000000000002)}, {"Mushgrove Shipwright", Vector3.new(2775.1999999999998, 142.80000000000001, -619.5)}, {"Roslit Shipwright", Vector3.new(-1457.5, 133, 740.39999999999998)}, {"Snowcap Shipwright", Vector3.new(2944.1999999999998, 137.90000000000001, 2390.4000000000001)}, {"Statue Shipwright", Vector3.new(23.100000000000001, 135, -1007)}, {"Sunstone Shipwright", Vector3.new(-942.60000000000002, 132.19999999999999, -1119.3)}, {"Terrapin Shipwright", Vector3.new(-238.30000000000001, 143.19999999999999, 1914.5)}}, {{"Inn Keeper", Vector3.new(490.19999999999999, 151.69999999999999, 234.30000000000001)}, {"Inn Keeper Ancient Isles", Vector3.new(6052, 200.19999999999999, 336.10000000000002)}, {"Inn Keeper Atlantis", Vector3.new(-4244.3999999999996, -602.20000000000005, 1793.5999999999999)}, {"Inn Keeper Forsaken Shores", Vector3.new(-2482.5, 135.30000000000001, 1564.2)}, {"Inn Keeper Roslit", Vector3.new(-1497.2, 141.59999999999999, 660.79999999999995)}, {"Inn Keeper Snowcap", Vector3.new(2663.5, 155.90000000000001, 2395.6999999999998)}, {"Inn Keeper Sunstone", Vector3.new(-910.29999999999995, 131.69999999999999, -1109)}, {"Inn Keeper Volcanic Vents", Vector3.new(-3510.0999999999999, -2259, 3837.1999999999998)}, {"Summit Inn Keeper 4", Vector3.new(19891.900000000001, 1154.7, 5508.1999999999998)}}, {{"Ancient Isle Angler", Vector3.new(5731.3000000000002, 178.30000000000001, -43.700000000000003)}, {"Forsaken Shores Angler", Vector3.new(-2697.1999999999998, 166.19999999999999, 1796.7)}, {"Moosewood Angler", Vector3.new(477.5, 150.90000000000001, 294.5)}, {"Roslit Angler", Vector3.new(-1513, 139.40000000000001, 688.10000000000002)}, {"Sunstone Angler", Vector3.new(-887.5, 134, -1116.0999999999999)}, {"Terrapin Angler", Vector3.new(-153.59999999999999, 146.30000000000001, 1955.5)}, {"The Depths Angler", Vector3.new(972.60000000000002, -700.10000000000002, 1236.4000000000001)}}, {{"Ancient Skin Merchant", Vector3.new(6037.5, 194.5, 270)}, {"Desolate Skin Merchant", Vector3.new(-1574.5999999999999, -288.89999999999998, -2971.6999999999998)}, {"Forsaken Skin Merchant", Vector3.new(-2580.3000000000002, 150.09999999999999, 1642.5)}, {"Mushgrove Skin Merchant", Vector3.new(2629.9000000000001, 129.30000000000001, -705.5)}, {"Roslit Skin Merchant", Vector3.new(-1625.0999999999999, 133.09999999999999, 611.5)}, {"Snowcap Skin Merchant", Vector3.new(2645.5999999999999, 141.5, 2530.4000000000001)}, {"The Depths Skin Merchant", Vector3.new(1026.0999999999999, -806, 1454.5)}}, {{"Mann Merchant", Vector3.new(6070.8999999999996, 196.5, 305.60000000000002)}, {"Marc Merchant", Vector3.new(463.10000000000002, 152, 232.40000000000001)}, {"Matt Merchant", Vector3.new(-1469.5999999999999, 134.80000000000001, 679.79999999999995)}, {"Maverick Merchant", Vector3.new(-986.39999999999998, -244.80000000000001, -2699.6999999999998)}, {"Max Merchant", Vector3.new(-238.09999999999999, 142.40000000000001, 1958.7)}, {"Merchant Matey", Vector3.new(-2510.5, 135.30000000000001, 1578.0999999999999)}, {"Mike Merchant", Vector3.new(2709.3000000000002, 157.30000000000001, 2378.4000000000001)}, {"Milo Merchant", Vector3.new(943.29999999999995, -708.5, 1263.5)}, {"Myrion Merchant", Vector3.new(-4460.1999999999998, -605.79999999999995, 1875.2)}, {"Travelling Merchant", Vector3.new(-1497.3, 130.69999999999999, 602.89999999999998)}}, {{"Analyst Archaeologist", Vector3.new(6077.6999999999998, 195, 277.10000000000002)}, {"Apprentice Archaeologist", Vector3.new(6075.3999999999996, 196.19999999999999, 283.60000000000002)}, {"Explorer Archaeologist", Vector3.new(5964.1999999999998, 259.10000000000002, 232.5)}, {"Gatherer Archaeologist", Vector3.new(6027.6000000000004, 195, 294.39999999999998)}}, {{"Construction Jim", Vector3.new(-1937.2, 225.30000000000001, -471.30000000000001)}, {"Construction Lead", Vector3.new(-955.79999999999995, 224.5, -975.29999999999995)}, {"Construction Sam", Vector3.new(-1822.3, 132.69999999999999, -515.70000000000005)}, {"Construction Steel", Vector3.new(-1993.7, 256.89999999999998, -466.39999999999998)}, {"Construction Worker", Vector3.new(-933.10000000000002, 246, -984.60000000000002)}}, {{"Crowned Diver", Vector3.new(3170.9000000000001, -1124.2, 2032.5)}, {"Diver", Vector3.new(-1084.4000000000001, -315, -3298.9000000000001)}, {"Diver Joey", Vector3.new(3160.3000000000002, -1126.9000000000001, 2029.9000000000001)}, {"Diver Kenny", Vector3.new(3202, -1126.3, 1995.4000000000001)}, {"Diver Mikey", Vector3.new(3075.9000000000001, -1128.4000000000001, 2054)}, {"Diver Vinny", Vector3.new(3166.6999999999998, -1140.7, 2081.6999999999998)}}, {{"Hiker #10", Vector3.new(19944.5, 1142.7, 5542.8999999999996)}, {"Hiker #11", Vector3.new(20056.200000000001, 1136.4000000000001, 5524.3000000000002)}, {"Hiker #12", Vector3.new(19926.299999999999, 1137.8, 5361.5)}, {"Hiker #5", Vector3.new(20165.799999999999, 781, 5722)}, {"Hiker #7", Vector3.new(20224.099999999999, 732.60000000000002, 5675.3999999999996)}}, {{"Spirit of Apollo", Vector3.new(-4340.6999999999998, -592.5, 1756.5999999999999)}, {"Spirit of Ares", Vector3.new(-4580.8999999999996, -598, 1835.4000000000001)}, {"Spirit of Athena", Vector3.new(-4592, -597.60000000000002, 1850.7)}, {"Spirit of Cronus", Vector3.new(-4189.5, -891.10000000000002, 1824)}, {"Spirit of Darkness", Vector3.new(2092.1999999999998, 151.59999999999999, 1031.7)}, {"Spirit of Hades", Vector3.new(-4411.1000000000004, -996.29999999999995, 2051.0999999999999)}, {"Spirit of Light", Vector3.new(20088.799999999999, 1226.5999999999999, 5397.1000000000004)}, {"Spirit of Nyx", Vector3.new(-4452.8000000000002, -594.29999999999995, 1801.2)}, {"Spirit of Zeus", Vector3.new(-4309.3999999999996, -583.20000000000005, 2163.6999999999998)}}, {{"Idle Fishing NPC 1", Vector3.new(65.200000000000003, 132.80000000000001, 2142.3000000000002)}, {"Idle Fishing NPC 2", Vector3.new(-1778.5, 148.40000000000001, 648.10000000000002)}, {"Idle Fishing NPC 2.5", Vector3.new(-1778.8, 148.19999999999999, 653.29999999999995)}, {"Idle Fishing NPC 3", Vector3.new(-1429, 133, 686)}, {"Idle Fishing NPC Moosewood", Vector3.new(403.5, 135.80000000000001, 348.30000000000001)}, {"Idle Fishing NPC Moosewood2", Vector3.new(365.39999999999998, 132.40000000000001, 182.09999999999999)}, {"Idle Fishing NPC Terrapin", Vector3.new(-71, 133.09999999999999, 2036.7)}}, {{"Forsaken1", Vector3.new(-3817.5999999999999, 133.90000000000001, 574.20000000000005)}, {"Forsaken2", Vector3.new(-3814.5999999999999, 134.09999999999999, 578.10000000000002)}, {"Forsaken3", Vector3.new(-3805.5, 135.90000000000001, 571.89999999999998)}}, {{"Bazaar Guard", Vector3.new(684.39999999999998, 137.59999999999999, 319.30000000000001)}, {"Guard", Vector3.new(39.399999999999999, -288.5, 1907.2)}, {"Mushgrove Guard", Vector3.new(2516.3000000000002, 159, -892.5)}}, {{"Lantern Keeper", Vector3.new(-1760.7, 132.09999999999999, 518.39999999999998)}, {"Mods Lantern Keeper", Vector3.new(-42, -247.19999999999999, 201.30000000000001)}}, {{"Quiet Synph", Vector3.new(560.29999999999995, 151.69999999999999, 349.89999999999998)}, {"Synph", Vector3.new(-141.19999999999999, -513.20000000000005, 1140.5999999999999)}}}
  _o7063.Rods = {{{"Training Rod", Vector3.new(457.69999999999999, 148.40000000000001, 230.40000000000001)}, {"Plastic Rod", Vector3.new(454.39999999999998, 148.19999999999999, 229.19999999999999)}, {"Carbon Rod", Vector3.new(454.10000000000002, 150.59999999999999, 225.30000000000001)}, {"Long Rod", Vector3.new(485.69999999999999, 171.69999999999999, 145.69999999999999)}, {"Fast Rod", Vector3.new(447.19999999999999, 148.19999999999999, 220.19999999999999)}, {"Lucky Rod", Vector3.new(446.10000000000002, 148.30000000000001, 222.19999999999999)}}, {{"Steady Rod", Vector3.new(-1499.4000000000001, 139.19999999999999, 758.39999999999998)}, {"Fortune Rod", Vector3.new(-1513.8, 141.30000000000001, 753)}, {"Rapid Rod", Vector3.new(-1499.9000000000001, 139.30000000000001, 756.5)}}, {{"Magnet Rod", Vector3.new(-242.59999999999999, 139.59999999999999, 1958.4000000000001)}, {"Wildflower Rod", Vector3.new(-221.69999999999999, 139.40000000000001, 1979.3)}}, {{"Merlin's Staff", Vector3.new(-959.60000000000002, 223.30000000000001, -985.60000000000002)}}, {{"Stone Rod", Vector3.new(5502.1000000000004, 143.80000000000001, -313.89999999999998)}, {"Phoenix Rod", Vector3.new(5971, 270.39999999999998, 852.39999999999998)}}, {{"Scurvy Rod", Vector3.new(-2828.1999999999998, 213.5, 1512.2)}}, {{"Nocturnal Rod", Vector3.new(-141.90000000000001, -515.29999999999995, 1139)}, {"Aurora Rod", Vector3.new(-144.5, -514.39999999999998, 1130.2)}}, {{"Rod Of The Depths", Vector3.new(1704.4000000000001, -904.20000000000005, 1445.8)}}, {{"Kings Rod", Vector3.new(1375.9000000000001, -810.20000000000005, -303.5)}}, {{"Reinforced Rod", Vector3.new(-986.5, -245.5, -2689.8000000000002)}, {"The Boom Ball", Vector3.new(-1457.9000000000001, -295.80000000000001, -2885.0999999999999)}, {"Trident Rod", Vector3.new(-1457.9000000000001, -295.80000000000001, -2885.0999999999999)}}, {{"Brine-Infused Rod", Vector3.new(-1730.9000000000001, -104.8, -3345.1999999999998)}}, {{"Decayed Rod", Vector3.new(-2687.1999999999998, -314.30000000000001, -2182.4000000000001)}}, {{"Verdant Shear Rod", Vector3.new(-2856.0999999999999, 254.5, -2061.8000000000002)}}, {{"Bloomspire", Vector3.new(-2405.1999999999998, -320.19999999999999, -2953)}, {"Verdant Oath", Vector3.new(-2168.3000000000002, -321.19999999999999, -3047.0999999999999)}}, {{"Cerulean Fang Rod", Vector3.new(-1059, -334.69999999999999, -4257.6999999999998)}}, {{"Wicked Fang Rod", Vector3.new(-1007.5, -342, -4892.3000000000002)}}, {{"Depthseeker Rod", Vector3.new(-4466.1999999999998, -596.10000000000002, 1875.0999999999999)}, {"Champions Rod", Vector3.new(-4253.1999999999998, -602.29999999999995, 1873.0999999999999)}, {"Tempest Rod", Vector3.new(-4295, -596, 1840)}, {"Abyssal Specter Rod", Vector3.new(-3804.1999999999998, -565.89999999999998, 1870.4000000000001)}, {"Poseidon Rod", Vector3.new(-4086.1999999999998, -556.89999999999998, 895)}, {"Zeus Rod", Vector3.new(-4274.8000000000002, -579.5, 1947.2)}, {"Kraken Rod", Vector3.new(-4415.1999999999998, -995.20000000000005, 2054.5999999999999)}}, {{"Zeus's Thundermaul", Vector3.new(-9029.3999999999996, -3530, 706.5)}}, {{"Arctic Rod", Vector3.new(20280.099999999999, 125.59999999999999, 5380.3000000000002)}, {"Avalanche Rod", Vector3.new(19771.099999999999, 413.30000000000001, 5418.6999999999998)}, {"Crystalized Rod", Vector3.new(20280.099999999999, 125.59999999999999, 5380.3000000000002)}, {"Ice Warpers Rod", Vector3.new(19966.200000000001, 588.29999999999995, 5552.8999999999996)}, {"Summit Rod", Vector3.new(20210.200000000001, 736.10000000000002, 5712.1999999999998)}, {"Heaven's Rod", Vector3.new(20022.299999999999, 1136.2, 5538.3999999999996)}}, {{"Boreal Rod", Vector3.new(21586.599999999999, 134.09999999999999, 4153.6000000000004)}}, {{"Volcanic Rod", Vector3.new(-3178.1999999999998, -2037.8, 4021.5999999999999)}}, {{"Challenger's Rod", Vector3.new(-738, -3277, -703)}}, {{"Leviathan's Fang Rod", Vector3.new(-2297.6999999999998, -11185.299999999999, 7139)}}, {{"Rod Of The Zenith", Vector3.new(-13628.6, -11036.4, 355.89999999999998)}}, {{"Rainbow Cluster Rod", Vector3.new(461, 211, -1875)}}, {{"Eidolon Rod", Vector3.new(4266.3000000000002, -1998, -4675.6000000000004)}}, {{"Splitbranch Twig", Vector3.new(2448.4000000000001, 151.80000000000001, -2366.1999999999998)}}, {{"Artisan Rod", Vector3.new(3284.6999999999998, 1681.7, 1023.5)}}, {{"Treasure Rod", Vector3.new(8360.7000000000007, 161.40000000000001, -17258.400000000001)}}, {{"Fallen Rod", Vector3.new(3152.4000000000001, -1102.4000000000001, 784.89999999999998)}, {"Thalassar's Ruin", Vector3.new(2886.3000000000002, -579.29999999999995, 1385.5999999999999)}}, {{"Cinder Block Rod", Vector3.new(-1971.9000000000001, 259.19999999999999, -531)}, {"Midas Rod", Vector3.new(-564.10000000000002, 136.5, 591.70000000000005)}, {"Mythical Rod", Vector3.new(-564.10000000000002, 136.5, 591.70000000000005)}, {"Destiny Rod", Vector3.new(-564.10000000000002, 136.5, 591.70000000000005)}, {"Great Rod of Oscar", Vector3.new(-564.10000000000002, 136.5, 591.70000000000005)}}}
  _o7063.Items = {{{"Basic Diving Gear", Vector3.new(369.19999999999999, 132.5, 249.69999999999999)}, {"Advanced Diving Gear", Vector3.new(-4452.6000000000004, -609.70000000000005, 1874.5999999999999)}, {"Flippers", Vector3.new(-4462.3999999999996, -608.20000000000005, 1875.3)}, {"Super Flippers", Vector3.new(-4464.1000000000004, -606.10000000000002, 1877.8)}, {"Gas Mask", Vector3.new(-2969.8000000000002, 140.40000000000001, -2157)}, {"Winter Cloak", Vector3.new(20172.099999999999, 780.39999999999998, 5724.8999999999996)}}, {{"Intermediate Oxygen Tank", Vector3.new(20214.200000000001, 734.79999999999995, 5715.3000000000002)}, {"Advanced Oxygen Tank", Vector3.new(19951.900000000001, 1139, 5540.3999999999996)}, {"Refill Station", Vector3.new(20228, 729.20000000000005, 5667.1999999999998)}}, {{"Glider", Vector3.new(6079.5, 195.30000000000001, 264.89999999999998)}, {"Advanced Glider", Vector3.new(19939, 1138.7, 5549.5)}}, {{"Steady Harpoon Gun", Vector3.new(-1482.5999999999999, 130.80000000000001, 796.79999999999995)}, {"Fungal Harpoon Gun", Vector3.new(2655.1999999999998, 129.69999999999999, -837.79999999999995)}}, {{"Bait Crate", Vector3.new(6078.3999999999996, 193.19999999999999, 255.80000000000001)}, {"Quality Bait Crate", Vector3.new(-4467.1999999999998, -607.39999999999998, 1871.2)}, {"White Crate", Vector3.new(-1916.5999999999999, 163.09999999999999, 428.10000000000002)}, {"Crab Cage", Vector3.new(2524.9000000000001, 134.09999999999999, -895.60000000000002)}, {"Krill", Vector3.new(2712.9000000000001, 158.19999999999999, 2381.6999999999998)}}, {{"Fish Radar", Vector3.new(-229.5, 137.09999999999999, 1889.9000000000001)}, {"GPS", Vector3.new(2519.0999999999999, 156.69999999999999, -891.79999999999995)}, {"Conception Conch", Vector3.new(972, -711, 1297.8)}, {"Crystal Crasher", Vector3.new(1341.7, -582.29999999999995, 2369.5999999999999)}}, {{"Heart Of Zeus", Vector3.new(-4206.1000000000004, -198.19999999999999, 560.10000000000002)}, {"Red Energy Crystal", Vector3.new(19922.5, 1139, 5351.1999999999998)}, {"CepoDisplayFragment", Vector3.new(-1030.9000000000001, -335.89999999999998, -3215)}}}
  _o7063.Totems = {{{"Aurora Totem", Vector3.new(1012.7, -598.39999999999998, 1214.7)}, {"Clearcast Totem", Vector3.new(701.5, 250.90000000000001, 304.10000000000002)}, {"Eclipse Totem", Vector3.new(5967.8000000000002, 272.69999999999999, 837.29999999999995)}, {"Meteor Totem", Vector3.new(-1948.8, 274.10000000000002, 229.90000000000001)}, {"Poseidon Wrath Totem", Vector3.new(-3957.5999999999999, -554.20000000000005, 856.5)}, {"Smokescreen Totem", Vector3.new(2791.6999999999998, 137.40000000000001, -629.5)}, {"Sundial Totem", Vector3.new(-1149.5, 134.5, -1077.3)}, {"Tempest Totem", Vector3.new(33.600000000000001, 129.30000000000001, 1945.3)}, {"Windset Totem", Vector3.new(2851.5999999999999, 175.80000000000001, 2702.6999999999998)}}}
  return _o7063
end
_o6303["Games/Fisch/Library/FischLibrary.lua"] = function(...)
  local _o7064, _o7065, _o7066 = {}, require("Games/Fisch/Library/FischMemory.lua"), {}
  local function _o7067(_o7068, ...)
    local _o7069 = _o7068
    for _o7070, _o7071 in ipairs({...}) do
      _o7069 = _o7069 and _o7069:FindFirstChild(_o7071)
    end
    if not _o7069 then
      return nil
    end
    if _o7066[_o7069] == nil then
      local _o7072, _o7073 = pcall(require, _o7069)
      _o7066[_o7069] = _o7072 and _o7073 or false
    end
    return _o7066[_o7069] or nil
  end
  local function _o7074(_o7075)
    local _o7076 = {}
    for _o7077, _o7078 in pairs(_o7075 or {}) do
      if typeof(_o7078) == "table" or typeof(_o7078) == "CFrame" or _o7078 == true then
        table.insert(_o7076, _o7077)
      end
    end
    table.sort(_o7076)
    return _o7076
  end
  _o7064.LocationCategories = {"Islands", "NPCs", "Rods", "Items", "Totems"}
  _o7064.LocationOffsets = {["Islands"] = Vector3.new(0, 3, 0), ["NPCs"] = Vector3.new(3, 1, 0), ["Rods"] = Vector3.new(0, 4, 0), ["Items"] = Vector3.new(0, 4, 0), ["Totems"] = Vector3.new(0, 4, 0)}
  local function _o7079(_o7080)
    local _o7081 = {}
    for _o7082, _o7083 in ipairs(_o7080) do
      for _o7084, _o7085 in ipairs(_o7083) do
        _o7081[_o7085[1]] = _o7085[2]
      end
    end
    return _o7081
  end
  _o7064.Locations = {}
  for _o7086, _o7087 in ipairs(_o7064.LocationCategories) do
    _o7064.Locations[_o7087] = _o7079(_o7065[_o7087])
  end
  _o7064.EnchantAltar = CFrame.new(_o7064.Locations.Islands["Enchant Altar"])
  _o7064.BoatDriveConstraints = {"Motor", "FlightMotor", "MoveResist", "Steer", "SimpleSteer"}
  _o7064.BoatSuspendFlags = {"Enable_Boat_Fly", "Enable_Boat_Fling", "Enable_Mouse_Fling", "Enable_Boat_Orbit"}
  function _o7064.GetNearestPlayerRoot(_o7088, _o7089, _o7090)
    local _o7091, _o7092 = _o7090
    for _o7093, _o7094 in ipairs(Services.Players:GetPlayers()) do
      local _o7095 = _o7094 ~= Utility:GetPlayer() and _o7094.Character and _o7094.Character:FindFirstChild("HumanoidRootPart")
      local _o7096 = _o7095 and (_o7095.Position - _o7089).Magnitude
      if _o7096 and _o7096 < _o7091 then
        _o7092, _o7091 = _o7095, _o7096
      end
    end
    return _o7092
  end
  function _o7064.GetMouseWorldPosition(_o7097, _o7098)
    local _o7099, _o7100 = Services.Workspace.CurrentCamera, Services.UserInputService:GetMouseLocation()
    local _o7101, _o7102 = _o7099:ViewportPointToRay(_o7100.X, _o7100.Y), RaycastParams.new()
    _o7102.FilterType = Enum.RaycastFilterType.Exclude
    _o7102.FilterDescendantsInstances = _o7098
    _o7102.IgnoreWater = false
    local _o7103 = Services.Workspace:Raycast(_o7101.Origin, _o7101.Direction * 2000, _o7102)
    return _o7103 and _o7103.Position or nil
  end
  _o7064.EventNames = {"Abaia Hunt", "Absolute Darkness", "Albine Orca Migration", "Ancestral Abaia Hunt", "Ancestral Pliosaur Hunt", "Ancient Goldwraith Hunt", "Animal Hunt", "Anniversary Pool - Birthday Leviathan", "Anniversary Pool - Birthday Profane Leviathan", "Atomic Nuke", "Avalanche", "Awakened Omnithal Hunt", "Baby Bloop Fish Hunt", "Beluga Hunt", "Blizzard", "Bloop Fish Hunt", "Bloop Hunt", "Blue Moon", "Blue Whale Migration", "Brine Storm", "Colossal Ancient Dragon Hunt", "Colossal Blue Dragon Hunt", "Colossal Ethereal Dragon Hunt", "Colossus Reef Titan Hunt", "Cursed Storm", "Dreadfin Hunt", "Dripstone Collapse", "Dust Storm", "Earthquake", "Elder Mossjaw Hunt", "Eruption", "Fallen Stars", "Fin Whale Migration", "Fish Abundance", "Flower Guardian Hunt", "Frostwyrm Hunt", "Fruity Abaia Hunt", "Goldwraith Hunt", "Goliath Siphonophore Hunt", "Helios Sunray Hunt", "Humpback Whale Migration", "Kerauno Wyrm Hunt", "Kraken Hunt", "Legionnaire Lamprey Hunt", "Leviathan Hunt", "Livyatan Hunt", "Love Nuke", "Lucky Pool", "Magician Narwhal Hunt", "Megalodon Hunt", "Megamouth Shark Hunt", "Meteors", "Monstrous Cusk Hunt", "Moonlit Mirage", "Mossjaw Hunt", "Mosslurker Hunt", "Narwhal Hunt", "Nectar Bloom", "Nuke", "Olympian Devil Hunt", "Omnithal Hunt", "Orca Migration", "Phantom Megalodon Hunt", "Photic Terrosunder Hunt", "Plesiosaur Hunt", "Pliosaur Hunt", "Poseidon Wrath", "Power Burst", "Profane Leviathan Hunt", "Reef Titan Hunt", "Rift", "Rotbloom Hunt", "Scylla Hunt", "Sea Leviathan Hunt", "Sei Whale Migration", "Shady Nuke", "Shark Hunt", "Skeletal Leviathan Hunt", "Skolopendra Hunt", "Solar Chorus", "Soul Scourge", "Sovereign Reckoning Beam", "Sovereign Storm Beam", "Sovereign Surge Beam", "Storm Flood", "Strange Whirlpool", "Styx Angler Hunt", "Sunken Chest", "Terrosunder Hunt", "Tidecrasher Archon Hunt", "Torrential Rain", "Toxic Guardian Hunt", "Travelling Merchant", "War Surge", "Whirlpool", "Wisp Haunt", "Witherbloom Hunt", "Wyvern Hunt", "Zeus Storm", "Other Events"}
  _o7064.WorldAlerts = {["World Event"] = "event", ["Admin Event"] = "admin_event", ["Weather"] = "weather", ["Day Cycle"] = "cycle", ["Server Luck"] = "luck_Server"}
  function _o7064.GetNet(_o7104, _o7105)
    local _o7106 = Services.ReplicatedStorage:FindFirstChild("packages")
    local _o7107 = _o7106 and _o7106:FindFirstChild("Net")
    return _o7107 and _o7107:FindFirstChild(_o7105) or nil
  end
  function _o7064.GetEvent(_o7108, _o7109)
    local _o7110 = Services.ReplicatedStorage:FindFirstChild("events")
    return _o7110 and _o7110:FindFirstChild(_o7109) or nil
  end
  function _o7064.GetLibraryModule(_o7111, _o7112)
    return _o7067(Services.ReplicatedStorage, "shared", "modules", "library", _o7112)
  end
  function _o7064.GetDataReplicator(_o7113)
    local _o7114 = _o7067(Services.ReplicatedStorage, "client", "legacyControllers", "DataController")
    return _o7114 and _o7114.PlayerDataReplicator or nil
  end
  function _o7064.GetPlayerData(_o7115)
    local _o7116 = _o7067(Services.ReplicatedStorage, "client", "modules", "legacyLocalPlayerData")
    local _o7117, _o7118 = pcall(function()
      return _o7116.fetch()
    end)
    return _o7117 and _o7118 or nil
  end
  function _o7064.GetStat(_o7119, _o7120)
    local _o7121 = _o7119:GetPlayerData()
    local _o7122 = _o7121 and _o7121:FindFirstChild("Stats")
    return _o7122 and _o7122:FindFirstChild(_o7120) or nil
  end
  function _o7064.GetItemData(_o7123, _o7124)
    local _o7125 = _o7067(Services.ReplicatedStorage, "client", "legacyControllers", "DataController")
    local _o7126, _o7127 = pcall(function()
      return _o7125.getItemFromLink(_o7124)
    end)
    return _o7126 and typeof(_o7127) == "table" and _o7127 or nil
  end
  function _o7064.GetItemStack(_o7128, _o7129)
    local _o7130 = _o7128:GetItemData(_o7129)
    return _o7130 and _o7130.sub and tonumber(_o7130.sub.Stack) or 1
  end
  function _o7064.GetItemTraits(_o7131, _o7132)
    local _o7133 = _o7131:GetItemData(_o7132)
    local _o7134, _o7135 = _o7133 and _o7133.sub or {}, {}
    if _o7134.Mutation then
      table.insert(_o7135, tostring(_o7134.Mutation))
    end
    if _o7134.Shiny then
      table.insert(_o7135, "Shiny")
    end
    if _o7134.Sparkling then
      table.insert(_o7135, "Sparkling")
    end
    return _o7135
  end
  function _o7064.GetHeldTool(_o7136)
    local _o7137 = Utility:GetCharacterTimeout()
    return _o7137 and _o7137:FindFirstChildOfClass("Tool") or nil
  end
  function _o7064.IsRod(_o7138, _o7139)
    local _o7140 = _o7138:GetLibraryModule("rods")
    return _o7139 ~= nil and _o7139:IsA("Tool") and _o7140 ~= nil and typeof(_o7140[_o7139.Name]) == "table"
  end
  function _o7064.GetRodInHand(_o7141)
    local _o7142 = _o7141:GetHeldTool()
    return _o7141:IsRod(_o7142) and _o7142 or nil
  end
  function _o7064.GetRodInBackpack(_o7143)
    for _o7144, _o7145 in ipairs(Utility:GetUserBackpack():GetChildren()) do
      if _o7143:IsRod(_o7145) then
        return _o7145
      end
    end
    return nil
  end
  function _o7064.GetEquippedRod(_o7146)
    local _o7147 = _o7146:GetStat("rod")
    return _o7147 and _o7147.Value or nil
  end
  function _o7064.GetOwnedRods(_o7148)
    local _o7149, _o7150, _o7151 = _o7148:GetDataReplicator(), _o7148:GetLibraryModule("rods"), {}
    pcall(function()
      for _o7152 in _o7149:Index({"Rods"}) do
        if _o7150 and typeof(_o7150[_o7152]) == "table" then
          table.insert(_o7151, _o7152)
        end
      end
    end)
    table.sort(_o7151)
    return _o7151
  end
  function _o7064.GetRodEnchants(_o7153, _o7154)
    local _o7155, _o7156 = _o7153:GetDataReplicator(), nil
    pcall(function()
      for _o7157, _o7158 in _o7155:Index({"Rods"}) do
        if _o7157 == _o7154 then
          _o7156 = _o7158
        end
      end
    end)
    if typeof(_o7156) ~= "table" then
      return nil, nil
    end
    return _o7156.enchant, _o7156.secondaryEnchant
  end
  function _o7064.EquipRod(_o7159, _o7160)
    local _o7161 = _o7159:GetNet("RF/Rod/Equip")
    if not _o7161 or _o7159:GetEquippedRod() == _o7160 then
      return false
    end
    local _o7162 = pcall(_o7161.InvokeServer, _o7161, _o7160)
    return _o7162
  end
  function _o7064.GetCastPower(_o7163, _o7164)
    if _o7164 == "Perfect" then
      return math.random(9400, 9900) / 100, true
    elseif _o7164 == "Legit" then
      local _o7165 = math.random(8500, 9900) / 100
      return _o7165, _o7165 >= 96
    end
    local _o7166 = math.random(4000, 10000) / 100
    return _o7166, _o7166 >= 96
  end
  function _o7064.CastRod(_o7167, _o7168)
    local _o7169 = Utility:GetHumanoidRootPart()
    if not _o7169 then
      return false
    end
    local _o7170 = {}
    for _o7171, _o7172 in ipairs(_o7169:GetChildren()) do
      _o7170[_o7172] = true
    end
    local _o7173, _o7174, _o7175, _o7176 = math.clamp(_o7168, 1, 99) / 100, os.clock(), nil, nil
    VirtualInputMachine:SendKeyEvent(true, Enum.KeyCode.ButtonR2, false, game)
    repeat
      task.wait()
      for _o7177, _o7178 in ipairs(_o7169:GetChildren()) do
        if not _o7170[_o7178] and (_o7178.Name == "power" or _o7178.Name == "thunderpower") then
          _o7175 = _o7178
        end
      end
      if _o7175 and _o7175.Name == "thunderpower" then
        _o7176 = _o7176 or os.clock() + 0.29999999999999999 + math.random() * 0.5
      end
      local _o7179 = _o7175 and _o7175.Name == "power" and _o7175:FindFirstChild("bar", true)
    until _o7179 and _o7179.Size.Y.Scale >= _o7173 or _o7176 and os.clock() >= _o7176 or os.clock() - _o7174 > (_o7175 and 4 or 1)
    VirtualInputMachine:SendKeyEvent(false, Enum.KeyCode.ButtonR2, false, game)
    return _o7175 ~= nil
  end
  function _o7064.IsCasted(_o7180, _o7181)
    local _o7182 = _o7181 and _o7181:FindFirstChild("values")
    local _o7183 = _o7182 and _o7182:FindFirstChild("casted")
    return _o7183 ~= nil and _o7183.Value == true
  end
  function _o7064.GetRodState(_o7184, _o7185)
    local _o7186 = _o7185 and _o7185:FindFirstChild("values")
    local _o7187 = _o7186 and _o7186:FindFirstChild("state")
    return _o7187 and _o7187.Value or nil
  end
  function _o7064.GetBobberLanding(_o7188, _o7189)
    local _o7190 = Services.Workspace:FindFirstChild("zones")
    local _o7191, _o7192 = _o7190 and _o7190:FindFirstChild("fishing"), RaycastParams.new()
    _o7192.FilterType = Enum.RaycastFilterType.Include
    _o7192.FilterDescendantsInstances = _o7191 and {_o7191, Services.Workspace.Terrain} or {Services.Workspace.Terrain}
    local _o7193 = Services.Workspace:Raycast(_o7189 + Vector3.new(0, 5, 0), Vector3.new(0, -300, 0), _o7192)
    if not _o7193 or _o7193.Instance == Services.Workspace.Terrain and _o7193.Material ~= Enum.Material.Water then
      return nil
    end
    return _o7193.Position
  end
  function _o7064.GetNearestZonePoint(_o7194, _o7195, _o7196)
    local _o7197 = Services.Workspace:FindFirstChild("zones")
    local _o7198, _o7199, _o7200 = _o7197 and _o7197:FindFirstChild("fishing"), _o7196
    for _o7201, _o7202 in ipairs(_o7198 and _o7198:GetChildren() or {}) do
      if _o7202:IsA("BasePart") then
        local _o7203, _o7204 = _o7202.CFrame:PointToObjectSpace(_o7195), _o7202.Size / 2
        local _o7205, _o7206 = math.max(_o7204.X - 1, 0), math.max(_o7204.Z - 1, 0)
        local _o7207 = _o7202.CFrame:PointToWorldSpace(Vector3.new(math.clamp(_o7203.X, -_o7205, _o7205), _o7204.Y, math.clamp(_o7203.Z, -_o7206, _o7206)))
        local _o7208 = (_o7207 - _o7195).Magnitude
        if _o7208 < _o7199 then
          _o7200, _o7199 = _o7207, _o7208
        end
      end
    end
    return _o7200
  end
  function _o7064.ResetRod(_o7209)
    local _o7210 = _o7209:GetNet("RE/FishingRod/Reset")
    if _o7210 then
      _o7210:FireServer()
    end
  end
  function _o7064.GetShakeUI(_o7211)
    return Utility:GetUserInterface():FindFirstChild("shakeui")
  end
  function _o7064.GetGliderController(_o7212)
    return _o7067(Services.ReplicatedStorage, "client", "legacyControllers", "Items", "GliderController")
  end
  function _o7064.GetLureShakeController(_o7213)
    return _o7067(Services.ReplicatedStorage, "client", "legacyControllers", "LureShakeController")
  end
  function _o7064.GetShakeInterval(_o7214, _o7215)
    return 0.25 / (typeof(_o7215) == "table" and tonumber(_o7215.ShakeScale) or 1)
  end
  function _o7064.GetOpenShakeInterval(_o7216)
    local _o7217 = _o7216:GetShakeUI()
    local _o7218 = _o7217 and _o7217:FindFirstChild("safezone")
    for _o7219, _o7220 in ipairs(_o7218 and _o7218:GetChildren() or {}) do
      local _o7221 = _o7220:FindFirstChildOfClass("UIScale")
      if _o7221 and _o7221.Scale > 0 then
        return 0.25 / _o7221.Scale
      end
    end
    return nil
  end
  function _o7064.GetEnvironmentValue(_o7222, _o7223)
    local _o7224 = _o7067(Services.ReplicatedStorage, "client", "legacyControllers", "EnvironmentResourceController")
    local _o7225 = _o7224 and _o7224.ResourceData and _o7224.ResourceData[_o7223]
    if typeof(_o7225) ~= "table" or typeof(_o7225.ServerValue) ~= "number" then
      return nil
    end
    return _o7225.ServerValue, _o7225.Min, _o7225.Max
  end
  function _o7064.GetNearestWarmSpot(_o7226, _o7227)
    local _o7228, _o7229 = math.huge
    for _o7230, _o7231 in ipairs(Services.CollectionService:GetTagged("WarmSpot")) do
      local _o7232, _o7233 = pcall(_o7231.GetPivot, _o7231)
      local _o7234 = _o7232 and (_o7233.Position - _o7227).Magnitude
      if _o7234 and _o7234 < _o7228 then
        _o7229, _o7228 = CFrame.new(_o7233.Position + Vector3.new(3, 3, 0)), _o7234
      end
    end
    return _o7229
  end
  function _o7064.Shake(_o7235)
    if _o7235:GetShakeUI() and not Services.UserInputService:GetFocusedTextBox() then
      Utility:SendKey("Return", 0.029999999999999999)
    end
  end
  function _o7064.GetNukeBalance(_o7236)
    local _o7237 = Utility:GetUserInterface():FindFirstChild("NukeMinigame")
    local _o7238 = _o7237 and _o7237.Enabled and _o7237:FindFirstChild("Pointer", true)
    return _o7238 and _o7238.Rotation / 3 or nil
  end
  function _o7064.GetActiveReel(_o7239)
    local _o7240 = _o7067(Services.ReplicatedStorage, "client", "legacyControllers", "ReelController")
    return _o7240 and _o7240.ActiveReel or nil
  end
  function _o7064.ForceReelProgress(_o7241, _o7242)
    return pcall(function()
      _o7242:AddModifier("progress", "force", 100)
    end)
  end
  function _o7064.GetPerfectReelTime(_o7243, _o7244)
    local _o7249, _o7250 = pcall(function()
      local _o7245, _o7246 = 12 * (tonumber(_o7244.progressefficiency) or 1) * (tonumber(_o7244.trueprogressefficiency) or 1), typeof(_o7244.stats) == "table" and _o7244.stats or {}
      local _o7247, _o7248 = 12 * (1 + ((tonumber(_o7246.ProgressSpeed) or 0) + (tonumber(_o7246.ForcedProgressSpeed) or 0)) / 100) * (1 + (tonumber(_o7246.TrueProgressSpeed) or 0) / 100), math.max(100 - (tonumber(_o7244.progress) or 0), 0)
      return math.max(_o7248 / math.max(_o7245, 0.01), _o7248 / math.max(_o7247, 0.01))
    end)
    return _o7249 and math.clamp(_o7250, 0, 60) or 5
  end
  function _o7064.FollowReelFish(_o7251, _o7252, _o7253, _o7254)
    pcall(function()
      local _o7255 = _o7252.core and _o7252.core.rod
      if _o7255 and typeof(_o7255.CurrentVelocity) == "number" then
        _o7255.CurrentVelocity = 0
      end
      _o7252.barPosition = _o7252.barPosition + ((_o7254 or _o7252.fishPosition) - _o7252.barPosition) * math.clamp(_o7253, 0, 1)
    end)
  end
  function _o7064.StepLegitReel(_o7256, _o7257, _o7258, _o7259, _o7260, _o7261, _o7262)
    pcall(function()
      local _o7263, _o7264, _o7265 = math.max(tonumber(_o7260) or 0.016666666666666666, 0.0041666666666666666), tonumber(_o7257.fishPosition) or _o7258, _o7257.core and _o7257.core.rod
      if _o7259.LastFish then
        _o7259.FishVelocity = _o7259.FishVelocity + ((_o7264 - _o7259.LastFish) / _o7263 - _o7259.FishVelocity) * math.min(_o7263 * 8, 1)
      end
      _o7259.LastFish = _o7264
      if _o7265 and typeof(_o7265.CurrentVelocity) == "number" then
        _o7265.CurrentVelocity = 0
      end
      local _o7266, _o7267 = math.min((tonumber(_o7257.barSize) or 0.20000000000000001) / 2, 0.5), _o7262 and _o7258 or _o7258 + _o7259.FishVelocity * 0.14999999999999999
      _o7259.Position = _o7259.Position or _o7257.barPosition
      local _o7268, _o7269, _o7270, _o7271 = _o7262 and _o7261 * 2 or _o7261, _o7266 * (_o7262 and 0.10000000000000001 or 0.40000000000000002), _o7267 - _o7259.Position, 0
      if math.abs(_o7270) > _o7269 then
        _o7271 = math.clamp((_o7270 - math.sign(_o7270) * _o7269) * 5, -_o7268, _o7268)
      end
      local _o7272 = _o7261 * (_o7262 and 9 or 4.5) * _o7263
      _o7259.Velocity = _o7259.Velocity + math.clamp(_o7271 - _o7259.Velocity, -_o7272, _o7272)
      local _o7273 = _o7259.Position + _o7259.Velocity * _o7263
      local _o7274 = math.clamp(_o7273, _o7266, 1 - _o7266)
      if _o7274 ~= _o7273 then
        _o7259.Velocity = 0
      end
      _o7259.Position = _o7274
      _o7257.barPosition = _o7274
    end)
  end
  _o7064.ReelPlanSettings = {SwitchCost = 0.0050000000000000001, PlanCost = 0.002, Steps = 36, Margin = 0.69999999999999996, NoteCost = 20, NoteWindow = 1.2, Dwell = 0.089999999999999997}
  _o7064.ReelPlans = {{}, {0.070000000000000007}, {0.14999999999999999}, {0.25}, {0.34999999999999998}, {0.5}, {0.69999999999999996}, {0.040000000000000001, 0.080000000000000002}, {0.040000000000000001, 0.14000000000000001}, {0.080000000000000002, 0.16}, {0.10000000000000001, 0.29999999999999999}, {0.20000000000000001, 0.40000000000000002}}
  function _o7064.GetReelNotes(_o7275, _o7276, _o7277)
    local _o7278 = typeof(_o7276.reel_bar) == "Instance" and _o7276.reel_bar
    local _o7279, _o7280, _o7281 = _o7278 and _o7278:FindFirstChild("noteContainer"), os.clock(), {}
    for _o7282, _o7283 in ipairs(_o7279 and _o7279:GetChildren() or {}) do
      if _o7283:IsA("GuiObject") then
        local _o7284, _o7285 = _o7283.Position.Y.Scale, _o7277[_o7283]
        if not _o7285 then
          _o7285 = {Born = _o7280, Early = _o7284 <= -29}
          _o7277[_o7283] = _o7285
        end
        local _o7286 = math.acos(math.clamp(-_o7284 / 29.5, 0, 1)) * 2 / math.pi
        if _o7284 < 0 and _o7286 > 0.050000000000000003 then
          local _o7287
          if _o7285.Early then
            local _o7288 = (_o7280 - _o7285.Born) / _o7286
            _o7287 = _o7288 * (1 - _o7286)
          elseif _o7285.Y and _o7284 > _o7285.Y and _o7280 > _o7285.Time then
            local _o7289, _o7290 = (_o7284 - _o7285.Y) / (_o7280 - _o7285.Time), _o7286 * math.pi / 2
            _o7287 = 29.5 * math.sin(_o7290) * math.pi / 2 / math.max(_o7289, 0.001) * (1 - _o7286)
          end
          if _o7287 then
            table.insert(_o7281, {Position = _o7283.Position.X.Scale, LandIn = math.max(_o7287, 0), Width = _o7283.Size.X.Scale * 0.84999999999999998 / 2})
          end
        end
        _o7285.Y, _o7285.Time = _o7284, _o7280
      end
    end
    for _o7291 in pairs(_o7277) do
      if not _o7291.Parent then
        _o7277[_o7291] = nil
      end
    end
    return _o7281
  end
  function _o7064.IsPlanReachable(_o7292, _o7293, _o7294)
    local _o7295 = 0
    for _o7296, _o7297 in ipairs(_o7293) do
      if _o7297 - _o7295 < (_o7294 or 0) then
        return false
      end
      _o7295 = _o7297
    end
    return true
  end
  function _o7064.PlanReelInput(_o7298, _o7299, _o7300, _o7301, _o7302, _o7303, _o7304, _o7305, _o7306, _o7307)
    local _o7361, _o7362 = pcall(function()
      local _o7308, _o7309, _o7310, _o7311 = _o7299.core.rod, _o7299.core.fish, Services.TweenService, math.min((tonumber(_o7299.barSize) or 0.20000000000000001) / 2, 0.5)
      local _o7312, _o7313 = (tonumber(_o7299.minBarPosition) or 0) + _o7311, (tonumber(_o7299.maxBarPosition) or 1) - _o7311
      if _o7313 <= _o7312 then
        return nil
      end
      local _o7314 = tonumber(_o7299.accel) or 1
      local _o7315, _o7316, _o7317, _o7318 = (tonumber(_o7299.barMoveSpeed) or 1) * math.clamp(_o7314, -1, 1) * 1.5, math.clamp(0.84999999999999998 / math.sqrt(math.max(math.abs(_o7314), 0.0001)), 0.0001, 1000000), tonumber(_o7308.BarElasticity) or 0.5, _o7298.ReelPlanSettings
      local _o7319, _o7320, _o7321, _o7322 = 0.033333333333333333, _o7318.Steps, {}, tonumber(rawget(_o7299, "fishPosition2"))
      if _o7302 then
        local _o7323, _o7324 = tonumber(_o7299.fishPosition) or _o7300, tonumber(_o7309.CurrentVelocity) or 0
        local _o7325, _o7326, _o7327 = tonumber(_o7309.CurrentTarget) or _o7323, math.max(tonumber(_o7309.CurrentMoveTime) or 0.5, 0.0001), tonumber(_o7309.CurrentMaxSpeed) or math.huge
        for _o7328 = 1, _o7320 do
          _o7323, _o7324 = _o7310:SmoothDamp(_o7323, _o7325, _o7324, _o7326, _o7327, _o7319)
          _o7323 = math.clamp(_o7323, 0, 1)
          _o7321[_o7328] = _o7322 and (_o7323 + _o7322) / 2 or _o7323
        end
      else
        for _o7329 = 1, _o7320 do
          _o7321[_o7329] = _o7300
        end
      end
      local _o7330 = {}
      for _o7331, _o7332 in ipairs(_o7303 or {}) do
        local _o7333 = math.floor(_o7332.LandIn / _o7319 + 0.5)
        if _o7333 >= 1 and _o7333 <= _o7320 and _o7332.LandIn <= _o7318.NoteWindow then
          _o7330[_o7333] = _o7330[_o7333] or {}
          table.insert(_o7330[_o7333], _o7332)
        end
      end
      local _o7334 = _o7308.CurrentInputDirection
      local _o7335, _o7336 = _o7334, math.huge
      for _o7337, _o7338 in ipairs({1, -1}) do
        for _o7339, _o7340 in ipairs(_o7298.ReelPlans) do
          local _o7341 = false
          repeat
            if not _o7298:IsPlanReachable(_o7340, _o7307) then
              _o7341 = true
              break
            end
            local _o7342, _o7343, _o7344, _o7345, _o7346, _o7347 = _o7299.barPosition, tonumber(_o7308.CurrentVelocity) or 0, tonumber(_o7308.CurrentAcceleration) or 0, _o7334, (_o7338 ~= _o7334 and (_o7305 and -0.050000000000000003 or _o7318.SwitchCost) or 0) + #_o7340 * _o7318.PlanCost, 1
            if _o7345 ~= _o7338 then
              _o7345, _o7344 = _o7338, 0
            end
            for _o7348 = 1, _o7320 do
              while _o7340[_o7347] and _o7348 * _o7319 > _o7340[_o7347] do
                _o7345, _o7344 = -_o7345, 0
                _o7347 = _o7347 + 1
              end
              local _o7349 = _o7345 * _o7315
              if _o7342 <= _o7312 and _o7349 < 0 or _o7342 >= _o7313 and _o7349 > 0 then
                _o7349 = 0
              end
              _o7343, _o7344 = _o7310:SmoothDamp(_o7343, _o7349, _o7344, _o7316, math.huge, _o7319)
              _o7342 = _o7342 + _o7343 * _o7319
              if _o7342 >= _o7313 then
                _o7342 = _o7313
                if _o7343 > 0 then
                  _o7343 = -_o7343 * _o7317
                end
              elseif _o7342 <= _o7312 then
                _o7342 = _o7312
                if _o7343 < 0 then
                  _o7343 = -_o7343 * _o7317
                end
              end
              local _o7350 = 1 - (_o7348 - 1) / _o7320 * 0.59999999999999998
              if _o7345 == 1 and _o7306 then
                _o7346 = _o7346 - _o7306 * _o7350
              end
              local _o7351 = math.abs(_o7342 - _o7321[_o7348])
              _o7346 = _o7346 + (math.max(0, _o7351 - _o7311 * _o7318.Margin) * 4 + _o7351 * 0.14999999999999999) * _o7350
              for _o7352, _o7353 in ipairs(_o7301 or {}) do
                if not _o7353.LandIn or math.abs(_o7348 * _o7319 - _o7353.LandIn) <= 0.12 then
                  local _o7354 = _o7353.Width + _o7311 - math.abs(_o7342 - _o7353.Position)
                  if _o7354 > 0 then
                    _o7346 = _o7346 + _o7354 * (_o7353.LandIn and 18 or 6) * _o7350
                  end
                end
              end
              for _o7355, _o7356 in ipairs(_o7304 or {}) do
                local _o7357 = math.abs(_o7342 - _o7356.Position) - (_o7311 + _o7356.Width) * 0.84999999999999998
                if _o7357 > 0 then
                  _o7346 = _o7346 + _o7357 * 1.5 * _o7350
                end
              end
              for _o7358, _o7359 in ipairs(_o7330[_o7348] or {}) do
                local _o7360 = math.abs(_o7342 - _o7359.Position) - (_o7311 + _o7359.Width) * 0.84999999999999998
                if _o7360 > 0 then
                  _o7346 = _o7346 + _o7318.NoteCost * (0.5 + _o7360)
                end
              end
            end
            if _o7346 < _o7336 then
              _o7335, _o7336 = _o7338, _o7346
            end
            _o7341 = true
          until true
          if not _o7341 then
            break
          end
        end
      end
      return _o7335
    end)
    return _o7361 and _o7362 or nil
  end
  function _o7064.ApplyReelInput(_o7363, _o7364, _o7365)
    local _o7367, _o7368 = pcall(function()
      local _o7366 = _o7364.core.rod
      if _o7365 == 1 and _o7366.CurrentInputDirection ~= 1 and _o7363:IsMetronomeOpen(_o7364) then
        _o7366:InputBegan()
        return true
      elseif _o7365 == -1 and _o7366.CurrentInputDirection ~= -1 then
        _o7366:InputEnded()
        return true
      end
      return false
    end)
    return _o7367 and _o7368
  end
  function _o7064.IsSwitchTowardFish(_o7369, _o7370)
    local _o7371 = _o7370.core and _o7370.core.rod
    return _o7371 ~= nil and _o7371.CurrentInputDirection == 1 == (_o7369:GetReelTarget(_o7370) < (tonumber(_o7370.barPosition) or 0.5))
  end
  _o7064.ReelChargeHolds = {["Cupid's Bow"] = 1.5, ApollosSunshotClient = 2.1000000000000001, LemonadeSerenade = 2.6000000000000001, Maelstrom = 1.5, SandCastleCharge = math.huge}
  function _o7064.GetReelChargeHold(_o7372, _o7373)
    local _o7374
    for _o7375 in pairs(_o7372:GetReelPassives(_o7373)) do
      if _o7372.ReelChargeHolds[_o7375] then
        _o7374 = math.max(_o7374 or 0, _o7372.ReelChargeHolds[_o7375])
      end
    end
    return _o7374
  end
  function _o7064.StepLegitInput(_o7376, _o7377, _o7378, _o7379, _o7380, _o7381, _o7382)
    pcall(function()
      local _o7383 = _o7377.core.rod
      local _o7384, _o7385 = _o7383.CurrentInputDirection, _o7379 - (_o7378.LastSwitch or 0)
      local _o7386 = _o7384
      if _o7382 then
        if _o7384 == 1 then
          _o7386 = _o7385 < _o7382 and 1 or -1
        else
          _o7386 = _o7385 >= 0.29999999999999999 and 1 or _o7384
        end
      elseif _o7381 and _o7385 > _o7381 then
        _o7386 = _o7384 == 1 and -1 or 1
      elseif (_o7378.Velocity or 0) > 0.050000000000000003 then
        _o7386 = 1
      elseif (_o7378.Velocity or 0) < -0.050000000000000003 then
        _o7386 = -1
      end
      if _o7386 ~= _o7384 and _o7386 ~= 0 and _o7385 >= math.max(0.089999999999999997, _o7380 or 0) and (_o7386 ~= 1 or _o7376:IsMetronomeOpen(_o7377)) then
        if _o7386 == 1 then
          _o7383:InputBegan()
        else
          _o7383:InputEnded()
        end
        _o7378.LastSwitch = _o7379
      end
    end)
  end
  function _o7064.SteerReelInput(_o7387, _o7388, _o7389, _o7390, _o7391)
    pcall(function()
      local _o7392 = _o7388.core and _o7388.core.rod
      local _o7393, _o7394 = _o7388.barPosition + (tonumber(_o7392.CurrentVelocity) or 0) * _o7390, (tonumber(_o7388.barSize) or 0.20000000000000001) * _o7391
      if _o7389 > _o7393 + _o7394 then
        if _o7392.CurrentInputDirection ~= 1 then
          _o7392:InputBegan()
        end
      elseif _o7389 < _o7393 - _o7394 and _o7392.CurrentInputDirection ~= -1 then
        _o7392:InputEnded()
      end
    end)
  end
  function _o7064.GetReelHazards(_o7395, _o7396)
    local _o7397 = {}
    for _o7398, _o7399 in pairs(_o7395:GetReelPassives(_o7396)) do
      if _o7398 == "MiguRodClient" and typeof(_o7399.container) == "Instance" then
        for _o7400, _o7401 in ipairs(_o7399.container:GetChildren()) do
          if _o7401:IsA("GuiObject") and (_o7401.Name == "slashWarning" or _o7401.Name == "slashFlipbook") then
            table.insert(_o7397, {Position = _o7401.Position.X.Scale, Width = 0.02})
          end
        end
      elseif _o7398 == "VeiledCharybdisBehavior" and typeof(_o7399.whirpools) == "table" then
        for _o7402, _o7403 in ipairs(_o7399.whirpools) do
          if tonumber(_o7403.position) then
            table.insert(_o7397, {Position = _o7403.position, Width = (typeof(_o7399.config) == "table" and tonumber(_o7399.config.WhirlpoolSize) or 0.10000000000000001) / 2})
          end
        end
      end
    end
    local _o7404, _o7405 = _o7395:GetBeamZones(_o7396)
    for _o7406, _o7407 in ipairs(_o7405) do
      table.insert(_o7397, _o7407)
    end
    return _o7397
  end
  _o7064.ReelCollectObjects = {"Present", "BeachBall", "juiceDrop", "slashZone", "Laser", "Seashell", "warningContainer"}
  _o7064.ReelHazardObjects = {"meteor"}
  function _o7064.MatchReelObject(_o7408, _o7409, _o7410)
    for _o7411, _o7412 in ipairs(_o7410) do
      if string.sub(_o7409, 1, #_o7412) == _o7412 then
        return true
      end
    end
    return false
  end
  function _o7064.GetReelObjects(_o7413, _o7414, _o7415)
    local _o7416, _o7417, _o7418, _o7419 = {}, {}, typeof(_o7414.reel_bar) == "Instance" and _o7414.reel_bar, typeof(_o7414.reel) == "Instance" and _o7414.reel
    if not _o7418 or not _o7419 then
      return _o7416, _o7417
    end
    local _o7420, _o7421, _o7422, _o7423 = _o7418.AbsolutePosition.X, math.max(_o7418.AbsoluteSize.X, 1), _o7418.AbsolutePosition.Y, os.clock()
    for _o7424, _o7425 in ipairs(_o7419:GetDescendants()) do
      if _o7425:IsA("GuiObject") and _o7425.Visible and _o7425.AbsoluteSize.X > 0 then
        local _o7426 = _o7413:MatchReelObject(_o7425.Name, _o7413.ReelCollectObjects)
        if _o7426 or _o7413:MatchReelObject(_o7425.Name, _o7413.ReelHazardObjects) then
          local _o7427, _o7428 = (_o7425.AbsolutePosition.X + _o7425.AbsoluteSize.X / 2 - _o7420) / _o7421, _o7425.AbsolutePosition.Y + _o7425.AbsoluteSize.Y / 2 - _o7422
          local _o7429 = {Position = _o7427, Width = math.min(_o7425.AbsoluteSize.X / _o7421 / 2, 0.29999999999999999)}
          if _o7426 then
            table.insert(_o7416, _o7429)
          elseif _o7415 then
            local _o7430 = _o7415[_o7425]
            if _o7430 and _o7423 > _o7430.Time and _o7428 > _o7430.Y and _o7428 < 0 then
              local _o7431 = (_o7428 - _o7430.Y) / (_o7423 - _o7430.Time)
              local _o7432 = -_o7428 / _o7431
              _o7429.Position = _o7427 + (_o7427 - _o7430.X) / (_o7423 - _o7430.Time) * _o7432
              _o7429.LandIn = _o7432
              table.insert(_o7417, _o7429)
            end
            _o7415[_o7425] = {X = _o7427, Y = _o7428, Time = _o7423}
          end
        end
      end
    end
    for _o7433 in pairs(_o7415 or {}) do
      if not _o7433.Parent then
        _o7415[_o7433] = nil
      end
    end
    return _o7416, _o7417
  end
  function _o7064.GetReelInputRules(_o7434, _o7435)
    local _o7436, _o7437, _o7438, _o7439 = _o7434:GetReelPassives(_o7435), false
    if _o7436.Requiem then
      local _o7440 = typeof(_o7436.Requiem.config) == "table" and _o7436.Requiem.config or {}
      _o7438 = (tonumber(_o7440.FailThreshold) or 0.14999999999999999) + 0.059999999999999998
      _o7439 = math.max((tonumber(_o7440.ClickThreshold) or 0.29999999999999999) - 0.040000000000000001, _o7438 + 0.02)
      _o7437 = true
    elseif _o7436["Jinglestar Rod"] then
      _o7438, _o7439 = 0.13, 0.45000000000000001
    end
    return _o7438, _o7439, _o7437
  end
  function _o7064.GetCollectReelTarget(_o7441, _o7442, _o7443, _o7444)
    local _o7445, _o7446 = math.huge
    for _o7447, _o7448 in ipairs(_o7444) do
      local _o7449 = math.abs(_o7448.Position - _o7443)
      if _o7449 < _o7445 then
        _o7446, _o7445 = _o7448, _o7449
      end
    end
    if _o7446 and _o7445 <= (tonumber(_o7442.barSize) or 0.20000000000000001) * 0.80000000000000004 then
      return (_o7446.Position + _o7443) / 2
    end
    return _o7443
  end
  function _o7064.GetSafeReelTarget(_o7450, _o7451, _o7452, _o7453)
    if #_o7453 == 0 then
      return _o7452
    end
    local _o7454 = {}
    for _o7455, _o7456 in ipairs(_o7453) do
      if not _o7456.LandIn or _o7456.LandIn <= 0.80000000000000004 then
        table.insert(_o7454, _o7456)
      end
    end
    _o7453 = _o7454
    if #_o7453 == 0 then
      return _o7452
    end
    local _o7457, _o7458 = (tonumber(_o7451.barSize) or 0.20000000000000001) / 2 + 0.029999999999999999, {_o7452}
    for _o7459, _o7460 in ipairs(_o7453) do
      table.insert(_o7458, _o7460.Position - _o7460.Width - _o7457)
      table.insert(_o7458, _o7460.Position + _o7460.Width + _o7457)
    end
    local _o7461, _o7462, _o7463 = tonumber(_o7451.barPosition) or _o7452, _o7452, math.huge
    for _o7464, _o7465 in ipairs(_o7458) do
      local _o7466, _o7467 = math.clamp(_o7465, _o7457 - 0.029999999999999999, 1 - _o7457 + 0.029999999999999999), true
      local _o7468 = math.abs(_o7466 - _o7452)
      for _o7469, _o7470 in ipairs(_o7453) do
        if math.abs(_o7466 - _o7470.Position) < _o7470.Width + _o7457 then
          _o7467 = false
          break
        end
        if math.min(_o7461, _o7466) < _o7470.Position and _o7470.Position < math.max(_o7461, _o7466) then
          _o7468 = _o7468 + 1
        end
      end
      if _o7467 and _o7468 < _o7463 then
        _o7462, _o7463 = _o7466, _o7468
      end
    end
    return _o7462
  end
  function _o7064.GetReelNoteTarget(_o7471, _o7472, _o7473)
    local _o7474 = typeof(_o7472.reel_bar) == "Instance" and _o7472.reel_bar
    local _o7475, _o7476, _o7477 = _o7474 and _o7474:FindFirstChild("noteContainer"), -math.huge
    for _o7478, _o7479 in ipairs(_o7475 and _o7475:GetChildren() or {}) do
      if _o7479:IsA("GuiObject") then
        local _o7480 = _o7479.Position.Y.Scale
        if _o7480 > -_o7473 and _o7480 < 0.5 and _o7480 > _o7476 then
          _o7477, _o7476 = _o7479.Position.X.Scale, _o7480
        end
      end
    end
    return _o7477
  end
  function _o7064.IsReelOver(_o7481, _o7482)
    return typeof(_o7482) ~= "table" or _o7482.reel == nil or _o7482.ready == true and not _o7482.active
  end
  function _o7064.GetReelController(_o7483)
    return _o7067(Services.ReplicatedStorage, "client", "legacyControllers", "ReelController")
  end
  _o7064.ReelHitPolicy = {["Pinion's Aria"] = true, ["Santa's Miracle Rod"] = true, BeachBallBounce = true, HalibutHarpoonClient = true, HeraldOfJusticeClient = true, LemonadeSerenade = true, MysteryBox = true, OllieOtter_Treasure = true, Remembrance = true, StarshellDrops = true, ApolloGodFight = false, ChasmStalkerClient = false, HadesGodFight = false, MiguRodClient = false, VeiledCharybdisBehavior = false, WyvernBehavior = false}
  function _o7064.GetReelPassiveCaller(_o7484)
    local _o7485 = debug.info(3, "s")
    return typeof(_o7485) == "string" and string.match(_o7485, "LocalPassive%.(.+)$") or nil
  end
  function _o7064.GetReelPassives(_o7486, _o7487)
    local _o7488 = {}
    for _o7489, _o7490 in ipairs(typeof(_o7487) == "table" and typeof(_o7487.ActivePassives) == "table" and _o7487.ActivePassives or {}) do
      local _o7491 = typeof(_o7490) == "table" and typeof(_o7490.env) == "table" and _o7490.env.PassiveName
      if _o7491 then
        _o7488[_o7491] = _o7490
      end
    end
    return _o7488
  end
  function _o7064.HookReelChecks(_o7492, _o7493, _o7494, _o7495)
    local _o7496, _o7497 = _o7492, {}
    if _o7495 then
      local _o7498, _o7499 = rawget(_o7493, "IsInBar"), _o7493.IsInBar
      _o7493.IsInBar = function(_o7500, ...)
        local _o7501, _o7502 = _o7499(_o7500, ...), _o7496.ReelHitPolicy[_o7496:GetReelPassiveCaller()]
        if _o7502 ~= nil then
          return _o7502
        end
        return _o7501
      end
      table.insert(_o7497, function()
        _o7493.IsInBar = _o7498
      end)
    end
    for _o7503, _o7504 in pairs(_o7494 < 1 and _o7492:GetReelPassives(_o7493) or {}) do
      if typeof(_o7504.DamageHealth) == "function" then
        local _o7505, _o7506 = rawget(_o7504, "DamageHealth"), _o7504.DamageHealth
        _o7504.DamageHealth = function(_o7507, _o7508, ...)
          return _o7506(_o7507, (tonumber(_o7508) or 0) * _o7494, ...)
        end
        table.insert(_o7497, function()
          _o7504.DamageHealth = _o7505
        end)
      end
    end
    return function()
      for _o7509, _o7510 in ipairs(_o7497) do
        pcall(_o7510)
      end
    end
  end
  function _o7064.GetReelTarget(_o7511, _o7512)
    local _o7513, _o7514 = tonumber(_o7512.fishPosition) or 0.5, tonumber(rawget(_o7512, "fishPosition2"))
    if _o7514 then
      _o7513 = (_o7513 + _o7514) / 2
    end
    return math.clamp(_o7513, 0, 1)
  end
  function _o7064.GetReelDanger(_o7515, _o7516)
    local _o7517 = 0
    for _o7518, _o7519 in pairs(_o7515:GetReelPassives(_o7516)) do
      _o7517 = math.max(_o7517, tonumber(_o7519.currentDanger) or 0)
    end
    return _o7517
  end
  function _o7064.FinishMiguCounter(_o7520, _o7521, _o7522)
    local _o7523 = _o7521.current and _o7521.current.reel
    local _o7524 = _o7523 and _o7523:FindFirstChild("counterAttack")
    local _o7525 = _o7524 and _o7524:FindFirstChild("playerbar")
    if not _o7521.isCounterAttacking or not _o7525 then
      return false
    end
    local _o7526 = 1 - math.abs(_o7525.Position.X.Scale - 0.5) * 2
    if _o7526 < _o7522 then
      return false
    end
    return pcall(_o7521.FinishCounterAttack, _o7521, _o7526)
  end
  function _o7064.ClickZodiacSign(_o7527, _o7528)
    if _o7528.wheelHidden or typeof(_o7528.signOrder) ~= "table" or typeof(_o7528.wheelSigns) ~= "table" or typeof(_o7528.config) ~= "table" then
      return false
    end
    if (_o7528.signProgress or 0) >= #(_o7528.config.Signs or {}) then
      return false
    end
    local _o7529 = table.find(_o7528.signOrder, (_o7528.signProgress or 0) + 1)
    local _o7530 = _o7529 and _o7528.wheelSigns[_o7529]
    local _o7531 = typeof(_o7530) == "Instance" and _o7530:FindFirstChildOfClass("UIScale")
    if not _o7530 or not _o7530.Parent or _o7531 and _o7531.Scale < 0.90000000000000002 then
      return false
    end
    _o7528.UpdateHovered = function()
    end
    _o7528.currentHovered = _o7529
    _o7528.currentHoveredFrame = _o7530
    local _o7532 = pcall(_o7528.OnClick, _o7528)
    _o7528.UpdateHovered = nil
    return _o7532
  end
  function _o7064.SubmitRecordDisc(_o7533, _o7534)
    if not _o7534.checkActive or typeof(_o7534.config) ~= "table" or typeof(_o7534.Submit) ~= "function" then
      return false
    end
    local _o7535 = math.clamp(os.clock() - (tonumber(_o7534.lastStepClock) or os.clock()), 0, 0.10000000000000001)
    local _o7536 = (tonumber(_o7534.notchAngle) or 0) + (tonumber(_o7534.notchSpeed) or 0) * _o7535
    local _o7537, _o7538, _o7539 = ((tonumber(_o7534.targetAngle) or 0) - _o7536 + 180) % 360 - 180, (tonumber(_o7534.config.CritWindow) or 10) * 0.40000000000000002, (tonumber(_o7534.config.HitWindow) or 20) / 2
    if _o7537 > _o7538 or _o7537 < -_o7539 then
      return false
    end
    return pcall(_o7534.Submit, _o7534)
  end
  function _o7064.IsMetronomeOpen(_o7540, _o7541)
    local _o7542 = _o7540:GetReelPassives(_o7541).MetronomeBuff
    if not _o7542 or typeof(_o7542.targetRegions) ~= "table" or typeof(_o7542.GetCurrentMetronomeRotation) ~= "function" then
      return true
    end
    local _o7543, _o7544 = pcall(_o7542.GetCurrentMetronomeRotation, _o7542)
    if not _o7543 or typeof(_o7544) ~= "number" then
      return true
    end
    for _o7545, _o7546 in ipairs(_o7542.targetRegions) do
      local _o7547, _o7548 = tonumber(_o7546.Start) or 0, tonumber(_o7546.End) or 0
      local _o7549, _o7550 = _o7547 <= 0 and _o7547 or _o7547 + 3, _o7548 >= 180 and _o7548 or _o7548 - 3
      if _o7544 >= _o7549 and _o7544 <= _o7550 then
        return true
      end
    end
    return false
  end
  function _o7064.GetParryTarget(_o7551, _o7552)
    local _o7553 = _o7551:GetReelPassives(_o7552).OppressorParry
    if not _o7553 or not _o7553.inFlight or not tonumber(_o7553.targetX) then
      return nil
    end
    if _o7553.windowOpen and _o7553.pressResult == nil then
      local _o7554, _o7555 = pcall(_o7552.IsInBar, _o7552, _o7553.targetX, 0.059999999999999998)
      if _o7554 and _o7555 then
        _o7553.pressResult = true
      end
    end
    return _o7553.targetX
  end
  local _o7556 = setmetatable({}, {__mode = "k"})
  function _o7064.GetBeamZones(_o7557, _o7558)
    local _o7559, _o7560, _o7561, _o7562 = typeof(_o7558.reel_bar) == "Instance" and _o7558.reel_bar, typeof(_o7558.reel) == "Instance" and _o7558.reel, {}
    if not _o7559 or not _o7560 then
      return _o7562, _o7561
    end
    local _o7563
    for _o7564, _o7565 in ipairs(_o7560:GetChildren()) do
      if _o7565:IsA("ImageLabel") and string.sub(_o7565.Name, 1, 11) == "BeamWarning" then
        _o7563 = _o7565.Image
        break
      end
    end
    for _o7566, _o7567 in ipairs(_o7559:GetChildren()) do
      if _o7567.Name == "beamZone" and _o7567:IsA("GuiObject") then
        local _o7568 = _o7567:FindFirstChild("Symbol")
        if _o7563 and _o7568 and _o7568:IsA("ImageLabel") then
          _o7556[_o7567] = _o7568.Image == _o7563
        end
        if _o7556[_o7567] then
          _o7562 = _o7567.Position.X.Scale
        else
          table.insert(_o7561, {Position = _o7567.Position.X.Scale, Width = _o7567.Size.X.Scale / 2})
        end
      end
    end
    return _o7562, _o7561
  end
  function _o7064.IsReelCursed(_o7569, _o7570)
    local _o7571 = typeof(_o7570.reel_bar) == "Instance" and _o7570.reel_bar
    local _o7572 = _o7571 and _o7571:FindFirstChild("shiningbar")
    local _o7573 = _o7572 and _o7572:FindFirstChild("Label")
    return _o7573 ~= nil and _o7573:IsA("TextLabel") and _o7573.Text == "Idol's Curse"
  end
  function _o7064.GetReelOverrideTarget(_o7574, _o7575)
    local _o7576 = _o7574:GetParryTarget(_o7575)
    if _o7576 then
      return _o7576
    end
    local _o7577 = _o7574:GetBeamZones(_o7575)
    if _o7577 then
      return _o7577
    end
    if _o7574:IsReelCursed(_o7575) then
      return _o7574:GetReelTarget(_o7575) > 0.5 and 0 or 1
    end
    return nil
  end
  _o7064.RhythmKeys = {[","] = "Comma", ["."] = "Period", ["\226\134\144"] = "Left", ["\226\134\145"] = "Up", ["\226\134\146"] = "Right", ["\226\134\147"] = "Down"}
  function _o7064.GetRhythmBoard(_o7578)
    for _o7579, _o7580 in ipairs(Utility:GetUserInterface():GetChildren()) do
      if string.sub(_o7580.Name, 1, 24) == "TranquilityRodRhythmGame" then
        local _o7581 = _o7580:FindFirstChild("RhythmGame")
        if _o7581 then
          return _o7581
        end
      end
    end
    return nil
  end
  function _o7064.GetRhythmKey(_o7582, _o7583)
    local _o7584 = _o7583 and _o7583:IsA("TextLabel") and (_o7582.RhythmKeys[_o7583.Text] or _o7583.Text)
    local _o7585, _o7586 = pcall(function()
      return Enum.KeyCode[_o7584]
    end)
    return _o7585 and _o7586 and _o7584 or nil
  end
  function _o7064.GetRhythmPresses(_o7587, _o7588, _o7589, _o7590)
    local _o7591, _o7592, _o7593 = _o7588:FindFirstChild("LaneContainer"), os.clock(), {}
    for _o7594 = 1, 4 do
      local _o7595 = _o7591 and _o7591:FindFirstChild("Lane" .. _o7594)
      local _o7596, _o7597 = _o7595 and _o7595:FindFirstChild("Receptor"), _o7587:GetRhythmKey(_o7588:FindFirstChild("KeyLabel" .. _o7594))
      for _o7598, _o7599 in ipairs(_o7596 and _o7597 and _o7595:GetChildren() or {}) do
        if (_o7599.Name == "Note" or _o7599.Name == "SpecialNote") and _o7599:IsA("GuiObject") and not _o7589.Done[_o7599] then
          local _o7600, _o7601 = _o7599.Position.Y.Scale, _o7589.Notes[_o7599]
          if not _o7601 then
            _o7589.Notes[_o7599] = {Y = _o7600, Time = _o7592}
          elseif _o7600 ~= _o7601.Y and _o7592 > _o7601.Time then
            local _o7602 = (_o7600 - _o7601.Y) / (_o7592 - _o7601.Time)
            _o7601.Speed = _o7601.Speed and _o7601.Speed + (_o7602 - _o7601.Speed) * 0.29999999999999999 or _o7602
            _o7601.Y, _o7601.Time = _o7600, _o7592
          end
          if _o7601 and _o7601.Speed and _o7601.Speed ~= 0 then
            local _o7603 = (_o7596.Position.Y.Scale - _o7600) / _o7601.Speed
            if _o7603 <= _o7590 then
              _o7589.Done[_o7599] = true
              if _o7603 >= -0.10000000000000001 then
                table.insert(_o7593, _o7597)
              end
            end
          end
        end
      end
    end
    for _o7604, _o7605 in ipairs({_o7589.Notes, _o7589.Done}) do
      for _o7606 in pairs(_o7605) do
        if not _o7606.Parent then
          _o7605[_o7606] = nil
        end
      end
    end
    return _o7593
  end
  function _o7064.GetBaitNames(_o7607)
    return _o7074(_o7607:GetLibraryModule("bait"))
  end
  function _o7064.GetBaitCount(_o7608, _o7609)
    local _o7610 = _o7608:GetStat("bait")
    local _o7611 = _o7610 and _o7610:FindFirstChild("bait_" .. tostring(_o7609))
    return _o7611 and _o7611.Value or 0
  end
  function _o7064.PickBait(_o7612, _o7613, _o7614, _o7615)
    local _o7616 = {}
    for _o7617, _o7618 in ipairs(_o7613) do
      if _o7618 ~= "None" and _o7612:GetBaitCount(_o7618) > 0 then
        table.insert(_o7616, _o7618)
      end
    end
    if #_o7616 == 0 or table.find(_o7616, _o7615) then
      return #_o7616 > 0 and _o7615 or nil
    end
    if _o7614 == "Random" then
      return _o7616[math.random(#_o7616)]
    end
    if _o7614 == "Highest Amount" or _o7614 == "Lowest Amount" then
      table.sort(_o7616, function(_o7619, _o7620)
        if _o7614 == "Highest Amount" then
          return _o7612:GetBaitCount(_o7619) > _o7612:GetBaitCount(_o7620)
        end
        return _o7612:GetBaitCount(_o7619) < _o7612:GetBaitCount(_o7620)
      end)
    end
    return _o7616[1]
  end
  function _o7064.EquipBait(_o7621, _o7622)
    local _o7623, _o7624 = _o7621:GetStat("bait"), _o7621:GetNet("RE/Bait/Equip")
    if not _o7624 or not _o7623 or _o7623.Value == _o7622 or _o7622 ~= "None" and _o7621:GetBaitCount(_o7622) <= 0 then
      return false
    end
    _o7624:FireServer(_o7622)
    return true
  end
  function _o7064.GetOwnedBoats(_o7625)
    local _o7626 = _o7625:GetPlayerData()
    local _o7627, _o7628 = _o7626 and _o7626:FindFirstChild("Boats"), {}
    for _o7629, _o7630 in ipairs(_o7627 and _o7627:GetChildren() or {}) do
      table.insert(_o7628, _o7630.Name)
    end
    table.sort(_o7628)
    return _o7628
  end
  function _o7064.GetMyBoat(_o7631)
    local _o7632 = Services.Workspace:FindFirstChild("active")
    local _o7633 = _o7632 and _o7632:FindFirstChild("boats")
    local _o7634 = _o7633 and _o7633:FindFirstChild(Utility:GetPlayer().Name)
    return _o7634 and _o7634:FindFirstChildWhichIsA("Model") or nil
  end
  function _o7064.SpawnBoat(_o7635, _o7636)
    local _o7637 = _o7635:GetNet("RF/Boats/Spawn")
    if not _o7637 then
      return false
    end
    local _o7638, _o7639 = pcall(_o7637.InvokeServer, _o7637, _o7636)
    return _o7638 and _o7639 == true
  end
  function _o7064.CloseShipwright(_o7640)
    local _o7641, _o7642 = _o7640:GetNet("RE/Boats/Close"), Utility:GetUserInterface():FindFirstChild("hud")
    local _o7643 = _o7642 and _o7642:FindFirstChild("safezone") and _o7642.safezone:FindFirstChild("shipwright")
    if _o7641 then
      _o7641:FireServer()
    end
    if _o7643 then
      _o7643.Visible = false
    end
  end
  function _o7064.GetBoatPhysics(_o7644)
    return _o7067(Services.ReplicatedStorage, "client", "legacyControllers", "BoatController", "BoatPhysics")
  end
  function _o7064.IsSeatedInBoat(_o7645, _o7646)
    local _o7647, _o7648 = _o7646 and _o7646:FindFirstChild("owner"), Utility:GetCharacterTimeout() and Utility:GetHumanoid()
    return _o7647 ~= nil and _o7648 ~= nil and _o7647.Occupant == _o7648
  end
  function _o7064.GetBoatMovers(_o7649, _o7650)
    local _o7651 = {}
    for _o7652, _o7653 in ipairs(_o7650 and _o7650:GetDescendants() or {}) do
      if _o7653:IsA("LinearVelocity") or _o7653:IsA("AlignOrientation") or _o7653:IsA("AngularVelocity") or _o7653:IsA("PlaneConstraint") or _o7653:IsA("BodyGyro") then
        if _o7653.Name ~= "NonomyBoatFly" and not _o7653:FindFirstAncestor("NonomyBoatFly") then
          table.insert(_o7651, _o7653)
        end
      end
    end
    return _o7651
  end
  function _o7064.SuspendBoat(_o7654, _o7655)
    local _o7656 = _o7654:GetBoatPhysics()
    if not _o7656 or not _o7655 then
      return nil
    end
    local _o7657, _o7658, _o7659 = rawget(_o7656, "Tick"), _o7656.Tick, {}
    for _o7660, _o7661 in ipairs(_o7654:GetBoatMovers(_o7655)) do
      if _o7661:IsA("BodyGyro") then
        _o7659[_o7661] = _o7661.MaxTorque
        _o7661.MaxTorque = Vector3.zero
      else
        _o7659[_o7661] = _o7661.Enabled
        _o7661.Enabled = false
      end
    end
    _o7656.Tick = function(_o7662, ...)
      if _o7662.currentBoat and _o7662.currentBoat.Instance == _o7655 then
        return
      end
      return _o7658(_o7662, ...)
    end
    return function()
      _o7656.Tick = _o7657
      for _o7663, _o7664 in pairs(_o7659) do
        if _o7663:IsA("BodyGyro") then
          _o7663.MaxTorque = _o7664
        else
          _o7663.Enabled = _o7664
        end
      end
    end
  end
  _o7064.OrbitAnimations = {"Circle", "Figure Eight", "Vertical Loop", "Spiral", "Bounce", "Wobble", "Tornado", "Halo", "Pendulum"}
  function _o7064.GetOrbitOffset(_o7665, _o7666, _o7667, _o7668, _o7669)
    local _o7670, _o7671 = math.cos(_o7667), math.sin(_o7667)
    if _o7666 == "Figure Eight" then
      return Vector3.new(_o7671 * _o7668, _o7669, _o7671 * _o7670 * _o7668)
    elseif _o7666 == "Vertical Loop" then
      return Vector3.new(_o7670 * _o7668, _o7669 + _o7668 + _o7671 * _o7668, 0)
    elseif _o7666 == "Spiral" then
      local _o7672 = _o7668 * (0.34999999999999998 + 0.65000000000000002 * (math.sin(_o7667 * 0.25) + 1) / 2)
      return Vector3.new(_o7670 * _o7672, _o7669 + math.sin(_o7667 * 0.5) * _o7668 * 0.5, _o7671 * _o7672)
    elseif _o7666 == "Bounce" then
      return Vector3.new(_o7670 * _o7668, _o7669 + math.abs(math.sin(_o7667 * 3)) * _o7668 * 0.59999999999999998, _o7671 * _o7668)
    elseif _o7666 == "Wobble" then
      local _o7673 = _o7668 + math.sin(_o7667 * 4) * _o7668 * 0.25
      return Vector3.new(_o7670 * _o7673, _o7669 + math.sin(_o7667 * 2) * 3, _o7671 * _o7673)
    elseif _o7666 == "Tornado" then
      local _o7674 = _o7667 * 0.14999999999999999 % 2
      local _o7675 = _o7674 > 1 and 2 - _o7674 or _o7674
      local _o7676 = _o7668 * (0.29999999999999999 + _o7675)
      return Vector3.new(math.cos(_o7667 * 2) * _o7676, _o7669 + _o7675 * _o7668 * 1.5, math.sin(_o7667 * 2) * _o7676)
    elseif _o7666 == "Halo" then
      return Vector3.new(_o7670 * _o7668 * 0.59999999999999998, _o7669 + 12, _o7671 * _o7668 * 0.59999999999999998)
    elseif _o7666 == "Pendulum" then
      local _o7677 = math.sin(_o7667) * math.rad(70)
      return Vector3.new(math.sin(_o7677) * _o7668, _o7669 + _o7668 - math.cos(_o7677) * _o7668, 0)
    end
    return Vector3.new(_o7670 * _o7668, _o7669, _o7671 * _o7668)
  end
  function _o7064.GetOrbitTilt(_o7678, _o7679, _o7680)
    if _o7679 == "Wobble" then
      return CFrame.Angles(math.sin(_o7680 * 4) * 0.34999999999999998, 0, math.cos(_o7680 * 4) * 0.34999999999999998)
    elseif _o7679 == "Tornado" then
      return CFrame.Angles(0, _o7680 * 3, 0)
    end
    return CFrame.identity
  end
  function _o7064.MoveBoatTo(_o7681, _o7682, _o7683)
    local _o7684 = _o7682 and _o7682:FindFirstChild("Base")
    if not _o7684 then
      return false
    end
    _o7684.AssemblyLinearVelocity = Vector3.zero
    _o7684.AssemblyAngularVelocity = Vector3.zero
    _o7684.CFrame = CFrame.new(_o7683.X, _o7684.Position.Y, _o7683.Z) * _o7684.CFrame.Rotation
    return true
  end
  function _o7064.StripBoatDrive(_o7685, _o7686)
    local _o7687 = _o7686 and _o7686:FindFirstChild("Base")
    if not _o7687 then
      return nil
    end
    local _o7688 = _o7686:FindFirstChild("PlanePart")
    if _o7688 then
      _o7688:Destroy()
    end
    for _o7689, _o7690 in ipairs(_o7685.BoatDriveConstraints) do
      local _o7691 = _o7687:FindFirstChild(_o7690)
      if _o7691 then
        _o7691:Destroy()
      end
    end
    return _o7687
  end
  function _o7064.GetEnchantNames(_o7692)
    local _o7693 = _o7067(Services.ReplicatedStorage, "shared", "modules", "library", "rods", "enchants")
    return _o7074(_o7693 and _o7693.Enchants)
  end
  function _o7064.GetRelicNames(_o7694)
    local _o7695, _o7696 = _o7694:GetLibraryModule("fish"), {}
    for _o7697, _o7698 in pairs(_o7695 or {}) do
      if typeof(_o7698) == "table" and _o7698.RelicGroup and _o7698.RelicGroup ~= "Admin" then
        table.insert(_o7696, _o7697)
      end
    end
    table.sort(_o7696)
    return _o7696
  end
  function _o7064.GetMutationNames(_o7699)
    local _o7700 = _o7067(Services.ReplicatedStorage, "shared", "modules", "fishing", "mutations")
    local _o7701 = _o7074(_o7700 and _o7700.Mutations)
    table.insert(_o7701, 1, "Sparkling")
    table.insert(_o7701, 1, "Shiny")
    return _o7701
  end
  function _o7064.GetRarityNames(_o7702)
    local _o7703, _o7704 = _o7702:GetLibraryModule("rarities"), {}
    for _o7705, _o7706 in ipairs(_o7703 and _o7703.OrderedRarityNames or {}) do
      table.insert(_o7704, tostring(_o7706))
    end
    return _o7704
  end
  function _o7064.GetFishRarity(_o7707, _o7708)
    local _o7709 = _o7707:GetLibraryModule("fish")
    local _o7710 = _o7709 and _o7709[_o7708]
    return typeof(_o7710) == "table" and _o7710.Rarity or nil
  end
  function _o7064.GetLocations(_o7711)
    return _o7711.Locations
  end
  function _o7064.ResolveDestination(_o7712, _o7713, _o7714)
    local _o7715 = _o7712:GetLocationCFrame(_o7713, _o7714)
    return _o7715 and {CFrame = _o7715} or nil
  end
  function _o7064.SetLocation(_o7716, _o7717, _o7718, _o7719)
    local _o7720 = _o7716:GetLocations()[_o7717]
    if not _o7720 or typeof(_o7719) ~= "Vector3" then
      return false
    end
    _o7720[_o7718] = _o7719 - (_o7716.LocationOffsets[_o7717] or Vector3.zero)
    return true
  end
  function _o7064.EncodeLocations(_o7721, _o7722)
    local _o7723, _o7724 = _o7721:GetLocations()[_o7722], {}
    for _o7725, _o7726 in ipairs(_o7065[_o7722] or {}) do
      local _o7727 = {}
      for _o7728, _o7729 in ipairs(_o7726) do
        local _o7730 = _o7723[_o7729[1]]
        table.insert(_o7727, string.format("\t\t{%q, Vector3.new(%s, %s, %s)},", _o7729[1], math.round(_o7730.X * 10) / 10, math.round(_o7730.Y * 10) / 10, math.round(_o7730.Z * 10) / 10))
      end
      table.insert(_o7724, "\t{\n" .. table.concat(_o7727, "\n") .. "\n\t},")
    end
    return string.format("FischMemory.%s = {\n%s\n}", _o7722, table.concat(_o7724, "\n\n"))
  end
  function _o7064.GetLocationNames(_o7731, _o7732)
    local _o7733 = {}
    for _o7734, _o7735 in ipairs(_o7065[_o7732] or {}) do
      for _o7736, _o7737 in ipairs(_o7735) do
        table.insert(_o7733, _o7737[1])
      end
    end
    return _o7733
  end
  function _o7064.GetPoolZoneData(_o7738, _o7739)
    local _o7740 = _o7067(Services.ReplicatedStorage, "shared", "modules", "library", "fish", "zones")
    if typeof(_o7740) ~= "table" or typeof(_o7739) ~= "string" then
      return nil
    end
    if typeof(_o7740[_o7739]) == "table" then
      return _o7739, _o7740[_o7739]
    end
    for _o7741, _o7742 in pairs(_o7740) do
      if typeof(_o7742) == "table" and _o7742.DisplayName == _o7739 then
        return _o7741, _o7742
      end
    end
    return nil
  end
  function _o7064.GetFishPoolNames(_o7743)
    local _o7744 = {}
    for _o7745, _o7746 in ipairs(_o7743:GetLocationNames("Islands")) do
      if _o7743:GetPoolZoneData(_o7746) then
        table.insert(_o7744, _o7746)
      end
    end
    return _o7744
  end
  function _o7064.GetPoolRod(_o7747, _o7748, _o7749)
    local _o7750, _o7751, _o7752 = _o7747:GetOwnedRods(), _o7748 and _o7748.ExclusiveRods and _o7748.ExclusiveRods.AllowedRods, _o7748 and _o7748.RequiredDurability or 0
    if typeof(_o7751) == "table" then
      for _o7753, _o7754 in ipairs(_o7751) do
        if table.find(_o7750, _o7754) then
          return _o7754
        end
      end
      return nil, "needs the " .. table.concat(_o7751, " or ") .. "."
    end
    if _o7752 <= 0 then
      return _o7749 or _o7750[1]
    end
    local _o7755 = _o7747:GetLibraryModule("rods") or {}
    local function _o7757(_o7756)
      return _o7755[_o7756] and _o7755[_o7756].Durability or 0
    end
    if _o7749 and _o7757(_o7749) >= _o7752 then
      return _o7749
    end
    for _o7758, _o7759 in ipairs(_o7750) do
      if _o7757(_o7759) >= _o7752 then
        return _o7759
      end
    end
    return nil, "needs a rod with " .. _o7752 .. " durability."
  end
  function _o7064.GetPoolParts(_o7760, _o7761, _o7762, _o7763)
    local _o7764 = Services.Workspace:FindFirstChild("zones")
    local _o7765, _o7766 = _o7764 and _o7764:FindFirstChild("fishing"), {}
    for _o7767, _o7768 in ipairs(_o7765 and _o7765:GetChildren() or {}) do
      if _o7768:IsA("BasePart") and _o7768.Name == _o7761 and (_o7768.Position - _o7762).Magnitude < _o7763 then
        table.insert(_o7766, _o7768)
      end
    end
    table.sort(_o7766, function(_o7769, _o7770)
      return _o7769.Size.X * _o7769.Size.Z < _o7770.Size.X * _o7770.Size.Z
    end)
    return _o7766
  end
  function _o7064.GetPoolStand(_o7771, _o7772, _o7773)
    local _o7774, _o7775 = RaycastParams.new(), _o7772.Size / 2
    local _o7776 = _o7772.Position.Y + _o7775.Y
    _o7774.FilterType = Enum.RaycastFilterType.Exclude
    _o7774.FilterDescendantsInstances = {Services.Workspace.zones, Services.Workspace.active, _o7773}
    _o7774.IgnoreWater = true
    local _o7777 = RaycastParams.new()
    _o7777.FilterType = Enum.RaycastFilterType.Include
    _o7777.FilterDescendantsInstances = {Services.Workspace.Terrain}
    for _o7778 = 2, 30, 2 do
      for _o7779, _o7780 in ipairs({Vector3.new(1, 0, 0), Vector3.new(-1, 0, 0), Vector3.new(0, 0, 1), Vector3.new(0, 0, -1)}) do
        local _o7781, _o7782 = _o7780.X ~= 0 and _o7775.Z or _o7775.X, _o7780.X ~= 0 and _o7775.X or _o7775.Z
        local _o7783 = math.max(_o7781 / 8, 2)
        for _o7784 = 0, math.floor(_o7781 / _o7783) * 2 do
          local _o7785 = math.ceil(_o7784 / 2) * _o7783 * (_o7784 % 2 == 0 and 1 or -1)
          local _o7786 = _o7780.X ~= 0 and Vector3.new(0, 0, _o7785) or Vector3.new(_o7785, 0, 0)
          local _o7787 = _o7772.CFrame:PointToWorldSpace(_o7780 * (_o7782 + _o7778) + _o7786)
          local _o7788 = Services.Workspace:Raycast(Vector3.new(_o7787.X, _o7776 + 20, _o7787.Z), Vector3.new(0, -40, 0), _o7774)
          if _o7788 and _o7788.Normal.Y > 0.69999999999999996 and _o7788.Position.Y > _o7776 - 1 and _o7788.Position.Y < _o7776 + 8 and not Services.Workspace:Raycast(_o7788.Position + Vector3.new(0, 0.5, 0), Vector3.new(0, 6, 0), _o7774) then
            local _o7789 = math.max(_o7781 - 3, 0)
            local _o7790, _o7791 = _o7772.CFrame:PointToWorldSpace(_o7780 * math.max(_o7782 - 3, 0) + _o7786:Max(Vector3.new(-_o7789, 0, -_o7789)):Min(Vector3.new(_o7789, 0, _o7789))), _o7788.Position + Vector3.new(0, 2.5, 0)
            local _o7792 = Services.Workspace:Raycast(Vector3.new(_o7790.X, _o7776 + 3, _o7790.Z), Vector3.new(0, -10, 0), _o7777)
            if _o7792 and _o7792.Material == Enum.Material.Water and not Services.Workspace:Raycast(_o7791, Vector3.new(_o7790.X, _o7791.Y, _o7790.Z) - _o7791, _o7774) then
              return _o7788.Position + Vector3.new(0, 3, 0), Vector3.new(_o7790.X, _o7776, _o7790.Z)
            end
          end
        end
      end
    end
    return nil
  end
  function _o7064.GetShallowStand(_o7793, _o7794, _o7795)
    local _o7796, _o7797 = RaycastParams.new(), _o7794.Position.Y + _o7794.Size.Y / 2
    _o7796.FilterType = Enum.RaycastFilterType.Exclude
    _o7796.FilterDescendantsInstances = {Services.Workspace.zones, Services.Workspace.active, _o7795}
    _o7796.IgnoreWater = true
    local _o7798 = Services.Workspace:Raycast(Vector3.new(_o7794.Position.X, _o7797 + 3, _o7794.Position.Z), Vector3.new(0, -10, 0), _o7796)
    if _o7798 and _o7798.Normal.Y > 0.69999999999999996 and _o7798.Position.Y >= _o7797 - 4 then
      return _o7798.Position + Vector3.new(0, 3, 0)
    end
    return nil
  end
  function _o7064.GetShopNames(_o7799)
    local _o7800 = _o7799:GetLocationNames("Items")
    for _o7801, _o7802 in ipairs(_o7799:GetLocationNames("Totems")) do
      table.insert(_o7800, _o7802)
    end
    return _o7800
  end
  function _o7064.GetLocationCFrame(_o7803, _o7804, _o7805)
    local _o7806 = _o7803:GetLocations()[_o7804]
    _o7806 = _o7806 and _o7806[_o7805]
    return _o7806 and CFrame.new(_o7806 + (_o7803.LocationOffsets[_o7804] or Vector3.zero)) or nil
  end
  function _o7064.FindNPC(_o7807, _o7808)
    local _o7809 = Services.Workspace:FindFirstChild("world")
    local _o7810 = _o7809 and _o7809:FindFirstChild("npcs")
    local _o7811 = _o7810 and _o7810:FindFirstChild(_o7808, true)
    for _o7812, _o7813 in ipairs(_o7811 and {} or Services.Workspace:GetChildren()) do
      if _o7813:IsA("Folder") and string.find(string.lower(_o7813.Name), "npc", 1, true) then
        _o7811 = _o7813:FindFirstChild(_o7808, true)
        if _o7811 then
          break
        end
      end
    end
    return _o7811
  end
  function _o7064.StreamTo(_o7814, _o7815)
    task.spawn(pcall, Utility:GetPlayer().RequestStreamAroundAsync, Utility:GetPlayer(), _o7815, 5)
  end
  function _o7064.WaitForNPC(_o7816, _o7817, _o7818)
    local _o7819, _o7820 = _o7816:FindNPC(_o7817), _o7816:GetLocationCFrame("NPCs", _o7817)
    if _o7819 or not _o7820 then
      return _o7819
    end
    _o7816:TeleportTo(_o7820, "Instant", 0)
    local _o7821 = os.clock()
    repeat
      task.wait(0.10000000000000001)
      _o7819 = _o7816:FindNPC(_o7817)
    until _o7819 or os.clock() - _o7821 > _o7818
    return _o7819
  end
  function _o7064.PressPrompt(_o7822, _o7823)
    if not _o7823 then
      return false
    end
    if not Services.ProximityPromptService.Enabled or not _o7823.Enabled then
      Services.ProximityPromptService.Enabled = true
      _o7823.Enabled = true
      task.wait(0.29999999999999999)
    end
    local _o7824 = false
    local _o7825, _o7826 = _o7823.Triggered:Connect(function()
      _o7824 = true
    end), pcall(function()
        _o7823:InputHoldBegin()
        task.wait(_o7823.HoldDuration + 0.050000000000000003)
        _o7823:InputHoldEnd()
      end)
    task.wait(0.20000000000000001)
    _o7825:Disconnect()
    if not _o7824 and fireproximityprompt then
      _o7826 = pcall(fireproximityprompt, _o7823)
    end
    return _o7826
  end
  function _o7064.TeleportTo(_o7827, _o7828, _o7829, _o7830)
    local _o7831 = Utility:GetHumanoidRootPart()
    if not _o7831 or typeof(_o7828) ~= "CFrame" then
      return false
    end
    _o7827:StreamTo(_o7828.Position)
    if _o7829 == "Tween" then
      local _o7832 = Services.TweenService:Create(_o7831, TweenInfo.new((_o7831.Position - _o7828.Position).Magnitude / math.max(_o7830, 1), Enum.EasingStyle.Linear), {CFrame = _o7828})
      _o7832:Play()
      _o7832.Completed:Wait()
    else
      _o7831.CFrame = _o7828
    end
    return true
  end
  function _o7064.FindDialogChoice(_o7833, _o7834, _o7835)
    local _o7836 = string.lower(_o7835)
    for _o7837, _o7838 in ipairs(_o7834 and _o7834.dialog or {}) do
      for _o7839, _o7840 in pairs(_o7838.choices or {}) do
        if _o7840.text and string.find(string.lower(_o7840.text), _o7836, 1, true) then
          return _o7838.nodeIndex or _o7837, _o7839, _o7840
        end
      end
    end
    return nil
  end
  function _o7064.TalkAndChoose(_o7841, _o7842, _o7843, _o7844, _o7845)
    local _o7846, _o7847, _o7848 = Utility:GetHumanoidRootPart(), _o7841:GetEvent("dialogstart"), _o7841:GetNet("RF/DialogInteract")
    if not _o7846 or not _o7847 or not _o7848 then
      return false, "Missing character or dialog remotes"
    end
    local _o7849, _o7850 = _o7846.CFrame, _o7841:WaitForNPC(_o7842, _o7844)
    local _o7851 = _o7850 and _o7850:FindFirstChildWhichIsA("ProximityPrompt", true)
    if not _o7851 then
      if _o7845 then
        _o7846.CFrame = _o7849
      end
      return false, _o7842 .. " could not be found"
    end
    local _o7852, _o7853
    local _o7857 = _o7847.OnClientEvent:Connect(function(_o7854, _o7855, _o7856)
      if _o7854 and _o7854.npc and _o7854.npc.Name == _o7842 then
        _o7853 = _o7854
        _o7852 = _o7856
      end
    end)
    Services.ProximityPromptService.Enabled = true
    _o7851.Enabled = true
    _o7846.CFrame = _o7850:GetPivot() * CFrame.new(0, 0, -4)
    task.wait(0.29999999999999999)
    local _o7858 = os.clock()
    repeat
      _o7841:PressPrompt(_o7851)
      local _o7859 = os.clock()
      repeat
        task.wait(0.10000000000000001)
      until _o7852 or os.clock() - _o7859 > 1
    until _o7852 or os.clock() - _o7858 > _o7844
    _o7857:Disconnect()
    if not _o7852 then
      Services.ProximityPromptService.Enabled = true
      if _o7845 then
        _o7846.CFrame = _o7849
      end
      return false, _o7842 .. " did not respond"
    end
    local _o7860, _o7861, _o7862 = typeof(_o7843) == "table" and _o7843 or {_o7843}, false
    task.wait(0.40000000000000002 + math.random() * 0.40000000000000002)
    for _o7863, _o7864 in ipairs(_o7860) do
      local _o7865, _o7866, _o7867 = _o7841:FindDialogChoice(_o7852, _o7864)
      if not _o7865 then
        Services.ProximityPromptService.Enabled = true
        if _o7845 then
          _o7846.CFrame = _o7849
        end
        return false, _o7842 .. " has no \"" .. _o7864 .. "\" option"
      end
      if typeof(_o7867.run) == "Instance" and _o7867.run:IsA("RemoteFunction") then
        _o7861, _o7862 = pcall(_o7867.run.InvokeServer, _o7867.run, _o7853)
      elseif _o7867.callback then
        _o7861, _o7862 = pcall(_o7848.InvokeServer, _o7848, _o7865, _o7866)
      else
        _o7861, _o7862 = true, nil
      end
      if not _o7861 or _o7862 == false then
        break
      end
      if _o7863 < #_o7860 then
        task.wait(0.5 + math.random() * 0.40000000000000002)
      end
    end
    Services.ProximityPromptService.Enabled = true
    if _o7845 then
      _o7846.CFrame = _o7849
    end
    return _o7861 and _o7862 ~= false, typeof(_o7862) == "string" and _o7862 or nil
  end
  function _o7064.PurchaseItem(_o7868, _o7869, _o7870)
    local _o7871 = _o7868.Locations.Items[_o7869] or _o7868.Locations.Totems[_o7869]
    if _o7871 then
      _o7868:StreamTo(_o7871)
    end
    local _o7872 = Services.Workspace:FindFirstChild("world")
    local _o7873, _o7874, _o7875 = _o7872 and _o7872:FindFirstChild("interactables"), os.clock(), nil
    repeat
      _o7875 = _o7873 and _o7873:FindFirstChild(_o7869)
      if not _o7875 and _o7871 then
        task.wait(0.20000000000000001)
      end
    until _o7875 or not _o7871 or os.clock() - _o7874 > 3
    if _o7871 and not _o7875 then
      return false
    end
    local _o7876, _o7877 = _o7875 and _o7875:FindFirstChildWhichIsA("ProximityPrompt", true), Utility:GetPlayer().PlayerGui:FindFirstChild("over")
    if not _o7876 or not _o7877 then
      return false
    end
    _o7868:PressPrompt(_o7876)
    local _o7878 = _o7877:WaitForChild("prompt", 3)
    local _o7879 = _o7878 and _o7878:FindFirstChild("confirm")
    if not _o7879 then
      return false
    end
    if _o7878:FindFirstChild("amount") and _o7878.amount.Visible then
      _o7878.amount.Text = tostring(_o7870)
      task.wait()
    end
    for _o7880, _o7881 in ipairs(getconnections(_o7879.Activated)) do
      if _o7881.Function then
        Utility:SecureCallFunction(_o7881.Function)
      end
    end
    return true
  end
  function _o7064.OfferRelic(_o7882, _o7883)
    local _o7884 = _o7882:GetNet("RF/EnchantAltar/Interact")
    if not _o7884 then
      return false
    end
    local _o7885, _o7886, _o7887 = pcall(_o7884.InvokeServer, _o7884, _o7883)
    return _o7885 and _o7886 ~= nil and _o7886 ~= false, _o7887
  end
  function _o7064.GetInventory(_o7888)
    local _o7889 = _o7067(Services.ReplicatedStorage, "client", "legacyControllers", "DataController")
    local _o7890, _o7891 = pcall(function()
      return _o7889.InventoryReplicator:Index({"Inventory"})
    end)
    return _o7890 and _o7891 or {}
  end
  function _o7064.GetInventoryKey(_o7892, _o7893)
    for _o7894, _o7895 in pairs(_o7892:GetInventory()) do
      if typeof(_o7895) == "table" and _o7895.name == _o7893 then
        return _o7894
      end
    end
    return nil
  end
  function _o7064.GetOwnedCrates(_o7896)
    local _o7897, _o7898 = _o7896:GetLibraryModule("fish"), {}
    for _o7899, _o7900 in pairs(_o7896:GetInventory()) do
      local _o7901, _o7902 = typeof(_o7900) == "table" and _o7897 and _o7897[_o7900.name], typeof(_o7900) == "table" and _o7900.sub or {}
      if typeof(_o7901) == "table" and _o7901.IsCrate and not _o7902.Favourited then
        local _o7903 = _o7898[_o7900.name] or {Key = _o7899, Count = 0, Entries = 0}
        _o7903.Count = _o7903.Count + (_o7902.Stack or 1)
        _o7903.Entries = _o7903.Entries + 1
        _o7898[_o7900.name] = _o7903
      end
    end
    return _o7898
  end
  function _o7064.EquipInventoryItem(_o7904, _o7905)
    local _o7906 = _o7904:GetNet("RE/Backpack/Equip")
    if _o7906 then
      _o7906:FireServer(_o7905)
    end
  end
  function _o7064.FindBackpackTool(_o7907, _o7908)
    return Utility:GetUserBackpack():FindFirstChild(_o7908) or Utility:GetCharacterTimeout() and Utility:GetCharacterTimeout():FindFirstChild(_o7908) or nil
  end
  function _o7064.GetTreasureMap(_o7909, _o7910)
    local _o7911 = _o7910 and _o7910.Name == "Treasure Map" and _o7910:FindFirstChild("link")
    local _o7912 = _o7911 and _o7909:GetItemData(_o7910)
    return _o7911 and {Tool = _o7910, Link = _o7911.Value, Data = _o7912 and _o7912.sub or {}} or nil
  end
  function _o7064.GetTreasureMaps(_o7913, _o7914)
    local _o7915 = {}
    for _o7916, _o7917 in ipairs(Utility:GetUserBackpack():GetChildren()) do
      local _o7918 = _o7913:GetTreasureMap(_o7917)
      if _o7918 and _o7918.Data.Repaired == true == _o7914 then
        table.insert(_o7915, _o7918)
      end
    end
    return _o7915
  end
  function _o7064.FindTreasureChest(_o7919, _o7920)
    local _o7921 = Services.Workspace:FindFirstChild("world")
    local _o7922 = _o7921 and _o7921:FindFirstChild("chests")
    for _o7923, _o7924 in ipairs(_o7922 and _o7922:GetChildren() or {}) do
      if _o7924:GetAttribute("id") == _o7920 then
        return _o7924
      end
    end
    return nil
  end
  function _o7064.RepairTreasureMap(_o7925, _o7926)
    local _o7927 = Utility:GetCharacterTimeout() and Utility:GetHumanoid()
    if not _o7927 or not _o7926.Parent then
      return false
    end
    _o7927:EquipTool(_o7926)
    task.wait(0.20000000000000001)
    return _o7925:TalkAndChoose("Jack Marrow", "reveal this map", 8, false)
  end
  function _o7064.ClaimTreasureChest(_o7928, _o7929, _o7930)
    local _o7931, _o7932 = Utility:GetHumanoidRootPart(), _o7929 and _o7929:FindFirstChildWhichIsA("ProximityPrompt", true)
    if not _o7931 or not _o7932 or not _o7929:IsA("BasePart") then
      return false
    end
    local _o7933 = os.clock()
    repeat
      _o7931.CFrame = _o7929.CFrame + Vector3.new(0, 3, 0)
      _o7928:PressPrompt(_o7932)
      task.wait(0.20000000000000001)
    until not _o7929:IsDescendantOf(Services.Workspace) or os.clock() - _o7933 > _o7930
    return not _o7929:IsDescendantOf(Services.Workspace)
  end
  function _o7064.IsFishing(_o7934)
    local _o7935 = _o7934:GetRodState(_o7934:GetRodInHand())
    return _o7934:GetShakeUI() ~= nil or _o7934:GetActiveReel() ~= nil or _o7935 ~= nil and _o7935 >= 4 and _o7935 <= 8
  end
  function _o7064.IsHooked(_o7936)
    return _o7936:GetShakeUI() ~= nil or _o7936:GetActiveReel() ~= nil
  end
  function _o7064.ReelIn(_o7937)
    local _o7938 = _o7937:GetRodInHand()
    local _o7939 = _o7937:GetRodState(_o7938)
    if _o7937:IsCasted(_o7938) or _o7939 and _o7939 >= 4 then
      _o7937:ResetRod()
    end
  end
  function _o7064.GetMatchingEvents(_o7940, _o7941, _o7942)
    local _o7943, _o7944 = string.lower(_o7941 .. " " .. _o7942), {}
    for _o7945, _o7946 in ipairs(_o7940.EventNames) do
      if _o7946 ~= "Other Events" and string.find(_o7943, string.lower(_o7946), 1, true) then
        table.insert(_o7944, _o7946)
      end
    end
    if #_o7944 == 0 then
      table.insert(_o7944, "Other Events")
    end
    return _o7944
  end
  function _o7064.GetWorldValue(_o7947, _o7948)
    local _o7949 = Services.ReplicatedStorage:FindFirstChild("world")
    local _o7950 = _o7949 and _o7949:FindFirstChild(_o7948)
    return _o7950
  end
  _o7064.MockName = "NonomyMock"
  _o7064.ServerPassives = {"Acidgrinder", "ApollosSunshotClient", "Comet_ShootingStars", "Dead Man's Rod", "Doomsekkar", "EldritchCurseClient", "Fruitline", "GaryGator_Bites", "GiddyGhostTaming", "GiddyGhost_GiddyScare", "HarpoonGunConversion", "MetronomeBuff", "Miso_Hungry", "Mosswaddler_Distraction", "MysteryBox", "OllieOtter_Attack", "OllieOtter_Treasure", "PenguinPal_Freezing", "QuickModeSwap", "SelectiveFishClient", "SillySeal_ClientFishBite", "SkolopendraBehavior", "SpearConversion", "StarcallerCryClient", "Starline Caster", "Steampunk_Indicator", "Tranquility Rod", "WitchKitty_TricksterSpirit"}
  local _o7951 = {}
  function _o7064.IsPassiveClientOnly(_o7952, _o7953)
    local _o7954 = string.split(tostring(_o7953), "//")[1]
    if table.find(_o7952.ServerPassives, _o7954) then
      return false
    end
    if _o7951[_o7954] == nil then
      local _o7955 = Services.ReplicatedStorage:FindFirstChild("shared") and Services.ReplicatedStorage.shared:FindFirstChild("modules")
      local _o7956 = _o7955 and _o7955:FindFirstChild("LocalPassive")
      local _o7957, _o7958, _o7959 = _o7956 and _o7956:FindFirstChild(_o7954), false
      if _o7957 and typeof(decompile) == "function" then
        _o7958, _o7959 = pcall(decompile, _o7957)
      end
      _o7951[_o7954] = _o7958 and typeof(_o7959) == "string" and #_o7959 > 0 and not string.find(_o7959, "FireServer", 1, true) and not string.find(_o7959, "InvokeServer", 1, true)
    end
    return _o7951[_o7954]
  end
  function _o7064.FilterMockPassives(_o7960, _o7961)
    local _o7962, _o7963 = {}, {}
    for _o7964, _o7965 in pairs(typeof(_o7961) == "table" and _o7961 or {}) do
      if _o7960:IsPassiveClientOnly(_o7964) then
        _o7962[_o7964] = _o7965
      else
        table.insert(_o7963, string.split(tostring(_o7964), "//")[1])
      end
    end
    table.sort(_o7963)
    return _o7962, _o7963
  end
  function _o7064.GetMockRodNames(_o7966)
    local _o7967, _o7968 = _o7966:GetLibraryModule("rods"), {}
    for _o7969, _o7970 in pairs(_o7967 or {}) do
      if typeof(_o7970) == "table" and typeof(_o7970.Control) == "number" then
        table.insert(_o7968, _o7969)
      end
    end
    table.sort(_o7968)
    return _o7968
  end
  function _o7064.GetMockFishNames(_o7971)
    local _o7972, _o7973 = _o7971:GetLibraryModule("fish"), {}
    for _o7974, _o7975 in pairs(_o7972 or {}) do
      if typeof(_o7975) == "table" and _o7975.Rarity and not _o7975.IsCrate and not _o7975.RelicGroup then
        table.insert(_o7973, _o7974)
      end
    end
    table.sort(_o7973)
    return _o7973
  end
  function _o7064.GetReelStyles(_o7976)
    local _o7977 = Services.ReplicatedStorage:FindFirstChild("resources")
    local _o7978 = _o7977 and _o7977:FindFirstChild("replicated") and _o7977.replicated:FindFirstChild("fishing")
    local _o7979, _o7980 = _o7978 and _o7978:FindFirstChild("customreels"), {}
    for _o7981, _o7982 in ipairs(_o7979 and _o7979:GetChildren() or {}) do
      table.insert(_o7980, _o7982.Name)
    end
    table.sort(_o7980)
    table.insert(_o7980, 1, "Rod Default")
    return _o7980
  end
  function _o7064.ResolveReelStyle(_o7983, _o7984, _o7985)
    if _o7985 ~= "Rod Default" then
      return _o7985
    end
    local _o7986 = string.lower(string.gsub(tostring(_o7984), "[^%w]", ""))
    return table.find(_o7983:GetReelStyles(), _o7986) and _o7986 or "default"
  end
  function _o7064.BuildMockReel(_o7987, _o7988, _o7989, _o7990)
    _o7990 = _o7987:ResolveReelStyle(_o7988, _o7990)
    local _o7991, _o7992 = (_o7987:GetLibraryModule("rods") or {})[_o7988], (_o7987:GetLibraryModule("fish") or {})[_o7989]
    if typeof(_o7991) ~= "table" or typeof(_o7992) ~= "table" then
      return nil, "Pick a rod and a fish first."
    end
    local _o7993, _o7994 = _o7987:FilterMockPassives(_o7992.ClientFishingPassives)
    if #_o7994 > 0 then
      return nil, _o7989 .. " uses server passives (" .. table.concat(_o7994, ", ") .. "), pick another fish."
    end
    local _o7995, _o7996 = _o7987:FilterMockPassives(_o7991.ClientFishingPassives)
    return {mock = _o7987.MockName, fish = {Name = _o7989, Shiny = false, Sparkling = false}, stats = {Control = _o7991.Control or 0, Resilience = _o7991.Resilience or 0, StartingProgress = 20, ProgressSpeed = 0, TrueProgressSpeed = 0, ForcedProgressSpeed = 0}, rod = _o7988, seed = math.random(1, 2147483646), cast_power = 100, reel_name = _o7990, data = {InjectedPassives = _o7995, OnlyPassiveSources = {"FishBehavior." .. _o7987.MockName, "ServerInjected." .. _o7987.MockName}}}, _o7996
  end
  function _o7064.RestoreReelHud(_o7997)
    local _o7998, _o7999 = _o7067(Services.ReplicatedStorage, "client", "legacyControllers", "ReelController"), Utility:GetPlayer():FindFirstChildOfClass("PlayerGui")
    if not _o7999 or _o7998 and _o7998.ActiveReel then
      return
    end
    local _o8000, _o8001 = _o7999:FindFirstChild("hud"), _o7999:FindFirstChild("backpack")
    if _o8000 then
      _o8000.Enabled = true
      if _o8000:FindFirstChild("deviceinset") then
        _o8000.deviceinset.Enabled = true
      end
    end
    if _o8001 then
      _o8001.Enabled = true
    end
  end
  function _o7064.StartMockReel(_o8002, _o8003)
    local _o8004 = _o7067(Services.ReplicatedStorage, "client", "legacyControllers", "ReelController")
    if not _o8004 or _o8004.ActiveReel or typeof(_o8003) ~= "table" or _o8003.mock ~= _o8002.MockName then
      return nil
    end
    local _o8005, _o8006, _o8007, _o8008 = Utility:GetPlayer():FindFirstChildOfClass("PlayerGui"), {}, nil, nil
    for _o8009, _o8010 in ipairs(_o8005 and _o8005:GetChildren() or {}) do
      _o8006[_o8010] = true
    end
    task.spawn(function()
      if typeof(setthreadidentity) == "function" then
        setthreadidentity(2)
      end
      _o8007, _o8008 = pcall(_o8004.StartReel, _o8003)
    end)
    local _o8011 = os.clock()
    while _o8007 == nil and os.clock() - _o8011 < 5 do
      task.wait()
    end
    if not _o8007 or typeof(_o8008) ~= "table" or not _o8008.reel then
      for _o8012, _o8013 in ipairs(_o8005 and _o8005:GetChildren() or {}) do
        if not _o8006[_o8013] and _o8013.Name == "reel" then
          _o8013:Destroy()
        end
      end
      _o8002:RestoreReelHud()
      return nil
    end
    local _o8014 = _o7067(Services.ReplicatedStorage, "shared", "modules", "LocalPassive")
    pcall(function()
      _o8014:GetSource("FishBehavior." .. _o8002.MockName):SetActivePassives({}, true)
      _o8014:GetSource("ServerInjected." .. _o8002.MockName):SetActivePassives({}, true)
    end)
    _o8008.active = true
    _o8008.ready = true
    pcall(function()
      _o8008.OnReady:Fire()
    end)
    return _o8008
  end
  function _o7064.DestroyMockReel(_o8015, _o8016)
    if typeof(_o8016) == "table" and _o8016.mock == _o8015.MockName then
      local _o8017 = _o8016.reel
      pcall(_o8016.Destroy, _o8016)
      if typeof(_o8017) == "Instance" then
        _o8017:Destroy()
      end
    end
    _o8015:RestoreReelHud()
  end
  local _o8018 = {}
  function _o7064.IsPassiveOverrideSafe(_o8019, _o8020)
    local _o8021 = string.split(tostring(_o8020), "//")[1]
    if not _o8019:IsPassiveClientOnly(_o8021) then
      return false
    end
    if _o8018[_o8021] == nil then
      local _o8022 = Services.ReplicatedStorage.shared.modules:FindFirstChild("LocalPassive")
      local _o8023 = _o8022 and _o8022:FindFirstChild(_o8021)
      local _o8024, _o8025 = pcall(decompile, _o8023)
      _o8018[_o8021] = not _o8024 or typeof(_o8025) ~= "string" or string.find(_o8025, "BuildEndingData", 1, true) ~= nil
    end
    return not _o8018[_o8021]
  end
  function _o7064.GetOverridePassives(_o8026, _o8027)
    local _o8028, _o8029, _o8030 = (_o8026:GetLibraryModule("rods") or {})[_o8027], {}, {}
    for _o8031, _o8032 in pairs(typeof(_o8028) == "table" and typeof(_o8028.ClientFishingPassives) == "table" and _o8028.ClientFishingPassives or {}) do
      if _o8026:IsPassiveOverrideSafe(_o8031) then
        _o8029[_o8031] = _o8032
      else
        table.insert(_o8030, string.split(tostring(_o8031), "//")[1])
      end
    end
    table.sort(_o8030)
    return _o8029, _o8030
  end
  function _o7064.OverrideReelParams(_o8033, _o8034, _o8035, _o8036)
    if typeof(_o8034) ~= "table" or _o8034.mock then
      return _o8034
    end
    if typeof(_o8036) == "string" and _o8036 ~= "Rod Default" then
      _o8034.reel_name = _o8036
    end
    _o8034.data = typeof(_o8034.data) == "table" and _o8034.data or {}
    local _o8037 = table.clone(typeof(_o8034.data.InjectedPassives) == "table" and _o8034.data.InjectedPassives or {})
    for _o8038, _o8039 in pairs(_o8035 or {}) do
      if _o8037[_o8038] == nil then
        _o8037[_o8038] = _o8039
      end
    end
    _o8034.data.InjectedPassives = _o8037
    return _o8034
  end
  function _o7064.StartMockShake(_o8040, _o8041)
    local _o8042 = Services.ReplicatedStorage.client.legacyControllers:FindFirstChild("LureShakeController")
    local _o8043, _o8044 = _o8042 and _o8042:FindFirstChild("shakeui"), Services.ReplicatedStorage.resources.replicated:FindFirstChild("fishing")
    local _o8045 = _o8044 and _o8044:FindFirstChild("customshakes")
    local _o8046, _o8047 = _o8045 and _o8045:FindFirstChild("default"), Utility:GetPlayer():FindFirstChildOfClass("PlayerGui")
    if not _o8043 or not _o8046 or not _o8047 then
      return nil
    end
    local _o8048, _o8049 = Random.new(_o8041 or os.clock()), _o8043:Clone()
    local _o8050, _o8051 = _o8049:FindFirstChild("safezone") or _o8049, _o8046:Clone()
    _o8049.Name = "NonomyMockShake"
    _o8049.Enabled = true
    _o8051.Parent = _o8050
    _o8049.Parent = _o8047
    local _o8052 = {Gui = _o8049, Button = _o8051, Random = _o8048, Timer = _o8048:NextNumber(25, 40), ShakePower = 4, ShakeScale = 1, LastShake = 0, Shakes = 0, Done = false}
    _o8040:MoveMockShake(_o8052)
    return _o8052
  end
  function _o7064.MoveMockShake(_o8053, _o8054)
    pcall(function()
      _o8054.Button.AnchorPoint = Vector2.new(0.5, 0.5)
      _o8054.Button.Position = UDim2.fromScale(_o8054.Random:NextNumber(0.20000000000000001, 0.80000000000000004), _o8054.Random:NextNumber(0.25, 0.75))
    end)
  end
  function _o7064.ClickMockShake(_o8055, _o8056)
    if typeof(_o8056) ~= "table" or _o8056.Done or os.clock() - _o8056.LastShake < _o8055:GetShakeInterval(_o8056) then
      return false
    end
    _o8056.LastShake = os.clock()
    _o8056.Shakes = _o8056.Shakes + 1
    _o8056.Timer = _o8056.Timer - _o8056.Random:NextNumber(0.5, 1.5) * _o8056.ShakePower
    if _o8056.Timer <= 0 then
      _o8056.Done = true
    else
      _o8055:MoveMockShake(_o8056)
    end
    return true
  end
  function _o7064.TickMockShake(_o8057, _o8058, _o8059)
    if typeof(_o8058) ~= "table" or _o8058.Done then
      return
    end
    _o8058.Timer = _o8058.Timer - _o8059
    if _o8058.Timer <= 0 then
      _o8058.Done = true
    end
  end
  function _o7064.StopMockShake(_o8060, _o8061)
    if typeof(_o8061) == "table" and typeof(_o8061.Gui) == "Instance" then
      _o8061.Gui:Destroy()
    end
  end
  _o7064.IdentityStatLabels = {lvl = true, coins = true, level = true, keeperLevel = true, idolLevel = true, PlayerStatDisplay = true}
  _o7064.IdentityNameLabels = {crewName = true}
  function _o7064.GetIdentityRoots(_o8062)
    local _o8063, _o8064 = {Utility:GetPlayer():FindFirstChildOfClass("PlayerGui"), Services.CoreGui:FindFirstChild("PlayerList"), Services.CoreGui:FindFirstChild("ExperienceChat")}, {}
    for _o8065 = 1, 3 do
      if _o8063[_o8065] then
        table.insert(_o8064, _o8063[_o8065])
      end
    end
    return _o8064
  end
  function _o7064.GetIdentityLabels(_o8066)
    local _o8067, _o8068 = {}, _o8066:GetIdentityRoots()
    for _o8069, _o8070 in ipairs(Services.Players:GetPlayers()) do
      if _o8070.Character then
        table.insert(_o8068, _o8070.Character)
      end
    end
    for _o8071, _o8072 in ipairs(_o8068) do
      for _o8073, _o8074 in ipairs(_o8072:GetDescendants()) do
        if _o8074:IsA("TextLabel") or _o8074:IsA("TextButton") then
          table.insert(_o8067, _o8074)
        end
      end
    end
    return _o8067
  end
  function _o7064.GetIdentityNames(_o8075, _o8076)
    local _o8077 = Utility:GetPlayer()
    local _o8078 = {tostring(_o8077.UserId)}
    for _o8079, _o8080 in ipairs(Services.Players:GetPlayers()) do
      if _o8076 ~= "Low" or _o8080 == _o8077 then
        table.insert(_o8078, _o8080.Name)
        table.insert(_o8078, _o8080.DisplayName)
      end
    end
    return _o8078
  end
  function _o7064.MaskIdentityText(_o8081, _o8082, _o8083, _o8084, _o8085)
    if _o8084 ~= "Low" and _o8081.IdentityNameLabels[_o8082.Name] then
      return "Hidden"
    end
    if _o8084 == "Extreme" and (_o8081.IdentityStatLabels[_o8082.Name] or _o8082.Parent and _o8082.Parent.Name == "streak") then
      _o8083 = string.gsub(_o8083, "%d[%d,%.]*[KMBTkmbt]?", "???")
    end
    for _o8086 in pairs(_o8085) do
      _o8083 = string.gsub(_o8083, "%f[%w_]" .. string.gsub(_o8086, "%p", "%%%0") .. "%f[^%w_]", "Hidden")
    end
    return _o8083
  end
  return _o7064
end
_o6303["Games/Fisch/Library/FischQuests.lua"] = function(...)
  local _o8087 = {}
  _o8087.QuestRequirements = {["Vaelor: Chart the Veil"] = {Level = 70}, ["Dr Glimmerfin: Submarine"] = {Level = 70}}
  _o8087.QuestAreas = {["Slipper Situation"] = "Roslit Bay", ["Wilson's Lost Rod"] = "Snowcap Island", ["Everturn Forest: The Lost Oakling"] = "Everturn Forest", ["Experimental Catalyst"] = "Toxic Grove", ["Blight Specimen"] = "Toxic Grove", ["Rotten Find"] = "Toxic Grove", ["Twisted Collection"] = "Toxic Grove", ["Perfect Flower"] = "Living Garden", ["Proof of Life"] = "Living Garden"}
  _o8087.FrightfulPools = {"Grim Frightful Pool", "Vile Frightful Pool", "Doomed Frightful Pool", "Eldritch Frightful Pool"}
  _o8087.SubmarineParts = {"Back Fins", "Submarine Top", "Metal Panels", "Side Fins", "Windows"}
  _o8087.Zones = {["Volcanic Vents"] = Vector3.new(-3178.1999999999998, -2034, 4021.5999999999999), ["Challenger's Deep"] = Vector3.new(-738, -3277, -703), ["Abyssal Zenith"] = Vector3.new(-13549, -11043, 126), ["Calm Zone"] = Vector3.new(-4331, -11171, 3212), ["Veil of the Forsaken"] = Vector3.new(-2349.4000000000001, -11171.1, 7156.6000000000004), ["Large Gate"] = Vector3.new(-4330, -11180, 3120), ["Everturn Forest"] = Vector3.new(2515, 130, -2520), ["Wilson"] = Vector3.new(2935, 280, 2565), ["Toxic Grove"] = Vector3.new(-2606.0999999999999, -298.89999999999998, -2516.0999999999999), ["Living Garden"] = Vector3.new(-2405.1999999999998, -320.19999999999999, -2953), ["Vertigo"] = Vector3.new(-128.09999999999999, -736.89999999999998, 1249.9000000000001), ["Vertigo Water"] = Vector3.new(-121.40000000000001, -740, 1224.8), ["Custos"] = Vector3.new(21.699999999999999, -708, 1253.8), ["Crab Cage Shop"] = Vector3.new(2524.9000000000001, 134.09999999999999, -895.60000000000002)}
  _o8087.VertigoBestiary = {{"Spiderfish"}, {"Twilight Eel", "Insect"}, {"Fangborn Gar", "Fish Head"}, {"Abyssacuda", "Minnow"}, {"Voidfin Mahi", "Truffle Worm"}, {"Rubber Ducky"}}
  _o8087.QuestOrder = {"Tidefall", "Snowburrow", "Desolate Deep", "Luminescent Cavern", "Toxic Grove", "The Depths", "Vaelor: Chart the Veil", "Dr Glimmerfin: Submarine", "Submarine Upgrades", "Veil of the Forsaken", "Vaelor: Worthy of the Abyss", "Ignis: Cinder and Ash", "Glacius: Frozen Veins", "Tenebris: Twisted Wrath", "Luminis: Shifting Colors", "Resonus: Phantom Frequencies", "Vaelor: Into the Void", "Vaelor: The Obsidian Threshold", "Olivia's Dream", "Widow Bloom Sample", "Slipper Situation", "Wilson's Lost Rod", "Everturn Forest: The Lost Oakling", "Experimental Catalyst", "Blight Specimen", "Rotten Find", "Twisted Collection", "Perfect Flower", "Proof of Life", "FischFright: Old Salt Sorrow"}
  local _o8088 = _o8087.Zones
  local function _o8089(_o8090, _o8091, _o8092, _o8093, _o8094, _o8095, _o8096, _o8097)
    return {Section = "Major Quests", Requires = {{Check = {"QuestStarted", "Vaelor2_BloodOfTheDeep"}, Text = "Accept Vaelor: Worthy of the Abyss first."}}, Steps = {{Name = "Accept From " .. _o8091, Type = "Talk", NPC = _o8091, Location = _o8088[_o8092], Done = {{"QuestStarted", _o8090}}}, {Name = "Catch " .. _o8095 .. " " .. _o8094, Type = "Catch", Location = _o8088[_o8092], Rod = _o8093, Done = {{"Objective", _o8090, 1, _o8095}}}, {Name = "Catch " .. _o8097 .. " " .. _o8096, Type = "Catch", Location = _o8088[_o8092], Rod = _o8093, Done = {{"Objective", _o8090, 2, _o8097}}}, {Name = "Return To " .. _o8091, Type = "Talk", NPC = _o8091, Location = _o8088[_o8092], Done = {{"QuestClaimed", _o8090}}}}}
  end
  local function _o8098(_o8099, _o8100, _o8101, _o8102, _o8103, _o8104, _o8105, _o8106, _o8107)
    local _o8108 = {}
    if _o8107 then
      table.insert(_o8108, {Name = _o8107, Type = "Quest", Quest = _o8107, Done = {{"Guide", _o8107}}})
    end
    table.insert(_o8108, {Name = "Accept From " .. _o8100, Type = "Talk", NPC = _o8100, Tag = _o8101, Location = _o8102, Choices = _o8105, Done = {{"QuestStarted", _o8099}}})
    for _o8109, _o8110 in ipairs(_o8104) do
      table.insert(_o8108, {Name = "Catch " .. _o8110[2] .. " " .. _o8110[1], Type = "Catch", Location = _o8110[3], Bait = _o8110[4], Face = _o8110[5], Time = _o8110[6], Done = {{"Objective", _o8099, _o8109, _o8110[2]}}})
    end
    table.insert(_o8108, {Name = "Return To " .. _o8100, Type = "Talk", NPC = _o8100, Tag = _o8101, Location = _o8102, Choices = _o8106, Done = {{"QuestClaimed", _o8099}}})
    return {Section = "Minor Quests", Requires = _o8103, Steps = _o8108}
  end
  local function _o8111()
    local _o8112, _o8113 = {{Name = "Catch Isonade", Type = "Catch", When = {"Zone", "Isonade"}, Zones = {"Isonade"}, Boat = true, BoatOffset = Vector3.new(30, 0, 0), BobberZone = "Isonade", Bait = "Truffle Worm", Done = {{"Discovered", "Isonade"}}}, {Name = "Place Crab Cages", Type = "Cage", Item = "Crab Cage", Amount = 5, Restock = _o8088["Crab Cage Shop"], Location = _o8088["Vertigo"], Background = true, Done = {{"Any", {{"Discovered", "Night Shrimp"}, {"CagesOut", _o8088["Vertigo"]}}}}}}, {{"Discovered", "Isonade"}, {"Discovered", "Night Shrimp"}, {"Item", "The Depths Key"}}
    for _o8114, _o8115 in ipairs(_o8087.VertigoBestiary) do
      table.insert(_o8112, {Name = "Catch " .. _o8115[1], Type = "Catch", Location = _o8088["Vertigo"], Face = _o8088["Vertigo Water"], Bait = _o8115[2], Collect = true, Done = {{"Discovered", _o8115[1]}}})
      table.insert(_o8113, {"Discovered", _o8115[1]})
    end
    table.insert(_o8112, {Name = "Catch The Depths Key", Type = "Catch", Location = _o8088["Vertigo"], Face = _o8088["Vertigo Water"], Bait = "Magnet", Collect = true, Done = {{"Item", "The Depths Key"}}})
    return {Section = "Area Quests", Steps = {{Name = "Accept From Custos", Type = "Talk", NPC = "Custos", Location = _o8088["Custos"], Once = true, Choices = {"What is this?", "How does one get in?", "Where do I find the Depths Key?"}}, {Name = "Complete The Vertigo Bestiary", Type = "Choose", Options = _o8112, Done = _o8113}, {Name = "Open The Depths Gate", Type = "Talk", NPC = "Custos", Location = _o8088["Custos"], Hold = "The Depths Key", Choices = {"Okay..."}, Done = {{"Cache", "Door.TheDepthsGate"}}}}}
  end
  _o8087.QuestGuides = {["Tidefall"] = {Section = "Area Quests", Steps = {{Name = "Accept From The Tidefall Diver", Type = "Talk", NpcType = "Tidefall Diver", Location = Vector3.new(3224, 132, 856), Choices = {"look for him"}, Done = {{"QuestStarted", "LostDiver"}}}, {Name = "Rescue The Lost Diver", Type = "Prompt", Underwater = true, Location = Vector3.new(3227.8000000000002, -588, 976), Target = "npcs.Lost Diver", Done = {{"Workspace", "CarriedLostDiver"}}}, {Name = "Deliver The Lost Diver", Type = "Prompt", Location = Vector3.new(3220.6999999999998, 131, 851), Target = "map.TidefallEntry.Huge Utility Boat.TidefallLostDiverDropoff", Done = {{"Data", "Cache.LostDiverSaved"}}}, {Name = "Report Back", Type = "Talk", NpcType = "Tidefall Diver", Location = Vector3.new(3224, 132, 856), Done = {{"QuestClaimed", "LostDiver"}}}}}, ["Vaelor: Chart the Veil"] = {Section = "Major Quests", Steps = {{Name = "Accept From Vaelor", Type = "Talk", NPC = "Vaelor", Choices = {"I'll chart them."}, Done = {{"QuestStarted", "Vaelor1_ChartTheVeil"}}}, {Name = "Dr Glimmerfin: Submarine", Type = "Quest", Quest = "Dr Glimmerfin: Submarine", Done = {{"Guide", "Dr Glimmerfin: Submarine"}}}, {Name = "Submarine Upgrades", Type = "Quest", Quest = "Submarine Upgrades", Done = {{"Guide", "Submarine Upgrades"}}}, {Name = "Veil of the Forsaken", Type = "Quest", Quest = "Veil of the Forsaken", Done = {{"Guide", "Veil of the Forsaken"}}}, {Name = "Discover Every Layer", Type = "Manual", Note = "Enter every layer through its tunnel in the submarine: Volcanic Vents, Challenger's Deep, Abyssal Zenith, Calm Zone and Veil of the Forsaken.", Done = {{"Objective", "Vaelor1_ChartTheVeil", 1, 5}}}, {Name = "Return To Vaelor", Type = "Talk", NPC = "Vaelor", Done = {{"QuestClaimed", "Vaelor1_ChartTheVeil"}}}}}, ["Dr Glimmerfin: Submarine"] = {Section = "Major Quests", Steps = {{Name = "Get Drill", Type = "Talk", NPC = "Dr Glimmerfin", Choices = {"A problem? What happened?", "Where should I start looking?", "You can leave it to me!"}, Done = {{"Item", "Drill"}}}, {Name = "Drill Submarine Parts", Type = "Manual", Location = Vector3.new(-1480, 137, 382), Note = "Drill the obsidian rocks in Roslit Bay for the 5 submarine parts.", Done = {{"Items", _o8087.SubmarineParts}}}, {Name = "Place Submarine Parts", Type = "Place", Location = Vector3.new(-1967, 135, -370), Model = "Submarine", Prompt = "PlacePrompt", Items = _o8087.SubmarineParts, Done = {{"Crafted", _o8087.SubmarineParts}}}, {Name = "Finish Submarine", Type = "Talk", NPC = "Dr Glimmerfin", Choices = {"Spawn Submarine"}, Done = {{"Submarine"}}}}}, ["Submarine Upgrades"] = {Section = "Major Quests", Requires = {{Check = {"Guide", "Dr Glimmerfin: Submarine"}, Text = "Finish Dr Glimmerfin: Submarine first."}}, Steps = {{Name = "Reach Volcanic Vents", Type = "Manual", Location = Vector3.new(-1496, 135, 534), Note = "Drive the submarine down through the cracked obsidian door under the Roslit reef into the Volcanic Vents.", Done = {{"Submarine"}, {"SubmarineTier", "Heat"}}}, {Name = "Catch Heat Upgrade Fish", Type = "Catch", Location = _o8088["Volcanic Vents"], Done = {{"Submarine"}, {"Items", {"Inferno Hide", "Blisterback Blenny", "Infernal Iguanafish"}}}}, {Name = "Heat Upgrade", Type = "Manual", Location = _o8088["Volcanic Vents"], Note = "Turn the 3 fish in at the Heat Upgrade station in the south-east tunnel, then drive the submarine down into Challenger's Deep.", Done = {{"Submarine"}, {"SubmarineTier", "Heat"}}}, {Name = "Catch Ice Upgrade Fish", Type = "Catch", Location = _o8088["Challenger's Deep"], Done = {{"Submarine"}, {"Items", {"Cryoskin", "Polar Prowler"}}}}, {Name = "Ice Upgrade", Type = "Manual", Location = _o8088["Challenger's Deep"], Note = "Turn the 2 fish in at the Ice Upgrade station in the north-west tunnel, then drive the submarine down into the Abyssal Zenith.", Done = {{"Submarine"}, {"SubmarineTier", "Ice"}}}, {Name = "Get Anglers Lantern", Type = "Manual", Location = _o8088["Abyssal Zenith"], Note = "Feed an Orca or The Kraken to the anglerfish, then take the Anglers Lantern from its pond.", Done = {{"Submarine"}, {"Item", "Anglers Lantern"}}}, {Name = "Catch Deep Upgrade Fish", Type = "Catch", Location = _o8088["Abyssal Zenith"], Done = {{"Submarine"}, {"Items", {"Abyssal Bearded Seadevil", "Voidglow Ghostfish"}}}}, {Name = "Deep Upgrade", Type = "Manual", Location = _o8088["Abyssal Zenith"], Note = "Turn the 2 fish in at the Deep Upgrade station, then drive the submarine down into the Calm Zone.", Done = {{"Submarine"}, {"SubmarineTier", "Deep"}}}}}, ["Veil of the Forsaken"] = {Section = "Major Quests", Requires = {{Check = {"Guide", "Submarine Upgrades"}, Text = "Finish Submarine Upgrades first."}}, Steps = {{Name = "Catch Magma Leviathan", Type = "Catch", Location = _o8088["Volcanic Vents"], Done = {{"Submarine"}, {"Item", "Magma Leviathan"}}}, {Name = "Catch Frozen Leviathan", Type = "Catch", Location = _o8088["Challenger's Deep"], Done = {{"Submarine"}, {"Item", "Frozen Leviathan"}}}, {Name = "Catch Crowned Anglerfish", Type = "Catch", Location = _o8088["Abyssal Zenith"], Done = {{"Submarine"}, {"Item", "Crowned Anglerfish"}}}, {Name = "Open Large Gate", Type = "Manual", Location = _o8088["Large Gate"], Note = "Place the Magma Leviathan, Frozen Leviathan and Crowned Anglerfish on the Large Gate podiums.", Done = {{"Submarine"}, {"Podium", "Volcanic Vents"}, {"Podium", "Challenger's Deep"}, {"Podium", "Abyssal Zenith"}}}, {Name = "Solve Statue Puzzle", Type = "Manual", Location = _o8088["Large Gate"], Note = "Push the 4 Scylla statues until each glows green, then jump through the trapdoor into the Veil of the Forsaken.", Done = {{"Submarine"}, {"Objective", "Vaelor1_ChartTheVeil", 1, 5}}}}}, ["Vaelor: Worthy of the Abyss"] = {Section = "Major Quests", Requires = {{Check = {"QuestClaimed", "Vaelor1_ChartTheVeil"}, Text = "Finish Vaelor: Chart the Veil first."}}, Steps = {{Name = "Accept From Vaelor", Type = "Talk", NPC = "Vaelor", Choices = {"I'll find them."}, Done = {{"QuestStarted", "Vaelor2_BloodOfTheDeep"}}}, {Name = "Ignis: Cinder and Ash", Type = "Quest", Quest = "Ignis: Cinder and Ash", Done = {{"Objective", "Vaelor2_BloodOfTheDeep", 1, true}}}, {Name = "Glacius: Frozen Veins", Type = "Quest", Quest = "Glacius: Frozen Veins", Done = {{"Objective", "Vaelor2_BloodOfTheDeep", 2, true}}}, {Name = "Tenebris: Twisted Wrath", Type = "Quest", Quest = "Tenebris: Twisted Wrath", Done = {{"Objective", "Vaelor2_BloodOfTheDeep", 3, true}}}, {Name = "Luminis: Shifting Colors", Type = "Quest", Quest = "Luminis: Shifting Colors", Done = {{"Objective", "Vaelor2_BloodOfTheDeep", 4, true}}}, {Name = "Resonus: Phantom Frequencies", Type = "Quest", Quest = "Resonus: Phantom Frequencies", Done = {{"Objective", "Vaelor2_BloodOfTheDeep", 5, true}}}, {Name = "Return To Vaelor", Type = "Talk", NPC = "Vaelor", Done = {{"QuestClaimed", "Vaelor2_BloodOfTheDeep"}}}}}, ["Ignis: Cinder and Ash"] = _o8089("Ignis1_CinderAndAsh", "Ignis", "Volcanic Vents", "Volcanic Rod", "Ashen Fortune Charred Coelacanth", 2, "Ashen Fortune Obsidian-Plated Piranha", 1), ["Glacius: Frozen Veins"] = _o8089("Glacius1_FrozenVeins", "Glacius", "Challenger's Deep", "Challenger's Rod", "Chilled Hoarfrost Halibut", 3, "Chilled Glacial Gulper", 1), ["Tenebris: Twisted Wrath"] = _o8089("Tenebris1_TwistedWrath", "Tenebris", "Abyssal Zenith", "Rod Of The Zenith", "Wrath Lumin-Lure Lanternfish", 2, "Wrath Void-Drifter Jelly", 1), ["Luminis: Shifting Colors"] = _o8089("Luminis1_ShiftingColors", "Luminis", "Calm Zone", "Ethereal Prism Rod", "Prismize Geode Grouper", 4, "Prismize Pearl-Plated Pleco", 2), ["Resonus: Phantom Frequencies"] = _o8089("Resonus1_PhantomFrequencies", "Resonus", "Veil of the Forsaken", "Leviathan's Fang Rod", "Gargoyle Goby", 5, "Wraith-Whisper Ray", 3), ["Vaelor: Into the Void"] = {Section = "Major Quests", Requires = {{Check = {"QuestClaimed", "Vaelor2_BloodOfTheDeep"}, Text = "Finish Vaelor: Worthy of the Abyss first."}}, Steps = {{Name = "Accept From Vaelor", Type = "Talk", NPC = "Vaelor", Choices = {"Into the void, then."}, Done = {{"QuestStarted", "Vaelor3_IntoTheVoid"}}}, {Name = "Defeat Scylla", Type = "Manual", Location = Vector3.new(-4360, -11090, 7140), Note = "Bring the Crossbow Base, Bow and Arrow to the Large Crossbow before the 10 minute timer ends."}, {Name = "Perfect Catch A Scylla", Type = "Manual", Location = _o8088["Veil of the Forsaken"], Note = "Perfect catch a Scylla during a Scylla Hunt.", Done = {{"Objective", "Vaelor3_IntoTheVoid", 1, 1}}}, {Name = "Jump Into The Void", Type = "Manual", Location = _o8088["Veil of the Forsaken"], Note = "Listen for the echo in the deep, then jump into the void.", Done = {{"QuestClaimed", "Vaelor3_IntoTheVoid"}}}}}, ["Vaelor: The Obsidian Threshold"] = {Section = "Major Quests", Requires = {{Check = {"QuestClaimed", "Vaelor3_IntoTheVoid"}, Text = "Finish Vaelor: Into the Void first."}}, Steps = {{Name = "Solve Your Riddle", Type = "Manual", Note = "Read your riddle at the Obsidian Pocket gate to learn the layer, rod and mutation.", Done = {{"Objective", "Vaelor4_ObsidianThreshold", 1, 1}}}, {Name = "Present Your Catch", Type = "Manual", Note = "Catch a Scylla with the riddle's mutation using that layer's rod and present it at the gate.", Done = {{"QuestClaimed", "Vaelor4_ObsidianThreshold"}}}}}, ["Snowburrow"] = {Section = "Area Quests", Steps = {{Name = "Open The Ice Door", Type = "Clicks", Location = Vector3.new(2852, 170, 2630), Folder = "map.Snowcap Island.CracksPuzzle", Done = {{"Above", "map.Snowcap Island.SnowburrowDoor", 140}}}, {Name = "Enter Snowburrow", Type = "Travel", Location = Vector3.new(2800, 128, 2570), Done = {{"InZone", "Snowburrow"}}}}}, ["Desolate Deep"] = {Section = "Area Quests", Steps = {{Name = "Buy Basic Diving Gear", Type = "Buy", Item = "Basic Diving Gear", Location = Vector3.new(369.19999999999999, 135.5, 249.69999999999999), Done = {{"Item", "Basic Diving Gear"}}}, {Name = "Wear Basic Diving Gear", Type = "Accessory", Item = "Basic Diving Gear", Done = {{"Item", "Basic Diving Gear"}, {"Attribute", "DefBasicGear"}}}}}, ["Luminescent Cavern"] = {Section = "Area Quests", Steps = {{Name = "Desolate Deep", Type = "Quest", Quest = "Desolate Deep", Done = {{"Guide", "Desolate Deep"}}}, {Name = "Collect The Turtle Keystone", Type = "Keystone", Keystone = "Turtle", Location = Vector3.new(56, 152, 2032), Done = {{"Keystone", "Turtle"}}}, {Name = "Collect The Volcano Keystone", Type = "Keystone", Keystone = "Volcano", Location = Vector3.new(-1969, 178, 267), Done = {{"Keystone", "Volcano"}}}, {Name = "Collect The Lightning Keystone", Type = "Keystone", Keystone = "Lightning", Location = Vector3.new(-3407, 137, 262), Done = {{"Keystone", "Lightning"}}}, {Name = "Collect The Sun Keystone", Type = "Keystone", Keystone = "Sun", Location = Vector3.new(-937, 229, -982), Done = {{"Keystone", "Sun"}}}, {Name = "Collect The Skull Keystone", Type = "Keystone", Keystone = "Skull", Location = Vector3.new(-2796, 211, 1542), Done = {{"Keystone", "Skull"}}}, {Name = "Collect The Cliff Keystone", Type = "Keystone", Keystone = "Cliff", Location = Vector3.new(474, 233, -2158), Done = {{"Keystone", "Cliff"}}}, {Name = "Collect The Snowflake Keystone", Type = "Keystone", Keystone = "Snowflake", Location = Vector3.new(2787, 156, 2601), Done = {{"Keystone", "Snowflake"}}}, {Name = "Collect The Mushroom Keystone", Type = "Keystone", Keystone = "Mushroom", Location = Vector3.new(2666, 132, -716), Done = {{"Keystone", "Mushroom"}}}, {Name = "Collect The Fossil Keystone", Type = "Keystone", Keystone = "Fossil", Location = Vector3.new(6067, 228, 257), Done = {{"Keystone", "Fossil"}}}, {Name = "Place The Keystones", Type = "Pedestals", Underwater = true, Location = Vector3.new(-1060, -330, -3295), Folder = "map.Desolate Deep.LuminescentCavernEntrance.EntryProps.Desolate Deep Pedestals", Done = {{"KeystonesPlaced"}}}}}, ["Toxic Grove"] = {Section = "Area Quests", Steps = {{Name = "Fill 50% Of The Lost Jungle Bestiary", Type = "Catch", Location = Vector3.new(-2649.8000000000002, 129.5, -2111.0999999999999), Face = Vector3.new(-2658.6999999999998, 126.5, -2097.8000000000002), Done = {{"Bestiary", "Lost Jungle", 50}}}, {Name = "Buy The Gas Mask", Type = "Buy", Item = "Gas Mask", Location = Vector3.new(-2948.3000000000002, 145.90000000000001, -2162.0999999999999), Done = {{"Item", "Gas Mask"}}}, {Name = "Wear The Gas Mask", Type = "Accessory", Item = "Gas Mask", Done = {{"Item", "Gas Mask"}, {"Attribute", "GasMaskEquipped"}}}, {Name = "Buy The Decayed Rod", Type = "Buy", Item = "Decayed Rod", Location = Vector3.new(-2687.1999999999998, -311.30000000000001, -2178.4000000000001), Done = {{"Attribute", "GasMaskEquipped"}, {"RodDurability", 150}}}}}, ["The Depths"] = _o8111(), ["Olivia's Dream"] = {Section = "Major Quests", Steps = {{Name = "Toxic Grove", Type = "Quest", Quest = "Toxic Grove", Done = {{"Guide", "Toxic Grove"}}}, {Name = "Accept From Olivia", Type = "Talk", NPC = "Olivia", Tag = "Olivia", Location = Vector3.new(-2617, -317, -2447), Choices = {"I could try to find one"}, Done = {{"QuestStarted", "SFQ-Olivia"}}}, {Name = "Catch Venom Maw Or Mycotide Serpent", Type = "Catch", Location = Vector3.new(-2564.0999999999999, -316.69999999999999, -2252.6999999999998), Face = Vector3.new(-2557.0999999999999, -323.39999999999998, -2248.6999999999998), Zones = {"Toxic Boil"}, Summon = {"Noxious Catalyst", "Prototype Noxious Catalyst"}, Done = {{"Objective", "SFQ-Olivia", 1, 1}}}, {Name = "Return To Olivia", Type = "Talk", NPC = "Olivia", Tag = "Olivia", Location = Vector3.new(-2617, -317, -2447), Choices = {"I found one"}, Done = {{"QuestClaimed", "SFQ-Olivia"}}}}}, ["Slipper Situation"] = {Section = "Minor Quests", Steps = {{Name = "Accept From Linebeck", Type = "Talk", NPC = "Old Man", Tag = "Linebeck", Location = Vector3.new(-1430.4000000000001, 133, 713.39999999999998), Choices = {"Want me to track it down?", "on it.", "reel it in."}, Done = {{"QuestStarted", "SlipperSituationQuest"}}}, {Name = "Catch An Eel At Night", Type = "Catch", Time = "Night", Location = Vector3.new(515.5, 152.5, 307.69999999999999), Face = Vector3.new(526.5, 146.19999999999999, 307.69999999999999), Done = {{"Objective", "SlipperSituationQuest", 1, 1}}}, {Name = "Appraise The Eel", Type = "Talk", NPC = "Appraiser", Hold = "Eel", Choices = {"Can you appraise this fish?", "Yes!"}, Done = {{"Objective", "SlipperSituationQuest", 2, 1}}}, {Name = "Return To Linebeck", Type = "Talk", NPC = "Old Man", Tag = "Linebeck", Location = Vector3.new(-1430.4000000000001, 133, 713.39999999999998), Choices = {"She gave me a fight.", "Thanks."}, Done = {{"QuestClaimed", "SlipperSituationQuest"}}}}}, ["Wilson's Lost Rod"] = {Section = "Minor Quests", Steps = {{Name = "Accept From Wilson", Type = "Talk", NPC = "Wilson", Tag = "Wilson", Location = _o8088["Wilson"], Choices = {"How can I help you?", "Sure, I can do that!"}, Done = {{"QuestStarted", "WilsonLostRod"}}}, {Name = "Find Wilson's Rod", Type = "Prompt", Location = Vector3.new(2879.5, 138, 2722.5), Target = "interactables.Lost Rod", Done = {{"Objective", "WilsonLostRod", 1, true}}}, {Name = "Return To Wilson", Type = "Talk", NPC = "Wilson", Tag = "Wilson", Location = _o8088["Wilson"], Choices = {"welcome."}, Done = {{"QuestClaimed", "WilsonLostRod"}}}}}, ["Everturn Forest: The Lost Oakling"] = _o8098("Everturn_Oakling", "Brindle Oakshade", nil, Vector3.new(2508.0999999999999, 133.69999999999999, -2517.0999999999999), {{Check = {"Bait", "Starlight Worm"}, Text = "Everturn Forest: The Lost Oakling needs Starlight Worm bait."}}, {{"Oakling", 1, Vector3.new(2520.0999999999999, 133.69999999999999, -2517.0999999999999), "Starlight Worm", Vector3.new(2522, 127.3, -2545)}}, {"I'll find it."}, {"Here it is!"}), ["Experimental Catalyst"] = _o8098("MadChemist", "Mad Chemist", "MadChemist", Vector3.new(-2573, -316, -2390), nil, {{"Toxic Jellymass", 3, Vector3.new(-2730, -316, -2345), "Magnet", Vector3.new(-2745, -324, -2340)}}, {"What?", "Okay..."}, {"Here you go."}, "Toxic Grove"), ["Widow Bloom Sample"] = _o8098("SFQ-Caleb", "Caleb", "Caleb", Vector3.new(-2760.4000000000001, -317.39999999999998, -2290.0999999999999), {{Check = {"Rod", "Toxic Spire Rod"}, Text = "Widow Bloom Sample needs the Toxic Spire Rod for a Toxic Widow Bloom."}}, {{"Toxic Widow Bloom", 1, Vector3.new(-2674, -320, -2213), "Insect"}}, {"I'll get one"}, {"Here it is"}, "Toxic Grove"), ["Blight Specimen"] = {Section = "Minor Quests", Budget = "Max Cage Spend", Steps = {{Name = "Toxic Grove", Type = "Quest", Quest = "Toxic Grove", Done = {{"Guide", "Toxic Grove"}}}, {Name = "Accept From Felix", Type = "Talk", NPC = "Felix", Tag = "Felix", Location = Vector3.new(-2639.6999999999998, -315.60000000000002, -2397.5999999999999), Choices = {"I'll catch one"}, Done = {{"QuestStarted", "SFQ-Felix"}}}, {Name = "Buy Reinforced Crab Cages", Type = "Buy", Item = "Reinforced Crab Cage", Amount = 10, Location = Vector3.new(21912, 140, 4159), Done = {{"QuestStarted", "SFQ-Felix"}, {"Cages", "Reinforced Crab Cage"}}}, {Name = "Cage A Giant Blight Pufferfish", Type = "Cage", Item = "Reinforced Crab Cage", Location = Vector3.new(-2564.0999999999999, -316.69999999999999, -2252.6999999999998), Done = {{"Objective", "SFQ-Felix", 1, 1}}}, {Name = "Return To Felix", Type = "Talk", NPC = "Felix", Tag = "Felix", Location = Vector3.new(-2639.6999999999998, -315.60000000000002, -2397.5999999999999), Choices = {"Got one!"}, Done = {{"QuestClaimed", "SFQ-Felix"}}}}}, ["Rotten Find"] = _o8098("SFQ-Joseph", "Joseph", "Joseph", Vector3.new(-2632.4000000000001, -319.80000000000001, -2199.8000000000002), nil, {{"Rotted Seed", 1, Vector3.new(-2730, -316, -2345), nil, Vector3.new(-2745, -324, -2340)}}, {"I'll look for it"}, {"Here"}, "Toxic Grove"), ["Twisted Collection"] = {Section = "Minor Quests", Steps = {{Name = "Toxic Grove", Type = "Quest", Quest = "Toxic Grove", Done = {{"Guide", "Toxic Grove"}}}, {Name = "Accept From Elijah", Type = "Talk", NPC = "Elijah", Tag = "Elijah", Location = Vector3.new(-2533.4000000000001, -272.39999999999998, -2325.8000000000002), Choices = {"I'll collect them"}, Done = {{"QuestStarted", "SFQ-Elijah"}}}, {Name = "Get A Toxic Jellymass", Type = "Catch", Abundance = "Toxic Jellymass", Done = {{"Objective", "SFQ-Elijah", 1, 1}}}, {Name = "Catch A Mire Krakenling", Type = "Catch", Abundance = "Mire Krakenling", Done = {{"Objective", "SFQ-Elijah", 2, 1}}}, {Name = "Catch A Planterech", Type = "Catch", Abundance = "Planterech", Done = {{"Objective", "SFQ-Elijah", 3, 1}}}, {Name = "Return To Elijah", Type = "Talk", NPC = "Elijah", Tag = "Elijah", Location = Vector3.new(-2533.4000000000001, -272.39999999999998, -2325.8000000000002), Choices = {"Yes"}, Done = {{"QuestClaimed", "SFQ-Elijah"}}}}}, ["Perfect Flower"] = _o8098("SFQ-Daisy", "Daisy", "Daisy", Vector3.new(-2494.1999999999998, -316.80000000000001, -2846.0999999999999), nil, {{"Diamond Daisy", 1, Vector3.new(-2468.1999999999998, -317.69999999999999, -2861.0999999999999), "Ember Berries", Vector3.new(-2457.8000000000002, -324.89999999999998, -2867.0999999999999)}}, {"I'll find one"}, {"Here it is"}, "Olivia's Dream"), ["Proof of Life"] = {Section = "Minor Quests", Steps = {{Name = "Olivia's Dream", Type = "Quest", Quest = "Olivia's Dream", Done = {{"Guide", "Olivia's Dream"}}}, {Name = "Accept From Mike", Type = "Talk", NPC = "Mike", Tag = "Mike", Location = Vector3.new(-2528.6999999999998, -310.60000000000002, -2936.8000000000002), Choices = {"Alright"}, Done = {{"QuestStarted", "SFQ-Mike"}}}, {Name = "Open Flowers For A Living Seed", Type = "Harvest", Folder = "map.LostJungleCaverns.LivingGardenProps.FlowersSpawners", Done = {{"Objective", "SFQ-Mike", 1, 1}}}, {Name = "Return To Mike", Type = "Talk", NPC = "Mike", Tag = "Mike", Location = Vector3.new(-2528.6999999999998, -310.60000000000002, -2936.8000000000002), Choices = {"Take a look."}, Done = {{"QuestClaimed", "SFQ-Mike"}}}}}, ["FischFright: Old Salt Sorrow"] = {Section = "Limited Quests", Steps = {{Name = "Accept From Old Salt Sorrow", Type = "Talk", NPC = "Old Salt Sorrow", Location = Vector3.new(288.89999999999998, 136, 220.59999999999999), Choices = {"I'll bring them home."}, Done = {{"QuestStarted", "SFQ-Old Salt Sorrow"}}}, {Name = "Catch 3 Corpse Cod", Type = "Catch", Zones = _o8087.FrightfulPools, Boat = true, Done = {{"Objective", "SFQ-Old Salt Sorrow", 1, 3}}}, {Name = "Return To Old Salt Sorrow", Type = "Talk", NPC = "Old Salt Sorrow", Location = Vector3.new(288.89999999999998, 136, 220.59999999999999), Choices = {"Three Corpse Cod."}, Done = {{"QuestClaimed", "SFQ-Old Salt Sorrow"}}}}}}
  _o8087.QuestGuides["Widow Bloom Sample"].Section = "Major Quests"
  function _o8087.GetQuestAreas(_o8116, _o8117)
    local _o8118 = {}
    for _o8119, _o8120 in ipairs(_o8116.QuestOrder) do
      local _o8121 = _o8116.QuestAreas[_o8120]
      if _o8121 and _o8116.QuestGuides[_o8120].Section == _o8117 and not table.find(_o8118, _o8121) then
        table.insert(_o8118, _o8121)
      end
    end
    return _o8118
  end
  function _o8087.CheckRequirements(_o8122, _o8123)
    local _o8124, _o8125 = _o8122.QuestRequirements[_o8123], FischLibrary:GetStat("level")
    if _o8124 and _o8124.Level and (not _o8125 or _o8125.Value < _o8124.Level) then
      return false, _o8123 .. " requires level " .. _o8124.Level .. "."
    end
    for _o8126, _o8127 in ipairs(_o8122.QuestGuides[_o8123].Requires or {}) do
      if not _o8122:IsCheckPassed(_o8127.Check) then
        return false, _o8127.Text
      end
    end
    return true
  end
  function _o8087.OwnsItem(_o8128, _o8129)
    return FischLibrary:GetInventoryKey(_o8129) ~= nil or FischLibrary:FindBackpackTool(_o8129) ~= nil
  end
  function _o8087.GetData(_o8130, _o8131)
    local _o8132 = FischLibrary:GetPlayerData()
    for _o8133, _o8134 in ipairs(string.split(_o8131, ".")) do
      _o8132 = _o8132 and _o8132:FindFirstChild(_o8134)
    end
    return _o8132
  end
  function _o8087.CallModule(_o8135, _o8136, _o8137, ...)
    local _o8138, _o8139 = table.pack(...), nil
    task.spawn(function()
      local _o8140 = require(_o8136)
      _o8139 = table.pack(_o8140[_o8137](_o8140, table.unpack(_o8138, 1, _o8138.n)))
    end)
    return _o8139
  end
  function _o8087.CallQuestShared(_o8141, _o8142, ...)
    local _o8143 = _o8141:CallModule(Services.ReplicatedStorage.shared.modules.QuestShared, _o8142, Utility:GetPlayer(), ...)
    return _o8143 and _o8143[1]
  end
  function _o8087.WearTool(_o8144, _o8145)
    local _o8146, _o8147 = FischLibrary:FindBackpackTool(_o8145), Utility:GetHumanoid()
    if not _o8146 or not _o8147 then
      return false
    end
    _o8147:EquipTool(_o8146)
    task.wait(1)
    _o8146:Activate()
    task.wait(0.20000000000000001)
    _o8146:Deactivate()
    task.wait(1.5)
    _o8147:UnequipTools()
    return true
  end
  function _o8087.IsCheckPassed(_o8148, _o8149)
    local _o8150, _o8151 = _o8149[1], _o8149[2]
    if _o8150 == "Item" then
      return _o8148:OwnsItem(_o8151)
    elseif _o8150 == "Bait" then
      return FischLibrary:GetBaitCount(_o8151) > 0
    elseif _o8150 == "Cages" then
      local _o8152 = _o8148:GetCageId(_o8151)
      for _o8153, _o8154 in pairs(_o8148:GetActiveCages()) do
        if _o8154.data.i == _o8152 then
          return true
        end
      end
      return _o8148:OwnsItem(_o8151)
    elseif _o8150 == "InZone" then
      local _o8155, _o8156 = Services.Workspace.zones.player:FindFirstChild(_o8151), Utility:GetHumanoidRootPart()
      local _o8157 = _o8155 and _o8156 and _o8155.CFrame:PointToObjectSpace(_o8156.Position)
      return _o8157 ~= nil and math.abs(_o8157.X) <= _o8155.Size.X / 2 and math.abs(_o8157.Y) <= _o8155.Size.Y / 2 and math.abs(_o8157.Z) <= _o8155.Size.Z / 2
    elseif _o8150 == "Above" then
      local _o8158 = _o8148:FindWorldObject(_o8151)
      return _o8158 ~= nil and _o8158.Position.Y > _o8149[3]
    elseif _o8150 == "Keystone" then
      local _o8159 = _o8148:GetKeystoneData()
      return _o8159 ~= nil and (not _o8159.RequiredKeystones[_o8151] or (_o8159.CollectedKeystones or {})[_o8151] == true or (_o8159.PlacedKeystones or {})[_o8151] == true)
    elseif _o8150 == "KeystonesPlaced" then
      local _o8160 = _o8148:GetKeystoneData()
      for _o8161 in pairs(_o8160 and _o8160.RequiredKeystones or {}) do
        if not (_o8160.PlacedKeystones or {})[_o8161] then
          return false
        end
      end
      return _o8160 ~= nil
    elseif _o8150 == "Workspace" then
      return Services.Workspace:FindFirstChild(_o8151) ~= nil
    elseif _o8150 == "Rod" then
      return table.find(FischLibrary:GetOwnedRods(), _o8151) ~= nil
    elseif _o8150 == "RodDurability" then
      return _o8148:GetRodWithDurability(_o8151) ~= nil
    elseif _o8150 == "Attribute" then
      local _o8162 = Utility:GetCharacter()
      return _o8162 ~= nil and _o8162:GetAttribute(_o8151) == true
    elseif _o8150 == "Discovered" then
      local _o8163 = _o8148:CallModule(Services.ReplicatedStorage.shared.modules.Bestiary, "IsFishDiscovered", Utility:GetPlayer(), _o8151)
      return _o8163 ~= nil and _o8163[1] == true
    elseif _o8150 == "Cache" then
      local _o8164 = _o8148:GetData("Cache")
      return _o8164 ~= nil and _o8164:FindFirstChild(_o8151) ~= nil
    elseif _o8150 == "Zone" then
      return _o8148:FindZonePart({_o8151}) ~= nil
    elseif _o8150 == "CagesOut" then
      for _o8165, _o8166 in pairs(_o8148:GetActiveCages()) do
        if (_o8166.pos.Position - _o8151).Magnitude < 40 then
          return true
        end
      end
      return false
    elseif _o8150 == "Any" then
      for _o8167, _o8168 in ipairs(_o8151) do
        if _o8148:IsCheckPassed(_o8168) then
          return true
        end
      end
      return false
    elseif _o8150 == "Bestiary" then
      local _o8169 = _o8148:CallModule(Services.ReplicatedStorage.shared.modules.Bestiary, "GetDiscoveryPercentages", Utility:GetPlayer(), _o8151)
      return _o8169 ~= nil and (_o8169[1] or 0) >= _o8149[3]
    elseif _o8150 == "Items" then
      for _o8170, _o8171 in ipairs(_o8151) do
        if not _o8148:OwnsItem(_o8171) then
          return false
        end
      end
      return true
    elseif _o8150 == "Crafted" then
      local _o8172 = _o8148:GetData("Cache.Submarine.Crafted")
      local _o8173 = string.split(_o8172 and _o8172.Value or "", ".")
      for _o8174, _o8175 in ipairs(_o8151) do
        if not table.find(_o8173, _o8175) then
          return false
        end
      end
      return true
    elseif _o8150 == "Submarine" then
      local _o8176 = _o8148:GetData("MarianaQuest.submarine_quest_finished")
      return _o8176 and _o8176.Value == true or table.find(FischLibrary:GetOwnedBoats(), "Submarine") ~= nil
    elseif _o8150 == "SubmarineTier" then
      local _o8177, _o8178 = {"Common", "Heat", "Ice", "Deep"}, _o8148:GetData("Cache.Submarine.Skin")
      return _o8178 ~= nil and (table.find(_o8177, _o8178.Value) or 0) >= (table.find(_o8177, _o8151) or #_o8177 + 1)
    elseif _o8150 == "Podium" then
      local _o8179 = _o8148:GetData("Cache.MarianaPodium." .. _o8151)
      return _o8179 ~= nil and _o8179.Value ~= ""
    elseif _o8150 == "Data" then
      local _o8180 = _o8148:GetData(_o8151)
      return _o8180 ~= nil and _o8180.Value == (_o8149[3] == nil and true or _o8149[3])
    elseif _o8150 == "Guide" then
      return _o8148:GetGuideIndex(_o8151) > #_o8148.QuestGuides[_o8151].Steps
    elseif _o8150 == "QuestStarted" then
      return _o8148:CallQuestShared("IsStarted", _o8151) == true or _o8148:CallQuestShared("IsRewardCollected", _o8151) == true
    elseif _o8150 == "QuestClaimed" then
      return _o8148:CallQuestShared("IsRewardCollected", _o8151) == true
    elseif _o8150 == "Objective" then
      if _o8148:CallQuestShared("IsRewardCollected", _o8151) or _o8148:CallQuestShared("IsFinished", _o8151) then
        return true
      end
      local _o8181 = _o8148:CallQuestShared("GetObjectiveValue", _o8151, _o8149[3])
      return _o8181 == true or typeof(_o8181) == "number" and typeof(_o8149[4]) == "number" and _o8181 >= _o8149[4]
    end
    return false
  end
  function _o8087.IsStepDone(_o8182, _o8183, _o8184)
    if _o8184 and _o8184[_o8183] then
      return true
    end
    if not _o8183.Done then
      return false
    end
    for _o8185, _o8186 in ipairs(_o8183.Done) do
      if not _o8182:IsCheckPassed(_o8186) then
        return false
      end
    end
    return true
  end
  function _o8087.GetGuideIndex(_o8187, _o8188, _o8189)
    local _o8190, _o8191 = _o8187.QuestGuides[_o8188].Steps, 1
    for _o8192 = #_o8190, 1, -1 do
      if _o8187:IsStepDone(_o8190[_o8192], _o8189) then
        _o8191 = _o8192 + 1
        break
      end
    end
    if _o8191 > #_o8190 then
      return _o8191
    end
    for _o8193 = 1, _o8191 - 1 do
      if _o8190[_o8193].Type == "Quest" and not _o8187:IsStepDone(_o8190[_o8193]) then
        return _o8193
      end
    end
    return _o8191
  end
  function _o8087.ResolveStep(_o8194, _o8195, _o8196)
    local _o8197 = _o8194.QuestGuides[_o8195].Steps[_o8194:GetGuideIndex(_o8195, _o8196)]
    if _o8197 and _o8197.Type == "Quest" then
      return _o8194:ResolveStep(_o8197.Quest, _o8196)
    end
    if _o8197 and _o8197.Type == "Choose" then
      local _o8198
      for _o8199, _o8200 in ipairs(_o8197.Options) do
        if not _o8194:IsStepDone(_o8200) then
          if not _o8200.When or _o8194:IsCheckPassed(_o8200.When) then
            return _o8200, _o8195
          end
          _o8198 = _o8198 or _o8200
        end
      end
      return _o8198 or _o8197, _o8195
    end
    return _o8197, _o8195
  end
  function _o8087.IsInsideZone(_o8201, _o8202, _o8203)
    local _o8204 = _o8202.CFrame:PointToObjectSpace(_o8203)
    return math.abs(_o8204.X) <= _o8202.Size.X / 2 and math.abs(_o8204.Z) <= _o8202.Size.Z / 2
  end
  function _o8087.CollectCages(_o8205, _o8206, _o8207)
    local _o8208 = 0
    for _o8209, _o8210 in pairs(_o8205:GetActiveCages()) do
      if (_o8210.pos.Position - _o8206).Magnitude < _o8207 then
        _o8208 = _o8208 + 1
        if _o8210.data.s == 2 and _o8210.prompt and not _o8210.pending then
          FischLibrary:PressPrompt(_o8210.prompt)
          task.wait(0.5)
        end
      end
    end
    return _o8208
  end
  function _o8087.ResolveNPC(_o8211, _o8212)
    local _o8213 = Services.Workspace.world:FindFirstChild("npcs")
    for _o8214, _o8215 in ipairs((_o8212.Tag or _o8212.NpcType) and _o8213 and _o8213:GetDescendants() or {}) do
      if _o8215:IsA("Model") and (_o8212.Tag and _o8215:GetAttribute("Nav/Tag") == _o8212.Tag or _o8212.NpcType and _o8215:GetAttribute("NpcType") == _o8212.NpcType) then
        return _o8215
      end
    end
    return _o8212.NPC
  end
  function _o8087.HoldItem(_o8216, _o8217)
    local _o8218 = FischLibrary:GetInventoryKey(_o8217)
    if _o8218 then
      FischLibrary:EquipInventoryItem(_o8218)
      task.wait(1)
    end
    return _o8218 ~= nil
  end
  function _o8087.GetRodWithDurability(_o8219, _o8220)
    local _o8221, _o8222, _o8223 = FischLibrary:GetLibraryModule("rods") or require(Services.ReplicatedStorage.shared.modules.library.rods), _o8220 - 1
    for _o8224, _o8225 in ipairs(FischLibrary:GetOwnedRods()) do
      local _o8226 = _o8221[_o8225] and _o8221[_o8225].Durability or 0
      if _o8226 > _o8222 then
        _o8223, _o8222 = _o8225, _o8226
      end
    end
    return _o8223
  end
  function _o8087.GetZoneDurability(_o8227, _o8228)
    local _o8229 = Services.Workspace:FindFirstChild("zones")
    local _o8230, _o8231, _o8232, _o8233 = _o8229 and _o8229:FindFirstChild("fishing"), require(Services.ReplicatedStorage.shared.modules.library.fish.zones), 80
    for _o8234, _o8235 in ipairs(_o8230 and _o8230:GetChildren() or {}) do
      if _o8235:IsA("BasePart") then
        local _o8236, _o8237 = _o8235.CFrame:PointToObjectSpace(_o8228), _o8235.Size / 2
        local _o8238 = Vector3.new(math.max(math.abs(_o8236.X) - _o8237.X, 0), math.max(math.abs(_o8236.Y) - _o8237.Y, 0), math.max(math.abs(_o8236.Z) - _o8237.Z, 0)).Magnitude
        if _o8238 < _o8232 then
          _o8233, _o8232 = _o8235, _o8238
        end
      end
    end
    local _o8239 = _o8233 and _o8231[_o8233.Name]
    return typeof(_o8239) == "table" and _o8239.RequiredDurability or 0
  end
  function _o8087.HoldRod(_o8240, _o8241)
    local _o8242 = FischLibrary:GetRodInHand()
    if _o8242 and _o8242.Name == _o8241 then
      return true
    end
    if FischLibrary:GetStat("rod") and FischLibrary:GetStat("rod").Value ~= _o8241 then
      FischLibrary:EquipRod(_o8241)
      task.wait(1.5)
    end
    local _o8243 = FischLibrary:GetRodInBackpack()
    if _o8243 then
      Utility:GetHumanoid():EquipTool(_o8243)
    end
    return _o8243 ~= nil and _o8243.Name == _o8241
  end
  function _o8087.IsDialogOpen(_o8244)
    return Utility:GetUserInterface():FindFirstChild("options") ~= nil
  end
  function _o8087.CloseDialog(_o8245, _o8246)
    local _o8247 = Utility:GetHumanoidRootPart()
    if not _o8247 or not _o8245:IsDialogOpen() then
      return true
    end
    local _o8248, _o8249 = _o8247.CFrame, os.clock()
    _o8247.CFrame = _o8248 + Vector3.new(0, 40, 0)
    repeat
      task.wait(0.20000000000000001)
      _o8247.CFrame = _o8248 + Vector3.new(0, 40, 0)
    until not _o8245:IsDialogOpen() or os.clock() - _o8249 > (_o8246 or 8)
    _o8247.CFrame = _o8248
    return not _o8245:IsDialogOpen()
  end
  function _o8087.OpenDialog(_o8250, _o8251, _o8252)
    local _o8253, _o8254, _o8255 = Utility:GetHumanoidRootPart(), FischLibrary:GetEvent("dialogstart"), typeof(_o8251) == "Instance" and _o8251 or FischLibrary:WaitForNPC(_o8251, _o8252)
    local _o8256 = _o8255 and _o8255:FindFirstChildWhichIsA("ProximityPrompt", true)
    if not _o8253 or not _o8254 or not _o8256 then
      return false
    end
    local _o8257 = false
    local _o8259, _o8260 = _o8254.OnClientEvent:Connect(function(_o8258)
      if _o8258 and _o8258.npc == _o8255 then
        _o8257 = true
      end
    end), _o8255:GetPivot()
    _o8253.CFrame = CFrame.lookAt(_o8260.Position + _o8260.LookVector * 4 + Vector3.new(0, 0.5, 0), _o8260.Position)
    task.wait(0.80000000000000004)
    for _o8261 = 1, 3 do
      FischLibrary:PressPrompt(_o8256)
      local _o8262 = os.clock()
      repeat
        task.wait(0.10000000000000001)
      until _o8257 or os.clock() - _o8262 > 2
      if _o8257 then
        break
      end
    end
    _o8259:Disconnect()
    return _o8257
  end
  function _o8087.FindDialogOption(_o8263, _o8264)
    local _o8265 = Utility:GetUserInterface():FindFirstChild("options")
    local _o8266, _o8267, _o8268 = _o8265 and _o8265:FindFirstChild("safezone"), string.lower(_o8264), nil
    for _o8269, _o8270 in ipairs(_o8266 and _o8266:GetChildren() or {}) do
      local _o8271 = _o8270:FindFirstChild("text", true)
      local _o8272, _o8273 = _o8271 and _o8271:IsA("TextLabel") and string.lower(_o8271.Text), _o8270:IsA("GuiButton") and _o8270 or _o8270:FindFirstChild("button", true)
      if _o8272 and string.gsub(_o8272, "^[%[\"%s]+", ""):gsub("[%]\"%s]+$", "") == _o8267 then
        return _o8273
      end
      if _o8272 and not _o8268 and string.find(_o8272, _o8267, 1, true) then
        _o8268 = _o8273
      end
    end
    return _o8268
  end
  function _o8087.ChooseDialogOption(_o8274, _o8275, _o8276)
    local _o8277, _o8278 = os.clock(), nil
    repeat
      task.wait(0.20000000000000001)
      _o8278 = _o8274:FindDialogOption(_o8275)
    until _o8278 or os.clock() - _o8277 > (_o8276 or 10)
    if not _o8278 then
      return false
    end
    task.wait(0.29999999999999999 + math.random() * 0.40000000000000002)
    for _o8279, _o8280 in ipairs(getconnections(_o8278.MouseButton1Click)) do
      if _o8280.Function then
        Utility:SecureCallFunction(_o8280.Function)
      end
    end
    return true
  end
  function _o8087.ApproachPrompt(_o8281, _o8282)
    local _o8283, _o8284 = Utility:GetHumanoidRootPart(), _o8282 and _o8282:FindFirstChildWhichIsA("ProximityPrompt", true)
    if not _o8283 or not _o8284 then
      return nil
    end
    local _o8285 = false
    local _o8287, _o8288 = Services.ProximityPromptService.PromptShown:Connect(function(_o8286)
      if _o8286 == _o8284 then
        _o8285 = true
      end
    end), _o8282:GetPivot().Position
    for _o8289, _o8290 in ipairs({Vector3.new(0, 3, -4), Vector3.new(0, 3, 4), Vector3.new(4, 3, 0), Vector3.new(-4, 3, 0)}) do
      _o8283.CFrame = CFrame.lookAt(_o8288 + _o8290, _o8288)
      local _o8291 = os.clock()
      repeat
        task.wait(0.10000000000000001)
      until _o8285 or os.clock() - _o8291 > 1.5
      if _o8285 then
        break
      end
    end
    _o8287:Disconnect()
    local _o8292 = _o8284.Parent
    local _o8293 = _o8292:IsA("BasePart") and _o8292.Position or _o8292:IsA("Attachment") and _o8292.WorldPosition or _o8282:GetPivot().Position
    return (_o8285 or (_o8283.Position - _o8293).Magnitude <= _o8284.MaxActivationDistance) and _o8284 or nil
  end
  function _o8087.FindWorldObject(_o8294, _o8295)
    local _o8296 = Services.Workspace.world
    for _o8297, _o8298 in ipairs(string.split(_o8295, ".")) do
      _o8296 = _o8296 and _o8296:FindFirstChild(_o8298)
    end
    return _o8296
  end
  function _o8087.StandOnBoat(_o8299, _o8300, _o8301)
    local _o8302, _o8303 = _o8300 and _o8300:FindFirstChild("Base"), Utility:GetHumanoidRootPart()
    if not _o8302 or not _o8303 then
      return false
    end
    if _o8301 then
      _o8302.AssemblyLinearVelocity = Vector3.zero
      _o8302.AssemblyAngularVelocity = Vector3.zero
      _o8302.CFrame = CFrame.lookAt(_o8302.Position, Vector3.new(_o8301.X, _o8302.Position.Y, _o8301.Z))
    end
    _o8303.AssemblyLinearVelocity = Vector3.zero
    _o8303.CFrame = CFrame.new(_o8302.Position + (_o8301 and _o8302.CFrame.LookVector * (_o8302.Size.Z / 2 - 3) or Vector3.zero) + Vector3.new(0, _o8302.Size.Y / 2 + 3, 0))
    return true
  end
  function _o8087.GetGroundedCFrame(_o8304, _o8305)
    local _o8306, _o8307, _o8308 = Utility:GetHumanoid(), Utility:GetHumanoidRootPart(), RaycastParams.new()
    _o8308.FilterType = Enum.RaycastFilterType.Exclude
    _o8308.FilterDescendantsInstances = {Utility:GetCharacter(), Services.Workspace.zones}
    _o8308.IgnoreWater = true
    local _o8309 = Services.Workspace:Raycast(_o8305.Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), _o8308)
    if not _o8309 or not _o8306 or not _o8307 then
      return _o8305
    end
    local _o8310 = _o8306.RigType == Enum.HumanoidRigType.R6 and _o8307.Size.Y / 2 + 2 or _o8306.HipHeight + _o8307.Size.Y / 2
    return _o8305.Rotation + _o8309.Position + Vector3.new(0, _o8310, 0)
  end
  function _o8087.GetKeystoneData(_o8311)
    local _o8312, _o8313 = pcall(function()
      return require(Services.ReplicatedStorage.client.legacyControllers.DataController).PlayerDataReplicator:Index({"LuminescentCavern"})
    end)
    return _o8312 and typeof(_o8313) == "table" and _o8313.KeystoneData or nil
  end
  function _o8087.FindKeystone(_o8314, _o8315)
    for _o8316, _o8317 in ipairs(Services.CollectionService:GetTagged("KeystoneSpawn")) do
      if _o8317:GetAttribute("UID") == _o8315 then
        return _o8317
      end
    end
    return nil
  end
  function _o8087.GetPedestalKeystone(_o8318, _o8319)
    local _o8321, _o8322 = pcall(function()
      local _o8320 = require(Services.ReplicatedStorage.client.legacyControllers.DataController).PlayerDataReplicator:Index({"LuminescentCavern"})
      return require(Services.ReplicatedStorage.shared.modules.LuminescentCavern).Functions.GetPedestalItemRequirement(_o8319:GetAttribute("UID"), _o8320)
    end)
    return _o8321 and _o8322 and _o8322 .. " Keystone" or nil
  end
  function _o8087.ThrowItem(_o8323, _o8324, _o8325)
    local _o8326, _o8327 = FischLibrary:FindBackpackTool(_o8324), FischLibrary:GetNet("RF/Throwable/Throw")
    if not _o8326 or not _o8327 or not _o8325 then
      return false
    end
    Utility:GetHumanoid():EquipTool(_o8326)
    task.wait(1)
    local _o8328, _o8329, _o8330 = pcall(_o8327.InvokeServer, _o8327, _o8325)
    task.wait(1)
    Utility:GetHumanoid():UnequipTools()
    return _o8328 and _o8329 ~= false, _o8330
  end
  function _o8087.FindAbundance(_o8331, _o8332)
    for _o8333, _o8334 in ipairs(Services.Workspace.zones.fishing:GetChildren()) do
      local _o8335 = _o8334:FindFirstChild("Abundance")
      if _o8334:IsA("BasePart") and _o8335 and _o8335.Value == _o8332 then
        return _o8334
      end
    end
    return nil
  end
  function _o8087.FindShoreStand(_o8336, _o8337)
    if not _o8337 then
      return nil
    end
    local _o8338, _o8339 = RaycastParams.new(), _o8337.Position.Y + _o8337.Size.Y / 2
    local _o8340, _o8341 = Vector3.new(_o8337.Position.X, _o8339, _o8337.Position.Z), math.max(_o8337.Size.X, _o8337.Size.Z) / 2
    _o8338.FilterType = Enum.RaycastFilterType.Exclude
    _o8338.FilterDescendantsInstances = {Services.Workspace.zones, Services.Workspace.active, Utility:GetCharacter()}
    _o8338.IgnoreWater = true
    for _o8342 = _o8341 + 2, _o8341 + 14, 2 do
      for _o8343 = 0, 345, 15 do
        local _o8344 = _o8340 + Vector3.new(math.cos(math.rad(_o8343)) * _o8342, 0, math.sin(math.rad(_o8343)) * _o8342)
        local _o8345 = Services.Workspace:Raycast(_o8344 + Vector3.new(0, 20, 0), Vector3.new(0, -40, 0), _o8338)
        if _o8345 and _o8345.Normal.Y > 0.69999999999999996 and _o8345.Position.Y > _o8339 - 1 and _o8345.Position.Y < _o8339 + 8 and not Services.Workspace:Raycast(_o8345.Position + Vector3.new(0, 0.5, 0), Vector3.new(0, 6, 0), _o8338) then
          return _o8345.Position + Vector3.new(0, 3, 0), _o8340
        end
      end
    end
    return nil
  end
  function _o8087.FindZonePart(_o8346, _o8347)
    for _o8348, _o8349 in ipairs(Services.Workspace.zones.fishing:GetChildren()) do
      if _o8349:IsA("BasePart") and table.find(_o8347, _o8349.Name) then
        return _o8349
      end
    end
    return nil
  end
  function _o8087.WaitForWorldObject(_o8350, _o8351, _o8352)
    local _o8353, _o8354 = os.clock(), _o8350:FindWorldObject(_o8351)
    while not _o8354 and os.clock() - _o8353 < (_o8352 or 6) do
      task.wait(0.20000000000000001)
      _o8354 = _o8350:FindWorldObject(_o8351)
    end
    return _o8354
  end
  function _o8087.PressWorldPrompt(_o8355, _o8356)
    local _o8357 = _o8355:ApproachPrompt(_o8355:WaitForWorldObject(_o8356))
    return _o8357 ~= nil and FischLibrary:PressPrompt(_o8357)
  end
  function _o8087.PlaceItem(_o8358, _o8359, _o8360, _o8361)
    local _o8362, _o8363 = FischLibrary:FindBackpackTool(_o8361), Services.Workspace.world:FindFirstChild(_o8359)
    local _o8364 = _o8363 and _o8363:FindFirstChild(_o8360, true)
    if not _o8362 or not _o8364 then
      return false
    end
    Utility:GetHumanoid():EquipTool(_o8362)
    task.wait(1.2)
    return FischLibrary:PressPrompt(_o8364)
  end
  function _o8087.GetCageId(_o8365, _o8366)
    local _o8367 = require(Services.ReplicatedStorage.shared.modules.library.crabcages)
    return _o8367.byName[_o8366] and _o8367.byName[_o8366].Id
  end
  function _o8087.GetActiveCages(_o8368)
    return require(Services.ReplicatedStorage.client.legacyControllers.CrabCageController).ActiveCages
  end
  function _o8087.GetCageSpots(_o8369, _o8370, _o8371, _o8372)
    local _o8373, _o8374, _o8375 = Services.ReplicatedStorage.shared.modules.SharedCrabCage, RaycastParams.new(), {}
    _o8374.FilterType = Enum.RaycastFilterType.Include
    _o8374.FilterDescendantsInstances = {Services.Workspace.zones.fishing}
    for _o8376 = 4, 12, 2 do
      for _o8377 = 0, 330, 30 do
        local _o8378 = Services.Workspace:Raycast(_o8370 + Vector3.new(math.cos(math.rad(_o8377)) * _o8376, 15, math.sin(math.rad(_o8377)) * _o8376), Vector3.new(0, -40, 0), _o8374)
        if _o8378 and (_o8378.Position - _o8370).Magnitude <= 15 then
          local _o8379 = _o8369:CallModule(_o8373, "RoundCFrame", _o8378.Position, CFrame.lookAt(_o8378.Position, _o8370))
          local _o8380 = _o8379 and _o8379[1]
          local _o8381 = _o8380 and _o8369:CallModule(_o8373, "OccupancyCheck", _o8380)
          local _o8382 = _o8381 and _o8381[1] and _o8369:CallModule(_o8373, "FindZone", _o8380, _o8371)
          if _o8382 and _o8382[1] then
            table.insert(_o8375, _o8380)
            if #_o8375 >= _o8372 then
              return _o8375
            end
          end
        end
      end
    end
    return _o8375
  end
  function _o8087.PlaceCage(_o8383, _o8384, _o8385)
    local _o8386 = FischLibrary:GetNet("RF/CrabCage/Place")
    if not _o8386 then
      return nil
    end
    local _o8387, _o8388, _o8389 = pcall(_o8386.InvokeServer, _o8386, _o8384, _o8385)
    return _o8387 and _o8388 or nil, _o8389
  end
  function _o8087.GetWaterFacing(_o8390, _o8391, _o8392)
    local _o8393 = _o8391.Position
    local _o8394 = _o8392 or FischLibrary:GetNearestZonePoint(_o8393, 150)
    local _o8395 = _o8394 and Vector3.new(_o8394.X, _o8393.Y, _o8394.Z)
    if not _o8395 or (_o8395 - _o8393).Magnitude < 2 then
      return _o8391
    end
    return CFrame.lookAt(_o8393, _o8395)
  end
  function _o8087.TravelTo(_o8396, _o8397)
    local _o8398 = typeof(_o8397) == "Vector3" and CFrame.new(_o8397) or _o8397
    if typeof(_o8398) ~= "CFrame" then
      return false
    end
    return FischLibrary:TeleportTo(_o8398, "Instant", 0)
  end
  return _o8087
end
_o6303["Games/Fisch/Loader.lua"] = function(...)
  return function(_o8399)
    local _o8400 = {MainTabGroup = _o8399:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o8399:TabGroup({Name = "Player"}), ThirdTabGroup = _o8399:TabGroup({Name = "Universal"}), FourthTabGroup = _o8399:TabGroup({Name = "Utilities"}), FifthTabGroup = _o8399:TabGroup({Name = "Settings"})}
    local _o8401 = {Fishing = _o8400.MainTabGroup:Tab({Name = "Fishing", Image = "rbxassetid://100043419497390"}), Boats = _o8400.MainTabGroup:Tab({Name = "Boats", Image = "rbxassetid://10734941354"}), Extras = _o8400.MainTabGroup:Tab({Name = "Extras", Image = "rbxassetid://95936003104347"}), Quests = _o8400.MainTabGroup:Tab({Name = "Quests", Image = "rbxassetid://10734943448"}), Player = _o8400.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o8400.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o8400.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o8400.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o8400.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o8400.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o8400.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o8400.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o8400.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o8400.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o8402 = {["Auto Fishing"] = _o8401.Fishing:Section({Side = "Left"}), ["Inventory Management"] = _o8401.Fishing:Section({Side = "Right"}), ["Rod Enchanting"] = _o8401.Fishing:Section({Side = "Right"}), ["Auto Fish Pools"] = _o8401.Fishing:Section({Side = "Right"}), ["Boat Management"] = _o8401.Boats:Section({Side = "Left"}), ["Boat Movement"] = _o8401.Boats:Section({Side = "Right"}), ["Boat Orbit"] = _o8401.Boats:Section({Side = "Right"}), ["Treasure Maps"] = _o8401.Extras:Section({Side = "Left"}), ["Catch Logs"] = _o8401.Extras:Section({Side = "Left"}), ["Shop Purchases"] = _o8401.Extras:Section({Side = "Right"}), ["Event Alerts"] = _o8401.Extras:Section({Side = "Right"}), ["Identity Masking"] = _o8401.Extras:Section({Side = "Right"}), ["Mock Mode"] = _o8401.Extras:Section({Side = "Right"}), ["Webhooks"] = _o8401.Extras:Section({Side = "Left"}), ["Minor Quests"] = _o8401.Quests:Section({Side = "Left"}), ["Major Quests"] = _o8401.Quests:Section({Side = "Left"}), ["Area Quests"] = _o8401.Quests:Section({Side = "Left"}), ["Limited Quests"] = _o8401.Quests:Section({Side = "Right"}), ["Challenges"] = _o8401.Quests:Section({Side = "Right"}), ["Reputation Quests"] = _o8401.Quests:Section({Side = "Right"}), ["Mastery Quests"] = _o8401.Quests:Section({Side = "Right"}), ["Character Enhancements"] = _o8401.Player:Section({Side = "Left"}), ["Client Movement"] = _o8401.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o8401.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o8401.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Game Teleports"] = _o8401.Teleport:Section({Side = "Left"}), ["Island Teleports"] = _o8401.Teleport:Section({Side = "Left"}), ["NPC Teleports"] = _o8401.Teleport:Section({Side = "Left"}), ["Rod Teleports"] = _o8401.Teleport:Section({Side = "Right"}), ["Item Teleports"] = _o8401.Teleport:Section({Side = "Right"}), ["Totem Teleports"] = _o8401.Teleport:Section({Side = "Right"}), ["Teleports"] = _o8401.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o8401.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Perception Options"] = _o8401.Visuals:Section({Side = "Right"}), ["Extrasensory Perception"] = _o8401.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o8401.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o8401.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o8401.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o8401.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o8401.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o8401.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o8401.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o8401.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o8401.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o8401.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o8401.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o8401.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o8401.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o8401.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o8401.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o8401.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o8401.Server:Section({Side = "Left"}), ["Server Information"] = _o8401.Server:Section({Side = "Left"}), ["Player Information"] = _o8401.Server:Section({Side = "Left"}), ["Staff Watch"] = _o8401.Server:Section({Side = "Right"}), ["Server Logs"] = _o8401.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o8401.Server:Section({Side = "Right"}), ["Developer Mode"] = _o8401.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o8401.Debug:Section({Side = "Right"}), ["Log Reports"] = _o8401.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o8401.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o8401.Settings:Section({Side = "Right"})}
    return {TabGroups = _o8400, AvailableTabs = _o8401, Sections = _o8402}
  end
end
_o6303["Games/Fisch/Pre.lua"] = function(...)
  if Utility:CancelIfMissing({"hookfunction", "getconnections", "getsenv"}) then
    return false
  end
  local _o8403 = os.clock()
  repeat
    task.wait()
  until Utility:GetUserInterface():FindFirstChild("loading") and Utility:GetUserInterface().loading.Enabled ~= true or os.clock() - _o8403 > 60
  local _o8404 = Services.ReplicatedStorage:FindFirstChild("UserGenerated")
  local _o8405 = _o8404 and _o8404:FindFirstChild("Analytics")
  local _o8406, _o8407 = _o8405 and _o8405:FindFirstChild("ClientRunner"), Services.ReplicatedStorage.events
  local _o8408 = _o8407:FindFirstChild("afk")
  if _o8408 then
    _o8408:FireServer(false)
    _o8408:Destroy()
    local _o8409 = Instance.new("RemoteEvent")
    _o8409.Name = "afk"
    _o8409.Parent = _o8407
  end
  if not getgenv().FischKickHooked then
    getgenv().FischKickHooked = true
    hookfunction(Utility:GetPlayer().Kick, function()
      return task.wait(9000000000)
    end)
  end
  if _o8406 then
    pcall(function()
      getsenv(_o8406).Send = function()
        return task.wait(9000000000)
      end
    end)
  end
  local _o8410 = _o8404 and _o8404:FindFirstChild("Observability")
  local _o8411, _o8412 = _o8410 and _o8410:FindFirstChild("Start"), _o8405 and _o8405:FindFirstChild("ClientKit")
  local _o8413, _o8414 = _o8412 and _o8412:FindFirstChild("LiveRequest"), _o8412 and _o8412:FindFirstChild("LiveResponse")
  if _o8411 then
    for _o8415, _o8416 in ipairs(getconnections(_o8411.OnClientEvent)) do
      _o8416:Disconnect()
    end
  end
  for _o8417, _o8418 in ipairs(getconnections(Utility:GetPlayer().Idled)) do
    local _o8419 = _o8418.Function and debug.info(_o8418.Function, "s")
    if _o8419 and string.find(_o8419, "AntiAfkIdleController", 1, true) then
      _o8418:Disconnect()
    end
  end
  if _o8413 and _o8414 then
    for _o8420, _o8421 in ipairs(getconnections(_o8413.OnClientEvent)) do
      local _o8422 = _o8421.Function
      local _o8423 = _o8422 and debug.info(_o8422, "s")
      if _o8423 and string.find(_o8423, "PerformanceSender", 1, true) then
        _o8421:Disconnect()
        _o8413.OnClientEvent:Connect(function(_o8424, _o8425, ...)
          if type(_o8424) ~= "string" or type(_o8425) ~= "string" then
            return
          end
          if _o8425 == "output" then
            _o8414:FireServer(_o8424, {logs = {}})
          elseif _o8425 == "microprofiler" then
            _o8414:FireServer(_o8424, {error = "libmp_unavailable"})
          else
            _o8422(_o8424, _o8425, ...)
          end
        end)
      end
    end
  end
  local _o8426 = require("Games/Fisch/Library/FischLibrary.lua")
  getgenv().FischLibrary = _o8426
  getgenv().FischQuests = require("Games/Fisch/Library/FischQuests.lua")
  Maid.GliderRestore = function()
    if not Utility or not Services then
      return
    end
    local _o8427 = _o8426:GetGliderController()
    if _o8427 and _o8427.BodyVelocity then
      pcall(function()
        _o8427.BodyVelocity.Parent = Utility:GetHumanoidRootPart()
      end)
    end
  end
  Maid.GliderGuard = Services.RunService.Heartbeat:Connect(function()
    if not Utility or not Services then
      return
    end
    local _o8428 = _o8426:GetGliderController()
    local _o8429, _o8430 = _o8428 and _o8428.BodyVelocity, _o8428 and _o8428.ActiveGlider and Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart() or nil
    if _o8429 and _o8429.Parent ~= _o8430 then
      pcall(function()
        _o8429.Parent = _o8430
      end)
    end
  end)
end
if type(_o6301) == "function" then
  _o6301(_o6303, _o6302, _o6304, _o6305)
end
return true
