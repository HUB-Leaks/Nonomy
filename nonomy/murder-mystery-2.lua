local _o7261 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o7262 = {}
local _o7263 = {}
local _o7264 = {["Games/Murder Mystery 2/Features/Auto Farm Coins.lua"] = "Auto Farm Coins", ["Games/Murder Mystery 2/Features/Auto Farm Wins.lua"] = "Auto Farm Wins", ["Games/Murder Mystery 2/Features/Event Battle Pass.lua"] = "Event Battle Pass", ["Games/Murder Mystery 2/Features/Event Crafting.lua"] = "Event Crafting", ["Games/Murder Mystery 2/Features/Event Quests.lua"] = "Event Quests", ["Games/Murder Mystery 2/Features/Game Teleports.lua"] = "Game Teleports", ["Games/Murder Mystery 2/Features/Gun Automation.lua"] = "Gun Automation", ["Games/Murder Mystery 2/Features/Gun Drop.lua"] = "Gun Drop", ["Games/Murder Mystery 2/Features/Gun Silent Aim.lua"] = "Gun Silent Aim", ["Games/Murder Mystery 2/Features/Knife Automation.lua"] = "Knife Automation", ["Games/Murder Mystery 2/Features/Knife Dodge.lua"] = "Knife Dodge", ["Games/Murder Mystery 2/Features/Knife Silent Aim.lua"] = "Knife Silent Aim", ["Games/Murder Mystery 2/Features/Perception Options.lua"] = "Perception Options", ["Games/Murder Mystery 2/Features/Perk Automation.lua"] = "Perk Automation", ["Games/Murder Mystery 2/Features/Role Notifier.lua"] = "Role Notifier", ["Games/Murder Mystery 2/Features/Round Control.lua"] = "Round Control", ["Games/Murder Mystery 2/Features/Round Info.lua"] = "Round Info", ["Games/Murder Mystery 2/Features/Server Hop.lua"] = "Server Hop", ["Games/Murder Mystery 2/Features/Trap Protection.lua"] = "Trap Protection", ["Games/Murder Mystery 2/Features/Unlock All.lua"] = "Unlock All", ["Games/Murder Mystery 2/Features/Zombie Mode.lua"] = "Zombie Mode"}
local _o7265 = {["Games/Murder Mystery 2/Features/Auto Farm Coins.lua"] = {}, ["Games/Murder Mystery 2/Features/Auto Farm Wins.lua"] = {}, ["Games/Murder Mystery 2/Features/Event Battle Pass.lua"] = {}, ["Games/Murder Mystery 2/Features/Event Crafting.lua"] = {}, ["Games/Murder Mystery 2/Features/Event Quests.lua"] = {}, ["Games/Murder Mystery 2/Features/Game Teleports.lua"] = {}, ["Games/Murder Mystery 2/Features/Gun Automation.lua"] = {}, ["Games/Murder Mystery 2/Features/Gun Drop.lua"] = {}, ["Games/Murder Mystery 2/Features/Gun Silent Aim.lua"] = {}, ["Games/Murder Mystery 2/Features/Knife Automation.lua"] = {}, ["Games/Murder Mystery 2/Features/Knife Dodge.lua"] = {}, ["Games/Murder Mystery 2/Features/Knife Silent Aim.lua"] = {}, ["Games/Murder Mystery 2/Features/Perception Options.lua"] = {}, ["Games/Murder Mystery 2/Features/Perk Automation.lua"] = {}, ["Games/Murder Mystery 2/Features/Role Notifier.lua"] = {}, ["Games/Murder Mystery 2/Features/Round Control.lua"] = {}, ["Games/Murder Mystery 2/Features/Round Info.lua"] = {}, ["Games/Murder Mystery 2/Features/Server Hop.lua"] = {}, ["Games/Murder Mystery 2/Features/Trap Protection.lua"] = {"getconnections"}, ["Games/Murder Mystery 2/Features/Unlock All.lua"] = {}, ["Games/Murder Mystery 2/Features/Zombie Mode.lua"] = {}}
_o7263["Games/Murder Mystery 2/Addons/AimbotAddon.lua"] = function(...)
  return {IsTeammate = function(_o7266)
    return MurderLibrary:IsTeammate(_o7266)
  end, FindTarget = function(_o7267)
      _o7267.TeamCheckCallback = function(_o7268)
        return MurderLibrary:IsTeammate(_o7268)
      end
      return AimbotLibrary.FindTarget(_o7267)
    end, FindAssistTarget = function(_o7269)
        _o7269.TeamCheckCallback = function(_o7270)
          return MurderLibrary:IsTeammate(_o7270)
        end
        return AimbotLibrary.FindAssistTarget(_o7269)
      end}
end
_o7263["Games/Murder Mystery 2/Addons/ESPAddon.lua"] = function(...)
  return {IsTeammate = function(_o7271)
    return MurderLibrary:IsTeammate(_o7271)
  end, GetTeamColor = function(_o7272)
      return MurderLibrary:GetPlayerColor(_o7272)
    end, GetEntityColor = function(_o7273, _o7274, _o7275)
        if _o7274.UseTeamColors and MurderLibrary:IsBot(_o7273) then
          return MurderLibrary:GetPlayerColor(_o7273)
        end
        return PerceptionLibrary.GetEntityColor(_o7273, _o7274, _o7275)
      end, GetPlayers = function()
          local _o7276 = {}
          for _o7277, _o7278 in ipairs(Utility:GetAllPlayers()) do
            if _o7278.Character then
              table.insert(_o7276, _o7278.Character)
            end
          end
          for _o7279, _o7280 in ipairs(MurderLibrary:GetBots()) do
            table.insert(_o7276, _o7280.Character)
          end
          return _o7276
        end}
end
_o7263["Games/Murder Mystery 2/Features/Auto Farm Coins.lua"] = function(...)
  local _o7281 = "Auto Farm Coins"
  Sections[_o7281]:Toggle({Name = "Enable Coin Collection", KeybindEnabled = true, Default = false, Callback = function(_o7282)
    if not _o7282 then
      Utility:KillMaidInstance("AutoCollectCoins")
      Utility:KillMaidInstance("AutoCollectCoinsTween")
      return
    end
    Maid.AutoCollectCoins = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Coin_Collection"].State and task.wait() do
        local _o7283 = false
        repeat
          local _o7284, _o7285, _o7286 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart(), MurderLibrary:FindCoins()
          if not _o7285 or not MurderLibrary:CheckIfAlive() or not _o7286 or #_o7286 == 0 then
            task.wait(0.10000000000000001)
            _o7283 = true
            break
          end
          if _o7284["Safe_Mode"].State then
            local _o7287 = MurderLibrary:GetRole("Murderer")
            local _o7288 = _o7287 and MurderLibrary:FindTargetByName(_o7287)
            local _o7289 = _o7288 and _o7288.Character and _o7288.Character:FindFirstChild("HumanoidRootPart")
            if _o7289 and (_o7289.Position - _o7285.Position).Magnitude <= _o7284["Safe_Distance"]:GetValue() then
              task.wait(0.5)
              _o7283 = true
              break
            end
          end
          local _o7290
          if _o7284["Coin_Priority"]:GetSelected() == "Nearest" then
            for _o7291, _o7292 in ipairs(MurderLibrary:SortCoinsByDistance(_o7286, _o7285.Position)) do
              if MurderLibrary:VerifyCoin(_o7292) and MurderLibrary:CanPickUpCoin(_o7292) then
                _o7290 = _o7292
                break
              end
            end
          else
            for _o7293 = 1, math.min(5, #_o7286) do
              local _o7294 = _o7286[math.random(1, #_o7286)]
              if MurderLibrary:VerifyCoin(_o7294) and MurderLibrary:CanPickUpCoin(_o7294) then
                _o7290 = _o7294
                break
              end
            end
          end
          if not _o7290 or (_o7290.Position - _o7285.Position).Magnitude > _o7284["Collection_Range"]:GetValue() then
            task.wait(_o7284["Collection_Delay"]:GetValue())
            _o7283 = true
            break
          end
          if _o7284["Collection_Method"]:GetSelected() == "Teleport" then
            _o7285.CFrame = CFrame.new(_o7290.Position)
          else
            local _o7295 = MurderLibrary:GotoPosition(_o7290.Position, _o7284["Collection_Speed"]:GetValue())
            if _o7295 then
              Maid.AutoCollectCoinsTween = _o7295
              _o7295:Play()
              while _o7295.PlaybackState == Enum.PlaybackState.Playing do
                if not MurderLibrary:VerifyCoin(_o7290) or not MurderLibrary:CanPickUpCoin(_o7290) or not NonomyLibrary:ReturnFeatures()["Enable_Coin_Collection"].State then
                  _o7295:Cancel()
                  break
                end
                task.wait(0.050000000000000003)
              end
            end
          end
          task.wait(_o7284["Collection_Delay"]:GetValue())
          _o7283 = true
        until true
        if not _o7283 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7281]:Slider({Name = "Collection Speed", DisplayMethod = "Round", Minimum = 1, Maximum = 100, Default = 25, Callback = function(_o7296)
  end}, "WriteHere")
  Sections[_o7281]:Slider({Name = "Collection Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.10000000000000001, Callback = function(_o7297)
  end}, "WriteHere")
  Sections[_o7281]:Slider({Name = "Collection Range", DisplayMethod = "Round", Minimum = 50, Maximum = 1000, Default = 750, Callback = function(_o7298)
  end}, "WriteHere")
  Sections[_o7281]:Dropdown({Name = "Collection Method", Search = false, Multi = false, Required = true, Options = {"Smooth", "Teleport"}, Default = 1, Callback = function(_o7299)
  end}, "WriteHere")
  Sections[_o7281]:Dropdown({Name = "Coin Priority", Search = false, Multi = false, Required = true, Options = {"Nearest", "Random"}, Default = 1, Callback = function(_o7300)
  end}, "WriteHere")
  Sections[_o7281]:Divider()
  Sections[_o7281]:CheckBox({Name = "Safe Mode", Default = true, Callback = function(_o7301)
  end}, "WriteHere")
  Sections[_o7281]:Slider({Name = "Safe Distance", DisplayMethod = "Round", Minimum = 10, Maximum = 200, Default = 50, Callback = function(_o7302)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Auto Farm Wins.lua"] = function(...)
  local _o7303 = "Auto Farm Wins"
  Sections[_o7303]:Toggle({Name = "Enable Win Farming", KeybindEnabled = true, Default = false, Callback = function(_o7304)
    if not _o7304 then
      Utility:KillMaidInstance("AutoFarmWins")
      return
    end
    Maid.AutoFarmWins = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Win_Farming"].State and task.wait(NonomyLibrary:ReturnFeatures()["Win_Farm_Interval"]:GetValue()) do
        local _o7305 = false
        repeat
          local _o7306 = NonomyLibrary:ReturnFeatures()
          local _o7307, _o7308, _o7309 = _o7306["Farm_Mode"], Utility:GetHumanoidRootPart(), MurderLibrary:GetPlayerByRole()
          if not _o7308 or not MurderLibrary:CheckIfAlive() then
            _o7305 = true
            break
          end
          local _o7310 = MurderLibrary:GetRole("Murderer")
          local _o7311 = _o7310 and MurderLibrary:FindTargetByName(_o7310)
          local _o7312, _o7313 = _o7311 and _o7311.Character and _o7311.Character:FindFirstChild("HumanoidRootPart"), _o7311 and _o7311.Character and _o7311.Character:FindFirstChildOfClass("Humanoid")
          if _o7309 == "Innocent" and _o7307:IsSelected("Innocent") and _o7312 then
            if _o7306["Avoid_Murderer"].State and (_o7308.Position - _o7312.Position).Magnitude < _o7306["Avoid_Distance"]:GetValue() then
              local _o7314 = MurderLibrary:GetSafeRetreatPosition(_o7308.Position, _o7312.Position, _o7306["Retreat_Distance"]:GetValue(), {Utility:GetCharacterTimeout(), _o7311.Character})
              if _o7314 then
                _o7308.CFrame = CFrame.new(_o7314)
              end
            end
            if _o7306["Kill_As_Innocent"].State then
              if _o7306["Kill_Method"]:GetSelected() == "Shoot" then
                local _o7315 = MurderLibrary:FindDroppedGun()
                if MurderLibrary:GetGunTool() then
                  _o7308.CFrame = _o7312.CFrame * CFrame.new(0, 0, _o7306["Shoot_Distance"]:GetValue())
                  MurderLibrary:ShootGun(CFrame.new(_o7312.Position))
                  task.wait(0.20000000000000001)
                elseif _o7315 then
                  _o7308.CFrame = _o7315:IsA("Model") and _o7315:GetPivot() or _o7315.CFrame
                  task.wait(0.29999999999999999)
                end
              else
                TrollLibrary.FlingPlayer(_o7311)
              end
            end
          elseif _o7309 == "Murderer" and _o7307:IsSelected("Murderer") then
            MurderLibrary:EquipKnife()
            for _o7316, _o7317 in ipairs(MurderLibrary:GetAlivePlayers()) do
              local _o7318, _o7319 = _o7317.Character:FindFirstChild("HumanoidRootPart"), _o7317.Character:FindFirstChildOfClass("Humanoid")
              while _o7318 and _o7319 and NonomyLibrary:ReturnFeatures()["Enable_Win_Farming"].State and _o7319.Health > 0 and MurderLibrary:CheckIfAlive(_o7317) and MurderLibrary:CheckIfAlive() do
                _o7308.CFrame = CFrame.new(_o7318.Position - _o7318.CFrame.LookVector * _o7306["Stab_Distance"]:GetValue(), _o7318.Position)
                MurderLibrary:StabKnife(_o7318)
                task.wait(0.10000000000000001)
              end
            end
          elseif (_o7309 == "Sheriff" or _o7309 == "Hero") and _o7307:IsSelected("Sheriff") and _o7312 and _o7313 and _o7313.Health > 0 then
            _o7308.CFrame = CFrame.new(_o7312.Position - _o7312.CFrame.LookVector * _o7306["Shoot_Distance"]:GetValue(), _o7312.Position)
            MurderLibrary:ShootGun(CFrame.new(_o7312.Position))
            task.wait(0.20000000000000001)
          end
          _o7305 = true
        until true
        if not _o7305 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7303]:Slider({Name = "Win Farm Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.5, Callback = function(_o7320)
  end}, "WriteHere")
  Sections[_o7303]:Slider({Name = "Stab Distance", DisplayMethod = "Tenths", Minimum = 1, Maximum = 6, Default = 3, Callback = function(_o7321)
  end}, "WriteHere")
  Sections[_o7303]:Slider({Name = "Shoot Distance", DisplayMethod = "Round", Minimum = 2, Maximum = 30, Default = 8, Callback = function(_o7322)
  end}, "WriteHere")
  Sections[_o7303]:Dropdown({Name = "Farm Mode", Search = false, Multi = true, Required = true, Options = {"Innocent", "Sheriff", "Murderer"}, Default = {"Innocent", "Sheriff", "Murderer"}, Callback = function(_o7323)
  end}, "WriteHere")
  Sections[_o7303]:Divider()
  Sections[_o7303]:CheckBox({Name = "Avoid Murderer", PremiumFeature = true, Default = false, Callback = function(_o7324)
  end}, "WriteHere")
  Sections[_o7303]:Slider({Name = "Avoid Distance", PremiumFeature = true, DisplayMethod = "Round", Minimum = 10, Maximum = 100, Default = 50, Callback = function(_o7325)
  end}, "WriteHere")
  Sections[_o7303]:Slider({Name = "Retreat Distance", PremiumFeature = true, DisplayMethod = "Round", Minimum = 20, Maximum = 200, Default = 100, Callback = function(_o7326)
  end}, "WriteHere")
  Sections[_o7303]:Divider()
  Sections[_o7303]:CheckBox({Name = "Kill As Innocent", PremiumFeature = true, Default = false, Callback = function(_o7327)
  end}, "WriteHere")
  Sections[_o7303]:Dropdown({Name = "Kill Method", PremiumFeature = true, Search = false, Multi = false, Required = true, Options = {"Fling", "Shoot"}, Default = 1, Callback = function(_o7328)
  end}, "WriteHere")
  Sections[_o7303]:Divider()
  Sections[_o7303]:SubLabel({Text = "Set to zero to ignore these requirements."})
  Sections[_o7303]:Toggle({Name = "Enable Win Server Hop", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o7329)
    if not _o7329 then
      Utility:KillMaidInstance("WinServerHop")
      Utility:KillMaidInstance("WinServerHopLosses")
      return
    end
    local _o7330, _o7331 = os.clock(), 0
    Maid.WinServerHopLosses = Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Gameplay"):WaitForChild("VictoryScreen").OnClientEvent:Connect(function(_o7332, _o7333, _o7334)
      if _o7333 and NonomyLibrary:ReturnFeatures()["Enable_Win_Farming"].State and not MurderLibrary:IsRoundWin(_o7332, _o7333, _o7334) then
        _o7331 = _o7331 + 1
      end
    end)
    Maid.WinServerHop = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Win_Server_Hop"].State and task.wait(1) do
        local _o7335 = NonomyLibrary:ReturnFeatures()
        local _o7336, _o7337, _o7338 = _o7335["Hop_After_Seconds"]:GetValue(), _o7335["Max_Losses_Before_Hop"]:GetValue(), nil
        if _o7335["Enable_Win_Farming"].State then
          if _o7336 > 0 and os.clock() - _o7330 >= _o7336 then
            _o7338 = "Time Passed"
          elseif _o7337 > 0 and _o7331 >= _o7337 then
            _o7338 = _o7331 .. " Losses"
          end
        end
        if _o7338 then
          Utility:AutoLoadTeleportOnce()
          Utility:Notify(false, "Hopping servers: " .. _o7338)
          MurderLibrary:HopServer(game.JobId)
          task.wait(10)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7303]:Slider({Name = "Hop After Seconds", PremiumFeature = true, DisplayMethod = "Round", Minimum = 0, Maximum = 10000, Default = 360, Callback = function(_o7339)
  end}, "WriteHere")
  Sections[_o7303]:Slider({Name = "Max Losses Before Hop", PremiumFeature = true, DisplayMethod = "Round", Minimum = 0, Maximum = 10, Default = 3, Callback = function(_o7340)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Event Battle Pass.lua"] = function(...)
  local _o7341 = "Event Battle Pass"
  Sections[_o7341]:Toggle({Name = "Enable Auto Claim Tiers", KeybindEnabled = true, Default = false, Callback = function(_o7342)
    if not _o7342 then
      Utility:KillMaidInstance("AutoClaimTiers")
      return
    end
    Maid.AutoClaimTiers = task.spawn(function()
      local _o7343 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Claim_Tiers"].State and task.wait(NonomyLibrary:ReturnFeatures()["Tier_Claim_Interval"]:GetValue()) do
        local _o7344, _o7345, _o7346 = NonomyLibrary:ReturnFeatures(), MurderLibrary:GetMainEvent(), 0
        for _o7347, _o7348 in ipairs(_o7345 and MurderLibrary:GetClaimableTiers(_o7345) or {}) do
          local _o7349 = _o7345.Title .. tostring(_o7348)
          if not _o7343[_o7349] and MurderLibrary:ClaimEventTier(_o7345, _o7348) then
            _o7343[_o7349] = true
            _o7346 = _o7346 + 1
            task.wait(_o7344["Tier_Claim_Delay"]:GetValue())
          end
        end
        if _o7346 > 0 and _o7344["Notify_On_Tier_Claim"].State then
          Utility:Notify(false, "Claimed " .. _o7346 .. " battle pass tiers.")
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7341]:CheckBox({Name = "Notify On Tier Claim", Default = true, Callback = function(_o7350)
  end}, "WriteHere")
  Sections[_o7341]:Slider({Name = "Tier Claim Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 1, Callback = function(_o7351)
  end}, "WriteHere")
  Sections[_o7341]:Slider({Name = "Tier Claim Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.29999999999999999, Callback = function(_o7352)
  end}, "WriteHere")
  Sections[_o7341]:Divider()
  Sections[_o7341]:Toggle({Name = "Enable Auto Buy Tiers", KeybindEnabled = true, Default = false, Callback = function(_o7353)
    if not _o7353 then
      Utility:KillMaidInstance("AutoBuyTiers")
      return
    end
    Maid.AutoBuyTiers = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Tiers"].State and task.wait(NonomyLibrary:ReturnFeatures()["Tier_Buy_Interval"]:GetValue()) do
        local _o7354, _o7355 = NonomyLibrary:ReturnFeatures(), MurderLibrary:GetMainEvent()
        local _o7356 = _o7354["Tier_Keep_Currency"]:GetValue()
        local _o7357 = _o7355 and math.min(MurderLibrary:GetAffordableTiers(_o7355, _o7356), _o7354["Max_Tiers_Per_Buy"]:GetValue()) or 0
        if _o7357 > 0 and MurderLibrary:BuyEventTiers(_o7355, _o7357, _o7356) and _o7354["Notify_On_Tier_Buy"].State then
          Utility:Notify(false, "Bought " .. _o7357 .. " battle pass tiers.")
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7341]:CheckBox({Name = "Notify On Tier Buy", Default = true, Callback = function(_o7358)
  end}, "WriteHere")
  Sections[_o7341]:Slider({Name = "Tier Buy Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 2, Callback = function(_o7359)
  end}, "WriteHere")
  Sections[_o7341]:Slider({Name = "Tier Keep Currency", DisplayMethod = "Round", Minimum = 0, Maximum = 10000, Default = 0, Callback = function(_o7360)
  end}, "WriteHere")
  Sections[_o7341]:Slider({Name = "Max Tiers Per Buy", DisplayMethod = "Round", Minimum = 1, Maximum = 50, Default = 10, Callback = function(_o7361)
  end}, "WriteHere")
  Sections[_o7341]:Divider()
  Sections[_o7341]:Toggle({Name = "Enable Auto Buy Final Reward", KeybindEnabled = true, Default = false, Callback = function(_o7362)
    if not _o7362 then
      Utility:KillMaidInstance("AutoBuyFinalReward")
      return
    end
    Maid.AutoBuyFinalReward = task.spawn(function()
      local _o7363 = 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Buy_Final_Reward"].State and task.wait(NonomyLibrary:ReturnFeatures()["Final_Reward_Interval"]:GetValue()) do
        local _o7364, _o7365 = NonomyLibrary:ReturnFeatures(), MurderLibrary:GetMainEvent()
        if _o7365 and MurderLibrary:BuyEventFinalReward(_o7365, _o7364["Final_Reward_Keep_Currency"]:GetValue()) then
          _o7363 = _o7363 + 1
          Utility:Notify(false, "Bought the final reward (" .. _o7363 .. ").")
          if _o7363 >= _o7364["Max_Final_Rewards"]:GetValue() then
            _o7364["Enable_Auto_Buy_Final_Reward"]:UpdateState(false, true)
            return
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7341]:Slider({Name = "Final Reward Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 2, Callback = function(_o7366)
  end}, "WriteHere")
  Sections[_o7341]:Slider({Name = "Final Reward Keep Currency", DisplayMethod = "Round", Minimum = 0, Maximum = 10000, Default = 0, Callback = function(_o7367)
  end}, "WriteHere")
  Sections[_o7341]:Slider({Name = "Max Final Rewards", DisplayMethod = "Round", Minimum = 1, Maximum = 50, Default = 1, Callback = function(_o7368)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Event Crafting.lua"] = function(...)
  local _o7369 = "Event Crafting"
  Sections[_o7369]:Toggle({Name = "Enable Auto Craft", KeybindEnabled = true, Default = false, Callback = function(_o7370)
    if not _o7370 then
      Utility:KillMaidInstance("AutoCraftRecipes")
      return
    end
    Maid.AutoCraftRecipes = task.spawn(function()
      local _o7371 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Craft"].State and task.wait(NonomyLibrary:ReturnFeatures()["Craft_Interval"]:GetValue()) do
        local _o7372, _o7373 = NonomyLibrary:ReturnFeatures(), MurderLibrary:GetMainEvent()
        for _o7374, _o7375 in pairs(_o7373 and _o7372["Craft_Recipes"]:GetOptions() or {}) do
          local _o7376 = _o7373.Title .. _o7374
          if _o7375 and not _o7371[_o7376] and MurderLibrary:CraftEventRecipe(_o7373, _o7374) then
            _o7371[_o7376] = true
            if _o7372["Notify_On_Craft"].State then
              Utility:Notify(false, "Crafted " .. _o7374 .. ".")
            end
            task.wait(_o7372["Craft_Delay"]:GetValue())
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7369]:Button({Name = "Refresh Recipes", KeybindEnabled = true, Callback = function()
    local _o7377 = MurderLibrary:GetEventRecipeNames()
    NonomyLibrary:ReturnFeatures()["Craft_Recipes"]:ReplaceOptions(_o7377)
    Utility:Notify(false, #_o7377 > 0 and "Found " .. #_o7377 .. " recipes." or "No event recipes right now.")
  end}, "WriteHere")
  Sections[_o7369]:CheckBox({Name = "Notify On Craft", Default = true, Callback = function(_o7378)
  end}, "WriteHere")
  Sections[_o7369]:Slider({Name = "Craft Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 2, Callback = function(_o7379)
  end}, "WriteHere")
  Sections[_o7369]:Slider({Name = "Craft Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.5, Callback = function(_o7380)
  end}, "WriteHere")
  Sections[_o7369]:Dropdown({Name = "Craft Recipes", Search = true, Multi = true, Required = false, Options = MurderLibrary:GetEventRecipeNames(), Default = MurderLibrary:GetEventRecipeNames(), Callback = function(_o7381)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Event Quests.lua"] = function(...)
  local _o7382 = "Event Quests"
  Sections[_o7382]:Toggle({Name = "Enable Quest Notifier", KeybindEnabled = true, Default = false, Callback = function(_o7383)
    if not _o7383 then
      Utility:KillMaidInstance("QuestNotifierWatch")
      Utility:KillMaidInstance("QuestNotifier")
      return
    end
    Maid.QuestNotifierWatch = task.spawn(function()
      local _o7384, _o7385 = nil, {}
      while NonomyLibrary:ReturnFeatures()["Enable_Quest_Notifier"].State and task.wait(NonomyLibrary:ReturnFeatures()["Quest_Check_Interval"]:GetValue()) do
        local _o7386 = false
        repeat
          local _o7387 = MurderLibrary:GetMainEvent()
          local _o7388 = _o7387 and MurderLibrary:GetEventRemotes(_o7387)
          local _o7389 = _o7388 and _o7388:FindFirstChild("EventQuestProgressed")
          if _o7388 == _o7384 or not _o7389 then
            _o7386 = true
            break
          end
          _o7384 = _o7388
          Maid.QuestNotifier = _o7389.OnClientEvent:Connect(function(_o7390, _o7391)
            local _o7392, _o7393, _o7394 = NonomyLibrary:ReturnFeatures(), MurderLibrary:GetEventQuestCheckpoint(_o7387, _o7390, tonumber(_o7391) or 0)
            if _o7392["Notify_Checkpoints"].State and _o7393 > (_o7385[_o7390] or 0) then
              Utility:Notify(false, tostring(_o7390) .. " reached checkpoint " .. _o7393 .. "/" .. _o7394 .. ".")
            elseif _o7392["Notify_Every_Progress"].State then
              Utility:Notify(false, tostring(_o7390) .. " progress: " .. tostring(_o7391) .. ".")
            end
            _o7385[_o7390] = math.max(_o7385[_o7390] or 0, _o7393)
          end)
          _o7386 = true
        until true
        if not _o7386 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7382]:CheckBox({Name = "Notify Checkpoints", Default = true, Callback = function(_o7395)
  end}, "WriteHere")
  Sections[_o7382]:CheckBox({Name = "Notify Every Progress", Default = false, Callback = function(_o7396)
  end}, "WriteHere")
  Sections[_o7382]:Slider({Name = "Quest Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 5, Callback = function(_o7397)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Game Teleports.lua"] = function(...)
  local _o7398 = "Game Teleports"
  Sections[_o7398]:Button({Name = "Teleport To Target", KeybindEnabled = true, Callback = function()
    local _o7399 = NonomyLibrary:ReturnFeatures()
    local _o7400, _o7401 = _o7399["Teleport_Target"]:GetSelected(), Utility:GetHumanoidRootPart()
    local _o7402 = typeof(_o7400) == "string" and MurderLibrary:GetTeleportTargetCFrame(_o7400, _o7399["Teleport_Offset"]:GetValue())
    if not _o7401 or not _o7402 then
      Utility:Notify(false, "No " .. tostring(_o7400) .. " found.")
      return
    end
    _o7401.CFrame = _o7402
  end}, "WriteHere")
  Sections[_o7398]:Slider({Name = "Teleport Offset", DisplayMethod = "Round", Minimum = -10, Maximum = 10, Default = 3, Callback = function(_o7403)
  end}, "WriteHere")
  Sections[_o7398]:Dropdown({Name = "Teleport Target", Search = false, Multi = false, Required = true, Options = MurderLibrary.TeleportTargets, Default = 1, Callback = function(_o7404)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Gun Automation.lua"] = function(...)
  local _o7405 = "Gun Automation"
  Sections[_o7405]:Toggle({Name = "Enable Auto Shoot", KeybindEnabled = true, Default = false, Callback = function(_o7406)
    if not _o7406 then
      Utility:KillMaidInstance("GunAutoShoot")
      return
    end
    Maid.GunAutoShoot = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Shoot"].State do
        local _o7407 = NonomyLibrary:ReturnFeatures()
        if MurderLibrary:CheckIfAlive() and MurderLibrary:GetGunTool() then
          local _o7408 = MurderLibrary:GetBestTarget(_o7407["Auto_Shoot_Range"]:GetValue(), _o7407["Gun_Prioritize_Murderer"].State and {"Murderer", "Zombie"} or {}, _o7407["Auto_Shoot_Visible_Only"].State, nil, _o7407["Gun_Team_Check"].State, "Distance")
          local _o7409 = _o7408 and MurderLibrary:GetSilentAimCFrame(_o7408, _o7407["Gun_Limb_Choice"]:GetOptions(), _o7407["Gun_Prediction"].State and _o7407["Gun_Prediction_Time"]:GetValue() or 0)
          if _o7409 then
            MurderLibrary:ShootGun(_o7409)
          end
        end
        task.wait(_o7407["Auto_Shoot_Delay"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o7405]:CheckBox({Name = "Auto Shoot Visible Only", Default = true, Callback = function(_o7410)
  end}, "WriteHere")
  Sections[_o7405]:Slider({Name = "Auto Shoot Delay", DisplayMethod = "Tenths", Minimum = 0.20000000000000001, Maximum = 3, Default = 0.5, Callback = function(_o7411)
  end}, "WriteHere")
  Sections[_o7405]:Slider({Name = "Auto Shoot Range", DisplayMethod = "Round", Minimum = 10, Maximum = 500, Default = 150, Callback = function(_o7412)
  end}, "WriteHere")
  Sections[_o7405]:Divider()
  Sections[_o7405]:Button({Name = "Shoot Murderer", KeybindEnabled = true, Callback = function()
    local _o7413 = MurderLibrary:GetRole("Murderer")
    local _o7414 = _o7413 and MurderLibrary:FindTargetByName(_o7413)
    local _o7415, _o7416 = _o7414 and _o7414.Character and _o7414.Character:FindFirstChild("HumanoidRootPart"), Utility:GetHumanoidRootPart()
    if not _o7415 or not _o7416 or not MurderLibrary:CheckIfAlive(_o7414) then
      Utility:Notify(false, "No alive murderer found.")
      return
    end
    if NonomyLibrary:ReturnFeatures()["Teleport_Behind_Murderer"].State then
      _o7416.CFrame = _o7415.CFrame * CFrame.new(0, 0, NonomyLibrary:ReturnFeatures()["Shoot_Behind_Distance"]:GetValue())
      task.wait(0.10000000000000001)
    end
    MurderLibrary:ShootGun(CFrame.new(_o7415.Position))
  end}, "WriteHere")
  Sections[_o7405]:CheckBox({Name = "Teleport Behind Murderer", Default = false, Callback = function(_o7417)
  end}, "WriteHere")
  Sections[_o7405]:Slider({Name = "Shoot Behind Distance", DisplayMethod = "Round", Minimum = 2, Maximum = 20, Default = 3, Callback = function(_o7418)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Gun Drop.lua"] = function(...)
  local _o7419 = "Gun Drop"
  Sections[_o7419]:Toggle({Name = "Enable Gun Drop Notifier", KeybindEnabled = true, Default = false, Callback = function(_o7420)
    if not _o7420 then
      Utility:KillMaidInstance("GunDropNotifier")
      return
    end
    Maid.GunDropNotifier = Services.Workspace.DescendantAdded:Connect(function(_o7421)
      if _o7421.Name ~= "GunDrop" then
        return
      end
      local _o7422, _o7423 = Utility:GetHumanoidRootPart(), _o7421:IsA("Model") and _o7421:GetPivot() or _o7421:IsA("BasePart") and _o7421.CFrame
      if _o7422 and _o7423 and NonomyLibrary:ReturnFeatures()["Show_Drop_Distance"].State then
        Utility:Notify(false, "A gun was dropped " .. math.round((_o7423.Position - _o7422.Position).Magnitude) .. " studs away.")
      else
        Utility:Notify(false, "A gun was dropped.")
      end
    end)
  end}, "WriteHere")
  Sections[_o7419]:CheckBox({Name = "Show Drop Distance", Default = true, Callback = function(_o7424)
  end}, "WriteHere")
  Sections[_o7419]:Divider()
  Sections[_o7419]:Toggle({Name = "Enable Auto Grab Gun", KeybindEnabled = true, Default = false, Callback = function(_o7425)
    if not _o7425 then
      Utility:KillMaidInstance("AutoGrabGun")
      Utility:KillMaidInstance("AutoGrabGunTween")
      return
    end
    Maid.AutoGrabGun = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Grab_Gun"].State and task.wait(NonomyLibrary:ReturnFeatures()["Grab_Check_Interval"]:GetValue()) do
        local _o7426 = false
        repeat
          local _o7427, _o7428, _o7429, _o7430 = NonomyLibrary:ReturnFeatures(), MurderLibrary:FindDroppedGun(), MurderLibrary:GetPlayerByRole(), Utility:GetHumanoidRootPart()
          if not _o7428 or not _o7430 or _o7429 == "Sheriff" or _o7429 == "Murderer" or not MurderLibrary:CheckIfAlive() then
            _o7426 = true
            break
          end
          local _o7431, _o7432, _o7433 = _o7428:IsA("Model") and _o7428:GetPivot() or _o7428.CFrame, _o7427["Grab_Mode"]:GetSelected() == "Teleport", _o7430.CFrame
          if _o7432 then
            _o7430.CFrame = _o7431
          else
            local _o7434 = MurderLibrary:GotoPosition(_o7431.Position, _o7427["Grab_Tween_Speed"]:GetValue())
            if _o7434 then
              Maid.AutoGrabGunTween = _o7434
              _o7434:Play()
              _o7434.Completed:Wait()
            end
          end
          if _o7427["Return_After_Grab"].State then
            local _o7435 = os.clock()
            repeat
              task.wait()
            until not MurderLibrary:FindDroppedGun() or os.clock() - _o7435 >= 3
            if _o7432 then
              _o7430.CFrame = _o7433
            else
              local _o7436 = MurderLibrary:GotoPosition(_o7433.Position, _o7427["Grab_Tween_Speed"]:GetValue())
              if _o7436 then
                Maid.AutoGrabGunTween = _o7436
                _o7436:Play()
                _o7436.Completed:Wait()
              end
            end
          end
          task.wait(0.25)
          _o7426 = true
        until true
        if not _o7426 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7419]:CheckBox({Name = "Return After Grab", Default = true, Callback = function(_o7437)
  end}, "WriteHere")
  Sections[_o7419]:Slider({Name = "Grab Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.10000000000000001, Callback = function(_o7438)
  end}, "WriteHere")
  Sections[_o7419]:Slider({Name = "Grab Tween Speed", DisplayMethod = "Round", Minimum = 20, Maximum = 200, Default = 60, Callback = function(_o7439)
  end}, "WriteHere")
  Sections[_o7419]:Dropdown({Name = "Grab Mode", Search = false, Multi = false, Required = true, Options = {"Teleport", "Tween"}, Default = 1, Callback = function(_o7440)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Gun Silent Aim.lua"] = function(...)
  local _o7441 = "Gun Silent Aim"
  Sections[_o7441]:Toggle({Name = "Enable Gun Silent Aim", KeybindEnabled = true, Default = false, Callback = function(_o7442)
    local _o7443 = require(Services.ReplicatedStorage:WaitForChild("ClientServices"):WaitForChild("WeaponService"))
    if not _o7442 then
      Utility:KillMaidInstance("GunSilentAimTracker")
      Utility:KillMaidInstance("GunSilentAimHitRoll")
      Utility:KillMaidInstance("GunSilentAimString")
      Utility:HookField(_o7443, "GetMouseTargetCFrame", "GunSilentAim", nil)
      Utility:HookField(_o7443, "GetTargetPosition", "GunSilentAim", nil)
      return
    end
    local _o7444, _o7445 = nil, true
    Maid.GunSilentAimHitRoll = Services.UserInputService.InputBegan:Connect(function(_o7446)
      if _o7446.UserInputType == Enum.UserInputType.MouseButton1 or _o7446.UserInputType == Enum.UserInputType.Touch then
        _o7445 = math.random(1, 100) <= NonomyLibrary:ReturnFeatures()["Gun_Hit_Chance"]:GetValue()
      end
    end)
    Maid.GunSilentAimString = AimbotLibrary.CreateString()
    Maid.GunSilentAimTracker = Services.RunService.RenderStepped:Connect(function()
      local _o7447, _o7448 = Utility:GetCharacterTimeout(), NonomyLibrary:ReturnFeatures()
      if not (_o7447 and _o7447:FindFirstChild("Gun")) then
        _o7444 = nil
        AimbotLibrary.RenderTargetLine(Maid.GunSilentAimString, nil)
        return
      end
      local _o7449 = MurderLibrary:GetBestTarget(_o7448["Gun_Max_Distance"]:GetValue(), _o7448["Gun_Prioritize_Murderer"].State and {"Murderer", "Zombie"} or {}, _o7448["Gun_Visibility_Check"].State, _o7448["Gun_Use_Field_Circle"].State and _o7448["Gun_Field_Radius"]:GetValue() or nil, _o7448["Gun_Team_Check"].State, _o7448["Gun_Target_Priority"]:GetSelected())
      _o7444 = _o7449 and MurderLibrary:GetSilentAimCFrame(_o7449, _o7448["Gun_Limb_Choice"]:GetOptions(), _o7448["Gun_Prediction"].State and _o7448["Gun_Prediction_Time"]:GetValue() or 0)
      AimbotLibrary.ReportCrosshairTarget(_o7444 and _o7444.Position)
      AimbotLibrary.RenderTargetLine(Maid.GunSilentAimString, _o7448["Gun_Target_Line"].State and _o7444 and _o7444.Position or nil)
    end)
    Utility:HookField(_o7443, "GetMouseTargetCFrame", "GunSilentAim", function(_o7450, _o7451)
      if NonomyLibrary:ReturnFeatures()["Enable_Gun_Silent_Aim"].State and _o7444 and _o7445 then
        return _o7444
      end
      return _o7450(_o7451)
    end)
    Utility:HookField(_o7443, "GetTargetPosition", "GunSilentAim", function(_o7452, _o7453, _o7454, _o7455)
      if NonomyLibrary:ReturnFeatures()["Enable_Gun_Silent_Aim"].State and _o7444 and _o7445 then
        return _o7444
      end
      return _o7452(_o7453, _o7454, _o7455)
    end)
  end}, "WriteHere")
  Sections[_o7441]:CheckBox({Name = "Team Check", Default = true, Callback = function(_o7456)
  end}, "Gun_Team_Check")
  Sections[_o7441]:CheckBox({Name = "Visibility Check", Default = false, Callback = function(_o7457)
  end}, "Gun_Visibility_Check")
  Sections[_o7441]:CheckBox({Name = "Prioritize Murderer", Default = true, Callback = function(_o7458)
  end}, "Gun_Prioritize_Murderer")
  Sections[_o7441]:CheckBox({Name = "Prediction", Default = true, Callback = function(_o7459)
  end}, "Gun_Prediction")
  Sections[_o7441]:Divider()
  Sections[_o7441]:Slider({Name = "Hit Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 100, Callback = function(_o7460)
  end}, "Gun_Hit_Chance")
  Sections[_o7441]:Slider({Name = "Prediction Time", DisplayMethod = "Hundredths", Minimum = 0, Maximum = 0.5, Default = 0.10000000000000001, Callback = function(_o7461)
  end}, "Gun_Prediction_Time")
  Sections[_o7441]:Slider({Name = "Max Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 500, Default = 150, Callback = function(_o7462)
  end}, "Gun_Max_Distance")
  Sections[_o7441]:Divider()
  Sections[_o7441]:Dropdown({Name = "Target Priority", Search = false, Multi = false, Required = true, Options = {"Crosshair", "Distance"}, Default = 1, Callback = function(_o7463)
  end}, "Gun_Target_Priority")
  Sections[_o7441]:Dropdown({Name = "Limb Choice", Search = false, Multi = true, Required = true, Options = {"Head", "Torso", "Arm", "Leg"}, Default = {"Torso"}, Callback = function(_o7464)
  end}, "Gun_Limb_Choice")
  Sections[_o7441]:Divider()
  Sections[_o7441]:Toggle({Name = "Use Field Circle", Default = false, Callback = function(_o7465)
    if not _o7465 then
      Utility:KillMaidInstance("GunFieldCircle")
      return
    end
    local _o7466 = NonomyLibrary:ReturnFeatures()
    Maid.GunFieldCircle = ScreenLibrary.FOV.Create({Id = "GunSilentAim", Radius = _o7466["Gun_Field_Radius"]:GetValue(), Visible = true, FollowMouse = not Utility:IsMobileDevice(), ZIndex = 10})
    if not _o7466["Gun_Field_Always_On"].State then
      Maid.GunFieldCircle.Hide()
    end
  end}, "Gun_Use_Field_Circle")
  Sections[_o7441]:Button({Name = "Customize Field Circle", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Gun_Customize_Field_Circle")
  Sections[_o7441]:CheckBox({Name = "Field Always On", Default = true, Callback = function(_o7467)
    if not Maid.GunFieldCircle then
      return
    end
    if _o7467 then
      Maid.GunFieldCircle.Show()
    else
      Maid.GunFieldCircle.Hide()
    end
  end}, "Gun_Field_Always_On")
  Sections[_o7441]:Slider({Name = "Field Radius", DisplayMethod = "Round", Minimum = 1, Maximum = 1500, Default = 150, Callback = function(_o7468)
    if Maid.GunFieldCircle then
      Maid.GunFieldCircle.Edit({Radius = _o7468})
    end
  end}, "Gun_Field_Radius")
  Sections[_o7441]:Divider()
  Sections[_o7441]:Button({Name = "Customize Target Line", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Gun_Customize_Target_Line")
  Sections[_o7441]:CheckBox({Name = "Target Line", Default = false, Callback = function(_o7469)
  end}, "Gun_Target_Line")
end
_o7263["Games/Murder Mystery 2/Features/Knife Automation.lua"] = function(...)
  local _o7470 = "Knife Automation"
  Sections[_o7470]:Toggle({Name = "Enable Instant Throw", KeybindEnabled = true, Default = false, Callback = function(_o7471)
    if not _o7471 then
      Utility:KillMaidInstance("InstantThrow")
      Utility:KillMaidInstance("InstantThrowRestore")
      return
    end
    local _o7472 = Utility:GetPlayer():WaitForChild("PlayerGui"):WaitForChild("InputContext"):WaitForChild("GameplayContext"):WaitForChild("Throw"):WaitForChild("KeyboardBinding")
    local _o7473, _o7474, _o7475 = _o7472.KeyCode, require(Services.ReplicatedStorage:WaitForChild("ClientServices"):WaitForChild("WeaponService")), 0
    Maid.InstantThrowRestore = function()
      _o7472.KeyCode = _o7473
    end
    _o7472.KeyCode = Enum.KeyCode.None
    Maid.InstantThrow = Services.UserInputService.InputBegan:Connect(function(_o7476, _o7477)
      if _o7477 or _o7476.KeyCode ~= _o7473 then
        return
      end
      local _o7478 = Utility:GetCharacterTimeout()
      if os.clock() - _o7475 < NonomyLibrary:ReturnFeatures()["Instant_Throw_Delay"]:GetValue() or not (_o7478 and _o7478:FindFirstChild("Knife")) or not MurderLibrary:CheckIfAlive() then
        return
      end
      local _o7479, _o7480 = pcall(_o7474.GetMouseTargetCFrame, _o7474)
      _o7475 = os.clock()
      MurderLibrary:ThrowKnife(_o7479 and _o7480 or Utility:GetMouse().Hit)
    end)
  end}, "WriteHere")
  Sections[_o7470]:Slider({Name = "Instant Throw Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, Default = 0.20000000000000001, Callback = function(_o7481)
  end}, "WriteHere")
  Sections[_o7470]:Divider()
  Sections[_o7470]:Toggle({Name = "Enable Kill All", KeybindEnabled = true, Default = false, Callback = function(_o7482)
    if not _o7482 then
      Utility:KillMaidInstance("KnifeKillAll")
      return
    end
    Maid.KnifeKillAll = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Kill_All"].State do
        local _o7483, _o7484 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart()
        if _o7484 and MurderLibrary:CheckIfAlive() and MurderLibrary:GetKnifeTool() then
          MurderLibrary:EquipKnife()
          for _o7485, _o7486 in ipairs(MurderLibrary:GetAlivePlayers()) do
            local _o7487, _o7488, _o7489 = _o7486.Character:FindFirstChild("HumanoidRootPart"), _o7486.Character:FindFirstChildOfClass("Humanoid"), os.clock()
            if _o7487 and _o7488 and not (_o7483["Kill_All_Skip_Teammates"].State and MurderLibrary:IsTeammate(_o7486)) then
              while NonomyLibrary:ReturnFeatures()["Enable_Kill_All"].State and _o7488.Health > 0 and MurderLibrary:CheckIfAlive(_o7486) and os.clock() - _o7489 < _o7483["Kill_All_Target_Timeout"]:GetValue() do
                _o7484.CFrame = CFrame.new((_o7487.CFrame * CFrame.new(0, 0, _o7483["Kill_All_Offset"]:GetValue())).Position, _o7487.Position)
                MurderLibrary:StabKnife(_o7487)
                task.wait(_o7483["Kill_All_Stab_Delay"]:GetValue())
              end
            end
          end
        end
        task.wait(0.20000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o7470]:CheckBox({Name = "Kill All Skip Teammates", Default = true, Callback = function(_o7490)
  end}, "WriteHere")
  Sections[_o7470]:Slider({Name = "Kill All Stab Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 1, Default = 0.10000000000000001, Callback = function(_o7491)
  end}, "WriteHere")
  Sections[_o7470]:Slider({Name = "Kill All Offset", DisplayMethod = "Tenths", Minimum = 1, Maximum = 6, Default = 2, Callback = function(_o7492)
  end}, "WriteHere")
  Sections[_o7470]:Slider({Name = "Kill All Target Timeout", DisplayMethod = "Tenths", Minimum = 1, Maximum = 10, Default = 4, Callback = function(_o7493)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Knife Dodge.lua"] = function(...)
  local _o7494 = "Knife Dodge"
  Sections[_o7494]:Toggle({Name = "Enable Knife Dodge", KeybindEnabled = true, Default = false, Callback = function(_o7495)
    if not _o7495 then
      Utility:KillMaidInstance("KnifeDodge")
      Utility:KillMaidInstance("KnifeDodgeTracker")
      return
    end
    local _o7496 = {}
    for _o7497, _o7498 in ipairs(Services.CollectionService:GetTagged("ThrowingKnife")) do
      _o7496[_o7498] = {Spawned = os.clock(), Start = MurderLibrary:GetKnifeStart(_o7498)}
    end
    Maid.KnifeDodgeTracker = Services.CollectionService:GetInstanceAddedSignal("ThrowingKnife"):Connect(function(_o7499)
      _o7496[_o7499] = {Spawned = os.clock(), Start = MurderLibrary:GetKnifeStart(_o7499)}
    end)
    Maid.KnifeDodge = Services.RunService.Heartbeat:Connect(function()
      local _o7500, _o7501 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
      local _o7502, _o7503 = _o7501 and _o7501:FindFirstChild("HumanoidRootPart"), _o7501 and _o7501:FindFirstChildOfClass("Humanoid")
      for _o7504, _o7505 in pairs(_o7496) do
        local _o7506 = false
        repeat
          if not _o7504.Parent then
            _o7496[_o7504] = nil
            _o7506 = true
            break
          end
          _o7505.Start = _o7505.Start or MurderLibrary:GetKnifeStart(_o7504)
          local _o7507 = _o7504:GetAttribute("Direction")
          if _o7505.Dodged or not _o7505.Start or typeof(_o7507) ~= "Vector3" or not _o7502 or not _o7503 or _o7503.Health <= 0 then
            _o7506 = true
            break
          end
          local _o7508 = MurderLibrary:GetKnifeThrower(_o7504)
          if _o7508 == _o7501 or _o7508 and _o7500["Ignore_Teammate_Knives"].State and MurderLibrary:IsTeammate(_o7508) then
            _o7505.Dodged = true
            _o7506 = true
            break
          end
          local _o7509, _o7510, _o7511 = MurderLibrary:GetKnifeThreat(_o7505.Start, _o7507.Unit, _o7504:GetAttribute("ThrowSpeed") or 96, os.clock() - _o7505.Spawned, _o7502.Position)
          if not _o7509 or _o7509 > _o7500["Dodge_Radius"]:GetValue() or _o7510 > _o7500["Dodge_Reaction_Time"]:GetValue() then
            _o7506 = true
            break
          end
          _o7505.Dodged = true
          local _o7512 = MurderLibrary:GetDodgePosition(_o7502.Position, _o7507.Unit, _o7500["Dodge_Distance"]:GetValue(), _o7511, {_o7501, _o7508})
          if _o7512 then
            _o7502.CFrame = _o7502.CFrame + (_o7512 - _o7502.Position)
          end
          if _o7500["Jump_While_Dodging"].State then
            _o7503:ChangeState(Enum.HumanoidStateType.Jumping)
          end
          if _o7500["Notify_On_Dodge"].State then
            Utility:Notify(false, _o7512 and "Dodged a thrown knife." or "Knife incoming, no room to sidestep.")
          end
          _o7506 = true
        until true
        if not _o7506 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7494]:CheckBox({Name = "Ignore Teammate Knives", Default = true, Callback = function(_o7513)
  end}, "WriteHere")
  Sections[_o7494]:CheckBox({Name = "Jump While Dodging", Default = false, Callback = function(_o7514)
  end}, "WriteHere")
  Sections[_o7494]:CheckBox({Name = "Notify On Dodge", Default = false, Callback = function(_o7515)
  end}, "WriteHere")
  Sections[_o7494]:Slider({Name = "Dodge Radius", Default = 5, Minimum = 2, Maximum = 12, DisplayMethod = "Tenths", Callback = function(_o7516)
  end}, "WriteHere")
  Sections[_o7494]:Slider({Name = "Reaction Time", Default = 0.34999999999999998, Minimum = 0.050000000000000003, Maximum = 1, DisplayMethod = "Hundredths", Callback = function(_o7517)
  end}, "Dodge_Reaction_Time")
  Sections[_o7494]:Slider({Name = "Dodge Distance", Default = 8, Minimum = 4, Maximum = 20, DisplayMethod = "Round", Callback = function(_o7518)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Knife Silent Aim.lua"] = function(...)
  local _o7519 = "Knife Silent Aim"
  Sections[_o7519]:Toggle({Name = "Enable Knife Silent Aim", KeybindEnabled = true, Default = false, Callback = function(_o7520)
    local _o7521 = require(Services.ReplicatedStorage:WaitForChild("ClientServices"):WaitForChild("WeaponService"))
    if not _o7520 then
      Utility:KillMaidInstance("KnifeSilentAimTracker")
      Utility:KillMaidInstance("KnifeSilentAimHitRoll")
      Utility:KillMaidInstance("KnifeSilentAimString")
      Utility:HookField(_o7521, "GetMouseTargetCFrame", "KnifeSilentAim", nil)
      Utility:HookField(_o7521, "GetTargetPosition", "KnifeSilentAim", nil)
      return
    end
    local _o7522, _o7523 = nil, true
    Maid.KnifeSilentAimHitRoll = Services.UserInputService.InputBegan:Connect(function(_o7524)
      if _o7524.UserInputType == Enum.UserInputType.MouseButton1 or _o7524.UserInputType == Enum.UserInputType.Touch then
        _o7523 = math.random(1, 100) <= NonomyLibrary:ReturnFeatures()["Knife_Hit_Chance"]:GetValue()
      end
    end)
    Maid.KnifeSilentAimString = AimbotLibrary.CreateString()
    Maid.KnifeSilentAimTracker = Services.RunService.RenderStepped:Connect(function()
      local _o7525, _o7526 = Utility:GetCharacterTimeout(), NonomyLibrary:ReturnFeatures()
      if not (_o7525 and _o7525:FindFirstChild("Knife")) then
        _o7522 = nil
        AimbotLibrary.RenderTargetLine(Maid.KnifeSilentAimString, nil)
        return
      end
      local _o7527 = MurderLibrary:GetBestTarget(_o7526["Knife_Max_Distance"]:GetValue(), _o7526["Knife_Prioritize_Sheriff"].State and {"Sheriff", "Hero"} or {}, _o7526["Knife_Visibility_Check"].State, _o7526["Knife_Use_Field_Circle"].State and _o7526["Knife_Field_Radius"]:GetValue() or nil, _o7526["Knife_Team_Check"].State, _o7526["Knife_Target_Priority"]:GetSelected())
      _o7522 = _o7527 and MurderLibrary:GetSilentAimCFrame(_o7527, _o7526["Knife_Limb_Choice"]:GetOptions(), _o7526["Knife_Prediction"].State and _o7526["Knife_Prediction_Time"]:GetValue() or 0)
      AimbotLibrary.ReportCrosshairTarget(_o7522 and _o7522.Position)
      AimbotLibrary.RenderTargetLine(Maid.KnifeSilentAimString, _o7526["Knife_Target_Line"].State and _o7522 and _o7522.Position or nil)
    end)
    Utility:HookField(_o7521, "GetMouseTargetCFrame", "KnifeSilentAim", function(_o7528, _o7529)
      if NonomyLibrary:ReturnFeatures()["Enable_Knife_Silent_Aim"].State and _o7522 and _o7523 then
        return _o7522
      end
      return _o7528(_o7529)
    end)
    Utility:HookField(_o7521, "GetTargetPosition", "KnifeSilentAim", function(_o7530, _o7531, _o7532, _o7533)
      if NonomyLibrary:ReturnFeatures()["Enable_Knife_Silent_Aim"].State and _o7522 and _o7523 then
        return _o7522
      end
      return _o7530(_o7531, _o7532, _o7533)
    end)
  end}, "WriteHere")
  Sections[_o7519]:CheckBox({Name = "Team Check", Default = true, Callback = function(_o7534)
  end}, "Knife_Team_Check")
  Sections[_o7519]:CheckBox({Name = "Visibility Check", Default = false, Callback = function(_o7535)
  end}, "Knife_Visibility_Check")
  Sections[_o7519]:CheckBox({Name = "Prioritize Sheriff", Default = true, Callback = function(_o7536)
  end}, "Knife_Prioritize_Sheriff")
  Sections[_o7519]:CheckBox({Name = "Prediction", Default = true, Callback = function(_o7537)
  end}, "Knife_Prediction")
  Sections[_o7519]:Divider()
  Sections[_o7519]:Slider({Name = "Hit Chance", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 100, Callback = function(_o7538)
  end}, "Knife_Hit_Chance")
  Sections[_o7519]:Slider({Name = "Prediction Time", DisplayMethod = "Hundredths", Minimum = 0, Maximum = 0.5, Default = 0.14999999999999999, Callback = function(_o7539)
  end}, "Knife_Prediction_Time")
  Sections[_o7519]:Slider({Name = "Max Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 500, Default = 200, Callback = function(_o7540)
  end}, "Knife_Max_Distance")
  Sections[_o7519]:Divider()
  Sections[_o7519]:Dropdown({Name = "Target Priority", Search = false, Multi = false, Required = true, Options = {"Crosshair", "Distance"}, Default = 1, Callback = function(_o7541)
  end}, "Knife_Target_Priority")
  Sections[_o7519]:Dropdown({Name = "Limb Choice", Search = false, Multi = true, Required = true, Options = {"Head", "Torso", "Arm", "Leg"}, Default = {"Torso"}, Callback = function(_o7542)
  end}, "Knife_Limb_Choice")
  Sections[_o7519]:Divider()
  Sections[_o7519]:Toggle({Name = "Use Field Circle", Default = false, Callback = function(_o7543)
    if not _o7543 then
      Utility:KillMaidInstance("KnifeFieldCircle")
      return
    end
    local _o7544 = NonomyLibrary:ReturnFeatures()
    Maid.KnifeFieldCircle = ScreenLibrary.FOV.Create({Id = "KnifeSilentAim", Radius = _o7544["Knife_Field_Radius"]:GetValue(), Visible = true, FollowMouse = not Utility:IsMobileDevice(), ZIndex = 10})
    if not _o7544["Knife_Field_Always_On"].State then
      Maid.KnifeFieldCircle.Hide()
    end
  end}, "Knife_Use_Field_Circle")
  Sections[_o7519]:Button({Name = "Customize Field Circle", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Knife_Customize_Field_Circle")
  Sections[_o7519]:CheckBox({Name = "Field Always On", Default = true, Callback = function(_o7545)
    if not Maid.KnifeFieldCircle then
      return
    end
    if _o7545 then
      Maid.KnifeFieldCircle.Show()
    else
      Maid.KnifeFieldCircle.Hide()
    end
  end}, "Knife_Field_Always_On")
  Sections[_o7519]:Slider({Name = "Field Radius", DisplayMethod = "Round", Minimum = 1, Maximum = 1500, Default = 150, Callback = function(_o7546)
    if Maid.KnifeFieldCircle then
      Maid.KnifeFieldCircle.Edit({Radius = _o7546})
    end
  end}, "Knife_Field_Radius")
  Sections[_o7519]:Divider()
  Sections[_o7519]:Button({Name = "Customize Target Line", Callback = function()
    NonomyLibrary:SelectTab("Preferences")
  end}, "Knife_Customize_Target_Line")
  Sections[_o7519]:CheckBox({Name = "Target Line", Default = false, Callback = function(_o7547)
  end}, "Knife_Target_Line")
end
_o7263["Games/Murder Mystery 2/Features/Perception Options.lua"] = function(...)
  local _o7548 = "Perception Options"
  Sections[_o7548]:Toggle({Name = "Enable Gun ESP", KeybindEnabled = true, Default = false, Callback = function(_o7549)
    if not _o7549 then
      if Maid.GunESP ~= nil then
        Maid.GunESP.Disable()
      end
      Maid.GunESP = nil
      return
    end
    Maid.GunESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "DroppedGun", {ShowName = true, ChosenName = "Gun", ShowDistance = true, ShowChams = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Gun_ESP_Color"].Color}, {ConfirmTarget = function(_o7550)
      return _o7550.Name == "GunDrop" and (_o7550:IsA("BasePart") or _o7550:IsA("Model"))
    end, GetPosition = function(_o7551)
        return _o7551:IsA("Model") and _o7551:GetPivot().Position or _o7551.Position
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Gun_ESP_Color"].Color
        end}, true)
  end}, "WriteHere")
  Sections[_o7548]:ColorPicker({Name = "Gun ESP Color", Default = Color3.fromRGB(66, 135, 245), Callback = function(_o7552)
  end}, "WriteHere")
  Sections[_o7548]:Divider()
  Sections[_o7548]:Toggle({Name = "Enable Coin ESP", KeybindEnabled = true, Default = false, Callback = function(_o7553)
    if not _o7553 then
      Utility:KillMaidInstance("CoinESPWatch")
      if Maid.CoinESP ~= nil then
        Maid.CoinESP.Disable()
      end
      Maid.CoinESP = nil
      return
    end
    Maid.CoinESPWatch = task.spawn(function()
      local _o7554
      while NonomyLibrary:ReturnFeatures()["Enable_Coin_ESP"].State and task.wait(NonomyLibrary:ReturnFeatures()["Coin_ESP_Refresh_Interval"]:GetValue()) do
        local _o7555 = false
        repeat
          local _o7556 = Services.Workspace:FindFirstChild("CoinContainer", true)
          if _o7556 == _o7554 then
            _o7555 = true
            break
          end
          if Maid.CoinESP ~= nil then
            Maid.CoinESP.Disable()
          end
          Maid.CoinESP = nil
          _o7554 = _o7556
          if _o7556 then
            Maid.CoinESP = PerceptionLibrary.AddEntityFolder(_o7556, "Coins", {ShowName = true, ChosenName = "Coin", ShowDistance = true, ShowChams = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Coin_ESP_Color"].Color, Update = {UpdateInterval = 0.5}}, {ConfirmTarget = function(_o7557)
              return _o7557:IsA("BasePart") and MurderLibrary:CanPickUpCoin(_o7557)
            end, GetPosition = function(_o7558)
                return _o7558.Position
              end, GetEntityColor = function()
                  return NonomyLibrary:ReturnFeatures()["Coin_ESP_Color"].Color
                end})
          end
          _o7555 = true
        until true
        if not _o7555 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7548]:Slider({Name = "Coin ESP Refresh Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o7559)
  end}, "WriteHere")
  Sections[_o7548]:ColorPicker({Name = "Coin ESP Color", Default = Color3.fromRGB(255, 223, 66), Callback = function(_o7560)
  end}, "WriteHere")
  Sections[_o7548]:Divider()
  Sections[_o7548]:Toggle({Name = "Enable Trap ESP", KeybindEnabled = true, Default = false, Callback = function(_o7561)
    if not _o7561 then
      if Maid.TrapESP ~= nil then
        Maid.TrapESP.Disable()
      end
      Maid.TrapESP = nil
      return
    end
    Maid.TrapESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "Traps", {ShowName = true, ChosenName = "Trap", ShowDistance = true, ShowChams = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Trap_ESP_Color"].Color}, {ConfirmTarget = function(_o7562)
      return _o7562.Name == "TrapVisual" and _o7562:IsA("BasePart")
    end, GetPosition = function(_o7563)
        return _o7563.Position
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Trap_ESP_Color"].Color
        end}, true)
  end}, "WriteHere")
  Sections[_o7548]:ColorPicker({Name = "Trap ESP Color", Default = Color3.fromRGB(245, 140, 66), Callback = function(_o7564)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Perk Automation.lua"] = function(...)
  local _o7565 = "Perk Automation"
  Sections[_o7565]:Toggle({Name = "Enable Auto Perk", KeybindEnabled = true, Default = false, Callback = function(_o7566)
    if not _o7566 then
      Utility:KillMaidInstance("AutoUsePerk")
      Utility:KillMaidInstance("AutoUsePerkKnives")
      return
    end
    local _o7567 = {}
    Maid.AutoUsePerkKnives = Services.CollectionService:GetInstanceAddedSignal("ThrowingKnife"):Connect(function(_o7568)
      _o7567[_o7568] = {Spawned = os.clock(), Start = MurderLibrary:GetKnifeStart(_o7568)}
    end)
    Maid.AutoUsePerk = task.spawn(function()
      local _o7569, _o7570, _o7571
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Perk"].State do
        local _o7572 = false
        repeat
          local _o7573, _o7574, _o7575 = NonomyLibrary:ReturnFeatures(), MurderLibrary:GetEquippedPerk(), Utility:GetHumanoidRootPart()
          if _o7574 ~= _o7569 then
            _o7569, _o7570, _o7571 = _o7574, _o7574 and _o7574:GetAttribute("LastUse"), nil
          elseif _o7574 and _o7574:GetAttribute("LastUse") ~= _o7570 then
            _o7570, _o7571 = _o7574:GetAttribute("LastUse"), os.clock()
          end
          if not _o7574 or not _o7575 or not MurderLibrary:CheckIfAlive() or not _o7573["Allowed_Perks"]:IsSelected(_o7574.Name) or not MurderLibrary:IsPerkReady(_o7574, _o7571, _o7573["Keep_Charges"]:GetValue()) then
            task.wait(0.25)
            _o7572 = true
            break
          end
          local _o7576 = _o7573["Use_Conditions"]
          local _o7577 = _o7576:IsSelected("When Ready") and "ready"
          if not _o7577 and _o7576:IsSelected("Enemy Nearby") then
            for _o7578, _o7579 in ipairs(MurderLibrary:GetAlivePlayers()) do
              local _o7580 = _o7579.Character and _o7579.Character:FindFirstChild("HumanoidRootPart")
              if _o7580 and not MurderLibrary:IsTeammate(_o7579) and (_o7580.Position - _o7575.Position).Magnitude <= _o7573["Enemy_Distance"]:GetValue() then
                _o7577 = _o7579.Name .. " is nearby"
                break
              end
            end
          end
          if not _o7577 and _o7576:IsSelected("Knife Incoming") then
            for _o7581, _o7582 in pairs(_o7567) do
              local _o7583 = false
              repeat
                if not _o7581.Parent then
                  _o7567[_o7581] = nil
                  _o7583 = true
                  break
                end
                local _o7584 = _o7581:GetAttribute("Direction")
                _o7582.Start = _o7582.Start or MurderLibrary:GetKnifeStart(_o7581)
                if typeof(_o7584) ~= "Vector3" or not _o7582.Start then
                  _o7583 = true
                  break
                end
                local _o7585, _o7586 = MurderLibrary:GetKnifeThreat(_o7582.Start, _o7584.Unit, _o7581:GetAttribute("ThrowSpeed") or 96, os.clock() - _o7582.Spawned, _o7575.Position)
                if _o7585 and _o7585 <= 8 and _o7586 <= 1 then
                  _o7577 = "a knife is incoming"
                  break
                end
                _o7583 = true
              until true
              if not _o7583 then
                break
              end
            end
          end
          if _o7577 then
            MurderLibrary:ActivatePerk()
            _o7571 = os.clock()
            if _o7573["Notify_On_Perk_Use"].State then
              Utility:Notify(false, "Used " .. _o7574.Name .. ", " .. _o7577 .. ".")
            end
            task.wait(0.5)
          end
          task.wait(0.10000000000000001)
          _o7572 = true
        until true
        if not _o7572 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7565]:CheckBox({Name = "Notify On Perk Use", Default = false, Callback = function(_o7587)
  end}, "WriteHere")
  Sections[_o7565]:Slider({Name = "Enemy Distance", Default = 25, Minimum = 5, Maximum = 100, DisplayMethod = "Round", Callback = function(_o7588)
  end}, "WriteHere")
  Sections[_o7565]:Slider({Name = "Keep Charges", Default = 0, Minimum = 0, Maximum = 4, DisplayMethod = "Round", Callback = function(_o7589)
  end}, "WriteHere")
  Sections[_o7565]:Dropdown({Name = "Use Conditions", Search = false, Multi = true, Required = true, Options = {"When Ready", "Enemy Nearby", "Knife Incoming"}, Default = {"Enemy Nearby", "Knife Incoming"}, Callback = function(_o7590)
  end}, "WriteHere")
  Sections[_o7565]:Dropdown({Name = "Allowed Perks", Search = false, Multi = true, Required = true, Options = MurderLibrary:GetActivePerkNames(), Default = MurderLibrary:GetActivePerkNames(), Callback = function(_o7591)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Role Notifier.lua"] = function(...)
  local _o7592 = "Role Notifier"
  Sections[_o7592]:Toggle({Name = "Enable Role Notifier", KeybindEnabled = true, Default = false, Callback = function(_o7593)
    if not _o7593 then
      Utility:KillMaidInstance("RoleNotifier")
      return
    end
    Maid.RoleNotifier = task.spawn(function()
      local _o7594, _o7595, _o7596 = false, false, false
      while NonomyLibrary:ReturnFeatures()["Enable_Role_Notifier"].State and task.wait(NonomyLibrary:ReturnFeatures()["Role_Check_Interval"]:GetValue()) do
        local _o7597, _o7598, _o7599 = NonomyLibrary:ReturnFeatures(), MurderLibrary:GetRole("Murderer"), MurderLibrary:GetRole("Sheriff")
        if _o7598 and _o7598 ~= _o7594 and _o7597["Announce_Murderer"].State then
          Utility:Notify(false, "Murderer: " .. _o7598)
        end
        if _o7599 and _o7599 ~= _o7595 then
          _o7596 = false
          if _o7597["Announce_Sheriff"].State then
            Utility:Notify(false, "Sheriff: " .. _o7599)
          end
        end
        if _o7599 and not _o7596 then
          local _o7600 = MurderLibrary:FindTargetByName(_o7599)
          if not _o7600 or not MurderLibrary:CheckIfAlive(_o7600) then
            _o7596 = true
            if _o7597["Announce_Sheriff_Death"].State then
              Utility:Notify(false, "The Sheriff (" .. _o7599 .. ") is dead.")
            end
          end
        end
        _o7594 = _o7598
        _o7595 = _o7599
      end
    end)
  end}, "WriteHere")
  Sections[_o7592]:CheckBox({Name = "Announce Murderer", Default = true, Callback = function(_o7601)
  end}, "WriteHere")
  Sections[_o7592]:CheckBox({Name = "Announce Sheriff", Default = true, Callback = function(_o7602)
  end}, "WriteHere")
  Sections[_o7592]:CheckBox({Name = "Announce Sheriff Death", Default = true, Callback = function(_o7603)
  end}, "WriteHere")
  Sections[_o7592]:Slider({Name = "Role Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 1, Callback = function(_o7604)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Round Control.lua"] = function(...)
  local _o7605 = "Round Control"
  Sections[_o7605]:Label({Text = "Info: Ends the round once your coin bag is full or you die."})
  Sections[_o7605]:Divider()
  Sections[_o7605]:Toggle({Name = "Enable Auto End Round", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o7606)
    if not _o7606 then
      Utility:KillMaidInstance("AutoEndRound")
      return
    end
    Maid.AutoEndRound = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_End_Round"].State and task.wait(NonomyLibrary:ReturnFeatures()["End_Round_Interval"]:GetValue()) do
        local _o7607 = false
        repeat
          local _o7608 = NonomyLibrary:ReturnFeatures()
          if _o7608["Require_Coin_Farm"].State and not _o7608["Enable_Coin_Collection"].State then
            _o7607 = true
            break
          end
          if MurderLibrary:CheckIfAlive() and not MurderLibrary:IsBagFull() or TrollLibrary.IsAttaching() then
            _o7607 = true
            break
          end
          if MurderLibrary:GetPlayerByRole() == "Murderer" then
            local _o7609 = Utility:GetHumanoid()
            if _o7609 then
              _o7609.Health = 0
            end
            task.wait(1)
            _o7607 = true
            break
          end
          local _o7610 = MurderLibrary:GetRole("Murderer")
          local _o7611 = _o7610 and MurderLibrary:FindTargetByName(_o7610)
          if _o7611 then
            TrollLibrary.FlingPlayer(_o7611)
          end
          _o7607 = true
        until true
        if not _o7607 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7605]:CheckBox({Name = "Require Coin Farm", PremiumFeature = true, Default = true, Callback = function(_o7612)
  end}, "WriteHere")
  Sections[_o7605]:Slider({Name = "End Round Interval", PremiumFeature = true, DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.10000000000000001, Callback = function(_o7613)
  end}, "WriteHere")
  Sections[_o7605]:Divider()
  Sections[_o7605]:Button({Name = "End Round", KeybindEnabled = true, PremiumFeature = true, Callback = function()
    if MurderLibrary:GetPlayerByRole() == "Murderer" then
      local _o7614 = Utility:GetHumanoid()
      if _o7614 then
        _o7614.Health = 0
      end
      return
    end
    local _o7615 = MurderLibrary:GetRole("Murderer")
    local _o7616 = _o7615 and MurderLibrary:FindTargetByName(_o7615)
    if not _o7616 then
      Utility:Notify(false, "No murderer found.")
      return
    end
    TrollLibrary.FlingPlayer(_o7616)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Round Info.lua"] = function(...)
  local _o7617 = "Round Info"
  Sections[_o7617]:Toggle({Name = "Enable Round Info", KeybindEnabled = true, Default = false, Callback = function(_o7618)
    if not _o7618 then
      Utility:KillMaidInstance("RoundInfo")
      Utility:KillMaidInstance("RoundInfoLabel")
      return
    end
    Maid.RoundInfoLabel = ScreenLibrary.TextLabel.Create({Id = "MurderRoundInfo", Text = "", TextSize = NonomyLibrary:ReturnFeatures()["Round_Info_Text_Size"]:GetValue(), Font = Enum.Font.GothamBold, ZIndex = 60})
    Maid.RoundInfo = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Round_Info"].State do
        local _o7619, _o7620 = NonomyLibrary:ReturnFeatures(), MurderLibrary:GetAllPlayersRole()
        local _o7621, _o7622, _o7623, _o7624 = MurderLibrary:GetRoleSummary(_o7620), MurderLibrary:GetRoundTimeLeft(), MurderLibrary:GetGameMode(_o7620), {}
        if _o7619["Show_Timer"].State and _o7622 then
          table.insert(_o7624, "Time Left: " .. MurderLibrary:FormatTime(_o7622))
        end
        if _o7619["Show_Game_Mode"].State and _o7623 then
          table.insert(_o7624, "Mode: " .. _o7623)
        end
        if _o7619["Show_Roles"].State then
          local _o7625 = {}
          for _o7626 in pairs(_o7621.Roles) do
            table.insert(_o7625, _o7626)
          end
          table.sort(_o7625)
          for _o7627, _o7628 in ipairs(_o7625) do
            local _o7629 = _o7621.Roles[_o7628]
            table.insert(_o7624, _o7629.Total == 1 and _o7628 .. ": " .. _o7629.Names[1] or string.format("%s: %d/%d alive", _o7628, _o7629.Alive, _o7629.Total))
          end
        end
        if _o7619["Show_Alive_Count"].State and _o7621.Total > 0 then
          table.insert(_o7624, string.format("Alive: %d/%d", _o7621.Alive, _o7621.Total))
        end
        if #_o7624 == 0 then
          table.insert(_o7624, "Waiting for the round")
        end
        local _o7630 = _o7619["Round_Info_Text_Size"]:GetValue()
        local _o7631, _o7632 = MurderLibrary:GetOverlayPlacement(Utility:OptionSelected(_o7619["Overlay_Position"]:GetOptions()), _o7630 * 18, #_o7624 * _o7630 * 1.25 + 8)
        if Maid.RoundInfoLabel then
          Maid.RoundInfoLabel.Edit({Text = table.concat(_o7624, "\n"), TextSize = _o7630, TextColor = _o7619["Round_Info_Color"].Color, Position = _o7631, Size = _o7632})
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o7617]:CheckBox({Name = "Show Timer", Default = true, Callback = function(_o7633)
  end}, "WriteHere")
  Sections[_o7617]:CheckBox({Name = "Show Game Mode", Default = true, Callback = function(_o7634)
  end}, "WriteHere")
  Sections[_o7617]:CheckBox({Name = "Show Roles", Default = true, Callback = function(_o7635)
  end}, "WriteHere")
  Sections[_o7617]:CheckBox({Name = "Show Alive Count", Default = true, Callback = function(_o7636)
  end}, "WriteHere")
  Sections[_o7617]:Slider({Name = "Text Size", Default = 18, Minimum = 12, Maximum = 32, DisplayMethod = "Round", Callback = function(_o7637)
  end}, "Round_Info_Text_Size")
  Sections[_o7617]:Dropdown({Name = "Overlay Position", Search = false, Multi = false, Required = true, Options = {"Top", "Top Left", "Top Right", "Bottom Left", "Bottom Right"}, Default = 1, Callback = function(_o7638)
  end}, "WriteHere")
  Sections[_o7617]:ColorPicker({Name = "Text Color", Default = Color3.fromRGB(255, 255, 255), Callback = function(_o7639)
  end}, "Round_Info_Color")
end
_o7263["Games/Murder Mystery 2/Features/Server Hop.lua"] = function(...)
  local _o7640 = "Server Hop"
  Sections[_o7640]:Toggle({Name = "Enable Auto Server Hop", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o7641)
    if not _o7641 then
      Utility:KillMaidInstance("ServerHop")
      return
    end
    Maid.ServerHop = task.spawn(function()
      local _o7642 = os.clock()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Server_Hop"].State and task.wait(NonomyLibrary:ReturnFeatures()["Hop_Check_Interval"]:GetValue()) do
        local _o7643 = NonomyLibrary:ReturnFeatures()
        local _o7644, _o7645, _o7646, _o7647 = _o7643["Hop_Requirement"], #Services.Players:GetPlayers(), math.floor(os.clock() - _o7642), nil
        if _o7644:IsSelected("Low Players") and _o7645 <= _o7643["Min_Players"]:GetValue() then
          _o7647 = "Low Players (" .. _o7645 .. ")"
        elseif _o7644:IsSelected("Time Passed") and _o7646 >= _o7643["Time_To_Hop"]:GetValue() then
          _o7647 = "Time Passed (" .. _o7646 .. "s)"
        end
        if _o7647 then
          Utility:AutoLoadTeleportOnce()
          Utility:Notify(false, "Hopping servers: " .. _o7647)
          MurderLibrary:HopServer(game.JobId)
          task.wait(10)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7640]:Slider({Name = "Hop Check Interval", PremiumFeature = true, DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 5, Callback = function(_o7648)
  end}, "WriteHere")
  Sections[_o7640]:Slider({Name = "Time To Hop", PremiumFeature = true, DisplayMethod = "Round", Minimum = 60, Maximum = 3600, Default = 300, Callback = function(_o7649)
  end}, "WriteHere")
  Sections[_o7640]:Slider({Name = "Min Players", PremiumFeature = true, DisplayMethod = "Round", Minimum = 1, Maximum = 12, Default = 3, Callback = function(_o7650)
  end}, "WriteHere")
  Sections[_o7640]:Dropdown({Name = "Hop Requirement", PremiumFeature = true, Search = false, Multi = true, Required = true, Options = {"Low Players", "Time Passed"}, Default = {"Low Players"}, Callback = function(_o7651)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Trap Protection.lua"] = function(...)
  local _o7652 = "Trap Protection"
  Sections[_o7652]:Toggle({Name = "Enable No Trap", KeybindEnabled = true, Default = false, Callback = function(_o7653)
    if not _o7653 then
      Utility:KillMaidInstance("AntiTrapWatch")
      Utility:KillMaidInstance("AntiTrapHit")
      Utility:KillMaidInstance("AntiTrapRestore")
      return
    end
    local _o7654, _o7655, _o7656, _o7657 = Services.ReplicatedStorage:WaitForChild("TrapSystem"), NonomyLibrary:ReturnFeatures(), {}, {}
    Maid.AntiTrapRestore = function()
      for _o7658 in pairs(_o7656) do
        _o7658.CanTouch = true
      end
      for _o7659, _o7660 in ipairs(_o7657) do
        pcall(function()
          _o7660:Enable()
        end)
      end
    end
    if _o7655["Prevent_Trigger"].State then
      for _o7661, _o7662 in ipairs(MurderLibrary:GetTraps()) do
        for _o7663, _o7664 in ipairs(MurderLibrary:GetTrapParts(_o7662)) do
          if _o7664.CanTouch then
            _o7664.CanTouch = false
            _o7656[_o7664] = true
          end
        end
      end
      Maid.AntiTrapWatch = Services.Workspace.DescendantAdded:Connect(function(_o7665)
        if _o7665.Name ~= "TrapVisual" then
          return
        end
        task.defer(function()
          for _o7666, _o7667 in ipairs(_o7665.Parent and MurderLibrary:GetTrapParts(_o7665.Parent) or {}) do
            if _o7667.CanTouch then
              _o7667.CanTouch = false
              _o7656[_o7667] = true
            end
          end
        end)
      end)
    end
    if _o7655["Skip_Slowdown"].State then
      for _o7668, _o7669 in ipairs(getconnections(_o7654.TrapHitLocal.OnClientEvent)) do
        local _o7670 = _o7669.Function and debug.info(_o7669.Function, "s")
        if _o7670 and string.find(_o7670, "TrapScriptClient", 1, true) then
          _o7669:Disable()
          table.insert(_o7657, _o7669)
        end
      end
    end
    Maid.AntiTrapHit = _o7654.TrapHitLocal.OnClientEvent:Connect(function(_o7671, _o7672)
      local _o7673 = _o7672 and _o7672.Character
      local _o7674, _o7675 = _o7673 and _o7673:FindFirstChildOfClass("Humanoid"), _o7671 and _o7671:FindFirstChild("TrapVisual")
      if #_o7657 > 0 and _o7675 and _o7673 and _o7673:FindFirstChild("HumanoidRootPart") then
        local _o7676, _o7677 = _o7674 and _o7674.WalkSpeed, _o7674 and _o7674.JumpPower
        _o7675.CFrame = CFrame.new(_o7673.HumanoidRootPart.Position.X, _o7675.Position.Y, _o7673.HumanoidRootPart.Position.Z) * _o7675.CFrame.Rotation
        _o7675.Transparency = 0
        _o7654.TrapReplicate:FireServer(_o7671, _o7675.CFrame)
        task.delay(0.10000000000000001, function()
          if _o7674 and _o7674.WalkSpeed < 1 then
            _o7674.WalkSpeed = _o7676
            _o7674.JumpPower = _o7677
          end
        end)
      end
      if NonomyLibrary:ReturnFeatures()["Notify_When_Trapped"].State then
        Utility:Notify(false, #_o7657 > 0 and "You hit a trap and skipped the slowdown." or "You hit a trap.")
      end
    end)
  end}, "WriteHere")
  Sections[_o7652]:CheckBox({Name = "Prevent Trigger", Default = true, Callback = function(_o7678)
  end}, "WriteHere")
  Sections[_o7652]:CheckBox({Name = "Skip Slowdown", Default = true, Callback = function(_o7679)
  end}, "WriteHere")
  Sections[_o7652]:CheckBox({Name = "Notify When Trapped", Default = true, Callback = function(_o7680)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Unlock All.lua"] = function(...)
  local _o7681 = "Unlock All"
  Sections[_o7681]:Toggle({Name = "Enable Unlock All", KeybindEnabled = true, Default = false, Callback = function(_o7682)
    if not _o7682 then
      Utility:KillMaidInstance("UnlockAllVisuals")
      Utility:KillMaidInstance("UnlockAllHarvest")
      Utility:KillMaidInstance("UnlockAllStuckKnife")
      Utility:KillMaidInstance("UnlockAllEquipButtons")
      Utility:Notify(false, "Rejoin to restore your real inventory and weapons.")
      return
    end
    local _o7683, _o7684, _o7685 = require(Services.ReplicatedStorage:WaitForChild("Database"):WaitForChild("Sync")), MurderLibrary:GetProfileData(), NonomyLibrary:ReturnFeatures()["Unlock_Categories"]:GetOptions()
    if (_o7685.Guns or _o7685.Knives) and not MurderLibrary:GetMeshData() then
      Utility:Notify(false, "Weapon data failed to download, so guns and knives were skipped. Toggle again to retry.")
      _o7685.Guns = false
      _o7685.Knives = false
    end
    local _o7686, _o7687, _o7688 = {Gun = _o7685.Guns, Knife = _o7685.Knives}, {}, 0
    for _o7689, _o7690 in pairs(_o7683.Item) do
      if type(_o7690) == "table" and _o7686[_o7690.ItemType] then
        if MurderLibrary:GetWeaponMeshInfo(_o7689) then
          table.insert(_o7687, _o7689)
        else
          _o7688 = _o7688 + 1
        end
      end
    end
    local _o7691 = MurderLibrary:FillOwned(_o7684.Weapons, _o7687)
    if _o7685.Emotes then
      local _o7692 = {}
      for _o7693, _o7694 in pairs(_o7683.Emotes) do
        if type(_o7694) == "table" and _o7694.Name then
          table.insert(_o7692, _o7693)
        end
      end
      _o7691 = _o7691 + MurderLibrary:FillOwned(_o7684.Emotes, _o7692, true)
      Services.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Inventory"):WaitForChild("InventoryDataChanged"):Fire("Emotes")
    end
    task.spawn(MurderLibrary.RefreshInventoryUI, MurderLibrary, _o7684)
    if _o7685.Guns or _o7685.Knives then
      Maid.UnlockAllEquipButtons = MurderLibrary:TrackInventoryEquipButtons(_o7684, function()
        MurderLibrary:ApplyEquippedMeshes()
      end)
      Maid.UnlockAllVisuals = task.spawn(function()
        while NonomyLibrary:ReturnFeatures()["Enable_Unlock_All"].State do
          MurderLibrary:ApplyEquippedMeshes()
          task.wait(NonomyLibrary:ReturnFeatures()["Mesh_Refresh_Interval"]:GetValue())
        end
      end)
      Maid.UnlockAllHarvest = task.spawn(function()
        local _o7695 = {Knife = "DisplayRefKnife", Gun = "DisplayRefGun"}
        while NonomyLibrary:ReturnFeatures()["Enable_Unlock_All"].State and task.wait(NonomyLibrary:ReturnFeatures()["Weapon_Harvest_Interval"]:GetValue()) do
          local _o7696, _o7697 = NonomyLibrary:ReturnFeatures()["Collect_Missing_Weapons"].State and MurderLibrary:GetAllPlayersRole(), 0
          for _o7698, _o7699 in pairs(type(_o7696) == "table" and _o7696 or {}) do
            local _o7700 = Services.Players:FindFirstChild(_o7698)
            local _o7701 = _o7700 and _o7700 ~= Utility:GetPlayer() and _o7700.Character
            for _o7702, _o7703 in pairs(_o7695) do
              local _o7704 = type(_o7699) == "table" and _o7699[_o7702]
              local _o7705, _o7706 = _o7704 and _o7683.Item[_o7704], _o7701 and _o7701:FindFirstChild(_o7703)
              if _o7686[_o7702] and type(_o7705) == "table" and _o7705.ItemType == _o7702 and _o7706 and _o7706.Value and not MurderLibrary:GetWeaponMeshInfo(_o7704) and MurderLibrary:StoreHarvestedMesh(_o7704, _o7706.Value) then
                _o7697 = _o7697 + MurderLibrary:FillOwned(_o7684.Weapons, {_o7704})
              end
            end
          end
          if _o7697 > 0 then
            task.spawn(MurderLibrary.RefreshInventoryUI, MurderLibrary, _o7684)
            Utility:Notify(false, "Unlocked " .. _o7697 .. " more weapons seen in this server.")
          end
        end
      end)
    end
    if _o7685.Knives then
      Maid.UnlockAllStuckKnife = Services.Workspace.ChildAdded:Connect(function(_o7707)
        if not _o7707:IsA("BasePart") or _o7707.Name ~= "StuckKnife" or not MurderLibrary:GetKnifeTool() then
          return
        end
        local _o7708, _o7709 = _o7707:WaitForChild("Mesh", 2), MurderLibrary:GetWeaponMeshInfo(_o7684.Weapons.Equipped.Knife)
        local _o7710 = _o7709 and MurderLibrary:GetRenderScale(_o7709)
        if _o7708 and _o7708:IsA("SpecialMesh") and _o7710 then
          _o7708.MeshId = _o7709.MeshId
          _o7708.TextureId = _o7709.TextureId
          _o7708.Scale = _o7710
        end
      end)
    end
    Utility:Notify(false, "Unlocked " .. _o7691 .. " items. Select one in your inventory to equip it.")
    if _o7688 > 0 then
      Utility:Notify(false, _o7688 .. " weapons have no mesh data yet. They unlock once someone in your server uses them.")
    end
  end}, "WriteHere")
  Sections[_o7681]:CheckBox({Name = "Collect Missing Weapons", Default = true, Callback = function(_o7711)
  end}, "WriteHere")
  Sections[_o7681]:Slider({Name = "Mesh Refresh Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.29999999999999999, Callback = function(_o7712)
  end}, "WriteHere")
  Sections[_o7681]:Slider({Name = "Weapon Harvest Interval", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 10, Default = 3, Callback = function(_o7713)
  end}, "WriteHere")
  Sections[_o7681]:Dropdown({Name = "Unlock Categories", Search = false, Multi = true, Required = true, Options = {"Guns", "Knives", "Emotes"}, Default = {"Guns", "Knives", "Emotes"}, Callback = function(_o7714)
  end}, "WriteHere")
end
_o7263["Games/Murder Mystery 2/Features/Zombie Mode.lua"] = function(...)
  local _o7715 = "Zombie Mode"
  Sections[_o7715]:Toggle({Name = "Enable Auto Infect", KeybindEnabled = true, Default = false, Callback = function(_o7716)
    if not _o7716 then
      Utility:KillMaidInstance("AutoInfect")
      Utility:KillMaidInstance("AutoInfectTween")
      return
    end
    Maid.AutoInfect = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Infect"].State do
        local _o7717 = false
        repeat
          local _o7718, _o7719 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart()
          if not _o7719 or MurderLibrary:GetGameMode(MurderLibrary:GetAllPlayersRole()) ~= "Zombies" or MurderLibrary:GetTargetRole(Utility:GetPlayer()) ~= "Zombie" or not MurderLibrary:CheckIfAlive() then
            task.wait(0.5)
            _o7717 = true
            break
          end
          local _o7720 = MurderLibrary:GetNearestEnemy(_o7718["Infect_Range"]:GetValue())
          local _o7721, _o7722 = _o7720 and _o7720.Character:FindFirstChild("HumanoidRootPart"), _o7720 and _o7720.Character:FindFirstChildOfClass("Humanoid")
          if not _o7721 or not _o7722 then
            task.wait(0.20000000000000001)
            _o7717 = true
            break
          end
          MurderLibrary:EquipKnife()
          local _o7723 = _o7718["Infect_Offset"]:GetValue()
          if Utility:OptionSelected(_o7718["Infect_Approach"]:GetOptions()) == "Tween" then
            local _o7724 = MurderLibrary:GotoPosition(_o7721.Position - _o7721.CFrame.LookVector * _o7723, _o7718["Infect_Tween_Speed"]:GetValue())
            if _o7724 then
              Maid.AutoInfectTween = _o7724
              _o7724:Play()
              local _o7725 = os.clock()
              repeat
                task.wait()
              until _o7724.PlaybackState ~= Enum.PlaybackState.Playing or os.clock() - _o7725 > 3
            end
          end
          local _o7726 = os.clock()
          while NonomyLibrary:ReturnFeatures()["Enable_Auto_Infect"].State and _o7721.Parent and _o7722.Health > 0 and not MurderLibrary:IsTeammate(_o7720) and os.clock() - _o7726 < _o7718["Infect_Chase_Time"]:GetValue() do
            if _o7718["Stick_To_Target"].State or Utility:OptionSelected(_o7718["Infect_Approach"]:GetOptions()) == "Teleport" then
              _o7719.CFrame = CFrame.new(_o7721.Position - _o7721.CFrame.LookVector * _o7723, _o7721.Position)
            end
            MurderLibrary:StabKnife(_o7721)
            task.wait(_o7718["Infect_Stab_Delay"]:GetValue())
          end
          task.wait(0.10000000000000001)
          _o7717 = true
        until true
        if not _o7717 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7715]:CheckBox({Name = "Stick To Target", Default = true, Callback = function(_o7727)
  end}, "WriteHere")
  Sections[_o7715]:Slider({Name = "Infect Range", Default = 150, Minimum = 10, Maximum = 500, DisplayMethod = "Round", Callback = function(_o7728)
  end}, "WriteHere")
  Sections[_o7715]:Slider({Name = "Stab Delay", Default = 0.20000000000000001, Minimum = 0.10000000000000001, Maximum = 1, DisplayMethod = "Hundredths", Callback = function(_o7729)
  end}, "Infect_Stab_Delay")
  Sections[_o7715]:Slider({Name = "Chase Time", Default = 4, Minimum = 1, Maximum = 10, DisplayMethod = "Tenths", Callback = function(_o7730)
  end}, "Infect_Chase_Time")
  Sections[_o7715]:Slider({Name = "Behind Offset", Default = 3, Minimum = 1, Maximum = 6, DisplayMethod = "Tenths", Callback = function(_o7731)
  end}, "Infect_Offset")
  Sections[_o7715]:Slider({Name = "Tween Speed", Default = 60, Minimum = 20, Maximum = 150, DisplayMethod = "Round", Callback = function(_o7732)
  end}, "Infect_Tween_Speed")
  Sections[_o7715]:Dropdown({Name = "Approach Method", Search = false, Multi = false, Required = true, Options = {"Teleport", "Tween"}, Default = 1, Callback = function(_o7733)
  end}, "Infect_Approach")
  Sections[_o7715]:Divider()
  Sections[_o7715]:Toggle({Name = "Enable Auto Defend", KeybindEnabled = true, Default = false, Callback = function(_o7734)
    if not _o7734 then
      Utility:KillMaidInstance("AutoDefend")
      return
    end
    Maid.AutoDefend = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Defend"].State do
        local _o7735 = false
        repeat
          local _o7736, _o7737 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
          local _o7738 = _o7737 and _o7737:FindFirstChild("HumanoidRootPart")
          if not _o7738 or MurderLibrary:GetGameMode(MurderLibrary:GetAllPlayersRole()) ~= "Zombies" or MurderLibrary:GetTargetRole(Utility:GetPlayer()) ~= "Survivor" or not MurderLibrary:CheckIfAlive() then
            task.wait(0.5)
            _o7735 = true
            break
          end
          if _o7736["Keep_Distance"].State then
            local _o7739 = MurderLibrary:GetNearestEnemy(_o7736["Defend_Safe_Distance"]:GetValue())
            local _o7740 = _o7739 and _o7739.Character:FindFirstChild("HumanoidRootPart")
            if _o7740 then
              local _o7741 = MurderLibrary:GetSafeRetreatPosition(_o7738.Position, _o7740.Position, _o7736["Defend_Retreat_Distance"]:GetValue(), {_o7737, _o7739.Character})
              if _o7741 then
                _o7738.CFrame = CFrame.new(_o7741, _o7741 + _o7738.CFrame.LookVector * Vector3.new(1, 0, 1))
              end
            end
          end
          local _o7742 = MurderLibrary:GetNearestEnemy(_o7736["Defend_Range"]:GetValue(), _o7736["Require_Line_Of_Sight"].State)
          local _o7743 = _o7742 and MurderLibrary:GetAimedCFrame(_o7742, _o7736["Defend_Prediction"]:GetValue())
          if _o7743 and MurderLibrary:GetGunTool() then
            MurderLibrary:ShootGun(_o7743)
            task.wait(_o7736["Defend_Shot_Delay"]:GetValue())
          else
            task.wait(0.10000000000000001)
          end
          _o7735 = true
        until true
        if not _o7735 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7715]:CheckBox({Name = "Require Line Of Sight", Default = true, Callback = function(_o7744)
  end}, "WriteHere")
  Sections[_o7715]:CheckBox({Name = "Keep Distance", Default = true, Callback = function(_o7745)
  end}, "WriteHere")
  Sections[_o7715]:Slider({Name = "Defend Range", Default = 100, Minimum = 10, Maximum = 300, DisplayMethod = "Round", Callback = function(_o7746)
  end}, "WriteHere")
  Sections[_o7715]:Slider({Name = "Shot Delay", Default = 0.5, Minimum = 0.20000000000000001, Maximum = 2, DisplayMethod = "Hundredths", Callback = function(_o7747)
  end}, "Defend_Shot_Delay")
  Sections[_o7715]:Slider({Name = "Shot Prediction", Default = 0.10000000000000001, Minimum = 0, Maximum = 0.5, DisplayMethod = "Hundredths", Callback = function(_o7748)
  end}, "Defend_Prediction")
  Sections[_o7715]:Slider({Name = "Safe Distance", Default = 15, Minimum = 5, Maximum = 50, DisplayMethod = "Round", Callback = function(_o7749)
  end}, "Defend_Safe_Distance")
  Sections[_o7715]:Slider({Name = "Retreat Distance", Default = 25, Minimum = 10, Maximum = 60, DisplayMethod = "Round", Callback = function(_o7750)
  end}, "Defend_Retreat_Distance")
end
_o7263["Games/Murder Mystery 2/Library/MurderLibrary.lua"] = function(...)
  local _o7751, _o7752, _o7753, _o7754, _o7755, _o7756 = {}, nil, 0, nil, {}, nil
  local function _o7757(_o7758, _o7759)
    local _o7760 = _o7758 and _o7758:FindFirstChild("HumanoidRootPart")
    if not _o7760 then
      return nil
    end
    return _o7760.Position + _o7760.AssemblyLinearVelocity * (_o7759 or 0)
  end
  local function _o7761(_o7762)
    if not _o7762 or type(_o7762) ~= "table" then
      return nil
    end
    if _o7762.Props then
      local _o7763 = _o7762.Props.MeshId or _o7762.Props.MeshID
      if _o7763 and _o7763 ~= "" then
        return {MeshId = _o7763, TextureId = _o7762.Props.TextureId or _o7762.Props.TextureID or "", Scale = _o7762.Props.Scale or Vector3.new(1, 1, 1), Size = _o7762.Props.Size or Vector3.new(0.044999999999999998, 0.044999999999999998, 0.044999999999999998), IsMeshPart = _o7762.Class == "MeshPart"}
      end
    end
    if type(_o7762.Display) == "table" then
      for _o7764, _o7765 in ipairs(_o7762.Display) do
        local _o7766 = _o7761(_o7765)
        if _o7766 then
          if type(_o7762.Display[1]) == "table" and _o7762.Display[1].Props then
            _o7766.Size = _o7762.Display[1].Props.Size or _o7766.Size
          end
          return _o7766
        end
      end
    end
    if type(_o7762.Model) == "table" and _o7762.Model.Props then
      local _o7767 = _o7762.Model.Props
      local _o7768 = _o7767.MeshId or _o7767.MeshID
      if _o7768 and _o7768 ~= "" then
        return {MeshId = _o7768, TextureId = _o7767.TextureId or _o7767.TextureID or "", Scale = Vector3.new(1, 1, 1), Size = _o7767.Size or Vector3.new(0.044999999999999998, 0.044999999999999998, 0.044999999999999998), IsMeshPart = true}
      end
      for _o7769, _o7770 in ipairs(type(_o7762.Model.Children) == "table" and _o7762.Model.Children or {}) do
        local _o7771 = type(_o7770) == "table" and _o7770.Class ~= "MeshPart" and _o7761(_o7770)
        if _o7771 then
          _o7771.Size = _o7767.Size or _o7771.Size
          return _o7771
        end
      end
    end
    return nil
  end
  local function _o7772(_o7773)
    if _o7755[_o7773] == nil then
      local _o7774, _o7775 = pcall(function()
        return Services.AssetService:CreateMeshPartAsync(_o7773)
      end)
      _o7755[_o7773] = _o7774 and _o7775 and _o7775.MeshSize or false
    end
    return _o7755[_o7773] or nil
  end
  local function _o7776()
    if _o7754 then
      return _o7754
    end
    local _o7777, _o7778 = pcall(function()
      return isfile(_o7751.HarvestedMeshPath) and Services.HttpService:JSONDecode(readfile(_o7751.HarvestedMeshPath))
    end)
    _o7754 = _o7777 and type(_o7778) == "table" and _o7778 or {}
    return _o7754
  end
  local function _o7779(_o7780)
    if not _o7780 or not _o7780:IsA("BasePart") then
      return nil
    end
    local _o7781 = _o7780:FindFirstChildOfClass("SpecialMesh")
    local _o7782 = _o7781 and _o7781.MeshId or _o7780:IsA("MeshPart") and _o7780.MeshId
    if not _o7782 or _o7782 == "" then
      return nil
    end
    local _o7783 = _o7781 and _o7781.Scale or Vector3.new(1, 1, 1)
    return {MeshId = _o7782, TextureId = _o7781 and _o7781.TextureId or _o7780.TextureID, Scale = {_o7783.X, _o7783.Y, _o7783.Z}, Size = {_o7780.Size.X, _o7780.Size.Y, _o7780.Size.Z}, IsMeshPart = _o7781 == nil}
  end
  local function _o7784(_o7785, _o7786, _o7787)
    if not _o7785 or not _o7786 or not _o7786.MeshId then
      return false
    end
    local _o7788 = _o7785:FindFirstAncestorOfClass("Tool")
    if _o7788 and _o7787 == "Gun" then
      if _o7786.MeshId:find("79401392") then
        _o7788.Grip = CFrame.fromMatrix(Vector3.new(0, -0.69999998799999996, -0.30000001199999998), Vector3.new(1, 0, 0), Vector3.new(0, 0, 1), Vector3.new(0, -1, 0))
      elseif _o7786.MeshId:find("6600918074") then
        _o7788.Grip = CFrame.new(1, -0.35999998799999999, 1.1999999999999999e-007, 0, 0, 1, 0, 1, 0, -1, 0, 0)
      else
        _o7788.Grip = CFrame.fromMatrix(Vector3.new(0, -0.5, 0.69999999999999996), Vector3.new(1, 0, 0), Vector3.new(0, 1, 0), Vector3.new(0, 0, 1))
      end
    end
    if _o7785:IsA("MeshPart") then
      local _o7789 = _o7785:FindFirstChildOfClass("SpecialMesh")
      if _o7789 then
        _o7789:Destroy()
      end
      _o7785.Size = _o7786.Size
      _o7785.MeshId = _o7786.MeshId
      _o7785.TextureID = _o7786.TextureId
    else
      local _o7790 = _o7751:GetRenderScale(_o7786)
      if not _o7790 then
        return false
      end
      local _o7791 = _o7785:FindFirstChildOfClass("SpecialMesh")
      if not _o7791 then
        _o7791 = Instance.new("SpecialMesh")
        _o7791.Name = "Mesh"
        _o7791.Parent = _o7785
      end
      _o7785.Size = _o7786.Size
      _o7791.MeshId = _o7786.MeshId
      _o7791.TextureId = _o7786.TextureId
      _o7791.Scale = _o7790
    end
    return true
  end
  local function _o7792(_o7793, _o7794)
    local _o7795 = _o7794 and _o7794:FindFirstChild("HumanoidRootPart")
    if not _o7795 then
      return false
    end
    local _o7796 = RaycastParams.new()
    _o7796.FilterDescendantsInstances = {Utility:GetCharacterTimeout(), _o7794}
    _o7796.FilterType = Enum.RaycastFilterType.Exclude
    return Services.Workspace:Raycast(_o7793, _o7795.Position - _o7793, _o7796) == nil
  end
  function _o7751.GetAllPlayersRole(_o7797)
    if not _o7756 then
      local _o7798 = Services.ReplicatedStorage:FindFirstChild("Modules")
      local _o7799 = _o7798 and _o7798:FindFirstChild("CurrentRoundClient")
      local _o7800, _o7801 = pcall(function()
        return _o7799 and require(_o7799)
      end)
      _o7756 = _o7800 and type(_o7801) == "table" and _o7801 or nil
    end
    return _o7756 and _o7756.PlayerData or nil
  end
  function _o7751.GetRole(_o7802, _o7803)
    local _o7804 = _o7802:GetAllPlayersRole()
    if not _o7804 then
      return false
    end
    for _o7805, _o7806 in pairs(_o7804) do
      if _o7806.Role == _o7803 then
        return _o7805
      end
    end
    return false
  end
  function _o7751.GetPlayerByRole(_o7807, _o7808)
    local _o7809 = _o7807:GetAllPlayersRole()
    local _o7810 = _o7809 and _o7809[_o7808 or Utility:GetPlayer().Name]
    if _o7810 and _o7810.Role then
      return _o7810.Role
    end
    return false
  end
  _o7751.RoleTeams = {Innocent = "Innocents", Sheriff = "Innocents", Hero = "Innocents", Murderer = "Murderer", Zombie = "Zombies", Survivor = "Survivors", Freezer = "Freezers", Runner = "Runners"}
  _o7751.FreeForAllRoles = {Assassin = true}
  function _o7751.GetTargetRole(_o7811, _o7812)
    local _o7813, _o7814
    if type(_o7812) == "table" then
      _o7813, _o7814 = _o7812.Name, _o7812.Character
    elseif typeof(_o7812) == "Instance" then
      if _o7812:IsA("Player") then
        _o7813, _o7814 = _o7812.Name, _o7812.Character
      else
        local _o7815 = Services.Players:GetPlayerFromCharacter(_o7812)
        _o7813, _o7814 = _o7815 and _o7815.Name or _o7812.Name, _o7812
      end
    end
    if _o7814 and _o7814:GetAttribute("Zombie") == true then
      return "Zombie"
    end
    return _o7813 and _o7811:GetPlayerByRole(_o7813) or nil
  end
  function _o7751.IsTeammate(_o7816, _o7817)
    local _o7818, _o7819 = _o7816:GetTargetRole(Utility:GetPlayer()), _o7816:GetTargetRole(_o7817)
    if not _o7818 or not _o7819 or _o7751.FreeForAllRoles[_o7818] then
      return false
    end
    return (_o7751.RoleTeams[_o7818] or _o7818) == (_o7751.RoleTeams[_o7819] or _o7819)
  end
  _o7751.RoleColors = {Murderer = Color3.fromRGB(245, 66, 66), Sheriff = Color3.fromRGB(66, 114, 245), Hero = Color3.fromRGB(245, 212, 66), Innocent = Color3.fromRGB(89, 184, 61), Survivor = Color3.fromRGB(40, 120, 120), Zombie = Color3.fromRGB(40, 120, 40), Freezer = Color3.fromRGB(110, 190, 245), Runner = Color3.fromRGB(245, 160, 66), Assassin = Color3.fromRGB(190, 66, 245)}
  function _o7751.GetPlayerColor(_o7820, _o7821)
    local _o7822 = _o7820:GetTargetRole(_o7821)
    return _o7822 and _o7820.RoleColors[_o7822] or Color3.fromRGB(255, 255, 255)
  end
  function _o7751.IsBot(_o7823, _o7824)
    if typeof(_o7824) ~= "Instance" or not _o7824:IsA("Model") or _o7824.Parent ~= Services.Workspace then
      return false
    end
    if Services.Players:GetPlayerFromCharacter(_o7824) then
      return false
    end
    if not _o7824:FindFirstChildOfClass("Humanoid") or not _o7824:FindFirstChild("HumanoidRootPart") then
      return false
    end
    local _o7825 = _o7823:GetAllPlayersRole()
    return _o7825 ~= nil and _o7825[_o7824.Name] ~= nil
  end
  function _o7751.GetBots(_o7826)
    local _o7827 = {}
    for _o7828, _o7829 in ipairs(Services.Workspace:GetChildren()) do
      if _o7826:IsBot(_o7829) and _o7829:FindFirstChildOfClass("Humanoid").Health > 0 then
        table.insert(_o7827, {Name = _o7829.Name, Character = _o7829, IsBot = true})
      end
    end
    return _o7827
  end
  function _o7751.FindTargetByName(_o7830, _o7831)
    local _o7832 = Services.Players:FindFirstChild(_o7831)
    if _o7832 then
      return _o7832
    end
    local _o7833 = Services.Workspace:FindFirstChild(_o7831)
    if _o7830:IsBot(_o7833) then
      return {Name = _o7833.Name, Character = _o7833, IsBot = true}
    end
    return nil
  end
  function _o7751.CheckIfAlive(_o7834, _o7835)
    if type(_o7835) == "table" and _o7835.IsBot == true then
      local _o7836 = _o7835.Character and _o7835.Character:FindFirstChildOfClass("Humanoid")
      return _o7836 ~= nil and _o7836.Health > 0
    end
    local _o7837 = _o7834:GetAllPlayersRole()
    if not _o7835 then
      _o7835 = Utility:GetPlayer()
    end
    local _o7838 = _o7837 and _o7837[_o7835.Name]
    if _o7838 then
      local _o7839 = not _o7838.Killed and not _o7838.Dead
      return _o7839
    end
    return false
  end
  function _o7751.FindCoins(_o7840)
    return Services.Workspace:FindFirstChild("CoinContainer", true) and Services.Workspace:FindFirstChild("CoinContainer", true):GetChildren() or false
  end
  function _o7751.VerifyCoin(_o7841, _o7842)
    if not _o7842 or not _o7842.Parent or not _o7841:FindCoins() then
      return false
    end
    return true
  end
  function _o7751.CanPickUpCoin(_o7843, _o7844)
    local _o7845 = _o7844:FindFirstChild("CoinVisual")
    if not _o7845 or _o7845:GetAttribute("Collected") then
      return false
    end
    return true
  end
  function _o7751.SortCoinsByDistance(_o7846, _o7847, _o7848)
    local _o7849 = {}
    for _o7850, _o7851 in pairs(_o7847) do
      if _o7851 and _o7851.Position then
        table.insert(_o7849, {Coin = _o7851, Distance = (_o7851.Position - _o7848).Magnitude})
      end
    end
    table.sort(_o7849, function(_o7852, _o7853)
      return _o7852.Distance < _o7853.Distance
    end)
    local _o7854 = {}
    for _o7855, _o7856 in ipairs(_o7849) do
      table.insert(_o7854, _o7856.Coin)
    end
    return _o7854
  end
  function _o7751.IsBagFull(_o7857)
    local _o7858, _o7859 = Utility:GetUserInterface().MainGUI, false
    for _o7860, _o7861 in pairs(_o7858:GetDescendants()) do
      if _o7861.Name == "Full" and _o7861.Visible then
        _o7859 = true
      end
    end
    return _o7859
  end
  function _o7751.GotoPosition(_o7862, _o7863, _o7864)
    local _o7865 = Utility:GetHumanoidRootPart()
    while not _o7865 do
      task.wait(0.5)
      _o7865 = Utility:GetHumanoidRootPart()
    end
    local _o7866 = _o7865.Position
    local _o7867 = (_o7866 - _o7863).Magnitude
    local _o7868 = TweenInfo.new(_o7867 / _o7864, Enum.EasingStyle.Linear)
    _o7865 = Utility:GetHumanoidRootPart()
    if not _o7865 then
      return
    end
    local _o7869 = Services.TweenService:Create(_o7865, _o7868, {CFrame = CFrame.new(_o7863)})
    return _o7869
  end
  function _o7751.GetGunTool(_o7870)
    local _o7871, _o7872 = Utility:GetCharacterTimeout(), Utility:GetUserBackpack()
    return _o7871 and _o7871:FindFirstChild("Gun") or _o7872 and _o7872:FindFirstChild("Gun")
  end
  function _o7751.GetKnifeTool(_o7873)
    local _o7874, _o7875 = Utility:GetCharacterTimeout(), Utility:GetUserBackpack()
    return _o7874 and _o7874:FindFirstChild("Knife") or _o7875 and _o7875:FindFirstChild("Knife")
  end
  function _o7751.ShootGun(_o7876, _o7877)
    local _o7878 = _o7876:GetGunTool()
    if not _o7878 then
      return false
    end
    if _o7878.Parent == Utility:GetUserBackpack() then
      _o7876:EquipGun()
      task.wait(0.14999999999999999)
      _o7878 = Utility:GetCharacterTimeout() and Utility:GetCharacterTimeout():FindFirstChild("Gun")
      if not _o7878 then
        return false
      end
    end
    local _o7879 = _o7878:FindFirstChild("Shoot")
    if not _o7879 then
      return false
    end
    local _o7880 = Utility:GetHumanoidRootPart()
    if not _o7880 then
      return false
    end
    local _o7881 = _o7880:FindFirstChild("GunRaycastAttachment")
    local _o7882 = _o7881 and _o7881.WorldCFrame or _o7880.CFrame
    _o7879:FireServer(_o7882, _o7877)
    return true
  end
  function _o7751.ThrowKnife(_o7883, _o7884)
    local _o7885 = Utility:GetCharacterTimeout() and Utility:GetCharacterTimeout():FindFirstChild("Knife")
    if not _o7885 then
      return false
    end
    local _o7886, _o7887 = _o7885:FindFirstChild("Events"), _o7885:FindFirstChild("Handle")
    if not _o7886 or not _o7887 then
      return false
    end
    _o7886.KnifeThrown:FireServer(_o7887.CFrame, _o7884)
    return true
  end
  function _o7751.StabKnife(_o7888, _o7889)
    local _o7890 = Utility:GetCharacterTimeout() and Utility:GetCharacterTimeout():FindFirstChild("Knife")
    if not _o7890 then
      return false
    end
    local _o7891 = _o7890:FindFirstChild("Events")
    if not _o7891 then
      return false
    end
    _o7891.KnifeStabbed:FireServer()
    if _o7889 then
      _o7891.HandleTouched:FireServer(_o7889)
    end
    return true
  end
  _o7751.WinReasons = {Innocent = {Time = true, MurdererDied = true, MurdererLeft = true, InnocentsEscaped = true}, Hero = {Time = true, MurdererDied = true, MurdererLeft = true}, Sheriff = {MurdererDied = true, MurdererLeft = true, SheriffWin = true}, Murderer = {MurdererWin = true}, Assassin = {PlayerWon = true}, Zombie = {ZombiesWin = true}, Survivor = {SurvivorsWin = true, Time = true}, Freezer = {FreezersWin = true}, Runner = {RunnersWin = true, Time = true}}
  function _o7751.IsRoundWin(_o7892, _o7893, _o7894, _o7895)
    local _o7896 = _o7751.WinReasons[_o7894]
    return _o7893 and _o7896 ~= nil and _o7896[_o7895] == true
  end
  function _o7751.HopServer(_o7897, _o7898)
    local _o7899 = Utility:FindBestServer(game.PlaceId, {Method = "Random", ExcludeJobId = _o7898, MaxPages = 2})
    return pcall(function()
      if _o7899 then
        Services.TeleportService:TeleportToPlaceInstance(game.PlaceId, _o7899, Utility:GetPlayer())
      else
        Services.TeleportService:Teleport(game.PlaceId, Utility:GetPlayer())
      end
    end)
  end
  function _o7751.FindDroppedGun(_o7900)
    return Services.Workspace:FindFirstChild("GunDrop", true)
  end
  function _o7751.GetRenderScale(_o7901, _o7902)
    if not _o7902.IsMeshPart then
      return _o7902.Scale
    end
    local _o7903 = _o7772(_o7902.MeshId)
    if not _o7903 or _o7903.X <= 0 or _o7903.Y <= 0 or _o7903.Z <= 0 then
      return nil
    end
    return _o7902.Size / _o7903
  end
  function _o7751.GetMeshData(_o7904)
    if _o7752 then
      return _o7752
    end
    if _o7753 > 0 and tick() - _o7753 < 60 then
      return nil
    end
    local _o7905, _o7906 = pcall(function()
      return loadstring(Utility:ExecuteHTTPGet("https://gist.githubusercontent.com/kennumi/672a5879328181f73292e1ff4e6b2734/raw/e9b60eaf0c9237d7ecd5a3e3a9b5ce779de3e2e6/MM2", false, 30))()
    end)
    if _o7905 and type(_o7906) == "table" then
      _o7752 = _o7906
      _o7753 = 0
    else
      _o7753 = tick()
    end
    return _o7752
  end
  _o7751.HarvestedMeshPath = Utility.Storage:DataPath("Murder Mystery 2", "WeaponMeshes.json")
  function _o7751.StoreHarvestedMesh(_o7907, _o7908, _o7909)
    local _o7910 = _o7779(_o7909)
    if not _o7908 or not _o7910 then
      return false
    end
    local _o7911 = _o7776()
    _o7911[_o7908] = _o7910
    pcall(function()
      if not isfolder(Utility.Storage:DataPath("Murder Mystery 2")) then
        makefolder(Utility.Storage:DataPath("Murder Mystery 2"))
      end
      writefile(_o7751.HarvestedMeshPath, Services.HttpService:JSONEncode(_o7911))
    end)
    return true
  end
  function _o7751.GetWeaponMeshInfo(_o7912, _o7913)
    if not _o7913 then
      return nil
    end
    local _o7914 = _o7912:GetMeshData()
    local _o7915 = _o7914 and _o7914[_o7913]
    local _o7916 = _o7915 and _o7761(_o7915)
    if _o7916 then
      return _o7916
    end
    local _o7917 = _o7776()[_o7913]
    if not _o7917 then
      return nil
    end
    return {MeshId = _o7917.MeshId, TextureId = _o7917.TextureId or "", Scale = Vector3.new(table.unpack(_o7917.Scale)), Size = Vector3.new(table.unpack(_o7917.Size)), IsMeshPart = _o7917.IsMeshPart == true}
  end
  function _o7751.GetSafeRetreatPosition(_o7918, _o7919, _o7920, _o7921, _o7922)
    local _o7923 = Vector3.new(_o7919.X - _o7920.X, 0, _o7919.Z - _o7920.Z)
    _o7923 = _o7923.Magnitude > 0 and _o7923.Unit or Vector3.new(1, 0, 0)
    local _o7924 = RaycastParams.new()
    _o7924.FilterDescendantsInstances = _o7922 or {}
    _o7924.FilterType = Enum.RaycastFilterType.Exclude
    for _o7925, _o7926 in ipairs({0, 45, -45, 90, -90, 135, -135}) do
      local _o7927 = CFrame.Angles(0, math.rad(_o7926), 0):VectorToWorldSpace(_o7923)
      local _o7928 = Services.Workspace:Raycast(_o7919, _o7927 * _o7921, _o7924)
      local _o7929 = _o7928 and (_o7928.Position - _o7919).Magnitude - 3 or _o7921
      if _o7929 >= 15 then
        local _o7930 = _o7919 + _o7927 * _o7929
        local _o7931 = Services.Workspace:Raycast(_o7930 + Vector3.new(0, 5, 0), Vector3.new(0, -50, 0), _o7924)
        if _o7931 and (_o7930 - _o7920).Magnitude > (_o7919 - _o7920).Magnitude then
          return _o7931.Position + Vector3.new(0, 3, 0)
        end
      end
    end
    return nil
  end
  function _o7751.EquipKnife(_o7932)
    if not Utility:GetUserBackpack() or not Utility:GetUserBackpack():FindFirstChild("Knife") then
      return
    end
    local _o7933 = Utility:GetUserBackpack():FindFirstChild("Knife")
    if _o7933 then
      Utility:GetHumanoid():EquipTool(_o7933)
    end
    return true
  end
  function _o7751.EquipGun(_o7934)
    if not Utility:GetUserBackpack() or not Utility:GetUserBackpack():FindFirstChild("Gun") then
      return
    end
    local _o7935 = Utility:GetUserBackpack():FindFirstChild("Gun")
    if _o7935 then
      Utility:GetHumanoid():EquipTool(_o7935)
    end
    return true
  end
  function _o7751.GetBestTarget(_o7936, _o7937, _o7938, _o7939, _o7940, _o7941, _o7942)
    local _o7943 = Utility:GetHumanoidRootPart()
    if not _o7943 then
      return nil
    end
    local _o7944, _o7945, _o7946 = Services.Workspace.CurrentCamera, AimbotLibrary.GetAimOrigin(), {}
    for _o7947, _o7948 in ipairs(_o7936:GetAlivePlayers()) do
      local _o7949 = _o7948.Character:FindFirstChild("HumanoidRootPart")
      local _o7950 = _o7949 and (_o7949.Position - _o7943.Position).Magnitude
      if _o7950 and _o7950 <= _o7937 and not (_o7941 and _o7936:IsTeammate(_o7948)) then
        local _o7951, _o7952 = _o7944:WorldToViewportPoint(_o7949.Position)
        local _o7953 = (_o7945 - Vector2.new(_o7951.X, _o7951.Y)).Magnitude
        if (not _o7940 or _o7952 and _o7953 <= _o7940) and (not _o7939 or _o7792(_o7943.Position, _o7948.Character)) then
          table.insert(_o7946, {Target = _o7948, OnScreen = _o7952, ScreenDistance = _o7953, WorldDistance = _o7950})
        end
      end
    end
    for _o7954, _o7955 in ipairs(_o7938 or {}) do
      local _o7956 = _o7936:GetRole(_o7955)
      for _o7957, _o7958 in ipairs(_o7956 and _o7946 or {}) do
        if _o7958.Target.Name == _o7956 then
          return _o7958.Target
        end
      end
    end
    local _o7959
    for _o7960, _o7961 in ipairs(_o7946) do
      if _o7942 == "Distance" then
        if not _o7959 or _o7961.WorldDistance < _o7959.WorldDistance then
          _o7959 = _o7961
        end
      elseif _o7961.OnScreen and (not _o7959 or not _o7959.OnScreen or _o7961.ScreenDistance < _o7959.ScreenDistance) then
        _o7959 = _o7961
      elseif not _o7959 or not _o7959.OnScreen and _o7961.WorldDistance < _o7959.WorldDistance then
        _o7959 = _o7961
      end
    end
    return _o7959 and _o7959.Target or nil
  end
  function _o7751.GetSilentAimCFrame(_o7962, _o7963, _o7964, _o7965)
    if not _o7963 or not _o7963.Character then
      return nil
    end
    local _o7966, _o7967 = AimbotLibrary.GetSilentAimPoint(_o7963, _o7964, AimbotLibrary.GetAimOrigin(), false) or _o7757(_o7963.Character, 0), _o7963.Character:FindFirstChild("HumanoidRootPart")
    if not _o7966 or not _o7967 then
      return nil
    end
    return CFrame.new(_o7966 + _o7967.AssemblyLinearVelocity * (_o7965 or 0))
  end
  function _o7751.GetNearestEnemy(_o7968, _o7969, _o7970)
    local _o7971 = Utility:GetHumanoidRootPart()
    if not _o7971 then
      return nil
    end
    local _o7972, _o7973 = _o7969 or math.huge
    for _o7974, _o7975 in ipairs(_o7968:GetAlivePlayers()) do
      local _o7976 = _o7975.Character:FindFirstChild("HumanoidRootPart")
      local _o7977 = _o7976 and (_o7976.Position - _o7971.Position).Magnitude
      if _o7977 and _o7977 <= _o7972 and not _o7968:IsTeammate(_o7975) and (not _o7970 or _o7792(_o7971.Position, _o7975.Character)) then
        _o7973, _o7972 = _o7975, _o7977
      end
    end
    return _o7973, _o7973 and _o7972
  end
  function _o7751.GetClosestTarget(_o7978)
    local _o7979 = Utility:GetHumanoidRootPart()
    if not _o7979 then
      return nil
    end
    local _o7980, _o7981 = nil, math.huge
    for _o7982, _o7983 in ipairs(_o7978:GetAlivePlayers()) do
      local _o7984 = (_o7983.Character.HumanoidRootPart.Position - _o7979.Position).Magnitude
      if _o7984 < _o7981 then
        _o7981 = _o7984
        _o7980 = _o7983
      end
    end
    return _o7980
  end
  _o7751.TeleportTargets = {"Nearest Player", "Murderer", "Sheriff", "Gun Drop"}
  function _o7751.GetTeleportTargetCFrame(_o7985, _o7986, _o7987)
    if _o7986 == "Gun Drop" then
      local _o7988 = _o7985:FindDroppedGun()
      return _o7988 and (_o7988:IsA("Model") and _o7988:GetPivot() or _o7988.CFrame) or nil
    end
    local _o7989
    if _o7986 == "Nearest Player" then
      _o7989 = _o7985:GetClosestTarget()
    elseif _o7986 == "Sheriff" then
      local _o7990 = _o7985:GetRole("Sheriff") or _o7985:GetRole("Hero")
      _o7989 = _o7990 and _o7985:FindTargetByName(_o7990)
    else
      local _o7991 = _o7985:GetRole(_o7986)
      _o7989 = _o7991 and _o7985:FindTargetByName(_o7991)
    end
    local _o7992 = _o7989 and _o7989.Character and _o7989.Character:FindFirstChild("HumanoidRootPart")
    return _o7992 and _o7992.CFrame * CFrame.new(0, 0, _o7987 or 3) or nil
  end
  function _o7751.GetAimedCFrame(_o7993, _o7994, _o7995)
    local _o7996 = _o7757(_o7994 and _o7994.Character, _o7995)
    return _o7996 and CFrame.new(_o7996) or nil
  end
  function _o7751.GetAlivePlayers(_o7997)
    local _o7998 = {}
    for _o7999, _o8000 in ipairs(Utility:GetAllPlayers()) do
      if _o8000.Character and _o7997:CheckIfAlive(_o8000) then
        local _o8001, _o8002 = _o8000.Character:FindFirstChild("HumanoidRootPart"), _o8000.Character:FindFirstChild("Humanoid")
        if _o8001 and _o8002 and _o8002.Health > 0 then
          table.insert(_o7998, _o8000)
        end
      end
    end
    for _o8003, _o8004 in ipairs(_o7997:GetBots()) do
      table.insert(_o7998, _o8004)
    end
    return _o7998
  end
  function _o7751.FillOwned(_o8005, _o8006, _o8007, _o8008)
    if not _o8006 or type(_o8006.Owned) ~= "table" then
      return 0
    end
    local _o8009 = 0
    if _o8008 then
      for _o8010 in pairs(_o8006.Owned) do
        if type(_o8010) ~= "number" then
          _o8006.Owned[_o8010] = nil
        end
      end
      for _o8011, _o8012 in ipairs(_o8007) do
        if not table.find(_o8006.Owned, _o8012) then
          table.insert(_o8006.Owned, _o8012)
          _o8009 = _o8009 + 1
        end
      end
      return _o8009
    end
    for _o8013, _o8014 in ipairs(_o8007) do
      if not _o8006.Owned[_o8014] then
        _o8006.Owned[_o8014] = 1
        _o8009 = _o8009 + 1
      end
    end
    return _o8009
  end
  function _o7751.GetProfileData(_o8015)
    return require(Services.ReplicatedStorage:WaitForChild("Modules"):WaitForChild("ProfileData"))
  end
  function _o7751.RefreshInventoryUI(_o8016, _o8017)
    local _o8018, _o8019 = require(Services.ReplicatedStorage:WaitForChild("Modules"):WaitForChild("InventoryModule")), Utility:GetUserInterface():WaitForChild("MainGUI"):WaitForChild("Game")
    pcall(function()
      _o8018.MyInventory = _o8018.GenerateInventory(_o8019:WaitForChild("Inventory"), _o8017)
    end)
    pcall(_o8018.UpdateInventory, _o8019:WaitForChild("Inventory"), _o8018.MyInventory)
  end
  function _o7751.ApplyEquippedMeshes(_o8020)
    local _o8021, _o8022 = _o8020:GetProfileData(), Utility:GetCharacterTimeout()
    if not _o8022 then
      return
    end
    local _o8023, _o8024 = _o8021.Weapons.Equipped.Knife, _o8021.Weapons.Equipped.Gun
    for _o8025, _o8026 in ipairs(_o8022:GetChildren()) do
      if _o8026:IsA("Tool") then
        local _o8027, _o8028 = _o8026:FindFirstChild("Handle"), _o8026:GetAttribute("ItemType") or _o8026.Name
        if _o8027 then
          if _o8028 == "Knife" and _o8023 then
            _o7784(_o8027, _o8020:GetWeaponMeshInfo(_o8023), "Knife")
          elseif _o8028 == "Gun" and _o8024 then
            _o7784(_o8027, _o8020:GetWeaponMeshInfo(_o8024), "Gun")
          end
        end
      end
    end
    local _o8029 = _o8022:FindFirstChild("DisplayRefKnife")
    if _o8029 and _o8029.Value and _o8029.Value:IsA("BasePart") and _o8023 then
      _o7784(_o8029.Value, _o8020:GetWeaponMeshInfo(_o8023), "Knife")
    end
    local _o8030 = _o8022:FindFirstChild("DisplayRefGun")
    if _o8030 and _o8030.Value and _o8030.Value:IsA("BasePart") and _o8024 then
      _o7784(_o8030.Value, _o8020:GetWeaponMeshInfo(_o8024), "Gun")
    end
  end
  local function _o8031(_o8032, _o8033)
    local _o8034 = _o8032
    for _o8035 = 1, 6 do
      _o8034 = _o8034.Parent
      if not _o8034 then
        return nil
      end
      local _o8036 = _o8033.Item[_o8034.Name]
      if type(_o8036) == "table" and (_o8036.ItemType == "Knife" or _o8036.ItemType == "Gun") then
        return _o8034.Name, _o8036
      end
    end
    return nil
  end
  function _o7751.TrackInventoryEquipButtons(_o8037, _o8038, _o8039)
    local _o8040, _o8041, _o8042, _o8043 = require(Services.ReplicatedStorage:WaitForChild("Database"):WaitForChild("Sync")), Utility:GetUserInterface():WaitForChild("MainGUI"):WaitForChild("Game"), {}, {}
    local function _o8047(_o8044)
      if _o8043[_o8044] or not _o8044:IsA("GuiButton") or _o8044.Name ~= "ActionButton" then
        return
      end
      local _o8045, _o8046 = _o8031(_o8044, _o8040)
      if not _o8045 then
        return
      end
      _o8043[_o8044] = true
      table.insert(_o8042, _o8044.Activated:Connect(function()
        _o8038.Weapons.Equipped[_o8046.ItemType] = _o8045
        if _o8039 then
          task.spawn(_o8039)
        end
        pcall(_o8037.RefreshInventoryUI, _o8037, _o8038)
      end))
    end
    for _o8048, _o8049 in ipairs({"Inventory", "Inventory2"}) do
      local _o8050 = _o8041:FindFirstChild(_o8049)
      if _o8050 then
        for _o8051, _o8052 in ipairs(_o8050:GetDescendants()) do
          _o8047(_o8052)
        end
        table.insert(_o8042, _o8050.DescendantAdded:Connect(function(_o8053)
          task.defer(_o8047, _o8053)
        end))
      end
    end
    return {Disconnect = function()
      for _o8054, _o8055 in ipairs(_o8042) do
        _o8055:Disconnect()
      end
      table.clear(_o8042)
      table.clear(_o8043)
    end}
  end
  function _o7751.GetTraps(_o8056)
    local _o8057 = {}
    for _o8058, _o8059 in ipairs(Services.Workspace:GetDescendants()) do
      if _o8059.Name == "TrapVisual" and _o8059.Parent then
        table.insert(_o8057, _o8059.Parent)
      end
    end
    return _o8057
  end
  function _o7751.GetTrapParts(_o8060, _o8061)
    local _o8062 = _o8061:IsA("BasePart") and {_o8061} or {}
    for _o8063, _o8064 in ipairs(_o8061:GetDescendants()) do
      if _o8064:IsA("BasePart") then
        table.insert(_o8062, _o8064)
      end
    end
    return _o8062
  end
  function _o7751.GetKnifeStart(_o8065, _o8066)
    local _o8067 = _o8066:FindFirstChild("BladePosition")
    if _o8067 and _o8067:IsA("Attachment") then
      return _o8067.WorldPosition
    elseif _o8067 and _o8067:IsA("BasePart") then
      return _o8067.Position
    end
    return _o8066:IsA("BasePart") and _o8066.Position or nil
  end
  function _o7751.GetKnifeThrower(_o8068, _o8069)
    local _o8070 = _o8069:FindFirstChild("HandleLink")
    local _o8071 = _o8070 and _o8070.Value
    return _o8071 and _o8071:FindFirstAncestorWhichIsA("Model")
  end
  function _o7751.GetKnifeThreat(_o8072, _o8073, _o8074, _o8075, _o8076, _o8077)
    local _o8078 = _o8073 + _o8074 * _o8075 * _o8076
    local _o8079 = _o8077 - _o8078
    local _o8080 = _o8079:Dot(_o8074)
    if _o8080 < 0 then
      return nil
    end
    local _o8081 = _o8079 - _o8074 * _o8080
    return _o8081.Magnitude, _o8080 / _o8075, _o8081
  end
  function _o7751.GetDodgePosition(_o8082, _o8083, _o8084, _o8085, _o8086, _o8087)
    local _o8088 = _o8084:Cross(Vector3.yAxis)
    _o8088 = _o8088.Magnitude > 0.01 and _o8088.Unit or Vector3.xAxis
    local _o8089 = RaycastParams.new()
    _o8089.FilterDescendantsInstances = _o8087 or {}
    _o8089.FilterType = Enum.RaycastFilterType.Exclude
    local _o8090 = _o8086 and _o8086:Dot(_o8088) < 0 and {-1, 1} or {1, -1}
    for _o8091, _o8092 in ipairs(_o8090) do
      local _o8093 = _o8088 * _o8092 * _o8085
      if not Services.Workspace:Raycast(_o8083, _o8093, _o8089) and Services.Workspace:Raycast(_o8083 + _o8093 + Vector3.new(0, 3, 0), Vector3.new(0, -12, 0), _o8089) then
        return _o8083 + _o8093
      end
    end
    return nil
  end
  function _o7751.GetActivePerkNames(_o8094)
    local _o8095, _o8096 = require(Services.ReplicatedStorage:WaitForChild("Database"):WaitForChild("Sync")), {}
    for _o8097, _o8098 in pairs(_o8095.Perks) do
      if type(_o8098) == "table" and _o8098.Active then
        table.insert(_o8096, _o8097)
      end
    end
    table.sort(_o8096)
    return _o8096
  end
  function _o7751.GetEquippedPerk(_o8099)
    for _o8100, _o8101 in ipairs({Utility:GetCharacterTimeout(), Utility:GetPlayer():FindFirstChild("PlayerGui")}) do
      for _o8102, _o8103 in ipairs(_o8101 and _o8101:GetChildren() or {}) do
        if _o8103:HasTag("Perk") then
          return _o8103
        end
      end
    end
    return nil
  end
  function _o7751.IsPerkReady(_o8104, _o8105, _o8106, _o8107)
    if not _o8105 or _o8105:GetAttribute("Passive") then
      return false
    end
    local _o8108 = _o8105:GetAttribute("Charges")
    if _o8108 and _o8108 <= (_o8107 or 0) then
      return false
    end
    return os.clock() - (_o8106 or -math.huge) >= math.max(_o8105:GetAttribute("Cooldown") or 0, _o8105:GetAttribute("ActiveTime") or 0)
  end
  function _o7751.ActivatePerk(_o8109)
    local _o8110 = require(Services.ReplicatedStorage:WaitForChild("ClientServices"):WaitForChild("PerkService"))
    _o8110:ActivatePerk()
  end
  _o7751.OverlayPositions = {["Top"] = {X = 0.5, XOffset = 0, Y = 0, YOffset = 70}, ["Top Left"] = {X = 0, XOffset = 20, Y = 0, YOffset = 70}, ["Top Right"] = {X = 1, XOffset = -20, Y = 0, YOffset = 70}, ["Bottom Left"] = {X = 0, XOffset = 20, Y = 1, YOffset = -20}, ["Bottom Right"] = {X = 1, XOffset = -20, Y = 1, YOffset = -20}}
  function _o7751.GetOverlayPlacement(_o8111, _o8112, _o8113, _o8114)
    local _o8115 = _o7751.OverlayPositions[_o8112] or _o7751.OverlayPositions["Top"]
    return UDim2.new(_o8115.X, _o8115.XOffset + _o8113 * (0.5 - _o8115.X), _o8115.Y, _o8115.YOffset + _o8114 * (0.5 - _o8115.Y)), UDim2.new(0, _o8113, 0, _o8114)
  end
  function _o7751.GetMainEvent(_o8116)
    local _o8118, _o8119 = pcall(function()
      local _o8117 = require(Services.ReplicatedStorage:WaitForChild("SharedServices"):WaitForChild("EventInfoService"))
      return _o8117:GetMainEvent()
    end)
    return _o8118 and type(_o8119) == "table" and _o8119.Title and _o8119.EventStartInfo and _o8119 or nil
  end
  function _o7751.GetEventRemotes(_o8120, _o8121)
    local _o8122 = Services.ReplicatedStorage:FindFirstChild("Remotes") and Services.ReplicatedStorage.Remotes:FindFirstChild("Events")
    return _o8121 and _o8122 and _o8122:FindFirstChild(_o8121.Title .. "Remotes") or nil
  end
  function _o7751.GetEventData(_o8123, _o8124)
    local _o8125 = _o8123:GetProfileData()
    return _o8124 and _o8125 and _o8125[_o8124.Title] or nil
  end
  function _o7751.GetEventCurrency(_o8126, _o8127)
    local _o8128, _o8129 = _o8126:GetProfileData(), _o8127 and _o8127.EventStartInfo.CurrencyName
    return _o8129 and _o8128.Materials and _o8128.Materials.Owned[_o8129] or 0
  end
  function _o7751.GetClaimableTiers(_o8130, _o8131)
    local _o8132, _o8133, _o8134 = _o8131 and _o8131.EventStartInfo.BattlePass, _o8130:GetEventData(_o8131), {}
    if not _o8132 or not _o8133 then
      return _o8134
    end
    for _o8135 in pairs(_o8132.Rewards or {}) do
      local _o8136 = tonumber(_o8135)
      if _o8136 and _o8136 <= (_o8133.CurrentTier or 0) and not (_o8133.ClaimedRewards and _o8133.ClaimedRewards[_o8135]) then
        table.insert(_o8134, _o8135)
      end
    end
    table.sort(_o8134, function(_o8137, _o8138)
      return tonumber(_o8137) < tonumber(_o8138)
    end)
    return _o8134
  end
  function _o7751.ClaimEventTier(_o8139, _o8140, _o8141)
    local _o8142 = _o8139:GetEventRemotes(_o8140)
    local _o8143 = _o8142 and _o8142:FindFirstChild("ClaimBattlePassReward")
    if not _o8143 then
      return false
    end
    _o8143:FireServer(_o8141)
    return true
  end
  function _o7751.GetAffordableTiers(_o8144, _o8145, _o8146)
    local _o8147, _o8148 = _o8145 and _o8145.EventStartInfo.BattlePass, _o8144:GetEventData(_o8145)
    if not _o8147 or not _o8148 or not _o8147.TierCost or _o8147.TierCost <= 0 then
      return 0
    end
    local _o8149 = _o8144:GetEventCurrency(_o8145) - (_o8146 or 0)
    return math.max(0, math.min(math.floor(_o8149 / _o8147.TierCost), (_o8147.TotalTiers or 0) - (_o8148.CurrentTier or 0)))
  end
  function _o7751.BuyEventTiers(_o8150, _o8151, _o8152, _o8153)
    local _o8154 = _o8150:GetEventRemotes(_o8151)
    local _o8155, _o8156 = _o8154 and _o8154:FindFirstChild("BuyBattlePassTiers"), _o8150:GetEventData(_o8151)
    if not _o8155 or not _o8156 or _o8152 <= 0 or _o8152 > _o8150:GetAffordableTiers(_o8151, _o8153) then
      return false
    end
    _o8156.CurrentTier = _o8156.CurrentTier + _o8152
    _o8155:FireServer(_o8152)
    return true
  end
  function _o7751.CanBuyEventFinalReward(_o8157, _o8158, _o8159)
    local _o8160, _o8161 = _o8158 and _o8158.EventStartInfo.BattlePass, _o8157:GetEventData(_o8158)
    return _o8160 ~= nil and _o8161 ~= nil and _o8160.FinalRewardCost ~= nil and (_o8161.CurrentTier or 0) >= (_o8160.TotalTiers or math.huge) and _o8157:GetEventCurrency(_o8158) - (_o8159 or 0) >= _o8160.FinalRewardCost
  end
  function _o7751.BuyEventFinalReward(_o8162, _o8163, _o8164)
    local _o8165 = _o8162:GetEventRemotes(_o8163)
    local _o8166, _o8167 = _o8165 and _o8165:FindFirstChild("BuyBattlePassFinalReward"), _o8162:GetEventData(_o8163)
    if not _o8166 or not _o8162:CanBuyEventFinalReward(_o8163, _o8164) then
      return false
    end
    _o8167.FinalRewardClaimAmount = (_o8167.FinalRewardClaimAmount or 0) + 1
    _o8166:FireServer()
    return true
  end
  function _o7751.GetEventRecipeNames(_o8168)
    local _o8169, _o8170 = _o8168:GetMainEvent(), {}
    for _o8171 in pairs(_o8169 and _o8169.EventStartInfo.CraftingRecipes or {}) do
      table.insert(_o8170, _o8171)
    end
    table.sort(_o8170)
    return _o8170
  end
  function _o7751.CanCraftEventRecipe(_o8172, _o8173, _o8174)
    local _o8175, _o8176, _o8177 = _o8173 and _o8173.EventStartInfo.CraftingRecipes and _o8173.EventStartInfo.CraftingRecipes[_o8174], _o8172:GetEventData(_o8173), _o8172:GetProfileData()
    if not _o8175 or not _o8176 or _o8176.Crafted and _o8176.Crafted[_o8174] then
      return false
    end
    for _o8178, _o8179 in ipairs(_o8175.Input or {}) do
      local _o8180 = _o8177[_o8179.ItemType]
      if not _o8180 or not _o8180.Owned or (_o8180.Owned[_o8179.ItemID] or 0) < _o8179.Amount then
        return false
      end
    end
    return true
  end
  function _o7751.CraftEventRecipe(_o8181, _o8182, _o8183)
    local _o8184 = _o8181:GetEventRemotes(_o8182)
    local _o8185 = _o8184 and _o8184:FindFirstChild("CraftRecipe")
    if not _o8185 or not _o8181:CanCraftEventRecipe(_o8182, _o8183) then
      return false
    end
    _o8185:FireServer(_o8183)
    return true
  end
  function _o7751.GetEventQuestCheckpoint(_o8186, _o8187, _o8188, _o8189)
    local _o8190, _o8191 = _o8187 and _o8187.EventStartInfo.Quests and _o8187.EventStartInfo.Quests[_o8188], 0
    for _o8192, _o8193 in ipairs(_o8190 and _o8190.Quests or {}) do
      if _o8189 >= (_o8193.ChallengeAmount or math.huge) then
        _o8191 = _o8192
      end
    end
    return _o8191, _o8190 and _o8190.Quests and #_o8190.Quests or 0
  end
  function _o7751.GetRoundTimeLeft(_o8194)
    local _o8195 = Services.Workspace:FindFirstChild("RoundTimerPart")
    local _o8196 = _o8195 and _o8195:GetAttribute("Time")
    return _o8196 and _o8196 > 0 and _o8196 or nil
  end
  function _o7751.FormatTime(_o8197, _o8198)
    return string.format("%d:%02d", math.floor(_o8198 / 60), _o8198 % 60)
  end
  function _o7751.GetGameMode(_o8199, _o8200)
    local _o8201 = {}
    for _o8202, _o8203 in pairs(type(_o8200) == "table" and _o8200 or {}) do
      if type(_o8203) == "table" and _o8203.Role then
        _o8201[_o8203.Role] = true
      end
    end
    if _o8201.Zombie or _o8201.Survivor then
      return "Zombies"
    elseif _o8201.Freezer or _o8201.Runner then
      return "Freeze Tag"
    elseif _o8201.Assassin then
      return "Assassin"
    elseif _o8201.Murderer then
      return "Classic"
    end
    return nil
  end
  function _o7751.GetRoleSummary(_o8204, _o8205)
    local _o8206 = {Alive = 0, Total = 0, Roles = {}}
    for _o8207, _o8208 in pairs(type(_o8205) == "table" and _o8205 or {}) do
      if type(_o8208) == "table" and _o8208.Role then
        local _o8209, _o8210 = _o8206.Roles[_o8208.Role] or {Alive = 0, Total = 0, Names = {}}, not _o8208.Killed and not _o8208.Dead
        _o8206.Roles[_o8208.Role] = _o8209
        _o8209.Total = _o8209.Total + 1
        _o8206.Total = _o8206.Total + 1
        if _o8210 then
          _o8209.Alive = _o8209.Alive + 1
          _o8206.Alive = _o8206.Alive + 1
        end
        table.insert(_o8209.Names, _o8210 and _o8207 or _o8207 .. " (dead)")
      end
    end
    return _o8206
  end
  return _o7751
end
_o7263["Games/Murder Mystery 2/Loader.lua"] = function(...)
  return function(_o8211)
    local _o8212 = {MainTabGroup = _o8211:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o8211:TabGroup({Name = "Player"}), ThirdTabGroup = _o8211:TabGroup({Name = "Universal"}), FourthTabGroup = _o8211:TabGroup({Name = "Utilities"}), FifthTabGroup = _o8211:TabGroup({Name = "Settings"})}
    local _o8213 = {Weapons = _o8212.MainTabGroup:Tab({Name = "Weapons", Image = "rbxassetid://10734975486"}), AutoFarm = _o8212.MainTabGroup:Tab({Name = "Auto Farm", Image = "rbxassetid://10709811110"}), Utility = _o8212.MainTabGroup:Tab({Name = "Utility", Image = "rbxassetid://10723417608"}), Events = _o8212.MainTabGroup:Tab({Name = "Events", Image = "rbxassetid://10734966248"}), Player = _o8212.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o8212.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o8212.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Combat = _o8212.ThirdTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Universal = _o8212.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o8212.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o8212.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o8212.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o8212.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o8212.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o8212.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o8214 = {["Gun Silent Aim"] = _o8213.Weapons:Section({Side = "Left"}), ["Gun Automation"] = _o8213.Weapons:Section({Side = "Left"}), ["Knife Silent Aim"] = _o8213.Weapons:Section({Side = "Right"}), ["Knife Automation"] = _o8213.Weapons:Section({Side = "Right"}), ["Auto Farm Coins"] = _o8213.AutoFarm:Section({Side = "Left"}), ["Round Control"] = _o8213.AutoFarm:Section({Side = "Left"}), ["Auto Farm Wins"] = _o8213.AutoFarm:Section({Side = "Right"}), ["Server Hop"] = _o8213.AutoFarm:Section({Side = "Right"}), ["Knife Dodge"] = _o8213.Utility:Section({Side = "Left"}), ["Trap Protection"] = _o8213.Utility:Section({Side = "Left"}), ["Perk Automation"] = _o8213.Utility:Section({Side = "Left"}), ["Round Info"] = _o8213.Utility:Section({Side = "Right"}), ["Role Notifier"] = _o8213.Utility:Section({Side = "Right"}), ["Gun Drop"] = _o8213.Utility:Section({Side = "Right"}), ["Unlock All"] = _o8213.Utility:Section({Side = "Left"}), ["Event Battle Pass"] = _o8213.Events:Section({Side = "Left"}), ["Event Crafting"] = _o8213.Events:Section({Side = "Left"}), ["Zombie Mode"] = _o8213.Events:Section({Side = "Right"}), ["Event Quests"] = _o8213.Events:Section({Side = "Right"}), ["Client Movement"] = _o8213.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o8213.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o8213.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o8213.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Game Teleports"] = _o8213.Teleport:Section({Side = "Right"}), ["Waypoints"] = _o8213.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Perception Options"] = _o8213.Visuals:Section({Side = "Right"}), ["Extrasensory Perception"] = _o8213.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o8213.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o8213.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o8213.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Universal Aimbot"] = _o8213.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o8213.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Triggerbot"] = _o8213.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Aim Assist"] = _o8213.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Player Flinging"] = _o8213.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o8213.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o8213.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o8213.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o8213.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o8213.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o8213.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o8213.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o8213.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o8213.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o8213.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o8213.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o8213.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o8213.Server:Section({Side = "Left"}), ["Server Information"] = _o8213.Server:Section({Side = "Left"}), ["Player Information"] = _o8213.Server:Section({Side = "Left"}), ["Staff Watch"] = _o8213.Server:Section({Side = "Right"}), ["Server Logs"] = _o8213.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o8213.Server:Section({Side = "Right"}), ["Developer Mode"] = _o8213.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o8213.Debug:Section({Side = "Right"}), ["Log Reports"] = _o8213.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o8213.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o8213.Settings:Section({Side = "Right"})}
    return {TabGroups = _o8212, AvailableTabs = _o8213, Sections = _o8214}
  end
end
_o7263["Games/Murder Mystery 2/Pre.lua"] = function(...)
  getgenv().MurderLibrary = require("Games/Murder Mystery 2/Library/MurderLibrary.lua")
end
if type(_o7261) == "function" then
  _o7261(_o7263, _o7262, _o7264, _o7265)
end
return true
