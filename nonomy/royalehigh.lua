local _o5559 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o5560 = {}
local _o5561 = {}
local _o5562 = {["Games/Royale High/Features/Academic Classes.lua"] = "Academic Classes", ["Games/Royale High/Features/Auto Collect Candy.lua"] = "Auto Collect Candy", ["Games/Royale High/Features/Auto Collect Chests.lua"] = "Auto Collect Chests", ["Games/Royale High/Features/Auto Stack Farm.lua"] = "Auto Stack Farm", ["Games/Royale High/Features/Auto Win Rainy Days.lua"] = "Auto Win Rainy Days", ["Games/Royale High/Features/Card Captcha.lua"] = "Card Captcha", ["Games/Royale High/Features/Class Schedule.lua"] = "Class Schedule", ["Games/Royale High/Features/Daily Rewards.lua"] = "Daily Rewards", ["Games/Royale High/Features/Diamond Farm.lua"] = "Diamond Farm", ["Games/Royale High/Features/Falling Leaves Festival.lua"] = "Falling Leaves Festival", ["Games/Royale High/Features/Game Teleports.lua"] = "Game Teleports", ["Games/Royale High/Features/Gamepass Spoofer.lua"] = "Gamepass Spoofer", ["Games/Royale High/Features/Item Spawner.lua"] = "Item Spawner", ["Games/Royale High/Features/Perception Options.lua"] = "Perception Options", ["Games/Royale High/Features/Physical Classes.lua"] = "Physical Classes"}
local _o5563 = {["Games/Royale High/Features/Academic Classes.lua"] = {}, ["Games/Royale High/Features/Auto Collect Candy.lua"] = {"fireproximityprompt"}, ["Games/Royale High/Features/Auto Collect Chests.lua"] = {}, ["Games/Royale High/Features/Auto Stack Farm.lua"] = {}, ["Games/Royale High/Features/Auto Win Rainy Days.lua"] = {}, ["Games/Royale High/Features/Card Captcha.lua"] = {}, ["Games/Royale High/Features/Class Schedule.lua"] = {}, ["Games/Royale High/Features/Daily Rewards.lua"] = {"fireproximityprompt"}, ["Games/Royale High/Features/Diamond Farm.lua"] = {}, ["Games/Royale High/Features/Falling Leaves Festival.lua"] = {"firetouchinterest"}, ["Games/Royale High/Features/Game Teleports.lua"] = {}, ["Games/Royale High/Features/Gamepass Spoofer.lua"] = {}, ["Games/Royale High/Features/Item Spawner.lua"] = {"getconnections"}, ["Games/Royale High/Features/Perception Options.lua"] = {}, ["Games/Royale High/Features/Physical Classes.lua"] = {"fireproximityprompt"}}
_o5561["Games/Royale High/Features/Academic Classes.lua"] = function(...)
  local _o5564 = "Academic Classes"
  Sections[_o5564]:Toggle({Name = "Enable Auto Typer", KeybindEnabled = true, Default = false, Callback = function(_o5565)
    if not _o5565 then
      Utility:KillMaidInstance("AutoTyper")
      Utility:KillMaidInstance("AutoTyperUpdate")
      Utility:KillMaidInstance("AutoTyperSit")
      return
    end
    Maid.AutoTyper = task.spawn(function()
      local _o5566, _o5567, _o5568, _o5569, _o5570, _o5571, _o5572, _o5573, _o5574, _o5575 = Services.ReplicatedStorage:WaitForChild("ComputerMinigameRemotes"), nil, 0, {}, {}, {}, nil, nil, 0, false
      Maid.AutoTyperUpdate = _o5566.Update.OnClientEvent:Connect(function(_o5576)
        _o5567 = _o5576
        _o5568 = _o5568 + 1
      end)
      Maid.AutoTyperSit = task.spawn(function()
        while NonomyLibrary:ReturnFeatures()["Enable_Auto_Typer"].State do
          local _o5577, _o5578 = Utility:GetHumanoid(), Services.Workspace:FindFirstChild("ComputerClass")
          if RHLibrary:GetCurrentClass() ~= "Computer" then
            _o5575 = false
          end
          if RHLibrary:GetCurrentClass() == "Computer" and not _o5575 and not RHLibrary:IsLeavingClass() and not _o5577.Sit and _o5578 and NonomyLibrary:ReturnFeatures()["Auto_Sit_At_Computer"].State then
            local _o5579 = Utility:GetHumanoidRootPart()
            for _o5580, _o5581 in pairs(_o5578:GetDescendants()) do
              if _o5581.Name == "gamingchairseatcomputers" and _o5581:IsA("Seat") and not _o5581.Occupant and (_o5581.Position - _o5579.Position).Magnitude < 80 then
                _o5579.CFrame = _o5581.CFrame * CFrame.new(0, 3, 0)
                _o5579.AssemblyLinearVelocity = Vector3.new(0, -10, 0)
                break
              end
            end
          end
          task.wait(1)
        end
      end)
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Typer"].State do
        local _o5582 = false
        repeat
          local _o5583 = Utility:GetUserInterface():FindFirstChild("RH4Classes")
          local _o5584 = _o5583 and _o5583:FindFirstChild("ComputerGame")
          local _o5585 = _o5584 and _o5584:FindFirstChild("CurrentWord")
          if not _o5585 or not _o5584.Visible then
            if _o5572 and RHLibrary:GetCurrentClass() == "Computer" then
              _o5575 = true
              RHLibrary:StandUp()
            end
            _o5567, _o5571, _o5572, _o5573, _o5574 = nil, {}, nil, nil, 0
            task.wait(0.5)
            _o5582 = true
            break
          end
          _o5572 = _o5572 or os.clock()
          _o5573 = _o5573 or math.max(1, math.floor(NonomyLibrary:ReturnFeatures()["Average_WPM"]:GetValue() * RHLibrary:Between(0.94999999999999996, 1.05) + 0.5))
          if not _o5567 and os.clock() - _o5572 < 1.5 then
            task.wait(0.10000000000000001)
            _o5582 = true
            break
          end
          local _o5586, _o5587
          if _o5567 and type(_o5567.CurrentWord) == "string" then
            _o5586, _o5587 = _o5567.CurrentWord, _o5567.CorrectLetters or {}
          else
            _o5586, _o5587 = RHLibrary:ReadTypingLabel(_o5585.Text)
          end
          local _o5588, _o5589 = RHLibrary:GetTypingProgress(_o5586, _o5587)
          local _o5590 = math.max(0.050000000000000003, (57 - (os.clock() - _o5572)) / math.max(1, _o5573 - _o5574))
          if _o5571.Word ~= _o5586 then
            if _o5571.Word then
              _o5574 = _o5574 + 1
              task.wait(_o5590 * RHLibrary:Between(0.080000000000000002, 0.20000000000000001))
            end
            _o5571 = {Word = _o5586}
          end
          if _o5574 >= _o5573 then
            task.wait(1)
            _o5582 = true
            break
          end
          for _o5591 = 1, _o5589 or _o5588 do
            local _o5592 = _o5571[_o5591]
            if _o5592 then
              local _o5593 = _o5592.Character .. _o5592.Key
              if _o5587[_o5591] then
                _o5569[_o5592.Character] = _o5592.Key
                _o5570[_o5593] = nil
              elseif _o5569[_o5592.Character] ~= _o5592.Key then
                _o5570[_o5593] = (_o5570[_o5593] or 0) + 1
              end
              _o5571[_o5591] = nil
            end
          end
          local _o5594, _o5595, _o5596 = math.max(0.029999999999999999, _o5590 * 0.85999999999999999 / math.max(1, #_o5586 - _o5588)), _o5568, _o5588
          local _o5597, _o5598 = os.clock() + 1.5 + #_o5586 * _o5594 * 1.3999999999999999, false
          if _o5589 then
            for _o5599 = _o5589, _o5588 do
              task.wait(_o5594 * RHLibrary:Between(0.59999999999999998, 1.3999999999999999))
              _o5566.Back:FireServer()
            end
            _o5596 = _o5589 - 1
          else
            for _o5600 = _o5588 + 1, #_o5586 do
              local _o5601 = _o5586:sub(_o5600, _o5600)
              local _o5602 = RHLibrary:ChooseTypingKey(_o5601, _o5569, _o5570)
              task.wait(_o5594 * RHLibrary:Between(0.59999999999999998, 1.3999999999999999))
              _o5571[_o5600] = {Character = _o5601, Key = _o5602}
              _o5566.LetterTyped:FireServer(_o5602)
            end
            _o5596 = #_o5586
          end
          repeat
            task.wait()
            if _o5568 ~= _o5595 and _o5567 then
              local _o5603 = RHLibrary:GetTypingProgress(_o5567.CurrentWord or "", _o5567.CorrectLetters or {})
              _o5598 = _o5567.CurrentWord ~= _o5586 or _o5603 == _o5596 or _o5596 == #_o5586 and _o5603 == 0
            end
          until _o5598 or os.clock() > _o5597
          _o5582 = true
        until true
        if not _o5582 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5564]:CheckBox({Name = "Auto Sit At Computer", Default = true, Callback = function(_o5604)
  end}, "WriteHere")
  Sections[_o5564]:Slider({Name = "Average WPM", DisplayMethod = "Round", Minimum = 10, Maximum = 150, Default = 50, Callback = function(_o5605)
  end}, "WriteHere")
  Sections[_o5564]:Divider()
  Sections[_o5564]:Toggle({Name = "Enable Auto English", KeybindEnabled = true, Default = false, Callback = function(_o5606)
    if not _o5606 then
      Utility:KillMaidInstance("AutoEnglish")
      Utility:KillMaidInstance("AutoEnglishAnswer")
      return
    end
    Maid.AutoEnglish = task.spawn(function()
      local _o5607, _o5608 = Services.ReplicatedStorage:WaitForChild("EnglishClassRemote"), 0
      Maid.AutoEnglishAnswer = _o5607.OnClientEvent:Connect(function(_o5609, _o5610)
        local _o5611 = _o5609 == "Start" and _o5610 and _o5610[2]
        if not _o5611 then
          return
        end
        _o5608 = _o5608 + 1
        local _o5612, _o5613, _o5614 = _o5608, RHLibrary:GetCorrectlySpelledWord(_o5611), Utility:GetUserInterface():FindFirstChild("RH4Classes")
        local _o5615 = _o5614 and _o5614:FindFirstChild("EnglishClass")
        local _o5616, _o5617 = _o5615 and _o5615:FindFirstChild("Results"), os.clock() + 6
        if not _o5613 then
          return
        end
        while _o5616 and _o5616.Visible and os.clock() < _o5617 do
          task.wait(0.10000000000000001)
        end
        task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Answer_Delay"]:GetRange()))
        if _o5612 ~= _o5608 or not NonomyLibrary:ReturnFeatures()["Enable_Auto_English"].State then
          return
        end
        _o5607:FireServer(_o5613)
      end)
    end)
  end}, "WriteHere")
  Sections[_o5564]:RangeSlider({Name = "Answer Delay", DisplayMethod = "Tenths", Minimum = 0.80000000000000004, Maximum = 8, DefaultMin = 1.8, DefaultMax = 3.6000000000000001, Callback = function(_o5618, _o5619)
  end}, "WriteHere")
  Sections[_o5564]:Divider()
  Sections[_o5564]:Toggle({Name = "Enable Auto Study", KeybindEnabled = true, Default = false, Callback = function(_o5620)
    if not _o5620 then
      Utility:KillMaidInstance("AutoStudy")
      return
    end
    Maid.AutoStudy = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Study"].State do
        local _o5621 = false
        repeat
          local _o5622 = Utility:GetUserInterface():FindFirstChild("RH4Classes")
          local _o5623 = _o5622 and _o5622:FindFirstChild("StudyHallCramSession")
          local _o5624 = _o5623 and _o5623.Visible and RHLibrary:GetScriptEnvironment(_o5623, "StudyHallLocal")
          if not _o5624 then
            task.wait(0.5)
            _o5621 = true
            break
          end
          local _o5625, _o5626, _o5627 = RHLibrary:GetStudyState(_o5624)
          if not _o5625 or #_o5625 == 0 then
            task.wait(0.20000000000000001)
            _o5621 = true
            break
          end
          if _o5626 == "Studying" then
            task.wait(RHLibrary:Between(1, 1.8) + #_o5625 * RHLibrary:Between(0.25, 0.45000000000000001))
            RHLibrary:CallAsGameScript(_o5624.Ready)
            task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Study_Delay"]:GetRange()))
          elseif _o5626 == "Answering" and #_o5627 < #_o5625 then
            RHLibrary:CallAsGameScript(_o5624.Input, _o5625[#_o5627 + 1])
            task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Study_Delay"]:GetRange()))
          else
            task.wait(0.10000000000000001)
          end
          _o5621 = true
        until true
        if not _o5621 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5564]:RangeSlider({Name = "Study Delay", DisplayMethod = "Hundredths", Minimum = 0.29999999999999999, Maximum = 5, DefaultMin = 0.45000000000000001, DefaultMax = 0.90000000000000002, Callback = function(_o5628, _o5629)
  end}, "WriteHere")
  Sections[_o5564]:Divider()
  Sections[_o5564]:Toggle({Name = "Enable Auto Potion", KeybindEnabled = true, Default = false, Callback = function(_o5630)
    if not _o5630 then
      Utility:KillMaidInstance("AutoPotion")
      return
    end
    Maid.AutoPotion = task.spawn(function()
      local _o5631 = false
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Potion"].State do
        local _o5632 = false
        repeat
          local _o5633 = Utility:GetUserInterface():FindFirstChild("RH4Classes")
          local _o5634 = _o5633 and _o5633:FindFirstChild("PotionologyGame")
          local _o5635 = _o5634 and _o5634.Visible and RHLibrary:GetScriptEnvironment(_o5634, "RH4PotionologyLocalScript")
          local _o5636 = _o5635 and _o5634.recipe:FindFirstChild("Button1")
          if not _o5636 then
            _o5631 = false
            task.wait(0.20000000000000001)
            _o5632 = true
            break
          end
          if not _o5631 then
            _o5631 = true
            task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Potion_Start_Delay"]:GetRange()))
            _o5632 = true
            break
          end
          RHLibrary:CallAsGameScript(function()
            local _o5637 = _o5634.recipe:FindFirstChild("Button1")
            if _o5637 then
              _o5635.ButtonClick({Image = _o5637.Image})
            end
          end)
          task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Potion_Delay"]:GetRange()))
          _o5632 = true
        until true
        if not _o5632 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5564]:RangeSlider({Name = "Potion Delay", DisplayMethod = "Hundredths", Minimum = 0.10000000000000001, Maximum = 5, DefaultMin = 0.17999999999999999, DefaultMax = 0.29999999999999999, Callback = function(_o5638, _o5639)
  end}, "WriteHere")
  Sections[_o5564]:RangeSlider({Name = "Potion Start Delay", DisplayMethod = "Hundredths", Minimum = 0.10000000000000001, Maximum = 5, DefaultMin = 0.25, DefaultMax = 0.45000000000000001, Callback = function(_o5640, _o5641)
  end}, "WriteHere")
  Sections[_o5564]:Divider()
  Sections[_o5564]:Toggle({Name = "Enable Auto Star Gazing", KeybindEnabled = true, Default = false, Callback = function(_o5642)
    if not _o5642 then
      Utility:KillMaidInstance("AutoStarGazing")
      Utility:KillMaidInstance("StarGazingSpawns")
      return
    end
    Maid.AutoStarGazing = task.spawn(function()
      local _o5643, _o5644, _o5645, _o5646 = false, {}, 0, Services.ReplicatedStorage:WaitForChild("TelescopeGameRemote")
      Maid.StarGazingSpawns = _o5646.OnClientEvent:Connect(function(_o5647, _o5648)
        if _o5647 == "Spawn" then
          table.insert(_o5644, {_o5648, os.clock() + RHLibrary:Between(0.69999999999999996, 1.6000000000000001)})
        end
      end)
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Star_Gazing"].State do
        local _o5649 = false
        repeat
          local _o5650, _o5651 = NonomyLibrary:ReturnFeatures(), RHLibrary:GetCurrentScheduleEvent()
          if not _o5651 or _o5651.Event ~= "TelescopeGame" then
            _o5643 = false
            _o5644 = {}
            task.wait(1)
            _o5649 = true
            break
          end
          if not _o5643 then
            _o5646:FireServer("Start")
            _o5643 = true
          end
          if _o5650["Star_Types"]:IsSelected("BrightStar") and os.clock() >= _o5645 then
            _o5646:FireServer("Get", "BrightStar")
            _o5645 = os.clock() + RHLibrary:Between(_o5650["Star_Collect_Interval"]:GetRange())
          end
          for _o5652 = #_o5644, 1, -1 do
            local _o5653, _o5654 = _o5644[_o5652][1], _o5644[_o5652][2]
            if os.clock() >= _o5654 then
              table.remove(_o5644, _o5652)
              if _o5650["Star_Types"]:IsSelected(_o5653) then
                _o5646:FireServer("Get", _o5653)
              end
            end
          end
          task.wait(0.10000000000000001)
          _o5649 = true
        until true
        if not _o5649 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5564]:RangeSlider({Name = "Star Collect Interval", DisplayMethod = "Hundredths", Minimum = 0.80000000000000004, Maximum = 10, DefaultMin = 1.2, DefaultMax = 2.5, Callback = function(_o5655, _o5656)
  end}, "WriteHere")
  Sections[_o5564]:Dropdown({Name = "Star Types", Search = false, Multi = true, Required = true, Options = RHLibrary.StarTypes, Default = table.clone(RHLibrary.StarTypes), Callback = function(_o5657)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Auto Collect Candy.lua"] = function(...)
  local _o5658 = "Auto Collect Candy"
  Sections[_o5658]:Toggle({Name = "Enable Collect Candy", KeybindEnabled = true, Default = false, Callback = function(_o5659)
    if not _o5659 then
      Utility:KillMaidInstance("AutoCollectCandy")
      Utility:KillMaidInstance("CandyTouchRestore")
      Utility:KillMaidInstance("CandyIdle")
      if Maid.RewardTeleport == "Candy" then
        Utility:KillMaidInstance("RewardTeleport")
      end
      return
    end
    Maid.AutoCollectCandy = task.spawn(function()
      local _o5660 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Collect_Candy"].State do
        local _o5661 = false
        repeat
          local _o5662, _o5663 = NonomyLibrary:ReturnFeatures(), RHLibrary:GetBusySchoolFlag()
          local _o5664, _o5665, _o5666 = _o5663 and _o5662[_o5663].State or _o5662["Enable_Auto_Homework"].State and RHLibrary:IsHomeworkOpen(), _o5662["Enable_Diamond_Collection"].State and not Maid.DiamondFarmIdle, RHLibrary:GetCandyBowlCooldowns()
          local _o5667, _o5668, _o5669, _o5670 = not _o5664 and not _o5665 and not Maid.RewardTeleport and RHLibrary:CanRoam(), nil, nil, false
          for _o5671, _o5672 in ipairs(RHLibrary:GetCandyBowls()) do
            local _o5673 = false
            repeat
              local _o5674 = RHLibrary:GetCandyBowlId(_o5672)
              if _o5674 and (_o5666[_o5674] or 0) <= os.time() and (_o5660[_o5674] or 0) <= os.clock() then
                _o5670 = true
                local _o5675 = RHLibrary:GetCandyBowlClickRemote(_o5672)
                if _o5675 and _o5662["Include_Dorm_Bowls"].State then
                  local _o5676 = _o5672:GetPivot().Position
                  local _o5677 = RHLibrary:GetClickStandPosition(_o5675, _o5676)
                  if _o5677 and not _o5667 then
                    _o5673 = true
                    break
                  end
                  _o5660[_o5674] = os.clock() + 60
                  local _o5678
                  if _o5677 then
                    Maid.RewardTeleport = "Candy"
                    _o5678 = Utility:GetHumanoidRootPart().CFrame
                    RHLibrary:StandUp()
                    Utility:GetHumanoidRootPart().CFrame = CFrame.lookAt(_o5677, _o5676 * Vector3.new(1, 0, 1) + Vector3.new(0, _o5677.Y, 0))
                    task.wait(RHLibrary:Between(0.59999999999999998, 1.2))
                  end
                  _o5675:FireServer(_o5676)
                  task.wait(RHLibrary:Between(0.80000000000000004, 1.6000000000000001))
                  if _o5678 then
                    if _o5662["Return_After_Collect"].State and RHLibrary:IsAlive() then
                      Utility:GetHumanoidRootPart().CFrame = _o5678
                    end
                    Utility:KillMaidInstance("RewardTeleport")
                  end
                elseif not _o5675 and _o5667 and not _o5668 then
                  _o5668, _o5669 = _o5672, _o5674
                end
              end
              _o5673 = true
            until true
            if not _o5673 then
              break
            end
          end
          if _o5670 then
            Utility:KillMaidInstance("CandyIdle")
          else
            Maid.CandyIdle = true
          end
          if not _o5668 then
            task.wait(RHLibrary:Between(_o5662["Candy_Interval"]:GetRange()))
            _o5661 = true
            break
          end
          _o5660[_o5669] = os.clock() + 60
          Maid.RewardTeleport = "Candy"
          local _o5679 = Utility:GetHumanoidRootPart()
          local _o5680, _o5681, _o5682, _o5683 = _o5679.CFrame, _o5668:GetPivot().Position, os.clock() + 8, os.clock() + RHLibrary:Between(0.80000000000000004, 1.5)
          RHLibrary:SetTouchTeleports(false)
          Maid.CandyTouchRestore = function()
            RHLibrary:SetTouchTeleports(true)
          end
          pcall(function()
            Utility:GetPlayer():RequestStreamAroundAsync(_o5681, 5)
          end)
          _o5679.CFrame = CFrame.new(_o5681 + Vector3.new(0, 3, 0))
          while NonomyLibrary:ReturnFeatures()["Enable_Collect_Candy"].State and _o5679.Parent and os.clock() < _o5682 and (_o5666[_o5669] or 0) <= os.time() do
            local _o5684 = _o5668:FindFirstChildWhichIsA("ProximityPrompt", true)
            if _o5684 then
              _o5679.CFrame = CFrame.new(RHLibrary:GetPromptPosition(_o5684) + Vector3.new(0, 1, 0))
              _o5679.AssemblyLinearVelocity = Vector3.zero
              if os.clock() >= _o5683 then
                pcall(fireproximityprompt, _o5684)
                _o5683 = os.clock() + RHLibrary:Between(1.5, 2.5)
              end
            end
            task.wait()
          end
          if (_o5666[_o5669] or 0) <= os.time() then
            _o5660[_o5669] = os.clock() + 600
          end
          if _o5662["Return_After_Collect"].State and _o5679.Parent then
            _o5679.CFrame = _o5680
          end
          Utility:KillMaidInstance("CandyTouchRestore")
          Utility:KillMaidInstance("RewardTeleport")
          task.wait(RHLibrary:Between(_o5662["Candy_Interval"]:GetRange()))
          _o5661 = true
        until true
        if not _o5661 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5658]:CheckBox({Name = "Return After Collect", Default = true, Callback = function(_o5685)
  end}, "WriteHere")
  Sections[_o5658]:CheckBox({Name = "Include Dorm Bowls", Default = true, Callback = function(_o5686)
  end}, "WriteHere")
  Sections[_o5658]:RangeSlider({Name = "Candy Interval", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 15, DefaultMin = 1.5, DefaultMax = 3.5, Callback = function(_o5687, _o5688)
  end}, "WriteHere")
  Sections[_o5658]:Divider()
  Sections[_o5658]:Toggle({Name = "Enable Candy Server Hop", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o5689)
    if not _o5689 then
      Utility:KillMaidInstance("CandyServerHop")
      return
    end
    Maid.CandyServerHop = task.spawn(function()
      local _o5690
      while NonomyLibrary:ReturnFeatures()["Enable_Candy_Server_Hop"].State do
        local _o5691 = false
        repeat
          local _o5692 = NonomyLibrary:ReturnFeatures()
          if not _o5692["Candy_Hop_Places"] then
            task.wait(1)
            _o5691 = true
            break
          end
          local _o5693, _o5694 = _o5692["Enable_Collect_Candy"].State, not _o5692["Enable_Collect_Candy"].State or Maid.CandyIdle
          for _o5695, _o5696 in pairs(RHLibrary.FestivalIdleKeys) do
            if _o5692[_o5695] and _o5692[_o5695].State then
              _o5693 = true
              _o5694 = _o5694 and Maid[_o5696]
            end
          end
          local _o5697 = {}
          for _o5698, _o5699 in pairs(_o5692["Candy_Hop_Places"]:GetOptions()) do
            if _o5699 then
              table.insert(_o5697, _o5698)
            end
          end
          if not _o5693 or not _o5694 or Maid.RewardTeleport or #_o5697 == 0 then
            _o5690 = nil
            task.wait(1)
            _o5691 = true
            break
          end
          _o5690 = _o5690 or os.clock()
          if os.clock() - _o5690 < 5 then
            task.wait(1)
            _o5691 = true
            break
          end
          if _o5692["Candy_Save_Features"].State then
            Utility:AutoLoadTeleportOnce()
          end
          Utility:Notify(false, "Hopping servers: candy and festival finished", 3)
          RHLibrary:HopToPlace(RHLibrary:GetPlaceId(_o5697[math.random(1, #_o5697)]), game.JobId)
          _o5690 = nil
          task.wait(10)
          _o5691 = true
        until true
        if not _o5691 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5658]:CheckBox({Name = "Save Features", PremiumFeature = true, Default = true, Callback = function(_o5700)
  end}, "Candy_Save_Features")
  Sections[_o5658]:Dropdown({Name = "Candy Hop Places", PremiumFeature = true, Search = true, Multi = true, Required = true, Options = RHLibrary:GetPlaceNames(), Default = table.clone(RHLibrary.CandyPlaces), Callback = function(_o5701)
  end}, "WriteHere")
  Sections[_o5658]:SubLabel({Text = "Waits until candy and your festival games are finished."})
end
_o5561["Games/Royale High/Features/Auto Collect Chests.lua"] = function(...)
  local _o5702 = "Auto Collect Chests"
  Sections[_o5702]:Toggle({Name = "Enable Collect Chests", KeybindEnabled = true, Default = false, Callback = function(_o5703)
    if not _o5703 then
      Utility:KillMaidInstance("AutoCollectChests")
      Utility:KillMaidInstance("ChestTween")
      Utility:KillMaidInstance("ChestNoclip")
      Utility:KillMaidInstance("ChestHold")
      Utility:KillMaidInstance("ChestTouchRestore")
      if Maid.RewardTeleport == "Chests" then
        Utility:KillMaidInstance("RewardTeleport")
        RHLibrary:SetFlying(false)
      end
      return
    end
    Maid.AutoCollectChests = task.spawn(function()
      local _o5704 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Collect_Chests"].State do
        local _o5705 = false
        repeat
          local _o5706, _o5707 = NonomyLibrary:ReturnFeatures(), RHLibrary:GetBusySchoolFlag()
          local _o5708, _o5709 = _o5707 and _o5706[_o5707].State or _o5706["Enable_Auto_Homework"].State and RHLibrary:IsHomeworkOpen(), _o5706["Enable_Diamond_Collection"].State and not Maid.DiamondFarmIdle
          if _o5708 or _o5709 or Maid.RewardTeleport or not RHLibrary:CanRoam() then
            task.wait(1)
            _o5705 = true
            break
          end
          local _o5710 = Utility:GetHumanoidRootPart()
          local _o5711 = RHLibrary:GetOpenableChests(_o5710.Position, math.huge, _o5704)[1]
          if not _o5711 then
            task.wait(RHLibrary:Between(_o5706["Chest_Interval"]:GetRange()))
            _o5705 = true
            break
          end
          Maid.RewardTeleport = "Chests"
          local _o5712, _o5713, _o5714 = _o5710.CFrame, _o5711.Data.CFrame * CFrame.new(0, 3, -4), false
          if _o5706["Disable_Touch_Teleports"].State then
            RHLibrary:SetTouchTeleports(false)
            Maid.ChestTouchRestore = function()
              RHLibrary:SetTouchTeleports(true)
            end
          end
          RHLibrary:StandUp()
          RHLibrary:SetFlying(true)
          if _o5706["Chest_Travel_Method"]:IsSelected("Smooth") then
            local _o5715 = RHLibrary:GotoPosition(_o5713.Position, _o5706["Chest_Travel_Speed"]:GetValue())
            if _o5715 then
              Maid.ChestTween = _o5715
              Maid.ChestNoclip = Services.RunService.Stepped:Connect(function()
                RHLibrary:Noclip()
              end)
              _o5715:Play()
              while _o5715.PlaybackState == Enum.PlaybackState.Playing and NonomyLibrary:ReturnFeatures()["Enable_Collect_Chests"].State do
                task.wait()
              end
              Utility:KillMaidInstance("ChestTween")
              Utility:KillMaidInstance("ChestNoclip")
            end
          end
          Maid.ChestHold = Services.RunService.Heartbeat:Connect(function()
            if (_o5710.Position - _o5713.Position).Magnitude > 20 or not RHLibrary:CanRoam() then
              Utility:KillMaidInstance("ChestHold")
              return
            end
            _o5710.CFrame = _o5713
            _o5710.AssemblyLinearVelocity = Vector3.zero
          end)
          task.wait(RHLibrary:Between(0.80000000000000004, 1.6000000000000001))
          for _o5716 = 1, 4 do
            _o5714 = RHLibrary:OpenTreasureChest(_o5711.Name, _o5711.Data)
            if _o5714 or not _o5710.Parent or not NonomyLibrary:ReturnFeatures()["Enable_Collect_Chests"].State then
              break
            end
            task.wait(RHLibrary:Between(0.80000000000000004, 1.3999999999999999))
          end
          Utility:KillMaidInstance("ChestHold")
          if _o5714 then
            _o5711.Data.Opened = true
            if typeof(_o5714) == "table" and _o5714.DisplayText then
              _o5711.Data.DisplayText = _o5714.DisplayText
            end
            if _o5706["Chest_Notifications"].State then
              Utility:Notify("Chests", "Opened: " .. tostring(_o5711.Data.DisplayText), 4)
            end
          else
            _o5704[_o5711.Name] = true
          end
          RHLibrary:SetFlying(false)
          if _o5706["Return_After_Collect_Chest"].State and _o5710.Parent then
            _o5710.CFrame = _o5712
          end
          Utility:KillMaidInstance("ChestTouchRestore")
          Utility:KillMaidInstance("RewardTeleport")
          task.wait(RHLibrary:Between(_o5706["Chest_Interval"]:GetRange()))
          _o5705 = true
        until true
        if not _o5705 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5702]:CheckBox({Name = "Return After Collect", Default = true, Callback = function(_o5717)
  end}, "Return_After_Collect_Chest")
  Sections[_o5702]:CheckBox({Name = "Disable Touch Teleports", Default = true, Callback = function(_o5718)
  end}, "WriteHere")
  Sections[_o5702]:CheckBox({Name = "Chest Notifications", Default = true, Callback = function(_o5719)
  end}, "WriteHere")
  Sections[_o5702]:Slider({Name = "Chest Travel Speed", DisplayMethod = "Round", Minimum = 20, Maximum = 150, Default = 45, Callback = function(_o5720)
  end}, "WriteHere")
  Sections[_o5702]:RangeSlider({Name = "Chest Interval", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 10, DefaultMin = 1.5, DefaultMax = 3.5, Callback = function(_o5721, _o5722)
  end}, "WriteHere")
  Sections[_o5702]:Dropdown({Name = "Chest Travel Method", Search = false, Multi = false, Required = true, Options = {"Teleport", "Smooth"}, Default = 2, Callback = function(_o5723)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Auto Stack Farm.lua"] = function(...)
  local _o5724 = "Auto Stack Farm"
  Sections[_o5724]:Toggle({Name = "Enable Auto Stack", KeybindEnabled = true, Default = false, Callback = function(_o5725)
    if not _o5725 then
      Utility:KillMaidInstance("AutoStack")
      return
    end
    Maid.AutoStack = task.spawn(function()
      local _o5726, _o5727, _o5728, _o5729, _o5730, _o5731, _o5732, _o5733, _o5734, _o5735, _o5736, _o5737, _o5738, _o5739, _o5740, _o5741, _o5742, _o5743 = 0, nil, nil, 0, 0.29999999999999999, nil, 0, 0, nil, 0, 0, 0, 1, false, false, 0.34999999999999998, nil, 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Stack"].State do
        local _o5744 = false
        repeat
          local _o5745, _o5746 = NonomyLibrary:ReturnFeatures(), RHLibrary:GetStackerGame()
          if not _o5746 then
            task.wait(1)
            _o5744 = true
            break
          end
          local _o5747, _o5748 = _o5746.GameOver, not _o5745["Wait_For_Cash_Out"].State or RHLibrary:IsStackerCashoutReady(_o5746)
          local _o5749 = _o5746.Visible and _o5746.Grid.Visible and not _o5747.Visible and not _o5746.Start.Visible
          if not _o5749 then
            _o5728, _o5731 = nil, nil
            if not _o5746.Visible then
              local _o5750 = _o5746.Parent:FindFirstChild("InsideLocker")
              if _o5748 and _o5750 and _o5750.Visible then
                _o5750.Visible = false
                _o5746.Visible = true
              elseif _o5748 and os.clock() >= _o5732 then
                local _o5751, _o5752 = RHLibrary:GetLockerClickRemote(Utility:GetHumanoidRootPart().Position)
                if _o5751 then
                  local _o5753 = RHLibrary:GetClickStandPosition(_o5751, _o5752)
                  if _o5753 then
                    RHLibrary:StandUp()
                    Utility:GetHumanoidRootPart().CFrame = CFrame.lookAt(_o5753, _o5752 * Vector3.new(1, 0, 1) + Vector3.new(0, _o5753.Y, 0))
                    task.wait(RHLibrary:Between(0.59999999999999998, 1.2))
                  end
                  _o5751:FireServer(_o5752)
                end
                _o5732 = os.clock() + RHLibrary:Between(10, 16)
              end
            elseif os.clock() >= _o5733 then
              if _o5747.Visible and _o5745["Auto_Cash_Out"].State and _o5747.CashOutButton.Visible then
                Utility:Notify("Auto Stack", "Cashing out at score " .. _o5747.Score.Text .. ".", 5)
                RHLibrary:ClickGameButton(_o5747.CashOutButton.BG.MoveDown.TextButton)
              elseif _o5747.Visible and _o5748 then
                RHLibrary:ClickGameButton(_o5747.StartButton)
              elseif _o5746.Start.Visible and _o5748 then
                RHLibrary:ClickGameButton(_o5746.Start.InvisibleStartButton, "MouseButton1Down")
              end
              _o5733 = os.clock() + RHLibrary:Between(2, 3.5)
            end
            task.wait(0.5)
            _o5744 = true
            break
          end
          local _o5754, _o5755, _o5756, _o5757, _o5758 = RHLibrary:ReadStackerState(_o5746)
          if _o5728 and os.clock() - _o5729 > 8 and os.clock() - _o5726 > 8 then
            RHLibrary:ClickGameButton(_o5747.StartButton)
            _o5728, _o5729 = nil, os.clock()
          end
          if _o5754 then
            local _o5759 = _o5754 * 100 + _o5755
            local _o5760 = _o5759 ~= _o5728
            if _o5754 ~= _o5742 then
              _o5742, _o5743 = _o5754, 0
            elseif _o5760 then
              _o5743 = _o5743 + 1
            end
            if _o5760 then
              local _o5761 = os.clock()
              if _o5728 and math.floor(_o5728 / 100) == _o5754 then
                _o5730 = _o5730 * 0.69999999999999996 + (_o5761 - _o5729) * 0.29999999999999999
              end
              _o5728, _o5729, _o5731 = _o5759, _o5761, nil
            end
            local _o5762, _o5763 = tonumber(_o5746.ResultsFrame.Score.Text) or 0, _o5745["Humanize_Timing"].State
            if _o5762 < _o5735 then
              _o5736 = 0
            end
            if _o5734 ~= _o5762 * 100 + _o5754 then
              local _o5764 = math.random()
              _o5734 = _o5762 * 100 + _o5754
              _o5737, _o5739 = 0, false
              _o5738 = _o5763 and (_o5764 < 0.29999999999999999 and 1 or _o5764 < 0.59999999999999998 and 2 or _o5764 < 0.81999999999999995 and 3 or _o5764 < 0.94999999999999996 and 4 or 5) or 1
              _o5740 = _o5745["Imperfect_Drops"].State and _o5736 < 2 and _o5756 > 1 and _o5762 >= 3 and _o5762 < 35 and math.random() < 0.080000000000000002
              _o5741 = _o5763 and 0.34999999999999998 + math.random() * 0.25 or 0.25
            end
            _o5735 = _o5762
            local _o5765, _o5766, _o5767 = RHLibrary:GetStackerOverlap(_o5755, _o5756, _o5757, _o5758), _o5762 >= _o5745["Target_Score"]:GetValue(), false
            if _o5766 then
              _o5767 = _o5765 == RHLibrary:GetStackerMinimumOverlap(_o5756, _o5757, _o5758)
            elseif _o5740 then
              _o5767 = _o5765 == _o5756 - 1
            else
              _o5767 = _o5765 == _o5756
            end
            if _o5767 and (_o5760 or not _o5739) then
              _o5737 = _o5737 + 1
            end
            _o5739 = _o5767
            local _o5768 = _o5754 ~= _o5727 or os.clock() - _o5726 > 1.5
            if _o5767 and _o5768 and _o5743 > 0 and (_o5766 or _o5737 >= _o5738) and os.clock() - _o5726 > _o5741 then
              _o5731 = _o5731 or _o5729 + (_o5763 and math.random() * _o5730 * 0.40000000000000002 or 0)
              if os.clock() >= _o5731 and RHLibrary:ClickStacker(_o5746) then
                _o5726, _o5727, _o5731 = os.clock(), _o5754, nil
                if _o5740 and not _o5766 then
                  _o5736 = _o5736 + 1
                end
              end
            end
          end
          Services.RunService.Heartbeat:Wait()
          _o5744 = true
        until true
        if not _o5744 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5724]:CheckBox({Name = "Auto Cash Out", Default = true, Callback = function(_o5769)
  end}, "WriteHere")
  Sections[_o5724]:CheckBox({Name = "Wait For Cash Out", Default = true, Callback = function(_o5770)
  end}, "WriteHere")
  Sections[_o5724]:CheckBox({Name = "Humanize Timing", Default = true, Callback = function(_o5771)
  end}, "WriteHere")
  Sections[_o5724]:CheckBox({Name = "Imperfect Drops", Default = true, Callback = function(_o5772)
  end}, "WriteHere")
  Sections[_o5724]:Slider({Name = "Target Score", Default = 45, Minimum = 5, Maximum = 300, DisplayMethod = "Round", Callback = function(_o5773)
  end}, "WriteHere")
  Sections[_o5724]:Divider()
  Sections[_o5724]:Toggle({Name = "Enable Cash Out Notification", KeybindEnabled = true, Default = false, Callback = function(_o5774)
    if not _o5774 then
      Utility:KillMaidInstance("StackCashOutNotification")
      return
    end
    Maid.StackCashOutNotification = task.spawn(function()
      local _o5775 = true
      while NonomyLibrary:ReturnFeatures()["Enable_Cash_Out_Notification"].State do
        local _o5776 = RHLibrary:GetStackerGame()
        local _o5777 = _o5776 and RHLibrary:IsStackerCashoutReady(_o5776)
        if _o5777 and not _o5775 then
          Utility:Notify("Auto Stack", "Tidy Textbooks cash out is ready!", 6)
        end
        _o5775 = _o5777
        task.wait(5)
      end
    end)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Auto Win Rainy Days.lua"] = function(...)
  local _o5778 = "Auto Win Rainy Days"
  Sections[_o5778]:Toggle({Name = "Enable Auto Win Rainy Days", KeybindEnabled = true, Default = false, Callback = function(_o5779)
    if not _o5779 then
      Utility:KillMaidInstance("AutoWinRainyDays")
      Utility:KillMaidInstance("RainyDaysTween")
      Utility:KillMaidInstance("RainyDaysNoclip")
      RHLibrary:SetFlying(false)
      return
    end
    Maid.AutoWinRainyDays = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Win_Rainy_Days"].State do
        local _o5780 = false
        repeat
          local _o5781, _o5782, _o5783 = NonomyLibrary:ReturnFeatures(), Utility:GetHumanoid(), Utility:GetHumanoidRootPart()
          if _o5782.Sit then
            task.wait()
            _o5780 = true
            break
          end
          task.wait(RHLibrary:Between(_o5781["Chair_Reaction_Delay"]:GetRange()))
          local _o5784 = RHLibrary:GetClosestChair(_o5783.Position)
          if not _o5784 then
            task.wait()
            _o5780 = true
            break
          end
          if _o5781["Chair_Travel_Method"]:IsSelected("Legit") then
            local _o5785 = os.clock()
            _o5782:MoveTo(_o5784.Position)
            while not _o5782.Sit and os.clock() - _o5785 < 5 and (_o5784.Position - _o5783.Position).Magnitude > 3 do
              if _o5781["Jump_Near_Chair"].State and (_o5784.Position - _o5783.Position).Magnitude < 10 and _o5782:GetState() ~= Enum.HumanoidStateType.Jumping then
                _o5782:ChangeState(Enum.HumanoidStateType.Jumping)
              end
              task.wait()
            end
          elseif _o5781["Chair_Travel_Method"]:IsSelected("Teleport") then
            _o5783.CFrame = CFrame.new(_o5784.Position + Vector3.new(0, 3, 0))
          else
            local _o5786 = RHLibrary:GotoPosition(_o5784.Position + Vector3.new(0, 3, 0), _o5781["Chair_Travel_Speed"]:GetValue())
            if _o5786 then
              Maid.RainyDaysTween = _o5786
              Maid.RainyDaysNoclip = Services.RunService.Stepped:Connect(function()
                RHLibrary:Noclip()
              end)
              RHLibrary:SetFlying(true)
              _o5786:Play()
              while _o5786.PlaybackState == Enum.PlaybackState.Playing do
                task.wait()
              end
              Utility:KillMaidInstance("RainyDaysTween")
              Utility:KillMaidInstance("RainyDaysNoclip")
              RHLibrary:SetFlying(false)
            end
          end
          if _o5781["Instant_Sit"].State and not _o5781["Chair_Travel_Method"]:IsSelected("Legit") then
            task.wait(0.050000000000000003)
            pcall(function()
              _o5784:Sit(_o5782)
            end)
          end
          task.wait(0.10000000000000001)
          _o5780 = true
        until true
        if not _o5780 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5778]:CheckBox({Name = "Jump Near Chair", Default = true, Callback = function(_o5787)
  end}, "WriteHere")
  Sections[_o5778]:CheckBox({Name = "Instant Sit", Default = true, Callback = function(_o5788)
  end}, "WriteHere")
  Sections[_o5778]:RangeSlider({Name = "Chair Reaction Delay", DisplayMethod = "Hundredths", Minimum = 0.14999999999999999, Maximum = 2, DefaultMin = 0.29999999999999999, DefaultMax = 0.69999999999999996, Callback = function(_o5789, _o5790)
  end}, "WriteHere")
  Sections[_o5778]:Slider({Name = "Chair Travel Speed", DisplayMethod = "Round", Minimum = 1, Maximum = 60, Default = 24, Callback = function(_o5791)
  end}, "WriteHere")
  Sections[_o5778]:Dropdown({Name = "Chair Travel Method", Search = false, Multi = false, Required = true, Options = {"Legit", "Smooth", "Teleport"}, Default = 1, Callback = function(_o5792)
  end}, "WriteHere")
  Sections[_o5778]:Divider()
  Sections[_o5778]:Toggle({Name = "Enable Avoid Players", KeybindEnabled = true, Default = false, Callback = function(_o5793)
    if not _o5793 then
      Utility:KillMaidInstance("AvoidPlayers")
      return
    end
    Maid.AvoidPlayers = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Avoid_Players"].State do
        local _o5794, _o5795 = NonomyLibrary:ReturnFeatures()["Avoid_Radius"]:GetValue(), Utility:GetHumanoidRootPart()
        for _o5796, _o5797 in pairs(Utility:GetAllCharactersHumanoidRootParts(false)) do
          local _o5798 = _o5795.Position - _o5797.Position
          if _o5798.Magnitude < _o5794 and _o5798.Magnitude > 0 then
            _o5795.CFrame = CFrame.new(_o5795.Position + _o5798.Unit * 5)
          end
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o5778]:Slider({Name = "Avoid Radius", DisplayMethod = "Round", Minimum = 5, Maximum = 50, Default = 10, Callback = function(_o5799)
  end}, "WriteHere")
  Sections[_o5778]:Divider()
  Sections[_o5778]:Toggle({Name = "Enable Auto Eliminate", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o5800)
    if not _o5800 then
      Utility:KillMaidInstance("AutoEliminate")
      return
    end
    Maid.AutoEliminate = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Eliminate"].State do
        local _o5801 = false
        repeat
          if not RHLibrary:CanMove() then
            task.wait(0.10000000000000001)
            _o5801 = true
            break
          end
          local _o5802, _o5803, _o5804 = Utility:GetPlayer(), Utility:GetHumanoidRootPart(), NonomyLibrary:ReturnFeatures()["Eliminate_Range"]:GetValue()
          for _o5805, _o5806 in pairs(Services.Players:GetPlayers()) do
            local _o5807 = _o5806 ~= _o5802 and _o5806.Character and _o5806.Character:FindFirstChildOfClass("Humanoid")
            local _o5808 = _o5807 and _o5806.Character:FindFirstChild("HumanoidRootPart")
            if _o5808 and not _o5807.Sit and (_o5803.Position - _o5808.Position).Magnitude < _o5804 then
              _o5803.CFrame = CFrame.new(_o5808.Position)
              break
            end
          end
          task.wait(0.20000000000000001)
          _o5801 = true
        until true
        if not _o5801 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5778]:Slider({Name = "Eliminate Range", DisplayMethod = "Round", PremiumFeature = true, Minimum = 10, Maximum = 300, Default = 100, Callback = function(_o5809)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Card Captcha.lua"] = function(...)
  local _o5810 = "Card Captcha"
  Sections[_o5810]:Toggle({Name = "Enable Card Captcha Solver", KeybindEnabled = true, Default = false, Callback = function(_o5811)
    if not _o5811 then
      Utility:KillMaidInstance("CardCaptchaSolver")
      return
    end
    Maid.CardCaptchaSolver = task.spawn(function()
      local _o5812, _o5813, _o5814 = nil, 0, nil
      while NonomyLibrary:ReturnFeatures()["Enable_Card_Captcha_Solver"].State do
        local _o5815 = false
        repeat
          local _o5816 = RHLibrary:GetCardCaptcha()
          if not _o5816 then
            _o5812 = nil
            task.wait(0.5)
            _o5815 = true
            break
          end
          local _o5817, _o5818 = _o5816.Top.Card.Image, _o5816.Bottom.buttonsimage.Image
          local _o5819 = _o5817 .. _o5818 .. _o5816.Top.AttemptsRemaining.Text
          if _o5819 == _o5812 and os.clock() - _o5813 < 8 then
            task.wait(0.5)
            _o5815 = true
            break
          end
          local _o5820, _o5821, _o5822, _o5823 = pcall(RHLibrary.SolveCardCaptcha, RHLibrary, _o5817, _o5818)
          local _o5824 = NonomyLibrary:ReturnFeatures()
          if not _o5820 or not _o5821 then
            if _o5814 ~= _o5819 then
              _o5814 = _o5819
              warn("[Nonomy Captcha] Couldn't read the captcha cards: " .. tostring(_o5820 and _o5822 or _o5821))
              if _o5824["Notify_Unsure_Matches"].State then
                Utility:Notify("Card Captcha", "Couldn't load the captcha cards, retrying.", 8)
              end
            end
            task.wait(1)
            _o5815 = true
            break
          end
          _o5812 = _o5819
          if _o5822 > _o5824["Max_Match_Distance"]:GetValue() or _o5823 < _o5822 * 2 then
            local _o5825 = tonumber(_o5816.Top.AttemptsRemaining.Text:match("(%d+) attempts remaining"))
            if not _o5825 or _o5825 < 2 then
              _o5813 = math.huge
              if _o5824["Notify_Unsure_Matches"].State then
                Utility:Notify("Card Captcha", "No confident match found, pick this card manually.", 8)
              end
              _o5815 = true
              break
            end
            if _o5824["Notify_Unsure_Matches"].State then
              Utility:Notify("Card Captcha", "No confident match found, guessing the closest card.", 8)
            end
            task.wait(4 + math.random() * 2)
          end
          task.wait(RHLibrary:Between(_o5824["Captcha_Solve_Delay"]:GetRange()))
          if RHLibrary:GetCardCaptcha() ~= _o5816 or _o5816.Top.Card.Image ~= _o5817 then
            _o5812 = nil
            _o5815 = true
            break
          end
          local _o5826, _o5827 = pcall(function()
            Services.ReplicatedStorage.CaptchaRemote.CaptchaAttempt:FireServer(_o5821)
          end)
          if not _o5826 then
            warn("[Nonomy Captcha] Couldn't send the answer: " .. tostring(_o5827))
          end
          _o5813 = os.clock()
          _o5815 = true
        until true
        if not _o5815 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5810]:CheckBox({Name = "Notify Unsure Matches", Default = true, Callback = function(_o5828)
  end}, "WriteHere")
  Sections[_o5810]:RangeSlider({Name = "Captcha Solve Delay", DisplayMethod = "Tenths", Minimum = 1, Maximum = 12, DefaultMin = 2, DefaultMax = 4.5, Callback = function(_o5829, _o5830)
  end}, "WriteHere")
  Sections[_o5810]:Slider({Name = "Max Match Distance", DisplayMethod = "Round", Minimum = 10, Maximum = 100, Default = 40, Callback = function(_o5831)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Class Schedule.lua"] = function(...)
  local _o5832 = "Class Schedule"
  Sections[_o5832]:Toggle({Name = "Enable Auto Join Classes", KeybindEnabled = true, Default = false, Callback = function(_o5833)
    if not _o5833 then
      Utility:KillMaidInstance("AutoJoinClasses")
      Utility:KillMaidInstance("AutoJoinClassesRestore")
      return
    end
    Maid.AutoJoinClasses = task.spawn(function()
      local _o5834 = Services.ReplicatedStorage:WaitForChild("RH4ScheduleRemote", 5)
      if not _o5834 then
        return
      end
      Maid.AutoJoinClassesRestore = function()
        _o5834.SetJoinPref:FireServer("Off")
      end
      _o5834:WaitForChild("GoClicked"):FireServer()
      _o5834:WaitForChild("SetJoinPref"):FireServer("On")
    end)
  end}, "WriteHere")
  Sections[_o5832]:Toggle({Name = "Enable Close Popups", KeybindEnabled = true, Default = false, Callback = function(_o5835)
    if not _o5835 then
      Utility:KillMaidInstance("ClosePopups")
      Utility:KillMaidInstance("ClosePopupsReportCard")
      Utility:KillMaidInstance("ClosePopupsDressUp")
      Utility:KillMaidInstance("ClosePopupsLocker")
      Utility:KillMaidInstance("ClosePopupsLoginRewards")
      Utility:KillMaidInstance("ClosePopupsCaptchaReward")
      return
    end
    local function _o5836()
      return NonomyLibrary:ReturnFeatures()["Enable_Close_Popups"].State
    end
    local function _o5837()
      local _o5838 = Utility:GetUserInterface():FindFirstChild("RH4Classes")
      if not _o5836() or not _o5838 then
        return
      end
      for _o5839, _o5840 in pairs(_o5838:GetChildren()) do
        if _o5840:IsA("GuiObject") and _o5840.Visible and _o5840:FindFirstChild("reportcardheadertext") then
          _o5840.Visible = false
          _o5838.DisplayOrder = 5
        end
      end
    end
    local function _o5841()
      local _o5842, _o5843 = Utility:GetUserInterface():FindFirstChild("CharacterCreation"), Utility:GetUserInterface():FindFirstChild("HUD")
      if _o5836() and _o5842 and _o5842.Enabled then
        _o5842.Enabled = false
        if _o5843 and _o5843:FindFirstChild("CharacterCustomizationCamera") then
          _o5843.CharacterCustomizationCamera:Fire(false)
        end
      end
    end
    local function _o5844()
      local _o5845 = Utility:GetUserInterface():FindFirstChild("Locker")
      local _o5846, _o5847 = _o5845 and _o5845:FindFirstChild("LockerCombination"), Services.ReplicatedStorage:FindFirstChild("RH4LockerNetwork")
      if _o5836() and _o5846 and _o5846.Visible and _o5847 then
        _o5846.Visible = false
        _o5847.SubmitCombination:FireServer(nil, "Close")
      end
    end
    local function _o5848()
      local _o5849 = Utility:GetUserInterface():FindFirstChild("CardCaptchaGame")
      local _o5850 = _o5849 and _o5849:FindFirstChild("Reward")
      if _o5836() and _o5850 and _o5850.Visible then
        _o5850.Visible = false
      end
    end
    local _o5851, _o5852 = Services.ReplicatedStorage:FindFirstChild("ClassResults"), Services.ReplicatedStorage:FindFirstChild("CaptchaRemote")
    local _o5853, _o5854 = _o5852 and _o5852:FindFirstChild("CaptchaAttempt"), Services.ReplicatedStorage:FindFirstChild("RH4ScheduleRemote")
    local _o5855, _o5856 = _o5854 and _o5854:FindFirstChild("DressupPrompt"), Services.ReplicatedStorage:FindFirstChild("RH4LockerNetwork")
    _o5837()
    _o5841()
    _o5844()
    _o5848()
    if _o5853 then
      Maid.ClosePopupsCaptchaReward = _o5853.OnClientEvent:Connect(function(_o5857)
        if _o5857 then
          task.delay(1.5 + math.random() * 0.5, _o5848)
        end
      end)
    end
    if _o5851 then
      Maid.ClosePopupsReportCard = _o5851.OnClientEvent:Connect(function()
        task.delay(1 + math.random() * 0.5, _o5837)
      end)
    end
    if _o5855 then
      Maid.ClosePopupsDressUp = _o5855.OnClientEvent:Connect(function(_o5858)
        if _o5858 then
          task.delay(1 + math.random() * 0.5, _o5841)
        end
      end)
    end
    if _o5856 then
      Maid.ClosePopupsLocker = _o5856.PromptCombination.OnClientEvent:Connect(function(_o5859)
        if _o5859 then
          task.delay(3 + math.random() * 0.5, _o5844)
        end
      end)
    end
    Maid.ClosePopups = task.spawn(function()
      local _o5860 = Utility:GetUserInterface():WaitForChild("PlayerLoginEvents")
      local _o5861, _o5862 = _o5860:WaitForChild("DailyRewardsMain"), _o5860:WaitForChild("PlayerLoginEventsClient"):WaitForChild("PageManager"):WaitForChild("RunModuleFunction")
      local _o5863 = _o5861:WaitForChild("BottomButtonsFrame"):WaitForChild("Claim")
      local function _o5864()
        if not _o5836() or not _o5861.Visible then
          return
        end
        if _o5863.Visible then
          RHLibrary:ClickGameButton(_o5863, "Activated")
          task.wait(1.5 + math.random())
        end
        if _o5861.Visible then
          _o5862:Invoke("ClosePage", "DailyRewardsMain")
        end
      end
      Maid.ClosePopupsLoginRewards = _o5861:GetPropertyChangedSignal("Visible"):Connect(function()
        if _o5861.Visible then
          task.delay(1 + math.random() * 0.5, _o5864)
        end
      end)
      _o5864()
    end)
  end}, "WriteHere")
  Sections[_o5832]:Divider()
  Sections[_o5832]:Toggle({Name = "Enable Auto Grab Book", KeybindEnabled = true, Default = false, Callback = function(_o5865)
    if not _o5865 then
      Utility:KillMaidInstance("AutoGrabBook")
      Utility:KillMaidInstance("AutoGrabBookCombination")
      return
    end
    Maid.AutoGrabBook = task.spawn(function()
      local _o5866, _o5867 = Services.ReplicatedStorage:WaitForChild("RH4LockerNetwork"), nil
      Maid.AutoGrabBookCombination = _o5866.PromptCombination.OnClientEvent:Connect(function(_o5868, _o5869)
        local _o5870 = NonomyLibrary:ReturnFeatures()["Locker_Code"]:GetInput()
        if not _o5868 or _o5869 ~= "Unlock" or _o5870 == "" then
          return
        end
        task.wait(RHLibrary:Between(1, 2.2000000000000002))
        if RHLibrary:IsLockerCombinationOpen() then
          _o5866.SubmitCombination:FireServer(_o5870, _o5869)
        end
      end)
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Grab_Book"].State do
        local _o5871 = RHLibrary:GetNextClass()
        if not _o5871 then
          _o5867 = nil
        elseif _o5871 ~= _o5867 and not Maid.RewardTeleport and RHLibrary:CanRoam() then
          local _o5872, _o5873, _o5874 = RHLibrary:GetLockerClickRemote(Utility:GetHumanoidRootPart().Position)
          if _o5872 and _o5874 <= 300 then
            local _o5875 = RHLibrary:GetClickStandPosition(_o5872, _o5873)
            if _o5875 then
              RHLibrary:StandUp()
              Utility:GetHumanoidRootPart().CFrame = CFrame.lookAt(_o5875, _o5873 * Vector3.new(1, 0, 1) + Vector3.new(0, _o5875.Y, 0))
              task.wait(RHLibrary:Between(0.59999999999999998, 1.2))
            end
            _o5872:FireServer(_o5873)
            _o5867 = _o5871
          end
        end
        task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Book_Check_Interval"]:GetRange()))
      end
    end)
  end}, "WriteHere")
  Sections[_o5832]:RangeSlider({Name = "Book Check Interval", DisplayMethod = "Tenths", Minimum = 1, Maximum = 15, DefaultMin = 2, DefaultMax = 5, Callback = function(_o5876, _o5877)
  end}, "WriteHere")
  Sections[_o5832]:Input({Name = "Locker Code", Default = "", PlaceholderText = "1234", AcceptedCharacters = "Numeric", ClearOnFocus = false, Callback = function(_o5878)
  end}, "WriteHere")
  Sections[_o5832]:Divider()
  Sections[_o5832]:Toggle({Name = "Enable Auto Homework", KeybindEnabled = true, Default = false, Callback = function(_o5879)
    if not _o5879 then
      Utility:KillMaidInstance("AutoHomework")
      return
    end
    Maid.AutoHomework = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Homework"].State do
        local _o5880 = false
        repeat
          local _o5881, _o5882 = Utility:GetCharacter(), Utility:GetHumanoid()
          local _o5883 = _o5881:FindFirstChildWhichIsA("Tool")
          if not _o5883 or not _o5883:GetAttribute("HomeworkId") then
            for _o5884, _o5885 in pairs(Utility:GetUserBackpack():GetChildren()) do
              if _o5885:GetAttribute("HomeworkId") and not _o5885:GetAttribute("Done") then
                _o5882:EquipTool(_o5885)
                task.wait(0.5)
                break
              end
            end
          end
          local _o5886 = Utility:GetUserInterface():FindFirstChild("RH4Homework")
          local _o5887 = RHLibrary:GetScriptEnvironment(_o5886, "RH4HomeworkLocalScript")
          if not _o5887 then
            task.wait(1)
            _o5880 = true
            break
          end
          if _o5886.DoHomeworkButton.Visible then
            task.wait(RHLibrary:Between(1, 2.5))
            RHLibrary:CallAsGameScript(_o5887.OpenGuiButton)
            task.wait(RHLibrary:Between(0.80000000000000004, 1.5))
          end
          while _o5886.WithQuest.Visible and NonomyLibrary:ReturnFeatures()["Enable_Auto_Homework"].State do
            local _o5888 = RHLibrary:GetHomeworkDirection(_o5887.press)
            if not _o5888 then
              break
            end
            RHLibrary:CallAsGameScript(_o5887.press, _o5888)
            task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Homework_Press_Delay"]:GetRange()))
          end
          task.wait(1)
          _o5880 = true
        until true
        if not _o5880 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5832]:RangeSlider({Name = "Homework Press Delay", DisplayMethod = "Hundredths", Minimum = 0.14999999999999999, Maximum = 1.5, DefaultMin = 0.29999999999999999, DefaultMax = 0.59999999999999998, Callback = function(_o5889, _o5890)
  end}, "WriteHere")
  Sections[_o5832]:Divider()
  Sections[_o5832]:Toggle({Name = "Enable Morning Chores", KeybindEnabled = true, Default = false, Callback = function(_o5891)
    if not _o5891 then
      Utility:KillMaidInstance("MorningChores")
      Utility:KillMaidInstance("MorningChoresQuests")
      Utility:KillMaidInstance("MorningChoresTouchRestore")
      if Maid.RewardTeleport == "Chores" then
        Utility:KillMaidInstance("RewardTeleport")
      end
      return
    end
    Maid.MorningChores = task.spawn(function()
      local _o5892, _o5893, _o5894 = {}, {}, {}
      Maid.MorningChoresQuests = Services.ReplicatedStorage:WaitForChild("DailyQuestsNetwork"):WaitForChild("CompleteQuest").OnClientEvent:Connect(function(_o5895)
        if type(_o5895) == "table" and _o5895.CompletedQuest then
          _o5892[_o5895.CompletedQuest] = true
        end
      end)
      local function _o5896()
        return NonomyLibrary:ReturnFeatures()["Enable_Morning_Chores"].State
      end
      local function _o5897(_o5898, _o5899, _o5900)
        local _o5901 = os.clock() + _o5899
        while _o5896() and not _o5892[_o5898] and os.clock() < _o5901 and RHLibrary:IsAlive() do
          if _o5900 then
            _o5900()
          end
          task.wait(RHLibrary:Between(0.55000000000000004, 0.94999999999999996))
        end
        return _o5892[_o5898]
      end
      local function _o5902(_o5903)
        local _o5904, _o5905, _o5906 = Utility:GetCharacter(), Utility:GetUserBackpack(), {}
        for _o5907, _o5908 in ipairs({_o5904, _o5905}) do
          for _o5909, _o5910 in pairs(_o5908:GetChildren()) do
            _o5906[_o5910] = true
          end
        end
        _o5903()
        local _o5911 = os.clock() + 3
        while os.clock() < _o5911 do
          for _o5912, _o5913 in ipairs({_o5904, _o5905}) do
            for _o5914, _o5915 in pairs(_o5913:GetChildren()) do
              if _o5915:IsA("Tool") and not _o5906[_o5915] then
                return _o5915
              end
            end
          end
          task.wait(0.20000000000000001)
        end
        return nil
      end
      local function _o5916(_o5917, _o5918, _o5919, _o5920)
        if not _o5917 then
          return false
        end
        Utility:GetHumanoid():EquipTool(_o5917)
        task.wait(0.40000000000000002)
        return _o5897(_o5918, _o5919, function()
          if _o5917.Parent == Utility:GetCharacter() then
            if _o5920 then
              _o5920(_o5917)
            else
              _o5917:Activate()
            end
          end
        end)
      end
      local function _o5921(_o5922)
        local _o5923 = _o5922 and RHLibrary:GetFakeClickRemote(_o5922)
        if _o5923 then
          Utility:GetHumanoidRootPart().CFrame = CFrame.new(_o5922.Position + Vector3.new(0, 3, 0))
          task.wait(RHLibrary:Between(0.5, 1.1000000000000001))
          _o5923:FireServer()
        end
      end
      local function _o5924(_o5925, _o5926)
        local _o5927 = RHLibrary:GetMorningPrompt(_o5925, _o5926)
        if _o5927 then
          RHLibrary:TriggerPrompt(_o5927)
        end
        return _o5927 ~= nil
      end
      local function _o5928(_o5929, _o5930, _o5931, _o5932)
        local _o5933 = RHLibrary:GetLaundryPrompt(_o5929, _o5932, true) or RHLibrary:GetLaundryPrompt(_o5929, "Open", true)
        if _o5933 then
          RHLibrary:TriggerPrompt(_o5933)
          local _o5934 = RHLibrary:GetLaundryPrompt(_o5929, _o5932, true)
          if _o5934 then
            RHLibrary:TriggerPrompt(_o5934)
          end
          return
        end
        local _o5935 = RHLibrary:GetLaundryPrompt(_o5929, _o5930)
        if not _o5935 then
          return
        end
        local _o5936 = Utility:GetCharacter():FindFirstChild("Laundry Basket") or Utility:GetUserBackpack():FindFirstChild("Laundry Basket")
        if not _o5936 then
          _o5936 = _o5902(function()
            _o5924("Use", "Laundry Basket")
          end)
        end
        if _o5936 then
          Utility:GetHumanoid():EquipTool(_o5936)
          task.wait(0.40000000000000002)
        end
        RHLibrary:TriggerPrompt(_o5935)
        for _o5937, _o5938 in ipairs({"Close", _o5931}) do
          local _o5939 = RHLibrary:GetLaundryPrompt(_o5929, _o5938, true)
          if _o5939 then
            RHLibrary:TriggerPrompt(_o5939)
          end
        end
      end
      local _o5953 = {{Quest = "Wash Clothes", Retry = 4, Run = function()
        _o5928("WashingMachine", "Throw in Dirty Clothes", "Turn On!", "Take out Wet Clothes")
      end}, {Quest = "Dry Clothes", Retry = 4, Ready = function()
          return _o5892["Wash Clothes"]
        end, Run = function()
            _o5928("Dryer", "Throw in Wet Clothes", "Turn On", "Get Clean Clothes")
          end}, {Quest = "Mm Donut in the Morning!", Run = function()
              local _o5940 = _o5902(function()
                _o5924("Take Mystery Donut")
              end)
              _o5916(_o5940, "Mm Donut in the Morning!", 30)
            end}, {Quest = "Brush Teeth", Run = function()
                local _o5941 = _o5902(function()
                  _o5921(RHLibrary:GetMorningToolGiver("Toothbrush"))
                end)
                _o5916(_o5941, "Brush Teeth", 40, function()
                end)
              end}, {Quest = "Yummy Tea", Run = function()
                  local _o5942 = _o5902(function()
                    _o5924("Pick Flavor & Brew")
                  end)
                  _o5916(_o5942, "Yummy Tea", 60, function(_o5943)
                    local _o5944, _o5945 = _o5943:FindFirstChild("Stage"), Services.ReplicatedStorage:FindFirstChild("TeaRemote")
                    if _o5944 and _o5945 and _o5944.Value == 1 then
                      _o5945:FireServer(_o5943, _o5944.Value, "Matcha Mint")
                    elseif _o5944 and _o5945 and (_o5944.Value == 2 or _o5944.Value == 3) then
                      _o5945:FireServer(_o5943, _o5944.Value, true)
                    elseif _o5943.Name ~= "Tea Set" then
                      _o5943:Activate()
                    end
                  end)
                end}, {Quest = "Tending to Royal Duties...", Run = function()
                        local _o5946 = RHLibrary:GetToiletSeat()
                        if not _o5946 then
                          return
                        end
                        Utility:GetHumanoidRootPart().CFrame = _o5946.CFrame + Vector3.new(0, 3, 0)
                        task.wait(0.29999999999999999)
                        _o5946:Sit(Utility:GetHumanoid())
                        _o5897("Tending to Royal Duties...", 25)
                        RHLibrary:StandUp()
                      end}, {Quest = "Make Coffee", Run = function()
                          local _o5947 = RHLibrary:GetMorningBathroom()
                          local _o5948 = _o5947 and _o5947:FindFirstChild("HotDrinkGiver", true)
                          local _o5949 = _o5948 and _o5948:FindFirstChildWhichIsA("ProximityPrompt", true)
                          if _o5949 then
                            RHLibrary:TriggerPrompt(_o5949)
                            _o5897("Make Coffee", 8)
                          end
                        end}, {Quest = "Scrubbing Body Squeaky Clean", Run = function()
                              local _o5950, _o5951 = _o5902(function()
                                _o5921(RHLibrary:GetMorningToolGiver("Loofa"))
                              end), RHLibrary:GetShowerPosition()
                              if not _o5950 or not _o5951 then
                                return
                              end
                              Utility:GetHumanoidRootPart().CFrame = CFrame.new(_o5951 + Vector3.new(0, 2, 0))
                              _o5916(_o5950, "Scrubbing Body Squeaky Clean", 40)
                              _o5897("Enjoying Hot Shower", 20)
                            end}, {Quest = "Enjoying Hot Shower", Run = function()
                                local _o5952 = RHLibrary:GetShowerPosition()
                                if _o5952 then
                                  Utility:GetHumanoidRootPart().CFrame = CFrame.new(_o5952 + Vector3.new(0, 2, 0))
                                  _o5897("Enjoying Hot Shower", 25)
                                end
                              end}}
      while _o5896() do
        local _o5954 = false
        repeat
          local _o5955, _o5956, _o5957 = NonomyLibrary:ReturnFeatures(), Services.Lighting:GetAttribute("ActualTime"), RHLibrary:GetBusySchoolFlag()
          local _o5958, _o5959 = _o5957 and _o5955[_o5957].State or _o5955["Enable_Auto_Homework"].State and RHLibrary:IsHomeworkOpen(), _o5955["Enable_Diamond_Collection"].State and not Maid.DiamondFarmIdle
          if _o5956 and _o5956 < 7 then
            table.clear(_o5892)
            table.clear(_o5893)
            table.clear(_o5894)
          end
          if not _o5956 or _o5956 < 7 or _o5956 >= 8 or _o5958 or _o5959 or Maid.RewardTeleport and Maid.RewardTeleport ~= "Chores" or not RHLibrary:IsAlive() then
            task.wait(1)
            _o5954 = true
            break
          end
          local _o5960
          for _o5961, _o5962 in ipairs(_o5953) do
            if not _o5892[_o5962.Quest] and (_o5893[_o5962.Quest] or 0) <= os.clock() and (_o5962.Retry or (_o5894[_o5962.Quest] or 0) < 2) and (not _o5962.Ready or _o5962.Ready()) then
              _o5960 = _o5962
              break
            end
          end
          if not _o5960 then
            task.wait(1)
            _o5954 = true
            break
          end
          Maid.RewardTeleport = "Chores"
          RHLibrary:SetTouchTeleports(false)
          Maid.MorningChoresTouchRestore = function()
            RHLibrary:SetTouchTeleports(true)
          end
          RHLibrary:StandUp()
          pcall(function()
            Utility:GetPlayer():RequestStreamAroundAsync(RHLibrary:GetMorningBathroomPosition(), 5)
          end)
          _o5894[_o5960.Quest] = (_o5894[_o5960.Quest] or 0) + 1
          _o5893[_o5960.Quest] = os.clock() + (_o5960.Retry or 20)
          pcall(_o5960.Run)
          if RHLibrary:IsAlive() then
            Utility:GetHumanoid():UnequipTools()
          end
          Utility:KillMaidInstance("MorningChoresTouchRestore")
          Utility:KillMaidInstance("RewardTeleport")
          task.wait(RHLibrary:Between(1, 2.5))
          _o5954 = true
        until true
        if not _o5954 then
          break
        end
      end
    end)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Daily Rewards.lua"] = function(...)
  local _o5963 = "Daily Rewards"
  Sections[_o5963]:Toggle({Name = "Enable Auto Fountain", KeybindEnabled = true, Default = false, Callback = function(_o5964)
    if not _o5964 then
      Utility:KillMaidInstance("AutoFountain")
      Utility:KillMaidInstance("FountainCooldown")
      Utility:KillMaidInstance("FountainOutcome")
      if Maid.RewardTeleport == "Fountain" then
        Utility:KillMaidInstance("RewardTeleport")
      end
      return
    end
    Maid.AutoFountain = task.spawn(function()
      local _o5965, _o5966, _o5967 = Services.ReplicatedStorage:WaitForChild("Fountain"), 0, nil
      Maid.FountainOutcome = _o5965:WaitForChild("Ending").OnClientEvent:Connect(function(_o5968, _o5969, _o5970)
        _o5967 = tostring(_o5969) .. " " .. tostring(_o5970)
      end)
      Maid.FountainCooldown = _o5965:WaitForChild("ComeBackLater").OnClientEvent:Connect(function(_o5971, _o5972)
        _o5966 = os.clock() + math.max(tonumber(_o5972) or 600, 30)
      end)
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Fountain"].State do
        local _o5973 = false
        repeat
          local _o5974, _o5975 = NonomyLibrary:ReturnFeatures(), RHLibrary:GetBusySchoolFlag()
          local _o5976, _o5977, _o5978, _o5979 = _o5975 and _o5974[_o5975].State or _o5974["Enable_Auto_Homework"].State and RHLibrary:IsHomeworkOpen(), _o5974["Enable_Diamond_Collection"].State and not Maid.DiamondFarmIdle, Services.Workspace:FindFirstChild("Fountain"), Utility:GetUserInterface():FindFirstChild("FountainGuiV4")
          if os.clock() < _o5966 or _o5976 or _o5977 or Maid.RewardTeleport or not _o5978 or not _o5979 or not RHLibrary:CanRoam() then
            task.wait(1)
            _o5973 = true
            break
          end
          Maid.RewardTeleport = "Fountain"
          _o5966 = os.clock() + 60
          _o5967 = nil
          local _o5980 = Utility:GetHumanoidRootPart()
          local _o5981, _o5982, _o5983, _o5984, _o5985, _o5986, _o5987, _o5988, _o5989, _o5990 = _o5980.CFrame, nil, nil, os.clock() + 180, os.clock() + 1, 0, nil, os.clock(), false, false
          pcall(function()
            Utility:GetPlayer():RequestStreamAroundAsync(_o5978:GetPivot().Position, 5)
          end)
          while NonomyLibrary:ReturnFeatures()["Enable_Auto_Fountain"].State and _o5980.Parent and not _o5990 and os.clock() < _o5984 and not RHLibrary:IsClassStarting() and not RHLibrary:IsInClass() do
            local _o5991 = _o5978:FindFirstChildWhichIsA("ProximityPrompt", true)
            if _o5991 then
              _o5980.CFrame = CFrame.new(RHLibrary:GetPromptPosition(_o5991) + Vector3.new(0, 2, 4))
              _o5980.AssemblyLinearVelocity = Vector3.zero
            else
              _o5980.CFrame = _o5978:GetPivot() + Vector3.new(0, 5, 10)
            end
            if not _o5982 and _o5979.StorySelection.Visible then
              if _o5974["Fountain_Choice"]:IsSelected("Halo Chance") then
                _o5982, _o5983 = RHLibrary:GetFountainHaloChoice(_o5979.Intro.StoryWriter.Text)
              end
              _o5982 = _o5982 or math.random(1, 4)
              _o5983 = _o5983 or _o5979.Intro.StoryWriter.Text
            end
            local _o5992, _o5993 = RHLibrary:GetFountainStep(_o5979, _o5982 or 1)
            _o5989 = _o5989 or _o5992 ~= nil
            if _o5992 == "Results" then
              _o5987 = _o5987 or os.clock()
              if os.clock() - _o5987 > 3.5 and os.clock() >= _o5986 then
                RHLibrary:ClickGameButton(_o5993)
                _o5986 = os.clock() + RHLibrary:Between(1, 1.8)
              end
            elseif _o5987 then
              _o5990 = true
            elseif _o5992 == "ComeBackLater" then
              RHLibrary:ClickGameButton(_o5993)
              _o5990 = true
            elseif _o5992 and os.clock() >= _o5986 then
              RHLibrary:ClickGameButton(_o5993)
              _o5986 = os.clock() + RHLibrary:Between(0.80000000000000004, 1.5)
            elseif not _o5992 and _o5991 and os.clock() >= _o5985 then
              pcall(fireproximityprompt, _o5991)
              _o5985 = os.clock() + RHLibrary:Between(2, 3)
            end
            if not _o5989 and os.clock() - _o5988 > 8 then
              _o5966 = os.clock() + 600
              _o5990 = true
            end
            task.wait()
          end
          if _o5980.Parent and not RHLibrary:IsInClass() then
            _o5980.CFrame = _o5981
          end
          if _o5967 and _o5982 then
            Utility:Notify("Fountain", string.format("%s, option %s: %s", _o5983, string.char(64 + _o5982), _o5967), 8)
          end
          Utility:KillMaidInstance("RewardTeleport")
          task.wait(1)
          _o5973 = true
        until true
        if not _o5973 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5963]:Dropdown({Name = "Fountain Choice", Search = false, Multi = false, Required = true, Options = {"Halo Chance", "Random"}, Default = 1, Callback = function(_o5994)
  end}, "WriteHere")
  Sections[_o5963]:Divider()
  Sections[_o5963]:Toggle({Name = "Enable Auto Spin Wheel", KeybindEnabled = true, Default = false, Callback = function(_o5995)
    if not _o5995 then
      Utility:KillMaidInstance("AutoSpinWheel")
      if Maid.RewardTeleport == "Wheel" then
        Utility:KillMaidInstance("RewardTeleport")
      end
      return
    end
    Maid.AutoSpinWheel = task.spawn(function()
      local _o5996 = 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Spin_Wheel"].State do
        local _o5997 = false
        repeat
          local _o5998, _o5999 = NonomyLibrary:ReturnFeatures(), RHLibrary:GetBusySchoolFlag()
          local _o6000, _o6001, _o6002, _o6003 = _o5999 and _o5998[_o5999].State or _o5998["Enable_Auto_Homework"].State and RHLibrary:IsHomeworkOpen(), _o5998["Enable_Diamond_Collection"].State and not Maid.DiamondFarmIdle, Services.ReplicatedStorage:FindFirstChild("TownWheel"), Services.Workspace:FindFirstChild("wheel")
          local _o6004, _o6005 = _o6003 and _o6003:FindFirstChildWhichIsA("ProximityPrompt", true), Utility:GetUserInterface():FindFirstChild("WheelScreenGui")
          if os.clock() < _o5996 or _o6000 or _o6001 or Maid.RewardTeleport or not _o6002 or not _o6004 or not _o6005 or not RHLibrary:CanRoam() then
            task.wait(1)
            _o5997 = true
            break
          end
          Maid.RewardTeleport = "Wheel"
          _o5996 = os.clock() + 60
          local _o6006 = Utility:GetHumanoidRootPart()
          local _o6007, _o6008, _o6009, _o6010 = _o6006.CFrame, CFrame.new(RHLibrary:GetPromptPosition(_o6004) + Vector3.new(0, 1, 0)), os.clock() + 8, os.clock() + 1
          _o6005.True.Visible = false
          _o6005.False.Visible = false
          _o6005.Results.Visible = false
          while NonomyLibrary:ReturnFeatures()["Enable_Auto_Spin_Wheel"].State and _o6006.Parent and os.clock() < _o6009 and not _o6005.True.Visible and not _o6005.False.Visible do
            _o6006.CFrame = _o6008
            _o6006.AssemblyLinearVelocity = Vector3.zero
            if os.clock() >= _o6010 then
              pcall(fireproximityprompt, _o6004)
              _o6010 = os.clock() + RHLibrary:Between(1.5, 2.5)
            end
            task.wait()
          end
          if _o6005.True.Visible then
            local _o6011, _o6012 = os.clock() + 15, _o5998["Wheel_Choice"]:GetSelected()
            _o6002.Spin:FireServer(_o6012 == "Choice 1" and "Wave1" or _o6012 == "Choice 2" and "Wave2" or "Wave" .. math.random(1, 2))
            while _o6006.Parent and os.clock() < _o6011 and not _o6005.Results.Visible do
              _o6006.CFrame = _o6008
              _o6006.AssemblyLinearVelocity = Vector3.zero
              task.wait()
            end
            _o5996 = os.clock() + 1800
          elseif _o6005.False.Visible then
            _o5996 = os.clock() + 1800
          end
          _o6005.True.Visible = false
          _o6005.False.Visible = false
          _o6005.Results.Visible = false
          if _o6006.Parent then
            _o6006.CFrame = _o6007
          end
          Utility:KillMaidInstance("RewardTeleport")
          task.wait(1)
          _o5997 = true
        until true
        if not _o5997 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o5963]:Dropdown({Name = "Wheel Choice", Search = false, Multi = false, Required = true, Options = {"Random", "Choice 1", "Choice 2"}, Default = 1, Callback = function(_o6013)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Diamond Farm.lua"] = function(...)
  local _o6014 = "Diamond Farm"
  Sections[_o6014]:Toggle({Name = "Enable Diamond Collection", KeybindEnabled = true, Default = false, Callback = function(_o6015)
    if not _o6015 then
      Utility:KillMaidInstance("AutoCollectDiamonds")
      Utility:KillMaidInstance("DiamondTween")
      Utility:KillMaidInstance("DiamondNoclip")
      Utility:KillMaidInstance("DiamondTouchRestore")
      Utility:KillMaidInstance("DiamondFarmIdle")
      return
    end
    Maid.AutoCollectDiamonds = task.spawn(function()
      local _o6016, _o6017 = setmetatable({}, {__mode = "k"}), nil
      while NonomyLibrary:ReturnFeatures()["Enable_Diamond_Collection"].State do
        local _o6018 = false
        repeat
          local _o6019, _o6020 = NonomyLibrary:ReturnFeatures(), RHLibrary:GetBusySchoolFlag()
          local _o6021, _o6022, _o6023 = _o6020 and _o6019[_o6020].State or _o6019["Enable_Auto_Homework"].State and RHLibrary:IsHomeworkOpen() or Maid.RewardTeleport, Utility:GetHumanoidRootPart(), nil
          if not _o6021 and RHLibrary:CanRoam() and not RHLibrary:IsFullBag() then
            _o6023 = RHLibrary:GetClosestDiamond(_o6022.Position, _o6016)
          end
          if not _o6023 then
            Utility:KillMaidInstance("DiamondTouchRestore")
            if _o6021 then
              Utility:KillMaidInstance("DiamondFarmIdle")
            else
              Maid.DiamondFarmIdle = true
            end
            if _o6017 and not _o6021 and _o6019["Return_After_Sweep"].State then
              _o6022.CFrame = _o6017
            end
            _o6017 = nil
            task.wait(0.25)
            _o6018 = true
            break
          end
          Utility:KillMaidInstance("DiamondFarmIdle")
          _o6017 = _o6017 or _o6022.CFrame
          RHLibrary:StandUp()
          if not Maid.DiamondTouchRestore then
            RHLibrary:SetTouchTeleports(false)
            RHLibrary:SetFlying(true)
            Maid.DiamondTouchRestore = function()
              RHLibrary:SetTouchTeleports(true)
              RHLibrary:SetFlying(false)
            end
          end
          if _o6019["Diamond_Collect_Method"]:IsSelected("Smooth") then
            local _o6024 = RHLibrary:GotoPosition(_o6023.Position, RHLibrary:Between(_o6019["Diamond_Collect_Speed"]:GetRange()))
            if _o6024 then
              Maid.DiamondTween = _o6024
              Maid.DiamondNoclip = Services.RunService.Stepped:Connect(function()
                RHLibrary:Noclip()
              end)
              _o6024:Play()
              while _o6024.PlaybackState == Enum.PlaybackState.Playing and _o6023.Parent do
                task.wait()
              end
              Utility:KillMaidInstance("DiamondTween")
              Utility:KillMaidInstance("DiamondNoclip")
            end
          end
          local _o6025, _o6026 = RHLibrary:GetDiamondCounter(), os.clock() + 1
          while _o6023.Parent and RHLibrary:GetDiamondCounter() == _o6025 and os.clock() < _o6026 do
            _o6022.CFrame = CFrame.new(_o6023.Position)
            task.wait()
          end
          if _o6023.Parent and RHLibrary:GetDiamondCounter() == _o6025 then
            _o6016[_o6023] = true
          end
          task.wait(RHLibrary:Between(_o6019["Diamond_Collect_Delay"]:GetRange()))
          _o6018 = true
        until true
        if not _o6018 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6014]:CheckBox({Name = "Return After Sweep", Default = false, Callback = function(_o6027)
  end}, "WriteHere")
  Sections[_o6014]:RangeSlider({Name = "Diamond Collect Speed", DisplayMethod = "Round", Minimum = 20, Maximum = 120, DefaultMin = 35, DefaultMax = 48, Callback = function(_o6028, _o6029)
  end}, "WriteHere")
  Sections[_o6014]:RangeSlider({Name = "Diamond Collect Delay", DisplayMethod = "Hundredths", Minimum = 0.20000000000000001, Maximum = 5, DefaultMin = 0.5, DefaultMax = 1.3, Callback = function(_o6030, _o6031)
  end}, "WriteHere")
  Sections[_o6014]:Dropdown({Name = "Diamond Collect Method", Search = false, Multi = false, Required = true, Options = {"Teleport", "Smooth"}, Default = 2, Callback = function(_o6032)
  end}, "WriteHere")
  Sections[_o6014]:Divider()
  Sections[_o6014]:Toggle({Name = "Enable Diamond Server Hop", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o6033)
    if not _o6033 then
      Utility:KillMaidInstance("DiamondServerHop")
      return
    end
    Maid.DiamondServerHop = task.spawn(function()
      local _o6034 = os.clock()
      while NonomyLibrary:ReturnFeatures()["Enable_Diamond_Server_Hop"].State do
        local _o6035 = false
        repeat
          local _o6036, _o6037 = NonomyLibrary:ReturnFeatures(), nil
          if not _o6036["Hop_Places"] then
            task.wait(1)
            _o6035 = true
            break
          end
          if _o6036["Enable_Diamond_Collection"].State then
            if _o6036["Hop_Conditions"]:IsSelected("Time Passed") and os.clock() - _o6034 >= _o6036["Hop_Time_Limit"]:GetValue() then
              _o6037 = "Time Passed"
            elseif _o6036["Hop_Conditions"]:IsSelected("No Diamonds") and #RHLibrary:FindDiamonds() == 0 then
              _o6037 = "No Diamonds"
            elseif _o6036["Hop_Conditions"]:IsSelected("Bag Full") and RHLibrary:IsFullBag() then
              _o6037 = "Bag Full"
            end
          end
          local _o6038 = RHLibrary:GetBusySchoolFlag()
          local _o6039, _o6040 = _o6038 and _o6036[_o6038].State or _o6036["Enable_Auto_Homework"].State and RHLibrary:IsHomeworkOpen(), {}
          for _o6041, _o6042 in pairs(_o6036["Hop_Places"]:GetOptions()) do
            if _o6042 then
              table.insert(_o6040, _o6041)
            end
          end
          if not _o6037 or _o6039 or not Maid.DiamondFarmIdle or #_o6040 == 0 then
            task.wait(1)
            _o6035 = true
            break
          end
          if _o6036["Diamond_Save_Features"].State then
            Utility:AutoLoadTeleportOnce()
          end
          Utility:Notify(false, "Hopping servers: " .. _o6037, 3)
          RHLibrary:HopToPlace(RHLibrary:GetPlaceId(_o6040[math.random(1, #_o6040)]), game.JobId)
          task.wait(10)
          _o6035 = true
        until true
        if not _o6035 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6014]:CheckBox({Name = "Save Features", PremiumFeature = true, Default = true, Callback = function(_o6043)
  end}, "Diamond_Save_Features")
  Sections[_o6014]:Slider({Name = "Hop Time Limit", DisplayMethod = "Round", PremiumFeature = true, Minimum = 60, Maximum = 3600, Default = 600, Callback = function(_o6044)
  end}, "WriteHere")
  Sections[_o6014]:Dropdown({Name = "Hop Conditions", PremiumFeature = true, Search = false, Multi = true, Required = true, Options = {"No Diamonds", "Time Passed", "Bag Full"}, Default = {"No Diamonds"}, Callback = function(_o6045)
  end}, "WriteHere")
  Sections[_o6014]:Dropdown({Name = "Hop Places", PremiumFeature = true, Search = true, Multi = true, Required = true, Options = RHLibrary.DiamondPlaces, Default = table.clone(RHLibrary.DiamondPlaces), Callback = function(_o6046)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Falling Leaves Festival.lua"] = function(...)
  local _o6047 = "Falling Leaves Festival"
  Sections[_o6047]:Toggle({Name = "Enable Auto Claim Tickets", KeybindEnabled = true, Default = false, Callback = function(_o6048)
    if not _o6048 then
      Utility:KillMaidInstance("AutoClaimTickets")
      Utility:KillMaidInstance("TicketsIdle")
      if Maid.RewardTeleport == "Tickets" then
        Utility:KillMaidInstance("RewardTeleport")
      end
      return
    end
    Maid.AutoClaimTickets = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Claim_Tickets"].State do
        local _o6049 = false
        repeat
          local _o6050 = RHLibrary:GetTicketPrompt()
          if not _o6050 then
            Maid.TicketsIdle = true
            task.wait(5)
            _o6049 = true
            break
          end
          Utility:KillMaidInstance("TicketsIdle")
          if Maid.RewardTeleport or not RHLibrary:IsAlive() then
            task.wait(5)
            _o6049 = true
            break
          end
          Maid.RewardTeleport = "Tickets"
          RHLibrary:TriggerPrompt(_o6050)
          Utility:KillMaidInstance("RewardTeleport")
          task.wait(5)
          _o6049 = true
        until true
        if not _o6049 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6047]:Divider()
  Sections[_o6047]:Toggle({Name = "Enable Auto Acorn Counting", KeybindEnabled = true, Default = false, Callback = function(_o6051)
    if not _o6051 then
      Utility:KillMaidInstance("AutoAcornCounting")
      Utility:KillMaidInstance("AcornCountingRound")
      Utility:KillMaidInstance("AcornCountingIdle")
      if Maid.RewardTeleport == "AcornCounting" then
        Utility:KillMaidInstance("RewardTeleport")
      end
      return
    end
    Maid.AutoAcornCounting = task.spawn(function()
      local _o6052, _o6053 = Services.ReplicatedStorage:WaitForChild("AcornCountingGameRemote"), nil
      Maid.AcornCountingRound = _o6052.OnClientEvent:Connect(function(_o6054, _o6055)
        if _o6054 == "Start" and type(_o6055) == "table" and _o6055.Total then
          _o6053 = os.clock() + _o6055.Total * 0.20000000000000001 + RHLibrary:Between(4, 7)
        end
      end)
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Acorn_Counting"].State do
        local _o6056 = false
        repeat
          if _o6053 then
            Utility:KillMaidInstance("AcornCountingIdle")
            if os.clock() >= _o6053 then
              local _o6057 = Utility:GetUserInterface():FindFirstChild("EveningfallGames")
              local _o6058 = _o6057 and _o6057:FindFirstChild("AcornCountingGame")
              local _o6059 = RHLibrary:GetScriptEnvironment(_o6058, "AcornCountingGameClient")
              _o6052:FireServer("Win")
              _o6053 = nil
              task.wait(1)
              if _o6059 and _o6059.Close then
                _o6058.MainFrame.GuessFrame.Visible = false
                RHLibrary:CallAsGameScript(_o6059.Close)
              end
            end
            task.wait(0.10000000000000001)
            _o6056 = true
            break
          end
          local _o6060 = RHLibrary:GetFestivalPrompt("AcornGameStand")
          if not _o6060 or RHLibrary:GetTickets() < RHLibrary:GetPromptTicketCost(_o6060) then
            Maid.AcornCountingIdle = true
            task.wait(1)
            _o6056 = true
            break
          end
          Utility:KillMaidInstance("AcornCountingIdle")
          if Maid.RewardTeleport or not RHLibrary:IsAlive() then
            task.wait(1)
            _o6056 = true
            break
          end
          Maid.RewardTeleport = "AcornCounting"
          RHLibrary:TriggerPrompt(_o6060)
          _o6052:FireServer("Start")
          Utility:KillMaidInstance("RewardTeleport")
          local _o6061 = os.clock() + 5
          repeat
            task.wait(0.10000000000000001)
          until _o6053 or os.clock() > _o6061
          _o6056 = true
        until true
        if not _o6056 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6047]:Divider()
  Sections[_o6047]:Toggle({Name = "Enable Auto Card Matching", KeybindEnabled = true, Default = false, Callback = function(_o6062)
    if not _o6062 then
      Utility:KillMaidInstance("AutoCardMatching")
      Utility:KillMaidInstance("CardMatchingRound")
      Utility:KillMaidInstance("CardMatchingIdle")
      if Maid.RewardTeleport == "CardMatching" then
        Utility:KillMaidInstance("RewardTeleport")
      end
      return
    end
    Maid.AutoCardMatching = task.spawn(function()
      local _o6063, _o6064 = Services.ReplicatedStorage:WaitForChild("EveningfallCardMatchingRemote"), nil
      Maid.CardMatchingRound = _o6063.OnClientEvent:Connect(function(_o6065)
        if _o6065 == "Show" or _o6065 == "Start" then
          _o6064 = _o6064 or os.clock() + RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Match_Delay"]:GetRange())
        end
      end)
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Card_Matching"].State do
        local _o6066 = false
        repeat
          local _o6067 = Utility:GetUserInterface():FindFirstChild("EveningfallGames")
          if _o6064 then
            Utility:KillMaidInstance("CardMatchingIdle")
            if os.clock() >= _o6064 then
              local _o6068 = RHLibrary:GetScriptEnvironment(_o6067 and _o6067:FindFirstChild("MatchingCardGame"), "CardMatchingGameLocalScript")
              if _o6068 and _o6068.GameEnd then
                RHLibrary:CallAsGameScript(_o6068.GameEnd)
              else
                _o6063:FireServer("Win")
              end
              _o6064 = nil
              task.wait(3)
              if _o6067 and _o6067:FindFirstChild("MatchingCardGameSuccess") then
                _o6067.MatchingCardGameSuccess.Visible = false
              end
            end
            task.wait(0.10000000000000001)
            _o6066 = true
            break
          end
          local _o6069 = RHLibrary:GetFestivalPrompt("MatchingCardGame")
          if not _o6069 or RHLibrary:GetTickets() < RHLibrary:GetPromptTicketCost(_o6069) then
            Maid.CardMatchingIdle = true
            task.wait(1)
            _o6066 = true
            break
          end
          Utility:KillMaidInstance("CardMatchingIdle")
          if Maid.RewardTeleport or not RHLibrary:IsAlive() then
            task.wait(1)
            _o6066 = true
            break
          end
          Maid.RewardTeleport = "CardMatching"
          RHLibrary:TriggerPrompt(_o6069)
          Utility:KillMaidInstance("RewardTeleport")
          local _o6070 = os.clock() + 5
          repeat
            task.wait(0.10000000000000001)
          until _o6064 or os.clock() > _o6070
          _o6066 = true
        until true
        if not _o6066 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6047]:RangeSlider({Name = "Match Delay", DisplayMethod = "Tenths", Minimum = 6, Maximum = 40, DefaultMin = 12, DefaultMax = 20, Callback = function(_o6071, _o6072)
  end}, "WriteHere")
  Sections[_o6047]:Divider()
  Sections[_o6047]:Toggle({Name = "Enable Auto Leaf Clean Up", KeybindEnabled = true, Default = false, Callback = function(_o6073)
    if not _o6073 then
      Utility:KillMaidInstance("AutoLeafCleanUp")
      Utility:KillMaidInstance("LeafCleanUpIdle")
      if Maid.RewardTeleport == "LeafCleanUp" then
        Utility:KillMaidInstance("RewardTeleport")
      end
      return
    end
    Maid.AutoLeafCleanUp = task.spawn(function()
      local _o6074 = Services.ReplicatedStorage:WaitForChild("StartGameEvent")
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Leaf_Clean_Up"].State do
        local _o6075 = false
        repeat
          local _o6076, _o6077 = RHLibrary:GetLeafVacuum(), RHLibrary:GetVacuumableLeaves()
          if Maid.RewardTeleport or not RHLibrary:IsAlive() then
            task.wait(1)
            _o6075 = true
            break
          end
          if _o6076 and #_o6077 > 0 then
            Utility:KillMaidInstance("LeafCleanUpIdle")
            Maid.RewardTeleport = "LeafCleanUp"
            if _o6076.Parent ~= Utility:GetCharacter() then
              Utility:GetHumanoid():EquipTool(_o6076)
            end
            local _o6078 = Utility:GetHumanoidRootPart()
            for _o6079, _o6080 in ipairs(_o6077) do
              if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Leaf_Clean_Up"].State or not _o6076.Parent or not _o6078.Parent then
                break
              end
              if _o6080.Parent then
                _o6078.CFrame = CFrame.new(_o6080.Position + Vector3.new(0, 3, 0))
                _o6078.AssemblyLinearVelocity = Vector3.zero
                _o6080:SetAttribute("Grabbed", true)
                _o6076.LeafGrabbed:FireServer(_o6080:GetAttribute("UniqueID"))
                _o6080:Destroy()
                task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Leaf_Delay"]:GetRange()))
              end
            end
            Utility:KillMaidInstance("RewardTeleport")
            _o6075 = true
            break
          end
          local _o6081 = RHLibrary:GetFestivalPrompt("LeafCleanUpStand")
          if not _o6081 or RHLibrary:GetTickets() < RHLibrary:GetPromptTicketCost(_o6081) then
            Maid.LeafCleanUpIdle = true
            task.wait(1)
            _o6075 = true
            break
          end
          Utility:KillMaidInstance("LeafCleanUpIdle")
          Maid.RewardTeleport = "LeafCleanUp"
          RHLibrary:TriggerPrompt(_o6081)
          _o6074:FireServer()
          Utility:KillMaidInstance("RewardTeleport")
          local _o6082 = os.clock() + 8
          repeat
            task.wait(0.20000000000000001)
          until RHLibrary:GetLeafVacuum() and #RHLibrary:GetVacuumableLeaves() > 0 or os.clock() > _o6082
          _o6075 = true
        until true
        if not _o6075 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6047]:RangeSlider({Name = "Leaf Delay", DisplayMethod = "Hundredths", Minimum = 0.14999999999999999, Maximum = 2, DefaultMin = 0.29999999999999999, DefaultMax = 0.59999999999999998, Callback = function(_o6083, _o6084)
  end}, "WriteHere")
  Sections[_o6047]:Divider()
  Sections[_o6047]:Toggle({Name = "Enable Auto Witches Flight", KeybindEnabled = true, Default = false, Callback = function(_o6085)
    if not _o6085 then
      Utility:KillMaidInstance("AutoWitchesFlight")
      Utility:KillMaidInstance("WitchesFlightIdle")
      return
    end
    Maid.AutoWitchesFlight = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Witches_Flight"].State do
        local _o6086 = false
        repeat
          local _o6087 = Services.Workspace:FindFirstChild("WitchesFlightCandy")
          local _o6088, _o6089, _o6090 = RHLibrary:GetScriptEnvironment(_o6087, "WitchFlightMinigameLocal"), false, {}
          if _o6088 and _o6088.CandyTouch then
            _o6089, _o6090 = RHLibrary:GetWitchesFlightCandies(_o6088)
          end
          if not _o6089 or not next(_o6090) or not RHLibrary:IsAlive() then
            Maid.WitchesFlightIdle = true
            task.wait(0.5)
            _o6086 = true
            break
          end
          Utility:KillMaidInstance("WitchesFlightIdle")
          local _o6091 = Utility:GetHumanoidRootPart()
          for _o6092 in pairs(_o6090) do
            if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Witches_Flight"].State then
              break
            end
            RHLibrary:CallAsGameScript(_o6088.CandyTouch, _o6092, _o6092:GetDescendants()[1], _o6091)
            task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Flight_Candy_Delay"]:GetRange()))
          end
          _o6086 = true
        until true
        if not _o6086 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6047]:RangeSlider({Name = "Flight Candy Delay", DisplayMethod = "Hundredths", Minimum = 0.20000000000000001, Maximum = 3, DefaultMin = 0.40000000000000002, DefaultMax = 0.90000000000000002, Callback = function(_o6093, _o6094)
  end}, "WriteHere")
  Sections[_o6047]:Divider()
  Sections[_o6047]:Toggle({Name = "Enable Auto Apple Picking", KeybindEnabled = true, Default = false, Callback = function(_o6095)
    if not _o6095 then
      Utility:KillMaidInstance("AutoApplePicking")
      Utility:KillMaidInstance("ApplePickingIdle")
      return
    end
    Maid.AutoApplePicking = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Apple_Picking"].State do
        local _o6096 = false
        repeat
          local _o6097, _o6098 = Utility:GetCharacter():FindFirstChild("Apple Basket") or Utility:GetUserBackpack():FindFirstChild("Apple Basket"), RHLibrary:GetPickableApples()
          if not _o6097 or #_o6098 == 0 or not RHLibrary:IsAlive() then
            Maid.ApplePickingIdle = true
            task.wait(0.5)
            _o6096 = true
            break
          end
          Utility:KillMaidInstance("ApplePickingIdle")
          if _o6097.Parent ~= Utility:GetCharacter() then
            Utility:GetHumanoid():EquipTool(_o6097)
          end
          local _o6099 = Utility:GetHumanoidRootPart()
          for _o6100, _o6101 in ipairs(_o6098) do
            if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Apple_Picking"].State or not _o6097.Parent then
              break
            end
            _o6099.CFrame = _o6101.CFrame
            _o6099.AssemblyLinearVelocity = Vector3.zero
            firetouchinterest(_o6099, _o6101, 0)
            firetouchinterest(_o6099, _o6101, 1)
            task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Apple_Delay"]:GetRange()))
          end
          _o6096 = true
        until true
        if not _o6096 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6047]:RangeSlider({Name = "Apple Delay", DisplayMethod = "Hundredths", Minimum = 0.29999999999999999, Maximum = 3, DefaultMin = 0.5, DefaultMax = 1.1000000000000001, Callback = function(_o6102, _o6103)
  end}, "WriteHere")
  Sections[_o6047]:Divider()
  Sections[_o6047]:Toggle({Name = "Enable Auto Pumpkin Harvest", KeybindEnabled = true, Default = false, Callback = function(_o6104)
    if not _o6104 then
      Utility:KillMaidInstance("AutoPumpkinHarvest")
      Utility:KillMaidInstance("PumpkinHarvestIdle")
      return
    end
    Maid.AutoPumpkinHarvest = task.spawn(function()
      local _o6105, _o6106 = {}, nil
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Pumpkin_Harvest"].State do
        local _o6107 = false
        repeat
          local _o6108 = RHLibrary:GetCurrentScheduleEvent()
          local _o6109 = _o6108 and _o6108.Event == "PumpkinHarvest" and _o6108.Time
          if _o6109 then
            _o6105[_o6109] = _o6105[_o6109] or os.clock()
          end
          if not _o6109 or _o6106 == _o6109 or os.clock() - _o6105[_o6109] > 150 or not RHLibrary:IsAlive() then
            Maid.PumpkinHarvestIdle = true
            task.wait(1)
            _o6107 = true
            break
          end
          Utility:KillMaidInstance("PumpkinHarvestIdle")
          local _o6110, _o6111 = Utility:GetHumanoidRootPart(), Utility:GetCharacter():FindFirstChild("Pumpkin") or Utility:GetUserBackpack():FindFirstChild("Pumpkin")
          if _o6111 then
            local _o6112 = RHLibrary:GetPumpkinScalePrompt()
            if _o6112 then
              RHLibrary:TriggerPrompt(_o6112)
              _o6106 = _o6109
            end
            task.wait(1)
            _o6107 = true
            break
          end
          local _o6113 = RHLibrary:GetBiggestPumpkin()
          local _o6114 = _o6113 and RHLibrary:GetFakeClickRemote(_o6113)
          if _o6114 then
            Utility:GetHumanoid():UnequipTools()
            _o6110.CFrame = CFrame.new(_o6113:GetPivot().Position + Vector3.new(0, 3, 2))
            _o6110.AssemblyLinearVelocity = Vector3.zero
            task.wait(0.29999999999999999)
            _o6114:FireServer(_o6113:GetPivot().Position)
          end
          task.wait(RHLibrary:Between(1, 2))
          _o6107 = true
        until true
        if not _o6107 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6047]:Divider()
  Sections[_o6047]:Toggle({Name = "Enable Auto Corn Maze", KeybindEnabled = true, Default = false, Callback = function(_o6115)
    if not _o6115 then
      Utility:KillMaidInstance("AutoCornMaze")
      Utility:KillMaidInstance("CornMazeIdle")
      return
    end
    Maid.AutoCornMaze = task.spawn(function()
      local _o6116
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Corn_Maze"].State do
        local _o6117 = false
        repeat
          local _o6118, _o6119 = RHLibrary:GetCurrentScheduleEvent(), RHLibrary:GetFestivalObject("CornMaze")
          local _o6120 = _o6119 and _o6119:FindFirstChild("WinPortal")
          local _o6121 = _o6120 and _o6120:FindFirstChildWhichIsA("ProximityPrompt", true)
          if not _o6118 or _o6118.Event ~= "CornMaze" or _o6116 == _o6118.Time or not _o6121 or not RHLibrary:IsAlive() or not RHLibrary:IsInsideCornMaze(Utility:GetHumanoidRootPart().Position) then
            Maid.CornMazeIdle = true
            task.wait(1)
            _o6117 = true
            break
          end
          Utility:KillMaidInstance("CornMazeIdle")
          task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Maze_Delay"]:GetRange()))
          RHLibrary:TriggerPrompt(_o6121)
          task.wait(2)
          if (Utility:GetHumanoidRootPart().Position - _o6120.Position).Magnitude > 50 then
            _o6116 = _o6118.Time
          end
          _o6117 = true
        until true
        if not _o6117 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6047]:RangeSlider({Name = "Maze Delay", DisplayMethod = "Round", Minimum = 10, Maximum = 180, DefaultMin = 35, DefaultMax = 70, Callback = function(_o6122, _o6123)
  end}, "WriteHere")
  Sections[_o6047]:Divider()
  Sections[_o6047]:Toggle({Name = "Enable Auto Costume Vote", KeybindEnabled = true, Default = false, Callback = function(_o6124)
    if not _o6124 then
      Utility:KillMaidInstance("AutoCostumeVote")
      return
    end
    local _o6125 = Services.ReplicatedStorage:FindFirstChild("CostumeContestVotingRemote")
    if not _o6125 then
      return
    end
    Maid.AutoCostumeVote = _o6125.OnClientEvent:Connect(function(_o6126)
      if typeof(_o6126) ~= "Instance" or not _o6126:IsA("Player") then
        return
      end
      task.wait(RHLibrary:Between(2, 5))
      local _o6127 = Utility:GetUserInterface():FindFirstChild("EveningfallGames")
      local _o6128 = _o6127 and _o6127:FindFirstChild("CostumeContest")
      if _o6128 then
        _o6128.Visible = false
      end
      _o6125:FireServer(_o6126)
    end)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Game Teleports.lua"] = function(...)
  local _o6129 = "Game Teleports"
  Sections[_o6129]:Button({Name = "Teleport To World", KeybindEnabled = true, PremiumFeature = true, Callback = function()
    local _o6130 = NonomyLibrary:ReturnFeatures()
    local _o6131 = _o6130["World_Destination"]:GetSelected()
    local _o6132 = typeof(_o6131) == "string" and RHLibrary:GetPlaceId(_o6131)
    if not _o6132 then
      Utility:Notify(false, "Please select a world first!", 3)
      return
    end
    if _o6130["Save_Features"].State then
      Utility:AutoLoadTeleportOnce()
    end
    Utility:Notify(false, "Teleporting to " .. _o6131 .. "...", 3)
    local _o6133, _o6134 = pcall(function()
      Services.TeleportService:Teleport(_o6132, Utility:GetPlayer())
    end)
    if not _o6133 then
      Utility:Notify(false, "Teleport failed: " .. tostring(_o6134), 5)
    end
  end}, "WriteHere")
  Sections[_o6129]:CheckBox({Name = "Save Features", PremiumFeature = true, Default = true, Callback = function(_o6135)
  end}, "WriteHere")
  Sections[_o6129]:Dropdown({Name = "World Destination", PremiumFeature = true, Search = true, Multi = false, Required = true, Options = RHLibrary:GetPlaceNames(), Default = 1, Callback = function(_o6136)
  end}, "WriteHere")
  Sections[_o6129]:Divider()
  Sections[_o6129]:Toggle({Name = "Enable Auto Join World", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o6137)
    if not _o6137 then
      Utility:KillMaidInstance("AutoJoinWorld")
      return
    end
    Maid.AutoJoinWorld = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Join_World"].State and game.PlaceId == RHLibrary:GetPlaceId("Royale Arrival") do
        local _o6138 = NonomyLibrary:ReturnFeatures()["Join_World"]:GetSelected()
        local _o6139 = typeof(_o6138) == "string" and RHLibrary:GetPlaceId(_o6138)
        if _o6139 and _o6139 ~= game.PlaceId then
          Utility:AutoLoadTeleportOnce()
          pcall(function()
            Services.TeleportService:Teleport(_o6139, Utility:GetPlayer())
          end)
        end
        task.wait(10)
      end
    end)
  end}, "WriteHere")
  Sections[_o6129]:Dropdown({Name = "Join World", PremiumFeature = true, Search = true, Multi = false, Required = true, Options = RHLibrary:GetPlaceNames(), Default = 1, Callback = function(_o6140)
  end}, "WriteHere")
  Sections[_o6129]:Divider()
  Sections[_o6129]:Toggle({Name = "Enable Time Cycle", KeybindEnabled = true, PremiumFeature = true, Default = false, Callback = function(_o6141)
    if not _o6141 then
      Utility:KillMaidInstance("TimeCycle")
      return
    end
    Maid.TimeCycle = task.spawn(function()
      local _o6142
      while NonomyLibrary:ReturnFeatures()["Enable_Time_Cycle"].State do
        local _o6143 = false
        repeat
          local _o6144 = NonomyLibrary:ReturnFeatures()
          local _o6145, _o6146 = _o6144["Time_Range"]:GetRange()
          local _o6147, _o6148, _o6149 = _o6145 / 3600, _o6146 / 3600, Services.Lighting:GetAttribute("ActualTime")
          if not _o6149 then
            task.wait(1)
            _o6143 = true
            break
          end
          local _o6150 = _o6149 > _o6148 and _o6149 < _o6147
          if _o6147 < _o6148 then
            _o6150 = _o6149 < _o6147 or _o6149 > _o6148
          end
          local _o6151 = RHLibrary:GetBusySchoolFlag()
          local _o6152, _o6153 = _o6151 and _o6144[_o6151].State or _o6144["Enable_Auto_Homework"].State and RHLibrary:IsHomeworkOpen(), _o6144["Enable_Diamond_Collection"].State and (not Maid.DiamondFarmIdle or not RHLibrary:IsFullBag() and #RHLibrary:FindDiamonds() > 0)
          if _o6150 and _o6153 then
            _o6142 = _o6142 or os.clock() + 120
          else
            _o6142 = nil
          end
          if _o6150 and (_o6152 or Maid.RewardTeleport or _o6142 and os.clock() < _o6142) then
            task.wait(1)
          elseif _o6150 then
            Utility:AutoLoadTeleportOnce()
            RHLibrary:HopToPlace(game.PlaceId, game.JobId)
            task.wait(10)
          else
            task.wait(5)
          end
          _o6143 = true
        until true
        if not _o6143 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6129]:RangeSlider({Name = "Time Range", DisplayMethod = "Time12Hour", PremiumFeature = true, Minimum = 1, Maximum = 86399, DefaultMin = 21600, DefaultMax = 64800, Callback = function(_o6154, _o6155)
  end}, "WriteHere")
  Sections[_o6129]:SubLabel({Text = "Automatically server hops if outside time range."})
  Sections[_o6129]:Divider()
  Sections[_o6129]:Toggle({Name = "Enable No AFK Teleport", KeybindEnabled = true, Default = false, Callback = function(_o6156)
    if not _o6156 then
      Utility:KillMaidInstance("NoAFKTeleport")
      return
    end
    local _o6157 = Utility:GetPlayerScripts():FindFirstChild("TeleportToAfkRealmWhenIdleClient")
    if not _o6157 then
      return
    end
    Maid.NoAFKTeleport = function()
      if _o6157.Parent then
        _o6157.Enabled = true
      end
    end
    _o6157.Enabled = false
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Gamepass Spoofer.lua"] = function(...)
  local _o6158 = "Gamepass Spoofer"
  Sections[_o6158]:Toggle({Name = "Enable Gamepass Spoofer", KeybindEnabled = true, Default = false, Callback = function(_o6159)
    if not _o6159 then
      Utility:KillMaidInstance("GamepassSpoofer")
      Utility:KillMaidInstance("GamepassRestore")
      Utility:KillMaidInstance("SpoofedFlySpeed")
      Utility:UnblockRemote("InvokeServer", "HasPass")
      Utility:UnblockRemote("FireServer", "SetFlySpeed")
      return
    end
    local _o6160, _o6161 = Utility:GetPlayer(), Utility:GetUserInterface():WaitForChild("FlySpeed", 5)
    local _o6162, _o6163 = _o6161 and _o6161.Frame.Visible, nil
    Utility:BlockRemote("InvokeServer", "HasPass", function(_o6164)
      return NonomyLibrary:ReturnFeatures()["Spoofed_Passes"]:IsSelected(_o6164)
    end, true)
    Utility:BlockRemote("FireServer", "SetFlySpeed", function()
      return NonomyLibrary:ReturnFeatures()["Spoofed_Passes"]:IsSelected("FlySpeed")
    end)
    Maid.GamepassRestore = function()
      local _o6165 = Utility:GetCharacterTimeout()
      local _o6166, _o6167 = _o6165 and _o6165:FindFirstChild("FlySpeed"), _o6160:FindFirstChild("FlyAllowed")
      if _o6161 then
        _o6161.Frame.Visible = _o6162
      end
      if _o6166 and _o6166 ~= Maid.SpoofedFlySpeed then
        _o6166.Value = 45
      end
      if _o6167 and _o6163 ~= nil then
        _o6167.Value = _o6163
      end
    end
    Maid.GamepassSpoofer = task.spawn(function()
      local _o6168 = {}
      while NonomyLibrary:ReturnFeatures()["Enable_Gamepass_Spoofer"].State do
        local _o6169, _o6170 = NonomyLibrary:ReturnFeatures()["Spoofed_Passes"], Utility:GetCharacterTimeout()
        local _o6171, _o6172 = _o6170 and _o6170:FindFirstChild("FlySpeed"), _o6160:FindFirstChild("FlyAllowed")
        for _o6173, _o6174 in ipairs(RHLibrary.GamePasses) do
          if _o6169:IsSelected(_o6174) and not _o6168[_o6174] then
            _o6168[_o6174] = true
            RHLibrary:AnnounceGamePass(_o6174)
          end
        end
        if _o6161 and _o6169:IsSelected("FlySpeed") then
          local _o6175 = RHLibrary:ReadFlySpeedSlider(_o6161)
          _o6161.Frame.Visible = true
          if _o6170 and not _o6171 then
            _o6171 = Instance.new("NumberValue")
            _o6171.Name = "FlySpeed"
            _o6171.Value = 45
            _o6171.Parent = _o6170
            Maid.SpoofedFlySpeed = _o6171
          end
          if _o6171 and _o6175 and _o6171.Value ~= _o6175 then
            _o6171.Value = _o6175
          end
        elseif Maid.SpoofedFlySpeed then
          Utility:KillMaidInstance("SpoofedFlySpeed")
        end
        if _o6169:IsSelected("FlyonEarth") and _o6172 and not _o6172.Value then
          if _o6163 == nil then
            _o6163 = _o6172.Value
          end
          _o6172.Value = true
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o6158]:Dropdown({Name = "Spoofed Passes", Search = true, Multi = true, Required = true, Options = RHLibrary.GamePasses, Default = RHLibrary.GamePasses, Callback = function(_o6176)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Item Spawner.lua"] = function(...)
  local _o6177 = "Item Spawner"
  Sections[_o6177]:Toggle({Name = "Enable Item Spawner", KeybindEnabled = true, Default = false, Callback = function(_o6178)
    local _o6179 = game:GetService("ReplicatedStorage"):WaitForChild("Inventory", 10)
    local function _o6180()
      for _o6181, _o6182 in ipairs(getconnections(_o6179.OnGiveAsset.OnClientEvent)) do
        if _o6182.Function then
          RHLibrary:CallAsGameScript(_o6182.Function)
        end
      end
    end
    if not _o6178 then
      Utility:KillMaidInstance("ItemSpawner")
      Utility:KillMaidInstance("ItemSpawnerWorn")
      Utility:HookNamecall("RHItemSpawner", nil)
      _o6180()
      return
    end
    local _o6183, _o6184, _o6185, _o6186, _o6187, _o6188, _o6189 = {}, {}, {}, {}, {}, {}, 0
    for _o6190, _o6191 in ipairs(_o6179.GetInventoryCategoryItems.InvokeServer(_o6179.GetInventoryCategoryItems, "Show All") or {}) do
      _o6185[_o6191.AssetId] = true
    end
    Maid.ItemSpawnerWorn = function()
      for _o6192, _o6193 in pairs(_o6188) do
        _o6193:Destroy()
      end
      for _o6194, _o6195 in pairs(_o6187) do
        _o6195:Destroy()
      end
      table.clear(_o6188)
      table.clear(_o6187)
    end
    local function _o6196(_o6197)
      return type(_o6197) == "string" and _o6184[_o6197] and not _o6185[_o6197] and os.clock() > _o6189
    end
    local _o6198, _o6199, _o6200 = game:GetService("ReplicatedStorage").Network.Events.Player, {}, nil
    Utility:HookNamecall("RHItemSpawner", function(_o6201, _o6202, ...)
      if _o6202 == "FireServer" then
        if _o6201 == _o6198.Accessory.Unequip and _o6186[(...)] then
          _o6186[(...)] = nil
          return true
        end
        if (_o6201 == _o6198.Skirt.Hide or _o6201 == _o6198.HeelMorphs.Hide or _o6201 == _o6198.Mermaid.Hide) and _o6200 and _o6186[_o6200] then
          _o6186[_o6200] = nil
          return true
        end
        return false
      end
      if _o6202 ~= "InvokeServer" then
        return false
      end
      if _o6201 == _o6179.EquipItem and _o6196((...)) then
        local _o6203 = ...
        if select(5, ...) == true then
          _o6186[_o6203] = true
          if not RHLibrary:FormatItemColors(select(3, ...)) then
            return true, true
          end
          _o6199[_o6203] = {select(3, ...)}
          for _o6204, _o6205 in ipairs({_o6187[_o6203], _o6188[_o6203]}) do
            RHLibrary:PaintTryOn(_o6205, _o6199[_o6203][1], _o6199[_o6203][2])
          end
        else
          _o6186[_o6203] = not _o6186[_o6203] or nil
        end
        return true, true
      end
      if _o6201 == _o6179.GetCurrentColorsForAsset and _o6196((...)) then
        _o6200 = ...
        _o6186[_o6200] = true
        return true, _o6199[_o6200] and RHLibrary:FormatItemColors(_o6199[_o6200][1], _o6199[_o6200][2]) or nil
      end
      if _o6201 == _o6179.GetInventoryCategoryItems then
        local _o6206, _o6207 = ...
        local _o6208, _o6209 = _o6201.InvokeServer(_o6201, ...)
        if type(_o6208) == "table" and _o6206 == "Currently Equipped" then
          _o6208 = table.clone(_o6208)
          _o6208.Accessories = table.clone(_o6208.Accessories or {})
          for _o6210 in pairs(_o6186) do
            table.insert(_o6208.Accessories, {Name = _o6210})
          end
        end
        if type(_o6208) ~= "table" or _o6206 == "Currently Equipped" then
          return true, _o6208, _o6209
        end
        return true, RHLibrary:AddSpawnedItems(_o6208, _o6206, _o6207, _o6183), _o6209
      end
      if _o6201 == _o6179.GetItemQuantities then
        local _o6211, _o6212 = _o6201.InvokeServer(_o6201, ...), NonomyLibrary:ReturnFeatures()["Item_Amount"]:GetValue()
        if type(_o6211) ~= "table" then
          return true, _o6211
        end
        _o6211 = table.clone(_o6211)
        for _o6213 in pairs(_o6184) do
          _o6211[_o6213] = (_o6211[_o6213] or 0) + _o6212
        end
        return true, _o6211
      end
      return false
    end)
    Maid.ItemSpawner = task.spawn(function()
      local _o6214, _o6215 = nil, ""
      while NonomyLibrary:ReturnFeatures()["Enable_Item_Spawner"].State do
        local _o6216, _o6217 = NonomyLibrary:ReturnFeatures(), {}
        if _o6216["Spawn_All_Items"].State then
          local _o6218 = RHLibrary:GetWardrobeCatalog()
          for _o6219, _o6220 in ipairs(RHLibrary:GetWardrobeItemNames()) do
            if _o6216["Spawn_Categories"]:IsSelected(_o6218[_o6220].category) then
              table.insert(_o6217, _o6220)
            end
          end
        else
          for _o6221, _o6222 in pairs(_o6216["Items_To_Spawn"]:GetOptions()) do
            if _o6222 then
              table.insert(_o6217, _o6221)
            end
          end
          table.sort(_o6217)
        end
        local _o6223 = table.concat(_o6217, ",") .. "|" .. _o6216["Item_Amount"]:GetValue()
        if _o6223 ~= _o6214 then
          _o6214 = _o6223
          table.clear(_o6184)
          for _o6224, _o6225 in ipairs(_o6217) do
            _o6184[_o6225] = true
          end
          table.clear(_o6183)
          table.move(_o6217, 1, #_o6217, 1, _o6183)
          _o6180()
        end
        local _o6226, _o6227 = Utility:GetCharacterTimeout(), false
        for _o6228, _o6229 in pairs(_o6188) do
          if not _o6186[_o6228] or not _o6184[_o6228] or not _o6226 or not _o6229:IsDescendantOf(_o6226) then
            _o6229:Destroy()
            _o6188[_o6228] = nil
          end
        end
        for _o6230 in pairs(_o6186) do
          if not _o6184[_o6230] then
            _o6186[_o6230] = nil
          elseif _o6226 and not _o6188[_o6230] then
            if not _o6187[_o6230] then
              _o6189 = math.huge
              local _o6231, _o6232 = pcall(RHLibrary.GetWearable, RHLibrary, _o6230, RHLibrary:GetWardrobeCatalog()[_o6230].category)
              _o6187[_o6230] = _o6231 and _o6232 or nil
              if not _o6187[_o6230] then
                Utility:Notify("Item Spawner", _o6230 .. " can't be tried on here and nobody in this server is wearing it.", 5)
              end
              _o6227 = true
            end
            if _o6187[_o6230] then
              _o6188[_o6230] = RHLibrary:WearTemplate(_o6187[_o6230], _o6226)
              if _o6199[_o6230] then
                RHLibrary:PaintTryOn(_o6188[_o6230], _o6199[_o6230][1], _o6199[_o6230][2])
              end
            else
              _o6186[_o6230] = nil
            end
          end
        end
        if _o6227 then
          _o6189 = os.clock() + 2
        end
        local _o6233 = {}
        for _o6234 in pairs(_o6186) do
          table.insert(_o6233, _o6234)
        end
        table.sort(_o6233)
        local _o6235 = table.concat(_o6233, ",")
        if _o6235 ~= _o6215 then
          _o6215 = _o6235
          Utility:GetUserInterface().CharacterCreation.Inventory.RefreshCurrentlyWearing:Fire()
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o6177]:CheckBox({Name = "Spawn All Items", Default = false, Callback = function(_o6236)
  end}, "WriteHere")
  Sections[_o6177]:Slider({Name = "Item Amount", DisplayMethod = "Round", Minimum = 1, Maximum = 99, Default = 1, Callback = function(_o6237)
  end}, "WriteHere")
  Sections[_o6177]:Dropdown({Name = "Items To Spawn", Search = true, Multi = true, Required = false, Options = RHLibrary:GetWardrobeItemNames(), Default = {}, Callback = function(_o6238)
  end}, "WriteHere")
  Sections[_o6177]:Dropdown({Name = "Spawn Categories", Search = false, Multi = true, Required = true, Options = RHLibrary.WardrobeCategories, Default = RHLibrary.WardrobeCategories, Callback = function(_o6239)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Perception Options.lua"] = function(...)
  local _o6240 = "Perception Options"
  Sections[_o6240]:Toggle({Name = "Enable Diamond ESP", KeybindEnabled = true, Default = false, Callback = function(_o6241)
    if not _o6241 then
      if Maid.DiamondESP ~= nil then
        Maid.DiamondESP.Disable()
      end
      Maid.DiamondESP = nil
      return
    end
    local _o6242 = Services.Workspace:FindFirstChild("CollectibleDiamonds")
    if not _o6242 then
      Utility:Notify(false, "No diamonds in this world.", 3)
      return
    end
    local _o6243 = NonomyLibrary:ReturnFeatures()
    Maid.DiamondESP = PerceptionLibrary.AddEntityFolder(_o6242, "Diamonds", {ShowBoxes = _o6243["Show_Boxes"].State, ShowName = true, ShowDistance = _o6243["Show_Distance"].State, DefaultESPColor = _o6243["Diamond_ESP_Color"].Color}, {ConfirmTarget = function(_o6244)
      return _o6244:IsA("BasePart")
    end, GetPosition = function(_o6245)
        local _o6246 = Utility:GetCharacterTimeout()
        local _o6247 = _o6246 and _o6246:FindFirstChild("HumanoidRootPart")
        if _o6247 and (_o6247.Position - _o6245.Position).Magnitude > NonomyLibrary:ReturnFeatures()["ESP_Distance"]:GetValue() then
          return nil
        end
        return _o6245.Position
      end, GetName = function()
          return "Diamond"
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Diamond_ESP_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o6240]:ColorPicker({Name = "Diamond ESP Color", Default = Color3.fromRGB(85, 220, 255), Callback = function(_o6248)
  end}, "WriteHere")
  Sections[_o6240]:Divider()
  Sections[_o6240]:Toggle({Name = "Enable Chest ESP", KeybindEnabled = true, Default = false, Callback = function(_o6249)
    if not _o6249 then
      if Maid.ChestESP ~= nil then
        Maid.ChestESP.Disable()
      end
      Maid.ChestESP = nil
      return
    end
    local _o6250, _o6251 = NonomyLibrary:ReturnFeatures(), {}
    Maid.ChestESP = PerceptionLibrary.AddEntityFolder(function()
      local _o6252 = {}
      _o6251 = {}
      for _o6253, _o6254 in ipairs(RHLibrary:GetChestESPEntries()) do
        _o6251[_o6254.Key] = _o6254
        _o6252[_o6254.Key] = _o6254.Position
      end
      return _o6252
    end, "Chests", {ShowBoxes = _o6250["Show_Boxes"].State, ShowName = true, ShowDistance = _o6250["Show_Distance"].State, DefaultESPColor = _o6250["Chest_ESP_Color"].Color, Update = {UpdateInterval = 1}, AutoScaleBox = true}, {GetPosition = function(_o6255)
        local _o6256 = Utility:GetCharacterTimeout()
        local _o6257 = _o6256 and _o6256:FindFirstChild("HumanoidRootPart")
        if not _o6251[_o6255.Name] then
          return nil
        end
        if _o6257 and (_o6257.Position - _o6255.Position).Magnitude > NonomyLibrary:ReturnFeatures()["ESP_Distance"]:GetValue() then
          return nil
        end
        return _o6255.Position
      end, GetName = function(_o6258)
          local _o6259 = _o6251[_o6258.Name]
          return _o6259 and _o6259.Name or "Treasure Chest"
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Chest_ESP_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o6240]:ColorPicker({Name = "Chest ESP Color", Default = Color3.fromRGB(255, 215, 0), Callback = function(_o6260)
  end}, "WriteHere")
  Sections[_o6240]:Divider()
  Sections[_o6240]:Toggle({Name = "Enable Candy Bowl ESP", KeybindEnabled = true, Default = false, Callback = function(_o6261)
    if not _o6261 then
      if Maid.CandyBowlESP ~= nil then
        Maid.CandyBowlESP.Disable()
      end
      Maid.CandyBowlESP = nil
      return
    end
    local _o6262, _o6263 = NonomyLibrary:ReturnFeatures(), {}
    Maid.CandyBowlESP = PerceptionLibrary.AddEntityFolder(function()
      local _o6264 = {}
      _o6263 = {}
      for _o6265, _o6266 in ipairs(RHLibrary:GetCandyBowlESPEntries()) do
        _o6263[_o6266.Key] = _o6266
        _o6264[_o6266.Key] = _o6266.Position
      end
      return _o6264
    end, "Candy Bowls", {ShowBoxes = _o6262["Show_Boxes"].State, ShowName = true, ShowDistance = _o6262["Show_Distance"].State, DefaultESPColor = _o6262["Candy_Bowl_ESP_Color"].Color, Update = {UpdateInterval = 1}, AutoScaleBox = true}, {GetPosition = function(_o6267)
        local _o6268 = Utility:GetCharacterTimeout()
        local _o6269 = _o6268 and _o6268:FindFirstChild("HumanoidRootPart")
        if not _o6263[_o6267.Name] then
          return nil
        end
        if _o6269 and (_o6269.Position - _o6267.Position).Magnitude > NonomyLibrary:ReturnFeatures()["ESP_Distance"]:GetValue() then
          return nil
        end
        return _o6267.Position
      end, GetName = function(_o6270)
          local _o6271 = _o6263[_o6270.Name]
          return _o6271 and _o6271.Name or "Candy Bowl"
        end, GetEntityColor = function()
            return NonomyLibrary:ReturnFeatures()["Candy_Bowl_ESP_Color"].Color
          end})
  end}, "WriteHere")
  Sections[_o6240]:ColorPicker({Name = "Candy Bowl ESP Color", Default = Color3.fromRGB(255, 140, 0), Callback = function(_o6272)
  end}, "WriteHere")
  Sections[_o6240]:Divider()
  Sections[_o6240]:CheckBox({Name = "Show Boxes", Default = true, Callback = function(_o6273)
  end}, "WriteHere")
  Sections[_o6240]:CheckBox({Name = "Show Distance", Default = true, Callback = function(_o6274)
  end}, "WriteHere")
  Sections[_o6240]:Slider({Name = "ESP Distance", DisplayMethod = "Round", Minimum = 50, Maximum = 25000, Default = 20000, Callback = function(_o6275)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Features/Physical Classes.lua"] = function(...)
  local _o6276 = "Physical Classes"
  Sections[_o6276]:Toggle({Name = "Enable Auto Flight Rings", KeybindEnabled = true, Default = false, Callback = function(_o6277)
    if not _o6277 then
      Utility:KillMaidInstance("AutoFlightRings")
      Utility:KillMaidInstance("FlightRingUpdates")
      Utility:KillMaidInstance("RingTween")
      Utility:KillMaidInstance("RingNoclip")
      Utility:KillMaidInstance("FlightRestore")
      return
    end
    Maid.AutoFlightRings = task.spawn(function()
      local _o6278, _o6279, _o6280, _o6281, _o6282, _o6283, _o6284 = {}, nil, 0, nil, nil, nil, Services.ReplicatedStorage:WaitForChild("FlightMinigameRemote")
      Maid.FlightRingUpdates = _o6284.OnClientEvent:Connect(function(_o6285, _o6286, _o6287)
        if _o6285 == "UpdateRings" and type(_o6286) == "table" then
          _o6283 = _o6286
        elseif _o6285 == "End" then
          _o6283 = nil
        end
      end)
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Flight_Rings"].State do
        local _o6288 = false
        repeat
          local _o6289, _o6290 = NonomyLibrary:ReturnFeatures(), Services.Workspace:FindFirstChild("FlightClassModel")
          local _o6291 = _o6290 and _o6290:FindFirstChild("FlightClassRings")
          if not _o6291 then
            Utility:KillMaidInstance("FlightRestore")
            _o6278, _o6279, _o6280, _o6281, _o6282 = {}, nil, 0, nil, nil
            task.wait(0.5)
            _o6288 = true
            break
          end
          if not _o6282 then
            local _o6292 = RHLibrary:GetClosestRing(_o6291, Utility:GetHumanoidRootPart().Position, {})
            local _o6293 = _o6292 and _o6292:FindFirstChild("1")
            if not _o6293 or (Utility:GetHumanoidRootPart().Position - _o6293.Position).Magnitude > 200 then
              _o6281 = nil
              task.wait(0.25)
              _o6288 = true
              break
            end
            _o6281 = _o6281 or os.clock()
            if os.clock() - _o6281 < 1.5 then
              task.wait(0.25)
              _o6288 = true
              break
            end
            _o6282 = os.clock() + RHLibrary:Between(1, 2.5)
          end
          if os.clock() < _o6282 or not RHLibrary:IsRaceLive() then
            task.wait(0.10000000000000001)
            _o6288 = true
            break
          end
          _o6279 = _o6279 or math.floor(RHLibrary:Between(_o6289["Max_Rings"]:GetRange()))
          if _o6280 >= _o6279 then
            Utility:KillMaidInstance("FlightRestore")
            task.wait(1)
            _o6288 = true
            break
          end
          local _o6294 = Utility:GetHumanoidRootPart()
          if not Maid.FlightRestore then
            local _o6295, _o6296 = Services.Workspace.Gravity, Services.Workspace:FindFirstChild("FlightMinigameLocal")
            _o6283 = _o6283 or RHLibrary:GetFlightRingData()
            if _o6296 then
              _o6296.Enabled = false
            end
            RHLibrary:SetFlying(true)
            Maid.FlightRestore = function()
              RHLibrary:SetFlying(false)
              Services.Workspace.Gravity = _o6295
              if _o6296 and _o6296.Parent then
                _o6296.Enabled = true
              end
            end
          end
          Services.Workspace.Gravity = 0
          local _o6297 = RHLibrary:GetActiveRing(_o6291, _o6283, _o6278, _o6294.Position)
          if not _o6297 then
            task.wait(0.5)
            _o6288 = true
            break
          end
          if _o6289["Flight_Movement_Mode"]:IsSelected("Teleport") then
            _o6294.CFrame = CFrame.new(_o6297.Position)
          else
            local _o6298 = RHLibrary:GotoPosition(_o6297.Position, RHLibrary:Between(_o6289["Ring_Speed"]:GetRange()))
            if _o6298 then
              Maid.RingTween = _o6298
              Maid.RingNoclip = Services.RunService.Stepped:Connect(function()
                RHLibrary:Noclip()
              end)
              _o6298:Play()
              while _o6298.PlaybackState == Enum.PlaybackState.Playing and _o6290.Parent do
                task.wait()
              end
              Utility:KillMaidInstance("RingTween")
              Utility:KillMaidInstance("RingNoclip")
            end
          end
          _o6284:FireServer("GetRing", _o6297)
          _o6278[_o6297] = true
          _o6280 = _o6280 + 1
          _o6288 = true
        until true
        if not _o6288 then
          break
        end
      end
      Utility:KillMaidInstance("FlightRestore")
    end)
  end}, "WriteHere")
  Sections[_o6276]:RangeSlider({Name = "Ring Speed", DisplayMethod = "Round", Minimum = 20, Maximum = 80, DefaultMin = 32, DefaultMax = 44, Callback = function(_o6299, _o6300)
  end}, "WriteHere")
  Sections[_o6276]:RangeSlider({Name = "Max Rings", DisplayMethod = "Round", Minimum = 10, Maximum = 100, DefaultMin = 70, DefaultMax = 85, Callback = function(_o6301, _o6302)
  end}, "WriteHere")
  Sections[_o6276]:Dropdown({Name = "Flight Movement Mode", Search = false, Multi = false, Required = true, Options = {"Smooth", "Teleport"}, Default = 1, Callback = function(_o6303)
  end}, "WriteHere")
  Sections[_o6276]:Divider()
  Sections[_o6276]:Toggle({Name = "Enable Auto Swim Spinner", KeybindEnabled = true, Default = false, Callback = function(_o6304)
    if not _o6304 then
      Utility:KillMaidInstance("AutoSwimSpinner")
      Utility:KillMaidInstance("SwimSpinnerRestore")
      return
    end
    Maid.AutoSwimSpinner = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Swim_Spinner"].State do
        local _o6305 = Utility:GetHumanoid()
        if Services.Workspace:FindFirstChild("JumpingPoolMinigame") then
          if not Maid.SwimSpinnerRestore then
            local _o6306 = _o6305.HipHeight
            Maid.SwimSpinnerRestore = function()
              local _o6307 = Utility:GetCharacterTimeout()
              local _o6308 = _o6307 and _o6307:FindFirstChildOfClass("Humanoid")
              if _o6308 then
                _o6308.HipHeight = _o6306
              end
            end
          end
          _o6305.HipHeight = NonomyLibrary:ReturnFeatures()["Spinner_Hip_Height"]:GetValue()
        else
          Utility:KillMaidInstance("SwimSpinnerRestore")
        end
        task.wait(0.10000000000000001)
      end
      Utility:KillMaidInstance("SwimSpinnerRestore")
    end)
  end}, "WriteHere")
  Sections[_o6276]:Slider({Name = "Spinner Hip Height", DisplayMethod = "Tenths", Minimum = 1, Maximum = 20, Default = 9, Callback = function(_o6309)
  end}, "WriteHere")
  Sections[_o6276]:Divider()
  Sections[_o6276]:Toggle({Name = "Enable Auto Baton Swim", KeybindEnabled = true, Default = false, Callback = function(_o6310)
    if not _o6310 then
      Utility:KillMaidInstance("AutoBatonSwim")
      return
    end
    Maid.AutoBatonSwim = task.spawn(function()
      local function _o6311()
        return NonomyLibrary:ReturnFeatures()["Enable_Auto_Baton_Swim"].State
      end
      local function _o6312(_o6313, _o6314)
        local _o6315, _o6316 = Utility:GetHumanoidRootPart(), RHLibrary:GetBatonObstacles(_o6313, _o6314.Z)
        local _o6317, _o6318 = _o6315.Position, RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Swim_Speed"]:GetRange())
        local _o6319, _o6320, _o6321 = os.clock() + RHLibrary:GetBatonPathLength(_o6316, _o6317, _o6314) / _o6318, Vector3.new(math.sign(_o6314.X - _o6317.X), 0, 0), 0
        if _o6320.Magnitude == 0 then
          _o6320 = Vector3.new(-1, 0, 0)
        end
        while _o6311() and _o6315.Parent and _o6313.Parent and RHLibrary:GetCurrentClass() == "Baton Swim" and os.clock() < _o6319 + 20 do
          local _o6322 = RHLibrary:GetNextBatonWaypoint(_o6316, _o6317, _o6314)
          local _o6323 = _o6322 - _o6317
          _o6317 = _o6323.Magnitude <= _o6318 * _o6321 and _o6322 or _o6317 + _o6323.Unit * _o6318 * _o6321
          _o6315.CFrame = CFrame.lookAt(_o6317, _o6317 + _o6320)
          _o6315.AssemblyLinearVelocity = Vector3.zero
          if _o6317 == _o6314 then
            return true
          end
          _o6321 = Services.RunService.Heartbeat:Wait()
        end
        return false
      end
      local function _o6324(_o6325, _o6326)
        local _o6327, _o6328 = os.clock() + 6, os.clock() + RHLibrary:Between(0.40000000000000002, 0.90000000000000002)
        while _o6311() and _o6325.Parent and os.clock() < _o6327 and not _o6326() do
          Utility:GetHumanoidRootPart().CFrame = CFrame.new(_o6325.Position)
          Utility:GetHumanoidRootPart().AssemblyLinearVelocity = Vector3.zero
          if os.clock() >= _o6328 then
            pcall(fireproximityprompt, _o6325:FindFirstChildWhichIsA("ProximityPrompt", true))
            _o6328 = os.clock() + RHLibrary:Between(1, 1.6000000000000001)
          end
          task.wait()
        end
      end
      local function _o6329(_o6330)
        local _o6331 = Utility:GetPlayer().UserId
        for _o6332, _o6333 in pairs(_o6330:GetChildren()) do
          local _o6334 = _o6333:FindFirstChild("Main")
          if _o6334 and _o6334:GetAttribute("UserId") == _o6331 and _o6334:FindFirstChildWhichIsA("ProximityPrompt", true) then
            return _o6334
          end
        end
        return nil
      end
      local function _o6335()
        return Utility:GetCharacter():FindFirstChild("Baton") ~= nil
      end
      while _o6311() do
        local _o6336 = false
        repeat
          local _o6337 = Services.Workspace:FindFirstChild("BatonSwimMinigame")
          local _o6338, _o6339 = _o6337 and _o6337:FindFirstChild("Batons"), _o6337 and _o6337:FindFirstChild("BatonPlatforms")
          if not _o6338 or not _o6339 or RHLibrary:GetCurrentClass() ~= "Baton Swim" or not RHLibrary:IsRaceLive() then
            task.wait(0.10000000000000001)
            _o6336 = true
            break
          end
          if not _o6335() then
            local _o6340 = _o6329(_o6338)
            if not _o6340 then
              task.wait(0.5)
              _o6336 = true
              break
            end
            if (Utility:GetHumanoidRootPart().Position - _o6340.Position).Magnitude > 300 then
              Utility:GetHumanoidRootPart().CFrame = CFrame.new(_o6340.Position)
            elseif not _o6312(_o6337, _o6340.Position) then
              _o6336 = true
              break
            end
            _o6324(_o6340, _o6335)
            if _o6335() then
              _o6340:Destroy()
            end
            _o6336 = true
            break
          end
          local _o6341 = _o6329(_o6339)
          if not _o6341 then
            task.wait(0.5)
            _o6336 = true
            break
          end
          if _o6312(_o6337, _o6341.Position) then
            _o6324(_o6341, function()
              return not _o6335()
            end)
          end
          task.wait(RHLibrary:Between(0.40000000000000002, 1))
          _o6336 = true
        until true
        if not _o6336 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6276]:RangeSlider({Name = "Swim Speed", DisplayMethod = "Round", Minimum = 10, Maximum = 45, DefaultMin = 12, DefaultMax = 20, Callback = function(_o6342, _o6343)
  end}, "WriteHere")
  Sections[_o6276]:Divider()
  Sections[_o6276]:Toggle({Name = "Enable Auto Basketball", KeybindEnabled = true, Default = false, Callback = function(_o6344)
    if not _o6344 then
      Utility:KillMaidInstance("AutoBasketball")
      Utility:KillMaidInstance("HoopRestore")
      return
    end
    Maid.AutoBasketball = task.spawn(function()
      local _o6345, _o6346 = RHLibrary.BasketballCourt, {}
      Maid.HoopRestore = function()
        for _o6347, _o6348 in pairs(_o6346) do
          if _o6347.Parent then
            _o6347.Size = _o6348
          end
        end
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Basketball"].State do
        local _o6349 = false
        repeat
          local _o6350, _o6351 = Services.Workspace:FindFirstChild("Basketball"), Services.ReplicatedStorage:FindFirstChild("BasketballClass")
          if RHLibrary:GetCurrentClass() ~= "Basketball" or not _o6350 or not _o6351 then
            task.wait(2)
            _o6349 = true
            break
          end
          if not RHLibrary:IsRaceLive() then
            task.wait(0.10000000000000001)
            _o6349 = true
            break
          end
          for _o6352, _o6353 in pairs(_o6350:GetDescendants()) do
            if _o6353.Name == "HoopDetectionPart" then
              _o6346[_o6353] = _o6346[_o6353] or _o6353.Size
              _o6353.Size = _o6345.HoopSize
            end
          end
          local _o6354, _o6355 = Utility:GetHumanoidRootPart(), RHLibrary:GetBasketballTool()
          _o6354.CFrame = _o6345.Giver
          _o6354.AssemblyLinearVelocity = Vector3.zero
          if not _o6355 then
            task.wait(0.10000000000000001)
            for _o6356, _o6357 in pairs(_o6350:GetChildren()) do
              local _o6358 = _o6357.Name == "BallGiver" and _o6357:FindFirstChildWhichIsA("ProximityPrompt")
              if _o6358 then
                pcall(fireproximityprompt, _o6358)
              end
            end
            task.wait(RHLibrary:Between(0.59999999999999998, 1.2))
            _o6349 = true
            break
          end
          if _o6355.Parent ~= Utility:GetCharacter() then
            Utility:GetHumanoid():EquipTool(_o6355)
          end
          task.wait(RHLibrary:Between(0.29999999999999999, 0.69999999999999996))
          _o6351.ShootBasketball:FireServer(_o6345.Direction, _o6345.Power)
          task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Shot_Interval"]:GetRange()))
          _o6349 = true
        until true
        if not _o6349 then
          break
        end
      end
      Utility:KillMaidInstance("HoopRestore")
    end)
  end}, "WriteHere")
  Sections[_o6276]:RangeSlider({Name = "Shot Interval", DisplayMethod = "Tenths", Minimum = 1.5, Maximum = 8, DefaultMin = 2, DefaultMax = 3.5, Callback = function(_o6359, _o6360)
  end}, "WriteHere")
  Sections[_o6276]:Divider()
  Sections[_o6276]:Toggle({Name = "Enable Auto Store Rush", KeybindEnabled = true, Default = false, Callback = function(_o6361)
    if not _o6361 then
      Utility:KillMaidInstance("AutoStoreRush")
      Utility:KillMaidInstance("StoreRushWalk")
      Utility:KillMaidInstance("StoreRushNoclip")
      Utility:KillMaidInstance("StoreRushHold")
      RHLibrary:SetFlying(false)
      return
    end
    Maid.AutoStoreRush = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Store_Rush"].State do
        local _o6362 = false
        repeat
          local _o6363 = Utility:GetUserInterface():FindFirstChild("RH4Classes")
          local _o6364 = _o6363 and _o6363:FindFirstChild("ShoppingMinigame")
          local _o6365, _o6366 = _o6364 and _o6364:FindFirstChild("ShoppingContainer", true), Services.Workspace:FindFirstChild("ShoppingClass")
          local _o6367, _o6368 = _o6366 and _o6366:FindFirstChild("ShoppingObjects"), Services.ReplicatedStorage:FindFirstChild("FakeClickDetector")
          local _o6369 = _o6368 and _o6368:FindFirstChild("ParentRefs")
          if RHLibrary:GetCurrentClass() ~= "Student Store Rush!" or not _o6365 or not _o6367 or not _o6369 or RHLibrary:IsLeavingClass() or not RHLibrary:IsRaceLive() then
            Utility:KillMaidInstance("StoreRushHold")
            Utility:KillMaidInstance("StoreRushNoclip")
            task.wait(1)
            _o6362 = true
            break
          end
          for _o6370, _o6371 in pairs(_o6365:GetChildren()) do
            if not NonomyLibrary:ReturnFeatures()["Enable_Auto_Store_Rush"].State then
              break
            end
            if RHLibrary:IsLeavingClass() then
              Utility:KillMaidInstance("StoreRushHold")
              Utility:KillMaidInstance("StoreRushNoclip")
              break
            end
            if _o6371.Name:find("cell") and not _o6371.Checkmark.Visible then
              local _o6372 = _o6371.ShoppingObject.Text
              local _o6373 = _o6372:match("^(.-)%s*x%d+") or _o6372
              local _o6374, _o6375 = _o6367:FindFirstChild(_o6373), _o6369:FindFirstChild(_o6373)
              local _o6376 = _o6375 and _o6375:FindFirstChild("Clicked", true)
              if _o6374 and _o6376 then
                local _o6377, _o6378 = RHLibrary:GetClickStandPosition(_o6376, _o6374.Position), Utility:GetHumanoidRootPart()
                if _o6377 and _o6378 then
                  local _o6379 = Vector3.new(_o6377.X, _o6378.Position.Y, _o6377.Z)
                  local _o6380 = Vector3.new(_o6379.X, RHLibrary:GetStandingY(_o6379) or _o6379.Y, _o6379.Z)
                  local _o6381 = RHLibrary:GotoPosition(_o6380, RHLibrary:Between(30, 36))
                  if _o6381 then
                    Utility:KillMaidInstance("StoreRushHold")
                    Maid.StoreRushWalk = _o6381
                    Maid.StoreRushNoclip = Maid.StoreRushNoclip or Services.RunService.Stepped:Connect(function()
                      if RHLibrary:IsLeavingClass() then
                        Utility:KillMaidInstance("StoreRushWalk")
                        Utility:KillMaidInstance("StoreRushHold")
                        Utility:KillMaidInstance("StoreRushNoclip")
                        return
                      end
                      RHLibrary:Noclip()
                    end)
                    RHLibrary:SetFlying(true)
                    _o6381:Play()
                    while _o6381.PlaybackState == Enum.PlaybackState.Playing and NonomyLibrary:ReturnFeatures()["Enable_Auto_Store_Rush"].State and not RHLibrary:IsLeavingClass() do
                      task.wait()
                    end
                    Utility:KillMaidInstance("StoreRushWalk")
                    RHLibrary:SetFlying(false)
                    local _o6382 = CFrame.new(_o6380) * (_o6378.CFrame - _o6378.CFrame.Position)
                    Maid.StoreRushHold = Services.RunService.Heartbeat:Connect(function()
                      if (_o6378.Position - _o6382.Position).Magnitude > 20 or RHLibrary:IsLeavingClass() then
                        Utility:KillMaidInstance("StoreRushHold")
                        return
                      end
                      _o6378.CFrame = _o6382
                      _o6378.AssemblyLinearVelocity = Vector3.zero
                    end)
                  end
                  task.wait(RHLibrary:Between(0.20000000000000001, 0.5))
                end
                for _o6383 = 1, 6 do
                  local _o6384, _o6385 = _o6371.ShoppingObject.Text, os.clock() + 2
                  _o6376:FireServer(_o6374.Position)
                  while _o6371.ShoppingObject.Text == _o6384 and not _o6371.Checkmark.Visible and os.clock() < _o6385 do
                    task.wait()
                  end
                  task.wait(RHLibrary:Between(NonomyLibrary:ReturnFeatures()["Store_Rush_Delay"]:GetRange()))
                  if _o6371.Checkmark.Visible or _o6371.ShoppingObject.Text == _o6384 or not NonomyLibrary:ReturnFeatures()["Enable_Auto_Store_Rush"].State or RHLibrary:IsLeavingClass() then
                    break
                  end
                end
              end
            end
          end
          task.wait(RHLibrary:Between(0.40000000000000002, 0.90000000000000002))
          _o6362 = true
        until true
        if not _o6362 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6276]:RangeSlider({Name = "Store Rush Delay", DisplayMethod = "Hundredths", Minimum = 0.5, Maximum = 5, DefaultMin = 0.80000000000000004, DefaultMax = 1.6000000000000001, Callback = function(_o6386, _o6387)
  end}, "WriteHere")
  Sections[_o6276]:Divider()
  Sections[_o6276]:Toggle({Name = "Enable Auto Archery", KeybindEnabled = true, Default = false, Callback = function(_o6388)
    if not _o6388 then
      Utility:KillMaidInstance("AutoArchery")
      Utility:KillMaidInstance("ArcheryFollow")
      return
    end
    Maid.AutoArchery = task.spawn(function()
      local _o6389, _o6390 = 0
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Archery"].State do
        local _o6391 = false
        repeat
          local _o6392 = NonomyLibrary:ReturnFeatures()
          local _o6393, _o6394 = _o6392["Archery_Mode"]:IsSelected("Blatant"), Services.ReplicatedStorage:FindFirstChild("ArcheryRemote")
          if RHLibrary:GetCurrentClass() ~= "Archery" or not _o6394 then
            task.wait(2)
            _o6391 = true
            break
          end
          local _o6395 = RHLibrary:FindArcheryTarget(not _o6393)
          if not _o6395 or _o6395 == _o6390 and os.clock() - _o6389 < 1.5 then
            task.wait(0.10000000000000001)
            _o6391 = true
            break
          end
          if _o6393 then
            Maid.ArcheryFollow = task.spawn(function()
              while _o6395.Parent and _o6395.Transparency < 1 do
                Utility:GetHumanoidRootPart().CFrame = CFrame.new(_o6395.Position) * CFrame.new(3, 0, 0)
                task.wait()
              end
            end)
          end
          pcall(function()
            _o6394.FireArrow:FireServer(CFrame.new(_o6395.Position), RHLibrary:GetEncryptionKey())
          end)
          _o6390, _o6389 = _o6395, os.clock()
          task.wait(RHLibrary:Between(_o6392["Arrow_Interval"]:GetRange()))
          _o6391 = true
        until true
        if not _o6391 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o6276]:RangeSlider({Name = "Arrow Interval", DisplayMethod = "Tenths", Minimum = 0.59999999999999998, Maximum = 5, DefaultMin = 0.90000000000000002, DefaultMax = 1.8, Callback = function(_o6396, _o6397)
  end}, "WriteHere")
  Sections[_o6276]:Dropdown({Name = "Archery Mode", Search = false, Multi = false, Required = true, Options = {"Blatant", "Legit"}, Default = 2, Callback = function(_o6398)
  end}, "WriteHere")
end
_o5561["Games/Royale High/Library/RHLibrary.lua"] = function(...)
  local _o6399 = {}
  _o6399.CampusIds = {["Diamond Beach"] = 5589772268, ["Office"] = 5589810303, ["Castle Entrance"] = 14810087994, ["Earth"] = 2033617613, ["Campus 4"] = 79319660271166, ["Beach House"] = 4728136927, ["Castle Dormitories"] = 1067660288, ["Campus 1"] = 1187101243, ["Campus 2"] = 1765700510, ["Divinia Park"] = 4702658078, ["Apartments"] = 4709927839, ["Moonlight Square"] = 4728133914, ["Intergalactic Trading Hub"] = 4728134592, ["Cafeteria"] = 4728136238, ["Castle Heart"] = 17409848085, ["Luna Lagoon"] = 72676688770002, ["Enchantraverse"] = 5589810227, ["Art Studio"] = 17401253544, ["Throne Tower"] = 17409841501, ["Dungeon"] = 17409846790, ["AFK Realm"] = 106620017975334, ["Royale Arrival"] = 735030788, ["Rainy Day Classroom"] = 1067560271, ["Classroom RP"] = 120730439596445, ["Falling Leaves Festival"] = 133809913489657, ["Snowglobe Summit"] = 136286183583615, ["Wickery Cliffs"] = 15075839562, ["Blackwood Manor"] = 15075860882, ["Sunset Island"] = 2033617470, ["Battle Royale"] = 4686746335, ["Apartments Lobby"] = 5589764519, ["Jamoncii & Calin Co."] = 5589764717, ["Royale City New Years Party"] = 5589765300, ["New Years Party"] = 94194447879009, ["Diamond Beach Shops"] = 5589772900, ["Gymnasium"] = 5589776496, ["Royale Courtyard"] = 5589808044, ["Castle Front"] = 5589808122, ["Nature Fairy Class"] = 5589818394, ["Dormitory Bathing Quarters"] = 5589818512, ["Snowboarding"] = 5589831112, ["Archery Class"] = 5589831193, ["Snowball Fight"] = 71680095712000}
  _o6399.DiamondPlaces = {"Beach House", "Campus 4", "Castle Entrance", "Diamond Beach", "Earth", "Office"}
  _o6399.HomeworkDirections = {["Up"] = true, ["Down"] = true, ["Left"] = true, ["Right"] = true}
  _o6399.GamePasses = {"CrystalBall", "ExtraDiamonds", "ExtraDiamonds4x", "FabricPass", "FlySpeed", "FlyonEarth", "HairPass", "LockerPaint", "MaterialsPass", "ProfileStickers", "UploadCustomFabrics"}
  _o6399.CandyPlaces = {"Blackwood Manor", "Campus 4", "Falling Leaves Festival", "Wickery Cliffs"}
  _o6399.FestivalIdleKeys = {["Enable_Auto_Claim_Tickets"] = "TicketsIdle", ["Enable_Auto_Acorn_Counting"] = "AcornCountingIdle", ["Enable_Auto_Card_Matching"] = "CardMatchingIdle", ["Enable_Auto_Leaf_Clean_Up"] = "LeafCleanUpIdle", ["Enable_Auto_Witches_Flight"] = "WitchesFlightIdle", ["Enable_Auto_Apple_Picking"] = "ApplePickingIdle", ["Enable_Auto_Pumpkin_Harvest"] = "PumpkinHarvestIdle", ["Enable_Auto_Corn_Maze"] = "CornMazeIdle"}
  _o6399.StarTypes = {"ShootingStar", "BrightStar", "RainbowStar", "UFO"}
  _o6399.BasketballCourt = {Giver = CFrame.new(-4557.9790000000003, -3.3999999999999999, 1962.175), HoopSize = Vector3.new(200, 1, 200), Direction = Vector3.new(-0.58782720565795898, 0.074192628264427185, 0.80557715892791748), Power = 80.027275085449219}
  _o6399.FountainHaloChoices = {["annakieran"] = 3, ["carolyndimond"] = 4, ["cosmic_milki"] = 3, ["dxnedd"] = 3, ["geminifeeds"] = 1, ["pearlescency"] = 2, ["sir_vampz"] = 2, ["xcelestialkit"] = 2, ["itscty_p11lr"] = 4, ["adorsxfith"] = 4, ["awesomekid97801"] = 4, ["ghmh21"] = 1, ["lqvly_onx"] = 2, ["marci_bear"] = 3, ["never_manic"] = 2}
  _o6399.TypingKeyNames = {["0"] = "Zero", ["1"] = "One", ["2"] = "Two", ["3"] = "Three", ["4"] = "Four", ["5"] = "Five", ["6"] = "Six", ["7"] = "Seven", ["8"] = "Eight", ["9"] = "Nine", ["'"] = "Quote", ["-"] = "Minus", ["."] = "Period", [","] = "Comma", ["/"] = "Slash", [";"] = "Semicolon", ["="] = "Equals"}
  _o6399.SchoolEventFlags = {["Computer"] = "Enable_Auto_Typer", ["StudyHall"] = "Enable_Auto_Study", ["FlightClass"] = "Enable_Auto_Flight_Rings", ["Shopping"] = "Enable_Auto_Store_Rush", ["Archery"] = "Enable_Auto_Archery", ["English"] = "Enable_Auto_English", ["Potionology"] = "Enable_Auto_Potion", ["Basketball"] = "Enable_Auto_Basketball", ["SwimSpinner"] = "Enable_Auto_Swim_Spinner", ["BatonSwim"] = "Enable_Auto_Baton_Swim", ["TelescopeGame"] = "Enable_Auto_Star_Gazing", ["WitchesFlight"] = "Enable_Auto_Witches_Flight", ["ApplePicking"] = "Enable_Auto_Apple_Picking", ["PumpkinHarvest"] = "Enable_Auto_Pumpkin_Harvest", ["CornMaze"] = "Enable_Auto_Corn_Maze"}
  local function _o6400(_o6401, _o6402)
    local _o6403 = Services.ReplicatedStorage:FindFirstChild("TreasureChestEventsv2")
    local _o6404 = _o6403 and _o6403:FindFirstChild(_o6401)
    if not _o6404 then
      return nil
    end
    for _o6405, _o6406 in pairs(getconnections(_o6404.OnClientEvent)) do
      local _o6407 = _o6406.Function
      if _o6407 then
        for _o6408, _o6409 in pairs(debug.getupvalues(_o6407)) do
          if _o6402(_o6409) then
            return _o6409
          end
        end
      end
    end
    return nil
  end
  local function _o6410(_o6411, _o6412, _o6413, _o6414, _o6415)
    local _o6416, _o6417 = 0.20000000000000001, 8
    local _o6418, _o6419 = math.floor(_o6414 * (1 - 2 * _o6416)), math.floor(_o6415 * (1 - 2 * _o6416))
    local _o6420, _o6421 = _o6411:ReadPixelsBuffer(Vector2.new(math.floor(_o6412 + _o6414 * _o6416), math.floor(_o6413 + _o6415 * _o6416)), Vector2.new(_o6418, _o6419)), {}
    for _o6422 = 0, _o6417 - 1 do
      for _o6423 = 0, _o6417 - 1 do
        local _o6424, _o6425, _o6426, _o6427 = 0, 0, 0, 0
        for _o6428 = math.floor(_o6422 * _o6419 / _o6417), math.floor((_o6422 + 1) * _o6419 / _o6417) - 1, 2 do
          for _o6429 = math.floor(_o6423 * _o6418 / _o6417), math.floor((_o6423 + 1) * _o6418 / _o6417) - 1, 2 do
            local _o6430 = (_o6428 * _o6418 + _o6429) * 4
            _o6424 = _o6424 + buffer.readu8(_o6420, _o6430)
            _o6425 = _o6425 + buffer.readu8(_o6420, _o6430 + 1)
            _o6426 = _o6426 + buffer.readu8(_o6420, _o6430 + 2)
            _o6427 = _o6427 + 1
          end
        end
        table.insert(_o6421, _o6424 / _o6427)
        table.insert(_o6421, _o6425 / _o6427)
        table.insert(_o6421, _o6426 / _o6427)
      end
    end
    return _o6421
  end
  _o6399.WardrobeCategories = {"Accessories", "Wings", "Skirts", "HeelMorphs", "Mermaid"}
  function _o6399.GetWardrobeCatalog(_o6431)
    if not _o6431.WardrobeCatalog then
      local _o6432, _o6433 = pcall(function()
        return game:GetService("ReplicatedStorage"):WaitForChild("Inventory", 10).GetDetailedAssets:InvokeServer()
      end)
      _o6431.WardrobeCatalog = _o6432 and type(_o6433) == "table" and _o6433 or nil
    end
    return _o6431.WardrobeCatalog or {}
  end
  function _o6399.GetWardrobeItemNames(_o6434)
    local _o6435 = {}
    for _o6436, _o6437 in pairs(_o6434:GetWardrobeCatalog()) do
      if table.find(_o6434.WardrobeCategories, _o6437.category) then
        table.insert(_o6435, _o6436)
      end
    end
    table.sort(_o6435)
    return _o6435
  end
  function _o6399.AddSpawnedItems(_o6438, _o6439, _o6440, _o6441, _o6442)
    local _o6443, _o6444, _o6445, _o6446 = _o6438:GetWardrobeCatalog(), table.clone(_o6439), {}, 1000000
    for _o6447, _o6448 in pairs(_o6439) do
      _o6445[_o6448.AssetId] = true
    end
    _o6441 = _o6441 and string.lower(_o6441)
    for _o6449, _o6450 in ipairs(_o6442) do
      local _o6451 = _o6443[_o6450]
      if _o6451 and not _o6445[_o6450] and (_o6440 == "Show All" or _o6440 == _o6451.category or _o6440 == "Search" and _o6441 and string.find(string.lower(_o6450), _o6441, 1, true)) then
        _o6446 = _o6446 + 1
        table.insert(_o6444, {AssetId = _o6450, position = _o6446, Category = _o6451.category})
      end
    end
    return _o6444
  end
  _o6399.TryOnFolders = {Accessories = "Accessories", Wings = "Wings", Skirts = "Skirts", HeelMorphs = "Heels", Mermaid = "Mermaid"}
  _o6399.MorphParts = {"LowerTorso", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot"}
  function _o6399.BuildMorphTemplate(_o6452, _o6453)
    local _o6454 = Instance.new("Model")
    _o6454.Name = "Heels"
    _o6454:SetAttribute("TryOnMorph", true)
    for _o6455, _o6456 in pairs(_o6453) do
      if _o6456.Parent then
        _o6456.Archivable = true
        for _o6457, _o6458 in ipairs(_o6456:GetDescendants()) do
          _o6458.Archivable = true
        end
        local _o6459 = _o6456:Clone()
        for _o6460, _o6461 in ipairs(_o6459:GetDescendants()) do
          if not (_o6461:IsA("DataModelMesh") or _o6461:IsA("SurfaceAppearance") or _o6461:IsA("Decal")) then
            _o6461:Destroy()
          end
        end
        _o6459.Parent = _o6454
      end
    end
    return _o6454
  end
  function _o6399.BorrowWorn(_o6462, _o6463, _o6464)
    local _o6465 = workspace:FindFirstChild("EquippedStorage")
    local _o6466, _o6467 = _o6465 and _o6465:FindFirstChild(_o6462.TryOnFolders[_o6464] or _o6464), game:GetService("Players")
    for _o6468, _o6469 in ipairs(_o6466 and _o6466:GetChildren() or {}) do
      local _o6470 = _o6467:FindFirstChild(_o6469.Name)
      local _o6471 = _o6470 and _o6470 ~= _o6467.LocalPlayer and _o6470.Character
      for _o6472, _o6473 in ipairs(_o6471 and _o6469:GetChildren() or {}) do
        local _o6474 = _o6473:FindFirstChild("AccessoryName") or _o6473:FindFirstChild("SkirtName") or _o6473:FindFirstChild("HeelName")
        if _o6473.Name == _o6463 or _o6474 and string.find(_o6474.Value, _o6463, 1, true) == 1 then
          if _o6464 == "HeelMorphs" then
            local _o6475 = {}
            for _o6476, _o6477 in ipairs(_o6462.MorphParts) do
              _o6475[_o6477] = _o6471:FindFirstChild(_o6477)
            end
            return _o6462:BuildMorphTemplate(_o6475)
          end
          if #_o6473:GetDescendants() > 0 then
            _o6473.Archivable = true
            for _o6478, _o6479 in ipairs(_o6473:GetDescendants()) do
              _o6479.Archivable = true
            end
            local _o6480 = _o6473:Clone()
            _o6462:RecordTryOnAnchor(_o6473, _o6480, _o6471)
            return _o6480
          end
        end
      end
    end
  end
  function _o6399.CaptureMorph(_o6481, _o6482)
    local _o6483, _o6484, _o6485, _o6486, _o6487, _o6488, _o6489, _o6490 = game:GetService("Players").LocalPlayer.Character, game:GetService("ReplicatedStorage").ItemPreviewNetwork, {}, os.clock() + 8, 0, 0, os.clock(), nil
    if not _o6483 then
      return
    end
    local _o6492 = _o6483.ChildAdded:Connect(function(_o6491)
      if _o6491:IsA("BasePart") then
        _o6485[_o6491.Name] = _o6491
      end
    end)
    while os.clock() < _o6486 do
      local _o6493 = 0
      for _o6494 in pairs(_o6485) do
        _o6493 = _o6493 + 1
      end
      if _o6493 == 0 and os.clock() >= _o6487 then
        _o6487 = os.clock() + 1.5
        _o6484.PreviewItem:FireServer(_o6482)
      end
      if _o6493 ~= _o6488 then
        _o6488, _o6489 = _o6493, os.clock()
      elseif _o6493 > 0 and os.clock() - _o6489 >= 0.80000000000000004 then
        break
      end
      task.wait(0.10000000000000001)
    end
    _o6492:Disconnect()
    if _o6488 > 0 then
      _o6490 = _o6481:BuildMorphTemplate(_o6485)
    end
    _o6484.ExitPreview:FireServer()
    task.wait(0.5)
    return _o6490
  end
  function _o6399.GetWearable(_o6495, _o6496, _o6497)
    local _o6498 = _o6495:GetWardrobeCatalog()[_o6496]
    local _o6499 = not (_o6498 and _o6498.CantTryOn) and _o6495:CaptureTryOn(_o6496, _o6497)
    return _o6499 or _o6495:BorrowWorn(_o6496, _o6497)
  end
  function _o6399.CaptureTryOn(_o6500, _o6501, _o6502)
    if _o6502 == "HeelMorphs" then
      return _o6500:CaptureMorph(_o6501)
    end
    local _o6503 = workspace:FindFirstChild("EquippedStorage")
    local _o6504, _o6505 = _o6503 and _o6503:FindFirstChild(_o6500.TryOnFolders[_o6502] or _o6502), game:GetService("Players").LocalPlayer.Name
    if not _o6504 then
      return
    end
    local _o6506, _o6507 = {}, _o6504:FindFirstChild(_o6505)
    for _o6508, _o6509 in ipairs(_o6507 and _o6507:GetChildren() or {}) do
      _o6506[_o6509] = true
    end
    local _o6510, _o6511, _o6512, _o6513, _o6514, _o6515, _o6516 = game:GetService("ReplicatedStorage").ItemPreviewNetwork, os.clock() + 8, 0, nil, nil, nil, nil
    while os.clock() < _o6511 and not _o6513 do
      local _o6517
      _o6507 = _o6504:FindFirstChild(_o6505)
      for _o6518, _o6519 in ipairs(_o6507 and _o6507:GetChildren() or {}) do
        if not _o6506[_o6519] then
          _o6517 = _o6519
        end
      end
      if not _o6517 and os.clock() >= _o6512 then
        _o6512 = os.clock() + 1.5
        _o6510.PreviewItem:FireServer(_o6501)
      end
      if _o6517 then
        local _o6520 = #_o6517:GetDescendants()
        if _o6517 ~= _o6514 or _o6520 ~= _o6515 then
          _o6514, _o6515, _o6516 = _o6517, _o6520, os.clock()
        elseif _o6520 > 0 and os.clock() - _o6516 >= 0.59999999999999998 then
          _o6517.Archivable = true
          for _o6521, _o6522 in ipairs(_o6517:GetDescendants()) do
            _o6522.Archivable = true
          end
          _o6513 = _o6517:Clone()
          _o6500:RecordTryOnAnchor(_o6517, _o6513)
        end
      end
      task.wait(0.10000000000000001)
    end
    _o6510.ExitPreview:FireServer()
    task.wait(0.5)
    return _o6513
  end
  function _o6399.RecordTryOnAnchor(_o6523, _o6524, _o6525, _o6526)
    _o6526 = _o6526 or game:GetService("Players").LocalPlayer.Character
    local _o6527
    for _o6528, _o6529 in ipairs(_o6524:GetDescendants()) do
      if _o6529:IsA("JointInstance") then
        for _o6530, _o6531 in ipairs({_o6529.Part0, _o6529.Part1}) do
          if _o6531 and not _o6531:IsDescendantOf(_o6524) then
            return
          end
        end
        _o6527 = _o6527 or _o6529.Part0
      end
    end
    _o6527 = _o6527 or _o6524:FindFirstChildWhichIsA("BasePart", true)
    if not (_o6527 and _o6526) then
      return
    end
    local _o6532, _o6533 = math.huge
    for _o6534, _o6535 in ipairs(_o6526:GetChildren()) do
      if _o6535:IsA("BasePart") and (_o6535.Position - _o6527.Position).Magnitude < _o6532 then
        _o6533, _o6532 = _o6535, (_o6535.Position - _o6527.Position).Magnitude
      end
    end
    if _o6533 then
      _o6525:SetAttribute("TryOnRoot", _o6527.Name)
      _o6525:SetAttribute("TryOnPart", _o6533.Name)
      _o6525:SetAttribute("TryOnOffset", _o6533.CFrame:ToObjectSpace(_o6527.CFrame))
    end
  end
  function _o6399.FormatItemColors(_o6536, _o6537, _o6538)
    local _o6539 = {}
    for _o6540, _o6541 in pairs(_o6538 or {MultiColor1 = _o6537}) do
      if typeof(_o6541) == "table" then
        _o6541 = Color3.new(_o6541[1], _o6541[2], _o6541[3])
      end
      if typeof(_o6541) == "Color3" and string.match(_o6540, "^MultiColor%d+$") then
        _o6539[_o6540] = string.format("%f, %f, %f", _o6541.R, _o6541.G, _o6541.B)
      end
    end
    return next(_o6539) and _o6539 or nil
  end
  function _o6399.PaintTryOn(_o6542, _o6543, _o6544, _o6545)
    if not _o6543 then
      return
    end
    for _o6546, _o6547 in ipairs(_o6543:GetDescendants()) do
      local _o6548 = _o6547:IsA("BasePart") and tonumber(_o6547.Name)
      local _o6549 = _o6548 and (_o6545 and _o6545["MultiColor" .. _o6548] or not _o6545 and _o6544)
      if typeof(_o6549) == "table" then
        _o6549 = Color3.new(_o6549[1], _o6549[2], _o6549[3])
      end
      if typeof(_o6549) == "Color3" then
        _o6547.Color = _o6549
      end
    end
  end
  function _o6399.WearTemplate(_o6550, _o6551, _o6552)
    local _o6553 = _o6551:Clone()
    for _o6554, _o6555 in ipairs(_o6553:GetDescendants()) do
      if _o6555:IsA("BasePart") then
        _o6555.CanCollide = false
        _o6555.CanQuery = false
        _o6555.CanTouch = false
        _o6555.Massless = true
      elseif _o6555:IsA("JointInstance") then
        for _o6556, _o6557 in ipairs({"Part0", "Part1"}) do
          local _o6558 = _o6555[_o6557]
          if _o6558 and not _o6558:IsDescendantOf(_o6553) then
            _o6555[_o6557] = _o6552:FindFirstChild(_o6558.Name, true)
          end
        end
      end
    end
    if _o6553:GetAttribute("TryOnMorph") then
      local _o6559 = {}
      for _o6560, _o6561 in ipairs(_o6553:GetChildren()) do
        local _o6562 = _o6561:IsA("BasePart") and _o6552:FindFirstChild(_o6561.Name)
        if _o6562 and _o6562:IsA("BasePart") then
          local _o6563 = Instance.new("Weld")
          _o6563.Part0 = _o6562
          _o6563.Part1 = _o6561
          _o6563.Parent = _o6561
          _o6559[_o6562] = _o6559[_o6562] or _o6562.Transparency
          _o6562.Transparency = 1
        end
      end
      _o6553.Destroying:Connect(function()
        for _o6564, _o6565 in pairs(_o6559) do
          _o6564.Transparency = _o6565
        end
      end)
    end
    local _o6566, _o6567 = _o6553:GetAttribute("TryOnRoot") and _o6553:FindFirstChild(_o6553:GetAttribute("TryOnRoot"), true), _o6553:GetAttribute("TryOnPart") and _o6552:FindFirstChild(_o6553:GetAttribute("TryOnPart"))
    if _o6566 and _o6567 then
      local _o6568 = Instance.new("Weld")
      _o6568.Part0 = _o6567
      _o6568.Part1 = _o6566
      _o6568.C0 = _o6553:GetAttribute("TryOnOffset")
      _o6568.Parent = _o6566
    end
    _o6553.Parent = _o6552
    return _o6553
  end
  function _o6399.CallAsGameScript(_o6569, _o6570, ...)
    local _o6571 = table.pack(...)
    task.spawn(function()
      if setthreadidentity then
        setthreadidentity(2)
      end
      pcall(_o6570, table.unpack(_o6571, 1, _o6571.n))
    end)
  end
  function _o6399.ClickGameButton(_o6572, _o6573, _o6574)
    for _o6575, _o6576 in ipairs(getconnections(_o6573[_o6574 or "MouseButton1Click"])) do
      if _o6576.Function then
        _o6572:CallAsGameScript(_o6576.Function)
      end
    end
  end
  function _o6399.GetScriptEnvironment(_o6577, _o6578, _o6579)
    local _o6580 = _o6578 and _o6578:FindFirstChild(_o6579)
    if not _o6580 then
      return nil
    end
    local _o6581, _o6582 = pcall(getsenv, _o6580)
    return _o6581 and _o6582 or nil
  end
  function _o6399.GetPromptPosition(_o6583, _o6584)
    local _o6585 = _o6584.Parent
    return _o6585:IsA("Attachment") and _o6585.WorldPosition or _o6585.Position
  end
  function _o6399.IsLeavingClass(_o6586)
    local _o6587 = _o6586.ClassEndedAt
    return _o6587 ~= nil and (_o6586.LastTeleportAt or 0) < _o6587 and os.clock() - _o6587 < 25
  end
  function _o6399.IsClassStarting(_o6588)
    return _o6588:GetCurrentClass():find("^Class in") ~= nil
  end
  function _o6399.IsInClass(_o6589)
    local _o6590, _o6591 = _o6589.JoinedClassAt, _o6589:GetCurrentScheduleEvent()
    local _o6592 = _o6591 ~= nil and _o6591.Done ~= true and type(_o6591.Event) == "string" and (_o6589.SchoolEventFlags[_o6591.Event] ~= nil or _o6591.Event:find("FashionShow") ~= nil)
    if _o6589:GetCurrentClass():find("^Next Class") then
      return false
    end
    return _o6592 or _o6590 ~= nil and os.clock() - _o6590 < 900
  end
  function _o6399.CanRoam(_o6593)
    local _o6594, _o6595 = Utility:GetHumanoid(), Utility:GetHumanoidRootPart()
    return _o6593:IsAlive() and _o6594 ~= nil and _o6594.WalkSpeed > 0 and _o6595 ~= nil and not _o6595.Anchored and not _o6593:IsClassStarting() and not _o6593:IsInClass() and not _o6593:IsLeavingClass()
  end
  function _o6399.IsOnClassPad(_o6596, _o6597)
    local _o6598, _o6599 = Services.Workspace:FindFirstChild("ClassTeleportBricks"), RaycastParams.new()
    if not _o6598 then
      return false
    end
    _o6599.FilterDescendantsInstances = {_o6598}
    _o6599.FilterType = Enum.RaycastFilterType.Include
    return Services.Workspace:Raycast(_o6597, Vector3.new(0, -15, 0), _o6599) ~= nil
  end
  function _o6399.IsAlive(_o6600)
    local _o6601 = Utility:GetHumanoid()
    return _o6601 ~= nil and _o6601.Health > 0 and not _o6600:IsLeavingClass()
  end
  function _o6399.CanMove(_o6602)
    local _o6603 = Utility:GetPlayer():FindFirstChild("ClientWalkSpeed")
    return _o6603 ~= nil and _o6603.Value ~= 0
  end
  function _o6399.StandUp(_o6604)
    local _o6605 = Utility:GetHumanoid()
    if _o6605 and _o6605.Sit then
      _o6605.Sit = false
      _o6605:ChangeState(Enum.HumanoidStateType.Jumping)
    end
  end
  function _o6399.GotoPosition(_o6606, _o6607, _o6608)
    local _o6609 = Utility:GetHumanoidRootPart()
    if not _o6609 then
      return nil
    end
    return Services.TweenService:Create(_o6609, TweenInfo.new((_o6609.Position - _o6607).Magnitude / _o6608, Enum.EasingStyle.Linear), {CFrame = CFrame.new(_o6607)})
  end
  function _o6399.Noclip(_o6610)
    local _o6611, _o6612 = Utility:GetCharacter(), Utility:GetHumanoidRootPart()
    if _o6611 then
      for _o6613, _o6614 in pairs(_o6611:GetDescendants()) do
        if _o6614:IsA("BasePart") and _o6614.CanCollide then
          _o6614.CanCollide = false
        end
      end
    end
    if _o6612 then
      _o6612.AssemblyLinearVelocity = Vector3.zero
    end
  end
  function _o6399.HasGroundBelow(_o6615, _o6616, _o6617)
    local _o6618 = RaycastParams.new()
    _o6618.FilterDescendantsInstances = {Utility:GetPlayer().Character}
    _o6618.FilterType = Enum.RaycastFilterType.Exclude
    _o6618.RespectCanCollide = true
    return Services.Workspace:Raycast(_o6616, Vector3.new(0, -(_o6617 or 1000), 0), _o6618) ~= nil
  end
  function _o6399.IsRaceLive(_o6619)
    local _o6620, _o6621 = _o6619.CountdownGoAt, _o6619.ClassChangedAt or 0
    if _o6619:IsLeavingClass() or _o6619:IsClassStarting() then
      return false
    end
    if _o6620 and _o6620 >= _o6621 then
      return os.clock() >= _o6620
    end
    return os.clock() - _o6621 > 30
  end
  function _o6399.GetStandingY(_o6622, _o6623)
    local _o6624 = Utility:GetPlayer().Character
    local _o6625, _o6626, _o6627 = _o6624 and _o6624:FindFirstChildOfClass("Humanoid"), _o6624 and _o6624:FindFirstChild("HumanoidRootPart"), RaycastParams.new()
    if not _o6625 or not _o6626 then
      return nil
    end
    _o6627.FilterDescendantsInstances = {_o6624}
    _o6627.FilterType = Enum.RaycastFilterType.Exclude
    _o6627.RespectCanCollide = true
    local _o6628 = Services.Workspace:Raycast(_o6623 + Vector3.new(0, 6, 0), Vector3.new(0, -40, 0), _o6627)
    return _o6628 and _o6628.Position.Y + _o6625.HipHeight + _o6626.Size.Y / 2 or nil
  end
  function _o6399.Between(_o6629, _o6630, _o6631)
    return _o6630 + math.random() * (_o6631 - _o6630)
  end
  function _o6399.SetFlying(_o6632, _o6633)
    local _o6634 = Utility:GetPlayer():FindFirstChild("FlyAllowed")
    if _o6633 and _o6634 and not _o6634.Value then
      return
    end
    local _o6635 = _o6632:GetScriptEnvironment(Utility:GetPlayerScripts(), "FlyScriptNew")
    if _o6635 and type(_o6635.fly) == "function" and _o6635.flying ~= _o6633 then
      _o6632:CallAsGameScript(_o6635.fly)
    end
  end
  function _o6399.SetTouchTeleports(_o6636, _o6637)
    for _o6638, _o6639 in pairs(Services.Workspace:GetDescendants()) do
      if _o6639.Name == "touch teleport" or _o6639.Name == "TeleportPart" then
        _o6639.CanTouch = _o6637
      end
    end
  end
  function _o6399.GetPlaceNames(_o6640)
    local _o6641 = {}
    for _o6642 in pairs(_o6640.CampusIds) do
      table.insert(_o6641, _o6642)
    end
    table.sort(_o6641)
    return _o6641
  end
  function _o6399.GetPlaceId(_o6643, _o6644)
    return _o6643.CampusIds[_o6644]
  end
  function _o6399.HopToPlace(_o6645, _o6646, _o6647)
    local _o6648 = Utility:FindBestServer(_o6646, {Method = "Random", ExcludeJobId = _o6647, MaxPages = 2})
    return pcall(function()
      if _o6648 then
        Services.TeleportService:TeleportToPlaceInstance(_o6646, _o6648, Utility:GetPlayer())
      else
        Services.TeleportService:Teleport(_o6646, Utility:GetPlayer())
      end
    end)
  end
  function _o6399.GetCurrentClass(_o6649)
    local _o6650 = Utility:GetUserInterface():FindFirstChild("RH4Classes")
    local _o6651 = _o6650 and _o6650:FindFirstChild("AnnouncementFrame")
    local _o6652 = _o6651 and _o6651:FindFirstChild("CurrentClass")
    return _o6652 and _o6652.Text or ""
  end
  function _o6399.GetNextClass(_o6653)
    return _o6653:GetCurrentClass():match("^Next Class:%s*(.+)$")
  end
  function _o6399.GetCurrentScheduleEvent(_o6654)
    local _o6655 = _o6654:GetScriptEnvironment(Utility:GetUserInterface():FindFirstChild("RH4Classes"), "ScheduleLocalScript")
    local _o6656, _o6657 = _o6655 and _o6655.ScheduleToday, Services.Lighting:GetAttribute("ActualTime")
    if type(_o6656) ~= "table" or not _o6657 then
      return nil
    end
    local _o6658, _o6659
    for _o6660, _o6661 in ipairs(_o6656) do
      if type(_o6661.Time) == "number" then
        if _o6661.Time <= _o6657 and (not _o6658 or _o6661.Time > _o6658.Time) then
          _o6658 = _o6661
        end
        if not _o6659 or _o6661.Time > _o6659.Time then
          _o6659 = _o6661
        end
      end
    end
    return _o6658 or _o6659
  end
  function _o6399.GetBusySchoolFlag(_o6662)
    local _o6663 = _o6662:GetCurrentScheduleEvent()
    return _o6663 and not _o6663.Done and not _o6662:GetNextClass() and _o6662.SchoolEventFlags[_o6663.Event]
  end
  function _o6399.IsHomeworkOpen(_o6664)
    local _o6665 = Utility:GetUserInterface():FindFirstChild("RH4Homework")
    local _o6666 = _o6665 and _o6665:FindFirstChild("WithQuest")
    return _o6666 ~= nil and _o6666.Visible
  end
  function _o6399.GetEncryptionKey(_o6667)
    local _o6668 = _o6667:GetScriptEnvironment(Utility:GetUserInterface():FindFirstChild("ArcheryClientFolder"), "ArcheryLocalScript")
    return _o6668 and _o6668.getSecurityToken and _o6668.getSecurityToken()
  end
  function _o6399.GetCardCaptcha(_o6669)
    local _o6670 = Utility:GetUserInterface():FindFirstChild("CardCaptchaGame")
    if not _o6670 or not _o6670.Enabled then
      return nil
    end
    local _o6671, _o6672 = _o6670:FindFirstChild("CaptchaGame"), _o6670:FindFirstChild("waiting")
    if not _o6671 or not _o6671.Visible or _o6672 and _o6672.Visible then
      return nil
    end
    return _o6671
  end
  local function _o6673(_o6674)
    local _o6675, _o6676 = pcall(function()
      return Services.AssetService:CreateEditableImageAsync(Content.fromUri((_o6674:gsub("&retry=%d+", ""))))
    end)
    if _o6675 then
      return true, _o6676
    end
    local _o6677 = _o6674:match("id=(%d+)") or _o6674:match("%d+")
    if not _o6677 then
      return false, _o6676
    end
    return pcall(function()
      return Services.AssetService:CreateEditableImageAsync(Content.fromUri("rbxassetid://" .. _o6677))
    end)
  end
  function _o6399.SolveCardCaptcha(_o6678, _o6679, _o6680)
    local _o6681, _o6682 = _o6673(_o6679)
    local _o6683, _o6684 = _o6673(_o6680)
    if not _o6681 or not _o6683 then
      if _o6681 then
        _o6682:Destroy()
      end
      if _o6683 then
        _o6684:Destroy()
      end
      return nil, tostring(_o6681 and _o6684 or _o6682)
    end
    local _o6685, _o6686, _o6687, _o6688, _o6689, _o6690 = _o6410(_o6682, 0, 0, _o6682.Size.X, _o6682.Size.Y), _o6684.Size.X / 5, _o6684.Size.Y / 3, math.huge, math.huge
    for _o6691 = 0, 2 do
      for _o6692 = 0, 4 do
        local _o6693, _o6694 = _o6410(_o6684, _o6692 * _o6686, _o6691 * _o6687, _o6686, _o6687), 0
        for _o6695 = 1, #_o6693 do
          _o6694 = _o6694 + (_o6693[_o6695] - _o6685[_o6695]) ^ 2
        end
        local _o6696 = math.sqrt(_o6694 / #_o6693)
        if _o6696 < _o6688 then
          _o6690, _o6688, _o6689 = _o6691 * 5 + _o6692 + 1, _o6696, _o6688
        elseif _o6696 < _o6689 then
          _o6689 = _o6696
        end
      end
    end
    _o6682:Destroy()
    _o6684:Destroy()
    return _o6690, _o6688, _o6689
  end
  function _o6399.AnnounceGamePass(_o6697, _o6698)
    for _o6699, _o6700 in ipairs(getconnections(Services.ReplicatedStorage.GamePasses.HasPass.GotPass.OnClientEvent)) do
      if _o6700.Function then
        _o6697:CallAsGameScript(_o6700.Function, _o6698)
      end
    end
  end
  function _o6399.ReadFlySpeedSlider(_o6701, _o6702)
    local _o6703 = tonumber(_o6702.Frame.Bar.Slider.Text.Text:match("%d+"))
    return _o6703 and math.floor(_o6703 / 100 * 45 + 0.5)
  end
  function _o6399.FindDiamonds(_o6704)
    local _o6705, _o6706 = Services.Workspace:FindFirstChild("CollectibleDiamonds"), {}
    if not _o6705 then
      return _o6706
    end
    for _o6707, _o6708 in pairs(_o6705:GetChildren()) do
      if _o6708:IsA("BasePart") then
        table.insert(_o6706, _o6708)
      end
    end
    return _o6706
  end
  function _o6399.GetClosestDiamond(_o6709, _o6710, _o6711)
    local _o6712, _o6713 = math.huge
    for _o6714, _o6715 in ipairs(_o6709:FindDiamonds()) do
      local _o6716 = (_o6715.Position - _o6710).Magnitude
      if not _o6711[_o6715] and _o6716 < _o6712 then
        _o6713, _o6712 = _o6715, _o6716
      end
    end
    return _o6713
  end
  function _o6399.GetDiamondCounter(_o6717)
    local _o6718 = Utility:GetUserInterface():FindFirstChild("RH4Classes")
    local _o6719 = _o6718 and _o6718:FindFirstChild("MaxDiamondPickUpCounter", true)
    if not _o6719 or not _o6719.Visible then
      return nil
    end
    local _o6720, _o6721 = _o6719.DiamondCounter.Text:match("(%d+)%s*/%s*(%d+)")
    return tonumber(_o6720), tonumber(_o6721)
  end
  function _o6399.GetDiamondBalance(_o6722)
    local _o6723 = Utility:GetUserInterface():FindFirstChild("HUD")
    local _o6724 = _o6723 and _o6723:FindFirstChild("DiamondAmount", true)
    local _o6725 = _o6724 and tonumber((_o6724.Text:gsub(",", "")))
    return _o6725 and math.floor(_o6725) or nil
  end
  function _o6399.GetOwnedHalos(_o6726)
    local _o6727 = Services.ReplicatedStorage:FindFirstChild("Inventory")
    if not _o6727 then
      return nil
    end
    if not _o6726.HaloNames then
      local _o6728, _o6729 = pcall(_o6727.GetDetailedAssets.InvokeServer, _o6727.GetDetailedAssets)
      if not _o6728 or type(_o6729) ~= "table" then
        return nil
      end
      local _o6730 = {}
      for _o6731, _o6732 in pairs(_o6729) do
        if type(_o6732) == "table" and _o6732.Subfolder == "Halos" then
          _o6730[_o6731] = true
        end
      end
      _o6726.HaloNames = _o6730
    end
    local _o6733, _o6734 = pcall(_o6727.GetItemQuantities.InvokeServer, _o6727.GetItemQuantities)
    if not _o6733 or type(_o6734) ~= "table" then
      return nil
    end
    local _o6735 = {}
    for _o6736 in pairs(_o6726.HaloNames) do
      local _o6737 = tonumber(_o6734[_o6736])
      if _o6737 and _o6737 > 0 then
        _o6735[_o6736] = math.floor(_o6737)
      end
    end
    return _o6735
  end
  function _o6399.IsFullBag(_o6738)
    local _o6739, _o6740 = _o6738:GetDiamondCounter()
    return _o6739 ~= nil and _o6740 ~= nil and _o6739 >= _o6740
  end
  function _o6399.GetTreasureChestCache(_o6741)
    return _o6400("CreateTreasureChest", function(_o6742)
      return type(_o6742) == "table"
    end) or {}
  end
  function _o6399.GetDisabledTreasureChests(_o6743, _o6744)
    return _o6400("ClientDisabledChestsUpdate", function(_o6745)
      return type(_o6745) == "table" and _o6745 ~= _o6744
    end) or {}
  end
  function _o6399.GetOpenableChests(_o6746, _o6747, _o6748, _o6749)
    local _o6750 = _o6746:GetTreasureChestCache()
    local _o6751, _o6752 = _o6746:GetDisabledTreasureChests(_o6750), {}
    for _o6753, _o6754 in pairs(_o6750) do
      local _o6755 = typeof(_o6754.CFrame) == "CFrame" and (_o6754.CFrame.Position - _o6747).Magnitude
      if _o6755 and _o6755 <= _o6748 and not _o6754.Opened and not table.find(_o6751, _o6753) and not table.find(_o6751, tostring(_o6753)) and not _o6749[_o6753] then
        table.insert(_o6752, {Name = _o6753, Data = _o6754, Distance = _o6755})
      end
    end
    table.sort(_o6752, function(_o6756, _o6757)
      return _o6756.Distance < _o6757.Distance
    end)
    return _o6752
  end
  function _o6399.OpenTreasureChest(_o6758, _o6759, _o6760)
    local _o6761 = Services.ReplicatedStorage.TreasureChestEventsv2
    local _o6762, _o6763 = pcall(function()
      return _o6761.OpenTreasureChest:InvokeServer(_o6759, tostring(_o6760.SundayMidnight or ""))
    end)
    if _o6762 and _o6763 then
      _o6761.DisplayPrizes:FireServer()
    end
    return _o6762 and _o6763
  end
  function _o6399.GetChestESPEntries(_o6764)
    local _o6765 = {}
    for _o6766, _o6767 in ipairs(_o6764:GetOpenableChests(Vector3.zero, math.huge, {})) do
      table.insert(_o6765, {Key = "Chest" .. tostring(_o6767.Name), Name = tostring(_o6767.Data.DisplayText or _o6767.Name), Position = _o6767.Data.CFrame.Position})
    end
    return _o6765
  end
  function _o6399.GetCandyBowls(_o6768)
    return Services.CollectionService:GetTagged("HalloweenEventCandyBowls")
  end
  function _o6399.GetCandyBowlId(_o6769, _o6770)
    local _o6771 = _o6770:FindFirstChild("CandyBowl")
    return _o6771 and _o6771.Value
  end
  function _o6399.GetCandyBowlClickRemote(_o6772, _o6773)
    local _o6774 = Services.ReplicatedStorage:FindFirstChild("FakeClickDetector")
    local _o6775 = _o6774 and _o6774:FindFirstChild("ParentRefs")
    if not _o6775 then
      return nil
    end
    for _o6776, _o6777 in pairs(_o6775:GetChildren()) do
      if _o6777:IsA("ObjectValue") and _o6777.Value == _o6773 then
        return _o6777:FindFirstChild("Clicked", true)
      end
    end
    return nil
  end
  function _o6399.GetCandyBowlCooldowns(_o6778)
    local _o6779, _o6780 = Utility:GetPlayerScripts():FindFirstChild("CandyBowlsLocal"), Services.ReplicatedStorage:FindFirstChild("TrickorTreat")
    local _o6781 = _o6780 and _o6780:FindFirstChild("UpdateCandyBowlCooldowns")
    if not _o6779 or not _o6781 then
      return {}
    end
    for _o6782, _o6783 in pairs(getconnections(_o6781.OnClientEvent)) do
      local _o6784 = _o6783.Function
      local _o6785, _o6786 = pcall(function()
        return getfenv(_o6784).script
      end)
      if _o6784 and _o6785 and _o6786 == _o6779 then
        for _o6787, _o6788 in pairs(debug.getupvalues(_o6784)) do
          if type(_o6788) == "table" then
            return _o6788
          end
        end
      end
    end
    return {}
  end
  function _o6399.GetCandyBowlESPEntries(_o6789)
    local _o6790, _o6791 = _o6789:GetCandyBowlCooldowns(), {}
    for _o6792, _o6793 in ipairs(_o6789:GetCandyBowls()) do
      local _o6794 = _o6789:GetCandyBowlId(_o6793)
      if _o6794 then
        local _o6795 = (_o6790[_o6794] or 0) - os.time()
        table.insert(_o6791, {Key = "Bowl" .. _o6792 .. _o6794, Name = _o6795 > 0 and string.format("Candy Bowl (%dm)", math.ceil(_o6795 / 60)) or "Candy Bowl (Ready)", Position = _o6793:GetPivot().Position})
      end
    end
    return _o6791
  end
  function _o6399.GetFountainHaloChoice(_o6796, _o6797)
    local _o6798 = string.lower(_o6797)
    for _o6799, _o6800 in pairs(_o6796.FountainHaloChoices) do
      if string.find(_o6798, _o6799, 1, true) then
        return _o6800, _o6799
      end
    end
    return nil
  end
  function _o6399.GetFountainStep(_o6801, _o6802, _o6803)
    local _o6804 = _o6802.BlinkyEffect:FindFirstChild("CanvasGroup")
    if _o6802.Results.Visible then
      return "Results", _o6802.Results.continuebutton
    elseif _o6802.ComeBackLater.Visible then
      return "ComeBackLater", _o6802.ComeBackLater.Close
    elseif _o6802.Ending.Visible then
      return "Ending", _o6802.Ending.continuebutton
    elseif _o6802.StorySelection.Visible and _o6802.StorySelection.GroupTransparency < 0.5 then
      return "Choice", _o6802.StorySelection["Option" .. _o6803].Button
    elseif _o6802.Intro.Visible then
      return "Intro", _o6802.Intro.continuebutton
    elseif _o6802.BlinkyEffect.Visible and _o6804 and _o6804.ImageButton.TextLabel.TextTransparency < 0.5 then
      return "Wish", _o6804.ImageButton
    elseif _o6802.WishIntro.Visible and _o6802.WishIntro.Buttons.Visible then
      return "Prompt", _o6802.WishIntro.Buttons.Wish
    end
    return nil
  end
  function _o6399.GetLockerClickRemote(_o6805, _o6806)
    local _o6807 = Services.ReplicatedStorage:FindFirstChild("FakeClickDetector")
    local _o6808, _o6809, _o6810, _o6811 = _o6807 and _o6807:FindFirstChild("ParentRefs"), math.huge
    if not _o6808 or not _o6806 then
      return nil
    end
    for _o6812, _o6813 in pairs(_o6808:GetChildren()) do
      local _o6814 = _o6813:IsA("ObjectValue") and _o6813.Value
      local _o6815 = _o6814 and _o6814:IsA("BasePart") and _o6814:FindFirstAncestor("LockerSpawn") and _o6813:FindFirstChild("Clicked", true)
      local _o6816 = _o6815 and (_o6814.Position - _o6806).Magnitude
      if _o6816 and _o6816 < _o6809 then
        _o6810, _o6811, _o6809 = _o6815, _o6814.Position, _o6816
      end
    end
    return _o6810, _o6811, _o6809
  end
  function _o6399.IsLockerCombinationOpen(_o6817)
    local _o6818 = Utility:GetUserInterface():FindFirstChild("Locker")
    local _o6819 = _o6818 and _o6818:FindFirstChild("LockerCombination")
    return _o6819 ~= nil and _o6819.Visible
  end
  function _o6399.GetHomeworkDirection(_o6820, _o6821)
    for _o6822, _o6823 in pairs(debug.getupvalues(_o6821)) do
      if type(_o6823) == "table" and _o6820.HomeworkDirections[_o6823[1]] then
        return _o6823[1]
      end
    end
    return nil
  end
  function _o6399.GetStudyState(_o6824, _o6825)
    local _o6826, _o6827, _o6828 = {}
    for _o6829, _o6830 in pairs(debug.getupvalues(_o6825.RestartSameRound)) do
      if type(_o6830) == "table" then
        _o6827 = _o6830
      elseif type(_o6830) == "string" then
        _o6828 = _o6830
      end
    end
    for _o6831, _o6832 in pairs(debug.getupvalues(_o6825.Ready)) do
      if type(_o6832) == "table" then
        _o6826 = _o6832
      end
    end
    return _o6827, _o6828, _o6826
  end
  function _o6399.GetTypingKeys(_o6833, _o6834)
    local _o6835 = {}
    for _o6836, _o6837 in pairs({_o6833.TypingKeyNames[_o6834] or false, _o6834:upper(), _o6834}) do
      if _o6837 and not table.find(_o6835, _o6837) then
        table.insert(_o6835, _o6837)
      end
    end
    return _o6835
  end
  function _o6399.ChooseTypingKey(_o6838, _o6839, _o6840, _o6841)
    if _o6840[_o6839] then
      return _o6840[_o6839]
    end
    local _o6842 = _o6838:GetTypingKeys(_o6839)
    for _o6843, _o6844 in ipairs(_o6842) do
      if (_o6841[_o6839 .. _o6844] or 0) < 2 then
        return _o6844
      end
    end
    for _o6845, _o6846 in ipairs(_o6842) do
      _o6841[_o6839 .. _o6846] = nil
    end
    return _o6842[1]
  end
  function _o6399.ReadTypingLabel(_o6847, _o6848)
    local _o6849, _o6850, _o6851 = {}, {}, 1
    while _o6851 <= #_o6848 do
      local _o6852, _o6853, _o6854 = _o6848:match("^<font color=\"rgb%((%d+),[^\"]*\">(.-)</font>()", _o6851)
      if _o6852 then
        table.insert(_o6849, _o6853)
        _o6850[#_o6849] = _o6852 ~= "190"
        _o6851 = _o6854
      else
        table.insert(_o6849, _o6848:sub(_o6851, _o6851))
        _o6851 = _o6851 + 1
      end
    end
    return table.concat(_o6849), _o6850
  end
  function _o6399.GetTypingProgress(_o6855, _o6856, _o6857)
    local _o6858, _o6859 = 0
    for _o6860 = 1, #_o6856 do
      if _o6857[_o6860] == nil then
        break
      end
      _o6858 = _o6860
      if _o6857[_o6860] == false and not _o6859 then
        _o6859 = _o6860
      end
    end
    return _o6858, _o6859
  end
  function _o6399.GetCorrectlySpelledWord(_o6861, _o6862)
    local _o6863 = {}
    for _o6864, _o6865 in ipairs(_o6862) do
      task.spawn(function()
        local _o6866, _o6867 = pcall(function()
          return Utility:ExecuteHTTPGet("https://api.datamuse.com/words?sp=" .. Services.HttpService:UrlEncode(_o6865) .. "&md=f&max=1", false, 5)
        end)
        local _o6868 = _o6866 and _o6867 and _o6867:match("\"word\":\"(.-)\"") == string.lower(_o6865)
        _o6863[_o6864] = _o6868 and tonumber(_o6867:match("\"f:([%d%.]+)\"")) or 0
      end)
    end
    for _o6869 = 1, #_o6862 do
      repeat
        task.wait()
      until _o6863[_o6869]
    end
    local _o6870, _o6871 = -1
    for _o6872, _o6873 in ipairs(_o6862) do
      if _o6863[_o6872] > _o6870 then
        _o6871, _o6870 = _o6873, _o6863[_o6872]
      end
    end
    return _o6871
  end
  function _o6399.GetClosestRing(_o6874, _o6875, _o6876, _o6877)
    local _o6878, _o6879 = math.huge
    for _o6880, _o6881 in pairs(_o6875:GetChildren()) do
      local _o6882 = _o6881:FindFirstChild("1")
      if _o6882 and not _o6877[_o6881] and (_o6882.Position - _o6876).Magnitude < _o6878 then
        _o6879, _o6878 = _o6881, (_o6882.Position - _o6876).Magnitude
      end
    end
    return _o6879
  end
  function _o6399.GetBatonObstacles(_o6883, _o6884, _o6885)
    local _o6886, _o6887 = {}, _o6884 and _o6884:FindFirstChild("PoolCourse")
    if not _o6887 then
      return _o6886
    end
    for _o6888, _o6889 in ipairs(_o6887:GetDescendants()) do
      local _o6890 = false
      repeat
        if not _o6889:IsA("BasePart") then
          _o6890 = true
          break
        end
        local _o6891 = _o6889.Size.X > 100
        if _o6889.Name == "topofplatform" and math.abs(_o6889.Position.Z - _o6885) < 4 then
          table.insert(_o6886, {Kind = "Over", Part = _o6889})
        elseif _o6889.Name == "Hitbox" and _o6891 then
          table.insert(_o6886, {Kind = "Over", Part = _o6889})
        elseif _o6889.Parent.Name:match("^Net%d+$") and _o6889.CanCollide and _o6889.Transparency == 1 and _o6891 then
          table.insert(_o6886, {Kind = "Over", Part = _o6889})
        elseif _o6889.Parent.Name == "Under Net" and _o6889.CanCollide and _o6889.Size.Y > 10 and _o6891 then
          table.insert(_o6886, {Kind = "Under", Part = _o6889})
        end
        _o6890 = true
      until true
      if not _o6890 then
        break
      end
    end
    local _o6892 = _o6887:FindFirstChild("Hoops")
    for _o6893, _o6894 in ipairs(_o6892 and _o6892:GetChildren() or {}) do
      local _o6895 = {}
      for _o6896, _o6897 in ipairs(_o6894:GetDescendants()) do
        if _o6897:IsA("BasePart") and _o6897.Name == "Barrier Pieces" and _o6897.Size.X > 100 then
          table.insert(_o6895, _o6897)
        end
      end
      if #_o6895 == 2 then
        table.insert(_o6886, {Kind = "Gap", Part = _o6895[1], Other = _o6895[2]})
      end
    end
    return _o6886
  end
  function _o6399.GetBatonWaypointHeight(_o6898, _o6899)
    local _o6900 = _o6899.Part
    if _o6899.Kind == "Over" then
      return _o6900.Position.Y + _o6900.Size.Y / 2 + 3.5
    elseif _o6899.Kind == "Under" then
      return _o6900.Position.Y - _o6900.Size.Y / 2 - 3
    end
    local _o6901, _o6902 = _o6900, _o6899.Other
    if _o6901.Position.Y > _o6902.Position.Y then
      _o6901, _o6902 = _o6902, _o6901
    end
    return (_o6901.Position.Y + _o6901.Size.Y / 2 + _o6902.Position.Y - _o6902.Size.Y / 2) / 2
  end
  function _o6399.GetNextBatonWaypoint(_o6903, _o6904, _o6905, _o6906)
    local _o6907, _o6908, _o6909 = math.sign(_o6906.X - _o6905.X), math.huge
    for _o6910, _o6911 in ipairs(_o6904) do
      local _o6912 = _o6911.Part.Position.X
      local _o6913 = (_o6912 - _o6905.X) * _o6907
      if _o6911.Part.Parent and _o6913 > 1 and (_o6906.X - _o6912) * _o6907 > 0 and _o6913 < _o6908 then
        _o6909, _o6908 = _o6911, _o6913
      end
    end
    if not _o6909 then
      return _o6906
    end
    local _o6914, _o6915, _o6916, _o6917 = _o6909.Part.Position.X, -math.huge, math.huge
    for _o6918, _o6919 in ipairs(_o6904) do
      if _o6919.Part.Parent and math.abs(_o6919.Part.Position.X - _o6914) < 1 then
        local _o6920 = _o6903:GetBatonWaypointHeight(_o6919)
        if _o6919.Kind == "Gap" then
          _o6917 = _o6920
        elseif _o6919.Kind == "Under" then
          _o6916 = math.min(_o6916, _o6920)
        else
          _o6915 = math.max(_o6915, _o6920)
        end
      end
    end
    return Vector3.new(_o6914, _o6917 or _o6916 < math.huge and _o6916 or _o6915, _o6906.Z)
  end
  function _o6399.GetBatonPathLength(_o6921, _o6922, _o6923, _o6924)
    local _o6925, _o6926 = _o6923, 0
    for _o6927 = 1, 50 do
      local _o6928 = _o6921:GetNextBatonWaypoint(_o6922, _o6925, _o6924)
      _o6926 = _o6926 + (_o6928 - _o6925).Magnitude
      _o6925 = _o6928
      if _o6928 == _o6924 then
        break
      end
    end
    return _o6926
  end
  function _o6399.GetFlightRingData(_o6929)
    local _o6930 = _o6929:GetScriptEnvironment(Services.Workspace, "FlightMinigameLocal")
    local _o6931, _o6932 = pcall(function()
      return debug.getupvalue(_o6930.GetMaxRingGroup, 1)
    end)
    return _o6931 and type(_o6932) == "table" and type(_o6932.RandomRings) == "table" and _o6932 or nil
  end
  function _o6399.GetActiveRing(_o6933, _o6934, _o6935, _o6936, _o6937)
    if type(_o6935) ~= "table" or type(_o6935.RandomRings) ~= "table" then
      return nil
    end
    local _o6938, _o6939 = type(_o6935.GotRings) == "table" and _o6935.GotRings or {}, 0
    for _o6940 in pairs(_o6938) do
      _o6939 = math.max(_o6939, tonumber(_o6940) or 0)
    end
    _o6939 = _o6939 + (tonumber(_o6935.MaxToSpawn) or 0)
    local _o6941, _o6942, _o6943 = math.huge
    for _o6944 = 1, _o6939 do
      local _o6945 = _o6935.RandomRings[_o6944] or _o6935.RandomRings[tostring(_o6944)]
      local _o6946 = _o6945 and not _o6938[_o6944] and not _o6938[tostring(_o6944)] and _o6934:FindFirstChild(tostring(_o6944))
      local _o6947 = _o6946 and _o6946:FindFirstChild(tostring(_o6945))
      local _o6948 = _o6947 and _o6947:IsA("BasePart") and not _o6936[_o6947] and (_o6947.Position - _o6937).Magnitude
      if _o6948 and _o6948 < _o6941 then
        _o6942, _o6943, _o6941 = _o6947, _o6944, _o6948
      end
    end
    return _o6942, _o6943
  end
  function _o6399.GetBasketballTool(_o6949)
    local _o6950 = Utility:GetCharacter()
    return _o6950:FindFirstChild("Basketball") or Utility:GetUserBackpack():FindFirstChild("Basketball")
  end
  function _o6399.FindArcheryTarget(_o6951, _o6952)
    local _o6953 = Services.Workspace:FindFirstChild("ArcheryTempStorage")
    local _o6954, _o6955 = _o6953 and _o6953:FindFirstChild("Targets"), Services.Workspace.CurrentCamera
    if not _o6954 or not _o6955 then
      return nil
    end
    local _o6956 = RaycastParams.new()
    _o6956.FilterDescendantsInstances = {Utility:GetCharacter()}
    _o6956.FilterType = Enum.RaycastFilterType.Exclude
    for _o6957, _o6958 in pairs(_o6954:GetDescendants()) do
      if _o6958.Name == "layer5" and _o6958:IsA("BasePart") and _o6958.Transparency < 1 then
        if not _o6952 then
          return _o6958
        end
        local _o6959 = _o6955.CFrame.Position
        local _o6960 = Services.Workspace:Raycast(_o6959, _o6958.Position - _o6959, _o6956)
        if _o6960 and _o6960.Instance:IsDescendantOf(_o6958.Parent) then
          return _o6958
        end
      end
    end
    return nil
  end
  function _o6399.GetStackerGame(_o6961)
    local _o6962 = Utility:GetUserInterface():FindFirstChild("Locker")
    return _o6962 and _o6962:FindFirstChild("TidyTextbooksGame")
  end
  function _o6399.ReadStackerRow(_o6963, _o6964)
    local _o6965, _o6966 = 0, 0
    for _o6967, _o6968 in pairs(_o6964:GetChildren()) do
      if _o6968.Name == "Blank" then
        _o6965 = _o6965 + 1
      elseif _o6968.Name == "BookTemplate" then
        _o6966 = _o6966 + 1
      end
    end
    return _o6965 + 1, _o6966
  end
  function _o6399.ReadStackerState(_o6969, _o6970)
    local _o6971 = _o6970:FindFirstChild("Grid")
    if not _o6971 then
      return nil
    end
    for _o6972 = 13, 1, -1 do
      local _o6973, _o6974 = _o6969:ReadStackerRow(_o6971:FindFirstChild(tostring(_o6972)))
      if _o6974 > 0 then
        local _o6975, _o6976 = 1, 7
        if _o6972 > 1 then
          _o6975, _o6976 = _o6969:ReadStackerRow(_o6971:FindFirstChild(tostring(_o6972 - 1)))
        end
        return _o6972, _o6973, _o6974, _o6975, _o6976
      end
    end
    return nil
  end
  function _o6399.GetStackerOverlap(_o6977, _o6978, _o6979, _o6980, _o6981)
    return math.max(0, math.min(_o6978 + _o6979, _o6980 + _o6981) - math.max(_o6978, _o6980))
  end
  function _o6399.GetStackerMinimumOverlap(_o6982, _o6983, _o6984, _o6985)
    local _o6986 = _o6983
    for _o6987 = 1, 8 - _o6983 do
      _o6986 = math.min(_o6986, _o6982:GetStackerOverlap(_o6987, _o6983, _o6984, _o6985))
    end
    return _o6986
  end
  function _o6399.ClickStacker(_o6988, _o6989)
    local _o6990 = _o6988:GetScriptEnvironment(_o6989, "StackerMinigameLocal")
    if not _o6990 or not _o6990.handle_Click then
      return false
    end
    _o6988:CallAsGameScript(_o6990.handle_Click)
    return true
  end
  function _o6399.IsStackerCashoutReady(_o6991, _o6992)
    return _o6992.Start.Cooldown.CashoutAvailable.Visible or _o6992.GameOver.CashOutButton.Visible
  end
  function _o6399.GetFestivalObject(_o6993, _o6994)
    local _o6995 = Services.Workspace:FindFirstChild("ScriptedEveningfallObjects")
    return _o6995 and _o6995:FindFirstChild(_o6994)
  end
  function _o6399.GetFestivalPrompt(_o6996, _o6997)
    local _o6998 = _o6996:GetFestivalObject(_o6997)
    if not _o6998 then
      return nil
    end
    for _o6999, _o7000 in pairs(_o6998:GetDescendants()) do
      if _o7000:IsA("ProximityPrompt") and _o7000.Enabled then
        return _o7000
      end
    end
    return nil
  end
  function _o6399.GetTicketPrompt(_o7001)
    local _o7002 = Services.Workspace:FindFirstChild("ScriptedEveningfallObjects")
    if not _o7002 then
      return nil
    end
    for _o7003, _o7004 in pairs(_o7002:GetChildren()) do
      local _o7005 = _o7004.Name == "TicketGiverModel" and _o7004:FindFirstChildWhichIsA("ProximityPrompt", true)
      if _o7005 and _o7005.Enabled and _o7005.ActionText:find("^Claim") then
        return _o7005
      end
    end
    return nil
  end
  function _o6399.GetTickets(_o7006)
    local _o7007 = Utility:GetUserInterface():FindFirstChild("HUD")
    local _o7008 = _o7007 and _o7007.Frame:FindFirstChild("Tickets")
    local _o7009 = _o7008 and _o7008:FindFirstChild("TicketAmount")
    return _o7009 and tonumber(_o7009.Text:match("%d+")) or 0
  end
  function _o6399.GetPromptTicketCost(_o7010, _o7011)
    return tonumber(_o7011.ActionText:match("(%d+) tix")) or 0
  end
  function _o6399.TriggerPrompt(_o7012, _o7013)
    local _o7014 = Utility:GetHumanoidRootPart()
    _o7014.CFrame = CFrame.new(_o7012:GetPromptPosition(_o7013) + Vector3.new(0, 2, 0))
    _o7014.AssemblyLinearVelocity = Vector3.zero
    task.wait(_o7012:Between(0.5, 1.1000000000000001))
    pcall(fireproximityprompt, _o7013)
    task.wait(_o7012:Between(0.59999999999999998, 1.2))
  end
  function _o6399.GetLeafVacuum(_o7015)
    return Utility:GetCharacter():FindFirstChild("Leaf Vacuum") or Utility:GetUserBackpack():FindFirstChild("Leaf Vacuum")
  end
  function _o6399.GetVacuumableLeaves(_o7016)
    local _o7017, _o7018 = _o7016:GetFestivalObject("VacuumableLeaves"), {}
    if not _o7017 then
      return _o7018
    end
    for _o7019, _o7020 in pairs(_o7017:GetChildren()) do
      if _o7020:IsA("BasePart") and _o7020:GetAttribute("UniqueID") and not _o7020:GetAttribute("Grabbed") then
        table.insert(_o7018, _o7020)
      end
    end
    return _o7018
  end
  function _o6399.GetPickableApples(_o7021)
    local _o7022 = _o7021:GetFestivalObject("ApplePickingGame")
    local _o7023, _o7024 = _o7022 and _o7022:FindFirstChild("Folder"), {}
    if not _o7023 then
      return _o7024
    end
    for _o7025, _o7026 in pairs(_o7023:GetChildren()) do
      if _o7026:IsA("BasePart") and _o7026:FindFirstChildWhichIsA("TouchTransmitter") then
        table.insert(_o7024, _o7026)
      end
    end
    return _o7024
  end
  function _o6399.GetBiggestPumpkin(_o7027)
    local _o7028, _o7029, _o7030 = Services.Workspace:FindFirstChild("GeneratedPumpkins"), 0
    if not _o7028 then
      return nil
    end
    for _o7031, _o7032 in pairs(_o7028:GetChildren()) do
      local _o7033 = _o7032:FindFirstChild("Pumpkin")
      if _o7033 and _o7033.Size.Magnitude > _o7029 then
        _o7030, _o7029 = _o7032, _o7033.Size.Magnitude
      end
    end
    return _o7030
  end
  function _o6399.GetClickRange(_o7034, _o7035)
    local _o7036 = _o7035 and _o7035.Parent and _o7035.Parent:FindFirstChild("MaxActivationDistance")
    return _o7036 and _o7036.Value or 32
  end
  function _o6399.GetClickStandPosition(_o7037, _o7038, _o7039)
    local _o7040, _o7041 = Utility:GetHumanoidRootPart(), _o7037:GetClickRange(_o7038) * 0.59999999999999998
    if not _o7040 or (_o7040.Position - _o7039).Magnitude <= _o7041 then
      return nil
    end
    local _o7042, _o7043 = (_o7040.Position - _o7039) * Vector3.new(1, 0, 1), math.clamp(_o7040.Position.Y - _o7039.Y, -_o7041 * 0.5, _o7041 * 0.5)
    local _o7044 = _o7042.Magnitude > 0.10000000000000001 and _o7042.Unit or Vector3.new(1, 0, 0)
    return _o7039 + Vector3.new(0, _o7043, 0) + _o7044 * _o7041 * _o7037:Between(0.29999999999999999, 0.59999999999999998)
  end
  function _o6399.GetFakeClickRemote(_o7045, _o7046)
    local _o7047 = Services.ReplicatedStorage:FindFirstChild("FakeClickDetector")
    local _o7048 = _o7047 and _o7047:FindFirstChild("ParentRefs")
    if not _o7048 then
      return nil
    end
    for _o7049, _o7050 in pairs(_o7048:GetChildren()) do
      if _o7050:IsA("ObjectValue") and _o7050.Value == _o7046 then
        return _o7050:FindFirstChild("Clicked", true)
      end
    end
    return nil
  end
  function _o6399.GetPumpkinScalePrompt(_o7051)
    local _o7052 = Services.Workspace:FindFirstChild("PumpkinSizeGame")
    local _o7053 = _o7052 and _o7052:FindFirstChild("ReturnStations")
    if not _o7053 then
      return nil
    end
    for _o7054, _o7055 in pairs(_o7053:GetChildren()) do
      local _o7056 = _o7055:FindFirstChildWhichIsA("ProximityPrompt", true)
      if _o7056 and _o7056.Enabled then
        return _o7056
      end
    end
    return nil
  end
  function _o6399.IsInsideCornMaze(_o7057, _o7058)
    local _o7059 = _o7057:GetFestivalObject("CornMaze")
    local _o7060 = _o7059 and _o7059:FindFirstChild("PlayRegion")
    if not _o7060 then
      return false
    end
    local _o7061 = _o7060.CFrame:PointToObjectSpace(_o7058)
    return math.abs(_o7061.X) <= _o7060.Size.X / 2 and math.abs(_o7061.Z) <= _o7060.Size.Z / 2
  end
  function _o6399.GetWitchesFlightCandies(_o7062, _o7063)
    local _o7064, _o7065 = false, {}
    for _o7066, _o7067 in pairs(debug.getupvalues(_o7063.CandyTouch)) do
      if type(_o7067) == "boolean" then
        _o7064 = _o7067
      elseif type(_o7067) == "table" then
        _o7065 = _o7067
      end
    end
    return _o7064, _o7065
  end
  function _o6399.GetClosestChair(_o7068, _o7069)
    local _o7070, _o7071 = math.huge
    for _o7072, _o7073 in pairs(Services.Workspace:GetChildren()) do
      if _o7073:IsA("Model") and string.find(_o7073.Name, "Chair") and not _o7073:FindFirstChild("TimeOutChair") then
        for _o7074, _o7075 in pairs(_o7073:GetDescendants()) do
          if _o7075:IsA("Seat") and not _o7075.Occupant and (_o7075.Position - _o7069).Magnitude < _o7070 then
            _o7071, _o7070 = _o7075, (_o7075.Position - _o7069).Magnitude
          end
        end
      end
    end
    return _o7071
  end
  function _o6399.GetMorningBathroom(_o7076)
    return Services.Workspace:FindFirstChild("MorningBathroom")
  end
  function _o6399.GetMorningBathroomPosition(_o7077)
    local _o7078 = _o7077:GetMorningBathroom()
    local _o7079 = _o7078 and _o7078:FindFirstChild("Angelic Donut Box")
    return _o7079 and _o7079:GetPivot().Position
  end
  function _o6399.GetMorningPrompt(_o7080, _o7081, _o7082)
    local _o7083 = _o7080:GetMorningBathroom()
    if not _o7083 then
      return nil
    end
    for _o7084, _o7085 in pairs(_o7083:GetDescendants()) do
      if _o7085:IsA("ProximityPrompt") and _o7085.Enabled and string.find(_o7085.ActionText, _o7081, 1, true) and (not _o7082 or _o7085.ObjectText == _o7082) then
        return _o7085
      end
    end
    return nil
  end
  function _o6399.IsOwnLaundry(_o7086, _o7087)
    local _o7088 = Utility:GetPlayer().Name .. "'s Laundry"
    for _o7089, _o7090 in pairs(_o7087:GetDescendants()) do
      if _o7090:IsA("TextLabel") and _o7090.Text == _o7088 then
        return true
      end
    end
    return false
  end
  function _o6399.GetLaundryPrompt(_o7091, _o7092, _o7093, _o7094)
    local _o7095 = _o7091:GetMorningBathroom()
    if not _o7095 then
      return nil
    end
    for _o7096, _o7097 in pairs(_o7095:GetDescendants()) do
      if _o7097:IsA("Model") and _o7097.Name == _o7092 and (not _o7094 or _o7091:IsOwnLaundry(_o7097)) then
        for _o7098, _o7099 in pairs(_o7097:GetDescendants()) do
          if _o7099:IsA("ProximityPrompt") and _o7099.Enabled and _o7099.ActionText == _o7093 then
            return _o7099
          end
        end
      end
    end
    return nil
  end
  function _o6399.GetMorningToolGiver(_o7100, _o7101)
    local _o7102 = _o7100:GetMorningBathroom()
    if not _o7102 then
      return nil
    end
    for _o7103, _o7104 in pairs(_o7102:GetDescendants()) do
      if _o7104:IsA("BasePart") and _o7104.Name == "ToolGiver" then
        local _o7105 = _o7101 == "Toothbrush" and _o7104.Parent.Name == "Model" and _o7104:FindFirstAncestor("CounterSinkModel")
        local _o7106 = _o7105
        if not _o7106 and _o7101 ~= "Toothbrush" then
          for _o7107, _o7108 in pairs(_o7104:GetChildren()) do
            if _o7108:IsA("Script") and string.find(_o7108.Name, _o7101, 1, true) then
              _o7106 = true
            end
          end
        end
        if _o7106 and _o7100:GetFakeClickRemote(_o7104) then
          return _o7104
        end
      end
    end
    return nil
  end
  function _o6399.GetToiletSeat(_o7109)
    local _o7110 = _o7109:GetMorningBathroom()
    if not _o7110 then
      return nil
    end
    for _o7111, _o7112 in pairs(_o7110:GetDescendants()) do
      if _o7112:IsA("Seat") and _o7112.Name == "toiletseat" and not _o7112.Occupant then
        return _o7112
      end
    end
    return nil
  end
  function _o6399.GetShowerPosition(_o7113)
    local _o7114 = Services.Workspace:FindFirstChild("ScriptedShower")
    local _o7115 = _o7114 and _o7114:FindFirstChild("ShowerSoap")
    local _o7116 = _o7115 and _o7115:FindFirstChildWhichIsA("ClickDetector", true)
    local _o7117 = _o7116 and _o7116.Parent
    if not _o7117 then
      return nil
    end
    return _o7117:IsA("BasePart") and _o7117.Position or _o7117:GetPivot().Position
  end
  return _o6399
end
_o5561["Games/Royale High/Loader.lua"] = function(...)
  return function(_o7118)
    local _o7119 = {MainTabGroup = _o7118:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o7118:TabGroup({Name = "Player"}), ThirdTabGroup = _o7118:TabGroup({Name = "Universal"}), FourthTabGroup = _o7118:TabGroup({Name = "Utilities"}), FifthTabGroup = _o7118:TabGroup({Name = "Settings"})}
    local _o7120 = {AutoFarm = _o7119.MainTabGroup:Tab({Name = "Auto Farm", Image = "rbxassetid://10723396000"}), Classes = _o7119.MainTabGroup:Tab({Name = "Classes", Image = "rbxassetid://100298199422092"}), Minigames = _o7119.MainTabGroup:Tab({Name = "Minigames", Image = "rbxassetid://10723343321"}), Player = _o7119.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o7119.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o7119.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Universal = _o7119.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o7119.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o7119.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o7119.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o7119.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o7119.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o7119.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o7121 = {["Diamond Farm"] = _o7120.AutoFarm:Section({Side = "Left"}), ["Daily Rewards"] = _o7120.AutoFarm:Section({Side = "Left"}), ["Auto Collect Chests"] = _o7120.AutoFarm:Section({Side = "Right"}), ["Auto Collect Candy"] = _o7120.AutoFarm:Section({Side = "Right"}), ["Card Captcha"] = _o7120.AutoFarm:Section({Side = "Right"}), ["Class Schedule"] = _o7120.Classes:Section({Side = "Left"}), ["Academic Classes"] = _o7120.Classes:Section({Side = "Left"}), ["Physical Classes"] = _o7120.Classes:Section({Side = "Right"}), ["Falling Leaves Festival"] = _o7120.Minigames:Section({Side = "Left"}), ["Auto Stack Farm"] = _o7120.Minigames:Section({Side = "Left"}), ["Auto Win Rainy Days"] = _o7120.Minigames:Section({Side = "Right"}), ["Gamepass Spoofer"] = _o7120.Minigames:Section({Side = "Right"}), ["Item Spawner"] = _o7120.Minigames:Section({Side = "Right"}), ["Client Movement"] = _o7120.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o7120.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o7120.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Game Teleports"] = _o7120.Teleport:Section({Side = "Left"}), ["Teleports"] = _o7120.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o7120.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Extrasensory Perception"] = _o7120.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Perception Options"] = _o7120.Visuals:Section({Side = "Left"}), ["Camera Modifications"] = _o7120.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Core Visuals"] = _o7120.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o7120.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Player Flinging"] = _o7120.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o7120.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o7120.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o7120.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o7120.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o7120.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o7120.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o7120.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o7120.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o7120.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o7120.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o7120.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o7120.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o7120.Server:Section({Side = "Left"}), ["Server Information"] = _o7120.Server:Section({Side = "Left"}), ["Player Information"] = _o7120.Server:Section({Side = "Left"}), ["Staff Watch"] = _o7120.Server:Section({Side = "Right"}), ["Server Logs"] = _o7120.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o7120.Server:Section({Side = "Right"}), ["Developer Mode"] = _o7120.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o7120.Debug:Section({Side = "Right"}), ["Log Reports"] = _o7120.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o7120.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o7120.Settings:Section({Side = "Right"})}
    return {TabGroups = _o7119, AvailableTabs = _o7120, Sections = _o7121}
  end
end
_o5561["Games/Royale High/Pre.lua"] = function(...)
  getgenv().RHLibrary = require("Games/Royale High/Library/RHLibrary.lua")
  RHLibrary.ClassChangedAt = os.clock()
  task.spawn(function()
    local function _o7122()
      RHLibrary.CountdownGoAt = os.clock() + 3 + RHLibrary:Between(0.20000000000000001, 0.59999999999999998)
    end
    local _o7123, _o7124 = Services.ReplicatedStorage:WaitForChild("RH4Countdown", 30), Services.ReplicatedStorage:WaitForChild("RH4ScheduleRemote", 30)
    local _o7125, _o7126 = _o7124 and _o7124:WaitForChild("Countdown", 30), Utility:GetUserInterface():WaitForChild("RH4Classes", 30)
    local _o7127 = _o7126 and _o7126:WaitForChild("AnnouncementFrame", 30)
    local _o7128, _o7129, _o7130 = _o7127 and _o7127:WaitForChild("CurrentClass", 30), _o7126 and _o7126:WaitForChild("Countdown", 30), Services.ReplicatedStorage:WaitForChild("ClassResults", 30)
    if _o7130 then
      Maid.RaceClassResults = _o7130.OnClientEvent:Connect(function()
        RHLibrary.ClassEndedAt = os.clock()
      end)
    end
    if _o7123 then
      Maid.RaceCountdown = _o7123.OnClientEvent:Connect(function(_o7131)
        if _o7131 then
          _o7122()
        end
      end)
    end
    if _o7125 then
      Maid.RaceScheduleCountdown = _o7125.OnClientEvent:Connect(_o7122)
    end
    if _o7129 then
      Maid.RaceCountdownFrame = _o7129:GetPropertyChangedSignal("Visible"):Connect(function()
        if _o7129.Visible and not (RHLibrary.CountdownGoAt and os.clock() < RHLibrary.CountdownGoAt) then
          _o7122()
        end
      end)
    end
    if _o7128 then
      Maid.RaceClassChanged = _o7128:GetPropertyChangedSignal("Text"):Connect(function()
        RHLibrary.ClassChangedAt = os.clock()
      end)
    end
  end)
  local _o7132
  Maid.StreamGuard = Services.RunService.Heartbeat:Connect(function()
    local _o7133 = Utility:GetPlayer().Character
    local _o7134 = _o7133 and _o7133:FindFirstChild("HumanoidRootPart")
    if not _o7134 then
      _o7132 = nil
      return
    end
    local _o7135 = _o7134.Position
    local _o7136, _o7137 = _o7132 and (_o7135 - _o7132).Magnitude > 40, _o7132
    _o7132 = _o7135
    if _o7136 then
      RHLibrary.LastTeleportAt = os.clock()
      if RHLibrary:IsOnClassPad(_o7135) then
        RHLibrary.JoinedClassAt = os.clock()
      elseif RHLibrary.JoinedClassAt and RHLibrary.ClassEndedAt and RHLibrary.ClassEndedAt > RHLibrary.JoinedClassAt then
        RHLibrary.JoinedClassAt = nil
      end
    end
    if not _o7136 or _o7134.Anchored or Services.Workspace.Gravity == 0 or RHLibrary:HasGroundBelow(_o7135, 12) then
      return
    end
    _o7134.Anchored = true
    _o7134.AssemblyLinearVelocity = Vector3.zero
    task.spawn(function()
      pcall(function()
        Utility:GetPlayer():RequestStreamAroundAsync(_o7135, 5)
      end)
      local _o7138 = os.clock() + 5
      while _o7134.Parent and not RHLibrary:HasGroundBelow(_o7134.Position, 12) and os.clock() < _o7138 do
        task.wait(0.10000000000000001)
      end
      if _o7134.Parent and not RHLibrary:HasGroundBelow(_o7134.Position, 12) and _o7137 then
        warn("[Nonomy] No floor loaded after a teleport, moved back to where it came from")
        _o7134.CFrame = CFrame.new(_o7137)
        _o7134.AssemblyLinearVelocity = Vector3.zero
      end
      _o7134.Anchored = false
    end)
  end)
  task.spawn(function()
    local _o7139 = Utility:GetPlayerScripts():WaitForChild("ErrorLogClient", 30)
    if _o7139 then
      pcall(function()
        getsenv(_o7139).process = function()
        end
      end)
    end
  end)
  task.spawn(function()
    local _o7140 = Services.ReplicatedStorage:WaitForChild("RoMirror", 30)
    local _o7141, _o7142 = _o7140 and _o7140:WaitForChild("Errors", 30), os.clock() + 30
    while _o7141 and getconnections and os.clock() < _o7142 do
      local _o7143 = false
      for _o7144, _o7145 in pairs(getconnections(Services.ScriptContext.Error)) do
        pcall(function()
          if _o7145.Enabled and _o7145.Function and getfenv(_o7145.Function).script == _o7141 then
            _o7145:Disable()
            _o7143 = true
          end
        end)
      end
      if _o7143 then
        break
      end
      task.wait(1)
    end
  end)
end
if type(_o5559) == "function" then
  _o5559(_o5561, _o5560, _o5562, _o5563)
end
return true
