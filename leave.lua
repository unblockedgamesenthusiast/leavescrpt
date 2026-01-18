local player = game.Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")

-- GUI
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "LeaveButtonDark"

-- Button frame
local btn = Instance.new("TextButton", gui)
btn.Size = UDim2.new(0,100,0,40) -- button size
btn.Position = UDim2.new(1, -120, 0, 20) -- top-right
btn.BackgroundColor3 = Color3.fromRGB(15,15,15)
btn.TextColor3 = Color3.fromRGB(255,255,255)
btn.Text = "dip"
btn.TextScaled = true
btn.Font = Enum.Font.GothamBold
btn.BorderSizePixel = 0

-- Rounded corners
local btnCorner = Instance.new("UICorner", btn)
btnCorner.CornerRadius = UDim.new(0,12)

-- Hover effect
btn.MouseEnter:Connect(function()
    btn.BackgroundColor3 = Color3.fromRGB(35,35,35)
end)
btn.MouseLeave:Connect(function()
    btn.BackgroundColor3 = Color3.fromRGB(15,15,15)
end)

-- Drag handle under the button
local handle = Instance.new("Frame", gui)
handle.Size = UDim2.new(0,100,0,10)
handle.Position = btn.Position + UDim2.new(0,0,0,40)
handle.BackgroundColor3 = Color3.fromRGB(50,50,50) -- slightly lighter
local handleCorner = Instance.new("UICorner", handle)
handleCorner.CornerRadius = UDim.new(0,6)

-- Draggable logic
local dragging, dragInput, dragStart, startPos

local function startDrag(input)
    dragging = true
    dragStart = input.Position
    startPos = btn.Position
    input.Changed:Connect(function()
        if input.UserInputState == Enum.UserInputState.End then
            dragging = false
        end
    end)
end

handle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        startDrag(input)
    end
end)

handle.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        local newPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
                                 startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        btn.Position = newPos
        handle.Position = newPos + UDim2.new(0,0,0,40)
    end
end)

-- Button click
btn.MouseButton1Click:Connect(function()
    player:Kick("bye nigga")
end)
