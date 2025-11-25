-- filename: 
-- version: lua51
-- line: [0, 0] id: 0
local r0_0 = Instance.new("ScreenGui")
local r1_0 = Instance.new("TextLabel")
r0_0.Name = "AnimatedTextGui"
r0_0.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
r0_0.ResetOnSpawn = false
r1_0.Name = "AnimatedText"
r1_0.Parent = r0_0
r1_0.AnchorPoint = Vector2.new(0.5, 0.5)
r1_0.Position = UDim2.new(0.5, 0, 0.5, 0)
r1_0.Size = UDim2.new(0.11, 0, 0.8, 0)
r1_0.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
r1_0.BackgroundTransparency = 1
r1_0.Text = "GG-HUB ♡ @farxss..."
r1_0.Font = Enum.Font.LuckiestGuy
r1_0.TextColor3 = Color3.fromRGB(255, 255, 255)
r1_0.TextSize = 60
r1_0.TextTransparency = 1
local r2_0 = game:GetService("TweenService")
local r3_0 = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)
local r4_0 = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0)
local r5_0 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true, 0)
local r6_0 = {
  TextTransparency = 0,
}
local r7_0 = {
  TextTransparency = 1,
}
local r8_0 = {
  TextSize = 60,
}
local r9_0 = r2_0:Create(r1_0, r3_0, r6_0)
local r10_0 = r2_0:Create(r1_0, r4_0, r7_0)
local r11_0 = r2_0:Create(r1_0, r5_0, r8_0)
r9_0:Play()
r9_0.Completed:Connect(function()
  -- line: [0, 0] id: 10
  r11_0:Play()
  wait(2)
  r11_0:Cancel()
  r10_0:Play()
end)
wait(4)
r0_0:Destroy()
local r12_0 = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local r13_0 = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local r14_0 = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()
local r15_0 = r12_0:CreateWindow({
  Title = "Admin RNG Script " .. r12_0.Version,
  SubTitle = "      free GG-HUB  |  by @farxss",
  TabWidth = 160,
  Size = UDim2.fromOffset(390, 460),
  Acrylic = true,
  Theme = "Rose",
  MinimizeKey = Enum.KeyCode.LeftControl,
})
local r16_0 = {
  Main = r15_0:AddTab({
    Title = "Spins",
    Icon = "mouse-pointer",
  }),
  Settings = r15_0:AddTab({
    Title = "Misc",
    Icon = "file",
  }),
  Player = r15_0:AddTab({
    Title = "Player",
    Icon = "user",
  }),
  cr = r15_0:AddTab({
    Title = "Credits & Info",
    Icon = "info",
  }),
}
local r17_0 = r12_0.Options
local r18_0 = r16_0.Main:AddSection("Spins..")
r16_0.Main:AddToggle("SpinToggle1", {
  Title = "Auto Spin",
  Default = false,
}):OnChanged(function()
  -- line: [0, 0] id: 11
  print("Spjn", r17_0.SpinToggle1.Value)
end)
r16_0.Main:AddToggle("SpinToggle2", {
  Title = "Auto Super Spin",
  Default = false,
}):OnChanged(function()
  -- line: [0, 0] id: 6
  print("Spinned:", r17_0.SpinToggle2.Value)
end)
local r21_0 = r16_0.Settings:AddSection("Spam use")
r16_0.Settings:AddToggle("CommandToggle", {
  Title = "Spam command on user",
  Default = false,
}):OnChanged(function()
  -- line: [0, 0] id: 5
  print("Command", r17_0.CommandToggle.Value)
end)
task.spawn(function()
  -- line: [0, 0] id: 2
  while true do
    wait(1)
    if r17_0.SpinToggle1.Value then
      local r0_2 = {
        [1] = false,
      }
      game:GetService("ReplicatedStorage").Events.Spin:InvokeServer(unpack(r0_2))
    end
    local r0_2 = r17_0.SpinToggle2.Value
    if r0_2 then
      r0_2 = {}
      r0_2[1] = true
      game:GetService("ReplicatedStorage").Events.Spin:InvokeServer(unpack(r0_2))
    end
    r0_2 = r17_0.CommandToggle.Value
    if r0_2 then
      r0_2 = r17_0.CommandInput.Value or "/command"
      game:GetService("ReplicatedStorage").Events.PanelTrigger:FireServer(unpack({
        [1] = r0_2,
        [2] = r17_0.PlayerUserInput.Value or "PlayerUser",
      }))
    end
    r0_2 = r12_0.Unloaded
    if r0_2 then
      goto label_74	-- block#11 is visited secondly
    end
  end
end)
r16_0.Main:AddButton({
  Title = "Get infinite super spin",
  Description = "Set Super Spins to inf",
  Callback = function()
    -- line: [0, 0] id: 4
    local r0_4 = game:GetService("Players").LocalPlayer
    if r0_4 and r0_4.Data and r0_4.Data.SuperSpins then
      r0_4.Data.SuperSpins.Value = "inf"
      print("Super Spins sucesfuly set to \'inf\'.")
    else
      warn("Unable to find player\'s SuperSpins data.")
    end
  end,
})
local r23_0 = r16_0.Settings:AddInput("PlayerUserInput", {
  Title = "Player User",
  Default = " ",
  Placeholder = "Enter player username",
})
local r24_0 = r16_0.Settings:AddInput("CommandInput", {
  Title = "Command",
  Default = "/",
  Placeholder = "Enter command",
})
r16_0.Main:AddButton({
  Title = "Teleport to SafePlace",
  Description = "Teleport broken.",
  Callback = function()
    -- line: [0, 0] id: 8
    local r0_8 = game:GetService("Players").LocalPlayer
    if r0_8 and r0_8.Character and r0_8.Character:FindFirstChild("HumanoidRootPart") then
      r0_8.Character.HumanoidRootPart.CFrame = CFrame.new(3168.13672, 61)
      print("Teleported to the place")
    else
      warn("Error10192")
    end
  end,
})
local r25_0 = r16_0.Player:AddSection("Player")
local r26_0 = r16_0.Player:AddInput("PowerInput", {
  Title = "Power",
  Default = "50",
  Placeholder = "Enter power value",
  Numeric = true,
})
r16_0.Player:AddButton({
  Title = "Set Jump Power",
  Description = "Set your jump power.",
  Callback = function()
    -- line: [0, 0] id: 7
    local r0_7 = game:GetService("Players").LocalPlayer
    local r1_7 = tonumber(r17_0.PowerInput.Value)
    if r0_7 and r0_7.Character and r0_7.Character:FindFirstChildOfClass("Humanoid") then
      r0_7.Character:FindFirstChildOfClass("Humanoid").JumpPower = r1_7
      print("Jump Power set to", r1_7)
    else
      warn("Unable to find player\'s humanoid.")
    end
  end,
})
r16_0.Player:AddButton({
  Title = "Set Walk Speed",
  Description = "Set your walk speed.",
  Callback = function()
    -- line: [0, 0] id: 9
    local r0_9 = game:GetService("Players").LocalPlayer
    local r1_9 = tonumber(r17_0.PowerInput.Value)
    if r0_9 and r0_9.Character and r0_9.Character:FindFirstChildOfClass("Humanoid") then
      r0_9.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = r1_9
      print("Walk Speed set to", r1_9)
    else
      warn("Unable to find player\'s humanoid.")
    end
  end,
})
local r27_0 = r16_0.Player:AddSection("Get Potions")
local r28_0 = {
  CFrame.new(-400.10321, 270.555939, 60.8112335, 1, 0, 0, 0, 1, 0, 0, 0, 1),
  CFrame.new(-743.669983, 269.955963, 5.07822418, 1, 0, 0, 0, 1, 0, 0, 0, 1),
  CFrame.new(-441.613739, 271.955963, -96.2183228, 1, 0, 0, 0, 1, 0, 0, 0, 1),
  CFrame.new(-491.46991, 338.955963, 169.18692, 1, 0, 0, 0, 1, 0, 0, 0, 1),
  CFrame.new(-486.703918, 269.955963, 56.5647964, 1, 0, 0, 0, 1, 0, 0, 0, 1),
  CFrame.new(-542.604004, 281.455963, -69.7705536, 1, 0, 0, 0, 1, 0, 0, 0, 1),
  CFrame.new(-479.098816, 268.455963, -217.441284, 1, 0, 0, 0, 1, 0, 0, 0, 1),
  CFrame.new(-286.874817, 332.455963, -101.826202, 1, 0, 0, 0, 1, 0, 0, 0, 1)
}
local r29_0 = {
  "Spawner 1",
  "Spawner 2",
  "Spawner 3",
  "Spawner 4",
  "Spawner 5",
  "Spawner 6",
  "Spawner 7",
  "Spawner 8"
}
local r30_0 = r16_0.Player:AddDropdown("SpawnerDropdown", {
  Title = "Select Spawner",
  Values = r29_0,
  Default = 1,
})
r16_0.Player:AddButton({
  Title = "Teleport to Spawner",
  Description = "Teleport to the selected spawner.",
  Callback = function()
    -- line: [0, 0] id: 3
    local r0_3 = r17_0.SpawnerDropdown.Value
    local r1_3 = r28_0[r0_3]
    if r1_3 then
      local r2_3 = game:GetService("Players").LocalPlayer
      if r2_3 and r2_3.Character and r2_3.Character:FindFirstChild("HumanoidRootPart") then
        r2_3.Character.HumanoidRootPart.CFrame = r1_3
        print("Teleported to", r29_0[r0_3])
      else
        warn("Unable to find player\'s character or HumanoidRootPart.")
      end
    else
      warn("Selected spawner position is not valid.")
    end
  end,
})
r16_0.cr:AddParagraph({
  Title = "Made BY @farxss",
  Content = "Free script\n Join discord!!",
})
r16_0.cr:AddParagraph({
  Title = "OthermSupported games for script",
  Content = "Cars trading\n Pets Trading\n Pop it trading\n Murderers vs Sheriffs\n Toys Trading\n Admin rng",
})
local r31_0 = game.CoreGui:FindFirstChild("GGHUB")
if r31_0 then
  r31_0:Destroy()
end
local r32_0 = Instance.new("ScreenGui")
r32_0.Name = "GGHUB"
r32_0.Parent = game.CoreGui
local r33_0 = Instance.new("ImageButton")
r33_0.Name = "ToggleUiGGH"
r33_0.Image = "rbxassetid://17439034945"
r33_0.BackgroundTransparency = 1
r33_0.Size = UDim2.new(0, 60, 0, 60)
r33_0.Position = UDim2.new(0, 0, 0.4, 0)
r33_0.Parent = r32_0
r33_0.Draggable = true
local r34_0 = true
r33_0.MouseButton1Click:Connect(function()
  -- line: [0, 0] id: 1
  r34_0 = not r34_0
  if r34_0 then
    r15_0:Minimize()
  else
    r15_0:Minimize()
  end
end)
toclipboard("discord.gg/TTuzDDvg")
