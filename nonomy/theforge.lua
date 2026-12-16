local _o7936 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o7937 = {}
local _o7938 = {}
local _o7939 = {["Games/The Forge/Features/Auto Forge.lua"] = "Auto Forge", ["Games/The Forge/Features/Auto Sell.lua"] = "Auto Sell", ["Games/The Forge/Features/Automation.lua"] = "Automation", ["Games/The Forge/Features/Forge Automation.lua"] = "Forge Automation", ["Games/The Forge/Features/Progression.lua"] = "Progression", ["Games/The Forge/Features/Race Rolling.lua"] = "Race Rolling", ["Games/The Forge/Features/Rewards.lua"] = "Rewards", ["Games/The Forge/Features/Shop Cheats.lua"] = "Shop Cheats"}
local _o7940 = {["Games/The Forge/Features/Auto Forge.lua"] = {"fireclickdetector"}, ["Games/The Forge/Features/Auto Sell.lua"] = {}, ["Games/The Forge/Features/Automation.lua"] = {}, ["Games/The Forge/Features/Forge Automation.lua"] = {"fireproximityprompt"}, ["Games/The Forge/Features/Progression.lua"] = {}, ["Games/The Forge/Features/Race Rolling.lua"] = {}, ["Games/The Forge/Features/Rewards.lua"] = {}, ["Games/The Forge/Features/Shop Cheats.lua"] = {}}
_o7938["Games/The Forge/Features/Auto Forge.lua"] = function(...)
  local _o7941 = "Auto Forge"
  Sections[_o7941]:Toggle({Name = "Enable Instant Melt", KeybindEnabled = true, Default = false, Callback = function(_o7942)
    Utility:KillMaidInstance("InstantMeltRestore")
    if not _o7942 then
      return
    end
    local _o7943 = TheForgeLibrary.MeltController.Start
    Maid.InstantMeltRestore = function()
      TheForgeLibrary.MeltController.Start = _o7943
    end
    TheForgeLibrary.MeltController.Start = newcclosure(function(_o7944, _o7945, ...)
      local _o7946 = NonomyLibrary:ReturnFeatures()
      if _o7946["Auto_Pump"].State then
        return Services.Workspace:GetServerTimeNow()
      end
      _o7945.RequiredTime = _o7946["Use_Melt_Time"].State and _o7946["Melt_Time"]:GetValue() or 0.050000000000000003
      return _o7943(_o7944, _o7945, ...)
    end)
  end}, "Enable_Instant_Melt")
  Sections[_o7941]:CheckBox({Name = "Auto Pump", Default = true, Callback = function(_o7947)
  end}, "Auto_Pump")
  Sections[_o7941]:CheckBox({Name = "Use Melt Time", Default = false, Callback = function(_o7948)
  end}, "Use_Melt_Time")
  Sections[_o7941]:Slider({Name = "Melt Time", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 2, Callback = function(_o7949)
  end}, "Melt_Time")
  Sections[_o7941]:Divider()
  Sections[_o7941]:Toggle({Name = "Enable Instant Pour", KeybindEnabled = true, Default = false, Callback = function(_o7950)
    Utility:KillMaidInstance("InstantPourRestore")
    if not _o7950 then
      return
    end
    local _o7951 = TheForgeLibrary.PourController.Start
    Maid.InstantPourRestore = function()
      TheForgeLibrary.PourController.Start = _o7951
    end
    TheForgeLibrary.PourController.Start = newcclosure(function(_o7952, _o7953, ...)
      local _o7954 = NonomyLibrary:ReturnFeatures()
      if _o7954["Skip_Cutscene"].State then
        return Services.Workspace:GetServerTimeNow()
      end
      _o7953.RequiredTime = _o7954["Use_Pour_Time"].State and _o7954["Pour_Time"]:GetValue() or 0.001
      return _o7951(_o7952, _o7953, ...)
    end)
  end}, "WriteHere")
  Sections[_o7941]:CheckBox({Name = "Skip Cutscene", Default = false, Callback = function(_o7955)
  end}, "WriteHere")
  Sections[_o7941]:CheckBox({Name = "Use Pour Time", Default = false, Callback = function(_o7956)
  end}, "WriteHere")
  Sections[_o7941]:Slider({Name = "Pour Time", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 2, Callback = function(_o7957)
  end}, "WriteHere")
  Sections[_o7941]:Divider()
  Sections[_o7941]:Toggle({Name = "Auto Click Mold", KeybindEnabled = true, Default = false, Callback = function(_o7958)
    Utility:KillMaidInstance("AutoClickMold")
    if not _o7958 then
      return
    end
    Maid.AutoClickMold = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Click_Mold"].State do
        task.wait(0.10000000000000001)
        local _o7959 = TheForgeLibrary:ReturnActiveMold()
        if _o7959 then
          fireclickdetector(_o7959)
          task.wait(NonomyLibrary:ReturnFeatures()["Auto_Click_Delay"]:GetValue())
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7941]:Slider({Name = "Auto Click Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 15, Default = 0.10000000000000001, Callback = function(_o7960)
  end}, "WriteHere")
  Sections[_o7941]:Divider()
  Sections[_o7941]:Toggle({Name = "Auto Hammer", KeybindEnabled = true, Default = false, Callback = function(_o7961)
    Utility:KillMaidInstance("AutoHammerRestore")
    if not _o7961 then
      return
    end
    local _o7962 = TheForgeLibrary.HammerController.CreateNote
    Maid.AutoHammerRestore = function()
      TheForgeLibrary.HammerController.CreateNote = _o7962
    end
    TheForgeLibrary.HammerController.CreateNote = newcclosure(function(_o7963, _o7964, ...)
      local _o7965 = TheForgeLibrary:ReturnActiveForgeUI("HammerMinigame")
      if _o7965 then
        local _o7966, _o7967 = _o7965:GetChildren(), TheForgeLibrary:GetNoteClickDelay(_o7964, NonomyLibrary:ReturnFeatures()["Click_Choice"]:GetSelected())
        task.defer(function()
          local _o7968 = TheForgeLibrary:FindNewNote(_o7965, _o7966)
          task.wait(_o7967)
          if _o7968 and _o7968.Parent then
            TheForgeLibrary:ClickNote(_o7968)
          end
        end)
      end
      return _o7962(_o7963, _o7964, ...)
    end)
  end}, "Auto_Click_Dot")
  Sections[_o7941]:Dropdown({Name = "Click Choice", Search = false, Multi = false, Required = true, Options = {"Perfect", "Great", "Good", "Ok", "Bad"}, Default = 1, Callback = function(_o7969)
  end}, "Click_Choice")
end
_o7938["Games/The Forge/Features/Auto Sell.lua"] = function(...)
  local _o7970 = "Auto Sell"
  Sections[_o7970]:Toggle({Name = "Auto Sell Stash", KeybindEnabled = true, Default = false, Callback = function(_o7971)
    Utility:KillMaidInstance("AutoSell")
    Utility:KillMaidInstance("AutoSellNoclip")
    Utility:KillMaidInstance("AutoSellBusy")
    if not _o7971 then
      return
    end
    Maid.AutoSell = task.spawn(function()
      local _o7972, _o7973 = TheForgeLibrary:GetRemote("DialogueService", "RunCommand"), 0
      while NonomyLibrary:ReturnFeatures()["Auto_Sell_Stash"].State do
        local _o7974 = false
        repeat
          task.wait(2)
          local _o7975 = NonomyLibrary:ReturnFeatures()
          local _o7976, _o7977, _o7978, _o7979 = _o7975["Check_Full_Stash"].State, _o7975["Sell_Type"]:GetOptions(), 0, math.huge
          if _o7977.Weapon or _o7977.Armor then
            _o7978, _o7979 = TheForgeLibrary:GetEquipmentSpace()
          end
          if Maid.AutoForgeBusy then
            _o7974 = true
            break
          end
          local _o7980 = TheForgeLibrary:GetPlayerData()
          local _o7981 = _o7975["Auto_Quest"].State and TheForgeLibrary:GetQuestTargets(_o7980, "Collect") or {}
          for _o7982 in pairs(_o7975["Auto_Quest"].State and TheForgeLibrary:GetQuestItemNeeds(_o7980) or {}) do
            _o7981[_o7982] = true
          end
          if _o7975["Enable_Auto_Forging"].State then
            for _o7983, _o7984 in pairs(_o7975["Forge_Ores"]:GetOptions()) do
              _o7981[_o7983] = _o7981[_o7983] or _o7984
            end
          end
          local _o7985, _o7986 = TheForgeLibrary:GetSellBaskets(_o7980, _o7977, _o7975["Rarity_Choices"]:GetOptions(), _o7981, _o7975["Only_Sell_Worse_Gear"].State)
          local _o7987 = 0
          for _o7988, _o7989 in pairs(_o7985 or {}) do
            _o7987 = _o7987 + _o7989
          end
          for _o7990 in pairs(_o7986 or {}) do
            _o7987 = _o7987 + 1
          end
          if not (TheForgeLibrary:IsStashFull() or _o7978 >= _o7979 and _o7986 or not _o7976 and os.clock() >= _o7973 and _o7987 >= _o7975["Minimum_Items_To_Sell"]:GetValue()) then
            _o7974 = true
            break
          end
          _o7973 = os.clock() + _o7975["Sell_Every_Minutes"]:GetValue() * 60
          local _o7991 = Utility:GetCharacterTimeout()
          local _o7992, _o7993 = _o7991 and _o7991:FindFirstChild("HumanoidRootPart"), _o7991 and _o7991:FindFirstChild("Humanoid")
          if not (_o7985 or _o7986) or not TheForgeLibrary:ValidateCharacter(_o7991, _o7992, _o7993) then
            _o7974 = true
            break
          end
          local _o7994 = _o7980.Gold
          if Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy then
            _o7973 = 0
            _o7974 = true
            break
          end
          Maid.AutoSellBusy = true
          Utility:KillMaidInstance("OreTween")
          Maid.AutoSellNoclip = Services.RunService.Stepped:Connect(function()
            for _o7995, _o7996 in pairs(_o7991:GetDescendants()) do
              if _o7996:IsA("BasePart") then
                _o7996.CanCollide = false
              end
            end
          end)
          TheForgeLibrary:EnsureOreNoVelocity(_o7992)
          _o7993.PlatformStand = true
          for _o7997, _o7998 in ipairs({{"Greedy Cey", _o7985}, {"Marbles", _o7986}}) do
            local _o7999 = _o7998[2] and TheForgeLibrary:GetNpcStandCFrame(_o7998[1], 5)
            if _o7999 then
              local _o8000, _o8001, _o8002 = _o7992.Position, false, false
              while not _o8001 and not _o8002 and NonomyLibrary:ReturnFeatures()["Auto_Sell_Stash"].State and TheForgeLibrary:ValidateCharacter(_o7991, _o7992, _o7993) do
                _o8001, _o8002, _o8000 = TheForgeLibrary:StepTowards(_o7992, _o7999, NonomyLibrary:ReturnFeatures()["Farm_Speed"]:GetValue(), Services.RunService.Heartbeat:Wait(), _o8000)
              end
              if _o8002 then
                Utility:Notify("Auto Sell", "Got pulled back on the way to " .. _o7998[1] .. ".", 4)
              end
              if _o8001 and TheForgeLibrary:ValidateCharacter(_o7991, _o7992, _o7993) then
                local _o8003, _o8004 = TheForgeLibrary:FindNpc(_o7998[1]), _o7998[1] == "Marbles"
                task.wait(0.5)
                if _o8004 then
                  TheForgeLibrary:FireNpcPrompt(_o8003)
                  task.wait(1.5)
                end
                pcall(_o7972.InvokeServer, _o7972, "SellConfirm", {Basket = _o7998[2]})
                task.wait(0.5)
                if _o8004 then
                  TheForgeLibrary:ClickDialogueResponse(true)
                  task.wait(0.5)
                end
              end
            end
          end
          _o7993.PlatformStand = false
          Utility:KillMaidInstance("AutoSellNoclip")
          Utility:KillMaidInstance("AutoSellBusy")
          Utility:Notify("Auto Sell", "Sold for " .. math.floor(_o7980.Gold - _o7994) .. " gold.", 5)
          _o7974 = true
        until true
        if not _o7974 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o7970]:CheckBox({Name = "Check Full Stash", Default = true, Callback = function(_o8005)
  end}, "WriteHere")
  Sections[_o7970]:CheckBox({Name = "Only Sell Worse Gear", Default = true, Callback = function(_o8006)
  end}, "WriteHere")
  Sections[_o7970]:Slider({Name = "Sell Every Minutes", DisplayMethod = "Round", Minimum = 1, Maximum = 30, Default = 5, Callback = function(_o8007)
  end}, "WriteHere")
  Sections[_o7970]:Slider({Name = "Minimum Items To Sell", DisplayMethod = "Round", Minimum = 1, Maximum = 200, Default = 30, Callback = function(_o8008)
  end}, "WriteHere")
  Sections[_o7970]:Dropdown({Name = "Sell Type", Search = true, Multi = true, Required = true, Options = {"Weapon", "Armor", "Ore"}, Default = {"Ore"}, Callback = function(_o8009)
  end}, "WriteHere")
  Sections[_o7970]:Dropdown({Name = "Rarity Choices", Search = true, Multi = true, Required = true, Options = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Relic", "Exotic", "Divine"}, Default = {"Common", "Uncommon", "Rare"}, Callback = function(_o8010)
  end}, "WriteHere")
end
_o7938["Games/The Forge/Features/Automation.lua"] = function(...)
  local _o8011 = "Automation"
  Sections[_o8011]:Toggle({Name = "Auto Farm Ores", KeybindEnabled = true, Default = false, Callback = function(_o8012)
    Utility:KillMaidInstance("AutoFarmOres")
    Utility:KillMaidInstance("OreTween")
    Utility:KillMaidInstance("OreNoclip")
    if not _o8012 then
      TheForgeLibrary:ReleaseCharacter()
      return
    end
    Maid.OreNoclip = Services.RunService.Stepped:Connect(function()
      local _o8013 = Utility:GetCharacterTimeout()
      if _o8013 then
        for _o8014, _o8015 in pairs(_o8013:GetDescendants()) do
          if _o8015:IsA("BasePart") then
            _o8015.CanCollide = false
          end
        end
      end
    end)
    Maid.AutoFarmOres = task.spawn(function()
      local _o8016, _o8017 = {Ores = {}, Areas = {}}, TheForgeLibrary:GetRemote("ToolService", "ToolActivated")
      while NonomyLibrary:ReturnFeatures()["Auto_Farm_Ores"].State do
        local _o8018 = false
        repeat
          task.wait(0.10000000000000001)
          local _o8019 = NonomyLibrary:ReturnFeatures()
          if Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy or Maid.MobFarmBusy then
            task.wait(0.25)
            _o8018 = true
            break
          end
          local _o8020, _o8021, _o8022 = _o8019["Ore_Farm_Mode"]:GetSelected() == "Hidden", _o8019["Farm_Speed"]:GetValue(), Utility:GetCharacterTimeout()
          local _o8023, _o8024 = _o8022 and _o8022:FindFirstChild("HumanoidRootPart"), _o8022 and _o8022:FindFirstChild("Humanoid")
          if TheForgeLibrary.PurchaseController:GetMaxPurchaseLimit() <= 0 then
            task.wait(1)
            _o8018 = true
            break
          end
          if not TheForgeLibrary:ValidateCharacter(_o8022, _o8023, _o8024) then
            task.wait(1)
            _o8018 = true
            break
          end
          local _o8025 = _o8019["Auto_Quest"].State and TheForgeLibrary:GetQuestTargets(TheForgeLibrary:GetPlayerData(), "Mine") or {}
          for _o8026 in pairs(_o8019["Auto_Quest"].State and TheForgeLibrary:GetRocksForOres(TheForgeLibrary:GetQuestItemNeeds(TheForgeLibrary:GetPlayerData(), true)) or {}) do
            _o8025[_o8026] = true
          end
          local _o8027 = {SelectedOres = next(_o8025) and _o8025 or _o8019["Target_Ores_Farm"]:GetOptions(), MaxDistance = _o8019["Max_Ore_Distance"]:GetValue(), MinHealth = 0, PrioritizeHealth = _o8019["Prioritize_Low_Health"].State, IgnoreOthersOre = _o8019["Ignore_Others_Ore"].State, MinePower = TheForgeLibrary:GetMinePower(), FarmSpeed = _o8021, Blacklist = _o8016, HumanoidRootPart = _o8023}
          local _o8028 = _o8019["Prioritize_Comet_Rocks"].State and TheForgeLibrary:FindComet(_o8023.Position, _o8016) or TheForgeLibrary:FindBestOre(_o8027)
          if not _o8028 and next(_o8025) then
            _o8027.SelectedOres = _o8019["Target_Ores_Farm"]:GetOptions()
            _o8028 = TheForgeLibrary:FindBestOre(_o8027)
          end
          if not _o8028 then
            task.wait(0.5)
            _o8018 = true
            break
          end
          TheForgeLibrary:EquipTool("Pickaxe")
          TheForgeLibrary:EnsureOreNoVelocity(_o8023)
          _o8024.PlatformStand = _o8020
          local _o8029 = TheForgeLibrary:GetRockPosition(_o8028)
          local _o8030 = _o8029 + Vector3.new(_o8019["Farm_X-Offset"]:GetValue(), _o8019["Farm_Y-Offset"]:GetValue(), _o8019["Farm_Z-Offset"]:GetValue())
          local _o8031 = TheForgeLibrary:GetApproachSteps(_o8023.Position, _o8030, _o8020)
          if not _o8031 then
            TheForgeLibrary:BlacklistRock(_o8016, _o8028)
            _o8018 = true
            break
          end
          local _o8032, _o8033 = TheForgeLibrary:GetMineCFrame(_o8030, _o8029, _o8020), true
          for _o8034, _o8035 in ipairs(_o8031) do
            local _o8036, _o8037 = _o8023.Position, _o8034 == #_o8031 and _o8032 or CFrame.new(_o8035) * _o8023.CFrame.Rotation
            local _o8038 = TheForgeLibrary:TweenToPosition(_o8023, _o8037, math.max((_o8035 - _o8036).Magnitude / _o8021, 0.10000000000000001))
            Maid.OreTween = _o8038
            local _o8039, _o8040 = _o8023.Position, false
            while _o8038.PlaybackState == Enum.PlaybackState.Playing and TheForgeLibrary:ValidateCharacter(_o8022, _o8023, _o8024) do
              task.wait()
              if TheForgeLibrary:DetectTeleport(_o8039, _o8023.Position) then
                _o8040 = true
                Utility:KillMaidInstance("OreTween")
                break
              end
              _o8039 = _o8023.Position
            end
            if _o8040 then
              TheForgeLibrary:BlacklistRock(_o8016, _o8028)
              _o8033 = false
              break
            end
            if Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy or Maid.MobFarmBusy or not TheForgeLibrary:ValidateCharacter(_o8022, _o8023, _o8024) then
              _o8033 = false
              break
            end
            if TheForgeLibrary:DetectTeleport(_o8035, _o8023.Position) then
              TheForgeLibrary:BlacklistRock(_o8016, _o8028)
              _o8033 = false
              break
            end
          end
          local _o8041 = {BestRock = _o8028, RockPosition = _o8029, MineCFrame = _o8032, HumanoidRootPart = _o8023, ToolActivatedRemote = _o8017}
          while _o8033 and not (Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy or Maid.MobFarmBusy) and TheForgeLibrary:ValidateCharacter(_o8022, _o8023, _o8024) and TheForgeLibrary:MineOre(_o8041) do
            task.wait(0.10000000000000001)
          end
          _o8018 = true
        until true
        if not _o8018 then
          break
        end
      end
    end)
  end}, "Auto_Farm_Ores")
  Sections[_o8011]:CheckBox({Name = "Prioritize Low Health", Default = false, Callback = function(_o8042)
  end}, "Prioritize_Low_Health")
  Sections[_o8011]:CheckBox({Name = "Ignore Others Ore", Default = true, Callback = function(_o8043)
  end}, "Ignore_Others_Ore")
  Sections[_o8011]:CheckBox({Name = "Prioritize Comet Rocks", Default = true, Callback = function(_o8044)
  end}, "WriteHere")
  Sections[_o8011]:Slider({Name = "Farm Speed", DisplayMethod = "Round", Minimum = 1, Maximum = 100, Default = 60, Callback = function(_o8045)
  end}, "Farm_Speed")
  Sections[_o8011]:Slider({Name = "Farm X-Offset", DisplayMethod = "Round", Minimum = -15, Maximum = 15, Default = 0, Callback = function(_o8046)
  end}, "WriteHere")
  Sections[_o8011]:Slider({Name = "Farm Y-Offset", DisplayMethod = "Round", Minimum = -15, Maximum = 15, Default = -3, Callback = function(_o8047)
  end}, "WriteHere")
  Sections[_o8011]:Slider({Name = "Farm Z-Offset", DisplayMethod = "Round", Minimum = -15, Maximum = 15, Default = 0, Callback = function(_o8048)
  end}, "WriteHere")
  Sections[_o8011]:Slider({Name = "Max Ore Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 50000, Default = 20000, Callback = function(_o8049)
  end}, "Max_Ore_Distance")
  Sections[_o8011]:Dropdown({Name = "Select Mode", Search = true, Multi = false, Required = true, Options = {"Blatant", "Hidden"}, Default = 2, Callback = function(_o8050)
  end}, "Ore_Farm_Mode")
  Sections[_o8011]:Dropdown({Name = "Target Ores Farm", Search = true, Multi = true, Required = true, Options = TheForgeLibrary:ReturnAllRocks(), Default = TheForgeLibrary:ReturnAllRocks(), Callback = function(_o8051)
  end}, "Target_Ores_Farm")
  Sections[_o8011]:Divider()
  Sections[_o8011]:Toggle({Name = "Auto Farm Mobs", KeybindEnabled = true, Default = false, Callback = function(_o8052)
    Utility:KillMaidInstance("AutoFarmMobs")
    Utility:KillMaidInstance("MobNoclip")
    Utility:KillMaidInstance("MobFarmBusy")
    if not _o8052 then
      TheForgeLibrary:ReleaseCharacter()
      return
    end
    Maid.MobNoclip = Services.RunService.Stepped:Connect(function()
      local _o8053 = Maid.MobFarmBusy and Utility:GetCharacterTimeout()
      if _o8053 then
        for _o8054, _o8055 in pairs(_o8053:GetDescendants()) do
          if _o8055:IsA("BasePart") then
            _o8055.CanCollide = false
          end
        end
      end
    end)
    Maid.AutoFarmMobs = task.spawn(function()
      local _o8056, _o8057, _o8058 = TheForgeLibrary:GetRemote("ToolService", "ToolActivated"), false, {Ores = {}, Areas = {}}
      while NonomyLibrary:ReturnFeatures()["Auto_Farm_Mobs"].State do
        local _o8059 = false
        repeat
          task.wait(0.10000000000000001)
          local _o8060, _o8061 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacterTimeout()
          local _o8062, _o8063 = _o8061 and _o8061:FindFirstChild("HumanoidRootPart"), _o8061 and _o8061:FindFirstChild("Humanoid")
          if not TheForgeLibrary:ValidateCharacter(_o8061, _o8062, _o8063) then
            Utility:KillMaidInstance("MobFarmBusy")
            task.wait(1)
            _o8059 = true
            break
          end
          local _o8064, _o8065, _o8066 = _o8060["Auto_Farm_Ores"].State and _o8060["Mob_Range"]:GetValue() or math.huge, _o8063.Health / _o8063.MaxHealth * 100, _o8060["Retreat_Health"]:GetValue()
          if _o8065 <= _o8066 then
            _o8057 = true
          elseif _o8065 >= math.min(_o8066 * 2, 95) then
            _o8057 = false
          end
          local _o8067, _o8068, _o8069 = _o8063.Health - _o8063.MaxHealth * _o8066 / 100, _o8060["Auto_Quest"].State and TheForgeLibrary:GetQuestTargets(TheForgeLibrary:GetPlayerData(), "Kill") or {}, TheForgeLibrary:GetWeaponDps(TheForgeLibrary:GetPlayerData())
          local _o8070 = not _o8057 and not (Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy) and (next(_o8068) and TheForgeLibrary:FindBestMob(_o8068, _o8062.Position, math.huge, _o8067, _o8060["Farm_Speed"]:GetValue(), _o8058, _o8069) or TheForgeLibrary:FindBestMob(_o8060["Select_Mobs_Farm"]:GetOptions(), _o8062.Position, _o8064, _o8067, _o8060["Farm_Speed"]:GetValue(), _o8058, _o8069))
          if not _o8070 then
            if Maid.MobFarmBusy then
              Utility:KillMaidInstance("MobFarmBusy")
              _o8063.PlatformStand = false
            end
            task.wait(0.40000000000000002)
            _o8059 = true
            break
          end
          Maid.MobFarmBusy = true
          Utility:KillMaidInstance("OreTween")
          TheForgeLibrary:EnsureOreNoVelocity(_o8062)
          _o8063.PlatformStand = true
          local _o8071, _o8072 = false, _o8062.Position
          while NonomyLibrary:ReturnFeatures()["Auto_Farm_Mobs"].State and not (Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy) and TheForgeLibrary:IsMobAlive(_o8070) and TheForgeLibrary:ValidateCharacter(_o8061, _o8062, _o8063) and _o8063.Health / _o8063.MaxHealth * 100 > NonomyLibrary:ReturnFeatures()["Retreat_Health"]:GetValue() do
            local _o8073, _o8074, _o8075, _o8076 = Services.RunService.Heartbeat:Wait(), TheForgeLibrary:GetMobStandCFrame(_o8070.HumanoidRootPart, NonomyLibrary:ReturnFeatures()["Mob_Distance"]:GetValue()), nil, nil
            _o8075, _o8076, _o8072 = TheForgeLibrary:StepTowards(_o8062, _o8074, NonomyLibrary:ReturnFeatures()["Farm_Speed"]:GetValue(), _o8073, _o8072)
            if _o8076 then
              TheForgeLibrary:BlacklistRock(_o8058, _o8070)
              break
            end
            if _o8075 and not _o8071 then
              _o8071 = true
              task.spawn(function()
                TheForgeLibrary:EquipTool("Weapon")
                pcall(_o8056.InvokeServer, _o8056, "Weapon")
                task.wait(0.10000000000000001)
                _o8071 = false
              end)
            end
          end
          _o8059 = true
        until true
        if not _o8059 then
          break
        end
      end
    end)
  end}, "Auto_Farm_Mobs")
  Sections[_o8011]:Slider({Name = "Mob Range", DisplayMethod = "Round", Minimum = 10, Maximum = 500, Default = 75, Callback = function(_o8077)
  end}, "WriteHere")
  Sections[_o8011]:Slider({Name = "Retreat Health", DisplayMethod = "Percent", Minimum = 10, Maximum = 90, Default = 40, Callback = function(_o8078)
  end}, "WriteHere")
  Sections[_o8011]:Slider({Name = "Mob Distance", DisplayMethod = "Round", Minimum = 1, Maximum = 10, Default = 3, Callback = function(_o8079)
  end}, "WriteHere")
  Sections[_o8011]:Dropdown({Name = "Mob Choices", Search = true, Multi = true, Required = false, Options = TheForgeLibrary:ReturnAllDataEnemies(), Default = TheForgeLibrary:ReturnAllDataEnemies(), Callback = function(_o8080)
  end}, "Select_Mobs_Farm")
end
_o7938["Games/The Forge/Features/Forge Automation.lua"] = function(...)
  local _o8081 = "Forge Automation"
  Sections[_o8081]:Toggle({Name = "Enable Auto Forging", KeybindEnabled = true, Default = false, Callback = function(_o8082)
    Utility:KillMaidInstance("AutoForging")
    Utility:KillMaidInstance("AutoForgeNoclip")
    Utility:KillMaidInstance("AutoForgeBusy")
    if not _o8082 then
      TheForgeLibrary:CloseForge()
      return
    end
    Maid.AutoForging = task.spawn(function()
      local _o8083, _o8084 = TheForgeLibrary:GetController("ForgeController"), "Weapon"
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Forging"].State do
        local _o8085 = false
        repeat
          task.wait(2)
          if Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy or _o8083.ForgeActive then
            _o8085 = true
            break
          end
          local _o8086, _o8087 = NonomyLibrary:ReturnFeatures(), TheForgeLibrary:GetPlayerData()
          local _o8088 = table.clone(_o8086["Forge_Ores"]:GetOptions())
          if _o8086["Auto_Quest"].State then
            for _o8089 in pairs(TheForgeLibrary:GetQuestTargets(_o8087, "Collect")) do
              _o8088[_o8089] = nil
            end
          end
          local _o8090, _o8091, _o8092 = TheForgeLibrary:BuildForgeOres(_o8087.Inventory, _o8088, _o8086["Ores_Per_Forge"]:GetValue(), _o8086["Auto_Quest"].State and TheForgeLibrary:GetQuestItemNeeds(_o8087) or nil), Services.Workspace.Proximity:FindFirstChild("Forge"), Utility:GetCharacterTimeout()
          local _o8093, _o8094, _o8095, _o8096 = _o8092 and _o8092:FindFirstChild("HumanoidRootPart"), _o8092 and _o8092:FindFirstChild("Humanoid"), 0, 0
          if _o8090 then
            _o8095, _o8096 = TheForgeLibrary:GetEquipmentSpace()
          end
          if not _o8090 or _o8095 >= _o8096 or not _o8091 or not TheForgeLibrary:ValidateCharacter(_o8092, _o8093, _o8094) then
            _o8085 = true
            break
          end
          for _o8097, _o8098 in ipairs(TheForgeLibrary.ForgeMinigameFlags) do
            if not _o8086[_o8098].State then
              _o8086[_o8098]:UpdateState(true, true)
            end
          end
          if Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy then
            _o8085 = true
            break
          end
          Maid.AutoForgeBusy = true
          Utility:KillMaidInstance("OreTween")
          Maid.AutoForgeNoclip = Services.RunService.Stepped:Connect(function()
            for _o8099, _o8100 in pairs(_o8092:GetDescendants()) do
              if _o8100:IsA("BasePart") then
                _o8100.CanCollide = false
              end
            end
          end)
          TheForgeLibrary:EnsureOreNoVelocity(_o8093)
          _o8094.PlatformStand = true
          local _o8101, _o8102, _o8103, _o8104 = CFrame.new(_o8091.Position), _o8093.Position, false, false
          while not _o8103 and not _o8104 and NonomyLibrary:ReturnFeatures()["Enable_Auto_Forging"].State and TheForgeLibrary:ValidateCharacter(_o8092, _o8093, _o8094) do
            _o8103, _o8104, _o8102 = TheForgeLibrary:StepTowards(_o8093, _o8101, NonomyLibrary:ReturnFeatures()["Farm_Speed"]:GetValue(), Services.RunService.Heartbeat:Wait(), _o8102)
          end
          if _o8104 then
            Utility:Notify("Auto Forging", "Got pulled back on the way to the forge.", 4)
          end
          Utility:KillMaidInstance("AutoForgeNoclip")
          _o8094.PlatformStand = false
          if _o8103 and TheForgeLibrary:ValidateCharacter(_o8092, _o8093, _o8094) then
            task.wait(0.5)
            fireproximityprompt(_o8091:FindFirstChildWhichIsA("ProximityPrompt", true))
            local _o8105 = os.clock() + 8
            repeat
              task.wait(0.20000000000000001)
            until _o8083.ForgeActive and _o8083.Sequence == "OreSelect" or os.clock() > _o8105
            if _o8083.ForgeActive and _o8083.Sequence == "OreSelect" then
              _o8083.Ores = _o8090
              local _o8106, _o8107 = _o8086["Auto_Quest"].State and TheForgeLibrary:GetQuestTargets(_o8087, "Forge") or {}, _o8086["Forge_Item_Type"]:GetSelected()
              if _o8107 == "Alternate" then
                _o8107 = _o8084
                _o8084 = _o8107 == "Weapon" and "Armor" or "Weapon"
              end
              _o8083.ItemType = _o8106.Weapon and "Weapon" or _o8106.Armor and "Armor" or _o8107
              task.spawn(_o8083.ChangeSequence, _o8083, "Melt")
              _o8105 = os.clock() + 90
              repeat
                task.wait(0.5)
              until _o8083.Sequence == "Showcase" or not _o8083.ForgeActive or os.clock() > _o8105
              if _o8083.Sequence == "Showcase" then
                _o8105 = os.clock() + 20
                repeat
                  task.wait(1.5)
                  TheForgeLibrary:FireButton(TheForgeLibrary:ReturnActiveForgeUI().EndScreen.Stats.Frame.AcceptButton)
                until _o8083.Sequence ~= "Showcase" or not _o8083.ForgeActive or os.clock() > _o8105
                task.wait(1)
                Utility:Notify("Auto Forging", "Forged a new " .. string.lower(_o8083.ItemType) .. ".", 5)
              end
            end
            TheForgeLibrary:CloseForge()
            task.wait(1)
          end
          Utility:KillMaidInstance("AutoForgeBusy")
          task.wait(5)
          _o8085 = true
        until true
        if not _o8085 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8081]:Slider({Name = "Ores Per Forge", DisplayMethod = "Round", Minimum = 3, Maximum = 60, Default = 30, Callback = function(_o8108)
  end}, "WriteHere")
  Sections[_o8081]:Dropdown({Name = "Forge Item Type", Search = false, Multi = false, Required = true, Options = {"Armor", "Weapon", "Alternate"}, Default = 3, Callback = function(_o8109)
  end}, "WriteHere")
  Sections[_o8081]:Dropdown({Name = "Forge Ores", Search = true, Multi = true, Required = false, Options = TheForgeLibrary:ReturnAllOres(), Default = TheForgeLibrary:ReturnAllOres(), Callback = function(_o8110)
  end}, "WriteHere")
end
_o7938["Games/The Forge/Features/Progression.lua"] = function(...)
  local _o8111 = "Progression"
  Sections[_o8111]:Toggle({Name = "Auto Quest", KeybindEnabled = true, Default = false, Callback = function(_o8112)
    Utility:KillMaidInstance("AutoQuest")
    Utility:KillMaidInstance("AutoQuestNoclip")
    Utility:KillMaidInstance("AutoQuestBusy")
    if not _o8112 then
      return
    end
    Maid.AutoQuest = task.spawn(function()
      local _o8113, _o8114, _o8115, _o8116, _o8117, _o8118, _o8119 = TheForgeLibrary:GetRemote("QuestService", "ProgressUIQuest"), TheForgeLibrary:GetRemote("EnhanceService", "EnhanceEquipment"), TheForgeLibrary:GetRemote("RuneService", "PurchaseAttach"), {}, {}, {}, -math.huge
      while NonomyLibrary:ReturnFeatures()["Auto_Quest"].State do
        local _o8120 = false
        repeat
          task.wait(2)
          if Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoEnhanceBusy then
            _o8120 = true
            break
          end
          local _o8121 = TheForgeLibrary:GetPlayerData()
          local _o8122 = TheForgeLibrary:GetUnlockPrompt(_o8121)
          local _o8123 = _o8122 and (_o8116["Unlock" .. _o8122.Name] or 0) < 5 and os.clock() - (_o8118[_o8122.Name] or -math.huge) > 300 and {Key = "Unlock" .. _o8122.Name, Npc = _o8122, Action = "Prompt"} or nil
          for _o8124, _o8125 in ipairs(_o8123 and {} or TheForgeLibrary:GetQuestObjectives(_o8121)) do
            local _o8126, _o8127 = _o8125.QuestId .. _o8125.Index, _o8125.Type == "Extra" and TheForgeLibrary:GetBringRequirements(_o8125.QuestId, _o8125.Index)
            if not _o8125.Done and (_o8116[_o8126] or 0) < 5 and not (_o8127 and not TheForgeLibrary:HasRequirements(_o8121, _o8127)) then
              if _o8125.Type == "UI" then
                _o8116[_o8126] = (_o8116[_o8126] or 0) + 1
                pcall(_o8113.InvokeServer, _o8113, _o8125.QuestId, _o8125.Index)
              elseif (_o8125.Type == "Talk" or _o8125.Type == "Extra") and type(_o8125.Target) == "string" and TheForgeLibrary:FindNpc(_o8125.Target) then
                _o8123 = {Key = _o8126, Npc = TheForgeLibrary:FindNpc(_o8125.Target), Action = "Talk"}
              elseif _o8125.Type == "Enhance" and TheForgeLibrary:GetEnhanceTarget(_o8121, math.huge) then
                _o8123 = {Key = _o8126, Npc = TheForgeLibrary:FindNpc("Enhancer"), Action = "Enhance"}
              elseif _o8125.Type == "RuneAttach" and #TheForgeLibrary:GetUnattachedRunes(_o8121) > 0 then
                _o8123 = {Key = _o8126, Npc = TheForgeLibrary:FindNpc("Runemaker"), Action = "Rune"}
              end
            end
            if _o8123 and os.clock() - (_o8118[_o8123.Npc and _o8123.Npc.Name or ""] or -math.huge) < 300 then
              _o8123 = nil
            end
            if _o8123 then
              break
            end
          end
          if not _o8123 then
            local _o8128 = TheForgeLibrary:GetQuestTurnIns(_o8121)[1]
            local _o8129 = _o8128 and TheForgeLibrary:FindNpc(_o8128)
            if _o8129 and (_o8116[_o8128] or 0) < 5 and os.clock() - (_o8118[_o8128] or -math.huge) > 300 then
              _o8123 = {Key = _o8128, Npc = _o8129, Action = "Talk"}
            end
          end
          local _o8130 = 0
          for _o8131 in pairs(_o8121.Quests) do
            if not tostring(_o8131):match("^Daily") then
              _o8130 = _o8130 + 1
            end
          end
          if not _o8123 and _o8130 < 4 and os.clock() - _o8119 > 60 then
            for _o8132, _o8133 in ipairs(TheForgeLibrary:GetQuestGivers(_o8121)) do
              if os.clock() - (_o8117[_o8133] or -math.huge) > 600 and os.clock() - (_o8118[_o8133] or -math.huge) > 300 then
                _o8117[_o8133] = os.clock()
                _o8119 = os.clock()
                _o8123 = {Key = "Ask" .. _o8133 .. math.floor(os.clock()), Npc = TheForgeLibrary:FindNpc(_o8133), Action = "Talk"}
                break
              end
            end
          end
          local _o8134 = Utility:GetCharacterTimeout()
          local _o8135, _o8136 = _o8134 and _o8134:FindFirstChild("HumanoidRootPart"), _o8134 and _o8134:FindFirstChild("Humanoid")
          if not _o8123 or not _o8123.Npc or not TheForgeLibrary:ValidateCharacter(_o8134, _o8135, _o8136) then
            _o8120 = true
            break
          end
          _o8116[_o8123.Key] = (_o8116[_o8123.Key] or 0) + 1
          if Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy then
            _o8120 = true
            break
          end
          Maid.AutoQuestBusy = true
          Utility:KillMaidInstance("OreTween")
          Maid.AutoQuestNoclip = Services.RunService.Stepped:Connect(function()
            for _o8137, _o8138 in pairs(_o8134:GetDescendants()) do
              if _o8138:IsA("BasePart") then
                _o8138.CanCollide = false
              end
            end
          end)
          TheForgeLibrary:EnsureOreNoVelocity(_o8135)
          _o8136.PlatformStand = true
          local _o8139, _o8140, _o8141, _o8142 = TheForgeLibrary:GetSafeStand(_o8123.Npc, _o8123.Action == "Prompt" and 6 or 4), _o8135.Position, false, false
          while not _o8141 and not _o8142 and NonomyLibrary:ReturnFeatures()["Auto_Quest"].State and not (Maid.AutoSellBusy or Maid.AutoForgeBusy) and TheForgeLibrary:ValidateCharacter(_o8134, _o8135, _o8136) do
            _o8141, _o8142, _o8140 = TheForgeLibrary:StepTowards(_o8135, _o8139, NonomyLibrary:ReturnFeatures()["Farm_Speed"]:GetValue(), Services.RunService.Heartbeat:Wait(), _o8140)
          end
          if _o8142 then
            _o8118[_o8123.Npc.Name] = os.clock()
            Utility:Notify("Auto Quest", _o8123.Npc.Name .. " is somewhere you can't go yet, skipping for 5 minutes.", 5)
          end
          Utility:KillMaidInstance("AutoQuestNoclip")
          _o8136.PlatformStand = false
          if TheForgeLibrary:ValidateCharacter(_o8134, _o8135, _o8136) and (_o8135.Position - _o8139.Position).Magnitude < 3 then
            task.wait(0.5)
            if _o8123.Action == "Prompt" then
              TheForgeLibrary:FireNpcPrompt(_o8123.Npc)
              task.wait(2)
            elseif _o8123.Action == "Talk" then
              TheForgeLibrary:FireNpcPrompt(_o8123.Npc)
              local _o8143 = 0
              for _o8144 = 1, 25 do
                task.wait(0.80000000000000004)
                if TheForgeLibrary:ClickDialogueResponse(false) or TheForgeLibrary:IsDialogueOpen() then
                  _o8143 = 0
                else
                  _o8143 = _o8143 + 1
                  if _o8143 >= 4 then
                    break
                  end
                end
              end
            elseif _o8123.Action == "Enhance" then
              for _o8145 = 1, 5 do
                local _o8146 = TheForgeLibrary:GetEnhanceTarget(TheForgeLibrary:GetPlayerData(), math.huge)
                if not _o8146 then
                  break
                end
                pcall(_o8114.InvokeServer, _o8114, _o8146.GUID)
                task.wait(1.2)
              end
            elseif _o8123.Action == "Rune" then
              for _o8147, _o8148 in ipairs(TheForgeLibrary:GetUnattachedRunes(_o8121)) do
                for _o8149, _o8150 in pairs(_o8121.Equipped) do
                  if type(_o8150) == "table" then
                    pcall(_o8115.InvokeServer, _o8115, _o8150.GUID or _o8150.Name, _o8148)
                    task.wait(0.80000000000000004)
                  end
                end
              end
            end
          end
          Utility:KillMaidInstance("AutoQuestBusy")
          _o8120 = true
        until true
        if not _o8120 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8111]:Toggle({Name = "Auto Travel Islands", KeybindEnabled = true, Default = false, Callback = function(_o8151)
    Utility:KillMaidInstance("AutoTravelIslands")
    if not _o8151 then
      return
    end
    Maid.AutoTravelIslands = task.spawn(function()
      local _o8152 = TheForgeLibrary:GetRemote("PortalService", "TeleportToIsland")
      while NonomyLibrary:ReturnFeatures()["Auto_Travel_Islands"].State do
        task.wait(10)
        local _o8153 = not (Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy) and TheForgeLibrary:GetNextIsland(TheForgeLibrary:GetPlayerData())
        if _o8153 then
          Utility:Notify("Auto Travel", "Travelling to " .. _o8153 .. ".", 5)
          Utility:AutoLoadTeleportOnce()
          Utility:QueueScript(GameLoading)
          pcall(_o8152.InvokeServer, _o8152, _o8153)
          task.wait(30)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8111]:Toggle({Name = "Auto Equip Best Gear", KeybindEnabled = true, Default = false, Callback = function(_o8154)
    Utility:KillMaidInstance("AutoEquipBestGear")
    if not _o8154 then
      return
    end
    Maid.AutoEquipBestGear = task.spawn(function()
      local _o8155 = TheForgeLibrary:GetRemote("CharacterService", "EquipItem")
      while NonomyLibrary:ReturnFeatures()["Auto_Equip_Best_Gear"].State do
        local _o8156 = TheForgeLibrary:GetPlayerData()
        for _o8157, _o8158 in ipairs(TheForgeLibrary:GetGearUpgrades(_o8156)) do
          for _o8159 = 1, 2 do
            if _o8156.Equipped[_o8158.Slot] and _o8156.Equipped[_o8158.Slot].GUID == _o8158.Item.GUID then
              break
            end
            pcall(_o8155.InvokeServer, _o8155, _o8158.Item)
            task.wait(1)
          end
          if _o8156.Equipped[_o8158.Slot] and _o8156.Equipped[_o8158.Slot].GUID == _o8158.Item.GUID then
            Utility:Notify("Auto Equip", "Equipped " .. _o8158.Item.Type .. ".", 4)
          end
        end
        task.wait(5)
      end
    end)
  end}, "WriteHere")
  Sections[_o8111]:Toggle({Name = "Auto Upgrade Bag", KeybindEnabled = true, Default = false, Callback = function(_o8160)
    Utility:KillMaidInstance("AutoUpgradeBag")
    if not _o8160 then
      return
    end
    Maid.AutoUpgradeBag = task.spawn(function()
      local _o8161, _o8162 = TheForgeLibrary:GetRemote("StatusService", "UpgradeEquipmentBag"), nil
      while NonomyLibrary:ReturnFeatures()["Auto_Upgrade_Bag"].State do
        local _o8163, _o8164 = TheForgeLibrary:GetEquipmentSpace()
        _o8162 = _o8163 >= _o8164 and (_o8162 or os.clock()) or nil
        if _o8162 and os.clock() - _o8162 >= 60 and TheForgeLibrary:GetPlayerData().Gold >= NonomyLibrary:ReturnFeatures()["Keep_Gold"]:GetValue() then
          _o8162 = nil
          local _o8165, _o8166 = pcall(_o8161.InvokeServer, _o8161)
          if _o8165 and _o8166 == true then
            Utility:Notify("Auto Upgrade Bag", "Equipment bag is now " .. _o8164 + 1 .. " slots.", 4)
          end
        end
        task.wait(10)
      end
    end)
  end}, "WriteHere")
  Sections[_o8111]:Divider()
  Sections[_o8111]:Toggle({Name = "Auto Enhance Gear", KeybindEnabled = true, Default = false, Callback = function(_o8167)
    Utility:KillMaidInstance("AutoEnhanceGear")
    Utility:KillMaidInstance("AutoEnhanceNoclip")
    Utility:KillMaidInstance("AutoEnhanceBusy")
    if not _o8167 then
      return
    end
    Maid.AutoEnhanceGear = task.spawn(function()
      local _o8168 = TheForgeLibrary:GetRemote("EnhanceService", "EnhanceEquipment")
      while NonomyLibrary:ReturnFeatures()["Auto_Enhance_Gear"].State do
        local _o8169 = false
        repeat
          task.wait(2)
          if Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy then
            _o8169 = true
            break
          end
          local _o8170, _o8171 = NonomyLibrary:ReturnFeatures(), TheForgeLibrary:GetPlayerData()
          local _o8172, _o8173, _o8174 = _o8171.Gold >= _o8170["Keep_Gold"]:GetValue() and TheForgeLibrary:GetEnhanceTarget(_o8171, _o8170["Enhance_Up_To"]:GetValue()), TheForgeLibrary:FindNpc("Enhancer"), Utility:GetCharacterTimeout()
          local _o8175, _o8176 = _o8174 and _o8174:FindFirstChild("HumanoidRootPart"), _o8174 and _o8174:FindFirstChild("Humanoid")
          if not _o8172 or not _o8173 or not TheForgeLibrary:ValidateCharacter(_o8174, _o8175, _o8176) then
            _o8169 = true
            break
          end
          if Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy then
            _o8169 = true
            break
          end
          Maid.AutoEnhanceBusy = true
          Utility:KillMaidInstance("OreTween")
          Maid.AutoEnhanceNoclip = Services.RunService.Stepped:Connect(function()
            for _o8177, _o8178 in pairs(_o8174:GetDescendants()) do
              if _o8178:IsA("BasePart") then
                _o8178.CanCollide = false
              end
            end
          end)
          TheForgeLibrary:EnsureOreNoVelocity(_o8175)
          _o8176.PlatformStand = true
          local _o8179, _o8180, _o8181, _o8182 = TheForgeLibrary:GetNpcStand(_o8173, 5), _o8175.Position, false, false
          while not _o8181 and not _o8182 and NonomyLibrary:ReturnFeatures()["Auto_Enhance_Gear"].State and not (Maid.AutoSellBusy or Maid.AutoForgeBusy) and TheForgeLibrary:ValidateCharacter(_o8174, _o8175, _o8176) do
            _o8181, _o8182, _o8180 = TheForgeLibrary:StepTowards(_o8175, _o8179, NonomyLibrary:ReturnFeatures()["Farm_Speed"]:GetValue(), Services.RunService.Heartbeat:Wait(), _o8180)
          end
          if _o8182 then
            Utility:Notify("Auto Enhance", "Got pulled back on the way to the Enhancer.", 4)
          end
          Utility:KillMaidInstance("AutoEnhanceNoclip")
          _o8176.PlatformStand = false
          if TheForgeLibrary:ValidateCharacter(_o8174, _o8175, _o8176) and (_o8175.Position - _o8179.Position).Magnitude < 3 then
            task.wait(0.5)
            for _o8183 = 1, 10 do
              _o8171 = TheForgeLibrary:GetPlayerData()
              _o8172 = _o8171.Gold >= _o8170["Keep_Gold"]:GetValue() and TheForgeLibrary:GetEnhanceTarget(_o8171, _o8170["Enhance_Up_To"]:GetValue())
              if not _o8172 then
                break
              end
              local _o8184, _o8185 = pcall(_o8168.InvokeServer, _o8168, _o8172.GUID)
              if _o8184 and type(_o8185) == "table" and _o8185.newLevel then
                Utility:Notify("Auto Enhance", _o8172.Type .. (_o8185.success and " is now +" or " failed at +") .. tostring(_o8185.newLevel) .. ".", 3)
              elseif not (_o8184 and type(_o8185) == "table") then
                break
              end
              task.wait(1.2)
            end
          end
          Utility:KillMaidInstance("AutoEnhanceBusy")
          _o8169 = true
        until true
        if not _o8169 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8111]:Slider({Name = "Enhance Up To", DisplayMethod = "Round", Minimum = 1, Maximum = 20, Default = 5, Callback = function(_o8186)
  end}, "WriteHere")
  Sections[_o8111]:Slider({Name = "Keep Gold", DisplayMethod = "Round", Minimum = 0, Maximum = 100000, Default = 1000, Callback = function(_o8187)
  end}, "WriteHere")
end
_o7938["Games/The Forge/Features/Race Rolling.lua"] = function(...)
  local _o8188 = "Race Rolling"
  Sections[_o8188]:Toggle({Name = "Auto Roll Race", KeybindEnabled = true, Default = false, Callback = function(_o8189)
    Utility:KillMaidInstance("AutoRollRace")
    if not _o8189 then
      return
    end
    Maid.AutoRollRace = task.spawn(function()
      local _o8190, _o8191 = TheForgeLibrary:GetRemote("RaceService", "Reroll"), false
      while NonomyLibrary:ReturnFeatures()["Auto_Roll_Race"].State do
        local _o8192, _o8193 = NonomyLibrary:ReturnFeatures(), TheForgeLibrary:GetPlayerData()
        if TheForgeLibrary:IsRaceGoalMet(_o8193.Race, _o8192["Stop_At_Rarity"]:GetSelected(), _o8192["Target_Races"]:GetOptions()) then
          if not _o8191 then
            Utility:Notify("Auto Roll Race", "Kept " .. _o8193.Race .. ".", 6)
            _o8191 = true
          end
        elseif (_o8193.Spins or 0) <= 0 then
          if not _o8191 then
            Utility:Notify("Auto Roll Race", "Out of spins, kept " .. _o8193.Race .. ".", 6)
            _o8191 = true
          end
        else
          _o8191 = false
          local _o8194 = require(Services.ReplicatedStorage.Shared.Packages.Knit).GetController("UIController").Modules.RaceUI:GetBannerId()
          local _o8195, _o8196 = pcall(_o8190.InvokeServer, _o8190, _o8194)
          if _o8195 and _o8196 then
            Utility:Notify("Auto Roll Race", "Rolled " .. tostring(_o8196) .. ".", 3)
          end
          task.wait(_o8192["Roll_Delay"]:GetValue())
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o8188]:Slider({Name = "Roll Delay", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 5, Default = 1.5, Callback = function(_o8197)
  end}, "WriteHere")
  Sections[_o8188]:Dropdown({Name = "Stop At Rarity", Search = false, Multi = false, Required = true, Options = {"Rare", "Epic", "Legendary", "Mythic", "Relic"}, Default = 3, Callback = function(_o8198)
  end}, "WriteHere")
  Sections[_o8188]:Dropdown({Name = "Target Races", Search = true, Multi = true, Required = false, Options = TheForgeLibrary:ReturnAllRaces(), Default = {}, Callback = function(_o8199)
  end}, "WriteHere")
end
_o7938["Games/The Forge/Features/Rewards.lua"] = function(...)
  local _o8200 = "Rewards"
  Sections[_o8200]:Toggle({Name = "Auto Claim Rewards", KeybindEnabled = true, Default = false, Callback = function(_o8201)
    Utility:KillMaidInstance("AutoClaimRewards")
    if not _o8201 then
      return
    end
    Maid.AutoClaimRewards = task.spawn(function()
      local _o8202, _o8203, _o8204 = TheForgeLibrary:GetRemote("DailyLoginService", "Claim"), TheForgeLibrary:GetRemote("SeasonalEventService", "Pledge"), TheForgeLibrary:GetRemote("SeasonalEventService", "ClaimQuest")
      while NonomyLibrary:ReturnFeatures()["Auto_Claim_Rewards"].State do
        local _o8205 = TheForgeLibrary:GetPlayerData()
        local _o8206, _o8207 = _o8205.Gold, _o8205.Exp
        for _o8208, _o8209 in ipairs(TheForgeLibrary.RewardClaims) do
          local _o8210 = TheForgeLibrary:GetRemote(_o8209[1], _o8209[2])
          pcall(_o8210.InvokeServer, _o8210)
          task.wait(0.5)
        end
        for _o8211, _o8212 in ipairs(TheForgeLibrary:GetClaimableDailyDays(_o8205)) do
          pcall(_o8202.InvokeServer, _o8202, _o8212)
          task.wait(0.5)
        end
        local _o8213, _o8214 = NonomyLibrary:ReturnFeatures()["Twilight_Side"]:GetSelected(), _o8205.Events and _o8205.Events.TwilightWar
        if _o8214 and (_o8214.Pledge or "") == "" and type(_o8213) == "string" and _o8213 ~= "" then
          pcall(_o8203.InvokeServer, _o8203, _o8213)
          task.wait(1)
        end
        if _o8214 and (_o8214.Pledge or "") ~= "" then
          for _o8215, _o8216 in ipairs(TheForgeLibrary:GetClaimableEventQuests(_o8205)) do
            pcall(_o8204.InvokeServer, _o8204, _o8216)
            task.wait(0.5)
          end
        end
        task.wait(1)
        if _o8205.Gold > _o8206 or _o8205.Exp > _o8207 then
          Utility:Notify("Auto Claim", "Claimed " .. math.floor(_o8205.Gold - _o8206) .. " gold and " .. math.floor(_o8205.Exp - _o8207) .. " EXP.", 5)
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Claim_Every_Minutes"]:GetValue() * 60)
      end
    end)
  end}, "WriteHere")
  Sections[_o8200]:Slider({Name = "Claim Every Minutes", DisplayMethod = "Round", Minimum = 1, Maximum = 30, Default = 5, Callback = function(_o8217)
  end}, "WriteHere")
  Sections[_o8200]:Dropdown({Name = "Twilight Side", Search = false, Multi = false, Required = false, Options = {"Heaven", "Hell"}, Default = {}, Callback = function(_o8218)
  end}, "WriteHere")
  Sections[_o8200]:Divider()
  Sections[_o8200]:Toggle({Name = "Auto Redeem Codes", KeybindEnabled = true, Default = false, Callback = function(_o8219)
    Utility:KillMaidInstance("AutoRedeemCodes")
    if not _o8219 then
      return
    end
    Maid.AutoRedeemCodes = task.spawn(function()
      local _o8220 = TheForgeLibrary:GetRemote("CodeService", "RedeemCode")
      for _o8221, _o8222 in ipairs(TheForgeLibrary.Codes) do
        if not NonomyLibrary:ReturnFeatures()["Auto_Redeem_Codes"].State then
          break
        end
        local _o8223, _o8224
        for _o8225 = 1, 5 do
          _o8223, _o8224 = pcall(_o8220.InvokeServer, _o8220, _o8222)
          if not (type(_o8224) == "table" and tostring(_o8224.Message):find("Too many")) then
            break
          end
          task.wait(6)
        end
        if type(_o8224) == "table" and _o8224.Success then
          Utility:Notify("Auto Redeem", "Redeemed " .. _o8222 .. ".", 5)
        end
        task.wait(3)
      end
    end)
  end}, "WriteHere")
end
_o7938["Games/The Forge/Features/Shop Cheats.lua"] = function(...)
  local _o8226 = "Shop Cheats"
  Sections[_o8226]:Toggle({Name = "Auto Buy Selected Pickaxe", KeybindEnabled = true, Default = false, Callback = function(_o8227)
    Utility:KillMaidInstance("AutoBuySelectedPickaxe")
    Utility:KillMaidInstance("AutoBuyNoclip")
    Utility:KillMaidInstance("AutoBuyBusy")
    if not _o8227 then
      return
    end
    Maid.AutoBuySelectedPickaxe = task.spawn(function()
      local _o8228, _o8229, _o8230 = TheForgeLibrary:GetRemote("ProximityService", "Purchase"), TheForgeLibrary:GetRemote("CharacterService", "EquipItem"), {}
      while NonomyLibrary:ReturnFeatures()["Auto_Buy_Selected_Pickaxe"].State do
        local _o8231 = false
        repeat
          task.wait(2)
          if Maid.AutoSellBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy then
            _o8231 = true
            break
          end
          local _o8232, _o8233, _o8234, _o8235 = NonomyLibrary:ReturnFeatures(), TheForgeLibrary:GetPlayerData(), TheForgeLibrary:GetOwnedEquipment(), Utility:GetCharacterTimeout()
          local _o8236, _o8237, _o8238, _o8239, _o8240 = _o8235 and _o8235:FindFirstChild("HumanoidRootPart"), _o8235 and _o8235:FindFirstChild("Humanoid"), (TheForgeLibrary:GetPickaxePower((TheForgeLibrary:GetBestOwnedPickaxe(_o8233) or {}).Name))
          for _o8241, _o8242 in pairs(_o8236 and _o8232["Select_Pickaxe_To_Buy"]:GetOptions() or {}) do
            local _o8243 = TheForgeLibrary:GetPickaxePower(_o8241)
            local _o8244 = _o8242 and not _o8234[_o8241] and _o8243 > _o8238 and os.clock() - (_o8230[_o8241] or -math.huge) > 300 and TheForgeLibrary:GetShopPrice(_o8241)
            local _o8245 = _o8244 and _o8244 <= _o8233.Gold and TheForgeLibrary:GetNpcStandCFrame(_o8241, 4)
            if _o8245 and TheForgeLibrary:GetRoute(_o8236.Position, _o8245.Position) then
              _o8239, _o8238, _o8240 = _o8241, _o8243, _o8245
            end
          end
          if _o8240 and TheForgeLibrary:ValidateCharacter(_o8235, _o8236, _o8237) then
            if Maid.AutoSellBusy or Maid.AutoBuyBusy or Maid.AutoForgeBusy or Maid.AutoQuestBusy or Maid.AutoEnhanceBusy then
              _o8231 = true
              break
            end
            Maid.AutoBuyBusy = true
            Utility:KillMaidInstance("OreTween")
            Maid.AutoBuyNoclip = Services.RunService.Stepped:Connect(function()
              for _o8246, _o8247 in pairs(_o8235:GetDescendants()) do
                if _o8247:IsA("BasePart") then
                  _o8247.CanCollide = false
                end
              end
            end)
            TheForgeLibrary:EnsureOreNoVelocity(_o8236)
            _o8237.PlatformStand = true
            local _o8248, _o8249, _o8250 = _o8236.Position, false, false
            while not _o8249 and not _o8250 and NonomyLibrary:ReturnFeatures()["Auto_Buy_Selected_Pickaxe"].State and not Maid.AutoSellBusy and TheForgeLibrary:ValidateCharacter(_o8235, _o8236, _o8237) do
              _o8249, _o8250, _o8248 = TheForgeLibrary:StepTowards(_o8236, _o8240, NonomyLibrary:ReturnFeatures()["Farm_Speed"]:GetValue(), Services.RunService.Heartbeat:Wait(), _o8248)
            end
            if _o8250 then
              _o8230[_o8239] = os.clock()
            end
            if _o8249 and not Maid.AutoSellBusy and TheForgeLibrary:ValidateCharacter(_o8235, _o8236, _o8237) then
              task.wait(0.5)
              pcall(_o8228.InvokeServer, _o8228, _o8239, 1)
              task.wait(0.5)
              if TheForgeLibrary:GetOwnedEquipment()[_o8239] then
                Utility:Notify("Auto Buy", "Bought " .. _o8239 .. ".", 5)
              end
            end
            _o8237.PlatformStand = false
            Utility:KillMaidInstance("AutoBuyNoclip")
            Utility:KillMaidInstance("AutoBuyBusy")
          end
          local _o8251 = _o8232["Equip_Best_Pickaxe"].State and TheForgeLibrary:GetBestOwnedPickaxe(_o8233)
          for _o8252 = 1, 2 do
            if not _o8251 or _o8233.Equipped.Pickaxe and _o8233.Equipped.Pickaxe.Name == _o8251.Name then
              break
            end
            pcall(_o8229.InvokeServer, _o8229, _o8251)
            task.wait(1)
          end
          _o8231 = true
        until true
        if not _o8231 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8226]:CheckBox({Name = "Equip Best Pickaxe", Default = true, Callback = function(_o8253)
  end}, "WriteHere")
  Sections[_o8226]:Dropdown({Name = "Select Pickaxe To Buy", Search = true, Multi = true, Required = false, Options = TheForgeLibrary:ReturnAllPickaxe(), Default = {}, Callback = function(_o8254)
  end}, "WriteHere")
end
_o7938["Games/The Forge/Library/TheForgeLibrary.lua"] = function(...)
  local _o8255, _o8256, _o8257 = {}, Services.ReplicatedStorage.Controllers, Services.ReplicatedStorage.Shared
  _o8255.MeltController = require(_o8256.ForgeController.MeltMinigame)
  _o8255.PourController = require(_o8256.ForgeController.PourMinigame)
  _o8255.HammerController = require(_o8256.ForgeController.HammerMinigame)
  _o8255.PurchaseController = require(_o8256.ProximityController.Purchase)
  _o8255.EquipmentData = require(_o8257.Data.Equipments)
  _o8255.EnemyData = require(_o8257.Data.Enemies)
  _o8255.BlacklistDuration = 300
  _o8255.BlacklistRadius = 40
  _o8255.TeleportThreshold = 50
  _o8255.SwingTime = 1
  _o8255.SwingsPerSecond = 2.3999999999999999
  _o8255.MobHitsPerSecond = 0.59999999999999998
  _o8255.UnknownMobDamage = 30
  _o8255.MobGangRadius = 15
  _o8255.RockData = require(_o8257.Data.Rock)
  _o8255.ForgeOreSlots = 4
  _o8255.RegionMargin = 4
  _o8255.RouteSampleStep = 6
  _o8255.LockedRegions = {["Goblin Cave"] = "UnlockedGoblinCaveDoor", DemoniteCave = "UnlockedDemoniteCaveDoor", FallenAngel = "UnlockedFallenAngelCaveDoor", Island3RedCave = "UnlockedRedCaveDoor", Island3RedCave2 = "UnlockedRedCaveDoor"}
  _o8255.UnlockGivers = {"Goblin King", "Skal"}
  _o8255.UnlockPrompts = {{Quest = "GoblinKingQuestFinal", Flag = "TookGoblinCaveKey", Prompt = "GoblinCaveKey"}, {Quest = "GoblinKingQuestFinal", Flag = "UnlockedGoblinCaveDoor", Prompt = "GoblinCaveDoor"}, {Quest = "SkalQuest", Flag = "UnlockedDemoniteCaveDoor", Prompt = "DemoniteCaveDoor"}}
  _o8255.ForgeMinigameFlags = {"Enable_Instant_Melt", "Enable_Instant_Pour", "Auto_Click_Mold", "Auto_Click_Dot"}
  _o8255.RaceData = require(_o8257.Data.Races)
  _o8255.IslandData = require(_o8257.Data.Islands)
  _o8255.QuestData = require(_o8257.Data.Quests)
  _o8255.DailyLoginUtil = require(_o8257.Utils.DailyLoginUtil)
  _o8255.Codes = {"AIDASAYSSORRY", "SORRYFORSHUTDOWNN!", "TWILIGHTWAR", "FORGECOMEBACK", "RAIDUPDSOON", "90KCCU", "FIRSTADMINEVENT", "PRISMATICSHARDS", "FORGG", "SORRYFORBUGS!!!", "GOATEDCOMMUNITY", "HALLOWEEN26", "GUILDS", "FORGEWEEKENDS9"}
  _o8255.RewardClaims = {{"MailService", "ClaimAll"}, {"CodexService", "ClaimAll"}, {"LevelRewardsService", "ClaimAll"}, {"SeasonalEventService", "ClaimAll"}, {"SeasonalEventService", "ClaimAllMilestones"}}
  function _o8255.GetRemote(_o8258, _o8259, _o8260)
    return _o8257.Packages.Knit.Services[_o8259].RF[_o8260]
  end
  function _o8255.GetPlayerData(_o8261)
    local _o8262 = require(_o8257.Packages.Knit).GetController("PlayerController")
    return _o8262 and _o8262.Replica and _o8262.Replica.Data
  end
  function _o8255.GetOwnedEquipment(_o8263)
    local _o8264, _o8265 = {}, _o8263:GetPlayerData()
    for _o8266, _o8267 in pairs(_o8265 and _o8265.Inventory.Equipments or {}) do
      if _o8267.Name then
        _o8264[_o8267.Name] = true
      end
    end
    return _o8264
  end
  function _o8255.GetOreRarity(_o8268, _o8269)
    if not _o8268.OreRarities then
      _o8268.OreRarities = {}
      for _o8270, _o8271 in pairs(require(_o8257.Data.Ore)) do
        if type(_o8271) == "table" and _o8271.Name then
          _o8268.OreRarities[_o8271.Name] = _o8271.Rarity
        end
      end
    end
    return _o8268.OreRarities[_o8269]
  end
  function _o8255.IsStashFull(_o8272)
    return _o8272.PurchaseController:GetRemainingStashCapacity() <= 0
  end
  function _o8255.GetEquipmentSpace(_o8273)
    local _o8274 = _o8273:GetRemote("StatusService", "GetPlayerEquipmentInfo")
    local _o8275, _o8276 = pcall(_o8274.InvokeServer, _o8274)
    if _o8275 and type(_o8276) == "table" then
      return _o8276.Count or 0, _o8276.Capacity or _o8276.MaxCount or math.huge
    end
    return 0, math.huge
  end
  function _o8255.IsWorseThanEquipped(_o8277, _o8278, _o8279)
    local _o8280, _o8281 = _o8277:GetGearScore(_o8279)
    local _o8282 = _o8281 and _o8278.Equipped[_o8281]
    return _o8282 ~= nil and _o8282.GUID ~= _o8279.GUID and _o8280 < (_o8277:GetGearScore(_o8282) or 0)
  end
  function _o8255.GetSellBaskets(_o8283, _o8284, _o8285, _o8286, _o8287, _o8288)
    local _o8289, _o8290, _o8291 = {}, {}, {}
    for _o8292, _o8293 in pairs(_o8284.Equipped or {}) do
      if type(_o8293) == "table" and _o8293.GUID then
        _o8291[_o8293.GUID] = true
      end
    end
    for _o8294 in pairs(_o8284.Favorites or {}) do
      _o8291[_o8294] = true
    end
    if _o8285.Ore then
      for _o8295, _o8296 in pairs(_o8284.Inventory) do
        local _o8297 = type(_o8296) == "number" and _o8296 > 0 and not _o8291[_o8295] and not _o8287[_o8295] and _o8283:GetOreRarity(_o8295)
        if _o8297 and _o8286[_o8297] then
          _o8289[_o8295] = _o8296
        end
      end
    end
    for _o8298, _o8299 in pairs(_o8284.Inventory.Equipments) do
      local _o8300 = _o8299.GUID and _o8299.Type and _o8283.EquipmentData:GetItemType(_o8299.Type)
      if _o8300 and _o8285[_o8300] and not _o8291[_o8299.GUID] and _o8286[_o8283:GetOreRarity(_o8299.Ore)] and (not _o8288 or _o8283:IsWorseThanEquipped(_o8284, _o8299)) then
        _o8290[_o8299.GUID] = true
      end
    end
    return next(_o8289) and _o8289, next(_o8290) and _o8290
  end
  function _o8255.GetNpcStandCFrame(_o8301, _o8302, _o8303)
    local _o8304 = Services.Workspace.Proximity:FindFirstChild(_o8302)
    if not _o8304 then
      return nil
    end
    local _o8305 = _o8304:GetPivot()
    local _o8306 = _o8305.Position + _o8305.LookVector * _o8303
    return CFrame.lookAt(_o8306, Vector3.new(_o8305.Position.X, _o8306.Y, _o8305.Position.Z))
  end
  function _o8255.GetShopPrice(_o8307, _o8308)
    local _o8309 = Services.Workspace.Proximity:FindFirstChild(_o8308)
    local _o8310 = _o8309 and _o8309:FindFirstChild("BillboardGui", true)
    local _o8311 = _o8310 and _o8310:FindFirstChild("Cash") and _o8310.Cash:FindFirstChild("Price")
    return _o8311 and tonumber((_o8311.Text:gsub("[^%d%.]", "")))
  end
  function _o8255.GetBestOwnedPickaxe(_o8312, _o8313)
    local _o8314, _o8315 = -1
    for _o8316, _o8317 in pairs(_o8313.Inventory.Equipments) do
      local _o8318 = _o8317.Name and _o8312.EquipmentData.Items.Pickaxe[_o8317.Name]
      if _o8318 and (_o8318["Mine Power"] or 0) > _o8314 then
        _o8315, _o8314 = _o8317, _o8318["Mine Power"] or 0
      end
    end
    return _o8315
  end
  function _o8255.GetClaimableDailyDays(_o8319, _o8320)
    local _o8321 = {}
    for _o8322 = 1, _o8319.DailyLoginUtil.TotalDays or 7 do
      if _o8319.DailyLoginUtil.CanClaimReward(_o8320.DailyLogin, _o8322) then
        table.insert(_o8321, _o8322)
      end
    end
    return _o8321
  end
  function _o8255.ReturnAllRaces(_o8323)
    local _o8324 = {}
    for _o8325, _o8326 in pairs(_o8323.RaceData.Races) do
      if _o8326.Rarity ~= "Unobtainable" then
        table.insert(_o8324, _o8325)
      end
    end
    table.sort(_o8324)
    return _o8324
  end
  function _o8255.GetRarityRank(_o8327, _o8328)
    return table.find(_o8327.RaceData.RarityOrder, _o8328) or 0
  end
  function _o8255.IsRaceGoalMet(_o8329, _o8330, _o8331, _o8332)
    local _o8333 = _o8329.RaceData.Races[_o8330]
    return _o8332[_o8330] == true or _o8333 ~= nil and _o8329:GetRarityRank(_o8333.Rarity) >= _o8329:GetRarityRank(_o8331)
  end
  function _o8255.GetOreMultiplier(_o8334, _o8335)
    if not _o8334.OreMultipliers then
      _o8334.OreMultipliers = {}
      for _o8336, _o8337 in pairs(require(_o8257.Data.Ore)) do
        if type(_o8337) == "table" and _o8337.Name then
          _o8334.OreMultipliers[_o8337.Name] = _o8337.Multiplier or 0
        end
      end
    end
    return _o8334.OreMultipliers[_o8335]
  end
  function _o8255.BuildForgeOres(_o8338, _o8339, _o8340, _o8341, _o8342)
    local _o8343, _o8344 = {}, {}
    for _o8345, _o8346 in pairs(_o8340) do
      local _o8347 = _o8346 and type(_o8339[_o8345]) == "number" and _o8339[_o8345] - (_o8342 and _o8342[_o8345] or 0)
      if _o8347 and _o8347 > 0 and _o8338:GetOreMultiplier(_o8345) then
        _o8344[_o8345] = _o8347
        table.insert(_o8343, _o8345)
      end
    end
    table.sort(_o8343, function(_o8348, _o8349)
      return _o8338:GetOreMultiplier(_o8348) > _o8338:GetOreMultiplier(_o8349)
    end)
    local _o8350, _o8351 = {}, _o8341
    for _o8352 = 1, _o8338.ForgeOreSlots do
      for _o8353, _o8354 in ipairs(_o8351 > 0 and _o8343 or {}) do
        local _o8355 = {}
        for _o8356, _o8357 in ipairs(_o8343) do
          if _o8357 ~= _o8354 then
            table.insert(_o8355, _o8344[_o8357])
          end
        end
        table.sort(_o8355, function(_o8358, _o8359)
          return _o8358 > _o8359
        end)
        local _o8360 = _o8344[_o8354]
        for _o8361 = 1, math.min(_o8338.ForgeOreSlots - _o8352, #_o8355) do
          _o8360 = _o8360 + _o8355[_o8361]
        end
        if _o8360 >= _o8351 then
          _o8350[_o8354] = math.min(_o8344[_o8354], _o8351)
          _o8351 = _o8351 - _o8350[_o8354]
          table.remove(_o8343, _o8353)
          break
        end
      end
    end
    return _o8351 == 0 and _o8350 or nil
  end
  function _o8255.GetGearScore(_o8362, _o8363)
    local _o8364 = _o8363.GUID and _o8363.Type and _o8362.EquipmentData:GetItemType(_o8363.Type)
    if _o8364 == "Weapon" then
      local _o8365, _o8366 = pcall(_o8362.EquipmentData.CalculateDamage, _o8362.EquipmentData, _o8363)
      return _o8365 and _o8366 or 0, "Weapon"
    elseif _o8364 == "Armor" then
      local _o8367, _o8368 = pcall(_o8362.EquipmentData.CalculateFlatHealth, _o8362.EquipmentData, _o8363)
      local _o8369 = _o8362.EquipmentData:GetItemData(_o8363.Type)
      return _o8367 and _o8368 or 0, _o8369 and _o8369.EquipSlot
    end
  end
  function _o8255.GetGearUpgrades(_o8370, _o8371)
    local _o8372 = {}
    for _o8373, _o8374 in pairs(_o8371.Inventory.Equipments) do
      local _o8375, _o8376 = _o8370:GetGearScore(_o8374)
      if _o8376 and (not _o8372[_o8376] or _o8375 > _o8372[_o8376].Score) then
        _o8372[_o8376] = {Item = _o8374, Score = _o8375}
      end
    end
    local _o8377 = {}
    for _o8378, _o8379 in pairs(_o8372) do
      local _o8380 = _o8371.Equipped[_o8378]
      if not _o8380 or _o8380.GUID ~= _o8379.Item.GUID then
        table.insert(_o8377, {Slot = _o8378, Item = _o8379.Item})
      end
    end
    return _o8377
  end
  function _o8255.GetController(_o8381, _o8382)
    return require(_o8257.Packages.Knit).GetController(_o8382)
  end
  function _o8255.FireButton(_o8383, _o8384)
    for _o8385, _o8386 in ipairs({"Activated", "MouseButton1Click"}) do
      local _o8387 = getconnections(_o8384[_o8386])
      if #_o8387 > 0 then
        for _o8388, _o8389 in ipairs(_o8387) do
          _o8389:Fire()
        end
        return true
      end
    end
    return false
  end
  function _o8255.CloseForge(_o8390)
    local _o8391, _o8392 = _o8390:GetController("ForgeController"), _o8390:ReturnActiveForgeUI()
    if _o8391.ForgeActive and _o8392 and _o8391.Sequence == "OreSelect" then
      _o8390:FireButton(_o8392.OreSelect.OresFrame.Frame.Close)
    end
  end
  function _o8255.ReturnAllOres(_o8393)
    local _o8394 = {}
    for _o8395, _o8396 in pairs(require(_o8257.Data.Ore)) do
      if type(_o8396) == "table" and _o8396.Name and _o8396.Rarity ~= "Unobtainable" then
        table.insert(_o8394, _o8396.Name)
      end
    end
    table.sort(_o8394)
    return _o8394
  end
  function _o8255.GetQuestDefinition(_o8397, _o8398)
    local _o8399 = _o8397.QuestData.Quests or _o8397.QuestData
    return _o8399[_o8398]
  end
  function _o8255.GetQuestObjectives(_o8400, _o8401)
    local _o8402 = {}
    for _o8403, _o8404 in pairs(_o8401.Quests or {}) do
      for _o8405, _o8406 in pairs(_o8404.Progress or {}) do
        table.insert(_o8402, {QuestId = _o8403, Index = _o8405, Type = _o8406.questType, Target = _o8406.target, Done = (_o8406.currentProgress or 0) >= (_o8406.requiredAmount or 1)})
      end
    end
    return _o8402
  end
  function _o8255.GetQuestTargets(_o8407, _o8408, _o8409)
    local _o8410 = {}
    for _o8411, _o8412 in ipairs(_o8407:GetQuestObjectives(_o8408)) do
      if _o8412.Type == _o8409 and not _o8412.Done and type(_o8412.Target) == "string" then
        _o8410[_o8412.Target] = true
      end
    end
    return _o8410
  end
  function _o8255.GetBringRequirements(_o8413, _o8414, _o8415)
    local _o8416 = _o8413:GetQuestDefinition(_o8414)
    local _o8417 = _o8416 and _o8416.Objectives and _o8416.Objectives[_o8415]
    local _o8418 = _o8417 and _o8417.Description or ""
    if not _o8418:match("^Bring") then
      return nil
    end
    local _o8419 = {Items = {}, Gold = 0}
    for _o8420, _o8421 in _o8418:gmatch("(%d+)%s+([%a' ]+)") do
      _o8421 = _o8421:gsub("%s+and%s*$", ""):gsub("%s+$", "")
      if _o8421 == "gold" then
        _o8419.Gold = _o8419.Gold + tonumber(_o8420)
      else
        local _o8422 = _o8421:gsub("s$", "")
        _o8419.Items[not _o8413:GetOreRarity(_o8421) and _o8413:GetOreRarity(_o8422) and _o8422 or _o8421] = tonumber(_o8420)
      end
    end
    return _o8419
  end
  function _o8255.HasRequirements(_o8423, _o8424, _o8425)
    if (_o8424.Gold or 0) < _o8425.Gold then
      return false
    end
    for _o8426, _o8427 in pairs(_o8425.Items) do
      if (tonumber(_o8424.Inventory[_o8426]) or 0) < _o8427 then
        return false
      end
    end
    return true
  end
  function _o8255.GetQuestItemNeeds(_o8428, _o8429, _o8430)
    local _o8431 = {}
    for _o8432, _o8433 in ipairs(_o8428:GetQuestObjectives(_o8429)) do
      local _o8434 = not _o8433.Done and _o8433.Type == "Extra" and _o8428:GetBringRequirements(_o8433.QuestId, _o8433.Index)
      for _o8435, _o8436 in pairs(_o8434 and _o8434.Items or {}) do
        _o8431[_o8435] = (_o8431[_o8435] or 0) + _o8436
      end
    end
    for _o8437, _o8438 in pairs(_o8430 and _o8431 or {}) do
      if (tonumber(_o8429.Inventory[_o8437]) or 0) >= _o8438 then
        _o8431[_o8437] = nil
      end
    end
    return _o8431
  end
  function _o8255.GetRocksForOres(_o8439, _o8440)
    local _o8441 = {}
    for _o8442, _o8443 in pairs(_o8439.RockData) do
      for _o8444, _o8445 in pairs(type(_o8443) == "table" and _o8443.Ores or {}) do
        if _o8440[_o8445] then
          _o8441[_o8442] = true
          break
        end
      end
    end
    return _o8441
  end
  function _o8255.GetUnlockPrompt(_o8446, _o8447)
    local _o8448, _o8449 = _o8447.CompletedQuests or {}, _o8447.MiscDialogues or {}
    for _o8450, _o8451 in ipairs(_o8446.UnlockPrompts) do
      if _o8448[_o8451.Quest] and not _o8449[_o8451.Flag] then
        return _o8446:FindNpc(_o8451.Prompt)
      end
    end
  end
  function _o8255.GetSafeStand(_o8452, _o8453, _o8454)
    local _o8455, _o8456 = _o8453:GetPivot(), _o8452:GetRegionBlocks()
    for _o8457 = 0, 7 do
      local _o8458 = (_o8455 * CFrame.Angles(0, math.rad(_o8457 * 45), 0)).LookVector * Vector3.new(1, 0, 1)
      local _o8459 = _o8455.Position + (_o8458.Magnitude > 0.01 and _o8458.Unit or Vector3.zAxis) * _o8454
      if not _o8452:IsPositionLocked(_o8456, _o8459) then
        return CFrame.lookAt(_o8459, Vector3.new(_o8455.Position.X, _o8459.Y, _o8455.Position.Z))
      end
    end
    return _o8452:GetNpcStand(_o8453, _o8454)
  end
  function _o8255.GetQuestTurnIns(_o8460, _o8461)
    local _o8462 = {}
    for _o8463, _o8464 in pairs(_o8461.Quests or {}) do
      local _o8465, _o8466 = _o8460:GetQuestDefinition(_o8463), true
      for _o8467, _o8468 in pairs(_o8464.Progress or {}) do
        if (_o8468.currentProgress or 0) < (_o8468.requiredAmount or 1) then
          _o8466 = false
        end
      end
      if _o8466 and _o8465 and not _o8465.AutoComplete and _o8465.Npc then
        table.insert(_o8462, _o8465.Npc)
      end
    end
    return _o8462
  end
  function _o8255.GetQuestGivers(_o8469, _o8470)
    local _o8471, _o8472, _o8473, _o8474 = _o8469.QuestData.Quests or _o8469.QuestData, _o8470.CompletedQuests or {}, {}, {}
    for _o8475, _o8476 in pairs(_o8471) do
      local _o8477 = type(_o8476) == "table" and _o8476.Npc
      if _o8477 and not _o8474[_o8477] and not _o8472[_o8475] and not _o8470.Quests[_o8475] and not _o8477:find("Abyss") and _o8469:FindNpc(_o8477) then
        _o8474[_o8477] = true
        table.insert(_o8473, _o8477)
      end
    end
    local function _o8478(_o8479)
      return _o8479:find("Sensei") and 0 or table.find(_o8469.UnlockGivers, _o8479) or #_o8469.UnlockGivers + 1
    end
    table.sort(_o8473, function(_o8480, _o8481)
      return _o8478(_o8480) < _o8478(_o8481) or _o8478(_o8480) == _o8478(_o8481) and _o8480 < _o8481
    end)
    return _o8473
  end
  function _o8255.FindNpc(_o8482, _o8483)
    return Services.Workspace.Proximity:FindFirstChild(_o8483)
  end
  function _o8255.GetNpcStand(_o8484, _o8485, _o8486)
    local _o8487 = _o8485:GetPivot()
    local _o8488 = _o8487.Position + _o8487.LookVector * _o8486
    return CFrame.lookAt(_o8488, Vector3.new(_o8487.Position.X, _o8488.Y, _o8487.Position.Z))
  end
  function _o8255.FireNpcPrompt(_o8489, _o8490)
    local _o8491 = _o8490:FindFirstChildWhichIsA("ProximityPrompt", true)
    if _o8491 then
      fireproximityprompt(_o8491)
    end
    return _o8491 ~= nil
  end
  function _o8255.GetTwilightWar(_o8492)
    local _o8493 = _o8257.Data:FindFirstChild("Events") and _o8257.Data.Events:FindFirstChild("TwilightWar")
    local _o8494, _o8495 = pcall(require, _o8493)
    return _o8494 and type(_o8495) == "table" and _o8495 or nil
  end
  function _o8255.GetClaimableEventQuests(_o8496, _o8497)
    local _o8498, _o8499, _o8500 = _o8496:GetTwilightWar(), _o8497.Events and _o8497.Events.TwilightWar and _o8497.Events.TwilightWar.Quests or {}, {}
    for _o8501, _o8502 in pairs(_o8498 and _o8498.Weeks or {}) do
      for _o8503, _o8504 in pairs(_o8502.Quests or {}) do
        local _o8505 = _o8499[_o8504.Id]
        if _o8505 and not _o8505.Claimed and (_o8505.Progress or 0) >= (_o8504.Goal or math.huge) then
          table.insert(_o8500, _o8504.Id)
        end
      end
    end
    return _o8500
  end
  function _o8255.IsDialogueOpen(_o8506)
    local _o8507 = Utility:GetUserInterface():FindFirstChild("DialogueUI")
    for _o8508, _o8509 in ipairs(_o8507 and _o8507:GetDescendants() or {}) do
      if _o8509:IsA("TextLabel") and _o8509.Visible and #_o8509.Text > 3 and _o8509.AbsoluteSize.X > 0 then
        return true
      end
    end
    return false
  end
  function _o8255.ClickDialogueResponse(_o8510, _o8511)
    local _o8512, _o8513, _o8514 = Utility:GetUserInterface():FindFirstChild("DialogueUI"), nil, nil
    for _o8515, _o8516 in ipairs(_o8512 and _o8512.ResponseBillboard:GetDescendants() or {}) do
      if _o8516:IsA("GuiButton") and _o8516.Visible and _o8516.AbsoluteSize.X > 0 then
        local _o8517 = ""
        for _o8518, _o8519 in ipairs(_o8516.Parent:GetDescendants()) do
          if _o8519:IsA("TextLabel") then
            _o8517 = _o8517 .. _o8519.Text
          end
        end
        local _o8520 = _o8516:IsA("TextButton") and _o8516.Text or ""
        local _o8521 = (tonumber(_o8517:match("(%d+)%.")) or 1) - ((_o8520:find("NEW QUEST") or _o8520:find("78beff")) and 100 or 0)
        if not _o8514 or (_o8511 and _o8521 > _o8514 or not _o8511 and _o8521 < _o8514) then
          _o8513, _o8514 = _o8516, _o8521
        end
      end
    end
    if _o8513 then
      for _o8522, _o8523 in ipairs(getconnections(_o8513.MouseButton1Click)) do
        _o8523:Fire()
      end
    end
    return _o8513 ~= nil
  end
  function _o8255.GetPickaxePower(_o8524, _o8525)
    local _o8526 = _o8524.EquipmentData.Items.Pickaxe[_o8525]
    return _o8526 and _o8526["Mine Power"] or 0
  end
  function _o8255.GetNextIsland(_o8527, _o8528)
    for _o8529, _o8530 in ipairs(_o8527.IslandData.Data) do
      if _o8530.Name == _o8528.CurrentIsland then
        local _o8531 = _o8527.IslandData.Data[_o8529 + 1]
        local _o8532, _o8533 = pcall(_o8531 and _o8531.CheckRequirements or error, _o8528)
        return _o8531 and _o8532 and type(_o8533) == "table" and _o8533.AllMet and _o8531.Name or nil
      end
    end
  end
  function _o8255.CanEnhance(_o8534, _o8535, _o8536)
    local _o8537 = _o8534:GetRemote("EnhanceService", "GetUpgradeRequirements")
    local _o8538, _o8539 = pcall(_o8537.InvokeServer, _o8537, _o8536)
    if not _o8538 or type(_o8539) ~= "table" then
      return false
    end
    local _o8540 = {}
    for _o8541, _o8542 in pairs(_o8535.Inventory.Misc) do
      if _o8542.Name then
        _o8540[_o8542.Name] = (_o8540[_o8542.Name] or 0) + (_o8542.Quantity or 1)
      end
    end
    for _o8543, _o8544 in pairs(_o8539.materials or {}) do
      local _o8545 = _o8544.material
      if not _o8545 or (_o8540[_o8545.Name] or 0) < (_o8544.quantity or 1) then
        return false
      end
    end
    return _o8535.Gold >= (_o8539.totalPrice or 0)
  end
  function _o8255.GetEnhanceTarget(_o8546, _o8547, _o8548)
    local _o8549 = {}
    for _o8550, _o8551 in pairs(_o8547.Equipped) do
      if _o8550 ~= "Pickaxe" and type(_o8551) == "table" and _o8551.GUID and (_o8551.Upgrade or 0) < _o8548 then
        table.insert(_o8549, _o8551)
      end
    end
    table.sort(_o8549, function(_o8552, _o8553)
      return (_o8552.Upgrade or 0) < (_o8553.Upgrade or 0)
    end)
    for _o8554, _o8555 in ipairs(_o8549) do
      if _o8546:CanEnhance(_o8547, _o8555) then
        return _o8555
      end
    end
  end
  function _o8255.GetUnattachedRunes(_o8556, _o8557)
    local _o8558 = {}
    for _o8559, _o8560 in pairs(_o8557.Inventory.Equipments) do
      for _o8561, _o8562 in pairs(_o8560.Runes or {}) do
        _o8558[type(_o8562) == "table" and _o8562.GUID or _o8562] = true
      end
    end
    local _o8563 = {}
    for _o8564, _o8565 in pairs(_o8557.Inventory.Misc) do
      if _o8565.GUID and _o8565.Id and _o8565.Traits and not _o8558[_o8565.GUID] then
        table.insert(_o8563, _o8565.GUID)
      end
    end
    return _o8563
  end
  function _o8255.IsBlacklisted(_o8566, _o8567, _o8568, _o8569)
    local _o8570, _o8571 = os.clock(), _o8567.Ores[_o8568]
    if _o8571 and _o8570 - _o8571 <= _o8566.BlacklistDuration then
      return true
    end
    for _o8572 = #_o8567.Areas, 1, -1 do
      local _o8573 = _o8567.Areas[_o8572]
      if _o8570 - _o8573.Time > _o8566.BlacklistDuration then
        table.remove(_o8567.Areas, _o8572)
      elseif (_o8569 - _o8573.Position).Magnitude <= _o8566.BlacklistRadius then
        return true
      end
    end
    return false
  end
  function _o8255.BlacklistRock(_o8574, _o8575, _o8576)
    local _o8577 = os.clock()
    _o8575.Ores[_o8576] = _o8577
    table.insert(_o8575.Areas, {Position = _o8574:GetRockPosition(_o8576), Time = _o8577})
  end
  function _o8255.DetectTeleport(_o8578, _o8579, _o8580)
    return (_o8580 - _o8579).Magnitude > _o8578.TeleportThreshold
  end
  function _o8255.GetMinePower(_o8581)
    local _o8582 = Utility:GetCharacterTimeout()
    local _o8583 = _o8582 and _o8582:FindFirstChildWhichIsA("Tool")
    if not _o8583 or not _o8583.Name:match("Pickaxe") then
      _o8583 = nil
      for _o8584, _o8585 in pairs(Utility:GetUserBackpack():GetChildren()) do
        if _o8585.Name:match("Pickaxe") and _o8585:GetAttribute("IsHoldable") then
          _o8583 = _o8585
          break
        end
      end
    end
    local _o8586 = _o8583 and _o8583:GetAttribute("ItemJSON")
    if not _o8586 then
      return 0
    end
    local _o8587 = _o8581.EquipmentData.Items.Pickaxe[Services.HttpService:JSONDecode(_o8586).Name]
    return _o8587 and _o8587["Mine Power"] or 0
  end
  function _o8255.ResetPlayerOrientation(_o8588, _o8589)
    local _o8590 = _o8589.CFrame
    local _o8591 = _o8590.LookVector
    local _o8592 = Vector3.new(_o8591.X, 0, _o8591.Z)
    if _o8592.Magnitude < 0.01 then
      _o8592 = Vector3.new(0, 0, -1)
    end
    _o8589.CFrame = CFrame.new(_o8590.Position, _o8590.Position + _o8592.Unit)
  end
  function _o8255.ValidateCharacter(_o8593, _o8594, _o8595, _o8596)
    return _o8594 and _o8595 and _o8596 and _o8596.Health > 0 and _o8595:IsDescendantOf(Services.Workspace)
  end
  function _o8255.FindComet(_o8597, _o8598, _o8599)
    local _o8600, _o8601, _o8602, _o8603 = Services.Workspace:FindFirstChild("CometRocks"), _o8597:GetRegionBlocks(), math.huge
    for _o8604, _o8605 in ipairs(_o8600 and _o8600:GetChildren() or {}) do
      if _o8605:IsA("Model") then
        local _o8606 = _o8605:GetPivot().Position
        local _o8607 = (_o8606 - _o8598).Magnitude
        if _o8607 < _o8602 and not _o8597:IsBlacklisted(_o8599, _o8605, _o8606) and not _o8597:IsPositionLocked(_o8601, _o8606) then
          _o8603, _o8602 = _o8605, _o8607
        end
      end
    end
    return _o8603
  end
  function _o8255.FindBestOre(_o8608, _o8609)
    local _o8610 = Services.Workspace:FindFirstChild("Rocks")
    if not _o8610 then
      return nil
    end
    local _o8611, _o8612, _o8613, _o8614, _o8615 = Utility:GetPlayer(), _o8608:GetRegionBlocks(), nil, math.huge, math.max(_o8609.MinePower, 1)
    for _o8616, _o8617 in pairs(_o8610:GetChildren()) do
      local _o8618 = false
      repeat
        if not _o8617:IsA("Folder") then
          _o8618 = true
          break
        end
        for _o8619, _o8620 in pairs(_o8617:GetChildren()) do
          local _o8621 = false
          repeat
            local _o8622 = _o8620:FindFirstChildWhichIsA("Model")
            if not _o8622 or not _o8609.SelectedOres[_o8622.Name] then
              _o8621 = true
              break
            end
            local _o8623 = _o8608:GetRockPosition(_o8622)
            if _o8608:IsBlacklisted(_o8609.Blacklist, _o8622, _o8623) or _o8608:IsPositionLocked(_o8612, _o8623) then
              _o8621 = true
              break
            end
            local _o8624, _o8625 = _o8622:GetAttribute("Health"), _o8622:GetAttribute("RequiredDamage") or 0
            if _o8609.MinePower < _o8625 then
              _o8621 = true
              break
            end
            if not _o8624 or _o8624 <= 0 or _o8624 < _o8609.MinHealth then
              _o8621 = true
              break
            end
            local _o8626 = _o8622:GetAttribute("LastHitPlayer")
            if _o8609.IgnoreOthersOre and _o8626 and _o8626 ~= _o8611.Name then
              _o8621 = true
              break
            end
            local _o8627 = (_o8623 - _o8609.HumanoidRootPart.Position).Magnitude
            if _o8627 > _o8609.MaxDistance then
              _o8621 = true
              break
            end
            local _o8628 = false
            for _o8629, _o8630 in pairs(Services.Players:GetPlayers()) do
              local _o8631 = _o8630 ~= _o8611 and _o8630.Character and _o8630.Character:FindFirstChild("HumanoidRootPart")
              if _o8631 and (_o8631.Position - _o8623).Magnitude <= 10 then
                _o8628 = true
                break
              end
            end
            if not _o8628 then
              local _o8632 = _o8609.PrioritizeHealth and _o8624 or _o8627 / _o8609.FarmSpeed + math.ceil(_o8624 / _o8615) * _o8608.SwingTime
              if _o8632 < _o8614 then
                _o8614 = _o8632
                _o8613 = _o8622
              end
            end
            _o8621 = true
          until true
          if not _o8621 then
            break
          end
        end
        _o8618 = true
      until true
      if not _o8618 then
        break
      end
    end
    return _o8613
  end
  function _o8255.GetApproachSteps(_o8633, _o8634, _o8635, _o8636)
    local _o8637, _o8638 = {}, _o8634
    for _o8639, _o8640 in ipairs(_o8636 and {Vector3.new(_o8634.X, _o8635.Y, _o8634.Z), _o8635} or {_o8635}) do
      local _o8641 = _o8633:GetRoute(_o8638, _o8640)
      if not _o8641 then
        return nil
      end
      table.move(_o8641, 1, #_o8641, #_o8637 + 1, _o8637)
      _o8638 = _o8640
    end
    return _o8637
  end
  function _o8255.GetMineCFrame(_o8642, _o8643, _o8644, _o8645)
    local _o8646 = _o8644 - _o8643
    if _o8646.Magnitude < 0.5 then
      return CFrame.new(_o8643)
    end
    local _o8647 = math.abs(_o8646.Unit.Y) > 0.94999999999999996 and Vector3.zAxis or Vector3.yAxis
    local _o8648 = CFrame.lookAt(_o8643, _o8644, _o8647)
    return _o8645 and _o8648 * CFrame.Angles(0, 0, math.rad(90)) or _o8648
  end
  function _o8255.MineOre(_o8649, _o8650)
    local _o8651 = _o8650.BestRock and _o8650.BestRock.Parent and (_o8650.BestRock:GetAttribute("Health") or 1)
    if not _o8651 or _o8651 <= 0 then
      return false
    end
    if (_o8650.MineCFrame.Position - _o8650.HumanoidRootPart.Position).Magnitude > _o8649.TeleportThreshold then
      return false
    end
    _o8650.HumanoidRootPart.CFrame = _o8650.MineCFrame
    if _o8650.ToolActivatedRemote then
      _o8650.ToolActivatedRemote:InvokeServer("Pickaxe")
    end
    return true
  end
  function _o8255.ReturnActiveForgeUI(_o8652, _o8653)
    local _o8654 = Utility:GetUserInterface():FindFirstChild("Forge")
    return _o8654 and _o8653 and _o8654:FindFirstChild(_o8653) or not _o8653 and _o8654 or nil
  end
  function _o8255.GetNoteClickDelay(_o8655, _o8656, _o8657)
    local _o8658, _o8659, _o8660 = _o8656.Lifetime, _o8656.TimingIntervals, nil
    for _o8661, _o8662 in ipairs(_o8659) do
      if _o8662.Name == _o8657 then
        _o8660 = _o8662.Interval
        break
      end
    end
    _o8660 = _o8660 or _o8659[1] and _o8659[1].Interval or 0.10000000000000001
    local _o8663 = _o8658 * 25 / 44
    if _o8657 == "Perfect" then
      return _o8663
    elseif _o8657 == "Great" then
      return _o8663 - _o8660 / 2
    elseif _o8657 == "Good" then
      return _o8663 - _o8660 + 0.050000000000000003
    elseif _o8657 == "Ok" then
      return _o8663 - _o8660 + 0.02
    elseif _o8657 == "Bad" then
      return math.random(1, 2) == 1 and 0.050000000000000003 or _o8658 - 0.050000000000000003
    end
    return 0
  end
  function _o8255.FindNewNote(_o8664, _o8665, _o8666)
    for _o8667, _o8668 in ipairs(_o8665:GetChildren()) do
      if _o8668:IsA("TextButton") and not table.find(_o8666, _o8668) then
        return _o8668
      end
    end
  end
  function _o8255.ClickNote(_o8669, _o8670)
    for _o8671, _o8672 in pairs(getconnections(_o8670.MouseButton1Click)) do
      _o8672:Fire()
    end
  end
  function _o8255.EquipTool(_o8673, _o8674)
    local _o8675 = Utility:GetCharacterTimeout()
    local _o8676 = _o8675 and _o8675:FindFirstChild("Humanoid")
    if not _o8676 then
      return
    end
    local _o8677 = _o8675:FindFirstChildWhichIsA("Tool")
    if _o8677 and _o8677.Name:match(_o8674) then
      return
    end
    if _o8677 then
      _o8676:UnequipTools()
      task.wait(0.10000000000000001)
    end
    for _o8678, _o8679 in pairs(Utility:GetUserBackpack():GetChildren()) do
      if _o8679:IsA("Tool") and _o8679.Name:match(_o8674) then
        _o8676:EquipTool(_o8679)
        break
      end
    end
  end
  function _o8255.GetMobType(_o8680, _o8681)
    return (_o8681.Name:gsub("%d+$", ""):gsub("%s", ""))
  end
  function _o8255.GetMobDamage(_o8682, _o8683, _o8684)
    if not _o8682.EnemyByType then
      _o8682.EnemyByType = {}
      for _o8685, _o8686 in pairs(_o8682.EnemyData) do
        if type(_o8686) == "table" and _o8686.Name then
          _o8682.EnemyByType[(_o8686.Name:gsub("%s", ""))] = _o8686
        end
      end
    end
    local _o8687 = _o8682.EnemyByType[_o8682:GetMobType(_o8683)]
    if not _o8687 then
      return _o8682.UnknownMobDamage
    end
    local _o8688 = _o8687.HealthScalingPerLevel and _o8687.HealthScalingPerLevel > 0 and math.max(math.floor((_o8684.MaxHealth - (_o8687.BaseHealth or 0)) / _o8687.HealthScalingPerLevel) + 1, 1) or 1
    return (_o8687.MaxDamage or _o8687.Damage or _o8682.UnknownMobDamage) * (1 + (_o8687.DamageScalingPerLevel or 0) * (_o8688 - 1))
  end
  function _o8255.GetWeaponDps(_o8689, _o8690)
    local _o8691 = _o8690.Equipped and _o8690.Equipped.Weapon
    local _o8692 = type(_o8691) == "table" and _o8689:GetGearScore(_o8691) or 1
    return math.max(_o8692 * _o8689.SwingsPerSecond, 0.5)
  end
  function _o8255.FindBestMob(_o8693, _o8694, _o8695, _o8696, _o8697, _o8698, _o8699, _o8700)
    local _o8701 = Services.Workspace:FindFirstChild("Living")
    if not _o8701 then
      return nil
    end
    local _o8702 = {}
    for _o8703, _o8704 in pairs(_o8694) do
      if _o8704 then
        _o8702[(_o8703:gsub("%s", ""))] = true
      end
    end
    local _o8705 = {}
    for _o8706, _o8707 in ipairs(_o8701:GetChildren()) do
      local _o8708, _o8709 = _o8707:FindFirstChildWhichIsA("Humanoid"), _o8707:FindFirstChild("HumanoidRootPart")
      if _o8709 and _o8708 and _o8708.Health > 0 and _o8707:GetAttribute("IsNpc") then
        table.insert(_o8705, {Model = _o8707, Root = _o8709, Humanoid = _o8708, Damage = _o8693:GetMobDamage(_o8707, _o8708)})
      end
    end
    local _o8710, _o8711, _o8712 = _o8693:GetRegionBlocks(), math.huge
    for _o8713, _o8714 in ipairs(_o8705) do
      local _o8715 = (_o8714.Root.Position - _o8695).Magnitude
      if _o8715 <= _o8696 and _o8702[_o8693:GetMobType(_o8714.Model)] and not (_o8699 and _o8693:IsBlacklisted(_o8699, _o8714.Model, _o8714.Root.Position)) and not _o8693:IsPositionLocked(_o8710, _o8714.Root.Position) then
        local _o8716 = 0
        for _o8717, _o8718 in ipairs(_o8705) do
          if (_o8718.Root.Position - _o8714.Root.Position).Magnitude <= _o8693.MobGangRadius then
            _o8716 = _o8716 + _o8718.Damage
          end
        end
        local _o8719 = _o8714.Humanoid.Health / _o8700
        local _o8720 = _o8715 / _o8698 + _o8719
        if _o8716 * math.max(_o8719 * _o8693.MobHitsPerSecond, 2) < _o8697 and _o8720 < _o8711 then
          _o8712, _o8711 = _o8714.Model, _o8720
        end
      end
    end
    return _o8712
  end
  function _o8255.IsMobAlive(_o8721, _o8722)
    local _o8723 = _o8722.Parent and _o8722:FindFirstChildWhichIsA("Humanoid")
    return _o8723 and _o8723.Health > 0 and _o8722:FindFirstChild("HumanoidRootPart") ~= nil
  end
  function _o8255.GetMobStandCFrame(_o8724, _o8725, _o8726)
    local _o8727, _o8728 = _o8725.Position, _o8725.CFrame.LookVector * Vector3.new(1, 0, 1)
    local _o8729 = _o8727 - (_o8728.Magnitude > 0.01 and _o8728.Unit or Vector3.zAxis) * _o8726
    return CFrame.lookAt(_o8729, Vector3.new(_o8727.X, _o8729.Y, _o8727.Z))
  end
  function _o8255.GetRegionBlocks(_o8730)
    local _o8731 = _o8730:GetPlayerData()
    local _o8732, _o8733 = _o8731 and _o8731.MiscDialogues or {}, Services.Workspace:FindFirstChild("Debris")
    local _o8734, _o8735 = _o8733 and _o8733:FindFirstChild("Regions"), {Locked = {}, All = {}}
    for _o8736, _o8737 in ipairs(_o8734 and _o8734:GetChildren() or {}) do
      if _o8737:IsA("BasePart") then
        local _o8738 = _o8730.LockedRegions[_o8737.Name]
        table.insert(_o8738 and not _o8732[_o8738] and _o8735.Locked or _o8735.All, _o8737)
      end
    end
    return _o8735
  end
  function _o8255.IsUnderRegion(_o8739, _o8740, _o8741, _o8742)
    local _o8743 = _o8740.CFrame:PointToObjectSpace(_o8741)
    return _o8740.Position.Y > _o8741.Y and math.abs(_o8743.X) <= _o8740.Size.X / 2 + _o8742 and math.abs(_o8743.Z) <= _o8740.Size.Z / 2 + _o8742
  end
  function _o8255.IsPositionLocked(_o8744, _o8745, _o8746)
    for _o8747, _o8748 in ipairs(_o8745.Locked) do
      if _o8744:IsUnderRegion(_o8748, _o8746, _o8744.RegionMargin) then
        local _o8749 = false
        for _o8750, _o8751 in ipairs(_o8745.All) do
          if _o8751.Position.Y < _o8748.Position.Y and _o8744:IsUnderRegion(_o8751, _o8746, 0) then
            _o8749 = true
            break
          end
        end
        if not _o8749 then
          return true
        end
      end
    end
    return false
  end
  function _o8255.IsRouteLocked(_o8752, _o8753, _o8754, _o8755)
    local _o8756 = math.max(math.ceil((_o8755 - _o8754).Magnitude / _o8752.RouteSampleStep), 1)
    for _o8757 = 1, _o8756 do
      if _o8752:IsPositionLocked(_o8753, _o8754:Lerp(_o8755, _o8757 / _o8756)) then
        return true
      end
    end
    return false
  end
  function _o8255.GetDetourPoints(_o8758, _o8759, _o8760, _o8761)
    local _o8762 = {Vector3.new(_o8760.X, _o8761.Y, _o8760.Z)}
    for _o8763, _o8764 in ipairs(_o8759.Locked) do
      local _o8765, _o8766 = _o8764.Position.Y + _o8758.RegionMargin, _o8764.Size / 2 + Vector3.one * _o8758.RegionMargin * 2
      table.insert(_o8762, Vector3.new(_o8760.X, _o8765, _o8760.Z))
      table.insert(_o8762, Vector3.new(_o8761.X, _o8765, _o8761.Z))
      for _o8767, _o8768 in ipairs({Vector3.new(_o8766.X, 0, _o8766.Z), Vector3.new(-_o8766.X, 0, _o8766.Z), Vector3.new(_o8766.X, 0, -_o8766.Z), Vector3.new(-_o8766.X, 0, -_o8766.Z)}) do
        local _o8769 = _o8764.CFrame:PointToWorldSpace(_o8768)
        table.insert(_o8762, Vector3.new(_o8769.X, _o8760.Y, _o8769.Z))
        table.insert(_o8762, Vector3.new(_o8769.X, _o8761.Y, _o8769.Z))
      end
    end
    return _o8762
  end
  function _o8255.GetRouteTarget(_o8770, _o8771, _o8772, _o8773)
    if #_o8771.Locked == 0 or _o8770:IsPositionLocked(_o8771, _o8772) or not _o8770:IsRouteLocked(_o8771, _o8772, _o8773) then
      return _o8773
    end
    if _o8770:IsPositionLocked(_o8771, _o8773) then
      return nil
    end
    local _o8774, _o8775, _o8776 = _o8770:GetDetourPoints(_o8771, _o8772, _o8773), math.huge
    for _o8777, _o8778 in ipairs(_o8774) do
      local _o8779 = false
      repeat
        local _o8780 = (_o8778 - _o8772).Magnitude
        if _o8780 < 1 or _o8780 >= _o8775 or _o8770:IsRouteLocked(_o8771, _o8772, _o8778) then
          _o8779 = true
          break
        end
        if not _o8770:IsRouteLocked(_o8771, _o8778, _o8773) then
          local _o8781 = _o8780 + (_o8773 - _o8778).Magnitude
          if _o8781 < _o8775 then
            _o8776, _o8775 = _o8778, _o8781
          end
          _o8779 = true
          break
        end
        for _o8782, _o8783 in ipairs(_o8774) do
          local _o8784 = _o8780 + (_o8783 - _o8778).Magnitude + (_o8773 - _o8783).Magnitude
          if _o8784 < _o8775 and not _o8770:IsRouteLocked(_o8771, _o8778, _o8783) and not _o8770:IsRouteLocked(_o8771, _o8783, _o8773) then
            _o8776, _o8775 = _o8778, _o8784
          end
        end
        _o8779 = true
      until true
      if not _o8779 then
        break
      end
    end
    return _o8776
  end
  function _o8255.GetRoute(_o8785, _o8786, _o8787)
    local _o8788, _o8789, _o8790 = _o8785:GetRegionBlocks(), {}, _o8786
    for _o8791 = 1, 4 do
      local _o8792 = _o8785:GetRouteTarget(_o8788, _o8790, _o8787)
      if not _o8792 then
        return nil
      end
      table.insert(_o8789, _o8792)
      if _o8792 == _o8787 then
        return _o8789
      end
      _o8790 = _o8792
    end
    return nil
  end
  function _o8255.StepTowards(_o8793, _o8794, _o8795, _o8796, _o8797, _o8798)
    if _o8798 and (_o8794.Position - _o8798).Magnitude > _o8793.TeleportThreshold then
      return false, true, _o8794.Position
    end
    local _o8799 = _o8793:GetRouteTarget(_o8793:GetRegionBlocks(), _o8794.Position, _o8795.Position)
    if not _o8799 then
      return false, true, _o8794.Position
    end
    local _o8800, _o8801 = _o8799 - _o8794.Position, _o8796 * _o8797
    if _o8800.Magnitude <= _o8801 then
      _o8794.CFrame = CFrame.new(_o8799) * _o8795.Rotation
      return _o8799 == _o8795.Position, false, _o8799
    end
    _o8794.CFrame = CFrame.new(_o8794.Position + _o8800.Unit * _o8801) * _o8795.Rotation
    return false, false, _o8794.Position
  end
  function _o8255.ReturnActiveMold(_o8802)
    local _o8803 = Services.Workspace.Debris:FindFirstChild("Mold")
    return _o8803 and _o8803:FindFirstChild("ClickDetector") or nil
  end
  function _o8255.ReturnAllRocks(_o8804)
    local _o8805 = {}
    for _o8806, _o8807 in pairs(Services.ReplicatedStorage.Assets.Rocks:GetChildren()) do
      if _o8807:IsA("Model") then
        table.insert(_o8805, _o8807.Name)
      end
    end
    return _o8805
  end
  function _o8255.ReturnAllDataEnemies(_o8808)
    local _o8809 = {}
    for _o8810, _o8811 in pairs(_o8808.EnemyData) do
      table.insert(_o8809, _o8811.Name)
    end
    return _o8809
  end
  function _o8255.ReturnAllPickaxe(_o8812)
    local _o8813 = {}
    for _o8814, _o8815 in pairs(Services.ReplicatedStorage.Assets.Equipments.Pickaxes:GetChildren()) do
      if _o8815:IsA("Model") then
        table.insert(_o8813, _o8815.Name)
      end
    end
    return _o8813
  end
  function _o8255.TweenToPosition(_o8816, _o8817, _o8818, _o8819)
    local _o8820 = typeof(_o8818) == "Vector3" and CFrame.new(_o8818) or _o8818
    local _o8821 = Services.TweenService:Create(_o8817, TweenInfo.new(_o8819 or 1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {CFrame = _o8820})
    _o8821:Play()
    return _o8821
  end
  function _o8255.GetRockPosition(_o8822, _o8823)
    return _o8823.PrimaryPart and _o8823.PrimaryPart.Position or _o8823:GetPivot().Position
  end
  function _o8255.EnsureOreNoVelocity(_o8824, _o8825)
    local _o8826 = _o8825:FindFirstChild("NonomyBodyVelo")
    if _o8826 and _o8826:IsA("BodyVelocity") then
      _o8826.Velocity = Vector3.zero
      return _o8826
    end
    local _o8827 = Instance.new("BodyVelocity")
    _o8827.Name = "NonomyBodyVelo"
    _o8827.MaxForce = Vector3.new(1000000, 1000000, 1000000)
    _o8827.Velocity = Vector3.zero
    _o8827.Parent = _o8825
    return _o8827
  end
  function _o8255.ReleaseCharacter(_o8828)
    local _o8829 = Utility:GetCharacterTimeout()
    local _o8830, _o8831 = _o8829 and _o8829:FindFirstChild("HumanoidRootPart"), _o8829 and _o8829:FindFirstChild("Humanoid")
    if _o8831 then
      _o8831.PlatformStand = false
    end
    if _o8830 then
      local _o8832 = _o8830:FindFirstChild("NonomyBodyVelo")
      if _o8832 then
        _o8832:Destroy()
      end
      _o8828:ResetPlayerOrientation(_o8830)
    end
  end
  return _o8255
end
_o7938["Games/The Forge/Loader.lua"] = function(...)
  return function(_o8833)
    local _o8834 = {MainTabGroup = _o8833:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o8833:TabGroup({Name = "Universal"}), ThirdTabGroup = _o8833:TabGroup({Name = "Utilities"}), FourthTabGroup = _o8833:TabGroup({Name = "Settings"})}
    local _o8835 = {AutoForge = _o8834.MainTabGroup:Tab({Name = "Auto Forge", Image = "rbxassetid://115279568100853"}), Extras = _o8834.MainTabGroup:Tab({Name = "Extras", Image = "rbxassetid://109352790277526"}), Player = _o8834.MainTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Universal = _o8834.SecondaryTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o8834.SecondaryTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o8834.SecondaryTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Teleport = _o8834.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o8834.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Server = _o8834.ThirdTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o8834.ThirdTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o8834.FourthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o8834.FourthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o8836 = {["Automation"] = _o8835.AutoForge:Section({Side = "Left"}), ["Auto Forge"] = _o8835.AutoForge:Section({Side = "Right"}), ["Forge Automation"] = _o8835.AutoForge:Section({Side = "Right"}), ["Auto Sell"] = _o8835.AutoForge:Section({Side = "Left"}), ["Shop Cheats"] = _o8835.AutoForge:Section({Side = "Left"}), ["Rewards"] = _o8835.Extras:Section({Side = "Left"}), ["Progression"] = _o8835.Extras:Section({Side = "Left"}), ["Race Rolling"] = _o8835.Extras:Section({Side = "Right"}), ["Client Movement"] = _o8835.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o8835.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o8835.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Player Flinging"] = _o8835.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o8835.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o8835.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o8835.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o8835.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o8835.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o8835.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o8835.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o8835.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o8835.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o8835.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o8835.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o8835.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Teleports"] = _o8835.Teleport:Section({Side = "Left", DisplayTitle = "Player Teleports", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o8835.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Performance Mode"] = _o8835.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o8835.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o8835.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Camera Modifications"] = _o8835.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Session"] = _o8835.Server:Section({Side = "Left"}), ["Server Information"] = _o8835.Server:Section({Side = "Left"}), ["Player Information"] = _o8835.Server:Section({Side = "Left"}), ["Staff Watch"] = _o8835.Server:Section({Side = "Right"}), ["Server Logs"] = _o8835.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o8835.Server:Section({Side = "Right"}), ["Developer Mode"] = _o8835.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o8835.Debug:Section({Side = "Right"}), ["Log Reports"] = _o8835.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o8835.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o8835.Settings:Section({Side = "Right"})}
    return {TabGroups = _o8834, AvailableTabs = _o8835, Sections = _o8836}
  end
end
_o7938["Games/The Forge/Pre.lua"] = function(...)
  getgenv().TheForgeLibrary = require("Games/The Forge/Library/TheForgeLibrary.lua")
end
if type(_o7936) == "function" then
  _o7936(_o7938, _o7937, _o7939, _o7940)
end
return true
