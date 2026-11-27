# MinecraftUI

A Minecraft-styled UI library for Roblox. Gray panels, 2px bevels, pixel font, drop-shadow text, green toggles — built entirely from `Frame`s, so there are no textures or uploaded assets involved.

It is a generic window library: the title, sections and contents are entirely up to you.

```lua
local MinecraftUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/USER/minecraft-ui/main/src/init.lua"))()

local window = MinecraftUI:CreateWindow({ Title = "Your Hub | Main" })
local main = window:AddSection("Main")

main:AddToggle({
    Name = "Auto Farm",
    Callback = function(on) print("auto farm", on) end,
})
```

## Features

- Beveled, square, pixel-perfect widgets (raised buttons, inset slots)
- Window auto-sizes its height as you add elements
- Rename the window at any time with `window:SetTitle(...)`
- Draggable title bar, close button, footer status bar with LED dot
- Elements: Section, Label, Button, Toggle, Slider, StatRow
- `Theme` table you can override at runtime
- No build step, no image assets, single file
- Works with executors (`loadstring`) and Rojo

## Install

### Executor

```lua
local MinecraftUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/USER/minecraft-ui/main/src/init.lua"))()
```

Replace `USER` with your GitHub username after you push the repo.

### Rojo

`default.project.json` maps `src/` to `ReplicatedStorage.MinecraftUI`:

```
rojo serve
```

```lua
local MinecraftUI = require(game.ReplicatedStorage.MinecraftUI)
```

## Quick start

```lua
local MinecraftUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/USER/minecraft-ui/main/src/init.lua"))()

local HUB_NAME = "Your Hub"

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

local toggle = main:AddToggle({
    Name = "Auto Farm",
    Default = false,
    Callback = function(state)
        window:SetStatus(
            state and "Auto Farm: ON" or "Idle",
            state and MinecraftUI.Theme.Good or MinecraftUI.Theme.Idle
        )
    end,
})

local slider = main:AddSlider({
    Name = "Speed",
    Min = 0,
    Max = 100,
    Step = 1,
    Default = 50,
    Callback = function(value)
        stats.speed:Set(value)
    end,
})

main:AddButton({
    Name = "Rename Window",
    Callback = function()
        window:SetTitle(HUB_NAME .. " | Settings")
    end,
})
```

## Repo layout

```
minecraft-ui/
├── .gitignore
├── LICENSE
├── README.md
├── default.project.json
├── docs/
│   ├── API.md
│   └── THEMING.md
├── examples/
│   ├── Basic.lua
│   └── Hub.lua
└── src/
    └── init.lua
```

## Documentation

- [docs/API.md](docs/API.md) — window, section and element reference
- [docs/THEMING.md](docs/THEMING.md) — colors, sizes and fonts

## Publish to GitHub

```
cd minecraft-ui
git init
git add .
git commit -m "MinecraftUI 1.0.0"
git branch -M main
git remote add origin https://github.com/USER/minecraft-ui.git
git push -u origin main
```

Then swap `USER` in the examples for your username. If your default branch is not `main`, update the raw URL too.

## License

MIT
