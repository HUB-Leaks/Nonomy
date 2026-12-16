local _o8332 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o8333 = {}
local _o8334 = {}
local _o8335 = {["Games/99 Nights in the Forest/Features/Auto Collect Coins.lua"] = "Auto Collect", ["Games/99 Nights in the Forest/Features/Auto Collect Diamonds.lua"] = "Auto Collect", ["Games/99 Nights in the Forest/Features/Auto Collect Kids.lua"] = "Auto Collect", ["Games/99 Nights in the Forest/Features/Auto Eat.lua"] = "Auto Eat", ["Games/99 Nights in the Forest/Features/Auto Fuel Campfire.lua"] = "Auto Fuel Campfire", ["Games/99 Nights in the Forest/Features/Auto Plant.lua"] = "Auto Plant", ["Games/99 Nights in the Forest/Features/Auto Tree.lua"] = "Auto Tree", ["Games/99 Nights in the Forest/Features/Click Teleport Item.lua"] = "Click Teleport Item", ["Games/99 Nights in the Forest/Features/Fish Modification.lua"] = "Fish Modification", ["Games/99 Nights in the Forest/Features/Instant Interact.lua"] = "Instant Interact", ["Games/99 Nights in the Forest/Features/Items Teleporter.lua"] = "Items Teleporter", ["Games/99 Nights in the Forest/Features/Kill Aura.lua"] = "Kill Aura", ["Games/99 Nights in the Forest/Features/Open All Chest.lua"] = "Open All Chest", ["Games/99 Nights in the Forest/Features/Revive All Players.lua"] = "Revive All Players", ["Games/99 Nights in the Forest/Features/Unlock Map Fog.lua"] = "Unlock Map Fog"}
local _o8336 = {["Games/99 Nights in the Forest/Features/Auto Collect Coins.lua"] = {}, ["Games/99 Nights in the Forest/Features/Auto Collect Diamonds.lua"] = {}, ["Games/99 Nights in the Forest/Features/Auto Collect Kids.lua"] = {"fireproximityprompt"}, ["Games/99 Nights in the Forest/Features/Auto Eat.lua"] = {}, ["Games/99 Nights in the Forest/Features/Auto Fuel Campfire.lua"] = {}, ["Games/99 Nights in the Forest/Features/Auto Plant.lua"] = {}, ["Games/99 Nights in the Forest/Features/Auto Tree.lua"] = {}, ["Games/99 Nights in the Forest/Features/Click Teleport Item.lua"] = {}, ["Games/99 Nights in the Forest/Features/Fish Modification.lua"] = {}, ["Games/99 Nights in the Forest/Features/Instant Interact.lua"] = {}, ["Games/99 Nights in the Forest/Features/Items Teleporter.lua"] = {}, ["Games/99 Nights in the Forest/Features/Kill Aura.lua"] = {}, ["Games/99 Nights in the Forest/Features/Open All Chest.lua"] = {"fireproximityprompt"}, ["Games/99 Nights in the Forest/Features/Revive All Players.lua"] = {"fireproximityprompt"}, ["Games/99 Nights in the Forest/Features/Unlock Map Fog.lua"] = {"firetouchinterest"}}
_o8334["Games/99 Nights in the Forest/Features/Auto Collect Coins.lua"] = function(...)
  local _o8337 = "Auto Collect"
  Sections[_o8337]:Toggle({Name = "Enable Collect Coins", KeybindEnabled = true, Default = false, Callback = function(_o8338)
    if not _o8338 then
      Utility:KillMaidInstance("AutoCollectCoins")
      return
    end
    Maid.AutoCollectCoins = task.spawn(function()
      local _o8339, _o8340 = Services.ReplicatedStorage.RemoteEvents.RequestCollectCoints, setmetatable({}, {__mode = "k"})
      while task.wait(0.25) do
        local _o8341 = NonomyLibrary:ReturnFeatures()
        if not _o8341["Auto_Collect_Coins_Toggle"].State then
          return
        end
        for _o8342, _o8343 in ipairs(Services.Workspace.Items:GetChildren()) do
          if not _o8340[_o8343] and _o8343.Name:lower():match("coin") then
            _o8340[_o8343] = true
            pcall(function()
              _o8339:InvokeServer(_o8343)
            end)
          end
        end
      end
    end)
  end}, "Auto_Collect_Coins_Toggle")
end
_o8334["Games/99 Nights in the Forest/Features/Auto Collect Diamonds.lua"] = function(...)
  local _o8344 = "Auto Collect"
  Sections[_o8344]:Toggle({Name = "Enable Collect Diamonds", KeybindEnabled = true, Default = false, Callback = function(_o8345)
    if not _o8345 then
      Utility:KillMaidInstance("AutoCollectDiamonds")
      return
    end
    Maid.AutoCollectDiamonds = task.spawn(function()
      local _o8346, _o8347 = Services.ReplicatedStorage.RemoteEvents.RequestTakeDiamonds, setmetatable({}, {__mode = "k"})
      while task.wait(0.25) do
        local _o8348 = NonomyLibrary:ReturnFeatures()
        if not _o8348["Auto_Collect_Diamonds_Toggle"].State then
          return
        end
        for _o8349, _o8350 in ipairs(Services.Workspace.Items:GetChildren()) do
          if not _o8347[_o8350] and NightsLibrary.IsCollectableDiamond(_o8350) then
            _o8347[_o8350] = true
            _o8346:FireServer(_o8350)
            task.wait(0.050000000000000003)
          end
        end
      end
    end)
  end}, "Auto_Collect_Diamonds_Toggle")
end
_o8334["Games/99 Nights in the Forest/Features/Auto Collect Kids.lua"] = function(...)
  local _o8351 = "Auto Collect"
  Sections[_o8351]:Toggle({Name = "Enable Collect Lost Children", KeybindEnabled = true, Default = false, Callback = function(_o8352)
    if not _o8352 then
      Utility:KillMaidInstance("AutoCollectKids")
      return
    end
    Maid.AutoCollectKids = task.spawn(function()
      while task.wait(0.10000000000000001) do
        local _o8353 = NonomyLibrary:ReturnFeatures()
        if not _o8353["EnableCollectLostChildren"].State then
          return
        end
        for _o8354, _o8355 in pairs(NightsLibrary.GetLostChildren()) do
          local _o8356, _o8357, _o8358 = Utility:GetHumanoidRootPart(), _o8355:FindFirstChildWhichIsA("ProximityPrompt", true), _o8355:GetAttribute("Lost")
          if _o8356 and _o8355.PrimaryPart and _o8357 and _o8358 ~= false and not NightsLibrary.IsInMainFireOuterTouchZone(_o8355) then
            local _o8359, _o8360 = _o8356.CFrame, NightsLibrary.GetCurrentSack()
            if _o8360 then
              Services.ReplicatedStorage.RemoteEvents.EquipItemHandle:FireServer("FireAllClients", _o8360)
            end
            _o8356.CFrame = _o8355.PrimaryPart.CFrame * CFrame.new(0, 0, 3)
            task.wait(0.20000000000000001)
            fireproximityprompt(_o8357)
            task.wait(0.20000000000000001)
            _o8356.CFrame = _o8359
            task.wait(0.20000000000000001)
          end
        end
      end
    end)
  end}, "EnableCollectLostChildren")
end
_o8334["Games/99 Nights in the Forest/Features/Auto Eat.lua"] = function(...)
  local _o8361 = "Auto Eat"
  Sections[_o8361]:Toggle({Name = "Enable Auto Eat", KeybindEnabled = true, Default = false, Callback = function(_o8362)
    if not _o8362 then
      Utility:KillMaidInstance("AutoEat")
      return
    end
    Maid.AutoEat = task.spawn(function()
      local _o8363 = Services.ReplicatedStorage.RemoteEvents.RequestConsumeItem
      while task.wait(1) do
        local _o8364 = false
        repeat
          local _o8365 = NonomyLibrary:ReturnFeatures()
          if not _o8365["Enable_Auto_Eat"].State then
            return
          end
          local _o8366 = Utility:GetPlayer()
          local _o8367 = _o8366 and _o8366:GetAttribute("Hunger")
          if typeof(_o8367) ~= "number" or _o8367 > _o8365["Hunger_Threshold"]:GetValue() then
            _o8364 = true
            break
          end
          local _o8368, _o8369 = _o8365["Eat_Any_Food"].State, NightsLibrary.BuildSelectedMap(_o8365["Whitelisted_Foods"]:GetSelected())
          for _o8370, _o8371 in ipairs(Services.Workspace.Items:GetChildren()) do
            local _o8372 = _o8368 and _o8371:GetAttribute("RestoreHunger") ~= nil or _o8369[_o8371.Name]
            if _o8371:IsA("Model") and _o8372 and NightsLibrary.IsItemLoaded(_o8371) then
              pcall(function()
                _o8363:InvokeServer(_o8371)
              end)
              break
            end
          end
          _o8364 = true
        until true
        if not _o8364 then
          break
        end
      end
    end)
  end}, "Enable_Auto_Eat")
  Sections[_o8361]:CheckBox({Name = "Eat Any Food", Default = false, Callback = function(_o8373)
  end}, "Eat_Any_Food")
  Sections[_o8361]:Divider()
  Sections[_o8361]:Slider({Name = "Hunger Threshold", DisplayMethod = "Round", Minimum = 1, Maximum = 200, Default = 100, Callback = function(_o8374)
  end}, "Hunger_Threshold")
  Sections[_o8361]:Dropdown({Name = "Whitelisted Foods", Search = true, Multi = true, Required = true, Options = NightsLibrary.GetFoodNames(), Default = {"Cooked Morsel"}, Callback = function(_o8375)
  end}, "Whitelisted_Foods")
  Sections[_o8361]:SubLabel({Text = "Selected foods must be on the ground."})
end
_o8334["Games/99 Nights in the Forest/Features/Auto Fuel Campfire.lua"] = function(...)
  local _o8376 = "Auto Fuel Campfire"
  Sections[_o8376]:Toggle({Name = "Enable Auto Fuel Campfire", KeybindEnabled = true, Default = false, Callback = function(_o8377)
    if not _o8377 then
      Utility:KillMaidInstance("AutoFuelCampfire")
      return
    end
    Maid.AutoFuelCampfire = task.spawn(function()
      local _o8378 = Services.ReplicatedStorage:WaitForChild("RemoteEvents")
      local _o8379, _o8380 = _o8378:WaitForChild("RequestStartDraggingItem"), _o8378:WaitForChild("StopDraggingItem")
      while task.wait(0.10000000000000001) do
        local _o8381 = false
        repeat
          local _o8382 = NonomyLibrary:ReturnFeatures()
          if not _o8382["Enable_Auto_Fuel_Campfire"].State then
            return
          end
          local _o8383, _o8384 = NightsLibrary.GetCampfire(), NightsLibrary.GetCampfireFuelPercentage()
          if not _o8383 or not _o8384 or _o8384 >= _o8382["Target_Fuel_Level"]:GetValue() then
            task.wait(0.5)
            _o8381 = true
            break
          end
          local _o8385, _o8386, _o8387 = _o8382["Use_Any_Fuel"].State, NightsLibrary.BuildSelectedMap(_o8382["Whitelisted_Fuels"]:GetSelected()), _o8383.CFrame * CFrame.new(0, NightsLibrary.FuelDropHeight, 0)
          for _o8388, _o8389 in ipairs(Services.Workspace.Items:GetChildren()) do
            local _o8390 = _o8385 and NightsLibrary.IsBurnableItem(_o8389) or _o8386[_o8389.Name]
            if _o8390 and NightsLibrary.IsItemLoaded(_o8389) then
              _o8379:FireServer(_o8389)
              task.wait(0.050000000000000003)
              if NightsLibrary.MoveItemTo(_o8389, _o8387) then
                task.wait(0.050000000000000003)
                _o8380:FireServer(_o8389)
                task.wait(0.10000000000000001)
              else
                _o8380:FireServer(_o8389)
              end
              if NightsLibrary.GetCampfireFuelPercentage() >= _o8382["Target_Fuel_Level"]:GetValue() then
                break
              end
            end
          end
          _o8381 = true
        until true
        if not _o8381 then
          break
        end
      end
    end)
  end}, "Enable_Auto_Fuel_Campfire")
  Sections[_o8376]:CheckBox({Name = "Use Any Fuel", Default = true, Callback = function(_o8391)
  end}, "Use_Any_Fuel")
  Sections[_o8376]:Divider()
  Sections[_o8376]:Slider({Name = "Target Fuel Level", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 50, Callback = function(_o8392)
  end}, "Target_Fuel_Level")
  Sections[_o8376]:Dropdown({Name = "Whitelisted Fuels", Search = true, Multi = true, Required = true, Options = NightsLibrary.GetFuelNames(), Default = 1, Callback = function(_o8393)
  end}, "Whitelisted_Fuels")
end
_o8334["Games/99 Nights in the Forest/Features/Auto Plant.lua"] = function(...)
  local _o8394 = "Auto Plant"
  Sections[_o8394]:Toggle({Name = "Enable Auto Plant", KeybindEnabled = true, Default = false, Callback = function(_o8395)
    if not _o8395 then
      Utility:KillMaidInstance("AutoPlantToggle")
      return
    end
    Maid.AutoPlantToggle = task.spawn(function()
      local _o8396 = Services.ReplicatedStorage.RemoteEvents.RequestPlantItem
      while task.wait(0.10000000000000001) do
        local _o8397 = NonomyLibrary:ReturnFeatures()
        if not _o8397["Auto_Plant_Toggle"].State then
          return
        end
        local _o8398, _o8399 = Utility:OptionSelected(_o8397["Planting_Mode"]:GetOptions()) or "At Player Position", Utility:GetHumanoidRootPart()
        for _o8400, _o8401 in ipairs(Services.Workspace.Items:GetChildren()) do
          if _o8401.Name == "Sapling" and NightsLibrary.IsItemLoaded(_o8401) then
            local _o8402
            if _o8398 == "At Player Position" then
              if not _o8399 then
                break
              end
              _o8402 = NightsLibrary.GetGroundFromPosition(_o8399.Position)
            else
              _o8402 = NightsLibrary.GetGroundFromSapling(_o8401)
            end
            if _o8402 then
              pcall(function()
                _o8396:InvokeServer(_o8401, _o8402)
              end)
            end
          end
        end
        if _o8397["Auto_Plant_Use_Interval"].State then
          task.wait(_o8397["Auto_Plant_Interval"]:GetValue())
        end
      end
    end)
  end}, "Auto_Plant_Toggle")
  Sections[_o8394]:CheckBox({Name = "Use Interval", Default = true, Callback = function(_o8403)
  end}, "Auto_Plant_Use_Interval")
  Sections[_o8394]:Divider()
  Sections[_o8394]:Slider({Name = "Auto Plant Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.40000000000000002, Callback = function(_o8404)
  end}, "Auto_Plant_Interval")
  Sections[_o8394]:Dropdown({Name = "Planting Mode", Search = true, Multi = false, Required = true, Options = {"At Player Position", "At Sapling Position"}, Default = 2, Callback = function(_o8405)
  end}, "Planting_Mode")
end
_o8334["Games/99 Nights in the Forest/Features/Auto Tree.lua"] = function(...)
  local _o8406 = "Auto Tree"
  Sections[_o8406]:Toggle({Name = "Enable Auto Tree", KeybindEnabled = true, Default = false, Callback = function(_o8407)
    if not _o8407 then
      Utility:KillMaidInstance("AutoTreeToggle")
      local _o8408 = NonomyLibrary:ReturnFeatures()
      if _o8408["TreeProgressBar"] then
        _o8408["TreeProgressBar"]:UpdateName("Auto Tree Stopped.")
        _o8408["TreeProgressBar"]:SetProgress(0)
      end
      NightsLibrary.ClearHighlights("Tree")
      return
    end
    Maid.AutoTreeToggle = task.spawn(function()
      local _o8409, _o8410 = Services.ReplicatedStorage.RemoteEvents.EquipItemHandle, Services.ReplicatedStorage.RemoteEvents.ToolDamageObject
      while task.wait(0.10000000000000001) do
        local _o8411 = false
        repeat
          local _o8412 = NonomyLibrary:ReturnFeatures()
          if not _o8412["EnableAutoTree"].State then
            return
          end
          local _o8413, _o8414, _o8415, _o8416 = _o8412["TreeProgressBar"], _o8412["Auto_Tree_Use_Highlight"].State, Utility:GetHumanoidRootPart(), NightsLibrary.GetAxe()
          local _o8417 = _o8415 and _o8416 and NightsLibrary.FocusedTree(_o8412["Auto_Tree_Range"]:GetValue())
          if not _o8417 then
            if _o8413 then
              _o8413:UpdateName("Waiting For Tree..")
              _o8413:SetProgress(0)
            end
            NightsLibrary.UpdateFocusedHighlight(nil)
            task.wait(0.40000000000000002)
            _o8411 = true
            break
          end
          _o8409:FireServer("FireAllClients", _o8416)
          _o8410:InvokeServer(_o8417, _o8416, NightsLibrary.RemoteTimeAndId(), _o8415.CFrame)
          if _o8413 then
            _o8413:UpdateName("Chopping " .. _o8417.Name .. "..")
            _o8413:SetProgress(NightsLibrary.GetTreeProgress(_o8417))
          end
          if _o8414 then
            NightsLibrary.UpdateFocusedHighlight(_o8417, _o8412["Auto_Tree_Highlight_Color"].Color)
          else
            NightsLibrary.UpdateFocusedHighlight(nil)
          end
          if _o8412["Auto_Tree_Use_Interval"].State then
            task.wait(_o8412["Auto_Tree_Interval"]:GetValue())
          end
          _o8411 = true
        until true
        if not _o8411 then
          break
        end
      end
    end)
  end}, "EnableAutoTree")
  Sections[_o8406]:CheckBox({Name = "Use Interval", Default = false, Callback = function(_o8418)
  end}, "Auto_Tree_Use_Interval")
  Sections[_o8406]:CheckBox({Name = "Use Highlight", Default = true, Callback = function(_o8419)
  end}, "Auto_Tree_Use_Highlight")
  Sections[_o8406]:Divider()
  Sections[_o8406]:Slider({Name = "Auto Tree Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o8420)
  end}, "Auto_Tree_Interval")
  Sections[_o8406]:Slider({Name = "Auto Tree Range", DisplayMethod = "Round", Minimum = 1, Maximum = 80, Default = 80, Callback = function(_o8421)
  end}, "Auto_Tree_Range")
  Sections[_o8406]:ColorPicker({Name = "Highlight Color", Default = Color3.fromRGB(124, 233, 255), Callback = function(_o8422)
  end}, "Auto_Tree_Highlight_Color")
  Sections[_o8406]:Divider()
  Sections[_o8406]:ProgressBar({Name = "Waiting For Tree", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "TreeProgressBar")
end
_o8334["Games/99 Nights in the Forest/Features/Click Teleport Item.lua"] = function(...)
  local _o8423 = "Click Teleport Item"
  Sections[_o8423]:Toggle({Name = "Enable Teleport Item On Click", KeybindEnabled = true, Default = false, PremiumFeature = true, Callback = function(_o8424)
    if not _o8424 then
      Utility:KillMaidInstance("ItemDragButton1Up")
      return
    end
    local _o8425 = Utility:GetPlayer():GetMouse()
    Maid.ItemDragButton1Up = _o8425.Button1Up:Connect(function()
      local _o8426 = NonomyLibrary:ReturnFeatures()
      if not _o8426["Enable_Item_Drag"].State then
        return
      end
      local _o8427, _o8428 = NightsLibrary.GetItemFromPart(_o8425.Target), Utility:OptionSelected(_o8426["Item_Teleport_Mode"]:GetOptions())
      local _o8429 = _o8427 and _o8428 and NightsLibrary.IsItemLoaded(_o8427) and NightsLibrary.GetItemTeleportTargetCFrame(_o8428, Vector3.new(_o8426[_o8428 .. "_X_Offset"]:GetValue(), _o8426[_o8428 .. "_Y_Offset"]:GetValue(), _o8426[_o8428 .. "_Z_Offset"]:GetValue()))
      if not _o8429 then
        return
      end
      local _o8430 = Services.ReplicatedStorage:WaitForChild("RemoteEvents")
      local _o8431, _o8432 = _o8430:WaitForChild("RequestStartDraggingItem"), _o8430:WaitForChild("StopDraggingItem")
      _o8431:FireServer(_o8427)
      task.wait()
      local _o8433 = NightsLibrary.MoveItemTo(_o8427, _o8429)
      task.wait(0.074999999999999997)
      _o8432:FireServer(_o8427)
      if _o8433 then
        Utility:Notify("Click Teleport Item", "Teleported " .. _o8427.Name .. " to " .. _o8428 .. ".")
      else
        Utility:Notify("Click Teleport Item", _o8427.Name .. " could not be moved.")
      end
    end)
  end}, "Enable_Item_Drag")
  Sections[_o8423]:Label({Text = "Use the offsets setting from left side"})
  Sections[_o8423]:Dropdown({Name = "Teleport Target", Search = true, Multi = false, Required = true, Options = {"Self", "Campfire", "Scrapper"}, Default = 1, Callback = function(_o8434)
  end}, "Item_Teleport_Mode")
end
_o8334["Games/99 Nights in the Forest/Features/Fish Modification.lua"] = function(...)
  local _o8435 = "Fish Modification"
  Sections[_o8435]:Toggle({Name = "No Fish Minigame", KeybindEnabled = true, Default = false, PremiumFeature = true, Callback = function(_o8436)
    local _o8437 = NightsLibrary.GetFishingRodClass()
    if not _o8437 then
      Utility:Notify("Fish Modification", "Fishing Rod module not found.")
      return
    end
    if not _o8436 then
      local _o8438 = Maid.FishingRodHooks
      if _o8438 then
        _o8437.Activate = _o8438.Activate
        _o8437.StartCatchTimer = _o8438.StartCatchTimer
        _o8437.Reel = _o8438.Reel
        _o8437.OnUnequip = _o8438.OnUnequip
      end
      Maid.FishingRodHooks = nil
      NightsLibrary.CloseFishingMinigame()
      return
    end
    if Maid.FishingRodHooks then
      return
    end
    Maid.FishingRodHooks = {Activate = _o8437.Activate, StartCatchTimer = _o8437.StartCatchTimer, Reel = _o8437.Reel, OnUnequip = _o8437.OnUnequip}
    local _o8439 = Maid.FishingRodHooks
    function _o8437.Activate(_o8440)
      if NightsLibrary.IsRodBusy(_o8440) then
        return _o8439.Activate(_o8440)
      end
      if _o8440.State == "Idle" then
        return _o8440:Cast()
      elseif _o8440.State == "Casting" or _o8440.State == "Fishing" then
        return _o8440:Reel()
      end
      return _o8439.Activate(_o8440)
    end
    function _o8437.StartCatchTimer(_o8441, _o8442, _o8443)
      if NightsLibrary.IsRodBusy(_o8441) then
        return _o8439.StartCatchTimer(_o8441, _o8442, _o8443)
      end
      local _o8444 = NightsLibrary.GetFishingClient()
      local _o8445, _o8446 = pcall(function()
        return _o8444.Events.StartCatchTimer:InvokeServer(_o8441.RealModel, _o8442, _o8443)
      end)
      if not (_o8441.Equipped and _o8441.State == "Fishing") then
        return
      end
      NightsLibrary.CloseFishingMinigame()
      if _o8445 and _o8446 and _o8446.Item then
        _o8441.HookedItem = _o8446.Item
        _o8441.ItemCaught = true
        _o8441.CatchProgress = _o8441.CatchGoal or 1
        pcall(function()
          _o8444.Events.ConfirmCatchItem:FireServer()
        end)
        pcall(function()
          _o8444.Sound.Play("FishCatch", {Volume = 0.5, Replicate = true, ReplicationProperties = {Instance = Utility:GetPlayer().Character and Utility:GetPlayer().Character:FindFirstChild("Head"), Volume = 0.40000000000000002}})
        end)
      end
      return _o8441:Reel()
    end
    function _o8437.Reel(_o8447)
      NightsLibrary.CloseFishingMinigame()
      return _o8439.Reel(_o8447)
    end
    function _o8437.OnUnequip(_o8448)
      NightsLibrary.CloseFishingMinigame()
      return _o8439.OnUnequip(_o8448)
    end
  end}, "No_Fish_Minigame")
end
_o8334["Games/99 Nights in the Forest/Features/Instant Interact.lua"] = function(...)
  local _o8449 = "Instant Interact"
  Sections[_o8449]:Toggle({Name = "Instant Interact", KeybindEnabled = true, Default = false, Callback = function(_o8450)
    if not _o8450 then
      Utility:KillMaidInstance("InstantInteractConnection")
      return
    end
    Maid.InstantInteractConnection = Services.ProximityPromptService.PromptButtonHoldBegan:Connect(function(_o8451)
      local _o8452 = NonomyLibrary:ReturnFeatures()
      if not _o8452["Instant_Interact"].State then
        return
      end
      local _o8453, _o8454, _o8455 = _o8451.HoldDuration, _o8451.RequiresLineOfSight, _o8451.MaxActivationDistance
      _o8451.HoldDuration = 0
      _o8451.RequiresLineOfSight = false
      _o8451.MaxActivationDistance = math.huge
      _o8451:InputHoldBegin()
      if _o8452["Instant_Interact_Use_Interval"].State then
        task.wait(_o8452["Interact_Interval"]:GetValue())
      else
        task.wait(0.10000000000000001)
      end
      _o8451:InputHoldEnd()
      _o8451.HoldDuration = _o8453
      _o8451.RequiresLineOfSight = _o8454
      _o8451.MaxActivationDistance = _o8455
    end)
  end}, "Instant_Interact")
  Sections[_o8449]:CheckBox({Name = "Use Interval", Default = false, Callback = function(_o8456)
  end}, "Instant_Interact_Use_Interval")
  Sections[_o8449]:Divider()
  Sections[_o8449]:Slider({Name = "Interact Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o8457)
  end}, "Interact_Interval")
end
_o8334["Games/99 Nights in the Forest/Features/Items Teleporter.lua"] = function(...)
  local _o8458 = "Items Teleporter"
  Sections[_o8458]:Button({Name = "Teleport Items To Self", KeybindEnabled = true, Callback = function()
    local _o8459 = NonomyLibrary:ReturnFeatures()
    local _o8460, _o8461 = NightsLibrary.BuildSelectedMap(_o8459["Items_To_Teleport"]:GetSelected()), NightsLibrary.GetItemTeleportTargetCFrame("Self", Vector3.new(_o8459["Self_X_Offset"]:GetValue(), _o8459["Self_Y_Offset"]:GetValue(), _o8459["Self_Z_Offset"]:GetValue()))
    if not _o8461 then
      Utility:Notify("Items Teleporter", "Teleport target is unavailable.")
      if _o8459["Item_Teleport_Progress"] then
        _o8459["Item_Teleport_Progress"]:UpdateName("Teleport target is unavailable.")
        _o8459["Item_Teleport_Progress"]:SetProgress(0)
      end
      return
    end
    local _o8462 = Services.ReplicatedStorage:WaitForChild("RemoteEvents")
    local _o8463, _o8464, _o8465, _o8466, _o8467 = _o8462:WaitForChild("RequestStartDraggingItem"), _o8462:WaitForChild("StopDraggingItem"), _o8459["Item_Teleport_Progress"], {}, 0
    for _o8468, _o8469 in ipairs(Services.Workspace.Items:GetChildren()) do
      if _o8460[_o8469.Name] then
        if not NightsLibrary.IsItemLoaded(_o8469) then
          _o8467 = _o8467 + 1
        elseif NightsLibrary.IsInsideFog(_o8469) then
          table.insert(_o8466, _o8469)
        end
      end
    end
    local _o8470 = 0
    for _o8471, _o8472 in ipairs(_o8466) do
      if _o8465 then
        _o8465:UpdateName(("Teleporting %s (%d/%d)"):format(_o8472.Name, _o8471, #_o8466))
        _o8465:SetProgress(_o8471 / #_o8466 * 100)
      end
      _o8463:FireServer(_o8472)
      task.wait(0.029999999999999999)
      if NightsLibrary.MoveItemTo(_o8472, _o8461) then
        _o8470 = _o8470 + 1
      end
      task.wait(0.070000000000000007)
      _o8464:FireServer(_o8472)
    end
    local _o8473 = NightsLibrary.BuildTeleportSummary("Self", _o8470, _o8467)
    if _o8465 then
      _o8465:UpdateName(_o8473)
      _o8465:SetProgress(#_o8466 > 0 and 100 or 0)
    end
    Utility:Notify("Items Teleporter", _o8473)
  end}, "Teleport_Items_To_Self")
  Sections[_o8458]:CheckBox({Name = "Show Visual Offsets | Self", Default = false, Callback = function(_o8474)
    if not _o8474 then
      Utility:KillMaidInstance("ShowVisualOffsetsSelf")
      if NightsLibrary.TeleportPreviewParts.Self then
        NightsLibrary.TeleportPreviewParts.Self:Destroy()
        NightsLibrary.TeleportPreviewParts.Self = nil
      end
      return
    end
    Maid.ShowVisualOffsetsSelf = task.spawn(function()
      while task.wait(0.10000000000000001) do
        local _o8475 = NonomyLibrary:ReturnFeatures()
        if not _o8475["Show_Visual_Offsets_Self"].State then
          return
        end
        local _o8476 = NightsLibrary.GetItemTeleportTargetCFrame("Self", Vector3.new(_o8475["Self_X_Offset"]:GetValue(), _o8475["Self_Y_Offset"]:GetValue(), _o8475["Self_Z_Offset"]:GetValue()))
        if _o8476 then
          NightsLibrary.CreateTeleportPreviewPart("Self", _o8476)
        elseif NightsLibrary.TeleportPreviewParts.Self then
          NightsLibrary.TeleportPreviewParts.Self:Destroy()
          NightsLibrary.TeleportPreviewParts.Self = nil
        end
      end
    end)
  end}, "Show_Visual_Offsets_Self")
  Sections[_o8458]:Slider({Name = "Self X Offset", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 0, Callback = function(_o8477)
  end}, "Self_X_Offset")
  Sections[_o8458]:Slider({Name = "Self Y Offset", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 15, Callback = function(_o8478)
  end}, "Self_Y_Offset")
  Sections[_o8458]:Slider({Name = "Self Z Offset", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 0, Callback = function(_o8479)
  end}, "Self_Z_Offset")
  Sections[_o8458]:Divider()
  Sections[_o8458]:Button({Name = "Teleport Items To Campfire", KeybindEnabled = true, Callback = function()
    local _o8480 = NonomyLibrary:ReturnFeatures()
    local _o8481, _o8482 = NightsLibrary.BuildSelectedMap(_o8480["Items_To_Teleport"]:GetSelected()), NightsLibrary.GetItemTeleportTargetCFrame("Campfire", Vector3.new(_o8480["Campfire_X_Offset"]:GetValue(), _o8480["Campfire_Y_Offset"]:GetValue(), _o8480["Campfire_Z_Offset"]:GetValue()))
    if not _o8482 then
      Utility:Notify("Items Teleporter", "Teleport target is unavailable.")
      if _o8480["Item_Teleport_Progress"] then
        _o8480["Item_Teleport_Progress"]:UpdateName("Teleport target is unavailable.")
        _o8480["Item_Teleport_Progress"]:SetProgress(0)
      end
      return
    end
    local _o8483 = Services.ReplicatedStorage:WaitForChild("RemoteEvents")
    local _o8484, _o8485, _o8486, _o8487, _o8488 = _o8483:WaitForChild("RequestStartDraggingItem"), _o8483:WaitForChild("StopDraggingItem"), _o8480["Item_Teleport_Progress"], {}, 0
    for _o8489, _o8490 in ipairs(Services.Workspace.Items:GetChildren()) do
      if _o8481[_o8490.Name] then
        if not NightsLibrary.IsItemLoaded(_o8490) then
          _o8488 = _o8488 + 1
        elseif NightsLibrary.IsInsideFog(_o8490) then
          table.insert(_o8487, _o8490)
        end
      end
    end
    local _o8491 = 0
    for _o8492, _o8493 in ipairs(_o8487) do
      if _o8486 then
        _o8486:UpdateName(("Teleporting %s (%d/%d)"):format(_o8493.Name, _o8492, #_o8487))
        _o8486:SetProgress(_o8492 / #_o8487 * 100)
      end
      _o8484:FireServer(_o8493)
      task.wait(0.029999999999999999)
      if NightsLibrary.MoveItemTo(_o8493, _o8482) then
        _o8491 = _o8491 + 1
      end
      task.wait(0.070000000000000007)
      _o8485:FireServer(_o8493)
    end
    local _o8494 = NightsLibrary.BuildTeleportSummary("Campfire", _o8491, _o8488)
    if _o8486 then
      _o8486:UpdateName(_o8494)
      _o8486:SetProgress(#_o8487 > 0 and 100 or 0)
    end
    Utility:Notify("Items Teleporter", _o8494)
  end}, "Teleport_Items_To_Campfire")
  Sections[_o8458]:CheckBox({Name = "Show Visual Offsets | Campfire", Default = false, Callback = function(_o8495)
    if not _o8495 then
      Utility:KillMaidInstance("ShowVisualOffsetsCampfire")
      if NightsLibrary.TeleportPreviewParts.Campfire then
        NightsLibrary.TeleportPreviewParts.Campfire:Destroy()
        NightsLibrary.TeleportPreviewParts.Campfire = nil
      end
      return
    end
    Maid.ShowVisualOffsetsCampfire = task.spawn(function()
      while task.wait(0.10000000000000001) do
        local _o8496 = NonomyLibrary:ReturnFeatures()
        if not _o8496["Show_Visual_Offsets_Campfire"].State then
          return
        end
        local _o8497 = NightsLibrary.GetItemTeleportTargetCFrame("Campfire", Vector3.new(_o8496["Campfire_X_Offset"]:GetValue(), _o8496["Campfire_Y_Offset"]:GetValue(), _o8496["Campfire_Z_Offset"]:GetValue()))
        if _o8497 then
          NightsLibrary.CreateTeleportPreviewPart("Campfire", _o8497)
        elseif NightsLibrary.TeleportPreviewParts.Campfire then
          NightsLibrary.TeleportPreviewParts.Campfire:Destroy()
          NightsLibrary.TeleportPreviewParts.Campfire = nil
        end
      end
    end)
  end}, "Show_Visual_Offsets_Campfire")
  Sections[_o8458]:Slider({Name = "Campfire X Offset", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 0, Callback = function(_o8498)
  end}, "Campfire_X_Offset")
  Sections[_o8458]:Slider({Name = "Campfire Y Offset", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 15, Callback = function(_o8499)
  end}, "Campfire_Y_Offset")
  Sections[_o8458]:Slider({Name = "Campfire Z Offset", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 0, Callback = function(_o8500)
  end}, "Campfire_Z_Offset")
  Sections[_o8458]:Divider()
  Sections[_o8458]:Button({Name = "Teleport Items To Scrapper", KeybindEnabled = true, Callback = function()
    local _o8501 = NonomyLibrary:ReturnFeatures()
    local _o8502, _o8503 = NightsLibrary.BuildSelectedMap(_o8501["Items_To_Teleport"]:GetSelected()), NightsLibrary.GetItemTeleportTargetCFrame("Scrapper", Vector3.new(_o8501["Scrapper_X_Offset"]:GetValue(), _o8501["Scrapper_Y_Offset"]:GetValue(), _o8501["Scrapper_Z_Offset"]:GetValue()))
    if not _o8503 then
      Utility:Notify("Items Teleporter", "Teleport target is unavailable.")
      if _o8501["Item_Teleport_Progress"] then
        _o8501["Item_Teleport_Progress"]:UpdateName("Teleport target is unavailable.")
        _o8501["Item_Teleport_Progress"]:SetProgress(0)
      end
      return
    end
    local _o8504 = Services.ReplicatedStorage:WaitForChild("RemoteEvents")
    local _o8505, _o8506, _o8507, _o8508, _o8509 = _o8504:WaitForChild("RequestStartDraggingItem"), _o8504:WaitForChild("StopDraggingItem"), _o8501["Item_Teleport_Progress"], {}, 0
    for _o8510, _o8511 in ipairs(Services.Workspace.Items:GetChildren()) do
      if _o8502[_o8511.Name] then
        if not NightsLibrary.IsItemLoaded(_o8511) then
          _o8509 = _o8509 + 1
        elseif NightsLibrary.IsInsideFog(_o8511) then
          table.insert(_o8508, _o8511)
        end
      end
    end
    local _o8512 = 0
    for _o8513, _o8514 in ipairs(_o8508) do
      if _o8507 then
        _o8507:UpdateName(("Teleporting %s (%d/%d)"):format(_o8514.Name, _o8513, #_o8508))
        _o8507:SetProgress(_o8513 / #_o8508 * 100)
      end
      _o8505:FireServer(_o8514)
      task.wait(0.029999999999999999)
      if NightsLibrary.MoveItemTo(_o8514, _o8503) then
        _o8512 = _o8512 + 1
      end
      task.wait(0.070000000000000007)
      _o8506:FireServer(_o8514)
    end
    local _o8515 = NightsLibrary.BuildTeleportSummary("Scrapper", _o8512, _o8509)
    if _o8507 then
      _o8507:UpdateName(_o8515)
      _o8507:SetProgress(#_o8508 > 0 and 100 or 0)
    end
    Utility:Notify("Items Teleporter", _o8515)
  end}, "Teleport_Items_To_Scrapper")
  Sections[_o8458]:CheckBox({Name = "Show Visual Offsets | Scrapper", Default = false, Callback = function(_o8516)
    if not _o8516 then
      Utility:KillMaidInstance("ShowVisualOffsetsScrapper")
      if NightsLibrary.TeleportPreviewParts.Scrapper then
        NightsLibrary.TeleportPreviewParts.Scrapper:Destroy()
        NightsLibrary.TeleportPreviewParts.Scrapper = nil
      end
      return
    end
    Maid.ShowVisualOffsetsScrapper = task.spawn(function()
      while task.wait(0.10000000000000001) do
        local _o8517 = NonomyLibrary:ReturnFeatures()
        if not _o8517["Show_Visual_Offsets_Scrapper"].State then
          return
        end
        local _o8518 = NightsLibrary.GetItemTeleportTargetCFrame("Scrapper", Vector3.new(_o8517["Scrapper_X_Offset"]:GetValue(), _o8517["Scrapper_Y_Offset"]:GetValue(), _o8517["Scrapper_Z_Offset"]:GetValue()))
        if _o8518 then
          NightsLibrary.CreateTeleportPreviewPart("Scrapper", _o8518)
        elseif NightsLibrary.TeleportPreviewParts.Scrapper then
          NightsLibrary.TeleportPreviewParts.Scrapper:Destroy()
          NightsLibrary.TeleportPreviewParts.Scrapper = nil
        end
      end
    end)
  end}, "Show_Visual_Offsets_Scrapper")
  Sections[_o8458]:Slider({Name = "Scrapper X Offset", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 0, Callback = function(_o8519)
  end}, "Scrapper_X_Offset")
  Sections[_o8458]:Slider({Name = "Scrapper Y Offset", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 15, Callback = function(_o8520)
  end}, "Scrapper_Y_Offset")
  Sections[_o8458]:Slider({Name = "Scrapper Z Offset", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 0, Callback = function(_o8521)
  end}, "Scrapper_Z_Offset")
  Sections[_o8458]:Divider()
  Sections[_o8458]:Button({Name = "Clear Selection", KeybindEnabled = true, Callback = function()
    local _o8522 = NonomyLibrary:ReturnFeatures()
    _o8522["Items_To_Teleport"]:UpdateSelection({})
    _o8522["Item_Teleport_Preset"]:UpdateSelection({})
  end}, "Clear_Selection")
  Sections[_o8458]:Dropdown({Name = "Selection Preset", Search = true, Multi = true, Required = false, Options = NightsLibrary.GetPresetNames(), Default = {}, Callback = function(_o8523)
    local _o8524 = NonomyLibrary:ReturnFeatures()
    local _o8525, _o8526 = _o8524["Item_Teleport_Preset"], _o8524["Items_To_Teleport"]
    if not _o8525 or not _o8526 then
      return
    end
    local _o8527 = NightsLibrary.GetItemsForPresets(_o8525:GetSelected())
    _o8526:UpdateSelection(_o8527)
    if #_o8527 > 0 then
      local _o8528, _o8529 = NightsLibrary.BuildSelectedMap(_o8526:GetSelected()), 0
      for _o8530 in pairs(_o8528) do
        _o8529 = _o8529 + 1
      end
      Utility:Notify("Items Teleporter", ("Preset selected %d item%s."):format(_o8529, _o8529 == 1 and "" or "s"))
    end
  end}, "Item_Teleport_Preset")
  Sections[_o8458]:Dropdown({Name = "Items To Teleport", Search = true, Multi = true, Required = false, Options = NightsLibrary.GetGameItemNames(), Default = {}, Callback = function(_o8531)
  end}, "Items_To_Teleport")
  Sections[_o8458]:Divider()
  Sections[_o8458]:ProgressBar({Name = "Waiting For Teleport", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Item_Teleport_Progress")
end
_o8334["Games/99 Nights in the Forest/Features/Kill Aura.lua"] = function(...)
  local _o8532 = "Kill Aura"
  Sections[_o8532]:Toggle({Name = "Enable Kill Aura", KeybindEnabled = true, Default = false, Callback = function(_o8533)
    if not _o8533 then
      Utility:KillMaidInstance("KillAuraToggle")
      NightsLibrary.ClearHighlights("Mob")
      return
    end
    Maid.KillAuraToggle = task.spawn(function()
      local _o8534, _o8535 = Services.ReplicatedStorage.RemoteEvents.EquipItemHandle, Services.ReplicatedStorage.RemoteEvents.ToolDamageObject
      while task.wait(0.10000000000000001) do
        local _o8536 = false
        repeat
          local _o8537 = NonomyLibrary:ReturnFeatures()
          if not _o8537["KillAuraToggle"].State then
            return
          end
          local _o8538, _o8539, _o8540 = _o8537["Kill_Aura_Use_Highlight"].State, NightsLibrary.GetBestWeapon(), Utility:GetHumanoidRootPart()
          if not _o8539 or not _o8540 then
            NightsLibrary.ClearHighlights("Mob")
            task.wait(0.40000000000000002)
            _o8536 = true
            break
          end
          local _o8541 = NightsLibrary.GetMobsInRange(_o8537["Kill_Aura_Range"]:GetValue())
          if #_o8541 == 0 then
            NightsLibrary.ClearHighlights("Mob")
            _o8536 = true
            break
          end
          if _o8538 then
            NightsLibrary.UpdateFocusedHighlight(_o8541, _o8537["Kill_Aura_Highlight_Color"].Color, "Mob")
          else
            NightsLibrary.ClearHighlights("Mob")
          end
          _o8534:FireServer("FireAllClients", _o8539)
          local _o8542 = _o8540.CFrame
          for _o8543, _o8544 in ipairs(_o8541) do
            _o8535:InvokeServer(_o8544, _o8539, NightsLibrary.RemoteTimeAndId(), _o8542)
          end
          if _o8537["Kill_Aura_Use_Interval"].State then
            task.wait(_o8537["Kill_Aura_Interval"]:GetValue())
          end
          _o8536 = true
        until true
        if not _o8536 then
          break
        end
      end
    end)
  end}, "KillAuraToggle")
  Sections[_o8532]:CheckBox({Name = "Use Interval", Default = false, Callback = function(_o8545)
  end}, "Kill_Aura_Use_Interval")
  Sections[_o8532]:CheckBox({Name = "Use Highlight", Default = true, Callback = function(_o8546)
  end}, "Kill_Aura_Use_Highlight")
  Sections[_o8532]:Divider()
  Sections[_o8532]:Slider({Name = "Kill Aura Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o8547)
  end}, "Kill_Aura_Interval")
  Sections[_o8532]:Slider({Name = "Kill Aura Range", DisplayMethod = "Round", Minimum = 1, Maximum = 80, Default = 80, Callback = function(_o8548)
  end}, "Kill_Aura_Range")
  Sections[_o8532]:ColorPicker({Name = "Highlight Color", Default = Color3.fromRGB(124, 233, 255), Callback = function(_o8549)
  end}, "Kill_Aura_Highlight_Color")
end
_o8334["Games/99 Nights in the Forest/Features/Open All Chest.lua"] = function(...)
  local _o8550 = "Open All Chest"
  Sections[_o8550]:Toggle({Name = "Enable Chest Opener", KeybindEnabled = true, Default = false, Callback = function(_o8551)
    if not _o8551 then
      Utility:KillMaidInstance("OpenAllChestToggle")
      return
    end
    NightsLibrary.OpenedChestCount = 0
    NightsLibrary.OpenedChestNames = {}
    NightsLibrary.OpenedChestRegistry = {}
    NonomyLibrary:ReturnFeatures()["Open_Chest_Stats"]:UpdateBody(NightsLibrary.BuildChestStatsText())
    Maid.OpenAllChestToggle = task.spawn(function()
      while task.wait(0.10000000000000001) do
        local _o8552 = false
        repeat
          local _o8553 = NonomyLibrary:ReturnFeatures()
          if not _o8553["Open_All_Chest_Toggle"].State then
            return
          end
          if not Utility:GetHumanoidRootPart() then
            _o8552 = true
            break
          end
          for _o8554, _o8555 in ipairs(Services.Workspace.Items:GetChildren()) do
            local _o8556 = _o8555:IsA("Model") and _o8555.PrimaryPart
            local _o8557 = _o8556 and _o8556:FindFirstChild("ProximityAttachment")
            local _o8558 = _o8557 and _o8557:FindFirstChild("ProximityInteraction")
            if _o8558 and _o8555.Name:lower():match("chest") then
              fireproximityprompt(_o8558)
              if not NightsLibrary.OpenedChestRegistry[_o8555] then
                NightsLibrary.OpenedChestRegistry[_o8555] = true
                NightsLibrary.OpenedChestCount = NightsLibrary.OpenedChestCount + 1
                NightsLibrary.OpenedChestNames[_o8555.Name] = (NightsLibrary.OpenedChestNames[_o8555.Name] or 0) + 1
                NonomyLibrary:ReturnFeatures()["Open_Chest_Stats"]:UpdateBody(NightsLibrary.BuildChestStatsText())
              end
              if _o8553["Open_All_Chest_Use_Interval"].State then
                task.wait(_o8553["Open_All_Chest_Interval"]:GetValue())
              end
            end
          end
          _o8552 = true
        until true
        if not _o8552 then
          break
        end
      end
    end)
  end}, "Open_All_Chest_Toggle")
  Sections[_o8550]:CheckBox({Name = "Use Interval", Default = false, Callback = function(_o8559)
  end}, "Open_All_Chest_Use_Interval")
  Sections[_o8550]:Divider()
  Sections[_o8550]:Slider({Name = "Open All Chest Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o8560)
  end}, "Open_All_Chest_Interval")
  Sections[_o8550]:Paragraph({Header = "Chest Stats", Body = "Turn on Chest Opener to start"}, "Open_Chest_Stats")
end
_o8334["Games/99 Nights in the Forest/Features/Revive All Players.lua"] = function(...)
  local _o8561 = "Revive All Players"
  Sections[_o8561]:Toggle({Name = "Enable Auto Revive All Players", KeybindEnabled = true, Default = false, Callback = function(_o8562)
    if not _o8562 then
      Utility:KillMaidInstance("ReviveAllPlayersToggle")
      NightsLibrary.RestorePrint(Maid.RevivePrintFilter)
      Maid.RevivePrintFilter = nil
      return
    end
    if not NightsLibrary.GetReviveItem() then
      Utility:Notify("Revive All Players", "No Bandage or MedKit in your inventory.")
    end
    Maid.RevivePrintFilter = {}
    NightsLibrary.SuppressPrintMessage(Maid.RevivePrintFilter, "Attempt revive")
    Maid.ReviveAllPlayersToggle = task.spawn(function()
      while task.wait(1) do
        local _o8563 = false
        repeat
          local _o8564 = NonomyLibrary:ReturnFeatures()
          if not _o8564["Enable_Auto_Revive_All_Players"].State then
            return
          end
          if not Utility:GetHumanoidRootPart() or not NightsLibrary.GetReviveItem() then
            _o8563 = true
            break
          end
          for _o8565, _o8566 in ipairs(NightsLibrary.GetDownedBodyPrompts()) do
            fireproximityprompt(_o8566)
          end
          _o8563 = true
        until true
        if not _o8563 then
          break
        end
      end
    end)
  end}, "Enable_Auto_Revive_All_Players")
  Sections[_o8561]:Button({Name = "Revive All Players", KeybindEnabled = true, Callback = function()
    if not Utility:GetHumanoidRootPart() then
      return
    end
    if not NightsLibrary.GetReviveItem() then
      Utility:Notify("Revive All Players", "No Bandage or MedKit in your inventory.")
      return
    end
    local _o8567 = {}
    NightsLibrary.SuppressPrintMessage(_o8567, "Attempt revive")
    for _o8568, _o8569 in ipairs(NightsLibrary.GetDownedBodyPrompts()) do
      fireproximityprompt(_o8569)
    end
    NightsLibrary.RestorePrint(_o8567)
  end}, "Revive_All_Players_Button")
  Sections[_o8561]:SubLabel({Text = "Require Bandage"})
end
_o8334["Games/99 Nights in the Forest/Features/Unlock Map Fog.lua"] = function(...)
  local _o8570 = "Unlock Map Fog"
  Sections[_o8570]:Toggle({Name = "Enable Unlock Map Fog", KeybindEnabled = true, Default = false, Callback = function(_o8571)
    if not _o8571 then
      Utility:KillMaidInstance("UnlockMapFog")
      return
    end
    Maid.UnlockMapFog = task.spawn(function()
      while task.wait(0.5) do
        local _o8572 = false
        repeat
          local _o8573 = NonomyLibrary:ReturnFeatures()
          if not _o8573["Enable_Unlock_Map_Fog"].State then
            return
          end
          local _o8574, _o8575 = Utility:GetHumanoidRootPart(), Services.Workspace.Map:FindFirstChild("Boundaries")
          if not _o8574 or not _o8575 then
            _o8572 = true
            break
          end
          for _o8576, _o8577 in ipairs(_o8575:GetChildren()) do
            if _o8577.Name == "Part" then
              pcall(function()
                firetouchinterest(_o8574, _o8577, 0)
                task.wait()
                firetouchinterest(_o8574, _o8577, 1)
              end)
            end
          end
          _o8572 = true
        until true
        if not _o8572 then
          break
        end
      end
    end)
  end}, "Enable_Unlock_Map_Fog")
end
_o8334["Games/99 Nights in the Forest/Library/NightsLibrary.lua"] = function(...)
  local _o8578 = {}
  _o8578.RemoteCallCount = _o8578.RemoteCallCount or 0
  _o8578.TreeHighlightRegistry = _o8578.TreeHighlightRegistry or {}
  _o8578.MobHighlightRegistry = _o8578.MobHighlightRegistry or {}
  _o8578.TeleportPreviewParts = _o8578.TeleportPreviewParts or {}
  _o8578.OpenedChestCount = _o8578.OpenedChestCount or 0
  _o8578.OpenedChestNames = _o8578.OpenedChestNames or {}
  _o8578.OpenedChestRegistry = _o8578.OpenedChestRegistry or {}
  _o8578.AxeTiers = {"Chainsaw", "Strong Axe", "Ice Axe", "Good Axe", "Old Axe"}
  _o8578.PriorityWeapons = {"Obsidiron Hammer", "Cultist King Mace", "Morningstar", "Infernal Sword", "Poison Spear", "Trident", "Ice Sword", "Katana", "Spear"}
  _o8578.DefaultTreeRange = 80
  _o8578.SmallTreeMaxHealth = 50
  _o8578.BigTreeMaxHealth = 1750
  _o8578.FogBoundsCache = _o8578.FogBoundsCache or {}
  _o8578.TreeCache = _o8578.TreeCache or {Time = 0, Trees = {}}
  _o8578.TreeCacheLifetime = 5
  _o8578.FuelDropHeight = 12
  _o8578.GroundRayHeights = {100, 5, 0}
  _o8578.GroundRayLength = 500
  _o8578.UnattackableAttributes = {"NotAttackable", "NotDamageable", "CanBeBagged", "Rescued", "Tamed"}
  _o8578.UnattackableTags = {"ChildNPC", "PeltTrader", "Deer", "TamedAnimal"}
  _o8578.UnattackableTypes = {["Lost Child"] = true, ["Kiwi"] = true}
  _o8578.TreeFolders = {"Foliage", "Landmarks"}
  _o8578.FoodNames = {"Apple", "BBQ Ribs", "Berry", "Berry Juice", "Cake", "Candy Apple", "Candy Corn", "Carrot", "Carrot Cake", "Casserole", "Char", "Chili", "Clownfish", "Cooked Char", "Cooked Clownfish", "Cooked Eel", "Cooked Lava Eel", "Cooked Lionfish", "Cooked Mackerel", "Cooked Morsel", "Cooked Ribs", "Cooked Salmon", "Cooked Shark", "Cooked Steak", "Cooked Swordfish", "Cooked Turkey Leg", "Corn", "Corn on the Cob", "Cotton Candy", "Eel", "Hearty Stew", "Hearty Thanksgiving Meal", "Jar o' Jelly", "Jellyfish", "Lava Eel", "Lionfish", "Mackerel", "Meat? Sandwich", "Morsel", "Morsel?", "Pumpkin", "Pumpkin Pie", "Pumpkin Soup", "Ribs", "Roast Turkey", "Salmon", "Seafood Chowder", "Shark", "Spicy Swordfish", "Steak", "Steak Dinner", "Stew", "Stuffed Peppers", "Stuffing", "Stuffing Bowl", "Sweet Potato", "Sweet Potato Pie", "Swordfish", "Turkey Leg", "Turkey Legs"}
  _o8578.KnownItemNames = {"Alpha Wolf Pelt", "Anvil Back", "Anvil Base", "Anvil Front", "Arctic Fox Pelt", "Bandage", "Bear Pelt", "Berry Seeds", "Biofuel", "Blue Key", "Bolt", "Broken Fan", "Broken Microwave", "Bunny Foot", "Chainsaw", "Chair", "Chili Seeds", "Coal", "Crossbow Cultist", "Cultist", "Cultist Experiment", "Cultist Gem", "Cultist King Antler", "Cultist Prototype", "Firefly Seeds", "Flower Seeds", "Forest Gem Fragment", "Frog Key", "Fuel Canister", "Gold Shard", "Good Axe", "Good Rod", "Good Sack", "Good Taming Flute", "Grey Key", "Halloween Candle", "Ice Axe", "Infernal Sack", "Log", "Mammoth Tusk", "Medkit", "Metal Chair", "Meteor Shard", "Oil Barrel", "Old Axe", "Old Car Engine", "Old Radio", "Old Rod", "Old Sack", "Old Taming Flute", "Polar Bear Pelt", "Raw Obsidiron Ore", "Red Key", "Revolver Ammo", "Rifle Ammo", "Sapling", "Scorpion Shell", "Sheet Metal", "Strong Axe", "Strong Rod", "Strong Taming Flute", "Tyre", "UFO Component", "UFO Junk", "UFO Scrap", "Washing Machine", "Wolf Pelt", "Yellow Key"}
  _o8578.ScrapNames = {"Anvil Back", "Anvil Base", "Anvil Front", "Biofuel", "Bolt", "Broken Fan", "Broken Microwave", "Metal Chair", "Old Car Engine", "Old Radio", "Sheet Metal", "Tyre", "UFO Component", "UFO Junk", "UFO Scrap", "Washing Machine"}
  _o8578.PeltNames = {"Alpha Wolf Pelt", "Arctic Fox Pelt", "Bear Pelt", "Bunny Foot", "Mammoth Tusk", "Polar Bear Pelt", "Scorpion Shell", "Wolf Pelt"}
  _o8578.ValuableNames = {"Cultist Gem", "Forest Gem Fragment", "Gold Shard", "Meteor Shard", "Raw Obsidiron Ore"}
  _o8578.NotForBurningTags = {"Plantable", "Acorn", "SeedBox"}
  _o8578.ReviveItemNames = {"Bandage", "MedKit"}
  _o8578.PlayerItemContainers = {"Inventory", "Backpack"}
  _o8578.KeyNames = {"Blue Key", "Frog Key", "Grey Key", "Red Key", "Yellow Key"}
  _o8578.ToolNames = {"Chainsaw", "Good Axe", "Good Rod", "Good Sack", "Good Taming Flute", "Ice Axe", "Infernal Sack", "Old Axe", "Old Rod", "Old Sack", "Old Taming Flute", "Strong Axe", "Strong Rod", "Strong Taming Flute"}
  _o8578.SupplyNames = {"Bandage", "Medkit", "Revolver Ammo", "Rifle Ammo", "Berry Seeds", "Chili Seeds", "Firefly Seeds", "Flower Seeds", "Sapling"}
  _o8578.ItemPresets = {{Name = "Fuel", Key = "FuelNames"}, {Name = "Food", Key = "FoodNames"}, {Name = "Scraps", Key = "ScrapNames"}, {Name = "Pelts", Key = "PeltNames"}, {Name = "Valuables", Key = "ValuableNames"}, {Name = "Keys", Key = "KeyNames"}, {Name = "Tools", Key = "ToolNames"}, {Name = "Supplies", Key = "SupplyNames"}}
  _o8578.ItemNamesCache = _o8578.ItemNamesCache or {}
  _o8578.FuelNames = {"Chair", "Coal", "Crossbow Cultist", "Cultist", "Cultist Experiment", "Cultist King Antler", "Cultist Prototype", "Fuel Canister", "Log", "Metal Chair", "Oil Barrel"}
  function _o8578.NormalizeName(_o8579)
    return ((tostring(_o8579 or ""):gsub("%s", ""))):lower()
  end
  function _o8578.BuildSelectedMap(_o8580)
    local _o8581 = {}
    if typeof(_o8580) == "table" then
      for _o8582, _o8583 in ipairs(_o8580) do
        _o8581[_o8583] = true
      end
    elseif typeof(_o8580) == "string" then
      _o8581[_o8580] = true
    end
    return _o8581
  end
  function _o8578.GetModelParts(_o8584)
    local _o8585 = {}
    if not _o8584 then
      return _o8585
    end
    local _o8586, _o8587 = {_o8584}, 1
    while _o8587 <= #_o8586 do
      local _o8588 = _o8586[_o8587]
      _o8587 = _o8587 + 1
      for _o8589, _o8590 in ipairs(_o8588:GetChildren()) do
        if _o8590:IsA("BasePart") then
          table.insert(_o8585, _o8590)
        end
        if #_o8590:GetChildren() > 0 then
          table.insert(_o8586, _o8590)
        end
      end
    end
    return _o8585
  end
  function _o8578.GetGameItemNames()
    if #_o8578.ItemNamesCache > 0 then
      return _o8578.ItemNamesCache
    end
    local _o8591 = {}
    for _o8592, _o8593 in ipairs(_o8578.KnownItemNames) do
      _o8591[_o8593] = true
    end
    for _o8594, _o8595 in ipairs(_o8578.FoodNames) do
      _o8591[_o8595] = true
    end
    for _o8596, _o8597 in ipairs(_o8578.FuelNames) do
      _o8591[_o8597] = true
    end
    local _o8598 = Services.ReplicatedStorage:FindFirstChild("Databases")
    if _o8598 then
      local _o8599 = _o8598:FindFirstChild("HotbarIcons")
      if _o8599 then
        local _o8600, _o8601 = pcall(function()
          return require(_o8599).Icons
        end)
        if _o8600 and typeof(_o8601) == "table" then
          for _o8602 in pairs(_o8601) do
            if typeof(_o8602) == "string" then
              _o8591[_o8602] = true
            end
          end
        end
      end
      local _o8603 = _o8598:FindFirstChild("Recipes")
      if _o8603 then
        local _o8604, _o8605 = pcall(function()
          return require(_o8603)
        end)
        if _o8604 and typeof(_o8605) == "table" then
          for _o8606, _o8607 in pairs(_o8605) do
            if typeof(_o8606) == "string" and _o8606 ~= "Types" then
              _o8591[_o8606] = true
            end
            if typeof(_o8607) == "table" then
              for _o8608 in pairs(_o8607) do
                if typeof(_o8608) == "string" then
                  _o8591[_o8608] = true
                end
              end
            end
          end
        end
      end
    end
    local _o8609 = {}
    for _o8610 in pairs(_o8591) do
      table.insert(_o8609, _o8610)
    end
    table.sort(_o8609)
    _o8578.ItemNamesCache = _o8609
    return _o8609
  end
  function _o8578.GetPresetNames()
    local _o8611 = {}
    for _o8612, _o8613 in ipairs(_o8578.ItemPresets) do
      table.insert(_o8611, _o8613.Name)
    end
    return _o8611
  end
  function _o8578.GetItemsForPresets(_o8614)
    local _o8615, _o8616, _o8617 = _o8578.BuildSelectedMap(_o8614), {}, {}
    for _o8618, _o8619 in ipairs(_o8578.ItemPresets) do
      if _o8615[_o8619.Name] then
        for _o8620, _o8621 in ipairs(_o8578[_o8619.Key]) do
          if not _o8617[_o8621] then
            _o8617[_o8621] = true
            table.insert(_o8616, _o8621)
          end
        end
      end
    end
    table.sort(_o8616)
    return _o8616
  end
  function _o8578.GetFuelNames()
    local _o8622 = table.clone(_o8578.FuelNames)
    table.sort(_o8622)
    return _o8622
  end
  function _o8578.GetFoodNames()
    local _o8623 = table.clone(_o8578.FoodNames)
    table.sort(_o8623)
    return _o8623
  end
  function _o8578.BuildTeleportSummary(_o8624, _o8625, _o8626)
    if _o8625 == 0 and _o8626 == 0 then
      return "No selected items found."
    end
    local _o8627 = ("Teleported %d item%s to %s."):format(_o8625, _o8625 == 1 and "" or "s", _o8624)
    if _o8626 > 0 then
      _o8627 = _o8627 .. (" %d too far to load."):format(_o8626)
    end
    return _o8627
  end
  function _o8578.GetItemFromPart(_o8628)
    local _o8629 = Services.Workspace:FindFirstChild("Items")
    if not _o8628 or not _o8629 then
      return nil
    end
    local _o8630 = _o8628
    while _o8630 and _o8630.Parent do
      if _o8630.Parent == _o8629 then
        return _o8630
      end
      _o8630 = _o8630.Parent
    end
    return nil
  end
  function _o8578.GetFishingClient()
    local _o8631 = Utility:GetPlayer():FindFirstChild("PlayerScripts")
    local _o8632 = _o8631 and _o8631:FindFirstChild("Client")
    if not _o8632 then
      return nil
    end
    local _o8633, _o8634 = pcall(require, _o8632)
    return _o8633 and _o8634 or nil
  end
  function _o8578.GetFishingRodClass()
    local _o8635 = Services.ReplicatedStorage:FindFirstChild("Tools")
    local _o8636 = _o8635 and _o8635:FindFirstChild("Fishing Rod")
    if not _o8636 then
      return nil
    end
    local _o8637, _o8638 = pcall(require, _o8636)
    return _o8637 and _o8638 or nil
  end
  function _o8578.IsRodBusy(_o8639)
    local _o8640 = _o8639 and _o8639.RealModel
    if not _o8640 then
      return false
    end
    return _o8640:GetAttribute("Upgrading") == true or _o8640:GetAttribute("LocalUpgrading") == true
  end
  function _o8578.CloseFishingMinigame()
    pcall(function()
      Services.RunService:UnbindFromRenderStep("FishingCatchMinigame")
    end)
    local _o8641 = _o8578.GetFishingClient()
    local _o8642 = _o8641 and _o8641.Interface and _o8641.Interface.FishingCatchFrame
    if _o8642 then
      _o8642.Visible = false
    end
  end
  function _o8578.GetItemRootPart(_o8643)
    if not _o8643 then
      return nil
    end
    if _o8643:IsA("BasePart") then
      return _o8643
    end
    return _o8643:FindFirstChild("HumanoidRootPart", true) or _o8643.PrimaryPart or _o8643:FindFirstChildWhichIsA("BasePart", true)
  end
  function _o8578.IsItemLoaded(_o8644)
    return _o8578.GetItemRootPart(_o8644) ~= nil
  end
  function _o8578.IsBurnableItem(_o8645)
    local _o8646 = _o8645:GetAttribute("BurnFuel")
    if typeof(_o8646) ~= "number" or _o8646 <= 0 then
      return false
    end
    for _o8647, _o8648 in ipairs(_o8578.NotForBurningTags) do
      if _o8645:HasTag(_o8648) then
        return false
      end
    end
    return (_o8645:GetAttribute("Wet") or 0) < 1
  end
  function _o8578.MoveItemTo(_o8649, _o8650)
    local _o8651 = _o8578.GetItemRootPart(_o8649)
    if not _o8651 or not _o8650 then
      return false
    end
    local _o8652, _o8653 = _o8651.CFrame, {}
    for _o8654, _o8655 in ipairs(_o8578.GetModelParts(_o8649)) do
      if _o8655 ~= _o8651 then
        _o8653[_o8655] = _o8652:ToObjectSpace(_o8655.CFrame)
      end
    end
    _o8651.CFrame = _o8650
    for _o8656, _o8657 in pairs(_o8653) do
      if _o8656.Parent then
        _o8656.CFrame = _o8650 * _o8657
      end
    end
    return true
  end
  function _o8578.GetCampfireFuelPercentage()
    local _o8658 = _o8578.GetMainFire()
    if not _o8658 then
      return nil
    end
    local _o8659, _o8660 = _o8658:GetAttribute("FuelRemaining"), _o8658:GetAttribute("FuelTarget")
    if typeof(_o8659) ~= "number" or typeof(_o8660) ~= "number" or _o8660 <= 0 then
      return nil
    end
    return _o8659 / _o8660 * 100
  end
  function _o8578.GetTreeProgress(_o8661)
    if not _o8661 then
      return 0
    end
    local _o8662, _o8663 = _o8661.Name:lower():match("small") and _o8578.SmallTreeMaxHealth or _o8578.BigTreeMaxHealth, _o8661:GetAttribute("Health")
    if typeof(_o8663) ~= "number" or _o8662 <= 0 then
      return 0
    end
    return 100 - math.clamp(_o8663, 0, _o8662) / _o8662 * 100
  end
  function _o8578.GetCurrentSack()
    local _o8664
    for _o8665, _o8666 in ipairs(Utility:GetPlayer().Inventory:GetChildren()) do
      if _o8666:IsA("Model") and _o8666.Name:match("Sack") then
        _o8664 = _o8666
      end
    end
    return _o8664
  end
  function _o8578.GetTrees()
    local _o8667 = _o8578.TreeCache
    if #_o8667.Trees > 0 and os.clock() - _o8667.Time < _o8578.TreeCacheLifetime then
      return _o8667.Trees
    end
    local _o8668, _o8669 = {}, Services.Workspace:FindFirstChild("Map")
    if not _o8669 then
      return _o8668
    end
    for _o8670, _o8671 in ipairs(_o8578.TreeFolders) do
      local _o8672 = _o8669:FindFirstChild(_o8671)
      if _o8672 then
        for _o8673, _o8674 in ipairs(_o8672:GetChildren()) do
          local _o8675 = _o8674.Name:lower()
          if _o8674:IsA("Model") and _o8675:match("tree") and not _o8675:match("treehouse") then
            table.insert(_o8668, {Model = _o8674, Position = _o8674:GetPivot().Position, IsBig = _o8675:match("big") ~= nil})
          end
        end
      end
    end
    _o8667.Time = os.clock()
    _o8667.Trees = _o8668
    return _o8668
  end
  function _o8578.FocusedTree(_o8676)
    local _o8677 = Utility:GetHumanoidRootPart()
    if not _o8677 or not _o8578.GetAxe() then
      return nil
    end
    local _o8678, _o8679, _o8680, _o8681, _o8682, _o8683 = _o8676 or _o8578.DefaultTreeRange, _o8677.Position, nil, nil, nil, nil
    for _o8684, _o8685 in ipairs(_o8578.GetTrees()) do
      if _o8685.Model.Parent then
        local _o8686 = (_o8685.Position - _o8679).Magnitude
        if _o8686 <= _o8678 then
          if _o8685.IsBig then
            if not _o8681 or _o8686 < _o8681 then
              _o8680, _o8681 = _o8685.Model, _o8686
            end
          elseif not _o8683 or _o8686 < _o8683 then
            _o8682, _o8683 = _o8685.Model, _o8686
          end
        end
      end
    end
    if _o8578.PrefersBigTrees() then
      return _o8680 or _o8682
    end
    return _o8682
  end
  function _o8578.PrefersBigTrees()
    local _o8687 = _o8578.GetAxe()
    if not _o8687 then
      return false
    end
    local _o8688 = _o8578.NormalizeName(_o8687.Name)
    return _o8688:match("strongaxe") ~= nil or _o8688:match("chainsaw") ~= nil
  end
  local function _o8689(_o8690)
    if not _o8690 then
      return Color3.fromRGB(255, 255, 255)
    end
    if typeof(_o8690) == "Color3" then
      return _o8690
    end
    if typeof(_o8690) == "table" then
      local _o8691, _o8692, _o8693 = _o8690[1] or _o8690.R, _o8690[2] or _o8690.G, _o8690[3] or _o8690.B
      if typeof(_o8691) == "number" and typeof(_o8692) == "number" and typeof(_o8693) == "number" then
        return Color3.new(_o8691, _o8692, _o8693)
      end
    end
    return Color3.fromRGB(255, 255, 255)
  end
  local function _o8694(_o8695)
    if _o8695 == "Mob" then
      return _o8578.MobHighlightRegistry
    end
    return _o8578.TreeHighlightRegistry
  end
  function _o8578.AddHighlight(_o8696, _o8697, _o8698)
    if not _o8696 then
      return nil
    end
    local _o8699 = _o8694(_o8698)
    local _o8700, _o8701 = _o8699[_o8696], _o8689(_o8697)
    if _o8700 then
      _o8700.FillColor = _o8701
      _o8700.OutlineColor = _o8701
      return _o8700
    end
    _o8700 = Instance.new("Highlight")
    _o8700.Adornee = _o8696
    _o8700.FillColor = _o8701
    _o8700.OutlineColor = _o8701
    _o8700.FillTransparency = 0.5
    _o8700.OutlineTransparency = 0
    _o8700.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    _o8700.Parent = _o8696
    _o8699[_o8696] = _o8700
    return _o8700
  end
  function _o8578.DelHighlight(_o8702, _o8703)
    if not _o8702 then
      return
    end
    local _o8704 = _o8694(_o8703)
    local _o8705 = _o8704[_o8702]
    if not _o8705 then
      return
    end
    _o8705:Destroy()
    _o8704[_o8702] = nil
  end
  function _o8578.ClearHighlights(_o8706)
    if _o8706 then
      local _o8707 = _o8694(_o8706)
      for _o8708, _o8709 in pairs(_o8707) do
        if _o8709 then
          _o8709:Destroy()
        end
        _o8707[_o8708] = nil
      end
      return
    end
    for _o8710, _o8711 in pairs(_o8578.TreeHighlightRegistry) do
      if _o8711 then
        _o8711:Destroy()
      end
      _o8578.TreeHighlightRegistry[_o8710] = nil
    end
    for _o8712, _o8713 in pairs(_o8578.MobHighlightRegistry) do
      if _o8713 then
        _o8713:Destroy()
      end
      _o8578.MobHighlightRegistry[_o8712] = nil
    end
  end
  function _o8578.UpdateFocusedHighlight(_o8714, _o8715, _o8716)
    local _o8717 = _o8716 or "Tree"
    local _o8718 = _o8717 == "Mob" and "CurrentFocusedMob" or "CurrentFocusedTree"
    if typeof(_o8714) == "table" then
      local _o8719, _o8720 = _o8717 == "Mob" and _o8578.MobHighlightRegistry or _o8578.TreeHighlightRegistry, {}
      for _o8721, _o8722 in ipairs(_o8714) do
        if _o8722 then
          _o8720[_o8722] = true
          _o8578.AddHighlight(_o8722, _o8715, _o8717)
        end
      end
      for _o8723, _o8724 in pairs(_o8719) do
        if not _o8720[_o8723] then
          _o8578.DelHighlight(_o8723, _o8717)
        end
      end
      _o8578[_o8718] = _o8714[1]
      return
    end
    local _o8725 = _o8578[_o8718]
    if _o8725 and _o8725 ~= _o8714 then
      _o8578.DelHighlight(_o8725, _o8717)
    end
    if _o8714 then
      _o8578.AddHighlight(_o8714, _o8715, _o8717)
    end
    _o8578[_o8718] = _o8714
  end
  function _o8578.RemoteTimeAndId()
    _o8578.RemoteCallCount = _o8578.RemoteCallCount + 1
    local _o8726 = tostring(_o8578.RemoteCallCount) .. "_" .. tostring(Utility:GetPlayer().UserId)
    return _o8726
  end
  function _o8578.GetBestWeapon()
    local _o8727 = Utility:GetPlayer()
    if not _o8727 then
      return
    end
    local _o8728 = _o8727:FindFirstChild("Inventory")
    if not _o8728 then
      return
    end
    local _o8729 = {}
    for _o8730, _o8731 in ipairs(_o8728:GetChildren()) do
      _o8729[string.lower(_o8731.Name)] = _o8731
    end
    for _o8732, _o8733 in ipairs(_o8578.PriorityWeapons) do
      local _o8734 = _o8729[string.lower(_o8733)]
      if _o8734 then
        return _o8734
      end
    end
    for _o8735, _o8736 in ipairs(_o8728:GetChildren()) do
      if string.find(string.lower(_o8736.Name), "axe") then
        return _o8736
      end
    end
  end
  function _o8578.IsAttackable(_o8737)
    for _o8738, _o8739 in ipairs(_o8578.UnattackableAttributes) do
      if _o8737:GetAttribute(_o8739) then
        return false
      end
    end
    for _o8740, _o8741 in ipairs(_o8578.UnattackableTags) do
      if _o8737:HasTag(_o8741) then
        return false
      end
    end
    if _o8578.UnattackableTypes[_o8737:GetAttribute("NPCType")] then
      return false
    end
    if _o8737:GetAttribute("CurrentTamingState") == "Tamed" then
      return false
    end
    if _o8737.Name:match("Body") then
      return false
    end
    local _o8742 = _o8737:FindFirstChildWhichIsA("Humanoid")
    return _o8742 ~= nil and _o8742.Health > 0
  end
  function _o8578.GetMobsInRange(_o8743)
    local _o8744 = Utility:GetHumanoidRootPart()
    if not _o8744 then
      return {}
    end
    local _o8745 = {}
    for _o8746, _o8747 in ipairs(Services.Workspace.Characters:GetChildren()) do
      if not Services.Players:GetPlayerFromCharacter(_o8747) and _o8578.IsAttackable(_o8747) then
        local _o8748 = _o8747:FindFirstChild("HumanoidRootPart")
        if _o8748 then
          local _o8749 = (_o8748.Position - _o8744.Position).Magnitude
          if _o8749 <= _o8743 then
            table.insert(_o8745, _o8747)
          end
        end
      end
    end
    return _o8745
  end
  function _o8578.GetAxe()
    local _o8750, _o8751
    for _o8752, _o8753 in pairs(Utility:GetPlayer().Inventory:GetChildren()) do
      local _o8754 = _o8578.NormalizeName(_o8753.Name)
      if _o8754:match("axe") or _o8754:match("chainsaw") then
        local _o8755 = #_o8578.AxeTiers + 1
        for _o8756, _o8757 in ipairs(_o8578.AxeTiers) do
          if _o8754 == _o8578.NormalizeName(_o8757) then
            _o8755 = _o8756
            break
          end
        end
        if not _o8751 or _o8755 < _o8751 then
          _o8750, _o8751 = _o8753, _o8755
        end
      end
    end
    return _o8750
  end
  function _o8578.GetFogBounds()
    local _o8758 = Services.Workspace.Map:FindFirstChild("Boundaries")
    local _o8759 = _o8758 and _o8758:FindFirstChild("Fog")
    if not _o8759 then
      return nil
    end
    local _o8760, _o8761 = _o8759:GetChildren(), _o8578.FogBoundsCache
    if _o8761.Fog == _o8759 and _o8761.PartCount == #_o8760 then
      return _o8761
    end
    local _o8762, _o8763, _o8764 = 0, 0, 0
    for _o8765, _o8766 in ipairs(_o8760) do
      if _o8766:IsA("BasePart") then
        _o8762 = _o8762 + _o8766.Position.X
        _o8763 = _o8763 + _o8766.Position.Z
        _o8764 = _o8764 + 1
      end
    end
    if _o8764 == 0 then
      return nil
    end
    local _o8767, _o8768, _o8769, _o8770 = _o8762 / _o8764, _o8763 / _o8764, math.huge, 0
    for _o8771, _o8772 in ipairs(_o8760) do
      if _o8772:IsA("BasePart") then
        local _o8773, _o8774 = _o8772.Position.X - _o8767, _o8772.Position.Z - _o8768
        local _o8775 = _o8773 * _o8773 + _o8774 * _o8774
        if _o8775 < _o8769 then
          _o8769 = _o8775
        end
        if _o8775 > _o8770 then
          _o8770 = _o8775
        end
      end
    end
    local _o8776 = (math.sqrt(_o8769) + math.sqrt(_o8770)) / 2
    _o8761.Fog = _o8759
    _o8761.PartCount = #_o8760
    _o8761.CenterX = _o8767
    _o8761.CenterZ = _o8768
    _o8761.RadiusSquared = _o8776 * _o8776
    return _o8761
  end
  function _o8578.GetObjectPosition(_o8777)
    if not _o8777 then
      return nil
    end
    if _o8777:IsA("Model") then
      return _o8777:GetPivot().Position
    end
    if _o8777:IsA("BasePart") then
      return _o8777.Position
    end
    local _o8778 = _o8777:FindFirstChildWhichIsA("BasePart")
    return _o8778 and _o8778.Position or nil
  end
  function _o8578.IsInsideFog(_o8779)
    local _o8780 = _o8578.GetFogBounds()
    local _o8781 = _o8780 and _o8578.GetObjectPosition(_o8779)
    if not _o8781 then
      return false
    end
    local _o8782, _o8783 = _o8781.X - _o8780.CenterX, _o8781.Z - _o8780.CenterZ
    return _o8782 * _o8782 + _o8783 * _o8783 <= _o8780.RadiusSquared
  end
  function _o8578.GetCampfire()
    for _o8784, _o8785 in pairs(Services.Workspace.Map.Campground.MainFire:GetChildren()) do
      if _o8785.Name:lower():match("inner") then
        return _o8785
      end
    end
  end
  function _o8578.GetScrapper()
    for _o8786, _o8787 in pairs(Services.Workspace.Map.Campground:GetChildren()) do
      if _o8787.Name:lower():match("scrapper") then
        return _o8787
      end
    end
  end
  function _o8578.GetItems()
    local _o8788 = {}
    for _o8789, _o8790 in pairs(Services.Workspace.Items:GetChildren()) do
      if _o8790:IsA("Model") then
        table.insert(_o8788, _o8790)
      end
    end
    return _o8788
  end
  function _o8578.GetItemTeleportTargetCFrame(_o8791, _o8792)
    local _o8793
    if _o8791 == "Self" then
      _o8793 = Utility:GetHumanoidRootPart()
    elseif _o8791 == "Campfire" then
      _o8793 = _o8578.GetCampfire()
    elseif _o8791 == "Scrapper" then
      local _o8794 = _o8578.GetScrapper()
      _o8793 = _o8794 and _o8794.PrimaryPart
    end
    if not _o8793 then
      return nil
    end
    return _o8793.CFrame * CFrame.new(_o8792)
  end
  function _o8578.CreateTeleportPreviewPart(_o8795, _o8796)
    if not _o8796 then
      return
    end
    _o8578.TeleportPreviewParts = _o8578.TeleportPreviewParts or {}
    local _o8797 = _o8578.TeleportPreviewParts
    local _o8798 = _o8797[_o8795]
    if not _o8798 or not _o8798.Parent then
      _o8798 = Instance.new("Part")
      _o8798.Name = "ItemTeleportPreview_" .. _o8795
      _o8798.Size = Vector3.new(1.5, 1.5, 1.5)
      _o8798.Anchored = true
      _o8798.CanCollide = false
      _o8798.Material = Enum.Material.Glass
      _o8798.Transparency = 0.5
      if _o8795 == "Self" then
        _o8798.Color = Color3.fromRGB(124, 233, 255)
      elseif _o8795 == "Campfire" then
        _o8798.Color = Color3.fromRGB(255, 170, 0)
      elseif _o8795 == "Scrapper" then
        _o8798.Color = Color3.fromRGB(255, 80, 80)
      else
        _o8798.Color = Color3.fromRGB(255, 255, 255)
      end
      _o8798.Parent = Services.Workspace
      _o8797[_o8795] = _o8798
    end
    _o8798.CFrame = _o8796
  end
  function _o8578.SuppressPrintMessage(_o8799, _o8800)
    if not _o8799 or _o8799.OriginalPrint or not hookfunction or not newcclosure then
      return
    end
    local _o8801, _o8802 = pcall(function()
      return hookfunction(print, newcclosure(function(...)
        if (...) == _o8800 then
          return
        end
        return _o8799.OriginalPrint(...)
      end))
    end)
    if _o8801 then
      _o8799.OriginalPrint = _o8802
    end
  end
  function _o8578.RestorePrint(_o8803)
    if not _o8803 or not _o8803.OriginalPrint then
      return
    end
    pcall(function()
      hookfunction(print, _o8803.OriginalPrint)
    end)
    _o8803.OriginalPrint = nil
  end
  function _o8578.IsCollectableDiamond(_o8804)
    local _o8805 = _o8804:GetAttribute("Diamonds")
    if typeof(_o8805) ~= "number" or _o8805 <= 0 then
      return false
    end
    local _o8806, _o8807 = Utility:GetPlayer(), _o8804:GetAttribute("LocalToPlayer")
    return _o8807 == nil or _o8806 ~= nil and _o8807 == _o8806.UserId
  end
  function _o8578.GetReviveItem()
    local _o8808 = Utility:GetPlayer()
    if not _o8808 then
      return nil
    end
    for _o8809, _o8810 in ipairs(_o8578.PlayerItemContainers) do
      local _o8811 = _o8808:FindFirstChild(_o8810)
      if _o8811 then
        for _o8812, _o8813 in ipairs(_o8811:GetChildren()) do
          local _o8814 = _o8578.NormalizeName(_o8813.Name)
          for _o8815, _o8816 in ipairs(_o8578.ReviveItemNames) do
            if _o8814 == _o8578.NormalizeName(_o8816) then
              return _o8813
            end
          end
        end
      end
    end
    return nil
  end
  function _o8578.GetDownedBodyPrompts()
    local _o8817 = {}
    for _o8818, _o8819 in ipairs(Services.Workspace.Characters:GetChildren()) do
      if _o8819.Name:match("Body") then
        local _o8820 = _o8819:FindFirstChild("HumanoidRootPart")
        local _o8821 = _o8820 and _o8820:FindFirstChild("ProximityAttachment")
        local _o8822 = _o8821 and _o8821:FindFirstChild("ProximityInteraction")
        if _o8822 then
          table.insert(_o8817, _o8822)
        end
      end
    end
    return _o8817
  end
  function _o8578.GetLostChildren()
    local _o8823 = {}
    for _o8824, _o8825 in pairs(Services.Workspace.Characters:GetChildren()) do
      if _o8825:IsA("Model") and _o8825.Name:lower():match("lost child") then
        table.insert(_o8823, _o8825)
      end
    end
    return _o8823
  end
  function _o8578.GetTierDisplayName(_o8826)
    local _o8827 = _o8826:gsub("%s+$", "")
    local _o8828 = _o8827:match("(%d+)$")
    local _o8829, _o8830 = _o8828 and tonumber(_o8828) or 0, _o8827
    if _o8828 then
      _o8830 = _o8827:gsub("(%d+)$", "")
      _o8830 = _o8830:gsub("%s+$", "")
    end
    if _o8830:sub(1, 5) == "Item " then
      _o8830 = _o8830:sub(6)
    end
    local _o8831 = {[0] = "Common", [1] = "Common", [2] = "Uncommon", [3] = "Rare", [4] = "Epic", [5] = "Legendary"}
    local _o8832 = _o8831[_o8829] or "Mythic"
    if _o8830 == "" or _o8830 == "Chest" then
      return ("%s Chest"):format(_o8832)
    else
      return ("%s %s"):format(_o8832, _o8830)
    end
  end
  function _o8578.BuildChestStatsText()
    local _o8833 = {}
    table.insert(_o8833, ("Opened: %d Chests"):format(_o8578.OpenedChestCount or 0))
    local _o8834 = {}
    for _o8835, _o8836 in pairs(_o8578.OpenedChestNames) do
      local _o8837 = _o8578.GetTierDisplayName(_o8835)
      local _o8838, _o8839 = _o8837:match("^(%S+)%s+(.+)$")
      if not _o8839 then
        _o8839 = _o8837
      end
      table.insert(_o8834, {Name = _o8837, Count = _o8836, GroupName = _o8839, Rarity = _o8838 or ""})
    end
    table.sort(_o8834, function(_o8840, _o8841)
      if _o8840.GroupName == _o8841.GroupName then
        if _o8840.Name == _o8841.Name then
          return _o8840.Count > _o8841.Count
        end
        return _o8840.Name < _o8841.Name
      end
      return _o8840.GroupName < _o8841.GroupName
    end)
    for _o8842, _o8843 in ipairs(_o8834) do
      table.insert(_o8833, ("%s: %d"):format(_o8843.Name, _o8843.Count))
    end
    return table.concat(_o8833, "\n")
  end
  function _o8578.GetMainFire()
    local _o8844 = Services.Workspace:FindFirstChild("Map")
    local _o8845 = _o8844 and _o8844:FindFirstChild("Campground")
    return _o8845 and _o8845:FindFirstChild("MainFire")
  end
  function _o8578.IsInsideBounds(_o8846, _o8847, _o8848)
    local _o8849 = _o8578.GetObjectPosition(_o8846)
    if not _o8849 or not _o8847 or not _o8848 then
      return false
    end
    local _o8850, _o8851 = _o8847:PointToObjectSpace(_o8849), _o8848 * 0.5
    return math.abs(_o8850.X) <= _o8851.X and math.abs(_o8850.Y) <= _o8851.Y and math.abs(_o8850.Z) <= _o8851.Z
  end
  function _o8578.IsInMainFire(_o8852)
    local _o8853 = _o8578.GetMainFire()
    if not _o8853 then
      return false
    end
    local _o8854, _o8855 = _o8853:GetBoundingBox()
    return _o8578.IsInsideBounds(_o8852, _o8854, _o8855)
  end
  function _o8578.IsInMainFireTouchZone(_o8856, _o8857)
    local _o8858 = _o8578.GetMainFire()
    local _o8859 = _o8858 and _o8858:FindFirstChild(_o8857)
    if not _o8859 or not _o8859:IsA("BasePart") then
      return false
    end
    return _o8578.IsInsideBounds(_o8856, _o8859.CFrame, _o8859.Size)
  end
  function _o8578.IsInMainFireOuterTouchZone(_o8860)
    return _o8578.IsInMainFireTouchZone(_o8860, "OuterTouchZone")
  end
  function _o8578.IsInMainFireInnerTouchZone(_o8861)
    return _o8578.IsInMainFireTouchZone(_o8861, "InnerTouchZone")
  end
  function _o8578.GetGroundFolder()
    local _o8862 = Services.Workspace:FindFirstChild("Map")
    if not _o8862 then
      return nil
    end
    return _o8862:FindFirstChild("Ground")
  end
  function _o8578.GetGroundFromPosition(_o8863)
    local _o8864 = _o8578.GetGroundFolder()
    if not _o8863 or not _o8864 then
      return nil
    end
    local _o8865 = RaycastParams.new()
    _o8865.FilterType = Enum.RaycastFilterType.Include
    _o8865.FilterDescendantsInstances = {_o8864}
    for _o8866, _o8867 in ipairs(_o8578.GroundRayHeights) do
      local _o8868 = Services.Workspace:Raycast(_o8863 + Vector3.new(0, _o8867, 0), Vector3.new(0, -_o8578.GroundRayLength, 0), _o8865)
      if _o8868 then
        return _o8868.Position
      end
    end
    return nil
  end
  function _o8578.GetGroundFromSapling(_o8869)
    if not _o8869 then
      return nil
    end
    local _o8870 = _o8869:IsA("Model") and _o8869:GetPivot() or nil
    if not _o8870 then
      return nil
    end
    return _o8578.GetGroundFromPosition(_o8870.Position)
  end
  return _o8578
end
_o8334["Games/99 Nights in the Forest/Loader.lua"] = function(...)
  return function(_o8871)
    local _o8872 = {MainTabGroup = _o8871:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o8871:TabGroup({Name = "Player"}), ThirdTabGroup = _o8871:TabGroup({Name = "Universal"}), FourthTabGroup = _o8871:TabGroup({Name = "Utilities"}), FifthTabGroup = _o8871:TabGroup({Name = "Settings"})}
    local _o8873 = {Farming = _o8872.MainTabGroup:Tab({Name = "Farming", Image = "rbxassetid://10709769508"}), Items = _o8872.MainTabGroup:Tab({Name = "Items", Image = "rbxassetid://10734909540"}), Survival = _o8872.MainTabGroup:Tab({Name = "Survival", Image = "rbxassetid://10723376114"}), Player = _o8872.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Combat = _o8872.SecondaryTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Visuals = _o8872.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o8872.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o8872.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o8872.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Teleport = _o8872.ThirdTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Server = _o8872.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o8872.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o8872.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o8872.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o8874 = {["Auto Tree"] = _o8873.Farming:Section({Side = "Left"}), ["Revive All Players"] = _o8873.Farming:Section({Side = "Left"}), ["Kill Aura"] = _o8873.Farming:Section({Side = "Right"}), ["Instant Interact"] = _o8873.Farming:Section({Side = "Right"}), ["Items Teleporter"] = _o8873.Items:Section({Side = "Left"}), ["Click Teleport Item"] = _o8873.Items:Section({Side = "Right"}), ["Open All Chest"] = _o8873.Items:Section({Side = "Right"}), ["Auto Plant"] = _o8873.Items:Section({Side = "Right"}), ["Fish Modification"] = _o8873.Survival:Section({Side = "Left"}), ["Auto Collect"] = _o8873.Survival:Section({Side = "Left"}), ["Auto Eat"] = _o8873.Survival:Section({Side = "Left"}), ["Unlock Map Fog"] = _o8873.Survival:Section({Side = "Right"}), ["Auto Fuel Campfire"] = _o8873.Survival:Section({Side = "Right"}), ["Client Movement"] = _o8873.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o8873.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o8873.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Universal Aimbot"] = _o8873.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o8873.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Triggerbot"] = _o8873.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Aim Assist"] = _o8873.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Core Visuals"] = _o8873.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o8873.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o8873.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Camera Modifications"] = _o8873.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o8873.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o8873.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o8873.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o8873.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o8873.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o8873.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o8873.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o8873.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o8873.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o8873.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o8873.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o8873.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o8873.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Teleports"] = _o8873.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o8873.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Session"] = _o8873.Server:Section({Side = "Left"}), ["Server Information"] = _o8873.Server:Section({Side = "Left"}), ["Player Information"] = _o8873.Server:Section({Side = "Left"}), ["Staff Watch"] = _o8873.Server:Section({Side = "Right"}), ["Server Logs"] = _o8873.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o8873.Server:Section({Side = "Right"}), ["Developer Mode"] = _o8873.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o8873.Debug:Section({Side = "Right"}), ["Log Reports"] = _o8873.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o8873.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o8873.Settings:Section({Side = "Right"})}
    return {TabGroups = _o8872, AvailableTabs = _o8873, Sections = _o8874}
  end
end
_o8334["Games/99 Nights in the Forest/Pre.lua"] = function(...)
  getgenv().NightsLibrary = require("Games/99 Nights in the Forest/Library/NightsLibrary.lua")
end
if type(_o8332) == "function" then
  _o8332(_o8334, _o8333, _o8335, _o8336)
end
return true
