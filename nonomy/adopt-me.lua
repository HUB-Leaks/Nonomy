local _o7182 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o7183 = {}
local _o7184 = {}
local _o7185 = {["Games/Adopt Me/Features/Character Cosmetics.lua"] = "Character Cosmetics", ["Games/Adopt Me/Features/Egg Farm.lua"] = "Egg Farm", ["Games/Adopt Me/Features/Event Shop.lua"] = "Event Shop", ["Games/Adopt Me/Features/Game Teleports.lua"] = "Game Teleports", ["Games/Adopt Me/Features/Gift Giving.lua"] = "Gift Giving", ["Games/Adopt Me/Features/Gingerbread Farm.lua"] = "Gingerbread Farm", ["Games/Adopt Me/Features/Item Unlocker.lua"] = "Item Unlocker", ["Games/Adopt Me/Features/Job Farm.lua"] = "Job Farm", ["Games/Adopt Me/Features/Mistletoe Mimics.lua"] = "Mistletoe Mimics", ["Games/Adopt Me/Features/Neon Fusion.lua"] = "Neon Fusion", ["Games/Adopt Me/Features/Pet Appearance.lua"] = "Pet Appearance", ["Games/Adopt Me/Features/Pet Effects.lua"] = "Pet Effects", ["Games/Adopt Me/Features/Pet Farm.lua"] = "Pet Farm", ["Games/Adopt Me/Features/Pet Moments.lua"] = "Pet Moments", ["Games/Adopt Me/Features/Pet Pen.lua"] = "Pet Pen", ["Games/Adopt Me/Features/Pet Spawner.lua"] = "Pet Spawner", ["Games/Adopt Me/Features/Rewards.lua"] = "Rewards", ["Games/Adopt Me/Features/Trade Collector.lua"] = "Trade Collector", ["Games/Adopt Me/Features/Webhooks.lua"] = "Webhooks"}
local _o7186 = {["Games/Adopt Me/Features/Character Cosmetics.lua"] = {}, ["Games/Adopt Me/Features/Egg Farm.lua"] = {}, ["Games/Adopt Me/Features/Event Shop.lua"] = {}, ["Games/Adopt Me/Features/Game Teleports.lua"] = {}, ["Games/Adopt Me/Features/Gift Giving.lua"] = {}, ["Games/Adopt Me/Features/Gingerbread Farm.lua"] = {}, ["Games/Adopt Me/Features/Item Unlocker.lua"] = {}, ["Games/Adopt Me/Features/Job Farm.lua"] = {}, ["Games/Adopt Me/Features/Mistletoe Mimics.lua"] = {}, ["Games/Adopt Me/Features/Neon Fusion.lua"] = {}, ["Games/Adopt Me/Features/Pet Appearance.lua"] = {}, ["Games/Adopt Me/Features/Pet Effects.lua"] = {}, ["Games/Adopt Me/Features/Pet Farm.lua"] = {}, ["Games/Adopt Me/Features/Pet Moments.lua"] = {}, ["Games/Adopt Me/Features/Pet Pen.lua"] = {}, ["Games/Adopt Me/Features/Pet Spawner.lua"] = {}, ["Games/Adopt Me/Features/Rewards.lua"] = {}, ["Games/Adopt Me/Features/Trade Collector.lua"] = {}, ["Games/Adopt Me/Features/Webhooks.lua"] = {}}
_o7184["Games/Adopt Me/Features/Character Cosmetics.lua"] = function(...)
  local _o7187 = "Character Cosmetics"
  Sections[_o7187]:Toggle({Name = "Enable Emote Player", KeybindEnabled = true, Default = false, Callback = function(_o7188)
    if not _o7188 then
      Utility:KillMaidInstance("EmotePlayer")
      Utility:KillMaidInstance("EmotePlayerTrack")
      return
    end
    Maid.EmotePlayer = task.spawn(function()
      local _o7189, _o7190 = AdoptMeLibrary:GetEmotes()
      local _o7191, _o7192, _o7193
      Maid.EmotePlayerTrack = function()
        if _o7191 then
          _o7191:Stop()
        end
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Emote_Player"].State do
        local _o7194 = NonomyLibrary:ReturnFeatures()
        local _o7195, _o7196, _o7197, _o7198 = _o7194["Emote"]:GetSelected(), _o7194["Loop_Emote"].State, _o7194["Emote_Speed"]:GetValue(), Utility:GetCharacterTimeout()
        local _o7199 = _o7195 and _o7195 .. "|" .. tostring(_o7196)
        if _o7198 and _o7199 and (_o7199 ~= _o7192 or _o7198 ~= _o7193) then
          if _o7191 then
            _o7191:Stop()
          end
          _o7192, _o7193 = _o7199, _o7198
          _o7191 = AdoptMeLibrary:PlayEmote(_o7198, _o7190[_o7195], _o7197, _o7196)
        end
        if _o7191 and _o7191.IsPlaying then
          _o7191:AdjustSpeed(_o7197)
        end
        task.wait(0.20000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o7187]:CheckBox({Name = "Loop Emote", Default = true, Callback = function(_o7200)
  end}, "WriteHere")
  Sections[_o7187]:Slider({Name = "Emote Speed", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 1, Callback = function(_o7201)
  end}, "WriteHere")
  Sections[_o7187]:Dropdown({Name = "Emote", Search = false, Multi = false, Required = true, Options = (AdoptMeLibrary:GetEmotes()), Default = 5, Callback = function(_o7202)
  end}, "WriteHere")
  Sections[_o7187]:Divider()
  Sections[_o7187]:Toggle({Name = "Enable Camera Particles", KeybindEnabled = true, Default = false, Callback = function(_o7203)
    if not _o7203 then
      Utility:KillMaidInstance("CameraParticles")
      Utility:KillMaidInstance("CameraParticlesRestore")
      return
    end
    Maid.CameraParticles = task.spawn(function()
      local _o7204, _o7205 = AdoptMeLibrary:GetDatabaseNames("CameraParticlesDB")
      Maid.CameraParticlesRestore = function()
        task.spawn(AdoptMeLibrary.SetCameraParticles, AdoptMeLibrary, "NonomyCosmetics", nil)
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Camera_Particles"].State do
        local _o7206 = _o7205[NonomyLibrary:ReturnFeatures()["Particle_Type"]:GetSelected()]
        if _o7206 and AdoptMeLibrary:GetCameraParticles() ~= _o7206 then
          AdoptMeLibrary:SetCameraParticles("NonomyCosmetics", _o7206)
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o7187]:Dropdown({Name = "Particle Type", Search = false, Multi = false, Required = true, Options = (AdoptMeLibrary:GetDatabaseNames("CameraParticlesDB")), Default = 5, Callback = function(_o7207)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Egg Farm.lua"] = function(...)
  local _o7208 = "Egg Farm"
  Sections[_o7208]:Toggle({Name = "Enable Auto Buy Eggs", KeybindEnabled = true, Default = false, Callback = function(_o7209)
    if not _o7209 then
      Utility:KillMaidInstance("AutoBuyEggs")
      return
    end
    Maid.AutoBuyEggs = task.spawn(function()
      local _o7210 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Eggs"].State do
        local _o7211, _o7212, _o7213 = NonomyLibrary:ReturnFeatures(), AdoptMeLibrary:GetBucksEggs()
        local _o7214 = _o7213[_o7211["Egg_To_Buy"]:GetSelected()]
        if _o7214 and not AdoptMeLibrary:IsMainMenuOpen() and os.clock() > (_o7210[_o7214.Kind] or 0) then
          if AdoptMeLibrary:CountUnhatchedEggs() < _o7211["Max_Eggs_Owned"]:GetValue() and AdoptMeLibrary:GetMoney() - _o7214.Cost >= _o7211["Keep_Bucks"]:GetValue() then
            if AdoptMeLibrary:BuyItem("pets", _o7214.Kind, 1) ~= "success" then
              _o7210[_o7214.Kind] = os.clock() + 600
              Utility:Notify(false, "That egg isn't on sale right now, trying again in 10 minutes.")
            end
            task.wait(2 + math.random())
          end
        end
        task.wait(_o7211["Egg_Buy_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7208]:Slider({Name = "Egg Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 10, Callback = function(_o7215)
  end}, "WriteHere")
  Sections[_o7208]:Slider({Name = "Max Eggs Owned", DisplayMethod = "Round", Minimum = 1, Maximum = 20, Default = 2, Callback = function(_o7216)
  end}, "WriteHere")
  Sections[_o7208]:Slider({Name = "Keep Bucks", DisplayMethod = "Round", Minimum = 0, Maximum = 10000, Default = 0, Callback = function(_o7217)
  end}, "WriteHere")
  Sections[_o7208]:Dropdown({Name = "Egg To Buy", Search = true, Multi = false, Required = true, Options = (AdoptMeLibrary:GetBucksEggs()), Default = 1, Callback = function(_o7218)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Event Shop.lua"] = function(...)
  local _o7219 = "Event Shop"
  Sections[_o7219]:Toggle({Name = "Enable Auto Buy Event Items", KeybindEnabled = true, Default = false, Callback = function(_o7220)
    if not _o7220 then
      Utility:KillMaidInstance("AutoBuyEventItems")
      return
    end
    Maid.AutoBuyEventItems = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Event_Items"].State do
        local _o7221, _o7222, _o7223 = NonomyLibrary:ReturnFeatures(), AdoptMeLibrary:GetEventShopItems()
        if not AdoptMeLibrary:IsMainMenuOpen() and AdoptMeLibrary:GetData() then
          for _o7224, _o7225 in pairs(_o7221["Event_Items"]:GetOptions()) do
            local _o7226 = _o7223[_o7224]
            if _o7225 and _o7226 and AdoptMeLibrary:CountOwnedKind(_o7226.Category, _o7226.Kind) < _o7221["Max_Each_Item"]:GetValue() and AdoptMeLibrary:GetGingerbread() - _o7226.Cost >= _o7221["Keep_Gingerbread"]:GetValue() then
              if AdoptMeLibrary:BuyItem(_o7226.Category, _o7226.Kind, 1) == "success" then
                Utility:Notify(false, ("Bought %s for %d gingerbread."):format(_o7224, _o7226.Cost))
              end
              task.wait(_o7221["Event_Buy_Delay"]:GetValue())
            end
          end
        end
        task.wait(_o7221["Event_Buy_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7219]:Slider({Name = "Event Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 10, Callback = function(_o7227)
  end}, "WriteHere")
  Sections[_o7219]:Slider({Name = "Event Buy Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o7228)
  end}, "WriteHere")
  Sections[_o7219]:Slider({Name = "Max Each Item", DisplayMethod = "Round", Minimum = 1, Maximum = 50, Default = 1, Callback = function(_o7229)
  end}, "WriteHere")
  Sections[_o7219]:Slider({Name = "Keep Gingerbread", DisplayMethod = "Round", Minimum = 0, Maximum = 100000, Default = 0, Callback = function(_o7230)
  end}, "WriteHere")
  Sections[_o7219]:Dropdown({Name = "Event Items", Search = true, Multi = true, Required = false, Options = (AdoptMeLibrary:GetEventShopItems()), Default = {}, Callback = function(_o7231)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Game Teleports.lua"] = function(...)
  local _o7232 = "Game Teleports"
  Sections[_o7232]:Button({Name = "Teleport To Location", KeybindEnabled = true, Callback = function()
    local _o7233 = NonomyLibrary:ReturnFeatures()["Teleport_Location"]:GetSelected()
    if typeof(_o7233) ~= "string" or AdoptMeLibrary:IsTeleporting() then
      return
    end
    task.spawn(AdoptMeLibrary.TeleportToLocation, AdoptMeLibrary, _o7233)
  end}, "WriteHere")
  Sections[_o7232]:Dropdown({Name = "Teleport Location", Search = true, Multi = false, Required = true, Options = AdoptMeLibrary.TeleportLocationOrder, Default = 1, Callback = function(_o7234)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Gift Giving.lua"] = function(...)
  local _o7235 = "Gift Giving"
  Sections[_o7235]:Toggle({Name = "Enable Auto Gift Giving", KeybindEnabled = true, Default = false, Callback = function(_o7236)
    if not _o7236 then
      Utility:KillMaidInstance("AutoGiftGiving")
      return
    end
    Maid.AutoGiftGiving = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Gift_Giving"].State do
        local _o7237 = NonomyLibrary:ReturnFeatures()
        local _o7238 = _o7237["Enable_Auto_Mistletoe_Mimics"].State and (AdoptMeLibrary:IsInMimics() or AdoptMeLibrary:IsMimicsJoinOpen(_o7237["Join_Lead_Time"]:GetValue() + 60))
        if not _o7238 and not (_o7237["Enable_Auto_Pet_Moments"].State and AdoptMeLibrary:GetPetMomentScene()) and not AdoptMeLibrary:IsMainMenuOpen() and AdoptMeLibrary:GetData() and not Maid.PetFarmBusy and not Maid.GingerbreadBusy then
          local _o7239, _o7240 = AdoptMeLibrary:GetKioskPurchasesLeft()
          local _o7241 = _o7240 > 0 and math.min(_o7239, math.floor((AdoptMeLibrary:GetMoney() - _o7237["Present_Bucks_Floor"]:GetValue()) / _o7240)) or 0
          if _o7237["Buy_Big_Presents"].State and _o7241 > 0 then
            if AdoptMeLibrary:GetLocation() ~= "MainMap" then
              AdoptMeLibrary:EnterMainMap()
              task.wait(2)
            end
            AdoptMeLibrary:BuyKioskGifts(_o7241)
            task.wait(_o7237["Gift_Delay"]:GetValue())
          end
          local _o7242 = AdoptMeLibrary:GetWrappedGifts()
          if #_o7242 > 0 then
            if AdoptMeLibrary:GetLocation() ~= "Neighborhood" then
              AdoptMeLibrary:EnterInterior("Neighborhood")
              task.wait(2)
            end
            local _o7243 = AdoptMeLibrary:GetBestTree()
            if _o7243 and _o7243.Reward >= _o7237["Min_Tree_Reward"]:GetValue() then
              local _o7244 = AdoptMeLibrary:GiveWrappedGift(_o7243, _o7242[1].Unique)
              if _o7244 > 0 then
                Utility:Notify(false, ("Gave a present to %s for %d gingerbread."):format(_o7243.Player.Name, _o7244))
              end
              task.wait(_o7237["Gift_Delay"]:GetValue())
            end
          end
        end
        task.wait(_o7237["Gift_Giving_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7235]:CheckBox({Name = "Buy Big Presents", Default = true, Callback = function(_o7245)
  end}, "WriteHere")
  Sections[_o7235]:Slider({Name = "Gift Giving Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 10, Callback = function(_o7246)
  end}, "WriteHere")
  Sections[_o7235]:Slider({Name = "Gift Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 2, Callback = function(_o7247)
  end}, "WriteHere")
  Sections[_o7235]:Slider({Name = "Present Bucks Floor", DisplayMethod = "Round", Minimum = 0, Maximum = 10000, Default = 500, Callback = function(_o7248)
  end}, "WriteHere")
  Sections[_o7235]:Slider({Name = "Min Tree Reward", DisplayMethod = "Round", Minimum = 500, Maximum = 3000, Default = 500, Callback = function(_o7249)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Gingerbread Farm.lua"] = function(...)
  local _o7250 = "Gingerbread Farm"
  Sections[_o7250]:Toggle({Name = "Enable Auto Gingerbread Farm", KeybindEnabled = true, Default = false, Callback = function(_o7251)
    if not _o7251 then
      Utility:KillMaidInstance("AutoGingerbreadFarm")
      Utility:KillMaidInstance("GingerbreadBusy")
      return
    end
    Maid.AutoGingerbreadFarm = task.spawn(function()
      local _o7252 = 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Gingerbread_Farm"].State do
        local _o7253 = NonomyLibrary:ReturnFeatures()
        local _o7254 = _o7253["Enable_Auto_Mistletoe_Mimics"].State and (AdoptMeLibrary:IsInMimics() or AdoptMeLibrary:IsMimicsJoinOpen(_o7253["Join_Lead_Time"]:GetValue() + 60))
        if not _o7254 and not (_o7253["Enable_Auto_Pet_Moments"].State and AdoptMeLibrary:GetPetMomentScene()) and not AdoptMeLibrary:IsMainMenuOpen() and AdoptMeLibrary:GetData() and not Maid.PetFarmBusy then
          Maid.GingerbreadBusy = true
          pcall(function()
            local _o7255, _o7256 = AdoptMeLibrary:GetAdventDay()
            if AdoptMeLibrary:GetLocation() ~= "MainMap" then
              AdoptMeLibrary:EnterMainMap()
              task.wait(2)
            end
            if _o7253["Claim_Advent_Calendar"].State and _o7255 and _o7255 <= 25 and not _o7256 then
              AdoptMeLibrary:ClaimAdvent(_o7255)
              task.wait(_o7253["Pickup_Delay"]:GetValue())
            end
            if _o7253["Finish_Race_Once"].State and AdoptMeLibrary:GetRaceStage() == "first_time" and AdoptMeLibrary:StartSkating(10) then
              local _o7257 = AdoptMeLibrary:GetRaceGates()
              if #_o7257 > 0 then
                AdoptMeLibrary:StartRace()
                task.wait(1)
                for _o7258, _o7259 in ipairs(_o7257) do
                  if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Gingerbread_Farm"].State then
                    break
                  end
                  task.wait(_o7258 == 1 and 0.29999999999999999 or (_o7259.Position - _o7257[_o7258 - 1].Position).Magnitude / _o7253["Race_Speed"]:GetValue())
                  AdoptMeLibrary:PlaceCharacter(_o7259.CFrame)
                end
                task.wait(3)
              end
            end
            if AdoptMeLibrary:GetRaceStage() == "after_first_completion" then
              AdoptMeLibrary:RedeemRace()
              task.wait(2)
            end
            local _o7260 = AdoptMeLibrary:GetGingerbreadMarkers()
            if #_o7260 > 0 and os.clock() > _o7252 and AdoptMeLibrary:StartSkating(10) then
              local _o7261, _o7262 = AdoptMeLibrary:GetPilePending(AdoptMeLibrary.SkatingPile), 0
              for _o7263, _o7264 in ipairs(_o7260) do
                if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Gingerbread_Farm"].State or _o7263 > _o7253["Pickups_Per_Pass"]:GetValue() then
                  break
                end
                if _o7263 % 10 == 0 and not AdoptMeLibrary:IsSkating() and not AdoptMeLibrary:StartSkating(10) then
                  break
                end
                AdoptMeLibrary:TeleportCharacter(_o7264.Position)
                _o7262 = _o7262 + 1
                task.wait(_o7253["Pickup_Delay"]:GetValue())
              end
              if _o7262 >= 5 and AdoptMeLibrary:GetPilePending(AdoptMeLibrary.SkatingPile) <= _o7261 then
                _o7252 = os.clock() + _o7253["Cap_Retry_Minutes"]:GetValue() * 60
                Utility:Notify(false, "Daily skating gingerbread cap reached, pausing pickups.")
              end
            end
            if AdoptMeLibrary:GetPilePending(AdoptMeLibrary.SkatingPile) > 0 and AdoptMeLibrary:GetLocation() == "MainMap" then
              AdoptMeLibrary:ClaimPile(AdoptMeLibrary.SkatingPile)
            end
          end)
          Utility:KillMaidInstance("GingerbreadBusy")
        end
        task.wait(_o7253["Gingerbread_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7250]:CheckBox({Name = "Claim Advent Calendar", Default = true, Callback = function(_o7265)
  end}, "WriteHere")
  Sections[_o7250]:CheckBox({Name = "Finish Race Once", Default = true, Callback = function(_o7266)
  end}, "WriteHere")
  Sections[_o7250]:Slider({Name = "Gingerbread Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 5, Callback = function(_o7267)
  end}, "WriteHere")
  Sections[_o7250]:Slider({Name = "Pickup Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 1.2, Callback = function(_o7268)
  end}, "WriteHere")
  Sections[_o7250]:Slider({Name = "Pickups Per Pass", DisplayMethod = "Round", Minimum = 1, Maximum = 160, Default = 40, Callback = function(_o7269)
  end}, "WriteHere")
  Sections[_o7250]:Slider({Name = "Cap Retry Minutes", DisplayMethod = "Round", Minimum = 1, Maximum = 240, Default = 30, Callback = function(_o7270)
  end}, "WriteHere")
  Sections[_o7250]:Slider({Name = "Race Speed", DisplayMethod = "Round", Minimum = 10, Maximum = 50, Default = 40, Callback = function(_o7271)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Item Unlocker.lua"] = function(...)
  local _o7272 = "Item Unlocker"
  Sections[_o7272]:Toggle({Name = "Enable Item Unlocker", KeybindEnabled = true, Default = false, Callback = function(_o7273)
    if not _o7273 then
      Utility:KillMaidInstance("ItemUnlocker")
      Utility:KillMaidInstance("ItemUnlockerRestore")
      return
    end
    Maid.ItemUnlocker = task.spawn(function()
      local _o7274, _o7275, _o7276, _o7277, _o7278, _o7279, _o7280 = NonomyLibrary:ReturnFeatures(), AdoptMeLibrary:Load("ClientData"), AdoptMeLibrary:Load("RouterClient"), AdoptMeLibrary:Load("ClientToolManager"), Utility:GetPlayer().Name, {}, {}
      for _o7281, _o7282 in pairs(_o7274["Item_Categories"]:GetOptions()) do
        if _o7282 then
          table.insert(_o7279, AdoptMeLibrary.Categories[_o7281])
        end
      end
      for _o7283, _o7284 in pairs(_o7274["Item_Rarities"]:GetOptions()) do
        if _o7284 then
          _o7280[AdoptMeLibrary.Rarities[_o7283]] = true
        end
      end
      local _o7285, _o7286, _o7287, _o7288, _o7289, _o7290 = AdoptMeLibrary:GetPetProperties(_o7274["Pet_Age"]:GetValue(), _o7274["Pet_Variant"]:GetSelected(), _o7274["Pet_Abilities"]:GetOptions()), _o7274["Skip_Owned_Items"].State and AdoptMeLibrary:GetOwnedKinds(_o7275.get_data()[_o7278].inventory) or {}, {}, {}, {}, {}
      for _o7291, _o7292 in ipairs(AdoptMeLibrary:GetCatalog(_o7279, _o7280, _o7274["Name_Filter"]:GetInput(), _o7274["Include_Eggs"].State)) do
        if not _o7286[_o7292.kind] then
          for _o7293 = 1, _o7274["Copies_Per_Item"]:GetValue() do
            local _o7294 = AdoptMeLibrary:BuildFakeItem(_o7292, _o7292.category == "pets" and _o7285 or nil)
            _o7288[_o7294.unique] = _o7294
            table.insert(_o7287, _o7294)
          end
        end
      end
      Maid.ItemUnlockerRestore = function()
        Utility:HookField(_o7276, "get", "ItemUnlocker", nil)
        Utility:HookField(_o7277, "equip", "ItemUnlocker", nil)
        Utility:HookField(_o7277, "unequip", "ItemUnlocker", nil)
        for _o7295, _o7296 in pairs(_o7289) do
          _o7289[_o7295] = nil
          AdoptMeLibrary:RemoveLocalPet(_o7296.Entity, _o7296.Model)
        end
        AdoptMeLibrary:RunAsGame(_o7275.rollback_prediction, "inventory")
      end
      Utility:HookField(_o7276, "get", "ItemUnlocker", function(_o7297, _o7298, ...)
        local _o7299 = _o7297(_o7298, ...)
        if typeof(_o7299) ~= "Instance" or not (_o7299:IsA("RemoteFunction") or _o7299:IsA("RemoteEvent")) then
          return _o7299
        end
        _o7290[_o7299] = _o7290[_o7299] or AdoptMeLibrary:CreateGuardedRemote(_o7299, _o7288)
        return _o7290[_o7299]
      end)
      Utility:HookField(_o7277, "unequip", "ItemUnlocker", function(_o7300, _o7301, _o7302)
        local _o7303 = type(_o7301) == "table" and _o7289[_o7301.unique]
        if not _o7303 then
          return _o7300(_o7301, _o7302)
        end
        _o7289[_o7301.unique] = nil
        AdoptMeLibrary:RemoveLocalPet(_o7303.Entity, _o7303.Model)
        return true
      end)
      Utility:HookField(_o7277, "equip", "ItemUnlocker", function(_o7304, _o7305, _o7306)
        local _o7307 = type(_o7305) == "table" and _o7288[_o7305.unique]
        if not _o7307 then
          return _o7304(_o7305, _o7306)
        end
        local _o7308 = _o7289[_o7307.unique]
        if _o7308 then
          _o7289[_o7307.unique] = nil
          AdoptMeLibrary:RemoveLocalPet(_o7308.Entity, _o7308.Model)
          return true
        end
        _o7289[_o7307.unique] = {}
        task.spawn(function()
          local _o7309, _o7310, _o7311 = _o7307.properties, nil, nil
          if _o7307.category == "pets" then
            _o7310, _o7311 = AdoptMeLibrary:SpawnLocalPet(_o7307.kind, {Neon = _o7309.neon, MegaNeon = _o7309.mega_neon, Age = _o7309.age})
            if _o7311 then
              AdoptMeLibrary:FollowCharacter(_o7311, 4)
            end
          else
            _o7310 = AdoptMeLibrary:CreateHeldModel(_o7307.kind, _o7307.category)
          end
          if _o7289[_o7307.unique] and _o7310 then
            _o7289[_o7307.unique] = {Model = _o7310, Entity = _o7311}
          else
            _o7289[_o7307.unique] = nil
            AdoptMeLibrary:RemoveLocalPet(_o7311, _o7310)
          end
        end)
        return true
      end)
      Utility:Notify(false, "Unlocked " .. #_o7287 .. " items. Open your Backpack to use them.")
      local _o7312, _o7313
      while NonomyLibrary:ReturnFeatures()["Enable_Item_Unlocker"].State do
        local _o7314 = _o7275.get_data()[_o7278].inventory
        if _o7314 ~= _o7312 or _o7275.get("inventory") ~= _o7313 then
          _o7312 = _o7314
          _o7313 = AdoptMeLibrary:MergeInventory(_o7314, _o7287)
          AdoptMeLibrary:RunAsGame(_o7275.predict, "inventory", _o7313)
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o7272]:CheckBox({Name = "Skip Owned Items", Default = false, Callback = function(_o7315)
  end}, "WriteHere")
  Sections[_o7272]:CheckBox({Name = "Include Eggs", Default = true, Callback = function(_o7316)
  end}, "WriteHere")
  Sections[_o7272]:Slider({Name = "Copies Per Item", DisplayMethod = "Round", Minimum = 1, Maximum = 10, Default = 1, Callback = function(_o7317)
  end}, "WriteHere")
  Sections[_o7272]:Dropdown({Name = "Item Categories", Search = false, Multi = true, Required = true, Options = AdoptMeLibrary.CategoryOrder, Default = AdoptMeLibrary.CategoryOrder, Callback = function(_o7318)
  end}, "WriteHere")
  Sections[_o7272]:Dropdown({Name = "Item Rarities", Search = false, Multi = true, Required = true, Options = AdoptMeLibrary.RarityOrder, Default = AdoptMeLibrary.RarityOrder, Callback = function(_o7319)
  end}, "WriteHere")
  Sections[_o7272]:Input({Name = "Name Filter", Placeholder = "Shadow Dragon, Frost", AcceptedCharacters = "All", Callback = function(_o7320)
  end}, "WriteHere")
  Sections[_o7272]:Divider()
  Sections[_o7272]:Slider({Name = "Pet Age", DisplayMethod = "Round", Minimum = 1, Maximum = 6, Default = 6, Callback = function(_o7321)
  end}, "WriteHere")
  Sections[_o7272]:Dropdown({Name = "Pet Variant", Search = false, Multi = false, Required = true, Options = {"Normal", "Neon", "Mega Neon"}, Default = 3, Callback = function(_o7322)
  end}, "WriteHere")
  Sections[_o7272]:Dropdown({Name = "Pet Abilities", Search = false, Multi = true, Required = false, Options = {"Flyable", "Rideable"}, Default = {"Flyable", "Rideable"}, Callback = function(_o7323)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Job Farm.lua"] = function(...)
  local _o7324 = "Job Farm"
  Sections[_o7324]:Toggle({Name = "Enable Auto Job Farm", KeybindEnabled = true, Default = false, Callback = function(_o7325)
    if not _o7325 then
      Utility:KillMaidInstance("AutoJobFarm")
      return
    end
    Maid.AutoJobFarm = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Job_Farm"].State do
        local _o7326 = NonomyLibrary:ReturnFeatures()
        local _o7327, _o7328, _o7329 = _o7326["Job_Role"]:GetSelected(), AdoptMeLibrary:GetJobs()
        local _o7330 = _o7329[_o7327]
        if AdoptMeLibrary:IsMainMenuOpen() then
          AdoptMeLibrary:PressPlay()
          task.wait(5)
        elseif _o7330 and AdoptMeLibrary:IsJobShiftOpen() and not AdoptMeLibrary:IsTeleporting() then
          if AdoptMeLibrary:GetLocation() ~= _o7330.Destination then
            AdoptMeLibrary:EnterInterior(_o7330.Destination)
            task.wait(2)
          end
          if AdoptMeLibrary:GetLocation() == _o7330.Destination and not AdoptMeLibrary:HasRole(_o7330) then
            local _o7331 = AdoptMeLibrary:FindRolePicker(_o7327)
            if _o7331 then
              AdoptMeLibrary:UseInteraction(_o7331)
              task.wait(2 + math.random())
            end
          end
        end
        task.wait(_o7326["Job_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7324]:Slider({Name = "Job Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 5, Callback = function(_o7332)
  end}, "WriteHere")
  Sections[_o7324]:Dropdown({Name = "Job Role", Search = false, Multi = false, Required = true, Options = (AdoptMeLibrary:GetJobs()), Default = 1, Callback = function(_o7333)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Mistletoe Mimics.lua"] = function(...)
  local _o7334 = "Mistletoe Mimics"
  Sections[_o7334]:Toggle({Name = "Enable Auto Mistletoe Mimics", KeybindEnabled = true, Default = false, Callback = function(_o7335)
    if not _o7335 then
      Utility:KillMaidInstance("AutoMistletoeMimics")
      return
    end
    Maid.AutoMistletoeMimics = task.spawn(function()
      local _o7336, _o7337 = {}, nil
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Mistletoe_Mimics"].State do
        local _o7338 = NonomyLibrary:ReturnFeatures()
        if AdoptMeLibrary:IsInMimics() then
          local _o7339, _o7340 = AdoptMeLibrary:GetMimicsState()
          if _o7339 and _o7340 and _o7339.phase == "Hiding" and _o7340.role == "Prop" and _o7338["Hide_Far_Away"].State and _o7337 ~= _o7339.round_id then
            _o7337 = _o7339.round_id
            AdoptMeLibrary:HideInMimics(_o7340.form_id, _o7338["Hide_Distance"]:GetValue())
          elseif _o7339 and _o7340 and _o7339.phase == "Seeking" then
            if _o7340.role == "Prop" and _o7338["Panic_Near_Seekers"].State and Services.Workspace:GetServerTimeNow() >= (_o7340.panic_ready_at or 0) and AdoptMeLibrary:GetNearestSeekerDistance() < _o7338["Panic_Distance"]:GetValue() then
              AdoptMeLibrary:PanicMimics()
            elseif _o7340.role == "Seeker" and _o7338["Auto_Seek"].State then
              local _o7341 = AdoptMeLibrary:GetMimicsTargets(_o7336)[1]
              if _o7341 then
                local _o7342 = _o7340.finds or 0
                AdoptMeLibrary:SwingAt(_o7341.Model)
                task.wait(_o7338["Swing_Delay"]:GetValue())
                local _o7343, _o7344 = AdoptMeLibrary:GetMimicsState()
                if not _o7344 or (_o7344.finds or 0) <= _o7342 then
                  _o7336[_o7341.Key] = os.clock() + 4
                end
              end
            end
          end
        elseif AdoptMeLibrary:HideApp("MinigameRewardsApp") then
          task.wait(_o7338["Mimics_Interval"]:GetValue())
        elseif not AdoptMeLibrary:IsMainMenuOpen() and AdoptMeLibrary:GetData() and AdoptMeLibrary:IsMimicsJoinOpen(_o7338["Join_Lead_Time"]:GetValue()) then
          table.clear(_o7336)
          AdoptMeLibrary:GoToMimicsJoin()
        end
        task.wait(_o7338["Mimics_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7334]:CheckBox({Name = "Auto Seek", Default = true, Callback = function(_o7345)
  end}, "WriteHere")
  Sections[_o7334]:CheckBox({Name = "Hide Far Away", Default = true, Callback = function(_o7346)
  end}, "WriteHere")
  Sections[_o7334]:CheckBox({Name = "Panic Near Seekers", Default = true, Callback = function(_o7347)
  end}, "WriteHere")
  Sections[_o7334]:Slider({Name = "Mimics Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.29999999999999999, Callback = function(_o7348)
  end}, "WriteHere")
  Sections[_o7334]:Slider({Name = "Swing Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 1.3, Callback = function(_o7349)
  end}, "WriteHere")
  Sections[_o7334]:Slider({Name = "Panic Distance", DisplayMethod = "Round", Minimum = 4, Maximum = 40, Default = 12, Callback = function(_o7350)
  end}, "WriteHere")
  Sections[_o7334]:Slider({Name = "Hide Distance", DisplayMethod = "Round", Minimum = 0, Maximum = 200, Default = 60, Callback = function(_o7351)
  end}, "WriteHere")
  Sections[_o7334]:Slider({Name = "Join Lead Time", DisplayMethod = "Round", Minimum = 5, Maximum = 300, Default = 30, Callback = function(_o7352)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Neon Fusion.lua"] = function(...)
  local _o7353 = "Neon Fusion"
  Sections[_o7353]:Toggle({Name = "Enable Auto Neon Fusion", KeybindEnabled = true, Default = false, Callback = function(_o7354)
    if not _o7354 then
      Utility:KillMaidInstance("AutoNeonFusion")
      return
    end
    Maid.AutoNeonFusion = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Neon_Fusion"].State do
        local _o7355 = NonomyLibrary:ReturnFeatures()
        local _o7356 = AdoptMeLibrary:GetFusionGroups(_o7355["Make_Mega_Neons"].State, _o7355["Never_Fuse"]:GetOptions())
        if #_o7356 > 0 and not AdoptMeLibrary:IsMainMenuOpen() and not AdoptMeLibrary:IsTeleporting() then
          local _o7357 = AdoptMeLibrary:GetEquippedUniques()
          for _o7358, _o7359 in ipairs(_o7356[1].Uniques) do
            if _o7357[_o7359] then
              AdoptMeLibrary:UnequipItem(_o7359)
              task.wait(0.5)
            end
          end
          if AdoptMeLibrary:GetLocation() == "Cave" or AdoptMeLibrary:EnterInterior("Cave") then
            task.wait(2 + math.random())
            AdoptMeLibrary:FusePets(_o7356[1].Uniques)
            Utility:Notify(false, "Fused 4 pets into a " .. (_o7356[1].Key:find("|neon") and "Mega Neon" or "Neon") .. ".")
            task.wait(8)
          end
        end
        task.wait(_o7355["Fusion_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7353]:CheckBox({Name = "Make Mega Neons", Default = true, Callback = function(_o7360)
  end}, "WriteHere")
  Sections[_o7353]:Slider({Name = "Fusion Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 120, Default = 20, Callback = function(_o7361)
  end}, "WriteHere")
  Sections[_o7353]:Dropdown({Name = "Never Fuse", Search = true, Multi = true, Required = false, Options = (AdoptMeLibrary:GetPetNames()), Default = {}, Callback = function(_o7362)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Pet Appearance.lua"] = function(...)
  local _o7363 = "Pet Appearance"
  Sections[_o7363]:Toggle({Name = "Enable Pet Appearance", KeybindEnabled = true, Default = false, Callback = function(_o7364)
    if not _o7364 then
      Utility:KillMaidInstance("PetAppearance")
      Utility:KillMaidInstance("PetAppearanceRestore")
      return
    end
    Maid.PetAppearance = task.spawn(function()
      local _o7365, _o7366, _o7367 = {}, AdoptMeLibrary:GetDatabaseNames("PetEyesDB")
      Maid.PetAppearanceRestore = function()
        for _o7368, _o7369 in pairs(_o7365) do
          if _o7368.base.char.Parent then
            AdoptMeLibrary:RestoreAppearance(_o7369.Appearance)
            AdoptMeLibrary:SetMegaNeon(_o7368, false)
            AdoptMeLibrary:SetPetTransparency(_o7368.base.char, 0)
            AdoptMeLibrary:SetCosmeticModifiers(_o7368, "Appearance", nil)
            if _o7369.AppliedScale then
              AdoptMeLibrary:SetPetScale(_o7368.base.char, _o7369.Scale)
            end
          end
        end
        table.clear(_o7365)
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Pet_Appearance"].State do
        local _o7370 = NonomyLibrary:ReturnFeatures()
        local _o7371, _o7372, _o7373, _o7374, _o7375 = _o7370["Appearance_Variant"]:GetSelected(), _o7370["Pet_Eyes"]:GetSelected(), _o7370["Pet_Scale"]:GetValue(), _o7370["Pet_Transparency"]:GetValue() / 100, _o7370["Rainbow_Neon"].State and Color3.fromHSV(os.clock() * _o7370["Rainbow_Speed"]:GetValue() / 10 % 1, 0.80000000000000004, 1) or _o7370["Use_Custom_Color"].State and _o7370["Neon_Color"].Color or nil
        local _o7376 = _o7372 and _o7367[_o7372]
        for _o7377, _o7378 in pairs(_o7365) do
          if not _o7377.base.char.Parent then
            _o7365[_o7377] = nil
          end
        end
        for _o7379, _o7380 in ipairs(AdoptMeLibrary:GetCosmeticTargets(_o7370["Apply_To_Owned_Pets"].State, _o7370["Apply_To_Spawned_Pets"].State)) do
          local _o7381 = _o7365[_o7380]
          if not _o7381 then
            _o7381 = {Appearance = AdoptMeLibrary:CaptureAppearance(_o7380.base.char), Scale = AdoptMeLibrary:GetPetScale(_o7380.base.char)}
            _o7365[_o7380] = _o7381
          end
          if _o7381.Variant ~= _o7371 then
            AdoptMeLibrary:RestoreAppearance(_o7381.Appearance)
            AdoptMeLibrary:SetMegaNeon(_o7380, _o7371 == "Mega Neon")
            _o7381.Variant = _o7371
          end
          if _o7371 == "Neon" then
            AdoptMeLibrary:ApplyNeon(_o7380, _o7375)
          end
          if _o7381.AppliedScale ~= _o7373 then
            _o7381.AppliedScale = _o7373
            AdoptMeLibrary:SetPetScale(_o7380.base.char, _o7381.Scale * _o7373)
          end
          if _o7381.Eyes ~= _o7376 then
            _o7381.Eyes = _o7376
            AdoptMeLibrary:SetCosmeticModifiers(_o7380, "Appearance", _o7376 and {eyes_id = _o7376} or nil)
          end
          AdoptMeLibrary:SetPetTransparency(_o7380.base.char, _o7374)
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o7363]:CheckBox({Name = "Apply To Owned Pets", Default = true, Callback = function(_o7382)
  end}, "WriteHere")
  Sections[_o7363]:CheckBox({Name = "Apply To Spawned Pets", Default = true, Callback = function(_o7383)
  end}, "WriteHere")
  Sections[_o7363]:Slider({Name = "Pet Scale", DisplayMethod = "Tenths", Minimum = 0.29999999999999999, Maximum = 5, Default = 1, Callback = function(_o7384)
  end}, "WriteHere")
  Sections[_o7363]:Slider({Name = "Pet Transparency", DisplayMethod = "Percent", Minimum = 0, Maximum = 95, Default = 0, Callback = function(_o7385)
  end}, "WriteHere")
  Sections[_o7363]:Dropdown({Name = "Pet Eyes", Search = true, Multi = false, Required = false, Options = (AdoptMeLibrary:GetDatabaseNames("PetEyesDB")), Default = {}, Callback = function(_o7386)
  end}, "WriteHere")
  Sections[_o7363]:Divider()
  Sections[_o7363]:CheckBox({Name = "Use Custom Color", Default = false, Callback = function(_o7387)
  end}, "WriteHere")
  Sections[_o7363]:CheckBox({Name = "Rainbow Neon", Default = false, Callback = function(_o7388)
  end}, "WriteHere")
  Sections[_o7363]:Slider({Name = "Rainbow Speed", DisplayMethod = "Round", Minimum = 1, Maximum = 20, Default = 5, Callback = function(_o7389)
  end}, "WriteHere")
  Sections[_o7363]:Dropdown({Name = "Appearance Variant", Search = false, Multi = false, Required = true, Options = {"Original", "Neon", "Mega Neon"}, Default = 2, Callback = function(_o7390)
  end}, "WriteHere")
  Sections[_o7363]:ColorPicker({Name = "Neon Color", Default = Color3.fromRGB(124, 233, 255), Callback = function(_o7391)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Pet Effects.lua"] = function(...)
  local _o7392 = "Pet Effects"
  Sections[_o7392]:Toggle({Name = "Enable Pet Effects", KeybindEnabled = true, Default = false, Callback = function(_o7393)
    if not _o7393 then
      Utility:KillMaidInstance("PetEffects")
      Utility:KillMaidInstance("PetEffectsRestore")
      return
    end
    Maid.PetEffects = task.spawn(function()
      local _o7394, _o7395, _o7396, _o7397 = {}, 0, AdoptMeLibrary:GetDatabaseNames("PetVisualEffectsDB")
      Maid.PetEffectsRestore = function()
        for _o7398 in pairs(_o7394) do
          if _o7398.base.char.Parent then
            AdoptMeLibrary:SetCosmeticModifiers(_o7398, "Effects", nil)
          end
        end
        table.clear(_o7394)
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Pet_Effects"].State do
        local _o7399, _o7400, _o7401 = NonomyLibrary:ReturnFeatures(), {}, {}
        for _o7402, _o7403 in pairs(_o7399["Visual_Effects"]:GetOptions()) do
          if _o7403 and _o7397[_o7402] then
            table.insert(_o7400, _o7397[_o7402])
          end
        end
        for _o7404, _o7405 in pairs(_o7399["Pet_Tricks"]:GetOptions()) do
          if _o7405 then
            table.insert(_o7401, AdoptMeLibrary.Tricks[_o7404])
          end
        end
        table.sort(_o7400)
        local _o7406 = AdoptMeLibrary:GetPotionModifiers(_o7399["Potion_Effects"]:GetOptions())
        _o7406.effects = _o7400
        local _o7407, _o7408 = table.concat(_o7400, ",") .. "|" .. tostring(_o7406.eyes_id) .. "|" .. tostring(_o7406.walkspeed) .. "|" .. tostring(_o7406.jump_height), #_o7401 > 0 and os.clock() - _o7395 >= _o7399["Trick_Interval"]:GetValue()
        if _o7408 then
          _o7395 = os.clock()
        end
        for _o7409 in pairs(_o7394) do
          if not _o7409.base.char.Parent then
            _o7394[_o7409] = nil
          end
        end
        for _o7410, _o7411 in ipairs(AdoptMeLibrary:GetCosmeticTargets(_o7399["Effects_On_Owned_Pets"].State, _o7399["Effects_On_Spawned_Pets"].State)) do
          if _o7394[_o7411] ~= _o7407 then
            _o7394[_o7411] = _o7407
            AdoptMeLibrary:SetCosmeticModifiers(_o7411, "Effects", _o7406)
          end
          if _o7408 then
            AdoptMeLibrary:StagePerformance(_o7411, _o7401[math.random(1, #_o7401)])
          end
        end
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o7392]:CheckBox({Name = "Effects On Owned Pets", Default = true, Callback = function(_o7412)
  end}, "WriteHere")
  Sections[_o7392]:CheckBox({Name = "Effects On Spawned Pets", Default = true, Callback = function(_o7413)
  end}, "WriteHere")
  Sections[_o7392]:Dropdown({Name = "Visual Effects", Search = true, Multi = true, Required = false, Options = (AdoptMeLibrary:GetDatabaseNames("PetVisualEffectsDB")), Default = {}, Callback = function(_o7414)
  end}, "WriteHere")
  Sections[_o7392]:Dropdown({Name = "Potion Effects", Search = false, Multi = true, Required = false, Options = AdoptMeLibrary.PotionOrder, Default = {}, Callback = function(_o7415)
  end}, "WriteHere")
  Sections[_o7392]:Divider()
  Sections[_o7392]:Slider({Name = "Trick Interval", DisplayMethod = "Tenths", Minimum = 1, Maximum = 30, Default = 6, Callback = function(_o7416)
  end}, "WriteHere")
  Sections[_o7392]:Dropdown({Name = "Pet Tricks", Search = false, Multi = true, Required = false, Options = AdoptMeLibrary.TrickOrder, Default = {}, Callback = function(_o7417)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Pet Farm.lua"] = function(...)
  local _o7418 = "Pet Farm"
  Sections[_o7418]:Toggle({Name = "Enable Auto Pet Farm", KeybindEnabled = true, Default = false, Callback = function(_o7419)
    if not _o7419 then
      Utility:KillMaidInstance("AutoPetFarm")
      Utility:KillMaidInstance("PetFarmBusy")
      return
    end
    Maid.AutoPetFarm = task.spawn(function()
      local _o7420, _o7421, _o7422 = {}, math.huge, {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Pet_Farm"].State do
        pcall(function()
          local _o7423 = NonomyLibrary:ReturnFeatures()
          local _o7424, _o7425 = _o7423["Fast_Mode"].State, AdoptMeLibrary:GetSelectedKeys(_o7423["Skip_Needs"]:GetOptions(), AdoptMeLibrary.AilmentNames)
          for _o7426, _o7427 in pairs(_o7420) do
            if os.clock() > _o7427 then
              _o7420[_o7426] = nil
            end
          end
          if AdoptMeLibrary:IsMainMenuOpen() then
            AdoptMeLibrary:PressPlay()
            task.wait(5)
          elseif _o7423["Close_Popups"].State and AdoptMeLibrary:DismissDialog() then
            task.wait(1)
          elseif _o7423["Enable_Auto_Job_Farm"].State and AdoptMeLibrary:IsJobShiftOpen() then
            task.wait(3)
          elseif _o7423["Enable_Auto_Pet_Moments"].State and AdoptMeLibrary:GetPetMomentScene() or _o7423["Enable_Auto_Mistletoe_Mimics"].State and (AdoptMeLibrary:IsInMimics() or AdoptMeLibrary:IsMimicsJoinOpen(_o7423["Join_Lead_Time"]:GetValue() + 60)) then
            task.wait(3)
          elseif Maid.GingerbreadBusy then
            task.wait(1)
          elseif not AdoptMeLibrary:IsTeleporting() and not Maid.GingerbreadBusy then
            Maid.PetFarmBusy = true
            AdoptMeLibrary:ReleaseFocus()
            local _o7428, _o7429, _o7430, _o7431 = _o7423["Farm_Baby_Needs"].State, AdoptMeLibrary:GetFarmCandidates(_o7423["Farm_Mode"]:GetSelected(), _o7423["Pets_To_Farm"]:GetOptions()), false, false
            _o7421 = AdoptMeLibrary:EquipFarmPets(_o7429, _o7423["Pets_At_Once"]:GetValue(), _o7421)
            for _o7432, _o7433 in ipairs(AdoptMeLibrary:GetEquippedWrappers()) do
              local _o7434 = AdoptMeLibrary:PickAilment(_o7433, _o7425, _o7420)
              if _o7434 and AdoptMeLibrary.AilmentRoutes[_o7434.Kind].Type == "Interaction" then
                _o7431 = true
              end
            end
            if _o7428 and not _o7431 and AdoptMeLibrary:GetData().team ~= "Babies" then
              AdoptMeLibrary:ChooseTeam("Babies")
              task.wait(3)
            end
            local _o7435, _o7436 = AdoptMeLibrary:GetEquippedWrappers(), _o7428 and AdoptMeLibrary:GetBabyWrapper()
            if _o7436 then
              table.insert(_o7435, _o7436)
            end
            for _o7437, _o7438 in ipairs(_o7435) do
              if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Pet_Farm"].State then
                break
              end
              local _o7439 = _o7438.pet_unique and AdoptMeLibrary:GetPets()[_o7438.pet_unique]
              local _o7440 = _o7439 and AdoptMeLibrary:GetPetEntry(_o7439.kind)
              if _o7423["Use_XP_Potions"].State and _o7440 and not _o7440.is_egg and _o7439.properties.age < 6 and os.clock() - (_o7422[_o7438.pet_unique] or -math.huge) > _o7423["Potion_Interval"]:GetValue() * 60 then
                local _o7441 = AdoptMeLibrary:FindOwnedFood(AdoptMeLibrary:GetSelectedKeys(_o7423["Potions_To_Use"]:GetOptions(), AdoptMeLibrary.XpPotions))
                if _o7441 then
                  _o7422[_o7438.pet_unique] = os.clock()
                  AdoptMeLibrary:FeedPotion(_o7438, _o7441)
                  task.wait(4)
                end
              end
              local _o7442 = AdoptMeLibrary:PickAilment(_o7438, _o7425, _o7420)
              if _o7442 then
                local _o7443, _o7444, _o7445, _o7446 = AdoptMeLibrary.AilmentRoutes[_o7442.Kind], false, false
                if _o7438.pet_unique and _o7443.Type == "Interaction" and AdoptMeLibrary:GetData().team == "Babies" then
                  AdoptMeLibrary:ChooseTeam("Parents")
                  task.wait(3)
                end
                if _o7443.Type == "Toy" then
                  local _o7447, _o7448 = AdoptMeLibrary:FindThrowableToy(), os.clock() + 60
                  while _o7447 and NonomyLibrary:ReturnFeatures()["Enable_Auto_Pet_Farm"].State and os.clock() < _o7448 and AdoptMeLibrary:HasAilment(_o7438, _o7442.Key) do
                    AdoptMeLibrary:ThrowToy(_o7447, _o7438)
                    _o7444 = true
                    task.wait(_o7424 and 4 or 6)
                  end
                else
                  _o7444, _o7445, _o7446 = AdoptMeLibrary:StartAilment(_o7438, _o7442, _o7425)
                end
                if _o7444 then
                  local _o7449, _o7450 = os.clock() + _o7423["Need_Timeout"]:GetValue(), Utility:GetCharacter()
                  local _o7451, _o7452 = _o7450 and _o7450:FindFirstChild("HumanoidRootPart") and _o7450.HumanoidRootPart.CFrame, true
                  while NonomyLibrary:ReturnFeatures()["Enable_Auto_Pet_Farm"].State and os.clock() < _o7449 and AdoptMeLibrary:HasAilment(_o7438, _o7442.Key) do
                    if _o7445 and _o7451 then
                      AdoptMeLibrary:WalkStep(_o7451, _o7452)
                      _o7452 = not _o7452
                    elseif _o7446 and AdoptMeLibrary:GetData().inventory.food[_o7446.unique] then
                      AdoptMeLibrary:EatFood(_o7446)
                    end
                    task.wait(_o7445 and 0.80000000000000004 or 1)
                  end
                  _o7430 = true
                end
                if AdoptMeLibrary:HasAilment(_o7438, _o7442.Key) then
                  _o7420[AdoptMeLibrary:GetTargetId(_o7438) .. _o7442.Key] = os.clock() + _o7423["Skip_Failed_Need_For"]:GetValue() * 60
                end
                task.wait(_o7424 and 0.29999999999999999 or _o7423["Need_Delay"]:GetValue() + math.random() * 2)
              end
            end
            Utility:KillMaidInstance("PetFarmBusy")
            if not _o7430 then
              task.wait(_o7424 and 1 or _o7423["Pet_Farm_Interval"]:GetValue())
            end
          end
        end)
        Utility:KillMaidInstance("PetFarmBusy")
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o7418]:CheckBox({Name = "Fast Mode", Default = false, Callback = function(_o7453)
  end}, "WriteHere")
  Sections[_o7418]:CheckBox({Name = "Close Popups", Default = true, Callback = function(_o7454)
  end}, "WriteHere")
  Sections[_o7418]:CheckBox({Name = "Farm Baby Needs", Default = false, Callback = function(_o7455)
  end}, "WriteHere")
  Sections[_o7418]:CheckBox({Name = "Use XP Potions", Default = false, Callback = function(_o7456)
  end}, "WriteHere")
  Sections[_o7418]:Slider({Name = "Pets At Once", DisplayMethod = "Round", Minimum = 1, Maximum = 4, Default = 1, Callback = function(_o7457)
  end}, "WriteHere")
  Sections[_o7418]:Slider({Name = "Pet Farm Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 3, Callback = function(_o7458)
  end}, "WriteHere")
  Sections[_o7418]:Slider({Name = "Need Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1.5, Callback = function(_o7459)
  end}, "WriteHere")
  Sections[_o7418]:Slider({Name = "Need Timeout", DisplayMethod = "Round", Minimum = 30, Maximum = 300, Default = 90, Callback = function(_o7460)
  end}, "WriteHere")
  Sections[_o7418]:Slider({Name = "Skip Failed Need For", DisplayMethod = "Round", Minimum = 1, Maximum = 30, Default = 5, Callback = function(_o7461)
  end}, "WriteHere")
  Sections[_o7418]:Slider({Name = "Potion Interval", DisplayMethod = "Round", Minimum = 1, Maximum = 60, Default = 10, Callback = function(_o7462)
  end}, "WriteHere")
  Sections[_o7418]:Dropdown({Name = "Farm Mode", Search = false, Multi = false, Required = true, Options = {"Oldest First", "Eggs First", "Selected Pets"}, Default = 1, Callback = function(_o7463)
  end}, "WriteHere")
  Sections[_o7418]:Dropdown({Name = "Pets To Farm", Search = true, Multi = true, Required = false, Options = AdoptMeLibrary:GetOwnedPetNames(), Default = {}, Callback = function(_o7464)
  end}, "WriteHere")
  Sections[_o7418]:Dropdown({Name = "Skip Needs", Search = true, Multi = true, Required = false, Options = AdoptMeLibrary.AilmentNameOrder, Default = {}, Callback = function(_o7465)
  end}, "WriteHere")
  Sections[_o7418]:Dropdown({Name = "Potions To Use", Search = false, Multi = true, Required = false, Options = AdoptMeLibrary.XpPotionOrder, Default = {"Tiny XP Potion", "Bonus XP Potion"}, Callback = function(_o7466)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Pet Moments.lua"] = function(...)
  local _o7467 = "Pet Moments"
  Sections[_o7467]:Toggle({Name = "Enable Auto Pet Moments", KeybindEnabled = true, Default = false, Callback = function(_o7468)
    if not _o7468 then
      Utility:KillMaidInstance("AutoPetMoments")
      return
    end
    Maid.AutoPetMoments = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Pet_Moments"].State do
        local _o7469, _o7470 = NonomyLibrary:ReturnFeatures(), AdoptMeLibrary:GetPetMomentScene()
        local _o7471 = _o7469["Enable_Auto_Mistletoe_Mimics"].State and (AdoptMeLibrary:IsInMimics() or AdoptMeLibrary:IsMimicsJoinOpen(_o7469["Join_Lead_Time"]:GetValue() + 60))
        if _o7470 then
          local _o7472, _o7473 = AdoptMeLibrary:FindPetMomentPrompt()
          if _o7472 then
            AdoptMeLibrary:SelectPetMomentPrompt(_o7472, _o7473)
            task.wait(_o7469["Moment_Delay"]:GetValue())
          else
            for _o7474, _o7475 in ipairs(AdoptMeLibrary:GetPetMomentLoot(_o7470)) do
              local _o7476 = _o7470.Parent and AdoptMeLibrary:GetPetMomentHome(_o7470)
              if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Pet_Moments"].State or not _o7476 then
                break
              end
              AdoptMeLibrary:TeleportCharacter(_o7475)
              task.wait(_o7469["Moment_Delay"]:GetValue())
              AdoptMeLibrary:TeleportCharacter(_o7476)
              task.wait(_o7469["Moment_Delay"]:GetValue())
            end
          end
        elseif _o7469["Wait_In_Moment_Areas"].State and not _o7471 and not _o7469["Enable_Auto_Gingerbread_Farm"].State and not _o7469["Enable_Auto_Pet_Farm"].State and not AdoptMeLibrary:IsMainMenuOpen() and AdoptMeLibrary:GetData() then
          if AdoptMeLibrary:GetLocation() ~= "MainMap" then
            AdoptMeLibrary:EnterMainMap()
            task.wait(2)
          end
          local _o7477, _o7478 = AdoptMeLibrary:GetPetMomentAreas(), Services.Players.LocalPlayer.Character and Services.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
          if #_o7477 > 0 and _o7478 then
            local _o7479 = math.huge
            for _o7480, _o7481 in ipairs(_o7477) do
              _o7479 = math.min(_o7479, (_o7481 - _o7478.Position).Magnitude)
            end
            if _o7479 > 40 then
              AdoptMeLibrary:TeleportCharacter(_o7477[math.random(#_o7477)])
            end
          end
        end
        task.wait(_o7469["Moment_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7467]:CheckBox({Name = "Wait In Moment Areas", Default = true, Callback = function(_o7482)
  end}, "WriteHere")
  Sections[_o7467]:Slider({Name = "Moment Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 1, Callback = function(_o7483)
  end}, "WriteHere")
  Sections[_o7467]:Slider({Name = "Moment Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.59999999999999998, Callback = function(_o7484)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Pet Pen.lua"] = function(...)
  local _o7485 = "Pet Pen"
  Sections[_o7485]:Toggle({Name = "Enable Auto Pet Pen", KeybindEnabled = true, Default = false, Callback = function(_o7486)
    if not _o7486 then
      Utility:KillMaidInstance("AutoPetPen")
      return
    end
    Maid.AutoPetPen = task.spawn(function()
      local _o7487 = os.clock()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Pet_Pen"].State do
        local _o7488 = NonomyLibrary:ReturnFeatures()
        local _o7489 = _o7488["Pen_Delay"]:GetValue()
        if not AdoptMeLibrary:IsMainMenuOpen() then
          local _o7490, _o7491, _o7492 = AdoptMeLibrary:GetPets(), AdoptMeLibrary:GetPenPets(), AdoptMeLibrary:GetEquippedUniques()
          if _o7488["Enable_Auto_Pet_Farm"].State and _o7488["Leave_Farm_Pets"].State then
            for _o7493, _o7494 in ipairs(AdoptMeLibrary:GetFarmCandidates(_o7488["Farm_Mode"]:GetSelected(), _o7488["Pets_To_Farm"]:GetOptions())) do
              if _o7493 > _o7488["Pets_At_Once"]:GetValue() then
                break
              end
              _o7492[_o7494.Unique] = true
            end
          end
          for _o7495 in pairs(_o7491) do
            local _o7496 = _o7490[_o7495]
            if not _o7496 or not AdoptMeLibrary:CanPenPet(_o7495, _o7496) or _o7492[_o7495] then
              AdoptMeLibrary:RemovePenPet(_o7495)
              task.wait(_o7489 + math.random())
            end
          end
          for _o7497, _o7498 in pairs(_o7490) do
            if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Pet_Pen"].State then
              break
            end
            if not _o7491[_o7497] and not _o7492[_o7497] and AdoptMeLibrary:CanPenPet(_o7497, _o7498) then
              local _o7499 = AdoptMeLibrary:CountTable(AdoptMeLibrary:GetPenPets())
              AdoptMeLibrary:AddPenPet(_o7497)
              task.wait(_o7489 + 1 + math.random())
              if AdoptMeLibrary:CountTable(AdoptMeLibrary:GetPenPets()) <= _o7499 then
                break
              end
            end
          end
          if os.clock() - _o7487 > _o7488["Pen_Claim_Interval"]:GetValue() * 60 and next(AdoptMeLibrary:GetPenPets()) then
            _o7487 = os.clock()
            AdoptMeLibrary:CommitPen()
          end
        end
        task.wait(_o7488["Pen_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7485]:CheckBox({Name = "Leave Farm Pets", Default = true, Callback = function(_o7500)
  end}, "WriteHere")
  Sections[_o7485]:Slider({Name = "Pen Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 120, Default = 20, Callback = function(_o7501)
  end}, "WriteHere")
  Sections[_o7485]:Slider({Name = "Pen Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o7502)
  end}, "WriteHere")
  Sections[_o7485]:Slider({Name = "Pen Claim Interval", DisplayMethod = "Round", Minimum = 5, Maximum = 60, Default = 15, Callback = function(_o7503)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Pet Spawner.lua"] = function(...)
  local _o7504 = "Pet Spawner"
  Sections[_o7504]:Toggle({Name = "Enable Pet Spawner", KeybindEnabled = true, Default = false, Callback = function(_o7505)
    if not _o7505 then
      Utility:KillMaidInstance("PetSpawner")
      Utility:KillMaidInstance("PetSpawnerRestore")
      return
    end
    Maid.PetSpawner = task.spawn(function()
      local _o7506, _o7507 = {}, nil
      Maid.PetSpawnerRestore = function()
        for _o7508, _o7509 in ipairs(_o7506) do
          AdoptMeLibrary:RemoveLocalPet(_o7509.Entity, _o7509.Model)
        end
        table.clear(_o7506)
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Pet_Spawner"].State do
        local _o7510 = NonomyLibrary:ReturnFeatures()
        local _o7511, _o7512, _o7513, _o7514, _o7515, _o7516, _o7517, _o7518 = _o7510["Spawn_Variant"]:GetSelected(), _o7510["Pet_Behavior"]:GetSelected(), _o7510["Pet_Name"]:GetInput(), _o7510["Spawn_Age"]:GetValue(), _o7510["Pet_Size"]:GetValue(), _o7510["Follow_Distance"]:GetValue(), _o7510["Pet_Spacing"]:GetValue(), Utility:GetCharacterTimeout()
        local _o7519, _o7520 = _o7518 and _o7518:FindFirstChild("HumanoidRootPart"), {}
        for _o7521, _o7522 in pairs(_o7510["Pets_To_Spawn"]:GetOptions()) do
          if _o7522 then
            table.insert(_o7520, _o7521)
          end
        end
        table.sort(_o7520)
        local _o7523 = table.concat(_o7520, ",") .. "|" .. tostring(_o7511) .. "|" .. _o7513 .. "|" .. _o7514
        if _o7519 and _o7523 ~= _o7507 then
          _o7507 = _o7523
          for _o7524, _o7525 in ipairs(_o7506) do
            AdoptMeLibrary:RemoveLocalPet(_o7525.Entity, _o7525.Model)
          end
          table.clear(_o7506)
          local _o7526, _o7527 = AdoptMeLibrary:GetPetNames()
          for _o7528, _o7529 in ipairs(_o7520) do
            local _o7530, _o7531 = AdoptMeLibrary:SpawnLocalPet(_o7527[_o7529], {Neon = _o7511 == "Neon", MegaNeon = _o7511 == "Mega Neon", Name = _o7513, Age = _o7514, Scale = _o7515})
            if not NonomyLibrary:ReturnFeatures()["Enable_Pet_Spawner"].State then
              AdoptMeLibrary:RemoveLocalPet(_o7531, _o7530)
              break
            end
            if _o7530 then
              table.insert(_o7506, {Model = _o7530, Entity = _o7531, Index = _o7528, Size = _o7515})
            end
          end
        end
        for _o7532, _o7533 in ipairs(_o7506) do
          if _o7533.Size ~= _o7515 then
            _o7533.Size = _o7515
            AdoptMeLibrary:SetPetScale(_o7533.Model, _o7515)
          end
          local _o7534, _o7535 = AdoptMeLibrary.Behaviors[_o7512], tostring(_o7512) .. "|" .. _o7516 .. "|" .. _o7517
          if _o7519 and (_o7533.Behavior ~= _o7535 or _o7533.Root ~= _o7519) then
            if _o7533.Performance then
              AdoptMeLibrary:CancelPerformance(_o7533.Entity, _o7533.Performance)
            end
            _o7533.Behavior, _o7533.Root, _o7533.Performance = _o7535, _o7519, _o7534 or nil
            AdoptMeLibrary:FollowCharacter(_o7533.Entity, _o7516 + (_o7533.Index - 1) * _o7517)
          end
          if _o7534 and not AdoptMeLibrary:HasPerformance(_o7533.Entity, _o7534) then
            AdoptMeLibrary:StagePerformance(_o7533.Entity, _o7534)
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o7504]:Slider({Name = "Spawn Age", DisplayMethod = "Round", Minimum = 1, Maximum = 6, Default = 6, Callback = function(_o7536)
  end}, "WriteHere")
  Sections[_o7504]:Slider({Name = "Pet Size", DisplayMethod = "Tenths", Minimum = 0.29999999999999999, Maximum = 5, Default = 1, Callback = function(_o7537)
  end}, "WriteHere")
  Sections[_o7504]:Dropdown({Name = "Pets To Spawn", Search = true, Multi = true, Required = false, Options = (AdoptMeLibrary:GetPetNames()), Default = {}, Callback = function(_o7538)
  end}, "WriteHere")
  Sections[_o7504]:Dropdown({Name = "Spawn Variant", Search = false, Multi = false, Required = true, Options = {"Normal", "Neon", "Mega Neon"}, Default = 3, Callback = function(_o7539)
  end}, "WriteHere")
  Sections[_o7504]:Input({Name = "Pet Name", Placeholder = "Sparky", AcceptedCharacters = "All", Callback = function(_o7540)
  end}, "WriteHere")
  Sections[_o7504]:Divider()
  Sections[_o7504]:Slider({Name = "Follow Distance", DisplayMethod = "Round", Minimum = 2, Maximum = 20, Default = 5, Callback = function(_o7541)
  end}, "WriteHere")
  Sections[_o7504]:Slider({Name = "Pet Spacing", DisplayMethod = "Round", Minimum = 0, Maximum = 10, Default = 3, Callback = function(_o7542)
  end}, "WriteHere")
  Sections[_o7504]:Dropdown({Name = "Pet Behavior", Search = false, Multi = false, Required = true, Options = AdoptMeLibrary.BehaviorOrder, Default = 1, Callback = function(_o7543)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Rewards.lua"] = function(...)
  local _o7544 = "Rewards"
  Sections[_o7544]:Toggle({Name = "Enable Auto Claim Rewards", KeybindEnabled = true, Default = false, Callback = function(_o7545)
    if not _o7545 then
      Utility:KillMaidInstance("AutoClaimRewards")
      return
    end
    Maid.AutoClaimRewards = task.spawn(function()
      local _o7546, _o7547 = -math.huge, -math.huge
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Claim_Rewards"].State do
        local _o7548 = NonomyLibrary:ReturnFeatures()
        local _o7549, _o7550 = _o7548["Claim_Types"]:GetOptions(), _o7548["Claim_Delay"]:GetValue()
        if not AdoptMeLibrary:IsMainMenuOpen() then
          if _o7549["Playtime Payouts"] and AdoptMeLibrary:IsPlaytimePayoutReady() then
            AdoptMeLibrary:FireRemote("PayAPI/Collect")
            task.wait(_o7550 + math.random())
          end
          if _o7549["Achievements"] then
            for _o7551, _o7552 in ipairs(AdoptMeLibrary:GetClaimableAchievements()) do
              AdoptMeLibrary:ClaimAchievement(_o7552)
              task.wait(_o7550 + math.random())
            end
          end
          if _o7549["Battle Passes"] then
            for _o7553, _o7554 in ipairs(AdoptMeLibrary:GetClaimableBattlePassTiers()) do
              AdoptMeLibrary:ClaimBattlePassTier(_o7554.Name, _o7554.Tier)
              task.wait(_o7550 + math.random())
            end
          end
          if _o7549["Lures"] then
            local _o7555 = AdoptMeLibrary:GetLureState()
            if _o7555 and _o7555.finished then
              AdoptMeLibrary:UseLure()
              task.wait(3)
            elseif not _o7555 then
              local _o7556 = AdoptMeLibrary:FindLureBait()
              if _o7556 then
                AdoptMeLibrary:UseLure(_o7556)
                task.wait(3)
              end
            end
          end
          if _o7549["Star Rewards"] and AdoptMeLibrary:CanClaimStarReward() then
            AdoptMeLibrary:ClaimStarReward()
            task.wait(6)
          end
          if os.clock() - _o7546 > 300 then
            _o7546 = os.clock()
            if _o7549["Dailies"] then
              for _o7557, _o7558 in ipairs(AdoptMeLibrary:GetClaimableDailyTabs()) do
                AdoptMeLibrary:ClaimDailyTab(_o7558.Name, _o7558.Finished > 0, _o7558.TabReady)
                task.wait(_o7550 + 1 + math.random())
              end
            end
          end
          if os.clock() - _o7547 > 1800 then
            _o7547 = os.clock()
            if _o7549["Deliveries"] then
              AdoptMeLibrary:FireRemote("HousingAPI/ClaimAllDeliveries")
              task.wait(_o7550 + math.random())
            end
            if _o7549["Login Handouts"] then
              AdoptMeLibrary:FireRemote("LootBoxAPI/ClaimLoginHandouts")
            end
          end
        end
        task.wait(_o7548["Claim_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7544]:Slider({Name = "Claim Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 10, Callback = function(_o7559)
  end}, "WriteHere")
  Sections[_o7544]:Slider({Name = "Claim Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o7560)
  end}, "WriteHere")
  Sections[_o7544]:Dropdown({Name = "Claim Types", Search = false, Multi = true, Required = false, Options = AdoptMeLibrary.ClaimTypeOrder, Default = AdoptMeLibrary.ClaimTypeOrder, Callback = function(_o7561)
  end}, "WriteHere")
  Sections[_o7544]:Divider()
  Sections[_o7544]:Toggle({Name = "Enable Auto Open Gifts", KeybindEnabled = true, Default = false, Callback = function(_o7562)
    if not _o7562 then
      Utility:KillMaidInstance("AutoOpenGifts")
      return
    end
    Maid.AutoOpenGifts = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Gifts"].State do
        local _o7563 = NonomyLibrary:ReturnFeatures()
        if not AdoptMeLibrary:IsMainMenuOpen() then
          for _o7564, _o7565 in ipairs(AdoptMeLibrary:GetGifts()) do
            if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Gifts"].State then
              break
            end
            AdoptMeLibrary:OpenGift(_o7565.Unique)
            task.wait(_o7563["Gift_Open_Delay"]:GetValue() + math.random())
          end
        end
        task.wait(_o7563["Gift_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7544]:Slider({Name = "Gift Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 15, Callback = function(_o7566)
  end}, "WriteHere")
  Sections[_o7544]:Slider({Name = "Gift Open Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 2, Callback = function(_o7567)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Trade Collector.lua"] = function(...)
  local _o7568 = "Trade Collector"
  Sections[_o7568]:Toggle({Name = "Enable Auto Trade Collector", KeybindEnabled = true, Default = false, Callback = function(_o7569)
    if not _o7569 then
      Utility:KillMaidInstance("AutoTradeCollector")
      Utility:KillMaidInstance("AutoTradeRequests")
      return
    end
    Maid.AutoTradeRequests = AdoptMeLibrary:Remote("TradeAPI/TradeRequestReceived").OnClientEvent:Connect(function(_o7570)
      local _o7571 = NonomyLibrary:ReturnFeatures()
      local _o7572 = AdoptMeLibrary:ParseNames(_o7571["Partner_Usernames"]:GetInput())
      if typeof(_o7570) == "Instance" and _o7572[_o7570.Name:lower()] and _o7571["Trade_Role"]:GetSelected() == "Main" then
        task.wait(1 + math.random())
        AdoptMeLibrary:InvokeRemote("TradeAPI/AcceptOrDeclineTradeRequest", _o7570, true)
      end
    end)
    Maid.AutoTradeCollector = task.spawn(function()
      local _o7573 = -math.huge
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Trade_Collector"].State do
        local _o7574 = NonomyLibrary:ReturnFeatures()
        local _o7575, _o7576, _o7577 = AdoptMeLibrary:ParseNames(_o7574["Partner_Usernames"]:GetInput()), _o7574["Trade_Role"]:GetSelected() == "Main", AdoptMeLibrary:GetTradeState()
        if _o7577 and _o7577.current_stage then
          local _o7578, _o7579, _o7580 = AdoptMeLibrary:GetTradeSides(_o7577)
          if typeof(_o7578) == "Instance" and _o7575[_o7578.Name:lower()] then
            if _o7577.current_stage == "negotiation" then
              if not _o7576 and #_o7579.items == 0 then
                for _o7581, _o7582 in ipairs(AdoptMeLibrary:GetSendablePets(_o7574["Pets_To_Send"]:GetOptions(), _o7574["Pets_Per_Trade"]:GetValue())) do
                  AdoptMeLibrary:FireRemote("TradeAPI/AddItemToOffer", _o7582)
                  task.wait(0.40000000000000002 + math.random() * 0.40000000000000002)
                end
                task.wait(2)
              end
              if _o7576 and #_o7580.items > 0 and #_o7579.items == 0 or not _o7576 and #_o7579.items > 0 then
                AdoptMeLibrary:FireRemote("TradeAPI/AcceptNegotiation")
              end
            elseif _o7577.current_stage == "confirmation" and (_o7576 and #_o7579.items == 0 or not _o7576) then
              AdoptMeLibrary:FireRemote("TradeAPI/ConfirmTrade")
            end
          end
        elseif not _o7576 and os.clock() - _o7573 > _o7574["Trade_Request_Interval"]:GetValue() and not AdoptMeLibrary:IsMainMenuOpen() and #AdoptMeLibrary:GetSendablePets(_o7574["Pets_To_Send"]:GetOptions(), 1) > 0 then
          for _o7583, _o7584 in ipairs(Services.Players:GetPlayers()) do
            if _o7575[_o7584.Name:lower()] then
              _o7573 = os.clock()
              AdoptMeLibrary:FireRemote("TradeAPI/SendTradeRequest", _o7584)
              break
            end
          end
        end
        task.wait(_o7574["Trade_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7568]:Slider({Name = "Trade Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 3, Callback = function(_o7585)
  end}, "WriteHere")
  Sections[_o7568]:Slider({Name = "Trade Request Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 120, Default = 30, Callback = function(_o7586)
  end}, "WriteHere")
  Sections[_o7568]:Slider({Name = "Pets Per Trade", DisplayMethod = "Round", Minimum = 1, Maximum = 18, Default = 18, Callback = function(_o7587)
  end}, "WriteHere")
  Sections[_o7568]:Input({Name = "Partner Usernames", Placeholder = "Main or alt names, comma separated", AcceptedCharacters = "All", Callback = function(_o7588)
  end}, "WriteHere")
  Sections[_o7568]:Dropdown({Name = "Trade Role", Search = false, Multi = false, Required = true, Options = {"Alt", "Main"}, Default = 1, Callback = function(_o7589)
  end}, "WriteHere")
  Sections[_o7568]:Dropdown({Name = "Pets To Send", Search = false, Multi = true, Required = false, Options = AdoptMeLibrary.SendFilterOrder, Default = {"Full Grown", "Neons"}, Callback = function(_o7590)
  end}, "WriteHere")
end
_o7184["Games/Adopt Me/Features/Webhooks.lua"] = function(...)
  local _o7591 = "Webhooks"
  Sections[_o7591]:Paragraph({Header = "Setting it up!", Body = "To obtain your webhook link, navigate to the Discord server, edit the channel, and then go to integrations and add a new webhook."})
  Sections[_o7591]:Toggle({Name = "Enable Webhooks", KeybindEnabled = true, Default = false, Callback = function(_o7592)
    if not _o7592 then
      Utility:KillMaidInstance("AdoptMeWebhooks")
      return
    end
    Maid.AdoptMeWebhooks = task.spawn(function()
      local _o7593, _o7594, _o7595, _o7596 = AdoptMeLibrary:GetPetSnapshot(), AdoptMeLibrary:GetMoney(), AdoptMeLibrary:GetGingerbread(), AdoptMeLibrary:CountGiftsGiven()
      local _o7597, _o7598 = _o7595, nil
      while NonomyLibrary:ReturnFeatures()["Enable_Webhooks"].State do
        local _o7599 = false
        repeat
          local _o7600 = NonomyLibrary:ReturnFeatures()
          task.wait(_o7600["Webhook_Interval"]:GetValue())
          local _o7601, _o7602 = _o7600["Webhook_Link"]:GetInput(), _o7600["Webhook_Ping_Mode"]:GetSelected()
          local _o7603 = {Mode = _o7602 == "Specific User ID" and "UserId" or _o7602, UserId = _o7600["Webhook_Ping_User_ID"]:GetInput()}
          if not Webhook:ValidateInput(_o7601) then
            _o7599 = true
            break
          end
          local _o7604, _o7605, _o7606, _o7607 = _o7600["Milestone_Types"]:GetOptions(), _o7600["Hatch_Rarities"]:GetOptions(), AdoptMeLibrary:GetMoney(), _o7600["Bucks_Step"]:GetValue()
          if _o7604["Bucks"] and math.floor(_o7606 / _o7607) > math.floor(_o7594 / _o7607) then
            task.spawn(Webhook.SendEventMessage, Webhook, _o7601, "AdoptMeMilestone", {Title = "Reached " .. math.floor(_o7606 / _o7607) * _o7607 .. " bucks", Fields = {{"Bucks", _o7606}}}, _o7603)
          end
          _o7594 = math.max(_o7594, _o7606)
          local _o7608, _o7609, _o7610 = AdoptMeLibrary:GetGingerbread(), _o7600["Gingerbread_Step"]:GetValue(), AdoptMeLibrary:CountGiftsGiven()
          if _o7604["Gingerbread"] and math.floor(_o7608 / _o7609) > math.floor(_o7595 / _o7609) then
            task.spawn(Webhook.SendEventMessage, Webhook, _o7601, "AdoptMeMilestone", {Title = "Reached " .. math.floor(_o7608 / _o7609) * _o7609 .. " gingerbread", Fields = {{"Gingerbread", _o7608}}}, _o7603)
          end
          if _o7604["Presents Given"] and _o7610 > _o7596 then
            task.spawn(Webhook.SendEventMessage, Webhook, _o7601, "AdoptMeMilestone", {Title = "Gave a Christmas present", Fields = {{"Gingerbread Earned", _o7608 - _o7597}, {"Presents Given", _o7610}, {"Gingerbread", _o7608}}}, _o7603)
          end
          if AdoptMeLibrary:IsInMimics() then
            local _o7611, _o7612 = AdoptMeLibrary:GetMimicsState()
            _o7598 = _o7612 and {Score = _o7612.candy or 0, Finds = _o7612.finds or 0, Start = _o7598 and _o7598.Start or _o7608} or _o7598
          elseif _o7598 then
            if _o7604["Mimics Rounds"] then
              task.spawn(Webhook.SendEventMessage, Webhook, _o7601, "AdoptMeMilestone", {Title = "Mistletoe Mimics round over", Fields = {{"Round Score", _o7598.Score}, {"Hiders Found", _o7598.Finds}, {"Gingerbread", _o7608}}}, _o7603)
            end
            _o7598 = nil
          end
          _o7595 = math.max(_o7595, _o7608)
          _o7596 = _o7610
          _o7597 = _o7608
          local _o7613 = AdoptMeLibrary:GetPetSnapshot()
          for _o7614, _o7615 in pairs(_o7613) do
            local _o7616, _o7617 = _o7593[_o7614], AdoptMeLibrary:GetRarityName(_o7615.Rarity)
            if not _o7616 and not _o7615.Egg and _o7604["Neons"] and (_o7615.Neon or _o7615.Mega) then
              task.spawn(Webhook.SendEventMessage, Webhook, _o7601, "AdoptMeMilestone", {Title = "Made a " .. (_o7615.Mega and "Mega Neon " or "Neon ") .. _o7615.Name, Fields = {{"Rarity", _o7617}}}, _o7603)
            elseif not _o7616 and not _o7615.Egg and _o7604["Hatches"] and _o7605[_o7617] then
              task.spawn(Webhook.SendEventMessage, Webhook, _o7601, "AdoptMeMilestone", {Title = "Got a " .. _o7615.Name, Fields = {{"Rarity", _o7617}, {"Bucks", _o7606}}}, _o7603)
            elseif _o7616 and not _o7615.Egg and _o7615.Age > _o7616.Age then
              if _o7615.Age == 6 and _o7604["Full Grown"] then
                task.spawn(Webhook.SendEventMessage, Webhook, _o7601, "AdoptMeMilestone", {Title = _o7615.Name .. " is " .. AdoptMeLibrary:GetAgeName(_o7615) .. "!", Fields = {{"Rarity", _o7617}}}, _o7603)
              elseif _o7615.Age < 6 and _o7604["Age Ups"] then
                task.spawn(Webhook.SendEventMessage, Webhook, _o7601, "AdoptMeMilestone", {Title = _o7615.Name .. " aged up to " .. AdoptMeLibrary:GetAgeName(_o7615), Fields = {{"Rarity", _o7617}}}, _o7603)
              end
            end
          end
          _o7593 = _o7613
          _o7599 = true
        until true
        if not _o7599 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7591]:Button({Name = "Test Discord Webhook", KeybindEnabled = true, Callback = function()
    Webhook:TestDiscordWebhook(NonomyLibrary:ReturnFeatures()["Webhook_Link"]:GetInput())
  end}, "WriteHere")
  Sections[_o7591]:Slider({Name = "Webhook Interval", PreferenceGroup = "Webhooks", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 30, Default = 2, Callback = function(_o7618)
  end}, "WriteHere")
  Sections[_o7591]:Slider({Name = "Bucks Step", PreferenceGroup = "Webhooks", DisplayMethod = "Round", Minimum = 500, Maximum = 50000, Default = 5000, Callback = function(_o7619)
  end}, "WriteHere")
  Sections[_o7591]:Slider({Name = "Gingerbread Step", PreferenceGroup = "Webhooks", DisplayMethod = "Round", Minimum = 1000, Maximum = 100000, Default = 10000, Callback = function(_o7620)
  end}, "WriteHere")
  Sections[_o7591]:Input({Name = "Discord Webhook", PreferenceGroup = "Webhooks", Placeholder = "https://discord.com/api/webhooks/...", AcceptedCharacters = "All", Callback = function(_o7621)
  end}, "Webhook_Link"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Link"))
  Sections[_o7591]:Input({Name = "Discord User ID To Ping", PreferenceGroup = "Webhooks", Placeholder = "123456789012345678", AcceptedCharacters = "All", Callback = function(_o7622)
  end}, "Webhook_Ping_User_ID"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_User_ID"))
  Sections[_o7591]:Dropdown({Name = "Milestone Types", PreferenceGroup = "Webhooks", Search = false, Multi = true, Required = false, Options = AdoptMeLibrary.MilestoneOrder, Default = AdoptMeLibrary.MilestoneOrder, Callback = function(_o7623)
  end}, "WriteHere")
  Sections[_o7591]:Dropdown({Name = "Hatch Rarities", PreferenceGroup = "Webhooks", Search = false, Multi = true, Required = false, Options = AdoptMeLibrary.RarityOrder, Default = {"Ultra Rare", "Legendary"}, Callback = function(_o7624)
  end}, "WriteHere")
  Sections[_o7591]:Dropdown({Name = "Webhook Ping Mode", PreferenceGroup = "Webhooks", Search = false, Multi = false, Required = true, Options = {"None", "Everyone", "Specific User ID"}, Default = 1, Callback = function(_o7625)
  end}, "WriteHere"):UpdateSelection(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_Mode"))
end
_o7184["Games/Adopt Me/Library/AdoptMeLibrary.lua"] = function(...)
  local _o7626 = {}
  _o7626.Categories = {Pets = "pets", ["Pet Accessories"] = "pet_accessories", Toys = "toys", Vehicles = "transport", Strollers = "strollers", Food = "food", Gifts = "gifts", Stickers = "stickers", Roleplay = "roleplay"}
  _o7626.CategoryOrder = {"Pets", "Pet Accessories", "Toys", "Vehicles", "Strollers", "Food", "Gifts", "Stickers", "Roleplay"}
  _o7626.Rarities = {Common = "common", Uncommon = "uncommon", Rare = "rare", ["Ultra Rare"] = "ultra_rare", Legendary = "legendary"}
  _o7626.RarityOrder = {"Common", "Uncommon", "Rare", "Ultra Rare", "Legendary"}
  _o7626.Behaviors = {Follow = false, Sit = "Sit", Sleep = "Sleep", ["Happy Hop"] = "HappyHop", ["Run In Circles"] = "RunInCircles", Wander = "WanderAimlessly"}
  _o7626.BehaviorOrder = {"Follow", "Sit", "Sleep", "Happy Hop", "Run In Circles", "Wander"}
  _o7626.Tricks = {["Happy Hop"] = "HappyHop", ["Run In Circles"] = "RunInCircles", Zoom = "Zoom", Discosplosion = "Discosplosion", Kaiju = "Kaiju", ["Silly Face"] = "SillyFace", Greet = "Greet", ["Petting Happy"] = "PettingHappy"}
  _o7626.TrickOrder = {"Happy Hop", "Run In Circles", "Zoom", "Discosplosion", "Kaiju", "Silly Face", "Greet", "Petting Happy"}
  _o7626.Potions = {["Silly Face"] = {eyes_id = "dizzy_eyes"}, Sleepy = {eyes_id = "sleepy_eyes"}, Speedy = {walkspeed = 40}, Slowpoke = {walkspeed = 6}, ["Super Jump"] = {jump_height = 20}, ["Moon Jump"] = {jump_height = 45}}
  _o7626.PotionOrder = {"Silly Face", "Sleepy", "Speedy", "Slowpoke", "Super Jump", "Moon Jump"}
  local _o7627, _o7628 = require(Services.ReplicatedStorage:WaitForChild("Fsys")).load, {}
  local function _o7629(_o7630, _o7631)
    local _o7632 = _o7630
    for _o7633, _o7634 in ipairs(_o7631) do
      _o7632 = _o7632 and _o7632:FindFirstChild(_o7634)
    end
    return _o7632
  end
  local function _o7635(_o7636)
    return (tostring(_o7636):gsub("_", " "):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"):gsub("(%d)(%a)", "%1 %2"):gsub("(%a)([%w]*)", function(_o7637, _o7638)
      return _o7637:upper() .. _o7638
    end))
  end
  function _o7626.Load(_o7639, _o7640)
    return _o7627(_o7640)
  end
  function _o7626.IsUsableEntry(_o7641, _o7642)
    return type(_o7642) == "table" and type(_o7642.name) == "string" and _o7642.kind ~= nil and not _o7642.permanently_delete_all_copies_of_this_item_from_the_game and not _o7642.permanently_delete_all_copies_of_this_item_when_db_entry_is_nil
  end
  function _o7626.GetCatalog(_o7643, _o7644, _o7645, _o7646, _o7647)
    local _o7648, _o7649 = _o7627("InventoryDB"), {}
    for _o7650 in tostring(_o7646 or ""):gmatch("[^,]+") do
      local _o7651 = _o7650:match("^%s*(.-)%s*$"):lower()
      if _o7651 ~= "" then
        table.insert(_o7649, _o7651)
      end
    end
    local _o7652 = {}
    for _o7653, _o7654 in ipairs(_o7644) do
      for _o7655, _o7656 in pairs(_o7648[_o7654] or {}) do
        local _o7657 = _o7643:IsUsableEntry(_o7656) and (not _o7645 or not _o7656.rarity or _o7645[_o7656.rarity]) and (_o7647 or not _o7656.is_egg)
        if _o7657 and #_o7649 > 0 then
          _o7657 = false
          for _o7658, _o7659 in ipairs(_o7649) do
            if _o7656.name:lower():find(_o7659, 1, true) then
              _o7657 = true
              break
            end
          end
        end
        if _o7657 then
          table.insert(_o7652, _o7656)
        end
      end
    end
    return _o7652
  end
  function _o7626.GetPetNames(_o7660)
    if _o7628.Pets then
      return _o7628.Pets, _o7628.PetKinds
    end
    local _o7661, _o7662 = {}, {}
    for _o7663, _o7664 in pairs(_o7627("InventoryDB").pets) do
      if _o7660:IsUsableEntry(_o7664) and not _o7662[_o7664.name] then
        _o7662[_o7664.name] = _o7663
        table.insert(_o7661, _o7664.name)
      end
    end
    table.sort(_o7661)
    _o7628.Pets, _o7628.PetKinds = _o7661, _o7662
    return _o7661, _o7662
  end
  function _o7626.GetDatabaseNames(_o7665, _o7666, _o7667)
    if _o7628[_o7666] then
      return _o7628[_o7666], _o7628[_o7666 .. "Keys"]
    end
    local _o7668, _o7669 = pcall(_o7627, _o7666)
    local _o7670, _o7671 = {}, {}
    if _o7668 and type(_o7669) == "table" then
      for _o7672 in pairs(_o7667 and _o7669[_o7667] or _o7669) do
        if type(_o7672) == "string" then
          local _o7673 = _o7635(_o7672)
          _o7671[_o7673] = _o7672
          table.insert(_o7670, _o7673)
        end
      end
    end
    table.sort(_o7670)
    _o7628[_o7666], _o7628[_o7666 .. "Keys"] = _o7670, _o7671
    return _o7670, _o7671
  end
  function _o7626.GetEmotes(_o7674)
    local _o7675, _o7676 = {}, {}
    for _o7677, _o7678 in pairs(_o7627("EmotesDB").emotes) do
      _o7676[_o7678.name] = _o7678.animation
      table.insert(_o7675, _o7678.name)
    end
    table.sort(_o7675)
    return _o7675, _o7676
  end
  function _o7626.RunAsGame(_o7679, _o7680, ...)
    task.spawn(_o7679.CallAsGame, _o7679, _o7680, ...)
  end
  function _o7626.CreateFakeUnique(_o7681)
    return "2_" .. Services.HttpService:GenerateGUID(false):gsub("-", ""):lower()
  end
  function _o7626.BuildFakeItem(_o7682, _o7683, _o7684)
    local _o7685, _o7686 = _o7682:CreateFakeUnique(), {}
    for _o7687, _o7688 in pairs(_o7684 or {}) do
      _o7686[_o7687] = _o7688
    end
    return {unique = _o7685, category = _o7683.category, id = _o7683.kind, kind = _o7683.kind, properties = _o7686}
  end
  function _o7626.GetPetProperties(_o7689, _o7690, _o7691, _o7692)
    return {age = _o7690, xp = 0, friendship_level = 0, pet_trick_level = 0, neon = _o7691 == "Neon" or nil, mega_neon = _o7691 == "Mega Neon" or nil, flyable = _o7692.Flyable or nil, rideable = _o7692.Rideable or nil}
  end
  function _o7626.GetOwnedKinds(_o7693, _o7694)
    local _o7695 = {}
    for _o7696, _o7697 in pairs(_o7694 or {}) do
      for _o7698, _o7699 in pairs(_o7697) do
        if type(_o7699) == "table" and _o7699.kind then
          _o7695[_o7699.kind] = true
        end
      end
    end
    return _o7695
  end
  function _o7626.MergeInventory(_o7700, _o7701, _o7702)
    local _o7703 = {}
    for _o7704, _o7705 in pairs(_o7701 or {}) do
      _o7703[_o7704] = table.clone(_o7705)
    end
    for _o7706, _o7707 in ipairs(_o7702) do
      _o7703[_o7707.category] = _o7703[_o7707.category] or {}
      _o7703[_o7707.category][_o7707.unique] = _o7707
    end
    return _o7703
  end
  function _o7626.ContainsFake(_o7708, _o7709, ...)
    for _o7710 = 1, select("#", ...) do
      local _o7711 = select(_o7710, ...)
      if type(_o7711) == "string" and _o7709[_o7711] then
        return true
      end
      if type(_o7711) == "table" then
        for _o7712, _o7713 in pairs(_o7711) do
          if type(_o7712) == "string" and _o7709[_o7712] or type(_o7713) == "string" and _o7709[_o7713] or type(_o7713) == "table" and type(_o7713.unique) == "string" and _o7709[_o7713.unique] then
            return true
          end
        end
      end
    end
    return false
  end
  function _o7626.CreateGuardedRemote(_o7714, _o7715, _o7716)
    local function _o7717(...)
      return _o7714:ContainsFake(_o7716, ...)
    end
    return setmetatable({}, {__index = function(_o7718, _o7719)
      if _o7719 == "InvokeServer" then
        return function(_o7720, ...)
          if _o7717(...) then
            return false, {action = "equip", is_server = false, message = "", message_type = "Hint"}
          end
          return _o7715:InvokeServer(...)
        end
      elseif _o7719 == "FireServer" then
        return function(_o7721, ...)
          if _o7717(...) then
            return
          end
          return _o7715:FireServer(...)
        end
      end
      local _o7722 = _o7715[_o7719]
      if type(_o7722) == "function" then
        return function(_o7723, ...)
          return _o7722(_o7715, ...)
        end
      end
      return _o7722
    end, __newindex = function(_o7724, _o7725, _o7726)
        _o7715[_o7725] = _o7726
      end, __tostring = function()
          return tostring(_o7715)
        end})
  end
  function _o7626.SpawnLocalPet(_o7727, _o7728, _o7729)
    local _o7730, _o7731 = _o7627("InventoryDB").pets[_o7728], Services.Players.LocalPlayer
    local _o7732 = _o7731.Character
    local _o7733 = _o7732 and _o7732:FindFirstChild("HumanoidRootPart")
    if not _o7730 or not _o7733 then
      return nil
    end
    local _o7734, _o7735 = _o7627("DownloadClient").promise_download_copy_by_kind(_o7728):await()
    if not _o7734 or typeof(_o7735) ~= "Instance" then
      return nil
    end
    _o7735:PivotTo(_o7733.CFrame * CFrame.new(math.random(-4, 4), 0, 4))
    _o7735.Parent = Services.Workspace
    _o7627("CharWrapperClient").register_debug_wrapper(_o7735, {neon = _o7729.Neon == true, mega_neon = _o7729.MegaNeon == true, temporary = false, nametag_hidden = _o7729.Name == nil or _o7729.Name == "", rp_name = _o7729.Name or "", char = _o7735, player = _o7731, entity_controller = _o7731, pet_unique = _o7727:CreateFakeUnique(), pet_progression = {age = _o7729.Age or 1, xp = 0, friendship_level = 0}, pet_id = _o7728, nonomy_spawned = true})
    local _o7736 = _o7627("PetEntityManager").create_pet_entity(_o7735, _o7730)
    if _o7729.Scale and _o7729.Scale ~= 1 then
      _o7627("CharacterScale").adjust_scale(_o7735, {scale = _o7729.Scale})
    end
    return _o7735, _o7736
  end
  function _o7626.RemoveLocalPet(_o7737, _o7738, _o7739)
    pcall(_o7627("PetEntityManager").remove_pet_entity_by_entity, _o7738)
    if _o7739 then
      _o7739:Destroy()
    end
  end
  function _o7626.GetPetScale(_o7740, _o7741)
    return _o7627("CharacterScale").get_scale_param(_o7741, "scale") or 1
  end
  function _o7626.SetPetScale(_o7742, _o7743, _o7744)
    _o7627("CharacterScale").adjust_scale(_o7743, {scale = _o7744})
  end
  function _o7626.FollowCharacter(_o7745, _o7746, _o7747)
    local _o7748 = Services.Players.LocalPlayer.Character
    _o7748 = _o7748 and _o7748:FindFirstChild("HumanoidRootPart")
    if not _o7748 then
      return false
    end
    local _o7749 = _o7627("PetMovementTarget")
    _o7627("PetEntityHelper").stage_performance(_o7746, {name = _o7627("PetPerformanceName").TargetProvider, options = {movement_target = _o7749.from_target_and_follow_distance(_o7748, _o7747), rotation_target = _o7749.new({target = _o7748})}})
    return true
  end
  function _o7626.StagePerformance(_o7750, _o7751, _o7752, _o7753)
    local _o7754 = _o7627("PetPerformanceName")[_o7752]
    if not _o7754 then
      return false
    end
    _o7627("PetEntityHelper").stage_performance(_o7751, {name = _o7754, options = _o7753})
    return true
  end
  function _o7626.CancelPerformance(_o7755, _o7756, _o7757)
    local _o7758 = _o7627("PetPerformanceName")[_o7757]
    if _o7758 then
      pcall(_o7627("PetEntityHelper").cancel_performance, _o7756, _o7758)
    end
  end
  function _o7626.HasPerformance(_o7759, _o7760, _o7761)
    local _o7762 = _o7627("PetPerformanceName")[_o7761]
    return _o7762 and (_o7760.staged_performances[_o7762] ~= nil or _o7627("PetEntityHelper").has_performance(_o7760, _o7762)) or false
  end
  function _o7626.IsSpawnedPet(_o7763, _o7764)
    local _o7765 = _o7627("CharWrapperClient").get(_o7764.base.char)
    return _o7765 ~= nil and _o7765.nonomy_spawned == true
  end
  function _o7626.GetCosmeticTargets(_o7766, _o7767, _o7768)
    local _o7769 = {}
    for _o7770, _o7771 in pairs(_o7627("PetEntityManager").get_pet_entities()) do
      if type(_o7771) == "table" and _o7771.base and _o7771.base.char and _o7771.base.char.Parent then
        local _o7772, _o7773 = _o7766:IsSpawnedPet(_o7771), _o7627("CharWrapperClient").get(_o7771.base.char)
        local _o7774 = not _o7772 and _o7773 and _o7773.player == Services.Players.LocalPlayer
        if _o7772 and _o7768 or _o7774 and _o7767 then
          table.insert(_o7769, _o7771)
        end
      end
    end
    return _o7769
  end
  function _o7626.SetCosmeticModifiers(_o7775, _o7776, _o7777, _o7778)
    _o7776.nonomy_modifiers = _o7776.nonomy_modifiers or {}
    _o7776.nonomy_modifiers[_o7777] = _o7778
    if next(_o7776.nonomy_modifiers) == nil then
      _o7776.nonomy_modifiers = nil
      _o7775:CancelPerformance(_o7776, "ModifiersProvider")
      return
    end
    if _o7775:HasPerformance(_o7776, "ModifiersProvider") then
      return
    end
    _o7775:StagePerformance(_o7776, "ModifiersProvider", {modifiers = function()
      local _o7779 = {}
      for _o7780, _o7781 in pairs(_o7776.nonomy_modifiers or {}) do
        for _o7782, _o7783 in pairs(_o7781) do
          if _o7782 == "effects" then
            _o7779.effects = _o7779.effects or {}
            for _o7784, _o7785 in ipairs(_o7783) do
              table.insert(_o7779.effects, _o7785)
            end
          else
            _o7779[_o7782] = _o7783
          end
        end
      end
      return _o7779
    end})
  end
  function _o7626.CaptureAppearance(_o7786, _o7787)
    local _o7788 = {}
    for _o7789, _o7790 in ipairs(_o7787:GetDescendants()) do
      if _o7790:IsA("BasePart") then
        _o7788[_o7790] = {Color = _o7790.Color, Material = _o7790.Material, TextureID = _o7790:IsA("MeshPart") and _o7790.TextureID or nil}
      elseif _o7790:IsA("ParticleEmitter") or _o7790:IsA("Light") or _o7790:IsA("Trail") or _o7790:IsA("Beam") then
        _o7788[_o7790] = {Enabled = _o7790.Enabled}
      end
    end
    return _o7788
  end
  function _o7626.RestoreAppearance(_o7791, _o7792)
    for _o7793, _o7794 in pairs(_o7792) do
      if _o7793.Parent then
        for _o7795, _o7796 in pairs(_o7794) do
          _o7793[_o7795] = _o7796
        end
      end
    end
  end
  function _o7626.ApplyNeon(_o7797, _o7798, _o7799)
    local _o7800, _o7801 = _o7798.base.entry, {}
    for _o7802, _o7803 in pairs(_o7800 and _o7800.neon_parts or {}) do
      _o7801[_o7802] = _o7799 and {Color = _o7799, Material = Enum.Material.Neon} or _o7803
    end
    if next(_o7801) then
      _o7627("PetNeonHelper").apply_neon(_o7798.base.pet_model, _o7801)
    end
  end
  function _o7626.SetMegaNeon(_o7804, _o7805, _o7806)
    if _o7805.mega_neon then
      _o7805.mega_neon.force_visible = _o7806 or nil
      _o7805.mega_neon.cached_mega_neon_values = nil
    end
  end
  function _o7626.SetPetTransparency(_o7807, _o7808, _o7809)
    for _o7810, _o7811 in ipairs(_o7808:GetDescendants()) do
      if _o7811:IsA("BasePart") and _o7811.Name ~= "HumanoidRootPart" then
        _o7811.LocalTransparencyModifier = _o7809
      end
    end
  end
  function _o7626.GetPotionModifiers(_o7812, _o7813)
    local _o7814 = {}
    for _o7815, _o7816 in ipairs(_o7812.PotionOrder) do
      local _o7817 = _o7813[_o7816] and _o7812.Potions[_o7816]
      if _o7817 then
        for _o7818, _o7819 in pairs(_o7817) do
          _o7814[_o7818] = _o7819
        end
      end
    end
    return _o7814
  end
  function _o7626.CreateHeldModel(_o7820, _o7821, _o7822)
    local _o7823 = Services.Players.LocalPlayer.Character
    local _o7824, _o7825 = _o7823 and (_o7823:FindFirstChild("RightHand") or _o7823:FindFirstChild("Right Arm")), _o7823 and _o7823:FindFirstChild("HumanoidRootPart")
    if not _o7824 or not _o7825 then
      return nil
    end
    local _o7826, _o7827 = _o7627("DownloadClient").promise_download_copy_by_kind(_o7821):await()
    if not _o7826 or typeof(_o7827) ~= "Instance" then
      return nil
    end
    local _o7828 = _o7822 == "transport" or _o7822 == "strollers"
    local _o7829, _o7830 = _o7828 and _o7825 or _o7824, _o7827.PrimaryPart or _o7827:FindFirstChildWhichIsA("BasePart", true)
    if not _o7830 then
      _o7827:Destroy()
      return nil
    end
    for _o7831, _o7832 in ipairs(_o7827:GetDescendants()) do
      if _o7832:IsA("BasePart") then
        _o7832.Anchored = false
        _o7832.CanCollide = false
        _o7832.Massless = true
        if _o7832 ~= _o7830 then
          local _o7833 = Instance.new("WeldConstraint")
          _o7833.Part0 = _o7830
          _o7833.Part1 = _o7832
          _o7833.Parent = _o7830
        end
      end
    end
    _o7827:PivotTo(_o7828 and _o7825.CFrame * CFrame.new(0, -2.5, -3) or _o7824.CFrame * CFrame.new(0, -_o7824.Size.Y / 2, 0))
    local _o7834 = Instance.new("WeldConstraint")
    _o7834.Part0 = _o7829
    _o7834.Part1 = _o7830
    _o7834.Parent = _o7830
    _o7827.Parent = _o7823
    return _o7827
  end
  function _o7626.PlayEmote(_o7835, _o7836, _o7837, _o7838, _o7839)
    local _o7840 = _o7836 and _o7836:FindFirstChildOfClass("Humanoid")
    local _o7841 = _o7840 and _o7840:FindFirstChildOfClass("Animator")
    if not _o7841 then
      return nil
    end
    local _o7842 = Instance.new("Animation")
    _o7842.AnimationId = _o7627("AnimationManager").get_id(_o7837)
    local _o7843 = _o7841:LoadAnimation(_o7842)
    _o7843.Looped = _o7839
    _o7843.Priority = Enum.AnimationPriority.Action
    _o7843:Play()
    _o7843:AdjustSpeed(_o7838)
    return _o7843
  end
  function _o7626.SetCameraParticles(_o7844, _o7845, _o7846)
    local _o7847 = _o7627("CameraParticlesClient")
    if _o7846 then
      _o7847.set_camera_particles(_o7845, 1000, _o7846)
    else
      _o7847.remove_camera_particles(_o7845)
    end
  end
  function _o7626.GetCameraParticles(_o7848)
    return _o7627("CameraParticlesClient").get_active_camera_particle_kind()
  end
  _o7626.AilmentRoutes = {mystery = {Type = "Mystery", Priority = 0}, pet_me = {Type = "Petting", Priority = 1}, hungry = {Type = "Interaction", Priority = 2}, thirsty = {Type = "Interaction", Priority = 2}, sleepy = {Type = "Interaction", Priority = 2}, dirty = {Type = "Interaction", Priority = 2}, toilet = {Type = "Interaction", Priority = 2}, play = {Type = "Toy", Priority = 3}, walk = {Type = "Walk", Priority = 3}, ride = {Type = "Ride", Priority = 3}, school = {Type = "Interior", Destination = "School", Priority = 4}, salon = {Type = "Interior", Destination = "Salon", Priority = 4}, pizza_party = {Type = "Interior", Destination = "PizzaShop", Priority = 4}, cat_cafe = {Type = "Interior", Destination = "CatCafe", Priority = 4}, sick = {Type = "Food", Priority = 2}, camping = {Type = "Area", Path = {"StaticMap", "Campsite", "CampsiteOrigin"}, Priority = 5}, bored = {Type = "Area", Path = {"StaticMap", "Park", "AilmentTarget"}, Priority = 5}, beach_party = {Type = "Area", Path = {"StaticMap", "Beach", "BeachPartyAilmentTarget"}, Priority = 5}, ice_skating = {Type = "Skating", Priority = 5}}
  _o7626.AilmentNames = {["Pet Me"] = "pet_me", Hungry = "hungry", Thirsty = "thirsty", Sleepy = "sleepy", Dirty = "dirty", Toilet = "toilet", Play = "play", Walk = "walk", Ride = "ride", School = "school", Salon = "salon", ["Pizza Party"] = "pizza_party", ["Cat Cafe"] = "cat_cafe", Sick = "sick", Camping = "camping", Bored = "bored", ["Beach Party"] = "beach_party", ["Ice Skating"] = "ice_skating"}
  _o7626.AilmentNameOrder = {"Pet Me", "Hungry", "Thirsty", "Sleepy", "Dirty", "Toilet", "Play", "Walk", "Ride", "School", "Salon", "Pizza Party", "Cat Cafe", "Sick", "Camping", "Bored", "Beach Party", "Ice Skating"}
  function _o7626.DisableErrorReports(_o7849)
    if typeof(getconnections) ~= "function" then
      return 0
    end
    local _o7850 = 0
    for _o7851, _o7852 in ipairs({Services.ScriptContext.Error, Services.LogService.MessageOut}) do
      local _o7853, _o7854 = pcall(getconnections, _o7852)
      for _o7855, _o7856 in ipairs(_o7853 and _o7854 or {}) do
        local _o7857 = _o7856.Function
        local _o7858 = _o7857 and debug.info(_o7857, "s") or ""
        if _o7858:find("SendClientErrorReportsToServer") or _o7858:find("LogCollectorClient") then
          pcall(function()
            _o7856:Disable()
          end)
          _o7850 = _o7850 + 1
        end
      end
    end
    return _o7850
  end
  function _o7626.CallAsGame(_o7859, _o7860, ...)
    local _o7861, _o7862, _o7863 = table.pack(...), nil, os.clock()
    task.spawn(function()
      setthreadidentity(2)
      _o7862 = table.pack(pcall(_o7860, table.unpack(_o7861, 1, _o7861.n)))
    end)
    while not _o7862 and os.clock() - _o7863 < 30 do
      task.wait()
    end
    if not _o7862 then
      return nil
    end
    return table.unpack(_o7862, 2, _o7862.n)
  end
  _o7626.DismissAnswers = {"Close", "No", "Okay", "Cancel", "Not Now", "Later"}
  function _o7626.GetDialogButtons(_o7864)
    if not _o7627("UIManager").is_visible("DialogApp") then
      return nil
    end
    local _o7865, _o7866 = Services.Players.LocalPlayer.PlayerGui:FindFirstChild("DialogApp"), {}
    for _o7867, _o7868 in ipairs(_o7865 and _o7865:GetDescendants() or {}) do
      if _o7868:IsA("TextLabel") and _o7868.Text ~= "" then
        local _o7869, _o7870 = true, _o7868
        while _o7870 and _o7870 ~= _o7865 do
          if _o7870:IsA("GuiObject") and not _o7870.Visible then
            _o7869 = false
            break
          end
          _o7870 = _o7870.Parent
        end
        if _o7869 then
          _o7866[_o7868.Text] = true
        end
      end
    end
    return _o7866
  end
  _o7626.BlockingApps = {"PetDiscoveryApp", "MinigameRewardsApp"}
  function _o7626.HideApp(_o7871, _o7872)
    local _o7873 = _o7627("UIManager")
    if not _o7873.is_visible(_o7872) then
      return false
    end
    _o7871:CallAsGame(function()
      _o7873.set_app_visibility(_o7872, false)
    end)
    return true
  end
  function _o7626.DismissDialog(_o7874)
    local _o7875 = _o7627("UIManager")
    for _o7876, _o7877 in ipairs(_o7874.BlockingApps) do
      if _o7875.is_visible(_o7877) then
        _o7874:CallAsGame(function()
          _o7875.set_app_visibility(_o7877, false)
        end)
        return true
      end
    end
    local _o7878 = _o7874:GetDialogButtons()
    if not _o7878 then
      return false
    end
    for _o7879, _o7880 in ipairs(_o7874.DismissAnswers) do
      if _o7878[_o7880] then
        _o7874:CallAsGame(function()
          local _o7881 = _o7627("UIManager").apps.DialogApp
          _o7881.force_response_signal:Fire(_o7881.completed_ticket + 1, _o7880)
        end)
        return true
      end
    end
    return false
  end
  function _o7626.Remote(_o7882, _o7883)
    return _o7627("RouterClient").get(_o7883)
  end
  function _o7626.GetData(_o7884)
    local _o7885 = _o7627("ClientData").get_data()
    return _o7885 and _o7885[Services.Players.LocalPlayer.Name]
  end
  function _o7626.GetMoney(_o7886)
    local _o7887 = _o7886:GetData()
    return _o7887 and _o7887.money or 0
  end
  function _o7626.IsMainMenuOpen(_o7888)
    return _o7627("UIManager").is_visible("NewsApp")
  end
  function _o7626.PressPlay(_o7889)
    _o7889:CallAsGame(function()
      _o7627("RouterClient").get("MainMenuAPI/AcceptTermsOfServiceAndPrivacyPolicy"):FireServer()
      _o7627("UIManager").set_app_visibility("NewsApp", false)
    end)
  end
  function _o7626.GetLocation(_o7890)
    local _o7891 = _o7627("InteriorsM").get_current_location()
    return _o7891 and _o7891.destination_id
  end
  function _o7626.IsTeleporting(_o7892)
    return _o7627("InteriorsM").entering == true
  end
  function _o7626.EnterInterior(_o7893, _o7894, _o7895, _o7896)
    _o7893:CallAsGame(function()
      local _o7897 = _o7627("InteriorsM")
      _o7897.enter_smooth(_o7894, _o7895 or "MainDoor", _o7896 or {})
      local _o7898 = os.clock()
      while _o7897.entering and os.clock() - _o7898 < 25 do
        task.wait(0.20000000000000001)
      end
    end)
    return _o7893:GetLocation() == _o7894
  end
  function _o7626.EnterHouse(_o7899)
    return _o7899:EnterInterior("housing", "MainDoor", {house_owner = Services.Players.LocalPlayer})
  end
  function _o7626.EnterMainMap(_o7900)
    return _o7900:EnterInterior("MainMap", "Neighborhood/MainDoor", {})
  end
  function _o7626.GetPets(_o7901)
    local _o7902 = _o7901:GetData()
    return _o7902 and _o7902.inventory.pets or {}
  end
  function _o7626.GetPetEntry(_o7903, _o7904)
    return _o7627("InventoryDB").pets[_o7904]
  end
  function _o7626.GetEquippedWrappers(_o7905)
    local _o7906, _o7907 = _o7905:GetData(), {}
    for _o7908, _o7909 in pairs(_o7906 and _o7906.pet_char_wrappers or {}) do
      if _o7909.char and _o7909.char.Parent and _o7909.pet_unique then
        table.insert(_o7907, _o7909)
      end
    end
    return _o7907
  end
  function _o7626.GetEquippedUniques(_o7910)
    local _o7911, _o7912 = _o7910:GetData(), {}
    for _o7913, _o7914 in pairs(_o7911 and _o7911.equip_manager.pets or {}) do
      local _o7915 = type(_o7914) == "table" and _o7914.unique or _o7914
      if type(_o7915) == "string" then
        _o7912[_o7915] = true
      end
    end
    for _o7916, _o7917 in ipairs(_o7910:GetEquippedWrappers()) do
      _o7912[_o7917.pet_unique] = true
    end
    return _o7912
  end
  function _o7626.EquipItem(_o7918, _o7919)
    return _o7918:CallAsGame(function()
      return _o7627("RouterClient").get("ToolAPI/Equip"):InvokeServer(_o7919, {})
    end)
  end
  function _o7626.UnequipItem(_o7920, _o7921)
    return _o7920:CallAsGame(function()
      return _o7627("RouterClient").get("ToolAPI/Unequip"):InvokeServer(_o7921, {})
    end)
  end
  function _o7626.GetFarmCandidates(_o7922, _o7923, _o7924)
    local _o7925 = {}
    for _o7926, _o7927 in pairs(_o7922:GetPets()) do
      local _o7928, _o7929 = _o7922:GetPetEntry(_o7927.kind), _o7927.properties and _o7927.properties.age or 1
      local _o7930, _o7931 = _o7928 and _o7928.name or _o7927.kind, nil
      if _o7923 == "Selected Pets" then
        _o7931 = _o7924[_o7930] == true
      elseif _o7923 == "Eggs First" then
        _o7931 = _o7929 < 6 and _o7927.kind ~= "practice_dog"
      else
        _o7931 = _o7929 < 6 and _o7927.kind ~= "practice_dog" and not (_o7928 and _o7928.is_egg)
      end
      if _o7931 and _o7928 then
        table.insert(_o7925, {Unique = _o7926, Age = _o7929, Egg = _o7928.is_egg == true, Xp = _o7927.properties and _o7927.properties.xp or 0})
      end
    end
    table.sort(_o7925, function(_o7932, _o7933)
      if _o7923 == "Eggs First" and _o7932.Egg ~= _o7933.Egg then
        return _o7932.Egg
      end
      if _o7932.Age ~= _o7933.Age then
        return _o7932.Age > _o7933.Age
      end
      return _o7932.Xp > _o7933.Xp
    end)
    return _o7925
  end
  function _o7626.GetOwnedPetNames(_o7934)
    local _o7935, _o7936 = {}, {}
    for _o7937, _o7938 in pairs(_o7934:GetPets()) do
      local _o7939 = _o7934:GetPetEntry(_o7938.kind)
      local _o7940 = _o7939 and _o7939.name
      if _o7940 and not _o7936[_o7940] and _o7938.kind ~= "practice_dog" then
        _o7936[_o7940] = true
        table.insert(_o7935, _o7940)
      end
    end
    table.sort(_o7935)
    return _o7935
  end
  function _o7626.GetBabyWrapper(_o7941)
    local _o7942 = _o7941:GetData()
    local _o7943 = _o7942 and _o7942.team == "Babies" and _o7942.char_wrapper
    return _o7943 and _o7943.char and _o7943.char.Parent and _o7943 or nil
  end
  function _o7626.GetTargetId(_o7944, _o7945)
    return _o7945.pet_unique or "Baby"
  end
  function _o7626.GetAilmentTable(_o7946, _o7947)
    local _o7948 = _o7946:GetData()
    if not _o7948 then
      return {}
    end
    if _o7947.pet_unique then
      return _o7948.ailments_manager.ailments[_o7947.pet_unique] or {}
    end
    return _o7948.ailments_manager.baby_ailments or {}
  end
  function _o7626.GetAilments(_o7949, _o7950)
    local _o7951 = {}
    for _o7952, _o7953 in pairs(_o7949:GetAilmentTable(_o7950)) do
      table.insert(_o7951, {Key = _o7952, Kind = _o7953.kind or _o7952, Rate = _o7953.rate or 0})
    end
    return _o7951
  end
  function _o7626.HasAilment(_o7954, _o7955, _o7956)
    return _o7954:GetAilmentTable(_o7955)[_o7956] ~= nil
  end
  function _o7626.PickAilment(_o7957, _o7958, _o7959, _o7960)
    local _o7961, _o7962 = nil, _o7957:GetTargetId(_o7958)
    for _o7963, _o7964 in ipairs(_o7957:GetAilments(_o7958)) do
      local _o7965 = _o7957.AilmentRoutes[_o7964.Kind]
      if _o7965 and not _o7959[_o7964.Kind] and not _o7960[_o7962 .. _o7964.Key] and (not _o7961 or _o7965.Priority < _o7957.AilmentRoutes[_o7961.Kind].Priority) then
        _o7961 = _o7964
      end
    end
    return _o7961
  end
  function _o7626.ChooseTeam(_o7966, _o7967)
    return _o7966:CallAsGame(function()
      return _o7627("RouterClient").get("TeamAPI/ChooseTeam"):InvokeServer(_o7967, {dont_respawn = true, source_for_logging = "avatar_editor"})
    end)
  end
  function _o7626.PetWithHand(_o7968, _o7969, _o7970)
    return _o7968:CallAsGame(function()
      local _o7971 = _o7627("UIManager").apps.FocusPetApp
      _o7971:capture_focus(_o7969)
      task.wait(1)
      local _o7972, _o7973, _o7974, _o7975 = _o7971.petting_handler, Services.Workspace.CurrentCamera.ViewportSize * 0.5, true, false
      _o7972.get_position = function()
        return _o7973 + Vector2.new(math.sin(os.clock() * 10) * 60, math.cos(os.clock() * 7) * 20)
      end
      task.spawn(function()
        while _o7974 do
          _o7972.is_holding_pet_button = true
          task.wait()
        end
      end)
      task.spawn(function()
        pcall(_o7972.start_petting, _o7972, _o7970 or "pet_me", true)
        _o7975 = true
      end)
      local _o7976 = os.clock()
      while not _o7975 and os.clock() - _o7976 < 20 do
        task.wait(0.10000000000000001)
      end
      _o7974 = false
      _o7972.get_position = nil
      _o7972.is_holding_pet_button = false
      if not _o7975 then
        pcall(_o7972.stop_petting, _o7972)
      end
      _o7971:release_focus()
      return _o7975
    end)
  end
  function _o7626.ReleaseFocus(_o7977)
    local _o7978 = _o7627("UIManager").apps.FocusPetApp
    if _o7978 and _o7978.char_wrapper then
      _o7977:CallAsGame(function()
        _o7978:release_focus()
      end)
      return true
    end
    return false
  end
  function _o7626.FindFood(_o7979, _o7980)
    local _o7981, _o7982 = _o7979:GetData(), _o7627("InventoryDB").food
    for _o7983, _o7984 in pairs(_o7981 and _o7981.inventory.food or {}) do
      local _o7985 = _o7982[_o7984.kind]
      if _o7985 and _o7985.ailment_to_boost == _o7980 then
        return _o7984
      end
    end
    return nil
  end
  _o7626.XpPotions = {["Tiny XP Potion"] = "tiny_pet_age_potion", ["XP Potion"] = "pet_age_potion", ["Super XP Potion"] = "super_age_potion", ["Bonus XP Potion"] = "pet_bonus_aging_potion"}
  _o7626.XpPotionOrder = {"Tiny XP Potion", "XP Potion", "Super XP Potion", "Bonus XP Potion"}
  function _o7626.FindOwnedFood(_o7986, _o7987)
    local _o7988 = _o7986:GetData()
    for _o7989, _o7990 in pairs(_o7988 and _o7988.inventory.food or {}) do
      if _o7987[_o7990.kind] then
        return _o7990
      end
    end
    return nil
  end
  function _o7626.GetFusionGroups(_o7991, _o7992, _o7993)
    local _o7994 = {}
    for _o7995, _o7996 in pairs(_o7991:GetPets()) do
      local _o7997, _o7998 = _o7996.properties or {}, _o7991:GetPetEntry(_o7996.kind)
      if _o7998 and not _o7998.is_egg and _o7997.age == 6 and not _o7997.mega_neon and not _o7993[_o7998.name] and (_o7992 or not _o7997.neon) then
        local _o7999 = _o7996.kind .. (_o7997.neon and "|neon" or "")
        _o7994[_o7999] = _o7994[_o7999] or {}
        table.insert(_o7994[_o7999], _o7995)
      end
    end
    local _o8000 = {}
    for _o8001, _o8002 in pairs(_o7994) do
      while #_o8002 >= 4 do
        table.insert(_o8000, {Key = _o8001, Uniques = {table.remove(_o8002), table.remove(_o8002), table.remove(_o8002), table.remove(_o8002)}})
      end
    end
    return _o8000
  end
  function _o7626.FeedPotion(_o8003, _o8004, _o8005)
    return _o8003:CallAsGame(function()
      local _o8006 = _o7627("ClientToolManager")
      if not _o8006.is_kind_equipped(_o8005) then
        _o8006.backpack_equip(_o8005)
        task.wait(1)
      end
      local _o8007 = false
      task.spawn(function()
        pcall(_o7627("PetActions").feed_pet, _o8004)
        _o8007 = true
      end)
      local _o8008 = os.clock()
      while not _o8007 and os.clock() - _o8008 < 15 do
        local _o8009 = _o8003:GetDialogButtons()
        if _o8009 and _o8009["Feed Pet"] then
          local _o8010 = _o7627("UIManager").apps.DialogApp
          _o8010.force_response_signal:Fire(_o8010.completed_ticket + 1, "Feed Pet")
        end
        task.wait(0.29999999999999999)
      end
      return _o8007
    end) == true
  end
  function _o7626.FusePets(_o8011, _o8012)
    return _o8011:CallAsGame(function()
      return _o7627("RouterClient").get("PetAPI/DoNeonFusion"):InvokeServer(_o8012)
    end)
  end
  function _o7626.GetCheapestFood(_o8013, _o8014)
    local _o8015, _o8016
    for _o8017, _o8018 in pairs(_o7627("InventoryDB").food) do
      if _o8013:IsUsableEntry(_o8018) and _o8018.ailment_to_boost == _o8014 and type(_o8018.cost) == "number" and _o8018.cost >= 0 and not _o8018.currency_id and (not _o8016 or _o8018.cost < _o8016) then
        _o8015, _o8016 = _o8017, _o8018.cost
      end
    end
    return _o8015, _o8016
  end
  function _o7626.EatFood(_o8019, _o8020)
    return _o8019:CallAsGame(function()
      local _o8021 = _o7627("ClientToolManager")
      if not _o8021.is_kind_equipped(_o8020) then
        _o8021.backpack_equip(_o8020)
        task.wait(1)
      end
      local _o8022 = _o7627("UIManager").apps.ToolApp.active_tools[_o8020.unique]
      if not _o8022 then
        return false
      end
      _o7627("ToolDBHelper").has_prompted_feed_choice[_o8022] = true
      local _o8023 = false
      task.spawn(function()
        pcall(_o8022.use, _o8022)
        _o8023 = true
      end)
      local _o8024 = os.clock()
      while not _o8023 and os.clock() - _o8024 < 15 do
        task.wait(0.20000000000000001)
      end
      return _o8023
    end) == true
  end
  function _o7626.FeedPet(_o8025, _o8026, _o8027)
    _o8025:CallAsGame(function()
      local _o8028 = _o7627("UIManager").apps.FocusPetApp
      _o8028:capture_focus(_o8026)
      task.wait(1)
      local _o8029 = false
      task.spawn(function()
        pcall(_o8028.feed_pet, _o8028, _o8027)
        _o8029 = true
      end)
      local _o8030 = os.clock()
      while not _o8029 and os.clock() - _o8030 < 10 do
        task.wait(0.20000000000000001)
      end
      task.wait(1)
      _o8028:release_focus()
    end)
  end
  function _o7626.FindInteraction(_o8031, _o8032, _o8033)
    for _o8034, _o8035 in pairs(_o7627("InteractionsEngine"):get_interactions()) do
      local _o8036 = _o8035.part
      if _o8035.tag == _o8032 and _o8036 and _o8036.Parent and (not _o8033 or _o8036:IsDescendantOf(_o8033)) then
        return _o8035
      end
    end
    return nil
  end
  function _o7626.GetAilmentFurniture(_o8037, _o8038, _o8039)
    local _o8040, _o8041 = require(Services.ReplicatedStorage.new.modules.Ailments.Helpers.AilmentsFurnitureHelper), {}
    for _o8042, _o8043 in pairs(_o7627("FurnitureModelTracker").get_furniture_models_list()) do
      local _o8044 = typeof(_o8043) == "Instance" and _o8043.Parent and _o8043:FindFirstChild("PlacementBlock")
      if _o8044 and select(2, pcall(_o8040.is_furniture_model_valid, _o8043, _o8038)) == true then
        table.insert(_o8041, {Model = _o8043, Distance = _o8039 and (_o8044.Position - _o8039).Magnitude or 0})
      end
    end
    table.sort(_o8041, function(_o8045, _o8046)
      return _o8045.Distance < _o8046.Distance
    end)
    local _o8047 = {}
    for _o8048, _o8049 in ipairs(_o8041) do
      table.insert(_o8047, _o8049.Model)
    end
    return _o8047
  end
  function _o7626.WaitForInteraction(_o8050, _o8051, _o8052, _o8053)
    local _o8054 = os.clock()
    repeat
      local _o8055 = _o8050:FindInteraction(_o8051, _o8052)
      if _o8055 then
        return _o8055
      end
      task.wait(0.25)
    until os.clock() - _o8054 > (_o8053 or 4)
    return nil
  end
  function _o7626.UseInteraction(_o8056, _o8057, _o8058)
    local _o8059 = Services.Players.LocalPlayer.Character
    _o8059 = _o8059 and _o8059:FindFirstChild("HumanoidRootPart")
    if not _o8059 then
      return false
    end
    _o8059.CFrame = CFrame.new(_o8057.part.Position + _o8057.part.CFrame.LookVector * 4 + Vector3.new(0, 3, 0), _o8057.part.Position)
    task.wait(1)
    return _o8056:CallAsGame(function()
      if _o8057:is_disabled() then
        return false
      end
      local _o8060, _o8061 = false, false
      task.spawn(function()
        local _o8063, _o8064 = function(_o8062)
          return _o8057.on_selected(_o8062, _o8058)
        end, 0
        while type(_o8063) == "function" and _o8064 < 10 do
          _o8063 = _o8057:run(_o8063)
          _o8064 = _o8064 + 1
        end
        _o8061 = type(_o8063) ~= "table"
        _o8060 = true
      end)
      local _o8065 = os.clock()
      while not _o8060 and os.clock() - _o8065 < 4 do
        task.wait(0.10000000000000001)
      end
      return not _o8060 or _o8061
    end) == true
  end
  function _o7626.GetAreaPart(_o8066, _o8067)
    return _o7629(Services.Workspace, _o8067)
  end
  function _o7626.TeleportCharacter(_o8068, _o8069)
    local _o8070 = Services.Players.LocalPlayer.Character
    local _o8071 = _o8070 and _o8070:FindFirstChild("HumanoidRootPart")
    if _o8071 then
      _o8071.CFrame = CFrame.new(_o8069 + Vector3.new(0, 3, 0))
    end
    return _o8071 ~= nil
  end
  function _o7626.WalkStep(_o8072, _o8073, _o8074)
    local _o8075 = Services.Players.LocalPlayer.Character
    local _o8076 = _o8075 and _o8075:FindFirstChildOfClass("Humanoid")
    if not _o8076 then
      return false
    end
    _o8076:MoveTo(_o8073.Position + _o8073.LookVector * (_o8074 and 8 or -8))
    return true
  end
  function _o7626.FindOwnedItem(_o8077, _o8078)
    local _o8079 = _o8077:GetData()
    for _o8080, _o8081 in ipairs(_o8078) do
      for _o8082, _o8083 in pairs(_o8079 and _o8079.inventory[_o8081] or {}) do
        return _o8083
      end
    end
    return nil
  end
  function _o7626.GetMysteryChoices(_o8084, _o8085, _o8086)
    local _o8088 = _o8084:CallAsGame(function()
      local _o8087 = require(Services.ReplicatedStorage.new.modules.Ailments.AilmentsClient).get_ailments_for_pet(_o8085)[_o8086]
      if not (_o8087 and _o8087.action and _o8087.action._get_ailment_slots) then
        return nil
      end
      return _o8087.action:_get_ailment_slots(_o8085)
    end)
    return type(_o8088) == "table" and _o8088 or nil
  end
  function _o7626.PickMysteryChoice(_o8089, _o8090, _o8091)
    local _o8092, _o8093
    for _o8094, _o8095 in pairs(_o8090 or {}) do
      local _o8096 = _o8089.AilmentRoutes[_o8095]
      if _o8096 and not _o8091[_o8095] and _o8096.Type ~= "Mystery" and (not _o8093 or _o8096.Priority < _o8093) then
        _o8092, _o8093 = _o8094, _o8096.Priority
      end
    end
    return _o8092
  end
  function _o7626.ChooseMystery(_o8097, _o8098, _o8099, _o8100, _o8101)
    _o8097:CallAsGame(function()
      _o7627("RouterClient").get("AilmentsAPI/ChooseMysteryAilment"):FireServer(_o8098.pet_unique, _o8099, _o8100, _o8101)
    end)
  end
  _o7626.ThrowableTools = {ThrowToyTool = true, SqueakyToyTool = true, FlyingDiscTool = true, ChewToyTool = true}
  function _o7626.FindThrowableToy(_o8102)
    local _o8103, _o8104 = _o8102:GetData(), _o7627("InventoryDB").toys
    for _o8105, _o8106 in pairs(_o8103 and _o8103.inventory.toys or {}) do
      local _o8107 = _o8104[_o8106.kind]
      if _o8107 and _o8102.ThrowableTools[_o8107.tool] then
        return _o8106
      end
    end
    return nil
  end
  function _o7626.ThrowToy(_o8108, _o8109, _o8110)
    return _o8108:CallAsGame(function()
      local _o8111 = _o7627("ClientToolManager")
      if not _o8111.is_kind_equipped(_o8109) then
        _o8111.backpack_equip(_o8109)
        task.wait(1)
      end
      return _o7627("ThrowToyHelper").generic_throw_toy_use(_o8109, "UIButton", {pet_unique = _o8110.pet_unique}) ~= nil
    end)
  end
  function _o7626.UseItemOnPet(_o8112, _o8113, _o8114)
    _o8112:CallAsGame(function()
      require(Services.ReplicatedStorage.new.modules.Ailments.Helpers.UseItemHelper).use_item(_o8113, _o8114)
    end)
  end
  function _o7626.GetPenPets(_o8115)
    local _o8116 = _o8115:GetData()
    return _o8116 and _o8116.idle_progression_manager and _o8116.idle_progression_manager.active_pets or {}
  end
  function _o7626.CanPenPet(_o8117, _o8118, _o8119)
    local _o8120 = _o8117:GetPetEntry(_o8119.kind)
    return _o8120 ~= nil and not _o8120.progression_locked and _o8119.kind ~= "practice_dog" and (_o8119.properties and _o8119.properties.age or 1) < 6
  end
  function _o7626.AddPenPet(_o8121, _o8122)
    _o8121:FireRemote("IdleProgressionAPI/AddPet", _o8122)
  end
  function _o7626.RemovePenPet(_o8123, _o8124)
    _o8123:FireRemote("IdleProgressionAPI/RemovePet", _o8124)
  end
  function _o7626.CommitPen(_o8125)
    local _o8126 = false
    for _o8127, _o8128 in pairs(_o8125:GetPenPets()) do
      if not _o8128.disabled and _o8128.xp_timestamp and Services.Workspace:GetServerTimeNow() - _o8128.xp_timestamp > 60 then
        _o8126 = true
      end
    end
    if _o8126 then
      _o8125:FireRemote("IdleProgressionAPI/CommitAllProgression", true)
    else
      _o8125:FireRemote("IdleProgressionAPI/CommitAllProgression")
    end
  end
  function _o7626.GetJobs(_o8129)
    if _o7628.Jobs then
      return _o7628.Jobs, _o7628.JobInfo
    end
    local _o8130, _o8131 = {}, {}
    for _o8132, _o8133 in pairs(_o7627("RoleplayDB")) do
      for _o8134, _o8135 in pairs(_o8133.roles or {}) do
        if (_o8135.pay_percentage_breakdown or {}).roleplay == 100 and _o8135.building_entry and not _o8131[_o8135.name] then
          _o8131[_o8135.name] = {Building = _o8132, Role = _o8134, Destination = _o8135.building_entry.destination_id}
          table.insert(_o8130, _o8135.name)
        end
      end
    end
    table.sort(_o8130)
    _o7628.Jobs, _o7628.JobInfo = _o8130, _o8131
    return _o8130, _o8131
  end
  function _o7626.GetJobPay(_o8136)
    local _o8137 = _o8136:GetData()
    return _o8137 and _o8137.job_pay_manager or {}
  end
  function _o7626.IsJobShiftOpen(_o8138)
    local _o8139 = _o8138:GetJobPay()
    return _o8139.is_night == false and (_o8139.amount_paid_out_this_cycle or 0) < (_o8139.max_payout or 50)
  end
  function _o7626.HasRole(_o8140, _o8141)
    local _o8142 = _o7627("ClientData").get("roleplay_role")
    return _o8142 ~= nil and _o8142.building_id == _o8141.Building and _o8142.role_id == _o8141.Role
  end
  function _o7626.FindRolePicker(_o8143, _o8144)
    for _o8145, _o8146 in pairs(_o7627("InteractionsEngine"):get_interactions()) do
      local _o8147, _o8148 = pcall(function()
        return type(_o8146.text) == "function" and _o8146.text() or _o8146.text
      end)
      if _o8147 and _o8148 == "Become " .. _o8144 and _o8146.part and _o8146.part.Parent then
        return _o8146
      end
    end
    return nil
  end
  _o7626.SendFilterOrder = {"Full Grown", "Neons", "Eggs", "Everything"}
  function _o7626.ParseNames(_o8149, _o8150)
    local _o8151 = {}
    for _o8152 in tostring(_o8150 or ""):gmatch("[^,%s]+") do
      _o8151[_o8152:lower()] = true
    end
    return _o8151
  end
  function _o7626.GetTradeState(_o8153)
    local _o8154 = _o7627("UIManager").apps.TradeApp
    return _o8154 and _o8154.local_trade_state and _o8154:_get_local_trade_state() or nil
  end
  function _o7626.GetTradeSides(_o8155, _o8156)
    local _o8157 = Services.Players.LocalPlayer
    if _o8156.sender == _o8157 then
      return _o8156.recipient, _o8156.sender_offer, _o8156.recipient_offer
    end
    return _o8156.sender, _o8156.recipient_offer, _o8156.sender_offer
  end
  function _o7626.GetSendablePets(_o8158, _o8159, _o8160)
    local _o8161, _o8162, _o8163 = _o8158:GetEquippedUniques(), _o8158:GetPenPets(), {}
    for _o8164, _o8165 in pairs(_o8158:GetPets()) do
      local _o8166, _o8167 = _o8158:GetPetEntry(_o8165.kind), _o8165.properties or {}
      local _o8168 = _o8166 ~= nil and _o8165.kind ~= "practice_dog" and (_o8159["Everything"] or _o8159["Eggs"] and _o8166.is_egg or _o8159["Neons"] and (_o8167.neon or _o8167.mega_neon) or _o8159["Full Grown"] and not _o8166.is_egg and _o8167.age == 6)
      if _o8168 and not _o8161[_o8164] and not _o8162[_o8164] then
        table.insert(_o8163, _o8164)
        if #_o8163 >= _o8160 then
          break
        end
      end
    end
    return _o8163
  end
  function _o7626.InvokeRemote(_o8169, _o8170, ...)
    local _o8171 = table.pack(...)
    return _o8169:CallAsGame(function()
      return _o7627("RouterClient").get(_o8170):InvokeServer(table.unpack(_o8171, 1, _o8171.n))
    end)
  end
  _o7626.AgeNames = {"Newborn", "Junior", "Pre-Teen", "Teen", "Post-Teen", "Full Grown"}
  _o7626.NeonAgeNames = {"Reborn", "Twinkle", "Sparkle", "Flare", "Sunshine", "Luminous"}
  _o7626.MilestoneOrder = {"Bucks", "Hatches", "Age Ups", "Full Grown", "Neons", "Gingerbread", "Mimics Rounds", "Presents Given"}
  function _o7626.GetPetSnapshot(_o8172)
    local _o8173 = {}
    for _o8174, _o8175 in pairs(_o8172:GetPets()) do
      local _o8176, _o8177 = _o8172:GetPetEntry(_o8175.kind), _o8175.properties or {}
      _o8173[_o8174] = {Name = _o8176 and _o8176.name or _o8175.kind, Rarity = _o8176 and _o8176.rarity or "common", Egg = _o8176 ~= nil and _o8176.is_egg == true, Age = _o8177.age or 1, Neon = _o8177.neon == true, Mega = _o8177.mega_neon == true}
    end
    return _o8173
  end
  function _o7626.GetAgeName(_o8178, _o8179)
    return (_o8179.Neon and _o8178.NeonAgeNames or _o8178.AgeNames)[_o8179.Age] or tostring(_o8179.Age)
  end
  function _o7626.GetRarityName(_o8180, _o8181)
    for _o8182, _o8183 in pairs(_o8180.Rarities) do
      if _o8183 == _o8181 then
        return _o8182
      end
    end
    return tostring(_o8181)
  end
  function _o7626.GetLureState(_o8184)
    local _o8185 = _o8184:GetData()
    local _o8186 = _o8185 and _o8185.lures_2023_lure_manager
    return _o8186 and _o8186.lures_map and _o8186.lures_map.BasicLure
  end
  function _o7626.FindLureBait(_o8187)
    local _o8188, _o8189 = _o7627("InventoryDB").food, _o8187:GetData()
    for _o8190, _o8191 in pairs(_o8189 and _o8189.inventory.food or {}) do
      local _o8192 = _o8188[_o8191.kind]
      if _o8192 and _o8192.is_lure_bait then
        return _o8191
      end
    end
    return nil
  end
  function _o7626.UseLure(_o8193, _o8194)
    return _o8193:CallAsGame(function()
      if _o8194 then
        local _o8195 = _o7627("ClientToolManager")
        if not _o8195.is_kind_equipped(_o8194) then
          _o8195.backpack_equip(_o8194)
          task.wait(1)
        end
      end
      require(Services.ReplicatedStorage.new.modules.Lures.LureActions).use("BasicLure", _o8193:GetLureState())
      return true
    end) == true
  end
  _o7626.ClaimTypeOrder = {"Achievements", "Dailies", "Battle Passes", "Star Rewards", "Playtime Payouts", "Deliveries", "Login Handouts", "Lures"}
  function _o7626.GetNetModule(_o8196, _o8197)
    return _o7629(Services.ReplicatedStorage.new.modules, _o8197)
  end
  function _o7626.GetClaimableAchievements(_o8198)
    local _o8199 = _o8198:GetData()
    local _o8200, _o8201, _o8202 = _o8199 and _o8199.achievements_manager or {}, require(Services.ReplicatedStorage.new.modules.Achievements.AchievementsDB).entries, {}
    for _o8203 in pairs(_o8200.completed or {}) do
      if _o8201[_o8203] and _o8201[_o8203].reward and not (_o8200.claimed_rewards or {})[_o8203] then
        table.insert(_o8202, _o8203)
      end
    end
    return _o8202
  end
  function _o7626.ClaimAchievement(_o8204, _o8205)
    _o8204:CallAsGame(function()
      _o7627("RouterClient").get("AchievementsAPI/ClaimReward"):FireServer(_o8205)
    end)
  end
  function _o7626.GetClaimableBattlePassTiers(_o8206)
    local _o8207, _o8208, _o8209 = _o7627("BattlePassDB"), {}, _o8206:GetData()
    for _o8210, _o8211 in pairs(_o8209 and _o8209.battle_pass_manager or {}) do
      local _o8212, _o8213 = _o8207[_o8210], (_o8211.rewards_claimed or 0) + 1
      local _o8214 = _o8212 and _o8212.track and _o8212.track[_o8213]
      if _o8214 and _o8214.xp_needed <= (_o8211.xp or 0) then
        table.insert(_o8208, {Name = _o8210, Tier = _o8213})
      end
    end
    return _o8208
  end
  function _o7626.ClaimBattlePassTier(_o8215, _o8216, _o8217)
    return _o8215:CallAsGame(function()
      return _o7627("RouterClient").get("BattlePassAPI/ClaimReward"):InvokeServer(_o8216, _o8217)
    end)
  end
  function _o7626.GetClaimableDailyTabs(_o8218)
    local _o8219, _o8220 = {}, _o8218:GetData()
    local _o8221 = _o8220 and _o8220.dailies_manager
    for _o8222, _o8223 in pairs(_o8221 and _o8221.serialized_tabs or {}) do
      local _o8224, _o8225 = 0, 0
      for _o8226, _o8227 in pairs(_o8223.active_dailies or {}) do
        _o8225 = _o8225 + 1
        if _o8227.state and _o8227.state.steps_completed and _o8227.state.steps_completed >= (_o8227.state.steps_to_complete or math.huge) then
          _o8224 = _o8224 + 1
        end
      end
      local _o8228 = _o8225 == _o8224 and (_o8223.total_dailies_completed_today or 0) > 0 and not _o8223.reward_claimed and _o8223.rewards ~= nil
      if _o8224 > 0 or _o8228 then
        table.insert(_o8219, {Name = _o8222, Finished = _o8224, Total = _o8225, TabReady = _o8228})
      end
    end
    return _o8219
  end
  function _o7626.ClaimDailyTab(_o8229, _o8230, _o8231, _o8232)
    _o8229:CallAsGame(function()
      local _o8233 = require(_o8229:GetNetModule({"Dailies", "DailiesNetService"}))
      if _o8231 then
        _o8233.try_to_claim_daily_rewards(_o8230)
        task.wait(1.2)
      end
      if _o8232 then
        _o8233.try_to_claim_tab_reward(_o8230)
      end
    end)
  end
  function _o7626.CanClaimStarReward(_o8234)
    local _o8235 = _o8234:GetData()
    local _o8236 = _o8235 and _o8235.star_rewards_manager
    return _o8236 ~= nil and not _o8236.claimed and Services.Workspace:GetServerTimeNow() >= (_o8236.next_claim_timestamp or 0)
  end
  function _o7626.ClaimStarReward(_o8237)
    _o8237:CallAsGame(function()
      require(_o8237:GetNetModule({"StarRewards", "StarRewardsNet"})).Claim:fire_server()
    end)
  end
  function _o7626.IsPlaytimePayoutReady(_o8238)
    return _o7627("UIManager").is_visible("PlaytimePayoutsApp")
  end
  function _o7626.FireRemote(_o8239, _o8240, ...)
    local _o8241 = table.pack(...)
    _o8239:CallAsGame(function()
      _o7627("RouterClient").get(_o8240):FireServer(table.unpack(_o8241, 1, _o8241.n))
    end)
  end
  function _o7626.GetGifts(_o8242)
    local _o8243, _o8244 = {}, _o8242:GetData()
    for _o8245, _o8246 in pairs(_o8244 and _o8244.inventory.gifts or {}) do
      table.insert(_o8243, {Unique = _o8245, Kind = _o8246.kind})
    end
    return _o8243
  end
  function _o7626.OpenGift(_o8247, _o8248)
    return _o8247:CallAsGame(function()
      return _o7627("RouterClient").get("ShopAPI/OpenGift"):InvokeServer(_o8248)
    end)
  end
  function _o7626.GetBucksEggs(_o8249)
    if _o7628.Eggs then
      return _o7628.Eggs, _o7628.EggKinds
    end
    local _o8250, _o8251 = {}, {}
    for _o8252, _o8253 in pairs(_o7627("InventoryDB").pets) do
      if _o8249:IsUsableEntry(_o8253) and _o8253.is_egg and type(_o8253.cost) == "number" and not _o8253.currency_id and not _o8251[_o8253.name] then
        _o8251[_o8253.name] = {Kind = _o8252, Cost = _o8253.cost}
        table.insert(_o8250, _o8253)
      end
    end
    table.sort(_o8250, function(_o8254, _o8255)
      return _o8254.cost < _o8255.cost
    end)
    local _o8256 = {}
    for _o8257, _o8258 in ipairs(_o8250) do
      table.insert(_o8256, _o8258.name)
    end
    _o7628.Eggs, _o7628.EggKinds = _o8256, _o8251
    return _o8256, _o8251
  end
  function _o7626.CountUnhatchedEggs(_o8259)
    local _o8260 = 0
    for _o8261, _o8262 in pairs(_o8259:GetPets()) do
      local _o8263 = _o8259:GetPetEntry(_o8262.kind)
      if _o8263 and _o8263.is_egg then
        _o8260 = _o8260 + 1
      end
    end
    return _o8260
  end
  function _o7626.BuyItem(_o8264, _o8265, _o8266, _o8267)
    return _o8264:CallAsGame(function()
      return _o7627("RouterClient").get("ShopAPI/BuyItem"):InvokeServer(_o8265, _o8266, {buy_count = _o8267 or 1})
    end)
  end
  function _o7626.CountTable(_o8268, _o8269)
    local _o8270 = 0
    for _o8271 in pairs(_o8269) do
      _o8270 = _o8270 + 1
    end
    return _o8270
  end
  function _o7626.GetSelectedKeys(_o8272, _o8273, _o8274)
    local _o8275 = {}
    for _o8276, _o8277 in pairs(_o8273) do
      if _o8277 and _o8274[_o8276] then
        _o8275[_o8274[_o8276]] = true
      end
    end
    return _o8275
  end
  function _o7626.EquipFarmPets(_o8278, _o8279, _o8280, _o8281)
    local _o8282, _o8283, _o8284 = {}, _o8278:GetEquippedUniques(), 0
    for _o8285, _o8286 in ipairs(_o8279) do
      _o8282[_o8286.Unique] = true
    end
    for _o8287 in pairs(_o8283) do
      if _o8282[_o8287] then
        _o8284 = _o8284 + 1
      else
        _o8278:UnequipItem(_o8287)
      end
    end
    for _o8288, _o8289 in ipairs(_o8279) do
      if _o8284 >= math.min(_o8280, _o8281) then
        break
      end
      if not _o8283[_o8289.Unique] and _o8278:EquipItem(_o8289.Unique) then
        task.wait(1)
        local _o8290 = _o8278:CountTable(_o8278:GetEquippedUniques())
        if _o8290 <= _o8284 then
          return math.max(_o8284, 1)
        end
        _o8284 = _o8290
      end
    end
    return _o8281
  end
  function _o7626.StartAilment(_o8291, _o8292, _o8293, _o8294)
    local _o8295 = _o8291.AilmentRoutes[_o8293.Kind]
    if _o8295.Type == "Mystery" then
      local _o8296 = _o8291:GetMysteryChoices(_o8292, _o8293.Key)
      local _o8297 = _o8291:PickMysteryChoice(_o8296, _o8294)
      if _o8297 then
        _o8291:ChooseMystery(_o8292, _o8293.Key, _o8297, _o8296[_o8297])
        return true
      end
    elseif _o8295.Type == "Petting" then
      return _o8291:PetWithHand(_o8292, _o8293.Kind)
    elseif _o8295.Type == "Interaction" or _o8295.Type == "Food" then
      local _o8298 = Services.Players.LocalPlayer.Character
      local _o8299 = _o8298 and _o8298:FindFirstChild("HumanoidRootPart")
      local _o8300 = _o8295.Type == "Interaction" and _o8291:GetAilmentFurniture(_o8293.Kind, _o8299 and _o8299.Position) or {}
      if _o8295.Type == "Interaction" and #_o8300 == 0 and _o8291:GetLocation() ~= "housing" then
        _o8291:EnterHouse()
        task.wait(2)
        _o8300 = _o8291:GetAilmentFurniture(_o8293.Kind)
      end
      for _o8301, _o8302 in ipairs(_o8300) do
        if _o8301 > 4 then
          break
        end
        local _o8303 = _o8302.Parent and _o8302:FindFirstChild("PlacementBlock")
        if _o8303 then
          _o8291:TeleportCharacter(_o8303.Position + _o8303.CFrame.LookVector * 4)
          local _o8304 = _o8291:WaitForInteraction(_o8293.Kind, _o8302)
          if _o8304 and _o8291:UseInteraction(_o8304, _o8292) then
            return true
          end
        end
      end
      local _o8305 = _o8291:FindFood(_o8293.Kind)
      if not _o8305 and (not _o8292.pet_unique or _o8295.Type == "Food") then
        local _o8306, _o8307 = _o8291:GetCheapestFood(_o8293.Kind)
        if _o8306 and _o8291:GetMoney() >= _o8307 and _o8291:BuyItem("food", _o8306, 1) == "success" then
          task.wait(1.5)
          _o8305 = _o8291:FindFood(_o8293.Kind)
        end
      end
      if _o8305 and _o8292.pet_unique then
        _o8291:FeedPet(_o8292, _o8305)
        return true
      elseif _o8305 and _o8291:EatFood(_o8305) then
        return true, false, _o8305
      end
    elseif _o8295.Type == "Interior" then
      return _o8291:GetLocation() == _o8295.Destination or _o8291:EnterInterior(_o8295.Destination)
    elseif _o8295.Type == "Area" then
      if _o8291:GetLocation() ~= "MainMap" then
        _o8291:EnterMainMap()
        task.wait(2)
      end
      local _o8308 = _o8291:GetAreaPart(_o8295.Path)
      return _o8308 ~= nil and _o8291:TeleportCharacter(_o8308.Position)
    elseif _o8295.Type == "Skating" then
      return _o8291:StartSkating(10)
    elseif _o8295.Type == "Walk" then
      return true, true
    elseif _o8295.Type == "Ride" then
      local _o8309 = _o8291:FindOwnedItem({"strollers", "transport"})
      if _o8309 then
        _o8291:UseItemOnPet(_o8292, _o8309)
        task.wait(2)
        return true, true
      end
    end
    return false
  end
  _o7626.TeleportLocations = {["Main Map"] = {"MainMap", "Neighborhood/MainDoor"}, Neighborhood = {"Neighborhood", "MainDoor"}, ["My House"] = {"housing", "MainDoor"}, Nursery = {"Nursery", "MainDoor"}, School = {"School", "MainDoor"}, Hospital = {"Hospital", "MainDoor"}, ["Pizza Shop"] = {"PizzaShop", "MainDoor"}, Salon = {"Salon", "MainDoor"}, ["Cat Cafe"] = {"CatCafe", "MainDoor"}, ["Neon Cave"] = {"Cave", "MainDoor"}, ["Pet Shop"] = {"PetShop", "MainDoor"}, ["Toy Shop"] = {"ToyShop", "MainDoor"}, Supermarket = {"Supermarket", "MainDoor"}, ["Baby Shop"] = {"BabyShop", "MainDoor"}, ["Coffee Shop"] = {"CoffeeShop", "MainDoor"}, ["Ice Cream"] = {"IceCream", "MainDoor"}, ["Camping Shop"] = {"CampingShop", "MainDoor"}, ["Beach Shop"] = {"BeachShop", "MainDoor"}, ["Hat Shop"] = {"HatShop", "MainDoor"}, ["Auto Shop"] = {"AutoShop", "MainDoor"}, ["Sky Castle"] = {"SkyCastle", "MainDoor"}, Obbies = {"Obbies", "MainDoor"}, ["Safety Hub"] = {"SafetyHub", "MainDoor"}}
  _o7626.TeleportLocationOrder = {"Main Map", "Neighborhood", "My House", "Nursery", "School", "Hospital", "Pizza Shop", "Salon", "Cat Cafe", "Neon Cave", "Pet Shop", "Toy Shop", "Supermarket", "Baby Shop", "Coffee Shop", "Ice Cream", "Camping Shop", "Beach Shop", "Hat Shop", "Auto Shop", "Sky Castle", "Obbies", "Safety Hub"}
  function _o7626.TeleportToLocation(_o8310, _o8311)
    local _o8312 = _o8310.TeleportLocations[_o8311]
    if not _o8312 then
      return false
    end
    if _o8311 == "My House" then
      return _o8310:EnterHouse()
    end
    return _o8310:EnterInterior(_o8312[1], _o8312[2])
  end
  _o7626.SkatingInterior = "MainMap!Winter26"
  _o7626.SkatingPile = "winter_2026_ice_skating_pile"
  local function _o8313(_o8314, _o8315)
    local _o8316 = _o7629(_o8314, _o8315)
    return _o8316 and require(_o8316)
  end
  local function _o8317(_o8318, _o8319)
    return _o8313(Services.ReplicatedStorage.SharedModules.ContentPacks, {_o8318, "Game", table.unpack(_o8319)})
  end
  local function _o8320(_o8321)
    return _o8313(Services.ReplicatedStorage.new.modules, {"ChristmasGifting", _o8321})
  end
  local function _o8322()
    local _o8323 = Services.Players.LocalPlayer.Character
    return _o8323 and _o8323:FindFirstChild("HumanoidRootPart")
  end
  function _o7626.PlaceCharacter(_o8324, _o8325)
    local _o8326 = _o8322()
    if _o8326 then
      _o8326.CFrame = _o8325
      _o8326.AssemblyLinearVelocity = Vector3.zero
    end
    return _o8326 ~= nil
  end
  function _o7626.GetGingerbread(_o8327)
    local _o8328 = _o8327:GetData()
    return _o8328 and _o8328.gingerbread_2026 or 0
  end
  function _o7626.GetWinterMap(_o8329)
    return _o7629(Services.Workspace, {"InteriorsStreamed", _o8329.SkatingInterior, _o8329.SkatingInterior})
  end
  function _o7626.GetAdventDay(_o8330)
    local _o8331 = _o8330:GetData()
    local _o8332, _o8333 = _o8331 and _o8331.advent_calendar_cycle, _o8331 and _o8331.winter_2026_advent_manager
    if not (_o8332 and _o8333 and type(_o8332.identifier) == "number") then
      return nil, true
    end
    return _o8332.identifier, table.find(_o8333.rewards_claimed or {}, _o8332.identifier) ~= nil
  end
  function _o7626.ClaimAdvent(_o8334, _o8335)
    local _o8336 = _o7629(_o8334:GetWinterMap(), {"AdventCalendar", "Doors", tostring(_o8335), "Face"})
    if not _o8336 then
      return false
    end
    _o8334:PlaceCharacter(_o8336.CFrame * CFrame.new(0, 0, -6))
    task.wait(1)
    return _o8334:CallAsGame(function()
      return _o7627("RouterClient").get("WinterEventAPI/AdventCalendarTryTakeReward"):InvokeServer(_o8335)
    end) == true
  end
  function _o7626.IsSkating(_o8337)
    return _o8337:CallAsGame(function()
      return _o7627("IceSkatingClient").is_skating()
    end) == true
  end
  function _o7626.OwnsIceSkates(_o8338)
    local _o8339 = _o8338:GetData()
    for _o8340, _o8341 in pairs(_o8339 and _o8339.inventory.transport or {}) do
      if _o8341.kind == "ice_skates" then
        return true
      end
    end
    return false
  end
  function _o7626.StartSkating(_o8342, _o8343)
    if not _o8342:OwnsIceSkates() then
      return false
    end
    if _o8342:GetLocation() ~= "MainMap" then
      _o8342:EnterMainMap()
      task.wait(2)
    end
    local _o8344, _o8345 = _o8342:GetWinterMap(), _o8322()
    if not (_o8344 and _o8345) then
      return false
    end
    local _o8346, _o8347
    for _o8348, _o8349 in ipairs(Services.CollectionService:GetTagged("IceSkatingPart")) do
      if _o8349:IsA("BasePart") and _o8349:IsDescendantOf(_o8344) then
        local _o8350 = (_o8349.Position - _o8345.Position).Magnitude
        if not _o8347 or _o8350 < _o8347 then
          _o8346, _o8347 = _o8349, _o8350
        end
      end
    end
    if not _o8346 then
      return false
    end
    _o8342:PlaceCharacter(CFrame.new(_o8346.Position + Vector3.new(0, _o8346.Size.Y / 2 + 3.5, 0)))
    local _o8351 = os.clock()
    while os.clock() - _o8351 < _o8343 do
      if _o8342:IsSkating() then
        return true
      end
      task.wait(0.5)
    end
    return false
  end
  function _o7626.GetGingerbreadMarkers(_o8352)
    local _o8353, _o8354 = {}, _o8352:GetData()
    local _o8355, _o8356, _o8357 = _o8354 and _o8354.winter_2026_ice_skating_manager, _o7629(_o8352:GetWinterMap(), {"Winter2026IceSkating", "GingerbreadMarkers"}), _o8322()
    if not (_o8355 and _o8356 and _o8357) then
      return _o8353
    end
    local _o8358 = _o8355.gingerbread_captured_set_by_interior and _o8355.gingerbread_captured_set_by_interior[_o8352.SkatingInterior] or {}
    for _o8359, _o8360 in ipairs(_o8356:GetChildren()) do
      if not _o8358[_o8360.Name] then
        table.insert(_o8353, _o8360)
      end
    end
    table.sort(_o8353, function(_o8361, _o8362)
      return (_o8361.Position - _o8357.Position).Magnitude < (_o8362.Position - _o8357.Position).Magnitude
    end)
    return _o8353
  end
  function _o7626.GetPilePending(_o8363, _o8364)
    local _o8365 = _o8363:GetData()
    local _o8366 = _o8365 and _o8365.currency_piles_manager and _o8365.currency_piles_manager[_o8364]
    return _o8366 and _o8366.pending or 0
  end
  function _o7626.ClaimPile(_o8367, _o8368)
    for _o8369, _o8370 in ipairs(Services.CollectionService:GetTagged("wrapper:CurrencyPile")) do
      if _o8370:GetAttribute("CurrencyPileId") == _o8368 and _o8370:IsDescendantOf(Services.Workspace) then
        _o8367:PlaceCharacter(CFrame.new(_o8370.Position + Vector3.new(0, 4, 0)))
        task.wait(1)
        return _o8367:CallAsGame(function()
          local _o8371 = _o8313(Services.ReplicatedStorage.new.modules, {"CurrencyPiles", "CurrencyPilesNet"})
          return _o8371.Claim:invoke_server_async(_o8368)
        end) or 0
      end
    end
    return 0
  end
  function _o7626.GetRaceStage(_o8372)
    local _o8373 = _o8372:GetData()
    local _o8374 = _o8373 and _o8373.winter_2026_ice_skating_manager
    local _o8375 = _o8374 and _o8374.race_quest_stages_by_interior
    return _o8375 and _o8375[_o8372.SkatingInterior] or _o8374 and "first_time"
  end
  function _o7626.GetRaceGates(_o8376)
    local _o8377, _o8378 = {}, _o7629(_o8376:GetWinterMap(), {"Winter2026IceSkating", "RaceGates"})
    while _o8378 and _o8378:FindFirstChild(tostring(#_o8377 + 1)) do
      table.insert(_o8377, _o8378[tostring(#_o8377 + 1)])
    end
    return _o8377
  end
  function _o7626.StartRace(_o8379)
    _o8379:CallAsGame(function()
      _o8317("Winter2026", {"IceSkating", "IceSkatingInteriorClient"}).start_time_trial()
    end)
  end
  function _o7626.RedeemRace(_o8380)
    _o8380:CallAsGame(function()
      _o8317("Winter2026", {"IceSkating", "IceSkatingNet"}).RedeemRacingReward:fire_server(_o7626.SkatingInterior)
    end)
  end
  function _o7626.CountGiftsGiven(_o8381)
    local _o8382 = _o8381:GetData()
    local _o8383 = _o8382 and _o8382.winter_2026_gifting_manager
    return _o8383 and _o8381:CountTable(_o8383.given_to or {}) or 0
  end
  function _o7626.GetWrappedGifts(_o8384)
    local _o8385, _o8386, _o8387 = {}, _o8384:GetData(), _o8320("ChristmasGiftingRules")
    for _o8388, _o8389 in pairs(_o8386 and _o8386.inventory.toys or {}) do
      if _o8387.is_wrapped_gift(_o8389.kind) then
        table.insert(_o8385, {Unique = _o8388, Kind = _o8389.kind, Multiplier = _o8387.get_payout(1, _o8389.kind)})
      end
    end
    table.sort(_o8385, function(_o8390, _o8391)
      return _o8390.Multiplier > _o8391.Multiplier
    end)
    return _o8385
  end
  function _o7626.GetKioskPurchasesLeft(_o8392)
    local _o8393 = _o8392:GetData()
    local _o8394, _o8395, _o8396 = _o8393 and _o8393.winter_2026_gifting_manager, _o8320("ChristmasGiftingRules"), _o7627("LiveOpsTime").now()
    if not (_o8394 and _o8395.is_kiosk_open(_o8396)) then
      return 0, 0
    end
    return _o8395.get_kiosk_purchases_left(_o8394.kiosk_bought_today, _o8396), _o8320("ChristmasGiftingConstants").KIOSK_BIG_GIFT_PRICE
  end
  function _o7626.BuyKioskGifts(_o8397, _o8398)
    local _o8399 = Services.CollectionService:GetTagged("furniture:winter_2026_billy_gift_kiosk")[1]
    if not _o8399 then
      return false
    end
    _o8397:PlaceCharacter(CFrame.new(_o8399:GetPivot().Position + Vector3.new(0, 3, 10)))
    task.wait(1.5)
    return _o8397:CallAsGame(function()
      return _o8320("ChristmasGiftingNet").BuyKioskGift:invoke_server_async(_o8398)
    end) == true
  end
  function _o7626.GetBestTree(_o8400)
    local _o8401, _o8402 = _o7627("ClientData").get_data(), Services.Players.LocalPlayer
    local _o8403, _o8404 = _o8401 and _o8401[_o8402.Name] and _o8401[_o8402.Name].winter_2026_gifting_manager, Services.Workspace:FindFirstChild("HouseExteriors")
    if not (_o8403 and _o8404) then
      return nil
    end
    local _o8405, _o8406, _o8407 = _o8320("ChristmasGiftingRules"), _o7627("LiveOpsTime").now(), nil
    for _o8408, _o8409 in ipairs(_o8404:GetChildren()) do
      local _o8410, _o8411 = Services.Players:GetPlayerByUserId(tonumber(_o8409:GetAttribute("OwnerUserId")) or 0), _o8409:FindFirstChild("PetPen", true)
      local _o8412 = _o8410 and _o8401[_o8410.Name] and _o8401[_o8410.Name].winter_2026_gifting_manager
      if _o8410 and _o8410 ~= _o8402 and _o8411 and _o8412 and not _o8405.has_given_to(_o8403.given_to, _o8410.UserId) then
        local _o8413 = _o8405.get_reward(_o8412.given_today, _o8412.received_today, _o8406)
        if not _o8407 or _o8413 > _o8407.Reward then
          _o8407 = {Player = _o8410, Pen = _o8411, Reward = _o8413}
        end
      end
    end
    return _o8407
  end
  function _o7626.GiveWrappedGift(_o8414, _o8415, _o8416)
    _o8414:PlaceCharacter(CFrame.new(_o8415.Pen:GetPivot().Position + Vector3.new(0, 5, 8)))
    task.wait(1.5)
    local _o8417 = _o8414:CallAsGame(function()
      return _o8320("ChristmasGiftingNet").GiveGift:invoke_server_async({recipient_user_id = _o8415.Player.UserId, item_unique = _o8416})
    end)
    return type(_o8417) == "table" and _o8417.success and _o8417.gingerbread or 0
  end
  function _o7626.GetMimicsState(_o8418)
    local _o8419 = _o8317("Prophunt2026", {"PropHuntStateClient"})
    return _o8419.get(), _o8419.get_local()
  end
  function _o7626.IsInMimics(_o8420)
    local _o8421 = _o8420:GetLocation()
    return type(_o8421) == "string" and _o8421:sub(1, 16) == "ProphuntInterior"
  end
  function _o7626.GetMimicsStartsIn(_o8422)
    local _o8423 = _o8422:GetData()
    local _o8424 = _o8423 and _o8423.prophunt_2026_cycle_timestamp
    return _o8424 and _o8424.timestamp and _o8424.timestamp - _o7627("LiveOpsTime").now() or math.huge
  end
  _o7626.MimicsCycle = 600
  _o7626.MimicsJoinWindow = 60
  function _o7626.IsMimicsJoinOpen(_o8425, _o8426)
    local _o8427 = _o8425:GetMimicsStartsIn()
    return _o8427 <= _o8426 or _o8427 >= _o8425.MimicsCycle - _o8425.MimicsJoinWindow
  end
  function _o7626.GoToMimicsJoin(_o8428)
    if _o8428:GetLocation() ~= "Christmas2026ToyShop" and not _o8428:EnterInterior("Christmas2026ToyShop") then
      return false
    end
    local _o8429, _o8430 = _o7629(Services.Workspace, {"Interiors", "Christmas2026ToyShop", "Pedestals", "JoinCircle"}), _o8322()
    if not (_o8429 and _o8430) then
      return false
    end
    if (_o8430.Position - _o8429.Position).Magnitude > 6 then
      _o8428:PlaceCharacter(CFrame.new(_o8429.Position + Vector3.new(0, 4, 0)))
    end
    return true
  end
  function _o7626.HideInMimics(_o8431, _o8432, _o8433)
    local _o8434
    for _o8435, _o8436 in ipairs(Services.Workspace.Interiors:GetChildren()) do
      if _o8436:FindFirstChild("ShelfToys") and _o8436:FindFirstChild("SeekerReleases") then
        _o8434 = _o8436
      end
    end
    if not _o8434 then
      return false
    end
    local _o8437, _o8438 = _o8434:FindFirstChild("PropSlots") and _o8434.PropSlots:FindFirstChild(_o8432 or ""), {}
    for _o8439, _o8440 in ipairs((_o8437 or _o8434.ShelfToys):GetChildren()) do
      local _o8441 = _o8440:IsA("BasePart") and _o8440.Position or _o8440:IsA("Model") and _o8440:GetPivot().Position
      local _o8442 = _o8441 ~= nil
      for _o8443, _o8444 in ipairs(_o8434.SeekerReleases:GetChildren()) do
        _o8442 = _o8442 and (_o8444.Position - _o8441).Magnitude >= _o8433
      end
      if _o8442 then
        table.insert(_o8438, _o8441)
      end
    end
    if #_o8438 == 0 then
      return false
    end
    return _o8431:PlaceCharacter(CFrame.new(_o8438[math.random(#_o8438)] + Vector3.new(0, 3, 0)))
  end
  function _o7626.GetNearestSeekerDistance(_o8445)
    local _o8446, _o8447, _o8448 = _o8317("Prophunt2026", {"PropHuntStateClient"}), _o8322(), math.huge
    for _o8449, _o8450 in ipairs(Services.Players:GetPlayers()) do
      local _o8451, _o8452 = _o8446.get_participant(_o8450), _o8450.Character and _o8450.Character:FindFirstChild("HumanoidRootPart")
      if _o8450 ~= Services.Players.LocalPlayer and _o8451 and _o8451.role == "Seeker" and _o8452 and _o8447 then
        _o8448 = math.min(_o8448, (_o8452.Position - _o8447.Position).Magnitude)
      end
    end
    return _o8448
  end
  function _o7626.PanicMimics(_o8453)
    _o8453:CallAsGame(function()
      _o8317("Prophunt2026", {"ProphuntCharacterController"}).request_panic()
    end)
  end
  function _o7626.GetMimicsTargets(_o8454, _o8455)
    local _o8456, _o8457, _o8458, _o8459 = {}, _o8317("Prophunt2026", {"PropHuntStateClient"}), _o8317("Prophunt2026", {"PropHuntRemoteDisguises"}), Services.Workspace:GetServerTimeNow()
    for _o8460, _o8461 in ipairs(Services.Players:GetPlayers()) do
      local _o8462, _o8463 = _o8457.get_participant(_o8461), tostring(_o8461.UserId)
      if _o8461 ~= Services.Players.LocalPlayer and _o8462 and _o8462.role == "Prop" and _o8459 >= (_o8462.hidden_until or 0) and (_o8455[_o8463] or 0) < os.clock() then
        local _o8464 = _o8458.get_model(_o8461)
        if _o8464 then
          table.insert(_o8456, {Key = _o8463, Model = _o8464})
        end
      end
    end
    for _o8465, _o8466 in pairs(_o8317("Prophunt2026", {"PropHuntNpcPropsClient"}).get_forms()) do
      if (_o8455[tostring(_o8465)] or 0) < os.clock() then
        table.insert(_o8456, {Key = tostring(_o8465), Model = _o8466})
      end
    end
    return _o8456
  end
  function _o7626.SwingAt(_o8467, _o8468)
    local _o8469, _o8470 = _o8468:GetBoundingBox()
    _o8467:PlaceCharacter(CFrame.new(_o8469.Position + Vector3.new(0.5, math.max(_o8470.Y / 2, 1), 0.5)))
    task.wait(0.40000000000000002)
    return _o8467:CallAsGame(function()
      local _o8471 = _o8317("Prophunt2026", {"PropHuntBatClient"})
      if _o8471.can_fire() then
        _o8471.fire()
        return true
      end
      return false
    end) == true
  end
  function _o7626.GetPetMomentSession(_o8472)
    local _o8473 = _o8472:GetData()
    local _o8474 = _o8473 and _o8473.winter_2026_micro_moment_manager
    return _o8474 and _o8474.active_session_id
  end
  function _o7626.GetPetMomentScene(_o8475)
    local _o8476 = Services.Workspace:FindFirstChild("MicroMoments")
    return _o8476 and _o8476:GetChildren()[1]
  end
  function _o7626.GetPetMomentLoot(_o8477, _o8478)
    local _o8479 = {}
    for _o8480, _o8481 in ipairs(_o8478:GetChildren()) do
      if _o8481:IsA("Model") and _o8481:FindFirstChild("Collider") then
        table.insert(_o8479, _o8481:GetPivot().Position)
      end
    end
    return _o8479
  end
  function _o7626.GetPetMomentHome(_o8482, _o8483)
    local _o8484 = _o8483:FindFirstChild("HumanoidRootPart", true)
    return _o8484 and _o8484.Position
  end
  function _o7626.GetPetMomentAreas(_o8485)
    local _o8486 = {}
    if not (_o8485.MomentAreaFolder and #_o8485.MomentAreaFolder:GetChildren() > 0) then
      _o8485.MomentAreaFolder = nil
      for _o8487, _o8488 in ipairs(getnilinstances()) do
        local _o8489, _o8490 = pcall(function()
          return _o8488.Name == "Areas" and _o8488:IsA("Folder")
        end)
        if _o8489 and _o8490 then
          _o8485.MomentAreaFolder = _o8488
          break
        end
      end
    end
    for _o8491, _o8492 in ipairs(_o8485.MomentAreaFolder and _o8485.MomentAreaFolder:GetChildren() or {}) do
      if _o8492:IsA("BasePart") then
        table.insert(_o8486, _o8492.Position)
      end
    end
    return _o8486
  end
  function _o7626.FindPetMomentPrompt(_o8493)
    local _o8494, _o8495 = Services.Workspace:FindFirstChild("MicroMoments"), Services.Players.LocalPlayer.Character
    for _o8496, _o8497 in pairs(_o7627("InteractionsEngine"):get_interactions()) do
      local _o8498 = _o8497.part
      if _o8497.tag == "MinigameForcedStateOverride" and _o8498 and _o8498.Parent and (_o8494 and _o8498:IsDescendantOf(_o8494) or _o8495 and _o8498:IsDescendantOf(_o8495)) then
        return _o8497, _o8495 ~= nil and _o8498:IsDescendantOf(_o8495)
      end
    end
    return nil
  end
  function _o7626.SelectPetMomentPrompt(_o8499, _o8500, _o8501)
    if not _o8501 then
      _o8499:PlaceCharacter(CFrame.new(_o8500.part.Position + _o8500.part.CFrame.LookVector * 4 + Vector3.new(0, 3, 0), _o8500.part.Position))
      task.wait(0.5)
    end
    return _o8499:CallAsGame(function()
      if _o8500.is_disabled and _o8500:is_disabled() then
        return false
      end
      task.spawn(_o8500.on_selected)
      return true
    end) == true
  end
  function _o7626.GetEventShopItems(_o8502)
    if _o7628.EventShop then
      return _o7628.EventShop, _o7628.EventShopItems
    end
    local _o8503, _o8504 = {}, {}
    for _o8505, _o8506 in pairs(_o7627("InventoryDB")) do
      if type(_o8506) == "table" then
        for _o8507, _o8508 in pairs(_o8506) do
          if _o8502:IsUsableEntry(_o8508) and _o8508.currency_id == "gingerbread_2026" and type(_o8508.cost) == "number" and not _o8504[_o8508.name] then
            _o8504[_o8508.name] = {Category = _o8505, Kind = _o8507, Cost = _o8508.cost}
            table.insert(_o8503, _o8508)
          end
        end
      end
    end
    table.sort(_o8503, function(_o8509, _o8510)
      return _o8509.cost < _o8510.cost
    end)
    local _o8511 = {}
    for _o8512, _o8513 in ipairs(_o8503) do
      table.insert(_o8511, _o8513.name)
    end
    _o7628.EventShop, _o7628.EventShopItems = _o8511, _o8504
    return _o8511, _o8504
  end
  function _o7626.CountOwnedKind(_o8514, _o8515, _o8516)
    local _o8517, _o8518 = 0, _o8514:GetData()
    for _o8519, _o8520 in pairs(_o8518 and _o8518.inventory[_o8515] or {}) do
      if _o8520.kind == _o8516 then
        _o8517 = _o8517 + 1
      end
    end
    return _o8517
  end
  return _o7626
end
_o7184["Games/Adopt Me/Loader.lua"] = function(...)
  return function(_o8521)
    local _o8522 = {MainTabGroup = _o8521:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o8521:TabGroup({Name = "Player"}), ThirdTabGroup = _o8521:TabGroup({Name = "Universal"}), FourthTabGroup = _o8521:TabGroup({Name = "Utilities"}), FifthTabGroup = _o8521:TabGroup({Name = "Settings"})}
    local _o8523 = {Farming = _o8522.MainTabGroup:Tab({Name = "Farming", Image = "rbxassetid://10734965572"}), Rewards = _o8522.MainTabGroup:Tab({Name = "Rewards", Image = "rbxassetid://10723396402"}), Events = _o8522.MainTabGroup:Tab({Name = "Events", Image = "rbxassetid://10734966248"}), Cosmetics = _o8522.MainTabGroup:Tab({Name = "Cosmetics", Image = "rbxassetid://95936003104347"}), Player = _o8522.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o8522.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o8522.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o8522.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o8522.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o8522.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o8522.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o8522.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o8522.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o8522.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o8524 = {["Pet Farm"] = _o8523.Farming:Section({Side = "Left"}), ["Webhooks"] = _o8523.Farming:Section({Side = "Left"}), ["Pet Pen"] = _o8523.Farming:Section({Side = "Right"}), ["Egg Farm"] = _o8523.Farming:Section({Side = "Right"}), ["Neon Fusion"] = _o8523.Farming:Section({Side = "Right"}), ["Rewards"] = _o8523.Rewards:Section({Side = "Left"}), ["Job Farm"] = _o8523.Rewards:Section({Side = "Right"}), ["Trade Collector"] = _o8523.Rewards:Section({Side = "Right"}), ["Gingerbread Farm"] = _o8523.Events:Section({Side = "Left"}), ["Gift Giving"] = _o8523.Events:Section({Side = "Left"}), ["Pet Moments"] = _o8523.Events:Section({Side = "Left"}), ["Mistletoe Mimics"] = _o8523.Events:Section({Side = "Right"}), ["Event Shop"] = _o8523.Events:Section({Side = "Right"}), ["Item Unlocker"] = _o8523.Cosmetics:Section({Side = "Left"}), ["Pet Appearance"] = _o8523.Cosmetics:Section({Side = "Left"}), ["Pet Spawner"] = _o8523.Cosmetics:Section({Side = "Right"}), ["Pet Effects"] = _o8523.Cosmetics:Section({Side = "Right"}), ["Character Cosmetics"] = _o8523.Cosmetics:Section({Side = "Right"}), ["Client Movement"] = _o8523.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Vehicle Movement"] = _o8523.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Vehicle Movement"}}), ["Combat Movement"] = _o8523.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o8523.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o8523.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Vehicle Teleports"] = _o8523.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Vehicle Teleports"}}), ["Game Teleports"] = _o8523.Teleport:Section({Side = "Right"}), ["Waypoints"] = _o8523.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Extrasensory Perception"] = _o8523.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o8523.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o8523.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o8523.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o8523.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o8523.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o8523.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o8523.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o8523.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o8523.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o8523.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o8523.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o8523.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o8523.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o8523.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o8523.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o8523.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o8523.Server:Section({Side = "Left"}), ["Server Information"] = _o8523.Server:Section({Side = "Left"}), ["Player Information"] = _o8523.Server:Section({Side = "Left"}), ["Staff Watch"] = _o8523.Server:Section({Side = "Right"}), ["Server Logs"] = _o8523.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o8523.Server:Section({Side = "Right"}), ["Developer Mode"] = _o8523.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o8523.Debug:Section({Side = "Right"}), ["Log Reports"] = _o8523.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o8523.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o8523.Settings:Section({Side = "Right"})}
    return {TabGroups = _o8522, AvailableTabs = _o8523, Sections = _o8524}
  end
end
_o7184["Games/Adopt Me/Pre.lua"] = function(...)
  getgenv().AdoptMeLibrary = require("Games/Adopt Me/Library/AdoptMeLibrary.lua")
  AdoptMeLibrary:DisableErrorReports()
end
if type(_o7182) == "function" then
  _o7182(_o7184, _o7183, _o7185, _o7186)
end
return true
