local _o9119 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o9120 = {}
local _o9121 = {}
local _o9122 = {["Games/Steal An Egg/Features/Area Egg Farming.lua"] = "Area Egg Farming", ["Games/Steal An Egg/Features/Asset Selling.lua"] = "Asset Selling", ["Games/Steal An Egg/Features/Auto Purchase.lua"] = "Auto Purchase", ["Games/Steal An Egg/Features/Base Management.lua"] = "Base Management", ["Games/Steal An Egg/Features/Boss Mastery.lua"] = "Boss Mastery", ["Games/Steal An Egg/Features/Character Safety.lua"] = "Character Safety", ["Games/Steal An Egg/Features/Cosmetics & Gacha.lua"] = "Cosmetics & Gacha", ["Games/Steal An Egg/Features/Custom Interact.lua"] = "Custom Interact", ["Games/Steal An Egg/Features/Egg & Guard ESP.lua"] = "Egg & Guard ESP", ["Games/Steal An Egg/Features/Egg & Pet Management.lua"] = "Egg & Pet Management", ["Games/Steal An Egg/Features/Free Gifts.lua"] = "Free Gifts", ["Games/Steal An Egg/Features/Guarded Area Teleports.lua"] = "Guarded Area Teleports", ["Games/Steal An Egg/Features/Shrine Fusion.lua"] = "Shrine Fusion", ["Games/Steal An Egg/Features/Treadmill Training.lua"] = "Treadmill Training", ["Games/Steal An Egg/Features/Webhooks.lua"] = "Webhooks"}
local _o9123 = {["Games/Steal An Egg/Features/Area Egg Farming.lua"] = {}, ["Games/Steal An Egg/Features/Asset Selling.lua"] = {}, ["Games/Steal An Egg/Features/Auto Purchase.lua"] = {}, ["Games/Steal An Egg/Features/Base Management.lua"] = {}, ["Games/Steal An Egg/Features/Boss Mastery.lua"] = {}, ["Games/Steal An Egg/Features/Character Safety.lua"] = {}, ["Games/Steal An Egg/Features/Cosmetics & Gacha.lua"] = {}, ["Games/Steal An Egg/Features/Custom Interact.lua"] = {}, ["Games/Steal An Egg/Features/Egg & Guard ESP.lua"] = {}, ["Games/Steal An Egg/Features/Egg & Pet Management.lua"] = {}, ["Games/Steal An Egg/Features/Free Gifts.lua"] = {}, ["Games/Steal An Egg/Features/Guarded Area Teleports.lua"] = {}, ["Games/Steal An Egg/Features/Shrine Fusion.lua"] = {}, ["Games/Steal An Egg/Features/Treadmill Training.lua"] = {}, ["Games/Steal An Egg/Features/Webhooks.lua"] = {}}
_o9121["Games/Steal An Egg/Features/Area Egg Farming.lua"] = function(...)
  local _o9124, _o9125 = "Area Egg Farming", StealEggLibrary:GetZoneOptions()
  if #_o9125 == 0 then
    _o9125 = {"Jungle", "Cosmic", "Volcano", "Prehistoric", "Forest", "Lake", "Abyss Ocean", "Snow", "Cherry Blossom", "Desert", "Titan Temple", "Light Dark"}
  end
  local _o9126 = StealEggLibrary:GetRarityOptions()
  if #_o9126 == 0 then
    _o9126 = {"Common", "Basic", "Uncommon", "SuperRare", "Celestial", "Rare", "Epic", "Legendary", "Mythic", "Mythical", "Rainbow", "Prismatic", "BrainrotGod", "Cosmic", "Exclusive", "Admin", "Secret", "Exotic", "Eternal", "Limited", "Divine", "Superior", "Transcendent", "Titan", "LightDark"}
  end
  table.sort(_o9126, function(_o9127, _o9128)
    local _o9129, _o9130 = StealEggLibrary:GetRarityNumberByName(_o9127) or 0, StealEggLibrary:GetRarityNumberByName(_o9128) or 0
    if _o9129 == _o9130 then
      return _o9127 < _o9128
    end
    return _o9129 > _o9130
  end)
  local function _o9131(_o9132)
    local _o9133 = {}
    for _o9134 = 1, math.min(_o9132, #_o9126) do
      table.insert(_o9133, _o9126[_o9134])
    end
    return _o9133
  end
  local function _o9135(_o9136, _o9137, _o9138)
    local _o9139 = _o9136.Uid
    if not StealEggLibrary:StepTeleportViaPlaza(_o9136.BottomCFrame.Position, _o9137) then
      return false
    end
    local _o9140 = os.clock() + 3.5
    while os.clock() < _o9140 and not StealEggLibrary:IsCarryingFieldEgg(_o9139) do
      local _o9141 = Utility:GetHumanoidRootPart()
      if not _o9141 then
        return false
      end
      _o9141.CFrame = _o9136.BottomCFrame
      StealEggLibrary:RequestFieldEggCarry(_o9139)
      task.wait()
    end
    if not StealEggLibrary:IsCarryingFieldEgg(_o9139) then
      return false
    end
    if _o9138[_o9139] then
      return true
    end
    local _o9142 = StealEggLibrary:GetAreaExitPosition(_o9136.AreaId)
    if not _o9142 then
      return StealEggLibrary:SecureFieldEggViaGuardStrike(_o9139)
    end
    StealEggLibrary:StepTeleportTo(_o9142, _o9137)
    local _o9143 = Utility:GetHumanoidRootPart()
    if not _o9143 or not StealEggLibrary:IsCarryingFieldEgg(_o9139) then
      return false
    end
    if not StealEggLibrary:IsPastArea(_o9136.AreaId, _o9143.Position) then
      return false
    end
    _o9138[_o9139] = true
    return StealEggLibrary:SecureFieldEggViaGuardStrike(_o9139, _o9143.CFrame)
  end
  local function _o9144(_o9145, _o9146, _o9147, _o9148)
    if _o9146 == "Teleport Snipe" then
      return StealEggLibrary:TeleportSnipeAreaEgg(_o9145.Uid)
    elseif _o9146 == "Direct Grab" then
      if not StealEggLibrary:StepTeleportViaPlaza(_o9145.BottomCFrame.Position, _o9147) then
        return false
      end
      return StealEggLibrary:DirectGrabAreaEgg(_o9145.Uid)
    end
    local _o9149, _o9150 = StealEggLibrary:GetAssetRarity(_o9145.AssetCategory)
    local _o9151, _o9152 = StealEggLibrary:GetRarityNumberByName("Secret") or math.huge, NonomyLibrary:ReturnFeatures()["Wait_For_Next_Zone"].State
    if _o9152 and (_o9150 or 0) >= _o9151 then
      return _o9135(_o9145, _o9147, _o9148)
    end
    if not StealEggLibrary:StepTeleportViaPlaza(_o9145.BottomCFrame.Position, _o9147) then
      return false
    end
    return StealEggLibrary:SecureFieldEggViaGuardStrike(_o9145.Uid)
  end
  local function _o9153(_o9154, _o9155)
    if not NonomyLibrary:ReturnFeatures()["Notify_On_Egg_Secured"].State then
      return
    end
    local _o9156 = NonomyLibrary:ReturnFeatures()["Discord_Webhook_Link"]:GetInput()
    if not Webhook:ValidateInput(_o9156) then
      return
    end
    local _o9157, _o9158 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Webhook_Ping_Mode"]:GetOptions()), nil
    if _o9157 == "Everyone" then
      _o9158 = {Mode = "Everyone"}
    elseif _o9157 == "Specific User ID" then
      _o9158 = {Mode = "UserId", UserId = NonomyLibrary:ReturnFeatures()["Webhook_Ping_User_Id"]:GetInput()}
    end
    local _o9159 = StealEggLibrary:GetAssetRarity(_o9154.AssetCategory)
    task.spawn(function()
      Webhook:SendEventMessage(_o9156, "EggSteal", {AssetCategory = _o9154.AssetCategory, Rarity = _o9159, AreaId = _o9154.AreaId, Method = _o9155}, _o9158)
    end)
  end
  Sections[_o9124]:Toggle({Name = "Auto Collect Eggs", KeybindEnabled = true, Default = false, Callback = function(_o9160)
    if not _o9160 then
      Utility:KillMaidInstance("AutoCollectAreaEggs")
      Utility:GetPlayer():SetAttribute("NonomyStealBusy", false)
      StealEggLibrary:RestoreCharacterFromGlide()
      return
    end
    local _o9161, _o9162 = {}, {}
    Maid.AutoCollectAreaEggs = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Collect_Area_Eggs"].State do
        local _o9163 = false
        repeat
          if Utility:GetPlayer():GetAttribute("NonomyPlacingEggs") == true then
            task.wait(0.5)
            _o9163 = true
            break
          end
          local _o9164 = Utility:GetHumanoidRootPart()
          if not _o9164 then
            task.wait(0.5)
            _o9163 = true
            break
          end
          local _o9165, _o9166, _o9167, _o9168 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Steal_Method"]:GetOptions()), NonomyLibrary:ReturnFeatures()["Target_Areas"]:GetOptions(), NonomyLibrary:ReturnFeatures()["Rarity_Priority"]:GetOptions(), Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Always_Collect_Rarity_Threshold"]:GetOptions())
          local _o9169 = _o9168 and StealEggLibrary:GetRarityNumberByName(_o9168)
          local _o9170 = StealEggLibrary:FindBestAreaEgg(_o9166, _o9167, _o9169, _o9161)
          if not _o9170 then
            Utility:GetPlayer():SetAttribute("NonomyStealBusy", false)
            task.wait(0.5)
            _o9163 = true
            break
          end
          Utility:GetPlayer():SetAttribute("NonomyStealBusy", true)
          StealEggLibrary:RequestTreadmillDismount()
          local _o9171 = NonomyLibrary:ReturnFeatures()["Glide_Speed"]:GetValue()
          local _o9172 = _o9144(_o9170, _o9165, _o9171, _o9162)
          if _o9172 then
            _o9162[_o9170.Uid] = nil
            _o9153(_o9170, _o9165)
            StealEggLibrary:StepTeleportToPlotSafely(_o9171)
          else
            _o9161[_o9170.Uid] = os.clock() + 5
          end
          Utility:GetPlayer():SetAttribute("NonomyStealBusy", false)
          task.wait(NonomyLibrary:ReturnFeatures()["Collection_Delay"]:GetValue())
          _o9163 = true
        until true
        if not _o9163 then
          break
        end
      end
      Utility:GetPlayer():SetAttribute("NonomyStealBusy", false)
    end)
  end}, "Auto_Collect_Area_Eggs")
  Sections[_o9124]:Dropdown({Name = "Steal Method", Required = true, Options = {"Guard-Strike Grab", "Teleport Snipe", "Direct Grab"}, Default = 1, Callback = function(_o9173)
  end}, "Steal_Method")
  Sections[_o9124]:Dropdown({Name = "Always Collect Rarity Threshold", Required = true, Options = _o9126, Default = 1, Callback = function(_o9174)
  end}, "Always_Collect_Rarity_Threshold")
  Sections[_o9124]:CheckBox({Name = "Wait For Next Zone (Secret+)", Default = true, Callback = function(_o9175)
  end}, "Wait_For_Next_Zone")
  Sections[_o9124]:SubLabel({Text = "Guard-Strike Grab only. For Secret and above eggs, carries the egg out past its area into the next zone before firing the guard strike, so the hit can't stop the grab. Other eggs strike in place."})
  Sections[_o9124]:SubLabel({Text = "Any egg at or above this rarity is always grabbed, ignoring Target Areas and Rarity Priority below. Use this to make sure top-tier eggs never get skipped."})
  Sections[_o9124]:Slider({Name = "Collection Delay", Default = 0.20000000000000001, Minimum = 0.050000000000000003, Maximum = 5, DisplayMethod = "Hundredths", Callback = function(_o9176)
  end}, "WriteHere")
  Sections[_o9124]:Slider({Name = "Glide Speed", Default = 600, Minimum = 100, Maximum = 1000, DisplayMethod = "Round", Callback = function(_o9177)
  end}, "Glide_Speed")
  Sections[_o9124]:Dropdown({Name = "Target Areas", Search = true, Multi = true, Required = false, Options = _o9125, Default = _o9125, Callback = function(_o9178)
  end}, "WriteHere")
  Sections[_o9124]:Dropdown({Name = "Rarity Priority", Search = true, Multi = true, Required = false, Options = _o9126, Default = _o9131(10), Callback = function(_o9179)
  end}, "WriteHere")
  Sections[_o9124]:SubLabel({Text = "Eggs below the threshold above must be one of these rarities AND in a selected Target Area to be picked. Doesn't apply to eggs that already bypass via the threshold."})
  Sections[_o9124]:Divider()
  Sections[_o9124]:Button({Name = "Steal Best Egg Now", KeybindEnabled = true, Callback = function()
    local _o9180 = Utility:GetHumanoidRootPart()
    if not _o9180 then
      return
    end
    local _o9181, _o9182, _o9183 = NonomyLibrary:ReturnFeatures()["Target_Areas"]:GetOptions(), NonomyLibrary:ReturnFeatures()["Rarity_Priority"]:GetOptions(), Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Always_Collect_Rarity_Threshold"]:GetOptions())
    local _o9184 = _o9183 and StealEggLibrary:GetRarityNumberByName(_o9183)
    local _o9185 = StealEggLibrary:FindBestAreaEgg(_o9181, _o9182, _o9184, {})
    if not _o9185 then
      Utility:Notify(false, "No stealable eggs found!")
      return
    end
    local _o9186, _o9187 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Steal_Method"]:GetOptions()), NonomyLibrary:ReturnFeatures()["Glide_Speed"]:GetValue()
    local _o9188 = _o9144(_o9185, _o9186, _o9187, {})
    if _o9188 then
      _o9153(_o9185, _o9186)
      StealEggLibrary:StepTeleportToPlotSafely(_o9187)
    end
    Utility:Notify(false, _o9188 and "Stole a " .. _o9185.AssetCategory .. "!" or "Failed to secure the egg!")
  end}, "WriteHere")
end
_o9121["Games/Steal An Egg/Features/Asset Selling.lua"] = function(...)
  local _o9189, _o9190 = "Asset Selling", StealEggLibrary:GetRarityOptions()
  if #_o9190 == 0 then
    _o9190 = {"Common", "Basic", "Uncommon", "SuperRare", "Celestial", "Rare", "Epic", "Legendary", "Mythic", "Mythical", "Rainbow", "Prismatic", "BrainrotGod", "Cosmic", "Exclusive", "Admin", "Secret", "Exotic", "Eternal", "Limited", "Divine", "Superior", "Transcendent", "Titan", "LightDark"}
  end
  local _o9191 = StealEggLibrary:GetMutationOptions()
  Sections[_o9189]:Toggle({Name = "Auto Sell Assets", KeybindEnabled = true, Default = false, Callback = function(_o9192)
    if not _o9192 then
      Utility:KillMaidInstance("AutoSellAssets")
      return
    end
    Maid.AutoSellAssets = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Sell_Assets"].State do
        local _o9193, _o9194, _o9195, _o9196, _o9197 = StealEggLibrary:GetRarityNumberByName(Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Sell_Below_Rarity"]:GetOptions())), NonomyLibrary:ReturnFeatures()["Sell_Mutations"]:GetOptions(), NonomyLibrary:ReturnFeatures()["Keep_Favorited_Assets"].State, NonomyLibrary:ReturnFeatures()["Filter_By_Mutations"].State, {}
        for _o9198, _o9199 in ipairs(StealEggLibrary:GetBackpackAssetTools()) do
          local _o9200 = false
          repeat
            if _o9195 and _o9199:GetAttribute("Favorite") then
              _o9200 = true
              break
            end
            local _o9201 = _o9199:GetAttribute("Category") or _o9199.Name
            local _o9202, _o9203 = StealEggLibrary:GetAssetRarity(_o9201)
            _o9203 = _o9203 or 0
            local _o9204 = not _o9193 or _o9203 <= _o9193
            if _o9204 and _o9196 then
              _o9204 = false
              local _o9205 = _o9199:GetAttribute("BaseMutation")
              if _o9205 and _o9194[_o9205] then
                _o9204 = true
              end
            end
            if _o9204 then
              local _o9206 = _o9199:GetAttribute("UID")
              if _o9206 then
                table.insert(_o9197, _o9206)
              end
            end
            _o9200 = true
          until true
          if not _o9200 then
            break
          end
        end
        if #_o9197 > 0 then
          StealEggLibrary:SellAllAssets(_o9197)
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Sell_Delay"]:GetValue())
      end
    end)
  end}, "Auto_Sell_Assets")
  Sections[_o9189]:CheckBox({Name = "Filter By Mutations", Default = false, Callback = function(_o9207)
  end}, "Filter_By_Mutations")
  Sections[_o9189]:CheckBox({Name = "Keep Favorited Assets", Default = true, Callback = function(_o9208)
  end}, "WriteHere")
  Sections[_o9189]:Dropdown({Name = "Sell Below Rarity", Required = true, Options = _o9190, Default = 2, Callback = function(_o9209)
  end}, "WriteHere")
  Sections[_o9189]:Dropdown({Name = "Sell Mutations", Search = true, Multi = true, Required = false, Options = _o9191, Default = {}, Callback = function(_o9210)
  end}, "WriteHere")
  Sections[_o9189]:Divider()
  Sections[_o9189]:Slider({Name = "Sell Check Interval", Default = 5, Minimum = 1, Maximum = 60, DisplayMethod = "Round", Callback = function(_o9211)
  end}, "Sell_Delay")
  Sections[_o9189]:Divider()
  Sections[_o9189]:Button({Name = "Sell All Non-Favorited Now", KeybindEnabled = true, Callback = function()
    local _o9212 = {}
    for _o9213, _o9214 in ipairs(StealEggLibrary:GetBackpackAssetTools()) do
      if not _o9214:GetAttribute("Favorite") then
        local _o9215 = _o9214:GetAttribute("UID")
        if _o9215 then
          table.insert(_o9212, _o9215)
        end
      end
    end
    if #_o9212 > 0 then
      StealEggLibrary:SellAllAssets(_o9212)
    end
    Utility:Notify(false, ("Sold %d assets!"):format(#_o9212))
  end}, "WriteHere")
  Sections[_o9189]:Button({Name = "Favorite All Current Assets", KeybindEnabled = true, Callback = function()
    for _o9216, _o9217 in ipairs(StealEggLibrary:GetBackpackAssetTools()) do
      if not _o9217:GetAttribute("Favorite") then
        local _o9218 = _o9217:GetAttribute("UID")
        if _o9218 then
          StealEggLibrary:SetFavorite(_o9218, true)
          task.wait(0.050000000000000003)
        end
      end
    end
  end}, "WriteHere")
end
_o9121["Games/Steal An Egg/Features/Auto Purchase.lua"] = function(...)
  local _o9219 = "Auto Purchase"
  Sections[_o9219]:Toggle({Name = "Auto Purchase Upgrades", KeybindEnabled = true, Default = false, Callback = function(_o9220)
    if not _o9220 then
      Utility:KillMaidInstance("AutoPurchaseUpgrades")
      return
    end
    Maid.AutoPurchaseUpgrades = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Purchase_Upgrades"].State do
        local _o9221 = NonomyLibrary:ReturnFeatures()["Purchase_Categories"]:GetOptions()
        if _o9221["Base Upgrade"] and StealEggLibrary:CanAffordNextBaseUpgrade() then
          StealEggLibrary:RequestBaseUpgrade()
        end
        if _o9221["Treadmill Speed"] then
          StealEggLibrary:RequestTreadmillUpgrade()
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Purchase_Check_Interval"]:GetValue())
      end
    end)
  end}, "Auto_Purchase_Upgrades")
  Sections[_o9219]:Button({Name = "Buy Cheapest Available Upgrade", KeybindEnabled = true, Callback = function()
    if StealEggLibrary:CanAffordNextBaseUpgrade() then
      StealEggLibrary:RequestBaseUpgrade()
      Utility:Notify(false, "Purchased base upgrade!")
    else
      Utility:Notify(false, "Cannot afford the next base upgrade!")
    end
  end}, "WriteHere")
  Sections[_o9219]:Dropdown({Name = "Purchase Categories", Search = true, Multi = true, Required = false, Options = {"Treadmill Speed", "Base Upgrade"}, Default = {}, Callback = function(_o9222)
  end}, "WriteHere")
  Sections[_o9219]:Divider()
  Sections[_o9219]:Slider({Name = "Purchase Check Interval", Default = 5, Minimum = 1, Maximum = 60, DisplayMethod = "Round", Callback = function(_o9223)
  end}, "WriteHere")
  Sections[_o9219]:Divider()
  Sections[_o9219]:Toggle({Name = "Auto Purchase Trails", KeybindEnabled = true, Default = false, Callback = function(_o9224)
    if not _o9224 then
      Utility:KillMaidInstance("AutoPurchaseTrails")
      return
    end
    Maid.AutoPurchaseTrails = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Purchase_Trails"].State do
        local _o9225, _o9226 = StealEggLibrary:GetCurrencyAmount("Money"), {}
        for _o9227, _o9228 in ipairs(StealEggLibrary:GetOwnedTrailIds()) do
          _o9226[_o9228] = true
        end
        local _o9229, _o9230, _o9231 = NonomyLibrary:ReturnFeatures()["Buy_Most_Expensive_Affordable_Trail"].State, nil, nil
        for _o9232, _o9233 in ipairs(StealEggLibrary:GetTrailIds()) do
          if not _o9226[_o9233] then
            local _o9234 = StealEggLibrary:GetTrailPrice(_o9233)
            if _o9234 and _o9234 <= _o9225 then
              if not _o9231 or _o9229 and _o9234 > _o9231 or not _o9229 and _o9234 < _o9231 then
                _o9230 = _o9233
                _o9231 = _o9234
              end
            end
          end
        end
        if _o9230 then
          StealEggLibrary:PurchaseTrail(_o9230)
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Trail_Purchase_Check_Interval"]:GetValue())
      end
    end)
  end}, "Auto_Purchase_Trails")
  Sections[_o9219]:CheckBox({Name = "Skip To Highest Affordable", Default = true, Callback = function(_o9235)
  end}, "Buy_Most_Expensive_Affordable_Trail")
  Sections[_o9219]:Slider({Name = "Trail Purchase Check Interval", Default = 5, Minimum = 1, Maximum = 60, DisplayMethod = "Round", Callback = function(_o9236)
  end}, "WriteHere")
end
_o9121["Games/Steal An Egg/Features/Base Management.lua"] = function(...)
  local _o9237 = "Base Management"
  Sections[_o9237]:Toggle({Name = "Auto Place Eggs On Plot", KeybindEnabled = true, Default = false, Callback = function(_o9238)
    if not _o9238 then
      Utility:KillMaidInstance("AutoPlaceEggsOnPlot")
      Utility:GetPlayer():SetAttribute("NonomyPlacingEggs", false)
      return
    end
    Maid.AutoPlaceEggsOnPlot = task.spawn(function()
      local _o9239 = 0
      while NonomyLibrary:ReturnFeatures()["Auto_Place_Eggs_On_Plot"].State do
        local _o9240, _o9241, _o9242, _o9243, _o9244 = StealEggLibrary:GetPlotData(), StealEggLibrary:GetSaveData(), StealEggLibrary:GetUnplacedEggUids(), NonomyLibrary:ReturnFeatures()["Wait_For_Egg_Threshold"].State, NonomyLibrary:ReturnFeatures()["Egg_Placement_Threshold"]:GetValue()
        local _o9245 = _o9240 and _o9240.PetArea and _o9241 and #_o9242 > 0 and os.clock() >= _o9239
        if _o9245 and _o9243 and #_o9242 < _o9244 then
          _o9245 = false
        end
        if _o9245 then
          local _o9246 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Egg_Placement_Priority"]:GetOptions())
          if _o9246 == "Rarest First" then
            table.sort(_o9242, function(_o9247, _o9248)
              local _o9249, _o9250 = StealEggLibrary:GetAssetRarity(_o9241.EggInventory[_o9247].AssetCategory)
              local _o9251, _o9252 = StealEggLibrary:GetAssetRarity(_o9241.EggInventory[_o9248].AssetCategory)
              return (_o9250 or 0) > (_o9252 or 0)
            end)
          end
          Utility:GetPlayer():SetAttribute("NonomyPlacingEggs", true)
          for _o9253, _o9254 in ipairs(_o9242) do
            if not NonomyLibrary:ReturnFeatures()["Auto_Place_Eggs_On_Plot"].State then
              break
            end
            local _o9255 = StealEggLibrary:EquipTool(_o9254)
            if _o9255 then
              StealEggLibrary:StepTeleportTo(_o9240.CenterPoint.Position + Vector3.new(0, 5, 0))
              task.wait(0.29999999999999999)
              local _o9256 = StealEggLibrary:GetRandomPetAreaObjectSpaceCFrame(_o9240)
              if _o9256 then
                local _o9257, _o9258 = StealEggLibrary:PlaceEgg(_o9254, _o9256)
                if not _o9257 and typeof(_o9258) == "string" and _o9258:lower():find("too many eggs placed") then
                  Utility:Notify(false, "Base is full of placed eggs! Hatch or sell some to place more.")
                  _o9239 = os.clock() + 30
                  break
                end
              end
              task.wait(NonomyLibrary:ReturnFeatures()["Placement_Delay"]:GetValue())
            end
          end
          Utility:GetPlayer():SetAttribute("NonomyPlacingEggs", false)
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Placement_Delay"]:GetValue())
      end
    end)
  end}, "Auto_Place_Eggs_On_Plot")
  Sections[_o9237]:CheckBox({Name = "Wait For Egg Threshold", Default = true, Callback = function(_o9259)
  end}, "Wait_For_Egg_Threshold")
  Sections[_o9237]:Slider({Name = "Egg Placement Threshold", Default = 5, Minimum = 1, Maximum = 20, DisplayMethod = "Round", Callback = function(_o9260)
  end}, "Egg_Placement_Threshold")
  Sections[_o9237]:SubLabel({Text = "When checked, eggs are held until you have this many, then all of them are placed at once \226\128\148 matching the reference's batch-place-every-5 behavior instead of placing one at a time."})
  Sections[_o9237]:Dropdown({Name = "Egg Placement Priority", Required = true, Options = {"Fill Empty Slots First", "Rarest First", "Oldest First"}, Default = 1, Callback = function(_o9261)
  end}, "WriteHere")
  Sections[_o9237]:Slider({Name = "Placement Delay", Default = 0.29999999999999999, Minimum = 0.050000000000000003, Maximum = 5, DisplayMethod = "Hundredths", Callback = function(_o9262)
  end}, "WriteHere")
end
_o9121["Games/Steal An Egg/Features/Boss Mastery.lua"] = function(...)
  local _o9263 = "Boss Mastery"
  Sections[_o9263]:Toggle({Name = "Auto Claim Boss Mastery Rewards", KeybindEnabled = true, Default = false, Callback = function(_o9264)
    if not _o9264 then
      Utility:KillMaidInstance("AutoClaimBossMastery")
      return
    end
    Maid.AutoClaimBossMastery = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Claim_Boss_Mastery"].State do
        local _o9265 = StealEggLibrary:ClaimAllBossMilestones()
        if _o9265 > 0 and NonomyLibrary:ReturnFeatures()["Notify_On_Boss_Reward_Claimed"].State then
          Utility:Notify(false, ("Claimed %d Boss Mastery reward(s)!"):format(_o9265))
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Boss_Mastery_Check_Interval"]:GetValue())
      end
    end)
  end}, "Auto_Claim_Boss_Mastery")
  Sections[_o9263]:CheckBox({Name = "Notify On Reward Claimed", Default = true, Callback = function(_o9266)
  end}, "Notify_On_Boss_Reward_Claimed")
  Sections[_o9263]:Slider({Name = "Boss Mastery Check Interval", Default = 10, Minimum = 2, Maximum = 120, DisplayMethod = "Round", Callback = function(_o9267)
  end}, "Boss_Mastery_Check_Interval")
  Sections[_o9263]:Divider()
  Sections[_o9263]:Toggle({Name = "Auto Join Boss Event", KeybindEnabled = true, Default = false, Callback = function(_o9268)
    if not _o9268 then
      Utility:KillMaidInstance("AutoJoinBossEvent")
      return
    end
    Maid.AutoJoinBossEvent = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Join_Boss_Event"].State do
        if StealEggLibrary:IsBossEventJoinable() then
          local _o9269 = StealEggLibrary:JoinBossEvent()
          if _o9269 and NonomyLibrary:ReturnFeatures()["Notify_On_Boss_Event_Joined"].State then
            Utility:Notify(false, "Joined the Boss Event!")
          end
        end
        task.wait(5)
      end
    end)
  end}, "Auto_Join_Boss_Event")
  Sections[_o9263]:CheckBox({Name = "Notify On Event Joined", Default = true, Callback = function(_o9270)
  end}, "Notify_On_Boss_Event_Joined")
  Sections[_o9263]:SubLabel({Text = "Auto-joins and auto-claims rewards only. The fight itself (hazards, attacking) is not automated - it's a scripted encounter that needs to be watched live before it can be scripted safely."})
  Sections[_o9263]:Divider()
  Sections[_o9263]:Button({Name = "Claim All Boss Rewards Now", KeybindEnabled = true, Callback = function()
    local _o9271 = StealEggLibrary:ClaimAllBossMilestones()
    Utility:Notify(false, ("Claimed %d Boss Mastery reward(s)!"):format(_o9271))
  end}, "WriteHere")
end
_o9121["Games/Steal An Egg/Features/Character Safety.lua"] = function(...)
  local _o9272 = "Character Safety"
  Sections[_o9272]:Toggle({Name = "Godmode", KeybindEnabled = true, Default = false, Callback = function(_o9273)
    if not _o9273 then
      Utility:KillMaidInstance("Godmode")
      StealEggLibrary:SetGodmode(false)
      return
    end
    Maid.Godmode = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Godmode"].State do
        StealEggLibrary:SetGodmode(true)
        task.wait(1)
      end
    end)
  end}, "Godmode")
  Sections[_o9272]:SubLabel({Text = "Makes your character intangible and unkillable. Stealing and teleporting already force this on for themselves when needed \226\128\148 this lets you keep it on by itself without running those."})
end
_o9121["Games/Steal An Egg/Features/Cosmetics & Gacha.lua"] = function(...)
  local _o9274 = "Cosmetics & Gacha"
  Sections[_o9274]:Toggle({Name = "Auto Equip Best Trail", KeybindEnabled = true, Default = false, Callback = function(_o9275)
    if not _o9275 then
      Utility:KillMaidInstance("AutoEquipBestTrail")
      return
    end
    Maid.AutoEquipBestTrail = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Equip_Best_Trail"].State do
        local _o9276 = StealEggLibrary:GetOwnedTrailIds()
        if #_o9276 > 0 then
          local _o9277, _o9278 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Trail_Priority"]:GetOptions()), _o9276[1]
          if _o9277 == "Highest Rarity" then
            local _o9279, _o9280 = StealEggLibrary:GetTrailRarity(_o9278)
            _o9280 = _o9280 or 0
            for _o9281, _o9282 in ipairs(_o9276) do
              local _o9283, _o9284 = StealEggLibrary:GetTrailRarity(_o9282)
              _o9284 = _o9284 or 0
              if _o9284 > _o9280 then
                _o9280 = _o9284
                _o9278 = _o9282
              end
            end
          end
          if StealEggLibrary:GetEquippedTrail() ~= _o9278 then
            StealEggLibrary:SelectTrail(_o9278)
          end
        end
        task.wait(10)
      end
    end)
  end}, "Auto_Equip_Best_Trail")
  Sections[_o9274]:Dropdown({Name = "Trail Priority", Required = true, Options = {"Highest Rarity", "Newest Owned"}, Default = 1, Callback = function(_o9285)
  end}, "WriteHere")
  Sections[_o9274]:Divider()
  Sections[_o9274]:Toggle({Name = "Auto Spin Wheel", KeybindEnabled = true, Default = false, Callback = function(_o9286)
    if not _o9286 then
      Utility:KillMaidInstance("AutoSpinWheel")
      return
    end
    Maid.AutoSpinWheel = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Spin_Wheel"].State do
        local _o9287, _o9288 = NonomyLibrary:ReturnFeatures()["Only_Spin_When_Free"].State, StealEggLibrary:GetCurrencyAmount("SpinnyWheelTickets") > 0
        if not _o9287 or _o9288 then
          local _o9289 = Utility:GetHumanoidRootPart()
          local _o9290 = _o9289 and StealEggLibrary:FindNearestEnabledPrompt("SpinnyWheel", _o9289.Position)
          if _o9290 then
            local _o9291 = NonomyLibrary:ReturnFeatures()["Interact_Hold_Duration"]
            StealEggLibrary:FireInteractPrompt(_o9290, _o9291 and _o9291:GetValue() or 0)
          end
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Spin_Check_Interval"]:GetValue())
      end
    end)
  end}, "Auto_Spin_Wheel")
  Sections[_o9274]:CheckBox({Name = "Only Spin When Free", Default = true, Callback = function(_o9292)
  end}, "WriteHere")
  Sections[_o9274]:Slider({Name = "Spin Check Interval", Default = 10, Minimum = 1, Maximum = 120, DisplayMethod = "Round", Callback = function(_o9293)
  end}, "WriteHere")
  Sections[_o9274]:Divider()
  Sections[_o9274]:Button({Name = "Spin Wheel Now", KeybindEnabled = true, Callback = function()
    local _o9294 = Utility:GetHumanoidRootPart()
    local _o9295 = _o9294 and StealEggLibrary:FindNearestEnabledPrompt("SpinnyWheel", _o9294.Position)
    if not _o9295 then
      Utility:Notify(false, "No spinny wheel found nearby!")
      return
    end
    local _o9296 = NonomyLibrary:ReturnFeatures()["Interact_Hold_Duration"]
    StealEggLibrary:FireInteractPrompt(_o9295, _o9296 and _o9296:GetValue() or 0)
  end}, "WriteHere")
end
_o9121["Games/Steal An Egg/Features/Custom Interact.lua"] = function(...)
  local _o9297 = "Custom Interact"
  Sections[_o9297]:Toggle({Name = "Override Interact Duration", KeybindEnabled = true, Default = false, Callback = function(_o9298)
    if not _o9298 then
      Utility:KillMaidInstance("OverrideInteractDuration")
      return
    end
    Maid.OverrideInteractDuration = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Override_Interact_Duration"].State do
        local _o9299 = NonomyLibrary:ReturnFeatures()["Interact_Hold_Duration"]:GetValue()
        for _o9300, _o9301 in ipairs(Services.Workspace:GetDescendants()) do
          if _o9301:IsA("ProximityPrompt") then
            _o9301.HoldDuration = _o9299
          end
        end
        task.wait(1)
      end
    end)
  end}, "Override_Interact_Duration")
  Sections[_o9297]:Slider({Name = "Interact Hold Duration", Default = 0, Minimum = 0, Maximum = 2, DisplayMethod = "Hundredths", Callback = function(_o9302)
  end}, "Interact_Hold_Duration")
end
_o9121["Games/Steal An Egg/Features/Egg & Guard ESP.lua"] = function(...)
  local _o9303, _o9304 = "Egg & Guard ESP", StealEggLibrary:GetRarityOptions()
  if #_o9304 == 0 then
    _o9304 = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Cosmic", "Secret", "Eternal", "Divine"}
  end
  local _o9305 = Color3.fromRGB(200, 200, 200)
  Sections[_o9303]:Toggle({Name = "Egg ESP", KeybindEnabled = true, Default = false, Callback = function(_o9306)
    if not _o9306 then
      if Maid.EggESP then
        Maid.EggESP.Disable()
      end
      Maid.EggESP = nil
      return
    end
    local _o9307 = {}
    Maid.EggESP = PerceptionLibrary.AddEntityFolder(function()
      local _o9308 = {}
      _o9307 = {}
      local _o9309, _o9310 = NonomyLibrary:ReturnFeatures()["Egg_Rarity_Filter"]:GetSelected(), {}
      for _o9311, _o9312 in pairs(_o9309) do
        _o9310[_o9312] = true
      end
      for _o9313, _o9314 in ipairs(StealEggLibrary:GetAreaEggRecords()) do
        if _o9314.BottomCFrame then
          local _o9315 = StealEggLibrary:GetAssetRarity(_o9314.AssetCategory)
          if _o9310[_o9315] then
            _o9314.RarityId = _o9315
            _o9307[_o9314.Uid] = _o9314
            _o9308[_o9314.Uid] = _o9314.BottomCFrame
          end
        end
      end
      return _o9308
    end, "AreaEggs", {ShowName = true, ShowDistance = true, ShowBoxes = true, DefaultESPColor = _o9305, Update = {UpdateInterval = 1}, Independant = true}, {GetName = function(_o9316)
        local _o9317 = _o9307[_o9316.Name]
        return _o9317 and _o9317.AssetCategory or "Egg"
      end, GetEntityColor = function(_o9318)
          local _o9319 = _o9307[_o9318.Name]
          return _o9319 and StealEggLibrary:GetRarityColor(_o9319.RarityId) or _o9305
        end})
  end}, "Egg_ESP")
  Sections[_o9303]:Dropdown({Name = "Egg Rarity Filter", Search = true, Multi = true, Required = false, Options = _o9304, Default = _o9304, Callback = function(_o9320)
  end}, "Egg_Rarity_Filter")
  Sections[_o9303]:Divider()
  Sections[_o9303]:Toggle({Name = "Guard ESP", KeybindEnabled = true, Default = false, Callback = function(_o9321)
    if not _o9321 then
      if Maid.GuardESP then
        Maid.GuardESP.Disable()
      end
      Maid.GuardESP = nil
      Utility:KillMaidInstance("GuardESPRadius")
      Utility:KillMaidInstance("GuardESPRadiusContainer")
      return
    end
    local _o9322 = StealEggLibrary:GetGuardAreasFolder()
    Maid.GuardESP = _o9322 and PerceptionLibrary.AddEntityFolder(_o9322, "Guards", {ShowChams = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Guard_ESP_Color"].Color, Independant = true}, {ConfirmTarget = function(_o9323)
      return _o9323:IsA("Model") and (_o9323.PrimaryPart or _o9323:FindFirstChild("HumanoidRootPart")) ~= nil and _o9323.Parent ~= nil and _o9323.Parent.Parent == _o9322
    end, GetPosition = function(_o9324)
        local _o9325 = _o9324.PrimaryPart or _o9324:FindFirstChild("HumanoidRootPart")
        return _o9325 and _o9325.Position
      end}, true)
    local _o9326 = Instance.new("Folder")
    _o9326.Name = "GuardESPRadiusContainer"
    _o9326.Parent = Services.CoreGui
    Maid.GuardESPRadiusContainer = _o9326
    Maid.GuardESPRadius = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Guard_ESP"].State do
        _o9326:ClearAllChildren()
        if NonomyLibrary:ReturnFeatures()["Show_Guard_Detection_Radius"].State then
          local _o9327 = NonomyLibrary:ReturnFeatures()["Guard_ESP_Color"].Color
          for _o9328, _o9329 in ipairs(StealEggLibrary:GetGuardZoneModels()) do
            for _o9330, _o9331 in ipairs(StealEggLibrary:GetGuardModelsInZone(_o9329)) do
              local _o9332 = _o9331.PrimaryPart or _o9331:FindFirstChild("HumanoidRootPart")
              if _o9332 then
                Draw.Ring(_o9332.Position, Vector3.new(0, 1, 0), 40, _o9327, _o9326)
              end
            end
          end
        end
        task.wait(1)
      end
    end)
  end}, "Guard_ESP")
  Sections[_o9303]:ColorPicker({Name = "Guard ESP Color", Default = Color3.fromRGB(255, 65, 65), Callback = function(_o9333)
  end}, "Guard_ESP_Color")
  Sections[_o9303]:CheckBox({Name = "Show Guard Detection Radius", Default = true, Callback = function(_o9334)
  end}, "Show_Guard_Detection_Radius")
  Sections[_o9303]:Divider()
  Sections[_o9303]:Toggle({Name = "Player Asset ESP", KeybindEnabled = true, Default = false, Callback = function(_o9335)
    if not _o9335 then
      if Maid.PlayerAssetESP then
        Maid.PlayerAssetESP.Disable()
      end
      Maid.PlayerAssetESP = nil
      return
    end
    Maid.PlayerAssetESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "PlayerAssets", {ShowChams = true, DefaultESPColor = Color3.fromRGB(255, 200, 0), Update = {UpdateInterval = 1}, Independant = true}, {ConfirmTarget = function(_o9336)
      if not _o9336:IsA("Model") or not _o9336.PrimaryPart or not _o9336:FindFirstChild("AssetInteractionPrompt", true) then
        return false
      end
      local _o9337, _o9338 = Utility:GetHumanoidRootPart(), NonomyLibrary:ReturnFeatures()["ESP_Max_Distance"]:GetValue()
      return _o9337 ~= nil and (_o9336.PrimaryPart.Position - _o9337.Position).Magnitude <= _o9338
    end, GetPosition = function(_o9339)
        return _o9339.PrimaryPart.Position
      end}, true)
  end}, "Player_Asset_ESP")
  Sections[_o9303]:Slider({Name = "ESP Max Distance", Default = 500, Minimum = 50, Maximum = 2000, DisplayMethod = "Round", Callback = function(_o9340)
  end}, "ESP_Max_Distance")
end
_o9121["Games/Steal An Egg/Features/Egg & Pet Management.lua"] = function(...)
  local _o9341 = "Egg & Pet Management"
  Sections[_o9341]:Toggle({Name = "Auto Hatch Eggs", KeybindEnabled = true, Default = false, Callback = function(_o9342)
    if not _o9342 then
      Utility:KillMaidInstance("AutoHatchEggs")
      return
    end
    Maid.AutoHatchEggs = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Hatch_Eggs"].State do
        local _o9343 = NonomyLibrary:ReturnFeatures()
        local _o9344 = _o9343["Keep_Favorited_Eggs_Unhatched"].State
        for _o9345, _o9346 in ipairs(StealEggLibrary:GetReadyOwnedPlacedEggs()) do
          if not (_o9344 and _o9346.Favorited) then
            task.spawn(function()
              StealEggLibrary:HatchEgg(_o9346.Uid)
            end)
          end
        end
        task.wait(_o9343["Hatch_Delay"].Value)
      end
    end)
  end}, "Auto_Hatch_Eggs")
  Sections[_o9341]:CheckBox({Name = "Keep Favorited Eggs Unhatched", Default = true, Callback = function(_o9347)
  end}, "Keep_Favorited_Eggs_Unhatched")
  Sections[_o9341]:Slider({Name = "Hatch Delay", Default = 0.29999999999999999, Minimum = 0.050000000000000003, Maximum = 5, DisplayMethod = "Hundredths", Callback = function(_o9348)
  end}, "Hatch_Delay")
  Sections[_o9341]:Divider()
  Sections[_o9341]:Button({Name = "Hatch All Eggs Now", KeybindEnabled = true, Callback = function()
    local _o9349 = StealEggLibrary:GetReadyOwnedPlacedEggs()
    for _o9350, _o9351 in ipairs(_o9349) do
      task.spawn(function()
        StealEggLibrary:HatchEgg(_o9351.Uid)
      end)
    end
    Utility:Notify(false, ("Hatching %d eggs!"):format(#_o9349))
  end}, "WriteHere")
  Sections[_o9341]:Button({Name = "Unequip All Active Pets", KeybindEnabled = true, Callback = function()
    for _o9352, _o9353 in ipairs(StealEggLibrary:GetOwnedRuntimeRecords()) do
      if _o9353.UID then
        StealEggLibrary:UnequipAsset(_o9353.UID)
      end
    end
  end}, "WriteHere")
end
_o9121["Games/Steal An Egg/Features/Free Gifts.lua"] = function(...)
  local _o9354 = "Free Gifts"
  Sections[_o9354]:Toggle({Name = "Auto Claim Free Gifts", KeybindEnabled = true, Default = false, Callback = function(_o9355)
    if not _o9355 then
      Utility:KillMaidInstance("AutoClaimFreeGifts")
      return
    end
    Maid.AutoClaimFreeGifts = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Claim_Free_Gifts"].State do
        for _o9356, _o9357 in ipairs(StealEggLibrary:GetFreeGiftIds()) do
          if not NonomyLibrary:ReturnFeatures()["Auto_Claim_Free_Gifts"].State then
            break
          end
          local _o9358 = StealEggLibrary:ClaimFreeGift(_o9357)
          if _o9358 and NonomyLibrary:ReturnFeatures()["Notify_On_Gift_Claimed"].State then
            Utility:Notify(false, "Claimed a free gift!")
          end
          task.wait(0.20000000000000001)
        end
        StealEggLibrary:ClaimAllIndexRewards()
        StealEggLibrary:ClaimLimitedEggReward()
        task.wait(NonomyLibrary:ReturnFeatures()["Gift_Check_Interval"]:GetValue())
      end
    end)
  end}, "Auto_Claim_Free_Gifts")
  Sections[_o9354]:Button({Name = "Claim Available Gifts Now", KeybindEnabled = true, Callback = function()
    local _o9359 = 0
    for _o9360, _o9361 in ipairs(StealEggLibrary:GetFreeGiftIds()) do
      if StealEggLibrary:ClaimFreeGift(_o9361) then
        _o9359 = _o9359 + 1
      end
      task.wait(0.20000000000000001)
    end
    StealEggLibrary:ClaimAllIndexRewards()
    StealEggLibrary:ClaimLimitedEggReward()
    Utility:Notify(false, ("Claimed %d gifts!"):format(_o9359))
  end}, "WriteHere")
  Sections[_o9354]:CheckBox({Name = "Notify On Gift Claimed", Default = true, Callback = function(_o9362)
  end}, "WriteHere")
  Sections[_o9354]:Divider()
  Sections[_o9354]:Slider({Name = "Gift Check Interval", Default = 5, Minimum = 1, Maximum = 600, DisplayMethod = "Round", Callback = function(_o9363)
  end}, "WriteHere")
end
_o9121["Games/Steal An Egg/Features/Guarded Area Teleports.lua"] = function(...)
  local _o9364, _o9365 = "Guarded Area Teleports", StealEggLibrary:GetZoneOptions()
  if #_o9365 == 0 then
    _o9365 = {"Jungle", "Cosmic", "Volcano", "Prehistoric", "Forest", "Lake", "Abyss Ocean", "Snow", "Cherry Blossom", "Desert", "Titan Temple", "Light Dark"}
  end
  Sections[_o9364]:Dropdown({Name = "Guarded Area", Required = true, Options = _o9365, Default = 1, Callback = function(_o9366)
  end}, "WriteHere")
  Sections[_o9364]:Button({Name = "Teleport To Selected Area", KeybindEnabled = true, Callback = function()
    StealEggLibrary:TeleportToZone(Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Guarded_Area"]:GetOptions()))
  end}, "WriteHere")
  Sections[_o9364]:Divider()
  Sections[_o9364]:Toggle({Name = "Auto Rotate Through Areas", KeybindEnabled = true, Default = false, Callback = function(_o9367)
    if not _o9367 then
      Utility:KillMaidInstance("AutoRotateThroughAreas")
      return
    end
    Maid.AutoRotateThroughAreas = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Rotate_Through_Areas"].State do
        local _o9368 = false
        repeat
          local _o9369 = StealEggLibrary:GetGuardZoneModels()
          if #_o9369 == 0 then
            task.wait(1)
            _o9368 = true
            break
          end
          for _o9370, _o9371 in ipairs(_o9369) do
            local _o9372 = false
            repeat
              if not NonomyLibrary:ReturnFeatures()["Auto_Rotate_Through_Areas"].State then
                break
              end
              if NonomyLibrary:ReturnFeatures()["Skip_Areas_With_No_Eggs"].State then
                local _o9373 = false
                select(1, _o9371:GetBoundingBox())
                for _o9374, _o9375 in ipairs(StealEggLibrary:GetAreaEggRecords()) do
                  if _o9375.AreaId == _o9371.Name then
                    _o9373 = true
                    break
                  end
                end
                if not _o9373 then
                  task.wait(0.10000000000000001)
                  _o9372 = true
                  break
                end
              end
              StealEggLibrary:TeleportToZone(_o9371.Name)
              task.wait(NonomyLibrary:ReturnFeatures()["Rotation_Interval"]:GetValue())
              _o9372 = true
            until true
            if not _o9372 then
              break
            end
          end
          _o9368 = true
        until true
        if not _o9368 then
          break
        end
      end
    end)
  end}, "Auto_Rotate_Through_Areas")
  Sections[_o9364]:SubLabel({Text = "Cycles between guarded areas automatically instead of teleporting to one manually."})
  Sections[_o9364]:CheckBox({Name = "Skip Areas With No Eggs", Default = true, Callback = function(_o9376)
  end}, "WriteHere")
  Sections[_o9364]:Slider({Name = "Rotation Interval", Default = 30, Minimum = 5, Maximum = 300, DisplayMethod = "Round", Callback = function(_o9377)
  end}, "WriteHere")
end
_o9121["Games/Steal An Egg/Features/Shrine Fusion.lua"] = function(...)
  local _o9378 = "Shrine Fusion"
  Sections[_o9378]:Button({Name = "Check Fusion Status", KeybindEnabled = true, Callback = function()
    local _o9379 = StealEggLibrary:GetShrineFusionState()
    if not _o9379 then
      Utility:Notify(false, "Could not reach the Fusion Shrine.")
      return
    end
    Utility:Notify(false, ("Eternal: %s | Divine: %s"):format(tostring(_o9379.Eternal), tostring(_o9379.Divine)))
  end}, "WriteHere")
  Sections[_o9378]:Toggle({Name = "Auto Hold At Fusion Pad", KeybindEnabled = true, Default = false, Callback = function(_o9380)
    if not _o9380 then
      Utility:KillMaidInstance("ShrineFusionHold")
      return
    end
    local _o9381
    Maid.ShrineFusionHold = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Hold_At_Fusion_Pad"].State do
        local _o9382 = false
        repeat
          local _o9383, _o9384, _o9385 = StealEggLibrary:FindClaimableFusionTier()
          if not _o9383 then
            task.wait(5)
            _o9382 = true
            break
          end
          if _o9383 ~= _o9381 then
            StealEggLibrary:EquipAsset(_o9385)
            _o9381 = _o9383
            Utility:Notify(false, ("Heading to the %s Pad for %s Fusion!"):format(_o9384, _o9383))
          end
          local _o9386 = StealEggLibrary:GetShrinePadPosition(_o9384)
          if not _o9386 then
            task.wait(5)
            _o9382 = true
            break
          end
          local _o9387, _o9388 = _o9386 + Vector3.new(0, 3, 0), Utility:GetHumanoidRootPart()
          if not _o9388 or (_o9388.Position - _o9386).Magnitude > 50 then
            StealEggLibrary:StepTeleportTo(_o9387)
          elseif (_o9388.Position - _o9386).Magnitude > 6 then
            _o9388.CFrame = CFrame.new(_o9387)
          end
          task.wait(1)
          _o9382 = true
        until true
        if not _o9382 then
          break
        end
      end
    end)
  end}, "Auto_Hold_At_Fusion_Pad")
  Sections[_o9378]:SubLabel({Text = "Shrine Fusion needs two players standing on opposite pads at once (matching Light + Dark pets, same tier), and each tier can only ever be fused once per account. This equips whichever matching pet you own and holds you on the correct pad - it can't complete a fusion alone."})
end
_o9121["Games/Steal An Egg/Features/Treadmill Training.lua"] = function(...)
  local _o9389 = "Treadmill Training"
  Sections[_o9389]:Toggle({Name = "Auto Train On Treadmill", KeybindEnabled = true, Default = false, Callback = function(_o9390)
    if not _o9390 then
      Utility:KillMaidInstance("AutoTrainOnTreadmill")
      StealEggLibrary:RequestTreadmillDismount()
      if Utility:GetPlayer():GetAttribute("NonomyStealBusy") ~= true then
        StealEggLibrary:RestoreCharacterFromGlide()
      end
      return
    end
    Maid.AutoTrainOnTreadmill = task.spawn(function()
      local _o9391 = false
      while NonomyLibrary:ReturnFeatures()["Auto_Train_On_Treadmill"].State do
        local _o9392 = false
        repeat
          local _o9393, _o9394 = Utility:GetPlayer():GetAttribute("NonomyStealBusy") == true, Utility:GetPlayer():GetAttribute("NonomyPlacingEggs") == true
          if _o9393 or _o9394 then
            if not _o9391 then
              StealEggLibrary:RequestTreadmillDismount()
            end
            _o9391 = true
            task.wait(0.5)
            _o9392 = true
            break
          end
          _o9391 = false
          local _o9395 = StealEggLibrary:FindOwnTreadmillPart()
          if _o9395 then
            StealEggLibrary:StepTeleportTo(_o9395.Position + Vector3.new(0, 3, 0))
          end
          StealEggLibrary:RequestTreadmillMount()
          StealEggLibrary:RestoreCharacterFromGlide()
          local _o9396 = os.clock() + NonomyLibrary:ReturnFeatures()["Training_Session_Delay"]:GetValue()
          while os.clock() < _o9396 do
            if Utility:GetPlayer():GetAttribute("NonomyStealBusy") == true then
              break
            end
            task.wait(0.5)
          end
          _o9392 = true
        until true
        if not _o9392 then
          break
        end
      end
      StealEggLibrary:RequestTreadmillDismount()
    end)
  end}, "Auto_Train_On_Treadmill")
  Sections[_o9389]:SubLabel({Text = "Mounts your plot's treadmill and periodically re-requests it to stay trained while enabled."})
  Sections[_o9389]:Slider({Name = "Training Session Delay", Default = 5, Minimum = 0.5, Maximum = 30, DisplayMethod = "Tenths", Callback = function(_o9397)
  end}, "Training_Session_Delay")
  Sections[_o9389]:Divider()
  Sections[_o9389]:Button({Name = "Train Once Now", KeybindEnabled = true, Callback = function()
    local _o9398 = StealEggLibrary:FindOwnTreadmillPart()
    if _o9398 then
      StealEggLibrary:StepTeleportTo(_o9398.Position + Vector3.new(0, 3, 0))
    end
    local _o9399 = StealEggLibrary:RequestTreadmillMount()
    Utility:Notify(false, _o9399 and "Started training on treadmill!" or "Could not mount the treadmill!")
  end}, "WriteHere")
end
_o9121["Games/Steal An Egg/Features/Webhooks.lua"] = function(...)
  local _o9400 = "Webhooks"
  Sections[_o9400]:Paragraph({Header = "Setting it up!", Body = "To obtain your webhook link, navigate to the Discord server, edit the channel, and then go to integrations and add a new webhook."})
  Sections[_o9400]:Input({Name = "Discord Webhook", PreferenceGroup = "Webhooks", Placeholder = "https://discord.com/api/webhooks/...", AcceptedCharacters = "All", Callback = function(_o9401)
  end}, "Discord_Webhook_Link"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Discord_Webhook_Link"))
  Sections[_o9400]:Button({Name = "Test Discord Webhook", KeybindEnabled = true, Callback = function()
    local _o9402 = NonomyLibrary:ReturnFeatures()["Discord_Webhook_Link"]:GetInput()
    Webhook:TestDiscordWebhook(_o9402)
  end}, "WriteHere")
  Sections[_o9400]:Divider()
  Sections[_o9400]:CheckBox({Name = "Notify On Egg Secured", PreferenceGroup = "Webhooks", Default = false, Callback = function(_o9403)
  end}, "Notify_On_Egg_Secured"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Notify_On_Egg_Secured"))
  Sections[_o9400]:Dropdown({Name = "Ping Mode", PreferenceGroup = "Webhooks", Required = true, Options = {"None", "Everyone", "Specific User ID"}, Default = 1, Callback = function(_o9404)
  end}, "Webhook_Ping_Mode"):UpdateSelection(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_Mode"))
  Sections[_o9400]:Input({Name = "Discord User ID To Ping", PreferenceGroup = "Webhooks", Placeholder = "123456789012345678", AcceptedCharacters = "All", Callback = function(_o9405)
  end}, "Webhook_Ping_User_Id"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_User_Id"))
  Sections[_o9400]:SubLabel({Text = "\"Specific User ID\" pings a Discord user ID, not your Roblox UserId. Get it from Discord by enabling Developer Mode, then right-click a user and Copy User ID."})
end
_o9121["Games/Steal An Egg/Library/StealEggLibrary.lua"] = function(...)
  local _o9406, _o9407 = {}, Services.ReplicatedStorage
  local _o9408, _o9409, _o9410, _o9411, _o9412, _o9413, _o9414 = require(_o9407.Shared.Remotes), require(_o9407.Client.EggState), require(_o9407.Client.AssetRoster), require(_o9407.Client.PlotState), require(_o9407.Client.BaseUpgrade), require(_o9407.Shared.Save), require(_o9407.Shared.Eggs.EggPlacementRaycast)
  require(_o9407.Shared.Util.AssetItems)
  local _o9415, _o9416, _o9417, _o9418, _o9419, _o9420 = require(_o9407.Data.Assets), require(_o9407.Data.Rarity), require(_o9407.Data.Trails), require(_o9407.Data.Treadmills), require(_o9407.Data.BossMastery), require(_o9407.Shared.Modules.Mutations)
  _o9406.ZoneWeight = {["Light Dark"] = 1300, ["Titan Temple"] = 1100, ["Cherry Blossom"] = 1000, Cosmic = 900, Prehistoric = 800, ["Abyss Ocean"] = 700, Volcano = 600, Snow = 500, Jungle = 400, Desert = 300, Lake = 200, Forest = 100}
  function _o9406.GetZoneOptions(_o9421)
    local _o9422 = {}
    for _o9423, _o9424 in ipairs(_o9421:GetGuardZoneModels()) do
      table.insert(_o9422, _o9424.Name)
    end
    return _o9422
  end
  function _o9406.GetRarityOptions(_o9425)
    local _o9432, _o9433 = pcall(function()
      local _o9426 = {}
      for _o9427 in pairs(_o9416.Rarities) do
        table.insert(_o9426, _o9427)
      end
      table.sort(_o9426, function(_o9428, _o9429)
        local _o9430, _o9431 = _o9416.Rarities[_o9428].Rank or 0, _o9416.Rarities[_o9429].Rank or 0
        if _o9430 == _o9431 then
          return _o9428 < _o9429
        end
        return _o9430 < _o9431
      end)
      return _o9426
    end)
    if not _o9432 then
      return {}
    end
    return _o9433
  end
  function _o9406.GetMutationOptions(_o9434)
    local _o9437, _o9438 = pcall(function()
      local _o9435 = {}
      for _o9436 in pairs(_o9420.Ids()) do
        table.insert(_o9435, _o9436)
      end
      table.sort(_o9435)
      return _o9435
    end)
    if not _o9437 then
      return {}
    end
    return _o9438
  end
  function _o9406.HasAnySelected(_o9439, _o9440)
    for _o9441, _o9442 in pairs(_o9440) do
      if _o9442 then
        return true
      end
    end
    return false
  end
  local function _o9443(_o9444, _o9445, ...)
    local _o9446, _o9447, _o9448 = table.pack(...), false, nil
    task.spawn(function()
      _o9448 = table.pack(_o9445(table.unpack(_o9446, 1, _o9446.n)))
      _o9447 = true
    end)
    local _o9449 = os.clock()
    while not _o9447 and os.clock() - _o9449 < _o9444 do
      task.wait(0.10000000000000001)
    end
    if not _o9447 then
      return false, "Request timed out"
    end
    return table.unpack(_o9448, 1, _o9448.n)
  end
  function _o9406.GetPlacementRaycast(_o9450)
    return _o9414
  end
  function _o9406.GetRandomPetAreaObjectSpaceCFrame(_o9451, _o9452)
    if not _o9452 or not _o9452.PetArea or not _o9452.CenterPoint then
      return nil
    end
    local _o9453 = _o9452.PetArea
    local _o9454, _o9455 = _o9453.Size / 2, 0.84999999999999998
    local _o9456 = Vector3.new((math.random() * 2 - 1) * _o9454.X * _o9455, _o9454.Y, (math.random() * 2 - 1) * _o9454.Z * _o9455)
    local _o9457 = _o9453.CFrame:PointToWorldSpace(_o9456)
    return _o9452.CenterPoint.CFrame:ToObjectSpace(CFrame.new(_o9457))
  end
  function _o9406.GetLocalPlotSlot(_o9458)
    local _o9459, _o9460 = pcall(_o9411.ResolveLocalSlot)
    if not _o9459 then
      return nil
    end
    return _o9460
  end
  function _o9406.GetPlotModel(_o9461)
    local _o9462 = _o9461:GetLocalPlotSlot()
    if not _o9462 then
      return nil
    end
    local _o9463 = Services.Workspace:FindFirstChild("Plots")
    if not _o9463 then
      return nil
    end
    return _o9463:FindFirstChild(tostring(_o9462))
  end
  function _o9406.GetPlotData(_o9464)
    local _o9465 = _o9464:GetPlotModel()
    if not _o9465 then
      return nil
    end
    local _o9466 = _o9465:FindFirstChild("ToUpdate")
    local _o9467, _o9468, _o9469 = _o9466 and _o9466:FindFirstChild("PetArea"), _o9466 and _o9466:FindFirstChild("CenterPoint") or _o9465:FindFirstChild("CenterPoint"), _o9465:FindFirstChild("SpawnPoint") or _o9465:FindFirstChild("PlotSign")
    return {Model = _o9465, PetArea = _o9467, CenterPoint = _o9468, RespawnPointCFrame = _o9469 and _o9469.CFrame or _o9468 and _o9468.CFrame}
  end
  function _o9406.GetPlotsFolder(_o9470)
    return Services.Workspace:FindFirstChild("Plots")
  end
  function _o9406.GetAreaEggRecords(_o9471)
    local _o9472, _o9473 = pcall(_o9409.ReadFieldEggs)
    if not _o9472 or not _o9473 or not _o9473.Records then
      return {}
    end
    return _o9473.Records
  end
  function _o9406.GetAssetRarity(_o9474, _o9475)
    local _o9476, _o9477 = pcall(function()
      return _o9415.Directory[_o9475]
    end)
    if not _o9476 or not _o9477 or not _o9477.Rarity then
      return nil, nil
    end
    return _o9477.Rarity._id, _o9477.Rarity.Rank
  end
  function _o9406.GetRarityNumberByName(_o9478, _o9479)
    local _o9480, _o9481 = pcall(function()
      return _o9416.Rarities[_o9479]
    end)
    if not _o9480 or not _o9481 then
      return nil
    end
    return _o9481.Rank
  end
  function _o9406.GetRarityColor(_o9482, _o9483)
    local _o9484, _o9485 = pcall(function()
      return _o9416.Rarities[_o9483]
    end)
    if not _o9484 or not _o9485 then
      return nil
    end
    return _o9485.Color
  end
  function _o9406.FindNearestEnabledPrompt(_o9486, _o9487, _o9488)
    local _o9489, _o9490 = math.huge
    for _o9491, _o9492 in ipairs(Services.Workspace:GetDescendants()) do
      if _o9492:IsA("ProximityPrompt") and _o9492.Name == _o9487 and _o9492.Enabled then
        local _o9493 = _o9492.Parent
        if _o9493 and _o9493:IsA("BasePart") then
          local _o9494 = (_o9493.Position - _o9488).Magnitude
          if _o9494 < _o9489 then
            _o9489 = _o9494
            _o9490 = _o9492
          end
        end
      end
    end
    return _o9490, _o9489
  end
  function _o9406.SpawnSafetyFloor(_o9495, _o9496, _o9497)
    local _o9498 = Instance.new("Part")
    _o9498.Name = "NonomySafetyFloor"
    _o9498.Size = Vector3.new(28, 1.5, 28)
    _o9498.Position = _o9496 - Vector3.new(0, 3.2000000000000002, 0)
    _o9498.Anchored = true
    _o9498.CanCollide = true
    _o9498.CanTouch = false
    _o9498.CanQuery = false
    _o9498.Transparency = 1
    _o9498.Parent = Services.Workspace
    task.delay(_o9497 or 8, function()
      _o9498:Destroy()
    end)
    return _o9498
  end
  function _o9406.SetCharacterIntangible(_o9499, _o9500, _o9501)
    for _o9502, _o9503 in ipairs(_o9500:GetDescendants()) do
      if _o9503:IsA("BasePart") then
        _o9503.CanCollide = not _o9501
        _o9503.CanTouch = not _o9501
      end
    end
  end
  function _o9406.SetGodmode(_o9504, _o9505)
    local _o9506 = Utility:GetCharacter()
    if not _o9506 then
      return
    end
    local _o9507 = _o9506:FindFirstChildOfClass("Humanoid")
    if _o9507 then
      _o9507:SetStateEnabled(Enum.HumanoidStateType.Dead, not _o9505)
      if _o9505 then
        _o9507.Health = _o9507.MaxHealth
      end
    end
    _o9504:SetCharacterIntangible(_o9506, _o9505)
  end
  function _o9406.PrepareCharacterForGlide(_o9508)
    local _o9509 = Utility:GetCharacter()
    if not _o9509 or _o9509:GetAttribute("NonomyGlidePrepared") then
      return
    end
    local _o9510 = _o9509:FindFirstChildOfClass("Humanoid")
    if _o9510 then
      local _o9511 = _o9510:Clone()
      _o9511.BreakJointsOnDeath = false
      _o9510:Destroy()
      _o9511.Parent = _o9509
      _o9511:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
      _o9511:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
      _o9511:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
      _o9511:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false)
      _o9511:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
      _o9511:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
      _o9511:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
      _o9511:SetStateEnabled(Enum.HumanoidStateType.Running, true)
      _o9511:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
      _o9511.PlatformStand = false
      _o9511.Sit = false
      local _o9512 = Services.Workspace.CurrentCamera
      if _o9512 then
        _o9512.CameraSubject = _o9511
      end
      _o9511:ChangeState(Enum.HumanoidStateType.Running)
    end
    for _o9513, _o9514 in ipairs(_o9509:GetDescendants()) do
      if _o9514:IsA("BallSocketConstraint") or _o9514:IsA("HingeConstraint") or _o9514:IsA("NoCollisionConstraint") then
        _o9514:Destroy()
      end
    end
    _o9508:SetCharacterIntangible(_o9509, true)
    _o9509:SetAttribute("NonomyGlidePrepared", true)
  end
  function _o9406.RebindCharacterControllers(_o9515, _o9516)
    local _o9517 = _o9516:FindFirstChild("Animate")
    if _o9517 then
      _o9517.Enabled = false
      _o9517.Enabled = true
    end
    local _o9518 = Utility:GetPlayer():FindFirstChildOfClass("PlayerScripts")
    local _o9519 = _o9518 and _o9518:FindFirstChild("PlayerModule")
    if not _o9519 then
      return
    end
    local _o9520, _o9521 = pcall(require, _o9519)
    if not _o9520 or not _o9521 then
      return
    end
    local _o9522, _o9523 = pcall(function()
      return _o9521:GetControls()
    end)
    if _o9522 and _o9523 then
      pcall(_o9523.OnCharacterAdded, _o9523, _o9516)
    end
  end
  function _o9406.RestoreCharacterFromGlide(_o9524)
    local _o9525 = Utility:GetCharacter()
    if not _o9525 or not _o9525:GetAttribute("NonomyGlidePrepared") then
      return
    end
    local _o9526 = _o9525:FindFirstChildOfClass("Humanoid")
    if _o9526 then
      _o9526.BreakJointsOnDeath = true
      _o9526:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
      _o9526:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
      _o9526:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
      _o9526:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
      _o9526:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
    end
    _o9524:SetCharacterIntangible(_o9525, false)
    _o9524:RebindCharacterControllers(_o9525)
    _o9525:SetAttribute("NonomyGlidePrepared", false)
  end
  function _o9406.SecureCharacterAgainstRagdoll(_o9527, _o9528)
    if not _o9528 then
      return
    end
    local _o9529 = _o9528:FindFirstChildOfClass("Humanoid")
    if _o9529 then
      _o9529:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
      _o9529:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
      _o9529:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
      _o9529:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false)
      _o9529:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
      _o9529.PlatformStand = false
      _o9529.Sit = false
    end
    for _o9530, _o9531 in ipairs(_o9528:GetDescendants()) do
      if _o9531:IsA("BallSocketConstraint") or _o9531:IsA("HingeConstraint") or _o9531:IsA("NoCollisionConstraint") then
        _o9531:Destroy()
      elseif _o9531:IsA("Motor6D") and _o9531.Part0 and _o9531.Part1 then
        _o9531.Enabled = true
        local _o9532 = "NonomyRigidJoint_" .. _o9531.Name
        if not _o9531.Part1:FindFirstChild(_o9532) then
          local _o9533 = Instance.new("WeldConstraint")
          _o9533.Name = _o9532
          _o9533.Part0 = _o9531.Part0
          _o9533.Part1 = _o9531.Part1
          _o9533.Parent = _o9531.Part1
        end
      end
    end
  end
  function _o9406.HoldCharacterAt(_o9534, _o9535)
    local _o9536 = Utility:GetCharacter()
    if not _o9536 then
      return false
    end
    _o9534:SecureCharacterAgainstRagdoll(_o9536)
    _o9536:PivotTo(_o9535)
    for _o9537, _o9538 in ipairs(_o9536:GetDescendants()) do
      if _o9538:IsA("BasePart") then
        _o9538.AssemblyLinearVelocity = Vector3.zero
        _o9538.AssemblyAngularVelocity = Vector3.zero
      end
    end
    return true
  end
  function _o9406.StepTeleportTo(_o9539, _o9540, _o9541)
    _o9539:PrepareCharacterForGlide()
    _o9541 = _o9541 or 350
    local _o9542, _o9543 = 4, Utility:GetHumanoidRootPart()
    if not _o9543 then
      return false
    end
    local _o9544 = os.clock() + math.max(15, (_o9540 - _o9543.Position).Magnitude / _o9541 * 1.5 + 5)
    _o9539:SpawnSafetyFloor(_o9540)
    while os.clock() < _o9544 do
      local _o9545 = Utility:GetHumanoidRootPart()
      if not _o9545 then
        return false
      end
      local _o9546 = _o9540 - _o9545.Position
      local _o9547 = _o9546.Magnitude
      if _o9547 <= _o9542 then
        _o9545.CFrame = CFrame.new(_o9540)
        _o9545.AssemblyLinearVelocity = Vector3.zero
        _o9545.AssemblyAngularVelocity = Vector3.zero
        return true
      end
      local _o9548 = Services.RunService.Heartbeat:Wait()
      local _o9549 = math.min(_o9547, _o9541 * _o9548)
      local _o9550 = _o9545.Position + _o9546.Unit * _o9549
      _o9545.CFrame = CFrame.new(_o9550, _o9550 + _o9546.Unit)
      _o9545.AssemblyLinearVelocity = Vector3.zero
      _o9545.AssemblyAngularVelocity = Vector3.zero
    end
    return false
  end
  function _o9406.GetWorldCorridorZ(_o9551)
    local _o9552, _o9553 = 0, 0
    for _o9554, _o9555 in ipairs(_o9551:GetGuardZoneModels()) do
      local _o9556 = select(1, _o9555:GetBoundingBox())
      _o9552 = _o9552 + _o9556.Position.Z
      _o9553 = _o9553 + 1
    end
    if _o9553 == 0 then
      return nil
    end
    return _o9552 / _o9553
  end
  function _o9406.GetBaseEntranceX(_o9557)
    local _o9558 = _o9557:GetPlotsFolder()
    if not _o9558 then
      return nil
    end
    local _o9559
    for _o9560, _o9561 in ipairs(_o9558:GetChildren()) do
      local _o9562 = _o9561:IsA("Model") and (_o9561.PrimaryPart or _o9561:FindFirstChildWhichIsA("BasePart"))
      if _o9562 then
        _o9559 = _o9559 and math.max(_o9559, _o9562.Position.X) or _o9562.Position.X
      end
    end
    if not _o9559 then
      return nil
    end
    return _o9559 + 40
  end
  function _o9406.GetPlazaWaypointPosition(_o9563)
    local _o9564 = Services.Workspace:FindFirstChild("SpawnLocation")
    if _o9564 then
      return _o9564.Position
    end
    local _o9565, _o9566 = _o9563:GetWorldCorridorZ(), _o9563:GetBaseEntranceX()
    if _o9565 and _o9566 then
      return Vector3.new(_o9566, 70, _o9565)
    end
    return nil
  end
  function _o9406.StepTeleportViaPlaza(_o9567, _o9568, _o9569)
    local _o9570 = _o9567:GetPlazaWaypointPosition()
    if _o9570 and not _o9567:StepTeleportTo(_o9570, _o9569) then
      return false
    end
    return _o9567:StepTeleportTo(_o9568, _o9569)
  end
  function _o9406.StepTeleportToPlotSafely(_o9571, _o9572)
    local _o9573 = _o9571:GetPlotData()
    if not _o9573 or not _o9573.RespawnPointCFrame then
      return false
    end
    return _o9571:StepTeleportViaPlaza(_o9573.RespawnPointCFrame.Position, _o9572)
  end
  function _o9406.FireInteractPrompt(_o9574, _o9575, _o9576)
    if not _o9575 then
      return
    end
    _o9575.HoldDuration = _o9576 or 0
    fireproximityprompt(_o9575)
  end
  function _o9406.GetGuardAreasFolder(_o9577)
    local _o9578 = Services.Workspace:FindFirstChild("World")
    _o9578 = _o9578 and _o9578:FindFirstChild("Areas")
    _o9578 = _o9578 and _o9578:FindFirstChild("GuardAreas")
    return _o9578
  end
  function _o9406.GetGuardZoneModels(_o9579)
    local _o9580 = _o9579:GetGuardAreasFolder()
    if not _o9580 then
      return {}
    end
    return _o9580:GetChildren()
  end
  function _o9406.GetAreaBoundsPart(_o9581, _o9582)
    local _o9583 = _o9581:GetGuardAreasFolder()
    local _o9584 = _o9583 and _o9583:FindFirstChild(_o9582)
    return _o9584 and _o9584:FindFirstChild("Bounds")
  end
  function _o9406.GetAreaExitEdge(_o9585, _o9586)
    local _o9587 = _o9585:GetAreaBoundsPart(_o9586)
    if not _o9587 then
      return nil, nil
    end
    local _o9588 = _o9585:GetBaseEntranceX()
    local _o9589 = _o9588 and _o9588 > _o9587.Position.X and 1 or -1
    return _o9587.Position.X + _o9589 * _o9587.Size.X / 2, _o9589
  end
  function _o9406.GetAreaExitPosition(_o9590, _o9591, _o9592)
    local _o9593, _o9594 = _o9590:GetAreaExitEdge(_o9591)
    if not _o9593 then
      return nil
    end
    local _o9595, _o9596 = _o9590:GetAreaBoundsPart(_o9591), Utility:GetHumanoidRootPart()
    local _o9597, _o9598 = _o9596 and _o9596.Position.Y or _o9595.Position.Y + 8, _o9590:GetWorldCorridorZ() or _o9595.Position.Z
    return Vector3.new(_o9593 + _o9594 * (_o9592 or 30), _o9597, _o9598)
  end
  function _o9406.IsPastArea(_o9599, _o9600, _o9601)
    local _o9602, _o9603 = _o9599:GetAreaExitEdge(_o9600)
    if not _o9602 then
      return false
    end
    return (_o9601.X - _o9602) * _o9603 > 0
  end
  function _o9406.GetGuardModelsInZone(_o9604, _o9605)
    local _o9606 = _o9605:FindFirstChild("Guard")
    if _o9606 then
      return {_o9606}
    end
    return {}
  end
  function _o9406.GetGuardRootPart(_o9607, _o9608)
    return _o9608.PrimaryPart or _o9608:FindFirstChild("HumanoidRootPart") or _o9608:FindFirstChildWhichIsA("BasePart", true)
  end
  function _o9406.FindNearestGuard(_o9609, _o9610)
    local _o9611, _o9612 = math.huge
    for _o9613, _o9614 in ipairs(_o9609:GetGuardZoneModels()) do
      for _o9615, _o9616 in ipairs(_o9609:GetGuardModelsInZone(_o9614)) do
        local _o9617 = _o9609:GetGuardRootPart(_o9616)
        if _o9617 then
          local _o9618 = (_o9617.Position - _o9610).Magnitude
          if _o9618 < _o9611 then
            _o9611 = _o9618
            _o9612 = _o9616
          end
        end
      end
    end
    return _o9612, _o9611
  end
  function _o9406.GetBackpackAssetTools(_o9619)
    local _o9620, _o9621 = {}, Utility:GetPlayer():FindFirstChild("Backpack")
    if not _o9621 then
      return _o9620
    end
    for _o9622, _o9623 in ipairs(_o9621:GetChildren()) do
      if _o9623:IsA("Tool") and _o9623:GetAttribute("ItemType") == "Asset" then
        table.insert(_o9620, _o9623)
      end
    end
    return _o9620
  end
  function _o9406.GetBackpackEggTools(_o9624)
    local _o9625, _o9626 = {}, Utility:GetPlayer():FindFirstChild("Backpack")
    if not _o9626 then
      return _o9625
    end
    for _o9627, _o9628 in ipairs(_o9626:GetChildren()) do
      if _o9628:IsA("Tool") and _o9628:GetAttribute("ItemType") == "AssetEgg" then
        table.insert(_o9625, _o9628)
      end
    end
    return _o9625
  end
  function _o9406.EquipTool(_o9629, _o9630)
    local _o9631 = pcall(_o9409.WearEggTool, _o9630)
    return _o9631
  end
  function _o9406.GetEquippedAssetTool(_o9632)
    local _o9633 = Utility:GetCharacter()
    if not _o9633 then
      return nil
    end
    local _o9634 = _o9633:FindFirstChildOfClass("Tool")
    if _o9634 and _o9634:GetAttribute("ItemType") == "Asset" then
      return _o9634
    end
    return nil
  end
  function _o9406.EquipAsset(_o9635, _o9636)
    local _o9637 = pcall(_o9410.WearAsset, _o9636)
    return _o9637
  end
  function _o9406.UnequipAsset(_o9638, _o9639)
    local _o9640 = pcall(_o9410.DoffAsset, _o9639)
    return _o9640
  end
  function _o9406.GetOwnedRuntimeRecords(_o9641)
    local _o9642, _o9643 = Utility:GetCharacter(), {}
    if not _o9642 then
      return _o9643
    end
    for _o9644, _o9645 in ipairs(_o9642:GetChildren()) do
      if _o9645:IsA("Tool") and _o9645:GetAttribute("ItemType") == "Asset" then
        local _o9646 = _o9645:GetAttribute("UID")
        if _o9646 then
          table.insert(_o9643, {UID = _o9646})
        end
      end
    end
    return _o9643
  end
  function _o9406.GetOwnedPlacedEggRecords(_o9647)
    local _o9648, _o9649 = pcall(_o9409.ReadOwnerEggs, Utility:GetPlayer().UserId)
    if not _o9648 or not _o9649 then
      return {}
    end
    local _o9650 = {}
    for _o9651, _o9652 in pairs(_o9649) do
      if _o9652.Placement then
        table.insert(_o9650, {Uid = _o9651, AssetCategory = _o9652.AssetCategory, Favorited = _o9652.Favorited, PlacedAt = _o9652.Placement.PlacedAt, ReadyAt = _o9652.Placement.ReadyAt, LocalCFrame = _o9652.Placement.LocalCFrame})
      end
    end
    return _o9650
  end
  function _o9406.GetUnplacedEggUids(_o9653)
    local _o9654, _o9655 = pcall(_o9409.ReadOwnerEggs, Utility:GetPlayer().UserId)
    if not _o9654 or not _o9655 then
      return {}
    end
    local _o9656 = {}
    for _o9657, _o9658 in pairs(_o9655) do
      if not _o9658.Placement then
        table.insert(_o9656, _o9657)
      end
    end
    return _o9656
  end
  function _o9406.BeginHatchEgg(_o9659, _o9660)
    local _o9661, _o9662, _o9663 = pcall(_o9409.BeginHatch, _o9660)
    if not _o9661 then
      return false
    end
    return _o9662, _o9663
  end
  function _o9406.FinishHatchEgg(_o9664, _o9665)
    local _o9666, _o9667, _o9668, _o9669 = pcall(_o9409.FinishHatch, _o9665)
    if not _o9666 then
      return false
    end
    return _o9667, _o9668, _o9669
  end
  function _o9406.HatchEgg(_o9670, _o9671)
    local _o9672 = _o9670:BeginHatchEgg(_o9671)
    if not _o9672 then
      return false
    end
    task.wait(0.90000000000000002)
    return _o9670:FinishHatchEgg(_o9671)
  end
  function _o9406.GetReadyOwnedPlacedEggs(_o9673)
    local _o9674, _o9675 = pcall(_o9409.ReadOwnerEggs, Utility:GetPlayer().UserId)
    if not _o9674 or not _o9675 then
      return {}
    end
    local _o9676 = {}
    for _o9677, _o9678 in pairs(_o9675) do
      if _o9678.Placement then
        local _o9679, _o9680 = pcall(_o9409.IsReadyToHatch, _o9677)
        if _o9679 and _o9680 then
          table.insert(_o9676, {Uid = _o9677, Favorited = _o9678.Favorited})
        end
      end
    end
    return _o9676
  end
  function _o9406.GetAreaEggCarryStateSignal(_o9681)
    return _o9409.CarryChanged
  end
  function _o9406.PlaceEgg(_o9682, _o9683, _o9684)
    return _o9409.PlantEgg(_o9683, _o9684)
  end
  function _o9406.TeleportToSellStand(_o9685)
    local _o9686 = Services.Workspace:FindFirstChild("Stands")
    _o9686 = _o9686 and _o9686:FindFirstChild("Prompts")
    _o9686 = _o9686 and _o9686:FindFirstChild("SellAll")
    if not _o9686 then
      return false
    end
    return _o9685:StepTeleportTo(_o9686.Position)
  end
  function _o9406.SellAsset(_o9687, _o9688)
    _o9687:TeleportToSellStand()
    task.wait(0.29999999999999999)
    local _o9689 = pcall(function()
      _o9408.PetSatchel.SellPet:FireServer(_o9688)
    end)
    return _o9689
  end
  function _o9406.SellAllAssets(_o9690, _o9691)
    _o9690:TeleportToSellStand()
    task.wait(0.29999999999999999)
    local _o9692 = pcall(function()
      _o9408.PetSatchel.SellSelection:FireServer(_o9691)
    end)
    return _o9692
  end
  function _o9406.SetFavorite(_o9693, _o9694, _o9695)
    local _o9696 = pcall(function()
      _o9408.PetSatchel.WriteFavourite:FireServer(_o9694, _o9695)
    end)
    return _o9696
  end
  function _o9406.GetOfflineSummary(_o9697)
    local _o9698, _o9699 = pcall(function()
      return _o9443(6, function()
        return _o9408.AwayEarnings.FetchSummary:InvokeServer()
      end)
    end)
    if not _o9698 then
      return nil
    end
    return _o9699
  end
  function _o9406.ClaimOfflineEarnings(_o9700)
    local _o9701, _o9702 = pcall(function()
      return _o9443(6, function()
        return _o9408.AwayEarnings.AskCollect:InvokeServer()
      end)
    end)
    return _o9701 and _o9702 == true
  end
  function _o9406.GetSaveData(_o9703)
    local _o9704, _o9705 = pcall(_o9413.Peek, Utility:GetPlayer())
    if not _o9704 then
      return nil
    end
    return _o9705
  end
  function _o9406.RequestBaseUpgrade(_o9706)
    return _o9412.PurchaseNextTier()
  end
  function _o9406.CanAffordNextBaseUpgrade(_o9707)
    local _o9708 = _o9707:GetSaveData()
    if not _o9708 then
      return false
    end
    local _o9709, _o9710 = pcall(_o9412.IsNextTierAffordable, _o9708)
    if not _o9709 then
      return false
    end
    return _o9710 == true
  end
  function _o9406.RequestLobbyTeleport(_o9711)
    local _o9712 = pcall(function()
      _o9408.Homestead.AskLobbyHop:FireServer()
    end)
    return _o9712
  end
  function _o9406.ClaimIndexCategory(_o9713, _o9714)
    local _o9715, _o9716 = pcall(function()
      return _o9443(6, function()
        return _o9408.Codex.AskRedeem:InvokeServer(_o9714)
      end)
    end)
    return _o9715 and _o9716 == true
  end
  function _o9406.ClaimAllIndexRewards(_o9717)
    local _o9718, _o9719 = pcall(function()
      return _o9443(6, function()
        return _o9408.Codex.AskRedeemAll:InvokeServer()
      end)
    end)
    return _o9718 and _o9719 == true
  end
  function _o9406.ClaimLimitedEggReward(_o9720)
    local _o9721, _o9722 = pcall(function()
      return _o9443(6, function()
        return _o9408.Codex.AskRedeemLimitedEgg:InvokeServer()
      end)
    end)
    return _o9721 and _o9722 == true
  end
  function _o9406.GetBossMasteryData(_o9723)
    local _o9724 = _o9723:GetSaveData()
    if not _o9724 then
      return nil
    end
    return _o9724.BossMastery
  end
  function _o9406.GetClaimableBossMilestoneIds(_o9725)
    local _o9726 = _o9725:GetBossMasteryData()
    if not _o9726 then
      return {}
    end
    local _o9727 = {}
    for _o9728, _o9729 in ipairs(_o9419.Milestones) do
      if not _o9726.ClaimedMilestoneIds[_o9729.Id] and _o9726.Mastery >= _o9419.GetMilestoneKills(_o9729) then
        table.insert(_o9727, _o9729.Id)
      end
    end
    local _o9730 = _o9419.ClaimableInfiniteCount(_o9726)
    for _o9731 = 1, _o9730 do
      table.insert(_o9727, _o9419.InfiniteMilestoneId)
    end
    return _o9727
  end
  function _o9406.ClaimBossMilestone(_o9732, _o9733)
    local _o9734, _o9735 = pcall(function()
      return _o9443(6, function()
        return _o9408.BossMastery.AskClaimMilestone:InvokeServer(_o9733)
      end)
    end)
    return _o9734 and _o9735 == true
  end
  function _o9406.ClaimAllBossMilestones(_o9736)
    local _o9737 = 0
    for _o9738, _o9739 in ipairs(_o9736:GetClaimableBossMilestoneIds()) do
      if _o9736:ClaimBossMilestone(_o9739) then
        _o9737 = _o9737 + 1
      end
      task.wait(0.20000000000000001)
    end
    return _o9737
  end
  function _o9406.GetBossEventSnapshot(_o9740)
    local _o9741, _o9742 = pcall(function()
      return _o9443(6, function()
        return _o9408.BossEvent.AskSnapshot:InvokeServer()
      end)
    end)
    if not _o9741 then
      return nil
    end
    return _o9742
  end
  function _o9406.IsBossEventJoinable(_o9743)
    local _o9744 = _o9743:GetBossEventSnapshot()
    if not _o9744 or typeof(_o9744) ~= "table" then
      return false
    end
    return _o9744.Open == true
  end
  function _o9406.JoinBossEvent(_o9745)
    local _o9746, _o9747 = pcall(function()
      return _o9443(6, function()
        return _o9408.BossEvent.AskEnter:InvokeServer()
      end)
    end)
    return _o9746 and _o9747 == true
  end
  function _o9406.GetShrineFusionState(_o9748)
    local _o9749, _o9750, _o9751 = pcall(function()
      return _o9408.ShrineFusion.AskState:InvokeServer()
    end)
    if not _o9749 or not _o9750 or typeof(_o9751) ~= "table" then
      return nil
    end
    return _o9751
  end
  function _o9406.FindOwnedPetUidByCategory(_o9752, _o9753)
    local _o9754, _o9755 = pcall(_o9410.ReadOwnerPen, Utility:GetPlayer().UserId)
    if not _o9754 or not _o9755 then
      return nil
    end
    for _o9756, _o9757 in pairs(_o9755) do
      if _o9757.ItemData and _o9757.ItemData.Category == _o9753 and not _o9757.ItemData.InFuse then
        return _o9756
      end
    end
    return nil
  end
  function _o9406.GetShrinePadPosition(_o9758, _o9759)
    local _o9760 = Services.Workspace:FindFirstChild("World")
    _o9760 = _o9760 and _o9760:FindFirstChild("Build")
    _o9760 = _o9760 and _o9760:FindFirstChild("FuseBiomeZone")
    _o9760 = _o9760 and _o9760:FindFirstChild("FusionShrine")
    local _o9761 = _o9760 and _o9760:FindFirstChild(_o9759 .. "Pad")
    return _o9761 and _o9761.Position
  end
  function _o9406.FindClaimableFusionTier(_o9762)
    local _o9763 = _o9762:GetShrineFusionState()
    if not _o9763 or not _o9763.Recipes then
      return nil
    end
    for _o9764, _o9765 in pairs(_o9763.Recipes) do
      if _o9763[_o9764] == "AVAILABLE" then
        local _o9766 = _o9762:FindOwnedPetUidByCategory(_o9765.Light)
        if _o9766 then
          return _o9764, "Light", _o9766
        end
        local _o9767 = _o9762:FindOwnedPetUidByCategory(_o9765.Dark)
        if _o9767 then
          return _o9764, "Dark", _o9767
        end
      end
    end
    return nil
  end
  function _o9406.GetFreeGiftIds(_o9768)
    return {}
  end
  function _o9406.ClaimFreeGift(_o9769, _o9770)
    return false
  end
  function _o9406.GetTrailRarity(_o9771, _o9772)
    local _o9773, _o9774 = pcall(function()
      return _o9417.Directory[_o9772]
    end)
    if not _o9773 or not _o9774 or not _o9774.Rarity then
      return nil, nil
    end
    return _o9774.Rarity._id, _o9774.Rarity.Rank
  end
  function _o9406.GetTrailPrice(_o9775, _o9776)
    local _o9777, _o9778 = pcall(function()
      return _o9417.Directory[_o9776]
    end)
    if not _o9777 or not _o9778 then
      return nil
    end
    return _o9778.Price
  end
  function _o9406.GetTrailIds(_o9779)
    local _o9780 = {}
    local _o9782 = pcall(function()
      for _o9781 in pairs(_o9417.Directory) do
        table.insert(_o9780, _o9781)
      end
    end)
    if not _o9782 then
      return {}
    end
    return _o9780
  end
  function _o9406.SelectTrail(_o9783, _o9784)
    local _o9785, _o9786 = pcall(function()
      return _o9443(6, function()
        return _o9408.Trailwear.AskChoose:InvokeServer(_o9784)
      end)
    end)
    return _o9785 and _o9786 == true
  end
  function _o9406.PurchaseTrail(_o9787, _o9788)
    local _o9789, _o9790 = pcall(function()
      return _o9443(6, function()
        return _o9408.Trailwear.AskPurchase:InvokeServer(_o9788)
      end)
    end)
    return _o9789 and _o9790 == true
  end
  function _o9406.RequestTreadmillMount(_o9791)
    local _o9792, _o9793 = pcall(function()
      return _o9408.Treadmill.AskWearStill:InvokeServer()
    end)
    return _o9792 and _o9793 == true
  end
  function _o9406.RequestTreadmillDismount(_o9794)
    local _o9795 = pcall(function()
      _o9408.Treadmill.AskDoff:InvokeServer()
    end)
    return _o9795
  end
  function _o9406.RequestTreadmillEquipStatic(_o9796)
    return _o9796:RequestTreadmillMount()
  end
  function _o9406.RequestTreadmillUpgrade(_o9797)
    local _o9798, _o9799 = pcall(function()
      return _o9408.Treadmill.AskTierRaise:InvokeServer()
    end)
    return _o9798 and _o9799 == true
  end
  function _o9406.CanAffordNextTreadmillUpgrade(_o9800)
    local _o9801 = _o9800:GetSaveData()
    if not _o9801 then
      return false
    end
    local _o9802, _o9803 = pcall(_o9418.GetByUpgradeLevel, _o9801.TreadmillUpgradeLevel + 1)
    if not _o9802 or not _o9803 then
      return false
    end
    return _o9801.Money >= _o9803.Price
  end
  function _o9406.FindOwnTreadmillPart(_o9804)
    local _o9805 = _o9804:GetPlotModel()
    if not _o9805 then
      return nil
    end
    return _o9805:FindFirstChild("TreadmillBottom", true)
  end
  function _o9406.GetOwnedTrailIds(_o9806)
    local _o9807, _o9808 = _o9806:GetSaveData(), {}
    if not _o9807 or not _o9807.TrailInventory then
      return _o9808
    end
    for _o9809 in pairs(_o9807.TrailInventory) do
      table.insert(_o9808, _o9809)
    end
    return _o9808
  end
  function _o9406.GetEquippedTrail(_o9810)
    local _o9811 = _o9810:GetSaveData()
    if not _o9811 then
      return nil
    end
    return _o9811.EquippedTrail
  end
  function _o9406.GetCurrencyAmount(_o9812, _o9813)
    local _o9814 = _o9812:GetSaveData()
    if not _o9814 then
      return 0
    end
    return _o9814[_o9813] or 0
  end
  function _o9406.TeleportToZone(_o9815, _o9816)
    for _o9817, _o9818 in ipairs(_o9406:GetGuardZoneModels()) do
      if _o9818.Name == _o9816 then
        local _o9819 = select(1, _o9818:GetBoundingBox())
        _o9406:StepTeleportTo(_o9819.Position + Vector3.new(0, 15, 0))
        return
      end
    end
  end
  function _o9406.TeleportToPlotSelection(_o9820, _o9821)
    if _o9821 == "My Plot" then
      local _o9822 = _o9406:GetPlotData()
      if _o9822 and _o9822.RespawnPointCFrame then
        _o9406:StepTeleportTo(_o9822.RespawnPointCFrame.Position)
      end
      return
    end
    local _o9823, _o9824 = _o9821:match("Plot (%d+)"), Services.Workspace:FindFirstChild("Plots")
    local _o9825 = _o9824 and _o9823 and _o9824:FindFirstChild(_o9823)
    if _o9825 then
      local _o9826 = _o9825:IsA("Model") and (_o9825.PrimaryPart or _o9825:FindFirstChildWhichIsA("BasePart"))
      if _o9826 then
        _o9406:StepTeleportTo(_o9826.Position + Vector3.new(0, 5, 0))
      end
    end
  end
  function _o9406.RequestFieldEggCarry(_o9827, _o9828)
    local _o9829 = pcall(_o9409.CarryFieldEgg, _o9828)
    return _o9829
  end
  function _o9406.FireGuardStrike(_o9830, _o9831, _o9832)
    local _o9833 = pcall(function()
      _o9408.GuardPatrol.ForestStrike:FireServer({EggUid = _o9831, GuardCFrame = _o9832})
    end)
    return _o9833
  end
  function _o9406.ListenForSpeedTollOffer(_o9834, _o9835)
    return _o9408.GuardPatrol.SpeedTollOffer.OnClientEvent:Connect(_o9835)
  end
  function _o9406.IsCarryingFieldEgg(_o9836, _o9837)
    local _o9838 = Utility:GetPlayer().UserId
    for _o9839, _o9840 in ipairs(_o9836:GetAreaEggRecords()) do
      if (not _o9837 or _o9840.Uid == _o9837) and _o9840.State == "Carried" and _o9840.CarrierUserId == _o9838 then
        return true
      end
    end
    return false
  end
  function _o9406.CheckFieldEggAvailability(_o9841, _o9842)
    if not _o9842 then
      return false
    end
    for _o9843, _o9844 in ipairs(_o9841:GetAreaEggRecords()) do
      if _o9844.Uid == _o9842 then
        if _o9844.State == "Carried" then
          return _o9844.CarrierUserId == Utility:GetPlayer().UserId
        end
        return true
      end
    end
    return true
  end
  function _o9406.FindBestAreaEgg(_o9845, _o9846, _o9847, _o9848, _o9849)
    local _o9850, _o9851, _o9852 = Utility:GetHumanoidRootPart(), nil, nil
    for _o9853, _o9854 in ipairs(_o9845:GetAreaEggRecords()) do
      local _o9855 = _o9849 and _o9854.Uid and _o9849[_o9854.Uid]
      local _o9856 = _o9855 and _o9855 > os.clock()
      if _o9854.BottomCFrame and _o9854.Uid and _o9854.State == "Slot" and not _o9856 then
        local _o9857, _o9858 = _o9845:GetAssetRarity(_o9854.AssetCategory)
        _o9858 = _o9858 or 0
        local _o9859, _o9860, _o9861 = _o9845:GetAssetRarity(_o9854.AssetCategory), _o9845.ZoneWeight[_o9854.AreaId] or 0, _o9848 and _o9858 >= _o9848
        local _o9862 = _o9861
        if not _o9862 then
          local _o9863, _o9864 = not (_o9846 and _o9845:HasAnySelected(_o9846)) or _o9846[_o9854.AreaId], not (_o9847 and _o9845:HasAnySelected(_o9847)) or _o9859 and _o9847[_o9859]
          _o9862 = _o9863 and _o9864
        end
        if _o9862 then
          local _o9865
          if _o9861 then
            _o9865 = 400000 + _o9858 * 10000 + _o9860
          else
            _o9865 = _o9860 * 11 + _o9858 * 1000
          end
          if _o9850 then
            _o9865 = _o9865 - (_o9854.BottomCFrame.Position - _o9850.Position).Magnitude * 0.01
          end
          if not _o9852 or _o9865 > _o9852 then
            _o9852 = _o9865
            _o9851 = _o9854
          end
        end
      end
    end
    return _o9851
  end
  function _o9406.DirectGrabAreaEgg(_o9866, _o9867)
    local _o9868 = Utility:GetHumanoidRootPart()
    if not _o9868 then
      return false
    end
    local _o9869
    for _o9870, _o9871 in ipairs(_o9866:GetAreaEggRecords()) do
      if _o9871.Uid == _o9867 then
        _o9869 = _o9871
        break
      end
    end
    if not _o9869 or not _o9869.BottomCFrame then
      return false
    end
    local _o9872, _o9873 = _o9869.BottomCFrame, os.clock() + 3.5
    while os.clock() < _o9873 and not _o9866:IsCarryingFieldEgg(_o9867) do
      _o9868.CFrame = _o9872
      _o9866:RequestFieldEggCarry(_o9867)
      task.wait()
    end
    return _o9866:IsCarryingFieldEgg(_o9867)
  end
  function _o9406.SecureFieldEggViaGuardStrike(_o9874, _o9875, _o9876)
    local _o9877 = Utility:GetHumanoidRootPart()
    if not _o9877 then
      return false
    end
    local _o9878
    for _o9879, _o9880 in ipairs(_o9874:GetAreaEggRecords()) do
      if _o9880.Uid == _o9875 then
        _o9878 = _o9880
        break
      end
    end
    if not _o9878 or not _o9878.BottomCFrame then
      return false
    end
    local _o9881, _o9882 = _o9878.BottomCFrame, os.clock() + 3.5
    while os.clock() < _o9882 and not _o9874:IsCarryingFieldEgg(_o9875) do
      _o9877.CFrame = _o9881
      _o9874:RequestFieldEggCarry(_o9875)
      task.wait()
    end
    if not _o9874:IsCarryingFieldEgg(_o9875) then
      return false
    end
    local _o9883 = _o9876 or _o9881 * CFrame.new(0, 0.40000000000000002, 0)
    _o9874:HoldCharacterAt(_o9883)
    _o9874:FireGuardStrike(_o9875, _o9877.CFrame)
    local _o9884 = os.clock() + 4.5
    while os.clock() < _o9884 and _o9874:IsCarryingFieldEgg(_o9875) do
      _o9874:HoldCharacterAt(_o9883)
      task.wait()
    end
    local _o9885 = os.clock() + 3
    while os.clock() < _o9885 and not _o9874:IsCarryingFieldEgg(_o9875) do
      _o9874:HoldCharacterAt(_o9883)
      _o9874:RequestFieldEggCarry(_o9875)
      task.wait()
    end
    return _o9874:IsCarryingFieldEgg(_o9875)
  end
  function _o9406.TeleportSnipeAreaEgg(_o9886, _o9887)
    local _o9888 = Utility:GetHumanoidRootPart()
    if not _o9888 then
      return false
    end
    local _o9889
    for _o9890, _o9891 in ipairs(_o9886:GetAreaEggRecords()) do
      if _o9891.Uid == _o9887 then
        _o9889 = _o9891
        break
      end
    end
    if not _o9889 or not _o9889.BottomCFrame or not _o9886:CheckFieldEggAvailability(_o9887) then
      return false
    end
    local _o9892 = false
    local _o9893 = _o9886:ListenForSpeedTollOffer(function()
      _o9892 = true
    end)
    _o9886:FireGuardStrike(_o9887, _o9888.CFrame)
    local _o9894, _o9895, _o9896 = os.clock() + 2.5, _o9888.Position, os.clock()
    while os.clock() < _o9894 and not _o9892 do
      task.wait(0.10000000000000001)
      local _o9897, _o9898 = _o9888.AssemblyLinearVelocity, (_o9888.Position - _o9895).Magnitude
      if _o9897.Y >= 10 or _o9898 >= 2 or _o9897.Magnitude >= 20 then
        _o9892 = true
      end
      _o9895 = _o9888.Position
      if not _o9892 and os.clock() - _o9896 >= 0.5 then
        _o9896 = os.clock()
        _o9886:FireGuardStrike(_o9887, _o9888.CFrame)
      end
    end
    if _o9893 then
      _o9893:Disconnect()
    end
    if not _o9892 or not _o9886:CheckFieldEggAvailability(_o9887) then
      return false
    end
    _o9888.CFrame = _o9889.BottomCFrame
    _o9888.AssemblyLinearVelocity = Vector3.zero
    _o9888.AssemblyAngularVelocity = Vector3.zero
    return _o9886:SecureFieldEggViaGuardStrike(_o9887)
  end
  return _o9406
end
_o9121["Games/Steal An Egg/Loader.lua"] = function(...)
  return function(_o9899)
    local _o9900 = {MainTabGroup = _o9899:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o9899:TabGroup({Name = "Player"}), ThirdTabGroup = _o9899:TabGroup({Name = "Universal"}), FourthTabGroup = _o9899:TabGroup({Name = "Utilities"}), FifthTabGroup = _o9899:TabGroup({Name = "Settings"})}
    local _o9901 = {Stealing = _o9900.MainTabGroup:Tab({Name = "Stealing", Image = "rbxassetid://10723405649"}), Inventory = _o9900.MainTabGroup:Tab({Name = "Inventory", Image = "rbxassetid://137142493417190"}), Training = _o9900.MainTabGroup:Tab({Name = "Training", Image = "rbxassetid://139878846097180"}), Player = _o9900.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Visuals = _o9900.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o9900.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o9900.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o9900.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Teleport = _o9900.ThirdTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Server = _o9900.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o9900.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o9900.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o9900.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o9902 = {["Area Egg Farming"] = _o9901.Stealing:Section({Side = "Left"}), ["Custom Interact"] = _o9901.Stealing:Section({Side = "Right"}), ["Webhooks"] = _o9901.Stealing:Section({Side = "Right"}), ["Egg & Pet Management"] = _o9901.Inventory:Section({Side = "Left"}), ["Asset Selling"] = _o9901.Inventory:Section({Side = "Right"}), ["Auto Purchase"] = _o9901.Inventory:Section({Side = "Left"}), ["Free Gifts"] = _o9901.Inventory:Section({Side = "Right"}), ["Base Management"] = _o9901.Training:Section({Side = "Left"}), ["Treadmill Training"] = _o9901.Training:Section({Side = "Left"}), ["Shrine Fusion"] = _o9901.Training:Section({Side = "Left"}), ["Cosmetics & Gacha"] = _o9901.Training:Section({Side = "Right"}), ["Boss Mastery"] = _o9901.Training:Section({Side = "Right"}), ["Client Movement"] = _o9901.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o9901.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o9901.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Character Safety"] = _o9901.Player:Section({Side = "Left"}), ["Core Visuals"] = _o9901.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o9901.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o9901.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Egg & Guard ESP"] = _o9901.Visuals:Section({Side = "Right"}), ["Player Flinging"] = _o9901.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o9901.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Camera Modifications"] = _o9901.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Crosshairs"] = _o9901.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o9901.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o9901.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o9901.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o9901.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o9901.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o9901.Preferences:Section({Side = "Right"}), ["Click Modifications"] = _o9901.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o9901.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o9901.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Character Protection"] = _o9901.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Teleports"] = _o9901.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o9901.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Guarded Area Teleports"] = _o9901.Teleport:Section({Side = "Left"}), ["Session"] = _o9901.Server:Section({Side = "Left"}), ["Server Information"] = _o9901.Server:Section({Side = "Left"}), ["Player Information"] = _o9901.Server:Section({Side = "Left"}), ["Staff Watch"] = _o9901.Server:Section({Side = "Right"}), ["Server Logs"] = _o9901.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o9901.Server:Section({Side = "Right"}), ["Developer Mode"] = _o9901.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o9901.Debug:Section({Side = "Right"}), ["Log Reports"] = _o9901.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o9901.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o9901.Settings:Section({Side = "Right"})}
    return {TabGroups = _o9900, AvailableTabs = _o9901, Sections = _o9902}
  end
end
_o9121["Games/Steal An Egg/Pre.lua"] = function(...)
  if not getgenv().StealEggHooked then
    getgenv().StealEggHooked = true
    local _o9903, _o9904 = Services.ReplicatedStorage.UserGenerated.Analytics.ClientRunner, filtergc("function", {Constants = {"gmatch", "GetFullName"}}, true)
    hookfunction(Utility:GetPlayer().Kick, function()
      return task.wait(9000000000)
    end)
    getsenv(_o9903).Send = function()
      return task.wait(9000000000)
    end
    for _o9905, _o9906 in debug.getupvalues(_o9904) do
      local _o9907 = false
      repeat
        if typeof(_o9906) ~= "table" then
          _o9907 = true
          break
        end
        setrawmetatable(_o9906, {__newindex = function(_o9908, _o9909, _o9910)
        end})
        _o9907 = true
      until true
      if not _o9907 then
        break
      end
    end
    local _o9911
    _o9911 = hookmetamethod(game, "__newindex", newcclosure(function(_o9912, _o9913, _o9914)
      if not checkcaller() and typeof(_o9912) == "Instance" and Utility:GetPlayer():GetAttribute("NonomyStealBusy") == true then
        if _o9912:IsA("Motor6D") and _o9913 == "Enabled" and _o9914 == false then
          return
        end
        if _o9912:IsA("Humanoid") and (_o9913 == "PlatformStand" and _o9914 == true or _o9913 == "Sit" and _o9914 == true) then
          return
        end
      end
      return _o9911(_o9912, _o9913, _o9914)
    end))
  end
  getgenv().StealEggLibrary = require("Games/Steal An Egg/Library/StealEggLibrary.lua")
end
if type(_o9119) == "function" then
  _o9119(_o9121, _o9120, _o9122, _o9123)
end
return true
