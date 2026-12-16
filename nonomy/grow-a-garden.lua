local _o4731 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o4732 = {}
local _o4733 = {}
local _o4734 = {["Games/Grow a Garden/Features/Auto Purchase.lua"] = "Auto Purchase", ["Games/Grow a Garden/Features/Beanstalk Growth.lua"] = "Beanstalk Growth", ["Games/Grow a Garden/Features/Economy Settings.lua"] = "Economy Settings", ["Games/Grow a Garden/Features/Egg Managment.lua"] = "Egg Management", ["Games/Grow a Garden/Features/Fairy Event Farm.lua"] = "Fairy Event Farm", ["Games/Grow a Garden/Features/Farm Optimization.lua"] = "Farm Optimization", ["Games/Grow a Garden/Features/Inventory Sorting.lua"] = "Inventory Sorting", ["Games/Grow a Garden/Features/Item Management.lua"] = "Item Management", ["Games/Grow a Garden/Features/Pet Management.lua"] = "Pet Management", ["Games/Grow a Garden/Features/Plant Automation.lua"] = "Plant Automation", ["Games/Grow a Garden/Features/Plant Client Modifications.lua"] = "Plant Client Modifications", ["Games/Grow a Garden/Features/Summer Harvest Farm.lua"] = "Summer Harvest Farm", ["Games/Grow a Garden/Features/Trowel Client Modifications.lua"] = "Trowel Client Modifications", ["Games/Grow a Garden/Features/Workbench Crafting.lua"] = "Workbench Crafting"}
local _o4735 = {["Games/Grow a Garden/Features/Auto Purchase.lua"] = {}, ["Games/Grow a Garden/Features/Beanstalk Growth.lua"] = {"hookfunction", "getconnections", "fireproximityprompt"}, ["Games/Grow a Garden/Features/Economy Settings.lua"] = {}, ["Games/Grow a Garden/Features/Egg Managment.lua"] = {}, ["Games/Grow a Garden/Features/Fairy Event Farm.lua"] = {"fireproximityprompt"}, ["Games/Grow a Garden/Features/Farm Optimization.lua"] = {}, ["Games/Grow a Garden/Features/Inventory Sorting.lua"] = {}, ["Games/Grow a Garden/Features/Item Management.lua"] = {}, ["Games/Grow a Garden/Features/Pet Management.lua"] = {}, ["Games/Grow a Garden/Features/Plant Automation.lua"] = {"fireproximityprompt"}, ["Games/Grow a Garden/Features/Plant Client Modifications.lua"] = {}, ["Games/Grow a Garden/Features/Summer Harvest Farm.lua"] = {}, ["Games/Grow a Garden/Features/Trowel Client Modifications.lua"] = {}, ["Games/Grow a Garden/Features/Workbench Crafting.lua"] = {}}
_o4733["Games/Grow a Garden/Features/Auto Purchase.lua"] = function(...)
  local _o4736 = "Auto Purchase"
  Sections[_o4736]:Toggle({Name = "Auto Buy Seeds", KeybindEnabled = true, Default = false, Callback = function(_o4737)
    if not _o4737 then
      Utility:KillMaidInstance("AutoBuySeeds")
      return
    end
    Maid.AutoBuySeeds = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Buy_Seeds"].State do
        local _o4738, _o4739 = NonomyLibrary:ReturnFeatures()["Selected_Seeds"]:GetOptions(), GrowAGardenMemory:GetPlayerStats().Money
        for _o4740, _o4741 in pairs(_o4738) do
          if _o4741 and GrowAGardenMemory:GetSeedStock(_o4740) > 0 and GrowAGardenMemory:GetSeedPrice(_o4740) <= _o4739 then
            GrowAGardenMemory:BuySeed(_o4740)
            _o4739 = _o4739 - GrowAGardenMemory:GetSeedPrice(_o4740)
          end
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Seed_Buy_Delay"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o4736]:Dropdown({Name = "Selected Seeds", Search = true, Multi = true, Required = false, Options = GrowAGardenMemory:LoadAvailableSeeds(), Default = GrowAGardenMemory:LoadAvailableSeeds(), Callback = function(_o4742)
  end}, "WriteHere")
  Sections[_o4736]:Slider({Name = "Seed Buy Delay", Default = 0.10000000000000001, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o4743)
  end}, "WriteHere")
  Sections[_o4736]:Divider()
  Sections[_o4736]:Toggle({Name = "Auto Buy Gears", KeybindEnabled = true, Default = false, Callback = function(_o4744)
    if not _o4744 then
      Utility:KillMaidInstance("AutoBuyGears")
      return
    end
    Maid.AutoBuyGears = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Buy_Gears"].State do
        local _o4745, _o4746 = NonomyLibrary:ReturnFeatures()["Selected_Gears"]:GetOptions(), GrowAGardenMemory:GetPlayerStats().Money
        for _o4747, _o4748 in pairs(_o4745) do
          if _o4748 and GrowAGardenMemory:GetGearPrice(_o4747) <= _o4746 then
            GrowAGardenMemory:BuyGear(_o4747)
            _o4746 = _o4746 - GrowAGardenMemory:GetGearPrice(_o4747)
            task.wait()
          end
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Gear_Buy_Delay"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o4736]:Dropdown({Name = "Selected Gears", Search = true, Multi = true, Required = false, Options = GrowAGardenMemory:LoadAvailableGears(), Default = GrowAGardenMemory:LoadAvailableGears(), Callback = function(_o4749)
  end}, "WriteHere")
  Sections[_o4736]:Slider({Name = "Gear Buy Delay", Default = 0.10000000000000001, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o4750)
  end}, "WriteHere")
  Sections[_o4736]:Divider()
  Sections[_o4736]:Toggle({Name = "Auto Buy Eggs", KeybindEnabled = true, Default = false, Callback = function(_o4751)
    if not _o4751 then
      Utility:KillMaidInstance("AutoBuyEggs")
      return
    end
    Maid.AutoBuyEggs = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Buy_Eggs"].State do
        local _o4752, _o4753 = NonomyLibrary:ReturnFeatures()["Selected_Eggs"]:GetOptions(), GrowAGardenMemory:GetPlayerStats().Money
        for _o4754, _o4755 in pairs(_o4752) do
          if _o4755 and GrowAGardenMemory:GetEggPrice(_o4754) <= _o4753 then
            GrowAGardenMemory:BuyEgg(_o4754)
            _o4753 = _o4753 - GrowAGardenMemory:GetEggPrice(_o4754)
          end
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Egg_Buy_Delay"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o4736]:Dropdown({Name = "Selected Eggs", Search = true, Multi = true, Required = false, Options = GrowAGardenMemory:LoadAvailableEggs(), Default = GrowAGardenMemory:LoadAvailableEggs(), Callback = function(_o4756)
  end}, "WriteHere")
  Sections[_o4736]:Slider({Name = "Egg Buy Delay", Default = 0.10000000000000001, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o4757)
  end}, "WriteHere")
end
_o4733["Games/Grow a Garden/Features/Beanstalk Growth.lua"] = function(...)
  local _o4758 = "Beanstalk Growth"
  Sections[_o4758]:Toggle({Name = "Auto Submit Plants", KeybindEnabled = true, Default = false, Callback = function(_o4759)
    if not _o4759 then
      Utility:KillMaidInstance("BeanstalkSubmitPlants")
      return
    end
    Maid.BeanstalkSubmitPlants = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Submit_Beanstalk_Plants"].State and not (Services.Workspace:FindFirstChild("BeanstalkEvent"):FindFirstChild("Beanstalk1") or Services.Workspace:FindFirstChild("BeanstalkEvent"):FindFirstChild("Beanstalk2") or Services.Workspace:FindFirstChild("BeanstalkEvent"):FindFirstChild("Beanstalk3") or Services.Workspace:FindFirstChild("BeanstalkEvent"):FindFirstChild("Beanstalk4")) do
        Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("BeanstalkRESubmitAllPlant"):FireServer()
        task.wait(NonomyLibrary:ReturnFeatures()["Beanstalk_Submit_Delay"]:GetValue())
      end
    end)
  end}, "Auto_Submit_Beanstalk_Plants")
  Sections[_o4758]:Slider({Name = "Submit Delay", Default = 0.10000000000000001, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o4760)
  end}, "Beanstalk_Submit_Delay")
  Sections[_o4758]:Divider()
  Sections[_o4758]:Toggle({Name = "Auto Pickup Type", KeybindEnabled = true, Default = false, Callback = function(_o4761)
    if not _o4761 then
      Utility:KillMaidInstance("BeanstalkPickupType")
      return
    end
    Maid.BeanstalkPickupType = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Pickup_Type"].State do
        local _o4762 = false
        repeat
          if not GrowAGardenMemory:GetPlayerFarm() or not GrowAGardenMemory:GetPlayerFarm():FindFirstChild("Plants_Physical") then
            task.wait()
            _o4762 = true
            break
          end
          if not Utility:GetCharacter() or not Utility:GetHumanoidRootPart() then
            task.wait()
            _o4762 = true
            break
          end
          local _o4763, _o4764 = Utility:GetHumanoidRootPart().Position, GrowAGardenMemory:GetBeanstalkPlants()
          if not _o4764 or #_o4764 == 0 then
            task.wait()
            _o4762 = true
            break
          end
          for _o4765, _o4766 in ipairs(_o4764) do
            local _o4767 = GrowAGardenMemory:GetPhysicalFruit(_o4766)
            for _o4768, _o4769 in ipairs(_o4767) do
              local _o4770 = GrowAGardenMemory:GetProximityPrompt(_o4769)
              if _o4770 and NonomyLibrary:ReturnFeatures()["Bean_Ignore_Favorites"].State and not _o4770:GetAttribute("Favorited") then
                fireproximityprompt(_o4770)
                task.wait(NonomyLibrary:ReturnFeatures()["Rewards_Pickup_Delay"]:GetValue())
              end
            end
          end
          task.wait(0.0050000000000000001)
          _o4762 = true
        until true
        if not _o4762 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4758]:Toggle({Name = "Teleport To Pickup", KeybindEnabled = true, Default = false, Callback = function(_o4771)
  end}, "WriteHere")
  Sections[_o4758]:Slider({Name = "Pickup Delay", Default = 1, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Tenths", Callback = function(_o4772)
  end}, "WriteHere")
  Sections[_o4758]:Divider()
  Sections[_o4758]:Toggle({Name = "Auto Pickup Rewards", KeybindEnabled = true, Default = false, Callback = function(_o4773)
    if not _o4773 then
      Utility:KillMaidInstance("BeanstalkAutoPickupRewards")
      return
    end
    Maid.BeanstalkAutoPickupRewards = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Pickup_Rewards"].State do
        local _o4774 = workspace:WaitForChild("BeanstalkEvent"):FindFirstChild("RewardPoints", true)
        if not _o4774 then
          return
        end
        for _o4775, _o4776 in ipairs(_o4774:GetDescendants()) do
          if _o4776:IsA("ProximityPrompt") and _o4776.Enabled then
            fireproximityprompt(_o4776)
          end
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Rewards_Pickup_Delay"]:GetValue())
      end
    end)
  end}, "Auto_Pickup_Rewards")
  Sections[_o4758]:Slider({Name = "Rewards Pickup Delay", Default = 0.10000000000000001, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o4777)
  end}, "Rewards_Pickup_Delay")
  Sections[_o4758]:Divider()
  Sections[_o4758]:Toggle({Name = "Auto Craft", KeybindEnabled = true, Default = false, Callback = function(_o4778)
    if not _o4778 then
      Utility:KillMaidInstance("AutoCraft")
      return
    end
    Maid.AutoCraft = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Beanstalk_Auto_Craft"].State do
        local _o4779, _o4780 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Beanstalk_Recipes_Choice"]:GetOptions()), workspace:WaitForChild("Interaction"):WaitForChild("UpdateItems"):WaitForChild("Model"):WaitForChild("GiantCraftingWorkBench")
        if _o4779 and not _o4780:FindFirstChild("CraftingBillboardGui", true) then
          local _o4781 = {PhysicalBench = _o4780, RemoteBench = GrowAGardenMemory.WorkbenchTypes.Beanstalk}
          GrowAGardenMemory:ClaimBench(_o4781)
          task.wait(0.5)
          GrowAGardenMemory:SetBenchRecipe(_o4781, _o4779)
          task.wait(0.5)
          local _o4782 = GrowAGardenMemory:GetRecipeData(_o4781.RemoteBench, _o4779)
          local _o4783 = GrowAGardenMemory:ResolveRecipeInputs(_o4782)
          if _o4783 then
            GrowAGardenMemory:SubmitRecipeInputs(_o4781, _o4783, 0.29999999999999999)
            task.wait(0.5)
            GrowAGardenMemory:SubmitCraft(_o4781)
            task.wait(0.5)
          else
            task.wait(0.5)
          end
        else
          task.wait(0.5)
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Beanstalk_Auto_Craft_Delay"]:GetValue())
      end
    end)
  end}, "Beanstalk_Auto_Craft")
  Sections[_o4758]:Slider({Name = "Auto Craft Delay", Default = 1, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Tenths", Callback = function(_o4784)
  end}, "Beanstalk_Auto_Craft_Delay")
  Sections[_o4758]:Dropdown({Name = "Recipes Choice", Search = true, Required = false, Options = GrowAGardenMemory:ReturnWorkbenchCrafting(GrowAGardenMemory.WorkbenchTypes.Beanstalk, true), Callback = function(_o4785)
  end}, "Beanstalk_Recipes_Choice")
  Sections[_o4758]:Divider()
  Sections[_o4758]:Toggle({Name = "Ignore Contributions", KeybindEnabled = true, Default = false, Callback = function(_o4786)
    local _o4787 = Utility:GetHookRegistry()
    if _o4786 then
      _o4787.Handlers = _o4787.Handlers or {}
      _o4787.Handlers.BeanstalkMuted = true
      if _o4787.BeanstalkHooked then
        return
      end
      _o4787.BeanstalkHooked = true
      for _o4788, _o4789 in pairs(Services.Workspace.BeanstalkEvent:GetDescendants()) do
        local _o4790 = false
        repeat
          if _o4789.Name == "PortalPrompt" then
            local _o4791 = _o4789:FindFirstChildWhichIsA("ProximityPrompt")
            if not _o4791 then
              _o4790 = true
              break
            end
            for _o4792, _o4793 in pairs(getconnections(_o4791.Triggered)) do
              local _o4794
              _o4794 = hookfunction(_o4793.Function, function(...)
                if _o4787.Handlers and _o4787.Handlers.BeanstalkMuted then
                  Utility:GetHumanoidRootPart().CFrame = CFrame.new(Services.Workspace.BeanstalkEvent.ShortCuts.BeanstalkPortalDestination.Position)
                  return
                else
                  return _o4794(...)
                end
              end)
            end
          end
          _o4790 = true
        until true
        if not _o4790 then
          break
        end
      end
    elseif _o4787.Handlers then
      _o4787.Handlers.BeanstalkMuted = nil
    end
  end}, "WriteHere")
  Sections[_o4758]:Toggle({Name = "Ignore Favorites", KeybindEnabled = true, Default = true, Callback = function(_o4795)
  end}, "Bean_Ignore_Favorites")
end
_o4733["Games/Grow a Garden/Features/Economy Settings.lua"] = function(...)
  local _o4796 = "Economy Settings"
  Sections[_o4796]:Toggle({Name = "Auto Sell", KeybindEnabled = true, Default = false, Callback = function(_o4797)
    if not _o4797 then
      Utility:KillMaidInstance("AutoSell")
      Maid.CurrentlySelling = false
      return
    end
    Maid.CurrentlySelling = false
    Maid.AutoSell = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Sell"].State do
        local _o4798 = false
        repeat
          local _o4799 = Utility:GetCharacter()
          if not _o4799 or not _o4799:FindFirstChild("HumanoidRootPart") then
            task.wait()
            _o4798 = true
            break
          end
          if NonomyLibrary:ReturnFeatures()["Max_Capacity_Sell"].State then
            local _o4800 = Utility:GetUserInterface()
            local _o4801 = _o4800.Top_Notification.Frame:FindFirstChild("Notification_UI")
            if not _o4801 or not _o4801:FindFirstChild("TextLabel") then
              task.wait()
              _o4798 = true
              break
            end
            local _o4802 = _o4801.TextLabel.Text
            if not _o4802:find("Max backpack space") then
              task.wait()
              _o4798 = true
              break
            end
          end
          local _o4803 = Utility:GetHumanoidRootPart().CFrame
          Maid.CurrentlySelling = true
          Utility:GetHumanoidRootPart().CFrame = GrowAGardenMemory:GetSellPosition()
          task.wait(0.20000000000000001)
          GrowAGardenMemory:SellInventory()
          task.wait(0.20000000000000001)
          Utility:GetHumanoidRootPart().CFrame = _o4803
          Maid.CurrentlySelling = false
          task.wait(NonomyLibrary:ReturnFeatures()["Sell_Delay"]:GetValue())
          _o4798 = true
        until true
        if not _o4798 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4796]:Toggle({Name = "Max Capacity Sell", KeybindEnabled = true, Default = false, Callback = function(_o4804)
  end}, "WriteHere")
  Sections[_o4796]:Slider({Name = "Sell Delay", Default = 10, Minimum = 1, Maximum = 60, DisplayMethod = "Round", Callback = function(_o4805)
  end}, "WriteHere")
  Sections[_o4796]:Divider()
  Sections[_o4796]:Button({Name = "Sell All", KeybindEnabled = true, Callback = function()
    local _o4806 = Utility:GetCharacter()
    if not _o4806 or not _o4806:FindFirstChild("HumanoidRootPart") then
      Utility:Notify(false, "No character found!")
      return
    end
    local _o4807 = Utility:GetHumanoidRootPart().CFrame
    Utility:GetHumanoidRootPart().CFrame = GrowAGardenMemory:GetSellPosition()
    task.wait(0.20000000000000001)
    GrowAGardenMemory:SellInventory()
    task.wait(0.20000000000000001)
    Utility:GetHumanoidRootPart().CFrame = _o4807
    Utility:Notify(false, "Sold all items!")
  end}, "WriteHere")
  Sections[_o4796]:Button({Name = "Sell Held Item", KeybindEnabled = true, Callback = function()
    local _o4808 = Utility:GetCharacter()
    local _o4809 = _o4808:FindFirstChildOfClass("Tool")
    if not _o4809 then
      Utility:Notify(false, "No tool equipped!")
      return
    end
    if _o4809:GetAttribute("d") then
      Utility:Notify(false, "Cannot sell favorited item!")
      return
    end
    if _o4809:GetAttribute("b") ~= GrowAGardenMemory.ItemTypeEnums["Holdable"] then
      Utility:Notify(false, "Item cannot be sold!")
      return
    end
    local _o4810 = Utility:GetHumanoidRootPart().CFrame
    Utility:GetHumanoidRootPart().CFrame = GrowAGardenMemory:GetSellPosition()
    task.wait(0.20000000000000001)
    GrowAGardenMemory:SellItem()
    task.wait(0.20000000000000001)
    Utility:GetHumanoidRootPart().CFrame = _o4810
    Utility:Notify(false, "Sold held item!")
  end}, "WriteHere")
  Sections[_o4796]:Divider()
  Sections[_o4796]:Toggle({Name = "Smart Selling", KeybindEnabled = true, Default = false, Callback = function(_o4811)
    if not _o4811 then
      Utility:KillMaidInstance("SmartSelling")
      return
    end
    Maid.SmartSelling = Services.RunService.Heartbeat:Connect(function()
      local _o4812, _o4813, _o4814 = NonomyLibrary:ReturnFeatures()["Min_Profit_Threshold"]:GetValue(), GrowAGardenMemory:CalculateOptimalSelling()
      if _o4814 >= _o4812 then
        local _o4815, _o4816 = Utility:GetCharacterTimeout(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
        if _o4815 and _o4816 then
          local _o4817 = _o4816.CFrame
          _o4816.CFrame = GrowAGardenMemory:GetSellPosition()
          task.wait(0.20000000000000001)
          GrowAGardenMemory:SellInventory()
          task.wait(0.20000000000000001)
          _o4816.CFrame = _o4817
        end
      end
      task.wait(NonomyLibrary:ReturnFeatures()["Smart_Sell_Delay"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o4796]:Slider({Name = "Min Profit Threshold", Default = 100, Minimum = 10, Maximum = 10000, DisplayMethod = "Round", Callback = function(_o4818)
  end}, "WriteHere")
  Sections[_o4796]:Slider({Name = "Smart Sell Delay", Default = 30, Minimum = 5, Maximum = 300, DisplayMethod = "Round", Callback = function(_o4819)
  end}, "WriteHere")
end
_o4733["Games/Grow a Garden/Features/Egg Managment.lua"] = function(...)
end
_o4733["Games/Grow a Garden/Features/Fairy Event Farm.lua"] = function(...)
  local _o4820 = "Fairy Event Farm"
  Sections[_o4820]:Toggle({Name = "Auto Collect Fairies", KeybindEnabled = true, Default = false, Callback = function(_o4821)
    if not _o4821 then
      Utility:KillMaidInstance("AutoCollectFairies")
      return
    end
    Maid.AutoCollectFairies = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Collect_Fairies"].State do
        local _o4822 = false
        repeat
          if Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Fairy_Collect_Type"]:GetOptions()) == "Normal" then
            GrowAGardenMemory:InteractWithFairies()
            task.wait(NonomyLibrary:ReturnFeatures()["Fairy_Collect_Delay"]:GetValue())
          else
            local _o4823 = GrowAGardenMemory:GetFairyEventVisualsController()
            if not _o4823 then
              task.wait(NonomyLibrary:ReturnFeatures()["Fairy_Collect_Delay"]:GetValue())
              _o4822 = true
              break
            end
            local _o4824, _o4825 = Utility:GetHumanoidRootPart().CFrame, _o4823:GetAllFairies()
            if #_o4825 > 0 then
              if not Utility:FindFirstChildThatMatchesWith(Utility:GetCharacter(), "Fairy Net") then
                if Utility:FindFirstChildThatMatchesWith(Utility:GetUserBackpack(), "Fairy Net") then
                  Utility:GetHumanoid():EquipTool(Utility:FindFirstChildThatMatchesWith(Utility:GetUserBackpack(), "Fairy Net"))
                  task.wait(0.10000000000000001)
                end
              end
              for _o4826, _o4827 in _o4825 do
                if Utility:FindFirstChildThatMatchesWith(Utility:GetCharacter(), "Fairy Net") then
                  local _o4828, _o4829, _o4830 = false, tick(), 2
                  while not _o4828 and tick() - _o4829 < _o4830 do
                    local _o4831, _o4832 = _o4823:GetAllFairies(), nil
                    for _o4833, _o4834 in _o4831 do
                      if _o4834.Id == _o4827.Id then
                        _o4832 = _o4834
                        break
                      end
                    end
                    if _o4832 then
                      Utility:GetHumanoidRootPart().CFrame = CFrame.new(_o4832.Position)
                      Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("FairyNetActivated"):FireServer({_o4827.Id})
                    else
                      _o4828 = true
                    end
                    task.wait(0.10000000000000001)
                  end
                end
              end
              Utility:GetHumanoid():UnequipTools()
              task.wait(NonomyLibrary:ReturnFeatures()["Fairy_Collect_Delay"]:GetValue())
              Utility:GetHumanoidRootPart().CFrame = _o4824
            end
          end
          task.wait(0.10000000000000001)
          _o4822 = true
        until true
        if not _o4822 then
          break
        end
      end
    end)
  end}, "Auto_Collect_Fairies")
  Sections[_o4820]:Dropdown({Name = "Collect Type", Multi = false, Required = true, Options = {"Normal", "Net"}, Default = 1, Callback = function(_o4835)
  end}, "Fairy_Collect_Type")
  Sections[_o4820]:Slider({Name = "Collect Delay", Default = 0.10000000000000001, Minimum = 0.01, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o4836)
  end}, "Fairy_Collect_Delay")
  Sections[_o4820]:Divider()
  Sections[_o4820]:Toggle({Name = "Auto Collect Rewards", KeybindEnabled = true, Default = false, Callback = function(_o4837)
    if not _o4837 then
      Utility:KillMaidInstance("AutoCollectFairyRewards")
      return
    end
    Maid.AutoCollectFairyRewards = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Collect_Fairy_Rewards"].State do
        for _o4838, _o4839 in pairs(Services.Workspace:GetChildren()) do
          if _o4839.Name:match("RewardPoint") and _o4839:GetAttribute("Enabled") then
            Utility:GetHumanoidRootPart().CFrame = CFrame.new(_o4839.Position)
            task.wait(0.10000000000000001)
            fireproximityprompt(_o4839:FindFirstChildWhichIsA("ProximityPrompt"))
            task.wait(0.10000000000000001)
          end
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Reward_Fairy_Submit_Delay"]:GetValue())
      end
    end)
  end}, "Auto_Collect_Fairy_Rewards")
  Sections[_o4820]:Slider({Name = "Collect Delay", Default = 0.10000000000000001, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o4840)
  end}, "Reward_Fairy_Submit_Delay")
  Sections[_o4820]:Divider()
  Sections[_o4820]:Toggle({Name = "Auto Submit Plants", KeybindEnabled = true, Default = false, Callback = function(_o4841)
    if not _o4841 then
      if Maid.FairySubmitPlants then
        Maid.FairySubmitPlants = nil
      end
      return
    end
    Maid.FairySubmitPlants = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Submit_Glimmer_Plants"].State do
        warn("Running")
        if Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Fairy_Submit_Type"]:GetOptions()) == "Requirements" then
          local _o4842 = GrowAGardenMemory:ReturnFairyOfferingRequirements()
          for _o4843, _o4844 in ipairs(_o4842) do
            local _o4845 = false
            repeat
              if not NonomyLibrary:ReturnFeatures()["Auto_Submit_Glimmer_Plants"].State then
                break
              end
              if Utility:GetUserInterface().FairyQuests_UI.Enabled then
                local _o4846 = tick()
                repeat
                  Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("FairyService"):WaitForChild("MakeFairyWish"):FireServer()
                  task.wait(0.10000000000000001)
                until Utility:GetUserInterface():FindFirstChild("ChooseFairyRewardsUI") and Utility:GetUserInterface().ChooseFairyRewardsUI.Enabled or tick() - _o4846 >= 3
                repeat
                  task.wait(0.10000000000000001)
                until not Utility:GetUserInterface().ChooseFairyRewards_UI or not Utility:GetUserInterface().ChooseFairyRewards_UI.Enabled
                _o4845 = true
                break
              end
              if not _o4844 or _o4844 == "" then
                _o4845 = true
                break
              end
              local _o4847 = GrowAGardenMemory:CheckInventoryForItem("Holdable", _o4844, GrowAGardenMemory.FairyWishMutation)
              if _o4847 and not _o4844:find("Offering") then
                Utility:GetHumanoid():EquipTool(_o4847.Physical)
                local _o4848 = 0
                repeat
                  task.wait(0.10000000000000001)
                  _o4848 = _o4848 + 0.10000000000000001
                until Utility:GetCharacter():FindFirstChildWhichIsA("Tool") or _o4848 > 3
                if Utility:GetCharacter():FindFirstChildWhichIsA("Tool") then
                  Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("FairyService"):WaitForChild("SubmitFairyFountainHeldPlant"):FireServer()
                end
              elseif not _o4844:find("Offering") then
                local _o4849 = GrowAGardenMemory:ReturnPlantWithMutation(_o4844, GrowAGardenMemory.FairyWishMutation, true)
                if _o4849 then
                  local _o4850 = GrowAGardenMemory:GetProximityPrompt(_o4849)
                  if _o4850 then
                    Utility:GetHumanoidRootPart().CFrame = CFrame.new(_o4850.Parent.Position)
                    task.wait(0.10000000000000001)
                    fireproximityprompt(_o4850)
                  end
                else
                  Utility:Notify(false, "Could not find or retrieve " .. _o4844)
                end
              end
              task.wait(0.10000000000000001)
              _o4845 = true
            until true
            if not _o4845 then
              break
            end
          end
        else
          Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("FairyService"):WaitForChild("SubmitFairyFountainAllPlants"):FireServer()
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Glimmer_Submit_Delay"]:GetValue())
      end
    end)
  end}, "Auto_Submit_Glimmer_Plants")
  Sections[_o4820]:Dropdown({Name = "Collect Type", Multi = false, Required = true, Options = {"Requirements", "Submit All"}, Default = 1, Callback = function(_o4851)
  end}, "Fairy_Submit_Type")
  Sections[_o4820]:Slider({Name = "Submit Delay", Default = 0.10000000000000001, Minimum = 0.10000000000000001, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o4852)
  end}, "Glimmer_Submit_Delay")
  Sections[_o4820]:Divider()
  Sections[_o4820]:Toggle({Name = "Auto Pickup Glimmers", KeybindEnabled = true, Default = false, Callback = function(_o4853)
    if not _o4853 then
      Utility:KillMaidInstance("PickupGlimmerAura")
      return
    end
    Maid.PickupGlimmerAura = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Pickup_Glimmers"].State do
        local _o4854 = false
        repeat
          if not GrowAGardenMemory:GetPlayerFarm() or not GrowAGardenMemory:GetPlayerFarm():FindFirstChild("Plants_Physical") then
            task.wait()
            _o4854 = true
            break
          end
          if not Utility:GetCharacter() or not Utility:GetHumanoidRootPart() then
            task.wait()
            _o4854 = true
            break
          end
          local _o4855 = GrowAGardenMemory:ReturnAllPlantsWithMutation(GrowAGardenMemory.FairyWishMutation)
          if not _o4855 or #_o4855 == 0 then
            task.wait()
            _o4854 = true
            break
          end
          for _o4856, _o4857 in ipairs(_o4855) do
            local _o4858 = GrowAGardenMemory:GetProximityPrompt(_o4857)
            if _o4858 then
              fireproximityprompt(_o4858)
              task.wait(NonomyLibrary:ReturnFeatures()["Pickup_Glimmer_Delay"]:GetValue())
            end
          end
          task.wait(0.0050000000000000001)
          _o4854 = true
        until true
        if not _o4854 then
          break
        end
      end
    end)
  end}, "Auto_Pickup_Glimmers")
  Sections[_o4820]:Toggle({Name = "Teleport To Pickup", KeybindEnabled = true, Default = false, Callback = function(_o4859)
  end}, "WriteHere")
  Sections[_o4820]:Slider({Name = "Pickup Delay", Default = 0.01, Minimum = 0.01, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o4860)
  end}, "Pickup_Glimmer_Delay")
  Sections[_o4820]:Divider()
  Sections[_o4820]:Toggle({Name = "Auto Genius Craft", KeybindEnabled = true, Default = false, Callback = function(_o4861)
    if not _o4861 then
      Utility:KillMaidInstance("AutoGeniusCraft")
      return
    end
    Maid.AutoGeniusCraft = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Genius_Craft"].State do
        local _o4862 = false
        repeat
          local _o4863 = Services.Workspace:FindFirstChild("Interaction", true) and Services.Workspace.Interaction:FindFirstChild("UpdateItems") and Services.Workspace.Interaction.UpdateItems:FindFirstChild("FairyGenius")
          if not _o4863 then
            task.wait(NonomyLibrary:ReturnFeatures()["Auto_Genius_Craft_Delay"]:GetValue())
            _o4862 = true
            break
          end
          local _o4864, _o4865 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Genius_Recipes_Choice"]:GetOptions()), {PhysicalBench = _o4863["FairyGeniusEventCraftingWorkBench"], RemoteBench = GrowAGardenMemory.WorkbenchTypes.FairyGenius}
          if _o4864 and not _o4865.PhysicalBench:FindFirstChild("CraftingBillboardGui", true) then
            GrowAGardenMemory:ClaimBench(_o4865)
            task.wait(0.10000000000000001)
            GrowAGardenMemory:SetBenchRecipe(_o4865, _o4864)
            task.wait(0.10000000000000001)
            local _o4866 = GrowAGardenMemory:GetRecipeData(_o4865.RemoteBench, _o4864)
            local _o4867 = GrowAGardenMemory:ResolveRecipeInputs(_o4866)
            if _o4867 then
              GrowAGardenMemory:SubmitRecipeInputs(_o4865, _o4867, 0.29999999999999999)
              task.wait(0.5)
              GrowAGardenMemory:SubmitCraft(_o4865)
            else
              task.wait(0.5)
            end
          else
            task.wait(0.5)
          end
          task.wait(NonomyLibrary:ReturnFeatures()["Auto_Genius_Craft_Delay"]:GetValue())
          _o4862 = true
        until true
        if not _o4862 then
          break
        end
      end
    end)
  end}, "Auto_Genius_Craft")
  Sections[_o4820]:Slider({Name = "Auto Craft Delay", Default = 1, Minimum = 0.10000000000000001, Maximum = 100, DisplayMethod = "Tenths", Callback = function(_o4868)
  end}, "Auto_Genius_Craft_Delay")
  Sections[_o4820]:Dropdown({Name = "Recipes Choice", Search = true, Required = false, Options = GrowAGardenMemory:ReturnWorkbenchCrafting(GrowAGardenMemory.WorkbenchTypes.FairyGenius, true), Callback = function(_o4869)
  end}, "Genius_Recipes_Choice")
  Sections[_o4820]:Divider()
  Sections[_o4820]:Toggle({Name = "Auto World Craft", KeybindEnabled = true, Default = false, Callback = function(_o4870)
    if not _o4870 then
      Utility:KillMaidInstance("AutoWorldCraft")
      return
    end
    Maid.AutoWorldCraft = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_World_Craft"].State do
        local _o4871 = false
        repeat
          local _o4872 = Services.Workspace:FindFirstChild("Interaction", true) and Services.Workspace.Interaction:FindFirstChild("UpdateItems") and Services.Workspace.Interaction.UpdateItems:FindFirstChild("FairyGenius")
          if not _o4872 then
            task.wait(NonomyLibrary:ReturnFeatures()["Auto_World_Craft_Delay"]:GetValue())
            _o4871 = true
            break
          end
          local _o4873, _o4874 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["World_Recipes_Choice"]:GetOptions()), {PhysicalBench = _o4872["FairyWorldCraftingWorkBench"], RemoteBench = GrowAGardenMemory.WorkbenchTypes.FairyWorldCrafting}
          if _o4873 and not _o4874.PhysicalBench:FindFirstChild("CraftingBillboardGui", true) then
            GrowAGardenMemory:ClaimBench(_o4874)
            task.wait(0.10000000000000001)
            GrowAGardenMemory:SetBenchRecipe(_o4874, _o4873)
            task.wait(0.10000000000000001)
            local _o4875 = GrowAGardenMemory:GetRecipeData(_o4874.RemoteBench, _o4873)
            local _o4876 = GrowAGardenMemory:ResolveRecipeInputs(_o4875)
            if _o4876 then
              GrowAGardenMemory:SubmitRecipeInputs(_o4874, _o4876, 0.29999999999999999)
              task.wait(0.5)
              GrowAGardenMemory:SubmitCraft(_o4874)
            else
              task.wait(0.5)
            end
          else
            task.wait(0.5)
          end
          task.wait(NonomyLibrary:ReturnFeatures()["Auto_World_Craft_Delay"]:GetValue())
          _o4871 = true
        until true
        if not _o4871 then
          break
        end
      end
    end)
  end}, "Auto_World_Craft")
  Sections[_o4820]:Slider({Name = "Auto Craft Delay", Default = 1, Minimum = 0.10000000000000001, Maximum = 100, DisplayMethod = "Tenths", Callback = function(_o4877)
  end}, "Auto_World_Craft_Delay")
  Sections[_o4820]:Dropdown({Name = "Recipes Choice", Search = true, Required = false, Options = GrowAGardenMemory:ReturnWorkbenchCrafting(GrowAGardenMemory.WorkbenchTypes.FairyWorldCrafting, true), Callback = function(_o4878)
  end}, "World_Recipes_Choice")
  Sections[_o4820]:Divider()
  Sections[_o4820]:Toggle({Name = "Auto Teleport to World", KeybindEnabled = true, Default = false, Callback = function(_o4879)
    if not _o4879 then
      Utility:KillMaidInstance("TeleportFairyWorld")
      return
    end
    local _o4880 = false
    Maid.TeleportFairyWorld = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Teleport_to_World"].State do
        local _o4881 = false
        for _o4882, _o4883 in ipairs(Services.Workspace:GetChildren()) do
          if _o4883.Name == "FairyRing" then
            _o4881 = true
            if not _o4880 then
              _o4880 = GrowAGardenMemory:TriggerFairyRing(_o4883) or _o4880
            end
            break
          end
        end
        if not _o4881 and _o4880 then
          _o4880 = false
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "Auto_Teleport_to_World")
end
_o4733["Games/Grow a Garden/Features/Farm Optimization.lua"] = function(...)
  local _o4884 = "Farm Optimization"
  Sections[_o4884]:Toggle({Name = "Auto Cycle Farm", KeybindEnabled = true, Default = false, Callback = function(_o4885)
    if not _o4885 then
      Utility:KillMaidInstance("AutoCycleFarm")
      Utility:KillMaidInstance("CurrentTween")
      Utility:KillMaidInstance("BodyPosition")
      return
    end
    local _o4886, _o4887, _o4888, _o4889, _o4890 = 1, 1, 0, 0, false
    GrowAGardenMemory:RefreshGridPositions()
    local _o4891 = Services.TweenService
    Maid.AutoCycleFarm = Services.RunService.Heartbeat:Connect(function()
      local _o4892, _o4893 = Utility:GetCharacterTimeout(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if not _o4892 or not _o4893 then
        Utility:KillMaidInstance("CurrentTween")
        Utility:KillMaidInstance("BodyPosition")
        return
      end
      if not Maid.BodyPosition then
        GrowAGardenMemory:CreateAntiGravity(_o4893)
      end
      if #GrowAGardenMemory.GridPositionsByLocation == 0 then
        GrowAGardenMemory:RefreshGridPositions()
        return
      end
      if not GrowAGardenMemory.GridPositionsByLocation[_o4886] then
        _o4886 = 1
        _o4887 = 1
        return
      end
      local _o4894 = GrowAGardenMemory.GridPositionsByLocation[_o4886]
      if Maid.CurrentlySelling then
        return
      end
      local _o4895, _o4896, _o4897 = tick(), NonomyLibrary:ReturnFeatures()["Cycle_Padding"]:GetValue() or 0.10000000000000001, NonomyLibrary:ReturnFeatures()["Grid_Skip"]:GetValue() or 1
      if _o4896 ~= GrowAGardenMemory.LastGridSpacing or _o4897 ~= GrowAGardenMemory.LastGridSkip then
        GrowAGardenMemory:RefreshGridPositions()
        _o4886 = 1
        _o4887 = 1
        return
      end
      if _o4890 then
        if _o4895 - _o4889 >= NonomyLibrary:ReturnFeatures()["Location_Switch_Delay"]:GetValue() then
          _o4890 = false
        end
        return
      end
      if _o4887 <= #_o4894 then
        if _o4895 - _o4888 >= NonomyLibrary:ReturnFeatures()["Cycle_Delay"]:GetValue() then
          local _o4898 = _o4894[_o4887]
          Maid.BodyPosition.Position = Vector3.new(0, _o4898.Y, 0)
          Utility:KillMaidInstance("CurrentTween")
          local _o4899 = TweenInfo.new(NonomyLibrary:ReturnFeatures()["Cycle_Delay"]:GetValue() * 0.80000000000000004, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
          Maid.CurrentTween = _o4891:Create(_o4893, _o4899, {CFrame = CFrame.new(_o4898)})
          Maid.CurrentTween:Play()
          _o4887 = _o4887 + 1
          _o4888 = _o4895
        end
      else
        _o4886 = _o4886 + 1
        _o4887 = 1
        if _o4886 > #GrowAGardenMemory.GridPositionsByLocation then
          _o4886 = 1
        end
        _o4890 = true
        _o4889 = _o4895
      end
    end)
  end}, "WriteHere")
  Sections[_o4884]:Slider({Name = "Cycle Padding", Default = 0.10000000000000001, Minimum = 0.01, Maximum = 4, DisplayMethod = "Hundredths", Callback = function(_o4900)
  end}, "WriteHere")
  Sections[_o4884]:Slider({Name = "Grid Skip", Default = 1, Minimum = 1, Maximum = 15, DisplayMethod = "Round", Callback = function(_o4901)
  end}, "WriteHere")
  Sections[_o4884]:Slider({Name = "Cycle Delay", Default = 0.10000000000000001, Minimum = 0.01, Maximum = 2, DisplayMethod = "Hundredths", Callback = function(_o4902)
  end}, "WriteHere")
  Sections[_o4884]:Slider({Name = "Location Switch Delay", Default = 0.5, Minimum = 0.10000000000000001, Maximum = 5, DisplayMethod = "Tenths", Callback = function(_o4903)
  end}, "WriteHere")
  Sections[_o4884]:Divider()
  Sections[_o4884]:Slider({Name = "Analytics Update Rate", Default = 1, Minimum = 0.5, Maximum = 10, DisplayMethod = "Tenths", Callback = function(_o4904)
  end}, "WriteHere")
  Sections[_o4884]:Button({Name = "Get Farm Stats", KeybindEnabled = true, Callback = function()
    local _o4905 = GrowAGardenMemory:GetFarmStats()
    if _o4905 then
      local _o4906 = string.format("Farm Statistics:\nTotal Plants: %d\nReady Plants: %d\nGrowing Plants: %d", _o4905.TotalPlants, _o4905.ReadyPlants, _o4905.GrowingPlants)
      Utility:Notify(false, _o4906)
    else
      Utility:Notify(false, "No farm found!")
    end
  end}, "WriteHere")
  Sections[_o4884]:Divider()
  Sections[_o4884]:Toggle({Name = "Auto Replant", KeybindEnabled = true, Default = false, Callback = function(_o4907)
    if not _o4907 then
      Utility:KillMaidInstance("AutoReplant")
      return
    end
    Maid.AutoReplant = Services.RunService.Heartbeat:Connect(function()
      local _o4908 = Utility:GetCharacterTimeout()
      if not _o4908 then
        return
      end
      local _o4909 = _o4908:FindFirstChildOfClass("Tool")
      if not _o4909 or _o4909:GetAttribute("b") ~= GrowAGardenMemory.ItemTypeEnums["Seed"] then
        return
      end
      local _o4910 = _o4909:GetAttribute("Seed")
      if not _o4910 then
        return
      end
      local _o4911 = tick()
      if not Maid.LastReplantTime then
        Maid.LastReplantTime = 0
      end
      if _o4911 - Maid.LastReplantTime >= NonomyLibrary:ReturnFeatures()["Replant_Delay"]:GetValue() then
        local _o4912 = _o4908:GetPivot().Position
        GrowAGardenMemory:PlantSeed(_o4912, _o4910)
        Maid.LastReplantTime = _o4911
      end
    end)
  end}, "WriteHere")
  Sections[_o4884]:Slider({Name = "Replant Delay", Default = 0.5, Minimum = 0.10000000000000001, Maximum = 5, DisplayMethod = "Tenths", Callback = function(_o4913)
  end}, "WriteHere")
end
_o4733["Games/Grow a Garden/Features/Inventory Sorting.lua"] = function(...)
  local _o4914 = "Inventory Sorting"
  Sections[_o4914]:Toggle({Name = "Auto Pickup Collectables", KeybindEnabled = true, Default = false, Callback = function(_o4915)
    if not _o4915 then
      Utility:KillMaidInstance("AutoPickupCollectables")
      return
    end
    Maid.AutoPickupCollectables = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Pickup_Collectables"].State do
        for _o4916, _o4917 in pairs(workspace:GetChildren()) do
          if _o4917:IsA("Model") and _o4917.Name:find("_Collectable") and _o4917:GetAttribute("OWNER") == Utility:GetPlayer().Name then
            local _o4918 = _o4917:FindFirstChild("TouchInterest", true)
            if _o4918 then
              Maid.CurrentlySelling = true
              NonomyLibrary:Notify({Title = getgenv().NonomyLibrary.Settings.Title, Description = "Collected a Collectable! - " .. _o4917:GetAttribute("SEED_GIVEN")})
              repeat
                task.wait()
                Utility:GetHumanoidRootPart():PivotTo(CFrame.new(_o4918.Parent.Position))
              until not _o4917
              Maid.CurrentlySelling = false
            end
          end
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Pickup_Refresh_Rate"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o4914]:Slider({Name = "Pickup Refresh Rate", Default = 2, Minimum = 0.01, Maximum = 10, DisplayMethod = "Hundredths", Callback = function(_o4919)
  end}, "WriteHere")
  Sections[_o4914]:Divider()
  Sections[_o4914]:Toggle({Name = "Auto Sort by Weight", KeybindEnabled = true, Default = false, Callback = function(_o4920)
    if not _o4920 then
      Utility:KillMaidInstance("AutoSortWeight")
      return
    end
    Maid.AutoSortWeight = Services.RunService.Heartbeat:Connect(function()
      GrowAGardenMemory:SortInventoryByWeight()
      task.wait(NonomyLibrary:ReturnFeatures()["Sort_Delay"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o4914]:Slider({Name = "Sort Delay", Default = 2, Minimum = 0.5, Maximum = 10, DisplayMethod = "Tenths", Callback = function(_o4921)
  end}, "WriteHere")
  Sections[_o4914]:Button({Name = "Sort by Weight Now", KeybindEnabled = true, Callback = function()
    local _o4922 = GrowAGardenMemory:SortInventoryByWeight()
    Utility:Notify(false, string.format("Sorted %d items by weight!", #_o4922))
  end}, "WriteHere")
  Sections[_o4914]:Divider()
  Sections[_o4914]:Toggle({Name = "Clean Low Value Items", KeybindEnabled = true, Default = false, Callback = function(_o4923)
    if not _o4923 then
      Utility:KillMaidInstance("CleanLowValue")
      return
    end
    Maid.CleanLowValue = Services.RunService.Heartbeat:Connect(function()
      local _o4924, _o4925, _o4926 = NonomyLibrary:ReturnFeatures()["Min_Value_Threshold"]:GetValue(), Utility:GetPlayer().Backpack, 0
      for _o4927, _o4928 in pairs(_o4925:GetChildren()) do
        if _o4928:IsA("Tool") and not _o4928:GetAttribute("d") then
          if _o4928:FindFirstChild("Weight") and _o4928.Weight.Value < _o4924 then
            local _o4929 = Utility:GetCharacterTimeout()
            if _o4929 and _o4929:FindFirstChild("HumanoidRootPart") then
              local _o4930 = Utility:GetHumanoidRootPart().CFrame
              Utility:GetHumanoidRootPart().CFrame = GrowAGardenMemory:GetSellPosition()
              _o4928.Parent = _o4929
              task.wait(0.10000000000000001)
              GrowAGardenMemory:SellItem()
              task.wait(0.10000000000000001)
              Utility:GetHumanoidRootPart().CFrame = _o4930
              _o4926 = _o4926 + 1
            end
          end
        end
      end
      task.wait(NonomyLibrary:ReturnFeatures()["Clean_Delay"]:GetValue())
    end)
  end}, "WriteHere")
  Sections[_o4914]:Slider({Name = "Min Value Threshold", Default = 1, Minimum = 0.01, Maximum = 50, DisplayMethod = "Hundredths", Callback = function(_o4931)
  end}, "WriteHere")
  Sections[_o4914]:Slider({Name = "Clean Delay", Default = 5, Minimum = 1, Maximum = 30, DisplayMethod = "Round", Callback = function(_o4932)
  end}, "WriteHere")
  Sections[_o4914]:Divider()
  Sections[_o4914]:Button({Name = "Get Inventory Stats", KeybindEnabled = true, Callback = function()
    local _o4933 = GrowAGardenMemory:GetInventoryStats()
    local _o4934 = string.format("Inventory Stats:\nTotal Items: %d\nFavorited: %d\nSeeds: %d\nHoldables: %d\nTotal Weight: %.2f", _o4933.TotalItems, _o4933.FavoritedItems, _o4933.SeedCount, _o4933.HoldableCount, _o4933.TotalWeight)
    Utility:Notify(false, _o4934)
  end}, "WriteHere")
  Sections[_o4914]:Button({Name = "Sort by Type", KeybindEnabled = true, Callback = function()
    local _o4935 = GrowAGardenMemory:SortInventoryByType()
    local _o4936 = string.format("Inventory by Type:\nSeeds: %d\nHoldables: %d\nOther: %d", #_o4935.Seeds, #_o4935.Holdable, #_o4935.Other)
    Utility:Notify(false, _o4936)
  end}, "WriteHere")
  Sections[_o4914]:Button({Name = "Drop All Seeds", KeybindEnabled = true, Callback = function()
    local _o4937, _o4938 = 0, Utility:GetPlayer().Backpack
    for _o4939, _o4940 in pairs(_o4938:GetChildren()) do
      if _o4940:IsA("Tool") and _o4940:GetAttribute("b") == GrowAGardenMemory.ItemTypeEnums["Seed"] and not _o4940:GetAttribute("d") then
        _o4940:Destroy()
        _o4937 = _o4937 + 1
      end
    end
    Utility:Notify(false, string.format("Dropped %d seeds!", _o4937))
  end}, "WriteHere")
end
_o4733["Games/Grow a Garden/Features/Item Management.lua"] = function(...)
  local _o4941 = "Item Management"
  Sections[_o4941]:Toggle({Name = "Auto Favorite", KeybindEnabled = true, Default = false, Callback = function(_o4942)
    if not _o4942 then
      Utility:KillMaidInstance("AutoFavorite")
      return
    end
    Maid.AutoFavorite = Services.RunService.Heartbeat:Connect(function()
      local _o4943, _o4944 = NonomyLibrary:ReturnFeatures()["Favorite_Min_Weight"]:GetValue(), NonomyLibrary:ReturnFeatures()["Favorite_Mutations"]:GetOptions()
      for _o4945, _o4946 in pairs(Utility:GetPlayer().Backpack:GetChildren()) do
        if _o4946:IsA("Tool") and not _o4946:GetAttribute("d") then
          local _o4947 = GrowAGardenMemory:ShouldFavoriteItem(_o4946, _o4943, _o4944)
          if _o4947 then
            GrowAGardenMemory:FavoriteItem(_o4946)
            task.wait(NonomyLibrary:ReturnFeatures()["Favorite_Delay"]:GetValue())
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4941]:Slider({Name = "Favorite Min Weight", Default = 0.01, Minimum = 0.01, Maximum = 100, DisplayMethod = "Hundredths", Callback = function(_o4948)
  end}, "WriteHere")
  Sections[_o4941]:Slider({Name = "Favorite Delay", Default = 0.10000000000000001, Minimum = 0.01, Maximum = 5, DisplayMethod = "Hundredths", Callback = function(_o4949)
  end}, "WriteHere")
  Sections[_o4941]:Dropdown({Name = "Favorite Mutations", Search = true, Multi = true, Required = false, Options = GrowAGardenMemory:GetMutations(), Default = {}, Callback = function(_o4950)
  end}, "WriteHere")
  Sections[_o4941]:Button({Name = "Unfavorite All", KeybindEnabled = true, Callback = function()
    for _o4951, _o4952 in pairs(Utility:GetPlayer().Backpack:GetChildren()) do
      if _o4952:GetAttribute("d") then
        GrowAGardenMemory:FavoriteItem(_o4952)
      end
    end
    Utility:Notify(false, "Unfavorited all items!")
  end}, "WriteHere")
  Sections[_o4941]:Divider()
  Sections[_o4941]:Toggle({Name = "Auto Delete", KeybindEnabled = true, Default = false, Callback = function(_o4953)
    if not _o4953 then
      Utility:KillMaidInstance("AutoDelete")
      return
    end
    Maid.AutoDelete = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Delete"].State do
        local _o4954 = false
        repeat
          local _o4955 = Utility:GetCharacter()
          if not _o4955 or not _o4955:FindFirstChild("Shovel [Destroy Plants]") then
            task.wait(0.5)
            _o4954 = true
            break
          end
          if not GrowAGardenMemory:GetModuleFarm() then
            task.wait(0.10000000000000001)
            _o4954 = true
            break
          end
          local _o4956, _o4957, _o4958, _o4959 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Delete_Plant_Filter"]:GetOptions()), NonomyLibrary:ReturnFeatures()["Delete_Favorited_Plants"].State, NonomyLibrary:ReturnFeatures()["Delete_Range"]:GetValue(), Utility:GetHumanoidRootPart().Position
          for _o4960, _o4961 in pairs(GrowAGardenMemory:GetModuleFarm():GetDescendants()) do
            local _o4962 = false
            repeat
              if _o4961:IsA("Model") then
                local _o4963 = (_o4961:GetPivot().Position - _o4959).Magnitude
                if _o4963 > _o4958 then
                  _o4962 = true
                  break
                end
                if not GrowAGardenMemory:ShouldDeletePlant(_o4961, _o4957, _o4956) then
                  _o4962 = true
                  break
                end
                task.wait(NonomyLibrary:ReturnFeatures()["Delete_Delay"]:GetValue())
                GrowAGardenMemory:DeletePlant(_o4961)
              end
              _o4962 = true
            until true
            if not _o4962 then
              break
            end
          end
          task.wait(NonomyLibrary:ReturnFeatures()["Delete_Delay"]:GetValue())
          _o4954 = true
        until true
        if not _o4954 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o4941]:Toggle({Name = "Delete Favorited Plants", KeybindEnabled = true, Default = false, Callback = function(_o4964)
  end}, "WriteHere")
  Sections[_o4941]:Toggle({Name = "Auto Equip Shovel", KeybindEnabled = true, Default = true, Callback = function(_o4965)
    if not _o4965 then
      Utility:KillMaidInstance("AutoEquipShovel")
      return
    end
    Maid.AutoEquipShovel = Services.RunService.Heartbeat:Connect(function()
      local _o4966, _o4967 = Utility:GetCharacterTimeout(), Utility:GetPlayer().Backpack
      if not _o4966 or not _o4967 then
        return
      end
      if not Maid.AutoDelete then
        return
      end
      local _o4968 = _o4966:FindFirstChildOfClass("Tool")
      if _o4968 and _o4968.Name == "Shovel [Destroy Plants]" then
        return
      end
      local _o4969 = _o4967:FindFirstChild("Shovel [Destroy Plants]")
      if _o4969 then
        _o4969.Parent = _o4966
      end
      task.wait(0.5)
    end)
  end}, "WriteHere")
  Sections[_o4941]:Divider()
  Sections[_o4941]:Slider({Name = "Delete Delay", Default = 0.10000000000000001, Minimum = 0.01, Maximum = 5, DisplayMethod = "Hundredths", Callback = function(_o4970)
  end}, "WriteHere")
  Sections[_o4941]:Slider({Name = "Delete Range", Default = 500, Minimum = 10, Maximum = 500, DisplayMethod = "Round", Callback = function(_o4971)
  end}, "WriteHere")
  Sections[_o4941]:Divider()
  Sections[_o4941]:Dropdown({Name = "Delete Plant Filter", Multi = true, Search = true, Required = true, Options = GrowAGardenMemory:GetPlants(), Default = {"Blueberry"}, Callback = function(_o4972)
  end}, "WriteHere")
  Sections[_o4941]:Divider()
  Sections[_o4941]:Button({Name = "Delete All Selected", KeybindEnabled = true, Callback = function()
    local _o4973 = Utility:GetCharacter()
    if not _o4973 then
      Utility:Notify(false, "No character found!")
      return
    end
    if not _o4973:FindFirstChild("Shovel [Destroy Plants]") then
      local _o4974 = Utility:GetPlayer().Backpack
      local _o4975 = _o4974:FindFirstChild("Shovel [Destroy Plants]")
      if _o4975 then
        _o4975.Parent = _o4973
        task.wait(0.5)
      else
        Utility:Notify(false, "Shovel [Destroy Plants] not found!")
        return
      end
    end
    local _o4976, _o4977, _o4978 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Delete_Plant_Filter"]:GetOptions()), NonomyLibrary:ReturnFeatures()["Delete_Favorited_Plants"].State, 0
    for _o4979, _o4980 in pairs(GrowAGardenMemory:GetPhysicalPlants()) do
      if _o4980:IsA("Model") then
        if GrowAGardenMemory:ShouldDeletePlant(_o4980, _o4977, _o4976) then
          GrowAGardenMemory:DeletePlant(_o4980)
          _o4978 = _o4978 + 1
          task.wait(0.050000000000000003)
        end
      end
    end
    Utility:Notify(false, "Deleted " .. _o4978 .. " plants!")
  end}, "WriteHere")
  Sections[_o4941]:Button({Name = "Clear All Plants", KeybindEnabled = true, Callback = function()
    local _o4981 = Utility:GetCharacter()
    if not _o4981 then
      Utility:Notify(false, "No character found!")
      return
    end
    if not _o4981:FindFirstChild("Shovel [Destroy Plants]") then
      local _o4982 = Utility:GetPlayer().Backpack
      local _o4983 = _o4982:FindFirstChild("Shovel [Destroy Plants]")
      if _o4983 then
        _o4983.Parent = _o4981
        task.wait(0.5)
      else
        Utility:Notify(false, "Shovel [Destroy Plants] not found!")
        return
      end
    end
    local _o4984 = 0
    for _o4985, _o4986 in pairs(GrowAGardenMemory:GetPhysicalPlants()) do
      if _o4986:IsA("Model") then
        local _o4987, _o4988 = NonomyLibrary:ReturnFeatures()["Delete_Favorited_Plants"].State, true
        if not _o4987 and _o4986:GetAttribute("Favorited") then
          _o4988 = false
        end
        if _o4988 and not _o4987 then
          local _o4989 = _o4986:FindFirstChild("Fruits")
          if _o4989 then
            for _o4990, _o4991 in pairs(_o4989:GetChildren()) do
              if _o4991:GetAttribute("Favorited") then
                _o4988 = false
                break
              end
            end
          end
        end
        if _o4988 then
          GrowAGardenMemory:DeletePlant(_o4986)
          _o4984 = _o4984 + 1
          task.wait(0.050000000000000003)
        end
      end
    end
    Utility:Notify(false, "Cleared " .. _o4984 .. " plants!")
  end}, "WriteHere")
end
_o4733["Games/Grow a Garden/Features/Pet Management.lua"] = function(...)
  local _o4992 = "Pet Management"
  Sections[_o4992]:Toggle({Name = "Auto Feed Pets", KeybindEnabled = true, Default = false, PremiumFeature = true, Callback = function(_o4993)
    if not _o4993 then
      Utility:KillMaidInstance("AutoFeedPets")
      return
    end
    Maid.AutoFeedPets = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Feed_Pets"].State do
        local _o4994, _o4995, _o4996, _o4997, _o4998 = Utility:GetCharacter(), Utility:GetPlayer():FindFirstChild("Backpack"), NonomyLibrary:ReturnFeatures()["Feed_Threshold"]:GetValue() / 100, {}, NonomyLibrary:ReturnFeatures()["Feed_Method"]:GetOptions()
        if Utility:OptionSelected(_o4998) == "Closest" then
          local _o4999 = GrowAGardenMemory:GetClosestPet()
          if _o4999 and GrowAGardenMemory:GetPetHunger(_o4999) < _o4996 then
            table.insert(_o4997, _o4999)
          end
        else
          local _o5000 = GrowAGardenMemory:GetPhysicalPets()
          for _o5001, _o5002 in pairs(_o5000) do
            if GrowAGardenMemory:GetPetHunger(_o5002) < _o4996 then
              table.insert(_o4997, _o5002)
            end
          end
        end
        if #_o4997 > 0 then
          local _o5003, _o5004 = GrowAGardenMemory.ItemTypeEnums["Food"], _o4994:FindFirstChildOfClass("Tool")
          if not (_o5004 and _o5004:GetAttribute("b") == _o5003 and not _o5004:GetAttribute("d")) and _o4995 then
            for _o5005, _o5006 in pairs(_o4995:GetChildren()) do
              if _o5006:IsA("Tool") and _o5006:GetAttribute("b") == _o5003 and not _o5006:GetAttribute("d") then
                _o5006.Parent = _o4994
                _o5004 = _o5006
                break
              end
            end
          end
          if _o5004 and _o5004:GetAttribute("b") == _o5003 and not _o5004:GetAttribute("Favorite") then
            local _o5007 = NonomyLibrary:ReturnFeatures()["Feed_Amount"]:GetValue()
            for _o5008, _o5009 in pairs(_o4997) do
              for _o5010 = 1, _o5007 do
                if GrowAGardenMemory:GetPetHunger(_o5009) >= _o4996 then
                  break
                end
                GrowAGardenMemory:FeedPet(_o5009:GetAttribute("UUID"))
                task.wait(0.050000000000000003)
              end
            end
          end
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Feed_Speed"]:GetValue())
      end
    end)
  end}, "Auto_Feed_Pets")
  Sections[_o4992]:Button({Name = "Max Feed Pet", PremiumFeature = true, KeybindEnabled = true, Callback = function()
    local _o5011 = Utility:GetCharacter():FindFirstChildOfClass("Tool")
    if not _o5011 then
      Utility:Notify(false, "No tool equipped!")
      return
    end
    if _o5011:GetAttribute("d") and _o5011:GetAttribute("b") ~= GrowAGardenMemory.ItemTypeEnums["Food"] then
      Utility:Notify(false, "Invalid item to feed!")
      return
    end
    local _o5012, _o5013 = NonomyLibrary:ReturnFeatures()["Feed_Method"]:GetOptions(), NonomyLibrary:ReturnFeatures()["Feed_Amount"]:GetValue()
    if Utility:OptionSelected(_o5012) == "Closest" then
      local _o5014 = GrowAGardenMemory:GetClosestPet()
      if not _o5014 then
        Utility:Notify(false, "No pets found!")
        return
      end
      for _o5015 = 1, _o5013 do
        GrowAGardenMemory:FeedPet(_o5014:GetAttribute("UUID"))
      end
      Utility:Notify(false, "Fed closest pet!")
    else
      local _o5016 = GrowAGardenMemory:GetPhysicalPets()
      for _o5017 = 1, _o5013 do
        for _o5018, _o5019 in pairs(_o5016) do
          GrowAGardenMemory:FeedPet(_o5019:GetAttribute("UUID"))
        end
      end
      Utility:Notify(false, "Fed all pets!")
    end
  end}, "WriteHere")
  Sections[_o4992]:Divider()
  Sections[_o4992]:Dropdown({Name = "Feed Method", PremiumFeature = true, Multi = false, Required = true, Options = {"Closest", "All"}, Default = 2, Callback = function(_o5020)
  end}, "WriteHere")
  Sections[_o4992]:Slider({Name = "Feed Amount", PremiumFeature = true, Default = 1, Minimum = 1, Maximum = 1000, DisplayMethod = "Round", Callback = function(_o5021)
  end}, "WriteHere")
  Sections[_o4992]:Slider({Name = "Feed Threshold", PremiumFeature = true, Default = 25, Minimum = 1, Maximum = 100, DisplayMethod = "Percent", Callback = function(_o5022)
  end}, "WriteHere")
  Sections[_o4992]:Slider({Name = "Feed Speed", PremiumFeature = true, Default = 0.10000000000000001, Minimum = 0.10000000000000001, Maximum = 100, DisplayMethod = "Tenths", Callback = function(_o5023)
  end}, "WriteHere")
  Sections[_o4992]:Divider()
  Sections[_o4992]:Button({Name = "Delete Held Pet", PremiumFeature = true, KeybindEnabled = true, Callback = function()
    GrowAGardenMemory:SellPet()
  end}, "WriteHere")
end
_o4733["Games/Grow a Garden/Features/Plant Automation.lua"] = function(...)
  local _o5024 = "Plant Automation"
  Sections[_o5024]:Toggle({Name = "Pickup Aura", KeybindEnabled = true, Default = false, Callback = function(_o5025)
    if not _o5025 then
      Utility:KillMaidInstance("PickupAura")
      return
    end
    Maid.PickupAura = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Pickup_Aura"].State do
        local _o5026 = false
        repeat
          if not GrowAGardenMemory:GetPlayerFarm() or not GrowAGardenMemory:GetPlayerFarm():FindFirstChild("Plants_Physical") then
            _o5026 = true
            break
          end
          if not Utility:GetCharacter() or not Utility:GetHumanoidRootPart() then
            _o5026 = true
            break
          end
          local _o5027, _o5028, _o5029, _o5030, _o5031, _o5032, _o5033 = Utility:GetHumanoidRootPart().Position, NonomyLibrary:ReturnFeatures()["Minimum_Weight"]:GetValue(), NonomyLibrary:ReturnFeatures()["Pickup_Range"]:GetValue(), NonomyLibrary:ReturnFeatures()["Minimum_Age"]:GetValue(), NonomyLibrary:ReturnFeatures()["Pickup_Mutated_Only"].State, Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Mutation_Filter"]:GetOptions()), Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Plant_Filter"]:GetOptions())
          for _o5034, _o5035 in pairs(GrowAGardenMemory:GetPhysicalPlants()) do
            local _o5036 = false
            repeat
              if _o5035:IsA("Model") then
                local _o5037 = (_o5035:GetPivot().Position - _o5027).Magnitude
                if _o5037 > _o5029 then
                  _o5036 = true
                  break
                end
                if not GrowAGardenMemory:ShouldPickupPlant(_o5035, _o5028, _o5030, _o5031, _o5032, _o5033) then
                  _o5036 = true
                  break
                end
                local _o5038 = GrowAGardenMemory:GetProximityPrompt(_o5035)
                if _o5038 then
                  fireproximityprompt(_o5038)
                  task.wait(NonomyLibrary:ReturnFeatures()["Pickup_Delay"]:GetValue())
                end
              end
              _o5036 = true
            until true
            if not _o5036 then
              break
            end
          end
          task.wait(0.0050000000000000001)
          _o5026 = true
        until true
        if not _o5026 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5024]:Toggle({Name = "Pickup Mutated Only", KeybindEnabled = true, Default = false, Callback = function(_o5039)
  end}, "WriteHere")
  Sections[_o5024]:Divider()
  Sections[_o5024]:Slider({Name = "Pickup Delay", Default = 0.0050000000000000001, Minimum = 0.0050000000000000001, Maximum = 5, DisplayMethod = "Thousandths", Callback = function(_o5040)
  end}, "WriteHere")
  Sections[_o5024]:Slider({Name = "Pickup Range", Default = 20, Minimum = 5, Maximum = 50, DisplayMethod = "Round", Callback = function(_o5041)
  end}, "WriteHere")
  Sections[_o5024]:Slider({Name = "Minimum Weight", Default = 0.01, Minimum = 0.01, Maximum = 100, DisplayMethod = "Hundredths", Callback = function(_o5042)
  end}, "WriteHere")
  Sections[_o5024]:Slider({Name = "Minimum Age", Default = 0, Minimum = 0, Maximum = 1000, DisplayMethod = "Round", Callback = function(_o5043)
  end}, "WriteHere")
  Sections[_o5024]:Divider()
  Sections[_o5024]:Dropdown({Name = "Mutation Filter", Multi = true, Required = true, Options = GrowAGardenMemory:GetMutations(), Default = GrowAGardenMemory:GetMutations(), Callback = function(_o5044)
  end}, "WriteHere")
  Sections[_o5024]:Dropdown({Name = "Plant Filter", Multi = true, Search = true, Required = true, Options = GrowAGardenMemory:GetPlants(), Default = {GrowAGardenMemory:GetPlants()}, Callback = function(_o5045)
  end}, "WriteHere")
  Sections[_o5024]:Divider()
  Sections[_o5024]:Toggle({Name = "Auto Plant", KeybindEnabled = true, Default = false, Callback = function(_o5046)
    if not _o5046 then
      Utility:KillMaidInstance("AutoPlant")
      return
    end
    Maid.AutoPlant = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Plant"].State do
        local _o5047 = false
        repeat
          local _o5048 = Utility:GetCharacter()
          if not _o5048 then
            task.wait(0.5)
            _o5047 = true
            break
          end
          local _o5049 = _o5048:FindFirstChildOfClass("Tool")
          if not _o5049 or not _o5049:GetAttribute("Seed") then
            task.wait(0.5)
            _o5047 = true
            break
          end
          local _o5050, _o5051 = NonomyLibrary:ReturnFeatures()["Plant_Method"]:GetOptions(), nil
          if Utility:OptionSelected(_o5050) == "Player Position" then
            _o5051 = _o5048:GetPivot().Position
          elseif Utility:OptionSelected(_o5050) == "Random Position" then
            local _o5052 = Utility:GetUserInterface()
            local _o5053 = _o5052.Top_Notification.Frame:FindFirstChild("Notification_UI")
            if not _o5053 or not _o5053:FindFirstChild("TextLabel") then
              _o5051 = GrowAGardenMemory:GetRandomPlantLocationPosition()
            else
              local _o5054 = _o5053.TextLabel.Text
              if _o5054:find("You are too far") and not Maid.PreviousPrePlantLocation then
                Maid.PreviousPrePlantLocation = _o5048:GetPivot().Position
              elseif not _o5053.TextLabel.Visible then
                Maid.AlreadyTeleported = nil
                Utility:GetHumanoidRootPart():PivotTo(CFrame.new(Maid.PreviousPrePlantLocation))
              end
              if not Maid.AlreadyTeleported then
                Maid.AlreadyTeleported = true
              end
              _o5051 = GrowAGardenMemory:GetRandomPlantLocationPosition()
            end
          else
            _o5051 = Maid.Stored_Plant_Position or _o5048:GetPivot().Position
          end
          if _o5051 then
            GrowAGardenMemory:PlantSeed(_o5051, _o5049:GetAttribute("Seed"))
          end
          task.wait(NonomyLibrary:ReturnFeatures()["Plant_Delay"]:GetValue())
          _o5047 = true
        until true
        if not _o5047 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5024]:Toggle({Name = "Auto Equip Seeds", KeybindEnabled = true, Default = false, Callback = function(_o5055)
    if not _o5055 then
      Utility:KillMaidInstance("AutoEquipSeeds")
      return
    end
    Maid.AutoEquipSeeds = Services.RunService.Heartbeat:Connect(function()
      local _o5056, _o5057 = Utility:GetCharacterTimeout(), Utility:GetPlayer().Backpack
      if not _o5056 or not _o5057 then
        return
      end
      local _o5058 = _o5056:FindFirstChildOfClass("Tool")
      if _o5058 and _o5058.Name:find("Seed") then
        return
      end
      for _o5059, _o5060 in pairs(_o5057:GetChildren()) do
        local _o5061 = false
        repeat
          if _o5060:IsA("Tool") and _o5060.Name:find("Seed") then
            if not GrowAGardenMemory:ShouldEquipSeed(_o5060) then
              _o5061 = true
              break
            end
            _o5060.Parent = _o5056
            repeat
              task.wait(0.10000000000000001)
            until not _o5056:FindFirstChild(_o5060.Name) or not GrowAGardenMemory:ShouldEquipSeed(_o5060)
            break
          end
          _o5061 = true
        until true
        if not _o5061 then
          break
        end
      end
      task.wait(0.5)
    end)
  end}, "WriteHere")
  Sections[_o5024]:Dropdown({Name = "Plant Method", Search = true, Multi = false, Required = true, Options = {"Player Position", "Random Position", "Stored Position"}, Default = 1, Callback = function(_o5062)
  end}, "WriteHere")
  Sections[_o5024]:Dropdown({Name = "Plant Equip Choices", Search = true, Multi = true, Required = true, Options = GrowAGardenMemory:GetPlants(), Default = GrowAGardenMemory:GetPlants(), Callback = function(_o5063)
  end}, "WriteHere")
  Sections[_o5024]:Slider({Name = "Plant Delay", Default = 0.10000000000000001, Minimum = 0.01, Maximum = 5, DisplayMethod = "Hundredths", Callback = function(_o5064)
  end}, "WriteHere")
  Sections[_o5024]:Button({Name = "Store Plant Position", KeybindEnabled = true, Callback = function()
    local _o5065 = Utility:GetCharacter()
    if _o5065 then
      Maid.Stored_Plant_Position = _o5065:GetPivot().Position
      Utility:Notify(false, "Position Stored!")
    end
  end}, "WriteHere")
end
_o4733["Games/Grow a Garden/Features/Plant Client Modifications.lua"] = function(...)
  local _o5066 = "Plant Client Modifications"
  Sections[_o5066]:Toggle({Name = "Smart Planting", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o5067)
  end}, "WriteHere")
  Sections[_o5066]:Toggle({Name = "Ignore Plant Placement", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o5068)
  end}, "WriteHere")
  Sections[_o5066]:Divider()
  Sections[_o5066]:Toggle({Name = "Extended Range", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o5069)
  end}, "WriteHere")
  Sections[_o5066]:Toggle({Name = "Instant Placement", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o5070)
  end}, "WriteHere")
  Sections[_o5066]:Divider()
  Sections[_o5066]:Slider({Name = "Extended Range Distance", PremiumFeature = true, Default = 500, Minimum = 100, Maximum = 2000, DisplayMethod = "Round", Callback = function(_o5071)
  end}, "WriteHere")
end
_o4733["Games/Grow a Garden/Features/Summer Harvest Farm.lua"] = function(...)
  local _o5072 = "Summer Harvest Farm"
  Sections[_o5072]:Toggle({Name = "Auto Submit Plants", KeybindEnabled = true, Default = false, Callback = function(_o5073)
    if not _o5073 then
      Utility:KillMaidInstance("SubmitPlants")
      return
    end
    Maid.SubmitPlants = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Submit_Plants"].State do
        local _o5074 = false
        repeat
          local _o5075 = Utility:GetUserInterface().Bottom_UI.BottomFrame.Holder.List
          if not _o5075:FindFirstChild("SummerHarvest") or not _o5075:FindFirstChild("SummerHarvest").Visible then
            task.wait(0.5)
            _o5074 = true
            break
          end
          if Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Submit_Method"]:GetOptions()) == "Individual" then
            for _o5076, _o5077 in pairs(Utility:GetUserBackpack():GetChildren()) do
              local _o5078 = false
              repeat
                if Services.Workspace:GetAttribute("SummerHarvest") then
                  _o5078 = true
                  break
                end
                if not _o5077:FindFirstChild("Item_String") then
                  _o5078 = true
                  break
                end
                Utility:GetCharacter().Humanoid:EquipTool(_o5077)
                task.wait()
                Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("SummerHarvestRemoteEvent"):FireServer(unpack({"SubmitHeldPlant"}))
                task.wait(NonomyLibrary:ReturnFeatures()["Plant_Submit_Delay"]:GetValue())
                _o5078 = true
              until true
              if not _o5078 then
                break
              end
            end
          else
            if not Services.Workspace:GetAttribute("SummerHarvest") then
              return
            end
            Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("SummerHarvestRemoteEvent"):FireServer(unpack({"SubmitAllPlants"}))
            task.wait(NonomyLibrary:ReturnFeatures()["Plant_Submit_Delay"]:GetValue())
          end
          _o5074 = true
        until true
        if not _o5074 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5072]:Toggle({Name = "Ignore Favorites", KeybindEnabled = true, Default = true, Callback = function(_o5079)
  end}, "WriteHere")
  Sections[_o5072]:Dropdown({Name = "Submit Method", Multi = false, Search = true, Required = true, Options = {"Individual", "All"}, Default = 2, Callback = function(_o5080)
  end}, "WriteHere")
  Sections[_o5072]:Divider()
  Sections[_o5072]:Toggle({Name = "Pickup Summer Plants", KeybindEnabled = true, Default = true, Callback = function(_o5081)
  end}, "WriteHere")
  Sections[_o5072]:Dropdown({Name = "Plant Filter", Multi = true, Search = true, Required = true, Options = GrowAGardenMemory:GetPlants(), Default = {}, Callback = function(_o5082)
  end}, "WriteHere")
  Sections[_o5072]:SubLabel({Name = "Leaving this blank will still pickup the Plants Required."})
  Sections[_o5072]:Divider()
  Sections[_o5072]:Slider({Name = "Plant Pickup Delay", Default = 0.01, Minimum = 0, Maximum = 5, DisplayMethod = "Hundredths", Callback = function(_o5083)
  end}, "WriteHere")
  Sections[_o5072]:Slider({Name = "Plant Submit Delay", Default = 0.01, Minimum = 0, Maximum = 5, DisplayMethod = "Hundredths", Callback = function(_o5084)
  end}, "WriteHere")
  Sections[_o5072]:Divider()
  Sections[_o5072]:Button({Name = "Submit Held Plant", KeybindEnabled = true, Callback = function()
  end}, "WriteHere")
end
_o4733["Games/Grow a Garden/Features/Trowel Client Modifications.lua"] = function(...)
  local _o5085 = "Trowel Client Modifications"
  Sections[_o5085]:Toggle({Name = "Ignore Grabbing Restrictions", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o5086)
  end}, "WriteHere")
  Sections[_o5085]:Toggle({Name = "Ignore Placement Restrictions", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o5087)
  end}, "WriteHere")
  Sections[_o5085]:Toggle({Name = "Smart Grab", KeybindEnabled = true, PremiumFeature = true, Default = true, Callback = function(_o5088)
  end}, "WriteHere")
  Sections[_o5085]:Divider()
  Sections[_o5085]:Toggle({Name = "Extended Range", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o5089)
  end}, "WriteHere")
  Sections[_o5085]:Toggle({Name = "Instant Placement", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o5090)
  end}, "WriteHere")
  Sections[_o5085]:Divider()
  Sections[_o5085]:Slider({Name = "Extended Range Distance", PremiumFeature = true, Default = 500, Minimum = 100, Maximum = 2000, DisplayMethod = "Round", Callback = function(_o5091)
  end}, "WriteHere")
  Sections[_o5085]:Divider()
  Sections[_o5085]:Button({Name = "Teleport to Selected Object", PremiumFeature = true, KeybindEnabled = true, Callback = function()
    local _o5092 = GrowAGardenMemory.TrowelProperties.SelectedObject
    if not _o5092 then
      Utility:Notify(false, "No object currently held!")
      return
    end
    local _o5093 = Utility:GetHumanoidRootPart()
    if not _o5093 then
      return
    end
    _o5093.CFrame = _o5092:GetPivot() + Vector3.new(0, 3, 0)
  end}, "WriteHere")
  Sections[_o5085]:Button({Name = "Drop All Held Objects", PremiumFeature = true, KeybindEnabled = true, Callback = function()
    if not GrowAGardenMemory.TrowelProperties.SelectedObject then
      Utility:Notify(false, "No object currently held!")
      return
    end
    GrowAGardenMemory:CancelOperation()
  end}, "WriteHere")
end
_o4733["Games/Grow a Garden/Features/Workbench Crafting.lua"] = function(...)
  local _o5094 = "Workbench Crafting"
  Sections[_o5094]:Toggle({Name = "Auto Craft", KeybindEnabled = true, Default = false, Callback = function(_o5095)
    if not _o5095 then
      Utility:KillMaidInstance("GearAutoCraft")
      return
    end
    Maid.GearAutoCraft = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Craft"].State do
        local _o5096, _o5097 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Recipes_Choice"]:GetOptions()), {PhysicalBench = Services.Workspace.NPCS.CraftingTables["EventCraftingWorkBench"], RemoteBench = GrowAGardenMemory.WorkbenchTypes.Gear}
        if _o5096 and not _o5097.PhysicalBench:FindFirstChild("CraftingBillboardGui", true) then
          GrowAGardenMemory:ClaimBench(_o5097)
          task.wait(0.10000000000000001)
          GrowAGardenMemory:SetBenchRecipe(_o5097, _o5096)
          task.wait(0.10000000000000001)
          local _o5098 = GrowAGardenMemory:GetRecipeData(_o5097.RemoteBench, _o5096)
          local _o5099 = GrowAGardenMemory:ResolveRecipeInputs(_o5098)
          if _o5099 then
            GrowAGardenMemory:SubmitRecipeInputs(_o5097, _o5099, 1)
            task.wait(0.5)
            GrowAGardenMemory:SubmitCraft(_o5097)
          else
            task.wait(0.5)
          end
        else
          task.wait(0.5)
        end
        task.wait(NonomyLibrary:ReturnFeatures()["Auto_Craft_Delay"]:GetValue())
      end
    end)
  end}, "Auto_Craft")
  Sections[_o5094]:Slider({Name = "Auto Craft Delay", Default = 1, Minimum = 0.10000000000000001, Maximum = 100, DisplayMethod = "Tenths", Callback = function(_o5100)
  end}, "Auto_Craft_Delay")
  Sections[_o5094]:Dropdown({Name = "Recipes Choice", Search = true, Required = false, Options = GrowAGardenMemory:ReturnWorkbenchCrafting(GrowAGardenMemory.WorkbenchTypes.Gear, true), Callback = function(_o5101)
  end}, "Recipes_Choice")
end
_o4733["Games/Grow a Garden/Library/GrowAGardenMemory.lua"] = function(...)
  local _o5102 = {}
  _o5102.GridPositionsByLocation = {}
  _o5102.LastGridSpacing = nil
  _o5102.LastGridSkip = nil
  local _o5103, _o5104 = Services.ReplicatedStorage.Data, Services.ReplicatedStorage.Modules
  _o5102.SeedData = require(_o5103.SeedData)
  _o5102.EggShop = require(_o5103.PetEggData)
  _o5102.GearShop = require(_o5103.GearData)
  _o5102.SeedShop = require(_o5103.SeedShopData)
  _o5102.GearShopStock = require(_o5103.GearShopData).Gear
  _o5102.ItemTypeEnums = require(_o5103.EnumRegistry.ItemTypeEnums)
  _o5102.VariantsEnums = require(_o5103.EnumRegistry.VariantsEnums)
  _o5102.WorkbenchTypes = {Beanstalk = "GiantBeanstalkEventWorkbench", FairyGenius = "FairyGeniusEventWorkbench", FairyWorldCrafting = "FairyWorldCraftingWorkBench", Gear = "GearEventWorkbench"}
  _o5102.FairyWishMutation = "Glimmering"
  _o5102.WorkbenchManager = require(_o5103.CraftingData.CraftingRecipeRegistry)
  _o5102.PlantTraits = require(_o5104.PlantTraitsData)
  _o5102.MutationHandler = require(_o5104.MutationHandler)
  _o5102.GardenManager = require(_o5104.GetFarm)
  _o5102.NotificationModule = require(_o5104.Notification)
  _o5102.EffectController = require(_o5104.EffectController.Libraries.Default)
  _o5102.CalculatePlantValue = require(_o5104.CalculatePlantValue)
  _o5102.BindToDestroy = require(_o5104.BindToDestroy)
  _o5102.DataService = require(_o5104.DataService)
  _o5102.AvailableSeeds = nil
  _o5102.AvailableEggs = nil
  _o5102.AvailableGears = nil
  _o5102.PlayerFarm = nil
  _o5102.PreviousFairies = {}
  _o5102.TrowelProperties = {RotationOffset = nil, OriginalPosition = nil, CurrentTool = nil, SelectedObject = nil, CollisionData = {}, AllowedObjects = {"FriendshipPot"}, IsOperationInProgress = false}
  _o5102.PlantProperties = {PreRenderConnection = nil, DirtVisualEffect = nil, IsPlanting = false, IsTouchDevice = false}
  function _o5102.RaycastFromScreen(_o5105, _o5106)
    if NonomyLibrary:ReturnFeatures()["Smart_Planting"].State then
      _o5102.PlantSeedRaycasts = RaycastParams.new()
      _o5102.PlantSeedRaycasts.FilterType = Enum.RaycastFilterType.Include
      _o5102.PlantSeedRaycasts.FilterDescendantsInstances = {_o5105:FindPlayerFarm():FindFirstChild("Plant_Locations"):GetChildren()}
    else
      _o5102.PlantSeedRaycasts = RaycastParams.new()
      _o5102.PlantSeedRaycasts.FilterType = Enum.RaycastFilterType.Exclude
      _o5102.PlantSeedRaycasts.FilterDescendantsInstances = {Services.Workspace:FindFirstChild("Dirt_VFX")}
    end
    local _o5107 = Services.Workspace.CurrentCamera:ViewportPointToRay(_o5106.X, _o5106.Y)
    local _o5108 = Services.Workspace:Raycast(_o5107.Origin, _o5107.Direction * 500, _o5102.PlantSeedRaycasts)
    if not _o5108 then
      return nil, nil
    else
      return _o5108.Instance, _o5108.Position
    end
  end
  function _o5102.IsValidPlantingSpot(_o5109, _o5110)
    return _o5110 and _o5110.Name == "Can_Plant"
  end
  function _o5102.IsPlayerOwnedPlot(_o5111, _o5112)
    local _o5113 = _o5112.Parent.Parent:FindFirstChild("Data")
    if _o5113 and _o5113:FindFirstChild("Owner") then
      return _o5113.Owner.Value == Utility:GetPlayer().Name
    end
  end
  function _o5102.ReturnTrowelSettings(_o5114)
    local _o5115, _o5116, _o5117, _o5118, _o5119, _o5120 = NonomyLibrary:ReturnFeatures()["Ignore_Grabbing_Restrictions"].State, NonomyLibrary:ReturnFeatures()["Ignore_Placement_Restrictions"].State, NonomyLibrary:ReturnFeatures()["Smart_Grab"].State, NonomyLibrary:ReturnFeatures()["Extended_Range"].State, NonomyLibrary:ReturnFeatures()["Instant_Placement"].State, NonomyLibrary:ReturnFeatures()["Extended_Range_Distance"]:GetValue()
    return {IgnoreGrabbingRestrictions = _o5115, IgnorePlacementRestrictions = _o5116, SmartGrab = _o5117, ExtendedRange = _o5118, InstantPlacement = _o5119, ExtendedRangeDistance = _o5120}
  end
  function _o5102.ReturnTrowelItems(_o5121, _o5122)
    if Maid.TrowelItems then
      return _o5122 and Maid.TrowelItems[_o5122] or Maid.TrowelItems
    end
    Maid.TrowelItems = {}
    for _o5123, _o5124 in pairs(Utility:GetPlayer().PlayerScripts:FindFirstChild("Trowel_Client"):GetChildren()) do
      Maid.TrowelItems[_o5124.Name] = _o5124
    end
    return _o5122 and Maid.TrowelItems[_o5122] or Maid.TrowelItems
  end
  function _o5102.CanMoveObject(_o5125, _o5126)
    local _o5127, _o5128 = _o5125:ReturnTrowelSettings(), _o5125.GardenManager(Utility:GetPlayer())
    if not _o5128 then
      return false
    end
    if not _o5127.IgnoreGrabbingRestrictions and not _o5126:IsDescendantOf(_o5128) then
      return false
    end
    local _o5129, _o5130, _o5131 = _o5126:HasTag("Growable"), _o5126.Parent.Name == "Fruits", _o5126:HasTag("PlaceableObject")
    if _o5131 then
      _o5131 = _o5126.Parent.Name == "Objects_Physical"
    end
    if _o5127.IgnoreGrabbingRestrictions then
      return true
    end
    return _o5129 and not _o5130 and true or (_o5131 and table.find(_o5125.TrowelProperties.AllowedObjects, _o5126.Name) and true or false)
  end
  function _o5102.GetObjectUnderMouse(_o5132, _o5133)
    local _o5134, _o5135, _o5136 = _o5132:ReturnTrowelSettings(), Services.Workspace.CurrentCamera:ViewportPointToRay(_o5133.X, _o5133.Y), RaycastParams.new()
    _o5136.FilterType = Enum.RaycastFilterType.Exclude
    _o5136.FilterDescendantsInstances = {Services.CollectionService:GetTagged("ShovelIgnore")}
    local _o5137 = _o5134.ExtendedRange and _o5134.ExtendedRangeDistance or 500
    local _o5138 = Services.Workspace:Raycast(_o5135.Origin, _o5135.Direction * _o5137, _o5136)
    if _o5138 and _o5138.Instance then
      local _o5139 = _o5138.Instance:FindFirstAncestorOfClass("Model")
      if _o5134.SmartGrab and _o5139 then
        if _o5139.Parent.Name == "Fruits" then
          return _o5139.Parent.Parent
        end
      end
      return _o5139
    end
  end
  function _o5102.GetPlantLocation(_o5140, _o5141)
    local _o5142, _o5143, _o5144 = _o5140:ReturnTrowelSettings(), Services.Workspace.CurrentCamera:ViewportPointToRay(_o5141.X, _o5141.Y), RaycastParams.new()
    _o5144.FilterType = Enum.RaycastFilterType.Include
    _o5144.FilterDescendantsInstances = {_o5140.GardenManager(Utility:GetPlayer()).Important.Plant_Locations:GetChildren()}
    local _o5145 = _o5142.ExtendedRange and _o5142.ExtendedRangeDistance or 500
    local _o5146 = Services.Workspace:Raycast(_o5143.Origin, _o5143.Direction * _o5145, _o5144)
    if _o5146 and _o5146.Instance then
      return _o5146
    end
  end
  function _o5102.RotateObject(_o5147)
    if _o5147.TrowelProperties.SelectedObject then
      _o5147.TrowelProperties.RotationOffset = _o5147.TrowelProperties.RotationOffset * CFrame.Angles(0, 0.78539816339744828, 0)
    end
  end
  function _o5102.CancelOperation(_o5148)
    if _o5148.TrowelProperties.SelectedObject and (not _o5148.TrowelProperties.IsOperationInProgress and _o5148.TrowelProperties.CurrentTool) then
      local _o5149 = _o5148.TrowelProperties.SelectedObject
      _o5148.TrowelProperties.SelectedObject = nil
      _o5149:PivotTo(_o5148.TrowelProperties.OriginalPosition)
      Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("TrowelRemote"):InvokeServer("Cancel", _o5148.TrowelProperties.CurrentTool, _o5149)
      _o5148.NotificationModule:CreateNotification((("Canceled moving %*!"):format(_o5149.Name)))
      for _o5150, _o5151 in _o5148.TrowelProperties.CollisionData or {} do
        _o5151.Instance.CanCollide = _o5151.CanCollide
        _o5151.Instance.CanQuery = _o5151.CanQuery
      end
      _o5148.TrowelProperties.CollisionData = {}
      _o5148:ReturnTrowelItems("Highlight").Adornee = nil
      local _o5152 = Utility:GetPlayer().Character:FindFirstChildOfClass("Humanoid")
      if _o5152 then
        _o5152:UnequipTools()
      end
    end
  end
  function _o5102.HandleClick(_o5153, _o5154, _o5155)
    if Utility:GetCharacter() then
      local _o5156 = Utility:GetCharacter():FindFirstChildOfClass("Tool")
      local _o5157 = _o5156 and _o5156.Name:match("Trowel")
      if _o5157 and _o5156 and not _o5155 then
        if _o5153.TrowelProperties.IsOperationInProgress then
          _o5153.NotificationModule:CreateNotification("Please wait before trying again!")
          return
        else
          local _o5158 = _o5154 or Services.UserInputService:GetMouseLocation()
          if _o5153.TrowelProperties.SelectedObject then
            local _o5159 = _o5153:GetPlantLocation(_o5158)
            if _o5159 and _o5159.Instance.Name == "Can_Plant" then
              local _o5160 = RaycastParams.new()
              _o5160.FilterType = Enum.RaycastFilterType.Include
              _o5160.FilterDescendantsInstances = {_o5153.GardenManager(Utility:GetPlayer()).Important.Plants_Physical:GetChildren()}
              local _o5161 = _o5153:ReturnTrowelSettings()
              local _o5162 = _o5161.IgnorePlacementRestrictions
              if not Services.Workspace:Raycast(_o5159.Position + Vector3.new(0, 20, 0), Vector3.new(0, -25, 0), _o5160) or _o5162 then
                _o5153:ReturnTrowelItems("Highlight").Adornee = nil
                _o5153.TrowelProperties.IsOperationInProgress = true
                task.spawn(function()
                  local _o5163, _o5164, _o5165 = CFrame.new(_o5159.Position) * CFrame.new(0, 3, 0) * _o5153.TrowelProperties.RotationOffset, CFrame.new(_o5159.Position.X, _o5153.TrowelProperties.OriginalPosition.Y, _o5159.Position.Z) * _o5153.TrowelProperties.RotationOffset, _o5153.TrowelProperties.SelectedObject
                  _o5165:PivotTo(_o5163)
                  if _o5161.InstantPlacement then
                    _o5165:PivotTo(_o5164)
                  else
                    local _o5166 = 0
                    while _o5166 < 0.14999999999999999 do
                      _o5166 = _o5166 + Services.RunService.Heartbeat:Wait()
                      _o5165:PivotTo(_o5163:Lerp(_o5164, Services.TweenService:GetValue(_o5166 / 0.10000000000000001, Enum.EasingStyle.Quad, Enum.EasingDirection.In)))
                    end
                  end
                  Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("TrowelRemote"):InvokeServer("Place", _o5153.TrowelProperties.CurrentTool, _o5165, _o5164)
                  _o5153.NotificationModule:CreateNotification((("Successfully moved %*!"):format(_o5165.Name)))
                  if _o5153.EffectController then
                    _o5153.EffectController:SetScale(_o5153.EffectController:CreateEffect({["Object"] = _o5153:ReturnTrowelItems("Place"), ["Emit"] = true, ["Position"] = _o5159.Position, ["DebrisTime"] = 1}), 3, {})
                    _o5153.EffectController:PlaySound(_o5153:ReturnTrowelItems("PlantTrowel"), Services.Workspace.CurrentCamera)
                  end
                  _o5153.TrowelProperties.IsOperationInProgress = false
                end)
                for _o5167, _o5168 in _o5153.TrowelProperties.CollisionData or {} do
                  _o5168.Instance.CanCollide = _o5168.CanCollide
                  _o5168.Instance.CanQuery = _o5168.CanQuery
                end
                _o5153.TrowelProperties.CollisionData = {}
                _o5153.TrowelProperties.SelectedObject = nil
              end
            else
              _o5153.NotificationModule:CreateNotification("Can't place here!")
              return
            end
          else
            local _o5169 = _o5153:GetObjectUnderMouse(_o5158)
            if _o5169 then
              if _o5153:CanMoveObject(_o5169) then
                if _o5153.TrowelProperties.CurrentTool and _o5153.TrowelProperties.CurrentTool.Name then
                  _o5153.TrowelProperties.IsOperationInProgress = true
                  Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("TrowelRemote"):InvokeServer("Pickup", _o5153.TrowelProperties.CurrentTool, _o5169)
                  _o5153.TrowelProperties.IsOperationInProgress = false
                  _o5153.NotificationModule:CreateNotification((("Picked up %*!"):format(_o5169.Name)))
                  _o5153.TrowelProperties.OriginalPosition = _o5169:GetPivot()
                  _o5153.TrowelProperties.RotationOffset = _o5153.TrowelProperties.OriginalPosition.Rotation
                  for _o5170, _o5171 in _o5169:GetDescendants() do
                    if _o5171:IsA("BasePart") then
                      local _o5172 = {["Instance"] = _o5171, ["CanCollide"] = _o5171.CanCollide, ["CanQuery"] = _o5171.CanQuery}
                      table.insert(_o5153.TrowelProperties.CollisionData, _o5172)
                      _o5171.CanCollide = false
                      _o5171.CanQuery = false
                    end
                  end
                  _o5153.TrowelProperties.SelectedObject = _o5169
                else
                  _o5153.NotificationModule:CreateNotification("Trowel not detected, please try again or report if this is an error!")
                end
              else
                _o5153.NotificationModule:CreateNotification("Can't move this!")
                return
              end
            else
              return
            end
          end
        end
      end
    end
  end
  function _o5102.SetupInputConnection(_o5173)
    if Maid.InputConnection then
      Maid.InputConnection:Disconnect()
    end
    if Services.UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
      Maid.InputConnection = Services.UserInputService.TouchTapInWorld:Connect(function(_o5174, _o5175)
        if not _o5175 then
          _o5173:HandleClick(_o5174)
        end
      end)
    else
      Maid.InputConnection = Utility:GetPlayer():GetMouse().Button1Down:Connect(function()
        _o5173:HandleClick()
      end)
    end
  end
  function _o5102.UpdateUIForInputType(_o5176)
    local _o5177 = Utility:GetUserInterface():FindFirstChild("Trowel_Client")
    if not _o5177 then
      return
    end
    local _o5178 = _o5177:FindFirstChild("Frame")
    if not _o5178 then
      return
    end
    local _o5179, _o5180 = _o5178.RotateFrame:WaitForChild("Rotate"), _o5178.CancelFrame:WaitForChild("Cancel")
    local _o5181, _o5182, _o5183, _o5184 = _o5179:FindFirstChild("TextLabel"), _o5180:FindFirstChild("TextLabel"), _o5178.RotateFrame.RotateBG, _o5178.CancelFrame.CancelBG
    local _o5185, _o5186 = _o5183:FindFirstChild("RotateIcon"), _o5184:FindFirstChild("CancelIcon")
    if _o5181 and _o5182 then
      if _o5185 and _o5186 then
        local _o5187, _o5188 = Services.UserInputService.TouchEnabled, Services.UserInputService.GamepadEnabled
        if _o5187 then
          _o5181.Text = "Rotate"
          _o5182.Text = "Cancel"
          _o5185.Visible = false
          _o5186.Visible = false
        elseif _o5188 then
          local _o5189, _o5190 = Services.UserInputService:GetImageForKeyCode(Enum.KeyCode.DPadRight), Services.UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonB)
          _o5181.Text = "Rotate"
          _o5182.Text = "Cancel"
          if _o5189 then
            _o5185.Image = _o5189
            _o5183.Visible = true
          else
            _o5183.Visible = false
          end
          if _o5190 then
            _o5186.Image = _o5190
            _o5184.Visible = true
          else
            _o5184.Visible = false
          end
        else
          _o5181.Text = "[R] Rotate"
          _o5182.Text = "[C] Cancel"
          _o5183.Visible = false
          _o5184.Visible = false
        end
      end
    end
  end
  function _o5102.SetupToolConnections(_o5191)
    Maid.IsSetup = false
    while not Maid.IsSetup do
      local _o5192 = Utility:GetCharacter():FindFirstChildOfClass("Tool")
      local _o5193 = _o5192 and _o5192.Name:match("Trowel")
      local _o5194 = _o5193 and _o5192
      if Utility:GetCharacter() and _o5194 then
        _o5194.Equipped:Connect(function()
          if _o5191.ProximityPromptController then
            _o5191.ProximityPromptController:AddDisabler("Trowel")
          end
          Maid.KeyInputConnection = Services.UserInputService.InputBegan:Connect(function(_o5195, _o5196)
            if _o5196 then
              return
            elseif _o5195.KeyCode == Enum.KeyCode.R or _o5195.KeyCode == Enum.KeyCode.DPadRight then
              if _o5191.TrowelProperties.SelectedObject then
                _o5191.TrowelProperties.RotationOffset = _o5191.TrowelProperties.RotationOffset * CFrame.Angles(0, 0.78539816339744828, 0)
              end
            elseif _o5195.KeyCode == Enum.KeyCode.C or _o5195.KeyCode == Enum.KeyCode.ButtonB then
              _o5191:CancelOperation()
            end
          end)
        end)
        _o5194.Unequipped:Connect(function()
          if _o5191.ProximityPromptController then
            _o5191.ProximityPromptController:RemoveDisabler("Trowel")
          end
          _o5191:CancelOperation()
          if Maid.KeyInputConnection then
            Maid.KeyInputConnection:Disconnect()
            Maid.KeyInputConnection = nil
          end
        end)
        _o5194.Destroying:Once(function()
          _o5191:SetupToolConnections()
        end)
        Maid.IsSetup = true
      end
      task.wait(0.10000000000000001)
    end
  end
  function _o5102.GetAvailableItems(_o5197, _o5198)
    local _o5199 = {}
    for _o5200, _o5201 in pairs(_o5198) do
      if _o5201.StockChance and _o5201.StockChance > 0 then
        table.insert(_o5199, _o5200)
      end
    end
    return _o5199
  end
  function _o5102.IsPlantMutated(_o5202, _o5203, _o5204)
    if not _o5202.MutationHandler:CanBeMutated(_o5203) then
      return false
    end
    local _o5205 = _o5202.MutationHandler:GetPlantMutations(_o5203)
    if typeof(_o5204) == "table" then
      for _o5206, _o5207 in _o5205 do
        for _o5208, _o5209 in _o5204 do
          if _o5207.Name == _o5209 then
            return true
          end
        end
      end
    elseif typeof(_o5204) == "string" then
      for _o5210, _o5211 in _o5205 do
        if _o5211.Name == _o5204 then
          return true
        end
      end
    end
    return false
  end
  function _o5102.GetMutations(_o5212)
    local _o5213 = {}
    for _o5214 in pairs(_o5212.VariantsEnums) do
      if _o5214 ~= "Normal" then
        table.insert(_o5213, _o5214)
      end
    end
    for _o5215, _o5216 in pairs(_o5212.MutationHandler:GetMutations()) do
      table.insert(_o5213, _o5216.Name)
    end
    return _o5213
  end
  function _o5102.GetPlants(_o5217)
    local _o5218 = {}
    for _o5219, _o5220 in pairs(_o5102.PlantTraits) do
      if type(_o5220) == "table" and _o5219 ~= "HasTrait" then
        for _o5221 in pairs(_o5220) do
          _o5218[_o5221] = true
        end
      end
    end
    for _o5222, _o5223 in pairs(_o5217.SeedData) do
      _o5218[_o5222] = true
    end
    local _o5224 = {}
    for _o5225 in pairs(_o5218) do
      table.insert(_o5224, _o5225)
    end
    table.sort(_o5224)
    return _o5224
  end
  function _o5102.GetBeanstalkPlants(_o5226)
    local _o5227, _o5228 = _o5226:ReturnCurrentBeanstalkRequirement(), {}
    for _o5229, _o5230 in pairs(_o5102.PlantTraits.Traits) do
      if _o5229 == _o5227 then
        table.insert(_o5228, _o5230)
      end
    end
    return _o5228
  end
  function _o5102.ShouldPickupPlant(_o5231, _o5232, _o5233, _o5234, _o5235, _o5236, _o5237)
    local _o5238, _o5239 = _o5232:FindFirstChild("Weight"), _o5232:FindFirstChild("Grow")
    if not _o5238 or not _o5239 then
      return false
    end
    local _o5240 = _o5239:FindFirstChild("Age")
    if not _o5240 then
      return false
    end
    if _o5238.Value < _o5233 or _o5240.Value < _o5234 then
      return false
    end
    if _o5237 and typeof(_o5237) == "table" then
      local _o5241 = false
      for _o5242, _o5243 in pairs(_o5237) do
        if _o5243 == _o5232.Name then
          _o5241 = true
          break
        end
      end
      if not _o5241 then
        return false
      end
    elseif _o5237 then
      if _o5237 ~= _o5232.Name then
        return false
      end
    end
    if _o5235 then
      return _o5231:IsPlantMutated(_o5232, _o5236)
    end
    return true
  end
  function _o5102.ShouldEquipSeed(_o5244, _o5245)
    local _o5246 = Utility:OptionSelected(NonomyLibrary:ReturnFeatures()["Plant_Equip_Choices"]:GetOptions())
    if typeof(_o5246) == "table" then
      for _o5247, _o5248 in pairs(_o5246) do
        if _o5245.Name:find(_o5248) then
          return true
        end
      end
      return false
    else
      if _o5245.Name:find(_o5246) then
        return true
      end
      return false
    end
  end
  function _o5102.FindPlayerFarm(_o5249)
    for _o5250, _o5251 in pairs(Services.Workspace:FindFirstChild("Farm"):GetDescendants()) do
      if _o5251.Name == "Owner" and _o5251.Value == Utility:GetPlayer().Name then
        _o5249.PlayerFarm = _o5251.Parent.Parent
        return _o5249.PlayerFarm
      end
    end
    return nil
  end
  function _o5102.GetPlayerFarm(_o5252)
    if not _o5252.PlayerFarm then
      _o5252:FindPlayerFarm()
    end
    return _o5252.PlayerFarm
  end
  function _o5102.GetModuleFarm(_o5253)
    return _o5253.GardenManager(Utility:GetPlayer())
  end
  function _o5102.GetRandomPlantLocationPosition(_o5254)
    local _o5255 = _o5254:GetPlayerFarm()
    if not _o5255 or not _o5255:FindFirstChild("Plant_Locations") then
      return nil
    end
    local _o5256 = _o5255.Plant_Locations:GetChildren()
    if #_o5256 == 0 then
      return nil
    end
    local _o5257 = _o5256[math.random(1, #_o5256)]
    if _o5257 and _o5257:IsA("Part") then
      local _o5258, _o5259, _o5260 = NonomyLibrary:ReturnFeatures()["Cycle_Padding"]:GetValue() or 0.10000000000000001, _o5257.Size, _o5257.Position
      local _o5261, _o5262 = math.floor(_o5259.X / _o5258), math.floor(_o5259.Z / _o5258)
      local _o5263, _o5264 = math.random(0, _o5261), math.random(0, _o5262)
      local _o5265, _o5266, _o5267 = _o5260.X - _o5259.X / 2 + _o5263 * _o5258, _o5260.Z - _o5259.Z / 2 + _o5264 * _o5258, _o5260.Y + _o5259.Y / 2 + 5
      return Vector3.new(_o5265, _o5267, _o5266)
    end
    return nil
  end
  function _o5102.GetPhysicalPlants(_o5268)
    local _o5269 = _o5268:GetPlayerFarm()
    if not _o5269 or not _o5269:FindFirstChild("Plants_Physical") then
      return {}
    end
    return _o5269.Plants_Physical:GetChildren()
  end
  function _o5102.ReturnCurrentBeanstalkRequirement(_o5270)
    local _o5271 = workspace.BeanstalkEvent:FindFirstChild("BeanstalkBubblePart", true)
    if not _o5271 then
      return nil
    end
    local _o5272 = _o5271.BeanstalkBillboard.BG.TraitTextLabel.Text
    local _o5273 = _o5272:gsub("<.->", "")
    local _o5274 = _o5273:gsub("looking for%s+", "")
    local _o5275 = _o5274:match("(.+)%s+Plants")
    return _o5275
  end
  function _o5102.GetAllPhysicalFruits(_o5276)
    local _o5277 = _o5276:GetPlayerFarm()
    if not _o5277 or not _o5277:FindFirstChild("Plants_Physical") then
      return {}
    end
    local _o5278 = {}
    for _o5279, _o5280 in pairs(_o5277.Plants_Physical:GetChildren()) do
      if _o5280:FindFirstChild("Fruits") and #_o5280.Fruits:GetChildren() > 0 then
        for _o5281, _o5282 in pairs(_o5280.Fruits:GetChildren()) do
          table.insert(_o5278, _o5282)
        end
      else
        table.insert(_o5278, _o5280)
      end
    end
    return _o5278
  end
  function _o5102.GetPhysicalFruit(_o5283, _o5284)
    local _o5285 = _o5283:GetPlayerFarm()
    if not _o5285 or not _o5285:FindFirstChild("Plants_Physical") then
      return {}
    end
    local _o5286 = {}
    local function _o5287(_o5288)
      if type(_o5284) == "table" then
        for _o5289, _o5290 in ipairs(_o5284) do
          if _o5288 == _o5290 then
            return true
          end
        end
        return false
      else
        return _o5288 == _o5284
      end
    end
    for _o5291, _o5292 in pairs(_o5285.Plants_Physical:GetChildren()) do
      if _o5287(_o5292.Name) and _o5292:FindFirstChild("Fruits") and #_o5292.Fruits:GetChildren() > 0 then
        for _o5293, _o5294 in pairs(_o5292.Fruits:GetChildren()) do
          table.insert(_o5286, _o5294)
        end
      end
    end
    return _o5286
  end
  function _o5102.ReturnAllPlantsWithMutation(_o5295, _o5296)
    local _o5297, _o5298 = _o5295:GetAllPhysicalFruits(), {}
    for _o5299, _o5300 in pairs(_o5297) do
      if _o5300 and _o5300:GetAttribute(_o5296) then
        table.insert(_o5298, _o5300)
      end
    end
    return _o5298
  end
  function _o5102.ReturnPlantWithMutation(_o5301, _o5302, _o5303, _o5304)
    local _o5305, _o5306 = _o5301:GetAllPhysicalFruits(), {}
    for _o5307, _o5308 in pairs(_o5305) do
      if _o5308 and _o5308.Name == _o5302 and _o5308:GetAttribute(_o5303) then
        if _o5304 then
          return _o5308
        end
        table.insert(_o5306, _o5308)
      end
    end
    return false
  end
  function _o5102.PlantSeed(_o5309, _o5310, _o5311)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("Plant_RE"):FireServer(_o5310, _o5311)
  end
  function _o5102.GetProximityPrompt(_o5312, _o5313)
    for _o5314, _o5315 in pairs(_o5313:GetDescendants()) do
      if _o5315:IsA("ProximityPrompt") then
        return _o5315
      end
    end
    return nil
  end
  function _o5102.PickupPlant(_o5316, _o5317)
    local _o5318 = _o5316:GetProximityPrompt(_o5317)
    if _o5318 then
      fireproximityprompt(_o5318)
      return true
    end
    return false
  end
  function _o5102.LoadAvailableSeeds(_o5319)
    if not _o5319.AvailableSeeds then
      _o5319.AvailableSeeds = _o5319:GetAvailableItems(_o5319.SeedShop)
    end
    return _o5319.AvailableSeeds
  end
  function _o5102.LoadAvailableEggs(_o5320)
    if not _o5320.AvailableEggs then
      _o5320.AvailableEggs = {}
      for _o5321, _o5322 in pairs(_o5320.EggShop) do
        if _o5322.StockChance and _o5322.StockChance > 0 then
          table.insert(_o5320.AvailableEggs, _o5322.EggName)
        end
      end
    end
    return _o5320.AvailableEggs
  end
  function _o5102.LoadAvailableGears(_o5323)
    if not _o5323.AvailableGears then
      _o5323.AvailableGears = _o5323:GetAvailableItems(_o5323.GearShopStock)
    end
    return _o5323.AvailableGears
  end
  function _o5102.GetSeedTools(_o5324)
    local _o5325, _o5326, _o5327 = Utility:GetCharacter(), Utility:GetPlayer().Backpack, {}
    if _o5325 then
      for _o5328, _o5329 in pairs(_o5325:GetChildren()) do
        if _o5329:IsA("Tool") and _o5329.Name:find("Seed") then
          table.insert(_o5327, _o5329)
        end
      end
    end
    if _o5326 then
      for _o5330, _o5331 in pairs(_o5326:GetChildren()) do
        if _o5331:IsA("Tool") and _o5331.Name:find("Seed") then
          table.insert(_o5327, _o5331)
        end
      end
    end
    return _o5327
  end
  function _o5102.GetCurrentSeedTool(_o5332)
    local _o5333 = Utility:GetCharacter()
    if not _o5333 then
      return nil
    end
    local _o5334, _o5335 = _o5332.ItemTypeEnums["Seed"], _o5333:FindFirstChildOfClass("Tool")
    if _o5335 and _o5335:GetAttribute("b") == _o5334 then
      return _o5335
    end
    return nil
  end
  function _o5102.GetPlayerStats(_o5336)
    local _o5337, _o5338 = {Money = 0, Level = 1, Experience = 0}, _o5336.DataService:GetData()
    if _o5338 and _o5338.Sheckles then
      _o5337.Money = _o5338.Sheckles
    end
    if Utility:GetPlayer():FindFirstChild("leaderstats") then
      local _o5339 = Utility:GetPlayer().leaderstats
      if _o5339:FindFirstChild("Level") then
        _o5337.Level = _o5339.Level.Value
      end
      if _o5339:FindFirstChild("Experience") then
        _o5337.Experience = _o5339.Experience.Value
      end
    end
    return _o5337
  end
  function _o5102.GetSeedStock(_o5340, _o5341)
    local _o5342 = _o5340.DataService:GetData().SeedStocks
    local _o5343 = _o5342 and _o5342.Shop and _o5342.Shop.Stocks
    if not _o5343 or not _o5343[_o5341] then
      return 0
    end
    return _o5343[_o5341].Stock
  end
  function _o5102.GetSeedPrice(_o5344, _o5345)
    local _o5346 = _o5344.SeedShop[_o5345]
    return _o5346 and _o5346.Price or math.huge
  end
  function _o5102.GetGearPrice(_o5347, _o5348)
    local _o5349 = _o5347.GearShopStock[_o5348]
    return _o5349 and _o5349.Price or math.huge
  end
  function _o5102.GetEggPrice(_o5350, _o5351)
    for _o5352, _o5353 in pairs(_o5350.EggShop) do
      if _o5353.EggName == _o5351 then
        return _o5353.Price
      end
    end
    return math.huge
  end
  function _o5102.BuySeed(_o5354, _o5355)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("BuySeedStock"):FireServer("Shop", _o5355)
  end
  function _o5102.BuyGear(_o5356, _o5357)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("BuyGearStock"):FireServer(_o5357)
  end
  function _o5102.BuyEgg(_o5358, _o5359)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("BuyPetEgg"):FireServer(_o5359)
  end
  function _o5102.GetEggLocations(_o5360)
    return Services.Workspace:FindFirstChild("NPCS"):FindFirstChild("Pet Stand"):FindFirstChild("EggLocations")
  end
  function _o5102.SellInventory(_o5361)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("Sell_Inventory"):FireServer()
  end
  function _o5102.SellItem(_o5362)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("Sell_Item"):FireServer()
  end
  function _o5102.SellPet(_o5363)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("SellPet_RE"):FireServer(unpack({Instance.new("Tool", nil)}))
  end
  function _o5102.GetSellPosition(_o5364)
    return Services.Workspace.Tutorial_Points.Tutorial_Point_2.CFrame
  end
  function _o5102.GetFarmStats(_o5365)
    local _o5366 = _o5365:GetPlayerFarm()
    if not _o5366 then
      return nil
    end
    local _o5367 = {TotalPlants = 0, ReadyPlants = 0, GrowingPlants = 0, EmptySpots = 0}
    if _o5366:FindFirstChild("Plants_Physical") then
      for _o5368, _o5369 in pairs(_o5366.Plants_Physical:GetChildren()) do
        if _o5369:IsA("Model") then
          _o5367.TotalPlants = _o5367.TotalPlants + 1
          if _o5369:FindFirstChild("Weight") and _o5369.Weight.Value > 0 then
            _o5367.ReadyPlants = _o5367.ReadyPlants + 1
          else
            _o5367.GrowingPlants = _o5367.GrowingPlants + 1
          end
        end
      end
    end
    return _o5367
  end
  function _o5102.GenerateGridPositions(_o5370, _o5371, _o5372)
    local _o5373, _o5374 = _o5370:GetPlayerFarm(), {}
    if not _o5373 or not _o5373:FindFirstChild("Plant_Locations") then
      return _o5374
    end
    local _o5375 = _o5373.Plant_Locations:GetChildren()
    for _o5376, _o5377 in pairs(_o5375) do
      if _o5377:IsA("Part") then
        local _o5378, _o5379 = _o5377.Size, _o5377.Position
        _o5374[_o5376] = {}
        local _o5380, _o5381 = math.floor(_o5378.X / _o5371), math.floor(_o5378.Z / _o5371)
        for _o5382 = 0, _o5380, _o5372 do
          for _o5383 = 0, _o5381 do
            local _o5384, _o5385, _o5386 = _o5379.X - _o5378.X / 2 + _o5382 * _o5371, _o5379.Z - _o5378.Z / 2 + _o5383 * _o5371, _o5379.Y + _o5378.Y / 2 + 5
            table.insert(_o5374[_o5376], Vector3.new(_o5384, _o5386, _o5385))
          end
        end
      end
    end
    return _o5374
  end
  function _o5102.TeleportToGarden(_o5387)
    local _o5388 = _o5387:GetPlayerFarm()
    Utility:GetCharacter():PivotTo(CFrame.new(_o5388.Parent["Spawn_Point"].Position))
  end
  function _o5102.SortInventoryByWeight(_o5389)
    local _o5390, _o5391 = Utility:GetPlayer().Backpack, {}
    for _o5392, _o5393 in pairs(_o5390:GetChildren()) do
      if _o5393:IsA("Tool") and _o5393:FindFirstChild("Weight") then
        table.insert(_o5391, {Tool = _o5393, Weight = _o5393.Weight.Value})
      end
    end
    table.sort(_o5391, function(_o5394, _o5395)
      return _o5394.Weight > _o5395.Weight
    end)
    return _o5391
  end
  function _o5102.SortInventoryByType(_o5396)
    local _o5397, _o5398 = Utility:GetPlayer().Backpack, {Seeds = {}, Holdable = {}, Other = {}}
    for _o5399, _o5400 in pairs(_o5397:GetChildren()) do
      if _o5400:IsA("Tool") then
        local _o5401 = _o5400:GetAttribute("b")
        if _o5401 == _o5396.ItemTypeEnums["Seed"] then
          table.insert(_o5398.Seeds, _o5400)
        elseif _o5401 == _o5396.ItemTypeEnums["Holdable"] then
          table.insert(_o5398.Holdable, _o5400)
        else
          table.insert(_o5398.Other, _o5400)
        end
      end
    end
    return _o5398
  end
  function _o5102.GetInventoryStats(_o5402)
    local _o5403, _o5404 = Utility:GetPlayer().Backpack, {TotalItems = 0, FavoritedItems = 0, SeedCount = 0, HoldableCount = 0, TotalWeight = 0}
    for _o5405, _o5406 in pairs(_o5403:GetChildren()) do
      if _o5406:IsA("Tool") then
        _o5404.TotalItems = _o5404.TotalItems + 1
        if _o5406:GetAttribute("d") then
          _o5404.FavoritedItems = _o5404.FavoritedItems + 1
        end
        local _o5407 = _o5406:GetAttribute("b")
        if _o5407 == _o5402.ItemTypeEnums["Seed"] then
          _o5404.SeedCount = _o5404.SeedCount + 1
        elseif _o5407 == _o5402.ItemTypeEnums["Holdable"] then
          _o5404.HoldableCount = _o5404.HoldableCount + 1
          if _o5406:FindFirstChild("Weight") then
            _o5404.TotalWeight = _o5404.TotalWeight + _o5406.Weight.Value
          end
        end
      end
    end
    return _o5404
  end
  function _o5102.CalculateOptimalSelling(_o5408)
    local _o5409, _o5410, _o5411 = Utility:GetPlayer().Backpack, {}, 0
    for _o5412, _o5413 in pairs(_o5409:GetChildren()) do
      if _o5413:IsA("Tool") and _o5413:GetAttribute("b") == _o5408.ItemTypeEnums["Holdable"] and not _o5413:GetAttribute("d") then
        if _o5413:FindFirstChild("Weight") then
          local _o5414 = _o5408.CalculatePlantValue(_o5413)
          table.insert(_o5410, {Tool = _o5413, Value = _o5414})
          _o5411 = _o5411 + _o5414
        end
      end
    end
    return _o5410, _o5411
  end
  function _o5102.FavoriteItem(_o5415, _o5416)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("Favorite_Item"):FireServer(_o5416)
  end
  function _o5102.ShouldFavoriteItem(_o5417, _o5418, _o5419, _o5420)
    local _o5421 = false
    if _o5418:FindFirstChild("Weight") and _o5418.Weight.Value >= _o5419 then
      _o5421 = true
    end
    for _o5422, _o5423 in pairs(_o5420) do
      if _o5423 and _o5418.Name:find(_o5422) then
        _o5421 = true
        break
      end
    end
    return _o5421
  end
  function _o5102.GetPhysicalPets(_o5424)
    local _o5425, _o5426 = Services.Workspace:FindFirstChild("PetsPhysical"), {}
    if _o5425 then
      for _o5427, _o5428 in pairs(_o5425:GetChildren()) do
        if _o5428:IsA("Part") and _o5428:GetAttribute("OWNER") == Utility:GetPlayer().Name and _o5428:GetAttribute("UUID") then
          table.insert(_o5426, _o5428)
        end
      end
    end
    return _o5426
  end
  function _o5102.GetPetHunger(_o5429, _o5430)
    if not _o5430 then
      return
    end
    local _o5431 = _o5430:GetAttribute("UUID")
    local _o5432 = Utility:GetUserInterface():FindFirstChild(tostring(_o5431), true).Main.Bars.HungerBar.Bar_Actual
    if not _o5432 then
      return
    end
    return _o5432.Size.X.Scale
  end
  function _o5102.GetClosestPet(_o5433)
    local _o5434 = Utility:GetCharacter()
    if not _o5434 then
      return nil
    end
    local _o5435, _o5436, _o5437 = nil, math.huge, _o5433:GetPhysicalPets()
    for _o5438, _o5439 in pairs(_o5437) do
      local _o5440 = (_o5439:GetPivot().Position - _o5434:GetPivot().Position).Magnitude
      if _o5440 < _o5436 then
        _o5436 = _o5440
        _o5435 = _o5439
      end
    end
    return _o5435
  end
  function _o5102.FeedPet(_o5441, _o5442)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("ActivePetService"):FireServer("Feed", _o5442)
  end
  function _o5102.ShouldDeletePlant(_o5443, _o5444, _o5445, _o5446)
    local _o5447, _o5448, _o5449 = Services.CollectionService:HasTag(_o5444, "PlaceableObject"), Services.CollectionService:HasTag(_o5444, "Growable"), _o5444:FindFirstChild("Grow")
    if (not _o5447 or not _o5448) and not _o5449 then
      return false
    end
    if not _o5445 and _o5444:GetAttribute("Favorited") then
      return false
    elseif _o5445 then
      local _o5450 = _o5444:FindFirstChild("Fruits")
      if _o5450 then
        for _o5451, _o5452 in pairs(_o5450:GetChildren()) do
          if _o5452:GetAttribute("Favorited") then
            return false
          end
        end
      end
    end
    if _o5446 and typeof(_o5446) == "table" and #_o5446 > 0 then
      local _o5453 = false
      for _o5454, _o5455 in pairs(_o5446) do
        if string.find(string.lower(_o5444.Name), string.lower(_o5455)) then
          _o5453 = true
          break
        end
      end
      if not _o5453 then
        return false
      end
    elseif _o5446 and typeof(_o5446) == "string" then
      if not string.find(string.lower(_o5444.Name), string.lower(_o5446)) then
        return false
      end
    end
    return true
  end
  function _o5102.DeletePlant(_o5456, _o5457)
    local _o5458, _o5459 = Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("Remove_Item"), Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("DeleteObject")
    if not Utility:GetCharacter() or not Utility:GetCharacter():FindFirstChild("Shovel [Destroy Plants]") then
      return false
    end
    local _o5460 = _o5456:GetModuleFarm()
    if not _o5460 or not _o5457:IsDescendantOf(_o5460) then
      return false
    end
    if Services.CollectionService:HasTag(_o5457, "PlaceableObject") then
      _o5459:FireServer(_o5457)
      return true
    end
    _o5458:FireServer(_o5457)
    return true
  end
  function _o5102.EquipShovel(_o5461)
    local _o5462, _o5463 = Utility:GetPlayer().Backpack, Utility:GetCharacter()
    if not _o5462 or not _o5463 then
      return false
    end
    if _o5463:FindFirstChild("Shovel [Destroy Plants]") then
      return true
    end
    local _o5464 = _o5462:FindFirstChild("Shovel [Destroy Plants]")
    if not _o5464 then
      return false
    end
    Utility:GetHumanoid():EquipTool(_o5464)
    task.wait(0.5)
    return _o5463:FindFirstChild("Shovel [Destroy Plants]") ~= nil
  end
  function _o5102.ReturnWorkbenchCrafting(_o5465, _o5466, _o5467)
    if not _o5466 then
      return {}
    end
    local _o5468, _o5469 = {}, _o5465.WorkbenchManager.ItemRecipes
    for _o5470, _o5471 in pairs(_o5469) do
      if _o5471.MachineTypes then
        for _o5472, _o5473 in ipairs(_o5471.MachineTypes) do
          if _o5473 == _o5466 then
            if _o5467 then
              table.insert(_o5468, _o5470)
            else
              _o5468[_o5470] = _o5471
            end
            break
          end
        end
      end
    end
    return _o5468
  end
  function _o5102.ReturnRecipe(_o5474, _o5475)
    if not _o5475 then
      return nil
    end
    local _o5476 = _o5474.WorkbenchManager.ItemRecipes[_o5475]
    if not _o5476 or not _o5476.Inputs then
      return nil
    end
    local _o5477 = {}
    for _o5478, _o5479 in ipairs(_o5476.Inputs) do
      if _o5479.ItemData and _o5479.ItemData.ItemName then
        table.insert(_o5477, _o5479.ItemData.ItemName)
      end
    end
    return _o5477
  end
  function _o5102.GetRecipeData(_o5480, _o5481, _o5482)
    if not _o5482 or not _o5481 then
      return nil
    end
    local _o5483 = _o5480.WorkbenchManager.ItemRecipes[_o5482]
    if not _o5483 then
      return nil
    end
    if _o5483.MachineTypes then
      for _o5484, _o5485 in ipairs(_o5483.MachineTypes) do
        if _o5485 == _o5481 then
          return _o5483
        end
      end
    end
    return nil
  end
  function _o5102.CheckInventoryForItem(_o5486, _o5487, _o5488, _o5489)
    local _o5490, _o5491, _o5492 = Utility:GetUserBackpack(), _o5486.ItemTypeEnums[_o5487], {}
    for _o5493, _o5494 in _o5490:GetChildren() do
      if _o5494:GetAttribute("b") == _o5491 and _o5494.Name:find(_o5488) then
        table.insert(_o5492, _o5494)
      end
    end
    local function _o5495(_o5496)
      if not _o5489 and not _o5496:GetAttribute("d") then
        return true
      end
      if _o5496:GetAttribute("d") then
        return false
      end
      return _o5496:GetAttribute(_o5489) ~= nil
    end
    for _o5497, _o5498 in _o5492 do
      if _o5498.Name:find("^" .. _o5488) then
        local _o5499 = _o5498:GetAttribute("c")
        if _o5499 and _o5495(_o5498) then
          return {UUID = _o5499, ItemType = _o5487, ItemName = _o5488, Physical = _o5498}
        end
      end
    end
    for _o5500, _o5501 in _o5492 do
      local _o5502 = _o5501:GetAttribute("c")
      if _o5502 and _o5495(_o5501) then
        return {UUID = _o5502, ItemType = _o5487, ItemName = _o5488, Physical = _o5501}
      end
    end
    return nil
  end
  function _o5102.ClaimBench(_o5503, _o5504)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("CraftingGlobalObjectService"):FireServer(unpack({"Claim", _o5504.PhysicalBench, _o5504.RemoteBench, 1}))
  end
  function _o5102.SetBenchRecipe(_o5505, _o5506, _o5507)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("CraftingGlobalObjectService"):FireServer(unpack({"SetRecipe", _o5506.PhysicalBench, _o5506.RemoteBench, _o5507}))
  end
  function _o5102.InputSlotIndex(_o5508, _o5509, _o5510, _o5511)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("CraftingGlobalObjectService"):FireServer(unpack({"InputItem", _o5509.PhysicalBench, _o5509.RemoteBench, _o5510, _o5511}))
  end
  function _o5102.SubmitCraft(_o5512, _o5513)
    Services.ReplicatedStorage:WaitForChild("GameEvents"):WaitForChild("CraftingGlobalObjectService"):FireServer(unpack({"Craft", _o5513.PhysicalBench, _o5513.RemoteBench}))
  end
  function _o5102.ResolveRecipeInputs(_o5514, _o5515)
    if not _o5515 or not _o5515.Inputs then
      return nil
    end
    local _o5516 = {}
    for _o5517, _o5518 in pairs(_o5515.Inputs) do
      local _o5519 = _o5514:CheckInventoryForItem(_o5518.ItemType, _o5518.ItemData.ItemName)
      if not _o5519 then
        return nil
      end
      _o5516[_o5517] = {InputData = _o5518, Item = _o5519}
    end
    return _o5516
  end
  function _o5102.SubmitRecipeInputs(_o5520, _o5521, _o5522, _o5523)
    for _o5524, _o5525 in pairs(_o5522) do
      _o5520:InputSlotIndex(_o5521, _o5524, {ItemType = _o5525.InputData.ItemType, ItemData = {UUID = _o5525.Item.UUID or "{00000000-0000-0000-0000-000000000000}"}})
      task.wait(_o5523)
    end
  end
  function _o5102.GetFairyEventVisualsController(_o5526)
    if _o5526.FairyEventVisualsController then
      return _o5526.FairyEventVisualsController
    end
    local _o5527 = _o5104:FindFirstChild("FairyEventVisualsController", true)
    if not _o5527 then
      return nil
    end
    _o5526.FairyEventVisualsController = require(_o5527)
    return _o5526.FairyEventVisualsController
  end
  function _o5102.CheckForFairies(_o5528)
    local _o5529, _o5530 = Services.Workspace, {}
    for _o5531, _o5532 in pairs(_o5529:GetChildren()) do
      if _o5532:FindFirstChild("WingL") and _o5532:FindFirstChildWhichIsA("ProximityPrompt") then
        table.insert(_o5530, _o5532)
      end
    end
    return _o5530
  end
  function _o5102.InteractWithFairies(_o5533)
    local _o5534 = _o5533:CheckForFairies()
    if #_o5534 == 0 then
      return false
    end
    local _o5535 = {}
    for _o5536, _o5537 in pairs(_o5534) do
      if not table.find(_o5533.PreviousFairies, _o5537) then
        table.insert(_o5535, _o5537)
      end
    end
    if #_o5535 == 0 then
      return false
    end
    local _o5538 = _o5535[math.random(1, #_o5535)]
    table.insert(_o5533.PreviousFairies, _o5538)
    task.delay(10, function()
      local _o5539 = table.find(_o5533.PreviousFairies, _o5538)
      if _o5539 then
        table.remove(_o5533.PreviousFairies, _o5539)
      end
    end)
    local _o5540 = _o5538:FindFirstChildWhichIsA("ProximityPrompt")
    if _o5540 then
      fireproximityprompt(_o5540)
    end
  end
  function _o5102.StartTrowelSpoof(_o5541)
    if Maid.TrowelSpoofingConnection ~= nil then
      return
    end
    if Utility:GetPlayer().PlayerScripts:FindFirstChild("Trowel_Client") then
      Utility:GetPlayer().PlayerScripts:FindFirstChild("Trowel_Client").Enabled = false
    end
    local _o5542 = Utility:GetUserInterface():FindFirstChild("Trowel_Client")
    if not _o5542 then
      warn("Trowel_Client UI not found")
      return
    end
    Maid.TrowelSpoofingConnection = Services.RunService.RenderStepped:Connect(function()
      _o5542.Enabled = _o5541.TrowelProperties.SelectedObject ~= nil
      local _o5543 = Utility:GetCharacter():FindFirstChildWhichIsA("Tool")
      if not _o5543 or not _o5543.Name:match("Trowel") then
        if _o5541.TrowelProperties.SelectedObject then
          _o5541:CancelOperation()
        end
        _o5541:ReturnTrowelItems("Highlight").Adornee = nil
        return
      end
      _o5541.TrowelProperties.CurrentTool = _o5543
      if _o5543 then
        if not Maid.TrowelDestroyConnection then
          Maid.TrowelDestroyConnection = _o5543.Destroying:Once(function()
            if Maid.TrowelDestroyConnection then
              Maid.TrowelDestroyConnection:Disconnect()
              Maid.TrowelDestroyConnection = nil
            end
            _o5541:CancelOperation()
          end)
        end
        local _o5544 = Services.UserInputService:GetMouseLocation()
        if _o5541.TrowelProperties.SelectedObject then
          local _o5545 = _o5541:GetPlantLocation(_o5544)
          if _o5545 and _o5545.Position then
            _o5541.TrowelProperties.SelectedObject:PivotTo(CFrame.new(_o5545.Position) * CFrame.new(0, 3, 0) * _o5541.TrowelProperties.RotationOffset)
          else
            _o5541.TrowelProperties.SelectedObject:PivotTo(_o5541.TrowelProperties.OriginalPosition)
          end
        else
          local _o5546 = _o5541:GetObjectUnderMouse(_o5544)
          if _o5546 then
            if _o5541:CanMoveObject(_o5546) then
              if _o5541:ReturnTrowelItems("Highlight").Adornee ~= _o5546 then
                _o5541:ReturnTrowelItems("Highlight").FillTransparency = 1
                Services.TweenService:Create(_o5541:ReturnTrowelItems("Highlight"), TweenInfo.new(0.25), {["FillTransparency"] = 0.65000000000000002}):Play()
              end
              _o5541:ReturnTrowelItems("Highlight").Adornee = _o5546
            else
              _o5541:ReturnTrowelItems("Highlight").Adornee = nil
            end
          end
        end
      end
    end)
    local _o5547 = _o5542:FindFirstChild("Frame")
    if _o5547 then
      local _o5548, _o5549 = _o5547.CancelFrame:WaitForChild("Cancel"), _o5547.RotateFrame:WaitForChild("Rotate")
      _o5548.Activated:Connect(function()
        _o5541:CancelOperation()
      end)
      _o5549.Activated:Connect(function()
        _o5541:RotateObject()
      end)
    end
    _o5541:SetupInputConnection()
    _o5541:UpdateUIForInputType()
    Services.UserInputService.LastInputTypeChanged:Connect(function()
      _o5541:SetupInputConnection()
      _o5541:UpdateUIForInputType()
    end)
    task.spawn(function()
      _o5541:SetupToolConnections()
    end)
  end
  function _o5102.StartPlantSpoof(_o5550)
    local _o5551 = _o5550.ItemTypeEnums["Seed"]
    local function _o5552(_o5553)
      if _o5553:FindFirstChild("Seed Local Script") then
        _o5553:FindFirstChild("Seed Local Script").Enabled = false
      end
      local _o5554 = {}
      _o5554.Equipped = _o5553.Equipped:Connect(function()
        _o5550.PlantProperties.IsPlanting = false
        _o5550.PlantProperties.IsTouchDevice = Services.UserInputService:GetLastInputType() == Enum.UserInputType.Touch
        if Utility:GetPlayer():GetAttribute("AB_PlacementDirt") then
          _o5550:SetupDirtVisualEffect()
        end
        _o5550:SetupPlantingInputs()
      end)
      _o5554.Unequipped = _o5553.Unequipped:Connect(function()
        _o5550:CleanupPlantingConnections()
      end)
      _o5554.Destroying = _o5553.Destroying:Once(function()
        for _o5555, _o5556 in pairs(_o5554) do
          if _o5556 then
            _o5556:Disconnect()
          end
        end
        _o5550:CleanupPlantingConnections()
      end)
    end
    Utility:GetCharacter().ChildAdded:Connect(function(_o5557)
      if _o5557:IsA("Tool") and _o5557:GetAttribute("b") == _o5551 then
        _o5552(_o5557)
      end
    end)
    for _o5558, _o5559 in pairs(Utility:GetCharacter():GetChildren()) do
      if _o5559:IsA("Tool") and _o5559:GetAttribute("b") == _o5551 then
        _o5552(_o5559)
      end
    end
  end
  function _o5102.SetupDirtVisualEffect(_o5560)
    if _o5560.PlantProperties.PreRenderConnection then
      return
    end
    _o5560.PlantProperties.PreRenderConnection = Services.RunService.PreRender:Connect(function(_o5561)
      if _o5560.PlantProperties.IsTouchDevice then
        if _o5560.PlantProperties.DirtVisualEffect then
          _o5560.PlantProperties.DirtVisualEffect:Destroy()
          _o5560.PlantProperties.DirtVisualEffect = nil
        end
        return
      end
      local _o5562 = Services.UserInputService:GetMouseLocation()
      if not _o5560.PlantProperties.DirtVisualEffect then
        local _o5563 = Services.ReplicatedStorage.Dirt:Clone()
        _o5563.Position = Vector3.new(0, 0, 0)
        _o5563.Size = Vector3.new(0, 0, 0)
        _o5563.Parent = Services.Workspace.Dirt_VFX
        _o5560.PlantProperties.DirtVisualEffect = _o5563
      end
      local _o5564, _o5565 = _o5560:RaycastFromScreen(_o5562)
      local _o5566, _o5567, _o5568
      warn(_o5564.Name .. " was hit")
      if _o5560:IsValidPlantingSpot(_o5564) and _o5560:IsPlayerOwnedPlot(_o5564) then
        _o5566 = _o5565 - Vector3.new(0, 0.01, 0)
        _o5567 = 0
        _o5568 = Vector3.new(0.10000000000000001, 2, 2)
      else
        _o5566 = _o5560.PlantProperties.DirtVisualEffect.Position
        _o5567 = 1
        _o5568 = Vector3.new(0, 0, 0)
      end
      local _o5569 = _o5560.PlantProperties.DirtVisualEffect.Size
      _o5560.PlantProperties.DirtVisualEffect.Size = _o5568 + (_o5569 - _o5568) * math.exp(-16 * _o5561)
      local _o5570 = _o5560.PlantProperties.DirtVisualEffect.Transparency
      _o5560.PlantProperties.DirtVisualEffect.Transparency = _o5567 + (_o5570 - _o5567) * math.exp(-16 * _o5561)
      _o5560.PlantProperties.DirtVisualEffect.Position = _o5566
    end)
  end
  function _o5102.ReturnFairyOfferingRequirements(_o5571)
    local _o5572, _o5573 = Services.Workspace:FindFirstChild("FairyEvent"), {}
    if not _o5572 or not _o5572:FindFirstChild("WishFountain") then
      return _o5573
    end
    local _o5574 = _o5572.WishFountain
    for _o5575, _o5576 in pairs(_o5574:GetChildren()) do
      if _o5576.Name:find("Offering_") then
        local _o5577 = _o5576:FindFirstChild("SurfaceGui", true)
        if _o5577 then
          local _o5578 = _o5577:FindFirstChildWhichIsA("TextLabel")
          if _o5578 and _o5578.Text then
            local _o5579 = string.find(_o5578.Text, _o5571.FairyWishMutation)
            if _o5579 then
              local _o5580 = string.sub(_o5578.Text, _o5579 + #_o5571.FairyWishMutation)
              _o5580 = string.match(_o5580, "^%s*(.-)%s*$")
              if _o5580 then
                table.insert(_o5573, _o5580)
              end
            elseif string.find(_o5578.Text, "0/1") then
              local _o5581 = string.find(_o5578.Text, "0/1")
              local _o5582 = string.sub(_o5578.Text, _o5581 + 3)
              _o5582 = string.match(_o5582, "^%s*(.-)%s*$")
              if _o5582 and _o5582 ~= "" then
                table.insert(_o5573, _o5582)
              end
            end
          end
        end
      end
    end
    return _o5573
  end
  function _o5102.SetupPlantingInputs(_o5583)
    _o5583:CleanupPlantingInputs()
    local function _o5584(_o5585, _o5586)
      if _o5586 then
        return
      end
      if _o5583.PlantProperties.IsPlanting then
        return
      end
      local _o5587 = _o5583:GetCurrentSeedTool()
      if not _o5587 then
        _o5583.NotificationModule:CreateNotification("No seed tool equipped")
        return
      end
      local _o5588 = _o5587:GetAttribute("Quantity")
      if not _o5588 or _o5588 <= 0 then
        return
      end
      local _o5589, _o5590 = _o5583:RaycastFromScreen(_o5585)
      if not _o5589 then
        return
      end
      if not _o5583:IsValidPlantingSpot(_o5589) then
        return
      end
      if not _o5583:IsPlayerOwnedPlot(_o5589) then
        _o5583.NotificationModule:CreateNotification("This isn't your plot!")
        return
      end
      _o5583.PlantProperties.IsPlanting = true
      for _o5591, _o5592 in pairs(Services.Workspace.Click_Points:GetChildren()) do
        _o5592:Destroy()
      end
      _o5583:PlantSeed(_o5590, _o5587:GetAttribute("Seed"))
      task.wait()
      _o5583.PlantProperties.IsPlanting = false
    end
    Maid.PlantInputConnection = Utility:GetPlayer():GetMouse().Button1Down:Connect(function()
      _o5584(Services.UserInputService:GetMouseLocation(), false)
    end)
    Maid.PlantInputTypeConnection = Services.UserInputService.LastInputTypeChanged:Connect(function()
      _o5583.PlantProperties.IsTouchDevice = Services.UserInputService:GetLastInputType() == Enum.UserInputType.Touch
      _o5583:SetupPlantingInputs()
    end)
  end
  function _o5102.CleanupPlantingInputs(_o5593)
    if Maid.PlantInputConnection then
      Maid.PlantInputConnection:Disconnect()
      Maid.PlantInputConnection = nil
    end
    if Maid.PlantInputTypeConnection then
      Maid.PlantInputTypeConnection:Disconnect()
      Maid.PlantInputTypeConnection = nil
    end
  end
  function _o5102.CleanupPlantingConnections(_o5594)
    _o5594:CleanupPlantingInputs()
    if _o5594.PlantProperties.PreRenderConnection then
      _o5594.PlantProperties.PreRenderConnection:Disconnect()
      _o5594.PlantProperties.PreRenderConnection = nil
    end
    if _o5594.PlantProperties.DirtVisualEffect then
      _o5594.PlantProperties.DirtVisualEffect:Destroy()
      _o5594.PlantProperties.DirtVisualEffect = nil
    end
  end
  function _o5102.Initialize(_o5595)
    _o5595:StartPlantSpoof()
    _o5595:StartTrowelSpoof()
  end
  _o5102:LoadAvailableSeeds()
  _o5102:LoadAvailableEggs()
  _o5102:LoadAvailableGears()
  _o5102:FindPlayerFarm()
  function _o5102.CreateAntiGravity(_o5596, _o5597)
    Utility:KillMaidInstance("BodyPosition")
    local _o5598 = Instance.new("BodyPosition")
    _o5598.MaxForce = Vector3.new(0, math.huge, 0)
    _o5598.P = 10000
    _o5598.D = 1000
    _o5598.Position = Vector3.new(0, _o5597.Position.Y, 0)
    _o5598.Parent = _o5597
    Maid.BodyPosition = _o5598
    return _o5598
  end
  function _o5102.RefreshGridPositions(_o5599)
    local _o5600, _o5601 = NonomyLibrary:ReturnFeatures()["Cycle_Padding"]:GetValue() or 0.10000000000000001, NonomyLibrary:ReturnFeatures()["Grid_Skip"]:GetValue() or 1
    _o5102.GridPositionsByLocation = _o5102:GenerateGridPositions(_o5600, _o5601)
    _o5102.LastGridSpacing = _o5600
    _o5102.LastGridSkip = _o5601
  end
  function _o5102.TriggerFairyRing(_o5602, _o5603)
    local _o5604 = _o5603:FindFirstChild("InteractionBox")
    local _o5605 = _o5604 and _o5604:FindFirstChildWhichIsA("ProximityPrompt")
    if not _o5605 then
      return false
    end
    fireproximityprompt(_o5605)
    return true
  end
  return _o5102
end
_o4733["Games/Grow a Garden/Loader.lua"] = function(...)
  return function(_o5606)
    local _o5607 = {MainTabGroup = _o5606:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o5606:TabGroup({Name = "Player"}), ThirdTabGroup = _o5606:TabGroup({Name = "Universal"}), FourthTabGroup = _o5606:TabGroup({Name = "Utilities"}), FifthTabGroup = _o5606:TabGroup({Name = "Settings"})}
    local _o5608 = {Farming = _o5607.MainTabGroup:Tab({Name = "Farming", Image = "rbxassetid://137309876161356"}), Inventory = _o5607.MainTabGroup:Tab({Name = "Inventory", Image = "rbxassetid://137142493417190"}), Shop = _o5607.MainTabGroup:Tab({Name = "Shop", Image = "rbxassetid://96050865201089"}), Events = _o5607.SecondaryTabGroup:Tab({Name = "Events", Image = "rbxassetid://10734966248"}), Garden = _o5607.SecondaryTabGroup:Tab({Name = "Garden", Image = "rbxassetid://10723407389"}), Player = _o5607.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Universal = _o5607.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o5607.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o5607.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Teleport = _o5607.ThirdTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o5607.ThirdTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Server = _o5607.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o5607.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o5607.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o5607.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o5609 = {["Plant Automation"] = _o5608.Farming:Section({Side = "Right"}), ["Farm Optimization"] = _o5608.Farming:Section({Side = "Left"}), ["Pet Management"] = _o5608.Inventory:Section({Side = "Left"}), ["Item Management"] = _o5608.Inventory:Section({Side = "Right"}), ["Inventory Sorting"] = _o5608.Inventory:Section({Side = "Left"}), ["Auto Purchase"] = _o5608.Shop:Section({Side = "Right"}), ["Workbench Crafting"] = _o5608.Shop:Section({Side = "Left"}), ["Economy Settings"] = _o5608.Shop:Section({Side = "Left"}), ["Fairy Event Farm"] = _o5608.Events:Section({Side = "Left"}), ["Summer Harvest Farm"] = _o5608.Events:Section({Side = "Left"}), ["Beanstalk Growth"] = _o5608.Events:Section({Side = "Right"}), ["Trowel Client Modifications"] = _o5608.Garden:Section({Side = "Left"}), ["Plant Client Modifications"] = _o5608.Garden:Section({Side = "Right"}), ["Favorite Client Modifications"] = _o5608.Garden:Section({Side = "Right"}), ["Client Movement"] = _o5608.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o5608.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o5608.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Player Flinging"] = _o5608.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o5608.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Camera Modifications"] = _o5608.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Crosshairs"] = _o5608.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o5608.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o5608.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o5608.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o5608.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o5608.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o5608.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o5608.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o5608.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o5608.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o5608.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Teleports"] = _o5608.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o5608.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Core Visuals"] = _o5608.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o5608.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o5608.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Session"] = _o5608.Server:Section({Side = "Left"}), ["Server Information"] = _o5608.Server:Section({Side = "Left"}), ["Player Information"] = _o5608.Server:Section({Side = "Left"}), ["Staff Watch"] = _o5608.Server:Section({Side = "Right"}), ["Server Logs"] = _o5608.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o5608.Server:Section({Side = "Right"}), ["Developer Mode"] = _o5608.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o5608.Debug:Section({Side = "Right"}), ["Log Reports"] = _o5608.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o5608.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o5608.Settings:Section({Side = "Right"})}
    return {TabGroups = _o5607, AvailableTabs = _o5608, Sections = _o5609}
  end
end
_o4733["Games/Grow a Garden/Pre.lua"] = function(...)
  getgenv().GrowAGardenMemory = require("Games/Grow a Garden/Library/GrowAGardenMemory.lua")
  repeat
    task.wait()
  until Services.ReplicatedFirst:FindFirstChild("NameCallDetection")
  if Services.ReplicatedFirst:FindFirstChild("NameCallDetection") then
    Services.ReplicatedFirst.NameCallDetection.Enabled = false
  end
  GrowAGardenMemory:Initialize()
end
if type(_o4731) == "function" then
  _o4731(_o4733, _o4732, _o4734, _o4735)
end
return true
