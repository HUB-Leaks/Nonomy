local _o1173 = getgenv()["NonomyIsVibeCoded"]
getgenv()["NonomyIsVibeCoded"] = nil
local _o1174 = {}
local _o1175 = {}
local _o1176 = {["Games/Doors/Features/Auto Farm Doors.lua"] = "Auto Farm Doors", ["Games/Doors/Features/Auto Farm Knobs.lua"] = "Auto Farm Knobs", ["Games/Doors/Features/Camera Effects.lua"] = "Camera Effects", ["Games/Doors/Features/Character Enhancements.lua"] = "Character Enhancements", ["Games/Doors/Features/Character Spoofs.lua"] = "Character Spoofs", ["Games/Doors/Features/Entity Bypasses.lua"] = "Entity Bypasses", ["Games/Doors/Features/Environment Enhancements.lua"] = "Environment Enhancements", ["Games/Doors/Features/Game Guidance.lua"] = "Game Guidance", ["Games/Doors/Features/Hiding Spots.lua"] = "Hiding Spots", ["Games/Doors/Features/Interactions.lua"] = "Interactions", ["Games/Doors/Features/Item Handling.lua"] = "Item Handling", ["Games/Doors/Features/Perception Options.lua"] = "Perception Options", ["Games/Doors/Features/Player Actions.lua"] = "Player Actions", ["Games/Doors/Features/The Archives.lua"] = "The Archives", ["Games/Doors/Features/The Backdoor.lua"] = "The Backdoor", ["Games/Doors/Features/The Hotel.lua"] = "The Hotel", ["Games/Doors/Features/The Mines.lua"] = "The Mines", ["Games/Doors/Features/The Outdoors.lua"] = "The Outdoors", ["Games/Doors/Features/The Rooms.lua"] = "The Rooms", ["Games/Doors/Features/The Stairwell.lua"] = "The Stairwell"}
local _o1177 = {["Games/Doors/Features/Auto Farm Doors.lua"] = {}, ["Games/Doors/Features/Auto Farm Knobs.lua"] = {}, ["Games/Doors/Features/Camera Effects.lua"] = {}, ["Games/Doors/Features/Character Enhancements.lua"] = {}, ["Games/Doors/Features/Character Spoofs.lua"] = {}, ["Games/Doors/Features/Entity Bypasses.lua"] = {}, ["Games/Doors/Features/Environment Enhancements.lua"] = {}, ["Games/Doors/Features/Game Guidance.lua"] = {}, ["Games/Doors/Features/Hiding Spots.lua"] = {}, ["Games/Doors/Features/Interactions.lua"] = {}, ["Games/Doors/Features/Item Handling.lua"] = {"fireproximityprompt"}, ["Games/Doors/Features/Perception Options.lua"] = {}, ["Games/Doors/Features/Player Actions.lua"] = {}, ["Games/Doors/Features/The Archives.lua"] = {}, ["Games/Doors/Features/The Backdoor.lua"] = {}, ["Games/Doors/Features/The Hotel.lua"] = {}, ["Games/Doors/Features/The Mines.lua"] = {}, ["Games/Doors/Features/The Outdoors.lua"] = {}, ["Games/Doors/Features/The Rooms.lua"] = {}, ["Games/Doors/Features/The Stairwell.lua"] = {}}
_o1175["Games/Doors/Features/Auto Farm Doors.lua"] = function(...)
  local _o1178 = "Auto Farm Doors"
  Sections[_o1178]:Toggle({Name = "Auto Next Door", KeybindEnabled = true, Default = false, Callback = function(_o1179)
    if not _o1179 then
      Utility:KillMaidInstance("AutoNextDoor")
      Utility:KillMaidInstance("AutoNextDoorGlitch")
      Utility:KillMaidInstance("AutoNextDoorGlitchRoom")
      Maid.AutoNextDoorPrompts = nil
      return
    end
    Maid.AutoNextDoorPrompts = {}
    local _o1180 = 0
    Maid.AutoNextDoorGlitch = Services.Workspace.CurrentCamera.ChildAdded:Connect(function(_o1181)
      if _o1181.Name == "Glitch" then
        _o1180 = _o1180 + 1
      end
    end)
    Maid.AutoNextDoorGlitchRoom = Services.ReplicatedStorage:WaitForChild("GameData"):WaitForChild("LatestRoom"):GetPropertyChangedSignal("Value"):Connect(function()
      _o1180 = 0
    end)
    Maid.AutoNextDoor = task.spawn(function()
      while NonomyLibrary:ReturnFeatures()["Auto_Next_Door"].State do
        local _o1182 = false
        repeat
          local _o1183, _o1184 = NonomyLibrary:ReturnFeatures(), Utility:GetCharacter()
          local _o1185 = not DoorsLibrary.ShouldPause(_o1183["Pause_While_Hiding"].State, _o1183["Pause_Near_Entities"].State, _o1184) and DoorsLibrary.GetNextClosedDoor()
          if not _o1185 then
            task.wait(0.10000000000000001)
            _o1182 = true
            break
          end
          task.wait(DoorsLibrary.GetGlitchDelay(_o1183["Teleport_Delay"]:GetValue(), _o1180))
          local _o1186, _o1187, _o1188 = nil, 0, 0
          while NonomyLibrary:ReturnFeatures()["Auto_Next_Door"].State do
            local _o1189 = false
            repeat
              _o1183 = NonomyLibrary:ReturnFeatures()
              _o1184 = Utility:GetCharacter()
              if not _o1185.Parent or _o1185:GetAttribute("Opened") == true then
                break
              end
              if DoorsLibrary.ShouldPause(_o1183["Pause_While_Hiding"].State, _o1183["Pause_Near_Entities"].State, _o1184) then
                task.wait(0.10000000000000001)
                _o1189 = true
                break
              end
              local _o1190, _o1191 = os.clock() - _o1188 >= DoorsLibrary.GetGlitchDelay(_o1183["Teleport_Delay"]:GetValue(), _o1180), _o1183["Door_Actions"]
              local _o1192 = _o1191:IsSelected("Grab Key") and DoorsLibrary.IsDoorLocked(_o1185) and not DoorsLibrary.HasDoorKey(_o1185)
              if _o1192 and (not _o1186 or not _o1186.Parent) and os.clock() >= _o1187 then
                _o1186 = DoorsLibrary.DoorNeedsKey(_o1185) and DoorsLibrary.GetDoorKey(_o1185) or nil
                _o1187 = os.clock() + 1
              end
              if _o1192 and _o1186 and _o1186.Parent then
                local _o1193 = DoorsLibrary.IsKeyInDrawer(_o1186) and DoorsLibrary.GetDrawerStandCFrame(_o1186) or DoorsLibrary.GetKeyHoldCFrame(_o1186)
                if _o1193 and _o1190 then
                  _o1188 = os.clock()
                  DoorsLibrary.TeleportTo(_o1184, _o1193)
                end
                local _o1194, _o1195 = DoorsLibrary.GetKeyPrompts(_o1186)
                if _o1194 and _o1194.Enabled then
                  DoorsLibrary.FireDrawerPrompt(_o1194)
                elseif _o1195 then
                  DoorsLibrary.FireDrawerPrompt(_o1195)
                end
              else
                local _o1196 = DoorsLibrary.GetDoorFrontCFrame(_o1185, _o1183["Door_Offset"]:GetValue())
                if _o1196 and _o1190 then
                  _o1188 = os.clock()
                  DoorsLibrary.TeleportTo(_o1184, _o1196)
                end
                local _o1197 = _o1185:FindFirstChild("Lock")
                local _o1198, _o1199 = _o1197 and _o1197:FindFirstChild("UnlockPrompt"), _o1185:FindFirstChild("ManualOpenPrompt")
                if _o1198 and _o1191:IsSelected("Unlock Door") then
                  DoorsLibrary.FirePrompt(_o1198, Maid.AutoNextDoorPrompts, 1)
                end
                if _o1199 and _o1191:IsSelected("Open Door") then
                  DoorsLibrary.FirePrompt(_o1199, Maid.AutoNextDoorPrompts, 1)
                end
              end
              task.wait()
              _o1189 = true
            until true
            if not _o1189 then
              break
            end
          end
          _o1182 = true
        until true
        if not _o1182 then
          break
        end
      end
    end)
  end}, "WriteHere")
  Sections[_o1178]:Dropdown({Name = "Door Actions", Search = false, Multi = true, Required = false, Options = {"Grab Key", "Unlock Door", "Open Door"}, Default = {"Grab Key", "Unlock Door", "Open Door"}, Callback = function(_o1200)
  end}, "WriteHere")
  Sections[_o1178]:Divider()
  Sections[_o1178]:Slider({Name = "Teleport Delay", Default = 0, Minimum = 0, Maximum = 120, DisplayMethod = "Hundredths", Callback = function(_o1201)
  end}, "WriteHere")
  Sections[_o1178]:Slider({Name = "Door Offset", Default = 0, Minimum = 0, Maximum = 5, DisplayMethod = "Round", Callback = function(_o1202)
  end}, "WriteHere")
  Sections[_o1178]:Divider()
  Sections[_o1178]:CheckBox({Name = "Pause While Hiding", Default = true, Callback = function(_o1203)
  end}, "WriteHere")
  Sections[_o1178]:CheckBox({Name = "Pause Near Entities", Default = false, Callback = function(_o1204)
  end}, "WriteHere")
  Sections[_o1178]:Divider()
  Sections[_o1178]:Button({Name = "Goto Next Door", Callback = function()
    local _o1205, _o1206 = DoorsLibrary.GetNextClosedDoor(), Utility:GetCharacter()
    local _o1207 = DoorsLibrary.GetDoorFrontCFrame(_o1205, NonomyLibrary:ReturnFeatures()["Door_Offset"]:GetValue())
    if _o1206 and _o1207 then
      _o1206:PivotTo(_o1207)
    end
  end}, "WriteHere")
  Sections[_o1178]:Divider()
  Sections[_o1178]:ProgressBar({Name = "Floor Progress", Default = 0, Minimum = 0, Maximum = 100, DisplayMethod = "Percent", Callback = function()
  end}, "Floor_Progress")
  Utility:KillMaidInstance("FloorProgress")
  Maid.FloorProgress = task.spawn(function()
    while task.wait(0.5) do
      local _o1208, _o1209, _o1210, _o1211 = NonomyLibrary:ReturnFeatures()["Floor_Progress"], DoorsLibrary.GetFloorProgress()
      if _o1208 and _o1209 then
        _o1208:UpdateName(string.format("%s - Door %d/%d", _o1209, _o1210, _o1211))
        _o1208:SetProgress(_o1210 / _o1211 * 100)
      end
    end
  end)
end
_o1175["Games/Doors/Features/Auto Farm Knobs.lua"] = function(...)
  local _o1212 = "Auto Farm Knobs"
  Sections[_o1212]:Toggle({Name = "Knob Farm", KeybindEnabled = true, Default = false, Callback = function(_o1213)
    if not _o1213 then
      Utility:KillMaidInstance("KnobFarm")
      Utility:KillMaidInstance("KnobFarmGlitch")
      Utility:KillMaidInstance("KnobFarmGlitchRoom")
      Maid.KnobFarmPrompts = nil
      return
    end
    Maid.KnobFarmPrompts = {}
    if game.PlaceId == DoorsLibrary.LobbyPlaceId then
      Maid.KnobFarm = task.spawn(function()
        task.wait(3)
        while NonomyLibrary:ReturnFeatures()["KnobFarm"].State do
          DoorsLibrary.HostSoloRun("Hotel")
          task.wait(2)
          DoorsLibrary.StartElevator()
          task.wait(10)
        end
      end)
      return
    end
    local _o1214 = 0
    Maid.KnobFarmGlitch = Services.Workspace.CurrentCamera.ChildAdded:Connect(function(_o1215)
      if _o1215.Name == "Glitch" then
        _o1214 = _o1214 + 1
      end
    end)
    Maid.KnobFarmGlitchRoom = Services.ReplicatedStorage:WaitForChild("GameData"):WaitForChild("LatestRoom"):GetPropertyChangedSignal("Value"):Connect(function()
      _o1214 = 0
    end)
    Maid.KnobFarm = task.spawn(function()
      local _o1216, _o1217, _o1218, _o1219, _o1220, _o1221, _o1222, _o1223, _o1224, _o1225, _o1226, _o1227, _o1228, _o1229, _o1230 = {}, 0, {}, {}, nil, {}, 0, {}, nil, 0, nil, 0, 0, false, 0
      while NonomyLibrary:ReturnFeatures()["KnobFarm"].State do
        local _o1231 = false
        repeat
          local _o1232, _o1233, _o1234, _o1235 = NonomyLibrary:ReturnFeatures(), Utility:GetPlayer(), Utility:GetCharacter(), Utility:GetHumanoidRootPart()
          if _o1233 and _o1233:GetAttribute("Alive") == false then
            local _o1236 = DoorsLibrary.IsKnobRewardShown()
            local _o1237 = not _o1236 and DoorsLibrary.GetDeathScreen()
            if _o1237 then
              Utility:VirtualInputMachineClick(_o1237)
              _o1231 = true
              break
            end
            if _o1236 then
              if not _o1229 then
                _o1229 = true
                _o1230 = _o1230 + 1
                local _o1238 = _o1232["Discord_Webhook_Link"]:GetInput()
                if _o1232["Notify_On_Run_End"].State and Webhook:ValidateInput(_o1238) then
                  local _o1239, _o1240 = Utility:OptionSelected(_o1232["Webhook_Ping_Mode"]:GetOptions()), nil
                  if _o1239 == "Everyone" then
                    _o1240 = {Mode = "Everyone"}
                  elseif _o1239 == "Specific User ID" then
                    _o1240 = {Mode = "UserId", UserId = _o1232["Webhook_Ping_User_Id"]:GetInput()}
                  end
                  local _o1241 = DoorsLibrary.GetRunSummary()
                  _o1241.Runs = _o1230
                  task.spawn(function()
                    Webhook:SendEventMessage(_o1238, "DoorsRun", _o1241, _o1240)
                  end)
                end
              end
              if _o1232["Knob_Return_To_Lobby"].State then
                local _o1242 = Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
                local _o1243 = _o1242 and _o1242:FindFirstChild("Lobby")
                if _o1243 then
                  _o1243:FireServer()
                end
              end
            end
            task.wait(1)
            _o1231 = true
            break
          end
          _o1229 = false
          if not _o1234 or not _o1235 then
            task.wait(0.10000000000000001)
            _o1231 = true
            break
          end
          if DoorsLibrary.ConfirmItemShop() then
            task.wait(0.5)
            _o1231 = true
            break
          end
          local _o1244 = DoorsLibrary.GetElevatorCallPrompt()
          if _o1244 and _o1244.Enabled then
            DoorsLibrary.FirePrompt(_o1244, Maid.KnobFarmPrompts, 1)
            task.wait(0.20000000000000001)
            _o1231 = true
            break
          end
          local _o1245 = DoorsLibrary.GetGlitchDelay(_o1232["Knob_Teleport_Delay"]:GetValue(), _o1214)
          local _o1246 = os.clock() - _o1228 >= _o1245
          if os.clock() >= _o1217 then
            _o1216 = DoorsLibrary.GetGoldPiles()
            _o1217 = os.clock() + 0.25
          end
          if _o1220 then
            local _o1247 = _o1220.Parent and DoorsLibrary.GetGoldPrompt(_o1220)
            if not _o1247 or not _o1247.Enabled or _o1218[_o1220] then
              _o1220 = nil
            end
          end
          if not _o1220 then
            local _o1248, _o1249, _o1250 = _o1232["Knob_Gold_Priority"]:GetSelected(), _o1232["Knob_Minimum_Gold"]:GetValue(), nil
            for _o1251, _o1252 in ipairs(_o1216) do
              local _o1253 = false
              repeat
                if not _o1252.Parent or _o1218[_o1252] then
                  _o1253 = true
                  break
                end
                local _o1254, _o1255, _o1256 = DoorsLibrary.GetGoldPrompt(_o1252), DoorsLibrary.GetObjectPosition(_o1252), DoorsLibrary.GetGoldValue(_o1252)
                if not _o1254 or not _o1254.Enabled or not _o1255 or _o1256 < _o1249 then
                  _o1253 = true
                  break
                end
                local _o1257 = (_o1235.Position - _o1255).Magnitude
                local _o1258 = _o1248 == "Highest Value" and _o1256 * 10000 - _o1257 or -_o1257
                if not _o1250 or _o1258 > _o1250 then
                  _o1220 = _o1252
                  _o1250 = _o1258
                end
                _o1253 = true
              until true
              if not _o1253 then
                break
              end
            end
          end
          if _o1220 then
            _o1219[_o1220] = _o1219[_o1220] or os.clock()
            if os.clock() - _o1219[_o1220] > 3 then
              _o1218[_o1220] = true
              task.wait()
              _o1231 = true
              break
            end
            local _o1259 = DoorsLibrary.GetKeyHoldCFrame(_o1220)
            if _o1259 and _o1246 then
              _o1228 = os.clock()
              DoorsLibrary.TeleportTo(_o1234, _o1259)
            end
            DoorsLibrary.FirePrompt(DoorsLibrary.GetGoldPrompt(_o1220), Maid.KnobFarmPrompts, 0.5)
            task.wait()
            _o1231 = true
            break
          end
          if _o1232["Knob_Open_Drawers"].State then
            if os.clock() >= _o1222 then
              _o1221 = DoorsLibrary.GetDrawerPrompts()
              _o1222 = os.clock() + 0.25
            end
            local _o1260, _o1261, _o1262
            for _o1263, _o1264 in ipairs(_o1221) do
              local _o1265 = false
              repeat
                local _o1266 = DoorsLibrary.GetDrawerContainer(_o1264)
                local _o1267 = _o1266 and DoorsLibrary.GetObjectPosition(_o1266)
                if not _o1264.Parent or not _o1267 or _o1264.ActionText ~= "Loot" and _o1264.ActionText ~= "Open" or _o1223[_o1266] and os.clock() - _o1223[_o1266] > 3 then
                  _o1265 = true
                  break
                end
                local _o1268 = (_o1235.Position - _o1267).Magnitude
                if not _o1262 or _o1268 < _o1262 then
                  _o1260 = _o1264
                  _o1261 = _o1266
                  _o1262 = _o1268
                end
                _o1265 = true
              until true
              if not _o1265 then
                break
              end
            end
            if _o1260 then
              local _o1269 = DoorsLibrary.GetContainerStandCFrame(_o1261)
              DoorsLibrary.TeleportTo(_o1234, _o1269)
              _o1223[_o1261] = _o1223[_o1261] or os.clock()
              if not _o1260.Enabled then
                _o1260.Enabled = true
              end
              DoorsLibrary.FirePrompt(_o1260)
              task.wait()
              _o1231 = true
              break
            end
          end
          if _o1224 and (not _o1224.Parent or _o1224:GetAttribute("Opened") == true) then
            _o1224 = nil
            _o1226 = nil
          end
          if not _o1224 and os.clock() >= _o1225 then
            _o1224 = DoorsLibrary.GetNextClosedDoor()
            _o1225 = os.clock() + 0.25
          end
          if not _o1224 then
            task.wait(0.10000000000000001)
            _o1231 = true
            break
          end
          local _o1270 = _o1232["Knob_Door_Actions"]
          local _o1271 = _o1270:IsSelected("Grab Key") and DoorsLibrary.IsDoorLocked(_o1224) and not DoorsLibrary.HasDoorKey(_o1224)
          if _o1271 and (not _o1226 or not _o1226.Parent) and os.clock() >= _o1227 then
            _o1226 = DoorsLibrary.DoorNeedsKey(_o1224) and DoorsLibrary.GetDoorKey(_o1224) or nil
            _o1227 = os.clock() + 1
          end
          if _o1271 and _o1226 and _o1226.Parent then
            local _o1272 = DoorsLibrary.IsKeyInDrawer(_o1226) and DoorsLibrary.GetDrawerStandCFrame(_o1226) or DoorsLibrary.GetKeyHoldCFrame(_o1226)
            if _o1272 and _o1246 then
              _o1228 = os.clock()
              DoorsLibrary.TeleportTo(_o1234, _o1272)
            end
            local _o1273, _o1274 = DoorsLibrary.GetKeyPrompts(_o1226)
            if _o1273 and _o1273.Enabled then
              DoorsLibrary.FireDrawerPrompt(_o1273)
            elseif _o1274 then
              DoorsLibrary.FireDrawerPrompt(_o1274)
            end
          else
            local _o1275 = DoorsLibrary.GetDoorFrontCFrame(_o1224, _o1232["Knob_Door_Offset"]:GetValue())
            if _o1275 and _o1246 then
              _o1228 = os.clock()
              DoorsLibrary.TeleportTo(_o1234, _o1275)
            end
            local _o1276 = _o1224:FindFirstChild("Lock")
            local _o1277, _o1278 = _o1276 and _o1276:FindFirstChild("UnlockPrompt"), _o1224:FindFirstChild("ManualOpenPrompt")
            if _o1277 and _o1270:IsSelected("Unlock Door") then
              DoorsLibrary.FirePrompt(_o1277, Maid.KnobFarmPrompts, 1)
            end
            if _o1278 and _o1270:IsSelected("Open Door") then
              DoorsLibrary.FirePrompt(_o1278, Maid.KnobFarmPrompts, 1)
            end
          end
          task.wait()
          _o1231 = true
        until true
        if not _o1231 then
          break
        end
      end
    end)
  end}, "KnobFarm")
  Sections[_o1212]:CheckBox({Name = "Return On Death", Default = true, Callback = function(_o1279)
  end}, "Knob_Return_To_Lobby")
  Sections[_o1212]:CheckBox({Name = "Open Drawers", Default = true, Callback = function(_o1280)
  end}, "Knob_Open_Drawers")
  Sections[_o1212]:Divider()
  Sections[_o1212]:Slider({Name = "Teleport Delay", Default = 0, Minimum = 0, Maximum = 2, DisplayMethod = "Hundredths", Callback = function(_o1281)
  end}, "Knob_Teleport_Delay")
  Sections[_o1212]:Slider({Name = "Door Offset", Default = 0, Minimum = 0, Maximum = 5, DisplayMethod = "Round", Callback = function(_o1282)
  end}, "Knob_Door_Offset")
  Sections[_o1212]:Slider({Name = "Minimum Gold Value", Default = 0, Minimum = 0, Maximum = 200, DisplayMethod = "Round", Callback = function(_o1283)
  end}, "Knob_Minimum_Gold")
  Sections[_o1212]:Divider()
  Sections[_o1212]:Dropdown({Name = "Gold Priority", Search = false, Multi = false, Required = true, Options = {"Closest", "Highest Value"}, Default = 1, Callback = function(_o1284)
  end}, "Knob_Gold_Priority")
  Sections[_o1212]:Dropdown({Name = "Door Actions", Search = false, Multi = true, Required = false, Options = {"Grab Key", "Unlock Door", "Open Door"}, Default = {"Grab Key", "Unlock Door", "Open Door"}, Callback = function(_o1285)
  end}, "Knob_Door_Actions")
  Sections[_o1212]:Divider()
  Sections[_o1212]:Button({Name = "Test Discord Webhook", Callback = function()
    local _o1286 = NonomyLibrary:ReturnFeatures()["Discord_Webhook_Link"]:GetInput()
    Webhook:TestDiscordWebhook(_o1286)
  end}, "Knob_Test_Webhook")
  Sections[_o1212]:CheckBox({Name = "Notify On Run End", PreferenceGroup = "Webhooks", Default = false, Callback = function(_o1287)
  end}, "Notify_On_Run_End"):UpdateState(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Notify_On_Run_End"))
  Sections[_o1212]:Dropdown({Name = "Ping Mode", PreferenceGroup = "Webhooks", Search = false, Multi = false, Required = true, Options = {"None", "Everyone", "Specific User ID"}, Default = 1, Callback = function(_o1288)
  end}, "Webhook_Ping_Mode"):UpdateSelection(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_Mode"))
  Sections[_o1212]:Input({Name = "Discord Webhook", PreferenceGroup = "Webhooks", Placeholder = "https://discord.com/api/webhooks/...", AcceptedCharacters = "All", Callback = function(_o1289)
  end}, "Discord_Webhook_Link"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Discord_Webhook_Link"))
  Sections[_o1212]:Input({Name = "Discord User ID To Ping", PreferenceGroup = "Webhooks", Placeholder = "123456789012345678", AcceptedCharacters = "All", Callback = function(_o1290)
  end}, "Webhook_Ping_User_Id"):UpdateText(Utility:GetPreference(Utility:GetGameFolderName() .. " Webhooks", "Webhook_Ping_User_Id"))
end
_o1175["Games/Doors/Features/Camera Effects.lua"] = function(...)
  local _o1291 = "Camera Effects"
  Sections[_o1291]:Toggle({Name = "No Camera Shake", KeybindEnabled = true, Default = false, Callback = function(_o1292)
    if not _o1292 then
      if Maid.CameraShaker then
        Maid.CameraShaker:Start()
      end
      Maid.CameraShaker = nil
      return
    end
    Maid.CameraShaker = DoorsLibrary.GetCameraShaker()
    if Maid.CameraShaker then
      Maid.CameraShaker:Stop()
    end
  end}, "NoCameraShake")
  Sections[_o1291]:Toggle({Name = "No Jumpscares", KeybindEnabled = true, Default = false, Callback = function(_o1293)
    if not _o1293 then
      Utility:KillMaidInstance("JumpscareAddedConnection")
      Utility:KillMaidInstance("JumpscareRenderConnection")
      DoorsLibrary.RestoreGuiEffects(Maid.JumpscareEffects or {})
      Maid.JumpscareEffects = nil
      return
    end
    local _o1294 = Utility:GetPlayer()
    local _o1295 = _o1294 and _o1294:FindFirstChildOfClass("PlayerGui")
    if not _o1295 then
      return
    end
    Maid.JumpscareEffects = {}
    for _o1296, _o1297 in ipairs(_o1295:GetDescendants()) do
      if DoorsLibrary.IsGuiEffect(_o1297, "jumpscare") then
        DoorsLibrary.HideGuiEffect(_o1297, Maid.JumpscareEffects)
      end
    end
    Maid.JumpscareAddedConnection = _o1295.DescendantAdded:Connect(function(_o1298)
      if Maid.JumpscareEffects and DoorsLibrary.IsGuiEffect(_o1298, "jumpscare") then
        DoorsLibrary.HideGuiEffect(_o1298, Maid.JumpscareEffects)
      end
    end)
    Maid.JumpscareRenderConnection = Services.RunService.RenderStepped:Connect(function()
      for _o1299 in pairs(Maid.JumpscareEffects or {}) do
        if _o1299.Parent then
          DoorsLibrary.HideGuiEffect(_o1299, Maid.JumpscareEffects)
        end
      end
    end)
  end}, "NoJumpscares")
  Sections[_o1291]:Toggle({Name = "No Vignette", KeybindEnabled = true, Default = false, Callback = function(_o1300)
    if not _o1300 then
      Utility:KillMaidInstance("NoVignetteConnection")
      for _o1301, _o1302 in pairs(Maid.NoVignetteRegistry or {}) do
        if _o1301.Parent then
          _o1301[_o1302.Property] = _o1302.Value
        end
      end
      Maid.NoVignetteRegistry = nil
      return
    end
    if Maid.NoVignetteConnection then
      return
    end
    local _o1303 = Utility:GetUserInterface()
    if not _o1303 then
      return
    end
    Maid.NoVignetteRegistry = {}
    for _o1304, _o1305 in ipairs(_o1303:GetDescendants()) do
      if DoorsLibrary.IsGuiEffect(_o1305, "vignette") then
        local _o1306, _o1307 = DoorsLibrary.GetGuiEffectData(_o1305)
        if _o1306 then
          Maid.NoVignetteRegistry[_o1305] = {Property = _o1306, Value = _o1307}
          _o1305[_o1306] = false
        end
      end
    end
    Maid.NoVignetteConnection = _o1303.DescendantAdded:Connect(function(_o1308)
      if not DoorsLibrary.IsGuiEffect(_o1308, "vignette") then
        return
      end
      local _o1309, _o1310 = DoorsLibrary.GetGuiEffectData(_o1308)
      if _o1309 and not Maid.NoVignetteRegistry[_o1308] then
        Maid.NoVignetteRegistry[_o1308] = {Property = _o1309, Value = _o1310}
        _o1308[_o1309] = false
      end
    end)
  end}, "NoVignette")
  Sections[_o1291]:Divider()
  Sections[_o1291]:Toggle({Name = "Ambient", KeybindEnabled = true, Default = false, Callback = function(_o1311)
    if not _o1311 then
      Utility:KillMaidInstance("AmbientConnection")
      if Maid.OriginalAmbient then
        Services.Lighting.Ambient = Maid.OriginalAmbient
      end
      Maid.OriginalAmbient = nil
      return
    end
    Maid.OriginalAmbient = Services.Lighting.Ambient
    Maid.AmbientConnection = Services.RunService.RenderStepped:Connect(function()
      Services.Lighting.Ambient = NonomyLibrary:ReturnFeatures()["Ambient_Color"].Color
    end)
  end}, "Ambient")
  Sections[_o1291]:ColorPicker({Name = "Ambient Color", Default = Color3.fromRGB(150, 150, 150), Callback = function(_o1312)
  end}, "WriteHere")
  Sections[_o1291]:Toggle({Name = "Custom FOV", KeybindEnabled = true, Default = false, Callback = function(_o1313)
    if not _o1313 then
      Utility:KillMaidInstance("CustomFOVConnection")
      return
    end
    Maid.CustomFOVConnection = Services.RunService.RenderStepped:Connect(function()
      local _o1314, _o1315 = NonomyLibrary:ReturnFeatures()["Field_Of_View"]:GetValue(), DoorsLibrary.GetMainGameModule()
      if _o1315 and _o1315.fovtarget ~= nil then
        _o1315.fovtarget = _o1314
        return
      end
      local _o1316 = Utility:GetCamera()
      if _o1316 then
        _o1316.FieldOfView = _o1314
      end
    end)
  end}, "CustomFOV")
  Sections[_o1291]:Slider({Name = "Field Of View", DisplayMethod = "Round", Minimum = 1, Maximum = 120, Default = 70, Precision = 0, Callback = function(_o1317)
  end}, "Field_Of_View")
  Sections[_o1291]:Toggle({Name = "Remove Camera Bobbing", KeybindEnabled = true, Default = false, Callback = function(_o1318)
    if not _o1318 then
      local _o1319 = DoorsLibrary.GetMainGameModule()
      if _o1319 and _o1319.spring and Maid.OriginalBobbingSpeed then
        _o1319.spring.Speed = Maid.OriginalBobbingSpeed
      end
      Maid.OriginalBobbingSpeed = nil
      return
    end
    local _o1320 = DoorsLibrary.GetMainGameModule()
    local _o1321 = _o1320 and _o1320.spring
    if not _o1321 then
      return
    end
    Maid.OriginalBobbingSpeed = _o1321.Speed
    _o1321.Speed = 9000000000
  end}, "RemoveCameraBobbing")
  Sections[_o1291]:Toggle({Name = "Remove Cutscenes", KeybindEnabled = true, Default = false, Callback = function(_o1322)
    if not _o1322 then
      Utility:KillMaidInstance("RemoveCutscenesConnection")
      Utility:KillMaidInstance("RemoveCutsceneContainersConnection")
      for _o1323, _o1324 in pairs(Maid.RemovedCutscenes or {}) do
        if _o1323.Parent then
          _o1323.Name = _o1324
        end
      end
      Maid.RemovedCutscenes = nil
      return
    end
    Maid.RemovedCutscenes = {}
    for _o1325, _o1326 in ipairs(Services.ReplicatedStorage:GetDescendants()) do
      DoorsLibrary.RemoveCutscene(_o1326, Maid.RemovedCutscenes)
    end
    local _o1327 = Utility:GetUserInterface()
    for _o1328, _o1329 in ipairs(DoorsLibrary.GetCutsceneContainers(_o1327)) do
      DoorsLibrary.DisableCutsceneContainer(_o1329, Maid.RemovedCutscenes)
    end
    Maid.RemoveCutscenesConnection = Services.ReplicatedStorage.DescendantAdded:Connect(function(_o1330)
      DoorsLibrary.RemoveCutscene(_o1330, Maid.RemovedCutscenes)
    end)
    Maid.RemoveCutsceneContainersConnection = _o1327.DescendantAdded:Connect(function(_o1331)
      if DoorsLibrary.IsCutsceneContainer(_o1331) then
        DoorsLibrary.DisableCutsceneContainer(_o1331, Maid.RemovedCutscenes)
      elseif _o1331:IsA("ModuleScript") and DoorsLibrary.IsCutsceneContainer(_o1331.Parent) then
        DoorsLibrary.DisableCutsceneContainer(_o1331.Parent, Maid.RemovedCutscenes)
      end
    end)
  end}, "RemoveCutscenes")
  Sections[_o1291]:Toggle({Name = "Remove Fog", KeybindEnabled = true, Default = false, Callback = function(_o1332)
    if not _o1332 then
      Utility:KillMaidInstance("RemoveFogConnection")
      if Maid.OriginalFogEnd then
        Services.Lighting.FogEnd = Maid.OriginalFogEnd
      end
      for _o1333, _o1334 in pairs(Maid.RemovedAtmosphereDensities or {}) do
        if _o1333.Parent then
          _o1333.Density = _o1334
        end
      end
      Maid.OriginalFogEnd = nil
      Maid.RemovedAtmosphereDensities = nil
      return
    end
    Maid.OriginalFogEnd = Services.Lighting.FogEnd
    Services.Lighting.FogEnd = 100000
    Maid.RemovedAtmosphereDensities = {}
    for _o1335, _o1336 in ipairs(Services.Lighting:GetChildren()) do
      DoorsLibrary.RemoveAtmosphere(_o1336, Maid.RemovedAtmosphereDensities)
    end
    Maid.RemoveFogConnection = Services.Lighting.ChildAdded:Connect(function(_o1337)
      DoorsLibrary.RemoveAtmosphere(_o1337, Maid.RemovedAtmosphereDensities)
    end)
  end}, "RemoveFog")
  Sections[_o1291]:Divider()
  Sections[_o1291]:Toggle({Name = "Third Person", KeybindEnabled = true, Default = false, Callback = function(_o1338)
    local _o1339 = Utility:GetCamera()
    if not _o1338 then
      Utility:KillMaidInstance("ThirdPersonConnection")
      if _o1339 and Maid.ThirdPersonOriginalCameraType then
        _o1339.CameraType = Maid.ThirdPersonOriginalCameraType
      end
      Maid.ThirdPersonOriginalCameraType = nil
      local _o1340 = Utility:GetCharacter()
      if _o1340 then
        for _o1341, _o1342 in ipairs(_o1340:GetDescendants()) do
          if _o1342:IsA("BasePart") or _o1342:IsA("Decal") then
            _o1342.LocalTransparencyModifier = 0
          end
        end
      end
      return
    end
    if not _o1339 then
      return
    end
    Maid.ThirdPersonOriginalCameraType = _o1339.CameraType
    _o1339.CameraType = Enum.CameraType.Scriptable
    Maid.ThirdPersonConnection = Services.RunService.RenderStepped:Connect(function()
      local _o1343 = Utility:GetCharacterTimeout()
      if not _o1343 then
        return
      end
      local _o1344 = NonomyLibrary:ReturnFeatures()
      local _o1345, _o1346, _o1347 = _o1344["Third_Person_X"]:GetValue(), _o1344["Third_Person_Y"]:GetValue(), _o1344["Third_Person_Z"]:GetValue()
      local _o1348 = _o1339.CFrame * CFrame.new(_o1345, _o1346, _o1347)
      if _o1344["Third_Person_Wall_Check"].State then
        local _o1349 = RaycastParams.new()
        _o1349.FilterType = Enum.RaycastFilterType.Exclude
        _o1349.FilterDescendantsInstances = {_o1343}
        local _o1350 = _o1348.Position - _o1339.CFrame.Position
        local _o1351 = Services.Workspace:Raycast(_o1339.CFrame.Position, _o1350, _o1349)
        if _o1351 then
          _o1348 = CFrame.new(_o1351.Position) * _o1348.Rotation
        end
      end
      _o1339.CFrame = _o1348
      for _o1352, _o1353 in ipairs(_o1343:GetDescendants()) do
        if _o1353:IsA("BasePart") or _o1353:IsA("Decal") then
          _o1353.LocalTransparencyModifier = 0
        end
      end
    end)
  end}, "ThirdPerson")
  Sections[_o1291]:CheckBox({Name = "Wall Check", Default = true, Callback = function(_o1354)
  end}, "Third_Person_Wall_Check")
  Sections[_o1291]:Slider({Name = "X", DisplayMethod = "Tenths", Minimum = -10, Maximum = 10, Default = 0, Precision = 1, Callback = function(_o1355)
  end}, "Third_Person_X")
  Sections[_o1291]:Slider({Name = "Y", DisplayMethod = "Tenths", Minimum = -10, Maximum = 10, Default = 2, Precision = 1, Callback = function(_o1356)
  end}, "Third_Person_Y")
  Sections[_o1291]:Slider({Name = "Z", DisplayMethod = "Tenths", Minimum = -15, Maximum = 15, Default = 5, Precision = 1, Callback = function(_o1357)
  end}, "Third_Person_Z")
  Sections[_o1291]:Toggle({Name = "Viewmodel Offset", KeybindEnabled = true, Default = false, Callback = function(_o1358)
    if not _o1358 then
      Utility:KillMaidInstance("ViewmodelOffsetConnection")
      return
    end
    Maid.ViewmodelOffsetConnection = Services.RunService.RenderStepped:Connect(function()
      local _o1359 = DoorsLibrary.GetMainGameModule()
      if not _o1359 or _o1359.tooloffset == nil then
        return
      end
      local _o1360 = NonomyLibrary:ReturnFeatures()
      _o1359.tooloffset = Vector3.new(_o1360["Viewmodel_Offset_X"]:GetValue(), _o1360["Viewmodel_Offset_Y"]:GetValue(), _o1360["Viewmodel_Offset_Z"]:GetValue())
    end)
  end}, "ViewmodelOffset")
  Sections[_o1291]:Slider({Name = "X", DisplayMethod = "Tenths", Minimum = -5, Maximum = 5, Default = 0, Precision = 1, Callback = function(_o1361)
  end}, "Viewmodel_Offset_X")
  Sections[_o1291]:Slider({Name = "Y", DisplayMethod = "Tenths", Minimum = -5, Maximum = 5, Default = 0, Precision = 1, Callback = function(_o1362)
  end}, "Viewmodel_Offset_Y")
  Sections[_o1291]:Slider({Name = "Z", DisplayMethod = "Tenths", Minimum = -5, Maximum = 5, Default = 0, Precision = 1, Callback = function(_o1363)
  end}, "Viewmodel_Offset_Z")
  Sections[_o1291]:Divider()
  Sections[_o1291]:Toggle({Name = "Mute Sounds", KeybindEnabled = true, Default = false, Callback = function(_o1364)
    if not _o1364 then
      Utility:KillMaidInstance("MuteSoundsConnection")
      Utility:KillMaidInstance("MuteSoundsPromptConnection")
      for _o1365, _o1366 in pairs(Maid.MuteSoundsRegistry or {}) do
        if _o1365.Parent then
          _o1365.Volume = _o1366
        end
      end
      Maid.MuteSoundsRegistry = nil
      return
    end
    Maid.MuteSoundsRegistry = {}
    local _o1367 = NonomyLibrary:ReturnFeatures()["Mute_Sounds_List"]
    for _o1368, _o1369 in ipairs(Services.Workspace:GetDescendants()) do
      DoorsLibrary.MuteWorldSound(_o1369, Maid.MuteSoundsRegistry, _o1367:IsSelected("Footsteps"), _o1367:IsSelected("Jammin Music"))
    end
    Maid.MuteSoundsConnection = Services.Workspace.DescendantAdded:Connect(function(_o1370)
      DoorsLibrary.MuteWorldSound(_o1370, Maid.MuteSoundsRegistry, _o1367:IsSelected("Footsteps"), _o1367:IsSelected("Jammin Music"))
    end)
    for _o1371, _o1372 in ipairs(Services.ProximityPromptService:GetDescendants()) do
      DoorsLibrary.MutePromptSound(_o1372, Maid.MuteSoundsRegistry, _o1367:IsSelected("Interacting"))
    end
    Maid.MuteSoundsPromptConnection = Services.ProximityPromptService.DescendantAdded:Connect(function(_o1373)
      DoorsLibrary.MutePromptSound(_o1373, Maid.MuteSoundsRegistry, _o1367:IsSelected("Interacting"))
    end)
  end}, "MuteSounds")
  Sections[_o1291]:Dropdown({Name = "Mute Sounds List", Search = false, Multi = true, Required = false, Options = {"Footsteps", "Jammin Music", "Interacting"}, Default = {"Footsteps", "Jammin Music", "Interacting"}, Callback = function(_o1374)
  end}, "Mute_Sounds_List")
end
_o1175["Games/Doors/Features/Character Enhancements.lua"] = function(...)
  local _o1375 = "Character Enhancements"
  Sections[_o1375]:Toggle({Name = "Enable Frictionless", KeybindEnabled = true, Default = false, Callback = function(_o1376)
    if not _o1376 then
      for _o1377, _o1378 in pairs(Maid.RemoveAccelerationRegistry or {}) do
        if _o1377.Parent then
          _o1377.CustomPhysicalProperties = _o1378
        end
      end
      Maid.RemoveAccelerationRegistry = nil
      return
    end
    local _o1379 = Utility:GetCharacter()
    if not _o1379 then
      return
    end
    Maid.RemoveAccelerationRegistry = {}
    local _o1380 = PhysicalProperties.new(100, 0, 0, 100, 100)
    for _o1381, _o1382 in ipairs(_o1379:GetDescendants()) do
      if _o1382:IsA("BasePart") then
        Maid.RemoveAccelerationRegistry[_o1382] = _o1382.CustomPhysicalProperties
        _o1382.CustomPhysicalProperties = _o1380
      end
    end
  end}, "RemoveAcceleration")
  Sections[_o1375]:Divider()
  Sections[_o1375]:Toggle({Name = "Enable Jumping", KeybindEnabled = true, Default = false, Callback = function(_o1383)
    if not _o1383 then
      Utility:KillMaidInstance("EnableJumpingConnection")
      local _o1384 = Maid.EnableJumpingState
      if _o1384 and _o1384.Character.Parent then
        _o1384.Character:SetAttribute("CanJump", _o1384.Value)
      end
      Maid.EnableJumpingState = nil
      return
    end
    local _o1385 = Utility:GetCharacter()
    if not _o1385 then
      return
    end
    Maid.EnableJumpingState = {Character = _o1385, Value = _o1385:GetAttribute("CanJump")}
    _o1385:SetAttribute("CanJump", true)
    Maid.EnableJumpingConnection = _o1385:GetAttributeChangedSignal("CanJump"):Connect(function()
      if not _o1385:GetAttribute("CanJump") then
        _o1385:SetAttribute("CanJump", true)
      end
    end)
  end}, "EnableJumping")
  Sections[_o1375]:Toggle({Name = "Enable Sliding", KeybindEnabled = true, Default = false, Callback = function(_o1386)
    if not _o1386 then
      Utility:KillMaidInstance("EnableSlidingConnection")
      local _o1387 = Maid.EnableSlidingState
      if _o1387 and _o1387.Character.Parent then
        _o1387.Character:SetAttribute("CanSlide", _o1387.Value)
      end
      Maid.EnableSlidingState = nil
      return
    end
    local _o1388 = Utility:GetCharacter()
    if not _o1388 then
      return
    end
    Maid.EnableSlidingState = {Character = _o1388, Value = _o1388:GetAttribute("CanSlide")}
    _o1388:SetAttribute("CanSlide", true)
    Maid.EnableSlidingConnection = _o1388:GetAttributeChangedSignal("CanSlide"):Connect(function()
      if not _o1388:GetAttribute("CanSlide") then
        _o1388:SetAttribute("CanSlide", true)
      end
    end)
  end}, "EnableSliding")
end
_o1175["Games/Doors/Features/Character Spoofs.lua"] = function(...)
  local _o1389 = "Character Spoofs"
  Sections[_o1389]:Toggle({Name = "Crouch Spoof", KeybindEnabled = true, Default = false, Callback = function(_o1390)
    if not _o1390 then
      Utility:RemoveMethod("FireServer", "Crouch")
      return
    end
    Utility:UpdateMethod("FireServer", "Crouch", {1, 2}, {true, true}, function()
      return NonomyLibrary:ReturnFeatures()["CrouchSpoof"].State
    end)
  end}, "CrouchSpoof")
  Sections[_o1389]:Toggle({Name = "Velocity Manipulation", KeybindEnabled = true, Default = false, Callback = function(_o1391)
    if not _o1391 then
      Utility:KillMaidInstance("VelocityManipulationConnection")
      Utility:KillMaidInstance("VelocityManipulationBody")
      return
    end
    local _o1392 = Utility:GetHumanoidRootPart()
    if not _o1392 then
      return
    end
    Maid.VelocityManipulationConnection = Services.RunService.Heartbeat:Connect(function()
      local _o1393 = NonomyLibrary:ReturnFeatures()["Velocity_Manipulation_Method"]:GetSelected()
      if _o1393 == "Pivot" then
        Utility:KillMaidInstance("VelocityManipulationBody")
        local _o1394, _o1395 = Utility:GetCamera(), Utility:GetCharacterTimeout()
        if _o1394 and _o1395 then
          _o1395:PivotTo(_o1394:GetPivot() * CFrame.new(0, 0, 2560))
        end
        return
      end
      if not Maid.VelocityManipulationBody then
        local _o1396 = Instance.new("BodyVelocity")
        _o1396.MaxForce = Vector3.new(1, 1, 1) * 9000000000
        _o1396.Parent = _o1392
        Maid.VelocityManipulationBody = _o1396
      end
      Maid.VelocityManipulationBody.Velocity = _o1392.CFrame.LookVector * 2.25
    end)
  end}, "VelocityManipulation")
  Sections[_o1389]:Dropdown({Name = "Velocity Manipulation Method", Search = false, Multi = false, Required = true, Options = {"Velocity", "Pivot"}, Default = 1, Callback = function(_o1397)
  end}, "Velocity_Manipulation_Method")
end
_o1175["Games/Doors/Features/Entity Bypasses.lua"] = function(...)
  local _o1398 = "Entity Bypasses"
  Sections[_o1398]:Toggle({Name = "No Rush Entity Detection", KeybindEnabled = true, Default = false, Callback = function(_o1399)
    if not _o1399 then
      Utility:KillMaidInstance("PositionSpoofConnection")
      local _o1400 = Maid.PositionSpoofState
      if _o1400 then
        _o1400.Reasons.Rush = false
        DoorsLibrary.UpdatePositionSpoof(_o1400, Utility:GetHumanoid(), Utility:GetHumanoidRootPart())
      end
      return
    end
    Maid.PositionSpoofState = Maid.PositionSpoofState or {Active = false, Reasons = {}}
    local _o1401 = Maid.PositionSpoofState
    Maid.PositionSpoofConnection = Services.RunService.Heartbeat:Connect(function()
      _o1401.Reasons.Rush = DoorsLibrary.GetClosetEntity(NonomyLibrary:ReturnFeatures()["Detection_Distance"]:GetValue()) ~= nil
      DoorsLibrary.UpdatePositionSpoof(_o1401, Utility:GetCharacterTimeout() and Utility:GetHumanoid(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), _o1401.Reasons.Figure and 1 or -1, _o1401.Reasons.Figure and 500 or nil)
    end)
  end}, "PositionSpoof")
  Sections[_o1398]:Slider({Name = "Detection Distance", Default = 50, Minimum = 0, Maximum = 200, DisplayMethod = "Round", Callback = function(_o1402)
  end}, "WriteHere")
  Sections[_o1398]:Divider()
  Sections[_o1398]:Toggle({Name = "No Screech", KeybindEnabled = true, Default = false, Callback = function(_o1403)
    if not _o1403 then
      Utility:KillMaidInstance("NoScreechConnection")
      Utility:RemoveMethod("FireServer", "Screech")
      for _o1404, _o1405 in pairs(Maid.NoScreechRegistry or {}) do
        if _o1404.Parent then
          _o1404[_o1405.Property] = _o1405.Value
        end
      end
      Maid.NoScreechRegistry = nil
      return
    end
    if Maid.NoScreechConnection then
      return
    end
    local _o1406 = Utility:GetCamera()
    if not _o1406 then
      return
    end
    Utility:UpdateMethod("FireServer", "Screech", 1, true)
    Maid.NoScreechRegistry = {}
    local _o1407 = _o1406:FindFirstChild("Screech")
    if _o1407 then
      local _o1408 = {_o1407}
      for _o1409, _o1410 in ipairs(_o1407:GetDescendants()) do
        table.insert(_o1408, _o1410)
      end
      for _o1411, _o1412 in ipairs(_o1408) do
        if _o1412:IsA("BasePart") then
          Maid.NoScreechRegistry[_o1412] = {Property = "LocalTransparencyModifier", Value = _o1412.LocalTransparencyModifier}
          _o1412.LocalTransparencyModifier = 1
        elseif _o1412:IsA("ParticleEmitter") or _o1412:IsA("Beam") or _o1412:IsA("Trail") then
          Maid.NoScreechRegistry[_o1412] = {Property = "Enabled", Value = _o1412.Enabled}
          _o1412.Enabled = false
        elseif _o1412:IsA("Sound") then
          Maid.NoScreechRegistry[_o1412] = {Property = "Volume", Value = _o1412.Volume}
          _o1412.Volume = 0
        end
      end
    end
    Maid.NoScreechConnection = _o1406.DescendantAdded:Connect(function(_o1413)
      local _o1414 = _o1413
      while _o1414 and _o1414.Parent ~= _o1406 do
        _o1414 = _o1414.Parent
      end
      if not _o1414 or _o1414.Name ~= "Screech" then
        return
      end
      if _o1413:IsA("BasePart") then
        Maid.NoScreechRegistry[_o1413] = {Property = "LocalTransparencyModifier", Value = _o1413.LocalTransparencyModifier}
        _o1413.LocalTransparencyModifier = 1
      elseif _o1413:IsA("ParticleEmitter") or _o1413:IsA("Beam") or _o1413:IsA("Trail") then
        Maid.NoScreechRegistry[_o1413] = {Property = "Enabled", Value = _o1413.Enabled}
        _o1413.Enabled = false
      elseif _o1413:IsA("Sound") then
        Maid.NoScreechRegistry[_o1413] = {Property = "Volume", Value = _o1413.Volume}
        _o1413.Volume = 0
      end
    end)
  end}, "NoScreech")
  Sections[_o1398]:Divider()
  Sections[_o1398]:Toggle({Name = "No Seek Slowness", KeybindEnabled = true, Default = false, Callback = function(_o1415)
    if not _o1415 then
      Utility:KillMaidInstance("NoSeekSlownessConnection")
      DoorsLibrary.RestoreCharacterAttributes("SeekSlow", Maid.SeekSlownessRegistry or {})
      Maid.SeekSlownessRegistry = nil
      return
    end
    if Maid.NoSeekSlownessConnection then
      return
    end
    Maid.SeekSlownessRegistry = {}
    Maid.NoSeekSlownessConnection = Services.RunService.Heartbeat:Connect(function()
      DoorsLibrary.ClearCharacterAttribute("SeekSlow", Maid.SeekSlownessRegistry)
    end)
  end})
  Sections[_o1398]:Divider()
  Sections[_o1398]:Toggle({Name = "Delete Figure", KeybindEnabled = true, Default = false, Callback = function(_o1416)
    if not _o1416 then
      Utility:KillMaidInstance("DeleteFigureConnection")
      Utility:KillMaidInstance("DeleteFigureAdded")
      return
    end
    if typeof(isnetworkowner) ~= "function" then
      return
    end
    local _o1417 = {}
    for _o1418, _o1419 in ipairs(Services.Workspace:GetDescendants()) do
      if DoorsLibrary.IsFigure(_o1419) then
        _o1417[_o1419] = true
      end
    end
    Maid.DeleteFigureAdded = Services.Workspace.DescendantAdded:Connect(function(_o1420)
      if DoorsLibrary.IsFigure(_o1420) then
        _o1417[_o1420] = true
      end
    end)
    Maid.DeleteFigureConnection = Services.RunService.Heartbeat:Connect(function()
      for _o1421 in pairs(_o1417) do
        local _o1422 = false
        repeat
          if not _o1421.Parent then
            _o1417[_o1421] = nil
            _o1422 = true
            break
          end
          local _o1423 = _o1421.PrimaryPart or _o1421:FindFirstChildWhichIsA("BasePart")
          if _o1423 and isnetworkowner(_o1423) then
            _o1421:PivotTo(CFrame.new(-49999, -49999, -49999))
            Utility:Notify(false, "Voided")
          end
          _o1422 = true
        until true
        if not _o1422 then
          break
        end
      end
    end)
  end}, "DeleteFigure")
  Sections[_o1398]:SubLabel({Text = "Only works if the Figure grabs you and you die."})
  Sections[_o1398]:Divider()
  Sections[_o1398]:Toggle({Name = "Remove Modules", KeybindEnabled = true, Default = false, Callback = function(_o1424)
    if not _o1424 then
      Utility:KillMaidInstance("RemoveModulesLoop")
      for _o1425, _o1426 in pairs(Maid.RemovedModules or {}) do
        if _o1425.Parent then
          _o1425.Name = _o1426
        end
      end
      Maid.RemovedModules = nil
      return
    end
    Maid.RemovedModules = {}
    Maid.RemoveModulesLoop = task.spawn(function()
      local _o1427 = {Halt = "Shade", ["A-90"] = "A90", Dread = "Dread"}
      while task.wait(0.10000000000000001) do
        local _o1428, _o1429 = DoorsLibrary.GetMainUIModules(), NonomyLibrary:ReturnFeatures()["Module_List"]
        for _o1430, _o1431 in pairs(_o1427) do
          local _o1432 = _o1428 and _o1429:IsSelected(_o1430) and _o1428:FindFirstChild(_o1431)
          if _o1432 then
            _o1432.Name = _o1431 .. "_Disabled"
            Maid.RemovedModules[_o1432] = _o1431
          end
        end
      end
    end)
  end}, "RemoveModules")
  Sections[_o1398]:Dropdown({Name = "Module List", Search = false, Multi = true, Required = false, Options = {"Halt", "A-90", "Dread"}, Default = {"Halt", "A-90", "Dread"}, Callback = function(_o1433)
  end}, "Module_List")
  Sections[_o1398]:Toggle({Name = "Block Damage", KeybindEnabled = true, Default = false, Callback = function(_o1434)
    local _o1435 = {Screech = "Screech", Halt = "ShadeResult", ["A-90"] = "A90"}
    if not _o1434 then
      for _o1436, _o1437 in pairs(_o1435) do
        Utility:UnblockRemote("FireServer", _o1437)
      end
      Utility:KillMaidInstance("BlockDamageEyesState")
      return
    end
    for _o1438, _o1439 in pairs(_o1435) do
      Utility:BlockRemote("FireServer", _o1439, function()
        return NonomyLibrary:ReturnFeatures()["Block_Damage_List"]:IsSelected(_o1438)
      end)
    end
    if Maid.BlockDamageEyesState then
      return
    end
    local _o1440 = Utility:GetPlayer()
    local _o1441 = _o1440 and _o1440:FindFirstChildOfClass("PlayerGui")
    local _o1442 = _o1441 and _o1441:FindFirstChild("MainUI")
    local _o1443 = _o1442 and _o1442:FindFirstChild("Initiator")
    local _o1444, _o1445 = _o1443 and _o1443:FindFirstChild("Main_Game"), Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
    local _o1446 = _o1445 and _o1445:FindFirstChild("MotorReplication")
    if not _o1444 or not _o1446 then
      return
    end
    Maid.BlockDamageEyesState = {MainGame = require(_o1444), MotorReplication = _o1446, Destroy = function(_o1447)
      if _o1447.Cleaned then
        return
      end
      _o1447.Cleaned = true
      Services.RunService:UnbindFromRenderStep("NonomyBlockEyesBefore")
      Services.RunService:UnbindFromRenderStep("NonomyBlockEyesAfter")
      if _o1447.OriginalPitch ~= nil then
        _o1447.MainGame.ay_t = _o1447.OriginalPitch
      end
      if _o1447.MotorReplication.Parent then
        _o1447.MotorReplication:FireServer(math.ceil(_o1447.MainGame.ay_t * 10))
      end
    end}
    Services.RunService:BindToRenderStep("NonomyBlockEyesBefore", 100, function()
      local _o1448 = Maid.BlockDamageEyesState
      if not _o1448 or not NonomyLibrary:ReturnFeatures()["Block_Damage_List"]:IsSelected("Eyes") then
        return
      end
      _o1448.OriginalPitch = _o1448.MainGame.ay_t
      _o1448.MainGame.ay_t = -65
    end)
    Services.RunService:BindToRenderStep("NonomyBlockEyesAfter", 102, function()
      local _o1449 = Maid.BlockDamageEyesState
      if not _o1449 or _o1449.OriginalPitch == nil then
        return
      end
      _o1449.MainGame.ay_t = _o1449.OriginalPitch
      _o1449.OriginalPitch = nil
    end)
    _o1446:FireServer(-650)
  end}, "BlockDamage")
  Sections[_o1398]:Dropdown({Name = "Block Damage List", Search = false, Multi = true, Required = false, Options = {"Screech", "Halt", "A-90", "Eyes"}, Default = {"Screech", "Halt", "A-90", "Eyes"}, Callback = function(_o1450)
  end}, "Block_Damage_List")
end
_o1175["Games/Doors/Features/Environment Enhancements.lua"] = function(...)
  local _o1451, _o1452 = "Environment Enhancements", {"Giggle", "Dupe", "Seek Obstructions", "Killbricks", "Seeking Wall", "Snare", "Banana", "Jeff", "Gloombat Eggs"}
  Sections[_o1451]:Toggle({Name = "Bypass Hazards", KeybindEnabled = true, Default = false, Callback = function(_o1453)
    if not _o1453 then
      Utility:KillMaidInstance("BypassHazardsConnection")
      DoorsLibrary.RestoreBypassRegistry(Maid.BypassHazardsRegistry or {})
      Maid.BypassHazardsRegistry = nil
      return
    end
    Maid.BypassHazardsRegistry = {}
    for _o1454, _o1455 in ipairs(Services.Workspace:GetDescendants()) do
      DoorsLibrary.BypassHazards(_o1455, NonomyLibrary:ReturnFeatures()["Hazard_List"]:GetOptions(), Maid.BypassHazardsRegistry)
    end
    Maid.BypassHazardsConnection = Services.Workspace.DescendantAdded:Connect(function(_o1456)
      DoorsLibrary.BypassHazards(_o1456, NonomyLibrary:ReturnFeatures()["Hazard_List"]:GetOptions(), Maid.BypassHazardsRegistry)
    end)
  end}, "BypassHazards")
  Sections[_o1451]:Dropdown({Name = "Hazard List", Search = true, Multi = true, Required = false, Options = _o1452, Default = _o1452, Callback = function(_o1457)
  end}, "Hazard_List")
end
_o1175["Games/Doors/Features/Game Guidance.lua"] = function(...)
  local _o1458 = "Game Guidance"
  Sections[_o1458]:Toggle({Name = "Auto Heartbeat Minigame", KeybindEnabled = true, Default = false, Callback = function(_o1459)
    if not _o1459 then
      Utility:UnblockRemote("FireServer", "ClutchHeartbeat")
      Utility:UnblockRemote("FireServer", "HideMonster")
      return
    end
    Utility:BlockRemote("FireServer", "ClutchHeartbeat")
    Utility:BlockRemote("FireServer", "HideMonster")
  end}, "AutoHeartbeatMinigame")
  Sections[_o1458]:Divider()
  Sections[_o1458]:Toggle({Name = "Show Guidance Paths", KeybindEnabled = true, Default = false, Callback = function(_o1460)
    if not _o1460 then
      Utility:KillMaidInstance("GuidancePaths")
      Utility:KillMaidInstance("GuidancePathLeadConnection")
      Utility:KillMaidInstance("GuidancePathLead")
      Utility:KillMaidInstance("GuidancePathFolder")
      DoorsLibrary.ClearGuidanceMarkers(Maid.GuidancePathMarkers or {})
      Maid.GuidancePathMarkers = nil
      Maid.GuidancePathLeadTarget = nil
      return
    end
    Maid.GuidancePathMarkers = {}
    Maid.GuidancePathLead = DoorsLibrary.CreatePathSegment(Services.Workspace, NonomyLibrary:ReturnFeatures()["Guidance_Path_Color"].Color, 1)
    Maid.GuidancePathLeadConnection = Services.RunService.Heartbeat:Connect(function()
      local _o1461, _o1462, _o1463 = Maid.GuidancePathLead, Maid.GuidancePathLeadTarget, Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if not _o1461 or not _o1462 or not _o1463 then
        return
      end
      local _o1464 = Vector3.new(_o1463.Position.X, _o1462.Y, _o1463.Position.Z)
      _o1461.Transparency = DoorsLibrary.SetPathSegment(_o1461, _o1464, _o1462) and 0.10000000000000001 or 1
    end)
    Maid.GuidancePaths = task.spawn(function()
      local _o1465, _o1466, _o1467
      while task.wait(0.14999999999999999) do
        local _o1468, _o1469 = NonomyLibrary:ReturnFeatures()["Guidance_Path_Color"].Color, DoorsLibrary.GetNextClosedDoor()
        if _o1469 ~= _o1465 or _o1466 and not _o1466.Parent or _o1467 and not _o1467.Parent then
          _o1465 = _o1469
          _o1466 = _o1469 and DoorsLibrary.GetDoorKey(_o1469) or nil
          _o1467 = _o1469 and DoorsLibrary.GetDoorLever(_o1469) or nil
        end
        local _o1470, _o1471, _o1472, _o1473, _o1474, _o1475, _o1476 = _o1466 and not DoorsLibrary.HasDoorKey(_o1465) and _o1466 or nil, _o1467 and DoorsLibrary.IsLeverPending(_o1467) and _o1467 or nil, {}, {}, Utility:GetHumanoidRootPart(), _o1469 and DoorsLibrary.GetObjectPosition(_o1469), Instance.new("Folder")
        _o1476.Name = "NonomyGuidancePath"
        Maid.GuidancePathLead.Color = _o1468
        if DoorsLibrary.GetFloor() == "Mines" then
          local _o1477, _o1478 = not DoorsLibrary.HasGeneratorFuse() and DoorsLibrary.GetNearestFuseObjective(), DoorsLibrary.HasGeneratorFuse() and DoorsLibrary.GetPendingGeneratorSlot()
          if _o1477 then
            table.insert(_o1472, {Object = _o1477, Label = "Fuse"})
          elseif _o1478 then
            table.insert(_o1472, {Object = _o1478.Parent, Label = "Generator"})
          end
        end
        if _o1471 then
          table.insert(_o1472, {Object = _o1471, Label = "Lever"})
        end
        if _o1470 then
          table.insert(_o1472, {Object = _o1470, Label = "Key"})
        end
        if _o1474 and _o1475 then
          local _o1479 = {}
          for _o1480, _o1481 in ipairs(_o1472) do
            table.insert(_o1479, DoorsLibrary.GetObjectPosition(_o1481.Object))
          end
          table.insert(_o1479, _o1475)
          local _o1482 = Instance.new("Folder")
          _o1482.Name = "Locked"
          _o1482.Parent = _o1476
          local _o1483 = _o1474.Position
          Maid.GuidancePathLeadTarget = nil
          for _o1484, _o1485 in ipairs(_o1479) do
            local _o1486 = DoorsLibrary.GetPathPositions(_o1483, _o1485)
            if _o1486 and _o1484 == 1 then
              Maid.GuidancePathLeadTarget = _o1486[2] or _o1486[1]
              DoorsLibrary.DrawPathSegments(_o1476, _o1486, _o1468, 0.10000000000000001, 2)
            elseif _o1486 then
              DoorsLibrary.DrawPathSegments(_o1482, _o1486, Color3.fromRGB(50, 50, 50), 0.10000000000000001)
            end
            _o1483 = _o1485
          end
        else
          Maid.GuidancePathLeadTarget = nil
        end
        local _o1487 = Maid.GuidancePathFolder
        _o1476.Parent = Services.Workspace
        Maid.GuidancePathFolder = _o1476
        if _o1487 and _o1487.Parent then
          _o1487:Destroy()
        end
        if _o1469 then
          _o1473[_o1469] = true
          DoorsLibrary.AddGuidanceMarker(_o1469, _o1468, Maid.GuidancePathMarkers, "Door")
        end
        for _o1488, _o1489 in ipairs(_o1472) do
          _o1473[_o1489.Object] = true
          DoorsLibrary.AddGuidanceMarker(_o1489.Object, _o1468, Maid.GuidancePathMarkers, _o1489.Label)
        end
        for _o1490, _o1491 in pairs(Maid.GuidancePathMarkers) do
          if not _o1473[_o1490] or not _o1490.Parent then
            _o1491:Destroy()
            Maid.GuidancePathMarkers[_o1490] = nil
          end
        end
      end
    end)
  end}, "ShowGuidancePaths")
  Sections[_o1458]:ColorPicker({Name = "Guidance Path Color", Default = Color3.fromRGB(80, 210, 255), Callback = function(_o1492)
    for _o1493, _o1494 in ipairs(Maid.GuidancePathFolder and Maid.GuidancePathFolder:GetChildren() or {}) do
      if _o1494:IsA("BasePart") then
        _o1494.Color = _o1492
      end
    end
    for _o1495, _o1496 in pairs(Maid.GuidancePathMarkers or {}) do
      if _o1496 and _o1496.Parent then
        local _o1497 = _o1496:FindFirstChildWhichIsA("Frame")
        if _o1497 then
          _o1497.BackgroundColor3 = _o1492
        end
      end
    end
  end}, "Guidance_Path_Color")
end
_o1175["Games/Doors/Features/Hiding Spots.lua"] = function(...)
  local _o1498 = "Hiding Spots"
  Sections[_o1498]:Toggle({Name = "Auto Closet", KeybindEnabled = true, Default = false, Callback = function(_o1499)
    if not _o1499 then
      Utility:KillMaidInstance("AutoClosetConnection")
      Maid.AutoClosetHiddenPrompts = nil
      Maid.AutoClosetEntered = nil
      Maid.SpectateEntity = nil
      return
    end
    Maid.AutoClosetHiddenPrompts = {}
    Maid.AutoClosetConnection = Services.RunService.Heartbeat:Connect(function()
      local _o1500, _o1501 = DoorsLibrary.GetNearestEntity(nil, {Rush = true, Ambush = true, Blitz = true})
      local _o1502 = Utility:GetCharacterTimeout()
      local _o1503 = _o1502 and _o1502:GetAttribute("Hiding") == true
      if not _o1500 or _o1501 > DoorsLibrary.GetEntityDangerDistance(_o1500) + NonomyLibrary:ReturnFeatures()["Early_Trigger_Distance"]:GetValue() then
        Maid.SpectateEntity = nil
        if Maid.AutoClosetEntered and _o1503 and NonomyLibrary:ReturnFeatures()["Leave_Closet_After"].State then
          DoorsLibrary.LeaveHidingSpot()
        end
        Maid.AutoClosetEntered = nil
        return
      end
      if _o1503 then
        return
      end
      local _o1504 = NonomyLibrary:ReturnFeatures()
      local _o1505 = _o1504["Teleport_To_Closet"].State
      local _o1506, _o1507 = DoorsLibrary.GetNearestHidingSpot(_o1505 and _o1504["Closet_Search_Range"]:GetValue() or nil)
      if not _o1506 then
        return
      end
      local _o1508 = DoorsLibrary.GetHidingSpotPrompt(_o1506)
      local _o1509 = _o1508 and _o1505 and _o1507 > _o1508.MaxActivationDistance and DoorsLibrary.GetHidingSpotStandCFrame(_o1508)
      if _o1509 then
        DoorsLibrary.TeleportTo(_o1502, _o1509)
        return
      end
      if _o1508 and DoorsLibrary.FirePrompt(_o1508, Maid.AutoClosetHiddenPrompts, 2) then
        Maid.AutoClosetEntered = true
        Maid.SpectateEntity = _o1500
      end
    end)
  end}, "AutoCloset")
  Sections[_o1498]:CheckBox({Name = "Leave Closet After", Default = false, Callback = function(_o1510)
  end}, "WriteHere")
  Sections[_o1498]:CheckBox({Name = "Teleport To Closet", Default = true, Callback = function(_o1511)
  end}, "WriteHere")
  Sections[_o1498]:Slider({Name = "Closet Search Range", Default = 60, Minimum = 10, Maximum = 200, DisplayMethod = "Round", Callback = function(_o1512)
  end}, "WriteHere")
  Sections[_o1498]:Slider({Name = "Early Trigger Distance", Default = 50, Minimum = 0, Maximum = 200, DisplayMethod = "Round", Callback = function(_o1513)
  end}, "WriteHere")
  Sections[_o1498]:Toggle({Name = "Spectate Entity", KeybindEnabled = true, Default = false, Callback = function(_o1514)
    local _o1515 = Utility:GetCamera()
    if not _o1514 then
      Utility:KillMaidInstance("SpectateEntityConnection")
      if _o1515 and Maid.SpectateOriginalCameraType then
        _o1515.CameraType = Maid.SpectateOriginalCameraType
      end
      Maid.SpectateOriginalCameraType = nil
      return
    end
    if not _o1515 then
      return
    end
    Maid.SpectateOriginalCameraType = _o1515.CameraType
    _o1515.CameraType = Enum.CameraType.Scriptable
    Maid.SpectateEntityConnection = Services.RunService.RenderStepped:Connect(function()
      local _o1516, _o1517 = Maid.SpectateEntity, Utility:GetCharacterTimeout()
      local _o1518 = _o1517 and _o1517:FindFirstChild("Head")
      if not _o1516 or not _o1516.Parent or not _o1518 then
        return
      end
      local _o1519 = DoorsLibrary.GetObjectPosition(_o1516)
      if not _o1519 then
        return
      end
      local _o1520 = NonomyLibrary:ReturnFeatures()["Spectate_Mode"]:GetSelected()
      if _o1520 == "Entity to Player" then
        _o1515.CFrame = CFrame.lookAt(_o1519 + Vector3.new(0, 3, 0), _o1518.Position)
      else
        _o1515.CFrame = CFrame.lookAt(_o1518.Position, _o1519)
      end
    end)
  end}, "SpectateEntity")
  Sections[_o1498]:Dropdown({Name = "Spectate Mode", Search = false, Multi = false, Required = true, Options = {"Player to Entity", "Entity to Player"}, Default = 1, Callback = function(_o1521)
  end}, "Spectate_Mode")
  Sections[_o1498]:Divider()
  Sections[_o1498]:Toggle({Name = "Remove Closet Delay", KeybindEnabled = true, Default = false, Callback = function(_o1522)
    if not _o1522 then
      Utility:KillMaidInstance("RemoveClosetDelayConnection")
      return
    end
    Maid.RemoveClosetDelayConnection = Services.RunService.Heartbeat:Connect(function()
      local _o1523, _o1524, _o1525 = Utility:GetCharacterTimeout(), Utility:GetCharacterTimeout() and Utility:GetHumanoid(), Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
      local _o1526 = _o1525 and _o1525:FindFirstChild("CamLock")
      if not _o1523 or not _o1524 or not _o1526 then
        return
      end
      if _o1523:GetAttribute("Hiding") and _o1524.MoveDirection.Magnitude > 0 then
        _o1526:FireServer()
      end
    end)
  end}, "RemoveClosetDelay")
  Sections[_o1498]:Divider()
  Sections[_o1498]:Toggle({Name = "Transparent Hiding Spots", KeybindEnabled = true, Default = false, Callback = function(_o1527)
    if not _o1527 then
      Utility:KillMaidInstance("TransparentHidingSpotsConnection")
      for _o1528, _o1529 in pairs(Maid.TransparentHidingSpotsRegistry or {}) do
        if _o1528.Parent then
          _o1528.Transparency = _o1529
        end
      end
      Maid.TransparentHidingSpotsRegistry = nil
      return
    end
    Maid.TransparentHidingSpotsRegistry = {}
    Maid.TransparentHidingSpotsConnection = Services.RunService.Heartbeat:Connect(function()
      local _o1530, _o1531 = Utility:GetCharacterTimeout(), Services.Workspace:FindFirstChild("CurrentRooms")
      if not _o1530 or not _o1531 then
        return
      end
      local _o1532, _o1533 = NonomyLibrary:ReturnFeatures()["Transparent_Hiding_Spots_Amount"]:GetValue(), {}
      for _o1534, _o1535 in ipairs(_o1531:GetDescendants()) do
        local _o1536 = false
        repeat
          if not DoorsLibrary.IsHidingSpot(_o1535) then
            _o1536 = true
            break
          end
          local _o1537 = _o1535:FindFirstChild("HiddenPlayer")
          if not _o1537 or _o1537.Value ~= _o1530 then
            _o1536 = true
            break
          end
          for _o1538, _o1539 in ipairs(_o1535:GetDescendants()) do
            if _o1539:IsA("BasePart") then
              _o1533[_o1539] = true
              if Maid.TransparentHidingSpotsRegistry[_o1539] == nil then
                Maid.TransparentHidingSpotsRegistry[_o1539] = _o1539.Transparency
              end
              _o1539.Transparency = _o1532
            end
          end
          _o1536 = true
        until true
        if not _o1536 then
          break
        end
      end
      for _o1540, _o1541 in pairs(Maid.TransparentHidingSpotsRegistry) do
        if not _o1533[_o1540] and _o1540.Parent then
          _o1540.Transparency = _o1541
          Maid.TransparentHidingSpotsRegistry[_o1540] = nil
        end
      end
    end)
  end}, "TransparentHidingSpots")
  Sections[_o1498]:Slider({Name = "Transparency Amount", DisplayMethod = "Tenths", Minimum = 0, Maximum = 1, Default = 0.5, Precision = 1, Callback = function(_o1542)
  end}, "Transparent_Hiding_Spots_Amount")
end
_o1175["Games/Doors/Features/Interactions.lua"] = function(...)
  local _o1543 = "Interactions"
  Sections[_o1543]:Toggle({Name = "Auto Interact", KeybindEnabled = true, Default = false, Callback = function(_o1544)
    if not _o1544 then
      Utility:KillMaidInstance("AutoInteract")
      Utility:KillMaidInstance("AutoInteractAdded")
      Maid.AutoInteractRegistry = nil
      Maid.AutoInteractPrompts = nil
      return
    end
    Maid.AutoInteractRegistry = {}
    Maid.AutoInteractPrompts = {}
    for _o1545, _o1546 in ipairs(Services.Workspace:GetDescendants()) do
      if _o1546:IsA("ProximityPrompt") then
        Maid.AutoInteractRegistry[_o1546] = true
      end
    end
    Maid.AutoInteractAdded = Services.Workspace.DescendantAdded:Connect(function(_o1547)
      if _o1547:IsA("ProximityPrompt") then
        Maid.AutoInteractRegistry[_o1547] = true
      end
    end)
    Maid.AutoInteract = task.spawn(function()
      while task.wait() do
        local _o1548 = false
        repeat
          local _o1549 = NonomyLibrary:ReturnFeatures()
          local _o1550, _o1551, _o1552 = _o1549["Automatic_Interaction_Range"]:GetValue(), _o1549["Interaction_Types"], Utility:GetHumanoidRootPart()
          if not _o1552 then
            _o1548 = true
            break
          end
          for _o1553 in pairs(Maid.AutoInteractRegistry) do
            local _o1554 = false
            repeat
              if not _o1553.Parent then
                Maid.AutoInteractRegistry[_o1553] = nil
                _o1554 = true
                break
              end
              if not _o1553.Enabled then
                _o1554 = true
                break
              end
              local _o1555 = DoorsLibrary.GetPromptPosition(_o1553)
              if not _o1555 or (_o1552.Position - _o1555).Magnitude > _o1550 then
                _o1554 = true
                break
              end
              if DoorsLibrary.GetDrawerContainer(_o1553) and not DoorsLibrary.IsDrawerPrompt(_o1553) then
                _o1554 = true
                break
              end
              if DoorsLibrary.CanPromptAura(_o1553) then
                if _o1551:IsSelected("Guidance") then
                  DoorsLibrary.FirePrompt(_o1553)
                end
              elseif DoorsLibrary.IsLootPrompt(_o1553) then
                if _o1551:IsSelected("Loot") then
                  DoorsLibrary.FirePrompt(_o1553)
                end
              elseif DoorsLibrary.IsDrawerPrompt(_o1553) then
                if _o1551:IsSelected("Drawers") then
                  DoorsLibrary.FirePrompt(_o1553, Maid.AutoInteractPrompts, 1.5)
                end
              else
                local _o1556 = DoorsLibrary.GetPromptIgnoreCategory(_o1553) or "Other"
                if _o1551:IsSelected(_o1556) then
                  DoorsLibrary.FirePrompt(_o1553, Maid.AutoInteractPrompts, 1)
                end
              end
              _o1554 = true
            until true
            if not _o1554 then
              break
            end
          end
          task.wait(_o1549["Interaction_Interval"]:GetValue())
          _o1548 = true
        until true
        if not _o1548 then
          break
        end
      end
    end)
  end}, "AutoInteract")
  Sections[_o1543]:Slider({Name = "Automatic Interaction Range", DisplayMethod = "Round", Minimum = 1, Maximum = 30, Default = 12, Precision = 0, Callback = function(_o1557)
  end}, "WriteHere")
  Sections[_o1543]:Slider({Name = "Interaction Interval", DisplayMethod = "Tenths", Minimum = 0.10000000000000001, Maximum = 2, Default = 0.20000000000000001, Precision = 1, Callback = function(_o1558)
  end}, "WriteHere")
  Sections[_o1543]:Dropdown({Name = "Interaction Types", Search = false, Multi = true, Required = false, Options = {"Guidance", "Loot", "Drawers", "Currency", "Minecarts", "Locks", "Other"}, Default = {"Loot", "Drawers", "Currency", "Minecarts", "Locks"}, Callback = function(_o1559)
  end}, "Interaction_Types")
  Sections[_o1543]:Divider()
  Sections[_o1543]:Toggle({Name = "Instant Interact", KeybindEnabled = true, Default = false, Callback = function(_o1560)
    if not _o1560 then
      Utility:KillMaidInstance("InstantInteract")
      Utility:KillMaidInstance("InstantInteractAdded")
      for _o1561, _o1562 in pairs(Maid.InstantInteractRegistry or {}) do
        if _o1561.Parent then
          _o1561.HoldDuration = _o1562
        end
      end
      Maid.InstantInteractRegistry = nil
      return
    end
    Maid.InstantInteractRegistry = {}
    for _o1563, _o1564 in ipairs(Services.Workspace:GetDescendants()) do
      if _o1564:IsA("ProximityPrompt") then
        Maid.InstantInteractRegistry[_o1564] = _o1564.HoldDuration
        _o1564.HoldDuration = 0
      end
    end
    Maid.InstantInteractAdded = Services.Workspace.DescendantAdded:Connect(function(_o1565)
      if not _o1565:IsA("ProximityPrompt") then
        return
      end
      if Maid.InstantInteractRegistry[_o1565] == nil then
        Maid.InstantInteractRegistry[_o1565] = _o1565.HoldDuration
      end
      _o1565.HoldDuration = 0
    end)
  end}, "InstantInteract")
  Sections[_o1543]:Toggle({Name = "Prompt Clip", KeybindEnabled = true, Default = false, Callback = function(_o1566)
    if not _o1566 then
      Utility:KillMaidInstance("PromptClipConnection")
      for _o1567, _o1568 in pairs(Maid.PromptClipRegistry or {}) do
        if _o1567.Parent then
          _o1567.RequiresLineOfSight = _o1568
        end
      end
      Maid.PromptClipRegistry = nil
      return
    end
    Maid.PromptClipRegistry = {}
    for _o1569, _o1570 in ipairs(Services.Workspace:GetDescendants()) do
      if _o1570:IsA("ProximityPrompt") then
        Maid.PromptClipRegistry[_o1570] = _o1570.RequiresLineOfSight
        _o1570.RequiresLineOfSight = false
      end
    end
    Maid.PromptClipConnection = Services.Workspace.DescendantAdded:Connect(function(_o1571)
      if not _o1571:IsA("ProximityPrompt") then
        return
      end
      if Maid.PromptClipRegistry[_o1571] == nil then
        Maid.PromptClipRegistry[_o1571] = _o1571.RequiresLineOfSight
      end
      _o1571.RequiresLineOfSight = false
    end)
  end}, "PromptClip")
  Sections[_o1543]:Toggle({Name = "Door Reach", KeybindEnabled = true, Default = false, Callback = function(_o1572)
    if not _o1572 then
      Utility:KillMaidInstance("DoorReachConnection")
      for _o1573, _o1574 in pairs(Maid.DoorReachRegistry or {}) do
        if _o1573.Parent then
          _o1573.MaxActivationDistance = _o1574
        end
      end
      Maid.DoorReachRegistry = nil
      return
    end
    Maid.DoorReachRegistry = {}
    for _o1575, _o1576 in ipairs(Services.Workspace:GetDescendants()) do
      if DoorsLibrary.IsDoorPrompt(_o1576) then
        Maid.DoorReachRegistry[_o1576] = _o1576.MaxActivationDistance
        _o1576.MaxActivationDistance = 75
      end
    end
    Maid.DoorReachConnection = Services.Workspace.DescendantAdded:Connect(function(_o1577)
      if not DoorsLibrary.IsDoorPrompt(_o1577) then
        return
      end
      if Maid.DoorReachRegistry[_o1577] == nil then
        Maid.DoorReachRegistry[_o1577] = _o1577.MaxActivationDistance
      end
      _o1577.MaxActivationDistance = 75
    end)
  end}, "DoorReach")
end
_o1175["Games/Doors/Features/Item Handling.lua"] = function(...)
  local _o1578 = "Item Handling"
  Sections[_o1578]:Toggle({Name = "Auto Bring Dropped Items", KeybindEnabled = true, Default = false, Callback = function(_o1579)
    if not _o1579 then
      Utility:KillMaidInstance("AutoBringDroppedItems")
      return
    end
    Maid.AutoBringDroppedItems = task.spawn(function()
      while task.wait(0.5) do
        local _o1580 = Utility:GetHumanoidRootPart()
        if _o1580 then
          DoorsLibrary.BringDroppedItems(_o1580.CFrame)
        end
      end
    end)
  end}, "AutoBringDroppedItems")
  Sections[_o1578]:Button({Name = "Bring Dropped Items", Callback = function()
    local _o1581 = Utility:GetHumanoidRootPart()
    if _o1581 then
      DoorsLibrary.BringDroppedItems(_o1581.CFrame)
    end
  end}, "BringDroppedItems")
  Sections[_o1578]:Divider()
  Sections[_o1578]:Toggle({Name = "Auto Pickup Items", KeybindEnabled = true, Default = false, Callback = function(_o1582)
    if not _o1582 then
      Utility:KillMaidInstance("AutoPickupItems")
      Maid.AutoPickupItemPrompts = nil
      return
    end
    Maid.AutoPickupItemPrompts = {}
    Maid.AutoPickupItems = task.spawn(function()
      while task.wait(0.25) do
        local _o1583 = false
        repeat
          local _o1584, _o1585 = Utility:GetHumanoidRootPart(), NonomyLibrary:ReturnFeatures()["Pickup_Range"]:GetValue()
          if not _o1584 then
            _o1583 = true
            break
          end
          for _o1586, _o1587 in ipairs(DoorsLibrary.GetPickupItems()) do
            local _o1588 = DoorsLibrary.GetObjectPosition(_o1587.Object)
            if _o1588 and (_o1584.Position - _o1588).Magnitude <= _o1585 then
              DoorsLibrary.FirePrompt(_o1587.Prompt, Maid.AutoPickupItemPrompts, 1)
            end
          end
          _o1583 = true
        until true
        if not _o1583 then
          break
        end
      end
    end)
  end}, "AutoPickupItems")
  Sections[_o1578]:Button({Name = "Pick Up All Items", Callback = function()
    local _o1589, _o1590 = Utility:GetCharacter(), Utility:GetHumanoidRootPart()
    if not _o1589 or not _o1590 or Maid.PickUpAllItemsRunning then
      return
    end
    Maid.PickUpAllItemsRunning = true
    task.spawn(function()
      local _o1591 = _o1590.CFrame
      for _o1592, _o1593 in ipairs(DoorsLibrary.GetPickupItems()) do
        local _o1594 = DoorsLibrary.GetObjectPosition(_o1593.Object)
        if _o1594 and _o1593.Prompt.Parent then
          _o1589:PivotTo(CFrame.new(_o1594 + Vector3.new(0, 2, 0)))
          task.wait(0.25)
          DoorsLibrary.FirePrompt(_o1593.Prompt)
          task.wait(0.25)
        end
      end
      _o1589:PivotTo(_o1591)
      Maid.PickUpAllItemsRunning = nil
    end)
  end}, "PickUpAllItems")
  Sections[_o1578]:Slider({Name = "Pickup Range", DisplayMethod = "Round", Minimum = 1, Maximum = 20, Default = 8, Precision = 0, Callback = function(_o1595)
  end}, "WriteHere")
  Sections[_o1578]:Divider()
  Sections[_o1578]:Toggle({Name = "Infinite Crucifix", KeybindEnabled = true, Default = false, Callback = function(_o1596)
    if not _o1596 then
      Utility:KillMaidInstance("InfiniteCrucifix")
      return
    end
    if typeof(fireproximityprompt) ~= "function" then
      return
    end
    Maid.InfiniteCrucifix = Services.RunService.Heartbeat:Connect(function()
      local _o1597 = Utility:GetCharacterTimeout()
      local _o1598 = _o1597 and _o1597:FindFirstChildOfClass("Tool")
      if not _o1598 or _o1598.Name ~= "Crucifix" then
        return
      end
      local _o1599, _o1600 = DoorsLibrary.GetNearestEntity()
      if not _o1599 or _o1600 > DoorsLibrary.GetEntityDangerDistance(_o1599) then
        return
      end
      DoorsLibrary.ReuseItem("Crucifix")
    end)
  end}, "InfiniteCrucifix")
end
_o1175["Games/Doors/Features/Perception Options.lua"] = function(...)
  local _o1601 = "Perception Options"
  Sections[_o1601]:SubLabel({Text = "Must have Enabled Perception"})
  Sections[_o1601]:Toggle({Name = "Entity ESP", KeybindEnabled = true, Default = false, Callback = function(_o1602)
    if not _o1602 then
      if Maid.EntityESP then
        Maid.EntityESP.Disable()
      end
      Maid.EntityESP = nil
      return
    end
    if Maid.EntityESP then
      return
    end
    Maid.EntityESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "Entities", {ShowBoxes = true, AutoScaleBox = true, ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Entity_Color"].Color}, {GetPosition = function(_o1603)
      return DoorsLibrary.GetObjectPosition(_o1603)
    end, ConfirmTarget = function(_o1604)
        return DoorsLibrary.IsEntity(_o1604)
      end}, true)
  end}, "EntityESP")
  Sections[_o1601]:ColorPicker({Name = "Entity Color", Default = Color3.fromRGB(255, 70, 70), Callback = function(_o1605)
  end}, "WriteHere")
  Sections[_o1601]:Toggle({Name = "Entity Notifications", KeybindEnabled = true, Default = false, Callback = function(_o1606)
    if not _o1606 then
      Utility:KillMaidInstance("EntityNotificationConnection")
      Maid.NotifiedEntities = nil
      return
    end
    if Maid.EntityNotificationConnection then
      return
    end
    Maid.NotifiedEntities = {}
    Maid.EntityNotificationConnection = Services.Workspace.DescendantAdded:Connect(function(_o1607)
      local _o1608 = DoorsLibrary.GetEntityName(_o1607)
      if not _o1608 or Maid.NotifiedEntities[_o1607] then
        return
      end
      if not NonomyLibrary:ReturnFeatures()["Entity_Notification_List"]:IsSelected(_o1608) then
        return
      end
      Maid.NotifiedEntities[_o1607] = true
      Utility:Notify("Entity Detected", _o1608 .. " has spawned")
      _o1607.Destroying:Once(function()
        if Maid.NotifiedEntities then
          Maid.NotifiedEntities[_o1607] = nil
        end
      end)
    end)
  end}, "EntityNotifications")
  Sections[_o1601]:Dropdown({Name = "Entity Notification List", Search = false, Multi = true, Required = false, Options = {"Ambush", "Blitz", "Dread", "Eyes", "Figure", "Giggle", "Halt", "Haste", "Rush", "Screech", "Seek"}, Default = {"Ambush", "Blitz", "Dread", "Eyes", "Figure", "Giggle", "Halt", "Haste", "Rush", "Screech", "Seek"}, Callback = function(_o1609)
  end}, "Entity_Notification_List")
  Sections[_o1601]:Divider()
  Sections[_o1601]:Toggle({Name = "Door ESP", KeybindEnabled = true, Default = false, Callback = function(_o1610)
    if not _o1610 then
      if Maid.DoorESP ~= nil then
        Maid.DoorESP.Disable()
      end
      Maid.DoorESP = nil
      return
    end
    Maid.DoorESP = PerceptionLibrary.AddEntityFolder(Services.Workspace:FindFirstChild("CurrentRooms"), "Doors", {ShowBoxes = true, AutoScaleBox = true, ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Door_Color"].Color}, {GetPosition = function(_o1611)
      local _o1612 = _o1611:FindFirstChild("Door")
      local _o1613 = _o1612 and _o1612:FindFirstChild("Door") and _o1612.Door.Position
      return _o1613
    end, GetSizeTarget = function(_o1614)
        local _o1615 = _o1614:FindFirstChild("Door")
        return _o1615 and _o1615:FindFirstChild("Door")
      end})
  end}, "DoorESP")
  Sections[_o1601]:ColorPicker({Name = "Door Color", Default = Color3.fromRGB(87, 255, 68), Callback = function(_o1616)
  end}, "WriteHere")
  Sections[_o1601]:Toggle({Name = "Rift Room ESP", KeybindEnabled = true, Default = false, Callback = function(_o1617)
    if not _o1617 then
      if Maid.RiftRoomESP ~= nil then
        Maid.RiftRoomESP.Disable()
      end
      Maid.RiftRoomESP = nil
      return
    end
    if Maid.RiftRoomESP then
      return
    end
    Maid.RiftRoomESP = PerceptionLibrary.AddEntityFolder(Services.Workspace:FindFirstChild("CurrentRooms"), "Rift Rooms", {ShowBoxes = true, AutoScaleBox = true, ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Rift_Room_Color"].Color}, {GetPosition = function(_o1618)
      return DoorsLibrary.GetObjectPosition(_o1618)
    end, ConfirmTarget = function(_o1619)
        return DoorsLibrary.IsRiftRoom(_o1619)
      end}, true)
  end}, "RiftRoomESP")
  Sections[_o1601]:ColorPicker({Name = "Rift Room Color", Default = Color3.fromRGB(170, 80, 255), Callback = function(_o1620)
  end}, "WriteHere")
  Sections[_o1601]:Toggle({Name = "Hiding Spot ESP", KeybindEnabled = true, Default = false, Callback = function(_o1621)
    if not _o1621 then
      if Maid.HidingSpotESP ~= nil then
        Maid.HidingSpotESP.Disable()
      end
      Maid.HidingSpotESP = nil
      return
    end
    if Maid.HidingSpotESP then
      return
    end
    Maid.HidingSpotESP = PerceptionLibrary.AddEntityFolder(Services.Workspace:FindFirstChild("CurrentRooms"), "Hiding Spots", {ShowBoxes = true, AutoScaleBox = true, ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Hiding_Spot_Color"].Color}, {GetPosition = function(_o1622)
      return DoorsLibrary.GetObjectPosition(_o1622)
    end, ConfirmTarget = function(_o1623)
        return DoorsLibrary.IsHidingSpot(_o1623)
      end}, true)
  end}, "HidingSpotESP")
  Sections[_o1601]:ColorPicker({Name = "Hiding Spot Color", Default = Color3.fromRGB(80, 210, 255), Callback = function(_o1624)
  end}, "WriteHere")
  Sections[_o1601]:Toggle({Name = "Objective ESP", KeybindEnabled = true, Default = false, Callback = function(_o1625)
    if not _o1625 then
      if Maid.ObjectiveESP ~= nil then
        Maid.ObjectiveESP.Disable()
      end
      Maid.ObjectiveESP = nil
      return
    end
    if Maid.ObjectiveESP then
      return
    end
    Maid.ObjectiveESP = PerceptionLibrary.AddEntityFolder(Services.Workspace:FindFirstChild("CurrentRooms"), "Objectives", {ShowBoxes = true, AutoScaleBox = true, ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Objective_Color"].Color}, {GetPosition = function(_o1626)
      return DoorsLibrary.GetObjectPosition(_o1626)
    end, ConfirmTarget = function(_o1627)
        return DoorsLibrary.IsObjective(_o1627)
      end}, true)
  end}, "ObjectiveESP")
  Sections[_o1601]:ColorPicker({Name = "Objective Color", Default = Color3.fromRGB(255, 200, 40), Callback = function(_o1628)
  end}, "WriteHere")
  Sections[_o1601]:Divider()
  Sections[_o1601]:Toggle({Name = "Loot ESP", KeybindEnabled = true, Default = false, Callback = function(_o1629)
    if not _o1629 then
      if Maid.LootESP ~= nil then
        Maid.LootESP.Disable()
      end
      Maid.LootESP = nil
      return
    end
    if Maid.LootESP then
      return
    end
    Maid.LootESP = PerceptionLibrary.AddEntityFolder(Services.Workspace, "Loot", {ShowBoxes = true, AutoScaleBox = true, ShowName = true, ShowDistance = true, DefaultESPColor = NonomyLibrary:ReturnFeatures()["Loot_Color"].Color}, {GetPosition = function(_o1630)
      return DoorsLibrary.GetObjectPosition(_o1630)
    end, ConfirmTarget = function(_o1631)
        return DoorsLibrary.IsItem(_o1631) or DoorsLibrary.IsGold(_o1631)
      end}, true)
  end}, "LootESP")
  Sections[_o1601]:ColorPicker({Name = "Loot Color", Default = Color3.fromRGB(100, 255, 140), Callback = function(_o1632)
  end}, "WriteHere")
  Sections[_o1601]:Divider()
  Sections[_o1601]:Toggle({Name = "Item Notifications", KeybindEnabled = true, Default = false, Callback = function(_o1633)
    if not _o1633 then
      Utility:KillMaidInstance("ItemNotificationConnection")
      Maid.NotifiedItems = nil
      return
    end
    Maid.NotifiedItems = {}
    Maid.ItemNotificationConnection = Services.Workspace.DescendantAdded:Connect(function(_o1634)
      if not DoorsLibrary.IsItem(_o1634) or Maid.NotifiedItems[_o1634] then
        return
      end
      Maid.NotifiedItems[_o1634] = true
      local _o1635 = _o1634.Name
      if NonomyLibrary:ReturnFeatures()["Item_Notification_Distance"].State then
        local _o1636, _o1637 = Utility:GetHumanoidRootPart(), DoorsLibrary.GetObjectPosition(_o1634)
        if _o1636 and _o1637 then
          _o1635 = _o1635 .. " (" .. math.floor((_o1636.Position - _o1637).Magnitude) .. " studs)"
        end
      end
      Utility:Notify("Item Detected", _o1635)
      _o1634.Destroying:Once(function()
        if Maid.NotifiedItems then
          Maid.NotifiedItems[_o1634] = nil
        end
      end)
    end)
  end}, "ItemNotifications")
  Sections[_o1601]:CheckBox({Name = "Show Distance", Default = false, Callback = function(_o1638)
  end}, "Item_Notification_Distance")
end
_o1175["Games/Doors/Features/Player Actions.lua"] = function(...)
  local _o1639 = "Player Actions"
  Sections[_o1639]:Button({Name = "Reset Character", Callback = function()
    local _o1640, _o1641 = Utility:GetPlayer(), Utility:GetHumanoid()
    if not _o1640 or not _o1641 then
      return
    end
    if typeof(replicatesignal) == "function" and _o1640:FindFirstChild("Kill") then
      pcall(replicatesignal, _o1640.Kill)
      return
    end
    local _o1642 = Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
    local _o1643 = _o1642 and _o1642:FindFirstChild("Underwater")
    if _o1643 then
      _o1643:FireServer(true)
      return
    end
    _o1641.Health = 0
  end}, "ResetCharacter")
  Sections[_o1639]:Button({Name = "Return To Lobby", Callback = function()
    local _o1644 = Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
    local _o1645 = _o1644 and _o1644:FindFirstChild("Lobby")
    if _o1645 then
      _o1645:FireServer()
    end
  end}, "ReturnToLobby")
end
_o1175["Games/Doors/Features/The Archives.lua"] = function(...)
  local _o1646 = "The Archives"
  Sections[_o1646]:Toggle({Name = "Forget Me Not Skipper", KeybindEnabled = true, Default = false, Callback = function(_o1647)
    if not _o1647 then
      Utility:KillMaidInstance("ForgetMeNotConnection")
      Maid.ForgetMeNotProcessed = nil
      return
    end
    Maid.ForgetMeNotProcessed = {}
    Maid.ForgetMeNotConnection = Services.RunService.Heartbeat:Connect(function()
      local _o1648 = Services.Workspace:FindFirstChild("CurrentRooms")
      if not _o1648 then
        return
      end
      for _o1649, _o1650 in ipairs(_o1648:GetChildren()) do
        local _o1651 = false
        repeat
          local _o1652 = _o1650:FindFirstChild("ForgetMeNotVineDoors")
          if not _o1652 or Maid.ForgetMeNotProcessed[_o1652] then
            _o1651 = true
            break
          end
          Maid.ForgetMeNotProcessed[_o1652] = true
          for _o1653, _o1654 in ipairs(_o1652:GetDescendants()) do
            local _o1655 = _o1654:FindFirstChild("LookAt")
            if _o1655 and _o1655:IsA("RemoteEvent") then
              _o1655:FireServer()
            end
          end
          _o1651 = true
        until true
        if not _o1651 then
          break
        end
      end
    end)
  end}, "ForgetMeNotSkipper")
  Sections[_o1646]:Toggle({Name = "Stop Time", KeybindEnabled = true, Default = false, Callback = function(_o1656)
    if not _o1656 then
      Utility:KillMaidInstance("StopTimeConnection")
      return
    end
    Maid.StopTimeConnection = task.spawn(function()
      while task.wait(0.5) do
        local _o1657 = false
        repeat
          local _o1658 = Services.Workspace:FindFirstChild("CurrentRooms")
          if not _o1658 then
            _o1657 = true
            break
          end
          for _o1659, _o1660 in ipairs(_o1658:GetChildren()) do
            local _o1661 = _o1660:FindFirstChild("ArchivesClock", true)
            local _o1662 = _o1661 and _o1661:FindFirstChild("LookedAtRemote")
            if _o1662 then
              _o1662:FireServer()
            end
          end
          _o1657 = true
        until true
        if not _o1657 then
          break
        end
      end
    end)
  end}, "StopTime")
  Sections[_o1646]:Toggle({Name = "Time Shower", KeybindEnabled = true, Default = false, Callback = function(_o1663)
    if not _o1663 then
      Utility:KillMaidInstance("TimeShowerConnection")
      if Maid.TimeShowerLabel then
        Maid.TimeShowerLabel:Destroy()
      end
      Maid.TimeShowerLabel = nil
      return
    end
    local _o1664 = Utility:GetUserInterface()
    if not _o1664 then
      return
    end
    local _o1665 = Instance.new("TextLabel")
    _o1665.Name = "NonomyTimeShower"
    _o1665.Size = UDim2.fromOffset(150, 30)
    _o1665.Position = UDim2.new(0.5, -75, 0, 10)
    _o1665.BackgroundTransparency = 0.40000000000000002
    _o1665.BackgroundColor3 = Color3.new(0, 0, 0)
    _o1665.TextColor3 = Color3.new(1, 1, 1)
    _o1665.Font = Enum.Font.SourceSansBold
    _o1665.TextSize = 18
    _o1665.Text = "Time: --:--"
    _o1665.Parent = _o1664
    Maid.TimeShowerLabel = _o1665
    Maid.TimeShowerConnection = Services.RunService.Heartbeat:Connect(function()
      local _o1666 = Services.Workspace:FindFirstChild("CurrentRooms")
      if not _o1666 then
        return
      end
      for _o1667, _o1668 in ipairs(_o1666:GetChildren()) do
        local _o1669 = _o1668:FindFirstChild("ArchivesClock", true)
        local _o1670 = _o1669 and _o1669:FindFirstChildWhichIsA("TextLabel", true)
        if _o1670 then
          _o1665.Text = _o1670.Text
          return
        end
      end
    end)
  end}, "TimeShower")
  Sections[_o1646]:Toggle({Name = "Honcho Correct Box ESP", KeybindEnabled = true, Default = false, Callback = function(_o1671)
    if not _o1671 then
      if Maid.HonchoBoxESP ~= nil then
        Maid.HonchoBoxESP.Disable()
      end
      Maid.HonchoBoxESP = nil
      return
    end
    local _o1672 = Services.Workspace:FindFirstChild("CurrentRooms")
    if not _o1672 then
      return
    end
    Maid.HonchoBoxESP = PerceptionLibrary.AddEntityFolder(_o1672, "Correct Boxes", {ShowBoxes = true, ShowName = true, ShowDistance = true, DefaultESPColor = Color3.fromRGB(80, 255, 120)}, {GetPosition = function(_o1673)
      return DoorsLibrary.GetObjectPosition(_o1673)
    end, ConfirmTarget = function(_o1674)
        return DoorsLibrary.IsHonchoCorrectBox(_o1674)
      end}, true)
  end}, "HonchoCorrectBoxESP")
  Sections[_o1646]:Divider()
  Sections[_o1646]:Toggle({Name = "Anti Spawn", KeybindEnabled = true, Default = false, Callback = function(_o1675)
    if not _o1675 then
      Utility:KillMaidInstance("AntiSpawnConnection")
      for _o1676, _o1677 in pairs(Maid.AntiSpawnDronesRegistry or {}) do
        if _o1676.Parent then
          _o1676.Parent = _o1677
        end
      end
      Maid.AntiSpawnDronesRegistry = nil
      return
    end
    Maid.AntiSpawnDronesRegistry = {}
    for _o1678, _o1679 in ipairs(Services.Workspace:GetDescendants()) do
      DoorsLibrary.ApplyAntiSpawn(_o1679, NonomyLibrary:ReturnFeatures()["Anti_Spawn_List"]:GetOptions(), Maid.AntiSpawnDronesRegistry)
    end
    Maid.AntiSpawnConnection = Services.Workspace.DescendantAdded:Connect(function(_o1680)
      DoorsLibrary.ApplyAntiSpawn(_o1680, NonomyLibrary:ReturnFeatures()["Anti_Spawn_List"]:GetOptions(), Maid.AntiSpawnDronesRegistry)
    end)
  end}, "AntiSpawn")
  Sections[_o1646]:Dropdown({Name = "Anti Spawn List", Search = false, Multi = true, Required = false, Options = {"Alma", "Ransom", "Closet Trash", "Drones", "Scribbles"}, Default = {"Alma", "Ransom", "Closet Trash", "Drones", "Scribbles"}, Callback = function(_o1681)
  end}, "Anti_Spawn_List")
end
_o1175["Games/Doors/Features/The Backdoor.lua"] = function(...)
  local _o1682 = "The Backdoor"
  Sections[_o1682]:Toggle({Name = "Notify Haste Time", KeybindEnabled = true, Default = false, Callback = function(_o1683)
    if not _o1683 then
      Utility:KillMaidInstance("NotifyHasteConnection")
      return
    end
    local _o1684 = Services.ReplicatedStorage:FindFirstChild("FloorReplicated")
    local _o1685 = _o1684 and _o1684:FindFirstChild("DigitalTimer")
    if not _o1685 then
      return
    end
    Maid.NotifyHasteConnection = _o1685:GetPropertyChangedSignal("Value"):Connect(function()
      local _o1686 = _o1685.Value
      local _o1687 = math.floor(_o1686 / 60)
      local _o1688, _o1689 = _o1686 - _o1687 * 60, _o1687 < 10 and "0" .. tostring(_o1687) or tostring(_o1687)
      local _o1690 = _o1688 < 10 and "0" .. tostring(_o1688) or tostring(_o1688)
      Utility:Notify("Haste", "Time: " .. _o1689 .. ":" .. _o1690)
    end)
  end}, "NotifyHasteTime")
  Sections[_o1682]:Toggle({Name = "Bypass Vacuum", KeybindEnabled = true, Default = false, Callback = function(_o1691)
    if not _o1691 then
      Utility:KillMaidInstance("BypassVacuumConnection")
      DoorsLibrary.RestoreBypassRegistry(Maid.BypassVacuumRegistry or {})
      Maid.BypassVacuumRegistry = nil
      return
    end
    Maid.BypassVacuumRegistry = {}
    for _o1692, _o1693 in ipairs(Services.Workspace:GetDescendants()) do
      DoorsLibrary.BypassHazard(_o1693, DoorsLibrary.HazardConfigs["Vacuum"], Maid.BypassVacuumRegistry)
    end
    Maid.BypassVacuumConnection = Services.Workspace.DescendantAdded:Connect(function(_o1694)
      DoorsLibrary.BypassHazard(_o1694, DoorsLibrary.HazardConfigs["Vacuum"], Maid.BypassVacuumRegistry)
    end)
  end}, "BypassVacuum")
end
_o1175["Games/Doors/Features/The Hotel.lua"] = function(...)
  local _o1695 = "The Hotel"
  Sections[_o1695]:SubLabel({Text = "Guess Padlock Code tries random digits for symbols you have no hint for."})
  Sections[_o1695]:Toggle({Name = "Auto Solve Padlock", KeybindEnabled = true, Default = false, Callback = function(_o1696)
    if not _o1696 then
      Utility:KillMaidInstance("AutoSolvePadlock")
      return
    end
    if Maid.AutoSolvePadlock then
      return
    end
    Maid.AutoSolvePadlock = task.spawn(function()
      local _o1697 = {}
      while task.wait(0.5) do
        local _o1698 = false
        repeat
          local _o1699, _o1700 = DoorsLibrary.GetPadlockCode()
          local _o1701 = DoorsLibrary.GetPadlockRemote()
          if not _o1701 then
            _o1698 = true
            break
          end
          if _o1699 then
            _o1701:FireServer(_o1699)
            Utility:Notify("Padlock", "Submitted code: " .. _o1699)
            break
          end
          if not _o1700 or not NonomyLibrary:ReturnFeatures()["Guess_Padlock_Code"].State then
            _o1698 = true
            break
          end
          local _o1702 = _o1700:match("Code: (%S+)")
          local _o1703 = _o1702 and DoorsLibrary.GetRandomPadlockGuess(_o1702, _o1697)
          if _o1703 then
            _o1701:FireServer(_o1703)
          end
          _o1698 = true
        until true
        if not _o1698 then
          break
        end
      end
    end)
  end}, "AutoSolvePadlock")
  Sections[_o1695]:Toggle({Name = "Notify Library Code", KeybindEnabled = true, Default = false, Callback = function(_o1704)
    if not _o1704 then
      Utility:KillMaidInstance("NotifyLibraryCodeConnection")
      Maid.NotifiedLibraryCode = nil
      return
    end
    Maid.NotifyLibraryCodeConnection = Services.RunService.Heartbeat:Connect(function()
      if Maid.NotifiedLibraryCode then
        return
      end
      local _o1705 = DoorsLibrary.GetPadlockCode()
      if _o1705 then
        Maid.NotifiedLibraryCode = true
        Utility:Notify("Library Code", "Code: " .. _o1705)
      end
    end)
  end}, "NotifyLibraryCode")
  Sections[_o1695]:CheckBox({Name = "Guess Padlock Code", Default = false, Callback = function(_o1706)
  end}, "WriteHere")
  Sections[_o1695]:Button({Name = "Solve Library", Callback = function()
    if Maid.SolveLibraryRunning then
      return
    end
    Maid.SolveLibraryRunning = task.spawn(function()
      local _o1707, _o1708 = Utility:GetCharacter(), Utility:GetHumanoidRootPart()
      if not _o1707 or not _o1708 then
        Maid.SolveLibraryRunning = nil
        return
      end
      local _o1709, _o1710 = _o1708.CFrame, {}
      while true do
        local _o1711 = false
        repeat
          local _o1712 = DoorsLibrary.GetHintBooks(_o1710)
          if #_o1712 == 0 then
            break
          end
          local _o1713 = DoorsLibrary.GetNearestEntity(nil, {Figure = true})
          local _o1714, _o1715, _o1716, _o1717 = _o1713 and DoorsLibrary.GetObjectPosition(_o1713), 20, nil, nil
          for _o1718, _o1719 in ipairs(_o1712) do
            local _o1720 = false
            repeat
              local _o1721 = DoorsLibrary.GetObjectPosition(_o1719)
              if not _o1721 then
                _o1720 = true
                break
              end
              if _o1714 and (_o1721 - _o1714).Magnitude <= _o1715 then
                _o1720 = true
                break
              end
              local _o1722 = (_o1708.Position - _o1721).Magnitude
              if not _o1717 or _o1722 < _o1717 then
                _o1716 = _o1719
                _o1717 = _o1722
              end
              _o1720 = true
            until true
            if not _o1720 then
              break
            end
          end
          if not _o1716 then
            task.wait()
            _o1711 = true
            break
          end
          local _o1723, _o1724, _o1725 = _o1716:FindFirstChild("ActivateEventPrompt"), DoorsLibrary.GetHintCount(), os.clock()
          repeat
            local _o1726 = DoorsLibrary.GetHintBookStandCFrame(_o1716)
            if _o1726 then
              DoorsLibrary.TeleportTo(_o1707, _o1726)
            end
            DoorsLibrary.FirePrompt(_o1723)
            task.wait()
          until DoorsLibrary.GetHintCount() > _o1724 or os.clock() - _o1725 > 3
          _o1710[_o1716] = true
          _o1711 = true
        until true
        if not _o1711 then
          break
        end
      end
      DoorsLibrary.TeleportTo(_o1707, _o1709)
      local _o1727 = {}
      while task.wait(0.5) do
        local _o1728, _o1729 = DoorsLibrary.GetPadlockCode()
        local _o1730 = DoorsLibrary.GetPadlockRemote()
        if not _o1730 then
          Utility:Notify("Library", _o1729 or "The padlock remote could not be found.")
          break
        end
        if _o1728 then
          _o1730:FireServer(_o1728)
          Utility:Notify("Library", "Submitted code: " .. _o1728)
          break
        end
        if not _o1729 or not NonomyLibrary:ReturnFeatures()["Guess_Padlock_Code"].State then
          Utility:Notify("Library", _o1729 or "The padlock could not be solved.")
          break
        end
        local _o1731 = _o1729:match("Code: (%S+)")
        local _o1732 = _o1731 and DoorsLibrary.GetRandomPadlockGuess(_o1731, _o1727)
        if _o1732 then
          _o1730:FireServer(_o1732)
        end
      end
      Maid.SolveLibraryRunning = nil
    end)
  end}, "SolveLibrary")
  Sections[_o1695]:Divider()
  Sections[_o1695]:Toggle({Name = "Auto Circuit Breaker", KeybindEnabled = true, Default = false, Callback = function(_o1733)
    if not _o1733 then
      Utility:KillMaidInstance("AutoBreakerBoxConnection")
      Maid.AutoBreakerBoxLastFire = nil
      return
    end
    Maid.AutoBreakerBoxConnection = Services.RunService.Heartbeat:Connect(function()
      local _o1734, _o1735 = DoorsLibrary.GetBreakerBoxSurface(), Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
      local _o1736, _o1737 = _o1735 and _o1735:FindFirstChild("EBF"), Maid.AutoBreakerBoxLastFire
      if _o1734 and _o1736 and (not _o1737 or tick() - _o1737 > 1) then
        Maid.AutoBreakerBoxLastFire = tick()
        _o1736:FireServer()
      end
      local _o1738, _o1739 = DoorsLibrary.GetMinigameBackout(), Utility:GetCharacterTimeout()
      if _o1737 and tick() - _o1737 > 1 and tick() - _o1737 < 30 and _o1738 and _o1738.Visible and _o1739 and not _o1739:GetAttribute("InMinigame") then
        _o1738.Visible = false
      end
    end)
  end}, "AutoBreakerBox")
end
_o1175["Games/Doors/Features/The Mines.lua"] = function(...)
  local _o1740 = "The Mines"
  Sections[_o1740]:Toggle({Name = "Auto Solve Anchors", KeybindEnabled = true, Default = false, Callback = function(_o1741)
    if not _o1741 then
      Utility:KillMaidInstance("AutoSolveAnchorsConnection")
      Maid.SolvedAnchors = nil
      return
    end
    Maid.SolvedAnchors = {}
    Maid.AutoSolveAnchorsConnection = Services.RunService.Heartbeat:Connect(function()
      local _o1742, _o1743 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart(), DoorsLibrary.GetCurrentAnchor()
      if not _o1742 or not _o1743 or Maid.SolvedAnchors[_o1743] then
        return
      end
      if _o1743:GetAttribute("Activated") then
        Maid.SolvedAnchors[_o1743] = true
        return
      end
      local _o1744, _o1745 = DoorsLibrary.GetObjectPosition(_o1743), _o1743:FindFirstChild("AnchorRemote")
      if not _o1744 or not _o1745 then
        return
      end
      if (_o1742.Position - _o1744).Magnitude > 15 then
        return
      end
      local _o1746 = Utility:GetUserInterface()
      local _o1747 = _o1746 and _o1746:FindFirstChild("AnchorHintFrame", true)
      local _o1748 = _o1747 and _o1747:FindFirstChild("AnchorCode")
      if _o1748 then
        _o1745:InvokeServer(_o1748.Text)
        Maid.SolvedAnchors[_o1743] = true
      end
    end)
  end}, "AutoSolveAnchors")
  Sections[_o1740]:Divider()
  Sections[_o1740]:Toggle({Name = "Minecart Guidance", KeybindEnabled = true, Default = false, Callback = function(_o1749)
    if not _o1749 then
      Utility:KillMaidInstance("MinecartGuidance")
      DoorsLibrary.ClearGuidanceMarkers(Maid.MinecartGuidanceMarkers or {})
      Maid.MinecartGuidanceMarkers = nil
      return
    end
    Maid.MinecartGuidanceMarkers = {}
    Maid.MinecartGuidance = task.spawn(function()
      while task.wait(0.25) do
        local _o1750, _o1751, _o1752 = NonomyLibrary:ReturnFeatures(), DoorsLibrary.GetMinecartPath(), {}
        for _o1753, _o1754 in ipairs(_o1751 or {}) do
          if _o1754._part and _o1754._part.Parent then
            _o1752[_o1754._part] = true
            DoorsLibrary.AddGuidanceMarker(_o1754._part, _o1750["Minecart_Guidance_Color"].Color, Maid.MinecartGuidanceMarkers)
          end
        end
        for _o1755, _o1756 in pairs(Maid.MinecartGuidanceMarkers) do
          if not _o1752[_o1755] then
            _o1756:Destroy()
            Maid.MinecartGuidanceMarkers[_o1755] = nil
          end
        end
      end
    end)
  end}, "MinecartGuidance")
  Sections[_o1740]:ColorPicker({Name = "Minecart Guidance Color", Default = Color3.fromRGB(80, 210, 255), Callback = function(_o1757)
    for _o1758, _o1759 in pairs(Maid.MinecartGuidanceMarkers or {}) do
      if _o1759 and _o1759.Parent then
        local _o1760 = _o1759:FindFirstChildWhichIsA("Frame")
        if _o1760 then
          _o1760.BackgroundColor3 = _o1757
        end
      end
    end
  end}, "WriteHere")
  Sections[_o1740]:Divider()
  Sections[_o1740]:Toggle({Name = "Auto Steer Minecart", KeybindEnabled = true, Default = false, Callback = function(_o1761)
    if not _o1761 then
      Utility:KillMaidInstance("AutoSteerMinecartConnection")
      return
    end
    Maid.AutoSteerMinecartConnection = Services.RunService.Heartbeat:Connect(function()
      local _o1762, _o1763, _o1764 = Utility:GetCamera(), Utility:GetCharacterTimeout() and Utility:GetHumanoid(), Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if not _o1762 or not _o1763 or not _o1764 or not _o1762:FindFirstChild("MinecartRig") then
        return
      end
      local _o1765 = DoorsLibrary.GetMinecartPath()
      if _o1765 and #_o1765 > 0 then
        local _o1766, _o1767 = NonomyLibrary:ReturnFeatures()["Auto_Steer_Minecart_Turn_Distance"]:GetValue(), nil
        for _o1768, _o1769 in ipairs(_o1765) do
          if _o1769._part and _o1769._part.Parent then
            local _o1770 = (_o1764.Position - _o1769._part.Position).Magnitude
            if _o1770 <= _o1766 then
              _o1767 = _o1769
              break
            end
          end
        end
        if _o1767 and _o1767._part then
          local _o1771 = _o1767._part.Position - _o1764.Position
          _o1771 = Vector3.new(_o1771.X, 0, _o1771.Z)
          if _o1771.Magnitude > 0 then
            _o1763:Move(_o1771.Unit)
          end
        end
      end
      local _o1772 = DoorsLibrary.GetMainGameModule()
      if _o1772 and typeof(_o1772.crouch) == "function" then
        local _o1773, _o1774 = NonomyLibrary:ReturnFeatures()["Auto_Steer_Minecart_Crouch_Distance"]:GetValue(), nil
        for _o1775, _o1776 in ipairs(Services.Workspace:GetDescendants()) do
          if _o1776.Name == "DuckBoard" and _o1776.PrimaryPart then
            local _o1777 = (_o1764.Position - _o1776.PrimaryPart.Position).Magnitude
            if _o1777 <= _o1773 then
              _o1774 = _o1776
              break
            end
          end
        end
        _o1772.crouch(_o1774 ~= nil)
      end
    end)
  end}, "AutoSteerMinecart")
  Sections[_o1740]:Slider({Name = "Turn Distance", DisplayMethod = "Round", Minimum = 20, Maximum = 40, Default = 30, Precision = 0, Callback = function(_o1778)
  end}, "Auto_Steer_Minecart_Turn_Distance")
  Sections[_o1740]:Slider({Name = "Crouch Distance", DisplayMethod = "Round", Minimum = 20, Maximum = 40, Default = 30, Precision = 0, Callback = function(_o1779)
  end}, "Auto_Steer_Minecart_Crouch_Distance")
  Sections[_o1740]:Divider()
  Sections[_o1740]:Button({Name = "Auto Complete Dam Seek", Callback = function()
    task.spawn(function()
      local _o1780, _o1781 = Services.Workspace:FindFirstChild("CurrentRooms"), Utility:GetCharacter()
      if not _o1780 or not _o1781 then
        return
      end
      local _o1782 = {}
      for _o1783, _o1784 in ipairs(_o1780:GetDescendants()) do
        if _o1784.Name == "WaterPump" and not _o1784:GetAttribute("Abysall_Completed") then
          table.insert(_o1782, _o1784)
        end
      end
      table.sort(_o1782, function(_o1785, _o1786)
        local _o1787, _o1788 = DoorsLibrary.GetObjectPosition(_o1785), DoorsLibrary.GetObjectPosition(_o1786)
        return _o1787 and _o1788 and _o1787.Y < _o1788.Y
      end)
      for _o1789, _o1790 in ipairs(_o1782) do
        local _o1791 = false
        repeat
          local _o1792, _o1793 = _o1790:FindFirstChild("ValvePrompt", true), DoorsLibrary.GetObjectPosition(_o1790)
          if not _o1792 or not _o1793 then
            _o1791 = true
            break
          end
          _o1781:PivotTo(CFrame.new(_o1793))
          task.wait(0.5)
          DoorsLibrary.FirePrompt(_o1792)
          _o1790:SetAttribute("Abysall_Completed", true)
          task.wait(0.5)
          _o1791 = true
        until true
        if not _o1791 then
          break
        end
      end
    end)
  end}, "AutoCompleteDamSeek")
  Sections[_o1740]:Divider()
  Sections[_o1740]:Toggle({Name = "No Water Slowness", KeybindEnabled = true, Default = false, Callback = function(_o1794)
    if not _o1794 then
      Utility:KillMaidInstance("NoWaterSlownessConnection")
      DoorsLibrary.RestoreCharacterAttributes("WaterSlowness", Maid.WaterSlownessRegistry or {})
      Maid.WaterSlownessRegistry = nil
      return
    end
    if Maid.NoWaterSlownessConnection then
      return
    end
    Maid.WaterSlownessRegistry = {}
    Maid.NoWaterSlownessConnection = Services.RunService.Heartbeat:Connect(function()
      DoorsLibrary.ClearCharacterAttribute("WaterSlowness", Maid.WaterSlownessRegistry)
    end)
  end})
  Sections[_o1740]:Toggle({Name = "Electric Water", KeybindEnabled = true, Default = false, Callback = function(_o1795)
    if not _o1795 then
      Utility:KillMaidInstance("ElectricWaterConnection")
      for _o1796, _o1797 in ipairs(Maid.ElectricWaterParts or {}) do
        if _o1797.Parent then
          _o1797:Destroy()
        end
      end
      Maid.ElectricWaterParts = nil
      return
    end
    Maid.ElectricWaterParts = {}
    for _o1798, _o1799 in ipairs(Services.Workspace:GetDescendants()) do
      DoorsLibrary.CreateWaterBridge(_o1799, Maid.ElectricWaterParts)
    end
    Maid.ElectricWaterConnection = Services.Workspace.DescendantAdded:Connect(function(_o1800)
      DoorsLibrary.CreateWaterBridge(_o1800, Maid.ElectricWaterParts)
    end)
  end}, "BypassElectricWater")
  Sections[_o1740]:Toggle({Name = "Disable Firedamp Effect", KeybindEnabled = true, Default = false, Callback = function(_o1801)
    if not _o1801 then
      Utility:KillMaidInstance("DisableFiredampConnection")
      return
    end
    Maid.DisableFiredampConnection = Services.RunService.Heartbeat:Connect(function()
      local _o1802 = Services.Workspace:FindFirstChild("CurrentRooms")
      if not _o1802 then
        return
      end
      for _o1803, _o1804 in ipairs(_o1802:GetChildren()) do
        if _o1804:GetAttribute("Firedamp") then
          _o1804:SetAttribute("Firedamp", false)
        end
      end
      local _o1805 = Utility:GetCamera()
      local _o1806 = _o1805 and _o1805:FindFirstChild("LiveFiredamp")
      if _o1806 then
        _o1806:Destroy()
      end
    end)
  end}, "DisableFiredampEffect")
  Sections[_o1740]:Divider()
  Sections[_o1740]:Toggle({Name = "Notify Oxygen Level", KeybindEnabled = true, Default = false, Callback = function(_o1807)
    if not _o1807 then
      Utility:KillMaidInstance("NotifyOxygenConnection")
      Maid.LastOxygenLevel = nil
      return
    end
    local _o1808 = Utility:GetCharacter()
    if not _o1808 then
      return
    end
    Maid.NotifyOxygenConnection = _o1808:GetAttributeChangedSignal("Oxygen"):Connect(function()
      local _o1809 = _o1808:GetAttribute("Oxygen")
      if typeof(_o1809) ~= "number" then
        return
      end
      if Maid.LastOxygenLevel and _o1809 >= Maid.LastOxygenLevel then
        Maid.LastOxygenLevel = _o1809
        return
      end
      Maid.LastOxygenLevel = _o1809
      Utility:Notify("Oxygen", "Oxygen: " .. math.floor(_o1809 * 10) / 10 .. "%")
    end)
  end}, "NotifyOxygenLevel")
end
_o1175["Games/Doors/Features/The Outdoors.lua"] = function(...)
  local _o1810 = "The Outdoors"
  Sections[_o1810]:Toggle({Name = "Remove Surge", KeybindEnabled = true, Default = false, Callback = function(_o1811)
    if not _o1811 then
      Utility:KillMaidInstance("RemoveSurgeConnection")
      DoorsLibrary.RestoreGuiEffects(Maid.RemoveSurgeRegistry or {})
      Maid.RemoveSurgeRegistry = nil
      return
    end
    local _o1812 = Utility:GetUserInterface()
    if not _o1812 then
      return
    end
    Maid.RemoveSurgeRegistry = {}
    for _o1813, _o1814 in ipairs(_o1812:GetDescendants()) do
      if DoorsLibrary.IsGuiEffect(_o1814, "surge") then
        DoorsLibrary.HideGuiEffect(_o1814, Maid.RemoveSurgeRegistry)
      end
    end
    Maid.RemoveSurgeConnection = _o1812.DescendantAdded:Connect(function(_o1815)
      if Maid.RemoveSurgeRegistry and DoorsLibrary.IsGuiEffect(_o1815, "surge") then
        DoorsLibrary.HideGuiEffect(_o1815, Maid.RemoveSurgeRegistry)
      end
    end)
  end}, "RemoveSurge")
  Sections[_o1810]:Toggle({Name = "Block Surge Damage", KeybindEnabled = true, Default = false, Callback = function(_o1816)
    if not _o1816 then
      Utility:UnblockRemote("FireServer", "SurgeRemote")
      return
    end
    Utility:BlockRemote("FireServer", "SurgeRemote")
  end}, "BlockSurgeDamage")
end
_o1175["Games/Doors/Features/The Rooms.lua"] = function(...)
  local _o1817 = "The Rooms"
  Sections[_o1817]:Toggle({Name = "Auto Rooms", KeybindEnabled = true, Default = false, Callback = function(_o1818)
    if not _o1818 then
      Utility:KillMaidInstance("AutoRoomsConnection")
      return
    end
    Maid.AutoRoomsHiddenPrompts = {}
    Maid.AutoRoomsConnection = task.spawn(function()
      while task.wait(0.5) do
        local _o1819 = false
        repeat
          if not NonomyLibrary:ReturnFeatures()["AutoRooms"].State then
            _o1819 = true
            break
          end
          local _o1820, _o1821 = Utility:GetHumanoid(), Utility:GetHumanoidRootPart()
          if not _o1820 or not _o1821 then
            _o1819 = true
            break
          end
          local _o1822 = {}
          if NonomyLibrary:ReturnFeatures()["Auto_Rooms_Ignore_A60"].State then
            _o1822["A-60"] = true
          end
          local _o1823, _o1824 = DoorsLibrary.GetNearestEntity(_o1822)
          local _o1825
          if _o1823 and _o1824 < DoorsLibrary.GetEntityDangerDistance(_o1823) then
            local _o1826 = DoorsLibrary.GetNearestHidingSpot()
            if _o1826 then
              _o1825 = DoorsLibrary.GetObjectPosition(_o1826)
              local _o1827 = DoorsLibrary.GetHidingSpotPrompt(_o1826)
              if _o1827 and _o1825 and (_o1821.Position - _o1825).Magnitude <= _o1827.MaxActivationDistance then
                DoorsLibrary.FirePrompt(_o1827, Maid.AutoRoomsHiddenPrompts, 2)
              end
            end
          end
          if not _o1825 then
            local _o1828 = Services.Workspace:FindFirstChild("RoomExit", true)
            _o1825 = _o1828 and DoorsLibrary.GetObjectPosition(_o1828)
          end
          if not _o1825 then
            _o1819 = true
            break
          end
          local _o1829 = Services.PathfindingService:CreatePath({AgentCanJump = true, AgentCanClimb = false, WaypointSpacing = 4})
          local _o1830 = pcall(function()
            _o1829:ComputeAsync(_o1821.Position, _o1825)
          end)
          if not _o1830 or _o1829.Status ~= Enum.PathStatus.Success then
            _o1819 = true
            break
          end
          for _o1831, _o1832 in ipairs(_o1829:GetWaypoints()) do
            if not NonomyLibrary:ReturnFeatures()["AutoRooms"].State then
              break
            end
            if _o1832.Action == Enum.PathWaypointAction.Jump then
              _o1820:ChangeState(Enum.HumanoidStateType.Jumping)
            end
            _o1820:MoveTo(_o1832.Position)
            _o1820.MoveToFinished:Wait(1)
          end
          _o1819 = true
        until true
        if not _o1819 then
          break
        end
      end
    end)
  end}, "AutoRooms")
  Sections[_o1817]:CheckBox({Name = "Ignore A-60", Default = false, Callback = function(_o1833)
  end}, "Auto_Rooms_Ignore_A60")
end
_o1175["Games/Doors/Features/The Stairwell.lua"] = function(...)
  local _o1834 = "The Stairwell"
  Sections[_o1834]:Toggle({Name = "Anti Noise", KeybindEnabled = true, Default = false, Callback = function(_o1835)
    if not _o1835 then
      Utility:KillMaidInstance("AntiNoiseConnection")
      local _o1836 = Utility:GetHumanoid()
      if _o1836 then
        _o1836.AutoRotate = true
      end
      return
    end
    local _o1837 = Utility:GetHumanoid()
    if not _o1837 then
      return
    end
    _o1837.AutoRotate = false
    Maid.AntiNoiseConnection = Services.RunService.PreSimulation:Connect(function(_o1838)
      local _o1839 = Utility:GetCharacterTimeout() and Utility:GetHumanoidRootPart()
      if not _o1839 then
        return
      end
      local _o1840, _o1841 = _o1837.MoveDirection, DoorsLibrary.GetMovementSpeed() or 15
      _o1837:Move(Vector3.zero)
      _o1839.AssemblyLinearVelocity = Vector3.new(0, _o1839.AssemblyLinearVelocity.Y, 0)
      if _o1840.Magnitude > 0 then
        _o1839.CFrame = _o1839.CFrame + _o1840.Unit * _o1841 * _o1838
      end
    end)
  end}, "AntiNoise")
end
_o1175["Games/Doors/Library/DoorsLibrary.lua"] = function(...)
  local _o1842, _o1843, _o1844, _o1845, _o1846, _o1847, _o1848, _o1849, _o1850 = {}, {Ambush = "Ambush", AmbushMoving = "Ambush", BackdoorRush = "Blitz", Blitz = "Blitz", Dread = "Dread", Figure = "Figure", FigureRig = "Figure", FigureRagdoll = "Figure", Giggle = "Giggle", GiggleCeiling = "Giggle", Halt = "Halt", Haste = "Haste", Lookman = "Eyes", Rush = "Rush", RushMoving = "Rush", Screech = "Screech", Seek = "Seek", SeekMoving = "Seek", SeekMovingNewClone = "Seek", Shade = "Halt"}, {Anchor = true, BreakerPole = true, BreakerSwitch = true, ElectricalKeyObtain = true, Fuse = true, FuseObtain = true, GateLever = true, Generator = true, KeyObtain = true, LeverForGate = true, LiveBreakerPolePickup = true, LiveHintBook = true, Pump = true, Valve = true, Wax_Door = true}, {Bandage = true, Battery = true, BulkLight = true, Candle = true, CandleStick = true, Crucifix = true, Flashlight = true, Glowstick = true, Lighter = true, Lockpick = true, Shears = true, SkeletonKey = true, ["Skeleton Key"] = true, Straplight = true, Vitamins = true}, {Backdoor_Wardrobe = true, Bed = true, Dumpster = true, HideBed = true, Locker = true, Locker_Large = true, Locker_Small = true, Rooms_Locker = true, Toolshed = true, Wardrobe = true}, {Collision = 0.17999999999999999, Crouch = -0.98199999999999998, Clone = 0.17999999999999999, CloneCrouch = -0.98199999999999998, Root = 0}, {Collision = 2.3279999999999998, Crouch = 1.3280000000000001, Clone = 1.75, CloneCrouch = 0.75, Root = -2.3460000000000001}, {Collision = 2.5259999999999998, Crouch = 1.3280000000000001, Clone = 1.75, CloneCrouch = 0.75, Root = -2.3460000000000001}, 2.3460000000000001
  function _o1842.GetCollisionOffsets(_o1851, _o1852, _o1853, _o1854)
    if not _o1851 then
      return _o1847
    end
    local _o1855, _o1856, _o1857 = _o1852 and _o1849 or _o1848, (_o1854 or _o1850) / _o1850, _o1853 == 1 and -1 or 1
    return {Collision = _o1855.Collision * _o1856 * _o1857, Crouch = _o1855.Crouch * _o1856 * _o1857, Clone = _o1855.Clone * _o1856 * _o1857, CloneCrouch = _o1855.CloneCrouch * _o1856 * _o1857, Root = _o1855.Root * _o1856 * _o1857}
  end
  function _o1842.GetFloor()
    local _o1858 = Services.ReplicatedStorage:FindFirstChild("GameData")
    local _o1859 = _o1858 and _o1858:FindFirstChild("Floor")
    return _o1859 and _o1859.Value
  end
  function _o1842.IsLegacyFloor(_o1860)
    return _o1860 == "Fools" or _o1860 == "OldHotel"
  end
  local _o1861 = {[Enum.HumanoidStateType.Freefall] = true, [Enum.HumanoidStateType.Jumping] = true, [Enum.HumanoidStateType.FallingDown] = true}
  function _o1842.UpdatePositionSpoof(_o1862, _o1863, _o1864, _o1865, _o1866)
    if not _o1863 or not _o1864 then
      return
    end
    if _o1862.Active and _o1863 ~= _o1862.Humanoid then
      _o1862.Active = false
      _o1862.HipHeight = nil
      _o1862.GroundTargetY = nil
    end
    local _o1867 = false
    for _o1868, _o1869 in pairs(_o1862.Reasons) do
      if _o1869 then
        _o1867 = true
        break
      end
    end
    local _o1870 = _o1842.IsLegacyFloor(_o1842.GetFloor())
    if _o1867 ~= _o1862.Active then
      _o1862.Humanoid = _o1863
      if not _o1870 then
        if _o1867 then
          local _o1871 = Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
          local _o1872 = _o1871 and _o1871:FindFirstChild("Crouch")
          if not _o1872 then
            return
          end
          _o1862.Direction = _o1865 or -1
          _o1862.Magnitude = _o1866 or _o1850
          _o1862.HipHeight = _o1863.HipHeight
          _o1864.CFrame = _o1864.CFrame * CFrame.new(0, _o1862.Magnitude * _o1862.Direction, 0)
          _o1863.HipHeight = 0.050000000000000003
          _o1872:FireServer(true, true)
        elseif _o1862.HipHeight then
          _o1864.CFrame = _o1864.CFrame * CFrame.new(0, -_o1862.Magnitude * _o1862.Direction, 0)
          _o1863.HipHeight = _o1862.HipHeight
          _o1862.HipHeight = nil
        end
      end
      _o1862.Active = _o1867
      if not _o1867 then
        _o1862.GroundTargetY = nil
      end
    elseif _o1867 and _o1864.Anchored and _o1862.Magnitude and _o1862.Direction then
      _o1864.CFrame = _o1864.CFrame * CFrame.new(0, _o1862.Magnitude * _o1862.Direction, 0)
    end
    if not _o1862.Active or _o1870 then
      return
    end
    if not _o1861[_o1863:GetState()] then
      local _o1873 = _o1842.GetGroundPosition(_o1864.Position)
      _o1862.GroundTargetY = _o1873.Y + _o1862.Magnitude * _o1862.Direction
    elseif _o1862.GroundTargetY and _o1864.Position.Y > _o1862.GroundTargetY then
      local _o1874 = _o1864.Position
      _o1864.CFrame = CFrame.new(_o1874.X, _o1862.GroundTargetY, _o1874.Z) * (_o1864.CFrame - _o1874)
    end
  end
  function _o1842.IsCrouching()
    local _o1875 = Utility:GetCharacter()
    return _o1875 and _o1875:GetAttribute("Crouching") == true
  end
  function _o1842.GetMovementSpeed()
    local _o1876 = Utility:GetCharacter()
    if not _o1876 then
      return
    end
    local _o1877, _o1878 = _o1876:GetAttribute("Crouching") and 10 or 15, _o1876:GetAttribute("WaterSlowness")
    if typeof(_o1878) == "number" then
      _o1877 = _o1877 * ((100 - _o1878) / 100)
    end
    local _o1879 = Services.ReplicatedStorage:FindFirstChild("GameData")
    local _o1880 = _o1879 and _o1879:FindFirstChild("Floor")
    if _o1880 and _o1880.Value == "Party" then
      _o1877 = _o1877 + 10
    end
    return _o1877
  end
  function _o1842.ClearCharacterAttribute(_o1881, _o1882)
    local _o1883 = Utility:GetCharacter()
    if not _o1882[_o1883] then
      _o1882[_o1883] = {HadAttribute = _o1883:GetAttribute(_o1881) ~= nil, Value = _o1883:GetAttribute(_o1881)}
    end
    _o1883:SetAttribute(_o1881, nil)
  end
  function _o1842.RestoreCharacterAttributes(_o1884, _o1885)
    for _o1886, _o1887 in pairs(_o1885) do
      if _o1886.Parent and _o1887.HadAttribute then
        _o1886:SetAttribute(_o1884, _o1887.Value)
      end
      _o1885[_o1886] = nil
    end
  end
  function _o1842.IsEntity(_o1888)
    return _o1842.GetEntityName(_o1888) ~= nil
  end
  function _o1842.IsObjective(_o1889)
    return _o1844[_o1889.Name] == true
  end
  function _o1842.IsItem(_o1890)
    if _o1890.Parent and _o1890.Parent.Name == "Bookcase" then
      return false
    end
    return (_o1890:IsA("Model") or _o1890:IsA("Tool")) and _o1845[_o1890.Name] == true
  end
  function _o1842.IsGold(_o1891)
    return _o1891.Name == "Gold" or _o1891.Name == "GoldPile"
  end
  function _o1842.IsHidingSpot(_o1892)
    return _o1846[_o1892.Name] == true
  end
  function _o1842.IsRiftRoom(_o1893)
    if not _o1893 or not _o1893:IsA("Model") then
      return false
    end
    return _o1893.Name:sub(1, 9) == "RiftRoom_"
  end
  function _o1842.GetEntityName(_o1894)
    local _o1895 = _o1894 and _o1843[_o1894.Name]
    if _o1895 == "Figure" and not _o1894:IsA("Model") then
      return nil
    end
    return _o1895
  end
  function _o1842.GetObjectPosition(_o1896)
    if not _o1896 then
      return
    end
    if _o1896:IsA("Attachment") then
      return _o1896.WorldPosition
    end
    if _o1896:IsA("BasePart") then
      return _o1896.Position
    end
    if _o1896:IsA("Model") then
      return _o1896:GetPivot().Position
    end
    local _o1897 = _o1896:FindFirstChildWhichIsA("BasePart", true)
    return _o1897 and _o1897.Position or nil
  end
  function _o1842.GetNearestKeyObjective()
    local _o1898, _o1899 = Utility:GetHumanoidRootPart(), Services.Workspace:FindFirstChild("CurrentRooms")
    if not _o1898 or not _o1899 then
      return
    end
    local _o1900, _o1901
    for _o1902, _o1903 in ipairs(_o1899:GetDescendants()) do
      if _o1903.Name == "KeyObtain" then
        local _o1904 = _o1842.GetObjectPosition(_o1903)
        if _o1904 then
          local _o1905 = (_o1898.Position - _o1904).Magnitude
          if not _o1901 or _o1905 < _o1901 then
            _o1900 = _o1903
            _o1901 = _o1905
          end
        end
      end
    end
    return _o1900
  end
  function _o1842.GetNearestFuseObjective()
    local _o1906, _o1907 = Utility:GetHumanoidRootPart(), Services.Workspace:FindFirstChild("CurrentRooms")
    if not _o1906 or not _o1907 then
      return
    end
    local _o1908, _o1909
    for _o1910, _o1911 in ipairs(_o1907:GetDescendants()) do
      if _o1911.Name == "FuseObtain" then
        local _o1912 = _o1842.GetObjectPosition(_o1911)
        if _o1912 then
          local _o1913 = (_o1906.Position - _o1912).Magnitude
          if not _o1909 or _o1913 < _o1909 then
            _o1908 = _o1911
            _o1909 = _o1913
          end
        end
      end
    end
    return _o1908
  end
  function _o1842.HasGeneratorFuse()
    local _o1914, _o1915 = Utility:GetPlayer(), Utility:GetCharacter()
    local _o1916 = _o1914 and _o1914:FindFirstChildOfClass("Backpack")
    for _o1917, _o1918 in ipairs({_o1915, _o1916}) do
      if _o1918 and _o1918:FindFirstChild("GeneratorFuse") then
        return true
      end
    end
    return false
  end
  function _o1842.GetPendingGeneratorSlot()
    local _o1919 = Services.Workspace:FindFirstChild("CurrentRooms")
    if not _o1919 then
      return
    end
    for _o1920, _o1921 in ipairs(_o1919:GetDescendants()) do
      if _o1921.Name == "MinesGenerator" then
        local _o1922 = _o1921:FindFirstChild("FusesPrompt", true)
        if _o1922 and _o1922.Enabled then
          return _o1922
        end
      end
    end
  end
  function _o1842.GetHintBooks(_o1923)
    local _o1924, _o1925 = Services.Workspace:FindFirstChild("CurrentRooms"), {}
    if not _o1924 then
      return _o1925
    end
    for _o1926, _o1927 in ipairs(_o1924:GetDescendants()) do
      if _o1927.Name == "LiveHintBook" and not (_o1923 and _o1923[_o1927]) then
        local _o1928 = _o1927:FindFirstChild("ActivateEventPrompt")
        if _o1928 and _o1928.Enabled then
          table.insert(_o1925, _o1927)
        end
      end
    end
    return _o1925
  end
  function _o1842.GetHintCount()
    local _o1929 = Utility:GetUserInterface()
    local _o1930 = _o1929 and _o1929:FindFirstChild("PermUI")
    local _o1931, _o1932 = _o1930 and _o1930:FindFirstChild("Hints", true), 0
    if not _o1931 then
      return _o1932
    end
    for _o1933, _o1934 in ipairs(_o1931:GetChildren()) do
      if _o1934.Name == "Icon" and (_o1934:IsA("ImageLabel") or _o1934:IsA("ImageButton")) then
        _o1932 = _o1932 + 1
      end
    end
    return _o1932
  end
  function _o1842.GetHintBookStandCFrame(_o1935)
    local _o1936 = Utility:GetHumanoidRootPart()
    if not _o1936 or not _o1935 then
      return
    end
    local _o1937 = _o1935:GetPivot()
    local _o1938 = Vector3.new(_o1937.LookVector.X, 0, _o1937.LookVector.Z)
    if _o1938.Magnitude < 0.001 then
      _o1938 = Vector3.new(0, 0, 1)
    end
    local _o1939, _o1940 = _o1937.Position + _o1938.Unit * 3, _o1936.Parent
    local _o1941, _o1942 = _o1940 and _o1940:FindFirstChildOfClass("Humanoid"), RaycastParams.new()
    _o1942.FilterType = Enum.RaycastFilterType.Exclude
    _o1942.FilterDescendantsInstances = {_o1940, _o1935}
    local _o1943, _o1944 = Services.Workspace:Raycast(Vector3.new(_o1939.X, _o1937.Position.Y, _o1939.Z), Vector3.new(0, -12, 0), _o1942), _o1937.Position.Y
    if _o1943 and _o1941 then
      _o1944 = _o1943.Position.Y + _o1941.HipHeight + _o1936.Size.Y / 2
    end
    return CFrame.new(_o1939.X, _o1944, _o1939.Z) * (_o1936.CFrame - _o1936.Position)
  end
  function _o1842.GetWalkPathSegmentData(_o1945, _o1946)
    local _o1947 = (_o1946 - _o1945).Magnitude
    if _o1947 <= 0 then
      return
    end
    local _o1948, _o1949 = Vector3.new(0.29999999999999999, 0.12, _o1947), CFrame.lookAt((_o1945 + _o1946) / 2, _o1946)
    return _o1948, _o1949
  end
  function _o1842.GetKeyPathLineData(_o1950)
    local _o1951, _o1952 = Utility:GetHumanoidRootPart(), _o1842.GetObjectPosition(_o1950)
    if not _o1951 or not _o1952 then
      return
    end
    local _o1953, _o1954 = _o1842.GetGroundPosition(_o1951.Position, _o1950), _o1842.GetGroundPosition(_o1952, _o1950)
    local _o1955 = (_o1954 - _o1953).Magnitude
    if _o1955 <= 0 then
      return
    end
    local _o1956, _o1957 = Vector3.new(0.29999999999999999, 0.12, _o1955), CFrame.lookAt((_o1953 + _o1954) / 2, _o1954)
    return _o1956, _o1957
  end
  function _o1842.GetGuiEffectData(_o1958)
    if _o1958:IsA("GuiObject") then
      return "Visible", _o1958.Visible
    end
    if _o1958:IsA("LayerCollector") then
      return "Enabled", _o1958.Enabled
    end
  end
  function _o1842.GetGroundPosition(_o1959, _o1960)
    local _o1961, _o1962, _o1963 = RaycastParams.new(), {}, Utility:GetCharacter()
    if _o1963 then
      table.insert(_o1962, _o1963)
    end
    if _o1960 then
      table.insert(_o1962, _o1960)
    end
    _o1961.FilterType = Enum.RaycastFilterType.Exclude
    _o1961.FilterDescendantsInstances = _o1962
    _o1961.IgnoreWater = true
    local _o1964 = Services.Workspace:Raycast(_o1959 + Vector3.new(0, 5, 0), Vector3.new(0, -40, 0), _o1961)
    return _o1964 and _o1964.Position + Vector3.new(0, 0.080000000000000002, 0) or _o1959 - Vector3.new(0, 2.7999999999999998, 0)
  end
  function _o1842.GetCameraShaker()
    return require(Utility:GetUserInterface().MainUI.Initiator.Main_Game).camShaker
  end
  function _o1842.IsGuiEffect(_o1965, _o1966)
    if not _o1965:IsA("GuiObject") and not _o1965:IsA("LayerCollector") then
      return false
    end
    _o1966 = string.lower(_o1966)
    while _o1965 do
      if string.find(string.lower(_o1965.Name), _o1966, 1, true) then
        return true
      end
      _o1965 = _o1965.Parent
    end
    return false
  end
  function _o1842.GetPromptPosition(_o1967)
    local _o1968 = _o1967.Parent
    while _o1968 and _o1968 ~= Services.Workspace do
      if _o1968:IsA("Attachment") then
        return _o1968.WorldPosition
      end
      if _o1968:IsA("BasePart") then
        return _o1968.Position
      end
      if _o1968:IsA("Model") then
        return _o1968:GetPivot().Position
      end
      _o1968 = _o1968.Parent
    end
  end
  function _o1842.GetPromptsInRange(_o1969)
    local _o1970 = Utility:GetHumanoidRootPart()
    if not _o1970 then
      return {}
    end
    local _o1971 = {}
    for _o1972, _o1973 in ipairs(Services.Workspace:GetDescendants()) do
      if _o1973:IsA("ProximityPrompt") and _o1973.Enabled then
        local _o1974 = _o1842.GetPromptPosition(_o1973)
        if _o1974 and (_o1970.Position - _o1974).Magnitude <= _o1969 then
          table.insert(_o1971, _o1973)
        end
      end
    end
    return _o1971
  end
  function _o1842.IsLootPrompt(_o1975)
    if not _o1975:IsA("ProximityPrompt") then
      return false
    end
    local _o1976 = _o1975.Parent
    while _o1976 and _o1976 ~= Services.Workspace do
      if _o1976.Name:find("Purchasable", 1, true) or _o1976.Name:find("Shop", 1, true) then
        return false
      end
      _o1976 = _o1976.Parent
    end
    if _o1975.Name == "ModulePrompt" then
      return true
    end
    local _o1977 = _o1975.Name:lower()
    if _o1977:find("pickup", 1, true) or _o1977:find("loot", 1, true) or _o1977:find("gold", 1, true) then
      return true
    end
    _o1976 = _o1975.Parent
    while _o1976 and _o1976 ~= Services.Workspace do
      if _o1842.IsItem(_o1976) or _o1842.IsGold(_o1976) or _o1842.IsChest(_o1976) then
        return true
      end
      if _o1976.Name == "GlitchCube" or _o1976.Name:find("Jeff", 1, true) then
        return true
      end
      _o1976 = _o1976.Parent
    end
    return false
  end
  function _o1842.GetDrawerContainer(_o1978)
    if not _o1978 or not _o1978:IsA("ProximityPrompt") then
      return
    end
    local _o1979 = _o1978.Parent
    while _o1979 and _o1979 ~= Services.Workspace do
      if _o1979.Name == "DrawerContainer" then
        return _o1979
      end
      if _o1978.Name == "ActivateEventPrompt" and (_o1979.Name == "Locker_Small" or _o1979.Name == "Locker_Large" or _o1979.Name == "Toolbox" or _o1979.Name == "Toolshed_Small") then
        return _o1979
      end
      _o1979 = _o1979.Parent
    end
  end
  function _o1842.IsDrawerPrompt(_o1980, _o1981)
    if not _o1980 or not _o1980:IsA("ProximityPrompt") or not _o1981 and not _o1980.Enabled then
      return false
    end
    if not _o1842.GetDrawerContainer(_o1980) then
      return false
    end
    local _o1982 = _o1980.ActionText:lower()
    return _o1982 == "loot" or _o1982 == "open"
  end
  function _o1842.CanPromptAura(_o1983, _o1984)
    if not _o1983 or not _o1983.Parent or not _o1983:IsA("ProximityPrompt") or not _o1983.Enabled then
      return false
    end
    local _o1985 = Services.Workspace:FindFirstChild("CurrentRooms")
    if not _o1985 or not _o1983:IsDescendantOf(_o1985) or _o1842.IsDrawerPrompt(_o1983) then
      return false
    end
    if _o1983.Name ~= "ModulePrompt" and _o1983.Name ~= "ActivateEventPrompt" and _o1983.Name ~= "UnlockPrompt" and _o1983.Name ~= "AwesomePrompt" and _o1983.Name ~= "LeverPrompt" then
      return false
    end
    local _o1986, _o1987 = Utility:GetHumanoidRootPart(), _o1842.GetPromptPosition(_o1983)
    if not _o1986 or not _o1987 then
      return false
    end
    if (_o1986.Position - _o1987).Magnitude > math.min(_o1984 or _o1983.MaxActivationDistance, _o1983.MaxActivationDistance) then
      return false
    end
    if _o1983.Name == "UnlockPrompt" then
      local _o1988 = _o1983.Parent
      while _o1988 and _o1988.Parent ~= _o1985 do
        _o1988 = _o1988.Parent
      end
      local _o1989 = _o1988 and _o1988:FindFirstChild("Door")
      return _o1989 ~= nil and _o1983:IsDescendantOf(_o1989)
    end
    local _o1990 = _o1983.Parent
    while _o1990 and _o1990 ~= _o1985 do
      if _o1983.Name == "ActivateEventPrompt" and (_o1990.Name == "LiveHintBook" or _o1990.Name == "LeverForGate" or _o1990.Name == "GateLever" or _o1990.Name == "LiveBreakerPolePickup" or _o1990.Name == "MinesGateButton" or _o1990.Name == "IndustrialGate") then
        return true
      end
      if _o1983.Name == "AwesomePrompt" and _o1990.Name == "VentGrate" then
        return true
      end
      if _o1983.Name == "LeverPrompt" and _o1990.Name == "MinesGenerator" then
        return true
      end
      if _o1983.Name == "ModulePrompt" and (_o1990.Name == "KeyObtain" or _o1990.Name == "ElectricalKeyObtain" or _o1990.Name == "LibraryHintPaper" or _o1990.Name == "FuseObtain" or _o1990.Name == "LiveBreakerPolePickup") then
        return true
      end
      _o1990 = _o1990.Parent
    end
    return false
  end
  function _o1842.FirePrompt(_o1991, _o1992, _o1993)
    if not _o1991 or not _o1991.Parent or not _o1991:IsA("ProximityPrompt") or not _o1991.Enabled then
      return false
    end
    local _o1994 = _o1842.GetDrawerContainer(_o1991)
    if _o1992 then
      if _o1992[_o1991] or _o1994 and _o1992[_o1994] then
        return false
      end
      if _o1994 then
        _o1992[_o1994] = true
      else
        _o1992[_o1991] = true
      end
    end
    local _o1995, _o1996 = _o1991.ActionText, pcall(function()
      if typeof(fireproximityprompt) == "function" then
        fireproximityprompt(_o1991)
        return
      end
      _o1991:InputHoldBegin()
      task.wait(_o1991.HoldDuration)
      _o1991:InputHoldEnd()
    end)
    if _o1992 and _o1994 and _o1996 then
      task.spawn(function()
        local _o1997, _o1998 = os.clock() + 0.59999999999999998, _o1991:HasTag("DisableWhenEnabledOnClient")
        while os.clock() < _o1997 do
          task.wait()
          if not _o1991.Parent or _o1991.ActionText ~= _o1995 or not _o1998 and not _o1991.Enabled then
            task.wait(_o1993 or 1.5)
            _o1992[_o1994] = nil
            return
          end
        end
        _o1992[_o1994] = nil
        if _o1991.Parent and _o1998 then
          _o1991.Enabled = true
        end
      end)
      return _o1996, _o1996
    end
    if _o1994 then
      if _o1992 then
        task.delay(_o1993 or 1.5, function()
          _o1992[_o1994] = nil
        end)
      end
      return _o1996, _o1996
    end
    if _o1992 then
      task.delay(_o1993 or 1, function()
        _o1992[_o1991] = nil
      end)
    end
    return _o1996, _o1996
  end
  function _o1842.TeleportTo(_o1999, _o2000)
    if not _o1999 or not _o2000 then
      return false
    end
    _o1999:PivotTo(_o2000)
    return true
  end
  function _o1842.HoldPrompt(_o2001)
    if not _o2001 or not _o2001.Parent or not _o2001:IsA("ProximityPrompt") or not _o2001.Enabled then
      return false
    end
    return pcall(function()
      _o2001:InputHoldBegin()
      task.wait(math.max(_o2001.HoldDuration, 0.10000000000000001) + 0.10000000000000001)
      _o2001:InputHoldEnd()
    end)
  end
  function _o1842.GetPadlockRemote()
    local _o2002 = Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
    return _o2002 and _o2002:FindFirstChild("PL")
  end
  function _o1842.GetPadlockCode()
    local _o2003 = Utility:GetUserInterface()
    local _o2004 = _o2003:FindFirstChild("PermUI")
    local _o2005, _o2006 = _o2004 and _o2004:FindFirstChild("Hints", true), Services.Workspace:FindFirstChild("CurrentRooms")
    local _o2007 = _o2006 and _o2006:FindFirstChild("50")
    local _o2008 = _o2007 and _o2007:FindFirstChild("Door")
    local _o2009 = _o2008 and _o2008:FindFirstChild("Padlock")
    if not _o2005 then
      return nil, "The padlock hints are not available yet."
    end
    if not _o2009 then
      return nil, "The Room 50 padlock was not found."
    end
    local _o2010 = {}
    for _o2011, _o2012 in ipairs(_o2005:GetChildren()) do
      if _o2012.Name == "Icon" and (_o2012:IsA("ImageLabel") or _o2012:IsA("ImageButton")) then
        local _o2013 = _o2012:FindFirstChild("TextLabel") or _o2012:FindFirstChildWhichIsA("TextLabel", true)
        local _o2014 = _o2013 and _o2013.Text:match("%d")
        if _o2014 then
          _o2010[math.round(_o2012.ImageRectOffset.X)] = _o2014
        end
      end
    end
    local _o2015 = {}
    for _o2016, _o2017 in ipairs(_o2009:GetChildren()) do
      if _o2017.Name == "Number" and _o2017:IsA("BasePart") and typeof(_o2017:GetAttribute("ID")) == "number" then
        table.insert(_o2015, _o2017)
      end
    end
    table.sort(_o2015, function(_o2018, _o2019)
      return _o2018:GetAttribute("ID") < _o2019:GetAttribute("ID")
    end)
    if #_o2015 == 0 then
      return nil, "The padlock wheels were not found."
    end
    local _o2020, _o2021 = {}, 0
    for _o2022, _o2023 in ipairs(_o2015) do
      local _o2024 = _o2023:FindFirstChild("SymbolUI")
      local _o2025 = _o2024 and _o2024:FindFirstChildWhichIsA("ImageLabel", true)
      local _o2026 = _o2025 and _o2010[math.round(_o2025.ImageRectOffset.X)]
      if _o2026 then
        _o2020[_o2022] = _o2026
      else
        _o2020[_o2022] = "_"
        _o2021 = _o2021 + 1
      end
    end
    local _o2027 = table.concat(_o2020)
    if _o2021 > 0 then
      return nil, "Code: " .. _o2027 .. " (" .. #_o2015 - _o2021 .. "/" .. #_o2015 .. " symbols found)."
    end
    return _o2027
  end
  function _o1842.SolvePadlock()
    local _o2028, _o2029 = _o1842.GetPadlockCode()
    if not _o2028 then
      return false, _o2029
    end
    local _o2030 = Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
    local _o2031 = _o2030 and _o2030:FindFirstChild("PL")
    if not _o2031 then
      return false, "The padlock remote could not be found."
    end
    _o2031:FireServer(_o2028)
    return true, "Submitted code: " .. tostring(_o2028)
  end
  function _o1842.GetMinecartPath()
    local _o2032 = Services.ReplicatedStorage:FindFirstChild("NodeObject")
    local _o2033, _o2034 = _o2032 and _o2032:FindFirstChild("MinecartNodes"), Utility:GetHumanoidRootPart()
    if not _o2033 or not _o2034 then
      return
    end
    local _o2035, _o2036 = pcall(require, _o2033)
    if not _o2035 or not _o2036.allGeneratedNodeObjects then
      return
    end
    local _o2037, _o2038 = nil, math.huge
    for _o2039, _o2040 in pairs(_o2036.allGeneratedNodeObjects) do
      if _o2040._part and _o2040._part.Parent then
        local _o2041 = (_o2034.Position - _o2040._part.Position).Magnitude
        if _o2041 < _o2038 then
          local _o2042, _o2043 = pcall(function()
            return _o2040:getArrayOfNodeObjectsToTheEnd()
          end)
          if _o2042 and _o2043 then
            _o2038 = _o2041
            _o2037 = _o2043
          end
        end
      end
    end
    return _o2037
  end
  function _o1842.AddGuidanceMarker(_o2044, _o2045, _o2046, _o2047)
    if _o2046[_o2044] then
      return
    end
    local _o2048 = _o2044:IsA("BasePart") and _o2044 or _o2044:FindFirstChildWhichIsA("BasePart", true)
    if not _o2048 then
      return
    end
    local _o2049 = Instance.new("BillboardGui")
    _o2049.Name = "NonomyGuidance"
    _o2049.Adornee = _o2048
    _o2049.AlwaysOnTop = true
    _o2049.Size = UDim2.fromOffset(18, 18)
    _o2049.Parent = Utility:GetUserInterface()
    local _o2050 = Instance.new("Frame")
    _o2050.Size = UDim2.fromScale(1, 1)
    _o2050.BackgroundColor3 = _o2045
    _o2050.BorderSizePixel = 0
    _o2050.Parent = _o2049
    local _o2051 = Instance.new("UICorner")
    _o2051.CornerRadius = UDim.new(1, 0)
    _o2051.Parent = _o2050
    local _o2052 = Instance.new("UIStroke")
    _o2052.Color = Color3.fromRGB(255, 255, 255)
    _o2052.Thickness = 2
    _o2052.Parent = _o2050
    if _o2047 then
      local _o2053 = Instance.new("TextLabel")
      _o2053.AnchorPoint = Vector2.new(0.5, 0)
      _o2053.Position = UDim2.new(0.5, 0, 1, 2)
      _o2053.Size = UDim2.fromOffset(0, 14)
      _o2053.AutomaticSize = Enum.AutomaticSize.X
      _o2053.BackgroundTransparency = 1
      _o2053.Font = Enum.Font.GothamBold
      _o2053.Text = _o2047
      _o2053.TextColor3 = Color3.fromRGB(255, 255, 255)
      _o2053.TextSize = 13
      _o2053.TextStrokeTransparency = 0
      _o2053.Parent = _o2049
    end
    _o2046[_o2044] = _o2049
  end
  function _o1842.ClearGuidanceMarkers(_o2054)
    for _o2055, _o2056 in pairs(_o2054) do
      _o2056:Destroy()
      _o2054[_o2055] = nil
    end
  end
  function _o1842.GetPathPositions(_o2057, _o2058)
    local _o2059 = Vector3.new(_o2057.X - _o2058.X, 0, _o2057.Z - _o2058.Z)
    local _o2060 = _o2059.Magnitude > 0.001 and _o2059.Unit or Vector3.zero
    local _o2061 = {_o2058 + _o2060 * 3, _o2058, _o2058 + _o2060 * 6}
    for _o2062, _o2063 in ipairs(_o2061) do
      local _o2064 = Services.PathfindingService:CreatePath({AgentCanJump = true, AgentCanClimb = false, WaypointSpacing = 6})
      local _o2065 = pcall(function()
        _o2064:ComputeAsync(_o2057, _o2063)
      end)
      if _o2065 and _o2064.Status == Enum.PathStatus.Success then
        local _o2066 = {}
        for _o2067, _o2068 in ipairs(_o2064:GetWaypoints()) do
          table.insert(_o2066, _o2068.Position)
        end
        return _o2066
      end
    end
    return {_o2057, _o2058}
  end
  function _o1842.CreatePathSegment(_o2069, _o2070, _o2071)
    local _o2072 = Instance.new("Part")
    _o2072.Name = "NonomyGuidanceSegment"
    _o2072.Anchored = true
    _o2072.CanCollide = false
    _o2072.CanQuery = false
    _o2072.CanTouch = false
    _o2072.CastShadow = false
    _o2072.Material = Enum.Material.Neon
    _o2072.Color = _o2070
    _o2072.Transparency = _o2071
    _o2072.Size = Vector3.new(0.29999999999999999, 0.12, 0.10000000000000001)
    _o2072.Parent = _o2069
    return _o2072
  end
  function _o1842.SetPathSegment(_o2073, _o2074, _o2075)
    local _o2076, _o2077 = _o1842.GetWalkPathSegmentData(_o2074, _o2075)
    if not _o2076 then
      return false
    end
    _o2073.Size = _o2076
    _o2073.CFrame = _o2077
    return true
  end
  function _o1842.DrawPathSegments(_o2078, _o2079, _o2080, _o2081, _o2082)
    for _o2083 = _o2082 or 1, #_o2079 - 1 do
      local _o2084 = _o1842.CreatePathSegment(_o2078, _o2080, _o2081)
      if not _o1842.SetPathSegment(_o2084, _o2079[_o2083], _o2079[_o2083 + 1]) then
        _o2084:Destroy()
      end
    end
  end
  local _o2085, _o2086 = {Ambush = 150, Blitz = 85, Rush = 85}, {Rush = true, Ambush = true, Blitz = true}
  function _o1842.GetClosetEntity(_o2087)
    local _o2088, _o2089 = _o1842.GetNearestEntity(nil, _o2086)
    if _o2088 and _o2089 <= _o1842.GetEntityDangerDistance(_o2088) + _o2087 then
      return _o2088
    end
  end
  function _o1842.GetEntityDangerDistance(_o2090)
    local _o2091 = _o1842.GetEntityName(_o2090)
    return _o2091 and _o2085[_o2091] or 100
  end
  function _o1842.GetNearestEntity(_o2092, _o2093)
    local _o2094 = Utility:GetHumanoidRootPart()
    if not _o2094 then
      return
    end
    local _o2095, _o2096
    for _o2097, _o2098 in ipairs(Services.Workspace:GetDescendants()) do
      local _o2099 = false
      repeat
        if not _o1842.IsEntity(_o2098) then
          _o2099 = true
          break
        end
        local _o2100 = _o1842.GetEntityName(_o2098)
        if _o2092 and _o2100 and _o2092[_o2100] then
          _o2099 = true
          break
        end
        if _o2093 and not (_o2100 and _o2093[_o2100]) then
          _o2099 = true
          break
        end
        local _o2101 = _o1842.GetObjectPosition(_o2098)
        if not _o2101 then
          _o2099 = true
          break
        end
        local _o2102 = (_o2094.Position - _o2101).Magnitude
        if not _o2096 or _o2102 < _o2096 then
          _o2095 = _o2098
          _o2096 = _o2102
        end
        _o2099 = true
      until true
      if not _o2099 then
        break
      end
    end
    return _o2095, _o2096
  end
  function _o1842.GetHidingSpotPrompt(_o2103)
    if not _o2103 then
      return
    end
    local _o2104 = _o2103:FindFirstChild("HidePrompt") or _o2103:FindFirstChild("HidingPrompt")
    if _o2104 then
      return _o2104
    end
    for _o2105, _o2106 in ipairs(_o2103:GetDescendants()) do
      if _o2106:IsA("ProximityPrompt") and (_o2106.Name == "HidePrompt" or _o2106.Name == "HidingPrompt") then
        return _o2106
      end
    end
  end
  function _o1842.GetNearestHidingSpot(_o2107)
    local _o2108, _o2109 = Utility:GetHumanoidRootPart(), Services.Workspace:FindFirstChild("CurrentRooms")
    if not _o2108 or not _o2109 then
      return
    end
    local _o2110, _o2111
    for _o2112, _o2113 in ipairs(_o2109:GetDescendants()) do
      local _o2114 = false
      repeat
        if not _o1842.IsHidingSpot(_o2113) then
          _o2114 = true
          break
        end
        local _o2115 = _o1842.GetHidingSpotPrompt(_o2113)
        if not _o2115 or not _o2115.Enabled then
          _o2114 = true
          break
        end
        local _o2116 = _o1842.GetPromptPosition(_o2115)
        if not _o2116 then
          _o2114 = true
          break
        end
        local _o2117 = (_o2108.Position - _o2116).Magnitude
        if _o2117 > (_o2107 or _o2115.MaxActivationDistance) then
          _o2114 = true
          break
        end
        if not _o2111 or _o2117 < _o2111 then
          _o2110 = _o2113
          _o2111 = _o2117
        end
        _o2114 = true
      until true
      if not _o2114 then
        break
      end
    end
    return _o2110, _o2111
  end
  function _o1842.GetHidingSpotStandCFrame(_o2118)
    local _o2119, _o2120 = Utility:GetHumanoidRootPart(), _o2118 and _o1842.GetPromptPosition(_o2118)
    if not _o2119 or not _o2120 then
      return
    end
    local _o2121 = Vector3.new(_o2119.Position.X - _o2120.X, 0, _o2119.Position.Z - _o2120.Z)
    if _o2121.Magnitude < 0.001 then
      return
    end
    local _o2122, _o2123 = _o2120 + _o2121.Unit * math.min(4, _o2118.MaxActivationDistance / 2), _o2119.Parent
    local _o2124, _o2125 = _o2123 and _o2123:FindFirstChildOfClass("Humanoid"), RaycastParams.new()
    _o2125.FilterType = Enum.RaycastFilterType.Exclude
    _o2125.FilterDescendantsInstances = {_o2123, _o2118:FindFirstAncestorWhichIsA("Model")}
    local _o2126, _o2127 = Services.Workspace:Raycast(Vector3.new(_o2122.X, _o2120.Y, _o2122.Z), Vector3.new(0, -12, 0), _o2125), _o2120.Y
    if _o2126 and _o2124 then
      _o2127 = _o2126.Position.Y + _o2124.HipHeight + _o2119.Size.Y / 2
    end
    return CFrame.new(_o2122.X, _o2127, _o2122.Z) * (_o2119.CFrame - _o2119.Position)
  end
  function _o1842.GetBreakerBoxSurface()
    local _o2128 = Services.Workspace:FindFirstChild("CurrentRooms")
    if not _o2128 then
      return
    end
    for _o2129, _o2130 in ipairs(_o2128:GetDescendants()) do
      if _o2130:IsA("SurfaceGui") then
        local _o2131 = _o2130:FindFirstChild("Frame")
        local _o2132 = _o2131 and _o2131:FindFirstChild("Code")
        if _o2132 and _o2132.Visible then
          return _o2130
        end
      end
    end
  end
  function _o1842.GetMinigameBackout()
    local _o2133 = Utility:GetUserInterface()
    return _o2133 and _o2133:FindFirstChild("MinigameBackout")
  end
  function _o1842.GetCurrentAnchor()
    local _o2134 = Utility:GetUserInterface()
    local _o2135 = _o2134 and _o2134:FindFirstChild("AnchorHintFrame", true)
    local _o2136, _o2137 = _o2135 and _o2135:FindFirstChild("AnchorCode"), Services.Workspace:FindFirstChild("CurrentRooms")
    if not _o2136 or not _o2137 then
      return
    end
    for _o2138, _o2139 in ipairs(_o2137:GetDescendants()) do
      if _o2139.Name == "MinesAnchor" then
        local _o2140 = _o2139:FindFirstChild("Sign")
        local _o2141 = _o2140 and _o2140:FindFirstChildWhichIsA("TextLabel", true)
        if _o2141 and _o2141.Text == _o2136.Text then
          return _o2139
        end
      end
    end
  end
  function _o1842.GetRandomPadlockGuess(_o2142, _o2143)
    for _o2144 = 1, 20 do
      local _o2145 = {}
      for _o2146 = 1, #_o2142 do
        local _o2147 = _o2142:sub(_o2146, _o2146)
        _o2145[_o2146] = _o2147 == "_" and tostring(math.random(0, 9)) or _o2147
      end
      local _o2148 = table.concat(_o2145)
      if not _o2143[_o2148] or _o2144 == 20 then
        _o2143[_o2148] = true
        return _o2148
      end
    end
  end
  function _o1842.GetPromptIgnoreCategory(_o2149)
    if not _o2149:IsA("ProximityPrompt") then
      return
    end
    local _o2150 = _o2149.Name
    if _o2150 == "UnlockPrompt" or _o2150 == "LockPrompt" or _o2150 == "SkullPrompt" or _o2150 == "ThingToEnable" or _o2150 == "FusesPrompt" then
      return "Locks"
    end
    local _o2151 = _o2149.Parent
    while _o2151 and _o2151 ~= Services.Workspace do
      if _o2151.Name == "TrackLever" then
        return
      end
      if _o1842.IsGold(_o2151) then
        return "Currency"
      end
      if _o2151.Name:find("Minecart", 1, true) then
        return "Minecarts"
      end
      _o2151 = _o2151.Parent
    end
  end
  local _o2152, _o2153 = {Chest = true, ChestBox = true, VineChest = true, Mouse = true}, {Figure = true, FigureEnd = true, FigureHotelEnd = true, FigureHotelFire = true, SeekIntroFools = true, SeekIntroHotel = true, SeekIntroMines = true, SeekIntroMines2 = true, SerewSeekDrain = true, SewerSeekLower = true, GrumbleNestEnd = true, EyestalkIntro = true}
  function _o1842.HideGuiEffect(_o2154, _o2155)
    local _o2156, _o2157 = _o1842.GetGuiEffectData(_o2154)
    if not _o2156 or _o2155[_o2154] then
      return
    end
    _o2155[_o2154] = {Property = _o2156, Value = _o2157}
    _o2154[_o2156] = false
  end
  function _o1842.RestoreGuiEffects(_o2158)
    for _o2159, _o2160 in pairs(_o2158) do
      if _o2159.Parent then
        _o2159[_o2160.Property] = _o2160.Value
      end
      _o2158[_o2159] = nil
    end
  end
  function _o1842.IsOtherPlayerCharacter(_o2161)
    if not _o2161:IsA("Model") or _o2161 == Utility:GetCharacter() then
      return false
    end
    return Services.Players:GetPlayerFromCharacter(_o2161) ~= nil
  end
  function _o1842.IsChest(_o2162)
    return _o2152[_o2162.Name] == true
  end
  function _o1842.IsLadder(_o2163)
    return _o2163.Name == "Ladder"
  end
  function _o1842.IsCutsceneModule(_o2164)
    return _o2164:IsA("ModuleScript") and _o2153[_o2164.Name] == true
  end
  function _o1842.GetNextClosedDoor()
    local _o2165 = Services.ReplicatedStorage:FindFirstChild("GameData")
    local _o2166 = _o2165 and _o2165:FindFirstChild("LatestRoom")
    local _o2167, _o2168, _o2169, _o2170 = _o2166 and tonumber(_o2166.Value) or 0, Services.Workspace:FindFirstChild("CurrentRooms"), nil, nil
    for _o2171, _o2172 in ipairs(_o2168 and _o2168:GetChildren() or {}) do
      local _o2173 = false
      repeat
        local _o2174, _o2175 = _o2172:FindFirstChild("Door"), tonumber(_o2172.Name)
        if not _o2174 or not _o2174:IsA("Model") or _o2174:GetAttribute("Opened") == true then
          _o2173 = true
          break
        end
        if not _o2175 or _o2175 < _o2167 then
          _o2173 = true
          break
        end
        if not _o2170 or _o2175 < _o2170 then
          _o2169 = _o2174
          _o2170 = _o2175
        end
        _o2173 = true
      until true
      if not _o2173 then
        break
      end
    end
    return _o2169
  end
  function _o1842.GetDoorFrontCFrame(_o2176, _o2177)
    local _o2178 = Utility:GetHumanoidRootPart()
    if not _o2176 or not _o2178 then
      return
    end
    local _o2179 = _o2176:GetPivot()
    local _o2180 = Vector3.new(_o2179.LookVector.X, 0, _o2179.LookVector.Z)
    if _o2180.Magnitude < 0.001 then
      return
    end
    _o2180 = _o2180.Unit
    if _o2180:Dot(_o2178.Position - _o2179.Position) < 0 then
      _o2180 = -_o2180
    end
    local _o2181 = _o2178.CFrame - _o2178.Position
    return CFrame.new(_o2179.Position + _o2180 * _o2177) * _o2181
  end
  function _o1842.GetKeyHoldCFrame(_o2182)
    local _o2183, _o2184 = Utility:GetHumanoidRootPart(), _o1842.GetObjectPosition(_o2182)
    if not _o2183 or not _o2184 then
      return
    end
    return CFrame.new(_o2184 + Vector3.new(0, 4, 0)) * (_o2183.CFrame - _o2183.Position)
  end
  function _o1842.IsDoorLocked(_o2185)
    if not _o2185 or _o2185:GetAttribute("Opened") == true then
      return false
    end
    local _o2186 = _o2185:FindFirstChild("Lock")
    local _o2187 = _o2186 and _o2186:FindFirstChild("UnlockPrompt")
    return _o2187 ~= nil and _o2187.Enabled
  end
  function _o1842.GetDoorKey(_o2188)
    local _o2189, _o2190 = Services.Workspace:FindFirstChild("CurrentRooms"), _o2188 and _o2188:GetAttribute("RoomID")
    if not _o2189 or _o2190 == nil then
      return
    end
    for _o2191, _o2192 in ipairs(_o2189:GetDescendants()) do
      if _o2192.Name == "KeyObtain" and _o2192:GetAttribute("LockID") == _o2190 then
        return _o2192
      end
    end
  end
  function _o1842.GetDoorLever(_o2193)
    local _o2194 = _o2193 and _o2193.Parent
    for _o2195, _o2196 in ipairs(_o2194 and _o2194:GetDescendants() or {}) do
      if _o2196.Name == "LeverForGate" or _o2196.Name == "GateLever" then
        return _o2196
      end
    end
  end
  function _o1842.IsLeverPending(_o2197)
    local _o2198, _o2199 = _o2197 and _o2197:FindFirstChild("ActivateEventPrompt", true), _o2197 and _o2197:FindFirstChildWhichIsA("PrismaticConstraint", true)
    if not _o2198 or not _o2198.Enabled then
      return false
    end
    return not _o2199 or _o2199.CurrentPosition >= 0
  end
  function _o1842.DoorNeedsKey(_o2200)
    return _o1842.IsDoorLocked(_o2200) and _o1842.GetDoorKey(_o2200) ~= nil
  end
  function _o1842.HasDoorKey(_o2201)
    local _o2202, _o2203, _o2204 = Utility:GetPlayer(), Utility:GetCharacter(), _o2201 and _o2201:GetAttribute("RoomID")
    if not _o2202 or _o2204 == nil then
      return false
    end
    local _o2205 = _o2202:FindFirstChildOfClass("Backpack")
    for _o2206, _o2207 in ipairs({_o2203, _o2205}) do
      if _o2207 then
        for _o2208, _o2209 in ipairs(_o2207:GetChildren()) do
          if _o2209:IsA("Tool") and _o2209:GetAttribute("LockID") == _o2204 then
            return true
          end
        end
      end
    end
    return false
  end
  function _o1842.GetKeyPrompts(_o2210)
    if not _o2210 then
      return
    end
    local _o2211, _o2212 = _o2210:FindFirstChild("ModulePrompt"), _o2210.Parent
    while _o2212 and _o2212.Name ~= "DrawerContainer" and _o2212 ~= Services.Workspace do
      _o2212 = _o2212.Parent
    end
    local _o2213 = _o2212 and _o2212.Name == "DrawerContainer" and _o2212:FindFirstChild("ActivateEventPrompt", true) or nil
    return _o2211, _o2213
  end
  function _o1842.GetKeyDrawer(_o2214)
    local _o2215 = _o2214 and _o2214.Parent
    while _o2215 and _o2215.Name ~= "DrawerContainer" and _o2215 ~= Services.Workspace do
      _o2215 = _o2215.Parent
    end
    return _o2215 and _o2215.Name == "DrawerContainer" and _o2215 or nil
  end
  function _o1842.IsKeyInDrawer(_o2216)
    return _o2216 ~= nil and _o1842.GetKeyDrawer(_o2216) ~= nil
  end
  function _o1842.GetContainerStandCFrame(_o2217)
    local _o2218, _o2219 = Utility:GetHumanoidRootPart(), _o2217 and _o2217:FindFirstChild("Knobs")
    if not _o2218 or not _o2219 then
      return
    end
    local _o2220 = Vector3.new(_o2219.Position.X - _o2217:GetPivot().Position.X, 0, _o2219.Position.Z - _o2217:GetPivot().Position.Z)
    if _o2220.Magnitude < 0.001 then
      _o2220 = Vector3.new(_o2219.CFrame.LookVector.X, 0, _o2219.CFrame.LookVector.Z)
    end
    local _o2221, _o2222 = _o2219.Position + _o2220.Unit * 3, _o2218.Parent
    local _o2223, _o2224 = _o2222 and _o2222:FindFirstChildOfClass("Humanoid"), RaycastParams.new()
    _o2224.FilterType = Enum.RaycastFilterType.Exclude
    _o2224.FilterDescendantsInstances = {_o2222, _o2217}
    local _o2225, _o2226 = Services.Workspace:Raycast(Vector3.new(_o2221.X, _o2219.Position.Y, _o2221.Z), Vector3.new(0, -12, 0), _o2224), _o2219.Position.Y
    if _o2225 and _o2223 then
      _o2226 = _o2225.Position.Y + _o2223.HipHeight + _o2218.Size.Y / 2
    end
    return CFrame.new(_o2221.X, _o2226, _o2221.Z) * (_o2218.CFrame - _o2218.Position)
  end
  function _o1842.GetDrawerStandCFrame(_o2227)
    return _o1842.GetContainerStandCFrame(_o2227 and _o1842.GetKeyDrawer(_o2227))
  end
  function _o1842.GetDrawerPrompts()
    local _o2228, _o2229 = Services.Workspace:FindFirstChild("CurrentRooms"), {}
    if not _o2228 then
      return _o2229
    end
    for _o2230, _o2231 in ipairs(_o2228:GetDescendants()) do
      if _o2231:IsA("ProximityPrompt") and _o1842.IsDrawerPrompt(_o2231, true) and _o1842.IsInOpenedRoom(_o2231) then
        table.insert(_o2229, _o2231)
      end
    end
    return _o2229
  end
  function _o1842.FireDrawerPrompt(_o2232)
    if not _o2232 or not _o2232.Parent or not _o2232:IsA("ProximityPrompt") then
      return false
    end
    return pcall(function()
      if typeof(fireproximityprompt) == "function" then
        fireproximityprompt(_o2232)
        return
      end
      _o2232:InputHoldBegin()
      task.wait(_o2232.HoldDuration)
      _o2232:InputHoldEnd()
    end)
  end
  function _o1842.CanGrabKey(_o2233)
    local _o2234, _o2235 = _o1842.GetKeyPrompts(_o2233)
    if _o2234 and _o2234.Enabled then
      return true
    end
    return _o2235 ~= nil and _o2235.Enabled
  end
  local _o2236 = {Figure = true, FigureRig = true, FigureRagdoll = true}
  function _o1842.IsFigure(_o2237)
    return _o2236[_o2237.Name] == true and _o2237:IsA("Model")
  end
  function _o1842.GetNearestFigure(_o2238, _o2239)
    local _o2240 = Utility:GetHumanoidRootPart()
    if not _o2240 then
      return
    end
    local _o2241, _o2242
    for _o2243 in pairs(_o2238) do
      local _o2244 = false
      repeat
        if not _o2243.Parent then
          _o2238[_o2243] = nil
          _o2244 = true
          break
        end
        local _o2245 = _o2243.PrimaryPart or _o2243:FindFirstChildWhichIsA("BasePart")
        if not _o2245 then
          _o2244 = true
          break
        end
        local _o2246 = (_o2240.Position - _o2245.Position).Magnitude
        if _o2246 < _o2239 and (not _o2242 or _o2246 < _o2242) then
          _o2241 = _o2243
          _o2242 = _o2246
        end
        _o2244 = true
      until true
      if not _o2244 then
        break
      end
    end
    return _o2241
  end
  function _o1842.IsHonchoCorrectBox(_o2247)
    if _o2247.Name ~= "ArchivesStorageBox" then
      return false
    end
    local _o2248 = _o2247:GetAttribute("Tool_BoxID")
    if _o2248 == nil then
      return false
    end
    local _o2249 = Services.Workspace:FindFirstChild("CurrentRooms")
    if not _o2249 then
      return false
    end
    for _o2250, _o2251 in ipairs(_o2249:GetChildren()) do
      local _o2252 = _o2251:FindFirstChild("ArchivesPackageDeposit", true)
      if _o2252 and _o2252:GetAttribute("BoxID") == _o2248 then
        return true
      end
    end
    return false
  end
  function _o1842.GetMainUIModules()
    local _o2253 = Utility:GetPlayer()
    local _o2254 = _o2253 and _o2253:FindFirstChildOfClass("PlayerGui")
    local _o2255 = _o2254 and _o2254:FindFirstChild("MainUI")
    local _o2256 = _o2255 and _o2255:FindFirstChild("Initiator")
    local _o2257 = _o2256 and _o2256:FindFirstChild("Main_Game")
    local _o2258 = _o2257 and _o2257:FindFirstChild("RemoteListener")
    return _o2258 and _o2258:FindFirstChild("Modules")
  end
  function _o1842.GetMainGameModule()
    local _o2259 = Utility:GetUserInterface()
    local _o2260 = _o2259 and _o2259:FindFirstChild("MainUI")
    local _o2261 = _o2260 and _o2260:FindFirstChild("Initiator")
    local _o2262 = _o2261 and _o2261:FindFirstChild("Main_Game")
    return _o2262 and require(_o2262)
  end
  local _o2263, _o2264 = {Hotel = 100, Mines = 200, Backdoor = 100, Garden = 50, Fools = 100, Rooms = 1000}, {Mines = 100, Backdoor = -50}
  function _o1842.GetFloorProgress()
    local _o2265 = Services.ReplicatedStorage:FindFirstChild("GameData")
    local _o2266, _o2267 = _o2265 and _o2265:FindFirstChild("Floor"), _o2265 and _o2265:FindFirstChild("LatestRoom")
    if not _o2266 or not _o2267 then
      return
    end
    local _o2268 = _o2263[_o2266.Value] or 100
    local _o2269 = math.clamp((tonumber(_o2267.Value) or 0) + (_o2264[_o2266.Value] or 0), 0, _o2268)
    return _o2266.Value, _o2269, _o2268
  end
  function _o1842.IsInOpenedRoom(_o2270)
    local _o2271, _o2272 = Services.Workspace:FindFirstChild("CurrentRooms"), Services.ReplicatedStorage:FindFirstChild("GameData")
    local _o2273 = _o2272 and _o2272:FindFirstChild("LatestRoom")
    if not _o2271 or not _o2273 then
      return false
    end
    local _o2274 = _o2270
    while _o2274 and _o2274.Parent ~= _o2271 do
      _o2274 = _o2274.Parent
    end
    local _o2275 = _o2274 and tonumber(_o2274.Name)
    return _o2275 ~= nil and _o2275 <= (tonumber(_o2273.Value) or 0)
  end
  function _o1842.GetGoldPrompt(_o2276)
    return _o2276 and _o2276:FindFirstChild("LootPrompt", true)
  end
  function _o1842.GetGoldValue(_o2277)
    return tonumber(_o2277:GetAttribute("GoldValue")) or 0
  end
  function _o1842.GetGlitchDelay(_o2278, _o2279)
    return math.min(_o2278 + 0.125 * math.max(_o2279 - 2, 0), 2)
  end
  function _o1842.GetDeathScreen()
    local _o2280 = Utility:GetUserInterface():FindFirstChild("MainUI")
    local _o2281 = _o2280 and _o2280:FindFirstChild("Death")
    local _o2282 = _o2281 and _o2281:FindFirstChild("HelpfulDialog")
    if not _o2281 or not _o2281.Visible or not _o2282 or not _o2282.Visible then
      return
    end
    return _o2281
  end
  function _o1842.IsKnobRewardShown()
    local _o2283 = Utility:GetUserInterface():FindFirstChild("MainUI")
    local _o2284 = _o2283 and _o2283:FindFirstChild("Statistics")
    if not _o2284 or not _o2284.Visible then
      return false
    end
    local _o2285, _o2286 = _o2284:FindFirstChild("Knobs"), _o2284:FindFirstChild("KnobsFinal")
    return _o2285 ~= nil and _o2286 ~= nil and _o2285.Text ~= "" and _o2286.Text ~= ""
  end
  _o1842.LobbyPlaceId = 6516141723
  function _o1842.HostSoloRun(_o2287)
    local _o2288 = Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
    local _o2289 = _o2288 and _o2288:FindFirstChild("CreateElevator")
    if not _o2289 then
      return false
    end
    _o2289:FireServer({FriendsOnly = true, MaxPlayers = 1, Mods = {}, Destination = _o2287, Settings = {}})
    return true
  end
  function _o1842.StartElevator()
    local _o2290 = Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
    local _o2291 = _o2290 and _o2290:FindFirstChild("ElevatorStart")
    if not _o2291 then
      return false
    end
    _o2291:FireServer(true)
    return true
  end
  function _o1842.ConfirmItemShop()
    local _o2292 = Utility:GetUserInterface():FindFirstChild("MainUI")
    local _o2293 = _o2292 and _o2292:FindFirstChild("ItemShop")
    local _o2294 = _o2293 and _o2293:FindFirstChild("Confirm")
    if not _o2293 or not _o2293.Visible or not _o2294 or not _o2294.Visible then
      return false
    end
    if typeof(getconnections) ~= "function" then
      return false
    end
    for _o2295, _o2296 in ipairs(getconnections(_o2294.MouseButton1Down)) do
      _o2296:Fire()
    end
    return true
  end
  function _o1842.GetElevatorCallPrompt()
    local _o2297, _o2298 = Services.Workspace:FindFirstChild("CurrentRooms"), Services.ReplicatedStorage:FindFirstChild("GameData")
    local _o2299, _o2300 = _o2298 and _o2298:FindFirstChild("LatestRoom"), _o2297 and _o2297:FindFirstChild("0")
    local _o2301 = _o2300 and _o2300:FindFirstChild("StarterElevator")
    if not _o2301 or not _o2299 or _o2299.Value ~= 0 then
      return
    end
    return _o2301:FindFirstChild("SkipPrompt", true)
  end
  function _o1842.GetRunSummary()
    local _o2302 = Utility:GetUserInterface():FindFirstChild("MainUI")
    local _o2303, _o2304 = _o2302 and _o2302:FindFirstChild("Statistics"), Services.ReplicatedStorage:FindFirstChild("GameData")
    local _o2305, _o2306, _o2307 = _o2304 and _o2304:FindFirstChild("LatestRoom"), _o2303 and _o2303:FindFirstChild("KnobsFinal"), _o2303 and _o2303:FindFirstChild("Frame") and _o2303.Frame:FindFirstChild("Gold Found")
    return {Knobs = _o2306 and _o2306.Text or "0", Room = _o2305 and _o2305.Value or 0, Gold = _o2307 and _o2307.Text:match("%((.-)%)") or "0"}
  end
  function _o1842.GetGoldPiles()
    local _o2308, _o2309 = Services.Workspace:FindFirstChild("CurrentRooms"), {}
    if not _o2308 then
      return _o2309
    end
    for _o2310, _o2311 in ipairs(_o2308:GetDescendants()) do
      if _o2311.Name == "GoldPile" and _o2311:IsA("Model") then
        local _o2312 = _o1842.GetGoldPrompt(_o2311)
        if _o2312 and _o2312.Enabled and _o1842.IsInOpenedRoom(_o2311) then
          table.insert(_o2309, _o2311)
        end
      end
    end
    return _o2309
  end
  function _o1842.IsDoorPrompt(_o2313)
    if not _o2313:IsA("ProximityPrompt") then
      return false
    end
    local _o2314 = _o2313.Parent
    while _o2314 and _o2314 ~= Services.Workspace do
      if _o2314.Name == "Door" then
        return true
      end
      _o2314 = _o2314.Parent
    end
    return false
  end
  _o1842.HazardConfigs = {Giggle = {EntityNames = {"GiggleCeiling"}, SetCanTouch = false}, Dupe = {EntityNames = {"DoorFake", "FakeDoor"}, SetCanTouch = false}, ["Gloombat Eggs"] = {EntityNames = {"GloomPile"}, SetCanTouch = false}, ["Seek Obstructions"] = {EntityNames = {"Seek_Arm", "ChandelierObstruction", "SeekFloodline"}, SetCanTouch = false, SetCanCollide = false}, Vacuum = {EntityNames = {"SideroomSpace"}, SetCanTouch = false, SetCanCollide = false}, Killbricks = {EntityNames = {"Lava"}, SetCanTouch = false}, ["Seeking Wall"] = {EntityNames = {"ScaryWall"}, SetCanTouch = false, SetCanCollide = false}, Snare = {EntityNames = {"Snare"}, SetCanTouch = false}, Banana = {EntityNames = {"BananaPeel"}, SetCanTouch = false}, Jeff = {EntityNames = {"JeffTheKiller"}, SetCanTouch = false, SetCanCollide = false, KillHumanoid = true}}
  function _o1842.BypassHazard(_o2315, _o2316, _o2317)
    local _o2318 = _o2315
    while _o2318 and _o2318 ~= Services.Workspace and not table.find(_o2316.EntityNames, _o2318.Name) do
      _o2318 = _o2318.Parent
    end
    if not _o2318 or _o2318 == Services.Workspace then
      return
    end
    local _o2319
    if _o2318 == _o2315 then
      _o2319 = _o2315:IsA("BasePart") and {_o2315} or _o2315:GetDescendants()
    elseif _o2315:IsA("BasePart") or _o2315:IsA("Humanoid") then
      _o2319 = {_o2315}
    else
      return
    end
    for _o2320, _o2321 in ipairs(_o2319) do
      local _o2322 = false
      repeat
        if _o2321:IsA("Humanoid") then
          if _o2316.KillHumanoid then
            _o2321.Health = 0
          end
          _o2322 = true
          break
        end
        if not _o2321:IsA("BasePart") then
          _o2322 = true
          break
        end
        if _o2317[_o2321] == nil then
          _o2317[_o2321] = {CanTouch = _o2321.CanTouch, CanCollide = _o2321.CanCollide}
        end
        if _o2316.SetCanTouch ~= nil then
          _o2321.CanTouch = _o2316.SetCanTouch
        end
        if _o2316.SetCanCollide ~= nil then
          _o2321.CanCollide = _o2316.SetCanCollide
        end
        _o2322 = true
      until true
      if not _o2322 then
        break
      end
    end
  end
  function _o1842.BypassHazards(_o2323, _o2324, _o2325)
    for _o2326, _o2327 in pairs(_o2324) do
      local _o2328 = _o2327 and _o1842.HazardConfigs[_o2326]
      if _o2328 then
        _o1842.BypassHazard(_o2323, _o2328, _o2325)
      end
    end
  end
  function _o1842.RestoreBypassRegistry(_o2329)
    for _o2330, _o2331 in pairs(_o2329) do
      if _o2330.Parent then
        _o2330.CanTouch = _o2331.CanTouch
        _o2330.CanCollide = _o2331.CanCollide
      end
    end
  end
  _o1842.AntiSpawnActions = {Alma = function(_o2332, _o2333)
    if _o2332.Name == "Alma" and _o2332.Parent then
      _o2332:Destroy()
    end
  end, Ransom = function(_o2334, _o2335)
        if _o2334.Name == "Ransom" and _o2334.Parent then
          _o2334:Destroy()
        end
      end, ["Closet Trash"] = function(_o2336, _o2337)
            local _o2338 = _o2336.Name
            if (_o2338:sub(1, 6) == "Binder" or _o2338:sub(1, 4) == "Shoe" or _o2338:sub(1, 5) == "Shelf") and _o2336.Parent then
              _o2336:Destroy()
            end
          end, Drones = function(_o2339, _o2340)
                if _o2339.Name ~= "Drones" then
                  return
                end
                local _o2341 = _o2339:FindFirstChild("WalkedInto", true)
                if _o2341 and _o2340[_o2341] == nil then
                  _o2340[_o2341] = _o2341.Parent
                  _o2341.Parent = Services.ReplicatedStorage
                end
              end, Scribbles = function(_o2342, _o2343)
                    if _o2342.Name ~= "Scribbles" then
                      return
                    end
                    local _o2344 = _o2342:FindFirstChild("IfYoureExploitingDeleteThis", true)
                    if _o2344 then
                      _o2344:Destroy()
                    end
                  end}
  function _o1842.ApplyAntiSpawn(_o2345, _o2346, _o2347)
    for _o2348, _o2349 in pairs(_o2346) do
      local _o2350 = _o2349 and _o1842.AntiSpawnActions[_o2348]
      if _o2350 then
        _o2350(_o2345, _o2347)
      end
    end
  end
  function _o1842.GetPickupItems()
    local _o2351, _o2352, _o2353 = {}, Services.Workspace:FindFirstChild("CurrentRooms"), Services.Workspace:FindFirstChild("Drops")
    for _o2354, _o2355 in ipairs(_o2352 and _o2352:GetDescendants() or {}) do
      if _o1842.IsItem(_o2355) then
        local _o2356 = _o2355:FindFirstChildWhichIsA("ProximityPrompt", true)
        if _o2356 and _o2356.Enabled then
          table.insert(_o2351, {Object = _o2355, Prompt = _o2356})
        end
      end
    end
    for _o2357, _o2358 in ipairs(_o2353 and _o2353:GetChildren() or {}) do
      local _o2359 = _o2358:IsA("Model") and _o2358:FindFirstChildWhichIsA("ProximityPrompt", true)
      if _o2359 and _o2359.Enabled then
        table.insert(_o2351, {Object = _o2358, Prompt = _o2359})
      end
    end
    return _o2351
  end
  function _o1842.BringDroppedItems(_o2360)
    local _o2361 = Services.Workspace:FindFirstChild("Drops")
    for _o2362, _o2363 in ipairs(_o2361 and _o2361:GetChildren() or {}) do
      if _o2363:IsA("Model") then
        _o2363:PivotTo(_o2360)
      elseif _o2363:IsA("BasePart") then
        _o2363.CFrame = _o2360
      end
    end
  end
  function _o1842.ShouldPause(_o2364, _o2365, _o2366)
    if _o2364 and _o2366 and _o2366:GetAttribute("Hiding") then
      return true
    end
    if _o2365 then
      local _o2367, _o2368 = _o1842.GetNearestEntity()
      return _o2367 ~= nil and _o2368 <= _o1842.GetEntityDangerDistance(_o2367)
    end
    return false
  end
  function _o1842.RemoveCutscene(_o2369, _o2370)
    if not _o1842.IsCutsceneModule(_o2369) or _o2370[_o2369] then
      return
    end
    _o2370[_o2369] = _o2369.Name
    _o2369.Name = _o2369.Name .. "_Disabled"
  end
  function _o1842.IsCutsceneContainer(_o2371)
    return _o2371 ~= nil and _o2371:IsA("Folder") and _o2371.Name == "Cutscenes"
  end
  function _o1842.GetCutsceneContainers(_o2372)
    local _o2373 = {}
    if not _o2372 then
      return _o2373
    end
    for _o2374, _o2375 in ipairs(_o2372:GetDescendants()) do
      if _o1842.IsCutsceneContainer(_o2375) then
        table.insert(_o2373, _o2375)
      end
    end
    return _o2373
  end
  function _o1842.DisableCutsceneContainer(_o2376, _o2377)
    for _o2378, _o2379 in ipairs(_o2376:GetChildren()) do
      if _o2379:IsA("ModuleScript") and not _o2377[_o2379] then
        _o2377[_o2379] = _o2379.Name
        _o2379.Name = _o2379.Name .. "_Disabled"
      end
    end
  end
  function _o1842.RemoveAtmosphere(_o2380, _o2381)
    if not _o2380:IsA("Atmosphere") then
      return
    end
    if _o2381[_o2380] == nil then
      _o2381[_o2380] = _o2380.Density
    end
    _o2380.Density = 0
  end
  function _o1842.MuteSound(_o2382, _o2383)
    if _o2383[_o2382] == nil then
      _o2383[_o2382] = _o2382.Volume
    end
    _o2382.Volume = 0
  end
  function _o1842.MuteWorldSound(_o2384, _o2385, _o2386, _o2387)
    if not _o2384:IsA("Sound") then
      return
    end
    if _o2386 and _o2384.Name:lower():find("footstep", 1, true) then
      _o1842.MuteSound(_o2384, _o2385)
    elseif _o2387 and _o2384.Name == "Jam" then
      _o1842.MuteSound(_o2384, _o2385)
    end
  end
  function _o1842.MutePromptSound(_o2388, _o2389, _o2390)
    if _o2390 and _o2388:IsA("Sound") then
      _o1842.MuteSound(_o2388, _o2389)
    end
  end
  function _o1842.ApplyPromptReach(_o2391, _o2392, _o2393)
    if not _o2391:IsA("ProximityPrompt") then
      return
    end
    if _o2392[_o2391] == nil then
      _o2392[_o2391] = _o2391.MaxActivationDistance
    end
    _o2391.MaxActivationDistance = _o2392[_o2391] * _o2393
  end
  function _o1842.ReuseItem(_o2394)
    local _o2395 = Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
    local _o2396 = _o2395 and _o2395:FindFirstChild("DropItem")
    if not _o2396 then
      return
    end
    _o2396:FireServer()
    task.delay(0.29999999999999999, function()
      local _o2397 = Services.Workspace:FindFirstChild("Drops")
      local _o2398 = _o2397 and _o2397:FindFirstChild(_o2394)
      local _o2399 = _o2398 and _o2398:FindFirstChildWhichIsA("ProximityPrompt", true)
      if _o2399 then
        fireproximityprompt(_o2399)
      end
    end)
  end
  function _o1842.CreateWaterBridge(_o2400, _o2401)
    if _o2400.Name ~= "Water" or not _o2400:IsA("BasePart") or _o2400.Size.Y > 3 then
      return
    end
    local _o2402 = Instance.new("Part")
    _o2402.Name = "NonomyWaterBypass"
    _o2402.Anchored = true
    _o2402.CanCollide = true
    _o2402.CanTouch = false
    _o2402.CanQuery = false
    _o2402.CastShadow = false
    _o2402.Transparency = 1
    _o2402.Size = Vector3.new(_o2400.Size.X, 0.20000000000000001, _o2400.Size.Z)
    _o2402.CFrame = _o2400.CFrame * CFrame.new(0, _o2400.Size.Y / 2 + 0.10000000000000001, 0)
    _o2402.Parent = _o2400.Parent
    table.insert(_o2401, _o2402)
  end
  function _o1842.LeaveHidingSpot()
    local _o2403 = Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
    local _o2404 = _o2403 and _o2403:FindFirstChild("CamLock")
    if _o2404 then
      _o2404:FireServer()
    end
  end
  return _o1842
end
_o1175["Games/Doors/Loader.lua"] = function(...)
  return function(_o2405)
    local _o2406 = {MainTabGroup = _o2405:TabGroup({Name = "Signature"}), SecondaryTabGroup = _o2405:TabGroup({Name = "Player"}), ThirdTabGroup = _o2405:TabGroup({Name = "Universal"}), FourthTabGroup = _o2405:TabGroup({Name = "Utilities"}), FifthTabGroup = _o2405:TabGroup({Name = "Settings"})}
    local _o2407 = {Bypasses = _o2406.MainTabGroup:Tab({Name = "Bypasses", Image = "rbxassetid://10723396107"}), AutoFarm = _o2406.MainTabGroup:Tab({Name = "Auto Farm", Image = "rbxassetid://10709811110"}), Floors = _o2406.MainTabGroup:Tab({Name = "Floors", Image = "rbxassetid://10723424505"}), Utility = _o2406.SecondaryTabGroup:Tab({Name = "Utility", Image = "rbxassetid://10747383470"}), Player = _o2406.SecondaryTabGroup:Tab({Name = "Player", Image = "rbxassetid://10734886004"}), Visuals = _o2406.SecondaryTabGroup:Tab({Name = "Visuals", Image = "rbxassetid://10723346959"}), Teleport = _o2406.ThirdTabGroup:Tab({Name = "Teleports", Image = "rbxassetid://10734886004"}), Universal = _o2406.ThirdTabGroup:Tab({Name = "Universal", Image = "rbxassetid://138502454118256"}), Preferences = _o2406.ThirdTabGroup:Tab({Name = "Preferences", Image = "rbxassetid://10734910187"}), World = _o2406.ThirdTabGroup:Tab({Name = "World", Image = "rbxassetid://73405652812684"}), Server = _o2406.FourthTabGroup:Tab({Name = "Server", Image = "rbxassetid://10709773755"}), Debug = _o2406.FourthTabGroup:Tab({Name = "Debug", Image = "rbxassetid://10747383470"}), Customize = _o2406.FifthTabGroup:Tab({Name = "Customize", Image = "rbxassetid://73800093343263"}), Settings = _o2406.FifthTabGroup:Tab({Name = "Settings", Image = "rbxassetid://10734950309"})}
    local _o2408 = {["Character Enhancements"] = _o2407.Bypasses:Section({Side = "Right"}), ["Character Spoofs"] = _o2407.Bypasses:Section({Side = "Right"}), ["Environment Enhancements"] = _o2407.Bypasses:Section({Side = "Right"}), ["Entity Bypasses"] = _o2407.Bypasses:Section({Side = "Left"}), ["Auto Farm Knobs"] = _o2407.AutoFarm:Section({Side = "Left"}), ["Auto Farm Doors"] = _o2407.AutoFarm:Section({Side = "Right"}), ["The Hotel"] = _o2407.Floors:Section({Side = "Left"}), ["The Mines"] = _o2407.Floors:Section({Side = "Right"}), ["The Backdoor"] = _o2407.Floors:Section({Side = "Left"}), ["The Rooms"] = _o2407.Floors:Section({Side = "Right"}), ["The Outdoors"] = _o2407.Floors:Section({Side = "Left"}), ["The Stairwell"] = _o2407.Floors:Section({Side = "Right"}), ["The Archives"] = _o2407.Floors:Section({Side = "Left"}), ["Interactions"] = _o2407.Utility:Section({Side = "Left"}), ["Item Handling"] = _o2407.Utility:Section({Side = "Left"}), ["Game Guidance"] = _o2407.Utility:Section({Side = "Right"}), ["Hiding Spots"] = _o2407.Utility:Section({Side = "Right"}), ["Player Actions"] = _o2407.Utility:Section({Side = "Right"}), ["Client Movement"] = _o2407.Player:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Client Movement"}}), ["Combat Movement"] = _o2407.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Combat Movement"}}), ["Aerial Movement"] = _o2407.Player:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Aerial Movement"}}), ["Perception Options"] = _o2407.Visuals:Section({Side = "Left"}), ["Camera Effects"] = _o2407.Visuals:Section({Side = "Right"}), ["Core Visuals"] = _o2407.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Core Visuals"}}), ["Performance Mode"] = _o2407.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Performance Mode"}}), ["Extrasensory Perception"] = _o2407.Visuals:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Extrasensory Perception"}}), ["Camera Modifications"] = _o2407.Visuals:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Camera Modifications"}}), ["Teleports"] = _o2407.Teleport:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Teleports"}}), ["Waypoints"] = _o2407.Teleport:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Waypoints"}}), ["Player Flinging"] = _o2407.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Flinging"}}), ["Player Attaching"] = _o2407.Universal:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Player Attaching"}}), ["Crosshairs"] = _o2407.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Crosshairs"}}), ["Keybind List"] = _o2407.Universal:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Keybind List"}}), ["Field Circle Preferences"] = _o2407.Preferences:Section({Side = "Left"}), ["Crosshair Preferences"] = _o2407.Preferences:Section({Side = "Left"}), ["Perception Preferences"] = _o2407.Preferences:Section({Side = "Right"}), ["Target Line Preferences"] = _o2407.Preferences:Section({Side = "Right"}), ["Auto Saving"] = _o2407.Preferences:Section({Side = "Right"}), ["Character Protection"] = _o2407.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Character Protection"}}), ["Click Modifications"] = _o2407.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Click Modifications"}}), ["Touch Modifications"] = _o2407.World:Section({Side = "Left", Replication = {GameDirectory = "Universal", SectionName = "Touch Modifications"}}), ["Prompt Modifications"] = _o2407.World:Section({Side = "Right", Replication = {GameDirectory = "Universal", SectionName = "Prompt Modifications"}}), ["Session"] = _o2407.Server:Section({Side = "Left"}), ["Server Information"] = _o2407.Server:Section({Side = "Left"}), ["Player Information"] = _o2407.Server:Section({Side = "Left"}), ["Staff Watch"] = _o2407.Server:Section({Side = "Right"}), ["Server Logs"] = _o2407.Server:Section({Side = "Right"}), ["Chat Spammer"] = _o2407.Server:Section({Side = "Right"}), ["Developer Mode"] = _o2407.Debug:Section({Side = "Left"}), ["Bug Reports"] = _o2407.Debug:Section({Side = "Right"}), ["Log Reports"] = _o2407.Debug:Section({Side = "Right"}), ["Visual Startup"] = _o2407.Customize:Section({Side = "Right"}), ["Startup Settings"] = _o2407.Settings:Section({Side = "Right"})}
    return {TabGroups = _o2406, AvailableTabs = _o2407, Sections = _o2408}
  end
end
_o1175["Games/Doors/Pre.lua"] = function(...)
  getgenv().DoorsLibrary = require("Games/Doors/Library/DoorsLibrary.lua")
  local function _o2409(_o2410, _o2411)
    local _o2412 = _o2410 and _o2410[_o2411]
    return _o2412 ~= nil and _o2412.State == true
  end
  local function _o2413(_o2414)
    Utility:KillMaidInstance("SpeedBypassRender")
    Utility:KillMaidInstance("SpeedBypassCrouch")
    local _o2415, _o2416, _o2417 = _o2414:WaitForChild("HumanoidRootPart", 10), _o2414:WaitForChild("Collision", 10), _o2414:WaitForChild("CollisionPart", 10)
    if not _o2415 or not _o2416 or not _o2417 then
      return
    end
    local _o2418 = _o2416:Clone()
    _o2418.Name = "CollisionClone"
    _o2418.Massless = true
    _o2418.Parent = _o2414
    local _o2419 = _o2417:Clone()
    _o2419.Name = "CollisionPartClone"
    _o2419.CanCollide = false
    _o2419.Massless = true
    _o2419.Parent = _o2414
    local _o2420 = _o2414:FindFirstChild("LowerTorso")
    local _o2421 = _o2420 and _o2420:FindFirstChild("Root")
    local _o2422, _o2423 = _o2421 and _o2421.C1, _o2419:FindFirstChild("CollisionCrouch")
    if _o2423 then
      _o2423:Destroy()
    end
    Maid.SpeedBypassRender = Services.RunService.RenderStepped:Connect(function()
      if not _o2414.Parent or not _o2415.Parent then
        return
      end
      local _o2424 = getgenv().NonomyLibrary
      local _o2425 = _o2424 and _o2424:ReturnFeatures()
      local _o2426, _o2427 = _o2409(_o2425, "VelocityManipulation"), _o2417.CollisionGroup == "PlayerCrouching"
      for _o2428, _o2429 in ipairs(_o2414:GetChildren()) do
        if _o2429:IsA("BasePart") then
          _o2429.CanCollide = false
        end
      end
      local _o2430, _o2431 = _o2416:FindFirstChild("CollisionCrouch"), _o2418:FindFirstChild("CollisionCrouch")
      if _o2430 then
        _o2430.CanCollide = false
      end
      if _o2431 then
        _o2418.CanCollide = not (_o2426 or _o2427)
        _o2431.CanCollide = not (_o2426 or not _o2427)
      else
        _o2415.CanCollide = not _o2426
      end
      local _o2432, _o2433 = DoorsLibrary.IsLegacyFloor(DoorsLibrary.GetFloor()), Maid.PositionSpoofState
      local _o2434 = _o2433 ~= nil and _o2433.Active == true
      local _o2435, _o2436 = DoorsLibrary.GetCollisionOffsets(_o2434 and not _o2432, _o2427, _o2433 and _o2433.Direction, _o2433 and _o2433.Magnitude), _o2415.Position
      local _o2437 = _o2436 + Vector3.new(0, _o2435.Collision, 0)
      if _o2432 then
        local _o2438 = _o2434 and 200 or 0
        _o2416.Position = _o2436 + Vector3.new(0, _o2438, 0)
        _o2417.Position = _o2437
      else
        _o2416.Position = _o2437
        _o2417.Position = _o2437
      end
      _o2418.Position = _o2436 + Vector3.new(0, _o2435.Clone, 0)
      _o2418.CollisionGroup = _o2416.CollisionGroup
      if _o2421 and _o2422 then
        _o2421.C1 = _o2422 * CFrame.new(0, _o2435.Root, 0)
      end
      if _o2430 and _o2431 then
        _o2430.Position = _o2436 + Vector3.new(0, _o2435.Crouch, 0)
        _o2431.Position = _o2436 + Vector3.new(0, _o2435.CloneCrouch, 0)
        _o2431.CollisionGroup = _o2430.CollisionGroup
      end
    end)
    Maid.SpeedBypassCrouch = task.spawn(function()
      while _o2414.Parent do
        local _o2439 = Services.ReplicatedStorage:FindFirstChild("RemotesFolder")
        local _o2440 = _o2439 and _o2439:FindFirstChild("Crouch")
        if _o2440 then
          local _o2441 = getgenv().NonomyLibrary
          local _o2442, _o2443 = _o2441 and _o2441:ReturnFeatures(), _o2417.CollisionGroup == "PlayerCrouching"
          if _o2409(_o2442, "CrouchSpoof") or Maid.PositionSpoofState ~= nil and Maid.PositionSpoofState.Active == true then
            _o2443 = true
          end
          _o2440:FireServer(_o2443, true)
        end
        task.wait(0.10000000000000001)
      end
    end)
  end
  local _o2444 = Utility:GetPlayer()
  if _o2444 then
    if _o2444.Character then
      task.spawn(_o2413, _o2444.Character)
    end
    Utility:KillMaidInstance("SpeedBypassCharacterAdded")
    Maid.SpeedBypassCharacterAdded = _o2444.CharacterAdded:Connect(function(_o2445)
      task.spawn(_o2413, _o2445)
    end)
  end
end
if type(_o1173) == "function" then
  _o1173(_o1175, _o1174, _o1176, _o1177)
end
return true
