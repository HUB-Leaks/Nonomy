local _o7107 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o7108 = {}
local _o7109 = {}
local _o7110 = {["Games/Plants VS Brainrots/Features/Brainrot Defense.lua"] = "Brainrot Defense", ["Games/Plants VS Brainrots/Features/Brainrot Management.lua"] = "Brainrot Management", ["Games/Plants VS Brainrots/Features/Game Teleports.lua"] = "Game Teleports", ["Games/Plants VS Brainrots/Features/Garden Planting.lua"] = "Garden Planting", ["Games/Plants VS Brainrots/Features/Pack Opening.lua"] = "Pack Opening", ["Games/Plants VS Brainrots/Features/Plant Care.lua"] = "Plant Care", ["Games/Plants VS Brainrots/Features/Plot Upgrades.lua"] = "Plot Upgrades", ["Games/Plants VS Brainrots/Features/Shop Automation.lua"] = "Shop Automation"}
local _o7111 = {["Games/Plants VS Brainrots/Features/Brainrot Defense.lua"] = {}, ["Games/Plants VS Brainrots/Features/Brainrot Management.lua"] = {}, ["Games/Plants VS Brainrots/Features/Game Teleports.lua"] = {}, ["Games/Plants VS Brainrots/Features/Garden Planting.lua"] = {"hookfunction", "getgc"}, ["Games/Plants VS Brainrots/Features/Pack Opening.lua"] = {}, ["Games/Plants VS Brainrots/Features/Plant Care.lua"] = {"hookfunction", "getgc"}, ["Games/Plants VS Brainrots/Features/Plot Upgrades.lua"] = {}, ["Games/Plants VS Brainrots/Features/Shop Automation.lua"] = {}}
_o7109["Games/Plants VS Brainrots/Features/Brainrot Defense.lua"] = function(...)
  local _o7112 = "Brainrot Defense"
  Sections[_o7112]:Toggle({Name = "Enable Auto Kill Brainrots", KeybindEnabled = true, Default = false, Callback = function(_o7113)
    if not _o7113 then
      Utility:KillMaidInstance("AutoKillBrainrots")
      return
    end
    Maid.AutoKillBrainrots = task.spawn(function()
      local _o7114 = false
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Kill_Brainrots"].State do
        local _o7115, _o7116, _o7117 = NonomyLibrary:ReturnFeatures(), PVBLibrary:GetClosestBrainrot(), PVBLibrary:GetBat() ~= nil
        if _o7116 and not _o7117 and not _o7114 then
          Utility:Notify(false, "You don't have a bat!")
        end
        _o7114 = not _o7117
        if _o7116 and _o7117 then
          PVBLibrary:AttackBrainrot(_o7116, _o7115["Approach_Mode"]:GetSelected(), _o7115["Attack_Timeout"]:GetValue())
        end
        task.wait(_o7115["Attack_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7112]:Slider({Name = "Attack Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.20000000000000001, Callback = function(_o7118)
  end}, "WriteHere")
  Sections[_o7112]:Slider({Name = "Attack Timeout", DisplayMethod = "Round", Minimum = 1, Maximum = 60, Default = 15, Callback = function(_o7119)
  end}, "WriteHere")
  Sections[_o7112]:Dropdown({Name = "Approach Mode", Search = false, Multi = false, Required = true, Options = PVBLibrary.KillModes, Default = 1, Callback = function(_o7120)
  end}, "WriteHere")
  Sections[_o7112]:Divider()
  Sections[_o7112]:Toggle({Name = "Enable Auto Kill Boss", KeybindEnabled = true, Default = false, Callback = function(_o7121)
    if not _o7121 then
      Utility:KillMaidInstance("AutoKillBoss")
      return
    end
    Maid.AutoKillBoss = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Kill_Boss"].State do
        local _o7122, _o7123 = NonomyLibrary:ReturnFeatures(), PVBLibrary:GetBoss()
        if _o7123 then
          if _o7122["Freeze_Boss_First"].State then
            PVBLibrary:FreezeBoss(_o7123)
          end
          PVBLibrary:AttackBrainrot(_o7123, _o7122["Boss_Approach_Mode"]:GetSelected(), _o7122["Boss_Attack_Timeout"]:GetValue())
        end
        task.wait(_o7122["Boss_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7112]:CheckBox({Name = "Freeze Boss First", Default = false, Callback = function(_o7124)
  end}, "WriteHere")
  Sections[_o7112]:Slider({Name = "Boss Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o7125)
  end}, "WriteHere")
  Sections[_o7112]:Slider({Name = "Boss Attack Timeout", DisplayMethod = "Round", Minimum = 1, Maximum = 120, Default = 30, Callback = function(_o7126)
  end}, "WriteHere")
  Sections[_o7112]:Dropdown({Name = "Boss Approach Mode", Search = false, Multi = false, Required = true, Options = PVBLibrary.KillModes, Default = 1, Callback = function(_o7127)
  end}, "WriteHere")
end
_o7109["Games/Plants VS Brainrots/Features/Brainrot Management.lua"] = function(...)
  local _o7128 = "Brainrot Management"
  Sections[_o7128]:Toggle({Name = "Enable Auto Equip Best Brainrots", KeybindEnabled = true, Default = false, Callback = function(_o7129)
    if not _o7129 then
      Utility:KillMaidInstance("AutoEquipBestBrainrots")
      return
    end
    Maid.AutoEquipBestBrainrots = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Equip_Best_Brainrots"].State do
        PVBLibrary:EquipBestBrainrots()
        task.wait(NonomyLibrary:ReturnFeatures()["Equip_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7128]:Slider({Name = "Equip Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 300, Default = 5, Callback = function(_o7130)
  end}, "WriteHere")
  Sections[_o7128]:Divider()
  Sections[_o7128]:Toggle({Name = "Enable Auto Sell Inventory", KeybindEnabled = true, Default = false, Callback = function(_o7131)
    if not _o7131 then
      Utility:KillMaidInstance("AutoSellInventory")
      return
    end
    Maid.AutoSellInventory = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Sell_Inventory"].State do
        local _o7132 = NonomyLibrary:ReturnFeatures()
        if _o7132["Keep_Best_Brainrots"].State then
          PVBLibrary:EquipBestBrainrots()
          task.wait(1)
        end
        PVBLibrary:SellInventory(_o7132["Sell_Limited_Brainrots"].State)
        task.wait(_o7132["Sell_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7128]:CheckBox({Name = "Keep Best Brainrots", Default = true, Callback = function(_o7133)
  end}, "WriteHere")
  Sections[_o7128]:CheckBox({Name = "Sell Limited Brainrots", Default = false, Callback = function(_o7134)
  end}, "WriteHere")
  Sections[_o7128]:Slider({Name = "Sell Interval", DisplayMethod = "Tenths", Minimum = 1, Maximum = 600, Default = 60, Callback = function(_o7135)
  end}, "WriteHere")
end
_o7109["Games/Plants VS Brainrots/Features/Game Teleports.lua"] = function(...)
  local _o7136 = "Game Teleports"
  Sections[_o7136]:Button({Name = "Teleport To Location", KeybindEnabled = true, Callback = function()
    local _o7137 = PVBLibrary:GetTeleportPosition(NonomyLibrary:ReturnFeatures()["Teleport_Location"]:GetSelected())
    if not PVBLibrary:TeleportNear(_o7137) then
      Utility:Notify(false, "Couldn't find that location!")
    end
  end}, "WriteHere")
  Sections[_o7136]:Dropdown({Name = "Teleport Location", Search = true, Multi = false, Required = true, Options = PVBLibrary.TeleportNames, Default = 1, Callback = function(_o7138)
  end}, "WriteHere")
end
_o7109["Games/Plants VS Brainrots/Features/Garden Planting.lua"] = function(...)
  local _o7139 = "Garden Planting"
  Sections[_o7139]:Toggle({Name = "Enable Auto Plant Best Seed", KeybindEnabled = true, Default = false, PremiumFeature = true, Callback = function(_o7140)
    if not _o7140 then
      Utility:KillMaidInstance("AutoPlantBestSeed")
      Utility:KillMaidInstance("AutoPlantBestSeedNotifications")
      Utility:KillMaidInstance("AutoPlantBestSeedRaycast")
      return
    end
    if not getgc or not hookfunction then
      Utility:Notify(false, "Your executor doesn't support auto planting!")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Plant_Best_Seed"]:UpdateState(false, true)
      return
    end
    local _o7141, _o7142 = {}, nil
    Utility:KillMaidInstance("AutoPlantBestSeedRaycast")
    Maid.AutoPlantBestSeedRaycast = PVBLibrary:HookRaycast(_o7141)
    Maid.AutoPlantBestSeedNotifications = PVBLibrary:TrackNotifications(function(_o7143)
      _o7142 = _o7143
    end)
    Maid.AutoPlantBestSeed = task.spawn(function()
      local _o7144
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Plant_Best_Seed"].State do
        local _o7145 = NonomyLibrary:ReturnFeatures()
        local _o7146, _o7147 = PVBLibrary:PlantBestSeed(_o7145["Replace_Weaker_Plants"].State, _o7141, _o7142)
        if _o7147 and _o7147 ~= _o7144 and _o7145["Notify_Planting_Problems"].State then
          Utility:Notify(false, _o7147)
        end
        _o7144 = _o7147
        if not _o7146 then
          task.wait(_o7145["Planting_Interval"]:GetValue())
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7139]:CheckBox({Name = "Replace Weaker Plants", Default = false, PremiumFeature = true, Callback = function(_o7148)
  end}, "WriteHere")
  Sections[_o7139]:CheckBox({Name = "Notify Planting Problems", Default = true, PremiumFeature = true, Callback = function(_o7149)
  end}, "WriteHere")
  Sections[_o7139]:Slider({Name = "Planting Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, PremiumFeature = true, Callback = function(_o7150)
  end}, "WriteHere")
end
_o7109["Games/Plants VS Brainrots/Features/Pack Opening.lua"] = function(...)
  local _o7151 = "Pack Opening"
  Sections[_o7151]:Toggle({Name = "Enable Auto Open Card Packs", KeybindEnabled = true, Default = false, PremiumFeature = true, Callback = function(_o7152)
    if not _o7152 then
      Utility:KillMaidInstance("AutoOpenCardPacks")
      return
    end
    Maid.AutoOpenCardPacks = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Card_Packs"].State do
        for _o7153, _o7154 in ipairs(PVBLibrary:GetPackTools()) do
          local _o7155 = NonomyLibrary:ReturnFeatures()
          if not _o7155["Enable_Auto_Open_Card_Packs"].State then
            break
          end
          if PVBLibrary:EquipTool(_o7154) then
            PVBLibrary:FireRemote("OpenHeldPack")
            task.wait(_o7155["Pack_Open_Delay"]:GetValue())
            PVBLibrary:ClosePackGui()
          end
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Pack_Open_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7151]:Slider({Name = "Pack Open Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 120, Default = 1, PremiumFeature = true, Callback = function(_o7156)
  end}, "WriteHere")
  Sections[_o7151]:Slider({Name = "Pack Open Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 1, PremiumFeature = true, Callback = function(_o7157)
  end}, "WriteHere")
  Sections[_o7151]:Divider()
  Sections[_o7151]:Toggle({Name = "Enable Auto Open Eggs", KeybindEnabled = true, Default = false, PremiumFeature = true, Callback = function(_o7158)
    if not _o7158 then
      Utility:KillMaidInstance("AutoOpenEggs")
      return
    end
    Maid.AutoOpenEggs = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Eggs"].State do
        for _o7159, _o7160 in ipairs(PVBLibrary:GetEggTools()) do
          local _o7161 = NonomyLibrary:ReturnFeatures()
          if not _o7161["Enable_Auto_Open_Eggs"].State then
            break
          end
          if PVBLibrary:EquipTool(_o7160) then
            PVBLibrary:FireRemote("OpenEgg")
            task.wait(_o7161["Egg_Open_Delay"]:GetValue())
            PVBLibrary:SkipEggOpening()
          end
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Egg_Open_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7151]:Slider({Name = "Egg Open Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 120, Default = 1, PremiumFeature = true, Callback = function(_o7162)
  end}, "WriteHere")
  Sections[_o7151]:Slider({Name = "Egg Open Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 1, PremiumFeature = true, Callback = function(_o7163)
  end}, "WriteHere")
end
_o7109["Games/Plants VS Brainrots/Features/Plant Care.lua"] = function(...)
  local _o7164 = "Plant Care"
  Sections[_o7164]:Toggle({Name = "Enable Auto Water Seeds", KeybindEnabled = true, Default = false, Callback = function(_o7165)
    if not _o7165 then
      Utility:KillMaidInstance("AutoWaterSeeds")
      return
    end
    Maid.AutoWaterSeeds = task.spawn(function()
      local _o7166
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Water_Seeds"].State do
        local _o7167 = NonomyLibrary:ReturnFeatures()
        local _o7168, _o7169 = PVBLibrary:WaterSlowestSeed(_o7167["Minimum_Time_Left"]:GetValue())
        if _o7169 and _o7169 ~= _o7166 then
          Utility:Notify(false, _o7169)
        end
        _o7166 = _o7169
        if not _o7168 then
          task.wait(_o7167["Water_Interval"]:GetValue())
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7164]:Slider({Name = "Minimum Time Left", DisplayMethod = "Round", Minimum = 0, Maximum = 600, Default = 30, Callback = function(_o7170)
  end}, "WriteHere")
  Sections[_o7164]:Slider({Name = "Water Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 1, Callback = function(_o7171)
  end}, "WriteHere")
  Sections[_o7164]:Divider()
  Sections[_o7164]:Toggle({Name = "Enable Auto Use EXP Items", KeybindEnabled = true, Default = false, Callback = function(_o7172)
    if not _o7172 then
      Utility:KillMaidInstance("AutoUseExpItems")
      return
    end
    Maid.AutoUseExpItems = task.spawn(function()
      local _o7173
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Use_EXP_Items"].State do
        local _o7174 = NonomyLibrary:ReturnFeatures()
        local _o7175, _o7176 = PVBLibrary:UseExpItem(_o7174["EXP_Target"]:GetSelected(), _o7174["Selected_EXP_Items"]:GetOptions())
        if _o7176 and _o7176 ~= _o7173 then
          Utility:Notify(false, _o7176)
        end
        _o7173 = _o7176
        if not _o7175 then
          task.wait(_o7174["EXP_Interval"]:GetValue())
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7164]:Slider({Name = "EXP Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 1, Callback = function(_o7177)
  end}, "WriteHere")
  Sections[_o7164]:Dropdown({Name = "EXP Target", Search = false, Multi = false, Required = true, Options = PVBLibrary.ExpTargetModes, Default = 1, Callback = function(_o7178)
  end}, "WriteHere")
  Sections[_o7164]:Dropdown({Name = "Selected EXP Items", Search = true, Multi = true, Required = false, Options = PVBLibrary:GetExpItemNames(), Default = {}, Callback = function(_o7179)
  end}, "WriteHere")
  Sections[_o7164]:Divider()
  Sections[_o7164]:Toggle({Name = "Enable Auto Balance Lanes", KeybindEnabled = true, Default = false, Callback = function(_o7180)
    if not _o7180 then
      Utility:KillMaidInstance("AutoBalanceLanes")
      Utility:KillMaidInstance("AutoBalanceLanesRaycast")
      return
    end
    if not getgc or not hookfunction then
      Utility:Notify(false, "Your executor doesn't support replanting!")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Balance_Lanes"]:UpdateState(false, true)
      return
    end
    local _o7181 = {}
    Utility:KillMaidInstance("AutoBalanceLanesRaycast")
    Maid.AutoBalanceLanesRaycast = PVBLibrary:HookRaycast(_o7181)
    Maid.AutoBalanceLanes = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Balance_Lanes"].State do
        local _o7182 = NonomyLibrary:ReturnFeatures()
        local _o7183, _o7184 = PVBLibrary:BalanceLanes(_o7182["Balance_Tolerance"]:GetValue(), _o7181)
        if _o7184 then
          Utility:Notify(false, _o7184)
          _o7182["Enable_Auto_Balance_Lanes"]:UpdateState(false, true)
          return
        end
        if not _o7183 then
          task.wait(_o7182["Balance_Interval"]:GetValue())
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7164]:Button({Name = "Show Lane DPS", KeybindEnabled = true, Callback = function()
    Utility:Notify("Lane DPS", PVBLibrary:GetLaneReport(), 10)
  end}, "WriteHere")
  Sections[_o7164]:Slider({Name = "Balance Tolerance", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 15, Callback = function(_o7185)
  end}, "WriteHere")
  Sections[_o7164]:Slider({Name = "Balance Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o7186)
  end}, "WriteHere")
end
_o7109["Games/Plants VS Brainrots/Features/Plot Upgrades.lua"] = function(...)
  local _o7187 = "Plot Upgrades"
  Sections[_o7187]:Toggle({Name = "Enable Auto Buy Platforms", KeybindEnabled = true, Default = false, Callback = function(_o7188)
    if not _o7188 then
      Utility:KillMaidInstance("AutoBuyPlatforms")
      return
    end
    Maid.AutoBuyPlatforms = task.spawn(function()
      local _o7189 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Platforms"].State do
        local _o7190, _o7191, _o7192 = NonomyLibrary:ReturnFeatures(), PVBLibrary:BuyNextPlatform(_o7189)
        if not _o7191 and PVBLibrary:GetPlot() and not PVBLibrary:GetNextPlatform() then
          Utility:Notify(false, _o7192)
          _o7190["Enable_Auto_Buy_Platforms"]:UpdateState(false, true)
          return
        end
        if not _o7191 then
          task.wait(_o7190["Platform_Interval"]:GetValue())
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7187]:Slider({Name = "Platform Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 300, Default = 1, Callback = function(_o7193)
  end}, "WriteHere")
  Sections[_o7187]:Divider()
  Sections[_o7187]:Toggle({Name = "Enable Auto Buy Rows", KeybindEnabled = true, Default = false, Callback = function(_o7194)
    if not _o7194 then
      Utility:KillMaidInstance("AutoBuyRows")
      return
    end
    Maid.AutoBuyRows = task.spawn(function()
      local _o7195 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Rows"].State do
        local _o7196, _o7197, _o7198 = NonomyLibrary:ReturnFeatures(), PVBLibrary:BuyNextRow(_o7195)
        if not _o7197 and PVBLibrary:GetPlot() and not PVBLibrary:GetNextRow() then
          Utility:Notify(false, _o7198)
          _o7196["Enable_Auto_Buy_Rows"]:UpdateState(false, true)
          return
        end
        if not _o7197 then
          task.wait(_o7196["Row_Interval"]:GetValue())
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7187]:Slider({Name = "Row Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 300, Default = 1, Callback = function(_o7199)
  end}, "WriteHere")
  Sections[_o7187]:Divider()
  Sections[_o7187]:Toggle({Name = "Enable Auto Rebirth", KeybindEnabled = true, Default = false, Callback = function(_o7200)
    if not _o7200 then
      Utility:KillMaidInstance("AutoRebirth")
      return
    end
    Maid.AutoRebirth = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Rebirth"].State do
        local _o7201, _o7202, _o7203 = NonomyLibrary:ReturnFeatures(), PVBLibrary:Rebirth()
        if PVBLibrary:IsMaxRebirth() then
          Utility:Notify(false, _o7203 or "Max rebirths reached.")
          _o7201["Enable_Auto_Rebirth"]:UpdateState(false, true)
          return
        end
        task.wait(_o7201["Rebirth_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7187]:Slider({Name = "Rebirth Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 500, Default = 1, Callback = function(_o7204)
  end}, "WriteHere")
end
_o7109["Games/Plants VS Brainrots/Features/Shop Automation.lua"] = function(...)
  local _o7205 = "Shop Automation"
  Sections[_o7205]:Toggle({Name = "Enable Auto Buy Seeds", KeybindEnabled = true, Default = false, Callback = function(_o7206)
    if not _o7206 then
      Utility:KillMaidInstance("AutoBuySeeds")
      return
    end
    Maid.AutoBuySeeds = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Seeds"].State do
        local _o7207, _o7208 = NonomyLibrary:ReturnFeatures(), nil
        if not _o7207["Buy_Every_Seed"].State then
          _o7208 = {}
          for _o7209, _o7210 in pairs(_o7207["Buy_Seed_Items"]:GetOptions()) do
            _o7208[_o7209] = _o7210 or nil
          end
        end
        PVBLibrary:BuyStock("Seeds", _o7208, _o7207["Seed_Buy_Delay"]:GetValue())
        task.wait(_o7207["Seed_Buy_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7205]:CheckBox({Name = "Buy Every Seed", Default = false, Callback = function(_o7211)
  end}, "WriteHere")
  Sections[_o7205]:Slider({Name = "Seed Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o7212)
  end}, "WriteHere")
  Sections[_o7205]:Slider({Name = "Seed Buy Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.20000000000000001, Callback = function(_o7213)
  end}, "WriteHere")
  Sections[_o7205]:Dropdown({Name = "Buy Seed Items", Search = true, Multi = true, Required = false, Options = PVBLibrary:GetSeedNames(), Default = {}, Callback = function(_o7214)
  end}, "WriteHere")
  Sections[_o7205]:Divider()
  Sections[_o7205]:Toggle({Name = "Enable Auto Buy Gears", KeybindEnabled = true, Default = false, Callback = function(_o7215)
    if not _o7215 then
      Utility:KillMaidInstance("AutoBuyGears")
      return
    end
    Maid.AutoBuyGears = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Gears"].State do
        local _o7216, _o7217 = NonomyLibrary:ReturnFeatures(), nil
        if not _o7216["Buy_Every_Gear"].State then
          _o7217 = {}
          for _o7218, _o7219 in pairs(_o7216["Buy_Gear_Items"]:GetOptions()) do
            _o7217[_o7218] = _o7219 or nil
          end
        end
        PVBLibrary:BuyStock("Gears", _o7217, _o7216["Gear_Buy_Delay"]:GetValue())
        task.wait(_o7216["Gear_Buy_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7205]:CheckBox({Name = "Buy Every Gear", Default = false, Callback = function(_o7220)
  end}, "WriteHere")
  Sections[_o7205]:Slider({Name = "Gear Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o7221)
  end}, "WriteHere")
  Sections[_o7205]:Slider({Name = "Gear Buy Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.20000000000000001, Callback = function(_o7222)
  end}, "WriteHere")
  Sections[_o7205]:Dropdown({Name = "Buy Gear Items", Search = true, Multi = true, Required = false, Options = PVBLibrary:GetGearNames(), Default = {}, Callback = function(_o7223)
  end}, "WriteHere")
end
_o7109["Games/Plants VS Brainrots/Library/PVBLibrary.lua"] = function(...)
  local _o7224 = {}
  _o7224.TeleportNames = {"My Plot", "Seed Shop", "Gear Shop", "Sell Shop", "Plant Extractor", "Fuse Machine", "Plant Fuse Machine", "Mutation Machine", "Morphed", "Dumpster", "Daily Island", "Boom Boom Boxini", "Fishing", "Admin Chest", "Ascended"}
  _o7224.KillModes = {"Teleport", "Walk"}
  _o7224.ExpTargetModes = {"Nearest Plant", "Best Plant", "Weakest Plant", "Lowest Level", "Closest To Level Up"}
  _o7224.PurchasePayloads = {function(_o7225)
    return _o7225.Name
  end, function(_o7226)
      return tonumber(_o7226.Name)
    end}
  local _o7227, _o7228, _o7229, _o7230 = {["Plant Extractor"] = {"ScriptedMap", "CenterIsland", "Machines", "PlantExtractor"}, ["Fuse Machine"] = {"ScriptedMap", "CenterIsland", "Machines", "FuseMachine"}, ["Plant Fuse Machine"] = {"ScriptedMap", "CenterIsland", "Machines", "PlantFuseMachineEvent"}, ["Mutation Machine"] = {"ScriptedMap", "CenterIsland", "Machines", "MutationMachine"}, ["Morphed"] = {"ScriptedMap", "CenterIsland", "Machines", "Morphed"}, ["Dumpster"] = {"ScriptedMap", "CenterIsland", "Machines", "Dumpster"}, ["Daily Island"] = {"ScriptedMap", "CenterIsland", "Dailys", "DailyIsland"}, ["Boom Boom Boxini"] = {"ScriptedMap", "CenterIsland", "CentralStand", "Boom Boom Boxini"}, ["Fishing"] = {"ScriptedMap", "CenterIsland", "FishingNPC", "Fishing"}, ["Admin Chest"] = {"ScriptedMap", "AdminChest"}, ["Ascended"] = {"ScriptedMap", "Ascended"}}, {["Seed Shop"] = "SeedsTP", ["Gear Shop"] = "GearTP", ["Sell Shop"] = "SellTP"}, {Seeds = "Seeds", Gears = "Gears"}, {Seeds = "BuyItem", Gears = "BuyGear"}
  local function _o7231(_o7232)
    local _o7233 = Services.ReplicatedStorage
    for _o7234 in string.gmatch(_o7232, "[^/]+") do
      _o7233 = _o7233 and _o7233:FindFirstChild(_o7234)
    end
    if not _o7233 then
      return nil
    end
    local _o7235, _o7236 = pcall(require, _o7233)
    return _o7235 and _o7236 or nil
  end
  local function _o7237()
    local _o7238 = Utility:GetPlayer()
    return {_o7238.Character, _o7238:FindFirstChildOfClass("Backpack")}
  end
  local function _o7239(_o7240)
    local _o7241 = Services.ReplicatedStorage:FindFirstChild("Assets")
    local _o7242, _o7243 = _o7241 and _o7241:FindFirstChild(_o7240), {}
    for _o7244, _o7245 in ipairs(_o7242 and _o7242:GetChildren() or {}) do
      _o7243[_o7245.Name] = true
    end
    return _o7243
  end
  local function _o7246(_o7247)
    local _o7248, _o7249 = _o7231("Modules/Registries/" .. _o7247), {}
    for _o7250 in pairs(typeof(_o7248) == "table" and _o7248 or {}) do
      if typeof(_o7250) == "string" then
        table.insert(_o7249, _o7250)
      end
    end
    table.sort(_o7249)
    return _o7249
  end
  function _o7224.GetRemote(_o7251, _o7252)
    local _o7253 = Services.ReplicatedStorage:FindFirstChild("Remotes")
    for _o7254 in string.gmatch(_o7252, "[^/]+") do
      _o7253 = _o7253 and _o7253:FindFirstChild(_o7254)
    end
    return _o7253
  end
  function _o7224.FireRemote(_o7255, _o7256, ...)
    local _o7257 = _o7255:GetRemote(_o7256)
    if not _o7257 then
      return false
    end
    _o7257:FireServer(...)
    return true
  end
  function _o7224.TeleportNear(_o7258, _o7259)
    local _o7260 = Utility:GetHumanoidRootPart()
    if not _o7260 or not _o7259 then
      return false
    end
    _o7260.CFrame = CFrame.new(_o7259 + Vector3.new(0, 3, 0))
    return true
  end
  function _o7224.ParseToolName(_o7261, _o7262)
    return (string.gsub(_o7262, "^%[x?%d+%]%s*", ""))
  end
  function _o7224.GetTools(_o7263, _o7264)
    local _o7265 = {}
    for _o7266, _o7267 in ipairs(_o7237()) do
      for _o7268, _o7269 in ipairs(_o7267 and _o7267:GetChildren() or {}) do
        if _o7269:IsA("Tool") and _o7264(_o7269, _o7263:ParseToolName(_o7269.Name)) then
          table.insert(_o7265, _o7269)
        end
      end
    end
    return _o7265
  end
  function _o7224.EquipTool(_o7270, _o7271)
    local _o7272 = Utility:GetHumanoid()
    if not _o7272 or not _o7271 or not _o7271.Parent then
      return false
    end
    if _o7271.Parent ~= Utility:GetCharacter() then
      _o7272:EquipTool(_o7271)
      task.wait(0.20000000000000001)
    end
    return _o7271.Parent == Utility:GetCharacter()
  end
  function _o7224.GetPlot(_o7273)
    local _o7274, _o7275 = Services.Workspace:FindFirstChild("Plots"), Utility:GetPlayer().UserId
    for _o7276, _o7277 in ipairs(_o7274 and _o7274:GetChildren() or {}) do
      if tonumber(_o7277:GetAttribute("Owner")) == _o7275 then
        return _o7277
      end
    end
    return nil
  end
  function _o7224.GetSeedNames(_o7278)
    return _o7246("SeedRegistry")
  end
  function _o7224.GetGearNames(_o7279)
    local _o7280 = {}
    for _o7281 in pairs(_o7239("Gears")) do
      table.insert(_o7280, _o7281)
    end
    table.sort(_o7280)
    return #_o7280 > 0 and _o7280 or _o7246("GearRegistry")
  end
  function _o7224.GetShopSlots(_o7282, _o7283)
    local _o7284, _o7285 = {}, Utility:GetUserInterface():FindFirstChild("Main")
    local _o7286 = _o7285 and _o7285:FindFirstChild(_o7229[_o7283])
    local _o7287 = _o7286 and _o7286:FindFirstChildWhichIsA("ScrollingFrame", true)
    for _o7288, _o7289 in ipairs(_o7287 and _o7287:GetChildren() or {}) do
      local _o7290 = _o7289:FindFirstChild("Stock")
      if _o7290 and _o7290:IsA("TextLabel") then
        _o7284[_o7289.Name] = _o7289
      end
    end
    return _o7284
  end
  function _o7224.GetSlotStock(_o7291, _o7292)
    local _o7293 = _o7292 and _o7292.Parent and _o7292:FindFirstChild("Stock")
    return _o7293 and tonumber((string.gsub(string.match(_o7293.Text, "[%d,]+") or "", ",", ""))) or 0
  end
  function _o7224.BuyItem(_o7294, _o7295, _o7296)
    return _o7294:FireRemote(_o7230[_o7295], _o7296, true)
  end
  function _o7224.IsItemSelected(_o7297, _o7298, _o7299, _o7300)
    if not _o7298 then
      return true
    end
    local _o7301 = _o7300:FindFirstChild("Title")
    return _o7298[_o7299] or _o7301 and _o7301:IsA("TextLabel") and _o7298[_o7301.Text] or false
  end
  function _o7224.BuyStock(_o7302, _o7303, _o7304, _o7305)
    local _o7306 = 0
    for _o7307, _o7308 in pairs(_o7302:GetShopSlots(_o7303)) do
      if _o7302:IsItemSelected(_o7304, _o7307, _o7308) then
        local _o7309 = _o7302:GetSlotStock(_o7308)
        while _o7309 > 0 do
          if not _o7302:BuyItem(_o7303, _o7307) then
            return _o7306
          end
          task.wait(_o7305 or 0.20000000000000001)
          local _o7310 = _o7302:GetSlotStock(_o7308)
          if _o7310 >= _o7309 then
            break
          end
          _o7306 = _o7306 + (_o7309 - _o7310)
          _o7309 = _o7310
        end
      end
    end
    return _o7306
  end
  function _o7224.GetPopupButton(_o7311)
    for _o7312, _o7313 in ipairs(Utility:GetUserInterface():GetDescendants()) do
      if _o7313.Name == "Yes" and _o7313.Parent and _o7313.Parent.Name == "Buttons" then
        local _o7314 = _o7313:IsA("GuiButton") and _o7313 or _o7313:FindFirstChildWhichIsA("GuiButton")
        if _o7314 and _o7314.Visible then
          return _o7314
        end
      end
    end
    return nil
  end
  function _o7224.ConfirmPopup(_o7315, _o7316)
    local _o7317, _o7318 = os.clock(), _o7315:GetPopupButton()
    while not _o7318 and os.clock() - _o7317 < (_o7316 or 0) do
      task.wait(0.10000000000000001)
      _o7318 = _o7315:GetPopupButton()
    end
    return _o7315:PressButton(_o7318)
  end
  function _o7224.SellLimitedBrainrots(_o7319)
    return _o7319:FireRemote("ConfirmSell", "Brainrot", "Limited", true, true)
  end
  function _o7224.SellInventory(_o7320, _o7321)
    if not _o7320:FireRemote("ItemSell") then
      return false
    end
    local _o7322 = _o7320:ConfirmPopup(3) or _o7320:FireRemote("ConfirmSell")
    if _o7321 then
      task.wait(0.5)
      _o7322 = _o7320:SellLimitedBrainrots() or _o7322
    end
    return _o7322
  end
  function _o7224.EquipBestBrainrots(_o7323)
    return _o7323:FireRemote("EquipBestBrainrots")
  end
  function _o7224.GetRebirthFrame(_o7324)
    local _o7325 = Utility:GetUserInterface():FindFirstChild("Main")
    return _o7325 and _o7325:FindFirstChild("Rebirth")
  end
  function _o7224.IsMaxRebirth(_o7326)
    local _o7327 = _o7326:GetRebirthFrame()
    local _o7328 = _o7327 and _o7327:FindFirstChild("MaxRebirths")
    return _o7328 ~= nil and _o7328.Visible
  end
  function _o7224.GetRebirthProgress(_o7329)
    local _o7330 = _o7329:GetRebirthFrame()
    local _o7331 = _o7330 and _o7330:FindFirstChild("Amount", true)
    return _o7331 and tonumber(string.match(_o7331.Text, "(%d+)%%")) or nil
  end
  function _o7224.Rebirth(_o7332)
    if _o7332:IsMaxRebirth() then
      return false, "Max rebirths reached."
    end
    local _o7333 = _o7332:GetRebirthProgress()
    if _o7333 and _o7333 < 100 then
      return false, "Rebirth requirements not met (" .. _o7333 .. "%)."
    end
    return _o7332:FireRemote("Rebirth")
  end
  function _o7224.Purchase(_o7334, _o7335, _o7336, _o7337, _o7338)
    local _o7339, _o7340 = _o7334.PurchasePayloads, _o7338[_o7335] or 1
    for _o7341 = 0, #_o7339 - 1 do
      local _o7342 = (_o7340 + _o7341 - 1) % #_o7339 + 1
      if not _o7334:FireRemote(_o7335, _o7339[_o7342](_o7336)) then
        return false, _o7335 .. " remote is missing."
      end
      local _o7343 = os.clock()
      repeat
        task.wait(0.10000000000000001)
      until _o7337(_o7336) or os.clock() - _o7343 > 1.5
      if _o7337(_o7336) then
        _o7338[_o7335] = _o7342
        return true
      end
    end
    return false, "Purchase refused - not enough money or rebirth locked."
  end
  function _o7224.GetNextPlatform(_o7344)
    local _o7345 = _o7344:GetPlot()
    local _o7346 = _o7345 and _o7345:FindFirstChild("Brainrots")
    for _o7347, _o7348 in ipairs(_o7346 and _o7346:GetChildren() or {}) do
      if _o7348:FindFirstChild("PlatformPrice") then
        return _o7348
      end
    end
    return nil
  end
  function _o7224.BuyNextPlatform(_o7349, _o7350)
    local _o7351 = _o7349:GetNextPlatform()
    if not _o7351 then
      return false, "No platform left to buy."
    end
    return _o7349:Purchase("BuyPlatform", _o7351, function(_o7352)
      return not _o7352:FindFirstChild("PlatformPrice")
    end, _o7350)
  end
  function _o7224.IsRowOwned(_o7353, _o7354)
    return _o7354:GetAttribute("Enabled") == true
  end
  function _o7224.GetNextRow(_o7355)
    local _o7356 = _o7355:GetPlot()
    local _o7357, _o7358 = _o7356 and _o7356:FindFirstChild("Rows"), nil
    for _o7359, _o7360 in ipairs(_o7357 and _o7357:GetChildren() or {}) do
      if not _o7355:IsRowOwned(_o7360) and _o7360:FindFirstChild("Button") and (not _o7358 or (tonumber(_o7360.Name) or math.huge) < (tonumber(_o7358.Name) or math.huge)) then
        _o7358 = _o7360
      end
    end
    return _o7358
  end
  function _o7224.BuyNextRow(_o7361, _o7362)
    local _o7363 = _o7361:GetNextRow()
    if not _o7363 then
      return false, "No row left to buy."
    end
    return _o7361:Purchase("BuyRow", _o7363, function(_o7364)
      return _o7361:IsRowOwned(_o7364)
    end, _o7362)
  end
  function _o7224.GetMissionBrainrots(_o7365)
    local _o7366, _o7367 = _o7365:GetPlot(), Services.Workspace:FindFirstChild("ScriptedMap")
    local _o7368, _o7369 = _o7367 and _o7367:FindFirstChild("MissionBrainrots"), {}
    if not _o7366 or not _o7368 then
      return _o7369
    end
    for _o7370, _o7371 in ipairs(_o7368:GetChildren()) do
      if tonumber(_o7371:GetAttribute("Plot")) == tonumber(_o7366.Name) and (tonumber(_o7371:GetAttribute("Health")) or 0) > 0 then
        table.insert(_o7369, _o7371)
      end
    end
    return _o7369
  end
  function _o7224.GetBrainrotPosition(_o7372, _o7373)
    if not _o7373 or not _o7373.Parent then
      return nil
    end
    local _o7374 = _o7373:FindFirstChild("RootPart") or _o7373.PrimaryPart
    return _o7374 and _o7374.Position or _o7373:GetPivot().Position
  end
  function _o7224.GetClosestBrainrot(_o7375)
    local _o7376, _o7377, _o7378 = Utility:GetHumanoidRootPart(), math.huge
    if not _o7376 then
      return nil
    end
    for _o7379, _o7380 in ipairs(_o7375:GetMissionBrainrots()) do
      local _o7381 = _o7375:GetBrainrotPosition(_o7380)
      local _o7382 = _o7381 and (_o7381 - _o7376.Position).Magnitude
      if _o7382 and _o7382 < _o7377 then
        _o7378, _o7377 = _o7380, _o7382
      end
    end
    return _o7378
  end
  function _o7224.GetBossName(_o7383)
    local _o7384 = _o7383:GetPlot()
    local _o7385 = _o7384 and _o7384:FindFirstChild("SpawnerUI")
    local _o7386 = _o7385 and _o7385:FindFirstChild("BrainrotAnnounce", true)
    local _o7387, _o7388 = _o7386 and _o7386.Visible and _o7386:FindFirstChild("Brainrot", true), _o7385 and _o7385:FindFirstChild("BossSpawnIn", true)
    if _o7387 and _o7387:IsA("TextLabel") and _o7387.Text ~= "" then
      return (string.gsub(_o7387.Text, "<[^>]+>", ""))
    end
    if not _o7388 or not _o7388:IsA("TextLabel") then
      return nil
    end
    return string.match(string.gsub(_o7388.Text, "<[^>]+>", "|"), "^|?([^|]+)|")
  end
  function _o7224.GetBoss(_o7389)
    local _o7390, _o7391 = _o7231("LazyLoadedModules/MissionControllers/MissionBrainrotController"), {}
    if _o7390 and _o7390.GetBrainrotsByPlayer and _o7390.GetServerBrainrotState then
      local _o7392, _o7393 = pcall(_o7390.GetBrainrotsByPlayer, _o7390, Utility:GetPlayer())
      for _o7394 in pairs(_o7392 and typeof(_o7393) == "table" and _o7393 or {}) do
        local _o7395, _o7396 = pcall(_o7390.GetServerBrainrotState, _o7390, _o7394)
        if _o7395 and typeof(_o7396) == "table" and _o7396.Boss then
          _o7391[string.gsub(tostring(_o7394), "[{}]", "")] = true
        end
      end
    end
    local _o7397 = _o7389:GetBossName()
    for _o7398, _o7399 in ipairs(_o7389:GetMissionBrainrots()) do
      local _o7400 = string.gsub(tostring(_o7399:GetAttribute("ID")), "[{}]", "")
      if _o7391[_o7400] or _o7397 and _o7399:GetAttribute("Brainrot") == _o7397 then
        return _o7399
      end
    end
    return nil
  end
  function _o7224.GetBat(_o7401)
    local _o7402 = _o7239("Bats")
    return _o7401:GetTools(function(_o7403, _o7404)
      return _o7402[_o7404] or string.find(_o7404, "Bat$") ~= nil
    end)[1]
  end
  function _o7224.GetFrostGrenade(_o7405)
    return _o7405:GetTools(function(_o7406, _o7407)
      return string.find(_o7407, "Frost Grenade") ~= nil
    end)[1]
  end
  function _o7224.ThrowFrostGrenade(_o7408, _o7409)
    local _o7410 = _o7408:GetFrostGrenade()
    if not _o7410 or not _o7409 or not _o7408:EquipTool(_o7410) then
      return false
    end
    return _o7408:FireRemote("UseItem", {Toggle = true, Tool = _o7410, Time = 0.5, Pos = _o7409})
  end
  function _o7224.GetPackTools(_o7411)
    return _o7411:GetTools(function(_o7412, _o7413)
      return string.find(_o7413, "Card Pack") ~= nil and not string.find(_o7413, "Base")
    end)
  end
  function _o7224.GetEggTools(_o7414)
    local _o7415 = _o7239("Eggs")
    return _o7414:GetTools(function(_o7416, _o7417)
      return _o7415[_o7417] or string.find(_o7417, " Egg$") ~= nil
    end)
  end
  function _o7224.PressButton(_o7418, _o7419)
    if not _o7419 or not firesignal then
      return false
    end
    pcall(firesignal, _o7419.Activated)
    pcall(firesignal, _o7419.MouseButton1Click)
    return true
  end
  function _o7224.ClosePackGui(_o7420, _o7421)
    local _o7422 = os.clock()
    repeat
      local _o7423 = Utility:GetUserInterface():FindFirstChild("PackGui")
      local _o7424 = _o7423 and _o7423:FindFirstChild("mainFrame")
      if not _o7424 then
        return true
      end
      local _o7425 = _o7424:FindFirstChild("Stop")
      _o7420:PressButton(_o7424:FindFirstChild("Button"))
      if _o7425 and _o7425.Visible then
        _o7420:PressButton(_o7425:FindFirstChildWhichIsA("GuiButton"))
      end
      task.wait(0.25)
    until os.clock() - _o7422 > (_o7421 or 10)
    return false
  end
  function _o7224.SkipEggOpening(_o7426, _o7427)
    local _o7428 = os.clock()
    repeat
      local _o7429 = Utility:GetUserInterface():FindFirstChild("Main")
      local _o7430 = _o7429 and _o7429:FindFirstChild("EggOpening")
      local _o7431 = _o7430 and _o7430:FindFirstChild("Skip")
      if _o7430 and _o7430.Visible and _o7431 then
        _o7426:PressButton(_o7431:FindFirstChildWhichIsA("GuiButton"))
      end
      task.wait(0.25)
    until not (_o7430 and _o7430.Visible) or os.clock() - _o7428 > (_o7427 or 5)
  end
  function _o7224.GetPlantDamage(_o7432, _o7433)
    local _o7434 = _o7231("Modules/Registries/PlantRegistry")
    local _o7435 = typeof(_o7434) == "table" and _o7434[_o7433]
    return typeof(_o7435) == "table" and tonumber(_o7435.Damage) or 0
  end
  function _o7224.GetSeedTools(_o7436)
    return _o7436:GetTools(function(_o7437, _o7438)
      return string.find(_o7438, " Seed$") ~= nil
    end)
  end
  function _o7224.GetBestSeedTool(_o7439)
    local _o7440, _o7441 = -1
    for _o7442, _o7443 in ipairs(_o7439:GetSeedTools()) do
      local _o7444 = _o7439:GetPlantDamage((string.gsub(_o7439:ParseToolName(_o7443.Name), " Seed$", "")))
      if _o7444 > _o7440 then
        _o7441, _o7440 = _o7443, _o7444
      end
    end
    return _o7441, _o7440
  end
  function _o7224.GetPlants(_o7445)
    local _o7446 = _o7445:GetPlot()
    local _o7447, _o7448 = _o7446 and _o7446:FindFirstChild("Plants"), {}
    for _o7449, _o7450 in ipairs(_o7447 and _o7447:GetChildren() or {}) do
      if _o7450:IsA("Model") and tonumber(_o7450:GetAttribute("Owner")) == Utility:GetPlayer().UserId then
        table.insert(_o7448, _o7450)
      end
    end
    table.sort(_o7448, function(_o7451, _o7452)
      return (tonumber(_o7451:GetAttribute("Damage")) or 0) < (tonumber(_o7452:GetAttribute("Damage")) or 0)
    end)
    return _o7448
  end
  function _o7224.GetTiles(_o7453, _o7454)
    local _o7455 = _o7453:GetPlot()
    local _o7456, _o7457 = _o7455 and _o7455:FindFirstChild("Rows"), {}
    for _o7458, _o7459 in ipairs(_o7456 and _o7456:GetChildren() or {}) do
      local _o7460 = _o7453:IsRowOwned(_o7459) and _o7459:FindFirstChild("Grass")
      for _o7461, _o7462 in ipairs(_o7460 and _o7460:GetChildren() or {}) do
        if _o7462:IsA("BasePart") and _o7462:GetAttribute("CanPlace") and _o7454(_o7462) then
          table.insert(_o7457, _o7462)
        end
      end
    end
    return _o7457
  end
  function _o7224.GetFreeTile(_o7463)
    return _o7463:GetTiles(function(_o7464)
      local _o7465 = _o7464:GetAttribute("Occupied")
      return _o7465 == nil or _o7465 == ""
    end)[1]
  end
  function _o7224.GetPlantTile(_o7466, _o7467)
    return _o7466:GetTiles(function(_o7468)
      return _o7468:GetAttribute("Occupied") == _o7467
    end)[1]
  end
  function _o7224.RemovePlant(_o7469, _o7470)
    local _o7471 = _o7470:GetAttribute("ID")
    if not _o7471 then
      return false
    end
    return _o7469:FireRemote("Plants/Pickup", tostring(_o7471))
  end
  function _o7224.UseItemAt(_o7472, _o7473, _o7474)
    if not _o7473 or not _o7474 or not _o7472:EquipTool(_o7473) then
      return false
    end
    return _o7472:FireRemote("UseItem", {Toggle = true, Tool = _o7473, Pos = _o7474})
  end
  function _o7224.UseItemOn(_o7475, _o7476, _o7477)
    if not _o7476 or not _o7477 or not _o7477.Parent or not _o7475:EquipTool(_o7476) then
      return false
    end
    return _o7475:FireRemote("UseItem", {Toggle = true, Tool = _o7476, Target = _o7477})
  end
  local function _o7478(_o7479)
    for _o7480, _o7481 in pairs(_o7479) do
      local _o7482 = typeof(_o7480) == "string" and string.lower(_o7480) or ""
      if string.find(_o7482, "plant") and (string.find(_o7482, "max") or string.find(_o7482, "limit") or string.find(_o7482, "cap")) and tonumber(_o7481) then
        return tonumber(_o7481)
      end
    end
    return nil
  end
  function _o7224.GetMaxPlants(_o7483)
    local _o7484, _o7485, _o7486 = Utility:GetPlayer(), _o7483:GetPlot(), _o7231("Modules/Registries/PlayerStats")
    local _o7487 = _o7478(_o7484:GetAttributes()) or _o7485 and _o7478(_o7485:GetAttributes())
    if not _o7487 and typeof(_o7486) == "table" then
      _o7487 = _o7478(_o7486)
    end
    return _o7487 or #_o7483:GetTiles(function()
      return true
    end)
  end
  function _o7224.GetPlantDps(_o7488, _o7489)
    local _o7490, _o7491 = tonumber(_o7489:GetAttribute("Damage")) or 0, tonumber(_o7489:GetAttribute("Cooldown")) or 1
    return _o7490 / math.max(_o7491, 0.10000000000000001)
  end
  function _o7224.GetLanes(_o7492)
    local _o7493 = _o7492:GetPlot()
    local _o7494, _o7495, _o7496 = _o7493 and _o7493:FindFirstChild("Rows"), {}, {}
    for _o7497, _o7498 in ipairs(_o7492:GetPlants()) do
      _o7495[tostring(_o7498:GetAttribute("ID"))] = _o7498
    end
    for _o7499, _o7500 in ipairs(_o7494 and _o7494:GetChildren() or {}) do
      local _o7501 = _o7492:IsRowOwned(_o7500) and _o7500:FindFirstChild("Grass")
      if _o7501 then
        local _o7502 = {Row = _o7500, Plants = {}, FreeTiles = {}, Dps = 0}
        for _o7503, _o7504 in ipairs(_o7501:GetChildren()) do
          if _o7504:IsA("BasePart") and _o7504:GetAttribute("CanPlace") then
            local _o7505 = _o7504:GetAttribute("Occupied")
            local _o7506 = _o7505 and _o7495[tostring(_o7505)]
            if _o7506 then
              local _o7507 = _o7492:GetPlantDps(_o7506)
              table.insert(_o7502.Plants, {Plant = _o7506, Tile = _o7504, Dps = _o7507})
              _o7502.Dps = _o7502.Dps + _o7507
            elseif _o7505 == nil or _o7505 == "" then
              table.insert(_o7502.FreeTiles, _o7504)
            end
          end
        end
        table.insert(_o7496, _o7502)
      end
    end
    table.sort(_o7496, function(_o7508, _o7509)
      return (tonumber(_o7508.Row.Name) or 0) < (tonumber(_o7509.Row.Name) or 0)
    end)
    return _o7496
  end
  local function _o7510(_o7511)
    return math.floor(_o7511 * 100 + 0.5)
  end
  local function _o7512(_o7513, _o7514)
    local _o7515, _o7516
    for _o7517, _o7518 in ipairs(_o7513) do
      local _o7519 = _o7514[_o7518]
      if not _o7515 or _o7519.Dps > _o7515.Dps then
        _o7515 = _o7519
      end
      if not _o7516 or _o7519.Dps < _o7516.Dps then
        _o7516 = _o7519
      end
    end
    return _o7515, _o7516
  end
  local function _o7520(_o7521)
    local _o7522, _o7523 = {}, {}
    for _o7524, _o7525 in ipairs(_o7521) do
      _o7523[_o7525] = {Dps = 0, Capacity = #_o7525.Plants + #_o7525.FreeTiles, Plants = {}}
      for _o7526, _o7527 in ipairs(_o7525.Plants) do
        table.insert(_o7522, _o7527)
      end
    end
    table.sort(_o7522, function(_o7528, _o7529)
      return _o7528.Dps > _o7529.Dps
    end)
    for _o7530, _o7531 in ipairs(_o7522) do
      local _o7532
      for _o7533, _o7534 in ipairs(_o7521) do
        local _o7535 = _o7523[_o7534]
        if #_o7535.Plants < _o7535.Capacity and (not _o7532 or _o7535.Dps < _o7532.Dps) then
          _o7532 = _o7535
        end
      end
      table.insert(_o7532.Plants, _o7531)
      _o7532.Dps = _o7532.Dps + _o7531.Dps
    end
    for _o7536 = 1, 50 do
      local _o7537, _o7538 = _o7512(_o7521, _o7523)
      local _o7539 = _o7537.Dps - _o7538.Dps
      local _o7540, _o7541, _o7542 = _o7539
      for _o7543, _o7544 in ipairs(_o7537.Plants) do
        if #_o7538.Plants < _o7538.Capacity and math.abs(_o7539 - 2 * _o7544.Dps) < _o7540 then
          _o7541, _o7542, _o7540 = _o7543, nil, math.abs(_o7539 - 2 * _o7544.Dps)
        end
        for _o7545, _o7546 in ipairs(_o7538.Plants) do
          local _o7547 = _o7544.Dps - _o7546.Dps
          if _o7547 > 0 and math.abs(_o7539 - 2 * _o7547) < _o7540 then
            _o7541, _o7542, _o7540 = _o7543, _o7545, math.abs(_o7539 - 2 * _o7547)
          end
        end
      end
      if not _o7541 or _o7539 - _o7540 < 0.01 then
        break
      end
      local _o7548 = table.remove(_o7537.Plants, _o7541)
      _o7537.Dps = _o7537.Dps - _o7548.Dps
      _o7538.Dps = _o7538.Dps + _o7548.Dps
      table.insert(_o7538.Plants, _o7548)
      if _o7542 then
        local _o7549 = table.remove(_o7538.Plants, _o7542)
        _o7538.Dps = _o7538.Dps - _o7549.Dps
        _o7537.Dps = _o7537.Dps + _o7549.Dps
        table.insert(_o7537.Plants, _o7549)
      end
    end
    return _o7523
  end
  function _o7224.PlanLaneMove(_o7550, _o7551)
    local _o7552, _o7553 = _o7550:GetLanes(), 0
    if #_o7552 < 2 then
      return nil
    end
    for _o7554, _o7555 in ipairs(_o7552) do
      _o7553 = _o7553 + _o7555.Dps
    end
    local _o7556, _o7557, _o7558 = _o7553 / #_o7552, -math.huge, math.huge
    for _o7559, _o7560 in ipairs(_o7552) do
      _o7557 = math.max(_o7557, _o7560.Dps)
      _o7558 = math.min(_o7558, _o7560.Dps)
    end
    local _o7561 = _o7557 - _o7558
    if _o7556 <= 0 or _o7561 / _o7556 <= _o7551 / 100 then
      return nil
    end
    local _o7562 = _o7520(_o7552)
    local _o7563, _o7564 = _o7512(_o7552, _o7562)
    if _o7563.Dps - _o7564.Dps >= _o7561 - _o7556 * 0.01 then
      return nil
    end
    local _o7565, _o7566 = {}, {}
    for _o7567, _o7568 in ipairs(_o7552) do
      local _o7569 = {}
      _o7565[_o7568], _o7566[_o7568] = {}, {}
      for _o7570, _o7571 in ipairs(_o7562[_o7568].Plants) do
        local _o7572 = _o7510(_o7571.Dps)
        _o7569[_o7572] = (_o7569[_o7572] or 0) + 1
      end
      for _o7573, _o7574 in ipairs(_o7568.Plants) do
        local _o7575 = _o7510(_o7574.Dps)
        if (_o7569[_o7575] or 0) > 0 then
          _o7569[_o7575] = _o7569[_o7575] - 1
        else
          table.insert(_o7565[_o7568], _o7574)
        end
      end
      for _o7576, _o7577 in pairs(_o7569) do
        if _o7577 > 0 then
          table.insert(_o7566[_o7568], _o7576)
        end
      end
      table.sort(_o7566[_o7568], function(_o7578, _o7579)
        return _o7578 > _o7579
      end)
    end
    local function _o7580(_o7581, _o7582)
      for _o7583, _o7584 in ipairs(_o7565[_o7581]) do
        if not _o7582 or _o7510(_o7584.Dps) == _o7582 then
          return _o7584
        end
      end
    end
    for _o7585, _o7586 in ipairs(_o7552) do
      for _o7587, _o7588 in ipairs(_o7566[_o7586]) do
        for _o7589, _o7590 in ipairs(_o7552) do
          local _o7591 = _o7590 ~= _o7586 and _o7580(_o7590, _o7588)
          if _o7591 then
            if _o7586.FreeTiles[1] then
              return {Kind = "Move", First = _o7591, Tile = _o7586.FreeTiles[1]}
            end
            local _o7592
            for _o7593, _o7594 in ipairs(_o7566[_o7590]) do
              _o7592 = _o7592 or _o7580(_o7586, _o7594)
            end
            _o7592 = _o7592 or _o7580(_o7586)
            if _o7592 then
              return {Kind = "Swap", First = _o7591, Second = _o7592}
            end
          end
        end
      end
    end
    return nil
  end
  function _o7224.GetLaneReport(_o7595)
    local _o7596 = {}
    for _o7597, _o7598 in ipairs(_o7595:GetLanes()) do
      table.insert(_o7596, "Lane " .. _o7598.Row.Name .. ": " .. math.floor(_o7598.Dps) .. " DPS (" .. #_o7598.Plants .. " plants)")
    end
    return #_o7596 > 0 and table.concat(_o7596, "\n") or "You don't own any lanes."
  end
  function _o7224.WaitForPlantTool(_o7599, _o7600, _o7601, _o7602)
    local _o7603 = os.clock()
    repeat
      for _o7606, _o7607 in ipairs(_o7599:GetTools(function(_o7604, _o7605)
        return not _o7601[_o7604] and string.find(_o7605, _o7600, 1, true) ~= nil and not string.find(_o7605, "Seed$")
      end)) do
        return _o7607
      end
      task.wait(0.10000000000000001)
    until os.clock() - _o7603 > (_o7602 or 3)
    return nil
  end
  function _o7224.GetToolSnapshot(_o7608)
    local _o7609 = {}
    for _o7610, _o7611 in ipairs(_o7608:GetTools(function()
      return true
    end)) do
      _o7609[_o7611] = true
    end
    return _o7609
  end
  function _o7224.IsInvasionActive(_o7612)
    local _o7613 = _o7612:GetPlot()
    local _o7614 = _o7613 and _o7613:FindFirstChild("SpawnerUI")
    local _o7615 = _o7614 and _o7614:FindFirstChild("MissionInfo")
    return _o7615 ~= nil and _o7615:IsA("SurfaceGui") and _o7615.Enabled
  end
  function _o7224.TrackNotifications(_o7616, _o7617)
    local _o7618 = _o7616:GetRemote("Notification")
    if not _o7618 then
      return nil
    end
    return _o7618.OnClientEvent:Connect(function(...)
      local _o7619 = ""
      for _o7620, _o7621 in ipairs({...}) do
        if typeof(_o7621) == "string" then
          _o7619 = _o7619 .. " " .. _o7621
        end
      end
      _o7617({Text = string.lower(_o7619), Time = os.clock()})
    end)
  end
  function _o7224.HitPlantLimit(_o7622, _o7623)
    if not _o7623 or os.clock() - _o7623.Time > 5 then
      return false
    end
    for _o7624, _o7625 in ipairs({"max", "limit", "full", "too many", "no space", "no room"}) do
      if string.find(_o7623.Text, _o7625, 1, true) then
        return true
      end
    end
    return false
  end
  function _o7224.GetSeedTimeLeft(_o7626, _o7627)
    local _o7628 = _o7626:GetPlot()
    local _o7629 = _o7628 and _o7628:FindFirstChild("SeedTimers")
    local _o7630 = _o7629 and _o7629:FindFirstChild(_o7627)
    local _o7631 = _o7630 and _o7630:FindFirstChild("TimeLeft", true)
    if not _o7631 or not _o7631:IsA("TextLabel") then
      return 0
    end
    local _o7632 = 0
    for _o7633 in string.gmatch(_o7631.Text, "%d+") do
      _o7632 = _o7632 * 60 + tonumber(_o7633)
    end
    return _o7632
  end
  function _o7224.GetGrowingSeeds(_o7634)
    local _o7635, _o7636 = {}, {}
    for _o7637, _o7638 in ipairs(_o7634:GetPlants()) do
      _o7635[tostring(_o7638:GetAttribute("ID"))] = true
    end
    for _o7641, _o7642 in ipairs(_o7634:GetTiles(function(_o7639)
      local _o7640 = _o7639:GetAttribute("Occupied")
      return _o7640 ~= nil and _o7640 ~= "" and not _o7635[tostring(_o7640)]
    end)) do
      local _o7643 = tostring(_o7642:GetAttribute("Occupied"))
      table.insert(_o7636, {Tile = _o7642, Id = _o7643, TimeLeft = _o7634:GetSeedTimeLeft(_o7643)})
    end
    table.sort(_o7636, function(_o7644, _o7645)
      return _o7644.TimeLeft > _o7645.TimeLeft
    end)
    return _o7636
  end
  function _o7224.GetPlantCount(_o7646)
    return #_o7646:GetPlants() + #_o7646:GetGrowingSeeds()
  end
  function _o7224.GetWaterBucket(_o7647)
    local _o7650 = _o7647:GetTools(function(_o7648, _o7649)
      return string.find(_o7649, "Water Bucket$") ~= nil
    end)
    table.sort(_o7650, function(_o7651, _o7652)
      return string.find(_o7651.Name, "Premium") ~= nil and string.find(_o7652.Name, "Premium") == nil
    end)
    return _o7650[1]
  end
  function _o7224.GetExpItemNames(_o7653)
    local _o7654 = {}
    for _o7655 in pairs(_o7239("Gears")) do
      if string.find(_o7655, "EXP") then
        table.insert(_o7654, _o7655)
      end
    end
    table.sort(_o7654)
    return _o7654
  end
  function _o7224.GetExpTools(_o7656, _o7657)
    local _o7658 = false
    for _o7659, _o7660 in pairs(_o7657 or {}) do
      _o7658 = _o7658 or _o7660 == true
    end
    return _o7656:GetTools(function(_o7661, _o7662)
      return string.find(_o7662, "EXP") ~= nil and (not _o7658 or _o7657[_o7662] == true)
    end)
  end
  function _o7224.GetPlantLevel(_o7663, _o7664)
    return (tonumber(_o7664:GetAttribute("Level")) or 0) + (tonumber(_o7664:GetAttribute("LevelProgress")) or 0)
  end
  function _o7224.GetExpTarget(_o7665, _o7666)
    local _o7667, _o7668, _o7669 = _o7665:GetPlants(), Utility:GetHumanoidRootPart(), {}
    for _o7670, _o7671 in ipairs(_o7667) do
      if _o7666 == "Nearest Plant" then
        _o7669[_o7671] = _o7668 and -(_o7671:GetPivot().Position - _o7668.Position).Magnitude or 0
      elseif _o7666 == "Best Plant" then
        _o7669[_o7671] = tonumber(_o7671:GetAttribute("Damage")) or 0
      elseif _o7666 == "Weakest Plant" then
        _o7669[_o7671] = -(tonumber(_o7671:GetAttribute("Damage")) or 0)
      elseif _o7666 == "Lowest Level" then
        _o7669[_o7671] = -_o7665:GetPlantLevel(_o7671)
      else
        _o7669[_o7671] = tonumber(_o7671:GetAttribute("LevelProgress")) or 0
      end
    end
    table.sort(_o7667, function(_o7672, _o7673)
      return _o7669[_o7672] > _o7669[_o7673]
    end)
    return _o7667[1]
  end
  function _o7224.GetTargetPosition(_o7674, _o7675)
    if not _o7675 or not _o7675.Parent then
      return nil
    end
    return _o7675:IsA("BasePart") and _o7675.Position or _o7675:GetPivot().Position
  end
  function _o7224.HookRaycast(_o7676, _o7677)
    local _o7678 = {}
    for _o7679, _o7680 in ipairs(getgc(true)) do
      if typeof(_o7680) == "function" then
        local _o7681 = debug.getinfo(_o7680)
        if _o7681 and _o7681.name == "Raycast" then
          local _o7682
          for _o7683, _o7684 in pairs(debug.getupvalues(_o7680)) do
            if typeof(_o7684) == "RaycastParams" then
              _o7682 = _o7684
            end
          end
          local _o7685
          _o7685 = hookfunction(_o7680, newlclosure(function(...)
            local _o7686 = _o7676:GetTargetPosition(_o7677.Target)
            if not _o7686 then
              return _o7685(...)
            end
            local _o7687 = Utility:GetCamera().CFrame.Position
            local _o7688 = Services.Workspace:Raycast(_o7687, (_o7686 - _o7687).Unit * 250, _o7682)
            if not _o7688 then
              return nil
            end
            local _o7689 = CFrame.new(_o7688.Position)
            return _o7689, _o7688.Instance, _o7689
          end))
          table.insert(_o7678, function()
            hookfunction(_o7680, _o7685)
          end)
        end
      end
    end
    return function()
      _o7677.Target = nil
      for _o7690, _o7691 in ipairs(_o7678) do
        pcall(_o7691)
      end
    end
  end
  function _o7224.GetTeleportPosition(_o7692, _o7693)
    local _o7694 = _o7692:GetPlot()
    if _o7693 == "My Plot" then
      local _o7695 = _o7694 and _o7694:FindFirstChild("Origin")
      return _o7695 and _o7695:GetPivot().Position + Vector3.new(0, 3, 0)
    end
    if _o7228[_o7693] then
      local _o7696 = _o7694 and _o7694:FindFirstChild("Teleports")
      local _o7697 = _o7696 and _o7696:FindFirstChild(_o7228[_o7693])
      return _o7697 and _o7697.Position + Vector3.new(0, 3, 0)
    end
    local _o7698 = Services.Workspace
    for _o7699, _o7700 in ipairs(_o7227[_o7693] or {}) do
      _o7698 = _o7698 and _o7698:FindFirstChild(_o7700)
    end
    if not _o7698 or _o7698 == Services.Workspace then
      return nil
    end
    if _o7698:IsA("BasePart") then
      return _o7698.Position + Vector3.new(0, _o7698.Size.Y / 2 + 3, 0)
    end
    local _o7701 = _o7698:FindFirstChildWhichIsA("ProximityPrompt", true)
    local _o7702 = _o7701 and _o7701.Parent
    if _o7702 and _o7702:IsA("BasePart") then
      return _o7702.Position + Vector3.new(0, 3, 0)
    end
    return _o7698:GetPivot().Position + Vector3.new(0, 5, 0)
  end
  local function _o7703(_o7704, _o7705)
    local _o7706, _o7707 = Utility:GetHumanoidRootPart(), Utility:GetHumanoid()
    if not _o7706 or not _o7707 or not _o7704 then
      return false
    end
    if _o7705 == "Walk" then
      _o7707:MoveTo(_o7704)
      return (_o7706.Position - _o7704).Magnitude <= 8
    end
    _o7706.CFrame = CFrame.new(_o7704 + Vector3.new(0, 2, 0))
    return true
  end
  function _o7224.AttackBrainrot(_o7708, _o7709, _o7710, _o7711)
    local _o7712 = _o7708:GetBat()
    if not _o7712 or not _o7708:EquipTool(_o7712) then
      return false
    end
    local _o7713 = tick()
    while _o7709.Parent and (tonumber(_o7709:GetAttribute("Health")) or 0) > 0 and tick() - _o7713 < (_o7711 or 15) do
      if _o7712.Parent ~= Utility:GetCharacter() and not _o7708:EquipTool(_o7712) then
        return false
      end
      if _o7703(_o7708:GetBrainrotPosition(_o7709), _o7710) then
        _o7712:Activate()
      end
      task.wait(0.10000000000000001)
    end
    return not _o7709.Parent or (tonumber(_o7709:GetAttribute("Health")) or 0) <= 0
  end
  function _o7224.FreezeBoss(_o7714, _o7715)
    local _o7716 = _o7714:GetBrainrotPosition(_o7715)
    if not _o7716 or not _o7714:TeleportNear(_o7716) then
      return false
    end
    return _o7714:ThrowFrostGrenade(_o7716)
  end
  local function _o7717(_o7718)
    local _o7719 = _o7718:GetAttribute("Occupied")
    return _o7719 ~= nil and _o7719 ~= ""
  end
  local function _o7720(_o7721, _o7722, _o7723, _o7724, _o7725)
    if not _o7224:TeleportNear(_o7224:GetTargetPosition(_o7722)) or not _o7224:EquipTool(_o7721) then
      return false
    end
    _o7724.Target = _o7722
    _o7721:Activate()
    local _o7726 = tick()
    repeat
      task.wait(0.10000000000000001)
    until _o7723() or tick() - _o7726 > (_o7725 or 3)
    _o7724.Target = nil
    return _o7723()
  end
  local function _o7727(_o7728, _o7729, _o7730)
    return _o7720(_o7728, _o7729, function()
      return _o7717(_o7729)
    end, _o7730)
  end
  local function _o7731(_o7732, _o7733)
    local _o7734 = _o7224:WaitForPlantTool(_o7732, _o7733, 2)
    if not _o7734 then
      _o7734 = _o7224:WaitForPlantTool(_o7732, {}, 1)
    end
    return _o7734
  end
  local function _o7735(_o7736)
    local _o7737, _o7738 = _o7736.Plant:GetAttribute("PlantName") or _o7736.Plant.Name, _o7224:GetToolSnapshot()
    if not _o7224:TeleportNear(_o7736.Tile.Position) or not _o7224:RemovePlant(_o7736.Plant) then
      return nil, _o7737, false
    end
    local _o7739 = tick()
    repeat
      task.wait(0.10000000000000001)
    until not _o7717(_o7736.Tile) or tick() - _o7739 > 3
    if _o7717(_o7736.Tile) then
      return nil, _o7737, false
    end
    return _o7731(_o7737, _o7738), _o7737, true
  end
  local function _o7740(_o7741, _o7742, _o7743, ...)
    for _o7744, _o7745 in ipairs({...}) do
      if _o7742 and _o7742.Parent and not _o7717(_o7745) and _o7727(_o7742, _o7745, _o7741) then
        return true
      end
    end
    return false, "Couldn't replant " .. _o7743 .. " - it's in your inventory."
  end
  local function _o7746(_o7747, _o7748, _o7749)
    local _o7750, _o7751, _o7752 = _o7735(_o7747)
    if not _o7752 then
      return false
    end
    if not _o7750 then
      return false, "Couldn't find " .. _o7751 .. " in your inventory after picking it up."
    end
    if _o7727(_o7750, _o7748, _o7749) then
      return true
    end
    local _o7753, _o7754 = _o7740(_o7749, _o7750, _o7751, _o7747.Tile)
    return false, not _o7753 and _o7754 or nil
  end
  function _o7224.PlantBestSeed(_o7755, _o7756, _o7757, _o7758)
    if _o7755:IsInvasionActive() then
      return false, "Planting paused - invasion in progress."
    end
    local _o7759, _o7760 = _o7755:GetBestSeedTool()
    if not _o7759 then
      return false, "No seeds in your inventory."
    end
    local _o7761, _o7762 = _o7755:GetFreeTile(), _o7755:GetMaxPlants()
    if _o7761 and _o7755:GetPlantCount() < _o7762 then
      if _o7727(_o7759, _o7761, _o7757) then
        return true
      end
      if _o7755:HitPlantLimit(_o7758) then
        return false, "The game says you have too many plants."
      end
      return false
    end
    local _o7763 = _o7756 and _o7755:GetPlants()[1]
    if not _o7763 or (tonumber(_o7763:GetAttribute("Damage")) or 0) >= _o7760 then
      return false, _o7761 and "Max plants reached (" .. _o7762 .. ")." or "Your garden is full."
    end
    _o7761 = _o7755:GetPlantTile(_o7763:GetAttribute("ID"))
    if not _o7761 or not _o7755:RemovePlant(_o7763) then
      return false
    end
    local _o7764 = tick()
    repeat
      task.wait(0.10000000000000001)
    until not _o7717(_o7761) or tick() - _o7764 > 3
    return _o7727(_o7759, _o7761, _o7757)
  end
  function _o7224.WaterSlowestSeed(_o7765, _o7766)
    local _o7767 = _o7765:GetWaterBucket()
    if not _o7767 then
      return false, "You don't have a water bucket!"
    end
    local _o7768 = _o7765:GetGrowingSeeds()[1]
    if not _o7768 or _o7768.TimeLeft < _o7766 then
      return false
    end
    if not _o7765:TeleportNear(_o7768.Tile.Position) or not _o7765:UseItemAt(_o7767, _o7768.Tile.Position) then
      return false
    end
    local _o7769 = tick()
    repeat
      task.wait(0.10000000000000001)
    until _o7765:GetSeedTimeLeft(_o7768.Id) < _o7768.TimeLeft - 5 or tick() - _o7769 > 3
    return _o7765:GetSeedTimeLeft(_o7768.Id) < _o7768.TimeLeft - 5
  end
  function _o7224.UseExpItem(_o7770, _o7771, _o7772)
    local _o7773 = _o7770:GetExpTools(_o7772)[1]
    if not _o7773 then
      return false, "You don't have any selected EXP items!"
    end
    local _o7774 = _o7770:GetExpTarget(_o7771)
    if not _o7774 then
      return false, "You don't have any plants."
    end
    local _o7775, _o7776 = _o7770:GetPlantLevel(_o7774), _o7773.Name
    if not _o7770:UseItemOn(_o7773, _o7774) then
      return false
    end
    local _o7777 = tick()
    repeat
      task.wait(0.10000000000000001)
    until not _o7773.Parent or _o7773.Name ~= _o7776 or not _o7774.Parent or _o7770:GetPlantLevel(_o7774) ~= _o7775 or tick() - _o7777 > 2
    return true
  end
  function _o7224.BalanceLanes(_o7778, _o7779, _o7780)
    if _o7778:IsInvasionActive() then
      return false
    end
    local _o7781 = _o7778:PlanLaneMove(_o7779)
    if not _o7781 then
      return false
    end
    if _o7781.Kind == "Move" then
      return _o7746(_o7781.First, _o7781.Tile, _o7780)
    end
    local _o7782, _o7783, _o7784 = _o7735(_o7781.First)
    if not _o7784 then
      return false
    end
    if not _o7782 then
      return false, "Couldn't find " .. _o7783 .. " in your inventory after picking it up."
    end
    local _o7785, _o7786, _o7787 = _o7735(_o7781.Second)
    if not _o7785 then
      local _o7788, _o7789 = _o7740(_o7780, _o7782, _o7783, _o7781.First.Tile)
      if _o7787 then
        return false, "Couldn't find " .. _o7786 .. " in your inventory after picking it up."
      end
      return false, not _o7788 and _o7789 or nil
    end
    local _o7790, _o7791 = _o7727(_o7782, _o7781.Second.Tile, _o7780), _o7727(_o7785, _o7781.First.Tile, _o7780)
    if _o7790 and _o7791 then
      return true
    end
    local _o7792, _o7793 = true
    local _o7794, _o7795 = true
    if not _o7790 then
      _o7792, _o7793 = _o7740(_o7780, _o7782, _o7783, _o7781.Second.Tile, _o7781.First.Tile)
    end
    if not _o7791 then
      _o7794, _o7795 = _o7740(_o7780, _o7785, _o7786, _o7781.First.Tile, _o7781.Second.Tile)
    end
    return false, not _o7792 and _o7793 or not _o7794 and _o7795 or nil
  end
  return _o7224
end
_o7109["Games/Plants VS Brainrots/Loader.lua"] = function(...)
  return function(_o7796)
    local _o7797 = {MainTabGroup = _o7796:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o7796:TabGroup({Name = "Player"}), ThirdTabGroup = _o7796:TabGroup({Name = "Universal"}), FourthTabGroup = _o7796:TabGroup({Name = "Utilities"}), FifthTabGroup = _o7796:TabGroup({Name = "Settings"})}
    local _o7798 = {AutoFarm = _o7797.MainTabGroup:Tab({Name = "Auto Farm", Image = "rbxassetid://10734965572"}), Brainrots = _o7797.MainTabGroup:Tab({Name = "Brainrots", Image = "rbxassetid://119314739588725"}), Player = _o7797.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o7797.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o7797.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o7797.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o7797.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o7797.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o7797.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o7797.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o7797.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o7797.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o7799 = {["Garden Planting"] = _o7798.AutoFarm:Section({Side = "Left"}), ["Shop Automation"] = _o7798.AutoFarm:Section({Side = "Left"}), ["Plant Care"] = _o7798.AutoFarm:Section({Side = "Right"}), ["Plot Upgrades"] = _o7798.AutoFarm:Section({Side = "Right"}), ["Brainrot Defense"] = _o7798.Brainrots:Section({Side = "Left"}), ["Brainrot Management"] = _o7798.Brainrots:Section({Side = "Right"}), ["Pack Opening"] = _o7798.Brainrots:Section({Side = "Right"}), ["Client Movement"] = _o7798.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o7798.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o7798.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o7798.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Game Teleports"] = _o7798.Teleport:Section({Side = "Right"}), ["Waypoints"] = _o7798.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Extrasensory Perception"] = _o7798.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o7798.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o7798.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o7798.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o7798.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o7798.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o7798.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o7798.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o7798.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o7798.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o7798.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o7798.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o7798.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o7798.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o7798.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o7798.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o7798.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o7798.Server:Section({Side = "Left"}), ["Server Information"] = _o7798.Server:Section({Side = "Left"}), ["Player Information"] = _o7798.Server:Section({Side = "Left"}), ["Staff Watch"] = _o7798.Server:Section({Side = "Right"}), ["Server Logs"] = _o7798.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o7798.Server:Section({Side = "Right"}), ["Developer Mode"] = _o7798.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o7798.Debug:Section({Side = "Right"}), ["Log Reports"] = _o7798.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o7798.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o7798.Settings:Section({Side = "Right"})}
    return {TabGroups = _o7797, AvailableTabs = _o7798, Sections = _o7799}
  end
end
_o7109["Games/Plants VS Brainrots/Pre.lua"] = function(...)
  getgenv().PVBLibrary = require("Games/Plants VS Brainrots/Library/PVBLibrary.lua")
end
if type(_o7107) == "function" then
  _o7107(_o7109, _o7108, _o7110, _o7111)
end
return true
