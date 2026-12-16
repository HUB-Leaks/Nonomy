local _o8387 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o8388 = {}
local _o8389 = {}
local _o8390 = {["Games/Deepwoken/Features/Accessory Stat Loot.lua"] = "Accessory Stat Loot", ["Games/Deepwoken/Features/Attack Tweaks.lua"] = "Attack Tweaks", ["Games/Deepwoken/Features/Auto Build.lua"] = "Auto Build", ["Games/Deepwoken/Features/Auto Diluvian.lua"] = "Auto Diluvian", ["Games/Deepwoken/Features/Auto Loot.lua"] = "Auto Loot", ["Games/Deepwoken/Features/Auto Parry.lua"] = "Auto Parry", ["Games/Deepwoken/Features/Auto Saramaed.lua"] = "Auto Saramaed", ["Games/Deepwoken/Features/Auto Trial.lua"] = "Auto Trial", ["Games/Deepwoken/Features/Build Webhooks.lua"] = "Build Webhooks", ["Games/Deepwoken/Features/Cards.lua"] = "Cards", ["Games/Deepwoken/Features/Character Actions.lua"] = "Character Actions", ["Games/Deepwoken/Features/Character Modifications.lua"] = "Character Modifications", ["Games/Deepwoken/Features/Combat Enhancements.lua"] = "Combat Enhancements", ["Games/Deepwoken/Features/Danger Alerts.lua"] = "Danger Alerts", ["Games/Deepwoken/Features/Echo Farms.lua"] = "Echo Farms", ["Games/Deepwoken/Features/Game Teleports.lua"] = "Game Teleports", ["Games/Deepwoken/Features/Gear Stat Loot.lua"] = "Gear Stat Loot", ["Games/Deepwoken/Features/Hazard Protection.lua"] = "Hazard Protection", ["Games/Deepwoken/Features/Identity Masking.lua"] = "Identity Masking", ["Games/Deepwoken/Features/Interface.lua"] = "Interface", ["Games/Deepwoken/Features/Mantras.lua"] = "Mantras", ["Games/Deepwoken/Features/Mob Control.lua"] = "Mob Control", ["Games/Deepwoken/Features/Mob Farming.lua"] = "Mob Farming", ["Games/Deepwoken/Features/Oath.lua"] = "Oath", ["Games/Deepwoken/Features/Origin Farms.lua"] = "Origin Farms", ["Games/Deepwoken/Features/Parry Coverage.lua"] = "Parry Coverage", ["Games/Deepwoken/Features/Parry Debug.lua"] = "Parry Debug", ["Games/Deepwoken/Features/Parry Editor.lua"] = "Parry Editor", ["Games/Deepwoken/Features/Parry Learning.lua"] = "Parry Learning", ["Games/Deepwoken/Features/Parry Range.lua"] = "Parry Range", ["Games/Deepwoken/Features/Parry Timing.lua"] = "Parry Timing", ["Games/Deepwoken/Features/Perception Options.lua"] = "Perception Options", ["Games/Deepwoken/Features/Post-Shrine.lua"] = "Post-Shrine", ["Games/Deepwoken/Features/Pre-Shrine.lua"] = "Pre-Shrine", ["Games/Deepwoken/Features/Roadmap.lua"] = "Roadmap", ["Games/Deepwoken/Features/Silent Aim.lua"] = "Silent Aim", ["Games/Deepwoken/Features/Slot Builds.lua"] = "Slot Builds", ["Games/Deepwoken/Features/Slot Creation.lua"] = "Slot Creation", ["Games/Deepwoken/Features/Stat Training.lua"] = "Stat Training", ["Games/Deepwoken/Features/Traits.lua"] = "Traits", ["Games/Deepwoken/Features/Travel Options.lua"] = "Travel Options", ["Games/Deepwoken/Features/Trial Testing.lua"] = "Trial Testing"}
local _o8391 = {["Games/Deepwoken/Features/Accessory Stat Loot.lua"] = {}, ["Games/Deepwoken/Features/Attack Tweaks.lua"] = {}, ["Games/Deepwoken/Features/Auto Build.lua"] = {"firesignal"}, ["Games/Deepwoken/Features/Auto Diluvian.lua"] = {}, ["Games/Deepwoken/Features/Auto Loot.lua"] = {"fireproximityprompt"}, ["Games/Deepwoken/Features/Auto Parry.lua"] = {}, ["Games/Deepwoken/Features/Auto Saramaed.lua"] = {}, ["Games/Deepwoken/Features/Auto Trial.lua"] = {}, ["Games/Deepwoken/Features/Build Webhooks.lua"] = {}, ["Games/Deepwoken/Features/Cards.lua"] = {}, ["Games/Deepwoken/Features/Character Actions.lua"] = {}, ["Games/Deepwoken/Features/Character Modifications.lua"] = {}, ["Games/Deepwoken/Features/Combat Enhancements.lua"] = {}, ["Games/Deepwoken/Features/Danger Alerts.lua"] = {}, ["Games/Deepwoken/Features/Echo Farms.lua"] = {}, ["Games/Deepwoken/Features/Game Teleports.lua"] = {}, ["Games/Deepwoken/Features/Gear Stat Loot.lua"] = {}, ["Games/Deepwoken/Features/Hazard Protection.lua"] = {}, ["Games/Deepwoken/Features/Identity Masking.lua"] = {}, ["Games/Deepwoken/Features/Interface.lua"] = {}, ["Games/Deepwoken/Features/Mantras.lua"] = {}, ["Games/Deepwoken/Features/Mob Control.lua"] = {}, ["Games/Deepwoken/Features/Mob Farming.lua"] = {}, ["Games/Deepwoken/Features/Oath.lua"] = {}, ["Games/Deepwoken/Features/Origin Farms.lua"] = {"fireproximityprompt"}, ["Games/Deepwoken/Features/Parry Coverage.lua"] = {}, ["Games/Deepwoken/Features/Parry Debug.lua"] = {}, ["Games/Deepwoken/Features/Parry Editor.lua"] = {}, ["Games/Deepwoken/Features/Parry Learning.lua"] = {}, ["Games/Deepwoken/Features/Parry Range.lua"] = {}, ["Games/Deepwoken/Features/Parry Timing.lua"] = {}, ["Games/Deepwoken/Features/Perception Options.lua"] = {}, ["Games/Deepwoken/Features/Post-Shrine.lua"] = {}, ["Games/Deepwoken/Features/Pre-Shrine.lua"] = {}, ["Games/Deepwoken/Features/Roadmap.lua"] = {}, ["Games/Deepwoken/Features/Silent Aim.lua"] = {}, ["Games/Deepwoken/Features/Slot Builds.lua"] = {}, ["Games/Deepwoken/Features/Slot Creation.lua"] = {}, ["Games/Deepwoken/Features/Stat Training.lua"] = {}, ["Games/Deepwoken/Features/Traits.lua"] = {}, ["Games/Deepwoken/Features/Travel Options.lua"] = {}, ["Games/Deepwoken/Features/Trial Testing.lua"] = {}}
_o8389["Games/Deepwoken/Addons/UniversalAddon.lua"] = function(...)
  local _o8392 = {}
  function _o8392.PrepareMover(_o8393)
    _o8393:AddTag("AllowedBM")
  end
  function _o8392.InfiniteJump(_o8394)
    local _o8395 = Utility:GetHumanoidRootPart()
    if not _o8395 then
      return
    end
    local _o8396 = _o8395.AssemblyLinearVelocity
    _o8395.AssemblyLinearVelocity = Vector3.new(_o8396.X, math.max(_o8394.JumpPower > 0 and _o8394.JumpPower or 50, _o8396.Y), _o8396.Z)
  end
  function _o8392.ApplyFieldOfView(_o8397, _o8398)
    local _o8399 = DeepwokenLibrary.EffectReplicator
    if not _o8399 then
      return _o8397
    end
    if not _o8397 or not _o8399:FindEffect("FieldOfView") then
      _o8397 = _o8399:CreateEffect("FieldOfView", {Value = _o8398 - 70.209999999999994})
    end
    _o8397.Value = _o8398 - 70.209999999999994
    return _o8397
  end
  function _o8392.RestoreFieldOfView(_o8400)
    if _o8400 then
      pcall(_o8400.Remove, _o8400)
    end
  end
  return _o8392
end
_o8389["Games/Deepwoken/Features/Accessory Stat Loot.lua"] = function(...)
  local _o8401 = "Accessory Stat Loot"
  Sections[_o8401]:CheckBox({Name = "Loot Facewear", Default = false, Callback = function(_o8402)
  end}, "Stat_Loot_Facewear")
  Sections[_o8401]:CheckBox({Name = "Strict Facewear Check", Default = false, Callback = function(_o8403)
  end}, "Stat_Loot_Facewear_Precise")
  Sections[_o8401]:Slider({Name = "Facewear Ether", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Facewear.Ether, Default = 0, Callback = function(_o8404)
  end}, "Stat_Loot_Facewear_Ether_Value")
  Sections[_o8401]:Slider({Name = "Facewear Sanity", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Facewear.Sanity, Default = 0, Callback = function(_o8405)
  end}, "Stat_Loot_Facewear_Sanity_Value")
  Sections[_o8401]:Slider({Name = "Facewear Monster Damage", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Facewear.MonsterDmg, Default = 0, Callback = function(_o8406)
  end}, "Stat_Loot_Facewear_MonsterDmg_Value")
  Sections[_o8401]:Divider()
  Sections[_o8401]:CheckBox({Name = "Loot Earrings", Default = false, Callback = function(_o8407)
  end}, "Stat_Loot_Earrings")
  Sections[_o8401]:CheckBox({Name = "Strict Earring Check", Default = false, Callback = function(_o8408)
  end}, "Stat_Loot_Earrings_Precise")
  Sections[_o8401]:Slider({Name = "Earring Ether", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Earrings.Ether, Default = 0, Callback = function(_o8409)
  end}, "Stat_Loot_Earrings_Ether_Value")
  Sections[_o8401]:Slider({Name = "Earring Sanity", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Earrings.Sanity, Default = 0, Callback = function(_o8410)
  end}, "Stat_Loot_Earrings_Sanity_Value")
  Sections[_o8401]:Slider({Name = "Earring Monster Damage", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Earrings.MonsterDmg, Default = 0, Callback = function(_o8411)
  end}, "Stat_Loot_Earrings_MonsterDmg_Value")
  Sections[_o8401]:Divider()
  Sections[_o8401]:CheckBox({Name = "Loot Neckwear", Default = false, Callback = function(_o8412)
  end}, "Stat_Loot_Neckwear")
  Sections[_o8401]:CheckBox({Name = "Strict Neckwear Check", Default = false, Callback = function(_o8413)
  end}, "Stat_Loot_Neckwear_Precise")
  Sections[_o8401]:Slider({Name = "Neckwear Health", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Neckwear.Health, Default = 0, Callback = function(_o8414)
  end}, "Stat_Loot_Neckwear_Health_Value")
  Sections[_o8401]:Slider({Name = "Neckwear Ether", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Neckwear.Ether, Default = 0, Callback = function(_o8415)
  end}, "Stat_Loot_Neckwear_Ether_Value")
  Sections[_o8401]:Slider({Name = "Neckwear Monster Damage", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Neckwear.MonsterDmg, Default = 0, Callback = function(_o8416)
  end}, "Stat_Loot_Neckwear_MonsterDmg_Value")
  Sections[_o8401]:Divider()
  Sections[_o8401]:CheckBox({Name = "Loot Rings", Default = false, Callback = function(_o8417)
  end}, "Stat_Loot_Rings")
  Sections[_o8401]:CheckBox({Name = "Strict Ring Check", Default = false, Callback = function(_o8418)
  end}, "Stat_Loot_Rings_Precise")
  Sections[_o8401]:Slider({Name = "Ring Health", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Rings.Health, Default = 0, Callback = function(_o8419)
  end}, "Stat_Loot_Rings_Health_Value")
  Sections[_o8401]:Slider({Name = "Ring Ether", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Rings.Ether, Default = 0, Callback = function(_o8420)
  end}, "Stat_Loot_Rings_Ether_Value")
  Sections[_o8401]:Slider({Name = "Ring Sanity", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Rings.Sanity, Default = 0, Callback = function(_o8421)
  end}, "Stat_Loot_Rings_Sanity_Value")
  Sections[_o8401]:Slider({Name = "Ring Posture", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Rings.Posture, Default = 0, Callback = function(_o8422)
  end}, "Stat_Loot_Rings_Posture_Value")
  Sections[_o8401]:Slider({Name = "Ring Monster Damage", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Rings.MonsterDmg, Default = 0, Callback = function(_o8423)
  end}, "Stat_Loot_Rings_MonsterDmg_Value")
end
_o8389["Games/Deepwoken/Features/Attack Tweaks.lua"] = function(...)
  local _o8424 = "Attack Tweaks"
  Sections[_o8424]:Toggle({Name = "Enable Spoof No Air", KeybindEnabled = true, Default = false, Callback = function(_o8425)
    if not _o8425 then
      Utility:KillMaidInstance("SpoofNoAir")
      Utility:KillMaidInstance("SpoofNoAirHook")
      return
    end
    Maid.SpoofNoAir = task.spawn(function()
      local _o8426
      while NonomyLibrary:ReturnFeatures()["Enable_Spoof_No_Air"].State do
        local _o8427 = DeepwokenLibrary:GetInputEnvironment()
        if _o8427 and _o8427 ~= _o8426 and typeof(rawget(_o8427, "InAir")) == "function" then
          _o8426 = _o8427
          Maid.SpoofNoAirHook = function()
            Utility:HookField(_o8427, "InAir", "SpoofNoAir", nil)
          end
          Utility:HookField(_o8427, "InAir", "SpoofNoAir", function(_o8428, ...)
            return false
          end)
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o8424]:Toggle({Name = "Enable Always Allow Aerials", KeybindEnabled = true, Default = false, Callback = function(_o8429)
    if not _o8429 then
      Utility:KillMaidInstance("AlwaysAllowAerials")
      Utility:KillMaidInstance("AlwaysAllowAerialsHook")
      return
    end
    Maid.AlwaysAllowAerials = task.spawn(function()
      local _o8430
      while NonomyLibrary:ReturnFeatures()["Enable_Always_Allow_Aerials"].State do
        local _o8431 = DeepwokenLibrary:GetInputEnvironment()
        if _o8431 and _o8431 ~= _o8430 and typeof(rawget(_o8431, "InAir")) == "function" then
          _o8430 = _o8431
          Maid.AlwaysAllowAerialsHook = function()
            Utility:HookField(_o8431, "InAir", "AlwaysAllowAerials", nil)
          end
          Utility:HookField(_o8431, "InAir", "AlwaysAllowAerials", function(_o8432, ...)
            if DeepwokenLibrary:IsAttackInputHeld() then
              return true
            end
            return _o8432(...)
          end)
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o8424]:Toggle({Name = "Enable Bow Air Shots", KeybindEnabled = true, Default = false, Callback = function(_o8433)
    if not _o8433 then
      Utility:KillMaidInstance("BowAirShots")
      Utility:KillMaidInstance("BowAirShotsHook")
      return
    end
    Maid.BowAirShots = task.spawn(function()
      local _o8434
      while NonomyLibrary:ReturnFeatures()["Enable_Bow_Air_Shots"].State do
        local _o8435 = DeepwokenLibrary:GetInputEnvironment()
        if _o8435 and _o8435 ~= _o8434 and typeof(rawget(_o8435, "InAir")) == "function" then
          _o8434 = _o8435
          Maid.BowAirShotsHook = function()
            Utility:HookField(_o8435, "InAir", "BowAirShots", nil)
          end
          Utility:HookField(_o8435, "InAir", "BowAirShots", function(_o8436, ...)
            if DeepwokenLibrary:HasEffect("HasBow") and DeepwokenLibrary:IsAttackInputHeld() then
              return false
            end
            return _o8436(...)
          end)
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o8424]:Divider()
  Sections[_o8424]:Toggle({Name = "Enable Remove Weapon Endlag", KeybindEnabled = true, Default = false, Callback = function(_o8437)
    if not _o8437 then
      Utility:KillMaidInstance("RemoveWeaponEndlag")
      return
    end
    Maid.RemoveWeaponEndlag = DeepwokenLibrary:TrackEffects(function(_o8438)
      if table.find({"LightAttack", "MediumAttack", "HeavyAttack", "OffhandAttack"}, _o8438.Class) then
        task.delay(NonomyLibrary:ReturnFeatures()["Endlag_Cut_Time"]:GetValue(), DeepwokenLibrary.RemoveEffect, DeepwokenLibrary, _o8438)
      end
    end)
  end}, "WriteHere")
  Sections[_o8424]:Slider({Name = "Endlag Cut Time", DisplayMethod = "Hundredths", Minimum = 0.050000000000000003, Maximum = 1, Default = 0.29999999999999999, Callback = function(_o8439)
  end}, "WriteHere")
  Sections[_o8424]:Divider()
  Sections[_o8424]:Toggle({Name = "Enable Switch Speed", KeybindEnabled = true, Default = false, Callback = function(_o8440)
    if not _o8440 then
      Utility:KillMaidInstance("SwitchSpeed")
      return
    end
    Maid.SwitchSpeed = DeepwokenLibrary:TrackEffects(function(_o8441)
      if table.find({"WeaponChanging", "Equipping", "Unequipping", "NoToolToggle"}, _o8441.Class) then
        task.delay(NonomyLibrary:ReturnFeatures()["Switch_Delay"]:GetValue(), DeepwokenLibrary.RemoveEffect, DeepwokenLibrary, _o8441)
      end
    end)
  end}, "WriteHere")
  Sections[_o8424]:Slider({Name = "Switch Delay", DisplayMethod = "Hundredths", Minimum = 0, Maximum = 1, Default = 0.050000000000000003, Callback = function(_o8442)
  end}, "WriteHere")
  Sections[_o8424]:Divider()
  Sections[_o8424]:Toggle({Name = "Enable Anim Speed Changer", KeybindEnabled = true, Default = false, Callback = function(_o8443)
    if not _o8443 then
      Utility:KillMaidInstance("AnimSpeedChanger")
      Utility:KillMaidInstance("AnimSpeedChangerRestore")
      return
    end
    local _o8444 = setmetatable({}, {__mode = "k"})
    Maid.AnimSpeedChangerRestore = function()
      DeepwokenLibrary:RestoreAnimationTracks(_o8444)
    end
    Maid.AnimSpeedChanger = Services.RunService.PreAnimation:Connect(function()
      local _o8445, _o8446 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout() and Utility:GetHumanoid()
      if _o8446 then
        DeepwokenLibrary:ScaleAnimationTracks(_o8446, _o8444, _o8445["Animation_Speed"]:GetValue() / 100, _o8445["Animation_Scope"]:IsSelected("Attacks Only"))
      end
    end)
  end}, "WriteHere")
  Sections[_o8424]:Slider({Name = "Animation Speed", DisplayMethod = "Round", Suffix = "%", Minimum = 10, Maximum = 300, Default = 120, Callback = function(_o8447)
  end}, "WriteHere")
  Sections[_o8424]:Dropdown({Name = "Animation Scope", Search = false, Multi = false, Required = true, Options = {"Attacks Only", "All Animations"}, Default = 1, Callback = function(_o8448)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Auto Build.lua"] = function(...)
  local _o8449 = "Auto Build"
  Sections[_o8449]:Toggle({Name = "Enable Auto Build", KeybindEnabled = true, Default = false, Callback = function(_o8450)
    if not _o8450 then
      local _o8451 = NonomyLibrary:ReturnFeatures()["Auto_Build_Progress"]
      Utility:KillMaidInstance("AutoBuild")
      Utility:KillMaidInstance("AutoBuildPrompt")
      Utility:KillMaidInstance("AutoBuildProgression")
      Utility:KillMaidInstance("AutoBuildMob")
      Utility:KillMaidInstance("AutoBuildFight")
      Utility:KillMaidInstance("AutoBuildHold")
      MemoryLibrary:DropFeature("Enable_Auto_Build")
      if _o8451 and _o8451:GetProgress() < 100 then
        _o8451:UpdateName("Auto Build Stopped")
        _o8451:SetProgress(0)
      end
      return
    end
    local _o8452 = MemoryLibrary:GetFeature("Enable_Auto_Build") ~= nil or MemoryLibrary:Get("Random Build") ~= nil
    if not _o8452 then
      local _o8453 = NonomyLibrary:ReturnFeatures()
      local _o8454 = _o8453["Saved_Builds"]:GetSelected()
      local _o8455 = _o8454 and DeepwokenLibrary:ReadBuild(_o8454)
      if not _o8455 or MemoryLibrary:Get("Loaded Build") ~= _o8454 then
        Utility:Notify(false, "Pick a saved build and load it before starting Auto Build.")
        _o8453["Enable_Auto_Build"]:UpdateState(false, true)
        return
      end
      local _o8456 = DeepwokenLibrary:IsInCharacterCreator() and DeepwokenLibrary:GetCreatorData()
      local _o8457 = _o8456 and DeepwokenLibrary:GetLockedFlaws("Boons", DeepwokenLibrary:AsList(_o8453["Builder_Boons"]:GetSelected()), _o8456) or {}
      for _o8458, _o8459 in _o8456 and DeepwokenLibrary:GetLockedFlaws("Flaws", DeepwokenLibrary:AsList(_o8453["Builder_Flaws"]:GetSelected()), _o8456) or {} do
        table.insert(_o8457, _o8459)
      end
      if #_o8457 > 0 then
        NonomyLibrary:Dialog({Title = NonomyLibrary.Settings.Title, Description = "This account hasn't unlocked " .. table.concat(_o8457, ", ") .. ", so " .. _o8454 .. " can't be finalized. Pick boons and flaws this account has, then start Auto Build again.", Buttons = {{Name = "Close", Callback = function()
        end}}})
        _o8453["Enable_Auto_Build"]:UpdateState(false, true)
        return
      end
      _o8452 = not DeepwokenLibrary:BuildDiffers(_o8455, DeepwokenLibrary:ReadBuilder(_o8453))
      if not _o8452 then
        NonomyLibrary:Dialog({Title = NonomyLibrary.Settings.Title, Description = "The builder options don't match the saved build " .. _o8454 .. ". Overwrite " .. _o8454 .. " with the current options?", Buttons = {{Name = "Overwrite", Callback = function()
          DeepwokenLibrary:WriteBuild(_o8454, DeepwokenLibrary:ReadBuilder(_o8453))
          _o8452 = true
        end}, {Name = "Cancel", Callback = function()
            _o8453["Enable_Auto_Build"]:UpdateState(false, true)
          end}}})
      end
    end
    MemoryLibrary:CarryFeature("Enable_Auto_Build")
    if game.PlaceId == DeepwokenLibrary.MenuPlaceId then
      return
    end
    Maid.AutoBuild = task.spawn(function()
      repeat
        task.wait()
      until _o8452 and NonomyLibrary:ReturnFeatures()["Auto_Build_Progress"] and NonomyLibrary:ReturnFeatures()["Roadmap_Reminders"] and NonomyLibrary:ReturnFeatures()["Saved_Builds"] and NonomyLibrary:ReturnFeatures()["Enable_Auto_Trial_Of_One"] and DeepwokenLibrary:HasFeatures(NonomyLibrary:ReturnFeatures(), DeepwokenLibrary.BuilderFlags) and Utility:GetPlayer():GetAttribute("CharacterKey")
      local _o8460 = NonomyLibrary:ReturnFeatures()
      local _o8461 = _o8460["Auto_Build_Progress"]
      for _o8462, _o8463 in pairs(DeepwokenLibrary.AutomationOptions) do
        if _o8460[_o8462] then
          _o8460[_o8462]:UpdateSelection(_o8463)
        end
      end
      for _o8464, _o8465 in pairs(DeepwokenLibrary.AutomationFlags) do
        if _o8460[_o8464] and _o8460[_o8464].State ~= _o8465 then
          _o8460[_o8464]:UpdateState(_o8465, true)
        end
      end
      local _o8466, _o8467 = DeepwokenLibrary.BuildSteps, DeepwokenLibrary:GetBuildEntry()
      local _o8468, _o8469 = DeepwokenLibrary:IsInCharacterCreator() and 0 or math.max(_o8467.Step or 0, 1), not DeepwokenLibrary:IsInCharacterCreator() and _o8467.Build or MemoryLibrary:Get("Loaded Build")
      local _o8470 = _o8469 and DeepwokenLibrary:ReadBuild(_o8469)
      if _o8470 then
        DeepwokenLibrary:ClearCreationStats(_o8460)
        for _o8471, _o8472 in DeepwokenLibrary.BuilderFlags do
          DeepwokenLibrary:WriteComponent(_o8460[_o8472], _o8470[_o8472])
        end
        _o8460["Saved_Builds"]:UpdateSelection(_o8469)
        _o8460["Builder_Build_Name"]:UpdateText(_o8469)
        MemoryLibrary:Set("Loaded Build", _o8469)
      end
      local function _o8473(_o8474, _o8475)
        _o8461:UpdateName(_o8474 or _o8466[_o8468 + 1] or "Completed")
        _o8461:SetProgress(math.min((_o8468 + (_o8475 or 0)) / #_o8466 * 100, 100))
      end
      local function _o8476(_o8477, _o8478, _o8479, _o8480)
        local _o8481 = _o8460["Build_Webhook_Link"]:GetInput()
        if Webhook:ValidateInput(_o8481) then
          task.spawn(Webhook.SendEventMessage, Webhook, _o8481, "DeepwokenBuild", {Title = _o8477, Description = _o8478, Color = _o8479, Fields = _o8480})
        end
      end
      local function _o8482(_o8483)
        local _o8484 = os.clock()
        _o8473("Recovering Health")
        while _o8460["Enable_Auto_Build"].State and os.clock() - _o8484 < DeepwokenLibrary.BuildRecoverTimeout do
          local _o8485 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
          if not _o8485 or not _o8485.Parent or DeepwokenLibrary:GetHealthFraction() >= DeepwokenLibrary.BuildRecoverHealth and not DeepwokenLibrary:HasEffect("Knocked") then
            break
          end
          _o8485.CFrame = CFrame.new(_o8483)
          _o8485.AssemblyLinearVelocity = Vector3.zero
          task.wait()
        end
      end
      local function _o8486(_o8487)
        local _o8488 = _o8487 ~= nil and DeepwokenLibrary:CountMobsNear(_o8487.Position, DeepwokenLibrary.BuildParryRange) <= 1
        if _o8460["Enable_Auto_Parry"] and _o8460["Enable_Auto_Parry"].State ~= _o8488 then
          _o8460["Enable_Auto_Parry"]:UpdateState(_o8488, true)
        end
      end
      local function _o8489()
        return DeepwokenLibrary:HasEffect("Knocked") or DeepwokenLibrary:GetHealthFraction() < DeepwokenLibrary.BuildPanicHealth
      end
      local function _o8490(_o8491)
        _o8468 = _o8491
        DeepwokenLibrary:SetBuildStep(_o8468, _o8470 and _o8469 or nil)
        _o8473()
        if _o8468 >= #_o8466 and _o8460["Notify_Build_Complete"].State then
          _o8476("Build Complete", (_o8469 or "Auto Build") .. " finished every step.", "Success", {{"Character", Utility:GetPlayer():GetAttribute("CharacterName") or "Unknown"}})
        end
      end
      if _o8468 >= 2 and _o8468 < DeepwokenLibrary.TrialBuildStep and game.PlaceId ~= DeepwokenLibrary.PlaceIds.TrialOfOne then
        _o8490(DeepwokenLibrary.TrialBuildStep)
      end
      local _o8492
      local function _o8493()
        if Maid.AutoBuildProgression then
          return
        end
        Maid.AutoBuildProgression = task.spawn(function()
          local _o8494, _o8495, _o8496, _o8497, _o8498, _o8499 = DeepwokenLibrary:CreateLevelState({}), DeepwokenLibrary:CreateLevelState({}), {}, nil, {}, DeepwokenLibrary:GetLevel()
          while _o8460["Enable_Auto_Build"].State do
            local _o8500 = false
            repeat
              task.wait(0.5)
              local _o8501, _o8502, _o8503, _o8504 = _o8460["Builder_Race"]:GetSelected(), DeepwokenLibrary:GetPlayerData(), _o8460["Auto_Pick_Cards"].State, _o8460["Auto_Pick_Mantras"].State
              local _o8505, _o8506, _o8507 = DeepwokenLibrary:GetPickOrder(_o8460, _o8504), DeepwokenLibrary:GetTalentHand()
              if not _o8502 or DeepwokenLibrary:IsInCharacterCreator() then
                _o8500 = true
                break
              end
              local _o8508 = DeepwokenLibrary:GetLevel()
              if _o8508 > _o8499 and _o8499 > 0 and _o8460["Notify_Power_Up"].State then
                _o8476("Power " .. _o8508, "Reached Power " .. _o8508 .. ".", "Gold", {{"Character", Utility:GetPlayer():GetAttribute("CharacterName") or "Unknown"}, {"Build", _o8469 or "None"}})
              end
              _o8499 = math.max(_o8499, _o8508)
              for _o8509, _o8510 in _o8460["Roadmap_Reminders"].State and DeepwokenLibrary:GetRoadmapReminders(_o8460, _o8508) or {} do
                if not _o8498[_o8510.Key] then
                  _o8498[_o8510.Key] = true
                  Utility:Notify(false, "Roadmap: " .. _o8510.Text)
                  _o8476("Roadmap Step", _o8510.Text, "Warning", {{"Power", _o8508}})
                end
              end
              if not _o8506 then
                _o8497 = nil
              end
              if _o8506 and _o8503 then
                local _o8511, _o8512 = {}, false
                for _o8513, _o8514 in _o8506 do
                  table.insert(_o8511, tostring(_o8514.Name))
                  _o8512 = _o8512 or table.find(_o8505, tostring(_o8514.Name)) ~= nil and not table.find(_o8502.Talents or {}, tostring(_o8514.Name))
                end
                local _o8515 = _o8460["Pause_On_Card_Hand"].State and "Pick a card yourself." or _o8460["Pause_Without_Wanted"].State and not _o8512 and "No wanted cards in this hand." or nil
                if _o8515 then
                  local _o8516 = table.concat(_o8511, "|")
                  if _o8497 ~= _o8516 then
                    _o8497 = _o8516
                    Utility:Notify(false, "Auto Build paused: " .. _o8515)
                    _o8476("Card Hand Waiting", _o8515, "Warning", {{"Cards", table.concat(_o8511, "\n"), false}, {"Power", _o8508}})
                  end
                  _o8500 = true
                  break
                end
                local _o8517, _o8518 = _o8502.Talents or {}, _o8460["Enable_Card_Burning"].State and DeepwokenLibrary:AsList(_o8460["Progression_Burn_Cards"]:GetSelected()) or {}
                if _o8504 and _o8460["Enable_Mantra_Burning"].State then
                  for _o8519, _o8520 in DeepwokenLibrary:AsList(_o8460["Burn_Mantras"]:GetSelected()) do
                    table.insert(_o8518, _o8520)
                  end
                end
                local _o8521, _o8522, _o8523, _o8524, _o8525 = tonumber(_o8502.CardBurns) or 0, _o8502.FrozenCard ~= "" and _o8502.FrozenCard or nil, {}
                for _o8526, _o8527 in _o8506 do
                  local _o8528 = tostring(_o8527.Name)
                  if table.find(_o8505, _o8528) and not table.find(_o8517, _o8528) then
                    if _o8528 == _o8522 then
                      _o8524 = _o8528
                    else
                      table.insert(_o8523, _o8528)
                    end
                  elseif not _o8525 and table.find(_o8518, _o8528) and _o8528 ~= _o8522 and not _o8496[_o8528] and DeepwokenLibrary:CanBurnCard(_o8527) then
                    _o8525 = _o8528
                  end
                end
                table.sort(_o8523, function(_o8529, _o8530)
                  return table.find(_o8505, _o8529) < table.find(_o8505, _o8530)
                end)
                if _o8525 and _o8521 > 0 and #_o8506 > 1 then
                  _o8496[_o8525] = true
                  DeepwokenLibrary:BurnCard(_o8525)
                  _o8500 = true
                  break
                end
                local _o8531 = _o8523[1] or _o8524
                if _o8524 and not _o8460["Skip_Frozen_Wanted"].State then
                  _o8531 = _o8524
                end
                if _o8531 and _o8460["Freeze_Extra_Wanted"].State and not _o8507 and _o8521 > 0 and not _o8524 then
                  for _o8532, _o8533 in _o8523 do
                    if _o8533 ~= _o8531 and not _o8496[_o8533] then
                      _o8496[_o8533] = true
                      DeepwokenLibrary:FreezeCard(_o8533)
                      break
                    end
                  end
                  if DeepwokenLibrary:GetTalentHand() and #DeepwokenLibrary:GetTalentHand() < #_o8506 then
                    _o8500 = true
                    break
                  end
                end
                if _o8531 then
                  DeepwokenLibrary:ChooseCard(_o8531, _o8507)
                else
                  DeepwokenLibrary:PickTalentCard(_o8505, {"Roll", "Fold"}, DeepwokenLibrary.TalentConflicts)
                end
                table.clear(_o8496)
                _o8500 = true
                break
              end
              if _o8460["Auto_Train_Traits"].State then
                for _o8534, _o8535 in DeepwokenLibrary.ProgressionTraits do
                  local _o8536 = _o8460["Progression_Trait" .. _o8535.Key]:GetValue()
                  if (tonumber(_o8502["Trait" .. _o8535.Key]) or 0) < _o8536 then
                    _o8495.Traits = {_o8535.Key}
                    if DeepwokenLibrary:TrainTrait(_o8495, _o8536) then
                      break
                    end
                  end
                end
              end
              if not _o8460["Auto_Spend_Points"].State then
                _o8500 = true
                break
              end
              local _o8537, _o8538 = DeepwokenLibrary:GetTargetPrefix(_o8460, _o8502), {}
              local function _o8539(_o8540)
                return DeepwokenLibrary:GetStatGroup(_o8540) ~= "Attunement" or DeepwokenLibrary:HasAttunement(_o8540, _o8502)
              end
              for _o8541, _o8542 in DeepwokenLibrary:GetRoadmapTargets(_o8460, _o8508) do
                local _o8543 = _o8542 - (DeepwokenLibrary:GetAttributeValue(_o8541) or 0)
                if _o8543 > 0 and _o8539(_o8541) then
                  table.insert(_o8538, {Key = _o8541, Cap = _o8542, Missing = _o8543})
                end
              end
              for _o8544, _o8545 in #_o8538 == 0 and DeepwokenLibrary.ProgressionAttributes or {} do
                local _o8546 = _o8545.Key
                local _o8547 = _o8460[_o8537 .. _o8546]:GetValue() - DeepwokenLibrary:GetRaceBonus(_o8501, _o8546)
                local _o8548 = _o8547 - (DeepwokenLibrary:GetAttributeValue(_o8546) or 0)
                if _o8548 > 0 and _o8539(_o8546) then
                  table.insert(_o8538, {Key = _o8546, Cap = _o8547, Missing = _o8548})
                end
              end
              table.sort(_o8538, function(_o8549, _o8550)
                return _o8549.Missing > _o8550.Missing
              end)
              DeepwokenLibrary:LevelAttributes(_o8538, _o8505, 0, _o8494, true)
              _o8492 = nil
              for _o8551, _o8552 in _o8538 do
                if DeepwokenLibrary:IsAttributeOpen(_o8552.Key, _o8552.Cap) then
                  if (_o8502.AvailableAttributePoints or 0) > 0 and not DeepwokenLibrary:IsTrainingReady(_o8552.Key) then
                    _o8492 = _o8552.Key
                  end
                  break
                end
              end
              _o8500 = true
            until true
            if not _o8500 then
              break
            end
          end
        end)
      end
      _o8473()
      if _o8468 >= 1 then
        _o8493()
      end
      DeepwokenLibrary:Retry(nil, function()
        return DeepwokenLibrary:IsInCharacterCreator() or Utility:GetPlayer():GetAttribute("CurrentArea") ~= nil
      end, nil, 20)
      local function _o8553()
        local _o8554, _o8555 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart() and Utility:GetHumanoidRootPart().Position, _o8460["Trial_Travel_Speed"]:GetValue()
        for _o8556, _o8557 in pairs({Enable_Noclip = true, Enable_Fall_Damage_Change = true}) do
          if _o8460[_o8556] and _o8460[_o8556].State ~= _o8557 then
            _o8460[_o8556]:UpdateState(_o8557, true)
          end
        end
        while _o8460["Enable_Auto_Build"].State and DeepwokenLibrary:IsInCathedral() do
          local _o8558 = false
          repeat
            if DeepwokenLibrary:ClearDeathScreens() then
              task.wait(1)
              _o8558 = true
              break
            end
            local _o8559 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
            if not _o8559 then
              task.wait(0.5)
              _o8558 = true
              break
            end
            _o8554 = _o8554 or _o8559.Position
            local _o8560 = _o8554 + Vector3.new(0, DeepwokenLibrary.CathedralSafeHeight, 0)
            if DeepwokenLibrary:HasEffect("Knocked") then
              _o8473("Recovering Health")
              _o8559.CFrame = CFrame.new(_o8560)
              _o8559.AssemblyLinearVelocity = Vector3.zero
              task.wait()
              _o8558 = true
              break
            end
            local _o8561 = DeepwokenLibrary:FindNearestMob(_o8559.Position, 600, _o8554.Y - DeepwokenLibrary.BuildFallMargin)
            if not _o8561 then
              _o8473("Waiting For The Next Wave")
              _o8559.CFrame = CFrame.new(_o8560)
              _o8559.AssemblyLinearVelocity = Vector3.zero
              task.wait(0.10000000000000001)
              _o8558 = true
              break
            end
            _o8473("Clearing The Cathedral: " .. DeepwokenLibrary:GetMobTypeName(_o8561))
            local _o8562 = DeepwokenLibrary:FindMobProfile(_o8561) or {Mode = "Strike", Offset = CFrame.new(0, 0, 5), Flags = {}}
            Maid.AutoBuildMob = Utility:ApplyFeatureSettings(_o8562)
            local _o8563 = task.spawn(DeepwokenLibrary.FightMob, DeepwokenLibrary, _o8561, _o8562.Mode, _o8562.Offset, _o8555, 10, DeepwokenLibrary:GetFightHeight(_o8561), _o8554.Y - DeepwokenLibrary.BuildFallMargin, _o8562.Punish, _o8562.Rest)
            Maid.AutoBuildFight = _o8563
            while coroutine.status(_o8563) ~= "dead" and not DeepwokenLibrary:HasEffect("Knocked") and DeepwokenLibrary:IsMobAlive(_o8561) do
              _o8486(Utility:GetHumanoidRootPart())
              task.wait(0.10000000000000001)
            end
            Utility:KillMaidInstance("AutoBuildFight")
            Utility:KillMaidInstance("AutoBuildMob")
            _o8486(nil)
            _o8558 = true
          until true
          if not _o8558 then
            break
          end
        end
      end
      if game.PlaceId == DeepwokenLibrary.PlaceIds.Depths then
        MemoryLibrary:Set("DataSlot", Utility:GetPlayer():GetAttribute("DataSlot"))
        local _o8564 = -math.huge
        while _o8460["Enable_Auto_Build"].State do
          local _o8565 = false
          repeat
            if DeepwokenLibrary:ClearDeathScreens() then
              _o8473("Respawning")
              Utility:KillMaidInstance("DepthsEscape")
              if _o8460["Enable_Depths_Escape"].State then
                _o8460["Enable_Depths_Escape"]:UpdateState(false, true)
              end
              task.wait(1)
              _o8565 = true
              break
            end
            if not Utility:GetCharacterTimeout() or not Utility:GetHumanoidRootPart() then
              task.wait(1)
              _o8565 = true
              break
            end
            if DeepwokenLibrary:IsInAfterlife() then
              Utility:KillMaidInstance("DepthsEscape")
              _o8473("Wiping In The Afterlife")
              _o8476("Character Wiped", (Utility:GetPlayer():GetAttribute("CharacterName") or "The character") .. " died in the Depths. Auto Build makes a new " .. (_o8469 or "character") .. ".", "Error", {{"Power", DeepwokenLibrary:GetLevel()}})
              Maid.AutoBuildHold = DeepwokenLibrary:BuildHoldSlot(false)
              DeepwokenLibrary:WipeCharacter(Maid.AutoBuildHold, DeepwokenLibrary.WipePlayerRange, false, false)
              return
            end
            if not _o8460["Enable_Depths_Escape"].State and os.clock() - _o8564 > DeepwokenLibrary.DepthsEscapeRetry then
              _o8564 = os.clock()
              _o8473("Escaping The Depths")
              _o8460["Enable_Depths_Escape"]:UpdateState(true, true)
            end
            if _o8460["Enable_Depths_Escape"].State then
              task.wait(1)
              _o8565 = true
              break
            end
            _o8473("Hiding In The Depths")
            DeepwokenLibrary:HoldAt(Utility:GetHumanoidRootPart(), DeepwokenLibrary.DepthsHidePosition)
            task.wait()
            _o8565 = true
          until true
          if not _o8565 then
            break
          end
        end
        return
      end
      if DeepwokenLibrary:IsInCathedral() then
        _o8553()
        return
      end
      local _o8566 = Utility:GetPlayer():GetAttribute("CurrentArea")
      if game.PlaceId == DeepwokenLibrary.PlaceIds.TrialOfOne and _o8566 ~= nil and _o8566 ~= DeepwokenLibrary.TrialArea then
        Utility:Notify(false, "Auto Build stopped: the character is in " .. _o8566 .. ", not the Trial of One.")
        _o8460["Enable_Auto_Build"]:UpdateState(false, true)
        return
      end
      if _o8468 >= #_o8466 and game.PlaceId ~= DeepwokenLibrary.PlaceIds.EasternLuminant and game.PlaceId ~= DeepwokenLibrary.PlaceIds.EtreanLuminant then
        return
      end
      if _o8468 == 0 then
        local _o8567, _o8568 = DeepwokenLibrary:GetCreatorData(), DeepwokenLibrary.Requests
        local _o8569 = _o8568 and _o8568:FindFirstChild("CharacterCreator")
        if not _o8567 or not _o8569 or not Utility:GetUserInterface():FindFirstChild("CharacterCreator") then
          Utility:Notify(false, "Couldn't read the slot creator.")
          _o8460["Enable_Auto_Build"]:UpdateState(false, true)
          return
        end
        local _o8570, _o8571, _o8572, _o8573, _o8574, _o8575, _o8576, _o8577, _o8578, _o8579, _o8580 = _o8460["Builder_Spawn"]:GetSelected(), _o8460["Builder_First_Name"]:GetSelected(), _o8460["Builder_Last_Name"]:GetSelected(), _o8460["Builder_Body_Shape"]:GetSelected(), _o8460["Builder_Weapon"]:GetSelected(), _o8460["Builder_Attunement"]:GetSelected(), _o8460["Builder_Skin_Tone"]:GetValue() / 100, _o8460["Builder_Eyelashes"].State, DeepwokenLibrary:AsList(_o8460["Builder_Boons"]:GetSelected()), DeepwokenLibrary:AsList(_o8460["Builder_Flaws"]:GetSelected()), MemoryLibrary:Get("Random Build")
        if _o8580 then
          _o8570, _o8571, _o8572 = _o8580.Spawn, nil, nil
          _o8573 = DeepwokenLibrary.BuilderBodyShapes[math.random(#DeepwokenLibrary.BuilderBodyShapes)]
          _o8576, _o8577 = math.random(), math.random() < 0.5
        end
        local _o8581 = DeepwokenLibrary:GetLockedFlaws("Boons", _o8578, _o8567)
        for _o8582, _o8583 in DeepwokenLibrary:GetLockedFlaws("Flaws", _o8579, _o8567) do
          table.insert(_o8581, _o8583)
        end
        if #_o8581 > 0 and not _o8580 then
          Utility:Notify(false, "This account hasn't unlocked " .. table.concat(_o8581, ", ") .. ". Change the build's boons and flaws before starting Auto Build.")
          _o8460["Enable_Auto_Build"]:UpdateState(false, true)
          return
        end
        local _o8584, _o8585 = _o8570 and DeepwokenLibrary:GetSpawnKey(_o8570), Utility:GetUserInterface():FindFirstChild("ChoicePrompt")
        local _o8586, _o8587, _o8588 = _o8585 and (_o8585:FindFirstChild("Yes", true) or _o8585:FindFirstChild("Ok", true)), {}, 0
        local function _o8589(_o8590, _o8591)
          local _o8592 = os.clock()
          while not _o8591(DeepwokenLibrary:GetCreatorData() or _o8567) do
            if os.clock() - _o8592 > 20 then
              Utility:Notify(false, _o8590 .. " didn't match the build, so the character wasn't finalized.")
              _o8460["Enable_Auto_Build"]:UpdateState(false, true)
              return false
            end
            task.wait(0.20000000000000001)
          end
          return true
        end
        for _o8593, _o8594 in DeepwokenLibrary.BuilderAttributes do
          _o8587[_o8594] = _o8580 and 0 or math.max(_o8460["Builder_" .. _o8594]:GetValue() - DeepwokenLibrary:GetRaceBonus(_o8460["Builder_Race"]:GetSelected(), _o8594), 0)
          _o8588 = _o8588 + _o8587[_o8594]
        end
        Maid.AutoBuildPrompt = Utility:GetUserInterface().ChildAdded:Connect(function(_o8595)
          local _o8596 = _o8595.Name == "ChoicePrompt" and _o8595:WaitForChild("ChoiceFrame", 2)
          _o8596 = _o8596 and _o8596:WaitForChild("DescSheet", 2)
          local _o8597 = _o8596 and (_o8596:WaitForChild("Yes", 1) or _o8596:FindFirstChild("Ok"))
          if _o8597 then
            firesignal(_o8597.MouseButton1Click)
          end
        end)
        if _o8586 then
          firesignal(_o8586.MouseButton1Click)
        end
        _o8473("Setting Background", 0)
        if _o8584 and not _o8589("The starting location", function(_o8598)
          for _o8599, _o8600 in _o8598.SpawnLocation or {} do
            if _o8600 == _o8584 then
              return true
            end
          end
          _o8569.PickSpawn:InvokeServer(_o8584)
          return false
        end) then
          return
        end
        _o8473("Setting Names", 0.14285714285714285)
        if not _o8589("The name", function(_o8601)
          if _o8571 and _o8601.FirstName ~= _o8571 then
            _o8569.ChangeName:InvokeServer("FirstName", _o8571)
            return false
          end
          if _o8572 and _o8601.LastName ~= _o8572 then
            _o8569.ChangeName:InvokeServer("LastName", _o8572)
            return false
          end
          return true
        end) then
          return
        end
        _o8473("Setting Appearance", 0.2857142857142857)
        if not _o8589("The appearance", function(_o8602)
          if math.abs((_o8602.SkinTone or 0) - _o8576) > 0.01 then
            _o8569.ChangeTone:InvokeServer(_o8576)
            return false
          end
          if _o8573 and _o8602.BodyShape ~= _o8573 then
            _o8569.ChangeBodyShape:InvokeServer(_o8573)
            return false
          end
          if _o8602.Eyelashes == true ~= _o8577 then
            _o8569.ToggleLashes:InvokeServer(_o8577)
            return false
          end
          return true
        end) then
          return
        end
        _o8473("Setting Starting Weapon", 0.42857142857142855)
        if _o8580 then
          _o8574 = DeepwokenLibrary:PickUnlocked(_o8569.ChangeWeapon, DeepwokenLibrary.BuilderWeapons, "PrimaryWeapon") or _o8574
        end
        if _o8574 and not _o8589("The starting weapon", function(_o8603)
          if _o8603.PrimaryWeapon == _o8574 then
            return true
          end
          _o8569.ChangeWeapon:InvokeServer(_o8574)
          return false
        end) then
          return
        end
        _o8473("Setting Attributes", 0.5714285714285714)
        if _o8580 then
          local _o8604 = DeepwokenLibrary:GetCreatorData() or _o8567
          _o8588 = _o8604.AttributePoints or 0
          for _o8605, _o8606 in DeepwokenLibrary.BuilderAttributes do
            _o8587[_o8606] = _o8604["Stat" .. _o8606] or 0
            _o8588 = _o8588 + _o8587[_o8606]
          end
          for _o8607 = 1, _o8604.AttributePoints or 0 do
            local _o8608 = DeepwokenLibrary.BuilderAttributes[math.random(#DeepwokenLibrary.BuilderAttributes)]
            _o8587[_o8608] = _o8587[_o8608] + 1
          end
        end
        if _o8588 > 0 and not _o8589("The attribute points", function(_o8609)
          for _o8610, _o8611 in DeepwokenLibrary.BuilderElements do
            if (_o8609["StatElement" .. _o8611] or 0) > 0 then
              _o8569.DecreaseAttribute:InvokeServer("Element" .. _o8611)
              return false
            end
          end
          for _o8612, _o8613 in DeepwokenLibrary.BuilderAttributes do
            if (_o8609["Stat" .. _o8613] or 0) > _o8587[_o8613] then
              _o8569.DecreaseAttribute:InvokeServer(_o8613)
              return false
            end
          end
          for _o8614, _o8615 in DeepwokenLibrary.BuilderAttributes do
            if (_o8609["Stat" .. _o8615] or 0) < _o8587[_o8615] then
              _o8568.IncreaseAttribute:InvokeServer(_o8615)
              return false
            end
          end
          return true
        end) then
          return
        end
        if _o8580 then
          _o8575 = DeepwokenLibrary:PickUnlocked(_o8569.ChangeAttunement, DeepwokenLibrary.BuilderAttunements, "Attunement", "None") or _o8575
        end
        if _o8575 and not _o8589("The attunement", function(_o8616)
          if _o8616.Attunement == _o8575 and (_o8616.AttunementAlt or "") == "" then
            return true
          end
          _o8569.ChangeAttunement:InvokeServer("None")
          if _o8575 ~= "None" then
            _o8569.ChangeAttunement:InvokeServer(_o8575)
          end
          return false
        end) then
          return
        end
        _o8473("Setting Boons & Flaws", 0.7142857142857143)
        if _o8580 then
          _o8579 = {DeepwokenLibrary:PickUnlocked(_o8569.PickFlaw, DeepwokenLibrary:GetFlawNames("Flaws"), "Flaws")}
          _o8578 = {DeepwokenLibrary:PickUnlocked(_o8569.PickBoon, DeepwokenLibrary:GetFlawNames("Boons"), "Boons")}
        end
        if not _o8589("The boons and flaws", function(_o8617)
          for _o8618, _o8619 in _o8617.Boons do
            if not table.find(_o8578, _o8619) then
              _o8569.PickBoon:InvokeServer(_o8619)
              return false
            end
          end
          for _o8620, _o8621 in _o8579 do
            if not table.find(_o8617.Flaws, _o8621) then
              _o8569.PickFlaw:InvokeServer(_o8621)
              return false
            end
          end
          for _o8622, _o8623 in _o8617.Flaws do
            if not table.find(_o8579, _o8623) then
              _o8569.PickFlaw:InvokeServer(_o8623)
              return false
            end
          end
          for _o8624, _o8625 in _o8578 do
            if not table.find(_o8617.Boons, _o8625) then
              _o8569.PickBoon:InvokeServer(_o8625)
              return false
            end
          end
          return true
        end) then
          return
        end
        _o8473("Finalizing Character", 0.8571428571428571)
        local _o8626 = os.clock()
        task.spawn(_o8569.FinishCreation.InvokeServer, _o8569.FinishCreation)
        repeat
          task.wait(0.5)
        until not DeepwokenLibrary:IsInCharacterCreator() or os.clock() - _o8626 > 30
        Utility:KillMaidInstance("AutoBuildPrompt")
        if DeepwokenLibrary:IsInCharacterCreator() then
          Utility:Notify(false, "The game refused to finalize this character.")
          _o8460["Enable_Auto_Build"]:UpdateState(false, true)
          return
        end
        MemoryLibrary:Set("Random Build", nil)
        _o8490(1)
        _o8493()
      end
      _o8473("Waiting For Spawn")
      repeat
        task.wait(0.5)
        if game.PlaceId ~= DeepwokenLibrary.PlaceIds.TrialOfOne then
          DeepwokenLibrary:ClearDeathScreens()
        end
      until not DeepwokenLibrary:IsInCharacterCreator() and Utility:GetHumanoidRootPart() and (game.PlaceId == DeepwokenLibrary.PlaceIds.TrialOfOne or (Utility:GetPlayer():GetAttribute("CurrentArea") or "Character Creation") ~= "Character Creation")
      _o8473()
      if game.PlaceId == DeepwokenLibrary.PlaceIds.TrialOfOne then
        if _o8468 < 2 then
          _o8490(2)
        end
        local _o8627 = _o8460["Enable_Auto_Trial_Of_One"]
        if _o8468 < 3 then
          local _o8628 = os.clock()
          if not _o8460["Auto_Spend_Points"].State then
            _o8473("Spend Your Full Trainings", 0.5)
          end
          repeat
            task.wait(0.5)
            local _o8629 = DeepwokenLibrary:GetPlayerData()
          until _o8629 and (_o8629.FullAttributePoints or 0) <= 0 or _o8460["Auto_Spend_Points"].State and os.clock() - _o8628 > 30
          if os.clock() - _o8628 > 30 and _o8460["Auto_Spend_Points"].State and (DeepwokenLibrary:GetPlayerData().FullAttributePoints or 0) > 0 then
            Utility:Notify(false, "Full Trainings weren't spent. Set Pre-Shrine or Post-Shrine targets so they have somewhere to go.")
            _o8460["Enable_Auto_Build"]:UpdateState(false, true)
            return
          end
          _o8490(3)
        end
        if not _o8627.State then
          _o8627:UpdateState(true, true)
        end
        local function _o8630()
          local _o8631 = Utility:GetUserInterface():FindFirstChild("ChoicePrompt")
          local _o8632 = _o8631 and _o8631:FindFirstChild("Death", true)
          return _o8632 and _o8632:IsA("GuiButton") and _o8632 or nil
        end
        local _o8633 = false
        repeat
          task.wait()
          local _o8634 = Utility:GetPlayer().Character
          local _o8635 = _o8634 and _o8634:FindFirstChildOfClass("Humanoid")
          _o8633 = _o8635 ~= nil and _o8635.Health <= 0 or _o8630() ~= nil
        until not _o8627.State or _o8633
        _o8490(DeepwokenLibrary.TrialBuildStep)
        if _o8633 then
          _o8473("Choosing Death")
          local _o8636 = os.clock()
          repeat
            task.wait(0.25)
          until DeepwokenLibrary:HasDeathOption() or os.clock() - _o8636 > 20
          DeepwokenLibrary:ChooseDeathOption(20)
          _o8473()
        end
        while _o8460["Enable_Auto_Build"].State do
          DeepwokenLibrary:ClearDeathScreens()
          task.wait(1)
        end
        return
      end
      if _o8468 >= DeepwokenLibrary.TrialBuildStep then
        if game.PlaceId == DeepwokenLibrary.PlaceIds.EasternLuminant then
          if _o8468 < DeepwokenLibrary.TrialBuildStep + 1 then
            _o8490(DeepwokenLibrary.TrialBuildStep + 1)
          end
          local _o8637, _o8638 = DeepwokenLibrary.BuildAreaPosition, _o8460["Trial_Travel_Speed"]:GetValue()
          for _o8639, _o8640 in pairs({Enable_Fly = true, Enable_Noclip = true, Enable_Fall_Damage_Change = true}) do
            if _o8460[_o8639] and _o8460[_o8639].State ~= _o8640 then
              _o8460[_o8639]:UpdateState(_o8640, true)
            end
          end
          local function _o8641(_o8642)
            return DeepwokenLibrary:IsSeen(_o8642, DeepwokenLibrary.BuildNearRange, DeepwokenLibrary.BuildSightRange)
          end
          local _o8643, _o8644 = {}, os.clock()
          local function _o8645()
            local _o8646 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
            local _o8647, _o8648 = DeepwokenLibrary:FindProfiledMob(_o8637, DeepwokenLibrary.BuildRoamRange, DeepwokenLibrary:GetBuildFarmMobs(DeepwokenLibrary:GetLevel()), _o8643, _o8646 and _o8646.Position, DeepwokenLibrary.BuildHealthWeight)
            local _o8649 = _o8647 and _o8647.HumanoidRootPart.Position
            if _o8647 and not _o8641(_o8649) and not _o8641(_o8649 + Vector3.new(0, DeepwokenLibrary.StrikeRestHeight, 0)) then
              return _o8647, _o8648
            end
          end
          local function _o8650(_o8651, _o8652)
            local _o8653 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
            local _o8654, _o8655 = _o8653 and DeepwokenLibrary:GetGroundHeight(_o8653.Position, _o8653.Position.Y + DeepwokenLibrary.BuildGroundClimb, true), 0
            while _o8653 and _o8653.Parent and _o8460["Enable_Auto_Build"].State do
              local _o8656 = false
              repeat
                if _o8652 and (not _o8641(_o8653.Position) and _o8645() or os.clock() - _o8644 > DeepwokenLibrary.BuildIdleHop) then
                  break
                end
                local _o8657, _o8658 = _o8651 - _o8653.Position, _o8652 or _o8641(_o8653.Position)
                _o8655 = _o8658 and DeepwokenLibrary.BuildCoverSteps or math.max(_o8655 - 1, 0)
                if _o8655 > 0 then
                  local _o8659 = _o8657 * Vector3.new(1, 0, 1)
                  if _o8659.Magnitude < 1 then
                    break
                  end
                  local _o8660 = _o8653.Position + _o8659.Unit * math.min(DeepwokenLibrary.BuildFlightStep, _o8659.Magnitude)
                  _o8473(_o8652 and "Roaming Underground" or "Burrowing Past Players")
                  DeepwokenLibrary:RequestStream(_o8660, 300)
                  _o8654 = DeepwokenLibrary:GetGroundHeight(Vector3.new(_o8660.X, _o8654, _o8660.Z), _o8654 + DeepwokenLibrary.BuildGroundClimb, true)
                  local _o8661, _o8662 = DeepwokenLibrary:BurrowTo(CFrame.new(_o8660.X, _o8654, _o8660.Z), _o8638, DeepwokenLibrary.BuildBurrowDepth, 0)
                  if _o8662 then
                    _o8662(true)
                  end
                  if _o8661 then
                    _o8656 = true
                    break
                  end
                end
                if _o8657.Magnitude < 1 then
                  break
                end
                local _o8663 = _o8653.Position + _o8657.Unit * math.min(DeepwokenLibrary.BuildFlightStep, _o8657.Magnitude)
                while DeepwokenLibrary:IsInWater(_o8663) do
                  _o8663 = _o8663 + Vector3.new(0, 4, 0)
                end
                _o8473()
                DeepwokenLibrary:RequestStream(_o8663, 300)
                DeepwokenLibrary:MoveTo(CFrame.new(_o8663), _o8638)
                _o8656 = true
              until true
              if not _o8656 then
                break
              end
            end
          end
          local function _o8664()
            local _o8665 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
            return _o8665 ~= nil and ((_o8665.Position - _o8637) * Vector3.new(1, 0, 1)).Magnitude <= DeepwokenLibrary.BuildArrivalRange
          end
          for _o8666 = 1, 3 do
            if _o8664() or not Utility:GetCharacterTimeout() then
              break
            end
            _o8650(_o8637)
            task.wait(2)
          end
          if not _o8664() then
            Utility:Notify(false, "Auto Build couldn't reach " .. DeepwokenLibrary.BuildArea .. ".")
            _o8460["Enable_Auto_Build"]:UpdateState(false, true)
            return
          end
          if _o8468 < #_o8466 then
            _o8490(#_o8466)
          end
          local _o8667, _o8668, _o8669, _o8670, _o8671 = 1, false, {}, -math.huge, {}
          local function _o8672(_o8673)
            Utility:KillMaidInstance("AutoBuildFight")
            _o8473("Leaving Combat")
            local _o8674 = os.clock()
            while _o8460["Enable_Auto_Build"].State and DeepwokenLibrary:HasEffect("Danger") and os.clock() - _o8674 < DeepwokenLibrary.BuildCombatTimeout do
              local _o8675 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
              if _o8675 then
                _o8675.CFrame = CFrame.new(_o8675.Position.X, DeepwokenLibrary:GetGroundHeight(_o8675.Position, _o8675.Position.Y + DeepwokenLibrary.BuildGroundClimb, true) - DeepwokenLibrary.BuildBurrowDepth * 2, _o8675.Position.Z)
                _o8675.AssemblyLinearVelocity = Vector3.zero
              end
              task.wait()
            end
            if _o8460["Enable_Auto_Build"].State and not DeepwokenLibrary:HasEffect("Danger") then
              _o8473("Switching Servers")
              DeepwokenLibrary:HopThroughMenu("DataSlot", _o8673)
            end
          end
          local function _o8676()
            local _o8677 = os.clock()
            for _o8678 = #_o8669, 1, -1 do
              if _o8677 - _o8669[_o8678] > DeepwokenLibrary.BuildSightingWindow then
                table.remove(_o8669, _o8678)
              end
            end
            table.insert(_o8669, _o8677)
            if #_o8669 >= DeepwokenLibrary.BuildHopSightings then
              _o8672("Players keep finding the farm, switching servers...")
            end
          end
          local function _o8679()
            local _o8680 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
            if _o8680 then
              _o8482(Vector3.new(_o8680.Position.X, DeepwokenLibrary:GetGroundHeight(_o8680.Position, _o8680.Position.Y + DeepwokenLibrary.BuildGroundClimb, true) - DeepwokenLibrary.BuildBurrowDepth * 2, _o8680.Position.Z))
            end
          end
          while _o8460["Enable_Auto_Build"].State do
            local _o8681 = false
            repeat
              if DeepwokenLibrary:ClearDeathScreens() then
                _o8473("Respawning")
                task.wait(1)
                _o8681 = true
                break
              end
              if _o8489() then
                _o8679()
                _o8681 = true
                break
              end
              local _o8682 = _o8492 and _o8671[_o8492] ~= DeepwokenLibrary:GetLevel() and DeepwokenLibrary:GetTrainingGear(_o8492)
              local _o8683 = _o8682 and os.clock() - _o8670 > DeepwokenLibrary.BuildTrainingCooldown and Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
              if _o8683 then
                _o8670 = os.clock()
                local _o8684, _o8685, _o8686 = _o8492, Vector3.new(_o8683.Position.X, DeepwokenLibrary:GetGroundHeight(_o8683.Position, _o8683.Position.Y + DeepwokenLibrary.BuildGroundClimb, true) - DeepwokenLibrary.BuildBurrowDepth * 2, _o8683.Position.Z), os.clock() + DeepwokenLibrary.BuildTrainingSettle
                _o8473("Training " .. DeepwokenLibrary:GetAttributeName(_o8684))
                DeepwokenLibrary:UseTrainingGear(_o8682)
                repeat
                  _o8683.CFrame = CFrame.new(_o8685)
                  _o8683.AssemblyLinearVelocity = Vector3.zero
                  task.wait()
                until os.clock() >= _o8686 or DeepwokenLibrary:IsTrainingReady(_o8684) or _o8489() or not _o8683.Parent
                if not DeepwokenLibrary:IsTrainingReady(_o8684) then
                  _o8671[_o8684] = DeepwokenLibrary:GetLevel()
                end
                Utility:GetHumanoid():UnequipTools()
                _o8681 = true
                break
              end
              if not _o8668 and DeepwokenLibrary:GetPendingShrine(_o8460, DeepwokenLibrary:GetLevel()) then
                _o8668 = true
                _o8473("Using The Shrine Of Order")
                _o8650(DeepwokenLibrary.ShrineOfOrder.Position + Vector3.new(0, 2, 5))
                if DeepwokenLibrary:UseShrineOfOrder() then
                  DeepwokenLibrary:SetBuildFlag("Shrined", true)
                  _o8476("Shrine Of Order", "Used the Shrine of Order at Power " .. DeepwokenLibrary:GetLevel() .. ".", "Success", {{"Build", _o8469 or "None"}})
                else
                  Utility:Notify(false, "The Shrine of Order didn't take the deal. Use it yourself, Auto Build keeps farming.")
                end
                _o8681 = true
                break
              end
              local _o8687, _o8688, _o8689 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), _o8645()
              if _o8688 or not _o8664() then
                _o8644 = os.clock()
              elseif os.clock() - _o8644 > DeepwokenLibrary.BuildIdleHop then
                _o8672("No mobs left at the farm, switching servers...")
              end
              if _o8688 then
                _o8473("Farming " .. DeepwokenLibrary:GetMobTypeName(_o8688))
                Maid.AutoBuildMob = Utility:ApplyFeatureSettings(_o8689)
                local _o8690 = _o8688.HumanoidRootPart.Position.Y - DeepwokenLibrary.BuildFallMargin
                local _o8691 = task.spawn(DeepwokenLibrary.FightMob, DeepwokenLibrary, _o8688, _o8689.Mode, _o8689.Offset, _o8638, DeepwokenLibrary.BuildFarmTimeout, DeepwokenLibrary:GetFightHeight(_o8688), _o8690, _o8689.Punish, _o8689.Rest)
                Maid.AutoBuildFight = _o8691
                local _o8692, _o8693 = math.huge, os.clock()
                while coroutine.status(_o8691) ~= "dead" do
                  local _o8694 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
                  if _o8489() then
                    _o8643[_o8688] = os.clock() + DeepwokenLibrary.BuildSkipTime
                    break
                  end
                  if not DeepwokenLibrary:IsMobAlive(_o8688) then
                    break
                  end
                  if not DeepwokenLibrary:IsMobAlive(_o8688, _o8690) then
                    _o8643[_o8688] = os.clock() + DeepwokenLibrary.BuildSkipTime
                    break
                  end
                  local _o8695 = _o8688:FindFirstChildOfClass("Humanoid")
                  local _o8696 = _o8695 and _o8695.Health or 0
                  if _o8696 < _o8692 then
                    _o8692, _o8693 = _o8696, os.clock()
                  elseif os.clock() - _o8693 > DeepwokenLibrary.BuildStuckTimeout then
                    _o8643[_o8688] = os.clock() + DeepwokenLibrary.BuildSkipTime
                    break
                  end
                  if _o8694 and _o8641(_o8694.Position) then
                    _o8473("Hiding From Players")
                    Utility:KillMaidInstance("AutoBuildFight")
                    Utility:KillMaidInstance("AutoBuildMob")
                    _o8676()
                    _o8667 = _o8667 % #DeepwokenLibrary.BuildPatrolPoints + 1
                    _o8650(DeepwokenLibrary.BuildPatrolPoints[_o8667], true)
                    break
                  end
                  _o8486(_o8694)
                  task.wait(0.10000000000000001)
                end
                Utility:KillMaidInstance("AutoBuildFight")
                Utility:KillMaidInstance("AutoBuildMob")
                _o8486(nil)
              elseif _o8687 and not _o8664() then
                _o8650(_o8637)
              elseif _o8687 then
                _o8667 = _o8667 % #DeepwokenLibrary.BuildPatrolPoints + 1
                _o8650(DeepwokenLibrary.BuildPatrolPoints[_o8667], true)
              end
              task.wait(0.5)
              _o8681 = true
            until true
            if not _o8681 then
              break
            end
          end
          return
        end
        if game.PlaceId ~= DeepwokenLibrary.PlaceIds.EtreanLuminant then
          _o8490(#_o8466)
          return
        end
        local _o8697 = DeepwokenLibrary:GetRealmPosition("Eastern Luminant")
        while _o8460["Enable_Auto_Build"].State do
          _o8473()
          DeepwokenLibrary:RequestStream(_o8697, 1000)
          DeepwokenLibrary:VoidCharacter()
          local _o8698 = Utility:GetPlayer().CharacterAdded:Wait():WaitForChild("HumanoidRootPart")
          while _o8698.Parent do
            _o8698.CFrame = CFrame.new(_o8697)
            _o8698.AssemblyLinearVelocity = Vector3.zero
            task.wait()
          end
          task.wait(3)
        end
        return
      end
      local _o8699, _o8700 = DeepwokenLibrary:GetTrialStep(_o8460)
      local _o8701
      while _o8699 and _o8700 do
        if _o8701 ~= _o8700 then
          _o8701 = _o8700
          _o8473("Before Trial: " .. _o8700, 0)
        end
        task.wait(1)
        _o8699, _o8700 = DeepwokenLibrary:GetTrialStep(_o8460)
      end
      if not _o8699 then
        _o8490(#_o8466)
        return
      end
      if game.PlaceId ~= DeepwokenLibrary.PlaceIds.EtreanLuminant then
        Utility:Notify(false, "Auto Build reaches the Trial of One from Etrean Luminant only.")
        _o8460["Enable_Auto_Build"]:UpdateState(false, true)
        return
      end
      if DeepwokenLibrary:GetLevel() ~= 1 then
        Utility:Notify(false, "The Trial of One step was reached after Power 1, and only Power 1 characters can enter. Move it to Power 1 in the roadmap.")
        _o8460["Enable_Auto_Build"]:UpdateState(false, true)
        return
      end
      _o8473()
      local _o8702 = DeepwokenLibrary:GetRealmPosition("Trial Of One")
      DeepwokenLibrary:RequestStream(_o8702, 1000)
      DeepwokenLibrary:VoidCharacter()
      local _o8703 = Utility:GetPlayer().CharacterAdded:Wait():WaitForChild("HumanoidRootPart")
      while _o8703.Parent do
        _o8703.CFrame = CFrame.new(_o8702)
        _o8703.AssemblyLinearVelocity = Vector3.zero
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o8449]:CheckBox({Name = "Auto Spend Points", Default = true, Callback = function(_o8704)
  end}, "Auto_Spend_Points")
  Sections[_o8449]:CheckBox({Name = "Auto Pick Cards", Default = true, Callback = function(_o8705)
  end}, "Auto_Pick_Cards")
  Sections[_o8449]:CheckBox({Name = "Auto Pick Mantras", Default = true, Callback = function(_o8706)
  end}, "Auto_Pick_Mantras")
  Sections[_o8449]:CheckBox({Name = "Auto Train Traits", Default = true, Callback = function(_o8707)
  end}, "Auto_Train_Traits")
  Sections[_o8449]:CheckBox({Name = "Shrine And Oath Reminders", Default = true, Callback = function(_o8708)
  end}, "Roadmap_Reminders")
  Sections[_o8449]:ProgressBar({Name = "Waiting To Build", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Auto_Build_Progress")
  Sections[_o8449]:Paragraph({Header = "Build Plan", Body = DeepwokenLibrary:DescribeProgression({})}, "Progression_Summary")
end
_o8389["Games/Deepwoken/Features/Auto Diluvian.lua"] = function(...)
  local _o8709 = "Auto Diluvian"
  Sections[_o8709]:Toggle({Name = "Enable Auto Diluvian", KeybindEnabled = true, Default = false, Callback = function(_o8710)
    if not _o8710 then
      Utility:KillMaidInstance("AutoDiluvian")
      Utility:KillMaidInstance("AutoDiluvianHold")
      Utility:KillMaidInstance("AutoDiluvianRunHold")
      Utility:KillMaidInstance("AutoDiluvianSettings")
      MemoryLibrary:DropFeature("Enable_Auto_Diluvian")
      MemoryLibrary:Set("Diluvian Ready", nil)
      MemoryLibrary:Set("Diluvian Stop", nil)
      MemoryLibrary:Set("StartMenu", nil)
      return
    end
    local _o8711 = MemoryLibrary:GetFeature("Enable_Auto_Diluvian") ~= nil or DeepwokenLibrary:GetDiluvianArena() ~= nil or DeepwokenLibrary:IsInCharacterCreator()
    if not _o8711 then
      NonomyLibrary:Dialog({Title = NonomyLibrary.Settings.Title, Description = "Auto Diluvian needs a bow slot of its own. It spends every point and talent card on bow damage" .. (NonomyLibrary:ReturnFeatures()["Wipe_Character"].State and ", and it wipes this slot's character every run" or "") .. ". Use this slot?", Buttons = {{Name = "Confirm", Callback = function()
        _o8711 = true
      end}, {Name = "Cancel", Callback = function()
          NonomyLibrary:ReturnFeatures()["Enable_Auto_Diluvian"]:UpdateState(false, true)
        end}}})
    end
    Maid.AutoDiluvianHold = DeepwokenLibrary:BuildHoldSlot(false)
    Maid.AutoDiluvian = task.spawn(function()
      repeat
        task.wait()
      until _o8711 and NonomyLibrary:ReturnFeatures()["Stop_Action"]
      local _o8712, _o8713 = NonomyLibrary:ReturnFeatures(), Maid.AutoDiluvianHold
      local _o8714 = {All = _o8712["Loot_All"].State, Always = _o8712["Always_Loot"].State and _o8712["Always_Loot_Items"]:GetOptions() or {}, Names = _o8712["Item_Loot"].State and DeepwokenLibrary:ParseItemNames(_o8712["Item_Names"]:GetInput()) or {}, Rarities = _o8712["Loot_All"].State and _o8712["Loot_All_Rarities"]:GetOptions() or {}, Stats = {}}
      for _o8715, _o8716 in pairs(DeepwokenLibrary.StatLootFilters) do
        if _o8712[_o8716.Flag].State then
          local _o8717 = {}
          for _o8718, _o8719 in ipairs(_o8716.Stats) do
            table.insert(_o8717, {_o8719[1], _o8712[_o8719[2]]:GetValue()})
          end
          _o8714.Stats[_o8715] = {Checks = _o8717, Strict = _o8712[_o8716.Strict].State}
        end
      end
      MemoryLibrary:CarryFeature("Enable_Auto_Diluvian")
      MemoryLibrary:Set("StartMenu", true)
      if game.PlaceId == DeepwokenLibrary.MenuPlaceId then
        return
      end
      if not DeepwokenLibrary:Retry(nil, function()
        return DeepwokenLibrary:IsInCharacterCreator() or DeepwokenLibrary:GetDiluvianArena() ~= nil or game.PlaceId ~= DeepwokenLibrary.PlaceIds.TrialOfOne and Utility:GetCharacterTimeout() and Utility:GetPlayer():GetAttribute("CurrentArea") ~= nil
      end, nil, 60) then
        Utility:Notify(false, "Couldn't find the character or the Diluvian Mechanism.")
        _o8712["Enable_Auto_Diluvian"]:UpdateState(false, true)
        return
      end
      task.wait(2)
      local _o8720 = DeepwokenLibrary:GetDiluvianArena()
      if DeepwokenLibrary:IsInCharacterCreator() then
        MemoryLibrary:Set("Diluvian Ready", true)
        if not DeepwokenLibrary:FinishCharacterCreation({Weapon = "Ironcry", KeepAttribute = "WeaponMedium", Boons = {"Autodidact", "Survivalist"}, Flaws = {"Manic", "Obvious"}, Spawn = "DiluvianMechanism"}) then
          Utility:Notify(false, "A boon or flaw didn't select, so the character wasn't finalized.")
          _o8712["Enable_Auto_Diluvian"]:UpdateState(false, true)
        end
        return
      end
      if _o8720 then
        MemoryLibrary:Set("Diluvian Ready", nil)
        Utility:KillMaidInstance("AutoDiluvianSettings")
        Maid.AutoDiluvianSettings = Utility:ApplyFeatureSettings(DeepwokenLibrary:GetDiluvianSettings(not DeepwokenLibrary:HasLootRules(_o8714)))
        local _o8721 = DeepwokenLibrary:CreateDiluvianRun(_o8720, 125)
        Maid.AutoDiluvianRunHold = DeepwokenLibrary:BuildDiluvianHold(_o8721)
        while NonomyLibrary:ReturnFeatures()["Enable_Auto_Diluvian"].State do
          _o8712 = NonomyLibrary:ReturnFeatures()
          if DeepwokenLibrary:IsBowMissing(_o8721) then
            Utility:Notify(false, "Auto Diluvian needs the Bow starter weapon.")
            _o8712["Enable_Auto_Diluvian"]:UpdateState(false, true)
            return
          end
          if DeepwokenLibrary:DiluvianStep(_o8721, _o8712["Stop_After_Waves"]:GetOptions()) == "Stop" then
            MemoryLibrary:Set("Diluvian Stop", true)
            if not DeepwokenLibrary:LeaveDiluvian(_o8721) then
              MemoryLibrary:Set("Diluvian Stop", nil)
              Utility:Notify(false, "Couldn't leave the Diluvian Mechanism, carrying on with the run.")
            end
          end
          task.wait(0.050000000000000003)
        end
        return
      end
      if game.PlaceId == DeepwokenLibrary.PlaceIds.Depths and not DeepwokenLibrary:IsInAfterlife() and (MemoryLibrary:Get("Diluvian Ready") or MemoryLibrary:Get("Diluvian Stop") or not _o8712["Wipe_Character"].State) then
        if MemoryLibrary:Get("Diluvian Stop") ~= nil and _o8712["Stop_Action"]:GetSelected() ~= "Restart Only" then
          Utility:KillMaidInstance("AutoDiluvianSettings")
          Maid.AutoDiluvianSettings = Utility:ApplyFeatureSettings({Flags = {Enable_Noclip = true, Enable_Fall_Damage_Change = true}, Options = {Fall_Damage_Type = "No Fall Damage"}})
          local _o8722, _o8723 = DeepwokenLibrary:SellAtCastleLight(125, _o8712["Stop_Action"]:GetSelected() == "Sell Non Auto-Looted" and _o8714 or nil)
          Utility:KillMaidInstance("AutoDiluvianSettings")
          Utility:Notify(false, _o8722 and string.format("Sold %d items at Castle Light, kept %d.", _o8722, _o8723) or "Couldn't sell at Castle Light, going back in.")
        end
        MemoryLibrary:Set("Diluvian Stop", nil)
        if not DeepwokenLibrary:EnterDiluvian(125, false, 2) then
          Utility:Notify(false, "Couldn't enter the Diluvian Mechanism.")
          _o8712["Enable_Auto_Diluvian"]:UpdateState(false, true)
        end
        return
      end
      if not _o8712["Wipe_Character"].State and not DeepwokenLibrary:IsInAfterlife() then
        Utility:Notify(false, "Start Auto Diluvian in the Depths, or turn on Wipe Character.")
        _o8712["Enable_Auto_Diluvian"]:UpdateState(false, true)
        return
      end
      if _o8712["Enable_Fall_Damage_Change"].State then
        _o8712["Enable_Fall_Damage_Change"]:UpdateState(false, true)
      end
      if not DeepwokenLibrary:WipeCharacter(_o8713, 250, false, false) then
        Utility:Notify(false, "Couldn't wipe the character, stopping Auto Diluvian.")
        _o8712["Enable_Auto_Diluvian"]:UpdateState(false, true)
      end
    end)
  end}, "Enable_Auto_Diluvian")
  Sections[_o8709]:CheckBox({Name = "Wipe Character", Default = false, Callback = function(_o8724)
  end}, "WriteHere")
  Sections[_o8709]:Dropdown({Name = "Stop After Waves", Search = false, Multi = true, Required = false, Options = {"5", "10", "15", "20", "25", "30", "35", "40", "45", "50"}, Default = {}, Callback = function(_o8725)
  end}, "WriteHere")
  Sections[_o8709]:Dropdown({Name = "Stop Action", Search = false, Multi = false, Required = true, Options = {"Sell All Loot", "Sell Non Auto-Looted", "Restart Only"}, Default = 1, Callback = function(_o8726)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Auto Loot.lua"] = function(...)
  local _o8727 = "Auto Loot"
  Sections[_o8727]:Toggle({Name = "Enable Auto Loot", KeybindEnabled = true, Default = false, Callback = function(_o8728)
    if not _o8728 then
      Utility:KillMaidInstance("AutoLoot")
      return
    end
    Maid.AutoLoot = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Loot"].State do
        local _o8729, _o8730, _o8731 = NonomyLibrary:ReturnFeatures(), DeepwokenLibrary:GetLootPrompt()
        if _o8730 and _o8731 then
          local _o8732, _o8733 = _o8729["Loot_All_Rarities"]:GetOptions(), false
          for _o8734, _o8735 in pairs(_o8732) do
            _o8733 = _o8733 or _o8735
          end
          if _o8729["Loot_All"].State and not _o8733 then
            _o8730:FireServer("LOOT_ALL")
            if DeepwokenLibrary:IsOverweight() then
              _o8730:FireServer("EXIT")
            end
          else
            local _o8736, _o8737 = 0, DeepwokenLibrary:ParseItemNames(_o8729["Item_Names"]:GetInput())
            for _o8738, _o8739 in ipairs(_o8731:GetChildren()) do
              local _o8740 = false
              repeat
                if not _o8739:IsA("TextButton") then
                  _o8740 = true
                  break
                end
                if not _o8739.AutoButtonColor then
                  _o8736 = _o8736 + 1
                  _o8740 = true
                  break
                end
                local _o8741 = DeepwokenLibrary:IsOverweight()
                local _o8742 = _o8729["Always_Loot"].State and DeepwokenLibrary:ShouldAlwaysLoot(_o8739, _o8729["Always_Loot_Items"]:GetOptions(), _o8741)
                if not _o8742 and not _o8741 then
                  local _o8743 = DeepwokenLibrary:GetLootType(_o8739)
                  local _o8744 = _o8743 and DeepwokenLibrary.StatLootFilters[_o8743]
                  _o8742 = _o8729["Item_Loot"].State and DeepwokenLibrary:MatchesItemNames(_o8739, _o8737)
                  if not _o8742 and _o8744 and _o8729[_o8744.Flag].State then
                    local _o8745 = {}
                    for _o8746, _o8747 in ipairs(_o8744.Stats) do
                      table.insert(_o8745, {_o8747[1], _o8729[_o8747[2]]:GetValue()})
                    end
                    _o8742 = DeepwokenLibrary:MatchesStats(DeepwokenLibrary:GetLootStats(_o8739), _o8745, _o8729[_o8744.Strict].State)
                  end
                  if not _o8742 and _o8729["Loot_All"].State then
                    _o8742 = _o8732[DeepwokenLibrary:IdentifyRarity(_o8739.BackgroundColor3)] == true
                  end
                end
                if _o8742 then
                  _o8736 = _o8736 + 1
                  _o8730:FireServer(_o8739.Name)
                  task.wait(_o8729["Take_Delay"]:GetValue())
                end
                _o8740 = true
              until true
              if not _o8740 then
                break
              end
            end
            if _o8736 == 0 and _o8729["Auto_Close_Chest"].State then
              _o8730:FireServer("EXIT")
            end
          end
        end
        task.wait(_o8729["Loot_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8727]:CheckBox({Name = "Auto Close Chest", Default = false, Callback = function(_o8748)
  end}, "WriteHere")
  Sections[_o8727]:Slider({Name = "Loot Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.20000000000000001, Callback = function(_o8749)
  end}, "WriteHere")
  Sections[_o8727]:Slider({Name = "Take Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.10000000000000001, Callback = function(_o8750)
  end}, "WriteHere")
  Sections[_o8727]:Divider()
  Sections[_o8727]:CheckBox({Name = "Always Loot", Default = false, Callback = function(_o8751)
  end}, "WriteHere")
  Sections[_o8727]:Dropdown({Name = "Always Loot Items", Search = false, Multi = true, Required = false, Options = DeepwokenLibrary.AlwaysLootCategories, Default = {}, Callback = function(_o8752)
  end}, "WriteHere")
  Sections[_o8727]:Divider()
  Sections[_o8727]:CheckBox({Name = "Item Loot", Default = false, Callback = function(_o8753)
  end}, "WriteHere")
  Sections[_o8727]:Input({Name = "Item Names", Placeholder = "Lunar Ring; Kyrsan Medallion", AcceptedCharacters = "All", Callback = function(_o8754)
  end}, "WriteHere")
  Sections[_o8727]:Divider()
  Sections[_o8727]:CheckBox({Name = "Loot All", Default = false, Callback = function(_o8755)
  end}, "WriteHere")
  Sections[_o8727]:Dropdown({Name = "Loot All Rarities", Search = false, Multi = true, Required = false, Options = DeepwokenLibrary.LootRarities, Default = {}, Callback = function(_o8756)
  end}, "WriteHere")
  Sections[_o8727]:Divider()
  Sections[_o8727]:Toggle({Name = "Enable Auto Open Chest", KeybindEnabled = true, Default = false, Callback = function(_o8757)
    if not _o8757 then
      Utility:KillMaidInstance("AutoOpenChest")
      return
    end
    Maid.AutoOpenChest = task.spawn(function()
      local _o8758 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Chest"].State do
        local _o8759, _o8760 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o8760 and not Utility:GetUserInterface():FindFirstChild("ChoicePrompt") then
          for _o8761, _o8762 in ipairs(DeepwokenLibrary:GetChests(_o8760.Position, _o8759["Open_Range"]:GetValue())) do
            if not _o8758[_o8762] then
              fireproximityprompt(_o8762:FindFirstChild("InteractPrompt", true), _o8759["Open_Range"]:GetValue())
              if Utility:GetUserInterface():WaitForChild("ChoicePrompt", 1) then
                _o8758[_o8762] = true
              end
              break
            end
          end
        end
        task.wait(_o8759["Open_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8727]:Slider({Name = "Open Range", DisplayMethod = "Round", Minimum = 5, Maximum = 20, Default = 10, Callback = function(_o8763)
  end}, "WriteHere")
  Sections[_o8727]:Slider({Name = "Open Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.20000000000000001, Callback = function(_o8764)
  end}, "WriteHere")
  Sections[_o8727]:Divider()
  Sections[_o8727]:Toggle({Name = "Enable No Loot Cooldown", KeybindEnabled = true, Default = false, Callback = function(_o8765)
    if not _o8765 then
      Utility:KillMaidInstance("NoLootCooldown")
      return
    end
    Utility:KillMaidInstance("NoLootCooldown")
    local _o8766 = Services.ReplicatedStorage:FindFirstChild("Info") and Services.ReplicatedStorage.Info:FindFirstChild("RealmInfo")
    local _o8767 = _o8766 and require(_o8766)
    if not _o8767 then
      return
    end
    local _o8768 = rawget(_o8767, "IsInstanced")
    Maid.NoLootCooldown = function()
      _o8767.IsInstanced = _o8768
    end
    _o8767.IsInstanced = true
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Auto Parry.lua"] = function(...)
  local _o8769 = "Auto Parry"
  Sections[_o8769]:Toggle({Name = "Enable Auto Parry", KeybindEnabled = true, Default = false, Callback = function(_o8770)
    if not _o8770 then
      Utility:KillMaidInstance("AutoParry")
      Utility:KillMaidInstance("AutoParryEffects")
      Utility:KillMaidInstance("AutoParryLargeEffects")
      Utility:KillMaidInstance("AutoParryBatchEffects")
      Utility:KillMaidInstance("AutoParryProjectiles")
      Utility:KillMaidInstance("AutoParryManual")
      Utility:KillMaidInstance("AutoParryAnchor")
      return
    end
    local _o8771 = Services.ReplicatedStorage:FindFirstChild("Requests")
    if not _o8771 or not DeepwokenLibrary.EffectReplicator then
      Utility:Notify(false, "Couldn't find the game's combat requests.")
      return
    end
    local _o8772, _o8773, _o8774 = ParryInstructions:LoadData()
    local _o8775, _o8776, _o8777, _o8778, _o8779, _o8780, _o8781, _o8782, _o8783, _o8784, _o8785, _o8786, _o8787, _o8788, _o8789, _o8790, _o8791, _o8792 = ParryInstructions:GetAnimationIndex(), setmetatable({}, {__mode = "k"}), setmetatable({}, {__mode = "k"}), setmetatable({}, {__mode = "k"}), setmetatable({}, {__mode = "k"}), {}, {}, {}, nil, _o8774.Imported ~= nil, 0, 0, 0, 0, false, 0
    local _o8793, _o8794, _o8795 = 0, 0
    local _o8796, _o8797 = (os.clock())
    local _o8798, _o8799 = Instance.new("Folder"), function()
      _o8784, _o8785 = false, os.clock()
      ParryInstructions:SaveData(_o8772, _o8773, _o8774)
    end
    _o8798.Destroying:Connect(function()
      if _o8784 then
        _o8799()
      end
    end)
    Maid.AutoParryAnchor = _o8798
    local _o8807, _o8808 = function(_o8800, _o8801, _o8802, _o8803)
      local _o8804 = DateTime.now().UnixTimestampMillis
      local _o8805 = {Stamp = os.date("%H:%M:%S", math.floor(_o8804 / 1000)) .. string.format(".%02d", math.floor(_o8804 % 1000 / 10)), Time = math.floor(_o8804 / 1000), Kind = _o8800, Text = _o8801, Color = _o8802, Subject = _o8803}
      if _o8800 == "Data" then
        ParryInstructions:AddHistory(_o8774, _o8801)
      end
      ParryDebugger:Push(_o8805)
    end, function(_o8806)
        return _o8806 and (_o8806.Entry and _o8806.Entry.Id or _o8806.Projectile and "Projectile: " .. _o8806.Projectile.Name) or nil
      end
    local _o8830, _o8831, _o8832, _o8833, _o8834, _o8835, _o8836 = function(_o8809)
      if _o8772[_o8809.Id] or _o8774.Removed[_o8809.Id] then
        return
      end
      local _o8810 = NonomyLibrary:ReturnFeatures()["Parry_Entry"]
      local _o8811 = _o8810:GetSelected()
      _o8772[_o8809.Id] = {Name = ParryInstructions:GetEntryName(_o8809.Id, _o8809.Info), Seen = true, Learned = true}
      _o8799()
      _o8807("Track", string.format("Added %s [%s] to the Parry Editor (no timing yet)", ParryInstructions:GetEntryName(_o8809.Id, _o8809.Info), _o8809.Id), nil, _o8809.Id)
      _o8810:ReplaceOptions(ParryInstructions:GetEditorOptions(_o8772, _o8773))
      if type(_o8811) == "string" and _o8811 ~= "" then
        _o8810:UpdateSelection(_o8811)
      end
    end, function(_o8812, _o8813, _o8814)
          if _o8814 then
            (_o8814.Entry or _o8814.Projectile or {}).SkipReason = _o8813
          end
          if NonomyLibrary:ReturnFeatures()["Log_Skipped_Attacks"].State then
            _o8807("Skip", _o8812 .. ": " .. _o8813, nil, _o8808(_o8814))
          end
          return false
        end, function()
            local _o8815, _o8816 = NonomyLibrary:ReturnFeatures(), os.clock()
            _o8797, _o8796 = ParryInstructions:SmoothPing(_o8797, Utility:GetPing(), _o8816 - _o8796), _o8816
            return ParryInstructions:GetLead(_o8797, _o8815["Ping_Compensation"]:GetValue(), _o8815["Timing_Offset"]:GetValue())
          end, function(_o8817, _o8818)
              local _o8819 = NonomyLibrary:ReturnFeatures()
              return ParryInstructions:GetRange(_o8817, _o8818, _o8819["Range_Buffer"]:GetValue(), _o8819["Fallback_Range"]:GetValue(), _o8819["Use_Weapon_Range"].State)
            end, function(_o8820)
                local _o8821 = _o8772[_o8820.Id]
                return _o8821 and _o8821.Name or ParryInstructions:GetEntryName(_o8820.Id, _o8820.Info)
              end, function()
                  if DeepwokenLibrary:HasAnyEffect(ParryInstructions.DisabledEffects) then
                    return "Disabled"
                  elseif DeepwokenLibrary:HasAnyEffect(ParryInstructions.DodgeEffects) then
                    return "Dodging"
                  elseif DeepwokenLibrary:HasAnyEffect(ParryInstructions.AttackEffects) or Services.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                    return "Attacking"
                  end
                  return "Idle"
                end, function(_o8822, _o8823, _o8824, _o8825, _o8826, _o8827)
                    local _o8828, _o8829 = NonomyLibrary:ReturnFeatures(), _o8772[_o8822.Id]
                    if _o8829 and _o8829.Ignored then
                      return "ignored"
                    elseif not ParryInstructions:IsAllowedAttacker(_o8822.Model, _o8828["Parry_Targets"]:GetOptions()) then
                      return "filtered"
                    elseif _o8829 and _o8829.MinSpeed and not _o8822.SpeedArmed then
                      return string.format("animation speed %.2fx is under the %.2fx minimum", _o8822.Speed, _o8829.MinSpeed)
                    elseif _o8823 > _o8824 then
                      return string.format("out of range (%.0f > %.0f studs)", _o8823, _o8824)
                    elseif _o8828["Check_Facing"].State and not ParryInstructions:IsFacing(_o8825, _o8826.Position, -0.10000000000000001) then
                      return "attacker isn't facing you"
                    elseif (_o8779[_o8822.Model] or 0) > _o8827 and not (_o8829 and _o8829.IgnoreTelegraph) then
                      return "a telegraph overrides this move"
                    end
                    return nil
                  end
    local _o8852, _o8853, _o8854, _o8855 = function(_o8837)
      for _o8838, _o8839 in pairs(_o8776) do
        local _o8840 = _o8772[_o8839.Id]
        if _o8839.Model == _o8837 and _o8839.Track.IsPlaying and _o8840 and (_o8840.IgnoreTelegraph or _o8840.Ignored) then
          return _o8834(_o8839), _o8840.Ignored
        end
      end
      return nil
    end, function(_o8841, _o8842, _o8843)
        if _o8841 ~= "Dodge" then
          return _o8841
        end
        local _o8844 = NonomyLibrary:ReturnFeatures()["Unparryable_Attacks"]:GetSelected()
        if _o8844 == "Ignore" then
          _o8831(_o8842, "unparryable move (Unparryable Attacks = Ignore)", _o8843)
          return nil
        end
        return _o8844
      end, function()
          if os.clock() >= _o8790 then
            return false
          elseif _o8791 and os.clock() >= _o8791 then
            _o8791 = nil
            return "Repress"
          end
          return true
        end, function(_o8845, _o8846, _o8847, _o8848, _o8849)
            local _o8850 = _o8845 and _o8845.Entry
            local _o8851 = {At = os.clock(), Action = _o8846, Label = _o8847, Lead = _o8848, Manual = _o8849, Entry = _o8850, Index = _o8845 and _o8845.Index, Projectile = _o8845 and _o8845.Projectile, Distance = _o8845 and _o8845.Distance, Speed = _o8845 and _o8845.Speed, TrackSpeed = _o8850 and _o8850.Speed or 1, Ping = Utility:GetPing() / 1000}
            table.insert(_o8781, _o8851)
            return _o8851
          end
    local _o8895, _o8896, _o8897 = function(_o8856, _o8857, _o8858, _o8859, _o8860)
      local _o8861, _o8862, _o8863, _o8864, _o8865 = NonomyLibrary:ReturnFeatures(), os.clock(), _o8832(), _o8835(), false
      if _o8861["Learning_Mode"]:GetSelected() == "Unassisted" then
        return false
      elseif _o8864 == "Disabled" then
        return _o8831(_o8859, "you are knocked or ragdolled", _o8860)
      elseif _o8864 == "Dodging" then
        return _o8831(_o8859, "you are mid-dodge", _o8860)
      elseif _o8864 == "Attacking" then
        local _o8866 = _o8861["While_Attacking"]:GetSelected()
        if _o8866 == "Do Nothing" then
          return _o8831(_o8859, "you are attacking (While Attacking = Do Nothing)", _o8860)
        end
        _o8857 = _o8866 == "Dodge" and _o8857 ~= "Jump" and "Dodge" or _o8857
        _o8865 = _o8866 == "Feint And Parry" and _o8857 ~= "Dodge"
      end
      if (_o8857 == "Parry" or _o8857 == "Block") and _o8862 - _o8788 < ParryInstructions.AutoParryWindow - _o8863 then
        _o8807("Action", "Covered by auto-parry frames: " .. _o8859, nil, _o8808(_o8860))
        return true
      end
      if _o8857 == "Parry" and not _o8789 and DeepwokenLibrary:HasEffect("ParryCool") then
        local _o8867 = _o8861["On_Cooldown"]:GetSelected()
        if _o8867 == "Do Nothing" then
          return _o8831(_o8859, "parry is on cooldown (On Cooldown = Do Nothing)", _o8860)
        end
        _o8807("Info", "Parry is on cooldown, using " .. _o8867 .. " for " .. _o8859, nil, _o8808(_o8860))
        _o8857 = _o8867
      end
      local _o8868 = _o8857 == "Dodge" or _o8857 == "Jump"
      if _o8868 and _o8862 - (_o8778[_o8856] or 0) < 0.14999999999999999 then
        return _o8831(_o8859, "already dodged or jumped for this attacker under 0.15s ago", _o8860)
      elseif math.random(1, 100) > _o8861["Parry_Chance"]:GetValue() then
        return _o8831(_o8859, "Parry Chance roll failed", _o8860)
      end
      _o8778[_o8856] = _o8868 and _o8862 or _o8778[_o8856]
      _o8858 = _o8857 == "Block" and math.max(_o8858, 0.5) or _o8858
      if _o8789 and _o8868 then
        _o8855(_o8860, _o8857, _o8859, _o8863, false)
        _o8807("Action", string.format("%s %s (lead %.0fms, during a parry hold)", _o8857:upper(), _o8859, _o8863 * 1000), nil, _o8808(_o8860))
        task.spawn(function()
          if _o8857 == "Dodge" then
            DeepwokenLibrary:Dodge()
          else
            DeepwokenLibrary:Jump()
          end
        end)
        return true
      elseif _o8789 then
        _o8790 = math.max(_o8790, _o8862 + _o8863 + _o8858)
        _o8791 = _o8857 == "Parry" and _o8862 or _o8791
        _o8855(_o8860, _o8857, _o8859, _o8863, false)
        _o8807("Action", string.format("RE-%s %s (lead %.0fms, holding %.2fs more)", _o8857:upper(), _o8859, _o8863 * 1000, _o8790 - _o8862), nil, _o8808(_o8860))
        return true
      end
      local _o8869 = _o8855(_o8860, _o8857, _o8859, _o8863, false)
      _o8789, _o8791, _o8790 = true, nil, _o8862 + _o8858
      _o8807("Action", string.format("%s %s (lead %.0fms%s%s)", _o8857:upper(), _o8859, _o8863 * 1000, (_o8857 == "Parry" or _o8857 == "Block") and string.format(", hold %.2fs", _o8858) or "", _o8865 and ", feinting first" or ""), nil, _o8808(_o8860))
      task.spawn(function()
        if _o8865 and DeepwokenLibrary:HasAnyEffect(ParryInstructions.AttackEffects) then
          DeepwokenLibrary:Feint()
          task.wait()
          _o8869.At = os.clock()
        end
        if _o8857 == "Dodge" then
          DeepwokenLibrary:Dodge()
        elseif _o8857 == "Jump" then
          DeepwokenLibrary:Jump()
        else
          DeepwokenLibrary:Parry(_o8858, _o8854)
        end
        _o8789 = false
      end)
      return true
    end, function(_o8870, _o8871, _o8872, _o8873, _o8874)
        local _o8875, _o8876, _o8877, _o8878 = _o8772[_o8870.Id], _o8834(_o8870), _o8870.Track.IsPlaying or _o8870.Ended ~= nil and os.clock() - _o8870.Ended < 0.29999999999999999, ParryInstructions:GetLoopLength(_o8870.Track)
        _o8871 = _o8878 and _o8871 % _o8878 or _o8871
        local _o8879, _o8880, _o8881 = ParryInstructions:RecordTiming(_o8875, _o8871, _o8872, _o8877, _o8876)
        local _o8882, _o8883 = ParryInstructions:GrowRange(_o8879, _o8874, NonomyLibrary:ReturnFeatures()["Fallback_Range"]:GetValue())
        if not _o8881 and not _o8883 then
          _o8807("Info", string.format("%s: sample %.2fs not used (no hit time within %.1fs and the animation already ended)", _o8876, _o8871, ParryInstructions.MatchWindow), nil, _o8870.Id)
          return
        end
        local _o8884 = {}
        if _o8880 then
          table.insert(_o8884, string.format("hit %.3f -> %.3f", _o8880, _o8881))
        elseif _o8881 then
          table.insert(_o8884, string.format("new hit at %.3f", _o8881))
        end
        if _o8883 then
          table.insert(_o8884, string.format("range %s -> %d", _o8879.Range and tostring(_o8879.Range) or "fallback", _o8882.Range))
        end
        _o8772[_o8870.Id], _o8774.Removed[_o8870.Id], _o8784 = _o8882, nil, true
        _o8807("Data", string.format("%s [%s] %s (%s), times now %s", _o8876, _o8870.Id, table.concat(_o8884, ", "), _o8873, ParryInstructions:FormatTimes(_o8882.Times)), nil, _o8870.Id)
      end, function(_o8885, _o8886)
          local _o8887 = _o8885.Projectile.Name
          local _o8888 = _o8773[_o8887]
          if not _o8888 or not _o8885.Distance then
            return
          end
          local _o8889 = NonomyLibrary:ReturnFeatures()
          local _o8890, _o8891, _o8892, _o8893 = _o8889["Projectile_Distance"]:GetValue(), nil, nil, nil
          if _o8886 == "Parried" then
            local _o8894 = _o8885.Distance - ParryInstructions.ProjectileHitRadius - (_o8889["Speed_Scaling"].State and (_o8885.Speed or 0) * _o8885.Lead or 0)
            _o8891, _o8892 = ParryInstructions:RecordProjectileDistance(_o8888, _o8894, _o8885.Manual and ParryInstructions.ManualWeight or 1, _o8890)
            _o8893 = _o8885.Manual and "your parry" or "hub parry"
          elseif _o8885.Gap < _o8885.Ping then
            _o8891, _o8892 = ParryInstructions:ShiftProjectileDistance(_o8888, ParryInstructions.ProjectileLateStep, _o8890)
            _o8893 = "pressed too late"
          elseif _o8885.Gap > _o8885.Ping + 0.12 then
            _o8891, _o8892 = ParryInstructions:ShiftProjectileDistance(_o8888, -ParryInstructions.ProjectileEarlyStep, _o8890)
            _o8893 = "pressed too early"
          else
            return
          end
          _o8773[_o8887], _o8774.Removed[_o8887], _o8784 = _o8891, nil, true
          _o8807("Data", string.format("Projectile %s trigger distance %.1f -> %.1f (%s)", _o8887, _o8892, _o8891.Distance, _o8893), nil, "Projectile: " .. _o8887)
        end
    local _o8927, _o8928, _o8929, _o8930 = function(_o8898, _o8899, _o8900)
      local _o8901 = NonomyLibrary:ReturnFeatures()
      local _o8902, _o8903, _o8904, _o8905 = _o8901["Learning_Mode"]:GetSelected(), _o8898.Projectile and "projectile " .. _o8898.Projectile.Name or _o8898.Entry and _o8834(_o8898.Entry) or _o8898.Label, _o8899 == "No Hit" and (_o8898.Action == "Dodge" and "Dodged" or _o8898.Action == "Jump" and "Jumped") or _o8899, nil
      _o8898.Resolved, _o8898.Gap = true, _o8900
      if _o8899 == "Parried" then
        _o8905 = string.format("confirmed %.0fms after the press", _o8900 * 1000)
      elseif _o8899 == "Hit" or _o8899 == "Blocked" then
        _o8905 = string.format("%s %.0fms after the %s, %s (ping %.0fms)", _o8899 == "Hit" and "took the hit" or "hit landed on your block", _o8900 * 1000, _o8898.Action:lower(), ParryInstructions:GetPressVerdict(_o8900, _o8898.Ping), _o8898.Ping * 1000)
      elseif _o8904 == "Dodged" or _o8904 == "Jumped" then
        _o8905 = "no hit arrived after the " .. _o8898.Action:lower()
      else
        _o8905 = "no hit arrived (feint, whiff or out of reach)"
      end
      _o8905 = _o8898.Entry and string.format("%s, animation at %.2fx (%.2fx when pressed)", _o8905, _o8898.Entry.Speed, _o8898.TrackSpeed) or _o8905
      if _o8898.Entry and _o8899 ~= "No Hit" then
        ParryDebugger:AddHitMark(_o8898.Entry.Id, ParryInstructions:GetLoopTime(_o8898.Entry.Track, _o8898.Entry.Elapsed), _o8899, _o8898.Entry.Speed)
      end
      _o8807("Result", string.format("%s %s%s: %s", _o8904:upper(), _o8898.Manual and "(manual) " or "", _o8903, _o8905), ParryInstructions.ResultColors[_o8899] or ParryInstructions.ResultColors.Parried, _o8808(_o8898))
      if _o8898.Entry and _o8772[_o8898.Entry.Id] and _o8899 ~= "No Hit" then
        _o8772[_o8898.Entry.Id], _o8784 = ParryInstructions:CountResult(_o8772[_o8898.Entry.Id], _o8899), true
      end
      if _o8902 == "Off" or _o8898.Action == "Dodge" or _o8898.Action == "Jump" or _o8899 == "No Hit" then
        return
      elseif not _o8898.Manual and (_o8902 == "Manual" or _o8902 == "Unassisted") or not _o8898.Manual and _o8902 == "Assisted" and _o8899 ~= "Parried" then
        return
      end
      if _o8898.Projectile then
        if _o8899 == "Parried" or _o8902 == "Automatic" then
          _o8897(_o8898, _o8899)
        end
      elseif _o8898.Entry and not (_o8772[_o8898.Entry.Id] and _o8772[_o8898.Entry.Id].Repeat) then
        if _o8899 == "Parried" and _o8898.Action == "Parry" then
          _o8896(_o8898.Entry, _o8898.Entry.Elapsed, _o8898.Manual and ParryInstructions.ManualWeight or 1, _o8898.Manual and "your parry" or "hub parry", _o8898.Distance)
        elseif _o8902 == "Automatic" and _o8899 ~= "Parried" then
          _o8896(_o8898.Entry, _o8898.Entry.Elapsed, 1, "hit landed at this time", _o8898.Distance)
        end
      end
    end, function(_o8906, _o8907)
            for _o8908, _o8909 in ipairs(_o8781) do
              if not _o8909.Resolved and _o8906 - _o8909.At <= ParryInstructions.ResultWindow + _o8909.Ping and (not _o8907 or _o8909.Action == "Parry" or _o8909.Action == "Block") then
                return _o8909
              end
            end
            return nil
          end, function()
              local _o8910, _o8911 = ParryInstructions.ImpactDistance
              for _o8912, _o8913 in pairs(_o8777) do
                if _o8913.Approaching and _o8913.Distance and _o8913.Distance <= _o8910 then
                  _o8911, _o8910 = _o8913, _o8913.Distance
                end
              end
              for _o8914, _o8915 in ipairs(_o8911 and {} or _o8782) do
                if os.clock() - _o8915.RemovedAt <= ParryInstructions.ImpactMemory then
                  _o8911 = _o8915
                end
              end
              return _o8911
            end, function(_o8916)
                local _o8917, _o8918, _o8919, _o8920 = Utility:GetCharacter(), -math.huge
                for _o8921, _o8922 in pairs(_o8776) do
                  local _o8923 = _o8922.Model ~= _o8917 and _o8922.Model:FindFirstChild("HumanoidRootPart")
                  local _o8924, _o8925 = _o8923 and (_o8923.Position - _o8916).Magnitude, _o8922.Track.IsPlaying or _o8922.Ended ~= nil and os.clock() - _o8922.Ended < 0.29999999999999999
                  if _o8924 and _o8925 and not (_o8772[_o8922.Id] and _o8772[_o8922.Id].Ignored) and _o8924 <= ParryInstructions.CreditRange and _o8922.Elapsed > 0.050000000000000003 and ParryInstructions:IsFacing(_o8923, _o8916, -0.29999999999999999) then
                    local _o8926 = (ParryInstructions:HasTimes(_o8772[_o8922.Id]) and 200 or ParryInstructions:IsAttackAnimation(_o8922.Info) and 100 or 0) + (_o8922.Track.IsPlaying and 50 or 0) - _o8924
                    if _o8926 > _o8918 then
                      _o8919, _o8920, _o8918 = _o8922, _o8924, _o8926
                    end
                  end
                end
                return _o8919, _o8920
              end
    local _o8942, _o8943 = function()
      local _o8931 = os.clock()
      local _o8932 = _o8928(_o8931, true)
      _o8788 = _o8931
      if _o8932 then
        _o8927(_o8932, "Parried", _o8931 - _o8932.At)
      else
        _o8807("Result", "PARRIED a hit with no tracked press (auto-parry frames or an untracked press)", ParryInstructions.ResultColors.Parried)
      end
    end, function(_o8933, _o8934, _o8935)
          local _o8936 = os.clock()
          if _o8936 - _o8787 < 0.14999999999999999 or not _o8934 then
            return
          end
          _o8787 = _o8936
          local _o8937 = _o8928(_o8936, false)
          if _o8937 then
            _o8927(_o8937, _o8933, _o8936 - _o8937.At)
            return
          end
          local _o8938 = _o8929()
          if _o8938 then
            _o8807("Result", string.format("%s by projectile %s with no press (%s)", _o8933:upper(), _o8938.Name, _o8938.SkipReason or "it never reached its trigger distance"), ParryInstructions.ResultColors[_o8933], "Projectile: " .. _o8938.Name)
            return
          end
          local _o8939, _o8940 = _o8930(_o8934)
          if not _o8939 then
            _o8807("Result", _o8933:upper() .. " with no attacker found (environment, status effect or an untracked attack)", ParryInstructions.ResultColors[_o8933])
            return
          end
          local _o8941 = _o8772[_o8939.Id]
          ParryDebugger:AddHitMark(_o8939.Id, ParryInstructions:GetLoopTime(_o8939.Track, _o8939.Elapsed), _o8933, _o8939.Speed)
          _o8807("Result", string.format("%s by %s at %.2fs, %.2fx speed (%.0f studs) with no press: %s", _o8933:upper(), _o8834(_o8939), ParryInstructions:GetLoopTime(_o8939.Track, _o8939.Elapsed), _o8939.Speed, _o8940, _o8939.SkipReason or (ParryInstructions:HasTimes(_o8941) and "no hit time near this moment" or "no timing for this move yet")), ParryInstructions.ResultColors[_o8933], _o8939.Id)
          if _o8935 and NonomyLibrary:ReturnFeatures()["Learning_Mode"]:GetSelected() == "Automatic" and ParryInstructions:CountNearby(_o8934, Utility:GetCharacter(), ParryInstructions.TrainRadius) <= 1 then
            _o8896(_o8939, _o8939.Elapsed, 1, "observed hit", _o8940)
          end
        end
    local _o8990, _o8991 = function(_o8944, _o8945)
      if type(_o8945) ~= "table" then
        return
      end
      local _o8946 = Utility:GetCharacter()
      if _o8944 == "Parry" and _o8945.echar ~= nil and _o8945.echar == _o8946 then
        _o8942()
      elseif ParryInstructions.HitEffects[_o8944] and _o8946 and _o8945.char == _o8946 then
        local _o8947 = _o8946:FindFirstChild("HumanoidRootPart")
        _o8943(DeepwokenLibrary:HasEffect("Blocking") and "Blocked" or "Hit", typeof(_o8945.pos) == "Vector3" and _o8945.pos or _o8947 and _o8947.Position, true)
      elseif _o8944 == "GenericTelegraph" and typeof(_o8945.char) == "Instance" and _o8945.char ~= _o8946 and NonomyLibrary:ReturnFeatures()["Follow_Telegraphs"].State then
        local _o8948, _o8949, _o8950, _o8951 = Utility:GetHumanoidRootPart(), _o8945.char:FindFirstChild("HumanoidRootPart"), _o8946 and _o8946:FindFirstChild("BreakMeter"), type(_o8945.responses) == "table" and _o8945.responses or {}
        local _o8952, _o8953, _o8954 = ParryInstructions:GetTelegraphResponse(_o8951, type(_o8945.info) == "table" and _o8945.info or nil, _o8950 and _o8950.MaxValue or math.huge), tonumber(_o8945.dur) or 0.5, {}
        if not _o8948 or not _o8949 or (_o8949.Position - _o8948.Position).Magnitude > ParryInstructions.ScanRange then
          return
        end
        for _o8955, _o8956 in pairs(_o8951) do
          if _o8956 then
            table.insert(_o8954, tostring(_o8955))
          end
        end
        table.insert(_o8780, {At = os.clock() + _o8953, Model = _o8945.char, Response = _o8952})
        _o8779[_o8945.char] = os.clock() + _o8953 + 0.29999999999999999
        _o8807("Telegraph", string.format("%s telegraphed: %s in %.2fs (allows %s)", _o8945.char.Name, _o8952 or "nothing usable", _o8953, #_o8954 > 0 and table.concat(_o8954, ", ") or "nothing"))
      end
    end, function(_o8957, _o8958)
          local _o8959 = NonomyLibrary:ReturnFeatures()
          _o8783 = ParryDebugger.Active
          if not _o8783 or not _o8958 or _o8957 - _o8786 < 0.10000000000000001 then
            return
          end
          _o8786 = _o8957
          local _o8960, _o8961, _o8962, _o8963, _o8964, _o8965, _o8966, _o8967, _o8968 = ParryInstructions.ResultColors.Parried, ParryInstructions.ResultColors.Hit, ParryInstructions.PanelColors.Skip, ParryInstructions.ResultColors.Blocked, _o8832(), _o8835(), 0, 0, 0
          for _o8969, _o8970 in ipairs(_o8781) do
            _o8966 = _o8966 + (_o8970.Resolved and 0 or 1)
          end
          for _o8971 in pairs(_o8776) do
            _o8967 = _o8967 + 1
          end
          for _o8972 in pairs(_o8777) do
            _o8968 = _o8968 + 1
          end
          _o8783:SetStatus(table.concat({string.format("Learning %s | Ping %.0fms | Lead %.0fms | Parry %s | You %s", ParryInstructions:Escape(_o8959["Learning_Mode"]:GetSelected()), _o8797 or Utility:GetPing(), _o8964 * 1000, DeepwokenLibrary:HasEffect("ParryCool") and ParryInstructions:Colorize("COOLDOWN", _o8961) or ParryInstructions:Colorize("ready", _o8960), _o8965 == "Idle" and ParryInstructions:Colorize("idle", _o8960) or ParryInstructions:Colorize(_o8965:lower(), _o8963)), string.format("Holding %s | Auto-parry frames %s | Waiting on %d results | Tracking %d anims, %d projectiles | %s", _o8789 and string.format("%.2fs", math.max(_o8790 - _o8957, 0)) or "no", _o8957 - _o8788 < ParryInstructions.AutoParryWindow and ParryInstructions:Colorize(string.format("%.2fs", ParryInstructions.AutoParryWindow - (_o8957 - _o8788)), _o8960) or "no", _o8966, _o8967, _o8968, _o8784 and ParryInstructions:Colorize("unsaved changes", _o8963) or "saved")}, "\n"))
          local _o8973, _o8974 = {}, {}
          for _o8975, _o8976 in pairs(_o8776) do
            local _o8977, _o8978 = _o8976.Model:FindFirstChild("HumanoidRootPart"), _o8772[_o8976.Id]
            if _o8977 and _o8976.Track.IsPlaying and (_o8978 or ParryInstructions:IsAttackAnimation(_o8976.Info)) then
              local _o8979, _o8980 = (_o8977.Position - _o8958.Position).Magnitude, _o8833(_o8978, _o8976.Model)
              if _o8979 <= _o8980 * 2 then
                table.insert(_o8973, {Entry = _o8976, Timing = _o8978, Root = _o8977, Distance = _o8979, Range = _o8980})
              end
            end
          end
          table.sort(_o8973, function(_o8981, _o8982)
            return _o8981.Distance < _o8982.Distance
          end)
          for _o8983 = 1, math.min(#_o8973, ParryInstructions.TrackingLines) do
            local _o8984 = _o8973[_o8983]
            local _o8985, _o8986 = _o8984.Timing and _o8984.Timing.Times and _o8984.Timing.Times[_o8984.Entry.Next], _o8836(_o8984.Entry, _o8984.Distance, _o8984.Range, _o8984.Root, _o8958, _o8957)
            local _o8987 = _o8985 and string.format("press in %.2fs", math.max(((_o8984.Entry.Base or 0) + _o8985 - _o8984.Entry.Elapsed) / _o8984.Entry.Speed - _o8964, 0)) or ParryInstructions:HasTimes(_o8984.Timing) and (_o8984.Timing.Repeat and "repeating" or "no hits left") or "unknown timing"
            table.insert(_o8974, string.format("%s %s t=%.2f %s %.0f/%.0f studs %s", ParryInstructions:Escape(_o8984.Entry.Model.Name:sub(1, 16)), ParryInstructions:Escape(_o8834(_o8984.Entry)), _o8984.Entry.Elapsed, _o8987, _o8984.Distance, _o8984.Range, _o8986 and ParryInstructions:Colorize(_o8986, _o8962) or _o8959["Learning_Mode"]:GetSelected() == "Unassisted" and ParryInstructions:Colorize("watching", _o8963) or ParryInstructions:Colorize("armed", _o8960)))
          end
          for _o8988, _o8989 in pairs(_o8777) do
            if _o8989.Approaching and _o8989.Distance and #_o8974 < ParryInstructions.TrackingLines + 2 then
              table.insert(_o8974, ParryInstructions:Colorize(string.format("projectile %s %.1f studs %.0f st/s impact %.2fs%s", _o8989.Name, _o8989.Distance, _o8989.Speed or 0, _o8989.Impact or 0, _o8989.Done and " (handled)" or ""), ParryInstructions.PanelColors.Projectile))
            end
          end
          _o8783:SetTracking(#_o8974 > 0 and table.concat(_o8974, "\n") or ParryInstructions:Colorize("No attacks near you.", _o8962))
        end
    Maid.AutoParryEffects = _o8771.ClientEffect.OnClientEvent:Connect(_o8990)
    Maid.AutoParryLargeEffects = _o8771.ClientEffectLarge.OnClientEvent:Connect(_o8990)
    Maid.AutoParryBatchEffects = _o8771.ClientEffectBatch.OnClientEvent:Connect(function(_o8992)
      for _o8993, _o8994 in ipairs(type(_o8992) == "table" and _o8992 or {}) do
        _o8990(_o8994.effect, _o8994.data)
      end
    end)
    if Services.Workspace:FindFirstChild("Thrown") then
      Maid.AutoParryProjectiles = Services.Workspace.Thrown.ChildAdded:Connect(function(_o8995)
        local _o8996 = NonomyLibrary:ReturnFeatures()
        if _o8996["Parry_Projectiles"].State and (_o8773[_o8995.Name] or _o8996["Unknown_Projectiles"].State and ParryInstructions:IsProjectileCandidate(_o8995)) then
          _o8777[_o8995] = {Name = _o8995.Name, Born = os.clock(), Next = 1}
        end
      end)
    end
    local _o8997, _o8998 = pcall(require, Services.ReplicatedStorage:FindFirstChild("KeyBinds"))
    if _o8997 and type(_o8998) == "table" and _o8998.InputBeganSignal then
      Maid.AutoParryManual = _o8998.InputBeganSignal("Block"):Connect(function()
        local _o8999 = Utility:GetHumanoidRootPart()
        if not _o8999 then
          return
        end
        local _o9000, _o9001, _o9002, _o9003, _o9004 = _o8832(), ParryInstructions.ManualWindow
        local _o9005
        for _o9006, _o9007 in pairs(_o8776) do
          local _o9008, _o9009 = _o8772[_o9007.Id], _o9007.Model:FindFirstChild("HumanoidRootPart")
          local _o9010 = _o9009 and (_o9009.Position - _o8999.Position).Magnitude
          if _o9010 and _o9007.Track.IsPlaying and (_o9008 or ParryInstructions:IsAttackAnimation(_o9007.Info)) and not (_o9008 and _o9008.Ignored) and _o9010 <= (ParryInstructions:HasTimes(_o9008) and _o8833(_o9008, _o9007.Model) or ParryInstructions.CreditRange) and ParryInstructions:IsFacing(_o9009, _o8999.Position, -0.20000000000000001) then
            local _o9011, _o9012 = ParryInstructions:GetUpcomingHit(_o9008, ParryInstructions:GetLoopTime(_o9007.Track, _o9007.Elapsed), _o9007.Speed)
            _o9012 = _o9012 or ParryInstructions.ManualWindow - 0.01
            if _o9012 < _o9001 then
              _o9002, _o9003, _o9001, _o9004 = _o9007, _o9011, _o9012, _o9010
            end
          end
        end
        for _o9013, _o9014 in pairs(_o8777) do
          if _o9014.Approaching and _o9014.Impact and _o9014.Impact < _o9001 then
            _o9005, _o9001 = _o9014, _o9014.Impact
          end
        end
        if _o9005 then
          _o8855({Projectile = _o9005, Distance = _o9005.Distance, Speed = _o9005.Speed}, "Parry", "manual press", _o9000, true)
          _o8807("Action", string.format("MANUAL press on projectile %s at %.1f studs, closing %.0f st/s, impact in %.2fs", _o9005.Name, _o9005.Distance, _o9005.Speed or 0, _o9001), nil, "Projectile: " .. _o9005.Name)
        elseif _o9002 then
          _o8855({Entry = _o9002, Index = _o9003, Distance = _o9004}, "Parry", "manual press", _o9000, true)
          _o8807("Action", string.format("MANUAL press on %s at t=%.2f (%.0f studs), %s", _o8834(_o9002), _o9002.Elapsed, _o9004, _o9003 and string.format("expected hit #%d in %.2fs", _o9003, _o9001) or "no timing yet, it will be learned if this parries"), nil, _o9002.Id)
        else
          _o8807("Action", "MANUAL press with no attack or projectile in range")
        end
      end)
    end
    local _o9015, _o9016 = 0, 0
    for _o9017 in pairs(_o8772) do
      _o9015 = _o9015 + 1
    end
    for _o9018 in pairs(_o8773) do
      _o9016 = _o9016 + 1
    end
    if _o8774.Imported then
      _o8807("Data", string.format("Imported %d trained timings from the old ParryData cache", _o8774.Imported))
      _o8799()
    end
    _o8807("Info", string.format("Auto Parry on: %d animation timings and %d projectiles loaded, learning mode %s", _o9015, _o9016, NonomyLibrary:ReturnFeatures()["Learning_Mode"]:GetSelected()))
    Maid.AutoParry = Services.RunService.Heartbeat:Connect(function(_o9019)
      local _o9020, _o9021 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
      local _o9022, _o9023, _o9024, _o9025 = _o9021 and _o9021:FindFirstChild("HumanoidRootPart"), _o9021 and _o9021:FindFirstChildOfClass("Humanoid"), _o9021 and _o9021:FindFirstChild("BreakMeter"), os.clock()
      _o8991(_o9025, _o9022)
      if _o8784 and _o9025 - _o8785 >= ParryInstructions.SaveInterval then
        _o8799()
      end
      if not _o9022 or not _o9023 then
        return
      end
      local _o9026, _o9027, _o9028 = _o8832(), _o9020["Parry_Hold_Time"]:GetValue(), _o9024 and _o9024.Value or 0
      if _o8792 and _o9025 - _o8792 >= 0.10000000000000001 then
        if _o8788 < _o8792 then
          _o8943("Blocked", _o9022.Position, true)
        end
        _o8792 = nil
      end
      if _o8795 == _o9021 then
        if _o9028 > _o8793 + 0.5 then
          _o8792 = _o8792 or _o9025
        elseif _o9023.Health < _o8794 - 1 then
          _o8943(DeepwokenLibrary:HasEffect("Blocking") and "Blocked" or "Hit", _o9022.Position, false)
        end
      end
      _o8795, _o8793, _o8794 = _o9021, _o9028, _o9023.Health
      for _o9029 = #_o8781, 1, -1 do
        local _o9030 = _o8781[_o9029]
        if not _o9030.Resolved and _o9025 - _o9030.At > ParryInstructions.ResultWindow + _o9030.Ping then
          _o8927(_o9030, "No Hit", _o9025 - _o9030.At)
        end
        if _o9030.Resolved then
          table.remove(_o8781, _o9029)
        end
      end
      for _o9031, _o9032 in ipairs(Services.Workspace.Live:GetChildren()) do
        local _o9033 = _o9032 ~= _o9021 and _o9032:FindFirstChild("HumanoidRootPart")
        local _o9034 = _o9033 and (_o9033.Position - _o9022.Position).Magnitude <= ParryInstructions.ScanRange and _o9032:FindFirstChildOfClass("Humanoid")
        local _o9035 = _o9034 and _o9034:FindFirstChildOfClass("Animator")
        for _o9036, _o9037 in ipairs(_o9035 and _o9035:GetPlayingAnimationTracks() or {}) do
          local _o9038 = _o8776[_o9037]
          if _o9038 and not _o9037.Looped and _o9037.TimePosition + 0.050000000000000003 < _o9038.Position then
            _o9038 = nil
          end
          if not _o9038 then
            local _o9039 = ParryInstructions:GetAnimationId(_o9037)
            local _o9040, _o9041 = _o9039 and _o8775[_o9039], _o9039 and _o8772[_o9039]
            if _o9039 and _o9037.IsPlaying and ParryInstructions:IsTrackable(_o9040, _o9037.Looped, _o9041) then
              _o9038 = {Track = _o9037, Model = _o9032, Id = _o9039, Info = _o9040, Elapsed = _o9037.TimePosition, Position = _o9037.TimePosition, Speed = _o9037.Speed > 0 and _o9037.Speed or 1}
              _o9038.Next = ParryInstructions:GetUpcomingIndex(_o9041, _o9038.Elapsed, _o9026, _o9038.Speed)
              _o8776[_o9037] = _o9038
              if (_o9041 or ParryInstructions:IsAttackAnimation(_o9040)) and ParryInstructions:IsAllowedAttacker(_o9032, _o9020["Parry_Targets"]:GetOptions()) then
                local _o9042, _o9043 = _o8833(_o9041, _o9032)
                local _o9044 = (_o9033.Position - _o9022.Position).Magnitude
                if _o9044 <= _o9042 * 2 then
                  _o8807("Track", string.format("%s started %s [%s]: %s, range %.0f (%s), %.0f studs away%s%s", _o9032.Name, _o8834(_o9038), _o9039, _o9041 and _o9041.Times and #_o9041.Times > 0 and "hits at " .. ParryInstructions:FormatTimes(_o9041.Times) or _o9041 and _o9041.Repeat and "repeating hits" or "no timing yet", _o9042, _o9043, _o9044, _o9038.Speed ~= 1 and string.format(", speed %.2fx", _o9038.Speed) or "", _o9041 and _o9041.Ignored and " (ignored)" or ""), nil, _o9039)
                end
              end
            end
          end
        end
      end
      for _o9045, _o9046 in pairs(_o8776) do
        local _o9047 = false
        repeat
          local _o9048, _o9049, _o9050 = _o9045.IsPlaying, _o9046.Model.Parent and _o9046.Model:FindFirstChild("HumanoidRootPart"), _o8772[_o9046.Id]
          _o9046.Speed = _o9048 and _o9045.Speed > 0 and _o9045.Speed or _o9046.Speed
          if _o9050 and _o9050.MinSpeed then
            local _o9051 = _o9050.SpeedGrace or ParryInstructions.SpeedGrace
            if _o9046.Speed >= _o9050.MinSpeed then
              _o9046.SpeedArmed, _o9046.SlowSince = true, nil
            elseif _o9046.SpeedArmed then
              if not _o9046.SlowSince then
                _o9046.SlowSince = _o9025
                _o8807("Track", string.format("%s dipped to %.2fx (under %.2fx), still armed for %.2fs", _o8834(_o9046), _o9046.Speed, _o9050.MinSpeed, _o9051), nil, _o9046.Id)
              elseif _o9025 - _o9046.SlowSince > _o9051 then
                _o9046.SpeedArmed, _o9046.SlowSince = false, nil
                _o8807("Track", string.format("%s stayed under %.2fx for over %.2fs, disarmed", _o8834(_o9046), _o9050.MinSpeed, _o9051), nil, _o9046.Id)
              end
            end
          end
          _o9046.Elapsed = _o9048 and math.max(_o9045.TimePosition, _o9046.Elapsed + _o9019 * _o9045.Speed) or _o9046.Elapsed + _o9019 * _o9046.Speed
          _o9046.Position = _o9048 and _o9045.TimePosition or _o9046.Position
          _o9046.Ended = not _o9048 and (_o9046.Ended or _o9025) or nil
          if not _o9049 or _o9046.Ended and (_o9025 - _o9046.Ended > 1 or _o9046.Position < _o9045.Length - 0.10000000000000001) then
            if _o9049 and _o9046.Ended and _o9025 - _o9046.Ended <= 1 and _o9050 and not _o9050.Ignored and _o9050.Times and _o9050.Times[_o9046.Next] and (_o9049.Position - _o9022.Position).Magnitude <= _o8833(_o9050, _o9046.Model) then
              _o8807("Track", string.format("%s cancelled %s at %.2fs before hit #%d (feint or stun)", _o9046.Model.Name, _o8834(_o9046), _o9046.Position, _o9046.Next), nil, _o9046.Id)
            end
            _o8776[_o9045] = nil
            _o9047 = true
            break
          end
          if not _o9050 and _o9048 and not _o9046.StubChecked and ParryInstructions:IsAttackAnimation(_o9046.Info) and (_o9049.Position - _o9022.Position).Magnitude <= _o8833(nil, _o9046.Model) * 2 and ParryInstructions:IsAllowedAttacker(_o9046.Model, _o9020["Parry_Targets"]:GetOptions()) then
            _o9046.StubChecked = true
            _o8830(_o9046)
            _o9050 = _o8772[_o9046.Id]
          end
          local _o9052, _o9053 = _o9050 and _o9050.Times and _o9050.Times[_o9046.Next], _o9050 and _o9050.Times and #_o9050.Times > 0 and ParryInstructions:GetLoopLength(_o9045)
          if _o9053 and not _o9052 then
            _o9046.Base, _o9046.Next = (_o9046.Base or 0) + _o9053, 1
            _o9052 = _o9050.Times[1]
          end
          if _o9052 and _o9046.Elapsed >= (_o9046.Base or 0) + _o9052 - _o9026 * _o9046.Speed then
            local _o9054, _o9055, _o9056 = _o9046.Next, (_o9049.Position - _o9022.Position).Magnitude, _o8833(_o9050, _o9046.Model)
            local _o9057, _o9058, _o9059 = string.format("%s hit #%d @%.2fs (%.0f/%.0f studs, %.2fx)", _o8834(_o9046), _o9054, _o9052, _o9055, _o9056, _o9046.Speed), {Entry = _o9046, Index = _o9054, Distance = _o9055}, _o8836(_o9046, _o9055, _o9056, _o9049, _o9022, _o9025)
            _o9046.Next = _o9046.Next + 1
            if _o9059 then
              _o9046.SkipReason = _o9059
              if _o9059 ~= "filtered" and _o9059 ~= "ignored" and _o9055 <= _o9056 * 2 then
                _o8831(_o9057, _o9059, _o9058)
              end
            else
              local _o9060 = _o8853(ParryInstructions:GetAction(_o9050, _o9054), _o9057, _o9058)
              if _o9060 then
                local _o9061 = ParryInstructions:GetHold(_o9050, _o9054)
                _o8895(_o9046.Model, _o9060, _o9061 > 0 and _o9061 or _o9027, _o9057, _o9058)
              end
            end
          elseif _o9050 and _o9050.Repeat and _o9048 and _o9046.Elapsed >= (_o9046.NextRepeat or _o9050.Repeat[1]) - _o9026 * _o9046.Speed then
            local _o9062, _o9063, _o9064, _o9065 = ParryInstructions:GetRepeatAction(_o9050), _o9045.Looped and 0.59999999999999998 or math.clamp((_o9045.Length - _o9045.TimePosition) / _o9046.Speed, 0.20000000000000001, 4), (_o9049.Position - _o9022.Position).Magnitude, _o8833(_o9050, _o9046.Model)
            local _o9066, _o9067 = string.format("%s repeat (%.0f/%.0f studs, %.2fx)", _o8834(_o9046), _o9064, _o9065, _o9046.Speed), _o8836(_o9046, _o9064, _o9065, _o9049, _o9022, _o9025)
            _o9046.NextRepeat = _o9062 == "Block" and (_o9045.Looped and _o9046.Elapsed + ParryInstructions.RepeatBlockInterval * _o9046.Speed or math.huge) or _o9046.Elapsed + _o9050.Repeat[2] * _o9046.Speed
            if _o9067 then
              if _o9067 ~= "filtered" and _o9067 ~= "ignored" and _o9064 <= _o9065 * 2 then
                _o8831(_o9066, _o9067, {Entry = _o9046})
              end
            else
              _o8895(_o9046.Model, _o9062, _o9062 == "Block" and _o9063 or _o9027, _o9066, {Entry = _o9046, Distance = _o9064})
            end
          elseif not ParryInstructions:HasTimes(_o9050) and _o9048 and not _o9046.Guarded and _o9046.Elapsed > 0.050000000000000003 and _o9020["Unknown_Attacks"]:GetSelected() == "Block" and ParryInstructions:IsAttackAnimation(_o9046.Info) then
            local _o9068, _o9069 = (_o9049.Position - _o9022.Position).Magnitude, _o8833(_o9050, _o9046.Model)
            if not _o8836(_o9046, _o9068, _o9069, _o9049, _o9022, _o9025) then
              _o9046.Guarded = true
              _o8895(_o9046.Model, "Block", math.clamp((_o9045.Length - _o9045.TimePosition) / _o9046.Speed, 0.20000000000000001, ParryInstructions.UnknownBlockHold), string.format("%s (no timing, blocking, %.0f/%.0f studs)", _o8834(_o9046), _o9068, _o9069), {Entry = _o9046, Distance = _o9068})
            end
          end
          _o9047 = true
        until true
        if not _o9047 then
          break
        end
      end
      local _o9070, _o9071 = _o9020["Projectile_Distance"]:GetValue(), _o9020["Speed_Scaling"].State
      for _o9072, _o9073 in pairs(_o8777) do
        local _o9074 = false
        repeat
          local _o9075 = _o9072.Parent and ParryInstructions:GetObjectPosition(_o9072)
          if not _o9075 or _o9025 - _o9073.Born > 8 then
            if _o9073.Approaching and _o9073.Distance and _o9073.Distance <= ParryInstructions.ImpactDistance * 2 then
              _o9073.RemovedAt = _o9025
              table.insert(_o8782, _o9073)
            end
            _o8777[_o9072] = nil
            _o9074 = true
            break
          end
          local _o9076, _o9077 = (_o9075 - _o9022.Position).Magnitude, _o8773[_o9073.Name] or {Name = _o9073.Name, Range = ParryInstructions.ProjectileDetectRange}
          if not _o9073.History then
            _o9073.History = {}
            _o9073.Own = ParryInstructions:IsOwnProjectile(_o9075, _o9021)
          end
          _o9073.Speed = ParryInstructions:GetWindowSpeed(_o9073.History, _o9025, _o9076)
          _o9073.Distance = _o9076
          local _o9078, _o9079 = (_o9073.Speed or 0) > ParryInstructions.ProjectileMinSpeed, _o9076 <= (_o9077.Range or ParryInstructions.ProjectileDetectRange) and _o9076 >= (_o9077.MinRange or 0)
          _o9073.Approaching = _o9078 and not _o9073.Own
          _o9073.Impact = _o9078 and math.max(_o9076 - ParryInstructions.ProjectileHitRadius, 0) / _o9073.Speed or nil
          if _o9073.Own or _o9073.Done or not _o9079 then
            _o9074 = true
            break
          end
          local _o9080, _o9081 = false
          if _o9078 then
            local _o9082 = ParryInstructions:GetProjectileTrigger(_o9077, _o9070, _o9073.Speed, _o9026, _o9071)
            _o9080 = _o9076 - ParryInstructions.ProjectileHitRadius <= _o9082
            _o9081 = string.format("%.1f studs, closing %.0f st/s, trigger %.1f (%s %.1f%s)", _o9076, _o9073.Speed, _o9082, _o9077.Distance and "learned" or "base", _o9077.Distance or _o9070, _o9071 and string.format(" + %.0f x %.0fms", _o9073.Speed, _o9026 * 1000) or "")
          elseif _o8773[_o9073.Name] and _o9077.Times then
            local _o9083 = _o9077.Times[_o9073.Next]
            _o9073.ReachedAt = _o9073.ReachedAt or _o9025
            _o9080 = _o9083 ~= nil and _o9025 >= _o9073.ReachedAt + _o9083 - _o9026
            _o9081 = string.format("%.1f studs, stationary, %.2fs after it came in range", _o9076, _o9083 or 0)
          end
          if _o9080 then
            local _o9084, _o9085, _o9086 = _o9073.Next, "projectile " .. (_o9077.Name or _o9073.Name), {Projectile = _o9073, Distance = _o9076, Speed = _o9073.Speed}
            _o9073.Next = _o9084 + 1
            _o9073.Done = _o9078 or not (_o9077.Times and _o9077.Times[_o9073.Next])
            _o8807("Projectile", _o9085 .. ": " .. _o9081, nil, _o8808(_o9086))
            local _o9087 = _o8853(ParryInstructions:GetAction(_o9077, _o9084), _o9085, _o9086)
            if _o9087 then
              _o8895(_o9072, _o9087, _o9027, _o9085, _o9086)
            end
          end
          _o9074 = true
        until true
        if not _o9074 then
          break
        end
      end
      for _o9088 = #_o8782, 1, -1 do
        if _o9025 - _o8782[_o9088].RemovedAt > ParryInstructions.ImpactMemory then
          table.remove(_o8782, _o9088)
        end
      end
      for _o9089 = #_o8780, 1, -1 do
        local _o9090 = false
        repeat
          local _o9091 = _o8780[_o9089]
          local _o9092 = _o9091.Model.Parent and _o9091.Model:FindFirstChild("HumanoidRootPart")
          if not _o9092 then
            table.remove(_o8780, _o9089)
          elseif _o9025 >= _o9091.At - _o9026 then
            local _o9093 = (_o9092.Position - _o9022.Position).Magnitude
            local _o9094 = string.format("telegraph %s from %s (%.0f studs)", _o9091.Response or "?", _o9091.Model.Name, _o9093)
            table.remove(_o8780, _o9089)
            local _o9095, _o9096 = _o8852(_o9091.Model)
            if not ParryInstructions:IsAllowedAttacker(_o9091.Model, _o9020["Parry_Targets"]:GetOptions()) then
              _o9090 = true
              break
            elseif _o9096 then
              _o9090 = true
              break
            elseif _o9095 then
              _o8831(_o9094, "ignored because " .. _o9095 .. " has Ignore Telegraph on, its own timing is used instead")
            elseif not _o9091.Response then
              _o8831(_o9094, "no response the hub can do")
            elseif _o9093 > ParryInstructions.TelegraphRange then
              _o8831(_o9094, string.format("out of range (%.0f > %d studs)", _o9093, ParryInstructions.TelegraphRange))
            else
              local _o9097 = _o8853(_o9091.Response, _o9094)
              if _o9097 then
                _o8895(_o9091.Model, _o9097, _o9027, _o9094, {Distance = _o9093})
              end
            end
          end
          _o9090 = true
        until true
        if not _o9090 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8769]:Slider({Name = "Parry Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 100, Callback = function(_o9098)
  end}, "WriteHere")
  Sections[_o8769]:Dropdown({Name = "Parry Targets", Search = false, Multi = true, Required = false, Options = {"Players", "Mobs", "Guildmates"}, Default = {"Players", "Mobs"}, Callback = function(_o9099)
  end}, "WriteHere")
  Sections[_o8769]:Divider()
  Sections[_o8769]:CheckBox({Name = "Check Facing", Default = true, Callback = function(_o9100)
  end}, "WriteHere")
  Sections[_o8769]:Dropdown({Name = "While Attacking", Search = false, Multi = false, Required = true, Options = {"Do Nothing", "Dodge", "Feint And Parry"}, Default = 1, Callback = function(_o9101)
  end}, "WriteHere")
  Sections[_o8769]:Dropdown({Name = "On Cooldown", Search = false, Multi = false, Required = true, Options = {"Block", "Dodge", "Do Nothing"}, Default = 1, Callback = function(_o9102)
  end}, "WriteHere")
  Sections[_o8769]:Dropdown({Name = "Unparryable Attacks", Search = false, Multi = false, Required = true, Options = {"Dodge", "Block", "Ignore"}, Default = 1, Callback = function(_o9103)
  end}, "WriteHere")
  Sections[_o8769]:Dropdown({Name = "Unknown Attacks", Search = false, Multi = false, Required = true, Options = {"Block", "Ignore"}, Default = 1, Callback = function(_o9104)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Auto Saramaed.lua"] = function(...)
  local _o9105 = "Auto Saramaed"
  Sections[_o9105]:Toggle({Name = "Enable Auto Saramaed", KeybindEnabled = false, Default = false, Callback = function(_o9106)
    if not _o9106 then
      Utility:KillMaidInstance("AutoSaramaed")
      Utility:KillMaidInstance("AutoSaramaedFuel")
      return
    end
    if not DeepwokenLibrary:GetDeepdrill() then
      Utility:Notify(false, "Start Auto Saramaed inside the Saramaed dungeon.")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Saramaed"]:UpdateState(false, true)
      return
    end
    if not Utility:GetUserBackpack():FindFirstChild("Pickaxe") then
      Utility:Notify(false, "You need a Pickaxe for Auto Saramaed.")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Saramaed"]:UpdateState(false, true)
      return
    end
    Maid.AutoSaramaedFuel = Services.RunService.Heartbeat:Connect(function()
      DeepwokenLibrary:FeedFuelPort()
    end)
    Maid.AutoSaramaed = task.spawn(function()
      local _o9107, _o9108 = NonomyLibrary:ReturnFeatures(), function()
        return not NonomyLibrary:ReturnFeatures()["Enable_Auto_Saramaed"].State
      end
      for _o9109, _o9110 in pairs({Enable_Auto_Open_Chest = true, Auto_Close_Chest = true, Enable_Auto_Loot = true, Enable_Fly = true, Enable_Noclip = true, Enable_AI_Breaker = true, Enable_No_Burning = true, Enable_Fall_Damage_Change = true, Enable_No_Hazard_Damage = true, Enable_Stun_Change = true}) do
        if _o9107[_o9109] and _o9107[_o9109].State ~= _o9110 then
          _o9107[_o9109]:UpdateState(_o9110, true)
        end
      end
      local _o9111, _o9112 = DeepwokenLibrary:GetCampfirePart(), Utility:GetHumanoidRootPart()
      if _o9111 and _o9112 and (_o9111.Position - _o9112.Position).Magnitude <= 300 then
        DeepwokenLibrary:PressDrillSwitch()
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Saramaed"].State do
        _o9107 = NonomyLibrary:ReturnFeatures()
        local _o9113, _o9114, _o9115, _o9116 = _o9107["Saramaed_Travel_Speed"]:GetValue(), _o9107["Saramaed_Minimum_Health"]:GetValue() / 100, DeepwokenLibrary:IsDeepestLayer(), false
        if not _o9115 or DeepwokenLibrary:HasRichMobs() then
          DeepwokenLibrary:EquipTool(DeepwokenLibrary:GetWeapon())
          for _o9117, _o9118 in ipairs(DeepwokenLibrary:GetRichMobs()) do
            local _o9119, _o9120 = DeepwokenLibrary:KillRichMob(_o9118, {MinimumHealth = _o9114, AttachDistance = _o9107["Attach_To_Head_Distance"]:GetValue(), RetreatDelay = _o9107["Retreat_Delay"]:GetValue(), Speed = _o9113, ShouldStop = _o9108})
            if _o9120 ~= "Done" then
              _o9116 = _o9120 == "Stuck"
              break
            end
          end
          if DeepwokenLibrary:GetHealthFraction() > _o9114 and not _o9116 then
            DeepwokenLibrary:MineMagmaOres(5, _o9113, _o9108)
            DeepwokenLibrary:DropToGround()
            DeepwokenLibrary:GrabChests(_o9113, 10, _o9108)
            if not _o9115 then
              DeepwokenLibrary:PressDrillSwitch()
              if _o9107["Auto_Eat"].State and Utility:GetCharacter():FindFirstChild("Water") and Utility:GetCharacter().Water.Value < 15 and not DeepwokenLibrary:HasPassive("Carnivore") then
                DeepwokenLibrary:EatFood(DeepwokenLibrary:FindFood(DeepwokenLibrary:HasPassive("Vegetarian")))
              end
            end
          end
        end
        if _o9116 or DeepwokenLibrary:GetHealthFraction() <= _o9114 or DeepwokenLibrary:IsDeepestLayer() and not DeepwokenLibrary:HasRichMobs() then
          DeepwokenLibrary:ResetDungeon(_o9113, _o9108)
          if DeepwokenLibrary:GetHealthFraction() <= _o9114 then
            DeepwokenLibrary:HealAtCampfire(_o9107["Saramaed_Max_Heal"]:GetValue() / 100, _o9108)
          end
          DeepwokenLibrary:PressDrillSwitch()
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o9105]:CheckBox({Name = "Auto Eat", Default = false, Callback = function(_o9121)
  end}, "WriteHere")
  Sections[_o9105]:Slider({Name = "Minimum Health", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 15, Callback = function(_o9122)
  end}, "Saramaed_Minimum_Health")
  Sections[_o9105]:Slider({Name = "Heal Until", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 80, Callback = function(_o9123)
  end}, "Saramaed_Max_Heal")
  Sections[_o9105]:Slider({Name = "Attach Distance", DisplayMethod = "Round", Minimum = 0, Maximum = 20, Default = 5, Callback = function(_o9124)
  end}, "Attach_To_Head_Distance")
  Sections[_o9105]:Slider({Name = "Retreat Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.5, Callback = function(_o9125)
  end}, "WriteHere")
  Sections[_o9105]:Divider()
  Sections[_o9105]:Toggle({Name = "Enable Saramaed Note Farm", KeybindEnabled = false, Default = false, Callback = function(_o9126)
    if not _o9126 then
      Utility:KillMaidInstance("SaramaedNoteFarm")
      Utility:KillMaidInstance("SaramaedNoteFuel")
      Utility:KillMaidInstance("SaramaedNoteWatch")
      MemoryLibrary:DropFeature("Enable_Saramaed_Note_Farm")
      MemoryLibrary:Set("StartMenu", nil)
      return
    end
    MemoryLibrary:CarryFeature("Enable_Saramaed_Note_Farm")
    MemoryLibrary:Set("StartMenu", true)
    Maid.SaramaedNoteFuel = Services.RunService.Heartbeat:Connect(function()
      DeepwokenLibrary:FeedFuelPort()
    end)
    Maid.SaramaedNoteFarm = task.spawn(function()
      repeat
        task.wait()
      until NonomyLibrary:ReturnFeatures()["Saramaed_Travel_Speed"]
      local _o9127 = NonomyLibrary:ReturnFeatures()
      local _o9128, _o9129 = _o9127["Saramaed_Ignore_Guild"].State, function()
        return not NonomyLibrary:ReturnFeatures()["Enable_Saramaed_Note_Farm"].State
      end
      for _o9130, _o9131 in pairs({Enable_Auto_Open_Chest = true, Auto_Close_Chest = true, Enable_Auto_Loot = true, Loot_All = true, Enable_Fly = true, Enable_Noclip = true, Enable_AI_Breaker = true, Enable_No_Burning = true, Enable_Fall_Damage_Change = true, Enable_No_Hazard_Damage = true, Enable_Stun_Change = true}) do
        if _o9127[_o9130] and _o9127[_o9130].State ~= _o9131 then
          _o9127[_o9130]:UpdateState(_o9131, true)
        end
      end
      _o9127["Loot_All_Rarities"]:UpdateSelection({})
      if game.PlaceId == DeepwokenLibrary.PlaceIds.EasternLuminant then
        local _o9132 = _o9127["Saramaed_Travel_Speed"]:GetValue()
        Maid.SaramaedNoteWatch = task.spawn(function()
          while NonomyLibrary:ReturnFeatures()["Enable_Saramaed_Note_Farm"].State do
            local _o9133 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
            if _o9133 and DeepwokenLibrary:PlayersNear(_o9133.Position, 400, _o9128) then
              DeepwokenLibrary:HopThroughMenu("DataSlot")
            end
            task.wait(0.20000000000000001)
          end
        end)
        task.wait(3)
        DeepwokenLibrary:MoveTo(CFrame.new(-2652.2175299999999, 223.61144999999999, 4142.1997099999999), _o9132)
        Utility:KillMaidInstance("SaramaedNoteWatch")
        if _o9127["Guild_Deposit"].State then
          local _o9134 = DeepwokenLibrary:FindFreeGuildSpot(DeepwokenLibrary.EasternGuildSpots, 400, _o9128)
          if _o9134 then
            DeepwokenLibrary:MoveTo(_o9134, _o9132)
          end
          DeepwokenLibrary:UseChimeOfDwelling()
          if DeepwokenLibrary:EnterGuild(30) then
            DeepwokenLibrary:DepositNotes("Banker", DeepwokenLibrary.Dialogues.Banker, {"[End Dialogue]"})
            DeepwokenLibrary:DepositNotes("Treasurer", DeepwokenLibrary.Dialogues.Treasurer)
            DeepwokenLibrary:ExitGuild(30)
          end
        else
          local _o9135 = Utility:GetHumanoidRootPart()
          for _o9136, _o9137 in ipairs(Services.Workspace.NPCs:GetChildren()) do
            if _o9137.Name == "Banker" and (_o9137:GetPivot().Position - _o9135.Position).Magnitude <= 10 then
              DeepwokenLibrary:OpenDialogue(_o9137:FindFirstChild("InteractPrompt"), 10)
              DeepwokenLibrary:RunDialogue(DeepwokenLibrary.Dialogues.Banker, {"[End Dialogue]"}, 5)
              DeepwokenLibrary:DepositToSlider(DeepwokenLibrary:GetCurrency("Notes") or 0, 3)
              DeepwokenLibrary:ExitDialogue()
              break
            end
          end
        end
        task.wait(3)
        DeepwokenLibrary:MoveTo(CFrame.new(-2452.7609900000002, 137.201874, 4373.2045900000003), _o9132)
        local _o9138 = Services.Workspace.NPCs:FindFirstChild("Malisae")
        if _o9138 then
          DeepwokenLibrary:OpenDialogue(_o9138:FindFirstChild("InteractPrompt"), 15)
          DeepwokenLibrary:RunDialogue(DeepwokenLibrary.Dialogues.Malisae.Choices, DeepwokenLibrary.Dialogues.Malisae.End, 30)
        end
        return
      end
      if not DeepwokenLibrary:GetDeepdrill() then
        return
      end
      if (DeepwokenLibrary:GetCurrency("Notes") or 0) >= _o9127["Max_Notes"]:GetValue() then
        DeepwokenLibrary:HopThroughMenu("DataSlot")
      end
      local _o9139, _o9140 = DeepwokenLibrary:GetCampfirePart(), Utility:GetHumanoidRootPart()
      if _o9139 and _o9140 and (_o9139.Position - _o9140.Position).Magnitude <= 300 then
        DeepwokenLibrary:PressDrillSwitch()
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Saramaed_Note_Farm"].State do
        _o9127 = NonomyLibrary:ReturnFeatures()
        local _o9141, _o9142, _o9143 = _o9127["Saramaed_Travel_Speed"]:GetValue(), _o9127["Saramaed_Minimum_Health"]:GetValue() / 100, false
        if not DeepwokenLibrary:IsOverweight() then
          DeepwokenLibrary:EquipTool(DeepwokenLibrary:GetWeapon())
          for _o9144, _o9145 in ipairs(DeepwokenLibrary:GetRichMobs()) do
            local _o9146, _o9147 = DeepwokenLibrary:KillRichMob(_o9145, {MinimumHealth = _o9142, AttachDistance = _o9127["Attach_To_Head_Distance"]:GetValue(), RetreatDelay = _o9127["Retreat_Delay"]:GetValue(), Speed = _o9141, ShouldStop = _o9129})
            if _o9147 ~= "Done" then
              _o9143 = _o9147 == "Stuck"
              break
            end
          end
          if DeepwokenLibrary:GetHealthFraction() > _o9142 and not _o9143 then
            DeepwokenLibrary:MineMagmaOres(5, _o9141, _o9129)
            DeepwokenLibrary:DropToGround()
            DeepwokenLibrary:GrabChests(_o9141, 10, _o9129)
            DeepwokenLibrary:PressDrillSwitch()
          end
        end
        if _o9143 or DeepwokenLibrary:GetHealthFraction() <= _o9142 or DeepwokenLibrary:IsOverweight() then
          DeepwokenLibrary:ResetDungeon(_o9141, _o9129)
          if DeepwokenLibrary:GetHealthFraction() <= _o9142 then
            DeepwokenLibrary:HealAtCampfire(_o9127["Saramaed_Max_Heal"]:GetValue() / 100, _o9129)
          end
          local _o9148 = DeepwokenLibrary:IsOverweight() and Services.Workspace.NPCs:FindFirstChild("Antiquarian")
          if _o9148 then
            DeepwokenLibrary:TweenTo(_o9148:GetPivot())
            DeepwokenLibrary:OpenDialogue(_o9148:FindFirstChild("InteractPrompt"), 15)
            DeepwokenLibrary:RunDialogue({}, DeepwokenLibrary.Dialogues.Antiquarian.End, 15)
            task.wait(1)
            local _o9149 = Utility:GetUserInterface().BackpackGui.LeftFrame.BackpackFrame.ScrollingFrame
            for _o9150, _o9151 in ipairs({"Equipment", "Weapons", "Miscellaneous", "Materials"}) do
              local _o9152 = _o9149:FindFirstChild(_o9151)
              local _o9153 = _o9152 and _o9152:FindFirstChild("Class") and _o9152.Class:FindFirstChild("SellAll")
              if _o9153 and _o9152.Visible then
                Utility:VirtualInputMachineClick(_o9153)
                task.wait(1)
                local _o9154 = Utility:GetUserInterface():FindFirstChild("ChoicePrompt") and Utility:GetUserInterface().ChoicePrompt.ChoiceFrame.DescSheet:FindFirstChild("Yes")
                if _o9154 then
                  Utility:VirtualInputMachineClick(_o9154)
                  task.wait(1)
                end
              end
            end
            DeepwokenLibrary:ExitDialogue()
            task.wait(1)
          end
          if (DeepwokenLibrary:GetCurrency("Notes") or 0) >= _o9127["Max_Notes"]:GetValue() then
            DeepwokenLibrary:HopThroughMenu("DataSlot")
          end
          DeepwokenLibrary:PressDrillSwitch()
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o9105]:CheckBox({Name = "Guild Deposit", Default = false, Callback = function(_o9155)
  end}, "WriteHere")
  Sections[_o9105]:Slider({Name = "Max Notes", DisplayMethod = "Round", Minimum = 1000, Maximum = 50000, Default = 15000, Callback = function(_o9156)
  end}, "WriteHere")
  Sections[_o9105]:Divider()
  Sections[_o9105]:CheckBox({Name = "Ignore Guild Members", Default = false, Callback = function(_o9157)
  end}, "Saramaed_Ignore_Guild")
  Sections[_o9105]:Slider({Name = "Travel Speed", DisplayMethod = "Round", Minimum = 50, Maximum = 250, Default = 125, Callback = function(_o9158)
  end}, "Saramaed_Travel_Speed")
end
_o8389["Games/Deepwoken/Features/Auto Trial.lua"] = function(...)
  local _o9159 = "Auto Trial"
  Sections[_o9159]:Toggle({Name = "Enable Auto Trial Of One", KeybindEnabled = true, Default = false, Callback = function(_o9160)
    if not _o9160 then
      Utility:KillMaidInstance("AutoTrial")
      MemoryLibrary:DropFeature("Enable_Auto_Trial_Of_One")
      return
    end
    if game.PlaceId ~= DeepwokenLibrary.PlaceIds.TrialOfOne then
      if MemoryLibrary:GetFeature("Enable_Auto_Trial_Of_One") or game.PlaceId ~= DeepwokenLibrary.PlaceIds.EtreanLuminant then
        return
      end
      if DeepwokenLibrary:GetLevel() ~= 1 then
        Utility:Notify(false, "Auto Trial needs a level one character to enter the Trial of One.")
        NonomyLibrary:ReturnFeatures()["Enable_Auto_Trial_Of_One"]:UpdateState(false, true)
        return
      end
      MemoryLibrary:CarryFeature("Enable_Auto_Trial_Of_One")
      Maid.AutoTrial = task.spawn(function()
        local _o9161 = DeepwokenLibrary:GetRealmPosition("Trial Of One")
        DeepwokenLibrary:RequestStream(_o9161, 1000)
        DeepwokenLibrary:VoidCharacter()
        local _o9162 = Utility:GetPlayer().CharacterAdded:Wait():WaitForChild("HumanoidRootPart")
        while _o9162.Parent do
          _o9162.CFrame = CFrame.new(_o9161)
          _o9162.AssemblyLinearVelocity = Vector3.zero
          task.wait()
        end
      end)
      return
    end
    MemoryLibrary:DropFeature("Enable_Auto_Trial_Of_One")
    Maid.AutoTrial = task.spawn(function()
      repeat
        task.wait()
      until NonomyLibrary:ReturnFeatures()["Trial_Travel_Speed"] and TrialInstructions:GetArena()
      local _o9163, _o9164 = TrialInstructions:GetArena(), NonomyLibrary:ReturnFeatures()
      local _o9165, _o9166 = _o9164["Trial_Travel_Speed"]:GetValue(), MemoryLibrary:Get("Trial Stage")
      local _o9167 = _o9166 and _o9166.Job == game.JobId and _o9166.Stage or nil
      if not _o9167 then
        for _o9168, _o9169 in ipairs(Services.Workspace.Live:GetChildren()) do
          local _o9170 = DeepwokenLibrary:FindMobProfile(_o9169)
          local _o9171 = _o9170 and not _o9170.Stage and table.find(TrialInstructions.BossOrder, _o9170.Name)
          if _o9171 and (not _o9167 or _o9171 < _o9167) then
            _o9167 = _o9171
          end
        end
      end
      local function _o9172(_o9173)
        for _o9174, _o9175 in pairs(_o9173) do
          if _o9164[_o9174] and _o9164[_o9174].State ~= _o9175 then
            _o9164[_o9174]:UpdateState(_o9175, true)
          end
        end
      end
      _o9172(DeepwokenLibrary.AutomationFlags)
      DeepwokenLibrary:EquipTool(DeepwokenLibrary:GetWeapon())
      if not _o9167 then
        TrialInstructions:TouchStart(_o9163)
        DeepwokenLibrary:MoveTo(TrialInstructions.SpawnPosition, _o9165)
        repeat
          TrialInstructions:TouchTrigger(_o9163)
          task.wait(0.29999999999999999)
        until DeepwokenLibrary:FindMob("Nomad") or not NonomyLibrary:ReturnFeatures()["Enable_Auto_Trial_Of_One"].State
        repeat
          task.wait(0.5)
        until not DeepwokenLibrary:FindMob("Nomad")
      end
      for _o9176, _o9177 in ipairs(TrialInstructions.BossOrder) do
        local _o9178 = false
        repeat
          local _o9179 = DeepwokenLibrary.MobProfiles[_o9177]
          if _o9176 < (_o9167 or 1) then
            _o9172(_o9179.Flags)
            _o9178 = true
            break
          end
          MemoryLibrary:Set("Trial Stage", {Job = game.JobId, Stage = _o9176})
          DeepwokenLibrary:MoveTo(TrialInstructions.SpawnPosition, _o9165)
          if not _o9179.Stage then
            repeat
              Utility:SendKey("E")
              task.wait(0.5)
            until TrialInstructions:IsResting() or DeepwokenLibrary:FindMob(_o9179.Name)
            repeat
              task.wait(0.29999999999999999)
            until DeepwokenLibrary:FindMob(_o9179.Name) or not NonomyLibrary:ReturnFeatures()["Enable_Auto_Trial_Of_One"].State
          end
          _o9172(_o9179.Flags)
          if not _o9179.Stage then
            local _o9180 = DeepwokenLibrary:FindMob(_o9179.Name)
            local _o9181 = (_o9180 and _o9180:GetAttribute("SpawnTime") or Services.Workspace:GetServerTimeNow()) + TrialInstructions.SpawnWait
            while Services.Workspace:GetServerTimeNow() < _o9181 and DeepwokenLibrary:IsMobAlive(_o9180) do
              local _o9182 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
              if _o9182 then
                _o9182.CFrame = CFrame.new(_o9180.HumanoidRootPart.Position.X, TrialInstructions.SpawnPosition.Y + DeepwokenLibrary.StrikeRestHeight, _o9180.HumanoidRootPart.Position.Z)
                _o9182.AssemblyLinearVelocity = Vector3.zero
              end
              task.wait()
            end
            DeepwokenLibrary:FightMob(_o9180, _o9179.Mode, _o9179.Offset, _o9165, 600, TrialInstructions.CastHeight, nil, _o9179.Punish, _o9179.Rest, TrialInstructions.SpawnPosition, _o9179.Leash)
          end
          MemoryLibrary:Set("Trial Stage", {Job = game.JobId, Stage = _o9176 + 1})
          _o9178 = true
        until true
        if not _o9178 then
          break
        end
      end
      MemoryLibrary:Set("Trial Stage", nil)
      DeepwokenLibrary:MoveTo(TrialInstructions.SpawnPosition, _o9165)
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Trial_Of_One"]:UpdateState(false, true)
    end)
  end}, "WriteHere")
  Sections[_o9159]:Slider({Name = "Travel Speed", DisplayMethod = "Round", Minimum = 50, Maximum = 250, Default = 125, Callback = function(_o9183)
  end}, "Trial_Travel_Speed")
  Sections[_o9159]:SubLabel({Text = "Teleports a level one character into the Trial of One."})
end
_o8389["Games/Deepwoken/Features/Build Webhooks.lua"] = function(...)
  local _o9184 = "Build Webhooks"
  Sections[_o9184]:Button({Name = "Test Discord Webhook", Callback = function()
    Webhook:TestDiscordWebhook(NonomyLibrary:ReturnFeatures()["Build_Webhook_Link"]:GetInput())
  end})
  Sections[_o9184]:CheckBox({Name = "Pause On Card Hand", Default = false, Callback = function(_o9185)
  end}, "Pause_On_Card_Hand")
  Sections[_o9184]:CheckBox({Name = "Pause Without Wanted Cards", Default = false, Callback = function(_o9186)
  end}, "Pause_Without_Wanted")
  Sections[_o9184]:CheckBox({Name = "Notify On Power Up", Default = true, Callback = function(_o9187)
  end}, "Notify_Power_Up")
  Sections[_o9184]:CheckBox({Name = "Notify On Build Complete", Default = true, Callback = function(_o9188)
  end}, "Notify_Build_Complete")
  Sections[_o9184]:Input({Name = "Discord Webhook", PreferenceGroup = "Webhooks", Placeholder = "https://discord.com/api/webhooks/...", AcceptedCharacters = "All", Callback = function(_o9189)
  end}, "Build_Webhook_Link"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Build_Webhook_Link"))
end
_o8389["Games/Deepwoken/Features/Cards.lua"] = function(...)
  local _o9190 = "Cards"
  Sections[_o9190]:DialogList({Name = "View Cards", Title = "Your Cards", Callback = function()
    local _o9191 = DeepwokenLibrary:GetPlayerData()
    local _o9192, _o9193 = table.clone(_o9191 and _o9191.Talents or {}), {}
    table.sort(_o9192)
    for _o9194, _o9195 in _o9192 do
      table.insert(_o9193, {Text = _o9195})
    end
    return DeepwokenLibrary:GroupCards(_o9193)
  end})
  Sections[_o9190]:DialogList({Name = "View Plan", Title = "Wanted Cards", Description = "Hover a card to see its requirements.", Callback = function()
    local _o9196 = NonomyLibrary:ReturnFeatures()
    return DeepwokenLibrary:DescribeCardPlan(DeepwokenLibrary:GetWantedCards(_o9196), _o9196)
  end})
  Sections[_o9190]:CheckBox({Name = "Freeze Extra Wanted", Default = true, Callback = function(_o9197)
  end}, "Freeze_Extra_Wanted")
  Sections[_o9190]:CheckBox({Name = "Skip Frozen Wanted", Default = true, Callback = function(_o9198)
  end}, "Skip_Frozen_Wanted")
  Sections[_o9190]:CheckBox({Name = "Only Show Obtainable", Default = true, Callback = function(_o9199)
    local _o9200 = NonomyLibrary:ReturnFeatures()
    DeepwokenLibrary.ObtainablePrint = nil
    DeepwokenLibrary:QueueObtainableRefresh(_o9200)
  end}, "Only_Obtainable")
  for _o9201, _o9202 in DeepwokenLibrary.CardRarities do
    Sections[_o9190]:Dropdown({Name = _o9202 .. " Cards", Search = true, Multi = true, Required = false, Options = DeepwokenLibrary:GetCardNames(_o9202), Default = {}, Callback = function(_o9203)
      local _o9204 = NonomyLibrary:ReturnFeatures()
      if not _o9204["Wanted_Advanced_Cards"] or DeepwokenLibrary.WritingCards then
        return
      end
      local _o9205 = DeepwokenLibrary:GetWantedCards(_o9204)
      local _o9206, _o9207 = DeepwokenLibrary:ResolveCards(_o9205)
      DeepwokenLibrary:RaiseTargets(_o9204, _o9207)
      if #_o9206 > #_o9205 then
        DeepwokenLibrary:SetWantedCards(_o9204, _o9206)
        return
      end
      local _o9208, _o9209 = DeepwokenLibrary:FindExclusive(_o9206)
      if _o9208 then
        Utility:Notify(false, _o9208 .. " and " .. _o9209 .. " can't both be taken.")
      end
      DeepwokenLibrary:QueueObtainableRefresh(_o9204)
    end}, "Wanted_" .. _o9202 .. "_Cards")
  end
  Sections[_o9190]:Dropdown({Name = "Priority Cards", Search = true, Multi = true, Required = false, Options = {}, Default = {}, Callback = function(_o9210)
  end}, "Priority_Cards")
  Sections[_o9190]:Divider()
  Sections[_o9190]:Toggle({Name = "Enable Card Burning", Default = true, Callback = function(_o9211)
  end}, "Enable_Card_Burning")
  Sections[_o9190]:Dropdown({Name = "Burn Cards", Search = true, Multi = true, Required = false, Options = DeepwokenLibrary:GetCardNames(), Default = {}, Callback = function(_o9212)
  end}, "Progression_Burn_Cards")
  DeepwokenLibrary:QueueObtainableRefresh(NonomyLibrary:ReturnFeatures())
end
_o8389["Games/Deepwoken/Features/Character Actions.lua"] = function(...)
  local _o9213 = "Character Actions"
  Sections[_o9213]:Button({Name = "Wipe Slot", KeybindEnabled = true, Callback = function()
    local _o9214, _o9215 = NonomyLibrary:ReturnFeatures(), MemoryLibrary:GetFeature("Wipe_Slot")
    local function _o9216()
      _o9214["Wipe_Slot"]:UpdateName("Wipe Slot")
      MemoryLibrary:DropFeature("Wipe_Slot")
      Utility:KillMaidInstance("SlotWipeHold")
      Utility:KillMaidInstance("SlotWipe")
    end
    if Maid.SlotWipe then
      _o9216()
      return
    end
    if _o9215 and game.PlaceId == DeepwokenLibrary.MenuPlaceId then
      _o9214["Wipe_Slot"]:UpdateName("Cancel Wipe")
      return
    end
    local function _o9217()
      _o9214["Wipe_Slot"]:UpdateName("Cancel Wipe")
      Maid.SlotWipeHold = DeepwokenLibrary:BuildHoldSlot(false)
      Maid.SlotWipe = task.spawn(function()
        local _o9218 = game.PlaceId == DeepwokenLibrary.PlaceIds.Depths
        if _o9215 then
          DeepwokenLibrary:Retry(nil, function()
            return Utility:GetPlayer():GetAttribute("CurrentArea") ~= nil
          end, nil, 10)
          if not (_o9218 and DeepwokenLibrary:IsInAfterlife()) then
            if _o9215.Stage == "Menu" then
              Utility:Notify(false, "Slot Wipe didn't go through. Characters still in creation can't be wiped.")
            end
            _o9216()
            return
          end
        end
        MemoryLibrary:CarryFeature("Wipe_Slot", {Stage = _o9218 and "Self" or "Menu"})
        for _o9219, _o9220 in pairs({Enable_Noclip = true, Enable_Fall_Damage_Change = false}) do
          if _o9214[_o9219] and _o9214[_o9219].State ~= _o9220 then
            _o9214[_o9219]:UpdateState(_o9220, true)
          end
        end
        if not DeepwokenLibrary:WipeCharacter(Maid.SlotWipeHold, DeepwokenLibrary.WipePlayerRange, false, false) then
          Utility:Notify(false, "Slot Wipe couldn't reach the afterlife, press it again to retry.")
        end
        _o9216()
      end)
    end
    if _o9215 or MemoryLibrary:Get("Trial Reset") then
      _o9217()
      return
    end
    NonomyLibrary:Dialog({Title = NonomyLibrary.Settings.Title, Description = "Are you sure you want to wipe your current slot?", Buttons = {{Name = "Confirm", Callback = _o9217}, {Name = "Cancel"}}})
  end}, "WriteHere")
  Sections[_o9213]:Button({Name = "Reset Character", KeybindEnabled = true, Callback = function()
    DeepwokenLibrary:VoidCharacter()
  end}, "WriteHere")
  Sections[_o9213]:Button({Name = "Kill Self", KeybindEnabled = true, Callback = function()
    NonomyLibrary:Dialog({Title = NonomyLibrary.Settings.Title, Description = "Are you sure you want to kill yourself?", Buttons = {{Name = "Confirm", Callback = function()
      DeepwokenLibrary:KillSelf()
    end}, {Name = "Cancel"}}})
  end}, "WriteHere")
  Sections[_o9213]:Button({Name = "Knock Self", KeybindEnabled = true, Callback = function()
    Maid.KnockSelf = task.spawn(function()
      local _o9221, _o9222 = Utility:GetCharacterTimeout() and Utility:GetHumanoid(), 1.2
      while _o9221 and _o9221.Health > 0 and not DeepwokenLibrary:HasEffect("Knocked") do
        local _o9223 = _o9221.Health
        local _o9224, _o9225 = math.clamp((_o9223 + 2) / _o9222, 20, 50), os.clock()
        DeepwokenLibrary:DealFallDamage(_o9224)
        repeat
          task.wait()
        until _o9221.Health < _o9223 or os.clock() - _o9225 > 2
        if _o9221.Health >= _o9223 then
          return
        end
        _o9222 = (_o9223 - _o9221.Health) / _o9224
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Character Modifications.lua"] = function(...)
  local _o9226 = "Character Modifications"
  Sections[_o9226]:Toggle({Name = "Enable Stun Change", KeybindEnabled = true, Default = false, Callback = function(_o9227)
    if not _o9227 then
      Utility:KillMaidInstance("StunChange")
      return
    end
    Maid.StunChange = DeepwokenLibrary:TrackEffects(function(_o9228)
      if not table.find(DeepwokenLibrary.NoStunEffects, _o9228.Class) then
        return
      end
      local _o9229 = NonomyLibrary:ReturnFeatures()
      if _o9229["Stun_Type"]:IsSelected("No Stun") then
        task.defer(_o9228.Remove, _o9228, true)
      else
        task.delay(_o9229["Stun_Removal_Delay"]:GetValue(), _o9228.Remove, _o9228, true)
      end
    end)
  end}, "WriteHere")
  Sections[_o9226]:Slider({Name = "Stun Removal Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.29999999999999999, Callback = function(_o9230)
  end}, "WriteHere")
  Sections[_o9226]:Dropdown({Name = "Stun Type", Search = false, Multi = false, Required = true, Options = {"No Stun", "Reduced Stun"}, Default = 1, Callback = function(_o9231)
  end}, "WriteHere")
  Sections[_o9226]:Divider()
  Sections[_o9226]:Toggle({Name = "Enable Speed Debuff Change", KeybindEnabled = true, Default = false, Callback = function(_o9232)
    if not _o9232 then
      Utility:KillMaidInstance("SpeedDebuffChange")
      return
    end
    Maid.SpeedDebuffChange = DeepwokenLibrary:TrackEffects(function(_o9233)
      if _o9233.Class ~= "Speed" or typeof(_o9233.Value) ~= "number" or _o9233.Value > 0 then
        return
      end
      local _o9234 = NonomyLibrary:ReturnFeatures()
      if _o9234["Speed_Debuff_Type"]:IsSelected("No Debuff") then
        rawset(_o9233, "Value", 0)
      else
        rawset(_o9233, "Value", _o9233.Value * (1 - _o9234["Reduced_Debuff_Amount"]:GetValue() / 100))
      end
    end)
  end}, "WriteHere")
  Sections[_o9226]:Slider({Name = "Reduced Debuff Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o9235)
  end}, "WriteHere")
  Sections[_o9226]:Dropdown({Name = "Speed Debuff Type", Search = false, Multi = false, Required = true, Options = {"No Debuff", "Reduced Debuff"}, Default = 1, Callback = function(_o9236)
  end}, "WriteHere")
  Sections[_o9226]:Divider()
  Sections[_o9226]:Toggle({Name = "Enable Agility Spoofer", KeybindEnabled = true, Default = false, Callback = function(_o9237)
    if not _o9237 then
      Utility:KillMaidInstance("AgilitySpoofer")
      Utility:KillMaidInstance("AgilitySpooferRestore")
      return
    end
    Utility:KillMaidInstance("AgilitySpooferRestore")
    local _o9238 = {}
    Maid.AgilitySpooferRestore = function()
      for _o9239, _o9240 in pairs(_o9238) do
        if _o9239.Parent then
          _o9239.Value = _o9240
        end
      end
    end
    Maid.AgilitySpoofer = Services.RunService.RenderStepped:Connect(function()
      local _o9241 = Utility:GetCharacterTimeout()
      local _o9242 = _o9241 and _o9241:FindFirstChild("PassiveAgility")
      if not _o9242 then
        return
      end
      if _o9238[_o9242] == nil then
        _o9238[_o9242] = _o9242.Value
      end
      _o9242.Value = NonomyLibrary:ReturnFeatures()["Agility_Spoof_Amount"]:GetValue()
    end)
  end}, "WriteHere")
  Sections[_o9226]:Slider({Name = "Agility Spoof Amount", DisplayMethod = "Round", Minimum = 0, Maximum = 800, Default = 100, Callback = function(_o9243)
  end}, "WriteHere")
  Sections[_o9226]:Divider()
  Sections[_o9226]:Toggle({Name = "Enable Status Effect Change", KeybindEnabled = true, Default = false, Callback = function(_o9244)
    if not _o9244 then
      Utility:KillMaidInstance("StatusEffectChange")
      Utility:KillMaidInstance("StatusEffectPassives")
      Utility:KillMaidInstance("StatusEffectRestore")
      return
    end
    Utility:KillMaidInstance("StatusEffectRestore")
    local _o9245 = {}
    Maid.StatusEffectRestore = function()
      for _o9246 in pairs(_o9245) do
        DeepwokenLibrary:SpoofPassives({DeepwokenLibrary.PassiveStatusEffects[_o9246]})
      end
    end
    Maid.StatusEffectPassives = Services.RunService.Heartbeat:Connect(function()
      local _o9247 = NonomyLibrary:ReturnFeatures()["Removed_Status_Effects"]:GetOptions()
      for _o9248 in pairs(_o9245) do
        if not _o9247[_o9248] then
          DeepwokenLibrary:SpoofPassives({DeepwokenLibrary.PassiveStatusEffects[_o9248]})
          _o9245[_o9248] = nil
        end
      end
      for _o9249, _o9250 in pairs(DeepwokenLibrary.PassiveStatusEffects) do
        if _o9247[_o9249] and DeepwokenLibrary:HasPassive(_o9250) then
          DeepwokenLibrary:RemovePassive(_o9250)
          _o9245[_o9249] = true
        end
      end
    end)
    Maid.StatusEffectChange = DeepwokenLibrary:TrackEffects(function(_o9251)
      local _o9252 = NonomyLibrary:ReturnFeatures()
      if not _o9252["Removed_Status_Effects"]:GetOptions()[_o9251.Class] then
        return
      end
      if _o9252["Status_Effect_Type"]:IsSelected("No Status Effects") then
        task.defer(_o9251.Remove, _o9251, true)
      else
        task.delay(_o9252["Status_Removal_Delay"]:GetValue(), _o9251.Remove, _o9251, true)
      end
    end)
  end}, "WriteHere")
  Sections[_o9226]:Slider({Name = "Status Removal Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 1, Callback = function(_o9253)
  end}, "WriteHere")
  Sections[_o9226]:Dropdown({Name = "Status Effect Type", Search = false, Multi = false, Required = true, Options = {"No Status Effects", "Reduced Status Effects"}, Default = 1, Callback = function(_o9254)
  end}, "WriteHere")
  Sections[_o9226]:Dropdown({Name = "Removed Status Effects", Search = true, Multi = true, Required = false, Options = DeepwokenLibrary:GetStatusEffectNames(), Default = DeepwokenLibrary:GetStatusEffectNames(), Callback = function(_o9255)
  end}, "WriteHere")
  Sections[_o9226]:Divider()
  Sections[_o9226]:Toggle({Name = "Enable Talent Spoofer", KeybindEnabled = true, Default = false, Callback = function(_o9256)
    if not _o9256 then
      Utility:KillMaidInstance("TalentSpoofer")
      Utility:KillMaidInstance("TalentSpooferRestore")
      return
    end
    Utility:KillMaidInstance("TalentSpooferRestore")
    local _o9257 = {}
    Maid.TalentSpooferRestore = function()
      for _o9258 in pairs(_o9257) do
        DeepwokenLibrary:RemovePassive(_o9258)
      end
    end
    Maid.TalentSpoofer = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Talent_Spoofer"].State do
        local _o9259 = {}
        for _o9260, _o9261 in pairs(NonomyLibrary:ReturnFeatures()["Spoofed_Talents"]:GetOptions()) do
          if _o9261 then
            table.insert(_o9259, _o9260)
          end
        end
        for _o9262 in pairs(_o9257) do
          if not table.find(_o9259, _o9262) then
            DeepwokenLibrary:RemovePassive(_o9262)
            _o9257[_o9262] = nil
          end
        end
        for _o9263, _o9264 in ipairs(DeepwokenLibrary:SpoofPassives(_o9259)) do
          _o9257[_o9264] = true
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o9226]:Dropdown({Name = "Spoofed Talents", Search = true, Multi = true, Required = false, Options = DeepwokenLibrary.TalentSpoofList, Default = {}, Callback = function(_o9265)
  end}, "WriteHere")
  Sections[_o9226]:Divider()
  Sections[_o9226]:Toggle({Name = "Enable Max Momentum", KeybindEnabled = true, Default = false, Callback = function(_o9266)
    if not _o9266 then
      Utility:KillMaidInstance("MaxMomentum")
      Utility:KillMaidInstance("MaxMomentumRestore")
      return
    end
    Utility:KillMaidInstance("MaxMomentumRestore")
    local _o9267
    Maid.MaxMomentumRestore = function()
      if _o9267 then
        pcall(_o9267.Remove, _o9267)
      end
    end
    Maid.MaxMomentum = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Max_Momentum"].State do
        local _o9268 = NonomyLibrary:ReturnFeatures()["Momentum_Amount"]:GetValue()
        if not _o9267 or not DeepwokenLibrary:HasEffect("ForceMomentum") then
          _o9267 = DeepwokenLibrary.EffectReplicator:CreateEffect("ForceMomentum", {Value = _o9268})
        end
        _o9267.Value = _o9268
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o9226]:Slider({Name = "Momentum Amount", DisplayMethod = "Round", Minimum = 1, Maximum = 10, Default = 10, Callback = function(_o9269)
  end}, "WriteHere")
  Sections[_o9226]:Divider()
  Sections[_o9226]:Toggle({Name = "Enable Knocked Ownership", KeybindEnabled = true, Default = false, Callback = function(_o9270)
    if not _o9270 then
      Utility:KillMaidInstance("KnockedOwnership")
      return
    end
    local _o9271, _o9272 = nil, false
    Maid.KnockedOwnership = Services.RunService.RenderStepped:Connect(function()
      local _o9273 = Utility:GetCharacterTimeout()
      if not _o9273 then
        return
      end
      if DeepwokenLibrary:HasEffect("Knocked") then
        if not _o9271 or not _o9271.Parent then
          _o9271 = DeepwokenLibrary:FindKnockedItem()
        end
        if _o9271 then
          _o9271.Parent = _o9271.Parent == _o9273 and Utility:GetUserBackpack() or _o9273
          _o9272 = true
        end
      elseif _o9272 and _o9271 then
        _o9271.Parent = Utility:GetUserBackpack()
        _o9272 = false
      end
    end)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Combat Enhancements.lua"] = function(...)
  local _o9274 = "Combat Enhancements"
  Sections[_o9274]:Toggle({Name = "Enable Auto Swing", KeybindEnabled = true, Default = false, Callback = function(_o9275)
    if not _o9275 then
      Utility:KillMaidInstance("AutoSwing")
      return
    end
    Maid.AutoSwing = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Swing"].State do
        local _o9276, _o9277, _o9278 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout(), Services.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        if _o9277 and _o9277:FindFirstChild("Weapon") and not DeepwokenLibrary:HasEffect("ClientFeint") and (_o9278 or not _o9276["Only_While_Holding_M1"].State) then
          DeepwokenLibrary:SwingM1(nil, {ctrl = Services.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)})
        end
        task.wait(_o9276["Swing_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o9274]:CheckBox({Name = "Only While Holding M1", Default = true, Callback = function(_o9279)
  end}, "WriteHere")
  Sections[_o9274]:Slider({Name = "Swing Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.10000000000000001, Callback = function(_o9280)
  end}, "WriteHere")
  Sections[_o9274]:Divider()
  Sections[_o9274]:Toggle({Name = "Enable Attack Modifications", KeybindEnabled = true, Default = false, Callback = function(_o9281)
    if not _o9281 then
      Utility:KillMaidInstance("AttackModifications")
      return
    end
    Maid.AttackModifications = DeepwokenLibrary:TrackEffects(function(_o9282)
      local _o9283 = NonomyLibrary:ReturnFeatures()["Attack_Modification_Types"]:GetOptions()
      if _o9283["Fast Swing"] and table.find(DeepwokenLibrary.FastSwingEffects, _o9282.Class) or _o9283["Dash Casting"] and _o9282.Class == "UsingSpell" then
        task.defer(_o9282.Remove, _o9282, true)
      end
      if not _o9283["Perfect Cast"] or _o9282.Class ~= "UsingSpell" then
        return
      end
      local _o9284 = Services.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
      VirtualInputMachine:SendMouseButtonEvent(0, 50, 0, true, game, 0)
      task.wait()
      VirtualInputMachine:SendMouseButtonEvent(0, 50, 0, false, game, 0)
      if _o9284 then
        task.wait()
        VirtualInputMachine:SendMouseButtonEvent(0, 50, 0, true, game, 0)
      end
    end)
  end}, "WriteHere")
  Sections[_o9274]:Dropdown({Name = "Attack Modification Types", Search = false, Multi = true, Required = false, Options = DeepwokenLibrary.AttackModificationTypes, Default = {"Fast Swing", "Dash Casting"}, Callback = function(_o9285)
  end}, "WriteHere")
  Sections[_o9274]:Divider()
  Sections[_o9274]:Toggle({Name = "Enable Roll Modifications", KeybindEnabled = true, Default = false, Callback = function(_o9286)
    if not _o9286 then
      Utility:KillMaidInstance("RollModifications")
      Utility:KillMaidInstance("StaticRoll")
      Utility:KillMaidInstance("StaticRollWatch")
      Utility:KillMaidInstance("StaticRollVelocity")
      return
    end
    Maid.RollModifications = DeepwokenLibrary:TrackEffects(function(_o9287)
      local _o9288 = NonomyLibrary:ReturnFeatures()["Roll_Modification_Types"]:GetOptions()
      if _o9288["No Roll Fatigue"] and table.find(DeepwokenLibrary.RollFatigueEffects, _o9287.Class) then
        rawset(DeepwokenLibrary.EffectReplicator.Effects, _o9287.ID, nil)
      end
      if _o9288["Roll Cancel"] and (_o9287.Class == "DodgeFrame" or _o9287.Class == "ClientDodge") and not Services.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        VirtualInputMachine:SendMouseButtonEvent(1, 1, 1, true, game, 1)
        task.wait()
        VirtualInputMachine:SendMouseButtonEvent(1, 1, 1, false, game, 1)
      end
    end)
    Maid.StaticRoll = task.spawn(function()
      local _o9289
      while NonomyLibrary:ReturnFeatures()["Enable_Roll_Modifications"].State do
        local _o9290 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o9290 and _o9290 ~= _o9289 then
          _o9289 = _o9290
          Maid.StaticRollWatch = _o9290.ChildAdded:Connect(function(_o9291)
            if not NonomyLibrary:ReturnFeatures()["Roll_Modification_Types"]:GetOptions()["Static Roll"] then
              return
            end
            for _o9292, _o9293 in ipairs({Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D}) do
              if Services.UserInputService:IsKeyDown(_o9293) then
                return
              end
            end
            if _o9291:IsA("BodyVelocity") and _o9291.Name == "BodyVelocity" and _o9291.MaxForce.X == 50000 then
              _o9291.Velocity = Vector3.zero
              Maid.StaticRollVelocity = _o9291:GetPropertyChangedSignal("Velocity"):Connect(function()
                if _o9291.Velocity ~= Vector3.zero then
                  _o9291.Velocity = Vector3.zero
                end
              end)
            end
          end)
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o9274]:Dropdown({Name = "Roll Modification Types", Search = false, Multi = true, Required = false, Options = DeepwokenLibrary.RollModificationTypes, Default = {"No Roll Fatigue"}, Callback = function(_o9294)
  end}, "WriteHere")
  Sections[_o9274]:Divider()
  Sections[_o9274]:Toggle({Name = "Enable Ragdoll Modifications", KeybindEnabled = true, Default = false, Callback = function(_o9295)
    if not _o9295 then
      Utility:KillMaidInstance("RagdollModifications")
      Utility:KillMaidInstance("RagdollCollision")
      Utility:KillMaidInstance("RagdollCollisionRestore")
      return
    end
    Utility:KillMaidInstance("RagdollCollisionRestore")
    local _o9296 = false
    Maid.RagdollCollisionRestore = function()
      if _o9296 then
        NonomyLibrary:ReturnFeatures()["Enable_Noclip"]:UpdateState(true, true)
      end
    end
    Maid.RagdollModifications = DeepwokenLibrary:TrackEffects(function(_o9297)
      if _o9297.Class ~= "Knocked" and _o9297.Class ~= "Ragdoll" or not NonomyLibrary:ReturnFeatures()["Ragdoll_Modification_Types"]:GetOptions()["Ragdoll Cancel"] then
        return
      end
      for _o9298 = 1, NonomyLibrary:ReturnFeatures()["Cancel_Attempts"]:GetValue() do
        DeepwokenLibrary:Critical()
        task.wait(0.050000000000000003)
      end
    end)
    Maid.RagdollCollision = Services.RunService.Heartbeat:Connect(function()
      local _o9299 = NonomyLibrary:ReturnFeatures()
      local _o9300, _o9301 = _o9299["Enable_Noclip"], false
      for _o9302, _o9303 in ipairs(DeepwokenLibrary.RagdollEffects) do
        _o9301 = _o9301 or DeepwokenLibrary:HasEffect(_o9303)
      end
      _o9301 = _o9301 and _o9299["Ragdoll_Modification_Types"]:GetOptions()["Ragdoll Collision"]
      if _o9301 and _o9300.State then
        _o9296 = true
        _o9300:UpdateState(false, true)
      elseif not _o9301 and _o9296 then
        _o9296 = false
        _o9300:UpdateState(true, true)
      end
    end)
  end}, "WriteHere")
  Sections[_o9274]:Slider({Name = "Cancel Attempts", DisplayMethod = "Round", Minimum = 1, Maximum = 10, Default = 5, Callback = function(_o9304)
  end}, "WriteHere")
  Sections[_o9274]:Dropdown({Name = "Ragdoll Modification Types", Search = false, Multi = true, Required = false, Options = DeepwokenLibrary.RagdollModificationTypes, Default = {"Ragdoll Cancel"}, Callback = function(_o9305)
  end}, "WriteHere")
  Sections[_o9274]:Divider()
  Sections[_o9274]:Toggle({Name = "Enable Client Actions", KeybindEnabled = true, Default = false, Callback = function(_o9306)
    if not _o9306 then
      Utility:KillMaidInstance("ClientActions")
      Utility:KillMaidInstance("ClientActionsEnded")
      return
    end
    Maid.ClientActions = Services.UserInputService.InputBegan:Connect(function(_o9307, _o9308)
      local _o9309 = NonomyLibrary:ReturnFeatures()
      local _o9310 = _o9309["Client_Actions"]:GetOptions()
      if _o9308 then
        return
      end
      if _o9310["Dodge"] and _o9307.KeyCode.Name == _o9309["Dodge_Key"]:GetSelected() then
        DeepwokenLibrary:Dodge()
      end
      if _o9310["Block"] and _o9307.KeyCode.Name == _o9309["Block_Key"]:GetSelected() then
        DeepwokenLibrary:SetBlocking(true)
      end
    end)
    Maid.ClientActionsEnded = Services.UserInputService.InputEnded:Connect(function(_o9311, _o9312)
      local _o9313 = NonomyLibrary:ReturnFeatures()
      if not _o9312 and _o9313["Client_Actions"]:GetOptions()["Block"] and _o9311.KeyCode.Name == _o9313["Block_Key"]:GetSelected() then
        DeepwokenLibrary:SetBlocking(false)
      end
    end)
  end}, "WriteHere")
  Sections[_o9274]:Dropdown({Name = "Client Actions", Search = false, Multi = true, Required = false, Options = DeepwokenLibrary.ClientActionTypes, Default = {"Dodge", "Block"}, Callback = function(_o9314)
  end}, "WriteHere")
  Sections[_o9274]:Dropdown({Name = "Dodge Key", Search = false, Multi = false, Required = true, Options = DeepwokenLibrary.KeyOptions, Default = 1, Callback = function(_o9315)
  end}, "WriteHere")
  Sections[_o9274]:Dropdown({Name = "Block Key", Search = false, Multi = false, Required = true, Options = DeepwokenLibrary.KeyOptions, Default = 4, Callback = function(_o9316)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Danger Alerts.lua"] = function(...)
  local _o9317 = "Danger Alerts"
  Sections[_o9317]:Toggle({Name = "Enable Proximity Alert", KeybindEnabled = true, Default = false, Callback = function(_o9318)
    if not _o9318 then
      Utility:KillMaidInstance("ProximityAlert")
      Utility:KillMaidInstance("ProximityAlertRestore")
      return
    end
    Utility:KillMaidInstance("ProximityAlertRestore")
    local _o9319, _o9320, _o9321 = nil, nil, 0
    Maid.ProximityAlertRestore = function()
      if _o9319 then
        pcall(_o9319.Cancel, _o9319)
      end
      if _o9320 then
        pcall(_o9320.Destroy, _o9320)
      end
    end
    Maid.ProximityAlert = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Proximity_Alert"].State do
        local _o9322 = NonomyLibrary:ReturnFeatures()
        local _o9323, _o9324 = DeepwokenLibrary:GetClosestEntity(_o9322["Proximity_Range"]:GetValue(), _o9322["Include_Mobs"].State)
        if _o9323 then
          local _o9325 = _o9323.Name .. " is " .. math.round(_o9324) .. " studs away."
          if _o9322["Proximity_Notification"].State then
            if _o9319 then
              _o9319:UpdateDescription(_o9325)
            else
              _o9319 = NonomyLibrary:Notify({Title = "Proximity Alert", Description = _o9325, Lifetime = 99999})
            end
          end
          if _o9322["Proximity_Sound"].State and _o9324 <= 100 then
            _o9320 = _o9320 or Sound.New(116841566785452, 0.90000000000000002, 1.5)
            if os.clock() - _o9321 >= 0.10000000000000001 + math.clamp(_o9324 / 100, 0, 1) * 2.8999999999999999 then
              _o9321 = os.clock()
              _o9320:Play()
            end
          end
        elseif _o9319 then
          pcall(_o9319.Cancel, _o9319)
          _o9319 = nil
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o9317]:CheckBox({Name = "Proximity Notification", Default = true, Callback = function(_o9326)
  end}, "WriteHere")
  Sections[_o9317]:CheckBox({Name = "Proximity Sound", Default = true, Callback = function(_o9327)
  end}, "WriteHere")
  Sections[_o9317]:CheckBox({Name = "Include Mobs", Default = false, Callback = function(_o9328)
  end}, "WriteHere")
  Sections[_o9317]:Slider({Name = "Proximity Range", DisplayMethod = "Round", Minimum = 10, Maximum = 2000, Default = 300, Callback = function(_o9329)
  end}, "WriteHere")
  Sections[_o9317]:Divider()
  Sections[_o9317]:Toggle({Name = "Enable Voidwalker Alert", KeybindEnabled = true, Default = false, Callback = function(_o9330)
    if not _o9330 then
      Utility:KillMaidInstance("VoidwalkerAlert")
      Utility:KillMaidInstance("VoidwalkerWatch")
      return
    end
    local _o9331, _o9332, _o9333 = false, nil, 0
    Maid.VoidwalkerWatch = Services.Workspace.Live.DescendantAdded:Connect(function(_o9334)
      if _o9334:IsA("Sound") and _o9334.Parent and _o9334.Parent.Name == "Script" and _o9334.Parent.Parent and _o9334.Parent.Parent.Name:find("Grasp of Eylis", 1, true) then
        _o9331 = true
        task.delay(25, function()
          _o9331 = false
        end)
      elseif _o9334.Name == "Talent:Grasp of Eylis" and _o9334.Parent then
        _o9332 = _o9334.Parent.Name
      end
    end)
    Maid.VoidwalkerAlert = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Voidwalker_Alert"].State do
        local _o9335, _o9336 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o9336 and os.clock() >= _o9333 then
          for _o9337, _o9338 in ipairs(Services.Workspace.Live:GetChildren()) do
            local _o9339 = not DeepwokenLibrary:IsMob(_o9338) and _o9338:FindFirstChild("HumanoidRootPart")
            if _o9339 and (_o9339.Position - _o9336.Position).Magnitude <= _o9335["Detection_Range"]:GetValue() and DeepwokenLibrary:IsVoidwalkerThreat(_o9338, _o9332, _o9331) then
              _o9331 = false
              _o9333 = os.clock() + 15
              Utility:Notify(false, _o9338.Name .. " is voidwalking! Watch out.")
              if _o9335["Escape_On_Detection"].State then
                DeepwokenLibrary:VoidCharacter()
              end
              break
            end
          end
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o9317]:CheckBox({Name = "Escape On Detection", Default = false, Callback = function(_o9340)
  end}, "WriteHere")
  Sections[_o9317]:Slider({Name = "Detection Range", DisplayMethod = "Round", Minimum = 50, Maximum = 2000, Default = 800, Callback = function(_o9341)
  end}, "WriteHere")
  Sections[_o9317]:Divider()
  Sections[_o9317]:Toggle({Name = "Enable Rubberband Alert", KeybindEnabled = true, Default = false, Callback = function(_o9342)
    if not _o9342 then
      Utility:KillMaidInstance("RubberbandAlert")
      Utility:KillMaidInstance("RubberbandWatch")
      return
    end
    Maid.RubberbandAlert = task.spawn(function()
      local _o9343
      while NonomyLibrary:ReturnFeatures()["Enable_Rubberband_Alert"].State do
        local _o9344 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o9344 and _o9344 ~= _o9343 then
          _o9343 = _o9344
          Maid.RubberbandWatch = _o9344.DescendantAdded:Connect(function(_o9345)
            if _o9345.Name == "AlignPosition" then
              Utility:Notify(false, "You have been rubberbanded back!")
            end
          end)
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Echo Farms.lua"] = function(...)
  local _o9346 = "Echo Farms"
  Sections[_o9346]:Toggle({Name = "Enable Jetstriker Echo Farm", KeybindEnabled = false, Default = false, Callback = function(_o9347)
    if not _o9347 then
      Utility:KillMaidInstance("JetstrikerFarm")
      Utility:KillMaidInstance("JetstrikerCampfire")
      Utility:KillMaidInstance("JetstrikerWatch")
      MemoryLibrary:DropFeature("Enable_Jetstriker_Echo_Farm")
      MemoryLibrary:Set("StartMenu", nil)
      return
    end
    MemoryLibrary:CarryFeature("Enable_Jetstriker_Echo_Farm")
    MemoryLibrary:Set("StartMenu", true)
    Maid.JetstrikerFarm = task.spawn(function()
      repeat
        task.wait()
      until NonomyLibrary:ReturnFeatures()["Echo_Travel_Speed"]
      local _o9348 = NonomyLibrary:ReturnFeatures()
      local _o9349, _o9350, _o9351 = _o9348["Echo_Travel_Speed"]:GetValue(), _o9348["Echo_Ignore_Guild"].State, DeepwokenLibrary.PlaceIds
      if DeepwokenLibrary:IsInCharacterCreator() then
        DeepwokenLibrary:FinishCharacterCreation({Weapon = "Battleaxe", KeepAttribute = "Agility", Boon = "Autodidact", Spawn = "Minityrsa", Modifiers = {["Destined"] = true, ["One Bit"] = true, ["Ironwoken"] = true, ["High Velocity"] = true, ["Loose Change"] = true, ["Dealbreaker"] = true, ["Slowburn"] = true, ["Dissonant"] = true, ["Deep Champion"] = true, ["Crestfallen"] = true, ["Fragile Heart"] = true}})
        return
      end
      if game.PlaceId == _o9351.EtreanLuminant or game.PlaceId == _o9351.EasternLuminant then
        for _o9352, _o9353 in pairs({Enable_No_Burning = true, Enable_Fall_Damage_Change = true}) do
          if _o9348[_o9352] and _o9348[_o9352].State ~= _o9353 then
            _o9348[_o9352]:UpdateState(_o9353, true)
          end
        end
        if DeepwokenLibrary:GetStat("Agility") >= 50 then
          Maid.JetstrikerWatch = task.spawn(function()
            while NonomyLibrary:ReturnFeatures()["Enable_Jetstriker_Echo_Farm"].State do
              local _o9354 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
              if _o9354 and DeepwokenLibrary:PlayersNear(_o9354.Position, _o9348["Echo_Player_Range"]:GetValue(), _o9350) then
                DeepwokenLibrary:HopThroughMenu("DataSlot")
              end
              task.wait(0.20000000000000001)
            end
          end)
          DeepwokenLibrary:MoveTo(CFrame.new(-1811.3659700000001, 628.69268799999998, -7232.3017600000003), _o9349)
          local _o9355 = Services.Workspace.NPCs:FindFirstChild("Alirian")
          if _o9355 and (_o9355:GetPivot().Position - Utility:GetHumanoidRootPart().Position).Magnitude > 10 then
            DeepwokenLibrary:HopThroughMenu("DataSlot")
          end
          DeepwokenLibrary:OpenDialogue(nil, 15)
          task.wait(0.29999999999999999)
          DeepwokenLibrary:SendDialogueSequence(DeepwokenLibrary.Dialogues.Jetstriker, 0.5)
          DeepwokenLibrary:MoveTo(CFrame.new(-1138.6487999999999, 707.83386199999995, -7203.1118200000001), _o9349)
          DeepwokenLibrary:OpenDialogue(nil, 15)
          DeepwokenLibrary:SendDialogueSequence(DeepwokenLibrary.Dialogues.JetstrikerOath, 0.5)
          Utility:KillMaidInstance("JetstrikerWatch")
        end
        DeepwokenLibrary:EnterDepthsPit(2.5)
      elseif game.PlaceId == _o9351.Depths then
        if _o9348["Enable_Fall_Damage_Change"] and _o9348["Enable_Fall_Damage_Change"].State then
          _o9348["Enable_Fall_Damage_Change"]:UpdateState(false, true)
        end
        if DeepwokenLibrary:DieInDepths(30) then
          task.wait(5)
          DeepwokenLibrary:ReachSelfNpc(120, _o9350, 30)
          DeepwokenLibrary:CompleteAfterlife(30)
        end
      elseif game.PlaceId == _o9351.TrialOfOne and Services.Workspace:FindFirstChild("One") then
        local _o9356, _o9357 = Services.Workspace.One, false
        for _o9358, _o9359 in pairs({Enable_No_Burning = true, Enable_Fall_Damage_Change = true}) do
          if _o9348[_o9358] and _o9348[_o9358].State ~= _o9359 then
            _o9348[_o9358]:UpdateState(_o9359, true)
          end
        end
        Maid.JetstrikerCampfire = task.spawn(function()
          local _o9360 = DeepwokenLibrary:GetRequest("IncreaseAttribute")
          while NonomyLibrary:ReturnFeatures()["Enable_Jetstriker_Echo_Farm"].State do
            if DeepwokenLibrary:GetStat("Agility") >= 50 then
              DeepwokenLibrary:KillSelf()
              repeat
                task.wait()
              until DeepwokenLibrary:IsKillScreenOpen()
              DeepwokenLibrary:ConfirmKillScreen()
              DeepwokenLibrary:ChooseDeathOption(6)
              return
            end
            if not _o9357 and _o9360 and Utility:GetUserInterface():FindFirstChild("RestGui") and Utility:GetUserInterface().RestGui.Enabled then
              _o9360:InvokeServer("Agility", true, true)
            end
            task.wait(0.050000000000000003)
          end
        end)
        DeepwokenLibrary:EquipTool(DeepwokenLibrary:GetWeapon())
        DeepwokenLibrary:TouchPart(_o9356:FindFirstChild("OneStartTrigger"), Utility:GetCharacter():FindFirstChild("Head"))
        repeat
          DeepwokenLibrary:TouchPart(_o9356:FindFirstChild("OneTrigger"), Utility:GetCharacter():FindFirstChild("Head"))
          task.wait(0.29999999999999999)
        until DeepwokenLibrary:FindMob("nomad") or DeepwokenLibrary:FindMob("Megalodaunt")
        for _o9361, _o9362 in ipairs({{"Megalodaunt", "Back", CFrame.new(0, -16, 8)}, {"Golem", "Hit", CFrame.new(0, 0, 6)}}) do
          repeat
            task.wait(0.20000000000000001)
          until DeepwokenLibrary:FindMob(_o9362[1])
          _o9357 = true
          DeepwokenLibrary:FightMob(DeepwokenLibrary:FindMob(_o9362[1]), _o9362[2], _o9362[3], _o9349, 300)
          _o9357 = false
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o9346]:Divider()
  Sections[_o9346]:Toggle({Name = "Enable Ministry Note Farm", KeybindEnabled = false, Default = false, Callback = function(_o9363)
    if not _o9363 then
      Utility:KillMaidInstance("MinistryFarm")
      MemoryLibrary:DropFeature("Enable_Ministry_Note_Farm")
      MemoryLibrary:Set("StartMenu", nil)
      return
    end
    MemoryLibrary:CarryFeature("Enable_Ministry_Note_Farm")
    MemoryLibrary:Set("StartMenu", true)
    Maid.MinistryFarm = task.spawn(function()
      repeat
        task.wait()
      until NonomyLibrary:ReturnFeatures()["Echo_Travel_Speed"]
      local _o9364 = NonomyLibrary:ReturnFeatures()
      local _o9365, _o9366, _o9367 = _o9364["Echo_Travel_Speed"]:GetValue(), _o9364["Echo_Ignore_Guild"].State, DeepwokenLibrary.PlaceIds
      if DeepwokenLibrary:IsInCharacterCreator() then
        DeepwokenLibrary:FinishCharacterCreation({KeepAttribute = "Agility", Spawn = "Minityrsa"})
      elseif game.PlaceId == _o9367.EasternLuminant then
        DeepwokenLibrary:EnterDepthsPit(2.5)
      elseif game.PlaceId == _o9367.EtreanLuminant then
        for _o9368, _o9369 in pairs({Enable_Noclip = true, Enable_Fly = true, Enable_Staff_Watch = true, Enable_Fall_Damage_Change = false, Enable_No_Hazard_Damage = false}) do
          if _o9364[_o9368] and _o9364[_o9368].State ~= _o9369 then
            _o9364[_o9368]:UpdateState(_o9369, true)
          end
        end
        if (DeepwokenLibrary:GetCurrency("Notes") or 0) > 0 then
          local _o9370 = DeepwokenLibrary:FindFreeGuildSpot(DeepwokenLibrary.EtreanGuildSpots, 400, _o9366)
          if _o9370 then
            DeepwokenLibrary:MoveTo(_o9370, _o9365)
          end
          DeepwokenLibrary:UseChimeOfDwelling()
          if not DeepwokenLibrary:EnterGuild(30) then
            return
          end
          if not DeepwokenLibrary:FindGuildNpc("Banker") and not DeepwokenLibrary:FindGuildNpc("Treasurer") then
            Utility:GetPlayer():Kick("Your guild needs a Banker or Treasurer for the note farm.")
            return
          end
          if _o9364["Bank_Deposit"].State then
            DeepwokenLibrary:DepositNotes("Banker", DeepwokenLibrary.Dialogues.Banker, {"[End Dialogue]"})
          end
          DeepwokenLibrary:DepositNotes("Treasurer", DeepwokenLibrary.Dialogues.Treasurer)
          MemoryLibrary:Set("Wiping", true)
          DeepwokenLibrary:HopThroughMenu("DataSlot")
        end
        DeepwokenLibrary:EnterDepthsPit(2.5)
      elseif game.PlaceId == _o9367.TrialOfOne then
        DeepwokenLibrary:KillSelf()
        repeat
          task.wait()
        until DeepwokenLibrary:IsKillScreenOpen()
        DeepwokenLibrary:ConfirmKillScreen()
      elseif game.PlaceId == _o9367.Depths then
        if DeepwokenLibrary:DieInDepths(30) then
          task.wait(5)
          local _o9371 = Services.Workspace.NPCs:FindFirstChild("Self")
          if _o9371 and DeepwokenLibrary:PlayersNear(_o9371:GetPivot().Position, 120, _o9366) then
            DeepwokenLibrary:HopThroughMenu("DepthsWipeSafeDataSlot")
          end
          Utility:GetCharacter():PivotTo(DeepwokenLibrary.AfterlifeSpawn)
          DeepwokenLibrary:CompleteAfterlife(30)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o9346]:CheckBox({Name = "Bank Deposit", Default = true, Callback = function(_o9372)
  end}, "WriteHere")
  Sections[_o9346]:Divider()
  Sections[_o9346]:Toggle({Name = "Enable Maestro Farm", KeybindEnabled = false, Default = false, Callback = function(_o9373)
    if not _o9373 then
      Utility:KillMaidInstance("MaestroFarm")
      Utility:KillMaidInstance("MaestroHold")
      MemoryLibrary:DropFeature("Enable_Maestro_Farm")
      MemoryLibrary:Set("StartMenu", nil)
      return
    end
    MemoryLibrary:CarryFeature("Enable_Maestro_Farm")
    MemoryLibrary:Set("StartMenu", true)
    Maid.MaestroFarm = task.spawn(function()
      repeat
        task.wait()
      until NonomyLibrary:ReturnFeatures()["Echo_Travel_Speed"]
      local _o9374, _o9375 = NonomyLibrary:ReturnFeatures(), Services.Workspace.Live:FindFirstChild(".evengarde1")
      if game.PlaceId == DeepwokenLibrary.PlaceIds.EtreanLuminant and not _o9375 then
        local _o9376, _o9377 = Services.Workspace.NPCs:FindFirstChild("Maestro Evengarde Rest"), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if not _o9376 or not _o9377 or (_o9376:GetPivot().Position - _o9377.Position).Magnitude > 10 then
          Utility:Notify(false, "Stand beside Maestro Evengarde before starting the farm.")
          _o9374["Enable_Maestro_Farm"]:UpdateState(false, true)
          return
        end
        Utility:GetHumanoid():MoveTo((_o9376:GetPivot() * CFrame.new(math.random(-5, 5), 0, -3)).Position)
        DeepwokenLibrary:OpenDialogue(_o9376:FindFirstChildWhichIsA("ProximityPrompt", true), 15)
        task.wait()
        Utility:SendKey("One", 0.10000000000000001)
        return
      end
      if not _o9375 then
        return
      end
      for _o9378, _o9379 in pairs({Enable_Auto_Open_Chest = true, Auto_Close_Chest = true, Enable_Auto_Loot = true, Enable_No_Burning = true, Enable_Fall_Damage_Change = true, Enable_No_Hazard_Damage = true, Enable_Stun_Change = true, Enable_Noclip = true}) do
        if _o9374[_o9378] and _o9374[_o9378].State ~= _o9379 then
          _o9374[_o9378]:UpdateState(_o9379, true)
        end
      end
      Maid.MaestroHold = Services.RunService.Heartbeat:Connect(function()
        local _o9380, _o9381 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), DeepwokenLibrary:AttachCFrame(_o9375, CFrame.new(0, -2.5, 3.6000000000000001), 769, 850)
        if _o9380 and _o9381 then
          _o9380.CFrame = _o9381
          _o9380.AssemblyLinearVelocity = Vector3.new(0, -250, 0)
        end
      end)
      repeat
        DeepwokenLibrary:OpenDialogue(_o9375:FindFirstChild("InteractPrompt"), 5)
        repeat
          DeepwokenLibrary:SendDialogue({choice = "Let's begin."})
          task.wait(0.5)
        until not DeepwokenLibrary:IsDialogueOpen()
        task.wait()
      until not _o9375:FindFirstChild("InteractPrompt")
      DeepwokenLibrary:EquipTool(DeepwokenLibrary:GetWeapon())
      repeat
        DeepwokenLibrary:SwingM1()
        task.wait(_o9374["Maestro_Swing_Interval"]:GetValue())
      until not _o9375.Parent
      Utility:KillMaidInstance("MaestroHold")
      task.wait(1)
      for _o9382, _o9383 in ipairs(DeepwokenLibrary:GetChests()) do
        DeepwokenLibrary:TweenTo(_o9383:GetPivot())
        Utility:GetUserInterface():WaitForChild("ChoicePrompt", 5)
        repeat
          task.wait()
        until not Utility:GetUserInterface():FindFirstChild("ChoicePrompt")
      end
      local _o9384 = Services.Workspace:FindFirstChild("DungeonExit")
      if _o9384 then
        DeepwokenLibrary:TweenTo(_o9384.CFrame, 125)
      end
    end)
  end}, "WriteHere")
  Sections[_o9346]:Slider({Name = "Maestro Swing Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, Default = 0.10000000000000001, Callback = function(_o9385)
  end}, "WriteHere")
  Sections[_o9346]:SubLabel({Text = "Echo and note farms wipe your current character."})
  Sections[_o9346]:Divider()
  Sections[_o9346]:CheckBox({Name = "Ignore Guild Members", Default = false, Callback = function(_o9386)
  end}, "Echo_Ignore_Guild")
  Sections[_o9346]:Slider({Name = "Player Check Range", DisplayMethod = "Round", Minimum = 50, Maximum = 1000, Default = 250, Callback = function(_o9387)
  end}, "Echo_Player_Range")
  Sections[_o9346]:Slider({Name = "Travel Speed", DisplayMethod = "Round", Minimum = 50, Maximum = 250, Default = 125, Callback = function(_o9388)
  end}, "Echo_Travel_Speed")
end
_o8389["Games/Deepwoken/Features/Game Teleports.lua"] = function(...)
  local _o9389 = "Game Teleports"
  Sections[_o9389]:Button({Name = "Teleport To Realm", KeybindEnabled = true, Callback = function()
    local _o9390 = NonomyLibrary:ReturnFeatures()["Teleport_Realm"]:GetSelected()
    local _o9391 = typeof(_o9390) == "string" and DeepwokenLibrary:GetRealmPosition(_o9390)
    if not _o9391 then
      Utility:Notify(false, "There's no " .. tostring(_o9390) .. " position for this map.")
      return
    end
    Maid.RealmTeleport = task.spawn(function()
      DeepwokenLibrary:RequestStream(_o9391, 1000)
      DeepwokenLibrary:VoidCharacter()
      local _o9392 = Utility:GetPlayer().CharacterAdded:Wait():WaitForChild("HumanoidRootPart")
      while _o9392.Parent do
        _o9392.CFrame = CFrame.new(_o9391)
        _o9392.AssemblyLinearVelocity = Vector3.zero
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o9389]:Dropdown({Name = "Teleport Realm", Search = false, Multi = false, Required = true, Options = DeepwokenLibrary.RealmNames, Default = 1, Callback = function(_o9393)
  end}, "WriteHere")
  Sections[_o9389]:Divider()
  Sections[_o9389]:Button({Name = "Teleport To Area", KeybindEnabled = true, Callback = function()
    local _o9394 = NonomyLibrary:ReturnFeatures()["Teleport_Area"]:GetSelected()
    local _o9395 = typeof(_o9394) == "string" and DeepwokenLibrary:GetAreaPosition(_o9394)
    if not _o9395 then
      return
    end
    task.spawn(function()
      DeepwokenLibrary:VoidCharacter()
      local _o9396 = Utility:GetPlayer().CharacterAdded:Wait()
      local _o9397, _o9398 = _o9396:WaitForChild("HumanoidRootPart", 10), os.clock()
      while _o9397 and _o9397.Parent and os.clock() - _o9398 < 5 do
        DeepwokenLibrary:RequestStream(_o9395, 500)
        _o9396:PivotTo(CFrame.new(_o9395.X, DeepwokenLibrary:GetGroundHeight(_o9395), _o9395.Z))
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o9389]:Dropdown({Name = "Teleport Area", Search = true, Multi = false, Required = true, Options = DeepwokenLibrary:GetAreaNames(), Default = 1, Callback = function(_o9399)
  end}, "WriteHere")
  Sections[_o9389]:Divider()
  Sections[_o9389]:Button({Name = "Teleport To Mod Office", KeybindEnabled = true, Callback = function()
    if not Services.Lighting:FindFirstChild("FragmentSky") then
      Utility:Notify(false, "You must be wiped and inside the Fragments of Self to reach the Mod Office.")
      return
    end
    local _o9400 = Utility:GetCharacterTimeout()
    if _o9400 then
      _o9400:PivotTo(DeepwokenLibrary.ModOfficePosition)
      task.spawn(DeepwokenLibrary.OpenModOffice, DeepwokenLibrary)
    end
  end}, "WriteHere")
  Sections[_o9389]:Button({Name = "Teleport To Ground", KeybindEnabled = true, Callback = function()
    DeepwokenLibrary:TeleportToGround()
  end}, "WriteHere")
  Sections[_o9389]:Button({Name = "Teleport To Objective", KeybindEnabled = true, Callback = function()
    local _o9401, _o9402 = DeepwokenLibrary:GetClosestObjective()
    if not _o9401 then
      Utility:Notify(false, "You don't have a tracked objective.")
      return
    end
    Utility:Notify(false, "Travelling to " .. tostring(_o9402 or "your objective") .. ".")
    task.spawn(DeepwokenLibrary.MoveTo, DeepwokenLibrary, CFrame.new(_o9401 + Vector3.new(0, 3, 0)), NonomyLibrary:ReturnFeatures()["Objective_Travel_Speed"]:GetValue())
  end}, "WriteHere")
  Sections[_o9389]:Slider({Name = "Objective Travel Speed", DisplayMethod = "Round", Minimum = 50, Maximum = 250, Default = 125, Callback = function(_o9403)
  end}, "WriteHere")
  Sections[_o9389]:Divider()
  Sections[_o9389]:Button({Name = "Instant Log", KeybindEnabled = true, Callback = function()
    task.spawn(DeepwokenLibrary.ReturnToMenu, DeepwokenLibrary)
  end}, "WriteHere")
  Sections[_o9389]:Button({Name = "Hop Through Menu", KeybindEnabled = true, Callback = function()
    task.spawn(function()
      DeepwokenLibrary:ReturnToMenu()
      DeepwokenLibrary:HopThroughMenu("DataSlot", "Instantly Logged, Teleporting to Menu...")
    end)
  end}, "WriteHere")
  Sections[_o9389]:Divider()
  Sections[_o9389]:Toggle({Name = "Enable Depths Escape", KeybindEnabled = true, Default = false, Callback = function(_o9404)
    if not _o9404 then
      Utility:KillMaidInstance("DepthsEscape")
      MemoryLibrary:DropFeature("Enable_Depths_Escape")
      return
    end
    if game.PlaceId ~= DeepwokenLibrary.PlaceIds.Depths then
      if MemoryLibrary:GetFeature("Enable_Depths_Escape") then
        return
      end
      Utility:Notify(false, "Start Depths Escape inside the Depths.")
      NonomyLibrary:ReturnFeatures()["Enable_Depths_Escape"]:UpdateState(false, true)
      return
    end
    Maid.DepthsEscape = task.spawn(function()
      repeat
        task.wait()
      until NonomyLibrary:ReturnFeatures()["Escape_Player_Range"] and NonomyLibrary:ReturnFeatures()["Escape_Travel_Speed"] and Utility:GetCharacterTimeout()
      local _o9405 = NonomyLibrary:ReturnFeatures()
      local _o9406, _o9407, _o9408 = _o9405["Escape_Travel_Speed"]:GetValue(), DeepwokenLibrary.DepthsElevatorPosition, os.clock()
      MemoryLibrary:CarryFeature("Enable_Depths_Escape")
      for _o9409, _o9410 in pairs({Enable_Noclip = true, Enable_Fall_Damage_Change = true}) do
        if _o9405[_o9409] and _o9405[_o9409].State ~= _o9410 then
          _o9405[_o9409]:UpdateState(_o9410, true)
        end
      end
      local function _o9411(_o9412, _o9413)
        local _o9414 = os.clock() + _o9412
        repeat
          local _o9415 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
          if _o9415 then
            DeepwokenLibrary:HoldAt(_o9415, DeepwokenLibrary.DepthsHidePosition)
          end
          task.wait()
        until os.clock() >= _o9414 or _o9413 and _o9413()
      end
      DeepwokenLibrary:RequestStream(_o9407.Position, 300)
      _o9411(10, function()
        return not DeepwokenLibrary:IsAreaOccupied(_o9407.Position, _o9405["Escape_Player_Range"]:GetValue(), 150) and os.clock() - _o9408 > 1
      end)
      if DeepwokenLibrary:IsAreaOccupied(_o9407.Position, _o9405["Escape_Player_Range"]:GetValue(), 150) then
        DeepwokenLibrary:ReturnToMenu()
        DeepwokenLibrary:HopThroughMenu("DataSlot", "Someone is near the Depths elevator, hopping...")
        return
      end
      _o9411(DeepwokenLibrary.DepthsStreamTimeout, function()
        local _o9416 = DeepwokenLibrary:GetDepthsElevator()
        return _o9416 and _o9416:FindFirstChild("Platform") and _o9416:FindFirstChild("Switch")
      end)
      local _o9417 = DeepwokenLibrary:GetDepthsElevator()
      if _o9417 then
        DeepwokenLibrary:MoveTo(_o9417.Switch:GetPivot(), _o9406)
      end
      if not _o9417 then
        Utility:Notify(false, "Couldn't find the Depths elevator.")
        _o9405["Enable_Depths_Escape"]:UpdateState(false, true)
        return
      end
      local _o9418 = os.clock()
      while _o9417.Platform.CFrame.Y < DeepwokenLibrary.DepthsElevatorReadyHeight and os.clock() - _o9418 < DeepwokenLibrary.DepthsRideTimeout do
        DeepwokenLibrary:MoveTo(_o9417.Switch:GetPivot(), _o9406)
        DeepwokenLibrary:PullElevatorSwitch(_o9417)
        task.wait(0.10000000000000001)
      end
      local _o9419 = os.clock()
      repeat
        local _o9420 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o9420 and (DeepwokenLibrary:IsInCathedral() or (_o9420.Position - _o9417.Platform.Position).Magnitude > 50) then
          break
        end
        if _o9420 then
          _o9420.CFrame = _o9417.Platform.CFrame + Vector3.new(0, 2.3999999999999999, 0)
        end
        task.wait()
      until _o9417.Platform.CFrame.Y > DeepwokenLibrary.DepthsElevatorTopHeight or os.clock() - _o9419 > DeepwokenLibrary.DepthsRideTimeout
      MemoryLibrary:DropFeature("Enable_Depths_Escape")
      task.wait(5)
      if DeepwokenLibrary:IsInCathedral() then
        _o9405["Enable_Depths_Escape"]:UpdateState(false, true)
        return
      end
      local _o9421, _o9422 = nil, os.clock()
      repeat
        _o9421 = DeepwokenLibrary:GetDepthsGuardian(400)
        task.wait(0.5)
      until _o9421 or os.clock() - _o9422 > DeepwokenLibrary.DepthsRideTimeout
      if not _o9421 then
        _o9405["Enable_Depths_Escape"]:UpdateState(false, true)
        return
      end
      DeepwokenLibrary:EquipTool(DeepwokenLibrary:GetWeapon())
      DeepwokenLibrary:TweenTo(_o9421.HumanoidRootPart.CFrame, _o9406)
      while _o9421.Parent and _o9421:FindFirstChild("HumanoidRootPart") and not DeepwokenLibrary:IsGripped(_o9421) do
        local _o9423 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o9423 then
          DeepwokenLibrary:SwingM1()
          _o9423.AssemblyLinearVelocity = Vector3.new(50, 100, 50)
          _o9423.CFrame = _o9421.HumanoidRootPart.CFrame * CFrame.new(0, 0, 1)
        end
        task.wait()
      end
      for _o9424 = 1, 2 do
        task.wait(2)
        local _o9425 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if not _o9425 or not _o9421.Parent or not DeepwokenLibrary:IsGripped(_o9421) then
          break
        end
        _o9425.CFrame = _o9421.HumanoidRootPart.CFrame
        task.wait(1)
        DeepwokenLibrary:Execute()
        task.wait(6)
      end
      _o9405["Enable_Depths_Escape"]:UpdateState(false, true)
    end)
  end}, "WriteHere")
  Sections[_o9389]:Slider({Name = "Escape Player Range", DisplayMethod = "Round", Minimum = 100, Maximum = 1000, Default = 600, Callback = function(_o9426)
  end}, "WriteHere")
  Sections[_o9389]:Slider({Name = "Escape Travel Speed", DisplayMethod = "Round", Minimum = 50, Maximum = 250, Default = 125, Callback = function(_o9427)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Gear Stat Loot.lua"] = function(...)
  local _o9428 = "Gear Stat Loot"
  Sections[_o9428]:CheckBox({Name = "Loot Weapons", Default = false, Callback = function(_o9429)
  end}, "Stat_Loot_Weapon")
  Sections[_o9428]:CheckBox({Name = "Strict Weapon Check", Default = false, Callback = function(_o9430)
  end}, "Stat_Loot_Weapon_Precise")
  Sections[_o9428]:Slider({Name = "Weapon Penetration", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Weapons.Penetration, Default = 0, Callback = function(_o9431)
  end}, "Stat_Loot_Weapon_Pen_Value")
  Sections[_o9428]:Slider({Name = "Weapon Weight", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Weapons.Weight, Default = 0, Callback = function(_o9432)
  end}, "Stat_Loot_Weapon_Weight_Value")
  Sections[_o9428]:Slider({Name = "Weapon Damage", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Weapons.Damage, Default = 0, Callback = function(_o9433)
  end}, "Stat_Loot_Weapon_Damage_Value")
  Sections[_o9428]:Divider()
  Sections[_o9428]:CheckBox({Name = "Loot Headwear", Default = false, Callback = function(_o9434)
  end}, "Stat_Loot_Headwear")
  Sections[_o9428]:CheckBox({Name = "Strict Headwear Check", Default = false, Callback = function(_o9435)
  end}, "Stat_Loot_Headwear_Precise")
  Sections[_o9428]:Slider({Name = "Headwear Health", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Headwear.Health, Default = 0, Callback = function(_o9436)
  end}, "Stat_Loot_Headwear_Health_Value")
  Sections[_o9428]:Slider({Name = "Headwear Ether", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Headwear.Ether, Default = 0, Callback = function(_o9437)
  end}, "Stat_Loot_Headwear_Ether_Value")
  Sections[_o9428]:Slider({Name = "Headwear Monster Damage", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Headwear.MonsterDmg, Default = 0, Callback = function(_o9438)
  end}, "Stat_Loot_Headwear_MonsterDmg_Value")
  Sections[_o9428]:Slider({Name = "Headwear Physical Armor", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Headwear.PhyArmor, Default = 0, Callback = function(_o9439)
  end}, "Stat_Loot_Headwear_PhyArmor_Value")
  Sections[_o9428]:Slider({Name = "Headwear Elemental Armor", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Headwear.EleArmor, Default = 0, Callback = function(_o9440)
  end}, "Stat_Loot_Headwear_EleArmor_Value")
  Sections[_o9428]:Slider({Name = "Headwear Monster Armor", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Headwear.MonsterArmor, Default = 0, Callback = function(_o9441)
  end}, "Stat_Loot_Headwear_MonsterArmor_Value")
  Sections[_o9428]:Divider()
  Sections[_o9428]:CheckBox({Name = "Loot Arms", Default = false, Callback = function(_o9442)
  end}, "Stat_Loot_Arms")
  Sections[_o9428]:CheckBox({Name = "Strict Arms Check", Default = false, Callback = function(_o9443)
  end}, "Stat_Loot_Arms_Precise")
  Sections[_o9428]:Slider({Name = "Arms Health", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Arms.Health, Default = 0, Callback = function(_o9444)
  end}, "Stat_Loot_Arms_Health_Value")
  Sections[_o9428]:Slider({Name = "Arms Ether", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Arms.Ether, Default = 0, Callback = function(_o9445)
  end}, "Stat_Loot_Arms_Ether_Value")
  Sections[_o9428]:Slider({Name = "Arms Monster Damage", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Arms.MonsterDmg, Default = 0, Callback = function(_o9446)
  end}, "Stat_Loot_Arms_MonsterDmg_Value")
  Sections[_o9428]:Slider({Name = "Arms Physical Armor", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Arms.PhyArmor, Default = 0, Callback = function(_o9447)
  end}, "Stat_Loot_Arms_PhyArmor_Value")
  Sections[_o9428]:Slider({Name = "Arms Elemental Armor", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Arms.EleArmor, Default = 0, Callback = function(_o9448)
  end}, "Stat_Loot_Arms_EleArmor_Value")
  Sections[_o9428]:Slider({Name = "Arms Monster Armor", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Arms.MonsterArmor, Default = 0, Callback = function(_o9449)
  end}, "Stat_Loot_Arms_MonsterArmor_Value")
  Sections[_o9428]:Divider()
  Sections[_o9428]:CheckBox({Name = "Loot Legs", Default = false, Callback = function(_o9450)
  end}, "Stat_Loot_Legs")
  Sections[_o9428]:CheckBox({Name = "Strict Legs Check", Default = false, Callback = function(_o9451)
  end}, "Stat_Loot_Legs_Precise")
  Sections[_o9428]:Slider({Name = "Legs Health", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Legs.Health, Default = 0, Callback = function(_o9452)
  end}, "Stat_Loot_Legs_Health_Value")
  Sections[_o9428]:Slider({Name = "Legs Ether", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Legs.Ether, Default = 0, Callback = function(_o9453)
  end}, "Stat_Loot_Legs_Ether_Value")
  Sections[_o9428]:Slider({Name = "Legs Monster Damage", DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.StatMaximums.Legs.MonsterDmg, Default = 0, Callback = function(_o9454)
  end}, "Stat_Loot_Legs_MonsterDmg_Value")
end
_o8389["Games/Deepwoken/Features/Hazard Protection.lua"] = function(...)
  local _o9455 = "Hazard Protection"
  Sections[_o9455]:Toggle({Name = "Enable Fall Damage Change", KeybindEnabled = true, Default = false, Callback = function(_o9456)
    if not _o9456 then
      Utility:KillMaidInstance("FallDamageChange")
      Utility:KillMaidInstance("FallDamageRestore")
      return
    end
    Utility:KillMaidInstance("FallDamageRestore")
    local _o9457, _o9458, _o9459, _o9460, _o9461 = 0
    local _o9462, _o9463, _o9464 = 0
    Maid.FallDamageRestore = function()
      if _o9458 and debug.getupvalue(_o9458, _o9460) > 1 then
        debug.setupvalue(_o9458, _o9460, _o9463 or 1)
      end
    end
    Maid.FallDamageChange = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Fall_Damage_Change"].State do
        local _o9465, _o9466 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o9466 and _o9466 ~= _o9461 and os.clock() >= _o9457 then
          local _o9467 = DeepwokenLibrary:FindRootClosure({Name = "fall"}, _o9466)
          _o9457 = os.clock() + 1
          _o9459 = _o9467 and DeepwokenLibrary:FindUpvalue(_o9467, "boolean")
          _o9460 = _o9467 and DeepwokenLibrary:FindUpvalue(_o9467, "number")
          _o9458 = _o9459 and _o9460 and _o9467 or nil
          _o9461 = _o9458 and _o9466
          _o9463, _o9462, _o9464 = nil, 0, nil
        end
        if _o9458 and _o9461 == _o9466 then
          local _o9468 = debug.getupvalue(_o9458, _o9460)
          if _o9465["Fall_Damage_Type"]:IsSelected("No Fall Damage") then
            debug.setupvalue(_o9458, _o9460, math.huge)
          elseif debug.getupvalue(_o9458, _o9459) then
            local _o9469 = _o9465["Reduced_Fall_Damage_Amount"]:GetValue() / 100
            _o9463 = _o9463 or math.min(_o9468, 1)
            _o9462 = _o9462 + (_o9464 and math.max(_o9464 - _o9461.Position.Y, 0) or 0)
            _o9464 = _o9461.Position.Y
            debug.setupvalue(_o9458, _o9460, _o9469 * _o9462 / 40 + (1 - _o9469) * _o9463)
          else
            if _o9468 > 1 then
              debug.setupvalue(_o9458, _o9460, _o9463 or 1)
            end
            _o9463, _o9462, _o9464 = nil, 0, nil
          end
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o9455]:Slider({Name = "Reduced Fall Damage Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o9470)
  end}, "WriteHere")
  Sections[_o9455]:Dropdown({Name = "Fall Damage Type", Search = false, Multi = false, Required = true, Options = {"No Fall Damage", "Reduced Fall Damage"}, Default = 1, Callback = function(_o9471)
  end}, "WriteHere")
  Sections[_o9455]:Divider()
  Sections[_o9455]:Toggle({Name = "Enable No Burning", KeybindEnabled = true, Default = false, Callback = function(_o9472)
    if not _o9472 then
      Utility:KillMaidInstance("NoBurning")
      return
    end
    Maid.NoBurning = DeepwokenLibrary:TrackEffects(function(_o9473)
      if _o9473.Class == "Burning" then
        DeepwokenLibrary:Slide(NonomyLibrary:ReturnFeatures()["Slide_Duration"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o9455]:Slider({Name = "Slide Duration", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, Default = 0.29999999999999999, Callback = function(_o9474)
  end}, "WriteHere")
  Sections[_o9455]:Divider()
  Sections[_o9455]:Toggle({Name = "Enable No Hazard Damage", KeybindEnabled = true, Default = false, Callback = function(_o9475)
    if not _o9475 then
      Utility:KillMaidInstance("NoHazardDamage")
      Utility:KillMaidInstance("NoKillBricksLoop")
      Utility:KillMaidInstance("NoKillBricks")
      Utility:KillMaidInstance("NoKillBricksLayer")
      Utility:KillMaidInstance("NoKillBricksRestore")
      return
    end
    local _o9476 = Services.ReplicatedStorage.Requests:WaitForChild("AcidCheck")
    Utility:HookNamecall("DeepwokenNoHazardDamage", function(_o9477, _o9478, _o9479)
      if _o9477 ~= _o9476 or _o9478 ~= "FireServer" or checkcaller() or type(_o9479) ~= "table" then
        return false
      end
      return NonomyLibrary:ReturnFeatures()["Hazard_Types"]:GetOptions()[DeepwokenLibrary.HazardNames[_o9479.hitname]] == true, nil
    end)
    Maid.NoHazardDamage = function()
      Utility:HookNamecall("DeepwokenNoHazardDamage", nil)
    end
    Maid.NoKillBricksLoop = task.spawn(function()
      local _o9480 = false
      while NonomyLibrary:ReturnFeatures()["Enable_No_Hazard_Damage"].State do
        local _o9481 = NonomyLibrary:ReturnFeatures()["Hazard_Types"]:GetOptions()["Kill Bricks"] == true
        if _o9481 and not _o9480 then
          local _o9482, _o9483 = {}, {}
          Maid.NoKillBricksRestore = function()
            for _o9484, _o9485 in pairs(_o9482) do
              _o9484.Parent = _o9485
            end
            for _o9486, _o9487 in pairs(_o9483) do
              if _o9486.Parent then
                _o9486.CFrame = _o9487
              end
            end
          end
          for _o9488, _o9489 in ipairs(Services.Workspace:GetChildren()) do
            DeepwokenLibrary:HideKillBrick(_o9489, _o9482, _o9483)
          end
          Maid.NoKillBricks = Services.Workspace.ChildAdded:Connect(function(_o9490)
            DeepwokenLibrary:HideKillBrick(_o9490, _o9482, _o9483)
          end)
          local _o9491 = Services.Workspace:FindFirstChild("Layer2Floor1")
          if _o9491 then
            for _o9492, _o9493 in ipairs(_o9491:GetChildren()) do
              DeepwokenLibrary:HideKillBrick(_o9493, _o9482, _o9483)
            end
            Maid.NoKillBricksLayer = _o9491.ChildAdded:Connect(function(_o9494)
              DeepwokenLibrary:HideKillBrick(_o9494, _o9482, _o9483)
            end)
          end
          _o9480 = true
        elseif not _o9481 and _o9480 then
          Utility:KillMaidInstance("NoKillBricks")
          Utility:KillMaidInstance("NoKillBricksLayer")
          Utility:KillMaidInstance("NoKillBricksRestore")
          _o9480 = false
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o9455]:Dropdown({Name = "Hazard Types", Search = false, Multi = true, Required = false, Options = DeepwokenLibrary.HazardTypes, Default = table.clone(DeepwokenLibrary.HazardTypes), Callback = function(_o9495)
  end}, "WriteHere")
  Sections[_o9455]:Divider()
  Sections[_o9455]:Toggle({Name = "Enable Weather Removal", KeybindEnabled = true, Default = false, Callback = function(_o9496)
    if not _o9496 then
      Utility:KillMaidInstance("WeatherRemoval")
      Utility:KillMaidInstance("WeatherRemovalRestore")
      return
    end
    Utility:KillMaidInstance("WeatherRemovalRestore")
    local _o9497 = {}
    Maid.WeatherRemovalRestore = function()
      for _o9498, _o9499 in pairs(_o9497) do
        if _o9498.Parent then
          _o9498.PlaybackSpeed = _o9499
        end
      end
    end
    Maid.WeatherRemoval = Services.RunService.RenderStepped:Connect(function()
      local _o9500, _o9501 = NonomyLibrary:ReturnFeatures()["Weather_Types"]:GetOptions(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      local _o9502, _o9503 = _o9500["Wind"] and _o9501 and _o9501:FindFirstChild("WindPusher"), Utility:GetUserInterface():FindFirstChild("WorldClient")
      local _o9504 = _o9503 and _o9503:FindFirstChild("Weather") and _o9503.Weather:FindFirstChild("Rain")
      if _o9502 then
        _o9502.Parent = Services.Lighting
      end
      if not _o9504 then
        return
      end
      if _o9500["Rain Noise"] then
        if _o9497[_o9504] == nil and _o9504.PlaybackSpeed > 0 then
          _o9497[_o9504] = _o9504.PlaybackSpeed
        end
        _o9504.PlaybackSpeed = 0
      elseif _o9497[_o9504] then
        _o9504.PlaybackSpeed = _o9497[_o9504]
        _o9497[_o9504] = nil
      end
    end)
  end}, "WriteHere")
  Sections[_o9455]:Dropdown({Name = "Weather Types", Search = false, Multi = true, Required = false, Options = DeepwokenLibrary.WeatherTypes, Default = table.clone(DeepwokenLibrary.WeatherTypes), Callback = function(_o9505)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Identity Masking.lua"] = function(...)
  local _o9506 = "Identity Masking"
  Sections[_o9506]:Toggle({Name = "Enable Hide Identity", KeybindEnabled = true, Default = false, Callback = function(_o9507)
    if not _o9507 then
      Utility:KillMaidInstance("HideIdentity")
      Utility:KillMaidInstance("HideIdentityRestore")
      return
    end
    Utility:KillMaidInstance("HideIdentityRestore")
    local _o9508, _o9509, _o9510, _o9511, _o9512, _o9513, _o9514 = NonomyLibrary:ReturnFeatures(), DeepwokenLibrary.MaskedTextAttribute, {}, {}, {}, {}, {}
    local function _o9515(_o9516)
      local _o9517 = _o9512[_o9516] == _o9516.Text and _o9511[_o9516] or _o9516.Text
      local _o9518 = DeepwokenLibrary:MaskIdentityText(_o9516, _o9517, _o9508["Hide_Level"]:GetSelected(), _o9513)
      _o9511[_o9516] = _o9518 ~= _o9517 and _o9517 or nil
      _o9512[_o9516] = _o9518 ~= _o9517 and _o9518 or nil
      _o9516:SetAttribute(_o9509, _o9511[_o9516])
      if _o9516.Text ~= _o9518 then
        _o9516.Text = _o9518
      end
    end
    local function _o9519(_o9520)
      if _o9510[_o9520] or not (_o9520:IsA("TextLabel") or _o9520:IsA("TextButton")) then
        return
      end
      _o9510[_o9520] = _o9520:GetPropertyChangedSignal("Text"):Connect(function()
        _o9515(_o9520)
      end)
      _o9515(_o9520)
    end
    Maid.HideIdentityRestore = function()
      for _o9521, _o9522 in ipairs(_o9514) do
        _o9522:Disconnect()
      end
      for _o9523, _o9524 in pairs(_o9510) do
        _o9524:Disconnect()
        _o9523:SetAttribute(_o9509, nil)
        if _o9512[_o9523] and _o9523.Text == _o9512[_o9523] then
          _o9523.Text = _o9511[_o9523]
        end
      end
    end
    for _o9525, _o9526 in ipairs(DeepwokenLibrary:GetIdentityRoots()) do
      table.insert(_o9514, _o9526.DescendantAdded:Connect(_o9519))
    end
    table.insert(_o9514, Services.Workspace.DescendantAdded:Connect(_o9519))
    Maid.HideIdentity = task.spawn(function()
      local _o9527
      while _o9508["Enable_Hide_Identity"].State do
        local _o9528, _o9529 = _o9508["Hide_Level"]:GetSelected(), _o9508["Spoof_Name"].State
        local _o9530, _o9531 = _o9529 and _o9508["First_Name"]:GetInput() or "", _o9529 and _o9508["Last_Name"]:GetInput() or ""
        local _o9532, _o9533 = DeepwokenLibrary:GetIdentityReplacements(_o9528, _o9530 ~= "" and _o9530 or nil, _o9531 ~= "" and _o9531 or nil), _o9528
        for _o9534, _o9535 in ipairs(_o9532) do
          _o9533 = _o9533 .. "|" .. _o9535.Name .. "=" .. _o9535.Replacement
        end
        if _o9527 ~= _o9533 then
          _o9527 = _o9533
          table.clear(_o9513)
          table.move(_o9532, 1, #_o9532, 1, _o9513)
          for _o9536, _o9537 in ipairs(DeepwokenLibrary:GetIdentityLabels()) do
            _o9519(_o9537)
          end
          for _o9538 in pairs(_o9510) do
            _o9515(_o9538)
          end
        end
        for _o9539, _o9540 in pairs(_o9510) do
          if not _o9539.Parent then
            _o9540:Disconnect()
            _o9510[_o9539] = nil
            _o9511[_o9539] = nil
            _o9512[_o9539] = nil
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o9506]:CheckBox({Name = "Spoof Name", Default = false, Callback = function(_o9541)
  end}, "WriteHere")
  Sections[_o9506]:Input({Name = "First Name", Placeholder = "Red", AcceptedCharacters = "All", Callback = function(_o9542)
  end}, "WriteHere")
  Sections[_o9506]:Input({Name = "Last Name", Placeholder = "Cevra", AcceptedCharacters = "All", Callback = function(_o9543)
  end}, "WriteHere")
  Sections[_o9506]:Dropdown({Name = "Hide Level", Search = false, Multi = false, Required = true, Options = {"Low", "High", "Extreme"}, Default = 1, Callback = function(_o9544)
  end}, "WriteHere")
  Sections[_o9506]:Divider()
  Sections[_o9506]:Toggle({Name = "Enable Rank Spoof", KeybindEnabled = true, Default = false, Callback = function(_o9545)
    if not _o9545 then
      Utility:KillMaidInstance("RankSpoof")
      Utility:KillMaidInstance("RankSpoofRestore")
      return
    end
    Utility:KillMaidInstance("RankSpoofRestore")
    local _o9546 = Utility:GetPlayer()
    local _o9547, _o9548 = _o9546:GetAttribute("NameAccent"), _o9546:GetAttribute("Title")
    Maid.RankSpoofRestore = function()
      _o9546:SetAttribute("NameAccent", _o9547)
      _o9546:SetAttribute("Title", _o9548)
    end
    Maid.RankSpoof = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Rank_Spoof"].State do
        local _o9549 = NonomyLibrary:ReturnFeatures()
        local _o9550, _o9551 = DeepwokenLibrary:GetNameAccents()[_o9549["Spoofed_Rank"]:GetSelected()], _o9549["Spoofed_Title"]:GetInput() or ""
        if _o9550 and _o9546:GetAttribute("NameAccent") ~= _o9550 then
          _o9546:SetAttribute("NameAccent", _o9550)
        end
        if _o9546:GetAttribute("Title") ~= (_o9551 ~= "" and _o9551 or _o9548) then
          _o9546:SetAttribute("Title", _o9551 ~= "" and _o9551 or _o9548)
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o9506]:Input({Name = "Spoofed Title", Placeholder = "Sovereign of Conflict", AcceptedCharacters = "All", Callback = function(_o9552)
  end}, "WriteHere")
  Sections[_o9506]:Dropdown({Name = "Spoofed Rank", Search = false, Multi = false, Required = true, Options = DeepwokenLibrary:GetNameAccentNames(), Default = 1, Callback = function(_o9553)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Interface.lua"] = function(...)
  local _o9554 = "Interface"
  Sections[_o9554]:Toggle({Name = "Enable Sanity Bar", KeybindEnabled = true, Default = false, Callback = function(_o9555)
    if not _o9555 then
      Utility:KillMaidInstance("SanityBar")
      Utility:KillMaidInstance("SanityBarRestore")
      return
    end
    Utility:KillMaidInstance("SanityBarRestore")
    local _o9556
    Maid.SanityBarRestore = function()
      if _o9556 then
        _o9556:Destroy()
      end
    end
    Maid.SanityBar = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Sanity_Bar"].State do
        if not _o9556 or not _o9556.Parent then
          _o9556 = DeepwokenLibrary:CreateSanityFrame()
        end
        DeepwokenLibrary:UpdateSanityFrame(_o9556)
        task.wait(NonomyLibrary:ReturnFeatures()["Sanity_Update_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o9554]:Slider({Name = "Sanity Update Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.10000000000000001, Callback = function(_o9557)
  end}, "WriteHere")
  Sections[_o9554]:Divider()
  Sections[_o9554]:Toggle({Name = "Enable Mantra Revealer", KeybindEnabled = true, Default = false, Callback = function(_o9558)
    if not _o9558 then
      Utility:KillMaidInstance("MantraRevealer")
      Utility:KillMaidInstance("MantraRevealerGui")
      return
    end
    Maid.MantraRevealer = task.spawn(function()
      local _o9559
      while NonomyLibrary:ReturnFeatures()["Enable_Mantra_Revealer"].State do
        local _o9560 = Utility:GetUserInterface():FindFirstChild("TalentGui")
        if _o9560 and _o9560 ~= _o9559 then
          _o9559 = _o9560
          for _o9561, _o9562 in ipairs(_o9560:GetDescendants()) do
            DeepwokenLibrary:RevealMysteryMantra(_o9562)
          end
          Maid.MantraRevealerGui = _o9560.DescendantAdded:Connect(function(_o9563)
            task.wait()
            DeepwokenLibrary:RevealMysteryMantra(_o9563)
          end)
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o9554]:Toggle({Name = "Enable Leaderboard Spectate", KeybindEnabled = true, Default = false, Callback = function(_o9564)
    if not _o9564 then
      Utility:KillMaidInstance("LeaderboardSpectate")
      Utility:KillMaidInstance("LeaderboardSpectateLoop")
      Utility:KillMaidInstance("LeaderboardSpectateRestore")
      return
    end
    Utility:KillMaidInstance("LeaderboardSpectateRestore")
    local _o9565 = DeepwokenLibrary:GetInterfaceModule()
    if not _o9565 then
      Utility:Notify(false, "Couldn't find the game's player menu.")
      return
    end
    local _o9566, _o9567, _o9568, _o9569, _o9570 = rawget(_o9565, "Dropdown"), _o9565.Dropdown, nil, nil, nil
    local function _o9571(_o9572, _o9573)
      return {id = "NonomySpectate", rich = _o9572 == _o9568 and "Stop Spectating" or "Spectate", func = function()
        if _o9569 then
          _o9569.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
        if _o9572 == _o9568 then
          _o9568 = nil
          _o9569 = nil
          Services.CollectionService:RemoveTag(Utility:GetPlayer(), "ForcedSubject")
          if Utility:GetCharacterTimeout() then
            Utility:GetCamera().CameraSubject = Utility:GetHumanoid()
          end
          return
        end
        _o9568 = _o9572
        _o9569 = _o9573
        _o9569.TextColor3 = Color3.fromRGB(255, 0, 0)
        Services.CollectionService:AddTag(Utility:GetPlayer(), "ForcedSubject")
        if _o9572.Character and not _o9572.Character:FindFirstChild("HumanoidRootPart") then
          Utility:Notify(false, _o9572.Name .. " is at " .. DeepwokenLibrary:GetArea(_o9572.Character) .. ", streaming in...")
        end
      end}
    end
    Maid.LeaderboardSpectateRestore = function()
      _o9565.Dropdown = _o9566
      Services.CollectionService:RemoveTag(Utility:GetPlayer(), "ForcedSubject")
      if _o9569 then
        _o9569.TextColor3 = Color3.fromRGB(255, 255, 255)
      end
      if Utility:GetCharacterTimeout() then
        Utility:GetCamera().CameraSubject = Utility:GetHumanoid()
      end
    end
    _o9565.Dropdown = function(_o9574, _o9575, ...)
      local _o9576, _o9577 = DeepwokenLibrary:GetLeaderboardEntryPlayer(_o9574)
      if _o9576 and _o9576 ~= Utility:GetPlayer() and type(_o9575) == "table" then
        _o9570 = _o9574
        table.insert(_o9575, _o9571(_o9576, _o9577))
      end
      return _o9567(_o9574, _o9575, ...)
    end
    Maid.LeaderboardSpectate = Services.UserInputService.InputEnded:Connect(function(_o9578)
      if _o9578.UserInputType ~= Enum.UserInputType.MouseButton1 then
        return
      end
      local _o9579 = Services.UserInputService:GetMouseLocation() - Services.GuiService:GetGuiInset()
      local _o9580, _o9581, _o9582 = DeepwokenLibrary:GetLeaderboardEntryAt(_o9579)
      if not _o9580 or _o9580 == Utility:GetPlayer() or not DeepwokenLibrary:IsTopmostGuiAt(_o9579, _o9582) then
        return
      end
      _o9570 = nil
      task.delay(0.10000000000000001, function()
        if _o9570 ~= _o9582 and _o9582.Parent then
          _o9567(_o9582, {_o9571(_o9580, _o9581)})
        end
      end)
    end)
    Maid.LeaderboardSpectateLoop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Leaderboard_Spectate"].State do
        local _o9583 = _o9568 and _o9568.Character
        if _o9583 then
          if _o9583:GetAttribute("MapPos") then
            DeepwokenLibrary:RequestStream(_o9583:GetAttribute("MapPos"), 1000)
          end
          Utility:GetCamera().CameraSubject = _o9583
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o9554]:Divider()
  Sections[_o9554]:Toggle({Name = "Enable Chat History", KeybindEnabled = true, Default = false, Callback = function(_o9584)
    if not _o9584 then
      Utility:KillMaidInstance("ChatHistory")
      return
    end
    Utility:KillMaidInstance("ChatHistory")
    local _o9585 = Services.TextChatService:FindFirstChild("ChatWindowConfiguration")
    if not _o9585 then
      return
    end
    local _o9586 = _o9585.Enabled
    Maid.ChatHistory = function()
      _o9585.Enabled = _o9586
    end
    _o9585.Enabled = true
  end}, "WriteHere")
  Sections[_o9554]:Divider()
  Sections[_o9554]:Toggle({Name = "Enable Damage Indicators", KeybindEnabled = true, Default = false, Callback = function(_o9587)
    if not _o9587 then
      Utility:KillMaidInstance("DamageIndicators")
      return
    end
    local _o9588 = setmetatable({}, {__mode = "k"})
    Maid.DamageIndicators = Services.RunService.Heartbeat:Connect(function()
      local _o9589, _o9590 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
      local _o9591 = _o9590 and Utility:GetHumanoidRootPart()
      if not _o9591 then
        return
      end
      for _o9592, _o9593 in ipairs(Services.Workspace.Live:GetChildren()) do
        local _o9594 = false
        repeat
          local _o9595, _o9596 = _o9593:FindFirstChildOfClass("Humanoid"), _o9593:FindFirstChild("HumanoidRootPart")
          if not _o9595 or not _o9596 then
            _o9594 = true
            break
          end
          local _o9597 = _o9588[_o9595]
          _o9588[_o9595] = _o9595.Health
          if not _o9597 or _o9597 - _o9595.Health <= 0 or _o9593 == _o9590 and not _o9589["Include_Self"].State or (_o9596.Position - _o9591.Position).Magnitude > _o9589["Indicator_Range"]:GetValue() then
            _o9594 = true
            break
          end
          DeepwokenLibrary:CreateDamageIndicator(_o9593, _o9597 - _o9595.Health, _o9589["Indicator_Color"].Color, _o9589["Indicator_Duration"]:GetValue())
          _o9594 = true
        until true
        if not _o9594 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o9554]:CheckBox({Name = "Include Self", Default = false, Callback = function(_o9598)
  end}, "WriteHere")
  Sections[_o9554]:Slider({Name = "Indicator Duration", DisplayMethod = "Tenths", Minimum = 0.29999999999999999, Maximum = 3, Default = 1, Callback = function(_o9599)
  end}, "WriteHere")
  Sections[_o9554]:Slider({Name = "Indicator Range", DisplayMethod = "Round", Minimum = 25, Maximum = 1000, Default = 200, Callback = function(_o9600)
  end}, "WriteHere")
  Sections[_o9554]:ColorPicker({Name = "Indicator Color", Default = Color3.fromRGB(255, 80, 80), Callback = function(_o9601)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Mantras.lua"] = function(...)
  local _o9602 = "Mantras"
  Sections[_o9602]:Dropdown({Name = "Wanted Mantras", Search = true, Multi = true, Required = false, Options = DeepwokenLibrary:GetMantraNames(), Default = {}, Callback = function(_o9603)
    local _o9604 = {}
    if DeepwokenLibrary.WritingCards then
      return
    end
    for _o9605, _o9606 in DeepwokenLibrary:AsList(_o9603) do
      for _o9607, _o9608 in DeepwokenLibrary.TalentData.Mantras[_o9606] and DeepwokenLibrary.TalentData.Mantras[_o9606].Stats or {} do
        _o9604[_o9607] = math.max(_o9604[_o9607] or 0, _o9608)
      end
    end
    DeepwokenLibrary:RaiseTargets(NonomyLibrary:ReturnFeatures(), _o9604)
    DeepwokenLibrary:QueueObtainableRefresh(NonomyLibrary:ReturnFeatures())
  end}, "Wanted_Mantras")
  Sections[_o9602]:Divider()
  Sections[_o9602]:Toggle({Name = "Enable Mantra Burning", Default = true, Callback = function(_o9609)
  end}, "Enable_Mantra_Burning")
  Sections[_o9602]:Dropdown({Name = "Burn Mantras", Search = true, Multi = true, Required = false, Options = DeepwokenLibrary:GetMantraNames(), Default = {}, Callback = function(_o9610)
  end}, "Burn_Mantras")
end
_o8389["Games/Deepwoken/Features/Mob Control.lua"] = function(...)
  local _o9611 = "Mob Control"
  Sections[_o9611]:Toggle({Name = "Enable Mob Freeze", KeybindEnabled = true, Default = false, Callback = function(_o9612)
    if not _o9612 then
      Utility:KillMaidInstance("MobFreeze")
      Utility:KillMaidInstance("MobFreezeRestore")
      return
    end
    Utility:KillMaidInstance("MobFreezeRestore")
    DeepwokenLibrary:SetupVoidCollisionGroup()
    local _o9613, _o9614, _o9615 = {}, {}, DeepwokenLibrary:SetPhysicsSleep(false)
    Maid.MobFreezeRestore = function()
      DeepwokenLibrary:SetPhysicsSleep(_o9615)
      for _o9616, _o9617 in ipairs(_o9613) do
        _o9617:Destroy()
      end
      for _o9618 in pairs(_o9614) do
        if _o9618.Parent then
          _o9618.Anchored = false
        end
      end
    end
    Maid.MobFreeze = Services.RunService.Heartbeat:Connect(function()
      if not Utility:GetCharacterTimeout() then
        return
      end
      DeepwokenLibrary:ExpandSimulationRadius()
      for _o9619 in pairs(_o9614) do
        if not _o9619.Parent or not DeepwokenLibrary:HasNetworkOwnership(_o9619) then
          _o9619.Anchored = false
          _o9614[_o9619] = nil
        end
      end
      for _o9620, _o9621 in ipairs(Services.Workspace.Live:GetChildren()) do
        local _o9622 = false
        repeat
          if not DeepwokenLibrary:IsVoidTarget(_o9621, NonomyLibrary:ReturnFeatures()["Exclude_Players"].State) then
            _o9622 = true
            break
          end
          for _o9623, _o9624 in ipairs(_o9621:GetChildren()) do
            local _o9625 = DeepwokenLibrary:CreateRetainer(_o9624)
            if _o9625 then
              table.insert(_o9613, _o9625)
            end
            DeepwokenLibrary:StripMobMovers(_o9624, false)
            if _o9624:IsA("BasePart") and DeepwokenLibrary:HasNetworkOwnership(_o9624) then
              _o9624.Anchored = true
              _o9614[_o9624] = true
            end
          end
          _o9622 = true
        until true
        if not _o9622 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o9611]:Toggle({Name = "Enable Mob Void", KeybindEnabled = true, Default = false, Callback = function(_o9626)
    if not _o9626 then
      Utility:KillMaidInstance("MobVoid")
      Utility:KillMaidInstance("MobVoidRestore")
      return
    end
    Utility:KillMaidInstance("MobVoidRestore")
    DeepwokenLibrary:SetupVoidCollisionGroup()
    local _o9627, _o9628 = {}, DeepwokenLibrary:SetPhysicsSleep(false)
    Maid.MobVoidRestore = function()
      DeepwokenLibrary:SetPhysicsSleep(_o9628)
      for _o9629, _o9630 in ipairs(_o9627) do
        _o9630:Destroy()
      end
    end
    Maid.MobVoid = Services.RunService.Heartbeat:Connect(function()
      local _o9631, _o9632 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if not _o9632 or not DeepwokenLibrary:IsCharacterUnattached() then
        return
      end
      local _o9633
      if _o9631["Overworld_Kill_Credit"].State and (game.PlaceId == DeepwokenLibrary.PlaceIds.EtreanLuminant or game.PlaceId == DeepwokenLibrary.PlaceIds.EasternLuminant) then
        local _o9634 = DeepwokenLibrary:GetClosestWhirlpool(_o9632.Position)
        _o9633 = _o9634 and _o9634:FindFirstChild("Part")
        if _o9634 and not _o9633 then
          DeepwokenLibrary:RequestStream(_o9634:GetPivot().Position, 500)
        end
      end
      DeepwokenLibrary:ExpandSimulationRadius()
      local _o9635, _o9636 = _o9631["Stable_Void"].State, Services.Workspace:FindFirstChild("Layer2Floor1") and Services.Workspace.Layer2Floor1:FindFirstChild("SuperWall")
      for _o9637, _o9638 in ipairs(Services.Workspace.Live:GetChildren()) do
        local _o9639 = false
        repeat
          if not DeepwokenLibrary:IsVoidTarget(_o9638, _o9631["Exclude_Players"].State) then
            _o9639 = true
            break
          end
          local _o9640 = _o9638.Name:find(".avatar", 1, true) ~= nil
          local _o9641, _o9642, _o9643 = _o9640 and Services.Workspace.FallenPartsDestroyHeight - 500 or Services.Workspace.FallenPartsDestroyHeight + 100, _o9640 and Vector3.new(12, 12, 12) or (_o9635 and Vector3.new(0, -9000000, 0) or Vector3.new(0, -12000, 0)), not _o9635 or _o9640 or _o9638.Name:find("chaser", 1, true) ~= nil
          for _o9644, _o9645 in ipairs(_o9638:GetChildren()) do
            local _o9646 = false
            repeat
              if not _o9645:IsA("BasePart") then
                _o9646 = true
                break
              end
              if _o9638.Name:find("boneboy", 1, true) then
                if _o9636 and DeepwokenLibrary:HasNetworkOwnership(_o9645) then
                  DeepwokenLibrary:TouchPart(_o9636, _o9645)
                end
                _o9646 = true
                break
              end
              local _o9647 = DeepwokenLibrary:CreateRetainer(_o9645)
              if _o9647 then
                table.insert(_o9627, _o9647)
              end
              DeepwokenLibrary:StripMobMovers(_o9645, _o9640)
              if not DeepwokenLibrary:HasNetworkOwnership(_o9645) then
                _o9646 = true
                break
              end
              if _o9633 then
                DeepwokenLibrary:TouchPart(_o9633, _o9645)
                _o9645.AssemblyLinearVelocity = Vector3.new(900000, 900000, 900000)
              else
                _o9645.AssemblyLinearVelocity = _o9642
                if _o9643 then
                  _o9645.CFrame = CFrame.new(_o9645.Position.X, _o9641, _o9645.Position.Z)
                end
                pcall(sethiddenproperty, _o9645, "NetworkIsSleeping", false)
              end
              _o9646 = true
            until true
            if not _o9646 then
              break
            end
          end
          _o9639 = true
        until true
        if not _o9639 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o9611]:CheckBox({Name = "Stable Void", Default = false, Callback = function(_o9648)
  end}, "WriteHere")
  Sections[_o9611]:CheckBox({Name = "Exclude Players", Default = true, Callback = function(_o9649)
  end}, "WriteHere")
  Sections[_o9611]:CheckBox({Name = "Overworld Kill Credit", Default = false, Callback = function(_o9650)
  end}, "WriteHere")
  Sections[_o9611]:Divider()
  Sections[_o9611]:Toggle({Name = "Enable AI Breaker", KeybindEnabled = true, Default = false, Callback = function(_o9651)
    if not _o9651 then
      Utility:KillMaidInstance("AIBreakerSend")
      Utility:KillMaidInstance("AIBreakerRestore")
      return
    end
    local _o9652 = Vector3.zero
    Maid.AIBreakerSend = Services.RunService.Heartbeat:Connect(function()
      local _o9653 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      local _o9654 = _o9653 and Utility:GetHumanoid()
      if not _o9654 then
        return
      end
      if NonomyLibrary:ReturnFeatures()["Breaker_Mode"]:IsSelected("Aggressive") then
        _o9652 = _o9653.AssemblyLinearVelocity
        _o9653.AssemblyLinearVelocity = Vector3.new(0, _o9654.Health < 55 and -1000 or -9000000000, 0)
      else
        local _o9655 = _o9654.MoveDirection.Magnitude > 0
        _o9652 = _o9653.AssemblyLinearVelocity * Vector3.new(0, 1, 0) + (_o9655 and _o9654.MoveDirection.Unit * _o9654.WalkSpeed or Vector3.zero)
        _o9653.AssemblyLinearVelocity = _o9653.CFrame.LookVector.Unit * 20 + Vector3.new(0, -50, 0)
      end
    end)
    Maid.AIBreakerRestore = Services.RunService.RenderStepped:Connect(function()
      local _o9656 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if _o9656 then
        _o9656.AssemblyLinearVelocity = _o9652
      end
    end)
  end}, "WriteHere")
  Sections[_o9611]:Dropdown({Name = "Breaker Mode", Search = false, Multi = false, Required = true, Options = {"Aggressive", "Legit"}, Default = 1, Callback = function(_o9657)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Mob Farming.lua"] = function(...)
  local _o9658 = "Mob Farming"
  Sections[_o9658]:Toggle({Name = "Enable Auto Fight Mobs", KeybindEnabled = true, Default = false, Callback = function(_o9659)
    if not _o9659 then
      Utility:KillMaidInstance("AutoFightMobs")
      Utility:KillMaidInstance("AutoFightMobsBoss")
      return
    end
    Maid.AutoFightMobs = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Fight_Mobs"].State do
        local _o9660 = NonomyLibrary:ReturnFeatures()
        local _o9661 = DeepwokenLibrary:FindFarmMob(_o9660["Farm_Range"]:GetValue(), _o9660["Farm_Mobs"]:GetOptions())
        if _o9661 then
          if _o9660["Use_Attunements"].State then
            DeepwokenLibrary:CastAttunements(DeepwokenLibrary:ParseNameList(_o9660["Attunement_Mantras"]:GetInput()))
          end
          local _o9662, _o9663, _o9664, _o9665 = _o9660["Use_Mob_Profiles"].State and DeepwokenLibrary:FindMobProfile(_o9661), _o9660["Farm_Travel_Speed"]:GetValue(), _o9660["Farm_Timeout"]:GetValue(), DeepwokenLibrary:GetFightHeight(_o9661)
          if not _o9662 then
            DeepwokenLibrary:FightMob(_o9661, _o9660["Farm_Mode"]:GetSelected(), CFrame.new(0, _o9660["Farm_Height"]:GetValue(), _o9660["Farm_Distance"]:GetValue()), _o9663, _o9664, _o9665)
          else
            local _o9666 = _o9662.Void and _o9660["Enable_Mob_Void"]
            local _o9667 = _o9666 and _o9666.State
            Maid.AutoFightMobsBoss = Utility:ApplyFeatureSettings(_o9662)
            if _o9666 and not _o9667 then
              _o9666:UpdateState(true, true)
            end
            if not (_o9666 and DeepwokenLibrary:VoidMob(_o9661, _o9662.Offset, TrialInstructions.VoidTimeout, nil, _o9663, _o9665)) then
              DeepwokenLibrary:FightMob(_o9661, _o9662.Mode, _o9662.Offset, _o9663, _o9664, _o9665, nil, _o9662.Punish, _o9662.Rest)
            end
            if _o9666 and not _o9667 then
              _o9666:UpdateState(false, true)
            end
            Utility:KillMaidInstance("AutoFightMobsBoss")
          end
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o9658]:Button({Name = "Refresh Farm Mobs", KeybindEnabled = true, Callback = function()
    local _o9668 = DeepwokenLibrary:GetMobTypeNames()
    NonomyLibrary:ReturnFeatures()["Farm_Mobs"]:ReplaceOptions(_o9668)
    Utility:Notify(false, #_o9668 .. " mob types nearby.")
  end}, "WriteHere")
  Sections[_o9658]:CheckBox({Name = "Use Mob Profiles", Default = true, Callback = function(_o9669)
  end}, "WriteHere")
  Sections[_o9658]:CheckBox({Name = "Use Attunements", Default = false, Callback = function(_o9670)
  end}, "WriteHere")
  Sections[_o9658]:Slider({Name = "Farm Range", DisplayMethod = "Round", Minimum = 25, Maximum = 2000, Default = 300, Callback = function(_o9671)
  end}, "WriteHere")
  Sections[_o9658]:Slider({Name = "Farm Distance", DisplayMethod = "Round", Minimum = -15, Maximum = 15, Default = 5, Callback = function(_o9672)
  end}, "WriteHere")
  Sections[_o9658]:Slider({Name = "Farm Height", DisplayMethod = "Round", Minimum = -20, Maximum = 20, Default = 0, Callback = function(_o9673)
  end}, "WriteHere")
  Sections[_o9658]:Slider({Name = "Farm Travel Speed", DisplayMethod = "Round", Minimum = 25, Maximum = 230, Default = 120, Callback = function(_o9674)
  end}, "WriteHere")
  Sections[_o9658]:Slider({Name = "Farm Timeout", DisplayMethod = "Round", Minimum = 10, Maximum = 600, Default = 120, Callback = function(_o9675)
  end}, "WriteHere")
  Sections[_o9658]:Dropdown({Name = "Farm Mode", Search = false, Multi = false, Required = true, Options = {"Hit", "Back", "Counter"}, Default = 1, Callback = function(_o9676)
  end}, "WriteHere")
  Sections[_o9658]:Dropdown({Name = "Farm Mobs", Search = true, Multi = true, Required = false, Options = DeepwokenLibrary:GetMobTypeNames(), Default = {}, Callback = function(_o9677)
  end}, "WriteHere")
  Sections[_o9658]:Input({Name = "Attunement Mantras", Placeholder = "Flame Grab, Ice Blade", AcceptedCharacters = "All", Callback = function(_o9678)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Oath.lua"] = function(...)
  local _o9679 = "Oath"
  Sections[_o9679]:Dropdown({Name = "Oath", Search = true, Multi = false, Required = false, Options = DeepwokenLibrary:GetOathNames(), Default = {}, Callback = function(_o9680)
  end}, "Progression_Oath")
end
_o8389["Games/Deepwoken/Features/Origin Farms.lua"] = function(...)
  local _o9681 = "Origin Farms"
  Sections[_o9681]:Toggle({Name = "Enable Lone Warrior Farm", KeybindEnabled = false, Default = false, Callback = function(_o9682)
    if not _o9682 then
      Utility:KillMaidInstance("LoneWarriorFarm")
      MemoryLibrary:DropFeature("Enable_Lone_Warrior_Farm")
      MemoryLibrary:Set("StartMenu", nil)
      return
    end
    MemoryLibrary:CarryFeature("Enable_Lone_Warrior_Farm")
    MemoryLibrary:Set("StartMenu", true)
    Maid.LoneWarriorFarm = task.spawn(function()
      repeat
        task.wait()
      until NonomyLibrary:ReturnFeatures()["Origin_Travel_Speed"]
      local _o9683 = NonomyLibrary:ReturnFeatures()
      local _o9684 = _o9683["Origin_Ignore_Guild"].State
      if game.PlaceId == DeepwokenLibrary.PlaceIds.Depths then
        if not DeepwokenLibrary:DieInDepths(30) then
          return
        end
        task.wait(5)
        local _o9685 = Services.Workspace.NPCs:FindFirstChild("Self")
        if _o9685 and DeepwokenLibrary:PlayersNear(_o9685:GetPivot().Position, 120, _o9684) then
          DeepwokenLibrary:HopThroughMenu("DataSlot")
        end
        Utility:GetCharacter():PivotTo(DeepwokenLibrary.AfterlifeSpawn)
        DeepwokenLibrary:CompleteAfterlife(30)
        MemoryLibrary:DropFeature("Enable_Lone_Warrior_Farm")
        _o9683["Enable_Lone_Warrior_Farm"]:UpdateState(false, true)
      elseif DeepwokenLibrary:IsInCharacterCreator() then
        DeepwokenLibrary:FinishCharacterCreation({Weapon = "Battleaxe", Boon = "Autodidact", Spawn = "Minityrsa", Modifiers = {Destined = true}})
      else
        DeepwokenLibrary:EnterDepthsPit(2.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o9681]:Toggle({Name = "Enable Ignition Delver Farm", KeybindEnabled = false, Default = false, Callback = function(_o9686)
    if not _o9686 then
      Utility:KillMaidInstance("IgnitionDelverFarm")
      Utility:KillMaidInstance("IgnitionDelverCampfire")
      MemoryLibrary:DropFeature("Enable_Ignition_Delver_Farm")
      MemoryLibrary:Set("StartMenu", nil)
      return
    end
    MemoryLibrary:CarryFeature("Enable_Ignition_Delver_Farm")
    MemoryLibrary:Set("StartMenu", true)
    Maid.IgnitionDelverFarm = task.spawn(function()
      repeat
        task.wait()
      until NonomyLibrary:ReturnFeatures()["Origin_Travel_Speed"]
      local _o9687 = NonomyLibrary:ReturnFeatures()
      local _o9688, _o9689 = _o9687["Origin_Travel_Speed"]:GetValue(), Services.Workspace:FindFirstChild("One")
      if game.PlaceId == DeepwokenLibrary.PlaceIds.Depths then
        if DeepwokenLibrary:GetLevel() >= 3 then
          for _o9690, _o9691 in pairs({Enable_Noclip = true, Enable_Fly = false, Enable_No_Burning = false, Enable_Fall_Damage_Change = false, Enable_No_Hazard_Damage = false, Enable_Stun_Change = false}) do
            if _o9687[_o9690] and _o9687[_o9690].State ~= _o9691 then
              _o9687[_o9690]:UpdateState(_o9691, true)
            end
          end
          local _o9692 = Utility:GetHumanoidRootPart()
          Utility:GetCharacter():PivotTo(CFrame.new(_o9692.Position.X, DeepwokenLibrary.DepthsWipeHeight, _o9692.Position.Z))
          task.wait(15)
        else
          DeepwokenLibrary:DieInDepths(30)
        end
        repeat
          task.wait(0.5)
        until DeepwokenLibrary:IsInAfterlife()
        task.wait(5)
        DeepwokenLibrary:ReachSelfNpc(_o9687["Origin_Player_Range"]:GetValue(), _o9687["Origin_Ignore_Guild"].State, 30)
        DeepwokenLibrary:CompleteAfterlife(30)
      elseif game.PlaceId == DeepwokenLibrary.PlaceIds.TrialOfOne and not Services.Workspace.NPCs:FindFirstChild("TheKey") and _o9689 then
        for _o9693, _o9694 in pairs({Enable_Fall_Damage_Change = true, Enable_No_Burning = true}) do
          if _o9687[_o9693] and _o9687[_o9693].State ~= _o9694 then
            _o9687[_o9693]:UpdateState(_o9694, true)
          end
        end
        local _o9695 = false
        Maid.IgnitionDelverCampfire = task.spawn(function()
          while NonomyLibrary:ReturnFeatures()["Enable_Ignition_Delver_Farm"].State do
            if DeepwokenLibrary:GetLevel() >= 3 then
              DeepwokenLibrary:KillSelf()
              repeat
                task.wait()
              until DeepwokenLibrary:IsKillScreenOpen()
              DeepwokenLibrary:ConfirmKillScreen()
              DeepwokenLibrary:ChooseDeathOption(6)
              return
            end
            local _o9696 = _o9689:FindFirstChild("Campfire")
            if not _o9695 and _o9696 and _o9696:FindFirstChild("InteractPrompt") then
              fireproximityprompt(_o9696.InteractPrompt)
              if DeepwokenLibrary:IsAttributePanelOpen() then
                DeepwokenLibrary:IncreaseAttribute("WeaponHeavy")
              end
            end
            task.wait(0.10000000000000001)
          end
        end)
        DeepwokenLibrary:EquipTool(DeepwokenLibrary:GetWeapon())
        DeepwokenLibrary:TweenTo(CFrame.new(-34.225177799999997, 1143.77856, 254.10845900000001))
        task.wait(3)
        DeepwokenLibrary:TweenTo(CFrame.new(117.24587200000001, 1138.8305700000001, 255.88493299999999))
        for _o9697, _o9698 in ipairs({{"Megalodaunt", "Back", CFrame.new(0, -16, 8)}, {"Golem", "Hit", CFrame.new(0, 0, 6)}, {"Crocco", "Head", 10}}) do
          repeat
            task.wait(0.20000000000000001)
          until DeepwokenLibrary:FindMob(_o9698[1]) or not NonomyLibrary:ReturnFeatures()["Enable_Ignition_Delver_Farm"].State
          _o9695 = true
          DeepwokenLibrary:FightMob(DeepwokenLibrary:FindMob(_o9698[1]), _o9698[2], _o9698[3], _o9688, 300)
          DeepwokenLibrary:MoveTo(CFrame.new(115.88205000000001, 1138.8305700000001, 256.51135299999999), _o9688)
          _o9695 = false
        end
      elseif Services.Workspace.NPCs:FindFirstChild("TheKey") then
        for _o9699, _o9700 in pairs({Enable_Fly = true, Enable_Noclip = true, Enable_No_Burning = true, Enable_Fall_Damage_Change = true, Enable_No_Hazard_Damage = true, Enable_Stun_Change = true, Enable_Mob_Void = true}) do
          if _o9687[_o9699] and _o9687[_o9699].State ~= _o9700 then
            _o9687[_o9699]:UpdateState(_o9700, true)
          end
        end
        DeepwokenLibrary:MoveTo(CFrame.new(-5758.2675799999997, 461.218323, -6352.2680700000001), _o9688)
        repeat
          task.wait(0.20000000000000001)
        until DeepwokenLibrary:FindMob("boneboy")
        DeepwokenLibrary:MoveTo(CFrame.new(-5725.0102500000003, 460.86685199999999, -6365.9267600000003), _o9688)
        repeat
          task.wait(0.20000000000000001)
        until DeepwokenLibrary:IsBoneKeeperVoided()
        repeat
          DeepwokenLibrary:MoveTo(CFrame.new(-5898.1855500000001, 480.95266700000002, -5920.8979499999996), _o9688)
          Utility:SendKey("E", 0.10000000000000001)
          task.wait()
        until not DeepwokenLibrary:FindMob("boneboy")
        DeepwokenLibrary:MoveTo(CFrame.new(-5818.5468799999999, 460.87838699999998, -6330.0146500000001), _o9688)
        repeat
          task.wait(0.20000000000000001)
        until not Services.Workspace.EncounterTriggers:FindFirstChild("BonekeeperBridge")
        DeepwokenLibrary:MoveTo(CFrame.new(-5555.21875, 530.762024, -6476.2768599999999), _o9688)
        for _o9701, _o9702 in ipairs({{"TheGenerator", "Generator"}, {"Alpha", "AlphaGenerator"}, {"EpsiInjured", "EpsiHeat"}, {"Alpha", nil}}) do
          local _o9703 = Services.Workspace.NPCs:FindFirstChild(_o9702[1])
          if _o9703 then
            DeepwokenLibrary:MoveTo(_o9703:GetPivot(), _o9688)
            DeepwokenLibrary:OpenDialogue(_o9703:FindFirstChild("InteractPrompt"), 15)
            if _o9702[2] then
              DeepwokenLibrary:RunDialogue(DeepwokenLibrary.Dialogues[_o9702[2]].Choices, DeepwokenLibrary.Dialogues[_o9702[2]].End, 30)
            end
            task.wait(0.29999999999999999)
            DeepwokenLibrary:ExitDialogue()
          end
        end
        MemoryLibrary:DropFeature("Enable_Ignition_Delver_Farm")
        DeepwokenLibrary:KillSelf()
        _o9687["Enable_Ignition_Delver_Farm"]:UpdateState(false, true)
      elseif DeepwokenLibrary:IsInCharacterCreator() then
        DeepwokenLibrary:FinishCharacterCreation({Weapon = "Battleaxe", Boon = "Autodidact", Spawn = "Minityrsa", Modifiers = {Destined = true}})
      else
        DeepwokenLibrary:EnterDepthsPit(2.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o9681]:Toggle({Name = "Enable Deepbound Farm", KeybindEnabled = false, Default = false, Callback = function(_o9704)
    if not _o9704 then
      Utility:KillMaidInstance("DeepboundFarm")
      Utility:KillMaidInstance("DeepboundWatch")
      MemoryLibrary:DropFeature("Enable_Deepbound_Farm")
      MemoryLibrary:Set("StartMenu", nil)
      return
    end
    MemoryLibrary:CarryFeature("Enable_Deepbound_Farm")
    MemoryLibrary:Set("StartMenu", true)
    Maid.DeepboundFarm = task.spawn(function()
      repeat
        task.wait()
      until NonomyLibrary:ReturnFeatures()["Origin_Travel_Speed"]
      local _o9705 = NonomyLibrary:ReturnFeatures()
      local _o9706, _o9707, _o9708 = _o9705["Origin_Travel_Speed"]:GetValue(), _o9705["Origin_Ignore_Guild"].State, {Enable_Fly = true, Enable_Noclip = true, Enable_No_Burning = true, Enable_Fall_Damage_Change = true, Enable_No_Hazard_Damage = true, Enable_Stun_Change = true}
      if game.PlaceId ~= DeepwokenLibrary.PlaceIds.Depths then
        DeepwokenLibrary:EnterDepthsPit(2.5)
        return
      end
      if DeepwokenLibrary:IsInAfterlife() then
        return
      end
      for _o9709, _o9710 in pairs(_o9708) do
        if _o9705[_o9709] and _o9705[_o9709].State ~= _o9710 then
          _o9705[_o9709]:UpdateState(_o9710, true)
        end
      end
      Maid.DeepboundWatch = task.spawn(function()
        while NonomyLibrary:ReturnFeatures()["Enable_Deepbound_Farm"].State do
          local _o9711 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
          if _o9711 and DeepwokenLibrary:PlayersNear(_o9711.Position, 400, _o9707) then
            DeepwokenLibrary:HopThroughMenu("DataSlot")
          end
          task.wait(0.20000000000000001)
        end
      end)
      if not MemoryLibrary:Get("DoneWithEvent") then
        DeepwokenLibrary:MoveTo(CFrame.new(1713.28333, -2460.4387200000001, 928.63830599999994), _o9706)
        Utility:SendKey("Q", 0.10000000000000001)
        local _o9712 = Services.Workspace.NPCs:FindFirstChild("AkiraEvent")
        if not _o9712 then
          DeepwokenLibrary:HopThroughMenu("DataSlot")
        end
        _o9712:WaitForChild("InteractPrompt", 30)
        DeepwokenLibrary:TweenTo(_o9712:GetPivot())
        Utility:KillMaidInstance("DeepboundWatch")
        DeepwokenLibrary:OpenDialogue(_o9712:FindFirstChild("InteractPrompt"), 15)
        DeepwokenLibrary:RunDialogue(DeepwokenLibrary.Dialogues.Akira.Choices, DeepwokenLibrary.Dialogues.Akira.End, 30)
        task.wait()
        DeepwokenLibrary:ExitDialogue()
        MemoryLibrary:Set("DoneWithEvent", true)
      end
      local _o9713 = Services.Workspace.NPCs:FindFirstChild("AkiraBase")
      if _o9713 then
        DeepwokenLibrary:MoveTo(_o9713:GetPivot(), _o9706)
        task.wait(0.5)
        Utility:KillMaidInstance("DeepboundWatch")
        DeepwokenLibrary:OpenDialogue(_o9713:FindFirstChild("InteractPrompt"), 15)
        task.wait(0.5)
        DeepwokenLibrary:ExitDialogue()
        MemoryLibrary:Set("DoneWithEvent", nil)
        MemoryLibrary:DropFeature("Enable_Deepbound_Farm")
        for _o9714 in pairs(_o9708) do
          if _o9705[_o9714] and _o9705[_o9714].State then
            _o9705[_o9714]:UpdateState(false, true)
          end
        end
        _o9705["Enable_Deepbound_Farm"]:UpdateState(false, true)
      end
    end)
  end}, "WriteHere")
  Sections[_o9681]:SubLabel({Text = "Origin farms wipe your current character."})
  Sections[_o9681]:Divider()
  Sections[_o9681]:CheckBox({Name = "Ignore Guild Members", Default = false, Callback = function(_o9715)
  end}, "Origin_Ignore_Guild")
  Sections[_o9681]:Slider({Name = "Player Check Range", DisplayMethod = "Round", Minimum = 50, Maximum = 1000, Default = 250, Callback = function(_o9716)
  end}, "Origin_Player_Range")
  Sections[_o9681]:Slider({Name = "Travel Speed", DisplayMethod = "Round", Minimum = 50, Maximum = 250, Default = 125, Callback = function(_o9717)
  end}, "Origin_Travel_Speed")
end
_o8389["Games/Deepwoken/Features/Parry Coverage.lua"] = function(...)
  local _o9718 = "Parry Coverage"
  Sections[_o9718]:CheckBox({Name = "Follow Telegraphs", Default = true, Callback = function(_o9719)
  end}, "WriteHere")
  Sections[_o9718]:CheckBox({Name = "Parry Projectiles", Default = true, Callback = function(_o9720)
  end}, "WriteHere")
  Sections[_o9718]:CheckBox({Name = "Unknown Projectiles", Default = false, Callback = function(_o9721)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Parry Debug.lua"] = function(...)
  local _o9722 = "Parry Debug"
  Sections[_o9722]:Toggle({Name = "Debug Panel", KeybindEnabled = true, Default = false, Callback = function(_o9723)
    if not _o9723 then
      Utility:KillMaidInstance("ParryDebugger")
      Utility:KillMaidInstance("ParryDebuggerPanel")
      return
    end
    local _o9724 = NonomyLibrary:GetTerminal()
    local _o9725, _o9726 = pcall(ParryDebugger.Create, ParryDebugger, _o9724, function()
      table.clear(ParryDebugger.Log)
    end)
    if not _o9725 then
      for _o9727, _o9728 in ipairs({ParryDebugger.LiveTab, ParryDebugger.PreviewTab}) do
        if _o9724.Tabs[_o9728] then
          _o9724.Tabs[_o9728]:Destroy()
        end
      end
      Utility:Notify(false, "The parry debugger failed to open: " .. tostring(_o9726))
      return
    end
    local _o9729, _o9730, _o9731 = ParryInstructions:LoadData()
    local _o9732, _o9733, _o9734, _o9735, _o9736, _o9737, _o9738 = ParryInstructions:GetAnimationIndex(), ParryDebugger.Log[1] and ParryDebugger.Log[1].Time or math.huge, 0, 0
    local _o9739, _o9740 = (os.clock())
    for _o9741, _o9742 in ipairs(_o9731.History) do
      if _o9742.Stamp < _o9733 then
        _o9726:Push({Stamp = os.date("%m/%d %H:%M", _o9742.Stamp), Time = _o9742.Stamp, Kind = "Data", Text = "[past] " .. _o9742.Text, Color = ParryInstructions.PanelColors.History})
      end
    end
    for _o9743, _o9744 in ipairs(ParryDebugger.Log) do
      _o9726:Push(_o9744)
    end
    ParryDebugger.Active = _o9726
    Maid.ParryDebuggerPanel = _o9726.Root
    local _o9749, _o9750 = function()
      local _o9745 = NonomyLibrary:ReturnFeatures()
      local _o9746 = {Times = _o9745["Entry_Times"]:GetInput(), Actions = _o9745["Entry_Actions"]:GetInput(), Range = _o9745["Entry_Range"]:GetInput(), Hold = _o9745["Entry_Hold"]:GetInput(), Distance = _o9745["Entry_Distance"]:GetInput(), MinSpeed = _o9745["Entry_Min_Speed"]:GetInput(), SpeedGrace = _o9745["Entry_Speed_Grace"]:GetInput()}
      return _o9746, table.concat({tostring(_o9745["Parry_Entry"]:GetSelected()), tostring(_o9746.Times), tostring(_o9746.Actions), tostring(_o9746.Range), tostring(_o9746.Hold), tostring(_o9746.Distance), tostring(_o9746.MinSpeed), tostring(_o9746.SpeedGrace), tostring(_o9745["Entry_Ignored"].State), tostring(_o9745["Preview_Rig"]:GetSelected())}, "|")
    end, function()
        local _o9747, _o9748 = NonomyLibrary:ReturnFeatures(), os.clock()
        _o9740, _o9739 = ParryInstructions:SmoothPing(_o9740, Utility:GetPing(), _o9748 - _o9739), _o9748
        return ParryInstructions:GetLead(_o9740, _o9747["Ping_Compensation"]:GetValue(), _o9747["Timing_Offset"]:GetValue())
      end
    _o9726.OnSelect = function(_o9751)
      local _o9752 = NonomyLibrary:ReturnFeatures()["Parry_Entry"]
      for _o9753 = 1, 2 do
        for _o9754, _o9755 in ipairs(_o9752.Order) do
          if _o9755 == _o9751 or _o9755:match("%[(%d+)%]$") == _o9751 then
            _o9752:UpdateSelection(_o9755)
            return true
          end
        end
        if _o9753 == 1 then
          _o9729, _o9730 = ParryInstructions:LoadData()
          _o9752:ReplaceOptions(ParryInstructions:GetEditorOptions(_o9729, _o9730))
        end
      end
      return false
    end
    _o9726.OnEdit = function(_o9756)
      local _o9757 = NonomyLibrary:ReturnFeatures()
      if _o9756.Projectile then
        if _o9756.Edited.Distance then
          _o9757["Entry_Distance"]:UpdateText(ParryInstructions:FormatEditorNumber(_o9756.Distance))
        end
        if _o9756.Edited.Detect then
          _o9757["Entry_Range"]:UpdateText(ParryInstructions:FormatEditorNumber(_o9756.Detect))
        end
      else
        local _o9758, _o9759 = {}, {}
        for _o9760, _o9761 in ipairs(_o9756.Times) do
          table.insert(_o9758, ParryInstructions:FormatEditorNumber(_o9761))
          table.insert(_o9759, _o9756.Actions and _o9756.Actions[_o9760] or "Parry")
        end
        _o9757["Entry_Times"]:UpdateText(table.concat(_o9758, ", "))
        _o9757["Entry_Actions"]:UpdateText(table.concat(_o9759, ", "))
        if _o9756.Edited.Range then
          _o9757["Entry_Range"]:UpdateText(ParryInstructions:FormatEditorNumber(_o9756.Range))
        end
        if _o9756.Holds then
          local _o9762 = {}
          for _o9763 in ipairs(_o9756.Times) do
            local _o9764 = _o9756.Holds[_o9763] or 0
            table.insert(_o9762, ParryInstructions:FormatEditorNumber(_o9764 > 0 and _o9764 or _o9756.Edited.Hold and _o9756.Hold or 0))
          end
          _o9757["Entry_Hold"]:UpdateText(table.concat(_o9762, ", "))
        elseif _o9756.Edited.Hold then
          _o9757["Entry_Hold"]:UpdateText(ParryInstructions:FormatEditorNumber(_o9756.Hold))
        end
      end
      _o9736 = select(2, _o9749())
    end
    _o9726.OnIgnore = function()
      local _o9765 = NonomyLibrary:ReturnFeatures()["Entry_Ignored"]
      _o9765:UpdateState(not _o9765.State, true)
    end
    _o9726.OnSave = function()
      NonomyLibrary:ReturnFeatures()["Save_Entry"].Settings.Callback()
      _o9729, _o9730 = ParryInstructions:LoadData()
      _o9736 = nil
    end
    _o9726.OnRevert = function()
      local _o9766 = NonomyLibrary:ReturnFeatures()
      _o9729, _o9730 = ParryInstructions:LoadData()
      local _o9767, _o9768 = ParryInstructions:FindEditorEntry(_o9766["Parry_Entry"]:GetSelected(), _o9729, _o9730)
      if _o9767 then
        local _o9769 = ParryInstructions:FormatEditorFields(_o9767[_o9768])
        _o9766["Entry_Times"]:UpdateText(_o9769.Times)
        _o9766["Entry_Actions"]:UpdateText(_o9769.Actions)
        _o9766["Entry_Range"]:UpdateText(_o9769.Range)
        _o9766["Entry_Hold"]:UpdateText(_o9769.Hold)
        _o9766["Entry_Distance"]:UpdateText(_o9769.Distance)
        _o9766["Entry_Min_Speed"]:UpdateText(_o9769.MinSpeed)
        _o9766["Entry_Speed_Grace"]:UpdateText(_o9769.SpeedGrace)
        _o9766["Entry_Ignored"]:UpdateState(_o9769.Ignored, true)
        _o9766["Entry_Ignore_Telegraph"]:UpdateState(_o9769.IgnoreTelegraph, true)
        _o9736 = nil
      end
    end
    Maid.ParryDebugger = Services.RunService.Heartbeat:Connect(function()
      local _o9770, _o9771 = NonomyLibrary:ReturnFeatures(), os.clock()
      local _o9772 = _o9770["Parry_Entry"]:GetSelected()
      if _o9771 - _o9735 >= 2 then
        local _o9773 = ParryInstructions:GetPreviewRigOptions(Utility:GetCharacterTimeout())
        local _o9774 = table.concat(_o9773, "|")
        _o9735 = _o9771
        if _o9774 ~= _o9738 then
          local _o9775 = _o9770["Preview_Rig"]:GetSelected()
          _o9738 = _o9774
          _o9770["Preview_Rig"]:ReplaceOptions(_o9773)
          _o9770["Preview_Rig"]:UpdateSelection(table.find(_o9773, _o9775) and _o9775 or "Auto")
        end
      end
      local _o9776, _o9777 = _o9749()
      if _o9777 ~= _o9736 or _o9737 and _o9771 >= _o9737 then
        local _o9778, _o9779 = ParryInstructions:FindEditorEntry(_o9772, _o9729, _o9730)
        local _o9780 = Utility:GetCharacterTimeout()
        if not _o9778 and type(_o9772) == "string" and _o9772 ~= "" then
          _o9729, _o9730 = ParryInstructions:LoadData()
          _o9778, _o9779 = ParryInstructions:FindEditorEntry(_o9772, _o9729, _o9730)
        end
        _o9736, _o9737 = _o9777, nil
        if not _o9778 then
          _o9726:SetPreview(nil)
        else
          local _o9781 = _o9778[_o9779]
          local _o9782 = tostring(_o9776.Times):find("%d") and ParryInstructions:ApplyEditorFields(_o9781, _o9776) or _o9781
          if _o9778 == _o9730 then
            _o9726:SetPreview({Title = "Projectile: " .. _o9779, Projectile = true, Distance = _o9782.Distance, Detect = _o9782.Range, Fields = {{Key = "Distance", Name = "Distance", Min = 0, Max = 40, Step = 0.5, Format = "%.1f studs", Default = _o9770["Projectile_Distance"]:GetValue()}, {Key = "Detect", Name = "Detect from", Min = 5, Max = 150, Step = 1, Format = "%.0f studs", Default = ParryInstructions.ProjectileDetectRange}}, Detail = string.format("Projectiles have no animation. They parry by distance: when the gap is under the Distance bar%s. Detect from is how far away it starts being tracked. A * means the global default is used.", _o9770["Speed_Scaling"].State and " plus speed x lead" or "")})
          else
            local _o9783, _o9784 = ParryInstructions:ResolvePreviewRig(_o9770["Preview_Rig"]:GetSelected(), _o9732[_o9779], _o9732, _o9780)
            local _o9785, _o9786 = _o9783 and ParryInstructions:ClonePreviewRig(_o9783), _o9783 or _o9780
            _o9737 = not _o9785 and _o9771 + 2 or nil
            _o9726:SetPreview({Title = string.format("%s [%s]%s", _o9782.Name or _o9779, _o9779, _o9770["Entry_Ignored"].State and " (ignored, never parried)" or ""), Ignored = _o9770["Entry_Ignored"].State, Rig = _o9785, RigText = _o9784, Note = _o9784, AnimationId = _o9779, Times = _o9782.Times or {}, Actions = _o9782.Actions, Hold = _o9782.Hold and _o9782.Hold > 0 and _o9782.Hold or _o9770["Parry_Hold_Time"]:GetValue(), Holds = _o9782.Holds and table.clone(_o9782.Holds), Range = _o9782.Range, MinSpeed = _o9782.MinSpeed, SpeedGrace = _o9782.MinSpeed and (_o9782.SpeedGrace or ParryInstructions.SpeedGrace), Buffer = _o9770["Range_Buffer"]:GetValue(), Fields = {{Key = "Range", Name = "Range", Min = 0, Max = 80, Step = 1, Format = "%.0f studs", Default = _o9786 and ParryInstructions:GetRange(nil, _o9786, 0, _o9770["Fallback_Range"]:GetValue(), _o9770["Use_Weapon_Range"].State) or _o9770["Fallback_Range"]:GetValue()}, {Key = "Hold", Name = "Hold (all)", Min = 0.050000000000000003, Max = 3, Step = 0.01, Format = "%.2fs", Default = _o9770["Parry_Hold_Time"]:GetValue()}}})
          end
        end
      end
      _o9726:StepPreview(_o9750())
      if not Maid.AutoParry and _o9771 - _o9734 >= 0.5 then
        _o9734 = _o9771
        _o9726:SetStatus(ParryInstructions:Colorize("Auto Parry is off.", "WarningColor") .. " " .. ParryInstructions:Escape(string.format("Ping %.0fms | Lead %.0fms. The Preview tab and editing still work.", _o9740 or Utility:GetPing(), _o9750() * 1000)))
        _o9726:SetTracking(ParryInstructions:Colorize("Turn on Enable Auto Parry to track attacks here.", "TextSecondary"))
      end
    end)
  end}, "WriteHere")
  Sections[_o9722]:Button({Name = "Open Debugger", Callback = function()
    local _o9787 = NonomyLibrary:GetTerminal()
    if not _o9787.Tabs[ParryDebugger.LiveTab] then
      Utility:Notify(false, "Turn on Debug Panel first.")
      return
    end
    _o9787:Open(ParryDebugger.LiveTab)
  end}, "WriteHere")
  Sections[_o9722]:CheckBox({Name = "Log Skipped Attacks", Default = true, Callback = function(_o9788)
  end}, "WriteHere")
  Sections[_o9722]:Dropdown({Name = "Preview Rig", Search = true, Multi = false, Required = true, Options = {"Auto", "My Character"}, Default = 1, Callback = function(_o9789)
  end}, "WriteHere")
  Sections[_o9722]:Divider()
  Sections[_o9722]:Toggle({Name = "Enable Effect Logging", KeybindEnabled = true, Default = false, Callback = function(_o9790)
    if not _o9790 then
      Utility:KillMaidInstance("EffectLogging")
      return
    end
    Maid.EffectLogging = DeepwokenLibrary:TrackEffects(function(_o9791)
      print("[Deepwoken Effect]", _o9791.Class, _o9791.Value)
    end)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Parry Editor.lua"] = function(...)
  local _o9792 = "Parry Editor"
  Sections[_o9792]:Button({Name = "Refresh Entries", Callback = function()
    local _o9793, _o9794 = ParryInstructions:LoadData()
    local _o9795 = ParryInstructions:GetEditorOptions(_o9793, _o9794)
    NonomyLibrary:ReturnFeatures()["Parry_Entry"]:ReplaceOptions(_o9795)
    Utility:Notify(false, #_o9795 .. " parry entries loaded.")
  end}, "WriteHere")
  Sections[_o9792]:Button({Name = "Save Entry", Callback = function()
    local _o9796 = NonomyLibrary:ReturnFeatures()
    local _o9797 = _o9796["Enable_Auto_Parry"]
    local _o9798 = _o9797.State
    if _o9798 then
      _o9797:UpdateState(false, true)
    end
    local _o9799, _o9800, _o9801 = ParryInstructions:LoadData()
    local _o9802, _o9803 = ParryInstructions:FindEditorEntry(_o9796["Parry_Entry"]:GetSelected(), _o9799, _o9800)
    if _o9802 then
      _o9802[_o9803] = ParryInstructions:ApplyEditorFields(_o9802[_o9803], {Times = _o9796["Entry_Times"]:GetInput(), Actions = _o9796["Entry_Actions"]:GetInput(), Range = _o9796["Entry_Range"]:GetInput(), Hold = _o9796["Entry_Hold"]:GetInput(), Distance = _o9796["Entry_Distance"]:GetInput(), MinSpeed = _o9796["Entry_Min_Speed"]:GetInput(), SpeedGrace = _o9796["Entry_Speed_Grace"]:GetInput(), IgnoreTelegraph = _o9796["Entry_Ignore_Telegraph"].State}, _o9796["Entry_Ignored"].State)
      ParryInstructions:AddHistory(_o9801, string.format("Edited %s by hand: times %s, range %s%s", _o9802[_o9803].Name or _o9803, ParryInstructions:FormatTimes(_o9802[_o9803].Times), _o9802[_o9803].Range and tostring(_o9802[_o9803].Range) or "fallback", _o9802[_o9803].Ignored and ", ignored" or ""))
      ParryInstructions:SaveData(_o9799, _o9800, _o9801)
      _o9796["Parry_Entry"]:ReplaceOptions(ParryInstructions:GetEditorOptions(_o9799, _o9800))
      _o9796["Parry_Entry"]:UpdateSelection(_o9802 == _o9800 and "Projectile: " .. _o9803 or ParryInstructions:GetEditorLabel(_o9803, _o9802[_o9803]))
    end
    if _o9798 then
      _o9797:UpdateState(true, true)
    end
    Utility:Notify(false, _o9802 and "Saved " .. (_o9802[_o9803].Name or _o9803) .. "." or "Pick an entry first.")
  end}, "WriteHere")
  Sections[_o9792]:Button({Name = "Delete Entry", Callback = function()
    local _o9804 = NonomyLibrary:ReturnFeatures()
    local _o9805 = _o9804["Enable_Auto_Parry"]
    local _o9806 = _o9805.State
    if _o9806 then
      _o9805:UpdateState(false, true)
    end
    local _o9807, _o9808, _o9809 = ParryInstructions:LoadData()
    local _o9810, _o9811 = ParryInstructions:FindEditorEntry(_o9804["Parry_Entry"]:GetSelected(), _o9807, _o9808)
    local _o9812 = _o9810 and (_o9810[_o9811].Name or _o9811)
    if _o9810 then
      _o9810[_o9811] = nil
      _o9809.Removed[_o9811] = true
      ParryInstructions:AddHistory(_o9809, "Deleted " .. _o9812 .. " by hand")
      ParryInstructions:SaveData(_o9807, _o9808, _o9809)
      _o9804["Parry_Entry"]:ReplaceOptions(ParryInstructions:GetEditorOptions(_o9807, _o9808))
    end
    if _o9806 then
      _o9805:UpdateState(true, true)
    end
    Utility:Notify(false, _o9812 and "Deleted " .. _o9812 .. "." or "Pick an entry first.")
  end}, "WriteHere")
  Sections[_o9792]:Dropdown({Name = "Parry Entry", Search = true, Multi = false, Required = false, Options = ParryInstructions:GetEditorOptions(ParryInstructions:LoadData()), Callback = function(_o9813)
    local _o9814, _o9815, _o9816 = NonomyLibrary:ReturnFeatures(), ParryInstructions:LoadData()
    local _o9817, _o9818 = ParryInstructions:FindEditorEntry(type(_o9813) == "string" and _o9813 or _o9814["Parry_Entry"] and _o9814["Parry_Entry"]:GetSelected(), _o9815, _o9816)
    if not _o9817 or not _o9814["Entry_Speed_Grace"] then
      return
    end
    local _o9819 = ParryInstructions:FormatEditorFields(_o9817[_o9818])
    _o9814["Entry_Times"]:UpdateText(_o9819.Times)
    _o9814["Entry_Actions"]:UpdateText(_o9819.Actions)
    _o9814["Entry_Range"]:UpdateText(_o9819.Range)
    _o9814["Entry_Hold"]:UpdateText(_o9819.Hold)
    _o9814["Entry_Distance"]:UpdateText(_o9819.Distance)
    _o9814["Entry_Min_Speed"]:UpdateText(_o9819.MinSpeed)
    _o9814["Entry_Speed_Grace"]:UpdateText(_o9819.SpeedGrace)
    _o9814["Entry_Ignored"]:UpdateState(_o9819.Ignored, true)
    if _o9814["Entry_Ignore_Telegraph"] then
      _o9814["Entry_Ignore_Telegraph"]:UpdateState(_o9819.IgnoreTelegraph, true)
    end
  end}, "WriteHere")
  Sections[_o9792]:Divider()
  Sections[_o9792]:CheckBox({Name = "Entry Ignored", Default = false, Callback = function(_o9820)
  end}, "WriteHere")
  Sections[_o9792]:CheckBox({Name = "Entry Ignore Telegraph", Default = false, Callback = function(_o9821)
  end}, "WriteHere")
  Sections[_o9792]:Input({Name = "Entry Times", Placeholder = "0.45, 0.9", AcceptedCharacters = "All", Callback = function(_o9822)
  end}, "WriteHere")
  Sections[_o9792]:Input({Name = "Entry Actions", Placeholder = "Parry, Dodge", AcceptedCharacters = "All", Callback = function(_o9823)
  end}, "WriteHere")
  Sections[_o9792]:Input({Name = "Entry Range", Placeholder = "24", AcceptedCharacters = "All", Callback = function(_o9824)
  end}, "WriteHere")
  Sections[_o9792]:Input({Name = "Entry Hold", Placeholder = "0.4 or 0, 0.6", AcceptedCharacters = "All", Callback = function(_o9825)
  end}, "WriteHere")
  Sections[_o9792]:Input({Name = "Entry Distance", Placeholder = "8", AcceptedCharacters = "All", Callback = function(_o9826)
  end}, "WriteHere")
  Sections[_o9792]:Input({Name = "Entry Min Speed", Placeholder = "1.2", AcceptedCharacters = "All", Callback = function(_o9827)
  end}, "WriteHere")
  Sections[_o9792]:Input({Name = "Entry Speed Grace", Placeholder = "0.3", AcceptedCharacters = "All", Callback = function(_o9828)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Parry Learning.lua"] = function(...)
  local _o9829 = "Parry Learning"
  Sections[_o9829]:Button({Name = "Reset Learned Data", Callback = function()
    local _o9830 = NonomyLibrary:ReturnFeatures()["Enable_Auto_Parry"]
    local _o9831 = _o9830.State
    if _o9831 then
      _o9830:UpdateState(false, true)
    end
    ParryInstructions:ResetData()
    if _o9831 then
      _o9830:UpdateState(true, true)
    end
    Utility:Notify(false, "Parry data was reset to the built-in timings.")
  end}, "WriteHere")
  Sections[_o9829]:Dropdown({Name = "Learning Mode", Search = false, Multi = false, Required = true, Options = {"Manual", "Unassisted", "Assisted", "Automatic", "Off"}, Default = 5, Callback = function(_o9832)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Parry Range.lua"] = function(...)
  local _o9833 = "Parry Range"
  Sections[_o9833]:CheckBox({Name = "Use Weapon Range", Default = true, Callback = function(_o9834)
  end}, "WriteHere")
  Sections[_o9833]:Slider({Name = "Range Buffer", DisplayMethod = "Round", Minimum = 0, Maximum = 15, Default = 2, Callback = function(_o9835)
  end}, "WriteHere")
  Sections[_o9833]:Slider({Name = "Fallback Range", DisplayMethod = "Round", Minimum = 5, Maximum = 40, Default = 14, Callback = function(_o9836)
  end}, "WriteHere")
  Sections[_o9833]:Divider()
  Sections[_o9833]:CheckBox({Name = "Speed Scaling", Default = true, Callback = function(_o9837)
  end}, "WriteHere")
  Sections[_o9833]:Slider({Name = "Projectile Distance", DisplayMethod = "Round", Minimum = 0, Maximum = 40, Default = 6, Callback = function(_o9838)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Parry Timing.lua"] = function(...)
  local _o9839 = "Parry Timing"
  Sections[_o9839]:Slider({Name = "Parry Hold Time", DisplayMethod = "Hundredths", Minimum = 0.050000000000000003, Maximum = 0.5, Default = 0.12, Callback = function(_o9840)
  end}, "WriteHere")
  Sections[_o9839]:Slider({Name = "Ping Compensation", DisplayMethod = "Round", Minimum = 0, Maximum = 150, Default = 100, Callback = function(_o9841)
  end}, "WriteHere")
  Sections[_o9839]:Slider({Name = "Timing Offset", DisplayMethod = "Round", Minimum = -150, Maximum = 150, Default = 20, Callback = function(_o9842)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Perception Options.lua"] = function(...)
  local _o9843 = "Perception Options"
  Sections[_o9843]:Toggle({Name = "Enable Mob ESP", KeybindEnabled = true, Default = false, Callback = function(_o9844)
    if not _o9844 then
      if Maid.MobESP then
        Maid.MobESP.Disable()
      end
      Maid.MobESP = nil
      return
    end
    Maid.MobESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.Live, "Mob", {ShowBoxes = true, ShowName = true, ShowHealth = true, ShowDistance = true, ShowHealthbar = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Mob_Color"].Color}, {ConfirmTarget = function(_o9845)
      return DeepwokenLibrary:IsMob(_o9845)
    end, GetPosition = function(_o9846)
        return DeepwokenLibrary:GetESPPosition(_o9846, NonomyLibrary:ReturnFeatures()["Mob_ESP_Distance"]:GetValue())
      end, GetName = function(_o9847)
          return not NonomyLibrary:ReturnFeatures()["Use_Real_Name"].State and _o9847:GetAttribute("MOB_rich_name") or _o9847.Name
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Mob_Color"].Color
          end}, true)
  end}, "WriteHere")
  Sections[_o9843]:CheckBox({Name = "Use Real Name", Default = false, Callback = function(_o9848)
  end}, "WriteHere")
  Sections[_o9843]:Slider({Name = "Mob ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 10000, Default = 1000, Callback = function(_o9849)
  end}, "WriteHere")
  Sections[_o9843]:ColorPicker({Name = "Mob Color", Default = Color3.fromRGB(0, 255, 0), Callback = function(_o9850)
  end}, "WriteHere")
  Sections[_o9843]:Divider()
  Sections[_o9843]:Toggle({Name = "Enable Owl ESP", KeybindEnabled = true, Default = false, Callback = function(_o9851)
    if not _o9851 then
      if Maid.OwlESP then
        Maid.OwlESP.Disable()
      end
      Maid.OwlESP = nil
      return
    end
    Maid.OwlESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.Live, "Owl", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Owl_Color"].Color}, {ConfirmTarget = function(_o9852)
      return DeepwokenLibrary:IsOwl(_o9852)
    end, GetPosition = function(_o9853)
        return DeepwokenLibrary:GetESPPosition(_o9853, NonomyLibrary:ReturnFeatures()["Owl_ESP_Distance"]:GetValue())
      end, GetName = function(_o9854)
          return _o9854:GetAttribute("MOB_rich_name") or "Owl"
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Owl_Color"].Color
          end}, true)
  end}, "WriteHere")
  Sections[_o9843]:Slider({Name = "Owl ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 10000, Default = 1000, Callback = function(_o9855)
  end}, "WriteHere")
  Sections[_o9843]:ColorPicker({Name = "Owl Color", Default = Color3.fromRGB(128, 128, 128), Callback = function(_o9856)
  end}, "WriteHere")
  Sections[_o9843]:Divider()
  Sections[_o9843]:Toggle({Name = "Enable Chest ESP", KeybindEnabled = true, Default = false, Callback = function(_o9857)
    if not _o9857 then
      if Maid.ChestESP then
        Maid.ChestESP.Disable()
      end
      Maid.ChestESP = nil
      return
    end
    Maid.ChestESP = PerceptionLibrary.AddEntityFolder(function()
      return DeepwokenLibrary:GetChestPositions()
    end, "Chest", {ShowName = true, ShowDistance = true, Update = {UpdateInterval = 0.5}, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Chest_Color"].Color}, {GetPosition = function(_o9858)
        return DeepwokenLibrary:GetESPPosition(_o9858, NonomyLibrary:ReturnFeatures()["Chest_ESP_Distance"]:GetValue())
      end, GetName = function()
          return "Chest"
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Chest_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o9843]:Slider({Name = "Chest ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 10000, Default = 500, Callback = function(_o9859)
  end}, "WriteHere")
  Sections[_o9843]:ColorPicker({Name = "Chest Color", Default = Color3.fromRGB(255, 255, 0), Callback = function(_o9860)
  end}, "WriteHere")
  Sections[_o9843]:Divider()
  Sections[_o9843]:Toggle({Name = "Enable Area ESP", KeybindEnabled = true, Default = false, Callback = function(_o9861)
    if not _o9861 then
      if Maid.AreaESP then
        Maid.AreaESP.Disable()
      end
      Maid.AreaESP = nil
      return
    end
    Maid.AreaESP = PerceptionLibrary.AddEntityFolder(Services.ReplicatedStorage.MarkerWorkspace.AreaMarkers, "Area", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Area_Color"].Color}, {ConfirmTarget = function(_o9862)
      return _o9862:FindFirstChild("AreaMarker") ~= nil
    end, GetPosition = function(_o9863)
        return DeepwokenLibrary:GetESPPosition(_o9863, NonomyLibrary:ReturnFeatures()["Area_ESP_Distance"]:GetValue())
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Area_Color"].Color
        end})
  end}, "WriteHere")
  Sections[_o9843]:Slider({Name = "Area ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 10000, Default = 5000, Callback = function(_o9864)
  end}, "WriteHere")
  Sections[_o9843]:ColorPicker({Name = "Area Color", Default = Color3.fromRGB(0, 0, 255), Callback = function(_o9865)
  end}, "WriteHere")
  Sections[_o9843]:Divider()
  Sections[_o9843]:Toggle({Name = "Enable Banner ESP", KeybindEnabled = true, Default = false, Callback = function(_o9866)
    if not _o9866 then
      if Maid.BannerESP then
        Maid.BannerESP.Disable()
      end
      Maid.BannerESP = nil
      return
    end
    Maid.BannerESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "Banner", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Banner_Color"].Color}, {ConfirmTarget = function(_o9867)
      return _o9867.Name == "GuildBanner"
    end, GetPosition = function(_o9868)
        return DeepwokenLibrary:GetESPPosition(_o9868, NonomyLibrary:ReturnFeatures()["Banner_ESP_Distance"]:GetValue())
      end, GetName = function(_o9869)
          return _o9869:GetAttribute("Owner") or _o9869.Name
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Banner_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o9843]:Slider({Name = "Banner ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 10000, Default = 2000, Callback = function(_o9870)
  end}, "WriteHere")
  Sections[_o9843]:ColorPicker({Name = "Banner Color", Default = Color3.fromRGB(255, 0, 255), Callback = function(_o9871)
  end}, "WriteHere")
  Sections[_o9843]:Divider()
  Sections[_o9843]:Toggle({Name = "Enable Ingredient ESP", KeybindEnabled = true, Default = false, Callback = function(_o9872)
    if not _o9872 then
      if Maid.IngredientESP then
        Maid.IngredientESP.Disable()
      end
      Maid.IngredientESP = nil
      return
    end
    Maid.IngredientESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.Ingredients, "Ingredient", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Ingredient_Color"].Color}, {GetPosition = function(_o9873)
      return DeepwokenLibrary:GetESPPosition(_o9873, NonomyLibrary:ReturnFeatures()["Ingredient_ESP_Distance"]:GetValue())
    end, GetEntityColor = function()
        return NonomyLibrary:ReturnFeatures()["Ingredient_Color"].Color
      end})
  end}, "WriteHere")
  Sections[_o9843]:Slider({Name = "Ingredient ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 10000, Default = 500, Callback = function(_o9874)
  end}, "WriteHere")
  Sections[_o9843]:ColorPicker({Name = "Ingredient Color", Default = Color3.fromRGB(0, 255, 255), Callback = function(_o9875)
  end}, "WriteHere")
  Sections[_o9843]:Divider()
  Sections[_o9843]:Toggle({Name = "Enable Bag ESP", KeybindEnabled = true, Default = false, Callback = function(_o9876)
    if not _o9876 then
      if Maid.BagESP then
        Maid.BagESP.Disable()
      end
      Maid.BagESP = nil
      return
    end
    Maid.BagESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.Thrown, "Bag", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Bag_Color"].Color}, {ConfirmTarget = function(_o9877)
      return _o9877.Name == "BagDrop"
    end, GetPosition = function(_o9878)
        return DeepwokenLibrary:GetESPPosition(_o9878, NonomyLibrary:ReturnFeatures()["Bag_ESP_Distance"]:GetValue())
      end, GetName = function(_o9879)
          return _o9879:GetAttribute("LootName") or "Unknown Bag"
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Bag_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o9843]:Slider({Name = "Bag ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 10000, Default = 1000, Callback = function(_o9880)
  end}, "WriteHere")
  Sections[_o9843]:ColorPicker({Name = "Bag Color", Default = Color3.fromRGB(128, 0, 128), Callback = function(_o9881)
  end}, "WriteHere")
  Sections[_o9843]:Divider()
  Sections[_o9843]:Toggle({Name = "Enable Artifact ESP", KeybindEnabled = true, Default = false, Callback = function(_o9882)
    if not _o9882 then
      if Maid.ArtifactESP then
        Maid.ArtifactESP.Disable()
      end
      Maid.ArtifactESP = nil
      return
    end
    Maid.ArtifactESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.Thrown, "Artifact", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Artifact_Color"].Color}, {ConfirmTarget = function(_o9883)
      return DeepwokenLibrary:IsArtifact(_o9883)
    end, GetPosition = function(_o9884)
        return DeepwokenLibrary:GetESPPosition(_o9884, NonomyLibrary:ReturnFeatures()["Artifact_ESP_Distance"]:GetValue())
      end, GetName = function(_o9885)
          return _o9885.Name == "BigArtifact" and "Big Artifact" or "Small Artifact"
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Artifact_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o9843]:Slider({Name = "Artifact ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 10000, Default = 1000, Callback = function(_o9886)
  end}, "WriteHere")
  Sections[_o9843]:ColorPicker({Name = "Artifact Color", Default = Color3.fromRGB(255, 165, 0), Callback = function(_o9887)
  end}, "WriteHere")
  Sections[_o9843]:Divider()
  Sections[_o9843]:Toggle({Name = "Enable NPC ESP", KeybindEnabled = true, Default = false, Callback = function(_o9888)
    if not _o9888 then
      if Maid.NPCESP then
        Maid.NPCESP.Disable()
      end
      Maid.NPCESP = nil
      return
    end
    Maid.NPCESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.NPCs, "NPC", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["NPC_Color"].Color}, {ConfirmTarget = function(_o9889)
      return _o9889:FindFirstChild("HumanoidRootPart") ~= nil
    end, GetPosition = function(_o9890)
        return DeepwokenLibrary:GetESPPosition(_o9890, NonomyLibrary:ReturnFeatures()["NPC_ESP_Distance"]:GetValue())
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["NPC_Color"].Color
        end})
  end}, "WriteHere")
  Sections[_o9843]:Slider({Name = "NPC ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 10000, Default = 1000, Callback = function(_o9891)
  end}, "WriteHere")
  Sections[_o9843]:ColorPicker({Name = "NPC Color", Default = Color3.fromRGB(0, 128, 0), Callback = function(_o9892)
  end}, "WriteHere")
  Sections[_o9843]:Divider()
  Sections[_o9843]:Toggle({Name = "Enable Boat ESP", KeybindEnabled = true, Default = false, Callback = function(_o9893)
    if not _o9893 then
      if Maid.BoatESP then
        Maid.BoatESP.Disable()
      end
      Maid.BoatESP = nil
      return
    end
    Maid.BoatESP = PerceptionLibrary.AddEntityFolder(Services.Workspace.Ships, "Boat", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Boat_Color"].Color}, {GetPosition = function(_o9894)
      return DeepwokenLibrary:GetESPPosition(_o9894, NonomyLibrary:ReturnFeatures()["Boat_ESP_Distance"]:GetValue())
    end, GetName = function(_o9895)
        return _o9895:GetAttribute("ShipOwner") and _o9895:GetAttribute("ShipOwner") .. "'s Boat" or "Unknown Boat"
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Boat_Color"].Color
        end})
  end}, "WriteHere")
  Sections[_o9843]:Slider({Name = "Boat ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 10000, Default = 3000, Callback = function(_o9896)
  end}, "WriteHere")
  Sections[_o9843]:ColorPicker({Name = "Boat Color", Default = Color3.fromRGB(0, 0, 128), Callback = function(_o9897)
  end}, "WriteHere")
  Sections[_o9843]:Divider()
  Sections[_o9843]:Toggle({Name = "Enable Guild Door ESP", KeybindEnabled = true, Default = false, Callback = function(_o9898)
    if not _o9898 then
      if Maid.GuildDoorESP then
        Maid.GuildDoorESP.Disable()
      end
      Maid.GuildDoorESP = nil
      return
    end
    Maid.GuildDoorESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "GuildDoor", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Guild_Door_Color"].Color}, {ConfirmTarget = function(_o9899)
      return _o9899:IsA("BasePart") and _o9899.Name:find("GuildDoor_", 1, true) ~= nil
    end, GetPosition = function(_o9900)
        return DeepwokenLibrary:GetESPPosition(_o9900, NonomyLibrary:ReturnFeatures()["Guild_Door_ESP_Distance"]:GetValue())
      end, GetName = function(_o9901)
          return (_o9901:GetAttribute("GuildName") or "Unknown") .. "'s Guild"
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Guild_Door_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o9843]:Slider({Name = "Guild Door ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 10000, Default = 3000, Callback = function(_o9902)
  end}, "WriteHere")
  Sections[_o9843]:ColorPicker({Name = "Guild Door Color", Default = Color3.fromRGB(75, 0, 130), Callback = function(_o9903)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Post-Shrine.lua"] = function(...)
  local _o9904 = "Post-Shrine"
  for _o9905, _o9906 in {"Attributes", "Weapons", "Attunements"} do
    Sections[_o9904]:Header({Text = _o9906})
    for _o9907, _o9908 in DeepwokenLibrary.ProgressionAttributes do
      if _o9908.Group == _o9906 then
        Sections[_o9904]:Slider({Name = _o9908.Name, DisplayMethod = "Round", Minimum = 0, Maximum = 100, Default = 0, Callback = function(_o9909)
          local _o9910 = NonomyLibrary:ReturnFeatures()["Progression_Summary"]
          if _o9910 then
            _o9910:UpdateBody(DeepwokenLibrary:DescribeProgression(NonomyLibrary:ReturnFeatures()))
          end
          DeepwokenLibrary:QueueObtainableRefresh(NonomyLibrary:ReturnFeatures())
        end}, "Progression_" .. _o9908.Key)
      end
    end
    Sections[_o9904]:Divider()
  end
end
_o8389["Games/Deepwoken/Features/Pre-Shrine.lua"] = function(...)
  local _o9911 = "Pre-Shrine"
  for _o9912, _o9913 in {"Attributes", "Weapons", "Attunements"} do
    Sections[_o9911]:Header({Text = _o9913})
    for _o9914, _o9915 in DeepwokenLibrary.ProgressionAttributes do
      if _o9915.Group == _o9913 then
        Sections[_o9911]:Slider({Name = _o9915.Name, DisplayMethod = "Round", Minimum = 0, Maximum = 100, Default = 0, Callback = function(_o9916)
          local _o9917 = NonomyLibrary:ReturnFeatures()["Progression_Summary"]
          if _o9917 then
            _o9917:UpdateBody(DeepwokenLibrary:DescribeProgression(NonomyLibrary:ReturnFeatures()))
          end
          DeepwokenLibrary:QueueObtainableRefresh(NonomyLibrary:ReturnFeatures())
        end}, "Progression_Pre_" .. _o9915.Key)
      end
    end
    Sections[_o9911]:Divider()
  end
end
_o8389["Games/Deepwoken/Features/Roadmap.lua"] = function(...)
  local _o9918 = "Roadmap"
  Sections[_o9918]:Button({Name = "Generate Roadmap", Callback = function()
    local _o9919 = NonomyLibrary:ReturnFeatures()
    local function _o9920()
      local _o9921 = DeepwokenLibrary:BuildRoadmapInput(_o9919)
      local _o9922, _o9923, _o9924 = DeepwokenLibrary:GenerateRoadmap(_o9921)
      local _o9925 = {string.format("%d steps up to Power %d, %d / %d points.", #_o9922, _o9924.LastPower, _o9924.Final, DeepwokenLibrary.ProgressionMaxPoints)}
      for _o9926, _o9927 in _o9923 do
        _o9919["Builder_" .. _o9926]:UpdateValue(_o9927)
      end
      _o9919["Roadmap_Plan"]:SetSteps(_o9922)
      if next(_o9923) then
        table.insert(_o9925, "Creation stats were filled in too.")
      end
      if _o9924.ShrinePower then
        table.insert(_o9925, "Shrine at Power " .. _o9924.ShrinePower .. ".")
      end
      if _o9924.ShrinePower and _o9924.ShrinePower < DeepwokenLibrary.ShrineOfOrder.MinPower then
        table.insert(_o9925, "The Shrine of Order only takes Power " .. DeepwokenLibrary.ShrineOfOrder.MinPower .. " and up, so Auto Build waits until then. Raise the Pre-Shrine targets to reach it.")
      end
      if _o9921.Oath then
        table.insert(_o9925, _o9921.Oath.Name .. " oath at Power " .. _o9921.Oath.Power .. ".")
      end
      if _o9924.Overflow > 0 then
        table.insert(_o9925, "The targets need " .. _o9924.Overflow .. " more points than a Power " .. _o9921.MaxPower .. " character has.")
      end
      if #_o9924.Missed > 0 then
        table.insert(_o9925, #_o9924.Missed .. " wanted cards need more than your targets: " .. table.concat(_o9924.Missed, ", ", 1, math.min(#_o9924.Missed, 4)) .. (#_o9924.Missed > 4 and "..." or ""))
      end
      Utility:Notify(false, "Roadmap generated. " .. table.concat(_o9925, " "))
    end
    if #DeepwokenLibrary:ReadRoadmap(_o9919) == 0 then
      task.spawn(_o9920)
      return
    end
    NonomyLibrary:Dialog({Title = NonomyLibrary.Settings.Title, Description = "Replace your current roadmap with a generated one? It plans every Power from your Shrine targets, wanted cards, mantras and oath.", Buttons = {{Name = "Replace", Callback = function()
      task.spawn(_o9920)
    end}, {Name = "Cancel"}}})
  end})
  Sections[_o9918]:Roadmap({Name = "Roadmap Steps", Description = "Generate Roadmap plans every Power for you, getting the stats your wanted cards need first. Plan or edit each Power top to bottom. Stats steps spend that Power's points first, then the Shrine targets take over. Auto Build runs the Trial of One once every step above the Trial step is done. Attunement steps give that element its first point, Shrine and Oath steps tell Auto Build when to use the Shrine of Order and when to take your oath. Drag a step by its handle to reorder it or move it to another Power.", Categories = DeepwokenLibrary:GetRoadmapCategories(), Budget = DeepwokenLibrary.ProgressionPointsPerPower, MaxPower = DeepwokenLibrary.ProgressionMaxPower, Status = function(_o9928)
    return DeepwokenLibrary:GetRoadmapStatus(NonomyLibrary:ReturnFeatures(), _o9928)
  end, BudgetFor = function(_o9929)
      return DeepwokenLibrary:GetPowerBudget(NonomyLibrary:ReturnFeatures(), _o9929)
    end, Preview = function(_o9930, _o9931)
        return DeepwokenLibrary:PreviewRoadmap(NonomyLibrary:ReturnFeatures(), _o9930, _o9931)
      end, Callback = function(_o9932)
        end}, "Roadmap_Plan")
end
_o8389["Games/Deepwoken/Features/Silent Aim.lua"] = function(...)
  local _o9933 = "Silent Aim"
  Sections[_o9933]:Toggle({Name = "Enable Silent Aim", KeybindEnabled = true, Default = false, Callback = function(_o9934)
    if not _o9934 then
      Utility:KillMaidInstance("SilentAim")
      Utility:KillMaidInstance("SilentAimRestore")
      Utility:KillMaidInstance("SilentAimFieldCircle")
      Utility:KillMaidInstance("SilentAimString")
      return
    end
    Utility:KillMaidInstance("SilentAimRestore")
    local _o9935 = DeepwokenLibrary:GetRequest("GetCameraToMouse")
    if not _o9935 then
      Utility:Notify(false, "Couldn't find the game's aim request.")
      return
    end
    local _o9936, _o9937, _o9938, _o9939 = nil, nil, 0, nil
    _o9939 = function(...)
      local _o9940 = _o9936 and _o9936:FindFirstChild("HumanoidRootPart")
      if _o9940 and math.random(1, 100) <= NonomyLibrary:ReturnFeatures()["Silent_Hit_Chance"]:GetValue() then
        return CFrame.new(Utility:GetCamera().CFrame.Position, _o9940.Position)
      end
      return _o9937(...)
    end
    Maid.SilentAimRestore = function()
      if getcallbackvalue(_o9935, "OnClientInvoke") == _o9939 then
        _o9935.OnClientInvoke = _o9937
      end
    end
    Maid.SilentAimString = AimbotLibrary.CreateString()
    Maid.SilentAimFieldCircle = ScreenLibrary.FOV.Create(DeepwokenLibrary:GetFieldCircleOptions(NonomyLibrary:ReturnFeatures()["Silent_Field_Radius"]:GetValue()))
    Maid.SilentAimFieldCircle.Hide()
    Maid.SilentAim = Services.RunService.RenderStepped:Connect(function()
      local _o9941, _o9942 = NonomyLibrary:ReturnFeatures(), getcallbackvalue(_o9935, "OnClientInvoke")
      local _o9943 = _o9941["Silent_Field_Radius"]:GetValue()
      if _o9942 and _o9942 ~= _o9939 then
        _o9937 = _o9942
        _o9935.OnClientInvoke = _o9939
      end
      Maid.SilentAimFieldCircle.Edit({Visible = _o9941["Silent_Use_Field_Circle"].State, Radius = _o9943})
      if tick() - _o9938 >= 0.050000000000000003 then
        local _o9944 = _o9941["Silent_Target_Types"]:GetOptions()
        _o9938 = tick()
        _o9936 = DeepwokenLibrary:GetSilentAimTarget({AimOrigin = AimbotLibrary.GetAimOriginViewport(), IncludePlayers = _o9944["Players"], IncludeMobs = _o9944["Mobs"], TeamCheck = _o9941["Silent_Team_Check"].State, VisibilityCheck = _o9941["Silent_Visibility_Check"].State, WallCheck = _o9941["Silent_Wall_Check"].State, MaxDistance = _o9941["Silent_Max_Distance"]:GetValue(), FieldRadius = _o9941["Silent_Use_Field_Circle"].State and _o9943 or nil, Priority = _o9941["Silent_Target_Priority"]:GetSelected()})
      end
      local _o9945 = _o9936 and _o9936:FindFirstChild("HumanoidRootPart")
      AimbotLibrary.ReportCrosshairTarget(_o9945 and _o9945.Position)
      AimbotLibrary.RenderTargetLine(Maid.SilentAimString, _o9941["Silent_Target_Line"].State and _o9945 and _o9945.Position or nil)
    end)
  end}, "WriteHere")
  Sections[_o9933]:CheckBox({Name = "Team Check", Default = false, Callback = function(_o9946)
  end}, "Silent_Team_Check")
  Sections[_o9933]:CheckBox({Name = "Visibility Check", Default = true, Callback = function(_o9947)
  end}, "Silent_Visibility_Check")
  Sections[_o9933]:CheckBox({Name = "Wall Check", Default = false, Callback = function(_o9948)
  end}, "Silent_Wall_Check")
  Sections[_o9933]:Slider({Name = "Hit Chance", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 100, Callback = function(_o9949)
  end}, "Silent_Hit_Chance")
  Sections[_o9933]:Slider({Name = "Max Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 2000, Default = 500, Callback = function(_o9950)
  end}, "Silent_Max_Distance")
  Sections[_o9933]:Dropdown({Name = "Target Types", Search = false, Multi = true, Required = true, Options = {"Players", "Mobs"}, Default = {"Players", "Mobs"}, Callback = function(_o9951)
  end}, "Silent_Target_Types")
  Sections[_o9933]:Dropdown({Name = "Target Priority", Search = false, Multi = false, Required = true, Options = {"Crosshair", "Distance", "Health"}, Default = 1, Callback = function(_o9952)
  end}, "Silent_Target_Priority")
  Sections[_o9933]:Divider()
  Sections[_o9933]:Button({Name = "Customize Field Circle", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Silent_Customize_Field_Circle")
  Sections[_o9933]:CheckBox({Name = "Use Field Circle", Default = false, Callback = function(_o9953)
  end}, "Silent_Use_Field_Circle")
  Sections[_o9933]:Slider({Name = "Field Radius", DisplayMethod = "Round", Minimum = 1, Maximum = 1500, Default = 150, Callback = function(_o9954)
  end}, "Silent_Field_Radius")
  Sections[_o9933]:Divider()
  Sections[_o9933]:Button({Name = "Customize Target Line", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Silent_Customize_Target_Line")
  Sections[_o9933]:CheckBox({Name = "Target Line", Default = false, Callback = function(_o9955)
  end}, "Silent_Target_Line")
end
_o8389["Games/Deepwoken/Features/Slot Builds.lua"] = function(...)
  local _o9956 = "Slot Builds"
  Sections[_o9956]:Input({Name = "Build Name", Placeholder = "Enter build name...", AcceptedCharacters = function(_o9957)
    return _o9957:gsub("[<>:\"/\\|?*]", "")
  end, Callback = function(_o9958)
    end}, "Builder_Build_Name")
  Sections[_o9956]:Input({Name = "Builder Link", Placeholder = "deepwoken.co/builder?id=...", Callback = function(_o9959)
  end}, "Builder_Link")
  Sections[_o9956]:Button({Name = "Save Build", Callback = function()
    local _o9960 = NonomyLibrary:ReturnFeatures()
    local _o9961 = _o9960["Builder_Build_Name"]:GetInput()
    if _o9961 == "" then
      Utility:Notify(false, "Enter a build name first.")
      return
    end
    if table.find(DeepwokenLibrary:ListBuilds(), _o9961) then
      Utility:Notify(false, "A build named " .. _o9961 .. " already exists. Use Overwrite Build to replace it.")
      return
    end
    DeepwokenLibrary:WriteBuild(_o9961, DeepwokenLibrary:ReadBuilder(_o9960))
    MemoryLibrary:Set("Loaded Build", _o9961)
    _o9960["Saved_Builds"]:ReplaceOptions(DeepwokenLibrary:ListBuilds())
    _o9960["Saved_Builds"]:UpdateSelection(_o9961)
  end})
  Sections[_o9956]:Button({Name = "Import Build", Callback = function()
    local _o9962 = NonomyLibrary:ReturnFeatures()
    local _o9963 = DeepwokenLibrary:GetBuilderId(_o9962["Builder_Link"]:GetInput())
    if not _o9963 then
      Utility:Notify(false, "Paste a deepwoken.co builder link first.")
      return
    end
    local _o9964, _o9965 = pcall(game.HttpGet, game, "https://deepwoken.co/builder?id=" .. _o9963)
    local _o9966 = _o9964 and DeepwokenLibrary:ParseBuilderPage(_o9965)
    if not _o9966 then
      Utility:Notify(false, "Couldn't read that build. Check the link is public.")
      return
    end
    local _o9967, _o9968 = DeepwokenLibrary:MapBuilderBuild(_o9966)
    DeepwokenLibrary:SetWantedCards(_o9962, _o9967["Progression_Cards"])
    DeepwokenLibrary:ClearCreationStats(_o9962)
    for _o9969, _o9970 in _o9967 do
      if _o9969 ~= "Progression_Cards" and _o9962[_o9969] then
        DeepwokenLibrary:WriteComponent(_o9962[_o9969], _o9970)
      end
    end
    _o9962["Builder_Build_Name"]:UpdateText(_o9968)
    DeepwokenLibrary:WriteBuild(_o9968, DeepwokenLibrary:ReadBuilder(_o9962))
    MemoryLibrary:Set("Loaded Build", _o9968)
    _o9962["Saved_Builds"]:ReplaceOptions(DeepwokenLibrary:ListBuilds())
    _o9962["Saved_Builds"]:UpdateSelection(_o9968)
    Utility:Notify(false, string.format("Imported %s with %d cards.", _o9968, #_o9967["Progression_Cards"]))
  end})
  Sections[_o9956]:Button({Name = "Overwrite Build", Callback = function()
    local _o9971 = NonomyLibrary:ReturnFeatures()
    local _o9972 = _o9971["Saved_Builds"]:GetSelected()
    if not _o9972 then
      Utility:Notify(false, "Pick a saved build to overwrite.")
      return
    end
    DeepwokenLibrary:WriteBuild(_o9972, DeepwokenLibrary:ReadBuilder(_o9971))
    Utility:Notify(false, "Overwrote " .. _o9972 .. " with the current options.")
  end})
  Sections[_o9956]:Button({Name = "Load Build", Callback = function()
    local _o9973 = NonomyLibrary:ReturnFeatures()
    local _o9974 = _o9973["Saved_Builds"]:GetSelected()
    local _o9975 = _o9974 and DeepwokenLibrary:ReadBuild(_o9974)
    if not _o9975 then
      Utility:Notify(false, "Pick a saved build first.")
      return
    end
    DeepwokenLibrary:ClearCreationStats(_o9973)
    for _o9976, _o9977 in DeepwokenLibrary.BuilderFlags do
      DeepwokenLibrary:WriteComponent(_o9973[_o9977], _o9975[_o9977])
    end
    _o9973["Builder_Build_Name"]:UpdateText(_o9974)
    MemoryLibrary:Set("Loaded Build", _o9974)
  end})
  Sections[_o9956]:Button({Name = "Delete Build", Callback = function()
    local _o9978 = NonomyLibrary:ReturnFeatures()
    local _o9979 = _o9978["Saved_Builds"]:GetSelected()
    if not _o9979 then
      return
    end
    DeepwokenLibrary:DeleteBuild(_o9979)
    if MemoryLibrary:Get("Loaded Build") == _o9979 then
      MemoryLibrary:Set("Loaded Build", nil)
    end
    _o9978["Saved_Builds"]:ReplaceOptions(DeepwokenLibrary:ListBuilds())
  end})
  Sections[_o9956]:DialogList({Name = "View Build Extras", Title = "Build Extras", Description = "Gear and extras from the imported build. Hover a row for details.", Callback = function()
    return DeepwokenLibrary:DescribeExtras(NonomyLibrary:ReturnFeatures()["Build_Extras"]:GetInput())
  end})
  Sections[_o9956]:Dropdown({Name = "Saved Builds", Search = true, Multi = false, Required = false, Options = DeepwokenLibrary:ListBuilds(), Default = {}, Callback = function(_o9980)
  end}, "Saved_Builds")
  Sections[_o9956]:Input({Name = "Build Extras", AcceptedCharacters = "All", Callback = function(_o9981)
  end}, "Build_Extras"):SetVisibility(false)
end
_o8389["Games/Deepwoken/Features/Slot Creation.lua"] = function(...)
  local _o9982 = "Slot Creation"
  Sections[_o9982]:Dropdown({Name = "Preferred Race", Search = true, Multi = false, Required = false, Options = DeepwokenLibrary:GetRaceNames(), Default = {}, Callback = function(_o9983)
    local _o9984 = NonomyLibrary:ReturnFeatures()
    for _o9985, _o9986 in DeepwokenLibrary.BuilderAttributes do
      local _o9987, _o9988 = _o9984["Builder_" .. _o9986], DeepwokenLibrary:GetRaceBonus(_o9983, _o9986)
      if _o9987 then
        local _o9989 = _o9987:GetValue() - _o9987.Settings.Minimum
        _o9987:UpdateLimits(_o9988, _o9988 + DeepwokenLibrary.BuilderAttributePoints)
        _o9987:UpdateValue(_o9988 + _o9989, true)
      end
    end
  end}, "Builder_Race")
  Sections[_o9982]:Dropdown({Name = "Starting Location", Search = true, Multi = false, Required = false, Options = DeepwokenLibrary:GetSpawnOptions(), Default = {}, Callback = function(_o9990)
  end}, "Builder_Spawn")
  Sections[_o9982]:Divider()
  Sections[_o9982]:Dropdown({Name = "First Name", Search = true, Multi = false, Required = false, Options = DeepwokenLibrary:GetNamePool("FirstName"), Default = {}, Callback = function(_o9991)
  end}, "Builder_First_Name")
  Sections[_o9982]:Dropdown({Name = "Last Name", Search = true, Multi = false, Required = false, Options = DeepwokenLibrary:GetNamePool("LastName"), Default = {}, Callback = function(_o9992)
  end}, "Builder_Last_Name")
  Sections[_o9982]:Divider()
  Sections[_o9982]:CheckBox({Name = "Eyelashes", Default = false, Callback = function(_o9993)
  end}, "Builder_Eyelashes")
  Sections[_o9982]:Slider({Name = "Skin Tone", DisplayMethod = "Round", Minimum = 0, Maximum = 100, Default = 50, Callback = function(_o9994)
  end}, "Builder_Skin_Tone")
  Sections[_o9982]:Dropdown({Name = "Body Shape", Search = false, Multi = false, Required = false, Options = DeepwokenLibrary.BuilderBodyShapes, Default = {}, Callback = function(_o9995)
  end}, "Builder_Body_Shape")
  Sections[_o9982]:Divider()
  Sections[_o9982]:Dropdown({Name = "Weapon", Search = true, Multi = false, Required = false, Options = DeepwokenLibrary.BuilderWeapons, Default = {}, Callback = function(_o9996)
  end}, "Builder_Weapon")
  Sections[_o9982]:Divider()
  for _o9997, _o9998 in DeepwokenLibrary.BuilderAttributes do
    Sections[_o9982]:Slider({Name = _o9998, DisplayMethod = "Round", Minimum = 0, Maximum = DeepwokenLibrary.BuilderAttributePoints, Default = 0, Callback = function(_o9999)
      local _o10000 = NonomyLibrary:ReturnFeatures()
      local _o10001, _o10002 = _o10000["Builder_Race"]:GetSelected(), 0
      for _o10003, _o10004 in DeepwokenLibrary.BuilderAttributes do
        if _o10004 ~= _o9998 and _o10000["Builder_" .. _o10004] then
          _o10002 = _o10002 + (_o10000["Builder_" .. _o10004]:GetValue() - DeepwokenLibrary:GetRaceBonus(_o10001, _o10004))
        end
      end
      local _o10005 = DeepwokenLibrary:GetRaceBonus(_o10001, _o9998) + math.max(DeepwokenLibrary.BuilderAttributePoints - _o10002, 0)
      if _o9999 > _o10005 then
        _o10000["Builder_" .. _o9998]:UpdateValue(_o10005)
      end
    end}, "Builder_" .. _o9998)
  end
  Sections[_o9982]:Dropdown({Name = "Attunement", Search = false, Multi = false, Required = false, Options = DeepwokenLibrary.BuilderAttunements, Default = {}, Callback = function(_o10006)
  end}, "Builder_Attunement")
  Sections[_o9982]:Divider()
  Sections[_o9982]:Dropdown({Name = "Flaws", Search = true, Multi = true, Required = false, Limit = DeepwokenLibrary.BuilderMaxFlaws, Options = DeepwokenLibrary:GetFlawNames("Flaws"), Default = {}, Callback = function(_o10007)
    local _o10008 = NonomyLibrary:ReturnFeatures()["Builder_Boons"]
    if not _o10008 then
      return
    end
    local _o10009, _o10010 = DeepwokenLibrary:GetBoonLimit(_o10007), DeepwokenLibrary:AsList(_o10008:GetSelected())
    _o10008.Settings.Limit = _o10009
    if #_o10010 > _o10009 then
      _o10008:UpdateSelection({table.unpack(_o10010, 1, _o10009)})
    end
  end}, "Builder_Flaws")
  Sections[_o9982]:Dropdown({Name = "Boons", Search = true, Multi = true, Required = false, Limit = DeepwokenLibrary:GetBoonLimit(NonomyLibrary:ReturnFeatures()["Builder_Flaws"]:GetSelected()), Options = DeepwokenLibrary:GetFlawNames("Boons"), Default = {}, Callback = function(_o10011)
  end}, "Builder_Boons")
end
_o8389["Games/Deepwoken/Features/Stat Training.lua"] = function(...)
  local _o10012 = "Stat Training"
  Sections[_o10012]:Toggle({Name = "Enable Auto Textbook", KeybindEnabled = true, Default = false, Callback = function(_o10013)
    if not _o10013 then
      Utility:KillMaidInstance("AutoTextbook")
      return
    end
    Maid.AutoTextbook = Utility:GetUserInterface().ChildAdded:Connect(function(_o10014)
      local _o10015 = _o10014.Name == "ChoicePrompt" and _o10014:WaitForChild("ChoiceFrame", 2)
      if not _o10015 then
        return
      end
      local _o10016 = NonomyLibrary:ReturnFeatures()
      local _o10017 = _o10016["Textbook_Types"]:GetOptions()
      local _o10018 = _o10017["Math"] and _o10015:FindFirstChild("DescSheet") and _o10015.DescSheet:FindFirstChild("Desc")
      local _o10019 = _o10018 and DeepwokenLibrary:SolveMathQuestion(_o10018.Text)
      local _o10020, _o10021 = _o10019 and _o10014:FindFirstChild("Choice"), _o10017["Charisma"] and _o10015:FindFirstChild("Desc")
      local _o10022 = _o10021 and DeepwokenLibrary:GetCharismaAnswer(_o10021.Text)
      local _o10023 = _o10022 and _o10014:FindFirstChild("ChatChoice")
      if not _o10020 and not _o10023 then
        return
      end
      task.wait(_o10016["Textbook_Answer_Delay"]:GetValue())
      if _o10023 then
        _o10023:InvokeServer(_o10022)
        return
      end
      for _o10024, _o10025 in ipairs(_o10015.Options:GetChildren()) do
        if _o10025:IsA("TextButton") and tonumber(_o10025.Name) and math.abs(tonumber(_o10025.Name) - _o10019) <= 1 then
          _o10020:FireServer(_o10025.Name)
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o10012]:Slider({Name = "Textbook Answer Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.5, Callback = function(_o10026)
  end}, "WriteHere")
  Sections[_o10012]:Dropdown({Name = "Textbook Types", Search = false, Multi = true, Required = false, Options = DeepwokenLibrary.TextbookTypes, Default = table.clone(DeepwokenLibrary.TextbookTypes), Callback = function(_o10027)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Traits.lua"] = function(...)
  local _o10028 = "Traits"
  for _o10029, _o10030 in DeepwokenLibrary.ProgressionTraits do
    Sections[_o10028]:Slider({Name = _o10030.Name, DisplayMethod = "Round", Minimum = 0, Maximum = 6, Default = 0, Callback = function(_o10031)
    end}, "Progression_Trait" .. _o10030.Key)
  end
end
_o8389["Games/Deepwoken/Features/Travel Options.lua"] = function(...)
  local _o10032 = "Travel Options"
  Sections[_o10032]:Toggle({Name = "Enable Kamui Teleport", KeybindEnabled = true, Default = false, Callback = function(_o10033)
    if not _o10033 then
      Utility:KillMaidInstance("KamuiTeleport")
      Utility:KillMaidInstance("KamuiTravel")
      return
    end
    Maid.KamuiTeleport = Services.UserInputService.InputBegan:Connect(function(_o10034)
      if _o10034.UserInputType ~= Enum.UserInputType.MouseButton1 or not DeepwokenLibrary:IsMapOpen() then
        return
      end
      local _o10035 = DeepwokenLibrary:GetKamuiTarget(Services.UserInputService:GetMouseLocation() - Services.GuiService:GetGuiInset())
      if _o10035 then
        Maid.KamuiTravel = task.spawn(DeepwokenLibrary.TweenTo, DeepwokenLibrary, CFrame.new(_o10035), NonomyLibrary:ReturnFeatures()["Kamui_Travel_Speed"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o10032]:Slider({Name = "Kamui Travel Speed", DisplayMethod = "Round", Minimum = 25, Maximum = 200, Default = 110, Callback = function(_o10036)
  end}, "WriteHere")
  Sections[_o10032]:Divider()
  Sections[_o10032]:Button({Name = "Teleport To Guild Base", KeybindEnabled = true, Callback = function()
    local _o10037 = NonomyLibrary:ReturnFeatures()["Guild_Base"]:GetSelected()
    local _o10038 = typeof(_o10037) == "string" and DeepwokenLibrary:GetGuildBaseTarget(_o10037)
    if not _o10038 then
      Utility:Notify(false, "That guild base hasn't loaded. Stand near its exit and refresh.")
      return
    end
    Maid.GuildBaseTravel = task.spawn(DeepwokenLibrary.TravelSafely, DeepwokenLibrary, _o10038)
  end}, "WriteHere")
  Sections[_o10032]:Button({Name = "Refresh Guild Bases", KeybindEnabled = true, Callback = function()
    local _o10039 = DeepwokenLibrary:GetGuildBaseNames()
    NonomyLibrary:ReturnFeatures()["Guild_Base"]:ReplaceOptions(_o10039)
    Utility:Notify(false, #_o10039 .. " guild bases found.")
  end}, "WriteHere")
  Sections[_o10032]:Dropdown({Name = "Guild Base", Search = true, Multi = false, Required = false, Options = DeepwokenLibrary:GetGuildBaseNames(), Default = 1, Callback = function(_o10040)
  end}, "WriteHere")
  Sections[_o10032]:Divider()
  Sections[_o10032]:Toggle({Name = "Enable Force Tween Speed", KeybindEnabled = true, Default = false, Callback = function(_o10041)
    if not _o10041 then
      Utility:KillMaidInstance("ForceTweenSpeed")
      Utility:KillMaidInstance("ForceTweenSpeedRestore")
      return
    end
    Maid.ForceTweenSpeedRestore = function()
      DeepwokenLibrary:GetTravelOverrides().Forced = nil
    end
    Maid.ForceTweenSpeed = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Force_Tween_Speed"].State do
        DeepwokenLibrary:GetTravelOverrides().Forced = NonomyLibrary:ReturnFeatures()["Forced_Tween_Speed"]:GetValue()
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o10032]:Slider({Name = "Forced Tween Speed", DisplayMethod = "Round", Minimum = 25, Maximum = 230, Default = 150, Callback = function(_o10042)
  end}, "WriteHere")
  Sections[_o10032]:Divider()
  Sections[_o10032]:Toggle({Name = "Enable Bell Travel", KeybindEnabled = true, Default = false, Callback = function(_o10043)
    if not _o10043 then
      Utility:KillMaidInstance("BellTravel")
      Utility:KillMaidInstance("BellTravelRestore")
      return
    end
    Maid.BellTravelRestore = function()
      DeepwokenLibrary:GetTravelOverrides().Bell = nil
    end
    Maid.BellTravel = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Bell_Travel"].State do
        DeepwokenLibrary:GetTravelOverrides().Bell = NonomyLibrary:ReturnFeatures()["Bell_Travel_Speed"]:GetValue()
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o10032]:Slider({Name = "Bell Travel Speed", DisplayMethod = "Round", Minimum = 250, Maximum = 5000, Default = 600, Callback = function(_o10044)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Features/Trial Testing.lua"] = function(...)
  local _o10045 = "Trial Testing"
  Sections[_o10045]:Button({Name = "Reset Trial Run", KeybindEnabled = true, Callback = function()
    local _o10046, _o10047 = NonomyLibrary:ReturnFeatures(), MemoryLibrary:GetFeature("Reset_Trial_Run")
    local function _o10048()
      _o10046["Reset_Trial_Run"]:UpdateName("Reset Trial Run")
      MemoryLibrary:DropFeature("Reset_Trial_Run")
      MemoryLibrary:Set("Random Build", nil)
      Utility:KillMaidInstance("TrialReset")
    end
    local function _o10049(_o10050)
      _o10046[_o10050]:UpdateState(false, true)
      _o10046[_o10050]:UpdateState(true, true)
    end
    local function _o10051()
      MemoryLibrary:CarryFeature("Reset_Trial_Run")
      _o10046["Reset_Trial_Run"]:UpdateName("Stop Trial Run")
      Maid.TrialReset = task.spawn(function()
        local _o10052 = {}
        task.wait(3)
        while true do
          local _o10053 = DeepwokenLibrary:IsInCharacterCreator()
          if _o10053 and not _o10052.Build then
            _o10052.Build = true
            _o10049("Enable_Auto_Build")
          elseif game.PlaceId == DeepwokenLibrary.PlaceIds.TrialOfOne and not _o10052.Trial then
            _o10052.Trial = true
            _o10049("Enable_Auto_Trial_Of_One")
          end
          if _o10046["Auto_Invest_Points"].State and not _o10053 then
            local _o10054 = {}
            for _o10055, _o10056 in DeepwokenLibrary.BuilderAttributes do
              if DeepwokenLibrary:IsAttributeOpen(_o10056, 100) and DeepwokenLibrary:IsTrainingReady(_o10056) then
                table.insert(_o10054, _o10056)
              end
            end
            if #_o10054 > 0 then
              DeepwokenLibrary:TrainAttribute(_o10054[math.random(#_o10054)])
            end
          end
          task.wait(1)
        end
      end)
    end
    if Maid.TrialReset then
      _o10048()
      return
    end
    if _o10047 then
      _o10051()
      return
    end
    NonomyLibrary:Dialog({Title = NonomyLibrary.Settings.Title, Description = "Wipe this slot, roll a random Minityrsa build and run the Trial of One?", Buttons = {{Name = "Confirm", Callback = function()
      MemoryLibrary:Set("Random Build", {Spawn = "Minityrsa"})
      MemoryLibrary:Set("Trial Reset", true)
      _o10046["Wipe_Slot"]:RunCallback()
      MemoryLibrary:Set("Trial Reset", nil)
      _o10051()
    end}, {Name = "Cancel"}}})
  end}, "WriteHere")
  Sections[_o10045]:CheckBox({Name = "Auto Invest Points", Default = true, Callback = function(_o10057)
  end}, "WriteHere")
end
_o8389["Games/Deepwoken/Library/DeepwokenBypass.lua"] = function(...)
  for _o10058, _o10059 in Utility:GetPlayer():GetDescendants() do
    if _o10059.Name == "ClientManager" then
      pcall(_o10059.Destroy, _o10059)
    end
  end
  if getgenv()["cbadfa82-c1bf-4c04-9325-790effffefd3"] then
    return
  end
  local function _o10060()
    for _o10061, _o10062 in getgc(true) do
      if type(_o10062) == "table" and type(rawget(_o10062, 1)) == "function" and type(rawget(_o10062, 2)) == "function" and islclosure(_o10062[1]) and debug.info(_o10062[1], "s"):find("KeyHandler") then
        return _o10062
      end
    end
  end
  local _o10063 = _o10060()
  while not _o10063 do
    task.wait(0.5)
    _o10063 = _o10060()
  end
  getgenv()["cbadfa82-c1bf-4c04-9325-790effffefd3"] = true
  local _o10064
  _o10064 = hookfunction(_o10063[1], function(...)
    local _o10065 = {...}
    if table.find(_o10065, 30195.341357415226) or table.find(_o10065, "Hell") then
      return coroutine.yield()
    end
    return _o10064(...)
  end)
  local _o10066, _o10067, _o10068 = require(Services.ReplicatedStorage:WaitForChild("EffectReplicator")), 5735553160, nil
  _o10068 = hookfunction(_o10066.HasAny, function(_o10069, _o10070, ...)
    if _o10070 == "PrepareTP" then
      local _o10071 = getcallingscript()
      local _o10072, _o10073 = _o10071 and _o10071.Name == "ClientPhysics" and Utility:GetHumanoidRootPart(), game.PlaceId == _o10067 and Services.Workspace.FallenPartsDestroyHeight - 10 or -100
      if _o10072 and _o10072.Position.Y >= _o10073 then
        return true
      end
    end
    return _o10068(_o10069, _o10070, ...)
  end)
  local _o10074, _o10075, _o10076
  _o10075 = hookmetamethod(game, "__namecall", newcclosure(function(_o10077, ...)
    if checkcaller() then
      return _o10075(_o10077, ...)
    end
    local _o10078 = getcallingscript()
    if _o10078 and (_o10078.Name == "BackpackClient" or _o10078.Name == "SeaClient") then
      return _o10075(_o10077, ...)
    end
    local _o10079 = getnamecallmethod()
    if _o10077 == Services.RunService and _o10079 == "IsStudio" then
      return true
    elseif _o10079 == "Raycast" and _o10074 and _o10078 and _o10078.Name == "ClientPhysics" then
      if select(3, ...) == _o10074.geomParams then
        return nil
      end
    elseif _o10079 == "FireServer" then
      local _o10080 = {...}
      if typeof(_o10080[1]) == "table" and typeof(_o10080[2]) == "table" and #_o10080[1] == 2 then
        return coroutine.yield()
      end
    end
    return _o10075(_o10077, ...)
  end))
  _o10076 = hookfunction(game.Destroy, function(_o10081)
    if typeof(_o10081) == "Instance" and _o10081.Name == "CharacterHandler" then
      return coroutine.yield()
    end
    return _o10076(_o10081)
  end)
  task.spawn(function()
    local _o10082 = filtergc("table", {Keys = {"geomParams", "SolidFilter"}}, true)
    while not _o10082 do
      task.wait(1)
      _o10082 = filtergc("table", {Keys = {"geomParams", "SolidFilter"}}, true)
    end
    _o10074 = _o10082
  end)
end
_o8389["Games/Deepwoken/Library/TalentData.lua"] = function(...)
  local _o10083 = {}
  _o10083.Cards = {["A World Without Song"] = {Rarity = "Advanced", Stats = {ElementWind = 75}, Talents = {"Silencer's Blade"}}, ["Absolute Pitch"] = {Rarity = "Advanced", Stats = {Intelligence = 100}}, ["Absolute Radiance"] = {Rarity = "Oath", Talents = {"Oath: Dawnwalker"}, Notes = {"One of: Pay 60 Medallions or Pay 10 Knowledge"}}, ["Acceleration Points"] = {Rarity = "Oath", Talents = {"Oath: Jetstriker"}}, ["Action Surge"] = {Rarity = "Common", Stats = {Agility = 70}}, ["Adept Bloodrender"] = {Rarity = "Common", Stats = {ElementBlood = 20}, Talents = {"Bloodrender"}}, ["Adept Flamecharmer"] = {Rarity = "Common", Stats = {ElementFire = 20}, Talents = {"Flamecharmer"}}, ["Adept Frostdrawer"] = {Rarity = "Common", Stats = {ElementIce = 20}, Talents = {"Frostdrawer"}}, ["Adept Galebreather"] = {Rarity = "Common", Stats = {ElementWind = 20}, Talents = {"Galebreather"}}, ["Adept Ironsinger"] = {Rarity = "Common", Stats = {ElementMetal = 20}, Talents = {"Ironsinger"}}, ["Adept Shadowcaster"] = {Rarity = "Common", Stats = {ElementShadow = 20}, Talents = {"Shadowcaster"}}, ["Adept Thundercaller"] = {Rarity = "Common", Stats = {ElementLightning = 20}, Talents = {"Thundercaller"}}, ["Aerogliding"] = {Rarity = "Rare", Stats = {Agility = 30, ElementWind = 35}}, ["After Cut"] = {Rarity = "Common", Stats = {ElementWind = 40}}, ["Against All Odds"] = {Rarity = "Common", Stats = {Willpower = 65}}, ["Agility Unbounded"] = {Rarity = "Common", Stats = {Agility = 75}, Notes = {"Objective: Speak to Windrunner"}}, ["Agitating Spark"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Air Pressure"] = {Rarity = "Common", Stats = {Agility = 20, ElementWind = 50}}, ["All Above, Gods Below"] = {Rarity = "Advanced", Stats = {Intelligence = 100, Willpower = 100}, Talents = {"All the Dead Gods"}}, ["All Knowing"] = {Rarity = "Rare", Stats = {Intelligence = 60}, Notes = {"Mantra: Prediction"}}, ["All the Dead Gods"] = {Rarity = "Rare", Stats = {Intelligence = 40, Willpower = 65}}, ["All-Seeing Eye"] = {Rarity = "Oath", Talents = {"Oath: Blindseer"}, Notes = {"One of: Help 4 Pathfinders escape the Depths or Pay 10 Knowledge"}}, ["Amplified Rage"] = {Rarity = "Common", Stats = {ElementLightning = 35}, Talents = {"Electrify"}, Exclusive = {"Amplified Reflexes"}}, ["Amplified Reflexes"] = {Rarity = "Common", Stats = {ElementLightning = 35}, Talents = {"Electrify"}, Exclusive = {"Amplified Rage"}}, ["An Ironsinger's Instinct"] = {Rarity = "Rare", Stats = {ElementMetal = 75}}, ["Anchor Shock"] = {Rarity = "Oath", Talents = {"Oath: Blightsurger"}, Notes = {"Objective: Use Sovereign State while in combat 67 times"}}, ["Ankle Cutter"] = {Rarity = "Oath", Talents = {"Oath: Silentheart"}, Notes = {"One of: X amount of Attunement Trainers or Pay 10 Knowledge to the Dreadstar"}}, ["Another Man's Trash"] = {Rarity = "Advanced", Stats = {Agility = 10, Charisma = 35}, Talents = {"Cap Artist", "Pickpocket"}}, ["Antithetic Salts"] = {Rarity = "Oath", Talents = {"Oath: Saltchemist"}, Notes = {"One of: Craft Pluripotent Alloy,Vibrant Gem,Stardust or  Pay 10 Knowledge"}}, ["Apothecary"] = {Rarity = "Common", Stats = {Intelligence = 10}, Notes = {"Objective: Interact with a cauldron"}}, ["Apparitions"] = {Rarity = "Common", Stats = {ElementWind = 50}, Talents = {"Haunted Path: Specter"}}, ["Approaching Singularity"] = {Rarity = "Common", Stats = {Intelligence = 80}}, ["Arc Module: Dash"] = {Rarity = "Oath", Talents = {"Oath: Arcwarder"}}, ["Arc Module: Eject"] = {Rarity = "Oath", Talents = {"Oath: Arcwarder"}, Notes = {"One of: Chaser or Ethiron or Pay 10 Knowledge"}}, ["Arc Module: Enhance"] = {Rarity = "Oath", Talents = {"Oath: Arcwarder"}, Notes = {"One of: Chaser or Ethiron or Pay 10 Knowledge"}}, ["Arc Module: Guard"] = {Rarity = "Oath", Talents = {"Oath: Arcwarder"}, Notes = {"One of: Chaser or Ethiron or Pay 10 Knowledge"}}, ["Arc Module: Leap"] = {Rarity = "Oath", Talents = {"Oath: Arcwarder"}, Notes = {"One of: Chaser or Ethiron or Pay 10 Knowledge"}}, ["Arc Module: Null"] = {Rarity = "Oath", Talents = {"Oath: Arcwarder"}, Notes = {"One of: Chaser or Ethiron or Pay 10 Knowledge"}}, ["Ardour Scream"] = {Rarity = "Common", Notes = {"One of: Willpower 40 and Strength 15 Murmur: Ardour or Oath: Soulbreaker or Broodplate"}}, ["Armor Conserver"] = {Rarity = "Common", Power = 8}, ["Armor Piercing"] = {Rarity = "Rare", Notes = {"Quest: Trig Quest", "One of: Greatcannon or Pistol or Rifle"}}, ["Aromatic Salts"] = {Rarity = "Oath", Talents = {"Oath: Saltchemist"}, Notes = {"One of: Craft Pluripotent Alloy,Vibrant Gem,Stardust or  Pay 10 Knowledge"}}, ["Artisan Chef"] = {Rarity = "Common", Stats = {Charisma = 15, Intelligence = 25}, Notes = {"Objective: Cook 50 Food items (batch cooking does not count)."}}, ["Artisan's Blade"] = {Rarity = "Common", Stats = {ElementMetal = 45}, Talents = {"Gilded Path: Scrapsinger"}}, ["Ash Ember"] = {Rarity = "Common", Stats = {ElementFire = 90}}, ["Audacity"] = {Rarity = "Advanced", Stats = {Charisma = 100, Strength = 50}}, ["Authority Intimidation"] = {Rarity = "Common", Power = 10, Stats = {ElementLightning = 60}}, ["Azure Flames"] = {Rarity = "Common", Power = 15, Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Barber's Skillset"] = {Rarity = "Oath", Talents = {"Oath: Fadetrimmer"}}, ["Battery Sapper"] = {Rarity = "Common", Stats = {ElementLightning = 60, ElementShadow = 25}, Talents = {"Surge Path: Unstable Capacitor"}}, ["Battle Tendency"] = {Rarity = "Common", Stats = {Fortitude = 15, Willpower = 15}}, ["Bear Trap"] = {Rarity = "Common", Power = 10, Notes = {"Objective: Purchase in Shop", "Memento: Berserker"}}, ["Behind You"] = {Rarity = "Common", Stats = {Agility = 40, Intelligence = 70}, Talents = {"Keen Recovery"}}, ["Berserk"] = {Rarity = "Common", Notes = {"Memento: Berserker"}}, ["Biotic Salts"] = {Rarity = "Oath", Talents = {"Oath: Saltchemist"}, Notes = {"One of: Craft Pluripotent Alloy,Vibrant Gem,Stardust or  Pay 10 Knowledge"}}, ["Blackhole"] = {Rarity = "Common", Power = 13, Stats = {ElementShadow = 60}, Talents = {"Singularity"}}, ["Blade Dancer"] = {Rarity = "Common", Stats = {Agility = 25}}, ["Blade's Edge"] = {Rarity = "Common", Stats = {WeaponMedium = 30}, Notes = {"Weapon type: Spear"}}, ["Blight Pierce"] = {Rarity = "Oath", Talents = {"Oath: Blightsurger"}, Notes = {"Objective: Use Sovereign State while in combat 37 times"}}, ["Blighted Song"] = {Rarity = "Common", Stats = {ElementShadow = 1, Fortitude = 10}, Notes = {"Mantra: Shadow Chains"}}, ["Blighted Touch"] = {Rarity = "Oath", Talents = {"Oath: Blightsurger"}, Notes = {"Objective: Use Sovereign State while in combat 22 times"}}, ["Blightlash"] = {Rarity = "Oath", Talents = {"Oath: Blightsurger"}, Notes = {"Objective: Use Sovereign State while in combat 82 times"}}, ["Blood and Iron"] = {Rarity = "Common", Stats = {ElementBlood = 40, ElementMetal = 40}}, ["Blood Bag"] = {Rarity = "Common", Stats = {ElementBlood = 20}}, ["Blood Bank"] = {Rarity = "Common", Stats = {Charisma = 40, ElementBlood = 80}, Talents = {"Manipulator"}}, ["Blood Thirsty"] = {Rarity = "Common", Stats = {Agility = 45}}, ["Blood Transfusion"] = {Rarity = "Rare", Stats = {ElementBlood = 60}}, ["Bloodiron Spirit"] = {Rarity = "Rare"}, ["Bloodrend Unbounded"] = {Rarity = "Common", Stats = {ElementBlood = 75}, Talents = {"Master Bloodrender"}, Notes = {"Slay: Any humanoid boss"}}, ["Bloodrender"] = {Rarity = "Common", Stats = {ElementBlood = 1}}, ["Bloodwarden's Sense"] = {Rarity = "Common", Stats = {ElementBlood = 30}}, ["Blossoming Darkness"] = {Rarity = "Common", Stats = {ElementShadow = 40}, Notes = {"Mantra: Shadow Roar"}}, ["Bodkin Arrow"] = {Rarity = "Rare", Stats = {Strength = 55}, Notes = {"Weapon type: Bow"}}, ["Boiling Point"] = {Rarity = "Common", Talents = {"Flashboil"}}, ["Both Ends"] = {Rarity = "Common", Stats = {WeaponMedium = 30}, Notes = {"Weapon type: Staff"}}, ["Bottom Freeze"] = {Rarity = "Common", Stats = {ElementIce = 25}, Notes = {"Mantra: Ice Daggers"}}, ["Braced Collapse"] = {Rarity = "Common", Stats = {Fortitude = 25}}, ["Brain Death"] = {Rarity = "Common", Stats = {ElementBlood = 40, ElementWind = 40}}, ["Brain Rattler"] = {Rarity = "Common", Stats = {WeaponMedium = 50}, Notes = {"Weapon type: Club"}}, ["Brassneck"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Berserker"}}, ["Brazen Blow"] = {Rarity = "Common", Stats = {WeaponHeavy = 30}, Notes = {"Weapon type: Greataxe"}}, ["Breathing Exercise"] = {Rarity = "Common", Stats = {Willpower = 5}}, ["Breathing Impact"] = {Rarity = "Common", Stats = {ElementWind = 30}}, ["Brick Wall"] = {Rarity = "Advanced", Stats = {Fortitude = 100, Willpower = 100}, Talents = {"Perseverance"}}, ["Broken Ankles"] = {Rarity = "Common", Stats = {Strength = 70}}, ["Bruiser's Mixup"] = {Rarity = "Common", Notes = {"Weapon type: Fists"}}, ["Brutal Momentum"] = {Rarity = "Common", Power = 5, Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}}, ["Bulldozer"] = {Rarity = "Rare", Notes = {"Objective: Purchase in Shop", "Memento: Berserker"}}, ["Bulletproof"] = {Rarity = "Common", Notes = {"Quest: Trig Quest", "One of: Fortitude 20 or Weapon 20"}}, ["Burning Puppets"] = {Rarity = "Common", Stats = {ElementFire = 40, ElementShadow = 40}, Talents = {"Wraith Path: Twisted Puppets"}}, ["Burning Sacrifice"] = {Rarity = "Rare", Stats = {ElementFire = 40, ElementShadow = 40}, Talents = {"Wraith Path: Twisted Puppets", "Emperor Flame"}}, ["Burnout"] = {Rarity = "Common", Stats = {ElementBlood = 60, ElementFire = 65}}, ["Callout"] = {Rarity = "Common", Stats = {Charisma = 20}}, ["Cap Artist"] = {Rarity = "Common", Stats = {Agility = 25, Charisma = 5}}, ["Captain Etrea"] = {Rarity = "Common", Stats = {Fortitude = 20, Strength = 30}, Talents = {"Moving Fortress"}, Notes = {"Weapon type: Fist"}}, ["Carnivore"] = {Rarity = "Rare", Stats = {Strength = 5, Willpower = 5}}, ["Catalytic Strike"] = {Rarity = "Common", Stats = {ElementLightning = 50}, Talents = {"Surge Path: Unstable Capacitor"}}, ["Cauterized Wounds"] = {Rarity = "Common", Power = 5, Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Celebrity"] = {Rarity = "Common", Stats = {Charisma = 40}}, ["Chain Reaction"] = {Rarity = "Common", Stats = {Intelligence = 80}, Notes = {"Objective: Interact with a cauldron"}}, ["Chainlash"] = {Rarity = "Oath", Talents = {"Oath: Chainwarden"}, Notes = {"One of: 2 Players with Hunted Authority reputation or Humanoid Bosses or Pay 10 Knowledge"}}, ["Champion's Regalia"] = {Rarity = "Rare", Stats = {Strength = 25}}, ["Chaotic Charm"] = {Rarity = "Common", Stats = {Charisma = 55}, Talents = {"Charismatic Cast"}}, ["Charged Return"] = {Rarity = "Common", Stats = {Strength = 15, Willpower = 20}}, ["Charisma Unbounded"] = {Rarity = "Common", Stats = {Charisma = 75}, Notes = {"Quest: Diver Apprentice"}}, ["Charismatic Cast"] = {Rarity = "Common", Stats = {Charisma = 25}}, ["Cheap Shot"] = {Rarity = "Rare", Stats = {Agility = 65}}, ["Cheap Trick"] = {Rarity = "Oath", Talents = {"Oath: Visionshaper"}, Notes = {"One of: Pay 10 Knowledge"}}, ["Chemistry Kit"] = {Rarity = "Common", Stats = {Intelligence = 25}, Notes = {"Objective: Interact with a cauldron"}}, ["Chilling Flourish"] = {Rarity = "Common", Stats = {ElementIce = 30}}, ["Chorus of Souls"] = {Rarity = "Advanced", Stats = {ElementBlood = 30, ElementFire = 30, ElementIce = 30, ElementLightning = 30, ElementMetal = 30, ElementShadow = 30, ElementWind = 30}, Talents = {"Oath: Oathless"}}, ["Chronostasis"] = {Rarity = "Rare", Power = 13}, ["Closed Circuit"] = {Rarity = "Common", Stats = {ElementLightning = 50}, Talents = {"Surge Path: Unstable Capacitor"}}, ["Cold Blooded"] = {Rarity = "Common", Stats = {ElementBlood = 40, ElementIce = 40}}, ["Cold Front"] = {Rarity = "Common", Power = 10, Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}}, ["Collapsed Lung"] = {Rarity = "Advanced", Stats = {Strength = 100}}, ["Comeback Kid"] = {Rarity = "Common", Power = 8}, ["Command: Live"] = {Rarity = "Common", Stats = {Charisma = 75}, Talents = {"Vow of Mastery"}}, ["Command: Summon"] = {Rarity = "Advanced", Stats = {Charisma = 80}, Talents = {"Vow of Mastery"}}, ["Composite Path: Alloyblood"] = {Rarity = "Common", Stats = {ElementBlood = 50, ElementMetal = 50}, Exclusive = {"Gilded Path: Scrapsinger"}}, ["Concussion"] = {Rarity = "Rare", Stats = {Fortitude = 15, Strength = 20}}, ["Concussive Flash"] = {Rarity = "Common", Stats = {ElementFire = 30, Strength = 25}, Notes = {"Mantra: Flame Blind"}}, ["Concussive Force"] = {Rarity = "Common", Stats = {Strength = 15}}, ["Condensation Drip"] = {Rarity = "Common", Stats = {ElementIce = 15, Intelligence = 20}}, ["Conditioned Runner"] = {Rarity = "Advanced", Stats = {Agility = 25}, Talents = {"Endurance Runner", "Scaredy Cat"}}, ["Conditioned Swimmer"] = {Rarity = "Common"}, ["Conductor's Cable"] = {Rarity = "Common", Stats = {ElementMetal = 75}, Talents = {"Rending Needle: Conductor"}}, ["Conquer your Fears"] = {Rarity = "Common", Stats = {Willpower = 10}, Talents = {"Breathing Exercise"}}, ["Controlled Combustion"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Cook's Kit"] = {Rarity = "Common", Stats = {Fortitude = 5}}, ["Cool Head"] = {Rarity = "Common", Notes = {"Memento: Saint Jay"}}, ["Cornered Fool"] = {Rarity = "Common", Stats = {Charisma = 85}, Notes = {"Mantra: Taunt"}}, ["Corpse Explosion"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Counter Spin"] = {Rarity = "Common", Stats = {WeaponMedium = 35}, Notes = {"Weapon type: Staff"}}, ["Crimson Fountain"] = {Rarity = "Common", Stats = {ElementBlood = 35}}, ["Crippling Comeuppance"] = {Rarity = "Advanced", Stats = {Agility = 100}, Notes = {"Mantra: Revenge"}}, ["Critical Engine"] = {Rarity = "Common", Stats = {Intelligence = 90}}, ["Critical Mass"] = {Rarity = "Common", Stats = {ElementBlood = 45, ElementFire = 45}}, ["Cryonis"] = {Rarity = "Common", Notes = {"Slay: Shogun of the Prophet's Guard", "Memento: Saint Jay"}}, ["Crystal Shrapnel"] = {Rarity = "Common", Stats = {ElementIce = 60}, Talents = {"Glass Path: Crystallization"}}, ["Cult of Personality"] = {Rarity = "Common", Stats = {Charisma = 90}}, ["Cut to the Chase"] = {Rarity = "Rare", Stats = {Agility = 60}}, ["Cyclical Exsanguination"] = {Rarity = "Common", Stats = {ElementBlood = 65}, Talents = {"Sow and Mend"}}, ["Cyclone Blade"] = {Rarity = "Common", Stats = {Agility = 30, ElementWind = 55}, Talents = {"Air Pressure"}}, ["Dancing Guard"] = {Rarity = "Common", Stats = {Fortitude = 55}}, ["Dancing Steps"] = {Rarity = "Common", Power = 8, Stats = {ElementFire = 35}}, ["Dark God"] = {Rarity = "Common", Stats = {ElementShadow = 20}}, ["Dark Hours"] = {Rarity = "Common", Stats = {ElementShadow = 35}}, ["Dark Receiver"] = {Rarity = "Common", Stats = {ElementLightning = 40, ElementShadow = 40}, Talents = {"Static Link"}}, ["Dark Replenishment"] = {Rarity = "Common", Stats = {ElementShadow = 50, Intelligence = 25}, Talents = {"Dark God"}}, ["Dark Rift"] = {Rarity = "Rare", Stats = {ElementShadow = 60}, Talents = {"Dark Hours"}}, ["Dark Synergy"] = {Rarity = "Common", Stats = {ElementShadow = 45}, Talents = {"Dark God"}}, ["Dark Waltz"] = {Rarity = "Common", Stats = {ElementShadow = 90}}, ["Dazing Finisher"] = {Rarity = "Advanced", Stats = {Charisma = 55}, Talents = {"Charismatic Cast", "Chaotic Charm", "Lasting Charisma", "Tough Love"}, Exclusive = {"Bulldozer"}}, ["Death From Above"] = {Rarity = "Oath", Talents = {"Oath: Starkindred"}, Notes = {"One of: Sinners Abaddon, Minos, and Astaroth or Pay 10 Knowledge to Samael"}}, ["Decisive Blow"] = {Rarity = "Common", Talents = {"Knife's Journey"}}, ["Decisive Winds"] = {Rarity = "Oath", Talents = {"Oath: Jetstriker"}}, ["Deep Wound"] = {Rarity = "Common", Stats = {Agility = 35}}, ["Defensive Reprisal"] = {Rarity = "Common", Stats = {Fortitude = 65}}, ["Defensive Stance"] = {Rarity = "Common", Stats = {WeaponLight = 50}, Notes = {"Weapon type: Rapier"}}, ["Defensive Sweep"] = {Rarity = "Common", Stats = {WeaponMedium = 50}, Notes = {"Weapon type: Spear"}}, ["Defiance"] = {Rarity = "Rare", Notes = {"One of: Power 15 Purchase in Shop Berserker"}}, ["Denial Repulse"] = {Rarity = "Rare", Power = 15, Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Depressive State"] = {Rarity = "Rare", Stats = {Charisma = 90, Willpower = 90}, Talents = {"Guilt Trip", "Rage Bait"}}, ["Destructive Recovery"] = {Rarity = "Rare", Notes = {"Slay: Dravik, The Rat King", "Memento: Saint Jay"}}, ["Dirty Boxing"] = {Rarity = "Rare", Stats = {Agility = 25}, Notes = {"Weapon type: Fists"}}, ["Disbelief"] = {Rarity = "Common", Stats = {Willpower = 25}}, ["Discharge"] = {Rarity = "Common", Stats = {ElementLightning = 15, WeaponLight = 20}}, ["Discovery of Fire"] = {Rarity = "Common", Stats = {ElementLightning = 50}}, ["Dispatch"] = {Rarity = "Common", Stats = {WeaponMedium = 55}, Talents = {"Bear Trap"}, Notes = {"Weapon type: Club"}}, ["Donation Drive"] = {Rarity = "Common", Stats = {Charisma = 55, ElementBlood = 50}, Talents = {"Manipulator"}}, ["Down Comes the Claw"] = {Rarity = "Common", Stats = {Agility = 75}}, ["Down to your Level"] = {Rarity = "Common", Stats = {Fortitude = 60}}, ["Dragon's Song"] = {Rarity = "Common"}, ["Dread Fighter"] = {Rarity = "Oath", Talents = {"Oath: Silentheart"}, Notes = {"One of: X amount of Attunement Trainers or Pay 10 Knowledge to the Dreadstar"}}, ["Driving Impact"] = {Rarity = "Common", Stats = {WeaponMedium = 30}, Notes = {"Weapon type: Spear"}}, ["Duelist's Lunge"] = {Rarity = "Common", Stats = {WeaponLight = 30}, Notes = {"Weapon type: Rapier"}}, ["Dustlunge"] = {Rarity = "Advanced", Stats = {Agility = 90}, Talents = {"Lowstride", "Unseen Threat", "Deep Wound", "Lights Out"}}, ["Echoing Lunatic"] = {Rarity = "Common", Stats = {Willpower = 55}, Talents = {"Ardour Scream"}}, ["Electrify"] = {Rarity = "Common", Stats = {ElementLightning = 25}}, ["Electrolyte"] = {Rarity = "Common", Stats = {ElementBlood = 40, ElementLightning = 40}}, ["Elemental Mentalist"] = {Rarity = "Common", Stats = {Charisma = 80, Intelligence = 40}, Talents = {"Charismatic Cast"}, Exclusive = {"Tough Love"}}, ["Embolism"] = {Rarity = "Common", Stats = {ElementBlood = 65}, Talents = {"Sow and Mend"}}, ["Emergency Reserves"] = {Rarity = "Common", Stats = {Willpower = 80}}, ["Emperor Flame"] = {Rarity = "Common", Stats = {ElementFire = 60}, Talents = {"Agitating Spark"}}, ["Empowered Eruption"] = {Rarity = "Common", Stats = {ElementFire = 50}, Talents = {"Eruption Path: Lava Serpent"}}, ["Encore"] = {Rarity = "Rare", Stats = {Charisma = 40}, Notes = {"Mantra: Sing"}}, ["Endurance Runner"] = {Rarity = "Common", Stats = {Agility = 25, Fortitude = 25}}, ["Energy Siphon"] = {Rarity = "Common", Stats = {ElementShadow = 60}, Talents = {"Blackhole", "Singularity"}}, ["Enhanced Flow"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Berserker"}}, ["Enrage"] = {Rarity = "Common", Stats = {Charisma = 65}, Talents = {"Encore"}, Notes = {"Objective: Wipe with the Strange Merchant Memento"}}, ["Entropy Link"] = {Rarity = "Oath", Talents = {"Oath: Linkstrider"}, Notes = {"Objective: Linkstrider Progression"}}, ["Eruption Path: Lava Serpent"] = {Rarity = "Common", Stats = {ElementFire = 40}, Exclusive = {"Flashboil", "The Final Act", "Wraith Path: Twisted Puppets", "Exotherm Path: Sanguine Blaze"}}, ["Ether Absorption"] = {Rarity = "Common", Stats = {Intelligence = 15}}, ["Ether Blade"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Strange Merchant"}}, ["Ether Overdrive"] = {Rarity = "Advanced", Stats = {Intelligence = 90}}, ["Ether Proselyte"] = {Rarity = "Oath", Talents = {"Oath: Saintsworn"}, Notes = {"One of: The Doom of Caeranthil or Interluminary Parasol or Pay 10 Knowledge"}}, ["Eureka"] = {Rarity = "Rare", Stats = {Intelligence = 30}}, ["Evasive Expert"] = {Rarity = "Rare", Power = 5, Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Everchanging Aegis"] = {Rarity = "Rare", Stats = {Intelligence = 25}}, ["Execution"] = {Rarity = "Rare", Stats = {WeaponLight = 90}, Notes = {"Weapon type: Pistol", "One of: Medium Weapon 90 or Heavy Weapon 90"}, Exclusive = {"Hip Shooter"}}, ["Exoskeleton"] = {Rarity = "Rare", Power = 10, Notes = {"Objective: Purchase in Shop", "Memento: Berserker"}}, ["Exotherm Path: Sanguine Blaze"] = {Rarity = "Common", Stats = {ElementBlood = 40, ElementFire = 40}, Exclusive = {"Azure Flames", "Eruption Path: Lava Serpent", "Wraith Path: Twisted Puppets"}}, ["Exothermic Finish"] = {Rarity = "Common", Stats = {ElementBlood = 60, ElementFire = 80}}, ["Expert Bloodrender"] = {Rarity = "Common", Stats = {ElementBlood = 30}, Talents = {"Adept Bloodrender"}}, ["Expert Flamecharmer"] = {Rarity = "Common", Stats = {ElementFire = 30}, Talents = {"Adept Flamecharmer"}}, ["Expert Frostdrawer"] = {Rarity = "Common", Stats = {ElementIce = 30}, Talents = {"Adept Frostdrawer"}}, ["Expert Galebreather"] = {Rarity = "Common", Stats = {ElementWind = 30}, Talents = {"Adept Galebreather"}}, ["Expert Ironsinger"] = {Rarity = "Common", Stats = {ElementMetal = 30}, Talents = {"Adept Ironsinger"}}, ["Expert Shadowcaster"] = {Rarity = "Common", Stats = {ElementShadow = 30}, Talents = {"Adept Shadowcaster"}}, ["Expert Thundercaller"] = {Rarity = "Common", Stats = {ElementLightning = 30}, Talents = {"Adept Thundercaller"}}, ["Explosive Efficiency"] = {Rarity = "Common", Talents = {"Hot Potato"}}, ["Explosive Finish"] = {Rarity = "Common", Power = 10, Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Explosive Rage"] = {Rarity = "Common", Stats = {ElementFire = 40, ElementShadow = 40}, Talents = {"Wraith Path: Twisted Puppets"}}, ["Exposed Durability"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Berserker"}}, ["Face Cutter"] = {Rarity = "Rare", Stats = {WeaponMedium = 75}, Talents = {"Spine Cutter"}, Notes = {"Weapon type: Twinblade"}}, ["Fan the Flames"] = {Rarity = "Common", Stats = {ElementFire = 40}, Talents = {"Inhale"}}, ["Fast Blade"] = {Rarity = "Common", Stats = {Agility = 20}}, ["Fear the Dark"] = {Rarity = "Common", Stats = {ElementShadow = 50}}, ["Finishing Touch"] = {Rarity = "Common", Stats = {Agility = 50, WeaponLight = 40}, Notes = {"Weapon type: Dagger"}}, ["First Blood"] = {Rarity = "Common", Stats = {ElementBlood = 10}}, ["First Interrogation"] = {Rarity = "Common", Stats = {ElementLightning = 65}, Talents = {"Resolve Crusher"}}, ["Fishman"] = {Rarity = "Rare"}, ["Fists of Fortitude"] = {Rarity = "Rare", Stats = {Fortitude = 20, WeaponLight = 20}, Notes = {"Weapon type: Fists"}, Exclusive = {"Orbital Ice"}}, ["Flame Within"] = {Rarity = "Common", Notes = {"Memento: Flame Worshipper"}}, ["Flamecharm Unbounded"] = {Rarity = "Common", Stats = {ElementFire = 75}, Talents = {"Master Flamecharmer"}, Notes = {"Slay: Any humanoid boss"}}, ["Flamecharmer"] = {Rarity = "Common", Stats = {ElementFire = 1}}, ["Flamewalker"] = {Rarity = "Common", Power = 5, Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Flaming Flourish"] = {Rarity = "Common", Stats = {ElementFire = 30}}, ["Flash Point"] = {Rarity = "Common", Stats = {ElementFire = 55}, Talents = {"Eruption Path: Lava Serpent"}}, ["Flashboil"] = {Rarity = "Common", Stats = {ElementFire = 30, ElementIce = 30}, Exclusive = {"Eruption Path: Lava Serpent", "Glass Path: Crystallization", "Wraith Path: Twisted Puppets"}}, ["Float Like a Butterfly"] = {Rarity = "Oath", Talents = {"Oath: Bladeharper"}, Notes = {"Slay: Mind Reflection 3 times"}}, ["Flow State"] = {Rarity = "Oath", Talents = {"Oath: Silentheart"}, Notes = {"One of: \"X amount of Attunement Trainers or Pay 10 Knowledge to the Dreadstar"}}, ["Flying Swiftkick"] = {Rarity = "Common", Talents = {"Swiftkick Prodigy"}}, ["Foolish Outburst"] = {Rarity = "Common", Stats = {Intelligence = 50}}, ["Formless"] = {Rarity = "Oath", Talents = {"Oath: Soulbreaker"}, Notes = {"Objective: Talk to X amount of Shrine's"}}, ["Fortitude Unbounded"] = {Rarity = "Common", Stats = {Fortitude = 75}, Notes = {"Objective: Speak to Brutus"}}, ["Fragile Freeze"] = {Rarity = "Common", Notes = {"Slay: True Heart of Enmity", "Memento: Saint Jay"}}, ["Freezing Wight"] = {Rarity = "Common", Stats = {ElementIce = 40}, Talents = {"Haunted Gale"}}, ["Frenzied Dance"] = {Rarity = "Common", Stats = {WeaponLight = 50}, Notes = {"Weapon type: Rapier"}}, ["Fried Circuits"] = {Rarity = "Common", Stats = {ElementLightning = 60}, Talents = {"Surge Path: Unstable Capacitor"}}, ["Frost Buster"] = {Rarity = "Common", Power = 5, Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}}, ["Frostbite"] = {Rarity = "Common", Power = 10, Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}}, ["Frostdraw Unbounded"] = {Rarity = "Common", Stats = {ElementIce = 75}, Talents = {"Master Frostdrawer"}, Notes = {"Slay: Any humanoid boss"}}, ["Frostdrawer"] = {Rarity = "Common", Stats = {ElementIce = 1}}, ["Frozen Anchor"] = {Rarity = "Common", Power = 10, Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}}, ["Frozen Legs"] = {Rarity = "Rare", Power = 20, Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}}, ["Frozen Pin-Cushion"] = {Rarity = "Rare", Stats = {ElementIce = 60}, Notes = {"Mantra: Ice Daggers"}}, ["Frozen Web"] = {Rarity = "Common", Stats = {ElementIce = 40, ElementLightning = 40}, Talents = {"Static Link"}}, ["Fulgurite Formation"] = {Rarity = "Common", Stats = {ElementIce = 50, ElementLightning = 50}, Talents = {"Glass Path: Crystallization", "Surge Path: Unstable Capacitor"}}, ["Full Reset"] = {Rarity = "Common", Power = 16, Notes = {"Objective: Obtain a Resonance"}}, ["Gale Trap"] = {Rarity = "Common", Stats = {ElementWind = 50}, Talents = {"Wind Step"}}, ["Galebreathe Unbounded"] = {Rarity = "Common", Stats = {ElementWind = 75}, Talents = {"Master Galebreather"}, Notes = {"Slay: Any humanoid boss"}}, ["Galebreather"] = {Rarity = "Common", Stats = {ElementWind = 1}}, ["Gathering Electricity"] = {Rarity = "Common", Stats = {ElementLightning = 65}, Talents = {"Static Blade"}, Notes = {"Weapon type: Medium Weapon", "One of: Strength 25 or Agility 25"}}, ["Ghost"] = {Rarity = "Advanced", Stats = {Agility = 40}, Talents = {"Swift Rebound", "Evasive Expert", "Risky Moves"}}, ["Gilded Path: Scrapsinger"] = {Rarity = "Common", Stats = {ElementMetal = 35}, Exclusive = {"Composite Path: Alloyblood"}}, ["Give and Take"] = {Rarity = "Common", Stats = {Charisma = 35}}, ["Glacial Coasting"] = {Rarity = "Common", Power = 20, Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}}, ["Glacial Mobility"] = {Rarity = "Common", Stats = {Agility = 20, ElementIce = 20}, Notes = {"Mantra: Ice Blade"}}, ["Glass Path: Crystallization"] = {Rarity = "Common", Stats = {ElementIce = 40}, Exclusive = {"Unyielding Frost", "Flashboil"}}, ["Going Nowhere"] = {Rarity = "Rare", Stats = {Agility = 25, Strength = 25}}, ["Golden Age"] = {Rarity = "Common", Talents = {"Gilded Path: Scrapsinger", "Glass Path: Crystallization", "Surge Path: Unstable Capacitor"}}, ["Golden Tongue"] = {Rarity = "Rare", Stats = {Charisma = 40}}, ["Gourmand"] = {Rarity = "Common", Power = 5}, ["Graceful Steps"] = {Rarity = "Rare", Power = 8, Stats = {ElementFire = 80}, Talents = {"Dancing Steps"}}, ["Grand Feast"] = {Rarity = "Common", Talents = {"Carnivore"}}, ["Grand Skewer"] = {Rarity = "Rare", Stats = {ElementLightning = 60}, Notes = {"Mantra: Grand Javelin"}}, ["Grand Support"] = {Rarity = "Rare", Stats = {Fortitude = 40}, Notes = {"Mantra: Reinforce"}}, ["Grasp on Reality"] = {Rarity = "Common", Stats = {Fortitude = 25, Willpower = 5}}, ["Grounding Bolt"] = {Rarity = "Common", Stats = {ElementLightning = 90}}, ["Gruesome Harvest"] = {Rarity = "Advanced", Stats = {ElementBlood = 85}}, ["Guilt Trip"] = {Rarity = "Common", Stats = {Charisma = 100}}, ["Gunpowder Blast"] = {Rarity = "Common", Stats = {WeaponLight = 45}, Notes = {"Weapon type: Pistol"}}, ["Hair Product"] = {Rarity = "Oath", Talents = {"Oath: Fadetrimmer"}}, ["Hair Spray"] = {Rarity = "Oath", Talents = {"Oath: Fadetrimmer"}}, ["Hammerfall"] = {Rarity = "Common", Stats = {WeaponMedium = 35}, Notes = {"Weapon type: Club"}}, ["Hard Read"] = {Rarity = "Common", Stats = {Intelligence = 20}}, ["Hard Stop"] = {Rarity = "Rare", Talents = {"Bodkin Arrow"}, Notes = {"Weapon type: Bow"}}, ["Haunted Gale"] = {Rarity = "Common", Power = 8, Stats = {ElementWind = 40}}, ["Haunted Path: Specter"] = {Rarity = "Common", Stats = {ElementWind = 50}, Talents = {"Haunted Gale"}}, ["Heart Reverb"] = {Rarity = "Oath", Talents = {"Oath: Soulbreaker"}, Notes = {"Objective: Talk to X amount of Shrine's"}}, ["Heavy Cannonball"] = {Rarity = "Common", Stats = {WeaponHeavy = 60}, Notes = {"Weapon type: Greatcannon"}}, ["Heavy Fatigue"] = {Rarity = "Rare", Stats = {WeaponHeavy = 40}, Notes = {"Weapon type: Greataxe"}}, ["Heavy Haul"] = {Rarity = "Common", Stats = {Strength = 15}}, ["Heavy Hitter"] = {Rarity = "Common", Stats = {Strength = 15, WeaponHeavy = 25}}, ["Heavy Shoulders"] = {Rarity = "Common", Stats = {ElementMetal = 55}}, ["Heavy Weapons Unbounded"] = {Rarity = "Common", Stats = {WeaponHeavy = 75}, Notes = {"One of: Vigil's Savior or Any boss"}}, ["Hell's Partisan"] = {Rarity = "Common", Stats = {ElementFire = 35}, Notes = {"One of: Warding Radiance or Fire Forge"}}, ["Hemolysis"] = {Rarity = "Common", Stats = {ElementBlood = 40, Strength = 25}}, ["Hemolytic Transfusion"] = {Rarity = "Common", Stats = {ElementBlood = 65}}, ["Hemorrhaging Blow"] = {Rarity = "Rare", Stats = {ElementBlood = 95}, Talents = {"Master Bloodrender"}}, ["Hero's Assist"] = {Rarity = "Oath", Talents = {"Oath: Saintsworn"}, Notes = {"One of: The Doom of Caeranthil or Interluminary Parasol or Pay 10 Knowledge"}}, ["Hidden Tendril"] = {Rarity = "Oath", Talents = {"Oath: Contractor"}, Notes = {"One of: 3 players with Oaths in Depths or Pay 10 Knowledge"}}, ["Hip Shooter"] = {Rarity = "Rare", Stats = {WeaponLight = 25}, Notes = {"Weapon type: Pistol", "One of: Medium Weapon 50 or Heavy Weapon 50"}}, ["Hoplite"] = {Rarity = "Common", Stats = {Fortitude = 15}, Notes = {"Weapon type: Spear"}}, ["Hot Potato"] = {Rarity = "Common"}, ["Human Battery"] = {Rarity = "Common", Stats = {ElementLightning = 60}, Talents = {"Surge Path: Unstable Capacitor"}}, ["Hungry Flames"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Hypoferritinemia"] = {Rarity = "Common", Stats = {ElementBlood = 30, ElementMetal = 30}, Talents = {"Composite Path: Alloyblood", "Torture Mastery", "Needleblade"}}, ["Hypovolemic Focus"] = {Rarity = "Common", Stats = {ElementBlood = 65}, Talents = {"Sow and Mend"}}, ["Ichor Imbuement"] = {Rarity = "Oath", Talents = {"Oath: Starkindred"}, Notes = {"One of: Sinners Abaddon, Minos, and Astaroth or Pay 10 Knowledge to Samael"}}, ["Immolation"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Impairing Blow"] = {Rarity = "Common", Stats = {WeaponHeavy = 30}, Notes = {"Weapon type: Greataxe"}}, ["Impervious Slumber"] = {Rarity = "Rare", Stats = {Fortitude = 35}}, ["In a Hurry"] = {Rarity = "Common", Stats = {Agility = 30}}, ["Incendiary Formula"] = {Rarity = "Common"}, ["Inhale"] = {Rarity = "Common", Stats = {ElementWind = 60}}, ["Intelligence Unbounded"] = {Rarity = "Common", Stats = {Intelligence = 75}, Notes = {"Objective: Complete the Birdcage puzzle then eat several Bluecaps"}}, ["Intuitive Repairs"] = {Rarity = "Common", Stats = {ElementMetal = 25}, Notes = {"Mantra: Iron Skin"}}, ["Iron Gut"] = {Rarity = "Common", Notes = {"Objective: Vomit once", "One of: Fortitude 20 or Willpower 20"}}, ["Iron Veins"] = {Rarity = "Advanced", Stats = {ElementMetal = 100}}, ["Ironclad Punishment"] = {Rarity = "Common", Stats = {ElementMetal = 45}}, ["Ironsing Unbounded"] = {Rarity = "Common", Stats = {ElementMetal = 75}, Talents = {"Master Ironsinger"}, Notes = {"Slay: Any humanoid boss"}}, ["Ironsinger"] = {Rarity = "Common", Stats = {ElementMetal = 1}}, ["Jackpot"] = {Rarity = "Common", Power = 20, Notes = {"Objective: Purchase in Shop", "Memento: Strange Merchant"}}, ["Jetstream Pursuit"] = {Rarity = "Oath", Talents = {"Oath: Jetstriker"}}, ["Jolting Current"] = {Rarity = "Common", Stats = {ElementLightning = 35}}, ["Juicy Snack"] = {Rarity = "Common", Stats = {ElementBlood = 60, Fortitude = 20}}, ["Jumper Cables"] = {Rarity = "Common", Stats = {ElementLightning = 40, Fortitude = 20}, Talents = {"Static Link"}}, ["Justicar's Prowess"] = {Rarity = "Common"}, ["Justicar's Renewal"] = {Rarity = "Common"}, ["Keen Recovery"] = {Rarity = "Common", Stats = {Intelligence = 55}}, ["Kick Off"] = {Rarity = "Common", Stats = {Agility = 20}}, ["Kickstart"] = {Rarity = "Common", Stats = {ElementLightning = 50}, Notes = {"One of: Fortitude 40 or Charisma 40"}}, ["Knife's Journey"] = {Rarity = "Rare", Stats = {WeaponLight = 30}}, ["Knight's Rally"] = {Rarity = "Common", Stats = {Fortitude = 30, Willpower = 10}, Notes = {"Weapon type: Shield"}}, ["Knuckle Guard"] = {Rarity = "Common", Stats = {Fortitude = 55, Strength = 25}}, ["Laced Traps"] = {Rarity = "Common", Stats = {ElementMetal = 45}, Notes = {"Mantra: Caltrops"}}, ["Lancer's Impale"] = {Rarity = "Common", Stats = {WeaponMedium = 30}, Notes = {"Weapon type: Spear"}}, ["Last Resort"] = {Rarity = "Common", Stats = {Willpower = 35}}, ["Lasting Charisma"] = {Rarity = "Common", Stats = {Charisma = 55}, Talents = {"Charismatic Cast"}}, ["Lasting Sorrow"] = {Rarity = "Common", Stats = {ElementShadow = 50}}, ["Leg Shot"] = {Rarity = "Rare", Stats = {WeaponMedium = 80}, Notes = {"Weapon type: Rifle"}}, ["Light Weapons Unbounded"] = {Rarity = "Common", Stats = {WeaponLight = 75}, Notes = {"One of: Vigil's Savior or Any boss"}}, ["Lights Out"] = {Rarity = "Common", Stats = {Agility = 55}}, ["Lightspeed Reflexes"] = {Rarity = "Rare", Stats = {Agility = 20, Intelligence = 20}}, ["Lightweight"] = {Rarity = "Common"}, ["Link Conduction"] = {Rarity = "Common", Stats = {ElementLightning = 65}, Talents = {"Static Link"}}, ["Lithe Step"] = {Rarity = "Oath", Talents = {"Oath: Bladeharper"}}, ["Lock n Load"] = {Rarity = "Common", Stats = {WeaponLight = 60}, Notes = {"Weapon type: Pistol"}}, ["Lord's Tithe"] = {Rarity = "Rare", Stats = {ElementShadow = 40, Fortitude = 40}, Notes = {"Mantra: Reinforce"}}, ["Lose Your Mind"] = {Rarity = "Rare", Stats = {Fortitude = 30, Strength = 30}}, ["Lowstride"] = {Rarity = "Common", Stats = {Agility = 20}}, ["Luminous Flash"] = {Rarity = "Oath", Talents = {"Oath: Dawnwalker"}, Notes = {"One of: Pay 60 Medallions or Pay 10 Knowledge"}}, ["Magical Resolve"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Maiming Claws"] = {Rarity = "Common", Stats = {Agility = 100}, Talents = {"Down Comes the Claw"}}, ["Malevolent Sapper"] = {Rarity = "Common", Stats = {ElementBlood = 40, ElementShadow = 40}}, ["Manipulator"] = {Rarity = "Common", Stats = {Charisma = 60}, Talents = {"Charismatic Cast"}}, ["Mantra Permanence"] = {Rarity = "Common", Stats = {Intelligence = 20}}, ["Martyr"] = {Rarity = "Common", Power = 3}, ["Master Bloodrender"] = {Rarity = "Common", Stats = {ElementBlood = 50}, Talents = {"Expert Bloodrender"}}, ["Master Chef"] = {Rarity = "Common", Stats = {Charisma = 15, Intelligence = 25}, Notes = {"Objective: Cook 50 Food items (batch cooking does not count)."}}, ["Master Craftsman"] = {Rarity = "Common", Stats = {Intelligence = 45}}, ["Master Flamecharmer"] = {Rarity = "Common", Stats = {ElementFire = 50}, Talents = {"Expert Flamecharmer"}}, ["Master Frostdrawer"] = {Rarity = "Common", Stats = {ElementIce = 50}, Talents = {"Expert Frostdrawer"}}, ["Master Galebreather"] = {Rarity = "Common", Stats = {ElementWind = 50}, Talents = {"Expert Galebreather"}}, ["Master Ironsinger"] = {Rarity = "Common", Stats = {ElementMetal = 50}, Talents = {"Expert Ironsinger"}}, ["Master Shadowcaster"] = {Rarity = "Common", Stats = {ElementShadow = 50}, Talents = {"Expert Shadowcaster"}}, ["Master Thundercaller"] = {Rarity = "Common", Stats = {ElementLightning = 50}, Talents = {"Expert Thundercaller"}}, ["Masterwork"] = {Rarity = "Rare", Stats = {ElementMetal = 60}, Talents = {"Artisan's Blade"}}, ["Matador"] = {Rarity = "Common", Stats = {Agility = 5, Strength = 20}}, ["Mayhem"] = {Rarity = "Oath", Talents = {"Oath: Silentheart"}, Notes = {"One of: \"X amount of Attunement Trainers or Pay 10 Knowledge to the Dreadstar"}}, ["Medium Weapons Unbounded"] = {Rarity = "Common", Stats = {WeaponMedium = 75}, Notes = {"One of: Vigil's Savior or Any boss"}}, ["Merciless Blade"] = {Rarity = "Oath", Talents = {"Oath: Silentheart"}}, ["Metal Absorption"] = {Rarity = "Common", Stats = {ElementMetal = 30}, Notes = {"Mantra: Iron Hug"}}, ["Metal Eater"] = {Rarity = "Common", Stats = {ElementMetal = 50}}, ["Metal Shackles"] = {Rarity = "Common", Stats = {ElementMetal = 40, Strength = 15}}, ["Metal Thief"] = {Rarity = "Common", Stats = {ElementMetal = 50}}, ["Meteor Impact"] = {Rarity = "Common", Stats = {ElementFire = 25}, Notes = {"Objective: Any Rising Mantra"}}, ["Million Ton Piercer"] = {Rarity = "Advanced", Power = 10, Notes = {"Objective: Purchase in Shop", "Memento: Berserker"}}, ["Mirage Clone"] = {Rarity = "Rare", Stats = {ElementFire = 65}}, ["Mortar Mystery"] = {Rarity = "Rare", Stats = {WeaponHeavy = 100}, Notes = {"Weapon: Greatcannon"}}, ["Moths to a Flame"] = {Rarity = "Common", Stats = {ElementFire = 40, ElementShadow = 40}, Talents = {"Wraith Path: Twisted Puppets"}}, ["Moving Fortress"] = {Rarity = "Common", Stats = {Fortitude = 5}}, ["Muffled Screams"] = {Rarity = "Common", Stats = {Agility = 50}}, ["Mythic Stability"] = {Rarity = "Rare", Stats = {Fortitude = 85}}, ["Narcissist"] = {Rarity = "Common", Stats = {Charisma = 60}, Talents = {"Charismatic Cast"}, Exclusive = {"Tough Love"}}, ["Needleblade"] = {Rarity = "Rare", Stats = {ElementMetal = 90}}, ["Neural Overload"] = {Rarity = "Advanced", Stats = {Intelligence = 85}}, ["Neuroplasticity"] = {Rarity = "Rare"}, ["Night Terror"] = {Rarity = "Common", Stats = {ElementShadow = 100}, Talents = {"Fear the Dark"}}, ["No Survivors"] = {Rarity = "Common", Stats = {Charisma = 80, Strength = 45}}, ["None Left Behind"] = {Rarity = "Common", Stats = {Agility = 100}, Talents = {"Dustlunge"}}, ["Not a Scratch"] = {Rarity = "Advanced", Stats = {Fortitude = 20, Willpower = 100}}, ["Nullifying Clarity"] = {Rarity = "Common", Stats = {Intelligence = 5, Strength = 15}}, ["Oath: Arcwarder"] = {Rarity = "Oath", Stats = {ElementFire = 20, ElementLightning = 20, Fortitude = 20}, Notes = {"Quest: Alpha"}}, ["Oath: Bladeharper"] = {Rarity = "Oath", Notes = {"90 total across Light Weapon, Medium Weapon, Heavy Weapon", "One of: Agility 25 or Strength 25 or Medium Weapon 75"}}, ["Oath: Blightsurger"] = {Rarity = "Oath", Notes = {"80 total across Strength, Fortitude, Agility", "40 total across Galebreathe, Thundercall"}}, ["Oath: Blindseer"] = {Rarity = "Oath", Stats = {Willpower = 40}, Talents = {"Breathing Exercise", "Conquer your Fears", "Disbelief"}}, ["Oath: Chainwarden"] = {Rarity = "Oath", Notes = {"40 total across Strength, Fortitude, Willpower"}}, ["Oath: Contractor"] = {Rarity = "Oath", Talents = {"Oath: Contractor"}, Notes = {"Objective: Good Etris & Ministry reputation and talk to yunshul"}}, ["Oath: Dawnwalker"] = {Rarity = "Oath", Power = 10, Notes = {"Objective: 30 Medallions and Speak to Klaris"}}, ["Oath: Fadetrimmer"] = {Rarity = "Oath", Power = 12, Notes = {"Objective: Change your appearance 12 Times"}}, ["Oath: Jetstriker"] = {Rarity = "Oath", Stats = {Agility = 50}, Notes = {"Objective: Beat Alirian in a race."}}, ["Oath: Linkstrider"] = {Rarity = "Oath", Notes = {"Objective: Entropy Catalyst"}}, ["Oath: Oathless"] = {Rarity = "Oath", Notes = {"Objective: Talk to Cerulean in the cave near Miner's Landing docks, 10 minutes of playtime"}}, ["Oath: Saintsworn"] = {Rarity = "Oath", Stats = {ElementFire = 15, ElementIce = 15, ElementLightning = 15, ElementShadow = 15, ElementWind = 15}, Notes = {"Objective: Talk to all 5 Obelisks"}}, ["Oath: Saltchemist"] = {Rarity = "Oath", Stats = {Intelligence = 75}, Notes = {"Objective: Complete Ciea's Quest once"}}, ["Oath: Silentheart"] = {Rarity = "Oath", Stats = {Strength = 25}, Notes = {"75 total across Light Weapon, Medium Weapon, Heavy Weapon", "One of: Agility 25 or Charisma 25"}}, ["Oath: Soulbreaker"] = {Rarity = "Oath", Notes = {"50 total across Willpower, Charisma", "One of: Have Hero reputation with Etris, Have a bell, Talk to Theadre and Yunshul or Use a Sinner's Ash inside Duke's manor after clearing it"}}, ["Oath: Starkindred"] = {Rarity = "Oath", Stats = {Strength = 40}, Notes = {"Objective: Talk to Samael in the Derelict Highchurch (Songseeker Wilds) and kill Iblis, The Fallen Angel, then return to Samael."}}, ["Oath: Visionshaper"] = {Rarity = "Oath", Stats = {Charisma = 50}, Notes = {"Objective: Complete Aelita's Encounter or Carnival of Hearts, bring a Dark Feather to Surge."}}, ["Observation"] = {Rarity = "Rare", Power = 5, Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Off Your Game"] = {Rarity = "Common", Stats = {Charisma = 90}, Notes = {"Mantra: Taunt"}}, ["Oh The Irony"] = {Rarity = "Common", Stats = {Charisma = 40, ElementMetal = 60}, Notes = {"Mantra: Taunt"}}, ["Old Habits Die Hard"] = {Rarity = "Common", Stats = {Willpower = 20}}, ["Open Wound"] = {Rarity = "Common", Stats = {ElementBlood = 40}}, ["Orbital Ice"] = {Rarity = "Common", Power = 15, Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}, Exclusive = {"Fists of Fortitude"}}, ["Overcharge"] = {Rarity = "Common", Talents = {"Gathering Electricity"}}, ["Overflowing Dam"] = {Rarity = "Rare", Stats = {Intelligence = 40}}, ["Overwhelming Drain"] = {Rarity = "Common", Stats = {ElementShadow = 1}, Notes = {"Mantra: Shadow Eruption"}}, ["Padded Armor"] = {Rarity = "Common", Notes = {"Slay: Dravik, The Rat King", "Memento: Berserker"}}, ["Panacea"] = {Rarity = "Rare", Stats = {ElementBlood = 65}}, ["Pardon Me"] = {Rarity = "Common", Stats = {Charisma = 85}}, ["Parting Gift"] = {Rarity = "Common", Stats = {WeaponLight = 75}, Notes = {"Weapon type: Pistol"}}, ["Perfect Flash"] = {Rarity = "Rare", Stats = {Intelligence = 25}}, ["Peripheral Vision"] = {Rarity = "Rare", Stats = {Willpower = 40}, Notes = {"Mantra: Glare"}}, ["Perpetual Distillery"] = {Rarity = "Oath", Talents = {"Oath: Saltchemist"}}, ["Perpetual Wrath"] = {Rarity = "Oath", Talents = {"Oath: Chainwarden"}, Notes = {"One of: 1 Player with Hunted Authority reputation or Humanoid Boss or Pay 10 Knowledge"}}, ["Perseverance"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Berserker"}}, ["Phantom Edge"] = {Rarity = "Rare", Stats = {ElementMetal = 75}}, ["Phantom Step"] = {Rarity = "Common", Stats = {ElementWind = 55}, Talents = {"Haunted Path: Specter"}}, ["Phoenix Flames"] = {Rarity = "Advanced", Talents = {"Agitating Spark", "Immolation"}}, ["Phoenix Impact"] = {Rarity = "Common", Stats = {ElementFire = 40}, Talents = {"Meteor Impact"}}, ["Pickpocket"] = {Rarity = "Common", Stats = {Agility = 5, Charisma = 10}}, ["Piercing Blow"] = {Rarity = "Advanced", Power = 10, Notes = {"Objective: Purchase in Shop", "Memento: Berserker"}}, ["Piercing Metal"] = {Rarity = "Common", Power = 13, Stats = {ElementMetal = 60}}, ["Piercing Will"] = {Rarity = "Rare", Stats = {Willpower = 80}}, ["Placebo Effect"] = {Rarity = "Rare", Stats = {Intelligence = 60}, Notes = {"Objective: Interact with a cauldron"}}, ["Plasma Refresh"] = {Rarity = "Common", Stats = {ElementBlood = 40, ElementMetal = 40}, Talents = {"Composite Path: Alloyblood"}}, ["Plasma Signal"] = {Rarity = "Common", Stats = {ElementBlood = 55, ElementMetal = 55}, Talents = {"Composite Path: Alloyblood"}}, ["Pleeksty's Faith"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Pleetsky's Wrath"] = {Rarity = "Common", Notes = {"Slay: Dravik, The Rat King", "Memento: Flame Worshipper"}}, ["Pocket Bombs"] = {Rarity = "Common"}, ["Pocket Sand"] = {Rarity = "Common", Stats = {Strength = 20, WeaponLight = 35}}, ["Polished Armor"] = {Rarity = "Common", Stats = {ElementMetal = 75}}, ["Polite Awakening"] = {Rarity = "Common"}, ["Possession"] = {Rarity = "Advanced", Stats = {ElementWind = 75}, Talents = {"Haunted Path: Specter"}}, ["Potion Quaffer"] = {Rarity = "Rare", Stats = {Intelligence = 30}, Notes = {"Objective: Interact with a cauldron", "One of: Fortitude 15 or Willpower 15"}}, ["Preceding Chill"] = {Rarity = "Rare", Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}}, ["Precise Swing"] = {Rarity = "Common", Stats = {Agility = 15, Strength = 25}}, ["Precision Crusher"] = {Rarity = "Rare", Stats = {Strength = 75}, Talents = {"Hard Stop"}, Notes = {"Weapon type: Bow"}}, ["Pressure Bleed"] = {Rarity = "Common", Stats = {ElementBlood = 50, ElementFire = 50}, Talents = {"Exotherm Path: Sanguine Blaze"}}, ["Pressure Break"] = {Rarity = "Common", Stats = {ElementWind = 65}, Talents = {"Air Pressure"}, Notes = {"One of: Agility 30 or Strength 30"}}, ["Pressure Detonation"] = {Rarity = "Common", Stats = {ElementShadow = 40, ElementWind = 60}}, ["Pressure Skewer"] = {Rarity = "Common", Stats = {WeaponLight = 40}, Notes = {"Weapon type: Rapier"}}, ["Pressure Strike"] = {Rarity = "Common", Stats = {WeaponMedium = 90}, Talents = {"Both Ends"}, Notes = {"Weapon type: Staff"}}, ["Prime Ether Bullets"] = {Rarity = "Advanced", Stats = {Intelligence = 60, WeaponLight = 90}, Talents = {"True Ether Bullets"}, Notes = {"Weapon type: Pistol"}}, ["Propagandist"] = {Rarity = "Common", Stats = {Charisma = 75}, Notes = {"Mantra: Sing"}}, ["Protagonist Syndrome"] = {Rarity = "Oath", Talents = {"Oath: Dawnwalker"}, Notes = {"One of: Pay 60 Medallions or Pay 10 Knowledge"}}, ["Punishing Blow"] = {Rarity = "Rare", Notes = {"Slay: Shogun of the Prophet's Guard", "Memento: Saint Jay"}}, ["Pursuit"] = {Rarity = "Common", Stats = {Agility = 90}, Notes = {"Mantra: Revenge"}}, ["Quick Swap"] = {Rarity = "Common", Stats = {WeaponLight = 40}, Notes = {"Weapon type: Pistol"}}, ["Quickdraw"] = {Rarity = "Common", Stats = {WeaponLight = 55}, Notes = {"Weapon type: Pistol"}}, ["Rage Bait"] = {Rarity = "Common", Stats = {Charisma = 90, Willpower = 40}, Talents = {"Manipulator"}}, ["Rain of Static"] = {Rarity = "Common", Stats = {ElementLightning = 1}, Notes = {"Mantra: Lightning Impact"}}, ["Rapid Fire"] = {Rarity = "Common", Stats = {WeaponLight = 50}, Notes = {"Weapon type: Pistol"}}, ["Rapid Reload"] = {Rarity = "Common", Stats = {WeaponLight = 50}, Notes = {"Weapon type: Pistol"}}, ["Ready or Not"] = {Rarity = "Common", Stats = {Fortitude = 20}}, ["Reality Shift"] = {Rarity = "Oath", Talents = {"Oath: Visionshaper"}, Notes = {"One of: Pay 10 Knowledge"}}, ["Reclaimed Glass"] = {Rarity = "Common", Stats = {ElementIce = 65}, Talents = {"Crystal Shrapnel"}}, ["Refine and Reuse"] = {Rarity = "Common", Stats = {ElementMetal = 45}, Talents = {"Gilded Path: Scrapsinger"}}, ["Reinforced Armor"] = {Rarity = "Advanced", Stats = {Fortitude = 90}, Talents = {"Battle Tendency", "Braced Collapse", "Moving Fortress", "Perseverance"}}, ["Relentless Hunt"] = {Rarity = "Oath", Talents = {"Oath: Silentheart"}, Notes = {"One of: \"X amount of Attunement Trainers or Pay 10 Knowledge to the Dreadstar"}}, ["Rending Impact"] = {Rarity = "Rare", Stats = {WeaponHeavy = 40}, Notes = {"Weapon type: Greataxe"}}, ["Rending Needle: Conductor"] = {Rarity = "Rare", Stats = {ElementMetal = 75}, Talents = {"Master Ironsinger"}, Exclusive = {"Rending Needle: Jailer", "Rending Needle: Impaler"}}, ["Rending Needle: Impaler"] = {Rarity = "Rare", Stats = {ElementMetal = 75}, Talents = {"Master Ironsinger"}, Exclusive = {"Rending Needle: Jailer", "Rending Needle: Conductor"}}, ["Rending Needle: Jailer"] = {Rarity = "Rare", Stats = {ElementMetal = 75}, Talents = {"Master Ironsinger"}, Exclusive = {"Rending Needle: Impaler", "Rending Needle: Conductor"}}, ["Replenishing Knockout"] = {Rarity = "Common", Power = 3}, ["Reshape and Remold"] = {Rarity = "Advanced", Stats = {ElementMetal = 70}, Talents = {"Gilded Path: Scrapsinger", "Artisan's Blade", "Masterwork", "Refine and Reuse", "Songs Unforged"}}, ["Resolve Crusher"] = {Rarity = "Common", Stats = {ElementLightning = 65}}, ["Retained Hemoglobin"] = {Rarity = "Common", Stats = {ElementBlood = 60, ElementMetal = 60}, Talents = {"Composite Path: Alloyblood"}}, ["Reveal"] = {Rarity = "Oath", Talents = {"Oath: Bladeharper"}, Notes = {"Slay: Mind Reflection 3 times"}}, ["Reverse Leech"] = {Rarity = "Common", Stats = {ElementShadow = 60}, Talents = {"Behind You"}}, ["Rising Star"] = {Rarity = "Oath", Talents = {"Oath: Silentheart"}, Notes = {"One of: \"X amount of Attunement Trainers or Pay 10 Knowledge to the Dreadstar"}}, ["Risky Moves"] = {Rarity = "Rare", Stats = {Agility = 25}, Exclusive = {"Observation", "Safety Dance"}}, ["Robber Baron"] = {Rarity = "Common"}, ["Rule Through Fear"] = {Rarity = "Rare", Stats = {Charisma = 85, Strength = 50}}, ["Rush Hour"] = {Rarity = "Rare", Notes = {"Memento: Berserker"}}, ["Rush of Ancients"] = {Rarity = "Oath", Talents = {"Oath: Jetstriker"}}, ["Safety Dance"] = {Rarity = "Rare", Power = 5, Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Saint Jay"] = {Rarity = "Rare", Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}}, ["Saint's Negation"] = {Rarity = "Oath", Talents = {"Oath: Saintsworn"}, Notes = {"One of: The Doom of Caeranthil or Interluminary Parasol or Pay 10 Knowledge"}}, ["Saint's Overload"] = {Rarity = "Oath", Talents = {"Oath: Saintsworn"}, Notes = {"One of: The Doom of Caeranthil twice or Interluminary Parasol twice or Pay 10 Knowledge"}}, ["Saint's Synergy"] = {Rarity = "Oath", Talents = {"Oath: Saintsworn"}, Notes = {"One of: The Doom of Caeranthil twice or Interluminary Parasol twice or Pay 10 Knowledge"}}, ["Sanguine Siphon"] = {Rarity = "Common", Stats = {ElementBlood = 40}}, ["Scaredy Cat"] = {Rarity = "Common", Stats = {Agility = 5}}, ["Sclerosteosis"] = {Rarity = "Advanced", Stats = {Fortitude = 100}}, ["Scorchblood"] = {Rarity = "Common", Stats = {ElementBlood = 40, ElementFire = 40}}, ["Scorched Peak"] = {Rarity = "Common", Stats = {ElementFire = 25, ElementLightning = 50}}, ["Scorching Decay"] = {Rarity = "Common", Stats = {ElementFire = 100}, Talents = {"Emperor Flame"}}, ["Second Interrogation"] = {Rarity = "Common", Stats = {ElementLightning = 65}, Talents = {"First Interrogation"}}, ["Shadow Overflow"] = {Rarity = "Common", Stats = {ElementShadow = 55}, Talents = {"Dark God"}}, ["Shadow Travel"] = {Rarity = "Rare", Stats = {ElementShadow = 75}, Talents = {"Dark God"}}, ["Shadowcast Unbounded"] = {Rarity = "Common", Stats = {ElementShadow = 75}, Talents = {"Master Shadowcaster"}, Notes = {"Slay: Any humanoid boss"}}, ["Shadowcaster"] = {Rarity = "Common", Stats = {ElementShadow = 1}}, ["Shared Mimicry"] = {Rarity = "Oath", Talents = {"Oath: Visionshaper"}, Notes = {"One of: Pay 10 Knowledge"}}, ["Shared Misery"] = {Rarity = "Common", Stats = {Willpower = 85}}, ["Sharing is Caring"] = {Rarity = "Common", Stats = {Charisma = 30, ElementBlood = 50}, Talents = {"Charismatic Cast"}}, ["Shield Breaker"] = {Rarity = "Common", Power = 15, Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}}, ["Shocking Finish"] = {Rarity = "Common", Stats = {ElementLightning = 30}, Notes = {"Mantra: Lightning Beam"}}, ["Showstopper"] = {Rarity = "Rare", Stats = {Strength = 40}}, ["Sightless Still"] = {Rarity = "Common", Stats = {ElementShadow = 30}, Exclusive = {"Singularity"}}, ["Silencer's Blade"] = {Rarity = "Rare", Power = 10, Stats = {ElementWind = 60}}, ["Silencer's Song"] = {Rarity = "Common", Stats = {ElementWind = 100}, Talents = {"Silencer's Blade"}}, ["Silent Cascade"] = {Rarity = "Oath", Talents = {"Oath: Silentheart"}, Notes = {"One of: \"X amount of Attunement Trainers or Pay 10 Knowledge to the Dreadstar"}}, ["Sin Stacker"] = {Rarity = "Rare", Stats = {Willpower = 90}, Talents = {"All the Dead Gods"}}, ["Singularity"] = {Rarity = "Common", Stats = {ElementShadow = 40}, Exclusive = {"Sightless Still"}}, ["Sleight of Hands"] = {Rarity = "Common", Stats = {WeaponLight = 50}, Notes = {"Weapon type: Pistol"}}, ["Smell of Blood"] = {Rarity = "Rare", Stats = {ElementBlood = 65}}, ["Snake Oil"] = {Rarity = "Common", Stats = {Charisma = 30}}, ["Soaring Storm"] = {Rarity = "Oath", Talents = {"Oath: Bladeharper"}, Notes = {"Slay: Mind Reflection 2 times"}}, ["Songs Unforged"] = {Rarity = "Common", Stats = {ElementMetal = 50}, Talents = {"Gilded Path: Scrapsinger"}}, ["Soul Infusion"] = {Rarity = "Oath", Talents = {"Oath: Soulbreaker"}, Notes = {"Objective: Talk to X amount of Shrine's"}}, ["Sovereign State"] = {Rarity = "Oath", Talents = {"Oath: Blightsurger"}}, ["Sow and Mend"] = {Rarity = "Rare", Stats = {ElementBlood = 60}, Talents = {"Master Bloodrender"}}, ["Speed Demon"] = {Rarity = "Rare", Stats = {Agility = 25}}, ["Speed Emission"] = {Rarity = "Common", Stats = {Agility = 25}}, ["Spine Cutter"] = {Rarity = "Rare", Stats = {Agility = 25, Strength = 20}}, ["Spinning Swordsman"] = {Rarity = "Common", Stats = {Agility = 20}}, ["Spotter"] = {Rarity = "Common", Notes = {"One of: Charisma 40 Murmur: Rhythm or Oath: Soulbreaker"}}, ["Stasis Strike"] = {Rarity = "Common", Stats = {ElementIce = 90}, Talents = {"Glass Path: Crystallization"}}, ["Static Ace"] = {Rarity = "Common", Stats = {ElementLightning = 70}, Talents = {"Static Link"}}, ["Static Allure"] = {Rarity = "Common", Stats = {ElementLightning = 50, Intelligence = 15}, Talents = {"Static Link"}}, ["Static Blade"] = {Rarity = "Common", Stats = {ElementLightning = 40, WeaponMedium = 20}, Notes = {"Weapon type: Medium Weapon"}}, ["Static Fakeout"] = {Rarity = "Rare", Stats = {Agility = 30, ElementLightning = 35}}, ["Static Flash Clone"] = {Rarity = "Common", Stats = {Agility = 30, ElementLightning = 35}, Notes = {"Mantra: Lightning Clones"}}, ["Static Link"] = {Rarity = "Common", Stats = {ElementLightning = 40, Intelligence = 15}}, ["Stay of Execution"] = {Rarity = "Common", Notes = {"One of: Charisma 25 or Willpower 25"}}, ["Steady Footing"] = {Rarity = "Common", Stats = {Agility = 10, Strength = 10}}, ["Steady Nerves"] = {Rarity = "Common", Stats = {Agility = 45, Strength = 15}}, ["Steel Scales"] = {Rarity = "Common", Notes = {"Slay: Dravik, The Rat King", "Memento: Berserker"}}, ["Sticky Flames"] = {Rarity = "Common", Stats = {WeaponHeavy = 80}, Notes = {"Weapon type: Greatcannon"}}, ["Stifled Jump"] = {Rarity = "Rare", Talents = {"Suffocating Impact"}}, ["Stock Bash"] = {Rarity = "Common", Stats = {Strength = 25, WeaponMedium = 55}, Notes = {"Weapon type: Rifle"}}, ["Stored Plasma"] = {Rarity = "Common", Stats = {ElementBlood = 60, ElementMetal = 60}, Talents = {"Composite Path: Alloyblood"}}, ["Storm Link"] = {Rarity = "Common", Stats = {ElementLightning = 60, ElementWind = 50}, Talents = {"Static Link"}}, ["Stratos Step"] = {Rarity = "Oath", Talents = {"Oath: Jetstriker"}}, ["Stratoshock"] = {Rarity = "Common", Stats = {ElementLightning = 35}}, ["Strength Unbounded"] = {Rarity = "Common", Stats = {Strength = 75}, Notes = {"Objective: Speak to Tolkat"}}, ["String Trick"] = {Rarity = "Oath", Talents = {"Oath: Contractor"}, Notes = {"One of: Grip 3 players with Oaths in Depths or Pay 10 Knowledge"}}, ["Strong Hold"] = {Rarity = "Common", Stats = {Strength = 30, WeaponMedium = 30}}, ["Strong Stern"] = {Rarity = "Rare", Stats = {Fortitude = 25, Strength = 15}}, ["Successive Prediction"] = {Rarity = "Common", Stats = {Intelligence = 50}, Notes = {"Mantra: Prediction"}}, ["Successive Throw"] = {Rarity = "Common", Stats = {WeaponLight = 35}}, ["Suffocating Impact"] = {Rarity = "Common", Stats = {ElementWind = 35, Strength = 15}}, ["Sulphur Surprise"] = {Rarity = "Common", Talents = {"Incendiary Formula"}}, ["Sunken Predator"] = {Rarity = "Common", Power = 11}, ["Surge Path: Unstable Capacitor"] = {Rarity = "Common", Stats = {ElementLightning = 40}}, ["Swift Rebound"] = {Rarity = "Common", Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Swiftkick Prodigy"] = {Rarity = "Common"}, ["Switchblade"] = {Rarity = "Advanced", Stats = {WeaponLight = 50}, Notes = {"One of: Medium Weapon 50 or Heavy Weapon 50"}}, ["Symbiotic Link"] = {Rarity = "Oath", Talents = {"Oath: Linkstrider"}, Notes = {"Objective: Linkstrider Progression"}}, ["Tactical Reload"] = {Rarity = "Rare", Stats = {WeaponMedium = 95}, Notes = {"Weapon type: Rifle"}}, ["Tainted Ground"] = {Rarity = "Common", Stats = {ElementBlood = 30}}, ["Tap Dancer"] = {Rarity = "Rare", Stats = {Agility = 60}}, ["Target Switch"] = {Rarity = "Common", Stats = {Intelligence = 20}}, ["Taste The Rainbow"] = {Rarity = "Common", Stats = {WeaponLight = 50}, Notes = {"Weapon type: Pistol"}}, ["Taunting Tongue"] = {Rarity = "Common"}, ["Temperature Shock"] = {Rarity = "Common", Stats = {ElementFire = 40, ElementIce = 40}, Talents = {"Glass Path: Crystallization"}}, ["Termite"] = {Rarity = "Common", Stats = {Fortitude = 20, Willpower = 10}}, ["The Eleventh Hour"] = {Rarity = "Common", Stats = {Willpower = 35}}, ["The Final Act"] = {Rarity = "Rare", Power = 5, Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["The Floor is Lava"] = {Rarity = "Advanced", Stats = {ElementFire = 100}, Talents = {"Eruption Path: Lava Serpent"}}, ["Thornmail"] = {Rarity = "Common", Stats = {ElementMetal = 45}}, ["Thresher Claws"] = {Rarity = "Rare", Power = 13}, ["Thundercall Unbounded"] = {Rarity = "Common", Stats = {ElementLightning = 75}, Talents = {"Master Thundercaller"}, Notes = {"Slay: Any humanoid boss"}}, ["Thundercaller"] = {Rarity = "Common", Stats = {ElementLightning = 1}}, ["Time To Go"] = {Rarity = "Common", Stats = {Agility = 5}}, ["To The Finish"] = {Rarity = "Rare", Stats = {Fortitude = 50}}, ["Torture Mastery"] = {Rarity = "Common", Stats = {ElementBlood = 100}}, ["Tough Love"] = {Rarity = "Common", Stats = {Charisma = 25}, Talents = {"Charismatic Cast"}, Exclusive = {"Narcissist", "Elemental Mentalist"}}, ["True Ether Bullets"] = {Rarity = "Rare", Stats = {Intelligence = 30}, Notes = {"Weapon type: Pistol, Rifle, Greatcannon"}}, ["True Mirage Clone"] = {Rarity = "Rare", Notes = {"Slay: True Heart of Enmity", "Memento: Flame Worshipper"}}, ["True Vantage"] = {Rarity = "Oath", Talents = {"Oath: Silentheart"}, Notes = {"One of: X amount of Attunement Trainers or Pay 10 Knowledge to the Dreadstar"}}, ["Turning of the Wheel"] = {Rarity = "Rare", Stats = {WeaponMedium = 75}, Notes = {"Weapon type: Twinblade"}}, ["Turtle Shell"] = {Rarity = "Common", Stats = {Fortitude = 50}, Talents = {"Knight's Rally"}, Notes = {"Weapon type: Shield"}}, ["Twelve Steps Ahead"] = {Rarity = "Common", Stats = {Intelligence = 80}, Notes = {"Mantra: Prediction"}}, ["Ultrafiltration"] = {Rarity = "Common", Stats = {ElementBlood = 65, ElementMetal = 65}, Talents = {"Composite Path: Alloyblood"}}, ["Ultrakill"] = {Rarity = "Common", Stats = {WeaponLight = 55}, Talents = {"Rapid Fire"}, Notes = {"Weapon type: Pistol"}}, ["Under The Radar"] = {Rarity = "Common", Stats = {Charisma = 60}}, ["Underdog"] = {Rarity = "Common", Stats = {Willpower = 30}}, ["Undying Flame"] = {Rarity = "Rare", Stats = {ElementFire = 40, Willpower = 40}, Notes = {"Mantra: Graceful Flame"}}, ["Unfazed"] = {Rarity = "Common", Stats = {Fortitude = 50, Willpower = 50}, Talents = {"Grasp on Reality"}}, ["Unmatched Dexterity"] = {Rarity = "Oath", Talents = {"Oath: Silentheart"}, Notes = {"One of: \"X amount of Attunement Trainers or Pay 10 Knowledge to the Dreadstar"}}, ["Unnecessary Theatrics"] = {Rarity = "Common", Stats = {Charisma = 75}, Talents = {"Charismatic Cast"}}, ["Unseen Threat"] = {Rarity = "Common", Stats = {Agility = 60}, Talents = {"Deep Wound"}}, ["Unstoppable Force"] = {Rarity = "Rare", Notes = {"Slay: Dravik, The Rat King", "Memento: Saint Jay"}}, ["Unswayed"] = {Rarity = "Common", Stats = {Willpower = 75}}, ["Untouchable"] = {Rarity = "Oath", Talents = {"Oath: Bladeharper"}, Notes = {"Slay: Mind Reflection 2 times"}}, ["Unwavering Focus"] = {Rarity = "Common", Stats = {Intelligence = 60, Strength = 10}}, ["Unwavering Resolve"] = {Rarity = "Common", Stats = {Strength = 40}}, ["Unyielding Frost"] = {Rarity = "Advanced", Power = 15, Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}, Exclusive = {"Glass Path: Crystallization"}}, ["Unyielding Inferno"] = {Rarity = "Common", Power = 5, Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Vacuum Punch"] = {Rarity = "Common", Stats = {ElementWind = 20}, Notes = {"Mantra: Gale Punch"}}, ["Vanishing Wraith"] = {Rarity = "Rare", Stats = {ElementWind = 60}, Talents = {"Phantom Step"}}, ["Vasculitis"] = {Rarity = "Common", Stats = {ElementBlood = 40, Intelligence = 35}}, ["Vengeful Pursuit"] = {Rarity = "Oath", Power = 15, Notes = {"Objective: Purchase in Shop", "Memento: Berserker"}}, ["Voice of the Mad God"] = {Rarity = "Common", Notes = {"Slay: True Heart of Enmity", "Memento: Strange Merchant"}}, ["Volcanic Glass"] = {Rarity = "Advanced", Talents = {"Eruption Path: Lava Serpent", "Glass Path: Crystallization"}}, ["Voltaic Conductor"] = {Rarity = "Common", Stats = {ElementLightning = 40, ElementMetal = 75}, Talents = {"Rending Needle: Conductor"}}, ["Vow of Mastery"] = {Rarity = "Common", Stats = {Charisma = 20}}, ["Warding Radiance"] = {Rarity = "Rare", Power = 10, Notes = {"Objective: Purchase in Shop", "Memento: Flame Worshipper"}}, ["Warrior's Swing"] = {Rarity = "Common", Power = 5, Notes = {"Objective: Purchase in Shop", "Memento: Saint Jay"}}, ["Water off a Duck's Back"] = {Rarity = "Common", Stats = {Intelligence = 50}}, ["Will o' Wisp"] = {Rarity = "Advanced", Notes = {"Objective: Attunement Wisp Mantra"}}, ["Willpower Unbounded"] = {Rarity = "Common", Stats = {Willpower = 75}, Notes = {"Quest: Speak to Akira in the Depths then speak to him again after he moves to Castle Light"}}, ["Wind Step"] = {Rarity = "Common", Stats = {ElementWind = 40}}, ["Windup Battery"] = {Rarity = "Common", Stats = {ElementLightning = 30, Intelligence = 30}}, ["Wisp Convergence"] = {Rarity = "Rare", Talents = {"Oath: Oathless", "Chorus of Souls"}}, ["Wraith Path: Twisted Puppets"] = {Rarity = "Common", Stats = {ElementFire = 40, ElementShadow = 40}, Exclusive = {"Eruption Path: Lava Serpent", "Flashboil", "Azure Flames", "Exotherm Path: Sanguine Blaze"}}, ["Wyvern's Claw"] = {Rarity = "Rare", Stats = {Strength = 15}}, ["You'll Need To Get Past Me"] = {Rarity = "Common", Stats = {Charisma = 75}}}
  _o10083.Mantras = {["Abyssal Ridge"] = {Category = "Combat", Stars = 2}, ["Abyssal Tendrils"] = {Category = "Combat", Stars = 2}, ["Adrenaline Surge"] = {Category = "Support", Stars = 0, Stats = {Agility = 20}}, ["Agile Dash"] = {Category = "Mobility", Stars = 0, Stats = {Agility = 40}}, ["Air Force"] = {Category = "Combat", Stars = 0, Stats = {ElementWind = 1}}, ["Alsin's Aid"] = {Category = "Support", Stars = 0}, ["Arc Beam"] = {Category = "Combat", Stars = 0}, ["Arc Suit"] = {Category = "Support", Stars = 0}, ["Arc Wave"] = {Category = "Combat", Stars = 0}, ["Ardour Slicer"] = {Category = "Combat", Stars = 0}, ["Ascension"] = {Category = "Combat", Stars = 0}, ["Ash Slam"] = {Category = "Combat", Stars = 3, Stats = {ElementFire = 50, Strength = 20}}, ["Astral Wind"] = {Category = "Combat", Stars = 3, Stats = {ElementWind = 50}}, ["Beast Burrow"] = {Category = "Mobility", Stars = 2}, ["Blade of Saints"] = {Category = "Combat", Stars = 0}, ["Blinding Dawn"] = {Category = "Combat", Stars = 0}, ["Blood Orb"] = {Category = "Combat", Stars = 0, Stats = {ElementBlood = 1}}, ["Blood Stakes"] = {Category = "Combat", Stars = 1, Stats = {ElementBlood = 20}}, ["Blood Wisp"] = {Category = "Wisp", Stars = 2, Stats = {ElementBlood = 30}}, ["Bloodcurdle"] = {Category = "Combat", Stars = 3, Stats = {ElementBlood = 50}}, ["Bloodedge"] = {Category = "Combat", Stars = 1, Stats = {ElementBlood = 20}}, ["Bloodtide Ritual"] = {Category = "Combat", Stars = 3, Stats = {ElementBlood = 50}}, ["Bolt Piercer"] = {Category = "Combat", Stars = 2, Stats = {ElementLightning = 30}}, ["Bone Wisp"] = {Category = "Wisp", Stars = 2}, ["Brace"] = {Category = "Support", Stars = 0, Stats = {Fortitude = 75}}, ["Brachial Spear"] = {Category = "Combat", Stars = 2}, ["Burning Servants"] = {Category = "Combat", Stars = 0, Stats = {ElementFire = 1}}, ["Caltrops"] = {Category = "Combat", Stars = 2, Stats = {ElementMetal = 30}}, ["Cauterize"] = {Category = "Combat", Stars = 0}, ["Ceaseless Slashes"] = {Category = "Combat", Stars = 0, Stats = {WeaponLight = 50}}, ["Celestial Assault"] = {Category = "Combat", Stars = 0}, ["Chain Pull"] = {Category = "Support", Stars = 1, Stats = {ElementMetal = 20}}, ["Champion's Whirlthrow"] = {Category = "Combat", Stars = 2, Stats = {ElementWind = 30}}, ["Close Shave"] = {Category = "Combat", Stars = 0}, ["Clutching Shadow"] = {Category = "Combat", Stars = 0, Stats = {ElementShadow = 1}}, ["Combustion Tide"] = {Category = "Combat", Stars = 0}, ["Coral Burst"] = {Category = "Combat", Stars = 2}, ["Crimson Rain"] = {Category = "Combat", Stars = 2, Stats = {ElementBlood = 30}}, ["Crimson Surge"] = {Category = "Combat", Stars = 2, Stats = {ElementBlood = 30}}, ["Crucifixion"] = {Category = "Combat", Stars = 0, Stats = {ElementBlood = 1}}, ["Crystal Impale"] = {Category = "Combat", Stars = 2, Stats = {ElementIce = 30}}, ["Crystal Knee"] = {Category = "Combat", Stars = 2, Stats = {ElementIce = 30}}, ["Dark Blade"] = {Category = "Combat", Stars = 0, Stats = {ElementShadow = 1}}, ["Decimate"] = {Category = "Combat", Stars = 0}, ["Devouring Eye"] = {Category = "Support", Stars = 2, Stats = {ElementShadow = 30}}, ["Disguise"] = {Category = "Support", Stars = 0, Stats = {Charisma = 20}}, ["Dread Breath"] = {Category = "Combat", Stars = 2}, ["Dread Whisper"] = {Category = "Support", Stars = 0, Stats = {Charisma = 50}}, ["Eclipse Kick"] = {Category = "Combat", Stars = 3, Stats = {ElementShadow = 50, Strength = 15}}, ["Electro Carve"] = {Category = "Combat", Stars = 1, Stats = {ElementLightning = 20}}, ["Emotion Wave"] = {Category = "Combat", Stars = 3, Stats = {ElementLightning = 50}}, ["Encircle"] = {Category = "Mobility", Stars = 1, Stats = {ElementShadow = 20}}, ["Enforcer Pull"] = {Category = "Support", Stars = 2}, ["Equalizer"] = {Category = "Combat", Stars = 0}, ["Ether Barrage"] = {Category = "Combat", Stars = 0, Stats = {Intelligence = 30}}, ["Exhaustion Strike"] = {Category = "Combat", Stars = 0, Stats = {Willpower = 40}}, ["Fake Strike"] = {Category = "Combat", Stars = 0}, ["Fire Blade"] = {Category = "Combat", Stars = 0, Stats = {ElementFire = 1}}, ["Fire Eruption"] = {Category = "Combat", Stars = 1, Stats = {ElementFire = 20}}, ["Fire Forge"] = {Category = "Combat", Stars = 1, Stats = {ElementFire = 20}}, ["Fire Gun"] = {Category = "Combat", Stars = 0, Stats = {ElementFire = 1}}, ["Fire Palm"] = {Category = "Combat", Stars = 1, Stats = {ElementFire = 20}}, ["Firing Line"] = {Category = "Combat", Stars = 2, Stats = {ElementMetal = 30}}, ["Flame Assault"] = {Category = "Mobility", Stars = 2, Stats = {ElementFire = 30}}, ["Flame Ballista"] = {Category = "Combat", Stars = 3, Stats = {ElementFire = 50}}, ["Flame Blind"] = {Category = "Support", Stars = 0, Stats = {ElementFire = 1}}, ["Flame Grab"] = {Category = "Combat", Stars = 0, Stats = {ElementFire = 1}}, ["Flame Leap"] = {Category = "Mobility", Stars = 2, Stats = {ElementFire = 30}}, ["Flame of Denial"] = {Category = "Support", Stars = 0, Stats = {ElementFire = 1}}, ["Flame Repulsion"] = {Category = "Combat", Stars = 0, Stats = {ElementFire = 1}}, ["Flame Sentinel"] = {Category = "Combat", Stars = 2, Stats = {ElementFire = 30}}, ["Flame Wisp"] = {Category = "Wisp", Stars = 2, Stats = {ElementFire = 30}}, ["Flaming Scourge"] = {Category = "Combat", Stars = 3, Stats = {ElementFire = 50}}, ["Flare Volley"] = {Category = "Combat", Stars = 2, Stats = {ElementFire = 30}}, ["Flashdraw Strike"] = {Category = "Combat", Stars = 0, Stats = {Agility = 25, WeaponMedium = 60}}, ["Flashfire Sweep"] = {Category = "Combat", Stars = 2, Stats = {ElementFire = 30, ElementLightning = 30}}, ["Flashfusion"] = {Category = "Combat", Stars = 0}, ["Fleeting Sparks"] = {Category = "Combat", Stars = 1, Stats = {ElementLightning = 20}}, ["Frost Grab"] = {Category = "Combat", Stars = 2, Stats = {ElementIce = 30}}, ["Frost Wisp"] = {Category = "Wisp", Stars = 2, Stats = {ElementIce = 30}}, ["Frozen Servants"] = {Category = "Combat", Stars = 0, Stats = {ElementIce = 1}}, ["Gale Lunge"] = {Category = "Combat", Stars = 1, Stats = {ElementWind = 20}}, ["Gale Punch"] = {Category = "Combat", Stars = 1, Stats = {ElementWind = 20}}, ["Gale Wisp"] = {Category = "Wisp", Stars = 2, Stats = {ElementWind = 30}}, ["Galetrap"] = {Category = "Combat", Stars = 1, Stats = {ElementWind = 20}}, ["Gaze"] = {Category = "Support", Stars = 0, Stats = {Willpower = 30}}, ["Glacial Arc"] = {Category = "Mobility", Stars = 1, Stats = {ElementIce = 20}}, ["Glare"] = {Category = "Support", Stars = 0, Stats = {Charisma = 25}}, ["Glorious Charge"] = {Category = "Support", Stars = 0}, ["Graceful Flame"] = {Category = "Support", Stars = 1, Stats = {ElementFire = 20}}, ["Grand Javelin"] = {Category = "Combat", Stars = 2, Stats = {ElementLightning = 30}}, ["Grand Warden's Axe"] = {Category = "Combat", Stars = 0}, ["Heavenly Wind"] = {Category = "Combat", Stars = 1, Stats = {ElementWind = 20}}, ["Hell's Judgement"] = {Category = "Combat", Stars = 0}, ["Hidden Blade"] = {Category = "Support", Stars = 0}, ["Ice Beam"] = {Category = "Combat", Stars = 0, Stats = {ElementIce = 1}}, ["Ice Blade"] = {Category = "Combat", Stars = 1, Stats = {ElementIce = 20}}, ["Ice Carve"] = {Category = "Combat", Stars = 2, Stats = {ElementIce = 30}}, ["Ice Chains"] = {Category = "Combat", Stars = 1, Stats = {ElementIce = 20}}, ["Ice Cubes"] = {Category = "Combat", Stars = 3, Stats = {ElementIce = 50}}, ["Ice Daggers"] = {Category = "Combat", Stars = 1, Stats = {ElementIce = 20}}, ["Ice Eruption"] = {Category = "Combat", Stars = 1, Stats = {ElementIce = 20}}, ["Ice Fissure"] = {Category = "Combat", Stars = 3, Stats = {ElementIce = 50}}, ["Ice Flock"] = {Category = "Combat", Stars = 2, Stats = {ElementIce = 30}}, ["Ice Forge"] = {Category = "Combat", Stars = 1, Stats = {ElementIce = 20}}, ["Ice Lance"] = {Category = "Combat", Stars = 2, Stats = {ElementIce = 30}}, ["Ice Lasers"] = {Category = "Combat", Stars = 2, Stats = {ElementIce = 30}}, ["Ice Skates"] = {Category = "Mobility", Stars = 3, Stats = {ElementIce = 50}}, ["Ice Smash"] = {Category = "Combat", Stars = 1, Stats = {ElementIce = 20}}, ["Ice Spikes"] = {Category = "Combat", Stars = 0, Stats = {ElementIce = 1}}, ["Iceberg"] = {Category = "Support", Stars = 3, Stats = {ElementIce = 50}}, ["Illusory Counter"] = {Category = "Combat", Stars = 0}, ["Illusory Servants"] = {Category = "Combat", Stars = 0}, ["Impel"] = {Category = "Combat", Stars = 0}, ["Infused Slash"] = {Category = "Combat", Stars = 0}, ["Iron Hug"] = {Category = "Combat", Stars = 3, Stats = {ElementMetal = 50}}, ["Iron Quills"] = {Category = "Combat", Stars = 2, Stats = {ElementMetal = 30}}, ["Iron Skin"] = {Category = "Support", Stars = 1, Stats = {ElementMetal = 20}}, ["Iron Slam"] = {Category = "Combat", Stars = 3, Stats = {ElementMetal = 50}}, ["Iron Tether"] = {Category = "Combat", Stars = 2, Stats = {ElementLightning = 30, ElementMetal = 30}}, ["Jet Kick"] = {Category = "Mobility", Stars = 0}, ["Jolt Grab"] = {Category = "Combat", Stars = 0, Stats = {ElementLightning = 1}}, ["Judgement"] = {Category = "Combat", Stars = 0}, ["Karita Divebomb"] = {Category = "Combat", Stars = 0, Stats = {WeaponLight = 20}}, ["Karita Leap"] = {Category = "Mobility", Stars = 0, Stats = {WeaponLight = 20}}, ["Karita Swap"] = {Category = "Support", Stars = 0}, ["Lethal Injection"] = {Category = "Combat", Stars = 0}, ["Lightning Assault"] = {Category = "Mobility", Stars = 2, Stats = {ElementLightning = 30}}, ["Lightning Beam"] = {Category = "Combat", Stars = 0, Stats = {ElementLightning = 1}}, ["Lightning Blade"] = {Category = "Combat", Stars = 0, Stats = {ElementLightning = 1}}, ["Lightning Cloak"] = {Category = "Mobility", Stars = 3, Stats = {ElementLightning = 50}}, ["Lightning Clones"] = {Category = "Combat", Stars = 1, Stats = {ElementLightning = 20}}, ["Lightning Impact"] = {Category = "Combat", Stars = 1, Stats = {ElementLightning = 20}}, ["Lightning Stream"] = {Category = "Support", Stars = 1, Stats = {ElementLightning = 20}}, ["Lightning Strike"] = {Category = "Combat", Stars = 1, Stats = {ElementLightning = 20}}, ["Lord's Slice"] = {Category = "Combat", Stars = 0}, ["Master's Flourish"] = {Category = "Combat", Stars = 0, Stats = {WeaponMedium = 30}}, ["Mecha Gatling"] = {Category = "Combat", Stars = 2}, ["Metal Armament"] = {Category = "Combat", Stars = 3, Stats = {ElementMetal = 50}}, ["Metal Ball"] = {Category = "Mobility", Stars = 2, Stats = {ElementMetal = 30}}, ["Metal Eruption"] = {Category = "Combat", Stars = 0, Stats = {ElementMetal = 1}}, ["Metal Fakeout"] = {Category = "Combat", Stars = 2, Stats = {ElementMetal = 30}}, ["Metal Gatling"] = {Category = "Combat", Stars = 3, Stats = {ElementMetal = 50}}, ["Metal Kick"] = {Category = "Combat", Stars = 1, Stats = {ElementMetal = 20}}, ["Metal Rain"] = {Category = "Combat", Stars = 2, Stats = {ElementMetal = 30}}, ["Metal Rampart"] = {Category = "Mobility", Stars = 0, Stats = {ElementMetal = 1}}, ["Metal Turret"] = {Category = "Support", Stars = 2, Stats = {ElementMetal = 30}}, ["Metal Wisp"] = {Category = "Wisp", Stars = 2, Stats = {ElementMetal = 30}}, ["Mindsoothe"] = {Category = "Support", Stars = 0}, ["Mirror Illusion"] = {Category = "Support", Stars = 0}, ["Needle Barrage"] = {Category = "Combat", Stars = 0, Stats = {ElementMetal = 1}}, ["Neural Pathway"] = {Category = "Mobility", Stars = 0, Stats = {Intelligence = 35}}, ["Onslaught"] = {Category = "Combat", Stars = 0, Stats = {WeaponHeavy = 50}}, ["Oxidizing Rush"] = {Category = "Combat", Stars = 2, Stats = {ElementMetal = 30}}, ["Palm Strike"] = {Category = "Combat", Stars = 0}, ["Parasitic Leech"] = {Category = "Support", Stars = 0}, ["Permafrost Prison"] = {Category = "Combat", Stars = 2, Stats = {ElementIce = 30, ElementShadow = 30}}, ["Pillars of Erisia"] = {Category = "Combat", Stars = 3, Stats = {ElementWind = 50}}, ["Precision Cuts"] = {Category = "Combat", Stars = 0}, ["Prediction"] = {Category = "Combat", Stars = 0, Stats = {Intelligence = 50}}, ["Pressure Blast"] = {Category = "Combat", Stars = 0, Stats = {WeaponHeavy = 30}}, ["Prominence Draw"] = {Category = "Combat", Stars = 0, Stats = {WeaponMedium = 50}}, ["Pumpkin Pitch"] = {Category = "Combat", Stars = 0}, ["Punishment"] = {Category = "Combat", Stars = 0, Stats = {WeaponHeavy = 50}}, ["Radiant Dawn"] = {Category = "Combat", Stars = 0}, ["Radiant Kick"] = {Category = "Combat", Stars = 0}, ["Rally"] = {Category = "Support", Stars = 0, Stats = {Fortitude = 10}}, ["Rapid Punches"] = {Category = "Combat", Stars = 0, Stats = {Strength = 20}}, ["Rapid Slashes"] = {Category = "Combat", Stars = 0, Stats = {WeaponLight = 30}}, ["Razor Blitz"] = {Category = "Combat", Stars = 2, Stats = {ElementBlood = 30}}, ["Reinforce"] = {Category = "Support", Stars = 0, Stats = {Fortitude = 50}}, ["Relentless Flames"] = {Category = "Combat", Stars = 2, Stats = {ElementFire = 30}}, ["Restrain"] = {Category = "Combat", Stars = 0}, ["Revenge"] = {Category = "Combat", Stars = 0}, ["Rhythm Advance"] = {Category = "Combat", Stars = 0}, ["Rising Flame"] = {Category = "Combat", Stars = 2, Stats = {ElementFire = 30}}, ["Rising Frost"] = {Category = "Combat", Stars = 2, Stats = {ElementIce = 30}}, ["Rising Plasma"] = {Category = "Combat", Stars = 0, Stats = {ElementBlood = 50, ElementMetal = 50}}, ["Rising Shadow"] = {Category = "Combat", Stars = 2, Stats = {ElementShadow = 30}}, ["Rising Thunder"] = {Category = "Combat", Stars = 3, Stats = {ElementLightning = 50}}, ["Rising Wind"] = {Category = "Combat", Stars = 2, Stats = {ElementWind = 30}}, ["Rocket Lance"] = {Category = "Combat", Stars = 3, Stats = {ElementMetal = 50}}, ["Rupture"] = {Category = "Combat", Stars = 0}, ["Sanguine Dive"] = {Category = "Mobility", Stars = 1, Stats = {ElementBlood = 20}}, ["Scarlet Cannon"] = {Category = "Combat", Stars = 2, Stats = {ElementBlood = 30}}, ["Scarlet Cyclone"] = {Category = "Combat", Stars = 2, Stats = {ElementBlood = 30}}, ["Searing Snare"] = {Category = "Combat", Stars = 1, Stats = {ElementFire = 20}}, ["Shade Bringer"] = {Category = "Combat", Stars = 3, Stats = {ElementShadow = 50}}, ["Shade Devour"] = {Category = "Support", Stars = 1, Stats = {ElementShadow = 20}}, ["Shade Step"] = {Category = "Mobility", Stars = 2, Stats = {ElementShadow = 30}}, ["Shade Wisp"] = {Category = "Wisp", Stars = 2, Stats = {ElementShadow = 30}}, ["Shadow Assault"] = {Category = "Mobility", Stars = 2, Stats = {ElementShadow = 30}}, ["Shadow Chains"] = {Category = "Combat", Stars = 1, Stats = {ElementShadow = 20}}, ["Shadow Eruption"] = {Category = "Combat", Stars = 1, Stats = {ElementShadow = 20}}, ["Shadow Gun"] = {Category = "Combat", Stars = 0, Stats = {ElementShadow = 1}}, ["Shadow Meteors"] = {Category = "Combat", Stars = 2, Stats = {ElementShadow = 30}}, ["Shadow Roar"] = {Category = "Combat", Stars = 2, Stats = {ElementShadow = 30}}, ["Shadow Seekers"] = {Category = "Combat", Stars = 1, Stats = {ElementShadow = 20}}, ["Shadow Vortex"] = {Category = "Combat", Stars = 3, Stats = {ElementShadow = 50}}, ["Shoulder Bash"] = {Category = "Combat", Stars = 0, Stats = {Fortitude = 35}}, ["Sightless Beam"] = {Category = "Combat", Stars = 0}, ["Sing"] = {Category = "Support", Stars = 0, Stats = {Charisma = 25}}, ["Sinister Halo"] = {Category = "Combat", Stars = 0}, ["Skycrash"] = {Category = "Combat", Stars = 0}, ["Skyshatter Kick"] = {Category = "Combat", Stars = 0, Stats = {Strength = 80}}, ["Slice 'n' Dice"] = {Category = "Combat", Stars = 0, Stats = {WeaponMedium = 60}}, ["Soul Beam"] = {Category = "Combat", Stars = 0}, ["Soulflare Siphon"] = {Category = "Combat", Stars = 2, Stats = {ElementBlood = 30}}, ["Sovereign Drive"] = {Category = "Combat", Stars = 0}, ["Spark Swap"] = {Category = "Support", Stars = 3, Stats = {ElementLightning = 50}}, ["Spinning Serum"] = {Category = "Combat", Stars = 2}, ["Storm Blades"] = {Category = "Combat", Stars = 2, Stats = {ElementLightning = 30}}, ["Strong Leap"] = {Category = "Mobility", Stars = 0, Stats = {Strength = 50}}, ["Strong Left"] = {Category = "Combat", Stars = 0, Stats = {Strength = 20}}, ["Summon Cauldron"] = {Category = "Support", Stars = 0, Stats = {Intelligence = 20}}, ["Symbiotic Sustain"] = {Category = "Support", Stars = 0}, ["Table Flip"] = {Category = "Combat", Stars = 0, Stats = {Strength = 40}}, ["Tacet Drop Kick"] = {Category = "Combat", Stars = 0}, ["Tacet Kick"] = {Category = "Combat", Stars = 0}, ["Taunt"] = {Category = "Support", Stars = 0, Stats = {Charisma = 25}}, ["Tempest Blitz"] = {Category = "Mobility", Stars = 2, Stats = {ElementLightning = 30, ElementWind = 30}}, ["Throw"] = {Category = "Combat", Stars = 2, Stats = {Strength = 35}}, ["Thunder Kick"] = {Category = "Combat", Stars = 1, Stats = {ElementLightning = 20}}, ["Thunder Wisp"] = {Category = "Wisp", Stars = 2, Stats = {ElementLightning = 30}}, ["Tornado"] = {Category = "Combat", Stars = 1, Stats = {ElementWind = 20}}, ["Tornado Kick"] = {Category = "Combat", Stars = 0, Stats = {ElementWind = 1}}, ["Tranquil Circle"] = {Category = "Support", Stars = 0}, ["Twincleave"] = {Category = "Combat", Stars = 0, Stats = {WeaponMedium = 50}}, ["Twinstrikes"] = {Category = "Combat", Stars = 0, Stats = {Agility = 60, Strength = 40}}, ["Twister Kicks"] = {Category = "Combat", Stars = 1, Stats = {ElementWind = 20}}, ["Umbral Slash"] = {Category = "Combat", Stars = 2, Stats = {ElementShadow = 30}}, ["Updraft"] = {Category = "Combat", Stars = 1, Stats = {ElementWind = 20}}, ["Vein Tendrils"] = {Category = "Mobility", Stars = 2, Stats = {ElementBlood = 30}}, ["Veinbreaker"] = {Category = "Combat", Stars = 2, Stats = {ElementBlood = 30}}, ["Vicious Descent"] = {Category = "Combat", Stars = 1, Stats = {ElementBlood = 20}}, ["Warden Blades"] = {Category = "Combat", Stars = 0, Stats = {ElementIce = 1}}, ["Warp Kick"] = {Category = "Combat", Stars = 0}, ["Whirling Blade"] = {Category = "Combat", Stars = 2}, ["Wind Blade"] = {Category = "Combat", Stars = 0, Stats = {ElementWind = 1}}, ["Wind Carve"] = {Category = "Combat", Stars = 2, Stats = {ElementWind = 30}}, ["Wind Forge"] = {Category = "Combat", Stars = 1, Stats = {ElementWind = 20}}, ["Wind Gun"] = {Category = "Combat", Stars = 2, Stats = {ElementWind = 30}}, ["Wind Passage"] = {Category = "Mobility", Stars = 3, Stats = {ElementWind = 50}}}
  return _o10083
end
_o8389["Games/Deepwoken/Library/DeepwokenLibrary.lua"] = function(...)
  local _o10084, _o10085 = {}, Services.ReplicatedStorage:FindFirstChild("EffectReplicator")
  _o10084.EffectReplicator = _o10085 and require(_o10085)
  _o10084.Requests = Services.ReplicatedStorage:FindFirstChild("Requests")
  _o10084.MenuPlaceId = 4111023553
  _o10084.PlaceIds = {EtreanLuminant = 6032399813, EasternLuminant = 6473861193, Depths = 5735553160, TrialOfOne = 8668476218}
  _o10084.Realms = {["Eastern Luminant"] = {Position = Vector3.new(-2637.46, 721.63, -6722.5200000000004)}, ["Etrean Luminant"] = {Position = Vector3.new(-534.85000000000002, 705.59000000000003, -4757.5299999999997)}, ["Trial Of One"] = {Position = Vector3.new(-959, 146, -6659)}, ["Voidheart"] = {Position = Vector3.new(-20300, 19715, -19530)}, ["Depths"] = {Positions = {[6032399813] = Vector3.new(1014.74, -1.52, 3668.46), [6473861193] = Vector3.new(-5555.25, -1.52, -11837.219999999999)}}}
  _o10084.RealmNames = {"Eastern Luminant", "Etrean Luminant", "Depths", "Trial Of One", "Erisia", "Voidheart"}
  _o10084.ModOfficePosition = CFrame.new(40000, 40200, 40000)
  _o10084.ModOfficePitPosition = Vector3.new(39911.367200000001, 39980.9375, 39708.320299999999)
  _o10084.AfterlifeSpawn = CFrame.new(2905.59888, 1131.6877400000001, 1744.6584499999999)
  _o10084.WipePlayerRange = 250
  _o10084.StrikeRestHeight = 60
  _o10084.DepthsWipeHeight = -2700
  _o10084.NoStunEffects = {"CarryObject", "UsingSpell", "NoAttack", "Dodged", "NoRoll", "PreventRoll", "Stun", "Action", "Carried", "MobileAction", "PreventAction", "LightAttack", "Blocking", "ClientSide", "NoParkour", "Pinned"}
  _o10084.FastSwingEffects = {"OffhandAttack", "HeavyAttack", "MediumAttack", "LightAttack", "UsingSpell"}
  _o10084.RollFatigueEffects = {"RollCancelFatigue", "DownComesTheClaw"}
  _o10084.HazardTypes = {"Lava", "Acid", "Void Goop", "Thunder Water", "Ice Water", "Kill Bricks"}
  _o10084.AttackModificationTypes = {"Fast Swing", "Dash Casting", "Perfect Cast"}
  _o10084.RollModificationTypes = {"Roll Cancel", "Static Roll", "No Roll Fatigue"}
  _o10084.RagdollModificationTypes = {"Ragdoll Cancel", "Ragdoll Collision"}
  _o10084.ClientActionTypes = {"Dodge", "Block"}
  _o10084.WeatherTypes = {"Wind", "Rain Noise"}
  _o10084.TextbookTypes = {"Math", "Charisma"}
  _o10084.HazardNames = {Lava = "Lava", Acid = "Acid", EthironVoidGoop = "Void Goop", ThunderWater = "Thunder Water", IceWater = "Ice Water"}
  _o10084.KillBrickNames = {"KillBrick", "KillPlane", "LifeField", "ChasmBrick"}
  _o10084.ExtraStatusEffects = {"Blinded", "Confusion", "Dazed", "Sluggish"}
  _o10084.PassiveStatusEffects = {["Blinded Talent"] = "Blinded", ["Blind Flaw"] = "Blind"}
  _o10084.ArtifactNames = {"BigArtifact", "SmallArtifact"}
  _o10084.RagdollEffects = {"Knocked", "Ragdoll"}
  _o10084.DepthsElevatorPosition = CFrame.new(2966, -2262, 1583)
  _o10084.DepthsElevatorTopHeight = -1570
  _o10084.DepthsElevatorReadyHeight = -2272
  _o10084.DepthsHidePosition = Vector3.new(2966, -2327, 1779)
  _o10084.DepthsRideTimeout = 60
  _o10084.DepthsStreamTimeout = 20
  _o10084.DepthsEscapeRetry = 30
  _o10084.DepthsGuardianNames = {"deepknight", "angel"}
  _o10084.TalentSpoofList = {"Aerogliding", "All-Seeing Eye", "Arc Module: Dash", "Arc Module: Leap", "Armored Plating", "Blinded", "Blinkstep", "Both Ends", "Breeze", "Captain Etrea", "Chained Ring", "Conditioning", "Cutting Pace", "Death from Above", "Deepbound Contract", "Diver's Resilience", "Double Jump", "Endurance Runner", "Ether Proselyte", "Ethiron's Gaze", "Ferryman's Ring", "Fictitious Force", "Flashwind", "Float Like a Butterfly", "Freestyler's Band", "Haste", "Heart Reverb", "Hyperbody", "Kick Off", "Konga's Clutch Ring", "Lightweight", "Lowstride", "Master Craftsman", "Moving Fortress", "Murmur: Ardour", "Murmur: Rhythm", "Murmur: Tacet", "Navae's Guidance", "Nightchild", "Oath: Blindseer", "Oath: Jetstriker", "OneBit", "Perpetual Distillery", "Pickpocket", "Rush", "Rush of Ancients", "Seaborne", "Slick", "Slider Style", "Smell of Blood", "Soul Rip", "Stratos Step", "Swiftfoot", "Tap Dancer", "Total Silence", "Trained Legs", "Union Pager", "Unmatched Dexterity", "Vacant", "Void Glutton", "Volt Reflex", "Wind Step", "Woodland Terrain", "Wormwarder"}
  _o10084.ModifierStrings = {["Fragile Heart"] = "IronHeart", ["Crestfallen"] = "Crestfallen", ["Deep Champion"] = "DeepChampion", ["Dissonant"] = "Dissonant", ["Hollow"] = "Hollow", ["Slowburn"] = "Slowburn", ["Dealbreaker"] = "Dealbreaker", ["Loose Change"] = "LooseChange", ["High Velocity"] = "HighVelocity", ["Ironwoken"] = "Ironwoken", ["One Bit"] = "OneBit", ["Destined"] = "Destined", ["Vow of Thorns"] = "IronVow", ["Glass Bones"] = "GlassBones"}
  _o10084.EtreanGuildSpots = {CFrame.new(-998.37194799999997, 998.55743399999994, -7053.7543900000001), CFrame.new(-797.30981399999996, 1022.25336, -6897.5991199999999), CFrame.new(-634.88018799999998, 1033.1711399999999, -6934.0766599999997), CFrame.new(-529.78796399999999, 1033.1961699999999, -6917.1835899999996), CFrame.new(-721.53936799999997, 1066.04602, -7103.9663099999998), CFrame.new(-949.80444299999999, 1066.0499299999999, -7459.1020500000004)}
  _o10084.EasternGuildSpots = {CFrame.new(-2392.1118200000001, 203.36651599999999, 4273.3989300000003), CFrame.new(-2351.3596200000002, 296.03054800000001, 4256.5273399999996), CFrame.new(-2302.16138, 176.718018, 4226.0698199999997), CFrame.new(-2247.1533199999999, 474.10794099999998, 4947.1762699999999), CFrame.new(-2063.4841299999998, 433.94937099999999, 5039.5165999999999), CFrame.new(-1782.03467, 342.703033, 4696.1328100000001)}
  _o10084.MantraNames = {["Choke:Fire"] = "Flame Grab", ["Trap:Wind"] = "Galetrap", ["Pierce:Wind"] = "Gale Lunge", ["Forge:Wind"] = "Wind Forge", ["Dash:Agility"] = "Dash", ["Devour:Shadow"] = "Shade Devour", ["Counter:Illusion"] = "Illusory Counter", ["Palm:Shadow"] = "Shadow Meteor", ["Reinforce:Fortitude"] = "Reinforce", ["StrongPunch:Strength"] = "Strong Left", ["StrongPunchWeapon:Medium"] = "Master's Flourish", ["Antiair:Contractor"] = "Equalizer", ["Astral:Wind"] = "Astral Wind", ["Judgement:Contractor"] = "Judgement", ["Reel:Contractor"] = "Lord's Slice", ["RisingSlash:Wind"] = "Rising Wind", ["Wisp:Wind"] = "Gale Wisp", ["Wisp:Fire"] = "Flame Wisp", ["WingsStar:kindred"] = "Ascension", ["StrongPunch:Fire"] = "Ash Slam", ["Bringer:Shadow"] = "Shade Bringer", ["RisingSlash:Fire"] = "Rising Flame", ["RapidArms:Starkindred"] = "Sinister Halo", ["Graceful:Fire"] = "Graceful Flame", ["Blade:Fire"] = "Fire Blade", ["AngelSlash:Starkindred"] = "Celestial Assault", ["Gun:Shadow"] = "Shadow Gun", ["RisingSlash:Shadow"] = "Rising Shadow", ["Squad:Illusion"] = "Illusory Servants", ["Strike:Fortitude"] = "Shoulder Bash", ["StrongPunch:Shadow"] = "Eclipse Kick", ["Beam:Ice"] = "Ice Beam", ["Blade:Ice"] = "Ice Blade", ["DownAir:Ice"] = "Crystal Impale", ["Eruption:Ice"] = "Ice Eruption", ["Eruption:Wind"] = "Tornado", ["Pierce:Ice"] = "Ice Lance", ["Skate:Ice"] = "Ice Skate", ["Toss:Bonekeeper"] = "Brachial Spear", ["Toss:Enforcer"] = "Enforcer Pull", ["Zone:Illusion"] = "Illusory Realm", ["Kick:Lightning"] = "Thunder Kick", ["RisingSlash:Lightning"] = "Rising Thunder", ["Blade:Lightning"] = "Lightning Blade", ["HeavenlyStrike:Wind"] = "Heavenly Wind", ["Toss:Lightning"] = "Grand Javelin", ["Palm:Fire"] = "Fire Palm", ["Blade:Wind"] = "Wind Blade", ["Barrage:Strength"] = "Rapid Punches", ["Forge:Ice"] = "Ice Shurikens"}
  _o10084.StatMaximums = {Weapons = {Damage = 7, Penetration = 15, Weight = 10}, Headwear = {Health = 30, Ether = 30, MonsterDmg = 15, PhyArmor = 15, EleArmor = 15, MonsterArmor = 15}, Facewear = {Ether = 30, Sanity = 30, MonsterDmg = 15}, Earrings = {Ether = 30, Sanity = 30, MonsterDmg = 15}, Neckwear = {Health = 30, Ether = 10, MonsterDmg = 7}, Rings = {Health = 30, Ether = 30, Sanity = 10, Posture = 5, MonsterDmg = 15}, Arms = {Health = 30, Ether = 30, MonsterDmg = 15, PhyArmor = 15, EleArmor = 15, MonsterArmor = 15}, Legs = {Health = 30, Ether = 30, MonsterDmg = 15}}
  _o10084.IconOffsets = {Weapons = 140, Headwear = 60, Facewear = 80, Earrings = 100, Neckwear = 180, Schematics = 120, Arms = 20, Legs = 40, Treasure = 200, Rings = 0}
  _o10084.RarityColors = {Common = "40504c", Uncommon = "a38e65", Rare = "885353", Enchant = "e2ffe7", Legendary = "9058ac", Mythic = "47ccaf", Relic = "96f58f", Unique = "952269"}
  _o10084.StatLootFilters = {Weapons = {Flag = "Stat_Loot_Weapon", Strict = "Stat_Loot_Weapon_Precise", Stats = {{"PEN", "Stat_Loot_Weapon_Pen_Value"}, {"Weight", "Stat_Loot_Weapon_Weight_Value"}, {"Damage", "Stat_Loot_Weapon_Damage_Value"}}}, Headwear = {Flag = "Stat_Loot_Headwear", Strict = "Stat_Loot_Headwear_Precise", Stats = {{"HP", "Stat_Loot_Headwear_Health_Value"}, {"ETH", "Stat_Loot_Headwear_Ether_Value"}, {"Monster DMG", "Stat_Loot_Headwear_MonsterDmg_Value"}, {"Physical Armor", "Stat_Loot_Headwear_PhyArmor_Value"}, {"Elemental Armor", "Stat_Loot_Headwear_EleArmor_Value"}, {"Monster Armor", "Stat_Loot_Headwear_MonsterArmor_Value"}}}, Arms = {Flag = "Stat_Loot_Arms", Strict = "Stat_Loot_Arms_Precise", Stats = {{"HP", "Stat_Loot_Arms_Health_Value"}, {"ETH", "Stat_Loot_Arms_Ether_Value"}, {"Monster Dmg", "Stat_Loot_Arms_MonsterDmg_Value"}, {"Physical Armor", "Stat_Loot_Arms_PhyArmor_Value"}, {"Elemental Armor", "Stat_Loot_Arms_EleArmor_Value"}, {"Monster Armor", "Stat_Loot_Arms_MonsterArmor_Value"}}}, Legs = {Flag = "Stat_Loot_Legs", Strict = "Stat_Loot_Legs_Precise", Stats = {{"HP", "Stat_Loot_Legs_Health_Value"}, {"ETH", "Stat_Loot_Legs_Ether_Value"}, {"Monster DMG", "Stat_Loot_Legs_MonsterDmg_Value"}}}, Facewear = {Flag = "Stat_Loot_Facewear", Strict = "Stat_Loot_Facewear_Precise", Stats = {{"ETH", "Stat_Loot_Facewear_Ether_Value"}, {"SAN", "Stat_Loot_Facewear_Sanity_Value"}, {"Monster DMG", "Stat_Loot_Facewear_MonsterDmg_Value"}}}, Earrings = {Flag = "Stat_Loot_Earrings", Strict = "Stat_Loot_Earrings_Precise", Stats = {{"ETH", "Stat_Loot_Earrings_Ether_Value"}, {"SAN", "Stat_Loot_Earrings_Sanity_Value"}, {"Monster DMG", "Stat_Loot_Earrings_MonsterDmg_Value"}}}, Neckwear = {Flag = "Stat_Loot_Neckwear", Strict = "Stat_Loot_Neckwear_Precise", Stats = {{"HP", "Stat_Loot_Neckwear_Health_Value"}, {"ETH", "Stat_Loot_Neckwear_Ether_Value"}, {"Monster DMG", "Stat_Loot_Neckwear_MonsterDmg_Value"}}}, Rings = {Flag = "Stat_Loot_Rings", Strict = "Stat_Loot_Rings_Precise", Stats = {{"HP", "Stat_Loot_Rings_Health_Value"}, {"ETH", "Stat_Loot_Rings_Ether_Value"}, {"SAN", "Stat_Loot_Rings_Sanity_Value"}, {"Posture", "Stat_Loot_Rings_Posture_Value"}, {"Monster Dmg", "Stat_Loot_Rings_MonsterDmg_Value"}}}}
  _o10084.LootRarities = {"Common", "Uncommon", "Rare", "Enchant", "Legendary", "Mythic", "Unique"}
  _o10084.AlwaysLootCategories = {"Relics", "Enchant Stones", "Deep Gems", "Legendary Weapons", "Kyrsan Medallions"}
  _o10084.Enchants = {"Astral", "Blazing", "Chilling", "Deferred", "Detonation", "Elastic", "Gluttony", "Grim", "Harrowing", "Heroism", "Metal", "Nemesis", "Obfuscation", "Providence's Thorns", "Sear", "Solar", "Stone", "Storm", "Stormbreaker", "Tears of the Edenkite", "Umbral Knight", "Vampirism", "Wild", "Curse of the Bloodthirsty", "Curse of the No Life King", "Curse of the Unbidden", "Curse of Yun'Shul", "Curse Of Repulsion", "Curse of Rhaemen's Ember", "Adhesive", "Allure", "Bounce", "Displacement", "Drowned", "Entanglement", "Ferocity", "Multiplicity", "Stench", "Viscosity"}
  _o10084.IdentityServerLabels = {ServerTitle = true, ServerRegion = true, ServerAge = true, Slot = true, Realm = true, Date = true}
  _o10084.MaskedTextAttribute = "OriginalText"
  _o10084.KeyOptions = {"Q", "E", "R", "F", "G", "Z", "X", "C", "V"}
  local _o10086, _o10087 = nil, {}
  local function _o10088(_o10089)
    return tostring(_o10089.Visible) .. "|" .. _o10089.ImageTransparency .. "|" .. tostring(_o10089.ImageColor3)
  end
  local function _o10090()
    return Utility:GetPlayer():FindFirstChild("PlayerGui")
  end
  local function _o10091(_o10092, ...)
    local _o10093 = _o10092
    for _o10094, _o10095 in ipairs({...}) do
      _o10093 = _o10093 and _o10093:FindFirstChild(_o10095)
    end
    return _o10093
  end
  local function _o10096(_o10097, _o10098)
    return (Vector3.new(_o10097.X, 0, _o10097.Z) - Vector3.new(_o10098.X, 0, _o10098.Z)).Magnitude
  end
  function _o10084.HasEffect(_o10099, _o10100)
    return _o10099.EffectReplicator ~= nil and _o10099.EffectReplicator:FindEffect(_o10100) ~= nil
  end
  function _o10084.TrackEffects(_o10101, _o10102)
    return _o10101.EffectReplicator.EffectAdded:Connect(_o10102)
  end
  function _o10084.IsInAir(_o10103)
    local _o10104 = Utility:GetCharacterTimeout() and Utility:GetHumanoid()
    if not _o10104 then
      return false
    end
    if _o10103:HasEffect("Swimming") then
      return false
    end
    local _o10105 = _o10104:GetState()
    return _o10105 == Enum.HumanoidStateType.Freefall or _o10105 == Enum.HumanoidStateType.Jumping or _o10103:HasEffect("AirBorne")
  end
  _o10084.KeybindCache = {}
  _o10084.FailedKeybinds = {}
  function _o10084.FindGameKeeper(_o10106, _o10107)
    for _o10108, _o10109 in filtergc("function", {Name = "gk"}, false) do
      if rawget(getfenv(_o10109), "scr") == _o10107 and type(getupvalues(_o10109)[1]) == "table" then
        return _o10109
      end
    end
  end
  function _o10084.GetKeybind(_o10110, _o10111)
    if not _o10110.BypassReady then
      return nil
    end
    local _o10112 = Utility:GetCharacter()
    local _o10113 = _o10112 and _o10112:FindFirstChild("InputClient", true)
    local _o10114 = _o10113 and _o10113.Parent:FindFirstChild("Requests")
    local _o10115 = _o10114 and _o10114:FindFirstChild(_o10111)
    if _o10115 then
      return _o10115
    end
    local _o10116 = Services.ReplicatedStorage:FindFirstChild("Requests")
    local _o10117 = _o10116 and _o10116:FindFirstChild(_o10111)
    if _o10117 then
      return _o10117
    end
    if not _o10113 or _o10110.FailedKeybinds[_o10111] then
      return nil
    end
    if _o10110.KeybindCharacter ~= _o10112 then
      _o10110.KeybindCache = {}
      _o10110.KeybindCharacter = _o10112
    end
    if _o10110.KeybindCache[_o10111] and _o10110.KeybindCache[_o10111].Parent then
      return _o10110.KeybindCache[_o10111]
    end
    if not _o10110.GameKeeper or rawget(getfenv(_o10110.GameKeeper), "scr") ~= _o10113 then
      _o10110.GameKeeper = _o10110:FindGameKeeper(_o10113)
    end
    if not _o10110.GameKeeper then
      return nil
    end
    local _o10118, _o10119 = _o10110.GameKeeper, nil
    local _o10120, _o10121 = task.spawn(function()
      setthreadidentity(2)
      setfenv(0, getfenv(_o10118))
      _o10119 = _o10118(_o10111)
    end), os.clock()
    repeat
      task.wait()
    until _o10119 or os.clock() - _o10121 > 3
    if not _o10119 then
      pcall(task.cancel, _o10120)
      _o10110.FailedKeybinds[_o10111] = true
      return nil
    end
    _o10110.KeybindCache[_o10111] = _o10119
    return _o10119
  end
  function _o10084.FindRootClosure(_o10122, _o10123, _o10124)
    for _o10125, _o10126 in filtergc("function", _o10123, false) or {} do
      if table.find(getupvalues(_o10126), _o10124) then
        return _o10126
      end
    end
    return nil
  end
  function _o10084.FindUpvalue(_o10127, _o10128, _o10129, _o10130)
    for _o10131, _o10132 in getupvalues(_o10128) do
      if type(_o10132) == _o10129 and (not _o10130 or math.abs(_o10130 - _o10132) < 1.5) then
        return _o10131
      end
    end
    return nil
  end
  function _o10084.GetRequest(_o10133, _o10134)
    return _o10133.Requests and _o10133.Requests:FindFirstChild(_o10134) or nil
  end
  function _o10084.CreateClickInput(_o10135, _o10136)
    local _o10137 = {A = false, S = false, D = false, W = false, ctrl = false, Space = false, Right = false, Left = true}
    for _o10138, _o10139 in pairs(_o10136 or {}) do
      _o10137[_o10138] = _o10139
    end
    return _o10137
  end
  function _o10084.SwingM1(_o10140, _o10141, _o10142)
    local _o10143 = _o10140:GetKeybind("LeftClick")
    if _o10143 then
      _o10143:FireServer(_o10140:IsInAir(), _o10141 or Utility:GetPlayer():GetMouse().Hit, _o10140:CreateClickInput(_o10142))
    end
  end
  function _o10084.Critical(_o10144)
    local _o10145 = _o10144:GetKeybind("CriticalClick")
    if _o10145 then
      _o10145:FireServer(_o10144:IsInAir())
    end
  end
  function _o10084.Dodge(_o10146)
    local _o10147 = _o10146:GetKeybind("Dodge")
    if _o10147 then
      _o10147:FireServer("roll", {ancient = false, spin_attack = _o10146:HasEffect("SpinAttack"), in_air = _o10146:IsInAir()})
    end
  end
  function _o10084.GetJumpKey(_o10148)
    local _o10149, _o10150 = pcall(require, Services.ReplicatedStorage:FindFirstChild("KeyBinds"))
    local _o10151, _o10152 = false
    if _o10149 and type(_o10150) == "table" and _o10150.GetBinding then
      _o10151, _o10152 = pcall(_o10150.GetBinding, "Jump")
    end
    local _o10153 = _o10151 and type(_o10152) == "table" and _o10152.Keyboard1
    return type(_o10153) == "string" and pcall(function()
      return Enum.KeyCode[_o10153]
    end) and _o10153 or "Space"
  end
  function _o10084.Jump(_o10154, _o10155)
    Utility:SendKey(_o10154:GetJumpKey(), _o10155 or 0.10000000000000001)
  end
  function _o10084.SetBlocking(_o10156, _o10157)
    local _o10158 = _o10156:GetKeybind(_o10157 and "Block" or "Unblock")
    if _o10158 then
      _o10158:FireServer()
    end
  end
  function _o10084.HasAnyEffect(_o10159, _o10160)
    for _o10161, _o10162 in ipairs(_o10160) do
      if _o10159:HasEffect(_o10162) then
        return true
      end
    end
    return false
  end
  function _o10084.Feint(_o10163)
    local _o10164, _o10165 = _o10163:GetKeybind("FeintClick"), _o10163:GetKeybind("FeintRelease")
    if _o10164 then
      _o10164:FireServer(_o10163:CreateClickInput({Left = false}))
    end
    if _o10165 then
      _o10165:FireServer()
    end
  end
  function _o10084.Parry(_o10166, _o10167, _o10168)
    if _o10166:HasEffect("Blocking") then
      _o10166:SetBlocking(false)
      task.wait()
    end
    local _o10169 = os.clock()
    _o10166:SetBlocking(true)
    while not _o10166:HasEffect("Blocking") and os.clock() - _o10169 < _o10167 do
      task.wait()
      if not _o10166:HasAnyEffect({"Action", "Knocked"}) then
        _o10166:SetBlocking(true)
      end
    end
    while true do
      local _o10170 = _o10168 and _o10168()
      if not _o10170 and os.clock() - _o10169 >= _o10167 then
        break
      elseif _o10170 == "Repress" and not _o10166:HasEffect("ParryCool") then
        _o10166:SetBlocking(false)
        task.wait()
        _o10166:SetBlocking(true)
      end
      task.wait()
    end
    _o10166:SetBlocking(false)
  end
  function _o10084.Slide(_o10171, _o10172)
    local _o10173, _o10174 = _o10171:GetKeybind("ServerSlide"), _o10171:GetKeybind("ServerSlideStop")
    if not _o10173 or not _o10174 then
      return
    end
    _o10173:FireServer(true)
    task.wait(_o10172)
    _o10174:FireServer()
  end
  function _o10084.DealFallDamage(_o10175, _o10176)
    local _o10177 = _o10175:GetKeybind("FallDamage")
    if _o10177 then
      _o10177:FireServer(_o10176, false)
    end
  end
  function _o10084.KillSelf(_o10178)
    local _o10179 = Utility:GetCharacterTimeout() and Utility:GetHumanoid()
    if _o10179 then
      _o10178:DealFallDamage(_o10179.Health + _o10179.MaxHealth)
    end
  end
  function _o10084.VoidCharacter(_o10180)
    local _o10181 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if _o10181 then
      _o10181.CFrame = _o10181.CFrame + Vector3.new(0, 9000000000, 0)
    end
  end
  function _o10084.GetHealthFraction(_o10182)
    local _o10183 = Utility:GetCharacterTimeout() and Utility:GetHumanoid()
    if not _o10183 or _o10183.MaxHealth <= 0 then
      return 1
    end
    return _o10183.Health / _o10183.MaxHealth
  end
  function _o10084.GetLevel(_o10184)
    local _o10185 = Utility:GetCharacterTimeout()
    return _o10185 and _o10185:GetAttribute("Level") or 0
  end
  function _o10084.GetStat(_o10186, _o10187)
    local _o10188 = Utility:GetCharacterTimeout()
    return _o10188 and _o10188:GetAttribute("Stat_" .. _o10187) or 0
  end
  function _o10084.IsOverweight(_o10189, _o10190)
    local _o10191 = Utility:GetCharacterTimeout() and Utility:GetHumanoid()
    local _o10192, _o10193 = _o10191 and _o10191:GetAttribute("CarryLoad"), _o10191 and _o10191:GetAttribute("CarryMax")
    if not _o10192 or not _o10193 then
      return false
    end
    return _o10192 >= _o10193 * (1 + (_o10190 or 0.20000000000000001))
  end
  function _o10084.GetWeapon(_o10194)
    local _o10195 = Utility:GetCharacterTimeout()
    return _o10195 and _o10195:FindFirstChild("Weapon") or Utility:GetUserBackpack():FindFirstChild("Weapon")
  end
  function _o10084.EquipTool(_o10196, _o10197)
    local _o10198 = Utility:GetCharacterTimeout() and Utility:GetHumanoid()
    if not _o10198 or not _o10197 then
      return
    end
    if _o10197.Name == "Weapon" then
      return _o10196:DrawWeapon()
    end
    _o10198:UnequipTools()
    task.wait(0.10000000000000001)
    _o10198:EquipTool(_o10197)
  end
  function _o10084.GetCurrency(_o10199, _o10200)
    local _o10201 = _o10091(_o10090(), "CurrencyGui", "CurrencyFrame", _o10200, "Amount")
    if not _o10201 then
      return nil
    end
    return tonumber((_o10201.Text:gsub("%D", ""))) or 0
  end
  function _o10084.FindKnockedItem(_o10202)
    local _o10203 = Utility:GetUserBackpack()
    local _o10204 = _o10203:FindFirstChild("Handle", true)
    return _o10204 and _o10204.Parent or _o10203:FindFirstChild("Weapon") or Utility:GetCharacterTimeout() and Utility:GetCharacter():FindFirstChild("Weapon")
  end
  function _o10084.HasPassive(_o10205, _o10206)
    return _o10205.EffectReplicator ~= nil and _o10205.EffectReplicator.Passives[_o10206] ~= nil
  end
  function _o10084.SpoofPassives(_o10207, _o10208)
    local _o10209, _o10210 = _o10207.EffectReplicator.Passives, {}
    for _o10211, _o10212 in ipairs(_o10208) do
      if not _o10209[_o10212] then
        _o10209[_o10212] = true
        table.insert(_o10210, _o10212)
      end
    end
    return _o10210
  end
  function _o10084.RemovePassive(_o10213, _o10214)
    _o10213.EffectReplicator.Passives[_o10214] = nil
  end
  function _o10084.IsPlantBased(_o10215, _o10216)
    local _o10217, _o10218 = _o10216:GetAttribute("RichStats"), _o10216:GetAttribute("FoodType")
    return _o10217 and _o10217:find("Plant") ~= nil or _o10218 and _o10218:find("Plant") ~= nil or false
  end
  function _o10084.FindFood(_o10219, _o10220)
    for _o10221, _o10222 in ipairs(Utility:GetUserBackpack():GetChildren()) do
      if (_o10222:GetAttribute("FoodType") or _o10222:GetAttribute("RichStats")) and (not _o10220 or _o10219:IsPlantBased(_o10222)) then
        return _o10222
      end
    end
    return nil
  end
  function _o10084.EatFood(_o10223, _o10224)
    local _o10225 = Utility:GetCharacterTimeout()
    if not _o10225 or not _o10224 then
      return
    end
    _o10224.Parent = _o10225
    task.wait(0.10000000000000001)
    _o10224:Activate()
    task.wait(1)
  end
  function _o10084.IsMob(_o10226, _o10227)
    return _o10227.Name:sub(1, 1) == "."
  end
  function _o10084.FindMob(_o10228, _o10229)
    local _o10230 = _o10229:lower()
    for _o10231, _o10232 in ipairs(Services.Workspace.Live:GetChildren()) do
      if _o10232.Name:lower():find(_o10230, 1, true) then
        return _o10232
      end
    end
    return nil
  end
  function _o10084.HasRichMobs(_o10233)
    for _o10234, _o10235 in ipairs(Services.Workspace.Live:GetChildren()) do
      if _o10235:GetAttribute("MOB_rich_name") then
        return true
      end
    end
    return false
  end
  function _o10084.GetRichMobs(_o10236)
    local _o10237 = {}
    for _o10238, _o10239 in ipairs(Services.Workspace.Live:GetChildren()) do
      if _o10239:GetAttribute("MOB_rich_name") and _o10239:FindFirstChild("HumanoidRootPart") then
        table.insert(_o10237, _o10239)
      end
    end
    return _o10237
  end
  function _o10084.IsBoneKeeperVoided(_o10240)
    local _o10241 = false
    for _o10242, _o10243 in ipairs(Services.Workspace.Live:GetChildren()) do
      if _o10243.Name:find("boneboy") then
        _o10241 = true
        if _o10243:GetPivot().Position.Y <= 0 then
          return true
        end
      end
    end
    return not _o10241
  end
  function _o10084.PlayersNear(_o10244, _o10245, _o10246, _o10247)
    local _o10248 = Utility:GetPlayer()
    local _o10249 = _o10248:GetAttribute("Guild")
    for _o10250, _o10251 in ipairs(Services.Players:GetPlayers()) do
      local _o10252 = false
      repeat
        if _o10251 == _o10248 or _o10247 and _o10249 and _o10249 ~= "" and _o10251:GetAttribute("Guild") == _o10249 then
          _o10252 = true
          break
        end
        local _o10253 = _o10251.Character and _o10251.Character:FindFirstChild("HumanoidRootPart")
        if _o10253 and (_o10253.Position - _o10245).Magnitude <= _o10246 then
          return true
        end
        _o10252 = true
      until true
      if not _o10252 then
        break
      end
    end
    return false
  end
  function _o10084.GetClosestEntity(_o10254, _o10255, _o10256)
    local _o10257, _o10258, _o10259, _o10260 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), Utility:GetCharacterTimeout(), _o10255
    if not _o10257 then
      return nil, nil
    end
    for _o10261, _o10262 in ipairs(Services.Workspace.Live:GetChildren()) do
      local _o10263 = false
      repeat
        local _o10264 = _o10262:FindFirstChild("HumanoidRootPart")
        if _o10262 == _o10258 or not _o10264 or not _o10256 and _o10254:IsMob(_o10262) then
          _o10263 = true
          break
        end
        local _o10265 = (_o10264.Position - _o10257.Position).Magnitude
        if _o10265 <= _o10259 then
          _o10260, _o10259 = _o10262, _o10265
        end
        _o10263 = true
      until true
      if not _o10263 then
        break
      end
    end
    return _o10260, _o10260 and _o10259 or nil
  end
  function _o10084.GetFieldCircleOptions(_o10266, _o10267)
    return {Id = "DeepwokenSilentAim", Radius = _o10267, Visible = true, FollowMouse = not Utility:IsMobileDevice(), ZIndex = 10}
  end
  function _o10084.GetSilentAimTarget(_o10268, _o10269)
    local _o10270, _o10271 = Utility:GetCamera(), Utility:GetCharacterTimeout()
    local _o10272, _o10273, _o10274, _o10275 = _o10271 and _o10271:FindFirstChild("HumanoidRootPart"), Utility:GetPlayer():GetAttribute("Guild"), math.huge
    if not _o10272 then
      return nil
    end
    local _o10276 = RaycastParams.new()
    _o10276.FilterDescendantsInstances = {_o10271, Services.Workspace.Live}
    _o10276.FilterType = Enum.RaycastFilterType.Exclude
    for _o10277, _o10278 in ipairs(Services.Workspace.Live:GetChildren()) do
      local _o10279 = false
      repeat
        local _o10280, _o10281, _o10282 = _o10278:FindFirstChild("HumanoidRootPart"), _o10278:FindFirstChildOfClass("Humanoid"), _o10268:IsMob(_o10278)
        if _o10278 == _o10271 or not _o10280 or not _o10281 or _o10281.Health <= 0 then
          _o10279 = true
          break
        end
        if _o10282 and not _o10269.IncludeMobs or not _o10282 and not _o10269.IncludePlayers then
          _o10279 = true
          break
        end
        local _o10283 = not _o10282 and Services.Players:FindFirstChild(_o10278.Name)
        if _o10269.TeamCheck and _o10283 and _o10273 and _o10273 ~= "" and _o10283:GetAttribute("Guild") == _o10273 then
          _o10279 = true
          break
        end
        local _o10284, _o10285, _o10286 = (_o10280.Position - _o10272.Position).Magnitude, _o10270:WorldToViewportPoint(_o10280.Position)
        local _o10287 = (Vector2.new(_o10285.X, _o10285.Y) - _o10269.AimOrigin).Magnitude
        if _o10284 > _o10269.MaxDistance or _o10269.VisibilityCheck and not _o10286 or _o10269.FieldRadius and (not _o10286 or _o10287 > _o10269.FieldRadius) then
          _o10279 = true
          break
        end
        if _o10269.WallCheck and Services.Workspace:Raycast(_o10270.CFrame.Position, _o10280.Position - _o10270.CFrame.Position, _o10276) then
          _o10279 = true
          break
        end
        local _o10288 = _o10269.Priority == "Distance" and _o10284 or _o10269.Priority == "Health" and _o10281.Health or _o10287
        if _o10288 < _o10274 then
          _o10275, _o10274 = _o10278, _o10288
        end
        _o10279 = true
      until true
      if not _o10279 then
        break
      end
    end
    return _o10275
  end
  function _o10084.IsVoidwalkerThreat(_o10289, _o10290, _o10291, _o10292)
    local _o10293, _o10294 = Services.Players:FindFirstChild(_o10290.Name), _o10290:FindFirstChild("HumanoidRootPart")
    if not _o10293 or not _o10294 then
      return false
    end
    if _o10291 ~= _o10290.Name then
      return false
    end
    return _o10292 or _o10294:FindFirstChild("GraspPassiveParticle") ~= nil
  end
  function _o10084.GetESPPosition(_o10295, _o10296, _o10297)
    local _o10298
    if typeof(_o10296) == "Instance" then
      local _o10299 = _o10296:FindFirstChild("HumanoidRootPart")
      local _o10300 = _o10296:IsA("BasePart") and _o10296 or _o10299 or _o10296:IsA("Model") and _o10296 or _o10296:FindFirstChildWhichIsA("BasePart", true)
      if _o10300 then
        _o10298 = _o10300:IsA("Model") and _o10300:GetPivot().Position or _o10300.Position
      end
    elseif typeof(_o10296) == "table" then
      _o10298 = _o10296.Position
    end
    local _o10301 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if not _o10298 or _o10301 and (_o10298 - _o10301.Position).Magnitude > _o10297 then
      return nil
    end
    return _o10298
  end
  function _o10084.GetChestPositions(_o10302)
    local _o10303 = {}
    for _o10304, _o10305 in ipairs(_o10302:GetChests()) do
      _o10303["Chest " .. _o10305:GetDebugId()] = _o10305:GetPivot().Position
    end
    return _o10303
  end
  function _o10084.GetStatusEffectNames(_o10306)
    local _o10307 = table.clone(_o10306.ExtraStatusEffects)
    for _o10308 in pairs(_o10306.PassiveStatusEffects) do
      table.insert(_o10307, _o10308)
    end
    local _o10309 = _o10091(Services.ReplicatedStorage, "Info", "EffectInfo")
    local _o10310, _o10311 = pcall(require, _o10309)
    if _o10310 and type(_o10311) == "table" and type(_o10311.effects) == "table" then
      for _o10312, _o10313 in pairs(_o10311.effects) do
        if type(_o10313) == "table" and _o10313.Debuff and not table.find(_o10307, _o10312) then
          table.insert(_o10307, _o10312)
        end
      end
    end
    table.sort(_o10307)
    return _o10307
  end
  function _o10084.IsArtifact(_o10314, _o10315)
    return table.find(_o10314.ArtifactNames, _o10315.Name) ~= nil
  end
  function _o10084.IsOwl(_o10316, _o10317)
    return _o10316:IsMob(_o10317) and _o10317.Name:lower():find("owl", 1, true) ~= nil
  end
  function _o10084.GetAreaParts(_o10318)
    local _o10319, _o10320 = {}, _o10091(Services.ReplicatedStorage, "MarkerWorkspace", "AreaMarkers")
    if not _o10320 then
      return _o10319
    end
    for _o10321, _o10322 in ipairs(_o10320:GetChildren()) do
      local _o10323 = _o10322:FindFirstChild("AreaMarker") or _o10322:FindFirstChildWhichIsA("BasePart")
      if _o10323 and not _o10319[_o10322.Name] then
        _o10319[_o10322.Name] = _o10323
      end
    end
    return _o10319
  end
  function _o10084.GetAreaNames(_o10324)
    local _o10325 = {}
    for _o10326 in pairs(_o10324:GetAreaParts()) do
      table.insert(_o10325, _o10326)
    end
    table.sort(_o10325)
    return _o10325
  end
  function _o10084.GetAreaPosition(_o10327, _o10328)
    local _o10329 = _o10327:GetAreaParts()[_o10328]
    return _o10329 and _o10329.Position or nil
  end
  function _o10084.GetClosestObjective(_o10330)
    local _o10331, _o10332, _o10333, _o10334 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), math.huge
    if not _o10331 then
      return nil, nil
    end
    for _o10335, _o10336 in ipairs(Services.CollectionService:GetTagged("QuestMarker")) do
      local _o10337 = _o10336:IsA("BillboardGui") and _o10336.Adornee
      local _o10338 = _o10337 and (_o10337:IsA("Attachment") and _o10337.WorldPosition or _o10337:IsA("BasePart") and _o10337.Position)
      if _o10338 and (_o10338 - _o10331.Position).Magnitude < _o10332 then
        _o10333, _o10332, _o10334 = _o10338, (_o10338 - _o10331.Position).Magnitude, _o10336:GetAttribute("TaskName")
      end
    end
    return _o10333, _o10334
  end
  function _o10084.CreateDamageIndicator(_o10339, _o10340, _o10341, _o10342, _o10343)
    local _o10344 = _o10340:FindFirstChild("Head") or _o10340:FindFirstChild("HumanoidRootPart")
    if not _o10344 then
      return
    end
    local _o10345 = Instance.new("BillboardGui")
    _o10345.Name = "DamageIndicator"
    _o10345.AlwaysOnTop = true
    _o10345.Size = UDim2.fromOffset(100, 40)
    _o10345.StudsOffset = Vector3.new(math.random(-20, 20) / 10, 2 + math.random(0, 10) / 10, 0)
    _o10345.Adornee = _o10344
    local _o10346 = Instance.new("TextLabel")
    _o10346.Size = UDim2.fromScale(1, 1)
    _o10346.BackgroundTransparency = 1
    _o10346.Font = Enum.Font.GothamBold
    _o10346.TextSize = 18
    _o10346.TextColor3 = _o10342
    _o10346.TextStrokeTransparency = 0
    _o10346.Text = string.format("%.1f", _o10341)
    _o10346.Parent = _o10345
    _o10345.Parent = gethui and gethui() or Services.CoreGui
    Services.TweenService:Create(_o10345, TweenInfo.new(_o10343), {StudsOffset = _o10345.StudsOffset + Vector3.new(0, 2, 0)}):Play()
    Services.TweenService:Create(_o10346, TweenInfo.new(_o10343), {TextTransparency = 1, TextStrokeTransparency = 1}):Play()
    Services.Debris:AddItem(_o10345, _o10343)
  end
  function _o10084.GetDepthsGuardian(_o10347, _o10348)
    local _o10349 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if not _o10349 then
      return nil
    end
    for _o10350, _o10351 in ipairs(Services.Workspace.Live:GetChildren()) do
      local _o10352, _o10353 = _o10351:FindFirstChild("HumanoidRootPart"), _o10351.Name:lower()
      if _o10352 and _o10351:GetAttribute("Target") == Utility:GetPlayer().Name and (_o10352.Position - _o10349.Position).Magnitude <= _o10348 then
        for _o10354, _o10355 in ipairs(_o10347.DepthsGuardianNames) do
          if _o10353:find(_o10355, 1, true) then
            return _o10351
          end
        end
      end
    end
    return nil
  end
  function _o10084.IsAreaOccupied(_o10356, _o10357, _o10358, _o10359)
    local _o10360 = Utility:GetCharacterTimeout()
    for _o10361, _o10362 in ipairs(Services.Workspace.Live:GetChildren()) do
      local _o10363 = _o10362 ~= _o10360 and _o10362:FindFirstChild("HumanoidRootPart")
      if _o10363 and (_o10363.Position - _o10357).Magnitude <= (_o10356:IsMob(_o10362) and _o10359 or _o10358) then
        return true
      end
    end
    return false
  end
  function _o10084.IsGripped(_o10364, _o10365)
    local _o10366 = _o10365:FindFirstChild("Torso")
    return _o10366 ~= nil and _o10366:FindFirstChild("Bone") ~= nil
  end
  function _o10084.Execute(_o10367)
    local _o10368 = _o10367:GetKeybind("Execute")
    if _o10368 then
      _o10368:FireServer()
    end
  end
  function _o10084.GetDepthsElevator(_o10369)
    return _o10091(Services.Workspace, "Mechanisms", "TrialElevator") or _o10091(Services.Workspace, "Mechanisms", "Elevator")
  end
  function _o10084.HoldAt(_o10370, _o10371, _o10372)
    _o10371.CFrame = CFrame.new(_o10372)
    _o10371.AssemblyLinearVelocity = Vector3.zero
  end
  function _o10084.PullElevatorSwitch(_o10373, _o10374)
    for _o10375, _o10376 in ipairs(_o10374.Switch:GetDescendants()) do
      if _o10376.Name == "InteractPrompt" then
        pcall(fireproximityprompt, _o10376, 8)
      end
    end
  end
  function _o10084.HideKillBrick(_o10377, _o10378, _o10379, _o10380)
    if table.find(_o10377.KillBrickNames, _o10378.Name) then
      _o10379[_o10378] = _o10378.Parent
      _o10378.Parent = nil
    elseif _o10378.Name == "SuperWall" and _o10378:IsA("BasePart") then
      _o10380[_o10378] = _o10378.CFrame
      _o10378.CFrame = CFrame.new(9999, 99999, 999)
    end
  end
  function _o10084.GetGroundHeight(_o10381, _o10382, _o10383, _o10384)
    local _o10385 = RaycastParams.new()
    _o10385.FilterDescendantsInstances = {Services.Workspace.Live, Services.Workspace.NPCs}
    _o10385.FilterType = Enum.RaycastFilterType.Exclude
    _o10385.IgnoreWater = _o10384 == true
    local _o10386 = Services.Workspace:Raycast(Vector3.new(_o10382.X, _o10383 or 5000, _o10382.Z), Vector3.new(0, -10000, 0), _o10385)
    return _o10386 and _o10386.Position.Y + 1.3 or _o10382.Y
  end
  function _o10084.GetFloorBelow(_o10387, _o10388, _o10389)
    local _o10390 = RaycastParams.new()
    _o10390.FilterDescendantsInstances = {Services.Workspace.Live, Services.Workspace.NPCs}
    _o10390.FilterType = Enum.RaycastFilterType.Exclude
    return Services.Workspace:Raycast(_o10388, Vector3.new(0, -(_o10389 or 1000), 0), _o10390)
  end
  function _o10084.MoveTo(_o10391, _o10392, _o10393)
    local _o10394 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    local _o10395 = _o10394 and Utility:GetHumanoid()
    if not _o10394 or not _o10395 then
      return false
    end
    local _o10396, _o10397 = _o10391:GetTravelSpeed(_o10393 or 125), _o10392.Position
    local _o10398 = os.clock() + (_o10397 - _o10394.Position).Magnitude / math.min(_o10396, 38) + 10
    while _o10394.Parent and (_o10397 - _o10394.Position).Magnitude > 0.5 and os.clock() < _o10398 do
      local _o10399 = Services.RunService.RenderStepped:Wait()
      _o10395:ChangeState(Enum.HumanoidStateType.Landed)
      _o10394.AssemblyLinearVelocity = Vector3.zero
      _o10391:StepRoot(_o10394, _o10397, _o10396 * _o10399)
    end
    if _o10394.Parent then
      _o10394.CFrame = CFrame.new(_o10394.Position) * _o10392.Rotation
    end
    return true
  end
  function _o10084.TweenTo(_o10400, _o10401, _o10402)
    local _o10403 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if not _o10403 then
      return false
    end
    local _o10404, _o10405 = _o10400:GetTravelSpeed(_o10402 or 200), _o10401.Position
    local _o10406 = os.clock() + (_o10405 - _o10403.Position).Magnitude / math.min(_o10404, 38) + 10
    while _o10403.Parent and (_o10405 - _o10403.Position).Magnitude > 0.5 and os.clock() < _o10406 do
      local _o10407 = Services.RunService.RenderStepped:Wait()
      _o10403.AssemblyLinearVelocity = Vector3.zero
      _o10400:StepRoot(_o10403, _o10405, _o10404 * _o10407)
    end
    if _o10403.Parent then
      _o10403.CFrame = CFrame.new(_o10403.Position) * _o10401.Rotation
    end
    return true
  end
  function _o10084.DropToGround(_o10408, _o10409)
    local _o10410 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if _o10410 then
      _o10410.CFrame = CFrame.new(_o10410.Position.X, _o10408:GetGroundHeight(_o10410.Position, _o10409), _o10410.Position.Z)
    end
  end
  function _o10084.TeleportToGround(_o10411)
    local _o10412 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    local _o10413 = _o10412 and _o10411:GetFloorBelow(_o10412.Position, 1000)
    if not _o10413 then
      return false
    end
    _o10412.CFrame = _o10412.CFrame * CFrame.new(0, -(_o10412.Position.Y - _o10413.Position.Y) + 3, 0)
    _o10412.AssemblyLinearVelocity = _o10412.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
    return true
  end
  function _o10084.AttachCFrame(_o10414, _o10415, _o10416, _o10417, _o10418, _o10419)
    local _o10420 = _o10415 and _o10415:FindFirstChild("HumanoidRootPart")
    if not _o10420 then
      return nil
    end
    local _o10421 = _o10420.CFrame
    if _o10417 and _o10418 then
      _o10421 = CFrame.new(_o10421.Position.X, math.clamp(_o10421.Position.Y, _o10417, _o10418), _o10421.Position.Z) * _o10421.Rotation
    end
    if _o10419 then
      local _o10422, _o10423 = _o10421:ToOrientation()
      return CFrame.new(_o10421.Position) * CFrame.new(0, _o10416, 0) * CFrame.Angles(math.rad(-90), 0, 0) * CFrame.Angles(0, _o10423, 0)
    end
    return _o10421 * _o10416
  end
  function _o10084.FightMob(_o10424, _o10425, _o10426, _o10427, _o10428, _o10429, _o10430, _o10431, _o10432, _o10433, _o10434, _o10435)
    if _o10426 == "Counter" then
      return _o10424:FightCounter(_o10425, _o10427, _o10428, _o10429, _o10430, _o10431, _o10432)
    end
    local _o10436 = os.clock()
    local function _o10437()
      local _o10438 = _o10435 and _o10425:FindFirstChild("HumanoidRootPart")
      return _o10438 ~= nil and (_o10438.Position - _o10434.Position).Magnitude > _o10435
    end
    while _o10424:IsMobAlive(_o10425, _o10431) and os.clock() - _o10436 < (_o10429 or 300) do
      local _o10439 = false
      repeat
        local _o10440 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if not _o10440 then
          task.wait(0.5)
          _o10439 = true
          break
        end
        if _o10437() then
          _o10440.CFrame = CFrame.new(_o10434.Position + Vector3.new(0, _o10424.StrikeRestHeight, 0))
          _o10440.AssemblyLinearVelocity = Vector3.zero
          task.wait()
          _o10439 = true
          break
        end
        _o10424:DrawWeapon()
        if (_o10425.HumanoidRootPart.Position - _o10440.Position).Magnitude > 70 then
          _o10424:MoveTo(_o10425.HumanoidRootPart.CFrame, _o10428)
        end
        local function _o10441(_o10442)
          local _o10443 = os.clock() + _o10442
          repeat
            local _o10444 = _o10424:AttachCFrame(_o10425, _o10427, nil, nil, _o10426 == "Head")
            if _o10444 and _o10440.Parent then
              _o10440.CFrame = _o10444
              _o10440.AssemblyLinearVelocity = Vector3.zero
            end
            task.wait()
          until os.clock() >= _o10443 or not _o10424:IsMobAlive(_o10425, _o10431) or _o10437()
        end
        if _o10426 == "Strike" then
          local function _o10445(_o10446, _o10447)
            local _o10448 = os.clock() + _o10446
            repeat
              local _o10449 = _o10425:FindFirstChild("HumanoidRootPart")
              if _o10449 and _o10440.Parent then
                _o10440.CFrame = CFrame.new(_o10449.Position + Vector3.new(0, _o10424.StrikeRestHeight, 0))
                _o10440.AssemblyLinearVelocity = Vector3.zero
              end
              task.wait()
            until os.clock() >= _o10448 and (not _o10447 or not _o10424:HasEffect("LightAttack")) or os.clock() >= _o10448 + 1.5 or not _o10424:IsMobAlive(_o10425, _o10431)
          end
          if not _o10424:HasEffect("Blocking") then
            _o10424:SwingM1()
          end
          _o10445(0.29999999999999999)
          _o10441(0.40000000000000002)
          _o10445(_o10433 or 0, true)
          _o10424:ConfirmKillScreen()
          _o10439 = true
          break
        end
        _o10441(_o10426 == "Back" and 0.20000000000000001 or 0.69999999999999996)
        if not _o10424:HasEffect("Blocking") then
          _o10424:SwingM1()
        end
        if _o10426 ~= "Back" then
          _o10424:DropToGround(_o10430)
          task.wait(0.20000000000000001)
        end
        _o10424:ConfirmKillScreen()
        _o10439 = true
      until true
      if not _o10439 then
        break
      end
    end
    if _o10426 == "Back" then
      _o10424:DropToGround(_o10430)
    end
    return not _o10424:IsMobAlive(_o10425, _o10431)
  end
  function _o10084.RequestStream(_o10450, _o10451, _o10452)
    task.spawn(function()
      pcall(Utility:GetPlayer().RequestStreamAroundAsync, Utility:GetPlayer(), _o10451, _o10452 or 1000)
    end)
  end
  function _o10084.GetRealmPosition(_o10453, _o10454)
    if _o10454 == "Erisia" then
      local _o10455 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      return _o10455 and Vector3.new(_o10455.Position.X, Services.Workspace.FallenPartsDestroyHeight + 150, _o10455.Position.Z)
    end
    local _o10456 = _o10453.Realms[_o10454]
    return _o10456 and (_o10456.Positions and _o10456.Positions[game.PlaceId] or _o10456.Position)
  end
  function _o10084.TouchPart(_o10457, _o10458, _o10459)
    if _o10458 and _o10459 then
      firetouchinterest(_o10458, _o10459, 0)
      firetouchinterest(_o10458, _o10459, 1)
    end
  end
  function _o10084.GetClosestWhirlpool(_o10460, _o10461)
    local _o10462, _o10463 = math.huge
    for _o10464, _o10465 in ipairs(Services.Workspace:GetChildren()) do
      if _o10465.Name == "DepthsWhirlpool" then
        local _o10466 = (_o10465:GetPivot().Position - _o10461).Magnitude
        if _o10466 < _o10462 then
          _o10463, _o10462 = _o10465, _o10466
        end
      end
    end
    return _o10463
  end
  function _o10084.OpenModOffice(_o10467)
    local _o10468 = Services.Workspace:WaitForChild("ModOffice", 10)
    local _o10469 = _o10468 and _o10468:WaitForChild("OfficePlate", 10)
    if not _o10469 then
      return false
    end
    for _o10470, _o10471 in ipairs({_o10469, _o10468:FindFirstChild("OfficeBounds")}) do
      local _o10472 = _o10471 and _o10471:FindFirstChild("TouchInterest")
      if _o10472 then
        _o10472:Destroy()
      end
    end
    local _o10473 = _o10468:FindFirstChild("Barrier")
    if _o10473 then
      _o10473:Destroy()
    end
    return true
  end
  function _o10084.EnterDepthsPit(_o10474, _o10475)
    local _o10476 = os.clock()
    repeat
      _o10474:RequestStream(_o10474.ModOfficePitPosition, 1000)
      task.wait(0.10000000000000001)
    until Services.Workspace:FindFirstChild("ModOffice") and Services.Workspace.ModOffice:FindFirstChild("OfficePit") or os.clock() - _o10476 > 15
    local _o10477 = Services.Workspace:FindFirstChild("ModOffice") and Services.Workspace.ModOffice:FindFirstChild("OfficePit")
    if not _o10477 then
      return false
    end
    _o10476 = os.clock()
    Services.CollectionService:AddTag(Utility:GetPlayer(), "ForcedSubject")
    while os.clock() - _o10476 < (_o10475 or 2.5) do
      local _o10478 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if _o10478 then
        _o10478.CFrame = _o10477.CFrame
        _o10474:TouchPart(_o10477, _o10478)
      end
      task.wait()
    end
    return true
  end
  function _o10084.GetDialogueFrame(_o10479)
    return _o10091(_o10090(), "DialogueGui", "DialogueExtents", "DialogueFrame")
  end
  function _o10084.GetChoiceSheet(_o10480)
    local _o10481 = _o10480:GetDialogueFrame()
    return _o10481 and _o10481:FindFirstChild("ChoiceSheet", true)
  end
  function _o10084.IsDialogueOpen(_o10482)
    local _o10483 = _o10482:GetDialogueFrame()
    local _o10484 = _o10483 and _o10483:FindFirstAncestorOfClass("ScreenGui")
    return _o10483 ~= nil and _o10483.Visible and (not _o10484 or _o10484.Enabled)
  end
  function _o10084.SendDialogue(_o10485, _o10486)
    local _o10487 = _o10485:GetRequest("SendDialogue")
    if _o10487 then
      _o10487:FireServer(_o10486)
    end
  end
  function _o10084.ExitDialogue(_o10488)
    _o10488:SendDialogue({exit = true})
  end
  function _o10084.ChooseDialogue(_o10489, _o10490, _o10491)
    if typeof(_o10490) == "table" then
      _o10490, _o10491 = _o10490[1], _o10490[2]
    end
    local _o10492 = _o10091(_o10489:GetChoiceSheet(), "ChoiceScroll")
    if not _o10492 or not _o10492.Visible then
      return false
    end
    for _o10493, _o10494 in ipairs(_o10492:GetChildren()) do
      local _o10495 = _o10494:IsA("Frame") and _o10494:FindFirstChild("Button")
      if _o10495 and _o10495.Text:find(_o10490, 1, true) then
        if _o10490 == "[End Dialogue]" then
          _o10489:ExitDialogue()
        else
          _o10489:SendDialogue({choice = _o10491 or _o10490})
        end
        task.wait(0.29999999999999999)
        return true
      end
    end
    return false
  end
  function _o10084.IsDialogueSliderOpen(_o10496)
    local _o10497 = _o10091(_o10496:GetChoiceSheet(), "SliderSheet")
    return _o10497 ~= nil and _o10497.Visible
  end
  function _o10084.RunDialogue(_o10498, _o10499, _o10500, _o10501)
    local _o10502 = os.clock()
    while os.clock() - _o10502 < (_o10501 or 30) do
      if _o10498:IsDialogueOpen() then
        for _o10503, _o10504 in ipairs(_o10499) do
          _o10498:ChooseDialogue(_o10504)
        end
        for _o10505, _o10506 in ipairs(_o10500) do
          if _o10498:ChooseDialogue(_o10506) then
            return true
          end
        end
      end
      task.wait()
    end
    return false
  end
  function _o10084.SendDialogueSequence(_o10507, _o10508, _o10509)
    for _o10510, _o10511 in ipairs(_o10508) do
      if _o10511 == "[Exit]" then
        _o10507:ExitDialogue()
      else
        _o10507:SendDialogue({choice = _o10511})
      end
      task.wait(_o10509 or 0.5)
    end
  end
  function _o10084.OpenDialogue(_o10512, _o10513, _o10514)
    local _o10515 = os.clock()
    repeat
      if _o10513 and _o10513.Parent then
        fireproximityprompt(_o10513, 8)
      else
        Utility:SendKey("E")
      end
      task.wait(0.5)
    until _o10512:IsDialogueOpen() or os.clock() - _o10515 > (_o10514 or 15)
    return _o10512:IsDialogueOpen()
  end
  function _o10084.DepositToSlider(_o10516, _o10517, _o10518)
    local _o10519 = os.clock()
    repeat
      task.wait()
    until _o10516:IsDialogueSliderOpen() or os.clock() - _o10519 > (_o10518 or 10)
    if not _o10516:IsDialogueSliderOpen() then
      return false
    end
    _o10516:SendDialogue({choice = _o10517})
    task.wait(0.29999999999999999)
    return true
  end
  function _o10084.FindGuildNpc(_o10520, _o10521)
    local _o10522 = Utility:GetPlayer():GetAttribute("Guild")
    if not _o10522 or _o10522 == "" then
      return nil
    end
    local _o10523 = _o10522:gsub("%W", ""):lower()
    for _o10524, _o10525 in ipairs(Services.Workspace.NPCs:GetChildren()) do
      local _o10526 = _o10525:IsA("Model") and _o10525.Name:find(_o10521, 1, true) and _o10525:FindFirstChild("Guild")
      if _o10526 and _o10526.Value:find(_o10523, 1, true) then
        return _o10525
      end
    end
    return nil
  end
  function _o10084.GetGuildBuilding(_o10527)
    local _o10528 = Utility:GetPlayer():GetAttribute("Guild")
    if not _o10528 or _o10528 == "" then
      return nil
    end
    local _o10529 = _o10528:gsub("%W", ""):lower()
    for _o10530, _o10531 in ipairs(Services.Workspace.GuildBuildings:GetChildren()) do
      if _o10531:IsA("Model") and _o10531.Name:find(_o10529, 1, true) then
        return _o10531
      end
    end
    return nil
  end
  function _o10084.IsInGuild(_o10532)
    local _o10533 = _o10532:GetGuildBuilding()
    return _o10533 ~= nil and _o10533:FindFirstChildOfClass("Part") ~= nil
  end
  function _o10084.FindNearbyGuildDoor(_o10534, _o10535)
    local _o10536 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if not _o10536 then
      return nil
    end
    for _o10537, _o10538 in ipairs(Services.Workspace:GetChildren()) do
      if _o10538:IsA("Part") and _o10538.Name:find("Guild") and _o10538.Name:find("Door") and not _o10538.Name:find("Build") and (_o10538.Position - _o10536.Position).Magnitude <= _o10535 then
        return _o10538
      end
    end
    return nil
  end
  function _o10084.EnterGuild(_o10539, _o10540)
    local _o10541 = os.clock()
    repeat
      local _o10542 = _o10539:FindNearbyGuildDoor(10)
      local _o10543 = _o10542 and _o10542:FindFirstChild("InteractPrompt")
      if _o10543 then
        fireproximityprompt(_o10543, 8)
      end
      task.wait(0.5)
    until _o10539:IsInGuild() or os.clock() - _o10541 > (_o10540 or 20)
    return _o10539:IsInGuild()
  end
  function _o10084.ExitGuild(_o10544, _o10545)
    local _o10546 = Utility:GetPlayer():GetAttribute("Guild")
    if not _o10546 or _o10546 == "" then
      return false
    end
    local _o10547 = Services.Workspace:FindFirstChild("GuildExitDoor_" .. _o10546:gsub("%W", ""):lower(), true)
    if not _o10547 then
      for _o10548, _o10549 in ipairs(Services.Workspace:GetChildren()) do
        if _o10549.Name:find("GuildExitDoor_" .. _o10546:gsub("%W", ""):lower(), 1, true) then
          _o10547 = _o10549
          break
        end
      end
    end
    if not _o10547 then
      return false
    end
    _o10544:TweenTo(_o10547.CFrame)
    local _o10550 = os.clock()
    repeat
      local _o10551 = _o10547:FindFirstChild("InteractPrompt")
      if _o10551 then
        fireproximityprompt(_o10551, 8)
      end
      task.wait(0.5)
    until not _o10544:IsInGuild() or os.clock() - _o10550 > (_o10545 or 20)
    return not _o10544:IsInGuild()
  end
  function _o10084.FindFreeGuildSpot(_o10552, _o10553, _o10554, _o10555)
    for _o10556, _o10557 in ipairs(_o10553) do
      local _o10558 = _o10552:PlayersNear(_o10557.Position, _o10554, _o10555)
      for _o10559, _o10560 in ipairs(Services.Workspace:GetChildren()) do
        if _o10558 then
          break
        end
        if _o10560:IsA("Part") and _o10560.Name:find("Guild") and (_o10557.Position - _o10560.Position).Magnitude <= 50 then
          _o10558 = true
        end
      end
      if not _o10558 then
        return _o10557
      end
    end
    return nil
  end
  function _o10084.UseChimeOfDwelling(_o10561)
    local _o10562 = Utility:GetUserBackpack():FindFirstChild("Chime of Dwelling")
    if not _o10562 then
      return false
    end
    _o10561:EquipTool(_o10562)
    task.wait(0.10000000000000001)
    _o10562:Activate()
    return true
  end
  function _o10084.TeleportToNpc(_o10563, _o10564, _o10565)
    local _o10566, _o10567 = _o10564 and _o10564:FindFirstChild("HumanoidRootPart"), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if not _o10566 or not _o10567 then
      return false
    end
    local _o10568 = _o10566.CFrame * (_o10565 or CFrame.new(5, 0, 0))
    if (_o10567.Position - _o10566.Position).Magnitude <= 65 then
      Utility:GetCharacter():PivotTo(_o10568)
    else
      _o10563:TweenTo(_o10568, 190)
    end
    return true
  end
  function _o10084.DepositNotes(_o10569, _o10570, _o10571, _o10572)
    local _o10573, _o10574 = _o10569:FindGuildNpc(_o10570), _o10569:GetCurrency("Notes") or 0
    if not _o10573 or _o10574 <= 0 or not _o10569:TeleportToNpc(_o10573) then
      return false
    end
    task.wait(0.20000000000000001)
    if not _o10569:OpenDialogue(_o10573:FindFirstChild("InteractPrompt"), 10) then
      return false
    end
    for _o10575 = 1, 10 do
      for _o10576, _o10577 in ipairs(_o10571) do
        _o10569:ChooseDialogue(_o10577)
      end
      if _o10569:IsDialogueSliderOpen() or _o10572 and _o10569:RunDialogue({}, _o10572, 0.10000000000000001) then
        break
      end
      task.wait(0.29999999999999999)
    end
    _o10569:DepositToSlider(_o10574, 3)
    task.wait(1)
    _o10569:ExitDialogue()
    return true
  end
  function _o10084.HopThroughMenu(_o10578, _o10579, _o10580, _o10581)
    local _o10582 = Utility:GetPlayer()
    if not _o10581 then
      _o10578:WaitForHopDelay()
    end
    MemoryLibrary:Set(_o10579 or "DataSlot", _o10582:GetAttribute("DataSlot"))
    _o10582:Kick(_o10580 or "Server Hopping, One Moment.")
    while true do
      pcall(Services.TeleportService.Teleport, Services.TeleportService, _o10578.MenuPlaceId)
      task.wait(1)
    end
  end
  function _o10084.ReturnToMenu(_o10583)
    local _o10584 = _o10583:GetRequest("ReturnToMenu")
    if not _o10584 then
      return false
    end
    _o10584:FireServer()
    local _o10585 = _o10090():WaitForChild("ChoicePrompt", 3)
    local _o10586 = _o10585 and _o10585:FindFirstChild("Choice")
    if _o10586 then
      _o10586:FireServer(true)
    end
    return true
  end
  function _o10084.IsKillScreenOpen(_o10587)
    local _o10588 = _o10090():FindFirstChild("KillGUI")
    if not _o10588 then
      return false
    end
    return _o10588:IsA("LayerCollector") and _o10588.Enabled or _o10588:IsA("GuiObject") and _o10588.Visible
  end
  function _o10084.ConfirmKillScreen(_o10589)
    local _o10590 = _o10091(_o10090(), "KillGUI", "Splash", "Confirm")
    if _o10590 and _o10589:IsKillScreenOpen() then
      Utility:VirtualInputMachineClick(_o10590)
      return true
    end
    return false
  end
  function _o10084.ClearDeathScreens(_o10591)
    local _o10592 = _o10091(_o10090(), "ChoicePrompt", "ChoiceFrame", "DescSheet", "Ok")
    if _o10592 and _o10592.Visible and _o10592.AbsoluteSize.X > 0 then
      Utility:VirtualInputMachineClick(_o10592)
      return true
    end
    if _o10591:IsKillScreenOpen() then
      return _o10591:ConfirmKillScreen()
    end
    if _o10591:HasDeathOption() then
      _o10591:ChooseDeathOption(6)
      return true
    end
    return false
  end
  function _o10084.ChooseDeathOption(_o10593, _o10594)
    local _o10595 = os.clock()
    repeat
      local _o10596 = _o10091(_o10090(), "ChoicePrompt", "ChoiceFrame", "Options", "Death")
      if _o10596 and os.clock() - _o10595 > 2 then
        Utility:VirtualInputMachineClick(_o10596)
      elseif _o10596 then
        firesignal(_o10596.MouseButton1Click)
      end
      task.wait(0.5)
    until not _o10090():FindFirstChild("ChoicePrompt") or os.clock() - _o10595 > (_o10594 or 6)
  end
  function _o10084.IsInAfterlife(_o10597)
    if Utility:GetPlayer():GetAttribute("CurrentArea") == "Fragments of Self" then
      return true
    end
    local _o10598 = game.PlaceId == _o10597.PlaceIds.Depths and Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    return _o10598 and _o10598.Position.Y > 500 or false
  end
  function _o10084.Retry(_o10599, _o10600, _o10601, _o10602, _o10603)
    local _o10604, _o10605 = os.clock(), -math.huge
    while os.clock() - _o10604 < (_o10603 or 30) do
      if _o10601() then
        return true
      end
      if _o10600 and os.clock() - _o10605 >= (_o10602 or 0.29999999999999999) then
        _o10605 = os.clock()
        _o10600()
      end
      Services.RunService.Heartbeat:Wait()
    end
    return _o10601()
  end
  function _o10084.HasAfterlifeCharacter(_o10606, _o10607)
    local _o10608 = Utility:GetPlayer().Character
    return _o10606:IsInAfterlife() and _o10608 ~= nil and _o10608 ~= _o10607 and _o10608:FindFirstChild("HumanoidRootPart") ~= nil
  end
  function _o10084.DieInDepths(_o10609, _o10610)
    _o10609:Retry(nil, function()
      return Utility:GetPlayer():GetAttribute("CurrentArea") ~= nil
    end, nil, 10)
    local _o10611 = not _o10609:IsInAfterlife() and Utility:GetPlayer().Character or nil
    if _o10611 then
      _o10609:BreakSpawnProtection()
    end
    local _o10612 = false
    local _o10614, _o10615 = Utility:GetPlayer().OnTeleport:Connect(function(_o10613)
      _o10612 = _o10613 ~= Enum.TeleportState.Failed
    end), _o10609:Retry(_o10611 and function()
        if _o10609:IsInAfterlife() then
          return
        elseif _o10609:IsKillScreenOpen() then
          _o10609:ConfirmKillScreen()
        end
        if not _o10609:IsKillScreenOpen() and not _o10609:IsInAfterlife() then
          _o10609:KillSelf()
        end
      end, function()
            return _o10612 or _o10609:HasAfterlifeCharacter(nil)
          end, 0.5, _o10610)
    _o10614:Disconnect()
    if _o10612 then
      return "Teleporting"
    end
    return _o10615 and "Afterlife" or nil
  end
  function _o10084.GetUnderSelfCFrame(_o10616, _o10617)
    local _o10618 = Services.Workspace.NPCs:FindFirstChild("Self")
    local _o10619 = _o10618 and _o10618:GetPivot().Position or _o10616.AfterlifeSpawn.Position
    return CFrame.new(_o10619 - Vector3.new(0, _o10617, 0))
  end
  function _o10084.GetDialogueChoices(_o10620)
    local _o10621, _o10622 = {}, _o10091(_o10620:GetChoiceSheet(), "ChoiceScroll")
    if not _o10622 or not _o10622.Visible then
      return _o10621
    end
    for _o10623, _o10624 in ipairs(_o10622:GetChildren()) do
      local _o10625 = _o10624:IsA("Frame") and _o10624:FindFirstChild("Button")
      if _o10625 then
        table.insert(_o10621, _o10625.Text)
      end
    end
    return _o10621
  end
  function _o10084.AdvanceSelfDialogue(_o10626)
    if not _o10626:IsDialogueOpen() then
      local _o10627 = _o10626:GetSelfPrompt()
      if _o10627 then
        pcall(fireproximityprompt, _o10627)
      end
      return nil
    end
    local _o10628 = _o10626:GetDialogueChoices()
    if table.find(_o10628, "[The End]") then
      _o10626:SendDialogue({choice = "[The End]"})
      return "[The End]"
    end
    for _o10629, _o10630 in ipairs(_o10628) do
      if _o10630 ~= "[End Dialogue]" then
        _o10626:SendDialogue({choice = _o10630})
        return _o10630
      end
    end
    if table.find(_o10628, "[End Dialogue]") then
      _o10626:ExitDialogue()
      return "[End Dialogue]"
    end
    return nil
  end
  function _o10084.WalkTo(_o10631, _o10632, _o10633, _o10634)
    local _o10635 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    local _o10636 = _o10635 and Utility:GetHumanoid()
    if not _o10636 then
      return false
    end
    local _o10637, _o10638, _o10639 = Services.HttpService:GenerateGUID(false), os.clock(), coroutine.running()
    Services.RunService:BindToRenderStep(_o10637, Enum.RenderPriority.Character.Value + 1, function()
      if coroutine.status(_o10639) == "dead" then
        Services.RunService:UnbindFromRenderStep(_o10637)
        _o10636:Move(Vector3.zero, false)
        return
      end
      local _o10640 = (_o10632 - _o10635.Position) * Vector3.new(1, 0, 1)
      if _o10640.Magnitude > 0.5 then
        _o10636:Move(_o10640.Unit, false)
      end
    end)
    repeat
      task.wait()
    until not _o10635.Parent or ((_o10632 - _o10635.Position) * Vector3.new(1, 0, 1)).Magnitude <= _o10633 or os.clock() - _o10638 > _o10634
    Services.RunService:UnbindFromRenderStep(_o10637)
    _o10636:Move(Vector3.zero, false)
    return _o10635.Parent ~= nil and ((_o10632 - _o10635.Position) * Vector3.new(1, 0, 1)).Magnitude <= _o10633
  end
  function _o10084.WalkPath(_o10641, _o10642, _o10643)
    local _o10644 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if not _o10644 then
      return false
    end
    local _o10645, _o10646 = os.clock(), Services.PathfindingService:CreatePath({AgentRadius = 2, AgentHeight = 5, AgentCanJump = true})
    local _o10647 = pcall(_o10646.ComputeAsync, _o10646, _o10644.Position, _o10642)
    if not _o10647 or _o10646.Status ~= Enum.PathStatus.Success then
      return _o10641:WalkTo(_o10642, 2, _o10643)
    end
    for _o10648, _o10649 in ipairs(_o10646:GetWaypoints()) do
      if os.clock() - _o10645 > _o10643 or not _o10641:WalkTo(_o10649.Position, 2, 3) then
        break
      end
    end
    return _o10641:WalkTo(_o10642, 2, 3)
  end
  function _o10084.ReachSelfNpc(_o10650, _o10651, _o10652, _o10653, _o10654)
    local _o10655 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    local _o10656, _o10657 = _o10655 and Utility:GetHumanoid(), nil
    if not _o10656 then
      return false
    end
    _o10650:Retry(function()
      _o10650:RequestStream(_o10650.AfterlifeSpawn.Position, 500)
    end, function()
        _o10657 = Services.Workspace.NPCs:FindFirstChild("Self")
        return _o10657 ~= nil
      end, 2, 30)
    local _o10658 = _o10657 and _o10650:GetNpcPosition(_o10657)
    if _o10654 then
      return _o10657 ~= nil and _o10650:WalkLineOfSight((_o10657:GetPivot() * CFrame.new(0, 0, -4)).Position, _o10653 or 60), nil
    end
    if _o10658 then
      local _o10659, _o10660, _o10661 = _o10650:BurrowTo(CFrame.new(_o10658), 220, 6.5)
      if _o10659 then
        return true, _o10660, _o10661
      end
    end
    if not (_o10650:PlayersNear(_o10655.Position, _o10651, _o10652) or _o10658 and _o10650:PlayersNear(_o10658, _o10651, _o10652)) then
      _o10650:CreepTo(_o10650.AfterlifeSpawn)
    end
    _o10657 = Services.Workspace.NPCs:FindFirstChild("Self")
    if not _o10657 then
      return false, nil
    end
    return _o10650:CreepTo(_o10657:GetPivot() * CFrame.new(0, 0, -4)), nil
  end
  function _o10084.GetSelfPrompt(_o10662)
    local _o10663 = Services.Workspace.NPCs:FindFirstChild("Self")
    return _o10663 and _o10663:FindFirstChild("InteractPrompt", true)
  end
  function _o10084.CompleteAfterlife(_o10664, _o10665, _o10666)
    if not _o10664:OpenSelfDialogue(_o10666, _o10665) then
      return false
    end
    local _o10667 = {"[The End]"}
    for _o10668, _o10669 in ipairs(_o10664.Dialogues.Self.Choices) do
      table.insert(_o10667, _o10669)
    end
    _o10664:RunDialogue(_o10667, _o10664.Dialogues.Self.End, _o10665)
    task.wait(0.5)
    if _o10664:OpenSelfDialogue(_o10666, 5) then
      _o10664:RunDialogue({}, _o10664.Dialogues.SelfEnd.End, _o10665)
    end
    if not _o10664:IsDialogueOpen() then
      return true
    end
    local _o10670 = false
    local _o10671 = _o10664:Retry(function()
      _o10670 = _o10664:AdvanceSelfDialogue() == "[The End]" or _o10670
    end, function()
        return _o10670 and not _o10664:IsDialogueOpen()
      end, 0.29999999999999999, _o10665 or 30)
    return _o10671
  end
  function _o10084.IsInCharacterCreator(_o10672)
    local _o10673 = Services.Workspace:FindFirstChild("CharacterCreator")
    return _o10673 ~= nil and _o10673:FindFirstChild(Utility:GetPlayer().Name) ~= nil
  end
  function _o10084.FinishCharacterCreation(_o10674, _o10675)
    local _o10676, _o10677 = _o10674:GetRequest("CharacterCreator"), _o10090():FindFirstChild("CharacterCreator")
    if not _o10676 or not _o10677 then
      return false
    end
    if _o10675.Weapon then
      _o10676.ChangeWeapon:InvokeServer(_o10675.Weapon)
    else
      _o10676.ChangeWeapon:InvokeServer("Battleaxe")
    end
    _o10676.ChangeAttunement:InvokeServer(_o10675.Attunement or "None", false)
    local _o10678 = _o10091(_o10677, "Windows", "Attributes", "AttrSheet", "Attributes")
    if _o10678 then
      for _o10679, _o10680 in ipairs(_o10678:GetChildren()) do
        if _o10680:IsA("TextLabel") and _o10680.Name ~= _o10675.KeepAttribute and _o10680:FindFirstChild("Take") then
          for _o10681 = 1, 100 do
            if _o10680.Take.BackgroundColor3 == Color3.fromRGB(72, 72, 72) then
              break
            end
            _o10676.DecreaseAttribute:InvokeServer(_o10680.Name)
          end
        end
      end
      local _o10682 = _o10675.KeepAttribute and _o10678:FindFirstChild(_o10675.KeepAttribute)
      if _o10682 and _o10674:GetRequest("IncreaseAttribute") then
        for _o10683 = 1, 100 do
          if _o10682.Add.BackgroundColor3 == Color3.fromRGB(72, 72, 72) then
            break
          end
          _o10674:GetRequest("IncreaseAttribute"):InvokeServer(_o10675.KeepAttribute)
        end
      end
    end
    for _o10684, _o10685 in ipairs({{"Flaw", "PickFlaw"}, {"Boon", "PickBoon"}}) do
      local _o10686 = _o10676:FindFirstChild(_o10685[2])
      for _o10687, _o10688 in ipairs(_o10675[_o10685[1] .. "s"] or {_o10675[_o10685[1]]}) do
        if _o10686 and not _o10674:Retry(function()
          _o10686:InvokeServer(_o10688)
        end, function()
            return _o10674:IsPicked(_o10685[1], _o10688)
          end, 5, 15) then
          return false
        end
      end
    end
    _o10676.PickSpawn:InvokeServer(_o10675.Spawn or "Minityrsa")
    local _o10689 = _o10674:GetRequest("ToggleMetaModifier")
    if _o10689 and _o10675.Modifiers then
      local _o10690, _o10691 = pcall(require, _o10091(Services.ReplicatedStorage, "Info", "MetaProgData"))
      local _o10692, _o10693, _o10694 = _o10690 and typeof(_o10691) == "table" and typeof(_o10691.Modifiers) == "table" and _o10691.Modifiers or {}, {}, {}
      if next(_o10692) == nil then
        for _o10695, _o10696 in pairs(_o10674.ModifierStrings) do
          _o10692[_o10696] = true
        end
      end
      for _o10697, _o10698 in pairs(_o10675.Modifiers) do
        if _o10698 and _o10674.ModifierStrings[_o10697] then
          _o10693[_o10674.ModifierStrings[_o10697]] = true
        end
      end
      local _o10699 = {}
      for _o10700, _o10701 in pairs(_o10674.ModifierStrings) do
        _o10699[_o10701] = _o10700
      end
      local function _o10706(_o10702)
        for _o10703, _o10704 in ipairs(_o10677 and _o10677:GetDescendants() or {}) do
          if _o10704:IsA("TextButton") then
            local _o10705 = _o10704.Text:gsub("<[^>]->", "")
            if _o10705:gsub("\226\152\133", ""):match("^%s*(.-)%s*$") == _o10699[_o10702] then
              return _o10705:find("\226\152\133", 1, true) ~= nil
            end
          end
        end
        return nil
      end
      _o10689:FireServer("All")
      _o10674:Retry(nil, function()
        for _o10707 in pairs(_o10693) do
          if _o10706(_o10707) == false then
            return false
          end
        end
        return true
      end, 0.10000000000000001, 5)
      task.wait(1.5)
      for _o10708 in pairs(_o10692) do
        if not _o10693[_o10708] and _o10706(_o10708) ~= false then
          table.insert(_o10694, _o10708)
          _o10689:FireServer(_o10708)
        end
      end
      _o10674:Retry(nil, function()
        for _o10709, _o10710 in ipairs(_o10694) do
          if _o10706(_o10710) == true then
            return false
          end
        end
        return true
      end, 0.10000000000000001, 4)
      for _o10711, _o10712 in ipairs(_o10694) do
        if _o10706(_o10712) == true then
          _o10689:FireServer(_o10712)
          task.wait(1)
        end
      end
      task.wait(1)
    end
    task.spawn(_o10676.FinishCreation.InvokeServer, _o10676.FinishCreation)
    local _o10713 = os.clock()
    repeat
      local _o10714 = _o10091(_o10090(), "ChoicePrompt", "ChoiceFrame", "DescSheet", "Yes")
      if _o10714 then
        firesignal(_o10714.MouseButton1Click)
      end
      task.wait(0.5)
    until not _o10674:IsInCharacterCreator() or os.clock() - _o10713 > 20
    return true
  end
  function _o10084.GetChests(_o10715, _o10716, _o10717)
    local _o10718 = {}
    for _o10719, _o10720 in ipairs({Services.Workspace:FindFirstChild("Chests"), Services.Workspace:FindFirstChild("Thrown")}) do
      for _o10721, _o10722 in ipairs(_o10720 and _o10720:GetChildren() or {}) do
        local _o10723 = _o10722:FindFirstChild("InteractPrompt", true)
        if _o10723 and (_o10720.Name == "Chests" or _o10722:FindFirstChild("Lid")) and (not _o10716 or (_o10722:GetPivot().Position - _o10716).Magnitude <= _o10717) then
          table.insert(_o10718, _o10722)
        end
      end
    end
    return _o10718
  end
  function _o10084.GetLootPrompt(_o10724)
    local _o10725 = _o10090():FindFirstChild("ChoicePrompt")
    local _o10726 = _o10725 and _o10725:FindFirstChild("ChoiceFrame")
    local _o10727 = _o10726 and _o10726:FindFirstChild("Title")
    if not _o10727 then
      return nil
    end
    local _o10728 = _o10727.Text:lower()
    if not _o10728:find("treasure chest", 1, true) and not _o10728:find("loot", 1, true) then
      return nil
    end
    return _o10725:FindFirstChild("Choice"), _o10726:FindFirstChild("Options")
  end
  function _o10084.IdentifyRarity(_o10729, _o10730, _o10731)
    local _o10732, _o10733, _o10734 = math.floor(_o10730.R * 255 + 0.5), math.floor(_o10730.G * 255 + 0.5), math.floor(_o10730.B * 255 + 0.5)
    for _o10735, _o10736 in pairs(_o10729.RarityColors) do
      local _o10737, _o10738, _o10739 = tonumber(_o10736:sub(1, 2), 16), tonumber(_o10736:sub(3, 4), 16), tonumber(_o10736:sub(5, 6), 16)
      if math.abs(_o10732 - _o10737) <= (_o10731 or 1) and math.abs(_o10733 - _o10738) <= (_o10731 or 1) and math.abs(_o10734 - _o10739) <= (_o10731 or 1) then
        return _o10735
      end
    end
    return nil
  end
  function _o10084.ParseStat(_o10740, _o10741, _o10742)
    local _o10743 = 0
    for _o10744 in _o10741:gmatch("%+(%d+)%s*" .. _o10742) do
      _o10743 = _o10743 + (tonumber(_o10744) or 0)
    end
    for _o10745 in _o10741:gmatch("%+(%d+)%%%s*" .. _o10742) do
      _o10743 = _o10743 + (tonumber(_o10745) or 0)
    end
    if _o10742 == "Physical Armor" then
      _o10743 = _o10743 + _o10740:ParseStat(_o10741, "PHY Armor")
    elseif _o10742 == "Elemental Armor" then
      _o10743 = _o10743 + _o10740:ParseStat(_o10741, "ELM Armor")
    end
    return _o10743
  end
  function _o10084.MatchesStats(_o10746, _o10747, _o10748, _o10749)
    local _o10750 = false
    for _o10751, _o10752 in ipairs(_o10748) do
      local _o10753 = _o10746:ParseStat(_o10747, _o10752[1])
      if _o10752[2] > 0 then
        _o10750 = true
      end
      if _o10749 and _o10753 < _o10752[2] then
        return false
      end
      if not _o10749 and _o10752[2] > 0 and _o10753 >= _o10752[2] then
        return true
      end
    end
    return _o10749 and _o10750
  end
  function _o10084.GetLootType(_o10754, _o10755)
    local _o10756 = _o10755:FindFirstChild("Icon")
    local _o10757, _o10758 = _o10756 and _o10756.ImageRectOffset.X, _o10755.Name:lower()
    for _o10759, _o10760 in pairs(_o10754.IconOffsets) do
      if _o10757 == _o10760 then
        return _o10759
      end
    end
    if _o10758:find("ring", 1, true) or _o10758:find("band", 1, true) then
      return "Rings"
    end
    return nil
  end
  function _o10084.GetLootStats(_o10761, _o10762)
    local _o10763 = _o10762:FindFirstChild("Stats")
    return _o10763 and _o10763.Text or ""
  end
  function _o10084.ShouldAlwaysLoot(_o10764, _o10765, _o10766, _o10767)
    local _o10768, _o10769 = _o10764:IdentifyRarity(_o10765.BackgroundColor3), _o10764:GetLootType(_o10765)
    if _o10766["Relics"] and _o10768 == "Relic" then
      return true
    end
    if _o10766["Kyrsan Medallions"] and _o10765.Name:find("Kyrsan Medallion", 1, true) then
      return true
    end
    if _o10766["Enchant Stones"] and _o10768 == "Legendary" then
      for _o10770, _o10771 in ipairs(_o10764.Enchants) do
        if _o10765.Name:find(_o10771, 1, true) then
          return true
        end
      end
    end
    if _o10767 then
      return false
    end
    if _o10766["Legendary Weapons"] and _o10768 == "Legendary" and _o10769 == "Weapons" then
      return true
    end
    local _o10772 = _o10765:FindFirstChild("Title")
    local _o10773 = _o10772 and _o10772.Text:lower() or ""
    return _o10766["Deep Gems"] == true and _o10768 == "Mythic" and _o10773:find("gem", 1, true) ~= nil and not _o10773:find("vibrant gem", 1, true)
  end
  function _o10084.ParseItemNames(_o10774, _o10775)
    local _o10776 = {}
    for _o10777 in string.gmatch(_o10775 or "", "([^;]*)") do
      local _o10778 = _o10777:match("^%s*(.-)%s*$")
      if _o10778 ~= "" then
        table.insert(_o10776, _o10778:lower())
      end
    end
    return _o10776
  end
  function _o10084.MatchesItemNames(_o10779, _o10780, _o10781)
    local _o10782 = _o10780.Name:lower()
    for _o10783, _o10784 in ipairs(_o10781) do
      if _o10782:find(_o10784, 1, true) then
        return true
      end
    end
    return false
  end
  function _o10084.SetupVoidCollisionGroup(_o10785)
    pcall(function()
      Services.PhysicsService:RegisterCollisionGroup("VoidMobs")
      for _o10786, _o10787 in ipairs({"Default", "VoidMobs", "Player", "WalkThrough"}) do
        Services.PhysicsService:CollisionGroupSetCollidable("VoidMobs", _o10787, false)
      end
    end)
  end
  function _o10084.SetPhysicsSleep(_o10788, _o10789)
    local _o10790 = settings().Physics.AllowSleep
    settings().Physics.AllowSleep = _o10789
    return _o10790
  end
  function _o10084.GetPeerId(_o10791)
    if _o10086 ~= nil then
      return _o10086
    end
    local _o10792 = Instance.new("Part")
    _o10792.Parent = Services.Workspace
    pcall(function()
      _o10086 = gethiddenproperty(_o10792, "NetworkOwnerV3")
    end)
    _o10792:Destroy()
    return _o10086
  end
  function _o10084.HasNetworkOwnership(_o10793, _o10794)
    local _o10795 = _o10794.AssemblyRootPart or _o10794
    local _o10796, _o10797 = pcall(gethiddenproperty, _o10795, "NetworkOwnerV3")
    if not _o10796 then
      return not _o10794.Anchored and _o10794.ReceiveAge == 0 and _o10794.AssemblyLinearVelocity.Magnitude > 0
    end
    return _o10797 == _o10793:GetPeerId() and not gethiddenproperty(_o10795, "NetworkIsSleeping")
  end
  function _o10084.CreateRetainer(_o10798, _o10799)
    if not _o10799:IsA("BasePart") or _o10799:FindFirstChild("NetworkRetainer") or _o10798:IsLocalEffectPart(_o10799) then
      return nil
    end
    local _o10800 = Instance.new("BodyVelocity")
    _o10800.Name = "NetworkRetainer"
    _o10800.Velocity = Services.Workspace.StreamingEnabled and Vector3.new(0, -8000, 0) or Vector3.new(0, -100, 0)
    _o10800.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    _o10800.P = math.huge
    _o10800.Parent = _o10799
    return _o10800
  end
  function _o10084.StripMobMovers(_o10801, _o10802, _o10803)
    if not _o10802:IsA("BasePart") then
      return
    end
    for _o10804, _o10805 in ipairs({"ControlVel", "SafetyBV", "Holder"}) do
      local _o10806 = _o10802:FindFirstChild(_o10805)
      if _o10806 and (_o10805 ~= "Holder" or _o10806:IsA("BodyMover")) then
        _o10806:Destroy()
      end
    end
    if not _o10803 then
      _o10802.CanCollide = false
      _o10802.CollisionGroup = "VoidMobs"
    end
  end
  function _o10084.ExpandSimulationRadius(_o10807)
    pcall(sethiddenproperty, Utility:GetPlayer(), "MaxSimulationRadius", math.huge)
    pcall(sethiddenproperty, Utility:GetPlayer(), "SimulationRadius", math.huge)
  end
  function _o10084.IsVoidTarget(_o10808, _o10809, _o10810)
    if _o10809 == Utility:GetCharacterTimeout() or not _o10809:FindFirstChild("HumanoidRootPart") or _o10809:FindFirstChild("InteractPrompt") then
      return false
    end
    return not _o10810 or _o10808:IsMob(_o10809)
  end
  function _o10084.IsCharacterUnattached(_o10811)
    local _o10812 = Utility:GetCharacterTimeout()
    local _o10813, _o10814 = _o10812 and _o10812:FindFirstChild("HumanoidRootPart"), _o10812 and _o10812:FindFirstChild("Torso")
    if not _o10813 or not _o10814 then
      return false
    end
    for _o10815, _o10816 in ipairs({_o10813, _o10814}) do
      for _o10817, _o10818 in ipairs(_o10816:GetConnectedParts()) do
        if _o10818:IsDescendantOf(Services.Workspace.Live) and not _o10818:IsDescendantOf(_o10812) then
          return false
        end
      end
    end
    return true
  end
  _o10084.Dialogues = {Self = {Choices = {"What do you mean?", "But I don't want to go.", "Isn't there something we can do?", "What is all this?", "So, is this really the end?"}, End = {"[End Dialogue]"}}, SelfEnd = {Choices = {}, End = {"[The End]"}}, Generator = {Choices = {}, End = {"[Restart it]"}}, AlphaGenerator = {Choices = {"So, what was that about owing me one?"}, End = {"Anything else?"}}, EpsiHeat = {Choices = {"[Apply heat]"}, End = {"You need to get back to the base."}}, Akira = {Choices = {"Does this kind of thing happen often or something?", "Wait, I'm not with them.", "What are you doing down here?", "Research platoon?", "I just thought the Divers didn't kill people as you did.", "Who are you?"}, End = {"I want to join the Divers."}}, Malisae = {Choices = {}, End = {"Enter alone.", "Enter Alone."}}, Antiquarian = {Choices = {}, End = {"I'd like to sell something."}}, Treasurer = {{"[Add to Treasury]", "I'd like to add money to the treasury. [Add to Treasury]"}}, Banker = {"Can I access my account?", "I'd like to make a deposit."}, Jetstriker = {"I suppose so. And you?", "I hear you!", "My whole life has been building up to this moment. I'm ready."}, JetstrikerOath = {"Well, now what?", "Absolutely, I think we should be best friends.", "I'll follow your oath, my dear rival.", "How can I use Jetstriking to grow stronger?", "[Exit]"}}
  function _o10084.GetPlayerFromCharacterName(_o10819, _o10820)
    for _o10821, _o10822 in ipairs(Services.Players:GetPlayers()) do
      if _o10822:GetAttribute("CharacterName") == _o10820 or _o10822.Name == _o10820 then
        return _o10822
      end
    end
    return nil
  end
  function _o10084.GetUnmaskedText(_o10823, _o10824)
    return _o10824:GetAttribute(_o10823.MaskedTextAttribute) or _o10824.Text
  end
  function _o10084.GetNameAccents(_o10825)
    local _o10826, _o10827 = {}, _o10091(Services.ReplicatedStorage, "Assets", "NameAccents")
    for _o10828, _o10829 in ipairs(_o10827 and _o10827:GetChildren() or {}) do
      _o10826[_o10829:GetAttribute("RichName") or _o10829.Name] = _o10829.Name
    end
    return _o10826
  end
  function _o10084.GetNameAccentNames(_o10830)
    local _o10831 = {}
    for _o10832 in pairs(_o10830:GetNameAccents()) do
      table.insert(_o10831, _o10832)
    end
    table.sort(_o10831)
    return _o10831
  end
  function _o10084.GetIdentityRoots(_o10833)
    local _o10834 = {}
    for _o10835, _o10836 in ipairs({Utility:GetPlayer():FindFirstChildOfClass("PlayerGui"), Services.CoreGui:FindFirstChild("PlayerList"), Services.CoreGui:FindFirstChild("ExperienceChat"), Services.CoreGui:FindFirstChild("RobloxGui"), Services.Workspace.Live}) do
      table.insert(_o10834, _o10836)
    end
    return _o10834
  end
  function _o10084.GetIdentityLabels(_o10837)
    local _o10838, _o10839 = {}, _o10837:GetIdentityRoots()
    for _o10840, _o10841 in ipairs(Services.Workspace:GetChildren()) do
      if _o10841.Name:lower():find("guilddoor", 1, true) then
        table.insert(_o10839, _o10841)
      end
    end
    for _o10842, _o10843 in ipairs(_o10839) do
      for _o10844, _o10845 in ipairs(_o10843:GetDescendants()) do
        if _o10845:IsA("TextLabel") or _o10845:IsA("TextButton") then
          table.insert(_o10838, _o10845)
        end
      end
    end
    return _o10838
  end
  function _o10084.GetIdentityReplacements(_o10846, _o10847, _o10848, _o10849)
    local _o10850, _o10851, _o10852, _o10853 = Utility:GetPlayer(), {}, _o10848 and _o10849 and _o10848 .. " " .. _o10849, {}
    local function _o10854(_o10855, _o10856)
      if type(_o10855) == "string" and #_o10855 > 1 and not _o10853[_o10855] then
        _o10853[_o10855] = true
        table.insert(_o10851, {Name = _o10855, Replacement = _o10856 or "Hidden"})
      end
    end
    for _o10857, _o10858 in ipairs(Services.Players:GetPlayers()) do
      local _o10859 = false
      repeat
        local _o10860 = _o10858 == _o10850
        if not _o10860 and _o10847 == "Low" then
          _o10859 = true
          break
        end
        _o10854(_o10858:GetAttribute("CharacterName"), _o10860 and _o10852 or "Hidden")
        _o10854(_o10858:GetAttribute("FirstName"), _o10860 and _o10848 or "Hidden")
        _o10854(_o10858:GetAttribute("LastName"), _o10860 and _o10849 or "Hidden")
        _o10854(_o10858.Name, _o10860 and _o10852 or "Hidden")
        _o10854(_o10858.DisplayName, _o10860 and _o10852 or "Hidden")
        _o10854(_o10858:GetAttribute("Guild"), "Hidden")
        if _o10860 then
          _o10854(tostring(_o10858.UserId), "Hidden")
        end
        _o10859 = true
      until true
      if not _o10859 then
        break
      end
    end
    table.sort(_o10851, function(_o10861, _o10862)
      return #_o10861.Name > #_o10862.Name
    end)
    return _o10851
  end
  function _o10084.MaskIdentityText(_o10863, _o10864, _o10865, _o10866, _o10867)
    if _o10866 == "Extreme" and _o10863.IdentityServerLabels[_o10864.Name] and _o10864:FindFirstAncestor("TopbarGui") then
      return "Hidden"
    end
    for _o10868, _o10869 in ipairs(_o10867) do
      _o10865 = string.gsub(_o10865, "%f[%w_]" .. string.gsub(_o10869.Name, "%p", "%%%0") .. "%f[^%w_]", (string.gsub(_o10869.Replacement, "%%", "%%%%")))
    end
    return _o10865
  end
  function _o10084.GetPlayerFromLeaderboardText(_o10870, _o10871)
    return _o10870:GetPlayerFromCharacterName(_o10871) or Services.Players:FindFirstChild(_o10871:match("^[%w_]+") or "")
  end
  function _o10084.GetLeaderboardEntryAt(_o10872, _o10873)
    local _o10874 = _o10091(_o10090(), "LeaderboardGui", "MainFrame", "ScrollingFrame")
    if not _o10874 then
      return nil, nil
    end
    for _o10875, _o10876 in ipairs(_o10874:GetChildren()) do
      local _o10877 = false
      repeat
        local _o10878 = _o10876:IsA("TextButton") and _o10091(_o10876, "PlayerFrame", "Player")
        if not _o10878 then
          _o10877 = true
          break
        end
        local _o10879, _o10880 = _o10876.AbsolutePosition, _o10876.AbsoluteSize
        if _o10876.Visible and _o10873.X >= _o10879.X and _o10873.X <= _o10879.X + _o10880.X and _o10873.Y >= _o10879.Y and _o10873.Y <= _o10879.Y + _o10880.Y then
          return _o10872:GetPlayerFromLeaderboardText(_o10872:GetUnmaskedText(_o10878)), _o10878, _o10876
        end
        _o10877 = true
      until true
      if not _o10877 then
        break
      end
    end
    return nil, nil, nil
  end
  function _o10084.GetLeaderboardEntryPlayer(_o10881, _o10882)
    local _o10883 = typeof(_o10882) == "Instance" and _o10882:IsDescendantOf(_o10090()) and _o10091(_o10882, "PlayerFrame", "Player")
    if not _o10883 or not _o10882:FindFirstAncestor("LeaderboardGui") then
      return nil, nil
    end
    return _o10881:GetPlayerFromLeaderboardText(_o10881:GetUnmaskedText(_o10883)), _o10883
  end
  function _o10084.IsTopmostGuiAt(_o10884, _o10885, _o10886)
    local _o10887 = _o10090():GetGuiObjectsAtPosition(_o10885.X, _o10885.Y)[1]
    return _o10887 ~= nil and (_o10887 == _o10886 or _o10887:IsDescendantOf(_o10886))
  end
  function _o10084.GetInterfaceModule(_o10888)
    local _o10889 = _o10091(Services.ReplicatedStorage, "Modules", "UI")
    local _o10890, _o10891 = pcall(require, _o10889)
    return _o10890 and type(_o10891) == "table" and _o10891 or nil
  end
  function _o10084.GetArea(_o10892, _o10893)
    local _o10894, _o10895 = _o10893 and _o10893:GetAttribute("MapPos"), _o10091(Services.ReplicatedStorage, "MarkerWorkspace", "AreaMarkers")
    if not _o10894 or not _o10895 then
      return "Unidentified"
    end
    local _o10896 = RaycastParams.new()
    _o10896.FilterDescendantsInstances = {_o10895}
    _o10896.FilterType = Enum.RaycastFilterType.Include
    local _o10897 = Services.ReplicatedStorage.MarkerWorkspace:Raycast(Vector3.new(_o10894.X, _o10893:GetPivot().Y, _o10894.Z), Vector3.new(0, 5000, 0), _o10896)
    return _o10897 and _o10897.Instance.Parent.Name or "Unidentified"
  end
  function _o10084.GetMantraName(_o10898, _o10899)
    local _o10900, _o10901 = pcall(function()
      return require(_o10091(Services.ReplicatedStorage, "Info", "DataReplication")).GetData()
    end)
    for _o10902, _o10903 in ipairs(_o10900 and type(_o10901) == "table" and _o10901.AvailableMantras or {}) do
      if _o10903.Name == _o10899 then
        return _o10903.RichName or _o10903.MantraName
      end
    end
    return _o10898.MantraNames[_o10899]
  end
  function _o10084.RevealMysteryMantra(_o10904, _o10905)
    if not _o10905:IsA("TextLabel") or _o10905.Name ~= "Title" or _o10905.Text ~= "Mystery Mantra" then
      return
    end
    local _o10906, _o10907 = _o10905.Parent and _o10905.Parent:FindFirstChild("Desc", true), _o10905.Parent and _o10905.Parent.Parent
    if _o10906 and _o10907 and not _o10906.Text:find("\n\n (", 1, true) then
      _o10906.Text = _o10906.Text .. "\n\n (" .. (_o10904:GetMantraName(_o10907.Name) or _o10907.Name) .. ")"
    end
  end
  function _o10084.CreateSanityFrame(_o10908)
    local _o10909 = _o10091(_o10090(), "StatsGui", "SurvivalStats")
    local _o10910 = _o10909 and _o10909:FindFirstChild("Stomach")
    if not _o10910 then
      return nil
    end
    local _o10911 = _o10910:Clone()
    _o10911.Name = "NonomySanity"
    _o10911.Position = _o10910.Position + UDim2.new(0, 24, 0, 0)
    local _o10912 = _o10091(_o10911, "Overlay", "Label", "Icon")
    if _o10912 then
      local _o10913 = Instance.new("TextLabel")
      _o10913.Text = "S"
      _o10913.TextColor3 = Color3.new(0, 0, 0)
      _o10913.Font = Enum.Font.SourceSans
      _o10913.TextSize = 14
      _o10913.BackgroundTransparency = 1
      _o10913.AnchorPoint = Vector2.new(0.5, 0)
      _o10913.Position = UDim2.new(0.5, 0, 0, 7)
      _o10913.Size = UDim2.new(0, 14, 0, 11)
      _o10913.ZIndex = 2
      _o10913.Parent = _o10912.Parent
      _o10912:Destroy()
    end
    local _o10914 = _o10911:FindFirstChild("Slider")
    if _o10914 then
      _o10914.BackgroundColor3 = Color3.fromRGB(124, 118, 188)
    end
    _o10911.Visible = true
    _o10911.Parent = _o10909
    return _o10911
  end
  function _o10084.UpdateSanityFrame(_o10915, _o10916)
    local _o10917 = Utility:GetCharacterTimeout()
    local _o10918, _o10919 = _o10917 and _o10917:FindFirstChild("Sanity"), _o10916 and _o10916:FindFirstChild("Slider")
    if _o10918 and _o10919 and _o10918.MaxValue > 0 then
      _o10919.Size = UDim2.new(1, 0, math.min(1 - _o10918.Value / _o10918.MaxValue, 1), 0)
    end
  end
  function _o10084.SolveMathQuestion(_o10920, _o10921)
    local _o10922, _o10923 = string.split(_o10921, " "), _o10921:lower()
    local _o10924 = tonumber(_o10922[3])
    if not _o10924 then
      return nil
    end
    if _o10923:find("divided", 1, true) then
      local _o10925 = tonumber((_o10922[6] or ""):gsub("%?", ""), 10)
      return _o10925 and _o10925 ~= 0 and _o10924 / _o10925 or nil
    end
    local _o10926 = tonumber((_o10922[5] or ""):gsub("%?", ""), 10)
    if not _o10926 then
      return nil
    elseif _o10923:find("plus", 1, true) then
      return _o10924 + _o10926
    elseif _o10923:find("minus", 1, true) then
      return _o10924 - _o10926
    elseif _o10923:find("times", 1, true) then
      return _o10924 * _o10926
    end
    return nil
  end
  function _o10084.GetCharismaAnswer(_o10927, _o10928)
    local _o10929 = string.split(_o10928, "\n")
    return _o10929[2] and _o10929[2]:sub(2, -2) or nil
  end
  function _o10084.IsAttributePanelOpen(_o10930)
    local _o10931 = _o10090():FindFirstChild("RestGui")
    local _o10932 = _o10091(_o10931, "RightFrame", "AttrFrame")
    return _o10931 ~= nil and _o10931.Enabled and _o10932 ~= nil and _o10932.Visible
  end
  function _o10084.IncreaseAttribute(_o10933, _o10934)
    local _o10935 = _o10091(_o10090(), "RestGui", "RightFrame", "AttrFrame", "AttrSheet", "Container", _o10934, "Increase")
    if _o10935 then
      Utility:VirtualInputMachineClick(_o10935)
      return true
    end
    return false
  end
  function _o10084.GetDeepdrill(_o10936)
    local _o10937 = Services.Workspace:FindFirstChild("Deepdrill")
    return _o10937, _o10937 and _o10937:FindFirstChild("DungeonDrill")
  end
  function _o10084.IsDeepestLayer(_o10938)
    local _o10939, _o10940 = _o10938:GetDeepdrill()
    local _o10941 = _o10091(_o10940, "DepthDisplay", "SurfaceGui", "TextLabel")
    return _o10941 ~= nil and _o10941.Text:find("2.00", 1, true) ~= nil
  end
  function _o10084.GetCampfirePart(_o10942)
    local _o10943 = _o10942:GetDeepdrill()
    local _o10944 = _o10943 and _o10943:FindFirstChild("Campfire")
    return _o10944 and _o10944:FindFirstChildWhichIsA("BasePart"), _o10944
  end
  function _o10084.FeedFuelPort(_o10945)
    local _o10946 = Utility:GetCharacterTimeout()
    local _o10947, _o10948, _o10949 = _o10946 and _o10946:FindFirstChild("MagmaOre"), _o10945:GetDeepdrill()
    local _o10950 = _o10091(_o10949, "FuelPort", "Hit")
    if _o10947 and _o10950 then
      _o10945:TouchPart(_o10950, _o10947)
    end
  end
  function _o10084.GetMagmaOres(_o10951, _o10952)
    local _o10953 = {}
    for _o10954, _o10955 in ipairs(Services.Workspace:GetDescendants()) do
      if #_o10953 >= _o10952 then
        break
      end
      if _o10955.Name:find("MagmaOre", 1, true) and _o10955:IsA("BasePart") and _o10955:FindFirstChild("InteractPrompt") then
        table.insert(_o10953, _o10955)
      end
    end
    return _o10953
  end
  function _o10084.PressDrillSwitch(_o10956)
    local _o10957, _o10958 = _o10956:GetDeepdrill()
    local _o10959 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if not _o10958 or not _o10959 then
      return false
    end
    local _o10960, _o10961 = _o10957:FindFirstChild("Drillevator"), _o10958.Switch
    if _o10960 and (_o10960.Switch.Case.Position - _o10959.Position).Magnitude < (_o10958.Switch.Case.Position - _o10959.Position).Magnitude then
      _o10961 = _o10960.Switch
    end
    _o10959.CFrame = CFrame.new(_o10959.Position.X, _o10961.Case.Position.Y, _o10959.Position.Z)
    _o10956:TweenTo(_o10961.Case.CFrame)
    task.wait(1)
    fireproximityprompt(_o10961.InteractPrompt, 20)
    return true
  end
  function _o10084.ResetDungeon(_o10962, _o10963, _o10964)
    local _o10965, _o10966 = _o10962:GetDeepdrill()
    local _o10967 = os.clock()
    if not _o10966 then
      return false
    end
    repeat
      _o10962:MoveTo(_o10966.Switch.Case.CFrame, _o10963)
      pcall(fireproximityprompt, _o10966.Radio.InteractPrompt)
      task.wait()
    until _o10090():FindFirstChild("ChoicePrompt") or _o10964() or os.clock() - _o10967 > 30
    local _o10968 = _o10091(_o10090(), "ChoicePrompt", "Choice")
    if _o10968 then
      _o10968:FireServer(true)
    end
    local _o10969 = _o10962:GetCampfirePart()
    _o10967 = os.clock()
    repeat
      task.wait(0.20000000000000001)
      local _o10970 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    until not _o10969 or _o10970 and (_o10969.Position - _o10970.Position).Magnitude <= 150 or _o10964() or os.clock() - _o10967 > 60
    return _o10965 ~= nil
  end
  function _o10084.HealAtCampfire(_o10971, _o10972, _o10973)
    local _o10974, _o10975 = _o10971:GetCampfirePart()
    if not _o10974 then
      return false
    end
    _o10971:TweenTo(_o10974.CFrame)
    task.wait(1)
    pcall(fireproximityprompt, _o10975.InteractPrompt, 8)
    local _o10976 = os.clock()
    repeat
      task.wait(0.20000000000000001)
    until _o10971:GetHealthFraction() >= _o10972 or _o10973() or os.clock() - _o10976 > 120
    Utility:SendKey("E", 0.10000000000000001)
    task.wait(1)
    return true
  end
  function _o10084.MineMagmaOres(_o10977, _o10978, _o10979, _o10980)
    for _o10981, _o10982 in ipairs(_o10977:GetMagmaOres(_o10978)) do
      if _o10980() then
        break
      end
      _o10977:MoveTo(CFrame.new(_o10982.Position.X, 10, _o10982.Position.Z), _o10979)
      local _o10983 = os.clock()
      repeat
        local _o10984, _o10985 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), _o10982:FindFirstChild("InteractPrompt")
        if _o10984 then
          _o10984.CFrame = _o10982.CFrame
        end
        if _o10985 then
          fireproximityprompt(_o10985, 16)
        end
        task.wait()
      until not _o10982:FindFirstChild("InteractPrompt") or _o10980() or os.clock() - _o10983 > 15
    end
  end
  function _o10084.GrabChests(_o10986, _o10987, _o10988, _o10989)
    local _o10990 = os.clock()
    repeat
      task.wait(0.20000000000000001)
    until #_o10986:GetChests() > 0 or _o10989() or os.clock() - _o10990 > _o10988
    for _o10991, _o10992 in ipairs(_o10986:GetChests()) do
      local _o10993 = _o10992:FindFirstChild("InteractPrompt", true) or _o10992:FindFirstChild("ProximityPrompt", true)
      _o10990 = os.clock()
      repeat
        _o10986:MoveTo(_o10992:GetPivot(), _o10987)
        if _o10993 then
          pcall(fireproximityprompt, _o10993)
        end
        task.wait()
      until _o10090():FindFirstChild("ChoicePrompt") or _o10989() or os.clock() - _o10990 > 15
      repeat
        task.wait()
      until not _o10090():FindFirstChild("ChoicePrompt") or _o10989() or os.clock() - _o10990 > 45
    end
  end
  function _o10084.KillRichMob(_o10994, _o10995, _o10996)
    local _o10997 = 0
    while _o10995.Parent and _o10995:FindFirstChild("HumanoidRootPart") and not _o10996.ShouldStop() do
      local _o10998 = false
      repeat
        if _o10994:GetHealthFraction() <= _o10996.MinimumHealth then
          return _o10997, "Low"
        end
        local _o10999, _o11000, _o11001 = _o10995.HumanoidRootPart, Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), _o10995:FindFirstChild("Torso")
        if not _o11000 or _o10999.Position.Y > 1000 or _o10999.Position.Y < 0 then
          task.wait(0.20000000000000001)
          _o10998 = true
          break
        end
        if _o11001 and _o11001:FindFirstChild("Bone") then
          _o10994:MoveTo(_o10999.CFrame * CFrame.new(0, 0, 3), _o10996.Speed)
          local _o11002 = os.clock() + 1
          repeat
            local _o11003 = _o10994:AttachCFrame(_o10995, CFrame.new(0, 0, 3), 0, 1000)
            if _o11003 then
              _o11000.CFrame = _o11003
            end
            task.wait()
          until os.clock() >= _o11002
          Utility:SendKey("B", 0.10000000000000001)
          task.wait(0.69999999999999996)
          _o10994:DropToGround()
          task.wait(3)
          _o10997 = _o10997 + 1
          if _o10997 >= 10 then
            return _o10997, "Stuck"
          end
        else
          _o10994:MoveTo(_o10999.CFrame * CFrame.new(0, 0, _o10996.AttachDistance), _o10996.Speed)
          local _o11004 = os.clock() + 0.69999999999999996
          repeat
            local _o11005 = _o10994:AttachCFrame(_o10995, _o10996.AttachDistance, 0, 1000, true)
            if _o11005 then
              _o11000.CFrame = _o11005
            end
            task.wait()
          until os.clock() >= _o11004
          _o10994:SwingM1()
          _o10994:DropToGround()
          task.wait(_o10996.RetreatDelay)
        end
        _o10998 = true
      until true
      if not _o10998 then
        break
      end
    end
    return _o10997, "Done"
  end
  function _o10084.GetStartMenuRemotes(_o11006)
    local _o11007 = Services.ReplicatedStorage:WaitForChild("Requests", 30):WaitForChild("StartMenu", 30)
    return _o11007:WaitForChild("PickSlot", 30), _o11007:WaitForChild("PickServer", 30)
  end
  function _o10084.QuickJoinSlot(_o11008, _o11009, _o11010)
    local _o11011, _o11012 = _o11008:GetStartMenuRemotes()
    local _o11013 = false
    local _o11015 = Utility:GetPlayer().OnTeleport:Connect(function(_o11014)
      _o11013 = _o11014 ~= Enum.TeleportState.Failed
    end)
    _o11011:FireServer(_o11009, _o11010)
    task.spawn(function()
      _o11008:Retry(function()
        pcall(Services.GuiService.ClearError, Services.GuiService)
        _o11012:FireServer("none")
      end, function()
          return _o11013
        end, 0.5, 200)
      _o11015:Disconnect()
    end)
  end
  function _o10084.InitMemoryStorage(_o11016)
    if game.PlaceId ~= _o11016.MenuPlaceId then
      return
    end
    local _o11017, _o11018 = MemoryLibrary:Get("DataSlot"), MemoryLibrary:Get("DepthsWipeSafeDataSlot")
    if _o11017 then
      if MemoryLibrary:Get("Wiping") ~= nil then
        local _o11019 = Services.ReplicatedStorage:WaitForChild("Requests"):WaitForChild("WipeSlot")
        _o11016:Retry(nil, function()
          return pcall(_o11019.InvokeServer, _o11019, _o11017)
        end, nil, 60)
        MemoryLibrary:Set("Wiping", nil)
      end
      MemoryLibrary:Set("DataSlot", nil)
      _o11016:QuickJoinSlot(_o11017)
    elseif _o11018 then
      MemoryLibrary:Set("DepthsWipeSafeDataSlot", nil)
      _o11016:QuickJoinSlot(_o11018, {PrivateTest = false})
    elseif MemoryLibrary:Get("StartMenu") ~= nil and MemoryLibrary:Get("LastDataSlot") then
      _o11016:QuickJoinSlot(MemoryLibrary:Get("LastDataSlot"))
    end
  end
  _o10084.BuilderWeapons = {"Sword", "Battleaxe", "Stiletto", "Quickfang", "Irontusk", "Silversix", "Ironcry", "Avenger", "Way of Navae", "Fang and Coil", "Jus Karita", "Legion Kata", "Imperium Kata"}
  _o10084.BuilderAttributes = {"Strength", "Fortitude", "Agility", "Intelligence", "Willpower", "Charisma"}
  _o10084.BuilderElements = {"Fire", "Ice", "Lightning", "Wind", "Shadow", "Metal", "Blood", "Life"}
  _o10084.BuilderAttunements = {"None", "Fire", "Ice", "Lightning", "Wind", "Shadow", "Metal", "Blood"}
  _o10084.BuilderBodyShapes = {"Regular", "Lean", "Large"}
  _o10084.BuilderSpawnNames = {ChariotsSpire = "Chariot's Spire", Vigil = "Isle of Vigils", Alsin = "Alsin's Landing", DiluvianMechanism = "Diluvian Mechanism", VoidheartEast = "Voidheart (East)", Voidheart = "Voidheart (Etrean)", CastleLight = "Castle Light", Miner = "Miner's Landing", Etris = "Etrea", Merit = "Fort Merit"}
  _o10084.BuilderAttributePoints = 15
  _o10084.BuilderMaxBoons = 2
  _o10084.BuilderMaxFlaws = 2
  _o10084.BuilderFlags = {"Builder_Race", "Builder_Spawn", "Builder_First_Name", "Builder_Last_Name", "Builder_Eyelashes", "Builder_Skin_Tone", "Builder_Body_Shape", "Builder_Weapon", "Builder_Strength", "Builder_Fortitude", "Builder_Agility", "Builder_Intelligence", "Builder_Willpower", "Builder_Charisma", "Builder_Attunement", "Builder_Boons", "Builder_Flaws", "Progression_Strength", "Progression_Fortitude", "Progression_Agility", "Progression_Intelligence", "Progression_Willpower", "Progression_Charisma", "Progression_WeaponHeavy", "Progression_WeaponMedium", "Progression_WeaponLight", "Progression_ElementFire", "Progression_ElementIce", "Progression_ElementLightning", "Progression_ElementWind", "Progression_ElementShadow", "Progression_ElementMetal", "Progression_ElementBlood", "Progression_Pre_Strength", "Progression_Pre_Fortitude", "Progression_Pre_Agility", "Progression_Pre_Intelligence", "Progression_Pre_Willpower", "Progression_Pre_Charisma", "Progression_Pre_WeaponHeavy", "Progression_Pre_WeaponMedium", "Progression_Pre_WeaponLight", "Progression_Pre_ElementFire", "Progression_Pre_ElementIce", "Progression_Pre_ElementLightning", "Progression_Pre_ElementWind", "Progression_Pre_ElementShadow", "Progression_Pre_ElementMetal", "Progression_Pre_ElementBlood", "Progression_TraitHealth", "Progression_TraitEther", "Progression_TraitWeaponDamage", "Progression_TraitMantraDamage", "Wanted_Common_Cards", "Wanted_Rare_Cards", "Wanted_Advanced_Cards", "Wanted_Mantras", "Progression_Oath", "Roadmap_Plan", "Enable_Card_Burning", "Progression_Burn_Cards", "Enable_Mantra_Burning", "Burn_Mantras", "Priority_Cards", "Build_Extras", "Freeze_Extra_Wanted", "Skip_Frozen_Wanted"}
  _o10084.ProgressionAttributes = {{Key = "Strength", Name = "Strength", Group = "Attributes"}, {Key = "Fortitude", Name = "Fortitude", Group = "Attributes"}, {Key = "Agility", Name = "Agility", Group = "Attributes"}, {Key = "Intelligence", Name = "Intelligence", Group = "Attributes"}, {Key = "Willpower", Name = "Willpower", Group = "Attributes"}, {Key = "Charisma", Name = "Charisma", Group = "Attributes"}, {Key = "WeaponHeavy", Name = "Heavy Weapons", Group = "Weapons"}, {Key = "WeaponMedium", Name = "Medium Weapons", Group = "Weapons"}, {Key = "WeaponLight", Name = "Light Weapons", Group = "Weapons"}, {Key = "ElementFire", Name = "Flamecharm", Group = "Attunements"}, {Key = "ElementIce", Name = "Frostdraw", Group = "Attunements"}, {Key = "ElementLightning", Name = "Thundercall", Group = "Attunements"}, {Key = "ElementWind", Name = "Galebreathe", Group = "Attunements"}, {Key = "ElementShadow", Name = "Shadowcast", Group = "Attunements"}, {Key = "ElementMetal", Name = "Ironsing", Group = "Attunements"}, {Key = "ElementBlood", Name = "Bloodrend", Group = "Attunements"}}
  _o10084.ProgressionTraits = {{Key = "Health", Name = "Vitality"}, {Key = "Ether", Name = "Erudition"}, {Key = "WeaponDamage", Name = "Proficiency"}, {Key = "MantraDamage", Name = "Songchant"}}
  _o10084.ProgressionPointsPerPower = 15
  _o10084.ProgressionMaxPower = 20
  _o10084.ProgressionMaxPoints = 330
  function _o10084.HasFeatures(_o11020, _o11021, _o11022)
    for _o11023, _o11024 in _o11022 do
      if not _o11021[_o11024] then
        return false
      end
    end
    return true
  end
  function _o10084.SumTargets(_o11025, _o11026, _o11027)
    local _o11028, _o11029 = _o11026["Builder_Race"] and _o11026["Builder_Race"]:GetSelected(), 0
    for _o11030, _o11031 in _o11025.ProgressionAttributes do
      local _o11032 = _o11026[_o11027 .. _o11031.Key]
      if _o11032 then
        _o11029 = _o11029 + math.max(_o11032:GetValue() - _o11025:GetRaceBonus(_o11028, _o11031.Key), 0)
      end
    end
    return _o11029
  end
  function _o10084.GetTargetPrefix(_o11033, _o11034, _o11035)
    local _o11036 = _o11035 ~= nil and _o11033:GetBuildEntry().Shrined == true
    return not _o11036 and _o11033:SumTargets(_o11034, "Progression_Pre_") > 0 and "Progression_Pre_" or "Progression_"
  end
  function _o10084.DescribeProgression(_o11037, _o11038)
    local _o11039, _o11040 = _o11037:SumTargets(_o11038, "Progression_Pre_"), _o11037:SumTargets(_o11038, "Progression_")
    local _o11041 = math.max(_o11039, _o11040)
    local _o11042 = math.min(math.floor(_o11041 / _o11037.ProgressionPointsPerPower), _o11037.ProgressionMaxPower)
    local _o11043 = _o11042 < _o11037.ProgressionMaxPower and _o11037.ProgressionPointsPerPower - _o11041 % _o11037.ProgressionPointsPerPower or 0
    return string.format("Power: %d\nNext Power: %d points\nPre-Shrine: %d / %d\nPost-Shrine: %d / %d", _o11042, _o11043, _o11039, _o11037.ProgressionMaxPoints, _o11040, _o11037.ProgressionMaxPoints)
  end
  _o10084.BuilderSiteStats = {["Light Wep."] = "WeaponLight", ["Medium Wep."] = "WeaponMedium", ["Heavy Wep."] = "WeaponHeavy", Flamecharm = "ElementFire", Frostdraw = "ElementIce", Thundercall = "ElementLightning", Galebreathe = "ElementWind", Shadowcast = "ElementShadow", Ironsing = "ElementMetal", Bloodrend = "ElementBlood"}
  function _o10084.GetBuilderId(_o11044, _o11045)
    return tostring(_o11045 or ""):match("id=([%w_%-]+)") or tostring(_o11045 or ""):match("^%s*([%w_%-]+)%s*$")
  end
  function _o10084.ParseBuilderPage(_o11046, _o11047)
    local _o11048 = tostring(_o11047):match("id=\"__NUXT_DATA__\"[^>]*>(.-)</script>")
    local _o11049, _o11050 = pcall(Services.HttpService.JSONDecode, Services.HttpService, _o11048 or "")
    local _o11051 = {Reactive = true, ShallowReactive = true, Ref = true, ShallowRef = true, EmptyRef = true, EmptyShallowRef = true}
    if not _o11049 or typeof(_o11050) ~= "table" then
      return nil
    end
    local function _o11052(_o11053, _o11054)
      local _o11055 = typeof(_o11053) == "number" and _o11053 >= 0 and _o11050[_o11053 + 1]
      if _o11054 > 30 or _o11055 == nil then
        return nil
      end
      if typeof(_o11055) ~= "table" then
        return _o11055
      end
      if #_o11055 > 0 and _o11051[_o11055[1]] then
        return _o11052(_o11055[2], _o11054 + 1)
      end
      local _o11056 = {}
      for _o11057, _o11058 in _o11055 do
        _o11056[_o11057] = _o11052(_o11058, _o11054 + 1)
      end
      return _o11056
    end
    for _o11059, _o11060 in _o11050 do
      if typeof(_o11060) == "table" and _o11060.preShrine and _o11060.author and _o11060.talents then
        return _o11052(_o11059 - 1, 0)
      end
    end
    return nil
  end
  function _o10084.MapBuilderBuild(_o11061, _o11062)
    local _o11063, _o11064, _o11065 = {}, _o11062.stats or {}, {}
    local function _o11066(_o11067, _o11068)
      for _o11069, _o11070 in _o11061.ProgressionAttributes do
        _o11063[_o11067 .. _o11070.Key] = 0
      end
      for _o11071, _o11072 in _o11068 or {} do
        for _o11073, _o11074 in _o11072 do
          local _o11075 = _o11061.BuilderSiteStats[_o11073] or _o11073
          if _o11063[_o11067 .. _o11075] ~= nil then
            _o11063[_o11067 .. _o11075] = tonumber(_o11074) or 0
          end
        end
      end
    end
    _o11066("Progression_", _o11062.postShrine and next(_o11062.postShrine) and _o11062.postShrine or _o11062.attributes)
    _o11066("Progression_Pre_", _o11062.preShrine)
    for _o11076, _o11077 in _o11061.ProgressionTraits do
      _o11063["Progression_Trait" .. _o11077.Key] = _o11064.traits and tonumber(_o11064.traits[_o11077.Name]) or 0
    end
    for _o11078, _o11079 in _o11062.talents or {} do
      if _o11061.TalentData.Cards[_o11079] and not table.find(_o11065, _o11079) then
        table.insert(_o11065, _o11079)
      end
    end
    local _o11080, _o11081 = 0, "None"
    for _o11082, _o11083 in _o11061.BuilderElements do
      local _o11084 = _o11063["Progression_Element" .. _o11083] or 0
      if _o11084 > _o11080 then
        _o11080, _o11081 = _o11084, _o11083
      end
    end
    _o11063["Progression_Cards"] = _o11065
    _o11063["Priority_Cards"] = {}
    for _o11085, _o11086 in _o11062.favoritedTalents or {} do
      if _o11061.TalentData.Cards[_o11086] and table.find(_o11065, _o11086) then
        table.insert(_o11063["Priority_Cards"], _o11086)
      end
    end
    local _o11087 = {Origin = _o11064.meta and _o11064.meta.Origin, Oath = _o11064.meta and _o11064.meta.Oath, Murmur = _o11064.meta and _o11064.meta.Murmur, Bell = _o11064.meta and _o11064.meta.Bell, Outfit = _o11064.meta and _o11064.meta.Outfit, Weapon = _o11062.weapons, Enchant = _o11062.enchant, Stars = _o11062.weaponStars and _o11062.weaponStars.count or 0, StarMod = _o11062.weaponStars and _o11062.weaponStars.mod, Equipment = {}}
    for _o11088, _o11089 in typeof(_o11062.equipment) == "table" and _o11062.equipment or {} do
      if typeof(_o11089) == "table" and _o11089.name and _o11089.name ~= "" then
        local _o11090 = {}
        for _o11091, _o11092 in _o11089.pips or {} do
          if typeof(_o11092) == "table" and _o11092.stat then
            table.insert(_o11090, string.format("%s %s", tostring(_o11092.rarity or ""), tostring(_o11092.stat)))
          end
        end
        _o11087.Equipment[_o11088] = {Name = _o11089.name, Stars = _o11089.qualityStars, Pips = _o11090}
      end
    end
    _o11063["Build_Extras"] = Services.HttpService:JSONEncode(_o11087)
    _o11063["Wanted_Mantras"] = {}
    for _o11093, _o11094 in _o11062.mantras or {} do
      if _o11061.TalentData.Mantras[_o11094] and not table.find(_o11063["Wanted_Mantras"], _o11094) then
        table.insert(_o11063["Wanted_Mantras"], _o11094)
      end
    end
    _o11063["Builder_Attunement"] = "None"
    _o11063["Builder_Boons"] = {}
    _o11063["Builder_Flaws"] = {}
    for _o11095, _o11096 in {"boon1", "boon2"} do
      if _o11064[_o11096] and _o11064[_o11096] ~= "None" then
        table.insert(_o11063["Builder_Boons"], _o11064[_o11096])
      end
    end
    for _o11097, _o11098 in {"flaw1", "flaw2", "flaw3"} do
      if _o11064[_o11098] and _o11064[_o11098] ~= "None" then
        table.insert(_o11063["Builder_Flaws"], _o11064[_o11098])
      end
    end
    if _o11064.meta and _o11064.meta.Oath and _o11061.TalentData.Cards["Oath: " .. _o11064.meta.Oath] then
      _o11063["Progression_Oath"] = _o11064.meta.Oath
    end
    if _o11064.meta and _o11064.meta.Race and _o11064.meta.Race ~= "None" then
      _o11063["Builder_Race"] = _o11064.meta.Race
    end
    return _o11063, (tostring(_o11064.buildName or "Imported Build"):gsub("[<>:\"/\\|?*]", ""))
  end
  _o10084.TalentData = require("Games/Deepwoken/Library/TalentData.lua")
  _o10084.CardRarities = {"Common", "Rare", "Advanced"}
  function _o10084.GetCardNames(_o11099, _o11100)
    local _o11101 = {}
    for _o11102, _o11103 in _o11099.TalentData.Cards do
      if not _o11100 or _o11103.Rarity == _o11100 then
        table.insert(_o11101, _o11102)
      end
    end
    table.sort(_o11101)
    return _o11101
  end
  function _o10084.SplitCards(_o11104, _o11105)
    local _o11106 = {}
    for _o11107, _o11108 in _o11104.CardRarities do
      _o11106["Wanted_" .. _o11108 .. "_Cards"] = {}
    end
    for _o11109, _o11110 in _o11105 or {} do
      local _o11111 = _o11104.TalentData.Cards[_o11110]
      local _o11112 = _o11111 and _o11106["Wanted_" .. _o11111.Rarity .. "_Cards"]
      if _o11112 and not table.find(_o11112, _o11110) then
        table.insert(_o11112, _o11110)
      end
    end
    return _o11106
  end
  function _o10084.GetWantedCards(_o11113, _o11114)
    local _o11115 = {}
    for _o11116, _o11117 in _o11113.CardRarities do
      local _o11118 = _o11114["Wanted_" .. _o11117 .. "_Cards"]
      for _o11119, _o11120 in _o11118 and _o11113:AsList(_o11118:GetSelected()) or {} do
        table.insert(_o11115, _o11120)
      end
    end
    local _o11121 = _o11114["Progression_Oath"] and _o11113:AsList(_o11114["Progression_Oath"]:GetSelected())[1]
    if _o11121 then
      table.insert(_o11115, "Oath: " .. _o11121)
    end
    for _o11122, _o11123 in _o11113:ReadRoadmap(_o11114) do
      if _o11123.Kind == "Oath" and not table.find(_o11115, "Oath: " .. _o11123.Key) then
        table.insert(_o11115, "Oath: " .. _o11123.Key)
      end
    end
    return _o11115
  end
  function _o10084.EnsureOptions(_o11124, _o11125, _o11126)
    local _o11127, _o11128 = _o11125:GetOptions(), {}
    for _o11129, _o11130 in _o11126 do
      if _o11127[_o11130] == nil then
        table.insert(_o11128, _o11130)
      end
    end
    if #_o11128 > 0 then
      pcall(_o11125.InsertOptions, _o11125, _o11128)
    end
  end
  function _o10084.SetWantedCards(_o11131, _o11132, _o11133)
    _o11131.WritingCards = true
    for _o11134, _o11135 in _o11131:SplitCards(_o11133) do
      local _o11136 = _o11132[_o11134]
      local _o11137 = _o11136 and _o11131:AsList(_o11136:GetSelected())
      if _o11137 then
        _o11131:EnsureOptions(_o11136, _o11135)
        table.sort(_o11137)
        table.sort(_o11135)
        if table.concat(_o11137, "\000") ~= table.concat(_o11135, "\000") then
          pcall(_o11136.UpdateSelection, _o11136, _o11135)
        end
      end
    end
    _o11131.WritingCards = false
  end
  function _o10084.GetAttributeName(_o11138, _o11139)
    for _o11140, _o11141 in _o11138.ProgressionAttributes do
      if _o11141.Key == _o11139 then
        return _o11141.Name
      end
    end
    return _o11139
  end
  function _o10084.ReadRoadmap(_o11142, _o11143)
    local _o11144 = _o11143["Roadmap_Plan"]
    return _o11144 and _o11144:GetSteps() or {}
  end
  _o10084.ShrineDropLimit = 25
  _o10084.StatCap = 100
  _o10084.PrePowerPoints = 30
  function _o10084.GetStatGroup(_o11145, _o11146)
    if string.sub(_o11146, 1, 7) == "Element" then
      return "Attunement"
    end
    if string.sub(_o11146, 1, 6) == "Weapon" then
      return "Weapon"
    end
    return "Base"
  end
  function _o10084.GetStatBonus(_o11147, _o11148, _o11149)
    return _o11147:GetStatGroup(_o11149) == "Base" and _o11147:GetRaceBonus(_o11148, _o11149) or 0
  end
  function _o10084.CountSpent(_o11150, _o11151, _o11152)
    local _o11153, _o11154 = 0, false
    for _o11155, _o11156 in _o11150.ProgressionAttributes do
      local _o11157 = _o11151[_o11156.Key] or 0
      _o11153 = _o11153 + math.max(_o11157, 0)
      if _o11156.Group == "Attunements" and _o11157 > 0 then
        if _o11154 or _o11152 and _o11152[_o11156.Key] then
          _o11153 = _o11153 - 1
        else
          _o11154 = true
        end
      end
    end
    return _o11153
  end
  function _o10084.PowerFromSpent(_o11158, _o11159)
    return math.clamp(math.floor((_o11159 - 15) / 15), 0, _o11158.ProgressionMaxPower)
  end
  function _o10084.ApplyShrineOfOrder(_o11160, _o11161, _o11162)
    local _o11163, _o11164, _o11165 = table.clone(_o11161), table.clone(_o11161), {}
    for _o11166, _o11167 in _o11160.ProgressionAttributes do
      if (_o11163[_o11167.Key] or 0) - _o11160:GetStatBonus(_o11162, _o11167.Key) > 0 then
        table.insert(_o11165, _o11167.Key)
      end
    end
    if #_o11165 == 0 then
      return _o11163
    end
    local _o11168 = 0
    for _o11169, _o11170 in _o11165 do
      _o11168 = _o11168 + _o11163[_o11170]
    end
    for _o11171, _o11172 in _o11165 do
      _o11163[_o11172] = _o11168 / #_o11165
    end
    local _o11173, _o11174, _o11175, _o11176, _o11177 = {}, 0, table.clone(_o11163), true, 32
    while _o11176 and _o11177 > 0 do
      _o11177 = _o11177 - 1
      _o11176 = false
      local _o11178 = 0
      for _o11179, _o11180 in _o11165 do
        if _o11160:GetStatGroup(_o11180) ~= "Attunement" and not _o11173[_o11180] and _o11164[_o11180] - _o11163[_o11180] > _o11160.ShrineDropLimit then
          _o11163[_o11180] = _o11164[_o11180] - _o11160.ShrineDropLimit
          _o11178 = _o11178 + (_o11163[_o11180] - _o11175[_o11180])
          _o11173[_o11180] = true
          _o11174 = _o11174 + 1
        end
      end
      local _o11181 = #_o11165 - _o11174
      if _o11181 > 0 and _o11178 ~= 0 then
        for _o11182, _o11183 in _o11165 do
          if not _o11173[_o11183] then
            _o11163[_o11183] = _o11163[_o11183] - _o11178 / _o11181
            if _o11160:GetStatGroup(_o11183) ~= "Attunement" and _o11164[_o11183] - _o11163[_o11183] > _o11160.ShrineDropLimit then
              _o11176 = true
            end
          end
        end
      end
      _o11175 = table.clone(_o11163)
    end
    local _o11184, _o11185 = _o11168, {}
    for _o11186, _o11187 in _o11165 do
      _o11163[_o11187] = math.floor(_o11163[_o11187])
      _o11184 = _o11184 - _o11163[_o11187]
      if not _o11173[_o11187] then
        table.insert(_o11185, _o11187)
      end
    end
    while #_o11185 > 0 and _o11184 >= #_o11185 do
      local _o11188 = false
      for _o11189, _o11190 in _o11185 do
        if _o11163[_o11190] + 1 > _o11160.StatCap then
          _o11188 = true
        end
      end
      if _o11188 then
        break
      end
      for _o11191, _o11192 in _o11185 do
        _o11163[_o11192] = _o11163[_o11192] + 1
      end
      _o11184 = _o11184 - #_o11185
    end
    return _o11163
  end
  function _o10084.GetCreationStats(_o11193, _o11194)
    local _o11195, _o11196 = _o11194["Builder_Race"]:GetSelected(), {}
    for _o11197, _o11198 in _o11193.ProgressionAttributes do
      local _o11199 = _o11198.Key
      local _o11200 = table.find(_o11193.BuilderAttributes, _o11199) and _o11194["Builder_" .. _o11199]
      _o11196[_o11199] = math.max(_o11200 and _o11200:GetValue() or 0, _o11193:GetStatBonus(_o11195, _o11199))
    end
    local _o11201 = _o11193:AsList(_o11194["Builder_Attunement"]:GetSelected())[1]
    if _o11201 and _o11201 ~= "None" and _o11196["Element" .. _o11201] ~= nil then
      _o11196["Element" .. _o11201] = math.max(_o11196["Element" .. _o11201], 10)
    end
    return _o11196, _o11195
  end
  function _o10084.SimulateRoadmap(_o11202, _o11203, _o11204, _o11205)
    local _o11206, _o11207 = _o11202:GetCreationStats(_o11203)
    local _o11208 = {}
    for _o11209, _o11210 in _o11204 do
      local _o11211 = _o11210.Kind or "Stat"
      if _o11211 == "Shrine" then
        _o11206 = _o11202:ApplyShrineOfOrder(_o11206, _o11207)
      elseif _o11211 == "Attunement" and (_o11206[_o11210.Key] or 0) <= 0 then
        _o11206[_o11210.Key], _o11208[_o11210.Key] = 1, true
      elseif _o11211 == "Stat" then
        _o11206[_o11210.Key] = (_o11206[_o11210.Key] or 0) + _o11210.Points
      end
      if _o11205 then
        _o11205(_o11209, _o11210, _o11206)
      end
    end
    return _o11206, _o11207, _o11208
  end
  function _o10084.GetRoadmapTargets(_o11212, _o11213, _o11214)
    local _o11215, _o11216 = {}, {}
    for _o11217, _o11218 in _o11212:ReadRoadmap(_o11213) do
      if _o11218.Power <= _o11214 then
        table.insert(_o11215, _o11218)
      end
    end
    if #_o11215 == 0 then
      return _o11216
    end
    local _o11219, _o11220 = _o11212:SimulateRoadmap(_o11213, _o11215)
    for _o11221, _o11222 in _o11219 do
      _o11216[_o11221] = math.max(_o11222 - _o11212:GetStatBonus(_o11220, _o11221), 0)
    end
    return _o11216
  end
  function _o10084.GetPowerBudget(_o11223, _o11224, _o11225)
    local _o11226 = _o11223.ProgressionPointsPerPower
    if _o11225 == 1 then
      _o11226 = _o11226 + math.max(_o11223.PrePowerPoints - _o11223:CountSpent((_o11223:GetCreationStats(_o11224))), 0)
    end
    local _o11227 = _o11223:ReadRoadmap(_o11224)
    for _o11228, _o11229 in _o11227 do
      if _o11229.Kind == "Shrine" and _o11229.Power == _o11225 then
        local _o11230, _o11231, _o11232 = _o11223:SimulateRoadmap(_o11224, {table.unpack(_o11227, 1, _o11228 - 1)})
        _o11226 = _o11226 + math.max(_o11223:CountSpent(_o11230, _o11232) - _o11223:CountSpent(_o11223:ApplyShrineOfOrder(_o11230, _o11231), _o11232), 0)
      end
    end
    return _o11226
  end
  function _o10084.GetRoadmapCategories(_o11233)
    local _o11234, _o11235 = {}, {}
    for _o11236, _o11237 in _o11233:GetOathNames() do
      table.insert(_o11234, {Key = _o11237, Name = _o11237})
    end
    for _o11238, _o11239 in _o11233.ProgressionAttributes do
      if _o11239.Group == "Attunements" then
        table.insert(_o11235, {Key = _o11239.Key, Name = _o11239.Name})
      end
    end
    return {{Kind = "Stat", Name = "Stats", Points = true, Options = _o11233.ProgressionAttributes}, {Kind = "Attunement", Name = "Attunement", Options = _o11235}, {Kind = "Trial", Name = "Trial", Options = {{Key = "Trial", Name = "Trial of One"}}}, {Kind = "Shrine", Name = "Shrine", Options = {{Key = "Shrine", Name = "Shrine of Order"}}}, {Kind = "Oath", Name = "Oath", Options = _o11234}}
  end
  function _o10084.HasAttunement(_o11240, _o11241, _o11242)
    local _o11243 = string.sub(_o11241, 8)
    return (_o11240:GetAttributeValue(_o11241) or 0) > 0 or _o11242 ~= nil and (_o11242.Attunement == _o11243 or _o11242.AttunementAlt == _o11243)
  end
  function _o10084.IsRoadmapStepDone(_o11244, _o11245, _o11246, _o11247)
    local _o11248 = _o11245.Kind or "Stat"
    if _o11248 == "Shrine" then
      return _o11244:GetBuildEntry().Shrined == true
    end
    if _o11248 == "Oath" then
      return _o11246 ~= nil and table.find(_o11246.Talents or {}, "Oath: " .. _o11245.Key) ~= nil
    end
    if _o11248 == "Trial" then
      return (_o11244:GetBuildEntry().Step or 0) >= _o11244.TrialBuildStep
    end
    if _o11248 == "Attunement" then
      return _o11244:HasAttunement(_o11245.Key, _o11246)
    end
    return (_o11244:GetAttributeValue(_o11245.Key) or 0) >= _o11247
  end
  function _o10084.DescribeRoadmapStep(_o11249, _o11250, _o11251, _o11252, _o11253)
    local _o11254 = _o11250.Kind or "Stat"
    if _o11254 == "Shrine" then
      return _o11251 and "Shrine of Order used" or "Use the Shrine of Order"
    end
    if _o11254 == "Oath" then
      return _o11251 and _o11250.Key .. " oath taken" or "Take the " .. _o11250.Key .. " oath"
    end
    if _o11254 == "Trial" then
      return _o11251 and "Trial of One finished" or "Run the Trial of One"
    end
    if _o11254 == "Attunement" then
      return _o11251 and _o11249:GetAttributeName(_o11250.Key) .. " unlocked" or "Unlock " .. _o11249:GetAttributeName(_o11250.Key) .. ": kill NPCs, trade in, drink the potion"
    end
    return string.format("%s %d / %d", _o11249:GetAttributeName(_o11250.Key), _o11252, _o11253)
  end
  function _o10084.GetRoadmapStatus(_o11255, _o11256, _o11257)
    local _o11258, _o11259, _o11260 = _o11255:GetPlayerData(), {}, {}
    _o11255:SimulateRoadmap(_o11256, _o11257, function(_o11261, _o11262, _o11263)
      local _o11264 = _o11256["Builder_Race"]:GetSelected()
      local _o11265 = (_o11262.Kind or "Stat") == "Stat" and math.max((_o11263[_o11262.Key] or 0) - _o11255:GetStatBonus(_o11264, _o11262.Key), 0) or 0
      _o11259[_o11261] = _o11255:IsRoadmapStepDone(_o11262, _o11258, _o11265)
      _o11260[_o11261] = _o11255:DescribeRoadmapStep(_o11262, _o11259[_o11261], _o11255:GetAttributeValue(_o11262.Key) or 0, _o11265)
    end)
    return {Current = _o11255:GetLevel(), Done = _o11259, Details = _o11260}
  end
  function _o10084.GetTrialStep(_o11266, _o11267)
    local _o11268 = _o11266:ReadRoadmap(_o11267)
    if #_o11268 == 0 then
      return {Power = 1, Kind = "Trial", Key = "Trial", Points = 0}
    end
    for _o11269, _o11270 in _o11268 do
      if _o11270.Kind == "Trial" then
        local _o11271 = _o11266:GetRoadmapStatus(_o11267, _o11268)
        for _o11272 = 1, _o11269 - 1 do
          if not _o11271.Done[_o11272] then
            return _o11270, _o11271.Details[_o11272]
          end
        end
        return _o11270
      end
    end
  end
  _o10084.ShrineOfOrder = {Position = Vector3.new(476, 86, -3242), Cost = 10, MinPower = 8, Deal = "I wish to engage in a deal.", Agree = "I agree.", Confirm = {"Yes", "Confirm", "Accept", "I agree", "Do it"}}
  function _o10084.GetPendingShrine(_o11273, _o11274, _o11275)
    local _o11276, _o11277 = _o11273:ReadRoadmap(_o11274), _o11273:GetPlayerData()
    for _o11278, _o11279 in _o11276 do
      if _o11279.Kind == "Shrine" then
        if _o11279.Power > _o11275 or not _o11277 or _o11273:GetBuildEntry().Shrined then
          return nil
        end
        local _o11280 = _o11273:GetRoadmapStatus(_o11274, _o11276)
        for _o11281 = 1, _o11278 - 1 do
          if not _o11280.Done[_o11281] then
            return nil, _o11280.Details[_o11281]
          end
        end
        if _o11275 < _o11273.ShrineOfOrder.MinPower then
          return nil, "Power " .. _o11273.ShrineOfOrder.MinPower
        end
        if (tonumber(_o11277.ShrinePoints) or 0) < _o11273.ShrineOfOrder.Cost then
          return nil, _o11273.ShrineOfOrder.Cost .. " Knowledge"
        end
        if (_o11277.Oath or "") ~= "" then
          return nil, "no Oath before the Shrine"
        end
        return _o11279
      end
    end
  end
  function _o10084.UseShrineOfOrder(_o11282)
    local _o11283 = _o11282.ShrineOfOrder
    local _o11284, _o11285 = _o11282:WaitForNpc("Shrine of Order", _o11283.Position, 60, 15), _o11282:GetPlayerData()
    local _o11286 = _o11285 and tonumber(_o11285.ShrinePoints) or 0
    if not _o11284 or not _o11282:OpenDialogue(_o11284:FindFirstChild("InteractPrompt"), 10) then
      return false
    end
    _o11282:RunDialogue({_o11283.Deal}, {_o11283.Agree}, 15)
    local _o11287 = os.clock()
    repeat
      task.wait(0.5)
      for _o11288, _o11289 in _o11283.Confirm do
        _o11282:ChooseDialogue(_o11289)
      end
      local _o11290 = _o11282:GetPlayerData()
    until _o11290 and (tonumber(_o11290.ShrinePoints) or 0) < _o11286 or os.clock() - _o11287 > 15
    if _o11282:IsDialogueOpen() then
      _o11282:ExitDialogue()
    end
    local _o11291 = _o11282:GetPlayerData()
    return _o11291 ~= nil and (tonumber(_o11291.ShrinePoints) or 0) < _o11286
  end
  function _o10084.GetRoadmapReminders(_o11292, _o11293, _o11294)
    local _o11295, _o11296 = _o11292:GetPlayerData(), {}
    for _o11297, _o11298 in _o11292:ReadRoadmap(_o11293) do
      local _o11299 = _o11298.Kind or "Stat"
      if _o11299 ~= "Stat" and _o11299 ~= "Trial" and _o11298.Power <= _o11294 and not _o11292:IsRoadmapStepDone(_o11298, _o11295, 0) then
        table.insert(_o11296, {Key = _o11299 .. ":" .. _o11298.Key .. ":" .. _o11298.Power, Text = _o11292:DescribeRoadmapStep(_o11298, false) .. " (planned for Power " .. _o11298.Power .. ")."})
      end
    end
    return _o11296
  end
  function _o10084.PreviewRoadmap(_o11300, _o11301, _o11302, _o11303)
    local _o11304, _o11305 = {}
    for _o11306, _o11307 in _o11302 do
      if _o11307.Power <= _o11303 then
        table.insert(_o11304, _o11307)
        if _o11307.Kind == "Shrine" then
          _o11305 = _o11307.Power
        end
      end
    end
    local _o11308, _o11309, _o11310 = _o11300:SimulateRoadmap(_o11301, _o11304)
    local _o11311 = _o11300:CountSpent(_o11308, _o11310)
    local _o11312 = {{Text = "Summary", Header = true}, {Text = string.format("Points  \194\183  %d / %d", _o11311, _o11300.ProgressionMaxPoints), Detail = string.format("Points spent reach Power %d", _o11300:PowerFromSpent(_o11311))}, {Text = _o11305 and "Shrine of Order used at Power " .. _o11305 or "Shrine of Order not used yet"}}
    for _o11313, _o11314 in {"Attributes", "Weapons", "Attunements"} do
      local _o11315 = {}
      for _o11316, _o11317 in _o11300.ProgressionAttributes do
        if _o11317.Group == _o11314 and (_o11308[_o11317.Key] or 0) > 0 then
          table.insert(_o11315, {Text = string.format("%s  \194\183  %d", _o11317.Name, _o11308[_o11317.Key])})
        end
      end
      if #_o11315 > 0 then
        table.insert(_o11312, {Text = _o11314, Header = true})
        for _o11318, _o11319 in _o11315 do
          table.insert(_o11312, _o11319)
        end
      end
    end
    local _o11320, _o11321 = {}, {}
    for _o11322, _o11323 in _o11300:GetWantedCards(_o11301) do
      local _o11324, _o11325 = _o11300.TalentData.Cards[_o11323], true
      for _o11326, _o11327 in _o11324 and _o11324.Stats or {} do
        if (_o11308[_o11326] or 0) < _o11327 then
          _o11325 = false
        end
      end
      table.insert(_o11325 and _o11320 or _o11321, _o11323)
    end
    table.sort(_o11320)
    table.sort(_o11321)
    if #_o11320 + #_o11321 > 0 then
      table.insert(_o11312, {Text = "Wanted Cards", Header = true})
      table.insert(_o11312, {Text = string.format("Stats reached  \194\183  %d", #_o11320), Status = "Ready", Detail = #_o11320 > 0 and table.concat(_o11300:WrapText(table.concat(_o11320, ", "), 54), "\n") or "None yet"})
      table.insert(_o11312, {Text = string.format("Stats not reached  \194\183  %d", #_o11321), Status = #_o11321 > 0 and "Partial" or "Ready", Detail = #_o11321 > 0 and table.concat(_o11300:WrapText(table.concat(_o11321, ", "), 54), "\n") or "None"})
    end
    return _o11312
  end
  function _o10084.GetPickOrder(_o11328, _o11329, _o11330)
    local _o11331, _o11332 = {}, {}
    local function _o11333(_o11334)
      if _o11334 and not _o11332[_o11334] then
        _o11332[_o11334] = true
        table.insert(_o11331, _o11334)
      end
    end
    for _o11335, _o11336 in _o11328:AsList(_o11329["Priority_Cards"] and _o11329["Priority_Cards"]:GetSelected()) do
      _o11333(_o11336)
    end
    for _o11337, _o11338 in _o11328:GetWantedCards(_o11329) do
      _o11333(_o11338)
    end
    for _o11339, _o11340 in _o11330 and _o11328:AsList(_o11329["Wanted_Mantras"]:GetSelected()) or {} do
      _o11333(_o11340)
    end
    return _o11331
  end
  function _o10084.GetPlannedStats(_o11341, _o11342)
    local _o11343, _o11344 = {}, false
    for _o11345, _o11346 in _o11341.ProgressionAttributes do
      local _o11347, _o11348 = _o11342["Progression_Pre_" .. _o11346.Key], _o11342["Progression_" .. _o11346.Key]
      local _o11349 = math.max(_o11347 and _o11347:GetValue() or 0, _o11348 and _o11348:GetValue() or 0)
      _o11343[_o11346.Key] = _o11349
      _o11344 = _o11344 or _o11349 > 0
    end
    return _o11343, _o11344
  end
  function _o10084.IsCardObtainable(_o11350, _o11351, _o11352, _o11353, _o11354)
    local _o11355 = _o11350.TalentData.Cards[_o11351]
    _o11354 = _o11354 or {}
    if not _o11355 or _o11354[_o11351] then
      return _o11355 ~= nil
    end
    _o11354[_o11351] = true
    for _o11356, _o11357 in _o11355.Stats or {} do
      if _o11357 > (_o11352[_o11356] or 0) then
        return false
      end
    end
    for _o11358, _o11359 in _o11355.Talents or {} do
      if not _o11350:IsCardObtainable(_o11359, _o11352, _o11353, _o11354) then
        return false
      end
    end
    if not table.find(_o11353, _o11351) then
      for _o11360, _o11361 in _o11355.Exclusive or {} do
        if table.find(_o11353, _o11361) then
          return false
        end
      end
    end
    return true
  end
  function _o10084.IsMantraObtainable(_o11362, _o11363, _o11364)
    for _o11365, _o11366 in _o11362.TalentData.Mantras[_o11363] and _o11362.TalentData.Mantras[_o11363].Stats or {} do
      if _o11366 > (_o11364[_o11365] or 0) then
        return false
      end
    end
    return true
  end
  function _o10084.SetDropdownChoices(_o11367, _o11368, _o11369)
    local _o11370, _o11371, _o11372, _o11373 = _o11367:AsList(_o11368:GetSelected()), _o11368:GetOptions(), {}, false
    for _o11374, _o11375 in _o11370 do
      if not table.find(_o11369, _o11375) then
        table.insert(_o11369, _o11375)
      end
    end
    table.sort(_o11369)
    for _o11376, _o11377 in _o11369 do
      _o11372[_o11377] = true
      if _o11371[_o11377] == nil then
        _o11373 = true
      end
    end
    for _o11378 in _o11371 do
      if not _o11372[_o11378] then
        _o11373 = true
      end
    end
    if not _o11373 then
      return
    end
    _o11367.WritingCards = true
    pcall(_o11368.ReplaceOptions, _o11368, _o11369)
    pcall(_o11368.UpdateSelection, _o11368, _o11370)
    _o11367.WritingCards = false
  end
  function _o10084.RefreshObtainable(_o11379, _o11380)
    local _o11381 = _o11380["Only_Obtainable"]
    if not _o11381 or not _o11380["Burn_Mantras"] or not _o11380["Priority_Cards"] then
      return
    end
    local _o11382, _o11383 = _o11379:GetPlannedStats(_o11380)
    local _o11384, _o11385 = _o11381.State and _o11383, _o11379:GetWantedCards(_o11380)
    local _o11386 = tostring(_o11384) .. "|" .. Services.HttpService:JSONEncode(_o11382) .. "|" .. table.concat(_o11385, ",")
    if _o11386 == _o11379.ObtainablePrint then
      return
    end
    _o11379.ObtainablePrint = _o11386
    local _o11387 = {}
    for _o11388 in _o11379.TalentData.Cards do
      if not _o11384 or _o11379:IsCardObtainable(_o11388, _o11382, _o11385) then
        _o11387[_o11388] = true
      end
    end
    for _o11389, _o11390 in _o11379.CardRarities do
      local _o11391 = {}
      for _o11392, _o11393 in _o11379:GetCardNames(_o11390) do
        if _o11387[_o11393] then
          table.insert(_o11391, _o11393)
        end
      end
      _o11379:SetDropdownChoices(_o11380["Wanted_" .. _o11390 .. "_Cards"], _o11391)
    end
    local _o11394, _o11395 = {}, {}
    for _o11396, _o11397 in _o11379:GetCardNames() do
      if _o11387[_o11397] and not _o11397:match("^Oath: ") then
        table.insert(_o11394, _o11397)
      end
    end
    for _o11398, _o11399 in _o11379:GetMantraNames() do
      if not _o11384 or _o11379:IsMantraObtainable(_o11399, _o11382) then
        table.insert(_o11395, _o11399)
      end
    end
    local _o11400 = {}
    for _o11401, _o11402 in _o11385 do
      if not _o11402:match("^Oath: ") then
        table.insert(_o11400, _o11402)
      end
    end
    _o11379:SetDropdownChoices(_o11380["Progression_Burn_Cards"], _o11394)
    _o11379:SetDropdownChoices(_o11380["Wanted_Mantras"], table.clone(_o11395))
    _o11379:SetDropdownChoices(_o11380["Burn_Mantras"], _o11395)
    _o11379:SetDropdownChoices(_o11380["Priority_Cards"], _o11400)
  end
  function _o10084.QueueObtainableRefresh(_o11403, _o11404)
    _o11403.ObtainableToken = (_o11403.ObtainableToken or 0) + 1
    local _o11405 = _o11403.ObtainableToken
    task.delay(0.34999999999999998, function()
      if _o11405 == _o11403.ObtainableToken then
        _o11403:RefreshObtainable(_o11404)
      end
    end)
  end
  function _o10084.BuildRoadmapInput(_o11406, _o11407)
    local _o11408, _o11409 = _o11406:GetCreationStats(_o11407)
    local _o11410, _o11411, _o11412, _o11413, _o11414, _o11415 = _o11406:AsList(_o11407["Priority_Cards"]:GetSelected()), {}, {}, false, true, {}
    for _o11416, _o11417 in _o11406.ProgressionAttributes do
      local _o11418 = _o11417.Key
      _o11411[_o11418] = _o11407["Progression_Pre_" .. _o11418]:GetValue()
      _o11412[_o11418] = _o11407["Progression_" .. _o11418]:GetValue()
      _o11413 = _o11413 or _o11411[_o11418] > 0
      if table.find(_o11406.BuilderAttributes, _o11418) and _o11407["Builder_" .. _o11418]:GetValue() > _o11406:GetStatBonus(_o11409, _o11418) then
        _o11414 = false
      end
    end
    local function _o11419(_o11420, _o11421, _o11422)
      local _o11423 = false
      for _o11424, _o11425 in _o11421 or {} do
        _o11423 = _o11423 or _o11425 > (_o11408[_o11424] or 0)
      end
      if _o11423 then
        table.insert(_o11415, {Name = _o11420, Stats = _o11421, Weight = _o11422})
      end
    end
    for _o11426, _o11427 in _o11406:GetWantedCards(_o11407) do
      local _o11428 = _o11406.TalentData.Cards[_o11427]
      _o11419(_o11427, _o11428 and _o11428.Stats, table.find(_o11410, _o11427) and 3 or 1)
    end
    for _o11429, _o11430 in _o11406:AsList(_o11407["Wanted_Mantras"]:GetSelected()) do
      _o11419(_o11430, _o11406.TalentData.Mantras[_o11430] and _o11406.TalentData.Mantras[_o11430].Stats, 1)
    end
    local _o11431 = _o11406:AsList(_o11407["Progression_Oath"]:GetSelected())[1]
    for _o11432, _o11433 in _o11406:ReadRoadmap(_o11407) do
      if not _o11431 and _o11433.Kind == "Oath" then
        _o11431 = _o11433.Key
      end
    end
    local _o11434 = _o11431 and _o11406.TalentData.Cards["Oath: " .. _o11431]
    return {Race = _o11409, Start = _o11408, Pre = _o11413 and _o11411 or nil, Post = _o11412, Milestones = _o11415, Oath = _o11434 and {Name = _o11431, Power = math.clamp(_o11434.Power or 1, 1, _o11406.ProgressionMaxPower)} or nil, MaxPower = _o11406.ProgressionMaxPower, CreationPoints = _o11414 and _o11406.BuilderAttributePoints or 0, Trial = true}
  end
  function _o10084.GenerateRoadmap(_o11435, _o11436)
    local _o11437, _o11438, _o11439, _o11440, _o11441, _o11442, _o11443, _o11444, _o11445, _o11446, _o11447, _o11448, _o11449, _o11450 = {}, {}, table.clone(_o11436.Start), {}, {}, {}, {}, {}, {}, {}, {}, 1, 0
    local _o11451 = _o11436.Pre and "Pre" or "Post"
    for _o11452, _o11453 in _o11435.ProgressionAttributes do
      table.insert(_o11437, _o11453.Key)
      if _o11453.Group == "Attunements" and (_o11439[_o11453.Key] or 0) > 0 then
        _o11442[_o11453.Key] = true
      end
    end
    for _o11454, _o11455 in _o11435.BuilderAttributes do
      _o11438[_o11455] = true
    end
    local function _o11456(_o11457)
      for _o11458, _o11459 in _o11457.Stats do
        if (_o11439[_o11458] or 0) < _o11459 then
          return true
        end
      end
      return false
    end
    local function _o11460(_o11461, _o11462)
      for _o11463, _o11464 in _o11461.Stats do
        if _o11464 > math.max(_o11462[_o11463] or 0, _o11436.Start[_o11463] or 0) then
          return false
        end
      end
      return true
    end
    local function _o11465()
      for _o11466, _o11467 in _o11436.Milestones do
        if not _o11440[_o11466] and not _o11456(_o11467) then
          _o11440[_o11466] = true
        end
      end
    end
    local function _o11468(_o11469, _o11470)
      local _o11471, _o11472, _o11473
      for _o11474, _o11475 in _o11436.Milestones do
        if not _o11440[_o11474] and _o11460(_o11475, _o11469) then
          local _o11476, _o11477 = 0, true
          for _o11478, _o11479 in _o11475.Stats do
            local _o11480 = math.max(_o11479 - (_o11439[_o11478] or 0), 0)
            if _o11480 > 0 and _o11470 and not _o11470[_o11478] then
              _o11477 = false
            end
            _o11476 = _o11476 + _o11480
          end
          if _o11477 and _o11476 > 0 then
            local _o11481 = 0
            for _o11482, _o11483 in _o11436.Milestones do
              if not _o11440[_o11482] and _o11460(_o11483, _o11469) then
                local _o11484 = true
                for _o11485, _o11486 in _o11483.Stats do
                  if _o11486 > math.max(_o11439[_o11485] or 0, _o11475.Stats[_o11485] or 0) then
                    _o11484 = false
                    break
                  end
                end
                if _o11484 then
                  _o11481 = _o11481 + _o11483.Weight
                end
              end
            end
            local _o11487 = _o11476 / math.max(_o11481, 1)
            if not _o11472 or _o11487 < _o11472 or _o11487 == _o11472 and _o11476 < _o11473 then
              _o11471, _o11472, _o11473 = _o11475, _o11487, _o11476
            end
          end
        end
      end
      local _o11488, _o11489
      if _o11471 then
        for _o11490, _o11491 in _o11437 do
          local _o11492 = (_o11471.Stats[_o11491] or 0) - (_o11439[_o11491] or 0)
          if _o11492 > 0 and (not _o11489 or _o11492 > _o11489) then
            _o11488, _o11489 = _o11491, _o11492
          end
        end
        return _o11488
      end
      for _o11493, _o11494 in _o11437 do
        local _o11495 = (_o11469[_o11494] or 0) - (_o11439[_o11494] or 0)
        if _o11495 > 0 and (not _o11470 or _o11470[_o11494]) and (not _o11489 or _o11495 > _o11489) then
          _o11488, _o11489 = _o11494, _o11495
        end
      end
      return _o11488
    end
    local function _o11496()
      return math.clamp(math.max(_o11435:PowerFromSpent(_o11435:CountSpent(_o11439, _o11446)), _o11448), 1, _o11436.MaxPower)
    end
    local function _o11497(_o11498)
      local _o11499, _o11500 = _o11496(), _o11451 .. ":" .. _o11498
      _o11448 = _o11499
      if _o11435:GetStatGroup(_o11498) == "Attunement" and not _o11442[_o11498] then
        _o11442[_o11498], _o11446[_o11498], _o11439[_o11498] = true, true, 1
        _o11443[_o11499] = _o11443[_o11499] or {}
        table.insert(_o11443[_o11499], _o11498)
        return
      end
      _o11444[_o11499] = _o11444[_o11499] or {}
      _o11445[_o11499] = _o11445[_o11499] or {}
      if not _o11444[_o11499][_o11500] then
        _o11444[_o11499][_o11500] = 0
        table.insert(_o11445[_o11499], {Key = _o11498, Phase = _o11451, Slot = _o11500})
      end
      do
        local _o11501 = _o11444[_o11499]
        _o11501[_o11500] = _o11501[_o11500] + 1
      end
      _o11439[_o11498] = (_o11439[_o11498] or 0) + 1
      _o11449 = _o11449 + 1
      if _o11449 % 40 == 0 then
        task.wait()
      end
    end
    local _o11502 = _o11436.Pre or _o11436.Post
    _o11465()
    for _o11503 = 1, _o11436.CreationPoints do
      local _o11504 = _o11468(_o11502, _o11438)
      if not _o11504 then
        break
      end
      _o11439[_o11504] = (_o11439[_o11504] or 0) + 1
      _o11441[_o11504] = _o11439[_o11504]
      _o11465()
    end
    if _o11436.Pre then
      local _o11505 = table.clone(_o11436.Pre)
      for _o11506, _o11507 in _o11437 do
        if _o11505[_o11507] == 1 and _o11435:GetStatGroup(_o11507) == "Attunement" and not _o11442[_o11507] then
          _o11505[_o11507] = 0
          table.insert(_o11447, _o11507)
        end
      end
      while true do
        local _o11508 = _o11468(_o11505)
        if not _o11508 then
          break
        end
        _o11497(_o11508)
        _o11465()
      end
      _o11450 = _o11496()
      _o11448 = _o11450
      for _o11509, _o11510 in _o11447 do
        _o11442[_o11510], _o11446[_o11510], _o11439[_o11510] = true, true, 1
      end
      _o11439 = _o11435:ApplyShrineOfOrder(_o11439, _o11436.Race)
      _o11451 = "Post"
      _o11465()
    end
    while true do
      local _o11511 = _o11468(_o11436.Post)
      if not _o11511 then
        break
      end
      _o11497(_o11511)
      _o11465()
    end
    local _o11512 = {}
    for _o11513 = 1, _o11436.MaxPower do
      if _o11513 == 1 and _o11436.Trial then
        table.insert(_o11512, {Power = _o11513, Kind = "Trial", Key = "Trial", Points = 0})
      end
      for _o11514, _o11515 in _o11443[_o11513] or {} do
        table.insert(_o11512, {Power = _o11513, Kind = "Attunement", Key = _o11515, Points = 0})
      end
      for _o11516, _o11517 in {"Pre", "Shrine", "Post"} do
        if _o11517 == "Shrine" then
          if _o11450 == _o11513 then
            for _o11518, _o11519 in _o11447 do
              table.insert(_o11512, {Power = _o11513, Kind = "Attunement", Key = _o11519, Points = 0})
            end
            table.insert(_o11512, {Power = _o11513, Kind = "Shrine", Key = "Shrine", Points = 0})
          end
        else
          for _o11520, _o11521 in _o11445[_o11513] or {} do
            if _o11521.Phase == _o11517 then
              table.insert(_o11512, {Power = _o11513, Kind = "Stat", Key = _o11521.Key, Points = _o11444[_o11513][_o11521.Slot]})
            end
          end
        end
      end
      if _o11436.Oath and math.max(_o11436.Oath.Power, _o11450 or 0) == _o11513 then
        table.insert(_o11512, {Power = _o11513, Kind = "Oath", Key = _o11436.Oath.Name, Points = 0})
      end
    end
    local _o11522 = {}
    for _o11523, _o11524 in _o11436.Milestones do
      if not _o11440[_o11523] then
        table.insert(_o11522, _o11524.Name)
      end
    end
    local _o11525 = _o11435:CountSpent(_o11439, _o11446)
    return _o11512, _o11441, {Spent = _o11449, LastPower = _o11448, Final = _o11525, Overflow = math.max(_o11525 - _o11435.ProgressionMaxPoints, 0), ShrinePower = _o11450, Missed = _o11522, Stats = _o11439}
  end
  function _o10084.DescribeExtras(_o11526, _o11527)
    local _o11528, _o11529 = pcall(Services.HttpService.JSONDecode, Services.HttpService, _o11527 or "")
    local _o11530 = {}
    if not _o11528 or typeof(_o11529) ~= "table" then
      return _o11530
    end
    local function _o11531(_o11532, _o11533)
      if #_o11533 > 0 then
        table.insert(_o11530, {Text = _o11532, Header = true})
        for _o11534, _o11535 in _o11533 do
          table.insert(_o11530, _o11535)
        end
      end
    end
    local _o11536 = {}
    for _o11537, _o11538 in {{"Origin", _o11529.Origin}, {"Oath", _o11529.Oath}, {"Murmur", _o11529.Murmur}, {"Bell", _o11529.Bell}, {"Outfit", _o11529.Outfit}} do
      if _o11538[2] and _o11538[2] ~= "" and _o11538[2] ~= "None" then
        table.insert(_o11536, {Text = _o11538[1] .. ":  " .. _o11538[2]})
      end
    end
    _o11531("Build", _o11536)
    local _o11539 = {}
    if _o11529.Weapon and _o11529.Weapon ~= "" then
      local _o11540 = {}
      if _o11529.Enchant and _o11529.Enchant ~= "" then
        table.insert(_o11540, "Enchant: " .. _o11529.Enchant)
      end
      if _o11529.Stars and _o11529.Stars > 0 then
        table.insert(_o11540, string.format("%d stars%s", _o11529.Stars, _o11529.StarMod and _o11529.StarMod ~= "" and " (" .. _o11529.StarMod .. ")" or ""))
      end
      table.insert(_o11539, {Text = _o11529.Weapon, Detail = #_o11540 > 0 and table.concat(_o11540, "\n") or nil})
    end
    _o11531("Weapon", _o11539)
    local _o11541 = {}
    for _o11542, _o11543 in {"Head", "Face", "Ears", "Arms", "Legs", "Torso", "Rings", "Ring"} do
      local _o11544 = _o11529.Equipment and _o11529.Equipment[_o11543]
      if _o11544 and _o11544.Name and _o11544.Name ~= "" then
        local _o11545 = {}
        for _o11546, _o11547 in _o11544.Pips or {} do
          table.insert(_o11545, _o11547)
        end
        table.insert(_o11541, {Text = _o11543 .. ":  " .. _o11544.Name, Detail = #_o11545 > 0 and table.concat(_o11545, "\n") or nil})
      end
    end
    _o11531("Equipment", _o11541)
    return _o11530
  end
  function _o10084.GetMantraNames(_o11548)
    local _o11549 = {}
    for _o11550 in _o11548.TalentData.Mantras do
      table.insert(_o11549, _o11550)
    end
    table.sort(_o11549)
    return _o11549
  end
  function _o10084.RaiseTargets(_o11551, _o11552, _o11553)
    for _o11554, _o11555 in _o11553 do
      local _o11556, _o11557 = _o11552["Progression_" .. _o11554], _o11552["Progression_Pre_" .. _o11554]
      if _o11556 and _o11556:GetValue() < _o11555 and (not _o11557 or _o11557:GetValue() < _o11555) then
        _o11556:UpdateValue(_o11555)
      end
    end
  end
  function _o10084.GetOathNames(_o11558)
    local _o11559 = {}
    for _o11560 in _o11558.TalentData.Cards do
      local _o11561 = _o11560:match("^Oath: (.+)$")
      if _o11561 then
        table.insert(_o11559, _o11561)
      end
    end
    table.sort(_o11559)
    return _o11559
  end
  function _o10084.BurnCard(_o11562, _o11563)
    local _o11564 = _o11562:GetRequest("BurnCard")
    return _o11564 ~= nil and pcall(_o11564.InvokeServer, _o11564, _o11563, true)
  end
  function _o10084.FreezeCard(_o11565, _o11566)
    local _o11567 = _o11565:GetRequest("FreezeCard")
    return _o11567 ~= nil and pcall(_o11567.InvokeServer, _o11567, _o11566)
  end
  function _o10084.ChooseCard(_o11568, _o11569, _o11570)
    local _o11571 = _o11568:GetRequest("TalentChoice")
    return _o11571 ~= nil and pcall(_o11571.InvokeServer, _o11571, _o11569, _o11570)
  end
  function _o10084.CanBurnCard(_o11572, _o11573)
    return not _o11573.Mystery and (_o11573.Type == "Talent" or _o11573.Type == "Mantra" or _o11573.Name == "Oath: Oathless")
  end
  _o10084.CardStatusOrder = {Ready = 1, Partial = 2, Blocked = 3, Owned = 4}
  function _o10084.WrapText(_o11574, _o11575, _o11576)
    local _o11577, _o11578 = {}, ""
    for _o11579 in string.gmatch(_o11575, "%S+") do
      if _o11578 ~= "" and #_o11578 + 1 + #_o11579 > _o11576 then
        table.insert(_o11577, _o11578)
        _o11578 = _o11579
      else
        _o11578 = _o11578 == "" and _o11579 or _o11578 .. " " .. _o11579
      end
    end
    if _o11578 ~= "" then
      table.insert(_o11577, _o11578)
    end
    return _o11577
  end
  _o10084.CardGroupOrder = {"Common", "Rare", "Advanced", "Oath", "Other"}
  function _o10084.GroupCards(_o11580, _o11581)
    local _o11582, _o11583 = {}, {}
    for _o11584, _o11585 in _o11581 do
      local _o11586 = _o11580.TalentData.Cards[_o11585.Text]
      local _o11587 = _o11586 and table.find(_o11580.CardGroupOrder, _o11586.Rarity) and _o11586.Rarity or "Other"
      _o11582[_o11587] = _o11582[_o11587] or {}
      table.insert(_o11582[_o11587], _o11585)
    end
    for _o11588, _o11589 in _o11580.CardGroupOrder do
      if _o11582[_o11589] then
        table.insert(_o11583, {Text = string.format("%s  \194\183  %d", _o11589, #_o11582[_o11589]), Header = true})
        for _o11590, _o11591 in _o11582[_o11589] do
          table.insert(_o11583, _o11591)
        end
      end
    end
    return _o11583
  end
  function _o10084.DescribeCardPlan(_o11592, _o11593, _o11594)
    local _o11595 = _o11592:GetPlayerData()
    local _o11596, _o11597, _o11598, _o11599 = _o11595 and _o11595.Talents or {}, _o11594["Builder_Race"] and _o11594["Builder_Race"]:GetSelected(), {}, {}
    for _o11600, _o11601 in _o11592.ProgressionAttributes do
      _o11598[_o11601.Key] = _o11601.Name
    end
    for _o11602, _o11603 in _o11593 do
      local _o11604, _o11605, _o11606, _o11607 = _o11592.TalentData.Cards[_o11603], {}, false, false
      for _o11608, _o11609 in _o11604 and _o11604.Stats or {} do
        local _o11610, _o11611, _o11612 = (_o11592:GetAttributeValue(_o11608) or 0) + _o11592:GetRaceBonus(_o11597, _o11608), _o11594["Progression_Pre_" .. _o11608], _o11594["Progression_" .. _o11608]
        local _o11613 = math.max(_o11611 and _o11611:GetValue() or 0, _o11612 and _o11612:GetValue() or 0)
        if _o11610 >= _o11609 then
          table.insert(_o11605, string.format("\226\156\147  %s %d / %d", _o11598[_o11608] or _o11608, _o11610, _o11609))
        elseif _o11613 >= _o11609 then
          _o11606 = true
          table.insert(_o11605, string.format("\226\128\162  %s %d / %d", _o11598[_o11608] or _o11608, _o11610, _o11609))
        else
          _o11607 = true
          table.insert(_o11605, string.format("\226\156\149  %s %d / %d, the build only plans %d", _o11598[_o11608] or _o11608, _o11610, _o11609, _o11613))
        end
      end
      for _o11614, _o11615 in _o11604 and _o11604.Talents or {} do
        if table.find(_o11596, _o11615) then
          table.insert(_o11605, "\226\156\147  " .. _o11615)
        elseif table.find(_o11593, _o11615) then
          _o11606 = true
          table.insert(_o11605, "\226\128\162  " .. _o11615 .. " first")
        else
          _o11607 = true
          table.insert(_o11605, "\226\156\149  " .. _o11615 .. " isn't in the build")
        end
      end
      if _o11604 and _o11604.Power then
        local _o11616 = _o11592:GetLevel()
        if _o11616 >= _o11604.Power then
          table.insert(_o11605, string.format("\226\156\147  Power %d / %d", _o11616, _o11604.Power))
        else
          _o11606 = true
          table.insert(_o11605, string.format("\226\128\162  Power %d / %d", _o11616, _o11604.Power))
        end
      end
      for _o11617, _o11618 in _o11604 and _o11604.Notes or {} do
        _o11606 = true
        for _o11619, _o11620 in _o11592:WrapText(_o11618, 54) do
          table.insert(_o11605, (_o11619 == 1 and "\226\128\162  " or "    ") .. _o11620)
        end
      end
      for _o11621, _o11622 in _o11604 and _o11604.Exclusive or {} do
        if table.find(_o11596, _o11622) then
          _o11607 = true
          table.insert(_o11605, "\226\156\149  Can't be taken with " .. _o11622)
        end
      end
      local _o11623 = table.find(_o11596, _o11603) and "Owned" or _o11607 and "Blocked" or _o11606 and "Partial" or "Ready"
      if #_o11605 == 0 then
        table.insert(_o11605, "No requirements.")
      end
      table.insert(_o11599, {Text = _o11603, Status = _o11623, Detail = table.concat(_o11605, "\n")})
    end
    table.sort(_o11599, function(_o11624, _o11625)
      if _o11624.Status ~= _o11625.Status then
        return _o11592.CardStatusOrder[_o11624.Status] < _o11592.CardStatusOrder[_o11625.Status]
      end
      return _o11624.Text < _o11625.Text
    end)
    return _o11592:GroupCards(_o11599)
  end
  function _o10084.FindExclusive(_o11626, _o11627)
    for _o11628, _o11629 in _o11627 do
      for _o11630, _o11631 in _o11626.TalentData.Cards[_o11629] and _o11626.TalentData.Cards[_o11629].Exclusive or {} do
        if table.find(_o11627, _o11631) then
          return _o11629, _o11631
        end
      end
    end
    return nil
  end
  function _o10084.ResolveCards(_o11632, _o11633)
    local _o11634, _o11635, _o11636 = {}, {}, {}
    local function _o11637(_o11638)
      local _o11639 = _o11632.TalentData.Cards[_o11638]
      if _o11636[_o11638] or not _o11639 then
        return
      end
      _o11636[_o11638] = true
      for _o11640, _o11641 in _o11639.Talents or {} do
        _o11637(_o11641)
      end
      for _o11642, _o11643 in _o11639.Stats or {} do
        _o11635[_o11642] = math.max(_o11635[_o11642] or 0, _o11643)
      end
      table.insert(_o11634, _o11638)
    end
    for _o11644, _o11645 in _o11633 do
      _o11637(_o11645)
    end
    return _o11634, _o11635
  end
  function _o10084.RequireInfo(_o11646, _o11647)
    local _o11648 = Services.ReplicatedStorage:FindFirstChild("Info")
    local _o11649 = _o11648 and _o11648:FindFirstChild(_o11647)
    local _o11650, _o11651 = pcall(require, _o11649)
    return _o11650 and _o11651 or nil
  end
  function _o10084.GetCreatorData(_o11652)
    local _o11653 = _o11652:RequireInfo("DataReplication")
    return _o11653 and _o11653.GetData()
  end
  function _o10084.PickUnlocked(_o11654, _o11655, _o11656, _o11657, _o11658)
    local _o11659 = table.clone(_o11656)
    for _o11660 = #_o11659, 2, -1 do
      local _o11661 = math.random(_o11660)
      _o11659[_o11660], _o11659[_o11661] = _o11659[_o11661], _o11659[_o11660]
    end
    local function _o11662(_o11663)
      local _o11664 = (_o11654:GetCreatorData() or {})[_o11657]
      return _o11664 == _o11663 or type(_o11664) == "table" and table.find(_o11664, _o11663) ~= nil
    end
    for _o11665, _o11666 in _o11659 do
      if _o11662(_o11666) then
        return _o11666
      end
      if _o11658 then
        _o11655:InvokeServer(_o11658)
      end
      _o11655:InvokeServer(_o11666)
      local _o11667 = os.clock()
      repeat
        if _o11662(_o11666) then
          return _o11666
        end
        task.wait(0.10000000000000001)
      until os.clock() - _o11667 > 1
    end
    return nil
  end
  function _o10084.GetRaceNames(_o11668)
    local _o11669, _o11670 = _o11668:RequireInfo("RaceData"), {}
    for _o11671 in _o11669 and _o11669.Races or {} do
      table.insert(_o11670, _o11671)
    end
    table.sort(_o11670)
    return _o11670
  end
  function _o10084.GetRaceBonus(_o11672, _o11673, _o11674)
    local _o11675 = _o11672:RequireInfo("RaceData")
    local _o11676 = typeof(_o11673) == "string" and _o11675 and _o11675.Bonuses[_o11673]
    return _o11676 and _o11676[_o11674] or 0
  end
  function _o10084.GetFlawNames(_o11677, _o11678)
    local _o11679, _o11680 = _o11677:RequireInfo("FlawData"), {}
    for _o11681, _o11682 in _o11679 and _o11679[_o11678] or {} do
      if not _o11682.Disabled and _o11682.Points > 0 then
        table.insert(_o11680, _o11681)
      end
    end
    table.sort(_o11680)
    return _o11680
  end
  function _o10084.GetLockedFlaws(_o11683, _o11684, _o11685, _o11686)
    local _o11687, _o11688, _o11689 = _o11683:RequireInfo("FlawData"), _o11686 and _o11686.AccountUnlocks or {}, {}
    for _o11690, _o11691 in _o11685 do
      local _o11692 = _o11687 and _o11687[_o11684][_o11691]
      if _o11692 and _o11692.Unlock and not _o11688[_o11692.Unlock] then
        table.insert(_o11689, _o11691)
      end
    end
    return _o11689
  end
  function _o10084.GetBoonLimit(_o11693, _o11694)
    local _o11695, _o11696 = _o11693:RequireInfo("FlawData"), 0
    for _o11697, _o11698 in _o11693:AsList(_o11694) do
      local _o11699 = _o11695 and _o11695.Flaws[_o11698]
      _o11696 = _o11696 + (_o11699 and _o11699.Points or 1)
    end
    return math.min(_o11696, _o11693.BuilderMaxBoons)
  end
  function _o10084.GetSpawnOptions(_o11700)
    local _o11701, _o11702 = _o11700:RequireInfo("OriginData"), {}
    for _o11703, _o11704 in _o11701 and _o11701.origins or {} do
      for _o11705, _o11706 in _o11704.spawns do
        table.insert(_o11702, _o11700.BuilderSpawnNames[_o11706] or _o11706)
      end
    end
    table.sort(_o11702)
    return _o11702
  end
  function _o10084.GetSpawnKey(_o11707, _o11708)
    for _o11709, _o11710 in _o11707.BuilderSpawnNames do
      if _o11710 == _o11708 then
        return _o11709
      end
    end
    return _o11708
  end
  function _o10084.GetNamePool(_o11711, _o11712)
    local _o11713, _o11714, _o11715, _o11716 = _o11711:RequireInfo("NameGenerator"), _o11711:GetCreatorData(), {}, {}
    if not _o11713 or not _o11714 then
      return _o11716
    end
    for _o11717, _o11718 in {"Male", "Female", "Neutral"} do
      for _o11719, _o11720 in _o11713:GetPool(_o11712, {race = _o11714.Race, gender = _o11718}) or {} do
        if not _o11715[_o11720] then
          _o11715[_o11720] = true
          table.insert(_o11716, _o11720)
        end
      end
    end
    table.sort(_o11716)
    return _o11716
  end
  function _o10084.GetBuildFolder(_o11721)
    local _o11722 = Utility:DataPath("Builds")
    if not isfolder(_o11722) then
      makefolder(_o11722)
    end
    return _o11722
  end
  function _o10084.ListBuilds(_o11723)
    local _o11724 = {}
    for _o11725, _o11726 in listfiles(_o11723:GetBuildFolder()) do
      local _o11727 = _o11726:match("([^/\\]+)%.json$")
      if _o11727 then
        table.insert(_o11724, _o11727)
      end
    end
    table.sort(_o11724)
    return _o11724
  end
  function _o10084.ReadBuild(_o11728, _o11729)
    local _o11730 = _o11728:GetBuildFolder() .. "/" .. _o11729 .. ".json"
    local _o11731, _o11732 = pcall(function()
      return Services.HttpService:JSONDecode(readfile(_o11730))
    end)
    if _o11731 and typeof(_o11732) == "table" and _o11732.Progression_Cards then
      for _o11733, _o11734 in _o11728:SplitCards(_o11728:AsList(_o11732.Progression_Cards)) do
        _o11732[_o11733] = _o11732[_o11733] or _o11734
      end
    end
    return _o11731 and typeof(_o11732) == "table" and _o11732 or nil
  end
  function _o10084.WriteBuild(_o11735, _o11736, _o11737)
    writefile(_o11735:GetBuildFolder() .. "/" .. _o11736 .. ".json", Services.HttpService:JSONEncode(_o11737))
  end
  function _o10084.DeleteBuild(_o11738, _o11739)
    local _o11740 = _o11738:GetBuildFolder() .. "/" .. _o11739 .. ".json"
    if isfile(_o11740) then
      delfile(_o11740)
    end
  end
  function _o10084.AsList(_o11741, _o11742)
    if typeof(_o11742) == "table" then
      local _o11743 = {}
      for _o11744, _o11745 in _o11742 do
        if typeof(_o11744) == "number" then
          table.insert(_o11743, _o11745)
        elseif _o11745 == true then
          table.insert(_o11743, _o11744)
        end
      end
      return _o11743
    end
    return typeof(_o11742) == "string" and {_o11742} or {}
  end
  function _o10084.ReadComponent(_o11746, _o11747)
    if _o11747.GetOptions then
      return _o11747:GetSelected()
    end
    if _o11747.GetSteps then
      return _o11747:GetSteps()
    end
    if _o11747.GetInput then
      return _o11747:GetInput()
    end
    if _o11747.GetValue then
      return _o11747:GetValue()
    end
    return _o11747.State
  end
  _o10084.BuildSteps = {"Creating Character", "Teleporting To Trial Of One", "Spending Full Trainings", "Running Trial Of One", "Teleporting To Eastern Luminant", "Travelling To Starswept Valley"}
  _o10084.BuildArea = "The Starswept Valley"
  _o10084.BuildAreaPosition = Vector3.new(-5600, 40, -400)
  _o10084.BuildArrivalRange = 900
  _o10084.BuildHealthWeight = 0.5
  _o10084.BuildFlightStep = 100
  _o10084.BuildBurrowDepth = 12
  _o10084.BuildCoverSteps = 3
  _o10084.BuildGroundClimb = 60
  _o10084.BuildNearRange = 250
  _o10084.BuildSightRange = 700
  _o10084.BuildRoamRange = 1600
  _o10084.BuildFarmTimeout = 300
  _o10084.BuildPanicHealth = 0.5
  _o10084.BuildRecoverHealth = 0.80000000000000004
  _o10084.BuildRecoverTimeout = 90
  _o10084.BuildHopSightings = 4
  _o10084.BuildIdleHop = 120
  _o10084.BuildSightingWindow = 300
  _o10084.CathedralArea = "Cathedral of the Interstice"
  _o10084.TrialArea = "Trial of One"
  _o10084.CathedralSafeHeight = 80
  _o10084.BuildTrainingSettle = 4
  _o10084.BuildTrainingCooldown = 90
  _o10084.BuildStuckTimeout = 30
  _o10084.BuildCombatTimeout = 120
  _o10084.BuildParryRange = 60
  _o10084.BuildFallMargin = 60
  _o10084.BuildSkipTime = 120
  _o10084.BuildFarmMobs = {"Megalodaunt", "Megalodaunt_Alpha", "Crocco", "Legion", "Hive", "Bandit", "Soldier_Etrean", "Brainsucker", "StoneKnight"}
  _o10084.BuildFarmPower = {StoneKnight = 10, Crocco = 18}
  _o10084.BuildPatrolPoints = {Vector3.new(-6280, 20, 250), Vector3.new(-4930, 26, -147), Vector3.new(-4819, 0, -942), Vector3.new(-5333, 416, -897), Vector3.new(-5877, 42, -2156)}
  _o10084.TrialBuildStep = 4
  _o10084.AutomationFlags = {Enable_Noclip = true, Enable_Fall_Damage_Change = true, Enable_Staff_Watch = true, Enable_Auto_Parry = false, Enable_Ragdoll_Modifications = true, Enable_No_Burning = true, Enable_Attack_Modifications = true, Enable_Auto_Textbook = true, Enable_No_Void = true}
  _o10084.AutomationOptions = {Attack_Modification_Types = {"Fast Swing"}}
  _o10084.MobProfiles = {ArdourBall2 = {Name = "ArdourBall2", Stage = true, Flags = {Enable_Noclip = false, Enable_Auto_Parry = true, Parry_Projectiles = true, Check_Facing = false}}, Megalodaunt = {Name = "Megalodaunt", Offset = CFrame.new(0, -16, 8), Mode = "Back", Flags = {Enable_Noclip = true, Enable_Auto_Parry = false}}, Golem = {Name = "Golem", Offset = CFrame.new(0, 0, 6), Mode = "Strike", Flags = {Enable_Auto_Parry = false}}, Crocco = {Name = "Crocco", Offset = CFrame.new(0, -7, 12), Mode = "Back", Flags = {Enable_Auto_Parry = false}}, Angel = {Name = "Angel", Offset = CFrame.lookAt(Vector3.new(0, 8, 1), Vector3.zero), Mode = "Back", Void = true, Flags = {Enable_Auto_Parry = false, Enable_AI_Breaker = true}}, Enforcer = {Name = "Enforcer", Offset = CFrame.lookAt(Vector3.new(0, -10, 1), Vector3.zero), Mode = "Back", Void = false, Leash = 200, Flags = {Enable_Auto_Parry = false, Enable_AI_Breaker = true}}, StoneKnight = {Name = "StoneKnight", Offset = CFrame.new(0, -15.5, 10), Mode = "Strike", Void = false, Flags = {Enable_Auto_Parry = false, Check_Facing = false}, Punish = {Attacks = {"8131374542", "85401018793125", "106711913879378", "8131156119", "111024000122473", "8131612979", "72369061749089", "8130745441", "138936750616581", "8130778356"}, Second = {"138936750616581", "8130778356"}, Wait = 0.34999999999999998, Delay = 0.65000000000000002}}, Legion = {Name = "Legion", Offset = CFrame.new(0, 0, 4), Mode = "Strike", Flags = {Enable_Auto_Parry = false}}, Hive = {Name = "Hive", Offset = CFrame.new(0, 0, 4), Mode = "Strike", Flags = {Enable_Auto_Parry = false}}, Guard_Hive = {Name = "Guard_Hive", Ignore = true}, Bandit = {Name = "Bandit", Offset = CFrame.new(0, 0, 4), Mode = "Strike", Flags = {Enable_Auto_Parry = false}}, Brainsucker = {Name = "Brainsucker", Offset = CFrame.new(0, 0, 6), Mode = "Strike", Flags = {Enable_Auto_Parry = false}}, Soldier_Etrean = {Name = "Soldier_Etrean", Offset = CFrame.new(0, 0, 4), Mode = "Strike", Flags = {Enable_Auto_Parry = false}}, Megalodaunt_Alpha = {Name = "Megalodaunt_Alpha", Offset = CFrame.new(0, -16, 8), Mode = "Back", Void = false, Flags = {Enable_Noclip = true, Enable_Auto_Parry = false, Parry_Projectiles = true, Unknown_Projectiles = true, Check_Facing = false}}}
  function _o10084.FindMobProfile(_o11748, _o11749)
    local _o11750, _o11751 = _o11749.Name:lower(), nil
    for _o11752, _o11753 in pairs(_o11748.MobProfiles) do
      if _o11750:find(_o11753.Name:lower(), 1, true) and (not _o11751 or #_o11753.Name > #_o11751.Name) then
        _o11751 = _o11753
      end
    end
    return _o11751 and not _o11751.Ignore and _o11751 or nil
  end
  function _o10084.GetBuildFarmMobs(_o11754, _o11755)
    local _o11756 = {}
    for _o11757, _o11758 in ipairs(_o11754.BuildFarmMobs) do
      if _o11755 >= (_o11754.BuildFarmPower[_o11758] or 0) then
        table.insert(_o11756, _o11758)
      end
    end
    return _o11756
  end
  function _o10084.IsInCathedral(_o11759)
    return game.PlaceId == _o11759.PlaceIds.TrialOfOne and Utility:GetPlayer():GetAttribute("CurrentArea") == _o11759.CathedralArea
  end
  function _o10084.CountMobsNear(_o11760, _o11761, _o11762)
    local _o11763 = 0
    for _o11764, _o11765 in ipairs(Services.Workspace.Live:GetChildren()) do
      local _o11766 = _o11760:IsMob(_o11765) and _o11760:IsMobAlive(_o11765) and _o11765:FindFirstChild("HumanoidRootPart")
      if _o11766 and (_o11766.Position - _o11761).Magnitude <= _o11762 then
        _o11763 = _o11763 + 1
      end
    end
    return _o11763
  end
  function _o10084.FindNearestMob(_o11767, _o11768, _o11769, _o11770)
    local _o11771, _o11772 = _o11769
    for _o11773, _o11774 in ipairs(Services.Workspace.Live:GetChildren()) do
      local _o11775 = _o11767:IsMob(_o11774) and _o11767:IsMobAlive(_o11774, _o11770) and _o11774:FindFirstChild("HumanoidRootPart")
      local _o11776 = _o11775 and (_o11775.Position - _o11768).Magnitude
      if _o11776 and _o11776 < _o11771 then
        _o11772, _o11771 = _o11774, _o11776
      end
    end
    return _o11772
  end
  function _o10084.FindProfiledMob(_o11777, _o11778, _o11779, _o11780, _o11781, _o11782, _o11783)
    local _o11784, _o11785, _o11786 = math.huge
    for _o11787, _o11788 in ipairs(Services.Workspace.Live:GetChildren()) do
      local _o11789 = not (_o11781 and (_o11781[_o11788] or 0) > os.clock()) and _o11777:IsMob(_o11788) and _o11777:IsMobAlive(_o11788) and _o11788:FindFirstChild("HumanoidRootPart")
      local _o11790 = _o11789 and not _o11777:IsInWater(_o11789.Position) and _o11777:FindMobProfile(_o11788)
      local _o11791 = _o11790 and table.find(_o11780, _o11790.Name) and (_o11789.Position - _o11778).Magnitude
      local _o11792 = _o11791 and _o11791 <= _o11779 and _o11788:FindFirstChildOfClass("Humanoid")
      local _o11793 = _o11792 and (_o11789.Position - (_o11782 or _o11778)).Magnitude + _o11792.MaxHealth * (_o11783 or 0)
      if _o11793 and _o11793 < _o11784 then
        _o11785, _o11786, _o11784 = _o11788, _o11790, _o11793
      end
    end
    return _o11785, _o11786
  end
  function _o10084.IsInWater(_o11794, _o11795)
    local _o11796 = Region3.new(_o11795 - Vector3.new(3, 3, 3), _o11795 + Vector3.new(3, 3, 3)):ExpandToGrid(4)
    local _o11797 = Services.Workspace.Terrain:ReadVoxels(_o11796, 4)
    for _o11798 = 1, _o11797.Size.X do
      for _o11799 = 1, _o11797.Size.Y do
        for _o11800 = 1, _o11797.Size.Z do
          if _o11797[_o11798][_o11799][_o11800] == Enum.Material.Water then
            return true
          end
        end
      end
    end
    return false
  end
  function _o10084.IsSeen(_o11801, _o11802, _o11803, _o11804)
    local _o11805 = RaycastParams.new()
    _o11805.FilterDescendantsInstances = {Services.Workspace.Live, Services.Workspace.NPCs}
    _o11805.FilterType = Enum.RaycastFilterType.Exclude
    for _o11806, _o11807 in ipairs(Services.Players:GetPlayers()) do
      local _o11808 = _o11807 ~= Utility:GetPlayer() and _o11807.Character and _o11807.Character:FindFirstChild("Head")
      local _o11809 = _o11808 and (_o11808.Position - _o11802).Magnitude
      if _o11809 and (_o11809 <= _o11803 or _o11809 <= _o11804 and not Services.Workspace:Raycast(_o11808.Position, _o11802 - _o11808.Position, _o11805)) then
        return true
      end
    end
    return false
  end
  function _o10084.ReadBuildProgress(_o11810)
    local _o11811, _o11812 = pcall(function()
      return Services.HttpService:JSONDecode(readfile(Utility:DataPath("BuildProgress.json")))
    end)
    return _o11811 and typeof(_o11812) == "table" and _o11812 or {}
  end
  function _o10084.GetBuildEntry(_o11813)
    local _o11814 = Utility:GetPlayer():GetAttribute("CharacterKey")
    local _o11815 = _o11814 and _o11813:ReadBuildProgress()[_o11814]
    return typeof(_o11815) == "table" and _o11815 or {Step = typeof(_o11815) == "number" and _o11815 or 0}
  end
  function _o10084.SetBuildStep(_o11816, _o11817, _o11818)
    local _o11819, _o11820 = Utility:GetPlayer():GetAttribute("CharacterKey"), _o11816:ReadBuildProgress()
    if not _o11819 then
      return
    end
    local _o11821 = typeof(_o11820[_o11819]) == "table" and _o11820[_o11819] or {}
    _o11821.Step, _o11821.Build = _o11817, _o11818
    _o11820[_o11819] = _o11821
    pcall(writefile, Utility:DataPath("BuildProgress.json"), Services.HttpService:JSONEncode(_o11820))
  end
  function _o10084.SetBuildFlag(_o11822, _o11823, _o11824)
    local _o11825, _o11826 = Utility:GetPlayer():GetAttribute("CharacterKey"), _o11822:ReadBuildProgress()
    if not _o11825 then
      return
    end
    local _o11827 = typeof(_o11826[_o11825]) == "table" and _o11826[_o11825] or {Step = typeof(_o11826[_o11825]) == "number" and _o11826[_o11825] or 0}
    _o11827[_o11823] = _o11824
    _o11826[_o11825] = _o11827
    pcall(writefile, Utility:DataPath("BuildProgress.json"), Services.HttpService:JSONEncode(_o11826))
  end
  function _o10084.ReadBuilder(_o11828, _o11829)
    local _o11830 = {}
    for _o11831, _o11832 in _o11828.BuilderFlags do
      _o11830[_o11832] = _o11828:ReadComponent(_o11829[_o11832])
    end
    return _o11830
  end
  function _o10084.BuildDiffers(_o11833, _o11834, _o11835)
    for _o11836, _o11837 in _o11833.BuilderFlags do
      local _o11838, _o11839 = _o11834[_o11837], _o11835[_o11837]
      if _o11837 == "Roadmap_Plan" then
        local function _o11840(_o11841)
          local _o11842 = {}
          for _o11843, _o11844 in typeof(_o11841) == "table" and _o11841 or {} do
            table.insert(_o11842, string.format("%s|%s|%s|%s", tostring(_o11844.Power), tostring(_o11844.Kind or "Stat"), tostring(_o11844.Key), tostring(_o11844.Points)))
          end
          return table.concat(_o11842, ";")
        end
        if _o11840(_o11838) ~= _o11840(_o11839) then
          return true
        end
      elseif typeof(_o11838) == "table" or typeof(_o11839) == "table" then
        _o11838, _o11839 = _o11833:AsList(_o11838), _o11833:AsList(_o11839)
        table.sort(_o11838)
        table.sort(_o11839)
        if table.concat(_o11838, "\000") ~= table.concat(_o11839, "\000") then
          return true
        end
      elseif typeof(_o11838) == "number" and typeof(_o11839) == "number" then
        if math.abs(_o11838 - _o11839) > 0.001 then
          return true
        end
      elseif (_o11838 or false) ~= (_o11839 or false) then
        return true
      end
    end
    return false
  end
  function _o10084.ClearCreationStats(_o11845, _o11846)
    for _o11847, _o11848 in _o11845.BuilderAttributes do
      _o11846["Builder_" .. _o11848]:UpdateValue(0)
    end
  end
  function _o10084.WriteComponent(_o11849, _o11850, _o11851)
    if _o11850.GetOptions then
      _o11849:EnsureOptions(_o11850, _o11849:AsList(_o11851))
      _o11850:UpdateSelection(_o11851 or {})
    elseif _o11850.GetSteps then
      _o11850:SetSteps(_o11851 or {})
    elseif _o11850.GetInput then
      _o11850:UpdateText(_o11851 or "")
    elseif _o11850.GetValue then
      if _o11851 ~= nil then
        _o11850:UpdateValue(_o11851)
      end
    elseif _o11851 ~= nil then
      _o11850:UpdateState(_o11851 == true)
    end
  end
  _o10084.JoinedAt = os.clock()
  _o10084.TalentConflicts = {["Amplified Rage"] = {"Amplified Reflexes"}, ["Amplified Reflexes"] = {"Amplified Rage"}, ["Azure Flames"] = {"Exotherm Path: Sanguine Blaze", "Wraith Path: Twisted Puppets"}, ["Bulldozer"] = {"Dazing Finisher"}, ["Composite Path: Alloyblood"] = {"Gilded Path: Scrapsinger"}, ["Dazing Finisher"] = {"Bulldozer"}, ["Elemental Mentalist"] = {"Tough Love"}, ["Eruption Path: Lava Serpent"] = {"Exotherm Path: Sanguine Blaze", "Flashboil", "The Final Act", "Wraith Path: Twisted Puppets"}, ["Execution"] = {"Hip Shooter"}, ["Exotherm Path: Sanguine Blaze"] = {"Azure Flames", "Eruption Path: Lava Serpent", "Wraith Path: Twisted Puppets"}, ["Fists of Fortitude"] = {"Orbital Ice"}, ["Flashboil"] = {"Eruption Path: Lava Serpent", "Glass Path: Crystallization", "Wraith Path: Twisted Puppets"}, ["Gilded Path: Scrapsinger"] = {"Composite Path: Alloyblood"}, ["Glass Path: Crystallization"] = {"Flashboil", "Unyielding Frost"}, ["Hip Shooter"] = {"Execution"}, ["Murmur: Ardour"] = {"Murmur: Rhythm", "Murmur: Tacet"}, ["Murmur: Rhythm"] = {"Murmur: Ardour", "Murmur: Tacet"}, ["Murmur: Tacet"] = {"Murmur: Ardour", "Murmur: Rhythm"}, ["Narcissist"] = {"Tough Love"}, ["Observation"] = {"Risky Moves"}, ["Orbital Ice"] = {"Fists of Fortitude"}, ["Rending Needle: Conductor"] = {"Rending Needle: Impaler", "Rending Needle: Jailer"}, ["Rending Needle: Impaler"] = {"Rending Needle: Conductor", "Rending Needle: Jailer"}, ["Rending Needle: Jailer"] = {"Rending Needle: Conductor", "Rending Needle: Impaler"}, ["Risky Moves"] = {"Observation", "Safety Dance"}, ["Safety Dance"] = {"Risky Moves"}, ["Sightless Still"] = {"Singularity"}, ["Singularity"] = {"Sightless Still"}, ["The Final Act"] = {"Eruption Path: Lava Serpent"}, ["Tough Love"] = {"Elemental Mentalist", "Narcissist"}, ["Unyielding Frost"] = {"Glass Path: Crystallization"}, ["Wraith Path: Twisted Puppets"] = {"Azure Flames", "Eruption Path: Lava Serpent", "Exotherm Path: Sanguine Blaze", "Flashboil"}}
  _o10084.EquipmentNames = {Headwear = {"A Lot of Hats", "Aazel's Horns", "Aegis of Enmity", "Alchemist's Hat", "Ascended Outlaw Hat", "Assassin's Hood", "Authority Helm", "Barrel Helm", "Big Alchemist's Hat", "Big Herbalist's Hat", "Blackalloy Helm", "Blackleaf Helm", "Blacksteel Helm", "Bloodcurdle Cowl", "Bloodfeather Cowl", "Bloodforged Crown", "Brigand's Bicorn", "Broodplate Helmet", "Captain's Kabuto", "Celtor Commander Helm", "Chef's Toque", "Corrupted Immortal Helm", "Crooked Witch Hat", "Cultist Cowl", "Dark Cowl", "Dark Owl Chapeau", "Deepscorn Casque", "Enforcer Helm", "Ether Refined Brim", "Evanspear War Boots", "Evanspear War Helmet", "Faircloth Hood", "Familiar Heretic's Helm", "Familiar Knight's Helm", "Familiar Priest's Helm", "Feathertop Helm", "Flame Demon Horns", "Gale Enhanced Cowl", "Gladiator Helm", "Goldleaf Helm", "Grand Authority Sallet", "Grand Fisher Helm", "Guard's Kabuto", "Guardian Helmet", "Gumshoe Hat", "Hallowed Monastery Cowl", "Handler's Hood", "Hardened Barrel Helm", "Harvestman's Halo", "Herbalist's Hat", "High Inquisitor's Hood", "Hive Greatlord's Royal Adornment", "Hunter's Chapeau", "Immortal Helm", "Infused Bloodforged Crown", "Inquisitor's Hood", "Investigator's Hat", "Jester's Beret", "Kyrsmas Hat", "Legate Helm", "Legion Helmet", "Lifeweaver's Hat", "Mercenary's Hood", "MICROWAVETM", "Miner's Hardhat", "Moderator Cap", "Monastery Cowl", "Mushroom Costume", "Necrotic Cowl", "Necrotic Demon Horns", "Ossified Barrel Helm", "Ossified Black Helm", "Parasol Planter", "Party Hat", "Phalanx Helmet", "Plain Hood", "Potion Master's Hat", "Pumpkin Head", "Reinforced War Helmet", "Ringing Scholar's Capeline", "Rogue Assassin's Hood", "Royal Commander Helm", "Royal Guard's Kabuto", "Seamaster's Cap", "Shock Trooper Helmet", "Silver Knight's Helm", "Simmerbloom Diadem", "Sky Warrior Helm", "Smith's Bandana", "Sorcerer's Brim", "Specialist Helmet", "Strapped Hat", "Ten-Gallon Hat", "THE MACHINE", "The No-Life King's Crown", "Tied Tie", "Tillian's Beret", "Tophat", "Trickster's Beret", "Vagabond's Bicorn", "Vigil Hood", "Warlock's Brim", "Western Outlaw Hat", "Wool Beret", "Worldshaper's Laurel", "Wreath of the Ardenstar"}, Arms = {"Abyss Wanderer Plate", "Adjudicator's Coat", "Adventurer Coat", "Alloyed Phalanx Plate", "Aristocrat Coat", "Ascended Outlaw Robes", "Assassin's Cloak", "Authority Commander Coat", "Autumn Pauldrons", "Azure Sentinel Pauldrons", "Bastions of Enmity", "Beginner's Brace", "Blackalloy Pauldrons", "Blacksteel Pauldrons", "Blademaster's Robe", "Bluesteel Pauldrons", "Bluestone Pauldrons", "Bounty Hunter's Garb", "Brigand's Cloak", "Brilliant Pauldrons", "Broodplate Cuirass", "Caster Fur Pauldrons", "Celtor Commander Plate", "Champion's Cape", "Corrupted Pathfinder Elite", "Crimson Terraplate Pauldrons", "Dark Owl Cloak", "Delver's Duster", "Diver's Light Plate", "Enforcer Plate", "Eternal Restraints", "Ether Refined Mantle", "Etrean Siege Cuirass", "Evanspear War Plate", "Extra Thick Overcoat", "Faircloth Cloak", "Familiar Prosthetic Arm", "First Ranger Duster", "Flameguard Pauldrons", "Fur Parka", "Fur Pauldrons", "Gladiator Pauldrons", "Glassdancer Wraps", "Grand Authority Plate", "Grand Fisher Plate", "Grand Pauldrons", "Guardian Pauldrons", "Gumshoe Longcoat", "Hardened Enforcer Plate", "Heretic's Moonseye Gauntlets", "Hive Scourge Cuirass", "Ignition Gauntlets", "Imperial Pauldrons", "Inquisitor's Duster", "Iron Pauldrons", "Ironsinger Heavy Plate", "Justicar Defender Coat", "Konga's Parka", "Leather Gloves", "Leather Pauldrons", "Legion Pauldrons", "Legion Phalanx Plate", "Megalodaunt Coat", "Mercenary's Garb", "Ministry Cloak", "Ministry Operative Cloak", "Monastery Champion Robes", "Moonseye Gauntlets", "Novice Brace", "Oni Robes", "Ossified Black Pauldrons", "Ossified Simple Pauldrons", "Pathfinder Elite", "Phoenix Duster", "Prophet's Operative Cloak", "Prosperous Gumshoe Longcoat", "Providence Coat", "Ranger's Brace", "Redsteel Pauldrons", "Reforged Gauntlets", "Reinforced Authority Plate", "Reinforced Enforcer Plate", "Reinforced War Plate", "Ringing Scholar's Raiments", "Royal Duelist", "Royal Pathfinder", "Sailor's Fleece", "Sandrunner Wraps", "Shock Trooper Plate", "Silver Pauldrons", "Simple Pauldrons", "Smith's Gloves", "Sorcerer's Mantle", "Specialist Plate", "Stag Wraps", "Star Duster", "Steel Pauldrons", "Summer Scarf", "Super Simple Pauldrons", "Terraplate Pauldrons", "Thorned Blazer", "Titus's Cape", "Tracker's Brace", "Trackstar Pauldrons", "Trimmed Overcoat", "Vanguard Brace", "Veteran Ranger's Brace", "Warden Pauldrons", "Warlock's Mantle", "Western Outlaw Robes", "Winter Corps Parka", "Woodland Pauldrons"}, Legs = {"Abyss Wanderer's Boots", "Alloyed Phalanx Boots", "Ascended Outlaw Breeches", "Autumn Boots", "Azure Sentinel Boots", "Beginner's Boots", "Bluesteel Boots", "Bluestone Boots", "Bounty Hunter's Boots", "Brilliant Boots", "Broodplate Sabatons", "Caster Fur Boots", "Celestial Boots", "Celtorian Sabatons", "Corrupted Vessel's Boots", "Delver Boots", "Depths Wanderer's Boots", "Enforcer Boots", "Etrean Siege Sabatons", "Flameguard Boots", "Fur Boots", "Gale Boots", "Geta", "Glassdancer Shinwraps", "Grand Authority Sabatons", "Grand Boots", "Hardened Enforcer Boots", "Imperial Boots", "Iron Boots", "Leather Boots", "Legion Boots", "Marrowmade Boots", "Mercenary's Boots", "Novice Boots", "Ossified Phalanx Boots", "Phalanx Heavy Boots", "Ranger's Boots", "Redsteel Boots", "Reinforced Enforcer Boots", "Reinforced War Boots", "Ringing Scholar's Boots", "Shock Trooper Boots", "Silver Sabatons", "Specialist Boots", "Star Boots", "Tracker's Boots", "Trackstar Boots", "Vanguard Boots", "Veteran Ranger's Boots", "Wartreads of Enmity", "Western Outlaw Breeches", "Winter Corps Boots", "Woodland Boots"}, Neckwear = {"Adventurer's Scarf", "Amedan Pendant", "Blessed Nomad Pendant", "Brilliant Cape", "Canticlysm Pendant", "Confessor's Charm", "Crawling Necktie", "Curseblood Pendant", "Dark Owl Cape", "Death's-Head Necktie", "Destroyman Chain", "Emberseal Pendant", "Etrean Sashimono", "Fauld of Enmity", "Fleet Warden Cape", "Gale Enhanced Beads", "Grand Pathfinder's Backpack", "Hallowed Monastery Beads", "Harvestman's Cloak", "Imperator's Fury", "Jadeite Megalodaunt", "Kyrsan Necklace", "Lightkeeper's Medallion", "Maljuror Choker", "Maljuror Jougs", "Mantle of Enmity", "Mod Cape", "Monastery Beads", "Moonseye Pendant", "Nomad Pendant", "Oni Beads", "Pathfinder Lantern", "Pathfinder's Backpack", "Pendant of Order", "Pilferer's Trophy", "Plain Cape", "Radial Pendant", "Red Eye Pendant", "Regenerative Pendant", "Revitalizing Pendant", "Ringing Scholar's Necktie", "Sandrunner Scarf", "Seafarer Pendant", "Shrouded Cape", "Suncross Pendant", "Threadwork Kilt", "Thresher Charm", "Tiran Pendant", "Trickster's Scarf", "Trueblood Pendant", "Varicosa Medallion", "Warmaster's Medallion", "Whaler Scarf", "Wheel Pendant", "Whistling Periapt", "Wispfire Beacon", "Wormwarder Lantern"}, Facewear = {"Aristocrat Eyeglasses", "Armored Sensor Mask", "Ascended Outlaw Mask", "Aspirant Mask", "Authority Prototype Mask", "Authority Voltspark Mask", "Bejeweled Clip", "Blindfold", "Bloodcurdle Mask", "Bloodfeather Mask", "Brow Stud", "Citadel Frames", "Corrupted Duelist Mask", "Demon Mask", "Dermal Stud", "Duelist Mask", "Eyeglasses", "Eyes of the Moppet", "Headband", "Hivelord Mask", "Hollow Angel Mask", "Inquisitor's Visor", "Iron Mask", "Mask of Phantoms", "Moon Brow Rings", "Moon Dermal Rings", "Moon Lip Ring", "Moon Septum Ring", "Necrotic Mask", "Nose Stud", "Oni Mask", "Polarised Eyeglasses", "Rebel's Bandana", "Smith's Goggles", "Snakebite Studs", "Stitched Effigy", "Summer Nauticals", "Sworn Angel Mask", "Ten-Gallon Bandana", "The Guy's Eyeglasses", "Thrall of Enmity", "Toon's Goggles", "Warrior's Eyepatch", "Western Outlaw Mask"}, Earrings = {"Amethyst Pendant Earrings", "Assassin's Earrings", "Caster Earrings", "Coffin Earrings", "Crescent Earrings", "Crystal Pendant Earrings", "Dark Pearls", "Dew Drop Earrings", "Ember Scorch Earrings", "Emerald Tusk Earrings", "Ether Empowered Earrings", "Ether Imbued Earrings", "Expert Practitioner's Earrings", "Flare Drop Earrings", "Frost Crystal Earrings", "Gale Enhanced Earrings", "Gale Master's Earrings", "Hardened Crystal Earrings", "Master Thief Earrings", "Old Blood Earrings", "Ossified Blood Earrings", "Pendant Earrings", "Practicioner's Earrings", "Practitioner's Earrings", "Pumpkin Earrings", "Raudra's Pendant Earrings", "Regenerative Earrings", "Ruby Drop Earrings", "Ruby Pendant Earrings", "Ruby Scorch Earrings", "Solfeather Earrings", "Trueblood Earrings", "Vapordrop Earrings", "Vaporfrost Earrings", "Warrior's Pendant Earrings"}, Rings = {"A ring lost to time", "Akira's Ring", "Armorer's Ring", "Azure Duelist Ring", "Blindseer's Ring", "Blizzard Ring", "Bloodiron Ring", "Bone Ring", "Chained Ring", "Charged Ring", "Corrupted Isshin's Ring", "Cryptwaker's Ring", "Dawnfist's Ring", "Dazed Band", "Deepfire Ring", "Depths Supercharger", "Deranged Treasure", "Diver's Ring", "Divine Cast Ring", "Evengardes Keepsake", "Ferryman's Ring", "Finisher's Ring", "Freestyler's Band", "Frost Ring", "Gale Enhanced Ring", "Gold Ring", "Heavy Hands Ring", "Isshin's Ring", "Konga's Clutch Ring", "Light Eater Ring", "Maestro's Ring", "Ministry Hunter Ring", "Moon Ring", "Pariah's Keepsake", "Phoenix Talon Ring", "Poser's Ring", "Prophet's Ring", "Purifying Ring", "Raudra's Finger", "Ring of a Forgotten King", "Ring of Casters", "Ring of Curses", "Ring of Pestilence", "Ring of the Primal King", "Ring of Wisps", "Rosen's Ring", "Royal Etrean Ring", "Saint Jay's Ring", "Silver Ring", "Tiny Soul Ring", "Transfusion Ring", "Trunk's Clutch Ring", "Void Ring", "Vortex Accelerator", "Waning Ring", "Windmill Ring"}}
  function _o10084.GetEffectValue(_o11852, _o11853)
    local _o11854 = _o11852.EffectReplicator and _o11852.EffectReplicator:FindEffect(_o11853)
    return _o11854 and _o11854.Value
  end
  function _o10084.IsWeaponEquipped(_o11855)
    return _o11855:HasEffect("Equipped")
  end
  function _o10084.HasDeathOption(_o11856)
    return _o10091(_o10090(), "ChoicePrompt", "ChoiceFrame", "Options", "Death") ~= nil
  end
  function _o10084.GetKeyBinds(_o11857)
    local _o11858, _o11859 = pcall(require, Services.ReplicatedStorage:FindFirstChild("KeyBinds"))
    return _o11858 and typeof(_o11859) == "table" and _o11859 or nil
  end
  function _o10084.IsMobAlive(_o11860, _o11861, _o11862)
    local _o11863 = _o11861 and _o11861.Parent and _o11861:FindFirstChild("HumanoidRootPart")
    local _o11864 = _o11863 and _o11861:FindFirstChildOfClass("Humanoid")
    return _o11863 ~= nil and _o11863.Position.Y > (_o11862 or -math.huge) and (not _o11864 or _o11864.Health > 0)
  end
  function _o10084.GetPlayerData(_o11865)
    local _o11866, _o11867 = pcall(require, _o10091(Services.ReplicatedStorage, "Info", "DataReplication"))
    if not _o11866 or type(_o11867) ~= "table" then
      return nil
    end
    local _o11868, _o11869 = pcall(_o11867.GetData)
    return _o11868 and type(_o11869) == "table" and _o11869 or nil
  end
  function _o10084.GetTalentHand(_o11870)
    local _o11871 = _o11870:GetPlayerData()
    if not _o11871 then
      return nil, false
    end
    for _o11872, _o11873 in ipairs({{_o11871.SpecialChoice, true}, {_o11871.TalentChoice, false}}) do
      local _o11874 = _o11873[1]
      if type(_o11874) == "table" and type(_o11874.Selection) == "table" and #_o11874.Selection > 0 then
        return _o11874.Selection, _o11873[2]
      end
    end
    return nil, false
  end
  function _o10084.GetNpcPosition(_o11875, _o11876)
    local _o11877 = _o11876:FindFirstChild("HumanoidRootPart") or _o11876:FindFirstChild("Torso") or _o11876:FindFirstChild("UpperTorso")
    return _o11877 and _o11877.Position or _o11876:GetBoundingBox().Position
  end
  function _o10084.KeepWeaponEquipped(_o11878)
    local _o11879 = _o11878:GetWeapon()
    if _o11879 and not _o11878:IsWeaponEquipped() and not _o11878:HasAnyEffect({"Action", "Knocked"}) then
      _o11878:EquipTool(_o11879)
    end
  end
  function _o10084.GetPredictedPosition(_o11880, _o11881, _o11882)
    if _o11882 <= 0 then
      return _o11881.Position
    end
    return _o11881.Position + _o11881.AssemblyLinearVelocity * (Utility:GetPing() / 1000 + 0.10000000000000001) * (_o11882 / 100)
  end
  function _o10084.GetLeadPosition(_o11883, _o11884, _o11885, _o11886)
    local _o11887 = _o11883:GetPredictedPosition(_o11884, _o11885)
    if _o11886 <= 0 then
      return _o11887
    end
    return _o11887 + _o11884.AssemblyLinearVelocity * ((_o11887 - Utility:GetCamera().CFrame.Position).Magnitude / _o11886)
  end
  function _o10084.BuildMouseRedirect(_o11888, _o11889)
    local _o11890, _o11891, _o11892, _o11893, _o11894 = Utility:GetPlayer():GetMouse(), true, {}, {os.clock()}, Utility:GetPlayer().Character
    local _o11902 = setmetatable({}, {__index = function(_o11895, _o11896)
      if not _o11891 or _o11896 ~= "Hit" then
        return _o11890[_o11896]
      end
      local _o11897, _o11898 = pcall(_o11889, "Mouse")
      if _o11897 and typeof(_o11898) == "Vector3" then
        return CFrame.lookAt(Utility:GetCamera().CFrame.Position, _o11898).Rotation + _o11898
      end
      return _o11890.Hit
    end, __newindex = function(_o11899, _o11900, _o11901)
        _o11890[_o11900] = _o11901
      end})
    local _o11911 = Services.RunService.Heartbeat:Connect(function()
      local _o11903 = Utility:GetPlayer().Character
      if _o11903 ~= _o11894 then
        _o11894, _o11893 = _o11903, {os.clock() + 2, os.clock() + 6}
      end
      if not _o11893[1] or os.clock() < _o11893[1] then
        return
      end
      table.remove(_o11893, 1)
      pcall(function()
        local _o11904, _o11905 = pcall(filtergc, "function", {Constants = {"Hit"}}, false)
        for _o11906, _o11907 in ipairs(_o11904 and type(_o11905) == "table" and #_o11905 > 0 and _o11905 or getgc()) do
          local _o11908 = type(_o11907) == "function" and islclosure(_o11907) and debug.info(_o11907, "s")
          if type(_o11908) == "string" and (_o11908:find("InputClient", 1, true) or _o11908:find("ClientPhysics", 1, true)) then
            for _o11909, _o11910 in getupvalues(_o11907) do
              if _o11910 == _o11890 then
                debug.setupvalue(_o11907, _o11909, _o11902)
                table.insert(_o11892, {_o11907, _o11909})
              end
            end
          end
        end
      end)
    end)
    return function()
      _o11891 = false
      _o11911:Disconnect()
      for _o11912, _o11913 in ipairs(_o11892) do
        pcall(debug.setupvalue, _o11913[1], _o11913[2], _o11890)
      end
    end
  end
  function _o10084.CanDrawBow(_o11914)
    return _o11914:HasEffect("HasBow") and _o11914:IsWeaponEquipped() and not _o11914:HasAnyEffect({"LightAttack", "NoAttack", "Parried", "ClientRollCancel", "Stun", "Knocked", "Action", "Equipping", "Unequipping"})
  end
  function _o10084.StepBowShot(_o11915, _o11916, _o11917, _o11918)
    local _o11919 = os.clock()
    if not _o11916.Pressed then
      local _o11920 = _o11915:HasEffect("M1Buffer") and _o11919 - (_o11916.Released or 0) < 0.69999999999999996
      if _o11918 and not _o11920 and _o11919 >= (_o11916.NextPress or 0) and _o11915:CanDrawBow() then
        _o11916.Pressed, _o11916.Drawn = _o11919, nil
        _o11915:SetActionHeld("LightAttack", true)
      end
      return false
    end
    if not _o11916.Drawn and _o11915:HasEffect("LightAttack") then
      _o11916.Drawn = _o11919
    end
    local _o11921 = _o11916.Drawn ~= nil and _o11919 - _o11916.Drawn >= _o11917
    if _o11921 or not _o11916.Drawn and _o11919 - _o11916.Pressed >= 0.29999999999999999 then
      _o11916.Pressed, _o11916.Released, _o11916.NextPress = nil, _o11919, _o11919 + 0.050000000000000003
      _o11915:SetActionHeld("LightAttack", false)
    end
    return _o11921
  end
  function _o10084.SetActionHeld(_o11922, _o11923, _o11924)
    local _o11925 = _o11922:GetKeyBinds()
    local _o11926 = _o11925 and _o11925[_o11924 and "ForceActionDown" or "ForceActionUp"]
    if typeof(_o11926) == "function" then
      pcall(_o11926, _o11923)
    end
  end
  function _o10084.FindMantraTool(_o11927, _o11928)
    local _o11929 = typeof(_o11928) == "string" and _o11928:lower() or nil
    if not _o11929 or _o11929 == "" then
      return nil
    end
    for _o11930, _o11931 in ipairs({Utility:GetUserBackpack(), Utility:GetCharacterTimeout()}) do
      for _o11932, _o11933 in ipairs(_o11931 and _o11931:GetChildren() or {}) do
        if _o11933:IsA("Tool") and _o11933:FindFirstChild("Mantra") and _o11933.Name:lower():find(_o11929, 1, true) then
          return _o11933
        end
      end
    end
    return nil
  end
  function _o10084.IsToolOnCooldown(_o11934, _o11935)
    local _o11936 = _o11934.EffectReplicator
    if not _o11936 or type(_o11936.FindEffectWithValue) ~= "function" then
      return false
    end
    for _o11937, _o11938 in ipairs({"ToolCD", "ToolLockCD"}) do
      local _o11939, _o11940 = pcall(_o11936.FindEffectWithValue, _o11936, _o11938, _o11935.Name)
      if _o11939 and _o11940 then
        return true
      end
    end
    return false
  end
  function _o10084.ActivateMantra(_o11941, _o11942)
    local _o11943 = _o11941:FindMantraTool(_o11942)
    local _o11944 = _o11943 and not _o11941:IsToolOnCooldown(_o11943) and _o11941:GetKeybind("ActivateMantra")
    if not _o11944 or not _o11944:IsA("RemoteEvent") then
      return false
    end
    _o11944:FireServer(_o11943)
    return true
  end
  function _o10084.GetFrameStep(_o11945)
    local _o11946 = os.clock()
    local _o11947 = _o11946 - (_o11945.LastFrameStepAt or 0)
    local _o11948 = _o11947 > 0.10000000000000001 and 0.016666666666666666 or math.max(_o11947, 0.0041666666666666666)
    _o11945.LastFrameStepAt = _o11946
    local _o11949 = _o11945:GetTravelOverrides().Bell
    if typeof(_o11949) ~= "number" or not _o11945.EffectReplicator then
      return 1.8999999999999999
    end
    if not _o11945:HasEffect("TPSafe") then
      _o11945.EffectReplicator:CreateEffect("TPSafe"):Debris(0.5)
    end
    return math.max(_o11949 * _o11948, 1.8999999999999999)
  end
  function _o10084.StepRoot(_o11950, _o11951, _o11952, _o11953)
    local _o11954, _o11955 = _o11952 - _o11951.Position, _o11950:GetFrameStep()
    local _o11956 = math.min(_o11955 > 1.8999999999999999 and _o11955 or _o11953, _o11955, _o11954.Magnitude)
    if _o11956 > 0 then
      _o11951.CFrame = CFrame.new(_o11951.Position + _o11954.Unit * _o11956) * _o11951.CFrame.Rotation
    end
  end
  function _o10084.IsLocalEffectPart(_o11957, _o11958)
    local _o11959 = _o11958.AssemblyRootPart
    if not _o11959 or _o11959 == _o11958 then
      return false
    end
    local _o11960, _o11961 = pcall(gethiddenproperty, _o11958, "NetworkOwnerV3")
    local _o11962, _o11963 = pcall(gethiddenproperty, _o11959, "NetworkOwnerV3")
    return _o11960 and _o11962 and _o11961 == _o11957:GetPeerId() and _o11963 ~= _o11961
  end
  function _o10084.BreakSpawnProtection(_o11964)
    _o11964:Retry(function()
      _o11964:DrawWeapon()
    end, function()
        return _o11964:IsWeaponEquipped()
      end, 0.5, 5)
    for _o11965 = 1, 2 do
      _o11964:SwingM1()
      task.wait(0.40000000000000002)
    end
  end
  function _o10084.WaitForHopDelay(_o11966)
    local _o11967 = 90 - (os.clock() - _o11966.JoinedAt)
    if _o11967 > 0 then
      Utility:Notify(nil, string.format("Server hopping in %d seconds.", math.ceil(_o11967)))
      task.wait(_o11967)
    end
  end
  function _o10084.DrawWeapon(_o11968)
    local _o11969 = Utility:GetCharacterTimeout()
    local _o11970, _o11971 = _o11969 and Utility:GetHumanoid(), _o11969 and _o10091(_o11969, "CharacterHandler", "Requests", "DrawWeapon")
    if not _o11971 or _o11968:IsWeaponEquipped() then
      return
    end
    for _o11972, _o11973 in ipairs({"Equipping", "Unconscious", "Carried", "NoTools"}) do
      if _o11968:HasEffect(_o11973) then
        return
      end
    end
    local _o11974 = _o11969:FindFirstChildOfClass("Tool")
    if _o11974 and _o11974.Name ~= "Weapon" then
      _o11970:UnequipTools()
    end
    _o11971:FireServer(true)
  end
  function _o10084.GetTravelOverrides(_o11975)
    local _o11976 = Utility:GetHookRegistry()
    _o11976.DeepwokenTravel = _o11976.DeepwokenTravel or {}
    return _o11976.DeepwokenTravel
  end
  function _o10084.GetTravelSpeed(_o11977, _o11978)
    local _o11979 = _o11977:GetTravelOverrides()
    return _o11979.Bell or _o11979.Forced or _o11978
  end
  function _o10084.IsMobAttacking(_o11980, _o11981)
    local _o11982 = _o11981:FindFirstChildWhichIsA("Animator", true)
    for _o11983, _o11984 in ipairs(_o11982 and _o11982:GetPlayingAnimationTracks() or {}) do
      if _o11984.IsPlaying and not _o11984.Looped then
        return true
      end
    end
    return false
  end
  function _o10084.IsMobPlaying(_o11985, _o11986, _o11987)
    local _o11988 = _o11986:FindFirstChildWhichIsA("Animator", true)
    for _o11989, _o11990 in ipairs(_o11988 and _o11988:GetPlayingAnimationTracks() or {}) do
      local _o11991 = _o11990.IsPlaying and _o11990.Animation and _o11990.Animation.AnimationId:match("%d+")
      if _o11991 and table.find(_o11987, _o11991) then
        return true
      end
    end
    return false
  end
  function _o10084.FightCounter(_o11992, _o11993, _o11994, _o11995, _o11996, _o11997, _o11998, _o11999)
    local _o12000, _o12001, _o12002, _o12003, _o12004, _o12005, _o12006, _o12007 = os.clock(), false, 0, 0, false, 0, 0, 0
    while _o11992:IsMobAlive(_o11993, _o11998) and os.clock() - _o12000 < (_o11996 or 300) do
      local _o12008 = false
      repeat
        local _o12009 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if not _o12009 then
          task.wait(0.5)
          _o12008 = true
          break
        end
        if (_o11993.HumanoidRootPart.Position - _o12009.Position).Magnitude > 70 then
          _o11992:MoveTo(_o11993.HumanoidRootPart.CFrame, _o11995)
        end
        local _o12010 = _o11992:AttachCFrame(_o11993, _o11994)
        if _o12010 then
          _o12009.CFrame = CFrame.new(_o12010.X, _o11992:GetGroundHeight(_o12010.Position, _o11997), _o12010.Z) * _o12010.Rotation
          _o12009.AssemblyLinearVelocity = Vector3.zero
        end
        local _o12011 = _o11992:IsMobAttacking(_o11993)
        if _o12001 and not _o12011 then
          _o12002 = os.clock() + 1.2
        end
        _o12001 = _o12011
        if _o11999 then
          local _o12012 = _o11992:IsMobPlaying(_o11993, _o11999.Attacks)
          if _o12012 then
            _o12007, _o12006 = 0, 0
            _o12005 = _o11992:IsMobPlaying(_o11993, _o11999.Second) and 2 or math.max(_o12005, 1)
          elseif _o12004 then
            if _o12005 >= 2 then
              _o12007, _o12005 = 2, 0
            else
              _o12006 = os.clock() + _o11999.Wait
            end
          elseif _o12005 > 0 and _o12006 > 0 and os.clock() >= _o12006 then
            _o12007, _o12005, _o12006 = 1, 0, 0
          end
          _o12004 = _o12012
          if _o12007 > 0 and os.clock() - _o12003 >= _o11999.Delay and not _o11992:HasEffect("Blocking") then
            _o12007 = _o12007 - 1
            _o12003 = os.clock()
            _o11992:DrawWeapon()
            _o11992:SwingM1()
            _o11992:ConfirmKillScreen()
          end
        elseif not _o12011 and os.clock() < _o12002 and os.clock() - _o12003 >= 0.29999999999999999 and not _o11992:HasEffect("Blocking") then
          _o12003 = os.clock()
          _o11992:SwingM1()
          _o11992:ConfirmKillScreen()
        end
        task.wait()
        _o12008 = true
      until true
      if not _o12008 then
        break
      end
    end
    return not _o11992:IsMobAlive(_o11993, _o11998)
  end
  function _o10084.GetOpenPoint(_o12013, _o12014)
    local _o12015 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if not _o12015 then
      return nil
    end
    local _o12016 = (_o12014 - _o12015.Position) * Vector3.new(1, 0, 1)
    if _o12016.Magnitude < 0.5 then
      return nil
    end
    local _o12017 = RaycastParams.new()
    _o12017.FilterType = Enum.RaycastFilterType.Exclude
    _o12017.FilterDescendantsInstances = {Utility:GetCharacter(), Services.Workspace.Live, Services.Workspace.NPCs}
    local _o12018, _o12019 = nil, 0
    for _o12020, _o12021 in ipairs({0, 15, -15, 30, -30, 45, -45, 60, -60, 75, -75}) do
      local _o12022 = CFrame.Angles(0, math.rad(_o12021), 0):VectorToWorldSpace(_o12016.Unit)
      local _o12023 = Services.Workspace:Raycast(_o12015.Position, _o12022 * 50, _o12017)
      local _o12024 = math.min(_o12023 and _o12023.Distance - 3 or 50, _o12016.Magnitude)
      if _o12024 > 3 then
        local _o12025 = _o12015.Position + _o12022 * _o12024
        local _o12026, _o12027 = Services.Workspace:Raycast(_o12025, Vector3.new(0, -12, 0), _o12017), _o12024 * math.cos(math.rad(_o12021))
        if _o12026 and _o12027 > _o12019 then
          _o12018 = Vector3.new(_o12025.X, _o12026.Position.Y + 3, _o12025.Z)
          _o12019 = _o12027
        end
      end
    end
    return _o12018
  end
  function _o10084.WalkLineOfSight(_o12028, _o12029, _o12030)
    local _o12031 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    local _o12032 = _o12031 and Utility:GetHumanoid()
    if not _o12032 then
      return false
    end
    local _o12033, _o12034, _o12035 = os.clock(), os.clock(), math.huge
    while _o12031.Parent and os.clock() - _o12033 < _o12030 do
      local _o12036 = ((_o12029 - _o12031.Position) * Vector3.new(1, 0, 1)).Magnitude
      if _o12036 <= 3 then
        return true
      end
      if _o12036 < _o12035 - 1 then
        _o12035 = _o12036
        _o12034 = os.clock()
      elseif os.clock() - _o12034 > 3 then
        _o12032.Jump = true
        _o12034 = os.clock()
      end
      local _o12037 = _o12028:GetOpenPoint(_o12029)
      if _o12037 then
        _o12028:WalkTo(_o12037, _o12036 > 10 and 6 or 2, 4)
      else
        _o12032.Jump = true
        task.wait(0.29999999999999999)
      end
    end
    return false
  end
  function _o10084.FollowAnchor(_o12038, _o12039, _o12040, _o12041)
    local _o12042 = (_o12040.Position - _o12041) * Vector3.new(1, 0, 1)
    if _o12042.Magnitude < 0.5 then
      return _o12041
    end
    local _o12043 = _o12041 + _o12042.Unit * math.min(_o12042.Magnitude, 3)
    _o12039.Goal = Vector3.new(_o12043.X, _o12039.Goal.Y, _o12043.Z)
    return _o12043
  end
  function _o10084.OpenDialogueRising(_o12044, _o12045, _o12046, _o12047, _o12048, _o12049)
    local _o12050, _o12051 = _o12046.Goal, os.clock()
    repeat
      if _o12048 and _o12048.Parent then
        _o12050 = _o12044:FollowAnchor(_o12046, _o12048, _o12050)
      end
      if _o12045 and _o12045.Parent then
        fireproximityprompt(_o12045, 8)
      else
        Utility:SendKey("E")
      end
      task.wait(0.29999999999999999)
      if not _o12044:IsDialogueOpen() and _o12046.Goal.Y < _o12050.Y + _o12046.Depth then
        _o12046.Goal = _o12046.Goal + Vector3.new(0, 1, 0)
      end
    until _o12044:IsDialogueOpen() or os.clock() - _o12051 > (_o12047 or 15)
    if not _o12049 or not _o12044:IsDialogueOpen() then
      _o12046.Goal = _o12050
    end
    return _o12044:IsDialogueOpen()
  end
  function _o10084.OpenSelfDialogue(_o12052, _o12053, _o12054)
    if _o12053 then
      return _o12052:OpenDialogueRising(_o12052:GetSelfPrompt(), _o12053, _o12054)
    end
    return _o12052:OpenDialogue(_o12052:GetSelfPrompt(), _o12054)
  end
  function _o10084.WipeCharacter(_o12055, _o12056, _o12057, _o12058, _o12059)
    if game.PlaceId ~= _o12055.PlaceIds.Depths then
      MemoryLibrary:Set("Wiping", true)
      MemoryLibrary:Set("DataSlot", Utility:GetPlayer():GetAttribute("DataSlot"))
      _o12055:ReturnToMenu()
      _o12055:HopThroughMenu("DataSlot")
    end
    local _o12060 = _o12055:DieInDepths(30)
    if _o12060 ~= "Afterlife" then
      return _o12060 == "Teleporting"
    end
    task.wait(5)
    local _o12061, _o12062, _o12063 = _o12055:ReachSelfNpc(_o12057, _o12058, 90, _o12059)
    _o12056:Set(_o12062)
    local _o12064 = _o12061 and _o12055:CompleteAfterlife(30, _o12063)
    _o12056.Release()
    if not _o12064 then
      _o12055:HopThroughMenu("DepthsWipeSafeDataSlot", "Afterlife didn't finish, rejoining to retry...")
    end
    return true
  end
  function _o10084.GetPickEntry(_o12065, _o12066, _o12067)
    local _o12068 = _o10091(_o10090(), "CharacterCreator", "Windows", "Flaws", "FlawSheet", "Container", _o12066 .. "Scroll")
    for _o12069, _o12070 in ipairs(_o12068 and _o12068:GetChildren() or {}) do
      if _o12070:IsA("TextButton") and _o12070.Name:match("^%d*(.+)$") == _o12067 then
        return _o12070, _o12068
      end
    end
    return nil
  end
  function _o10084.IsPicked(_o12071, _o12072, _o12073)
    local _o12074, _o12075 = _o12071:GetPickEntry(_o12072, _o12073)
    local _o12076 = _o12074 and _o12074:FindFirstChild("Pick")
    if not _o12076 then
      return false
    end
    local _o12077, _o12078 = 0, 0
    for _o12079, _o12080 in ipairs(_o12075:GetChildren()) do
      local _o12081 = _o12080:IsA("TextButton") and _o12080:FindFirstChild("Pick")
      if _o12081 then
        _o12078 = _o12078 + 1
        _o12077 = _o12077 + (_o10088(_o12081) == _o10088(_o12076) and 1 or 0)
      end
    end
    return _o12077 * 2 < _o12078
  end
  function _o10084.CreepTo(_o12082, _o12083)
    local _o12084 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if not _o12084 then
      return false
    end
    return _o12082:MoveTo(_o12083, 14)
  end
  function _o10084.GetFightHeight(_o12085, _o12086)
    local _o12087 = _o12086 and _o12086:FindFirstChild("HumanoidRootPart")
    return _o12087 and _o12087.Position.Y + 25 or nil
  end
  function _o10084.PinRoot(_o12088, _o12089)
    local _o12090 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    local _o12091 = _o12090 and Utility:GetHumanoid()
    if not _o12091 then
      return nil
    end
    return Services.RunService.RenderStepped:Connect(function()
      if _o12090.Parent then
        _o12091:ChangeState(Enum.HumanoidStateType.Landed)
        _o12090.AssemblyLinearVelocity = Vector3.zero
        _o12090.CFrame = CFrame.new(_o12089.Goal) * _o12090.CFrame.Rotation
      end
    end)
  end
  function _o10084.BurrowTo(_o12092, _o12093, _o12094, _o12095, _o12096)
    local _o12097 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    local _o12098 = _o12097 and Utility:GetHumanoid()
    if not _o12098 or not _o12092.BypassReady then
      return false, nil, nil
    end
    local _o12099, _o12100, _o12101 = _o12093.Position - Vector3.new(0, _o12095, 0), math.min(_o12092:GetTravelSpeed(_o12094), 230), _o12097.Position
    local _o12102 = {_o12099}
    if ((_o12099 - _o12101) * Vector3.new(1, 0, 1)).Magnitude > 4 then
      local _o12103 = math.max(math.min(_o12101.Y, _o12099.Y) - (_o12096 or 10), Services.Workspace.FallenPartsDestroyHeight + 25)
      _o12102 = {Vector3.new(_o12101.X, _o12103, _o12101.Z), Vector3.new(_o12099.X, _o12103, _o12099.Z), _o12099}
    end
    local _o12104, _o12105 = 0, _o12101
    for _o12106, _o12107 in ipairs(_o12102) do
      _o12104 = _o12104 + (_o12107 - _o12105).Magnitude
      _o12105 = _o12107
    end
    local _o12108 = os.clock() + _o12104 / math.min(_o12100, 38) + 10
    for _o12109, _o12110 in ipairs(_o12102) do
      while _o12097.Parent and (_o12110 - _o12097.Position).Magnitude > 0.5 and os.clock() < _o12108 do
        local _o12111, _o12112 = Services.RunService.RenderStepped:Wait(), _o12097.Position
        local _o12113, _o12114 = math.min(_o12100 * _o12111, 1.8999999999999999), _o12110 - _o12112
        local _o12115 = _o12114.Magnitude > _o12113 and _o12112 + _o12114.Unit * _o12113 or _o12110
        _o12098:ChangeState(Enum.HumanoidStateType.Landed)
        _o12097.AssemblyLinearVelocity = Vector3.zero
        _o12097.CFrame = CFrame.new(_o12115) * _o12097.CFrame.Rotation
      end
    end
    if not _o12097.Parent then
      return false, nil, nil
    end
    local _o12116 = {Goal = _o12099, Depth = _o12095}
    return true, _o12092:CreateBurrowHold(_o12116), _o12116
  end
  function _o10084.CreateBurrowHold(_o12117, _o12118)
    local _o12119 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    local _o12120 = _o12119 and _o12117:PinRoot(_o12118)
    if not _o12120 then
      return nil
    end
    local _o12121 = false
    return function(_o12122)
      if _o12121 then
        return
      end
      _o12121 = true
      _o12120:Disconnect()
      if _o12122 then
        return
      end
      task.spawn(function()
        local _o12123, _o12124 = Vector3.new(_o12118.Goal.X, _o12117:GetGroundHeight(_o12118.Goal, _o12118.Goal.Y + _o12118.Depth + 8) + 2, _o12118.Goal.Z), os.clock() + 2
        while _o12119.Parent and (_o12123 - _o12119.Position).Magnitude > 0.5 and os.clock() < _o12124 do
          local _o12125, _o12126 = Services.RunService.RenderStepped:Wait(), _o12123 - _o12119.Position
          _o12119.CFrame = CFrame.new(_o12119.Position + _o12126.Unit * math.min(200 * _o12125, 1.8999999999999999, _o12126.Magnitude)) * _o12119.CFrame.Rotation
          _o12119.AssemblyLinearVelocity = Vector3.zero
        end
      end)
    end
  end
  function _o10084.GetDiluvianArena(_o12127)
    return Services.Workspace:FindFirstChild("Bathysphere")
  end
  function _o10084.GetDiluvianFloor(_o12128, _o12129)
    local _o12130 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    local _o12131 = _o12130 and _o12128:FindNpcNear("BathysphereMechanism", _o12130.Position, 2000)
    local _o12132, _o12133, _o12134 = _o12131 and _o12128:GetNpcPosition(_o12131).Y, 0
    for _o12135, _o12136 in ipairs(_o12132 and _o12129:GetDescendants() or {}) do
      local _o12137 = _o12136:IsA("BasePart") and _o12136.Position.Y + _o12136.Size.Y / 2
      local _o12138 = _o12137 and _o12136.Size.X * _o12136.Size.Z
      if _o12138 and _o12137 <= _o12132 + 2 and _o12137 >= _o12132 - 8 and _o12138 > _o12133 then
        _o12134, _o12133 = _o12136, _o12138
      end
    end
    return _o12134
  end
  function _o10084.GetDiluvianStandPoint(_o12139, _o12140, _o12141, _o12142)
    local _o12143, _o12144, _o12145, _o12146 = _o12140.CFrame:PointToObjectSpace(_o12141), math.max(_o12140.Size.X / 2 - 4, 0), math.max(_o12140.Size.Z / 2 - 4, 0), _o12140.Size.Y / 2 - math.min(_o12142, _o12140.Size.Y - 4)
    return _o12140.CFrame:PointToWorldSpace(Vector3.new(math.clamp(_o12143.X, -_o12144, _o12144), _o12146, math.clamp(_o12143.Z, -_o12145, _o12145)))
  end
  function _o10084.GetDiluvianMobs(_o12147, _o12148)
    local _o12149 = {}
    for _o12150, _o12151 in ipairs(Services.Workspace.Live:GetChildren()) do
      if _o12147:IsMob(_o12151) and _o12151:FindFirstChildOfClass("Humanoid") and _o12147:IsMobAlive(_o12151, _o12148.Position.Y - _o12148.Size.Y) then
        table.insert(_o12149, _o12151)
      end
    end
    return _o12149
  end
  function _o10084.PickDiluvianTarget(_o12152, _o12153, _o12154, _o12155, _o12156)
    if _o12154 and table.find(_o12153, _o12154) then
      return _o12154
    end
    local _o12157, _o12158 = math.huge
    for _o12159, _o12160 in ipairs(_o12153) do
      local _o12161, _o12162 = _o12160:FindFirstChildOfClass("Humanoid"), _o10096(_o12160.HumanoidRootPart.Position, _o12155)
      local _o12163 = _o12161 and _o12161.Health or 0
      local _o12164 = _o12156 == "Lowest HP" and _o12163 or _o12156 == "Highest HP" and -_o12163 or _o12156 == "Furthest" and -_o12162 or _o12162
      if _o12164 < _o12157 then
        _o12158, _o12157 = _o12160, _o12164
      end
    end
    return _o12158
  end
  function _o10084.GetDiluvianAim(_o12165, _o12166)
    local _o12167 = _o12166.Target and _o12166.Target.Parent and _o12166.Target:FindFirstChild("HumanoidRootPart")
    return _o12167 and _o12165:GetLeadPosition(_o12167, 0, 150) or nil
  end
  function _o10084.GetDiluvianBombRange(_o12168, _o12169)
    local _o12170 = _o12169:FindFirstChild("BombIndicator", true)
    if not _o12170 or not _o12170:IsA("BasePart") then
      return 20
    end
    return math.max(_o12170.Size.X, _o12170.Size.Y, _o12170.Size.Z) / 2
  end
  function _o10084.GetDiluvianCenter(_o12171, _o12172)
    local _o12173, _o12174 = Vector3.zero, 0
    for _o12175, _o12176 in ipairs(Services.Workspace.NPCs:GetChildren()) do
      if _o12176.Name == "BathysphereMechanism" and _o12176:IsA("Model") then
        _o12173, _o12174 = _o12173 + _o12171:GetNpcPosition(_o12176), _o12174 + 1
      end
    end
    return _o12174 > 0 and _o12173 / _o12174 or _o12172.Position
  end
  function _o10084.GetDiluvianSpawnSide(_o12177, _o12178, _o12179, _o12180)
    local _o12181 = (_o12180 - _o12178.Center) * Vector3.new(1, 0, 1)
    _o12178.EntrySide = _o12178.EntrySide or (_o12181.Magnitude > 1 and _o12181.Unit or Vector3.xAxis)
    for _o12182, _o12183 in ipairs(_o12179) do
      local _o12184 = (_o12183.HumanoidRootPart.Position - _o12178.Center) * Vector3.new(1, 0, 1)
      if not _o12178.Seen[_o12183] and _o12184.Magnitude > 1 then
        _o12178.SpawnSum = _o12178.SpawnSum + _o12184.Unit
      end
      _o12178.Seen[_o12183] = true
    end
    return _o12178.SpawnSum.Magnitude > 0.5 and _o12178.SpawnSum.Unit or _o12178.EntrySide
  end
  function _o10084.GetDiluvianShotPoint(_o12185, _o12186, _o12187, _o12188)
    local _o12189 = (_o12187 - _o12186) * Vector3.new(1, 0, 1)
    if _o12189.Magnitude < 0.5 then
      return _o12186
    end
    return _o12186 + _o12189.Unit * math.min(_o12188, _o12189.Magnitude)
  end
  function _o10084.GetDiluvianHazards(_o12190, _o12191, _o12192, _o12193)
    local _o12194, _o12195 = {{Position = _o12191.Center, Radius = _o12192}}, math.max(_o12191.Floor.Size.X, _o12191.Floor.Size.Z)
    for _o12196 = #_o12191.Bombs, 1, -1 do
      local _o12197 = _o12191.Bombs[_o12196]
      if not _o12197:IsDescendantOf(Services.Workspace) then
        table.remove(_o12191.Bombs, _o12196)
      elseif _o10096(_o12197.Position, _o12191.Floor.Position) <= _o12195 then
        table.insert(_o12194, {Position = _o12197.Position, Radius = math.max(_o12191.BombRange, _o12197.Size.X / 2, _o12197.Size.Z / 2) + _o12193})
      end
    end
    for _o12198, _o12199 in pairs(_o12191.Threats) do
      local _o12200 = _o12198.Parent and _o12198:FindFirstChild("HumanoidRootPart")
      if _o12200 then
        table.insert(_o12194, {Position = _o12200.Position, Radius = _o12199})
      end
    end
    return _o12194
  end
  function _o10084.AvoidDiluvianHazards(_o12201, _o12202, _o12203, _o12204, _o12205)
    for _o12206 = 1, 3 do
      for _o12207, _o12208 in ipairs(_o12204) do
        local _o12209 = (_o12203 - _o12208.Position) * Vector3.new(1, 0, 1)
        local _o12210 = _o12209.Magnitude > 0.10000000000000001 and _o12209.Unit or Vector3.xAxis
        if _o12209.Magnitude < _o12208.Radius then
          _o12203 = _o12201:GetDiluvianStandPoint(_o12202, _o12208.Position + _o12210 * _o12208.Radius, _o12205)
          if _o10096(_o12203, _o12208.Position) < _o12208.Radius - 1 then
            _o12203 = _o12201:GetDiluvianStandPoint(_o12202, _o12208.Position - _o12210 * _o12208.Radius, _o12205)
          end
        end
      end
    end
    return _o12203
  end
  function _o10084.BuildNameWatch(_o12211, _o12212, _o12213, _o12214)
    for _o12215, _o12216 in ipairs(_o12212:GetDescendants()) do
      if _o12216:IsA("BasePart") and _o12216.Name:find(_o12213, 1, true) then
        table.insert(_o12214, _o12216)
      end
    end
    local _o12218 = _o12212.DescendantAdded:Connect(function(_o12217)
      if _o12217:IsA("BasePart") and _o12217.Name:find(_o12213, 1, true) then
        table.insert(_o12214, _o12217)
      end
    end)
    return function()
      _o12218:Disconnect()
    end
  end
  function _o10084.BuildCameraAim(_o12219, _o12220)
    local _o12221, _o12222 = "NonomyCameraAim", Utility:GetPlayer():GetMouse()
    local _o12223 = _o12222.TargetFilter
    _o12222.TargetFilter = _o12220.Filter
    Services.RunService:BindToRenderStep(_o12221, Enum.RenderPriority.Last.Value, function()
      local _o12224, _o12225 = Utility:GetCamera(), Utility:GetCharacterTimeout()
      local _o12226, _o12227 = _o12225 and _o12225:FindFirstChild("Head"), _o12220.Part
      if not _o12224 or not _o12226 or not _o12227 or not _o12227.Parent then
        return
      end
      local _o12228 = _o12219:GetLeadPosition(_o12227, 0, _o12220.Speed)
      local _o12229 = _o12228 - _o12226.Position
      if _o12229.Magnitude <= _o12220.Lead + 1 then
        return
      end
      local _o12230 = CFrame.lookAt(_o12226.Position + _o12229.Unit * _o12220.Lead, _o12228)
      _o12224.CFrame = _o12230
      _o12224.CFrame = _o12230 * CFrame.lookAt(Vector3.zero, _o12230:VectorToObjectSpace(_o12222.UnitRay.Direction)):Inverse()
    end)
    return function()
      pcall(Services.RunService.UnbindFromRenderStep, Services.RunService, _o12221)
      _o12222.TargetFilter = _o12223
    end
  end
  function _o10084.BuildRootFollow(_o12231, _o12232)
    local _o12236, _o12237 = false, Services.RunService.RenderStepped:Connect(function(_o12233)
      local _o12234 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      local _o12235 = _o12234 and Utility:GetHumanoid()
      if not _o12235 or not _o12232.Goal then
        return
      end
      _o12235:ChangeState(Enum.HumanoidStateType.Landed)
      _o12234.AssemblyLinearVelocity = Vector3.zero
      _o12231:StepRoot(_o12234, _o12232.Goal, _o12231:GetTravelSpeed(_o12232.Speed) * _o12233)
    end)
    return function(_o12238)
      if _o12236 then
        return
      end
      _o12236 = true
      _o12237:Disconnect()
      local _o12239 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if _o12238 or not _o12239 or not _o12232.Surface then
        return
      end
      task.spawn(function()
        local _o12240 = os.clock() + 3
        while _o12239.Parent and _o12239.Position.Y < _o12232.Surface - 0.5 and os.clock() < _o12240 do
          Services.RunService.RenderStepped:Wait()
          _o12239.AssemblyLinearVelocity = Vector3.zero
          _o12231:StepRoot(_o12239, Vector3.new(_o12239.Position.X, _o12232.Surface, _o12239.Position.Z), 1.8999999999999999)
        end
      end)
    end
  end
  function _o10084.CreateDiluvianRun(_o12241, _o12242, _o12243)
    return {Arena = _o12242, Follow = {Depth = 6.5, Speed = _o12243}, Aim = {Filter = _o12242, Lead = 4, Speed = 150}, Level = _o12241:CreateLevelState({"WeaponDamage", "Health"}), Threats = setmetatable({}, {__mode = "k"}), Bombs = {}, Seen = setmetatable({}, {__mode = "k"}), Looted = setmetatable({}, {__mode = "k"}), Void = {Names = {}, Active = false, NextTry = 0, Owned = setmetatable({}, {__mode = "k"}), Logged = setmetatable({}, {__mode = "k"}), Moved = setmetatable({}, {__mode = "k"}), Tries = setmetatable({}, {__mode = "k"})}, SpawnSum = Vector3.zero, BombRange = _o12241:GetDiluvianBombRange(_o12242), LastMob = os.clock(), NextShot = 0, NextStart = 0, Shot = {}, NextEquip = 0, NextFloor = 0, NextLevel = 0, Misses = 0, Wave = _o12241:GetDiluvianStartWave(_o12241:GetLevel()) - 1, AimUntil = 0}
  end
  function _o10084.MatchesMobName(_o12244, _o12245, _o12246)
    local _o12247 = _o12245.Name:lower()
    for _o12248, _o12249 in ipairs(_o12246) do
      if _o12247:find(_o12249, 1, true) then
        return true
      end
    end
    return false
  end
  function _o10084.BuildNamedMobVoid(_o12250, _o12251)
    _o12250:SetupVoidCollisionGroup()
    local _o12252, _o12253 = setmetatable({}, {__mode = "k"}), _o12250:SetPhysicsSleep(false)
    local _o12263 = Services.RunService.Heartbeat:Connect(function()
      if not Utility:GetCharacterTimeout() or not _o12250:IsCharacterUnattached() then
        return
      end
      local _o12254 = Services.Workspace.FallenPartsDestroyHeight + 100
      for _o12255, _o12256 in ipairs(Services.Workspace.Live:GetChildren()) do
        local _o12257 = false
        repeat
          if not _o12250:IsMob(_o12256) or not _o12250:IsVoidTarget(_o12256, true) or not _o12250:MatchesMobName(_o12256, _o12251.Names) then
            _o12257 = true
            break
          end
          local _o12258 = 0
          if _o12251.Active then
            _o12250:ExpandSimulationRadius()
          end
          for _o12259, _o12260 in ipairs(_o12256:GetChildren()) do
            local _o12261 = false
            repeat
              if not _o12260:IsA("BasePart") then
                _o12261 = true
                break
              end
              local _o12262 = _o12251.Active and _o12250:CreateRetainer(_o12260)
              if _o12262 then
                _o12252[_o12262] = true
              end
              if not _o12250:HasNetworkOwnership(_o12260) then
                _o12261 = true
                break
              end
              _o12258 = _o12258 + 1
              if _o12251.Active then
                _o12250:StripMobMovers(_o12260, false)
                _o12260.AssemblyLinearVelocity = Vector3.new(0, -12000, 0)
                _o12260.CFrame = CFrame.new(_o12260.Position.X, _o12254, _o12260.Position.Z)
                pcall(sethiddenproperty, _o12260, "NetworkIsSleeping", false)
              end
              _o12261 = true
            until true
            if not _o12261 then
              break
            end
          end
          _o12251.Owned[_o12256] = _o12258
          _o12251.Moved[_o12256] = _o12251.Moved[_o12256] or _o12251.Active and _o12258 > 0 or nil
          _o12257 = true
        until true
        if not _o12257 then
          break
        end
      end
    end)
    return function()
      _o12263:Disconnect()
      _o12250:SetPhysicsSleep(_o12253)
      for _o12264 in pairs(_o12252) do
        _o12264:Destroy()
      end
    end
  end
  function _o10084.PickDiluvianVoidMob(_o12265, _o12266, _o12267, _o12268)
    for _o12269, _o12270 in ipairs(_o12267) do
      if _o12265:MatchesMobName(_o12270, _o12266.Names) and (_o12266.Tries[_o12270] or 0) < _o12268 then
        return _o12270
      end
    end
    return nil
  end
  function _o10084.StepDiluvianVoid(_o12271, _o12272, _o12273, _o12274)
    local _o12275 = _o12272.Mob
    _o12272.Names = {"angel", "deepknight"}
    _o12271:LogDiluvianVoid(_o12272, _o12273, _o12274)
    if _o12275 and not table.find(_o12273, _o12275) then
      _o12272.Mob, _o12272.Until, _o12272.Active, _o12272.NextTry = nil, nil, false, os.clock() + 2
      return nil
    end
    if _o12275 then
      local _o12276 = _o12271:AttachCFrame(_o12275, CFrame.new(0, 0, 3))
      if _o12276 and not _o12272.Until and (_o12276.Position - _o12274).Magnitude <= 5 then
        _o12272.Until = os.clock() + 1.5
      end
      if _o12276 and os.clock() < (_o12272.Until or _o12272.Started + 3) then
        return _o12276.Position
      end
      _o12272.Tries[_o12275] = (_o12272.Tries[_o12275] or 0) + 1
      _o12272.Mob, _o12272.Until, _o12272.Active, _o12272.NextTry = nil, nil, false, os.clock() + 2
      return nil
    end
    if os.clock() < _o12272.NextTry or _o12271:GetHealthFraction() < 0.5 then
      return nil
    end
    _o12275 = _o12271:PickDiluvianVoidMob(_o12272, _o12273, 2)
    local _o12277 = _o12275 and _o12271:AttachCFrame(_o12275, CFrame.new(0, 0, 3))
    if not _o12277 then
      return nil
    end
    _o12272.Mob, _o12272.Started, _o12272.Until, _o12272.Active = _o12275, os.clock(), nil, true
    return _o12277.Position
  end
  function _o10084.BuildDiluvianHold(_o12278, _o12279)
    local _o12281, _o12282 = {_o12278:BuildRootFollow(_o12279.Follow), _o12278:BuildCameraAim(_o12279.Aim), _o12278:BuildNameWatch(Services.Workspace, "Bomb", _o12279.Bombs), _o12278:BuildNamedMobVoid(_o12279.Void), _o12278:BuildMouseRedirect(function()
      return _o12278:GetDiluvianAim(_o12279)
    end)}, _o12278:TrackEffects(function(_o12280)
        if _o12280.Class == "LandedLightAttack" then
          _o12279.LastHit = os.clock()
        end
      end)
    return function(_o12283)
      _o12282:Disconnect()
      _o12278:SetActionHeld("LightAttack", false)
      for _o12284, _o12285 in ipairs(_o12281) do
        _o12285(_o12283)
      end
    end
  end
  function _o10084.HasLootRules(_o12286, _o12287)
    local _o12288 = _o12287.All or #_o12287.Names > 0 or next(_o12287.Stats) ~= nil
    for _o12289, _o12290 in pairs(_o12287.Always) do
      _o12288 = _o12288 or _o12290 == true
    end
    return _o12288 == true
  end
  function _o10084.DescribeTool(_o12291, _o12292, _o12293)
    local _o12294, _o12295 = _o12292:FindFirstChild("Rarity") or _o12292:FindFirstChild("SellRarity"), tostring(_o12292:GetAttribute("EqpSlot") or ""):lower()
    local _o12296 = {Name = tostring(_o12292:GetAttribute("DisplayName") or _o12292.Name:gsub("[^:]*:", ""):gsub("%$[^%$]*", "")), Rarity = _o12294 and _o12294:IsA("StringValue") and _o12294.Value or _o12292:GetAttribute("Rarity") or _o12292:GetAttribute("SellRarity") or "Common", Stats = tostring(_o12292:GetAttribute("RichStats") or ""):gsub("<[^>]+>", ""), Type = _o12293 == "Weapons" and "Weapons" or nil}
    _o12296.Type = _o12296.Type or _o12291:GetEquipmentType(_o12296.Name)
    for _o12297, _o12298 in pairs({head = "Headwear", arm = "Arms", leg = "Legs", face = "Facewear", ear = "Earrings", neck = "Neckwear", ring = "Rings"}) do
      if not _o12296.Type and _o12295:find(_o12297, 1, true) then
        _o12296.Type = _o12298
      end
    end
    return _o12296
  end
  function _o10084.IsLootKept(_o12299, _o12300, _o12301)
    local _o12302, _o12303 = _o12300.Name:lower(), _o12300.Type and _o12301.Stats[_o12300.Type]
    if _o12301.Always["Relics"] and _o12300.Rarity == "Relic" or _o12301.Always["Kyrsan Medallions"] and _o12302:find("kyrsan medallion", 1, true) then
      return true
    end
    if _o12301.Always["Legendary Weapons"] and _o12300.Rarity == "Legendary" and _o12300.Type == "Weapons" then
      return true
    end
    if _o12301.Always["Deep Gems"] and _o12300.Rarity == "Mythic" and _o12302:find("gem", 1, true) and not _o12302:find("vibrant gem", 1, true) then
      return true
    end
    for _o12304, _o12305 in ipairs(_o12301.Always["Enchant Stones"] and (_o12300.Rarity == "Legendary" or _o12300.Rarity == "Enchant") and _o12299.Enchants or {}) do
      if _o12300.Name:find(_o12305, 1, true) then
        return true
      end
    end
    for _o12306, _o12307 in ipairs(_o12301.Names) do
      if _o12302:find(_o12307, 1, true) then
        return true
      end
    end
    if _o12303 and _o12299:MatchesStats(_o12300.Stats, _o12303.Checks, _o12303.Strict) then
      return true
    end
    return _o12301.Rarities[_o12300.Rarity] == true
  end
  function _o10084.GetSellableTools(_o12308, _o12309, _o12310)
    local _o12311, _o12312 = {}, Utility:GetUserBackpack()
    for _o12313, _o12314 in ipairs(_o12309:GetDescendants()) do
      local _o12315 = _o12314:IsA("GuiObject") and _o12314.Visible and _o12314:GetAttribute("ToolName")
      for _o12316, _o12317 in ipairs(_o12315 and not _o12310[_o12315] and _o12312:GetChildren() or {}) do
        if _o12317.Name == _o12315 and _o12317:IsA("Tool") and (_o12317:FindFirstChild("Sellable") or _o12317:FindFirstChild("Droppable")) then
          table.insert(_o12311, _o12317)
        end
      end
    end
    return _o12311
  end
  function _o10084.ConfirmSale(_o12318, _o12319)
    local _o12320
    _o12318:Retry(nil, function()
      _o12320 = _o10091(_o10090(), "ChoicePrompt", "ChoiceFrame", "DescSheet", "Yes")
      return _o12320 ~= nil
    end, nil, _o12319)
    if _o12320 then
      Utility:VirtualInputMachineClick(_o12320)
      task.wait(1)
    end
    return _o12320 ~= nil
  end
  function _o10084.SellBackpack(_o12321, _o12322)
    local _o12323, _o12324, _o12325, _o12326, _o12327, _o12328 = _o12321:GetRequest("SellItem"), _o10091(_o10090(), "BackpackGui", "LeftFrame", "BackpackFrame", "ScrollingFrame"), _o12321:GetPlayerData(), {}, 0, 0
    if not _o12323 or not _o12324 then
      return nil, nil
    end
    for _o12329, _o12330 in pairs(_o12325 and type(_o12325.SlotData) == "table" and _o12325.SlotData or {}) do
      _o12326[tostring(_o12330)] = true
    end
    for _o12331, _o12332 in ipairs({"Equipment", "Weapons", "Miscellaneous", "Materials"}) do
      local _o12333, _o12334 = _o12324:FindFirstChild(_o12332), {}
      for _o12335, _o12336 in ipairs(_o12333 and _o12333.Visible and _o12321:GetSellableTools(_o12333, _o12326) or {}) do
        local _o12337 = _o12321:DescribeTool(_o12336, _o12332)
        if _o12322 and _o12321:IsLootKept(_o12337, _o12322) then
          _o12328 = _o12328 + 1
        elseif #_o12334 < 100 then
          table.insert(_o12334, _o12336)
        end
      end
      if #_o12334 > 0 then
        _o12327 = _o12327 + #_o12334
        _o12323:FireServer("BatchSell", _o12334)
        _o12321:ConfirmSale(2)
        task.wait(0.5)
      end
    end
    return _o12327, _o12328
  end
  function _o10084.GlideTo(_o12338, _o12339, _o12340)
    local _o12341 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    local _o12342 = _o12341 and Utility:GetHumanoid()
    if not _o12342 then
      return false
    end
    local _o12343 = _o12338:GetTravelSpeed(_o12340)
    local _o12344 = os.clock() + (_o12339 - _o12341.Position).Magnitude / math.min(_o12343, 38) + 10
    while _o12341.Parent and (_o12339 - _o12341.Position).Magnitude > 0.5 and os.clock() < _o12344 do
      local _o12345 = Services.RunService.RenderStepped:Wait()
      _o12342:ChangeState(Enum.HumanoidStateType.Landed)
      _o12341.AssemblyLinearVelocity = Vector3.zero
      _o12338:StepRoot(_o12341, _o12339, _o12343 * _o12345)
    end
    return _o12341.Parent ~= nil and (_o12339 - _o12341.Position).Magnitude <= 0.5
  end
  function _o10084.SellAtCastleLight(_o12346, _o12347, _o12348)
    local _o12349, _o12350, _o12351 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), _o12346:GetAreaPosition("Castle Light"), "Antiquarian"
    if not _o12349 or not _o12350 then
      return nil, nil
    end
    local _o12352 = _o12346:FindNpcNear(_o12351, _o12350, 3000)
    if not _o12352 then
      _o12346:GlideTo(_o12350, _o12347)
      _o12352 = _o12346:WaitForNpc(_o12351, _o12350, 3000, 20)
    end
    if not _o12352 then
      return nil, nil
    end
    local _o12353 = _o12346:GetNpcPosition(_o12352)
    local _o12354 = (_o12349.Position - _o12353) * Vector3.new(1, 0, 1)
    _o12346:GlideTo(_o12353 + (_o12354.Magnitude > 0.10000000000000001 and _o12354.Unit or Vector3.xAxis) * 4, _o12347)
    if not _o12346:OpenDialogue(_o12352:FindFirstChild("InteractPrompt", true), 15) or not _o12346:RunDialogue({}, _o12346.Dialogues.Antiquarian.End, 15) then
      _o12346:ExitDialogue()
      return nil, nil
    end
    task.wait(1)
    local _o12355, _o12356 = _o12346:SellBackpack(_o12348)
    _o12346:ExitDialogue()
    task.wait(1)
    return _o12355, _o12356
  end
  function _o10084.CountLootChoices(_o12357)
    local _o12358, _o12359 = _o12357:GetLootPrompt()
    local _o12360 = 0
    for _o12361, _o12362 in ipairs(_o12359 and _o12359:GetChildren() or {}) do
      if _o12362:IsA("TextButton") and _o12362.AutoButtonColor then
        _o12360 = _o12360 + 1
      end
    end
    return _o12360
  end
  function _o10084.WaitForLoot(_o12363, _o12364, _o12365)
    local _o12366, _o12367, _o12368 = os.clock(), os.clock(), -1
    while _o10090():FindFirstChild("ChoicePrompt") and os.clock() - _o12366 < _o12365 do
      local _o12369 = _o12363:CountLootChoices()
      if _o12369 ~= _o12368 then
        _o12368, _o12367 = _o12369, os.clock()
      elseif os.clock() - _o12367 >= _o12364 then
        break
      end
      task.wait(0.10000000000000001)
    end
    local _o12370 = _o12363:GetLootPrompt()
    if _o12370 then
      _o12370:FireServer("EXIT")
    end
    return _o12368
  end
  function _o10084.GetDiluvianChest(_o12371, _o12372)
    for _o12373, _o12374 in ipairs(_o12371:GetChests(_o12372.Center, math.max(_o12372.Floor.Size.X, _o12372.Floor.Size.Z))) do
      if (_o12372.Looted[_o12374] or 0) < 2 then
        return _o12374
      end
    end
    return nil
  end
  function _o10084.LootDiluvianChest(_o12375, _o12376, _o12377)
    local _o12378, _o12379 = _o12377:FindFirstChild("InteractPrompt", true), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if not _o12378 or not _o12379 then
      return false, -1
    end
    local _o12380 = _o12376.Follow.Goal
    _o12376.Follow.Goal = _o12377:GetPivot().Position + Vector3.new(0, 3, 0)
    _o12375:Retry(function()
      if (_o12376.Follow.Goal - _o12379.Position).Magnitude <= 6 then
        pcall(fireproximityprompt, _o12378)
      end
    end, function()
          return not _o12379.Parent or not _o12377.Parent or _o10090():FindFirstChild("ChoicePrompt") ~= nil
        end, 0.29999999999999999, 15)
    local _o12381 = _o10090():FindFirstChild("ChoicePrompt") ~= nil
    local _o12382 = _o12381 and _o12375:WaitForLoot(2, 15) or -1
    _o12376.Follow.Goal = _o12380
    return _o12381, _o12382
  end
  function _o10084.GetDiluvianSettings(_o12383, _o12384)
    return {Flags = {Enable_Auto_Loot = true, Auto_Close_Chest = true, Enable_Noclip = true, Enable_Fall_Damage_Change = true, Enable_No_Enforcer_Pull = true, Enable_Bow_Air_Shots = true, Enable_Silent_Aim = false, Enable_Auto_Parry = false, Noclip_Camera = true, Loot_All = _o12384 or nil}, Options = {Fall_Damage_Type = "No Fall Damage", Loot_All_Rarities = _o12384 and {} or nil}}
  end
  function _o10084.IsBowMissing(_o12385, _o12386)
    if _o12385:IsWeaponEquipped() and not _o12385:HasEffect("HasBow") then
      _o12386.NoBowSince = _o12386.NoBowSince or os.clock()
    else
      _o12386.NoBowSince = nil
    end
    return _o12386.NoBowSince ~= nil and os.clock() - _o12386.NoBowSince >= 3
  end
  function _o10084.SendDialogueWords(_o12387, _o12388, _o12389, _o12390)
    local _o12391 = {}
    _o12387:Retry(nil, function()
      _o12391 = _o12387:GetOrderedDialogueChoices()
      return #_o12391 > 0 or not _o12387:IsDialogueOpen()
    end, nil, _o12390)
    local _o12392 = _o12391[math.min(_o12389, #_o12391)]
    for _o12393 = #_o12391, 1, -1 do
      for _o12394, _o12395 in ipairs(_o12388) do
        if _o12391[_o12393]:lower():find(_o12395, 1, true) then
          _o12392 = _o12391[_o12393]
        end
      end
    end
    if not _o12392 then
      return nil
    end
    _o12387:SendDialogue({choice = _o12392})
    return _o12392
  end
  function _o10084.GetDiluvianStartWave(_o12396, _o12397)
    return _o12397 >= 20 and 11 or _o12397 >= 12 and 6 or 1
  end
  function _o10084.FindDiluvianExit(_o12398, _o12399)
    for _o12400, _o12401 in ipairs({"DungeonExit", "Exit", "Portal"}) do
      local _o12402 = _o12399:FindFirstChild(_o12401, true)
      if _o12402 and _o12402:IsA("BasePart") then
        return _o12402
      end
    end
    return nil
  end
  function _o10084.LeaveDiluvian(_o12403, _o12404)
    _o12403:StartDiluvianWave(_o12404, 2)
    local _o12405 = os.clock()
    while os.clock() - _o12405 < 45 do
      local _o12406 = Utility:GetCharacterTimeout()
      local _o12407, _o12408 = _o12406 and _o12406:FindFirstChild("Head"), _o12403:FindDiluvianExit(_o12404.Arena)
      if _o12408 and _o12407 then
        _o12404.Follow.Goal = _o12408.Position
      end
      if _o12408 and _o12407 and (_o12408.Position - _o12407.Position).Magnitude <= 12 then
        _o12403:TouchPart(_o12408, _o12407)
      end
      task.wait(0.5)
    end
    _o12404.LeaveFailed = true
    return false
  end
  function _o10084.StartDiluvianWave(_o12409, _o12410, _o12411, _o12412)
    local _o12413 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    local _o12414 = _o12413 and _o12409:FindNpcNear("BathysphereMechanism", _o12413.Position, 2000)
    local _o12415 = _o12414 and _o12414:FindFirstChild("InteractPrompt", true)
    if not _o12415 or not _o12415.Enabled then
      return false
    end
    _o12410.Follow.Goal = _o12409:GetNpcPosition(_o12414) - Vector3.new(0, 6.5, 0)
    _o12409:Retry(nil, function()
      return not _o12413.Parent or (_o12410.Follow.Goal - _o12413.Position).Magnitude <= 1
    end, nil, 15)
    if not _o12409:OpenDialogueRising(_o12415, _o12410.Follow, 10) then
      return false
    end
    local _o12416 = _o12409:SendDialogueWords(_o12412 or {}, _o12411, 5)
    _o12409:Retry(nil, function()
      return not _o12409:IsDialogueOpen()
    end, nil, 2)
    _o12409:CloseDialogue(3)
    return _o12416 ~= nil
  end
  function _o10084.DiluvianStep(_o12417, _o12418, _o12419)
    local _o12420 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if _o12417:IsKillScreenOpen() then
      _o12417:ConfirmKillScreen()
    elseif _o12417:HasDeathOption() then
      _o12417:ChooseDeathOption(6)
    end
    if (not _o12418.Floor or not _o12418.Floor.Parent) and os.clock() >= _o12418.NextFloor then
      _o12418.NextFloor = os.clock() + 1
      _o12418.Floor = _o12417:GetDiluvianFloor(_o12418.Arena)
      _o12418.Center = _o12418.Floor and _o12417:GetDiluvianCenter(_o12418.Floor)
    end
    if not _o12420 or not _o12418.Floor or not _o12418.Floor.Parent then
      _o12418.Aim.Part = nil
      return
    end
    local _o12421 = Utility:GetHumanoid()
    local _o12422, _o12423 = _o12421 and _o12421.Health or 0, _o12417:GetEffectValue("DamagedBy")
    if _o12418.Health and _o12422 < _o12418.Health - 1 and typeof(_o12423) == "Instance" and _o12423.Parent then
      _o12418.Threats[_o12423] = math.min((_o12418.Threats[_o12423] or 15) + 10, 60)
    end
    _o12418.Health = _o12422
    local _o12424, _o12425 = _o12417:GetDiluvianMobs(_o12418.Floor), _o12417:GetDiluvianHazards(_o12418, 20, 10)
    local _o12426 = _o12417:StepDiluvianVoid(_o12418.Void, _o12424, _o12420.Position)
    if #_o12424 > 0 and not _o12418.InWave then
      _o12418.InWave, _o12418.Wave = true, _o12418.Wave + 1
    elseif #_o12424 == 0 and os.clock() - _o12418.LastMob >= 1.5 then
      _o12418.InWave = false
    end
    local _o12427, _o12428 = _o12417:PickDiluvianTarget(_o12424, _o12418.Target, _o12420.Position, "Closest"), _o12418.Center + _o12417:GetDiluvianSpawnSide(_o12418, _o12424, _o12420.Position) * 20
    if _o12427 ~= _o12418.Target then
      _o12418.NextShot = math.max(_o12418.NextShot, os.clock() + 0.14999999999999999)
    end
    _o12418.Follow.Speed = 125
    _o12418.Follow.Surface = _o12418.Floor.Position.Y + _o12418.Floor.Size.Y / 2 + 3
    _o12418.Target = _o12427
    _o12418.Aim.Part = os.clock() < _o12418.AimUntil and _o12427 and _o12427.HumanoidRootPart or nil
    if os.clock() >= _o12418.NextEquip and not _o12417:IsWeaponEquipped() then
      _o12418.NextEquip = os.clock() + 1
      _o12417:KeepWeaponEquipped()
    end
    if os.clock() >= _o12418.NextLevel then
      _o12418.NextLevel = os.clock() + 0.5
      task.spawn(pcall, _o12417.LevelAttributes, _o12417, {{Key = "WeaponMedium", Cap = 25}, {Key = "Strength", Cap = 15}, {Key = "Willpower", Cap = 10}, {Key = "WeaponMedium", Cap = 75}, {Key = "Strength", Cap = 75}, {Key = "Willpower", Cap = 75}, {Key = "Agility", Cap = 75}, {Key = "Fortitude", Cap = 50}}, {"Conquer your Fears", "Bodkin Arrow", "Wyvern's Claw", "Overflowing Dam", "Lose Your Mind", "Breathing Exercise", "Against All Odds", "Underdog"}, 1, _o12418.Level)
    end
    if _o12417:StepBowShot(_o12418.Shot, 1.3, _o12427 ~= nil and not _o12426 and os.clock() >= _o12418.NextShot) then
      _o12418.Misses = _o12418.ShotAt and (_o12418.LastHit or 0) < _o12418.ShotAt and _o12418.Misses + 1 or 0
      _o12418.ShotAt = os.clock()
      if _o12418.Misses >= 10 then
        _o12418.Misses, _o12418.AimUntil = 0, os.clock() + 60
      end
    end
    if _o12426 then
      _o12418.Follow.Goal, _o12418.LastMob, _o12418.Started, _o12418.Health = _o12426, os.clock(), true, nil
      return
    end
    if not _o12427 then
      _o12418.Follow.Goal = _o12417:AvoidDiluvianHazards(_o12418.Floor, _o12417:GetDiluvianStandPoint(_o12418.Floor, _o12428, 30), _o12425, 30)
      local _o12429 = os.clock() - _o12418.LastMob >= 6 and _o12417:GetDiluvianChest(_o12418) or nil
      if _o12429 then
        local _o12430 = _o12417:LootDiluvianChest(_o12418, _o12429)
        _o12418.Looted[_o12429] = _o12430 and 2 or (_o12418.Looted[_o12429] or 0) + 1
        _o12418.Health = nil
        return
      end
      local _o12431 = _o12418.Started and 20 or 4
      if _o12418.Started and not _o12418.LeaveFailed and os.clock() - _o12418.LastMob >= _o12431 and _o12419[tostring(math.floor((_o12418.Wave + 2) / 5) * 5)] then
        return "Stop"
      end
      if os.clock() - _o12418.LastMob >= _o12431 and os.clock() >= _o12418.NextStart then
        _o12417:StartDiluvianWave(_o12418, 1)
        _o12418.NextStart = os.clock() + _o12431
      end
      return
    end
    local _o12432 = _o12427.HumanoidRootPart.Position
    _o12418.LastMob, _o12418.Started = os.clock(), true
    _o12418.Follow.Goal = _o12417:AvoidDiluvianHazards(_o12418.Floor, _o12417:GetDiluvianStandPoint(_o12418.Floor, _o12417:GetDiluvianShotPoint(_o12432, _o12428, 8), 30), _o12425, 30)
  end
  function _o10084.EnterDiluvian(_o12433, _o12434, _o12435, _o12436)
    local _o12437 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    local _o12438 = _o12437 and (_o12433:FindNpcNear("BathysphereMechanism", _o12437.Position, 2000) or _o12433:WaitForNpc("BathysphereMechanism", Vector3.new(5504, -2673, 2559), 600, 30))
    if not _o12438 then
      return false
    end
    local _o12439 = _o12433:GetNpcPosition(_o12438)
    local _o12440 = (_o12437.Position - _o12439) * Vector3.new(1, 0, 1)
    local _o12441 = _o12439 + (_o12440.Magnitude > 0.10000000000000001 and _o12440.Unit or Vector3.xAxis) * 4
    if not _o12435 then
      _o12433:MoveTo(CFrame.new(_o12441), _o12434)
    end
    if (_o12441 - _o12437.Position).Magnitude > 12 then
      _o12433:WalkLineOfSight(_o12441, 60)
    end
    for _o12442 = 1, 3 do
      if _o12433:OpenDialogue(_o12438:FindFirstChild("InteractPrompt", true), 10) and _o12433:SendDialogueIndex(_o12436, 8) and _o12433:WaitForPlaceTeleport(45) then
        return true
      end
      _o12433:CloseDialogue(3)
    end
    return false
  end
  function _o10084.CloseDialogue(_o12443, _o12444)
    local _o12445 = os.clock()
    while _o12443:IsDialogueOpen() and os.clock() - _o12445 < (_o12444 or 5) do
      _o12443:ExitDialogue()
      task.wait(0.29999999999999999)
    end
    return not _o12443:IsDialogueOpen()
  end
  function _o10084.GetOrderedDialogueChoices(_o12446)
    local _o12447, _o12448 = {}, _o10091(_o12446:GetChoiceSheet(), "ChoiceScroll")
    if not _o12448 or not _o12448.Visible then
      return {}
    end
    for _o12449, _o12450 in ipairs(_o12448:GetChildren()) do
      local _o12451 = _o12450:IsA("Frame") and _o12450.Visible and _o12450:FindFirstChild("Button")
      if _o12451 then
        table.insert(_o12447, {Frame = _o12450, Text = _o12451.Text})
      end
    end
    table.sort(_o12447, function(_o12452, _o12453)
      if _o12452.Frame.LayoutOrder ~= _o12453.Frame.LayoutOrder then
        return _o12452.Frame.LayoutOrder < _o12453.Frame.LayoutOrder
      end
      return _o12452.Frame.AbsolutePosition.Y < _o12453.Frame.AbsolutePosition.Y
    end)
    local _o12454 = {}
    for _o12455, _o12456 in ipairs(_o12447) do
      table.insert(_o12454, _o12456.Text)
    end
    return _o12454
  end
  function _o10084.SendDialogueIndex(_o12457, _o12458, _o12459)
    local _o12460 = {}
    _o12457:Retry(nil, function()
      _o12460 = _o12457:GetOrderedDialogueChoices()
      return #_o12460 > 0 or not _o12457:IsDialogueOpen()
    end, nil, _o12459)
    local _o12461 = _o12460[math.min(_o12458, #_o12460)]
    if not _o12461 then
      return nil
    end
    _o12457:SendDialogue({choice = _o12461})
    return _o12461
  end
  function _o10084.TrainAttribute(_o12462, _o12463)
    local _o12464, _o12465 = _o12462:GetPlayerData(), _o12462:GetRequest("IncreaseAttribute")
    if not _o12464 or not _o12465 then
      return false
    end
    local _o12466 = _o12464.AttributeTrainingMet and _o12464.AttributeTrainingMet[_o12463] and (_o12464.AvailableAttributePoints or 0) > 0 and "exp" or "any"
    return pcall(_o12465.InvokeServer, _o12465, _o12463, _o12466)
  end
  function _o10084.GetAttributeValue(_o12467, _o12468)
    local _o12469 = _o12467:GetPlayerData()
    return _o12469 and tonumber(_o12469["Stat" .. _o12468]) or _o12467:GetStat(_o12468)
  end
  function _o10084.IsAttributeOpen(_o12470, _o12471, _o12472)
    local _o12473 = _o12470:GetPlayerData()
    if not _o12473 or type(_o12473.LockedAttributes) == "table" and _o12473.LockedAttributes[_o12471] then
      return false
    end
    return (_o12470:GetAttributeValue(_o12471) or 0) < math.min(_o12472, type(_o12473.AttributeLimits) == "table" and tonumber(_o12473.AttributeLimits[_o12471]) or 100)
  end
  _o10084.GearTrainedStats = {Willpower = true, Intelligence = true, Charisma = true}
  function _o10084.GetTrainingGear(_o12474, _o12475)
    local _o12476 = _o12474.GearTrainedStats[_o12475] and _o12475
    if not _o12476 then
      return nil
    end
    for _o12477, _o12478 in ipairs({Utility:GetUserBackpack(), Utility:GetCharacterTimeout() or nil}) do
      for _o12479, _o12480 in ipairs(_o12478:GetChildren()) do
        local _o12481 = _o12480:IsA("Tool") and _o12480:FindFirstChild("Uses")
        if _o12480:IsA("Tool") and _o12480:GetAttribute("GearAttribute") == _o12476 and (not _o12481 or _o12481.Value > 0) then
          return _o12480
        end
      end
    end
    return nil
  end
  function _o10084.UseTrainingGear(_o12482, _o12483)
    local _o12484 = Utility:GetCharacterTimeout() and Utility:GetHumanoid()
    if not _o12484 then
      return false
    end
    if _o12483.Parent ~= Utility:GetCharacter() then
      _o12484:EquipTool(_o12483)
      task.wait(0.5)
    end
    _o12483:Activate()
    return true
  end
  function _o10084.IsTrainingReady(_o12485, _o12486)
    local _o12487 = _o12485:GetPlayerData()
    if not _o12487 then
      return false
    end
    local _o12488 = type(_o12487.AttributeTrainingMet) == "table" and _o12487.AttributeTrainingMet[_o12486]
    return (_o12487.FullAttributePoints or 0) > 0 or (_o12487.AvailableAttributePoints or 0) > 0 and (_o12488 or (_o12487.FreeAttributePoints or 0) > 0) or false
  end
  function _o10084.HasTalentConflict(_o12489, _o12490, _o12491, _o12492)
    for _o12493, _o12494 in ipairs(_o12492[_o12490] or {}) do
      if table.find(_o12491, _o12494) then
        return true
      end
    end
    return false
  end
  function _o10084.PickTalentCard(_o12495, _o12496, _o12497, _o12498)
    local _o12499, _o12500 = _o12495:GetTalentHand()
    local _o12501 = _o12495:GetRequest("TalentChoice")
    if not _o12499 or not _o12501 then
      return false
    end
    local _o12502, _o12503, _o12504, _o12505 = _o12499[math.random(#_o12499)], math.huge, "random", {}
    for _o12506, _o12507 in ipairs(_o12499) do
      local _o12508, _o12509 = tostring(_o12507.Name), tostring(_o12507.RolledRarity or _o12507.InnateRarity or _o12507.Rarity or "Common")
      local _o12510, _o12511 = table.find(_o12496, _o12508), "preferred"
      table.insert(_o12505, string.format("%s (%s)", _o12508, _o12507.Mystery and "mystery" or _o12509))
      if not _o12510 and not _o12507.Mystery and _o12507.Type ~= "Mantra" and table.find({"Rare", "Advanced"}, _o12509) and not _o12495:HasTalentConflict(_o12508, _o12496, _o12498) then
        _o12510, _o12511 = #_o12496 + 1, "rare"
      end
      for _o12512, _o12513 in ipairs(_o12507.Mystery and not _o12510 and _o12497 or {}) do
        if string.find(_o12508, _o12513, 1, true) then
          _o12510, _o12511 = #_o12496 + 1 + _o12512, "fallback"
        end
      end
      if _o12510 and _o12510 < _o12503 then
        _o12502, _o12503, _o12504 = _o12507, _o12510, _o12511
      end
    end
    local _o12514 = pcall(_o12501.InvokeServer, _o12501, _o12502.Name, _o12500)
    return _o12514
  end
  function _o10084.CreateLevelState(_o12515, _o12516)
    return {Fails = {}, Tried = {}, Blocked = {}, Traits = _o12516}
  end
  function _o10084.TrainTrait(_o12517, _o12518, _o12519)
    local _o12520, _o12521 = _o12517:GetPlayerData(), _o12517:GetRequest("IncreaseTrait")
    if not _o12520 or not _o12521 or (tonumber(_o12520.TraitPoints) or 0) <= 0 then
      return false
    end
    for _o12522, _o12523 in ipairs(_o12518.Traits) do
      local _o12524 = "Trait" .. _o12523
      local _o12525 = tonumber(_o12520[_o12524]) or 0
      if _o12525 < _o12519 and os.clock() >= (_o12518.Blocked[_o12524] or 0) then
        _o12518.Fails[_o12524] = _o12525 > (_o12518.Tried[_o12524] or -1) and 0 or (_o12518.Fails[_o12524] or 0) + 1
        _o12518.Tried[_o12524] = _o12525
        if _o12518.Fails[_o12524] < 3 then
          local _o12526 = pcall(_o12521.InvokeServer, _o12521, _o12523)
          return _o12526
        end
        _o12518.Blocked[_o12524], _o12518.Fails[_o12524], _o12518.Tried[_o12524] = os.clock() + 300, nil, nil
      end
    end
    return false
  end
  function _o10084.LevelAttributes(_o12527, _o12528, _o12529, _o12530, _o12531, _o12532)
    if not _o12532 and _o12527:GetTalentHand() then
      return _o12527:PickTalentCard(_o12529, {"Roll", "Fold"}, _o12527.TalentConflicts)
    end
    if _o12527:TrainTrait(_o12531, 6) then
      return true
    end
    local _o12533 = _o12527:GetPlayerData()
    local _o12534, _o12535 = _o12533 ~= nil and (_o12533.AvailableAttributePoints or 0) > _o12530, true
    for _o12536, _o12537 in ipairs(_o12528) do
      local _o12538 = _o12537.Key
      local _o12539 = os.clock() >= (_o12531.Blocked[_o12538] or 0) and _o12527:IsAttributeOpen(_o12538, _o12537.Cap)
      if _o12539 and (_o12535 or _o12534) and _o12527:IsTrainingReady(_o12538) then
        local _o12540 = _o12527:GetAttributeValue(_o12538) or 0
        _o12531.Fails[_o12538] = _o12540 > (_o12531.Tried[_o12538] or -1) and 0 or (_o12531.Fails[_o12538] or 0) + 1
        _o12531.Tried[_o12538] = _o12540
        if _o12531.Fails[_o12538] < 3 then
          local _o12541 = _o12527:TrainAttribute(_o12538)
          return _o12541
        end
        _o12531.Blocked[_o12538], _o12531.Fails[_o12538], _o12531.Tried[_o12538] = os.clock() + 300, nil, nil
      elseif _o12539 then
        _o12535 = false
      end
    end
    return false
  end
  function _o10084.FindNpcNear(_o12542, _o12543, _o12544, _o12545)
    local _o12546, _o12547, _o12548 = _o12543:lower(), math.huge
    for _o12549, _o12550 in ipairs({Services.Workspace.NPCs, Services.Workspace.Live}) do
      for _o12551, _o12552 in ipairs(_o12550:GetChildren()) do
        if _o12552:IsA("Model") then
          local _o12553 = _o12552:FindFirstChildOfClass("Humanoid")
          local _o12554 = _o12552.Name:lower():find(_o12546, 1, true) or _o12553 and _o12553.DisplayName:lower():find(_o12546, 1, true)
          local _o12555 = _o12554 and (_o12552:GetPivot().Position - _o12544).Magnitude
          if _o12555 and _o12555 <= _o12545 and _o12555 < _o12547 then
            _o12548, _o12547 = _o12552, _o12555
          end
        end
      end
    end
    return _o12548
  end
  function _o10084.WaitForNpc(_o12556, _o12557, _o12558, _o12559, _o12560)
    local _o12561 = os.clock()
    _o12556:RequestStream(_o12558, 300)
    repeat
      local _o12562 = _o12556:FindNpcNear(_o12557, _o12558, _o12559)
      if _o12562 then
        return _o12562
      end
      task.wait(0.29999999999999999)
    until os.clock() - _o12561 > (_o12560 or 15)
    return nil
  end
  function _o10084.BuildHoldSlot(_o12563, _o12564)
    local _o12565 = {Hold = nil}
    _o12565.Set = function(_o12566, _o12567)
      if _o12565.Hold then
        _o12565.Hold(_o12564)
      end
      _o12565.Hold = _o12567
    end
    _o12565.Release = function()
      if _o12565.Hold then
        _o12565.Hold()
        _o12565.Hold = nil
      end
    end
    _o12565.Destroy = _o12565.Release
    return _o12565
  end
  function _o10084.VoidMob(_o12568, _o12569, _o12570, _o12571, _o12572, _o12573, _o12574)
    local _o12575, _o12576 = _o12569 and _o12569:FindFirstChild("HumanoidRootPart"), os.clock()
    while _o12568:IsMobAlive(_o12569, _o12572) and os.clock() - _o12576 < _o12571 do
      local _o12577, _o12578 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), _o12568:AttachCFrame(_o12569, _o12570)
      if _o12577 and (_o12575.Position - _o12577.Position).Magnitude > 70 then
        _o12568:MoveTo(_o12575.CFrame, _o12573)
      elseif _o12577 and _o12578 then
        _o12577.CFrame = _o12578
        _o12577.AssemblyLinearVelocity = Vector3.zero
      end
      task.wait()
    end
    return not _o12568:IsMobAlive(_o12569, _o12572)
  end
  function _o10084.GetEquipmentType(_o12579, _o12580)
    local _o12581 = _o12580:lower()
    local _o12582, _o12583 = _o10087[_o12581], 0
    if _o12582 ~= nil then
      return _o12582 or nil
    end
    for _o12584, _o12585 in pairs(_o12579.EquipmentNames) do
      for _o12586, _o12587 in ipairs(_o12585) do
        if #_o12587 > _o12583 and _o12581:find(_o12587:lower(), 1, true) then
          _o12582, _o12583 = _o12584, #_o12587
        end
      end
    end
    _o10087[_o12581] = _o12582 or false
    return _o12582
  end
  function _o10084.CanCastMantra(_o12588)
    return not _o12588:HasAnyEffect({"Knocked", "Action", "Stun", "UsingSpell", "CastingSpell", "Carried", "Pinned", "Unconscious"})
  end
  function _o10084.ParseNameList(_o12589, _o12590)
    local _o12591 = {}
    for _o12592 in tostring(_o12590 or ""):gmatch("[^,]+") do
      local _o12593 = _o12592:match("^%s*(.-)%s*$")
      if _o12593 ~= "" then
        table.insert(_o12591, _o12593:lower())
      end
    end
    return _o12591
  end
  function _o10084.GetMobTypeNames(_o12594)
    local _o12595 = {}
    for _o12596, _o12597 in ipairs(Services.Workspace.Live:GetChildren()) do
      local _o12598 = _o12594:IsMob(_o12597) and (_o12597:GetAttribute("MOB_rich_name") or _o12597.Name:gsub("^%.", ""):gsub("%d+$", ""))
      if _o12598 and not table.find(_o12595, _o12598) then
        table.insert(_o12595, _o12598)
      end
    end
    table.sort(_o12595)
    return _o12595
  end
  function _o10084.GetMobTypeName(_o12599, _o12600)
    return _o12600:GetAttribute("MOB_rich_name") or (_o12600.Name:gsub("^%.", ""):gsub("%d+$", ""))
  end
  function _o10084.FindFarmMob(_o12601, _o12602, _o12603)
    local _o12604, _o12605, _o12606 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), _o12602
    local _o12607 = next(_o12603) ~= nil
    if not _o12604 then
      return nil
    end
    for _o12608, _o12609 in ipairs(Services.Workspace.Live:GetChildren()) do
      local _o12610 = _o12601:IsMob(_o12609) and _o12601:IsMobAlive(_o12609) and _o12609:FindFirstChild("HumanoidRootPart")
      local _o12611 = _o12610 and (_o12610.Position - _o12604.Position).Magnitude
      if _o12611 and _o12611 <= _o12605 and (not _o12607 or _o12603[_o12601:GetMobTypeName(_o12609)]) then
        _o12606, _o12605 = _o12609, _o12611
      end
    end
    return _o12606
  end
  function _o10084.CastAttunements(_o12612, _o12613)
    for _o12614, _o12615 in ipairs(_o12613) do
      if _o12612:CanCastMantra() and _o12612:ActivateMantra(_o12615) then
        task.wait(0.29999999999999999)
      end
    end
  end
  function _o10084.WaitForPlaceTeleport(_o12616, _o12617)
    local _o12618 = false
    local _o12620 = Utility:GetPlayer().OnTeleport:Connect(function(_o12619)
      _o12618 = _o12619 ~= Enum.TeleportState.Failed
    end)
    _o12616:Retry(nil, function()
      return _o12618
    end, nil, _o12617)
    _o12620:Disconnect()
    return _o12618
  end
  function _o10084.TravelSafely(_o12621, _o12622)
    _o12621:RequestStream(_o12622.Position, 500)
    local _o12623, _o12624 = _o12621:BurrowTo(_o12622, 220, 6.5)
    if _o12624 then
      _o12624()
    end
    return _o12623
  end
  function _o10084.GetGuildBaseNames(_o12625)
    local _o12626, _o12627 = Services.Workspace:FindFirstChild("GuildBuildings"), {}
    for _o12628, _o12629 in ipairs(_o12626 and _o12626:GetChildren() or {}) do
      if _o12629:IsA("Model") then
        table.insert(_o12627, _o12629.Name)
      end
    end
    table.sort(_o12627)
    return _o12627
  end
  function _o10084.GetGuildBaseTarget(_o12630, _o12631)
    local _o12632 = Services.Workspace:FindFirstChild("GuildBuildings")
    local _o12633 = _o12632 and _o12632:FindFirstChild(_o12631)
    if not _o12633 then
      return nil
    end
    local _o12634 = Services.Workspace:GetChildren()
    for _o12635, _o12636 in ipairs(_o12633:GetDescendants()) do
      table.insert(_o12634, _o12636)
    end
    for _o12637, _o12638 in ipairs(_o12634) do
      local _o12639 = _o12638:IsA("BasePart") and _o12638.Name:match("^GuildExitDoor_(.+)$")
      if _o12639 and _o12633.Name:lower():find(_o12639:lower(), 1, true) then
        return _o12638.CFrame * CFrame.new(0, 0, -4)
      end
    end
    local _o12640 = _o12633:FindFirstChildWhichIsA("BasePart", true)
    return _o12640 and _o12633:GetPivot() or nil
  end
  function _o10084.ScaleAnimationTracks(_o12641, _o12642, _o12643, _o12644, _o12645)
    local _o12646 = _o12642:FindFirstChildOfClass("Animator")
    for _o12647, _o12648 in ipairs(_o12646 and _o12646:GetPlayingAnimationTracks() or {}) do
      local _o12649 = _o12643[_o12648]
      if _o12649 and math.abs(_o12648.Speed - _o12649.Set) > 0.001 then
        _o12649 = nil
      end
      if not _o12649 and (not _o12645 or _o12641:IsAttackTrack(_o12648)) then
        _o12649 = {Base = _o12648.Speed, Set = _o12648.Speed}
        _o12643[_o12648] = _o12649
      end
      if _o12649 then
        _o12649.Set = _o12649.Base * _o12644
        _o12648:AdjustSpeed(_o12649.Set)
      end
    end
  end
  function _o10084.RestoreAnimationTracks(_o12650, _o12651)
    for _o12652, _o12653 in pairs(_o12651) do
      if _o12652.IsPlaying and math.abs(_o12652.Speed - _o12653.Set) <= 0.001 then
        _o12652:AdjustSpeed(_o12653.Base)
      end
    end
    table.clear(_o12651)
  end
  function _o10084.IsAttackTrack(_o12654, _o12655)
    local _o12656 = ParryInstructions:GetAnimationId(_o12655)
    return _o12656 ~= nil and ParryInstructions:IsAttackAnimation(ParryInstructions:GetAnimationIndex()[_o12656])
  end
  function _o10084.GetInputEnvironment(_o12657)
    local _o12658 = Utility:GetCharacter()
    local _o12659 = _o12658 and _o12658:FindFirstChild("InputClient", true)
    if not _o12659 then
      return nil
    end
    if not _o12657.GameKeeper or rawget(getfenv(_o12657.GameKeeper), "scr") ~= _o12659 then
      _o12657.GameKeeper = _o12657:FindGameKeeper(_o12659)
    end
    return _o12657.GameKeeper and getfenv(_o12657.GameKeeper) or nil
  end
  function _o10084.IsAttackInputHeld(_o12660)
    return Services.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and not Services.UserInputService:GetFocusedTextBox()
  end
  function _o10084.RemoveEffect(_o12661, _o12662)
    pcall(_o12662.Remove, _o12662, true)
  end
  function _o10084.GetMapGui(_o12663)
    return _o10090() and _o10090():FindFirstChild("MapGui") or nil
  end
  function _o10084.GetMapEnvironment(_o12664)
    local _o12665 = _o12664:GetMapGui()
    local _o12666 = _o12665 and _o12665:FindFirstChild("MapClient")
    local _o12667, _o12668 = pcall(getsenv, _o12666)
    return _o12667 and typeof(_o12668) == "table" and _o12668 or nil
  end
  function _o10084.IsMapOpen(_o12669)
    local _o12670 = _o12669:GetMapGui()
    return _o12670 ~= nil and _o12670:HasTag("Open")
  end
  function _o10084.GetKamuiTarget(_o12671, _o12672)
    local _o12673, _o12674, _o12675 = _o12671:GetMapEnvironment(), _o12671.EffectReplicator and _o12671.EffectReplicator:FindEffect("KamuiScale"), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
    if not _o12673 or not _o12674 or not _o12675 or not _o12671:HasEffect("InKamui") or typeof(_o12674.Value) ~= "number" or _o12674.Value == 0 then
      return nil
    end
    local _o12676, _o12677 = pcall(function()
      return _o12673.mapCoordToWorld(_o12673.screenPosToMap(_o12672))
    end)
    if not _o12676 or typeof(_o12677) ~= "Vector3" then
      return nil
    end
    return Vector3.new(_o12677.X / _o12674.Value + 50000, _o12675.Position.Y, _o12677.Z / _o12674.Value + 50000)
  end
  return _o10084
end
_o8389["Games/Deepwoken/Library/ParryData.lua"] = function(...)
  local _o12678 = {}
  _o12678.Animations = {["6607519294"] = {Name = "1HandGSword1", Range = 24, Times = {0.44500000000000001}}, ["6607538047"] = {Name = "1HandGSword2", Range = 23, Times = {0.44500000000000001}}, ["7626771915"] = {Name = "1HandSpear1", Range = 27, Times = {0.35999999999999999}}, ["7627049402"] = {Name = "1HandSpear2", Range = 27, Times = {0.35999999999999999}}, ["7600450739"] = {Name = "1HandSword1", Range = 25, Times = {0.37}}, ["7600485223"] = {Name = "1HandSword2", Range = 25, Times = {0.37}}, ["138417702895229"] = {Name = "1HandTwinblade1", Range = 20, Times = {0.40000000000000002}}, ["100190998225588"] = {Name = "1HandTwinblade2", Range = 20, Times = {0.40000000000000002}}, ["114108670383026"] = {Name = "1HandTwinblade3", Range = 20, Times = {0.40000000000000002}}, ["6437665734"] = {Name = "2HandGun1", Range = 38, Times = {0.36499999999999999}}, ["6432920452"] = {Name = "2HandGun2", Range = 25, Times = {0.36499999999999999}}, ["14912083756"] = {Name = "AbyssalRidge", Range = 18, Times = {0.84999999999999998}, Actions = {"Dodge"}}, ["7576614609"] = {Name = "AerialDagger", Range = 30, Times = {0.29999999999999999}}, ["8194213529"] = {Name = "AerialKick", Range = 30, Times = {0.38}}, ["7576748728"] = {Name = "AerialStab", Range = 33, Times = {0.37}}, ["5828315760"] = {Name = "AirForce", Range = 100, Times = {0.14999999999999999}}, ["12564120372"] = {Name = "AnkleCutter", Range = 41, Times = {0.42999999999999999}}, ["5865945103"] = {Name = "ArcCast", Times = {0.14999999999999999}}, ["9481400792"] = {Name = "ArcwarderBeam", Range = 35, Times = {0.29999999999999999}}, ["9536688585"] = {Name = "ArcwarderWave", Range = 92, Times = {0.47999999999999998}}, ["5120461115"] = {Name = "ArdourScream", Times = {0.14999999999999999}}, ["17481307114"] = {Name = "ArdourSlicer", Range = 45, Times = {0.40000000000000002}}, ["9461513613"] = {Name = "Ascension", Range = 41, Times = {0.14999999999999999}, Actions = {"Dodge"}}, ["8199600822"] = {Name = "AshSlam", Range = 34, Times = {0.45000000000000001}}, ["6470684331"] = {Name = "AstralWind", Range = 25, Times = {0.37}}, ["7388133473"] = {Name = "AxeCrit", Range = 19, Times = {0.69999999999999996}}, ["5064195992"] = {Name = "BattleAxe1", Range = 22, Times = {0.44500000000000001}}, ["5067105317"] = {Name = "BattleAxe2", Range = 22, Times = {0.44500000000000001}}, ["5067090007"] = {Name = "BattleAxe3", Range = 23, Times = {0.44500000000000001}}, ["87546275535152"] = {Name = "BloodChargePunchHit", Range = 38, Times = {0.19}}, ["84773513700650"] = {Name = "BloodCurdle", Range = 52, Times = {0.94999999999999996}}, ["121003629056681"] = {Name = "BloodFouler1", Range = 22, Times = {0.46000000000000002}}, ["99450771029342"] = {Name = "BloodFouler2", Range = 23, Times = {0.46000000000000002}}, ["74422917176963"] = {Name = "BloodFouler3", Range = 22, Times = {0.46000000000000002}}, ["84010010955504"] = {Name = "BloodFoulerCrit", Range = 25, Times = {0.81999999999999995}}, ["117202493332843"] = {Name = "BloodFoulerRunningCrit", Range = 31, Times = {0.55000000000000004}}, ["137313477686049"] = {Name = "BloodOrb", Range = 30, Times = {0.53000000000000003}}, ["77591888013193"] = {Name = "BloodStakes", Range = 71, Times = {0.45000000000000001}}, ["90136907973692"] = {Name = "BloodtideRitual", Range = 71, Times = {0.68999999999999995, 1.3100000000000001, 2.0800000000000001, 2.8500000000000001, 3.6200000000000001, 4.3899999999999997}}, ["106034159367447"] = {Name = "BloodtideRitualEnd", Range = 72, Times = {0.94999999999999996}}, ["76185225375967"] = {Name = "BloodtideRitualStart", Range = 72, Times = {0.34999999999999998}}, ["18867175628"] = {Name = "BoltcrusherCrit", Range = 17, Times = {0.57999999999999996}}, ["18866452701"] = {Name = "BoltcrusherRunCrit", Range = 23, Times = {0.84999999999999998}}, ["15160255894"] = {Name = "BombThrow", Range = 51, Times = {0.45000000000000001}}, ["9681916972"] = {Name = "BoneKeeperFloor", Range = 50, Times = {0.80000000000000004}, Actions = {"Dodge"}}, ["9710538334"] = {Name = "BoneKeeperGrab", Range = 72, Times = {0.69999999999999996}, Actions = {"Dodge"}}, ["9681908909"] = {Name = "BoneKeeperJavelin", Range = 50, Times = {2.75}}, ["9690822091"] = {Name = "BoneKeeperRun", Range = 49, Times = {0.14999999999999999}, Actions = {"Dodge"}}, ["9681905891"] = {Name = "BoneKeeperRush", Range = 40, Times = {0.84999999999999998}}, ["9711047663"] = {Name = "BoneKeeperSlide", Times = {0.14999999999999999}}, ["9681421310"] = {Name = "BoneKeeperSweep1", Range = 30, Times = {0.55000000000000004}}, ["9681472252"] = {Name = "BoneKeeperSweep2", Range = 30, Times = {0.75}, Actions = {"Dodge"}}, ["9544203895"] = {Name = "BounderCharge", Range = 60, Times = {0.94999999999999996}, Actions = {"Dodge"}}, ["9544206893"] = {Name = "BounderLeap", Range = 50, Times = {1}, Actions = {"Dodge"}}, ["9544205634"] = {Name = "BounderRun", Times = {0.14999999999999999}}, ["9544183744"] = {Name = "BounderSwing1", Range = 30, Times = {0.45000000000000001}}, ["9544192782"] = {Name = "BounderSwing2", Range = 30, Times = {0.45000000000000001}}, ["10695391139"] = {Name = "BrachialSpear", Range = 54, Times = {1.25}}, ["8205670183"] = {Name = "braindive", Range = 60, Times = {1.6499999999999999}}, ["8204924934"] = {Name = "BrainsuckerKick", Range = 20, Times = {0.40000000000000002}}, ["17108275299"] = {Name = "BrutePunch2", Range = 15, Times = {0.39000000000000001}}, ["5769343416"] = {Name = "BurningServants", Range = 61, Times = {0.41999999999999998, 2.0499999999999998}}, ["14954028005"] = {Name = "Caltrops", Range = 31, Times = {0.65000000000000002}}, ["133484657892607"] = {Name = "CanorFangCrit", Range = 19, Times = {0.40000000000000002}}, ["9422278968"] = {Name = "CarbuncleFlail", Range = 51, Times = {0.84999999999999998, 1.3799999999999999, 2.0600000000000001, 2.7400000000000002}}, ["9422296675"] = {Name = "CarbuncleLeap", Range = 20, Times = {0.84999999999999998}}, ["9501936889"] = {Name = "CarbuncleRaw", Times = {0.14999999999999999}}, ["12378124969"] = {Name = "CeaselessSlashes", Range = 41, Times = {0.14999999999999999}}, ["18675722274"] = {Name = "ChainLash", Range = 21, Times = {0.45000000000000001}}, ["13527506971"] = {Name = "ChainPull", Range = 50, Times = {0.47999999999999998}}, ["9629695751"] = {Name = "ChampionThrow", Range = 21, Times = {0.59999999999999998}}, ["125702527468447"] = {Name = "ChargeSkillHit", Range = 21, Times = {0.40000000000000002}}, ["14181944470"] = {Name = "CloseShave", Range = 42, Times = {0.39000000000000001}}, ["12921226261"] = {Name = "ClubCrit", Range = 16, Times = {0.73999999999999999}}, ["6385078248"] = {Name = "ClutchingShadow", Range = 61, Times = {0.14999999999999999}}, ["6385277192"] = {Name = "ClutchingShadow2", Range = 40, Times = {0.68000000000000005}}, ["11862841821"] = {Name = "ContractorEqualizer", Range = 20, Times = {0.40000000000000002}}, ["9726608174"] = {Name = "ContractorJudgment", Range = 100, Times = {0.59999999999999998}}, ["17120101081"] = {Name = "CoralSmash", Range = 36, Times = {0.65000000000000002}}, ["10739102450"] = {Name = "CoralSpear", Range = 40, Times = {0.61499999999999999}}, ["7960934455"] = {Name = "CrabboBeam", Range = 70, Times = {1.1499999999999999}, Actions = {"Dodge"}}, ["7942002115"] = {Name = "CrabboDouble", Range = 60, Times = {0.51000000000000001}}, ["7961600084"] = {Name = "CrabboFallDel", Times = {0.14999999999999999}}, ["7938093143"] = {Name = "CrabboGrab", Range = 100, Times = {0.57999999999999996}, Actions = {"Dodge"}}, ["7961615809"] = {Name = "CrabboLandDel", Times = {0.14999999999999999}}, ["7961577198"] = {Name = "CrabboLeap", Range = 100, Times = {1.1000000000000001}, Actions = {"Dodge"}}, ["8176091986"] = {Name = "CrabboSlam", Range = 41, Times = {1.1000000000000001}}, ["7938161290"] = {Name = "CraboGrabFinish", Times = {0.14999999999999999}}, ["73539621266914"] = {Name = "CrescendoCrit", Range = 50, Repeat = {0.41999999999999998, 1.3500000000000001}}, ["10053070573"] = {Name = "CrescWindup", Range = 37, Times = {0.54000000000000004}}, ["83367609184503"] = {Name = "CrimsonRain", Range = 61, Times = {0.62}}, ["73745318478429"] = {Name = "CrimsonRainRecall", Range = 61, Times = {0.55000000000000004}}, ["14428785439"] = {Name = "CrimsonSurge", Range = 43, Times = {0.55000000000000004}}, ["8226933122"] = {Name = "CroccoBite", Range = 40, Times = {0.38, 0.80000000000000004, 1.3700000000000001}}, ["8229000378"] = {Name = "CroccoLeap", Times = {0.14999999999999999}}, ["8228293862"] = {Name = "CroccoPoison", Range = 100, Times = {0.44}, Actions = {"Dodge"}}, ["8228887027"] = {Name = "CroccoStun", Times = {0.14999999999999999}}, ["8227583745"] = {Name = "CroccoSwipe", Range = 40, Times = {0.38, 0.97999999999999998}}, ["8227878518"] = {Name = "CroccoTail", Range = 50, Times = {0.73999999999999999}}, ["8230353450"] = {Name = "CrocDig", Range = 55, Times = {0.14999999999999999}, Actions = {"Dodge"}}, ["16021787986"] = {Name = "CrossSlash", Range = 31, Times = {0.34999999999999998, 1.25}}, ["95579926860398"] = {Name = "Crucifixion", Range = 25, Times = {0.29999999999999999}}, ["13199310081"] = {Name = "CryptCrit", Range = 56, Times = {0.5}}, ["6054920207"] = {Name = "CrystalImpale", Range = 22, Times = {0.45000000000000001}}, ["6396523003"] = {Name = "CrystalKnee", Range = 24, Times = {0.39000000000000001}}, ["11572468462"] = {Name = "CultistSlash1", Range = 21, Times = {0.20999999999999999}}, ["11573034823"] = {Name = "CultistSlash2", Range = 21, Times = {0.20999999999999999}}, ["13277887570"] = {Name = "CurvedBladeCritDual", Range = 28, Times = {0.32000000000000001}}, ["13290263661"] = {Name = "CurvedBladeCritRanged", Range = 21, Times = {0.55000000000000004}}, ["7627854272"] = {Name = "Dagger1", Range = 18, Times = {0.29999999999999999}}, ["7627889074"] = {Name = "Dagger2", Range = 18, Times = {0.29999999999999999}}, ["5950080662"] = {Name = "Dagger3", Range = 18, Times = {0.29999999999999999}}, ["7350770431"] = {Name = "DaggerCrit", Range = 18, Times = {0.45000000000000001}}, ["11887938902"] = {Name = "DaggerUppercut", Range = 27, Times = {0.315}}, ["6039297365"] = {Name = "DarkBlade", Range = 21, Times = {0.5}}, ["6038858570"] = {Name = "DarkBlade2", Range = 18, Times = {0.20000000000000001}}, ["5053295423"] = {Name = "DarkBladeSpin", Range = 20, Times = {0.14999999999999999}}, ["10258479464"] = {Name = "DarksteelCrit", Range = 23, Times = {0.84999999999999998}}, ["10622235550"] = {Name = "DawnbreakerBlinding", Range = 76, Times = {0.5}}, ["18953687294"] = {Name = "Decimate", Range = 31, Times = {0.40000000000000002}}, ["7007372121"] = {Name = "DivineAxe", Range = 80, Times = {1.8999999999999999}}, ["7005236296"] = {Name = "DivineDaggers", Range = 50, Times = {0.47999999999999998}}, ["7003448248"] = {Name = "DivineGS", Range = 80, Times = {0.69999999999999996}}, ["7007974914"] = {Name = "DivineGuns", Range = 40, Times = {0.14999999999999999}, Actions = {"Dodge"}}, ["7002644475"] = {Name = "DivineSpear", Range = 100, Times = {0.59999999999999998}}, ["7004327185"] = {Name = "DivineSword", Range = 21, Times = {0.27000000000000002}}, ["15248806343"] = {Name = "DrakemawCrit", Range = 39, Times = {0.37}}, ["11219902982"] = {Name = "DreadBreath", Range = 100, Times = {0.65000000000000002, 0.94999999999999996, 1.3999999999999999}}, ["12106091136"] = {Name = "DualSword1", Range = 25, Times = {0.37}}, ["12106093579"] = {Name = "DualSword2", Range = 25, Times = {0.37}}, ["12106095892"] = {Name = "DualSword3", Range = 25, Times = {0.37}}, ["8294560344"] = {Name = "Duke bomb", Range = 100, Times = {2, 2.6000000000000001, 3.3500000000000001}}, ["8285534401"] = {Name = "Duke Knee", Range = 100, Times = {0.45000000000000001}}, ["8285638571"] = {Name = "Duke punch down", Range = 100, Times = {0.40000000000000002}}, ["8286153000"] = {Name = "DukeArrow", Range = 77, Times = {0.46999999999999997}}, ["8285321158"] = {Name = "DukeGrasp", Range = 51, Times = {1}}, ["8290626574"] = {Name = "DukeStomp", Range = 100, Times = {0.68999999999999995}, Actions = {"Dodge"}}, ["11959603858"] = {Name = "EclipseKick", Range = 29, Times = {0.94999999999999996}}, ["12108376249"] = {Name = "EclipseKick2", Range = 18, Times = {0.40000000000000002}}, ["15250125394"] = {Name = "EdenstaffTest", Range = 25, Times = {0.63}}, ["7003342450"] = {Name = "ElectroCarve", Range = 21, Times = {0.34999999999999998, 0.5, 0.80000000000000004, 1.1000000000000001, 1.3999999999999999, 1.7, 2}}, ["15331452847"] = {Name = "ElectroCarveBlast", Range = 49, Times = {0.80000000000000004, 0.95999999999999996, 1.27, 1.5800000000000001, 1.8899999999999999, 2.2000000000000002, 2.5099999999999998}}, ["15433825224"] = {Name = "ElectroCarveMagnet", Range = 36, Times = {0.42999999999999999}}, ["17758627105"] = {Name = "EmotionWave", Range = 16, Times = {0.55000000000000004}, Actions = {"Dodge"}}, ["10768748584"] = {Name = "EnforcerCrit", Times = {0.14999999999999999}}, ["10768714710"] = {Name = "EnforcerCritSpin", Range = 26, Times = {0.20000000000000001, 0.40000000000000002}}, ["7019686291"] = {Name = "EnforcerKick", Range = 25, Times = {0.45000000000000001}}, ["7271659917"] = {Name = "EnforcerPull", Range = 251, Times = {0.37}, Actions = {"Dodge"}}, ["10880473795"] = {Name = "EnforcerPullMantra", Range = 100, Times = {0.53000000000000003}}, ["7019018522"] = {Name = "EnforcerSpin", Range = 41, Times = {1, 1.3799999999999999, 1.9099999999999999, 2.4399999999999999, 2.9700000000000002, 3.5, 4.0300000000000002, 4.5599999999999996, 5.0899999999999999, 5.6200000000000001, 6.1500000000000004, 6.6799999999999997, 7.21}}, ["7018046790"] = {Name = "EnforcerSwing1", Range = 25, Times = {0.47999999999999998}}, ["7018083796"] = {Name = "EnforcerSwing2", Range = 25, Times = {0.47999999999999998}}, ["132792155877270"] = {Name = "EnmityAxeCrit", Range = 29, Times = {0.65000000000000002, 1.1499999999999999}}, ["18967392881"] = {Name = "EnmityAxeThrow", Range = 160, Times = {0.80000000000000004}}, ["131597866888761"] = {Name = "EnmityExecute", Range = 200, Times = {0.98999999999999999}, Actions = {"Dodge"}}, ["18967397842"] = {Name = "EnmityHomerun", Range = 300, Times = {0.45000000000000001}, Actions = {"Dodge"}}, ["18966790283"] = {Name = "EnmityLeftRight", Range = 300, Times = {0.92000000000000004, 1.8600000000000001}}, ["18967389067"] = {Name = "EnmityStompSlice", Range = 300, Times = {1.98}}, ["5656817007"] = {Name = "EraserBlow", Range = 50, Times = {0.65000000000000002}}, ["5991046915"] = {Name = "Eruption", Range = 40, Times = {0.81999999999999995}, Actions = {"Dodge"}}, ["18637932235"] = {Name = "EtherBarrage", Range = 31, Times = {0.63}}, ["11876148070"] = {Name = "EthironBeam", Range = 2500, Times = {1.25, 1.6000000000000001, 2.1000000000000001, 2.6000000000000001, 3.1000000000000001, 3.6000000000000001, 4.0999999999999996, 4.5999999999999996, 5.0999999999999996, 5.5999999999999996, 6.0999999999999996, 6.5999999999999996}}, ["10892387798"] = {Name = "EthironBomb", Range = 20, Times = {0.14999999999999999}}, ["11508725111"] = {Name = "EthironPunch", Range = 2500, Times = {1.55}}, ["10680972676"] = {Name = "EthironSpear", Range = 20, Times = {0.14999999999999999}}, ["8198492537"] = {Name = "ExhaustionStrike", Range = 35, Times = {0.34999999999999998}}, ["89177958009696"] = {Name = "Fang1", Range = 20, Times = {0.34000000000000002}}, ["103284896140202"] = {Name = "Fang2", Range = 20, Times = {0.34000000000000002}}, ["97447284729710"] = {Name = "Fang3", Range = 20, Times = {0.34000000000000002}}, ["104396998895690"] = {Name = "FangCrit", Range = 28, Times = {0.27000000000000002}}, ["95605722077074"] = {Name = "FangCrit2", Range = 32, Times = {0.45000000000000001}}, ["95084976730503"] = {Name = "FangFlourish", Range = 20, Times = {0.34000000000000002}}, ["8046864635"] = {Name = "FireBlade", Range = 24, Times = {0.60999999999999999}}, ["7608480718"] = {Name = "FireForge", Range = 23, Times = {0.40000000000000002}}, ["17291442135"] = {Name = "FireForgeTornado", Range = 50, Times = {0.42999999999999999}}, ["5773131869"] = {Name = "FireGun", Range = 31, Times = {0.14999999999999999}}, ["7618754583"] = {Name = "FirePalm", Range = 70, Times = {0.60999999999999999}}, ["13282373122"] = {Name = "FiringLine", Range = 62, Times = {0.52000000000000002, 0.73999999999999999, 1.1100000000000001, 1.48, 1.8500000000000001}}, ["13241958217"] = {Name = "FirstLight1", Range = 41, Times = {0.42999999999999999}}, ["13242083070"] = {Name = "FirstLight2", Range = 40, Times = {0.42999999999999999}}, ["9326022926"] = {Name = "FirstLightH1", Range = 30, Times = {0.42499999999999999}}, ["9326031030"] = {Name = "FirstLightH2", Range = 30, Times = {0.42499999999999999}}, ["6372560712"] = {Name = "FishBeam", Range = 115, Times = {6.0499999999999998}, Actions = {"Dodge"}}, ["5063313656"] = {Name = "FistRunning", Range = 26, Times = {0.40000000000000002}}, ["7543558046"] = {Name = "FlameAssault", Range = 54, Times = {0.45000000000000001}}, ["7585268054"] = {Name = "FlameBlind", Range = 100, Times = {0.60999999999999999}, Actions = {"Dodge"}}, ["7693947084"] = {Name = "FlameGrabWindup", Range = 15, Times = {0.42999999999999999}}, ["7542502881"] = {Name = "FlameLeap", Range = 25, Times = {0.45000000000000001}}, ["8215751569"] = {Name = "FlameLeapReversal", Range = 25, Times = {0.75}}, ["5963021481"] = {Name = "FlameLeapSlam", Range = 20, Times = {0.40000000000000002}}, ["5774829118"] = {Name = "FlameRepulsion", Range = 90, Times = {0.56499999999999995}}, ["18437962498"] = {Name = "FlameRepulsionSpring", Range = 57, Times = {0.94999999999999996}}, ["15375131191"] = {Name = "FlamingScourage", Range = 65, Times = {0.45000000000000001, 0.58999999999999997}}, ["18442438270"] = {Name = "FlamingScourageReversal", Range = 171, Times = {0.55000000000000004}}, ["17665724819"] = {Name = "FlareVolley", Range = 34, Times = {0.14999999999999999}}, ["15881820093"] = {Name = "FlashfireSweep", Range = 19, Times = {0.28000000000000003}}, ["9767020777"] = {Name = "Flashstrike", Range = 50, Times = {0.75}}, ["118991358495157"] = {Name = "ForgeGHCrit", Range = 21, Times = {0.45000000000000001}}, ["16899875441"] = {Name = "FrostGrab", Range = 53, Times = {0.57999999999999996}}, ["7608490737"] = {Name = "GaleFireForge", Range = 101, Times = {0.14999999999999999}}, ["6017393708"] = {Name = "GaleLunge", Range = 20, Times = {0.45000000000000001}}, ["6017418456"] = {Name = "GaleLungeGo", Range = 46, Times = {0.14999999999999999}}, ["5769290839"] = {Name = "Gaze", Times = {0.14999999999999999}}, ["4830408708"] = {Name = "GigaTest", Range = 23, Times = {0.20000000000000001}, Actions = {"Dodge"}}, ["6505077797"] = {Name = "GolemScreamDel", Times = {0.14999999999999999}}, ["6499077558"] = {Name = "GolemSlam", Range = 40, Times = {0.5}}, ["6500704554"] = {Name = "GolemSmackup", Range = 31, Times = {0.53000000000000003}, Actions = {"Dodge"}}, ["6501497627"] = {Name = "GolemSpin", Range = 50, Repeat = {3.5299999999999998, 0.20000000000000001}}, ["6501044846"] = {Name = "GolemStomp", Range = 31, Times = {0.51500000000000001}}, ["6502261630"] = {Name = "GolemStun", Times = {0.14999999999999999}}, ["8378263543"] = {Name = "GrandEruption", Range = 44, Times = {0.34999999999999998}}, ["8183996606"] = {Name = "GrandJavelin", Range = 38, Times = {0.40999999999999998}}, ["13989464729"] = {Name = "GranSudaCrit", Range = 50, Times = {0.62}}, ["11887892548"] = {Name = "GreatHammerUppercut", Range = 27, Times = {0.31}}, ["11887887621"] = {Name = "GreatswordUppercut", Range = 27, Times = {0.40000000000000002}}, ["7894367259"] = {Name = "GremorCrit", Range = 40, Times = {0.45000000000000001}}, ["12883012690"] = {Name = "GremorianCrit", Range = 33, Times = {0.45000000000000001}}, ["74575549085897"] = {Name = "GSBLADEHEAVYTHINGIDK", Range = 35, Times = {0.5, 1.3}}, ["7367818208"] = {Name = "GSCrit", Range = 23, Times = {0.80000000000000004}}, ["6675698010"] = {Name = "Gsword1", Range = 23, Times = {0.44500000000000001}}, ["6675703249"] = {Name = "GSword2", Range = 23, Times = {0.44500000000000001}}, ["11887876811"] = {Name = "GunUppercut", Range = 50, Times = {0.31}}, ["96388262269233"] = {Name = "HailbreakerChargedCrit", Range = 40, Times = {0.59999999999999998}}, ["88057174463397"] = {Name = "HailbreakerCrit", Range = 40, Times = {0.34999999999999998}}, ["9212883524"] = {Name = "halberd", Range = 13, Times = {0.67000000000000004}}, ["7968088101"] = {Name = "HeadButt", Range = 25, Times = {0.20000000000000001}}, ["6030770341"] = {Name = "HeavenlyWind", Range = 40, Times = {0.14999999999999999}}, ["6030850955"] = {Name = "HeavenlyWindSlam", Times = {0.14999999999999999}}, ["11363599835"] = {Name = "HeavyAerial", Range = 37, Times = {0.39000000000000001}}, ["9717753391"] = {Name = "HellFireAngel", Range = 51, Times = {1.05, 1.1799999999999999, 1.46, 1.74, 2.02, 2.2999999999999998, 2.5800000000000001, 2.8599999999999999}}, ["11308969885"] = {Name = "HeroFlameCrit", Range = 32, Times = {0.33000000000000002, 0.42999999999999999, 0.68000000000000005}}, ["11183196198"] = {Name = "HeroIceCrit", Range = 56, Times = {0.5}}, ["10904625331"] = {Name = "HeroLightningCrit", Range = 65, Times = {0.40000000000000002}}, ["11468287607"] = {Name = "HeroShadowCrit", Range = 30, Times = {0.45000000000000001}}, ["11312302005"] = {Name = "HeroWindCrit", Range = 25, Times = {0.40000000000000002}}, ["7616100008"] = {Name = "IceBeam", Range = 101, Times = {0.67000000000000004}}, ["9234812388"] = {Name = "Iceberg", Range = 65, Times = {1, 1.6599999999999999, 2.4700000000000002, 3.2799999999999998, 4.0899999999999999, 4.9000000000000004}}, ["7612017515"] = {Name = "IceBlade", Range = 21, Times = {0.40000000000000002}}, ["7612146010"] = {Name = "IceBlade2", Range = 20, Times = {0.45000000000000001}}, ["7613486472"] = {Name = "IceBladesSlideSlash", Range = 74, Times = {0.29999999999999999}}, ["10451150713"] = {Name = "IcebruteDrill", Times = {0.14999999999999999}}, ["10451129790"] = {Name = "IcebruteSlam", Range = 30, Times = {0.75}, Actions = {"Dodge"}}, ["10451138202"] = {Name = "IcebruteSwipe1", Range = 30, Times = {0.41499999999999998}, Actions = {"Dodge"}}, ["10451145418"] = {Name = "IcebruteSwipe2", Range = 30, Times = {0.41499999999999998}, Actions = {"Dodge"}}, ["15713914142"] = {Name = "IceCarve", Range = 30, Repeat = {0.37, 0.065000000000000002}}, ["16337192866"] = {Name = "IceCarveSpinLoop", Range = 60, Times = {0.39000000000000001}}, ["16337196055"] = {Name = "IceCarveSpinLoop (1)", Range = 60, Repeat = {0.14999999999999999, 0.089999999999999997}}, ["6448867791"] = {Name = "IceChoke", Range = 25, Times = {0.51000000000000001}}, ["6448880983"] = {Name = "IceChokeLeap", Range = 50, Times = {0.20000000000000001}, Actions = {"Dodge"}}, ["10451074652"] = {Name = "IceCrawl", Times = {0.14999999999999999}}, ["11438175479"] = {Name = "IcecrawlerSwipes", Range = 30, Times = {0.45000000000000001, 1.1499999999999999}}, ["7599113567"] = {Name = "IceDaggers", Range = 25, Times = {0.65000000000000002}}, ["5808939025"] = {Name = "IceEruption", Range = 21, Times = {0.56000000000000005}}, ["8467835626"] = {Name = "IceForge", Times = {0.14999999999999999}}, ["10413822826"] = {Name = "IceguyCombo", Range = 30, Times = {0.5, 1.25}}, ["10437902558"] = {Name = "IceGuyFlipThrow", Range = 100, Times = {1.03}}, ["10414162177"] = {Name = "IceguyForm", Times = {0.14999999999999999}}, ["11379682232"] = {Name = "IceguyJump", Times = {0.14999999999999999}}, ["10413826409"] = {Name = "IceGuyThrow", Range = 100, Times = {1.05}}, ["8265980703"] = {Name = "IceLance", Range = 40, Times = {0.39000000000000001}}, ["6055548639"] = {Name = "IceLasers", Range = 20, Times = {0.34999999999999998}}, ["17481300369"] = {Name = "IceSaint", Range = 30, Times = {0.34999999999999998}}, ["17481302463"] = {Name = "IceSaint2", Range = 17, Times = {0.20000000000000001}}, ["5808947929"] = {Name = "IceSlam", Times = {0.14999999999999999}}, ["7598898608"] = {Name = "IceSmash", Range = 22, Times = {0.59999999999999998}}, ["7599400319"] = {Name = "IceSmash2ndMove", Range = 25, Times = {0.47999999999999998}}, ["7543723607"] = {Name = "IceSpike", Times = {0.14999999999999999}}, ["8075129603"] = {Name = "IllusoryRealm", Range = 50, Times = {0.45000000000000001}, Actions = {"Dodge"}}, ["137594192318552"] = {Name = "Impel", Range = 52, Times = {0.45000000000000001, 0.56999999999999995, 0.83999999999999997}}, ["101606363724786"] = {Name = "ImperatorCrit", Range = 32, Times = {0.46999999999999997}}, ["74712624949815"] = {Name = "ImperatorsRunCrit", Range = 42, Times = {0.79000000000000004}}, ["16707867563"] = {Name = "ImperialCritExtend", Range = 40, Times = {0.51000000000000001}}, ["16746044904"] = {Name = "ImperialCritSlam", Range = 42, Times = {0.42499999999999999}}, ["16654099937"] = {Name = "ImperialStaff1", Range = 24, Times = {0.34999999999999998}}, ["16654105888"] = {Name = "ImperialStaff2", Range = 24, Times = {0.34999999999999998}}, ["16654113357"] = {Name = "ImperialStaff3", Range = 24, Times = {0.34999999999999998}}, ["16707905895"] = {Name = "ImperialVortex", Range = 100, Repeat = {0.14999999999999999, 0.040000000000000001}}, ["16754870267"] = {Name = "ImperialVortexWindup", Range = 12, Times = {0.34999999999999998}}, ["18109620534"] = {Name = "InfernoRunCrit", Range = 71, Times = {0.55000000000000004}}, ["13529982886"] = {Name = "IronHug", Range = 23, Times = {0.80000000000000004}}, ["126184250609926"] = {Name = "IronQuills", Range = 21, Times = {0.38}}, ["95573800736925"] = {Name = "IronReqRunningCrit", Range = 21, Times = {0.55000000000000004}}, ["128614295452457"] = {Name = "IronReqRunningCritLoop", Range = 60, Repeat = {0.14999999999999999, 0}}, ["13472893499"] = {Name = "IronSlam", Range = 40, Times = {0.65000000000000002}}, ["16873988732"] = {Name = "JetKick", Range = 52, Times = {0.45000000000000001}}, ["5750296638"] = {Name = "JoltGrabMagnet", Range = 71, Times = {0.56000000000000005}}, ["5750353585"] = {Name = "JoltGrabNormal", Range = 21, Times = {0.14999999999999999}}, ["16372476897"] = {Name = "JusKarita1", Range = 21, Times = {0.33000000000000002}}, ["16372478422"] = {Name = "JusKarita2", Range = 21, Times = {0.33000000000000002}}, ["16372479940"] = {Name = "JusKarita3", Range = 20, Times = {0.33000000000000002}}, ["8278933540"] = {Name = "JusKarita4", Range = 21, Times = {0.33000000000000002}}, ["8295145565"] = {Name = "JusKaritaCrit", Range = 24, Times = {0.45000000000000001}}, ["7013388154"] = {Name = "KaidoBreath", Range = 100, Times = {1.25}, Actions = {"Dodge"}}, ["7013342486"] = {Name = "KaidoCloseBreath", Range = 100, Times = {1.25}, Actions = {"Dodge"}}, ["7014497401"] = {Name = "KaidoStun", Times = {0.14999999999999999}}, ["7014172795"] = {Name = "KaidoSwipe", Range = 100, Times = {0.42999999999999999, 0.82999999999999996}}, ["7014547998"] = {Name = "KaidoTail", Range = 100, Times = {0.42999999999999999}}, ["18445833385"] = {Name = "KanaboCrit", Range = 23, Times = {1.1699999999999999}}, ["18441684191"] = {Name = "KanaboCritRunning", Range = 30, Repeat = {0.89000000000000001, 1}}, ["8278926990"] = {Name = "Karita1", Range = 20, Times = {0.315}}, ["8278929677"] = {Name = "Karita2", Range = 20, Times = {0.315}}, ["8278931393"] = {Name = "Karita3", Range = 20, Times = {0.315}}, ["15572651930"] = {Name = "KaritaDiveBomb_Fall", Range = 25, Times = {0.46999999999999997}}, ["15579751451"] = {Name = "KaritaDiveBombFall", Range = 28, Times = {0.28000000000000003}}, ["15420068194"] = {Name = "KaritaLeapRelease", Range = 27, Times = {0.14999999999999999}}, ["15420044707"] = {Name = "KaritaLeapWindup", Range = 25, Times = {0.35999999999999999}}, ["8367730650"] = {Name = "KaritaRunning", Range = 23, Times = {0.34999999999999998}}, ["7827886914"] = {Name = "KatanaCrit", Range = 50, Times = {0.46999999999999997}}, ["109165501462354"] = {Name = "KyrsglaiveCrit", Range = 32, Times = {0.69999999999999996}}, ["18319686489"] = {Name = "KyrswynterRunCrit", Range = 46, Times = {1.325}, Actions = {"Dodge"}}, ["18322559443"] = {Name = "KyrswynterStandCrit", Range = 27, Times = {0.5}}, ["8161039359"] = {Name = "Legion1", Range = 20, Times = {0.34000000000000002}}, ["8161043368"] = {Name = "Legion2", Range = 20, Times = {0.34000000000000002}}, ["8161044711"] = {Name = "Legion3", Range = 20, Times = {0.34000000000000002}}, ["8161094751"] = {Name = "Legion4", Range = 21, Times = {0.34000000000000002}}, ["8169914770"] = {Name = "LegionCrit", Range = 21, Times = {0.34999999999999998}}, ["8161046333"] = {Name = "LegionEquip", Times = {0.14999999999999999}}, ["6356249386"] = {Name = "LethalInjection", Range = 38, Times = {0.55000000000000004}}, ["15104780537"] = {Name = "LFTCrit1", Range = 21, Times = {0.45000000000000001}}, ["15105011815"] = {Name = "LFTCrit2", Range = 30, Times = {0.45000000000000001}}, ["15106225064"] = {Name = "LFTCrit3", Range = 42, Times = {0.46500000000000002}, Actions = {"Dodge"}}, ["7618253833"] = {Name = "LightningBeam", Range = 100, Times = {0.55000000000000004}}, ["7617742471"] = {Name = "LightningBeamFire", Range = 100, Times = {0.14999999999999999}}, ["7599168630"] = {Name = "LightningBlade", Range = 31, Times = {0.33000000000000002}}, ["5052240252"] = {Name = "LightningBladeMagnet", Range = 26, Times = {0.20000000000000001}}, ["5968282214"] = {Name = "LightningChargeUp", Times = {0.14999999999999999}}, ["7162928509"] = {Name = "LightningImpact", Times = {0.14999999999999999}}, ["6500291394"] = {Name = "LightningImpactDown", Range = 39, Times = {0.44}}, ["17481286354"] = {Name = "LightningSaint", Range = 48, Times = {0.57999999999999996, 1.28}}, ["5968796999"] = {Name = "LightningStreamCast", Range = 45, Times = {0.40000000000000002}}, ["7761251007"] = {Name = "LightningStreamCast (1)", Range = 100, Times = {0.14999999999999999}}, ["11186652658"] = {Name = "LightToll1", Range = 21, Times = {0.37}}, ["11186654931"] = {Name = "LightToll2", Range = 21, Times = {0.37}}, ["11186656574"] = {Name = "LightToll3", Range = 21, Times = {0.37}}, ["5680585677"] = {Name = "LionfishBite", Range = 45, Times = {0.40000000000000002, 1.05, 1.8500000000000001}}, ["14435770311"] = {Name = "LoadedPistol1", Range = 25, Times = {0.42999999999999999}}, ["14435773739"] = {Name = "LoadedPistol2", Range = 26, Times = {0.42999999999999999}}, ["14435778571"] = {Name = "LoadedPistol3", Range = 25, Times = {0.42999999999999999}}, ["11328614766"] = {Name = "LordsSlice", Range = 40, Times = {0.55000000000000004}}, ["89448051861345"] = {Name = "LumberAxe", Range = 16, Times = {0.41999999999999998}}, ["7599410106"] = {Name = "MaceCrit", Range = 20, Times = {0.55000000000000004}}, ["5805183957"] = {Name = "MaceOneHand1", Range = 20, Times = {0.36499999999999999}}, ["5805191624"] = {Name = "MaceOneHand2", Range = 20, Times = {0.36499999999999999}}, ["5805194816"] = {Name = "MaceOneHand3", Range = 20, Times = {0.36499999999999999}}, ["5805138186"] = {Name = "MaceTwoHand1", Range = 20, Times = {0.36499999999999999}}, ["4880830128"] = {Name = "MaceTwoHand2", Range = 20, Times = {0.36499999999999999}}, ["4880833465"] = {Name = "MaceTwoHand3", Range = 20, Times = {0.36499999999999999}}, ["11887898774"] = {Name = "MaceUppercut", Range = 20, Times = {0.315}}, ["12138857946"] = {Name = "Malice1", Range = 27, Times = {0.39000000000000001}}, ["12138860062"] = {Name = "Malice2", Range = 27, Times = {0.39000000000000001}}, ["12138861998"] = {Name = "Malice3", Range = 27, Times = {0.39000000000000001}}, ["12138863931"] = {Name = "Malice4", Range = 27, Times = {0.39000000000000001}}, ["12496640760"] = {Name = "MaliceAerial", Range = 33, Times = {0.42999999999999999}}, ["12138869158"] = {Name = "MaliceCrit", Range = 30, Times = {0.55000000000000004}}, ["12496646061"] = {Name = "MaliceRunning", Range = 25, Times = {0.40000000000000002}}, ["8375086403"] = {Name = "MastersFlourish", Range = 31, Times = {0.39000000000000001}}, ["110510943038279"] = {Name = "MawbladesCrit", Range = 21, Times = {0.65000000000000002, 0.90000000000000002}}, ["81062541535552"] = {Name = "MayhemHeavy", Range = 20, Times = {0.92000000000000004}}, ["85523657178401"] = {Name = "MayhemLight", Range = 28, Times = {0.40000000000000002}}, ["132164383275060"] = {Name = "MayhemMedium", Range = 45, Times = {0.5}}, ["11638263796"] = {Name = "MechaGatling", Range = 20, Repeat = {0.26000000000000001, 0.050000000000000003}}, ["8232243591"] = {Name = "MechArm", Range = 40, Times = {0.90000000000000002}, Actions = {"Dodge"}}, ["9357410713"] = {Name = "MechaSharkoLaser", Range = 100, Times = {1.6000000000000001}}, ["8295920689"] = {Name = "MechBarrage", Range = 40, Times = {0.40999999999999998}}, ["8213425641"] = {Name = "MechGround", Range = 40, Times = {0.70999999999999996}, Actions = {"Dodge"}}, ["11867360757"] = {Name = "MechLava", Range = 64, Times = {0.77000000000000002}}, ["11834545925"] = {Name = "MechLifeSuck", Range = 30, Times = {0.40000000000000002}}, ["8126520709"] = {Name = "MechPunch", Range = 40, Times = {0.59999999999999998}}, ["11834549387"] = {Name = "MechStomp", Range = 65, Times = {0.90000000000000002}}, ["11834551880"] = {Name = "MechSwipe", Range = 79, Times = {1.05}, Actions = {"Dodge"}}, ["14953939237"] = {Name = "MetalBall", Range = 51, Times = {0.55000000000000004}}, ["13269418897"] = {Name = "MetalDropKick", Range = 31, Times = {0.40000000000000002}}, ["9551012380"] = {Name = "MetalEruption", Range = 13, Times = {0.59999999999999998}, Actions = {"Dodge"}}, ["16550960639"] = {Name = "MetalFakeout", Range = 32, Times = {0.52000000000000002}}, ["13338519421"] = {Name = "MetalGatling", Range = 72, Times = {0.79000000000000004}}, ["13262891882"] = {Name = "MetalKick", Range = 18, Times = {0.84999999999999998}}, ["13408478146"] = {Name = "MetalRain", Range = 71, Times = {1.45}}, ["13319847815"] = {Name = "MetalRampart", Range = 20, Times = {0.29999999999999999}}, ["5074479705"] = {Name = "MiniCrabDoubleSwipe", Range = 15, Times = {0.65000000000000002, 0.87}}, ["87085678581483"] = {Name = "MirrorIllusion", Range = 31, Times = {0.45000000000000001}, Actions = {"Dodge"}}, ["17108566269"] = {Name = "MudBruteHeavyPunch", Range = 26, Times = {0.65000000000000002}, Actions = {"Dodge"}}, ["17108826294"] = {Name = "MudBruteLeap", Range = 100, Times = {0.62}, Actions = {"Dodge"}}, ["17108258606"] = {Name = "MudBrutePunch1", Range = 30, Times = {0.39000000000000001}}, ["5832828296"] = {Name = "MudskipperBlast", Range = 61, Times = {1}, Actions = {"Dodge"}}, ["7616407967"] = {Name = "Navae1", Range = 21, Times = {0.35999999999999999}}, ["6063188218"] = {Name = "Navae2", Range = 21, Times = {0.35999999999999999}}, ["6063195211"] = {Name = "Navae3", Range = 21, Times = {0.35999999999999999}}, ["9597289518"] = {Name = "Navae4", Range = 21, Times = {0.35999999999999999}}, ["13246809405"] = {Name = "NeedleBarrageBlast", Range = 40, Times = {0.45000000000000001}}, ["75485891279258"] = {Name = "NemitsSickleCrit", Range = 19, Times = {0.34999999999999998}}, ["83123470732503"] = {Name = "NightAxeCrit", Range = 23, Times = {0.52000000000000002}}, ["18553734325"] = {Name = "NocturneCrit", Range = 26, Times = {0.75}}, ["18556305100"] = {Name = "NocturneFollowupCrit", Range = 25, Times = {0.40000000000000002}}, ["7391446645"] = {Name = "NPCNavaeCrit", Range = 21, Times = {0.75}}, ["15229223629"] = {Name = "Onslaught", Range = 24, Times = {0.71999999999999997}}, ["7673097597"] = {Name = "OwlCharge", Range = 64, Times = {0.42999999999999999}, Actions = {"Dodge"}}, ["7673188481"] = {Name = "OwlFinishDel", Times = {0.14999999999999999}}, ["7675272455"] = {Name = "OwlJumpDel", Times = {0.14999999999999999}}, ["7675544287"] = {Name = "OwlLandGrab", Range = 90, Times = {0.17000000000000001}, Actions = {"Dodge"}}, ["7673135333"] = {Name = "OwlLoopDel", Times = {0.14999999999999999}}, ["7639648215"] = {Name = "OwlSwipe1", Range = 50, Times = {0.40000000000000002}}, ["7639988883"] = {Name = "OwlSwipe2", Range = 50, Times = {0.69999999999999996}}, ["13567686046"] = {Name = "OxidizingRush", Range = 31, Times = {0.54000000000000004}}, ["18939487172"] = {Name = "PalmStrike", Range = 22, Times = {0.39000000000000001}}, ["10133821631"] = {Name = "ParasiticLeach", Range = 100, Times = {0.14999999999999999, 0.28499999999999998, 0.56999999999999995, 0.85499999999999998, 1.1399999999999999, 1.425, 1.71, 1.9950000000000001, 2.2799999999999998, 2.5649999999999999, 2.8500000000000001}}, ["80709298050884"] = {Name = "PasterCrit", Range = 16, Times = {0.71999999999999997}}, ["15941738769"] = {Name = "PermafrostPrison", Range = 62, Times = {0.29999999999999999}}, ["12071942369"] = {Name = "PetrasCritFinisher", Range = 32, Times = {0.68000000000000005}}, ["12071557016"] = {Name = "PetrasCritGo", Range = 31, Times = {0.14999999999999999}}, ["12071495751"] = {Name = "PetrasCritWindup", Range = 21, Times = {0.55000000000000004}}, ["14435763579"] = {Name = "Pistol1", Range = 32, Times = {0.34999999999999998}}, ["14435766591"] = {Name = "Pistol2", Range = 32, Times = {0.34999999999999998}}, ["17108040817"] = {Name = "PistolRunningAttack", Range = 27, Times = {0.29999999999999999}}, ["14181029595"] = {Name = "PrecisionCuts", Range = 19, Times = {0.29499999999999998, 0.41499999999999998, 0.68500000000000005}}, ["8375571405"] = {Name = "PressureBlast", Range = 40, Times = {0.65000000000000002}}, ["6385670557"] = {Name = "PrimaBreak", Times = {0.14999999999999999}}, ["9225086332"] = {Name = "PrimaGrab", Range = 100, Times = {0.82999999999999996}, Actions = {"Dodge"}}, ["9224920648"] = {Name = "PrimaLeap", Range = 100, Times = {1.05}, Actions = {"Dodge"}}, ["9225081967"] = {Name = "PrimaPunch", Range = 100, Times = {0.75}, Actions = {"Dodge"}}, ["6438111139"] = {Name = "PrimaPunt", Range = 100, Times = {0.91500000000000004}, Actions = {"Dodge"}}, ["8941331579"] = {Name = "PrimaRocks", Range = 100, Times = {1.05}}, ["8940731625"] = {Name = "PrimaScream\r", Range = 100, Times = {0.90000000000000002}, Actions = {"Dodge"}}, ["6348124724"] = {Name = "PrimaSnatch", Range = 100, Times = {0.82999999999999996}, Actions = {"Dodge"}}, ["9225098544"] = {Name = "PrimaStomp", Range = 100, Times = {0.64000000000000001}}, ["6347657585"] = {Name = "PrimaStomp1", Range = 100, Times = {0.60499999999999998}}, ["6346656673"] = {Name = "PrimaSwing1", Range = 100, Times = {0.78000000000000003}, Actions = {"Dodge"}}, ["6432260013"] = {Name = "PrimaTriple", Range = 100, Times = {0.69499999999999995, 1.2450000000000001, 1.9450000000000001}}, ["12706574441"] = {Name = "PromDraw", Range = 78, Times = {0.35999999999999999}}, ["12337662319"] = {Name = "ProminenceDraw", Range = 20, Times = {0.55000000000000004}}, ["12772036355"] = {Name = "Punishment", Range = 31, Times = {0.16}}, ["16372412925"] = {Name = "PurpleCloud1", Range = 21, Times = {0.35999999999999999}}, ["16372422960"] = {Name = "PurpleCloud2", Range = 21, Times = {0.35999999999999999}}, ["16372427756"] = {Name = "PurpleCloud3", Range = 21, Times = {0.35999999999999999}}, ["16387874493"] = {Name = "PurpleCloudCrit", Range = 30, Times = {0.68999999999999995}}, ["71282727175994"] = {Name = "PyreCrouchCrit", Range = 24, Times = {0.29999999999999999}}, ["17115889868"] = {Name = "PyrecrouchVariant", Range = 11, Times = {0.29999999999999999}}, ["17119287814"] = {Name = "PyresAerialCrit", Range = 50, Times = {0.55000000000000004}}, ["17208601112"] = {Name = "PyresAerialM1", Range = 50, Times = {0.40000000000000002}}, ["104003503692240"] = {Name = "PyresRunningCrit", Range = 48, Times = {0.14999999999999999}}, ["93913813469029"] = {Name = "PyresRunningCritWindup", Range = 26, Times = {0.17000000000000001}}, ["17197593993"] = {Name = "PyresSlash1", Range = 23, Times = {0.39000000000000001}}, ["17197704130"] = {Name = "PyresSlash2", Range = 22, Times = {0.39000000000000001}}, ["17197732174"] = {Name = "PyresSlash3", Range = 22, Times = {0.39000000000000001}}, ["17134046321"] = {Name = "PyresSlidingCrit", Range = 40, Times = {0.26000000000000001}}, ["17116756734"] = {Name = "PyresStandingCrit", Range = 36, Times = {0.44500000000000001, 1.0449999999999999}}, ["16536580165"] = {Name = "QuartzCrit", Range = 28, Times = {0.5}}, ["16526843767"] = {Name = "QuartzCritAerial", Range = 36, Times = {0.57999999999999996, 1.25}}, ["13413457604"] = {Name = "RadiantDawn", Range = 31, Times = {0.94999999999999996}, Actions = {"Dodge"}}, ["9832721746"] = {Name = "Railblade1", Range = 24, Times = {0.41499999999999998}}, ["9832724876"] = {Name = "Railblade2", Range = 24, Times = {0.41499999999999998}}, ["9832727905"] = {Name = "Railblade3", Range = 24, Times = {0.41499999999999998}}, ["9863424290"] = {Name = "RailCrit", Range = 26, Times = {0.40000000000000002}}, ["9893133020"] = {Name = "RailCritAerial", Range = 54, Times = {0.52000000000000002}}, ["8150828674"] = {Name = "RapidPunches", Range = 100, Times = {0.45000000000000001}}, ["8150846354"] = {Name = "RapidPunchesBarrage", Range = 17, Times = {0.25, 0.5}}, ["8379406836"] = {Name = "RapidSlashes", Range = 41, Times = {0.56000000000000005}}, ["8249175106"] = {Name = "Rapier1", Range = 25, Times = {0.31}}, ["8249177669"] = {Name = "Rapier2", Range = 25, Times = {0.31}}, ["8249271040"] = {Name = "RapierCrit", Range = 23, Times = {0.45000000000000001}}, ["18592047703"] = {Name = "RapturePunch1", Range = 17, Times = {0.34999999999999998}}, ["122286859045617"] = {Name = "RazorBlitz", Range = 30, Times = {0.46999999999999997}}, ["15238144593"] = {Name = "Relentless Flame", Range = 20, Times = {0.45000000000000001}}, ["82111969749817"] = {Name = "RelentlessHeavy", Range = 70, Times = {1.01}}, ["110691694093015"] = {Name = "RelentlessLight", Range = 100, Times = {0.97999999999999998}}, ["72748965289041"] = {Name = "RelentlessMedium", Range = 46, Times = {1.1499999999999999}}, ["18589175041"] = {Name = "Restrain", Range = 21, Times = {0.59999999999999998}}, ["18585956004"] = {Name = "Restrain2", Range = 21, Times = {0.59999999999999998}}, ["8066909599"] = {Name = "Revenge", Range = 100, Times = {0.45000000000000001}}, ["130566156191218"] = {Name = "ReverieCrit", Range = 28, Times = {0.69999999999999996}}, ["17665624417"] = {Name = "RhythmAdvance", Range = 27, Times = {0.14999999999999999}}, ["7565307809"] = {Name = "RifleAerialShot", Range = 20, Times = {0.29999999999999999}}, ["17108126093"] = {Name = "RifleRunning", Range = 34, Times = {0.35999999999999999}}, ["8172871094"] = {Name = "RifleSpearCrit", Range = 29, Times = {0.45000000000000001}}, ["9928429385"] = {Name = "RifleSwing1", Range = 21, Times = {0.44}}, ["9928485641"] = {Name = "RifleSwing2", Range = 21, Times = {0.44}}, ["9930447958"] = {Name = "RifleSwing3", Range = 21, Times = {0.44}}, ["5953326460"] = {Name = "RisingFlame", Range = 35, Times = {0.45000000000000001}}, ["5953334475"] = {Name = "RisingFlameUp", Times = {0.14999999999999999}}, ["15121611060"] = {Name = "RisingFrost", Range = 50, Repeat = {0.45000000000000001, 0.20000000000000001}}, ["139465383955578"] = {Name = "RisingHeavy", Range = 36, Times = {0.41999999999999998}}, ["100709561068031"] = {Name = "RisingLight", Range = 25, Times = {0.25}}, ["101880653361558"] = {Name = "RisingMedium", Range = 23, Times = {0.33000000000000002}}, ["9149348937"] = {Name = "RisingShadow", Range = 26, Times = {0.5}}, ["12333753799"] = {Name = "RisingThunder", Range = 25, Times = {0.38}}, ["12333759044"] = {Name = "RisingThunderGo", Range = 31, Times = {0.151}}, ["15214200859"] = {Name = "RisingThunderWindup", Range = 15, Repeat = {0.45000000000000001, 0}}, ["7794268358"] = {Name = "RisingWindCast", Times = {0.14999999999999999}}, ["7794260173"] = {Name = "RisingWindWindup", Range = 32, Times = {0.28000000000000003}}, ["13643852843"] = {Name = "RocketLance", Range = 29, Times = {0.45000000000000001}}, ["85298007288557"] = {Name = "RockmallerCrit", Range = 18, Times = {0.5}}, ["121199564710724"] = {Name = "RockmallerCritAerial", Range = 21, Times = {0.42999999999999999}}, ["13253662736"] = {Name = "RodAssault", Range = 26, Times = {0.37}}, ["126513657913280"] = {Name = "RosensAerialCrit", Range = 31, Times = {0.38}}, ["128929685763553"] = {Name = "RosensCrit", Range = 50, Repeat = {0.29999999999999999, 0}}, ["4699358112"] = {Name = "RunningAttack", Range = 26, Times = {0.45000000000000001}}, ["6669352471"] = {Name = "RunningAttackGS", Range = 25, Times = {0.5}}, ["17116112176"] = {Name = "RUNNINGCRIT", Range = 11, Times = {0.14999999999999999}}, ["17116105751"] = {Name = "RunningCritStartup", Range = 15, Times = {0.56000000000000005}}, ["18592050844"] = {Name = "RupturePunch2", Range = 21, Times = {0.34999999999999998}}, ["17481282052"] = {Name = "SaintsFire", Range = 32, Times = {0.97999999999999998}}, ["17481293842"] = {Name = "SaintsGale", Range = 40, Times = {0.40000000000000002}}, ["84099118348290"] = {Name = "SanguineDive", Range = 23, Times = {0.22}}, ["103325425676000"] = {Name = "ScalesplitterCrit", Range = 23, Times = {0.42999999999999999}}, ["86209273858155"] = {Name = "ScarletCannon", Range = 81, Times = {0.45000000000000001}}, ["132405692502171"] = {Name = "ScarletCyclone", Range = 22, Times = {0.45000000000000001, 0.84999999999999998}}, ["11493920418"] = {Name = "Scythe1", Range = 22, Times = {0.40000000000000002}}, ["11493923277"] = {Name = "Scythe2", Range = 24, Times = {0.40000000000000002}}, ["11493924588"] = {Name = "ScytheRunning", Range = 25, Times = {0.35999999999999999}}, ["121029419529086"] = {Name = "SekiroSakuraDance", Range = 22, Times = {0.40000000000000002, 1.3999999999999999}}, ["8095864854"] = {Name = "SerpentCrit", Range = 26, Times = {0.56499999999999995}}, ["9360837202"] = {Name = "ShadeBringer", Range = 30, Times = {0.53000000000000003}}, ["9416602808"] = {Name = "ShadeBringer (1)", Range = 40, Times = {0.40000000000000002}}, ["9470857690"] = {Name = "ShadeBringer (2)", Range = 25, Times = {0.22}}, ["9470822568"] = {Name = "ShadeBringerMulti", Range = 25, Times = {0.22}}, ["9365486663"] = {Name = "ShadeBringerSlash", Range = 35, Times = {0.42499999999999999}}, ["9366093103"] = {Name = "ShadeBringerSpring", Range = 30, Times = {0.34999999999999998}}, ["9359697890"] = {Name = "ShadeDevour", Range = 23, Times = {0.40000000000000002}}, ["9359720148"] = {Name = "ShadeDevourGo", Range = 25, Times = {0.19, 0.33000000000000002}}, ["9460156259"] = {Name = "ShadeSlash", Range = 35, Times = {0.42499999999999999}}, ["5865907089"] = {Name = "ShadowArcWindup", Range = 20, Times = {0.59999999999999998}, Actions = {"Dodge"}}, ["6318273143"] = {Name = "ShadowAssault", Range = 25, Times = {0.45000000000000001}}, ["8018953639"] = {Name = "ShadowEruption", Times = {0.14999999999999999}}, ["8018881257"] = {Name = "ShadowEruptionWindup", Range = 35, Times = {0.34999999999999998}}, ["6415085564"] = {Name = "ShadowGun", Range = 101, Times = {0.28000000000000003}}, ["6415074870"] = {Name = "ShadowGunWindup", Times = {0.14999999999999999}}, ["6701095669"] = {Name = "ShadowMeteor", Times = {0.14999999999999999}}, ["7620630583"] = {Name = "ShadowRoarLoop", Range = 67, Times = {0.29999999999999999, 0.69999999999999996, 1.25}}, ["7620633231"] = {Name = "ShadowRoarWindup", Range = 67, Times = {0.47999999999999998}}, ["17481296528"] = {Name = "ShadowSaint", Range = 40, Times = {0.59999999999999998}}, ["9236066780"] = {Name = "ShardBow", Range = 60, Times = {0.5}}, ["11710417615"] = {Name = "sharko_coral_v2", Range = 90, Times = {0.40000000000000002}}, ["9903304018"] = {Name = "SharkoAlphaGrab", Range = 20, Times = {0.40000000000000002}, Actions = {"Dodge"}}, ["11710316011"] = {Name = "SharkoBite", Range = 35, Times = {0.5}, Actions = {"Dodge"}}, ["5641344204"] = {Name = "SharkoCoral", Range = 150, Times = {0.40000000000000002}}, ["5121733951"] = {Name = "SharkoDouble", Range = 36, Times = {0.40000000000000002, 0.90000000000000002}}, ["5659487786"] = {Name = "SharkoDustOffDel", Times = {0.14999999999999999}}, ["11710290503"] = {Name = "SharkoKick", Range = 40, Times = {0.55000000000000004}, Actions = {"Dodge"}}, ["9356892933"] = {Name = "SharkoMechaMinigun", Range = 70, Times = {0.40000000000000002}}, ["5121896072"] = {Name = "SharkoPunt", Range = 35, Times = {0.40000000000000002}, Actions = {"Dodge"}}, ["5641574212"] = {Name = "SharkoScream", Range = 100, Times = {0.40000000000000002}, Actions = {"Dodge"}}, ["5644214359"] = {Name = "SharkoStun", Times = {0.14999999999999999}}, ["5117879514"] = {Name = "SharkoSwipe", Range = 35, Times = {0.40000000000000002}}, ["7830946229"] = {Name = "ShotelCrit", Range = 30, Times = {0.45000000000000001}}, ["9422599069"] = {Name = "ShoulderBash", Range = 16, Times = {0.35999999999999999}}, ["9400896040"] = {Name = "ShoulderCharge", Range = 30, Times = {0.14999999999999999}}, ["8198764550"] = {Name = "SingTaunt", Range = 100, Times = {0.23000000000000001}, Actions = {"Dodge"}}, ["8131374542"] = {Name = "SKnightAircut", Range = 100, Times = {0.47999999999999998}}, ["85401018793125"] = {Name = "SKnightAircut (1)", Range = 102, Times = {0.47999999999999998}}, ["106711913879378"] = {Name = "SKnightKick", Range = 80, Times = {0.42999999999999999}, Actions = {"Dodge"}}, ["8131156119"] = {Name = "SKnightKick (1)", Range = 40, Times = {0.40999999999999998}, Actions = {"Dodge"}}, ["111024000122473"] = {Name = "SKnightPunch", Range = 242, Times = {0.84999999999999998}, Actions = {"Dodge"}}, ["8131612979"] = {Name = "SKnightPunch (1)", Range = 100, Times = {0.80000000000000004}, Actions = {"Dodge"}}, ["8131065347"] = {Name = "SKnightStun", Times = {0.14999999999999999}}, ["72369061749089"] = {Name = "SKnightSwing1", Range = 80, Times = {0.42999999999999999}}, ["8130745441"] = {Name = "SKnightSwing1 (1)", Range = 40, Times = {0.40999999999999998}}, ["138936750616581"] = {Name = "SKnightSwing2", Range = 80, Times = {0.42999999999999999}}, ["8130778356"] = {Name = "SKnightSwing2 (1)", Range = 40, Times = {0.40999999999999998}}, ["16214012662"] = {Name = "SkyshatterKick", Range = 81, Times = {1.5700000000000001, 1.75}}, ["18129125142"] = {Name = "SkyShatterSlam", Range = 54, Times = {0.65000000000000002}}, ["14428696078"] = {Name = "SoulflareSiphon", Range = 21, Times = {0.45000000000000001}}, ["18510057229"] = {Name = "SoulthornCrit", Range = 51, Times = {0.81999999999999995}}, ["7627372304"] = {Name = "Spear1", Range = 27, Times = {0.35999999999999999}}, ["7627558238"] = {Name = "Spear2", Range = 27, Times = {0.35999999999999999}}, ["7351158603"] = {Name = "SpearCrit", Range = 21, Times = {0.41999999999999998}}, ["5827250000"] = {Name = "SpearRunning", Range = 25, Times = {0.38}}, ["5827423063"] = {Name = "SpearRunning2Hand", Range = 51, Times = {0.34999999999999998}}, ["11887901212"] = {Name = "SpearUppercut", Range = 27, Times = {0.32500000000000001}}, ["94626092299428"] = {Name = "Spectral1", Range = 16, Times = {0.33000000000000002}}, ["88620745767944"] = {Name = "Spectral2", Range = 16, Times = {0.33000000000000002}}, ["137565901647190"] = {Name = "Spectral3", Range = 16, Times = {0.33000000000000002}}, ["131207934895342"] = {Name = "SpectralCrit", Range = 18, Times = {0.5}}, ["18208445321"] = {Name = "SpindleCrit", Range = 25, Times = {0.63}}, ["18193351510"] = {Name = "SpindleRunningCrit", Range = 33, Times = {0.66000000000000003}}, ["6922310516"] = {Name = "SquibboEruption", Range = 50, Times = {0.29999999999999999}, Actions = {"Dodge"}}, ["6922103707"] = {Name = "SquibboKick", Range = 25, Times = {0.19}}, ["6916513795"] = {Name = "SquibboPunch1", Range = 25, Times = {0.19}}, ["6916546485"] = {Name = "SquibboPunch2", Range = 25, Times = {0.19}}, ["6916545890"] = {Name = "SquibboPunch3", Range = 25, Times = {0.19}}, ["13799614234"] = {Name = "SquibboSlash1", Range = 31, Times = {0.22}}, ["13799655062"] = {Name = "SquibboSlash2", Range = 30, Times = {0.22}}, ["13799693320"] = {Name = "SquibboSlash3", Range = 30, Times = {0.22}}, ["6922042769"] = {Name = "SquibboTackle\r", Range = 25, Times = {0.19}}, ["9461044698"] = {Name = "StarkindredAscension2", Range = 50, Times = {0.37}, Actions = {"Dodge"}}, ["9941118927"] = {Name = "StarkindredCelestial", Range = 25, Times = {0.42999999999999999}}, ["9919986614"] = {Name = "StarkindredSinister", Range = 25, Times = {0.46500000000000002, 0.71499999999999997, 1.115}}, ["8857099063"] = {Name = "StormBlades", Range = 30, Times = {0.38}}, ["11889580367"] = {Name = "StormbreakerCrit", Range = 31, Times = {0.65000000000000002}}, ["11890861307"] = {Name = "StormbreakerRecover", Range = 50, Times = {0.75}}, ["7599175716"] = {Name = "StormcallerSlash", Range = 30, Times = {0.72999999999999998}}, ["13599246952"] = {Name = "StormseyeCrit1", Range = 26, Times = {0.23000000000000001}}, ["13599258715"] = {Name = "StormseyeCrit2", Range = 26, Times = {0.23000000000000001}}, ["13599352721"] = {Name = "StormseyeCrit3", Range = 26, Times = {0.14999999999999999}}, ["13610101542"] = {Name = "StormseyeCritWindup", Range = 45, Times = {0.55000000000000004}}, ["8085349676"] = {Name = "StrongLeft", Range = 31, Times = {0.46999999999999997}}, ["7600160919"] = {Name = "Sword1", Range = 24, Times = {0.37}}, ["7600224169"] = {Name = "Sword2", Range = 24, Times = {0.37}}, ["7318254065"] = {Name = "SwordCrit", Range = 18, Times = {0.65000000000000002}}, ["9484850093"] = {Name = "SwordKick", Range = 18, Times = {0.37}}, ["11887874227"] = {Name = "SwordUppercut", Range = 27, Times = {0.315}}, ["10104294736"] = {Name = "SymbioticLink", Range = 100, Times = {0.29999999999999999}}, ["18742913661"] = {Name = "TableFlip", Range = 31, Times = {0.54000000000000004}}, ["10168596953"] = {Name = "TacetDropkick", Range = 80, Times = {1.3500000000000001}}, ["17665602554"] = {Name = "TacetKick", Range = 21, Times = {0.25}}, ["15789927733"] = {Name = "TempestBlitz", Range = 58, Times = {0.14999999999999999}}, ["7667146179"] = {Name = "TempestWind", Range = 30, Times = {0.25}}, ["9657469282"] = {Name = "Tempo", Range = 25, Times = {0.14999999999999999}}, ["9921853885"] = {Name = "ThresherKingSlam", Range = 30, Times = {0.75}, Actions = {"Dodge"}}, ["9474993606"] = {Name = "ThresherNightmareBreath", Range = 50, Times = {1.05, 1.2, 1.5, 1.8, 2.1000000000000001}}, ["11095471496"] = {Name = "ThresherNightmareFear", Range = 50, Times = {0.45000000000000001, 1.8}}, ["7861127585"] = {Name = "ThunderKick", Range = 27, Times = {0.55000000000000004}}, ["7861135817"] = {Name = "ThunderKick2", Times = {0.14999999999999999}}, ["6323271517"] = {Name = "Tornado", Range = 22, Times = {0.45000000000000001}}, ["10357806593"] = {Name = "TornadoKick", Range = 51, Times = {0.5}}, ["17363185033"] = {Name = "TridentCrit", Range = 42, Times = {0.37}}, ["10358800338"] = {Name = "triple_wind_kick", Range = 100, Times = {0.63, 1.0800000000000001, 1.6799999999999999, 2.2799999999999998}}, ["16926301301"] = {Name = "TripleKick", Range = 20, Times = {0.19}}, ["8041947316"] = {Name = "TurtleBarrage", Range = 96, Repeat = {0.55000000000000004, 0.34999999999999998}}, ["6728862735"] = {Name = "TurtleSwipe\r", Range = 40, Times = {0.5}}, ["6728950754"] = {Name = "TurtleTriple", Range = 25, Times = {0.5, 1.2, 2.0499999999999998}}, ["123456225328134"] = {Name = "Twinblade1", Range = 21, Times = {0.40000000000000002}}, ["107653610777693"] = {Name = "Twinblade2", Range = 20, Times = {0.40000000000000002}}, ["95071929775027"] = {Name = "TwinbladeAerial", Range = 33, Times = {0.40000000000000002}}, ["82342705344145"] = {Name = "TwinbladeRunning", Range = 26, Times = {0.45000000000000001}}, ["16213151807"] = {Name = "Twincleave", Range = 35, Times = {0.45000000000000001}}, ["101420289979512"] = {Name = "Twinstrikes", Range = 21, Times = {0.625}}, ["16394277950"] = {Name = "TwisterKicks", Range = 24, Times = {0.46000000000000002}}, ["108775350619127"] = {Name = "Updraft", Range = 26, Times = {0.41999999999999998}}, ["71878544499504"] = {Name = "VeinTendrils", Times = {0.14999999999999999}}, ["137539842058795"] = {Name = "VeinTendrilsWindup", Range = 102, Times = {0.84999999999999998}}, ["14428522483"] = {Name = "ViciousDescent", Range = 31, Times = {0.75}}, ["77966503093128"] = {Name = "VigilLongswordCrit", Range = 19, Times = {0.55000000000000004}}, ["17292769123"] = {Name = "WardenCrit1", Range = 30, Times = {0.625}}, ["17293877605"] = {Name = "WardenCrit2", Range = 23, Times = {0.27000000000000002}}, ["5786514661"] = {Name = "WardensBlade", Range = 30, Times = {0.29999999999999999}, Actions = {"Dodge"}}, ["5786525661"] = {Name = "WardensBlade (1)", Range = 50, Times = {0.22500000000000001}, Actions = {"Dodge"}}, ["9209255758"] = {Name = "WhalingCrit", Range = 37, Times = {0.31}}, ["14976640312"] = {Name = "WhirlingBlade", Range = 20, Times = {0.40000000000000002}}, ["6428533082"] = {Name = "WidowCrunch", Range = 100, Times = {0.55000000000000004}, Actions = {"Dodge"}}, ["6428525211"] = {Name = "WidowDouble", Range = 100, Times = {0.31}}, ["6428519131"] = {Name = "WidowLeftSwing", Range = 100, Times = {0.55000000000000004}}, ["6428514850"] = {Name = "WidowRightSwing", Range = 100, Times = {0.72999999999999998}}, ["6428530032"] = {Name = "WidowSpit", Range = 100, Times = {0.65000000000000002}, Actions = {"Dodge"}}, ["7666433622"] = {Name = "WindBlade", Range = 50, Times = {0.59999999999999998}}, ["7666455222"] = {Name = "WindBladeSlash", Times = {0.14999999999999999}}, ["6466993564"] = {Name = "WindCarve", Range = 20, Times = {0.45000000000000001, 0.65000000000000002, 1, 1.3500000000000001, 1.7}}, ["15449613429"] = {Name = "WindForge", Range = 100, Times = {1.5800000000000001}}, ["8310877920"] = {Name = "WindGun", Range = 71, Times = {0.45000000000000001}}, ["5968288116"] = {Name = "WindPassage", Range = 100, Times = {0.38}}, ["77160956516659"] = {Name = "Wither1", Range = 25, Times = {0.37}}, ["119672037814127"] = {Name = "Wither2", Range = 25, Times = {0.37}}, ["113419264758259"] = {Name = "Wither3", Range = 25, Times = {0.37}}, ["99308528426034"] = {Name = "WitherCrit", Range = 25, Times = {0.48999999999999999, 0.83999999999999997}}, ["18445492872"] = {Name = "WraithclawCrit", Range = 50, Repeat = {0.42499999999999999, 0.10000000000000001}}, ["18445489160"] = {Name = "WraithclawCritAerial", Range = 50, Times = {0.42499999999999999}}, ["96971457742631"] = {Name = "WSRoar", Range = 300, Times = {5.4800000000000004}}, ["98206272834105"] = {Name = "WSRoll", Range = 300, Times = {6.4500000000000002}}, ["16955614856"] = {Name = "WyrmtoothCrit", Range = 26, Times = {0.5}}, ["16961331275"] = {Name = "WyrmtoothSlideCrit", Range = 40, Times = {0.40000000000000002}}}
  _o12678.Parts = {["WaterComing"] = {Name = "AbyssalRidge", Range = 13, Times = {0.22}, Actions = {"Dodge"}}, ["Slash"] = {Name = "ArdourSlash", Range = 37, Times = {0.10000000000000001}}, ["Azureflames"] = {Name = "AzureFlareVolley", Range = 25, Times = {0.10000000000000001}}, ["BloodCross"] = {Name = "BloodCross", Range = 18, Times = {0.10000000000000001}}, ["Mid"] = {Name = "BloodCyclone", Range = 13, Times = {0.10000000000000001, 0.20000000000000001}}, ["BloodBall"] = {Name = "BloodOrb", Range = 20, Times = {0.10000000000000001}}, ["BloodSlash"] = {Name = "BloodSlash", Range = 40, Times = {0.10000000000000001}}, ["Bullet"] = {Name = "Bullet", Range = 20, Times = {0.10000000000000001}}, ["CrystalLaser"] = {Name = "CrystalLaser", Range = 25, Times = {0.10000000000000001}}, ["CBNormal"] = {Name = "CurvedCrit", Range = 20, Times = {0.10000000000000001, 0.13}}, ["DukeBlast"] = {Name = "DukeBlast", Range = 20, Times = {0.10000000000000001}}, ["GrabPart"] = {Name = "DukeGrab", Range = 15, Times = {0.10000000000000001}, Actions = {"Dodge"}}, ["SpiritProjectile"] = {Name = "EdenstaffCrit", Range = 23, Times = {0.10000000000000001}}, ["Semtex"] = {Name = "ElectroCarveMagnet", Range = 70, Times = {0.10000000000000001}}, ["EruptPlacement"] = {Name = "EruptionPath", Range = 5, Times = {0.94999999999999996}}, ["Meshes/etherorb (1)"] = {Name = "EtherBarrage", Range = 20, Times = {0.10000000000000001}}, ["BombCharge"] = {Name = "EthironBomb", Range = 60, Times = {0.17999999999999999, 0.38, 0.57999999999999996, 0.78000000000000003, 0.97999999999999998, 1.1799999999999999, 1.3799999999999999, 1.5800000000000001, 1.78, 1.98}}, ["Knife"] = {Name = "FireForge", Range = 23, Times = {0.10000000000000001}}, ["221151231"] = {Name = "FiringLine", Times = {0.10000000000000001}}, ["FlameRepulsionRanged"] = {Name = "FlameRepulsionSpring", Range = 35, Times = {0.10000000000000001}}, ["Ball"] = {Name = "FlameSentinel", Range = 14, Times = {0.10000000000000001}}, ["Start"] = {Name = "FlarebloodCrit", Range = 10, Times = {0.45000000000000001}}, ["BaseFlames"] = {Name = "FlareVolley", Range = 26, Times = {0.10000000000000001}}, ["GolemBeamPart"] = {Name = "GolemBeam", Range = 20, Times = {0.10000000000000001}, Actions = {"Dodge"}}, ["IceCircle"] = {Name = "IceCircle", Range = 10, Times = {0.10000000000000001}}, ["IceDagger"] = {Name = "IceDagger", Range = 29, Times = {0.10000000000000001}}, ["IceShuriken"] = {Name = "IceShuriken", Range = 21, Times = {0.10000000000000001}}, ["ChainwardenProjectile"] = {Name = "Impel", Range = 40, Times = {0.10000000000000001}}, ["ProjectileModel"] = {Name = "ImperatorsRunning", Range = 37, Times = {0.10000000000000001}}, ["Fireball"] = {Name = "InfernoProjectile", Range = 35, Times = {0.10000000000000001}}, ["SoulBeamPart"] = {Name = "JarOfSoulsBigBeam", Range = 30, Times = {0.10000000000000001}}, ["RepulsionOrbLightning"] = {Name = "KingGiga", Range = 80, Times = {0.40000000000000002}, Actions = {"Dodge"}}, ["LightningStream"] = {Name = "LightningStream", Range = 45, Times = {0.10000000000000001}}, ["MetalSpike"] = {Name = "MetalEruption", Range = 20, Times = {0.10000000000000001}}, ["RodMetalRain2"] = {Name = "MetalRain", Range = 29, Times = {0.10000000000000001}}, ["MetalRod2"] = {Name = "NeedleBarrage", Range = 54, Times = {0.10000000000000001}}, ["PaybackBeam"] = {Name = "PaybackBeam", Range = 15, Times = {0.10000000000000001}}, ["TRACKER"] = {Name = "RisingShadow", Range = 14, Times = {0.10000000000000001}}, ["IceSlash"] = {Name = "SaintsIceSlash", Range = 35, Times = {0.10000000000000001}}, ["ShadowDash"] = {Name = "ShadowDash", Range = 25, Times = {0.10000000000000001}}, ["ImpactIndicator"] = {Name = "ShadowMeteor", Range = 18, Times = {0.62}}, ["Shard"] = {Name = "ShardBow", Range = 14, Times = {0.10000000000000001}}, ["DiskPart"] = {Name = "SinisterHalo", Range = 13, Times = {0.12, 0.14999999999999999, 0.17999999999999999}}, ["ShadowShot"] = {Name = "SpindleShot", Range = 35, Times = {0.10000000000000001}}, ["StaticBall"] = {Name = "StaticBall", Range = 15, Times = {0.10000000000000001}}, ["Rock"] = {Name = "TableFlip", Range = 35, Times = {0.10000000000000001}}, ["WindKickBrick"] = {Name = "TornadoKickProj", Range = 60, Times = {0.10100000000000001}}, ["VengefulSlash"] = {Name = "VengefulSlash", Range = 20, Times = {0.10100000000000001}}, ["WindSlashProjectile"] = {Name = "WindSlashProjectile", Range = 51, Times = {0.10000000000000001}}, ["ArdourBall2"] = {Name = "ArdourBall2", Range = 50, Times = {0.25}}, ["BloodTendrilBeam"] = {Name = "BloodTendrilBeam", Range = 500, Times = {0.55000000000000004}}, ["BloodtideProjectile"] = {Name = "BloodtideProjectile", Range = 80, Times = {0.14999999999999999}}, ["Cube"] = {Name = "Cube", Range = 50, Times = {0.22}}, ["EruptionCylinder"] = {Name = "EruptionCylinder", Range = 7, Times = {0.80000000000000004}}, ["HitTendril"] = {Name = "HitTendril", Range = 150, Times = {0.55000000000000004}}, ["Iceberg"] = {Name = "Iceberg", Range = 17, Times = {0}, Actions = {"Dodge"}}, ["MetalSpike2"] = {Name = "MetalSpike2", Range = 17, MinRange = 5, Times = {0}}, ["SmiteBall"] = {Name = "SmiteBall", Range = 3, Times = {0}}, ["SpearPart"] = {Name = "SpearPart", Range = 50, Times = {0}}, ["StarHail"] = {Name = "StarHail", Range = 20, Times = {0.050000000000000003}, Actions = {"Block"}}, ["WindProjectile"] = {Name = "WindProjectile", Range = 16, MinRange = 10, Times = {0}}, ["WindTrap"] = {Name = "WindTrap", Range = 16, Times = {0}, Actions = {"Dodge"}}}
  return _o12678
end
_o8389["Games/Deepwoken/Library/Instructions/ParryInstructions.lua"] = function(...)
  local _o12679 = {}
  _o12679.CachePath = Utility.Storage:DataPath("Deepwoken", "ParryTimings.lua")
  _o12679.LegacyCachePaths = {Utility.Storage:DataPath("Deepwoken", "ParryData.lua"), Utility.Storage:DataPath("Deepwoken", "ParryData.backup.lua")}
  _o12679.DataSamples = 3
  _o12679.MaxSamples = 12
  _o12679.ManualWeight = 2
  _o12679.MatchWindow = 0.29999999999999999
  _o12679.MaxHits = 10
  _o12679.AutoParryWindow = 0.29999999999999999
  _o12679.ResultWindow = 0.59999999999999998
  _o12679.ManualWindow = 1
  _o12679.ManualLateness = 0.20000000000000001
  _o12679.RepeatBlockInterval = 0.5
  _o12679.UnknownBlockHold = 1.2
  _o12679.ScanRange = 150
  _o12679.CreditRange = 40
  _o12679.TrainRadius = 40
  _o12679.TelegraphRange = 45
  _o12679.ProjectileHitRadius = 3
  _o12679.ProjectileMinSpeed = 5
  _o12679.SpeedGrace = 0.29999999999999999
  _o12679.PingSmoothing = 1.5
  _o12679.ProjectileDetectRange = 80
  _o12679.ProjectileLateStep = 1.5
  _o12679.ProjectileEarlyStep = 1
  _o12679.ImpactDistance = 8
  _o12679.ImpactMemory = 0.5
  _o12679.SpeedWindow = 0.10000000000000001
  _o12679.SaveInterval = 5
  _o12679.LogLimit = 250
  _o12679.HistoryLimit = 150
  _o12679.TrackingLines = 6
  _o12679.AttackEffects = {"LightAttack", "MediumAttack", "HeavyAttack", "OffhandAttack", "UsingAbility", "UsingSpell", "CastingSpell", "UsingCritical"}
  _o12679.DodgeEffects = {"ClientDodge", "DodgeFrame"}
  _o12679.DisabledEffects = {"Carried", "Knocked", "Ragdoll"}
  _o12679.HitEffects = {SlashHit = true, FireHit = true, IceHit = true, LightningHit = true, ShockHit = true, BlastHit = true, CrystalHit = true}
  _o12679.IgnoredProjectiles = {Glitch = true, NewDirt = true, MovementLines = true}
  _o12679.EditorActions = {Parry = true, Dodge = true, Block = true, Jump = true}
  _o12679.IgnoredFolders = {Movement = true, Gestures = true, Sheath = true, Mounts = true, Glider = true, Status = true, Ambient = true, Alchemy = true, Misc = true}
  _o12679.AttackFolders = {ReplicatedAnims = true, Critical = true}
  _o12679.IgnoredWords = {"Idle", "Walk", "Run", "Sprint", "Block", "Parry", "Equip", "Jump", "Fall", "Land", "Climb", "Swim", "Stun", "Knock", "Ragdoll", "Carr", "Pinned", "Dodge", "Roll", "Spawn", "Hurt", "Death", "Execute", "Mug", "Sit", "Crouch", "Slide", "Taunt", "Emote", "Sheath", "Dash", "Step", "Vault", "Glide", "Mount", "Strafe", "Turn", "Locomotion", "Hover", "Float", "Fly", "Tread", "Surface", "Intro", "Entrance", "Cutscene", "Deactivated", "Inert", "Struggl"}
  _o12679.AttackWords = {"Slash", "Swing", "Attack", "Stab", "Smash", "Swipe", "Punch", "Kick", "Strike", "Critical", "Lunge", "Slam", "Thrust", "Cleave", "Bash", "Combo", "Bite", "Claw", "Uppercut", "Flourish", "Aerial", "Spin", "Sweep", "Chop", "Grab", "Pounce", "Charge", "Shot", "Shoot", "Throw", "Stomp", "Sting", "Tail", "Breath", "Beam", "M1", "Punt", "Whip", "Leap", "Hurl", "Fang", "Hook", "Lariat", "Drill", "Pound", "Barrage", "Cyclone", "Upsweep"}
  _o12679.PanelKinds = {"Action", "Result", "Skip", "Data", "Projectile", "Telegraph", "Track", "Info"}
  _o12679.PanelColors = {Action = "AccentPrimary", Result = "SuccessColor", Skip = "TextSecondary", Data = "WarningColor", Projectile = "AccentSecondary", Telegraph = "WarningColor", Track = "InfoColor", Info = "TextPrimary", History = "TextDisabled"}
  _o12679.ResultColors = {Parried = "SuccessColor", Hit = "ErrorColor", Blocked = "WarningColor", ["No Hit"] = "TextSecondary"}
  _o12679.ActionColors = {Parry = "AccentPrimary", Dodge = "WarningColor", Block = "InfoColor", Jump = "SuccessColor"}
  _o12679.Data = require("Games/Deepwoken/Library/ParryData.lua")
  local function _o12680(_o12681, _o12682)
    for _o12683, _o12684 in ipairs(_o12682) do
      if _o12681:find(_o12684) then
        return true
      end
    end
    return false
  end
  local function _o12685(_o12686)
    local _o12687 = string.format("%.3f", _o12686):gsub("0+$", ""):gsub("%.$", "")
    return _o12687
  end
  local function _o12688(_o12689, _o12690)
    local _o12691 = {}
    for _o12692, _o12693 in ipairs(_o12689) do
      table.insert(_o12691, _o12690 and string.format("%q", _o12693) or _o12685(_o12693))
    end
    return "{" .. table.concat(_o12691, ", ") .. "}"
  end
  function _o12679.FormatEditorNumber(_o12694, _o12695)
    return _o12685(_o12695)
  end
  function _o12679.FormatTimes(_o12696, _o12697)
    local _o12698 = {}
    for _o12699, _o12700 in ipairs(_o12697 or {}) do
      table.insert(_o12698, string.format("%.2f", _o12700))
    end
    return "{" .. table.concat(_o12698, ", ") .. "}"
  end
  function _o12679.GetAnimationIndex(_o12701)
    if _o12701.AnimationIndex then
      return _o12701.AnimationIndex
    end
    local _o12702 = Services.ReplicatedStorage:FindFirstChild("Assets")
    local _o12703, _o12704 = _o12702 and _o12702:FindFirstChild("Anims"), {}
    for _o12705, _o12706 in ipairs(_o12703 and _o12703:GetDescendants() or {}) do
      local _o12707 = _o12706:IsA("Animation") and _o12706.AnimationId:match("%d+")
      if _o12707 and not _o12704[_o12707] then
        local _o12708, _o12709 = _o12706
        while _o12708.Parent ~= _o12703 do
          _o12709, _o12708 = _o12708, _o12708.Parent
        end
        _o12704[_o12707] = {Folder = _o12708.Name, Group = _o12709 and _o12709 ~= _o12706 and _o12709.Name or nil, Name = _o12706.Name, Path = _o12706.Parent.Name .. "." .. _o12706.Name}
      end
    end
    _o12701.AnimationIndex = _o12704
    return _o12704
  end
  function _o12679.GetAnimationId(_o12710, _o12711)
    return _o12711.Animation and _o12711.Animation.AnimationId:match("%d+") or nil
  end
  function _o12679.IsAttackAnimation(_o12712, _o12713)
    return _o12713 ~= nil and not _o12712.IgnoredFolders[_o12713.Folder] and not _o12680(_o12713.Name, _o12712.IgnoredWords) and (_o12712.AttackFolders[_o12713.Folder] or _o12680(_o12713.Name, _o12712.AttackWords)) == true
  end
  function _o12679.IsTrackable(_o12714, _o12715, _o12716, _o12717)
    if _o12717 then
      return true
    elseif not _o12715 then
      return not _o12716
    end
    return not _o12714.IgnoredFolders[_o12715.Folder] and not _o12680(_o12715.Name, _o12714.IgnoredWords)
  end
  function _o12679.GetEntryName(_o12718, _o12719, _o12720)
    return _o12720 and _o12720.Path or "Animation" .. _o12719
  end
  function _o12679.CopyEntry(_o12721, _o12722)
    local _o12723 = {}
    for _o12724, _o12725 in pairs(_o12722) do
      _o12723[_o12724] = type(_o12725) == "table" and table.clone(_o12725) or _o12725
    end
    return _o12723
  end
  local function _o12726(_o12727, _o12728)
    local _o12729 = {"Name = " .. string.format("%q", _o12728.Name or "Unknown")}
    for _o12730, _o12731 in ipairs({"Range", "MinRange", "Distance", "DistanceSamples", "Hold", "MinSpeed", "SpeedGrace", "Parried", "Missed"}) do
      if type(_o12728[_o12731]) == "number" and (_o12728[_o12731] ~= 0 or _o12731 == "Distance" or _o12731 == "Range") then
        table.insert(_o12729, _o12731 .. " = " .. _o12685(_o12728[_o12731]))
      end
    end
    for _o12732, _o12733 in ipairs({"Times", "Samples", "Holds", "Repeat"}) do
      if type(_o12728[_o12733]) == "table" and #_o12728[_o12733] > 0 then
        table.insert(_o12729, _o12733 .. " = " .. _o12688(_o12728[_o12733]))
      end
    end
    if type(_o12728.Actions) == "table" and #_o12728.Actions > 0 then
      table.insert(_o12729, "Actions = " .. _o12688(_o12728.Actions, true))
    end
    if _o12728.Learned then
      table.insert(_o12729, "Learned = true")
    end
    if _o12728.Ignored then
      table.insert(_o12729, "Ignored = true")
    end
    if _o12728.IgnoreTelegraph then
      table.insert(_o12729, "IgnoreTelegraph = true")
    end
    if _o12728.Seen then
      table.insert(_o12729, "Seen = true")
    end
    return "\t[" .. string.format("%q", _o12727) .. "] = {" .. table.concat(_o12729, ", ") .. "}"
  end
  local function _o12734(_o12735)
    local _o12736, _o12737 = {}, {}
    for _o12738 in pairs(_o12735) do
      table.insert(_o12736, _o12738)
    end
    table.sort(_o12736, function(_o12739, _o12740)
      local _o12741, _o12742 = (_o12735[_o12739].Name or ""):lower(), (_o12735[_o12740].Name or ""):lower()
      return _o12741 == _o12742 and _o12739 < _o12740 or _o12741 < _o12742
    end)
    for _o12743, _o12744 in ipairs(_o12736) do
      table.insert(_o12737, _o12726(_o12744, _o12735[_o12744]))
    end
    return table.concat(_o12737, ",\n")
  end
  local function _o12745(_o12746)
    local _o12747, _o12748 = pcall(function()
      return isfile(_o12746) and loadstring(readfile(_o12746))()
    end)
    return _o12747 and type(_o12748) == "table" and _o12748 or nil
  end
  local function _o12749(_o12750)
    local _o12751 = {}
    for _o12752, _o12753 in pairs(type(_o12750) == "table" and _o12750 or {}) do
      if type(_o12753) == "table" then
        _o12751[_o12752] = _o12679:CopyEntry(_o12753)
      end
    end
    return _o12751
  end
  local function _o12754(_o12755)
    if type(_o12755.Times) ~= "table" or #_o12755.Times == 0 then
      return false
    elseif type(_o12755.Weights) ~= "table" then
      return true
    end
    for _o12756, _o12757 in ipairs(_o12755.Weights) do
      if _o12757 > 0 then
        return true
      end
    end
    return false
  end
  function _o12679.ImportLegacy(_o12758, _o12759, _o12760, _o12761)
    local _o12762 = 0
    for _o12763, _o12764 in pairs(type(_o12761.Animations) == "table" and _o12761.Animations or {}) do
      if type(_o12764) == "table" and (_o12754(_o12764) or _o12764.Repeat) then
        local _o12765 = _o12759[_o12763] and _o12758:CopyEntry(_o12759[_o12763]) or {Name = _o12764.Name, Learned = true}
        _o12765.Times = _o12764.Times and table.clone(_o12764.Times) or _o12765.Times
        _o12765.Actions = _o12764.Actions and table.clone(_o12764.Actions) or nil
        _o12765.Repeat = _o12764.Repeat and table.clone(_o12764.Repeat) or _o12765.Repeat
        _o12765.Range = _o12764.Range or _o12765.Range
        _o12765.Samples = nil
        _o12759[_o12763] = _o12765
        _o12762 = _o12762 + ((_o12764.Weights or _o12764.Learned) and 1 or 0)
      end
    end
    for _o12766, _o12767 in pairs(type(_o12761.Parts) == "table" and _o12761.Parts or {}) do
      if type(_o12767) == "table" then
        local _o12768 = _o12760[_o12766] and _o12758:CopyEntry(_o12760[_o12766]) or {Name = _o12767.Name or _o12766, Learned = true}
        _o12768.Times = _o12767.Times and table.clone(_o12767.Times) or _o12768.Times
        _o12768.Actions = _o12767.Actions and table.clone(_o12767.Actions) or _o12768.Actions
        _o12768.Range = _o12767.Range or _o12768.Range
        _o12768.MinRange = _o12767.MinRange or _o12768.MinRange
        _o12760[_o12766] = _o12768
      end
    end
    return _o12762
  end
  function _o12679.LoadData(_o12769)
    local _o12770, _o12771, _o12772, _o12773 = _o12749(_o12769.Data.Animations), _o12749(_o12769.Data.Parts), _o12745(_o12769.CachePath), {History = {}, Removed = {}, Imported = nil}
    if _o12772 then
      for _o12774, _o12775 in pairs(_o12749(_o12772.Animations)) do
        _o12770[_o12774] = _o12775
      end
      for _o12776, _o12777 in pairs(_o12749(_o12772.Parts)) do
        _o12771[_o12776] = _o12777
      end
      for _o12778, _o12779 in ipairs(type(_o12772.History) == "table" and _o12772.History or {}) do
        if type(_o12779) == "table" and type(_o12779.Text) == "string" then
          table.insert(_o12773.History, {Stamp = tonumber(_o12779.Stamp) or 0, Text = _o12779.Text})
        end
      end
      for _o12780, _o12781 in pairs(type(_o12772.Removed) == "table" and _o12772.Removed or {}) do
        if _o12781 == true then
          _o12773.Removed[_o12780] = true
          _o12770[_o12780] = nil
          _o12771[_o12780] = nil
        end
      end
    else
      for _o12782, _o12783 in ipairs(_o12769.LegacyCachePaths) do
        local _o12784 = _o12745(_o12783)
        if _o12784 then
          _o12773.Imported = _o12769:ImportLegacy(_o12770, _o12771, _o12784)
          break
        end
      end
    end
    return _o12770, _o12771, _o12773
  end
  function _o12679.SerializeData(_o12785, _o12786, _o12787, _o12788)
    local _o12789, _o12790 = {}, {}
    for _o12791, _o12792 in ipairs(_o12788 and _o12788.History or {}) do
      table.insert(_o12789, string.format("\t{Stamp = %d, Text = %q}", _o12792.Stamp, _o12792.Text))
    end
    for _o12793 in pairs(_o12788 and _o12788.Removed or {}) do
      table.insert(_o12790, string.format("\t[%q] = true", _o12793))
    end
    return "local ParryData = {}\n\nParryData.Animations = {\n" .. _o12734(_o12786) .. "\n}\n\nParryData.Parts = {\n" .. _o12734(_o12787) .. "\n}\n\nParryData.Removed = {\n" .. table.concat(_o12790, ",\n") .. "\n}\n\nParryData.History = {\n" .. table.concat(_o12789, ",\n") .. "\n}\n\nreturn ParryData\n"
  end
  function _o12679.SaveData(_o12794, _o12795, _o12796, _o12797)
    local _o12798 = ""
    for _o12799 in _o12794.CachePath:match("^(.*)/[^/]+$"):gmatch("[^/]+") do
      _o12798 = _o12798 == "" and _o12799 or _o12798 .. "/" .. _o12799
      if not isfolder(_o12798) then
        makefolder(_o12798)
      end
    end
    return pcall(writefile, _o12794.CachePath, _o12794:SerializeData(_o12795, _o12796, _o12797))
  end
  function _o12679.ResetData(_o12800)
    return _o12800:SaveData(_o12749(_o12800.Data.Animations), _o12749(_o12800.Data.Parts), {History = {}, Removed = {}})
  end
  function _o12679.AddHistory(_o12801, _o12802, _o12803)
    table.insert(_o12802.History, {Stamp = os.time(), Text = _o12803})
    while #_o12802.History > _o12801.HistoryLimit do
      table.remove(_o12802.History, 1)
    end
  end
  function _o12679.GetLead(_o12804, _o12805, _o12806, _o12807)
    return _o12805 / 1000 * _o12806 / 100 + _o12807 / 1000
  end
  function _o12679.SmoothPing(_o12808, _o12809, _o12810, _o12811)
    return _o12809 and _o12809 + (_o12810 - _o12809) * (1 - math.exp(-_o12811 / _o12808.PingSmoothing)) or _o12810
  end
  function _o12679.GetLoopLength(_o12812, _o12813)
    return _o12813.Looped and _o12813.Length > 0 and _o12813.Length or nil
  end
  function _o12679.GetLoopTime(_o12814, _o12815, _o12816)
    local _o12817 = _o12814:GetLoopLength(_o12815)
    return _o12817 and _o12816 % _o12817 or _o12816
  end
  function _o12679.GetAction(_o12818, _o12819, _o12820)
    return _o12819.Actions and _o12819.Actions[_o12820] or "Parry"
  end
  function _o12679.GetRepeatAction(_o12821, _o12822)
    return _o12822.Repeat[2] < _o12821.RepeatBlockInterval and "Block" or "Parry"
  end
  function _o12679.GetUpcomingIndex(_o12823, _o12824, _o12825, _o12826, _o12827)
    local _o12828 = 1
    while _o12824 and _o12824.Times and _o12824.Times[_o12828] and _o12824.Times[_o12828] - _o12826 * _o12827 < _o12825 - 0.050000000000000003 do
      _o12828 = _o12828 + 1
    end
    return _o12828
  end
  function _o12679.GetWeaponRange(_o12829, _o12830)
    for _o12831, _o12832 in ipairs(_o12830:GetChildren()) do
      local _o12833 = _o12832:IsA("Tool") and _o12832:GetAttribute("RichStats")
      local _o12834 = type(_o12833) == "string" and tonumber(_o12833:match("Range</b>:%s*([%d%.]+)"))
      if _o12834 then
        return _o12834
      end
    end
    return nil
  end
  function _o12679.GetRange(_o12835, _o12836, _o12837, _o12838, _o12839, _o12840)
    local _o12841 = _o12836 and _o12836.Range
    local _o12842 = not _o12841 and _o12840 and not DeepwokenLibrary:IsMob(_o12837) and _o12835:GetWeaponRange(_o12837)
    return (_o12841 or _o12842 and _o12842 + 3 or _o12839) + _o12838, _o12841 and "data" or _o12842 and "weapon" or "fallback"
  end
  function _o12679.IsFacing(_o12843, _o12844, _o12845, _o12846)
    local _o12847 = (_o12845 - _o12844.Position) * Vector3.new(1, 0, 1)
    return _o12847.Magnitude < 1 or _o12844.CFrame.LookVector:Dot(_o12847.Unit) >= _o12846
  end
  function _o12679.IsAllowedAttacker(_o12848, _o12849, _o12850)
    if DeepwokenLibrary:IsMob(_o12849) then
      return _o12850["Mobs"] == true
    end
    local _o12851, _o12852 = Services.Players:FindFirstChild(_o12849.Name), Utility:GetPlayer():GetAttribute("Guild")
    if _o12851 and _o12852 and _o12852 ~= "" and _o12851:GetAttribute("Guild") == _o12852 then
      return _o12850["Guildmates"] == true
    end
    return _o12850["Players"] == true
  end
  function _o12679.GetTelegraphResponse(_o12853, _o12854, _o12855, _o12856)
    if _o12854.parry then
      return "Parry"
    elseif _o12854.dodge then
      return "Dodge"
    elseif _o12854.jump then
      return "Jump"
    elseif _o12854.block and _o12856 >= (_o12855 and _o12855.posture or 0) then
      return "Block"
    end
    return nil
  end
  function _o12679.GetObjectPosition(_o12857, _o12858)
    if _o12858:IsA("BasePart") then
      return _o12858.Position
    elseif _o12858:IsA("Attachment") then
      return _o12858.WorldPosition
    elseif _o12858:IsA("Model") then
      return _o12858:GetPivot().Position
    end
    return nil
  end
  function _o12679.GetWindowSpeed(_o12859, _o12860, _o12861, _o12862)
    table.insert(_o12860, {Time = _o12861, Distance = _o12862})
    while #_o12860 > 2 and _o12861 - _o12860[2].Time >= _o12859.SpeedWindow do
      table.remove(_o12860, 1)
    end
    local _o12863 = _o12860[1]
    if #_o12860 < 3 or _o12861 - _o12863.Time < 0.029999999999999999 then
      return nil
    end
    return (_o12863.Distance - _o12862) / (_o12861 - _o12863.Time)
  end
  function _o12679.GetProjectileTrigger(_o12864, _o12865, _o12866, _o12867, _o12868, _o12869)
    return (_o12865.Distance or _o12866) + (_o12869 and _o12867 * _o12868 or 0)
  end
  function _o12679.IsProjectileCandidate(_o12870, _o12871)
    return (_o12871:IsA("BasePart") or _o12871:IsA("Model")) and not _o12870.IgnoredProjectiles[_o12871.Name]
  end
  function _o12679.IsOwnProjectile(_o12872, _o12873, _o12874)
    local _o12875, _o12876 = math.huge
    for _o12877, _o12878 in ipairs(Services.Workspace.Live:GetChildren()) do
      local _o12879 = _o12878:FindFirstChild("HumanoidRootPart")
      local _o12880 = _o12879 and (_o12879.Position - _o12873).Magnitude
      if _o12880 and _o12880 < _o12875 then
        _o12876, _o12875 = _o12878, _o12880
      end
    end
    return _o12876 == _o12874 and _o12875 <= 8
  end
  function _o12679.CountNearby(_o12881, _o12882, _o12883, _o12884)
    local _o12885 = 0
    for _o12886, _o12887 in ipairs(Services.Workspace.Live:GetChildren()) do
      local _o12888 = _o12887 ~= _o12883 and _o12887:FindFirstChild("HumanoidRootPart")
      local _o12889 = _o12888 and _o12887:FindFirstChildOfClass("Humanoid")
      if _o12889 and _o12889.Health > 0 and (_o12888.Position - _o12882).Magnitude <= _o12884 then
        _o12885 = _o12885 + 1
      end
    end
    return _o12885
  end
  function _o12679.GetUpcomingHit(_o12890, _o12891, _o12892, _o12893)
    local _o12894, _o12895
    for _o12896, _o12897 in ipairs(_o12891 and _o12891.Times or {}) do
      local _o12898 = (_o12897 - _o12892) / math.max(_o12893, 0.050000000000000003)
      if _o12898 >= -_o12890.ManualLateness and (not _o12895 or math.abs(_o12898) < math.abs(_o12895)) then
        _o12894, _o12895 = _o12896, _o12898
      end
    end
    return _o12894, _o12895
  end
  function _o12679.GetPressVerdict(_o12899, _o12900, _o12901)
    if _o12900 < _o12901 then
      return "pressed too late"
    elseif _o12900 > _o12901 + 0.12 then
      return "pressed too early"
    end
    return "pressed in time, the move may be unparryable"
  end
  local function _o12902(_o12903)
    local _o12904 = {}
    for _o12905, _o12906 in ipairs(_o12903.Times) do
      table.insert(_o12904, {Time = _o12906, Samples = _o12903.Samples[_o12905], Action = _o12903.Actions and _o12903.Actions[_o12905] or "Parry", Hold = _o12903.Holds and _o12903.Holds[_o12905] or 0})
    end
    table.sort(_o12904, function(_o12907, _o12908)
      return _o12907.Time < _o12908.Time
    end)
    local _o12909, _o12910 = false, false
    _o12903.Times, _o12903.Samples, _o12903.Actions, _o12903.Holds = {}, {}, {}, {}
    for _o12911, _o12912 in ipairs(_o12904) do
      table.insert(_o12903.Times, _o12912.Time)
      table.insert(_o12903.Samples, _o12912.Samples)
      table.insert(_o12903.Actions, _o12912.Action)
      table.insert(_o12903.Holds, _o12912.Hold)
      _o12909 = _o12909 or _o12912.Action ~= "Parry"
      _o12910 = _o12910 or _o12912.Hold > 0
    end
    _o12903.Actions = _o12909 and _o12903.Actions or nil
    _o12903.Holds = _o12910 and _o12903.Holds or nil
  end
  function _o12679.GetHold(_o12913, _o12914, _o12915)
    local _o12916 = _o12914 and _o12914.Holds and _o12915 and _o12914.Holds[_o12915]
    return _o12916 and _o12916 > 0 and _o12916 or _o12914 and _o12914.Hold or 0
  end
  function _o12679.RecordTiming(_o12917, _o12918, _o12919, _o12920, _o12921, _o12922)
    local _o12923 = _o12918 and _o12917:CopyEntry(_o12918) or {Name = _o12922, Learned = true}
    _o12919 = math.max(_o12919, 0)
    _o12923.Times = _o12923.Times or {}
    _o12923.Samples = _o12923.Samples or {}
    for _o12924 in ipairs(_o12923.Times) do
      _o12923.Samples[_o12924] = _o12923.Samples[_o12924] or _o12917.DataSamples
    end
    local _o12925, _o12926 = _o12917.MatchWindow
    for _o12927, _o12928 in ipairs(_o12923.Times) do
      if math.abs(_o12928 - _o12919) <= _o12925 then
        _o12926, _o12925 = _o12927, math.abs(_o12928 - _o12919)
      end
    end
    if _o12926 then
      local _o12929, _o12930 = _o12923.Times[_o12926], _o12923.Samples[_o12926]
      local _o12931 = _o12929 + (_o12919 - _o12929) * _o12920 / (_o12930 + _o12920)
      _o12923.Times[_o12926] = _o12931
      _o12923.Samples[_o12926] = math.min(_o12930 + 1, _o12917.MaxSamples)
      _o12902(_o12923)
      return _o12923, _o12929, _o12931
    elseif _o12921 and #_o12923.Times < _o12917.MaxHits and not _o12923.Repeat then
      table.insert(_o12923.Times, _o12919)
      table.insert(_o12923.Samples, 1)
      if _o12923.Holds then
        table.insert(_o12923.Holds, 0)
      end
      if _o12923.Actions then
        table.insert(_o12923.Actions, "Parry")
      end
      _o12902(_o12923)
      return _o12923, nil, _o12919
    end
    return _o12918, nil, nil
  end
  function _o12679.GrowRange(_o12932, _o12933, _o12934, _o12935)
    if not _o12933 or not _o12934 or _o12934 <= (_o12933.Range or _o12935 or 0) or _o12934 > _o12932.CreditRange then
      return _o12933, false
    end
    local _o12936 = _o12932:CopyEntry(_o12933)
    _o12936.Range = math.ceil(_o12934)
    return _o12936, true
  end
  function _o12679.CountResult(_o12937, _o12938, _o12939)
    if not _o12938 then
      return _o12938
    end
    local _o12940 = _o12937:CopyEntry(_o12938)
    _o12940.Parried = (_o12940.Parried or 0) + (_o12939 == "Parried" and 1 or 0)
    _o12940.Missed = (_o12940.Missed or 0) + ((_o12939 == "Hit" or _o12939 == "Blocked") and 1 or 0)
    return _o12940
  end
  function _o12679.RecordProjectileDistance(_o12941, _o12942, _o12943, _o12944, _o12945)
    local _o12946 = _o12941:CopyEntry(_o12942)
    local _o12947, _o12948 = _o12946.Distance or _o12945, _o12946.Distance and (_o12946.DistanceSamples or _o12941.DataSamples) or 0
    _o12946.Distance = math.max(_o12947 + (_o12943 - _o12947) * _o12944 / (_o12948 + _o12944), 0)
    _o12946.DistanceSamples = math.min(_o12948 + 1, _o12941.MaxSamples)
    return _o12946, _o12947
  end
  function _o12679.ShiftProjectileDistance(_o12949, _o12950, _o12951, _o12952)
    local _o12953 = _o12949:CopyEntry(_o12950)
    local _o12954 = _o12953.Distance or _o12952
    _o12953.Distance = math.max(_o12954 + _o12951, 0)
    return _o12953, _o12954
  end
  function _o12679.GetEditorLabel(_o12955, _o12956, _o12957)
    return string.format("%s%s [%s]", _o12957.Name or "Unknown", _o12957.Ignored and " (ignored)" or not _o12955:HasTimes(_o12957) and " (no timing)" or "", _o12956)
  end
  function _o12679.GetEditorOptions(_o12958, _o12959, _o12960)
    local _o12961 = {}
    for _o12962, _o12963 in pairs(_o12959) do
      table.insert(_o12961, _o12958:GetEditorLabel(_o12962, _o12963))
    end
    for _o12964 in pairs(_o12960) do
      table.insert(_o12961, "Projectile: " .. _o12964)
    end
    table.sort(_o12961, function(_o12965, _o12966)
      return _o12965:lower() < _o12966:lower()
    end)
    return _o12961
  end
  function _o12679.HasTimes(_o12967, _o12968)
    return _o12968 ~= nil and (_o12968.Times ~= nil and #_o12968.Times > 0 or _o12968.Repeat ~= nil)
  end
  function _o12679.FindEditorEntry(_o12969, _o12970, _o12971, _o12972)
    local _o12973, _o12974 = type(_o12970) == "string" and _o12970:match("^Projectile: (.+)$"), type(_o12970) == "string" and _o12970:match("%[(%d+)%]$")
    if _o12973 and _o12972[_o12973] then
      return _o12972, _o12973
    elseif _o12974 and _o12971[_o12974] then
      return _o12971, _o12974
    end
    return nil, nil
  end
  function _o12679.FormatEditorFields(_o12975, _o12976)
    local _o12977, _o12978, _o12979 = {}, {}, {}
    for _o12980, _o12981 in ipairs(_o12976.Times or {}) do
      table.insert(_o12977, _o12685(_o12981))
      table.insert(_o12978, _o12975:GetAction(_o12976, _o12980))
      table.insert(_o12979, _o12685(_o12976.Holds and _o12976.Holds[_o12980] or 0))
    end
    local _o12982 = _o12976.Holds and table.concat(_o12979, ", ") or nil
    return {Times = table.concat(_o12977, ", "), Actions = table.concat(_o12978, ", "), Range = _o12976.Range and _o12685(_o12976.Range) or "", Hold = _o12982 or _o12976.Hold and _o12685(_o12976.Hold) or "", Distance = _o12976.Distance and _o12685(_o12976.Distance) or "", MinSpeed = _o12976.MinSpeed and _o12685(_o12976.MinSpeed) or "", SpeedGrace = _o12976.SpeedGrace and _o12685(_o12976.SpeedGrace) or "", Ignored = _o12976.Ignored == true, IgnoreTelegraph = _o12976.IgnoreTelegraph == true}
  end
  function _o12679.ApplyEditorFields(_o12983, _o12984, _o12985, _o12986)
    local _o12987, _o12988 = _o12983:CopyEntry(_o12984), {}
    for _o12989 in (_o12985.Actions or ""):gmatch("%a+") do
      local _o12990 = _o12989:sub(1, 1):upper() .. _o12989:sub(2):lower()
      table.insert(_o12988, _o12983.EditorActions[_o12990] and _o12990 or "Parry")
    end
    _o12987.Times, _o12987.Samples, _o12987.Actions = {}, {}, {}
    for _o12991 in (_o12985.Times or ""):gmatch("[%d%.]+") do
      local _o12992 = #_o12987.Times + 1
      if tonumber(_o12991) then
        table.insert(_o12987.Times, tonumber(_o12991))
        table.insert(_o12987.Samples, math.max(_o12984.Samples and _o12984.Samples[_o12992] or 0, _o12983.DataSamples))
        table.insert(_o12987.Actions, _o12988[_o12992] or "Parry")
      end
    end
    local _o12993 = {}
    for _o12994 in (_o12985.Hold or ""):gmatch("[%d%.]+") do
      table.insert(_o12993, tonumber(_o12994) or 0)
    end
    _o12987.Hold, _o12987.Holds = #_o12993 <= 1 and _o12993[1] or nil, nil
    if #_o12993 > 1 then
      _o12987.Holds = {}
      for _o12995 in ipairs(_o12987.Times) do
        _o12987.Holds[_o12995] = _o12993[_o12995] or 0
      end
    end
    _o12902(_o12987)
    _o12987.Range = tonumber(_o12985.Range)
    _o12987.Distance = tonumber(_o12985.Distance)
    _o12987.MinSpeed = tonumber(_o12985.MinSpeed)
    _o12987.SpeedGrace = tonumber(_o12985.SpeedGrace)
    _o12987.Learned = nil
    _o12987.Ignored = _o12986 or nil
    _o12987.IgnoreTelegraph = _o12985.IgnoreTelegraph == true or nil
    _o12987.Seen = #_o12987.Times == 0 and not _o12987.Repeat and _o12984.Seen or nil
    return _o12987
  end
  function _o12679.FindPreviewRig(_o12996, _o12997, _o12998, _o12999)
    if _o12997 and _o12997.Folder == "Mobs" and _o12997.Group then
      local _o13000 = _o12997.Group:lower():gsub("[^%a]", "")
      for _o13001, _o13002 in ipairs(Services.Workspace.Live:GetChildren()) do
        if _o13002 ~= _o12999 and DeepwokenLibrary:IsMob(_o13002) then
          local _o13003, _o13004 = _o13002.Name:lower():gsub("[^%a]", ""), _o13002:FindFirstChildOfClass("Humanoid")
          local _o13005, _o13006 = _o13004 and _o13004:FindFirstChildOfClass("Animator"), _o13003:find(_o13000, 1, true) ~= nil or _o13000:find(_o13003, 1, true) ~= nil
          for _o13007, _o13008 in ipairs(not _o13006 and _o13005 and _o13005:GetPlayingAnimationTracks() or {}) do
            local _o13009 = _o12996:GetAnimationId(_o13008)
            if _o13009 and _o12998[_o13009] and _o12998[_o13009].Group == _o12997.Group then
              _o13006 = true
              break
            end
          end
          if _o13006 then
            return _o13002, "live " .. _o13002.Name
          end
        end
      end
      return nil, "no " .. _o12997.Group .. " loaded nearby, get close to one to see it"
    elseif _o12999 then
      return _o12999, "your character"
    end
    return Services.ReplicatedStorage:FindFirstChild("DefaultRig"), "default rig"
  end
  function _o12679.GetPreviewRigOptions(_o13010, _o13011)
    local _o13012 = {"Auto", "My Character"}
    for _o13013, _o13014 in ipairs(Services.ReplicatedStorage:GetChildren()) do
      if _o13014:IsA("Model") and (_o13014:FindFirstChildOfClass("Humanoid") or _o13014:FindFirstChildOfClass("AnimationController")) then
        table.insert(_o13012, "Rig: " .. _o13014.Name)
      end
    end
    local _o13015 = {}
    for _o13016, _o13017 in ipairs(Services.Workspace.Live:GetChildren()) do
      if _o13017 ~= _o13011 and _o13017:IsA("Model") and _o13017:FindFirstChildOfClass("Humanoid") then
        table.insert(_o13015, "Live: " .. _o13017.Name)
      end
    end
    table.sort(_o13015)
    for _o13018, _o13019 in ipairs(_o13015) do
      table.insert(_o13012, _o13019)
    end
    return _o13012
  end
  function _o12679.ResolvePreviewRig(_o13020, _o13021, _o13022, _o13023, _o13024)
    local _o13025, _o13026 = type(_o13021) == "string" and _o13021:match("^Rig: (.+)$"), type(_o13021) == "string" and _o13021:match("^Live: (.+)$")
    if _o13021 == "My Character" then
      return _o13024, "your character (picked)"
    elseif _o13025 then
      local _o13027 = Services.ReplicatedStorage:FindFirstChild(_o13025)
      return _o13027, _o13027 and _o13025 .. " (picked)" or _o13025 .. " is missing"
    elseif _o13026 then
      local _o13028 = Services.Workspace.Live:FindFirstChild(_o13026)
      return _o13028, _o13028 and "live " .. _o13026 .. " (picked)" or _o13026 .. " is no longer loaded"
    end
    return _o13020:FindPreviewRig(_o13022, _o13023, _o13024)
  end
  function _o12679.ClonePreviewRig(_o13029, _o13030)
    local _o13031 = _o13030.Archivable
    _o13030.Archivable = true
    local _o13032, _o13033 = pcall(function()
      return _o13030:Clone()
    end)
    _o13030.Archivable = _o13031
    if not _o13032 or not _o13033 then
      return nil
    end
    for _o13034, _o13035 in ipairs(_o13033:GetDescendants()) do
      if _o13035:IsA("LuaSourceContainer") or _o13035:IsA("Sound") or _o13035:IsA("BillboardGui") or _o13035:IsA("ForceField") or _o13035:IsA("ParticleEmitter") then
        _o13035:Destroy()
      end
    end
    local _o13036 = _o13033:FindFirstChild("HumanoidRootPart")
    if _o13036 then
      _o13036.Anchored = true
    end
    _o13033:PivotTo(CFrame.new())
    return _o13033
  end
  local function _o13037(_o13038)
    return (tostring(_o13038):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
  end
  function _o12679.Escape(_o13039, _o13040)
    return _o13037(_o13040)
  end
  function _o12679.GetColor(_o13041, _o13042)
    local _o13043 = NonomyLibrary:Theme()
    return typeof(_o13042) == "Color3" and _o13042 or _o13043[_o13042] or _o13043.TextPrimary or Color3.new(1, 1, 1)
  end
  function _o12679.Colorize(_o13044, _o13045, _o13046)
    return string.format("<font color=\"#%s\">%s</font>", _o13044:GetColor(_o13046):ToHex(), _o13037(_o13045))
  end
  return _o12679
end
_o8389["Games/Deepwoken/Library/Instructions/TrialInstructions.lua"] = function(...)
  local _o13047 = {}
  _o13047.SpawnPosition = CFrame.new(114.92366800000001, 1140.3082300000001, 256.76715100000001)
  _o13047.NomadPosition = CFrame.new(-231.94605999999999, 1145.02808, 255.373672)
  _o13047.CastHeight = 1160
  _o13047.VoidHeight = 1000
  _o13047.VoidTimeout = 8
  _o13047.HopAgility = 50
  _o13047.SpawnWait = 3
  _o13047.NomadWaveFlags = {Enable_Auto_Parry = true, Parry_Projectiles = true, Unknown_Projectiles = true, Check_Facing = false}
  _o13047.NomadWaveValues = {Parry_Chance = 100}
  _o13047.BossOrder = {"ArdourBall2", "Megalodaunt", "Golem", "Crocco", "Angel", "Enforcer", "StoneKnight", "ArdourBall2", "Megalodaunt_Alpha"}
  _o13047.DepthsTrialHeight = 900
  _o13047.DepthsTrialCastHeight = 1050
  _o13047.DepthsTrialIdle = 15
  function _o13047.GetArena(_o13048)
    return Services.Workspace:FindFirstChild("One")
  end
  function _o13047.TouchStart(_o13049, _o13050)
    DeepwokenLibrary:TouchPart(_o13050:FindFirstChild("OneStartTrigger"), Utility:GetCharacter():FindFirstChild("Head"))
  end
  function _o13047.TouchTrigger(_o13051, _o13052)
    DeepwokenLibrary:TouchPart(_o13052:FindFirstChild("OneTrigger"), Utility:GetCharacter():FindFirstChild("Head"))
  end
  function _o13047.IsResting(_o13053)
    local _o13054 = Utility:GetUserInterface():FindFirstChild("RestGui")
    return _o13054 ~= nil and _o13054.Enabled
  end
  return _o13047
end
_o8389["Games/Deepwoken/Library/ParryDebugger.lua"] = function(...)
  local _o13055 = {}
  _o13055.LiveTab = "Parry"
  _o13055.PreviewTab = "Preview"
  _o13055.SidePadding = 20
  _o13055.ActionCycle = {"Parry", "Dodge", "Block", "Jump"}
  _o13055.Speeds = {0.10000000000000001, 0.25, 0.5, 1}
  _o13055.LeadStep = 0.01
  _o13055.PauseAction = "NonomyParryDebuggerPause"
  _o13055.Log = {}
  _o13055.Muted = {}
  _o13055.PreferencesName = "Deepwoken/Parry Debugger"
  _o13055.HitMarks = {}
  _o13055.MarkLimit = 20
  _o13055.MarkTokens = {Hit = "ErrorColor", Blocked = "WarningColor", Parried = "SuccessColor"}
  _o13055.Active = nil
  local function _o13056(_o13057, _o13058)
    NonomyLibrary:Paint(_o13057, _o13058)
    return _o13057
  end
  local function _o13059(_o13060)
    return ParryInstructions:Escape(_o13060)
  end
  local function _o13061(_o13062, _o13063, _o13064, _o13065, _o13066, _o13067)
    local _o13068 = Instance.new("TextLabel")
    _o13068.Name = _o13063
    _o13068.BackgroundTransparency = 1
    _o13068.BorderSizePixel = 0
    _o13068.AutomaticSize = Enum.AutomaticSize.Y
    _o13068.Size = UDim2.new(1, 0, 0, 0)
    _o13068.FontFace = _o13064
    _o13068.TextSize = _o13065
    _o13068.TextXAlignment = Enum.TextXAlignment.Left
    _o13068.TextYAlignment = Enum.TextYAlignment.Top
    _o13068.TextWrapped = true
    _o13068.RichText = true
    _o13068.Text = ""
    _o13068.LayoutOrder = _o13067 or 0
    _o13068.ZIndex = 4
    _o13068.Parent = _o13062
    _o13056(_o13068, _o13066 or "Text")
    return _o13068
  end
  local function _o13069(_o13070, _o13071, _o13072, _o13073, _o13074)
    local _o13075 = Instance.new("Frame")
    _o13075.Name = _o13071
    _o13075.BackgroundTransparency = 1
    _o13075.BorderSizePixel = 0
    _o13075.AutomaticSize = _o13073 and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
    _o13075.Size = UDim2.new(1, 0, 0, _o13073 or 0)
    _o13075.LayoutOrder = _o13072
    _o13075.ZIndex = 4
    _o13075.Parent = _o13070
    local _o13076 = Instance.new("UIListLayout")
    _o13076.FillDirection = Enum.FillDirection.Horizontal
    _o13076.VerticalAlignment = Enum.VerticalAlignment.Center
    _o13076.SortOrder = Enum.SortOrder.LayoutOrder
    _o13076.Padding = UDim.new(0, 6)
    _o13076.Wraps = _o13074 == true
    _o13076.Parent = _o13075
    return _o13075, _o13076
  end
  local function _o13077(_o13078, _o13079, _o13080, _o13081)
    local _o13082 = Instance.new("TextButton")
    _o13082.Name = _o13079
    _o13082.AutoButtonColor = false
    _o13082.AutomaticSize = Enum.AutomaticSize.X
    _o13082.Size = UDim2.new(0, 0, 0, 22)
    _o13082.BackgroundTransparency = 0.90000000000000002
    _o13082.BorderSizePixel = 0
    _o13082.FontFace = Assets.InterFontMedium
    _o13082.TextSize = 12
    _o13082.Text = _o13079
    _o13082.LayoutOrder = _o13080
    _o13082.ZIndex = 5
    _o13082.Parent = _o13078
    _o13056(_o13082, {BackgroundColor3 = "AccentPrimary", TextColor3 = _o13081 or "TextPrimary"})
    local _o13083 = Instance.new("UIPadding")
    _o13083.PaddingLeft = UDim.new(0, 8)
    _o13083.PaddingRight = UDim.new(0, 8)
    _o13083.Parent = _o13082
    local _o13084 = Instance.new("UICorner")
    _o13084.CornerRadius = UDim.new(0, 6)
    _o13084.Parent = _o13082
    _o13082.MouseEnter:Connect(function()
      _o13082.BackgroundTransparency = 0.80000000000000004
    end)
    _o13082.MouseLeave:Connect(function()
      _o13082.BackgroundTransparency = 0.90000000000000002
    end)
    return _o13082
  end
  local function _o13085(_o13086)
    local _o13087 = Instance.new("UIPadding")
    _o13087.PaddingLeft = UDim.new(0, _o13055.SidePadding)
    _o13087.PaddingRight = UDim.new(0, _o13055.SidePadding)
    _o13087.PaddingTop = UDim.new(0, 8)
    _o13087.PaddingBottom = UDim.new(0, 12)
    _o13087.Parent = _o13086
    local _o13088 = Instance.new("UIListLayout")
    _o13088.SortOrder = Enum.SortOrder.LayoutOrder
    _o13088.Padding = UDim.new(0, 6)
    _o13088.Parent = _o13086
  end
  local function _o13089(_o13090, _o13091)
    local _o13092 = Instance.new("UIFlexItem")
    _o13092.FlexMode = Enum.UIFlexMode.Fill
    _o13092.Parent = _o13090
    if _o13091 then
      local _o13093 = Instance.new("UISizeConstraint")
      _o13093.MinSize = Vector2.new(0, _o13091)
      _o13093.Parent = _o13090
    end
  end
  function _o13055.Create(_o13094, _o13095, _o13096)
    local _o13097, _o13098 = _o13095:AddTab(_o13094.LiveTab), _o13095:AddTab(_o13094.PreviewTab)
    local _o13099, _o13100, _o13101 = {Root = _o13097, PreviewRoot = _o13098, Terminal = _o13095, Rows = {}, Labels = {}, Filters = {}, Paused = false, Order = 0, PreviewSpeed = 1, PreviewPaused = false, PreviewLead = 0}, {}, nil
    _o13085(_o13097)
    _o13085(_o13098)
    local _o13102, _o13103, _o13104, _o13105 = _o13061(_o13097, "Status", Assets.MonoFont, 12, "Text", 1), _o13069(_o13097, "Filters", 2, nil, true), _o13061(_o13097, "Tracking", Assets.MonoFont, 12, "Text", 3), Instance.new("Frame")
    _o13105.Name = "Divider"
    _o13105.BackgroundTransparency = 0.90000000000000002
    _o13105.BorderSizePixel = 0
    _o13105.Size = UDim2.new(1, 0, 0, 1)
    _o13105.LayoutOrder = 4
    _o13105.Parent = _o13097
    _o13056(_o13105, "Divider")
    local _o13106 = Instance.new("ScrollingFrame")
    _o13106.Name = "Log"
    _o13106.BackgroundTransparency = 1
    _o13106.BorderSizePixel = 0
    _o13106.Size = UDim2.new(1, 0, 0, 120)
    _o13106.CanvasSize = UDim2.new()
    _o13106.AutomaticCanvasSize = Enum.AutomaticSize.Y
    _o13106.ScrollBarThickness = 2
    _o13106.LayoutOrder = 5
    _o13106.ZIndex = 4
    _o13106.Parent = _o13097
    _o13056(_o13106, "Scrollbar")
    _o13089(_o13106, 80)
    local _o13107 = Instance.new("UIListLayout")
    _o13107.SortOrder = Enum.SortOrder.LayoutOrder
    _o13107.Padding = UDim.new(0, 3)
    _o13107.Parent = _o13106
    local _o13108, _o13109, _o13110, _o13111 = _o13061(_o13098, "Empty", Assets.InterFontMedium, 13, "SecondaryText", 0), _o13061(_o13098, "Title", Assets.InterFontBold, 14, "Text", 1), _o13061(_o13098, "Detail", Assets.MonoFont, 11, "SecondaryText", 2), Instance.new("ViewportFrame")
    _o13108.Text = "Pick an entry in the hub's Parry Editor to preview its animation here."
    _o13111.Name = "Viewport"
    _o13111.BackgroundTransparency = 0.5
    _o13111.BorderSizePixel = 0
    _o13111.Size = UDim2.new(1, 0, 0, 160)
    _o13111.Ambient = Color3.fromRGB(170, 170, 180)
    _o13111.LightColor = Color3.fromRGB(255, 255, 255)
    _o13111.LightDirection = Vector3.new(-1, -1, -1)
    _o13111.LayoutOrder = 3
    _o13111.ZIndex = 4
    _o13111.Parent = _o13098
    _o13056(_o13111, {BackgroundColor3 = "Surface"})
    _o13089(_o13111, 110)
    local _o13112 = Instance.new("UICorner")
    _o13112.CornerRadius = UDim.new(0, 8)
    _o13112.Parent = _o13111
    local _o13113 = Instance.new("Camera")
    _o13113.FieldOfView = 40
    _o13113.Parent = _o13111
    _o13111.CurrentCamera = _o13113
    local _o13114 = Instance.new("WorldModel")
    _o13114.Parent = _o13111
    local _o13115 = _o13061(_o13111, "Note", Assets.MonoFont, 11, "SecondaryText", 0)
    _o13115.AutomaticSize = Enum.AutomaticSize.None
    _o13115.Size = UDim2.new(1, -16, 1, -16)
    _o13115.Position = UDim2.fromOffset(8, 8)
    _o13115.TextXAlignment = Enum.TextXAlignment.Center
    _o13115.TextYAlignment = Enum.TextYAlignment.Center
    local _o13116 = _o13061(_o13098, "Indicator", Assets.InterFontBold, 22, "SecondaryText", 4)
    _o13116.RichText = false
    _o13116.AutomaticSize = Enum.AutomaticSize.None
    _o13116.Size = UDim2.new(1, 0, 0, 28)
    local _o13117, _o13118 = _o13069(_o13098, "Controls", 5, nil, true), Instance.new("TextButton")
    _o13118.Name = "Timeline"
    _o13118.AutoButtonColor = false
    _o13118.Text = ""
    _o13118.BackgroundTransparency = 0.29999999999999999
    _o13118.BorderSizePixel = 0
    _o13118.ClipsDescendants = true
    _o13118.Size = UDim2.new(1, 0, 0, 24)
    _o13118.LayoutOrder = 6
    _o13118.ZIndex = 4
    _o13118.Parent = _o13098
    _o13056(_o13118, {BackgroundColor3 = "Surface"})
    local _o13119 = Instance.new("UICorner")
    _o13119.CornerRadius = UDim.new(0, 4)
    _o13119.Parent = _o13118
    local _o13120 = Instance.new("Frame")
    _o13120.BorderSizePixel = 0
    _o13120.Size = UDim2.new(0, 2, 1, 0)
    _o13120.ZIndex = 9
    _o13120.Parent = _o13118
    _o13056(_o13120, {BackgroundColor3 = "TextPrimary"})
    local _o13121, _o13122 = _o13061(_o13098, "Clock", Assets.MonoFont, 11, "SecondaryText", 7), {}
    for _o13123 = 1, 2 do
      local _o13124 = _o13069(_o13098, "Field" .. _o13123, 7 + _o13123, 18)
      local _o13125, _o13126, _o13127, _o13128 = _o13061(_o13124, "Label", Assets.MonoFont, 11, "Text", 1), Instance.new("TextButton"), Instance.new("Frame"), _o13061(_o13124, "Value", Assets.MonoFont, 11, "Text", 3)
      _o13125.AutomaticSize = Enum.AutomaticSize.None
      _o13125.Size = UDim2.new(0, 84, 1, 0)
      _o13125.TextYAlignment = Enum.TextYAlignment.Center
      _o13128.AutomaticSize = Enum.AutomaticSize.None
      _o13128.Size = UDim2.new(0, 72, 1, 0)
      _o13128.TextXAlignment = Enum.TextXAlignment.Right
      _o13128.TextYAlignment = Enum.TextYAlignment.Center
      _o13126.Name = "Bar"
      _o13126.AutoButtonColor = false
      _o13126.Text = ""
      _o13126.BackgroundTransparency = 0.29999999999999999
      _o13126.BorderSizePixel = 0
      _o13126.Size = UDim2.new(0, 0, 0, 12)
      _o13126.LayoutOrder = 2
      _o13126.ZIndex = 5
      _o13126.Parent = _o13124
      _o13056(_o13126, {BackgroundColor3 = "Surface"})
      _o13089(_o13126)
      _o13127.BorderSizePixel = 0
      _o13127.BackgroundTransparency = 0.20000000000000001
      _o13127.ZIndex = 6
      _o13127.Parent = _o13126
      _o13056(_o13127, {BackgroundColor3 = "AccentPrimary"})
      local _o13129 = {Index = _o13123, Row = _o13124, Label = _o13125, Bar = _o13126, Fill = _o13127, Value = _o13128}
      _o13126.MouseButton1Down:Connect(function(_o13130)
        _o13101 = {Kind = "Field", Field = _o13129}
        _o13099:DragTo(_o13130)
      end)
      table.insert(_o13122, _o13129)
    end
    local _o13131, _o13132, _o13133 = _o13069(_o13098, "Buttons", 10, nil, true), _o13061(_o13098, "Help", Assets.MonoFont, 10, "SecondaryText", 11), {}
    _o13132.Text = "Drag a red (hit) or accent (press) tick to move that hit. Click a tick to change its action, right-click it to delete. Drag the end of a band to change that hit's hold (the Hold (all) bar sets every hit). Drag an empty spot to scrub. Marks along the bottom show where you really got hit (red), blocked (yellow) or parried (green) this session."
    local function _o13134(_o13135, _o13136)
      local _o13137 = _o13135.Holds and _o13135.Holds[_o13136]
      return _o13137 and _o13137 > 0 and _o13137 or _o13135.Hold
    end
    local function _o13138(_o13139)
      if _o13139.FrozenTotal then
        return _o13139.FrozenTotal
      end
      local _o13140, _o13141 = 0, _o13139.Length or 0
      for _o13142, _o13143 in ipairs(_o13139.Times) do
        _o13140 = math.max(_o13140, _o13143)
      end
      if _o13141 > 0 and (_o13139.Looped or _o13140 <= _o13141) then
        return _o13141
      end
      return math.max(_o13141, _o13140 + 0.25, 0.5)
    end
    local function _o13144(_o13145, _o13146)
      return math.clamp((_o13145 - _o13118.AbsolutePosition.X) / math.max(_o13118.AbsoluteSize.X, 1), 0, 1) * _o13146
    end
    local function _o13147(_o13148)
      if _o13099.OnEdit then
        _o13099.OnEdit(_o13148)
      end
    end
    local function _o13149(_o13150)
      local _o13151, _o13152, _o13153 = {}, false, false
      for _o13154, _o13155 in ipairs(_o13150.Times) do
        table.insert(_o13151, {Time = _o13155, Action = _o13150.Actions and _o13150.Actions[_o13154] or "Parry", Hold = _o13150.Holds and _o13150.Holds[_o13154] or 0})
      end
      table.sort(_o13151, function(_o13156, _o13157)
        return _o13156.Time < _o13157.Time
      end)
      _o13150.Times, _o13150.Actions, _o13150.Holds = {}, {}, {}
      for _o13158, _o13159 in ipairs(_o13151) do
        table.insert(_o13150.Times, _o13159.Time)
        table.insert(_o13150.Actions, _o13159.Action)
        table.insert(_o13150.Holds, _o13159.Hold)
        _o13152 = _o13152 or _o13159.Action ~= "Parry"
        _o13153 = _o13153 or _o13159.Hold > 0
      end
      _o13150.Actions = _o13152 and _o13150.Actions or nil
      _o13150.Holds = _o13153 and _o13150.Holds or nil
    end
    local function _o13160(_o13161, _o13162, _o13163, _o13164)
      local _o13165 = Instance.new("TextButton")
      _o13165.AutoButtonColor = false
      _o13165.Text = ""
      _o13165.BackgroundTransparency = 1
      _o13165.AnchorPoint = Vector2.new(0.5, 0)
      _o13165.Position = UDim2.new(math.clamp(_o13161, 0, 1), 0, 0, 0)
      _o13165.Size = UDim2.new(0, 10, 1, 0)
      _o13165.ZIndex = _o13164
      _o13165.Parent = _o13118
      local _o13166 = Instance.new("Frame")
      _o13166.BorderSizePixel = 0
      _o13166.AnchorPoint = Vector2.new(0.5, 0)
      _o13166.Position = UDim2.new(0.5, 0, 0, 0)
      _o13166.Size = UDim2.new(0, _o13163, 1, 0)
      _o13166.ZIndex = _o13164
      _o13166.Parent = _o13165
      _o13056(_o13166, {BackgroundColor3 = _o13162})
      table.insert(_o13133, _o13165)
      return _o13165
    end
    local function _o13167()
      local _o13168 = _o13099.PreviewData
      for _o13169, _o13170 in ipairs(_o13122) do
        local _o13171 = _o13168 and _o13168.Fields and _o13168.Fields[_o13170.Index]
        _o13170.Row.Visible = _o13171 ~= nil
        if _o13171 then
          local _o13172 = _o13168[_o13171.Key] or _o13171.Default
          _o13170.Label.Text = _o13059(_o13171.Name)
          _o13170.Fill.Size = UDim2.new(math.clamp((_o13172 - _o13171.Min) / (_o13171.Max - _o13171.Min), 0, 1), 0, 1, 0)
          _o13170.Value.Text = _o13059(string.format(_o13171.Format, _o13172) .. (_o13168[_o13171.Key] == nil and " *" or ""))
        end
      end
    end
    local function _o13173()
      local _o13174 = _o13099.PreviewData
      for _o13175, _o13176 in ipairs(_o13133) do
        _o13176:Destroy()
      end
      table.clear(_o13133)
      if not _o13174 or _o13174.Projectile then
        return
      end
      local _o13177, _o13178, _o13179, _o13180 = _o13138(_o13174), _o13099.PreviewLead, {}, {}
      if _o13174.Length and _o13174.Length < _o13177 then
        _o13160(_o13174.Length / _o13177, "TextDisabled", 1, 5)
      end
      for _o13181, _o13182 in ipairs(_o13174.Times) do
        local _o13183, _o13184, _o13185, _o13186 = ParryInstructions.ActionColors[_o13174.Actions and _o13174.Actions[_o13181] or "Parry"] or "AccentPrimary", _o13182 - _o13178, _o13134(_o13174, _o13181), Instance.new("Frame")
        table.insert(_o13179, math.max(_o13184, 0))
        table.insert(_o13180, string.format("%.2fs", _o13185))
        _o13186.BorderSizePixel = 0
        _o13186.BackgroundTransparency = 0.59999999999999998
        _o13186.Position = UDim2.new(math.clamp(_o13184 / _o13177, 0, 1), 0, 0, 0)
        _o13186.Size = UDim2.new(math.clamp(_o13185 / _o13177, 0, 1), 0, 1, 0)
        _o13186.ZIndex = 5
        _o13186.Parent = _o13118
        _o13056(_o13186, {BackgroundColor3 = _o13183})
        table.insert(_o13133, _o13186)
        local _o13187, _o13188, _o13189 = _o13160((_o13184 + _o13185) / _o13177, _o13183, 1, 6), _o13160(_o13184 / _o13177, _o13183, 2, 7), _o13160(_o13182 / _o13177, "ErrorColor", 2, 8)
        _o13187.MouseButton1Down:Connect(function()
          _o13101 = {Kind = "Hold", Index = _o13181}
          _o13174.FrozenTotal = _o13177
        end)
        for _o13190, _o13191 in ipairs({_o13188, _o13189}) do
          local _o13192 = _o13191 == _o13188
          _o13191.MouseButton1Down:Connect(function(_o13193)
            _o13101 = {Kind = "Hit", Index = _o13181, Offset = _o13192 and _o13178 or 0, StartX = _o13193, Moved = false}
            _o13174.FrozenTotal = _o13177
          end)
          _o13191.MouseButton2Click:Connect(function()
            table.remove(_o13174.Times, _o13181)
            if _o13174.Actions then
              table.remove(_o13174.Actions, _o13181)
            end
            if _o13174.Holds then
              table.remove(_o13174.Holds, _o13181)
            end
            _o13149(_o13174)
            _o13173()
            _o13147(_o13174)
          end)
        end
      end
      _o13174.MarkerLead, _o13174.MarkerTotal = _o13178, _o13177
      _o13110.Text = _o13059(string.format("Hits %s | press %s (lead %.0fms)\nRange %s | hold %s | length %s%s\nRig: %s", ParryInstructions:FormatTimes(_o13174.Times), ParryInstructions:FormatTimes(_o13179), _o13178 * 1000, _o13174.Range and string.format("%.0f +%d buffer studs", _o13174.Range, _o13174.Buffer or 0) or "fallback", _o13174.Holds and "{" .. table.concat(_o13180, ", ") .. "}" or string.format("%.2fs", _o13174.Hold), _o13174.Length and string.format("%.2fs%s", _o13174.Length, _o13174.Looped and " (loops)" or "") or "loading", _o13174.MinSpeed and string.format(" | parries from %.2fx speed (dips under %.2fs ignored)", _o13174.MinSpeed, _o13174.SpeedGrace or 0) or "", _o13174.RigText or "none"))
      local _o13194 = {}
      for _o13195, _o13196 in ipairs(_o13174.Looped and _o13174.Length and _o13174.Times or {}) do
        if _o13196 >= _o13174.Length then
          table.insert(_o13194, string.format("%.3f", _o13196))
        end
      end
      local _o13197, _o13198 = _o13055.HitMarks[_o13174.AnimationId] or {}, {}
      for _o13199, _o13200 in ipairs(_o13197) do
        local _o13201 = Instance.new("Frame")
        _o13201.BorderSizePixel = 0
        _o13201.AnchorPoint = Vector2.new(0.5, 1)
        _o13201.Position = UDim2.new(math.clamp(_o13200.Time / _o13177, 0, 1), 0, 1, 0)
        _o13201.Size = UDim2.new(0, 3, 0.40000000000000002, 0)
        _o13201.BackgroundTransparency = 0.14999999999999999
        _o13201.ZIndex = 9
        _o13201.Parent = _o13118
        _o13056(_o13201, {BackgroundColor3 = _o13055.MarkTokens[_o13200.Outcome] or "ErrorColor"})
        table.insert(_o13133, _o13201)
        if _o13199 > #_o13197 - 5 then
          table.insert(_o13198, ParryInstructions:Colorize(string.format("%s %.3f @%.2fx", _o13200.Outcome:lower(), _o13200.Time, _o13200.Speed), _o13055.MarkTokens[_o13200.Outcome] or "ErrorColor"))
        end
      end
      if #_o13198 > 0 then
        _o13110.Text = _o13110.Text .. "\n" .. _o13059("Recorded: ") .. table.concat(_o13198, _o13059(", "))
      end
      if #_o13194 > 0 then
        _o13110.Text = _o13110.Text .. "\n" .. ParryInstructions:Colorize(string.format("%s past the %.2fs loop, so they never line up. Drag them back inside or delete them.", table.concat(_o13194, ", "), _o13174.Length), "WarningColor")
      end
    end
    local function _o13202(_o13203)
      local _o13204, _o13205 = _o13203.Track, _o13203.Length or 0
      if not _o13204 or _o13205 <= 0 then
        return
      end
      if _o13203.Elapsed < _o13205 then
        if not _o13204.IsPlaying then
          _o13204:Play(0, 1, 1)
        end
        _o13204:AdjustSpeed((_o13099.PreviewPaused or _o13101 and _o13101.Kind == "Scrub") and 0 or _o13099.PreviewSpeed)
        if math.abs(_o13204.TimePosition - _o13203.Elapsed) > 0.029999999999999999 then
          _o13204.TimePosition = _o13203.Elapsed
        end
      elseif _o13204.IsPlaying then
        _o13204.TimePosition = math.max(_o13205 - 0.001, 0)
        _o13204:AdjustSpeed(0)
      end
    end
    local _o13206, _o13207 = _o13077(_o13117, "Pause", 0), {}
    for _o13208, _o13209 in ipairs(_o13094.Speeds) do
      local _o13210 = _o13077(_o13117, _o13209 .. "x", _o13208, _o13209 == 1 and "AccentPrimary" or "TextPrimary")
      _o13207[_o13209] = _o13210
      _o13210.MouseButton1Click:Connect(function()
        _o13099.PreviewSpeed = _o13209
        for _o13211, _o13212 in pairs(_o13207) do
          _o13056(_o13212, {TextColor3 = _o13211 == _o13209 and "AccentPrimary" or "TextPrimary"})
        end
      end)
    end
    function _o13099.TogglePreviewPause(_o13213)
      _o13213.PreviewPaused = not _o13213.PreviewPaused
      _o13206.Text = _o13213.PreviewPaused and "Play" or "Pause"
    end
    _o13206.MouseButton1Click:Connect(function()
      _o13099:TogglePreviewPause()
    end)
    local _o13214, _o13215, _o13216, _o13217 = _o13077(_o13131, "Ignore", 1), _o13077(_o13131, "+ Hit", 2), _o13077(_o13131, "Revert", 3), _o13077(_o13131, "Save", 4, "SuccessColor")
    _o13214.MouseButton1Click:Connect(function()
      if _o13099.OnIgnore then
        _o13099.OnIgnore()
      end
    end)
    _o13217.MouseButton1Click:Connect(function()
      if _o13099.OnSave then
        _o13099.OnSave()
      end
    end)
    _o13216.MouseButton1Click:Connect(function()
      if _o13099.OnRevert then
        _o13099.OnRevert()
      end
    end)
    _o13215.MouseButton1Click:Connect(function()
      local _o13218 = _o13099.PreviewData
      if _o13218 and not _o13218.Projectile then
        table.insert(_o13218.Times, math.floor(_o13218.Elapsed * 1000 + 0.5) / 1000)
        if _o13218.Actions then
          table.insert(_o13218.Actions, "Parry")
        end
        if _o13218.Holds then
          table.insert(_o13218.Holds, 0)
        end
        _o13149(_o13218)
        _o13173()
        _o13147(_o13218)
      end
    end)
    _o13118.MouseButton1Down:Connect(function(_o13219)
      if _o13099.PreviewData then
        _o13101 = {Kind = "Scrub"}
        _o13099:DragTo(_o13219)
      end
    end)
    local _o13220, _o13221, _o13222 = _o13077(_o13103, "Pause", 100), _o13077(_o13103, "Clear", 101, "ErrorColor"), _o13077(_o13103, "Unmute", 102, "WarningColor")
    _o13222.Visible = false
    _o13222.MouseButton1Click:Connect(function()
      _o13055:Unmute()
    end)
    for _o13223, _o13224 in ipairs(ParryInstructions.PanelKinds) do
      local _o13225 = _o13077(_o13103, _o13224, _o13223, ParryInstructions.PanelColors[_o13224])
      _o13099.Filters[_o13224] = Utility:GetPreference(_o13094.PreferencesName, _o13224) ~= false
      _o13056(_o13225, {TextColor3 = _o13099.Filters[_o13224] == false and "TextDisabled" or ParryInstructions.PanelColors[_o13224]})
      _o13225.MouseButton1Click:Connect(function()
        local _o13226 = {}
        _o13099.Filters[_o13224] = _o13099.Filters[_o13224] == false
        _o13056(_o13225, {TextColor3 = _o13099.Filters[_o13224] == false and "TextDisabled" or ParryInstructions.PanelColors[_o13224]})
        _o13099:Render()
        for _o13227, _o13228 in ipairs(ParryInstructions.PanelKinds) do
          table.insert(_o13226, {Flag = _o13228, ClassType = "Filter", State = _o13099.Filters[_o13228] ~= false})
        end
        Utility:WritePreferences(_o13055.PreferencesName, _o13226)
      end)
    end
    function _o13099.ToggleLogPause(_o13229)
      _o13229.Paused = not _o13229.Paused
      _o13220.Text = _o13229.Paused and "Resume" or "Pause"
      if not _o13229.Paused then
        _o13229:Render()
      end
    end
    _o13220.MouseButton1Click:Connect(function()
      _o13099:ToggleLogPause()
    end)
    _o13094.PauseOwner = _o13099
    Services.ContextActionService:BindActionAtPriority(_o13094.PauseAction, function(_o13230, _o13231)
      if _o13231 == Enum.UserInputState.Begin and _o13095.IsOpen and _o13095.ActiveTab == _o13055.PreviewTab and not Services.UserInputService:GetFocusedTextBox() then
        _o13099:TogglePreviewPause()
      end
      return Enum.ContextActionResult.Pass
    end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.Space)
    _o13221.MouseButton1Click:Connect(function()
      table.clear(_o13099.Rows)
      _o13099:Render()
      if _o13096 then
        _o13096()
      end
    end)
    function _o13099.RefreshMuted(_o13232)
      local _o13233 = 0
      for _o13234 in pairs(_o13055.Muted) do
        _o13233 = _o13233 + 1
      end
      _o13222.Text = string.format("Unmute (%d)", _o13233)
      _o13222.Visible = _o13233 > 0
    end
    _o13099:RefreshMuted()
    function _o13099.OnHitMark(_o13235, _o13236)
      if _o13235.PreviewData and _o13235.PreviewData.AnimationId == _o13236 and not _o13101 then
        _o13173()
      end
    end
    function _o13099.Colorize(_o13237, _o13238, _o13239)
      return ParryInstructions:Colorize(_o13238, _o13239)
    end
    function _o13099.IsVisible(_o13240, _o13241)
      return _o13240.Filters[_o13241.Kind] ~= false
    end
    function _o13099.OnMuted(_o13242)
      _o13242:RefreshMuted()
      for _o13243 = #_o13242.Rows, 1, -1 do
        if _o13242.Rows[_o13243].Subject and _o13055.Muted[_o13242.Rows[_o13243].Subject] then
          table.remove(_o13242.Rows, _o13243)
        end
      end
      _o13242:Render()
    end
    function _o13099.FormatRow(_o13244, _o13245)
      return string.format("%s %s%s %s", ParryInstructions:Colorize(_o13245.Stamp, "TextDisabled"), ParryInstructions:Colorize(_o13245.Kind:upper(), _o13245.Color or ParryInstructions.PanelColors[_o13245.Kind] or "TextPrimary"), (_o13245.Count or 1) > 1 and ParryInstructions:Colorize(" x" .. _o13245.Count, "AccentPrimary") or "", _o13059(_o13245.Text))
    end
    function _o13099.AddLabel(_o13246, _o13247)
      if _o13246.Labels[_o13247] then
        _o13246.Labels[_o13247]:Destroy()
      end
      _o13246.Order = _o13246.Order + 1
      local _o13248 = Instance.new("TextButton")
      _o13248.Name = "Row"
      _o13248.AutoButtonColor = false
      _o13248.BackgroundTransparency = 1
      _o13248.BorderSizePixel = 0
      _o13248.AutomaticSize = Enum.AutomaticSize.Y
      _o13248.Size = UDim2.new(1, -6, 0, 0)
      _o13248.FontFace = Assets.MonoFont
      _o13248.TextSize = 12
      _o13248.TextXAlignment = Enum.TextXAlignment.Left
      _o13248.TextYAlignment = Enum.TextYAlignment.Top
      _o13248.TextWrapped = true
      _o13248.RichText = true
      _o13248.LayoutOrder = -_o13246.Order
      _o13248.Text = _o13246:FormatRow(_o13247)
      _o13248.ZIndex = 5
      _o13248.Parent = _o13106
      _o13056(_o13248, "Text")
      _o13248.MouseButton1Click:Connect(function()
        if not (_o13247.Subject and _o13099.OnSelect and _o13099.OnSelect(_o13247.Subject)) then
          _o13095:SafeCopy(_o13247.Stamp .. " " .. _o13247.Kind:upper() .. " " .. _o13247.Text)
        end
      end)
      _o13248.MouseButton2Click:Connect(function()
        if _o13247.Subject then
          _o13055:Mute(_o13247.Subject)
        end
      end)
      _o13246.Labels[_o13247] = _o13248
    end
    function _o13099.Render(_o13249)
      for _o13250, _o13251 in pairs(_o13249.Labels) do
        _o13251:Destroy()
      end
      table.clear(_o13249.Labels)
      for _o13252, _o13253 in ipairs(_o13249.Rows) do
        if _o13249:IsVisible(_o13253) then
          _o13249:AddLabel(_o13253)
        end
      end
      _o13106.CanvasPosition = Vector2.zero
    end
    function _o13099.Push(_o13254, _o13255)
      local _o13256 = table.find(_o13254.Rows, _o13255)
      if _o13256 then
        table.remove(_o13254.Rows, _o13256)
      end
      table.insert(_o13254.Rows, _o13255)
      while #_o13254.Rows > ParryInstructions.LogLimit + ParryInstructions.HistoryLimit do
        local _o13257 = table.remove(_o13254.Rows, 1)
        if _o13254.Labels[_o13257] then
          _o13254.Labels[_o13257]:Destroy()
          _o13254.Labels[_o13257] = nil
        end
      end
      if not _o13254.Paused and _o13254:IsVisible(_o13255) then
        _o13254:AddLabel(_o13255)
      end
    end
    function _o13099.SetStatus(_o13258, _o13259)
      local _o13260 = NonomyLibrary:Theme()
      local _o13261 = tostring(_o13260.TextPrimary) .. tostring(_o13260.AccentPrimary) .. tostring(_o13260.SuccessColor) .. tostring(_o13260.WarningColor)
      if _o13258.ThemeSignature and _o13258.ThemeSignature ~= _o13261 then
        for _o13262, _o13263 in pairs(_o13258.Labels) do
          _o13263.Text = _o13258:FormatRow(_o13262)
        end
      end
      _o13258.ThemeSignature = _o13261
      _o13102.Text = _o13259
    end
    function _o13099.SetTracking(_o13264, _o13265)
      _o13104.Text = _o13265
    end
    function _o13099.DragTo(_o13266, _o13267)
      local _o13268 = _o13266.PreviewData
      if not _o13101 or not _o13268 then
        return
      end
      local _o13269 = _o13138(_o13268)
      if _o13101.Kind == "Scrub" then
        _o13268.Elapsed = _o13144(_o13267, _o13269)
        _o13202(_o13268)
      elseif _o13101.Kind == "Hit" and _o13268.Times[_o13101.Index] then
        _o13101.Moved = _o13101.Moved or math.abs(_o13267 - _o13101.StartX) > 2
        local _o13270 = math.max(_o13144(_o13267, _o13269) + _o13101.Offset, 0)
        if _o13268.Looped and _o13268.Length then
          _o13270 = math.min(_o13270, _o13268.Length - 0.001)
        end
        _o13268.Times[_o13101.Index] = math.floor(_o13270 * 1000 + 0.5) / 1000
        _o13173()
        _o13147(_o13268)
      elseif _o13101.Kind == "Hold" and _o13268.Times[_o13101.Index] then
        _o13268.Holds = _o13268.Holds or table.create(#_o13268.Times, 0)
        _o13268.Holds[_o13101.Index] = math.clamp(math.floor((_o13144(_o13267, _o13269) - (_o13268.Times[_o13101.Index] - _o13266.PreviewLead)) * 100 + 0.5) / 100, 0.050000000000000003, 3)
        _o13268.Edited.Holds = true
        _o13173()
        _o13147(_o13268)
      elseif _o13101.Kind == "Field" then
        local _o13271 = _o13268.Fields and _o13268.Fields[_o13101.Field.Index]
        if _o13271 then
          local _o13272 = _o13101.Field.Bar
          local _o13273 = math.clamp((_o13267 - _o13272.AbsolutePosition.X) / math.max(_o13272.AbsoluteSize.X, 1), 0, 1)
          _o13268[_o13271.Key] = math.floor((_o13271.Min + _o13273 * (_o13271.Max - _o13271.Min)) / _o13271.Step + 0.5) * _o13271.Step
          if _o13271.Key == "Hold" then
            _o13268.Holds = nil
          end
          _o13268.Edited[_o13271.Key] = true
          _o13167()
          _o13173()
          _o13147(_o13268)
        end
      end
    end
    function _o13099.EndDrag(_o13274)
      local _o13275 = _o13274.PreviewData
      if _o13101 and _o13275 then
        if _o13101.Kind == "Hit" and not _o13101.Moved and _o13275.Times[_o13101.Index] then
          local _o13276 = _o13275.Actions and _o13275.Actions[_o13101.Index] or "Parry"
          _o13275.Actions = _o13275.Actions or table.create(#_o13275.Times, "Parry")
          _o13275.Actions[_o13101.Index] = _o13055.ActionCycle[(table.find(_o13055.ActionCycle, _o13276) or 0) % #_o13055.ActionCycle + 1]
        end
        _o13275.FrozenTotal = nil
        if _o13101.Kind == "Hit" then
          _o13149(_o13275)
          _o13147(_o13275)
        end
        _o13173()
      end
      _o13101 = nil
    end
    function _o13099.SetPreview(_o13277, _o13278)
      if _o13277.PreviewData and _o13277.PreviewData.Track then
        pcall(function()
          _o13277.PreviewData.Track:Stop(0)
        end)
      end
      _o13114:ClearAllChildren()
      _o13101 = nil
      _o13277.PreviewData = _o13278
      if _o13278 then
        _o13278.Edited, _o13278.Elapsed = _o13278.Edited or {}, 0
      end
      local _o13279 = _o13278 ~= nil and not _o13278.Projectile
      _o13108.Visible = _o13278 == nil
      _o13109.Visible, _o13110.Visible, _o13131.Visible = _o13278 ~= nil, _o13278 ~= nil, _o13278 ~= nil
      _o13111.Visible, _o13116.Visible, _o13117.Visible, _o13118.Visible, _o13121.Visible, _o13132.Visible, _o13214.Visible, _o13215.Visible = _o13279, _o13279, _o13279, _o13279, _o13279, _o13279, _o13279, _o13279
      _o13173()
      _o13167()
      if not _o13278 then
        return
      end
      _o13109.Text = _o13059(_o13278.Title)
      _o13115.Text = _o13278.Rig and "" or _o13059(_o13278.Note or "")
      _o13116.Text = ""
      _o13121.Text = ""
      _o13214.Text = _o13278.Ignored and "Unignore" or "Ignore"
      _o13056(_o13214, {TextColor3 = _o13278.Ignored and "WarningColor" or "TextPrimary"})
      if _o13278.Projectile then
        _o13110.Text = _o13059(_o13278.Detail or "")
      end
      if not _o13278.Rig then
        return
      end
      _o13278.Rig.Parent = _o13114
      local _o13280 = _o13278.Rig:FindFirstChildOfClass("Humanoid") or _o13278.Rig:FindFirstChildOfClass("AnimationController")
      local _o13281 = _o13280 and (_o13280:FindFirstChildOfClass("Animator") or Instance.new("Animator", _o13280))
      if _o13281 and _o13278.AnimationId then
        local _o13282 = Instance.new("Animation")
        _o13282.AnimationId = "rbxassetid://" .. _o13278.AnimationId
        local _o13283, _o13284 = pcall(_o13281.LoadAnimation, _o13281, _o13282)
        if _o13283 and _o13284 then
          _o13284:Play(0)
          _o13278.Track = _o13284
        end
      end
      local _o13285, _o13286 = _o13278.Rig:GetBoundingBox()
      local _o13287 = math.max(_o13286.X, _o13286.Y, _o13286.Z) * 1.7 + 3
      _o13113.CFrame = CFrame.lookAt(_o13285.Position + _o13285.LookVector * _o13287 + Vector3.new(0, _o13286.Y * 0.14999999999999999, 0), _o13285.Position)
    end
    function _o13099.StepPreview(_o13288, _o13289)
      local _o13290 = _o13288.PreviewData
      if not _o13290 or _o13290.Projectile then
        return
      end
      local _o13291 = os.clock()
      local _o13292 = _o13291 - (_o13290.LastStep or _o13291)
      _o13290.LastStep = _o13291
      if math.abs(_o13289 - (_o13288.PreviewLead or 0)) >= _o13055.LeadStep or not _o13290.MarkerLead then
        _o13288.PreviewLead = math.floor(_o13289 / _o13055.LeadStep + 0.5) * _o13055.LeadStep
      end
      _o13289 = _o13288.PreviewLead
      _o13290.Length = _o13290.Track and _o13290.Track.Length > 0 and _o13290.Track.Length or _o13290.Length
      _o13290.Looped = _o13290.Length ~= nil and _o13290.Track ~= nil and _o13290.Track.Looped
      local _o13293 = _o13138(_o13290)
      if not _o13288.PreviewPaused and not _o13101 then
        _o13290.Elapsed = _o13290.Elapsed + _o13292 * _o13288.PreviewSpeed
        if _o13290.Elapsed > _o13293 + 0.59999999999999998 * _o13288.PreviewSpeed then
          _o13290.Elapsed = 0
        end
      end
      _o13202(_o13290)
      if not _o13101 and (_o13290.MarkerLead ~= _o13289 or _o13290.MarkerTotal ~= _o13293) then
        _o13173()
      end
      local _o13294, _o13295, _o13296 = "SecondaryText"
      for _o13297, _o13298 in ipairs(_o13290.Times) do
        local _o13299, _o13300 = _o13290.Actions and _o13290.Actions[_o13297] or "Parry", _o13298 - _o13289
        if _o13290.Elapsed >= _o13300 and _o13290.Elapsed <= _o13300 + _o13134(_o13290, _o13297) then
          _o13295, _o13294 = _o13299:upper() .. "!", ParryInstructions.ActionColors[_o13299] or "AccentPrimary"
          break
        elseif _o13290.Elapsed >= _o13298 and _o13290.Elapsed <= _o13298 + 0.12 then
          _o13295, _o13294 = "HIT", "ErrorColor"
        elseif _o13300 > _o13290.Elapsed and (not _o13296 or _o13300 < _o13296) then
          _o13296 = _o13300
        end
      end
      if _o13290.IndicatorToken ~= _o13294 then
        _o13290.IndicatorToken = _o13294
        _o13056(_o13116, _o13294 == "SecondaryText" and "SecondaryText" or {TextColor3 = _o13294})
      end
      _o13116.Text = _o13295 or _o13296 and string.format("press in %.2fs", _o13296 - _o13290.Elapsed) or (#_o13290.Times == 0 and "no hit times" or "")
      _o13120.Position = UDim2.new(math.clamp(_o13290.Elapsed / _o13293, 0, 1), -1, 0, 0)
      _o13121.Text = _o13059(string.format("t = %.3fs / %.2fs at %sx%s%s", math.min(_o13290.Elapsed, _o13293), _o13293, tostring(_o13288.PreviewSpeed), _o13288.PreviewPaused and " (paused)" or "", _o13290.Length and _o13293 > _o13290.Length + 0.001 and string.format(" | timeline runs past the %.2fs animation end", _o13290.Length) or ""))
    end
    function _o13099.Destroy(_o13301, _o13302)
      if _o13301.Destroyed then
        return
      end
      _o13301.Destroyed = true
      if _o13055.Active == _o13301 then
        _o13055.Active = nil
      end
      for _o13303, _o13304 in ipairs(_o13100) do
        _o13304:Disconnect()
      end
      if _o13055.PauseOwner == _o13301 then
        _o13055.PauseOwner = nil
        Services.ContextActionService:UnbindAction(_o13055.PauseAction)
      end
      for _o13305, _o13306 in ipairs({_o13097, _o13098}) do
        if _o13306 ~= _o13302 then
          _o13306:Destroy()
        end
      end
    end
    table.insert(_o13100, Services.UserInputService.InputChanged:Connect(function(_o13307)
      if _o13101 and (_o13307.UserInputType == Enum.UserInputType.MouseMovement or _o13307.UserInputType == Enum.UserInputType.Touch) then
        _o13099:DragTo(_o13307.Position.X)
      end
    end))
    table.insert(_o13100, Services.UserInputService.InputEnded:Connect(function(_o13308)
      if _o13101 and (_o13308.UserInputType == Enum.UserInputType.MouseButton1 or _o13308.UserInputType == Enum.UserInputType.Touch) then
        _o13099:EndDrag()
      end
    end))
    _o13097.Destroying:Connect(function()
      _o13099:Destroy(_o13097)
    end)
    _o13098.Destroying:Connect(function()
      _o13099:Destroy(_o13098)
    end)
    _o13099:SetPreview(nil)
    return _o13099
  end
  function _o13055.AddHitMark(_o13309, _o13310, _o13311, _o13312, _o13313)
    local _o13314 = _o13309.HitMarks[_o13310] or {}
    table.insert(_o13314, {Time = _o13311, Outcome = _o13312, Speed = _o13313 or 1})
    while #_o13314 > _o13309.MarkLimit do
      table.remove(_o13314, 1)
    end
    _o13309.HitMarks[_o13310] = _o13314
    if _o13309.Active then
      _o13309.Active:OnHitMark(_o13310)
    end
  end
  function _o13055.Push(_o13315, _o13316)
    if _o13316.Subject and _o13315.Muted[_o13316.Subject] then
      return
    end
    _o13316.Key = _o13316.Kind .. "|" .. tostring(_o13316.Subject) .. "|" .. (_o13316.Text:gsub("[%d%.]+", "#"))
    _o13316.Count = 1
    for _o13317, _o13318 in ipairs(_o13315.Log) do
      if _o13318.Key == _o13316.Key then
        table.remove(_o13315.Log, _o13317)
        _o13318.Count = _o13318.Count + 1
        _o13318.Stamp, _o13318.Time, _o13318.Text, _o13318.Color = _o13316.Stamp, _o13316.Time, _o13316.Text, _o13316.Color
        _o13316 = _o13318
        break
      end
    end
    table.insert(_o13315.Log, _o13316)
    while #_o13315.Log > ParryInstructions.LogLimit do
      table.remove(_o13315.Log, 1)
    end
    if _o13315.Active then
      _o13315.Active:Push(_o13316)
    end
  end
  function _o13055.Mute(_o13319, _o13320)
    _o13319.Muted[_o13320] = true
    for _o13321 = #_o13319.Log, 1, -1 do
      if _o13319.Log[_o13321].Subject == _o13320 then
        table.remove(_o13319.Log, _o13321)
      end
    end
    if _o13319.Active then
      _o13319.Active:OnMuted()
    end
  end
  function _o13055.Unmute(_o13322)
    table.clear(_o13322.Muted)
    if _o13322.Active then
      _o13322.Active:OnMuted()
    end
  end
  return _o13055
end
_o8389["Games/Deepwoken/Loader.lua"] = function(...)
  return function(_o13323)
    local _o13324 = {MainTabGroup = _o13323:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o13323:TabGroup({Name = "Player"}), ThirdTabGroup = _o13323:TabGroup({Name = "Universal"}), FourthTabGroup = _o13323:TabGroup({Name = "Utilities"}), FifthTabGroup = _o13323:TabGroup({Name = "Settings"})}
    local _o13325 = {Central = _o13324.MainTabGroup:Tab({Name = "Central", Image = "rbxassetid://10734975692"}), Parry = _o13324.MainTabGroup:Tab({Name = "Parry", Image = "rbxassetid://10734951847"}), Character = _o13324.MainTabGroup:Tab({Name = "Character", Image = "rbxassetid://10747372167"}), Dungeons = _o13324.MainTabGroup:Tab({Name = "Dungeons", Image = "rbxassetid://10734886202"}), Looting = _o13324.MainTabGroup:Tab({Name = "Looting", Image = "rbxassetid://10734909540"}), Builder = _o13324.MainTabGroup:Tab({Name = "Builder", Image = "rbxassetid://115279568100853", FixedOrder = true}), Player = _o13324.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o13324.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o13324.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o13324.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o13324.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o13324.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o13324.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o13324.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o13324.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o13324.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o13326 = {AutoBuild = _o13325.Builder:Page({Name = "Auto Build", Columns = 1}), Creation = _o13325.Builder:Page({Name = "Slot Creation"}), Shrine = _o13325.Builder:Page({Name = "Shrine"}), Roadmap = _o13325.Builder:Page({Name = "Roadmap"})}
    local _o13327 = {["Combat Enhancements"] = _o13325.Central:Section({Side = "Left"}), ["Danger Alerts"] = _o13325.Central:Section({Side = "Left"}), ["Silent Aim"] = _o13325.Central:Section({Side = "Right"}), ["Mob Control"] = _o13325.Central:Section({Side = "Right"}), ["Attack Tweaks"] = _o13325.Central:Section({Side = "Left"}), ["Auto Parry"] = _o13325.Parry:Section({Side = "Left"}), ["Parry Coverage"] = _o13325.Parry:Section({Side = "Left"}), ["Parry Editor"] = _o13325.Parry:Section({Side = "Left"}), ["Parry Timing"] = _o13325.Parry:Section({Side = "Right"}), ["Parry Range"] = _o13325.Parry:Section({Side = "Right"}), ["Parry Learning"] = _o13325.Parry:Section({Side = "Right"}), ["Parry Debug"] = _o13325.Parry:Section({Side = "Right"}), ["Character Modifications"] = _o13325.Character:Section({Side = "Left"}), ["Stat Training"] = _o13325.Character:Section({Side = "Left"}), ["Hazard Protection"] = _o13325.Character:Section({Side = "Right"}), ["Character Actions"] = _o13325.Character:Section({Side = "Right"}), ["Identity Masking"] = _o13325.Character:Section({Side = "Right"}), ["Origin Farms"] = _o13325.Dungeons:Section({Side = "Left"}), ["Auto Saramaed"] = _o13325.Dungeons:Section({Side = "Left"}), ["Mob Farming"] = _o13325.Dungeons:Section({Side = "Left"}), ["Echo Farms"] = _o13325.Dungeons:Section({Side = "Right"}), ["Auto Trial"] = _o13325.Dungeons:Section({Side = "Right"}), ["Auto Diluvian"] = _o13325.Dungeons:Section({Side = "Right"}), ["Auto Loot"] = _o13325.Looting:Section({Side = "Left"}), ["Gear Stat Loot"] = _o13325.Looting:Section({Side = "Left"}), ["Accessory Stat Loot"] = _o13325.Looting:Section({Side = "Right"}), ["Auto Build"] = _o13326.AutoBuild:Section({Side = "Left"}), ["Slot Builds"] = _o13326.AutoBuild:Section({Side = "Left"}), ["Slot Creation"] = _o13326.Creation:Section({Side = "Left"}), ["Cards"] = _o13326.Creation:Section({Side = "Right"}), ["Oath"] = _o13326.Creation:Section({Side = "Right"}), ["Mantras"] = _o13326.Creation:Section({Side = "Right"}), ["Traits"] = _o13326.Creation:Section({Side = "Right"}), ["Pre-Shrine"] = _o13326.Shrine:Section({Side = "Left"}), ["Post-Shrine"] = _o13326.Shrine:Section({Side = "Right"}), ["Roadmap"] = _o13326.Roadmap:Section({Side = "Left"}), ["Build Webhooks"] = _o13326.Roadmap:Section({Side = "Right", DisplayTitle = "Webhooks"}), ["Client Movement"] = _o13325.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o13325.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o13325.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Game Teleports"] = _o13325.Teleport:Section({Side = "Left"}), ["Teleports"] = _o13325.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o13325.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Travel Options"] = _o13325.Teleport:Section({Side = "Right"}), ["Perception Options"] = _o13325.Visuals:Section({Side = "Right"}), ["Interface"] = _o13325.Visuals:Section({Side = "Right"}), ["Extrasensory Perception"] = _o13325.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o13325.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o13325.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o13325.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o13325.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o13325.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o13325.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o13325.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o13325.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o13325.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o13325.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o13325.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o13325.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o13325.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o13325.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o13325.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o13325.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o13325.Server:Section({Side = "Left"}), ["Server Information"] = _o13325.Server:Section({Side = "Left"}), ["Player Information"] = _o13325.Server:Section({Side = "Left"}), ["Staff Watch"] = _o13325.Server:Section({Side = "Right"}), ["Server Logs"] = _o13325.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o13325.Server:Section({Side = "Right"}), ["Developer Mode"] = _o13325.Debug:Section({Side = "Left"}), ["Trial Testing"] = _o13325.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o13325.Debug:Section({Side = "Right"}), ["Log Reports"] = _o13325.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o13325.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o13325.Settings:Section({Side = "Right"})}
    return {TabGroups = _o13324, AvailableTabs = _o13325, Sections = _o13327}
  end
end
_o8389["Games/Deepwoken/Pre.lua"] = function(...)
  repeat
    task.wait()
  until Utility:GetPlayer()
  getgenv().DeepwokenLibrary = require("Games/Deepwoken/Library/DeepwokenLibrary.lua")
  getgenv().TrialInstructions = require("Games/Deepwoken/Library/Instructions/TrialInstructions.lua")
  getgenv().ParryInstructions = require("Games/Deepwoken/Library/Instructions/ParryInstructions.lua")
  getgenv().ParryDebugger = require("Games/Deepwoken/Library/ParryDebugger.lua")
  DeepwokenLibrary:InitMemoryStorage()
  if game.PlaceId ~= DeepwokenLibrary.MenuPlaceId then
    if Utility:GetPlayer():GetAttribute("DataSlot") then
      MemoryLibrary:Set("LastDataSlot", Utility:GetPlayer():GetAttribute("DataSlot"))
    end
    task.spawn(function()
      require("Games/Deepwoken/Library/DeepwokenBypass.lua")
      DeepwokenLibrary.BypassReady = true
      local _o13328 = filtergc("table", {Keys = {"geomParams", "SolidFilter"}}, true)
      while not _o13328 do
        task.wait(1)
        _o13328 = filtergc("table", {Keys = {"geomParams", "SolidFilter"}}, true)
      end
      Utility:HookNamecall("DeepwokenNoclipRaycast", function(_o13329, _o13330, ...)
        if checkcaller() or _o13330 ~= "Raycast" and _o13330 ~= "Blockcast" or not (Maid.Noclip and Maid.FlyHandler) then
          return false
        end
        local _o13331 = getcallingscript()
        if not _o13331 or _o13331.Name ~= "ClientPhysics" then
          return false
        end
        local _o13332 = select(_o13330 == "Raycast" and 3 or 4, ...)
        if typeof(_o13332) == "RaycastParams" and _o13332.RespectCanCollide and _o13332 ~= _o13328.mapParams and _o13332 ~= _o13328.vehicleParams then
          return true, nil
        end
        return false
      end)
    end)
  end
end
if type(_o8387) == "function" then
  _o8387(_o8389, _o8388, _o8390, _o8391)
end
return true
