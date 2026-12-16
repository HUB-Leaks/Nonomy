local _o8131 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o8132 = {}
local _o8133 = {}
local _o8134 = {["Games/Hypershot/Features/Ability Automation.lua"] = "Ability Automation", ["Games/Hypershot/Features/Auto Play.lua"] = "Auto Play", ["Games/Hypershot/Features/Case Opener.lua"] = "Case Opener", ["Games/Hypershot/Features/Combat Enhancements.lua"] = "Combat Enhancements", ["Games/Hypershot/Features/Reward Claims.lua"] = "Reward Claims", ["Games/Hypershot/Features/Silent Aim.lua"] = "Silent Aim"}
local _o8135 = {["Games/Hypershot/Features/Ability Automation.lua"] = {}, ["Games/Hypershot/Features/Auto Play.lua"] = {}, ["Games/Hypershot/Features/Case Opener.lua"] = {}, ["Games/Hypershot/Features/Combat Enhancements.lua"] = {}, ["Games/Hypershot/Features/Reward Claims.lua"] = {}, ["Games/Hypershot/Features/Silent Aim.lua"] = {}}
_o8133["Games/Hypershot/Addons/AimbotAddon.lua"] = function(...)
  local _o8136 = setmetatable({}, {__mode = "k"})
  local function _o8137(_o8138)
    local _o8139 = _o8136[_o8138]
    if not _o8139 then
      _o8139 = {Character = _o8138, Name = _o8138.Name}
      _o8136[_o8138] = _o8139
    end
    return _o8139
  end
  local function _o8140(_o8141)
    if typeof(_o8141) == "table" then
      return _o8141.Character
    end
    return typeof(_o8141) == "Instance" and _o8141 or nil
  end
  local function _o8142(_o8143, _o8144)
    local _o8145 = HypershotLibrary:FindTarget({MousePosition = _o8143.MousePosition or AimbotLibrary.GetAimOrigin(), TeamCheck = _o8143.TeamCheck, WallCheck = _o8143.VisibilityCheck or _o8143.WallCheck, MaxDistance = _o8143.MaxDistance, MinDistance = _o8143.MinDistance, FieldRadius = _o8144, Priority = _o8143.TargetPriority})
    return _o8145 and _o8137(_o8145) or nil
  end
  local function _o8146(_o8147)
    return HypershotLibrary:IsEntityVisible(_o8140(_o8147))
  end
  return {FindTarget = function(_o8148)
    return _o8142(_o8148, _o8148.UseFOV and _o8148.FOVRadius or nil)
  end, FindAssistTarget = function(_o8149)
      return _o8142(_o8149, _o8149.AssistRadius)
    end, ValidateTarget = function(_o8150)
        local _o8151 = _o8140(_o8150)
        return _o8151 ~= nil and HypershotLibrary:GetEntityRoot(_o8151) ~= nil and HypershotLibrary:IsEntityAlive(_o8151)
      end, GetRootPart = function(_o8152)
          return HypershotLibrary:GetEntityRoot(_o8140(_o8152))
        end, CheckVisibility = _o8146, CheckWallVisibility = _o8146, IsTeammate = function(_o8153)
            return HypershotLibrary:IsEntityTeammate(_o8140(_o8153))
          end, GetTriggerTarget = function()
              local _o8154 = AimbotLibrary.GetCrosshairPart()
              local _o8155 = _o8154 and HypershotLibrary:GetEntityFromPart(_o8154)
              return _o8155 and {Character = _o8155, Part = _o8154, Hitbox = AimbotLibrary.GetLimbGroup(_o8154)} or nil
            end, ValidateTriggerTarget = function(_o8156)
                return HypershotLibrary:IsEntityAlive(_o8156.Character)
              end, TriggerFire = function()
                  return HypershotLibrary:FireCurrentGun()
                end, FlickFire = function()
                    HypershotLibrary:FireCurrentGun()
                  end, CalculatePrediction = function(_o8157, _o8158, _o8159)
                      if not _o8157 or not _o8158 or not _o8159 or _o8159 <= 0 then
                        return nil
                      end
                      local _o8160 = (_o8158.Position - Utility:GetCamera().CFrame.Position).Magnitude
                      return _o8158.Position + HypershotLibrary:GetEntityVelocity(_o8157) * (_o8160 / _o8159)
                    end, ApplyAim = function(_o8161, _o8162)
                        if typeof(_o8161) == "Instance" then
                          _o8161 = _o8161.Position
                        end
                        HypershotLibrary:AimCameraAt(_o8161, _o8162.Smoothing and 1 - _o8162.SmoothingValue or 1)
                      end, ApplyAssist = function(_o8163, _o8164)
                          HypershotLibrary:AimCameraAt(_o8163, math.clamp(_o8164.AssistStrength or 0.10000000000000001, 0, 1))
                        end}
end
_o8133["Games/Hypershot/Addons/ESPAddon.lua"] = function(...)
  return {GetPlayers = function()
    return HypershotLibrary:GetEntityModels()
  end, GetName = function(_o8165)
      return HypershotLibrary:GetEntityName(_o8165)
    end, ValidateTarget = function(_o8166)
        return HypershotLibrary:GetEntityRoot(_o8166) ~= nil and HypershotLibrary:IsEntityAlive(_o8166)
      end, GetRootPart = function(_o8167)
          return HypershotLibrary:GetEntityRoot(_o8167)
        end, GetHumanoid = function(_o8168)
            return HypershotLibrary:GetEntityHumanoid(_o8168) or HypershotLibrary:GetStandInHumanoid(_o8168)
          end, GetHeadPosition = function(_o8169)
              return HypershotLibrary:GetEntityHeadPosition(_o8169)
            end, GetDistance = function(_o8170, _o8171)
                local _o8172, _o8173 = HypershotLibrary:GetEntityRoot(_o8171), HypershotLibrary:GetLocalEntityRoot() or Utility:GetCamera()
                if not _o8172 or not _o8173 then
                  return 0
                end
                local _o8174 = _o8173:IsA("Camera") and _o8173.CFrame.Position or _o8173.Position
                return math.round((_o8172.Position - _o8174).Magnitude)
              end, GetHealth = function(_o8175)
                  local _o8176, _o8177 = HypershotLibrary:GetEntityHealth(_o8175)
                  return math.round(_o8176) .. "/" .. math.round(_o8177)
                end, GetHealthBar = function(_o8178)
                    local _o8179, _o8180 = HypershotLibrary:GetEntityHealth(_o8178)
                    return _o8180 > 0 and math.clamp(_o8179 / _o8180, 0, 1) or 0
                  end, IsTeammate = function(_o8181)
                      return HypershotLibrary:IsEntityTeammate(_o8181)
                    end, GetEntityColor = function(_o8182, _o8183)
                        if _o8183.UseTeamColors and HypershotLibrary:IsEntityTeammate(_o8182) then
                          return Color3.fromRGB(85, 255, 127)
                        end
                        return _o8183.DefaultESPColor or Color3.fromRGB(124, 233, 255)
                      end}
end
_o8133["Games/Hypershot/Features/Ability Automation.lua"] = function(...)
  local _o8184 = "Ability Automation"
  Sections[_o8184]:Toggle({Name = "Enable Auto Use Abilities", KeybindEnabled = true, Default = false, Callback = function(_o8185)
    if not _o8185 then
      Utility:KillMaidInstance("AutoUseAbilities")
      return
    end
    Maid.AutoUseAbilities = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Use_Abilities"].State do
        local _o8186 = NonomyLibrary:ReturnFeatures()
        for _o8187, _o8188 in pairs(_o8186["Auto_Use_Abilities"]:GetOptions()) do
          if _o8188 and HypershotLibrary:UseAbility(_o8187) then
            task.wait(_o8186["Ability_Use_Delay"]:GetValue())
          end
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o8184]:Slider({Name = "Ability Use Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.59999999999999998, Callback = function(_o8189)
  end}, "WriteHere")
  Sections[_o8184]:Dropdown({Name = "Auto Use Abilities", Search = true, Multi = true, Required = false, Options = HypershotLibrary:GetInstantAbilityNames(), Default = {}, Callback = function(_o8190)
  end}, "WriteHere")
end
_o8133["Games/Hypershot/Features/Auto Play.lua"] = function(...)
  local _o8191 = "Auto Play"
  Sections[_o8191]:Toggle({Name = "Enable Auto Spawn", KeybindEnabled = true, Default = false, Callback = function(_o8192)
    if not _o8192 then
      Utility:KillMaidInstance("AutoSpawn")
      return
    end
    Maid.AutoSpawn = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Spawn"].State do
        local _o8193 = NonomyLibrary:ReturnFeatures()
        HypershotLibrary:DismissEndScreen()
        if HypershotLibrary:CanSpawn() then
          task.wait(_o8193["Spawn_Delay"]:GetValue())
          HypershotLibrary:Spawn()
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o8191]:Slider({Name = "Spawn Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 2, Callback = function(_o8194)
  end}, "WriteHere")
  Sections[_o8191]:Divider()
  Sections[_o8191]:Toggle({Name = "Enable Auto Vote Map", KeybindEnabled = true, Default = false, Callback = function(_o8195)
    if not _o8195 then
      Utility:KillMaidInstance("AutoVoteMap")
      Utility:KillMaidInstance("AutoVoteMapEvent")
      return
    end
    Utility:KillMaidInstance("AutoVoteMapEvent")
    Maid.AutoVoteMap = task.spawn(function()
      local _o8196 = HypershotLibrary:WaitForClientRemote("ShowMapVote", 30)
      if not _o8196 then
        Utility:Notify(false, "Map voting isn't available in this server!")
        NonomyLibrary:ReturnFeatures()["Enable_Auto_Vote_Map"]:UpdateState(false, true)
        return
      end
      Maid.AutoVoteMapEvent = _o8196.OnClientEvent:Connect(function(_o8197)
        local _o8198 = NonomyLibrary:ReturnFeatures()
        local _o8199 = HypershotLibrary:PickMap(_o8197, _o8198["Preferred_Maps"]:GetOptions(), _o8198["Vote_Random_Map"].State)
        if _o8199 then
          task.wait(_o8198["Vote_Delay"]:GetValue())
          HypershotLibrary:FireRemote("PlayerVoted", _o8199)
        end
      end)
    end)
  end}, "WriteHere")
  Sections[_o8191]:CheckBox({Name = "Vote Random Map", Default = false, Callback = function(_o8200)
  end}, "WriteHere")
  Sections[_o8191]:Slider({Name = "Vote Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1.5, Callback = function(_o8201)
  end}, "WriteHere")
  Sections[_o8191]:Dropdown({Name = "Preferred Maps", Search = true, Multi = true, Required = false, Options = HypershotLibrary:GetMapNames(), Default = {}, Callback = function(_o8202)
  end}, "WriteHere")
end
_o8133["Games/Hypershot/Features/Case Opener.lua"] = function(...)
  local _o8203 = "Case Opener"
  Sections[_o8203]:Toggle({Name = "Enable Auto Open Cases", KeybindEnabled = true, Default = false, Callback = function(_o8204)
    if not _o8204 then
      Utility:KillMaidInstance("AutoOpenCases")
      Utility:KillMaidInstance("AutoOpenCasesPopups")
      return
    end
    Maid.AutoOpenCasesPopups = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Cases"].State do
        HypershotLibrary:ClaimRewardPopup()
        task.wait(0.25)
      end
    end)
    Maid.AutoOpenCases = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Cases"].State do
        local _o8205 = NonomyLibrary:ReturnFeatures()
        local _o8206 = _o8205["Open_Case_Types"]:GetOptions()
        local _o8207, _o8208, _o8209, _o8210, _o8211 = Utility:OptionSelected(_o8206) ~= false, _o8205["Open_In_Bulk"].State, _o8205["Case_Open_Delay"]:GetValue(), 0, 0
        if HypershotLibrary:CanOpenCases() then
          local _o8212 = HypershotLibrary:GetMaxOpenCount()
          for _o8213, _o8214 in ipairs(HypershotLibrary:GetOwnedCases()) do
            if not _o8207 or _o8206[_o8214.Name] then
              _o8210 = _o8210 + HypershotLibrary:OpenCase(_o8214.Name, _o8214.Key, _o8208 and _o8214.Count >= _o8212 and _o8212 or 1)
              task.wait(_o8209)
            end
          end
        end
        if _o8205["Open_Weapon_Chests"].State then
          for _o8215, _o8216 in ipairs(HypershotLibrary:GetOwnedChests()) do
            _o8211 = _o8211 + HypershotLibrary:OpenChests(_o8216.Name, _o8208 and _o8216.Count >= 4 and 4 or 1)
            task.wait(_o8209)
          end
        end
        if _o8210 > 0 and _o8205["Case_Notifications"].State then
          Utility:Notify(false, ("Opened %d case(s)!"):format(_o8210))
        end
        if _o8211 > 0 and _o8205["Case_Notifications"].State then
          Utility:Notify(false, ("Opened %d weapon chest(s)!"):format(_o8211))
        end
        task.wait(_o8205["Case_Open_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8203]:CheckBox({Name = "Open In Bulk", Default = true, Callback = function(_o8217)
  end}, "WriteHere")
  Sections[_o8203]:CheckBox({Name = "Open Weapon Chests", Default = true, Callback = function(_o8218)
  end}, "WriteHere")
  Sections[_o8203]:Slider({Name = "Case Open Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o8219)
  end}, "WriteHere")
  Sections[_o8203]:Slider({Name = "Case Open Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1.5, Callback = function(_o8220)
  end}, "WriteHere")
  Sections[_o8203]:Dropdown({Name = "Open Case Types", Search = true, Multi = true, Required = false, Options = HypershotLibrary:GetCaseNames(true), Default = {}, Callback = function(_o8221)
  end}, "WriteHere")
  Sections[_o8203]:Divider()
  Sections[_o8203]:Toggle({Name = "Enable Auto Buy Cases", KeybindEnabled = true, Default = false, Callback = function(_o8222)
    if not _o8222 then
      Utility:KillMaidInstance("AutoBuyCases")
      return
    end
    Maid.AutoBuyCases = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Cases"].State do
        local _o8223 = NonomyLibrary:ReturnFeatures()
        local _o8224, _o8225 = _o8223["Buy_Case_Type"]:GetSelected(), _o8223["Buy_Case_Quantity"]:GetValue()
        if _o8224 and HypershotLibrary:CanAffordCase(_o8224, _o8225, _o8223["Coin_Reserve"]:GetValue()) and HypershotLibrary:BuyCase(_o8224, _o8225) and _o8223["Case_Notifications"].State then
          Utility:Notify(false, ("Bought %d %s case(s)!"):format(_o8225, _o8224))
        end
        task.wait(_o8223["Case_Buy_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8203]:CheckBox({Name = "Case Notifications", Default = false, Callback = function(_o8226)
  end}, "WriteHere")
  Sections[_o8203]:Slider({Name = "Buy Case Quantity", DisplayMethod = "Round", Minimum = 1, Maximum = 25, Default = 1, Callback = function(_o8227)
  end}, "WriteHere")
  Sections[_o8203]:Slider({Name = "Coin Reserve", DisplayMethod = "Round", Minimum = 0, Maximum = 1000000, Default = 10000, Callback = function(_o8228)
  end}, "WriteHere")
  Sections[_o8203]:Slider({Name = "Case Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 1, Callback = function(_o8229)
  end}, "WriteHere")
  Sections[_o8203]:Dropdown({Name = "Buy Case Type", Search = false, Multi = false, Required = true, Options = HypershotLibrary:GetCaseNames(false), Default = 1, Callback = function(_o8230)
  end}, "WriteHere")
end
_o8133["Games/Hypershot/Features/Combat Enhancements.lua"] = function(...)
  local _o8231 = "Combat Enhancements"
  Sections[_o8231]:Toggle({Name = "Enable Auto Reload", KeybindEnabled = true, Default = false, Callback = function(_o8232)
    if not _o8232 then
      Utility:KillMaidInstance("AutoReload")
      return
    end
    Maid.AutoReload = task.spawn(function()
      local _o8233, _o8234 = false, -math.huge
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Reload"].State do
        local _o8235 = NonomyLibrary:ReturnFeatures()
        if HypershotLibrary:NeedsReload(_o8235["Reload_Below_Percent"]:GetValue()) and not HypershotLibrary:IsShooting(_o8235["Reload_Idle_Delay"]:GetValue()) and os.clock() - _o8234 >= 1 then
          local _o8236 = _o8235["Use_Auto_Reload_Ability"].State
          local _o8237 = _o8236 and HypershotLibrary:GetAbilityIndex("Auto Reload")
          local _o8238 = _o8237 and HypershotLibrary:UseAbility("Auto Reload")
          if _o8238 then
            _o8234 = os.clock()
          else
            _o8238 = _o8235["Use_Normal_Reload"].State and HypershotLibrary:ReloadCurrentGun()
          end
          if _o8236 and not _o8237 and not _o8238 and not _o8233 then
            _o8233 = true
            Utility:Notify(false, "Equip the Auto Reload ability for instant refills!")
          end
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o8231]:CheckBox({Name = "Use Auto Reload Ability", Default = true, Callback = function(_o8239)
  end}, "WriteHere")
  Sections[_o8231]:CheckBox({Name = "Use Normal Reload", Default = true, Callback = function(_o8240)
  end}, "WriteHere")
  Sections[_o8231]:Slider({Name = "Reload Below Percent", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 20, Callback = function(_o8241)
  end}, "WriteHere")
  Sections[_o8231]:Slider({Name = "Reload Idle Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o8242)
  end}, "WriteHere")
  Sections[_o8231]:Divider()
  Sections[_o8231]:Toggle({Name = "Enable No Recoil", KeybindEnabled = true, Default = false, Callback = function(_o8243)
    if not _o8243 then
      Utility:KillMaidInstance("NoRecoil")
      Utility:KillMaidInstance("NoRecoilRestore")
      return
    end
    local _o8244 = setmetatable({}, {__mode = "k"})
    Utility:KillMaidInstance("NoRecoilRestore")
    Maid.NoRecoilRestore = function()
      HypershotLibrary:RestoreWeaponStats(_o8244)
    end
    Maid.NoRecoil = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_No_Recoil"].State do
        HypershotLibrary:SetWeaponStats({"MinCamRecoil", "MaxCamRecoil", "MinRotRecoil", "MaxRotRecoil", "MinTransRecoil", "MaxTransRecoil"}, _o8244)
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o8231]:Toggle({Name = "Enable No Spread", KeybindEnabled = true, Default = false, Callback = function(_o8245)
    if not _o8245 then
      Utility:KillMaidInstance("NoSpread")
      Utility:KillMaidInstance("NoSpreadRestore")
      return
    end
    local _o8246 = setmetatable({}, {__mode = "k"})
    Utility:KillMaidInstance("NoSpreadRestore")
    Maid.NoSpreadRestore = function()
      HypershotLibrary:RestoreWeaponStats(_o8246)
    end
    Maid.NoSpread = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_No_Spread"].State do
        HypershotLibrary:SetWeaponStats({"Spread", "BaseSpread"}, _o8246)
        task.wait()
      end
    end)
  end}, "WriteHere")
end
_o8133["Games/Hypershot/Features/Reward Claims.lua"] = function(...)
  local _o8247 = "Reward Claims"
  Sections[_o8247]:Toggle({Name = "Enable Auto Claim Rewards", KeybindEnabled = true, Default = false, Callback = function(_o8248)
    if not _o8248 then
      Utility:KillMaidInstance("AutoClaimRewards")
      Utility:KillMaidInstance("AutoClaimRewardsPopups")
      return
    end
    Maid.AutoClaimRewardsPopups = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Claim_Rewards"].State do
        HypershotLibrary:ClaimRewardPopup()
        task.wait(0.25)
      end
    end)
    Maid.AutoClaimRewards = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Claim_Rewards"].State do
        local _o8249 = NonomyLibrary:ReturnFeatures()
        local _o8250, _o8251 = _o8249["Claim_Delay"]:GetValue(), {}
        if _o8249["Claim_Daily_Reward"].State and HypershotLibrary:ClaimDailyReward() then
          table.insert(_o8251, "the daily reward")
          task.wait(_o8250)
        end
        if _o8249["Claim_Playtime_Rewards"].State and HypershotLibrary:ClaimPlaytimeRewards(_o8250) > 0 then
          table.insert(_o8251, "playtime rewards")
        end
        if _o8249["Claim_Weekly_Bonus"].State and HypershotLibrary:ClaimWeeklyBonus() then
          table.insert(_o8251, "the weekly quest bonus")
          task.wait(_o8250)
        end
        if _o8249["Claim_Starter_Quests"].State and HypershotLibrary:ClaimStarterQuests(_o8250) > 0 then
          table.insert(_o8251, "starter quest rewards")
        end
        if _o8249["Claim_Battlepass_Tiers"].State and HypershotLibrary:ClaimBattlepass() then
          table.insert(_o8251, "battlepass rewards")
          task.wait(_o8250)
        end
        if _o8249["Spin_Free_Wheel_Spins"].State and HypershotLibrary:SpinFreeWheel() then
          table.insert(_o8251, "a free wheel spin")
          task.wait(_o8250)
        end
        if #_o8251 > 0 and _o8249["Reward_Notifications"].State then
          Utility:Notify(false, ("Claimed %s!"):format(table.concat(_o8251, ", ")))
        end
        task.wait(_o8249["Reward_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8247]:CheckBox({Name = "Claim Daily Reward", Default = true, Callback = function(_o8252)
  end}, "WriteHere")
  Sections[_o8247]:CheckBox({Name = "Claim Playtime Rewards", Default = true, Callback = function(_o8253)
  end}, "WriteHere")
  Sections[_o8247]:CheckBox({Name = "Claim Weekly Bonus", Default = true, Callback = function(_o8254)
  end}, "WriteHere")
  Sections[_o8247]:CheckBox({Name = "Claim Starter Quests", Default = true, Callback = function(_o8255)
  end}, "WriteHere")
  Sections[_o8247]:CheckBox({Name = "Claim Battlepass Tiers", Default = true, Callback = function(_o8256)
  end}, "WriteHere")
  Sections[_o8247]:CheckBox({Name = "Spin Free Wheel Spins", Default = false, Callback = function(_o8257)
  end}, "WriteHere")
  Sections[_o8247]:CheckBox({Name = "Reward Notifications", Default = true, Callback = function(_o8258)
  end}, "WriteHere")
  Sections[_o8247]:Slider({Name = "Reward Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 300, Default = 5, Callback = function(_o8259)
  end}, "WriteHere")
  Sections[_o8247]:Slider({Name = "Claim Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o8260)
  end}, "WriteHere")
end
_o8133["Games/Hypershot/Features/Silent Aim.lua"] = function(...)
  local _o8261 = "Silent Aim"
  Sections[_o8261]:Toggle({Name = "Enable Silent Aim", KeybindEnabled = true, Default = false, Callback = function(_o8262)
    if not _o8262 then
      Utility:KillMaidInstance("SilentAim")
      Utility:KillMaidInstance("SilentAimHook")
      Utility:KillMaidInstance("SilentAimFieldCircle")
      Utility:KillMaidInstance("SilentAimString")
      return
    end
    local _o8263 = HypershotLibrary:GetShotClient()
    if typeof(_o8263) ~= "table" or typeof(_o8263.AimDirection) ~= "function" then
      Utility:Notify(false, "The game's shot handler hasn't loaded yet!")
      NonomyLibrary:ReturnFeatures()["Enable_Silent_Aim"]:UpdateState(false, true)
      return
    end
    Utility:KillMaidInstance("SilentAimHook")
    Utility:KillMaidInstance("SilentAimFieldCircle")
    local _o8264, _o8265, _o8266, _o8267, _o8268, _o8269, _o8270, _o8271, _o8272, _o8273 = true, -math.huge, nil, nil, -math.huge, nil, nil, rawget(_o8263, "AimDirection"), _o8263.AimDirection, nil
    Maid.SilentAimHook = function()
      if rawget(_o8263, "AimDirection") == _o8273 then
        _o8263.AimDirection = _o8271
      end
    end
    _o8273 = function(_o8274, _o8275, ...)
      if os.clock() - _o8265 >= 0.050000000000000003 then
        _o8265 = os.clock()
        _o8264 = math.random(1, 100) <= NonomyLibrary:ReturnFeatures()["Silent_Hit_Chance"]:GetValue()
      end
      local _o8276 = NonomyLibrary:ReturnFeatures()["Enable_Silent_Aim"].State and _o8264 and _o8267 and _o8267.Parent and HypershotLibrary:GetSilentAimDirection(_o8275, _o8267.Position)
      if _o8276 then
        return _o8276
      end
      return _o8272(_o8274, _o8275, ...)
    end
    Maid.SilentAimString = AimbotLibrary.CreateString()
    Maid.SilentAimFieldCircle = ScreenLibrary.FOV.Create({Id = "HypershotSilentAim", Radius = NonomyLibrary:ReturnFeatures()["Silent_Field_Radius"]:GetValue(), Visible = false, FollowMouse = not Utility:IsMobileDevice(), ZIndex = 10})
    Maid.SilentAim = Services.RunService.RenderStepped:Connect(function()
      local _o8277, _o8278 = NonomyLibrary:ReturnFeatures(), AimbotLibrary.GetAimOriginViewport()
      local _o8279, _o8280, _o8281 = _o8277["Silent_Use_Field_Circle"].State, _o8277["Silent_Field_Radius"]:GetValue(), os.clock()
      if _o8279 ~= _o8269 or _o8280 ~= _o8270 then
        _o8269 = _o8279
        _o8270 = _o8280
        Maid.SilentAimFieldCircle.Edit({Visible = _o8279, Radius = _o8280})
      end
      if _o8281 - _o8268 >= 0.050000000000000003 then
        _o8268 = _o8281
        _o8266 = HypershotLibrary:FindTarget({MousePosition = _o8278, TeamCheck = _o8277["Silent_Team_Check"].State, WallCheck = _o8277["Silent_Wall_Check"].State, MaxDistance = _o8277["Silent_Max_Distance"]:GetValue(), FieldRadius = _o8279 and _o8280 or nil, Priority = _o8277["Silent_Target_Priority"]:GetSelected()})
      end
      _o8267 = _o8266 and AimbotLibrary.GetClosestPartToMouse(_o8266, _o8278, Utility:GetCamera(), _o8277["Silent_Limb_Choice"]:GetOptions()) or nil
      AimbotLibrary.RenderTargetLine(Maid.SilentAimString, _o8267 and _o8277["Silent_Target_Line"].State and _o8267.Position or nil)
    end)
    _o8263.AimDirection = _o8273
  end}, "WriteHere")
  Sections[_o8261]:CheckBox({Name = "Team Check", Default = true, Callback = function(_o8282)
  end}, "Silent_Team_Check")
  Sections[_o8261]:CheckBox({Name = "Wall Check", Default = false, Callback = function(_o8283)
  end}, "Silent_Wall_Check")
  Sections[_o8261]:Slider({Name = "Hit Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 100, Callback = function(_o8284)
  end}, "Silent_Hit_Chance")
  Sections[_o8261]:Slider({Name = "Max Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 2000, Default = 1000, Callback = function(_o8285)
  end}, "Silent_Max_Distance")
  Sections[_o8261]:Dropdown({Name = "Target Priority", Search = false, Multi = false, Required = true, Options = {"Crosshair", "Distance", "Health"}, Default = 1, Callback = function(_o8286)
  end}, "Silent_Target_Priority")
  Sections[_o8261]:Dropdown({Name = "Limb Choice", Search = false, Multi = true, Required = true, Options = {"Head", "Torso", "Arm", "Leg"}, Default = {"Head"}, Callback = function(_o8287)
  end}, "Silent_Limb_Choice")
  Sections[_o8261]:Divider()
  Sections[_o8261]:Button({Name = "Customize Field Circle", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Silent_Customize_Field_Circle")
  Sections[_o8261]:CheckBox({Name = "Use Field Circle", Default = false, Callback = function(_o8288)
  end}, "Silent_Use_Field_Circle")
  Sections[_o8261]:Slider({Name = "Field Radius", DisplayMethod = "Round", Minimum = 1, Maximum = 1500, Default = 150, Callback = function(_o8289)
  end}, "Silent_Field_Radius")
  Sections[_o8261]:Divider()
  Sections[_o8261]:Button({Name = "Customize Target Line", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Silent_Customize_Target_Line")
  Sections[_o8261]:CheckBox({Name = "Target Line", Default = false, Callback = function(_o8290)
  end}, "Silent_Target_Line")
end
_o8133["Games/Hypershot/Library/HypershotLibrary.lua"] = function(...)
  local _o8291, _o8292, _o8293, _o8294, _o8295 = {}, {}, {Models = nil, Built = -math.huge}, RaycastParams.new(), nil
  _o8294.FilterType = Enum.RaycastFilterType.Include
  local function _o8296(_o8297, ...)
    local _o8298 = _o8297
    for _o8299, _o8300 in ipairs({...}) do
      if not _o8298 then
        return nil
      end
      _o8298 = _o8298:FindFirstChild(_o8300)
    end
    return _o8298
  end
  local function _o8301(_o8302)
    if not _o8302 or not _o8302:IsA("ModuleScript") then
      return nil
    end
    local _o8303, _o8304 = pcall(require, _o8302)
    return _o8303 and _o8304 or nil
  end
  local function _o8305(...)
    local _o8306 = table.concat({...}, "/")
    if _o8292[_o8306] ~= nil then
      return _o8292[_o8306] or nil
    end
    local _o8307 = _o8301(_o8296(Services.ReplicatedStorage, ...))
    _o8292[_o8306] = _o8307 or false
    return _o8307
  end
  local function _o8308(_o8309)
    return _o8296(Services.ReplicatedStorage, "Network", "Remotes", _o8309)
  end
  local function _o8310()
    return Services.Players.LocalPlayer:FindFirstChild("PlayerGui")
  end
  local function _o8311(_o8312)
    local _o8313 = _o8312.Unit
    return Vector2.new((math.atan2(_o8313.X, _o8313.Z) + math.pi) % (math.pi * 2), math.asin(math.clamp(_o8313.Y, -1, 1)))
  end
  local function _o8314(_o8315, ...)
    local _o8316, _o8317 = table.pack(...), nil
    task.spawn(function()
      pcall(setthreadidentity, 2)
      _o8317 = table.pack(pcall(_o8315, table.unpack(_o8316, 1, _o8316.n)))
    end)
    while not _o8317 do
      task.wait()
    end
    return table.unpack(_o8317, 1, _o8317.n)
  end
  function _o8291.FireRemote(_o8318, _o8319, ...)
    local _o8320 = _o8308(_o8319)
    if not _o8320 or not _o8320:IsA("RemoteEvent") then
      return false
    end
    return (pcall(_o8320.FireServer, _o8320, ...))
  end
  function _o8291.InvokeRemote(_o8321, _o8322, ...)
    local _o8323 = _o8308(_o8322)
    if not _o8323 or not _o8323:IsA("RemoteFunction") then
      return nil
    end
    local _o8324 = table.pack(pcall(_o8323.InvokeServer, _o8323, ...))
    if not _o8324[1] then
      return nil
    end
    return table.unpack(_o8324, 2, _o8324.n)
  end
  function _o8291.WaitForClientRemote(_o8325, _o8326, _o8327)
    local _o8328 = _o8296(Services.ReplicatedStorage, "Network", "ClientRemotes")
    local _o8329 = _o8328 and _o8328:WaitForChild(_o8326, _o8327)
    if not _o8329 or not _o8329:IsA("RemoteEvent") then
      return nil
    end
    return _o8329
  end
  function _o8291.IsAlive(_o8330)
    return _o8330:IsEntityAlive(_o8296(Services.Workspace, "Entities", Services.Players.LocalPlayer.Name))
  end
  function _o8291.IsDuelServer(_o8331)
    local _o8332 = Services.ReplicatedStorage:FindFirstChild("GameInfo")
    return _o8332 ~= nil and _o8332:GetAttribute("IsDuelServer") == true
  end
  function _o8291.GetEntityClient(_o8333)
    return _o8305("Entity", "EntityClient")
  end
  function _o8291.GetEntityRoot(_o8334, _o8335)
    return typeof(_o8335) == "Instance" and _o8335:FindFirstChild("HumanoidRootPart") or nil
  end
  function _o8291.GetEntityHumanoid(_o8336, _o8337)
    return typeof(_o8337) == "Instance" and _o8337:FindFirstChildOfClass("Humanoid") or nil
  end
  function _o8291.GetLocalEntityRoot(_o8338)
    local _o8339 = _o8296(Services.Workspace, "Entities", Services.Players.LocalPlayer.Name)
    return _o8338:IsEntityAlive(_o8339) and _o8338:GetEntityRoot(_o8339) or nil
  end
  function _o8291.ResolveCharacterRead(_o8340, _o8341, _o8342)
    if _o8342 ~= "Character" or not checkcaller() or typeof(_o8341) ~= "Instance" or not _o8341:IsA("Player") or _o8341 == Services.Players.LocalPlayer then
      return false
    end
    local _o8343 = _o8296(Services.Workspace, "Entities", _o8341.Name)
    if _o8343 then
      return true, _o8343
    end
    return false
  end
  function _o8291.IsEntityAlive(_o8344, _o8345)
    return typeof(_o8345) == "Instance" and _o8345.Parent ~= nil and not _o8345:GetAttribute("LobbyCharacter") and _o8345:GetAttribute("Alive") == true and _o8345:FindFirstChild("HumanoidRootPart") ~= nil
  end
  function _o8291.IsEntityTeammate(_o8346, _o8347)
    if typeof(_o8347) ~= "Instance" then
      return false
    end
    local _o8348 = Services.Players.LocalPlayer
    if not _o8347:GetAttribute("EntityId") and _o8347:GetAttribute("OwnerUserId") == _o8348.UserId then
      return true
    end
    local _o8349 = _o8347:GetAttribute("Team")
    return _o8349 ~= nil and _o8349 ~= -1 and _o8349 == _o8348:GetAttribute("Team")
  end
  function _o8291.GetEntityModels(_o8350)
    local _o8351 = os.clock()
    if _o8293.Models and _o8351 - _o8293.Built < 0.01 then
      return _o8293.Models
    end
    local _o8352, _o8353 = {}, Services.Players.LocalPlayer.Name
    for _o8354, _o8355 in ipairs({Services.Workspace:FindFirstChild("Entities"), Services.Workspace:FindFirstChild("Mobs")}) do
      for _o8356, _o8357 in ipairs(_o8355:GetChildren()) do
        if _o8357.Name ~= _o8353 and _o8357:IsA("Model") and _o8350:IsEntityAlive(_o8357) then
          table.insert(_o8352, _o8357)
        end
      end
    end
    _o8293.Models = _o8352
    _o8293.Built = _o8351
    return _o8352
  end
  function _o8291.GetEntityHealth(_o8358, _o8359)
    local _o8360 = _o8358:GetEntityHumanoid(_o8359)
    local _o8361, _o8362 = tonumber(_o8359:GetAttribute("Health")) or _o8360 and _o8360.Health or 0, tonumber(_o8359:GetAttribute("MaxHealth")) or _o8360 and _o8360.MaxHealth or 100
    return _o8361, _o8362
  end
  function _o8291.GetStandInHumanoid(_o8363, _o8364)
    local _o8365, _o8366 = _o8363:GetEntityHealth(_o8364)
    return {RigType = Enum.HumanoidRigType.R15, HipHeight = 2, Health = _o8365, MaxHealth = _o8366}
  end
  function _o8291.GetEntityHeadPosition(_o8367, _o8368)
    local _o8369, _o8370 = typeof(_o8368) == "Instance" and _o8368:FindFirstChild("Head"), _o8367:GetEntityRoot(_o8368)
    if _o8369 and _o8369:IsA("BasePart") then
      return _o8369.Position
    end
    return _o8370 and _o8370.Position + Vector3.new(0, 2, 0) or nil
  end
  function _o8291.GetEntityName(_o8371, _o8372)
    if typeof(_o8372) ~= "Instance" then
      return "Unknown"
    end
    local _o8373 = _o8372:GetAttribute("Bot") and _o8372.Name:match("^(.+)__Bot$")
    return _o8373 and _o8373 .. " [Bot]" or _o8372.Name
  end
  function _o8291.GetEntityVelocity(_o8374, _o8375)
    local _o8376 = _o8374:GetEntityClient()
    if _o8376 then
      local _o8377, _o8378 = _o8314(_o8376.GetVelocity, _o8376, _o8375)
      if _o8377 and typeof(_o8378) == "Vector3" then
        return _o8378
      end
    end
    local _o8379 = _o8374:GetEntityRoot(_o8375)
    return _o8379 and _o8379.AssemblyLinearVelocity or Vector3.zero
  end
  function _o8291.IsEntityVisible(_o8380, _o8381)
    if typeof(_o8381) ~= "Instance" then
      return false
    end
    local _o8382, _o8383 = Services.Workspace.CurrentCamera, Services.Players.LocalPlayer
    local _o8384 = _o8296(Services.Workspace, "Maps", "Map" .. tostring(_o8383:GetAttribute("DuelID") or _o8383:GetAttribute("SpectatorDuelID") or ""))
    if not _o8382 then
      return false
    end
    if not _o8384 then
      return true
    end
    local _o8385 = _o8382.CFrame.Position
    if _o8295 ~= _o8384 then
      _o8295 = _o8384
      _o8294.FilterDescendantsInstances = {_o8384}
    end
    for _o8386, _o8387 in ipairs({"Head", "UpperTorso", "HumanoidRootPart"}) do
      local _o8388 = _o8381:FindFirstChild(_o8387)
      if _o8388 and not Services.Workspace:Raycast(_o8385, _o8388.Position - _o8385, _o8294) then
        return true
      end
    end
    return false
  end
  function _o8291.AimCameraAt(_o8389, _o8390, _o8391)
    local _o8392, _o8393 = _o8301(_o8296(_o8310(), "FirstPersonGUI", "ActionHandler")), Services.Workspace.CurrentCamera
    if not _o8392 or not _o8393 or typeof(_o8392.UpdateCamRot) ~= "function" or not _o8389:GetLocalEntityRoot() then
      return false
    end
    local _o8394, _o8395 = _o8314(_o8392.IsLocalPlayer, _o8392)
    local _o8396, _o8397 = _o8314(_o8392.GetCamRot, _o8392)
    if not _o8394 or not _o8395 or not _o8396 or typeof(_o8397) ~= "Vector2" then
      return false
    end
    local _o8398, _o8399 = _o8311(_o8393.CFrame.LookVector), _o8311(_o8390 - _o8393.CFrame.Position)
    local _o8400 = (_o8398.X - _o8397.X + math.pi) % (math.pi * 2) - math.pi
    local _o8401, _o8402 = (_o8399.X - _o8400 - _o8397.X + math.pi) % (math.pi * 2) - math.pi, _o8399.Y - (_o8398.Y - _o8397.Y) - _o8397.Y
    local _o8403 = Vector2.new((_o8397.X + _o8401 * _o8391) % (math.pi * 2), math.clamp(_o8397.Y + _o8402 * _o8391, -math.rad(89), math.rad(89)))
    return (_o8314(_o8392.UpdateCamRot, _o8392, _o8403, 0, 0))
  end
  function _o8291.FindTarget(_o8404, _o8405)
    local _o8406, _o8407, _o8408 = Services.Workspace.CurrentCamera, nil, math.huge
    if not _o8406 then
      return nil
    end
    for _o8409, _o8410 in ipairs(_o8404:GetEntityModels()) do
      local _o8411 = _o8404:GetEntityRoot(_o8410)
      if _o8411 then
        local _o8412, _o8413 = _o8406:WorldToViewportPoint(_o8411.Position)
        local _o8414, _o8415 = (_o8405.MousePosition - Vector2.new(_o8412.X, _o8412.Y)).Magnitude, (_o8411.Position - _o8406.CFrame.Position).Magnitude
        if _o8413 and (not _o8405.MaxDistance or _o8415 <= _o8405.MaxDistance) and (not _o8405.MinDistance or _o8415 >= _o8405.MinDistance) and (not _o8405.FieldRadius or _o8414 <= _o8405.FieldRadius) and not (_o8405.TeamCheck and _o8404:IsEntityTeammate(_o8410)) and (not _o8405.WallCheck or _o8404:IsEntityVisible(_o8410)) then
          local _o8416 = _o8405.Priority == "Distance" and _o8415 or _o8405.Priority == "Health" and (_o8404:GetEntityHealth(_o8410)) or _o8414
          if _o8416 < _o8408 then
            _o8408 = _o8416
            _o8407 = _o8410
          end
        end
      end
    end
    return _o8407
  end
  function _o8291.GetEntityFromPart(_o8417, _o8418)
    for _o8419, _o8420 in ipairs(_o8417:GetEntityModels()) do
      if _o8418:IsDescendantOf(_o8420) then
        return _o8420
      end
    end
    return nil
  end
  function _o8291.GetShotClient(_o8421)
    return _o8305("Entity", "ShotClient")
  end
  function _o8291.GetSilentAimDirection(_o8422, _o8423, _o8424)
    local _o8425 = Services.Workspace.CurrentCamera
    if typeof(_o8423) ~= "Vector3" or typeof(_o8424) ~= "Vector3" or not _o8425 or (_o8424 - _o8423).Magnitude < 1 then
      return nil
    end
    local _o8426 = (_o8424 - _o8423).Unit
    if _o8426:Dot(_o8425.CFrame.LookVector) < 0.5 then
      return nil
    end
    return _o8426
  end
  function _o8291.GetControllerShared(_o8427)
    local _o8428 = _o8301(_o8296(_o8310(), "ControllerGUI", "NewMainLocal", "Shared"))
    if not _o8428 or not _o8428.Tools or not _o8428.CurrTool then
      return nil
    end
    return _o8428
  end
  function _o8291.GetController(_o8429)
    if not _o8429:GetControllerShared() then
      return nil
    end
    return _o8301(_o8296(_o8310(), "ControllerGUI", "NewMainLocal", "Controller"))
  end
  function _o8291.GetMenuModule(_o8430, _o8431)
    if not Services.Players.LocalPlayer:GetAttribute("MenuLoaded") then
      return nil
    end
    return _o8301(_o8296(_o8310(), "MenuUI", "MenuLocal", _o8431))
  end
  function _o8291.GetCoreData(_o8432)
    local _o8433 = _o8432:GetMenuModule("Shared")
    if _o8433 and _o8433.CoreData then
      return _o8433.CoreData
    end
    local _o8434 = _o8432:GetControllerShared()
    return _o8434 and _o8434.MenuCoreData
  end
  function _o8291.GetCurrentGun(_o8435)
    local _o8436 = _o8435:GetControllerShared()
    local _o8437 = _o8436 and _o8436.CurrTool
    if typeof(_o8437) ~= "table" or _o8437.IsMelee or typeof(_o8437.Ammo) ~= "number" or typeof(_o8437.WeaponFullClipAmmo) ~= "number" then
      return nil
    end
    return _o8437
  end
  function _o8291.IsBusy(_o8438)
    local _o8439 = _o8438:GetControllerShared()
    return not _o8439 or _o8439.Dead or _o8439.Reloading or _o8439.Swapping or _o8439.UsingAbility or _o8439.Disabled or _o8439.Dancing
  end
  function _o8291.IsShooting(_o8440, _o8441)
    local _o8442 = _o8440:GetControllerShared()
    if not _o8442 then
      return false
    end
    return _o8442.MouseDown == true or _o8442.Firing == true or tick() < (tonumber(_o8442.LastUsedGun) or 0) + _o8441
  end
  function _o8291.NeedsReload(_o8443, _o8444)
    local _o8445 = _o8443:GetCurrentGun()
    if not _o8445 or _o8445.Ammo >= _o8445.WeaponFullClipAmmo then
      return false
    end
    return _o8445.Ammo <= _o8445.WeaponFullClipAmmo * _o8444 / 100
  end
  function _o8291.ReloadCurrentGun(_o8446)
    local _o8447, _o8448 = _o8446:GetCurrentGun(), _o8446:GetController()
    if not _o8447 or not _o8448 or typeof(_o8448.Reload) ~= "function" or typeof(_o8447.FillAmmo) ~= "number" or _o8447.FillAmmo <= 0 then
      return false
    end
    if not _o8446:IsAlive() or _o8446:IsBusy() then
      return false
    end
    task.spawn(_o8314, _o8448.Reload, _o8448)
    return true
  end
  function _o8291.FireCurrentGun(_o8449)
    local _o8450, _o8451 = _o8449:GetControllerShared(), _o8449:GetController()
    if not _o8449:GetCurrentGun() or not _o8451 or not _o8449:IsAlive() or _o8449:IsBusy() or _o8450.Firing then
      return false
    end
    if not _o8450.MouseDown then
      _o8450.MouseDown = true
      task.delay(0, function()
        _o8450.MouseDown = false
      end)
    end
    task.spawn(_o8314, _o8451.LeftClick, _o8451)
    return true
  end
  function _o8291.GetInstantAbilityNames(_o8452)
    local _o8453, _o8454 = _o8296(Services.ReplicatedStorage, "Abilities", "Modules"), {}
    if not _o8453 then
      return _o8454
    end
    for _o8455, _o8456 in ipairs(_o8453:GetChildren()) do
      local _o8457 = _o8456:IsA("ModuleScript") and _o8305("Abilities", "Modules", _o8456.Name)
      if _o8457 and (_o8457.Instant or _o8457.CastOnEquip) then
        table.insert(_o8454, _o8456.Name)
      end
    end
    table.sort(_o8454)
    return _o8454
  end
  function _o8291.GetAbilityIndex(_o8458, _o8459)
    local _o8460 = _o8458:GetControllerShared()
    local _o8461 = _o8460 and _o8460.SpawnData and _o8460.SpawnData.Abilities
    if typeof(_o8461) ~= "table" then
      return nil
    end
    for _o8462, _o8463 in ipairs(_o8461) do
      if _o8463 == _o8459 then
        return _o8462
      end
    end
    return nil
  end
  function _o8291.UseAbility(_o8464, _o8465)
    local _o8466, _o8467, _o8468, _o8469, _o8470 = _o8464:GetAbilityIndex(_o8465), _o8464:GetController(), _o8305("Abilities", "Modules", _o8465), _o8305("Entity", "AbilitySim", "Charges"), _o8305("Entity", "AbilityClient")
    if not _o8466 or not _o8467 or not _o8468 or not (_o8468.Instant or _o8468.CastOnEquip) or not _o8469 or not _o8470 or typeof(getupvalues) ~= "function" then
      return false
    end
    if not _o8464:IsAlive() or _o8464:IsBusy() then
      return false
    end
    local _o8471, _o8472, _o8473 = nil, pcall(getupvalues, _o8467.Ability)
    for _o8474, _o8475 in pairs(_o8472 and _o8473 or {}) do
      if typeof(_o8475) == "table" then
        for _o8476, _o8477 in pairs(_o8475) do
          if not _o8471 and typeof(_o8477) == "table" and _o8477.Name == _o8465 and typeof(_o8477.Charges) == "table" then
            _o8471 = _o8477
          end
        end
      end
    end
    if not _o8471 or tick() < (tonumber(_o8471.NextChargeUseTime) or 0) then
      return false
    end
    local _o8478, _o8479 = _o8314(_o8470.GetTick, _o8470)
    local _o8480, _o8481 = _o8314(_o8469.Available, _o8471.Charges, _o8479)
    if not _o8478 or not _o8480 or (tonumber(_o8481) or 0) <= 0 then
      return false
    end
    return (_o8314(_o8467.Ability, _o8467, _o8466))
  end
  function _o8291.SetWeaponStats(_o8482, _o8483, _o8484)
    local _o8485 = _o8482:GetControllerShared()
    if not _o8485 then
      return 0
    end
    local _o8486 = 0
    for _o8487, _o8488 in pairs(_o8485.Tools) do
      local _o8489 = typeof(_o8488) == "table" and _o8488.WSettings
      if typeof(_o8489) == "table" then
        for _o8490, _o8491 in ipairs(_o8483) do
          local _o8492 = _o8489[_o8491]
          if _o8492 ~= nil then
            _o8484[_o8489] = _o8484[_o8489] or {}
            if _o8484[_o8489][_o8491] == nil then
              _o8484[_o8489][_o8491] = _o8492
            end
            local _o8493 = typeof(_o8492) == "Vector3" and Vector3.zero or typeof(_o8492) == "number" and 0 or _o8492
            if _o8492 ~= _o8493 then
              _o8489[_o8491] = _o8493
              _o8486 = _o8486 + 1
            end
          end
        end
      end
    end
    return _o8486
  end
  function _o8291.RestoreWeaponStats(_o8494, _o8495)
    for _o8496, _o8497 in pairs(_o8495) do
      for _o8498, _o8499 in pairs(_o8497) do
        _o8496[_o8498] = _o8499
      end
    end
    table.clear(_o8495)
  end
  function _o8291.GetCaseNames(_o8500, _o8501)
    local _o8502, _o8503, _o8504 = _o8296(Services.ReplicatedStorage, "Modules", "SkinModules", "CaseModules"), {}, {}
    if not _o8502 then
      return _o8504
    end
    for _o8505, _o8506 in ipairs(_o8502:GetChildren()) do
      local _o8507 = _o8506:IsA("ModuleScript") and _o8305("Modules", "SkinModules", "CaseModules", _o8506.Name)
      if _o8507 and (_o8501 or not _o8507.Limited) then
        table.insert(_o8503, {Name = _o8506.Name, Price = _o8507.Price or math.huge})
      end
    end
    table.sort(_o8503, function(_o8508, _o8509)
      return _o8508.Price < _o8509.Price
    end)
    for _o8510, _o8511 in ipairs(_o8503) do
      table.insert(_o8504, _o8511.Name)
    end
    return _o8504
  end
  function _o8291.GetMaxOpenCount(_o8512)
    local _o8513 = _o8305("Modules", "SkinModules", "CasesShared")
    return _o8513 and _o8513.MAX_OPEN_COUNT or 1
  end
  function _o8291.CanAffordCase(_o8514, _o8515, _o8516, _o8517)
    local _o8518, _o8519 = _o8305("Modules", "SkinModules", "CaseModules", _o8515), _o8514:GetCoreData()
    if not _o8518 or not _o8518.Price then
      return false
    end
    return (_o8519 and tonumber(_o8519.Coins) or 0) - _o8518.Price * _o8516 >= _o8517
  end
  function _o8291.BuyCase(_o8520, _o8521, _o8522)
    local _o8523, _o8524, _o8525 = _o8520:InvokeRemote("BuyCase", _o8521, _o8522)
    if not _o8523 then
      return false
    end
    local _o8526 = _o8520:GetCoreData()
    if _o8526 then
      _o8526.Coins = _o8524 or _o8526.Coins
      _o8526.Cases = _o8525 or _o8526.Cases
    end
    return true
  end
  function _o8291.GetOwnedCases(_o8527)
    local _o8528, _o8529 = _o8527:GetCoreData(), {}
    if not _o8528 or typeof(_o8528.Cases) ~= "table" then
      return _o8529
    end
    for _o8530, _o8531 in pairs(_o8528.Cases) do
      if typeof(_o8531) == "table" then
        for _o8532, _o8533 in pairs(_o8531) do
          if typeof(_o8533) == "number" and _o8533 > 0 then
            table.insert(_o8529, {Name = _o8530, Key = _o8532, Count = _o8533})
          end
        end
      end
    end
    table.sort(_o8529, function(_o8534, _o8535)
      return _o8534.Name < _o8535.Name
    end)
    return _o8529
  end
  function _o8291.OpenCase(_o8536, _o8537, _o8538, _o8539)
    local _o8540, _o8541, _o8542 = _o8536:InvokeRemote("OpenCase", _o8537, _o8538, _o8539)
    if not _o8540 or typeof(_o8541) ~= "table" then
      return 0
    end
    local _o8543 = _o8536:GetCoreData()
    if _o8543 then
      _o8543.Cases = _o8542 or _o8543.Cases
      _o8543.Skins = _o8543.Skins or {}
      for _o8544, _o8545 in ipairs(_o8541) do
        local _o8546 = _o8545.SkinData
        if _o8546 and _o8546.UUID and _o8545.WeaponName then
          _o8543.Skins[_o8545.WeaponName] = _o8543.Skins[_o8545.WeaponName] or {}
          _o8543.Skins[_o8545.WeaponName][_o8546.UUID] = _o8546
        end
      end
    end
    return #_o8541
  end
  function _o8291.CanOpenCases(_o8547)
    local _o8548 = _o8305("Modules", "GlobalStuff")
    if not _o8548 or not _o8547:IsDuelServer() then
      return true
    end
    local _o8549, _o8550 = _o8314(_o8548.IsDuelHub, _o8548)
    return _o8549 and _o8550 == true
  end
  function _o8291.GetOwnedChests(_o8551)
    local _o8552, _o8553 = _o8551:GetCoreData(), {}
    if not _o8552 or typeof(_o8552.Chests) ~= "table" then
      return _o8553
    end
    for _o8554, _o8555 in pairs(_o8552.Chests) do
      local _o8556 = typeof(_o8555) == "table" and tonumber(_o8555.Count) or 0
      if _o8556 > 0 then
        table.insert(_o8553, {Name = _o8554, Count = _o8556})
      end
    end
    table.sort(_o8553, function(_o8557, _o8558)
      return _o8557.Name < _o8558.Name
    end)
    return _o8553
  end
  function _o8291.OpenChests(_o8559, _o8560, _o8561)
    local _o8562 = _o8559:InvokeRemote("OpenChests", _o8560, _o8561)
    if typeof(_o8562) ~= "table" or #_o8562 == 0 then
      return 0
    end
    local _o8563 = _o8559:GetCoreData()
    if _o8563 then
      _o8563.Weapons = _o8563.Weapons or {}
      _o8563.OwnedWeapons = _o8563.OwnedWeapons or {}
      for _o8564, _o8565 in ipairs(_o8562) do
        if typeof(_o8565) == "table" and _o8565.Type == "Weapon" and _o8565.UUID and typeof(_o8565.Data) == "table" then
          _o8563.Weapons[_o8565.UUID] = _o8565
          _o8563.OwnedWeapons[_o8565.Data.ID] = true
        end
      end
    end
    return _o8561
  end
  function _o8291.ClaimDailyReward(_o8566)
    local _o8567 = _o8566:GetCoreData()
    local _o8568 = _o8567 and _o8567.DailyReward
    if typeof(_o8568) ~= "table" or _o8568.Claimed then
      return false
    end
    if not _o8566:FireRemote("ClaimDailyReward") then
      return false
    end
    _o8568.Claimed = true
    return true
  end
  function _o8291.ClaimPlaytimeRewards(_o8569, _o8570)
    local _o8571 = _o8569:GetCoreData()
    local _o8572, _o8573 = _o8571 and _o8571.PlaytimeReward, _o8305("Modules", "PlaytimeRewards")
    if typeof(_o8572) ~= "table" or typeof(_o8572.Claimed) ~= "table" or typeof(_o8573) ~= "table" then
      return 0
    end
    local _o8574, _o8575 = (tonumber(_o8572.ElapsedTime) or 0) + time() - 10, 0
    for _o8576, _o8577 in ipairs(_o8573) do
      local _o8578, _o8579 = tostring(_o8576), _o8571.Chests and _o8571.Chests.Normal
      local _o8580 = _o8577.IsChest and _o8579 and (tonumber(_o8579.Count) or 0) + (Services.Players.LocalPlayer.HasRobloxSubscription and 2 or 1) > 4
      if not _o8572.Claimed[_o8578] and _o8577.Timer <= _o8574 and not _o8580 then
        if _o8569:FireRemote("ClaimPlaytimeReward", _o8576) then
          _o8572.Claimed[_o8578] = true
          _o8575 = _o8575 + 1
          task.wait(_o8570)
        end
      end
    end
    return _o8575
  end
  function _o8291.ClaimWeeklyBonus(_o8581)
    local _o8582 = _o8581:GetCoreData()
    local _o8583 = _o8582 and _o8582.WeeklyQuest
    if typeof(_o8583) ~= "table" or _o8583.Claimed or (tonumber(_o8583.Exp) or 0) < 1500 then
      return false
    end
    local _o8584 = _o8581:InvokeRemote("ClaimWeeklyBonus")
    if not _o8584 then
      return false
    end
    _o8583.Claimed = true
    if typeof(_o8584) == "table" and _o8584.UUID and _o8584.Data then
      _o8582.Weapons = _o8582.Weapons or {}
      _o8582.OwnedWeapons = _o8582.OwnedWeapons or {}
      _o8582.Weapons[_o8584.UUID] = _o8584
      _o8582.OwnedWeapons[_o8584.Data.ID] = true
    end
    return true
  end
  function _o8291.ClaimBattlepass(_o8585)
    local _o8586, _o8587 = _o8585:InvokeRemote("GetBattlepassData"), _o8305("Modules", "BattlepassUtil")
    if typeof(_o8586) ~= "table" or not _o8587 then
      return false
    end
    local _o8588, _o8589 = _o8314(_o8587.GetCurrentSeason, _o8587)
    local _o8590 = _o8588 and _o8589 and _o8589.data and _o8589.data.REWARDS
    if not _o8590 or not _o8590.FREE then
      return false
    end
    local _o8591, _o8592 = _o8314(_o8587.XPToTier, _o8587, tonumber(_o8586.XP) or 0)
    local _o8593, _o8594, _o8595, _o8596 = math.min(_o8591 and tonumber(_o8592) or 0, #_o8590.FREE), _o8586.ClaimedFreeTiers or {}, _o8586.ClaimedPremiumTiers or {}, 0
    for _o8597 = 1, _o8593 do
      local _o8598 = tostring(_o8597)
      if _o8594[_o8598] ~= true then
        _o8596 = _o8596 + 1
      end
      if _o8586.HasPremium and _o8595[_o8598] ~= true then
        _o8596 = _o8596 + 1
      end
    end
    if _o8596 <= 0 then
      return false
    end
    return _o8585:InvokeRemote("TryClaimAllBattlepassItems") and true or false
  end
  function _o8291.SpinFreeWheel(_o8599)
    local _o8600 = _o8599:GetCoreData()
    local _o8601 = _o8600 and _o8600.WheelData and _o8600.WheelData.Spins
    if typeof(_o8601) ~= "table" or (tonumber(_o8601.FreeSpins) or 0) <= 0 then
      return false
    end
    local _o8602, _o8603 = _o8599:InvokeRemote("SpinWheel")
    if not _o8602 then
      return false
    end
    if typeof(_o8603) == "table" then
      _o8600.WheelData = _o8603
    end
    return true
  end
  function _o8291.ClaimStarterQuests(_o8604, _o8605)
    local _o8606 = _o8604:GetCoreData()
    local _o8607, _o8608 = _o8606 and _o8606.AchievementsFTUE, _o8305("Modules", "AchievementsFTUEShared")
    if typeof(_o8607) ~= "table" or typeof(_o8608) ~= "table" then
      return 0
    end
    local _o8609, _o8610 = _o8314(_o8608.IsPlayerDoingAchievementsFTUE, _o8608, _o8607)
    if not _o8609 or not _o8610 then
      return 0
    end
    local _o8611 = 0
    if typeof(_o8607.Quests) == "table" and typeof(_o8608.QuestData) == "table" then
      local _o8612, _o8613 = _o8314(_o8608.GetUnlockedDay, _o8608, _o8607)
      for _o8614 = 1, _o8612 and tonumber(_o8613) or 0 do
        local _o8615 = _o8607.Quests[_o8614] or _o8607.Quests[tostring(_o8614)]
        for _o8616, _o8617 in ipairs(_o8608.QuestData[_o8614] or {}) do
          local _o8618 = typeof(_o8615) == "table" and _o8615[_o8617.Id]
          local _o8619 = _o8617.QuestType == "LoginDays" and _o8617.Count or _o8618 and tonumber(_o8618.Count) or 0
          if typeof(_o8618) == "table" and not _o8618.Claimed and _o8619 >= _o8617.Count and _o8604:FireRemote("ClaimAchievementFTUEQuest", _o8614, _o8617.Id) then
            _o8618.Claimed = true
            _o8611 = _o8611 + 1
            task.wait(_o8605)
          end
        end
      end
    end
    if typeof(_o8607.ClaimedMilestones) == "table" and typeof(_o8608.ProgressMilestones) == "table" then
      local _o8620 = tonumber(_o8607.AchievementTokens) or 0
      for _o8621, _o8622 in ipairs(_o8608.ProgressMilestones) do
        local _o8623 = tostring(_o8622.MilestoneTokens)
        if _o8620 >= _o8622.MilestoneTokens and _o8607.ClaimedMilestones[_o8623] ~= true and _o8604:FireRemote("ClaimAchievementFTUEMilestone", _o8622.MilestoneTokens) then
          _o8607.ClaimedMilestones[_o8623] = true
          _o8611 = _o8611 + 1
          task.wait(_o8605)
        end
      end
    end
    return _o8611
  end
  function _o8291.ClaimRewardPopup(_o8624)
    local _o8625 = _o8296(_o8310(), "MenuUI", "Frames", "NotificationFrame")
    local _o8626 = _o8625 and _o8625:FindFirstChild("Buttons")
    if not _o8625 or not _o8625.Visible or not _o8626 or not _o8626.Visible then
      return false
    end
    local _o8627, _o8628, _o8629 = _o8626:FindFirstChild("DoneButton"), _o8626:FindFirstChild("AcceptButton"), _o8626:FindFirstChild("DeclineButton")
    if not _o8627 or not _o8627.Visible or _o8628 and _o8628.Visible or _o8629 and _o8629.Visible then
      return false
    end
    local _o8630, _o8631 = _o8296(_o8627, "TextButton", "Frame", "TextLabel"), _o8625:FindFirstChild("CloseButton")
    local _o8632 = _o8630 and _o8630.Text == "EQUIP" and _o8631 and _o8631.Visible and _o8631 or _o8627:FindFirstChild("TextButton")
    if not _o8632 then
      return false
    end
    if typeof(firesignal) == "function" then
      return (_o8314(firesignal, _o8632.Activated))
    end
    if typeof(getconnections) ~= "function" then
      return false
    end
    local _o8633, _o8634 = pcall(getconnections, _o8632.Activated)
    for _o8635, _o8636 in ipairs(_o8633 and _o8634 or {}) do
      _o8314(_o8636.Fire, _o8636)
    end
    return _o8633
  end
  function _o8291.CanSpawn(_o8637)
    local _o8638, _o8639, _o8640, _o8641 = _o8637:GetMenuModule("HomeFrame"), _o8301(_o8296(_o8310(), "MenuUI", "MenuLocal", "SummaryPage", "SummaryUtil")), Services.ReplicatedStorage:FindFirstChild("GameInfo"), Services.Players.LocalPlayer
    return _o8638 ~= nil and typeof(_o8638.TrySpawn) == "function" and _o8640 ~= nil and _o8640:GetAttribute("GameInProgress") == true and _o8641:GetAttribute("MenuLoaded") == true and not _o8641:GetAttribute("OpeningPresent") and not _o8637:IsDuelServer() and not _o8637:IsAlive() and not (_o8639 and select(2, _o8314(_o8639.BlocksRespawn, _o8639)) == true)
  end
  function _o8291.DismissEndScreen(_o8642)
    local _o8643 = _o8310()
    local _o8644, _o8645, _o8646 = _o8296(_o8643, "EndScreenUI", "Stage", "ContinuePrompt"), _o8642:GetMenuModule("EndScreenPage"), _o8642:GetMenuModule("Shared")
    if _o8644 and _o8644.Visible and _o8643.EndScreenUI.Enabled and _o8645 then
      _o8314(_o8645.Close, _o8645)
    end
    for _o8647, _o8648 in ipairs({"RankedSummary", "DefaultSummary"}) do
      local _o8649 = _o8296(_o8643, "MenuUI", "SecondaryFrames", _o8648, "CloseButton")
      if _o8646 and _o8649 and _o8649.Parent.Visible then
        _o8314(_o8646.PressBackButton, _o8646, _o8649)
      end
    end
  end
  function _o8291.Spawn(_o8650)
    local _o8651 = _o8650:GetMenuModule("HomeFrame")
    if not _o8651 or typeof(_o8651.TrySpawn) ~= "function" then
      return false
    end
    return (_o8314(_o8651.TrySpawn, _o8651))
  end
  function _o8291.GetMapNames(_o8652)
    local _o8653, _o8654 = _o8305("Modules", "MapImages"), {}
    if typeof(_o8653) ~= "table" then
      return _o8654
    end
    for _o8655 in pairs(_o8653) do
      if typeof(_o8655) == "string" then
        table.insert(_o8654, _o8655)
      end
    end
    table.sort(_o8654)
    return _o8654
  end
  function _o8291.PickMap(_o8656, _o8657, _o8658, _o8659)
    if typeof(_o8657) ~= "table" or #_o8657 == 0 then
      return nil
    end
    for _o8660, _o8661 in ipairs(_o8657) do
      if _o8658[_o8661] then
        return _o8661
      end
    end
    return _o8659 and _o8657[math.random(1, #_o8657)] or nil
  end
  return _o8291
end
_o8133["Games/Hypershot/Loader.lua"] = function(...)
  return function(_o8662)
    local _o8663 = {MainTabGroup = _o8662:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o8662:TabGroup({Name = "Player"}), ThirdTabGroup = _o8662:TabGroup({Name = "Universal"}), FourthTabGroup = _o8662:TabGroup({Name = "Utilities"}), FifthTabGroup = _o8662:TabGroup({Name = "Settings"})}
    local _o8664 = {Combat = _o8663.MainTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Assists = _o8663.MainTabGroup:Tab({Name = "Assists", Image = "rbxassetid://10734977012"}), AutoFarm = _o8663.MainTabGroup:Tab({Name = "Auto Farm", Image = "rbxassetid://10709811110"}), Player = _o8663.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o8663.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o8663.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o8663.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o8663.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o8663.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o8663.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o8663.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o8663.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o8663.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o8665 = {["Universal Aimbot"] = _o8664.Combat:Section({Side = "Left", DisplayTitle = "Aimbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o8664.Combat:Section({Side = "Left", DisplayTitle = "Flickbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Triggerbot"] = _o8664.Combat:Section({Side = "Right", DisplayTitle = "Triggerbot", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Aim Assist"] = _o8664.Combat:Section({Side = "Right", DisplayTitle = "Aim Assist", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Silent Aim"] = _o8664.Assists:Section({Side = "Left"}), ["Combat Enhancements"] = _o8664.Assists:Section({Side = "Right"}), ["Ability Automation"] = _o8664.Assists:Section({Side = "Right"}), ["Auto Play"] = _o8664.AutoFarm:Section({Side = "Left"}), ["Reward Claims"] = _o8664.AutoFarm:Section({Side = "Left"}), ["Case Opener"] = _o8664.AutoFarm:Section({Side = "Right"}), ["Client Movement"] = _o8664.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o8664.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o8664.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o8664.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o8664.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Extrasensory Perception"] = _o8664.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o8664.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o8664.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o8664.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o8664.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o8664.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o8664.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o8664.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o8664.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o8664.Preferences:Section({Side = "Left"}), ["Bullet Tracer Preferences"] = _o8664.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o8664.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o8664.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o8664.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o8664.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o8664.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o8664.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o8664.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o8664.Server:Section({Side = "Left"}), ["Server Information"] = _o8664.Server:Section({Side = "Left"}), ["Player Information"] = _o8664.Server:Section({Side = "Left"}), ["Staff Watch"] = _o8664.Server:Section({Side = "Right"}), ["Server Logs"] = _o8664.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o8664.Server:Section({Side = "Right"}), ["Developer Mode"] = _o8664.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o8664.Debug:Section({Side = "Right"}), ["Log Reports"] = _o8664.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o8664.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o8664.Settings:Section({Side = "Right"})}
    return {TabGroups = _o8663, AvailableTabs = _o8664, Sections = _o8665}
  end
end
_o8133["Games/Hypershot/Pre.lua"] = function(...)
  getgenv().HypershotLibrary = require("Games/Hypershot/Library/HypershotLibrary.lua")
  Utility:HookIndex("HypershotCharacters", function(_o8666, _o8667)
    if _o8667 ~= "Character" then
      return false
    end
    return HypershotLibrary:ResolveCharacterRead(_o8666, _o8667)
  end)
end
if type(_o8131) == "function" then
  _o8131(_o8133, _o8132, _o8134, _o8135)
end
return true
