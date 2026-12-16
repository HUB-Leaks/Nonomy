local _o6172 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o6173 = {}
local _o6174 = {}
local _o6175 = {["Games/Anime Adventures/Features/Auto Join.lua"] = "Auto Join", ["Games/Anime Adventures/Features/Auto Play.lua"] = "Auto Play", ["Games/Anime Adventures/Features/Dungeons.lua"] = "Dungeons", ["Games/Anime Adventures/Features/Humanizer.lua"] = "Humanizer", ["Games/Anime Adventures/Features/Macros.lua"] = "Macros", ["Games/Anime Adventures/Features/Match Automation.lua"] = "Match Automation", ["Games/Anime Adventures/Features/Party.lua"] = "Party", ["Games/Anime Adventures/Features/Rewards.lua"] = "Rewards", ["Games/Anime Adventures/Features/Summoning.lua"] = "Summoning", ["Games/Anime Adventures/Features/Trait Rolling.lua"] = "Trait Rolling", ["Games/Anime Adventures/Features/Unit Management.lua"] = "Unit Management", ["Games/Anime Adventures/Features/Webhooks.lua"] = "Webhooks"}
local _o6176 = {["Games/Anime Adventures/Features/Auto Join.lua"] = {}, ["Games/Anime Adventures/Features/Auto Play.lua"] = {}, ["Games/Anime Adventures/Features/Dungeons.lua"] = {}, ["Games/Anime Adventures/Features/Humanizer.lua"] = {}, ["Games/Anime Adventures/Features/Macros.lua"] = {}, ["Games/Anime Adventures/Features/Match Automation.lua"] = {}, ["Games/Anime Adventures/Features/Party.lua"] = {}, ["Games/Anime Adventures/Features/Rewards.lua"] = {}, ["Games/Anime Adventures/Features/Summoning.lua"] = {}, ["Games/Anime Adventures/Features/Trait Rolling.lua"] = {}, ["Games/Anime Adventures/Features/Unit Management.lua"] = {}, ["Games/Anime Adventures/Features/Webhooks.lua"] = {}}
_o6174["Games/Anime Adventures/Features/Auto Join.lua"] = function(...)
  local _o6177 = "Auto Join"
  Sections[_o6177]:Toggle({Name = "Auto Join", KeybindEnabled = true, Default = false, Callback = function(_o6178)
    Utility:KillMaidInstance("AutoJoin")
    if not _o6178 then
      return
    end
    Maid.AutoJoin = task.spawn(function()
      local _o6179, _o6180, _o6181 = nil, {}, os.clock()
      while NonomyLibrary:ReturnFeatures()["Auto_Join"].State do
        local _o6182 = false
        repeat
          task.wait(2)
          if not AnimeAdventuresLibrary:IsLobby() then
            _o6182 = true
            break
          end
          local _o6183 = NonomyLibrary:ReturnFeatures()["Auto_Dungeon"].State and (AnimeAdventuresLibrary:GetDungeonData()._started or NonomyLibrary:ReturnFeatures()["Start_Runs"].State and AnimeAdventuresLibrary:GetBalance("Item", "dungeon_key") > 0)
          if Maid.AutoSummonBusy or Maid.AutoEquipBusy or Maid.AutoFodderBusy or _o6183 or AnimeAdventuresLibrary:IsPartyMember() then
            _o6181 = os.clock()
            _o6182 = true
            break
          end
          if os.clock() - _o6181 < 10 then
            _o6182 = true
            break
          end
          local _o6184 = NonomyLibrary:ReturnFeatures()
          local _o6185 = _o6184["Join_Mode"]:GetSelected()
          if _o6185 == "Infinity Castle" then
            if AnimeAdventuresLibrary:IsCastleLocked() then
              if _o6179 ~= _o6185 then
                _o6179 = _o6185
                Utility:Notify("Auto Join", "Infinity Castle is still locked on this account.", 6)
              end
              _o6182 = true
              break
            end
            local _o6186 = AnimeAdventuresLibrary:GetCastleFloor()
            local _o6187 = AnimeAdventuresLibrary:GetCastleDifficulty(_o6186, _o6184["Join_Difficulty"]:GetSelected())
            Utility:Notify("Auto Join", "Starting Infinity Castle room " .. _o6186 .. " (" .. _o6187 .. ").", 5)
            Utility:AutoLoadTeleportOnce()
            Utility:QueueScript(GameLoading)
            AnimeAdventuresLibrary:Invoke("request_start_infinite_tower", _o6186, _o6187)
            task.wait(25)
            _o6182 = true
            break
          end
          if _o6185 == "Portal" then
            local _o6188 = AnimeAdventuresLibrary:GetOwnedRoom()
            if not _o6188 then
              local _o6189 = AnimeAdventuresLibrary:ChoosePortal(_o6184["Join_Portals"]:GetOptions(), _o6184["Skip_Challenges"]:GetOptions())
              if not _o6189 then
                if _o6179 ~= _o6185 then
                  _o6179 = _o6185
                  Utility:Notify("Auto Join", "No matching portals in your inventory, waiting.", 6)
                end
                _o6182 = true
                break
              end
              _o6179 = nil
              AnimeAdventuresLibrary:Invoke("use_portal", _o6189.Uuid, {friends_only = _o6184["Friends_Only"].State})
              local _o6190 = os.clock()
              repeat
                task.wait(0.5)
                _o6188 = AnimeAdventuresLibrary:GetOwnedRoom()
              until _o6188 or os.clock() - _o6190 > 10
              if not _o6188 then
                _o6182 = true
                break
              end
              Utility:Notify("Auto Join", "Opened " .. _o6189.Name .. " (" .. AnimeAdventuresLibrary:GetLevelName(_o6189.Level) .. ").", 5)
            end
            local _o6191 = os.clock()
            while os.clock() - _o6191 < _o6184["Party_Wait"]:GetValue() and #AnimeAdventuresLibrary:GetMissingPartyPlayers(_o6184["Party_Players"]:GetInput()) > 0 do
              task.wait(1)
            end
            task.wait(1 + math.random())
            Utility:AutoLoadTeleportOnce()
            Utility:QueueScript(GameLoading)
            AnimeAdventuresLibrary:Invoke("request_start_game", _o6188.Name)
            task.wait(25)
            _o6182 = true
            break
          end
          if AnimeAdventuresLibrary.PresetRoomModes[_o6185] then
            local _o6192, _o6193 = AnimeAdventuresLibrary:GetPresetRoom(_o6185, _o6184["Skip_Challenges"]:GetOptions(), _o6180)
            if not _o6192 then
              if _o6179 ~= _o6185 then
                _o6179 = _o6185
                Utility:Notify("Auto Join", "No " .. _o6185 .. " you can play right now, waiting.", 6)
              end
              _o6182 = true
              break
            end
            _o6179 = nil
            AnimeAdventuresLibrary:MoveToRoom(_o6192)
            task.wait(1 + math.random() * 0.5)
            Utility:AutoLoadTeleportOnce()
            Utility:QueueScript(GameLoading)
            if not AnimeAdventuresLibrary:Invoke("request_join_lobby", _o6192.Name) then
              _o6180[_o6193] = os.clock() + 300
              _o6182 = true
              break
            end
            Utility:Notify("Auto Join", "Joined " .. _o6185 .. " (" .. AnimeAdventuresLibrary:GetLevelName(_o6192.Level.Value) .. ").", 5)
            local _o6194 = os.clock()
            repeat
              task.wait(1)
            until os.clock() - _o6194 > 90 or _o6192.Teleporting.Value or not NonomyLibrary:ReturnFeatures()["Auto_Join"].State
            if _o6192.Teleporting.Value then
              task.wait(30)
              _o6182 = true
              break
            end
            AnimeAdventuresLibrary:Invoke("request_leave_lobby", _o6192.Name)
            _o6180[_o6193] = os.clock() + 60
            _o6182 = true
            break
          end
          local _o6195 = _o6184["Join_Difficulty"]:GetSelected()
          local _o6196, _o6197, _o6198 = AnimeAdventuresLibrary:GetJoinTarget(_o6185, _o6184["Join_World"]:GetSelected(), _o6184["Join_Act"]:GetSelected(), _o6184["Legend_World"]:GetSelected(), _o6184["Raid_World"]:GetSelected(), _o6195)
          _o6195 = _o6185 == "Infinite" and "Hard" or _o6198 or _o6195
          if not _o6196 or not AnimeAdventuresLibrary:IsLevelUnlocked(_o6196, _o6195) then
            if _o6179 ~= tostring(_o6196) .. _o6185 then
              _o6179 = tostring(_o6196) .. _o6185
              Utility:Notify("Auto Join", _o6196 and AnimeAdventuresLibrary:GetLevelName(_o6196) .. " is still locked on " .. _o6195 .. "." or "Nothing left to play in " .. _o6185 .. ".", 6)
            end
            _o6182 = true
            break
          end
          _o6179 = nil
          local _o6199 = AnimeAdventuresLibrary:GetOwnedRoom() or AnimeAdventuresLibrary:GetFreeRoom(_o6197)
          if not _o6199 then
            _o6182 = true
            break
          end
          if _o6199.Owner.Value ~= Utility:GetPlayer() then
            AnimeAdventuresLibrary:MoveToRoom(_o6199)
            task.wait(1 + math.random() * 0.5)
            if not AnimeAdventuresLibrary:Invoke("request_join_lobby", _o6199.Name) then
              _o6182 = true
              break
            end
            task.wait(0.80000000000000004 + math.random() * 0.5)
          end
          if _o6199.Level.Value ~= _o6196 and not AnimeAdventuresLibrary:Invoke("request_lock_level", _o6199.Name, _o6196, _o6184["Friends_Only"].State, _o6195) then
            AnimeAdventuresLibrary:Invoke("request_leave_lobby", _o6199.Name)
            _o6182 = true
            break
          end
          local _o6200 = os.clock()
          while os.clock() - _o6200 < _o6184["Party_Wait"]:GetValue() and #AnimeAdventuresLibrary:GetMissingPartyPlayers(_o6184["Party_Players"]:GetInput()) > 0 do
            task.wait(1)
          end
          task.wait(1)
          Utility:Notify("Auto Join", "Starting " .. AnimeAdventuresLibrary:GetLevelName(_o6196) .. " (" .. _o6195 .. ").", 5)
          Utility:AutoLoadTeleportOnce()
          Utility:QueueScript(GameLoading)
          AnimeAdventuresLibrary:Invoke("request_start_game", _o6199.Name)
          task.wait(25)
          _o6182 = true
        until true
        if not _o6182 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6177]:CheckBox({Name = "Friends Only", Default = true, Callback = function(_o6201)
  end}, "WriteHere")
  Sections[_o6177]:Dropdown({Name = "Join Mode", Search = false, Multi = false, Required = true, Options = AnimeAdventuresLibrary.JoinModes, Default = 1, Callback = function(_o6202)
  end}, "WriteHere")
  Sections[_o6177]:Dropdown({Name = "Join Difficulty", Search = false, Multi = false, Required = true, Options = {"Normal", "Hard"}, Default = 1, Callback = function(_o6203)
  end}, "WriteHere")
  Sections[_o6177]:Dropdown({Name = "Join World", Search = true, Multi = false, Required = true, Options = AnimeAdventuresLibrary:ReturnWorldNames("WORLD_ORDER"), Default = 1, Callback = function(_o6204)
  end}, "WriteHere")
  Sections[_o6177]:Dropdown({Name = "Join Act", Search = false, Multi = false, Required = true, Options = {"1", "2", "3", "4", "5", "6"}, Default = 1, Callback = function(_o6205)
  end}, "WriteHere")
  Sections[_o6177]:Dropdown({Name = "Legend World", Search = true, Multi = false, Required = true, Options = AnimeAdventuresLibrary:ReturnWorldNames("LEGEND_WORLD_ORDER"), Default = 1, Callback = function(_o6206)
  end}, "WriteHere")
  Sections[_o6177]:Dropdown({Name = "Raid World", Search = true, Multi = false, Required = true, Options = AnimeAdventuresLibrary:ReturnWorldNames("RAID_WORLD_ORDER"), Default = 1, Callback = function(_o6207)
  end}, "WriteHere")
  Sections[_o6177]:Dropdown({Name = "Skip Challenges", Search = true, Multi = true, Required = false, Options = AnimeAdventuresLibrary:ReturnChallengeNames(), Default = {}, Callback = function(_o6208)
  end}, "WriteHere")
  Sections[_o6177]:Dropdown({Name = "Join Portals", Search = true, Multi = true, Required = false, Options = AnimeAdventuresLibrary:ReturnPortalNames(), Default = {}, Callback = function(_o6209)
  end}, "WriteHere")
end
_o6174["Games/Anime Adventures/Features/Auto Play.lua"] = function(...)
  local _o6210 = "Auto Play"
  Sections[_o6210]:Toggle({Name = "Auto Play", KeybindEnabled = true, Default = false, Callback = function(_o6211)
    Utility:KillMaidInstance("AutoPlay")
    if not _o6211 then
      return
    end
    Maid.AutoPlay = task.spawn(function()
      local _o6212, _o6213, _o6214 = nil, nil, {}
      while NonomyLibrary:ReturnFeatures()["Auto_Play"].State do
        local _o6215 = false
        repeat
          task.wait(0.5)
          local _o6216 = NonomyLibrary:ReturnFeatures()
          if AnimeAdventuresLibrary:IsLobby() or Maid.MacroBusy then
            _o6215 = true
            break
          end
          local _o6217 = AnimeAdventuresLibrary:GetMatchState()
          if not _o6217.Started or _o6217.Finished then
            _o6214 = {}
            _o6215 = true
            break
          end
          if not _o6212 or _o6213 ~= workspace:FindFirstChild("_map") then
            _o6212, _o6213 = AnimeAdventuresLibrary:GetPathSamples(), workspace:FindFirstChild("_map")
            if #_o6212 == 0 then
              _o6212 = nil
              _o6215 = true
              break
            end
          end
          local _o6218, _o6219, _o6220, _o6221, _o6222, _o6223 = AnimeAdventuresLibrary:GetYen(), AnimeAdventuresLibrary:GetPlacedUnits(), _o6216["Skip_Slots"]:GetOptions(), _o6216["Farm_Units_First"].State, {}, 0
          for _o6224, _o6225 in ipairs(_o6219) do
            local _o6226 = AnimeAdventuresLibrary.Units[_o6225._stats.id.Value]
            if _o6226 and not _o6226._NO_ATTACKS_UNIT then
              _o6223 = _o6223 + 1
            end
          end
          if _o6216["Place_Units"].State then
            for _o6227, _o6228 in ipairs(AnimeAdventuresLibrary:GetEquippedUnits()) do
              local _o6229 = _o6228.Unit
              local _o6230 = math.min(_o6229.spawn_cap or 1, _o6216["Max_Per_Unit"]:GetValue())
              if not _o6220["Slot " .. tostring(_o6228.Slot)] and (_o6214[_o6228.Uuid] or 0) < os.clock() and AnimeAdventuresLibrary:CountPlaced(_o6228.Id, _o6219) < _o6230 then
                table.insert(_o6222, {Kind = "Place", Unit = _o6228, Cost = (_o6229.cost or 0) * AnimeAdventuresLibrary:GetCostScale(), Value = AnimeAdventuresLibrary:GetPlaceValue(_o6229), Farm = AnimeAdventuresLibrary:IsFarmUnit(_o6229), Support = AnimeAdventuresLibrary:IsSupportUnit(_o6229)})
              end
            end
          end
          if _o6216["Upgrade_Units"].State then
            for _o6231, _o6232 in ipairs(_o6219) do
              local _o6233, _o6234 = AnimeAdventuresLibrary:GetUpgradeCost(_o6232), AnimeAdventuresLibrary.Units[_o6232._stats.id.Value]
              if _o6233 and _o6234 and _o6232._stats.upgrade.Value < _o6216["Upgrade_Limit"]:GetValue() then
                table.insert(_o6222, {Kind = "Upgrade", Model = _o6232, Cost = _o6233, Value = AnimeAdventuresLibrary:GetUpgradeValue(_o6232, _o6233), Farm = AnimeAdventuresLibrary:IsFarmUnit(_o6234), Support = AnimeAdventuresLibrary:IsSupportUnit(_o6234)})
              end
            end
          end
          local _o6235 = 0
          for _o6236, _o6237 in ipairs(_o6222) do
            if not _o6237.Farm and not _o6237.Support then
              _o6235 = math.max(_o6235, _o6237.Value)
            end
          end
          for _o6238, _o6239 in ipairs(_o6222) do
            if _o6239.Farm and _o6221 and _o6218 >= _o6239.Cost then
              _o6239.Value = math.huge
            elseif _o6239.Farm or _o6239.Support then
              _o6239.Value = _o6235 * 0.5
            end
            if _o6223 < _o6216["Opening_Units"]:GetValue() and _o6239.Kind == "Place" and not _o6239.Farm and not _o6239.Support then
              _o6239.Value = math.huge
            end
          end
          local _o6240 = AnimeAdventuresLibrary:GetMaxEnemyProgress() >= 0.5
          table.sort(_o6222, function(_o6241, _o6242)
            if _o6241.Value == _o6242.Value then
              return _o6241.Cost < _o6242.Cost
            end
            return _o6241.Value > _o6242.Value
          end)
          local _o6243 = _o6222[1]
          if _o6243 and _o6218 < _o6243.Cost then
            _o6243 = nil
            for _o6244, _o6245 in ipairs(_o6222) do
              if _o6218 >= _o6245.Cost and (_o6240 or _o6245.Value >= _o6222[1].Value * 0.59999999999999998 and _o6222[1].Value ~= math.huge) then
                _o6243 = _o6245
                break
              end
            end
          end
          if not _o6243 then
            _o6215 = true
            break
          end
          if _o6243.Kind == "Place" then
            local _o6246 = AnimeAdventuresLibrary:FindPlacementSpot(_o6243.Unit.Unit, _o6212, _o6216["Placement_Focus"]:GetSelected())
            if not _o6246 or not AnimeAdventuresLibrary:PlaceUnit(_o6243.Unit.Uuid, _o6246) then
              _o6214[_o6243.Unit.Uuid] = os.clock() + 10
            end
          else
            AnimeAdventuresLibrary:UpgradeUnit(_o6243.Model)
          end
          task.wait(_o6216["Action_Delay"]:GetValue() * (0.80000000000000004 + math.random() * 0.40000000000000002))
          _o6215 = true
        until true
        if not _o6215 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6210]:CheckBox({Name = "Place Units", Default = true, Callback = function(_o6247)
  end}, "WriteHere")
  Sections[_o6210]:CheckBox({Name = "Upgrade Units", Default = true, Callback = function(_o6248)
  end}, "WriteHere")
  Sections[_o6210]:CheckBox({Name = "Farm Units First", Default = true, Callback = function(_o6249)
  end}, "WriteHere")
  Sections[_o6210]:Slider({Name = "Max Per Unit", DisplayMethod = "Round", Minimum = 1, Maximum = 10, Default = 10, Callback = function(_o6250)
  end}, "WriteHere")
  Sections[_o6210]:Slider({Name = "Opening Units", DisplayMethod = "Round", Minimum = 0, Maximum = 10, Default = 3, Callback = function(_o6251)
  end}, "WriteHere")
  Sections[_o6210]:Slider({Name = "Upgrade Limit", DisplayMethod = "Round", Minimum = 0, Maximum = 15, Default = 15, Callback = function(_o6252)
  end}, "WriteHere")
  Sections[_o6210]:Slider({Name = "Action Delay", DisplayMethod = "Tenths", Minimum = 0.29999999999999999, Maximum = 3, Default = 0.80000000000000004, Callback = function(_o6253)
  end}, "WriteHere")
  Sections[_o6210]:Dropdown({Name = "Placement Focus", Search = false, Multi = false, Required = true, Options = AnimeAdventuresLibrary.PlacementFocuses, Default = 1, Callback = function(_o6254)
  end}, "WriteHere")
  Sections[_o6210]:Dropdown({Name = "Skip Slots", Search = false, Multi = true, Required = false, Options = {"Slot 1", "Slot 2", "Slot 3", "Slot 4", "Slot 5", "Slot 6"}, Default = {}, Callback = function(_o6255)
  end}, "WriteHere")
  Sections[_o6210]:Divider()
  Sections[_o6210]:Toggle({Name = "Auto Use Abilities", KeybindEnabled = true, Default = false, Callback = function(_o6256)
    Utility:KillMaidInstance("AutoUseAbilities")
    if not _o6256 then
      return
    end
    Maid.AutoUseAbilities = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Use_Abilities"].State do
        local _o6257 = false
        repeat
          task.wait(1)
          if AnimeAdventuresLibrary:IsLobby() then
            _o6257 = true
            break
          end
          local _o6258 = AnimeAdventuresLibrary:GetMatchState()
          if not _o6258.Started or _o6258.Finished or AnimeAdventuresLibrary:GetMaxEnemyProgress() <= 0 then
            _o6257 = true
            break
          end
          for _o6259, _o6260 in ipairs(AnimeAdventuresLibrary:GetPlacedUnits()) do
            if AnimeAdventuresLibrary:IsAbilityReady(_o6260) then
              AnimeAdventuresLibrary:Invoke("use_active_attack", _o6260)
              task.wait(0.40000000000000002 + math.random() * 0.40000000000000002)
            end
          end
          _o6257 = true
        until true
        if not _o6257 then
          break
        end
      end
    end)
  end}, "WriteHere")
end
_o6174["Games/Anime Adventures/Features/Dungeons.lua"] = function(...)
  local _o6261 = "Dungeons"
  Sections[_o6261]:Toggle({Name = "Auto Dungeon", KeybindEnabled = true, Default = false, Callback = function(_o6262)
    Utility:KillMaidInstance("AutoDungeon")
    if not _o6262 then
      return
    end
    Maid.AutoDungeon = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Dungeon"].State do
        local _o6263 = false
        repeat
          task.wait(2)
          local _o6264, _o6265, _o6266 = NonomyLibrary:ReturnFeatures(), AnimeAdventuresLibrary:IsLobby(), AnimeAdventuresLibrary:GetDungeonData()
          if not _o6265 and not (AnimeAdventuresLibrary:IsDungeonMatch() and AnimeAdventuresLibrary:GetMatchState().Finished and not AnimeAdventuresLibrary:IsPromptHidden("results_ui")) then
            _o6263 = true
            break
          end
          if _o6265 and (Maid.AutoSummonBusy or Maid.AutoEquipBusy or Maid.AutoFodderBusy or AnimeAdventuresLibrary:GetOwnedRoom()) then
            _o6263 = true
            break
          end
          task.wait(2 + math.random())
          local _o6267, _o6268 = AnimeAdventuresLibrary:GetDungeonEvent()
          local _o6269 = _o6267 == "SHOP" and _o6264["Buy_Shop_Items"].State and AnimeAdventuresLibrary:ChooseDungeonItem(_o6268, _o6264["Avoid_Curses"].State)
          if _o6266._dead and not _o6265 then
            Utility:AutoLoadTeleportOnce()
            Utility:QueueScript(GameLoading)
            AnimeAdventuresLibrary:Invoke("teleport_back_to_lobby", "public")
            task.wait(25)
          elseif _o6266._dead then
            AnimeAdventuresLibrary:Invoke("dungeon_continue_death")
          elseif _o6267 == "OPEN_CHEST" then
            AnimeAdventuresLibrary:Invoke("dungeon_open_chest")
            task.wait(1.5)
            AnimeAdventuresLibrary:Invoke("dungeon_continue_shop")
          elseif _o6269 then
            AnimeAdventuresLibrary:Invoke("dungeon_buy_shop", _o6269)
          elseif _o6267 == "SHRINE" then
            AnimeAdventuresLibrary:Invoke(_o6264["Accept_Shrines"].State and "dungeon_shrine_accept" or "dungeon_continue_shop")
          elseif _o6267 then
            AnimeAdventuresLibrary:Invoke("dungeon_continue_shop")
          elseif _o6266._started then
            local _o6270 = AnimeAdventuresLibrary:ChooseDungeonRoom(_o6264["Avoid_Curses"].State)
            if _o6270 then
              Utility:AutoLoadTeleportOnce()
              Utility:QueueScript(GameLoading)
              AnimeAdventuresLibrary:Invoke("dungeon_enter_room", _o6270)
              task.wait(25)
            end
          elseif _o6265 and _o6264["Start_Runs"].State and AnimeAdventuresLibrary:GetBalance("Item", "dungeon_key") > 0 then
            AnimeAdventuresLibrary:Invoke("dungeon_start")
            Utility:Notify("Auto Dungeon", "Started a dungeon run.", 5)
          end
          _o6263 = true
        until true
        if not _o6263 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6261]:CheckBox({Name = "Start Runs", Default = true, Callback = function(_o6271)
  end}, "WriteHere")
  Sections[_o6261]:CheckBox({Name = "Avoid Curses", Default = true, Callback = function(_o6272)
  end}, "WriteHere")
  Sections[_o6261]:CheckBox({Name = "Buy Shop Items", Default = true, Callback = function(_o6273)
  end}, "WriteHere")
  Sections[_o6261]:CheckBox({Name = "Accept Shrines", Default = false, Callback = function(_o6274)
  end}, "WriteHere")
end
_o6174["Games/Anime Adventures/Features/Humanizer.lua"] = function(...)
  local _o6275 = "Humanizer"
  Sections[_o6275]:Toggle({Name = "Humanize Movement", KeybindEnabled = true, Default = false, Callback = function(_o6276)
    Utility:KillMaidInstance("HumanizeMovement")
    Utility:KillMaidInstance("HumanizeMovementInput")
    if not _o6276 then
      return
    end
    local _o6277 = 0
    Maid.HumanizeMovementInput = Services.UserInputService.InputBegan:Connect(function(_o6278, _o6279)
      if _o6278.UserInputType == Enum.UserInputType.Keyboard or _o6278.UserInputType == Enum.UserInputType.MouseButton1 or _o6278.UserInputType == Enum.UserInputType.MouseButton2 then
        _o6277 = os.clock()
      end
    end)
    Maid.HumanizeMovement = task.spawn(function()
      local _o6280, _o6281 = nil, os.clock() + 4 + math.random() * 6
      while NonomyLibrary:ReturnFeatures()["Humanize_Movement"].State do
        local _o6282 = false
        repeat
          task.wait(0.5)
          local _o6283, _o6284, _o6285 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart(), Utility:GetHumanoid()
          if not _o6284 or not _o6285 or _o6285.Health <= 0 or _o6285.Sit then
            _o6282 = true
            break
          end
          if not _o6280 or (_o6284.Position - _o6280).Magnitude > 25 then
            _o6280 = _o6284.Position
            _o6281 = _o6283["Move_On_Arrival"].State and os.clock() + 3 + math.random() * 5 or os.clock() + _o6283["Move_Interval"]:GetMinimum()
            _o6282 = true
            break
          end
          if os.clock() < _o6281 or os.clock() - _o6277 < 15 then
            _o6282 = true
            break
          end
          if AnimeAdventuresLibrary:IsLobby() and AnimeAdventuresLibrary:IsAtRoom(_o6284.Position) then
            _o6281 = os.clock() + 10
            _o6282 = true
            break
          end
          local _o6286 = _o6283["Move_Interval"]:GetMinimum()
          _o6281 = os.clock() + _o6286 + math.random() * (_o6283["Move_Interval"]:GetMaximum() - _o6286)
          for _o6287 = 1, math.random(1, 2) do
            local _o6288 = AnimeAdventuresLibrary:FindWanderSpot(_o6280, _o6284.Position, _o6283["Move_Distance"]:GetValue())
            if not _o6288 then
              break
            end
            _o6285:MoveTo(_o6288)
            if _o6283["Occasional_Jumps"].State and math.random() < 0.20000000000000001 then
              task.wait(0.20000000000000001 + math.random() * 0.40000000000000002)
              _o6285.Jump = true
            end
            local _o6289 = os.clock()
            repeat
              task.wait(0.10000000000000001)
            until (_o6284.Position - _o6288).Magnitude < 2 or os.clock() - _o6289 > 4
            task.wait(0.29999999999999999 + math.random() * 1.2)
          end
          _o6282 = true
        until true
        if not _o6282 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6275]:CheckBox({Name = "Move On Arrival", Default = true, Callback = function(_o6290)
  end}, "WriteHere")
  Sections[_o6275]:CheckBox({Name = "Occasional Jumps", Default = true, Callback = function(_o6291)
  end}, "WriteHere")
  Sections[_o6275]:Slider({Name = "Move Distance", DisplayMethod = "Round", Minimum = 2, Maximum = 12, Default = 5, Callback = function(_o6292)
  end}, "WriteHere")
  Sections[_o6275]:RangeSlider({Name = "Move Interval", DisplayMethod = "Round", Minimum = 10, Maximum = 300, DefaultMin = 30, DefaultMax = 90, Callback = function(_o6293, _o6294)
  end}, "WriteHere")
end
_o6174["Games/Anime Adventures/Features/Macros.lua"] = function(...)
  local _o6295, _o6296 = "Macros", nil
  Sections[_o6295]:Toggle({Name = "Record Macro", KeybindEnabled = true, Default = false, Callback = function(_o6297)
    local _o6298 = AnimeAdventuresLibrary:GetService("EndpointsClient")
    if _o6296 then
      _o6298.invoke_server = _o6296
      _o6296 = nil
    end
    if not _o6297 then
      return
    end
    local _o6299 = NonomyLibrary:ReturnFeatures()["Macro_Name"]:GetInput()
    if not _o6299 or _o6299 == "" or _o6299:match("[<>:\"/\\|?*]") then
      Utility:Notify("Record Macro", "Type a valid macro name first.", 5)
      NonomyLibrary:ReturnFeatures()["Record_Macro"]:UpdateState(false, true)
      return
    end
    if AnimeAdventuresLibrary:IsLobby() then
      Utility:Notify("Record Macro", "Recording starts once you're in a match.", 5)
    end
    local _o6300, _o6301 = {Map = AnimeAdventuresLibrary:GetMapId(), Level = AnimeAdventuresLibrary:GetLevelData() and AnimeAdventuresLibrary:GetLevelData().id, Steps = {}}, _o6298.invoke_server
    _o6296 = _o6301
    _o6298.invoke_server = function(_o6302, ...)
      local _o6303, _o6304 = table.pack(...), nil
      if _o6302 == "upgrade_unit_ingame" or _o6302 == "sell_unit_ingame" then
        local _o6305 = typeof(_o6303[1]) == "Instance" and _o6303[1]:FindFirstChild("HumanoidRootPart")
        _o6304 = _o6305 and _o6305.Position
      end
      local _o6306 = table.pack(_o6301(_o6302, ...))
      if _o6306[1] and NonomyLibrary:ReturnFeatures()["Record_Macro"].State then
        local _o6307 = AnimeAdventuresLibrary:GetMatchState().Wave
        if _o6302 == "spawn_unit" and typeof(_o6303[2]) == "CFrame" then
          local _o6308, _o6309 = AnimeAdventuresLibrary:GetProfile().collection.owned_units[_o6303[1]], _o6303[2].Position
          if _o6308 then
            table.insert(_o6300.Steps, {Type = "Place", Unit = _o6308.unit_id, X = _o6309.X, Y = _o6309.Y, Z = _o6309.Z, Wave = _o6307})
          end
        elseif _o6304 then
          for _o6310 = #_o6300.Steps, 1, -1 do
            local _o6311 = _o6300.Steps[_o6310]
            if _o6311.Type == "Place" and ((Vector3.new(_o6311.X, _o6311.Y, _o6311.Z) - _o6304) * Vector3.new(1, 0, 1)).Magnitude < 3 then
              table.insert(_o6300.Steps, {Type = _o6302 == "upgrade_unit_ingame" and "Upgrade" or "Sell", Index = _o6310, Wave = _o6307})
              break
            end
          end
        end
        _o6300.Map = _o6300.Map or AnimeAdventuresLibrary:GetMapId()
        AnimeAdventuresLibrary:SaveMacro(_o6299, _o6300)
      end
      return table.unpack(_o6306, 1, _o6306.n)
    end
  end}, "WriteHere")
  Sections[_o6295]:Toggle({Name = "Play Macro", KeybindEnabled = true, Default = false, Callback = function(_o6312)
    Utility:KillMaidInstance("PlayMacro")
    Utility:KillMaidInstance("MacroBusy")
    if not _o6312 then
      return
    end
    Maid.PlayMacro = task.spawn(function()
      local _o6313 = NonomyLibrary:ReturnFeatures()["Selected_Macro"]:GetSelected()
      local _o6314, _o6315, _o6316, _o6317 = _o6313 and AnimeAdventuresLibrary:LoadMacro(_o6313), 1, {}, false
      if not _o6314 then
        Utility:Notify("Play Macro", "Pick a saved macro first.", 5)
        NonomyLibrary:ReturnFeatures()["Play_Macro"]:UpdateState(false, true)
        return
      end
      while NonomyLibrary:ReturnFeatures()["Play_Macro"].State do
        local _o6318 = false
        repeat
          task.wait(0.29999999999999999)
          local _o6319 = AnimeAdventuresLibrary:GetMatchState()
          if AnimeAdventuresLibrary:IsLobby() or not _o6319.Started or _o6319.Finished then
            if not _o6319.Started then
              _o6315, _o6316 = 1, {}
            end
            Utility:KillMaidInstance("MacroBusy")
            _o6318 = true
            break
          end
          if _o6314.Map and _o6314.Map ~= AnimeAdventuresLibrary:GetMapId() then
            if not _o6317 then
              _o6317 = true
              Utility:Notify("Play Macro", _o6313 .. " was recorded on a different map.", 6)
            end
            _o6318 = true
            break
          end
          local _o6320 = _o6314.Steps[_o6315]
          if not _o6320 then
            Utility:KillMaidInstance("MacroBusy")
            _o6318 = true
            break
          end
          Maid.MacroBusy = true
          local _o6321 = AnimeAdventuresLibrary:GetYen()
          if _o6320.Type == "Place" then
            local _o6322, _o6323, _o6324 = AnimeAdventuresLibrary.Units[_o6320.Unit], AnimeAdventuresLibrary:GetEquippedUuid(_o6320.Unit), Vector3.new(_o6320.X, _o6320.Y, _o6320.Z)
            if not _o6323 or not _o6322 then
              Utility:Notify("Play Macro", "Skipping " .. tostring(_o6320.Unit) .. ", it isn't equipped.", 5)
              _o6315 = _o6315 + 1
            elseif _o6321 >= (_o6322.cost or 0) and AnimeAdventuresLibrary:PlaceUnit(_o6323, _o6324) then
              task.wait(0.5)
              _o6316[_o6315] = AnimeAdventuresLibrary:FindPlacedNear(_o6320.Unit, _o6324, 3)
              _o6315 = _o6315 + 1
            end
          else
            local _o6325 = _o6316[_o6320.Index]
            if not _o6325 or not _o6325.Parent then
              _o6315 = _o6315 + 1
            elseif _o6320.Type == "Sell" then
              AnimeAdventuresLibrary:SellUnit(_o6325)
              _o6315 = _o6315 + 1
            else
              local _o6326 = AnimeAdventuresLibrary:GetUpgradeCost(_o6325)
              if not _o6326 then
                _o6315 = _o6315 + 1
              elseif _o6321 >= _o6326 and AnimeAdventuresLibrary:UpgradeUnit(_o6325) then
                _o6315 = _o6315 + 1
              end
            end
          end
          task.wait(NonomyLibrary:ReturnFeatures()["Step_Delay"]:GetValue() * (0.80000000000000004 + math.random() * 0.40000000000000002))
          _o6318 = true
        until true
        if not _o6318 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6295]:Button({Name = "Refresh Macros", Callback = function()
    local _o6327, _o6328 = NonomyLibrary:ReturnFeatures()["Selected_Macro"], AnimeAdventuresLibrary:ReturnMacroNames()
    _o6327:ClearOptions()
    if #_o6328 > 0 then
      _o6327:InsertOptions(_o6328)
    end
  end})
  Sections[_o6295]:Slider({Name = "Step Delay", DisplayMethod = "Tenths", Minimum = 0.20000000000000001, Maximum = 3, Default = 0.59999999999999998, Callback = function(_o6329)
  end}, "WriteHere")
  Sections[_o6295]:Input({Name = "Macro Name", Placeholder = "Name for a new recording...", AcceptedCharacters = "All", Callback = function(_o6330)
  end}, "WriteHere")
  Sections[_o6295]:Dropdown({Name = "Selected Macro", Search = true, Multi = false, Required = false, Options = AnimeAdventuresLibrary:ReturnMacroNames(), Default = 1, Callback = function(_o6331)
  end}, "WriteHere")
end
_o6174["Games/Anime Adventures/Features/Match Automation.lua"] = function(...)
  local _o6332, _o6333 = "Match Automation", 0
  Sections[_o6332]:Toggle({Name = "Auto Start Match", KeybindEnabled = true, Default = false, Callback = function(_o6334)
    Utility:KillMaidInstance("AutoStartMatch")
    if not _o6334 then
      return
    end
    Maid.AutoStartMatch = task.spawn(function()
      local _o6335, _o6336 = 0, 0
      while NonomyLibrary:ReturnFeatures()["Auto_Start_Match"].State do
        local _o6337 = false
        repeat
          task.wait(1)
          if AnimeAdventuresLibrary:IsLobby() then
            _o6337 = true
            break
          end
          if AnimeAdventuresLibrary:IsDifficultyVoteOpen() and os.clock() - _o6336 > 15 then
            _o6336 = os.clock()
            task.wait(1.5 + math.random())
            if AnimeAdventuresLibrary:IsDifficultyVoteOpen() then
              AnimeAdventuresLibrary:Invoke("select_difficulty", NonomyLibrary:ReturnFeatures()["Vote_Difficulty"]:GetSelected())
            end
          elseif AnimeAdventuresLibrary:IsStartVoteOpen() and os.clock() - _o6335 > 15 then
            _o6335 = os.clock()
            task.wait(1.5 + math.random())
            if AnimeAdventuresLibrary:IsStartVoteOpen() then
              AnimeAdventuresLibrary:Invoke("vote_start")
            end
          end
          _o6337 = true
        until true
        if not _o6337 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6332]:Toggle({Name = "Auto Skip Waves", KeybindEnabled = true, Default = false, Callback = function(_o6338)
    Utility:KillMaidInstance("AutoSkipWaves")
    if not _o6338 and not Maid.AutoSkipWavesOwned then
      return
    end
    Maid.AutoSkipWavesOwned = _o6338 or nil
    Maid.AutoSkipWaves = task.spawn(function()
      local _o6339 = Utility:GetPlayer():WaitForChild("_settings", 30)
      local _o6340 = _o6339 and _o6339:WaitForChild("autoskip_waves", 10)
      if _o6340 and _o6340.Value ~= _o6338 then
        AnimeAdventuresLibrary:Invoke("toggle_setting", "autoskip_waves", _o6338)
      end
    end)
  end}, "WriteHere")
  Sections[_o6332]:Toggle({Name = "Auto Next Match", KeybindEnabled = true, Default = false, Callback = function(_o6341)
    Utility:KillMaidInstance("AutoNextMatch")
    if not _o6341 then
      return
    end
    Maid.AutoNextMatch = task.spawn(function()
      local _o6342 = false
      while NonomyLibrary:ReturnFeatures()["Auto_Next_Match"].State do
        local _o6343 = false
        repeat
          task.wait(1)
          if AnimeAdventuresLibrary:IsLobby() then
            _o6343 = true
            break
          end
          local _o6344 = AnimeAdventuresLibrary:GetMatchState()
          if not _o6344.Finished then
            _o6342 = false
            _o6343 = true
            break
          end
          if _o6342 or Maid.MacroBusy or AnimeAdventuresLibrary:IsDungeonMatch() and NonomyLibrary:ReturnFeatures()["Auto_Dungeon"].State then
            _o6343 = true
            break
          end
          task.wait(4 + math.random() * 2)
          if AnimeAdventuresLibrary:IsPromptHidden("results_ui") then
            _o6343 = true
            break
          end
          _o6342 = true
          local _o6345, _o6346, _o6347 = NonomyLibrary:ReturnFeatures()["After_Match"]:GetSelected(), NonomyLibrary:ReturnFeatures()["Lobby_Every"]:GetValue(), AnimeAdventuresLibrary:IsVictory()
          _o6333 = _o6333 + 1
          Utility:AutoLoadTeleportOnce()
          Utility:QueueScript(GameLoading)
          if _o6345 == "Return To Lobby" or _o6346 > 0 and _o6333 >= _o6346 or AnimeAdventuresLibrary:IsPortalMatch() then
            AnimeAdventuresLibrary:Invoke("teleport_back_to_lobby", "public")
          elseif _o6345 == "Next Act" and _o6347 and AnimeAdventuresLibrary:GetLevelData()._is_actual_storymode then
            AnimeAdventuresLibrary:Invoke("set_game_finished_vote", "next_story")
          elseif AnimeAdventuresLibrary:IsCastleMatch() and not AnimeAdventuresLibrary:CanReplayCastleRoom(_o6347) then
            AnimeAdventuresLibrary:Invoke("request_start_infinite_tower_from_game")
          else
            AnimeAdventuresLibrary:Invoke("set_game_finished_vote", "replay")
          end
          _o6343 = true
        until true
        if not _o6343 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6332]:Toggle({Name = "Auto Pick Cards", KeybindEnabled = true, Default = false, Callback = function(_o6348)
    Utility:KillMaidInstance("AutoPickCards")
    if not _o6348 then
      return
    end
    Maid.AutoPickCards = task.spawn(function()
      local _o6349
      while NonomyLibrary:ReturnFeatures()["Auto_Pick_Cards"].State do
        local _o6350 = false
        repeat
          task.wait(0.5)
          if AnimeAdventuresLibrary:IsLobby() then
            _o6350 = true
            break
          end
          local _o6351, _o6352 = AnimeAdventuresLibrary:GetCardOptions()
          if _o6351 and #_o6351 > 0 and _o6352 ~= _o6349 then
            _o6349 = _o6352
            task.wait(1 + math.random() * 1.5)
            local _o6353 = AnimeAdventuresLibrary:ChooseCard(_o6351, NonomyLibrary:ReturnFeatures()["Card_Priority"]:GetSelected())
            AnimeAdventuresLibrary:Invoke("select_roguelike_option", _o6353.Key)
          end
          _o6350 = true
        until true
        if not _o6350 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6332]:Slider({Name = "Lobby Every", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 0, Callback = function(_o6354)
  end}, "WriteHere")
  Sections[_o6332]:Dropdown({Name = "After Match", Search = false, Multi = false, Required = true, Options = {"Replay", "Next Act", "Return To Lobby"}, Default = 1, Callback = function(_o6355)
  end}, "WriteHere")
  Sections[_o6332]:Dropdown({Name = "Vote Difficulty", Search = false, Multi = false, Required = true, Options = {"Normal", "Hard", "Insane"}, Default = 1, Callback = function(_o6356)
  end}, "WriteHere")
  Sections[_o6332]:Dropdown({Name = "Card Priority", Search = false, Multi = false, Required = true, Options = {"Player Buffs", "Bonus Rewards"}, Default = 1, Callback = function(_o6357)
  end}, "WriteHere")
  Sections[_o6332]:Divider()
  Sections[_o6332]:Toggle({Name = "Leave At Wave", KeybindEnabled = true, Default = false, Callback = function(_o6358)
    Utility:KillMaidInstance("LeaveAtWave")
    if not _o6358 then
      return
    end
    Maid.LeaveAtWave = task.spawn(function()
      local _o6359
      while NonomyLibrary:ReturnFeatures()["Leave_At_Wave"].State do
        local _o6360 = false
        repeat
          task.wait(1)
          if AnimeAdventuresLibrary:IsLobby() then
            _o6360 = true
            break
          end
          local _o6361, _o6362 = NonomyLibrary:ReturnFeatures(), AnimeAdventuresLibrary:GetMatchState()
          if not _o6362.Started or _o6362.Finished or _o6362.Wave < _o6361["Leave_Wave"]:GetValue() or _o6359 == _o6362.Wave then
            _o6360 = true
            break
          end
          _o6359 = _o6362.Wave
          if _o6361["Sell_Units_First"].State then
            for _o6363, _o6364 in ipairs(AnimeAdventuresLibrary:GetPlacedUnits()) do
              AnimeAdventuresLibrary:SellUnit(_o6364)
              task.wait(0.29999999999999999 + math.random() * 0.29999999999999999)
            end
          end
          AnimeAdventuresLibrary:Invoke("vote_lose_game", true)
          _o6360 = true
        until true
        if not _o6360 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6332]:CheckBox({Name = "Sell Units First", Default = false, Callback = function(_o6365)
  end}, "WriteHere")
  Sections[_o6332]:Slider({Name = "Leave Wave", DisplayMethod = "Round", Minimum = 1, Maximum = 200, Default = 50, Callback = function(_o6366)
  end}, "WriteHere")
end
_o6174["Games/Anime Adventures/Features/Party.lua"] = function(...)
  local _o6367 = "Party"
  Sections[_o6367]:Toggle({Name = "Auto Accept Invites", KeybindEnabled = true, Default = false, Callback = function(_o6368)
    Utility:KillMaidInstance("AutoAcceptInvites")
    if not _o6368 then
      return
    end
    Maid.AutoAcceptInvites = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Accept_Invites"].State do
        task.wait(1)
        local _o6369, _o6370 = AnimeAdventuresLibrary:GetService("GUIService").party_ui, AnimeAdventuresLibrary:ParsePlayerList(NonomyLibrary:ReturnFeatures()["Party_Players"]:GetInput())
        for _o6371 in pairs(_o6369 and _o6369.incoming_invites or {}) do
          if typeof(_o6371) == "Instance" and _o6371.Parent and (_o6370[_o6371.Name:lower()] or next(_o6370) == nil and Utility:GetPlayer():IsFriendsWith(_o6371.UserId)) then
            task.wait(0.5 + math.random() * 0.5)
            _o6369:respond_invite(_o6371, true)
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6367]:Toggle({Name = "Auto Invite Players", KeybindEnabled = true, Default = false, Callback = function(_o6372)
    Utility:KillMaidInstance("AutoInvitePlayers")
    if not _o6372 then
      return
    end
    Maid.AutoInvitePlayers = task.spawn(function()
      local _o6373 = {}
      while NonomyLibrary:ReturnFeatures()["Auto_Invite_Players"].State do
        local _o6374 = false
        repeat
          task.wait(2)
          if not AnimeAdventuresLibrary:IsLobby() then
            _o6374 = true
            break
          end
          for _o6375, _o6376 in ipairs(AnimeAdventuresLibrary:GetMissingPartyPlayers(NonomyLibrary:ReturnFeatures()["Party_Players"]:GetInput())) do
            if os.clock() - (_o6373[_o6376] or -math.huge) > 35 then
              _o6373[_o6376] = os.clock()
              AnimeAdventuresLibrary:Invoke("party_invite", _o6376)
              task.wait(0.5 + math.random() * 0.5)
            end
          end
          _o6374 = true
        until true
        if not _o6374 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6367]:Slider({Name = "Party Wait", DisplayMethod = "Round", Minimum = 0, Maximum = 120, Default = 30, Callback = function(_o6377)
  end}, "WriteHere")
  Sections[_o6367]:Input({Name = "Party Players", Placeholder = "Usernames, separated by commas", AcceptedCharacters = "All", Callback = function(_o6378)
  end}, "WriteHere")
end
_o6174["Games/Anime Adventures/Features/Rewards.lua"] = function(...)
  local _o6379 = "Rewards"
  Sections[_o6379]:Toggle({Name = "Auto Claim Rewards", KeybindEnabled = true, Default = false, Callback = function(_o6380)
    Utility:KillMaidInstance("AutoClaimRewards")
    if not _o6380 then
      return
    end
    Maid.AutoClaimRewards = task.spawn(function()
      local _o6381 = -math.huge
      while NonomyLibrary:ReturnFeatures()["Auto_Claim_Rewards"].State do
        if AnimeAdventuresLibrary:IsLobby() then
          local _o6382 = NonomyLibrary:ReturnFeatures()["Claim_Types"]:GetOptions()
          if _o6382["Quests"] then
            for _o6383, _o6384 in ipairs(AnimeAdventuresLibrary:GetCompletedQuests()) do
              AnimeAdventuresLibrary:Invoke("redeem_quest", _o6384)
              task.wait(0.80000000000000004 + math.random() * 0.5)
            end
          end
          if _o6382["Level Rewards"] then
            for _o6385, _o6386 in ipairs(AnimeAdventuresLibrary:GetClaimableLevelRewards()) do
              AnimeAdventuresLibrary:Invoke("claim_player_level_rewards", _o6386)
              task.wait(0.80000000000000004 + math.random() * 0.5)
            end
          end
          if _o6382["Battle Pass"] then
            AnimeAdventuresLibrary:Invoke("claim_battlepass_rewards")
            task.wait(0.80000000000000004 + math.random() * 0.5)
          end
          if _o6382["Missions"] then
            for _o6387, _o6388 in ipairs(AnimeAdventuresLibrary.MissionBoards) do
              for _o6389, _o6390 in ipairs(AnimeAdventuresLibrary:GetOpenMissions(_o6388)) do
                AnimeAdventuresLibrary:Invoke(_o6388.Accept, _o6390)
                task.wait(0.80000000000000004 + math.random() * 0.5)
              end
            end
          end
          if _o6382["Daily Reward"] and os.clock() - _o6381 > 1800 then
            _o6381 = os.clock()
            AnimeAdventuresLibrary:Invoke("claim_daily_reward")
          end
        end
        task.wait(60)
      end
    end)
  end}, "WriteHere")
  Sections[_o6379]:Toggle({Name = "Auto Redeem Codes", KeybindEnabled = true, Default = false, Callback = function(_o6391)
    Utility:KillMaidInstance("AutoRedeemCodes")
    if not _o6391 then
      return
    end
    Maid.AutoRedeemCodes = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Redeem_Codes"].State do
        if AnimeAdventuresLibrary:IsLobby() then
          for _o6392, _o6393 in ipairs(AnimeAdventuresLibrary:GetUnredeemedCodes()) do
            AnimeAdventuresLibrary:MarkCodeTried(_o6393)
            AnimeAdventuresLibrary:Invoke("redeem_code", _o6393)
            task.wait(3 + math.random() * 2)
          end
        end
        task.wait(60)
      end
    end)
  end}, "WriteHere")
  Sections[_o6379]:Dropdown({Name = "Claim Types", Search = false, Multi = true, Required = false, Options = {"Quests", "Missions", "Level Rewards", "Battle Pass", "Daily Reward"}, Default = {"Quests", "Missions", "Level Rewards", "Battle Pass", "Daily Reward"}, Callback = function(_o6394)
  end}, "WriteHere")
end
_o6174["Games/Anime Adventures/Features/Summoning.lua"] = function(...)
  local _o6395 = "Summoning"
  Sections[_o6395]:Toggle({Name = "Auto Summon", KeybindEnabled = true, Default = false, Callback = function(_o6396)
    Utility:KillMaidInstance("AutoSummon")
    Utility:KillMaidInstance("AutoSummonBusy")
    if not _o6396 then
      return
    end
    Maid.AutoSummon = task.spawn(function()
      local _o6397 = false
      while NonomyLibrary:ReturnFeatures()["Auto_Summon"].State do
        local _o6398 = false
        repeat
          task.wait(1.5 + math.random())
          if not AnimeAdventuresLibrary:IsLobby() or AnimeAdventuresLibrary:GetOwnedRoom() then
            Utility:KillMaidInstance("AutoSummonBusy")
            _o6398 = true
            break
          end
          local _o6399 = NonomyLibrary:ReturnFeatures()
          local _o6400 = AnimeAdventuresLibrary:GetBannerId(_o6399["Summon_Banner"]:GetSelected())
          local _o6401, _o6402, _o6403 = AnimeAdventuresLibrary:GetBannerCost(_o6400)
          if not _o6401 then
            _o6398 = true
            break
          end
          local _o6404 = AnimeAdventuresLibrary:GetBalance(_o6402, _o6403) - _o6399["Keep_Currency"]:GetValue()
          if _o6404 < _o6401 then
            Utility:KillMaidInstance("AutoSummonBusy")
            if not _o6397 then
              _o6397 = true
              Utility:Notify("Auto Summon", "Not enough to summon on " .. _o6399["Summon_Banner"]:GetSelected() .. ".", 5)
            end
            _o6398 = true
            break
          end
          _o6397 = false
          Maid.AutoSummonBusy = true
          local _o6405, _o6406 = _o6399["Summon_Ten"].State and _o6404 >= _o6401 * 10, AnimeAdventuresLibrary:GetOwnedUuids()
          AnimeAdventuresLibrary:Invoke("buy_from_banner", _o6400, _o6405 and "gems10" or "gems")
          local _o6407 = os.clock()
          repeat
            task.wait(0.29999999999999999)
          until AnimeAdventuresLibrary:IsSummonRevealOpen() or os.clock() - _o6407 > 6
          task.wait(0.5)
          for _o6408 = 1, 25 do
            local _o6409 = AnimeAdventuresLibrary:GetSafeClickPoint()
            if not AnimeAdventuresLibrary:IsSummonRevealOpen() or not _o6409 then
              break
            end
            AnimeAdventuresLibrary:ClickScreen(_o6409)
            task.wait(0.40000000000000002 + math.random() * 0.29999999999999999)
          end
          local _o6410 = _o6399["Stop_On_Rarity"]:GetOptions()
          for _o6411, _o6412 in ipairs(AnimeAdventuresLibrary:GetOwnedUnits()) do
            if not _o6406[_o6412.Uuid] and _o6410[_o6412.Unit.rarity] then
              Utility:Notify("Auto Summon", "Pulled " .. tostring(_o6412.Unit.name) .. " (" .. _o6412.Unit.rarity .. "), stopping.", 10)
              NonomyLibrary:ReturnFeatures()["Auto_Summon"]:UpdateState(false, true)
              break
            end
          end
          _o6398 = true
        until true
        if not _o6398 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6395]:CheckBox({Name = "Summon Ten", Default = true, Callback = function(_o6413)
  end}, "WriteHere")
  Sections[_o6395]:Slider({Name = "Keep Currency", DisplayMethod = "Round", Minimum = 0, Maximum = 20000, Default = 0, Callback = function(_o6414)
  end}, "WriteHere")
  Sections[_o6395]:Dropdown({Name = "Summon Banner", Search = false, Multi = false, Required = true, Options = AnimeAdventuresLibrary:ReturnBannerNames(), Default = 1, Callback = function(_o6415)
  end}, "WriteHere")
  Sections[_o6395]:Dropdown({Name = "Stop On Rarity", Search = false, Multi = true, Required = false, Options = AnimeAdventuresLibrary.RarityOrder, Default = {}, Callback = function(_o6416)
  end}, "WriteHere")
end
_o6174["Games/Anime Adventures/Features/Trait Rolling.lua"] = function(...)
  local _o6417 = "Trait Rolling"
  Sections[_o6417]:Toggle({Name = "Auto Roll Traits", KeybindEnabled = true, Default = false, Callback = function(_o6418)
    Utility:KillMaidInstance("AutoRollTraits")
    if not _o6418 then
      return
    end
    Maid.AutoRollTraits = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Roll_Traits"].State do
        local _o6419 = false
        repeat
          task.wait(NonomyLibrary:ReturnFeatures()["Roll_Delay"]:GetValue() * (0.80000000000000004 + math.random() * 0.40000000000000002))
          if not AnimeAdventuresLibrary:IsLobby() then
            _o6419 = true
            break
          end
          local _o6420 = NonomyLibrary:ReturnFeatures()
          local _o6421 = AnimeAdventuresLibrary:GetUnitUuidFromLabel(_o6420["Roll_Unit"]:GetSelected())
          local _o6422 = _o6421 and AnimeAdventuresLibrary:GetProfile().collection.owned_units[_o6421]
          if not _o6422 then
            Utility:Notify("Auto Roll Traits", "Pick a unit to roll first.", 5)
            _o6420["Auto_Roll_Traits"]:UpdateState(false, true)
            break
          end
          local _o6423 = AnimeAdventuresLibrary:GetTraitNames(_o6422)
          if AnimeAdventuresLibrary:HasTargetTrait(_o6422, _o6420["Target_Traits"]:GetOptions()) then
            Utility:Notify("Auto Roll Traits", "Got " .. table.concat(_o6423, ", ") .. ", stopping.", 10)
            _o6420["Auto_Roll_Traits"]:UpdateState(false, true)
            break
          end
          local _o6424 = _o6420["Use_Star_Remnants"].State and AnimeAdventuresLibrary:GetTraitRerollItem()
          if _o6420["Use_Reroll_Tokens"].State and AnimeAdventuresLibrary:GetTraitTokens() > 0 then
            AnimeAdventuresLibrary:Invoke("request_token_trait_reroll", _o6421)
          elseif _o6424 then
            AnimeAdventuresLibrary:Invoke("use_item", _o6424, {unit_uuid = _o6421})
          else
            Utility:Notify("Auto Roll Traits", "Out of trait rerolls.", 6)
            _o6420["Auto_Roll_Traits"]:UpdateState(false, true)
            break
          end
          _o6419 = true
        until true
        if not _o6419 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6417]:Button({Name = "Refresh Units", Callback = function()
    local _o6425, _o6426 = NonomyLibrary:ReturnFeatures()["Roll_Unit"], AnimeAdventuresLibrary:ReturnUnitLabels()
    _o6425:ClearOptions()
    if #_o6426 > 0 then
      _o6425:InsertOptions(_o6426)
    end
  end})
  Sections[_o6417]:CheckBox({Name = "Use Reroll Tokens", Default = true, Callback = function(_o6427)
  end}, "WriteHere")
  Sections[_o6417]:CheckBox({Name = "Use Star Remnants", Default = true, Callback = function(_o6428)
  end}, "WriteHere")
  Sections[_o6417]:Slider({Name = "Roll Delay", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 5, Default = 1.5, Callback = function(_o6429)
  end}, "WriteHere")
  Sections[_o6417]:Dropdown({Name = "Roll Unit", Search = true, Multi = false, Required = false, Options = AnimeAdventuresLibrary:ReturnUnitLabels(), Default = 1, Callback = function(_o6430)
  end}, "WriteHere")
  Sections[_o6417]:Dropdown({Name = "Target Traits", Search = true, Multi = true, Required = false, Options = AnimeAdventuresLibrary:ReturnTraitNames(), Default = {}, Callback = function(_o6431)
  end}, "WriteHere")
  Sections[_o6417]:Divider()
  Sections[_o6417]:Toggle({Name = "Auto Roll Stats", KeybindEnabled = true, Default = false, Callback = function(_o6432)
    Utility:KillMaidInstance("AutoRollStats")
    if not _o6432 then
      return
    end
    Maid.AutoRollStats = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Roll_Stats"].State do
        local _o6433 = false
        repeat
          task.wait(NonomyLibrary:ReturnFeatures()["Roll_Delay"]:GetValue() * (0.80000000000000004 + math.random() * 0.40000000000000002))
          if not AnimeAdventuresLibrary:IsLobby() then
            _o6433 = true
            break
          end
          local _o6434 = NonomyLibrary:ReturnFeatures()
          local _o6435 = AnimeAdventuresLibrary:GetUnitUuidFromLabel(_o6434["Roll_Unit"]:GetSelected())
          local _o6436 = _o6435 and AnimeAdventuresLibrary:GetProfile().collection.owned_units[_o6435]
          if not _o6436 then
            Utility:Notify("Auto Roll Stats", "Pick a unit to roll first.", 5)
            _o6434["Auto_Roll_Stats"]:UpdateState(false, true)
            break
          end
          if AnimeAdventuresLibrary:MeetsStatGoal(_o6436, _o6434["Stat_Goal"]:GetSelected()) then
            local _o6437 = AnimeAdventuresLibrary:GetStatGrades(_o6436)
            Utility:Notify("Auto Roll Stats", string.format("Hit %s / %s / %s, stopping.", tostring(_o6437.potency_stat), tostring(_o6437.speed_stat), tostring(_o6437.range_stat)), 10)
            _o6434["Auto_Roll_Stats"]:UpdateState(false, true)
            break
          end
          if AnimeAdventuresLibrary:GetBalance("Item", "reroll_stat_all") <= 0 then
            Utility:Notify("Auto Roll Stats", "Out of stat rerolls.", 6)
            _o6434["Auto_Roll_Stats"]:UpdateState(false, true)
            break
          end
          AnimeAdventuresLibrary:Invoke("reroll_base_stats_all", _o6435)
          _o6433 = true
        until true
        if not _o6433 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6417]:Dropdown({Name = "Stat Goal", Search = false, Multi = false, Required = true, Options = AnimeAdventuresLibrary.StatGrades, Default = 11, Callback = function(_o6438)
  end}, "WriteHere")
end
_o6174["Games/Anime Adventures/Features/Unit Management.lua"] = function(...)
  local _o6439 = "Unit Management"
  Sections[_o6439]:Toggle({Name = "Auto Equip Best", KeybindEnabled = true, Default = false, Callback = function(_o6440)
    Utility:KillMaidInstance("AutoEquipBest")
    if not _o6440 then
      return
    end
    Maid.AutoEquipBest = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Equip_Best"].State do
        local _o6441 = false
        repeat
          task.wait(5)
          if not AnimeAdventuresLibrary:IsLobby() or Maid.AutoJoinBusy or AnimeAdventuresLibrary:GetOwnedRoom() then
            _o6441 = true
            break
          end
          local _o6442, _o6443 = AnimeAdventuresLibrary:GetBestTeam(AnimeAdventuresLibrary:GetUnlockedSlots(), NonomyLibrary:ReturnFeatures()["Include_Farm_Unit"].State), {}
          for _o6444, _o6445 in ipairs(_o6442) do
            _o6443[_o6445.Uuid] = true
          end
          local _o6446 = AnimeAdventuresLibrary:GetProfile()
          for _o6447, _o6448 in pairs(_o6446.collection.equipped_units) do
            if not _o6443[_o6448] then
              Maid.AutoEquipBusy = true
              AnimeAdventuresLibrary:Invoke("unequip_unit", _o6448)
              task.wait(0.40000000000000002 + math.random() * 0.29999999999999999)
            end
          end
          for _o6449, _o6450 in ipairs(_o6442) do
            if not AnimeAdventuresLibrary:IsEquipped(_o6450.Uuid) then
              Maid.AutoEquipBusy = true
              AnimeAdventuresLibrary:Invoke("equip_unit", _o6450.Uuid)
              task.wait(0.40000000000000002 + math.random() * 0.29999999999999999)
            end
          end
          Utility:KillMaidInstance("AutoEquipBusy")
          _o6441 = true
        until true
        if not _o6441 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6439]:CheckBox({Name = "Include Farm Unit", Default = true, Callback = function(_o6451)
  end}, "WriteHere")
  Sections[_o6439]:Divider()
  Sections[_o6439]:Toggle({Name = "Auto Evolve Units", KeybindEnabled = true, Default = false, Callback = function(_o6452)
    Utility:KillMaidInstance("AutoEvolveUnits")
    if not _o6452 then
      return
    end
    Maid.AutoEvolveUnits = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Evolve_Units"].State do
        local _o6453 = false
        repeat
          task.wait(15)
          if not AnimeAdventuresLibrary:IsLobby() or AnimeAdventuresLibrary:GetOwnedRoom() then
            _o6453 = true
            break
          end
          local _o6454 = AnimeAdventuresLibrary:Invoke("get_evolve_ready_units")
          for _o6455, _o6456 in ipairs(type(_o6454) == "table" and _o6454 or {}) do
            Maid.AutoEquipBusy = true
            AnimeAdventuresLibrary:Invoke("evolve_unit", _o6456)
            Utility:Notify("Auto Evolve Units", "Evolved a unit.", 4)
            task.wait(2 + math.random())
          end
          Utility:KillMaidInstance("AutoEquipBusy")
          _o6453 = true
        until true
        if not _o6453 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6439]:Divider()
  Sections[_o6439]:Toggle({Name = "Auto Fodder Units", KeybindEnabled = true, Default = false, Callback = function(_o6457)
    Utility:KillMaidInstance("AutoFodderUnits")
    if not _o6457 then
      return
    end
    Maid.AutoFodderUnits = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Fodder_Units"].State do
        local _o6458 = false
        repeat
          task.wait(8)
          if not AnimeAdventuresLibrary:IsLobby() or AnimeAdventuresLibrary:GetOwnedRoom() then
            _o6458 = true
            break
          end
          local _o6459 = NonomyLibrary:ReturnFeatures()
          local _o6460, _o6461 = AnimeAdventuresLibrary:GetSellableUnits(_o6459["Fodder_Rarities"]:GetOptions(), _o6459["Keep_Shiny"].State, _o6459["Keep_Traited"].State), _o6459["Fodder_Action"]:GetSelected() == "Feed Team" and AnimeAdventuresLibrary:GetFeedTarget()
          if #_o6460 == 0 then
            _o6458 = true
            break
          end
          Maid.AutoFodderBusy = true
          task.delay(3, Utility.KillMaidInstance, Utility, "AutoFodderBusy")
          if _o6461 then
            AnimeAdventuresLibrary:Invoke("feed_units", _o6461.Uuid, _o6460)
            Utility:Notify("Auto Fodder Units", "Fed " .. #_o6460 .. " unit" .. (#_o6460 == 1 and "" or "s") .. " to " .. tostring(_o6461.Unit.name) .. ".", 4)
          else
            AnimeAdventuresLibrary:Invoke("sell_units", _o6460)
            Utility:Notify("Auto Fodder Units", "Sold " .. #_o6460 .. " unit" .. (#_o6460 == 1 and "" or "s") .. ".", 4)
          end
          _o6458 = true
        until true
        if not _o6458 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6439]:CheckBox({Name = "Keep Shiny", Default = true, Callback = function(_o6462)
  end}, "WriteHere")
  Sections[_o6439]:CheckBox({Name = "Keep Traited", Default = true, Callback = function(_o6463)
  end}, "WriteHere")
  Sections[_o6439]:Dropdown({Name = "Fodder Action", Search = false, Multi = false, Required = true, Options = {"Feed Team", "Sell"}, Default = 1, Callback = function(_o6464)
  end}, "WriteHere")
  Sections[_o6439]:Dropdown({Name = "Fodder Rarities", Search = false, Multi = true, Required = false, Options = AnimeAdventuresLibrary.RarityOrder, Default = {"Rare"}, Callback = function(_o6465)
  end}, "WriteHere")
end
_o6174["Games/Anime Adventures/Features/Webhooks.lua"] = function(...)
  local _o6466, _o6467 = "Webhooks", 0
  Sections[_o6466]:Paragraph({Header = "Setting it up!", Body = "To obtain your webhook link, navigate to the Discord server, edit the channel, and then go to integrations and add a new webhook."})
  Sections[_o6466]:Toggle({Name = "Enable Webhooks", KeybindEnabled = true, Default = false, Callback = function(_o6468)
    Utility:KillMaidInstance("AnimeAdventuresWebhooks")
    if not _o6468 then
      return
    end
    Maid.AnimeAdventuresWebhooks = task.spawn(function()
      local _o6469, _o6470, _o6471, _o6472 = AnimeAdventuresLibrary:GetOwnedUuids(), AnimeAdventuresLibrary:GetResultsSettings(), nil, nil
      while NonomyLibrary:ReturnFeatures()["Enable_Webhooks"].State do
        local _o6473 = false
        repeat
          task.wait(0.5)
          local _o6474 = NonomyLibrary:ReturnFeatures()
          local _o6475, _o6476 = _o6474["Webhook_Link"]:GetInput(), _o6474["Webhook_Ping_Mode"]:GetSelected()
          local _o6477 = {Mode = _o6476 == "Specific User ID" and "UserId" or _o6476, UserId = _o6474["Webhook_Ping_User_ID"]:GetInput()}
          if not Webhook:ValidateInput(_o6475) then
            _o6473 = true
            break
          end
          local _o6478, _o6479, _o6480 = not AnimeAdventuresLibrary:IsLobby() and AnimeAdventuresLibrary:GetResultsSettings(), _o6474["Webhook_Milestones"].State and _o6474["Milestone_Types"]:GetOptions() or {}, AnimeAdventuresLibrary:GetProfile()
          local _o6481, _o6482 = _o6480 and _o6480.gem_amount, AnimeAdventuresLibrary:GetPlayerLevel()
          if _o6481 and _o6481 > 0 then
            if _o6471 and _o6481 > _o6471 and _o6479["Gem Milestones"] then
              for _o6483, _o6484 in ipairs(AnimeAdventuresLibrary:GetGemMilestones(_o6471, _o6481)) do
                task.spawn(Webhook.SendEventMessage, Webhook, _o6475, "AnimeAdventuresMilestone", {Title = "Reached " .. (_o6484 >= 1000000 and _o6484 / 1000000 .. "M" or _o6484 / 1000 .. "K") .. " gems", Fields = {{"Gems", math.floor(_o6481)}}}, _o6477)
              end
            end
            _o6471 = math.max(_o6471 or 0, _o6481)
          end
          if _o6482 and _o6482 > 0 then
            if _o6472 and _o6482 > _o6472 and _o6482 - _o6472 <= 3 and _o6479["Level Ups"] then
              task.spawn(Webhook.SendEventMessage, Webhook, _o6475, "AnimeAdventuresMilestone", {Title = "Reached level " .. _o6482, Fields = {{"Level", _o6482}}}, _o6477)
            end
            _o6472 = math.max(_o6472 or 0, _o6482)
          end
          if _o6478 and _o6478 ~= _o6470 and _o6478.victory ~= nil then
            _o6470 = _o6478
            _o6467 = _o6467 + 1
            if _o6478.first_completion and _o6479["First Clears"] then
              local _o6485 = AnimeAdventuresLibrary:GetMatchResults(_o6478).Level
              task.spawn(Webhook.SendEventMessage, Webhook, _o6475, "AnimeAdventuresMilestone", {Title = "First clear: " .. _o6485, Fields = {{"Stage", _o6485}, {"Bonus Gems", "+" .. math.floor(_o6478.first_completion_gems or 0)}}}, _o6477)
            end
            if _o6474["Webhook_Match_Results"].State then
              local _o6486 = AnimeAdventuresLibrary:GetMatchResults(_o6478)
              _o6486.Matches = _o6467
              task.spawn(Webhook.SendEventMessage, Webhook, _o6475, "AnimeAdventuresMatch", _o6486)
            end
          end
          local _o6487, _o6488 = _o6474["Webhook_Rarities"]:GetOptions(), AnimeAdventuresLibrary:GetOwnedUuids()
          for _o6489, _o6490 in ipairs(AnimeAdventuresLibrary:GetOwnedUnits()) do
            if not _o6469[_o6490.Uuid] and _o6474["Webhook_New_Units"].State and (_o6487[_o6490.Unit.rarity] or _o6490.Data.shiny) then
              task.spawn(Webhook.SendEventMessage, Webhook, _o6475, "AnimeAdventuresUnit", {Name = _o6490.Unit.name, Rarity = _o6490.Unit.rarity, Shiny = _o6490.Data.shiny, Gems = AnimeAdventuresLibrary:GetProfile().gem_amount}, _o6477)
            end
          end
          _o6469 = _o6488
          _o6473 = true
        until true
        if not _o6473 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6466]:Button({Name = "Test Discord Webhook", KeybindEnabled = true, Callback = function()
    Webhook:TestDiscordWebhook(NonomyLibrary:ReturnFeatures()["Webhook_Link"]:GetInput())
  end}, "WriteHere")
  Sections[_o6466]:CheckBox({Name = "Webhook Match Results", PreferenceGroup = "Webhooks", Default = true, Callback = function(_o6491)
  end}, "WriteHere"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Match_Results"))
  Sections[_o6466]:CheckBox({Name = "Webhook New Units", PreferenceGroup = "Webhooks", Default = true, Callback = function(_o6492)
  end}, "WriteHere"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_New_Units"))
  Sections[_o6466]:CheckBox({Name = "Webhook Milestones", PreferenceGroup = "Webhooks", Default = true, Callback = function(_o6493)
  end}, "WriteHere"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Milestones"))
  Sections[_o6466]:Input({Name = "Discord Webhook", PreferenceGroup = "Webhooks", Placeholder = "https://discord.com/api/webhooks/...", AcceptedCharacters = "All", Callback = function(_o6494)
  end}, "Webhook_Link"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Link"))
  Sections[_o6466]:Input({Name = "Discord User ID To Ping", PreferenceGroup = "Webhooks", Placeholder = "123456789012345678", AcceptedCharacters = "All", Callback = function(_o6495)
  end}, "Webhook_Ping_User_ID"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_User_ID"))
  Sections[_o6466]:Dropdown({Name = "Webhook Rarities", PreferenceGroup = "Webhooks", Search = false, Multi = true, Required = false, Options = AnimeAdventuresLibrary.RarityOrder, Default = {"Legendary", "Mythic", "Secret", "Exclusive"}, Callback = function(_o6496)
  end}, "WriteHere")
  Sections[_o6466]:Dropdown({Name = "Milestone Types", PreferenceGroup = "Webhooks", Search = false, Multi = true, Required = false, Options = {"Gem Milestones", "Level Ups", "First Clears"}, Default = {"Gem Milestones", "Level Ups", "First Clears"}, Callback = function(_o6497)
  end}, "WriteHere")
  Sections[_o6466]:Dropdown({Name = "Webhook Ping Mode", PreferenceGroup = "Webhooks", Search = false, Multi = false, Required = true, Options = {"None", "Everyone", "Specific User ID"}, Default = 1, Callback = function(_o6498)
  end}, "WriteHere"):UpdateSelection(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_Mode"))
end
_o6174["Games/Anime Adventures/Library/AnimeAdventuresLibrary.lua"] = function(...)
  local _o6499, _o6500 = {}, Services.ReplicatedStorage:WaitForChild("src")
  local _o6501 = require(_o6500:WaitForChild("Loader"))
  _o6499.Units = require(_o6500.Data.Units)
  _o6499.Levels = require(_o6500.Data.Levels)
  _o6499.Worlds = require(_o6500.Data.Worlds)
  _o6499.WorldOrder = require(_o6500.Data.WorldLevelOrder)
  _o6499.Util = require(_o6500.Util)
  _o6499.GameplaySettings = require(_o6500.Data.GameplaySettings)
  _o6499.Banners = require(_o6500.Data.Banners)
  _o6499.PlayerLevelRewards = require(_o6500.Data.PlayerLevelRewards)
  _o6499.Challenges = require(_o6500.Data.ChallengeAndRewards)
  _o6499.Traits = require(_o6500.Data.Traits)
  _o6499.Items = require(_o6500.Data.Items)
  _o6499.TraitRerollItems = {"star_remnant_limited", "star_remnant", "trait_reroll_legacy"}
  _o6499.StatGrades = {"C-", "C", "C+", "B-", "B", "B+", "A-", "A", "A+", "S-", "S", "S+", "SS", "SSS"}
  _o6499.MissionBoards = {{Current = "request_current_missions", Accept = "request_claim_mission", Profile = "missions_data"}, {Current = "request_current_dailymissions", Accept = "request_claim_dailymission", Profile = "dailymissions_data"}}
  _o6499.Codes = {"CELESTIALCOMPASSU21", "AACOMEBACK", "APRILFOOLS", "SUMMERCOMEBACK"}
  _o6499.RarityOrder = {"Rare", "Epic", "Legendary", "Mythic", "Secret", "Exclusive"}
  _o6499.BannerNames = {EventClover = "Gem Banner", Legacy = "Legacy Banner", MistyVillage = "Misty Village", Summer2026 = "Summer 2026"}
  _o6499.PathStep = 2
  _o6499.UnitSpacing = 4.5
  _o6499.RoadMargin = 2
  _o6499.SpotRadii = {4, 6, 9, 13}
  _o6499.SpotAngles = 12
  _o6499.PlacementFocuses = {"Coverage", "Near Base", "Near Spawn"}
  _o6499.JoinModes = {"Story Progression", "Story", "Infinite", "Legend Stage", "Raid", "Infinity Castle", "Portal", "Event", "Challenge", "Daily Challenge"}
  _o6499.PresetRoomModes = {Event = {"_EVENT_CHALLENGES", "Lobbies"}, Challenge = {"_CHALLENGES", "Challenges"}, ["Daily Challenge"] = {"_CHALLENGES", "DailyChallenge"}}
  function _o6499.GetService(_o6502, _o6503)
    return _o6501.load_client_service(nil, _o6503)
  end
  function _o6499.GetCoreService(_o6504, _o6505)
    return _o6501.load_core_service(nil, _o6505)
  end
  function _o6499.Invoke(_o6506, _o6507, ...)
    local _o6508 = _o6506:GetService("EndpointsClient")
    local _o6509 = table.pack(pcall(_o6508.invoke_server, _o6507, ...))
    if not _o6509[1] then
      return false, _o6509[2]
    end
    return table.unpack(_o6509, 2, _o6509.n)
  end
  function _o6499.IsLobby(_o6510)
    return _o6501.IsLobby == true
  end
  function _o6499.GetProfile(_o6511)
    local _o6512, _o6513 = _o6511:GetService("EndpointsClient"), os.clock()
    while not (_o6512.session and _o6512.session.profile_data and _o6512.session.profile_data.collection) and os.clock() - _o6513 < 30 do
      task.wait(0.5)
    end
    return _o6512.session and _o6512.session.profile_data
  end
  function _o6499.GetLevelData(_o6514)
    return _o6501.LevelData
  end
  function _o6499.GetYen(_o6515)
    local _o6516 = Utility:GetPlayer():FindFirstChild("_stats")
    return _o6516 and _o6516.resource.Value or 0
  end
  function _o6499.GetMatchState(_o6517)
    local _o6518, _o6519, _o6520 = workspace:FindFirstChild("_DATA"), workspace:FindFirstChild("_wave_num"), workspace:FindFirstChild("_is_last_wave")
    return {Started = _o6518 and _o6518.GameStarted.Value or false, Finished = _o6518 and _o6518.GameFinished.Value or false, Voted = _o6518 and _o6518.VoteStart.VotingFinished.Value or false, Wave = _o6519 and _o6519.Value or 0, LastWave = _o6520 and _o6520.Value or false}
  end
  function _o6499.IsPromptHidden(_o6521, _o6522)
    local _o6523 = _o6521:GetService("GUIService")[_o6522]
    local _o6524 = type(_o6523) == "table" and _o6523.screenGUI
    return typeof(_o6524) == "Instance" and _o6524:IsA("LayerCollector") and not _o6524.Enabled
  end
  function _o6499.IsStartVoteOpen(_o6525)
    local _o6526 = workspace:FindFirstChild("_DATA")
    local _o6527 = _o6526 and _o6526:FindFirstChild("VoteStart")
    return _o6527 ~= nil and not _o6527.VotingFinished.Value and _o6527.StartTime.Value > 0 and not _o6525:IsPromptHidden("start_vote_ui")
  end
  function _o6499.IsDifficultyVoteOpen(_o6528)
    local _o6529 = workspace:FindFirstChild("_DATA")
    local _o6530 = _o6529 and _o6529:FindFirstChild("Difficulty")
    return _o6530 ~= nil and not _o6530.DifficultyDecided.Value and _o6530.StartTime.Value > 0 and not _o6528:IsPromptHidden("difficulty_vote_ui")
  end
  function _o6499.GetCostScale(_o6531)
    local _o6532, _o6533 = workspace:FindFirstChild("_DATA"), 1
    for _o6534, _o6535 in ipairs({"GameModifiers", "LevelModifiers"}) do
      local _o6536 = _o6532 and _o6532:FindFirstChild(_o6535) and _o6532[_o6535]:FindFirstChild("player_cost_scale")
      _o6533 = _o6533 * (_o6536 and _o6536.Value or 1)
    end
    return _o6533
  end
  function _o6499.GetPlacedUnits(_o6537)
    local _o6538, _o6539, _o6540 = {}, Utility:GetPlayer(), workspace:FindFirstChild("_UNITS")
    for _o6541, _o6542 in ipairs(_o6540 and _o6540:GetChildren() or {}) do
      local _o6543 = _o6542:FindFirstChild("_stats")
      if _o6543 and _o6543:FindFirstChild("player") and _o6543.player.Value == _o6539 then
        table.insert(_o6538, _o6542)
      end
    end
    return _o6538
  end
  function _o6499.GetMaxEnemyProgress(_o6544)
    local _o6545, _o6546, _o6547 = _o6544:GetCoreService("PathService"), workspace:FindFirstChild("_UNITS"), 0
    for _o6548, _o6549 in ipairs(_o6546 and _o6546:GetChildren() or {}) do
      local _o6550 = _o6549:FindFirstChild("_stats")
      if _o6550 and _o6550:FindFirstChild("base") and _o6550.base.Value == "pve" then
        local _o6551, _o6552 = pcall(_o6545.get_unit_path_progress, _o6549)
        if _o6551 and type(_o6552) == "number" then
          _o6547 = math.max(_o6547, _o6552)
        end
      end
    end
    return _o6547
  end
  function _o6499.GetUpgradeCost(_o6553, _o6554)
    local _o6555 = _o6554:FindFirstChild("_stats")
    local _o6556 = _o6555 and _o6553.Units[_o6555.id.Value]
    if not _o6556 or not _o6556.upgrade or _o6555.upgrade.Value >= _o6555.max_upgrade.Value then
      return nil
    end
    local _o6557 = _o6556.upgrade[_o6555.upgrade.Value + 1]
    return _o6557 and _o6557.cost and _o6557.cost * _o6555.upgrade_cost_multiplier.Value
  end
  function _o6499.IsFarmUnit(_o6558, _o6559)
    return _o6559.farm_amount ~= nil
  end
  function _o6499.IsSupportUnit(_o6560, _o6561)
    return _o6561._NO_ATTACKS_UNIT == true and not _o6560:IsFarmUnit(_o6561)
  end
  function _o6499.GetUnitDps(_o6562, _o6563, _o6564)
    local _o6565 = not _o6563.attack_cooldown and _o6563.active_attack_stats
    local _o6566, _o6567 = _o6563.damage or 0, _o6563.attack_cooldown or _o6565 and _o6565.attack_cooldown or 1
    for _o6568 = 1, _o6564 do
      local _o6569 = _o6563.upgrade and _o6563.upgrade[_o6568]
      if _o6569 then
        _o6566 = _o6569.damage or _o6566
        _o6567 = _o6569.attack_cooldown or _o6565 and _o6569.active_attack_stats and _o6569.active_attack_stats.attack_cooldown or _o6567
      end
    end
    return _o6566 / math.max(_o6567, 0.10000000000000001)
  end
  function _o6499.IsAbilityReady(_o6570, _o6571)
    local _o6572, _o6573 = pcall(_o6570:GetCoreService("UnitServiceCore").get_active_id, _o6571)
    if not _o6572 or not _o6573 or Services.CollectionService:HasTag(_o6571, "dying_units") then
      return false
    end
    local _o6574 = table.pack(pcall(_o6570:GetService("AttacksReplicate").get_current_active_attack_cooldown, _o6571, _o6573))
    return _o6574[1] and (_o6574[3] or not _o6574[5]) or false
  end
  function _o6499.GetPlaceValue(_o6575, _o6576)
    return _o6575:GetUnitDps(_o6576, 0) / math.max(_o6576.cost or 1, 1)
  end
  function _o6499.GetUpgradeValue(_o6577, _o6578, _o6579)
    local _o6580 = _o6578._stats
    local _o6581, _o6582 = _o6577.Units[_o6580.id.Value], _o6580.upgrade.Value
    return (_o6577:GetUnitDps(_o6581, _o6582 + 1) - _o6577:GetUnitDps(_o6581, _o6582)) / math.max(_o6579, 1)
  end
  function _o6499.GetEquippedUnits(_o6583)
    local _o6584, _o6585 = _o6583:GetProfile(), {}
    if not _o6584 then
      return _o6585
    end
    for _o6586, _o6587 in pairs(_o6584.collection.equipped_units) do
      local _o6588 = _o6584.collection.owned_units[_o6587]
      local _o6589 = _o6588 and _o6583.Units[_o6588.unit_id]
      if _o6589 then
        table.insert(_o6585, {Slot = tonumber(_o6586) or _o6586, Uuid = _o6587, Id = _o6588.unit_id, Unit = _o6589})
      end
    end
    table.sort(_o6585, function(_o6590, _o6591)
      return tostring(_o6590.Slot) < tostring(_o6591.Slot)
    end)
    return _o6585
  end
  function _o6499.CountPlaced(_o6592, _o6593, _o6594)
    local _o6595 = 0
    for _o6596, _o6597 in ipairs(_o6594) do
      if _o6597._stats.id.Value == _o6593 then
        _o6595 = _o6595 + 1
      end
    end
    return _o6595
  end
  function _o6499.GetPathSamples(_o6598)
    local _o6599, _o6600 = _o6598:GetCoreService("PathService"), workspace:FindFirstChild("_BASES")
    local _o6601, _o6602 = _o6600 and _o6600:FindFirstChild("pve") and _o6599.PATH_CACHE[_o6600.pve], {}
    for _o6603, _o6604 in pairs(_o6601 or {}) do
      local _o6605 = false
      repeat
        if _o6599.HIDDEN_MOCK_LANES[_o6603.Name] or not _o6604.points then
          _o6605 = true
          break
        end
        local _o6606 = 0
        for _o6607 = 1, #_o6604.points - 1 do
          local _o6608, _o6609 = _o6604.points[_o6607].position, _o6604.points[_o6607 + 1].position
          local _o6610 = (_o6609 - _o6608).Magnitude
          local _o6611 = math.max(1, math.floor(_o6610 / _o6598.PathStep))
          for _o6612 = 0, _o6611 - 1 do
            table.insert(_o6602, {Position = _o6608:Lerp(_o6609, _o6612 / _o6611), Progress = _o6606 + _o6610 * _o6612 / _o6611})
          end
          _o6606 = _o6606 + _o6610
        end
        for _o6613, _o6614 in ipairs(_o6602) do
          _o6614.Total = _o6614.Total or _o6606
        end
        _o6605 = true
      until true
      if not _o6605 then
        break
      end
    end
    return _o6602
  end
  function _o6499.GetCoverage(_o6615, _o6616, _o6617, _o6618)
    local _o6619, _o6620 = 0, _o6616 * Vector3.new(1, 0, 1)
    for _o6621, _o6622 in ipairs(_o6618) do
      if (_o6622.Position * Vector3.new(1, 0, 1) - _o6620).Magnitude <= _o6617 then
        _o6619 = _o6619 + 1
      end
    end
    return _o6619
  end
  function _o6499.IsSpotFree(_o6623, _o6624, _o6625)
    local _o6626 = workspace:FindFirstChild("_UNITS")
    for _o6627, _o6628 in ipairs(_o6626 and _o6626:GetChildren() or {}) do
      local _o6629, _o6630 = _o6628:FindFirstChild("HumanoidRootPart"), _o6628:FindFirstChild("_stats")
      local _o6631 = _o6630 and _o6630:FindFirstChild("base") and _o6630.base.Value == "pve"
      if _o6629 and not _o6631 and ((_o6629.Position - _o6624) * Vector3.new(1, 0, 1)).Magnitude < _o6625 then
        return false
      end
    end
    return true
  end
  function _o6499.IsValidSpot(_o6632, _o6633, _o6634)
    local _o6635 = _o6632:GetCoreService("PlacementCore")
    local _o6636 = _o6635.raycast(_o6633 + Vector3.new(0, 30, 0), Vector3.new(0, -80, 0))
    if not _o6636 or not _o6635.is_valid_raycast_hit(_o6636.Instance, _o6634) then
      return nil
    end
    local _o6637 = _o6635.get_road_spot(_o6636.Position)
    if _o6634.road_unit then
      return _o6637 and _o6637 <= _o6635.ROAD_DISTANCE and _o6636.Position or nil
    end
    if _o6637 and _o6637 <= _o6635.ROAD_DISTANCE + _o6632.RoadMargin then
      return nil
    end
    return _o6636.Position
  end
  function _o6499.FindPlacementSpot(_o6638, _o6639, _o6640, _o6641)
    local _o6642, _o6643 = -math.huge
    local _o6644, _o6645, _o6646 = _o6639.range or 10, math.max(_o6638.UnitSpacing, (_o6639.override_hitbox_radius or 0) * 2), _o6638:IsFarmUnit(_o6639) or _o6639._NO_ATTACKS_UNIT
    for _o6647 = 1, #_o6640, 3 do
      local _o6648 = _o6640[_o6647]
      for _o6649, _o6650 in ipairs(_o6638.SpotRadii) do
        for _o6651 = 0, _o6638.SpotAngles - 1 do
          local _o6652 = _o6651 * math.pi * 2 / _o6638.SpotAngles
          local _o6653 = _o6638:IsValidSpot(_o6648.Position + Vector3.new(math.cos(_o6652) * _o6650, 0, math.sin(_o6652) * _o6650), _o6639)
          if _o6653 and _o6638:IsSpotFree(_o6653, _o6645) then
            local _o6654
            if _o6646 then
              _o6654 = -_o6638:GetCoverage(_o6653, 12, _o6640)
            else
              _o6654 = _o6638:GetCoverage(_o6653, _o6644, _o6640)
              if _o6641 == "Near Base" then
                _o6654 = _o6654 + _o6648.Progress / _o6648.Total * _o6654 * 0.5
              elseif _o6641 == "Near Spawn" then
                _o6654 = _o6654 + (1 - _o6648.Progress / _o6648.Total) * _o6654 * 0.5
              end
            end
            if _o6654 > _o6642 then
              _o6643, _o6642 = _o6653, _o6654
            end
          end
        end
      end
    end
    return _o6643, _o6642
  end
  function _o6499.PlaceUnit(_o6655, _o6656, _o6657)
    return _o6655:Invoke("spawn_unit", _o6656, _o6655.Util.CFramePLV(_o6657, Vector3.new(0, 0, -1)))
  end
  function _o6499.UpgradeUnit(_o6658, _o6659)
    return _o6658:Invoke("upgrade_unit_ingame", _o6659)
  end
  function _o6499.SellUnit(_o6660, _o6661)
    return _o6660:Invoke("sell_unit_ingame", _o6661)
  end
  function _o6499.FindPlacedNear(_o6662, _o6663, _o6664, _o6665)
    local _o6666, _o6667 = _o6665 or 3
    for _o6668, _o6669 in ipairs(_o6662:GetPlacedUnits()) do
      local _o6670 = _o6669:FindFirstChild("HumanoidRootPart")
      local _o6671 = _o6670 and ((_o6670.Position - _o6664) * Vector3.new(1, 0, 1)).Magnitude
      if _o6671 and (not _o6663 or _o6669._stats.id.Value == _o6663) and _o6671 < _o6666 then
        _o6667, _o6666 = _o6669, _o6671
      end
    end
    return _o6667
  end
  function _o6499.GetEquippedUuid(_o6672, _o6673)
    for _o6674, _o6675 in ipairs(_o6672:GetEquippedUnits()) do
      if _o6675.Id == _o6673 then
        return _o6675.Uuid
      end
    end
    return nil
  end
  function _o6499.GetMacroFolder(_o6676)
    local _o6677 = Utility:DataPath("Macros")
    if not isfolder(_o6677) then
      makefolder(_o6677)
    end
    return _o6677 .. "/"
  end
  function _o6499.ReturnMacroNames(_o6678)
    local _o6679 = {}
    for _o6680, _o6681 in ipairs(listfiles(_o6678:GetMacroFolder())) do
      local _o6682 = _o6681:match("([^/\\]+)%.json$")
      if _o6682 then
        table.insert(_o6679, _o6682)
      end
    end
    table.sort(_o6679)
    return _o6679
  end
  function _o6499.LoadMacro(_o6683, _o6684)
    local _o6685, _o6686 = pcall(function()
      return Services.HttpService:JSONDecode(readfile(_o6683:GetMacroFolder() .. _o6684 .. ".json"))
    end)
    return _o6685 and type(_o6686) == "table" and type(_o6686.Steps) == "table" and _o6686 or nil
  end
  function _o6499.SaveMacro(_o6687, _o6688, _o6689)
    return pcall(writefile, _o6687:GetMacroFolder() .. _o6688 .. ".json", Services.HttpService:JSONEncode(_o6689))
  end
  function _o6499.GetMapId(_o6690)
    local _o6691 = _o6690:GetLevelData()
    return _o6691 and _o6691.map
  end
  function _o6499.GetCardOptions(_o6692)
    local _o6693 = _o6692:GetService("GUIService").roguelike_select_ui
    if not _o6693 or not _o6693.screenGUI or not _o6693.screenGUI.Enabled then
      return nil
    end
    local _o6694 = {}
    for _o6695, _o6696 in pairs(_o6693.option_frames or {}) do
      local _o6697 = {}
      for _o6698, _o6699 in ipairs(typeof(_o6696) == "Instance" and _o6696:GetDescendants() or {}) do
        if _o6699:IsA("TextLabel") and _o6699.Name ~= "Votes" then
          table.insert(_o6697, _o6699.Text)
        end
      end
      local _o6700 = table.concat(_o6697, " ")
      table.insert(_o6694, {Key = _o6695, Text = _o6700, Reward = _o6700:find("Pearls") ~= nil or _o6700:find("Gems") ~= nil or _o6700:find("Reward") ~= nil})
    end
    table.sort(_o6694, function(_o6701, _o6702)
      return tostring(_o6701.Key) < tostring(_o6702.Key)
    end)
    return _o6694, _o6693._show_id
  end
  function _o6499.ChooseCard(_o6703, _o6704, _o6705)
    for _o6706, _o6707 in ipairs(_o6704) do
      if _o6707.Reward == (_o6705 == "Bonus Rewards") then
        return _o6707
      end
    end
    return _o6704[1]
  end
  function _o6499.IsVictory(_o6708)
    local _o6709 = _o6708:GetResultsSettings()
    return _o6709 and _o6709.victory == true or false
  end
  function _o6499.FormatRewardList(_o6710, _o6711)
    local _o6712 = {}
    for _o6713, _o6714 in pairs(type(_o6711) == "table" and _o6711 or {}) do
      if type(_o6714) == "number" then
        local _o6715 = _o6710.Items[_o6713]
        table.insert(_o6712, tostring(type(_o6715) == "table" and _o6715.name or _o6713) .. " x" .. _o6714)
      elseif type(_o6714) == "table" then
        local _o6716 = _o6714.unit_id or _o6714.item_id or _o6714.id
        local _o6717 = _o6716 and _o6710.Units[_o6716]
        table.insert(_o6712, _o6717 and _o6717.name or tostring(_o6716 or _o6713))
      else
        table.insert(_o6712, tostring(_o6714))
      end
    end
    return table.concat(_o6712, "\n")
  end
  function _o6499.GetGemMilestones(_o6718, _o6719, _o6720)
    local _o6721, _o6722 = {}, 1000
    while _o6722 <= _o6720 do
      for _o6723, _o6724 in ipairs({1, 2, 3, 5}) do
        local _o6725 = _o6724 * _o6722
        if _o6725 > _o6719 and _o6725 <= _o6720 then
          table.insert(_o6721, _o6725)
        end
      end
      _o6722 = _o6722 * 10
    end
    return _o6721
  end
  function _o6499.GetResultsSettings(_o6726)
    local _o6727 = _o6726:GetService("GUIService").results_ui
    return _o6727 and _o6727.settings
  end
  function _o6499.GetMatchResults(_o6728, _o6729)
    local _o6730 = _o6728:GetLevelData()
    return {Victory = _o6729.victory == true, Level = _o6730 and _o6728:GetLevelName(_o6730.id) or "Match", Wave = _o6728:GetMatchState().Wave, Gems = (_o6729.gem_reward or 0) + (_o6729.first_completion and _o6729.first_completion_gems or 0), XP = _o6729.xp_reward or 0, Items = _o6728:FormatRewardList(_o6729.item_reward), Units = _o6728:FormatRewardList(_o6729.new_units)}
  end
  function _o6499.GetSession(_o6731)
    return _o6731:GetService("EndpointsClient").session
  end
  function _o6499.IsLevelUnlocked(_o6732, _o6733, _o6734)
    local _o6735, _o6736, _o6737 = _o6732:GetCoreService("ProgressionServiceCore"), _o6732.Levels[_o6733], _o6732:GetSession()
    if not _o6736 or not _o6737 then
      return false
    end
    local _o6738 = select(2, pcall(_o6735.check_if_unlocked_level, _o6737, _o6736)) == true
    return _o6738 and (not _o6734 or select(2, pcall(_o6735.check_if_unlocked_difficulty, _o6737, _o6736, _o6734)) == true)
  end
  function _o6499.IsLevelFinished(_o6739, _o6740, _o6741)
    local _o6742, _o6743 = _o6739:GetCoreService("ProgressionServiceCore"), _o6739.Levels[_o6740]
    if not _o6743 then
      return false
    end
    if _o6741 and _o6741 ~= "Normal" then
      return select(2, pcall(_o6742.check_if_finished_difficulty, _o6739:GetSession(), _o6743, _o6741)) == true
    end
    return select(2, pcall(_o6742.check_if_finished_level, _o6739:GetSession(), _o6743)) == true
  end
  function _o6499.GetFirstUnfinished(_o6744, _o6745)
    for _o6746, _o6747 in ipairs(_o6744.WorldOrder.LEVEL_ORDER) do
      if not _o6744:IsLevelFinished(_o6747, _o6745) then
        return _o6747
      end
    end
    return nil
  end
  function _o6499.GetNextStoryLevel(_o6748, _o6749)
    local _o6750 = _o6748:GetFirstUnfinished(_o6749)
    return _o6750 and _o6748:IsLevelUnlocked(_o6750, _o6749) and _o6750 or nil
  end
  function _o6499.GetWorldName(_o6751, _o6752)
    local _o6753 = _o6751.Worlds[_o6752]
    return _o6753 and _o6753.name or _o6752
  end
  function _o6499.ReturnWorldNames(_o6754, _o6755)
    local _o6756 = {}
    for _o6757, _o6758 in ipairs(_o6754.WorldOrder[_o6755 or "WORLD_ORDER"]) do
      table.insert(_o6756, _o6754:GetWorldName(_o6758))
    end
    return _o6756
  end
  function _o6499.GetWorldId(_o6759, _o6760, _o6761)
    for _o6762, _o6763 in ipairs(_o6759.WorldOrder[_o6761 or "WORLD_ORDER"]) do
      if _o6759:GetWorldName(_o6763) == _o6760 then
        return _o6763
      end
    end
    return nil
  end
  function _o6499.GetWorldLevels(_o6764, _o6765)
    local _o6766, _o6767 = _o6764.Worlds[_o6765], {}
    for _o6768, _o6769 in pairs(_o6766 and _o6766.levels or {}) do
      local _o6770 = type(_o6769) == "table" and _o6769.id or _o6769
      table.insert(_o6767, {Act = tonumber(_o6768) or _o6768, Id = _o6770})
    end
    table.sort(_o6767, function(_o6771, _o6772)
      return tostring(_o6771.Act) < tostring(_o6772.Act)
    end)
    return _o6767
  end
  function _o6499.GetInfiniteLevel(_o6773, _o6774)
    local _o6775 = _o6773.Worlds[_o6774]
    return _o6775 and _o6775.infinite and _o6775.infinite.id
  end
  function _o6499.GetCastleFloor(_o6776)
    local _o6777 = _o6776:GetProfile().level_data.infinite_tower
    return _o6777 and _o6777.floor_reached or 1
  end
  function _o6499.GetCastleDifficulty(_o6778, _o6779, _o6780)
    local _o6781, _o6782 = pcall(_o6778:GetCoreService("InfiniteTowerServiceCore").has_unlocked_difficulty, _o6778:GetSession(), _o6779, _o6780)
    return _o6781 and _o6782 and _o6780 or "Normal"
  end
  function _o6499.IsCastleLocked(_o6783)
    return _o6783:GetService("LobbyServiceClient").infinity_castle_locked == true
  end
  function _o6499.IsCastleMatch(_o6784)
    local _o6785 = _o6784:GetLevelData()
    return _o6785 ~= nil and tostring(_o6785.id):find("__INFINITE_TOWER", 1, true) ~= nil
  end
  function _o6499.CanReplayCastleRoom(_o6786, _o6787)
    local _o6788, _o6789 = pcall(_o6786:GetCoreService("InfiniteTowerServiceCore").get_group_replay_room, _o6786:GetLevelData(), _o6787)
    return _o6788 and _o6789 ~= nil and _o6789 ~= false
  end
  function _o6499.GetLevelName(_o6790, _o6791)
    local _o6792 = _o6790.Levels[_o6791]
    if not _o6792 then
      return tostring(_o6791)
    end
    return _o6790:GetWorldName(_o6792.world) .. " " .. tostring(_o6792.name or _o6791)
  end
  function _o6499.GetJoinTarget(_o6793, _o6794, _o6795, _o6796, _o6797, _o6798, _o6799)
    local _o6800 = workspace._LOBBIES.Story
    if _o6794 == "Story Progression" then
      if _o6799 == "Normal" and not _o6793:GetFirstUnfinished("Normal") then
        return _o6793:GetNextStoryLevel("Hard"), _o6800, "Hard"
      end
      return _o6793:GetNextStoryLevel(_o6799), _o6800
    elseif _o6794 == "Infinite" then
      return _o6793:GetInfiniteLevel(_o6793:GetWorldId(_o6795)), _o6800
    end
    local _o6801, _o6802 = _o6793:GetWorldId(_o6795), _o6800
    if _o6794 == "Legend Stage" then
      _o6801 = _o6793:GetWorldId(_o6797, "LEGEND_WORLD_ORDER")
    elseif _o6794 == "Raid" then
      _o6801, _o6802 = _o6793:GetWorldId(_o6798, "RAID_WORLD_ORDER"), workspace._RAID.Raid
    end
    for _o6803, _o6804 in ipairs(_o6793:GetWorldLevels(_o6801)) do
      if tostring(_o6804.Act) == tostring(_o6796) then
        return _o6804.Id, _o6802
      end
    end
    local _o6805 = _o6793:GetWorldLevels(_o6801)
    return _o6805[1] and _o6805[1].Id, _o6802
  end
  function _o6499.GetRoomLevelData(_o6806, _o6807)
    local _o6808 = _o6806:GetService("LobbyServiceClient").more_lobby_params
    local _o6809 = _o6808 and _o6808[_o6807.Name]
    return _o6809 and _o6809._level_data or _o6806.Levels[_o6807.Level.Value]
  end
  function _o6499.MeetsRoomRequirements(_o6810, _o6811)
    local _o6812 = _o6810:GetRoomLevelData(_o6811)
    local _o6813 = _o6812 and _o6812.requirements or {}
    for _o6814, _o6815 in pairs(_o6813.required_levels or {}) do
      if not _o6810:IsLevelFinished(_o6815) then
        return false
      end
    end
    for _o6816 in pairs(_o6812 and _o6812.required_keys or {}) do
      if _o6810:GetBalance("Item", _o6816) <= 0 then
        return false
      end
    end
    return _o6812 ~= nil and (not _o6812.matchmaking_player_level_requirement or _o6810:GetPlayerLevel() >= _o6812.matchmaking_player_level_requirement)
  end
  function _o6499.GetPresetRoom(_o6817, _o6818, _o6819, _o6820)
    local _o6821 = _o6817.PresetRoomModes[_o6818]
    local _o6822 = _o6821 and workspace:FindFirstChild(_o6821[1]) and workspace[_o6821[1]]:FindFirstChild(_o6821[2])
    for _o6823, _o6824 in ipairs(_o6822 and _o6822:GetChildren() or {}) do
      local _o6825 = _o6824.Level.Value .. _o6824.Challenge.Value
      if _o6824:FindFirstChild("Door") and not _o6824.Locked.Value and not _o6824.Teleporting.Value and not (_o6819 and _o6819[_o6817:GetChallengeName(_o6824.Challenge.Value)]) and (_o6820[_o6825] or 0) < os.clock() and _o6817:MeetsRoomRequirements(_o6824) then
        return _o6824, _o6825
      end
    end
    return nil
  end
  function _o6499.GetChallengeName(_o6826, _o6827)
    local _o6828 = _o6826.Challenges.challenges[_o6827]
    return _o6828 and _o6828.name or _o6827
  end
  function _o6499.ReturnChallengeNames(_o6829)
    local _o6830 = {}
    for _o6831 in pairs(_o6829.Challenges.challenges) do
      table.insert(_o6830, _o6829:GetChallengeName(_o6831))
    end
    table.sort(_o6830)
    return _o6830
  end
  function _o6499.GetFreeRoom(_o6832, _o6833)
    for _o6834, _o6835 in ipairs(_o6833 and _o6833:GetChildren() or {}) do
      if _o6835:FindFirstChild("Owner") and _o6835.Owner.Value == nil and not _o6835.Locked.Value and _o6835:FindFirstChild("Door") then
        return _o6835
      end
    end
    return nil
  end
  function _o6499.GetOwnedRoom(_o6836)
    local _o6837 = Utility:GetPlayer()
    for _o6838, _o6839 in ipairs({workspace._LOBBIES.Story, workspace._RAID.Raid, _o6836:GetPortalFolder()}) do
      for _o6840, _o6841 in ipairs(_o6839:GetChildren()) do
        if _o6841:FindFirstChild("Owner") and _o6841.Owner.Value == _o6837 then
          return _o6841
        end
      end
    end
    return nil
  end
  function _o6499.GetPortalFolder(_o6842)
    local _o6843 = workspace:FindFirstChild("_PORTALS")
    return _o6843 and _o6843:FindFirstChild("Lobbies") or Instance.new("Folder")
  end
  function _o6499.IsPortalMatch(_o6844)
    local _o6845 = _o6844:GetLevelData()
    return _o6845 ~= nil and _o6845._portal_only_level == true
  end
  function _o6499.GetPortals(_o6846)
    local _o6847, _o6848 = _o6846:GetProfile().inventory, {}
    for _o6849, _o6850 in pairs(_o6847 and _o6847.unique_items or {}) do
      local _o6851, _o6852 = _o6846.Items[_o6850.item_id], _o6850._unique_item_data and _o6850._unique_item_data._unique_portal_data
      if _o6851 and _o6851.usage and _o6851.usage.type == "open_portal" and _o6852 then
        table.insert(_o6848, {Uuid = _o6850.uuid or _o6849, Name = _o6851.name, Level = _o6852.level_id, Depth = _o6852.portal_depth or 0, Challenge = _o6852.challenge})
      end
    end
    table.sort(_o6848, function(_o6853, _o6854)
      return _o6853.Depth < _o6854.Depth
    end)
    return _o6848
  end
  function _o6499.ReturnPortalNames(_o6855)
    local _o6856 = {}
    for _o6857, _o6858 in pairs(_o6855.Items) do
      if type(_o6858) == "table" and _o6858.usage and _o6858.usage.type == "open_portal" and _o6858.name and not table.find(_o6856, _o6858.name) then
        table.insert(_o6856, _o6858.name)
      end
    end
    table.sort(_o6856)
    return _o6856
  end
  function _o6499.ChoosePortal(_o6859, _o6860, _o6861)
    local _o6862 = next(_o6860 or {}) ~= nil
    for _o6863, _o6864 in ipairs(_o6859:GetPortals()) do
      if (not _o6862 or _o6860[_o6864.Name]) and not (_o6864.Challenge and _o6861 and _o6861[_o6859:GetChallengeName(_o6864.Challenge)]) then
        return _o6864
      end
    end
    return nil
  end
  function _o6499.GetPlayerLevel(_o6865)
    local _o6866 = Utility:GetPlayer()
    local _o6867 = _o6866:FindFirstChild("_stats")
    local _o6868, _o6869 = pcall(_o6865:GetCoreService("LevelServiceCore").calculate_level, _o6866, _o6867 and _o6867.player_xp.Value or 0)
    return _o6868 and _o6869 or 0
  end
  function _o6499.GetUnitLevel(_o6870, _o6871)
    local _o6872, _o6873 = pcall(_o6870:GetCoreService("UnitServiceCore").calculate_level, _o6871.unit_id, _o6871.xp or 0)
    return _o6872 and _o6873 or 0
  end
  function _o6499.GetRarityRank(_o6874, _o6875)
    return table.find(_o6874.RarityOrder, _o6875) or 0
  end
  function _o6499.IsEquipped(_o6876, _o6877)
    local _o6878 = _o6876:GetProfile()
    for _o6879, _o6880 in pairs(_o6878 and _o6878.collection.equipped_units or {}) do
      if _o6880 == _o6877 then
        return true
      end
    end
    return false
  end
  function _o6499.GetOwnedUnits(_o6881)
    local _o6882, _o6883 = _o6881:GetProfile(), {}
    for _o6884, _o6885 in pairs(_o6882 and _o6882.collection.owned_units or {}) do
      local _o6886 = _o6881.Units[_o6885.unit_id]
      if _o6886 then
        table.insert(_o6883, {Uuid = _o6884, Id = _o6885.unit_id, Unit = _o6886, Data = _o6885, Level = _o6881:GetUnitLevel(_o6885)})
      end
    end
    return _o6883
  end
  function _o6499.HasTraits(_o6887, _o6888)
    return type(_o6888.traits) == "table" and next(_o6888.traits) ~= nil
  end
  function _o6499.GetSellableUnits(_o6889, _o6890, _o6891, _o6892)
    local _o6893 = {}
    for _o6894, _o6895 in ipairs(_o6889:GetOwnedUnits()) do
      if _o6890[_o6895.Unit.rarity] and not _o6895.Unit.unsellable and not _o6895.Data.locked and not _o6889:IsEquipped(_o6895.Uuid) and not (_o6891 and _o6895.Data.shiny) and not (_o6892 and _o6889:HasTraits(_o6895.Data)) then
        table.insert(_o6893, _o6895.Uuid)
      end
    end
    return _o6893
  end
  function _o6499.GetUnitLabel(_o6896, _o6897, _o6898)
    local _o6899 = _o6896.Units[_o6898.unit_id]
    return string.format("%s (%s) #%s", _o6899 and _o6899.name or _o6898.unit_id, _o6899 and _o6899.rarity or "?", tostring(_o6897):gsub("[{}]", ""):sub(1, 5))
  end
  function _o6499.ReturnUnitLabels(_o6900)
    local _o6901, _o6902 = {}, _o6900:GetProfile()
    for _o6903, _o6904 in pairs(_o6902 and _o6902.collection.owned_units or {}) do
      table.insert(_o6901, _o6900:GetUnitLabel(_o6903, _o6904))
    end
    table.sort(_o6901)
    return _o6901
  end
  function _o6499.GetUnitUuidFromLabel(_o6905, _o6906)
    for _o6907, _o6908 in pairs(_o6905:GetProfile().collection.owned_units) do
      if _o6905:GetUnitLabel(_o6907, _o6908) == _o6906 then
        return _o6907
      end
    end
    return nil
  end
  function _o6499.ReturnTraitNames(_o6909)
    local _o6910 = {}
    for _o6911, _o6912 in pairs(_o6909.Traits.info) do
      table.insert(_o6910, _o6912.name)
    end
    table.sort(_o6910)
    return _o6910
  end
  function _o6499.GetTraitNames(_o6913, _o6914)
    local _o6915 = {}
    for _o6916, _o6917 in pairs(type(_o6914.traits) == "table" and _o6914.traits or {}) do
      local _o6918 = _o6913.Traits.info[type(_o6917) == "table" and _o6917.trait or _o6917]
      if _o6918 then
        table.insert(_o6915, _o6918.name)
      end
    end
    return _o6915
  end
  function _o6499.HasTargetTrait(_o6919, _o6920, _o6921)
    for _o6922, _o6923 in ipairs(_o6919:GetTraitNames(_o6920)) do
      if _o6921[_o6923] then
        return true
      end
    end
    return false
  end
  function _o6499.GetTraitTokens(_o6924)
    return _o6924:GetProfile().trait_reroll_tokens or 0
  end
  function _o6499.GetStatGrades(_o6925, _o6926)
    local _o6927, _o6928 = _o6925:GetCoreService("TraitServiceCore"), {}
    for _o6929 in pairs(_o6926.trait_stats or {}) do
      local _o6930, _o6931 = pcall(_o6927.calculate_stat_rank, _o6926.unit_id, _o6926.trait_stats, _o6929)
      _o6928[_o6929] = _o6930 and _o6931 or "C-"
    end
    return _o6928
  end
  function _o6499.MeetsStatGoal(_o6932, _o6933, _o6934)
    local _o6935 = table.find(_o6932.StatGrades, _o6934) or 1
    for _o6936, _o6937 in pairs(_o6932:GetStatGrades(_o6933)) do
      if (table.find(_o6932.StatGrades, _o6937) or 0) < _o6935 then
        return false
      end
    end
    return true
  end
  function _o6499.GetTraitRerollItem(_o6938)
    for _o6939, _o6940 in ipairs(_o6938.TraitRerollItems) do
      if _o6938:GetBalance("Item", _o6940) > 0 then
        return _o6940
      end
    end
    return nil
  end
  function _o6499.GetFeedTarget(_o6941)
    local _o6942
    for _o6943, _o6944 in ipairs(_o6941:GetEquippedUnits()) do
      local _o6945 = _o6941:GetProfile().collection.owned_units[_o6944.Uuid]
      local _o6946 = _o6945 and _o6941:GetUnitLevel(_o6945) or math.huge
      if _o6946 < _o6941.GameplaySettings.UNIT_LEVEL_CAP and (not _o6942 or _o6941:GetRarityRank(_o6944.Unit.rarity) > _o6941:GetRarityRank(_o6942.Unit.rarity) or _o6941:GetRarityRank(_o6944.Unit.rarity) == _o6941:GetRarityRank(_o6942.Unit.rarity) and _o6946 < _o6942.Level) then
        _o6942 = {Uuid = _o6944.Uuid, Unit = _o6944.Unit, Level = _o6946}
      end
    end
    return _o6942
  end
  function _o6499.GetUnitScore(_o6947, _o6948)
    return _o6947:GetRarityRank(_o6948.Unit.rarity) * 1000 + _o6948.Level + (_o6948.Data.shiny and 50 or 0)
  end
  function _o6499.GetBestTeam(_o6949, _o6950, _o6951)
    local _o6952, _o6953, _o6954 = _o6949:GetOwnedUnits(), {}, {}
    table.sort(_o6952, function(_o6955, _o6956)
      local _o6957, _o6958 = _o6949:GetUnitScore(_o6955), _o6949:GetUnitScore(_o6956)
      if _o6957 == _o6958 then
        return _o6955.Uuid < _o6956.Uuid
      end
      return _o6957 > _o6958
    end)
    if _o6951 then
      for _o6959, _o6960 in ipairs(_o6952) do
        if _o6949:IsFarmUnit(_o6960.Unit) then
          table.insert(_o6953, _o6960)
          _o6954[_o6960.Id] = true
          break
        end
      end
    end
    for _o6961, _o6962 in ipairs(_o6952) do
      if #_o6953 >= _o6950 then
        break
      end
      if not _o6954[_o6962.Id] and not _o6962.Unit._NO_ATTACKS_UNIT and not _o6949:IsFarmUnit(_o6962.Unit) then
        table.insert(_o6953, _o6962)
        _o6954[_o6962.Id] = true
      end
    end
    return _o6953
  end
  function _o6499.GetUnlockedSlots(_o6963)
    local _o6964, _o6965 = _o6963:GetPlayerLevel(), 0
    for _o6966, _o6967 in pairs(_o6963.GameplaySettings.UNIT_SLOTS) do
      if (_o6963.GameplaySettings.UNIT_SLOT_REQUIREMENT[_o6967] or 0) <= _o6964 then
        _o6965 = _o6965 + 1
      end
    end
    return _o6965
  end
  function _o6499.ReturnBannerNames(_o6968)
    local _o6969 = {}
    for _o6970, _o6971 in pairs(_o6968.Banners) do
      if _o6971.active then
        table.insert(_o6969, _o6968.BannerNames[_o6970] or _o6970)
      end
    end
    table.sort(_o6969)
    return _o6969
  end
  function _o6499.GetBannerId(_o6972, _o6973)
    for _o6974 in pairs(_o6972.Banners) do
      if (_o6972.BannerNames[_o6974] or _o6974) == _o6973 then
        return _o6974
      end
    end
    return nil
  end
  function _o6499.GetBannerCost(_o6975, _o6976)
    local _o6977 = _o6975.Banners[_o6976]
    if not _o6977 then
      return nil
    end
    if _o6977.gem_cost then
      return _o6977.gem_cost, "Gems"
    elseif _o6977.resource_cost then
      return _o6977.resource_cost.amount, "Resource", _o6977.resource_cost.id
    elseif _o6977.item_cost then
      return _o6977.item_cost.amount, "Item", _o6977.item_cost.item_id
    end
    return nil
  end
  function _o6499.GetBalance(_o6978, _o6979, _o6980)
    local _o6981 = Utility:GetPlayer():FindFirstChild("_stats")
    if _o6979 == "Gems" then
      return _o6981 and _o6981.gem_amount.Value or 0
    elseif _o6979 == "Resource" then
      local _o6982 = _o6981 and _o6981:FindFirstChild("_resource" .. _o6980)
      return _o6982 and _o6982.Value or 0
    elseif _o6979 == "Item" then
      local _o6983 = _o6978:GetSession()
      local _o6984, _o6985 = pcall(_o6983.inventory.get_number_of_owned_item, _o6983.inventory, _o6980)
      return _o6984 and _o6985 or 0
    end
    return 0
  end
  function _o6499.GetMenuRect(_o6986)
    local _o6987 = gethui and gethui() or Services.CoreGui
    local _o6988 = _o6987:FindFirstChild("NonomyLibrary", true)
    local _o6989, _o6990, _o6991 = _o6988 and _o6988:FindFirstChild("Root"), workspace.CurrentCamera.ViewportSize, nil
    for _o6992, _o6993 in ipairs(_o6989 and _o6989:GetChildren() or {}) do
      for _o6994, _o6995 in ipairs(_o6993:IsA("GuiObject") and _o6993.Visible and _o6993:GetChildren() or {}) do
        local _o6996 = _o6995:IsA("GuiObject") and _o6995.Visible and _o6995.AbsoluteSize
        if _o6996 and _o6996.X < _o6990.X and _o6996.Y < _o6990.Y and (not _o6991 or _o6996.X * _o6996.Y > _o6991.AbsoluteSize.X * _o6991.AbsoluteSize.Y) then
          _o6991 = _o6995
        end
      end
    end
    return _o6991 and _o6991.AbsolutePosition, _o6991 and _o6991.AbsoluteSize
  end
  function _o6499.GetSafeClickPoint(_o6997)
    local _o6998, _o6999, _o7000 = workspace.CurrentCamera.ViewportSize, _o6997:GetMenuRect()
    for _o7001, _o7002 in ipairs({Vector2.new(0.5, 0.29999999999999999), Vector2.new(0.83999999999999997, 0.34999999999999998), Vector2.new(0.14000000000000001, 0.34999999999999998), Vector2.new(0.5, 0.78000000000000003), Vector2.new(0.83999999999999997, 0.69999999999999996)}) do
      local _o7003 = _o6998 * _o7002
      if not _o6999 or _o7003.X < _o6999.X or _o7003.Y < _o6999.Y or _o7003.X > _o6999.X + _o7000.X or _o7003.Y > _o6999.Y + _o7000.Y then
        return _o7003
      end
    end
    return nil
  end
  function _o6499.ClickScreen(_o7004, _o7005)
    local _o7006 = Services.VirtualInputManager
    _o7006:SendMouseButtonEvent(_o7005.X, _o7005.Y, 0, true, game, 1)
    task.wait(0.050000000000000003)
    _o7006:SendMouseButtonEvent(_o7005.X, _o7005.Y, 0, false, game, 1)
  end
  function _o6499.IsSummonRevealOpen(_o7007)
    local _o7008 = Utility:GetPlayer().PlayerGui:FindFirstChild("UnitInfo")
    return _o7008 and _o7008.Enabled or false
  end
  function _o6499.GetOwnedUuids(_o7009)
    local _o7010 = {}
    for _o7011 in pairs(_o7009:GetProfile().collection.owned_units) do
      _o7010[_o7011] = true
    end
    return _o7010
  end
  function _o6499.GetClaimableLevelRewards(_o7012)
    local _o7013, _o7014, _o7015 = _o7012:GetProfile(), _o7012:GetPlayerLevel(), {}
    for _o7016, _o7017 in ipairs(_o7012.PlayerLevelRewards) do
      local _o7018 = tonumber(_o7017.level)
      local _o7019 = _o7013.level_rewards_claimed[_o7017.level] or _o7013.level_rewards_claimed[tostring(_o7017.level)] or _o7013.level_rewards_claimed[_o7018]
      if _o7018 and _o7018 <= _o7014 and not _o7019 then
        table.insert(_o7015, _o7017.level)
      end
    end
    return _o7015
  end
  function _o6499.GetCompletedQuests(_o7020)
    local _o7021, _o7022, _o7023 = _o7020:GetCoreService("QuestClassesCore"), _o7020:GetSession(), {}
    for _o7024, _o7025 in pairs(_o7022.profile_data.quest_handler.quests) do
      local _o7026, _o7027 = pcall(_o7021.is_quest_complete, _o7022, _o7025)
      if _o7026 and _o7027 then
        table.insert(_o7023, _o7024)
      end
    end
    return _o7023
  end
  function _o6499.GetOpenMissions(_o7028, _o7029)
    local _o7030, _o7031 = _o7028:Invoke(_o7029.Current)
    local _o7032, _o7033 = _o7028:GetProfile()[_o7029.Profile] or {}, {}
    for _o7034, _o7035 in pairs(type(_o7030) == "table" and _o7030 or {}) do
      local _o7036 = _o7032.highest_claimed_interval and _o7031 and _o7032.highest_claimed_interval >= _o7031 and _o7032.claimed_missions and _o7032.claimed_missions[_o7035]
      if not _o7036 then
        table.insert(_o7033, _o7035)
      end
    end
    return _o7033
  end
  function _o6499.GetDungeonData(_o7037)
    local _o7038 = _o7037:GetProfile()
    return _o7038 and _o7038.dungeon_data or {}
  end
  function _o6499.IsDungeonMatch(_o7039)
    local _o7040 = _o7039:GetLevelData()
    return _o7040 ~= nil and _o7040._dungeon ~= nil
  end
  function _o6499.GetDungeonEvent(_o7041)
    local _o7042 = _o7041:GetDungeonData().current_shops
    local _o7043 = _o7042 and _o7042[1]
    if not _o7043 then
      return nil
    end
    for _o7044, _o7045 in pairs(_o7041:GetCoreService("DungeonServiceCore").TYPES) do
      if _o7043._t == _o7045 then
        return _o7044, _o7043.data
      end
    end
    return nil
  end
  function _o6499.ChooseDungeonItem(_o7046, _o7047, _o7048)
    local _o7049, _o7050 = _o7046:GetCoreService("DungeonServiceCore"), _o7046:GetDungeonData()
    local _o7051, _o7052, _o7053, _o7054 = _o7050._resources and _o7050._resources.money or 0, math.max(0, _o7049.sum_item_values(_o7050, "shop_prices") + 1), -math.huge
    for _o7055, _o7056 in pairs(_o7047 or {}) do
      local _o7057 = type(_o7056) == "table" and _o7049.ITEMS[_o7056.id]
      local _o7058, _o7059 = _o7057 and math.ceil(_o7057.cost * _o7052), _o7057 and (_o7057.curse_chance or _o7057.curse_super_chance)
      if _o7057 and _o7058 <= _o7051 and not (_o7048 and _o7059) then
        local _o7060 = (_o7057.tier == "legendary" and 10 or tonumber(_o7057.tier) or 1) * 1000 + _o7057.cost
        if _o7060 > _o7053 then
          _o7054, _o7053 = _o7055, _o7060
        end
      end
    end
    return _o7054
  end
  function _o6499.ChooseDungeonRoom(_o7061, _o7062)
    local _o7063 = _o7061:GetCoreService("DungeonServiceCore").TYPES
    local _o7064, _o7065, _o7066 = {[_o7063.TREASURE_GOLD] = 6, [_o7063.TREASURE] = 4, [_o7063.OPEN_CHEST] = 4, [_o7063.MONEY] = 2, [_o7063.SHRINE] = 1, [_o7063.SHOP] = 1, [_o7063.BOSS_FINAL] = 0, [_o7063.CURSE] = _o7062 and -10 or -2}, -math.huge
    for _o7067 = 1, 3 do
      local _o7068 = _o7061:GetDungeonData().next and _o7061:GetDungeonData().next[tostring(_o7067)]
      if type(_o7068) == "table" and _o7068._t then
        local _o7069 = -(_o7068._l and _o7068._l._lobby_difficulty_scale or 0) * 3
        for _o7070 in pairs(_o7068._t) do
          _o7069 = _o7069 + (_o7064[_o7070] or 0)
        end
        if _o7069 > _o7065 then
          _o7066, _o7065 = tostring(_o7067), _o7069
        end
      end
    end
    return _o7066
  end
  function _o6499.GetTriedCodes(_o7071)
    local _o7072, _o7073 = pcall(function()
      return Services.HttpService:JSONDecode(readfile(Utility:DataPath("TriedCodes.json")))
    end)
    return _o7072 and type(_o7073) == "table" and _o7073 or {}
  end
  function _o6499.MarkCodeTried(_o7074, _o7075)
    local _o7076 = _o7074:GetTriedCodes()
    _o7076[_o7075] = true
    pcall(writefile, Utility:DataPath("TriedCodes.json"), Services.HttpService:JSONEncode(_o7076))
  end
  function _o6499.GetUnredeemedCodes(_o7077)
    local _o7078, _o7079, _o7080 = _o7077:GetProfile().redeemed_codes or {}, _o7077:GetTriedCodes(), {}
    for _o7081, _o7082 in ipairs(_o7077.Codes) do
      if not _o7079[_o7082] and not _o7078[_o7082] and not table.find(_o7078, _o7082) then
        table.insert(_o7080, _o7082)
      end
    end
    return _o7080
  end
  function _o6499.ParsePlayerList(_o7083, _o7084)
    local _o7085 = {}
    for _o7086 in string.gmatch(_o7084 or "", "[^,%s]+") do
      _o7085[_o7086:lower()] = true
    end
    return _o7085
  end
  function _o6499.IsPartyMember(_o7087)
    local _o7088, _o7089 = _o7087:GetCoreService("PartyServiceCore"), Utility:GetPlayer()
    return _o7088.get_party_id(_o7089) ~= nil and not _o7088.is_owner(_o7089)
  end
  function _o6499.GetMissingPartyPlayers(_o7090, _o7091)
    local _o7092, _o7093 = _o7090:GetCoreService("PartyServiceCore"), _o7090:ParsePlayerList(_o7091)
    local _o7094, _o7095 = _o7092.get_party_id(Utility:GetPlayer()), {}
    for _o7096, _o7097 in ipairs(Services.Players:GetPlayers()) do
      if _o7097 ~= Utility:GetPlayer() and _o7093[_o7097.Name:lower()] and (not _o7094 or _o7092.get_party_id(_o7097) ~= _o7094) then
        table.insert(_o7095, _o7097)
      end
    end
    return _o7095
  end
  function _o6499.MoveToRoom(_o7098, _o7099)
    local _o7100 = Utility:GetCharacterTimeout()
    if _o7100 and _o7099:FindFirstChild("Door") then
      _o7100:PivotTo(_o7099.Door.CFrame * CFrame.new(0, 0, -6))
      return true
    end
    return false
  end
  function _o6499.IsAtRoom(_o7101, _o7102)
    for _o7103, _o7104 in ipairs({{"_LOBBIES", "Story"}, {"_RAID", "Raid"}, {"_PORTALS", "Lobbies"}, {"_EVENT_CHALLENGES", "Lobbies"}, {"_CHALLENGES", "Challenges"}, {"_CHALLENGES", "DailyChallenge"}, {"_DUNGEONS", "Lobbies"}}) do
      local _o7105 = workspace:FindFirstChild(_o7104[1]) and workspace[_o7104[1]]:FindFirstChild(_o7104[2])
      for _o7106, _o7107 in ipairs(_o7105 and _o7105:GetChildren() or {}) do
        local _o7108 = _o7107:FindFirstChild("Door")
        if _o7108 and (_o7108.Position - _o7102).Magnitude < 20 then
          return true
        end
      end
    end
    return false
  end
  function _o6499.FindWanderSpot(_o7109, _o7110, _o7111, _o7112)
    local _o7113 = RaycastParams.new()
    _o7113.FilterType = Enum.RaycastFilterType.Exclude
    _o7113.FilterDescendantsInstances = {Utility:GetCharacter(), workspace:FindFirstChild("_UNITS")}
    local _o7114 = workspace:Raycast(_o7110, Vector3.new(0, -10, 0), _o7113)
    if not _o7114 then
      return nil
    end
    for _o7115 = 1, 8 do
      local _o7116, _o7117 = math.random() * math.pi * 2, _o7112 * (0.40000000000000002 + math.random() * 0.59999999999999998)
      local _o7118 = _o7110 + Vector3.new(math.cos(_o7116) * _o7117, 0, math.sin(_o7116) * _o7117)
      local _o7119, _o7120 = workspace:Raycast(_o7118 + Vector3.new(0, 3, 0), Vector3.new(0, -10, 0), _o7113), workspace:Raycast(_o7111, Vector3.new(_o7118.X - _o7111.X, 0, _o7118.Z - _o7111.Z), _o7113)
      if _o7119 and not _o7120 and math.abs(_o7119.Position.Y - _o7114.Position.Y) < 1.5 then
        return Vector3.new(_o7118.X, _o7119.Position.Y, _o7118.Z)
      end
    end
    return nil
  end
  return _o6499
end
_o6174["Games/Anime Adventures/Loader.lua"] = function(...)
  return function(_o7121)
    local _o7122 = {MainTabGroup = _o7121:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o7121:TabGroup({Name = "Player"}), ThirdTabGroup = _o7121:TabGroup({Name = "Universal"}), FourthTabGroup = _o7121:TabGroup({Name = "Utilities"}), FifthTabGroup = _o7121:TabGroup({Name = "Settings"})}
    local _o7123 = {AutoPlay = _o7122.MainTabGroup:Tab({Name = "Auto Play", Image = "rbxassetid://10709782230"}), Farming = _o7122.MainTabGroup:Tab({Name = "Farming", Image = "rbxassetid://10723396000"}), Units = _o7122.MainTabGroup:Tab({Name = "Units", Image = "rbxassetid://114871615990572"}), Extras = _o7122.MainTabGroup:Tab({Name = "Extras", Image = "rbxassetid://109352790277526"}), Player = _o7122.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o7122.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o7122.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o7122.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o7122.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o7122.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o7122.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o7122.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o7122.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o7122.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o7124 = {["Auto Play"] = _o7123.AutoPlay:Section({Side = "Left"}), ["Match Automation"] = _o7123.AutoPlay:Section({Side = "Right"}), ["Macros"] = _o7123.AutoPlay:Section({Side = "Left"}), ["Auto Join"] = _o7123.Farming:Section({Side = "Left"}), ["Rewards"] = _o7123.Farming:Section({Side = "Right"}), ["Party"] = _o7123.Farming:Section({Side = "Right"}), ["Dungeons"] = _o7123.Farming:Section({Side = "Left"}), ["Summoning"] = _o7123.Units:Section({Side = "Left"}), ["Unit Management"] = _o7123.Units:Section({Side = "Right"}), ["Trait Rolling"] = _o7123.Units:Section({Side = "Left"}), ["Webhooks"] = _o7123.Extras:Section({Side = "Left"}), ["Humanizer"] = _o7123.Extras:Section({Side = "Right"}), ["Client Movement"] = _o7123.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o7123.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o7123.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o7123.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o7123.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Extrasensory Perception"] = _o7123.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o7123.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o7123.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o7123.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o7123.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o7123.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o7123.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o7123.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o7123.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o7123.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o7123.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o7123.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o7123.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o7123.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o7123.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o7123.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o7123.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o7123.Server:Section({Side = "Left"}), ["Server Information"] = _o7123.Server:Section({Side = "Left"}), ["Player Information"] = _o7123.Server:Section({Side = "Left"}), ["Staff Watch"] = _o7123.Server:Section({Side = "Right"}), ["Server Logs"] = _o7123.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o7123.Server:Section({Side = "Right"}), ["Developer Mode"] = _o7123.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o7123.Debug:Section({Side = "Right"}), ["Log Reports"] = _o7123.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o7123.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o7123.Settings:Section({Side = "Right"})}
    return {TabGroups = _o7122, AvailableTabs = _o7123, Sections = _o7124}
  end
end
_o6174["Games/Anime Adventures/Pre.lua"] = function(...)
  getgenv().AnimeAdventuresLibrary = require("Games/Anime Adventures/Library/AnimeAdventuresLibrary.lua")
end
if type(_o6172) == "function" then
  _o6172(_o6174, _o6173, _o6175, _o6176)
end
return true
