# Theming

The theme is a plain table exposed as `MinecraftUI.Theme`. Override keys with `MinecraftUI:SetTheme` **before** creating the window and elements — existing widgets keep the colors they were built with.

```lua
local MinecraftUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/USER/minecraft-ui/main/src/init.lua"))()

MinecraftUI:SetTheme({
    Panel       = Color3.fromRGB(30, 30, 38),
    Slot        = Color3.fromRGB(45, 45, 58),
    Button      = Color3.fromRGB(60, 60, 78),
    ButtonHover = Color3.fromRGB(85, 85, 110),
    On          = Color3.fromRGB(120, 60, 200),
    OnHover     = Color3.fromRGB(145, 85, 220),
    BevelLight  = Color3.fromRGB(90, 90, 115),
    BevelDark   = Color3.fromRGB(18, 18, 24),
    Border      = Color3.fromRGB(10, 10, 14),
    Good        = Color3.fromRGB(120, 220, 140),
})

local window = MinecraftUI:CreateWindow({ Title = "Dark | Window" })
```

## Colors

| Key | Default | Used for |
| --- | --- | --- |
| `Panel` | `198,198,198` | Window body |
| `Slot` | `139,139,139` | Title bar, sections, stat tiles, footer |
| `Button` | `139,139,139` | Buttons, toggles, sliders |
| `ButtonHover` | `163,163,190` | Hover state |
| `On` | `74,134,44` | Active toggle, slider fill |
| `OnHover` | `94,160,58` | Active toggle hover |
| `Text` | `255,255,255` | Labels |
| `Muted` | `225,225,225` | Captions |
| `Shadow` | `60,60,60` | Drop shadow |
| `BevelLight` | `215,215,215` | Raised bevel highlight |
| `BevelDark` | `80,80,80` | Raised bevel shadow |
| `Border` | `35,35,35` | Outer window border |
| `Good` | `90,200,70` | Status dot, success |
| `Bad` | `220,70,70` | Status dot, error |
| `Idle` | `110,110,110` | Status dot, idle |

## Metrics

| Key | Default | Description |
| --- | --- | --- |
| `Width` | `384` | Default window width |
| `Padding` | `14` | Horizontal padding |
| `Gap` | `8` | Space between elements |
| `TitleHeight` | `30` | Title bar height |
| `FooterHeight` | `38` | Status bar height |
| `RowHeight` | `34` | Button / slider height |
| `ToggleHeight` | `40` | Toggle height |
| `StatHeight` | `58` | Stat tile height |
| `SectionHeight` | `24` | Section header height |
| `LabelHeight` | `18` | Label height |

## Typography

| Key | Default | Description |
| --- | --- | --- |
| `Font` | `Enum.Font.Arcade` | Pixel font used everywhere |
| `TextSize` | `15` | Title, buttons, toggles |
| `SmallTextSize` | `12` | Labels, footer |
| `CaptionSize` | `12` | Stat captions |

Swap `Font` for any `Enum.Font` value:

```lua
MinecraftUI:SetTheme({ Font = Enum.Font.Code })
```

Note that non-pixel fonts break the Minecraft look but keep the layout intact.

## Restyling a single widget

Element handles expose `Frame`, so you can tweak one widget after creation:

```lua
local button = window:AddButton({ Name = "Danger" })
button.Frame.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
```

This only changes the background; bevels and text keep the theme colors.
