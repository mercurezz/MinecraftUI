local MinecraftUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/USER/minecraft-ui/main/src/init.lua"))()

local HUB_NAME = "Aurora Hub"

local window = MinecraftUI:CreateWindow({
    Title = HUB_NAME .. " | Main",
})

window:SetStatus("Loaded", MinecraftUI.Theme.Good)

local main = window:AddSection("Main")

local stats = main:AddStatRow({
    { Name = "Online", Key = "online", Value = "1" },
    { Name = "Speed", Key = "speed", Value = "50" },
    { Name = "Version", Key = "version", Value = MinecraftUI.Version },
})

main:AddLabel("Welcome to " .. HUB_NAME)

local autoFarm = main:AddToggle({
    Name = "Auto Farm",
    Default = false,
    Callback = function(state)
        window:SetStatus(
            state and "Auto Farm: ON" or "Idle",
            state and MinecraftUI.Theme.Good or MinecraftUI.Theme.Idle
        )
    end,
})

local speed = main:AddSlider({
    Name = "Speed",
    Min = 0,
    Max = 100,
    Step = 1,
    Default = 50,
    Callback = function(value)
        stats.speed:Set(value)
    end,
})

local visuals = window:AddSection("Visuals")

local esp = visuals:AddToggle({
    Name = "Highlight Players",
    Default = false,
    Callback = function(state)
        print("highlight", state)
    end,
})

visuals:AddButton({
    Name = "Reset Settings",
    Callback = function()
        autoFarm:Set(false)
        esp:Set(false)
        speed:Set(50)
        window:SetStatus("Settings reset", MinecraftUI.Theme.Good)
    end,
})

visuals:AddButton({
    Name = "Rename Window",
    Callback = function()
        window:SetTitle(HUB_NAME .. " | Settings")
    end,
})
