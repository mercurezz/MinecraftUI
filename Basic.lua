local MinecraftUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/USER/minecraft-ui/main/src/init.lua"))()

local window = MinecraftUI:CreateWindow({
    Title = "Example | Window",
})

local main = window:AddSection("Main")

main:AddLabel("A Minecraft-styled Roblox UI library")

main:AddButton({
    Name = "Click me",
    Callback = function()
        print("button pressed")
        window:SetStatus("Button pressed", MinecraftUI.Theme.Good)
    end,
})

local toggle = main:AddToggle({
    Name = "Feature",
    Default = false,
    Callback = function(state)
        print("feature", state)
    end,
})

local slider = main:AddSlider({
    Name = "Speed",
    Min = 0,
    Max = 100,
    Step = 1,
    Default = 50,
    Callback = function(value)
        print("speed", value)
    end,
})

local stats = main:AddStatRow({
    { Name = "Coins", Key = "coins", Value = "0" },
    { Name = "Level", Key = "level", Value = "1" },
})

window:SetStatus("Ready", MinecraftUI.Theme.Good)

print(toggle:Get(), slider:Get())
stats.coins:Set("1")
