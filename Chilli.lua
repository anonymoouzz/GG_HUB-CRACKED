-- filename: 
-- version: lua51
-- line: [0, 0] id: 0
local r0_0 = game:GetService("Players")
local r1_0 = game:GetService("HttpService")
local r2_0 = game:GetService("CoreGui")
local r3_0 = game:GetService("UserInputService")
local r4_0 = r0_0.LocalPlayer
local r5_0 = typeof(gethui)
if r5_0 == "function" then
  r5_0 = gethui() or r2_0
else
  goto label_26	-- block#2 is visited secondly
end
local r6_0 = {
  "https://mydihh.vercel.app/pets"
}
local r7_0 = 0.2
local r8_0 = {}
local r9_0 = 0
local r10_0 = false
local r11_0 = false
local function r12_0(r0_23, ...)
  -- line: [0, 0] id: 23
  local r2_23, r3_23 = pcall(r0_23, ...)
  local r4_23 = nil	-- notice: implicit variable refs by block#[3]
  if r2_23 then
    r4_23 = r3_23
    if r4_23 then
      ::label_8::
      r4_23 = nil
    end
  else
    goto label_8	-- block#2 is visited secondly
  end
  return r4_23
end
local function r13_0(r0_1)
  -- line: [0, 0] id: 1
  if not r0_1 then
    return {}
  end
  local r1_1 = getconnections
  if not r1_1 then
    r1_1 = syn
    if r1_1 then
      r1_1 = syn.getconnections or debug and debug.getconnections
    else
      goto label_14	-- block#5 is visited secondly
    end
  end
  if r1_1 then
    local r2_1, r3_1 = pcall(r1_1, r0_1)
    if r2_1 and r3_1 then
      return r3_1
    end
  end
  return {}
end
local function r14_0(r0_26)
  -- line: [0, 0] id: 26
  if not r0_26 then
    return 
  end
  local r1_26 = firesignal or syn and syn.firesignal
  if r1_26 then
    pcall(r1_26, r0_26)
  end
end
local function r15_0(r0_16)
  -- line: [0, 0] id: 16
  if not r0_16 then
    return 
  end
  for r5_16, r6_16 in pairs(r13_0(r0_16.MouseButton1Click)) do
    pcall(function()
      -- line: [0, 0] id: 18
      r6_16:Fire()
    end)
    -- close: r5_16
  end
  r14_0(r0_16.MouseButton1Click)
  pcall(function()
    -- line: [0, 0] id: 17
    if r0_16.MouseButton1Click and typeof(r0_16.MouseButton1Click) == "RBXScriptSignal" then
      r0_16.MouseButton1Click:Fire()
    end
  end)
end
local function r16_0(r0_22)
  -- line: [0, 0] id: 22
  if not r0_22 then
    return 0
  end
  local r1_22 = tonumber(tostring(r0_22):lower():match("%d+%.?%d*"))
  if not r1_22 then
    return 0
  end
  local r2_22 = tostring(r0_22):lower()
  if r2_22:match("b") then
    return r1_22 * 1000000000
  end
  if r2_22:match("m") then
    return r1_22 * 1000000
  end
  if r2_22:match("k") then
    return r1_22 * 1000
  end
  return r1_22
end
local function r17_0(r0_15)
  -- line: [0, 0] id: 15
  local r1_15 = r16_0(r0_15)
  if r1_15 == 0 then
    return "?"
  end
  if r1_15 >= 1000000000 then
    return string.format("%.1fB", r1_15 / 1000000000)
  end
  if r1_15 >= 1000000 then
    return string.format("%.1fM", r1_15 / 1000000)
  end
  if r1_15 >= 1000 then
    return string.format("%.1fK", r1_15 / 1000)
  end
  return tostring(r1_15)
end
local function r18_0()
  -- line: [0, 0] id: 13
  for r4_13, r5_13 in ipairs({
    r5_0,
    r2_0
  }) do
    for r9_13, r10_13 in ipairs(r5_13:GetChildren()) do
      if r10_13:IsA("ScreenGui") or r10_13.Name:match("^%x+$") and #r10_13.Name == 64 then
        for r14_13, r15_13 in ipairs(r10_13:GetDescendants()) do
          if r15_13:IsA("TextBox") and r15_13.PlaceholderText and r15_13.PlaceholderText:lower():find("job") then
            return r15_13, r15_13.Parent
          end
        end
        local r11_13 = r10_13:FindFirstChild("ScreenGui", true) and r11_13:FindFirstChild("Base")
        if r11_13 then
          r11_13 = r11_13:FindFirstChild("Content")
        end
        if r11_13 then
          r11_13 = r11_13:FindFirstChild("Elements")
        end
        if r11_13 then
          r11_13 = r11_13:FindFirstChild("ElementsScrolling")
        end
        if r11_13 then
          r11_13 = r11_13:FindFirstChild("Section")
        end
        if r11_13 then
          r11_13 = r11_13:FindFirstChild("SectionContent")
        end
        if r11_13 then
          local r12_13 = r11_13:FindFirstChild("Input")
          if r12_13 then
            local r13_13 = r12_13:FindFirstChild("InputBox")
            if r13_13 then
              return r13_13, r11_13
            end
          end
        end
      end
    end
  end
  return nil, nil
end
local function r19_0(r0_12)
  -- line: [0, 0] id: 12
  if not r0_12 then
    return nil
  end
  for r4_12, r5_12 in ipairs(r0_12:GetDescendants()) do
    if r5_12:IsA("TextButton") or r5_12:IsA("ImageButton") then
      local r6_12 = ""
      if r5_12:IsA("TextButton") then
        r6_12 = r5_12.Text:lower()
      end
      local r7_12 = r5_12:FindFirstChildOfClass("TextLabel")
      if r7_12 then
        r6_12 = r7_12.Text:lower()
      end
      if r6_12:find("join") and r6_12:find("job") then
        return r5_12
      end
    end
    if r5_12:IsA("TextLabel") then
      local r6_12 = r5_12.Text:lower()
      if r6_12:find("join") and r6_12:find("job") then
        local r7_12 = r5_12.Parent
        if r7_12 then
          local r8_12 = r7_12:FindFirstChildOfClass("TextButton") or r7_12:FindFirstChildOfClass("ImageButton") or r7_12:FindFirstChild("ButtonInteract")
          if r8_12 then
            return r8_12
          end
        end
      end
    end
  end
  return nil
end
local function r20_0()
  -- line: [0, 0] id: 20
  for r3_20, r4_20 in ipairs(r2_0:GetChildren()) do
    if r4_20.Name:match("^%x+$") and #r4_20.Name == 64 then
      local r5_20 = r4_20:FindFirstChild("ScreenGui", true) and r5_20:FindFirstChild("Base")
      if r5_20 then
        local r6_20 = r5_20:FindFirstChild("NavigationBar")
        if r6_20 then
          local r7_20 = r6_20:FindFirstChild("NavigationScrolling")
          if r7_20 then
            for r11_20, r12_20 in ipairs(r7_20:GetChildren()) do
              local r13_20 = r12_20:FindFirstChildOfClass("TextLabel")
              if r13_20 and r13_20.Text == "Server" then
                local r14_20 = r12_20:FindFirstChild("ButtonInteract")
                if r14_20 then
                  for r18_20, r19_20 in pairs(r13_0(r14_20.MouseButton1Click)) do
                    r12_0(function()
                      -- line: [0, 0] id: 21
                      r19_20:Fire()
                    end)
                    -- close: r18_20
                  end
                  return true
                end
              end
            end
          end
        end
      end
    end
  end
  return false
end
local function r21_0(r0_24)
  -- line: [0, 0] id: 24
  if not r0_24 then
    return false
  end
  r15_0(r0_24)
  for r5_24, r6_24 in pairs(r13_0(r0_24.Activated)) do
    pcall(function()
      -- line: [0, 0] id: 25
      r6_24:Fire()
    end)
    -- close: r5_24
  end
  r14_0(r0_24.Activated)
  return true
end
local function r22_0(r0_4)
  -- line: [0, 0] id: 4
  r20_0()
  task.wait(0.1)
  local r1_4, r2_4 = r18_0()
  if not r1_4 then
    print("[Chilli] GUI not found - need Chilli Premium")
    return false
  end
  r1_4.Text = r0_4
  task.wait(0.02)
  for r6_4, r7_4 in pairs(r13_0(r1_4.FocusLost)) do
    pcall(function()
      -- line: [0, 0] id: 5
      r7_4:Fire()
    end)
    -- close: r6_4
  end
  r14_0(r1_4.FocusLost)
  task.wait(0.1)
  local r3_4 = r19_0(r2_4)
  if r3_4 then
    r21_0(r3_4)
    local r4_4 = r3_4.Parent
    if r4_4 then
      local r7_4 = "TextButton"
      if not r4_4:IsA(r7_4) then
        r7_4 = "ImageButton"
        if r4_4:IsA(r7_4) then
          ::label_61::
          r21_0(r4_4)
        end
      else
        goto label_61	-- block#9 is visited secondly
      end
    end
    local r7_4 = r0_4:sub(1, 8)
    print("[Chilli] Joining: " .. r7_4 .. "...")
    return true
  end
  print("[Chilli] Join button not found")
  return false
end
local function r24_0(r0_19)
  -- line: [0, 0] id: 19
  local r1_19 = {
    jobId = r0_19.jobId,
    name = r0_19.name or r0_19.brainrotName or "Unknown",
    mps = 0,
  }
  if r0_19.moneyPerSec then
    r1_19.mps = r16_0(r0_19.moneyPerSec)
  end
  if r0_19.value then
    r1_19.mps = r16_0(r0_19.value)
  end
  return r1_19
end
local r25_0 = (function()
  -- line: [0, 0] id: 6
  local r0_6 = Instance.new("ScreenGui")
  r0_6.Name = "ChilliCtrl"
  r0_6.ResetOnSpawn = false
  r0_6.Parent = r5_0
  local r1_6 = Instance.new("Frame")
  r1_6.Size = UDim2.new(0, 130, 0, 50)
  r1_6.Position = UDim2.new(0.5, -65, 0, 30)
  r1_6.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
  r1_6.BorderSizePixel = 0
  r1_6.Parent = r0_6
  local r2_6 = Instance.new("UICorner")
  r2_6.CornerRadius = UDim.new(0, 5)
  r2_6.Parent = r1_6
  local r3_6 = Instance.new("TextBox")
  r3_6.Size = UDim2.new(0.48, -2, 0, 20)
  r3_6.Position = UDim2.new(0, 3, 0, 3)
  r3_6.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
  r3_6.BorderSizePixel = 0
  r3_6.Text = "Min: 0"
  r3_6.PlaceholderText = "10m"
  r3_6.TextColor3 = Color3.fromRGB(200, 200, 200)
  r3_6.TextSize = 9
  r3_6.Font = Enum.Font.Gotham
  r3_6.Parent = r1_6
  local r4_6 = Instance.new("UICorner")
  r4_6.CornerRadius = UDim.new(0, 3)
  r4_6.Parent = r3_6
  r3_6.FocusLost:Connect(function()
    -- line: [0, 0] id: 11
    r9_0 = r16_0(r3_6.Text)
    r3_6.Text = "Min: " .. r17_0(r9_0)
  end)
  local r5_6 = Instance.new("TextButton")
  r5_6.Size = UDim2.new(0.48, -2, 0, 20)
  r5_6.Position = UDim2.new(0.52, 0, 0, 3)
  r5_6.BackgroundColor3 = Color3.fromRGB(108, 117, 125)
  r5_6.BorderSizePixel = 0
  r5_6.Text = "Auto"
  r5_6.TextColor3 = Color3.fromRGB(255, 255, 255)
  r5_6.TextSize = 9
  r5_6.Font = Enum.Font.GothamBold
  r5_6.Parent = r1_6
  local r6_6 = Instance.new("UICorner")
  r6_6.CornerRadius = UDim.new(0, 3)
  r6_6.Parent = r5_6
  r5_6.MouseButton1Click:Connect(function()
    -- line: [0, 0] id: 10
    r10_0 = not r10_0
    local r0_10 = r5_6
    local r1_10 = r10_0
    if r1_10 then
      r1_10 = Color3.fromRGB(138, 43, 226) or Color3.fromRGB(108, 117, 125)
    else
      goto label_15	-- block#2 is visited secondly
    end
    r0_10.BackgroundColor3 = r1_10
    r0_10 = r5_6
    r1_10 = r10_0
    if r1_10 then
      r1_10 = "Auto ON" or "Auto"
    else
      goto label_29	-- block#5 is visited secondly
    end
    r0_10.Text = r1_10
  end)
  local r7_6 = Instance.new("TextLabel")
  r7_6.Name = "Status"
  r7_6.Size = UDim2.new(1, -6, 0, 18)
  r7_6.Position = UDim2.new(0, 3, 0, 26)
  r7_6.BackgroundTransparency = 1
  r7_6.Text = "Ready"
  r7_6.TextColor3 = Color3.fromRGB(150, 150, 150)
  r7_6.TextSize = 8
  r7_6.Font = Enum.Font.Gotham
  r7_6.Parent = r1_6
  local r8_6 = nil
  local r9_6 = nil
  local r10_6 = nil
  r1_6.InputBegan:Connect(function(r0_8)
    -- line: [0, 0] id: 8
    if r0_8.UserInputType == Enum.UserInputType.MouseButton1 then
      r8_6 = true
      r9_6 = r0_8.Position
      r10_6 = r1_6.Position
      r0_8.Changed:Connect(function()
        -- line: [0, 0] id: 9
        if r0_8.UserInputState == Enum.UserInputState.End then
          r8_6 = false
        end
      end)
    end
  end)
  r3_0.InputChanged:Connect(function(r0_7)
    -- line: [0, 0] id: 7
    if r8_6 and r0_7.UserInputType == Enum.UserInputType.MouseMovement then
      local r1_7 = r0_7.Position - r9_6
      r1_6.Position = UDim2.new(r10_6.X.Scale, r10_6.X.Offset + r1_7.X, r10_6.Y.Scale, r10_6.Y.Offset + r1_7.Y)
    end
  end)
  return r7_6
end)()
local function r26_0(r0_14)
  -- line: [0, 0] id: 14
  if r25_0 then
    r25_0.Text = r0_14
  end
end
local function r27_0()
  -- line: [0, 0] id: 2
  for r3_2, r4_2 in ipairs(r6_0) do
    task.spawn(function()
      -- line: [0, 0] id: 3
      local r0_3, r1_3 = pcall(game.HttpGet, game, r4_2)
      if not r0_3 or not r1_3 then
        return 
      end
      local r2_3, r3_3 = pcall(r1_0.JSONDecode, r1_0, r1_3)
      if not r2_3 or not r3_3 or not r3_3.success or not r3_3.pets then
        return 
      end
      for r7_3, r8_3 in ipairs(r3_3.pets) do
        local r9_3 = r24_0(r8_3)
        local r10_3 = r9_3.jobId
        if r10_3 and not r8_0[r10_3] then
          r8_0[r10_3] = true
          if r9_0 <= r9_3.mps then
            print(string.format("[Chilli] %s | %s/s | %s", r9_3.name, r17_0(r9_3.mps), r10_3:sub(1, 12)))
            r26_0(r9_3.name:sub(1, 15) .. " " .. r17_0(r9_3.mps))
            if r10_0 then
              r22_0(r10_3)
            end
          end
        end
      end
    end)
    -- close: r3_2
  end
end
print("[sigmafarxssmadechilliajProFreeAndBest] Joiner started")
while task.wait(r7_0) do
  r12_0(r27_0)
end
