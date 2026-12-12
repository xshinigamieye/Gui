--// Minimalist Draggable Roblox GUI
--// Three buttons execute separate remote Lua scripts.
--// Replace the example URLs with URLs to your own scripts.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

--// Screen GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BlackGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

--// Main Frame
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 300, 0, 200)
Main.Position = UDim2.new(0.5, -150, 0.5, -100)
Main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Main.BorderColor3 = Color3.fromRGB(255, 255, 255)
Main.BorderSizePixel = 1
Main.Parent = ScreenGui

--// Title
local Title = Instance.new("TextLabel")
Title.Name = "Shinigami Trade Freeze"
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "MY GUI"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

--// Button creation
local function CreateButton(name, text, position)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(0, 260, 0, 35)
    button.Position = position
    button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    button.BorderColor3 = Color3.fromRGB(255, 255, 255)
    button.BorderSizePixel = 1
    button.Text = text
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextSize = 14
    button.Font = Enum.Font.Gotham
    button.AutoButtonColor = true
    button.Parent = Main
    return button
end

--// Create the three buttons
local Button1 = CreateButton("Button1", "Trade Freeze", UDim2.new(0, 20, 0, 50))
local Button2 = CreateButton("Button2", "Add Fruits", UDim2.new(0, 20, 0, 95))
local Button3 = CreateButton("Button3", "Auto Accept", UDim2.new(0, 20, 0, 140))

--// BUTTON ACTIONS
--// Replace each URL with a direct URL to a Lua script you own/control.
--// Note: loadstring and game:HttpGet in this form are executor-specific;
--// they are not supported in ordinary Roblox LocalScripts.

Button1.MouseButton1Click:Connect(function()
    -- LOADSTRING SCRIPT 1
    loadstring(game:HttpGet("https://raw.githubusercontent.com/xshinigamieye/Zyth/refs/heads/main/Tradee"))()
    end)

Button2.MouseButton1Click:Connect(function()
    -- LOADSTRING SCRIPT 2
    loadstring(game:HttpGet("https://raw.githubusercontent.com/xshinigamieye/Zyth/refs/heads/main/Tradee"))()
end)

Button3.MouseButton1Click:Connect(function()
    -- LOADSTRING SCRIPT 3
    loadstring(game:HttpGet("https://raw.githubusercontent.com/xshinigamieye/Zyth/refs/heads/main/Tradee"))()
end)

--// DRAGGABLE GUI (drag using the title bar)
local dragging = false
local dragStart
local startPosition

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)
