--[[
    Fіlе Dеоbfuѕcаtеԁ Uѕіng LeaκD
    https://leakd.fr
]]

local tweenService = game:GetService("TweenService")
local players = game:GetService("Players")
local coreGui = game:GetService("CoreGui")
local lighting = game:GetService("Lighting")
local httpService = game:GetService("HttpService")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local workspaceService = game:GetService("Workspace")
local teleportService = game:GetService("TeleportService")
local virtualInputManager = game:GetService("VirtualInputManager")

local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/Library.lua"))()

loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/addons/ThemeManager.lua"))()
loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/addons/SaveManager.lua"))()

local toggles = library.Toggles
local options = library.Options
local currentCamera = workspaceService.CurrentCamera
local localPlayer = players.LocalPlayer
local v9 = game

local function getHumanoidRootPart(character)
  return character and character:FindFirstChild("HumanoidRootPart")
end

local textChatService = v9:GetService("TextChatService")

local function getCurrentMatchId(localPlayer2)
  return localPlayer2:GetAttribute("CurrentMatchId")
    or localPlayer2:GetAttribute("SpectatingMatchId")
end

local function getHead(instance6)
  return instance6 and instance6:FindFirstChild("Head")
end

local function getMatchTeamId(localPlayer3)
  return localPlayer3:GetAttribute("MatchTeamId")
end

local function getCharacter(p3)
  return p3.Character
end

local function getHumanoid(character2)
  return character2 and character2:FindFirstChildWhichIsA("Humanoid")
end

local function f9(p4)
  local character3 = getCharacter(p4)

  if not character3 then
    return false
  end

  local humanoid = getHumanoid(character3)
  return humanoid and humanoid.Health > 0 and not character3:GetAttribute("IsRagdolled")
end

local function f10(p5)
  if p5 == localPlayer then
    return false
  end

  local currentMatchId = getCurrentMatchId(localPlayer)

  if currentMatchId and getCurrentMatchId(p5) == currentMatchId then
    local matchTeamId = getMatchTeamId(localPlayer)
    local matchTeamId2 = getMatchTeamId(p5)

    if matchTeamId and matchTeamId2 then
      return matchTeamId ~= matchTeamId2
    end
  end

  return false
end

local function f11(fov, part, teamCheck, visibility)
  local getMouseLocation = userInputService:GetMouseLocation()
  local huge = math.huge
  local position = currentCamera.CFrame.Position
  local v10

  for _, value in ipairs(players:GetPlayers()) do
    if value ~= localPlayer then
      if not (teamCheck and not f10(value)) then
        local character4 = getCharacter(value)

        if not (not character4 or not f9(value)) then
          local findFirstChild = character4:FindFirstChild(part) or getHead(character4)
            or getHumanoidRootPart(character4)

          if findFirstChild then
            local screenPoint, onScreen = currentCamera:WorldToViewportPoint(findFirstChild.Position)

            if onScreen then
              local magnitude = Vector2.new(
                screenPoint.X - getMouseLocation.X, screenPoint.Y - getMouseLocation.Y
              ).Magnitude

              if not (magnitude > fov) then
                local flag3 = false

                if visibility then
                  local raycastParams = RaycastParams.new()
                  raycastParams.FilterType = Enum.RaycastFilterType.Exclude
                  raycastParams.FilterDescendantsInstances = { localPlayer.Character }

                  local raycast = workspaceService:Raycast(
                    position, findFirstChild.Position - position, raycastParams
                  )

                  if raycast and raycast.Instance:IsDescendantOf(character4) then
                    flag3 = true
                  end
                else
                  flag3 = true
                end

                if flag3 then
                  if magnitude < huge then
                    huge = magnitude
                    v10 = { Part = findFirstChild, Player = value }
                  end
                end
              end
            end
          end
        end
      end
    end
  end

  return v10
end

local function f12(part2, p6)
  if not part2 then
    return nil
  end

  local humanoidRootPart = part2.Parent and part2.Parent:FindFirstChild("HumanoidRootPart")

  if humanoidRootPart then
    local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
    local magnitude2 = (currentCamera.CFrame.Position - part2.Position).Magnitude
    return part2.Position + assemblyLinearVelocity * (magnitude2 / (p6 or 300))
  end

  return part2.Position
end

-- https://leakd.fr
local window = library:CreateWindow({
  Title = "Taiju-AI v2.1 | DUELS",
  Footer = "Kashimo Project",
  Icon = 95816097006870,
  NotifySide = "Right",
  ShowCustomCursor = true,
})

local addTab = window:AddTab("Aimbot", "crosshair")
local addTab2 = window:AddTab("Visuals", "sun")
local addTab3 = window:AddTab("ESP", "eye")
local addTab4 = window:AddTab("Player", "user")
local addTab5 = window:AddTab("Misc", "wrench")
local legitAimbot = addTab:AddLeftGroupbox("Legit Aimbot")

local v11 = {
  Enabled = false,
  FOV = 100,
  Smooth = 1,
  Part = "Head",
  TeamCheck = true,
  Visibility = false,
  Prediction = true,
}

legitAimbot:AddToggle("AimbotEnabled", { Text = "Enabled", Default = false })

legitAimbot:AddSlider("AimbotFOV", {
  Text = "FOV",
  Min = 0,
  Max = 500,
  Default = 100,
  Rounding = 1,
  Suffix = "px",
})

legitAimbot:AddSlider("AimbotSmooth", {
  Text = "Smoothness",
  Min = 1,
  Max = 100,
  Default = 1,
  Rounding = 1,
  Suffix = "%",
})

legitAimbot:AddDropdown("AimbotPart", {
  Text = "Target Part",
  Values = { "Head", "UpperTorso", "HumanoidRootPart" },
  Default = "Head",
})

legitAimbot:AddToggle("AimbotTeamCheck", { Text = "Team Check", Default = true })
legitAimbot:AddToggle("AimbotVisibility", { Text = "Visibility Check", Default = false })
legitAimbot:AddToggle("AimbotPrediction", { Text = "Prediction", Default = true })

toggles.AimbotEnabled:OnChanged(function() v11.Enabled = toggles.AimbotEnabled.Value end)

options.AimbotFOV:OnChanged(function() v11.FOV = options.AimbotFOV.Value end)
options.AimbotSmooth:OnChanged(function() v11.Smooth = options.AimbotSmooth.Value end)
options.AimbotPart:OnChanged(function() v11.Part = options.AimbotPart.Value end)

toggles.AimbotTeamCheck:OnChanged(function() v11.TeamCheck = toggles.AimbotTeamCheck.Value end)
toggles.AimbotVisibility:OnChanged(function() v11.Visibility = toggles.AimbotVisibility.Value end)
toggles.AimbotPrediction:OnChanged(function() v11.Prediction = toggles.AimbotPrediction.Value end)

local connect = runService.RenderStepped:Connect(function(delta)
  if v11.Enabled then
    local v12 = f11(v11.FOV, v11.Part, v11.TeamCheck, v11.Visibility)

    if v12 and v12.Part then
      local position2 = v12.Part.Position

      if v11.Prediction then
        position2 = f12(v12.Part, 300)
      end

      currentCamera.CFrame = currentCamera.CFrame:Lerp(CFrame.lookAt(
        currentCamera.CFrame.Position, position2
      ), v11.Smooth / 100)
    end
  end
end)

local playerESP = addTab3:AddLeftGroupbox("Player ESP")

local v13 = {
  Enabled = false,
  Boxes = false,
  Names = false,
  Distance = false,
  HealthBar = false,
  Tracers = false,
  TeamCheck = true,
}

local map = {}

playerESP:AddToggle("ESPEnabled", { Text = "Player ESP", Default = false })
playerESP:AddToggle("ESPBoxes", { Text = "Boxes", Default = false })
playerESP:AddToggle("ESPNames", { Text = "Names", Default = false })
playerESP:AddToggle("ESPDistance", { Text = "Distance", Default = false })
playerESP:AddToggle("ESPHealthBar", { Text = "Health Bar", Default = false })
playerESP:AddToggle("ESPTracers", { Text = "Tracers", Default = false })
playerESP:AddToggle("ESPTeamCheck", { Text = "Team Check", Default = true })

toggles.ESPEnabled:OnChanged(function() v13.Enabled = toggles.ESPEnabled.Value end)
toggles.ESPBoxes:OnChanged(function() v13.Boxes = toggles.ESPBoxes.Value end)
toggles.ESPNames:OnChanged(function() v13.Names = toggles.ESPNames.Value end)
toggles.ESPDistance:OnChanged(function() v13.Distance = toggles.ESPDistance.Value end)
toggles.ESPHealthBar:OnChanged(function() v13.HealthBar = toggles.ESPHealthBar.Value end)
toggles.ESPTracers:OnChanged(function() v13.Tracers = toggles.ESPTracers.Value end)
toggles.ESPTeamCheck:OnChanged(function() v13.TeamCheck = toggles.ESPTeamCheck.Value end)

local function f13(key)
  if map[key] then
    return
  end

  local v14 = {}
  v14.Box = Drawing.new("Square")
  v14.Box.Visible = false
  v14.Box.Thickness = 2
  v14.Name = Drawing.new("Text")
  v14.Name.Visible = false
  v14.Name.Size = 14
  v14.Name.Center = true
  v14.Name.Outline = true
  v14.Name.Color = Color3.fromRGB(255, 255, 255)
  v14.Distance = Drawing.new("Text")
  v14.Distance.Visible = false
  v14.Distance.Size = 12
  v14.Distance.Center = true
  v14.Distance.Color = Color3.fromRGB(255, 255, 255)
  v14.HealthBar = Drawing.new("Square")
  v14.HealthBar.Visible = false
  v14.HealthBar.Thickness = 1
  v14.Tracer = Drawing.new("Line")
  v14.Tracer.Visible = false
  v14.Tracer.Thickness = 1

  map[key] = v14
end

for _, value2 in ipairs(players:GetPlayers()) do
  f13(value2)
end

players.PlayerAdded:Connect(f13)

players.PlayerRemoving:Connect(function(player)
  if map[player] then
    for _, value3 in pairs(map[player]) do
      value3:Remove()
    end

    map[player] = nil
  end
end)

local connect2 = runService.RenderStepped:Connect(function()
  for key2, value4 in pairs(map) do
    if not v13.Enabled then
      for _, value5 in pairs(value4) do
        value5.Visible = false
      end
    elseif key2 == localPlayer or v13.TeamCheck and not f10(key2) then
      for _, value6 in pairs(value4) do
        value6.Visible = false
      end
    else
      local character5 = getCharacter(key2)

      if not character5 or not f9(key2) then
        for _, value7 in pairs(value4) do
          value7.Visible = false
        end
      else
        local humanoidRootPart2 = getHumanoidRootPart(character5)
        local v15 = not humanoidRootPart2
        local head = getHead(character5)

        if v15 or not head then
          for _, value8 in pairs(value4) do
            value8.Visible = false
          end
        else
          local screenPoint2, onScreen2 = currentCamera:WorldToViewportPoint(humanoidRootPart2.Position)

          local screenPoint3, onScreen3 = currentCamera:WorldToViewportPoint(head.Position + Vector3.new(
            0, 0.5, 0
          ))

          if not onScreen2 then
            for _, value9 in pairs(value4) do
              value9.Visible = false
            end
          else
            if v13.Boxes then
              local v16 = math.abs(screenPoint3.Y - screenPoint2.Y) * 1.5
              local v17 = v16 * 0.65

              value4.Box.Visible = true
              value4.Box.Size = Vector2.new(v17, v16)
              value4.Box.Position = Vector2.new(screenPoint2.X - v17 / 2, screenPoint3.Y)

              value4.Box.Color = f10(key2) and Color3.fromRGB(255, 0, 0)
                or Color3.fromRGB(0, 255, 0)
            else
              value4.Box.Visible = false
            end

            if v13.Names then
              value4.Name.Visible = true
              value4.Name.Text = key2.DisplayName
              value4.Name.Position = Vector2.new(screenPoint2.X, screenPoint3.Y - 15)
            else
              value4.Name.Visible = false
            end

            if v13.Distance then
              value4.Distance.Visible = true

              local magnitude3 = (currentCamera.CFrame.Position
                - humanoidRootPart2.Position).Magnitude

              value4.Distance.Text = string.format("%.0f", magnitude3)
              value4.Distance.Position = Vector2.new(screenPoint2.X, screenPoint2.Y + 10)
            else
              value4.Distance.Visible = false
            end

            if v13.HealthBar then
              local humanoid2 = getHumanoid(character5)

              if humanoid2 then
                local v18 = humanoid2.Health / humanoid2.MaxHealth
                local v19 = math.abs(screenPoint3.Y - screenPoint2.Y) * 1.5

                value4.HealthBar.Visible = true
                value4.HealthBar.Size = Vector2.new(2, v19 * v18)

                value4.HealthBar.Position = Vector2.new(
                  screenPoint2.X - v19 * 0.65 / 2 - 5, screenPoint3.Y + v19 * (1 - v18)
                )

                value4.HealthBar.Color = v18 > 0.5 and Color3.fromRGB(0, 255, 0)
                  or v18 > 0.25 and Color3.fromRGB(255, 255, 0) or Color3.fromRGB(255, 0, 0)
              else
                value4.HealthBar.Visible = false
              end
            else
              value4.HealthBar.Visible = false
            end

            if v13.Tracers then
              value4.Tracer.Visible = true

              value4.Tracer.From = Vector2.new(
                currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y
              )

              value4.Tracer.To = Vector2.new(screenPoint2.X, screenPoint2.Y)

              value4.Tracer.Color = f10(key2) and Color3.fromRGB(255, 0, 0)
                or Color3.fromRGB(0, 255, 0)
            else
              value4.Tracer.Visible = false
            end
          end
        end
      end
    end
  end
end)

local visuals = addTab2:AddLeftGroupbox("Visuals")

local v20 = {
  Enabled = false,
  Speed = 10,
  Pos = Vector3.new(),
  Move = Vector3.new(),
  Rot = Vector2.new(),
}

local v21 = false
local fieldOfView = 80
local v22 = false
local v23 = 10

visuals:AddToggle("FreecamEnabled", { Text = "Freecam", Default = false })

visuals:AddSlider("FreecamSpeed", {
  Text = "Freecam Speed",
  Min = 1,
  Max = 100,
  Default = 10,
  Rounding = 1,
})

visuals:AddToggle("ThirdPerson", { Text = "Third Person", Default = false })
visuals:AddToggle("FOVEnabled", { Text = "FOV Changer", Default = false })

visuals:AddSlider("FOVValue", {
  Text = "FOV",
  Min = 30,
  Max = 120,
  Default = 80,
  Rounding = 1,
})

visuals:AddToggle("FullBright", { Text = "Full Bright", Default = false })
visuals:AddToggle("SpinbotEnabled", { Text = "Spinbot", Default = false })

visuals:AddSlider("SpinSpeed", {
  Text = "Spin Speed",
  Min = 1,
  Max = 50,
  Default = 10,
  Rounding = 1,
})

toggles.FreecamEnabled:OnChanged(function(enabled)
  v20.Enabled = enabled

  if enabled then
    v20.Pos = currentCamera.CFrame.Position
    v20.Move = Vector3.new()
    v20.Rot = Vector2.new()
  end
end)

options.FreecamSpeed:OnChanged(function(speed) v20.Speed = speed end)

toggles.ThirdPerson:OnChanged(function(p7)
  localPlayer.CameraMinZoomDistance = p7 and 10 or 0.5
  localPlayer.CameraMaxZoomDistance = p7 and 10 or 128
end)

toggles.FOVEnabled:OnChanged(function(p8)
  v21 = p8

  if not p8 then
    currentCamera.FieldOfView = 70
  end
end)

options.FOVValue:OnChanged(function(fieldOfView2) fieldOfView = fieldOfView2 end)

toggles.FullBright:OnChanged(function(p9)
  if p9 then
    lighting.Ambient = Color3.fromRGB(255, 255, 255)
    lighting.Brightness = 2
    lighting.ClockTime = 12
    lighting.FogEnd = 100000
    lighting.GlobalShadows = false
  else
    lighting.Ambient = Color3.fromRGB(0, 0, 0)
    lighting.Brightness = 1
    lighting.GlobalShadows = true
  end
end)

toggles.SpinbotEnabled:OnChanged(function(p10) v22 = p10 end)

options.SpinSpeed:OnChanged(function(p11) v23 = p11 end)

local connect3 = runService.RenderStepped:Connect(function(delta2)
  if v21 then
    currentCamera.FieldOfView = fieldOfView
  end

  if v20.Enabled then
    local speed2 = v20.Speed
    local cframe = currentCamera.CFrame
    v20.Pos = v20.Pos + cframe:VectorToWorldSpace(v20.Move * (speed2 * delta2))
    local v24 = v20.Rot * 0.1

    currentCamera.CFrame = CFrame.new(v20.Pos) * CFrame.Angles(0, -v24.X, 0)
      * CFrame.Angles(-v24.Y, 0, 0)

    currentCamera.Focus = CFrame.new(v20.Pos)
  end

  if v22 and localPlayer.Character then
    local humanoidRootPart3 = getHumanoidRootPart(localPlayer.Character)

    if humanoidRootPart3 then
      humanoidRootPart3.CFrame = humanoidRootPart3.CFrame
        * CFrame.Angles(0, math.rad(v23 * delta2 * 60), 0)
    end
  end
end)

userInputService.InputBegan:Connect(function(input, p12)
  if p12 then
    return
  end

  if input.UserInputType == Enum.UserInputType.Keyboard then
    local v25 = {
      W = Vector3.new(0, 0, -1),
      S = Vector3.new(0, 0, 1),
      A = Vector3.new(-1, 0, 0),
      D = Vector3.new(1, 0, 0),
      Q = Vector3.new(0, -1, 0),
      E = Vector3.new(0, 1, 0),
    }

    if v25[input.KeyCode.Name] then
      v20.Move = v20.Move + v25[input.KeyCode.Name]
    end
  elseif input.UserInputType == Enum.UserInputType.MouseMovement then
    v20.Rot = v20.Rot + Vector2.new(input.Delta.X, input.Delta.Y)
  end
end)

userInputService.InputEnded:Connect(function(input2)
  if input2.UserInputType == Enum.UserInputType.Keyboard then
    local v26 = {
      W = Vector3.new(0, 0, -1),
      S = Vector3.new(0, 0, 1),
      A = Vector3.new(-1, 0, 0),
      D = Vector3.new(1, 0, 0),
      Q = Vector3.new(0, -1, 0),
      E = Vector3.new(0, 1, 0),
    }

    if v26[input2.KeyCode.Name] then
      v20.Move = v20.Move - v26[input2.KeyCode.Name]
    end
  end
end)

local movement = addTab4:AddLeftGroupbox("Movement")
local v27 = addTab4:AddRightGroupbox("Settings")
local v28 = { Enabled = false, Value = 16 }
local v29 = { Enabled = false, Speed = 50 }
local v30 = false
local v31 = false
local v32 = false
local v33 = 0.25

movement:AddToggle("SpeedHack", { Text = "Speed Hack", Default = false })

movement:AddSlider("SpeedValue", {
  Text = "Walk Speed",
  Min = 16,
  Max = 200,
  Default = 16,
  Rounding = 1,
})

movement:AddToggle("Fly", { Text = "Fly", Default = false })

movement:AddSlider("FlySpeed", {
  Text = "Fly Speed",
  Min = 1,
  Max = 500,
  Default = 50,
  Rounding = 1,
})

movement:AddToggle("NoClip", { Text = "NoClip", Default = false })
movement:AddToggle("InfJump", { Text = "Infinite Jump", Default = false })

v27:AddToggle("AntiRagdoll", { Text = "Anti Ragdoll", Default = false })
v27:AddToggle("AntiStun", { Text = "Anti Stun", Default = false })
v27:AddToggle("ScopeSensEnabled", { Text = "Custom Scope Sensitivity", Default = false })

v27:AddSlider("ScopeSensValue", {
  Text = "Sensitivity",
  Min = 0.1,
  Max = 2,
  Default = 0.25,
  Rounding = 2,
})

toggles.SpeedHack:OnChanged(function(enabled2) v28.Enabled = enabled2 end)
options.SpeedValue:OnChanged(function(value10) v28.Value = value10 end)
toggles.Fly:OnChanged(function(enabled3) v29.Enabled = enabled3 end)
options.FlySpeed:OnChanged(function(speed3) v29.Speed = speed3 end)

toggles.NoClip:OnChanged(function(p13) end)
toggles.InfJump:OnChanged(function(p14) end)
toggles.AntiRagdoll:OnChanged(function(p15) v30 = p15 end)
toggles.AntiStun:OnChanged(function(p16) v31 = p16 end)
toggles.ScopeSensEnabled:OnChanged(function(p17) v32 = p17 end)

options.ScopeSensValue:OnChanged(function(p18) v33 = p18 end)
local bodyGyro
local bodyVelocity

local function f14()
  if bodyGyro then
    bodyGyro:Destroy()
    bodyGyro = nil
  end

  if bodyVelocity then
    bodyVelocity:Destroy()
    bodyVelocity = nil
  end
end

local connect4 = runService.RenderStepped:Connect(function()
  local character6 = localPlayer.Character

  if not character6 then
    return
  end

  local parent = getHumanoidRootPart(character6)
  local humanoid3 = getHumanoid(character6)

  if v28.Enabled and humanoid3 then
    humanoid3.WalkSpeed = v28.Value
  end

  if v29.Enabled and parent then
    if not bodyGyro then
      bodyGyro = Instance.new("BodyGyro")
      bodyGyro.P = 90000
      bodyGyro.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
      bodyGyro.CFrame = parent.CFrame
      bodyGyro.Parent = parent

      bodyVelocity = Instance.new("BodyVelocity")
      bodyVelocity.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
      bodyVelocity.Velocity = Vector3.new()
      bodyVelocity.Parent = parent
    end

    bodyGyro.CFrame = currentCamera.CFrame
    local vector = Vector3.new()

    if userInputService:IsKeyDown(Enum.KeyCode.W) then
      vector = vector + currentCamera.CFrame.LookVector
    end

    if userInputService:IsKeyDown(Enum.KeyCode.S) then
      vector = vector - currentCamera.CFrame.LookVector
    end

    if userInputService:IsKeyDown(Enum.KeyCode.A) then
      vector = vector - currentCamera.CFrame.RightVector
    end

    if userInputService:IsKeyDown(Enum.KeyCode.D) then
      vector = vector + currentCamera.CFrame.RightVector
    end

    if userInputService:IsKeyDown(Enum.KeyCode.Space) then
      vector = vector + Vector3.new(0, 1, 0)
    end

    if userInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
      vector = vector + Vector3.new(0, -1, 0)
    end

    if vector.Magnitude > 0 then
      vector = vector.Unit
    end

    bodyVelocity.Velocity = vector * v29.Speed
  else
    f14()
  end

  if v30 then
    character6:SetAttribute("IsRagdolled", nil)
  end

  if v31 then
    character6:SetAttribute("IsStunned", nil)
  end

  if v32 and character6 then
    character6:SetAttribute("ScopedSensitivity_KeyboardAndMouse", v33)
    character6:SetAttribute("ScopedSensitivity_Gamepad", v33)
    character6:SetAttribute("ScopedSensitivity_Touch", v33)
  end
end)

local connect5

toggles.NoClip:OnChanged(function(p19)
  if p19 then
    connect5 = runService.Stepped:Connect(function()
      if localPlayer.Character then
        for _, value11 in ipairs(localPlayer.Character:GetDescendants()) do
          if value11:IsA("BasePart") then
            value11.CanCollide = false
          end
        end
      end
    end)
  else
    if connect5 then
      connect5:Disconnect()
    end

    if localPlayer.Character then
      for _, value12 in ipairs(localPlayer.Character:GetDescendants()) do
        if value12:IsA("BasePart") then
          value12.CanCollide = true
        end
      end
    end
  end
end)

local connect6

toggles.InfJump:OnChanged(function(p20)
  if p20 then
    connect6 = userInputService.JumpRequest:Connect(function()
      local humanoid4 = getHumanoid(localPlayer.Character)

      if humanoid4 then
        humanoid4:ChangeState(Enum.HumanoidStateType.Jumping)
      end
    end)
  elseif connect6 then
    connect6:Disconnect()
  end
end)

addTab5:AddButton("Teleport to Cursor", function()
  local character7 = localPlayer.Character

  if character7 and getHumanoidRootPart(character7) then
    getHumanoidRootPart(character7).CFrame = CFrame.new(currentCamera.CFrame.Position
      + currentCamera.CFrame.LookVector * 5)
  end
end)

addTab5:AddButton("Server Hop", function()
  local list = {}

  local ok4, result4 = pcall(function()
    return httpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"
      .. game.PlaceId .. "/servers/Public?limit=100"))
  end)

  if ok4 and result4 and result4.data then
    for _, value13 in ipairs(result4.data) do
      if value13.id ~= game.JobId then
        table.insert(list, value13.id)
      end
    end

    if #list > 0 then
      teleportService:TeleportToPlaceInstance(
        game.PlaceId, list[math.random(#list)], localPlayer
      )
    end
  end
end)

local connect7
addTab5:AddToggle("AntiAFK", { Text = "Anti AFK", Default = false })

toggles.AntiAFK:OnChanged(function(p21)
  if p21 then
    connect7 = runService.RenderStepped:Connect(function()
      if not toggles.AntiAFK.Value then
        connect7:Disconnect()
        return
      end

      virtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
      task.wait(0.01)
      virtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    end)
  elseif connect7 then
    connect7:Disconnect()
  end
end)

addTab5:AddInput("ChatMessage", {
  Text = "Spoof Chat",
  Placeholder = "Message",
  Finished = true,
})

options.ChatMessage:OnChanged(function()
  local value14 = options.ChatMessage.Value

  if value14 ~= "" then
    local rbxGeneral = textChatService:FindFirstChild("TextChannels"):FindFirstChild("RBXGeneral")

    if rbxGeneral then
      rbxGeneral:DisplaySystemMessage(value14)
    end
  end
end)

library:OnUnload(function()
  if connect then
    connect:Disconnect()
  end

  if connect2 then
    connect2:Disconnect()
  end

  if connect3 then
    connect3:Disconnect()
  end

  if connect4 then
    connect4:Disconnect()
  end

  if connect5 then
    connect5:Disconnect()
  end

  if connect6 then
    connect6:Disconnect()
  end

  if connect7 then
    connect7:Disconnect()
  end

  for _, value15 in pairs(map) do
    for _, value16 in pairs(value15) do
      value16:Remove()
    end
  end

  table.clear(map)
  f14()
  currentCamera.FieldOfView = 70

  localPlayer.CameraMinZoomDistance = 0.5
  localPlayer.CameraMaxZoomDistance = 128

  lighting.Ambient = Color3.fromRGB(0, 0, 0)
  lighting.Brightness = 1
  lighting.GlobalShadows = true
end)

library:Notify({ Title = "Taiju-AI", Description = "Key verified! Script loaded.", Time = 3 })

-- https://leakd.fr
