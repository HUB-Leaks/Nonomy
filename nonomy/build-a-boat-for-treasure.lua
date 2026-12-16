local _o2255 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o2256 = {}
local _o2257 = {}
local _o2258 = {["Games/Build A Boat For Treasure/Features/Auto Buy Chests.lua"] = "Auto Buy Chests", ["Games/Build A Boat For Treasure/Features/Auto Buy Items.lua"] = "Auto Buy Items", ["Games/Build A Boat For Treasure/Features/Auto Farm Gold.lua"] = "Auto Gold Farm", ["Games/Build A Boat For Treasure/Features/Auto Quests.lua"] = "Auto Quests", ["Games/Build A Boat For Treasure/Features/Statistics.lua"] = "Statistics", ["Games/Build A Boat For Treasure/Features/Webhooks.lua"] = "Webhooks"}
local _o2259 = {["Games/Build A Boat For Treasure/Features/Auto Buy Chests.lua"] = {}, ["Games/Build A Boat For Treasure/Features/Auto Buy Items.lua"] = {}, ["Games/Build A Boat For Treasure/Features/Auto Farm Gold.lua"] = {}, ["Games/Build A Boat For Treasure/Features/Auto Quests.lua"] = {"firetouchinterest", "fireclickdetector"}, ["Games/Build A Boat For Treasure/Features/Statistics.lua"] = {}, ["Games/Build A Boat For Treasure/Features/Webhooks.lua"] = {}}
_o2257["Games/Build A Boat For Treasure/Features/Auto Buy Chests.lua"] = function(...)
  local _o2260 = "Auto Buy Chests"
  Sections[_o2260]:Toggle({Name = "Auto Buy", KeybindEnabled = true, Default = false, Callback = function(_o2261)
    if not _o2261 then
      Utility:KillMaidInstance("CloseCrates")
      if Utility:GetUserInterface():FindFirstChild("OpenChestAnimation") then
        Utility:GetUserInterface():FindFirstChild("OpenChestAnimation").Enabled = true
      end
      return
    end
    Maid.CloseCrates = Utility:GetUserInterface().ChildAdded:Connect(function(_o2262)
      if _o2262.Name == "OpenChestAnimation" then
        repeat
          task.wait()
          local _o2263 = _o2262:WaitForChild("Close", 2)
          Services.GuiService.SelectedObject = _o2263
          Utility:SendKey("Return")
        until not _o2262
      end
    end)
    Maid.OpenCrates = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Buy"].State do
        local _o2264, _o2265, _o2266 = NonomyLibrary:ReturnFeatures()["Buy_Rate"]:GetValue(), NonomyLibrary:ReturnFeatures()["Buy_Amount"]:GetValue(), Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Buy_Options"]:GetOptions())
        if Utility:GetUserInterface():FindFirstChild("OpenChestAnimation") or Utility:GetUserInterface():FindFirstChild("NoChestAnimation") then
          repeat
            task.wait()
          until not Utility:GetUserInterface():FindFirstChild("OpenChestAnimation") and not Utility:GetUserInterface():FindFirstChild("NoChestAnimation")
        end
        Services.Workspace:WaitForChild("ItemBoughtFromShop"):InvokeServer(unpack({_o2266 .. " Chest", _o2265}))
        task.wait(_o2264)
      end
    end)
  end}, "WriteHere")
  Sections[_o2260]:Toggle({Name = "Hide Bought", KeybindEnabled = true, Default = false, Callback = function(_o2267)
    if not _o2267 then
      Utility:KillMaidInstance("HideCrates")
      return
    end
    Maid.HideCrates = Utility:GetUserInterface().ChildAdded:Connect(function(_o2268)
      if _o2268.Name == "OpenChestAnimation" or _o2268.Name == "NoChestAnimation" then
        for _o2269, _o2270 in pairs(_o2268:GetChildren()) do
          local _o2271 = false
          repeat
            if _o2270 == "Close" then
              _o2271 = true
              break
            end
            if _o2270:IsA("Frame") then
              _o2270.Visible = false
            end
            _o2271 = true
          until true
          if not _o2271 then
            break
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o2260]:Divider()
  Sections[_o2260]:Slider({Name = "Buy Amount", Default = 1, Minimum = 1, Maximum = 100, DisplayMethod = "Round", Callback = function(_o2272)
  end}, "WriteHere")
  Sections[_o2260]:Slider({Name = "Buy Rate", Default = 5, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o2273)
  end}, "WriteHere")
  Sections[_o2260]:Dropdown({Name = "Buy Options", Multi = false, Required = true, Options = {"Legendary", "Epic", "Rare", "Uncommon", "Common"}, Default = 1, Callback = function(_o2274)
  end}, "WriteHere")
end
_o2257["Games/Build A Boat For Treasure/Features/Auto Buy Items.lua"] = function(...)
  local _o2275 = "Auto Buy Items"
  Sections[_o2275]:Toggle({Name = "Auto Buy", KeybindEnabled = true, Default = false, Callback = function(_o2276)
    if not _o2276 then
      Utility:KillMaidInstance("CloseCrates")
      if Utility:GetUserInterface():FindFirstChild("OpenChestAnimation") then
        Utility:GetUserInterface():FindFirstChild("OpenChestAnimation").Enabled = true
      end
      return
    end
    Maid.CloseCrates = Utility:GetUserInterface().ChildAdded:Connect(function(_o2277)
      if _o2277.Name == "OpenChestAnimation" then
        repeat
          task.wait()
          local _o2278 = _o2277:WaitForChild("Close", 2)
          Services.GuiService.SelectedObject = _o2278
          Utility:SendKey("Return")
        until not _o2277
      end
    end)
    Maid.OpenCrates = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Buy_Items"].State do
        local _o2279, _o2280, _o2281 = NonomyLibrary:ReturnFeatures()["Buy_Rate_Items"]:GetValue(), NonomyLibrary:ReturnFeatures()["Buy_Amount_Items"]:GetValue(), Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Item_Name"]:GetOptions())
        if Utility:GetUserInterface():FindFirstChild("OpenChestAnimation") or Utility:GetUserInterface():FindFirstChild("NoChestAnimation") then
          repeat
            task.wait()
          until not Utility:GetUserInterface():FindFirstChild("OpenChestAnimation") and not Utility:GetUserInterface():FindFirstChild("NoChestAnimation")
        end
        Services.Workspace:WaitForChild("ItemBoughtFromShop"):InvokeServer(unpack({_o2281, _o2280}))
        task.wait(_o2279)
      end
    end)
  end}, "Auto_Buy_Items")
  Sections[_o2275]:Toggle({Name = "Hide Bought", KeybindEnabled = true, Default = false, Callback = function(_o2282)
    if not _o2282 then
      Utility:KillMaidInstance("HideCrates")
      return
    end
    Maid.HideCrates = Utility:GetUserInterface().ChildAdded:Connect(function(_o2283)
      if _o2283.Name == "OpenChestAnimation" or _o2283.Name == "NoChestAnimation" then
        for _o2284, _o2285 in pairs(_o2283:GetChildren()) do
          local _o2286 = false
          repeat
            if _o2285 == "Close" then
              _o2286 = true
              break
            end
            if _o2285:IsA("Frame") then
              _o2285.Visible = false
            end
            _o2286 = true
          until true
          if not _o2286 then
            break
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o2275]:Divider()
  Sections[_o2275]:Slider({Name = "Buy Amount", Default = 1, Minimum = 1, Maximum = 100, DisplayMethod = "Round", Callback = function(_o2287)
  end}, "Buy_Amount_Items")
  Sections[_o2275]:Slider({Name = "Buy Rate", Default = 5, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o2288)
  end}, "Buy_Rate_Items")
  Sections[_o2275]:Input({Name = "Item Name", Placeholder = "BoatMotor", AcceptedCharacters = "All", Callback = function(_o2289)
  end}, "WriteHere")
end
_o2257["Games/Build A Boat For Treasure/Features/Auto Farm Gold.lua"] = function(...)
  local _o2290, _o2291, _o2292 = "Auto Gold Farm", workspace.BoatStages.NormalStages.TheEnd.GoldenChest.Trigger, CFrame.new(-55.706512500000002, -358.73962399999999, 9492.3564499999993, 0, 0, -1, 0, 1, 0, 1, 0, 0)
  Sections[_o2290]:Label({Text = "Note: Very recommended in private servers to prevent reports, or use Silent Mode as well."})
  Sections[_o2290]:Divider()
  Sections[_o2290]:Toggle({Name = "Auto Farm Gold", KeybindEnabled = true, Default = false, Callback = function(_o2293)
    if not _o2293 then
      _o2291.CFrame = _o2292
      Utility:KillMaidInstance("Platform")
      Utility:KillMaidInstance("AutoFarmGold")
      return
    end
    Maid.AutoFarmGold = Utility:GetPlayer().CharacterAdded:Connect(function(_o2294)
      if NonomyLibrary:ReturnFeatures()["AutoFarmGoldFlag"]:GetState() then
        _o2294:WaitForChild("HumanoidRootPart")
        local _o2295 = NonomyLibrary:ReturnFeatures()["Silent_Mode"] and NonomyLibrary:ReturnFeatures()["Silent_Mode"]:GetState() or false
        for _o2296 = 1, 10 do
          local _o2297, _o2298 = NonomyLibrary:ReturnFeatures()["Farming_Speed"]:GetValue(), NonomyLibrary:ReturnFeatures()["Claim_Speed"]:GetValue()
          if not NonomyLibrary:ReturnFeatures()["AutoFarmGoldFlag"]:GetState() then
            break
          end
          local _o2299 = Utility:GetHumanoidRootPart()
          if not _o2299 then
            break
          end
          if _o2295 then
            if _o2296 == 1 then
              _o2299.CFrame = CFrame.new(160.16104125976562, 29.595888137817383, 973.813720703125)
            elseif _o2296 == 5 then
              _o2291.CFrame = CFrame.new(70.024177551269531, 138.90263366699219, 3681.6341552734375)
              task.delay(_o2298, function()
                workspace.ClaimRiverResultsGold:FireServer()
              end)
              _o2299.CFrame = CFrame.new(70.024177551269531, 138.90263366699219, 1371.6341552734375 + (_o2296 - 2) * 770)
            else
              _o2299.CFrame = CFrame.new(70.024177551269531, 138.90263366699219, 1371.6341552734375 + (_o2296 - 2) * 770)
            end
          else
            if _o2296 == 1 then
              _o2299.CFrame = CFrame.new(160.16104125976562, 29.595888137817383, 973.813720703125)
            elseif _o2296 == 5 then
              _o2291.CFrame = CFrame.new(-51, 65, 4064)
              task.delay(_o2298, function()
                Services.Workspace.ClaimRiverResultsGold:FireServer()
              end)
              _o2299.CFrame = CFrame.new(-51, 65, 984 + (_o2296 - 1) * 770)
            else
              _o2299.CFrame = CFrame.new(-51, 65, 984 + (_o2296 - 1) * 770)
            end
          end
          local _o2300 = BoatLibrary:CreatePlatform(_o2299.Position)
          Maid.Platform = _o2300
          if _o2296 == 1 then
            task.wait(_o2297)
          else
            local _o2301 = Utility:GetPlayer().OtherData:FindFirstChild("Stage" .. _o2296 - 1)
            if _o2301 then
              repeat
                task.wait(_o2297 / 5)
              until #tostring(_o2301.Value) > 2
            end
          end
          if _o2296 ~= 4 then
            Services.Workspace.ClaimRiverResultsGold:FireServer()
          end
          _o2300:Destroy()
          Maid.Platform = nil
          if _o2296 == 10 then
            if Services.Lighting.OutdoorAmbient == Color3.fromRGB(200, 200, 200) or Services.Lighting.OutdoorAmbient == Color3.fromRGB(255, 255, 255) then
              task.wait(0.10000000000000001)
              if Utility:GetHumanoidRootPart() and Utility:GetHumanoidRootPart().Position.Z > 7529.0898399999996 then
                Utility:GetCharacter():BreakJoints()
              end
            end
          end
        end
      end
    end)
    Utility:GetCharacter():BreakJoints()
  end}, "AutoFarmGoldFlag")
  Sections[_o2290]:Toggle({Name = "Silent Mode", KeybindEnabled = true, Default = false, Callback = function(_o2302)
  end}, "WriteHere")
  Sections[_o2290]:Divider()
  Sections[_o2290]:Slider({Name = "Farming Speed", Default = 2.2999999999999998, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o2303)
  end}, "WriteHere")
  Sections[_o2290]:Slider({Name = "Claim Speed", Default = 0.80000000000000004, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o2304)
  end}, "WriteHere")
end
_o2257["Games/Build A Boat For Treasure/Features/Auto Quests.lua"] = function(...)
  local _o2305 = "Auto Quests"
  function GetTeamZone()
    local _o2306, _o2307 = Utility:GetPlayer().Team.Name, {black = "BlackZone", blue = "Really blueZone", green = "CamoZone", red = "Really redZone", white = "WhiteZone", yellow = "New YellerZone", magenta = "MagentaZone"}
    return _o2307[_o2306]
  end
  Sections[_o2305]:Label({Text = "Complete quests automatically to earn gold."})
  Sections[_o2305]:Divider()
  Sections[_o2305]:Toggle({Name = "Auto Cloud Quest", KeybindEnabled = true, Default = false, Callback = function(_o2308)
    if not _o2308 then
      Utility:KillMaidInstance("CloudQuest")
      return
    end
    Maid.CloudQuest = Services.RunService.Heartbeat:Connect(function()
      if not NonomyLibrary:ReturnFeatures()["Auto_Cloud_Quest"].State then
        return
      end
      local _o2309 = Utility:GetCharacterTimeout()
      if not _o2309 or not _o2309:FindFirstChild("HumanoidRootPart") then
        return
      end
      local _o2310 = GetTeamZone()
      if not _o2310 then
        return
      end
      workspace.QuestMakerEvent:FireServer(1)
      local _o2311 = workspace:FindFirstChild(_o2310)
      if not _o2311 then
        return
      end
      _o2311:WaitForChild("Quest", 5)
      if not _o2311:FindFirstChild("Quest") then
        return
      end
      local _o2312 = _o2311.Quest.Cloud:FindFirstChild("Part1")
      if not _o2312 then
        return
      end
      _o2309.HumanoidRootPart.CFrame = _o2312.CFrame
      firetouchinterest(_o2309.HumanoidRootPart, _o2312, 0)
      task.wait(0.10000000000000001)
      firetouchinterest(_o2309.HumanoidRootPart, _o2312, 1)
      task.wait(2)
    end)
  end}, "WriteHere")
  Sections[_o2305]:Toggle({Name = "Auto Target Quest", KeybindEnabled = true, Default = false, Callback = function(_o2313)
    if not _o2313 then
      Utility:KillMaidInstance("TargetQuest")
      return
    end
    Maid.TargetQuest = Services.RunService.Heartbeat:Connect(function()
      if not NonomyLibrary:ReturnFeatures()["Auto_Target_Quest"].State then
        return
      end
      local _o2314 = Utility:GetCharacterTimeout()
      if not _o2314 or not _o2314:FindFirstChild("HumanoidRootPart") then
        return
      end
      local _o2315 = GetTeamZone()
      if not _o2315 then
        return
      end
      workspace.QuestMakerEvent:FireServer(2)
      local _o2316 = workspace:FindFirstChild(_o2315)
      if not _o2316 then
        return
      end
      _o2316:WaitForChild("Quest", 5)
      if not _o2316:FindFirstChild("Quest") then
        return
      end
      local _o2317 = _o2316.Quest.Target.Part.TouchInterest.Parent
      if not _o2317 then
        return
      end
      _o2314.HumanoidRootPart.CFrame = _o2317.CFrame
      firetouchinterest(_o2314.HumanoidRootPart, _o2317, 0)
      task.wait(0.10000000000000001)
      firetouchinterest(_o2314.HumanoidRootPart, _o2317, 1)
      task.wait(2)
    end)
  end}, "WriteHere")
  Sections[_o2305]:Toggle({Name = "Auto Ramp Quest", KeybindEnabled = true, Default = false, Callback = function(_o2318)
    if not _o2318 then
      Utility:KillMaidInstance("RampQuest")
      return
    end
    Maid.RampQuest = Services.RunService.Heartbeat:Connect(function()
      if not NonomyLibrary:ReturnFeatures()["Auto_Ramp_Quest"].State then
        return
      end
      local _o2319 = Utility:GetCharacterTimeout()
      if not _o2319 or not _o2319:FindFirstChild("HumanoidRootPart") then
        return
      end
      local _o2320 = GetTeamZone()
      if not _o2320 then
        return
      end
      workspace.QuestMakerEvent:FireServer(3)
      local _o2321 = workspace:FindFirstChild(_o2320)
      if not _o2321 then
        return
      end
      _o2321:WaitForChild("Quest", 5)
      if not _o2321:FindFirstChild("Quest") then
        return
      end
      local _o2322 = _o2321.Quest.Ramp:GetChildren()[20]
      if not _o2322 or not _o2322:FindFirstChild("TouchInterest") then
        return
      end
      _o2322 = _o2322.TouchInterest.Parent
      _o2319.HumanoidRootPart.CFrame = _o2322.CFrame
      firetouchinterest(_o2319.HumanoidRootPart, _o2322, 0)
      task.wait(0.10000000000000001)
      firetouchinterest(_o2319.HumanoidRootPart, _o2322, 1)
      task.wait(2)
    end)
  end}, "WriteHere")
  Sections[_o2305]:Toggle({Name = "Auto Butter Quest", KeybindEnabled = true, Default = false, Callback = function(_o2323)
    if not _o2323 then
      Utility:KillMaidInstance("ButterQuest")
      return
    end
    Maid.ButterQuest = Services.RunService.Heartbeat:Connect(function()
      if not NonomyLibrary:ReturnFeatures()["Auto_Butter_Quest"].State then
        return
      end
      local _o2324 = GetTeamZone()
      if not _o2324 then
        return
      end
      workspace.QuestMakerEvent:FireServer(4)
      local _o2325 = workspace:FindFirstChild(_o2324)
      if not _o2325 then
        return
      end
      _o2325:WaitForChild("Quest", 5)
      if not _o2325:FindFirstChild("Quest") then
        return
      end
      local _o2326 = _o2325.Quest.Butter and _o2325.Quest.Butter.PPart
      while _o2326 do
        local _o2327 = _o2326:FindFirstChild("ClickDetector")
        if _o2327 then
          fireclickdetector(_o2327)
        end
        task.wait(0.10000000000000001)
        _o2326 = _o2325:FindFirstChild("Quest") and _o2325.Quest:FindFirstChild("Butter") and _o2325.Quest.Butter:FindFirstChild("PPart")
      end
      task.wait(2)
    end)
  end}, "WriteHere")
  Sections[_o2305]:Divider()
  Sections[_o2305]:Button({Name = "Disable Quest Build Zone", Size = UDim2.fromScale(1, 0), Callback = function()
    local _o2328 = GetTeamZone()
    if _o2328 and workspace:FindFirstChild(_o2328) then
      workspace:FindFirstChild(_o2328).QuestNum.Value = 0
    end
  end}, "WriteHere")
  Sections[_o2305]:Label({Text = "Some quests might not work properly depending on the server."})
end
_o2257["Games/Build A Boat For Treasure/Features/Statistics.lua"] = function(...)
  local _o2329 = "Statistics"
  Sections[_o2329]:Label({Text = "\226\128\148\226\128\148\226\128\148 Auto Farm Statistics \226\128\148\226\128\148\226\128\148"})
  Sections[_o2329]:Divider()
  Sections[_o2329]:SubLabel({Text = "Elapsed Time: 00:00:00"}, "ElapsedTime")
  Sections[_o2329]:SubLabel({Text = "Gold Blocks Gained: 0"}, "GoldBlocksGained")
  Sections[_o2329]:Divider()
  Sections[_o2329]:SubLabel({Text = "Gold Gained: 0"}, "GoldGained")
  Sections[_o2329]:SubLabel({Text = "Calculated Gold/Hour: 0"}, "CalculatedGoldPerHour")
  Sections[_o2329]:Divider()
  Sections[_o2329]:Toggle({Name = "Webhook Active", Fixed = true, Default = false, Callback = function(_o2330)
  end}, "WriteHere")
  Sections[_o2329]:Toggle({Name = "Auto Farm Active", Fixed = true, Default = false, Callback = function(_o2331)
  end}, "WriteHere")
  BoatLibrary:ResetStatistics()
  Maid.BoatStatistics = task.spawn(function()
    while true do
      local _o2332 = false
      repeat
        local _o2333 = NonomyLibrary:ReturnFeatures()
        if not _o2333["AutoFarmGoldFlag"] or not _o2333["AutoFarmGoldFlag"].State then
          BoatLibrary.IsRunning = false
          task.wait(1)
          _o2332 = true
          break
        end
        local _o2334 = BoatLibrary:GetGold()
        local _o2335 = _o2334 - BoatLibrary.LastGoldValue
        if _o2335 > 0 then
          BoatLibrary.TotalGoldGained = BoatLibrary.TotalGoldGained + _o2335
          _o2333["GoldGained"]:UpdateName("Gold Gained: " .. BoatLibrary:FormatNumber(BoatLibrary.TotalGoldGained))
        end
        BoatLibrary.LastGoldValue = _o2334
        BoatLibrary.TotalGoldBlockGained = BoatLibrary:GetGoldBlock() - BoatLibrary.InitialGoldBlockValue
        _o2333["GoldBlocksGained"]:UpdateName("Gold Blocks Gained: " .. BoatLibrary:FormatNumber(BoatLibrary.TotalGoldBlockGained))
        BoatLibrary.IsRunning = true
        BoatLibrary.ClockTime = BoatLibrary.ClockTime + 1
        BoatLibrary.GoldPerHour = BoatLibrary:GetGoldPerHour()
        _o2333["ElapsedTime"]:UpdateName("Elapsed Time: " .. BoatLibrary:FormatTime(BoatLibrary.ClockTime))
        _o2333["CalculatedGoldPerHour"]:UpdateName("Calculated Gold/Hour: " .. BoatLibrary:FormatNumber(BoatLibrary.GoldPerHour))
        task.wait(1)
        _o2332 = true
      until true
      if not _o2332 then
        break
      end
    end
  end)
end
_o2257["Games/Build A Boat For Treasure/Features/Webhooks.lua"] = function(...)
  local _o2336 = "Webhooks"
  Sections[_o2336]:Paragraph({Header = "Discord Webhook Setup", Body = "1. Navigate to your Discord server\n2. Edit the desired channel (Settings)\n3. Go to Integrations \226\134\146 Webhooks\n4. Create New Webhook and copy the URL"})
  Sections[_o2336]:Divider()
  Sections[_o2336]:Toggle({Name = "Enable Webhook Logging", PreferenceGroup = "Webhooks", KeybindEnabled = true, Default = false, Callback = function(_o2337)
  end}, "WebhookEnabled"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "WebhookEnabled"))
  Sections[_o2336]:Input({Name = "Discord Webhook URL", PreferenceGroup = "Webhooks", Placeholder = "https://discord.com/api/webhooks/...", AcceptedCharacters = "All", Callback = function(_o2338)
    if _o2338 and _o2338 ~= "" then
    end
  end}, "DiscordWebhookLink"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "DiscordWebhookLink"))
  Sections[_o2336]:Button({Name = "Try Webhook Connection", KeybindEnabled = true, Callback = function()
    local _o2339 = NonomyLibrary:ReturnFeatures()["DiscordWebhookLink"]:GetInput()
    local _o2340, _o2341 = Webhook:TestDiscordWebhook(_o2339)
    if not _o2340 then
      warn(_o2341)
    end
  end})
end
_o2257["Games/Build A Boat For Treasure/Library/BoatLibrary.lua"] = function(...)
  local _o2342 = {}
  _o2342.ClockTime = 0
  _o2342.IsRunning = false
  _o2342.TotalGoldGained = 0
  _o2342.TotalGoldBlockGained = 0
  _o2342.GoldPerHour = 0
  _o2342.LastGoldValue = 0
  _o2342.InitialGoldBlockValue = 0
  local _o2343 = {Size = Vector3.new(5, 1, 5), Texture = "rbxassetid://118077940678453", DropHeight = 2}
  function _o2342.GetPlayerData(_o2344)
    return Utility:GetPlayer().Data
  end
  function _o2342.GetGold(_o2345)
    return _o2345:GetPlayerData().Gold.Value
  end
  function _o2342.GetGoldBlock(_o2346)
    return _o2346:GetPlayerData().GoldBlock.Value
  end
  function _o2342.ResetStatistics(_o2347)
    _o2347.ClockTime = 0
    _o2347.IsRunning = false
    _o2347.TotalGoldGained = 0
    _o2347.TotalGoldBlockGained = 0
    _o2347.GoldPerHour = 0
    _o2347.LastGoldValue = _o2347:GetGold()
    _o2347.InitialGoldBlockValue = _o2347:GetGoldBlock()
  end
  function _o2342.FormatTime(_o2348, _o2349)
    local _o2350, _o2351 = math.floor(_o2349 / 3600), math.floor(_o2349 % 3600 / 60)
    return string.format("%02d:%02d:%02d", _o2350, _o2351, _o2349 % 60)
  end
  function _o2342.FormatNumber(_o2352, _o2353)
    local _o2354, _o2355 = tostring(_o2353):match("^(-?)(%d+)")
    if not _o2355 then
      return tostring(_o2353)
    end
    local _o2356 = _o2355:reverse():gsub("(%d%d%d)", "%1,"):reverse()
    return _o2354 .. (_o2356:gsub("^,", ""))
  end
  function _o2342.GetGoldPerHour(_o2357)
    if _o2357.ClockTime <= 0 then
      return 0
    end
    return math.floor(_o2357.TotalGoldGained / _o2357.ClockTime * 3600)
  end
  function _o2342.CreatePlatform(_o2358, _o2359)
    local _o2360 = Instance.new("Part")
    _o2360.Size = _o2343.Size
    _o2360.Transparency = 1
    _o2360.CanCollide = true
    _o2360.Anchored = true
    _o2360.CFrame = CFrame.new(_o2359 - Vector3.new(0, _o2343.DropHeight, 0)) * CFrame.Angles(0, math.rad(180), 0)
    _o2360.Parent = workspace
    local _o2361 = Instance.new("Decal")
    _o2361.Texture = _o2343.Texture
    _o2361.Face = Enum.NormalId.Top
    _o2361.Parent = _o2360
    return _o2360
  end
  return _o2342
end
_o2257["Games/Build A Boat For Treasure/Loader.lua"] = function(...)
  return function(_o2362)
    local _o2363 = {MainTabGroup = _o2362:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o2362:TabGroup({Name = "Universal"}), ThirdTabGroup = _o2362:TabGroup({Name = "Player"}), FourthTabGroup = _o2362:TabGroup({Name = "Utilities"}), FifthTabGroup = _o2362:TabGroup({Name = "Settings"})}
    local _o2364 = {AutoFarm = _o2363.MainTabGroup:Tab({Name = "Auto Farm", Image = "rbxassetid://10709811110"}), Player = _o2363.MainTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Logs = _o2363.MainTabGroup:Tab({Name = "Logs", Image = "rbxassetid://10734943448"}), Universal = _o2363.SecondaryTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o2363.SecondaryTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o2363.SecondaryTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Visuals = _o2363.ThirdTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Teleport = _o2363.ThirdTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Server = _o2363.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o2363.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o2363.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o2363.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o2365 = {["Auto Gold Farm"] = _o2364.AutoFarm:Section({Side = "Left"}), ["Auto Quests"] = _o2364.AutoFarm:Section({Side = "Right"}), ["Auto Buy Chests"] = _o2364.AutoFarm:Section({Side = "Left"}), ["Auto Buy Items"] = _o2364.AutoFarm:Section({Side = "Right"}), ["Client Movement"] = _o2364.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o2364.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o2364.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Webhooks"] = _o2364.Logs:Section({Side = "Left"}), ["Statistics"] = _o2364.Logs:Section({Side = "Right"}), ["Player Flinging"] = _o2364.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o2364.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o2364.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o2364.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o2364.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o2364.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o2364.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o2364.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o2364.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o2364.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o2364.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o2364.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o2364.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Core Visuals"] = _o2364.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o2364.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o2364.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Camera Modifications"] = _o2364.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Teleports"] = _o2364.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o2364.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Session"] = _o2364.Server:Section({Side = "Left"}), ["Server Information"] = _o2364.Server:Section({Side = "Left"}), ["Player Information"] = _o2364.Server:Section({Side = "Left"}), ["Staff Watch"] = _o2364.Server:Section({Side = "Right"}), ["Server Logs"] = _o2364.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o2364.Server:Section({Side = "Right"}), ["Developer Mode"] = _o2364.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o2364.Debug:Section({Side = "Right"}), ["Log Reports"] = _o2364.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o2364.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o2364.Settings:Section({Side = "Right"})}
    return {TabGroups = _o2363, AvailableTabs = _o2364, Sections = _o2365}
  end
end
_o2257["Games/Build A Boat For Treasure/Pre.lua"] = function(...)
  getgenv().BoatLibrary = require("Games/Build A Boat For Treasure/Library/BoatLibrary.lua")
end
if type(_o2255) == "function" then
  _o2255(_o2257, _o2256, _o2258, _o2259)
end
return true
