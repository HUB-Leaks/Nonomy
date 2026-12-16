local _o2071 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o2072 = {}
local _o2073 = {}
local _o2074 = {["Games/Ride A Pet/Features/Auto Tutorial.lua"] = "Auto Tutorial", ["Games/Ride A Pet/Features/Currency Management.lua"] = "Currency Management", ["Games/Ride A Pet/Features/Game Teleports.lua"] = "Game Teleports", ["Games/Ride A Pet/Features/Perception Options.lua"] = "Perception Options", ["Games/Ride A Pet/Features/Pet Collection.lua"] = "Pet Collection", ["Games/Ride A Pet/Features/Pet Management.lua"] = "Pet Management", ["Games/Ride A Pet/Features/Riding Enhancements.lua"] = "Riding Enhancements", ["Games/Ride A Pet/Features/Shop Automation.lua"] = "Shop Automation", ["Games/Ride A Pet/Features/Wild Eggs.lua"] = "Wild Eggs"}
local _o2075 = {["Games/Ride A Pet/Features/Auto Tutorial.lua"] = {}, ["Games/Ride A Pet/Features/Currency Management.lua"] = {}, ["Games/Ride A Pet/Features/Game Teleports.lua"] = {}, ["Games/Ride A Pet/Features/Perception Options.lua"] = {}, ["Games/Ride A Pet/Features/Pet Collection.lua"] = {}, ["Games/Ride A Pet/Features/Pet Management.lua"] = {}, ["Games/Ride A Pet/Features/Riding Enhancements.lua"] = {}, ["Games/Ride A Pet/Features/Shop Automation.lua"] = {}, ["Games/Ride A Pet/Features/Wild Eggs.lua"] = {}}
_o2073["Games/Ride A Pet/Features/Auto Tutorial.lua"] = function(...)
  local _o2076 = "Auto Tutorial"
  Sections[_o2076]:Toggle({Name = "Enable Auto Complete Tutorial", KeybindEnabled = true, Default = false, Callback = function(_o2077)
    if not _o2077 then
      Utility:KillMaidInstance("AutoCompleteTutorial")
      return
    end
    if not RideAPetLibrary:IsTutorialActive() then
      Utility:Notify(false, "Tutorial is already finished!")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Complete_Tutorial"]:UpdateState(false, true)
      return
    end
    Maid.AutoCompleteTutorial = task.spawn(function()
      local _o2084, _o2085 = {{"Snail", function()
        RideAPetLibrary:MountPet(RideAPetLibrary.TutorialSnailKey)
      end}, {"Ride Pet", function()
          RideAPetLibrary:MountPet(RideAPetLibrary.TutorialSnailKey)
        end}, {"Gear Shop", function()
            RideAPetLibrary:OpenGearShop()
          end}, {"Rick's Shop", function()
              RideAPetLibrary:OpenGearShop()
            end}, {"Buy Advanced Radar", function()
                if not RideAPetLibrary:FindToolByName(RideAPetLibrary.TutorialRadarName) then
                  RideAPetLibrary:FireRemote("BuyWithCash", "Gears", RideAPetLibrary.TutorialRadarName)
                  task.wait(1)
                end
                RideAPetLibrary:CloseShop()
              end}, {"Use Radar", function()
                  if RideAPetLibrary:EquipTool(RideAPetLibrary:FindToolByName(RideAPetLibrary.TutorialRadarName)) then
                    RideAPetLibrary:FireRemote("ActivateRadar")
                  end
                end}, {"Find Rare Egg", function()
                      for _o2078, _o2079 in ipairs(RideAPetLibrary:GetSpawnedEggs()) do
                        if _o2079.Private and RideAPetLibrary:TeleportNear(_o2079.Position) then
                          task.wait(0.40000000000000002)
                          RideAPetLibrary:PickupSpawnedEgg(_o2079)
                          task.wait(0.59999999999999998)
                        end
                      end
                    end}, {"Bring Back Egg", function()
                            RideAPetLibrary:DeliverBasket()
                          end}, {"Hatch Rare Egg", function()
                              RideAPetLibrary:HatchTutorialEggs(true)
                            end}, {"Hatch One Egg", function()
                                RideAPetLibrary:HatchTutorialEggs(false)
                              end}, {"Egg", function()
                                  for _o2080, _o2081 in ipairs(RideAPetLibrary:GetEggTools()) do
                                    if not RideAPetLibrary:PlantEgg(_o2081) then
                                      break
                                    end
                                  end
                                end}, {"Get Off", function()
                                        RideAPetLibrary:Dismount()
                                      end}, {"Place Pet", function()
                                          RideAPetLibrary:PlaceBestPets(0.20000000000000001)
                                        end}, {"Cash", function()
                                            RideAPetLibrary:CollectAllIncome(true, 0.14999999999999999)
                                          end}, {"Upgrade", function()
                                              local _o2082 = RideAPetLibrary:GetSavedValue("HatchUpgrades")
                                              RideAPetLibrary:TeleportNear(RideAPetLibrary:GetHatchUpgradePosition())
                                              task.wait(0.29999999999999999)
                                              RideAPetLibrary:BuyLuckUpgrade()
                                              local _o2083 = os.clock() + 3
                                              while RideAPetLibrary:GetSavedValue("HatchUpgrades") == _o2082 and os.clock() < _o2083 do
                                                task.wait(0.10000000000000001)
                                              end
                                            end}}, os.clock() + NonomyLibrary:ReturnFeatures()["Tutorial_Timeout"]:GetValue()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Complete_Tutorial"].State and RideAPetLibrary:IsTutorialActive() and os.clock() < _o2085 do
        local _o2086, _o2087 = RideAPetLibrary:GetTutorialInstruction(), false
        for _o2088, _o2089 in ipairs(_o2084) do
          if string.find(_o2086, _o2089[1], 1, true) then
            _o2089[2]()
            _o2087 = true
            break
          end
        end
        if not _o2087 and Utility:GetPlayer():GetAttribute("TutorialFinalEggResolved") == true then
          RideAPetLibrary:HatchTutorialEggs(true)
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Tutorial_Step_Delay"]:GetValue())
      end
      Utility:Notify(false, RideAPetLibrary:IsTutorialActive() and "Tutorial auto complete stopped!" or "Tutorial completed!")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Complete_Tutorial"]:UpdateState(false, true)
    end)
  end}, "WriteHere")
  Sections[_o2076]:Slider({Name = "Tutorial Step Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o2090)
  end}, "WriteHere")
  Sections[_o2076]:Slider({Name = "Tutorial Timeout", DisplayMethod = "Round", Minimum = 30, Maximum = 600, Default = 300, Callback = function(_o2091)
  end}, "WriteHere")
end
_o2073["Games/Ride A Pet/Features/Currency Management.lua"] = function(...)
  local _o2092 = "Currency Management"
  Sections[_o2092]:Toggle({Name = "Enable Auto Collect Income", KeybindEnabled = true, Default = false, Callback = function(_o2093)
    if not _o2093 then
      Utility:KillMaidInstance("AutoCollectIncome")
      return
    end
    Maid.AutoCollectIncome = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Collect_Income"].State do
        local _o2094 = NonomyLibrary:ReturnFeatures()
        RideAPetLibrary:CollectAllIncome(_o2094["Collection_Method"]:IsSelected("Teleport To Pets"), _o2094["Collection_Teleport_Delay"]:GetValue())
        task.wait(_o2094["Collection_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2092]:Slider({Name = "Collection Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 0.5, Callback = function(_o2095)
  end}, "WriteHere")
  Sections[_o2092]:Slider({Name = "Collection Teleport Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, Default = 0.10000000000000001, Callback = function(_o2096)
  end}, "WriteHere")
  Sections[_o2092]:Dropdown({Name = "Collection Method", Search = false, Multi = false, Required = true, Options = {"Remote", "Teleport To Pets"}, Default = 1, Callback = function(_o2097)
  end}, "WriteHere")
  Sections[_o2092]:Divider()
  Sections[_o2092]:Toggle({Name = "Enable Auto Claim Offline", KeybindEnabled = true, Default = false, Callback = function(_o2098)
    if not _o2098 then
      Utility:KillMaidInstance("AutoClaimOffline")
      return
    end
    Maid.AutoClaimOffline = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Claim_Offline"].State do
        if RideAPetLibrary:IsOfflineEarningsPending() and RideAPetLibrary:ClaimOfflineEarnings() then
          Utility:Notify(false, "Claimed offline earnings!")
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Offline_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2092]:Slider({Name = "Offline Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o2099)
  end}, "WriteHere")
  Sections[_o2092]:Divider()
  Sections[_o2092]:Toggle({Name = "Enable Auto Upgrade Luck", KeybindEnabled = true, Default = false, Callback = function(_o2100)
    if not _o2100 then
      Utility:KillMaidInstance("AutoUpgradeLuck")
      return
    end
    Maid.AutoUpgradeLuck = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Upgrade_Luck"].State do
        local _o2101 = NonomyLibrary:ReturnFeatures()
        if _o2101["Use_Free_Upgrades_First"].State then
          RideAPetLibrary:UseFreeLuckUpgrades()
        end
        RideAPetLibrary:BuyLuckUpgrade()
        task.wait(_o2101["Luck_Upgrade_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2092]:CheckBox({Name = "Use Free Upgrades First", Default = true, Callback = function(_o2102)
  end}, "WriteHere")
  Sections[_o2092]:Slider({Name = "Luck Upgrade Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o2103)
  end}, "WriteHere")
  Sections[_o2092]:Divider()
  Sections[_o2092]:Toggle({Name = "Enable Auto Rebirth", KeybindEnabled = true, Default = false, Callback = function(_o2104)
    if not _o2104 then
      Utility:KillMaidInstance("AutoRebirth")
      return
    end
    Maid.AutoRebirth = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Rebirth"].State do
        if RideAPetLibrary:Rebirth() then
          Utility:Notify(false, "Rebirthed!")
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Rebirth_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2092]:Slider({Name = "Rebirth Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 120, Default = 1, Callback = function(_o2105)
  end}, "WriteHere")
  Sections[_o2092]:Divider()
  Sections[_o2092]:Toggle({Name = "Enable Auto Claim Index Rewards", KeybindEnabled = true, Default = false, Callback = function(_o2106)
    if not _o2106 then
      Utility:KillMaidInstance("AutoClaimIndex")
      return
    end
    Maid.AutoClaimIndex = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Claim_Index_Rewards"].State do
        if RideAPetLibrary:ClaimIndexReward() then
          Utility:Notify(false, "Claimed index reward!")
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Index_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2092]:Slider({Name = "Index Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o2107)
  end}, "WriteHere")
end
_o2073["Games/Ride A Pet/Features/Game Teleports.lua"] = function(...)
  local _o2108 = "Game Teleports"
  Sections[_o2108]:Button({Name = "Teleport To Location", KeybindEnabled = true, Callback = function()
    local _o2109, _o2110 = RideAPetLibrary:GetTeleportPosition(NonomyLibrary:ReturnFeatures()["Teleport_Location"]:GetSelected()), Utility:GetHumanoidRootPart()
    if _o2109 and _o2110 then
      _o2110.CFrame = CFrame.new(_o2109)
    end
  end}, "WriteHere")
  Sections[_o2108]:Dropdown({Name = "Teleport Location", Search = false, Multi = false, Required = true, Options = RideAPetLibrary.TeleportNames, Default = 1, Callback = function(_o2111)
  end}, "WriteHere")
end
_o2073["Games/Ride A Pet/Features/Perception Options.lua"] = function(...)
  local _o2112 = "Perception Options"
  Sections[_o2112]:Toggle({Name = "Enable Pet ESP", KeybindEnabled = true, Default = false, Callback = function(_o2113)
    if not _o2113 then
      if Maid.PetESP ~= nil then
        Maid.PetESP.Disable()
      end
      Maid.PetESP = nil
      return
    end
    local _o2114 = RideAPetLibrary:GetPlot()
    local _o2115 = _o2114 and _o2114:FindFirstChild("Pets")
    if not _o2115 then
      return
    end
    local _o2116 = NonomyLibrary:ReturnFeatures()
    Maid.PetESP = PerceptionLibrary.AddEntityFolder(_o2115, "Pets", {ShowBoxes = _o2116["Show_Boxes"].State, ShowName = true, ShowDistance = _o2116["Show_Distance"].State, DefaultESPColor = _o2116["Pet_ESP_Color"].Color}, {ConfirmTarget = function(_o2117)
      return _o2117:IsA("Model")
    end, GetPosition = function(_o2118)
        local _o2119, _o2120 = Utility:GetHumanoidRootPart(), _o2118:GetPivot().Position
        if _o2119 and (_o2119.Position - _o2120).Magnitude > NonomyLibrary:ReturnFeatures()["ESP_Distance"]:GetValue() then
          return nil
        end
        return _o2120
      end, GetName = function(_o2121)
          local _o2122 = RideAPetLibrary:GetPetName(_o2121)
          local _o2123 = RideAPetLibrary:GetPetData(_o2122)
          return string.format("%s [%s] $%d/s", _o2122, _o2123 and _o2123.Rarity or "Common", RideAPetLibrary:GetPetIncome(_o2121))
        end, GetEntityColor = function(_o2124)
            local _o2125, _o2126 = NonomyLibrary:ReturnFeatures(), RideAPetLibrary:GetPetData(RideAPetLibrary:GetPetName(_o2124))
            if _o2125["Show_Rarity_Colors"].State then
              return RideAPetLibrary:GetRarityColor(_o2126 and _o2126.Rarity)
            end
            return _o2125["Pet_ESP_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o2112]:ColorPicker({Name = "Pet ESP Color", Default = Color3.fromRGB(255, 170, 0), Callback = function(_o2127)
  end}, "WriteHere")
  Sections[_o2112]:Divider()
  Sections[_o2112]:Toggle({Name = "Enable Egg ESP", KeybindEnabled = true, Default = false, Callback = function(_o2128)
    if not _o2128 then
      if Maid.EggESP ~= nil then
        Maid.EggESP.Disable()
      end
      Maid.EggESP = nil
      return
    end
    local _o2129, _o2130 = NonomyLibrary:ReturnFeatures(), {}
    Maid.EggESP = PerceptionLibrary.AddEntityFolder(function()
      local _o2131, _o2132 = NonomyLibrary:ReturnFeatures(), {}
      _o2130 = {}
      for _o2133, _o2134 in ipairs(RideAPetLibrary:GetEggESPEntries(_o2131["Show_Placed_Eggs"].State, _o2131["Show_Wild_Eggs"].State)) do
        _o2130[_o2134.Key] = _o2134
        _o2132[_o2134.Key] = _o2134.Position
      end
      return _o2132
    end, "Eggs", {ShowBoxes = _o2129["Show_Boxes"].State, ShowDistance = _o2129["Show_Distance"].State, DefaultESPColor = _o2129["Egg_ESP_Color"].Color, Update = {UpdateInterval = 0.5}, ShowName = true, AutoScaleBox = true}, {GetPosition = function(_o2135)
        local _o2136 = Utility:GetHumanoidRootPart()
        if not _o2130[_o2135.Name] then
          return nil
        end
        if _o2136 and (_o2136.Position - _o2135.Position).Magnitude > NonomyLibrary:ReturnFeatures()["ESP_Distance"]:GetValue() then
          return nil
        end
        return _o2135.Position
      end, GetName = function(_o2137)
          local _o2138 = _o2130[_o2137.Name]
          return _o2138 and string.format("%s [%s]", _o2138.Name, _o2138.Status) or _o2137.Name
        end, GetEntityColor = function(_o2139)
            local _o2140, _o2141 = NonomyLibrary:ReturnFeatures(), _o2130[_o2139.Name]
            if _o2141 and _o2140["Show_Rarity_Colors"].State then
              return RideAPetLibrary:GetRarityColor(_o2141.Rarity)
            end
            return _o2140["Egg_ESP_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o2112]:ColorPicker({Name = "Unknown Egg ESP Color", Default = Color3.fromRGB(255, 255, 255), Callback = function(_o2142)
  end}, "Egg_ESP_Color")
  Sections[_o2112]:Divider()
  Sections[_o2112]:CheckBox({Name = "Show Placed Eggs", Default = true, Callback = function(_o2143)
  end}, "WriteHere")
  Sections[_o2112]:CheckBox({Name = "Show Wild Eggs", Default = true, Callback = function(_o2144)
  end}, "WriteHere")
  Sections[_o2112]:Divider()
  Sections[_o2112]:CheckBox({Name = "Show Rarity Colors", Default = true, Callback = function(_o2145)
  end}, "WriteHere")
  Sections[_o2112]:CheckBox({Name = "Show Boxes", Default = true, Callback = function(_o2146)
  end}, "WriteHere")
  Sections[_o2112]:Divider()
  Sections[_o2112]:CheckBox({Name = "Show Distance", Default = true, Callback = function(_o2147)
  end}, "WriteHere")
  Sections[_o2112]:Slider({Name = "ESP Distance", DisplayMethod = "Round", Minimum = 100, Maximum = 10000, Default = 10000, Callback = function(_o2148)
  end}, "WriteHere")
end
_o2073["Games/Ride A Pet/Features/Pet Collection.lua"] = function(...)
  local _o2149 = "Pet Collection"
  Sections[_o2149]:Toggle({Name = "Enable Auto Hatch", KeybindEnabled = true, Default = false, PremiumFeature = true, Callback = function(_o2150)
    if not _o2150 then
      Utility:KillMaidInstance("AutoHatch")
      return
    end
    Maid.AutoHatch = task.spawn(function()
      local _o2151 = 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Hatch"].State do
        local _o2152 = NonomyLibrary:ReturnFeatures()
        if _o2152["Stop_At_Max_Hatches"].State and _o2151 >= _o2152["Max_Hatches"]:GetValue() then
          Utility:Notify(false, string.format("Reached %d hatches!", _o2151))
          _o2152["Enable_Auto_Hatch"]:UpdateState(false, true)
          return
        end
        for _o2153, _o2154 in ipairs(RideAPetLibrary:GetEggs()) do
          if RideAPetLibrary:HatchEgg(_o2154) then
            _o2151 = _o2151 + 1
            task.wait(_o2152["Hatch_Interval"]:GetValue())
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o2149]:CheckBox({Name = "Stop At Max Hatches", Default = false, PremiumFeature = true, Callback = function(_o2155)
  end}, "WriteHere")
  Sections[_o2149]:Slider({Name = "Max Hatches", DisplayMethod = "Round", Minimum = 1, Maximum = 1000, Default = 100, PremiumFeature = true, Callback = function(_o2156)
  end}, "WriteHere")
  Sections[_o2149]:Slider({Name = "Hatch Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, PremiumFeature = true, Callback = function(_o2157)
  end}, "WriteHere")
  Sections[_o2149]:Divider()
  Sections[_o2149]:Toggle({Name = "Enable Rarity Notification", KeybindEnabled = true, Default = false, PremiumFeature = true, Callback = function(_o2158)
    if not _o2158 then
      Utility:KillMaidInstance("RarityNotification")
      return
    end
    local _o2159 = Utility:GetPlayer():WaitForChild("Backpack", 10)
    if not _o2159 then
      return
    end
    Maid.RarityNotification = _o2159.ChildAdded:Connect(function(_o2160)
      if not _o2160:IsA("Tool") or not _o2160:HasTag("Pet") then
        return
      end
      local _o2161 = RideAPetLibrary:GetPetName(_o2160)
      local _o2162 = RideAPetLibrary:GetPetData(_o2161)
      local _o2163, _o2164 = _o2162 and _o2162.Rarity or "Common", NonomyLibrary:ReturnFeatures()["Notify_Rarity_Above"]:GetSelected()
      if RideAPetLibrary:GetRarityLevel(_o2163) >= RideAPetLibrary:GetRarityLevel(_o2164) then
        Utility:Notify(false, string.format("Hatched %s %s!", _o2163, _o2161))
      end
    end)
  end}, "WriteHere")
  Sections[_o2149]:Dropdown({Name = "Notify Rarity Above", Search = false, Multi = false, Required = true, Options = RideAPetLibrary.RarityOrder, Default = 4, PremiumFeature = true, Callback = function(_o2165)
  end}, "WriteHere")
  Sections[_o2149]:Divider()
  Sections[_o2149]:Toggle({Name = "Enable Auto Plant Eggs", KeybindEnabled = true, Default = false, PremiumFeature = true, Callback = function(_o2166)
    if not _o2166 then
      Utility:KillMaidInstance("AutoPlantEggs")
      return
    end
    Maid.AutoPlantEggs = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Plant_Eggs"].State do
        local _o2167 = NonomyLibrary:ReturnFeatures()
        if RideAPetLibrary:GetFreeEggSlots() > 0 then
          for _o2168, _o2169 in ipairs(RideAPetLibrary:GetEggTools()) do
            if not _o2167["Enable_Auto_Plant_Eggs"].State or not RideAPetLibrary:PlantEgg(_o2169) then
              break
            end
            task.wait(_o2167["Plant_Delay"]:GetValue())
          end
        end
        task.wait(_o2167["Plant_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2149]:Slider({Name = "Plant Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, PremiumFeature = true, Callback = function(_o2170)
  end}, "WriteHere")
  Sections[_o2149]:Slider({Name = "Plant Check Interval", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 30, Default = 1, PremiumFeature = true, Callback = function(_o2171)
  end}, "WriteHere")
end
_o2073["Games/Ride A Pet/Features/Pet Management.lua"] = function(...)
  local _o2172 = "Pet Management"
  Sections[_o2172]:Toggle({Name = "Enable Auto Feed", KeybindEnabled = true, Default = false, Callback = function(_o2173)
    if not _o2173 then
      Utility:KillMaidInstance("AutoFeed")
      return
    end
    Maid.AutoFeed = task.spawn(function()
      local _o2174
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Feed"].State do
        local _o2175 = NonomyLibrary:ReturnFeatures()
        local _o2176, _o2177 = _o2175["Feed_Food"]:GetSelected(), math.min(_o2175["Feed_Until_Age"]:GetValue(), RideAPetLibrary:GetMaxPetAge())
        local _o2178, _o2179 = RideAPetLibrary:GetFeedablePets(_o2175["Feed_Method"]:GetSelected(), _o2177), nil
        if not RideAPetLibrary:FindFoodTool(_o2176) then
          _o2179 = _o2176 == "Any" and "Auto Feed: no food in your inventory" or "Auto Feed: you have no " .. tostring(_o2176)
        elseif #_o2178 == 0 then
          _o2179 = "Auto Feed: no pets to feed, place pets or raise Feed Until Age"
        end
        if _o2179 ~= _o2174 then
          _o2174 = _o2179
          if _o2179 and _o2175["Feed_Notifications"].State then
            Utility:Notify(false, _o2179)
          end
        end
        if not _o2179 then
          for _o2180, _o2181 in ipairs(_o2178) do
            if not RideAPetLibrary:FeedPet(_o2181, _o2176) then
              break
            end
            task.wait(_o2175["Feed_Speed"]:GetValue())
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o2172]:CheckBox({Name = "Feed Notifications", Default = true, Callback = function(_o2182)
  end}, "WriteHere")
  Sections[_o2172]:Slider({Name = "Feed Until Age", DisplayMethod = "Round", Minimum = 2, Maximum = 100, Default = 100, Callback = function(_o2183)
  end}, "WriteHere")
  Sections[_o2172]:Slider({Name = "Feed Speed", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 0.5, Callback = function(_o2184)
  end}, "WriteHere")
  Sections[_o2172]:Dropdown({Name = "Feed Food", Search = true, Multi = false, Required = true, Options = {"Any", table.unpack(RideAPetLibrary:GetFoodNames())}, Default = 1, Callback = function(_o2185)
  end}, "WriteHere")
  Sections[_o2172]:Dropdown({Name = "Feed Method", Search = false, Multi = false, Required = true, Options = {"Closest", "All Placed", "Riding Only"}, Default = 2, Callback = function(_o2186)
  end}, "WriteHere")
  Sections[_o2172]:Divider()
  Sections[_o2172]:Toggle({Name = "Enable Auto Place Best Pets", KeybindEnabled = true, Default = false, Callback = function(_o2187)
    if not _o2187 then
      Utility:KillMaidInstance("AutoPlaceBestPets")
      return
    end
    Maid.AutoPlaceBestPets = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Place_Best_Pets"].State do
        local _o2188 = NonomyLibrary:ReturnFeatures()
        if not (_o2188["Skip_While_Riding"].State and RideAPetLibrary:IsRiding()) then
          RideAPetLibrary:PlaceBestPets(_o2188["Place_Action_Delay"]:GetValue())
        end
        task.wait(_o2188["Place_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2172]:CheckBox({Name = "Skip While Riding", Default = true, Callback = function(_o2189)
  end}, "WriteHere")
  Sections[_o2172]:Slider({Name = "Place Check Interval", DisplayMethod = "Round", Minimum = 1, Maximum = 60, Default = 5, Callback = function(_o2190)
  end}, "WriteHere")
  Sections[_o2172]:Slider({Name = "Place Action Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.20000000000000001, Callback = function(_o2191)
  end}, "WriteHere")
  Sections[_o2172]:Divider()
  Sections[_o2172]:Toggle({Name = "Enable Pet Growth Monitor", KeybindEnabled = true, Default = false, Callback = function(_o2192)
    if not _o2192 then
      Utility:KillMaidInstance("PetGrowthMonitor")
      return
    end
    Maid.PetGrowthMonitor = task.spawn(function()
      local _o2193 = {}
      for _o2194, _o2195 in ipairs(RideAPetLibrary:GetPlayerPets()) do
        _o2193[_o2195.Key] = _o2195.Age
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Pet_Growth_Monitor"].State do
        local _o2196, _o2197 = NonomyLibrary:ReturnFeatures(), RideAPetLibrary:GetMaxPetAge()
        for _o2198, _o2199 in ipairs(RideAPetLibrary:GetPlayerPets()) do
          local _o2200 = _o2193[_o2199.Key]
          _o2193[_o2199.Key] = _o2199.Age
          if _o2200 and _o2199.Age > _o2200 then
            if _o2199.Age >= _o2197 then
              Utility:Notify(false, string.format("%s is fully grown!", _o2199.Name))
            elseif not _o2196["Only_Notify_Fully_Grown"].State then
              Utility:Notify(false, string.format("%s grew to age %d!", _o2199.Name, _o2199.Age))
            end
          end
        end
        task.wait(_o2196["Growth_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2172]:CheckBox({Name = "Only Notify Fully Grown", Default = false, Callback = function(_o2201)
  end}, "WriteHere")
  Sections[_o2172]:Slider({Name = "Growth Check Interval", DisplayMethod = "Round", Minimum = 1, Maximum = 60, Default = 5, Callback = function(_o2202)
  end}, "WriteHere")
  Sections[_o2172]:Divider()
  Sections[_o2172]:Button({Name = "Place Best Pets", KeybindEnabled = true, Callback = function()
    local _o2203 = RideAPetLibrary:PlaceBestPets(NonomyLibrary:ReturnFeatures()["Place_Action_Delay"]:GetValue())
    Utility:Notify(false, _o2203 > 0 and "Placed best pets!" or "Best pets already placed!")
  end}, "WriteHere")
end
_o2073["Games/Ride A Pet/Features/Riding Enhancements.lua"] = function(...)
  local _o2204 = "Riding Enhancements"
  Sections[_o2204]:Toggle({Name = "Enable Riding Speed", KeybindEnabled = true, Default = false, Callback = function(_o2205)
    if not _o2205 then
      Utility:KillMaidInstance("RidingSpeed")
      Utility:KillMaidInstance("RidingSpeedRestore")
      return
    end
    local _o2206, _o2207
    Maid.RidingSpeedRestore = function()
      if _o2206 then
        RideAPetLibrary:SetRidingSpeed(_o2206)
      end
    end
    Maid.RidingSpeed = Services.RunService.Heartbeat:Connect(function()
      local _o2208 = Utility:GetCharacterTimeout() and Utility:GetHumanoid()
      if not _o2208 or not RideAPetLibrary:IsRiding() then
        return
      end
      if _o2208.WalkSpeed ~= _o2207 then
        _o2206 = _o2208.WalkSpeed
      end
      _o2207 = NonomyLibrary:ReturnFeatures()["Riding_Speed"]:GetValue()
      RideAPetLibrary:SetRidingSpeed(_o2207)
    end)
  end}, "WriteHere")
  Sections[_o2204]:Slider({Name = "Riding Speed", DisplayMethod = "Round", Minimum = 16, Maximum = 500, Default = 150, Callback = function(_o2209)
  end}, "WriteHere")
  Sections[_o2204]:Divider()
  Sections[_o2204]:Toggle({Name = "Enable Auto Mount", KeybindEnabled = true, Default = false, Callback = function(_o2210)
    if not _o2210 then
      Utility:KillMaidInstance("AutoMount")
      return
    end
    Maid.AutoMount = task.spawn(function()
      local _o2211, _o2212 = nil, NonomyLibrary:ReturnFeatures()["Only_Mount_On_Respawn"].State and Utility:GetCharacter() or nil
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Mount"].State do
        local _o2213, _o2214, _o2215, _o2216 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacter(), Utility:GetHumanoid(), RideAPetLibrary:IsRiding() and RideAPetLibrary:GetEquippedPet()
        if _o2216 then
          _o2211 = _o2216.Key
        end
        local _o2217 = _o2214 and _o2215 and _o2215.Health > 0 and not _o2216 and #RideAPetLibrary:GetPetTools() > 0
        if _o2217 and (_o2214 ~= _o2212 or _o2213["Keep_Mounted"].State) then
          _o2212 = _o2214
          task.wait(_o2213["Auto_Mount_Delay"]:GetValue())
          RideAPetLibrary:MountPet(_o2213["Mount_Last_Ridden_Pet"].State and _o2211 or nil)
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o2204]:CheckBox({Name = "Keep Mounted", Default = false, Callback = function(_o2218)
  end}, "WriteHere")
  Sections[_o2204]:CheckBox({Name = "Only Mount On Respawn", Default = false, Callback = function(_o2219)
  end}, "WriteHere")
  Sections[_o2204]:CheckBox({Name = "Mount Last Ridden Pet", Default = true, Callback = function(_o2220)
  end}, "WriteHere")
  Sections[_o2204]:Slider({Name = "Auto Mount Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 10, Default = 1, Callback = function(_o2221)
  end}, "WriteHere")
  Sections[_o2204]:Divider()
  Sections[_o2204]:Button({Name = "Mount Pet", KeybindEnabled = true, Callback = function()
    Utility:Notify(false, RideAPetLibrary:MountPet(nil) and "Mounted pet!" or "Couldn't mount a pet!")
  end}, "WriteHere")
  Sections[_o2204]:Button({Name = "Dismount Pet", KeybindEnabled = true, Callback = function()
    RideAPetLibrary:Dismount()
  end}, "WriteHere")
  Sections[_o2204]:Button({Name = "Quick Switch Pets", KeybindEnabled = true, Callback = function()
    local _o2222 = RideAPetLibrary:QuickSwitchPet()
    Utility:Notify(false, _o2222 and "Switched to " .. _o2222 .. "!" or "No pets to switch to!")
  end}, "WriteHere")
end
_o2073["Games/Ride A Pet/Features/Shop Automation.lua"] = function(...)
  local _o2223 = "Shop Automation"
  Sections[_o2223]:Toggle({Name = "Enable Auto Buy Gears", KeybindEnabled = true, Default = false, PremiumFeature = true, Callback = function(_o2224)
    if not _o2224 then
      Utility:KillMaidInstance("AutoBuyGears")
      Utility:KillMaidInstance("AutoBuyGearsStock")
      return
    end
    local _o2225 = {}
    Maid.AutoBuyGearsStock = RideAPetLibrary:TrackShopStock(function(_o2226)
      _o2225 = _o2226
    end)
    Maid.AutoBuyGears = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Gears"].State do
        local _o2227 = NonomyLibrary:ReturnFeatures()
        for _o2228, _o2229 in pairs(_o2227["Buy_Gear_Items"]:GetOptions()) do
          if _o2229 and RideAPetLibrary:BuyShopItem("Gears", _o2228, _o2225) then
            task.wait(_o2227["Gear_Buy_Delay"]:GetValue())
          end
        end
        task.wait(_o2227["Gear_Buy_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2223]:Slider({Name = "Gear Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 1, PremiumFeature = true, Callback = function(_o2230)
  end}, "WriteHere")
  Sections[_o2223]:Slider({Name = "Gear Buy Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.20000000000000001, PremiumFeature = true, Callback = function(_o2231)
  end}, "WriteHere")
  Sections[_o2223]:Dropdown({Name = "Buy Gear Items", Search = true, Multi = true, Required = false, Options = RideAPetLibrary:GetShopItemNames("Gears"), Default = {}, PremiumFeature = true, Callback = function(_o2232)
  end}, "WriteHere")
  Sections[_o2223]:Divider()
  Sections[_o2223]:Toggle({Name = "Enable Auto Buy Food", KeybindEnabled = true, Default = false, Callback = function(_o2233)
    if not _o2233 then
      Utility:KillMaidInstance("AutoBuyFood")
      Utility:KillMaidInstance("AutoBuyFoodStock")
      return
    end
    local _o2234 = {}
    Maid.AutoBuyFoodStock = RideAPetLibrary:TrackShopStock(function(_o2235)
      _o2234 = _o2235
    end)
    Maid.AutoBuyFood = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Food"].State do
        local _o2236 = NonomyLibrary:ReturnFeatures()
        for _o2237, _o2238 in pairs(_o2236["Buy_Food_Items"]:GetOptions()) do
          if _o2238 and RideAPetLibrary:BuyShopItem("Food", _o2237, _o2234) then
            task.wait(_o2236["Food_Buy_Delay"]:GetValue())
          end
        end
        task.wait(_o2236["Food_Buy_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2223]:Slider({Name = "Food Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 1, Callback = function(_o2239)
  end}, "WriteHere")
  Sections[_o2223]:Slider({Name = "Food Buy Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.20000000000000001, Callback = function(_o2240)
  end}, "WriteHere")
  Sections[_o2223]:Dropdown({Name = "Buy Food Items", Search = true, Multi = true, Required = false, Options = RideAPetLibrary:GetFoodNames(), Default = {}, Callback = function(_o2241)
  end}, "WriteHere")
end
_o2073["Games/Ride A Pet/Features/Wild Eggs.lua"] = function(...)
  local _o2242 = "Wild Eggs"
  Sections[_o2242]:Toggle({Name = "Enable Auto Collect Wild Eggs", KeybindEnabled = true, Default = false, PremiumFeature = true, Callback = function(_o2243)
    if not _o2243 then
      Utility:KillMaidInstance("AutoCollectWildEggs")
      Utility:KillMaidInstance("AutoCollectWildEggsNoclip")
      Utility:KillMaidInstance("AutoCollectWildEggsDrive")
      return
    end
    local _o2244, _o2245, _o2246, _o2247, _o2248, _o2249 = Vector3.new(1, 0, 1), nil, nil, nil, false, {}
    Maid.AutoCollectWildEggsDrive = function()
      Services.RunService:UnbindFromRenderStep("NonomyWildEggs")
      local _o2250 = Utility:GetHumanoid()
      if _o2250 then
        _o2250:Move(Vector3.zero)
      end
      if _o2246 then
        RideAPetLibrary:SetRidingSpeed(_o2246)
      end
      for _o2251, _o2252 in pairs(_o2249) do
        _o2251.CanCollide = _o2252
      end
    end
    Services.RunService:BindToRenderStep("NonomyWildEggs", Enum.RenderPriority.Character.Value + 1, function()
      local _o2253 = Utility:GetHumanoid()
      if _o2253 and _o2245 then
        _o2253:Move(_o2245)
      end
    end)
    Maid.AutoCollectWildEggsNoclip = Services.RunService.Stepped:Connect(function()
      if _o2248 then
        for _o2254, _o2255 in ipairs(RideAPetLibrary:GetRiderParts()) do
          if _o2249[_o2255] == nil then
            _o2249[_o2255] = _o2255.CanCollide
          end
          _o2255.CanCollide = false
        end
      elseif next(_o2249) then
        for _o2256, _o2257 in pairs(_o2249) do
          _o2256.CanCollide = _o2257
        end
        _o2249 = {}
      end
    end)
    Maid.AutoCollectWildEggs = task.spawn(function()
      local _o2258, _o2259, _o2260, _o2261, _o2262, _o2263, _o2264, _o2265, _o2266, _o2267, _o2268, _o2269, _o2270, _o2271 = {}, nil, nil, nil, nil, 1, false, nil, nil, false, 0, math.huge, 0, 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Collect_Wild_Eggs"].State do
        local _o2272 = false
        repeat
          local _o2273, _o2274, _o2275 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart(), Utility:GetHumanoid()
          if not _o2274 or not _o2275 or _o2275.Health <= 0 then
            _o2245 = nil
            _o2261 = nil
            _o2260 = nil
            task.wait(0.5)
            _o2272 = true
            break
          end
          if not RideAPetLibrary:IsRiding() then
            _o2245 = nil
            _o2261 = nil
            _o2260 = nil
            if _o2273["Mount_Fastest_Pet"].State then
              RideAPetLibrary:MountFastestPet()
            else
              RideAPetLibrary:MountPet(nil)
            end
            task.wait(1)
            _o2272 = true
            break
          end
          if _o2273["Mount_Fastest_Pet"].State and os.clock() >= _o2271 and #RideAPetLibrary:GetBasketEggs() == 0 then
            _o2271 = os.clock() + 15
            _o2245 = nil
            _o2261 = nil
            _o2260 = nil
            if not RideAPetLibrary:MountFastestPet() then
              Utility:Notify(false, "Couldn't mount the fastest pet!")
            end
            task.wait(1)
            _o2272 = true
            break
          end
          if _o2275.WalkSpeed ~= _o2247 then
            _o2246 = _o2275.WalkSpeed
          end
          local _o2276, _o2277, _o2278, _o2279, _o2280, _o2281 = #RideAPetLibrary:GetBasketEggs(), RideAPetLibrary:GetSoonestBreak(), RideAPetLibrary:GetPlotHomePosition(), _o2273["Time_Safety_Margin"]:GetValue(), _o2273["Collect_Mode"]:IsSelected("Blatant"), _o2273["Adjust_Riding_Speed"].State and math.max(_o2273["Max_Riding_Speed"]:GetValue(), _o2246) or _o2246
          if _o2276 > 0 and RideAPetLibrary:IsHome(_o2274.Position) then
            _o2245 = nil
            _o2248 = false
            _o2261 = nil
            _o2262 = nil
            _o2260 = nil
            local _o2282 = os.clock() + 3
            while #RideAPetLibrary:GetBasketEggs() > 0 and os.clock() < _o2282 do
              task.wait(0.10000000000000001)
            end
            _o2272 = true
            break
          end
          if _o2259 and (_o2258[_o2259.Id] or not RideAPetLibrary:IsSpawnedEggActive(_o2259.Id)) then
            _o2259 = nil
          end
          if not _o2259 and not RideAPetLibrary:IsBasketFull() then
            _o2259 = RideAPetLibrary:GetBestSpawnedEgg(_o2273["Collect_Egg_Rarities"]:GetOptions(), _o2273["Prefer_Highest_Rarity"].State, _o2273["Include_Volcano_Eggs"].State, _o2258, _o2274.Position, _o2278, _o2273["Max_Egg_Distance"]:GetValue())
          end
          local _o2283 = _o2276 > 0 and (RideAPetLibrary:IsBasketFull() or not _o2273["Deliver_When_Basket_Full"].State or not _o2259 or _o2277 and _o2277 - _o2279 < (((_o2259.Position - _o2274.Position) * _o2244).Magnitude + ((_o2278 - _o2259.Position) * _o2244).Magnitude) * 1.3 / _o2281)
          if not _o2283 and _o2259 and not (_o2259.RequiresVolcano and not RideAPetLibrary:IsInVolcano()) and ((_o2259.Position - _o2274.Position) * _o2244).Magnitude <= _o2273["Pickup_Range"]:GetValue() then
            _o2245 = nil
            RideAPetLibrary:PickupSpawnedEgg(_o2259)
            local _o2284 = os.clock() + 1.5
            while #RideAPetLibrary:GetBasketEggs() == _o2276 and os.clock() < _o2284 do
              task.wait()
            end
            if #RideAPetLibrary:GetBasketEggs() == _o2276 then
              _o2258[_o2259.Id] = true
            end
            _o2262 = _o2261
            _o2259 = nil
            _o2261 = nil
            _o2272 = true
            break
          end
          if _o2280 then
            local _o2285 = _o2283 and _o2278 or _o2259 and _o2259.Position
            _o2245 = nil
            _o2261 = nil
            _o2260 = nil
            if not _o2285 then
              _o2248 = false
              task.wait(0.5)
              _o2272 = true
              break
            end
            if _o2283 and RideAPetLibrary:IsInVolcano() then
              RideAPetLibrary:PassVolcanoDoor(false, 3)
              _o2272 = true
              break
            end
            if not _o2283 and _o2259.RequiresVolcano and not RideAPetLibrary:IsInVolcano() then
              if not RideAPetLibrary:PassVolcanoDoor(true, 3) then
                _o2258[_o2259.Id] = true
              end
              _o2272 = true
              break
            end
            if _o2276 == 0 and not _o2283 then
              _o2248 = false
              _o2274.CFrame = CFrame.new(_o2259.Position + Vector3.new(0, 4, 0))
              _o2274.AssemblyLinearVelocity = Vector3.zero
              task.wait(_o2273["Blatant_Teleport_Delay"]:GetValue())
              _o2272 = true
              break
            end
            local _o2286 = _o2246
            if _o2273["Adjust_Riding_Speed"].State and _o2277 then
              local _o2287 = _o2283 and (_o2278 - _o2274.Position).Magnitude or (_o2259.Position - _o2274.Position).Magnitude + (_o2278 - _o2259.Position).Magnitude
              _o2286 = math.clamp(_o2287 / math.max(_o2277 - _o2279, 0.5), _o2246, _o2281)
            end
            _o2248 = true
            local _o2288, _o2289 = task.wait(), Utility:GetHumanoidRootPart()
            if _o2289 then
              local _o2290 = _o2285 - _o2289.Position
              local _o2291 = math.min(_o2286 * _o2288, _o2290.Magnitude)
              local _o2292, _o2293 = _o2289.Position + (_o2290.Magnitude > 0 and _o2290.Unit * _o2291 or Vector3.zero), _o2290 * _o2244
              _o2289.CFrame = _o2293.Magnitude > 0.10000000000000001 and CFrame.lookAt(_o2292, _o2292 + _o2293) or CFrame.new(_o2292) * _o2289.CFrame.Rotation
              _o2289.AssemblyLinearVelocity = Vector3.zero
            end
            _o2272 = true
            break
          end
          _o2248 = false
          local _o2294
          if _o2283 then
            _o2294 = _o2278
            if RideAPetLibrary:IsInVolcano() and RideAPetLibrary:GetVolcanoDoor() then
              _o2294 = RideAPetLibrary:GetVolcanoDoor().Position
            end
          elseif _o2259 then
            _o2294 = _o2259.Position
            if _o2259.RequiresVolcano and not RideAPetLibrary:IsInVolcano() and RideAPetLibrary:GetVolcanoDoor() then
              _o2294 = RideAPetLibrary:GetVolcanoDoor().Position
            end
          end
          if not _o2294 then
            _o2245 = nil
            _o2261 = nil
            _o2260 = nil
            task.wait(0.5)
            _o2272 = true
            break
          end
          if not _o2260 or (_o2294 - _o2260).Magnitude > 1 then
            _o2261 = _o2283 and _o2262 and _o2262[1] and ((_o2262[1].Position - _o2278) * _o2244).Magnitude < 150 and RideAPetLibrary:ReversePath(_o2262) or nil
            _o2263 = _o2261 and RideAPetLibrary:GetClosestWaypointIndex(_o2261, _o2274.Position) or 1
            _o2262 = nil
            _o2260 = _o2294
            _o2267 = false
            _o2270 = 0
            _o2268 = os.clock() + 1
            _o2269 = math.huge
          end
          if (not _o2261 or _o2267) and not _o2264 then
            local _o2295, _o2296, _o2297 = _o2274.Position, _o2260, _o2273["Path_Agent_Radius"]:GetValue()
            _o2264 = true
            _o2267 = false
            task.spawn(function()
              _o2265 = RideAPetLibrary:ComputePath(_o2295, _o2296, _o2297) or false
              _o2266 = _o2296
              _o2264 = false
            end)
          end
          if _o2265 ~= nil then
            if _o2266 == _o2260 then
              if _o2265 then
                _o2261 = _o2265
                _o2263 = RideAPetLibrary:GetClosestWaypointIndex(_o2265, _o2274.Position)
              elseif not _o2261 and not _o2283 and _o2259 then
                _o2258[_o2259.Id] = true
                _o2259 = nil
              elseif not _o2261 then
                _o2261 = {{Position = _o2260}}
                _o2263 = 1
              end
            end
            _o2265 = nil
          end
          if not _o2261 then
            _o2245 = nil
            task.wait()
            _o2272 = true
            break
          end
          local _o2298 = ((_o2260 - _o2274.Position) * _o2244).Magnitude < 100 and 6 or math.max(6, _o2275.WalkSpeed * 0.14999999999999999)
          while _o2261[_o2263] and ((_o2261[_o2263].Position - _o2274.Position) * _o2244).Magnitude < _o2298 do
            if _o2261[_o2263].Action == Enum.PathWaypointAction.Jump and _o2275.FloorMaterial ~= Enum.Material.Air then
              _o2275:ChangeState(Enum.HumanoidStateType.Jumping)
            end
            _o2263 = _o2263 + 1
          end
          if not _o2261[_o2263] and ((_o2260 - _o2274.Position) * _o2244).Magnitude > _o2298 * 2 then
            _o2267 = true
          end
          local _o2299 = ((_o2261[_o2263] and _o2261[_o2263].Position or _o2260) - _o2274.Position) * _o2244
          _o2245 = _o2299.Magnitude > 0.10000000000000001 and _o2299.Unit or nil
          if os.clock() >= _o2268 then
            local _o2300 = _o2261[_o2263 - 1]
            local _o2301, _o2302 = _o2300 and ((_o2300.Position - _o2274.Position) * _o2244).Magnitude or 0, RideAPetLibrary:GetPathLength(_o2261, _o2263, _o2274.Position)
            _o2270 = _o2269 - _o2302 > 3 and 0 or _o2270 + 1
            _o2268 = os.clock() + 1
            _o2269 = _o2302
            if _o2270 >= 2 and _o2275.FloorMaterial ~= Enum.Material.Air then
              _o2275:ChangeState(Enum.HumanoidStateType.Jumping)
            end
            if _o2270 >= 3 and not _o2283 and _o2259 then
              _o2258[_o2259.Id] = true
              _o2259 = nil
              _o2270 = 0
            end
            if _o2270 > 0 or _o2301 > math.max(12, _o2275.WalkSpeed * 0.29999999999999999) then
              _o2267 = true
            end
          end
          if not _o2273["Enable_Riding_Speed"].State then
            local _o2303 = _o2246
            if _o2273["Adjust_Riding_Speed"].State and _o2276 > 0 and _o2277 then
              local _o2304 = _o2283 and RideAPetLibrary:GetPathLength(_o2261, _o2263, _o2274.Position) or ((_o2278 - _o2274.Position) * _o2244).Magnitude * 1.3
              _o2303 = math.clamp(_o2304 / math.max(_o2277 - _o2279, 0.5), _o2246, _o2281)
            end
            if _o2303 ~= _o2247 then
              _o2247 = _o2303
              RideAPetLibrary:SetRidingSpeed(_o2303)
            end
          end
          task.wait()
          _o2272 = true
        until true
        if not _o2272 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o2242]:CheckBox({Name = "Include Volcano Eggs", Default = false, PremiumFeature = true, Callback = function(_o2305)
  end}, "WriteHere")
  Sections[_o2242]:Divider()
  Sections[_o2242]:CheckBox({Name = "Prefer Highest Rarity", Default = true, PremiumFeature = true, Callback = function(_o2306)
  end}, "WriteHere")
  Sections[_o2242]:CheckBox({Name = "Deliver When Basket Full", Default = true, PremiumFeature = true, Callback = function(_o2307)
  end}, "WriteHere")
  Sections[_o2242]:CheckBox({Name = "Mount Fastest Pet", Default = true, PremiumFeature = true, Callback = function(_o2308)
  end}, "WriteHere")
  Sections[_o2242]:CheckBox({Name = "Adjust Riding Speed", Default = true, PremiumFeature = true, Callback = function(_o2309)
  end}, "WriteHere")
  Sections[_o2242]:Divider()
  Sections[_o2242]:Slider({Name = "Blatant Teleport Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.29999999999999999, PremiumFeature = true, Callback = function(_o2310)
  end}, "WriteHere")
  Sections[_o2242]:Slider({Name = "Max Riding Speed", DisplayMethod = "Round", Minimum = 16, Maximum = 500, Default = 150, PremiumFeature = true, Callback = function(_o2311)
  end}, "WriteHere")
  Sections[_o2242]:Slider({Name = "Time Safety Margin", DisplayMethod = "Tenths", Minimum = 0, Maximum = 10, Default = 3, PremiumFeature = true, Callback = function(_o2312)
  end}, "WriteHere")
  Sections[_o2242]:Slider({Name = "Max Egg Distance", DisplayMethod = "Round", Minimum = 100, Maximum = 8000, Default = 4500, PremiumFeature = true, Callback = function(_o2313)
  end}, "WriteHere")
  Sections[_o2242]:Slider({Name = "Pickup Range", DisplayMethod = "Round", Minimum = 5, Maximum = 85, Default = 60, PremiumFeature = true, Callback = function(_o2314)
  end}, "WriteHere")
  Sections[_o2242]:Slider({Name = "Path Agent Radius", DisplayMethod = "Tenths", Minimum = 2, Maximum = 8, Default = 4, PremiumFeature = true, Callback = function(_o2315)
  end}, "WriteHere")
  Sections[_o2242]:Dropdown({Name = "Collect Mode", Search = false, Multi = false, Required = true, Options = {"Blatant", "Legit"}, Default = 1, PremiumFeature = true, Callback = function(_o2316)
  end}, "WriteHere")
  Sections[_o2242]:Dropdown({Name = "Collect Egg Rarities", Search = false, Multi = true, Required = false, Options = RideAPetLibrary.RarityOrder, Default = {}, PremiumFeature = true, Callback = function(_o2317)
  end}, "WriteHere")
end
_o2073["Games/Ride A Pet/Library/RideAPetLibrary.lua"] = function(...)
  local _o2318 = {}
  _o2318.RarityOrder = {"Common", "Rare", "Epic", "Legendary", "Mythic", "Divine", "Ethereal", "Secret"}
  _o2318.RarityColors = {Common = Color3.fromRGB(180, 180, 180), Rare = Color3.fromRGB(85, 170, 255), Epic = Color3.fromRGB(170, 85, 255), Legendary = Color3.fromRGB(255, 170, 0), Mythic = Color3.fromRGB(255, 85, 85), Divine = Color3.fromRGB(255, 255, 120), Ethereal = Color3.fromRGB(120, 255, 230), Secret = Color3.fromRGB(255, 85, 200)}
  _o2318.TeleportNames = {"My Plot", "Spawn", "Egg Tracker (Eggo)", "Food Shop (Tim)", "Gear Shop (Rick)", "Sell Pets (Richie)", "Event Boost", "Volcano"}
  _o2318.TutorialSnailKey = "TUTORIAL_Snail"
  _o2318.TutorialRadarName = "Advanced Radar"
  local _o2319 = {}
  for _o2320, _o2321 in ipairs(_o2318.RarityOrder) do
    _o2319[_o2321] = _o2320
  end
  local _o2322, _o2323, _o2324, _o2325 = {["Spawn"] = {"Spawn", "SpawnLocation"}, ["Egg Tracker (Eggo)"] = {"Stalls", "EggTracker"}, ["Food Shop (Tim)"] = {"Stalls", "Food"}, ["Gear Shop (Rick)"] = {"Stalls", "Gears"}, ["Sell Pets (Richie)"] = {"Stalls", "Sell"}, ["Event Boost"] = {"Functionals", "EventBoost"}, ["Volcano"] = {"Volcano"}}, {}, nil, 10
  local function _o2326(_o2327, _o2328)
    local _o2329 = _o2327 .. "/" .. _o2328
    if _o2323[_o2329] ~= nil then
      return _o2323[_o2329] or nil
    end
    local _o2330 = Services.ReplicatedStorage:FindFirstChild(_o2327)
    local _o2331 = _o2330 and _o2330:FindFirstChild(_o2328)
    if not _o2331 then
      return nil
    end
    local _o2332, _o2333 = pcall(require, _o2331)
    _o2323[_o2329] = _o2332 and _o2333 or false
    return _o2332 and _o2333 or nil
  end
  local function _o2334()
    local _o2335 = Utility:GetPlayer()
    return {_o2335.Character, _o2335:FindFirstChildOfClass("Backpack")}
  end
  local function _o2336(_o2337)
    local _o2338 = {}
    for _o2339, _o2340 in ipairs(_o2334()) do
      for _o2341, _o2342 in ipairs(_o2340:GetChildren()) do
        if _o2342:IsA("Tool") and _o2342:HasTag(_o2337) then
          table.insert(_o2338, _o2342)
        end
      end
    end
    return _o2338
  end
  local function _o2343(_o2344)
    local _o2345 = _o2344 and _o2344.Parent and _o2344:FindFirstChild("Data")
    local _o2346 = _o2345 and _o2345:FindFirstChild("Owner")
    return _o2346 ~= nil and _o2346.Value == Utility:GetPlayer()
  end
  local function _o2347(_o2348, _o2349)
    local _o2350 = _o2318:GetPetName(_o2348)
    local _o2351 = _o2318:GetPetData(_o2350)
    return {Key = _o2348:GetAttribute("PetKey"), Name = _o2350, Rarity = _o2351 and _o2351.Rarity or "Common", Income = _o2318:GetPetIncome(_o2348), Age = tonumber(_o2348:GetAttribute("Age")) or 1, Placed = _o2349, Tool = not _o2349 and _o2348 or nil, Model = _o2349 and _o2348 or nil}
  end
  local function _o2352(_o2353)
    local _o2354 = Utility:GetPlayer():FindFirstChild("SavedData")
    local _o2355 = _o2354 and _o2354:FindFirstChild(_o2353)
    return _o2355 and _o2355.Value
  end
  function _o2318.GetRarityLevel(_o2356, _o2357)
    return _o2319[_o2357] or 0
  end
  function _o2318.GetRarityColor(_o2358, _o2359)
    return _o2358.RarityColors[_o2359] or Color3.fromRGB(255, 255, 255)
  end
  function _o2318.GetSavedValue(_o2360, _o2361)
    return _o2352(_o2361)
  end
  function _o2318.GetRemote(_o2362, _o2363)
    local _o2364 = Services.ReplicatedStorage:FindFirstChild("Remotes")
    local _o2365 = _o2364 and _o2364:FindFirstChild("Game")
    for _o2366 in string.gmatch(_o2363, "[^/]+") do
      _o2365 = _o2365 and _o2365:FindFirstChild(_o2366)
    end
    return _o2365
  end
  function _o2318.FireRemote(_o2367, _o2368, ...)
    local _o2369 = _o2367:GetRemote(_o2368)
    if not _o2369 then
      return false
    end
    _o2369:FireServer(...)
    return true
  end
  function _o2318.EquipTool(_o2370, _o2371)
    local _o2372 = Utility:GetCharacter()
    local _o2373 = _o2372 and _o2372:FindFirstChildOfClass("Humanoid")
    if not _o2373 or not _o2371 or not _o2371.Parent then
      return false
    end
    if _o2371.Parent == _o2372 then
      return true
    end
    _o2373:EquipTool(_o2371)
    local _o2374 = os.clock() + 2
    while _o2371.Parent ~= _o2372 and os.clock() < _o2374 do
      task.wait()
    end
    return _o2371.Parent == _o2372
  end
  function _o2318.TeleportNear(_o2375, _o2376)
    local _o2377 = Utility:GetHumanoidRootPart()
    if not _o2377 or not _o2376 then
      return false
    end
    _o2377.CFrame = CFrame.new(_o2376 + Vector3.new(0, 3, 0))
    return true
  end
  function _o2318.GetPetData(_o2378, _o2379)
    local _o2380 = _o2326("GameData", "Pets")
    return _o2380 and _o2380[_o2379]
  end
  function _o2318.GetEggData(_o2381, _o2382)
    local _o2383 = _o2326("GameData", "Eggs")
    return _o2383 and _o2383[_o2382]
  end
  function _o2318.GetFoodData(_o2384, _o2385)
    local _o2386 = _o2326("GameData", "Foods")
    return _o2386 and _o2386[_o2385]
  end
  function _o2318.GetFoodNames(_o2387)
    local _o2388, _o2389 = _o2326("GameData", "Foods") or {}, {}
    for _o2390 in pairs(_o2388) do
      table.insert(_o2389, _o2390)
    end
    table.sort(_o2389, function(_o2391, _o2392)
      return (_o2388[_o2391].Cost or 0) < (_o2388[_o2392].Cost or 0)
    end)
    return _o2389
  end
  function _o2318.GetShopItemNames(_o2393, _o2394)
    local _o2395 = _o2326("GameData", "Shop")
    local _o2396, _o2397 = _o2395 and _o2395.Categories and _o2395.Categories[_o2394] or {}, {}
    for _o2398 in pairs(_o2396) do
      table.insert(_o2397, _o2398)
    end
    table.sort(_o2397, function(_o2399, _o2400)
      return (_o2396[_o2399].Price or 0) < (_o2396[_o2400].Price or 0)
    end)
    return _o2397
  end
  function _o2318.GetPlot(_o2401)
    if _o2343(_o2324) then
      return _o2324
    end
    _o2324 = nil
    local _o2402 = Services.Workspace:FindFirstChild("Plots")
    if not _o2402 then
      return nil
    end
    for _o2403, _o2404 in ipairs(_o2402:GetChildren()) do
      if _o2343(_o2404) then
        _o2324 = _o2404
        return _o2404
      end
    end
    return nil
  end
  function _o2318.GetPlotHomePosition(_o2405)
    local _o2406 = _o2405:GetPlot()
    local _o2407 = _o2406 and _o2406:FindFirstChild("Baseplate")
    return _o2407 and _o2407.Position + Vector3.new(0, _o2407.Size.Y / 2 + 4, 0)
  end
  function _o2318.GetCash(_o2408)
    return tonumber(_o2352("Cash")) or 0
  end
  function _o2318.GetPetName(_o2409, _o2410)
    return _o2410:GetAttribute("PetName") or string.match(_o2410.Name, "^(.-) %[") or _o2410.Name
  end
  function _o2318.GetPetIncome(_o2411, _o2412)
    local _o2413 = _o2411:GetPetData(_o2411:GetPetName(_o2412))
    local _o2414 = _o2413 and tonumber(_o2413.Income) or 0
    if _o2414 <= 0 then
      return 0
    end
    local _o2415, _o2416 = _o2326("GameServices", "PetAging"), _o2326("GameData", "Mutations")
    local _o2417 = _o2415 and _o2415.WeightStandardKG or 1
    local _o2418, _o2419 = tonumber(_o2412:GetAttribute("Weight")) or _o2417, 1
    if _o2416 and _o2416.CombinedFactor then
      local _o2420, _o2421 = pcall(_o2416.CombinedFactor, _o2412:GetAttribute("Mutation"), _o2412:GetAttribute("SpawnMutation"))
      _o2419 = _o2420 and tonumber(_o2421) or 1
    end
    return math.floor(math.floor(_o2414 * (_o2418 / _o2417)) * _o2419)
  end
  function _o2318.GetPetTools(_o2422)
    local _o2423 = {}
    for _o2424, _o2425 in ipairs(_o2336("Pet")) do
      if _o2425:GetAttribute("PetKey") then
        table.insert(_o2423, _o2425)
      end
    end
    return _o2423
  end
  function _o2318.GetPlacedPetModels(_o2426)
    local _o2427, _o2428 = Utility:GetPlayer().UserId, {}
    for _o2429, _o2430 in ipairs(Services.CollectionService:GetTagged("Pet")) do
      if _o2430:IsA("Model") and _o2430:IsDescendantOf(Services.Workspace) and _o2430:GetAttribute("OwnerUserId") == _o2427 and _o2430:GetAttribute("PetKey") then
        table.insert(_o2428, _o2430)
      end
    end
    return _o2428
  end
  function _o2318.GetPlayerPets(_o2431)
    local _o2432, _o2433 = {}, {}
    for _o2434, _o2435 in ipairs(_o2431:GetPlacedPetModels()) do
      local _o2436 = _o2347(_o2435, true)
      if not _o2433[_o2436.Key] then
        _o2433[_o2436.Key] = true
        table.insert(_o2432, _o2436)
      end
    end
    for _o2437, _o2438 in ipairs(_o2431:GetPetTools()) do
      local _o2439 = _o2347(_o2438, false)
      if not _o2433[_o2439.Key] then
        _o2433[_o2439.Key] = true
        table.insert(_o2432, _o2439)
      end
    end
    return _o2432
  end
  function _o2318.FindPetTool(_o2440, _o2441)
    for _o2442, _o2443 in ipairs(_o2440:GetPetTools()) do
      if _o2443:GetAttribute("PetKey") == _o2441 then
        return _o2443
      end
    end
    return nil
  end
  function _o2318.GetPetPosition(_o2444, _o2445)
    if _o2445 and _o2445.Model and _o2445.Model.Parent then
      return _o2445.Model:GetPivot().Position
    end
    return nil
  end
  function _o2318.GetClosestPet(_o2446)
    local _o2447 = Utility:GetHumanoidRootPart()
    if not _o2447 then
      return nil
    end
    local _o2448, _o2449
    for _o2450, _o2451 in ipairs(_o2446:GetPlayerPets()) do
      local _o2452 = _o2446:GetPetPosition(_o2451)
      if _o2452 then
        local _o2453 = (_o2447.Position - _o2452).Magnitude
        if not _o2449 or _o2453 < _o2449 then
          _o2448 = _o2451
          _o2449 = _o2453
        end
      end
    end
    return _o2448
  end
  function _o2318.SortPetsByIncome(_o2454, _o2455)
    table.sort(_o2455, function(_o2456, _o2457)
      if _o2456.Income ~= _o2457.Income then
        return _o2456.Income > _o2457.Income
      end
      return _o2454:GetRarityLevel(_o2456.Rarity) > _o2454:GetRarityLevel(_o2457.Rarity)
    end)
    return _o2455
  end
  function _o2318.GetMountedPetModel(_o2458)
    local _o2459 = Utility:GetHumanoidRootPart()
    local _o2460 = _o2459 and _o2459:FindFirstChild("PetMountJoint")
    local _o2461 = _o2460 and _o2460.Part1
    return _o2461 and _o2461.Parent
  end
  function _o2318.IsRiding(_o2462)
    return _o2462:GetMountedPetModel() ~= nil
  end
  function _o2318.GetEquippedPet(_o2463)
    local _o2464 = _o2463:GetMountedPetModel()
    if _o2464 and _o2464:GetAttribute("PetKey") then
      return _o2347(_o2464, true)
    end
    local _o2465 = Utility:GetCharacter()
    local _o2466 = _o2465 and _o2465:FindFirstChildOfClass("Tool")
    if _o2466 and _o2466:HasTag("Pet") and _o2466:GetAttribute("PetKey") then
      return _o2347(_o2466, false)
    end
    return nil
  end
  function _o2318.SetRidingSpeed(_o2467, _o2468)
    local _o2469 = Utility:GetHumanoid()
    if not _o2469 or not _o2467:IsRiding() then
      return false
    end
    if _o2469.WalkSpeed ~= _o2468 then
      _o2469.WalkSpeed = _o2468
    end
    return true
  end
  function _o2318.MountEquippedPet(_o2470)
    return _o2470:FireRemote("Mounting")
  end
  function _o2318.Dismount(_o2471)
    return _o2471:FireRemote("PetDismount")
  end
  function _o2318.MountPet(_o2472, _o2473)
    if _o2472:IsRiding() or Utility:GetPlayer():GetAttribute("IsPassenger") == true then
      return false
    end
    local _o2474 = _o2472:FindPetTool(_o2473) or _o2472:GetPetTools()[1]
    if not _o2474 or not _o2472:EquipTool(_o2474) then
      return false
    end
    return _o2472:MountEquippedPet()
  end
  function _o2318.QuickSwitchPet(_o2475)
    local _o2476 = _o2475:GetPetTools()
    if #_o2476 == 0 then
      return nil
    end
    table.sort(_o2476, function(_o2477, _o2478)
      return _o2477:GetAttribute("PetKey") < _o2478:GetAttribute("PetKey")
    end)
    local _o2479, _o2480, _o2481 = _o2475:IsRiding(), _o2475:GetEquippedPet(), _o2476[1]
    for _o2482, _o2483 in ipairs(_o2476) do
      if _o2480 and _o2483:GetAttribute("PetKey") == _o2480.Key then
        _o2481 = _o2476[_o2482 % #_o2476 + 1]
        break
      end
    end
    if _o2479 then
      _o2475:Dismount()
      local _o2484 = os.clock() + 2
      while _o2475:IsRiding() and os.clock() < _o2484 do
        task.wait()
      end
    end
    if not _o2475:EquipTool(_o2481) then
      return nil
    end
    if _o2479 then
      _o2475:MountEquippedPet()
    end
    return _o2475:GetPetName(_o2481)
  end
  function _o2318.GetPlacementPosition(_o2485, _o2486)
    local _o2487 = Utility:GetHumanoidRootPart()
    if not _o2487 then
      return nil
    end
    local _o2488 = math.floor((_o2486 - 1) / 3)
    local _o2489, _o2490 = (_o2487.CFrame * CFrame.new(((_o2486 - 1) % 3 - 1) * 4, 0, -(_o2488 * 4 + 8))).Position, _o2485:GetPlot()
    local _o2491 = _o2490 and _o2490:FindFirstChild("Baseplate")
    if not _o2491 then
      return _o2489
    end
    local _o2492, _o2493, _o2494 = _o2491.CFrame:PointToObjectSpace(_o2489), _o2491.Size.X / 2 - 2, _o2491.Size.Z / 2 - 2
    return _o2491.CFrame:PointToWorldSpace(Vector3.new(math.clamp(_o2492.X, -_o2493, _o2493), _o2492.Y, math.clamp(_o2492.Z, -_o2494, _o2494)))
  end
  function _o2318.PickupPet(_o2495, _o2496)
    if not _o2496 or not _o2496.Key then
      return false
    end
    return _o2495:FireRemote("PickupPet", _o2496.Key)
  end
  function _o2318.PlacePet(_o2497, _o2498, _o2499)
    if not _o2498 or not _o2498.Key or _o2498.Placed then
      return false
    end
    local _o2500 = _o2498.Tool and _o2498.Tool.Parent and _o2498.Tool or _o2497:FindPetTool(_o2498.Key)
    if not _o2497:EquipTool(_o2500) then
      return false
    end
    _o2499 = _o2499 or _o2497:GetPlacementPosition(1)
    if not _o2499 then
      return false
    end
    return _o2497:FireRemote("PlacePet", _o2498.Key, _o2499)
  end
  function _o2318.GetMaxPlacedPets(_o2501)
    return tonumber(Utility:GetPlayer():GetAttribute("MaxPets")) or 5
  end
  function _o2318.PlaceBestPets(_o2502, _o2503)
    local _o2504, _o2505 = _o2502:SortPetsByIncome(_o2502:GetPlayerPets()), {}
    for _o2506 = 1, math.min(_o2502:GetMaxPlacedPets(), #_o2504) do
      _o2505[_o2504[_o2506].Key] = true
    end
    local _o2507, _o2508 = {}, 0
    for _o2509, _o2510 in ipairs(_o2504) do
      if _o2510.Placed and not _o2505[_o2510.Key] then
        table.insert(_o2507, _o2502:GetPetPosition(_o2510))
        _o2502:PickupPet(_o2510)
        _o2508 = _o2508 + 1
        task.wait(_o2503)
      end
    end
    local _o2511 = 0
    for _o2512, _o2513 in ipairs(_o2504) do
      if not _o2513.Placed and _o2505[_o2513.Key] then
        _o2511 = _o2511 + 1
        if _o2502:PlacePet(_o2513, table.remove(_o2507, 1) or _o2502:GetPlacementPosition(_o2511)) then
          _o2508 = _o2508 + 1
          task.wait(_o2503)
        end
      end
    end
    return _o2508
  end
  function _o2318.CollectPetIncome(_o2514, _o2515)
    if not _o2515 or not _o2515.Key then
      return false
    end
    return _o2514:FireRemote("PetCollect", _o2515.Key)
  end
  function _o2318.CollectAllIncome(_o2516, _o2517, _o2518)
    local _o2519 = Utility:GetHumanoidRootPart()
    local _o2520, _o2521, _o2522 = _o2517 and _o2519 and not _o2516:IsRiding(), _o2519 and _o2519.CFrame, 0
    for _o2523, _o2524 in ipairs(_o2516:GetPlayerPets()) do
      if _o2524.Placed then
        local _o2525 = _o2516:GetPetPosition(_o2524)
        if _o2520 and _o2525 then
          _o2516:TeleportNear(_o2525)
          task.wait(_o2518)
        end
        if _o2516:CollectPetIncome(_o2524) then
          _o2522 = _o2522 + 1
        end
      end
    end
    if _o2520 and _o2519.Parent then
      _o2519.CFrame = _o2521
    end
    return _o2522
  end
  function _o2318.IsOfflineEarningsPending(_o2526)
    local _o2527 = Utility:GetPlayer():FindFirstChildOfClass("PlayerGui")
    local _o2528 = _o2527 and _o2527:FindFirstChild("Main")
    local _o2529 = _o2528 and _o2528:FindFirstChild("OfflineEarnings")
    return _o2529 ~= nil and _o2529.Visible
  end
  function _o2318.ClaimOfflineEarnings(_o2530)
    return _o2530:FireRemote("OfflineEarnings")
  end
  function _o2318.FindFoodTool(_o2531, _o2532)
    local _o2533 = _o2336("Food")
    for _o2534, _o2535 in ipairs(_o2533) do
      if _o2535.Name == _o2532 then
        return _o2535
      end
    end
    if _o2532 and _o2532 ~= "Any" then
      return nil
    end
    table.sort(_o2533, function(_o2536, _o2537)
      local _o2538, _o2539 = _o2531:GetFoodData(_o2536.Name), _o2531:GetFoodData(_o2537.Name)
      return (_o2538 and _o2538.XP or 0) < (_o2539 and _o2539.XP or 0)
    end)
    return _o2533[1]
  end
  function _o2318.FeedPet(_o2540, _o2541, _o2542)
    if not _o2541 or not _o2541.Key then
      return false
    end
    local _o2543 = _o2540:FindFoodTool(_o2542)
    if not _o2543 or not _o2540:EquipTool(_o2543) then
      return false
    end
    local _o2544 = _o2540:GetMountedPetModel()
    local _o2545 = _o2544 ~= nil and _o2544:GetAttribute("PetKey") == _o2541.Key
    return _o2540:FireRemote("FeedPet", _o2541.Key, _o2543.Name, _o2545 or nil)
  end
  function _o2318.GetMaxPetAge(_o2546)
    local _o2547 = _o2326("GameServices", "PetAging")
    return _o2547 and tonumber(_o2547.MaxAge) or 100
  end
  function _o2318.GetFeedablePets(_o2548, _o2549, _o2550)
    local _o2551
    if _o2549 == "Closest" then
      _o2551 = {_o2548:GetClosestPet()}
    elseif _o2549 == "Riding Only" then
      _o2551 = {_o2548:GetEquippedPet()}
    else
      _o2551 = _o2548:GetPlayerPets()
    end
    local _o2552 = {}
    for _o2553, _o2554 in ipairs(_o2551) do
      if _o2554.Placed and _o2554.Age < _o2550 then
        table.insert(_o2552, _o2554)
      end
    end
    return _o2552
  end
  function _o2318.GetEggs(_o2555)
    local _o2556 = _o2555:GetPlot()
    local _o2557, _o2558 = _o2556 and _o2556:FindFirstChild("Eggs"), {}
    if not _o2557 then
      return _o2558
    end
    for _o2559, _o2560 in ipairs(_o2557:GetChildren()) do
      if _o2560:GetAttribute("EggKey") then
        table.insert(_o2558, _o2560)
      end
    end
    return _o2558
  end
  function _o2318.GetEggTimeLeft(_o2561, _o2562)
    local _o2563, _o2564 = _o2561:GetEggData(_o2562.Name), _o2562:FindFirstChild("EggData")
    local _o2565, _o2566, _o2567, _o2568 = _o2564 and _o2564:FindFirstChild("PlaceTime"), _o2564 and _o2564:FindFirstChild("Weight"), _o2326("GameData", "General"), _o2326("GameServices", "DayNight")
    if not _o2563 or not _o2565 or _o2565.Value <= 0 or not _o2567 or not _o2568 then
      return nil
    end
    local _o2569, _o2570 = _o2567.GrowthTimeFor(_o2563.GrowthTime, _o2566 and tonumber(_o2566.Value) or 1), _o2562:GetAttribute("FlatGrow") == true and Services.Workspace:GetServerTimeNow() - _o2565.Value or _o2568.GrowthElapsed(_o2565.Value)
    return _o2569 - _o2570
  end
  function _o2318.IsHatchLocked(_o2571, _o2572)
    local _o2573 = Utility:GetPlayer()
    if _o2573:GetAttribute("TutorialHatchLocked") ~= true then
      return false
    end
    local _o2574 = _o2573:GetAttribute("TutorialLockedEggKey")
    return _o2574 == nil or _o2574 == _o2572:GetAttribute("EggKey")
  end
  function _o2318.IsEggReady(_o2575, _o2576)
    if _o2576:HasTag("Hatching") or _o2575:IsHatchLocked(_o2576) then
      return false
    end
    local _o2577, _o2578 = pcall(_o2575.GetEggTimeLeft, _o2575, _o2576)
    return _o2577 and _o2578 ~= nil and _o2578 <= 0
  end
  function _o2318.HatchEgg(_o2579, _o2580)
    local _o2581 = _o2580 and _o2580:GetAttribute("EggKey")
    if not _o2581 or not _o2579:IsEggReady(_o2580) then
      return false
    end
    _o2580:AddTag("Hatching")
    task.delay(5, function()
      if _o2580.Parent then
        _o2580:RemoveTag("Hatching")
      end
    end)
    return _o2579:FireRemote("Hatch", {EggKey = _o2581})
  end
  function _o2318.GetEggTools(_o2582)
    return _o2336("Egg")
  end
  function _o2318.GetFreeNests(_o2583)
    local _o2584 = _o2583:GetPlot()
    local _o2585, _o2586 = _o2584 and _o2584:FindFirstChild("Nests"), {}
    if not _o2585 then
      return _o2586
    end
    for _o2587, _o2588 in ipairs(_o2585:GetChildren()) do
      if _o2588:GetAttribute("Unlocked") == true and not _o2588:GetAttribute("Occupied") then
        table.insert(_o2586, _o2588)
      end
    end
    return _o2586
  end
  function _o2318.GetFreeEggSlots(_o2589)
    if Utility:GetPlayer():GetAttribute("NoNest") == true then
      return math.max(_o2325 - #_o2589:GetEggs(), 0)
    end
    return #_o2589:GetFreeNests()
  end
  function _o2318.GetRandomPlantPosition(_o2590)
    local _o2591 = _o2590:GetPlot()
    local _o2592 = _o2591 and _o2591:FindFirstChild("Baseplate")
    if not _o2592 then
      return nil
    end
    local _o2593, _o2594 = _o2592.Size.X / 2 - 4, _o2592.Size.Z / 2 - 4
    return (_o2592.CFrame * CFrame.new(math.random() * _o2593 * 2 - _o2593, _o2592.Size.Y / 2, math.random() * _o2594 * 2 - _o2594)).Position
  end
  function _o2318.PlantEgg(_o2595, _o2596)
    local _o2597 = _o2595:GetFreeEggSlots()
    if _o2597 <= 0 or not _o2595:EquipTool(_o2596) then
      return false
    end
    local _o2598
    if Utility:GetPlayer():GetAttribute("NoNest") == true then
      local _o2599 = _o2595:GetRandomPlantPosition()
      _o2598 = _o2599 ~= nil and _o2595:FireRemote("EggPlaced", {PlantPosition = _o2599})
    else
      local _o2600 = _o2595:GetFreeNests()[1]
      _o2598 = _o2600 ~= nil and _o2595:FireRemote("EggPlaced", {NestId = _o2600.Name})
    end
    if not _o2598 then
      return false
    end
    local _o2601 = os.clock() + 3
    while _o2595:GetFreeEggSlots() >= _o2597 and os.clock() < _o2601 do
      task.wait(0.10000000000000001)
    end
    return _o2595:GetFreeEggSlots() < _o2597
  end
  function _o2318.GetSpawnedEggs(_o2602)
    local _o2603 = Services.ReplicatedStorage:FindFirstChild("ServerData")
    local _o2604, _o2605, _o2606, _o2607 = (_o2603 or Services.ReplicatedStorage):FindFirstChild("ActiveEggs"), Utility:GetPlayer(), Services.Workspace:GetServerTimeNow(), {}
    if not _o2604 then
      return _o2607
    end
    local _o2608, _o2609 = pcall(function()
      return Services.HttpService:JSONDecode(_o2605:GetAttribute("CollectedEggCycles"))
    end)
    if not _o2608 or type(_o2609) ~= "table" then
      _o2609 = {}
    end
    for _o2610, _o2611 in ipairs(_o2604:GetChildren()) do
      local _o2612 = false
      repeat
        local _o2613, _o2614, _o2615 = _o2611:GetAttribute("Egg"), _o2611:GetAttribute("Position"), _o2611:GetAttribute("PrivateTo")
        if not _o2613 or typeof(_o2614) ~= "Vector3" or _o2615 and _o2615 ~= _o2605.UserId then
          _o2612 = true
          break
        end
        if (tonumber(_o2611:GetAttribute("DropEndsAt")) or 0) > _o2606 then
          _o2612 = true
          break
        end
        local _o2616
        if _o2611:GetAttribute("AdminSpawn") == true then
          local _o2617, _o2618 = _o2611:GetAttribute("AdminEggId"), _o2605:GetAttribute("CollectedAdminEggs")
          _o2616 = type(_o2617) == "string" and type(_o2618) == "string" and string.find(_o2618, "," .. _o2617 .. ",", 1, true) ~= nil
        else
          local _o2619, _o2620, _o2621 = tonumber(_o2611:GetAttribute("Cycle")), tonumber(_o2609[_o2613]), _o2605:GetAttribute("CollectedEggs")
          if _o2619 and _o2620 then
            _o2616 = _o2619 <= _o2620
          else
            _o2616 = typeof(_o2621) == "string" and string.find(_o2621, _o2613 .. ",", 1, true) ~= nil
          end
        end
        if _o2616 then
          _o2612 = true
          break
        end
        local _o2622 = _o2602:GetEggData(_o2613)
        table.insert(_o2607, {Id = _o2611.Name, Name = _o2613, Rarity = _o2622 and _o2622.Rarity or "Common", Position = _o2614, RequiresVolcano = _o2622 ~= nil and _o2622.RequiresVolcano == true, Private = _o2615 ~= nil})
        _o2612 = true
      until true
      if not _o2612 then
        break
      end
    end
    return _o2607
  end
  function _o2318.PickupSpawnedEgg(_o2623, _o2624)
    if not _o2624 or not _o2624.Id then
      return false
    end
    return _o2623:FireRemote("EggPickup", _o2624.Id)
  end
  function _o2318.IsInVolcano(_o2625)
    return Utility:GetPlayer():GetAttribute("InVolcano") == true
  end
  function _o2318.GetVolcanoDoor(_o2626)
    local _o2627 = Services.Workspace:FindFirstChild("Volcano")
    if not _o2627 then
      return nil
    end
    local _o2628
    for _o2629, _o2630 in ipairs(_o2627:GetDescendants()) do
      if _o2630:IsA("BasePart") and string.find(string.lower(_o2630.Name), "door", 1, true) then
        if _o2630.Parent == _o2627 or _o2630:FindFirstChildOfClass("TouchTransmitter") then
          return _o2630
        end
        _o2628 = _o2628 or _o2630
      end
    end
    return _o2628
  end
  function _o2318.PassVolcanoDoor(_o2631, _o2632, _o2633)
    if _o2631:IsInVolcano() == _o2632 then
      return true
    end
    local _o2634, _o2635 = Utility:GetHumanoidRootPart(), _o2631:GetVolcanoDoor()
    if not _o2634 or not _o2635 then
      return false
    end
    _o2634.CFrame = _o2635.CFrame
    if typeof(firetouchinterest) == "function" then
      firetouchinterest(_o2634, _o2635, 0)
      task.wait()
      firetouchinterest(_o2634, _o2635, 1)
    end
    local _o2636 = os.clock() + _o2633
    while _o2631:IsInVolcano() ~= _o2632 and os.clock() < _o2636 do
      task.wait()
    end
    return _o2631:IsInVolcano() == _o2632
  end
  function _o2318.GetBasketEggs(_o2637)
    local _o2638 = Utility:GetPlayer():FindFirstChild("Basket")
    return _o2638 and _o2638:GetChildren() or {}
  end
  function _o2318.IsBasketFull(_o2639)
    local _o2640 = Utility:GetPlayer():FindFirstChild("SavedData")
    local _o2641, _o2642 = _o2640 and _o2640:FindFirstChild("EquippedEggBasket"), _o2326("GameData", "EggBaskets")
    local _o2643 = _o2641 and _o2642 and _o2642[_o2641.Value]
    return #_o2639:GetBasketEggs() >= (_o2643 and _o2643.Capacity or 1)
  end
  function _o2318.ClaimBasketArrival(_o2644)
    local _o2645 = Utility:GetHumanoidRootPart()
    if not _o2645 then
      return false
    end
    local _o2646, _o2647 = Services.Workspace:GetServerTimeNow(), {}
    for _o2648, _o2649 in ipairs(_o2644:GetBasketEggs()) do
      local _o2650 = tonumber(_o2649:GetAttribute("BreakAt"))
      if _o2650 and _o2646 <= _o2650 + 0.5 and not _o2649:GetAttribute("Delivering") then
        table.insert(_o2647, _o2649.Name)
      end
      if #_o2647 >= 64 then
        break
      end
    end
    if #_o2647 == 0 then
      return false
    end
    return _o2644:FireRemote("EggArrivalClaim", _o2646, _o2645.Position, _o2647)
  end
  function _o2318.GetEggESPEntries(_o2651, _o2652, _o2653)
    local _o2654 = {}
    if _o2652 then
      for _o2655, _o2656 in ipairs(_o2651:GetEggs()) do
        local _o2657 = _o2651:GetEggData(_o2656.Name)
        table.insert(_o2654, {Key = "Placed_" .. _o2656:GetAttribute("EggKey"), Name = _o2656.Name, Rarity = _o2657 and _o2657.Rarity or "Common", Status = _o2651:IsEggReady(_o2656) and "READY" or "Growing", Position = _o2656:GetPivot().Position})
      end
    end
    local _o2658 = _o2653 and Services.Workspace:FindFirstChild("RenderedEggs")
    if _o2658 then
      for _o2659, _o2660 in ipairs(_o2658:GetChildren()) do
        if _o2660:IsA("Model") then
          local _o2661, _o2662 = _o2651:GetEggData(_o2660.Name), _o2660:GetPivot().Position
          table.insert(_o2654, {Key = string.format("Wild_%s_%d_%d_%d", _o2660.Name, _o2662.X, _o2662.Y, _o2662.Z), Name = _o2660.Name, Rarity = _o2661 and _o2661.Rarity or "Common", Status = "Wild", Position = _o2662})
        end
      end
    end
    return _o2654
  end
  function _o2318.GetBestSpawnedEgg(_o2663, _o2664, _o2665, _o2666, _o2667, _o2668, _o2669, _o2670)
    local _o2671 = false
    for _o2672, _o2673 in pairs(_o2664) do
      if _o2673 then
        _o2671 = true
        break
      end
    end
    local _o2674, _o2675, _o2676
    for _o2677, _o2678 in ipairs(_o2663:GetSpawnedEggs()) do
      local _o2679, _o2680, _o2681 = _o2665 and _o2663:GetRarityLevel(_o2678.Rarity) or 0, ((_o2678.Position - _o2668) * Vector3.new(1, 0, 1)).Magnitude, not _o2667[_o2678.Id] and ((_o2678.Position - _o2669) * Vector3.new(1, 0, 1)).Magnitude <= _o2670 and (_o2666 or not _o2678.RequiresVolcano) and (not _o2671 or _o2664[_o2678.Rarity])
      if _o2681 and (not _o2674 or _o2679 > _o2675 or _o2679 == _o2675 and _o2680 < _o2676) then
        _o2674 = _o2678
        _o2675 = _o2679
        _o2676 = _o2680
      end
    end
    return _o2674
  end
  function _o2318.IsSpawnedEggActive(_o2682, _o2683)
    local _o2684 = Services.ReplicatedStorage:FindFirstChild("ServerData")
    local _o2685 = (_o2684 or Services.ReplicatedStorage):FindFirstChild("ActiveEggs")
    return _o2685 ~= nil and _o2685:FindFirstChild(_o2683) ~= nil
  end
  function _o2318.GetFastestPetKey(_o2686)
    local _o2687, _o2688
    for _o2689, _o2690 in ipairs(_o2686:GetPetTools()) do
      local _o2691 = _o2686:GetPetData(_o2686:GetPetName(_o2690))
      local _o2692 = _o2691 and (tonumber(_o2691.WalkSpeed) or tonumber(_o2691.Speed)) or 0
      if not _o2688 or _o2692 > _o2688 then
        _o2687 = _o2690:GetAttribute("PetKey")
        _o2688 = _o2692
      end
    end
    return _o2687
  end
  function _o2318.MountFastestPet(_o2693)
    local _o2694 = _o2693:GetFastestPetKey()
    if not _o2694 then
      return false
    end
    if _o2693:IsRiding() then
      local _o2695 = _o2693:GetEquippedPet()
      if _o2695 and _o2695.Key == _o2694 then
        return true
      end
      _o2693:Dismount()
      local _o2696 = os.clock() + 2
      while _o2693:IsRiding() and os.clock() < _o2696 do
        task.wait()
      end
    end
    return _o2693:MountPet(_o2694)
  end
  function _o2318.GetSoonestBreak(_o2697)
    local _o2698, _o2699 = Services.Workspace:GetServerTimeNow(), nil
    for _o2700, _o2701 in ipairs(_o2697:GetBasketEggs()) do
      local _o2702, _o2703 = tonumber(_o2701:GetAttribute("VolcanoUntil")), tonumber(_o2701:GetAttribute("BreakAt"))
      if _o2703 and (not _o2702 or _o2698 >= _o2702) then
        local _o2704 = _o2703 - (tonumber(_o2701:GetAttribute("BreakPausedAt")) or _o2698)
        if not _o2699 or _o2704 < _o2699 then
          _o2699 = _o2704
        end
      end
    end
    return _o2699
  end
  function _o2318.IsHome(_o2705, _o2706)
    local _o2707, _o2708 = _o2705:GetPlot(), _o2326("GameServices", "EggDeliveryRules")
    return _o2707 ~= nil and _o2708 ~= nil and _o2708.Contains(_o2707:FindFirstChild("Baseplate"), _o2706)
  end
  function _o2318.ComputePath(_o2709, _o2710, _o2711, _o2712)
    for _o2713 = 1, 2 do
      local _o2714 = Services.PathfindingService:CreatePath({AgentRadius = _o2712, AgentHeight = 6, AgentCanJump = true, WaypointSpacing = 4})
      pcall(_o2714.ComputeAsync, _o2714, _o2710, _o2711)
      if _o2714.Status == Enum.PathStatus.Success then
        return _o2714:GetWaypoints()
      end
      if _o2713 == 1 then
        pcall(Utility:GetPlayer().RequestStreamAroundAsync, Utility:GetPlayer(), _o2711)
      end
    end
    return nil
  end
  function _o2318.GetRiderParts(_o2715)
    local _o2716 = {}
    for _o2717, _o2718 in ipairs({Utility:GetCharacter(), _o2715:GetMountedPetModel()}) do
      for _o2719, _o2720 in ipairs(_o2718:GetDescendants()) do
        if _o2720:IsA("BasePart") then
          table.insert(_o2716, _o2720)
        end
      end
    end
    return _o2716
  end
  function _o2318.ReversePath(_o2721, _o2722)
    local _o2723 = {}
    for _o2724 = #_o2722, 1, -1 do
      table.insert(_o2723, {Position = _o2722[_o2724].Position, Action = _o2722[_o2724].Action})
    end
    return _o2723
  end
  function _o2318.GetClosestWaypointIndex(_o2725, _o2726, _o2727)
    local _o2728, _o2729 = 1
    for _o2730, _o2731 in ipairs(_o2726) do
      local _o2732 = ((_o2731.Position - _o2727) * Vector3.new(1, 0, 1)).Magnitude
      if not _o2729 or _o2732 < _o2729 then
        _o2728 = _o2730
        _o2729 = _o2732
      end
    end
    return math.min(_o2728 + 1, #_o2726)
  end
  function _o2318.GetPathLength(_o2733, _o2734, _o2735, _o2736)
    local _o2737, _o2738 = 0, _o2736
    for _o2739 = _o2735, #_o2734 do
      _o2737 = _o2737 + ((_o2734[_o2739].Position - _o2738) * Vector3.new(1, 0, 1)).Magnitude
      _o2738 = _o2734[_o2739].Position
    end
    return _o2737
  end
  function _o2318.DeliverBasket(_o2740)
    if _o2740:IsInVolcano() then
      _o2740:PassVolcanoDoor(false, 3)
    end
    if not _o2740:TeleportNear(_o2740:GetPlotHomePosition()) then
      return false
    end
    task.wait(0.5)
    return _o2740:ClaimBasketArrival()
  end
  function _o2318.HatchTutorialEggs(_o2741, _o2742)
    local _o2743 = Utility:GetPlayer():GetAttribute("TutorialFinalEggKey")
    for _o2744, _o2745 in ipairs(_o2741:GetEggs()) do
      if not _o2742 or _o2743 == nil or _o2745:GetAttribute("EggKey") == _o2743 then
        _o2741:HatchEgg(_o2745)
      end
    end
  end
  function _o2318.TrackShopStock(_o2746, _o2747)
    local _o2748 = _o2746:GetRemote("Restock")
    if not _o2748 then
      return nil
    end
    _o2746:FireRemote("ShopStock")
    return _o2748.OnClientEvent:Connect(function(_o2749)
      _o2747(typeof(_o2749) == "table" and _o2749 or {})
    end)
  end
  function _o2318.BuyShopItem(_o2750, _o2751, _o2752, _o2753)
    local _o2754 = _o2326("GameData", "Shop")
    local _o2755, _o2756 = _o2754 and _o2754.GetItem and _o2754.GetItem(_o2751, _o2752), _o2753 and _o2753[_o2751]
    local _o2757 = _o2756 and _o2756[_o2752]
    local _o2758 = _o2757 and tonumber(_o2757.Amount)
    if not _o2755 or _o2758 and _o2758 <= 0 or _o2750:GetCash() < (_o2755.Price or 0) then
      return false
    end
    if _o2758 then
      _o2757.Amount = _o2758 - 1
    end
    return _o2750:FireRemote("BuyWithCash", _o2751, _o2752)
  end
  function _o2318.CanRebirth(_o2759)
    local _o2760, _o2761 = _o2326("GameData", "Rebirths"), tonumber(_o2352("Rebirths")) or 0
    if not _o2760 then
      return false
    end
    local _o2762 = tonumber(_o2760.Cap)
    if _o2762 and _o2761 >= _o2762 then
      return false
    end
    local _o2763, _o2764 = pcall(_o2760.GetCost, _o2761)
    if not _o2763 or not tonumber(_o2764) or _o2759:GetCash() < tonumber(_o2764) then
      return false
    end
    local _o2765 = _o2326("GameData", "General")
    local _o2766 = _o2765 and _o2765.RebirthRequirements
    local _o2767 = _o2766 and _o2766[math.clamp(_o2761 + 1, 1, math.max(#_o2766, 1))]
    if not _o2767 then
      return true
    end
    local _o2768 = _o2759:GetMountedPetModel()
    if _o2768 and _o2768:GetAttribute("PetName") == _o2767 then
      return true
    end
    for _o2769, _o2770 in ipairs(_o2759:GetPlayerPets()) do
      if _o2770.Name == _o2767 then
        return true
      end
    end
    return false
  end
  function _o2318.Rebirth(_o2771)
    if not _o2771:CanRebirth() then
      return false
    end
    return _o2771:FireRemote("Rebirth")
  end
  function _o2318.ClaimIndexReward(_o2772)
    local _o2773 = _o2326("GameData", "IndexRewards")
    if not _o2773 then
      return false
    end
    local _o2775, _o2776 = pcall(function()
      local _o2774 = _o2773.StageAt(_o2352("IndexRewardStage"))
      return _o2774 ~= nil and _o2773.DiscoveredCount(_o2352("OwnedPets")) >= _o2774.Goal
    end)
    if not _o2775 or not _o2776 then
      return false
    end
    return _o2772:FireRemote("ClaimIndexReward")
  end
  function _o2318.UseFreeLuckUpgrades(_o2777)
    if (tonumber(_o2352("FreeHatchUpgrades")) or 0) <= 0 then
      return false
    end
    return _o2777:FireRemote("Plot/Upgrades", "MaxFree")
  end
  function _o2318.GetLuckUpgradePrice(_o2778)
    local _o2779 = _o2326("GameData", "HatchLuck")
    if not _o2779 then
      return nil
    end
    local _o2780, _o2781 = pcall(function()
      return _o2779.GetPrice(_o2779.GetPaidUpgrades(_o2352("HatchUpgrades") or 0, _o2352("UsedFreeHatchUpgrades") or 0))
    end)
    return _o2780 and tonumber(_o2781) or nil
  end
  function _o2318.BuyLuckUpgrade(_o2782)
    local _o2783 = _o2782:GetLuckUpgradePrice()
    if not _o2783 or _o2782:GetCash() < _o2783 then
      return false
    end
    return _o2782:FireRemote("Plot/Upgrades")
  end
  function _o2318.GetTeleportPosition(_o2784, _o2785)
    if _o2785 == "My Plot" then
      return _o2784:GetPlotHomePosition()
    end
    if _o2785 == "Volcano" then
      local _o2786 = _o2784:GetVolcanoDoor()
      if _o2786 then
        return _o2786.Position + Vector3.new(0, 4, 0)
      end
    end
    local _o2787 = _o2322[_o2785]
    local _o2788 = _o2787 and Services.Workspace
    for _o2789, _o2790 in ipairs(_o2787 or {}) do
      _o2788 = _o2788 and _o2788:FindFirstChild(_o2790)
    end
    if not _o2788 then
      return nil
    end
    if _o2788:IsA("BasePart") then
      return _o2788.Position + Vector3.new(0, _o2788.Size.Y / 2 + 3, 0)
    end
    return _o2788:GetPivot().Position + Vector3.new(0, 3, 0)
  end
  function _o2318.IsTutorialActive(_o2791)
    return _o2352("HasFinishedTutorial") == false
  end
  function _o2318.GetTutorialInstruction(_o2792)
    local _o2793 = Utility:GetPlayer().PlayerGui:FindFirstChild("Onboarding")
    local _o2794 = _o2793 and _o2793:FindFirstChild("Header")
    local _o2795 = _o2794 and _o2794:FindFirstChild("Instruction")
    return _o2795 and _o2795.Visible and _o2795.Text or ""
  end
  function _o2318.FindToolByName(_o2796, _o2797)
    for _o2798, _o2799 in ipairs(_o2334()) do
      local _o2800 = _o2799 and _o2799:FindFirstChild(_o2797)
      if _o2800 and _o2800:IsA("Tool") then
        return _o2800
      end
    end
    return nil
  end
  function _o2318.OpenGearShop(_o2801)
    local _o2802 = Services.Workspace:FindFirstChild("Stalls")
    local _o2803 = _o2802 and _o2802:FindFirstChild("Gears")
    local _o2804 = _o2803 and _o2803:FindFirstChild("Rick")
    if not _o2804 or not _o2801:TeleportNear(_o2804:GetPivot().Position + _o2804:GetPivot().LookVector * 5) then
      return false
    end
    task.wait(0.29999999999999999)
    local _o2805 = _o2804:FindFirstChildWhichIsA("ProximityPrompt", true)
    if _o2805 and fireproximityprompt then
      pcall(fireproximityprompt, _o2805)
      task.wait(0.5)
    end
    local _o2806 = Utility:GetPlayer().PlayerGui:FindFirstChild("Main")
    local _o2807 = _o2806 and _o2806:FindFirstChild("Shop")
    local _o2808 = _o2807 and _o2807:FindFirstChild("Holders")
    local _o2809 = _o2808 and _o2808:FindFirstChild("Gears")
    if _o2807 and _o2809 and not (_o2807.Visible and _o2809.Visible) then
      _o2807.Visible = true
      _o2809.Visible = true
    end
    return true
  end
  function _o2318.CloseShop(_o2810)
    local _o2811 = Utility:GetPlayer().PlayerGui:FindFirstChild("Main")
    local _o2812 = _o2811 and _o2811:FindFirstChild("Shop")
    if _o2812 then
      _o2812.Visible = false
    end
  end
  function _o2318.GetHatchUpgradePosition(_o2813)
    local _o2814 = _o2813:GetPlot()
    local _o2815 = _o2814 and _o2814:FindFirstChild("HatchUpgrade")
    return _o2815 and _o2815:GetPivot().Position
  end
  return _o2318
end
_o2073["Games/Ride A Pet/Loader.lua"] = function(...)
  return function(_o2816)
    local _o2817 = {MainTabGroup = _o2816:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o2816:TabGroup({Name = "Player"}), ThirdTabGroup = _o2816:TabGroup({Name = "Universal"}), FourthTabGroup = _o2816:TabGroup({Name = "Utilities"}), FifthTabGroup = _o2816:TabGroup({Name = "Settings"})}
    local _o2818 = {Pets = _o2817.MainTabGroup:Tab({Name = "Pets", Image = "rbxassetid://114871615990572"}), AutoFarm = _o2817.MainTabGroup:Tab({Name = "Auto Farm", Image = "rbxassetid://10709811110"}), Player = _o2817.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o2817.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o2817.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o2817.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o2817.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o2817.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o2817.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o2817.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o2817.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o2817.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o2819 = {["Riding Enhancements"] = _o2818.Pets:Section({Side = "Left"}), ["Wild Eggs"] = _o2818.Pets:Section({Side = "Left"}), ["Pet Management"] = _o2818.Pets:Section({Side = "Right"}), ["Auto Tutorial"] = _o2818.Pets:Section({Side = "Right"}), ["Pet Collection"] = _o2818.AutoFarm:Section({Side = "Left"}), ["Currency Management"] = _o2818.AutoFarm:Section({Side = "Right"}), ["Shop Automation"] = _o2818.AutoFarm:Section({Side = "Left"}), ["Client Movement"] = _o2818.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o2818.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o2818.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o2818.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Game Teleports"] = _o2818.Teleport:Section({Side = "Right"}), ["Waypoints"] = _o2818.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Perception Options"] = _o2818.Visuals:Section({Side = "Right"}), ["Extrasensory Perception"] = _o2818.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o2818.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o2818.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o2818.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o2818.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o2818.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o2818.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o2818.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o2818.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o2818.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o2818.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o2818.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o2818.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o2818.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o2818.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o2818.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o2818.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o2818.Server:Section({Side = "Left"}), ["Server Information"] = _o2818.Server:Section({Side = "Left"}), ["Player Information"] = _o2818.Server:Section({Side = "Left"}), ["Staff Watch"] = _o2818.Server:Section({Side = "Right"}), ["Server Logs"] = _o2818.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o2818.Server:Section({Side = "Right"}), ["Developer Mode"] = _o2818.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o2818.Debug:Section({Side = "Right"}), ["Log Reports"] = _o2818.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o2818.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o2818.Settings:Section({Side = "Right"})}
    return {TabGroups = _o2817, AvailableTabs = _o2818, Sections = _o2819}
  end
end
_o2073["Games/Ride A Pet/Pre.lua"] = function(...)
  getgenv().RideAPetLibrary = require("Games/Ride A Pet/Library/RideAPetLibrary.lua")
end
if type(_o2071) == "function" then
  _o2071(_o2073, _o2072, _o2074, _o2075)
end
return true
