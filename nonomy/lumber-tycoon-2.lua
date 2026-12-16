local _o1594 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o1595 = {}
local _o1596 = {}
local _o1597 = {["Games/Lumber Tycoon 2/Features/Auto Buy.lua"] = "Auto Buy", ["Games/Lumber Tycoon 2/Features/Auto Farm.lua"] = "Auto Farm", ["Games/Lumber Tycoon 2/Features/Base Copier.lua"] = "Base Copier", ["Games/Lumber Tycoon 2/Features/Blueprint Building.lua"] = "Blueprint Building", ["Games/Lumber Tycoon 2/Features/Blueprint Filters.lua"] = "Blueprint Filters", ["Games/Lumber Tycoon 2/Features/Blueprint Manager.lua"] = "Blueprint Manager", ["Games/Lumber Tycoon 2/Features/Character Enhancements.lua"] = "Character Enhancements", ["Games/Lumber Tycoon 2/Features/Cutting.lua"] = "Cutting", ["Games/Lumber Tycoon 2/Features/Dragger Enhancements.lua"] = "Dragger Enhancements", ["Games/Lumber Tycoon 2/Features/Dupe.lua"] = "Dupe", ["Games/Lumber Tycoon 2/Features/Filler.lua"] = "Filler", ["Games/Lumber Tycoon 2/Features/Game Teleports.lua"] = "Game Teleports", ["Games/Lumber Tycoon 2/Features/Inventory Search.lua"] = "Inventory Search", ["Games/Lumber Tycoon 2/Features/Item Organizer.lua"] = "Item Organizer", ["Games/Lumber Tycoon 2/Features/Item Transport.lua"] = "Item Transport", ["Games/Lumber Tycoon 2/Features/Land Management.lua"] = "Land Management", ["Games/Lumber Tycoon 2/Features/Perception Options.lua"] = "Perception Options", ["Games/Lumber Tycoon 2/Features/Sawmill Whitelist.lua"] = "Sawmill Whitelist", ["Games/Lumber Tycoon 2/Features/Tree Chopping.lua"] = "Tree Chopping", ["Games/Lumber Tycoon 2/Features/Tree Finder.lua"] = "Tree Finder", ["Games/Lumber Tycoon 2/Features/Vehicle Handling.lua"] = "Vehicle Handling", ["Games/Lumber Tycoon 2/Features/Vehicle Spawning.lua"] = "Vehicle Spawning", ["Games/Lumber Tycoon 2/Features/Wood Selling.lua"] = "Wood Selling"}
local _o1598 = {["Games/Lumber Tycoon 2/Features/Auto Buy.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Auto Farm.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Base Copier.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Blueprint Building.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Blueprint Filters.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Blueprint Manager.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Character Enhancements.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Cutting.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Dragger Enhancements.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Dupe.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Filler.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Game Teleports.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Inventory Search.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Item Organizer.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Item Transport.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Land Management.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Perception Options.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Sawmill Whitelist.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Tree Chopping.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Tree Finder.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Vehicle Handling.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Vehicle Spawning.lua"] = {}, ["Games/Lumber Tycoon 2/Features/Wood Selling.lua"] = {}}
_o1596["Games/Lumber Tycoon 2/Features/Auto Buy.lua"] = function(...)
  local _o1599 = "Auto Buy"
  Sections[_o1599]:Toggle({Name = "Enable Auto Buy Items", KeybindEnabled = true, Default = false, Callback = function(_o1600)
    if not _o1600 then
      Utility:KillMaidInstance("AutoBuyItems")
      Utility:KillMaidInstance("AutoBuyPrompt")
      return
    end
    Maid.AutoBuyItems = task.spawn(function()
      local _o1601, _o1602, _o1603 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart(), {}
      if _o1601["Buy_Item_Selection"]:IsSelected("Manual") then
        local _o1604 = Maid.SelectedShopItem and Maid.SelectedShopItem.ItemId
        for _o1605 = 1, _o1604 and _o1601["Buy_Amount"]:GetValue() or 0 do
          table.insert(_o1603, _o1604)
        end
      else
        for _o1606, _o1607 in pairs(_o1601["Buy_Items"]:GetOptions()) do
          local _o1608 = _o1607 and LumberLibrary:GetItemIdFromName(_o1606)
          for _o1609 = 1, _o1608 and _o1601["Buy_Amount"]:GetValue() or 0 do
            table.insert(_o1603, _o1608)
          end
        end
      end
      if #_o1603 == 0 or not _o1602 then
        Utility:Notify(false, _o1602 and "Auto Buy: pick items in Buy Items or select one with the mouse" or "Auto Buy: wait until you respawn")
        _o1601["Enable_Auto_Buy_Items"]:UpdateState(false, true)
        return
      end
      local _o1610, _o1611, _o1612, _o1613, _o1614, _o1615, _o1616 = _o1602.CFrame, LumberLibrary:GetOwnedPlot(), 0, 0, nil, {}, {}
      Maid.AutoBuyPrompt = Services.ReplicatedStorage.NPCDialog.PromptChat.OnClientEvent:Connect(function(_o1617, _o1618)
        if _o1617 then
          _o1614 = _o1618
        end
      end)
      while #_o1603 > 0 and _o1601["Enable_Auto_Buy_Items"].State do
        local _o1619, _o1620, _o1621, _o1622, _o1623, _o1624, _o1625, _o1626, _o1627, _o1628 = {}, {}, 0, 1, nil, nil, nil, nil, tonumber(_o1601["Money_Reserve"]:GetInput()) or 0, LumberLibrary:GetMoney()
        while _o1622 <= #_o1603 and #_o1619 < 9 do
          local _o1629 = _o1603[_o1622]
          local _o1630, _o1631, _o1632, _o1633, _o1634 = LumberLibrary:GetItemPrice(_o1629) or 0, LumberLibrary:FindShopBox(_o1629, _o1602.Position, _o1615), nil, nil, nil
          if _o1631 then
            _o1632, _o1633, _o1634 = LumberLibrary:GetBoxStore(_o1631)
          end
          if not _o1631 or not _o1634 then
            table.remove(_o1603, _o1622)
            Utility:Notify(false, string.format("Auto Buy: no %s left in stock, skipping", _o1629))
          elseif _o1628 < _o1621 + _o1630 then
            _o1626 = string.format("Auto Buy: not enough money for %s ($%d)", _o1629, _o1630)
            break
          elseif _o1601["Keep_Money_Reserve"].State and _o1628 - _o1621 - _o1630 < _o1627 then
            _o1626 = string.format("Auto Buy: buying %s would go below your $%d reserve", _o1629, _o1627)
            break
          elseif _o1623 and _o1632 ~= _o1623 then
            _o1622 = _o1622 + 1
          else
            _o1623, _o1624, _o1625 = _o1632, _o1633, _o1634
            _o1615[_o1631] = true
            _o1621 = _o1621 + _o1630
            table.insert(_o1619, {ItemId = _o1629, Box = _o1631, Price = _o1630})
            table.remove(_o1603, _o1622)
          end
        end
        if #_o1619 == 0 then
          if _o1626 then
            Utility:Notify(false, _o1626)
          end
          break
        end
        _o1614 = nil
        for _o1635, _o1636 in ipairs(_o1619) do
          local _o1637 = _o1636.Box
          _o1602.CFrame = CFrame.new(_o1637.Main.Position + Vector3.new(0, 4, 3))
          task.wait(0.40000000000000002)
          if LumberLibrary:ClaimItem(_o1637, 2) then
            local _o1638 = LumberLibrary:GetRestingCFrame(_o1637, LumberLibrary:GetCounterSlotPosition(_o1624, _o1635), {Utility:GetCharacter()}, 8)
            for _o1639 = 1, 20 do
              LumberLibrary:MoveItem(_o1637, _o1638)
              task.wait()
            end
            task.wait(0.29999999999999999)
          end
          if LumberLibrary:IsOnCounter(_o1637, _o1624) then
            table.insert(_o1620, _o1636)
          else
            _o1616[_o1636.ItemId] = (_o1616[_o1636.ItemId] or 0) + 1
            _o1615[_o1637] = nil
            if _o1616[_o1636.ItemId] < 3 then
              table.insert(_o1603, _o1636.ItemId)
            end
          end
        end
        if #_o1620 > 0 then
          _o1602.CFrame = _o1625.HumanoidRootPart.CFrame * CFrame.new(0, 0, -4)
          local _o1640 = tick()
          task.wait(0.5)
          LumberLibrary:PromptChat(_o1625)
          repeat
            task.wait(0.10000000000000001)
          until _o1614 or tick() - _o1640 > 7
          if _o1614 then
            local _o1641, _o1642 = Services.ReplicatedStorage.NPCDialog.PlayerChatted, nil
            LumberLibrary:SetChatting(1)
            for _o1643 = 1, 6 do
              _o1642 = _o1641:InvokeServer(_o1614, "Initiate")
              if typeof(_o1642) == "Instance" and _o1642.Name == "BuyPrompt" then
                break
              end
              task.wait(0.5)
            end
            if typeof(_o1642) == "Instance" and _o1642.Name == "BuyPrompt" then
              task.wait(1)
              _o1641:InvokeServer(_o1614, "ConfirmPurchase")
            end
            _o1641:InvokeServer(_o1614, "EndChat")
            LumberLibrary:SetChatting(0)
            _o1640 = tick()
            repeat
              task.wait(0.10000000000000001)
            until LumberLibrary:IsBoxPurchased(_o1620[#_o1620].Box) or tick() - _o1640 > 4
          end
        end
        for _o1644, _o1645 in ipairs(_o1620) do
          local _o1646 = _o1645.Box
          if LumberLibrary:IsBoxPurchased(_o1646) then
            local _o1647, _o1648 = _o1601["Bought_Item_Destination"]:GetSelected(), nil
            _o1612 = _o1612 + 1
            _o1613 = _o1613 + _o1645.Price
            if LumberLibrary:IsBlueprintBox(_o1646) then
              _o1602.CFrame = CFrame.new(_o1646.Main.Position + Vector3.new(0, 4, 3))
              task.wait(0.29999999999999999)
              LumberLibrary:OpenBox(_o1646)
              task.wait(0.5)
            elseif _o1647 == "Start Position" then
              _o1648 = (_o1610 * CFrame.new((_o1612 - 1) % 4 * 4 - 6, 0, -8 - math.floor((_o1612 - 1) / 4) * 4)).Position
            elseif _o1647 == "Base" and _o1611 then
              _o1648 = LumberLibrary:GetBaseDropCFrame(_o1611, _o1612 - 1).Position
            end
            if _o1648 then
              _o1602.CFrame = CFrame.new(_o1646.Main.Position + Vector3.new(0, 4, 3))
              task.wait(0.29999999999999999)
              if LumberLibrary:ClaimItem(_o1646, 2) then
                LumberLibrary:MoveItem(_o1646, LumberLibrary:GetRestingCFrame(_o1646, _o1648, {Utility:GetCharacter()}))
              end
            end
          else
            _o1616[_o1645.ItemId] = (_o1616[_o1645.ItemId] or 0) + 1
            _o1615[_o1646] = nil
            if _o1616[_o1645.ItemId] < 3 then
              table.insert(_o1603, _o1645.ItemId)
            else
              Utility:Notify(false, string.format("Auto Buy: could not buy %s, skipping", _o1645.ItemId))
            end
          end
        end
        task.wait(_o1601["Buy_Delay"]:GetValue())
      end
      Utility:KillMaidInstance("AutoBuyPrompt")
      _o1602.CFrame = _o1610
      Utility:Notify(false, string.format("Auto Buy: bought %d items for $%d!", _o1612, _o1613))
      _o1601["Enable_Auto_Buy_Items"]:UpdateState(false, true)
    end)
  end}, "WriteHere")
  Sections[_o1599]:CheckBox({Name = "Keep Money Reserve", Default = false, Callback = function(_o1649)
  end}, "WriteHere")
  Sections[_o1599]:Slider({Name = "Buy Amount", DisplayMethod = "Round", Minimum = 1, Maximum = 100, Default = 1, Callback = function(_o1650)
  end}, "WriteHere")
  Sections[_o1599]:Slider({Name = "Buy Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 5, Default = 0.5, Callback = function(_o1651)
  end}, "WriteHere")
  Sections[_o1599]:Dropdown({Name = "Bought Item Destination", Search = false, Multi = false, Required = true, Options = {"Start Position", "Base", "Leave At Store"}, Default = 1, Callback = function(_o1652)
  end}, "WriteHere")
  Sections[_o1599]:Input({Name = "Money Reserve", Default = "", PlaceholderText = "50000", AcceptedCharacters = "Numeric", ClearOnFocus = false, Callback = function(_o1653)
  end}, "WriteHere")
  Sections[_o1599]:Divider()
  Sections[_o1599]:Button({Name = "Select Shop Item With Mouse", KeybindEnabled = true, Callback = function()
    Utility:Notify(false, "Click an item box in a store to select it!")
    Maid.ShopItemSelector = Utility:GetMouse().Button1Down:Connect(function()
      local _o1654 = LumberLibrary:GetShopBoxFromPart(Utility:GetMouse().Target)
      local _o1655 = _o1654 and LumberLibrary:GetShopBoxItemId(_o1654)
      if not _o1655 then
        Utility:Notify(false, "That is not a store item, click another one!")
        return
      end
      Utility:KillMaidInstance("ShopItemSelector")
      Maid.SelectedShopItem = {ItemId = _o1655}
      Maid.ShopItemHighlight = LumberLibrary:CreateSelectionHighlight(_o1654)
      NonomyLibrary:ReturnFeatures()["Buy_Item_Selection"]:UpdateSelection("Manual")
      Utility:Notify(false, string.format("Selected %s ($%d)!", _o1655, LumberLibrary:GetItemPrice(_o1655) or 0))
    end)
  end}, "WriteHere")
  Sections[_o1599]:Dropdown({Name = "Buy Item Selection", Search = false, Multi = false, Required = true, Options = {"Item List", "Manual"}, Default = 1, Callback = function(_o1656)
  end}, "WriteHere")
  Sections[_o1599]:Dropdown({Name = "Buy Items", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetShopItemNames(), Default = {}, Callback = function(_o1657)
  end}, "WriteHere")
  Sections[_o1599]:Divider()
  Sections[_o1599]:Button({Name = "Buy All Blueprints", KeybindEnabled = true, Callback = function()
    local _o1658 = NonomyLibrary:ReturnFeatures()
    local _o1659 = LumberLibrary:GetBlueprintShopNames(_o1658["Skip_Owned_Blueprints"].State)
    if _o1658["Enable_Auto_Buy_Items"].State then
      Utility:Notify(false, "Wait for Auto Buy to finish first!")
      return
    end
    if #_o1659 == 0 then
      Utility:Notify(false, "You already own every blueprint!")
      return
    end
    _o1658["Buy_Item_Selection"]:UpdateSelection("Item List")
    _o1658["Buy_Items"]:UpdateSelection(_o1659)
    _o1658["Buy_Amount"]:UpdateValue(1)
    _o1658["Enable_Auto_Buy_Items"]:UpdateState(true, true)
    Utility:Notify(false, string.format("Buying %d blueprints!", #_o1659))
  end}, "WriteHere")
  Sections[_o1599]:CheckBox({Name = "Skip Owned Blueprints", Default = true, Callback = function(_o1660)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Auto Farm.lua"] = function(...)
  local _o1661 = "Auto Farm"
  Sections[_o1661]:Toggle({Name = "Enable Auto Farm", KeybindEnabled = true, Default = false, Callback = function(_o1662)
    if not _o1662 then
      Utility:KillMaidInstance("AutoFarm")
      Utility:KillMaidInstance("AutoFarmSellHold")
      Utility:KillMaidInstance("AutoFarmSellCollision")
      NonomyLibrary:ReturnFeatures()["Auto_Farm_Progress"]:UpdateName("Auto Farm is off")
      NonomyLibrary:ReturnFeatures()["Auto_Farm_Progress"]:SetProgress(0)
      return
    end
    Maid.AutoFarm = task.spawn(function()
      local _o1663, _o1664, _o1665, _o1666, _o1667, _o1668, _o1669, _o1670, _o1671, _o1672 = nil, {}, {}, 0, nil, LumberLibrary:LoadWoodValues(), nil, {}, {}, 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Farm"].State do
        local _o1673, _o1674 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart()
        local _o1675, _o1676, _o1677, _o1678, _o1679, _o1680 = tonumber(_o1673["Money_Goal"]:GetInput()), LumberLibrary:GetSellCFrame(), _o1673["Farm_Tree_Types"]:GetOptions(), LumberLibrary:GetOwnedPlot(), nil, nil
        if _o1673["Stop_At_Money_Goal"].State and _o1675 and LumberLibrary:GetMoney() >= _o1675 then
          Utility:Notify(false, "Auto Farm: reached your money goal!")
          _o1673["Enable_Auto_Farm"]:UpdateState(false, true)
          return
        end
        for _o1681 = #_o1664, 1, -1 do
          if not _o1664[_o1681].Parent then
            table.remove(_o1664, _o1681)
          end
        end
        if _o1667 and not LumberLibrary:IsStandingTree(_o1667) then
          _o1667 = nil
        end
        if #_o1664 == 0 and _o1674 then
          if _o1673["Farm_Tree_Target"]:IsSelected("Most Valuable") then
            local _o1682, _o1683
            _o1677, _o1682, _o1683 = LumberLibrary:GetMostValuableClass(_o1668, "Log", false, _o1665, _o1671)
            if _o1682 and _o1682 ~= _o1669 then
              _o1669 = _o1682
              Utility:Notify(false, _o1683 and string.format("Auto Farm: targeting %s ($%.1f per volume)", _o1682, _o1683) or string.format("Auto Farm: targeting %s to learn its value", _o1682))
            end
          end
          _o1679 = LumberLibrary:FindChopTree(_o1674.Position, nil, _o1677, false, _o1673["Avoid_Busy_Trees"].State, _o1665)
        end
        if _o1673["Farm_Method"]:IsSelected("Planks") then
          _o1680 = "Auto Farm: Planks is not supported yet, use Sell Logs"
        elseif not _o1676 then
          _o1680 = "Auto Farm: could not find the Wood R Us furnace"
        elseif #LumberLibrary:GetOwnedAxes() == 0 then
          _o1680 = "Auto Farm: you need an axe"
        elseif not _o1679 and #_o1664 == 0 then
          _o1680 = "Auto Farm: no standing trees of the selected types"
        end
        if _o1680 or not _o1674 then
          _o1673["Auto_Farm_Progress"]:UpdateName(_o1680 and (_o1680:gsub("^Auto Farm: ", "")) or "Waiting for your character")
          _o1673["Auto_Farm_Progress"]:SetProgress(0)
          if _o1680 and _o1680 ~= _o1663 then
            Utility:Notify(false, _o1680)
          end
          _o1663 = _o1680
          task.wait(1)
        elseif #_o1664 > 0 then
          _o1663 = nil
          local _o1684, _o1685, _o1686, _o1687 = {table.remove(_o1664, 1)}, tick(), 0, _o1673["Sell_Entire_Tree"].State
          while #_o1684 > 0 and _o1673["Enable_Auto_Farm"].State and tick() - _o1685 < 300 do
            local _o1688 = _o1684[1]
            local _o1689 = _o1688 and _o1688.Parent and LumberLibrary:GetWoodPieces(_o1688)[1]
            local _o1690, _o1691 = _o1689 and _o1689.Part, LumberLibrary:GetMoney()
            _o1673["Auto_Farm_Progress"]:UpdateName(string.format("Selling wood, %d left to sell", #_o1684))
            _o1673["Auto_Farm_Progress"]:SetProgress(_o1686 / (_o1686 + #_o1684) * 100)
            if _o1690 then
              _o1688.PrimaryPart = _o1690
              _o1674.CFrame = CFrame.new(_o1690.Position + Vector3.new(0, 4, 4))
              task.wait(0.40000000000000002)
            end
            if not _o1690 then
              table.remove(_o1684, 1)
            elseif LumberLibrary:ClaimItem(_o1688, 2) then
              local _o1692, _o1693, _o1694, _o1695, _o1696 = LumberLibrary:GetSellPlacement(_o1690), LumberLibrary:GetPieceVolume(_o1690), _o1688:FindFirstChild("TreeClass") and _o1688.TreeClass.Value, LumberLibrary:SetPieceCollision(_o1690, false), tick()
              Maid.AutoFarmSellCollision = function()
                LumberLibrary:SetPartsCollision(_o1695, true)
              end
              _o1674.CFrame = _o1676 * CFrame.new(0, 8, 14)
              Maid.AutoFarmSellHold = Services.RunService.Heartbeat:Connect(function()
                if _o1690.Parent == _o1688 then
                  LumberLibrary:HoldPiece(_o1690, _o1692)
                end
              end)
              repeat
                task.wait(0.10000000000000001)
              until LumberLibrary:GetMoney() ~= _o1691 or _o1690.Parent ~= _o1688 or tick() - _o1696 > 8
              task.wait(0.29999999999999999)
              Utility:KillMaidInstance("AutoFarmSellHold")
              Utility:KillMaidInstance("AutoFarmSellCollision")
              local _o1697 = true
              for _o1698, _o1699 in ipairs(_o1695) do
                if _o1699.Name == "WoodSection" and _o1699.Parent then
                  _o1697 = false
                end
              end
              if _o1697 and LumberLibrary:GetMoney() > _o1691 then
                _o1686 = _o1686 + 1
                _o1668 = LumberLibrary:RecordWoodValue(_o1668, _o1694, "Log", _o1693, LumberLibrary:GetMoney() - _o1691)
              end
              if not _o1687 or LumberLibrary:GetMoney() == _o1691 and _o1690.Parent == _o1688 then
                table.remove(_o1684, 1)
              end
            elseif not _o1687 then
              table.remove(_o1684, 1)
            else
              local _o1700 = LumberLibrary:GetBestAxe(_o1688.TreeClass.Value)
              local _o1701, _o1702, _o1703 = _o1700 and LumberLibrary:GetAxeStats(_o1700, _o1688.TreeClass.Value), LumberLibrary:GetSplitCut(_o1690)
              local _o1704, _o1705, _o1706, _o1707, _o1708 = LumberLibrary:GetOwnedWood(), 0, tick(), tick(), false
              while _o1701 and _o1702 and _o1702.Parent == _o1688 and _o1673["Enable_Auto_Farm"].State and not _o1708 and tick() - _o1706 < 10 and tick() - _o1707 < 120 do
                local _o1709 = LumberLibrary:GetSectionPoint(_o1702, _o1703)
                if (_o1709 - _o1674.Position).Magnitude > 8 then
                  _o1674.CFrame = CFrame.new(_o1709 + Vector3.new(0, 3, 3), _o1709)
                  task.wait(0.20000000000000001)
                end
                LumberLibrary:CutSection(_o1688, _o1700, _o1702.ID.Value, _o1703, _o1701.Damage, _o1701.Cooldown)
                task.wait(_o1701.Cooldown * 0.84999999999999998 + 0.029999999999999999)
                local _o1710 = LumberLibrary:GetCutProgressAt(_o1688, _o1702, _o1703)
                _o1673["Auto_Farm_Progress"]:UpdateName("Cutting the log to fit the furnace")
                _o1673["Auto_Farm_Progress"]:SetProgress(LumberLibrary:GetCutPercent(_o1688, _o1702, LumberLibrary:GetSectionPoint(_o1702, _o1703)) * 100)
                if _o1710 > _o1705 + 0.001 then
                  _o1705, _o1706 = _o1710, tick()
                end
                for _o1711 in pairs(LumberLibrary:GetOwnedWood()) do
                  if not _o1704[_o1711] then
                    table.insert(_o1684, _o1711)
                    _o1708 = true
                  end
                end
              end
              if not _o1708 then
                table.remove(_o1684, 1)
              end
            end
          end
          _o1666 = _o1666 + 1
          if _o1666 >= _o1673["Trees_Per_Trip"]:GetValue() then
            _o1666 = 0
            if _o1673["Return_To_Base_Between_Trips"].State and _o1678 then
              _o1674.CFrame = _o1678.OriginSquare.CFrame * CFrame.new(0, 4, 0)
            end
            _o1673["Auto_Farm_Progress"]:UpdateName(string.format("Waiting %.1fs before the next trip", _o1673["Farm_Interval"]:GetValue()))
            _o1673["Auto_Farm_Progress"]:SetProgress(100)
            task.wait(_o1673["Farm_Interval"]:GetValue())
          end
        elseif _o1679 then
          _o1663 = nil
          local _o1712 = LumberLibrary:GetBestAxe(_o1679.TreeClass.Value)
          if _o1712 then
            local _o1713, _o1714, _o1715 = LumberLibrary:GetAxeStats(_o1712, _o1679.TreeClass.Value), LumberLibrary:GetChopPlacement(_o1679)
            local _o1716, _o1717, _o1718, _o1719, _o1720, _o1721, _o1722 = LumberLibrary:GetOwnedLogs(), 0, tick(), tick(), nil, LumberLibrary:GetTreeBase(_o1679), LumberLibrary:GetTreeClass(_o1679) or "tree"
            while _o1714 and _o1673["Enable_Auto_Farm"].State and LumberLibrary:IsStandingTree(_o1679) and tick() - _o1718 < 10 and tick() - _o1719 < 300 do
              _o1674.CFrame = _o1714
              LumberLibrary:ChopTree(_o1679, _o1712, _o1713.Damage, _o1713.Cooldown, _o1715)
              task.wait(_o1713.Cooldown * 0.84999999999999998 + 0.029999999999999999)
              local _o1723, _o1724 = LumberLibrary:GetCutProgress(_o1679), LumberLibrary:GetCutPercent(_o1679, _o1721)
              _o1673["Auto_Farm_Progress"]:UpdateName(string.format("Chopping a %s tree, %d%% health left", _o1722, math.floor((1 - _o1724) * 100)))
              _o1673["Auto_Farm_Progress"]:SetProgress(_o1724 * 100)
              if _o1723 > _o1717 + 0.001 then
                _o1717, _o1718 = _o1723, tick()
              end
            end
            _o1667 = nil
            if _o1714 and LumberLibrary:IsStandingTree(_o1679) and tick() - _o1718 < 10 and tick() - _o1719 < 300 then
              _o1667 = _o1679
            elseif LumberLibrary:IsStandingTree(_o1679) then
              local _o1725 = _o1679.TreeClass.Value
              _o1665[_o1679] = true
              _o1670[_o1725] = (_o1670[_o1725] or 0) + (_o1717 <= 0.001 and 1 or 0)
              if _o1670[_o1725] >= 2 and not _o1671[_o1725] then
                _o1671[_o1725] = true
                _o1672 = _o1672 + 1
                if _o1672 >= 3 then
                  Utility:Notify(false, "Auto Farm: no trees are taking damage, this server is blocking your cuts. Rejoin and try again")
                  _o1673["Enable_Auto_Farm"]:UpdateState(false, true)
                  return
                end
                Utility:Notify(false, string.format("Auto Farm: %s trees will not take damage, skipping that wood type", _o1725))
              end
            end
            _o1719 = tick()
            repeat
              _o1720 = LumberLibrary:GetNewLog(_o1716)
              task.wait(0.10000000000000001)
            until _o1720 or tick() - _o1719 > 3
            if _o1720 then
              _o1672 = 0
              table.insert(_o1664, _o1720)
            end
          else
            _o1665[_o1679] = true
          end
        else
          task.wait(1)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o1661]:CheckBox({Name = "Return To Base Between Trips", Default = true, Callback = function(_o1726)
  end}, "WriteHere")
  Sections[_o1661]:CheckBox({Name = "Avoid Busy Trees", Default = true, Callback = function(_o1727)
  end}, "WriteHere")
  Sections[_o1661]:CheckBox({Name = "Sell Entire Tree", Default = true, Callback = function(_o1728)
  end}, "WriteHere")
  Sections[_o1661]:Slider({Name = "Trees Per Trip", DisplayMethod = "Round", Minimum = 1, Maximum = 10, Default = 3, Callback = function(_o1729)
  end}, "WriteHere")
  Sections[_o1661]:Slider({Name = "Farm Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 0.5, Callback = function(_o1730)
  end}, "WriteHere")
  Sections[_o1661]:Dropdown({Name = "Farm Method", Search = false, Multi = false, Required = true, Options = {"Sell Logs", "Planks"}, Default = 1, Callback = function(_o1731)
  end}, "WriteHere")
  Sections[_o1661]:Dropdown({Name = "Farm Tree Target", Search = false, Multi = false, Required = true, Options = {"Most Valuable", "Manual"}, Default = 1, Callback = function(_o1732)
  end}, "WriteHere")
  Sections[_o1661]:Dropdown({Name = "Farm Tree Types", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetTreeClasses(), Default = {}, Callback = function(_o1733)
  end}, "WriteHere")
  Sections[_o1661]:ProgressBar({Name = "Auto Farm is off", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Auto_Farm_Progress")
  Sections[_o1661]:Divider()
  Sections[_o1661]:CheckBox({Name = "Stop At Money Goal", Default = false, Callback = function(_o1734)
  end}, "WriteHere")
  Sections[_o1661]:Input({Name = "Money Goal", Default = "", PlaceholderText = "1000000", AcceptedCharacters = "Numeric", ClearOnFocus = false, Callback = function(_o1735)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Base Copier.lua"] = function(...)
  local _o1736 = "Base Copier"
  Sections[_o1736]:Button({Name = "Copy Base", KeybindEnabled = true, Callback = function()
    local _o1737 = NonomyLibrary:ReturnFeatures()
    local _o1738 = _o1737["Base_Selection"]:IsSelected("Manual") and Maid.SelectedCopyPlot and Maid.SelectedCopyPlot.Plot or LumberLibrary:GetPlayerPlot(_o1737["Player_Base"]:GetSelectedPlayers()[1])
    local _o1739 = _o1738 and _o1738.Owner.Value
    if not _o1739 then
      Utility:Notify(false, "Pick a player base to copy first!")
      return
    end
    local _o1740 = LumberLibrary:SerializePlot(_o1738, _o1739, LumberLibrary:GetBlueprintFilters(_o1737["Include_Structures"].State, _o1737["Include_Wood"].State, _o1737["Include_Item_Colors"].State, _o1737["Include_Vehicle_Spawners"].State, _o1737["Include_Spawned_Vehicles"].State, _o1737["Include_Furniture"].State, _o1737["Furniture_Items"]:GetOptions(), _o1737["Include_Wires"].State, _o1737["Include_Wire_Connections"].State, _o1737["Wire_Items"]:GetOptions()))
    if #_o1740.Items == 0 then
      Utility:Notify(false, "Nothing on that base matches the Blueprint Filters!")
      return
    end
    Maid.CopiedBase = {Data = _o1740, Owner = _o1739.Name}
    if _o1737["Teleport_To_Copied_Base"].State and Utility:GetHumanoidRootPart() then
      Utility:GetHumanoidRootPart().CFrame = LumberLibrary:GetPlotTeleportCFrame(_o1738, "Plot Center")
    end
    Utility:Notify(false, string.format("Copied %d items from %s's base!", #_o1740.Items, _o1739.Name))
  end}, "WriteHere")
  Sections[_o1736]:Button({Name = "Select Base With Mouse", KeybindEnabled = true, Callback = function()
    Utility:Notify(false, "Click a claimed plot to select it!")
    Maid.SelectedCopyPlotSelector = Utility:GetMouse().Button1Down:Connect(function()
      local _o1741 = LumberLibrary:GetPlotFromPart(Utility:GetMouse().Target)
      if not _o1741 or not _o1741.Owner.Value then
        Utility:Notify(false, "That plot is not claimed, click another one!")
        return
      end
      Utility:KillMaidInstance("SelectedCopyPlotSelector")
      Maid.SelectedCopyPlot = {Plot = _o1741}
      Maid.SelectedCopyPlotHighlight = LumberLibrary:CreateSelectionHighlight(_o1741)
      NonomyLibrary:ReturnFeatures()["Base_Selection"]:UpdateSelection("Manual")
      Utility:Notify(false, string.format("Selected %s's plot!", _o1741.Owner.Value.Name))
    end)
  end}, "WriteHere")
  Sections[_o1736]:CheckBox({Name = "Teleport To Copied Base", Default = false, Callback = function(_o1742)
  end}, "WriteHere")
  Sections[_o1736]:Dropdown({Name = "Base Selection", Search = false, Multi = false, Required = true, Options = {"Player List", "Manual"}, Default = 1, Callback = function(_o1743)
  end}, "WriteHere")
  Sections[_o1736]:PlayerDropdown({Name = "Player Base", Multi = false, IncludeSelf = false, Required = false, Search = true, Callback = function(_o1744)
  end}, "WriteHere")
  Sections[_o1736]:Divider()
  Sections[_o1736]:Button({Name = "Paste To My Plot", KeybindEnabled = true, Callback = function()
    local _o1745, _o1746, _o1747 = NonomyLibrary:ReturnFeatures(), Maid.CopiedBase, LumberLibrary:GetOwnedPlot()
    if not _o1746 then
      Utility:Notify(false, "Copy a base first!")
      return
    end
    if not _o1747 then
      Utility:Notify(false, "Could not find the plot to paste on!")
      return
    end
    if Maid.PasteBase and coroutine.status(Maid.PasteBase) ~= "dead" then
      Utility:Notify(false, "Already pasting a base, wait for it to finish!")
      return
    end
    Maid.PasteBase = task.spawn(function()
      local _o1748, _o1749 = _o1746.Data, LumberLibrary:GetPasteOrigin(_o1747, _o1745["Paste_Rotation"]:GetValue(), _o1745["Paste_Height_Offset"]:GetValue())
      local _o1750, _o1751, _o1752, _o1753, _o1754 = _o1745["Paste_Position"]:IsSelected("Plot Center") and LumberLibrary:GetBlueprintCenter(_o1748) or nil, LumberLibrary:GetOwnedBlueprints(), {}, 0, 0
      if _o1745["Buy_Items_Before_Pasting"].State then
        local _o1755 = LumberLibrary:CountMissingBoxes(_o1748)
        for _o1756 in pairs(LumberLibrary:GetMissingBlueprints(_o1748)) do
          _o1755[_o1756] = 1
        end
        for _o1757, _o1758 in pairs(_o1755) do
          local _o1759 = false
          repeat
            local _o1760 = LumberLibrary:GetItemPrice(_o1757) or 0
            if _o1745["Skip_Unaffordable_Paste_Items"].State and _o1760 * _o1758 > LumberLibrary:GetMoney() then
              _o1759 = true
              break
            end
            _o1745["Buy_Item_Selection"]:UpdateSelection("Item List")
            _o1745["Buy_Items"]:UpdateSelection({LumberLibrary:GetItemDisplayNameFromId(_o1757)})
            _o1745["Buy_Amount"]:UpdateValue(_o1758)
            _o1745["Enable_Auto_Buy_Items"]:UpdateState(true, true)
            local _o1761 = tick()
            repeat
              task.wait(0.5)
            until not _o1745["Enable_Auto_Buy_Items"].State or tick() - _o1761 > 300
            _o1759 = true
          until true
          if not _o1759 then
            break
          end
        end
      end
      _o1751 = LumberLibrary:GetOwnedBlueprints()
      for _o1762, _o1763 in ipairs(_o1748.Items) do
        local _o1764, _o1765, _o1766 = _o1753, LumberLibrary:GetEntryPlacement(_o1763, _o1751), LumberLibrary:GetPasteCFrame(_o1763, _o1749, _o1750)
        local _o1767 = (_o1765 == "Box" or _o1765 == "Wire") and LumberLibrary:FindOwnedBox(_o1763.ItemName, _o1752)
        if _o1765 == "Blueprint" then
          LumberLibrary:PlaceBlueprint(_o1763.ItemName, _o1766)
          _o1753 = _o1753 + 1
        elseif _o1767 then
          _o1752[_o1767] = true
          if _o1765 == "Wire" then
            LumberLibrary:PlaceBoxWire(_o1767, _o1763.ItemName, LumberLibrary:GetEntryWorldPoints(_o1763, _o1749, _o1750))
          else
            LumberLibrary:PlaceBoxItem(_o1767, _o1763.ItemName, _o1766)
          end
          _o1753 = _o1753 + 1
        elseif _o1765 then
          _o1754 = _o1754 + 1
        end
        if _o1753 > _o1764 then
          task.wait(_o1745["Paste_Delay"]:GetValue())
        end
      end
      Utility:Notify(false, string.format("Pasted %d items%s", _o1753, _o1754 > 0 and string.format(", %d skipped (missing blueprints or boxes)", _o1754) or "!"))
      local _o1768 = _o1745["Paste_Wood_Override"]:GetSelected()
      if _o1753 > 0 and _o1768 and _o1768 ~= "Original" then
        _o1745["Fill_Wood_Types"]:UpdateSelection({_o1768})
        _o1745["Fill_Target"]:UpdateSelection("All Blueprints")
        _o1745["Enable_Filler"]:UpdateState(true, true)
      end
    end)
  end}, "WriteHere")
  Sections[_o1736]:Button({Name = "Paste To Player Plot", KeybindEnabled = true, Callback = function()
    local _o1769, _o1770 = NonomyLibrary:ReturnFeatures(), Maid.CopiedBase
    local _o1771 = _o1769["Paste_Plot_Selection"]:IsSelected("Manual") and Maid.SelectedPastePlot and Maid.SelectedPastePlot.Plot or LumberLibrary:GetPlayerPlot(_o1769["Paste_Player"]:GetSelectedPlayers()[1])
    if not _o1770 then
      Utility:Notify(false, "Copy a base first!")
      return
    end
    if not _o1771 then
      Utility:Notify(false, "Could not find the plot to paste on!")
      return
    end
    if Maid.PasteBase and coroutine.status(Maid.PasteBase) ~= "dead" then
      Utility:Notify(false, "Already pasting a base, wait for it to finish!")
      return
    end
    Maid.PasteBase = task.spawn(function()
      local _o1772, _o1773 = _o1770.Data, LumberLibrary:GetPasteOrigin(_o1771, _o1769["Paste_Rotation"]:GetValue(), _o1769["Paste_Height_Offset"]:GetValue())
      local _o1774, _o1775, _o1776, _o1777, _o1778 = _o1769["Paste_Position"]:IsSelected("Plot Center") and LumberLibrary:GetBlueprintCenter(_o1772) or nil, LumberLibrary:GetOwnedBlueprints(), {}, 0, 0
      if _o1769["Buy_Items_Before_Pasting"].State then
        local _o1779 = LumberLibrary:CountMissingBoxes(_o1772)
        for _o1780 in pairs(LumberLibrary:GetMissingBlueprints(_o1772)) do
          _o1779[_o1780] = 1
        end
        for _o1781, _o1782 in pairs(_o1779) do
          local _o1783 = false
          repeat
            local _o1784 = LumberLibrary:GetItemPrice(_o1781) or 0
            if _o1769["Skip_Unaffordable_Paste_Items"].State and _o1784 * _o1782 > LumberLibrary:GetMoney() then
              _o1783 = true
              break
            end
            _o1769["Buy_Item_Selection"]:UpdateSelection("Item List")
            _o1769["Buy_Items"]:UpdateSelection({LumberLibrary:GetItemDisplayNameFromId(_o1781)})
            _o1769["Buy_Amount"]:UpdateValue(_o1782)
            _o1769["Enable_Auto_Buy_Items"]:UpdateState(true, true)
            local _o1785 = tick()
            repeat
              task.wait(0.5)
            until not _o1769["Enable_Auto_Buy_Items"].State or tick() - _o1785 > 300
            _o1783 = true
          until true
          if not _o1783 then
            break
          end
        end
      end
      _o1775 = LumberLibrary:GetOwnedBlueprints()
      for _o1786, _o1787 in ipairs(_o1772.Items) do
        local _o1788, _o1789, _o1790 = _o1777, LumberLibrary:GetEntryPlacement(_o1787, _o1775), LumberLibrary:GetPasteCFrame(_o1787, _o1773, _o1774)
        local _o1791 = (_o1789 == "Box" or _o1789 == "Wire") and LumberLibrary:FindOwnedBox(_o1787.ItemName, _o1776)
        if _o1789 == "Blueprint" then
          LumberLibrary:PlaceBlueprint(_o1787.ItemName, _o1790)
          _o1777 = _o1777 + 1
        elseif _o1791 then
          _o1776[_o1791] = true
          if _o1789 == "Wire" then
            LumberLibrary:PlaceBoxWire(_o1791, _o1787.ItemName, LumberLibrary:GetEntryWorldPoints(_o1787, _o1773, _o1774))
          else
            LumberLibrary:PlaceBoxItem(_o1791, _o1787.ItemName, _o1790)
          end
          _o1777 = _o1777 + 1
        elseif _o1789 then
          _o1778 = _o1778 + 1
        end
        if _o1777 > _o1788 then
          task.wait(_o1769["Paste_Delay"]:GetValue())
        end
      end
      Utility:Notify(false, string.format("Pasted %d items%s", _o1777, _o1778 > 0 and string.format(", %d skipped (missing blueprints or boxes)", _o1778) or "!"))
      local _o1792 = _o1769["Paste_Wood_Override"]:GetSelected()
      if _o1777 > 0 and _o1792 and _o1792 ~= "Original" then
        _o1769["Fill_Wood_Types"]:UpdateSelection({_o1792})
        _o1769["Fill_Target"]:UpdateSelection("All Blueprints")
        _o1769["Enable_Filler"]:UpdateState(true, true)
      end
    end)
  end}, "WriteHere")
  Sections[_o1736]:Button({Name = "Select Paste Plot With Mouse", KeybindEnabled = true, Callback = function()
    Utility:Notify(false, "Click a claimed plot to select it!")
    Maid.SelectedPastePlotSelector = Utility:GetMouse().Button1Down:Connect(function()
      local _o1793 = LumberLibrary:GetPlotFromPart(Utility:GetMouse().Target)
      if not _o1793 or not _o1793.Owner.Value then
        Utility:Notify(false, "That plot is not claimed, click another one!")
        return
      end
      Utility:KillMaidInstance("SelectedPastePlotSelector")
      Maid.SelectedPastePlot = {Plot = _o1793}
      Maid.SelectedPastePlotHighlight = LumberLibrary:CreateSelectionHighlight(_o1793)
      NonomyLibrary:ReturnFeatures()["Paste_Plot_Selection"]:UpdateSelection("Manual")
      Utility:Notify(false, string.format("Selected %s's plot to paste on!", _o1793.Owner.Value.Name))
    end)
  end}, "WriteHere")
  Sections[_o1736]:Dropdown({Name = "Paste Plot Selection", Search = false, Multi = false, Required = true, Options = {"Player List", "Manual"}, Default = 1, Callback = function(_o1794)
  end}, "WriteHere")
  Sections[_o1736]:PlayerDropdown({Name = "Paste Player", Multi = false, IncludeSelf = false, Required = false, Search = true, Callback = function(_o1795)
  end}, "WriteHere")
  Sections[_o1736]:Divider()
  Sections[_o1736]:CheckBox({Name = "Buy Items Before Pasting", Default = false, Callback = function(_o1796)
  end}, "WriteHere")
  Sections[_o1736]:CheckBox({Name = "Skip Unaffordable Paste Items", Default = true, Callback = function(_o1797)
  end}, "WriteHere")
  Sections[_o1736]:Slider({Name = "Paste Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.20000000000000001, Callback = function(_o1798)
  end}, "WriteHere")
  Sections[_o1736]:Slider({Name = "Paste Rotation", DisplayMethod = "Round", Minimum = 0, Maximum = 270, Default = 0, Callback = function(_o1799)
  end}, "WriteHere")
  Sections[_o1736]:Slider({Name = "Paste Height Offset", DisplayMethod = "Tenths", Minimum = -10, Maximum = 10, Default = 0, Callback = function(_o1800)
  end}, "WriteHere")
  Sections[_o1736]:Dropdown({Name = "Paste Position", Search = false, Multi = false, Required = true, Options = {"Same Spot On Plot", "Plot Center"}, Default = 1, Callback = function(_o1801)
  end}, "WriteHere")
  Sections[_o1736]:Dropdown({Name = "Paste Wood Override", Search = true, Multi = false, Required = true, Options = LumberLibrary:GetWoodOverrides(), Default = 1, Callback = function(_o1802)
  end}, "WriteHere")
  Sections[_o1736]:Divider()
  Sections[_o1736]:Button({Name = "Save Copied Blueprint", KeybindEnabled = true, Callback = function()
    local _o1803 = NonomyLibrary:ReturnFeatures()
    local _o1804 = _o1803["Copied_Blueprint_Name"]:GetInput():gsub("[^%w%s%-_]", ""):gsub("^%s+", ""):gsub("%s+$", "")
    if not Maid.CopiedBase then
      Utility:Notify(false, "Copy a base first!")
      return
    end
    if _o1804 == "" then
      _o1804 = Maid.CopiedBase.Owner .. " Base"
    end
    LumberLibrary:SaveBlueprintFile(_o1804, Maid.CopiedBase.Data)
    _o1803["Select_Blueprint"]:ReplaceOptions(LumberLibrary:GetSavedBlueprintNames())
    Utility:Notify(false, string.format("Saved the copied base as %s!", _o1804))
  end}, "WriteHere")
  Sections[_o1736]:Input({Name = "Copied Blueprint Name", Default = "", PlaceholderText = "Copied House", ClearOnFocus = false, Callback = function(_o1805)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Blueprint Building.lua"] = function(...)
  local _o1806 = "Blueprint Building"
  Sections[_o1806]:Toggle({Name = "Enable Build Mode", KeybindEnabled = true, Default = false, Callback = function(_o1807)
    if not _o1807 then
      Utility:KillMaidInstance("BuildMode")
      Utility:KillMaidInstance("BuildModeInput")
      Utility:KillMaidInstance("BuildPreview")
      Utility:KillMaidInstance("BuildModeState")
      return
    end
    local _o1808 = Maid.LoadedBlueprint
    if not _o1808 then
      Utility:Notify(false, "Load a blueprint in Blueprint Manager first!")
      NonomyLibrary:ReturnFeatures()["Enable_Build_Mode"]:UpdateState(false, true)
      return
    end
    local _o1809, _o1810 = LumberLibrary:GetBlueprintCenter(_o1808.Data), {Yaw = 0, Locked = false}
    Maid.BuildModeState = _o1810
    if NonomyLibrary:ReturnFeatures()["Show_Build_Preview"].State then
      Maid.BuildPreview = LumberLibrary:CreateBlueprintPreview(_o1808.Data, NonomyLibrary:ReturnFeatures()["Build_Preview_Color"].Color, _o1809)
    end
    Utility:Notify(false, "Move your mouse to place the blueprint, press R to rotate and click to lock the spot!")
    Maid.BuildModeInput = Services.UserInputService.InputBegan:Connect(function(_o1811, _o1812)
      if _o1812 then
        return
      end
      if _o1811.KeyCode == Enum.KeyCode.R then
        _o1810.Yaw = (_o1810.Yaw + NonomyLibrary:ReturnFeatures()["Build_Rotation_Step"]:GetValue()) % 360
      elseif _o1811.UserInputType == Enum.UserInputType.MouseButton1 then
        _o1810.Locked = not _o1810.Locked
        Utility:Notify(false, _o1810.Locked and "Locked the build spot, press Build Blueprint!" or "Unlocked the build spot!")
      end
    end)
    Maid.BuildMode = Services.RunService.RenderStepped:Connect(function()
      local _o1813, _o1814 = NonomyLibrary:ReturnFeatures(), Utility:GetMouse()
      if not _o1810.Locked and _o1814.Hit then
        _o1810.Origin = LumberLibrary:GetBuildOrigin(_o1814.Hit.Position, _o1810.Yaw, LumberLibrary:GetOwnedPlot(), _o1813["Snap_To_Plot_Grid"].State, _o1813["Build_Height_Offset"]:GetValue())
      end
      if Maid.BuildPreview and _o1810.Origin then
        Maid.BuildPreview:PivotTo(_o1810.Origin)
      end
    end)
  end}, "WriteHere")
  Sections[_o1806]:CheckBox({Name = "Show Build Preview", Default = true, Callback = function(_o1815)
  end}, "WriteHere")
  Sections[_o1806]:CheckBox({Name = "Snap To Plot Grid", Default = true, Callback = function(_o1816)
  end}, "WriteHere")
  Sections[_o1806]:Slider({Name = "Build Rotation Step", DisplayMethod = "Round", Minimum = 5, Maximum = 90, Default = 45, Callback = function(_o1817)
  end}, "WriteHere")
  Sections[_o1806]:Slider({Name = "Build Height Offset", DisplayMethod = "Tenths", Minimum = -10, Maximum = 10, Default = 0, Callback = function(_o1818)
  end}, "WriteHere")
  Sections[_o1806]:ColorPicker({Name = "Build Preview Color", Default = Color3.fromRGB(80, 160, 255), Callback = function(_o1819)
  end}, "WriteHere")
  Sections[_o1806]:Divider()
  Sections[_o1806]:Button({Name = "Build Blueprint", KeybindEnabled = true, Callback = function()
    local _o1820, _o1821, _o1822, _o1823, _o1824 = NonomyLibrary:ReturnFeatures(), Maid.LoadedBlueprint, LumberLibrary:GetOwnedPlot(), nil, nil
    if not _o1821 then
      Utility:Notify(false, "Load a blueprint in Blueprint Manager first!")
      return
    end
    if _o1820["Build_At_Base"].State then
      _o1823 = _o1822 and LumberLibrary:GetPasteOrigin(_o1822, 0, _o1820["Build_Height_Offset"]:GetValue())
    elseif _o1820["Enable_Build_Mode"].State and Maid.BuildModeState and Maid.BuildModeState.Origin then
      _o1823, _o1824 = Maid.BuildModeState.Origin, LumberLibrary:GetBlueprintCenter(_o1821.Data)
    end
    if not _o1823 then
      Utility:Notify(false, _o1820["Build_At_Base"].State and "You need a plot to build at your base!" or "Turn on Build Mode and pick a spot first!")
      return
    end
    if Maid.BuildBlueprint and coroutine.status(Maid.BuildBlueprint) ~= "dead" then
      Utility:Notify(false, "Already building a blueprint, wait for it to finish!")
      return
    end
    Maid.BuildBlueprint = task.spawn(function()
      local _o1825, _o1826, _o1827, _o1828, _o1829 = _o1821.Data, LumberLibrary:GetOwnedBlueprints(), {}, {}, 0
      if _o1820["Buy_Missing_Items"].State then
        local _o1830 = LumberLibrary:CountMissingBoxes(_o1825)
        for _o1831 in pairs(LumberLibrary:GetMissingBlueprints(_o1825)) do
          _o1830[_o1831] = 1
        end
        for _o1832, _o1833 in pairs(_o1830) do
          local _o1834 = false
          repeat
            local _o1835 = LumberLibrary:GetItemPrice(_o1832) or 0
            if _o1820["Skip_Unaffordable_Items"].State and _o1835 * _o1833 > LumberLibrary:GetMoney() then
              _o1834 = true
              break
            end
            _o1820["Buy_Item_Selection"]:UpdateSelection("Item List")
            _o1820["Buy_Items"]:UpdateSelection({LumberLibrary:GetItemDisplayNameFromId(_o1832)})
            _o1820["Buy_Amount"]:UpdateValue(_o1833)
            _o1820["Enable_Auto_Buy_Items"]:UpdateState(true, true)
            local _o1836 = tick()
            repeat
              task.wait(0.5)
            until not _o1820["Enable_Auto_Buy_Items"].State or tick() - _o1836 > 300
            _o1834 = true
          until true
          if not _o1834 then
            break
          end
        end
      end
      _o1826 = LumberLibrary:GetOwnedBlueprints()
      for _o1837, _o1838 in ipairs(_o1825.Items) do
        local _o1839, _o1840, _o1841 = _o1829, LumberLibrary:GetEntryPlacement(_o1838, _o1826), LumberLibrary:GetPasteCFrame(_o1838, _o1823, _o1824)
        if _o1840 == "Blueprint" then
          LumberLibrary:PlaceBlueprint(_o1838.ItemName, _o1841)
          _o1829 = _o1829 + 1
        elseif _o1840 == "Box" or _o1840 == "Wire" then
          local _o1842 = LumberLibrary:FindOwnedBox(_o1838.ItemName, _o1827)
          if _o1842 then
            _o1827[_o1842] = true
            if _o1840 == "Wire" then
              LumberLibrary:PlaceBoxWire(_o1842, _o1838.ItemName, LumberLibrary:GetEntryWorldPoints(_o1838, _o1823, _o1824))
            else
              LumberLibrary:PlaceBoxItem(_o1842, _o1838.ItemName, _o1841)
            end
            _o1829 = _o1829 + 1
          else
            _o1828[_o1838.ItemName] = (_o1828[_o1838.ItemName] or 0) + 1
          end
        elseif _o1840 == "MissingBlueprint" then
          _o1828[_o1838.ItemName] = (_o1828[_o1838.ItemName] or 0) + 1
        end
        if _o1829 > _o1839 then
          task.wait(_o1820["Build_Delay"]:GetValue())
        end
      end
      local _o1843 = 0
      for _o1844, _o1845 in pairs(_o1828) do
        _o1843 = _o1843 + _o1845
      end
      Utility:Notify(false, string.format("Built %d items%s", _o1829, _o1843 > 0 and string.format(", %d skipped (missing blueprints or boxes)", _o1843) or "!"))
      if _o1820["Fill_After_Building"].State and _o1829 > 0 then
        task.wait(1)
        local _o1846 = _o1820["Build_Wood_Override"]:GetSelected()
        if _o1846 and _o1846 ~= "Original" then
          _o1820["Fill_Wood_Types"]:UpdateSelection({_o1846})
        end
        _o1820["Fill_Target"]:UpdateSelection("All Blueprints")
        _o1820["Enable_Filler"]:UpdateState(true, true)
      end
    end)
  end}, "WriteHere")
  Sections[_o1806]:CheckBox({Name = "Build At Base", Default = true, Callback = function(_o1847)
  end}, "WriteHere")
  Sections[_o1806]:CheckBox({Name = "Fill After Building", Default = false, Callback = function(_o1848)
  end}, "WriteHere")
  Sections[_o1806]:CheckBox({Name = "Buy Missing Items", Default = false, Callback = function(_o1849)
  end}, "WriteHere")
  Sections[_o1806]:CheckBox({Name = "Skip Unaffordable Items", Default = true, Callback = function(_o1850)
  end}, "WriteHere")
  Sections[_o1806]:Slider({Name = "Build Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.20000000000000001, Callback = function(_o1851)
  end}, "WriteHere")
  Sections[_o1806]:Dropdown({Name = "Build Wood Override", Search = true, Multi = false, Required = true, Options = LumberLibrary:GetWoodOverrides(), Default = 1, Callback = function(_o1852)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Blueprint Filters.lua"] = function(...)
  local _o1853 = "Blueprint Filters"
  Sections[_o1853]:SubLabel({Text = "Applies to Create Blueprint, Copy Base and Save Copied Blueprint."})
  Sections[_o1853]:CheckBox({Name = "Include Structures", Default = true, Callback = function(_o1854)
  end}, "WriteHere")
  Sections[_o1853]:CheckBox({Name = "Include Wood", Default = false, Callback = function(_o1855)
  end}, "WriteHere")
  Sections[_o1853]:CheckBox({Name = "Include Item Colors", Default = true, Callback = function(_o1856)
  end}, "WriteHere")
  Sections[_o1853]:CheckBox({Name = "Include Vehicle Spawners", Default = true, Callback = function(_o1857)
  end}, "WriteHere")
  Sections[_o1853]:CheckBox({Name = "Include Spawned Vehicles", Default = false, Callback = function(_o1858)
  end}, "WriteHere")
  Sections[_o1853]:Divider()
  Sections[_o1853]:CheckBox({Name = "Include Furniture", Default = true, Callback = function(_o1859)
  end}, "WriteHere")
  Sections[_o1853]:Dropdown({Name = "Furniture Items", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetItemNames("Furniture"), Default = {}, Callback = function(_o1860)
  end}, "WriteHere")
  Sections[_o1853]:Divider()
  Sections[_o1853]:CheckBox({Name = "Include Wires", Default = true, Callback = function(_o1861)
  end}, "WriteHere")
  Sections[_o1853]:CheckBox({Name = "Include Wire Connections", Default = true, Callback = function(_o1862)
  end}, "WriteHere")
  Sections[_o1853]:Dropdown({Name = "Wire Items", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetItemNames("Wire"), Default = {}, Callback = function(_o1863)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Blueprint Manager.lua"] = function(...)
  local _o1864 = "Blueprint Manager"
  Sections[_o1864]:Button({Name = "Create Blueprint", KeybindEnabled = true, Callback = function()
    local _o1865 = NonomyLibrary:ReturnFeatures()
    local _o1866, _o1867 = _o1865["Blueprint_Name"]:GetInput():gsub("[^%w%s%-_]", ""):gsub("^%s+", ""):gsub("%s+$", ""), LumberLibrary:GetOwnedPlot()
    if _o1866 == "" then
      Utility:Notify(false, "Type a name for your blueprint first!")
      return
    end
    if not _o1867 then
      Utility:Notify(false, "You need a plot to create a blueprint from!")
      return
    end
    if LumberLibrary:BlueprintFileExists(_o1866) and not _o1865["Overwrite_Existing_Blueprint"].State then
      Utility:Notify(false, "A blueprint with that name already exists, enable Overwrite Existing Blueprint!")
      return
    end
    local _o1868 = LumberLibrary:SerializePlot(_o1867, Utility:GetPlayer(), LumberLibrary:GetBlueprintFilters(_o1865["Include_Structures"].State, _o1865["Include_Wood"].State, _o1865["Include_Item_Colors"].State, _o1865["Include_Vehicle_Spawners"].State, _o1865["Include_Spawned_Vehicles"].State, _o1865["Include_Furniture"].State, _o1865["Furniture_Items"]:GetOptions(), _o1865["Include_Wires"].State, _o1865["Include_Wire_Connections"].State, _o1865["Wire_Items"]:GetOptions()))
    if #_o1868.Items == 0 then
      Utility:Notify(false, "Nothing on your plot matches the Blueprint Filters!")
      return
    end
    LumberLibrary:SaveBlueprintFile(_o1866, _o1868)
    _o1865["Select_Blueprint"]:ReplaceOptions(LumberLibrary:GetSavedBlueprintNames())
    _o1865["Select_Blueprint"]:UpdateSelection(_o1866)
    Utility:Notify(false, string.format("Saved blueprint %s with %d items!", _o1866, #_o1868.Items))
  end}, "WriteHere")
  Sections[_o1864]:CheckBox({Name = "Overwrite Existing Blueprint", Default = false, Callback = function(_o1869)
  end}, "WriteHere")
  Sections[_o1864]:Input({Name = "Blueprint Name", Default = "", PlaceholderText = "Starter House", ClearOnFocus = false, Callback = function(_o1870)
  end}, "WriteHere")
  Sections[_o1864]:Divider()
  Sections[_o1864]:Button({Name = "Load Blueprint", KeybindEnabled = true, Callback = function()
    local _o1871 = NonomyLibrary:ReturnFeatures()["Select_Blueprint"]:GetSelected()
    local _o1872 = _o1871 and LumberLibrary:LoadBlueprintFile(_o1871)
    if not _o1872 or type(_o1872.Items) ~= "table" then
      Utility:Notify(false, "Pick a saved blueprint to load first!")
      return
    end
    Maid.LoadedBlueprint = {Name = _o1871, Data = _o1872}
    Utility:Notify(false, string.format("Loaded blueprint %s with %d items, build it from Blueprint Building!", _o1871, #_o1872.Items))
  end}, "WriteHere")
  Sections[_o1864]:Button({Name = "Delete Blueprint", KeybindEnabled = true, Callback = function()
    local _o1873 = NonomyLibrary:ReturnFeatures()
    local _o1874 = _o1873["Select_Blueprint"]:GetSelected()
    if not _o1874 or not LumberLibrary:BlueprintFileExists(_o1874) then
      Utility:Notify(false, "Pick a saved blueprint to delete first!")
      return
    end
    local function _o1875()
      LumberLibrary:DeleteBlueprintFile(_o1874)
      if Maid.LoadedBlueprint and Maid.LoadedBlueprint.Name == _o1874 then
        Utility:KillMaidInstance("LoadedBlueprint")
      end
      _o1873["Select_Blueprint"]:ReplaceOptions(LumberLibrary:GetSavedBlueprintNames())
      Utility:Notify(false, string.format("Deleted blueprint %s!", _o1874))
    end
    if not _o1873["Confirm_Before_Deleting"].State then
      _o1875()
      return
    end
    Utility:Prompt(false, string.format("Delete the blueprint %s?", _o1874), {FirstName = "Delete", SecondName = "Cancel", FirstCallback = _o1875, SecondCallback = function()
    end})
  end}, "WriteHere")
  Sections[_o1864]:CheckBox({Name = "Confirm Before Deleting", Default = true, Callback = function(_o1876)
  end}, "WriteHere")
  Sections[_o1864]:Dropdown({Name = "Select Blueprint", Search = true, Multi = false, Required = false, Options = LumberLibrary:GetSavedBlueprintNames(), Default = nil, Callback = function(_o1877)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Character Enhancements.lua"] = function(...)
  local _o1878 = "Character Enhancements"
  Sections[_o1878]:Toggle({Name = "Enable Water Walk", KeybindEnabled = true, Default = false, Callback = function(_o1879)
    if not _o1879 then
      Utility:KillMaidInstance("WaterWalk")
      Utility:KillMaidInstance("WaterWalkFloors")
      return
    end
    Maid.WaterWalkFloors = {Floors = {}, Destroy = function(_o1880)
      for _o1881, _o1882 in pairs(_o1880.Floors) do
        _o1882:Destroy()
      end
    end}
    Maid.WaterWalk = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Water_Walk"].State do
        local _o1883, _o1884 = NonomyLibrary:ReturnFeatures(), Maid.WaterWalkFloors
        local _o1885, _o1886 = _o1883["Water_Walk_Height"]:GetValue(), LumberLibrary:GetSeatedVehicle() ~= nil
        local _o1887 = not _o1886 or _o1883["Water_Walk_With_Vehicles"].State
        for _o1888, _o1889 in ipairs(LumberLibrary:GetWaterParts()) do
          local _o1890 = _o1884.Floors[_o1889]
          if not _o1890 or not _o1890.Parent then
            _o1890 = LumberLibrary:CreateWaterFloor(_o1889, _o1885)
            _o1884.Floors[_o1889] = _o1890
          end
          _o1890.CFrame = _o1889.CFrame * CFrame.new(0, _o1889.Size.Y / 2 + _o1885 - 0.5, 0)
          _o1890.CanCollide = _o1887
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o1878]:CheckBox({Name = "Water Walk With Vehicles", Default = false, Callback = function(_o1891)
  end}, "WriteHere")
  Sections[_o1878]:Slider({Name = "Water Walk Height", DisplayMethod = "Tenths", Minimum = 0, Maximum = 5, Default = 0.5, Callback = function(_o1892)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Cutting.lua"] = function(...)
  local _o1893 = "Cutting"
  Sections[_o1893]:Toggle({Name = "Enable Wood Cutting", KeybindEnabled = true, Default = false, Callback = function(_o1894)
    if not _o1894 then
      Utility:KillMaidInstance("WoodCutting")
      return
    end
    Maid.WoodCutting = task.spawn(function()
      local _o1895, _o1896, _o1897 = nil, 0, {}
      while NonomyLibrary:ReturnFeatures()["Enable_Wood_Cutting"].State do
        local _o1898, _o1899 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart()
        local _o1900, _o1901, _o1902, _o1903, _o1904, _o1905, _o1906 = _o1898["Cut_Length"]:GetValue(), _o1898["Cut_Straight_Logs"].State, _o1898["Cut_Wood_Selection"]:IsSelected("Manual"), {}
        if _o1896 >= _o1898["Max_Cut_Pieces"]:GetValue() then
          Utility:Notify(false, string.format("Cutting: reached the Max Cut Pieces limit (%d)!", _o1896))
          _o1898["Enable_Wood_Cutting"]:UpdateState(false, true)
          return
        end
        if _o1902 then
          local _o1907 = Maid.SelectedCutWood
          for _o1908 in pairs(_o1907 and _o1907.Items or {}) do
            local _o1909 = LumberLibrary:GetCutSection(_o1908, _o1900, true, _o1901)
            if _o1909 then
              table.insert(_o1903, {Wood = _o1908, Section = _o1909})
            end
          end
        else
          _o1903 = LumberLibrary:GetCuttableWood(_o1900, true, _o1901, _o1898["Cut_Wood_Types"]:GetOptions())
        end
        for _o1910, _o1911 in ipairs(_o1903) do
          local _o1912 = _o1897[_o1911.Section] and tick() - _o1897[_o1911.Section] < 30
          if _o1899 and not _o1912 and (not _o1904 or (_o1911.Section.Position - _o1899.Position).Magnitude < (_o1904.Section.Position - _o1899.Position).Magnitude) then
            _o1904 = _o1911
          end
        end
        if _o1904 then
          _o1905 = LumberLibrary:GetBestAxe(_o1904.Wood.TreeClass.Value, LumberLibrary:IsPlank(_o1904.Wood))
        end
        if not _o1904 then
          _o1906 = _o1902 and "Cutting: select wood longer than the Cut Length with the mouse" or "Cutting: no wood longer than the Cut Length"
        elseif not _o1905 then
          _o1906 = "Cutting: you need an axe that can cut this wood"
        end
        if _o1906 or not _o1899 then
          if _o1906 and _o1906 ~= _o1895 then
            Utility:Notify(false, _o1906)
          end
          _o1895 = _o1906
          task.wait(1)
        else
          _o1895 = nil
          local _o1913, _o1914 = _o1904.Wood, _o1904.Section
          local _o1915, _o1916, _o1917, _o1918, _o1919, _o1920 = LumberLibrary:GetAxeStats(_o1905, _o1913.TreeClass.Value, LumberLibrary:IsPlank(_o1913)), _o1914.Size.Y, LumberLibrary:GetOwnedWood(), 0, tick(), tick()
          while _o1898["Enable_Wood_Cutting"].State and _o1914.Parent == _o1913 and math.abs(_o1914.Size.Y - _o1916) < 0.01 and tick() - _o1919 < 10 and tick() - _o1920 < 300 do
            local _o1921 = LumberLibrary:GetSectionPoint(_o1914, _o1900)
            if (_o1921 - _o1899.Position).Magnitude > 8 then
              _o1899.CFrame = CFrame.new(_o1921 + Vector3.new(0, 3, 3), _o1921)
              task.wait(0.20000000000000001)
            end
            LumberLibrary:CutSection(_o1913, _o1905, _o1914.ID.Value, _o1900, _o1915.Damage, _o1915.Cooldown)
            task.wait(_o1915.Cooldown * 0.84999999999999998 + 0.029999999999999999)
            local _o1922 = LumberLibrary:GetCutProgressAt(_o1913, _o1914, _o1900)
            if _o1922 > _o1918 + 0.001 then
              _o1918, _o1919 = _o1922, tick()
            end
          end
          if math.abs(_o1914.Size.Y - _o1916) >= 0.01 then
            local _o1923, _o1924 = tick(), nil
            _o1896 = _o1896 + 1
            repeat
              for _o1925 in pairs(LumberLibrary:GetOwnedWood()) do
                if not _o1917[_o1925] then
                  _o1924 = _o1925
                end
              end
              task.wait(0.10000000000000001)
            until _o1924 or tick() - _o1923 > 2
            if _o1902 and _o1924 and Maid.SelectedCutWood then
              Maid.SelectedCutWood.Items[_o1924] = true
              Maid.SelectedCutWood.Highlights[_o1924] = LumberLibrary:CreateSelectionHighlight(_o1924)
            end
            if _o1898["Bring_Cut_Pieces_To_Base"].State then
              local _o1926 = LumberLibrary:GetOwnedPlot()
              if _o1926 and LumberLibrary:ClaimItem(_o1913, 2) then
                LumberLibrary:MoveItem(_o1913, LumberLibrary:GetRestingCFrame(_o1913, LumberLibrary:GetBaseDropCFrame(_o1926, _o1896).Position, {Utility:GetCharacter()}))
              end
            end
          elseif _o1898["Enable_Wood_Cutting"].State and _o1914.Parent == _o1913 then
            _o1897[_o1914] = tick()
            Utility:Notify(false, "Cutting: a cut stopped making progress, skipping that piece for now")
          end
          task.wait(_o1898["Cut_Delay"]:GetValue())
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o1893]:CheckBox({Name = "Bring Cut Pieces To Base", Default = false, Callback = function(_o1927)
  end}, "WriteHere")
  Sections[_o1893]:CheckBox({Name = "Cut Straight Logs", Default = false, Callback = function(_o1928)
  end}, "WriteHere")
  Sections[_o1893]:Slider({Name = "Cut Length", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 20, Default = 1, Callback = function(_o1929)
  end}, "WriteHere")
  Sections[_o1893]:Slider({Name = "Cut Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.20000000000000001, Callback = function(_o1930)
  end}, "WriteHere")
  Sections[_o1893]:Slider({Name = "Max Cut Pieces", DisplayMethod = "Round", Minimum = 1, Maximum = 500, Default = 100, Callback = function(_o1931)
  end}, "WriteHere")
  Sections[_o1893]:Divider()
  Sections[_o1893]:Button({Name = "Select Cut Wood With Mouse", KeybindEnabled = true, Callback = function()
    if not Maid.SelectedCutWood then
      Maid.SelectedCutWood = {Items = {}, Highlights = {}, Destroy = function(_o1932)
        for _o1933, _o1934 in pairs(_o1932.Highlights) do
          _o1934:Destroy()
        end
      end}
    end
    Utility:Notify(false, "Click wood to add or remove it, click anything else to finish!")
    Maid.CutWoodSelector = Utility:GetMouse().Button1Down:Connect(function()
      local _o1935, _o1936 = LumberLibrary:GetWoodFromPart(Utility:GetMouse().Target), Maid.SelectedCutWood
      if not _o1935 or not _o1936 then
        local _o1937 = 0
        for _o1938 in pairs(_o1936 and _o1936.Items or {}) do
          _o1937 = _o1937 + 1
        end
        Utility:KillMaidInstance("CutWoodSelector")
        Utility:Notify(false, string.format("Finished selecting, %d pieces of wood selected!", _o1937))
        return
      end
      if _o1936.Items[_o1935] then
        _o1936.Items[_o1935] = nil
        _o1936.Highlights[_o1935]:Destroy()
        _o1936.Highlights[_o1935] = nil
      else
        _o1936.Items[_o1935] = true
        _o1936.Highlights[_o1935] = LumberLibrary:CreateSelectionHighlight(_o1935)
      end
      NonomyLibrary:ReturnFeatures()["Cut_Wood_Selection"]:UpdateSelection("Manual")
    end)
  end}, "WriteHere")
  Sections[_o1893]:Dropdown({Name = "Cut Wood Selection", Search = false, Multi = false, Required = true, Options = {"Automatic", "Manual"}, Default = 1, Callback = function(_o1939)
  end}, "WriteHere")
  Sections[_o1893]:Dropdown({Name = "Cut Wood Types", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetTreeClasses(), Default = {}, Callback = function(_o1940)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Dragger Enhancements.lua"] = function(...)
  local _o1941 = "Dragger Enhancements"
  Sections[_o1941]:Toggle({Name = "Enable Hard Dragger", KeybindEnabled = true, Default = false, Callback = function(_o1942)
    if not _o1942 then
      Utility:KillMaidInstance("HardDragger")
      Utility:KillMaidInstance("HardDraggerRestore")
      Utility:KillMaidInstance("HardDraggerCache")
      return
    end
    local _o1943 = LumberLibrary:GetDragger()
    if not _o1943 then
      Utility:Notify(false, "Could not find the game's dragger, try again after respawning!")
      NonomyLibrary:ReturnFeatures()["Enable_Hard_Dragger"]:UpdateState(false, true)
      return
    end
    Maid.HardDraggerRestore = function()
      local _o1944 = Maid.NoCollisionItem and Maid.NoCollisionItem.Item
      if _o1944 then
        LumberLibrary:SetItemCollision(_o1944, true)
      end
      Utility:KillMaidInstance("NoCollisionItem")
      local _o1945 = LumberLibrary:GetDragger()
      if _o1945 then
        LumberLibrary:ResetDragger(_o1945)
      end
    end
    Maid.HardDragger = Services.RunService.Heartbeat:Connect(function()
      local _o1946, _o1947 = NonomyLibrary:ReturnFeatures(), LumberLibrary:GetDraggerScript()
      if not _o1947 then
        return
      end
      if not Maid.HardDraggerCache or Maid.HardDraggerCache.Script ~= _o1947 or not Maid.HardDraggerCache.Environment then
        Maid.HardDraggerCache = {Script = _o1947, Environment = LumberLibrary:GetDraggerEnvironment(_o1947)}
      end
      local _o1948 = Maid.HardDraggerCache
      local _o1949 = _o1948.Environment and LumberLibrary:GetDragger(_o1948.Environment)
      if not _o1949 then
        return
      end
      local _o1950 = LumberLibrary:IsDragging(_o1949)
      local _o1951, _o1952, _o1953 = _o1950 and _o1946["No_Drag_Collision"].State and LumberLibrary:GetDraggedItem(_o1949) or nil, Maid.NoCollisionItem and Maid.NoCollisionItem.Item, 0.035999999999999997 * _o1946["Drag_Rotation_Speed"]:GetValue() / 5
      LumberLibrary:SetDraggerForces(_o1949, _o1946["Drag_Strength"]:GetValue(), _o1946["Ignore_Item_Weight"].State)
      if _o1948.RotationStep ~= _o1953 then
        _o1948.RotationStep = _o1953
        LumberLibrary:SetDragRotationStep(_o1949, _o1953)
      end
      if _o1950 then
        LumberLibrary:SetDragHoldDistance(_o1949, _o1946["Drag_Range"]:GetValue())
      end
      if _o1952 and _o1952 ~= _o1951 then
        LumberLibrary:SetItemCollision(_o1952, true)
        Utility:KillMaidInstance("NoCollisionItem")
      end
      if _o1951 then
        LumberLibrary:SetItemCollision(_o1951, false)
        if _o1952 ~= _o1951 then
          Maid.NoCollisionItem = {Item = _o1951}
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o1941]:CheckBox({Name = "Ignore Item Weight", Default = true, Callback = function(_o1954)
  end}, "WriteHere")
  Sections[_o1941]:CheckBox({Name = "No Drag Collision", Default = false, Callback = function(_o1955)
  end}, "WriteHere")
  Sections[_o1941]:Slider({Name = "Drag Strength", DisplayMethod = "Round", Minimum = 1, Maximum = 20, Default = 5, Callback = function(_o1956)
  end}, "WriteHere")
  Sections[_o1941]:Slider({Name = "Drag Range", DisplayMethod = "Round", Minimum = 7, Maximum = 100, Default = 11, Callback = function(_o1957)
  end}, "WriteHere")
  Sections[_o1941]:Slider({Name = "Drag Rotation Speed", DisplayMethod = "Round", Minimum = 1, Maximum = 20, Default = 5, Callback = function(_o1958)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Dupe.lua"] = function(...)
  local _o1959 = "Dupe"
  Sections[_o1959]:Button({Name = "Dupe Axe", KeybindEnabled = true, Callback = function()
  end}, "WriteHere")
  Sections[_o1959]:Button({Name = "Select Dupe Axes With Mouse", KeybindEnabled = true, Callback = function()
  end}, "WriteHere")
  Sections[_o1959]:CheckBox({Name = "Bring Duped Axes To Base", Default = true, Callback = function(_o1960)
  end}, "WriteHere")
  Sections[_o1959]:Slider({Name = "Axe Dupe Amount", DisplayMethod = "Round", Minimum = 1, Maximum = 50, Default = 1, Callback = function(_o1961)
  end}, "WriteHere")
  Sections[_o1959]:Dropdown({Name = "Axe Dupe Target", Search = false, Multi = false, Required = true, Options = {"Equipped Axe", "All Axes", "Manual"}, Default = 1, Callback = function(_o1962)
  end}, "WriteHere")
  Sections[_o1959]:Divider()
  Sections[_o1959]:Button({Name = "Dupe Items", KeybindEnabled = true, Callback = function()
  end}, "WriteHere")
  Sections[_o1959]:Button({Name = "Select Dupe Items With Mouse", KeybindEnabled = true, Callback = function()
  end}, "WriteHere")
  Sections[_o1959]:Button({Name = "Clear Dupe Selection", KeybindEnabled = true, Callback = function()
  end}, "WriteHere")
  Sections[_o1959]:Slider({Name = "Item Dupe Amount", DisplayMethod = "Round", Minimum = 1, Maximum = 50, Default = 1, Callback = function(_o1963)
  end}, "WriteHere")
  Sections[_o1959]:Divider()
  Sections[_o1959]:Button({Name = "Dupe Base", KeybindEnabled = true, Callback = function()
  end}, "WriteHere")
  Sections[_o1959]:CheckBox({Name = "Use Blueprint Filters", Default = false, Callback = function(_o1964)
  end}, "WriteHere")
  Sections[_o1959]:Divider()
  Sections[_o1959]:CheckBox({Name = "Wait For Load Cooldown", Default = true, Callback = function(_o1965)
  end}, "WriteHere")
  Sections[_o1959]:CheckBox({Name = "Teleport To Base After Dupe", Default = true, Callback = function(_o1966)
  end}, "WriteHere")
  Sections[_o1959]:Dropdown({Name = "Dupe Slot", Search = false, Multi = false, Required = true, Options = {}, Default = 1, Callback = function(_o1967)
  end}, "WriteHere")
  Maid.DupeSlotLoader = task.spawn(function()
    local _o1968, _o1969 = LumberLibrary:GetSaveSlotNames(), NonomyLibrary:ReturnFeatures()["Dupe_Slot"]
    if #_o1968 == 0 or not _o1969 then
      return
    end
    _o1969:ClearOptions()
    _o1969:InsertOptions(_o1968)
  end)
end
_o1596["Games/Lumber Tycoon 2/Features/Filler.lua"] = function(...)
  local _o1970 = "Filler"
  Sections[_o1970]:Toggle({Name = "Enable Filler", KeybindEnabled = true, Default = false, Callback = function(_o1971)
    if not _o1971 then
      Utility:KillMaidInstance("Filler")
      return
    end
    Maid.Filler = task.spawn(function()
      local _o1972 = Utility:GetHumanoidRootPart()
      local _o1973, _o1974, _o1975, _o1976 = _o1972 and _o1972.CFrame, {}, {}, 0
      while NonomyLibrary:ReturnFeatures()["Enable_Filler"].State do
        local _o1977, _o1978, _o1979, _o1980 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart(), {}, {}
        if _o1977["Fill_Target"]:IsSelected("Manual") then
          for _o1981 in pairs(Maid.SelectedFillBlueprints and Maid.SelectedFillBlueprints.Items or {}) do
            if _o1981.Parent then
              table.insert(_o1979, _o1981)
            end
          end
        else
          _o1979 = LumberLibrary:GetOwnedBlueprintModels()
        end
        if _o1977["Fill_Plank_Selection"]:IsSelected("Manual") then
          for _o1982 in pairs(Maid.SelectedFillPlanks and Maid.SelectedFillPlanks.Items or {}) do
            if _o1982.Parent then
              table.insert(_o1980, _o1982)
            end
          end
        else
          _o1980 = LumberLibrary:GetPlanks(_o1977["Use_Owned_Planks_Only"].State)
        end
        local _o1983, _o1984
        for _o1985, _o1986 in ipairs(_o1979) do
          if not _o1975[_o1986] then
            _o1984 = LumberLibrary:FindFillPlank(_o1980, _o1977["Fill_Wood_Types"]:GetOptions(), LumberLibrary:GetBlueprintWoodCost(_o1986), _o1974)
            if _o1984 then
              _o1983 = _o1986
              break
            end
            _o1975[_o1986] = true
          end
        end
        if not _o1983 then
          if _o1977["Stop_When_Filled"].State then
            Utility:Notify(false, string.format("Filler: filled %d blueprints%s", _o1976, #_o1979 == 0 and "!" or #_o1980 == 0 and ", you ran out of planks!" or ", the rest need bigger planks!"))
            _o1977["Enable_Filler"]:UpdateState(false, true)
            if _o1978 and _o1973 then
              _o1978.CFrame = _o1973
            end
            return
          end
          _o1975 = {}
          task.wait(1)
        elseif _o1978 then
          local _o1987, _o1988 = LumberLibrary:GetModelBounds(_o1984)
          _o1978.CFrame = CFrame.new((_o1987 + _o1988) / 2 + Vector3.new(0, (_o1988.Y - _o1987.Y) / 2 + 3, 0))
          task.wait(0.29999999999999999)
          if LumberLibrary:ClaimItem(_o1984, 2) then
            local _o1989, _o1990 = LumberLibrary:GetFillCFrame(_o1983), tick()
            _o1978.CFrame = _o1989 + Vector3.new(0, 8, 0)
            repeat
              LumberLibrary:MoveItem(_o1984, _o1989)
              task.wait(0.050000000000000003)
            until not _o1983.Parent or not _o1984.Parent or tick() - _o1990 > 3
            if not _o1983.Parent then
              _o1976 = _o1976 + 1
              if Maid.SelectedFillBlueprints and Maid.SelectedFillBlueprints.Items[_o1983] then
                Maid.SelectedFillBlueprints.Items[_o1983] = nil
                Maid.SelectedFillBlueprints.Highlights[_o1983]:Destroy()
                Maid.SelectedFillBlueprints.Highlights[_o1983] = nil
              end
            else
              _o1975[_o1983] = true
            end
          end
          _o1974[_o1984] = true
          task.wait(_o1977["Fill_Delay"]:GetValue())
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o1970]:CheckBox({Name = "Stop When Filled", Default = true, Callback = function(_o1991)
  end}, "WriteHere")
  Sections[_o1970]:Slider({Name = "Fill Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.29999999999999999, Callback = function(_o1992)
  end}, "WriteHere")
  Sections[_o1970]:Divider()
  Sections[_o1970]:Button({Name = "Select Fill Blueprint With Mouse", KeybindEnabled = true, Callback = function()
    if not Maid.SelectedFillBlueprints then
      Maid.SelectedFillBlueprints = {Items = {}, Highlights = {}, Destroy = function(_o1993)
        for _o1994, _o1995 in pairs(_o1993.Highlights) do
          _o1995:Destroy()
        end
      end}
    end
    Utility:Notify(false, "Click blueprints to add or remove them, click anything else to finish!")
    Maid.SelectedFillBlueprintsSelector = Utility:GetMouse().Button1Down:Connect(function()
      local _o1996, _o1997 = LumberLibrary:GetBlueprintFromPart(Utility:GetMouse().Target), Maid.SelectedFillBlueprints
      if not _o1996 or not _o1997 then
        local _o1998 = 0
        for _o1999 in pairs(_o1997 and _o1997.Items or {}) do
          _o1998 = _o1998 + 1
        end
        Utility:KillMaidInstance("SelectedFillBlueprintsSelector")
        Utility:Notify(false, string.format("Finished selecting, %d blueprints selected!", _o1998))
        return
      end
      if _o1997.Items[_o1996] then
        _o1997.Items[_o1996] = nil
        _o1997.Highlights[_o1996]:Destroy()
        _o1997.Highlights[_o1996] = nil
      else
        _o1997.Items[_o1996] = true
        _o1997.Highlights[_o1996] = LumberLibrary:CreateSelectionHighlight(_o1996)
      end
      NonomyLibrary:ReturnFeatures()["Fill_Target"]:UpdateSelection("Manual")
    end)
  end}, "WriteHere")
  Sections[_o1970]:Dropdown({Name = "Fill Target", Search = false, Multi = false, Required = true, Options = {"All Blueprints", "Manual"}, Default = 1, Callback = function(_o2000)
  end}, "WriteHere")
  Sections[_o1970]:Divider()
  Sections[_o1970]:Button({Name = "Select Fill Planks With Mouse", KeybindEnabled = true, Callback = function()
    if not Maid.SelectedFillPlanks then
      Maid.SelectedFillPlanks = {Items = {}, Highlights = {}, Destroy = function(_o2001)
        for _o2002, _o2003 in pairs(_o2001.Highlights) do
          _o2003:Destroy()
        end
      end}
    end
    Utility:Notify(false, "Click planks to add or remove them, click anything else to finish!")
    Maid.SelectedFillPlanksSelector = Utility:GetMouse().Button1Down:Connect(function()
      local _o2004, _o2005 = LumberLibrary:GetPlankFromPart(Utility:GetMouse().Target), Maid.SelectedFillPlanks
      if not _o2004 or not _o2005 then
        local _o2006 = 0
        for _o2007 in pairs(_o2005 and _o2005.Items or {}) do
          _o2006 = _o2006 + 1
        end
        Utility:KillMaidInstance("SelectedFillPlanksSelector")
        Utility:Notify(false, string.format("Finished selecting, %d planks selected!", _o2006))
        return
      end
      if _o2005.Items[_o2004] then
        _o2005.Items[_o2004] = nil
        _o2005.Highlights[_o2004]:Destroy()
        _o2005.Highlights[_o2004] = nil
      else
        _o2005.Items[_o2004] = true
        _o2005.Highlights[_o2004] = LumberLibrary:CreateSelectionHighlight(_o2004)
      end
      NonomyLibrary:ReturnFeatures()["Fill_Plank_Selection"]:UpdateSelection("Manual")
    end)
  end}, "WriteHere")
  Sections[_o1970]:CheckBox({Name = "Use Owned Planks Only", Default = true, Callback = function(_o2008)
  end}, "WriteHere")
  Sections[_o1970]:Dropdown({Name = "Fill Plank Selection", Search = false, Multi = false, Required = true, Options = {"Automatic", "Manual"}, Default = 1, Callback = function(_o2009)
  end}, "WriteHere")
  Sections[_o1970]:Dropdown({Name = "Fill Wood Types", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetTreeClasses(), Default = {}, Callback = function(_o2010)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Game Teleports.lua"] = function(...)
  local _o2011 = "Game Teleports"
  Sections[_o2011]:Button({Name = "Teleport To Location", KeybindEnabled = true, Callback = function()
    local _o2012 = NonomyLibrary:ReturnFeatures()
    local _o2013, _o2014 = LumberLibrary:GetTeleportLocations()[_o2012["Teleport_Location"]:GetSelected()], Utility:GetHumanoidRootPart()
    if not _o2013 or not _o2014 then
      Utility:Notify(false, "Pick a location to teleport to first!")
      return
    end
    local _o2015, _o2016 = _o2013 + Vector3.new(0, _o2012["Location_Height_Offset"]:GetValue(), 0), _o2012["Teleport_With_Vehicle"].State and LumberLibrary:GetSeatedVehicle()
    if _o2016 then
      Maid.TeleportVehicle = task.spawn(function()
        for _o2017 = 1, 10 do
          LumberLibrary:MoveItem(_o2016, _o2015)
          task.wait(0.050000000000000003)
        end
      end)
    else
      _o2014.CFrame = _o2015
    end
  end}, "WriteHere")
  Sections[_o2011]:CheckBox({Name = "Teleport With Vehicle", Default = false, Callback = function(_o2018)
  end}, "WriteHere")
  Sections[_o2011]:Slider({Name = "Location Height Offset", DisplayMethod = "Round", Minimum = 0, Maximum = 50, Default = 3, Callback = function(_o2019)
  end}, "WriteHere")
  Sections[_o2011]:Dropdown({Name = "Teleport Location", Search = true, Multi = false, Required = true, Options = LumberLibrary:GetTeleportNames(), Default = 1, Callback = function(_o2020)
  end}, "WriteHere")
  Sections[_o2011]:Divider()
  Sections[_o2011]:Button({Name = "Teleport To Player Plot", KeybindEnabled = true, Callback = function()
    local _o2021 = NonomyLibrary:ReturnFeatures()
    local _o2022, _o2023 = LumberLibrary:GetPlayerPlot(_o2021["Plot_Owner"]:GetSelectedPlayers()[1]), Utility:GetHumanoidRootPart()
    if not _o2022 or not _o2023 then
      Utility:Notify(false, "That player does not own a plot!")
      return
    end
    local _o2024, _o2025 = LumberLibrary:GetPlotTeleportCFrame(_o2022, "Plot Center"), _o2021["Teleport_With_Vehicle"].State and LumberLibrary:GetSeatedVehicle()
    if _o2025 then
      Maid.TeleportVehicle = task.spawn(function()
        for _o2026 = 1, 10 do
          LumberLibrary:MoveItem(_o2025, _o2024)
          task.wait(0.050000000000000003)
        end
      end)
    else
      _o2023.CFrame = _o2024
    end
  end}, "WriteHere")
  Sections[_o2011]:PlayerDropdown({Name = "Plot Owner", Multi = false, IncludeSelf = false, Required = false, Search = true, Callback = function(_o2027)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Inventory Search.lua"] = function(...)
  local _o2028 = "Inventory Search"
  Sections[_o2028]:Button({Name = "Search Inventory", KeybindEnabled = true, Callback = function()
    local _o2029 = NonomyLibrary:ReturnFeatures()
    local _o2030, _o2031, _o2032 = LumberLibrary:FindItems(_o2029["Item_Search_Name"]:GetInput(), _o2029["Search_Categories"]:GetOptions(), _o2029["Include_Base_Items"].State, _o2029["Include_Backpack_Items"].State), {}, {}
    Maid.InventorySearch = {Results = _o2030, Highlights = {}, Destroy = function(_o2033)
      for _o2034, _o2035 in pairs(_o2033.Highlights) do
        _o2035:Destroy()
      end
    end}
    for _o2036, _o2037 in ipairs(_o2030) do
      if not _o2031[_o2037.Name] then
        table.insert(_o2032, _o2037.Name)
      end
      _o2031[_o2037.Name] = (_o2031[_o2037.Name] or 0) + 1
      if _o2037.Item and _o2029["Highlight_Found_Items"].State then
        Maid.InventorySearch.Highlights[_o2037.Item] = LumberLibrary:CreateSelectionHighlight(_o2037.Item)
      end
    end
    if #_o2030 == 0 then
      Utility:Notify(false, "Inventory Search: no matching items found!")
      return
    end
    local _o2038 = {}
    for _o2039, _o2040 in ipairs(_o2032) do
      if _o2039 > 6 then
        table.insert(_o2038, string.format("+%d more", #_o2032 - 6))
        break
      end
      table.insert(_o2038, string.format("%dx %s", _o2031[_o2040], _o2040))
    end
    Utility:Notify(false, string.format("Inventory Search: found %d items%s", #_o2030, _o2029["Show_Item_Preview"].State and ": " .. table.concat(_o2038, ", ") or "!"))
  end}, "WriteHere")
  Sections[_o2028]:CheckBox({Name = "Include Base Items", Default = true, Callback = function(_o2041)
  end}, "WriteHere")
  Sections[_o2028]:CheckBox({Name = "Include Backpack Items", Default = true, Callback = function(_o2042)
  end}, "WriteHere")
  Sections[_o2028]:Dropdown({Name = "Search Categories", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetItemCategories(), Default = {}, Callback = function(_o2043)
  end}, "WriteHere")
  Sections[_o2028]:Input({Name = "Item Search Name", Default = "", PlaceholderText = "Silver Axe", ClearOnFocus = false, Callback = function(_o2044)
  end}, "WriteHere")
  Sections[_o2028]:Divider()
  Sections[_o2028]:Button({Name = "Teleport To Found Item", KeybindEnabled = true, Callback = function()
    local _o2045, _o2046, _o2047 = Utility:GetHumanoidRootPart(), math.huge
    for _o2048, _o2049 in ipairs(Maid.InventorySearch and Maid.InventorySearch.Results or {}) do
      if _o2049.Item and _o2049.Item.Parent and _o2045 then
        local _o2050 = (_o2049.Item:GetPivot().Position - _o2045.Position).Magnitude
        if _o2050 < _o2046 then
          _o2047, _o2046 = _o2049.Item, _o2050
        end
      end
    end
    if not _o2047 then
      Utility:Notify(false, "Search your inventory for an item on your plot first!")
      return
    end
    local _o2051, _o2052 = LumberLibrary:GetModelBounds(_o2047)
    _o2045.CFrame = CFrame.new((_o2051 + _o2052) / 2 + Vector3.new(0, (_o2052.Y - _o2051.Y) / 2 + 3, 0))
  end}, "WriteHere")
  Sections[_o2028]:Button({Name = "Bring Found Item", KeybindEnabled = true, Callback = function()
    local _o2053, _o2054 = Utility:GetHumanoidRootPart(), nil
    for _o2055, _o2056 in ipairs(Maid.InventorySearch and Maid.InventorySearch.Results or {}) do
      if _o2056.Item and _o2056.Item.Parent and LumberLibrary:IsMovableItem(_o2056.Item) and not (Maid.InventorySearch.Brought and Maid.InventorySearch.Brought[_o2056.Item]) then
        _o2054 = _o2056.Item
        break
      end
    end
    if not _o2054 or not _o2053 then
      Utility:Notify(false, "Search your inventory for a movable item first!")
      return
    end
    Maid.BringFoundItem = task.spawn(function()
      local _o2057, _o2058, _o2059 = _o2053.CFrame, LumberLibrary:GetModelBounds(_o2054)
      _o2053.CFrame = CFrame.new((_o2058 + _o2059) / 2 + Vector3.new(0, (_o2059.Y - _o2058.Y) / 2 + 3, 0))
      task.wait(0.40000000000000002)
      if not LumberLibrary:ClaimItem(_o2054, 3) then
        _o2053.CFrame = _o2057
        Utility:Notify(false, "Could not grab that item, try again!")
        return
      end
      local _o2060 = LumberLibrary:GetRestingCFrame(_o2054, (_o2057 * CFrame.new(0, 0, -8)).Position, {Utility:GetCharacter()})
      for _o2061 = 1, 10 do
        LumberLibrary:MoveItem(_o2054, _o2060)
        task.wait(0.050000000000000003)
      end
      _o2053.CFrame = _o2057
      if Maid.InventorySearch then
        Maid.InventorySearch.Brought = Maid.InventorySearch.Brought or {}
        Maid.InventorySearch.Brought[_o2054] = true
      end
    end)
  end}, "WriteHere")
  Sections[_o2028]:CheckBox({Name = "Show Item Preview", Default = true, Callback = function(_o2062)
  end}, "WriteHere")
  Sections[_o2028]:CheckBox({Name = "Highlight Found Items", Default = true, Callback = function(_o2063)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Item Organizer.lua"] = function(...)
  local _o2064 = "Item Organizer"
  Sections[_o2064]:Toggle({Name = "Enable Item Organizer", KeybindEnabled = true, Default = false, Callback = function(_o2065)
    if not _o2065 then
      Utility:KillMaidInstance("ItemOrganizerInputBegan")
      Utility:KillMaidInstance("ItemOrganizerInputChanged")
      Utility:KillMaidInstance("ItemOrganizerInputEnded")
      Utility:KillMaidInstance("ItemOrganizerRefresh")
      Utility:KillMaidInstance("ItemOrganizer")
      return
    end
    local _o2066, _o2067 = LumberLibrary:CreateSelectionRect(NonomyLibrary:ReturnFeatures()["Selection_Color"]:GetColor())
    Maid.ItemOrganizer = {Items = {}, Highlights = {}, Ghosts = {}, Yaw = 0, DragStart = nil, Frame = _o2067, Destroy = function(_o2068)
      for _o2069, _o2070 in pairs(_o2068.Highlights) do
        _o2070:Destroy()
      end
      for _o2071, _o2072 in pairs(_o2068.Ghosts) do
        _o2072:Destroy()
      end
      _o2066:Destroy()
    end}
    Maid.ItemOrganizerInputBegan = Services.UserInputService.InputBegan:Connect(function(_o2073, _o2074)
      local _o2075, _o2076 = Maid.ItemOrganizer, NonomyLibrary:ReturnFeatures()
      if _o2074 or not _o2075 then
        return
      end
      if _o2073.UserInputType == Enum.UserInputType.MouseButton1 then
        _o2075.DragStart = Services.UserInputService:GetMouseLocation()
      elseif _o2073.KeyCode == _o2076["Rotate_Left_Key"]:GetBind() then
        _o2075.Yaw = _o2075.Yaw - _o2076["Rotation_Step"]:GetValue()
      elseif _o2073.KeyCode == _o2076["Rotate_Right_Key"]:GetBind() then
        _o2075.Yaw = _o2075.Yaw + _o2076["Rotation_Step"]:GetValue()
      end
    end)
    Maid.ItemOrganizerInputChanged = Services.UserInputService.InputChanged:Connect(function(_o2077)
      local _o2078 = Maid.ItemOrganizer
      if not _o2078 or not _o2078.DragStart or _o2077.UserInputType ~= Enum.UserInputType.MouseMovement then
        return
      end
      local _o2079 = Services.UserInputService:GetMouseLocation()
      local _o2080, _o2081 = Vector2.new(math.min(_o2078.DragStart.X, _o2079.X), math.min(_o2078.DragStart.Y, _o2079.Y)), Vector2.new(math.max(_o2078.DragStart.X, _o2079.X), math.max(_o2078.DragStart.Y, _o2079.Y))
      _o2078.Frame.Visible = (_o2081 - _o2080).Magnitude > 6
      _o2078.Frame.Position = UDim2.fromOffset(_o2080.X, _o2080.Y)
      _o2078.Frame.Size = UDim2.fromOffset(_o2081.X - _o2080.X, _o2081.Y - _o2080.Y)
    end)
    Maid.ItemOrganizerInputEnded = Services.UserInputService.InputEnded:Connect(function(_o2082)
      local _o2083 = Maid.ItemOrganizer
      if not _o2083 or not _o2083.DragStart or _o2082.UserInputType ~= Enum.UserInputType.MouseButton1 then
        return
      end
      local _o2084, _o2085 = Services.UserInputService:GetMouseLocation(), _o2083.DragStart
      _o2083.DragStart = nil
      _o2083.Frame.Visible = false
      if (_o2084 - _o2085).Magnitude < 6 then
        local _o2086 = LumberLibrary:GetOrganizableFromPart(Utility:GetMouse().Target)
        if _o2086 then
          _o2083.Items[_o2086] = not _o2083.Items[_o2086] or nil
        end
        return
      end
      if not Services.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
        _o2083.Items = {}
      end
      for _o2087, _o2088 in ipairs(LumberLibrary:GetItemsInScreenRect(LumberLibrary:GetOrganizableItems(), _o2085, _o2084)) do
        _o2083.Items[_o2088] = true
      end
    end)
    Maid.ItemOrganizerRefresh = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Item_Organizer"].State and Maid.ItemOrganizer do
        local _o2089, _o2090 = NonomyLibrary:ReturnFeatures(), Maid.ItemOrganizer
        local _o2091, _o2092 = _o2089["Selection_Color"]:GetColor(), {}
        for _o2093 in pairs(_o2090.Items) do
          if _o2093.Parent and LumberLibrary:IsOrganizable(_o2093) then
            table.insert(_o2092, _o2093)
          else
            _o2090.Items[_o2093] = nil
          end
        end
        local _o2094 = LumberLibrary:GetOrganizeTargets(_o2092, _o2089["Group_Layout"]:GetSelected(), _o2089["Group_Spacing"]:GetValue(), _o2090.Yaw)
        for _o2095, _o2096 in pairs(_o2090.Highlights) do
          if not _o2090.Items[_o2095] then
            _o2096:Destroy()
            _o2090.Highlights[_o2095] = nil
            _o2090.Ghosts[_o2095]:Destroy()
            _o2090.Ghosts[_o2095] = nil
          end
        end
        for _o2097, _o2098 in pairs(_o2094) do
          if not _o2090.Highlights[_o2097] then
            _o2090.Highlights[_o2097] = LumberLibrary:CreateSelectionHighlight(_o2097)
            _o2090.Ghosts[_o2097] = LumberLibrary:CreateItemGhost(_o2097, _o2091)
          end
          _o2090.Highlights[_o2097].OutlineColor = _o2091
          _o2090.Ghosts[_o2097]:PivotTo(_o2098)
        end
        _o2090.Frame.BackgroundColor3 = _o2091
        task.wait(0.14999999999999999)
      end
    end)
    Utility:Notify(false, "Drag a box around your items, click an item to add or remove it, hold Shift to add to the selection!")
  end}, "WriteHere")
  Sections[_o2064]:Button({Name = "Organize Selected Items", KeybindEnabled = true, Callback = function()
    local _o2099, _o2100, _o2101 = Maid.ItemOrganizer, Utility:GetHumanoidRootPart(), {}
    for _o2102 in pairs(_o2099 and _o2099.Items or {}) do
      if _o2102.Parent and LumberLibrary:IsOrganizable(_o2102) then
        table.insert(_o2101, _o2102)
      end
    end
    if #_o2101 == 0 or not _o2100 then
      Utility:Notify(false, "Enable the Item Organizer and select some items first!")
      return
    end
    if Maid.ItemOrganizerJob and coroutine.status(Maid.ItemOrganizerJob) ~= "dead" then
      Utility:Notify(false, "Already organizing, wait a moment!")
      return
    end
    Maid.ItemOrganizerJob = task.spawn(function()
      local _o2103, _o2104 = NonomyLibrary:ReturnFeatures(), _o2100.CFrame
      local _o2105, _o2106 = LumberLibrary:GetOrganizeTargets(_o2101, _o2103["Group_Layout"]:GetSelected(), _o2103["Group_Spacing"]:GetValue(), _o2099.Yaw), 0
      for _o2107, _o2108 in pairs(_o2105) do
        if _o2107.Parent then
          _o2100.CFrame = CFrame.new(_o2107:GetPivot().Position + Vector3.new(0, 6, 6))
          task.wait(0.29999999999999999)
          if LumberLibrary:ClaimItem(_o2107, 2) then
            LumberLibrary:MoveItem(_o2107, _o2108)
            _o2106 = _o2106 + 1
          end
        end
      end
      _o2100.CFrame = _o2104
      Utility:Notify(false, string.format("Organized %d of %d items!", _o2106, #_o2101))
    end)
  end}, "WriteHere")
  Sections[_o2064]:Button({Name = "Clear Selection", KeybindEnabled = true, Callback = function()
    if Maid.ItemOrganizer then
      Maid.ItemOrganizer.Items = {}
    end
  end}, "WriteHere")
  Sections[_o2064]:Keybind({Name = "Rotate Left Key", Default = Enum.KeyCode.E, Callback = function(_o2109)
  end}, "WriteHere")
  Sections[_o2064]:Keybind({Name = "Rotate Right Key", Default = Enum.KeyCode.R, Callback = function(_o2110)
  end}, "WriteHere")
  Sections[_o2064]:Slider({Name = "Group Spacing", DisplayMethod = "Tenths", Minimum = 0, Maximum = 5, Default = 0.5, Callback = function(_o2111)
  end}, "WriteHere")
  Sections[_o2064]:Slider({Name = "Rotation Step", DisplayMethod = "Round", Minimum = 5, Maximum = 90, Default = 45, Callback = function(_o2112)
  end}, "WriteHere")
  Sections[_o2064]:Dropdown({Name = "Group Layout", Search = false, Multi = false, Required = true, Options = {"Grid", "Row", "Stack"}, Default = 1, Callback = function(_o2113)
  end}, "WriteHere")
  Sections[_o2064]:ColorPicker({Name = "Selection Color", Default = Color3.fromRGB(80, 160, 255), Callback = function(_o2114)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Item Transport.lua"] = function(...)
  local _o2115 = "Item Transport"
  Sections[_o2115]:Toggle({Name = "Enable Item Transport", KeybindEnabled = true, Default = false, Callback = function(_o2116)
    if not _o2116 then
      Utility:KillMaidInstance("ItemTransport")
      return
    end
    Maid.ItemTransport = task.spawn(function()
      local _o2117 = Utility:GetHumanoidRootPart()
      local _o2118, _o2119, _o2120, _o2121 = _o2117 and _o2117.CFrame, {}, {}, 0
      while NonomyLibrary:ReturnFeatures()["Enable_Item_Transport"].State do
        local _o2122, _o2123, _o2124 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart(), LumberLibrary:GetOwnedPlot()
        local _o2125, _o2126 = _o2122["Transport_Destination"]:IsSelected("Base"), {}
        if _o2125 and not _o2124 then
          Utility:Notify(false, "Item Transport: claim a plot first to transport items to your base!")
          _o2122["Enable_Item_Transport"]:UpdateState(false, true)
          return
        end
        if _o2122["Transport_Selection"]:IsSelected("Manual") then
          for _o2127 in pairs(Maid.SelectedTransportItems and Maid.SelectedTransportItems.Items or {}) do
            if _o2127.Parent then
              table.insert(_o2126, _o2127)
            end
          end
        elseif _o2123 and _o2118 then
          _o2126 = LumberLibrary:GetTransportItems(_o2122["Transport_Items"]:GetOptions(), _o2122["Owned_Items_Only"].State, _o2122["Transport_Range"]:GetValue(), _o2118.Position)
        end
        local _o2128
        for _o2129, _o2130 in ipairs(_o2126) do
          local _o2131 = _o2124 and _o2125 and LumberLibrary:GetPlotFromPart(_o2130.PrimaryPart or _o2130:FindFirstChildWhichIsA("BasePart", true)) == _o2124
          if not _o2119[_o2130] and not _o2120[_o2130] and not _o2131 then
            _o2128 = _o2130
            break
          end
        end
        if not _o2128 then
          if _o2122["Stop_When_Done"].State then
            Utility:Notify(false, string.format("Item Transport: moved %d items!", _o2121))
            _o2122["Enable_Item_Transport"]:UpdateState(false, true)
            return
          end
          task.wait(1)
        elseif _o2123 then
          local _o2132, _o2133 = LumberLibrary:GetModelBounds(_o2128)
          local _o2134 = _o2125 and LumberLibrary:GetBaseDropCFrame(_o2124, _o2121).Position or (_o2118 * CFrame.new(0, 0, -8 - _o2121 % 4 * 4)).Position
          _o2123.CFrame = CFrame.new((_o2132 + _o2133) / 2 + Vector3.new(0, (_o2133.Y - _o2132.Y) / 2 + 3, 0))
          task.wait(0.29999999999999999)
          if LumberLibrary:ClaimItem(_o2128, 2) then
            local _o2135 = LumberLibrary:GetRestingCFrame(_o2128, _o2134, {Utility:GetCharacter()})
            for _o2136 = 1, 8 do
              LumberLibrary:MoveItem(_o2128, _o2135)
              task.wait(0.050000000000000003)
            end
            _o2123.CFrame = CFrame.new(_o2134 + Vector3.new(0, 4, 10))
            _o2119[_o2128] = true
            _o2121 = _o2121 + 1
            if Maid.SelectedTransportItems and Maid.SelectedTransportItems.Items[_o2128] then
              Maid.SelectedTransportItems.Items[_o2128] = nil
              Maid.SelectedTransportItems.Highlights[_o2128]:Destroy()
              Maid.SelectedTransportItems.Highlights[_o2128] = nil
            end
          else
            _o2120[_o2128] = true
          end
          task.wait(_o2122["Transport_Delay"]:GetValue())
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o2115]:CheckBox({Name = "Stop When Done", Default = true, Callback = function(_o2137)
  end}, "WriteHere")
  Sections[_o2115]:Slider({Name = "Transport Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.29999999999999999, Callback = function(_o2138)
  end}, "WriteHere")
  Sections[_o2115]:Dropdown({Name = "Transport Destination", Search = false, Multi = false, Required = true, Options = {"Base", "Player"}, Default = 1, Callback = function(_o2139)
  end}, "WriteHere")
  Sections[_o2115]:Divider()
  Sections[_o2115]:Button({Name = "Select Transport Items With Mouse", KeybindEnabled = true, Callback = function()
    if not Maid.SelectedTransportItems then
      Maid.SelectedTransportItems = {Items = {}, Highlights = {}, Destroy = function(_o2140)
        for _o2141, _o2142 in pairs(_o2140.Highlights) do
          _o2142:Destroy()
        end
      end}
    end
    Utility:Notify(false, "Click items to add or remove them, click anything else to finish!")
    Maid.TransportItemSelector = Utility:GetMouse().Button1Down:Connect(function()
      local _o2143, _o2144 = LumberLibrary:GetItemFromPart(Utility:GetMouse().Target, NonomyLibrary:ReturnFeatures()["Owned_Items_Only"].State), Maid.SelectedTransportItems
      if not _o2143 or not _o2144 or not LumberLibrary:IsMovableItem(_o2143) then
        local _o2145 = 0
        for _o2146 in pairs(_o2144 and _o2144.Items or {}) do
          _o2145 = _o2145 + 1
        end
        Utility:KillMaidInstance("TransportItemSelector")
        Utility:Notify(false, string.format("Finished selecting, %d items selected!", _o2145))
        return
      end
      if _o2144.Items[_o2143] then
        _o2144.Items[_o2143] = nil
        _o2144.Highlights[_o2143]:Destroy()
        _o2144.Highlights[_o2143] = nil
      else
        _o2144.Items[_o2143] = true
        _o2144.Highlights[_o2143] = LumberLibrary:CreateSelectionHighlight(_o2143)
      end
      NonomyLibrary:ReturnFeatures()["Transport_Selection"]:UpdateSelection("Manual")
    end)
  end}, "WriteHere")
  Sections[_o2115]:Button({Name = "Clear Transport Selection", KeybindEnabled = true, Callback = function()
    Utility:KillMaidInstance("TransportItemSelector")
    Utility:KillMaidInstance("SelectedTransportItems")
  end}, "WriteHere")
  Sections[_o2115]:CheckBox({Name = "Owned Items Only", Default = true, Callback = function(_o2147)
  end}, "WriteHere")
  Sections[_o2115]:Slider({Name = "Transport Range", DisplayMethod = "Round", Minimum = 50, Maximum = 5000, Default = 1000, Callback = function(_o2148)
  end}, "WriteHere")
  Sections[_o2115]:Dropdown({Name = "Transport Selection", Search = false, Multi = false, Required = true, Options = {"Automatic", "Manual"}, Default = 1, Callback = function(_o2149)
  end}, "WriteHere")
  Sections[_o2115]:Dropdown({Name = "Transport Items", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetItemCategories(), Default = {}, Callback = function(_o2150)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Land Management.lua"] = function(...)
  local _o2151 = "Land Management"
  Sections[_o2151]:Button({Name = "Claim Land", KeybindEnabled = true, Callback = function()
    local _o2152, _o2153, _o2154 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart(), LumberLibrary:GetStoreNPC("Ruhven")
    if LumberLibrary:GetOwnedPlot() then
      Utility:Notify(false, "You already own a plot!")
      return
    end
    local _o2155 = _o2152["Claim_Plot_Choice"]:IsSelected("Manual") and Maid.SelectedClaimPlot and Maid.SelectedClaimPlot.Plot or LumberLibrary:PickFreePlot(_o2152["Claim_Plot_Choice"]:GetSelected(), _o2153 and _o2153.Position or Vector3.zero)
    if not _o2153 or not _o2154 or not _o2155 or _o2155.Owner.Value ~= nil then
      Utility:Notify(false, _o2155 and "That plot is not free anymore, pick another one!" or "Could not find a free plot or the land agent!")
      return
    end
    Maid.ClaimLand = task.spawn(function()
      local _o2156, _o2157, _o2158 = _o2153.CFrame, nil, nil
      Maid.ClaimLandPrompt = Services.ReplicatedStorage.NPCDialog.PromptChat.OnClientEvent:Connect(function(_o2159, _o2160)
        if _o2159 then
          _o2157 = _o2160
        end
      end)
      Maid.ClaimLandMode = Services.ReplicatedStorage.PropertyPurchasing.ClientEnterPropertyPurchaseMode.OnClientEvent:Connect(function(_o2161)
        _o2158 = _o2161
      end)
      _o2153.CFrame = _o2154.HumanoidRootPart.CFrame * CFrame.new(0, 0, -4)
      task.wait(0.40000000000000002)
      local _o2162 = tick()
      for _o2163 = 1, 2 do
        if _o2158 then
          break
        end
        if _o2157 then
          LumberLibrary:SendChatChoice(_o2157, "EndChat")
          LumberLibrary:SetChatting(0)
          _o2157 = nil
        end
        LumberLibrary:PromptChat(_o2154)
        _o2162 = tick()
        repeat
          task.wait(0.10000000000000001)
        until _o2157 or tick() - _o2162 > 5
        if _o2157 then
          LumberLibrary:SetChatting(1)
          for _o2164, _o2165 in ipairs({"Initiate", "Yes", "EnterPurchase"}) do
            LumberLibrary:SendChatChoice(_o2157, _o2165)
          end
        end
        _o2162 = tick()
        repeat
          task.wait(0.10000000000000001)
        until _o2158 or tick() - _o2162 > 5
      end
      Utility:KillMaidInstance("ClaimLandPrompt")
      Utility:KillMaidInstance("ClaimLandMode")
      if not _o2158 then
        Utility:Notify(false, "The land agent did not open the land menu, try again!")
      elseif _o2158 > LumberLibrary:GetMoney() then
        Utility:Notify(false, string.format("You need $%d to claim land!", _o2158))
      else
        LumberLibrary:PurchaseProperty(_o2155)
        _o2162 = tick()
        repeat
          task.wait(0.20000000000000001)
        until LumberLibrary:GetOwnedPlot() or tick() - _o2162 > 6
      end
      if _o2157 then
        LumberLibrary:SendChatChoice(_o2157, "EndChat")
        LumberLibrary:SetChatting(0)
      end
      LumberLibrary:ExitPropertyPurchaseMode()
      task.wait(0.5)
      local _o2166 = LumberLibrary:GetOwnedPlot()
      if _o2166 then
        Utility:Notify(false, "Claimed your plot!")
        Utility:KillMaidInstance("SelectedClaimPlot")
        Utility:KillMaidInstance("ClaimPlotHighlight")
      elseif _o2158 and _o2158 <= LumberLibrary:GetMoney() then
        Utility:Notify(false, "Could not claim that plot, try another one!")
      end
      _o2153.CFrame = _o2166 and _o2152["Teleport_After_Claiming"].State and LumberLibrary:GetPlotTeleportCFrame(_o2166, "Plot Center") or _o2156
    end)
  end}, "WriteHere")
  Sections[_o2151]:Button({Name = "Select Plot With Mouse", KeybindEnabled = true, Callback = function()
    Utility:Notify(false, "Click a free plot to select it!")
    Maid.ClaimPlotSelector = Utility:GetMouse().Button1Down:Connect(function()
      local _o2167 = LumberLibrary:GetPlotFromPart(Utility:GetMouse().Target)
      if not _o2167 or _o2167.Owner.Value ~= nil then
        Utility:Notify(false, "That is not a free plot, click another one!")
        return
      end
      Utility:KillMaidInstance("ClaimPlotSelector")
      Maid.SelectedClaimPlot = {Plot = _o2167}
      Maid.ClaimPlotHighlight = LumberLibrary:CreateSelectionHighlight(_o2167)
      NonomyLibrary:ReturnFeatures()["Claim_Plot_Choice"]:UpdateSelection("Manual")
      Utility:Notify(false, "Selected that plot!")
    end)
  end}, "WriteHere")
  Sections[_o2151]:CheckBox({Name = "Teleport After Claiming", Default = true, Callback = function(_o2168)
  end}, "WriteHere")
  Sections[_o2151]:Dropdown({Name = "Claim Plot Choice", Search = false, Multi = false, Required = true, Options = {"Closest", "Random", "Furthest From Players", "Manual"}, Default = 1, Callback = function(_o2169)
  end}, "WriteHere")
  Sections[_o2151]:Divider()
  Sections[_o2151]:Button({Name = "Teleport To Base", KeybindEnabled = true, Callback = function()
    local _o2170, _o2171 = LumberLibrary:GetOwnedPlot(), Utility:GetHumanoidRootPart()
    if not _o2170 or not _o2171 then
      Utility:Notify(false, "You need to claim a plot first!")
      return
    end
    _o2171.CFrame = LumberLibrary:GetPlotTeleportCFrame(_o2170, NonomyLibrary:ReturnFeatures()["Base_Teleport_Spot"]:GetSelected())
  end}, "WriteHere")
  Sections[_o2151]:Button({Name = "Max Land", KeybindEnabled = true, Callback = function()
    local _o2172 = LumberLibrary:GetOwnedPlot()
    if not _o2172 then
      Utility:Notify(false, "You need to claim a plot first!")
      return
    end
    local _o2173 = LumberLibrary:GetMissingLandSquares(_o2172)
    if #_o2173 == 0 then
      Utility:Notify(false, "Your land is already maxed!")
      return
    end
    Maid.MaxLand = task.spawn(function()
      for _o2174, _o2175 in ipairs(_o2173) do
        LumberLibrary:ExpandLand(_o2172, _o2175)
        task.wait(0.10000000000000001)
      end
      Utility:Notify(false, string.format("Expanded your land by %d plots!", #_o2173))
    end)
  end}, "WriteHere")
  Sections[_o2151]:Dropdown({Name = "Base Teleport Spot", Search = false, Multi = false, Required = true, Options = {"Plot Center", "Above Plot"}, Default = 1, Callback = function(_o2176)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Perception Options.lua"] = function(...)
  local _o2177 = "Perception Options"
  Sections[_o2177]:Toggle({Name = "Enable Tree ESP", KeybindEnabled = true, Default = false, Callback = function(_o2178)
    if not _o2178 then
      if Maid.TreeESP ~= nil then
        Maid.TreeESP.Disable()
      end
      Maid.TreeESP = nil
      return
    end
    local _o2179, _o2180, _o2181 = setmetatable({}, {__mode = "k"}), {}, 0
    Maid.TreeESP = PerceptionLibrary.AddEntityFolder(function()
      local _o2182 = {}
      _o2180 = {}
      local _o2183, _o2184 = NonomyLibrary:ReturnFeatures(), Services.Workspace.CurrentCamera.CFrame.Position
      local _o2185 = _o2183["Tree_ESP_Distance"]:GetValue()
      for _o2186, _o2187 in ipairs(LumberLibrary:GetStandingTrees(_o2183["Tree_ESP_Types"]:GetOptions())) do
        if (_o2187:GetPivot().Position - _o2184).Magnitude <= _o2185 then
          if not _o2179[_o2187] then
            _o2181 = _o2181 + 1
            _o2179[_o2187] = "Tree" .. _o2181
          end
          _o2180[_o2179[_o2187]] = _o2187
          _o2182[_o2179[_o2187]] = _o2187:GetPivot().Position
        end
      end
      return _o2182
    end, "Trees", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Tree_ESP_Color"].Color, Update = {UpdateInterval = 1}}, {GetPosition = function(_o2188)
        local _o2189 = _o2180[_o2188.Name]
        return _o2189 and _o2189.Parent and _o2189:GetPivot().Position or nil
      end, GetName = function(_o2190)
          local _o2191 = _o2180[_o2190.Name]
          if not _o2191 then
            return ""
          end
          return NonomyLibrary:ReturnFeatures()["Show_Tree_Type"].State and LumberLibrary:GetTreeClass(_o2191) or "Tree"
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Tree_ESP_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o2177]:CheckBox({Name = "Show Tree Type", Default = true, Callback = function(_o2192)
  end}, "WriteHere")
  Sections[_o2177]:Slider({Name = "Tree ESP Distance", DisplayMethod = "Round", Minimum = 100, Maximum = 10000, Default = 2000, Callback = function(_o2193)
  end}, "WriteHere")
  Sections[_o2177]:Dropdown({Name = "Tree ESP Types", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetTreeClasses(), Default = {}, Callback = function(_o2194)
  end}, "WriteHere")
  Sections[_o2177]:ColorPicker({Name = "Tree ESP Color", Default = Color3.fromRGB(85, 200, 85), Callback = function(_o2195)
  end}, "WriteHere")
  Sections[_o2177]:Divider()
  Sections[_o2177]:Toggle({Name = "Enable Log ESP", KeybindEnabled = true, Default = false, Callback = function(_o2196)
    if not _o2196 then
      if Maid.LogESP ~= nil then
        Maid.LogESP.Disable()
      end
      Maid.LogESP = nil
      return
    end
    local _o2197, _o2198, _o2199 = setmetatable({}, {__mode = "k"}), {}, 0
    Maid.LogESP = PerceptionLibrary.AddEntityFolder(function()
      local _o2200 = {}
      _o2198 = {}
      local _o2201, _o2202 = NonomyLibrary:ReturnFeatures(), Services.Workspace.CurrentCamera.CFrame.Position
      local _o2203 = _o2201["Log_ESP_Distance"]:GetValue()
      for _o2204, _o2205 in ipairs(LumberLibrary:GetLogs(_o2201["Owned_Logs_Only"].State, _o2201["Log_ESP_Types"]:GetOptions())) do
        if (_o2205:GetPivot().Position - _o2202).Magnitude <= _o2203 then
          if not _o2197[_o2205] then
            _o2199 = _o2199 + 1
            _o2197[_o2205] = "Log" .. _o2199
          end
          _o2198[_o2197[_o2205]] = _o2205
          _o2200[_o2197[_o2205]] = _o2205:GetPivot().Position
        end
      end
      return _o2200
    end, "Logs", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Log_ESP_Color"].Color, Update = {UpdateInterval = 0.5}}, {GetPosition = function(_o2206)
        local _o2207 = _o2198[_o2206.Name]
        return _o2207 and _o2207.Parent and _o2207:GetPivot().Position or nil
      end, GetName = function(_o2208)
          local _o2209 = _o2198[_o2208.Name]
          if not _o2209 then
            return ""
          end
          return LumberLibrary:GetTreeClass(_o2209) .. " Log"
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Log_ESP_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o2177]:CheckBox({Name = "Owned Logs Only", Default = false, Callback = function(_o2210)
  end}, "WriteHere")
  Sections[_o2177]:Slider({Name = "Log ESP Distance", DisplayMethod = "Round", Minimum = 100, Maximum = 10000, Default = 2000, Callback = function(_o2211)
  end}, "WriteHere")
  Sections[_o2177]:Dropdown({Name = "Log ESP Types", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetTreeClasses(), Default = {}, Callback = function(_o2212)
  end}, "WriteHere")
  Sections[_o2177]:ColorPicker({Name = "Log ESP Color", Default = Color3.fromRGB(200, 140, 70), Callback = function(_o2213)
  end}, "WriteHere")
  Sections[_o2177]:Divider()
  Sections[_o2177]:Toggle({Name = "Enable Wood Value Display", KeybindEnabled = true, Default = false, Callback = function(_o2214)
    if not _o2214 then
      if Maid.WoodValueDisplay ~= nil then
        Maid.WoodValueDisplay.Disable()
      end
      Maid.WoodValueDisplay = nil
      return
    end
    local _o2215, _o2216, _o2217, _o2218, _o2219 = {}, 0, setmetatable({}, {__mode = "k"}), {}, 0
    Maid.WoodValueDisplay = PerceptionLibrary.AddEntityFolder(function()
      local _o2220 = {}
      _o2218 = {}
      local _o2221, _o2222 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart()
      local _o2223 = _o2221["Value_Display_Distance"]:GetValue()
      _o2215 = LumberLibrary:LoadWoodValues()
      _o2216 = 0
      for _o2224 in pairs(LumberLibrary:GetOwnedWood()) do
        local _o2225 = LumberLibrary:IsPlank(_o2224)
        _o2216 = _o2216 + (LumberLibrary:GetWoodValue(_o2224, _o2215) or 0)
        if _o2222 and (_o2225 and _o2221["Show_Plank_Values"].State or not _o2225 and _o2221["Show_Log_Values"].State) and (_o2224:GetPivot().Position - _o2222.Position).Magnitude <= _o2223 then
          if not _o2217[_o2224] then
            _o2219 = _o2219 + 1
            _o2217[_o2224] = "Wood" .. _o2219
          end
          _o2218[_o2217[_o2224]] = _o2224
          _o2220[_o2217[_o2224]] = _o2224:GetPivot().Position
        end
      end
      return _o2220
    end, "Wood Values", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Value_Text_Color"].Color, Update = {UpdateInterval = 1}}, {GetPosition = function(_o2226)
        local _o2227 = _o2218[_o2226.Name]
        return _o2227 and _o2227.Parent and _o2227:GetPivot().Position or nil
      end, GetName = function(_o2228)
          local _o2229 = _o2218[_o2228.Name]
          if not _o2229 then
            return ""
          end
          local _o2230 = LumberLibrary:GetWoodValue(_o2229, _o2215)
          local _o2231 = _o2230 and string.format("$%d", math.floor(_o2230)) or "$?"
          if NonomyLibrary:ReturnFeatures()["Show_Total_Value"].State then
            _o2231 = _o2231 .. string.format(" (total $%d)", math.floor(_o2216))
          end
          return _o2231
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Value_Text_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o2177]:CheckBox({Name = "Show Log Values", Default = true, Callback = function(_o2232)
  end}, "WriteHere")
  Sections[_o2177]:CheckBox({Name = "Show Plank Values", Default = true, Callback = function(_o2233)
  end}, "WriteHere")
  Sections[_o2177]:CheckBox({Name = "Show Total Value", Default = true, Callback = function(_o2234)
  end}, "WriteHere")
  Sections[_o2177]:Slider({Name = "Value Display Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 2000, Default = 300, Callback = function(_o2235)
  end}, "WriteHere")
  Sections[_o2177]:ColorPicker({Name = "Value Text Color", Default = Color3.fromRGB(120, 255, 120), Callback = function(_o2236)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Sawmill Whitelist.lua"] = function(...)
  local _o2237 = "Sawmill Whitelist"
  Sections[_o2237]:Toggle({Name = "Enable Whitelist Mode", KeybindEnabled = true, Default = false, Callback = function(_o2238)
    if not _o2238 then
      Utility:KillMaidInstance("SawmillWhitelistClick")
      Utility:KillMaidInstance("SawmillWhitelistRefresh")
      Utility:KillMaidInstance("SawmillWhitelistHighlights")
      return
    end
    Maid.SawmillWhitelistHighlights = {Highlights = {}, Destroy = function(_o2239)
      for _o2240, _o2241 in pairs(_o2239.Highlights) do
        _o2241:Destroy()
      end
    end}
    Maid.SawmillWhitelistRefresh = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Whitelist_Mode"].State do
        local _o2242, _o2243, _o2244, _o2245 = LumberLibrary:GetOwnedPlot(), LumberLibrary:LoadSawmillGroups()[NonomyLibrary:ReturnFeatures()["Sawmill_Group"]:GetSelected()], Maid.SawmillWhitelistHighlights and Maid.SawmillWhitelistHighlights.Highlights or {}, {}
        for _o2246, _o2247 in ipairs(_o2242 and _o2243 and LumberLibrary:GetGroupSawmills(_o2243, _o2242) or {}) do
          _o2245[_o2247] = true
          if not _o2244[_o2247] or not _o2244[_o2247].Parent then
            _o2244[_o2247] = LumberLibrary:CreateSelectionHighlight(_o2247)
          end
        end
        for _o2248, _o2249 in pairs(_o2244) do
          if not _o2245[_o2248] then
            _o2249:Destroy()
            _o2244[_o2248] = nil
          end
        end
        task.wait(0.5)
      end
    end)
    Maid.SawmillWhitelistClick = Utility:GetMouse().Button1Down:Connect(function()
      local _o2250 = LumberLibrary:GetSawmillFromPart(Utility:GetMouse().Target)
      local _o2251, _o2252, _o2253, _o2254 = _o2250 and _o2250:FindFirstChild("Owner"), LumberLibrary:GetOwnedPlot(), NonomyLibrary:ReturnFeatures()["Sawmill_Group"]:GetSelected(), LumberLibrary:LoadSawmillGroups()
      if not _o2251 or _o2251.Value ~= Utility:GetPlayer() or not _o2252 then
        return
      end
      if not _o2253 or not _o2254[_o2253] then
        Utility:Notify(false, "Create a sawmill group first!")
        return
      end
      local _o2255 = LumberLibrary:FindSawmillEntry(_o2254[_o2253], _o2250, _o2252)
      if _o2255 then
        table.remove(_o2254[_o2253], _o2255)
        Utility:Notify(false, string.format("Removed that sawmill from %s!", _o2253))
      else
        table.insert(_o2254[_o2253], LumberLibrary:GetSawmillEntry(_o2250, _o2252))
        Utility:Notify(false, string.format("Whitelisted that sawmill in %s!", _o2253))
      end
      LumberLibrary:SaveSawmillGroups(_o2254)
    end)
    Utility:Notify(false, "Click your sawmills to whitelist or remove them!")
  end}, "WriteHere")
  Sections[_o2237]:Button({Name = "Create Sawmill Group", KeybindEnabled = true, Callback = function()
    local _o2256 = NonomyLibrary:ReturnFeatures()
    local _o2257, _o2258 = (_o2256["Sawmill_Group_Name"]:GetInput() or ""):match("^%s*(.-)%s*$"), LumberLibrary:LoadSawmillGroups()
    if _o2257 == "" then
      Utility:Notify(false, "Type a name for the sawmill group first!")
      return
    end
    if _o2258[_o2257] then
      Utility:Notify(false, string.format("%s already exists!", _o2257))
      return
    end
    _o2258[_o2257] = {}
    LumberLibrary:SaveSawmillGroups(_o2258)
    _o2256["Sawmill_Group"]:ClearOptions()
    _o2256["Sawmill_Group"]:InsertOptions(LumberLibrary:GetSawmillGroupNames(_o2258))
    _o2256["Sawmill_Group"]:UpdateSelection(_o2257)
    Utility:Notify(false, string.format("Created the %s sawmill group!", _o2257))
  end}, "WriteHere")
  Sections[_o2237]:Button({Name = "Delete Sawmill Group", KeybindEnabled = true, Callback = function()
    local _o2259 = NonomyLibrary:ReturnFeatures()
    local _o2260, _o2261 = _o2259["Sawmill_Group"]:GetSelected(), LumberLibrary:LoadSawmillGroups()
    if not _o2260 or not _o2261[_o2260] then
      Utility:Notify(false, "Select a sawmill group to delete!")
      return
    end
    _o2261[_o2260] = nil
    LumberLibrary:SaveSawmillGroups(_o2261)
    _o2259["Sawmill_Group"]:ClearOptions()
    _o2259["Sawmill_Group"]:InsertOptions(LumberLibrary:GetSawmillGroupNames(_o2261))
    Utility:Notify(false, string.format("Deleted the %s sawmill group!", _o2260))
  end}, "WriteHere")
  Sections[_o2237]:Dropdown({Name = "Sawmill Group", Search = true, Multi = false, Required = true, Options = LumberLibrary:GetSawmillGroupNames(LumberLibrary:LoadSawmillGroups()), Default = 1, Callback = function(_o2262)
  end}, "WriteHere")
  Sections[_o2237]:Input({Name = "Sawmill Group Name", Default = "", PlaceholderText = "Modding", ClearOnFocus = false, Callback = function(_o2263)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Tree Chopping.lua"] = function(...)
  local _o2264 = "Tree Chopping"
  Sections[_o2264]:Toggle({Name = "Enable Auto Chop", KeybindEnabled = true, Default = false, Callback = function(_o2265)
    if not _o2265 then
      Utility:KillMaidInstance("AutoChop")
      return
    end
    Maid.AutoChop = task.spawn(function()
      local _o2266 = Utility:GetHumanoidRootPart()
      local _o2267, _o2268, _o2269, _o2270, _o2271, _o2272, _o2273, _o2274, _o2275, _o2276 = _o2266 and _o2266.CFrame, nil, 0, {}, nil, nil, nil, nil, 0, tick()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Chop"].State do
        local _o2277, _o2278 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart()
        local _o2279, _o2280, _o2281, _o2282, _o2283, _o2284, _o2285, _o2286, _o2287, _o2288 = _o2277["Teleport_To_Trees"].State, _o2277["Chop_Range"]:GetValue(), _o2277["Chop_Tree_Selection"]:IsSelected("Manual"), _o2277["Felled_Log_Destination"]:GetSelected(), LumberLibrary:GetOwnedPlot(), nil, nil, nil, nil, nil
        if _o2277["Limit_Tree_Amount"].State and _o2269 >= _o2277["Tree_Amount"]:GetValue() then
          Utility:Notify(false, string.format("Auto Chop: reached the Tree Amount limit (%d)!", _o2269))
          _o2277["Enable_Auto_Chop"]:UpdateState(false, true)
          return
        end
        if _o2271 and not LumberLibrary:IsStandingTree(_o2271) then
          local _o2289, _o2290 = tick(), nil
          repeat
            _o2290 = LumberLibrary:GetNewLog(_o2274)
            task.wait(0.10000000000000001)
          until _o2290 or tick() - _o2289 > 3
          _o2269 = _o2269 + 1
          _o2271 = nil
          if _o2281 then
            Utility:KillMaidInstance("SelectedChopTree")
            Utility:KillMaidInstance("ChopTreeHighlight")
          end
          local _o2291
          if _o2282 == "Base" and _o2283 then
            _o2291 = LumberLibrary:GetBaseDropCFrame(_o2283, _o2269 - 1).Position
          elseif _o2282 == "Start Position" and _o2267 then
            _o2291 = (_o2267 * CFrame.new(0, 0, -10)).Position
          end
          if _o2290 and _o2291 and _o2278 then
            local _o2292, _o2293 = {_o2290}, tick()
            while #_o2292 > 0 and _o2277["Enable_Auto_Chop"].State and tick() - _o2293 < 300 do
              local _o2294 = _o2292[1]
              local _o2295 = _o2294 and _o2294.Parent and LumberLibrary:GetWoodPieces(_o2294)[1]
              local _o2296 = _o2295 and _o2295.Part
              if _o2296 then
                local _o2297, _o2298 = LumberLibrary:GetModelBounds(_o2294)
                _o2294.PrimaryPart = _o2296
                _o2278.CFrame = CFrame.new((_o2297 + _o2298) / 2 + Vector3.new(0, (_o2298.Y - _o2297.Y) / 2 + 3, 0))
                task.wait(0.5)
              end
              if not _o2296 then
                table.remove(_o2292, 1)
              elseif LumberLibrary:ClaimItem(_o2294, 3) then
                local _o2299 = LumberLibrary:GetRestingCFrame(_o2294, _o2291, {Utility:GetCharacter()})
                if _o2277["Bring_Method"]:IsSelected("Drag") then
                  local _o2300 = _o2294:GetPivot()
                  local _o2301, _o2302 = _o2300 + Vector3.new(0, 10, 0), math.max(1, math.ceil((_o2299.Position - _o2300.Position).Magnitude / 15))
                  for _o2303 = 1, _o2302 do
                    local _o2304 = _o2301:Lerp(_o2299 + Vector3.new(0, 10, 0), _o2303 / _o2302)
                    _o2278.CFrame = CFrame.new(_o2304.Position + Vector3.new(0, 8, 8))
                    LumberLibrary:MoveItem(_o2294, _o2304)
                    task.wait(0.050000000000000003)
                  end
                end
                LumberLibrary:MoveItem(_o2294, _o2299)
                _o2278.CFrame = CFrame.new(_o2291 + Vector3.new(0, 4, 12))
                task.wait(0.5)
                table.remove(_o2292, 1)
              else
                local _o2305, _o2306 = LumberLibrary:GetSplitCut(_o2296)
                local _o2307, _o2308, _o2309, _o2310, _o2311 = LumberLibrary:GetOwnedWood(), 0, tick(), tick(), false
                while _o2305 and _o2305.Parent == _o2294 and _o2277["Enable_Auto_Chop"].State and not _o2311 and tick() - _o2309 < 10 and tick() - _o2310 < 120 do
                  local _o2312 = LumberLibrary:GetSectionPoint(_o2305, _o2306)
                  if (_o2312 - _o2278.Position).Magnitude > 8 then
                    _o2278.CFrame = CFrame.new(_o2312 + Vector3.new(0, 3, 3), _o2312)
                    task.wait(0.20000000000000001)
                  end
                  LumberLibrary:CutSection(_o2294, _o2272, _o2305.ID.Value, _o2306, _o2273.Damage, _o2273.Cooldown)
                  task.wait(_o2273.Cooldown * 0.84999999999999998 + 0.029999999999999999)
                  local _o2313 = LumberLibrary:GetCutProgressAt(_o2294, _o2305, _o2306)
                  if _o2313 > _o2308 + 0.001 then
                    _o2308, _o2309 = _o2313, tick()
                  end
                  for _o2314 in pairs(LumberLibrary:GetOwnedWood()) do
                    if not _o2307[_o2314] then
                      table.insert(_o2292, _o2314)
                      _o2311 = true
                    end
                  end
                end
                if not _o2311 then
                  table.remove(_o2292, 1)
                end
              end
            end
          elseif _o2290 and _o2282 ~= "Leave It" and not _o2291 then
            Utility:Notify(false, "Auto Chop: claim a plot first to bring logs to your base")
          end
        end
        if _o2271 then
          _o2284 = _o2271
        elseif _o2281 then
          _o2284 = Maid.SelectedChopTree and Maid.SelectedChopTree.Tree
          if _o2284 and not LumberLibrary:IsStandingTree(_o2284) then
            Utility:KillMaidInstance("SelectedChopTree")
            Utility:KillMaidInstance("ChopTreeHighlight")
            Utility:Notify(false, "Your selected tree has been chopped down!")
            _o2284 = nil
          end
          if not _o2284 then
            _o2286 = "Auto Chop: select a tree with the mouse"
          end
        elseif _o2278 then
          _o2284 = LumberLibrary:FindChopTree(_o2278.Position, not _o2279 and _o2280 or nil, _o2277["Chop_Tree_Types"]:GetOptions(), _o2277["Pick_Largest_Trees"].State, _o2277["Skip_Trees_Being_Chopped"].State, _o2270)
          if not _o2284 then
            _o2286 = _o2279 and "Auto Chop: no matching trees found" or "Auto Chop: no matching trees within Chop Range, move closer or enable Teleport To Trees"
          end
        end
        if _o2284 then
          _o2285 = _o2277["Chop_Axe"]:IsSelected("Equipped Axe") and LumberLibrary:GetEquippedAxe() or LumberLibrary:GetBestAxe(_o2284.TreeClass.Value)
          if not _o2285 then
            _o2286 = _o2277["Chop_Axe"]:IsSelected("Equipped Axe") and "Auto Chop: equip an axe first" or "Auto Chop: you have no axe"
          end
        end
        if _o2284 and _o2285 and _o2278 then
          local _o2315 = LumberLibrary:GetTreeBase(_o2284)
          local _o2316 = (_o2315.Position - _o2278.Position).Magnitude
          _o2287, _o2288 = LumberLibrary:GetChopPlacement(_o2284)
          if not _o2287 then
            _o2270[_o2284] = true
            _o2271 = nil
            _o2286 = "Auto Chop: no safe spot to stand next to that tree, skipping it"
          elseif _o2279 and (_o2287.Position - _o2278.Position).Magnitude > 3 then
            _o2278.CFrame = _o2287
            _o2316 = (_o2315.Position - _o2287.Position).Magnitude
            task.wait(0.20000000000000001)
          end
          if _o2316 > _o2280 then
            _o2286 = "Auto Chop: tree is out of Chop Range, move closer or enable Teleport To Trees"
          end
        end
        if _o2286 ~= _o2268 then
          _o2268 = _o2286
          if _o2286 then
            Utility:Notify(false, _o2286)
          end
        end
        if _o2286 or not (_o2284 and _o2285 and _o2278) then
          task.wait(0.5)
        else
          local _o2317 = LumberLibrary:GetAxeStats(_o2285, _o2284.TreeClass.Value)
          if _o2284 ~= _o2271 then
            _o2271, _o2274 = _o2284, LumberLibrary:GetOwnedLogs()
            _o2275, _o2276 = LumberLibrary:GetCutProgress(_o2284), tick()
          end
          _o2272, _o2273 = _o2285, _o2317
          LumberLibrary:ChopTree(_o2284, _o2285, _o2317.Damage, _o2317.Cooldown, _o2288)
          task.wait(_o2317.Cooldown * 0.84999999999999998 + 0.029999999999999999)
          local _o2318 = LumberLibrary:IsStandingTree(_o2284) and LumberLibrary:GetCutProgress(_o2284) or _o2275 + 1
          if _o2318 > _o2275 + 0.001 then
            _o2275, _o2276 = _o2318, tick()
          elseif tick() - _o2276 > 10 then
            _o2270[_o2284] = true
            _o2271 = nil
            Utility:Notify(false, "Auto Chop: that tree stopped taking damage, skipping it")
          end
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o2264]:CheckBox({Name = "Teleport To Trees", Default = false, Callback = function(_o2319)
  end}, "WriteHere")
  Sections[_o2264]:CheckBox({Name = "Limit Tree Amount", Default = false, Callback = function(_o2320)
  end}, "WriteHere")
  Sections[_o2264]:Slider({Name = "Chop Range", DisplayMethod = "Round", Minimum = 5, Maximum = 30, Default = 20, Callback = function(_o2321)
  end}, "WriteHere")
  Sections[_o2264]:Slider({Name = "Tree Amount", DisplayMethod = "Round", Minimum = 1, Maximum = 50, Default = 5, Callback = function(_o2322)
  end}, "WriteHere")
  Sections[_o2264]:Dropdown({Name = "Chop Axe", Search = false, Multi = false, Required = true, Options = {"Best Axe", "Equipped Axe"}, Default = 1, Callback = function(_o2323)
  end}, "WriteHere")
  Sections[_o2264]:Divider()
  Sections[_o2264]:Dropdown({Name = "Felled Log Destination", Search = false, Multi = false, Required = true, Options = {"Leave It", "Base", "Start Position"}, Default = 1, Callback = function(_o2324)
  end}, "WriteHere")
  Sections[_o2264]:Dropdown({Name = "Bring Method", Search = false, Multi = false, Required = true, Options = {"Teleport", "Drag"}, Default = 1, Callback = function(_o2325)
  end}, "WriteHere")
  Sections[_o2264]:Divider()
  Sections[_o2264]:Button({Name = "Select Chop Tree With Mouse", KeybindEnabled = true, Callback = function()
    Utility:Notify(false, "Click a tree to select it!")
    Maid.ChopTreeSelector = Utility:GetMouse().Button1Down:Connect(function()
      local _o2326 = LumberLibrary:GetTreeFromPart(Utility:GetMouse().Target)
      if not _o2326 then
        Utility:Notify(false, "That is not a standing tree, click another one!")
        return
      end
      Utility:KillMaidInstance("ChopTreeSelector")
      Maid.SelectedChopTree = {Tree = _o2326}
      Maid.ChopTreeHighlight = LumberLibrary:CreateSelectionHighlight(_o2326)
      NonomyLibrary:ReturnFeatures()["Chop_Tree_Selection"]:UpdateSelection("Manual")
      Utility:Notify(false, string.format("Selected a %s tree!", _o2326.TreeClass.Value))
    end)
  end}, "WriteHere")
  Sections[_o2264]:CheckBox({Name = "Pick Largest Trees", Default = false, Callback = function(_o2327)
  end}, "WriteHere")
  Sections[_o2264]:CheckBox({Name = "Skip Trees Being Chopped", Default = true, Callback = function(_o2328)
  end}, "WriteHere")
  Sections[_o2264]:Dropdown({Name = "Chop Tree Selection", Search = false, Multi = false, Required = true, Options = {"Automatic", "Manual"}, Default = 1, Callback = function(_o2329)
  end}, "WriteHere")
  Sections[_o2264]:Dropdown({Name = "Chop Tree Types", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetTreeClasses(), Default = {}, Callback = function(_o2330)
  end}, "WriteHere")
  Sections[_o2264]:Divider()
  Sections[_o2264]:Toggle({Name = "Enable Axe Modifications", KeybindEnabled = true, Default = false, Callback = function(_o2331)
    if not _o2331 then
      Utility:KillMaidInstance("AxeModifications")
      Utility:KillMaidInstance("AxeModificationsRestore")
      return
    end
    Utility:KillMaidInstance("AxeModificationsRestore")
    local _o2332 = setmetatable({}, {__mode = "k"})
    Maid.AxeModificationsRestore = function()
      for _o2333, _o2334 in pairs(_o2332) do
        _o2333.SwingCooldown = _o2334.SwingCooldown
        _o2333.Range = _o2334.Range
      end
    end
    Maid.AxeModifications = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Axe_Modifications"].State do
        local _o2335 = NonomyLibrary:ReturnFeatures()
        for _o2336, _o2337 in ipairs(LumberLibrary:GetLiveAxes()) do
          if not _o2332[_o2337] then
            _o2332[_o2337] = {SwingCooldown = _o2337.SwingCooldown, Range = _o2337.Range}
          end
          _o2337.Range = _o2335["Axe_Range"]:GetValue()
          _o2337.SwingCooldown = _o2335["Remove_Swing_Cooldown"].State and math.min(_o2332[_o2337].SwingCooldown, 0.10000000000000001) or _o2332[_o2337].SwingCooldown
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
  Sections[_o2264]:CheckBox({Name = "Remove Swing Cooldown", Default = true, Callback = function(_o2338)
  end}, "WriteHere")
  Sections[_o2264]:Slider({Name = "Axe Range", DisplayMethod = "Round", Minimum = 5, Maximum = 50, Default = 15, Callback = function(_o2339)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Tree Finder.lua"] = function(...)
  local _o2340 = "Tree Finder"
  Sections[_o2340]:Toggle({Name = "Enable Tree Finder", KeybindEnabled = true, Default = false, Callback = function(_o2341)
    if not _o2341 then
      Utility:KillMaidInstance("TreeFinder")
      Utility:KillMaidInstance("FoundTrees")
      return
    end
    Maid.FoundTrees = {Trees = {}, Highlights = {}, Destroy = function(_o2342)
      for _o2343, _o2344 in pairs(_o2342.Highlights) do
        _o2344:Destroy()
      end
    end}
    Maid.TreeFinder = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Tree_Finder"].State do
        local _o2345, _o2346 = NonomyLibrary:ReturnFeatures(), Maid.FoundTrees
        local _o2347, _o2348 = _o2345["Find_Tree_Types"]:GetOptions(), false
        for _o2349, _o2350 in pairs(_o2347) do
          _o2348 = _o2348 or _o2350
        end
        if not _o2348 then
          Utility:Notify(false, "Tree Finder: pick at least one tree type to find!")
          _o2345["Enable_Tree_Finder"]:UpdateState(false, true)
          return
        end
        local _o2351, _o2352, _o2353, _o2354, _o2355 = {}, {}, {}, LumberLibrary:GetStandingTrees(_o2347), Services.Workspace.CurrentCamera.CFrame.Position
        table.sort(_o2354, function(_o2356, _o2357)
          return (_o2356:GetPivot().Position - _o2355).Magnitude < (_o2357:GetPivot().Position - _o2355).Magnitude
        end)
        for _o2358, _o2359 in ipairs(_o2354) do
          _o2351[_o2359] = true
          _o2352[_o2359] = _o2358 <= 30
          if not _o2346.Trees[_o2359] then
            local _o2360 = LumberLibrary:GetTreeClass(_o2359)
            _o2346.Trees[_o2359] = true
            _o2353[_o2360] = (_o2353[_o2360] or 0) + 1
          end
          if _o2345["Highlight_Found_Trees"].State and _o2352[_o2359] and not _o2346.Highlights[_o2359] then
            _o2346.Highlights[_o2359] = LumberLibrary:CreateSelectionHighlight(_o2359)
          end
          if _o2346.Highlights[_o2359] then
            _o2346.Highlights[_o2359].OutlineColor = _o2345["Found_Tree_Color"].Color
          end
        end
        if _o2345["Notify_When_Found"].State then
          local _o2361 = {}
          for _o2362, _o2363 in pairs(_o2353) do
            table.insert(_o2361, string.format("%dx %s", _o2363, _o2362))
          end
          if #_o2361 > 0 then
            Utility:Notify(false, "Tree Finder: found " .. table.concat(_o2361, ", ") .. "!")
          end
        end
        for _o2364 in pairs(_o2346.Trees) do
          if not _o2351[_o2364] then
            _o2346.Trees[_o2364] = nil
          end
        end
        for _o2365, _o2366 in pairs(_o2346.Highlights) do
          if not _o2352[_o2365] or not _o2345["Highlight_Found_Trees"].State then
            _o2366:Destroy()
            _o2346.Highlights[_o2365] = nil
          end
        end
        task.wait(_o2345["Finder_Scan_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2340]:CheckBox({Name = "Notify When Found", Default = true, Callback = function(_o2367)
  end}, "WriteHere")
  Sections[_o2340]:CheckBox({Name = "Highlight Found Trees", Default = true, Callback = function(_o2368)
  end}, "WriteHere")
  Sections[_o2340]:Slider({Name = "Finder Scan Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 2, Callback = function(_o2369)
  end}, "WriteHere")
  Sections[_o2340]:Dropdown({Name = "Find Tree Types", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetTreeClasses(), Default = {}, Callback = function(_o2370)
  end}, "WriteHere")
  Sections[_o2340]:ColorPicker({Name = "Found Tree Color", Default = Color3.fromRGB(255, 215, 0), Callback = function(_o2371)
  end}, "WriteHere")
  Sections[_o2340]:Divider()
  Sections[_o2340]:Button({Name = "Teleport To Found Tree", KeybindEnabled = true, Callback = function()
    local _o2372 = Utility:GetHumanoidRootPart()
    local _o2373 = _o2372 and LumberLibrary:FindChopTree(_o2372.Position, nil, NonomyLibrary:ReturnFeatures()["Find_Tree_Types"]:GetOptions(), false, false, nil)
    if not _o2373 then
      Utility:Notify(false, "No found trees to teleport to, pick tree types first!")
      return
    end
    _o2372.CFrame = LumberLibrary:GetChopPlacement(_o2373) or CFrame.new(LumberLibrary:GetTreeBase(_o2373).Position + Vector3.new(4, 4, 0))
  end}, "WriteHere")
  Sections[_o2340]:Button({Name = "Bring Found Tree", KeybindEnabled = true, Callback = function()
    local _o2374, _o2375 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart()
    local _o2376 = _o2375 and LumberLibrary:FindChopTree(_o2375.Position, nil, _o2374["Find_Tree_Types"]:GetOptions(), false, true, nil)
    if not _o2376 then
      Utility:Notify(false, "No found trees to bring, pick tree types first!")
      return
    end
    if _o2374["Enable_Auto_Chop"].State then
      Utility:Notify(false, "Turn off Auto Chop before bringing a found tree!")
      return
    end
    local _o2377 = {Selection = _o2374["Chop_Tree_Selection"]:GetSelected(), Teleport = _o2374["Teleport_To_Trees"].State, Limit = _o2374["Limit_Tree_Amount"].State, Amount = _o2374["Tree_Amount"]:GetValue()}
    Maid.SelectedChopTree = {Tree = _o2376}
    Maid.ChopTreeHighlight = LumberLibrary:CreateSelectionHighlight(_o2376)
    _o2374["Chop_Tree_Selection"]:UpdateSelection("Manual")
    _o2374["Teleport_To_Trees"]:UpdateState(true, true)
    _o2374["Limit_Tree_Amount"]:UpdateState(true, true)
    _o2374["Tree_Amount"]:UpdateValue(1)
    _o2374["Enable_Auto_Chop"]:UpdateState(true, true)
    local _o2378, _o2379 = LumberLibrary:GetOwnedLogs(), _o2375.Position
    Maid.BringFoundTree = task.spawn(function()
      local _o2380, _o2381 = tick(), nil
      repeat
        task.wait(0.5)
        local _o2382, _o2383 = LumberLibrary:GetNewLog(_o2378), LumberLibrary:GetOwnedPlot()
        local _o2384, _o2385 = _o2382 and LumberLibrary:GetWoodPieces(_o2382)[1], _o2374["Felled_Log_Destination"]:GetSelected()
        if _o2384 and not _o2381 and not LumberLibrary:IsStandingTree(_o2376) then
          local _o2386 = _o2385 ~= "Base" and _o2385 ~= "Start Position"
          if _o2385 == "Base" and _o2383 then
            _o2386 = LumberLibrary:GetPlotFromPart(_o2384.Part) == _o2383
          elseif _o2385 == "Start Position" then
            _o2386 = (_o2384.Part.Position - _o2379).Magnitude < 40
          end
          _o2381 = _o2386 and tick() or nil
        end
      until _o2381 and tick() - _o2381 > 30 or not _o2374["Enable_Auto_Chop"].State or tick() - _o2380 > 300
      _o2374["Enable_Auto_Chop"]:UpdateState(false, true)
      _o2374["Chop_Tree_Selection"]:UpdateSelection(_o2377.Selection)
      _o2374["Teleport_To_Trees"]:UpdateState(_o2377.Teleport, true)
      _o2374["Limit_Tree_Amount"]:UpdateState(_o2377.Limit, true)
      _o2374["Tree_Amount"]:UpdateValue(_o2377.Amount)
    end)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Vehicle Handling.lua"] = function(...)
  local _o2387 = "Vehicle Handling"
  Sections[_o2387]:Toggle({Name = "Enable Vehicle Modifications", KeybindEnabled = true, Default = false, Callback = function(_o2388)
    if not _o2388 then
      Utility:KillMaidInstance("VehicleModifications")
      Utility:KillMaidInstance("VehicleModificationsRestore")
      return
    end
    Utility:KillMaidInstance("VehicleModificationsRestore")
    local _o2389 = {}
    Maid.VehicleModificationsRestore = function()
      for _o2390, _o2391 in pairs(_o2389) do
        for _o2392, _o2393 in pairs(_o2391) do
          local _o2394 = _o2390:FindFirstChild(_o2392)
          if _o2394 then
            _o2394.Value = _o2393
          end
        end
      end
    end
    Maid.VehicleModifications = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Vehicle_Modifications"].State do
        local _o2395, _o2396 = NonomyLibrary:ReturnFeatures(), LumberLibrary:GetSeatedVehicle()
        local _o2397 = _o2396 and _o2396:FindFirstChild("Configuration")
        local _o2398, _o2399 = _o2397 and _o2397:FindFirstChild("MaxSpeed"), _o2397 and _o2397:FindFirstChild("SteerAngle")
        if _o2398 then
          if not _o2389[_o2397] then
            _o2389[_o2397] = {MaxSpeed = _o2398.Value, SteerAngle = _o2399 and _o2399.Value or nil}
          end
          local _o2400 = _o2389[_o2397].MaxSpeed * _o2395["Vehicle_Speed_Multiplier"]:GetValue()
          if math.abs(_o2398.Value - _o2400) > 0.001 then
            _o2398.Value = _o2400
          end
          if _o2399 and _o2389[_o2397].SteerAngle then
            local _o2401 = math.min(_o2389[_o2397].SteerAngle * _o2395["Vehicle_Steering_Multiplier"]:GetValue(), 1.3999999999999999)
            if math.abs(_o2399.Value - _o2401) > 0.001 then
              _o2399.Value = _o2401
            end
          end
          if _o2395["Keep_Vehicle_Upright"].State and LumberLibrary:IsTilted(_o2396, 65) then
            LumberLibrary:DragItem(_o2396)
            _o2396:PivotTo(LumberLibrary:GetUprightCFrame(_o2396))
          end
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o2387]:CheckBox({Name = "Keep Vehicle Upright", Default = false, Callback = function(_o2402)
  end}, "WriteHere")
  Sections[_o2387]:Slider({Name = "Vehicle Speed Multiplier", DisplayMethod = "Tenths", Minimum = 1, Maximum = 10, Default = 2, Callback = function(_o2403)
  end}, "WriteHere")
  Sections[_o2387]:Slider({Name = "Vehicle Steering Multiplier", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 5, Default = 1, Callback = function(_o2404)
  end}, "WriteHere")
  Sections[_o2387]:Divider()
  Sections[_o2387]:Button({Name = "Flip Vehicle Upright", KeybindEnabled = true, Callback = function()
    local _o2405 = LumberLibrary:GetSeatedVehicle()
    if not _o2405 then
      local _o2406, _o2407 = Utility:GetHumanoidRootPart(), 40
      for _o2408, _o2409 in ipairs(LumberLibrary:GetItemModels(true)) do
        if LumberLibrary:GetItemCategory(_o2409) == "Vehicle" and _o2406 and (_o2409:GetPivot().Position - _o2406.Position).Magnitude < _o2407 then
          _o2405, _o2407 = _o2409, (_o2409:GetPivot().Position - _o2406.Position).Magnitude
        end
      end
    end
    if not _o2405 then
      Utility:Notify(false, "Sit in or stand next to one of your vehicles first!")
      return
    end
    Maid.FlipVehicle = task.spawn(function()
      local _o2410 = LumberLibrary:GetUprightCFrame(_o2405)
      for _o2411 = 1, 10 do
        LumberLibrary:DragItem(_o2405)
        _o2405:PivotTo(_o2410)
        task.wait(0.050000000000000003)
      end
    end)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Vehicle Spawning.lua"] = function(...)
  local _o2412 = "Vehicle Spawning"
  Sections[_o2412]:Toggle({Name = "Enable Vehicle Color Rolling", KeybindEnabled = true, Default = false, Callback = function(_o2413)
    if not _o2413 then
      Utility:KillMaidInstance("VehicleColorRolling")
      return
    end
    Maid.VehicleColorRolling = task.spawn(function()
      local _o2414 = 0
      while NonomyLibrary:ReturnFeatures()["Enable_Vehicle_Color_Rolling"].State do
        local _o2415, _o2416 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart()
        local _o2417, _o2418 = _o2415["Target_Vehicle_Colors"]:GetOptions(), _o2415["Spawner_Selection"]:IsSelected("Manual") and Maid.SelectedSpawner and Maid.SelectedSpawner.Spawner or _o2416 and LumberLibrary:GetClosestSpawner(_o2416.Position)
        if not _o2418 or not _o2418.Parent then
          Utility:Notify(false, "Color Rolling: you need a vehicle spawner on your plot!")
          _o2415["Enable_Vehicle_Color_Rolling"]:UpdateState(false, true)
          return
        end
        local _o2419, _o2420 = LumberLibrary:GetSpawnerVehicle(_o2418), nil
        LumberLibrary:PressSpawner(_o2418)
        local _o2421 = tick()
        repeat
          task.wait(0.10000000000000001)
          _o2420 = LumberLibrary:GetSpawnerVehicle(_o2418)
        until _o2420 and _o2420 ~= _o2419 and LumberLibrary:GetVehicleColorName(_o2420) or tick() - _o2421 > 5
        local _o2422 = _o2420 and _o2420 ~= _o2419 and LumberLibrary:GetVehicleColorName(_o2420)
        _o2414 = _o2414 + 1
        if _o2422 and _o2417[_o2422] then
          if _o2415["Notify_On_Target_Color"].State then
            Utility:Notify(false, string.format("Color Rolling: rolled %s after %d tries!", _o2422, _o2414))
          end
          if _o2415["Stop_On_Target_Color"].State then
            _o2415["Enable_Vehicle_Color_Rolling"]:UpdateState(false, true)
            return
          end
        end
        task.wait(_o2415["Roll_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2412]:CheckBox({Name = "Stop On Target Color", Default = true, Callback = function(_o2423)
  end}, "WriteHere")
  Sections[_o2412]:CheckBox({Name = "Notify On Target Color", Default = true, Callback = function(_o2424)
  end}, "WriteHere")
  Sections[_o2412]:Slider({Name = "Roll Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 10, Default = 1, Callback = function(_o2425)
  end}, "WriteHere")
  Sections[_o2412]:Dropdown({Name = "Target Vehicle Colors", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetVehicleColorNames(), Default = {}, Callback = function(_o2426)
  end}, "WriteHere")
  Sections[_o2412]:Divider()
  Sections[_o2412]:Button({Name = "Select Spawner With Mouse", KeybindEnabled = true, Callback = function()
    Utility:Notify(false, "Click one of your vehicle spawners to select it!")
    Maid.SpawnerSelector = Utility:GetMouse().Button1Down:Connect(function()
      local _o2427 = LumberLibrary:GetSpawnerFromPart(Utility:GetMouse().Target)
      local _o2428 = _o2427 and _o2427:FindFirstChild("Owner")
      if not _o2428 or _o2428.Value ~= Utility:GetPlayer() then
        Utility:Notify(false, "That is not one of your vehicle spawners, click another one!")
        return
      end
      Utility:KillMaidInstance("SpawnerSelector")
      Maid.SelectedSpawner = {Spawner = _o2427}
      Maid.SpawnerHighlight = LumberLibrary:CreateSelectionHighlight(_o2427)
      NonomyLibrary:ReturnFeatures()["Spawner_Selection"]:UpdateSelection("Manual")
      Utility:Notify(false, "Selected your vehicle spawner!")
    end)
  end}, "WriteHere")
  Sections[_o2412]:Dropdown({Name = "Spawner Selection", Search = false, Multi = false, Required = true, Options = {"Closest Owned", "Manual"}, Default = 1, Callback = function(_o2429)
  end}, "WriteHere")
  Sections[_o2412]:Divider()
  Sections[_o2412]:Button({Name = "Respawn Vehicle", KeybindEnabled = true, Callback = function()
    local _o2430, _o2431 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart()
    local _o2432 = _o2430["Spawner_Selection"]:IsSelected("Manual") and Maid.SelectedSpawner and Maid.SelectedSpawner.Spawner or _o2431 and LumberLibrary:GetClosestSpawner(_o2431.Position)
    if not _o2432 or not _o2432.Parent then
      Utility:Notify(false, "You need a vehicle spawner on your plot!")
      return
    end
    Maid.RespawnVehicle = task.spawn(function()
      local _o2433, _o2434 = LumberLibrary:GetSpawnerVehicle(_o2432), nil
      LumberLibrary:PressSpawner(_o2432)
      local _o2435 = tick()
      repeat
        task.wait(0.10000000000000001)
        _o2434 = LumberLibrary:GetSpawnerVehicle(_o2432)
      until _o2434 and _o2434 ~= _o2433 or tick() - _o2435 > 5
      if not _o2434 or _o2434 == _o2433 then
        Utility:Notify(false, "The vehicle did not respawn, try again!")
        return
      end
      local _o2436, _o2437 = Utility:GetHumanoid(), _o2434:FindFirstChild("DriveSeat")
      if _o2430["Enter_Vehicle_After_Respawn"].State and _o2436 and _o2437 then
        _o2435 = tick()
        repeat
          Utility:GetHumanoidRootPart().CFrame = _o2437.CFrame + Vector3.new(0, 2.5, 0)
          task.wait(0.29999999999999999)
        until _o2437.Occupant == _o2436 or tick() - _o2435 > 4
      end
    end)
  end}, "WriteHere")
  Sections[_o2412]:CheckBox({Name = "Enter Vehicle After Respawn", Default = true, Callback = function(_o2438)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Features/Wood Selling.lua"] = function(...)
  local _o2439 = "Wood Selling"
  Sections[_o2439]:Toggle({Name = "Enable Auto Sell Wood", KeybindEnabled = true, Default = false, Callback = function(_o2440)
    if not _o2440 then
      Utility:KillMaidInstance("AutoSellWood")
      Utility:KillMaidInstance("SellWoodHold")
      Utility:KillMaidInstance("SellWoodCollision")
      return
    end
    Maid.AutoSellWood = task.spawn(function()
      local _o2441, _o2442 = nil, {}
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Sell_Wood"].State do
        local _o2443, _o2444, _o2445, _o2446, _o2447 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoidRootPart(), LumberLibrary:GetSellCFrame(), {}, nil
        if _o2443["Sell_Wood_Selection"]:IsSelected("Manual") then
          local _o2448 = Maid.SelectedSellWood
          for _o2449 in pairs(_o2448 and _o2448.Items or {}) do
            if LumberLibrary:IsOwnedWood(_o2449) then
              for _o2450, _o2451 in ipairs(LumberLibrary:GetWoodPieces(_o2449)) do
                table.insert(_o2446, _o2451)
              end
            end
          end
          if #_o2446 == 0 then
            _o2447 = "Auto Sell: select wood with the mouse"
          end
        else
          _o2446 = LumberLibrary:GetSellableWood(_o2443["Sell_Logs"].State, _o2443["Sell_Planks"].State, _o2443["Keep_Wood_Types"]:GetOptions())
        end
        if not _o2445 then
          _o2447 = "Auto Sell: could not find the Wood R Us furnace"
        end
        if _o2447 and _o2447 ~= _o2441 then
          Utility:Notify(false, _o2447)
        end
        _o2441 = _o2447
        if not _o2447 and _o2444 and #_o2446 > 0 then
          local _o2452 = _o2444.CFrame
          for _o2453, _o2454 in ipairs(_o2446) do
            if not _o2443["Enable_Auto_Sell_Wood"].State then
              break
            end
            local _o2455, _o2456 = _o2454.Wood, _o2454.Part
            if _o2455.Parent and _o2456.Parent == _o2455 and not (_o2442[_o2456] and tick() - _o2442[_o2456] < 60) then
              _o2455.PrimaryPart = _o2456
              _o2444.CFrame = CFrame.new(_o2456.Position + Vector3.new(0, 4, 4))
              task.wait(0.5)
              local _o2457 = LumberLibrary:GetMoney()
              if LumberLibrary:ClaimItem(_o2455, 2) then
                local _o2458, _o2459 = LumberLibrary:GetSellPlacement(_o2456), LumberLibrary:SetPieceCollision(_o2456, false)
                Maid.SellWoodCollision = function()
                  LumberLibrary:SetPartsCollision(_o2459, true)
                end
                if _o2443["Sell_Method"]:IsSelected("Drag") then
                  local _o2460 = _o2456.CFrame
                  local _o2461 = math.max(1, math.ceil((_o2458.Position - _o2460.Position).Magnitude / 15))
                  for _o2462 = 1, _o2461 do
                    local _o2463 = _o2460:Lerp(_o2458, _o2462 / _o2461)
                    _o2444.CFrame = _o2463 * CFrame.new(0, 4, 8)
                    LumberLibrary:HoldPiece(_o2456, _o2463)
                    task.wait(0.050000000000000003)
                  end
                end
                _o2444.CFrame = _o2445 * CFrame.new(0, 8, 14)
                Maid.SellWoodHold = Services.RunService.Heartbeat:Connect(function()
                  if _o2456.Parent == _o2455 then
                    LumberLibrary:HoldPiece(_o2456, _o2458)
                  end
                end)
                local _o2464 = tick()
                repeat
                  task.wait(0.10000000000000001)
                until _o2456.Parent ~= _o2455 or LumberLibrary:GetMoney() ~= _o2457 or tick() - _o2464 > 8
                task.wait(0.29999999999999999)
                Utility:KillMaidInstance("SellWoodHold")
                Utility:KillMaidInstance("SellWoodCollision")
              end
              if LumberLibrary:GetMoney() == _o2457 and _o2456.Parent == _o2455 then
                _o2442[_o2456] = tick()
              end
              task.wait(_o2443["Sell_Delay"]:GetValue())
            end
          end
          _o2444.CFrame = _o2452
        end
        task.wait(_o2443["Sell_Interval"]:GetValue())
      end
    end)
  end}, "WriteHere")
  Sections[_o2439]:Slider({Name = "Sell Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 30, Default = 1, Callback = function(_o2465)
  end}, "WriteHere")
  Sections[_o2439]:Slider({Name = "Sell Delay", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 3, Default = 0.20000000000000001, Callback = function(_o2466)
  end}, "WriteHere")
  Sections[_o2439]:Dropdown({Name = "Sell Method", Search = false, Multi = false, Required = true, Options = {"Teleport", "Drag"}, Default = 1, Callback = function(_o2467)
  end}, "WriteHere")
  Sections[_o2439]:Divider()
  Sections[_o2439]:Button({Name = "Sell All Wood", KeybindEnabled = true, Callback = function()
    local _o2468 = LumberLibrary:GetSellCFrame()
    if not _o2468 then
      Utility:Notify(false, "Could not find the Wood R Us furnace!")
      return
    end
    if Maid.SellAllWood and coroutine.status(Maid.SellAllWood) ~= "dead" then
      Utility:Notify(false, "Already selling all wood!")
      return
    end
    local _o2469 = Utility:GetHumanoidRootPart()
    if not _o2469 then
      Utility:Notify(false, "Wait until you respawn!")
      return
    end
    Maid.SellAllWood = task.spawn(function()
      local _o2470, _o2471, _o2472, _o2473 = NonomyLibrary:ReturnFeatures(), _o2469.CFrame, LumberLibrary:GetMoney(), {}
      if #LumberLibrary:GetSellableWood(_o2470["Sell_Logs"].State, _o2470["Sell_Planks"].State, _o2470["Keep_Wood_Types"]:GetOptions()) == 0 then
        Utility:Notify(false, "You have no wood to sell!")
        return
      end
      for _o2474 = 1, 50 do
        local _o2475, _o2476, _o2477 = LumberLibrary:GetSellableWood(_o2470["Sell_Logs"].State, _o2470["Sell_Planks"].State, _o2470["Keep_Wood_Types"]:GetOptions()), LumberLibrary:GetMoney(), 0
        for _o2478, _o2479 in ipairs(_o2475) do
          local _o2480, _o2481 = _o2479.Wood, _o2479.Part
          if _o2480.Parent and _o2481.Parent == _o2480 and not _o2473[_o2481] then
            local _o2482 = LumberLibrary:GetMoney()
            _o2477 = _o2477 + 1
            _o2480.PrimaryPart = _o2481
            _o2469.CFrame = CFrame.new(_o2481.Position + Vector3.new(0, 4, 4))
            task.wait(0.5)
            if LumberLibrary:ClaimItem(_o2480, 2) then
              local _o2483, _o2484, _o2485 = LumberLibrary:GetSellPlacement(_o2481), LumberLibrary:SetPieceCollision(_o2481, false), tick()
              Maid.SellAllWoodCollision = function()
                LumberLibrary:SetPartsCollision(_o2484, true)
              end
              _o2469.CFrame = _o2468 * CFrame.new(0, 8, 14)
              Maid.SellAllWoodHold = Services.RunService.Heartbeat:Connect(function()
                if _o2481.Parent == _o2480 then
                  LumberLibrary:HoldPiece(_o2481, _o2483)
                end
              end)
              repeat
                task.wait(0.10000000000000001)
              until _o2481.Parent ~= _o2480 or LumberLibrary:GetMoney() ~= _o2482 or tick() - _o2485 > 8
              task.wait(0.29999999999999999)
              Utility:KillMaidInstance("SellAllWoodHold")
              Utility:KillMaidInstance("SellAllWoodCollision")
            end
            if LumberLibrary:GetMoney() == _o2482 and _o2481.Parent == _o2480 then
              _o2473[_o2481] = true
            end
            task.wait(_o2470["Sell_Delay"]:GetValue())
          end
        end
        if _o2477 == 0 or LumberLibrary:GetMoney() == _o2476 then
          break
        end
      end
      _o2469.CFrame = _o2471
      if LumberLibrary:GetMoney() > _o2472 then
        Utility:Notify(false, string.format("Sold all wood for $%d!", LumberLibrary:GetMoney() - _o2472))
      else
        Utility:Notify(false, "Couldn't sell any wood, try moving closer to it!")
      end
    end)
  end}, "WriteHere")
  Sections[_o2439]:Button({Name = "Select Sell Wood With Mouse", KeybindEnabled = true, Callback = function()
    if not Maid.SelectedSellWood then
      Maid.SelectedSellWood = {Items = {}, Highlights = {}, Destroy = function(_o2486)
        for _o2487, _o2488 in pairs(_o2486.Highlights) do
          _o2488:Destroy()
        end
      end}
    end
    Utility:Notify(false, "Click wood to add or remove it, click anything else to finish!")
    Maid.SellWoodSelector = Utility:GetMouse().Button1Down:Connect(function()
      local _o2489, _o2490 = LumberLibrary:GetWoodFromPart(Utility:GetMouse().Target), Maid.SelectedSellWood
      if not _o2489 or not _o2490 then
        local _o2491 = 0
        for _o2492 in pairs(_o2490 and _o2490.Items or {}) do
          _o2491 = _o2491 + 1
        end
        Utility:KillMaidInstance("SellWoodSelector")
        Utility:Notify(false, string.format("Finished selecting, %d pieces of wood selected!", _o2491))
        return
      end
      if _o2490.Items[_o2489] then
        _o2490.Items[_o2489] = nil
        _o2490.Highlights[_o2489]:Destroy()
        _o2490.Highlights[_o2489] = nil
      else
        _o2490.Items[_o2489] = true
        _o2490.Highlights[_o2489] = LumberLibrary:CreateSelectionHighlight(_o2489)
      end
      NonomyLibrary:ReturnFeatures()["Sell_Wood_Selection"]:UpdateSelection("Manual")
    end)
  end}, "WriteHere")
  Sections[_o2439]:CheckBox({Name = "Sell Logs", Default = true, Callback = function(_o2493)
  end}, "WriteHere")
  Sections[_o2439]:CheckBox({Name = "Sell Planks", Default = true, Callback = function(_o2494)
  end}, "WriteHere")
  Sections[_o2439]:Dropdown({Name = "Sell Wood Selection", Search = false, Multi = false, Required = true, Options = {"Automatic", "Manual"}, Default = 1, Callback = function(_o2495)
  end}, "WriteHere")
  Sections[_o2439]:Dropdown({Name = "Keep Wood Types", Search = true, Multi = true, Required = false, Options = LumberLibrary:GetTreeClasses(), Default = {}, Callback = function(_o2496)
  end}, "WriteHere")
  Sections[_o2439]:Divider()
  Sections[_o2439]:Toggle({Name = "Enable Click To Sell", KeybindEnabled = true, Default = false, Callback = function(_o2497)
    if not _o2497 then
      Utility:KillMaidInstance("ClickToSell")
      Utility:KillMaidInstance("ClickSellJob")
      Utility:KillMaidInstance("ClickSellHold")
      Utility:KillMaidInstance("ClickSellCollision")
      return
    end
    Maid.ClickToSell = Utility:GetMouse().Button1Down:Connect(function()
      local _o2498, _o2499 = NonomyLibrary:ReturnFeatures(), Utility:GetMouse().Target
      local _o2500, _o2501 = LumberLibrary:GetWoodFromPart(_o2499), LumberLibrary:GetSellCFrame()
      if _o2500 and _o2499.Parent == _o2500 and _o2499.Name == "WoodSection" then
        _o2500.PrimaryPart = _o2499
      end
      if not _o2500 or not _o2501 or _o2498["Click_Planks_Only"].State and not LumberLibrary:IsPlank(_o2500) then
        return
      end
      if Maid.ClickSellJob and coroutine.status(Maid.ClickSellJob) ~= "dead" then
        Utility:Notify(false, "Still selling the last piece, wait a moment!")
        return
      end
      local _o2502 = Utility:GetHumanoidRootPart()
      if not _o2502 then
        return
      end
      Maid.ClickSellJob = task.spawn(function()
        local _o2503, _o2504, _o2505, _o2506 = _o2502.CFrame, LumberLibrary:GetMoney(), tick(), _o2500.PrimaryPart or _o2500:FindFirstChild("WoodSection")
        while _o2500.Parent and _o2506 and tick() - _o2505 < 120 do
          local _o2507 = LumberLibrary:GetMoney()
          _o2500.PrimaryPart = _o2506
          _o2502.CFrame = CFrame.new(_o2506.Position + Vector3.new(0, 4, 4))
          task.wait(0.40000000000000002)
          if not LumberLibrary:ClaimItem(_o2500, 2) then
            break
          end
          local _o2508, _o2509, _o2510 = LumberLibrary:GetSellPlacement(_o2506), LumberLibrary:SetPieceCollision(_o2506, false), tick()
          Maid.ClickSellCollision = function()
            LumberLibrary:SetPartsCollision(_o2509, true)
          end
          _o2502.CFrame = _o2501 * CFrame.new(0, 8, 14)
          Maid.ClickSellHold = Services.RunService.Heartbeat:Connect(function()
            if _o2506.Parent == _o2500 then
              LumberLibrary:HoldPiece(_o2506, _o2508)
            end
          end)
          repeat
            task.wait(0.10000000000000001)
          until _o2506.Parent ~= _o2500 or LumberLibrary:GetMoney() ~= _o2507 or tick() - _o2510 > 8
          task.wait(0.29999999999999999)
          Utility:KillMaidInstance("ClickSellHold")
          Utility:KillMaidInstance("ClickSellCollision")
          if LumberLibrary:GetMoney() == _o2507 and _o2506.Parent == _o2500 then
            break
          end
          local _o2511 = _o2500.Parent and LumberLibrary:GetWoodPieces(_o2500)[1]
          _o2506 = _o2511 and _o2511.Part
        end
        _o2502.CFrame = _o2503
        if LumberLibrary:GetMoney() > _o2504 then
          Utility:Notify(false, string.format("Sold for $%d!", LumberLibrary:GetMoney() - _o2504))
        else
          Utility:Notify(false, "Could not sell that wood, get closer and try again!")
        end
      end)
    end)
  end}, "WriteHere")
  Sections[_o2439]:CheckBox({Name = "Click Planks Only", Default = false, Callback = function(_o2512)
  end}, "WriteHere")
end
_o1596["Games/Lumber Tycoon 2/Library/LumberLibrary.lua"] = function(...)
  local _o2513 = {}
  local function _o2514(_o2515, _o2516)
    local _o2517 = _o2515:FindFirstChild(_o2516)
    if _o2517 and _o2517:IsA("ValueBase") then
      return _o2517.Value
    end
    return nil
  end
  local function _o2518(_o2519, _o2520, _o2521)
    if type(_o2521) ~= "string" or _o2521 == "" or _o2520[_o2521] then
      return
    end
    _o2520[_o2521] = true
    table.insert(_o2519, _o2521)
  end
  local function _o2522(_o2523, _o2524)
    for _o2525, _o2526 in pairs(_o2523 or {}) do
      if _o2526 then
        return _o2524 ~= nil and _o2523[_o2524] and true or false
      end
    end
    return true
  end
  local function _o2527(_o2528)
    return (_o2528:gsub("(%l)(%u)", "%1 %2"):gsub("(%u)(%u%l)", "%1 %2"))
  end
  local function _o2529()
    local _o2530 = {}
    for _o2531, _o2532 in ipairs(Services.Workspace:GetChildren()) do
      if _o2532.Name == "TreeRegion" then
        table.insert(_o2530, _o2532)
      end
    end
    return _o2530
  end
  local function _o2533()
    local _o2534, _o2535 = Services.ReplicatedStorage:FindFirstChild("ClientItemInfo"), {}
    if not _o2534 then
      return _o2535
    end
    for _o2536, _o2537 in ipairs(_o2534:GetChildren()) do
      if _o2514(_o2537, "Type") then
        table.insert(_o2535, _o2537)
      end
    end
    return _o2535
  end
  local function _o2538(_o2539)
    local _o2540 = Services.ReplicatedStorage:FindFirstChild("ClientItemInfo")
    local _o2541 = _o2540 and _o2540:FindFirstChild(_o2539)
    return _o2541 and _o2514(_o2541, "ItemName") or _o2539
  end
  function _o2513.GetTreeClasses(_o2542)
    local _o2543, _o2544 = {}, {}
    for _o2545, _o2546 in ipairs(_o2529()) do
      for _o2547, _o2548 in ipairs(_o2546:GetChildren()) do
        _o2518(_o2543, _o2544, _o2514(_o2548, "TreeClass"))
      end
    end
    for _o2549, _o2550 in ipairs({"LogModels", "PlayerModels"}) do
      local _o2551 = Services.Workspace:FindFirstChild(_o2550)
      for _o2552, _o2553 in ipairs(_o2551 and _o2551:GetChildren() or {}) do
        if not _o2553:FindFirstChild("Type") then
          _o2518(_o2543, _o2544, _o2514(_o2553, "TreeClass"))
        end
      end
    end
    local _o2554 = Utility:DataPath() .. "/KnownTreeClasses.json"
    local _o2555, _o2556 = pcall(function()
      return Services.HttpService:JSONDecode(readfile(_o2554))
    end)
    local _o2557 = false
    for _o2558, _o2559 in ipairs(_o2555 and type(_o2556) == "table" and _o2556 or {}) do
      _o2518(_o2543, _o2544, _o2559)
    end
    if not _o2555 or type(_o2556) ~= "table" or #_o2556 ~= #_o2543 then
      _o2557 = true
    end
    table.sort(_o2543)
    if _o2557 then
      pcall(function()
        local _o2560 = Utility:DataPath()
        if not isfolder(_o2560) then
          makefolder(_o2560)
        end
        writefile(_o2554, Services.HttpService:JSONEncode(_o2543))
      end)
    end
    return _o2543
  end
  function _o2513.LoadWoodValues(_o2561)
    local _o2562, _o2563 = pcall(function()
      return Services.HttpService:JSONDecode(readfile(Utility:DataPath() .. "/WoodValues.json"))
    end)
    return _o2562 and type(_o2563) == "table" and _o2563 or {}
  end
  function _o2513.SaveWoodValues(_o2564, _o2565)
    pcall(function()
      local _o2566 = Utility:DataPath()
      if not isfolder(_o2566) then
        makefolder(_o2566)
      end
      writefile(_o2566 .. "/WoodValues.json", Services.HttpService:JSONEncode(_o2565))
    end)
  end
  function _o2513.GetPieceVolume(_o2567, _o2568)
    local _o2569 = 0
    for _o2570, _o2571 in ipairs(_o2567:GetPieceParts(_o2568)) do
      if _o2571.Name == "WoodSection" then
        _o2569 = _o2569 + _o2571.Size.X * _o2571.Size.Y * _o2571.Size.Z
      end
    end
    return _o2569
  end
  function _o2513.RecordWoodValue(_o2572, _o2573, _o2574, _o2575, _o2576, _o2577)
    if not _o2574 or _o2576 <= 0 or _o2577 <= 0 then
      return _o2573
    end
    local _o2578, _o2579 = _o2573[_o2574] or {}, _o2577 / _o2576
    _o2578[_o2575] = _o2578[_o2575] and _o2578[_o2575] * 0.69999999999999996 + _o2579 * 0.29999999999999999 or _o2579
    _o2573[_o2574] = _o2578
    _o2572:SaveWoodValues(_o2573)
    return _o2573
  end
  function _o2513.GetMostValuableClass(_o2580, _o2581, _o2582, _o2583, _o2584, _o2585)
    local _o2586, _o2587, _o2588 = {}, -1
    for _o2589, _o2590 in ipairs(_o2529()) do
      for _o2591, _o2592 in ipairs(_o2590:GetChildren()) do
        local _o2593 = _o2514(_o2592, "TreeClass")
        if _o2593 and not _o2586[_o2593] and not (_o2585 and _o2585[_o2593]) and not (_o2584 and _o2584[_o2592]) and _o2580:IsStandingTree(_o2592) and not _o2580:IsTreeBeingChopped(_o2592) and (not _o2583 or _o2580:GetModSections(_o2592)) and _o2580:IsTreeInIdealBounds(_o2592) then
          _o2586[_o2593] = true
        end
      end
    end
    for _o2594 in pairs(_o2586) do
      local _o2595 = _o2581[_o2594] and _o2581[_o2594][_o2582]
      if not _o2595 then
        return {[_o2594] = true}, _o2594, nil
      end
      if _o2595 > _o2587 then
        _o2588, _o2587 = _o2594, _o2595
      end
    end
    return _o2588 and {[_o2588] = true} or {}, _o2588, _o2588 and _o2587 or nil
  end
  function _o2513.GetWoodOverrides(_o2596)
    local _o2597 = {"Original"}
    for _o2598, _o2599 in ipairs(_o2596:GetTreeClasses()) do
      table.insert(_o2597, _o2599)
    end
    return _o2597
  end
  function _o2513.GetItemTypes(_o2600)
    local _o2601, _o2602 = {}, {}
    for _o2603, _o2604 in ipairs(_o2533()) do
      _o2518(_o2601, _o2602, _o2514(_o2604, "Type"))
    end
    table.sort(_o2601)
    return _o2601
  end
  function _o2513.GetItemNames(_o2605, _o2606)
    local _o2607, _o2608 = {}, {}
    for _o2609, _o2610 in ipairs(_o2533()) do
      if _o2514(_o2610, "Type") == _o2606 then
        _o2518(_o2607, _o2608, _o2514(_o2610, "ItemName") or _o2610.Name)
      end
    end
    table.sort(_o2607)
    return _o2607
  end
  function _o2513.GetItemCategories(_o2611)
    local _o2612 = {"Logs", "Planks"}
    for _o2613, _o2614 in ipairs(_o2611:GetItemTypes()) do
      table.insert(_o2612, _o2614)
    end
    return _o2612
  end
  function _o2513.GetShopItemNames(_o2615)
    local _o2616, _o2617, _o2618 = Services.Workspace:FindFirstChild("Stores"), {}, {}
    if not _o2616 then
      return _o2617
    end
    for _o2619, _o2620 in ipairs(_o2616:GetChildren()) do
      if _o2620.Name == "ShopItems" then
        for _o2621, _o2622 in ipairs(_o2620:GetChildren()) do
          local _o2623 = _o2514(_o2622, "BoxItemName") or _o2514(_o2622, "ItemName")
          if _o2623 then
            _o2518(_o2617, _o2618, _o2538(_o2623))
          end
        end
      end
    end
    table.sort(_o2617)
    return _o2617
  end
  function _o2513.GetItemIdFromName(_o2624, _o2625)
    for _o2626, _o2627 in ipairs(_o2533()) do
      if (_o2514(_o2627, "ItemName") or _o2627.Name) == _o2625 then
        return _o2627.Name
      end
    end
    return nil
  end
  function _o2513.GetItemPrice(_o2628, _o2629)
    local _o2630 = Services.ReplicatedStorage:FindFirstChild("ClientItemInfo")
    local _o2631 = _o2630 and _o2630:FindFirstChild(_o2629)
    return _o2631 and _o2514(_o2631, "Price") or nil
  end
  function _o2513.GetShopBoxItemId(_o2632, _o2633)
    return _o2514(_o2633, "BoxItemName")
  end
  function _o2513.GetShopBoxFromPart(_o2634, _o2635)
    local _o2636 = _o2635 and _o2635:FindFirstAncestorOfClass("Model")
    while _o2636 and not (_o2636:FindFirstChild("BoxItemName") and _o2636.Parent and _o2636.Parent.Name == "ShopItems") do
      _o2636 = _o2636:FindFirstAncestorOfClass("Model")
    end
    return _o2636
  end
  function _o2513.FindShopBox(_o2637, _o2638, _o2639, _o2640)
    local _o2641, _o2642, _o2643 = Services.Workspace:FindFirstChild("Stores"), math.huge
    for _o2644, _o2645 in ipairs(_o2641 and _o2641:GetChildren() or {}) do
      if _o2645.Name == "ShopItems" then
        for _o2646, _o2647 in ipairs(_o2645:GetChildren()) do
          local _o2648, _o2649 = _o2647:FindFirstChild("Owner"), _o2647:FindFirstChild("Main")
          if _o2649 and _o2648 and (_o2648.Value == nil or _o2648.Value == Utility:GetPlayer()) and _o2514(_o2647, "BoxItemName") == _o2638 and not (_o2640 and _o2640[_o2647]) then
            local _o2650 = (_o2649.Position - _o2639).Magnitude
            if _o2650 < _o2642 then
              _o2643, _o2642 = _o2647, _o2650
            end
          end
        end
      end
    end
    return _o2643
  end
  function _o2513.GetBoxStore(_o2651, _o2652)
    local _o2653, _o2654, _o2655, _o2656 = Services.Workspace:FindFirstChild("Stores"), _o2652:FindFirstChild("Main"), math.huge
    for _o2657, _o2658 in ipairs(_o2653 and _o2653:GetChildren() or {}) do
      local _o2659 = _o2658:FindFirstChild("Counter")
      if _o2654 and _o2659 and _o2659:IsA("BasePart") then
        local _o2660 = (_o2659.Position - _o2654.Position).Magnitude
        if _o2660 < _o2655 then
          _o2656, _o2655 = _o2658, _o2660
        end
      end
    end
    if not _o2656 then
      return nil
    end
    for _o2661, _o2662 in ipairs(_o2656:GetChildren()) do
      if _o2662:FindFirstChild("Humanoid") and _o2662:FindFirstChild("HumanoidRootPart") then
        return _o2656, _o2656.Counter, _o2662
      end
    end
    return nil
  end
  function _o2513.GetCounterSlotPosition(_o2663, _o2664, _o2665)
    local _o2666 = {-_o2664.Size.X / 3, 0, _o2664.Size.X / 3}
    return (_o2664.CFrame * CFrame.new(_o2666[(_o2665 - 1) % 3 + 1], _o2664.Size.Y / 2, 0)).Position
  end
  function _o2513.IsOnCounter(_o2667, _o2668, _o2669)
    local _o2670 = _o2669.CFrame:PointToObjectSpace(_o2668.Main.Position)
    return math.abs(_o2670.X) <= _o2669.Size.X / 2 + 0.5 and math.abs(_o2670.Z) <= _o2669.Size.Z / 2 + 0.5 and _o2670.Y >= -0.5
  end
  function _o2513.IsBoxPurchased(_o2671, _o2672)
    local _o2673 = _o2672:FindFirstChild("Owner")
    return _o2673 ~= nil and _o2673.Value == Utility:GetPlayer() and _o2672.Parent ~= nil and _o2672.Parent.Name == "PlayerModels"
  end
  function _o2513.GetTeleportLocations(_o2674)
    local _o2675, _o2676, _o2677, _o2678 = Services.ReplicatedStorage:FindFirstChild("Regions"), {}, {}, {}
    if not _o2675 then
      return _o2678
    end
    for _o2679, _o2680 in ipairs(_o2675:GetChildren()) do
      if _o2680:IsA("BasePart") then
        local _o2681, _o2682 = _o2680.Name:match("^(%a+)_(.+)$")
        local _o2683 = _o2682 and (_o2681 == "Store" and _o2527(_o2682) .. " Store" or _o2527(_o2682))
        if _o2683 then
          _o2676[_o2683] = (_o2676[_o2683] or Vector3.zero) + _o2680.Position
          _o2677[_o2683] = (_o2677[_o2683] or 0) + 1
        end
      end
    end
    for _o2684, _o2685 in pairs(_o2676) do
      _o2678[_o2684] = CFrame.new(_o2685 / _o2677[_o2684])
    end
    return _o2678
  end
  function _o2513.GetTeleportNames(_o2686)
    local _o2687 = {}
    for _o2688 in pairs(_o2686:GetTeleportLocations()) do
      table.insert(_o2687, _o2688)
    end
    table.sort(_o2687)
    return _o2687
  end
  function _o2513.GetVehicleColorNames(_o2689)
    local _o2690, _o2691 = {}, {}
    for _o2692 = 0, 127 do
      _o2518(_o2690, _o2691, BrickColor.palette(_o2692).Name)
    end
    table.sort(_o2690)
    return _o2690
  end
  function _o2513.GetSaveSlotNames(_o2693)
    local _o2694 = Services.ReplicatedStorage:FindFirstChild("LoadSaveRequests")
    local _o2695, _o2696 = _o2694 and _o2694:FindFirstChild("GetMetaData"), {}
    if not _o2695 then
      return _o2696
    end
    local _o2697, _o2698 = pcall(_o2695.InvokeServer, _o2695, Utility:GetPlayer())
    if not _o2697 or type(_o2698) ~= "table" then
      return _o2696
    end
    local _o2699 = {}
    for _o2700 in pairs(_o2698) do
      if tonumber(_o2700) then
        table.insert(_o2699, tonumber(_o2700))
      end
    end
    table.sort(_o2699)
    for _o2701, _o2702 in ipairs(_o2699) do
      table.insert(_o2696, "Slot " .. _o2702)
    end
    return _o2696
  end
  function _o2513.GetOwnedPlot(_o2703)
    local _o2704, _o2705 = Services.Workspace:FindFirstChild("Properties"), Utility:GetPlayer()
    for _o2706, _o2707 in ipairs(_o2704 and _o2704:GetChildren() or {}) do
      local _o2708 = _o2707:FindFirstChild("Owner")
      if _o2708 and _o2708.Value == _o2705 then
        return _o2707
      end
    end
    return nil
  end
  function _o2513.GetMissingLandSquares(_o2709, _o2710)
    local _o2711, _o2712 = _o2710 and _o2710:FindFirstChild("OriginSquare"), {}
    if not _o2711 then
      return _o2712
    end
    local _o2713 = {}
    for _o2714, _o2715 in ipairs(_o2710:GetChildren()) do
      if _o2715:IsA("BasePart") then
        local _o2716 = _o2711.CFrame:PointToObjectSpace(_o2715.Position) / _o2711.Size.X
        _o2713[math.round(_o2716.X) .. "," .. math.round(_o2716.Z)] = true
      end
    end
    for _o2717 = -2, 2 do
      for _o2718 = -2, 2 do
        if not _o2713[_o2717 .. "," .. _o2718] then
          table.insert(_o2712, {Distance = math.abs(_o2717) + math.abs(_o2718), CFrame = _o2711.CFrame * CFrame.new(_o2717 * _o2711.Size.X, 0, _o2718 * _o2711.Size.X)})
        end
      end
    end
    table.sort(_o2712, function(_o2719, _o2720)
      return _o2719.Distance < _o2720.Distance
    end)
    for _o2721, _o2722 in ipairs(_o2712) do
      _o2712[_o2721] = _o2722.CFrame
    end
    return _o2712
  end
  function _o2513.ExpandLand(_o2723, _o2724, _o2725)
    Services.ReplicatedStorage.PropertyPurchasing.ClientExpandedProperty:FireServer(_o2724, _o2725)
  end
  function _o2513.GetTreeBase(_o2726, _o2727)
    for _o2728, _o2729 in ipairs(_o2727:GetChildren()) do
      local _o2730 = _o2729.Name == "WoodSection" and _o2729:FindFirstChild("ID")
      if _o2730 and _o2730.Value == 1 then
        return _o2729
      end
    end
    return nil
  end
  function _o2513.IsStandingTree(_o2731, _o2732)
    return _o2732 ~= nil and _o2732.Parent ~= nil and _o2732.Parent.Name == "TreeRegion" and _o2732:FindFirstChild("CutEvent") ~= nil and _o2732:FindFirstChild("RootCut") == nil and _o2731:GetTreeBase(_o2732) ~= nil
  end
  function _o2513.GetTreeFromPart(_o2733, _o2734)
    local _o2735 = _o2734 and _o2734:FindFirstAncestorOfClass("Model")
    while _o2735 and not _o2733:IsStandingTree(_o2735) do
      _o2735 = _o2735:FindFirstAncestorOfClass("Model")
    end
    return _o2735
  end
  function _o2513.IsTreeInIdealBounds(_o2736, _o2737)
    local _o2738 = _o2736:GetTreeBase(_o2737)
    if not _o2738 then
      return false
    end
    local _o2739, _o2740 = OverlapParams.new(), {_o2737, Utility:GetCharacter()}
    for _o2741, _o2742 in ipairs({"LogModels", "PlayerModels"}) do
      table.insert(_o2740, Services.Workspace:FindFirstChild(_o2742))
    end
    for _o2743, _o2744 in ipairs(_o2529()) do
      table.insert(_o2740, _o2744)
    end
    _o2739.FilterType = Enum.RaycastFilterType.Exclude
    _o2739.FilterDescendantsInstances = _o2740
    local _o2745, _o2746 = (_o2738.CFrame * CFrame.new(0, -_o2738.Size.Y / 2 + 1, 0)).Position, RaycastParams.new()
    _o2746.FilterType = Enum.RaycastFilterType.Include
    for _o2747, _o2748 in ipairs(Services.Workspace:GetPartBoundsInRadius(_o2745, 0.5, _o2739)) do
      if _o2748.CanCollide and _o2748 ~= Services.Workspace.Terrain then
        _o2746.FilterDescendantsInstances = {_o2748}
        local _o2749 = Services.Workspace:Raycast(_o2745 + Vector3.new(0, 500, 0), Vector3.new(0, -500, 0), _o2746)
        if _o2749 and _o2749.Position.Y > _o2745.Y + 3 and not Services.Workspace:Raycast(_o2745, Vector3.new(0, 500, 0), _o2746) then
          return false
        end
      end
    end
    return true
  end
  function _o2513.GetTreeSize(_o2750, _o2751)
    local _o2752 = 0
    for _o2753, _o2754 in ipairs(_o2751:GetChildren()) do
      if _o2754.Name == "WoodSection" and _o2754:IsA("BasePart") then
        _o2752 = _o2752 + _o2754.Size.X * _o2754.Size.Y * _o2754.Size.Z
      end
    end
    return _o2752
  end
  function _o2513.IsTreeBeingChopped(_o2755, _o2756)
    return _o2756:FindFirstChild("Cut") ~= nil
  end
  function _o2513.FindChopTree(_o2757, _o2758, _o2759, _o2760, _o2761, _o2762, _o2763)
    local _o2764, _o2765
    for _o2766, _o2767 in ipairs(_o2529()) do
      for _o2768, _o2769 in ipairs(_o2767:GetChildren()) do
        if not (_o2763 and _o2763[_o2769]) and _o2757:IsStandingTree(_o2769) and _o2522(_o2760, _o2514(_o2769, "TreeClass")) and not (_o2762 and _o2757:IsTreeBeingChopped(_o2769)) and _o2757:IsTreeInIdealBounds(_o2769) then
          local _o2770 = (_o2757:GetTreeBase(_o2769).Position - _o2758).Magnitude
          if not _o2759 or _o2770 <= _o2759 then
            local _o2771 = _o2761 and _o2757:GetTreeSize(_o2769) or -_o2770
            if not _o2765 or _o2771 > _o2765 then
              _o2764, _o2765 = _o2769, _o2771
            end
          end
        end
      end
    end
    return _o2764
  end
  function _o2513.GetOwnedLogs(_o2772)
    local _o2773, _o2774, _o2775 = Services.Workspace:FindFirstChild("LogModels"), Utility:GetPlayer(), {}
    for _o2776, _o2777 in ipairs(_o2773 and _o2773:GetChildren() or {}) do
      local _o2778 = _o2777:FindFirstChild("Owner")
      if _o2778 and _o2778.Value == _o2774 and _o2777:FindFirstChild("TreeClass") then
        _o2775[_o2777] = true
      end
    end
    return _o2775
  end
  function _o2513.GetNewLog(_o2779, _o2780)
    for _o2781 in pairs(_o2779:GetOwnedLogs()) do
      if not _o2780[_o2781] then
        return _o2781
      end
    end
    return nil
  end
  function _o2513.ClaimItem(_o2782, _o2783, _o2784)
    local _o2785, _o2786 = _o2783.PrimaryPart or _o2783:FindFirstChildWhichIsA("BasePart", true), tick()
    repeat
      Services.ReplicatedStorage.Interaction.ClientIsDragging:FireServer(_o2783)
      task.wait(0.050000000000000003)
    until not _o2785 or not isnetworkowner or isnetworkowner(_o2785) or tick() - _o2786 > (_o2784 or 2)
    return _o2785 ~= nil and (not isnetworkowner or isnetworkowner(_o2785))
  end
  function _o2513.DragItem(_o2787, _o2788)
    Services.ReplicatedStorage.Interaction.ClientIsDragging:FireServer(_o2788)
  end
  function _o2513.MoveItem(_o2789, _o2790, _o2791)
    _o2790:PivotTo(_o2791)
    for _o2792, _o2793 in ipairs(_o2790:GetDescendants()) do
      if _o2793:IsA("BasePart") then
        _o2793.AssemblyLinearVelocity = Vector3.zero
        _o2793.AssemblyAngularVelocity = Vector3.zero
      end
    end
    Services.ReplicatedStorage.Interaction.ClientIsDragging:FireServer(_o2790)
  end
  function _o2513.GetMoney(_o2794)
    local _o2795 = Utility:GetPlayer():FindFirstChild("leaderstats")
    local _o2796 = _o2795 and _o2795:FindFirstChild("Money")
    return _o2796 and _o2796.Value or 0
  end
  function _o2513.GetFurnace(_o2797)
    local _o2798 = Services.Workspace:FindFirstChild("Stores")
    local _o2799 = _o2798 and _o2798:FindFirstChild("WoodRUs")
    return _o2799 and _o2799:FindFirstChild("Furnace")
  end
  function _o2513.GetSellCFrame(_o2800)
    local _o2801 = _o2800:GetFurnace()
    if not _o2801 or not _o2801:FindFirstChild("BoundsA") or not _o2801:FindFirstChild("BoundsB") then
      return nil
    end
    return CFrame.new((_o2801.BoundsA.Position + _o2801.BoundsB.Position) / 2)
  end
  function _o2513.GetSellBox(_o2802)
    local _o2803 = _o2802:GetFurnace()
    local _o2804, _o2805 = _o2803 and _o2803:FindFirstChild("BoundsA"), _o2803 and _o2803:FindFirstChild("BoundsB")
    if not _o2804 or not _o2805 then
      return nil
    end
    local _o2806, _o2807 = Vector3.new(math.min(_o2804.Position.X, _o2805.Position.X), math.min(_o2804.Position.Y, _o2805.Position.Y), math.min(_o2804.Position.Z, _o2805.Position.Z)), Vector3.new(math.max(_o2804.Position.X, _o2805.Position.X), math.max(_o2804.Position.Y, _o2805.Position.Y), math.max(_o2804.Position.Z, _o2805.Position.Z))
    return _o2806, _o2807
  end
  function _o2513.GetPieceParts(_o2808, _o2809)
    local _o2810 = {}
    for _o2811, _o2812 in ipairs(_o2809:GetConnectedParts(true)) do
      if _o2812.Parent == _o2809.Parent then
        table.insert(_o2810, _o2812)
      end
    end
    return _o2810
  end
  function _o2513.GetPieceBounds(_o2813, _o2814)
    local _o2815, _o2816 = Vector3.new(math.huge, math.huge, math.huge), Vector3.new(-math.huge, -math.huge, -math.huge)
    for _o2817, _o2818 in ipairs(_o2813:GetPieceParts(_o2814)) do
      local _o2819 = _o2818.Size / 2
      for _o2820, _o2821 in ipairs({-1, 1}) do
        for _o2822, _o2823 in ipairs({-1, 1}) do
          for _o2824, _o2825 in ipairs({-1, 1}) do
            local _o2826 = _o2814.CFrame:PointToObjectSpace((_o2818.CFrame * CFrame.new(_o2819.X * _o2821, _o2819.Y * _o2823, _o2819.Z * _o2825)).Position)
            _o2815 = Vector3.new(math.min(_o2815.X, _o2826.X), math.min(_o2815.Y, _o2826.Y), math.min(_o2815.Z, _o2826.Z))
            _o2816 = Vector3.new(math.max(_o2816.X, _o2826.X), math.max(_o2816.Y, _o2826.Y), math.max(_o2816.Z, _o2826.Z))
          end
        end
      end
    end
    return _o2814.CFrame * CFrame.new((_o2815 + _o2816) / 2), _o2816 - _o2815
  end
  function _o2513.GetSellPlacement(_o2827, _o2828)
    local _o2829, _o2830 = _o2827:GetSellBox()
    if not _o2829 then
      return nil
    end
    local _o2831, _o2832 = _o2827:GetPieceBounds(_o2828)
    local _o2833 = {{_o2832.X, _o2831.XVector}, {_o2832.Y, _o2831.YVector}, {_o2832.Z, _o2831.ZVector}}
    table.sort(_o2833, function(_o2834, _o2835)
      return _o2834[1] > _o2835[1]
    end)
    local _o2836 = _o2830 - _o2829
    local _o2837, _o2838 = _o2836.X >= _o2836.Z and Vector3.xAxis or Vector3.zAxis, _o2833[3][1]
    local _o2839, _o2840 = Vector3.new((_o2829.X + _o2830.X) / 2, _o2829.Y + _o2838 / 2 + 0.5, (_o2829.Z + _o2830.Z) / 2), CFrame.fromMatrix(Vector3.zero, _o2833[1][2], _o2833[3][2], _o2833[1][2]:Cross(_o2833[3][2]))
    local _o2841 = CFrame.fromMatrix(_o2839, _o2837, Vector3.yAxis, _o2837:Cross(Vector3.yAxis))
    local _o2842 = _o2841 * _o2840:Inverse() * (_o2831 - _o2831.Position)
    local _o2843, _o2844, _o2845 = _o2842 * _o2831:Inverse() * _o2828.CFrame, (_o2829 + _o2830) / 2, {}
    for _o2846, _o2847 in ipairs(_o2827:GetPieceParts(_o2828)) do
      if _o2847.Name == "WoodSection" then
        table.insert(_o2845, _o2828.CFrame:PointToObjectSpace(_o2847.Position))
      end
    end
    if #_o2845 <= 1 then
      return _o2843, 1
    end
    local _o2848, _o2849 = _o2843, -1
    for _o2850, _o2851 in ipairs({_o2843 - _o2843.Position, _o2828.CFrame - _o2828.CFrame.Position}) do
      for _o2852, _o2853 in ipairs(_o2845) do
        local _o2854, _o2855 = _o2851 + (_o2844 - _o2851 * _o2853), 0
        for _o2856, _o2857 in ipairs(_o2845) do
          local _o2858 = _o2854 * _o2857
          if _o2858.X > _o2829.X and _o2858.X < _o2830.X and _o2858.Y > _o2829.Y and _o2858.Y < _o2830.Y and _o2858.Z > _o2829.Z and _o2858.Z < _o2830.Z then
            _o2855 = _o2855 + 1
          end
        end
        if _o2855 > _o2849 then
          _o2848, _o2849 = _o2854, _o2855
        end
      end
    end
    return _o2848, _o2849
  end
  function _o2513.GetSplitCut(_o2859, _o2860)
    local _o2861, _o2862, _o2863 = {}, {}, {}
    for _o2864, _o2865 in ipairs(_o2859:GetPieceParts(_o2860)) do
      if _o2865.Name == "WoodSection" and _o2865:FindFirstChild("ID") then
        table.insert(_o2861, _o2865)
        _o2862[_o2865.ID.Value] = _o2865
      end
    end
    if #_o2861 == 0 then
      return nil
    end
    local _o2866
    for _o2867, _o2868 in ipairs(_o2861) do
      local _o2869 = _o2868:FindFirstChild("ParentID")
      local _o2870 = _o2869 and _o2862[_o2869.Value]
      if _o2870 and _o2870 ~= _o2868 then
        _o2863[_o2870] = _o2863[_o2870] or {}
        table.insert(_o2863[_o2870], _o2868)
      elseif not _o2866 then
        _o2866 = _o2868
      end
    end
    if #_o2861 == 1 or not _o2866 then
      local _o2871 = _o2866 or _o2861[1]
      return _o2871, _o2871.Size.Y / 2
    end
    local _o2872 = {}
    local function _o2873(_o2874)
      local _o2875 = _o2874:GetMass()
      for _o2876, _o2877 in ipairs(_o2863[_o2874] or {}) do
        _o2875 = _o2875 + _o2873(_o2877)
      end
      _o2872[_o2874] = _o2875
      return _o2875
    end
    local _o2878, _o2879, _o2880 = _o2873(_o2866) / 2, math.huge
    for _o2881, _o2882 in pairs(_o2872) do
      if _o2881 ~= _o2866 and math.abs(_o2882 - _o2878) < _o2879 then
        _o2880, _o2879 = _o2881, math.abs(_o2882 - _o2878)
      end
    end
    return _o2880, math.min(0.29999999999999999, _o2880.Size.Y / 2)
  end
  function _o2513.SetPieceCollision(_o2883, _o2884, _o2885)
    local _o2886 = _o2883:GetPieceParts(_o2884)
    _o2883:SetPartsCollision(_o2886, _o2885)
    return _o2886
  end
  function _o2513.SetPartsCollision(_o2887, _o2888, _o2889)
    for _o2890, _o2891 in ipairs(_o2888) do
      if _o2891.Parent then
        _o2891.CanCollide = _o2889
      end
    end
  end
  function _o2513.HoldPiece(_o2892, _o2893, _o2894)
    _o2893.CFrame = _o2894
    _o2893.AssemblyLinearVelocity = Vector3.zero
    _o2893.AssemblyAngularVelocity = Vector3.zero
  end
  function _o2513.IsPlank(_o2895, _o2896)
    return _o2896 ~= nil and _o2896.Name == "Plank" and _o2896:FindFirstChild("TreeClass") ~= nil
  end
  function _o2513.IsOwnedWood(_o2897, _o2898)
    local _o2899 = _o2898 and _o2898:FindFirstChild("Owner")
    if not _o2899 or _o2899.Value ~= Utility:GetPlayer() or not _o2898:FindFirstChild("TreeClass") or _o2898:FindFirstChild("Type") then
      return false
    end
    return _o2898.Parent ~= nil and (_o2898.Parent.Name == "LogModels" or _o2897:IsPlank(_o2898) and _o2898.Parent.Name == "PlayerModels")
  end
  function _o2513.GetWoodFromPart(_o2900, _o2901)
    local _o2902 = _o2901 and _o2901:FindFirstAncestorOfClass("Model")
    while _o2902 and not _o2900:IsOwnedWood(_o2902) do
      _o2902 = _o2902:FindFirstAncestorOfClass("Model")
    end
    return _o2902
  end
  function _o2513.GetWoodPieces(_o2903, _o2904)
    local _o2905, _o2906 = {}, {}
    for _o2907, _o2908 in ipairs(_o2904:GetChildren()) do
      if _o2908.Name == "WoodSection" and _o2908:IsA("BasePart") then
        local _o2909 = _o2908.AssemblyRootPart or _o2908
        if not _o2906[_o2909] then
          _o2906[_o2909] = true
          table.insert(_o2905, {Wood = _o2904, Part = _o2908})
        end
      end
    end
    return _o2905
  end
  function _o2513.GetSellableWood(_o2910, _o2911, _o2912, _o2913)
    local _o2914 = {}
    for _o2915, _o2916 in ipairs({"LogModels", "PlayerModels"}) do
      local _o2917 = Services.Workspace:FindFirstChild(_o2916)
      for _o2918, _o2919 in ipairs(_o2917 and _o2917:GetChildren() or {}) do
        if _o2910:IsOwnedWood(_o2919) and not (_o2913 and _o2913[_o2514(_o2919, "TreeClass")]) then
          local _o2920 = _o2910:IsPlank(_o2919)
          if _o2920 and _o2912 or not _o2920 and _o2911 then
            for _o2921, _o2922 in ipairs(_o2910:GetWoodPieces(_o2919)) do
              table.insert(_o2914, _o2922)
            end
          end
        end
      end
    end
    return _o2914
  end
  function _o2513.GetBaseDropCFrame(_o2923, _o2924, _o2925)
    local _o2926, _o2927, _o2928 = _o2924.OriginSquare.CFrame, _o2925 % 4, math.floor(_o2925 / 4) % 4
    return _o2926 * CFrame.new(_o2927 * 8 - 12, 6, _o2928 * 8 - 12)
  end
  function _o2513.GetAxeStats(_o2929, _o2930, _o2931, _o2932)
    local _o2933 = _o2930 and _o2514(_o2930, "ToolName")
    local _o2934 = _o2933 and Services.ReplicatedStorage.AxeClasses:FindFirstChild("AxeClass_" .. _o2933)
    if not _o2934 then
      return nil
    end
    local _o2935, _o2936 = pcall(function()
      return require(_o2934).new()
    end)
    if not _o2935 or type(_o2936) ~= "table" or not _o2936.Damage then
      return nil
    end
    local _o2937 = _o2936.SpecialTrees and _o2936.SpecialTrees[_o2931]
    local _o2938 = _o2937 or _o2932 and _o2936.OnProcessedWood or nil
    return {Damage = _o2938 and _o2938.Damage or _o2936.Damage, Cooldown = _o2938 and _o2938.SwingCooldown or _o2936.SwingCooldown}
  end
  function _o2513.GetOwnedAxes(_o2939)
    local _o2940 = {}
    for _o2941, _o2942 in ipairs({Utility:GetCharacter(), Utility:GetUserBackpack()}) do
      for _o2943, _o2944 in ipairs(_o2942 and _o2942:GetChildren() or {}) do
        if _o2944:IsA("Tool") and _o2939:GetAxeStats(_o2944) then
          table.insert(_o2940, _o2944)
        end
      end
    end
    return _o2940
  end
  function _o2513.GetEquippedAxe(_o2945)
    local _o2946 = Utility:GetCharacter()
    local _o2947 = _o2946 and _o2946:FindFirstChildOfClass("Tool")
    return _o2947 and _o2945:GetAxeStats(_o2947) and _o2947 or nil
  end
  function _o2513.GetBestAxe(_o2948, _o2949, _o2950)
    local _o2951, _o2952 = 0
    for _o2953, _o2954 in ipairs(_o2948:GetOwnedAxes()) do
      local _o2955 = _o2948:GetAxeStats(_o2954, _o2949, _o2950)
      local _o2956 = _o2955.Damage / _o2955.Cooldown
      if _o2956 > _o2951 then
        _o2952, _o2951 = _o2954, _o2956
      end
    end
    return _o2952
  end
  function _o2513.GetDraggerScript(_o2957)
    local _o2958 = Utility:GetPlayer():FindFirstChild("PlayerGui")
    local _o2959 = _o2958 and _o2958:FindFirstChild("ItemDraggingGUI")
    return _o2959 and _o2959:FindFirstChild("Dragger")
  end
  function _o2513.GetDraggerEnvironment(_o2960, _o2961)
    local _o2962, _o2963 = pcall(getsenv, _o2961)
    if not _o2962 or type(_o2963) ~= "table" or not _o2963.click or not _o2963.moveDrag or not _o2963.initializeDrag or not _o2963.rotate then
      return nil
    end
    return _o2963
  end
  function _o2513.GetDragger(_o2964, _o2965)
    _o2965 = _o2965 or _o2964:GetDraggerEnvironment(_o2964:GetDraggerScript())
    if not _o2965 then
      return nil
    end
    local _o2966 = debug.getupvalues(_o2965.click)
    return {Environment = _o2965, Part = _o2966[7], BodyGyro = _o2966[8], BodyPosition = debug.getupvalues(_o2965.moveDrag)[1], Weld = debug.getupvalues(_o2965.initializeDrag)[6]}
  end
  function _o2513.IsDragging(_o2967, _o2968)
    return _o2968 ~= nil and typeof(_o2968.Part) == "Instance" and _o2968.Part.Parent ~= nil
  end
  function _o2513.GetDraggedItem(_o2969, _o2970)
    local _o2971 = _o2970 and _o2970.Weld and _o2970.Weld.Part1
    if not _o2971 then
      return nil
    end
    local _o2972, _o2973 = pcall(require(Services.ReplicatedStorage.Util.GetItem), _o2971)
    return _o2972 and _o2973 or _o2971.Parent
  end
  function _o2513.SetDraggerForces(_o2974, _o2975, _o2976, _o2977)
    local _o2978 = _o2977 and 1000000000 or 17000 * _o2976
    _o2975.BodyPosition.MaxForce = Vector3.new(_o2978, _o2978, _o2978)
    _o2975.BodyPosition.P = 10000 * _o2976
    _o2975.BodyPosition.D = 800 * math.sqrt(_o2976)
    _o2975.BodyGyro.MaxTorque = _o2977 and Vector3.new(1000000000, 1000000000, 1000000000) or Vector3.new(200, 200, 200) * _o2976
    _o2975.BodyGyro.P = 1200 * _o2976
  end
  function _o2513.SetDragHoldDistance(_o2979, _o2980, _o2981)
    debug.setupvalue(_o2980.Environment.click, 6, _o2981)
  end
  function _o2513.SetDragRotationStep(_o2982, _o2983, _o2984)
    debug.setconstant(_o2983.Environment.rotate, 14, _o2984)
  end
  function _o2513.SetItemCollision(_o2985, _o2986, _o2987)
    for _o2988, _o2989 in ipairs(_o2986:GetDescendants()) do
      if _o2989:IsA("BasePart") then
        _o2989.CanCollide = _o2987
      end
    end
  end
  function _o2513.ResetDragger(_o2990, _o2991)
    _o2991.BodyPosition.MaxForce = Vector3.new(17000, 17000, 17000)
    _o2991.BodyPosition.P = 10000
    _o2991.BodyPosition.D = 800
    _o2991.BodyGyro.MaxTorque = Vector3.new(200, 200, 200)
    _o2991.BodyGyro.P = 1200
    _o2990:SetDragHoldDistance(_o2991, 7)
    _o2990:SetDragRotationStep(_o2991, 0.035999999999999997)
  end
  _o2513.ModWoodCliffCFrame = CFrame.new(-1055, 291, -458)
  function _o2513.IsSawmill(_o2992, _o2993)
    return _o2993 ~= nil and _o2993:FindFirstChild("Particles") ~= nil and _o2993:FindFirstChild("Settings") ~= nil and _o2993:FindFirstChild("Conveyor") ~= nil and _o2993:FindFirstChild("ItemName") ~= nil
  end
  function _o2513.GetSawmillFromPart(_o2994, _o2995)
    local _o2996 = _o2995 and _o2995:FindFirstAncestorOfClass("Model")
    while _o2996 and not _o2994:IsSawmill(_o2996) do
      _o2996 = _o2996:FindFirstAncestorOfClass("Model")
    end
    return _o2996
  end
  function _o2513.GetOwnedSawmills(_o2997)
    local _o2998, _o2999, _o3000 = Services.Workspace:FindFirstChild("PlayerModels"), Utility:GetPlayer(), {}
    for _o3001, _o3002 in ipairs(_o2998 and _o2998:GetChildren() or {}) do
      local _o3003 = _o3002:FindFirstChild("Owner")
      if _o3003 and _o3003.Value == _o2999 and _o2997:IsSawmill(_o3002) then
        table.insert(_o3000, _o3002)
      end
    end
    return _o3000
  end
  function _o2513.GetSawmillGroupsFolder(_o3004)
    return Utility:DataPath()
  end
  function _o2513.LoadSawmillGroups(_o3005)
    local _o3006, _o3007 = pcall(function()
      return Services.HttpService:JSONDecode(readfile(_o3005:GetSawmillGroupsFolder() .. "/SawmillGroups.json"))
    end)
    if not _o3006 or type(_o3007) ~= "table" then
      return {}
    end
    return _o3007
  end
  function _o2513.SaveSawmillGroups(_o3008, _o3009)
    local _o3010 = _o3008:GetSawmillGroupsFolder()
    pcall(function()
      if not isfolder(_o3010) then
        makefolder(_o3010)
      end
      writefile(_o3010 .. "/SawmillGroups.json", Services.HttpService:JSONEncode(_o3009))
    end)
  end
  function _o2513.GetSawmillGroupNames(_o3011, _o3012)
    local _o3013 = {}
    for _o3014 in pairs(_o3012) do
      table.insert(_o3013, _o3014)
    end
    table.sort(_o3013)
    return _o3013
  end
  function _o2513.GetSawmillEntry(_o3015, _o3016, _o3017)
    local _o3018 = _o3017.OriginSquare.CFrame:PointToObjectSpace(_o3016.Main.Position)
    return {ItemName = _o3016.ItemName.Value, X = math.round(_o3018.X * 10) / 10, Y = math.round(_o3018.Y * 10) / 10, Z = math.round(_o3018.Z * 10) / 10}
  end
  function _o2513.FindSawmillEntry(_o3019, _o3020, _o3021, _o3022)
    local _o3023 = _o3022.OriginSquare.CFrame:PointToObjectSpace(_o3021.Main.Position)
    for _o3024, _o3025 in ipairs(_o3020 or {}) do
      if _o3025.ItemName == _o3021.ItemName.Value and (Vector3.new(_o3025.X, _o3025.Y, _o3025.Z) - _o3023).Magnitude < 2 then
        return _o3024
      end
    end
    return nil
  end
  function _o2513.GetGroupSawmills(_o3026, _o3027, _o3028)
    local _o3029 = {}
    if not _o3028 then
      return _o3029
    end
    for _o3030, _o3031 in ipairs(_o3026:GetOwnedSawmills()) do
      if _o3026:FindSawmillEntry(_o3027, _o3031, _o3028) then
        table.insert(_o3029, _o3031)
      end
    end
    return _o3029
  end
  function _o2513.GetClosestSawmill(_o3032, _o3033, _o3034)
    local _o3035, _o3036 = math.huge
    for _o3037, _o3038 in ipairs(_o3033) do
      local _o3039 = (_o3038.Main.Position - _o3034).Magnitude
      if _o3039 < _o3035 then
        _o3036, _o3035 = _o3038, _o3039
      end
    end
    return _o3036
  end
  function _o2513.GetSawmillMaxOutput(_o3040, _o3041)
    local _o3042 = Services.ReplicatedStorage.ClientItemInfo:FindFirstChild(_o3041.ItemName.Value)
    local _o3043 = _o3042 and _o3042:FindFirstChild("OtherInfo")
    local _o3044 = _o3043 and _o3043:FindFirstChild("MaxOutputSize")
    return _o3044 and _o3044.Value or Vector3.new(1, 0, 1)
  end
  function _o2513.FindSawmill(_o3045, _o3046, _o3047)
    local _o3048, _o3049
    for _o3050, _o3051 in ipairs(_o3045:GetOwnedSawmills()) do
      local _o3052 = _o3045:GetSawmillMaxOutput(_o3051)
      local _o3053 = _o3047 == "Fastest" and _o3052.X * _o3052.Z or -(_o3051.Particles.Position - _o3046).Magnitude
      if not _o3049 or _o3053 > _o3049 then
        _o3048, _o3049 = _o3051, _o3053
      end
    end
    return _o3048
  end
  function _o2513.GetDistanceToPart(_o3054, _o3055, _o3056)
    local _o3057, _o3058 = _o3055.CFrame:PointToObjectSpace(_o3056), _o3055.Size / 2
    local _o3059 = Vector3.new(math.clamp(_o3057.X, -_o3058.X, _o3058.X), math.clamp(_o3057.Y, -_o3058.Y, _o3058.Y), math.clamp(_o3057.Z, -_o3058.Z, _o3058.Z))
    return (_o3057 - _o3059).Magnitude
  end
  function _o2513.GetSawmillClutter(_o3060, _o3061, _o3062, _o3063)
    local _o3064 = {}
    for _o3065 in pairs(_o3060:GetOwnedWood()) do
      if not (_o3063 and _o3063[_o3065]) then
        for _o3066, _o3067 in ipairs(_o3060:GetWoodSections(_o3065)) do
          if _o3060:GetDistanceToPart(_o3067, _o3061.Main.Position) < _o3062 then
            table.insert(_o3064, _o3065)
            break
          end
        end
      end
    end
    return _o3064
  end
  function _o2513.GetSawmillClearPosition(_o3068, _o3069)
    return (_o3069.Main.CFrame * CFrame.new(0, 0, _o3069.Main.Size.Z / 2 + 50)).Position
  end
  function _o2513.GetSawmillSafeCFrame(_o3070, _o3071)
    local _o3072 = _o3071.Main
    return CFrame.new((_o3072.CFrame * CFrame.new(-_o3072.Size.X / 2 - 3, 10, 0)).Position)
  end
  function _o2513.IsSawmillMaximized(_o3073, _o3074)
    local _o3075 = _o3073:GetSawmillMaxOutput(_o3074)
    return _o3074.Settings.DimX.Value >= _o3075.X - 0.001 and _o3074.Settings.DimZ.Value >= _o3075.Z - 0.001
  end
  function _o2513.PressSawmillButton(_o3076, _o3077, _o3078)
    local _o3079 = _o3077:FindFirstChild(_o3078)
    if _o3079 then
      Services.ReplicatedStorage.Interaction.RemoteProxy:FireServer(_o3079)
    end
  end
  function _o2513.GetLava(_o3080)
    local _o3081 = Services.Workspace:FindFirstChild("Region_Volcano")
    for _o3082, _o3083 in ipairs(_o3081 and _o3081:GetChildren() or {}) do
      local _o3084 = _o3083:FindFirstChild("Lava")
      if _o3084 and (_o3084.Position - Vector3.new(-1675.2, 255, 1284.2)).Magnitude < 1 then
        return _o3084
      end
    end
    return nil
  end
  function _o2513.GetLavaBurnPivot(_o3085, _o3086, _o3087, _o3088)
    local _o3089, _o3090 = _o3085:GetModelBounds(_o3086)
    local _o3091 = (_o3089 + _o3090) / 2 - _o3087.Position
    local _o3092, _o3093 = _o3091.Magnitude > 0.10000000000000001 and _o3091.Unit or Vector3.yAxis, (_o3088.CFrame * CFrame.new(0, _o3088.Size.Y / 2 + 0.20000000000000001, 0)).Position
    local _o3094 = CFrame.new(_o3093) * CFrame.fromRotationBetweenVectors(_o3092, Vector3.yAxis) * CFrame.new(-_o3087.Position)
    return _o3094 * _o3086:GetPivot(), _o3093
  end
  function _o2513.GetModSections(_o3095, _o3096)
    local _o3097 = _o2514(_o3096, "TreeClass")
    local _o3098, _o3099, _o3100, _o3101, _o3102 = _o3097 == "Pine" or _o3097 == "Fir", {}
    for _o3103, _o3104 in ipairs(_o3096:GetChildren()) do
      if _o3104.Name == "WoodSection" and _o3104:FindFirstChild("ID") then
        _o3099[_o3104.ID.Value] = _o3104
      end
    end
    for _o3105, _o3106 in pairs(_o3099) do
      local _o3107 = _o3106:FindFirstChild("ParentID")
      local _o3108 = _o3107 and _o3107.Value ~= 1 and _o3099[_o3107.Value] ~= nil and (not _o3100 or _o3106.Size.X < _o3100.Size.X)
      if _o3108 and (_o3098 and _o3106.Size.X >= 0.5 or not _o3098 and _o3105 >= 3) then
        _o3100 = _o3106
      end
    end
    _o3101 = _o3100 and _o3099[_o3100.ParentID.Value]
    _o3102 = _o3099[1]
    if not _o3100 or not _o3101 or not _o3102 or _o3101 == _o3102 then
      return nil
    end
    return _o3100, _o3101, _o3102
  end
  function _o2513.IsLogModdable(_o3109, _o3110, _o3111)
    local _o3112 = _o3110:FindFirstChild("Owner")
    if not _o3112 or not _o3110:FindFirstChild("CutEvent") or not _o3110:FindFirstChild("TreeClass") then
      return false
    end
    if _o3112.Value ~= Utility:GetPlayer() and (_o3111 or _o3112.Value ~= nil) then
      return false
    end
    return _o3109:GetModSections(_o3110) ~= nil
  end
  function _o2513.FindLargestModTree(_o3113, _o3114, _o3115)
    local _o3116, _o3117 = 0
    for _o3118, _o3119 in ipairs(_o2529()) do
      for _o3120, _o3121 in ipairs(_o3119:GetChildren()) do
        if not (_o3115 and _o3115[_o3121]) and _o3113:IsStandingTree(_o3121) and not _o3113:IsTreeBeingChopped(_o3121) and _o2522(_o3114, _o2514(_o3121, "TreeClass")) and _o3113:GetModSections(_o3121) and _o3113:IsTreeInIdealBounds(_o3121) then
          local _o3122 = _o3113:GetTreeSize(_o3121)
          if _o3122 > _o3116 then
            _o3117, _o3116 = _o3121, _o3122
          end
        end
      end
    end
    return _o3117
  end
  function _o2513.GetLogFromPart(_o3123, _o3124)
    local _o3125 = _o3124 and _o3124:FindFirstAncestorOfClass("Model")
    while _o3125 and not (_o3125.Parent and _o3125.Parent.Name == "LogModels") do
      _o3125 = _o3125:FindFirstAncestorOfClass("Model")
    end
    return _o3125
  end
  function _o2513.CutSection(_o3126, _o3127, _o3128, _o3129, _o3130, _o3131, _o3132)
    Services.ReplicatedStorage.Interaction.RemoteProxy:FireServer(_o3127.CutEvent, {cuttingClass = "Axe", sectionId = _o3129, faceVector = Vector3.new(1, 0, 0), height = _o3130, hitPoints = _o3131, cooldown = 0.65000000000000002 * _o3132, tool = _o3128})
  end
  function _o2513.GetCutProgress(_o3133, _o3134)
    local _o3135 = 0
    for _o3136, _o3137 in ipairs(_o3134:GetChildren()) do
      local _o3138 = _o3137.Name == "Cut" and _o3137:FindFirstChild("Mesh")
      if _o3138 then
        _o3135 = math.max(_o3135, _o3138.Scale.Z)
      end
    end
    return _o3135
  end
  function _o2513.GetCutPercent(_o3139, _o3140, _o3141, _o3142)
    local _o3143 = 0
    for _o3144, _o3145 in ipairs(_o3140:GetChildren()) do
      local _o3146 = _o3145.Name == "Cut" and _o3145:FindFirstChild("Mesh")
      if _o3146 and (not _o3142 or (_o3145.Position - _o3142).Magnitude < 2.5) then
        _o3143 = math.max(_o3143, _o3146.Scale.Z * _o3145.Size.Z)
      end
    end
    return _o3141 and math.clamp(_o3143 / math.max(_o3141.Size.X, 0.01), 0, 1) or 0
  end
  function _o2513.GetOwnedPlanks(_o3147)
    local _o3148, _o3149, _o3150 = Services.Workspace:FindFirstChild("PlayerModels"), Utility:GetPlayer(), {}
    for _o3151, _o3152 in ipairs(_o3148 and _o3148:GetChildren() or {}) do
      local _o3153 = _o3152:FindFirstChild("Owner")
      if _o3152.Name == "Plank" and _o3153 and _o3153.Value == _o3149 then
        _o3150[_o3152] = true
      end
    end
    return _o3150
  end
  function _o2513.GetNewPlank(_o3154, _o3155)
    for _o3156 in pairs(_o3154:GetOwnedPlanks()) do
      if not _o3155[_o3156] then
        return _o3156
      end
    end
    return nil
  end
  function _o2513.GetModelBounds(_o3157, _o3158)
    local _o3159, _o3160 = Vector3.new(math.huge, math.huge, math.huge), Vector3.new(-math.huge, -math.huge, -math.huge)
    for _o3161, _o3162 in ipairs(_o3158:GetDescendants()) do
      if _o3162:IsA("BasePart") then
        local _o3163 = _o3162.Size / 2
        for _o3164, _o3165 in ipairs({-1, 1}) do
          for _o3166, _o3167 in ipairs({-1, 1}) do
            for _o3168, _o3169 in ipairs({-1, 1}) do
              local _o3170 = (_o3162.CFrame * CFrame.new(_o3163.X * _o3165, _o3163.Y * _o3167, _o3163.Z * _o3169)).Position
              _o3159 = Vector3.new(math.min(_o3159.X, _o3170.X), math.min(_o3159.Y, _o3170.Y), math.min(_o3159.Z, _o3170.Z))
              _o3160 = Vector3.new(math.max(_o3160.X, _o3170.X), math.max(_o3160.Y, _o3170.Y), math.max(_o3160.Z, _o3170.Z))
            end
          end
        end
      end
    end
    return _o3159, _o3160
  end
  function _o2513.GetRestingCFrame(_o3171, _o3172, _o3173, _o3174, _o3175)
    local _o3176, _o3177 = _o3171:GetModelBounds(_o3172)
    local _o3178, _o3179, _o3180 = (_o3176 + _o3177) / 2, RaycastParams.new(), {_o3172}
    for _o3181, _o3182 in ipairs(_o3174 or {}) do
      table.insert(_o3180, _o3182)
    end
    _o3179.FilterType = Enum.RaycastFilterType.Exclude
    _o3179.FilterDescendantsInstances = _o3180
    local _o3183 = Services.Workspace:Raycast(_o3173 + Vector3.new(0, _o3175 or 150, 0), Vector3.new(0, -400, 0), _o3179)
    local _o3184 = _o3183 and _o3183.Position.Y or _o3173.Y
    return _o3172:GetPivot() + Vector3.new(_o3173.X - _o3178.X, _o3184 + 0.5 - _o3176.Y, _o3173.Z - _o3178.Z)
  end
  function _o2513.GetWoodSections(_o3185, _o3186)
    local _o3187 = {}
    for _o3188, _o3189 in ipairs(_o3186:GetChildren()) do
      if _o3189.Name == "WoodSection" and _o3189:IsA("BasePart") and _o3189:FindFirstChild("ID") then
        table.insert(_o3187, _o3189)
      end
    end
    return _o3187
  end
  function _o2513.GetOwnedWood(_o3190)
    local _o3191 = {}
    for _o3192, _o3193 in ipairs({"LogModels", "PlayerModels"}) do
      local _o3194 = Services.Workspace:FindFirstChild(_o3193)
      for _o3195, _o3196 in ipairs(_o3194 and _o3194:GetChildren() or {}) do
        if _o3190:IsOwnedWood(_o3196) then
          _o3191[_o3196] = true
        end
      end
    end
    return _o3191
  end
  function _o2513.GetCutSection(_o3197, _o3198, _o3199, _o3200, _o3201)
    if not _o3197:IsOwnedWood(_o3198) then
      return nil
    end
    local _o3202 = _o3197:IsPlank(_o3198)
    if _o3202 and not _o3200 or not _o3202 and not _o3201 then
      return nil
    end
    local _o3203 = _o3197:GetWoodSections(_o3198)
    local _o3204 = _o3203[1]
    if #_o3203 ~= 1 or _o3204.Size.Y <= _o3199 + 0.050000000000000003 then
      return nil
    end
    return _o3204
  end
  function _o2513.GetCuttableWood(_o3205, _o3206, _o3207, _o3208, _o3209)
    local _o3210 = {}
    for _o3211 in pairs(_o3205:GetOwnedWood()) do
      local _o3212 = _o3205:GetCutSection(_o3211, _o3206, _o3207, _o3208)
      if _o3212 and _o2522(_o3209, _o2514(_o3211, "TreeClass")) then
        table.insert(_o3210, {Wood = _o3211, Section = _o3212})
      end
    end
    return _o3210
  end
  function _o2513.GetSectionPoint(_o3213, _o3214, _o3215)
    return (_o3214.CFrame * CFrame.new(0, _o3215 - _o3214.Size.Y / 2, 0)).Position
  end
  function _o2513.GetCutProgressAt(_o3216, _o3217, _o3218, _o3219)
    local _o3220, _o3221 = _o3216:GetSectionPoint(_o3218, _o3219), 0
    for _o3222, _o3223 in ipairs(_o3217:GetChildren()) do
      local _o3224 = _o3223.Name == "Cut" and _o3223:FindFirstChild("Mesh")
      if _o3224 and (_o3223.Position - _o3220).Magnitude < 2.5 then
        _o3221 = math.max(_o3221, _o3224.Scale.Z)
      end
    end
    return _o3221
  end
  function _o2513.IsOrganizable(_o3225, _o3226)
    local _o3227, _o3228 = _o3226 and _o3226:FindFirstChild("Owner"), _o3226 and _o3226:FindFirstChildWhichIsA("BasePart", true)
    if not _o3227 or _o3227.Value ~= Utility:GetPlayer() or not _o3228 or _o3228.Anchored then
      return false
    end
    return _o3226.Parent ~= nil and (_o3226.Parent.Name == "PlayerModels" or _o3226.Parent.Name == "LogModels")
  end
  function _o2513.GetOrganizableFromPart(_o3229, _o3230)
    local _o3231 = _o3230 and _o3230:FindFirstAncestorOfClass("Model")
    while _o3231 and not _o3229:IsOrganizable(_o3231) do
      _o3231 = _o3231:FindFirstAncestorOfClass("Model")
    end
    return _o3231
  end
  function _o2513.GetOrganizableItems(_o3232)
    local _o3233 = {}
    for _o3234, _o3235 in ipairs({"PlayerModels", "LogModels"}) do
      local _o3236 = Services.Workspace:FindFirstChild(_o3235)
      for _o3237, _o3238 in ipairs(_o3236 and _o3236:GetChildren() or {}) do
        if _o3232:IsOrganizable(_o3238) then
          table.insert(_o3233, _o3238)
        end
      end
    end
    return _o3233
  end
  function _o2513.GetItemsInScreenRect(_o3239, _o3240, _o3241, _o3242)
    local _o3243, _o3244, _o3245, _o3246 = Services.Workspace.CurrentCamera, Vector2.new(math.min(_o3241.X, _o3242.X), math.min(_o3241.Y, _o3242.Y)), Vector2.new(math.max(_o3241.X, _o3242.X), math.max(_o3241.Y, _o3242.Y)), {}
    for _o3247, _o3248 in ipairs(_o3240) do
      local _o3249, _o3250 = _o3243:WorldToViewportPoint(_o3248:GetPivot().Position)
      if _o3250 and _o3249.X >= _o3244.X and _o3249.X <= _o3245.X and _o3249.Y >= _o3244.Y and _o3249.Y <= _o3245.Y then
        table.insert(_o3246, _o3248)
      end
    end
    return _o3246
  end
  function _o2513.GetOrganizeTargets(_o3251, _o3252, _o3253, _o3254, _o3255)
    local _o3256, _o3257, _o3258 = {}, Vector3.zero, math.huge
    for _o3259, _o3260 in ipairs(_o3252) do
      local _o3261, _o3262 = _o3260:GetBoundingBox()
      local _o3263 = _o3251:GetModelBounds(_o3260)
      _o3257 = _o3257 + _o3261.Position
      _o3258 = math.min(_o3258, _o3263.Y)
      table.insert(_o3256, {Item = _o3260, BoxCFrame = _o3261, Size = _o3262, Name = _o3260.Name})
    end
    if #_o3256 == 0 then
      return {}
    end
    _o3257 = _o3257 / #_o3256
    table.sort(_o3256, function(_o3264, _o3265)
      if _o3264.Name ~= _o3265.Name then
        return _o3264.Name < _o3265.Name
      end
      return _o3264.Size.Magnitude > _o3265.Size.Magnitude
    end)
    local _o3266, _o3267 = CFrame.new(_o3257.X, _o3258, _o3257.Z) * CFrame.Angles(0, math.rad(_o3255), 0), {}
    if _o3253 == "Row" then
      local _o3268 = -_o3254
      for _o3269, _o3270 in ipairs(_o3256) do
        _o3268 = _o3268 + (_o3270.Size.X + _o3254)
      end
      local _o3271 = -_o3268 / 2
      for _o3272, _o3273 in ipairs(_o3256) do
        _o3267[_o3272] = Vector3.new(_o3271 + _o3273.Size.X / 2, _o3273.Size.Y / 2, 0)
        _o3271 = _o3271 + (_o3273.Size.X + _o3254)
      end
    elseif _o3253 == "Stack" then
      local _o3274 = 0
      for _o3275, _o3276 in ipairs(_o3256) do
        _o3267[_o3275] = Vector3.new(0, _o3274 + _o3276.Size.Y / 2, 0)
        _o3274 = _o3274 + (_o3276.Size.Y + _o3254)
      end
    else
      local _o3277 = math.ceil(math.sqrt(#_o3256))
      local _o3278, _o3279, _o3280 = math.ceil(#_o3256 / _o3277), 0, 0
      for _o3281, _o3282 in ipairs(_o3256) do
        _o3279, _o3280 = math.max(_o3279, _o3282.Size.X), math.max(_o3280, _o3282.Size.Z)
      end
      _o3279, _o3280 = _o3279 + _o3254, _o3280 + _o3254
      for _o3283, _o3284 in ipairs(_o3256) do
        local _o3285, _o3286 = (_o3283 - 1) % _o3277, math.floor((_o3283 - 1) / _o3277)
        _o3267[_o3283] = Vector3.new((_o3285 - (_o3277 - 1) / 2) * _o3279, _o3284.Size.Y / 2, (_o3286 - (_o3278 - 1) / 2) * _o3280)
      end
    end
    local _o3287 = {}
    for _o3288, _o3289 in ipairs(_o3256) do
      local _o3290 = _o3266 * CFrame.new(_o3267[_o3288])
      _o3287[_o3289.Item] = _o3290 * _o3289.BoxCFrame:Inverse() * _o3289.Item:GetPivot()
    end
    return _o3287
  end
  function _o2513.CreateItemGhost(_o3291, _o3292, _o3293)
    local _o3294, _o3295 = Instance.new("Model"), _o3292:GetPivot()
    _o3294.Name = "NonomyGhost"
    for _o3296, _o3297 in ipairs(_o3292:GetDescendants()) do
      if _o3297:IsA("BasePart") and _o3297.Transparency < 1 then
        local _o3298 = Instance.new("Part")
        _o3298.Size = _o3297.Size
        _o3298.CFrame = _o3297.CFrame
        _o3298.Anchored = true
        _o3298.CanCollide = false
        _o3298.CanQuery = false
        _o3298.CanTouch = false
        _o3298.CastShadow = false
        _o3298.Material = Enum.Material.Neon
        _o3298.Color = _o3293
        _o3298.Transparency = 0.65000000000000002
        _o3298.Parent = _o3294
      end
    end
    _o3294.WorldPivot = _o3295
    _o3294.Parent = Services.Workspace.CurrentCamera
    return _o3294
  end
  function _o2513.CreateSelectionRect(_o3299, _o3300)
    local _o3301, _o3302, _o3303 = Instance.new("ScreenGui"), Instance.new("Frame"), Instance.new("UIStroke")
    _o3301.Name = "NonomySelectionRect"
    _o3301.IgnoreGuiInset = true
    _o3301.ResetOnSpawn = false
    _o3302.BackgroundColor3 = _o3300
    _o3302.BackgroundTransparency = 0.80000000000000004
    _o3302.BorderSizePixel = 0
    _o3302.Visible = false
    _o3302.Parent = _o3301
    _o3303.Color = _o3300
    _o3303.Thickness = 1
    _o3303.Parent = _o3302
    _o3301.Parent = Services.CoreGui
    return _o3301, _o3302
  end
  function _o2513.CreateSelectionHighlight(_o3304, _o3305)
    local _o3306 = Instance.new("Highlight")
    _o3306.Adornee = _o3305
    _o3306.FillTransparency = 1
    _o3306.OutlineTransparency = 0
    _o3306.OutlineColor = Color3.fromRGB(255, 255, 255)
    _o3306.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    _o3306.Parent = _o3305
    return _o3306
  end
  function _o2513.GetChopPlacement(_o3307, _o3308)
    local _o3309 = _o3307:GetTreeBase(_o3308)
    if not _o3309 then
      return nil
    end
    local _o3310, _o3311 = RaycastParams.new(), {Utility:GetCharacter()}
    for _o3312, _o3313 in ipairs({"LogModels", "PlayerModels"}) do
      table.insert(_o3311, Services.Workspace:FindFirstChild(_o3313))
    end
    for _o3314, _o3315 in ipairs(_o2529()) do
      table.insert(_o3311, _o3315)
    end
    _o3310.FilterType = Enum.RaycastFilterType.Exclude
    _o3310.FilterDescendantsInstances = _o3311
    local _o3316 = (_o3309.CFrame * CFrame.new(0, -_o3309.Size.Y / 2, 0)).Position
    local _o3317 = Services.Workspace:Raycast(_o3316 + Vector3.new(0, 30, 0), Vector3.new(0, -40, 0), _o3310)
    local _o3318 = math.clamp((_o3317 and _o3317.Position.Y or _o3316.Y) - _o3316.Y + 0.5, 0.29999999999999999, math.max(0.29999999999999999, _o3309.Size.Y - 0.29999999999999999))
    local _o3319 = (_o3309.CFrame * CFrame.new(0, _o3318 - _o3309.Size.Y / 2, 0)).Position
    for _o3320, _o3321 in ipairs({Vector3.xAxis, -Vector3.xAxis, Vector3.zAxis, -Vector3.zAxis}) do
      local _o3322 = _o3319 + _o3321 * (_o3309.Size.X / 2 + 3)
      local _o3323 = Services.Workspace:Raycast(_o3322 + Vector3.new(0, 20, 0), Vector3.new(0, -30, 0), _o3310)
      if _o3323 and math.abs(_o3323.Position.Y - _o3319.Y) < 6 then
        local _o3324 = _o3323.Position + Vector3.new(0, 3, 0)
        return CFrame.new(_o3324, Vector3.new(_o3319.X, _o3324.Y, _o3319.Z)), _o3318
      end
    end
    return nil
  end
  function _o2513.ChopTree(_o3325, _o3326, _o3327, _o3328, _o3329, _o3330)
    Services.ReplicatedStorage.Interaction.RemoteProxy:FireServer(_o3326.CutEvent, {cuttingClass = "Axe", sectionId = 1, faceVector = Vector3.new(-1, 0, 0), height = _o3330 or 0.29999999999999999, hitPoints = _o3328, cooldown = 0.65000000000000002 * _o3329, tool = _o3327})
  end
  function _o2513.GetLiveAxes(_o3331)
    local _o3332 = {}
    for _o3333, _o3334 in ipairs(getgc(true)) do
      if type(_o3334) == "table" and rawget(_o3334, "SwingCooldown") and rawget(_o3334, "Range") and rawget(_o3334, "Damage") and rawget(_o3334, "ToolEnabledTick") then
        table.insert(_o3332, _o3334)
      end
    end
    return _o3332
  end
  function _o2513.GetPlayerPlot(_o3335, _o3336)
    local _o3337 = Services.Workspace:FindFirstChild("Properties")
    for _o3338, _o3339 in ipairs(_o3337 and _o3337:GetChildren() or {}) do
      local _o3340 = _o3339:FindFirstChild("Owner")
      if _o3340 and _o3336 and _o3340.Value == _o3336 then
        return _o3339
      end
    end
    return nil
  end
  function _o2513.GetFreePlots(_o3341)
    local _o3342, _o3343 = Services.Workspace:FindFirstChild("Properties"), {}
    for _o3344, _o3345 in ipairs(_o3342 and _o3342:GetChildren() or {}) do
      local _o3346 = _o3345:FindFirstChild("Owner")
      if _o3346 and _o3346.Value == nil and _o3345:FindFirstChild("OriginSquare") then
        table.insert(_o3343, _o3345)
      end
    end
    return _o3343
  end
  function _o2513.GetPlotFromPart(_o3347, _o3348)
    local _o3349 = Services.Workspace:FindFirstChild("Properties")
    if not _o3348 or not _o3349 then
      return nil
    end
    if _o3348:IsDescendantOf(_o3349) then
      local _o3350 = _o3348
      while _o3350.Parent ~= _o3349 do
        _o3350 = _o3350.Parent
      end
      return _o3350
    end
    for _o3351, _o3352 in ipairs(_o3349:GetChildren()) do
      local _o3353 = _o3352:FindFirstChild("OriginSquare")
      if _o3353 then
        local _o3354 = _o3353.CFrame:PointToObjectSpace(_o3348.Position)
        if math.abs(_o3354.X) <= _o3353.Size.X * 2.5 and math.abs(_o3354.Z) <= _o3353.Size.Z * 2.5 then
          return _o3352
        end
      end
    end
    return nil
  end
  function _o2513.PickFreePlot(_o3355, _o3356, _o3357)
    local _o3358, _o3359, _o3360 = nil, nil, _o3355:GetFreePlots()
    if _o3356 == "Random" then
      return _o3360[math.random(1, math.max(#_o3360, 1))]
    end
    for _o3361, _o3362 in ipairs(_o3360) do
      local _o3363 = _o3362.OriginSquare.Position
      local _o3364 = -(_o3363 - _o3357).Magnitude
      if _o3356 == "Furthest From Players" then
        _o3364 = math.huge
        for _o3365, _o3366 in ipairs(Services.Players:GetPlayers()) do
          local _o3367 = _o3366 ~= Utility:GetPlayer() and _o3366.Character and _o3366.Character:FindFirstChild("HumanoidRootPart")
          if _o3367 then
            _o3364 = math.min(_o3364, (_o3367.Position - _o3363).Magnitude)
          end
        end
      end
      if not _o3359 or _o3364 > _o3359 then
        _o3358, _o3359 = _o3362, _o3364
      end
    end
    return _o3358
  end
  function _o2513.GetPlotTeleportCFrame(_o3368, _o3369, _o3370)
    local _o3371 = _o3369.OriginSquare
    return CFrame.new(_o3371.Position + Vector3.new(0, _o3370 == "Above Plot" and 60 or _o3371.Size.Y / 2 + 4, 0))
  end
  function _o2513.GetStoreNPC(_o3372, _o3373)
    local _o3374 = Services.Workspace:FindFirstChild("Stores")
    for _o3375, _o3376 in ipairs(_o3374 and _o3374:GetChildren() or {}) do
      local _o3377 = _o3376:FindFirstChild(_o3373)
      if _o3377 and _o3377:FindFirstChild("Dialog") and _o3377:FindFirstChild("HumanoidRootPart") then
        return _o3377
      end
    end
    return nil
  end
  function _o2513.PromptChat(_o3378, _o3379)
    Services.ReplicatedStorage.NPCDialog.PromptChat:FireServer(true, _o3379, _o3379.Dialog)
  end
  function _o2513.SetChatting(_o3380, _o3381)
    pcall(Services.ReplicatedStorage.NPCDialog.SetChattingValue.InvokeServer, Services.ReplicatedStorage.NPCDialog.SetChattingValue, _o3381)
  end
  function _o2513.SendChatChoice(_o3382, _o3383, _o3384)
    return Services.ReplicatedStorage.NPCDialog.PlayerChatted:InvokeServer(_o3383, _o3384)
  end
  function _o2513.SetPropertyPurchasing(_o3385, _o3386)
    return Services.ReplicatedStorage.PropertyPurchasing.SetPropertyPurchasingValue:InvokeServer(_o3386)
  end
  function _o2513.PurchaseProperty(_o3387, _o3388)
    Services.ReplicatedStorage.PropertyPurchasing.ClientPurchasedProperty:FireServer(_o3388, _o3388.OriginSquare.Position + Vector3.new(0, 60, 0))
  end
  function _o2513.ExitPropertyPurchaseMode(_o3389)
    local _o3390 = Utility:GetPlayer():FindFirstChild("PlayerGui")
    local _o3391 = _o3390 and _o3390:FindFirstChild("PropertyPurchasingGUI")
    local _o3392 = _o3391 and _o3391:FindFirstChild("PropertyPurchasingClient")
    local _o3393, _o3394 = pcall(getsenv, _o3392)
    if _o3393 and type(_o3394) == "table" and _o3394.exitAll then
      pcall(_o3394.exitAll)
    end
  end
  function _o2513.GetSeatedVehicle(_o3395)
    local _o3396 = Utility:GetHumanoid()
    local _o3397 = _o3396 and _o3396.SeatPart
    local _o3398 = _o3397 and _o3397:FindFirstAncestorOfClass("Model")
    while _o3398 and not (_o3398:FindFirstChild("Type") and _o3398.Type.Value == "Vehicle") do
      _o3398 = _o3398:FindFirstAncestorOfClass("Model")
    end
    return _o3398, _o3397
  end
  function _o2513.IsSpawner(_o3399, _o3400)
    return _o3400 ~= nil and _o3400:FindFirstChild("ButtonRemote_SpawnButton") ~= nil and _o3400:FindFirstChild("Settings") ~= nil
  end
  function _o2513.GetSpawnerFromPart(_o3401, _o3402)
    local _o3403 = _o3402 and _o3402:FindFirstAncestorOfClass("Model")
    while _o3403 and not _o3401:IsSpawner(_o3403) do
      _o3403 = _o3403:FindFirstAncestorOfClass("Model")
    end
    return _o3403
  end
  function _o2513.GetOwnedSpawners(_o3404)
    local _o3405, _o3406, _o3407 = Services.Workspace:FindFirstChild("PlayerModels"), Utility:GetPlayer(), {}
    for _o3408, _o3409 in ipairs(_o3405 and _o3405:GetChildren() or {}) do
      local _o3410 = _o3409:FindFirstChild("Owner")
      if _o3410 and _o3410.Value == _o3406 and _o3404:IsSpawner(_o3409) then
        table.insert(_o3407, _o3409)
      end
    end
    return _o3407
  end
  function _o2513.GetClosestSpawner(_o3411, _o3412)
    local _o3413, _o3414 = math.huge
    for _o3415, _o3416 in ipairs(_o3411:GetOwnedSpawners()) do
      local _o3417 = (_o3416:GetPivot().Position - _o3412).Magnitude
      if _o3417 < _o3413 then
        _o3414, _o3413 = _o3416, _o3417
      end
    end
    return _o3414
  end
  function _o2513.GetSpawnerVehicle(_o3418, _o3419)
    local _o3420, _o3421 = Services.Workspace:FindFirstChild("PlayerModels"), _o3419.Settings:FindFirstChild("CurrentlySpawnedID")
    for _o3422, _o3423 in ipairs(_o3420 and _o3420:GetChildren() or {}) do
      local _o3424 = _o3423:FindFirstChild("Settings")
      local _o3425 = _o3424 and _o3424:FindFirstChild("SpawnId")
      if _o3421 and _o3425 and _o3425.Value == _o3421.Value and _o3423:FindFirstChild("Type") and _o3423.Type.Value == "Vehicle" then
        return _o3423
      end
    end
    return nil
  end
  function _o2513.GetVehicleColorName(_o3426, _o3427)
    local _o3428 = _o3427 and _o3427:FindFirstChild("PaintParts")
    local _o3429 = _o3428 and _o3428:FindFirstChildWhichIsA("BasePart", true)
    return _o3429 and _o3429.BrickColor.Name or nil
  end
  function _o2513.PressSpawner(_o3430, _o3431)
    Services.ReplicatedStorage.Interaction.RemoteProxy:FireServer(_o3431.ButtonRemote_SpawnButton)
  end
  function _o2513.GetUprightCFrame(_o3432, _o3433)
    local _o3434 = _o3433:GetPivot()
    local _o3435 = _o3434.LookVector * Vector3.new(1, 0, 1)
    if _o3435.Magnitude < 0.01 then
      _o3435 = Vector3.new(0, 0, -1)
    end
    return CFrame.lookAt(_o3434.Position + Vector3.new(0, 4, 0), _o3434.Position + Vector3.new(0, 4, 0) + _o3435.Unit)
  end
  function _o2513.IsTilted(_o3436, _o3437, _o3438)
    return math.deg(math.acos(math.clamp(_o3437:GetPivot().UpVector.Y, -1, 1))) > _o3438
  end
  function _o2513.GetWaterParts(_o3439)
    local _o3440 = {}
    for _o3441, _o3442 in ipairs(Services.Workspace:GetChildren()) do
      if _o3442.Name == "Water" or _o3442.Name:match("^Region_Water") then
        for _o3443, _o3444 in ipairs(_o3442:GetDescendants()) do
          if _o3444:IsA("BasePart") and _o3444.Name == "Water" then
            table.insert(_o3440, _o3444)
          end
        end
      end
    end
    return _o3440
  end
  function _o2513.CreateWaterFloor(_o3445, _o3446, _o3447)
    local _o3448 = Instance.new("Part")
    _o3448.Name = "NonomyWaterFloor"
    _o3448.Size = Vector3.new(_o3446.Size.X, 1, _o3446.Size.Z)
    _o3448.CFrame = _o3446.CFrame * CFrame.new(0, _o3446.Size.Y / 2 + _o3447 - 0.5, 0)
    _o3448.Anchored = true
    _o3448.Transparency = 1
    _o3448.CanQuery = false
    _o3448.CanTouch = false
    _o3448.Parent = Services.Workspace
    return _o3448
  end
  function _o2513.GetTreeClass(_o3449, _o3450)
    return _o2514(_o3450, "TreeClass")
  end
  function _o2513.GetStandingTrees(_o3451, _o3452)
    local _o3453 = {}
    for _o3454, _o3455 in ipairs(_o2529()) do
      for _o3456, _o3457 in ipairs(_o3455:GetChildren()) do
        if _o3451:IsStandingTree(_o3457) and _o2522(_o3452, _o2514(_o3457, "TreeClass")) then
          table.insert(_o3453, _o3457)
        end
      end
    end
    return _o3453
  end
  function _o2513.GetLogs(_o3458, _o3459, _o3460)
    local _o3461, _o3462, _o3463 = Services.Workspace:FindFirstChild("LogModels"), Utility:GetPlayer(), {}
    for _o3464, _o3465 in ipairs(_o3461 and _o3461:GetChildren() or {}) do
      local _o3466 = _o3465:FindFirstChild("Owner")
      if _o3465:FindFirstChild("TreeClass") and not (_o3459 and not (_o3466 and _o3466.Value == _o3462)) and _o2522(_o3460, _o2514(_o3465, "TreeClass")) then
        table.insert(_o3463, _o3465)
      end
    end
    return _o3463
  end
  function _o2513.GetWoodValue(_o3467, _o3468, _o3469)
    local _o3470 = _o3469[_o2514(_o3468, "TreeClass")]
    local _o3471 = _o3470 and (_o3467:IsPlank(_o3468) and _o3470.Plank or _o3470.Log)
    if not _o3471 then
      return nil
    end
    local _o3472 = 0
    for _o3473, _o3474 in ipairs(_o3467:GetWoodSections(_o3468)) do
      _o3472 = _o3472 + _o3474.Size.X * _o3474.Size.Y * _o3474.Size.Z
    end
    return _o3471 * _o3472
  end
  function _o2513.GetItemCategory(_o3475, _o3476)
    if _o3476:FindFirstChild("TreeClass") and not _o3476:FindFirstChild("Type") and (_o3475:IsPlank(_o3476) or _o3476.Parent and _o3476.Parent.Name == "LogModels") then
      return _o3475:IsPlank(_o3476) and "Planks" or "Logs"
    end
    return _o2514(_o3476, "Type")
  end
  function _o2513.GetItemDisplayName(_o3477, _o3478)
    local _o3479 = _o3477:GetItemCategory(_o3478)
    if _o3479 == "Logs" or _o3479 == "Planks" then
      return _o2514(_o3478, "TreeClass") .. (_o3477:IsPlank(_o3478) and " Plank" or " Log")
    end
    local _o3480 = _o2514(_o3478, "PurchasedBoxItemName") or _o2514(_o3478, "ItemName") or _o3478.Name
    return _o2538(_o3480)
  end
  function _o2513.GetItemDisplayNameFromId(_o3481, _o3482)
    return _o2538(_o3482)
  end
  function _o2513.IsItemModel(_o3483, _o3484, _o3485)
    local _o3486 = _o3484 and _o3484:FindFirstChild("Owner")
    if not _o3486 or not _o3484.Parent or not (_o3484.Parent.Name == "PlayerModels" or _o3484.Parent.Name == "LogModels") then
      return false
    end
    return not _o3485 or _o3486.Value == Utility:GetPlayer()
  end
  function _o2513.GetItemFromPart(_o3487, _o3488, _o3489)
    local _o3490 = _o3488 and _o3488:FindFirstAncestorOfClass("Model")
    while _o3490 and not _o3487:IsItemModel(_o3490, _o3489) do
      _o3490 = _o3490:FindFirstAncestorOfClass("Model")
    end
    return _o3490
  end
  function _o2513.GetItemModels(_o3491, _o3492)
    local _o3493 = {}
    for _o3494, _o3495 in ipairs({"PlayerModels", "LogModels"}) do
      local _o3496 = Services.Workspace:FindFirstChild(_o3495)
      for _o3497, _o3498 in ipairs(_o3496 and _o3496:GetChildren() or {}) do
        if _o3491:IsItemModel(_o3498, _o3492) then
          table.insert(_o3493, _o3498)
        end
      end
    end
    return _o3493
  end
  function _o2513.IsMovableItem(_o3499, _o3500)
    local _o3501, _o3502 = _o3500 and (_o3500.PrimaryPart or _o3500:FindFirstChildWhichIsA("BasePart", true)), _o3500 and _o3499:GetItemCategory(_o3500)
    return _o3501 ~= nil and not _o3501.Anchored and _o3502 ~= "Structure" and _o3502 ~= "Blueprint" and _o3502 ~= "Wire" and _o3502 ~= "Vehicle Spot"
  end
  function _o2513.FindItems(_o3503, _o3504, _o3505, _o3506, _o3507)
    local _o3508, _o3509 = {}, (_o3504 or ""):lower()
    if _o3506 then
      for _o3510, _o3511 in ipairs(_o3503:GetItemModels(true)) do
        local _o3512 = _o3503:GetItemDisplayName(_o3511)
        if (_o3509 == "" or _o3512:lower():find(_o3509, 1, true)) and _o2522(_o3505, _o3503:GetItemCategory(_o3511)) then
          table.insert(_o3508, {Item = _o3511, Name = _o3512})
        end
      end
    end
    if _o3507 then
      for _o3513, _o3514 in ipairs({Utility:GetCharacter(), Utility:GetUserBackpack()}) do
        for _o3515, _o3516 in ipairs(_o3514 and _o3514:GetChildren() or {}) do
          local _o3517 = _o3516:IsA("Tool") and _o2514(_o3516, "ToolName") and _o2538(_o2514(_o3516, "ToolName"))
          if _o3517 and (_o3509 == "" or _o3517:lower():find(_o3509, 1, true)) and _o2522(_o3505, "Tool") then
            table.insert(_o3508, {Tool = _o3516, Name = _o3517})
          end
        end
      end
    end
    return _o3508
  end
  function _o2513.GetTransportItems(_o3518, _o3519, _o3520, _o3521, _o3522)
    local _o3523 = {}
    for _o3524, _o3525 in ipairs(_o3518:GetItemModels(_o3520)) do
      if _o3518:IsMovableItem(_o3525) and _o2522(_o3519, _o3518:GetItemCategory(_o3525)) and (_o3525:GetPivot().Position - _o3522).Magnitude <= _o3521 then
        table.insert(_o3523, _o3525)
      end
    end
    return _o3523
  end
  function _o2513.GetBlueprintFolder(_o3526)
    local _o3527 = Utility:DataPath() .. "/Blueprints"
    if not isfolder(_o3527) then
      makefolder(_o3527)
    end
    return _o3527
  end
  function _o2513.GetSavedBlueprintNames(_o3528)
    local _o3529, _o3530, _o3531 = {}, pcall(listfiles, _o3528:GetBlueprintFolder())
    for _o3532, _o3533 in ipairs(_o3530 and _o3531 or {}) do
      local _o3534 = _o3533:match("([^/\\]+)%.json$")
      if _o3534 then
        table.insert(_o3529, _o3534)
      end
    end
    table.sort(_o3529)
    return _o3529
  end
  function _o2513.SaveBlueprintFile(_o3535, _o3536, _o3537)
    writefile(_o3535:GetBlueprintFolder() .. "/" .. _o3536 .. ".json", Services.HttpService:JSONEncode(_o3537))
  end
  function _o2513.LoadBlueprintFile(_o3538, _o3539)
    local _o3540, _o3541 = pcall(function()
      return Services.HttpService:JSONDecode(readfile(_o3538:GetBlueprintFolder() .. "/" .. _o3539 .. ".json"))
    end)
    return _o3540 and type(_o3541) == "table" and _o3541 or nil
  end
  function _o2513.DeleteBlueprintFile(_o3542, _o3543)
    pcall(delfile, _o3542:GetBlueprintFolder() .. "/" .. _o3543 .. ".json")
  end
  function _o2513.BlueprintFileExists(_o3544, _o3545)
    return isfile(_o3544:GetBlueprintFolder() .. "/" .. _o3545 .. ".json")
  end
  function _o2513.GetStructureCFrame(_o3546, _o3547)
    local _o3548 = _o3547:FindFirstChild("MainCFrame")
    if _o3548 and _o3548:IsA("CFrameValue") then
      return _o3548.Value
    end
    return _o3547.PrimaryPart and _o3547.PrimaryPart.CFrame or _o3547:GetPivot()
  end
  function _o2513.GetWirePoints(_o3549, _o3550)
    local _o3551, _o3552 = {}, 1
    while true do
      local _o3553 = _o3550:FindFirstChild(_o3552 == 1 and "End1" or "Point" .. _o3552) or _o3550:FindFirstChild("End2")
      if not _o3553 then
        break
      end
      table.insert(_o3551, _o3553.Position)
      if _o3553.Name == "End2" then
        break
      end
      _o3552 = _o3552 + 1
    end
    return _o3551
  end
  function _o2513.IsCopyAllowed(_o3554, _o3555, _o3556)
    local _o3557 = _o3554:GetItemCategory(_o3555)
    if _o3555:FindFirstChild("PurchasedBoxItemName") then
      return false
    end
    if _o3557 == "Structure" then
      return _o3556.Structures
    elseif _o3557 == "Blueprint" then
      return _o3556.Structures
    elseif _o3557 == "Furniture" or _o3557 == "Loose Item" then
      return _o3556.Furniture and _o2522(_o3556.FurnitureItems, _o3554:GetItemDisplayName(_o3555))
    elseif _o3557 == "Wire" then
      return _o3556.Wires and _o2522(_o3556.WireItems, _o3554:GetItemDisplayName(_o3555))
    elseif _o3557 == "Vehicle Spot" then
      return _o3556.VehicleSpawners
    elseif _o3557 == "Vehicle" then
      return _o3556.SpawnedVehicles
    elseif _o3557 == "Planks" then
      return _o3556.Wood
    end
    return false
  end
  function _o2513.SerializePlot(_o3558, _o3559, _o3560, _o3561)
    local _o3562, _o3563 = _o3559.OriginSquare.CFrame, {}
    for _o3564, _o3565 in ipairs(_o3558:GetItemModels(false)) do
      if _o3565.Owner.Value == _o3560 and _o3565.Parent.Name == "PlayerModels" and _o3558:IsCopyAllowed(_o3565, _o3561) then
        local _o3566 = _o3558:GetItemCategory(_o3565)
        local _o3567 = {ItemName = _o2514(_o3565, "ItemName") or _o2514(_o3565, "PurchasedBoxItemName") or _o3565.Name, Type = _o3566, CFrame = {_o3562:ToObjectSpace(_o3558:GetStructureCFrame(_o3565)):GetComponents()}, WoodClass = _o2514(_o3565, "BlueprintWoodClass") or _o2514(_o3565, "TreeClass")}
        if _o3566 == "Wire" then
          _o3567.Points = {}
          for _o3568, _o3569 in ipairs(_o3558:GetWirePoints(_o3565)) do
            table.insert(_o3567.Points, {_o3562:PointToObjectSpace(_o3569).X, _o3562:PointToObjectSpace(_o3569).Y, _o3562:PointToObjectSpace(_o3569).Z})
          end
        end
        if _o3561.Colors then
          local _o3570 = _o3565.PrimaryPart or _o3565:FindFirstChildWhichIsA("BasePart", true)
          _o3567.Color = _o3570 and _o3570.BrickColor.Name
        end
        table.insert(_o3563, _o3567)
      end
    end
    return {Version = 1, Items = _o3563}
  end
  function _o2513.GetPasteOrigin(_o3571, _o3572, _o3573, _o3574)
    return _o3572.OriginSquare.CFrame * CFrame.Angles(0, math.rad(_o3573), 0) + Vector3.new(0, _o3574, 0)
  end
  function _o2513.GetPasteCFrame(_o3575, _o3576, _o3577, _o3578)
    local _o3579 = CFrame.new(table.unpack(_o3576.CFrame))
    if _o3578 then
      _o3579 = CFrame.new(-_o3578) * _o3579
    end
    return _o3577 * _o3579
  end
  function _o2513.GetBlueprintCenter(_o3580, _o3581)
    local _o3582, _o3583 = Vector3.zero, 0
    for _o3584, _o3585 in ipairs(_o3581.Items) do
      _o3582 = _o3582 + Vector3.new(_o3585.CFrame[1], 0, _o3585.CFrame[3])
      _o3583 = _o3583 + 1
    end
    return _o3583 > 0 and _o3582 / _o3583 or Vector3.zero
  end
  function _o2513.GetOwnedBlueprints(_o3586)
    local _o3587 = Utility:GetPlayer():FindFirstChild("PlayerBlueprints")
    local _o3588, _o3589 = _o3587 and _o3587:FindFirstChild("Blueprints"), {}
    for _o3590, _o3591 in ipairs(_o3588 and _o3588:GetChildren() or {}) do
      _o3589[_o3591.Name] = true
    end
    return _o3589
  end
  function _o2513.GetBlueprintShopNames(_o3592, _o3593)
    local _o3594, _o3595, _o3596, _o3597, _o3598 = Services.ReplicatedStorage:FindFirstChild("ClientItemInfo"), _o3592:GetOwnedBlueprints(), {}, {}, Services.Workspace:FindFirstChild("Stores")
    for _o3599, _o3600 in ipairs(_o3598 and _o3598:GetChildren() or {}) do
      if _o3600.Name == "ShopItems" then
        for _o3601, _o3602 in ipairs(_o3600:GetChildren()) do
          local _o3603 = _o2514(_o3602, "BoxItemName")
          local _o3604 = _o3603 and _o3594 and _o3594:FindFirstChild(_o3603)
          if _o3604 and _o2514(_o3604, "Type") == "Structure" and _o2514(_o3604, "WoodCost") and not (_o3593 and _o3595[_o3603]) then
            _o2518(_o3596, _o3597, _o2538(_o3603))
          end
        end
      end
    end
    table.sort(_o3596)
    return _o3596
  end
  function _o2513.PlaceBlueprint(_o3605, _o3606, _o3607)
    Services.ReplicatedStorage.PlaceStructure.ClientPlacedBlueprint:FireServer(_o3606, _o3607, Utility:GetPlayer())
  end
  function _o2513.IsBlueprintBox(_o3608, _o3609)
    return _o2514(_o3609, "PurchasedBoxItemName") ~= nil and _o2514(_o3609, "Type") == "Blueprint"
  end
  function _o2513.OpenBox(_o3610, _o3611)
    Services.ReplicatedStorage.Interaction.ClientInteracted:FireServer(_o3611, "Open box")
  end
  function _o2513.GetMissingBlueprints(_o3612, _o3613)
    local _o3614, _o3615 = _o3612:GetOwnedBlueprints(), {}
    for _o3616, _o3617 in ipairs(_o3613.Items) do
      if _o3612:IsBlueprintEntry(_o3617) and not _o3614[_o3617.ItemName] then
        _o3615[_o3617.ItemName] = 1
      end
    end
    return _o3615
  end
  function _o2513.FindOwnedBox(_o3618, _o3619, _o3620)
    for _o3621, _o3622 in ipairs(_o3618:GetItemModels(true)) do
      if _o2514(_o3622, "PurchasedBoxItemName") == _o3619 and not _o3618:IsBlueprintBox(_o3622) and not (_o3620 and _o3620[_o3622]) then
        return _o3622
      end
    end
    return nil
  end
  function _o2513.PlaceBoxItem(_o3623, _o3624, _o3625, _o3626)
    Services.ReplicatedStorage.PlaceStructure.ClientPlacedStructure:FireServer(_o3625, _o3626, Utility:GetPlayer(), nil, _o3624, false, true)
  end
  function _o2513.PlaceBoxWire(_o3627, _o3628, _o3629, _o3630)
    local _o3631 = Services.ReplicatedStorage.ClientItemInfo:FindFirstChild(_o3629)
    Services.ReplicatedStorage.PlaceStructure.ClientPlacedWire:FireServer(_o3631, _o3630, Utility:GetPlayer(), _o3628, true)
  end
  function _o2513.GetBlueprintFilters(_o3632, _o3633, _o3634, _o3635, _o3636, _o3637, _o3638, _o3639, _o3640, _o3641, _o3642)
    return {Structures = _o3633, Wood = _o3634, Colors = _o3635, VehicleSpawners = _o3636, SpawnedVehicles = _o3637, Furniture = _o3638, FurnitureItems = _o3639, Wires = _o3640, WireConnections = _o3641, WireItems = _o3642}
  end
  function _o2513.IsBlueprintEntry(_o3643, _o3644)
    return _o3644.Type == "Blueprint" or _o3644.Type == "Structure" and _o3644.WoodClass ~= nil
  end
  function _o2513.IsBoxEntry(_o3645, _o3646)
    return _o3646.Type == "Furniture" or _o3646.Type == "Vehicle Spot" or _o3646.Type == "Wire" or _o3646.Type == "Structure" and _o3646.WoodClass == nil
  end
  function _o2513.GetEntryPlacement(_o3647, _o3648, _o3649)
    if _o3647:IsBlueprintEntry(_o3648) then
      return _o3649[_o3648.ItemName] and "Blueprint" or "MissingBlueprint"
    elseif _o3648.Type == "Furniture" or _o3648.Type == "Vehicle Spot" or _o3648.Type == "Structure" then
      return "Box"
    elseif _o3648.Type == "Wire" then
      return "Wire"
    end
    return nil
  end
  function _o2513.GetEntryWorldPoints(_o3650, _o3651, _o3652, _o3653)
    local _o3654 = {}
    for _o3655, _o3656 in ipairs(_o3651.Points or {}) do
      table.insert(_o3654, _o3652 * (Vector3.new(_o3656[1], _o3656[2], _o3656[3]) - (_o3653 or Vector3.zero)))
    end
    return _o3654
  end
  function _o2513.CountMissingBoxes(_o3657, _o3658, _o3659)
    local _o3660, _o3661 = {}, {}
    for _o3662, _o3663 in ipairs(_o3658.Items) do
      if _o3657:IsBoxEntry(_o3663) then
        _o3660[_o3663.ItemName] = (_o3660[_o3663.ItemName] or 0) + 1
      end
    end
    for _o3664, _o3665 in ipairs(_o3657:GetItemModels(true)) do
      local _o3666 = _o2514(_o3665, "PurchasedBoxItemName")
      if _o3666 and _o3660[_o3666] and not _o3657:IsBlueprintBox(_o3665) and not (_o3659 and _o3659[_o3665]) then
        _o3661[_o3666] = (_o3661[_o3666] or 0) + 1
      end
    end
    local _o3667 = {}
    for _o3668, _o3669 in pairs(_o3660) do
      if _o3669 > (_o3661[_o3668] or 0) then
        _o3667[_o3668] = _o3669 - (_o3661[_o3668] or 0)
      end
    end
    return _o3667
  end
  function _o2513.CreateBlueprintPreview(_o3670, _o3671, _o3672, _o3673)
    local _o3674, _o3675 = Instance.new("Model"), Services.ReplicatedStorage:FindFirstChild("ClientItemInfo")
    _o3674.Name = "NonomyBuildPreview"
    for _o3676, _o3677 in ipairs(_o3671.Items) do
      local _o3678 = _o3675 and _o3675:FindFirstChild(_o3677.ItemName)
      local _o3679 = _o3678 and (_o3678:FindFirstChild("PlacingModel") or _o3678:FindFirstChild("Model"))
      if _o3679 and _o3677.Type ~= "Wire" then
        local _o3680, _o3681, _o3682 = Instance.new("Model"), CFrame.new(-_o3673) * CFrame.new(table.unpack(_o3677.CFrame)), _o3679:IsA("Model") and (_o3679.PrimaryPart and _o3679.PrimaryPart.CFrame or _o3679:GetPivot()) or _o3679.CFrame
        _o3680.Name = tostring(_o3676)
        for _o3683, _o3684 in ipairs(_o3679:GetDescendants()) do
          if _o3684:IsA("BasePart") and _o3684.Transparency < 1 then
            local _o3685 = Instance.new("Part")
            _o3685.Size = _o3684.Size
            _o3685.CFrame = _o3681 * _o3682:ToObjectSpace(_o3684.CFrame)
            _o3685.Anchored = true
            _o3685.CanCollide = false
            _o3685.CanQuery = false
            _o3685.CanTouch = false
            _o3685.CastShadow = false
            _o3685.Material = Enum.Material.ForceField
            _o3685.Color = _o3672
            _o3685.Transparency = 0.40000000000000002
            _o3685.Parent = _o3680
          end
        end
        _o3680.Parent = _o3674
      end
    end
    _o3674.WorldPivot = CFrame.new()
    _o3674.Parent = Services.Workspace.CurrentCamera
    return _o3674
  end
  function _o2513.GetBuildOrigin(_o3686, _o3687, _o3688, _o3689, _o3690, _o3691)
    local _o3692 = _o3687
    if _o3690 and _o3689 then
      local _o3693 = _o3689.OriginSquare.CFrame:PointToObjectSpace(_o3692)
      _o3692 = _o3689.OriginSquare.CFrame * Vector3.new(math.round(_o3693.X), _o3693.Y, math.round(_o3693.Z))
    end
    return CFrame.new(_o3692 + Vector3.new(0, _o3691, 0)) * CFrame.Angles(0, math.rad(_o3688), 0)
  end
  function _o2513.IsBlueprintModel(_o3694, _o3695)
    return _o3695 ~= nil and _o2514(_o3695, "Type") == "Blueprint" and _o3695:FindFirstChild("Owner") ~= nil
  end
  function _o2513.GetBlueprintFromPart(_o3696, _o3697)
    local _o3698 = _o3697 and _o3697:FindFirstAncestorOfClass("Model")
    while _o3698 and not _o3696:IsBlueprintModel(_o3698) do
      _o3698 = _o3698:FindFirstAncestorOfClass("Model")
    end
    return _o3698 and _o3698.Owner.Value == Utility:GetPlayer() and _o3698 or nil
  end
  function _o2513.GetOwnedBlueprintModels(_o3699)
    local _o3700 = {}
    for _o3701, _o3702 in ipairs(_o3699:GetItemModels(true)) do
      if _o3699:IsBlueprintModel(_o3702) then
        table.insert(_o3700, _o3702)
      end
    end
    return _o3700
  end
  function _o2513.GetBlueprintWoodCost(_o3703, _o3704)
    local _o3705 = Services.ReplicatedStorage.ClientItemInfo:FindFirstChild(_o2514(_o3704, "ItemName") or "")
    return _o3705 and _o2514(_o3705, "WoodCost") or 1
  end
  function _o2513.GetPlankVolume(_o3706, _o3707)
    local _o3708 = 0
    for _o3709, _o3710 in ipairs(_o3707:GetChildren()) do
      if _o3710.Name == "WoodSection" and _o3710:IsA("BasePart") then
        _o3708 = _o3708 + _o3710.Size.X * _o3710.Size.Y * _o3710.Size.Z
      end
    end
    return _o3708
  end
  function _o2513.GetPlanks(_o3711, _o3712)
    local _o3713, _o3714, _o3715 = Services.Workspace:FindFirstChild("PlayerModels"), Utility:GetPlayer(), {}
    for _o3716, _o3717 in ipairs(_o3713 and _o3713:GetChildren() or {}) do
      local _o3718 = _o3717:FindFirstChild("Owner")
      if _o3711:IsPlank(_o3717) and _o3718 and (not _o3712 or _o3718.Value == _o3714) then
        table.insert(_o3715, _o3717)
      end
    end
    return _o3715
  end
  function _o2513.GetPlankFromPart(_o3719, _o3720)
    local _o3721 = _o3719:GetWoodFromPart(_o3720)
    return _o3721 and _o3719:IsPlank(_o3721) and _o3721 or nil
  end
  function _o2513.FindFillPlank(_o3722, _o3723, _o3724, _o3725, _o3726)
    local _o3727, _o3728 = math.huge
    for _o3729, _o3730 in ipairs(_o3723) do
      local _o3731 = _o3722:GetPlankVolume(_o3730)
      if _o3730.Parent and not (_o3726 and _o3726[_o3730]) and _o2522(_o3724, _o2514(_o3730, "TreeClass")) and _o3731 >= _o3725 and _o3731 < _o3727 then
        _o3728, _o3727 = _o3730, _o3731
      end
    end
    return _o3728
  end
  function _o2513.GetFillCFrame(_o3732, _o3733)
    local _o3734 = _o3733.PrimaryPart or _o3733:FindFirstChildWhichIsA("BasePart", true)
    return _o3734 and _o3734.CFrame or _o3733:GetPivot()
  end
  return _o2513
end
_o1596["Games/Lumber Tycoon 2/Loader.lua"] = function(...)
  return function(_o3735)
    local _o3736 = {MainTabGroup = _o3735:TabGroup({Name = "Signature"}), EnhancementsTabGroup = _o3735:TabGroup({Name = "Enhancements"}), SecondaryTabGroup = _o3735:TabGroup({Name = "Player"}), ThirdTabGroup = _o3735:TabGroup({Name = "Universal"}), FourthTabGroup = _o3735:TabGroup({Name = "Utilities"}), FifthTabGroup = _o3735:TabGroup({Name = "Settings"})}
    local _o3737 = {Wood = _o3736.MainTabGroup:Tab({Name = "Wood", Image = "rbxassetid://10709769508"}), Automation = _o3736.MainTabGroup:Tab({Name = "Automation", Image = "rbxassetid://10709782230"}), Items = _o3736.MainTabGroup:Tab({Name = "Items", Image = "rbxassetid://10734909540"}), Blueprints = _o3736.MainTabGroup:Tab({Name = "Blueprints", Image = "rbxassetid://10723425187"}), Character = _o3736.EnhancementsTabGroup:Tab({Name = "Character", Image = "rbxassetid://10747372167"}), Land = _o3736.EnhancementsTabGroup:Tab({Name = "Land", Image = "rbxassetid://10723407389"}), Dragger = _o3736.EnhancementsTabGroup:Tab({Name = "Dragger", Image = "rbxassetid://10723404472"}), Player = _o3736.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o3736.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o3736.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o3736.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o3736.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o3736.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o3736.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o3736.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o3736.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o3736.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o3738 = {["Tree Chopping"] = _o3737.Wood:Section({Side = "Left"}), ["Tree Finder"] = _o3737.Wood:Section({Side = "Left"}), ["Cutting"] = _o3737.Wood:Section({Side = "Right"}), ["Auto Farm"] = _o3737.Automation:Section({Side = "Left"}), ["Auto Buy"] = _o3737.Automation:Section({Side = "Left"}), ["Wood Selling"] = _o3737.Automation:Section({Side = "Right"}), ["Sawmill Whitelist"] = _o3737.Automation:Section({Side = "Right"}), ["Item Transport"] = _o3737.Items:Section({Side = "Left"}), ["Item Organizer"] = _o3737.Items:Section({Side = "Left"}), ["Dupe"] = _o3737.Items:Section({Side = "Right"}), ["Inventory Search"] = _o3737.Items:Section({Side = "Right"}), ["Blueprint Manager"] = _o3737.Blueprints:Section({Side = "Left"}), ["Blueprint Filters"] = _o3737.Blueprints:Section({Side = "Left"}), ["Filler"] = _o3737.Blueprints:Section({Side = "Left"}), ["Blueprint Building"] = _o3737.Blueprints:Section({Side = "Right"}), ["Base Copier"] = _o3737.Blueprints:Section({Side = "Right"}), ["Character Enhancements"] = _o3737.Character:Section({Side = "Left"}), ["Vehicle Handling"] = _o3737.Character:Section({Side = "Left"}), ["Vehicle Movement"] = _o3737.Character:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Vehicle Movement"}}), ["Vehicle Spawning"] = _o3737.Character:Section({Side = "Right"}), ["Land Management"] = _o3737.Land:Section({Side = "Left"}), ["Dragger Enhancements"] = _o3737.Dragger:Section({Side = "Left"}), ["Client Movement"] = _o3737.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o3737.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o3737.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o3737.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Vehicle Teleports"] = _o3737.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Vehicle Teleports"}}), ["Game Teleports"] = _o3737.Teleport:Section({Side = "Right"}), ["Waypoints"] = _o3737.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Perception Options"] = _o3737.Visuals:Section({Side = "Right"}), ["Extrasensory Perception"] = _o3737.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o3737.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o3737.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o3737.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Player Flinging"] = _o3737.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o3737.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o3737.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o3737.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o3737.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o3737.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o3737.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o3737.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o3737.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o3737.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o3737.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o3737.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o3737.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o3737.Server:Section({Side = "Left"}), ["Server Information"] = _o3737.Server:Section({Side = "Left"}), ["Player Information"] = _o3737.Server:Section({Side = "Left"}), ["Staff Watch"] = _o3737.Server:Section({Side = "Right"}), ["Server Logs"] = _o3737.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o3737.Server:Section({Side = "Right"}), ["Developer Mode"] = _o3737.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o3737.Debug:Section({Side = "Right"}), ["Log Reports"] = _o3737.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o3737.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o3737.Settings:Section({Side = "Right"})}
    return {TabGroups = _o3736, AvailableTabs = _o3737, Sections = _o3738}
  end
end
_o1596["Games/Lumber Tycoon 2/Pre.lua"] = function(...)
  getgenv().LumberLibrary = require("Games/Lumber Tycoon 2/Library/LumberLibrary.lua")
end
if type(_o1594) == "function" then
  _o1594(_o1596, _o1595, _o1597, _o1598)
end
return true
