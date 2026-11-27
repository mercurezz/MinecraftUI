# API Reference

All calls use `:` (colon) syntax.

```lua
local MinecraftUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/mercurezz/MinecraftUI/main/init.lua"))()
```

---

## MinecraftUI

### `MinecraftUI:CreateWindow(options)`

Creates a window and returns it.

| Field | Type | Default | Description |
| --- | --- | --- | --- |
| `Title` | string | `"MinecraftUI"` | Text in the title bar |
| `Name` | string | `"MinecraftUI"` | ScreenGui name; re-running destroys the previous one with the same name |
| `Width` | number | `384` | Window width in pixels |
| `Position` | UDim2 | centered, 30% down | Initial position |
| `DisplayOrder` | number | `999` | ScreenGui display order |

### `MinecraftUI:SetTheme(overrides)`

Merges a table into the theme. See [THEMING.md](THEMING.md). Applies to elements created after the call.

### `MinecraftUI.Theme`

The live theme table. Read colors from it anywhere:

```lua
window:SetStatus("Running", MinecraftUI.Theme.Good)
```

### `MinecraftUI.Version`

Version string.

---

## Window

| Member | Type | Description |
| --- | --- | --- |
| `ScreenGui` | ScreenGui | The root GUI object |
| `Main` | Frame | Outer window frame |
| `Panel` | Frame | Inner beveled panel |
| `Content` | Frame | Container that holds elements |
| `Footer` | Frame | Status bar |
| `Width` | number | Window width |

### `Window:AddSection(name)`

Adds a beveled section header and returns a **Section** whose `Add*` methods forward to the window.

```lua
local section = window:AddSection("Main")
```

### `Window:AddLabel(text, color?)`

Returns a **Label**.

```lua
local label = window:AddLabel("Hello", Color3.fromRGB(255, 255, 255))
```

### `Window:AddButton(options)`

Returns a **Button**.

| Field | Type | Default | Description |
| --- | --- | --- | --- |
| `Name` | string | `"Button"` | Button text |
| `Callback` | function | — | Runs on click |
| `Height` | number | `34` | Row height |

```lua
local button = window:AddButton({
    Name = "Click me",
    Callback = function() print("clicked") end,
})
```

### `Window:AddToggle(options)`

Returns a **Toggle**. Renders as a full-width Minecraft button reading `Name: ON` / `Name: OFF`, green while on.

| Field | Type | Default | Description |
| --- | --- | --- | --- |
| `Name` | string | `"Toggle"` | Label |
| `Default` | boolean | `false` | Initial state |
| `Callback` | function | — | Runs with the new boolean |
| `Height` | number | `40` | Row height |

```lua
local toggle = window:AddToggle({
    Name = "Auto Farm",
    Default = false,
    Callback = function(state) print(state) end,
})
```

### `Window:AddSlider(options)`

Returns a **Slider**.

| Field | Type | Default | Description |
| --- | --- | --- | --- |
| `Name` | string | `"Slider"` | Label |
| `Min` | number | `0` | Minimum value |
| `Max` | number | `100` | Maximum value |
| `Step` | number | `1` | Snap interval |
| `Default` | number | `Min` | Initial value |
| `Suffix` | string | `""` | Appended in the label, e.g. `"s"` |
| `Format` | function | — | Custom `function(value) -> string` |
| `Callback` | function | — | Runs with the new number while dragging |
| `Height` | number | `34` | Row height |

```lua
local slider = window:AddSlider({
    Name = "Speed",
    Min = 0,
    Max = 100,
    Step = 1,
    Default = 50,
    Callback = function(value) print(value) end,
})
```

### `Window:AddStatRow(defs)`

Adds a row of inset stat tiles and returns a **StatRow**.

Each entry: `{ Name = "Coins", Key = "coins", Value = "0" }`. `Key` is optional and lets you address the tile by name; indices always work too.

```lua
local stats = window:AddStatRow({
    { Name = "Coins", Key = "coins", Value = "0" },
    { Name = "Level", Key = "level", Value = "1" },
    { Name = "Rate",  Key = "rate",  Value = "0.10s" },
})

stats.coins:Set("5")
stats[2]:Set("17")
```

### `Window:SetStatus(text, color?)`

Updates the footer text and the LED dot color.

```lua
window:SetStatus("Loaded", MinecraftUI.Theme.Good)
window:SetStatus("Error", MinecraftUI.Theme.Bad)
window:SetStatus("Idle", MinecraftUI.Theme.Idle)
```

### `Window:SetTitle(text)`

Changes the title bar text, so one window can be renamed at any point.

```lua
window:SetTitle("Your Hub | Settings")
```

### `Window:SetVisible(visible)`

Shows or hides the whole window without destroying it.

### `Window:Destroy()`

Destroys the ScreenGui and every element inside it.

---

## Section

Returned by `Window:AddSection`. Exposes the same adders, so `section:AddToggle(...)` is identical to `window:AddToggle(...)`.

`AddLabel`, `AddButton`, `AddToggle`, `AddSlider`, `AddStatRow`.

---

## Element handles

### Label

| Method | Description |
| --- | --- |
| `label:Set(text)` | Change text |
| `label:SetColor(color)` | Change text color |
| `label:Destroy()` | Remove the element |
| `label.Frame` | Underlying Frame |

### Button

| Method | Description |
| --- | --- |
| `button:SetText(text)` | Change the label |
| `button:SetEnabled(bool)` | Enable/disable clicks |
| `button:Destroy()` | Remove the element |
| `button.Frame` | Underlying TextButton |

### Toggle

| Method | Description |
| --- | --- |
| `toggle:Get()` | Current state |
| `toggle:Set(bool, silent?)` | Set state; `silent` skips the callback |
| `toggle:Destroy()` | Remove the element |
| `toggle.Frame` | Underlying TextButton |

### Slider

| Method | Description |
| --- | --- |
| `slider:Get()` | Current value |
| `slider:Set(number, silent?)` | Set value; `silent` skips the callback |
| `slider:Destroy()` | Remove the element |
| `slider.Frame` | Underlying TextButton |

### Stat handle

| Method | Description |
| --- | --- |
| `stat:Set(value)` | Set the big number (converted with `tostring`) |
| `stat:SetColor(color)` | Change the number color |

---

## Layout notes

- Window height is recalculated every time an element is added, so you never set it manually.
- Element width always matches the content area (`Width - 2 * Padding`).
- Removing an element does not reflow the window; recreate the window if you need a tighter layout.
