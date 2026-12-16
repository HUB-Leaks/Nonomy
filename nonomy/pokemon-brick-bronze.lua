local _o8146 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o8147 = {}
local _o8148 = {}
local _o8149 = {["Games/Pokemon Brick Bronze/Features/Arcade.lua"] = "Arcade", ["Games/Pokemon Brick Bronze/Features/Auto Battle.lua"] = "Auto Battle", ["Games/Pokemon Brick Bronze/Features/Battle Utility.lua"] = "Battle Utility", ["Games/Pokemon Brick Bronze/Features/Chunk Loader.lua"] = "Chunk Loader", ["Games/Pokemon Brick Bronze/Features/Codes & Stamps.lua"] = "Codes & Stamps", ["Games/Pokemon Brick Bronze/Features/Daycare.lua"] = "Daycare", ["Games/Pokemon Brick Bronze/Features/Encounter Chains.lua"] = "Encounter Chains", ["Games/Pokemon Brick Bronze/Features/Encounter Finder.lua"] = "Encounter Finder", ["Games/Pokemon Brick Bronze/Features/Encounter Webhook.lua"] = "Encounter Webhook", ["Games/Pokemon Brick Bronze/Features/Faster Interact.lua"] = "Faster Interact", ["Games/Pokemon Brick Bronze/Features/Form Changes.lua"] = "Form Changes", ["Games/Pokemon Brick Bronze/Features/Game Options.lua"] = "Game Options", ["Games/Pokemon Brick Bronze/Features/Hoverboards.lua"] = "Hoverboards", ["Games/Pokemon Brick Bronze/Features/Hyper Training.lua"] = "Hyper Training", ["Games/Pokemon Brick Bronze/Features/Item Collector.lua"] = "Item Collector", ["Games/Pokemon Brick Bronze/Features/Item Duplicator.lua"] = "Item Duplicator", ["Games/Pokemon Brick Bronze/Features/Item Selling.lua"] = "Item Selling", ["Games/Pokemon Brick Bronze/Features/Mining Assist.lua"] = "Mining Assist", ["Games/Pokemon Brick Bronze/Features/Move Services.lua"] = "Move Services", ["Games/Pokemon Brick Bronze/Features/Pokemon Duplicator.lua"] = "Pokemon Duplicator", ["Games/Pokemon Brick Bronze/Features/Pokemon Grinding.lua"] = "Pokemon Grinding", ["Games/Pokemon Brick Bronze/Features/Pokemon Spawner.lua"] = "Pokemon Spawner", ["Games/Pokemon Brick Bronze/Features/Raid Battles.lua"] = "Raid Battles", ["Games/Pokemon Brick Bronze/Features/Raid Dens.lua"] = "Raid Dens", ["Games/Pokemon Brick Bronze/Features/Raid Rewards.lua"] = "Raid Rewards", ["Games/Pokemon Brick Bronze/Features/Repels.lua"] = "Repels", ["Games/Pokemon Brick Bronze/Features/RoPowers.lua"] = "RoPowers", ["Games/Pokemon Brick Bronze/Features/Shop Access.lua"] = "Shop Access", ["Games/Pokemon Brick Bronze/Features/Spawner Mode.lua"] = "Spawner Mode", ["Games/Pokemon Brick Bronze/Features/Stat Viewer.lua"] = "Stat Viewer", ["Games/Pokemon Brick Bronze/Features/Trainer Battles.lua"] = "Trainer Battles", ["Games/Pokemon Brick Bronze/Features/Tree Harvesting.lua"] = "Tree Harvesting"}
local _o8150 = {["Games/Pokemon Brick Bronze/Features/Arcade.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Auto Battle.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Battle Utility.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Chunk Loader.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Codes & Stamps.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Daycare.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Encounter Chains.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Encounter Finder.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Encounter Webhook.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Faster Interact.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Form Changes.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Game Options.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Hoverboards.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Hyper Training.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Item Collector.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Item Duplicator.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Item Selling.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Mining Assist.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Move Services.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Pokemon Duplicator.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Pokemon Grinding.lua"] = {"getconnections", "firesignal"}, ["Games/Pokemon Brick Bronze/Features/Pokemon Spawner.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Raid Battles.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Raid Dens.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Raid Rewards.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Repels.lua"] = {"hookfunction"}, ["Games/Pokemon Brick Bronze/Features/RoPowers.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Shop Access.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Spawner Mode.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Stat Viewer.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Trainer Battles.lua"] = {}, ["Games/Pokemon Brick Bronze/Features/Tree Harvesting.lua"] = {}}
_o8148["Games/Pokemon Brick Bronze/Features/Arcade.lua"] = function(...)
  local _o8151 = "Arcade"
  Sections[_o8151]:Button({Name = "Give Tix", KeybindEnabled = true, Callback = function()
    local _o8152 = tonumber(NonomyLibrary:ReturnFeatures()["Tix_Amount"]:GetInput())
    if not _o8152 or _o8152 <= 0 then
      Utility:Notify(false, "Enter a tix amount first.")
      return
    end
    task.spawn(function()
      Utility:Notify(false, BrickBronzeLibrary:GiveTix(_o8152) and string.format("Requested %d tix.", _o8152) or "The arcade refused the request.")
    end)
  end})
  Sections[_o8151]:Input({Name = "Tix Amount", Default = "1000", Placeholder = "1000", AcceptedCharacters = "Numeric", Callback = function(_o8153)
  end}, "WriteHere")
  Sections[_o8151]:Divider()
  Sections[_o8151]:Button({Name = "Buy Arcade Item", KeybindEnabled = true, Callback = function()
    local _o8154 = NonomyLibrary:ReturnFeatures()
    local _o8155, _o8156 = _o8154["Arcade_Item"]:GetSelected(), _o8154["Buy_Quantity"]:GetValue()
    task.spawn(function()
      Utility:Notify(false, BrickBronzeLibrary:BuyArcadeItem(_o8155, _o8156) and string.format("Bought %dx %s.", _o8156, _o8155) or "Purchase failed, not enough tix?")
    end)
  end})
  Sections[_o8151]:Button({Name = "Load Arcade Shop", Callback = function()
    task.spawn(function()
      local _o8157 = BrickBronzeLibrary:GetArcadeShop()
      if #_o8157 == 0 then
        Utility:Notify(false, "The arcade shop didn't answer, keeping the default list.")
        return
      end
      NonomyLibrary:ReturnFeatures()["Arcade_Item"]:ReplaceOptions(_o8157)
      Utility:Notify(false, string.format("Loaded %d arcade items.", #_o8157))
    end)
  end})
  Sections[_o8151]:Slider({Name = "Buy Quantity", DisplayMethod = "Round", Minimum = 1, Maximum = 99, Default = 1, Callback = function(_o8158)
  end}, "WriteHere")
  Sections[_o8151]:Dropdown({Name = "Arcade Item", Search = true, Multi = false, Required = true, Options = BrickBronzeLibrary.ArcadeItemNames, Default = 1, Callback = function(_o8159)
  end}, "WriteHere")
end
_o8148["Games/Pokemon Brick Bronze/Features/Auto Battle.lua"] = function(...)
  local _o8160 = "Auto Battle"
  Sections[_o8160]:Toggle({Name = "Enable Auto Battle", KeybindEnabled = true, Default = false, Callback = function(_o8161)
    if not _o8161 then
      Utility:KillMaidInstance("AutoBattle")
      Utility:KillMaidInstance("AutoBattlePrompts")
      return
    end
    local _o8162 = BrickBronzeLibrary:GetBattleModule()
    Utility:KillMaidInstance("AutoBattlePrompts")
    if _o8162 then
      local _o8163 = _o8162.message
      local function _o8166(_o8164, _o8165, ...)
        if NonomyLibrary:ReturnFeatures()["Enable_Auto_Battle"].State and BrickBronzeLibrary:IsSwitchPrompt(_o8165) then
          return false
        end
        return _o8163(_o8164, _o8165, ...)
      end
      _o8162.message = _o8166
      Maid.AutoBattlePrompts = function()
        if _o8162.message == _o8166 then
          _o8162.message = _o8163
        end
      end
    end
    Maid.AutoBattle = task.spawn(function()
      local _o8167, _o8168, _o8169, _o8170, _o8171 = nil, nil, nil, {}, {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Battle"].State do
        local _o8172, _o8173 = NonomyLibrary:ReturnFeatures(), BrickBronzeLibrary:GetCurrentBattle()
        local _o8174, _o8175, _o8176 = _o8173 and (_o8173.currentRequest or _o8173.lastRequest), pcall(BrickBronzeLibrary.IsBattleReady, BrickBronzeLibrary, _o8173)
        local _o8177, _o8178 = BrickBronzeLibrary:GetActivePokemon(_o8173, "p1"), BrickBronzeLibrary:GetActivePokemon(_o8173, "p2")
        if _o8173 and _o8173.battleId and _o8169 ~= _o8173.battleId then
          _o8169 = _o8173.battleId
          _o8170 = BrickBronzeLibrary:GetPartySummaries()
          _o8171 = {}
        end
        if _o8173 and _o8173.battleId and not _o8173.ended and type(_o8174) == "table" and _o8174.requestType == "switch" and not _o8174.foeAboutToSendOut then
          local _o8179 = tostring(_o8173.battleId) .. ":" .. tostring(BrickBronzeLibrary:GetRequestId(_o8173))
          if _o8179 ~= _o8167 then
            local _o8180 = BrickBronzeLibrary:ChooseForcedSwitch(BrickBronzeLibrary:GetPartyHealth(), _o8177 and _o8177.index)
            _o8167 = _o8179
            if _o8180 then
              task.wait(_o8172["Action_Delay"]:GetValue())
              BrickBronzeLibrary:SubmitChoice(_o8173, "switch " .. _o8180)
            else
              Utility:Notify(false, "No healthy Pokemon left to switch in.")
            end
          end
        elseif _o8175 and _o8176 and _o8177 and _o8178 and type(_o8174) == "table" and _o8174.requestType == "move" then
          local _o8181 = tostring(_o8173.battleId) .. ":" .. tostring(BrickBronzeLibrary:GetRequestId(_o8173))
          if _o8181 ~= _o8167 or _o8168 and os.clock() - _o8168 > 4 then
            _o8167 = _o8181
            _o8168 = nil
            local _o8182, _o8183, _o8184, _o8185 = BrickBronzeLibrary:GetOpponentDetails(_o8173), _o8173.kind == "wild", _o8172["Battle_Strategy"]:GetSelected(), BrickBronzeLibrary:GetUsableMoves(_o8174, _o8170[_o8177.index])
            if _o8172["Stop_When_Low_HP"].State and BrickBronzeLibrary:GetHealthPercent(_o8177) <= _o8172["Low_HP_Percent"]:GetValue() then
              Utility:Notify(false, string.format("%s is low on HP, auto battle paused.", tostring(_o8177 and _o8177.species or "Your Pokemon")))
              _o8172["Enable_Auto_Battle"]:UpdateState(false, true)
              return
            end
            local _o8186 = _o8183 and (_o8184 == "Catch" or _o8172["Catch_Shinies"].State and _o8182 and _o8182.Shiny or _o8172["Catch_Legendaries"].State and _o8182 and BrickBronzeLibrary:IsLegendary(_o8182.Species) or _o8172["Catch_Finder_Matches"].State and _o8182 and BrickBronzeLibrary:MatchesTargets(_o8182, BrickBronzeLibrary:ReadFinderFilters(_o8172)))
            task.wait(_o8172["Action_Delay"]:GetValue())
            if _o8186 then
              local _o8187, _o8188 = BrickBronzeLibrary:PickBall(BrickBronzeLibrary:GetBallCounts(), BrickBronzeLibrary.BallIds[_o8172["Ball_Type"]:GetSelected()]), _o8172["Use_False_Swipe"].State
              if not _o8187 then
                Utility:Notify(false, string.format("Out of Poke Balls, auto battle paused so %s isn't lost.", tostring(_o8182 and _o8182.Species or "the Pokemon")))
                _o8172["Enable_Auto_Battle"]:UpdateState(false, true)
                return
              end
              local _o8189 = BrickBronzeLibrary:GetHealthPercent(_o8178) > _o8172["Catch_At_HP_Percent"]:GetValue() and _o8170[_o8177.index] and BrickBronzeLibrary:ChooseSafeMove(_o8170[_o8177.index], _o8178, BrickBronzeLibrary:GetUsableIndexes(_o8174), _o8188)
              local _o8190 = not _o8189 and BrickBronzeLibrary:GetHealthPercent(_o8178) > _o8172["Catch_At_HP_Percent"]:GetValue() and _o8172["Switch_To_Weaken"].State and BrickBronzeLibrary:FindSafeSwitch(_o8170, BrickBronzeLibrary:GetPartyHealth(), _o8177.index, _o8178, _o8171, _o8188)
              if _o8189 then
                BrickBronzeLibrary:SubmitChoice(_o8173, "move " .. _o8189)
              elseif _o8190 then
                _o8171[_o8190] = true
                _o8168 = os.clock()
                BrickBronzeLibrary:SubmitChoice(_o8173, "switch " .. _o8190)
              else
                BrickBronzeLibrary:SubmitChoice(_o8173, "useitem " .. _o8187)
              end
            elseif _o8184 == "Run" and _o8183 then
              if BrickBronzeLibrary:TryRun(_o8173) then
                BrickBronzeLibrary:DestroyBattles()
              else
                BrickBronzeLibrary:SubmitChoice(_o8173, "pass")
              end
            elseif _o8184 == "Fixed Move" and BrickBronzeLibrary:GetUsableIndexes(_o8174)[_o8172["Fixed_Move_Slot"]:GetValue()] then
              BrickBronzeLibrary:SubmitChoice(_o8173, "move " .. _o8172["Fixed_Move_Slot"]:GetValue())
            else
              local _o8191 = BrickBronzeLibrary:ChooseAttack(_o8185, _o8177, _o8178, {UseTypes = _o8172["Use_Type_Matchups"].State, UseStab = _o8172["Use_Same_Type_Bonus"].State, UseAccuracy = _o8172["Factor_Accuracy"].State, AvoidStatus = _o8172["Avoid_Status_Moves"].State, ConservePP = _o8172["Conserve_PP"].State})
              BrickBronzeLibrary:SubmitChoice(_o8173, "move " .. (_o8191 and _o8191.Index or 1))
            end
          end
        end
        task.wait(0.20000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8160]:Slider({Name = "Action Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 3, Default = 0.29999999999999999, Callback = function(_o8192)
  end}, "WriteHere")
  Sections[_o8160]:Dropdown({Name = "Battle Strategy", Search = false, Multi = false, Required = true, Options = {"Smart Attack", "Catch", "Run", "Fixed Move"}, Default = 1, Callback = function(_o8193)
  end}, "WriteHere")
  Sections[_o8160]:Divider()
  Sections[_o8160]:CheckBox({Name = "Use Type Matchups", Default = true, Callback = function(_o8194)
  end}, "WriteHere")
  Sections[_o8160]:CheckBox({Name = "Use Same Type Bonus", Default = true, Callback = function(_o8195)
  end}, "WriteHere")
  Sections[_o8160]:CheckBox({Name = "Factor Accuracy", Default = true, Callback = function(_o8196)
  end}, "WriteHere")
  Sections[_o8160]:CheckBox({Name = "Avoid Status Moves", Default = true, Callback = function(_o8197)
  end}, "WriteHere")
  Sections[_o8160]:CheckBox({Name = "Conserve PP", Default = false, Callback = function(_o8198)
  end}, "WriteHere")
  Sections[_o8160]:Slider({Name = "Fixed Move Slot", DisplayMethod = "Round", Minimum = 1, Maximum = 4, Default = 1, Callback = function(_o8199)
  end}, "WriteHere")
  Sections[_o8160]:Divider()
  Sections[_o8160]:CheckBox({Name = "Catch Shinies", Default = true, Callback = function(_o8200)
  end}, "WriteHere")
  Sections[_o8160]:CheckBox({Name = "Catch Legendaries", Default = true, Callback = function(_o8201)
  end}, "WriteHere")
  Sections[_o8160]:CheckBox({Name = "Catch Finder Matches", Default = false, Callback = function(_o8202)
  end}, "WriteHere")
  Sections[_o8160]:CheckBox({Name = "Use False Swipe", Default = true, Callback = function(_o8203)
  end}, "WriteHere")
  Sections[_o8160]:CheckBox({Name = "Switch To Weaken", Default = true, Callback = function(_o8204)
  end}, "WriteHere")
  Sections[_o8160]:Slider({Name = "Catch At HP Percent", DisplayMethod = "Round", Minimum = 1, Maximum = 100, Default = 35, Callback = function(_o8205)
  end}, "WriteHere")
  Sections[_o8160]:Dropdown({Name = "Ball Type", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.BallNames, Default = 1, Callback = function(_o8206)
  end}, "WriteHere")
  Sections[_o8160]:Divider()
  Sections[_o8160]:CheckBox({Name = "Stop When Low HP", Default = true, Callback = function(_o8207)
  end}, "WriteHere")
  Sections[_o8160]:Slider({Name = "Low HP Percent", DisplayMethod = "Round", Minimum = 1, Maximum = 90, Default = 20, Callback = function(_o8208)
  end}, "WriteHere")
end
_o8148["Games/Pokemon Brick Bronze/Features/Battle Utility.lua"] = function(...)
  local _o8209 = "Battle Utility"
  Sections[_o8209]:Toggle({Name = "Enable Fast Forward", KeybindEnabled = true, Default = false, Callback = function(_o8210)
    if not _o8210 then
      Utility:KillMaidInstance("FastForward")
      Utility:KillMaidInstance("FastForwardRestore")
      return
    end
    local _o8211 = BrickBronzeLibrary:GetBattleModule()
    if not _o8211 or not BrickBronzeLibrary:SetFastForward(true) then
      Utility:Notify(false, "Game modules aren't loaded yet. Walk around once and retry.")
      NonomyLibrary:ReturnFeatures()["Enable_Fast_Forward"]:UpdateState(false, true)
      return
    end
    Utility:KillMaidInstance("FastForwardRestore")
    BrickBronzeLibrary:SetFastForward(true)
    local _o8212 = _o8211.message
    local function _o8215(_o8213, _o8214, ...)
      if NonomyLibrary:ReturnFeatures()["Enable_Fast_Forward"].State and BrickBronzeLibrary:IsPrompt(_o8214) and type(_o8213) == "table" then
        _o8213.fastForward = false
      end
      return _o8212(_o8213, _o8214, ...)
    end
    _o8211.message = _o8215
    Maid.FastForwardRestore = function()
      BrickBronzeLibrary:SetFastForward(false)
      BrickBronzeLibrary:SetBattleFastForward(false)
      if _o8211.message == _o8215 then
        _o8211.message = _o8212
      end
    end
    Maid.FastForward = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Fast_Forward"].State do
        BrickBronzeLibrary:SetBattleFastForward(true)
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8209]:Toggle({Name = "Enable Skip Nicknames", KeybindEnabled = true, Default = false, Callback = function(_o8216)
    if not _o8216 then
      Utility:KillMaidInstance("SkipNicknames")
      return
    end
    local _o8217 = BrickBronzeLibrary:GetBattleModule()
    if not _o8217 then
      Utility:Notify(false, "Game modules aren't loaded yet. Walk around once and retry.")
      NonomyLibrary:ReturnFeatures()["Enable_Skip_Nicknames"]:UpdateState(false, true)
      return
    end
    Utility:KillMaidInstance("SkipNicknames")
    local _o8218 = _o8217.message
    local function _o8221(_o8219, _o8220, ...)
      if NonomyLibrary:ReturnFeatures()["Enable_Skip_Nicknames"].State and type(_o8220) == "string" and _o8220:find("^%[y/n%]Give a nickname") then
        return false
      end
      return _o8218(_o8219, _o8220, ...)
    end
    _o8217.message = _o8221
    Maid.SkipNicknames = function()
      if _o8217.message == _o8221 then
        _o8217.message = _o8218
      end
    end
  end}, "WriteHere")
  Sections[_o8209]:Divider()
  Sections[_o8209]:Toggle({Name = "Enable After Battle Actions", KeybindEnabled = true, Default = false, Callback = function(_o8222)
    if not _o8222 then
      Utility:KillMaidInstance("AfterBattleActions")
      return
    end
    Maid.AfterBattleActions = task.spawn(function()
      local _o8223 = false
      while NonomyLibrary:ReturnFeatures()["Enable_After_Battle_Actions"].State do
        local _o8224, _o8225 = NonomyLibrary:ReturnFeatures(), BrickBronzeLibrary:GetCurrentBattle()
        local _o8226 = _o8225 ~= nil and _o8225.battleId ~= nil
        if _o8223 and not _o8226 then
          task.wait(1)
          if _o8224["Heal_After_Battle"].State then
            BrickBronzeLibrary:HealParty()
          end
          if _o8224["Save_After_Battle"].State then
            BrickBronzeLibrary:SaveGame()
          end
        end
        _o8223 = _o8226
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o8209]:CheckBox({Name = "Heal After Battle", Default = true, Callback = function(_o8227)
  end}, "WriteHere")
  Sections[_o8209]:CheckBox({Name = "Save After Battle", Default = false, Callback = function(_o8228)
  end}, "WriteHere")
  Sections[_o8209]:Divider()
  Sections[_o8209]:Button({Name = "Heal Party", KeybindEnabled = true, Callback = function()
    task.spawn(function()
      Utility:Notify(false, BrickBronzeLibrary:HealParty() and "Party healed!" or "Heal failed.")
    end)
  end})
  Sections[_o8209]:Button({Name = "Save Game", KeybindEnabled = true, Callback = function()
    task.spawn(function()
      Utility:Notify(false, BrickBronzeLibrary:SaveGame() and "Game saved!" or "Save failed.")
    end)
  end})
  Sections[_o8209]:Button({Name = "Destroy Battle", KeybindEnabled = true, Callback = function()
    local _o8229 = NonomyLibrary:ReturnFeatures()
    if _o8229["Enable_Auto_Finder"].State then
      _o8229["Enable_Auto_Finder"]:UpdateState(false, true)
    end
    Utility:KillMaidInstance("FoundBattle")
    local _o8230 = BrickBronzeLibrary:DestroyBattles()
    Utility:Notify(false, _o8230 > 0 and string.format("Destroyed %d battle(s).", _o8230) or "No battle found, controls restored.")
  end})
end
_o8148["Games/Pokemon Brick Bronze/Features/Chunk Loader.lua"] = function(...)
  local _o8231 = "Chunk Loader"
  Sections[_o8231]:Button({Name = "Load Chunk", KeybindEnabled = true, Callback = function()
    local _o8232 = NonomyLibrary:ReturnFeatures()
    local _o8233, _o8234 = _o8232["Chunk"]:GetSelected(), _o8232["Teleport_Into_Chunk"].State
    task.spawn(function()
      local _o8235, _o8236, _o8237 = BrickBronzeLibrary:LoadChunk(_o8233, _o8234)
      if not _o8235 then
        Utility:Notify(false, _o8236)
        return
      end
      for _o8238 = 1, 40 do
        if BrickBronzeLibrary:ClearStaleChunk(_o8233, _o8237) then
          break
        end
        task.wait(0.10000000000000001)
      end
    end)
  end})
  Sections[_o8231]:CheckBox({Name = "Teleport Into Chunk", Default = true, Callback = function(_o8239)
  end}, "WriteHere")
  Sections[_o8231]:Dropdown({Name = "Chunk", Search = true, Multi = false, Required = true, Options = BrickBronzeLibrary.ChunkNames, Default = 1, Callback = function(_o8240)
  end}, "WriteHere")
  Sections[_o8231]:Divider()
  Sections[_o8231]:Button({Name = "Refresh Current Chunk", KeybindEnabled = true, Callback = function()
    local _o8241, _o8242 = BrickBronzeLibrary:GetCurrentChunkId(), NonomyLibrary:ReturnFeatures()["Teleport_Into_Chunk"].State
    if not _o8241 then
      Utility:Notify(false, "No chunk is loaded right now.")
      return
    end
    task.spawn(function()
      local _o8243, _o8244, _o8245 = BrickBronzeLibrary:LoadChunk(_o8241, _o8242)
      if not _o8243 then
        Utility:Notify(false, _o8244)
        return
      end
      for _o8246 = 1, 40 do
        if BrickBronzeLibrary:ClearStaleChunk(_o8241, _o8245) then
          break
        end
        task.wait(0.10000000000000001)
      end
    end)
  end})
end
_o8148["Games/Pokemon Brick Bronze/Features/Codes & Stamps.lua"] = function(...)
  local _o8247 = "Codes & Stamps"
  Sections[_o8247]:Toggle({Name = "Enable Auto Stamp Spins", KeybindEnabled = true, Default = false, Callback = function(_o8248)
    if not _o8248 then
      Utility:KillMaidInstance("AutoStampSpins")
      return
    end
    Maid.AutoStampSpins = task.spawn(function()
      local _o8249, _o8250 = NonomyLibrary:ReturnFeatures(), 0
      while _o8249["Enable_Auto_Stamp_Spins"].State do
        local _o8251 = BrickBronzeLibrary:GetStampSpins()
        if _o8251 > 0 and BrickBronzeLibrary:SpinForStamp() then
          _o8250 = _o8250 + 1
          _o8249["Stamp_Status"]:UpdateBody(string.format("Spun %d time(s), %d spin(s) left.", _o8250, _o8251 - 1))
          task.wait(1)
        else
          _o8249["Stamp_Status"]:UpdateBody(string.format("Spun %d time(s). Waiting for more spins.", _o8250))
          task.wait(_o8249["Spin_Check_Interval"]:GetValue())
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8247]:Slider({Name = "Spin Check Interval", DisplayMethod = "Round", Minimum = 5, Maximum = 300, Default = 30, Callback = function(_o8252)
  end}, "WriteHere")
  Sections[_o8247]:Paragraph({Header = "Stamp Status", Body = "Spins the stamp wheel whenever you have spins."}, "Stamp_Status")
  Sections[_o8247]:Divider()
  Sections[_o8247]:Button({Name = "Redeem Code", Callback = function()
    local _o8253 = NonomyLibrary:ReturnFeatures()["Code"]:GetInput()
    if _o8253 == "" then
      Utility:Notify(false, "Type a code first.")
      return
    end
    task.spawn(function()
      local _o8254, _o8255 = BrickBronzeLibrary:RedeemCode(_o8253)
      Utility:Notify(false, _o8255)
    end)
  end})
  Sections[_o8247]:Input({Name = "Code", Default = "", Placeholder = "RELEASE", AcceptedCharacters = "All", Callback = function(_o8256)
  end}, "WriteHere")
end
_o8148["Games/Pokemon Brick Bronze/Features/Daycare.lua"] = function(...)
  local _o8257 = "Daycare"
  Sections[_o8257]:Toggle({Name = "Enable Auto Take Egg", KeybindEnabled = true, Default = false, Callback = function(_o8258)
    if not _o8258 then
      Utility:KillMaidInstance("AutoTakeEgg")
      return
    end
    Maid.AutoTakeEgg = task.spawn(function()
      local _o8259 = 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Take_Egg"].State do
        local _o8260 = NonomyLibrary:ReturnFeatures()
        if _o8260["Load_Daycare_Area"].State and BrickBronzeLibrary:UsesDaycareView() and not BrickBronzeLibrary:IsAtDaycare() and not BrickBronzeLibrary:GetCurrentBattle() then
          BrickBronzeLibrary:LoadChunk(BrickBronzeLibrary.DaycareChunk, true)
          task.wait(2)
        end
        local _o8261, _o8262 = BrickBronzeLibrary:DaycareHasEgg()
        if _o8261 then
          local _o8263, _o8264 = BrickBronzeLibrary:TakeDaycareEgg()
          if _o8263 then
            _o8259 = _o8259 + 1
            Utility:Notify(false, "Took an egg from the daycare!")
          end
          _o8262 = _o8264 or _o8262
        end
        _o8260["Daycare_Status"]:UpdateBody(string.format("Eggs taken: %d\n%s", _o8259, tostring(_o8262 or (_o8261 and "Collecting eggs." or "No eggs are waiting."))))
        task.wait(_o8260["Egg_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8257]:CheckBox({Name = "Load Daycare Area", Default = false, Callback = function(_o8265)
  end}, "WriteHere")
  Sections[_o8257]:Slider({Name = "Egg Check Interval", DisplayMethod = "Round", Minimum = 1, Maximum = 60, Default = 5, Callback = function(_o8266)
  end}, "WriteHere")
  Sections[_o8257]:Divider()
  Sections[_o8257]:Toggle({Name = "Enable Egg Walker", KeybindEnabled = true, Default = false, Callback = function(_o8267)
    if not _o8267 then
      Utility:KillMaidInstance("EggWalker")
      Utility:KillMaidInstance("EggWalkerReturn")
      Utility:KillMaidInstance("EggWalkerPlatform")
      return
    end
    local _o8268 = Utility:GetHumanoidRootPart()
    if not _o8268 or BrickBronzeLibrary:IsIndoors() then
      Utility:Notify(false, _o8268 and "Leave the building before starting the egg walker." or "Your character isn't loaded.")
      NonomyLibrary:ReturnFeatures()["Enable_Egg_Walker"]:UpdateState(false, true)
      return
    end
    if not Maid.EggWalkerReturn then
      local _o8269 = _o8268.CFrame
      Maid.EggWalkerReturn = function()
        local _o8270 = Utility:GetHumanoidRootPart()
        if _o8270 then
          _o8270.CFrame = _o8269
        end
      end
    end
    local _o8271, _o8272 = _o8268.Position + Vector3.new(0, 300, 0), Instance.new("Part")
    _o8272.Name = "NonomyEggPlatform"
    _o8272.Size = Vector3.new(1000, 1, 1000)
    _o8272.Position = _o8271
    _o8272.Anchored = true
    _o8272.Parent = Services.Workspace
    Maid.EggWalkerPlatform = _o8272
    Maid.EggWalker = task.spawn(function()
      local _o8273, _o8274 = NonomyLibrary:ReturnFeatures()["Walk_Square_Size"]:GetValue(), _o8271 + Vector3.new(0, 4, 0)
      local _o8275, _o8276 = {_o8274 + Vector3.new(_o8273, 0, _o8273), _o8274 + Vector3.new(-_o8273, 0, _o8273), _o8274 + Vector3.new(-_o8273, 0, -_o8273), _o8274 + Vector3.new(_o8273, 0, -_o8273)}, 1
      Utility:GetHumanoidRootPart().CFrame = CFrame.new(_o8274)
      while NonomyLibrary:ReturnFeatures()["Enable_Egg_Walker"].State do
        local _o8277, _o8278 = Utility:GetHumanoid(), Utility:GetHumanoidRootPart()
        if BrickBronzeLibrary:IsChatOpen() and NonomyLibrary:ReturnFeatures()["Stop_On_Hatch"].State then
          Utility:Notify(false, "An egg is hatching, walker stopped.")
          NonomyLibrary:ReturnFeatures()["Enable_Egg_Walker"]:UpdateState(false, true)
          return
        end
        if _o8277 and _o8278 then
          if (_o8278.Position - _o8275[_o8276]).Magnitude < 5 then
            _o8276 = _o8276 % 4 + 1
          end
          _o8277:MoveTo(_o8275[_o8276])
        end
        task.wait(0.20000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8257]:CheckBox({Name = "Stop On Hatch", Default = true, Callback = function(_o8279)
  end}, "WriteHere")
  Sections[_o8257]:Slider({Name = "Walk Square Size", DisplayMethod = "Round", Minimum = 20, Maximum = 450, Default = 200, Callback = function(_o8280)
  end}, "WriteHere")
  Sections[_o8257]:Divider()
  Sections[_o8257]:Toggle({Name = "Enable Fast Egg Cycles", KeybindEnabled = true, Default = false, Callback = function(_o8281)
    if not _o8281 then
      Utility:KillMaidInstance("FastEggCycles")
      return
    end
    Maid.FastEggCycles = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Fast_Egg_Cycles"].State do
        BrickBronzeLibrary:PostEggCycle()
        task.wait(NonomyLibrary:ReturnFeatures()["Egg_Cycle_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8257]:Slider({Name = "Egg Cycle Interval", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 30, Default = 3, Callback = function(_o8282)
  end}, "WriteHere")
  Sections[_o8257]:Divider()
  Sections[_o8257]:Button({Name = "Leave Pokemon", Callback = function()
    local _o8283 = NonomyLibrary:ReturnFeatures()["Leave_Party_Slot"]:GetValue()
    task.spawn(function()
      local _o8284, _o8285 = BrickBronzeLibrary:LeaveDaycarePokemon(_o8283)
      Utility:Notify(false, _o8284 and string.format("Left party slot %d at the daycare.", _o8283) or tostring(_o8285 or "Daycare refused that slot."))
    end)
  end})
  Sections[_o8257]:Button({Name = "Take Pokemon", Callback = function()
    local _o8286 = NonomyLibrary:ReturnFeatures()["Daycare_Slot"]:GetValue()
    task.spawn(function()
      local _o8287, _o8288 = BrickBronzeLibrary:TakeDaycarePokemon(_o8286)
      Utility:Notify(false, _o8287 and string.format("Took daycare slot %d.", _o8286) or tostring(_o8288 or "Daycare refused that slot."))
    end)
  end})
  Sections[_o8257]:Slider({Name = "Leave Party Slot", DisplayMethod = "Round", Minimum = 1, Maximum = 6, Default = 1, Callback = function(_o8289)
  end}, "WriteHere")
  Sections[_o8257]:Slider({Name = "Daycare Slot", DisplayMethod = "Round", Minimum = 1, Maximum = 2, Default = 1, Callback = function(_o8290)
  end}, "WriteHere")
  Sections[_o8257]:Divider()
  Sections[_o8257]:Paragraph({Header = "Daycare Status", Body = "This copy's daycare only answers inside its area, turn on Load Daycare Area or walk there."}, "Daycare_Status")
end
_o8148["Games/Pokemon Brick Bronze/Features/Encounter Chains.lua"] = function(...)
  local _o8291 = "Encounter Chains"
  Sections[_o8291]:Toggle({Name = "Enable Keep Fish Streak", KeybindEnabled = true, Default = false, Callback = function(_o8292)
    if not _o8292 then
      Utility:KillMaidInstance("FishStreakRestore")
      return
    end
    local _o8293 = BrickBronzeLibrary:GetModules()
    if not _o8293 then
      Utility:Notify(false, "Game modules aren't loaded yet. Walk around once and retry.")
      NonomyLibrary:ReturnFeatures()["Enable_Keep_Fish_Streak"]:UpdateState(false, true)
      return
    end
    Utility:KillMaidInstance("FishStreakRestore")
    local _o8294 = _o8293.Network
    local _o8295, _o8296 = rawget(_o8294, "post"), _o8294.post
    local function _o8300(_o8297, _o8298, _o8299, ...)
      if _o8298 == "PDS" and _o8299 == "resetFishStreak" and NonomyLibrary:ReturnFeatures()["Enable_Keep_Fish_Streak"].State then
        return
      end
      return _o8296(_o8297, _o8298, _o8299, ...)
    end
    _o8294.post = _o8300
    Maid.FishStreakRestore = function()
      if rawget(_o8294, "post") == _o8300 then
        _o8294.post = _o8295
      end
    end
  end}, "WriteHere")
  Sections[_o8291]:Toggle({Name = "Enable Keep DexNav Chain", KeybindEnabled = true, Default = false, Callback = function(_o8301)
    if not _o8301 then
      Utility:KillMaidInstance("DexNavChainRestore")
      return
    end
    local _o8302 = BrickBronzeLibrary:GetModules()
    if not _o8302 then
      Utility:Notify(false, "Game modules aren't loaded yet. Walk around once and retry.")
      NonomyLibrary:ReturnFeatures()["Enable_Keep_DexNav_Chain"]:UpdateState(false, true)
      return
    end
    Utility:KillMaidInstance("DexNavChainRestore")
    local _o8303 = _o8302.Network
    local _o8304, _o8305 = rawget(_o8303, "get"), _o8303.get
    local function _o8309(_o8306, _o8307, _o8308, ...)
      if _o8307 == "PDS" and _o8308 == "dexnavBreakChain" and NonomyLibrary:ReturnFeatures()["Enable_Keep_DexNav_Chain"].State then
        return nil
      end
      return _o8305(_o8306, _o8307, _o8308, ...)
    end
    _o8303.get = _o8309
    Maid.DexNavChainRestore = function()
      if rawget(_o8303, "get") == _o8309 then
        _o8303.get = _o8304
      end
    end
  end}, "WriteHere")
  Sections[_o8291]:Divider()
  Sections[_o8291]:Toggle({Name = "Enable Chain Tracker", KeybindEnabled = true, Default = false, Callback = function(_o8310)
    if not _o8310 then
      Utility:KillMaidInstance("ChainTracker")
      return
    end
    Maid.ChainTracker = task.spawn(function()
      local _o8311 = 0
      while NonomyLibrary:ReturnFeatures()["Enable_Chain_Tracker"].State do
        local _o8312 = NonomyLibrary:ReturnFeatures()
        local _o8313, _o8314 = _o8312["Chain_Pokemon"]:GetInput(), BrickBronzeLibrary:GetOpponentDetails(BrickBronzeLibrary:GetCurrentBattle())
        local _o8315, _o8316 = BrickBronzeLibrary:GetChainInfo(_o8313 ~= "" and _o8313 or _o8314 and _o8314.Species), _o8312["Chain_Notify_Every"]:GetValue()
        _o8312["Chain_Status"]:UpdateBody(BrickBronzeLibrary:FormatChainInfo(_o8315))
        if _o8315.Chain < _o8311 then
          _o8311 = 0
        end
        if _o8312["Notify_Chain_Milestones"].State and _o8315.Chain >= _o8311 + _o8316 then
          _o8311 = _o8315.Chain - _o8315.Chain % _o8316
          Utility:Notify(false, string.format("%s chain reached %d!", tostring(_o8315.Species or "Your"), _o8315.Chain))
        end
        task.wait(_o8312["Chain_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8291]:CheckBox({Name = "Notify Chain Milestones", Default = true, Callback = function(_o8317)
  end}, "WriteHere")
  Sections[_o8291]:Slider({Name = "Chain Notify Every", DisplayMethod = "Round", Minimum = 1, Maximum = 100, Default = 10, Callback = function(_o8318)
  end}, "WriteHere")
  Sections[_o8291]:Slider({Name = "Chain Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 1, Callback = function(_o8319)
  end}, "WriteHere")
  Sections[_o8291]:Input({Name = "Chain Pokemon", Default = "", Placeholder = "Ralts", AcceptedCharacters = "All", Callback = function(_o8320)
  end}, "WriteHere")
  Sections[_o8291]:Paragraph({Header = "Chain Status", Body = "Shows your current chain and its shiny, alpha and hidden ability odds."}, "Chain_Status")
end
_o8148["Games/Pokemon Brick Bronze/Features/Encounter Finder.lua"] = function(...)
  local _o8321 = "Encounter Finder"
  Sections[_o8321]:Toggle({Name = "Enable Auto Finder", KeybindEnabled = true, Default = false, Callback = function(_o8322)
    if not _o8322 then
      Utility:KillMaidInstance("AutoFinder")
      if not Maid.FinderKeepBattle then
        Utility:KillMaidInstance("FoundBattle")
        if BrickBronzeLibrary:GetCurrentBattle() then
          task.spawn(BrickBronzeLibrary.DestroyBattles, BrickBronzeLibrary)
        end
      end
      Utility:KillMaidInstance("FinderKeepBattle")
      Utility:KillMaidInstance("FinderNaturalBlock")
      NonomyLibrary:ReturnFeatures()["Finder_Progress"]:UpdateName("Idle")
      NonomyLibrary:ReturnFeatures()["Finder_Progress"]:SetProgress(0)
      return
    end
    local _o8323 = BrickBronzeLibrary:GetBattleModule()
    local _o8324 = _o8323 and _o8323.doWildBattle
    Utility:KillMaidInstance("FinderNaturalBlock")
    if type(_o8324) == "function" then
      local function _o8325(...)
        if NonomyLibrary:ReturnFeatures()["Enable_Auto_Finder"].State then
          return
        end
        return _o8324(...)
      end
      _o8323.doWildBattle = _o8325
      Maid.FinderNaturalBlock = function()
        if _o8323.doWildBattle == _o8325 then
          _o8323.doWildBattle = _o8324
        end
      end
    end
    Maid.AutoFinder = task.spawn(function()
      local _o8326 = NonomyLibrary:ReturnFeatures()
      local _o8327, _o8328, _o8329, _o8330, _o8331, _o8332, _o8333, _o8334, _o8335 = _o8326["Finder_Status"], _o8326["Finder_Progress"], 0, nil, true, false, false, {}, BrickBronzeLibrary.EncounterLimits[game.GameId]
      while _o8326["Enable_Auto_Finder"].State and BrickBronzeLibrary:GetCurrentBattle() do
        _o8328:UpdateName("Waiting for your battle to end")
        task.wait(0.5)
      end
      while _o8326["Enable_Auto_Finder"].State do
        local _o8336 = false
        repeat
          local _o8337, _o8338 = BrickBronzeLibrary:ReadFinderFilters(_o8326)
          if _o8326["Enable_Wild_Repel"].State then
            _o8328:UpdateName("Paused, Wild Repel blocks encounters")
            _o8328:SetProgress(0)
            task.wait(0.5)
            _o8336 = true
            break
          end
          if BrickBronzeLibrary:GetCurrentBattle() then
            BrickBronzeLibrary:DestroyBattles()
            task.wait(0.5)
            _o8336 = true
            break
          end
          if BrickBronzeLibrary:IsChatOpen() then
            _o8328:UpdateName("Closing the game's chat")
            BrickBronzeLibrary:AdvanceChat()
            task.wait(0.25)
            _o8336 = true
            break
          end
          local _o8339 = _o8326["Use_Fishing_Rod"].State
          local _o8340 = BrickBronzeLibrary:GetEncounter(_o8339 and _o8326["Rod_Type"]:GetSelected() or nil)
          local _o8341 = Maid.CapturedEncounterId or _o8340 and _o8340.id
          if not _o8341 then
            _o8328:UpdateName("No encounters here, stand in grass or water")
            _o8328:SetProgress(0)
            task.wait(1)
            _o8336 = true
            break
          end
          local _o8342 = BrickBronzeLibrary:GetEncounterGrace(_o8334)
          if _o8342 > 0 then
            _o8328:UpdateName(string.format("Grace period to avoid a spam kick, %ds left", math.ceil(_o8342)))
            _o8328:SetProgress(0)
            task.wait(math.min(_o8342, 1))
            _o8336 = true
            break
          end
          local _o8343, _o8344 = nil, os.clock()
          local _o8345 = _o8344 + 3
          _o8328:UpdateName(string.format("Rolling encounter %d...", _o8329 + 1))
          _o8328:SetProgress(0)
          if _o8335 then
            table.insert(_o8334, _o8344)
          end
          local _o8346, _o8347 = BrickBronzeLibrary:CreateQueuedBattle(_o8341, _o8339)
          local _o8348 = _o8347 == nil
          if _o8348 and not _o8346 and _o8335 then
            for _o8349 = #_o8334, _o8335.Rolls do
              table.insert(_o8334, _o8344)
            end
            _o8336 = true
            break
          end
          if _o8348 and not _o8346 then
            _o8332 = _o8332 or _o8333
            _o8333 = false
            local _o8350 = Utility:GetHumanoidRootPart()
            _o8330 = _o8330 or _o8350 and _o8350.CFrame
            _o8328:UpdateName("Waiting for the server encounter cooldown")
            BrickBronzeLibrary:NudgeInPlace(_o8330, _o8331)
            _o8331 = not _o8331
            task.wait(0.10000000000000001)
            _o8336 = true
            break
          end
          if not _o8348 then
            BrickBronzeLibrary:StartWildBattle(_o8340, Maid.CapturedEncounterId, _o8339, _o8324)
          end
          repeat
            task.wait()
            if _o8348 then
              _o8343 = _o8346 and BrickBronzeLibrary:ReadQueuedOpponent(_o8346)
            else
              _o8343 = BrickBronzeLibrary:GetOpponentDetails(BrickBronzeLibrary:GetCurrentBattle())
            end
            _o8328:UpdateProgress(math.min((os.clock() - _o8344) / 3, 1) * 100)
          until _o8343 or os.clock() > _o8345 or not _o8326["Enable_Auto_Finder"].State
          if not _o8343 then
            _o8328:UpdateName("No opponent appeared, retrying")
            if BrickBronzeLibrary:IsChatOpen() then
              BrickBronzeLibrary:AdvanceChat()
            end
            BrickBronzeLibrary:DestroyBattles(_o8348)
            task.wait(math.max(_o8326["Encounter_Delay"]:GetValue(), _o8335 and _o8335.Gap or 0))
            _o8336 = true
            break
          end
          _o8329 = _o8329 + 1
          _o8327:UpdateBody(BrickBronzeLibrary:FormatDetails(_o8343, _o8329))
          _o8328:SetProgress(100)
          local _o8351, _o8352 = BrickBronzeLibrary:MatchesTargets(_o8343, _o8337, _o8338), _o8326["Send_Encounter_Webhooks"].State and Webhook:ValidateInput(_o8326["Encounter_Webhook_URL"]:GetInput())
          if _o8352 and (_o8351 or not _o8326["Only_Send_Matches"].State) then
            task.spawn(Webhook.SendDiscordWebhook, Webhook, _o8352, BrickBronzeLibrary:BuildEncounterPayload(_o8343, _o8351, _o8329, {Mode = _o8326["Webhook_Ping_Mode"]:GetSelected() == "Specific User ID" and "UserId" or _o8326["Webhook_Ping_Mode"]:GetSelected(), UserId = _o8326["Discord_User_ID_To_Ping"]:GetInput()}))
          end
          _o8328:UpdateName(string.format("%s %s%s", _o8351 and "Found" or "Skipped", _o8343.Shiny and "shiny " or "", _o8343.Species))
          if _o8351 then
            Utility:Notify(false, string.format("Found %s%s after %d encounters!", _o8343.Shiny and "shiny " or "", _o8343.Species, _o8329))
            if _o8326["On_Match"]:IsSelected("Keep Finding") then
              local _o8353 = _o8348 and _o8346 or BrickBronzeLibrary:GetCurrentBattle()
              Maid.FinderKeepBattle = true
              _o8328:UpdateName(string.format("Found %s%s, finding again after the battle", _o8343.Shiny and "shiny " or "", _o8343.Species))
              if _o8348 then
                BrickBronzeLibrary:EnterQueuedBattle(_o8346)
              end
              while _o8353 and not _o8353.ended and BrickBronzeLibrary:GetCurrentBattle() == _o8353 do
                task.wait(0.5)
              end
              BrickBronzeLibrary:DestroyBattles()
              Utility:KillMaidInstance("FinderKeepBattle")
              task.wait(1)
              _o8336 = true
              break
            end
            if _o8348 then
              Maid.FoundBattle = task.spawn(function()
                BrickBronzeLibrary:EnterQueuedBattle(_o8346)
                if not _o8346.ended and _o8346.BattleEnded then
                  _o8346.BattleEnded:wait()
                end
                BrickBronzeLibrary:DestroyBattles()
              end)
            end
            Maid.FinderKeepBattle = true
            _o8326["Enable_Auto_Finder"]:UpdateState(false, true)
            return
          end
          local _o8354 = _o8348 and _o8346 or BrickBronzeLibrary:GetCurrentBattle()
          if _o8354 and _o8332 then
            BrickBronzeLibrary:TryRun(_o8354)
          end
          _o8333 = _o8354 ~= nil
          BrickBronzeLibrary:DestroyBattles(_o8348)
          task.wait(math.max(_o8326["Encounter_Delay"]:GetValue(), _o8335 and _o8335.Gap or 0))
          _o8336 = true
        until true
        if not _o8336 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8321]:Slider({Name = "Encounter Delay", DisplayMethod = "Hundredths", Minimum = 0, Maximum = 3, Default = 0, Callback = function(_o8355)
  end}, "WriteHere")
  Sections[_o8321]:Dropdown({Name = "On Match", Search = false, Multi = false, Required = true, Options = {"Stop", "Keep Finding"}, Default = 1, Callback = function(_o8356)
  end}, "WriteHere")
  Sections[_o8321]:Divider()
  Sections[_o8321]:CheckBox({Name = "Use Filters", Default = true, Callback = function(_o8357)
  end}, "WriteHere")
  Sections[_o8321]:CheckBox({Name = "Match Any Filter", Default = false, Callback = function(_o8358)
  end}, "WriteHere")
  Sections[_o8321]:CheckBox({Name = "Require Shiny", Default = false, Callback = function(_o8359)
  end}, "WriteHere")
  Sections[_o8321]:Input({Name = "Target Pokemon", Default = "", Placeholder = "Eevee, Ralts", AcceptedCharacters = "All", Callback = function(_o8360)
  end}, "WriteHere")
  Sections[_o8321]:Dropdown({Name = "Filters", Search = false, Multi = true, Required = false, Options = {"Name", "Shiny", "Legendary"}, Default = {"Shiny"}, Callback = function(_o8361)
  end}, "Encounter_Filters")
  Sections[_o8321]:Divider()
  Sections[_o8321]:CheckBox({Name = "Use Fishing Rod", Default = false, Callback = function(_o8362)
  end}, "WriteHere")
  Sections[_o8321]:Dropdown({Name = "Rod Type", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.RodTypes, Default = 1, Callback = function(_o8363)
  end}, "WriteHere")
  Sections[_o8321]:Divider()
  Sections[_o8321]:Button({Name = "Capture Encounter ID", Callback = function()
    local _o8364, _o8365 = BrickBronzeLibrary:GetBattleModule(), NonomyLibrary:ReturnFeatures()["Encounter_Id_Status"]
    if not _o8364 then
      Utility:Notify(false, "Game modules aren't loaded yet. Walk around once and retry.")
      return
    end
    Utility:KillMaidInstance("EncounterCaptureWatch")
    Utility:KillMaidInstance("EncounterCapture")
    local _o8366, _o8367 = _o8364.doWildBattle, nil
    local function _o8370(_o8368, _o8369, ...)
      if type(_o8369) == "table" and _o8369.id then
        _o8367 = _o8369.id
      end
      return _o8366(_o8368, _o8369, ...)
    end
    _o8364.doWildBattle = _o8370
    Maid.EncounterCapture = function()
      if _o8364.doWildBattle == _o8370 then
        _o8364.doWildBattle = _o8366
      end
    end
    _o8365:UpdateBody("Listening for 15 seconds. Walk into grass now.")
    Maid.EncounterCaptureWatch = task.spawn(function()
      local _o8371 = os.clock() + 15
      repeat
        task.wait(0.10000000000000001)
      until _o8367 or os.clock() > _o8371
      Utility:KillMaidInstance("EncounterCapture")
      if _o8367 then
        Maid.CapturedEncounterId = _o8367
        _o8365:UpdateBody("Captured: " .. tostring(_o8367):sub(1, 24))
      else
        _o8365:UpdateBody(Maid.CapturedEncounterId and "Timed out, kept the previous ID." or "Timed out, no encounter seen.")
      end
    end)
  end})
  Sections[_o8321]:Button({Name = "Clear Encounter ID", Callback = function()
    Utility:KillMaidInstance("CapturedEncounterId")
    NonomyLibrary:ReturnFeatures()["Encounter_Id_Status"]:UpdateBody("None captured, using your current area.")
  end})
  Sections[_o8321]:Paragraph({Header = "Encounter ID", Body = "None captured, using your current area."}, "Encounter_Id_Status")
  Sections[_o8321]:Divider()
  Sections[_o8321]:Header({Name = "Finder Status"})
  Sections[_o8321]:ProgressBar({Name = "Idle", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Finder_Progress")
  Sections[_o8321]:Paragraph({Header = "Last Encounter", Body = BrickBronzeLibrary:FormatDetails(nil, 0)}, "Finder_Status")
end
_o8148["Games/Pokemon Brick Bronze/Features/Encounter Webhook.lua"] = function(...)
  local _o8372 = "Encounter Webhook"
  Sections[_o8372]:CheckBox({Name = "Send Encounter Webhooks", PreferenceGroup = "Webhooks", Default = false, Callback = function(_o8373)
  end}, "WriteHere"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Send_Encounter_Webhooks"))
  Sections[_o8372]:CheckBox({Name = "Only Send Matches", PreferenceGroup = "Webhooks", Default = true, Callback = function(_o8374)
  end}, "WriteHere"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Only_Send_Matches"))
  Sections[_o8372]:Input({Name = "Encounter Webhook URL", PreferenceGroup = "Webhooks", Default = "", Placeholder = "https://discord.com/api/webhooks/...", AcceptedCharacters = "All", Callback = function(_o8375)
  end}, "WriteHere"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Encounter_Webhook_URL"))
  Sections[_o8372]:Dropdown({Name = "Webhook Ping Mode", PreferenceGroup = "Webhooks", Search = false, Multi = false, Required = true, Options = {"None", "Everyone", "Specific User ID"}, Default = 1, Callback = function(_o8376)
  end}, "WriteHere"):UpdateSelection(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_Mode"))
  Sections[_o8372]:Input({Name = "Discord User ID To Ping", PreferenceGroup = "Webhooks", Default = "", Placeholder = "123456789012345678", AcceptedCharacters = "All", Callback = function(_o8377)
  end}, "WriteHere"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Discord_User_ID_To_Ping"))
  Sections[_o8372]:Divider()
  Sections[_o8372]:Button({Name = "Test Webhook", Callback = function()
    local _o8378, _o8379 = Webhook:TestDiscordWebhook(NonomyLibrary:ReturnFeatures()["Encounter_Webhook_URL"]:GetInput())
    Utility:Notify(false, _o8378 and "Webhook works!" or tostring(_o8379))
  end})
end
_o8148["Games/Pokemon Brick Bronze/Features/Faster Interact.lua"] = function(...)
  local _o8380 = "Faster Interact"
  Sections[_o8380]:Toggle({Name = "Enable Fast Talk", KeybindEnabled = true, Default = false, Callback = function(_o8381)
    if not _o8381 then
      Utility:KillMaidInstance("FastTalk")
      Utility:KillMaidInstance("FastTalkRestore")
      return
    end
    Maid.FastTalk = task.spawn(function()
      local _o8382, _o8383 = BrickBronzeLibrary:GetTextSkip(), BrickBronzeLibrary:SnapshotChatSpeed()
      Maid.FastTalkRestore = function()
        BrickBronzeLibrary:RestoreChatSpeed(_o8383)
        BrickBronzeLibrary:SetTextSkip(_o8382)
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Fast_Talk"].State do
        local _o8384 = NonomyLibrary:ReturnFeatures()
        BrickBronzeLibrary:ApplyChatSpeed(_o8383, _o8384["Instant_Text"].State and 1000 or _o8384["Text_Speed"]:GetValue())
        BrickBronzeLibrary:SetTextSkip(_o8384["Click_To_Skip_Typing"].State or _o8382)
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o8380]:CheckBox({Name = "Instant Text", Default = true, Callback = function(_o8385)
  end}, "WriteHere")
  Sections[_o8380]:CheckBox({Name = "Click To Skip Typing", Default = true, Callback = function(_o8386)
  end}, "WriteHere")
  Sections[_o8380]:Slider({Name = "Text Speed", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 25, Default = 5, Callback = function(_o8387)
  end}, "WriteHere")
  Sections[_o8380]:Divider()
  Sections[_o8380]:Toggle({Name = "Enable Auto Advance", KeybindEnabled = true, Default = false, Callback = function(_o8388)
    if not _o8388 then
      Utility:KillMaidInstance("AutoAdvance")
      return
    end
    Maid.AutoAdvance = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Advance"].State do
        if BrickBronzeLibrary:IsChatAwaitingAdvance() then
          task.wait(NonomyLibrary:ReturnFeatures()["Advance_Delay"]:GetValue())
          if BrickBronzeLibrary:IsChatAwaitingAdvance() then
            BrickBronzeLibrary:AdvanceChat()
          end
        end
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o8380]:Slider({Name = "Advance Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 3, Default = 0, Callback = function(_o8389)
  end}, "WriteHere")
  Sections[_o8380]:Divider()
  Sections[_o8380]:Toggle({Name = "Enable Fast Doors", KeybindEnabled = true, Default = false, Callback = function(_o8390)
    if not _o8390 then
      Utility:KillMaidInstance("FastDoors")
      return
    end
    local _o8391, _o8392, _o8393 = BrickBronzeLibrary:GetModules(), BrickBronzeLibrary:GetChunkClasses()
    if not (_o8391 and _o8392) then
      Utility:Notify(false, "Game modules aren't loaded yet. Walk around once and retry.")
      NonomyLibrary:ReturnFeatures()["Enable_Fast_Doors"]:UpdateState(false, true)
      return
    end
    Utility:KillMaidInstance("FastDoors")
    local _o8394, _o8395 = _o8391.Utilities, _o8391.Overworld
    local _o8396, _o8397, _o8398, _o8399 = _o8394.Tween, _o8395.toggleWeatherIndoors, {getfenv(_o8392.enterDoor), _o8393 and getfenv(_o8393.open)}, {}
    local _o8401, _o8402 = function(_o8400, ...)
      if NonomyLibrary:ReturnFeatures()["Enable_Fast_Doors"].State and type(_o8400) == "number" and not _o8391.MasterControl.WalkEnabled and BrickBronzeLibrary:IsCalledFromChunk() then
        _o8400 = _o8400 / NonomyLibrary:ReturnFeatures()["Door_Speed"]:GetValue()
      end
      return _o8396(_o8400, ...)
    end, function(...)
        if not NonomyLibrary:ReturnFeatures()["Enable_Fast_Doors"].State or _o8391.MasterControl.WalkEnabled then
          return _o8397(...)
        end
        task.spawn(_o8397, ...)
      end
    _o8394.Tween = _o8401
    _o8395.toggleWeatherIndoors = _o8402
    for _o8403, _o8404 in ipairs(_o8393 and {"open", "close"} or {}) do
      local _o8405 = _o8393[_o8404]
      local function _o8408(_o8406, _o8407, ...)
        if NonomyLibrary:ReturnFeatures()["Enable_Fast_Doors"].State and type(_o8407) == "number" and not _o8391.MasterControl.WalkEnabled then
          _o8407 = _o8407 / NonomyLibrary:ReturnFeatures()["Door_Speed"]:GetValue()
        end
        return _o8405(_o8406, _o8407, ...)
      end
      if type(_o8405) == "function" then
        _o8393[_o8404] = _o8408
        table.insert(_o8399, function()
          if _o8393[_o8404] == _o8408 then
            _o8393[_o8404] = _o8405
          end
        end)
      end
    end
    for _o8409, _o8410 in ipairs(_o8398) do
      local _o8411, _o8412 = rawget(_o8410, "wait"), _o8410.wait
      local function _o8414(_o8413, ...)
        if NonomyLibrary:ReturnFeatures()["Enable_Fast_Doors"].State and type(_o8413) == "number" and not _o8391.MasterControl.WalkEnabled then
          _o8413 = _o8413 / NonomyLibrary:ReturnFeatures()["Door_Speed"]:GetValue()
        end
        return _o8412(_o8413, ...)
      end
      _o8410.wait = _o8414
      table.insert(_o8399, function()
        if rawget(_o8410, "wait") == _o8414 then
          _o8410.wait = _o8411
        end
      end)
    end
    Maid.FastDoors = function()
      if _o8394.Tween == _o8401 then
        _o8394.Tween = _o8396
      end
      if _o8395.toggleWeatherIndoors == _o8402 then
        _o8395.toggleWeatherIndoors = _o8397
      end
      for _o8415, _o8416 in ipairs(_o8399) do
        _o8416()
      end
    end
  end}, "WriteHere")
  Sections[_o8380]:Slider({Name = "Door Speed", DisplayMethod = "Tenths", Minimum = 1, Maximum = 10, Default = 10, Callback = function(_o8417)
  end}, "WriteHere")
end
_o8148["Games/Pokemon Brick Bronze/Features/Form Changes.lua"] = function(...)
  local _o8418 = "Form Changes"
  Sections[_o8418]:Button({Name = "Change Tera Type", KeybindEnabled = true, Callback = function()
    local _o8419 = NonomyLibrary:ReturnFeatures()
    local _o8420, _o8421 = _o8419["Tera_Party_Slot"]:GetValue(), _o8419["Tera_Type"]:GetSelected()
    task.spawn(function()
      local _o8422, _o8423 = BrickBronzeLibrary:SetTeraType(_o8420, _o8421)
      Utility:Notify(false, _o8423)
    end)
  end})
  Sections[_o8418]:Slider({Name = "Tera Party Slot", DisplayMethod = "Round", Minimum = 1, Maximum = 6, Default = 1, Callback = function(_o8424)
  end}, "WriteHere")
  Sections[_o8418]:Dropdown({Name = "Tera Type", Search = true, Multi = false, Required = true, Options = BrickBronzeLibrary.TypeNames, Default = 1, Callback = function(_o8425)
  end}, "WriteHere")
  Sections[_o8418]:Divider()
  Sections[_o8418]:Button({Name = "Change Furfrou Trim", KeybindEnabled = true, Callback = function()
    local _o8426 = NonomyLibrary:ReturnFeatures()
    local _o8427, _o8428 = _o8426["Form_Party_Slot"]:GetValue(), _o8426["Furfrou_Trim"]:GetSelected()
    task.spawn(function()
      local _o8429, _o8430 = BrickBronzeLibrary:ChangeFurfrouTrim(_o8427, _o8428)
      Utility:Notify(false, _o8430)
    end)
  end})
  Sections[_o8418]:Button({Name = "Change Deoxys Form", KeybindEnabled = true, Callback = function()
    local _o8431 = NonomyLibrary:ReturnFeatures()
    local _o8432, _o8433 = _o8431["Form_Party_Slot"]:GetValue(), _o8431["Deoxys_Form"]:GetSelected()
    task.spawn(function()
      local _o8434, _o8435 = BrickBronzeLibrary:ChangeDeoxysForm(_o8432, _o8433)
      Utility:Notify(false, _o8435)
    end)
  end})
  Sections[_o8418]:Button({Name = "Change Silvally Type", KeybindEnabled = true, Callback = function()
    local _o8436 = NonomyLibrary:ReturnFeatures()
    local _o8437, _o8438 = _o8436["Form_Party_Slot"]:GetValue(), _o8436["Silvally_Type"]:GetSelected()
    task.spawn(function()
      local _o8439, _o8440 = BrickBronzeLibrary:ChangeSilvallyType(_o8437, _o8438)
      Utility:Notify(false, _o8440)
    end)
  end})
  Sections[_o8418]:Slider({Name = "Form Party Slot", DisplayMethod = "Round", Minimum = 1, Maximum = 6, Default = 1, Callback = function(_o8441)
  end}, "WriteHere")
  Sections[_o8418]:Dropdown({Name = "Furfrou Trim", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.FurfrouTrims, Default = 1, Callback = function(_o8442)
  end}, "WriteHere")
  Sections[_o8418]:Dropdown({Name = "Deoxys Form", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.DeoxysForms, Default = 1, Callback = function(_o8443)
  end}, "WriteHere")
  Sections[_o8418]:Dropdown({Name = "Silvally Type", Search = true, Multi = false, Required = true, Options = BrickBronzeLibrary.TypeNames, Default = 1, Callback = function(_o8444)
  end}, "WriteHere")
end
_o8148["Games/Pokemon Brick Bronze/Features/Game Options.lua"] = function(...)
  local _o8445 = "Game Options"
  Sections[_o8445]:Toggle({Name = "Enable Time Override", KeybindEnabled = true, Default = false, Callback = function(_o8446)
    if not _o8446 then
      Utility:KillMaidInstance("TimeOverride")
      return
    end
    Maid.TimeOverride = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Time_Override"].State do
        BrickBronzeLibrary:SetDayTime(NonomyLibrary:ReturnFeatures()["Time_Of_Day"]:IsSelected("Day"))
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o8445]:Dropdown({Name = "Time Of Day", Search = false, Multi = false, Required = true, Options = {"Day", "Night"}, Default = 1, Callback = function(_o8447)
  end}, "WriteHere")
end
_o8148["Games/Pokemon Brick Bronze/Features/Hoverboards.lua"] = function(...)
  local _o8448 = "Hoverboards"
  Sections[_o8448]:Button({Name = "Load Hoverboards", Callback = function()
    task.spawn(function()
      local _o8449, _o8450, _o8451 = NonomyLibrary:ReturnFeatures(), BrickBronzeLibrary:GetHoverboards()
      local _o8452 = {}
      for _o8453, _o8454 in ipairs(_o8450) do
        if not (_o8449["Free_Boards_Only"].State and _o8451[_o8454]) then
          table.insert(_o8452, _o8454)
        end
      end
      if #_o8452 == 0 then
        Utility:Notify(false, "The board shop didn't answer.")
        return
      end
      _o8449["Hoverboard"]:ReplaceOptions(_o8452)
      Utility:Notify(false, string.format("Loaded %d hoverboards.", #_o8452))
    end)
  end})
  Sections[_o8448]:Button({Name = "Equip Hoverboard", KeybindEnabled = true, Callback = function()
    local _o8455 = NonomyLibrary:ReturnFeatures()["Hoverboard"]:GetSelected()
    if type(_o8455) ~= "string" or _o8455 == "" or _o8455 == "None" then
      Utility:Notify(false, "Load the hoverboards and pick one first.")
      return
    end
    task.spawn(function()
      local _o8456, _o8457 = BrickBronzeLibrary:GetHoverboards()
      local _o8458, _o8459 = BrickBronzeLibrary:EquipHoverboard(_o8455, _o8457[_o8455])
      Utility:Notify(false, _o8459)
    end)
  end})
  Sections[_o8448]:CheckBox({Name = "Free Boards Only", Default = false, Callback = function(_o8460)
  end}, "WriteHere")
  Sections[_o8448]:Dropdown({Name = "Hoverboard", Search = true, Multi = false, Required = false, Options = {}, Default = {}, Callback = function(_o8461)
  end}, "WriteHere")
end
_o8148["Games/Pokemon Brick Bronze/Features/Hyper Training.lua"] = function(...)
  local _o8462 = "Hyper Training"
  Sections[_o8462]:Toggle({Name = "Enable Hyper Training", KeybindEnabled = true, Default = false, Callback = function(_o8463)
    if not _o8463 then
      Utility:KillMaidInstance("HyperTraining")
      return
    end
    Maid.HyperTraining = task.spawn(function()
      local _o8464 = NonomyLibrary:ReturnFeatures()
      local _o8465, _o8466, _o8467 = _o8464["Training_Status"], _o8464["Train_Party_Slot"]:GetValue(), {}
      if BrickBronzeLibrary:UsesHyperTrainPanel() then
        local _o8468 = {}
        for _o8469, _o8470 in ipairs(BrickBronzeLibrary.TrainingStats) do
          if _o8464["Train_Stats"]:IsSelected(_o8470) then
            table.insert(_o8468, _o8470)
          end
        end
        local _o8471, _o8472 = BrickBronzeLibrary:HyperTrainPanel(_o8466, _o8468, _o8464["Target_IV"]:GetValue())
        _o8465:UpdateBody(#_o8468 > 0 and _o8472 or "Pick at least one stat to train.")
        _o8464["Enable_Hyper_Training"]:UpdateState(false, true)
        return
      end
      if _o8464["Use_Gold_Caps"].State then
        if BrickBronzeLibrary:IsStatMaxed(_o8466, "all") then
          _o8465:UpdateBody("Every stat in that slot is already maxed.")
        else
          _o8465:UpdateBody(BrickBronzeLibrary:HyperTrainAll(_o8466) and "Trained every stat with a Gold Bottle Cap." or "No Gold Bottle Cap, or this copy has no Gold Cap training.")
        end
        _o8464["Enable_Hyper_Training"]:UpdateState(false, true)
        return
      end
      for _o8473, _o8474 in ipairs(BrickBronzeLibrary.TrainingStats) do
        if not _o8464["Enable_Hyper_Training"].State then
          return
        end
        if _o8464["Train_Stats"]:IsSelected(_o8474) then
          if _o8464["Skip_Maxed_Stats"].State and BrickBronzeLibrary:IsStatMaxed(_o8466, _o8474) then
            table.insert(_o8467, _o8474 .. " already maxed")
          elseif BrickBronzeLibrary:HyperTrainStat(_o8466, _o8474, _o8464["Target_IV"]:GetValue()) then
            table.insert(_o8467, _o8474 .. " trained")
          else
            table.insert(_o8467, _o8474 .. " failed, out of Bottle Caps?")
            _o8465:UpdateBody(table.concat(_o8467, "\n"))
            break
          end
          _o8465:UpdateBody(table.concat(_o8467, "\n"))
          task.wait(_o8464["Train_Delay"]:GetValue())
        end
      end
      _o8465:UpdateBody(#_o8467 > 0 and table.concat(_o8467, "\n") or "Pick at least one stat to train.")
      _o8464["Enable_Hyper_Training"]:UpdateState(false, true)
    end)
  end}, "WriteHere")
  Sections[_o8462]:CheckBox({Name = "Use Gold Caps", Default = false, Callback = function(_o8475)
  end}, "WriteHere")
  Sections[_o8462]:CheckBox({Name = "Skip Maxed Stats", Default = true, Callback = function(_o8476)
  end}, "WriteHere")
  Sections[_o8462]:Slider({Name = "Train Party Slot", DisplayMethod = "Round", Minimum = 1, Maximum = 6, Default = 1, Callback = function(_o8477)
  end}, "WriteHere")
  Sections[_o8462]:Slider({Name = "Target IV", DisplayMethod = "Round", Minimum = 0, Maximum = 31, Default = 31, Callback = function(_o8478)
  end}, "WriteHere")
  Sections[_o8462]:Slider({Name = "Train Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o8479)
  end}, "WriteHere")
  Sections[_o8462]:Dropdown({Name = "Train Stats", Search = false, Multi = true, Required = false, Options = BrickBronzeLibrary.TrainingStats, Default = {}, Callback = function(_o8480)
  end}, "WriteHere")
  Sections[_o8462]:Paragraph({Header = "Training Status", Body = "Each trained stat uses one Silver Bottle Cap, Gold Caps train every stat."}, "Training_Status")
end
_o8148["Games/Pokemon Brick Bronze/Features/Item Collector.lua"] = function(...)
  local _o8481 = "Item Collector"
  Sections[_o8481]:Toggle({Name = "Enable Item Collector", KeybindEnabled = true, Default = false, Callback = function(_o8482)
    if not _o8482 then
      Utility:KillMaidInstance("ItemCollector")
      return
    end
    local _o8483 = BrickBronzeLibrary:GetModules()
    if not _o8483 then
      Utility:Notify(false, "Game modules aren't loaded yet. Walk around once and retry.")
      NonomyLibrary:ReturnFeatures()["Enable_Item_Collector"]:UpdateState(false, true)
      return
    end
    Maid.ItemCollector = task.spawn(function()
      local _o8484 = NonomyLibrary:ReturnFeatures()
      local _o8485, _o8486, _o8487 = _o8484["Collector_Status"], 0, {}
      while _o8484["Enable_Item_Collector"].State do
        local _o8488 = false
        repeat
          if _o8484["Advance_Item_Dialogue"].State and BrickBronzeLibrary:IsChatAwaitingAdvance() then
            BrickBronzeLibrary:AdvanceChat()
          end
          local _o8489 = Utility:GetHumanoidRootPart()
          if BrickBronzeLibrary:IsIndoors() then
            _o8485:UpdateBody("Leave the building first, teleporting from inside breaks your save position.")
            task.wait(1)
            _o8488 = true
            break
          end
          if not _o8489 or not _o8483.MasterControl.WalkEnabled or BrickBronzeLibrary:GetCurrentBattle() then
            task.wait(0.29999999999999999)
            _o8488 = true
            break
          end
          local _o8490, _o8491 = nil, BrickBronzeLibrary:FindItemBalls()
          if _o8484["Collect_Meteor_Fragments"].State then
            for _o8492, _o8493 in ipairs(BrickBronzeLibrary:FindStarFragments()) do
              table.insert(_o8491, _o8493)
            end
          end
          for _o8494, _o8495 in ipairs(_o8491) do
            if not _o8487[_o8495] and BrickBronzeLibrary:GetTouchPart(_o8495) then
              _o8490 = _o8495
              break
            end
          end
          if not _o8490 then
            _o8485:UpdateBody(string.format("Collected: %d\nNo items left in %s.", _o8486, tostring(BrickBronzeLibrary:GetCurrentChunkId() or "this area")))
            task.wait(2)
            _o8488 = true
            break
          end
          _o8487[_o8490] = true
          local _o8496 = BrickBronzeLibrary:GetTouchPart(_o8490)
          if _o8484["Teleport_To_Items"].State then
            _o8489.CFrame = CFrame.new(_o8496.Position + Vector3.new(0, 3, 0))
            task.wait(0.20000000000000001)
          end
          BrickBronzeLibrary:TouchItemBall(_o8490, _o8489)
          local _o8497 = os.clock() + 3
          repeat
            task.wait(0.10000000000000001)
          until not _o8490.Parent or _o8496.Transparency >= 1 or not _o8483.MasterControl.WalkEnabled or os.clock() > _o8497
          if not _o8483.MasterControl.WalkEnabled or not _o8490.Parent or _o8496.Transparency >= 1 then
            _o8486 = _o8486 + 1
          end
          _o8485:UpdateBody(string.format("Collected: %d\nArea: %s", _o8486, tostring(BrickBronzeLibrary:GetCurrentChunkId() or "?")))
          task.wait(_o8484["Collect_Delay"]:GetValue())
          _o8488 = true
        until true
        if not _o8488 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8481]:CheckBox({Name = "Teleport To Items", Default = true, Callback = function(_o8498)
  end}, "WriteHere")
  Sections[_o8481]:CheckBox({Name = "Collect Meteor Fragments", Default = true, Callback = function(_o8499)
  end}, "WriteHere")
  Sections[_o8481]:CheckBox({Name = "Advance Item Dialogue", Default = true, Callback = function(_o8500)
  end}, "WriteHere")
  Sections[_o8481]:Slider({Name = "Collect Delay", DisplayMethod = "Tenths", Minimum = 0.20000000000000001, Maximum = 5, Default = 1, Callback = function(_o8501)
  end}, "WriteHere")
  Sections[_o8481]:Paragraph({Header = "Collector Status", Body = "Picks up the item balls lying around the loaded area."}, "Collector_Status")
end
_o8148["Games/Pokemon Brick Bronze/Features/Item Duplicator.lua"] = function(...)
  local _o8502 = "Item Duplicator"
  Sections[_o8502]:Toggle({Name = "Enable Item Dupe", KeybindEnabled = true, Default = false, Callback = function(_o8503)
    if not _o8503 then
      Utility:KillMaidInstance("ItemDupe")
      return
    end
    Maid.ItemDupe = task.spawn(function()
      local _o8504 = NonomyLibrary:ReturnFeatures()
      local _o8505, _o8506, _o8507 = _o8504["Item_Dupe_Status"], BrickBronzeLibrary:ParseSlots(_o8504["Bag_Slots"]:GetInput(), 30), _o8504["Dupe_Amount"]:GetValue()
      if #_o8506 == 0 then
        _o8506 = {1}
      end
      for _o8508 = 1, _o8507 do
        if not _o8504["Enable_Item_Dupe"].State then
          return
        end
        BrickBronzeLibrary:DupeBagItems(_o8506)
        _o8505:UpdateBody(string.format("Slots: %s\nDuped %d/%d", table.concat(_o8506, ", "), _o8508, _o8507))
        task.wait(_o8504["Dupe_Delay"]:GetValue())
      end
      Utility:Notify(false, string.format("Finished %d dupe rounds.", _o8507))
      _o8504["Enable_Item_Dupe"]:UpdateState(false, true)
    end)
  end}, "WriteHere")
  Sections[_o8502]:Paragraph({Header = "Item Dupe Status", Body = "Pick the bag slots to duplicate, then enable."}, "Item_Dupe_Status")
  Sections[_o8502]:Divider()
  Sections[_o8502]:Slider({Name = "Dupe Amount", DisplayMethod = "Round", Minimum = 1, Maximum = 99, Default = 10, Callback = function(_o8509)
  end}, "WriteHere")
  Sections[_o8502]:Slider({Name = "Dupe Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.10000000000000001, Callback = function(_o8510)
  end}, "WriteHere")
  Sections[_o8502]:Input({Name = "Bag Slots", Default = "1", Placeholder = "1, 2, 5", AcceptedCharacters = "All", Callback = function(_o8511)
  end}, "WriteHere")
end
_o8148["Games/Pokemon Brick Bronze/Features/Item Selling.lua"] = function(...)
  local _o8512 = "Item Selling"
  Sections[_o8512]:Button({Name = "Sell Item", KeybindEnabled = true, Callback = function()
    local _o8513 = NonomyLibrary:ReturnFeatures()
    local _o8514, _o8515 = _o8513["Item_To_Sell"]:GetInput():gsub("%s+", ""):lower(), _o8513["Sell_Quantity"]:GetValue()
    if _o8514 == "" then
      Utility:Notify(false, "Type an item name first.")
      return
    end
    task.spawn(function()
      Utility:Notify(false, BrickBronzeLibrary:SellItem(_o8514, _o8515) and string.format("Sold %dx %s.", _o8515, _o8514) or "The shop refused that sale.")
    end)
  end})
  Sections[_o8512]:Slider({Name = "Sell Quantity", DisplayMethod = "Round", Minimum = 1, Maximum = 999, Default = 99, Callback = function(_o8516)
  end}, "WriteHere")
  Sections[_o8512]:Input({Name = "Item To Sell", Default = "", Placeholder = "Power Belt", AcceptedCharacters = "All", Callback = function(_o8517)
  end}, "WriteHere")
end
_o8148["Games/Pokemon Brick Bronze/Features/Mining Assist.lua"] = function(...)
  local _o8518 = "Mining Assist"
  Sections[_o8518]:Toggle({Name = "Enable Mining Assist", KeybindEnabled = true, Default = false, Callback = function(_o8519)
    if not _o8519 then
      Utility:KillMaidInstance("MiningAssist")
      return
    end
    Maid.MiningAssist = task.spawn(function()
      local _o8520, _o8521, _o8522
      while NonomyLibrary:ReturnFeatures()["Enable_Mining_Assist"].State do
        local _o8523 = false
        repeat
          local _o8524 = NonomyLibrary:ReturnFeatures()
          if _o8520 and coroutine.status(_o8520) ~= "dead" then
            task.wait(0.10000000000000001)
            _o8523 = true
            break
          end
          if not _o8521 or not _o8521.BuriedItems or _o8521.Hits <= 0 then
            _o8521 = BrickBronzeLibrary:FindMiningSession()
          end
          local _o8525 = _o8521 and _o8521.BuriedItems and _o8521.Hits > 0 and BrickBronzeLibrary:GetNextMiningCell(_o8521)
          if _o8525 then
            _o8522 = _o8521
            _o8521.Tool = BrickBronzeLibrary.MiningTools[_o8524["Dig_Tool"]:GetSelected()] or 1
            _o8520 = BrickBronzeLibrary:DigCell(_o8521, _o8525.X, _o8525.Y)
            task.wait(_o8524["Dig_Delay"]:GetValue())
          else
            if _o8522 and _o8524["Notify_When_Done"].State then
              Utility:Notify(false, "Every buried item in this wall is dug up.")
            end
            _o8522 = nil
            task.wait(0.5)
          end
          _o8523 = true
        until true
        if not _o8523 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8518]:CheckBox({Name = "Notify When Done", Default = true, Callback = function(_o8526)
  end}, "WriteHere")
  Sections[_o8518]:Slider({Name = "Dig Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.29999999999999999, Callback = function(_o8527)
  end}, "WriteHere")
  Sections[_o8518]:Dropdown({Name = "Dig Tool", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.MiningToolNames, Default = 1, Callback = function(_o8528)
  end}, "WriteHere")
  Sections[_o8518]:Paragraph({Header = "Mining Info", Body = "Open a mining wall yourself, the assist only digs over buried items."}, "Mining_Info")
end
_o8148["Games/Pokemon Brick Bronze/Features/Move Services.lua"] = function(...)
  local _o8529 = "Move Services"
  Sections[_o8529]:Button({Name = "Load Learnable Moves", KeybindEnabled = true, Callback = function()
    local _o8530 = NonomyLibrary:ReturnFeatures()
    local _o8531, _o8532 = _o8530["Move_Service"]:GetSelected(), _o8530["Move_Party_Slot"]:GetValue()
    task.spawn(function()
      local _o8533, _o8534, _o8535 = BrickBronzeLibrary:StartMoveService(_o8531, _o8532)
      if not _o8533 then
        _o8530["Move_Status"]:UpdateBody(tostring(_o8535))
        return
      end
      local _o8536 = BrickBronzeLibrary:GetLearnableMoveNames(_o8534)
      if #_o8536 == 0 then
        _o8530["Move_Status"]:UpdateBody(_o8533 .. " has no moves to learn here.")
        return
      end
      _o8530["Learnable_Move"]:ReplaceOptions(_o8536)
      _o8530["Move_Status"]:UpdateBody(string.format("%s can learn %d move(s) from the %s.", _o8533, #_o8536, _o8531))
    end)
  end})
  Sections[_o8529]:Button({Name = "Teach Move", KeybindEnabled = true, Callback = function()
    local _o8537 = NonomyLibrary:ReturnFeatures()
    local _o8538, _o8539, _o8540, _o8541, _o8542 = _o8537["Move_Service"]:GetSelected(), _o8537["Move_Party_Slot"]:GetValue(), _o8537["Learnable_Move"]:GetSelected(), table.find(BrickBronzeLibrary.MovePayments, _o8537["Move_Payment"]:GetSelected()) or 2, _o8537["Replace_Move_Slot"]:GetValue()
    if type(_o8540) ~= "string" or _o8540 == "" or _o8540 == "None" then
      Utility:Notify(false, "Load the learnable moves and pick one first.")
      return
    end
    task.spawn(function()
      local _o8543, _o8544, _o8545 = BrickBronzeLibrary:StartMoveService(_o8538, _o8539)
      if not _o8543 then
        _o8537["Move_Status"]:UpdateBody(tostring(_o8545))
        return
      end
      local _o8546, _o8547 = BrickBronzeLibrary:FinishMoveService(_o8544, _o8541, _o8540, _o8542)
      _o8537["Move_Status"]:UpdateBody(_o8546 and string.format("%s learned %s in move slot %d.", _o8543, _o8540, _o8547) or string.format("%s can't learn %s here, or you can't pay.", _o8543, _o8540))
    end)
  end})
  Sections[_o8529]:Slider({Name = "Move Party Slot", DisplayMethod = "Round", Minimum = 1, Maximum = 6, Default = 1, Callback = function(_o8548)
  end}, "WriteHere")
  Sections[_o8529]:Slider({Name = "Replace Move Slot", DisplayMethod = "Round", Minimum = 1, Maximum = 4, Default = 4, Callback = function(_o8549)
  end}, "WriteHere")
  Sections[_o8529]:Dropdown({Name = "Move Service", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.MoveServices, Default = 1, Callback = function(_o8550)
  end}, "WriteHere")
  Sections[_o8529]:Dropdown({Name = "Move Payment", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.MovePayments, Default = 2, Callback = function(_o8551)
  end}, "WriteHere")
  Sections[_o8529]:Dropdown({Name = "Learnable Move", Search = true, Multi = false, Required = false, Options = {}, Default = {}, Callback = function(_o8552)
  end}, "WriteHere")
  Sections[_o8529]:Divider()
  Sections[_o8529]:Button({Name = "Forget Move", KeybindEnabled = true, Callback = function()
    local _o8553 = NonomyLibrary:ReturnFeatures()
    local _o8554, _o8555 = _o8553["Move_Party_Slot"]:GetValue(), _o8553["Forget_Move_Slot"]:GetValue()
    task.spawn(function()
      local _o8556, _o8557, _o8558 = BrickBronzeLibrary:StartMoveDeletion(_o8554)
      if not _o8556 then
        _o8553["Move_Status"]:UpdateBody(tostring(_o8558))
        return
      end
      local _o8559, _o8560 = BrickBronzeLibrary:FinishMoveDeletion(_o8557, _o8555)
      _o8553["Move_Status"]:UpdateBody(_o8559 and string.format("%s forgot %s.", _o8556, _o8560) or string.format("%s has no move in slot %d.", _o8556, _o8555))
    end)
  end})
  Sections[_o8529]:Slider({Name = "Forget Move Slot", DisplayMethod = "Round", Minimum = 1, Maximum = 4, Default = 4, Callback = function(_o8561)
  end}, "WriteHere")
  Sections[_o8529]:Divider()
  Sections[_o8529]:Paragraph({Header = "Move Status", Body = "Reminder costs a Heart Scale or $5,000, Tutor costs 30 BP or $35,000."}, "Move_Status")
end
_o8148["Games/Pokemon Brick Bronze/Features/Pokemon Duplicator.lua"] = function(...)
  local _o8562 = "Pokemon Duplicator"
  Sections[_o8562]:Button({Name = "Duplicate Pokemon", KeybindEnabled = true, Callback = function()
    if Maid.PokemonDuplicate and coroutine.status(Maid.PokemonDuplicate) ~= "dead" then
      Utility:Notify(false, "Still duplicating, wait for it to finish.")
      return
    end
    Maid.PokemonDuplicate = task.spawn(function()
      local _o8563 = NonomyLibrary:ReturnFeatures()
      local _o8564, _o8565, _o8566, _o8567 = _o8563["Duplicate_Status"], _o8563["Party_Slot"]:GetValue(), _o8563["Duplicate_Copies"]:GetValue(), _o8563["Spawn_Endpoint"]:GetSelected()
      local _o8568 = BrickBronzeLibrary:ReadPartySlot(_o8565)
      local _o8569 = _o8568 and BrickBronzeLibrary:BuildSpecFromRecord(_o8568)
      if not _o8569 then
        _o8564:UpdateBody(_o8568 and "Couldn't read that Pokemon's data." or string.format("Party slot %d is empty.", _o8565))
        return
      end
      local _o8570 = 0
      for _o8571 = 1, _o8566 do
        _o8564:UpdateBody(string.format("%s%s Lv%d\nDuplicating %d/%d...", _o8569.shiny and "Shiny " or "", _o8569.name, _o8569.level, _o8571, _o8566))
        local _o8572, _o8573 = BrickBronzeLibrary:SpawnPokemon(_o8569, _o8567)
        if not _o8572 then
          pcall(setclipboard, "error: " .. tostring(_o8573) .. "\n" .. BrickBronzeLibrary:DescribeSpec(_o8569))
          _o8564:UpdateBody(string.format("Failed after %d copies: %s\nThe spec was copied to your clipboard.", _o8570, tostring(_o8573)))
          return
        end
        _o8570 = _o8570 + 1
        task.wait(0.25)
      end
      _o8564:UpdateBody(string.format("Duplicated %s x%d. IVs are rolled fresh each copy.", _o8569.name, _o8570))
    end)
  end})
  Sections[_o8562]:Paragraph({Header = "Duplicate Status", Body = "Uses the endpoint picked in the spawner."}, "Duplicate_Status")
  Sections[_o8562]:Divider()
  Sections[_o8562]:Slider({Name = "Party Slot", DisplayMethod = "Round", Minimum = 1, Maximum = 6, Default = 1, Callback = function(_o8574)
  end}, "WriteHere")
  Sections[_o8562]:Slider({Name = "Copies", DisplayMethod = "Round", Minimum = 1, Maximum = 50, Default = 1, Callback = function(_o8575)
  end}, "Duplicate_Copies")
end
_o8148["Games/Pokemon Brick Bronze/Features/Pokemon Grinding.lua"] = function(...)
  local _o8576 = "Pokemon Grinding"
  Sections[_o8576]:Toggle({Name = "Enable Pokemon Grinding", KeybindEnabled = true, Default = false, Callback = function(_o8577)
    if not _o8577 then
      Utility:KillMaidInstance("PokemonGrinding")
      Utility:KillMaidInstance("GrindingPrompts")
      Utility:KillMaidInstance("GrindingSpeed")
      NonomyLibrary:ReturnFeatures()["Grinding_Progress"]:UpdateName("Idle")
      return
    end
    local _o8578 = BrickBronzeLibrary:GetModules()
    if not _o8578 then
      Utility:Notify(false, "Game modules aren't loaded yet. Walk around once and retry.")
      NonomyLibrary:ReturnFeatures()["Enable_Pokemon_Grinding"]:UpdateState(false, true)
      return
    end
    Utility:KillMaidInstance("GrindingPrompts")
    local _o8579 = _o8578.Battle
    local _o8580 = _o8579.message
    local function _o8584(_o8581, _o8582, ...)
      local _o8583 = NonomyLibrary:ReturnFeatures()["Enable_Pokemon_Grinding"].State and NonomyLibrary:ReturnFeatures()["New_Moves"]:IsSelected("Skip") and BrickBronzeLibrary:GetLearnMovePrompt(_o8582)
      if NonomyLibrary:ReturnFeatures()["Enable_Pokemon_Grinding"].State and BrickBronzeLibrary:IsSwitchPrompt(_o8582) then
        return false
      end
      if _o8583 == "Replace" then
        return false
      elseif _o8583 == "GiveUp" then
        return true
      end
      return _o8580(_o8581, _o8582, ...)
    end
    _o8579.message = _o8584
    Maid.GrindingPrompts = function()
      if _o8579.message == _o8584 then
        _o8579.message = _o8580
      end
    end
    Utility:KillMaidInstance("GrindingSpeed")
    local _o8585 = _o8578.Utilities
    local _o8586, _o8587 = _o8585.Tween, {}
    local function _o8591(_o8588, _o8589, _o8590, ...)
      if NonomyLibrary:ReturnFeatures()["Enable_Pokemon_Grinding"].State and NonomyLibrary:ReturnFeatures()["Skip_Animations"].State and not _o8578.MasterControl.WalkEnabled then
        if type(_o8590) == "function" then
          _o8590(1)
        end
        return
      end
      return _o8586(_o8588, _o8589, _o8590, ...)
    end
    _o8585.Tween = _o8591
    for _o8592 in pairs(BrickBronzeLibrary:GetModuleEnvs(BrickBronzeLibrary.BattleModules)) do
      local _o8593, _o8594 = rawget(_o8592, "wait"), _o8592.wait
      local function _o8596(_o8595, ...)
        if NonomyLibrary:ReturnFeatures()["Enable_Pokemon_Grinding"].State and NonomyLibrary:ReturnFeatures()["Skip_Animations"].State and not _o8578.MasterControl.WalkEnabled then
          return _o8594()
        end
        return _o8594(_o8595, ...)
      end
      _o8592.wait = _o8596
      table.insert(_o8587, function()
        if rawget(_o8592, "wait") == _o8596 then
          _o8592.wait = _o8593
        end
      end)
    end
    Maid.GrindingSpeed = function()
      if _o8585.Tween == _o8591 then
        _o8585.Tween = _o8586
      end
      for _o8597, _o8598 in ipairs(_o8587) do
        _o8598()
      end
      if not NonomyLibrary:ReturnFeatures()["Enable_Fast_Forward"].State then
        BrickBronzeLibrary:SetBattleFastForward(false)
      end
    end
    Maid.PokemonGrinding = task.spawn(function()
      local _o8599 = NonomyLibrary:ReturnFeatures()
      local _o8600, _o8601, _o8602 = _o8599["Grinding_Status"], _o8599["Grinding_Progress"], BrickBronzeLibrary:GetPartyLevels()
      local _o8603, _o8604, _o8605, _o8606, _o8607 = _o8602, {}, {}
      local _o8608, _o8609, _o8610 = 0, -1
      local _o8611, _o8612, _o8613 = {}
      while _o8599["Enable_Pokemon_Grinding"].State do
        local _o8614 = false
        repeat
          local _o8615, _o8616 = BrickBronzeLibrary:GetCurrentBattle(), not _o8599["Allow_Evolution"].State and BrickBronzeLibrary:FindEvolutionCancel()
          if _o8616 then
            if firesignal then
              pcall(firesignal, _o8616.MouseButton1Click)
            else
              for _o8617, _o8618 in ipairs(getconnections(_o8616.MouseButton1Click)) do
                pcall(_o8618.Fire, _o8618)
              end
            end
          end
          if _o8599["Advance_Dialogue"].State and BrickBronzeLibrary:IsChatAwaitingAdvance() then
            BrickBronzeLibrary:AdvanceChat()
          end
          if _o8615 and _o8615.battleId then
            local _o8619, _o8620, _o8621, _o8622 = _o8615.currentRequest or _o8615.lastRequest, BrickBronzeLibrary:GetActivePokemon(_o8615, "p1"), BrickBronzeLibrary:GetActivePokemon(_o8615, "p2"), BrickBronzeLibrary:GetOpponentDetails(_o8615)
            if _o8610 ~= _o8615.battleId then
              _o8610 = _o8615.battleId
              _o8608 = _o8608 + 1
              _o8611 = BrickBronzeLibrary:GetPartySummaries()
            end
            if _o8599["Skip_Animations"].State then
              BrickBronzeLibrary:SetBattleFastForward(true)
            end
            local _o8623 = tostring(_o8615.battleId) .. ":" .. tostring(BrickBronzeLibrary:GetRequestId(_o8615))
            if not _o8599["Enable_Auto_Battle"].State and type(_o8619) == "table" and _o8623 ~= _o8612 then
              local _o8624, _o8625 = pcall(BrickBronzeLibrary.IsBattleReady, BrickBronzeLibrary, _o8615)
              if _o8619.requestType == "switch" and _o8619.foeAboutToSendOut then
                _o8612 = _o8623
              elseif _o8619.requestType == "switch" and not _o8615.ended then
                local _o8626 = BrickBronzeLibrary:ChooseForcedSwitch(BrickBronzeLibrary:GetPartyHealth(), _o8620 and _o8620.index)
                _o8612 = _o8623
                if _o8626 then
                  BrickBronzeLibrary:SubmitChoice(_o8615, "switch " .. _o8626)
                end
              elseif _o8619.requestType == "move" and _o8624 and _o8625 and _o8620 and _o8621 then
                local _o8627 = BrickBronzeLibrary:ChooseAttack(BrickBronzeLibrary:GetUsableMoves(_o8619, _o8611[_o8620.index]), _o8620, _o8621, {UseTypes = true, UseStab = true, UseAccuracy = true, AvoidStatus = true, ConservePP = false})
                _o8612 = _o8623
                task.wait(_o8599["Grinding_Action_Delay"]:GetValue())
                BrickBronzeLibrary:SubmitChoice(_o8615, "move " .. (_o8627 and _o8627.Index or 1))
              end
            end
            local _o8628 = string.format("Battling %s Lv%s\nBattles: %d", tostring(_o8622 and _o8622.Species or "?"), tostring(_o8622 and _o8622.Level or "?"), _o8608)
            if _o8628 ~= _o8613 then
              _o8613 = _o8628
              _o8600:UpdateBody(_o8628)
            end
            task.wait()
            _o8614 = true
            break
          end
          if _o8609 ~= _o8608 then
            _o8609 = _o8608
            _o8603 = BrickBronzeLibrary:GetPartyLevels()
            local _o8629, _o8630 = 0, _o8599["Target_Level"]:GetValue()
            local _o8631 = BrickBronzeLibrary:ChooseTrainee(_o8603, _o8630, _o8599["Rotate_Party"].State and _o8599["Rotation"]:GetSelected() or nil)
            if not _o8631 then
              Utility:Notify(false, string.format("%s reached level %d, grinding stopped.", _o8599["Rotate_Party"].State and "Your party" or "Your lead", _o8630))
              _o8599["Enable_Pokemon_Grinding"]:UpdateState(false, true)
              return
            end
            if _o8631 ~= 1 and BrickBronzeLibrary:SetPartyLead(_o8631) then
              _o8603 = BrickBronzeLibrary:GetPartyLevels()
            end
            for _o8632, _o8633 in pairs(_o8603) do
              _o8629 = _o8629 + _o8633
            end
            for _o8634, _o8635 in pairs(_o8602) do
              _o8629 = _o8629 - _o8635
            end
            _o8601:UpdateName(string.format("Lead Lv%d / %d", _o8603[1] or 0, _o8630))
            _o8601:SetProgress(math.clamp((_o8603[1] or 0) / math.max(_o8630, 1) * 100, 0, 100))
            _o8600:UpdateBody(string.format("Battles: %d\nLevels gained: %d\nArea: %s", _o8608, math.max(_o8629, 0), tostring(BrickBronzeLibrary:GetCurrentChunkId() or "?")))
            if _o8599["Heal_Between_Battles"].State and BrickBronzeLibrary:GetLowestHealthPercent() < _o8599["Heal_Below_Percent"]:GetValue() then
              BrickBronzeLibrary:HealParty()
            end
          end
          if not _o8578.MasterControl.WalkEnabled or BrickBronzeLibrary:IsChatOpen() then
            task.wait(0.29999999999999999)
            _o8614 = true
            break
          end
          if _o8599["Enable_Wild_Repel"].State then
            _o8600:UpdateBody("Paused, Wild Repel blocks encounters.")
            task.wait(0.5)
            _o8614 = true
            break
          end
          local _o8636 = BrickBronzeLibrary:GetCurrentChunkId()
          if _o8606 ~= _o8636 then
            _o8606 = _o8636
            _o8604 = BrickBronzeLibrary:GetEncounterParts("Grass")
            _o8605 = {}
            _o8607 = nil
          end
          local _o8637, _o8638, _o8639 = Utility:GetHumanoidRootPart(), Utility:GetHumanoid(), _o8599["Travel_Method"]:GetSelected()
          if not _o8637 or not _o8638 then
            task.wait(0.5)
            _o8614 = true
            break
          end
          if _o8639 ~= "Stay Here" and BrickBronzeLibrary:IsIndoors() then
            _o8600:UpdateBody("Leave the building first, or set Travel Method to Stay Here.")
            task.wait(1)
            _o8614 = true
            break
          end
          if _o8639 ~= "Stay Here" then
            if not _o8607 or not _o8607.Parent then
              _o8607 = BrickBronzeLibrary:GetNearestPart(_o8604, _o8637.Position, _o8605)
            end
            if not _o8607 then
              _o8600:UpdateBody(#_o8604 == 0 and "No grass in this area. Move to a route." or "No grass here has encounters. Move to another route.")
              task.wait(1)
              _o8614 = true
              break
            end
            if (_o8637.Position - _o8607.Position).Magnitude > 15 then
              if _o8639 == "Teleport" then
                _o8637.CFrame = CFrame.new(BrickBronzeLibrary:GetStandPoint(_o8607))
              else
                local _o8640 = os.clock() + _o8599["Walk_Timeout"]:GetValue()
                _o8638:MoveTo(BrickBronzeLibrary:GetStandPoint(_o8607))
                repeat
                  task.wait(0.20000000000000001)
                until (_o8637.Position - _o8607.Position).Magnitude <= 15 or os.clock() > _o8640 or not _o8599["Enable_Pokemon_Grinding"].State
                if (_o8637.Position - _o8607.Position).Magnitude > 15 then
                  _o8605[_o8607] = true
                  _o8607 = nil
                  _o8614 = true
                  break
                end
              end
              task.wait(1)
            end
          end
          local _o8641 = BrickBronzeLibrary:GetEncounter("Grass")
          if not _o8641 then
            if _o8607 then
              for _o8642, _o8643 in ipairs(BrickBronzeLibrary:GetPartsNear(_o8604, _o8607.Position, 40)) do
                _o8605[_o8643] = true
              end
              _o8607 = nil
            else
              _o8600:UpdateBody("No wild encounters where you're standing.")
            end
            task.wait(0.5)
            _o8614 = true
            break
          end
          if _o8599["Encounter_Method"]:IsSelected("Instant") then
            BrickBronzeLibrary:StartWildBattle(_o8641, nil, false)
            local _o8644 = os.clock() + 3
            repeat
              task.wait(0.10000000000000001)
            until BrickBronzeLibrary:GetCurrentBattle() or os.clock() > _o8644
          else
            local _o8645 = BrickBronzeLibrary:GetPartsNear(_o8604, (_o8607 or _o8637).Position, 25)
            local _o8646 = #_o8645 > 0 and _o8645[math.random(#_o8645)]
            if _o8646 then
              _o8638:MoveTo(BrickBronzeLibrary:GetStandPoint(_o8646))
              _o8638.MoveToFinished:Wait()
            end
          end
          task.wait(_o8599["Grinding_Encounter_Delay"]:GetValue())
          _o8614 = true
        until true
        if not _o8614 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8576]:CheckBox({Name = "Skip Animations", Default = true, Callback = function(_o8647)
  end}, "WriteHere")
  Sections[_o8576]:Slider({Name = "Encounter Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 5, Default = 0, Callback = function(_o8648)
  end}, "Grinding_Encounter_Delay")
  Sections[_o8576]:Slider({Name = "Action Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 3, Default = 0, Callback = function(_o8649)
  end}, "Grinding_Action_Delay")
  Sections[_o8576]:Slider({Name = "Walk Timeout", DisplayMethod = "Round", Minimum = 5, Maximum = 60, Default = 20, Callback = function(_o8650)
  end}, "WriteHere")
  Sections[_o8576]:Dropdown({Name = "Encounter Method", Search = false, Multi = false, Required = true, Options = {"Instant", "Walk In Grass"}, Default = 1, Callback = function(_o8651)
  end}, "WriteHere")
  Sections[_o8576]:Dropdown({Name = "Travel Method", Search = false, Multi = false, Required = true, Options = {"Teleport", "Walk", "Stay Here"}, Default = 1, Callback = function(_o8652)
  end}, "WriteHere")
  Sections[_o8576]:Divider()
  Sections[_o8576]:CheckBox({Name = "Advance Dialogue", Default = true, Callback = function(_o8653)
  end}, "WriteHere")
  Sections[_o8576]:CheckBox({Name = "Allow Evolution", Default = true, Callback = function(_o8654)
  end}, "WriteHere")
  Sections[_o8576]:Dropdown({Name = "New Moves", Search = false, Multi = false, Required = true, Options = {"Skip", "Ask Me"}, Default = 1, Callback = function(_o8655)
  end}, "WriteHere")
  Sections[_o8576]:Divider()
  Sections[_o8576]:CheckBox({Name = "Rotate Party", Default = true, Callback = function(_o8656)
  end}, "WriteHere")
  Sections[_o8576]:Slider({Name = "Target Level", DisplayMethod = "Round", Minimum = 2, Maximum = 100, Default = 50, Callback = function(_o8657)
  end}, "WriteHere")
  Sections[_o8576]:Dropdown({Name = "Rotation", Search = false, Multi = false, Required = true, Options = {"Current Level", "Lowest Level", "Random"}, Default = 1, Callback = function(_o8658)
  end}, "WriteHere")
  Sections[_o8576]:Divider()
  Sections[_o8576]:CheckBox({Name = "Heal Between Battles", Default = true, Callback = function(_o8659)
  end}, "WriteHere")
  Sections[_o8576]:Slider({Name = "Heal Below Percent", DisplayMethod = "Round", Minimum = 5, Maximum = 100, Default = 50, Callback = function(_o8660)
  end}, "WriteHere")
  Sections[_o8576]:Divider()
  Sections[_o8576]:Paragraph({Header = "Grinding Status", Body = "Finds the nearest grass in your area and battles for exp."}, "Grinding_Status")
  Sections[_o8576]:ProgressBar({Name = "Idle", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Grinding_Progress")
end
_o8148["Games/Pokemon Brick Bronze/Features/Pokemon Spawner.lua"] = function(...)
  local _o8661 = "Pokemon Spawner"
  Sections[_o8661]:Button({Name = "Spawn Pokemon", KeybindEnabled = true, Callback = function()
    if Maid.PokemonSpawn and coroutine.status(Maid.PokemonSpawn) ~= "dead" then
      Utility:Notify(false, "Still spawning, wait for it to finish.")
      return
    end
    Maid.PokemonSpawn = task.spawn(function()
      local _o8662 = NonomyLibrary:ReturnFeatures()
      local _o8663, _o8664, _o8665, _o8666 = BrickBronzeLibrary:BuildSpawnSpec({Name = _o8662["Pokemon_Name"]:GetInput(), Forme = _o8662["Pokemon_Forme"]:GetInput(), Item = _o8662["Held_Item"]:GetInput(), Nickname = _o8662["Nickname"]:GetInput(), Ivs = _o8662["Spawn_IVs"]:GetInput(), Evs = _o8662["Spawn_EVs"]:GetInput(), Moves = _o8662["Spawn_Moves"]:GetInput(), Level = _o8662["Spawn_Level"]:GetValue(), Nature = table.find(BrickBronzeLibrary.NatureNames, _o8662["Spawn_Nature"]:GetSelected()) or 1, Happiness = _o8662["Happiness"]:GetValue(), Shiny = _o8662["Spawn_Shiny"].State, HiddenAbility = _o8662["Hidden_Ability"].State, Egg = _o8662["Spawn_As_Egg"].State, Untradable = _o8662["Untradable"].State, Pokerus = _o8662["Pokerus"].State}), _o8662["Spawn_Copies"]:GetValue(), _o8662["Spawn_Endpoint"]:GetSelected(), 0
      for _o8667 = 1, _o8664 do
        local _o8668, _o8669 = BrickBronzeLibrary:SpawnPokemon(_o8663, _o8665)
        if not _o8668 then
          Utility:Notify(false, string.format("Spawned %d/%d, then the server refused: %s", _o8666, _o8664, tostring(_o8669)))
          return
        end
        _o8666 = _o8666 + 1
        task.wait(0.25)
      end
      Utility:Notify(false, string.format("Spawned %s x%d. Check your party or last PC box.", _o8663.name, _o8666))
    end)
  end})
  Sections[_o8661]:Slider({Name = "Copies", DisplayMethod = "Round", Minimum = 1, Maximum = 50, Default = 1, Callback = function(_o8670)
  end}, "Spawn_Copies")
  Sections[_o8661]:Dropdown({Name = "Spawn Endpoint", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.SpawnEndpoints, Default = 1, Callback = function(_o8671)
  end}, "WriteHere")
  Sections[_o8661]:Divider()
  Sections[_o8661]:Slider({Name = "Level", DisplayMethod = "Round", Minimum = 1, Maximum = 100, Default = 100, Callback = function(_o8672)
  end}, "Spawn_Level")
  Sections[_o8661]:Dropdown({Name = "Nature", Search = true, Multi = false, Required = true, Options = BrickBronzeLibrary.NatureNames, Default = 8, Callback = function(_o8673)
  end}, "Spawn_Nature")
  Sections[_o8661]:Input({Name = "Pokemon Name", Default = "Eelektross", Placeholder = "Eelektross", AcceptedCharacters = "All", Callback = function(_o8674)
  end}, "WriteHere")
  Sections[_o8661]:Input({Name = "Forme", Default = "", Placeholder = "Alola", AcceptedCharacters = "All", Callback = function(_o8675)
  end}, "Pokemon_Forme")
  Sections[_o8661]:Input({Name = "Nickname", Default = "", Placeholder = "Sparky", AcceptedCharacters = "All", Callback = function(_o8676)
  end}, "WriteHere")
  Sections[_o8661]:Input({Name = "Held Item", Default = "", Placeholder = "Leftovers", AcceptedCharacters = "All", Callback = function(_o8677)
  end}, "WriteHere")
  Sections[_o8661]:Divider()
  Sections[_o8661]:CheckBox({Name = "Shiny", Default = true, Callback = function(_o8678)
  end}, "Spawn_Shiny")
  Sections[_o8661]:CheckBox({Name = "Hidden Ability", Default = false, Callback = function(_o8679)
  end}, "WriteHere")
  Sections[_o8661]:CheckBox({Name = "Spawn As Egg", Default = false, Callback = function(_o8680)
  end}, "WriteHere")
  Sections[_o8661]:CheckBox({Name = "Untradable", Default = false, Callback = function(_o8681)
  end}, "WriteHere")
  Sections[_o8661]:CheckBox({Name = "Pokerus", Default = false, Callback = function(_o8682)
  end}, "WriteHere")
  Sections[_o8661]:Slider({Name = "Happiness", DisplayMethod = "Round", Minimum = 0, Maximum = 255, Default = 255, Callback = function(_o8683)
  end}, "WriteHere")
  Sections[_o8661]:Divider()
  Sections[_o8661]:Input({Name = "IVs", Default = "31,31,31,31,31,31", Placeholder = "31, 31, 31, 31, 31, 31", AcceptedCharacters = "All", Callback = function(_o8684)
  end}, "Spawn_IVs")
  Sections[_o8661]:Input({Name = "EVs", Default = "252,252,252,252,252,252", Placeholder = "252, 0, 0, 252, 4, 0", AcceptedCharacters = "All", Callback = function(_o8685)
  end}, "Spawn_EVs")
  Sections[_o8661]:Divider()
  Sections[_o8661]:Input({Name = "Moves", Default = "Thunderbolt, Volt Switch, Flamethrower, Crunch", Placeholder = "Thunderbolt, Volt Switch, Flamethrower, Crunch", AcceptedCharacters = "All", Callback = function(_o8686)
  end}, "Spawn_Moves")
end
_o8148["Games/Pokemon Brick Bronze/Features/Raid Battles.lua"] = function(...)
  local _o8687 = "Raid Battles"
  Sections[_o8687]:Toggle({Name = "Enable Auto Raids", KeybindEnabled = true, Default = false, Callback = function(_o8688)
    if not _o8688 then
      Utility:KillMaidInstance("AutoRaids")
      Utility:KillMaidInstance("RaidBattleEvent")
      return
    end
    if not BrickBronzeLibrary:GetModules() or BrickBronzeLibrary:SupportsEndpoint("createRaid") == false then
      Utility:Notify(false, BrickBronzeLibrary:GetModules() and "This copy has no raids." or "Game modules aren't loaded yet. Walk around once and retry.")
      NonomyLibrary:ReturnFeatures()["Enable_Auto_Raids"]:UpdateState(false, true)
      return
    end
    Maid.AutoRaids = task.spawn(function()
      local _o8689 = NonomyLibrary:ReturnFeatures()
      local _o8690, _o8691, _o8692 = _o8689["Raid_Battle_Status"], _o8689["Raid_Stats"], {Fought = 0, Won = 0, Lost = 0, Failed = 0, Captured = 0, Rerolls = 0}
      while _o8689["Enable_Auto_Raids"].State do
        local _o8693 = false
        repeat
          if _o8689["Heal_Before_Raid"].State then
            _o8690:UpdateBody("Healing your party...")
            BrickBronzeLibrary:HealParty()
          end
          if _o8689["Save_Before_Raid"].State and not BrickBronzeLibrary:SaveGame() then
            _o8690:UpdateBody("Save failed, retrying in 5 seconds.")
            task.wait(5)
            _o8693 = true
            break
          end
          local _o8694, _o8695, _o8696, _o8697, _o8698 = {MinStars = _o8689["Minimum_Stars"]:GetValue(), RareOnly = _o8689["Rare_Raids_Only"].State, ShinyOnly = _o8689["Shiny_Bosses_Only"].State, Bosses = BrickBronzeLibrary:ParseTargets(_o8689["Wanted_Bosses"]:GetInput()), Rewards = BrickBronzeLibrary:ParseTargets(_o8689["Wanted_Rewards"]:GetInput())}, _o8689["Reroll_Unwanted_Raids"].State, 0
          while _o8689["Enable_Auto_Raids"].State do
            local _o8699, _o8700 = BrickBronzeLibrary:CreateRaid()
            if not _o8699 or type(_o8700) ~= "table" then
              _o8698 = "The den refused: " .. tostring(_o8700 or "no response")
              break
            end
            local _o8701 = BrickBronzeLibrary:ParseRaid(_o8700)
            if not _o8695 or BrickBronzeLibrary:RaidMatches(_o8701, _o8694) then
              _o8697 = _o8701
              break
            end
            _o8696 = _o8696 + 1
            _o8692.Rerolls = _o8692.Rerolls + 1
            BrickBronzeLibrary:QuitRaid()
            _o8690:UpdateBody(string.format("Reroll %d/%d, skipped:\n%s", _o8696, _o8689["Max_Rerolls"]:GetValue(), BrickBronzeLibrary:FormatRaidInfo(_o8701)))
            _o8691:UpdateBody(BrickBronzeLibrary:FormatRaidStats(_o8692))
            if _o8696 >= _o8689["Max_Rerolls"]:GetValue() then
              _o8698 = string.format("No wanted raid in %d rerolls, trying again.", _o8696)
              break
            end
            task.wait(_o8689["Reroll_Delay"]:GetValue())
          end
          if not _o8697 then
            _o8690:UpdateBody(_o8698 or "Stopped.")
            task.wait(math.max(_o8689["Raid_Delay"]:GetValue(), 3))
            _o8693 = true
            break
          end
          local _o8702, _o8703 = BrickBronzeLibrary:GetParty(), _o8689["Fighter"]:IsSelected("Best Matchup") and BrickBronzeLibrary:GetPartySummaries() or {}
          local _o8704, _o8705 = BrickBronzeLibrary:ChooseRaidFighter(_o8702, _o8703, _o8697.Types, _o8689["Fighter"]:GetSelected())
          if not _o8704 and #_o8702 == 0 then
            _o8705 = BrickBronzeLibrary:GetLeadMonsterName()
          elseif not _o8704 then
            BrickBronzeLibrary:QuitRaid()
            Utility:Notify(false, "No healthy Pokemon left to fight raids with.")
            _o8689["Enable_Auto_Raids"]:UpdateState(false, true)
            return
          end
          local _o8706, _o8707 = BrickBronzeLibrary:FormatRaidInfo(_o8697) .. "\nFighter: " .. _o8705, BrickBronzeLibrary:BuildDmaxRaidParams()
          _o8707.raidMonster = _o8705
          _o8692.Fought = _o8692.Fought + 1
          local _o8708, _o8709 = BrickBronzeLibrary:Get("BattleFunction", "new", _o8707)
          local _o8710 = _o8708 and type(_o8709) == "table" and _o8709.battleId
          if not _o8710 then
            _o8692.Failed = _o8692.Failed + 1
            _o8690:UpdateBody(_o8706 .. "\nRaid failed to start.")
            _o8691:UpdateBody(BrickBronzeLibrary:FormatRaidStats(_o8692))
            BrickBronzeLibrary:QuitRaid()
            task.wait(math.max(_o8689["Raid_Delay"]:GetValue(), 3))
            _o8693 = true
            break
          end
          local _o8711, _o8712, _o8713 = _o8689["Capture_Boss"].State, _o8689["Capture_Attempts"]:GetValue(), BrickBronzeLibrary.BallIds[_o8689["Capture_Ball"]:GetSelected()]
          local _o8714, _o8715, _o8716, _o8717, _o8718, _o8719, _o8720, _o8721, _o8722, _o8723 = _o8711 and BrickBronzeLibrary:GetBallCounts() or {}, BrickBronzeLibrary:GetBattleEventHandler(), {}, nil, 0, 0, 0, false
          local _o8724 = "Fighting " .. _o8697.Species .. "..."
          BrickBronzeLibrary:BindBattleEvent(function(_o8725, _o8726, _o8727, _o8728, _o8729)
            if type(_o8715) == "function" then
              pcall(_o8715, _o8725, _o8726, _o8727, _o8728, _o8729)
            end
            if _o8725 ~= _o8710 or _o8717 then
              return
            end
            local _o8730, _o8731 = pcall(BrickBronzeLibrary.ReadRaidEvent, BrickBronzeLibrary, _o8726, _o8727, _o8729, _o8716, _o8697.Types)
            if not _o8730 then
              warn("[Nonomy] Raid handler error: " .. tostring(_o8731))
              _o8717 = "Errored"
              return
            end
            if not _o8731 then
              return
            end
            local _o8732 = _o8731.RequestId or _o8718 + 1
            _o8718 = _o8731.RequestId or _o8718
            if _o8731.BossDown then
              _o8722 = _o8722 or os.clock()
              _o8724 = _o8697.Species .. " is down."
            elseif _o8731.Move then
              _o8719 = _o8719 + 1
              _o8724 = string.format("Fighting %s, move %d (turn %d)", _o8697.Species, _o8731.Move, _o8732)
              BrickBronzeLibrary:Post("BattleEvent", _o8710, "choose", "p1", {"move " .. _o8731.Move}, _o8732)
            elseif _o8731.RaidChoice then
              local _o8733 = _o8711 and _o8720 < _o8712 and BrickBronzeLibrary:PickBall(_o8714, _o8713)
              _o8721 = true
              _o8723 = nil
              if _o8733 then
                _o8720 = _o8720 + 1
                _o8714[_o8733] = (_o8714[_o8733] or 1) - 1
                _o8723 = os.clock()
                _o8724 = string.format("Throwing %s (%d/%d)...", _o8733, _o8720, _o8712)
                BrickBronzeLibrary:Post("BattleEvent", _o8710, "choose", "p1", "useitem " .. _o8733, _o8732)
              else
                _o8717 = "Won"
                BrickBronzeLibrary:Post("BattleEvent", _o8710, "choose", "p1", "Finish", _o8732)
              end
            elseif _o8731.Outcome == "Won" then
              _o8717 = "Won"
              BrickBronzeLibrary:Post("BattleEvent", _o8710, "choose", "p1", "Finish", _o8732)
            else
              _o8717 = _o8731.Outcome
            end
          end)
          Maid.RaidBattleEvent = function()
            BrickBronzeLibrary:BindBattleEvent(_o8715)
            BrickBronzeLibrary:Post("BattleEvent", _o8710, "destroy")
          end
          BrickBronzeLibrary:Post("BattleEvent", _o8710, "join", 1, Utility:GetPlayer().Name)
          local _o8734 = os.clock() + _o8689["Raid_Timeout"]:GetValue()
          while not _o8717 and os.clock() < _o8734 do
            if _o8722 and not _o8721 and os.clock() - _o8722 > 2 then
              _o8717 = "Won"
              BrickBronzeLibrary:Post("BattleEvent", _o8710, "choose", "p1", "Finish", _o8718 + 1)
            elseif _o8723 and os.clock() - _o8723 > 4 then
              _o8717 = "Captured"
            end
            _o8690:UpdateBody(_o8706 .. "\n" .. _o8724)
            task.wait(0.20000000000000001)
          end
          task.wait(_o8717 == "Won" and 1 or 0.20000000000000001)
          Utility:KillMaidInstance("RaidBattleEvent")
          pcall(function()
            if typeof(_o8709.scene) == "Instance" and _o8709.scene:IsA("ScreenGui") then
              _o8709.scene.Enabled = false
            end
          end)
          BrickBronzeLibrary:RestoreControls()
          if _o8689["Heal_After_Raid"].State then
            BrickBronzeLibrary:HealParty()
          end
          local _o8735 = {Won = string.format("Won after %d move(s)%s, check your bag.", _o8719, _o8720 > 0 and string.format(", %d ball(s) missed", _o8720) or ""), Captured = string.format("Won after %d move(s) and threw %d ball(s), check your party or PC.", _o8719, _o8720), Lost = string.format("Lost to %s after %d move(s).", _o8697.Species, _o8719), Errored = "The raid handler errored, check the console."}
          if _o8717 == "Won" or _o8717 == "Captured" then
            _o8692.Won = _o8692.Won + 1
            _o8692.Captured = _o8692.Captured + (_o8717 == "Captured" and 1 or 0)
          elseif _o8717 == "Lost" then
            _o8692.Lost = _o8692.Lost + 1
          else
            _o8692.Failed = _o8692.Failed + 1
          end
          _o8690:UpdateBody(_o8706 .. "\n" .. (_o8735[_o8717] or string.format("Timed out after %d move(s).", _o8719)))
          _o8691:UpdateBody(BrickBronzeLibrary:FormatRaidStats(_o8692))
          local _o8736 = _o8689["Send_Raid_Webhooks"].State and Webhook:ValidateInput(_o8689["Encounter_Webhook_URL"]:GetInput())
          if _o8736 then
            task.spawn(Webhook.SendDiscordWebhook, Webhook, _o8736, BrickBronzeLibrary:BuildRaidPayload(_o8697, _o8717 or "Timed Out", _o8692, {Mode = _o8689["Webhook_Ping_Mode"]:GetSelected() == "Specific User ID" and "UserId" or _o8689["Webhook_Ping_Mode"]:GetSelected(), UserId = _o8689["Discord_User_ID_To_Ping"]:GetInput()}))
          end
          if _o8717 == "Lost" and _o8689["Stop_On_Loss"].State then
            Utility:Notify(false, string.format("Lost a raid to %s, auto raids stopped.", _o8697.Species))
            _o8689["Enable_Auto_Raids"]:UpdateState(false, true)
            return
          end
          if _o8689["Stop_After_Count"].State and _o8692.Fought >= _o8689["Raid_Count"]:GetValue() then
            Utility:Notify(false, string.format("Finished %d raid(s).", _o8692.Fought))
            _o8689["Enable_Auto_Raids"]:UpdateState(false, true)
            return
          end
          task.wait(_o8689["Raid_Delay"]:GetValue())
          _o8693 = true
        until true
        if not _o8693 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8687]:CheckBox({Name = "Stop After Count", Default = false, Callback = function(_o8737)
  end}, "WriteHere")
  Sections[_o8687]:CheckBox({Name = "Stop On Loss", Default = true, Callback = function(_o8738)
  end}, "WriteHere")
  Sections[_o8687]:Slider({Name = "Raid Count", DisplayMethod = "Round", Minimum = 1, Maximum = 100, Default = 10, Callback = function(_o8739)
  end}, "WriteHere")
  Sections[_o8687]:Slider({Name = "Raid Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 30, Default = 2, Callback = function(_o8740)
  end}, "WriteHere")
  Sections[_o8687]:Slider({Name = "Raid Timeout", DisplayMethod = "Round", Minimum = 15, Maximum = 180, Default = 60, Callback = function(_o8741)
  end}, "WriteHere")
  Sections[_o8687]:Dropdown({Name = "Fighter", Search = false, Multi = false, Required = true, Options = {"Best Matchup", "Highest Level", "Lead"}, Default = 1, Callback = function(_o8742)
  end}, "WriteHere")
  Sections[_o8687]:Divider()
  Sections[_o8687]:CheckBox({Name = "Reroll Unwanted Raids", Default = false, Callback = function(_o8743)
  end}, "WriteHere")
  Sections[_o8687]:CheckBox({Name = "Rare Raids Only", Default = false, Callback = function(_o8744)
  end}, "WriteHere")
  Sections[_o8687]:CheckBox({Name = "Shiny Bosses Only", Default = false, Callback = function(_o8745)
  end}, "WriteHere")
  Sections[_o8687]:Slider({Name = "Minimum Stars", DisplayMethod = "Round", Minimum = 1, Maximum = 5, Default = 1, Callback = function(_o8746)
  end}, "WriteHere")
  Sections[_o8687]:Slider({Name = "Max Rerolls", DisplayMethod = "Round", Minimum = 1, Maximum = 500, Default = 50, Callback = function(_o8747)
  end}, "WriteHere")
  Sections[_o8687]:Slider({Name = "Reroll Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o8748)
  end}, "WriteHere")
  Sections[_o8687]:Input({Name = "Wanted Bosses", Default = "", Placeholder = "Charizard, Gengar", AcceptedCharacters = "All", Callback = function(_o8749)
  end}, "WriteHere")
  Sections[_o8687]:Input({Name = "Wanted Rewards", Default = "", Placeholder = "Ability Patch, Exp. Candy L", AcceptedCharacters = "All", Callback = function(_o8750)
  end}, "WriteHere")
  Sections[_o8687]:Divider()
  Sections[_o8687]:CheckBox({Name = "Capture Boss", Default = false, Callback = function(_o8751)
  end}, "WriteHere")
  Sections[_o8687]:Slider({Name = "Capture Attempts", DisplayMethod = "Round", Minimum = 1, Maximum = 10, Default = 3, Callback = function(_o8752)
  end}, "WriteHere")
  Sections[_o8687]:Dropdown({Name = "Capture Ball", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.BallNames, Default = 3, Callback = function(_o8753)
  end}, "WriteHere")
  Sections[_o8687]:Divider()
  Sections[_o8687]:CheckBox({Name = "Heal Before Raid", Default = true, Callback = function(_o8754)
  end}, "WriteHere")
  Sections[_o8687]:CheckBox({Name = "Heal After Raid", Default = false, Callback = function(_o8755)
  end}, "WriteHere")
  Sections[_o8687]:CheckBox({Name = "Save Before Raid", Default = true, Callback = function(_o8756)
  end}, "WriteHere")
  Sections[_o8687]:CheckBox({Name = "Send Raid Webhooks", PreferenceGroup = "Webhooks", Default = false, Callback = function(_o8757)
  end}, "WriteHere"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Send_Raid_Webhooks"))
  Sections[_o8687]:Divider()
  Sections[_o8687]:Paragraph({Header = "Raid Status", Body = "Fights raids over the network, no battle scene. Webhooks use the Encounter Webhook URL."}, "Raid_Battle_Status")
  Sections[_o8687]:Paragraph({Header = "Raid Stats", Body = BrickBronzeLibrary:FormatRaidStats({Fought = 0, Won = 0, Lost = 0, Failed = 0, Captured = 0, Rerolls = 0})}, "Raid_Stats")
end
_o8148["Games/Pokemon Brick Bronze/Features/Raid Dens.lua"] = function(...)
  local _o8758 = "Raid Dens"
  Sections[_o8758]:Toggle({Name = "Enable Den Highlights", KeybindEnabled = true, Default = false, Callback = function(_o8759)
    if not _o8759 then
      Utility:KillMaidInstance("DenHighlights")
      Utility:KillMaidInstance("DenHighlightFolder")
      return
    end
    local _o8760 = Instance.new("Folder")
    _o8760.Name = "NonomyDenHighlights"
    _o8760.Parent = Services.CoreGui
    Maid.DenHighlightFolder = _o8760
    Maid.DenHighlights = task.spawn(function()
      local _o8761 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Den_Highlights"].State do
        local _o8762 = NonomyLibrary:ReturnFeatures()["Den_Highlight_Color"]:GetColor()
        for _o8763, _o8764 in ipairs(BrickBronzeLibrary:FindRaidDens()) do
          if not _o8761[_o8764] or not _o8761[_o8764].Parent then
            _o8761[_o8764] = BrickBronzeLibrary:CreateDenHighlight(_o8764, _o8760)
          end
          _o8761[_o8764].FillColor = _o8762
          _o8761[_o8764].OutlineColor = _o8762
        end
        for _o8765, _o8766 in pairs(_o8761) do
          if not _o8765.Parent then
            _o8766:Destroy()
            _o8761[_o8765] = nil
          end
        end
        task.wait(2)
      end
    end)
  end}, "WriteHere")
  Sections[_o8758]:ColorPicker({Name = "Den Highlight Color", Default = Color3.fromRGB(255, 0, 116), Callback = function(_o8767)
  end}, "WriteHere")
  Sections[_o8758]:Divider()
  Sections[_o8758]:Button({Name = "Scan For Dens", Callback = function()
    local _o8768, _o8769 = Utility:GetHumanoidRootPart(), BrickBronzeLibrary:FindRaidDens()
    local _o8770, _o8771 = BrickBronzeLibrary:GetNearestDen(_o8769, _o8768 and _o8768.Position or Vector3.zero)
    NonomyLibrary:ReturnFeatures()["Den_Status"]:UpdateBody(string.format("Area: %s\nDens loaded: %d\nNearest: %s\nYour den tier: %d", tostring(BrickBronzeLibrary:GetCurrentChunkId() or "?"), #_o8769, #_o8769 > 0 and string.format("%d studs", _o8771) or "none", BrickBronzeLibrary:GetRaidTier()))
  end})
  Sections[_o8758]:Button({Name = "Open Nearest Den", KeybindEnabled = true, Callback = function()
    local _o8772 = Utility:GetHumanoidRootPart()
    local _o8773 = _o8772 and BrickBronzeLibrary:GetNearestDen(BrickBronzeLibrary:FindRaidDens(), _o8772.Position)
    if not _o8773 then
      Utility:Notify(false, "No raid den in this area. Load a route with dens first.")
      return
    end
    if NonomyLibrary:ReturnFeatures()["Teleport_To_Den"].State and not BrickBronzeLibrary:IsIndoors() then
      _o8772.CFrame = CFrame.new(BrickBronzeLibrary:GetStandPoint(_o8773.Den))
    end
    task.spawn(function()
      if not BrickBronzeLibrary:OpenDen(_o8773) then
        Utility:Notify(false, "The den is busy or the raid module isn't loaded.")
      end
    end)
  end})
  Sections[_o8758]:Button({Name = "Quit Current Raid", Callback = function()
    task.spawn(function()
      BrickBronzeLibrary:QuitRaid()
      BrickBronzeLibrary:RestoreControls()
      Utility:Notify(false, "Left the raid and restored your controls.")
    end)
  end})
  Sections[_o8758]:CheckBox({Name = "Teleport To Den", Default = true, Callback = function(_o8774)
  end}, "WriteHere")
  Sections[_o8758]:Divider()
  Sections[_o8758]:Paragraph({Header = "Den Status", Body = "Press Scan For Dens. Dens only exist on routes that have them."}, "Den_Status")
end
_o8148["Games/Pokemon Brick Bronze/Features/Raid Rewards.lua"] = function(...)
  local _o8775 = "Raid Rewards"
  Sections[_o8775]:Button({Name = "Claim Raid Rewards", KeybindEnabled = true, Callback = function()
    if Maid.RaidClaim and coroutine.status(Maid.RaidClaim) ~= "dead" then
      Utility:Notify(false, "A raid claim is already running.")
      return
    end
    local _o8776 = NonomyLibrary:ReturnFeatures()
    local _o8777, _o8778 = _o8776["Raid_Status"], tonumber(_o8776["Raid_Tier"]:GetSelected()) or 1
    if _o8776["Raid_Method"]:IsSelected("Legacy") then
      Maid.RaidClaim = task.spawn(function()
        local _o8779 = BrickBronzeLibrary:ClaimLegacyRaid(_o8778)
        _o8777:UpdateBody(string.format("Legacy tier %d: %s", _o8778, _o8779 and "claimed!" or "failed"))
      end)
      return
    end
    if not Maid.RaidTemplate then
      Utility:Notify(false, "Capture a den template first, then enter any raid den once.")
      return
    end
    Maid.RaidClaim = task.spawn(function()
      local _o8780, _o8781 = _o8776["Max_Roll_Attempts"]:GetValue(), nil
      for _o8782 = 1, _o8780 do
        local _o8783 = BrickBronzeLibrary:PreviewRaidDen("1")
        local _o8784 = _o8783 and _o8783.displayData
        if _o8784 then
          _o8777:UpdateBody(string.format("Rolling for tier %d\nAttempt %d/%d\nCurrent: tier %s %s", _o8778, _o8782, _o8780, tostring(_o8784.Tier), tostring(_o8784.pokemonName)))
          if _o8784.Tier == _o8778 then
            _o8781 = _o8783
            break
          end
        end
        task.wait()
      end
      if _o8781 then
        local _o8785 = BrickBronzeLibrary:ClaimRaidKey(Maid.RaidTemplate, _o8781.Key)
        _o8777:UpdateBody(string.format("Got tier %d %s!\nRewards: %s", _o8778, tostring(_o8781.displayData.pokemonName), BrickBronzeLibrary:FormatRewardList(_o8785)))
      else
        _o8777:UpdateBody(string.format("Tier %d didn't come up in %d rolls.", _o8778, _o8780))
      end
    end)
  end})
  Sections[_o8775]:Slider({Name = "Max Roll Attempts", DisplayMethod = "Round", Minimum = 10, Maximum = 1000, Default = 300, Callback = function(_o8786)
  end}, "WriteHere")
  Sections[_o8775]:Dropdown({Name = "Raid Method", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.RaidMethods, Default = 1, Callback = function(_o8787)
  end}, "WriteHere")
  Sections[_o8775]:Dropdown({Name = "Raid Tier", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.RaidTiers, Default = 1, Callback = function(_o8788)
  end}, "WriteHere")
  Sections[_o8775]:Paragraph({Header = "Raid Status", Body = "Legacy needs nothing. Den Roll needs a captured den template."}, "Raid_Status")
  Sections[_o8775]:Divider()
  Sections[_o8775]:Button({Name = "Capture Den Template", Callback = function()
    local _o8789 = BrickBronzeLibrary:GetModules()
    if not _o8789 then
      Utility:Notify(false, "Game modules aren't loaded yet. Walk around once and retry.")
      return
    end
    Utility:KillMaidInstance("DenTemplateWatch")
    Utility:KillMaidInstance("DenTemplateCapture")
    local _o8790 = _o8789.Network
    local _o8791, _o8792 = _o8790.get, nil
    local function _o8797(_o8793, _o8794, _o8795, _o8796, ...)
      if _o8794 == "BattleFunction" and _o8795 == "new" and type(_o8796) == "table" and _o8796.isRaid and _o8796.genEncounter then
        _o8792 = table.clone(_o8796)
      end
      return _o8791(_o8793, _o8794, _o8795, _o8796, ...)
    end
    _o8790.get = _o8797
    Maid.DenTemplateCapture = function()
      if _o8790.get == _o8797 then
        _o8790.get = _o8791
      end
    end
    NonomyLibrary:ReturnFeatures()["Raid_Status"]:UpdateBody("Listening for 2 minutes. Enter any raid den now.")
    Maid.DenTemplateWatch = task.spawn(function()
      local _o8798 = os.clock() + 120
      repeat
        task.wait(0.25)
      until _o8792 or os.clock() > _o8798
      Utility:KillMaidInstance("DenTemplateCapture")
      if _o8792 then
        Maid.RaidTemplate = _o8792
      end
      NonomyLibrary:ReturnFeatures()["Raid_Status"]:UpdateBody(_o8792 and "Den template captured, Den Roll is ready." or "Timed out, no raid den was entered.")
    end)
  end})
end
_o8148["Games/Pokemon Brick Bronze/Features/Repels.lua"] = function(...)
  local _o8799 = "Repels"
  Sections[_o8799]:Toggle({Name = "Enable Wild Repel", KeybindEnabled = true, Default = false, Callback = function(_o8800)
    if not _o8800 then
      Utility:KillMaidInstance("WildRepel")
      return
    end
    local _o8801 = BrickBronzeLibrary:GetBattleModule()
    if not _o8801 then
      Utility:Notify(false, "Game modules aren't loaded yet. Walk around once and retry.")
      NonomyLibrary:ReturnFeatures()["Enable_Wild_Repel"]:UpdateState(false, true)
      return
    end
    Utility:KillMaidInstance("WildRepel")
    local _o8802, _o8803 = _o8801.doWildBattle, function()
      return
    end
    _o8801.doWildBattle = _o8803
    Maid.WildRepel = function()
      if _o8801.doWildBattle == _o8803 then
        _o8801.doWildBattle = _o8802
      end
    end
  end}, "WriteHere")
  Sections[_o8799]:Toggle({Name = "Enable Trainer Repel", KeybindEnabled = true, Default = false, Callback = function(_o8804)
    if not _o8804 then
      Utility:KillMaidInstance("TrainerRepel")
      return
    end
    local _o8805, _o8806 = BrickBronzeLibrary:GetModules(), hookfunction or replaceclosure
    if not (_o8805 and type(_o8805.NPC.trainersCheck) == "function" and _o8806) then
      Utility:Notify(false, _o8806 and "Game modules aren't loaded yet. Walk around once and retry." or "Your executor doesn't support hookfunction.")
      NonomyLibrary:ReturnFeatures()["Enable_Trainer_Repel"]:UpdateState(false, true)
      return
    end
    Utility:KillMaidInstance("TrainerRepel")
    local _o8807, _o8808 = _o8805.NPC.trainersCheck, nil
    _o8808 = _o8806(_o8807, function(...)
      if NonomyLibrary:ReturnFeatures()["Enable_Trainer_Repel"].State then
        return
      end
      return _o8808(...)
    end)
    Maid.TrainerRepel = function()
      if restorefunction then
        pcall(restorefunction, _o8807)
      else
        pcall(_o8806, _o8807, _o8808)
      end
    end
  end}, "WriteHere")
end
_o8148["Games/Pokemon Brick Bronze/Features/RoPowers.lua"] = function(...)
  local _o8809 = "RoPowers"
  Sections[_o8809]:Toggle({Name = "Enable Auto RoPowers", KeybindEnabled = true, Default = false, Callback = function(_o8810)
    if not _o8810 then
      Utility:KillMaidInstance("AutoRoPowers")
      return
    end
    Maid.AutoRoPowers = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_RoPowers"].State do
        local _o8811, _o8812 = NonomyLibrary:ReturnFeatures(), {}
        for _o8813, _o8814 in ipairs(BrickBronzeLibrary.RoPowerNames) do
          if _o8811["RoPowers_To_Buy"]:IsSelected(_o8814) then
            local _o8815, _o8816 = BrickBronzeLibrary:BuyRoPower(_o8814, _o8811["Allow_Robux_Purchases"].State)
            table.insert(_o8812, _o8816)
          end
        end
        _o8811["RoPower_Status"]:UpdateBody(#_o8812 > 0 and table.concat(_o8812, "\n") or "Pick at least one RoPower.")
        task.wait(_o8811["RoPower_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8809]:CheckBox({Name = "Allow Robux Purchases", Default = false, Callback = function(_o8817)
  end}, "WriteHere")
  Sections[_o8809]:Slider({Name = "RoPower Interval", DisplayMethod = "Round", Minimum = 10, Maximum = 600, Default = 60, Callback = function(_o8818)
  end}, "WriteHere")
  Sections[_o8809]:Dropdown({Name = "RoPowers To Buy", Search = false, Multi = true, Required = false, Options = BrickBronzeLibrary.RoPowerNames, Default = {"Shiny", "Legendary"}, Callback = function(_o8819)
  end}, "WriteHere")
  Sections[_o8809]:Paragraph({Header = "RoPower Status", Body = "Buys with money where the game sells them for money, otherwise uses the old purchase."}, "RoPower_Status")
end
_o8148["Games/Pokemon Brick Bronze/Features/Shop Access.lua"] = function(...)
  local _o8820 = "Shop Access"
  Sections[_o8820]:Button({Name = "Open Shop", KeybindEnabled = true, Callback = function()
    local _o8821 = NonomyLibrary:ReturnFeatures()["Shop"]:GetSelected()
    task.spawn(function()
      if not BrickBronzeLibrary:OpenShop(_o8821) then
        Utility:Notify(false, "Couldn't open that shop here.")
      end
    end)
  end})
  Sections[_o8820]:Dropdown({Name = "Shop", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.ShopNames, Default = 1, Callback = function(_o8822)
  end}, "WriteHere")
  Sections[_o8820]:Divider()
  Sections[_o8820]:Button({Name = "Open PC", KeybindEnabled = true, Callback = function()
    task.spawn(function()
      if not BrickBronzeLibrary:OpenPC() then
        Utility:Notify(false, "Couldn't open the PC.")
      end
    end)
  end})
end
_o8148["Games/Pokemon Brick Bronze/Features/Spawner Mode.lua"] = function(...)
  local _o8823 = "Spawner Mode"
  Sections[_o8823]:Button({Name = "Spawn Item", KeybindEnabled = true, Callback = function()
    local _o8824 = NonomyLibrary:ReturnFeatures()
    local _o8825, _o8826 = _o8824["Spawn_Item_Name"]:GetInput(), _o8824["Item_Quantity"]:GetValue()
    if _o8825 == "" then
      Utility:Notify(false, "Type an item name first.")
      return
    end
    task.spawn(function()
      if not BrickBronzeLibrary:CanSpawnExtras() then
        Utility:Notify(false, "Item spawning needs a Spawner save or admin.")
        return
      end
      local _o8827, _o8828 = BrickBronzeLibrary:SpawnItem(_o8825, _o8826)
      Utility:Notify(false, _o8827 and tostring(_o8828 or string.format("Spawned %dx %s.", _o8826, _o8825)) or "Spawn refused: " .. tostring(_o8828))
    end)
  end})
  Sections[_o8823]:Slider({Name = "Item Quantity", DisplayMethod = "Round", Minimum = 1, Maximum = 999, Default = 99, Callback = function(_o8829)
  end}, "WriteHere")
  Sections[_o8823]:Input({Name = "Item Name", Default = "", Placeholder = "Rare Candy", AcceptedCharacters = "All", Callback = function(_o8830)
  end}, "Spawn_Item_Name")
  Sections[_o8823]:Divider()
  Sections[_o8823]:Button({Name = "Spawn Currency", KeybindEnabled = true, Callback = function()
    local _o8831 = NonomyLibrary:ReturnFeatures()
    local _o8832, _o8833 = _o8831["Currency"]:GetSelected(), tonumber(_o8831["Currency_Amount"]:GetInput())
    if not _o8833 or _o8833 <= 0 then
      Utility:Notify(false, "Enter an amount first.")
      return
    end
    task.spawn(function()
      if not BrickBronzeLibrary:CanSpawnExtras() then
        Utility:Notify(false, "Currency spawning needs a Spawner save or admin.")
        return
      end
      local _o8834, _o8835 = BrickBronzeLibrary:SpawnCurrency(_o8832, _o8833)
      Utility:Notify(false, _o8834 and tostring(_o8835 or string.format("Spawned %d %s.", _o8833, _o8832)) or "Spawn refused: " .. tostring(_o8835))
    end)
  end})
  Sections[_o8823]:Dropdown({Name = "Currency", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.SpawnCurrencies, Default = 1, Callback = function(_o8836)
  end}, "WriteHere")
  Sections[_o8823]:Input({Name = "Currency Amount", Default = "100000", Placeholder = "100000", AcceptedCharacters = "Numeric", Callback = function(_o8837)
  end}, "WriteHere")
end
_o8148["Games/Pokemon Brick Bronze/Features/Stat Viewer.lua"] = function(...)
  local _o8838 = "Stat Viewer"
  Sections[_o8838]:Button({Name = "Check Party Stats", KeybindEnabled = true, Callback = function()
    local _o8839 = NonomyLibrary:ReturnFeatures()
    local _o8840 = _o8839["Show_Hidden_Power"].State
    _o8839["Party_Stats"]:UpdateBody("Reading your party...")
    task.spawn(function()
      local _o8841, _o8842, _o8843 = BrickBronzeLibrary:GetParty(), BrickBronzeLibrary:GetPartySummaries(), {}
      for _o8844 = 1, _o8840 and #_o8841 or 0 do
        _o8843[_o8844] = BrickBronzeLibrary:GetHiddenPowerType(_o8844)
      end
      _o8839["Party_Stats"]:UpdateBody(BrickBronzeLibrary:FormatPartyStats(_o8841, _o8842, _o8843))
    end)
  end})
  Sections[_o8838]:CheckBox({Name = "Show Hidden Power", Default = true, Callback = function(_o8845)
  end}, "WriteHere")
  Sections[_o8838]:Paragraph({Header = "Party Stats", Body = "IVs and EVs are listed HP/Atk/Def/SpA/SpD/Spe."}, "Party_Stats")
end
_o8148["Games/Pokemon Brick Bronze/Features/Trainer Battles.lua"] = function(...)
  local _o8846 = "Trainer Battles"
  Sections[_o8846]:Toggle({Name = "Enable Trainer Battles", KeybindEnabled = true, Default = false, Callback = function(_o8847)
    if not _o8847 then
      Utility:KillMaidInstance("TrainerBattles")
      Utility:KillMaidInstance("TrainerBattleEvent")
      Utility:KillMaidInstance("TrainerBattlePrompts")
      return
    end
    local _o8848 = BrickBronzeLibrary:GetBattleModule()
    Utility:KillMaidInstance("TrainerBattlePrompts")
    if _o8848 then
      local _o8849 = _o8848.message
      local function _o8852(_o8850, _o8851, ...)
        if NonomyLibrary:ReturnFeatures()["Enable_Trainer_Battles"].State and BrickBronzeLibrary:IsSwitchPrompt(_o8851) then
          return false
        end
        return _o8849(_o8850, _o8851, ...)
      end
      _o8848.message = _o8852
      Maid.TrainerBattlePrompts = function()
        if _o8848.message == _o8852 then
          _o8848.message = _o8849
        end
      end
    end
    Maid.TrainerBattles = task.spawn(function()
      local _o8853 = NonomyLibrary:ReturnFeatures()
      local _o8854, _o8855 = _o8853["Trainer_Status"], BrickBronzeLibrary:GetModules()
      local _o8856, _o8857, _o8858, _o8859, _o8860, _o8861, _o8862 = _o8855 and tonumber(_o8855.PlayerData.money) or 0, 0, 0, 0, false
      local _o8863, _o8864, _o8865 = {}
      while _o8853["Enable_Trainer_Battles"].State do
        local _o8866 = false
        repeat
          _o8855 = BrickBronzeLibrary:GetModules()
          if not _o8855 then
            _o8854:UpdateBody("Waiting for the game to load.")
            task.wait(1)
            _o8866 = true
            break
          end
          local _o8867 = BrickBronzeLibrary:GetCurrentBattle()
          if BrickBronzeLibrary:IsChatAwaitingAdvance() then
            BrickBronzeLibrary:AdvanceChat()
          end
          if _o8867 and _o8867.battleId then
            local _o8868, _o8869, _o8870, _o8871 = _o8867.currentRequest or _o8867.lastRequest, BrickBronzeLibrary:GetActivePokemon(_o8867, "p1"), BrickBronzeLibrary:GetActivePokemon(_o8867, "p2"), tostring(_o8867.battleId) .. ":" .. tostring(BrickBronzeLibrary:GetRequestId(_o8867))
            if _o8865 ~= _o8867.battleId then
              _o8865 = _o8867.battleId
              _o8863 = BrickBronzeLibrary:GetPartySummaries()
            end
            if not _o8853["Enable_Auto_Battle"].State and type(_o8868) == "table" and _o8871 ~= _o8864 then
              local _o8872, _o8873 = pcall(BrickBronzeLibrary.IsBattleReady, BrickBronzeLibrary, _o8867)
              if _o8868.requestType == "switch" and _o8868.foeAboutToSendOut then
                _o8864 = _o8871
              elseif _o8868.requestType == "switch" and not _o8867.ended then
                local _o8874 = BrickBronzeLibrary:ChooseForcedSwitch(BrickBronzeLibrary:GetPartyHealth(), _o8869 and _o8869.index)
                _o8864 = _o8871
                if _o8874 then
                  BrickBronzeLibrary:SubmitChoice(_o8867, "switch " .. _o8874)
                end
              elseif _o8868.requestType == "move" and _o8872 and _o8873 and _o8869 and _o8870 then
                local _o8875 = BrickBronzeLibrary:ChooseAttack(BrickBronzeLibrary:GetUsableMoves(_o8868, _o8863[_o8869.index]), _o8869, _o8870, {UseTypes = true, UseStab = true, UseAccuracy = true, AvoidStatus = true, ConservePP = false})
                _o8864 = _o8871
                BrickBronzeLibrary:SubmitChoice(_o8867, "move " .. (_o8875 and _o8875.Index or 1))
              end
            end
            task.wait(0.20000000000000001)
            _o8866 = true
            break
          end
          if _o8860 then
            task.wait(0.20000000000000001)
            _o8866 = true
            break
          end
          if _o8861 ~= nil then
            local _o8876 = _o8861
            _o8861 = nil
            _o8857 = _o8857 + 1
            _o8858 = _o8858 + (_o8876 and 1 or 0)
            if not _o8876 and _o8853["Stop_After_Loss"].State then
              Utility:Notify(false, _o8862 and tostring(_o8862) or "Lost a trainer battle, trainer battles stopped.")
              _o8853["Enable_Trainer_Battles"]:UpdateState(false, true)
              return
            end
            task.wait(_o8853["Trainer_Battle_Delay"]:GetValue())
            _o8866 = true
            break
          end
          if not _o8855.MasterControl.WalkEnabled or BrickBronzeLibrary:IsChatOpen() then
            task.wait(0.29999999999999999)
            _o8866 = true
            break
          end
          local _o8877 = _o8853["Trainer_Area"]:GetSelected()
          local _o8878 = _o8877 == "Battle Frontier" or _o8877 == "Auto" and BrickBronzeLibrary:GetBadgeCount() >= 4
          if _o8878 and BrickBronzeLibrary:GetCurrentChunkId() ~= BrickBronzeLibrary.FrontierChunk then
            _o8854:UpdateBody("Loading the Battle Frontier.")
            local _o8879, _o8880, _o8881 = BrickBronzeLibrary:LoadChunk(BrickBronzeLibrary.FrontierChunk, true)
            if not _o8879 then
              Utility:Notify(false, _o8880)
              _o8853["Enable_Trainer_Battles"]:UpdateState(false, true)
              return
            end
            for _o8882 = 1, 40 do
              if BrickBronzeLibrary:ClearStaleChunk(BrickBronzeLibrary.FrontierChunk, _o8881) then
                break
              end
              task.wait(0.10000000000000001)
            end
            _o8866 = true
            break
          end
          local _o8883
          if _o8878 then
            _o8883 = {}
            for _o8884, _o8885 in ipairs(BrickBronzeLibrary.FrontierTrainers) do
              if _o8853["Frontier_Trainers"]:IsSelected(_o8885) then
                _o8883[_o8885] = true
              end
            end
          end
          local _o8886 = {}
          for _o8887, _o8888 in ipairs(BrickBronzeLibrary:GetTrainers(_o8883)) do
            local _o8889 = BrickBronzeLibrary:IsTrainerBeaten(_o8888.Num)
            if not _o8888.Trainer.WinEvent and (not _o8889 or _o8888.Trainer.RematchQuestion and _o8853["Rematch_Beaten_Trainers"].State) then
              table.insert(_o8886, _o8888)
            end
          end
          if #_o8886 == 0 then
            _o8854:UpdateBody(_o8878 and "No selected Frontier trainers here." or "No trainers left to battle in this area. Move to another route.")
            task.wait(2)
            _o8866 = true
            break
          end
          if _o8853["Heal_Before_Battles"].State and BrickBronzeLibrary:GetLowestHealthPercent() < 100 then
            BrickBronzeLibrary:HealParty()
          end
          _o8859 = _o8859 % #_o8886 + 1
          local _o8890 = _o8886[_o8859]
          _o8854:UpdateBody(string.format("Battling %s\nBattles: %d\nWins: %d\nMoney gained: %d", tostring(_o8890.Trainer.Name), _o8857, _o8858, math.max((tonumber(_o8855.PlayerData.money) or 0) - _o8856, 0)))
          if _o8853["Skip_Visuals"].State then
            local _o8891, _o8892 = BrickBronzeLibrary:Get("BattleFunction", "new", BrickBronzeLibrary:BuildTrainerParams(_o8890.Num))
            local _o8893 = _o8891 and type(_o8892) == "table" and _o8892.battleId
            if not _o8893 then
              _o8854:UpdateBody(string.format("%s refused the battle, trying the next trainer.", tostring(_o8890.Trainer.Name)))
              task.wait(math.max(_o8853["Trainer_Battle_Delay"]:GetValue(), 2))
              _o8866 = true
              break
            end
            local _o8894, _o8895, _o8896, _o8897, _o8898, _o8899, _o8900 = BrickBronzeLibrary:GetBattleEventHandler(), BrickBronzeLibrary:GetPartyHealth(), {}, {}, {}, 1
            BrickBronzeLibrary:BindBattleEvent(function(_o8901, _o8902, _o8903, _o8904, _o8905)
              if type(_o8894) == "function" then
                pcall(_o8894, _o8901, _o8902, _o8903, _o8904, _o8905)
              end
              if _o8901 ~= _o8893 or _o8900 then
                return
              end
              local _o8906, _o8907 = pcall(BrickBronzeLibrary.ReadTrainerEvent, BrickBronzeLibrary, _o8902, _o8903, _o8905, _o8896)
              if not _o8906 then
                _o8900 = "Errored"
                return
              end
              if not _o8907 then
                return
              end
              for _o8908, _o8909 in ipairs(_o8907.Evolutions or {}) do
                table.insert(_o8898, _o8909)
              end
              if _o8907.Move then
                _o8899 = _o8907.Active or _o8899
                BrickBronzeLibrary:Post("BattleEvent", _o8893, "choose", "p1", {"move " .. _o8907.Move}, _o8907.RequestId)
              elseif _o8907.Pass then
                BrickBronzeLibrary:Post("BattleEvent", _o8893, "choose", "p1", "pass", _o8907.RequestId)
              elseif _o8907.ForcedSwitch then
                _o8897[_o8899] = true
                local _o8910 = BrickBronzeLibrary:ChooseHealthySlot(_o8895, _o8897)
                if _o8910 then
                  _o8899 = _o8910
                  BrickBronzeLibrary:Post("BattleEvent", _o8893, "choose", "p1", {"switch " .. _o8910}, _o8907.RequestId)
                else
                  _o8900 = "Lost"
                end
              end
              _o8900 = _o8900 or _o8907.Outcome
            end)
            Maid.TrainerBattleEvent = function()
              BrickBronzeLibrary:BindBattleEvent(_o8894)
              BrickBronzeLibrary:Post("BattleEvent", _o8893, "destroy")
            end
            BrickBronzeLibrary:Post("BattleEvent", _o8893, "join", 1, _o8855.PlayerData.trainerName)
            local _o8911 = os.clock() + 60
            while not _o8900 and os.clock() < _o8911 and _o8853["Enable_Trainer_Battles"].State do
              task.wait(0.10000000000000001)
            end
            task.wait(0.20000000000000001)
            if _o8853["Trainer_Allow_Evolution"].State then
              for _o8912, _o8913 in ipairs(_o8898) do
                _o8854:UpdateBody(string.format("%s is evolving.", _o8913))
                BrickBronzeLibrary:AcceptEvolution(_o8893, _o8913)
              end
            end
            Utility:KillMaidInstance("TrainerBattleEvent")
            if _o8900 == "Won" then
              BrickBronzeLibrary:MarkTrainerBeaten(_o8890.Num)
            end
            _o8861 = _o8900 == "Won"
            _o8862 = _o8900 == "Lost" and string.format("Lost to %s, trainer battles stopped.", tostring(_o8890.Trainer.Name)) or _o8900 ~= "Won" and "A trainer battle didn't finish, trainer battles stopped." or nil
            _o8866 = true
            break
          end
          _o8860 = true
          task.spawn(function()
            _o8861, _o8862 = BrickBronzeLibrary:StartTrainerBattle(_o8890)
            _o8860 = false
          end)
          task.wait(1)
          _o8866 = true
        until true
        if not _o8866 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8846]:CheckBox({Name = "Skip Visuals", Default = true, Callback = function(_o8914)
  end}, "WriteHere")
  Sections[_o8846]:CheckBox({Name = "Allow Evolution", Default = true, Callback = function(_o8915)
  end}, "Trainer_Allow_Evolution")
  Sections[_o8846]:CheckBox({Name = "Rematch Beaten Trainers", Default = true, Callback = function(_o8916)
  end}, "WriteHere")
  Sections[_o8846]:CheckBox({Name = "Heal Before Battles", Default = true, Callback = function(_o8917)
  end}, "WriteHere")
  Sections[_o8846]:CheckBox({Name = "Stop After Loss", Default = true, Callback = function(_o8918)
  end}, "WriteHere")
  Sections[_o8846]:Slider({Name = "Battle Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 10, Default = 1, Callback = function(_o8919)
  end}, "Trainer_Battle_Delay")
  Sections[_o8846]:Dropdown({Name = "Trainer Area", Search = false, Multi = false, Required = true, Options = BrickBronzeLibrary.TrainerAreas, Default = 1, Callback = function(_o8920)
  end}, "WriteHere")
  Sections[_o8846]:Dropdown({Name = "Frontier Trainers", Search = false, Multi = true, Required = false, Options = BrickBronzeLibrary.FrontierTrainers, Default = {"Money Bot - Liam", "EXP Bot - Juan"}, Callback = function(_o8921)
  end}, "WriteHere")
  Sections[_o8846]:Divider()
  Sections[_o8846]:Paragraph({Header = "Trainer Status", Body = "Auto battles trainers in this area below 4 badges, and the Battle Frontier from the 4th badge on."}, "Trainer_Status")
end
_o8148["Games/Pokemon Brick Bronze/Features/Tree Harvesting.lua"] = function(...)
  local _o8922 = "Tree Harvesting"
  Sections[_o8922]:Toggle({Name = "Enable Honey Tree", KeybindEnabled = true, Default = false, Callback = function(_o8923)
    if not _o8923 then
      Utility:KillMaidInstance("HoneyTree")
      return
    end
    Maid.HoneyTree = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Honey_Tree"].State do
        local _o8924, _o8925, _o8926, _o8927 = NonomyLibrary:ReturnFeatures(), BrickBronzeLibrary:FindHoneyTree(), BrickBronzeLibrary:GetHoneyState(), Utility:GetHumanoidRootPart()
        if _o8926 and _o8924["Claim_Daily_Honey"].State and _o8926.CanGet and not _o8926.Has and BrickBronzeLibrary:ClaimDailyHoney() then
          _o8926.Has = true
          Utility:Notify(false, "Claimed today's free honey from the Beekeeper.")
        end
        if not _o8925 then
          _o8924["Honey_Status"]:UpdateBody("Go to the honey tree's route (chunk15) first.")
        elseif not _o8926 then
          _o8924["Honey_Status"]:UpdateBody("Honey data isn't loaded yet.")
        elseif BrickBronzeLibrary:GetCurrentBattle() then
          _o8924["Honey_Status"]:UpdateBody("In a battle.")
        elseif _o8926.Status == 0 and _o8926.Has then
          BrickBronzeLibrary:SlatherHoney()
          _o8924["Honey_Status"]:UpdateBody("Slathered honey, waiting for a Pokemon.")
        elseif _o8926.Status == 0 then
          _o8924["Honey_Status"]:UpdateBody("You have no honey. Buy some first.")
        elseif _o8926.Status > 1 and _o8924["Battle_When_Ready"].State then
          if _o8924["Teleport_To_Tree"].State and _o8927 and _o8925:IsA("Model") and not BrickBronzeLibrary:IsIndoors() then
            _o8927.CFrame = _o8925:GetPivot() + Vector3.new(0, 4, 6)
          end
          BrickBronzeLibrary:StartHoneyBattle()
          _o8924["Honey_Status"]:UpdateBody("A Pokemon came to the honey, battling it.")
        else
          _o8924["Honey_Status"]:UpdateBody(_o8926.Status > 1 and "A Pokemon is waiting at the tree." or "Honey slathered, waiting for a Pokemon.")
        end
        task.wait(_o8924["Honey_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8922]:CheckBox({Name = "Battle When Ready", Default = true, Callback = function(_o8928)
  end}, "WriteHere")
  Sections[_o8922]:CheckBox({Name = "Claim Daily Honey", Default = true, Callback = function(_o8929)
  end}, "WriteHere")
  Sections[_o8922]:CheckBox({Name = "Teleport To Tree", Default = true, Callback = function(_o8930)
  end}, "WriteHere")
  Sections[_o8922]:Slider({Name = "Honey Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 2, Callback = function(_o8931)
  end}, "WriteHere")
  Sections[_o8922]:Paragraph({Header = "Honey Status", Body = "Slathers honey on the chunk15 tree and battles whatever it attracts."}, "Honey_Status")
  Sections[_o8922]:Divider()
  Sections[_o8922]:Toggle({Name = "Enable Berry Picking", KeybindEnabled = true, Default = false, Callback = function(_o8932)
    if not _o8932 then
      Utility:KillMaidInstance("BerryPicking")
      return
    end
    Maid.BerryPicking = task.spawn(function()
      local _o8933 = 0
      while NonomyLibrary:ReturnFeatures()["Enable_Berry_Picking"].State do
        local _o8934, _o8935 = NonomyLibrary:ReturnFeatures(), {}
        for _o8936, _o8937 in pairs(_o8934["Berries"]:GetOptions()) do
          if _o8937 and BrickBronzeLibrary.BerryTrees[_o8936] then
            _o8935[BrickBronzeLibrary.BerryTrees[_o8936]] = true
          end
        end
        for _o8938, _o8939 in ipairs(BrickBronzeLibrary:FindBerryTrees(_o8935)) do
          if not _o8934["Enable_Berry_Picking"].State then
            return
          end
          if BrickBronzeLibrary:PickBerry(_o8939) then
            _o8933 = _o8933 + 1
          end
          task.wait(_o8934["Berry_Pick_Delay"]:GetValue())
        end
        _o8934["Berry_Status"]:UpdateBody(string.format("Picked %d tree(s) in %s.", _o8933, tostring(BrickBronzeLibrary:GetCurrentChunkId() or "this area")))
        task.wait(_o8934["Berry_Check_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o8922]:Slider({Name = "Berry Pick Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o8940)
  end}, "WriteHere")
  Sections[_o8922]:Slider({Name = "Berry Check Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 60, Default = 5, Callback = function(_o8941)
  end}, "WriteHere")
  Sections[_o8922]:Dropdown({Name = "Berries", Search = false, Multi = true, Required = false, Options = BrickBronzeLibrary.BerryNames, Default = BrickBronzeLibrary.BerryNames, Callback = function(_o8942)
  end}, "WriteHere")
  Sections[_o8922]:Paragraph({Header = "Berry Status", Body = "Needs the Meet Tess event done, like picking them by hand."}, "Berry_Status")
end
_o8148["Games/Pokemon Brick Bronze/Library/BrickBronzeLibrary.lua"] = function(...)
  local _o8943 = {}
  _o8943.Legendaries = {"Mew", "Mewtwo", "Articuno", "Zapdos", "Moltres", "Raikou", "Entei", "Suicune", "Lugia", "Ho-Oh", "Celebi", "Regirock", "Regice", "Registeel", "Latias", "Latios", "Kyogre", "Groudon", "Rayquaza", "Jirachi", "Deoxys", "Uxie", "Mesprit", "Azelf", "Dialga", "Palkia", "Heatran", "Regigigas", "Giratina", "Cresselia", "Phione", "Manaphy", "Darkrai", "Shaymin", "Arceus", "Victini", "Cobalion", "Terrakion", "Virizion", "Tornadus", "Thundurus", "Reshiram", "Zekrom", "Landorus", "Kyurem", "Keldeo", "Meloetta", "Genesect", "Xerneas", "Yveltal", "Zygarde", "Diancie", "Hoopa", "Volcanion", "Cosmog", "Cosmoem", "Solgaleo", "Lunala", "Necrozma", "Magearna", "Marshadow", "Zeraora", "Meltan", "Melmetal", "Zacian", "Zamazenta", "Eternatus", "Kubfu", "Urshifu", "Calyrex", "Koraidon", "Miraidon", "Chien-Pao", "Ting-Lu", "Wo-Chien", "Chi-Yu"}
  _o8943.NatureNames = {"Hardy", "Lonely", "Brave", "Adamant", "Naughty", "Bold", "Docile", "Relaxed", "Impish", "Lax", "Timid", "Hasty", "Serious", "Jolly", "Naive", "Modest", "Mild", "Quiet", "Bashful", "Rash", "Calm", "Gentle", "Sassy", "Careful", "Quirky"}
  _o8943.TypeNames = {"Bug", "Dark", "Dragon", "Electric", "Fairy", "Fighting", "Fire", "Flying", "Ghost", "Grass", "Ground", "Ice", "Normal", "Poison", "Psychic", "Rock", "Steel", "Water"}
  _o8943.BallNames = {"Poke Ball", "Great Ball", "Ultra Ball", "Premier Ball", "Master Ball"}
  _o8943.BallIds = {["Poke Ball"] = "pokeball", ["Great Ball"] = "greatball", ["Ultra Ball"] = "ultraball", ["Premier Ball"] = "premierball", ["Master Ball"] = "masterball"}
  _o8943.BattleModules = {Battle = true, BattleGui = true, Actions = true, Sprite = true, Side = true, BattleStartAnims = true, MoveAnimations = true, Pokemon = true, Extras = true, RemainingPartyGui = true}
  _o8943.NoKillMoves = {falseswipe = true, holdback = true}
  _o8943.MultiHitMoves = {armthrust = 5, barrage = 5, bonerush = 5, bulletseed = 5, cometpunch = 5, doubleslap = 5, furyattack = 5, furyswipes = 5, iciclespear = 5, pinmissile = 5, rockblast = 5, spikecannon = 5, tailslap = 5, watershuriken = 5, scaleshot = 5, bonemerang = 2, doublehit = 2, doubleironbash = 2, doublekick = 2, dragondarts = 2, dualchop = 2, dualwingbeat = 2, geargrind = 2, twineedle = 2, twinbeam = 2, surgingstrikes = 3, tripledive = 3, triplekick = 6, tripleaxel = 6, populationbomb = 10}
  _o8943.RodTypes = {"OldRod", "GoodRod", "SuperRod"}
  _o8943.ShopNames = {"Pokecenter Shop", "Pokeball Shop", "Stone Shop", "Battle Shop", "Berry Shop", "Gem Shop", "Mega Shop", "Tundra Shop", "Wedge Shop", "Poke Shop", "Battle Berry Shop", "Battle Shop 2", "Battle Shop 3", "Battle Shop 4", "Battle Shop 5", "DT Shop", "Pumpkin Peddler"}
  _o8943.ShopOpeners = {["Pokecenter Shop"] = {"shop"}, ["Pokeball Shop"] = {"shop", "pbemp"}, ["Stone Shop"] = {"shop", "stnshp"}, ["Battle Shop"] = {"battleShop"}, ["Berry Shop"] = {"shop", "berryshp"}, ["Gem Shop"] = {"shop", "gemshp"}, ["Mega Shop"] = {"shop", "megashp"}, ["Tundra Shop"] = {"shop", "Tundra"}, ["Wedge Shop"] = {"shop", "Wedge"}, ["Poke Shop"] = {"shop", "pokeshop_only"}, ["Battle Berry Shop"] = {"battleShop", "berry"}, ["Battle Shop 2"] = {"battleShop2"}, ["Battle Shop 3"] = {"battleShop3"}, ["Battle Shop 4"] = {"battleShop4"}, ["Battle Shop 5"] = {"battleShop5"}, ["DT Shop"] = {"dtshop", "dt"}, ["Pumpkin Peddler"] = {"halloweenShop"}}
  _o8943.ArcadeItemNames = {"Power Band", "Power Anklet", "Audinite", "Destiny Knot", "Venoshock", "Substitute", "Dragon Claw", "Psychic", "Audino", "Chansey", "Ditto"}
  _o8943.ArcadeItemIds = {["Power Band"] = 5, ["Power Anklet"] = 6, ["Audinite"] = 7, ["Destiny Knot"] = 8, ["Venoshock"] = 9, ["Substitute"] = 10, ["Dragon Claw"] = 11, ["Psychic"] = 12, ["Audino"] = 13, ["Chansey"] = 14, ["Ditto"] = 15}
  _o8943.RoPowerIds = {Shiny = 5, Legendary = 7}
  _o8943.RoPowerNames = {"EXP x1.5", "EXP x2", "Steps x2", "Steps x3", "Money x2", "Money x3", "EVs x2", "EVs x3", "Shiny", "Roaming", "Legendary"}
  _o8943.RoPowerOffers = {["EXP x1.5"] = {Endpoint = "buyRopower", Group = 1, Tier = 1}, ["EXP x2"] = {Endpoint = "buyRopower2", Group = 1, Tier = 2}, ["Steps x2"] = {Endpoint = "buyRopower3", Group = 2, Tier = 1}, ["Steps x3"] = {Endpoint = "buyRopower4", Group = 2, Tier = 2}, ["Money x2"] = {Endpoint = "buyRopower5", Group = 3, Tier = 1}, ["Money x3"] = {Endpoint = "buyRopower6", Group = 3, Tier = 2}, ["EVs x2"] = {Endpoint = "buyRopower7", Group = 4, Tier = 1}, ["EVs x3"] = {Endpoint = "buyRopower8", Group = 4, Tier = 2}, ["Shiny"] = {Endpoint = "buyRopower9", Group = 5, Tier = 1}, ["Roaming"] = {Endpoint = "buyRopower10"}, ["Legendary"] = {Group = 7, Tier = 1}}
  _o8943.SpawnCurrencies = {"Money", "BP", "Tix", "Stamp"}
  _o8943.DaycareChunk = "chunk9"
  _o8943.FrontierChunk = "BattleFrontier"
  _o8943.FrontierTrainers = {"Money Bot - Liam", "EXP Bot - Juan", "HP", "Attack", "Defense", "Special Attack", "Special Defense", "Speed"}
  _o8943.TrainerAreas = {"Auto", "Current Area", "Battle Frontier"}
  _o8943.ChunkLoadKicks = {[-2147483648] = true}
  _o8943.EncounterLimits = {[-2147483648] = {Rolls = 18, Window = 21, Gap = 0.25}}
  _o8943.TrainingStats = {"HP", "Attack", "Defense", "Sp Atk", "Sp Def", "Speed"}
  _o8943.FurfrouTrims = {"Dandy", "Star", "Lareine", "Kabuki", "Pharoah", "Matron", "Debutante", "Heart", "Diamond"}
  _o8943.DeoxysForms = {"Attack", "Defense", "Speed", "Normal"}
  _o8943.BerryNames = {"Nanab", "Razz", "Bluk", "Wepear", "Pinap"}
  _o8943.BerryTrees = {Nanab = "nanabberry", Razz = "razzberry", Bluk = "blukberry", Wepear = "wepearberry", Pinap = "pinapberry"}
  _o8943.MoveServices = {"Move Reminder", "Move Tutor"}
  _o8943.MovePayments = {"Item", "Money"}
  _o8943.MiningToolNames = {"Pickaxe", "Hammer"}
  _o8943.ItemPromptImages = {["rbxassetid://13045815791"] = true, ["rbxassetid://126440722726201"] = true, ["rbxassetid://3202648971"] = true}
  _o8943.BasicBoardNames = {"Basic Green", "Basic Red", "Basic Pink", "Basic White", "Basic Black", "Basic Blue", "Basic Yellow", "Basic Grey"}
  _o8943.MiningTools = {Pickaxe = 1, Hammer = 2}
  _o8943.RaidMethods = {"Legacy", "Den Roll"}
  _o8943.RaidTiers = {"1", "2", "3", "4", "5"}
  _o8943.SpawnEndpoints = {"Auto", "SpawnPoke3", "SpawnPoke"}
  _o8943.ChunkNames = {}
  for _o8944 = 1, 100 do
    _o8943.ChunkNames[_o8944] = "chunk" .. _o8944
  end
  local _o8945, _o8946, _o8947, _o8948, _o8949, _o8950, _o8951, _o8952, _o8953, _o8954, _o8955, _o8956, _o8957, _o8958 = {Normal = {Rock = 0.5, Ghost = 0, Steel = 0.5}, Fire = {Fire = 0.5, Water = 0.5, Grass = 2, Ice = 2, Bug = 2, Rock = 0.5, Dragon = 0.5, Steel = 2}, Water = {Fire = 2, Water = 0.5, Grass = 0.5, Ground = 2, Rock = 2, Dragon = 0.5}, Electric = {Water = 2, Electric = 0.5, Grass = 0.5, Ground = 0, Flying = 2, Dragon = 0.5}, Grass = {Fire = 0.5, Water = 2, Grass = 0.5, Poison = 0.5, Ground = 2, Flying = 0.5, Bug = 0.5, Rock = 2, Dragon = 0.5, Steel = 0.5}, Ice = {Fire = 0.5, Water = 0.5, Grass = 2, Ice = 0.5, Ground = 2, Flying = 2, Dragon = 2, Steel = 0.5}, Fighting = {Normal = 2, Ice = 2, Poison = 0.5, Flying = 0.5, Psychic = 0.5, Bug = 0.5, Rock = 2, Ghost = 0, Dark = 2, Steel = 2, Fairy = 0.5}, Poison = {Grass = 2, Poison = 0.5, Ground = 0.5, Rock = 0.5, Ghost = 0.5, Steel = 0, Fairy = 2}, Ground = {Fire = 2, Electric = 2, Grass = 0.5, Poison = 2, Flying = 0, Bug = 0.5, Rock = 2, Steel = 2}, Flying = {Electric = 0.5, Grass = 2, Fighting = 2, Bug = 2, Rock = 0.5, Steel = 0.5}, Psychic = {Fighting = 2, Poison = 2, Psychic = 0.5, Dark = 0, Steel = 0.5}, Bug = {Fire = 0.5, Grass = 2, Fighting = 0.5, Poison = 0.5, Flying = 0.5, Psychic = 2, Ghost = 0.5, Dark = 2, Steel = 0.5, Fairy = 0.5}, Rock = {Fire = 2, Ice = 2, Fighting = 0.5, Ground = 0.5, Flying = 2, Bug = 2, Steel = 0.5}, Ghost = {Normal = 0, Psychic = 2, Ghost = 2, Dark = 0.5}, Dragon = {Dragon = 2, Steel = 0.5, Fairy = 0}, Dark = {Fighting = 0.5, Psychic = 2, Ghost = 2, Dark = 0.5, Fairy = 0.5}, Steel = {Fire = 0.5, Water = 0.5, Electric = 0.5, Ice = 2, Rock = 2, Steel = 0.5, Fairy = 2}, Fairy = {Fire = 0.5, Fighting = 2, Poison = 0.5, Dragon = 2, Dark = 2, Steel = 0.5}}, {"hp", "atk", "def", "spa", "spd", "spe"}, {"tackle", "growl", "quickattack", "leer"}, "chunk2", "Gale Forest", "Sobble", {}, nil, nil, nil, -math.huge, nil, nil, -math.huge
  local function _o8959(_o8960, ...)
    local _o8961, _o8962 = table.pack(...), nil
    task.spawn(function()
      if setthreadidentity then
        setthreadidentity(2)
      end
      _o8962 = table.pack(pcall(_o8960, table.unpack(_o8961, 1, _o8961.n)))
    end)
    while not _o8962 do
      task.wait()
    end
    return table.unpack(_o8962, 1, _o8962.n)
  end
  local function _o8963(_o8964, _o8965, ...)
    local _o8966, _o8967, _o8968 = table.pack(...), false, os.clock() + _o8964
    task.spawn(function()
      if setthreadidentity then
        setthreadidentity(2)
      end
      pcall(_o8965, table.unpack(_o8966, 1, _o8966.n))
      _o8967 = true
    end)
    while not _o8967 and os.clock() < _o8968 do
      task.wait()
    end
    return _o8967
  end
  local function _o8969(_o8970, _o8971, ...)
    _o8971 = _o8971 or _o8970.abort
    if type(_o8971) ~= "function" then
      return
    end
    local _o8972, _o8973
    for _o8974, _o8975 in pairs(islclosure(_o8971) and debug.getupvalues(_o8971) or {}) do
      if type(_o8975) == "function" and debug.getinfo(_o8975).name == "notifyPlayer" then
        _o8972, _o8973 = _o8974, _o8975
      end
    end
    if _o8972 then
      debug.setupvalue(_o8971, _o8972, function()
      end)
    end
    _o8959(_o8971, _o8970, ...)
    if _o8972 then
      debug.setupvalue(_o8971, _o8972, _o8973)
    end
  end
  local function _o8976(_o8977, ...)
    local _o8978 = table.pack(...)
    return task.spawn(function()
      if setthreadidentity then
        setthreadidentity(2)
      end
      pcall(_o8977, table.unpack(_o8978, 1, _o8978.n))
    end)
  end
  function _o8943.NormalizeName(_o8979, _o8980)
    if type(_o8980) ~= "string" then
      return ""
    end
    return (_o8980:lower():gsub("[^%w]", ""))
  end
  for _o8981, _o8982 in ipairs(_o8943.Legendaries) do
    _o8951[_o8943:NormalizeName(_o8982)] = true
  end
  local function _o8983(_o8984, _o8985)
    local _o8986, _o8987 = pcall(debug.getconstants, _o8984)
    for _o8988, _o8989 in pairs(_o8986 and type(_o8987) == "table" and _o8987 or {}) do
      if _o8989 == _o8985 then
        return true
      end
    end
    return false
  end
  local function _o8990(_o8991)
    return _o8956 and _o8956(_o8991, game.PlaceId) or _o8991
  end
  local function _o8992(_o8993, _o8994)
    return rawget(_o8993, _o8990(_o8994))
  end
  local function _o8995(_o8996)
    local _o8997 = getrawmetatable(_o8996)
    local _o8998 = _o8997 and rawget(_o8997, "__index")
    if type(_o8998) ~= "function" or not islclosure(_o8998) then
      return nil
    end
    local _o8999 = debug.getupvalues(_o8998)
    local _o9000 = _o8999[1]
    if #_o8999 ~= 1 or type(_o9000) ~= "function" or not _o8983(_o8998, "PlaceId") then
      return nil
    end
    local _o9001, _o9002 = pcall(_o9000, "Network", game.PlaceId)
    if _o9001 and type(_o9002) == "string" and type(rawget(_o8996, _o9002)) == "table" and rawget(_o8996, _o9000("PlayerData", game.PlaceId)) then
      return _o9000
    end
  end
  function _o8943.GetModules(_o9003)
    if _o8952 and _o8992(_o8952, "Network") then
      return _o8952
    end
    _o8952 = nil
    _o8956 = nil
    if os.clock() - _o8955 < 3 then
      return nil
    end
    _o8955 = os.clock()
    local _o9004
    for _o9005, _o9006 in pairs(getgc(true)) do
      if typeof(_o9006) == "table" then
        if not _o9004 and rawget(_o9006, "Network") and rawget(_o9006, "Battle") and rawget(_o9006, "DataManager") and rawget(_o9006, "PlayerData") then
          _o9004 = _o9006
        elseif getrawmetatable(_o9006) then
          local _o9007 = _o8995(_o9006)
          if _o9007 then
            _o8956 = _o9007
            _o8952 = _o9006
            return _o8952
          end
        end
      end
    end
    _o8952 = _o9004
    return _o8952
  end
  function _o8943.GetTools(_o9008)
    if _o8953 and rawget(_o8953, "getTemplate") then
      return _o8953
    end
    _o8953 = nil
    for _o9009, _o9010 in pairs(getgc(true)) do
      if typeof(_o9010) == "table" and type(rawget(_o9010, "getTemplate")) == "function" then
        _o8953 = _o9010
        break
      end
    end
    return _o8953
  end
  function _o8943.GetBattleModule(_o9011)
    local _o9012 = _o9011:GetModules()
    return _o9012 and _o9012.Battle
  end
  function _o8943.Get(_o9013, ...)
    local _o9014 = _o9013:GetModules()
    if not _o9014 then
      return false, "Game modules not found"
    end
    return _o8959(_o9014.Network.get, _o9014.Network, ...)
  end
  function _o8943.Post(_o9015, ...)
    local _o9016 = _o9015:GetModules()
    if not _o9016 then
      return false, "Game modules not found"
    end
    return _o8959(_o9016.Network.post, _o9016.Network, ...)
  end
  local function _o9017(_o9018, _o9019)
    local _o9020 = string.char(#_o9019) .. _o9019
    for _o9021, _o9022 in ipairs(_o9018) do
      if _o9022:find(_o9020, 1, true) then
        return true
      end
    end
    return false
  end
  function _o8943.SupportsEndpoint(_o9023, _o9024)
    local _o9025 = _o8957 and _o8957[_o9024]
    if _o9025 ~= nil and (_o9025 or os.clock() - _o8958 < 60) then
      return _o9025
    end
    if not getscriptbytecode or #_o9024 > 127 then
      return nil
    end
    if os.clock() - _o8958 >= 60 then
      local _o9026 = {}
      _o8958 = os.clock()
      for _o9027, _o9028 in ipairs(getscripts()) do
        if _o9028:IsA("ModuleScript") or _o9028:IsA("LocalScript") then
          local _o9029, _o9030 = pcall(getscriptbytecode, _o9028)
          if _o9029 and type(_o9030) == "string" then
            table.insert(_o9026, _o9030)
          end
        end
      end
      _o8957 = _o9017(_o9026, "PDS") and {Codes = _o9026} or nil
    end
    if not _o8957 then
      return nil
    end
    _o8957[_o9024] = _o9017(_o8957.Codes, _o9024)
    return _o8957[_o9024]
  end
  function _o8943.GetGamemode(_o9031)
    local _o9032 = _o9031:GetModules()
    return _o9032 and _o8992(_o9032, "gamemode")
  end
  function _o8943.IsAdmin(_o9033)
    local _o9034, _o9035 = _o9033:Get("PDS", "GetPerms")
    return _o9034 and type(_o9035) == "table" and (_o9035[1] == true or _o9035[2] == true)
  end
  function _o8943.GetRegionData(_o9036)
    local _o9037 = _o9036:GetModules()
    local _o9038 = _o9037 and _o9037.DataManager.currentChunk
    return type(_o9038) == "table" and _o9038.regionData or nil
  end
  function _o8943.GetEncounter(_o9039, _o9040)
    local _o9041 = _o9039:GetRegionData()
    local _o9042 = _o9041 and (_o9040 and _o9041[_o9040] or not _o9040 and (_o9041.Grass or _o9041.Water))
    if _o9042 or _o9041 and _o9039:SupportsEndpoint("regionId") then
      return _o9042
    end
    local _o9043 = _o9039:GetModules()
    local _o9044 = _o9043 and _o9043.DataManager.currentChunk
    local _o9045 = type(_o9044) == "table" and type(_o9044.data) == "table" and _o9044.data.regions
    for _o9046, _o9047 in pairs(type(_o9045) == "table" and _o9045 or {}) do
      if type(_o9047) == "table" and _o9047[_o9040 or "Grass"] then
        return _o9047[_o9040 or "Grass"]
      end
    end
    return nil
  end
  function _o8943.IsIndoors(_o9048)
    local _o9049 = _o9048:GetModules()
    local _o9050 = _o9049 and _o9049.DataManager.currentChunk
    return type(_o9050) == "table" and (_o9050.indoors == true or type(_o9050.roomStack) == "table" and #_o9050.roomStack > 0)
  end
  function _o8943.GetCurrentChunkId(_o9051)
    local _o9052 = _o9051:GetModules()
    local _o9053 = _o9052 and _o9052.DataManager.currentChunk
    if type(_o9053) == "table" then
      return _o9053.id
    end
    return type(_o9053) == "string" and _o9053 or nil
  end
  function _o8943.GetChunkClasses(_o9054)
    local _o9055 = _o9054:GetModules()
    local _o9056 = _o9055 and _o9055.DataManager.currentChunk
    local _o9057 = type(_o9056) == "table" and getmetatable(_o9056)
    local _o9058, _o9059 = _o9057 and type(_o9057.__index) == "table" and _o9057.__index or nil, nil
    for _o9060, _o9061 in pairs(_o9058 and _o9056.doors or {}) do
      local _o9062 = getmetatable(_o9061)
      if _o9062 and type(_o9062.__index) == "table" and type(_o9062.__index.open) == "function" then
        _o9059 = _o9062.__index
        break
      end
    end
    return _o9058, _o9059
  end
  function _o8943.IsCalledFromChunk(_o9063)
    for _o9064 = 3, 12 do
      local _o9065 = debug.info(_o9064, "s")
      if not _o9065 then
        return false
      end
      if _o9065:find("%.Chunk$") or _o9065:find("%.Chunk%.Door$") then
        return true
      end
    end
    return false
  end
  function _o8943.GetCurrentBattle(_o9066)
    local _o9067 = _o9066:GetBattleModule()
    return _o9067 and _o9067.currentBattle
  end
  function _o8943.ParseTargets(_o9068, _o9069)
    local _o9070 = {}
    for _o9071 in string.gmatch(_o9069 or "", "[^,]+") do
      local _o9072 = _o9068:NormalizeName(_o9071)
      if _o9072 ~= "" then
        _o9070[_o9072] = true
      end
    end
    return _o9070
  end
  function _o8943.IsLegendary(_o9073, _o9074)
    return _o8951[_o9073:NormalizeName(_o9074)] == true
  end
  function _o8943.MatchesTargets(_o9075, _o9076, _o9077, _o9078)
    if not _o9076 or _o9078.RequireShiny and _o9076.Shiny ~= true then
      return false
    end
    local _o9079, _o9080 = _o9075:NormalizeName(_o9076.Species), {}
    if _o9078.Name then
      local _o9081 = false
      for _o9082 in pairs(_o9077) do
        if _o9079:find(_o9082, 1, true) then
          _o9081 = true
          break
        end
      end
      table.insert(_o9080, _o9081)
    end
    if _o9078.Shiny then
      table.insert(_o9080, _o9076.Shiny == true)
    end
    if _o9078.Legendary then
      table.insert(_o9080, _o8951[_o9079] == true)
    end
    if #_o9080 == 0 then
      return true
    end
    if _o9078.Any then
      return table.find(_o9080, true) ~= nil
    end
    return table.find(_o9080, false) == nil
  end
  function _o8943.ReadFinderFilters(_o9083, _o9084)
    local _o9085 = _o9083:ParseTargets(_o9084["Target_Pokemon"]:GetInput())
    if not _o9084["Use_Filters"].State then
      return _o9085, {}
    end
    return _o9085, {Name = _o9084["Encounter_Filters"]:IsSelected("Name") and next(_o9085) ~= nil, Shiny = _o9084["Encounter_Filters"]:IsSelected("Shiny"), Legendary = _o9084["Encounter_Filters"]:IsSelected("Legendary"), Any = _o9084["Match_Any_Filter"].State, RequireShiny = _o9084["Require_Shiny"].State}
  end
  function _o8943.TypeName(_o9086, _o9087)
    if type(_o9087) == "number" then
      return _o9086.TypeNames[_o9087]
    end
    return type(_o9087) == "string" and _o9087 or nil
  end
  local function _o9088(_o9089)
    if type(_o9089) ~= "table" then
      return _o8943:TypeName(_o9089) or "Unknown"
    end
    local _o9090 = {}
    for _o9091, _o9092 in ipairs(_o9089) do
      local _o9093 = _o8943:TypeName(_o9092)
      if _o9093 then
        table.insert(_o9090, _o9093)
      end
    end
    return #_o9090 > 0 and table.concat(_o9090, "/") or "Unknown"
  end
  function _o8943.GetOpponentDetails(_o9094, _o9095)
    local _o9096 = type(_o9095) == "table" and _o9095.p2
    if type(_o9096) ~= "table" then
      return nil
    end
    local _o9097 = _o9094:GetActivePokemon(_o9095, "p2")
    if not _o9097 then
      return nil
    end
    local _o9098 = rawget(_o9097, "species") or rawget(_o9097, "name")
    if type(_o9098) ~= "string" or _o9098 == "" then
      return nil
    end
    local _o9099 = _o9097.gender
    return {Species = _o9098, Level = _o9097.level or _o9097.lvl or "?", Gender = (_o9099 == "M" or _o9099 == 1) and "Male" or (_o9099 == "F" or _o9099 == 2) and "Female" or "Unknown", Shiny = _o9097.shiny == true or _o9097.isShiny == true, Hp = _o9097.hp or _o9097.currentHp, MaxHp = _o9097.maxhp or _o9097.maxHp, Types = _o9088(_o9097.types or _o9097.type)}
  end
  function _o8943.ReadQueuedOpponent(_o9100, _o9101)
    local _o9102, _o9103 = type(_o9101) == "table" and _o9101.actionQueue, _o9100:GetTools()
    if type(_o9102) ~= "table" or not _o9103 then
      return nil
    end
    local _o9104
    for _o9105, _o9106 in ipairs(_o9102) do
      if _o9106 == "|" then
        _o9104 = _o9102[_o9105 - 1]
        break
      end
    end
    local _o9107 = type(_o9104) == "string" and string.split(_o9104, "|")
    if not _o9107 or not _o9107[3] then
      return nil
    end
    local _o9108, _o9109 = pcall(_o9103.getTemplate, _o9107[3]:sub(6))
    if not _o9108 or type(_o9109) ~= "table" then
      return nil
    end
    return {Species = _o9109.name or _o9109.species or "Unknown", Level = _o9109.level or "?", Gender = "Unknown", Shiny = _o9104:find("shiny", 1, true) ~= nil, Types = _o9088(_o9109.types)}
  end
  function _o8943.FormatDetails(_o9110, _o9111, _o9112)
    if not _o9111 then
      return string.format("Encounters: %d\nSpecies: None\nShiny: -", _o9112 or 0)
    end
    return string.format("Encounters: %d\nSpecies: %s\nLevel: %s\nGender: %s\nTypes: %s\nShiny: %s", _o9112 or 0, _o9111.Species, tostring(_o9111.Level), _o9111.Gender, _o9111.Types, _o9111.Shiny and "Yes" or "No")
  end
  function _o8943.StartWildBattle(_o9113, _o9114, _o9115, _o9116, _o9117)
    local _o9118 = _o9113:GetBattleModule()
    if not _o9118 or not (_o9114 or _o9115) then
      return false
    end
    local _o9119 = _o9114 and table.clone(_o9114) or {}
    if _o9115 then
      _o9119.id = _o9115
    end
    _o8976(_o9117 or _o9118.doWildBattle, _o9118, _o9119, _o9116 and {battleSceneType = "Fishing"} or nil)
    return true
  end
  local function _o9120(_o9121)
    if type(_o9121) ~= "function" or not islclosure(_o9121) then
      return false, nil, {}
    end
    local _o9122, _o9123, _o9124 = _o8983(_o9121, "Kick"), pcall(debug.getupvalues, _o9121)
    local _o9125
    _o9124 = _o9123 and type(_o9124) == "table" and _o9124 or {}
    for _o9126, _o9127 in pairs(_o9124) do
      if type(_o9127) == "string" and _o9127:match("^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") then
        _o9125 = _o9127
      end
    end
    return _o9122, _o9125, _o9124
  end
  function _o8943.GetWildBattleGuard(_o9128, _o9129)
    local _o9130 = _o9129 and _o9129.new
    if type(_o9130) ~= "function" or not islclosure(_o9130) then
      return false, nil
    end
    local _o9131, _o9132, _o9133 = _o9120(_o9130)
    if not _o9131 and not _o9132 then
      for _o9134, _o9135 in pairs(_o9133) do
        local _o9136, _o9137 = _o9120(_o9135)
        if _o9137 then
          return _o9136, _o9137
        end
      end
    end
    return _o9131, _o9132
  end
  function _o8943.CreateQueuedBattle(_o9138, _o9139, _o9140)
    local _o9141 = _o9138:GetBattleModule()
    if not _o9141 then
      return nil
    end
    local _o9142, _o9143 = _o9138:GetWildBattleGuard(_o9141)
    if _o9142 and not _o9143 then
      return nil, "Queued mode would get you kicked in this copy, use Wild Battle mode."
    end
    local _o9144 = {eid = _o9139, battleSceneType = _o9140 and "Fishing" or nil}
    if _o9143 then
      _o9144[_o9143] = true
    end
    _o9141.eid = _o9139
    local _o9145, _o9146 = _o8959(_o9141.new, _o9141, _o9144)
    if not _o9145 or type(_o9146) ~= "table" then
      return nil
    end
    if _o9146.rejected then
      _o8959(_o9146.destroy, _o9146)
      return nil
    end
    local _o9147 = _o9146.abort
    if type(_o9147) == "function" then
      _o9146.abort = function(_o9148, ...)
        _o8969(_o9148, _o9147, ...)
      end
    end
    _o9141.currentBattle = _o9146
    return _o9146
  end
  function _o8943.GetEncounterGrace(_o9149, _o9150)
    local _o9151 = _o9149.EncounterLimits[game.GameId]
    if not _o9151 then
      return 0
    end
    local _o9152 = os.clock()
    while _o9150[1] and _o9152 - _o9150[1] >= _o9151.Window do
      table.remove(_o9150, 1)
    end
    return #_o9150 >= _o9151.Rolls and _o9150[1] + _o9151.Window - _o9152 or 0
  end
  function _o8943.NudgeInPlace(_o9153, _o9154, _o9155)
    local _o9156 = Utility:GetHumanoidRootPart()
    if not _o9156 or not _o9154 then
      return false
    end
    _o9156.CFrame = _o9155 and _o9154 * CFrame.new(1, 0, 0) or _o9154
    return true
  end
  function _o8943.EnterQueuedBattle(_o9157, _o9158)
    return _o8959(function()
      _o9158:setupScene()
      _o9158:focusScene()
      _o9158:takeOver()
    end)
  end
  function _o8943.RestoreControls(_o9159)
    pcall(function()
      local _o9160, _o9161 = Services.Workspace.CurrentCamera, Utility:GetHumanoid()
      _o9160.CameraType = Enum.CameraType.Custom
      _o9160.FieldOfView = 70
      if _o9161 then
        _o9160.CameraSubject = _o9161
      end
    end)
    local _o9162 = _o9159:GetModules()
    if _o9162 then
      _o8959(_o9162.Menu.enable, _o9162.Menu)
      pcall(function()
        _o9162.MasterControl.WalkEnabled = true
      end)
    end
  end
  function _o8943.DestroyBattles(_o9163, _o9164)
    local _o9165, _o9166, _o9167 = 0, {}, _o9163:GetBattleModule()
    local _o9168, _o9169 = _o9167 and _o9167.currentBattle, _o9164 and _o9163:GetModules()
    local _o9170 = _o9169 and _o9169.Overworld
    local _o9171 = type(_o9170) == "table" and _o9170.toggleWeather
    if type(_o9171) == "function" then
      _o9170.toggleWeather = function()
      end
    end
    if type(_o9168) == "table" then
      _o9166[_o9168] = true
      _o8969(_o9168)
      if _o9164 then
        _o8963(0.10000000000000001, _o9168.destroy, _o9168)
      else
        _o8959(_o9168.destroy, _o9168)
      end
      _o9167.currentBattle = nil
      _o9165 = 1
    end
    for _o9172, _o9173 in pairs(_o9165 == 0 and getgc(true) or {}) do
      if typeof(_o9173) == "table" and rawget(_o9173, "doWildBattle") then
        local _o9174 = rawget(_o9173, "currentBattle")
        if type(_o9174) == "table" and not _o9166[_o9174] then
          _o9166[_o9174] = true
          _o8969(_o9174)
          if _o9164 then
            _o8963(0.10000000000000001, _o9174.destroy, _o9174)
          else
            _o8959(_o9174.destroy, _o9174)
          end
          _o9173.currentBattle = nil
          _o9165 = _o9165 + 1
        end
      end
    end
    if type(_o9171) == "function" then
      _o9170.toggleWeather = _o9171
    end
    _o9163:RestoreControls()
    return _o9165
  end
  function _o8943.GetRequestId(_o9175, _o9176)
    local _o9177 = _o9176.currentRequest or _o9176.lastRequest
    return type(_o9177) == "table" and tonumber(_o9177.rqid) or _o9176.turn
  end
  function _o8943.IsBattleReady(_o9178, _o9179)
    if type(_o9179) ~= "table" or not _o9179.battleId or not _o9179.turn or _o9179.turn < 1 or _o9179.ended then
      return false
    end
    if not _o9178:GetOpponentDetails(_o9179) then
      return false
    end
    return _o9179.readyForInputFlag or _o9179.state == "input" or _o9179.state == "idle"
  end
  function _o8943.GetActivePokemon(_o9180, _o9181, _o9182)
    local _o9183 = type(_o9181) == "table" and rawget(_o9181, _o9182)
    local _o9184 = type(_o9183) == "table" and rawget(_o9183, "active")
    local _o9185 = type(_o9184) == "table" and rawget(_o9184, 1)
    if type(_o9185) ~= "table" or rawget(_o9185, "isNull") or not rawget(_o9185, "species") then
      return nil
    end
    return _o9185
  end
  function _o8943.GetHealthPercent(_o9186, _o9187)
    local _o9188, _o9189 = tonumber(_o9187 and _o9187.hp), tonumber(_o9187 and _o9187.maxhp)
    if not _o9188 or not _o9189 or _o9189 <= 0 then
      return 100
    end
    return _o9188 / _o9189 * 100
  end
  function _o8943.GetMoveData(_o9190, _o9191)
    local _o9192 = _o9190:GetTools()
    if not _o9192 then
      return nil
    end
    local _o9193, _o9194 = pcall(_o9192.getMove, _o9191)
    return _o9193 and type(_o9194) == "table" and _o9194 or nil
  end
  function _o8943.EstimateDamage(_o9195, _o9196, _o9197, _o9198, _o9199, _o9200, _o9201)
    local _o9202 = tonumber(_o9199 and _o9199.basePower) or 0
    if _o9198.category == "Status" or _o9202 <= 0 then
      return 0
    end
    local _o9203, _o9204 = tonumber(_o9196.level) or 50, _o9198.category == "Physical"
    local _o9205, _o9206, _o9207 = type(_o9196.baseStats) == "table" and _o9196.baseStats[_o9204 and 2 or 4] or 80, type(_o9197.baseStats) == "table" and _o9197.baseStats[_o9204 and 3 or 5] or 80, tonumber(_o9197.level) or _o9203
    local _o9208, _o9209 = (2 * _o9205 + 31) * _o9203 / 100 + 5, (2 * _o9206 + 31) * _o9207 / 100 + 5
    local _o9210 = (2 * _o9203 / 5 + 2) * _o9202 * _o9208 / _o9209 / 50 + 2
    if _o9201 and type(_o9196.types) == "table" then
      for _o9211, _o9212 in ipairs(_o9196.types) do
        if _o9195:TypeName(_o9212) == _o9195:TypeName(_o9198.type) then
          _o9210 = _o9210 * 1.5
          break
        end
      end
    end
    if _o9200 then
      _o9210 = _o9210 * _o9195:TypeEffectiveness(_o9198.type, _o9197.types)
    end
    return _o9210
  end
  function _o8943.GetUsableMoves(_o9213, _o9214, _o9215)
    local _o9216, _o9217, _o9218 = type(_o9214) == "table" and type(_o9214.active) == "table" and _o9214.active[1], type(_o9215) == "table" and type(_o9215.moves) == "table" and _o9215.moves or {}, {}
    if type(_o9216) ~= "table" or type(_o9216.moves) ~= "table" then
      return _o9218
    end
    for _o9219, _o9220 in ipairs(_o9216.moves) do
      if type(_o9220) == "table" and not _o9220.disabled and (tonumber(_o9220.pp) or 0) > 0 then
        table.insert(_o9218, {Index = _o9219, Move = _o9220, Data = _o9213:GetMoveData(_o9220.id) or _o9217[_o9219]})
      end
    end
    return _o9218
  end
  function _o8943.GetEncounterParts(_o9221, _o9222)
    local _o9223 = _o9221:GetModules()
    local _o9224 = _o9223 and _o9223.DataManager.currentChunk
    local _o9225, _o9226 = type(_o9224) == "table" and _o9224.map, {}
    if typeof(_o9225) ~= "Instance" then
      return _o9226
    end
    for _o9227, _o9228 in ipairs(_o9225:GetDescendants()) do
      if _o9228:IsA("BasePart") and _o9228.Name == _o9222 then
        table.insert(_o9226, _o9228)
      end
    end
    return _o9226
  end
  function _o8943.GetNearestPart(_o9229, _o9230, _o9231, _o9232)
    local _o9233, _o9234 = math.huge
    for _o9235, _o9236 in ipairs(_o9230) do
      if _o9236.Parent and not _o9232[_o9236] then
        local _o9237 = (_o9236.Position - _o9231).Magnitude
        if _o9237 < _o9233 then
          _o9234, _o9233 = _o9236, _o9237
        end
      end
    end
    return _o9234, _o9233
  end
  function _o8943.GetPartsNear(_o9238, _o9239, _o9240, _o9241)
    local _o9242 = {}
    for _o9243, _o9244 in ipairs(_o9239) do
      if _o9244.Parent and (_o9244.Position - _o9240).Magnitude <= _o9241 then
        table.insert(_o9242, _o9244)
      end
    end
    return _o9242
  end
  function _o8943.GetStandPoint(_o9245, _o9246)
    return _o9246.Position + Vector3.new(0, _o9246.Size.Y / 2 + 3, 0)
  end
  function _o8943.GetPartyLevels(_o9247)
    local _o9248, _o9249 = _o9247:Get("PDS", "getParty")
    local _o9250 = {}
    if _o9248 and type(_o9249) == "table" then
      for _o9251, _o9252 in ipairs(_o9249) do
        if not _o9252.egg then
          _o9250[_o9251] = tonumber(_o9252.level) or 0
        end
      end
    end
    return _o9250
  end
  function _o8943.ChooseTrainee(_o9253, _o9254, _o9255, _o9256)
    local _o9257, _o9258, _o9259 = {}, math.huge
    if (_o9254[1] or math.huge) < _o9255 and (not _o9256 or _o9256 == "Current Level") then
      return 1
    end
    if not _o9256 then
      return nil
    end
    for _o9260 = 1, 6 do
      local _o9261 = _o9254[_o9260]
      if _o9261 and _o9261 < _o9255 then
        table.insert(_o9257, _o9260)
        if _o9261 < _o9258 then
          _o9259, _o9258 = _o9260, _o9261
        end
      end
    end
    if _o9256 == "Random" then
      return #_o9257 > 0 and _o9257[math.random(#_o9257)] or nil
    elseif _o9256 == "Lowest Level" then
      return _o9259
    end
    return _o9257[1]
  end
  function _o8943.SetPartyLead(_o9262, _o9263)
    local _o9264, _o9265 = _o9262:Get("PDS", "getParty")
    if not _o9264 or type(_o9265) ~= "table" or not _o9265[_o9263] then
      return false
    end
    local _o9266 = {_o9263}
    for _o9267 = 1, #_o9265 do
      if _o9267 ~= _o9263 then
        table.insert(_o9266, _o9267)
      end
    end
    return (_o9262:Post("PDS", "rearrangeParty", _o9266))
  end
  function _o8943.GetLowestHealthPercent(_o9268)
    local _o9269, _o9270 = _o9268:Get("PDS", "getParty")
    local _o9271 = 100
    if _o9269 and type(_o9270) == "table" then
      for _o9272, _o9273 in ipairs(_o9270) do
        local _o9274, _o9275 = tonumber(_o9273.hp), tonumber(_o9273.maxhp)
        if not _o9273.egg and _o9274 and _o9275 and _o9275 > 0 then
          _o9271 = math.min(_o9271, _o9274 / _o9275 * 100)
        end
      end
    end
    return _o9271
  end
  function _o8943.GetLearnMovePrompt(_o9276, _o9277)
    if type(_o9277) ~= "string" or not _o9277:find("^%[[Yy]/[Nn]%]") then
      return nil
    end
    if _o9277:find("deleted and replaced with", 1, true) then
      return "Replace"
    elseif _o9277:find("Give up on learning", 1, true) then
      return "GiveUp"
    end
    return nil
  end
  function _o8943.FindEvolutionCancel(_o9278)
    local _o9279 = _o9278:GetModules()
    local _o9280 = _o9279 and rawget(_o9279.Utilities, "frontGui")
    local _o9281 = typeof(_o9280) == "Instance" and _o9280:FindFirstChild("CancelButton", true)
    if not _o9281 then
      return nil
    end
    return _o9281:IsA("GuiButton") and _o9281 or _o9281:FindFirstChildWhichIsA("GuiButton", true)
  end
  function _o8943.GetModuleEnvs(_o9282, _o9283)
    local _o9284 = {}
    for _o9285, _o9286 in pairs(getgc(false)) do
      if type(_o9286) == "function" and islclosure(_o9286) then
        local _o9287 = (debug.info(_o9286, "s") or ""):match("([%w_]+)$")
        if _o9287 and _o9283[_o9287] then
          local _o9288, _o9289 = pcall(getfenv, _o9286)
          if _o9288 and type(_o9289) == "table" and _o9289 ~= getfenv() then
            _o9284[_o9289] = _o9287
          end
        end
      end
    end
    return _o9284
  end
  function _o8943.IsPrompt(_o9290, _o9291)
    return type(_o9291) == "string" and _o9291:find("^%[[Yy]/[Nn]%]") ~= nil
  end
  function _o8943.IsSwitchPrompt(_o9292, _o9293)
    return _o9292:IsPrompt(_o9293) and _o9293:find("Will you switch your Pokemon?", 1, true) ~= nil
  end
  function _o8943.ChooseForcedSwitch(_o9294, _o9295, _o9296)
    local _o9297, _o9298 = 0
    for _o9299, _o9300 in pairs(_o9295) do
      if _o9299 ~= _o9296 and _o9300 > _o9297 then
        _o9298, _o9297 = _o9299, _o9300
      end
    end
    return _o9298
  end
  function _o8943.ChooseAttack(_o9301, _o9302, _o9303, _o9304, _o9305)
    local _o9306, _o9307, _o9308 = tonumber(_o9304.hp) or math.huge, -math.huge
    for _o9309, _o9310 in ipairs(_o9302) do
      local _o9311, _o9312 = _o9301:EstimateDamage(_o9303, _o9304, _o9310.Move, _o9310.Data, _o9305.UseTypes, _o9305.UseStab), tonumber(_o9310.Data and _o9310.Data.accuracy) or 100
      local _o9313 = _o9311
      if _o9305.UseAccuracy then
        _o9313 = _o9313 * math.min(_o9312, 100) / 100
      end
      if _o9311 <= 0 then
        _o9313 = _o9305.AvoidStatus and -1000000 or -1
      elseif _o9305.ConservePP and _o9311 >= _o9306 then
        _o9313 = 1000000 - _o9311 + (_o9310.Move.pp or 0)
      end
      if _o9313 > _o9307 then
        _o9308, _o9307 = _o9310, _o9313
      end
    end
    return _o9308
  end
  function _o8943.GetBallCounts(_o9314)
    local _o9315, _o9316 = _o9314:Get("PDS", "getBagPouch", 3)
    local _o9317 = {}
    if _o9315 and type(_o9316) == "table" then
      for _o9318, _o9319 in ipairs(_o9316) do
        if type(_o9319) == "table" and type(_o9319.id) == "string" then
          _o9317[_o9319.id] = tonumber(_o9319.qty) or 0
        end
      end
    end
    if next(_o9317) == nil then
      local _o9320, _o9321 = _o9314:Get("PDS", "returnPokeballs")
      for _o9322, _o9323 in ipairs(_o9320 and type(_o9321) == "table" and type(_o9321[1]) == "table" and _o9321[1] or {}) do
        if type(_o9323) == "table" and type(_o9323.id) == "string" then
          _o9317[_o9323.id] = tonumber(_o9323.qty or _o9323.quantity) or 1
        end
      end
    end
    return _o9317
  end
  function _o8943.PickBall(_o9324, _o9325, _o9326)
    if (_o9325[_o9326] or 0) > 0 then
      return _o9326
    end
    for _o9327, _o9328 in ipairs(_o9324.BallNames) do
      local _o9329 = _o9324.BallIds[_o9328]
      if _o9329 ~= "masterball" and (_o9325[_o9329] or 0) > 0 then
        return _o9329
      end
    end
    for _o9330, _o9331 in pairs(_o9325) do
      if _o9330 ~= "masterball" and _o9330:find("ball$") and _o9331 > 0 then
        return _o9330
      end
    end
    return nil
  end
  function _o8943.GetPartySummaries(_o9332)
    local _o9333, _o9334 = _o9332:Get("PDS", "getParty")
    local _o9335 = {}
    if not _o9333 or type(_o9334) ~= "table" then
      return _o9335
    end
    for _o9336, _o9337 in ipairs(_o9334) do
      local _o9338, _o9339 = _o9332:Get("PDS", "getPokemonSummary", _o9336)
      if not _o9338 or type(_o9339) ~= "table" then
        _o9338, _o9339 = _o9332:Get("PDS", "getMonsterSummary", _o9336)
      end
      if _o9338 and type(_o9339) == "table" and not _o9337.egg then
        _o9335[_o9336] = _o9339
      end
    end
    return _o9335
  end
  function _o8943.GetPartyHealth(_o9340)
    local _o9341, _o9342 = _o9340:Get("PDS", "getParty")
    local _o9343 = {}
    if _o9341 and type(_o9342) == "table" then
      for _o9344, _o9345 in ipairs(_o9342) do
        _o9343[_o9344] = tonumber(_o9345.hp) or 0
      end
    end
    return _o9343
  end
  function _o8943.MaxDamage(_o9346, _o9347, _o9348, _o9349)
    local _o9350 = tonumber(_o9348.basePower) or 0
    if _o9348.category == "Status" or _o9350 <= 1 then
      return nil
    end
    local _o9351, _o9352 = _o9348.category == "Physical", type(_o9347.stats) == "table" and _o9347.stats or {}
    local _o9353, _o9354 = tonumber(_o9352[_o9351 and 1 or 3]) or 300, tonumber(_o9347.level) or 100
    local _o9355, _o9356 = tonumber(_o9349.level) or _o9354, type(_o9349.baseStats) == "table" and tonumber(_o9349.baseStats[_o9351 and 3 or 5]) or 30
    local _o9357 = math.max(1, (2 * _o9356 * _o9355 / 100 + 5) * 0.90000000000000002)
    local _o9358, _o9359 = (2 * _o9354 / 5 + 2) * _o9350 * _o9353 / _o9357 / 50 + 2, 1
    for _o9360, _o9361 in pairs(type(_o9347.types) == "table" and _o9347.types or {}) do
      if _o9346:TypeName(_o9361) == _o9346:TypeName(_o9348.type) then
        _o9359 = 1.5
      end
    end
    local _o9362 = _o9346:TypeEffectiveness(_o9348.type, _o9349.types)
    if _o9362 == 0 then
      return nil
    end
    return _o9358 * _o9359 * _o9362 * 1.5 * 1.2 * (_o9346.MultiHitMoves[_o9346:NormalizeName(_o9348.name)] or 1)
  end
  function _o8943.ChooseSafeMove(_o9363, _o9364, _o9365, _o9366, _o9367)
    local _o9368, _o9369, _o9370 = tonumber(_o9365.hp) or 0, 0
    for _o9371, _o9372 in ipairs(type(_o9364.moves) == "table" and _o9364.moves or {}) do
      if (not _o9366 or _o9366[_o9371]) and (tonumber(_o9372.pp) or 1) > 0 then
        local _o9373
        if _o9363.NoKillMoves[_o9363:NormalizeName(_o9372.name)] then
          _o9373 = _o9367 and _o9368 > 1 and _o9368 - 1 or nil
        else
          local _o9374 = _o9363:MaxDamage(_o9364, _o9372, _o9365)
          _o9373 = _o9374 and _o9374 < _o9368 and _o9374 or nil
        end
        if _o9373 and _o9373 > _o9369 then
          _o9370, _o9369 = _o9371, _o9373
        end
      end
    end
    return _o9370, _o9369
  end
  function _o8943.FindSafeSwitch(_o9375, _o9376, _o9377, _o9378, _o9379, _o9380, _o9381)
    local _o9382, _o9383 = 0
    for _o9384, _o9385 in pairs(_o9376) do
      if _o9384 ~= _o9378 and not _o9380[_o9384] and (_o9377[_o9384] or 0) > 0 then
        local _o9386, _o9387 = _o9375:ChooseSafeMove(_o9385, _o9379, nil, _o9381)
        if _o9386 and _o9387 > _o9382 then
          _o9383, _o9382 = _o9384, _o9387
        end
      end
    end
    return _o9383
  end
  function _o8943.GetUsableIndexes(_o9388, _o9389)
    local _o9390, _o9391 = type(_o9389) == "table" and type(_o9389.active) == "table" and _o9389.active[1], {}
    for _o9392, _o9393 in ipairs(type(_o9390) == "table" and type(_o9390.moves) == "table" and _o9390.moves or {}) do
      _o9391[_o9392] = type(_o9393) == "table" and not _o9393.disabled and (tonumber(_o9393.pp) or 0) > 0
    end
    return _o9391
  end
  function _o8943.TryRun(_o9394, _o9395)
    local _o9396, _o9397 = _o9394:Get("BattleFunction", _o9395.battleId, "tryRun")
    return _o9396 and _o9397 ~= nil and _o9397 ~= false and _o9397 ~= "partial"
  end
  function _o8943.SubmitChoice(_o9398, _o9399, _o9400)
    _o9399.state = "idle"
    return _o9398:Post("BattleEvent", _o9399.battleId, "choose", "p1", {_o9400}, _o9398:GetRequestId(_o9399))
  end
  function _o8943.HealParty(_o9401)
    local _o9402 = _o9401:Get("PDS", "getPartyPokeBalls", true)
    if not _o9402 then
      return false
    end
    task.wait(0.5)
    _o9401:Get("PDS", "getPartyPokeBalls")
    return (_o9401:Get("PDS", "getPartyPokeBalls"))
  end
  function _o8943.GetBadgeCount(_o9403)
    local _o9404, _o9405 = _o9403:GetModules(), 0
    for _o9406, _o9407 in pairs(_o9404 and type(_o9404.PlayerData.badges) == "table" and _o9404.PlayerData.badges or {}) do
      if _o9407 then
        _o9405 = _o9405 + 1
      end
    end
    return _o9405
  end
  function _o8943.GetTrainers(_o9408, _o9409)
    local _o9410 = _o9408:GetModules()
    local _o9411, _o9412 = _o9410 and _o9410.DataManager.currentChunk, {}
    if type(_o9411) ~= "table" or type(_o9411.battles) ~= "table" or typeof(_o9411.map) ~= "Instance" then
      return _o9412
    end
    for _o9413, _o9414 in ipairs(_o9411.map:GetDescendants()) do
      if _o9414.Name == "#Battle" and _o9414:IsA("ValueBase") and _o9414.Parent:FindFirstChild("HumanoidRootPart") then
        local _o9415 = _o9411.battles[tostring(_o9414.Value)] or _o9411.battles[_o9414.Value]
        if type(_o9415) == "table" and (not _o9409 or _o9409[_o9415.Name]) then
          table.insert(_o9412, {Num = _o9414.Value, Trainer = _o9415, Model = _o9414.Parent})
        end
      end
    end
    table.sort(_o9412, function(_o9416, _o9417)
      return _o9416.Num < _o9417.Num
    end)
    return _o9412
  end
  function _o8943.IsTrainerBeaten(_o9418, _o9419)
    local _o9420 = _o9418:GetModules()
    return _o9420 ~= nil and _o9420.BitBuffer.GetBit(_o9420.PlayerData.defeatedTrainers, _o9419) == true
  end
  function _o8943.StartTrainerBattle(_o9421, _o9422)
    local _o9423 = _o9421:GetModules()
    if not _o9423 or _o9423.Battle.currentBattle then
      return false
    end
    _o9422.Trainer.num = _o9422.Num
    local _o9424, _o9425, _o9426 = _o8959(_o9423.Battle.doTrainerBattle, _o9423.Battle, {trainer = _o9422.Trainer, trainerModel = _o9422.Model})
    if _o9424 and _o9425 == true then
      _o9421:MarkTrainerBeaten(_o9422.Num)
    end
    return _o9424 and _o9425 == true, _o9426
  end
  function _o8943.MarkTrainerBeaten(_o9427, _o9428)
    local _o9429 = _o9427:GetModules()
    return _o9429 ~= nil and pcall(function()
      _o9429.PlayerData.defeatedTrainers = _o9429.BitBuffer.SetBit(_o9429.PlayerData.defeatedTrainers, _o9428, true)
    end)
  end
  function _o8943.BuildTrainerParams(_o9430, _o9431)
    local _o9432 = _o9430:GetModules()
    local _o9433 = _o9432 and _o9432.DataManager.currentChunk
    if type(_o9433) ~= "table" then
      return nil
    end
    local _o9434 = type(_o9433.topRoom) == "function" and _o9433:topRoom()
    return {battleType = 1, trainerId = _o9431, chunkId = _o9433.id, regionId = type(_o9433.currentRegion) == "table" and _o9433.currentRegion.Name or nil, roomId = type(_o9434) == "table" and _o9434.id or nil, expShare = _o9432.PlayerData.expShareOn, isDay = _o9432.DataManager.isDay, nnalp = false}
  end
  function _o8943.ReadTrainerEvent(_o9435, _o9436, _o9437, _o9438, _o9439)
    if (_o9436 == "update" or _o9436 == "winupdate") and type(_o9437) == "table" then
      local _o9440
      for _o9441, _o9442 in ipairs(_o9437) do
        local _o9443, _o9444 = type(_o9442) == "string" and _o9442:match("^|win|(%d)"), type(_o9442) == "string" and _o9442:match("^|evolve|p1%a?: ([^|]+)")
        if _o9443 then
          _o9440 = _o9440 or {}
          _o9440.Outcome = _o9443 == "1" and "Won" or "Lost"
        elseif _o9444 then
          _o9440 = _o9440 or {}
          _o9440.Evolutions = _o9440.Evolutions or {}
          table.insert(_o9440.Evolutions, _o9444)
        end
      end
      return _o9440
    end
    if _o9436 ~= "request" or type(_o9438) ~= "table" then
      return nil
    end
    _o9435:HarvestMoveData(_o9438, _o9439)
    local _o9445, _o9446 = tonumber(_o9438.rqid), type(_o9438.active) == "table" and _o9438.active[1]
    if not _o9445 then
      return nil
    end
    if _o9438.requestType == "move" then
      return {RequestId = _o9445, Move = _o9435:ChooseRaidMove(_o9438, _o9439, {}), Active = type(_o9446) == "table" and tonumber(_o9446.index) or nil}
    elseif _o9438.requestType == "switch" and _o9438.foeAboutToSendOut then
      return {RequestId = _o9445, Pass = true}
    elseif _o9438.requestType == "switch" then
      return {RequestId = _o9445, ForcedSwitch = true}
    end
    return nil
  end
  function _o8943.ChooseHealthySlot(_o9447, _o9448, _o9449)
    for _o9450, _o9451 in ipairs(_o9448) do
      if _o9451 > 0 and not _o9449[_o9450] then
        return _o9450
      end
    end
    return nil
  end
  function _o8943.AcceptEvolution(_o9452, _o9453, _o9454)
    local _o9455
    for _o9456, _o9457 in ipairs(_o9452:GetParty()) do
      if _o9457.name == _o9454 or _o9457.species == _o9454 then
        _o9455 = _o9456
        break
      end
    end
    local _o9458, _o9459 = _o9452:Get("BattleFunction", _o9453, "getEvolutionData", _o9455)
    local _o9460 = _o9458 and type(_o9459) == "table" and type(_o9459.evo) == "table" and _o9459.evo.decisionId
    if not _o9460 then
      return false
    end
    return (_o9452:Get("PDS", "makeDecision", _o9460, true))
  end
  function _o8943.SaveGame(_o9461)
    local _o9462 = _o9461:GetModules()
    if not _o9462 then
      return false
    end
    local _o9463 = _o8959(function()
      if _o9462.PlayerData.save then
        _o9462.PlayerData:save()
      end
      if _o9462.saveGame then
        _o9462.saveGame()
      end
    end)
    _o9461:RestoreControls()
    return _o9463
  end
  function _o8943.SetFastForward(_o9464, _o9465)
    local _o9466 = _o9464:GetModules()
    return _o9466 and pcall(function()
      _o9466.Menu.options.fastForward = _o9465
    end)
  end
  function _o8943.SetBattleFastForward(_o9467, _o9468)
    local _o9469 = _o9467:GetCurrentBattle()
    if type(_o9469) == "table" and _o9469.fastForward ~= _o9468 then
      _o9469.fastForward = _o9468
    end
  end
  function _o8943.GetChatSpeeds(_o9470)
    if _o8954 ~= nil then
      return _o8954 or nil
    end
    _o8954 = false
    for _o9471, _o9472 in pairs(getgc(false)) do
      if type(_o9472) == "function" and islclosure(_o9472) and (debug.info(_o9472, "s") or ""):find("NPCChat", 1, true) then
        for _o9473, _o9474 in pairs(debug.getupvalues(_o9472)) do
          if type(_o9474) == "table" and (rawlen(_o9474) == 10 and rawget(_o9474, 1) == 0.25 and rawget(_o9474, 2) == 0.5 and rawget(_o9474, 4) == 1 or rawlen(_o9474) == 4 and rawget(_o9474, 1) == 1 and rawget(_o9474, 2) == 1.75 and rawget(_o9474, 4) == 4) then
            _o8954 = _o9474
            return _o9474
          end
        end
      end
    end
    return nil
  end
  function _o8943.SnapshotChatSpeed(_o9475)
    local _o9476, _o9477 = _o9475:GetModules(), _o9475:GetChatSpeeds()
    return {Speeds = _o9477 and table.clone(_o9477), Speed = _o9476 and rawget(_o9476.NPCChat, "speed")}
  end
  function _o8943.ApplyChatSpeed(_o9478, _o9479, _o9480)
    local _o9481, _o9482 = _o9478:GetModules(), _o9478:GetChatSpeeds()
    if _o9482 then
      for _o9483 = 1, #_o9482 do
        _o9482[_o9483] = _o9480
      end
    end
    if _o9481 and type(_o9479.Speed) == "number" then
      _o9481.NPCChat.speed = _o9479.Speed * _o9480
    end
  end
  function _o8943.RestoreChatSpeed(_o9484, _o9485)
    local _o9486, _o9487 = _o9484:GetModules(), _o9484:GetChatSpeeds()
    if _o9487 and _o9485.Speeds then
      for _o9488, _o9489 in ipairs(_o9485.Speeds) do
        _o9487[_o9488] = _o9489
      end
    end
    if _o9486 and type(_o9485.Speed) == "number" then
      _o9486.NPCChat.speed = _o9485.Speed
    end
  end
  function _o8943.GetTextSkip(_o9490)
    local _o9491 = _o9490:GetModules()
    return _o9491 and _o9491.Menu.options.tSkip
  end
  function _o8943.SetTextSkip(_o9492, _o9493)
    local _o9494 = _o9492:GetModules()
    if _o9494 then
      _o9494.Menu.options.tSkip = _o9493
    end
  end
  function _o8943.IsChatAwaitingAdvance(_o9495)
    local _o9496 = _o9495:GetModules()
    if not _o9496 then
      return false
    end
    local _o9497 = _o9496.NPCChat
    local _o9498 = rawget(_o9497, "continueIcon")
    if typeof(_o9498) == "Instance" then
      return _o9498.Visible and _o9498:IsDescendantOf(game)
    end
    local _o9499, _o9500 = pcall(function()
      return _o9497.chatBox.gui
    end)
    if not _o9499 or typeof(_o9500) ~= "Instance" or not _o9500:IsDescendantOf(game) then
      return false
    end
    for _o9501, _o9502 in ipairs(_o9500:GetChildren()) do
      if _o9502:IsA("ImageLabel") and _o9502.Visible and (_o9502.Image == "rbxassetid://6607849828" or _o9502.Image == "rbxassetid://2668806888") then
        return true
      end
    end
    return false
  end
  function _o8943.AdvanceChat(_o9503)
    local _o9504 = _o9503:GetModules()
    return _o9504 and _o8959(_o9504.NPCChat.AdvanceSignal.fire, _o9504.NPCChat.AdvanceSignal) or false
  end
  function _o8943.SetDayTime(_o9505, _o9506)
    local _o9507 = _o9505:GetModules()
    if not _o9507 then
      return false
    end
    _o9507.DataManager.isDay = _o9506
    Services.Lighting.ClockTime = _o9506 and 14 or 0
    return true
  end
  function _o8943.LoadChunk(_o9508, _o9509, _o9510)
    local _o9511 = _o9508:GetModules()
    if not _o9511 then
      return false, "Game modules not found"
    elseif _o9508.ChunkLoadKicks[game.GameId] and _o9509 ~= _o9508:GetCurrentChunkId() then
      return false, "This copy kicks for loading other areas, walk there instead."
    end
    local _o9512 = {}
    for _o9513, _o9514 in ipairs(Services.Workspace:GetChildren()) do
      if _o9514.Name == _o9509 then
        _o9512[_o9514] = true
      end
    end
    if not _o8959(_o9511.DataManager.loadChunk, _o9511.DataManager, _o9509) then
      return false, "Chunk failed to load"
    end
    if _o9510 then
      _o8959(_o9511.Menu.options.getUnstuck, _o9511.Menu.options, true)
    end
    _o9508:RestoreControls()
    return true, nil, _o9512
  end
  function _o8943.ClearStaleChunk(_o9515, _o9516, _o9517)
    for _o9518, _o9519 in ipairs(Services.Workspace:GetChildren()) do
      if _o9519.Name == _o9516 and not _o9517[_o9519] then
        for _o9520 in pairs(_o9517) do
          pcall(_o9520.Destroy, _o9520)
        end
        return true
      end
    end
    return false
  end
  function _o8943.ParseStats(_o9521, _o9522, _o9523, _o9524)
    local _o9525, _o9526 = {}, 0
    for _o9527 in string.gmatch(_o9522 or "", "[^,%s]+") do
      _o9526 = _o9526 + 1
      if _o9526 > 6 then
        break
      end
      _o9525[_o9526] = math.clamp(math.floor(tonumber(_o9527) or _o9523), 0, _o9524)
    end
    for _o9528 = _o9526 + 1, 6 do
      _o9525[_o9528] = _o9523
    end
    return _o9525
  end
  function _o8943.ParseMoves(_o9529, _o9530)
    local _o9531 = {}
    for _o9532 in string.gmatch(_o9530 or "", "[^,]+") do
      local _o9533 = _o9532:gsub("%s+", ""):lower()
      if _o9533 ~= "" and #_o9531 < 4 then
        table.insert(_o9531, {id = _o9533})
      end
    end
    if #_o9531 == 0 then
      _o9531[1] = {id = _o8947[1]}
    end
    return _o9531
  end
  function _o8943.RandomStats(_o9534, _o9535)
    local _o9536 = {}
    for _o9537 = 1, 6 do
      _o9536[_o9537] = math.random(0, _o9535)
    end
    return _o9536
  end
  function _o8943.BuildSpawnSpec(_o9538, _o9539)
    local _o9540 = {name = _o9539.Name ~= "" and _o9539.Name or "Eelektross", level = _o9539.Level, nature = _o9539.Nature, item = _o9539.Item, shiny = _o9539.Shiny, hiddenAbility = _o9539.HiddenAbility, egg = _o9539.Egg, untradable = _o9539.Untradable, ivs = _o9538:ParseStats(_o9539.Ivs, 31, 31), evs = _o9538:ParseStats(_o9539.Evs, 0, 252), moves = _o9538:ParseMoves(_o9539.Moves)}
    if _o9539.Forme ~= "" then
      _o9540.forme = _o9539.Forme
    end
    if _o9539.Nickname ~= "" then
      _o9540.nickname = _o9539.Nickname
    end
    if _o9539.Happiness then
      _o9540.happiness = _o9539.Happiness
    end
    if _o9539.Pokerus then
      _o9540.pokerus = true
    end
    return _o9540
  end
  function _o8943.DescribeSpec(_o9541, _o9542)
    local _o9543 = {}
    for _o9544, _o9545 in ipairs(_o9542.moves) do
      _o9543[_o9544] = _o9545.id
    end
    return string.format("name=%s forme=%s level=%d nature=%d item=%s\nshiny=%s hidden=%s egg=%s untradable=%s\nivs=%s\nevs=%s\nmoves=%s", _o9542.name, tostring(_o9542.forme or "none"), _o9542.level, _o9542.nature, tostring(_o9542.item), tostring(_o9542.shiny), tostring(_o9542.hiddenAbility), tostring(_o9542.egg), tostring(_o9542.untradable), table.concat(_o9542.ivs, ","), table.concat(_o9542.evs, ","), table.concat(_o9543, ","))
  end
  function _o8943.ResolveSpawnEndpoint(_o9546, _o9547)
    local _o9548 = _o9546:GetGamemode() == "spawner"
    if _o9547 == "Auto" then
      return not _o9548 and _o9546:IsAdmin() and "SpawnPoke" or "SpawnPoke3"
    end
    if _o9547 == "SpawnPoke" and _o9546:SupportsEndpoint("GetPerms") and not _o9546:IsAdmin() then
      return nil, "SpawnPoke is the admin panel's endpoint and kicks non-admins here. Use Auto or SpawnPoke3."
    end
    return _o9547
  end
  function _o8943.SpawnPokemon(_o9549, _o9550, _o9551)
    local _o9552, _o9553 = _o9549:ResolveSpawnEndpoint(_o9551)
    if not _o9552 then
      return false, _o9553
    end
    local _o9554, _o9555, _o9556 = table.clone(_o9550), nil, nil
    if _o9552 == "SpawnPoke" and _o9549:SupportsEndpoint("SpawnPoke") == true then
      _o9554.ot = _o9554.ot or 38658
      _o9555, _o9556 = _o9549:Get("PDS", _o9552, _o9554, "")
    else
      _o9555, _o9556 = _o9549:Get("PDS", _o9552, _o9554)
    end
    return _o9555 and _o9556 ~= false, _o9556
  end
  function _o8943.CanSpawnExtras(_o9557)
    return _o9557:GetGamemode() == "spawner" or _o9557:IsAdmin()
  end
  function _o8943.SpawnItem(_o9558, _o9559, _o9560)
    local _o9561 = {itemid = _o9559, quantity = _o9560}
    if _o9558:GetGamemode() == "spawner" then
      return _o9558:Get("PDS", "SpawnItem1", _o9561)
    elseif _o9558:IsAdmin() then
      return _o9558:Get("PDS", "SpawnItem", _o9561, "")
    end
    return false, "Item spawning needs a Spawner save or admin."
  end
  function _o8943.SpawnCurrency(_o9562, _o9563, _o9564)
    local _o9565 = {currency = _o9563, quantity = _o9564}
    if _o9562:GetGamemode() == "spawner" then
      return _o9562:Get("PDS", "SpawnCurrency1", _o9565)
    elseif _o9562:IsAdmin() then
      return _o9562:Get("PDS", "SpawnCurrency", _o9565, "")
    end
    return false, "Currency spawning needs a Spawner save or admin."
  end
  function _o8943.ReadPartySlot(_o9566, _o9567)
    local _o9568, _o9569 = _o9566:Get("PDS", "getParty")
    if _o9568 and type(_o9569) == "table" and type(_o9569[_o9567]) == "table" then
      return _o9569[_o9567]
    end
    local _o9570 = _o9566:GetModules()
    local _o9571 = _o9570 and _o9570.PlayerData.party
    return type(_o9571) == "table" and type(_o9571[_o9567]) == "table" and _o9571[_o9567] or nil
  end
  local function _o9572(_o9573, ...)
    for _o9574, _o9575 in ipairs({...}) do
      local _o9576 = _o9573[_o9575]
      if _o9576 ~= nil and _o9576 ~= "" then
        return _o9576
      end
    end
    return nil
  end
  function _o8943.BuildSpecFromRecord(_o9577, _o9578)
    local _o9579 = _o9572(_o9578, "species", "monsterName", "pokeName", "name")
    if not _o9579 then
      return nil
    end
    local _o9580, _o9581 = {}, _o9572(_o9578, "evs", "ev", "EVs")
    for _o9582 = 1, 6 do
      _o9580[_o9582] = type(_o9581) == "table" and tonumber(_o9581[_o9582] or _o9581[_o8946[_o9582]]) or 0
    end
    local _o9583, _o9584 = {}, _o9572(_o9578, "moves", "moveSet", "attacks")
    if type(_o9584) == "table" then
      for _o9585 = 1, 4 do
        local _o9586 = _o9584[_o9585]
        local _o9587 = type(_o9586) == "table" and (_o9586.id or _o9586.move or _o9586.name) or _o9586
        if type(_o9587) == "string" and _o9587 ~= "" then
          table.insert(_o9583, {id = _o9587:gsub("%s+", ""):lower()})
        end
      end
    end
    if #_o9583 == 0 then
      for _o9588, _o9589 in ipairs(_o8947) do
        _o9583[_o9588] = {id = _o9589}
      end
    end
    local _o9590 = _o9572(_o9578, "item", "heldItem", "helditem")
    if type(_o9590) == "table" then
      _o9590 = _o9590.name or _o9590.id
    end
    local _o9591, _o9592 = {name = tostring(_o9579), level = tonumber(_o9572(_o9578, "level", "lvl")) or 100, nature = tonumber(_o9572(_o9578, "nature")) or 1, item = _o9590 and tostring(_o9590) or "", shiny = _o9572(_o9578, "shiny") and true or false, hiddenAbility = _o9572(_o9578, "hiddenAbility", "hiddenability") and true or false, egg = false, untradable = false, ivs = _o9577:RandomStats(31), evs = _o9580, moves = _o9583}, _o9572(_o9578, "forme", "form")
    if _o9592 then
      _o9591.forme = tostring(_o9592)
    end
    return _o9591
  end
  function _o8943.DupeBagItems(_o9593, _o9594)
    _o9593:Get("PDS", "openPC")
    for _o9595, _o9596 in ipairs(_o9594) do
      _o9593:Get("PDS", "cPC", "takeItem", _o9596)
    end
  end
  function _o8943.ParseSlots(_o9597, _o9598, _o9599)
    local _o9600 = {}
    for _o9601 in string.gmatch(_o9598 or "", "%d+") do
      local _o9602 = tonumber(_o9601)
      if _o9602 >= 1 and _o9602 <= _o9599 then
        table.insert(_o9600, _o9602)
      end
    end
    return _o9600
  end
  function _o8943.GiveTix(_o9603, _o9604)
    if _o9603:CanSpawnExtras() then
      local _o9605, _o9606 = _o9603:SpawnCurrency("Tix", _o9604)
      if _o9605 and _o9606 ~= false then
        return true
      end
    end
    return _o9603:Get("PDS", "Arcade23", "alolan", _o9604)
  end
  function _o8943.GetArcadeShop(_o9607)
    local _o9608, _o9609 = _o9607:Get("PDS", "getShop", "arcade")
    local _o9610, _o9611 = {}, {}
    for _o9612, _o9613 in ipairs(_o9608 and type(_o9609) == "table" and _o9609 or {}) do
      local _o9614 = type(_o9613) == "table" and _o9613[1]
      if type(_o9614) == "string" and not _o9611[_o9607:NormalizeName(_o9614)] then
        table.insert(_o9610, _o9614)
        _o9611[_o9607:NormalizeName(_o9614)] = _o9612
      end
    end
    return _o9610, _o9611
  end
  function _o8943.BuyArcadeItem(_o9615, _o9616, _o9617)
    local _o9618, _o9619 = _o9615:GetArcadeShop()
    local _o9620 = _o9619[_o9615:NormalizeName(_o9616)] or _o9615.ArcadeItemIds[_o9616]
    if not _o9620 or not _o9615:Get("PDS", "tMaxBuy", _o9620) then
      return false
    end
    local _o9621 = _o9615:Get("PDS", "buyWithTix", _o9620, _o9617)
    _o9615:Get("PDS", "getShop", "arcade")
    return _o9621
  end
  function _o8943.SellItem(_o9622, _o9623, _o9624)
    local _o9625, _o9626 = _o9622:Get("PDS", "sellItem", _o9623, _o9624)
    if _o9625 and _o9626 == false then
      _o9625, _o9626 = _o9622:Get("PDS", "sellItem", _o9622:NormalizeName(_o9623), _o9624)
    end
    return _o9625 and _o9626 ~= false
  end
  function _o8943.PurchaseRoPower(_o9627, _o9628)
    return _o9627:Post("PDS", "purchaseRoPower", _o9628, 1)
  end
  function _o8943.BuyRoPower(_o9629, _o9630, _o9631)
    local _o9632 = _o9629.RoPowerOffers[_o9630]
    if not _o9632 then
      return false, "Unknown RoPower."
    end
    if _o9629:SupportsEndpoint("buyRopower") == true then
      if not _o9632.Endpoint then
        return false, _o9630 .. " can't be bought with money in this copy."
      end
      local _o9633, _o9634 = _o9629:Get("PDS", _o9632.Endpoint)
      if not _o9633 then
        return false, tostring(_o9634)
      elseif _o9634 == "active" then
        return false, _o9630 .. " is already active."
      elseif _o9634 == "nm" then
        return false, "Not enough money for " .. _o9630 .. "."
      elseif _o9634 == "unavailable" then
        return false, "RoPowers couldn't be loaded, try again."
      end
      _o9629:SaveGame()
      return true, "Bought " .. _o9630 .. "."
    end
    if not _o9632.Group then
      return false, _o9630 .. " isn't sold in this copy."
    end
    if not _o9631 then
      return false, _o9630 .. " costs Robux in this copy, turn on Allow Robux Purchases to get the prompt."
    end
    _o9629:Post("PDS", "purchaseRoPower", _o9632.Group, _o9632.Tier or 1)
    return true, "Opened the Robux prompt for " .. _o9630 .. "."
  end
  function _o8943.UsesDaycareView(_o9635)
    return _o9635:SupportsEndpoint("getDaycareView") == true
  end
  function _o8943.GetDaycareView(_o9636)
    local _o9637, _o9638 = _o9636:Get("PDS", "getDaycareView")
    if _o9637 and type(_o9638) == "table" and _o9638.ok then
      return _o9638, _o9638.message
    end
    return nil, _o9637 and type(_o9638) == "table" and _o9638.message or "The daycare didn't answer."
  end
  function _o8943.DaycareHasEgg(_o9639)
    if _o9639:UsesDaycareView() then
      local _o9640, _o9641 = _o9639:GetDaycareView()
      return _o9640 ~= nil and type(_o9640.eggs) == "table" and #_o9640.eggs > 0, _o9641
    end
    if _o9639:SupportsEndpoint("getDCInfo") == true then
      local _o9642, _o9643 = _o9639:Get("PDS", "getDCInfo")
      local _o9644 = _o9642 and type(_o9643) == "table" and tonumber(_o9643.ec) or 0
      return _o9644 > 0, _o9642 and type(_o9643) == "table" and string.format("%d egg(s) waiting.", _o9644) or "The daycare didn't answer."
    end
    local _o9645 = _o9639:GetModules()
    return _o9645 and _o9645.PlayerData.daycareManHasEgg and true or false
  end
  function _o8943.TakeDaycareEgg(_o9646)
    if _o9646:UsesDaycareView() then
      local _o9647, _o9648 = _o9646:GetDaycareView()
      local _o9649 = {}
      for _o9650, _o9651 in ipairs(_o9647 and _o9647.eggs or {}) do
        table.insert(_o9649, {id = _o9651.id, choice = "keep"})
      end
      if #_o9649 == 0 then
        return false, _o9647 and "No eggs are waiting." or _o9648
      end
      local _o9652, _o9653 = _o9646:Get("PDS", "finishDaycareEggs", _o9649, _o9647.revision)
      return _o9652 and type(_o9653) == "table" and _o9653.ok and true or false, type(_o9653) == "table" and _o9653.message or nil
    end
    if _o9646:SupportsEndpoint("getDCInfo") == true then
      local _o9654 = 0
      for _o9655 = 1, 3 do
        local _o9656, _o9657 = _o9646:Get("PDS", "takeEgg")
        if not _o9656 or type(_o9657) ~= "table" then
          break
        end
        _o9654 = _o9654 + 1
        if (tonumber(_o9657.left) or 0) <= 0 then
          break
        end
      end
      return _o9654 > 0, string.format("Took %d egg(s).", _o9654)
    end
    return _o9646:Get("PDS", "takeEgg")
  end
  function _o8943.ChangeDaycareParent(_o9658, _o9659, _o9660, _o9661)
    if type(_o9660) ~= "table" then
      return false, "Nothing in that slot."
    end
    local _o9662, _o9663 = _o9658:Get("PDS", "changeDaycareParent", _o9659, _o9660.slot, _o9660.token, _o9661, _o9660.price)
    return _o9662 and type(_o9663) == "table" and _o9663.ok and true or false, type(_o9663) == "table" and _o9663.message or nil
  end
  function _o8943.LeaveDaycarePokemon(_o9664, _o9665)
    if _o9664:UsesDaycareView() then
      local _o9666, _o9667 = _o9664:GetDaycareView()
      if not _o9666 then
        return false, _o9667
      end
      for _o9668, _o9669 in ipairs(_o9666.party or {}) do
        if _o9669.slot == _o9665 or _o9669.slot == nil and _o9668 == _o9665 then
          return _o9664:ChangeDaycareParent("deposit", _o9669, _o9666.revision)
        end
      end
      return false, "That party slot can't be left at the daycare."
    end
    return _o9664:Get("PDS", "leaveDCPokemon", _o9665)
  end
  function _o8943.TakeDaycarePokemon(_o9670, _o9671)
    if _o9670:UsesDaycareView() then
      local _o9672, _o9673 = _o9670:GetDaycareView()
      if not _o9672 then
        return false, _o9673
      end
      return _o9670:ChangeDaycareParent("withdraw", _o9672.parents and _o9672.parents[_o9671], _o9672.revision)
    end
    return _o9670:Get("PDS", "takeDCPokemon", _o9671)
  end
  function _o8943.IsAtDaycare(_o9674)
    return _o9674:GetCurrentChunkId() == _o9674.DaycareChunk
  end
  function _o8943.IsChatOpen(_o9675)
    local _o9676 = Utility:GetPlayer().PlayerGui:FindFirstChild("FrontGui")
    return _o9676 ~= nil and _o9676:FindFirstChild("ChatBox") ~= nil
  end
  function _o8943.OpenShop(_o9677, _o9678)
    local _o9679 = _o9677:GetModules()
    if not _o9679 then
      return false
    end
    local _o9680, _o9681 = _o9679.Menu, _o9677.ShopOpeners[_o9678] or {"shop"}
    local _o9683 = _o8959(function()
      local _o9682 = _o9680[_o9681[1]]
      _o9682:open(_o9681[2])
    end)
    pcall(function()
      _o9679.MasterControl.WalkEnabled = true
    end)
    return _o9683
  end
  function _o8943.OpenPC(_o9684)
    local _o9685 = _o9684:GetModules()
    return _o9685 and _o8959(_o9685.Menu.pc.bootUp, _o9685.Menu.pc)
  end
  function _o8943.ClaimLegacyRaid(_o9686, _o9687)
    return _o9686:Get("PDS", "getRaidDenRewards", _o9687)
  end
  function _o8943.PreviewRaidDen(_o9688, _o9689)
    local _o9690, _o9691 = _o9688:Get("PDS", "getRaidDenData", nil, nil, _o9689)
    if _o9690 and type(_o9691) == "table" and _o9691.Key then
      return _o9691
    end
    return nil
  end
  function _o8943.ClaimRaidKey(_o9692, _o9693, _o9694)
    local _o9695 = table.clone(_o9693)
    _o9695.genEncounter = _o9694
    _o9692:Get("BattleFunction", "new", _o9695)
    task.wait(0.5)
    local _o9696, _o9697 = _o9692:Get("PDS", "generateRewards", _o9694)
    task.wait(0.29999999999999999)
    _o9692:Get("PDS", "claimRewards", _o9694)
    return _o9696 and _o9697 or nil
  end
  function _o8943.FormatRewardList(_o9698, _o9699)
    local _o9700 = {}
    if type(_o9699) == "table" then
      for _o9701, _o9702 in ipairs(_o9699) do
        if type(_o9702) == "table" and _o9702.display then
          table.insert(_o9700, tostring(_o9702.display) .. " x" .. tostring(_o9702.quantity or 1))
        elseif type(_o9702) == "table" and type(_o9702.item) == "table" and _o9702.item.name then
          table.insert(_o9700, tostring(_o9702.item.name) .. " x" .. tostring(_o9702.amount or 1))
        end
      end
    end
    return #_o9700 > 0 and table.concat(_o9700, ", ") or "None"
  end
  function _o8943.BuildDmaxRaidParams(_o9703)
    local _o9704, _o9705, _o9706
    pcall(function()
      local _o9707 = _o9703:GetModules().DataManager
      local _o9708 = _o9707.currentChunk
      _o9706 = _o9707.isDay
      _o9704 = _o9708.id
      _o9705 = _o9708.currentRegion and _o9708.currentRegion.Name
    end)
    return {expShare = true, battleType = 4, isDark = true, isDay = _o9706 ~= false, chunkId = type(_o9704) == "string" and _o9704 or _o8948, battleSceneType = "DmaxV1", regionId = type(_o9705) == "string" and _o9705 or _o8949}
  end
  function _o8943.GetLeadMonsterName(_o9709)
    local _o9710 = _o9709:ReadPartySlot(1)
    local _o9711 = _o9710 and (_o9710.species or _o9710.speciesName or _o9710.name)
    return type(_o9711) == "string" and _o9711 ~= "" and _o9711 or _o8950
  end
  function _o8943.TypeEffectiveness(_o9712, _o9713, _o9714)
    local _o9715 = _o9712:TypeName(_o9713)
    local _o9716 = _o9715 and _o8945[_o9715]
    if not _o9716 or type(_o9714) ~= "table" then
      return 1
    end
    local _o9717 = 1
    for _o9718, _o9719 in ipairs(_o9714) do
      local _o9720 = _o9712:TypeName(_o9719)
      if _o9720 and _o9716[_o9720] then
        _o9717 = _o9717 * _o9716[_o9720]
      end
    end
    return _o9717
  end
  function _o8943.HarvestMoveData(_o9721, _o9722, _o9723)
    if type(_o9722) ~= "table" or type(_o9722.qData) ~= "table" then
      return
    end
    for _o9724, _o9725 in ipairs(_o9722.qData) do
      if type(_o9725) == "table" and _o9725[1] == "Move" and type(_o9725[3]) == "table" then
        local _o9726, _o9727 = tostring(_o9725[2]), tonumber(_o9725[3].basePower) or 0
        local _o9728 = _o9723[_o9726]
        if not _o9728 or _o9727 > _o9728.Power then
          _o9723[_o9726] = {Power = _o9727, Accuracy = tonumber(_o9725[3].accuracy) or 100}
        end
      end
    end
  end
  function _o8943.ChooseRaidMove(_o9729, _o9730, _o9731, _o9732)
    local _o9733 = type(_o9730.active) == "table" and _o9730.active[1]
    if type(_o9733) ~= "table" or type(_o9733.moves) ~= "table" then
      return 1
    end
    local _o9734, _o9735, _o9736 = type(_o9733.types) == "table" and _o9733.types or {}, 1, -math.huge
    for _o9737, _o9738 in ipairs(_o9733.moves) do
      if type(_o9738) == "table" and not _o9738.disabled and (tonumber(_o9738.pp) or 0) > 0 then
        local _o9739 = -1
        if _o9738.category ~= "Status" then
          local _o9740, _o9741 = _o9731[tostring(_o9738.id)], 1
          for _o9742, _o9743 in ipairs(_o9734) do
            if _o9729:TypeName(_o9743) == _o9729:TypeName(_o9738.type) then
              _o9741 = 1.5
              break
            end
          end
          _o9739 = (_o9740 and _o9740.Power or 40) * _o9729:TypeEffectiveness(_o9738.type, _o9732) * _o9741 * (math.min(_o9740 and _o9740.Accuracy or 100, 100) / 100)
        end
        if _o9739 > _o9736 then
          _o9735, _o9736 = _o9737, _o9739
        end
      end
    end
    return _o9735
  end
  function _o8943.BattleLineOutcome(_o9744, _o9745)
    if type(_o9745) ~= "string" or not _o9745:find("|", 1, true) then
      return nil
    end
    local _o9746 = {}
    for _o9747 in (_o9745 .. "|"):gmatch("([^|]*)|") do
      table.insert(_o9746, _o9747)
    end
    local _o9748 = (_o9746[2] or ""):lower()
    if _o9748 == "win" then
      return "Won"
    end
    if _o9748 == "faint" then
      local _o9749 = (_o9746[3] or ""):match("p(%d)")
      return _o9749 == "1" and "Lost" or _o9749 == "2" and "Won" or nil
    end
    return nil
  end
  function _o8943.ReadRaidEvent(_o9750, _o9751, _o9752, _o9753, _o9754, _o9755)
    if _o9751 == "update" and type(_o9752) == "table" then
      for _o9756, _o9757 in ipairs(_o9752) do
        local _o9758 = _o9750:BattleLineOutcome(_o9757)
        if _o9758 == "Lost" then
          return {Outcome = "Lost"}
        elseif _o9758 == "Won" then
          return {BossDown = true}
        end
      end
      return nil
    end
    if _o9751 ~= "request" or type(_o9753) ~= "table" then
      return nil
    end
    _o9750:HarvestMoveData(_o9753, _o9754)
    local _o9759 = tonumber(_o9753.rqid)
    if not _o9759 then
      return nil
    end
    if _o9753.requestType == "move" then
      return {RequestId = _o9759, Move = _o9750:ChooseRaidMove(_o9753, _o9754, _o9755)}
    elseif _o9753.requestType == "switch" then
      return {RequestId = _o9759, Outcome = "Lost"}
    elseif _o9753.requestType == "raidChoice" then
      return {RequestId = _o9759, RaidChoice = true}
    end
    return {RequestId = _o9759, Outcome = "Won"}
  end
  function _o8943.CreateRaid(_o9760)
    return _o9760:Get("PDS", "createRaid")
  end
  function _o8943.QuitRaid(_o9761)
    return _o9761:Get("PDS", "quitRaid")
  end
  function _o8943.GetParty(_o9762)
    local _o9763, _o9764 = _o9762:Get("PDS", "getParty")
    return _o9763 and type(_o9764) == "table" and _o9764 or {}
  end
  function _o8943.ParseRaid(_o9765, _o9766)
    local _o9767 = type(_o9766.Monster) == "table" and _o9766.Monster or {}
    local _o9768, _o9769 = type(_o9767.data) == "table" and _o9767.data or {}, {}
    for _o9770, _o9771 in ipairs(type(_o9766.Rewards) == "table" and _o9766.Rewards or {}) do
      local _o9772 = type(_o9771) == "table" and (type(_o9771.item) == "table" and _o9771.item.name or _o9771.display)
      if _o9772 then
        table.insert(_o9769, {Name = tostring(_o9772), Amount = tonumber(_o9771.amount or _o9771.quantity) or 1})
      end
    end
    return {Species = tostring(_o9768.species or "Unknown"), Forme = _o9768.forme, Level = tonumber(_o9767.level), Types = type(_o9768.types) == "table" and _o9768.types or {}, Stars = tonumber(_o9766.Stars) or 1, Rare = _o9766.Rariety == "Rare" or _o9766.Rarity == "Rare", Shiny = _o9767.shiny and true or false, Alpha = _o9767.alpha and true or false, HiddenAbility = _o9767.hiddenAbility and true or false, Gmax = _o9767.gmaxFactor and true or false, Rewards = _o9769}
  end
  function _o8943.RaidMatches(_o9773, _o9774, _o9775)
    if _o9774.Stars < _o9775.MinStars or _o9775.RareOnly and not _o9774.Rare or _o9775.ShinyOnly and not _o9774.Shiny then
      return false
    end
    if next(_o9775.Bosses) and not _o9773:MatchesTargets({Species = _o9774.Species}, _o9775.Bosses, {Name = true}) then
      return false
    end
    if next(_o9775.Rewards) then
      for _o9776, _o9777 in ipairs(_o9774.Rewards) do
        local _o9778 = _o9773:NormalizeName(_o9777.Name)
        for _o9779 in pairs(_o9775.Rewards) do
          if _o9778:find(_o9779, 1, true) then
            return true
          end
        end
      end
      return false
    end
    return true
  end
  function _o8943.FormatRaidInfo(_o9780, _o9781)
    local _o9782 = {}
    for _o9783, _o9784 in ipairs({{_o9781.Rare, "Rare"}, {_o9781.Shiny, "Shiny"}, {_o9781.Alpha, "Alpha"}, {_o9781.Gmax, "Gmax"}, {_o9781.HiddenAbility, "HA"}}) do
      if _o9784[1] then
        table.insert(_o9782, _o9784[2])
      end
    end
    local _o9785 = {}
    for _o9786, _o9787 in ipairs(_o9781.Rewards) do
      table.insert(_o9785, _o9787.Name .. " x" .. _o9787.Amount)
    end
    return string.format("%d* %s%s%s (%s)\nRewards: %s", _o9781.Stars, #_o9782 > 0 and table.concat(_o9782, " ") .. " " or "", _o9781.Species, _o9781.Level and " Lv" .. _o9781.Level or "", _o9088(_o9781.Types), #_o9785 > 0 and table.concat(_o9785, ", ") or "None")
  end
  function _o8943.FormatRaidStats(_o9788, _o9789)
    return string.format("Raids: %d\nWon: %d  Lost: %d  Failed: %d\nCaptured: %d\nRerolls: %d", _o9789.Fought, _o9789.Won, _o9789.Lost, _o9789.Failed, _o9789.Captured, _o9789.Rerolls)
  end
  function _o8943.ScoreRaidFighter(_o9790, _o9791, _o9792)
    local _o9793 = 0
    for _o9794, _o9795 in ipairs(type(_o9791) == "table" and type(_o9791.moves) == "table" and _o9791.moves or {}) do
      local _o9796 = tonumber(_o9795.basePower) or 0
      if _o9795.category ~= "Status" and _o9796 > 1 then
        local _o9797 = 1
        for _o9798, _o9799 in pairs(type(_o9791.types) == "table" and _o9791.types or {}) do
          if _o9790:TypeName(_o9799) == _o9790:TypeName(_o9795.type) then
            _o9797 = 1.5
          end
        end
        _o9793 = math.max(_o9793, _o9796 * _o9797 * _o9790:TypeEffectiveness(_o9795.type, _o9792))
      end
    end
    return _o9793 * (tonumber(_o9791 and _o9791.level) or 50) / 100
  end
  function _o8943.ChooseRaidFighter(_o9800, _o9801, _o9802, _o9803, _o9804)
    local _o9805, _o9806 = -math.huge
    for _o9807, _o9808 in ipairs(_o9801) do
      if type(_o9808) == "table" and not _o9808.egg and (tonumber(_o9808.hp) or 1) > 0 then
        local _o9809 = -_o9807
        if _o9804 == "Highest Level" then
          _o9809 = tonumber(_o9808.level) or 0
        elseif _o9804 == "Best Matchup" then
          _o9809 = _o9800:ScoreRaidFighter(_o9802[_o9807], _o9803)
        end
        if _o9809 > _o9805 then
          _o9806, _o9805 = _o9807, _o9809
        end
      end
    end
    return _o9806, _o9806 and tostring(_o9801[_o9806].species or _o9801[_o9806].name)
  end
  function _o8943.GetRaidTier(_o9810)
    local _o9811 = _o9810:GetModules()
    local _o9812 = _o9811 and _o9811.PlayerData.badges
    local _o9813 = type(_o9812) == "table" and #_o9812 or 0
    return _o9813 < 2 and 1 or _o9813 < 4 and 2 or _o9813 < 6 and 3 or _o9813 < 8 and 4 or 5
  end
  function _o8943.FindRaidDens(_o9814)
    local _o9815 = {}
    for _o9816, _o9817 in ipairs(Services.Workspace:GetDescendants()) do
      if _o9817.Name == "MaxDen" and _o9817:IsA("Model") and _o9817:FindFirstChild("Den") then
        table.insert(_o9815, _o9817)
      end
    end
    return _o9815
  end
  function _o8943.GetNearestDen(_o9818, _o9819, _o9820)
    local _o9821, _o9822 = math.huge
    for _o9823, _o9824 in ipairs(_o9819) do
      local _o9825 = (_o9824.Den.Position - _o9820).Magnitude
      if _o9825 < _o9821 then
        _o9822, _o9821 = _o9824, _o9825
      end
    end
    return _o9822, _o9821
  end
  function _o8943.OpenDen(_o9826, _o9827)
    local _o9828 = _o9826:GetModules()
    local _o9829 = _o9828 and _o8992(_o9828, "RaidPortals")
    local _o9830 = not _o9829 and _o9828 and _o8992(_o9828, "MaxRaid")
    if _o9830 and type(_o9830.OnDenClicked) == "function" and not _o9830.isOpen then
      return _o8959(function()
        _o9830:OnDenClicked(_o9827.Main.Position, _o9827, select(2, _o9826:Get("PDS", "getPseudoEncounter")))
      end)
    end
    if not _o9829 or _o9829.isOpen then
      return false
    end
    return _o8959(_o9829.OnDenClicked, _o9829, _o9827)
  end
  function _o8943.CreateDenHighlight(_o9831, _o9832, _o9833)
    local _o9834 = Instance.new("Highlight")
    _o9834.Adornee = _o9832
    _o9834.FillTransparency = 0.59999999999999998
    _o9834.OutlineTransparency = 0
    _o9834.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    _o9834.Parent = _o9833
    return _o9834
  end
  function _o8943.BuildRaidPayload(_o9835, _o9836, _o9837, _o9838, _o9839)
    local _o9840, _o9841 = _o9835:NormalizeName(_o9836.Species), {}
    for _o9842, _o9843 in ipairs(_o9836.Rewards) do
      table.insert(_o9841, _o9843.Name .. " x" .. _o9843.Amount)
    end
    local _o9844, _o9845, _o9846 = Webhook:CreateEmbed({Author = Webhook:GetAuthor("Pokemon Brick Bronze"), Title = string.format("%d* %s%s Raid %s", _o9836.Stars, _o9836.Shiny and "Shiny " or "", _o9836.Species, _o9837), Color = (_o9837 == "Won" or _o9837 == "Captured") and 65280 or 16729156, Thumbnail = string.format("https://play.pokemonshowdown.com/sprites/%s/%s.gif", _o9836.Shiny and "ani-shiny" or "ani", _o9840), Fields = {Webhook:CreateField("Outcome", "```" .. _o9837 .. "```", true), Webhook:CreateField("Stars", "```" .. tostring(_o9836.Stars) .. "```", true), Webhook:CreateField("Rare", "```" .. tostring(_o9836.Rare) .. "```", true), Webhook:CreateField("Rewards", "```" .. (#_o9841 > 0 and table.concat(_o9841, "\n") or "None") .. "```", false), Webhook:CreateField("Session", "```" .. _o9835:FormatRaidStats(_o9838) .. "```", false)}}), Webhook:BuildMentionContent(_o9839)
    return {content = _o9845, allowed_mentions = _o9846, embeds = {_o9844}}
  end
  function _o8943.GetBattleEventHandler(_o9847)
    local _o9848
    pcall(function()
      local _o9849 = _o9847:GetModules().Network.bindEvent
      for _o9850, _o9851 in pairs(debug.getupvalues(_o9849)) do
        if type(_o9851) == "table" then
          _o9848 = rawget(_o9851, "BattleEvent")
          break
        end
      end
    end)
    return _o9848
  end
  function _o8943.BindBattleEvent(_o9852, _o9853)
    local _o9854 = _o9852:GetModules()
    return _o9854 and pcall(_o9854.Network.bindEvent, _o9854.Network, "BattleEvent", _o9853)
  end
  function _o8943.FindItemBalls(_o9855)
    local _o9856 = _o9855:GetModules()
    local _o9857 = _o9856 and _o9856.DataManager.currentChunk
    local _o9858, _o9859 = type(_o9857) == "table" and typeof(_o9857.map) == "Instance" and _o9857.map or Services.Workspace, {}
    for _o9860, _o9861 in ipairs(_o9858:GetDescendants()) do
      if _o9861.Name == "ItemId" and _o9861:IsA("ValueBase") then
        local _o9862 = _o9861.Parent
        local _o9863 = _o9862 and _o9862:FindFirstChild("Top")
        if _o9863 and _o9863:IsA("BasePart") and _o9863.Transparency < 1 and _o9862:FindFirstChild("Hinge") then
          table.insert(_o9859, _o9862)
        end
      end
    end
    return _o9859
  end
  function _o8943.GetTouchPart(_o9864, _o9865)
    return _o9865:FindFirstChild("Top") or _o9865:FindFirstChild("Main")
  end
  function _o8943.FindItemPromptButton(_o9866)
    local _o9867 = _o9866:GetModules()
    local _o9868 = _o9867 and rawget(_o9867.Utilities, "gui")
    for _o9869, _o9870 in ipairs(typeof(_o9868) == "Instance" and _o9868:GetDescendants() or {}) do
      if _o9870:IsA("ImageButton") and _o9866.ItemPromptImages[_o9870.Image] then
        return _o9870
      end
    end
    return nil
  end
  function _o8943.PressButton(_o9871, _o9872)
    return _o8976(function()
      if firesignal then
        firesignal(_o9872.MouseButton1Click)
        return
      end
      for _o9873, _o9874 in ipairs(getconnections and getconnections(_o9872.MouseButton1Click) or {}) do
        pcall(_o9874.Fire, _o9874)
      end
    end)
  end
  function _o8943.TouchItemBall(_o9875, _o9876, _o9877)
    local _o9878 = _o9875:GetTouchPart(_o9876)
    if not _o9878 then
      return false
    end
    if getconnections and #getconnections(_o9878.Touched) == 0 then
      _o9877.CFrame = CFrame.new(_o9878.Position + Vector3.new(0, 3, 0))
      local _o9879 = os.clock() + 1.5
      repeat
        task.wait(0.10000000000000001)
        local _o9880 = _o9875:FindItemPromptButton()
        if _o9880 then
          if Services.UserInputService.KeyboardEnabled then
            Utility:SendKey("E", 0.050000000000000003)
            return true
          end
          return _o9875:PressButton(_o9880)
        end
      until os.clock() > _o9879
      return false
    end
    if firetouchinterest then
      firetouchinterest(_o9877, _o9878, 0)
      firetouchinterest(_o9877, _o9878, 1)
    else
      _o9877.CFrame = CFrame.new(_o9878.Position + Vector3.new(0, 3, 0))
    end
    return true
  end
  function _o8943.PostEggCycle(_o9881)
    return _o9881:Post("PDS", "completedEggCycle")
  end
  function _o8943.GetStampSpins(_o9882)
    local _o9883, _o9884 = _o9882:Get("PDS", "nSpins")
    return _o9883 and tonumber(_o9884) or 0
  end
  function _o8943.SpinForStamp(_o9885)
    local _o9886, _o9887 = _o9885:Get("PDS", "spinForStamp")
    return _o9886 and _o9887 ~= nil and _o9887 ~= false, _o9887
  end
  function _o8943.RedeemCode(_o9888, _o9889)
    if _o9888:SupportsEndpoint("checkCode") == false then
      return false, "This copy has no code redeeming."
    end
    _o9888:SaveGame()
    local _o9890, _o9891 = _o9888:Get("PDS", "checkCode", _o9889)
    _o9888:SaveGame()
    return _o9890 and _o9891 ~= nil, _o9890 and tostring(_o9891) or "The code request failed."
  end
  function _o8943.StartMoveService(_o9892, _o9893, _o9894)
    local _o9895, _o9896 = _o9892:Get("PDS", _o9893 == "Move Tutor" and "moveTutor" or "remindMove")
    if not _o9895 or type(_o9896) ~= "table" or not _o9896.d then
      return nil, nil, "The move service isn't available right now."
    end
    local _o9897, _o9898, _o9899 = _o9892:Get("PDS", "makeDecision", _o9896.d, _o9894)
    if not _o9897 or _o9899 == nil then
      return nil, nil, "No Pokemon in that party slot."
    elseif _o9899 == "eg" then
      return nil, nil, "That's an egg."
    elseif _o9899 == "nm" then
      return nil, nil, tostring(_o9898) .. " has no moves to learn here."
    elseif type(_o9899) ~= "table" then
      return nil, nil, tostring(_o9899)
    end
    return tostring(_o9898), _o9899, _o9896
  end
  function _o8943.GetLearnableMoveNames(_o9900, _o9901)
    local _o9902 = {}
    for _o9903, _o9904 in ipairs(type(_o9901) == "table" and type(_o9901.moves) == "table" and _o9901.moves or {}) do
      if type(_o9904) == "table" and _o9904.name then
        table.insert(_o9902, tostring(_o9904.name))
      end
    end
    return _o9902
  end
  function _o8943.FinishMoveService(_o9905, _o9906, _o9907, _o9908, _o9909)
    for _o9910, _o9911 in ipairs(_o9906.moves or {}) do
      if _o9911.name == _o9908 then
        local _o9912 = type(_o9906.known) == "table" and #_o9906.known or 4
        local _o9913 = _o9912 < 4 and _o9912 + 1 or math.clamp(_o9909, 1, 4)
        return (_o9905:Get("PDS", "makeDecision", _o9906.d, _o9907, _o9911.num, _o9913)), _o9913
      end
    end
    return false
  end
  function _o8943.StartMoveDeletion(_o9914, _o9915)
    local _o9916, _o9917, _o9918 = _o9914:Get("PDS", "deleteMove", _o9915)
    local _o9919 = {eg = "That's an egg.", ["0m"] = "That Pokemon knows no moves.", ["1m"] = "It only knows one move."}
    if not _o9916 or _o9918 == nil then
      return nil, nil, "No Pokemon in that party slot."
    elseif _o9919[_o9918] then
      return nil, nil, _o9919[_o9918]
    elseif type(_o9918) ~= "table" then
      return nil, nil, tostring(_o9918)
    end
    return tostring(_o9917), _o9918
  end
  function _o8943.FinishMoveDeletion(_o9920, _o9921, _o9922)
    local _o9923 = type(_o9921.moves) == "table" and _o9921.moves[_o9922]
    if not _o9923 then
      _o9920:Get("PDS", "makeDecision", _o9921.d, nil)
      return false
    end
    return (_o9920:Get("PDS", "makeDecision", _o9921.d, _o9922)), tostring(_o9923.name or _o9922)
  end
  function _o8943.UsesHyperTrainPanel(_o9924)
    local _o9925 = _o9924:GetModules()
    return _o9925 ~= nil and _o8992(_o9925, "HyperTrain") ~= nil and _o9924:SupportsEndpoint("trainMonster") ~= true
  end
  function _o8943.GetHyperTrainInfo(_o9926, _o9927)
    local _o9928, _o9929 = _o9926:Get("PDS", "getivs", _o9927)
    if not _o9928 or type(_o9929) ~= "table" or not _o9929.ok or type(_o9929.ivs) ~= "table" then
      return nil, type(_o9929) == "table" and _o9929.why == "egg" and "That's an egg." or "That Pokemon can't be trained right now."
    end
    return {Caps = tonumber(_o9929.caps) or 0, Ivs = _o9929.ivs}
  end
  function _o8943.HyperTrainPanel(_o9930, _o9931, _o9932, _o9933)
    local _o9934, _o9935 = _o9930:GetHyperTrainInfo(_o9931)
    if not _o9934 then
      return false, _o9935
    elseif _o9934.Caps < 1 then
      return false, "You have no Bottle Caps."
    end
    local _o9936, _o9937 = {}, {}
    for _o9938 = 1, 6 do
      _o9936[_o9938] = _o9934.Ivs[_o9938]
    end
    for _o9939, _o9940 in ipairs(_o9930.TrainingStats) do
      if table.find(_o9932, _o9940) and (tonumber(_o9936[_o9939]) or 0) < _o9933 and #_o9937 < _o9934.Caps then
        _o9936[_o9939] = _o9933
        table.insert(_o9937, _o9940)
      end
    end
    if #_o9937 == 0 then
      return false, "Those stats are already at the target IV."
    end
    local _o9941, _o9942 = _o9930:Get("PDS", "trainpokemon", _o9931, _o9936)
    if _o9941 and type(_o9942) == "table" and _o9942.ok then
      return true, "Trained " .. table.concat(_o9937, ", ") .. "."
    end
    return false, "The trainer refused, try again."
  end
  function _o8943.IsStatMaxed(_o9943, _o9944, _o9945)
    if _o9943:UsesHyperTrainPanel() then
      local _o9946, _o9947 = _o9943:GetHyperTrainInfo(_o9944), table.find(_o9943.TrainingStats, _o9945)
      if not _o9946 then
        return false
      end
      for _o9948 = 1, 6 do
        if (not _o9947 or _o9948 == _o9947) and (tonumber(_o9946.Ivs[_o9948]) or 0) < 31 then
          return false
        end
      end
      return true
    end
    local _o9949, _o9950 = _o9943:Get("PDS", "getivs", _o9944, _o9945)
    return _o9949 and _o9950 and true or false
  end
  function _o8943.HyperTrainStat(_o9951, _o9952, _o9953, _o9954)
    if _o9951:SupportsEndpoint("trainMonster") == true then
      return (_o9951:Get("PDS", "trainMonster", _o9952, _o9953, _o9954))
    end
    return (_o9951:Get("PDS", "trainpokemon", _o9952, _o9953, _o9954))
  end
  function _o8943.HyperTrainAll(_o9955, _o9956)
    return (_o9955:Get("PDS", "trainMonster", _o9956, "all"))
  end
  function _o8943.GetHiddenPowerType(_o9957, _o9958)
    local _o9959, _o9960 = _o9957:Get("PDS", "gethptype", _o9958)
    return _o9959 and _o9960 ~= nil and tostring(_o9960) or nil
  end
  function _o8943.FormatPartyStats(_o9961, _o9962, _o9963, _o9964)
    local _o9965 = {}
    for _o9966, _o9967 in ipairs(_o9962) do
      local _o9968 = _o9963[_o9966]
      if type(_o9967) == "table" and not _o9967.egg then
        local _o9969, _o9970 = {}, {}
        for _o9971 = 1, 6 do
          table.insert(_o9969, tostring(_o9968 and type(_o9968.ivs) == "table" and _o9968.ivs[_o9971] or "?"))
          table.insert(_o9970, tostring(_o9968 and type(_o9968.evs) == "table" and _o9968.evs[_o9971] or "?"))
        end
        table.insert(_o9965, string.format("%d. %s Lv%s%s\nIVs %s\nEVs %s", _o9966, tostring(_o9967.species or _o9967.name), tostring(_o9967.level or "?"), _o9964[_o9966] and "  HP " .. _o9964[_o9966] or "", table.concat(_o9969, "/"), table.concat(_o9970, "/")))
      end
    end
    return #_o9965 > 0 and table.concat(_o9965, "\n") or "No Pokemon in your party."
  end
  function _o8943.SetTeraType(_o9972, _o9973, _o9974)
    if _o9972:SupportsEndpoint("setTeraType") == false then
      return false, "This copy has no Tera types."
    end
    local _o9975, _o9976, _o9977 = _o9972:Get("PDS", "setTeraType", _o9973, _o9974)
    if _o9975 and _o9976 then
      return true, "Tera type set to " .. _o9974 .. "."
    end
    return false, _o9977 == "no_shard" and "You need a " .. _o9974 .. " Tera Shard." or "That Pokemon's Tera type can't change."
  end
  function _o8943.ChangeFurfrouTrim(_o9978, _o9979, _o9980)
    local _o9981, _o9982 = _o9978:Get("PDS", "checkFurfrou", _o9979)
    if not _o9981 or type(_o9982) ~= "table" or _o9982.f == 1 then
      return false, "That party slot isn't a Furfrou."
    end
    _o9978:Get("PDS", "changeForme", _o9979, _o9980)
    return true, "Furfrou trimmed to " .. _o9980 .. "."
  end
  function _o8943.ChangeDeoxysForm(_o9983, _o9984, _o9985)
    if _o9983:SupportsEndpoint("DeoxysChange") == true then
      local _o9986, _o9987 = _o9983:Get("PDS", "HasDeoxys")
      _o9987 = _o9986 and tonumber(_o9987) or 0
      if _o9987 <= 0 then
        return false, "You don't have a Deoxys."
      end
      local _o9988, _o9989 = _o9983:Get("PDS", "DeoxysChange", _o9985 == "Normal" and "Base" or _o9985, _o9987 > 1 and _o9984 or nil)
      return _o9988 and _o9989 and true or false, _o9988 and _o9989 and "Deoxys changed to " .. _o9985 .. " Forme." or "That party slot isn't a Deoxys."
    end
    local _o9990, _o9991 = _o9983:Get("PDS", "checkDeoxys", _o9984)
    if not _o9990 or type(_o9991) ~= "table" or _o9991.f == 1 then
      return false, "That party slot isn't a Deoxys."
    end
    _o9983:Get("PDS", "changeFormee", _o9984, _o9985)
    return true, "Deoxys changed to " .. _o9985 .. " Forme."
  end
  function _o8943.GetHoverboards(_o9992)
    local _o9993, _o9994 = {}, {}
    local _o9997, _o9998, _o9999 = function(_o9995, _o9996)
      if type(_o9995) == "string" and _o9995 ~= "" and not table.find(_o9993, _o9995) then
        table.insert(_o9993, _o9995)
        _o9994[_o9995] = _o9996 or nil
      end
    end, _o9992:Get("PDS", "getHBList")
    for _o10000, _o10001 in ipairs(_o9998 and type(_o9999) == "table" and _o9999 or {}) do
      for _o10002, _o10003 in ipairs(type(_o10001) == "table" and _o10001 or {}) do
        _o9997(type(_o10003) == "table" and (_o10003.name or _o10003.Name) or _o10003, _o10000 > 1)
      end
    end
    local _o10004 = _o9992:GetModules()
    local _o10005 = _o10004 and _o10004.DataManager.currentChunk
    for _o10006, _o10007 in pairs(type(_o10005) == "table" and type(_o10005.rooms) == "table" and _o10005.rooms or {}) do
      for _o10008, _o10009 in ipairs(typeof(_o10007) == "Instance" and {_o10007:FindFirstChild("BasicBoards"), _o10007:FindFirstChild("PaidBoards")} or {}) do
        for _o10010, _o10011 in ipairs(_o10009:GetChildren()) do
          _o9997(_o10011.Name, _o10009.Name == "PaidBoards")
        end
      end
    end
    for _o10012, _o10013 in ipairs(_o9992.BasicBoardNames) do
      _o9997(_o10013, false)
    end
    local _o10014, _o10015 = _o9992:Get("PDS", "OwnedBoards")
    for _o10016, _o10017 in ipairs(_o10014 and type(_o10015) == "table" and _o10015 or {}) do
      _o9997(_o10017, _o10017:sub(1, 6) ~= "Basic ")
    end
    return _o9993, _o9994
  end
  function _o8943.EquipHoverboard(_o10018, _o10019, _o10020)
    if _o10020 then
      local _o10021, _o10022 = _o10018:Get("PDS", "ownsHoverboard", _o10019)
      if not _o10021 or not _o10022 then
        return false, "You don't own the " .. _o10019 .. " board."
      end
    end
    local _o10023 = _o10018:Get("PDS", "setHoverboard", _o10019)
    return _o10023, _o10023 and "Equipped the " .. _o10019 .. " board." or "The board couldn't be equipped."
  end
  function _o8943.DigCell(_o10024, _o10025, _o10026, _o10027)
    return _o8976(_o10025.ClickedGrid, _o10025, _o10026, _o10027)
  end
  function _o8943.FindMiningSession(_o10028)
    for _o10029, _o10030 in pairs(getgc(true)) do
      if typeof(_o10030) == "table" and type(rawget(_o10030, "BuriedItems")) == "table" and type(rawget(_o10030, "Grid")) == "table" and rawget(_o10030, "hBuf") then
        return _o10030
      end
    end
    return nil
  end
  function _o8943.GetNextMiningCell(_o10031, _o10032)
    local _o10033, _o10034 = math.huge
    for _o10035, _o10036 in pairs(_o10032.BuriedItems or {}) do
      if type(_o10036) == "table" and not _o10036.Obtained and not _o10036.IsIron and _o10036.Position and _o10036.Size then
        for _o10037 = 1, _o10036.Size.X do
          for _o10038 = 1, _o10036.Size.Y do
            local _o10039, _o10040 = _o10036.Position.X - 1 + _o10037, _o10036.Position.Y - 1 + _o10038
            local _o10041 = _o10032.Grid[_o10039]
            local _o10042, _o10043 = _o10041 and _o10041[_o10040] or 0, not _o10036.OccupiedSlots or _o10036.OccupiedSlots[_o10038] and _o10036.OccupiedSlots[_o10038][_o10037]
            if _o10043 and _o10042 > 0 and _o10042 < _o10033 then
              _o10034, _o10033 = Vector2.new(_o10039, _o10040), _o10042
            end
          end
        end
      end
    end
    return _o10034
  end
  function _o8943.ChangeSilvallyType(_o10044, _o10045, _o10046)
    if _o10044:SupportsEndpoint("checkSilvally") ~= true then
      return false, "This copy has no Silvally changer."
    end
    local _o10047, _o10048 = _o10044:Get("PDS", "checkSilvally", _o10045)
    if not _o10047 or type(_o10048) ~= "table" or _o10048.f ~= 2 then
      return false, "That party slot isn't a Silvally."
    end
    _o10044:Get("PDS", "changeFormeee", _o10045, _o10046)
    return true, "Silvally is now " .. _o10046 .. " type."
  end
  function _o8943.GetHoneyState(_o10049)
    local _o10050 = _o10049:GetModules()
    if not _o10050 then
      return nil
    end
    local _o10051 = _o10050.PlayerData.honey
    if type(_o10051) ~= "table" then
      local _o10052, _o10053 = _o10049:Get("PDS", "getHoneyData")
      if _o10052 and type(_o10053) == "table" then
        _o10050.PlayerData.honey = _o10053
        _o10051 = _o10053
      end
    end
    if type(_o10051) ~= "table" then
      return nil
    end
    return {Has = _o10051.has and true or false, Status = tonumber(_o10051.status) or 0, CanGet = _o10051.canget and true or false}
  end
  function _o8943.ClaimDailyHoney(_o10054)
    local _o10055 = _o10054:GetModules()
    local _o10056 = _o10055 and _o10055.PlayerData.honey
    if type(_o10056) ~= "table" or not _o10056.canget then
      return false
    end
    local _o10057 = _o10054:Get("PDS", "getHoney")
    if _o10057 then
      _o10056.canget = false
      _o10056.has = true
    end
    return _o10057
  end
  function _o8943.SlatherHoney(_o10058)
    local _o10059 = _o10058:GetModules()
    if _o10059 and type(_o10059.PlayerData.honey) == "table" then
      _o10059.PlayerData.honey.status = 1
    end
    return _o10058:Post("PDS", "slatherHoney")
  end
  function _o8943.FindHoneyTree(_o10060)
    local _o10061 = _o10060:GetModules()
    local _o10062 = _o10061 and _o10061.DataManager.currentChunk
    local _o10063 = type(_o10062) == "table" and _o10062.id == "chunk15" and typeof(_o10062.map) == "Instance" and _o10062.map
    return _o10063 and _o10063:FindFirstChild("HoneyTree", true) or nil
  end
  function _o8943.StartHoneyBattle(_o10064)
    local _o10065, _o10066 = _o10064:GetModules(), _o10064:GetRegionData()
    if not (_o10065 and _o10066 and _o10066.HoneyTree) then
      return false
    end
    if type(_o10065.PlayerData.honey) == "table" then
      _o10065.PlayerData.honey.status = 0
    end
    return _o10064:StartWildBattle(_o10066.HoneyTree, nil, false)
  end
  function _o8943.FindBerryTrees(_o10067, _o10068)
    local _o10069 = _o10067:GetModules()
    local _o10070 = _o10069 and _o10069.DataManager.currentChunk
    local _o10071, _o10072 = type(_o10070) == "table" and typeof(_o10070.map) == "Instance" and _o10070.map, {}
    for _o10073, _o10074 in ipairs(_o10071 and _o10071:GetDescendants() or {}) do
      if _o10068[_o10074.Name] and _o10074:FindFirstChild("berries") then
        table.insert(_o10072, _o10074)
      end
    end
    return _o10072
  end
  function _o8943.PickBerry(_o10075, _o10076)
    local _o10077, _o10078 = _o10075:Get("PDS", "pickberry", _o10076.Name)
    if _o10077 and _o10078 then
      pcall(function()
        _o10076.berries:Destroy()
      end)
    end
    return _o10077 and _o10078 and true or false
  end
  function _o8943.FindStarFragments(_o10079)
    local _o10080 = _o10079:GetModules()
    local _o10081 = _o10080 and _o10080.DataManager.currentChunk
    local _o10082, _o10083 = type(_o10081) == "table" and typeof(_o10081.map) == "Instance" and _o10081.map, {}
    for _o10084, _o10085 in ipairs(_o10082 and _o10082:GetChildren() or {}) do
      if _o10085.Name == "starfrag" and _o10085:FindFirstChild("Main") then
        table.insert(_o10083, _o10085)
      end
    end
    return _o10083
  end
  function _o8943.GetSpeciesNumber(_o10086, _o10087)
    local _o10088 = _o10086:GetModules()
    local _o10089, _o10090 = pcall(_o10088.DataManager.getData, _o10088.DataManager, "Pokedex", _o10086:NormalizeName(_o10087))
    return _o10089 and type(_o10090) == "table" and tonumber(_o10090.num) or nil
  end
  function _o8943.GetChainInfo(_o10091, _o10092)
    if _o10091:SupportsEndpoint("getChainInfo") == false and _o10091:SupportsEndpoint("getPokemonChain") == true then
      local _o10093, _o10094 = type(_o10092) == "string" and _o10092 ~= "" and _o10091:GetSpeciesNumber(_o10092), 0
      if _o10093 then
        local _o10095, _o10096 = _o10091:Get("PDS", "getPokemonChain", _o10093)
        _o10094 = _o10095 and tonumber(_o10096) or 0
      end
      return {Species = _o10093 and _o10092 or nil, Chain = _o10094}
    end
    local _o10097 = _o10091:GetModules()
    local _o10098, _o10099, _o10100, _o10101, _o10102 = _o10097 and _o8992(_o10097, "Chaining") and _o10097.Chaining.chainData, _o10091:Get("PDS", "getChainInfo")
    return {Species = type(_o10098) == "table" and type(_o10098[1]) == "string" and _o10098[1] ~= "" and _o10098[1] or nil, Chain = type(_o10098) == "table" and tonumber(_o10098[3]) or 0, Shiny = _o10099 and _o10100 or nil, Alpha = _o10099 and _o10101 or nil, HiddenAbility = _o10099 and _o10102 or nil}
  end
  function _o8943.FormatChainInfo(_o10103, _o10104)
    local _o10105 = string.format("Chain: %s x%d", tostring(_o10104.Species or "None"), _o10104.Chain)
    if _o10104.Shiny ~= nil then
      _o10105 = _o10105 .. string.format("\nShiny: %s%%\nAlpha: %s%%\nHidden Ability: %s%%", tostring(_o10104.Shiny), tostring(_o10104.Alpha or "?"), tostring(_o10104.HiddenAbility or "?"))
    end
    return _o10105
  end
  function _o8943.BuildEncounterPayload(_o10106, _o10107, _o10108, _o10109, _o10110)
    local _o10111 = _o10106:NormalizeName(_o10107.Species)
    if _o10111:find("nidoran", 1, true) then
      _o10111 = _o10107.Gender == "Female" and "nidoranf" or "nidoranm"
    end
    local _o10112, _o10113, _o10114 = Webhook:CreateEmbed({Author = Webhook:GetAuthor("Pokemon Brick Bronze"), Title = (_o10107.Shiny and "Shiny " or "") .. _o10107.Species .. " Found", Color = not _o10108 and 8421504 or _o10107.Shiny and 16766720 or 65280, Thumbnail = string.format("https://play.pokemonshowdown.com/sprites/%s/%s.gif", _o10107.Shiny and "ani-shiny" or "ani", _o10111), Fields = {Webhook:CreateField("Encounters", "```" .. tostring(_o10109) .. "```", true), Webhook:CreateField("Level", "```" .. tostring(_o10107.Level) .. "```", true), Webhook:CreateField("Shiny", "```" .. tostring(_o10107.Shiny) .. "```", true), Webhook:CreateField("Gender", "```" .. _o10107.Gender .. "```", true), Webhook:CreateField("Types", "```" .. _o10107.Types .. "```", true), Webhook:CreateField("Chunk", "```" .. tostring(_o10106:GetCurrentChunkId() or "Unknown") .. "```", true)}}), Webhook:BuildMentionContent(_o10108 and _o10110)
    return {content = _o10113, allowed_mentions = _o10114, embeds = {_o10112}}
  end
  return _o8943
end
_o8148["Games/Pokemon Brick Bronze/Loader.lua"] = function(...)
  return function(_o10115)
    local _o10116 = {MainTabGroup = _o10115:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o10115:TabGroup({Name = "Inventory"}), ThirdTabGroup = _o10115:TabGroup({Name = "Player"}), FourthTabGroup = _o10115:TabGroup({Name = "Universal"}), FifthTabGroup = _o10115:TabGroup({Name = "Utilities"}), SixthTabGroup = _o10115:TabGroup({Name = "Settings"})}
    local _o10117 = {Encounters = _o10116.MainTabGroup:Tab({Name = "Encounters", Image = "rbxassetid://10709811110"}), Battle = _o10116.MainTabGroup:Tab({Name = "Battle", Image = "rbxassetid://10709818534"}), Raids = _o10116.MainTabGroup:Tab({Name = "Raids", Image = "rbxassetid://10734962068"}), Pokemon = _o10116.MainTabGroup:Tab({Name = "Pokemon", Image = "rbxassetid://114871615990572"}), Training = _o10116.SecondaryTabGroup:Tab({Name = "Training", Image = "rbxassetid://10747363465"}), Gathering = _o10116.SecondaryTabGroup:Tab({Name = "Gathering", Image = "rbxassetid://10734965572"}), Items = _o10116.SecondaryTabGroup:Tab({Name = "Items", Image = "rbxassetid://137142493417190"}), Market = _o10116.SecondaryTabGroup:Tab({Name = "Market", Image = "rbxassetid://96050865201089"}), Player = _o10116.ThirdTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o10116.ThirdTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o10116.ThirdTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o10116.FourthTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o10116.FourthTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o10116.FourthTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o10116.FifthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o10116.FifthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o10116.SixthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o10116.SixthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o10118 = {["Encounter Finder"] = _o10117.Encounters:Section({Side = "Left"}), ["Encounter Webhook"] = _o10117.Encounters:Section({Side = "Right"}), ["Repels"] = _o10117.Encounters:Section({Side = "Left"}), ["Faster Interact"] = _o10117.Encounters:Section({Side = "Right"}), ["Encounter Chains"] = _o10117.Encounters:Section({Side = "Right"}), ["Auto Battle"] = _o10117.Battle:Section({Side = "Left"}), ["Trainer Battles"] = _o10117.Battle:Section({Side = "Left"}), ["Battle Utility"] = _o10117.Battle:Section({Side = "Right"}), ["Pokemon Grinding"] = _o10117.Battle:Section({Side = "Right"}), ["Raid Battles"] = _o10117.Raids:Section({Side = "Left"}), ["Raid Dens"] = _o10117.Raids:Section({Side = "Right"}), ["Raid Rewards"] = _o10117.Raids:Section({Side = "Right"}), ["Pokemon Spawner"] = _o10117.Pokemon:Section({Side = "Left"}), ["Pokemon Duplicator"] = _o10117.Pokemon:Section({Side = "Right"}), ["Daycare"] = _o10117.Pokemon:Section({Side = "Right"}), ["Move Services"] = _o10117.Training:Section({Side = "Left"}), ["Stat Viewer"] = _o10117.Training:Section({Side = "Left"}), ["Hyper Training"] = _o10117.Training:Section({Side = "Right"}), ["Form Changes"] = _o10117.Training:Section({Side = "Right"}), ["Mining Assist"] = _o10117.Gathering:Section({Side = "Left"}), ["Item Collector"] = _o10117.Gathering:Section({Side = "Left"}), ["Tree Harvesting"] = _o10117.Gathering:Section({Side = "Right"}), ["Item Duplicator"] = _o10117.Items:Section({Side = "Left"}), ["Item Selling"] = _o10117.Items:Section({Side = "Right"}), ["Spawner Mode"] = _o10117.Items:Section({Side = "Right"}), ["Arcade"] = _o10117.Market:Section({Side = "Left"}), ["Codes & Stamps"] = _o10117.Market:Section({Side = "Left"}), ["Shop Access"] = _o10117.Market:Section({Side = "Right"}), ["RoPowers"] = _o10117.Market:Section({Side = "Right"}), ["Hoverboards"] = _o10117.Market:Section({Side = "Right"}), ["Client Movement"] = _o10117.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o10117.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o10117.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o10117.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Chunk Loader"] = _o10117.Teleport:Section({Side = "Left"}), ["Waypoints"] = _o10117.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Extrasensory Perception"] = _o10117.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o10117.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o10117.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o10117.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o10117.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o10117.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o10117.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o10117.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o10117.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o10117.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o10117.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o10117.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o10117.Preferences:Section({Side = "Right"}), ["Game Options"] = _o10117.World:Section({Side = "Left"}), ["Character Protection"] = _o10117.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o10117.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o10117.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o10117.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o10117.Server:Section({Side = "Left"}), ["Server Information"] = _o10117.Server:Section({Side = "Left"}), ["Player Information"] = _o10117.Server:Section({Side = "Left"}), ["Staff Watch"] = _o10117.Server:Section({Side = "Right"}), ["Server Logs"] = _o10117.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o10117.Server:Section({Side = "Right"}), ["Developer Mode"] = _o10117.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o10117.Debug:Section({Side = "Right"}), ["Log Reports"] = _o10117.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o10117.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o10117.Settings:Section({Side = "Right"})}
    return {TabGroups = _o10116, AvailableTabs = _o10117, Sections = _o10118}
  end
end
_o8148["Games/Pokemon Brick Bronze/Pre.lua"] = function(...)
  getgenv().BrickBronzeLibrary = require("Games/Pokemon Brick Bronze/Library/BrickBronzeLibrary.lua")
  do
    local _o10119, _o10120 = {}, {}
    local function _o10121(_o10122, _o10123)
      local _o10124, _o10125 = pcall(debug.getconstants, _o10122)
      if not _o10124 then
        return false
      end
      for _o10126, _o10127 in pairs(_o10125) do
        if _o10123[_o10127] then
          return true
        end
      end
      return false
    end
    local _o10128, _o10129, _o10130, _o10131 = {["Exploiter Detected. "] = true}, {["attempted to call a fake function!"] = true}, {FireServer = true, InvokeServer = true}, {}
    for _o10132, _o10133 in pairs(getgc(false)) do
      if type(_o10133) == "function" and islclosure(_o10133) then
        table.insert(_o10131, _o10133)
        if _o10121(_o10133, _o10128) then
          _o10119[_o10133] = true
          table.insert(_o10120, _o10133)
        elseif _o10121(_o10133, _o10129) then
          table.insert(_o10120, _o10133)
        end
      end
    end
    if #_o10120 > 0 then
      for _o10134, _o10135 in ipairs(_o10131) do
        if not _o10119[_o10135] and not _o10121(_o10135, _o10129) and not _o10121(_o10135, _o10130) then
          for _o10136, _o10137 in pairs(debug.getupvalues(_o10135)) do
            if _o10119[_o10137] then
              table.insert(_o10120, _o10135)
              break
            end
          end
        end
      end
      for _o10138, _o10139 in ipairs(_o10120) do
        pcall(hookfunction, _o10139, function()
        end)
      end
    end
  end
end
if type(_o8146) == "function" then
  _o8146(_o8148, _o8147, _o8149, _o8150)
end
return true
