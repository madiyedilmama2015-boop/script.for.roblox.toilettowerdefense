print("Hello World")

local plr = game.Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui", game.CoreGui)

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,150,0,100)
frame.Position = UDim2.new(0,20,0,20)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)

local godBtn = Instance.new("TextButton", frame)
godBtn.Size = UDim2.new(1,0,0,50)
godBtn.Text = "Auto Heal: OFF"

local heal = false

godBtn.MouseButton1Click:Connect(function()
    heal = not heal
    godBtn.Text = heal and "Auto Heal: ON" or "Auto Heal: OFF"
end)

-- Loop
while true do
    task.wait(0.2)

    if plr.Character then
        local hum = plr.Character:FindFirstChildOfClass("Humanoid")

        if hum and heal then
            hum.Health = hum.MaxHealth
        end
    end
end
