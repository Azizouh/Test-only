-- LocalScript (ضعه في StarterPlayerScripts)

local player = game.Players.LocalPlayer
local oldAnimEnabled = false
local mainFrame = nil
local toggleButton = nil

local function createGUI()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "MM2_Anim_Fixer"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")

    -- Main Frame
    mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 340, 0, 260)
    mainFrame.Position = UDim2.new(0.5, -170, 0.4, 0)
    mainFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    mainFrame.BorderSizePixel = 0
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = mainFrame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 50)
    title.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    title.Text = "MM2 Animation Fixer"
    title.TextColor3 = Color3.fromRGB(0, 255, 150)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.Parent = mainFrame

    local titleCorner = Instance.new("UICorner")
    titleCorner.CornerRadius = UDim.new(0, 12)
    titleCorner.Parent = title

    -- Button 1: Remove Re-trim / New Animations
    local removeBtn = Instance.new("TextButton")
    removeBtn.Size = UDim2.new(0.9, 0, 0, 55)
    removeBtn.Position = UDim2.new(0.05, 0, 0.25, 0)
    removeBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
    removeBtn.Text = "🗑️ Remove Re-trim Animation"
    removeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    removeBtn.TextScaled = true
    removeBtn.Font = Enum.Font.GothamSemibold
    removeBtn.Parent = mainFrame

    local rCorner = Instance.new("UICorner")
    rCorner.CornerRadius = UDim.new(0, 10)
    rCorner.Parent = removeBtn

    -- Button 2: Toggle Old Animation
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0.9, 0, 0, 55)
    toggleBtn.Position = UDim2.new(0.05, 0, 0.52, 0)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    toggleBtn.Text = "OFF - Restore Old Animation"
    toggleBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
    toggleBtn.TextScaled = true
    toggleBtn.Font = Enum.Font.GothamSemibold
    toggleBtn.Parent = mainFrame

    local tCorner = Instance.new("UICorner")
    tCorner.CornerRadius = UDim.new(0, 10)
    tCorner.Parent = toggleBtn

    -- Hide Button
    local hideBtn = Instance.new("TextButton")
    hideBtn.Size = UDim2.new(0, 40, 0, 40)
    hideBtn.Position = UDim2.new(1, -50, 0, 8)
    hideBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    hideBtn.Text = "✕"
    hideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    hideBtn.TextScaled = true
    hideBtn.Font = Enum.Font.GothamBold
    hideBtn.Parent = mainFrame

    local hCorner = Instance.new("UICorner")
    hCorner.CornerRadius = UDim.new(0, 8)
    hCorner.Parent = hideBtn

    -- Small Show Button
    toggleButton = Instance.new("TextButton")
    toggleButton.Size = UDim2.new(0, 55, 0, 55)
    toggleButton.Position = UDim2.new(0, 15, 0.5, -30)
    toggleButton.BackgroundColor3 = Color3.fromRGB(0, 170, 100)
    toggleButton.Text = "🎮"
    toggleButton.TextScaled = true
    toggleButton.Font = Enum.Font.GothamBold
    toggleButton.Visible = false
    toggleButton.Parent = screenGui

    local sCorner = Instance.new("UICorner")
    sCorner.CornerRadius = UDim.new(0, 50)
    sCorner.Parent = toggleButton

    -- Functions
    local function removeReTrim()
        local character = player.Character
        if not character then return end
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid then
            for _, track in pairs(humanoid:GetPlayingAnimationTracks()) do
                track:Stop()
            end
        end
        print("✅ Re-trim / New Animations Removed")
    end

    local function applyOldAnimations(char)
        local hum = char:WaitForChild("Humanoid", 3)
        if not hum then return end
        
        local animate = char:FindFirstChild("Animate")
        if animate then animate:Destroy() end

        local newAnim = Instance.new("LocalScript")
        newAnim.Name = "Animate"
        newAnim.Source = [[
            local char = script.Parent
            local hum = char:WaitForChild("Humanoid")
            local ids = {"180435571","180426354","182435998","125750702","180435792"}
            for _, id in ipairs(ids) do
                local a = Instance.new("Animation")
                a.AnimationId = "http://www.roblox.com/asset/?id="..id
                hum:LoadAnimation(a)
            end
        ]]
        newAnim.Parent = char
    end

    local function toggleOld()
        oldAnimEnabled = not oldAnimEnabled
        if oldAnimEnabled then
            toggleBtn.Text = "ON - Old Animation Active"
            toggleBtn.TextColor3 = Color3.fromRGB(0, 255, 100)
            toggleBtn.BackgroundColor3 = Color3.fromRGB(30, 70, 30)
            if player.Character then
                applyOldAnimations(player.Character)
            end
        else
            toggleBtn.Text = "OFF - Restore Old Animation"
            toggleBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
            toggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        end
    end

    -- Connections
    removeBtn.MouseButton1Click:Connect(removeReTrim)
    toggleBtn.MouseButton1Click:Connect(toggleOld)

    hideBtn.MouseButton1Click:Connect(function()
        mainFrame.Visible = false
        toggleButton.Visible = true
    end)

    toggleButton.MouseButton1Click:Connect(function()
        mainFrame.Visible = true
        toggleButton.Visible = false
    end)

    -- Respawn Support
    player.CharacterAdded:Connect(function(char)
        task.wait(1.5)
        if oldAnimEnabled then
            applyOldAnimations(char)
        end
    end)
end

createGUI()
print("MM2 Animation Fixer Loaded Successfully!")
