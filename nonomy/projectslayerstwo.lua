local _o7782 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o7783 = {}
local _o7784 = {}
local _o7785 = {["Games/Project Slayers/Features/Auto Dungeon.lua"] = "Auto Dungeon", ["Games/Project Slayers/Features/Auto Farm Levels.lua"] = "Auto Farm Levels", ["Games/Project Slayers/Features/Auto Fish.lua"] = "Auto Fish", ["Games/Project Slayers/Features/Auto Loot.lua"] = "Auto Loot", ["Games/Project Slayers/Features/Auto Trainee.lua"] = "Auto Trainee", ["Games/Project Slayers/Features/Character Enhancements.lua"] = "Character Enhancements", ["Games/Project Slayers/Features/Clan Spinner.lua"] = "Clan Spinner", ["Games/Project Slayers/Features/Combat Enhancements.lua"] = "Combat Enhancements", ["Games/Project Slayers/Features/Enemy Farming.lua"] = "Enemy Farming", ["Games/Project Slayers/Features/Environment Enhancements.lua"] = "Environment Enhancements", ["Games/Project Slayers/Features/Event Notify.lua"] = "Event Notify", ["Games/Project Slayers/Features/Game Teleports.lua"] = "Game Teleports", ["Games/Project Slayers/Features/Hit Aura.lua"] = "Hit Aura", ["Games/Project Slayers/Features/Perception Options.lua"] = "Perception Options", ["Games/Project Slayers/Features/Player Info.lua"] = "Player Info", ["Games/Project Slayers/Features/Spoof Buffs.lua"] = "Spoof Buffs"}
local _o7786 = {["Games/Project Slayers/Features/Auto Dungeon.lua"] = {}, ["Games/Project Slayers/Features/Auto Farm Levels.lua"] = {}, ["Games/Project Slayers/Features/Auto Fish.lua"] = {"hookfunction"}, ["Games/Project Slayers/Features/Auto Loot.lua"] = {}, ["Games/Project Slayers/Features/Auto Trainee.lua"] = {"fireproximityprompt"}, ["Games/Project Slayers/Features/Character Enhancements.lua"] = {}, ["Games/Project Slayers/Features/Clan Spinner.lua"] = {}, ["Games/Project Slayers/Features/Combat Enhancements.lua"] = {}, ["Games/Project Slayers/Features/Enemy Farming.lua"] = {}, ["Games/Project Slayers/Features/Environment Enhancements.lua"] = {}, ["Games/Project Slayers/Features/Event Notify.lua"] = {}, ["Games/Project Slayers/Features/Game Teleports.lua"] = {}, ["Games/Project Slayers/Features/Hit Aura.lua"] = {}, ["Games/Project Slayers/Features/Perception Options.lua"] = {}, ["Games/Project Slayers/Features/Player Info.lua"] = {}, ["Games/Project Slayers/Features/Spoof Buffs.lua"] = {}}
_o7784["Games/Project Slayers/Addons/AutoFarmAddon.lua"] = function(...)
  local _o7787, _o7788, _o7789, _o7790, _o7791, _o7792, _o7793, _o7794, _o7795, _o7796, _o7797, _o7798, _o7799, _o7800, _o7801, _o7802, _o7803, _o7804, _o7805, _o7806, _o7807, _o7808, _o7809, _o7810, _o7811, _o7812, _o7813, _o7814, _o7815 = {Mode = "Nearest"}, nil, 0, 0, false, 0, 0, 0, {}, {Name = nil, Since = 0, Last = 0}, 0, 0, 0, 0, 0, {}, nil, nil, nil, {}, 0, setmetatable({}, {__mode = "k"}), false, 0, false, setmetatable({}, {__mode = "k"}), nil, setmetatable({}, {__mode = "k"}), {Time = 0, Result = false}
  local function _o7816()
    return NonomyLibrary:ReturnFeatures()
  end
  local function _o7817()
    local _o7818 = _o7816()
    if _o7787.Mode == "Dungeon" then
      return Vector3.new(_o7818["Dungeon_Farm_X_Offset"]:GetValue(), _o7818["Dungeon_Farm_Y_Offset"]:GetValue(), _o7818["Dungeon_Farm_Z_Offset"]:GetValue()), _o7818["Dungeon_Orient_To_Enemy"].State
    end
    if _o7787.Mode == "Quest" then
      return Vector3.new(_o7818["Quest_Farm_X_Offset"]:GetValue(), _o7818["Quest_Farm_Y_Offset"]:GetValue(), _o7818["Quest_Farm_Z_Offset"]:GetValue()), _o7818["Orient_To_Enemy"].State
    end
    return Vector3.new(_o7818["Farm_X_Offset"]:GetValue(), _o7818["Farm_Y_Offset"]:GetValue(), _o7818["Farm_Z_Offset"]:GetValue()), _o7818["Look-At_Target"].State
  end
  local function _o7819(_o7820, _o7821)
    local _o7822 = RaycastParams.new()
    _o7822.FilterType = Enum.RaycastFilterType.Exclude
    _o7822.FilterDescendantsInstances = {Utility:GetCharacter(), workspace:FindFirstChild("Humanoids")}
    local _o7823 = workspace:Raycast(Vector3.new(_o7820.X, _o7821 + 10, _o7820.Z), Vector3.new(0, -60, 0), _o7822)
    if _o7823 and _o7823.Position.Y + 3 > _o7820.Y then
      return Vector3.new(_o7820.X, _o7823.Position.Y + 3, _o7820.Z)
    end
    return _o7820
  end
  local function _o7824(_o7825)
    local _o7826 = Utility:GetCharacter()
    if not _o7826 then
      return
    end
    for _o7827, _o7828 in ipairs(_o7826:GetDescendants()) do
      if _o7828:IsA("BasePart") then
        if _o7825 then
          if _o7812[_o7828] == nil then
            _o7812[_o7828] = _o7828.CanCollide
          end
          _o7828.CanCollide = false
        elseif _o7812[_o7828] ~= nil then
          _o7828.CanCollide = _o7812[_o7828]
          _o7812[_o7828] = nil
        end
      end
    end
  end
  local function _o7829()
    while SlayersLibrary:IsBusy("Chest", "Loot") do
      task.wait(0.050000000000000003)
    end
  end
  local function _o7830(_o7831)
    _o7829()
    SlayersLibrary:MoveTo(_o7831, _o7809)
  end
  local function _o7832()
    local _o7833, _o7834 = _o7816(), _o7787.Mode == "Quest" and "Quest_" or _o7787.Mode == "Dungeon" and "Dungeon_" or ""
    local _o7835, _o7836 = _o7833[_o7834 .. "Auto_Equip_Weapon"], _o7833[_o7834 .. "Farm_Weapon"]
    if not _o7835 or not _o7835.State or not _o7836 or os.clock() - _o7797 < 1 or not SlayersLibrary.EquipWeapon then
      return
    end
    _o7797 = os.clock()
    local _o7837 = _o7836:GetSelected()
    if typeof(_o7837) ~= "string" or SlayersLibrary:GetEquippedWeaponName() == _o7837 then
      return
    end
    if not SlayersLibrary:EquipWeapon(_o7837) and os.clock() - _o7798 > 20 then
      _o7798 = os.clock()
      SlayersLibrary:RunUi(function()
        Utility:Notify("Auto Equip", "You don't own " .. _o7837, 4)
      end)
    end
  end
  local function _o7838()
    local _o7839, _o7840 = _o7816(), _o7787.Mode == "Quest" and "Quest_" or _o7787.Mode == "Dungeon" and "Dungeon_" or ""
    local _o7841, _o7842 = _o7839[_o7840 .. "Auto_Use_Skills"], _o7839[_o7840 .. "Skill_Keys"]
    if not _o7841 or not _o7841.State or not _o7842 or os.clock() - _o7800 < 0.14999999999999999 then
      return
    end
    _o7800 = os.clock()
    if SlayersLibrary:IsCastingSkill() then
      return
    end
    if os.clock() - _o7801 > 0.5 then
      _o7801 = os.clock()
      _o7802 = SlayersLibrary:GetSkillSlots()
    end
    for _o7843, _o7844 in ipairs(_o7802) do
      if _o7842:IsSelected(_o7844.Key) and SlayersLibrary:IsSkillReady(_o7844.Name) then
        task.spawn(SlayersLibrary.UseSkill, SlayersLibrary, _o7844.Name)
        return
      end
    end
  end
  local function _o7845(_o7846)
    local _o7847 = Utility:GetCharacter()
    local _o7848, _o7849 = _o7847 and _o7847:FindFirstChild("HumanoidRootPart"), _o7846:FindFirstChild("HumanoidRootPart")
    if not _o7848 or not _o7849 then
      return math.huge
    end
    return (_o7849.Position - _o7848.Position).Magnitude
  end
  local function _o7850(_o7851)
    return _o7851.Name == "Yeti Demon"
  end
  local function _o7852(_o7853, _o7854)
    local _o7855, _o7856 = {}, SlayersLibrary:GetTargetPosition(_o7854)
    for _o7857, _o7858 in pairs(_o7853) do
      local _o7859, _o7860 = string.gsub(string.lower(_o7858.Name), "[%s_%-]", ""), SlayersLibrary:GetTargetPosition(_o7858)
      if string.find(_o7859, "smallyeti", 1, true) and SlayersLibrary:IsEnemyAlive(_o7858) and _o7856 and _o7860 and (_o7860 - _o7856).Magnitude <= 250 then
        table.insert(_o7855, _o7858)
      end
    end
    return _o7855
  end
  local function _o7861(_o7862)
    if os.clock() - _o7815.Time < 0.25 then
      return _o7815.Result
    end
    _o7815.Time = os.clock()
    _o7815.Result = #_o7852(SlayersLibrary:GetAllEnemies(), _o7862) > 0
    return _o7815.Result
  end
  local function _o7863(_o7864, _o7865)
    local _o7866 = {}
    if _o7865 then
      local _o7867 = SlayersLibrary:GetPendingTasks(_o7865)
      for _o7868, _o7869 in pairs(_o7864) do
        if _o7867[_o7869.Name] then
          table.insert(_o7866, _o7869)
        end
      end
      return _o7866
    end
    local _o7870 = _o7787.Mode == "Dungeon"
    local _o7871, _o7872, _o7873, _o7874 = _o7870 and 15000 or _o7816()["Search_Range"]:GetValue(), _o7787.Mode == "Selected", _o7816()[_o7870 and "Dungeon_Enemy_Types" or "Enemy_Types"]:GetOptions(), {}
    for _o7875, _o7876 in pairs(SlayersLibrary:GetNpcCodes()) do
      if _o7876.Boss then
        _o7874[_o7876.Name] = true
      end
    end
    for _o7877, _o7878 in pairs(_o7864) do
      local _o7879 = not SlayersLibrary.ExcludedEnemies[_o7878.Name] and SlayersLibrary:IsEnemyTypeAllowed(_o7873, _o7874[_o7878.Name] == true)
      if _o7872 then
        _o7879 = _o7879 and _o7816()["Select_Enemies"]:IsSelected(_o7878.Name)
      end
      if _o7879 and _o7845(_o7878) <= _o7871 then
        table.insert(_o7866, _o7878)
      end
    end
    return _o7866
  end
  local function _o7880()
    local _o7881, _o7882 = _o7816(), _o7787.Mode == "Quest" and "Quest_" or _o7787.Mode == "Dungeon" and "Dungeon_" or ""
    local _o7883, _o7884 = _o7881[_o7882 .. "Kidnap_Enemies"], _o7881[_o7882 .. "Kidnap_Height"]
    if not _o7883 or not _o7883.State or not _o7884 then
      _o7804 = nil
      _o7805 = nil
      _o7809 = false
      _o7810 = 0
      table.clear(_o7808)
      return
    end
    _o7809 = true
    if SlayersLibrary:IsBusy("Chest", "Loot") then
      return
    end
    if os.clock() - _o7807 > 0.25 then
      _o7807 = os.clock()
      _o7806 = {}
      local _o7885 = _o7787.Mode == "Quest" and SlayersLibrary:GetActiveQuestGoal() or nil
      if _o7885 or _o7787.Mode ~= "Quest" then
        _o7806 = _o7863(SlayersLibrary:GetAllEnemies(), _o7885)
      end
      local _o7886 = 0
      for _o7887 in pairs(_o7808) do
        if SlayersLibrary:IsEnemyAlive(_o7887) then
          _o7886 = _o7886 + 1
        else
          _o7808[_o7887] = nil
        end
      end
      _o7810 = _o7886
    end
    local _o7888, _o7889 = {}, {}
    local function _o7890(_o7891)
      if not _o7889[_o7891] and SlayersLibrary:IsEnemyAlive(_o7891) and isnetworkowner(_o7891.HumanoidRootPart) then
        _o7889[_o7891] = true
        table.insert(_o7888, _o7891)
      end
    end
    for _o7892, _o7893 in ipairs(_o7806) do
      _o7890(_o7893)
    end
    for _o7894 in pairs(_o7808) do
      _o7890(_o7894)
    end
    if #_o7888 == 0 then
      return
    end
    local _o7895 = _o7884:GetValue()
    if not _o7804 or _o7805 ~= _o7895 then
      _o7805 = _o7895
      _o7804 = SlayersLibrary:GetTargetPosition(_o7888[1]) + Vector3.new(0, _o7895, 0)
    end
    for _o7896, _o7897 in ipairs(_o7888) do
      local _o7898 = _o7896 / #_o7888 * math.pi * 2
      _o7808[_o7897] = true
      SlayersLibrary:PinEnemy(_o7897, _o7804 + Vector3.new(math.cos(_o7898) * 2, 0, math.sin(_o7898) * 2))
    end
  end
  _o7787.BuildOptions = function(_o7899)
    return {AttackTickRate = 0.050000000000000003, AttackRange = function()
      return ((_o7817())).Magnitude + 15
    end, EnableQuestGate = _o7899, IdleTickRate = 0.14999999999999999, QuestTickRate = 0.14999999999999999}
  end
  _o7787.GetEnemies = function()
    return SlayersLibrary:GetAllEnemies()
  end
  _o7787.IsValidEnemy = function(_o7900)
    return SlayersLibrary:IsEnemyAlive(_o7900)
  end
  _o7787.SelectTarget = function(_o7901, _o7902)
    local _o7903 = _o7863(_o7901, _o7902)
    for _o7904, _o7905 in pairs(_o7903) do
      if _o7850(_o7905) then
        local _o7906 = _o7852(_o7901, _o7905)
        if #_o7906 > 0 then
          _o7903 = _o7906
        end
        break
      end
    end
    if _o7809 then
      local _o7907 = {}
      for _o7908 in pairs(_o7808) do
        if SlayersLibrary:IsEnemyAlive(_o7908) then
          table.insert(_o7907, _o7908)
        end
      end
      if #_o7907 > 0 then
        _o7903 = _o7907
      end
    end
    local _o7909, _o7910 = math.huge
    local _o7911 = _o7787.Mode == "Quest" and "Quest_Target_Priority" or _o7787.Mode == "Dungeon" and "Dungeon_Target_Priority" or "Target_Priority"
    local _o7912 = _o7816()[_o7911]:IsSelected("Lowest Health")
    for _o7913, _o7914 in pairs(_o7903) do
      local _o7915 = _o7845(_o7914)
      if _o7912 then
        _o7915 = _o7914:FindFirstChildOfClass("Humanoid").Health
      end
      if _o7915 < _o7909 then
        _o7910, _o7909 = _o7914, _o7915
      end
    end
    return _o7910
  end
  local function _o7916(_o7917, _o7918)
    local _o7919 = _o7918.CFrame.LookVector
    local _o7920 = Vector3.new(_o7919.X, 0, _o7919.Z)
    if _o7920.Magnitude > 0.5 then
      _o7814[_o7917] = _o7920.Unit
    end
    local _o7921 = _o7814[_o7917] or _o7920.Magnitude > 0.001 and _o7920.Unit or Vector3.zAxis
    return CFrame.lookAt(_o7918.Position, _o7918.Position + _o7921)
  end
  _o7787.GetFarmCFrame = function(_o7922)
    local _o7923 = _o7922:FindFirstChild("HumanoidRootPart")
    if not _o7923 or not SlayersLibrary:IsEnemyAlive(_o7922) then
      return nil
    end
    local _o7924, _o7925 = _o7817()
    local _o7926 = _o7916(_o7922, _o7923)
    local _o7927 = (_o7926 * CFrame.new(_o7924.X, _o7924.Y, _o7924.Z)).Position
    if _o7924.Y >= 0 then
      _o7927 = _o7819(_o7927, _o7923.Position.Y)
    end
    _o7799 = os.clock()
    _o7811 = _o7924.Y < 0
    local _o7928 = _o7923.Position - _o7927
    if _o7925 and _o7928.Magnitude > 0.10000000000000001 then
      local _o7929 = math.abs(_o7928.Unit.Y) > 0.98999999999999999 and _o7923.CFrame.LookVector or Vector3.yAxis
      return CFrame.lookAt(_o7927, _o7923.Position, _o7929)
    end
    if _o7925 then
      return CFrame.new(_o7927) * _o7926.Rotation * CFrame.Angles(0, math.pi, 0)
    end
    return CFrame.new(_o7927) * _o7926.Rotation
  end
  _o7787.MoveMethod = function(_o7930)
    local _o7931 = _o7930.Position
    if _o7931.X ~= _o7931.X or _o7931.Y ~= _o7931.Y or _o7931.Z ~= _o7931.Z then
      return
    end
    _o7830(_o7930)
  end
  _o7787.PreTick = function()
    _o7829()
    _o7832()
  end
  _o7787.OnAttackTick = _o7832
  _o7787.DamageEnemyMethod = function(_o7932)
    _o7838()
    if not _o7788 or os.clock() < _o7789 or SlayersLibrary:IsBusy("Chest", "Loot") then
      return
    end
    SlayersLibrary:AddSwingMomentum(_o7932)
    local _o7933 = _o7816()[_o7787.Mode == "Quest" and "Quest_M1_Chain" or _o7787.Mode == "Dungeon" and "Dungeon_M1_Chain" or "Continuous_M1_Chain"]
    local _o7934 = SlayersLibrary:Swing(_o7788, _o7933 ~= nil and _o7933.State)
    if _o7934 then
      _o7789 = os.clock() + _o7934
    end
  end
  _o7787.ShouldAbort = function(_o7935, _o7936)
    if _o7809 and _o7936 and _o7810 > 0 and not _o7808[_o7936] then
      return true
    end
    if _o7936 and _o7850(_o7936) and _o7861(_o7936) then
      return true
    end
    if not _o7935 then
      return false
    end
    if _o7935.NightOnly and not SlayersLibrary:IsNight() then
      return true
    end
    return not SlayersLibrary:IsQuestActive(_o7935.QuestName)
  end
  local function _o7937()
    local _o7938 = {}
    for _o7939, _o7940 in pairs(_o7795) do
      if _o7940 > os.clock() then
        _o7938[_o7939] = true
      else
        _o7795[_o7939] = nil
      end
    end
    return _o7938
  end
  _o7787.ResolveGoal = function()
    local _o7941, _o7942, _o7943 = _o7816()["Include_Boss_Quests"].State, _o7937(), SlayersLibrary:GetActiveQuestGoal()
    if _o7943 and (_o7942[_o7943.QuestName] or _o7943.NightOnly and not SlayersLibrary:IsNight() or SlayersLibrary:GetGoalBossWait(_o7943) > 8) then
      if os.clock() - _o7792 > 2 then
        _o7792 = os.clock()
        SlayersLibrary:AbandonQuest(_o7943.QuestName)
      end
      return SlayersLibrary:PickBestQuest(_o7941, _o7942)
    end
    if _o7943 and _o7943.Boss and not _o7941 then
      if os.clock() - _o7792 > 2 then
        _o7792 = os.clock()
        SlayersLibrary:AbandonQuest(_o7943.QuestName)
      end
      return SlayersLibrary:PickBestQuest(_o7941, _o7942)
    end
    return _o7943 or SlayersLibrary:PickBestQuest(_o7941, _o7942)
  end
  _o7787.IsQuestActive = function(_o7944)
    return SlayersLibrary:IsQuestActive(_o7944.QuestName)
  end
  _o7787.GrabQuestMethod = function(_o7945)
    if os.clock() - _o7790 < 0.29999999999999999 then
      return
    end
    _o7790 = os.clock()
    local _o7946, _o7947, _o7948 = SlayersLibrary:CanAcceptQuest(_o7945.QuestString)
    if _o7947 == true and not _o7791 then
      local _o7949 = SlayersLibrary:GetQuestCooldownRemaining()
      if _o7949 > 1 then
        _o7791 = true
        SlayersLibrary:RunUi(function()
          SlayersLibrary:RunUi(function()
            Utility:Notify("Auto Farm Levels", string.format("Quest cooldown, waiting %ds before accepting %s.", math.ceil(_o7949), _o7945.QuestName), math.min(_o7949, 6))
          end)
        end)
      end
    elseif _o7946 then
      _o7791 = false
    end
    if _o7946 then
      local _o7950, _o7951 = _o7945.OfferNpc and SlayersLibrary:GetNpcSpawn(_o7945.OfferNpc), Utility:GetCharacter()
      local _o7952 = _o7951 and _o7951:FindFirstChild("HumanoidRootPart")
      if _o7950 and _o7952 and (_o7952.Position - _o7950.Position).Magnitude > 8 then
        local _o7953 = _o7950.Position + _o7950.LookVector * 4
        SlayersLibrary:StreamAt(_o7953)
        local _o7954 = SlayersLibrary:GetGroundedCFrame(_o7953)
        if _o7954 then
          _o7830(_o7954)
        end
        return
      end
      SlayersLibrary:AcceptQuest(_o7945.QuestString)
      return
    end
    if _o7948 and not _o7947 and os.clock() - _o7792 > 2 then
      _o7792 = os.clock()
      SlayersLibrary:AbandonQuest(_o7948)
    end
  end
  _o7787.OnNoGoal = function()
    if os.clock() - _o7793 > 15 then
      _o7793 = os.clock()
      SlayersLibrary:RunUi(function()
        Utility:Notify("Auto Farm Levels", "No farmable kill quest is available for your level right now.", 5)
      end)
    end
  end
  _o7787.OnNoTarget = function(_o7955)
    local _o7956 = {}
    if not _o7955 and _o7787.Mode ~= "Selected" then
      return
    end
    if _o7955 then
      for _o7957, _o7958 in pairs(SlayersLibrary:GetPendingTasks(_o7955)) do
        if _o7958.Center then
          table.insert(_o7956, _o7958.Center)
        end
      end
    else
      local _o7959 = SlayersLibrary:GetNpcCodes()
      for _o7960, _o7961 in pairs(_o7959) do
        if _o7961.Center and _o7816()["Select_Enemies"]:IsSelected(_o7961.Name) then
          table.insert(_o7956, _o7961.Center)
        end
      end
    end
    if #_o7956 == 0 then
      return
    end
    if _o7955 and _o7955.Boss then
      local _o7962 = Utility:GetCharacter()
      local _o7963, _o7964 = _o7962 and _o7962:FindFirstChild("HumanoidRootPart"), false
      for _o7965, _o7966 in ipairs(_o7956) do
        if _o7963 and (Vector3.new(_o7963.Position.X, 0, _o7963.Position.Z) - Vector3.new(_o7966.X, 0, _o7966.Z)).Magnitude <= 100 and SlayersLibrary:IsMapLoaded(_o7963.Position) then
          _o7964 = true
        end
      end
      if not _o7964 or _o7796.Name ~= _o7955.QuestName or os.clock() - _o7796.Last > 4 then
        _o7796.Since = os.clock()
      end
      _o7796.Name = _o7955.QuestName
      _o7796.Last = os.clock()
      if _o7964 and os.clock() - _o7796.Since >= 3 then
        local _o7967 = 60
        for _o7968, _o7969 in ipairs(_o7955.Tasks) do
          _o7967 = math.max(_o7967, _o7969.SpawnTime or 0)
        end
        _o7795[_o7955.QuestName] = os.clock() + _o7967
        _o7796.Name = nil
        SlayersLibrary:RunUi(function()
          SlayersLibrary:RunUi(function()
            Utility:Notify("Auto Farm Levels", "The boss for this quest isn't spawned, moving to the next best quest.", 5)
          end)
        end)
        if SlayersLibrary:IsQuestActive(_o7955.QuestName) then
          _o7792 = os.clock()
          SlayersLibrary:AbandonQuest(_o7955.QuestName)
        end
        return
      end
    end
    _o7794 = _o7794 % #_o7956 + 1
    SlayersLibrary:StreamAt(_o7956[_o7794])
    local _o7970 = SlayersLibrary:GetGroundedCFrame(_o7956[_o7794])
    if _o7970 then
      _o7830(_o7970)
    end
    task.wait(0.5)
  end
  _o7787.OnStart = function()
    local _o7971 = _o7816()[_o7787.Mode == "Quest" and "Quest_Farm_Weapon" or _o7787.Mode == "Dungeon" and "Dungeon_Farm_Weapon" or "Farm_Weapon"]
    if _o7971 then
      local _o7972, _o7973 = SlayersLibrary:GetWeaponNames(), _o7971:GetSelected()
      SlayersLibrary:ReplaceDropdownOptions(_o7971, _o7972, typeof(_o7973) == "string" and table.find(_o7972, _o7973) and _o7973 or (table.find(_o7972, "Combat") and "Combat" or _o7972[1]))
    end
    SlayersLibrary:RefreshSkillKeyDropdowns(true)
    _o7788 = Instance.new("IntValue")
    _o7788.Value = 1
    _o7789 = 0
    _o7802 = {}
    _o7801 = 0
    _o7813 = Services.RunService.Stepped:Connect(function()
      _o7824(_o7811 and os.clock() - _o7799 < 0.25)
    end)
    _o7804 = nil
    _o7805 = nil
    _o7806 = {}
    _o7807 = 0
    _o7809 = false
    _o7810 = 0
    table.clear(_o7808)
    _o7803 = Services.RunService.Heartbeat:Connect(_o7880)
  end
  _o7787.OnStop = function()
    if _o7803 then
      _o7803:Disconnect()
      _o7803 = nil
    end
    _o7804 = nil
    _o7805 = nil
    _o7809 = false
    _o7810 = 0
    table.clear(_o7808)
    if _o7813 then
      _o7813:Disconnect()
      _o7813 = nil
    end
    _o7824(false)
    if _o7788 then
      _o7788:Destroy()
      _o7788 = nil
    end
  end
  return _o7787
end
_o7784["Games/Project Slayers/Addons/ESPAddon.lua"] = function(...)
  return {GetPlayers = function()
    return SlayersLibrary:GetTargets()
  end, ValidateTarget = function(_o7974)
      return SlayersLibrary:GetTargetPosition(_o7974) ~= nil and _o7974:FindFirstChildOfClass("Humanoid") ~= nil
    end, GetRootPart = function(_o7975)
        local _o7976 = SlayersLibrary:GetTargetPosition(_o7975)
        return _o7976 and {Position = _o7976} or nil
      end, GetHumanoid = function(_o7977)
          return _o7977:FindFirstChildOfClass("Humanoid")
        end, GetHeadPosition = function(_o7978)
            local _o7979 = SlayersLibrary:GetTargetPosition(_o7978)
            return _o7979 and _o7979 + Vector3.new(0, 2, 0) or nil
          end, GetDistance = function(_o7980, _o7981)
              return SlayersLibrary:GetPivotDistance(_o7980, _o7981)
            end}
end
_o7784["Games/Project Slayers/Addons/UniversalAddon.lua"] = function(...)
  local _o7982 = {}
  function _o7982.GetPlayerPosition(_o7983)
    local _o7984 = _o7983 and _o7983.Character
    local _o7985 = _o7984 and _o7984:FindFirstChild("HumanoidRootPart")
    if _o7985 then
      return _o7985.Position
    end
    return _o7984 and SlayersLibrary:GetPartyPosition(_o7984) or nil
  end
  function _o7982.TeleportToPosition(_o7986)
    return SlayersLibrary:MoveTo(CFrame.new(_o7986 + Vector3.new(0, 5, 0)))
  end
  function _o7982.TeleportToPlayer(_o7987)
    local _o7988 = _o7982.GetPlayerPosition(_o7987)
    if not _o7988 or not _o7982.TeleportToPosition(_o7988) then
      return false
    end
    local _o7989 = os.clock()
    while os.clock() - _o7989 < 1.5 do
      local _o7990 = _o7987.Character
      local _o7991 = _o7990 and _o7990:FindFirstChild("HumanoidRootPart")
      if _o7991 then
        _o7982.TeleportToPosition(_o7991.Position)
        break
      end
      task.wait(0.10000000000000001)
    end
    return true
  end
  return _o7982
end
_o7784["Games/Project Slayers/Features/Auto Dungeon.lua"] = function(...)
  local _o7992 = "Auto Dungeon"
  Sections[_o7992]:Label({Text = "Info: Farms nearest enemies, picks rewards and skips the wave break inside Ouwigahara"})
  Sections[_o7992]:Divider()
  Sections[_o7992]:Toggle({Name = "Enable Auto Dungeon", KeybindEnabled = true, Default = false, Callback = function(_o7993)
    if not _o7993 then
      if Maid.AutoDungeonFarm then
        Maid.AutoDungeonFarm.Stop()
      end
      Utility:KillMaidInstance("AutoDungeonFarm")
      Utility:KillMaidInstance("AutoDungeon")
      return
    end
    Maid.AutoDungeon = task.spawn(function()
      local _o7994, _o7995, _o7996, _o7997 = 0, 0, 0, nil
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Dungeon"].State do
        local _o7998, _o7999 = NonomyLibrary:ReturnFeatures(), SlayersLibrary:IsInDungeon()
        if _o7999 and _o7998["Farm_Nearest_Enemies"].State then
          if not Maid.AutoDungeonFarm then
            local _o8000 = Utility:LoadAddon("AutoFarmAddon")
            _o8000.Mode = "Dungeon"
            Maid.AutoDungeonFarm = AutoFarmLibrary.Initialize(_o8000.BuildOptions(false), _o8000)
            Maid.AutoDungeonFarm.Start()
          end
        elseif Maid.AutoDungeonFarm then
          Maid.AutoDungeonFarm.Stop()
          Utility:KillMaidInstance("AutoDungeonFarm")
        end
        local _o8001 = _o7999 and SlayersLibrary:GetDungeonOffers()
        if _o8001 and _o7998["Auto_Pick_Rewards"].State and _o8001:GetAttribute("Picked") == nil and os.clock() - _o7994 > 1 then
          local _o8002, _o8003 = SlayersLibrary:GetDungeonCards(_o8001), nil
          if _o7998["Auto_Recovery"].State and SlayersLibrary:GetHealthPercent() < _o7998["Recovery_Health"]:GetValue() then
            _o8003 = SlayersLibrary:FindDungeonCard(_o8002, SlayersLibrary.DungeonRecoveryTypes)
          end
          if not _o8003 then
            for _o8004, _o8005 in ipairs(SlayersLibrary.DungeonRewards) do
              if _o7998["Reward_Priority"]:IsSelected(_o8005.Name) then
                _o8003 = SlayersLibrary:FindDungeonCard(_o8002, {_o8005.Type})
                if _o8003 then
                  break
                end
              end
            end
          end
          _o8003 = _o8003 or SlayersLibrary:FindDungeonCard(_o8002, {"Skip"}) or SlayersLibrary:GetGuaranteedDungeonCard(_o8002) or _o8002[1]
          if _o8003 then
            _o7994 = os.clock()
            SlayersLibrary:SendDungeonRequest({action = "Pick", id = _o8003.Id})
          end
        end
        local _o8006 = workspace:GetAttribute("MinigameWaveBreak")
        if _o7999 and _o8006 and _o7998["Auto_Skip_Waves"].State and not SlayersLibrary:GetDungeonOffers() and _o7997 ~= _o8006 then
          _o7997 = _o8006
          SlayersLibrary:SendDungeonRequest({action = "Skip"})
        end
        if _o7998["Auto_Start_Dungeon"].State and not SlayersLibrary:IsInMinigamePlace() and os.clock() - _o7996 > 4 then
          _o7996 = os.clock()
          SlayersLibrary:EnterPortal()
        end
        if _o7998["Auto_Start_Dungeon"].State and SlayersLibrary:IsInDungeonLobby() and Utility:GetPlayer():GetAttribute("Readied") ~= true and os.clock() - _o7995 > 3 then
          local _o8007 = SlayersLibrary:GetReadyPrompt()
          if _o8007 then
            _o7995 = os.clock()
            SlayersLibrary:PressPrompt(_o8007)
          end
        end
        task.wait(0.20000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o7992]:CheckBox({Name = "Auto Start Dungeon", Default = true, Callback = function(_o8008)
  end}, "WriteHere")
  Sections[_o7992]:CheckBox({Name = "Farm Nearest Enemies", Default = true, Callback = function(_o8009)
  end}, "WriteHere")
  Sections[_o7992]:CheckBox({Name = "Auto Pick Rewards", Default = true, Callback = function(_o8010)
  end}, "WriteHere")
  Sections[_o7992]:CheckBox({Name = "Auto Skip Waves", Default = true, Callback = function(_o8011)
  end}, "WriteHere")
  Sections[_o7992]:CheckBox({Name = "Auto Recovery", Default = true, Callback = function(_o8012)
  end}, "WriteHere")
  Sections[_o7992]:Slider({Name = "Recovery Health", DisplayMethod = "Percent", Minimum = 5, Maximum = 95, Default = 50, Callback = function(_o8013)
  end}, "WriteHere")
  Sections[_o7992]:Dropdown({Name = "Reward Priority", Search = false, Multi = true, Required = false, Options = SlayersLibrary:GetDungeonRewardNames(), Default = {"Trophies", "Fortune", "Extra Life", "Events"}, Callback = function(_o8014)
  end}, "WriteHere")
  Sections[_o7992]:Divider()
  Sections[_o7992]:CheckBox({Name = "Orient To Enemy", Default = true, Callback = function(_o8015)
  end}, "Dungeon_Orient_To_Enemy")
  Sections[_o7992]:CheckBox({Name = "Infinite Hit Chain", Default = true, Callback = function(_o8016)
  end}, "Dungeon_M1_Chain")
  Sections[_o7992]:CheckBox({Name = "Auto Equip Weapon", Default = true, Callback = function(_o8017)
  end}, "Dungeon_Auto_Equip_Weapon")
  Sections[_o7992]:CheckBox({Name = "Auto Use Skills", Default = false, Callback = function(_o8018)
    SlayersLibrary:SetSkillKeysVisible("Dungeon_Skill_Keys", _o8018)
  end}, "Dungeon_Auto_Use_Skills")
  Sections[_o7992]:CheckBox({Name = "Kidnap Enemies", Default = false, Callback = function(_o8019)
  end}, "Dungeon_Kidnap_Enemies")
  Sections[_o7992]:Slider({Name = "Farm X Offset", Default = 0, Minimum = -15, Maximum = 15, DisplayMethod = "Round", Callback = function(_o8020)
  end}, "Dungeon_Farm_X_Offset")
  Sections[_o7992]:Slider({Name = "Farm Y Offset", Default = 5, Minimum = -15, Maximum = 15, DisplayMethod = "Round", Callback = function(_o8021)
  end}, "Dungeon_Farm_Y_Offset")
  Sections[_o7992]:Slider({Name = "Farm Z Offset", Default = 0, Minimum = -15, Maximum = 15, DisplayMethod = "Round", Callback = function(_o8022)
  end}, "Dungeon_Farm_Z_Offset")
  Sections[_o7992]:Slider({Name = "Kidnap Height", Default = 125, Minimum = 0, Maximum = 1000, DisplayMethod = "Round", Callback = function(_o8023)
  end}, "Dungeon_Kidnap_Height")
  Sections[_o7992]:Dropdown({Name = "Target Priority", Search = false, Multi = false, Required = true, Options = {"Closest", "Lowest Health"}, Default = 1, Callback = function(_o8024)
  end}, "Dungeon_Target_Priority")
  Sections[_o7992]:Dropdown({Name = "Enemy Types", Search = false, Multi = true, Required = true, Options = {"Mobs", "Bosses"}, Default = {"Mobs", "Bosses"}, Callback = function(_o8025)
  end}, "Dungeon_Enemy_Types")
  Sections[_o7992]:Dropdown({Name = "Farm Weapon", Search = true, Multi = false, Required = true, Options = SlayersLibrary:GetWeaponNames(), Default = table.find(SlayersLibrary:GetWeaponNames(), "Combat") or 1, Callback = function(_o8026)
    SlayersLibrary:PreviewWeaponSkills(_o8026, "Dungeon_Auto_Use_Skills")
  end}, "Dungeon_Farm_Weapon")
  Sections[_o7992]:Dropdown({Name = "Skill Keys", Search = false, Multi = true, Required = false, Options = SlayersLibrary:GetInitialSkillKeys(), Default = SlayersLibrary:GetInitialSkillKeys(), Callback = function(_o8027)
  end}, "Dungeon_Skill_Keys"):SetVisibility(NonomyLibrary:ReturnFeatures()["Dungeon_Auto_Use_Skills"].State)
end
_o7784["Games/Project Slayers/Features/Auto Farm Levels.lua"] = function(...)
  local _o8028 = "Auto Farm Levels"
  Sections[_o8028]:Label({Text = "Info: Only accepts and farms the highest Exp kill quest for your level"})
  Sections[_o8028]:Divider()
  Sections[_o8028]:Toggle({Name = "Enable Farm Levels", KeybindEnabled = true, Default = false, Callback = function(_o8029)
    if not _o8029 then
      if Maid.AutoFarmLevels then
        Maid.AutoFarmLevels.Stop()
      end
      Utility:KillMaidInstance("AutoFarmLevels")
      Utility:KillMaidInstance("AutoFarmLevelsProgress")
      local _o8030 = NonomyLibrary:ReturnFeatures()["Quest_Progress_Bar"]
      if _o8030 then
        SlayersLibrary:RunUi(function()
          _o8030:UpdateName("Farm Levels Stopped.")
          _o8030:SetProgress(0)
        end)
      end
      return
    end
    local _o8031 = Utility:LoadAddon("AutoFarmAddon")
    _o8031.Mode = "Quest"
    Maid.AutoFarmLevels = AutoFarmLibrary.Initialize(_o8031.BuildOptions(true), _o8031)
    Maid.AutoFarmLevels.Start()
    Maid.AutoFarmLevelsProgress = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Farm_Levels"].State do
        local _o8032, _o8033, _o8034, _o8035 = NonomyLibrary:ReturnFeatures()["Quest_Progress_Bar"], SlayersLibrary:GetActiveQuestGoal(), "Picking Quest..", 0
        if _o8033 then
          local _o8036, _o8037 = SlayersLibrary:GetQuestProgress(_o8033)
          _o8034 = string.format("%s (%d/%d)", _o8033.QuestName, _o8036, _o8037)
          _o8035 = _o8037 > 0 and _o8036 / _o8037 * 100 or 0
        else
          local _o8038, _o8039 = SlayersLibrary:GetQuestCooldownRemaining()
          if _o8038 > 0 and _o8039 > 0 then
            _o8034 = string.format("Quest Cooldown (%ds)", math.ceil(_o8038))
            _o8035 = 100 - _o8038 / _o8039 * 100
          end
        end
        if _o8032 then
          SlayersLibrary:RunUi(function()
            _o8032:UpdateName(_o8034)
            _o8032:SetProgress(_o8035)
          end)
        end
        task.wait(0.25)
      end
    end)
  end}, "WriteHere")
  Sections[_o8028]:CheckBox({Name = "Include Boss Quests", Default = true, Callback = function(_o8040)
  end}, "WriteHere")
  Sections[_o8028]:Divider()
  Sections[_o8028]:ProgressBar({Name = "Farm Levels Idle", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Quest_Progress_Bar")
  Sections[_o8028]:Divider()
  Sections[_o8028]:CheckBox({Name = "Orient To Enemy", Default = true, Callback = function(_o8041)
  end}, "WriteHere")
  Sections[_o8028]:CheckBox({Name = "Infinite Hit Chain", Default = true, Callback = function(_o8042)
  end}, "Quest_M1_Chain")
  Sections[_o8028]:CheckBox({Name = "Auto Equip Weapon", Default = true, Callback = function(_o8043)
  end}, "Quest_Auto_Equip_Weapon")
  Sections[_o8028]:CheckBox({Name = "Auto Use Skills", Default = false, Callback = function(_o8044)
    SlayersLibrary:SetSkillKeysVisible("Quest_Skill_Keys", _o8044)
  end}, "Quest_Auto_Use_Skills")
  Sections[_o8028]:CheckBox({Name = "Kidnap Enemies", Default = false, Callback = function(_o8045)
  end}, "Quest_Kidnap_Enemies")
  Sections[_o8028]:Divider()
  Sections[_o8028]:Slider({Name = "Quest Farm X Offset", Default = 0, Minimum = -15, Maximum = 15, DisplayMethod = "Round", Callback = function(_o8046)
  end}, "WriteHere")
  Sections[_o8028]:Slider({Name = "Quest Farm Y Offset", Default = -6, Minimum = -15, Maximum = 15, DisplayMethod = "Round", Callback = function(_o8047)
  end}, "WriteHere")
  Sections[_o8028]:Slider({Name = "Quest Farm Z Offset", Default = 0, Minimum = -15, Maximum = 15, DisplayMethod = "Round", Callback = function(_o8048)
  end}, "WriteHere")
  Sections[_o8028]:Slider({Name = "Kidnap Height", Default = 125, Minimum = 0, Maximum = 1000, DisplayMethod = "Round", Callback = function(_o8049)
  end}, "Quest_Kidnap_Height")
  Sections[_o8028]:Dropdown({Name = "Quest Target Priority", Search = false, Multi = false, Required = true, Options = {"Closest", "Lowest Health"}, Default = 1, Callback = function(_o8050)
  end}, "WriteHere")
  Sections[_o8028]:Dropdown({Name = "Farm Weapon", Search = true, Multi = false, Required = true, Options = SlayersLibrary:GetWeaponNames(), Default = table.find(SlayersLibrary:GetWeaponNames(), "Combat") or 1, Callback = function(_o8051)
    SlayersLibrary:PreviewWeaponSkills(_o8051, "Quest_Auto_Use_Skills")
  end}, "Quest_Farm_Weapon")
  Sections[_o8028]:Dropdown({Name = "Skill Keys", Search = false, Multi = true, Required = false, Options = SlayersLibrary:GetInitialSkillKeys(), Default = SlayersLibrary:GetInitialSkillKeys(), Callback = function(_o8052)
  end}, "Quest_Skill_Keys"):SetVisibility(NonomyLibrary:ReturnFeatures()["Quest_Auto_Use_Skills"].State)
end
_o7784["Games/Project Slayers/Features/Auto Fish.lua"] = function(...)
  local _o8053 = "Auto Fish"
  Sections[_o8053]:Toggle({Name = "Enable Auto Fish", KeybindEnabled = true, Default = false, Callback = function(_o8054)
    if not _o8054 then
      Utility:KillMaidInstance("AutoFish")
      Utility:KillMaidInstance("FishReelHook")
      Utility:KillMaidInstance("FishBarPlay")
      Utility:KillMaidInstance("FishBarRelease")
      SlayersLibrary:SetBarStatus(NonomyLibrary:ReturnFeatures()["Fish_Progress_Bar"], "Fish Idle", 0)
      return
    end
    local _o8055, _o8056 = SlayersLibrary:GetBarKeepup(), nil
    if _o8055 then
      _o8056 = hookfunction(_o8055, function(_o8057, _o8058)
        local _o8059 = NonomyLibrary:ReturnFeatures()
        if not _o8059["Enable_Auto_Fish"].State or _o8059["Auto_Fish_Mode"]:GetSelected() ~= "Blatant" or typeof(_o8058) ~= "table" or not _o8058.Stop then
          return _o8056(_o8057, _o8058)
        end
        task.delay(_o8059["Fish_Reel_Delay"]:GetValue() + 0.25, _o8058.Stop, true)
      end)
      Maid.FishReelHook = function()
        restorefunction(_o8055)
      end
    end
    local _o8060 = false
    Maid.FishBarRelease = function()
      SlayersLibrary:SetMouseHeld(false)
    end
    Maid.FishBarPlay = Services.RunService.Heartbeat:Connect(function()
      local _o8061, _o8062 = Utility:GetPlayer():GetAttribute("FishingBite") and SlayersLibrary:GetBarOffset() or nil, _o8060
      if _o8061 == nil then
        _o8062 = false
      elseif _o8061 < -2 then
        _o8062 = true
      elseif _o8061 > 2 then
        _o8062 = false
      end
      if _o8062 ~= _o8060 then
        _o8060 = _o8062
        SlayersLibrary:SetMouseHeld(_o8062)
      end
    end)
    Maid.AutoFish = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Fish"].State do
        local _o8082 = pcall(function()
          local _o8063 = NonomyLibrary:ReturnFeatures()
          local _o8064, _o8065, _o8066, _o8067 = _o8063["Fish_Progress_Bar"], Utility:GetPlayer(), Utility:GetCharacterTimeout(), _o8063["Fish_Delay_Interval"]:GetValue()
          if not _o8066 or not SlayersLibrary:IsRodEquipped() then
            SlayersLibrary:SetBarStatus(_o8064, "Waiting For Rod..", 0)
            task.wait(0.5)
            return
          end
          local _o8068, _o8069 = SlayersLibrary:GetNearestCatch(80)
          if _o8068 and _o8063["Auto_Collect_Catch"].State then
            local _o8070 = _o8068:GetAttribute("CatchItem")
            SlayersLibrary:SetBarStatus(_o8064, "Collecting Catch..", 100)
            task.wait(_o8063["Fish_Collect_Delay"]:GetValue())
            if SlayersLibrary:CollectCatch(_o8068, _o8069) and _o8063["Notify_On_Catch"].State then
              Utility:Notify({Title = "Auto Fish", Description = "Caught " .. tostring(_o8070 or "an item") .. ".", Lifetime = 3})
            end
            task.wait(_o8067)
            return
          end
          local _o8071
          if not SlayersLibrary:GetBobber(120) then
            if not _o8063["Enable_Auto_Cast"].State then
              SlayersLibrary:SetBarStatus(_o8064, "Waiting For Cast..", 0)
              task.wait(0.25)
              return
            end
            local _o8072, _o8073 = _o8063["Bait_Choices"]:GetSelected(), {}
            if typeof(_o8072) ~= "table" then
              _o8072 = {_o8072}
            end
            for _o8074, _o8075 in ipairs(_o8072) do
              if _o8075 == "None" or SlayersLibrary:GetItemAmount(_o8075) > 0 then
                table.insert(_o8073, _o8075)
              end
            end
            local _o8076 = _o8073[math.random(1, math.max(#_o8073, 1))]
            if _o8076 and SlayersLibrary:GetEquippedBaitName() ~= _o8076 then
              SlayersLibrary:EquipBait(_o8076)
              task.wait(0.29999999999999999)
            end
            if _o8063["Fish_Cast_Target"]:GetSelected() == "Closest Water" then
              _o8071 = SlayersLibrary:GetWaterCastPosition(_o8063["Cast_Distance"]:GetValue())
            else
              _o8071 = SlayersLibrary:GetMouseWorldPosition()
            end
            if not _o8071 then
              SlayersLibrary:SetBarStatus(_o8064, "No Water Found", 0)
              task.wait(1)
              return
            end
            SlayersLibrary:SetBarStatus(_o8064, "Casting..", 0)
            SlayersLibrary:CastRod(_o8071)
            local _o8077 = os.clock()
            while os.clock() - _o8077 < 3 and not SlayersLibrary:GetBobber(120) do
              task.wait(0.10000000000000001)
            end
            if not SlayersLibrary:GetBobber(120) then
              task.wait(_o8067)
              return
            end
          end
          local _o8078 = os.clock()
          while NonomyLibrary:ReturnFeatures()["Enable_Auto_Fish"].State and not _o8065:GetAttribute("FishingBite") and SlayersLibrary:GetBobber(120) and os.clock() - _o8078 < 40 do
            SlayersLibrary:SetBarStatus(_o8064, "Waiting For Bite..", math.clamp((os.clock() - _o8078) / 9 * 100, 0, 100))
            task.wait(0.10000000000000001)
          end
          if _o8065:GetAttribute("FishingBite") then
            local _o8079, _o8080 = os.clock(), _o8063["Fish_Reel_Delay"]:GetValue()
            while _o8065:GetAttribute("FishingBite") and os.clock() - _o8079 < 60 do
              SlayersLibrary:SetBarStatus(_o8064, "Reeling..", math.clamp((os.clock() - _o8079) / _o8080 * 100, 0, 100))
              task.wait(0.10000000000000001)
            end
            local _o8081 = os.clock()
            while SlayersLibrary:GetBobber(120) and os.clock() - _o8081 < 4 do
              task.wait(0.10000000000000001)
            end
            task.wait(1)
            return
          end
          if SlayersLibrary:GetBobber(120) then
            SlayersLibrary:SetBarStatus(_o8064, "Recasting..", 0)
            SlayersLibrary:CastRod(_o8071 or SlayersLibrary:GetWaterCastPosition(_o8063["Cast_Distance"]:GetValue()) or SlayersLibrary:GetMouseWorldPosition())
            task.wait(_o8067)
          end
        end)
        if not _o8082 then
          task.wait(1)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8053]:Toggle({Name = "Enable Auto Cast", KeybindEnabled = true, Default = true, Callback = function(_o8083)
  end}, "WriteHere")
  Sections[_o8053]:Toggle({Name = "Enable Character Freeze", KeybindEnabled = true, Default = false, Callback = function(_o8084)
    if not _o8084 then
      Utility:KillMaidInstance("FishFreeze")
      Utility:KillMaidInstance("FishFreezeRestore")
      return
    end
    Maid.FishFreezeRestore = function()
      local _o8085 = Utility:GetCharacterTimeout()
      local _o8086 = _o8085 and _o8085:FindFirstChild("HumanoidRootPart")
      if _o8086 then
        _o8086.Anchored = false
      end
    end
    Maid.FishFreeze = Services.RunService.Heartbeat:Connect(function()
      local _o8087 = Utility:GetCharacterTimeout()
      local _o8088 = _o8087 and _o8087:FindFirstChild("HumanoidRootPart")
      if _o8088 then
        _o8088.Anchored = true
      end
    end)
  end}, "Freeze_Character")
  Sections[_o8053]:Button({Name = "Teleport To Permit Stamp", Callback = function()
    local _o8089 = SlayersLibrary:GetPermitStampPrompt()
    if not _o8089 or not _o8089.Parent:IsA("BasePart") then
      Utility:Notify({Title = "Auto Fish", Description = "Permit Stamp not found.", Lifetime = 3})
      return
    end
    task.spawn(SlayersLibrary.MoveTo, SlayersLibrary, CFrame.new(_o8089.Parent.Position + Vector3.new(0, 4, 0)))
  end}, "WriteHere")
  Sections[_o8053]:CheckBox({Name = "Auto Collect Catch", Default = true, Callback = function(_o8090)
  end}, "WriteHere")
  Sections[_o8053]:CheckBox({Name = "Notify On Catch", Default = false, Callback = function(_o8091)
  end}, "WriteHere")
  Sections[_o8053]:Divider()
  Sections[_o8053]:ProgressBar({Name = "Fish Idle", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Fish_Progress_Bar")
  Sections[_o8053]:Divider()
  Sections[_o8053]:Slider({Name = "Cast Distance", DisplayMethod = "Tenths", Minimum = 5, Maximum = 60, Default = 30, Callback = function(_o8092)
  end}, "WriteHere")
  Sections[_o8053]:Slider({Name = "Reel Delay", DisplayMethod = "Tenths", Minimum = 4.5, Maximum = 8, Default = 4.5999999999999996, Callback = function(_o8093)
  end}, "Fish_Reel_Delay")
  Sections[_o8053]:Slider({Name = "Collect Delay", DisplayMethod = "Tenths", Minimum = 0.59999999999999998, Maximum = 3, Default = 0.69999999999999996, Callback = function(_o8094)
  end}, "Fish_Collect_Delay")
  Sections[_o8053]:Slider({Name = "Fish Delay Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 15, Default = 1, Callback = function(_o8095)
  end}, "WriteHere")
  Sections[_o8053]:Dropdown({Name = "Bait Choices", Search = true, Multi = true, Required = true, Options = SlayersLibrary.FishingBaits, Default = 1, Callback = function(_o8096)
  end}, "WriteHere")
  Sections[_o8053]:Dropdown({Name = "Auto Fish Mode", Search = false, Multi = false, Required = true, Options = {"Legit", "Blatant"}, Default = 1, Callback = function(_o8097)
  end}, "WriteHere")
  Sections[_o8053]:SubLabel({Text = "Blatant reels the moment the server allows it."})
  Sections[_o8053]:Dropdown({Name = "Cast Target", Search = false, Multi = false, Required = true, Options = SlayersLibrary.FishingCastModes, Default = 1, Callback = function(_o8098)
  end}, "Fish_Cast_Target")
  Sections[_o8053]:Divider()
  Sections[_o8053]:Toggle({Name = "Enable Equip Rod", KeybindEnabled = true, Default = false, Callback = function(_o8099)
    if not _o8099 then
      Utility:KillMaidInstance("AutoEquipRod")
      return
    end
    Maid.AutoEquipRod = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Equip_Rod"].State do
        pcall(function()
          local _o8100 = NonomyLibrary:ReturnFeatures()
          if not SlayersLibrary:IsRodEquipped() then
            SlayersLibrary:EquipWeapon(_o8100["Fish_Rod"]:GetSelected())
          end
          task.wait(_o8100["Auto_Equip_Delay"]:GetValue())
        end)
        task.wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o8053]:Slider({Name = "Auto Equip Delay", DisplayMethod = "Round", Minimum = 1, Maximum = 15, Default = 1, Callback = function(_o8101)
  end}, "WriteHere")
  Sections[_o8053]:Dropdown({Name = "Fishing Rod", Search = false, Multi = false, Required = true, Options = SlayersLibrary.FishingRods, Default = 1, Callback = function(_o8102)
  end}, "Fish_Rod")
end
_o7784["Games/Project Slayers/Features/Auto Loot.lua"] = function(...)
  local _o8103 = "Auto Loot"
  local function _o8104(_o8105, _o8106, _o8107, _o8108, _o8109)
    local _o8110 = NonomyLibrary:ReturnFeatures()
    if not _o8110["Notify_On_Loot"].State then
      return
    end
    local _o8111 = table.find(SlayersLibrary.RarityNames, Utility:OptionSelected(_o8110["Webhook_Min_Rarity"]:GetOptions())) or 1
    if _o8107 < _o8111 then
      return
    end
    local _o8112 = _o8110["Discord_Webhook_Link"]:GetInput()
    if not Webhook:ValidateInput(_o8112) then
      return
    end
    local _o8113, _o8114 = Utility:OptionSelected(_o8110["Webhook_Ping_Mode"]:GetOptions()), nil
    if _o8113 == "Everyone" then
      _o8114 = {Mode = "Everyone"}
    elseif _o8113 == "Specific User ID" then
      _o8114 = {Mode = "UserId", UserId = _o8110["Webhook_Ping_User_Id"]:GetInput()}
    end
    task.spawn(function()
      Webhook:SendEventMessage(_o8112, "LootPickup", {Name = _o8105, Rarity = _o8106, Position = _o8108, SessionCount = _o8109}, _o8114)
    end)
  end
  Sections[_o8103]:Toggle({Name = "Enable Auto Loot", KeybindEnabled = true, Default = false, Callback = function(_o8115)
    if not _o8115 then
      Utility:KillMaidInstance("AutoLoot")
      Utility:KillMaidInstance("AutoLootRestore")
      return
    end
    Maid.AutoLootRestore = function()
      SlayersLibrary:SetBusy("Loot", false)
    end
    Maid.AutoLoot = task.spawn(function()
      local _o8116, _o8117 = setmetatable({}, {__mode = "k"}), 0
      local function _o8118(_o8119)
        local _o8120 = NonomyLibrary:ReturnFeatures()
        local _o8121, _o8122, _o8123 = Utility:OptionSelected(_o8120["Item_Filter_Mode"]:GetOptions()), _o8120["Teleport_To_Loot"].State, _o8120["Loot_Range"]:GetValue()
        for _o8124, _o8125 in ipairs(SlayersLibrary:GetClaimableDrops()) do
          local _o8126, _o8127, _o8128 = SlayersLibrary:GetDropInfo(_o8125)
          local _o8129 = _o8120["Filter_Items"]:IsSelected(_o8126)
          local _o8130, _o8131 = _o8121 == "All Items" or _o8121 == "Whitelist" and _o8129 or _o8121 == "Blacklist" and not _o8129, (_o8125.Position - _o8119.Position).Magnitude <= (_o8122 and _o8123 or math.min(_o8123, 9))
          if _o8131 and _o8130 and _o8120["Rarity_Filter"]:IsSelected(_o8127) and os.clock() >= (_o8116[_o8125] or 0) then
            return _o8125, _o8126, _o8127, _o8128, _o8122
          end
        end
        return nil
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Loot"].State do
        local _o8132 = Utility:GetCharacter()
        local _o8133, _o8134 = _o8132 and _o8132:FindFirstChild("HumanoidRootPart"), false
        local _o8135, _o8136 = _o8133 and _o8133.CFrame, false
        while _o8133 and not SlayersLibrary:IsBusy("Chest") and NonomyLibrary:ReturnFeatures()["Enable_Auto_Loot"].State do
          local _o8137, _o8138, _o8139, _o8140, _o8141 = _o8118(_o8133)
          if not _o8137 then
            break
          end
          _o8116[_o8137] = os.clock() + 3
          if _o8141 and not _o8136 then
            SlayersLibrary:SetBusy("Loot", true)
            _o8136 = true
            task.wait(0.10000000000000001)
            _o8135 = _o8133.CFrame
          end
          if _o8141 then
            SlayersLibrary:MoveTo(CFrame.new(_o8137.Position + Vector3.new(0, 3, 0)))
            task.wait(0.14999999999999999)
          end
          local _o8142 = os.clock()
          repeat
            SlayersLibrary:ClaimDrop(_o8137)
            task.wait(0.20000000000000001)
          until not _o8137.Parent or _o8137:GetAttribute("DropClaimedBy") or os.clock() - _o8142 > 1.5
          if not _o8137.Parent or _o8137:GetAttribute("DropClaimedBy") == Utility:GetPlayer().UserId then
            _o8117 = _o8117 + 1
            _o8104(_o8138, _o8139, _o8140, _o8137.Position, _o8117)
          end
          _o8134 = true
          task.wait(NonomyLibrary:ReturnFeatures()["Loot_Delay"]:GetValue())
        end
        if _o8136 then
          SlayersLibrary:MoveTo(_o8135)
          SlayersLibrary:SetBusy("Loot", false)
        end
        if not _o8134 then
          task.wait(0.25)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8103]:CheckBox({Name = "Teleport To Loot", Default = true, Callback = function(_o8143)
  end}, "WriteHere")
  Sections[_o8103]:Slider({Name = "Loot Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 5, Default = 0.5, Callback = function(_o8144)
  end}, "WriteHere")
  Sections[_o8103]:Slider({Name = "Loot Range", DisplayMethod = "Round", Minimum = 10, Maximum = 10000, Default = 10000, Callback = function(_o8145)
  end}, "WriteHere")
  Sections[_o8103]:Dropdown({Name = "Rarity Filter", Search = false, Multi = true, Required = false, Options = SlayersLibrary.RarityNames, Default = table.clone(SlayersLibrary.RarityNames), Callback = function(_o8146)
  end}, "WriteHere")
  Sections[_o8103]:Dropdown({Name = "Item Filter Mode", Search = false, Multi = false, Required = true, Options = {"All Items", "Whitelist", "Blacklist"}, Default = 1, Callback = function(_o8147)
  end}, "WriteHere")
  Sections[_o8103]:Dropdown({Name = "Filter Items", Search = true, Multi = true, Required = false, Options = SlayersLibrary:GetItemNames(), Default = {}, Callback = function(_o8148)
  end}, "WriteHere")
  Sections[_o8103]:Divider()
  Sections[_o8103]:Toggle({Name = "Enable Auto Open Chests", KeybindEnabled = true, Default = false, Callback = function(_o8149)
    if not _o8149 then
      Utility:KillMaidInstance("AutoChests")
      Utility:KillMaidInstance("AutoChestsRestore")
      return
    end
    Maid.AutoChestsRestore = function()
      SlayersLibrary:SetBusy("Chest", false)
    end
    Maid.AutoChests = task.spawn(function()
      local _o8150 = setmetatable({}, {__mode = "k"})
      local function _o8151(_o8152)
        local _o8153 = NonomyLibrary:ReturnFeatures()
        local _o8154, _o8155 = _o8153["Teleport_To_Chest"].State, _o8153["Chest_Range"]:GetValue()
        for _o8156, _o8157 in ipairs(SlayersLibrary:GetOpenableChests()) do
          local _o8158 = (_o8157.Position - _o8152.Position).Magnitude <= (_o8154 and _o8155 or 9)
          if _o8158 and os.clock() >= (_o8150[_o8157.Chest] or 0) then
            return _o8157, _o8154
          end
        end
        return nil
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Chests"].State do
        local _o8159 = Utility:GetCharacter()
        local _o8160, _o8161 = _o8159 and _o8159:FindFirstChild("HumanoidRootPart"), false
        local _o8162, _o8163 = _o8160 and _o8160.CFrame, false
        while _o8160 and NonomyLibrary:ReturnFeatures()["Enable_Auto_Open_Chests"].State do
          local _o8164, _o8165 = _o8151(_o8160)
          if not _o8164 then
            break
          end
          _o8150[_o8164.Chest] = os.clock() + 3
          if _o8165 and not _o8163 then
            SlayersLibrary:SetBusy("Chest", true)
            _o8163 = true
            while SlayersLibrary:IsBusy("Loot") do
              task.wait(0.050000000000000003)
            end
            task.wait(0.10000000000000001)
            _o8162 = _o8160.CFrame
          end
          if _o8165 then
            SlayersLibrary:MoveTo(CFrame.new(_o8164.Position + Vector3.new(0, 3, 0)))
            task.wait(0.10000000000000001)
          end
          SlayersLibrary:OpenChest(_o8164.Prompt)
          local _o8166 = os.clock()
          repeat
            task.wait(0.050000000000000003)
          until not _o8164.Chest.Parent or _o8164.Chest:GetAttribute("IsOpen") or os.clock() - _o8166 > 1
          _o8161 = true
          task.wait(NonomyLibrary:ReturnFeatures()["Chest_Delay"]:GetValue())
        end
        if _o8163 then
          SlayersLibrary:MoveTo(_o8162)
          SlayersLibrary:SetBusy("Chest", false)
        end
        if not _o8161 then
          task.wait(0.25)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8103]:CheckBox({Name = "Teleport To Chest", Default = true, Callback = function(_o8167)
  end}, "WriteHere")
  Sections[_o8103]:Slider({Name = "Chest Delay", DisplayMethod = "Tenths", Minimum = 0, Maximum = 5, Default = 0.5, Callback = function(_o8168)
  end}, "WriteHere")
  Sections[_o8103]:Slider({Name = "Chest Range", DisplayMethod = "Round", Minimum = 10, Maximum = 10000, Default = 10000, Callback = function(_o8169)
  end}, "WriteHere")
  Sections[_o8103]:Divider()
  Sections[_o8103]:Paragraph({Header = "Setting it up!", Body = "To obtain your webhook link, navigate to the Discord server, edit the channel, and then go to integrations and add a new webhook."})
  Sections[_o8103]:Input({Name = "Discord Webhook", PreferenceGroup = "Webhooks", Placeholder = "https://discord.com/api/webhooks/...", AcceptedCharacters = "All", Callback = function(_o8170)
  end}, "Discord_Webhook_Link"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Discord_Webhook_Link"))
  Sections[_o8103]:Button({Name = "Test Discord Webhook", KeybindEnabled = true, Callback = function()
    local _o8171 = NonomyLibrary:ReturnFeatures()["Discord_Webhook_Link"]:GetInput()
    Webhook:TestDiscordWebhook(_o8171)
  end}, "WriteHere")
  Sections[_o8103]:CheckBox({Name = "Notify On Loot", PreferenceGroup = "Webhooks", Default = false, Callback = function(_o8172)
  end}, "Notify_On_Loot"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Notify_On_Loot"))
  Sections[_o8103]:Dropdown({Name = "Webhook Min Rarity", PreferenceGroup = "Webhooks", Search = false, Multi = false, Required = true, Options = SlayersLibrary.RarityNames, Default = 3, Callback = function(_o8173)
  end}, "Webhook_Min_Rarity"):UpdateSelection(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Min_Rarity"))
  Sections[_o8103]:Dropdown({Name = "Ping Mode", PreferenceGroup = "Webhooks", Required = true, Options = {"None", "Everyone", "Specific User ID"}, Default = 1, Callback = function(_o8174)
  end}, "Webhook_Ping_Mode"):UpdateSelection(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_Mode"))
  Sections[_o8103]:Input({Name = "Discord User ID To Ping", PreferenceGroup = "Webhooks", Placeholder = "123456789012345678", AcceptedCharacters = "All", Callback = function(_o8175)
  end}, "Webhook_Ping_User_Id"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_User_Id"))
  Sections[_o8103]:SubLabel({Text = "\"Specific User ID\" pings a Discord user ID, not your Roblox UserId. Get it from Discord by enabling Developer Mode, then right-click a user and Copy User ID."})
end
_o7784["Games/Project Slayers/Features/Auto Trainee.lua"] = function(...)
  local _o8176 = "Auto Trainee"
  local function _o8177(_o8178, _o8179)
    for _o8180 = 1, 3 do
      SlayersLibrary:MoveTo(_o8179)
      task.wait(0.59999999999999998)
      _o8178.HoldDuration = 0
      fireproximityprompt(_o8178)
      local _o8181 = os.clock()
      while not SlayersLibrary:IsTraining() and os.clock() - _o8181 < 1.5 do
        task.wait(0.050000000000000003)
      end
      if SlayersLibrary:IsTraining() then
        return true
      end
    end
    return false
  end
  local function _o8182(_o8183, _o8184, _o8185)
    local _o8186, _o8187, _o8188 = setmetatable({}, {__mode = "k"}), SlayersLibrary.TrainingSpots[_o8184], 1
    while NonomyLibrary:ReturnFeatures()[_o8183].State do
      local _o8189 = SlayersLibrary:GetNearestTrainingPrompt(_o8184, _o8186)
      if not _o8189 then
        SlayersLibrary:MoveTo(CFrame.new(_o8187[_o8188] + Vector3.new(0, 5, 0)))
        _o8188 = _o8188 % #_o8187 + 1
        task.wait(1)
      else
        if _o8177(_o8189, _o8189.Parent.CFrame + Vector3.new(0, 4, 0)) then
          task.wait(1)
          SlayersLibrary:SendTrainingStop(true)
          local _o8190 = os.clock()
          while SlayersLibrary:IsTraining() and os.clock() - _o8190 < 4 do
            task.wait(0.050000000000000003)
          end
          task.wait(_o8185)
        else
          _o8186[_o8189] = true
          task.delay(10, function()
            _o8186[_o8189] = nil
          end)
        end
        task.wait(0.5)
      end
    end
  end
  Sections[_o8176]:Toggle({Name = "Enable Auto Meditate", KeybindEnabled = true, Default = false, Callback = function(_o8191)
    if not _o8191 then
      Utility:KillMaidInstance("AutoMeditate")
      return
    end
    Maid.AutoMeditate = task.spawn(_o8182, "Enable_Auto_Meditate", "Meditation", 0)
  end}, "WriteHere")
  Sections[_o8176]:Toggle({Name = "Enable Auto Pushups", KeybindEnabled = true, Default = false, Callback = function(_o8192)
    if not _o8192 then
      Utility:KillMaidInstance("AutoPushups")
      return
    end
    Maid.AutoPushups = task.spawn(_o8182, "Enable_Auto_Pushups", "Pushups", 0)
  end}, "WriteHere")
  Sections[_o8176]:Toggle({Name = "Enable Auto Boulder Split", KeybindEnabled = true, Default = false, Callback = function(_o8193)
    if not _o8193 then
      Utility:KillMaidInstance("AutoBoulderSplit")
      return
    end
    Maid.AutoBoulderSplit = task.spawn(_o8182, "Enable_Auto_Boulder_Split", "Boulder Split", 12.5)
  end}, "WriteHere")
  Sections[_o8176]:Toggle({Name = "Enable Auto Boulder Push", KeybindEnabled = true, Default = false, Callback = function(_o8194)
    if not _o8194 then
      Utility:KillMaidInstance("AutoBoulderPush")
      return
    end
    Maid.AutoBoulderPush = task.spawn(function()
      local _o8195, _o8196, _o8197 = setmetatable({}, {__mode = "k"}), SlayersLibrary.TrainingSpots["Boulder Push"], 1
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Boulder_Push"].State do
        local _o8198 = SlayersLibrary:GetNearestTrainingPrompt("Boulder Push", _o8195)
        if not _o8198 then
          SlayersLibrary:MoveTo(CFrame.new(_o8196[_o8197] + Vector3.new(0, 5, 0)))
          _o8197 = _o8197 % #_o8196 + 1
          task.wait(1)
        else
          if _o8177(_o8198, _o8198.Parent.CFrame * CFrame.new(0, 2, 6)) then
            task.wait(0.5)
            local _o8199, _o8200, _o8201 = SlayersLibrary:GetTrainingGoalPosition(), SlayersLibrary:GetHeldBoulder(), Utility:GetCharacter()
            if _o8199 and _o8200 then
              SlayersLibrary:StreamAt(_o8199)
              _o8201:PivotTo(_o8201:GetPivot() + (_o8199 - _o8200.Position))
            end
            local _o8202 = os.clock()
            while SlayersLibrary:IsTraining() and os.clock() - _o8202 < 4 do
              task.wait(0.050000000000000003)
            end
            if SlayersLibrary:IsTraining() then
              SlayersLibrary:SendTrainingStop(false)
              task.wait(0.5)
            end
          else
            _o8195[_o8198] = true
            task.delay(10, function()
              _o8195[_o8198] = nil
            end)
          end
          task.wait(0.5)
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8176]:Toggle({Name = "Enable Auto Aim Training", KeybindEnabled = true, Default = false, Callback = function(_o8203)
    if not _o8203 then
      Utility:KillMaidInstance("AutoAimTraining")
      return
    end
    Maid.AutoAimTraining = task.spawn(_o8182, "Enable_Auto_Aim_Training", "Aim Training", 0)
  end}, "WriteHere")
  Sections[_o8176]:Toggle({Name = "Enable Auto Cup Training", KeybindEnabled = true, Default = false, Callback = function(_o8204)
    if not _o8204 then
      Utility:KillMaidInstance("AutoCupTraining")
      return
    end
    Maid.AutoCupTraining = task.spawn(_o8182, "Enable_Auto_Cup_Training", "Cup Game", 0)
  end}, "WriteHere")
end
_o7784["Games/Project Slayers/Features/Character Enhancements.lua"] = function(...)
  local _o8205 = "Character Enhancements"
  Sections[_o8205]:Toggle({Name = "Enable Dash Change", KeybindEnabled = true, Default = false, Callback = function(_o8206)
    if not _o8206 then
      Utility:KillMaidInstance("DashChange")
      Utility:KillMaidInstance("DashChangeRestore")
      return
    end
    local _o8207 = SlayersLibrary:GetDashDefaults()
    Maid.DashChangeRestore = function()
      SlayersLibrary:RestoreDashDefaults(_o8207)
    end
    Maid.DashChange = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Dash_Change"].State do
        local _o8208 = NonomyLibrary:ReturnFeatures()
        SlayersLibrary:SetDashSpeed(_o8208["Dash_Speed"]:GetValue())
        if _o8208["Dash_Type"]:IsSelected("Infinite") then
          SlayersLibrary:SetDashCooldown(0)
        else
          SlayersLibrary:SetDashCooldown(_o8208["Dash_Cooldown"]:GetValue())
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8205]:Slider({Name = "Dash Cooldown", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 15, Default = 0.10000000000000001, Callback = function(_o8209)
  end}, "WriteHere")
  Sections[_o8205]:Slider({Name = "Dash Speed", DisplayMethod = "Tenths", Minimum = 1, Maximum = 200, Default = 50, Callback = function(_o8210)
  end}, "WriteHere")
  Sections[_o8205]:Dropdown({Name = "Dash Type", Search = false, Multi = false, Required = true, Options = {"Delay", "Infinite"}, Default = 1, Callback = function(_o8211)
  end}, "WriteHere")
  Sections[_o8205]:Divider()
  Sections[_o8205]:Toggle({Name = "Enable Stamina Change", KeybindEnabled = true, Default = false, Callback = function(_o8212)
    if not _o8212 then
      Utility:KillMaidInstance("StaminaChange")
      Utility:KillMaidInstance("StaminaChangeRestore")
      return
    end
    local _o8213 = SlayersLibrary:GetStaminaCosts()
    Maid.StaminaChangeRestore = function()
      SlayersLibrary:RestoreStaminaCosts(_o8213)
    end
    Maid.StaminaChange = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Stamina_Change"].State do
        local _o8214 = NonomyLibrary:ReturnFeatures()
        if _o8214["Stamina_Type"]:IsSelected("Infinite") then
          SlayersLibrary:FillStamina(SlayersLibrary:GetStamina())
        else
          SlayersLibrary:ScaleStaminaCosts(_o8213, _o8214["Stamina_Multiplier"]:GetValue())
        end
        Services.RunService.Heartbeat:Wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o8205]:Slider({Name = "Stamina Multiplier", DisplayMethod = "Tenths", Minimum = 1, Maximum = 15, Default = 15, Callback = function(_o8215)
  end}, "WriteHere")
  Sections[_o8205]:Dropdown({Name = "Stamina Type", Search = false, Multi = false, Required = true, Options = {"Multiply", "Infinite"}, Default = 1, Callback = function(_o8216)
  end}, "WriteHere")
  Sections[_o8205]:Divider()
  Sections[_o8205]:Toggle({Name = "Enable Infinite Wall Climb", KeybindEnabled = true, Default = false, Callback = function(_o8217)
    if not _o8217 then
      Utility:KillMaidInstance("InfiniteWallClimb")
      return
    end
    Maid.InfiniteWallClimb = task.spawn(function()
      local _o8218, _o8219 = SlayersLibrary:GetClimbStates(), os.clock()
      while NonomyLibrary:ReturnFeatures()["Enable_Infinite_Wall_Climb"].State do
        if os.clock() - _o8219 > 1 then
          _o8218 = SlayersLibrary:GetClimbStates()
          _o8219 = os.clock()
        end
        SlayersLibrary:FillClimbStates(_o8218)
        Services.RunService.Heartbeat:Wait()
      end
    end)
  end}, "WriteHere")
  Sections[_o8205]:Toggle({Name = "Enable Infinite Double Jump", KeybindEnabled = true, Default = false, Callback = function(_o8220)
    if not _o8220 then
      Utility:KillMaidInstance("InfiniteDoubleJump")
      Utility:KillMaidInstance("InfiniteDoubleJumpRestore")
      return
    end
    local _o8221 = SlayersLibrary:GetDoubleJumpDefaults()
    Maid.InfiniteDoubleJumpRestore = function()
      if _o8221 then
        SlayersLibrary:SetDoubleJumpCosts(_o8221.Cooldown, _o8221.Stamina)
      end
    end
    Maid.InfiniteDoubleJump = task.spawn(function()
      local _o8222, _o8223 = SlayersLibrary:GetDoubleJumpFunctions(), os.clock()
      while NonomyLibrary:ReturnFeatures()["Enable_Infinite_Double_Jump"].State do
        if os.clock() - _o8223 > 1 then
          _o8222 = SlayersLibrary:GetDoubleJumpFunctions()
          _o8223 = os.clock()
        end
        SlayersLibrary:SetDoubleJumpCosts(0, 0)
        SlayersLibrary:ResetDoubleJump(_o8222)
        Services.RunService.Heartbeat:Wait()
      end
    end)
  end}, "WriteHere")
end
_o7784["Games/Project Slayers/Features/Clan Spinner.lua"] = function(...)
  local _o8224 = "Clan Spinner"
  Sections[_o8224]:Label({Text = "Info: Spins your clan until it lands one you picked or you run out of spins"})
  Sections[_o8224]:Divider()
  Sections[_o8224]:Toggle({Name = "Enable Auto Spin", KeybindEnabled = true, Default = false, Callback = function(_o8225)
    if not _o8225 then
      Utility:KillMaidInstance("AutoSpin")
      return
    end
    Maid.AutoSpin = task.spawn(function()
      local function _o8226(_o8227)
        SlayersLibrary:RunUi(function()
          Utility:Notify("Auto Spin", _o8227, 6)
        end)
        NonomyLibrary:ReturnFeatures()["Enable_Auto_Spin"]:UpdateState(false, true)
      end
      while NonomyLibrary:ReturnFeatures()["Enable_Auto_Spin"].State do
        local _o8228, _o8229 = NonomyLibrary:ReturnFeatures(), {}
        for _o8230, _o8231 in pairs(_o8228["Wanted_Clans"]:GetOptions()) do
          if _o8231 then
            _o8229[_o8230] = true
          end
        end
        if next(_o8229) == nil then
          return _o8226("Select at least one wanted clan first.")
        end
        local _o8232 = SlayersLibrary:GetClanSpinTotal()
        if not _o8232 or _o8232 <= 0 then
          return _o8226("You are out of clan spins.")
        end
        local _o8233 = SlayersLibrary:RequestClanSpin()
        if typeof(_o8233) ~= "string" then
          return _o8226("The server rejected the spin.")
        end
        task.wait(_o8228["Spin_Delay"]:GetValue())
        SlayersLibrary:CompleteClanSpin()
        if _o8229[_o8233] then
          return _o8226("Landed " .. _o8233 .. ".")
        end
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o8224]:Slider({Name = "Spin Delay", DisplayMethod = "Tenths", Minimum = 0.5, Maximum = 6, Default = 3.5, Callback = function(_o8234)
  end}, "WriteHere")
  Sections[_o8224]:Dropdown({Name = "Wanted Clans", Search = true, Multi = true, Required = false, Options = SlayersLibrary:GetClanNames(), Default = {}, Callback = function(_o8235)
  end}, "WriteHere")
end
_o7784["Games/Project Slayers/Features/Combat Enhancements.lua"] = function(...)
  local _o8236 = "Combat Enhancements"
  Sections[_o8236]:Toggle({Name = "Enable Stun Change", KeybindEnabled = true, Default = false, Callback = function(_o8237)
    if not _o8237 then
      Utility:KillMaidInstance("StunChange")
      Utility:KillMaidInstance("StunChangeAdded")
      return
    end
    local _o8238 = SlayersLibrary:GetValuesFolder()
    if not _o8238 then
      return
    end
    local _o8239, _o8240, _o8241 = 16, 0, 0
    local function _o8242(_o8243)
      if not SlayersLibrary:IsStunInstance(_o8243) then
        return
      end
      local _o8244, _o8245, _o8246 = NonomyLibrary:ReturnFeatures(), SlayersLibrary:GetStunRemaining(_o8243), 0
      SlayersLibrary:MarkStun(_o8245)
      if _o8244["Stun_Type"]:IsSelected("Reduced Stun") then
        _o8246 = _o8245 * (1 - _o8244["Reduced_Stun_Amount"]:GetValue() / 100)
      end
      local _o8247 = os.clock()
      _o8240 = _o8247 + _o8246
      _o8241 = math.max(_o8241, _o8247 + _o8245 + 0.25)
      if _o8246 <= 0 then
        _o8243:Destroy()
        return
      end
      task.delay(_o8246, function()
        if _o8243.Parent then
          _o8243:Destroy()
        end
      end)
    end
    for _o8248, _o8249 in ipairs(_o8238:GetChildren()) do
      _o8242(_o8249)
    end
    Maid.StunChangeAdded = _o8238.ChildAdded:Connect(_o8242)
    Maid.StunChange = Services.RunService.Heartbeat:Connect(function()
      local _o8250 = SlayersLibrary:GetHumanoid()
      if not _o8250 then
        return
      end
      local _o8251 = os.clock()
      if _o8251 > _o8241 then
        if _o8250.WalkSpeed > 0 then
          _o8239 = _o8250.WalkSpeed
        end
        return
      end
      if _o8251 >= _o8240 then
        SlayersLibrary:ClearKnockback()
        SlayersLibrary:ForceMovement(_o8250, _o8239)
      end
    end)
  end}, "WriteHere")
  Sections[_o8236]:Slider({Name = "Reduced Stun Amount", DisplayMethod = "Percent", Minimum = 1, Maximum = 100, Default = 50, Callback = function(_o8252)
  end}, "WriteHere")
  Sections[_o8236]:Dropdown({Name = "Stun Type", Search = false, Multi = false, Required = true, Options = {"No Stun", "Reduced Stun"}, Default = 1, Callback = function(_o8253)
  end}, "WriteHere")
  Sections[_o8236]:Divider()
  Sections[_o8236]:Toggle({Name = "Enable No Injury", KeybindEnabled = true, Default = false, Callback = function(_o8254)
    if not _o8254 then
      Utility:KillMaidInstance("NoInjury")
      return
    end
    local _o8255 = SlayersLibrary:GetValuesFolder()
    if not _o8255 then
      return
    end
    local function _o8256(_o8257)
      if SlayersLibrary:IsInjuryInstance(_o8257) then
        _o8257:Destroy()
      end
    end
    for _o8258, _o8259 in ipairs(_o8255:GetChildren()) do
      _o8256(_o8259)
    end
    Maid.NoInjury = _o8255.ChildAdded:Connect(_o8256)
  end}, "WriteHere")
  Sections[_o8236]:Toggle({Name = "Enable No Knockback", KeybindEnabled = true, Default = false, Callback = function(_o8260)
    if not _o8260 then
      Utility:KillMaidInstance("NoKnockback")
      Utility:KillMaidInstance("NoKnockbackCharacter")
      return
    end
    local _o8261 = Utility:GetPlayer()
    local function _o8262(_o8263)
      local _o8264 = _o8263:WaitForChild("HumanoidRootPart", 5)
      if not _o8264 then
        return
      end
      SlayersLibrary:ClearKnockback()
      Maid.NoKnockback = _o8264.ChildAdded:Connect(function(_o8265)
        if SlayersLibrary:IsKnockbackInstance(_o8265) then
          _o8265:Destroy()
        end
      end)
    end
    Maid.NoKnockbackCharacter = _o8261.CharacterAdded:Connect(_o8262)
    if _o8261.Character then
      task.spawn(_o8262, _o8261.Character)
    end
  end}, "WriteHere")
  Sections[_o8236]:Toggle({Name = "Enable No Ragdoll", KeybindEnabled = true, Default = false, Callback = function(_o8266)
    if not _o8266 then
      Utility:KillMaidInstance("AntiRagdoll")
      Utility:KillMaidInstance("AntiRagdollCharacter")
      Utility:KillMaidInstance("AntiRagdollValue")
      return
    end
    local _o8267, _o8268 = Utility:GetPlayer(), SlayersLibrary:GetValuesFolder()
    local function _o8269(_o8270)
      local _o8271 = _o8270:WaitForChild("Humanoid", 5)
      if not _o8271 then
        return
      end
      if _o8271:GetState() == Enum.HumanoidStateType.Physics then
        SlayersLibrary:ExitPhysics(_o8271)
      end
      Maid.AntiRagdoll = _o8271.StateChanged:Connect(function(_o8272, _o8273)
        if _o8273 == Enum.HumanoidStateType.Physics then
          SlayersLibrary:ExitPhysics(_o8271)
        end
      end)
    end
    Maid.AntiRagdollCharacter = _o8267.CharacterAdded:Connect(_o8269)
    if _o8267.Character then
      task.spawn(_o8269, _o8267.Character)
    end
    if _o8268 then
      local function _o8274(_o8275)
        if SlayersLibrary:IsRagdollInstance(_o8275) then
          SlayersLibrary:MarkStun(1)
          _o8275:Destroy()
        end
      end
      for _o8276, _o8277 in ipairs(_o8268:GetChildren()) do
        _o8274(_o8277)
      end
      Maid.AntiRagdollValue = _o8268.ChildAdded:Connect(_o8274)
    end
  end}, "WriteHere")
  Sections[_o8236]:Toggle({Name = "Enable No Debuffs", KeybindEnabled = true, Default = false, Callback = function(_o8278)
    if not _o8278 then
      Utility:KillMaidInstance("NoSlow")
      return
    end
    Maid.NoSlow = Services.RunService.Stepped:Connect(function()
      local _o8279 = SlayersLibrary:GetValuesFolder()
      if _o8279 then
        for _o8280, _o8281 in ipairs(_o8279:GetChildren()) do
          if SlayersLibrary:IsSlowInstance(_o8281) then
            _o8281:Destroy()
          end
        end
      end
      local _o8282 = SlayersLibrary:GetHumanoid()
      if _o8282 and SlayersLibrary:IsBlockSlowed(_o8282) then
        _o8282.WalkSpeed = SlayersLibrary:GetUnslowedSpeed(_o8282)
      end
    end)
  end}, "WriteHere")
  Sections[_o8236]:Divider()
  Sections[_o8236]:Toggle({Name = "Enable Block Cooldown Change", KeybindEnabled = true, Default = false, Callback = function(_o8283)
    if not _o8283 then
      Utility:KillMaidInstance("BlockChange")
      Utility:KillMaidInstance("BlockChangeRestore")
      return
    end
    local _o8284 = SlayersLibrary:GetBlockCooldown()
    if not _o8284 then
      return
    end
    Maid.BlockChangeRestore = function()
      SlayersLibrary:SetBlockCooldown(_o8284)
    end
    Maid.BlockChange = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Block_Cooldown_Change"].State do
        local _o8285 = NonomyLibrary:ReturnFeatures()
        if _o8285["Block_Cooldown_Type"]:IsSelected("No Cooldown") then
          SlayersLibrary:SetBlockCooldown(0)
        else
          SlayersLibrary:SetBlockCooldown(_o8285["Reduced_Block_Cooldown"]:GetValue())
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8236]:Slider({Name = "Reduced Block Cooldown", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 1, Callback = function(_o8286)
  end}, "WriteHere")
  Sections[_o8236]:Dropdown({Name = "Block Cooldown Type", Search = false, Multi = false, Required = true, Options = {"No Cooldown", "Reduced Cooldown"}, Default = 1, Callback = function(_o8287)
  end}, "WriteHere")
end
_o7784["Games/Project Slayers/Features/Enemy Farming.lua"] = function(...)
  local _o8288 = "Enemy Farming"
  Sections[_o8288]:Label({Text = "Info: Pick either nearest enemy farming or selected enemy farming"})
  Sections[_o8288]:Divider()
  Sections[_o8288]:Toggle({Name = "Nearest Enemy Farming", KeybindEnabled = true, Default = false, Callback = function(_o8289)
    if not _o8289 then
      if Maid.NearestEnemyFarming then
        Maid.NearestEnemyFarming.Stop()
      end
      Utility:KillMaidInstance("NearestEnemyFarming")
      return
    end
    local _o8290 = Utility:LoadAddon("AutoFarmAddon")
    _o8290.Mode = "Nearest"
    Maid.NearestEnemyFarming = AutoFarmLibrary.Initialize(_o8290.BuildOptions(false), _o8290)
    Maid.NearestEnemyFarming.Start()
  end}, "WriteHere")
  Sections[_o8288]:Toggle({Name = "Selected Enemy Farming", KeybindEnabled = true, Default = false, Callback = function(_o8291)
    if not _o8291 then
      if Maid.SelectedEnemyFarming then
        Maid.SelectedEnemyFarming.Stop()
      end
      Utility:KillMaidInstance("SelectedEnemyFarming")
      return
    end
    local _o8292 = Utility:LoadAddon("AutoFarmAddon")
    _o8292.Mode = "Selected"
    Maid.SelectedEnemyFarming = AutoFarmLibrary.Initialize(_o8292.BuildOptions(false), _o8292)
    Maid.SelectedEnemyFarming.Start()
  end}, "WriteHere")
  Sections[_o8288]:Divider()
  Sections[_o8288]:CheckBox({Name = "Orient To Enemy", Default = true, Callback = function(_o8293)
  end}, "Look-At_Target")
  Sections[_o8288]:CheckBox({Name = "Infinite Hit Chain", Default = true, Callback = function(_o8294)
  end}, "Continuous_M1_Chain")
  Sections[_o8288]:CheckBox({Name = "Auto Equip Weapon", Default = true, Callback = function(_o8295)
  end}, "WriteHere")
  Sections[_o8288]:CheckBox({Name = "Auto Use Skills", Default = false, Callback = function(_o8296)
    SlayersLibrary:SetSkillKeysVisible("Skill_Keys", _o8296)
  end}, "WriteHere")
  Sections[_o8288]:CheckBox({Name = "Kidnap Enemies", Default = false, Callback = function(_o8297)
  end}, "WriteHere")
  Sections[_o8288]:Divider()
  Sections[_o8288]:Slider({Name = "Search Range", Default = 500, Minimum = 50, Maximum = 2000, DisplayMethod = "Round", Callback = function(_o8298)
  end}, "WriteHere")
  Sections[_o8288]:Slider({Name = "Farm X Offset", Default = 0, Minimum = -15, Maximum = 15, DisplayMethod = "Round", Callback = function(_o8299)
  end}, "WriteHere")
  Sections[_o8288]:Slider({Name = "Farm Y Offset", Default = -6, Minimum = -15, Maximum = 15, DisplayMethod = "Round", Callback = function(_o8300)
  end}, "WriteHere")
  Sections[_o8288]:Slider({Name = "Farm Z Offset", Default = 0, Minimum = -15, Maximum = 15, DisplayMethod = "Round", Callback = function(_o8301)
  end}, "WriteHere")
  Sections[_o8288]:Slider({Name = "Kidnap Height", Default = 125, Minimum = 0, Maximum = 1000, DisplayMethod = "Round", Callback = function(_o8302)
  end}, "WriteHere")
  Sections[_o8288]:Divider()
  Sections[_o8288]:Dropdown({Name = "Target Priority", Search = false, Multi = false, Required = true, Options = {"Closest", "Lowest Health"}, Default = 1, Callback = function(_o8303)
  end}, "WriteHere")
  Sections[_o8288]:Dropdown({Name = "Enemy Types", Search = false, Multi = true, Required = true, Options = {"Mobs", "Bosses"}, Default = {"Mobs", "Bosses"}, Callback = function(_o8304)
    local _o8305 = NonomyLibrary:ReturnFeatures()["Select_Enemies"]
    if not _o8305 or not _o8304 then
      return
    end
    local _o8306 = {}
    for _o8307, _o8308 in pairs(_o8305:GetOptions()) do
      if _o8308 then
        table.insert(_o8306, _o8307)
      end
    end
    SlayersLibrary:ReplaceDropdownOptions(_o8305, SlayersLibrary:GetEnemyNames(_o8304), _o8306)
  end}, "WriteHere")
  Sections[_o8288]:Dropdown({Name = "Select Enemies", Search = true, Multi = true, Required = false, Options = SlayersLibrary:GetEnemyNames(), Default = {}, Callback = function(_o8309)
  end}, "WriteHere")
  Sections[_o8288]:Dropdown({Name = "Farm Weapon", Search = true, Multi = false, Required = true, Options = SlayersLibrary:GetWeaponNames(), Default = table.find(SlayersLibrary:GetWeaponNames(), "Combat") or 1, Callback = function(_o8310)
    SlayersLibrary:PreviewWeaponSkills(_o8310, "Auto_Use_Skills")
  end}, "WriteHere")
  Sections[_o8288]:Dropdown({Name = "Skill Keys", Search = false, Multi = true, Required = false, Options = SlayersLibrary:GetInitialSkillKeys(), Default = SlayersLibrary:GetInitialSkillKeys(), Callback = function(_o8311)
  end}, "WriteHere"):SetVisibility(NonomyLibrary:ReturnFeatures()["Auto_Use_Skills"].State)
end
_o7784["Games/Project Slayers/Features/Environment Enhancements.lua"] = function(...)
  local _o8312 = "Environment Enhancements"
  Sections[_o8312]:Toggle({Name = "Enable Walk On Water", KeybindEnabled = true, Default = false, Callback = function(_o8313)
    if not _o8313 then
      Utility:KillMaidInstance("WalkOnWater")
      Utility:KillMaidInstance("WalkOnWaterPlatform")
      return
    end
    local _o8314 = SlayersLibrary:CreateWaterPlatform()
    Maid.WalkOnWaterPlatform = _o8314
    Maid.WalkOnWater = Services.RunService.Stepped:Connect(function()
      local _o8315 = SlayersLibrary:GetHumanoid()
      local _o8316 = _o8315 and _o8315.RootPart
      if not _o8316 then
        SlayersLibrary:PlaceWaterPlatform(_o8314, Vector3.zero, nil)
        return
      end
      SlayersLibrary:PlaceWaterPlatform(_o8314, _o8316.Position, SlayersLibrary:GetWaterSurface(_o8316.Position))
    end)
  end}, "WriteHere")
  Sections[_o8312]:Toggle({Name = "Enable No Drown", KeybindEnabled = true, Default = false, Callback = function(_o8317)
    if not _o8317 then
      Utility:KillMaidInstance("NoDrown")
      return
    end
    local _o8318 = SlayersLibrary:GetMinigameSettings()
    if not _o8318 then
      return
    end
    local _o8319 = _o8318.Get
    _o8318.Get = function(_o8320, ...)
      if _o8320 == "NoDrowning" then
        return true
      end
      return _o8319(_o8320, ...)
    end
    Maid.NoDrown = function()
      _o8318.Get = _o8319
    end
  end}, "WriteHere")
  Sections[_o8312]:Divider()
  Sections[_o8312]:Toggle({Name = "Enable Swim Speed", KeybindEnabled = true, Default = false, Callback = function(_o8321)
    if not _o8321 then
      Utility:KillMaidInstance("SwimSpeed")
      return
    end
    Maid.SwimSpeed = Services.RunService.Stepped:Connect(function()
      local _o8322, _o8323 = SlayersLibrary:GetSwimState(), NonomyLibrary:ReturnFeatures()["Swim_Speed"]:GetValue()
      if _o8322 == 3 then
        local _o8324 = SlayersLibrary:GetSwimVelocity()
        if _o8324 then
          SlayersLibrary:ScaleSwimVelocity(_o8324, _o8323)
        end
      elseif _o8322 == 1 then
        local _o8325 = SlayersLibrary:GetHumanoid()
        if _o8325 and _o8325.WalkSpeed > 0 then
          _o8325.WalkSpeed = _o8323
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o8312]:Slider({Name = "Swim Speed", DisplayMethod = "Round", Minimum = 8, Maximum = 100, Default = 32, Callback = function(_o8326)
  end}, "WriteHere")
  Sections[_o8312]:Divider()
  Sections[_o8312]:Toggle({Name = "Enable Unlock Map", KeybindEnabled = true, Default = false, Callback = function(_o8327)
    if not _o8327 then
      Utility:KillMaidInstance("UnlockMap")
      Utility:KillMaidInstance("UnlockMapRestore")
      Utility:KillMaidInstance("UnlockMapTravel")
      return
    end
    local _o8328 = SlayersLibrary:GetArchives()
    if not _o8328 then
      return
    end
    local _o8329, _o8330 = {{Name = "Regions", Names = SlayersLibrary:GetRegionNames(), Added = {}}, {Name = "Shrines", Names = SlayersLibrary:GetShrineNames(), Added = {}}, {Name = "Bosses", Names = SlayersLibrary:GetBossCodes(), Added = {}}}, {}
    Maid.UnlockMapRestore = function()
      for _o8331, _o8332 in ipairs(_o8329) do
        local _o8333 = _o8328:FindFirstChild(_o8332.Name)
        if _o8333 then
          SlayersLibrary:RemoveFromArchive(_o8333, _o8332.Added)
          if _o8330[_o8332.Name] then
            _o8333:Destroy()
          end
        end
      end
    end
    local _o8334 = SlayersLibrary:GetSignalEvent()
    if _o8334 then
      local _o8335 = _o8334.ToServer
      _o8334.ToServer = function(_o8336, ...)
        if _o8336 == "TravelShrine" then
          local _o8337 = SlayersLibrary:GetShrineCFrame((...))
          if _o8337 then
            SlayersLibrary:TeleportTo(_o8337)
          end
        end
        return _o8335(_o8336, ...)
      end
      Maid.UnlockMapTravel = function()
        _o8334.ToServer = _o8335
      end
    end
    Maid.UnlockMap = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Unlock_Map"].State do
        for _o8338, _o8339 in ipairs(_o8329) do
          local _o8340, _o8341 = SlayersLibrary:EnsureArchiveValue(_o8328, _o8339.Name)
          if _o8341 then
            _o8330[_o8339.Name] = true
          end
          for _o8342, _o8343 in ipairs(SlayersLibrary:MergeArchive(_o8340, _o8339.Names)) do
            table.insert(_o8339.Added, _o8343)
          end
        end
        task.wait(1)
      end
    end)
  end}, "WriteHere")
end
_o7784["Games/Project Slayers/Features/Event Notify.lua"] = function(...)
  local _o8344 = "Event Notify"
  local function _o8345(_o8346, _o8347, _o8348)
    local _o8349 = NonomyLibrary:ReturnFeatures()
    if not _o8349["Notify_Events"]:IsSelected(_o8346) then
      return
    end
    local _o8350 = _o8349["Event_Webhook_Link"]:GetInput()
    if not Webhook:ValidateInput(_o8350) then
      return
    end
    local _o8351, _o8352 = Utility:OptionSelected(_o8349["Event_Ping_Mode"]:GetOptions()), nil
    if _o8351 == "Everyone" then
      _o8352 = {Mode = "Everyone"}
    elseif _o8351 == "Specific User ID" then
      _o8352 = {Mode = "UserId", UserId = _o8349["Event_Ping_User_Id"]:GetInput()}
    end
    task.spawn(function()
      Webhook:SendEventMessage(_o8350, _o8347, _o8348, _o8352)
    end)
  end
  Sections[_o8344]:Toggle({Name = "Enable Notify Happened", KeybindEnabled = true, Default = false, Callback = function(_o8353)
    if not _o8353 then
      Utility:KillMaidInstance("EventNotify")
      return
    end
    Maid.EventNotify = task.spawn(function()
      local _o8354 = false
      while NonomyLibrary:ReturnFeatures()["Enable_Notify_Happened"].State do
        local _o8355 = SlayersLibrary:IsInDungeonShops()
        if _o8355 and not _o8354 then
          Utility:Notify("Event Notify", "Dungeon Completed", 5)
          _o8345("Dungeon Completed", "DungeonCompleted", {})
        end
        _o8354 = _o8355
        task.wait(0.5)
      end
    end)
  end}, "WriteHere")
  Sections[_o8344]:Dropdown({Name = "Notify Events", PreferenceGroup = "Webhooks", Search = false, Multi = true, Required = true, Options = {"Dungeon Completed"}, Default = {"Dungeon Completed"}, Callback = function(_o8356)
  end}, "WriteHere"):UpdateSelection(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Notify_Events"))
  Sections[_o8344]:Dropdown({Name = "Ping Mode", PreferenceGroup = "Webhooks", Required = true, Options = {"None", "Everyone", "Specific User ID"}, Default = 1, Callback = function(_o8357)
  end}, "Event_Ping_Mode"):UpdateSelection(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Event_Ping_Mode"))
  Sections[_o8344]:Input({Name = "Discord User ID To Ping", PreferenceGroup = "Webhooks", Placeholder = "123456789012345678", AcceptedCharacters = "All", Callback = function(_o8358)
  end}, "Event_Ping_User_Id"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Event_Ping_User_Id"))
  Sections[_o8344]:Divider()
  Sections[_o8344]:Paragraph({Header = "Setting it up!", Body = "To obtain your webhook link, navigate to the Discord server, edit the channel, and then go to integrations and add a new webhook."})
  Sections[_o8344]:Input({Name = "Discord Webhook", PreferenceGroup = "Webhooks", Placeholder = "https://discord.com/api/webhooks/...", AcceptedCharacters = "All", Callback = function(_o8359)
  end}, "Event_Webhook_Link"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Event_Webhook_Link"))
  Sections[_o8344]:Button({Name = "Test Discord Webhook", KeybindEnabled = true, Callback = function()
    local _o8360 = NonomyLibrary:ReturnFeatures()["Event_Webhook_Link"]:GetInput()
    Webhook:TestDiscordWebhook(_o8360)
  end}, "WriteHere")
  Sections[_o8344]:SubLabel({Text = "\"Specific User ID\" pings a Discord user ID, not your Roblox UserId. Get it from Discord by enabling Developer Mode, then right-click a user and Copy User ID."})
end
_o7784["Games/Project Slayers/Features/Game Teleports.lua"] = function(...)
  local _o8361 = "Game Teleports"
  Sections[_o8361]:Button({Name = "Teleport To Destination", KeybindEnabled = true, Callback = function()
    local _o8362 = NonomyLibrary:ReturnFeatures()
    local _o8363, _o8364 = _o8362["Teleport_Category"]:GetSelected(), _o8362["Teleport_Destination"]:GetSelected()
    if typeof(_o8363) ~= "string" or typeof(_o8364) ~= "string" then
      return
    end
    local _o8365 = SlayersLibrary:GetTeleportDestinations(_o8363)[_o8364]
    if not _o8365 then
      return
    end
    task.spawn(SlayersLibrary.TeleportToDestination, SlayersLibrary, _o8365)
  end}, "WriteHere")
  Sections[_o8361]:Dropdown({Name = "Teleport Category", Search = false, Multi = false, Required = true, Options = SlayersLibrary.TeleportCategories, Default = 1, Callback = function(_o8366)
    local _o8367, _o8368 = NonomyLibrary:ReturnFeatures()["Teleport_Destination"], NonomyLibrary:ReturnFeatures()["Teleport_Category"]
    if not _o8367 or not _o8368 then
      return
    end
    local _o8369 = SlayersLibrary:GetTeleportDestinationNames(_o8368:GetSelected())
    SlayersLibrary:ReplaceDropdownOptions(_o8367, _o8369, _o8369[1])
  end}, "WriteHere")
  Sections[_o8361]:Dropdown({Name = "Teleport Destination", Search = true, Multi = false, Required = true, Options = SlayersLibrary:GetTeleportDestinationNames(SlayersLibrary.TeleportCategories[1]), Default = 1, Callback = function(_o8370)
  end}, "WriteHere")
end
_o7784["Games/Project Slayers/Features/Hit Aura.lua"] = function(...)
  local _o8371 = "Hit Aura"
  Sections[_o8371]:Label({Text = "Info: This feature is experimental and may be buggy. Use with caution."})
  Sections[_o8371]:Divider()
  Sections[_o8371]:Toggle({Name = "Enable Hit Aura", KeybindEnabled = true, Default = false, Callback = function(_o8372)
    if not _o8372 then
      Utility:KillMaidInstance("HitAura")
      Utility:KillMaidInstance("HitAuraRestore")
      return
    end
    local _o8373, _o8374, _o8375 = Instance.new("IntValue"), 0, 0
    _o8373.Value = 1
    Maid.HitAuraRestore = function()
      _o8373:Destroy()
    end
    Maid.HitAura = Services.RunService.Heartbeat:Connect(function()
      if os.clock() < _o8375 then
        return
      end
      local _o8376 = NonomyLibrary:ReturnFeatures()
      local _o8377 = SlayersLibrary:GetNearbyTargets(_o8376["Aura_Range"]:GetValue(), _o8376["Hit_Players"].State, _o8376["Hit_Enemies"].State)
      if #_o8377 == 0 then
        return
      end
      _o8374 = _o8374 % #_o8377 + 1
      SlayersLibrary:FaceTarget(_o8377[_o8374].Model)
      local _o8378 = SlayersLibrary:Swing(_o8373, _o8376["Hit_Aura_Chain"].State)
      if _o8378 then
        _o8375 = os.clock() + _o8378
      end
    end)
  end}, "WriteHere")
  Sections[_o8371]:CheckBox({Name = "Hit Enemies", Default = true, Callback = function(_o8379)
  end}, "WriteHere")
  Sections[_o8371]:CheckBox({Name = "Hit Players", Default = false, Callback = function(_o8380)
  end}, "WriteHere")
  Sections[_o8371]:CheckBox({Name = "Infinite Hit Chain", Default = false, Callback = function(_o8381)
  end}, "Hit_Aura_Chain")
  Sections[_o8371]:Slider({Name = "Aura Range", DisplayMethod = "Round", Minimum = 3, Maximum = 12, Default = 7, Callback = function(_o8382)
  end}, "WriteHere")
end
_o7784["Games/Project Slayers/Features/Perception Options.lua"] = function(...)
  local _o8383 = "Perception Options"
  Sections[_o8383]:Toggle({Name = "Entity ESP", KeybindEnabled = true, Default = false, Callback = function(_o8384)
    if not _o8384 then
      if Maid.EntityESP ~= nil then
        Maid.EntityESP.Disable()
      end
      Maid.EntityESP = nil
      return
    end
    local _o8385 = workspace:FindFirstChild("Humanoids")
    local _o8386 = _o8385 and _o8385:FindFirstChild("Regions")
    if not _o8386 then
      return
    end
    Maid.EntityESP = PerceptionLibrary.AddEntityFolder(_o8386, "Entities", {ShowBoxes = true, ShowName = true, ShowHealth = true, ShowDistance = true, ShowHealthbar = true, ShowSkeletons = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["ESP_Color"].Color}, {ConfirmTarget = function(_o8387)
      return SlayersLibrary:IsEnemyModel(_o8387) and not SlayersLibrary.ExcludedEnemies[_o8387.Parent.Name]
    end, GetPosition = function(_o8388)
        local _o8389 = _o8388:FindFirstChild("HumanoidRootPart")
        if not _o8389 then
          return nil
        end
        if not SlayersLibrary:IsEnemyTypeAllowed(NonomyLibrary:ReturnFeatures()["Entity_Types"]:GetOptions(), SlayersLibrary:IsBossModel(_o8388)) then
          return nil
        end
        return _o8389.Position
      end}, true)
  end}, "WriteHere")
  Sections[_o8383]:Dropdown({Name = "Entity Types", Search = false, Multi = true, Required = true, Options = {"Mobs", "Bosses"}, Default = {"Mobs", "Bosses"}, Callback = function(_o8390)
  end}, "WriteHere")
  Sections[_o8383]:ColorPicker({Name = "ESP Color", Default = Color3.fromRGB(255, 0, 0), Callback = function(_o8391)
  end}, "WriteHere")
  Sections[_o8383]:Divider()
  Sections[_o8383]:Toggle({Name = "Chest ESP", KeybindEnabled = true, Default = false, Callback = function(_o8392)
    if not _o8392 then
      if Maid.ChestESP ~= nil then
        Maid.ChestESP.Disable()
      end
      Maid.ChestESP = nil
      return
    end
    local _o8393 = workspace:FindFirstChild("Chests")
    if not _o8393 then
      return
    end
    Maid.ChestESP = PerceptionLibrary.AddEntityFolder(_o8393, "Chests", {ShowBoxes = true, ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Chest_Color"].Color}, {GetPosition = function(_o8394)
      if _o8394:GetAttribute("IsOpen") then
        return nil
      end
      return SlayersLibrary:GetInstancePosition(_o8394)
    end, GetName = function(_o8395)
        local _o8396 = tostring(_o8395:GetAttribute("ChestId") or _o8395.Name)
        return _o8395:GetAttribute("ChestState") == "Locked" and _o8396 .. " (Locked)" or _o8396
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Chest_Color"].Color
        end})
  end}, "WriteHere")
  Sections[_o8383]:ColorPicker({Name = "Chest Color", Default = Color3.fromRGB(255, 215, 0), Callback = function(_o8397)
  end}, "WriteHere")
  Sections[_o8383]:Divider()
  Sections[_o8383]:Toggle({Name = "Loot ESP", KeybindEnabled = true, Default = false, Callback = function(_o8398)
    if not _o8398 then
      if Maid.LootESP ~= nil then
        Maid.LootESP.Disable()
      end
      Maid.LootESP = nil
      return
    end
    local _o8399 = workspace:FindFirstChild("LootDrops")
    if not _o8399 then
      return
    end
    local _o8400 = setmetatable({}, {__mode = "k"})
    local function _o8401(_o8402)
      if not _o8400[_o8402] then
        local _o8403, _o8404 = SlayersLibrary:GetDropInfo(_o8402)
        _o8400[_o8402] = {Name = _o8403, Rarity = _o8404}
      end
      return _o8400[_o8402]
    end
    Maid.LootESP = PerceptionLibrary.AddEntityFolder(_o8399, "Loot", {ShowName = true, ShowDistance = true, DefaultESPColor = Color3.fromRGB(255, 255, 255)}, {ConfirmTarget = function(_o8405)
      return _o8405:IsA("BasePart")
    end, GetPosition = function(_o8406)
        if _o8406:GetAttribute("DropClaimedBy") or not SlayersLibrary:IsDropMine(_o8406) then
          return nil
        end
        return _o8406.Position
      end, GetName = function(_o8407)
          local _o8408 = _o8401(_o8407)
          return _o8408.Name .. " (" .. _o8408.Rarity .. ")"
        end, GetEntityColor = function(_o8409)
            return SlayersLibrary.RarityColors[_o8401(_o8409).Rarity] or Color3.fromRGB(255, 255, 255)
          end})
  end}, "WriteHere")
  Sections[_o8383]:SubLabel({Text = "Loot ESP colors each drop by its rarity."})
  Sections[_o8383]:Divider()
  Sections[_o8383]:Toggle({Name = "Horse ESP", KeybindEnabled = true, Default = false, Callback = function(_o8410)
    if not _o8410 then
      if Maid.HorseESP ~= nil then
        Maid.HorseESP.Disable()
      end
      Maid.HorseESP = nil
      return
    end
    local _o8411 = workspace:FindFirstChild("Humanoids")
    local _o8412 = _o8411 and _o8411:FindFirstChild("Regions")
    if not _o8412 then
      return
    end
    Maid.HorseESP = PerceptionLibrary.AddEntityFolder(_o8412, "Horses", {ShowBoxes = true, ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Horse_Color"].Color}, {ConfirmTarget = function(_o8413)
      return SlayersLibrary:IsHorseModel(_o8413)
    end, GetPosition = function(_o8414)
        return SlayersLibrary:GetInstancePosition(_o8414)
      end, GetEntityColor = function()
          return NonomyLibrary:ReturnFeatures()["Horse_Color"].Color
        end}, true)
  end}, "WriteHere")
  Sections[_o8383]:ColorPicker({Name = "Horse Color", Default = Color3.fromRGB(160, 110, 60), Callback = function(_o8415)
  end}, "WriteHere")
  Sections[_o8383]:Divider()
  Sections[_o8383]:Toggle({Name = "NPC ESP", KeybindEnabled = true, Default = false, Callback = function(_o8416)
    if not _o8416 then
      if Maid.NPCESP ~= nil then
        Maid.NPCESP.Disable()
      end
      Maid.NPCESP = nil
      return
    end
    local _o8417 = SlayersLibrary:GetNpcPositions()
    Maid.NPCESP = PerceptionLibrary.AddEntityFolder(function()
      return _o8417
    end, "NPCs", {ShowBoxes = true, ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["NPC_Color"].Color}, {GetEntityColor = function()
        return NonomyLibrary:ReturnFeatures()["NPC_Color"].Color
      end})
  end}, "WriteHere")
  Sections[_o8383]:ColorPicker({Name = "NPC Color", Default = Color3.fromRGB(80, 200, 255), Callback = function(_o8418)
  end}, "WriteHere")
  Sections[_o8383]:Divider()
  Sections[_o8383]:Toggle({Name = "Location ESP", KeybindEnabled = true, Default = false, Callback = function(_o8419)
    if not _o8419 then
      if Maid.LocationESP ~= nil then
        Maid.LocationESP.Disable()
      end
      Maid.LocationESP = nil
      return
    end
    local _o8420 = SlayersLibrary:GetLocationPositions(NonomyLibrary:ReturnFeatures()["Location_Types"]:GetOptions())
    Maid.LocationESP = PerceptionLibrary.AddEntityFolder(function()
      return _o8420
    end, "Locations", {ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Location_Color"].Color}, {GetEntityColor = function()
        return NonomyLibrary:ReturnFeatures()["Location_Color"].Color
      end})
  end}, "WriteHere")
  Sections[_o8383]:Dropdown({Name = "Location Types", Search = false, Multi = true, Required = true, Options = {"Shrines", "Regions"}, Default = {"Shrines", "Regions"}, Callback = function(_o8421)
  end}, "WriteHere")
  Sections[_o8383]:ColorPicker({Name = "Location Color", Default = Color3.fromRGB(190, 120, 255), Callback = function(_o8422)
  end}, "WriteHere")
end
_o7784["Games/Project Slayers/Features/Player Info.lua"] = function(...)
  local _o8423 = "Player Info"
  local function _o8424(_o8425, _o8426, _o8427, _o8428)
    return _o8425.Changed:Connect(function(_o8429)
      if not _o8428[_o8427][_o8429] then
        _o8426[_o8427] = _o8429
      end
    end)
  end
  Sections[_o8423]:Toggle({Name = "Enable Level Change", KeybindEnabled = true, Default = false, Callback = function(_o8430)
    if not _o8430 then
      Utility:KillMaidInstance("LevelChange")
      Utility:KillMaidInstance("LevelChangeRestore")
      return
    end
    local _o8431 = SlayersLibrary:GetPlayerInfoValues()
    if not _o8431 or not _o8431.Goal or not _o8431.Current then
      return
    end
    local _o8432, _o8433 = {Goal = _o8431.Goal.Value, Current = _o8431.Current.Value}, {Goal = {}, Current = {}}
    local _o8434 = {_o8424(_o8431.Goal, _o8432, "Goal", _o8433), _o8424(_o8431.Current, _o8432, "Current", _o8433)}
    Maid.LevelChangeRestore = function()
      for _o8435, _o8436 in ipairs(_o8434) do
        _o8436:Disconnect()
      end
      _o8431.Goal.Value = _o8432.Goal
      _o8431.Current.Value = _o8432.Current
    end
    Maid.LevelChange = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Level_Change"].State do
        local _o8437 = NonomyLibrary:ReturnFeatures()
        local _o8438 = _o8437["Visual_Level"]:GetValue() * 60
        local _o8439 = math.floor(_o8438 * math.min(_o8437["Exp_Progress"]:GetValue(), 99) / 100)
        _o8433.Goal[_o8438] = true
        _o8433.Current[_o8439] = true
        if _o8431.Goal.Value ~= _o8438 then
          _o8431.Goal.Value = _o8438
        end
        if _o8431.Current.Value ~= _o8439 then
          _o8431.Current.Value = _o8439
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8423]:Toggle({Name = "Enable Money Change", KeybindEnabled = true, Default = false, Callback = function(_o8440)
    if not _o8440 then
      Utility:KillMaidInstance("MoneyChange")
      Utility:KillMaidInstance("MoneyChangeRestore")
      return
    end
    local _o8441 = SlayersLibrary:GetPlayerInfoValues()
    if not _o8441 or not _o8441.Wen then
      return
    end
    local _o8442, _o8443 = {Wen = _o8441.Wen.Value}, {Wen = {}}
    local _o8444 = _o8424(_o8441.Wen, _o8442, "Wen", _o8443)
    Maid.MoneyChangeRestore = function()
      _o8444:Disconnect()
      _o8441.Wen.Value = _o8442.Wen
    end
    Maid.MoneyChange = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Money_Change"].State do
        local _o8445 = tonumber(NonomyLibrary:ReturnFeatures()["Money_Amount"]:GetInput()) or 0
        _o8443.Wen[_o8445] = true
        if _o8441.Wen.Value ~= _o8445 then
          _o8441.Wen.Value = _o8445
        end
        task.wait(0.10000000000000001)
      end
    end)
  end}, "WriteHere")
  Sections[_o8423]:Slider({Name = "Visual Level", DisplayMethod = "Round", Minimum = 1, Maximum = 225, Default = 50, Callback = function(_o8446)
  end}, "WriteHere")
  Sections[_o8423]:Slider({Name = "Exp Progress", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 50, Callback = function(_o8447)
  end}, "WriteHere")
  Sections[_o8423]:Input({Name = "Money Amount", Default = "1000000", PlaceholderText = "1000000", AcceptedCharacters = "Numeric", ClearOnFocus = false, Callback = function(_o8448)
  end})
end
_o7784["Games/Project Slayers/Features/Spoof Buffs.lua"] = function(...)
  local _o8449 = "Spoof Buffs"
  Sections[_o8449]:Toggle({Name = "Enable Buff Spoof", KeybindEnabled = true, Default = false, Callback = function(_o8450)
    if not _o8450 then
      Utility:KillMaidInstance("Buffs")
      Utility:KillMaidInstance("BuffsValue")
      return
    end
    local _o8451 = SlayersLibrary:GetValuesFolder()
    if not _o8451 then
      return
    end
    local _o8452 = SlayersLibrary:CreateBuff(_o8451)
    Maid.BuffsValue = _o8452
    Maid.Buffs = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Enable_Buffs"].State do
        if _o8452.Parent ~= _o8451 then
          _o8452.Parent = _o8451
        end
        for _o8453, _o8454 in ipairs(SlayersLibrary.BuffStats) do
          SlayersLibrary:SetBuffStat(_o8452, _o8454.Stat, NonomyLibrary:ReturnFeatures()[_o8454.Flag]:GetValue() / _o8454.Scale)
        end
        SlayersLibrary:SetBuffStat(_o8452, "Sun Immunity", NonomyLibrary:ReturnFeatures()["Sun_Immunity_Buff"].State)
        task.wait(0.10000000000000001)
      end
    end)
  end}, "Enable_Buffs")
  Sections[_o8449]:Divider()
  Sections[_o8449]:Slider({Name = "Movement Speed Buff", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 25, Callback = function(_o8455)
  end}, "WriteHere")
  Sections[_o8449]:Slider({Name = "Run Speed Buff", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 25, Callback = function(_o8456)
  end}, "WriteHere")
  Sections[_o8449]:Slider({Name = "Jump Power Buff", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 25, Callback = function(_o8457)
  end}, "WriteHere")
  Sections[_o8449]:Slider({Name = "Dash Speed Buff", DisplayMethod = "Percent", Minimum = 0, Maximum = 100, Default = 25, Callback = function(_o8458)
  end}, "WriteHere")
  Sections[_o8449]:Slider({Name = "Breath Duration Buff", DisplayMethod = "Round", Minimum = 0, Maximum = 20, Default = 4, Callback = function(_o8459)
  end}, "WriteHere")
  Sections[_o8449]:Slider({Name = "Night Illumination Buff", DisplayMethod = "Round", Minimum = 0, Maximum = 10, Default = 2, Callback = function(_o8460)
  end}, "WriteHere")
  Sections[_o8449]:CheckBox({Name = "Sun Immunity Buff", Default = false, Callback = function(_o8461)
  end}, "WriteHere")
end
_o7784["Games/Project Slayers/Library/SlayersLibrary.lua"] = function(...)
  local _o8462 = {}
  local function _o8463(_o8464, ...)
    local _o8465 = _o8464
    for _o8466, _o8467 in ipairs({...}) do
      _o8465 = _o8465 and _o8465:FindFirstChild(_o8467)
    end
    if not _o8465 then
      return nil
    end
    local _o8468, _o8469 = pcall(require, _o8465)
    return _o8468 and _o8469 or nil
  end
  function _o8462.GetDashConfig(_o8470)
    return _o8463(Services.ReplicatedStorage, "Skills", "Misc", "Dashes", "Config")
  end
  function _o8462.GetDashSkillInfo(_o8471)
    local _o8472 = _o8463(Services.ReplicatedStorage, "CAM", "Global", "PlayerProfile")
    return _o8472 and _o8472.skill_info and _o8472.skill_info.Dash or nil
  end
  function _o8462.GetDashDefaults(_o8473)
    local _o8474, _o8475 = _o8473:GetDashConfig(), _o8473:GetDashSkillInfo()
    if not _o8474 or not _o8475 then
      return nil
    end
    return {Speed = _o8474.DASH_SPEED, Cooldown = _o8475.Cooldown}
  end
  function _o8462.SetDashSpeed(_o8476, _o8477)
    local _o8478 = _o8476:GetDashConfig()
    if _o8478 then
      _o8478.DASH_SPEED = _o8477
    end
  end
  function _o8462.SetDashCooldown(_o8479, _o8480)
    local _o8481 = _o8479:GetDashSkillInfo()
    if _o8481 then
      _o8481.Cooldown = _o8480
    end
  end
  function _o8462.RestoreDashDefaults(_o8482, _o8483)
    if not _o8483 then
      return
    end
    _o8482:SetDashSpeed(_o8483.Speed)
    _o8482:SetDashCooldown(_o8483.Cooldown)
  end
  function _o8462.GetStamina(_o8484)
    local _o8485 = Services.ReplicatedStorage:FindFirstChild("Player_Service")
    _o8485 = _o8485 and _o8485:FindFirstChild("Values")
    _o8485 = _o8485 and _o8485:FindFirstChild(Utility:GetPlayer().Name)
    return _o8485 and _o8485:FindFirstChild("Stamina") or nil
  end
  function _o8462.FillStamina(_o8486, _o8487)
    if _o8487 and _o8487.Value ~= _o8487.MaxValue then
      _o8487.Value = _o8487.MaxValue
    end
  end
  function _o8462.GetStaminaCosts(_o8488)
    local _o8489, _o8490 = _o8463(Services.ReplicatedStorage, "CAM", "Global", "PlayerProfile"), {}
    for _o8491, _o8492 in pairs(_o8489 and _o8489.skill_info or {}) do
      if typeof(_o8492) == "table" and typeof(_o8492.Stamina) == "number" then
        _o8490[_o8492] = _o8492.Stamina
      end
    end
    return _o8490
  end
  function _o8462.ScaleStaminaCosts(_o8493, _o8494, _o8495)
    for _o8496, _o8497 in pairs(_o8494) do
      _o8496.Stamina = _o8497 / _o8495
    end
  end
  function _o8462.RestoreStaminaCosts(_o8498, _o8499)
    for _o8500, _o8501 in pairs(_o8499) do
      _o8500.Stamina = _o8501
    end
  end
  _o8462.DungeonRewards = {{Name = "Trophies", Type = "Points"}, {Name = "Fortune", Type = "Fortune"}, {Name = "Extra Life", Type = "ExtraLife"}, {Name = "Revive", Type = "Revive"}, {Name = "Potion", Type = "Potion"}, {Name = "Heal", Type = "Heal"}, {Name = "Stat", Type = "Stat"}, {Name = "Events", Type = "Event"}}
  _o8462.DungeonRecoveryTypes = {"Heal", "Potion"}
  _o8462.DungeonBlockedEvents = {BareHands = true, IronDiscipline = true, Pacifist = true}
  function _o8462.GetDungeonRewardNames(_o8502)
    local _o8503 = {}
    for _o8504, _o8505 in ipairs(_o8502.DungeonRewards) do
      table.insert(_o8503, _o8505.Name)
    end
    return _o8503
  end
  function _o8462.IsInDungeon(_o8506)
    return workspace:GetAttribute("Minigame") == "Ouwigahara" and workspace:GetAttribute("MinigameState") == "Climbing"
  end
  function _o8462.IsInDungeonLobby(_o8507)
    return workspace:GetAttribute("Minigame") == "Ouwigahara" and workspace:GetAttribute("MinigameState") == "Lobby" and Utility:GetPlayer():GetAttribute("InShops") ~= true
  end
  function _o8462.IsInDungeonShops(_o8508)
    return workspace:GetAttribute("Minigame") == "Ouwigahara" and Utility:GetPlayer():GetAttribute("InShops") == true
  end
  function _o8462.IsInMinigamePlace(_o8509)
    return workspace:GetAttribute("IsMinigame") == true
  end
  function _o8462.GetPortalPrompt(_o8510)
    local _o8511 = workspace:FindFirstChild("Map")
    local _o8512 = _o8511 and _o8511:FindFirstChild("OuwigaharaPromptPad")
    local _o8513 = _o8512 and _o8512:FindFirstChild("Ouwigahara", true)
    return _o8513 and _o8513:IsA("ProximityPrompt") and _o8513.Enabled and _o8513 or nil
  end
  function _o8462.EnterPortal(_o8514)
    local _o8515 = Utility:GetCharacter()
    local _o8516, _o8517 = _o8515 and _o8515:FindFirstChild("HumanoidRootPart"), workspace:FindFirstChild("Map")
    local _o8518 = _o8517 and _o8517:FindFirstChild("OuwigaharaPortal")
    if not _o8516 or not _o8518 then
      return
    end
    local _o8519 = _o8514:GetPortalPrompt()
    if not _o8519 then
      _o8514:MoveTo(CFrame.new(_o8518:GetPivot().Position + Vector3.new(0, 0, 12)))
      return
    end
    if _o8519.Parent:IsA("BasePart") and (_o8516.Position - _o8519.Parent.Position).Magnitude > _o8519.MaxActivationDistance - 2 then
      _o8514:MoveTo(CFrame.new(_o8519.Parent.Position + Vector3.new(0, 4, 0)))
    end
    fireproximityprompt(_o8519)
  end
  _o8462.FishingRods = {"Basic Fishing Rod", "Rare Fishing Rod", "Legendary Fishing Rod"}
  _o8462.FishingCastModes = {"Closest Water", "Mouse Position"}
  _o8462.FishingBaits = {"None", "Worm", "Fish Head", "Golden Tentacle", "Drowned Lure"}
  _o8462.ToolbarKeys = {"One", "Two", "Three", "Four", "Five"}
  function _o8462.GetBarKeepup(_o8520)
    return _o8463(Services.ReplicatedStorage, "CAM", "Client", "Components", "NonePackagedMisc", "Minigames", "BarKeepup")
  end
  function _o8462.GetInventoryEntry(_o8521, _o8522)
    local _o8523 = _o8521:GetSlotData()
    local _o8524 = _o8523 and _o8523:FindFirstChild("Inventory")
    local _o8525 = _o8524 and _o8524:FindFirstChild("Inventory")
    return _o8525 and _o8525:FindFirstChild(_o8522) or nil
  end
  function _o8462.GetItemAmount(_o8526, _o8527)
    local _o8528 = _o8526:GetInventoryEntry(_o8527)
    if not _o8528 then
      return 0
    end
    local _o8529 = _o8528:FindFirstChild("Amount")
    return _o8529 and _o8529.Value or 1
  end
  function _o8462.GetEquippedItemName(_o8530)
    local _o8531 = Utility:GetPlayer()
    local _o8532 = _o8531:FindFirstChild("Items_Config")
    local _o8533, _o8534 = _o8532 and _o8532:FindFirstChild("Equipped"), _o8530:GetSlotData()
    local _o8535 = _o8534 and _o8534:FindFirstChild("Inventory")
    local _o8536, _o8537, _o8538 = _o8535 and _o8535:FindFirstChild("Toolbar"), _o8535 and _o8535:FindFirstChild("Inventory"), _o8533 and _o8530.ToolbarKeys[_o8533.Value]
    local _o8539 = _o8538 and _o8536 and _o8536:FindFirstChild(_o8538)
    if not _o8539 or _o8539.Value == 0 or not _o8537 then
      return nil
    end
    for _o8540, _o8541 in ipairs(_o8537:GetChildren()) do
      local _o8542 = _o8541:FindFirstChild("Id")
      if _o8542 and _o8542.Value == _o8539.Value then
        return _o8541.Name
      end
    end
    return nil
  end
  function _o8462.IsRodEquipped(_o8543)
    local _o8544 = _o8543:GetEquippedItemName()
    return _o8544 ~= nil and string.find(_o8544, "Fishing Rod", 1, true) ~= nil
  end
  function _o8462.GetEquippedBaitName(_o8545)
    local _o8546 = _o8545:GetSlotData()
    local _o8547 = _o8546 and _o8546:FindFirstChild("Misc")
    local _o8548, _o8549 = _o8547 and _o8547:FindFirstChild("EquippedBaitId"), _o8546 and _o8546:FindFirstChild("Inventory") and _o8546.Inventory:FindFirstChild("Inventory")
    if not _o8548 or _o8548.Value == 0 or not _o8549 then
      return "None"
    end
    for _o8550, _o8551 in ipairs(_o8549:GetChildren()) do
      local _o8552 = _o8551:FindFirstChild("Id")
      if _o8552 and _o8552.Value == _o8548.Value then
        return _o8551.Name
      end
    end
    return "None"
  end
  function _o8462.EquipBait(_o8553, _o8554)
    local _o8555, _o8556 = _o8553:GetSignalEvent(), _o8554 ~= "None" and _o8553:GetInventoryEntry(_o8554) or nil
    local _o8557 = _o8556 and _o8556:FindFirstChild("Id")
    if not _o8555 or _o8554 ~= "None" and not _o8557 then
      return false
    end
    _o8555.ToServer("EquipBait", _o8557 and _o8557.Value or 0)
    return true
  end
  function _o8462.GetMouseWorldPosition(_o8558)
    local _o8559, _o8560 = _o8463(Services.ReplicatedStorage, "CAM", "Client", "Controllers", "Platform_Handler"), _o8463(Services.ReplicatedStorage, "ToolScripts", "Rare Fishing Rod", "Rare Fishing Rod")
    return _o8559 and _o8559.mousepos(nil, _o8560 and _o8560.MouseParams) or nil
  end
  function _o8462.GetWaterCastPosition(_o8561, _o8562)
    local _o8563 = Utility:GetCharacterTimeout()
    local _o8564, _o8565 = _o8563 and _o8563:FindFirstChild("HumanoidRootPart"), Services.CollectionService
    local _o8566, _o8567 = _o8565:GetTagged("SwimParts"), {}
    if not _o8564 or #_o8566 == 0 then
      return nil
    end
    for _o8568, _o8569 in ipairs(_o8566) do
      table.insert(_o8567, _o8569.Parent or _o8569)
    end
    local _o8570 = RaycastParams.new()
    _o8570.FilterType = Enum.RaycastFilterType.Include
    _o8570.FilterDescendantsInstances = _o8567
    _o8570.BruteForceAllSlow = true
    local _o8571 = Vector3.new(_o8564.CFrame.LookVector.X, 0, _o8564.CFrame.LookVector.Z).Unit
    for _o8572 = 0, 3 do
      local _o8573 = math.max(_o8562 * (1 - _o8572 * 0.25), 6)
      for _o8574 = 0, 15 do
        local _o8575 = math.rad(math.ceil(_o8574 / 2) * 22.5) * (_o8574 % 2 == 0 and 1 or -1)
        local _o8576 = CFrame.Angles(0, _o8575, 0):VectorToWorldSpace(_o8571)
        local _o8577 = _o8564.Position + _o8576 * _o8573
        local _o8578 = math.max(_o8577.Y, _o8564.Position.Y) + 50
        local _o8579 = workspace:Raycast(Vector3.new(_o8577.X, _o8578, _o8577.Z), Vector3.new(0, -(_o8578 - _o8577.Y + 75), 0), _o8570)
        local _o8580 = _o8579 and _o8579.Instance
        local _o8581 = _o8580 and (_o8580.Name == "TouchPart" and _o8580 or _o8580.Name == "Texture" and _o8580.Parent and _o8580.Parent:FindFirstChild("TouchPart"))
        if _o8581 and _o8565:HasTag(_o8581, "SwimParts") then
          return _o8579.Position
        end
      end
    end
    return nil
  end
  function _o8462.CastRod(_o8582, _o8583)
    local _o8584 = _o8582:GetSignalEvent()
    if not _o8584 then
      return false
    end
    _o8584.ToServer("Tool_Mouse", "Down", _o8583)
    task.wait(0.050000000000000003)
    _o8584.ToServer("Tool_Mouse", "Up", _o8583)
    return true
  end
  function _o8462.GetBobber(_o8585, _o8586)
    local _o8587 = Utility:GetCharacterTimeout()
    local _o8588, _o8589, _o8590, _o8591 = _o8587 and _o8587:FindFirstChild("HumanoidRootPart"), workspace:FindFirstChild("Debree"), _o8586
    if not _o8588 or not _o8589 then
      return nil
    end
    for _o8592, _o8593 in ipairs(_o8589:GetChildren()) do
      if string.find(_o8593.Name, "^FishingLine_") then
        local _o8594 = (_o8593:GetPivot().Position - _o8588.Position).Magnitude
        if _o8594 <= _o8590 then
          _o8591, _o8590 = _o8593, _o8594
        end
      end
    end
    return _o8591
  end
  function _o8462.GetNearestCatch(_o8595, _o8596)
    local _o8597 = Utility:GetCharacterTimeout()
    local _o8598, _o8599, _o8600, _o8601, _o8602 = _o8597 and _o8597:FindFirstChild("HumanoidRootPart"), workspace:FindFirstChild("Debree"), _o8596
    if not _o8598 or not _o8599 then
      return nil, nil
    end
    for _o8603, _o8604 in ipairs(_o8599:GetChildren()) do
      local _o8605 = string.find(_o8604.Name, "^FishingCatch_") and _o8604:FindFirstChildWhichIsA("ProximityPrompt", true)
      local _o8606 = _o8605 and (_o8604:GetPivot().Position - _o8598.Position).Magnitude
      if _o8605 and _o8605.Enabled and _o8606 <= _o8600 then
        _o8601, _o8602, _o8600 = _o8604, _o8605, _o8606
      end
    end
    return _o8601, _o8602
  end
  function _o8462.CollectCatch(_o8607, _o8608, _o8609)
    local _o8610 = Utility:GetCharacterTimeout()
    local _o8611, _o8612 = _o8610 and _o8610:FindFirstChild("HumanoidRootPart"), _o8609.Parent
    if not _o8611 or not _o8612:IsA("BasePart") then
      return false
    end
    local _o8613, _o8614, _o8615, _o8616 = _o8611.CFrame, _o8609.MaxActivationDistance - 2, os.clock(), false
    while _o8608.Parent and (_o8611.Position - _o8612.Position).Magnitude > _o8614 and os.clock() - _o8615 < 6 do
      _o8607:MoveTo(CFrame.new(_o8612.Position + Vector3.new(0, 3, 0)), true)
      _o8616 = true
      task.wait(0.40000000000000002)
    end
    local _o8617 = _o8611.Anchored
    _o8611.Anchored = true
    _o8609:InputHoldBegin()
    task.wait(_o8609.HoldDuration + 0.20000000000000001)
    _o8609:InputHoldEnd()
    _o8611.Anchored = _o8617
    task.wait(0.29999999999999999)
    if _o8616 then
      _o8607:MoveTo(_o8613, true)
    end
    return _o8608.Parent == nil
  end
  function _o8462.GetBarOffset(_o8618)
    local _o8619 = Utility:GetUserInterface():FindFirstChild("Misc")
    if not _o8619 then
      return nil
    end
    for _o8620, _o8621 in ipairs(_o8619:GetDescendants()) do
      local _o8622 = _o8621.Name == "tracker" and _o8621.Parent and _o8621.Parent:FindFirstChild("Bar")
      if _o8622 then
        return _o8621.AbsolutePosition.Y + _o8621.AbsoluteSize.Y / 2 - (_o8622.AbsolutePosition.Y + _o8622.AbsoluteSize.Y / 2)
      end
    end
    return nil
  end
  function _o8462.SetMouseHeld(_o8623, _o8624)
    local _o8625 = workspace.CurrentCamera.ViewportSize
    Services.VirtualInputManager:SendMouseButtonEvent(_o8625.X / 2, _o8625.Y / 2, 0, _o8624, game, 1)
  end
  function _o8462.SetBarStatus(_o8626, _o8627, _o8628, _o8629)
    if not _o8627 then
      return
    end
    _o8626:RunUi(function()
      _o8627:UpdateName(_o8628)
      _o8627:SetProgress(_o8629)
    end)
  end
  function _o8462.GetPermitStampPrompt(_o8630)
    local _o8631 = workspace:FindFirstChild("Permit Stamp1")
    local _o8632 = _o8631 and _o8631:FindFirstChild("Permit Stamp", true)
    return _o8632 and _o8632:IsA("ProximityPrompt") and _o8632 or nil
  end
  function _o8462.GetReadyPrompt(_o8633)
    local _o8634 = workspace:FindFirstChild("Map")
    _o8634 = _o8634 and _o8634:FindFirstChild("Minigame Map")
    local _o8635 = _o8634 and _o8634:FindFirstChild("ReadyUp", true)
    return _o8635 and _o8635:IsA("ProximityPrompt") and _o8635.Enabled and _o8635 or nil
  end
  function _o8462.PressPrompt(_o8636, _o8637)
    local _o8638 = Utility:GetCharacter()
    local _o8639 = _o8638 and _o8638:FindFirstChild("HumanoidRootPart")
    if not _o8639 or not _o8637.Parent:IsA("BasePart") then
      return
    end
    if (_o8639.Position - _o8637.Parent.Position).Magnitude > _o8637.MaxActivationDistance - 2 then
      _o8636:MoveTo(CFrame.new(_o8637.Parent.Position + Vector3.new(0, 4, 0)))
    end
    fireproximityprompt(_o8637)
  end
  function _o8462.GetHealthPercent(_o8640)
    local _o8641 = Utility:GetCharacter()
    local _o8642 = _o8641 and _o8641:FindFirstChildOfClass("Humanoid")
    if not _o8642 or _o8642.MaxHealth <= 0 then
      return 100
    end
    return _o8642.Health / _o8642.MaxHealth * 100
  end
  function _o8462.GetDungeonOffers(_o8643)
    return Utility:GetPlayer():FindFirstChild("OuwigaharaOffers")
  end
  function _o8462.GetDungeonCards(_o8644, _o8645)
    local _o8646 = {}
    for _o8647, _o8648 in ipairs(_o8645:GetChildren()) do
      local _o8649, _o8650 = _o8648:GetAttribute("Rarity") or 0, tonumber(string.match(tostring(_o8648:GetAttribute("Title")), "x(%d+%.?%d*) points"))
      table.insert(_o8646, {Id = _o8648.Name, Type = _o8648:GetAttribute("Type"), Rarity = _o8649, Score = _o8648:GetAttribute("Type") == "Event" and (_o8650 or 1) + _o8649 / 100 or _o8649, Blocked = _o8644.DungeonBlockedEvents[tostring(_o8648:GetAttribute("Event"))] == true, Guaranteed = _o8648:GetAttribute("Guaranteed") == true})
    end
    table.sort(_o8646, function(_o8651, _o8652)
      return (tonumber(_o8651.Id) or 0) < (tonumber(_o8652.Id) or 0)
    end)
    return _o8646
  end
  function _o8462.FindDungeonCard(_o8653, _o8654, _o8655)
    local _o8656
    for _o8657, _o8658 in ipairs(_o8654) do
      if not _o8658.Blocked and table.find(_o8655, _o8658.Type) and (not _o8656 or _o8658.Score > _o8656.Score) then
        _o8656 = _o8658
      end
    end
    return _o8656
  end
  function _o8462.GetGuaranteedDungeonCard(_o8659, _o8660)
    for _o8661, _o8662 in ipairs(_o8660) do
      if _o8662.Guaranteed then
        return _o8662
      end
    end
    return nil
  end
  function _o8462.SendDungeonRequest(_o8663, _o8664)
    local _o8665 = _o8663:GetSignalEvent()
    if _o8665 then
      _o8665.ToServer("OuwigaharaRequest", _o8664)
    end
  end
  _o8462.TrainingSpots = {Meditation = {Vector3.new(-1635.0699999999999, 315.80000000000001, -198.33000000000001), Vector3.new(-1890.5, 315.30000000000001, 34)}, Pushups = {Vector3.new(-1680.24, 315.80000000000001, -200), Vector3.new(-1887.2, 315.30000000000001, 77.599999999999994)}, ["Boulder Push"] = {Vector3.new(-311.60000000000002, 1072, -579.5), Vector3.new(-311.60000000000002, 1072, -559.5)}, ["Cup Game"] = {Vector3.new(-1893.5, 315.69999999999999, -3.6000000000000001), Vector3.new(-1591.0999999999999, 316.5, -200.59999999999999)}, ["Aim Training"] = {Vector3.new(-1491.0599999999999, 314.33999999999997, -112.62), Vector3.new(-1499.5699999999999, 314.94999999999999, -155.49000000000001)}, ["Boulder Split"] = {Vector3.new(-1046.8, 1131, -628.79999999999995), Vector3.new(-1046.8, 1131, -604.79999999999995)}}
  function _o8462.GetNearestTrainingPrompt(_o8666, _o8667, _o8668)
    local _o8669 = workspace:FindFirstChild("Training")
    _o8669 = _o8669 and _o8669:FindFirstChild(_o8667)
    local _o8670 = Utility:GetCharacter()
    local _o8671, _o8672, _o8673 = _o8670 and _o8670:FindFirstChild("HumanoidRootPart"), math.huge
    for _o8674, _o8675 in ipairs(_o8669 and _o8669:GetDescendants() or {}) do
      if _o8675:IsA("ProximityPrompt") and _o8675.Enabled and _o8675.Parent:IsA("BasePart") and not (_o8668 and _o8668[_o8675]) then
        local _o8676 = _o8671 and (_o8671.Position - _o8675.Parent.Position).Magnitude or 0
        if _o8676 < _o8672 then
          _o8673, _o8672 = _o8675, _o8676
        end
      end
    end
    return _o8673
  end
  function _o8462.IsTraining(_o8677)
    local _o8678 = _o8677:GetValuesFolder()
    return _o8678 ~= nil and _o8678:FindFirstChild("Training") ~= nil
  end
  function _o8462.GetTrainingGoalPosition(_o8679)
    local _o8680 = _o8679:GetValuesFolder()
    local _o8681 = _o8680 and _o8680:FindFirstChild("Training")
    local _o8682 = _o8681 and _o8681:GetAttribute("GoalPosition")
    return typeof(_o8682) == "Vector3" and _o8682 or nil
  end
  function _o8462.GetHeldBoulder(_o8683)
    local _o8684 = Utility:GetCharacter()
    local _o8685, _o8686 = _o8684 and _o8684:FindFirstChild("HumanoidRootPart"), workspace:FindFirstChild("Debree")
    for _o8687, _o8688 in ipairs(_o8686 and _o8686:GetChildren() or {}) do
      local _o8689 = _o8688:IsA("BasePart") and _o8688.Name == "Boulder" and _o8688:FindFirstChild("Weld")
      if _o8689 and _o8689.Part0 == _o8685 then
        return _o8688
      end
    end
    return nil
  end
  function _o8462.SendTrainingStop(_o8690, _o8691)
    local _o8692 = _o8690:GetSignalEvent()
    if _o8692 then
      _o8692.ToServer("training_signaler", "Stop", _o8691)
    end
  end
  function _o8462.GetClanNames(_o8693)
    local _o8694 = _o8463(Services.ReplicatedStorage, "CAM", "Global", "Spinners")
    local _o8695, _o8696 = pcall(function()
      return _o8694.Clan.Pool()
    end)
    local _o8697 = {}
    for _o8698, _o8699 in ipairs(_o8695 and _o8696 or {}) do
      table.insert(_o8697, _o8699)
    end
    table.sort(_o8697)
    return _o8697
  end
  function _o8462.GetClanSpinTotal(_o8700)
    local _o8701 = Services.ReplicatedStorage
    local _o8702, _o8703 = _o8463(_o8701, "CAM", "Global", "SpinBalance"), _o8463(_o8701, "CAM", "Global", "Utility")
    local _o8704, _o8705 = pcall(_o8703.GetData, _o8703:GetPlayer(), true)
    if not _o8702 or not _o8704 or not _o8705 then
      return nil
    end
    return _o8702.Total(_o8705, true)
  end
  function _o8462.GetSignalFunction(_o8706)
    local _o8707 = Services.ReplicatedStorage:FindFirstChild("Communication")
    _o8707 = _o8707 and _o8707:FindFirstChild("ServerAndClient")
    _o8707 = _o8707 and _o8707:FindFirstChild("Signals")
    _o8707 = _o8707 and _o8707:FindFirstChild("SignalFunction")
    return _o8707 and _o8707:FindFirstChild("Function") or nil
  end
  function _o8462.RequestClanSpin(_o8708)
    local _o8709 = _o8708:GetSignalFunction()
    if not _o8709 then
      return nil
    end
    local _o8710, _o8711 = pcall(_o8709.InvokeServer, _o8709, "ClanSpin")
    return _o8710 and _o8711 or nil
  end
  function _o8462.CompleteClanSpin(_o8712)
    local _o8713 = _o8712:GetSignalEvent()
    if _o8713 then
      _o8713.ToServer("ClanSpinComplete")
    end
  end
  function _o8462.GetClimbStates(_o8714)
    local _o8715 = {}
    for _o8716, _o8717 in ipairs(getgc(true)) do
      if typeof(_o8717) == "table" and rawget(_o8717, "CurrentStamina") and rawget(_o8717, "MaxClimbTime") then
        table.insert(_o8715, _o8717)
      end
    end
    return _o8715
  end
  function _o8462.FillClimbStates(_o8718, _o8719)
    for _o8720, _o8721 in ipairs(_o8719) do
      local _o8722 = _o8721.MaxClimbTime * 0.98999999999999999
      if _o8721.CurrentStamina < _o8722 then
        _o8721.CurrentStamina = _o8722
      end
    end
  end
  function _o8462.GetDoubleJumpSkillInfo(_o8723)
    local _o8724 = _o8463(Services.ReplicatedStorage, "CAM", "Global", "PlayerProfile")
    return _o8724 and _o8724.skill_info and _o8724.skill_info["Double Jump"] or nil
  end
  function _o8462.GetDoubleJumpDefaults(_o8725)
    local _o8726 = _o8725:GetDoubleJumpSkillInfo()
    if not _o8726 then
      return nil
    end
    return {Cooldown = _o8726.Cooldown, Stamina = _o8726.Stamina}
  end
  function _o8462.SetDoubleJumpCosts(_o8727, _o8728, _o8729)
    local _o8730 = _o8727:GetDoubleJumpSkillInfo()
    if _o8730 then
      _o8730.Cooldown = _o8728
      _o8730.Stamina = _o8729
    end
  end
  function _o8462.GetDoubleJumpFunctions(_o8731)
    local _o8732 = {}
    for _o8733, _o8734 in ipairs(getgc(false)) do
      if typeof(_o8734) == "function" and debug.info(_o8734, "n") == "doDoubleJump" then
        table.insert(_o8732, _o8734)
      end
    end
    return _o8732
  end
  function _o8462.ResetDoubleJump(_o8735, _o8736)
    for _o8737, _o8738 in ipairs(_o8736) do
      if debug.getupvalues(_o8738)[5] == true then
        debug.setupvalue(_o8738, 5, false)
      end
    end
  end
  _o8462.StunNames = {Stun = true, CombatStun = true, Strict_Stun = true}
  function _o8462.GetValuesFolder(_o8739)
    local _o8740 = Services.ReplicatedStorage:FindFirstChild("Player_Service")
    _o8740 = _o8740 and _o8740:FindFirstChild("Values")
    return _o8740 and _o8740:FindFirstChild(Utility:GetPlayer().Name) or nil
  end
  function _o8462.GetHumanoid(_o8741)
    local _o8742 = Utility:GetCharacter()
    return _o8742 and _o8742:FindFirstChildOfClass("Humanoid") or nil
  end
  function _o8462.IsStunInstance(_o8743, _o8744)
    return _o8743.StunNames[_o8744.Name] == true
  end
  function _o8462.GetStunRemaining(_o8745, _o8746)
    local _o8747 = _o8746:GetAttribute("_OuwDebrisAt")
    if typeof(_o8747) ~= "number" then
      return 0
    end
    return math.max(0, _o8747 - workspace:GetServerTimeNow())
  end
  function _o8462.ForceMovement(_o8748, _o8749, _o8750)
    if _o8749.WalkSpeed ~= _o8750 then
      _o8749.WalkSpeed = _o8750
    end
    if not _o8749.AutoRotate then
      _o8749.AutoRotate = true
    end
  end
  _o8462.KnockbackNames = {combat_knockback = true, combat_knockbackLast = true, air_combo_bp = true}
  function _o8462.IsKnockbackInstance(_o8751, _o8752)
    return _o8751.KnockbackNames[_o8752.Name] == true
  end
  function _o8462.ClearKnockback(_o8753)
    local _o8754 = Utility:GetCharacter()
    local _o8755 = _o8754 and _o8754:FindFirstChild("HumanoidRootPart")
    if not _o8755 then
      return
    end
    for _o8756, _o8757 in ipairs(_o8755:GetChildren()) do
      if _o8753:IsKnockbackInstance(_o8757) then
        _o8757:Destroy()
      end
    end
  end
  function _o8462.IsInjuryInstance(_o8758, _o8759)
    return _o8759.Name == "LowHealth"
  end
  function _o8462.GetTargetPosition(_o8760, _o8761)
    if typeof(_o8761) ~= "Instance" or not _o8761:IsA("Model") then
      return nil
    end
    local _o8762 = _o8761:FindFirstChild("HumanoidRootPart")
    if _o8762 then
      return _o8762.Position
    end
    local _o8763 = _o8760:GetPartyPosition(_o8761)
    if _o8763 then
      return _o8763
    end
    local _o8764, _o8765 = pcall(_o8761.GetPivot, _o8761)
    return _o8764 and _o8765.Position or nil
  end
  function _o8462.GetPartyPosition(_o8766, _o8767)
    local _o8768, _o8769 = Services.Players:GetPlayerFromCharacter(_o8767), _o8767:GetAttribute("partyId")
    if not _o8768 or typeof(_o8769) ~= "string" then
      return nil
    end
    local _o8770 = Services.ReplicatedStorage:FindFirstChild("Player_Service")
    _o8770 = _o8770 and _o8770:FindFirstChild("Parties")
    local _o8771 = _o8770 and _o8770:FindFirstChild(_o8769)
    local _o8772 = _o8771 and _o8771:FindFirstChild(tostring(_o8768.UserId))
    local _o8773 = _o8772 and _o8772:GetAttribute("Position")
    if typeof(_o8773) == "string" then
      local _o8774, _o8775, _o8776 = string.match(_o8773, "([^,%s]+),%s*([^,%s]+),%s*([^,%s]+)")
      _o8774, _o8775, _o8776 = tonumber(_o8774), tonumber(_o8775), tonumber(_o8776)
      return _o8774 and _o8775 and _o8776 and Vector3.new(_o8774, _o8775, _o8776) or nil
    end
    return typeof(_o8773) == "Vector3" and _o8773 or nil
  end
  function _o8462.GetTargets(_o8777)
    local _o8778, _o8779 = Services.Players, {}
    for _o8780, _o8781 in ipairs(_o8778:GetPlayers()) do
      if _o8781 ~= Utility:GetPlayer() and _o8781.Character then
        table.insert(_o8779, _o8781.Character)
      end
    end
    return _o8779
  end
  function _o8462.GetPivotDistance(_o8782, _o8783, _o8784)
    local _o8785, _o8786 = _o8782:GetTargetPosition(_o8783), _o8782:GetTargetPosition(_o8784)
    if not _o8785 or not _o8786 then
      return 0
    end
    return math.round((_o8785 - _o8786).Magnitude)
  end
  _o8462.RagdollNames = {RagDoll = true, Ragdoll = true, ragdoll = true, ragDoll = true}
  function _o8462.IsRagdollInstance(_o8787, _o8788)
    return _o8787.RagdollNames[_o8788.Name] == true
  end
  function _o8462.ExitPhysics(_o8789, _o8790)
    _o8790:ChangeState(Enum.HumanoidStateType.GettingUp)
  end
  function _o8462.IsSlowInstance(_o8791, _o8792)
    local _o8793 = _o8792:GetAttribute("Movement_Speed_Factor")
    if typeof(_o8793) == "number" and _o8793 < 0 and Services.CollectionService:HasTag(_o8792, "Stats") then
      return true
    end
    return _o8792.Name == "Movement Speed Factor" and _o8792:IsA("ValueBase") and typeof(_o8792.Value) == "number" and _o8792.Value < 0
  end
  function _o8462.IsBlockSlowed(_o8794, _o8795)
    if _o8795.WalkSpeed ~= 4 then
      return false
    end
    local _o8796, _o8797 = _o8794:GetValuesFolder(), _o8795.RootPart
    return _o8796 and _o8796:FindFirstChild("Blocking") ~= nil or _o8797 ~= nil and _o8797:FindFirstChild("skill_slow") ~= nil
  end
  function _o8462.GetUnslowedSpeed(_o8798, _o8799)
    local _o8800, _o8801 = Services.ReplicatedStorage, Utility:GetPlayer()
    local _o8802, _o8803, _o8804, _o8805 = _o8463(_o8800, "CAM", "Client", "Modules", "GamePlay", "Run_Handler"), _o8463(_o8800, "CAM", "Global", "PlayerStatResolver"), _o8463(_o8800, "CAM", "Global", "Combat_presets"), _o8463(_o8800, "CAM", "Global", "Checker")
    if not _o8802 or not _o8803 or not _o8804 or not _o8805 then
      return 16
    end
    local _o8806, _o8807 = _o8799.RootPart, 16
    if _o8802.IsWalking or _o8806 and _o8806:FindFirstChild("air_combo_bp") then
      _o8807 = _o8804.slow_walk_speed
    elseif _o8802.Is_Running then
      _o8807 = _o8805.ShallowWater and _o8802.shallow_water_run_speed or _o8802.run_speed
      local _o8808 = _o8803.GetStat(_o8801, "Run Speed Factor")
      if typeof(_o8808) == "number" and _o8808 ~= 0 then
        _o8807 = _o8807 * (1 + _o8808)
      end
    end
    return _o8807 * _o8803.GetMovementMultiplier(_o8801)
  end
  _o8462.BuffStats = {{Flag = "Movement_Speed_Buff", Stat = "Movement Speed Factor", Scale = 100}, {Flag = "Run_Speed_Buff", Stat = "Run Speed Factor", Scale = 100}, {Flag = "Jump_Power_Buff", Stat = "Jump Power Factor", Scale = 100}, {Flag = "Dash_Speed_Buff", Stat = "Dash Speed Factor", Scale = 100}, {Flag = "Breath_Duration_Buff", Stat = "Breath Duration Factor", Scale = 1}, {Flag = "Night_Illumination_Buff", Stat = "Illumination", Scale = 1}}
  function _o8462.CreateBuff(_o8809, _o8810)
    local _o8811 = Instance.new("BoolValue")
    _o8811.Name = "NonomyBuffs"
    _o8811:AddTag("Stats")
    _o8811.Parent = _o8810
    return _o8811
  end
  function _o8462.SetBuffStat(_o8812, _o8813, _o8814, _o8815)
    local _o8816 = _o8463(Services.ReplicatedStorage, "CAM", "Global", "Types", "StatTypes")
    if _o8816 then
      _o8813:SetAttribute(_o8816.StatToAttribute(_o8814), _o8815)
    end
  end
  function _o8462.GetWaterSurface(_o8817, _o8818)
    local _o8819
    for _o8820, _o8821 in ipairs(Services.CollectionService:GetTagged("SwimParts")) do
      if _o8821:IsA("BasePart") then
        local _o8822, _o8823 = _o8821.CFrame:PointToObjectSpace(_o8818), _o8821.Position.Y + _o8821.Size.Y / 2
        if math.abs(_o8822.X) <= _o8821.Size.X / 2 and math.abs(_o8822.Z) <= _o8821.Size.Z / 2 and _o8818.Y >= _o8823 - 1 then
          _o8819 = math.max(_o8819 or _o8823, _o8823)
        end
      end
    end
    return _o8819
  end
  function _o8462.CreateWaterPlatform(_o8824)
    local _o8825 = Instance.new("Part")
    _o8825.Name = "NonomyWaterPlatform"
    _o8825.Size = Vector3.new(12, 1, 12)
    _o8825.Transparency = 1
    _o8825.Anchored = true
    _o8825.CanCollide = false
    _o8825.CanQuery = false
    _o8825.CanTouch = false
    _o8825.Parent = workspace
    return _o8825
  end
  function _o8462.PlaceWaterPlatform(_o8826, _o8827, _o8828, _o8829)
    if not _o8829 then
      _o8827.CanCollide = false
      return
    end
    _o8827.CFrame = CFrame.new(_o8828.X, _o8829 - 0.5, _o8828.Z)
    _o8827.CanCollide = true
  end
  function _o8462.GetSwimState(_o8830)
    local _o8831 = Utility:GetCharacter()
    return _o8831 and _o8831:GetAttribute("SwimState") or 0
  end
  function _o8462.GetSwimVelocity(_o8832)
    local _o8833 = Utility:GetCharacter()
    if not _o8833 then
      return nil
    end
    local _o8834 = _o8833:FindFirstChild("HumanoidRootPart")
    local _o8835 = _o8834 and _o8834:FindFirstChild("SwimAttachment")
    if not _o8835 then
      local _o8836 = _o8833:FindFirstChild("Character Scripts")
      local _o8837 = _o8836 and _o8836:FindFirstChild("Swimming")
      _o8835 = _o8837 and _o8837:FindFirstChild("SwimAttachment")
    end
    return _o8835 and _o8835:FindFirstChild("LinearVelocity") or nil
  end
  function _o8462.ScaleSwimVelocity(_o8838, _o8839, _o8840)
    local _o8841 = _o8839.VectorVelocity
    if _o8839.Enabled and _o8841.Magnitude > 5 then
      _o8839.VectorVelocity = _o8841.Unit * _o8840
    end
  end
  function _o8462.GetMinigameSettings(_o8842)
    return _o8463(Services.ReplicatedStorage, "CAM", "Global", "MinigameSettings")
  end
  function _o8462.GetBlockSkillInfo(_o8843)
    local _o8844 = _o8463(Services.ReplicatedStorage, "CAM", "Global", "PlayerProfile")
    return _o8844 and _o8844.skill_info and _o8844.skill_info.Blocking or nil
  end
  function _o8462.GetBlockCooldown(_o8845)
    local _o8846 = _o8845:GetBlockSkillInfo()
    return _o8846 and _o8846.Cooldown or nil
  end
  function _o8462.SetBlockCooldown(_o8847, _o8848)
    local _o8849 = _o8847:GetBlockSkillInfo()
    if _o8849 then
      _o8849.Cooldown = _o8848
    end
  end
  function _o8462.GetArchives(_o8850)
    local _o8851 = Services.ReplicatedStorage:FindFirstChild("Player_Service")
    _o8851 = _o8851 and _o8851:FindFirstChild("Data")
    _o8851 = _o8851 and _o8851:FindFirstChild(Utility:GetPlayer().Name)
    return _o8851 and _o8851:FindFirstChild("Archives") or nil
  end
  function _o8462.GetRegionNames(_o8852)
    local _o8853, _o8854, _o8855 = _o8463(Services.ReplicatedStorage, "Regions"), {}, {}
    local function _o8856(_o8857)
      if not _o8855[_o8857] then
        _o8855[_o8857] = true
        table.insert(_o8854, _o8857)
      end
    end
    for _o8858, _o8859 in pairs(_o8853 and _o8853.Regions or {}) do
      local _o8860 = _o8859.Area and _o8859.Area.Grid
      if _o8860 and _o8860[1] then
        _o8856(_o8858)
        for _o8861, _o8862 in ipairs(_o8860) do
          for _o8863 in pairs(_o8862.ChildAreas or {}) do
            _o8856(_o8863)
          end
        end
      end
    end
    return _o8854
  end
  function _o8462.GetShrineNames(_o8864)
    local _o8865, _o8866 = _o8463(Services.ReplicatedStorage, "Regions"), {}
    for _o8867, _o8868 in pairs(_o8865 and _o8865.Regions or {}) do
      for _o8869, _o8870 in ipairs(_o8868.Shrines or {}) do
        table.insert(_o8866, _o8870.Name)
      end
    end
    return _o8866
  end
  function _o8462.EnsureArchiveValue(_o8871, _o8872, _o8873)
    local _o8874 = _o8872:FindFirstChild(_o8873)
    if _o8874 then
      return _o8874, false
    end
    _o8874 = Instance.new("StringValue")
    _o8874.Name = _o8873
    _o8874.Parent = _o8872
    return _o8874, true
  end
  function _o8462.MergeArchive(_o8875, _o8876, _o8877)
    local _o8878, _o8879, _o8880 = {}, {}, _o8876.Value
    for _o8881 in string.gmatch(_o8880, "[^,]+") do
      _o8878[_o8881] = true
    end
    for _o8882, _o8883 in ipairs(_o8877) do
      if not _o8878[_o8883] then
        _o8878[_o8883] = true
        _o8880 = (_o8880 == "" and "" or _o8880 .. ",") .. _o8883
        table.insert(_o8879, _o8883)
      end
    end
    if #_o8879 > 0 then
      _o8876.Value = _o8880
    end
    return _o8879
  end
  function _o8462.RemoveFromArchive(_o8884, _o8885, _o8886)
    local _o8887, _o8888 = {}, {}
    for _o8889, _o8890 in ipairs(_o8886) do
      _o8887[_o8890] = true
    end
    for _o8891 in string.gmatch(_o8885.Value, "[^,]+") do
      if not _o8887[_o8891] then
        table.insert(_o8888, _o8891)
      end
    end
    _o8885.Value = table.concat(_o8888, ",")
  end
  function _o8462.GetSignalEvent(_o8892)
    return _o8463(Services.ReplicatedStorage, "Communication", "ServerAndClient", "Signals", "SignalEvent")
  end
  function _o8462.GetShrineCFrame(_o8893, _o8894)
    local _o8895 = _o8463(Services.ReplicatedStorage, "Regions")
    for _o8896, _o8897 in pairs(_o8895 and _o8895.Regions or {}) do
      for _o8898, _o8899 in ipairs(_o8897.Shrines or {}) do
        if _o8899.Name == _o8894 and typeof(_o8899.At) == "CFrame" then
          return _o8899.At
        end
      end
    end
    return nil
  end
  function _o8462.TeleportTo(_o8900, _o8901)
    _o8900:MoveTo(_o8901 + Vector3.new(0, 5, 0))
  end
  function _o8462.GetBossCodes(_o8902)
    local _o8903, _o8904 = _o8463(Services.ReplicatedStorage, "CAM", "Client", "Modules", "WorldBosses"), {}
    for _o8905, _o8906 in ipairs(_o8903 and _o8903.Get() or {}) do
      table.insert(_o8904, _o8906.Code)
    end
    return _o8904
  end
  function _o8462.IsEnemyTypeAllowed(_o8907, _o8908, _o8909)
    return _o8908 == nil or _o8908[_o8909 and "Bosses" or "Mobs"] == true
  end
  function _o8462.GetEnemyNames(_o8910, _o8911)
    local _o8912, _o8913, _o8914, _o8915 = _o8463(Services.ReplicatedStorage, "Regions"), _o8910.ExcludedEnemies, {}, {}
    for _o8916, _o8917 in pairs(_o8912 and _o8912.Regions or {}) do
      for _o8918, _o8919 in ipairs(_o8917.Npcs or {}) do
        if _o8919.Type == 2 and not _o8913[_o8919.Name] and not _o8915[_o8919.Name] and _o8910:IsEnemyTypeAllowed(_o8911, _o8919.SendOver ~= nil and _o8919.SendOver.Boss ~= nil) then
          _o8915[_o8919.Name] = true
          table.insert(_o8914, _o8919.Name)
        end
      end
    end
    table.sort(_o8914)
    return _o8914
  end
  _o8462.ExcludedEnemies = {["Civilian"] = true, ["*Civilian*"] = true, ["Horse"] = true}
  function _o8462.GetSlotData(_o8920)
    local _o8921 = _o8463(Services.ReplicatedStorage, "CAM", "Global", "Utility")
    return _o8921 and (_o8921.GetData(Utility:GetPlayer())) or nil
  end
  function _o8462.GetNpcCodes(_o8922)
    local _o8923, _o8924 = _o8463(Services.ReplicatedStorage, "Regions"), {}
    for _o8925, _o8926 in pairs(_o8923 and _o8923.Regions or {}) do
      for _o8927, _o8928 in ipairs(_o8926.Npcs or {}) do
        local _o8929 = _o8928.SendOver
        local _o8930 = _o8929 and _o8929.Settings
        if _o8928.Type == 2 and _o8930 and _o8930.NpcCode then
          local _o8931 = _o8929.Spawning or {}
          local _o8932 = _o8931.Center or _o8931.Locations and _o8931.Locations[1]
          if typeof(_o8932) == "CFrame" then
            _o8932 = _o8932.Position
          end
          _o8924[_o8930.NpcCode] = {Name = _o8928.Name, Region = _o8925, Center = typeof(_o8932) == "Vector3" and _o8932 or nil, Boss = _o8929.Boss ~= nil, SpawnTime = typeof(_o8931.SpawnTime) == "number" and _o8931.SpawnTime or nil}
        end
      end
    end
    return _o8924
  end
  local function _o8933(_o8934)
    local _o8935 = string.lower(tostring(_o8934 or ""))
    return string.find(_o8935, "%f[%a]night%f[%A]") ~= nil or string.find(_o8935, "dark", 1, true) ~= nil
  end
  local function _o8936(_o8937, _o8938, _o8939)
    local _o8940 = _o8938.QuestInstance
    local _o8941 = _o8940 and _o8940:FindFirstChild("Tasks")
    if not _o8941 then
      return nil
    end
    local _o8942 = {QuestString = _o8937, QuestName = _o8940.Name, OfferNpc = _o8938.OfferNpc, Category = _o8938.Category, Exp = _o8938.Rewards and _o8938.Rewards.Exp or 0, Tasks = {}, Boss = false, NightOnly = _o8933(_o8938.Hint) or _o8933(_o8940.Name), Total = 0}
    for _o8943, _o8944 in ipairs(_o8941:GetChildren()) do
      local _o8945, _o8946 = _o8944:FindFirstChild("Code"), _o8944:FindFirstChild("Max")
      local _o8947 = _o8945 and _o8939[_o8945.Value]
      if not _o8947 or not _o8946 then
        return nil
      end
      table.insert(_o8942.Tasks, {Name = _o8944.Name, Code = _o8945.Value, Max = _o8946.Value, NpcName = _o8947.Name, Center = _o8947.Center, SpawnTime = _o8947.SpawnTime})
      _o8942.Boss = _o8942.Boss or _o8947.Boss
      _o8942.Total = _o8942.Total + _o8946.Value
    end
    return #_o8942.Tasks > 0 and _o8942 or nil
  end
  local function _o8948(_o8949)
    return _o8949 == "Combat" or _o8949 == "BossHunt"
  end
  function _o8462.GetBossRespawnRemaining(_o8950, _o8951)
    local _o8952 = workspace:FindFirstChild("Humanoids")
    local _o8953 = _o8952 and _o8952:FindFirstChild("Regions")
    for _o8954, _o8955 in ipairs(_o8953 and _o8953:GetChildren() or {}) do
      local _o8956 = _o8955:FindFirstChild("ActiveNpcs")
      local _o8957 = _o8956 and _o8956:FindFirstChild(_o8951)
      local _o8958, _o8959 = _o8957 and _o8957:FindFirstChild("BossInfo"), _o8957 and _o8957:GetAttribute("DespawnedAt")
      local _o8960 = _o8958 and _o8958:GetAttribute("SpawnTime")
      if typeof(_o8959) == "number" and typeof(_o8960) == "number" then
        return math.max(0, _o8959 + _o8960 - workspace:GetServerTimeNow())
      end
    end
    return 0
  end
  function _o8462.GetGoalBossWait(_o8961, _o8962)
    local _o8963 = 0
    if _o8962.Boss then
      for _o8964, _o8965 in ipairs(_o8962.Tasks) do
        _o8963 = math.max(_o8963, _o8961:GetBossRespawnRemaining(_o8965.NpcName))
      end
    end
    return _o8963
  end
  function _o8462.IsNight(_o8966)
    local _o8967 = _o8463(Services.ReplicatedStorage, "CAM", "Global", "DayAndNightHandler")
    if not _o8967 or not _o8967.IsEnabled() then
      return true
    end
    return _o8967.IsNight()
  end
  function _o8462.GetActiveQuestGoal(_o8968)
    local _o8969, _o8970 = _o8968:GetSlotData(), _o8463(Services.ReplicatedStorage, "CAM", "Global", "Subsets", "Gameplay", "Quests")
    local _o8971 = _o8969 and _o8969:FindFirstChild("Quests") and _o8969.Quests:FindFirstChild("Holder")
    if not _o8970 or not _o8971 then
      return nil
    end
    local _o8972 = _o8968:GetNpcCodes()
    for _o8973, _o8974 in ipairs(_o8971:GetChildren()) do
      local _o8975 = _o8974:FindFirstChild("QuestString")
      local _o8976 = _o8975 and _o8970.Holder[_o8975.Value]
      if _o8976 and _o8948(_o8976.Category) then
        local _o8977 = _o8936(_o8975.Value, _o8976, _o8972)
        if _o8977 then
          return _o8977
        end
      end
    end
    return nil
  end
  function _o8462.PickBestQuest(_o8978, _o8979, _o8980)
    local _o8981, _o8982 = Utility:GetPlayer(), Services.ReplicatedStorage
    local _o8983, _o8984, _o8985 = _o8463(_o8982, "CAM", "Global", "Subsets", "Gameplay", "Quests"), _o8463(_o8982, "CAM", "Global", "Collectibles", "ItemRequirements"), _o8978:GetSlotData()
    if not _o8983 or not _o8984 or not _o8985 then
      return nil
    end
    local _o8986, _o8987 = _o8978:GetNpcCodes(), nil
    for _o8988, _o8989 in pairs(_o8983.Holder) do
      if _o8948(_o8989.Category) and not _o8989.WenCostOnAccept and not _o8989.ItemCostOnAccept then
        local _o8990, _o8991, _o8992 = _o8936(_o8988, _o8989, _o8986), pcall(_o8984.Passes, _o8985, _o8989.Requirements)
        local _o8993 = _o8989.LogCompletion and _o8983.GetPlayerQuestState(_o8981, _o8988) == "Done"
        if _o8990 and _o8991 and _o8992 and not _o8993 and (_o8979 or not _o8990.Boss) and not (_o8980 and _o8980[_o8990.QuestName]) and (not _o8990.NightOnly or _o8978:IsNight()) and _o8978:GetGoalBossWait(_o8990) <= 8 then
          if not _o8987 or _o8990.Exp > _o8987.Exp or _o8990.Exp == _o8987.Exp and _o8990.Total < _o8987.Total then
            _o8987 = _o8990
          end
        end
      end
    end
    return _o8987
  end
  function _o8462.IsQuestActive(_o8994, _o8995)
    local _o8996 = _o8994:GetSlotData()
    local _o8997 = _o8996 and _o8996:FindFirstChild("Quests") and _o8996.Quests:FindFirstChild("Holder")
    return _o8997 ~= nil and _o8997:FindFirstChild(_o8995) ~= nil
  end
  function _o8462.GetPendingTasks(_o8998, _o8999)
    local _o9000 = _o8998:GetSlotData()
    local _o9001 = _o9000 and _o9000:FindFirstChild("Quests") and _o9000.Quests:FindFirstChild("Holder")
    local _o9002 = _o9001 and _o9001:FindFirstChild(_o8999.QuestName)
    local _o9003, _o9004 = _o9002 and _o9002:FindFirstChild("Tasks"), {}
    for _o9005, _o9006 in ipairs(_o8999.Tasks) do
      local _o9007 = _o9003 and _o9003:FindFirstChild(_o9006.Name)
      local _o9008 = _o9007 and _o9007:FindFirstChild("Value")
      if not _o9008 or _o9008.Value < _o9006.Max then
        _o9004[_o9006.NpcName] = _o9006
      end
    end
    return _o9004
  end
  function _o8462.CanAcceptQuest(_o9009, _o9010)
    local _o9011 = _o8463(Services.ReplicatedStorage, "CAM", "Global", "Subsets", "Gameplay", "Quests")
    if not _o9011 then
      return false
    end
    return _o9011.CanAddQuest(_o9010)
  end
  function _o8462.GetQuestCooldownRemaining(_o9012)
    local _o9013 = Services.ReplicatedStorage
    local _o9014, _o9015, _o9016 = _o8463(_o9013, "CAM", "Global", "Subsets", "Gameplay", "Quests"), _o8463(_o9013, "CAM", "Global", "Utility"), _o9012:GetSlotData()
    local _o9017 = _o9016 and _o9016:FindFirstChild("Quests") and _o9016.Quests:FindFirstChild("LastTime")
    if not _o9014 or not _o9015 or not _o9017 then
      return 0, 0
    end
    return math.max(0, _o9014.QuestCD - (_o9015.Tick() - _o9017.Value)), _o9014.QuestCD
  end
  function _o8462.GetQuestProgress(_o9018, _o9019)
    local _o9020 = _o9018:GetSlotData()
    local _o9021 = _o9020 and _o9020:FindFirstChild("Quests") and _o9020.Quests:FindFirstChild("Holder")
    local _o9022 = _o9021 and _o9021:FindFirstChild(_o9019.QuestName)
    local _o9023, _o9024 = _o9022 and _o9022:FindFirstChild("Tasks"), 0
    for _o9025, _o9026 in ipairs(_o9019.Tasks) do
      local _o9027 = _o9023 and _o9023:FindFirstChild(_o9026.Name)
      local _o9028 = _o9027 and _o9027:FindFirstChild("Value")
      _o9024 = _o9024 + math.min(_o9028 and _o9028.Value or 0, _o9026.Max)
    end
    return _o9024, _o9019.Total
  end
  function _o8462.AcceptQuest(_o9029, _o9030)
    local _o9031 = _o9029:GetSignalEvent()
    if _o9031 then
      _o9031.ToServer("AddQuest", _o9030)
    end
  end
  function _o8462.AbandonQuest(_o9032, _o9033)
    local _o9034 = _o9032:GetSignalEvent()
    if _o9034 then
      _o9034.ToServer("RemoveQuest", _o9033)
    end
  end
  function _o8462.GetAllEnemies(_o9035)
    local _o9036 = workspace:FindFirstChild("Humanoids")
    local _o9037, _o9038 = _o9036 and _o9036:FindFirstChild("Regions"), {}
    for _o9039, _o9040 in ipairs(_o9037 and _o9037:GetChildren() or {}) do
      local _o9041 = _o9040:FindFirstChild("ActiveNpcs")
      for _o9042, _o9043 in ipairs(_o9041 and _o9041:GetChildren() or {}) do
        for _o9044, _o9045 in ipairs(_o9043:GetChildren()) do
          if _o9045:IsA("Model") then
            table.insert(_o9038, _o9045)
          end
        end
      end
    end
    return _o9038
  end
  function _o8462.IsEnemyAlive(_o9046, _o9047)
    if not _o9047 or not _o9047.Parent then
      return false
    end
    local _o9048 = _o9047:FindFirstChildOfClass("Humanoid")
    return _o9048 ~= nil and _o9048.Health > 0 and _o9047:FindFirstChild("HumanoidRootPart") ~= nil
  end
  function _o8462.AddSwingMomentum(_o9049, _o9050)
    local _o9051, _o9052 = Utility:GetHumanoidRootPart(), _o9050 and _o9050:FindFirstChild("HumanoidRootPart")
    if not _o9051 or not _o9052 then
      return
    end
    local _o9053 = _o9052.Position - _o9051.Position
    local _o9054 = Vector3.new(_o9053.X, 0, _o9053.Z)
    if _o9054.Magnitude < 0.10000000000000001 then
      return
    end
    _o9051.AssemblyLinearVelocity = _o9054.Unit * 65
  end
  function _o8462.PinEnemy(_o9055, _o9056, _o9057)
    local _o9058 = _o9056:FindFirstChild("HumanoidRootPart")
    if not _o9058 then
      return
    end
    _o9058.CFrame = CFrame.new(_o9057)
    _o9058.AssemblyLinearVelocity = Vector3.zero
  end
  function _o8462.StreamAt(_o9059, _o9060)
    local _o9061 = Utility:GetPlayer()
    if _o9059.StreamPending and os.clock() - _o9059.StreamPending < 5 then
      return
    end
    local _o9062 = os.clock()
    _o9059.StreamPending = _o9062
    task.spawn(function()
      pcall(_o9061.RequestStreamAroundAsync, _o9061, _o9060, 2)
      if _o9059.StreamPending == _o9062 then
        _o9059.StreamPending = nil
      end
    end)
    while _o9059.StreamPending == _o9062 and os.clock() - _o9062 < 2 do
      task.wait(0.050000000000000003)
    end
  end
  function _o8462.IsMapLoaded(_o9063, _o9064)
    return #workspace:GetPartBoundsInBox(CFrame.new(_o9064), Vector3.new(160, 500, 160)) >= 10
  end
  function _o8462.GetGroundedCFrame(_o9065, _o9066, _o9067)
    local _o9068 = RaycastParams.new()
    _o9068.FilterType = Enum.RaycastFilterType.Exclude
    _o9068.FilterDescendantsInstances = {Utility:GetCharacter(), workspace:FindFirstChild("Humanoids")}
    local _o9069 = _o9067 and workspace:Raycast(Vector3.new(_o9066.X, 3000, _o9066.Z), Vector3.new(0, -4000, 0), _o9068) or workspace:Raycast(_o9066 + Vector3.new(0, 30, 0), Vector3.new(0, -150, 0), _o9068) or workspace:Raycast(_o9066 + Vector3.new(0, 200, 0), Vector3.new(0, -400, 0), _o9068)
    return _o9069 and CFrame.new(_o9069.Position + Vector3.new(0, 4, 0)) or nil
  end
  function _o8462.MoveTo(_o9070, _o9071, _o9072)
    local _o9073 = Utility:GetPlayer()
    local _o9074 = _o9073.Character
    local _o9075 = _o9074 and _o9074:FindFirstChild("HumanoidRootPart")
    if not _o9075 then
      return false
    end
    local _o9076 = (_o9075.Position - _o9071.Position).Magnitude > 60
    if _o9076 then
      _o9070:StreamAt(_o9071.Position)
    end
    _o9074:PivotTo(_o9071)
    _o9075.AssemblyLinearVelocity = Vector3.zero
    if _o9076 and not _o9072 then
      local _o9077 = os.clock()
      while os.clock() - _o9077 < 1.5 or not _o9070:IsMapLoaded(_o9071.Position) do
        if os.clock() - _o9077 > 4 then
          break
        end
        _o9074:PivotTo(_o9071)
        _o9075.AssemblyLinearVelocity = Vector3.zero
        task.wait()
      end
    end
    return true
  end
  function _o8462.GetCombatPreset(_o9078)
    local _o9079 = Services.ReplicatedStorage
    local _o9080, _o9081, _o9082, _o9083 = _o8463(_o9079, "CAM", "Global", "Combat_presets"), _o8463(_o9079, "CAM", "Global", "Collectibles", "Items"), _o8463(_o9079, "CAM", "Global", "Character_info_provider"), _o9079:FindFirstChild("Assets") and _o9079.Assets:FindFirstChild("Animations")
    if not _o9080 or not _o9081 or not _o9082 or not _o9083 then
      return nil
    end
    local _o9084 = _o9082.Get_equipped_tool(Utility:GetPlayer())
    local _o9085, _o9086 = _o9084 and _o9081[_o9084.Name], nil
    if _o9085 and _o9085.CombatPreset and _o9085.CombatPreset ~= "Combat" then
      _o9086 = _o9084.Name
    end
    if not _o9086 then
      local _o9087 = _o9079.CAM.Client.Controllers
      local _o9088 = _o9087:FindFirstChild("Skills_Provider") and _o9087.Skills_Provider:FindFirstChild("CurPower")
      for _o9089, _o9090 in ipairs(string.split(_o9088 and _o9088.Value or "", ",")) do
        if _o9083:FindFirstChild(_o9090 .. "_Combat_Anims") then
          _o9086 = _o9090
          break
        end
      end
    end
    if not _o9086 and _o9084 and (_o9085 and _o9085.HasCombat or _o9083:FindFirstChild(_o9084.Name .. "_Combat_Anims")) then
      _o9086 = _o9084.Name
    end
    if not _o9086 then
      return nil
    end
    local _o9091 = _o9080.Presets[_o9086]
    if _o9091 then
      return _o9091, _o9086, nil
    end
    local _o9092 = _o9081[_o9086]
    if not _o9092 or _o9092.Breathing == nil and not _o9092.HasCombat and _o9092.CombatPreset == nil then
      return _o9080.Presets[_o9086], _o9086, nil
    end
    local _o9093 = _o9092.CombatPreset or "Regular Katana"
    return _o9080.Presets[_o9093], _o9093, _o9086
  end
  _o8462.HurtGrace = 0.69999999999999996
  function _o8462.MarkStun(_o9094, _o9095)
    local _o9096, _o9097 = Utility:GetPlayer(), os.clock() + math.max(_o9095, _o9094.HurtGrace) + 0.14999999999999999
    _o9096:SetAttribute("NonomyStunUntil", math.max(_o9096:GetAttribute("NonomyStunUntil") or 0, _o9097))
  end
  function _o8462.IsCombatBlocked(_o9098, _o9099)
    local _o9100, _o9101 = Utility:GetPlayer(), os.clock()
    if (_o9100:GetAttribute("NonomyStunUntil") or 0) > _o9101 then
      return true
    end
    if _o9099 and _o9101 - _o9099 < _o9098.HurtGrace then
      return true
    end
    local _o9102 = _o9098:GetValuesFolder()
    for _o9103, _o9104 in ipairs(_o9102 and _o9102:GetChildren() or {}) do
      if _o9098:IsStunInstance(_o9104) or _o9098:IsRagdollInstance(_o9104) then
        return true
      end
    end
    return false
  end
  function _o8462.Swing(_o9105, _o9106, _o9107)
    local _o9108, _o9109 = Utility:GetPlayer(), Services.ReplicatedStorage
    local _o9110, _o9111, _o9112 = _o8463(_o9109, "CAM", "Global", "Checker"), _o8463(_o9109, "CAM", "Global", "Combat_presets"), _o9108:FindFirstChild("PlayerScripts")
    local _o9113 = _o9112 and _o9112:FindFirstChild("CU")
    local _o9114 = _o9113 and _o9113:FindFirstChild("Combat")
    local _o9115 = _o9114 and _o9114:FindFirstChild("Main_Combat_Script_Client")
    if not _o9110 or not _o9111 or not _o9115 or _o9110.check(_o9108, "combat") ~= true then
      return nil
    end
    local _o9116, _o9117, _o9118 = _o9105:GetCombatPreset()
    if not _o9116 then
      return nil
    end
    local _o9119 = _o9105:GetHumanoid()
    local _o9120, _o9121 = _o9119 and _o9119.Health or 0, _o9106:GetAttribute("Health")
    _o9106:SetAttribute("Health", _o9120)
    if _o9121 and _o9120 < _o9121 then
      _o9106:SetAttribute("HurtAt", os.clock())
      _o9106:SetAttribute("LastDone", nil)
      _o9106.Value = 1
    end
    if _o9105:IsCombatBlocked(_o9106:GetAttribute("HurtAt")) then
      return nil
    end
    local _o9122 = _o9106:GetAttribute("LastDone")
    if os.clock() - (_o9106:GetAttribute("Last") or 0) > ((_o9122 == 5 or _o9122 == 7) and 1.7 or 1.3999999999999999) then
      _o9106.Value = 1
    end
    local _o9123, _o9124, _o9125, _o9126 = _o9116.Max or 5, _o9111.attackSpeedMult(_o9108), pcall(require, _o9115)
    if not _o9125 then
      return nil
    end
    local _o9127, _o9128, _o9129 = _o9106.Value, pcall(_o9126.Do, _o9106, _o9116, _o9117, _o9118)
    if not _o9128 then
      return nil
    end
    local _o9130 = type(_o9129) == "table" and _o9129.combovalue or _o9127
    _o9106:SetAttribute("Last", os.clock())
    _o9106:SetAttribute("LastDone", _o9130)
    _o9106.Value = (_o9127 == _o9123 or _o9127 == 7) and 1 or _o9127 + 1
    local _o9131 = _o9116.default or 0.25
    if not _o9107 and _o9130 >= _o9123 and _o9106.Value < _o9123 then
      _o9131 = _o9116.final or _o9131
    end
    return _o9131 / _o9124
  end
  function _o8462.GetNpcSpawn(_o9132, _o9133)
    local _o9134 = _o8463(Services.ReplicatedStorage, "Regions")
    for _o9135, _o9136 in pairs(_o9134 and _o9134.Regions or {}) do
      for _o9137, _o9138 in ipairs(_o9136.Npcs or {}) do
        local _o9139 = _o9138.Spawns and _o9138.Spawns[1]
        if _o9138.Name == _o9133 and typeof(_o9139) == "CFrame" then
          return _o9139
        end
      end
    end
    return nil
  end
  function _o8462.GetPlayerInfoValues(_o9140)
    local _o9141 = _o9140:GetSlotData()
    local _o9142 = _o9141 and _o9141:FindFirstChild("Exp")
    if not _o9142 then
      return nil
    end
    return {Goal = _o9142:FindFirstChild("Goal"), Current = _o9142:FindFirstChild("Current"), Wen = _o9141:FindFirstChild("Wen")}
  end
  function _o8462.IsEnemyModel(_o9143, _o9144)
    if not _o9144:IsA("Model") or not _o9144:FindFirstChildOfClass("Humanoid") then
      return false
    end
    local _o9145 = _o9144.Parent
    local _o9146 = _o9145 and _o9145.Parent
    return _o9146 ~= nil and _o9146.Name == "ActiveNpcs"
  end
  _o8462.UiQueue = {}
  function _o8462.RunUi(_o9147, _o9148)
    table.insert(_o9147.UiQueue, _o9148)
  end
  function _o8462.ReplaceDropdownOptions(_o9149, _o9150, _o9151, _o9152)
    _o9149:RunUi(function()
      _o9150:ReplaceOptions(_o9151)
      _o9150:UpdateSelection(_o9152)
    end)
  end
  function _o8462.GetWeaponNames(_o9153)
    local _o9154, _o9155, _o9156 = _o8463(Services.ReplicatedStorage, "CAM", "Global", "Collectibles", "Items"), _o8463(Services.ReplicatedStorage, "CAM", "Global", "Collectibles", "ItemRequirements"), _o9153:GetSlotData()
    local _o9157 = _o9156 and _o9156:FindFirstChild("Inventory")
    local _o9158, _o9159, _o9160 = _o9157 and _o9157:FindFirstChild("Inventory"), {["Clan Skills"] = true, ["Fighting Style"] = true}, {}
    for _o9161, _o9162 in pairs(_o9154 or {}) do
      if type(_o9162) == "table" and not _o9159[_o9161] and (_o9162.Mastery or _o9162.CombatPreset or _o9162.HasCombat) and _o9158 and _o9158:FindFirstChild(_o9161) then
        local _o9163, _o9164 = true, true
        if _o9162.EquipRequirements and _o9155 then
          _o9163, _o9164 = pcall(_o9155.Passes, _o9156, _o9162.EquipRequirements)
        end
        if _o9163 and _o9164 then
          table.insert(_o9160, _o9161)
        end
      end
    end
    if #_o9160 == 0 then
      table.insert(_o9160, "Combat")
    end
    table.sort(_o9160)
    return _o9160
  end
  function _o8462.GetEquippedWeaponName(_o9165)
    local _o9166 = _o8463(Services.ReplicatedStorage, "CAM", "Global", "Character_info_provider")
    local _o9167 = _o9166 and _o9166.Get_equipped_tool(Utility:GetPlayer())
    return _o9167 and _o9167.Name or nil
  end
  function _o8462.EquipWeapon(_o9168, _o9169)
    local _o9170 = Utility:GetPlayer()
    local _o9171 = _o9170:FindFirstChild("Items_Config")
    local _o9172, _o9173 = _o9171 and _o9171:FindFirstChild("Equipped"), _o9168:GetSlotData()
    local _o9174 = _o9173 and _o9173:FindFirstChild("Inventory")
    local _o9175, _o9176 = _o9174 and _o9174:FindFirstChild("Inventory"), _o9174 and _o9174:FindFirstChild("Toolbar")
    local _o9177 = _o9175 and _o9175:FindFirstChild(_o9169)
    local _o9178 = _o9177 and _o9177:FindFirstChild("Id")
    if not _o9172 or not _o9176 or not _o9178 then
      return false
    end
    local _o9179, _o9180, _o9181 = {"One", "Two", "Three", "Four", "Five"}, nil, nil
    for _o9182, _o9183 in ipairs(_o9179) do
      local _o9184 = _o9176:FindFirstChild(_o9183) and _o9176[_o9183].Value
      if _o9184 == _o9178.Value then
        _o9180 = _o9182
        break
      end
      if _o9184 == 0 and not _o9181 then
        _o9181 = _o9182
      end
    end
    if not _o9180 then
      _o9180 = _o9181 or 5
      _o9176[_o9179[_o9180]].Value = _o9178.Value
      local _o9185 = _o9168:GetSignalEvent()
      if _o9185 then
        _o9185.ToServer("Toolbar_Equip", _o9179[_o9180], _o9178.Value)
      end
    end
    if _o9172.Value ~= _o9180 then
      _o9172.Value = _o9180
    end
    return true
  end
  _o8462.SkillSlotNames = {"1st", "2nd", "3rd", "4th", "5th", "6th", "7th", "8th", "9th", "10th"}
  _o8462.SkillFlags = {"Skill_Keys", "Quest_Skill_Keys", "Dungeon_Skill_Keys"}
  _o8462.ExcludedSkills = {Blocking = true, Dash = true, ["Double Jump"] = true}
  function _o8462.GetSkillSlots(_o9186)
    local _o9187 = Services.ReplicatedStorage
    local _o9188, _o9189, _o9190 = _o8463(_o9187, "CAM", "Client", "Controllers", "Skills_Provider"), _o8463(_o9187, "CAM", "Client", "Components", "Client", "InputHandler"), {}
    if not _o9188 or not _o9189 then
      return _o9190
    end
    local _o9191, _o9192 = pcall(_o9188.get_current_keys)
    for _o9193, _o9194 in ipairs(_o9191 and _o9192 or {}) do
      local _o9195 = _o9186.SkillSlotNames[_o9193]
      if _o9195 and typeof(_o9194) == "table" and not _o9186.ExcludedSkills[_o9194.Name] then
        for _o9196, _o9197 in ipairs(_o9189.GetMapping("Skills_" .. _o9195) or {}) do
          if typeof(_o9197) == "EnumItem" and _o9197.EnumType == Enum.KeyCode and not string.find(_o9197.Name, "^Button") then
            table.insert(_o9190, {Key = _o9197.Name, Name = _o9194.Name})
            break
          end
        end
      end
    end
    return _o9190
  end
  function _o8462.GetSkillKeyNames(_o9198)
    local _o9199 = {}
    for _o9200, _o9201 in ipairs(_o9198:GetSkillSlots()) do
      table.insert(_o9199, _o9201.Key)
    end
    return _o9199
  end
  function _o8462.GetInitialSkillKeys(_o9202)
    local _o9203 = _o9202:GetSkillKeyNames()
    return #_o9203 > 0 and _o9203 or {"Z", "X", "C", "V", "B"}
  end
  function _o8462.IsSkillReady(_o9204, _o9205)
    local _o9206 = Utility:GetPlayer()
    local _o9207, _o9208 = _o9206.Character, _o8463(Services.ReplicatedStorage, "CAM", "Global", "Subsets", "Gameplay", "manage_cd")
    if not _o9207 or not _o9208 then
      return false
    end
    local _o9209 = _o9207:FindFirstChild("SHC") or _o9207:FindFirstChild("SHCS")
    local _o9210 = _o9209 and _o9209:FindFirstChild(_o9208.filter_cd_name(_o9206, _o9205))
    if not _o9210 then
      return true
    end
    local _o9211, _o9212 = _o9210:GetAttribute("Started"), _o9208.fetch(_o9206, _o9205)
    return typeof(_o9211) == "number" and _o9212 ~= nil and _o9212 <= os.clock() - _o9211
  end
  function _o8462.IsCastingSkill(_o9213)
    local _o9214 = Utility:GetCharacter()
    local _o9215 = _o9214 and _o9214:FindFirstChild("SHC")
    return _o9215 ~= nil and (_o9215.Value ~= "" or _o9215:GetAttribute("en") == true)
  end
  function _o8462.UseSkill(_o9216, _o9217)
    local _o9218 = _o8463(Services.ReplicatedStorage, "CAM", "Client", "Controllers", "Skill_Controller")
    if not _o9218 then
      return
    end
    local _o9219, _o9220 = pcall(_o9218.Attempt_Hold, _o9217)
    if _o9219 and _o9220 == true then
      task.wait(0.10000000000000001)
      pcall(_o9218.StopHold, _o9217)
    end
  end
  function _o8462.RefreshSkillKeyDropdowns(_o9221, _o9222)
    local _o9223 = _o9221:GetSkillKeyNames()
    local _o9224 = table.concat(_o9223, ",")
    if #_o9223 == 0 or not _o9222 and _o9224 == _o9221.SkillSignature then
      return
    end
    _o9221.SkillSignature = _o9224
    local _o9225 = NonomyLibrary:ReturnFeatures()
    for _o9226, _o9227 in ipairs(_o9221.SkillFlags) do
      local _o9228 = _o9225[_o9227]
      if _o9228 then
        local _o9229 = {}
        for _o9230, _o9231 in pairs(_o9228:GetOptions()) do
          if _o9231 and table.find(_o9223, _o9230) then
            table.insert(_o9229, _o9230)
          end
        end
        _o9221:ReplaceDropdownOptions(_o9228, _o9223, _o9229)
      end
    end
  end
  function _o8462.SetSkillKeysVisible(_o9232, _o9233, _o9234)
    local _o9235 = NonomyLibrary:ReturnFeatures()[_o9233]
    if not _o9235 then
      return
    end
    _o9232:RunUi(function()
      _o9235:SetVisibility(_o9234)
    end)
    if _o9234 then
      _o9232:RefreshSkillKeyDropdowns(true)
    end
  end
  function _o8462.PreviewWeaponSkills(_o9236, _o9237, _o9238)
    local _o9239 = NonomyLibrary:ReturnFeatures()[_o9238]
    if typeof(_o9237) ~= "string" or not _o9239 or not _o9239.State then
      return
    end
    task.spawn(function()
      if _o9236:GetEquippedWeaponName() ~= _o9237 then
        _o9236:EquipWeapon(_o9237)
        task.wait(0.5)
      end
      _o9236:RefreshSkillKeyDropdowns(true)
    end)
  end
  function _o8462.GetNearbyTargets(_o9240, _o9241, _o9242, _o9243)
    local _o9244 = Utility:GetCharacter()
    local _o9245, _o9246 = _o9244 and _o9244:FindFirstChild("HumanoidRootPart"), {}
    if not _o9245 then
      return _o9246
    end
    local _o9247 = OverlapParams.new()
    _o9247.FilterType = Enum.RaycastFilterType.Exclude
    _o9247.FilterDescendantsInstances = {_o9244}
    local _o9248 = {}
    for _o9249, _o9250 in ipairs(workspace:GetPartBoundsInRadius(_o9245.Position, _o9241, _o9247)) do
      local _o9251 = _o9250
      while _o9251 and _o9251 ~= workspace and not (_o9251:IsA("Model") and _o9251:FindFirstChildOfClass("Humanoid")) do
        _o9251 = _o9251.Parent
      end
      if _o9251 and _o9251 ~= workspace and not _o9248[_o9251] then
        _o9248[_o9251] = true
        local _o9252, _o9253, _o9254 = _o9251:FindFirstChildOfClass("Humanoid"), _o9251:FindFirstChild("HumanoidRootPart"), Services.Players:GetPlayerFromCharacter(_o9251) ~= nil
        local _o9255 = _o9254 and _o9242 or not _o9254 and _o9243 and _o9240:IsEnemyModel(_o9251)
        if _o9255 and _o9253 and _o9252.Health > 0 then
          table.insert(_o9246, {Model = _o9251, Distance = (_o9253.Position - _o9245.Position).Magnitude})
        end
      end
    end
    table.sort(_o9246, function(_o9256, _o9257)
      return _o9256.Distance < _o9257.Distance
    end)
    return _o9246
  end
  function _o8462.FaceTarget(_o9258, _o9259)
    local _o9260 = Utility:GetCharacter()
    local _o9261, _o9262 = _o9260 and _o9260:FindFirstChild("HumanoidRootPart"), _o9259:FindFirstChild("HumanoidRootPart")
    if not _o9261 or not _o9262 then
      return
    end
    local _o9263 = Vector3.new(_o9262.Position.X - _o9261.Position.X, 0, _o9262.Position.Z - _o9261.Position.Z)
    if _o9263.Magnitude > 0.10000000000000001 then
      _o9261.CFrame = CFrame.lookAt(_o9261.Position, _o9261.Position + _o9263)
    end
  end
  _o8462.RarityNames = {"Common", "UnCommon", "Rare", "Epic", "Legendary", "Mythic", "Impossible"}
  function _o8462.GetItemNames(_o9264)
    local _o9265, _o9266 = _o8463(Services.ReplicatedStorage, "CAM", "Global", "Collectibles", "Items"), {}
    for _o9267, _o9268 in pairs(_o9265 or {}) do
      if type(_o9268) == "table" and _o9268.Rarity then
        table.insert(_o9266, _o9267)
      end
    end
    table.sort(_o9266)
    return _o9266
  end
  function _o8462.GetDropInfo(_o9269, _o9270)
    local _o9271 = Services.ReplicatedStorage
    local _o9272, _o9273, _o9274 = _o8463(_o9271, "CAM", "Global", "Collectibles", "Items"), _o8463(_o9271, "CAM", "Global", "Rarities"), tostring(_o9270:GetAttribute("DropItemId") or "Loot")
    local _o9275 = _o9272 and _o9272[_o9274]
    local _o9276 = _o9275 and _o9275.Rarity or 1
    return _o9274, _o9273 and _o9273.Order[_o9276] or "Common", _o9276
  end
  _o8462.RarityColors = {Common = Color3.fromRGB(150, 150, 150), UnCommon = Color3.fromRGB(88, 220, 120), Rare = Color3.fromRGB(52, 120, 235), Epic = Color3.fromRGB(155, 89, 255), Legendary = Color3.fromRGB(255, 200, 40), Mythic = Color3.fromRGB(235, 70, 80), Impossible = Color3.fromRGB(255, 0, 0)}
  function _o8462.IsDropMine(_o9277, _o9278)
    local _o9279, _o9280, _o9281 = Utility:GetPlayer().UserId, _o9278:GetAttribute("DropOwnerUserId"), _o9278:GetAttribute("DropReservedFor")
    return (typeof(_o9280) ~= "number" or _o9280 == _o9279) and (typeof(_o9281) ~= "string" or string.find(_o9281, "," .. _o9279 .. ",", 1, true) ~= nil)
  end
  function _o8462.GetInstancePosition(_o9282, _o9283)
    if _o9283:IsA("BasePart") then
      return _o9283.Position
    end
    local _o9284 = _o9283:IsA("Model") and (_o9283.PrimaryPart or _o9283:FindFirstChildWhichIsA("BasePart", true))
    return _o9284 and _o9284.Position or nil
  end
  function _o8462.IsBossModel(_o9285, _o9286)
    local _o9287 = _o9286.Parent
    return _o9287 ~= nil and _o9287:FindFirstChild("BossInfo") ~= nil
  end
  function _o8462.IsHorseModel(_o9288, _o9289)
    return _o9288:IsEnemyModel(_o9289) and _o9289.Parent.Name == "Horse"
  end
  function _o8462.GetNpcPositions(_o9290)
    local _o9291, _o9292 = _o8463(Services.ReplicatedStorage, "Regions"), {}
    for _o9293, _o9294 in pairs(_o9291 and _o9291.Regions or {}) do
      for _o9295, _o9296 in ipairs(_o9294.Npcs or {}) do
        local _o9297 = _o9296.Spawns and _o9296.Spawns[1]
        if (_o9296.Type == 1 or _o9296.Type == 3) and typeof(_o9297) == "CFrame" then
          _o9292[_o9296.Name] = _o9297.Position
        end
      end
    end
    return _o9292
  end
  function _o8462.GetLocationPositions(_o9298, _o9299)
    local _o9300, _o9301 = _o8463(Services.ReplicatedStorage, "Regions"), Utility:GetCharacter()
    local _o9302, _o9303, _o9304 = _o9301 and _o9301:FindFirstChild("HumanoidRootPart"), RaycastParams.new(), {}
    _o9303.FilterType = Enum.RaycastFilterType.Exclude
    _o9303.FilterDescendantsInstances = {_o9301, workspace:FindFirstChild("Humanoids")}
    for _o9305, _o9306 in pairs(_o9300 and _o9300.Regions or {}) do
      if _o9299.Shrines then
        for _o9307, _o9308 in ipairs(_o9306.Shrines or {}) do
          if typeof(_o9308.At) == "CFrame" then
            _o9304[_o9308.Name] = _o9308.At.Position
          end
        end
      end
      local _o9309 = _o9306.Area and _o9306.Area.Grid
      local _o9310 = _o9309 and _o9309[1] and _o9309[1].Center
      if _o9299.Regions and typeof(_o9310) == "Vector2" then
        local _o9311 = workspace:Raycast(Vector3.new(_o9310.X, 3000, _o9310.Y), Vector3.new(0, -4000, 0), _o9303)
        _o9304[_o9305] = Vector3.new(_o9310.X, _o9311 and _o9311.Position.Y or _o9302 and _o9302.Position.Y or 500, _o9310.Y)
      end
    end
    return _o9304
  end
  _o8462.TeleportCategories = {"Shrines", "Regions", "NPCs", "Mob Spawns", "Boss Spawns"}
  function _o8462.GetTeleportDestinations(_o9312, _o9313)
    local _o9314 = {}
    if _o9313 == "Shrines" or _o9313 == "Regions" then
      for _o9315, _o9316 in pairs(_o9312:GetLocationPositions({[_o9313] = true})) do
        _o9314[_o9315] = {Position = _o9316, Exact = _o9313 == "Shrines"}
      end
    elseif _o9313 == "NPCs" then
      for _o9317, _o9318 in pairs(_o9312:GetNpcPositions()) do
        _o9314[_o9317] = {Position = _o9318, Exact = true, Timed = _o9312.TimedNpcs[_o9317] and _o9317 or nil}
      end
    elseif _o9313 == "Mob Spawns" or _o9313 == "Boss Spawns" then
      for _o9319, _o9320 in pairs(_o9312:GetNpcCodes()) do
        if _o9320.Center and _o9320.Boss == (_o9313 == "Boss Spawns") then
          local _o9321 = _o9320.Name .. " (" .. _o9320.Region .. ")"
          local _o9322, _o9323 = _o9321, 1
          while _o9314[_o9322] do
            _o9323 = _o9323 + 1
            _o9322 = _o9321 .. " " .. _o9323
          end
          _o9314[_o9322] = {Position = _o9320.Center, Exact = true}
        end
      end
    end
    return _o9314
  end
  function _o8462.GetTeleportDestinationNames(_o9324, _o9325)
    local _o9326 = {}
    for _o9327 in pairs(_o9324:GetTeleportDestinations(_o9325)) do
      table.insert(_o9326, _o9327)
    end
    table.sort(_o9326)
    return _o9326
  end
  _o8462.TimedNpcs = {["Black Marketer"] = true}
  function _o8462.FindTimedNpc(_o9328, _o9329)
    local _o9330, _o9331 = Utility:GetPlayer(), workspace:FindFirstChild("Debree")
    local function _o9332()
      local _o9333 = _o9331 and _o9331:FindFirstChild(_o9329, true)
      return _o9333 and _o9333:IsA("Model") and _o9333 or nil
    end
    local _o9334 = _o9332()
    if _o9334 then
      return _o9334
    end
    local _o9335 = _o8463(Services.ReplicatedStorage, "Regions")
    for _o9336, _o9337 in pairs(_o9335 and _o9335.Regions or {}) do
      for _o9338, _o9339 in ipairs(_o9337.Npcs or {}) do
        if _o9339.Name == _o9329 then
          for _o9340, _o9341 in ipairs(_o9339.Spawns or {}) do
            pcall(_o9330.RequestStreamAroundAsync, _o9330, _o9341.Position, 4)
            _o9331 = _o9331 or workspace:FindFirstChild("Debree")
            _o9334 = _o9332()
            if _o9334 then
              return _o9334
            end
          end
        end
      end
    end
    return nil
  end
  function _o8462.TeleportToDestination(_o9342, _o9343)
    if _o9343.Timed then
      local _o9344 = _o9342:FindTimedNpc(_o9343.Timed)
      if not _o9344 then
        _o9342:RunUi(function()
          Utility:Notify("Game Teleports", _o9343.Timed .. " isn't in town right now.", 5)
        end)
        return false
      end
      local _o9345 = _o9342:GetTargetPosition(_o9344) + Vector3.new(0, 1, 5)
      _o9342:StreamAt(_o9345)
      return _o9342:MoveTo(CFrame.new(_o9345))
    end
    _o9342:StreamAt(_o9343.Position)
    local _o9346 = _o9342:GetGroundedCFrame(_o9343.Position, not _o9343.Exact)
    return _o9342:MoveTo(_o9346 or CFrame.new(_o9343.Position + Vector3.new(0, 5, 0)))
  end
  function _o8462.GetClaimableDrops(_o9347)
    local _o9348 = {}
    for _o9349, _o9350 in ipairs(Services.CollectionService:GetTagged("LootDrop")) do
      if _o9350:IsA("BasePart") and _o9350:IsDescendantOf(workspace) and not _o9350:GetAttribute("DropClaimedBy") then
        local _o9351 = _o9350:FindFirstChildWhichIsA("ProximityPrompt")
        if _o9347:IsDropMine(_o9350) and _o9351 and _o9351.Enabled then
          table.insert(_o9348, _o9350)
        end
      end
    end
    return _o9348
  end
  function _o8462.ClaimDrop(_o9352, _o9353)
    local _o9354 = _o9353:FindFirstChildWhichIsA("ProximityPrompt")
    if _o9354 and fireproximityprompt then
      _o9354.HoldDuration = 0
      fireproximityprompt(_o9354)
      return true
    end
    return false
  end
  function _o8462.GetOpenableChests(_o9355)
    local _o9356, _o9357 = {}, workspace:FindFirstChild("Chests")
    if not _o9357 then
      return _o9356
    end
    for _o9358, _o9359 in ipairs(_o9357:GetChildren()) do
      local _o9360 = _o9359:FindFirstChildWhichIsA("ProximityPrompt", true)
      if _o9360 and _o9360.Enabled and _o9360.ActionText == "Open" and not _o9359:GetAttribute("IsOpen") then
        table.insert(_o9356, {Chest = _o9359, Prompt = _o9360, Position = _o9360.Parent:IsA("BasePart") and _o9360.Parent.Position or _o9359:GetPivot().Position})
      end
    end
    return _o9356
  end
  function _o8462.OpenChest(_o9361, _o9362)
    if _o9362 and fireproximityprompt then
      _o9362.HoldDuration = 0
      fireproximityprompt(_o9362)
      return true
    end
    return false
  end
  _o8462.BusyReasons = {}
  function _o8462.SetBusy(_o9363, _o9364, _o9365)
    _o9363.BusyReasons[_o9364] = _o9365 or nil
  end
  function _o8462.IsBusy(_o9366, ...)
    for _o9367, _o9368 in ipairs({...}) do
      if _o9366.BusyReasons[_o9368] then
        return true
      end
    end
    return false
  end
  if getgenv().SlayersSkillWatcher then
    pcall(function()
      getgenv().SlayersSkillWatcher:Disconnect()
    end)
  end
  do
    local _o9369 = _o8463(Services.ReplicatedStorage, "CAM", "Client", "Controllers", "Skills_Provider")
    getgenv().SlayersSkillWatcher = _o9369 and _o9369.Keys_Changed:Connect(function()
      pcall(_o8462.RefreshSkillKeyDropdowns, _o8462)
    end) or nil
  end
  if getgenv().SlayersUiRunner then
    getgenv().SlayersUiRunner:Disconnect()
  end
  getgenv().SlayersUiRunner = Services.RunService.Heartbeat:Connect(function()
    local _o9370 = _o8462.UiQueue
    if #_o9370 == 0 then
      return
    end
    _o8462.UiQueue = {}
    for _o9371, _o9372 in ipairs(_o9370) do
      pcall(_o9372)
    end
  end)
  return _o8462
end
_o7784["Games/Project Slayers/Loader.lua"] = function(...)
  return function(_o9373)
    local _o9374 = {MainTabGroup = _o9373:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o9373:TabGroup({Name = "Player"}), ThirdTabGroup = _o9373:TabGroup({Name = "Universal"}), FourthTabGroup = _o9373:TabGroup({Name = "Utilities"}), FifthTabGroup = _o9373:TabGroup({Name = "Settings"})}
    local _o9375 = {Character = _o9374.MainTabGroup:Tab({Name = "Character", Image = "rbxassetid://10747372167"}), AutoFarm = _o9374.MainTabGroup:Tab({Name = "Auto Farm", Image = "rbxassetid://10747363465"}), Dungeons = _o9374.MainTabGroup:Tab({Name = "Dungeons", Image = "rbxassetid://10734886202"}), ClanAndLoot = _o9374.MainTabGroup:Tab({Name = "Clan & Loot", Image = "rbxassetid://10723343321"}), Player = _o9374.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734920149"}), Teleport = _o9374.SecondaryTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Visuals = _o9374.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Combat = _o9374.ThirdTabGroup:Tab({Name = "Combat", Image = "rbxassetid://10709818534"}), Universal = _o9374.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o9374.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o9374.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o9374.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o9374.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o9374.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o9374.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o9376 = {["Character Enhancements"] = _o9375.Character:Section({Side = "Left"}), ["Spoof Buffs"] = _o9375.Character:Section({Side = "Left"}), ["Combat Enhancements"] = _o9375.Character:Section({Side = "Right"}), ["Environment Enhancements"] = _o9375.Character:Section({Side = "Right"}), ["Auto Farm Levels"] = _o9375.AutoFarm:Section({Side = "Left"}), ["Auto Trainee"] = _o9375.AutoFarm:Section({Side = "Left"}), ["Enemy Farming"] = _o9375.AutoFarm:Section({Side = "Right"}), ["Auto Dungeon"] = _o9375.Dungeons:Section({Side = "Left"}), ["Auto Fish"] = _o9375.Dungeons:Section({Side = "Right"}), ["Event Notify"] = _o9375.Dungeons:Section({Side = "Left"}), ["Auto Loot"] = _o9375.ClanAndLoot:Section({Side = "Left"}), ["Clan Spinner"] = _o9375.ClanAndLoot:Section({Side = "Right"}), ["Hit Aura"] = _o9375.ClanAndLoot:Section({Side = "Right"}), ["Player Info"] = _o9375.ClanAndLoot:Section({Side = "Right"}), ["Client Movement"] = _o9375.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o9375.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o9375.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Teleports"] = _o9375.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Game Teleports"] = _o9375.Teleport:Section({Side = "Right"}), ["Waypoints"] = _o9375.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Perception Options"] = _o9375.Visuals:Section({Side = "Right"}), ["Extrasensory Perception"] = _o9375.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Core Visuals"] = _o9375.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o9375.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Camera Modifications"] = _o9375.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Universal Aimbot"] = _o9375.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Aimbot"}}), ["Universal Flickbot"] = _o9375.Combat:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Universal Flickbot"}}), ["Universal Triggerbot"] = _o9375.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Triggerbot"}}), ["Universal Aim Assist"] = _o9375.Combat:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Universal Aim Assist"}}), ["Player Flinging"] = _o9375.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o9375.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o9375.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o9375.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o9375.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o9375.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o9375.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o9375.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o9375.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o9375.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o9375.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o9375.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o9375.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o9375.Server:Section({Side = "Left"}), ["Server Information"] = _o9375.Server:Section({Side = "Left"}), ["Player Information"] = _o9375.Server:Section({Side = "Left"}), ["Staff Watch"] = _o9375.Server:Section({Side = "Right"}), ["Server Logs"] = _o9375.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o9375.Server:Section({Side = "Right"}), ["Developer Mode"] = _o9375.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o9375.Debug:Section({Side = "Right"}), ["Log Reports"] = _o9375.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o9375.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o9375.Settings:Section({Side = "Right"})}
    return {TabGroups = _o9374, AvailableTabs = _o9375, Sections = _o9376}
  end
end
_o7784["Games/Project Slayers/Pre.lua"] = function(...)
  getgenv().SlayersLibrary = require("Games/Project Slayers/Library/SlayersLibrary.lua")
end
if type(_o7782) == "function" then
  _o7782(_o7784, _o7783, _o7785, _o7786)
end
return true
