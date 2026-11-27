local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local MinecraftUI = {}
MinecraftUI.__index = MinecraftUI
MinecraftUI.Version = "1.0.0"

local Theme = {
    Font          = Enum.Font.Arcade,
    TextSize      = 15,
    SmallTextSize = 12,
    CaptionSize   = 12,
    Panel         = Color3.fromRGB(198, 198, 198),
    Slot          = Color3.fromRGB(139, 139, 139),
    Button        = Color3.fromRGB(139, 139, 139),
    ButtonHover   = Color3.fromRGB(163, 163, 190),
    On            = Color3.fromRGB(74, 134, 44),
    OnHover       = Color3.fromRGB(94, 160, 58),
    Text          = Color3.fromRGB(255, 255, 255),
    Muted         = Color3.fromRGB(225, 225, 225),
    Shadow        = Color3.fromRGB(60, 60, 60),
    BevelLight    = Color3.fromRGB(215, 215, 215),
    BevelDark     = Color3.fromRGB(80, 80, 80),
    Border        = Color3.fromRGB(35, 35, 35),
    Good          = Color3.fromRGB(90, 200, 70),
    Bad           = Color3.fromRGB(220, 70, 70),
    Idle          = Color3.fromRGB(110, 110, 110),
    Width         = 384,
    Padding       = 14,
    Gap           = 8,
    TitleHeight   = 30,
    FooterHeight  = 38,
    RowHeight     = 34,
    ToggleHeight  = 40,
    StatHeight    = 58,
    SectionHeight = 24,
    LabelHeight   = 18,
}

MinecraftUI.Theme = Theme

function MinecraftUI:SetTheme(overrides)
    for key, value in pairs(overrides or {}) do
        Theme[key] = value
    end
end

local function bevel(parent, light, dark, thickness)
    thickness = thickness or 2

    local top = Instance.new("Frame")
    top.BackgroundColor3 = light
    top.BorderSizePixel = 0
    top.Size = UDim2.new(1, 0, 0, thickness)
    top.Parent = parent

    local left = Instance.new("Frame")
    left.BackgroundColor3 = light
    left.BorderSizePixel = 0
    left.Position = UDim2.fromOffset(0, thickness)
    left.Size = UDim2.new(0, thickness, 1, -thickness * 2)
    left.Parent = parent

    local bottom = Instance.new("Frame")
    bottom.BackgroundColor3 = dark
    bottom.BorderSizePixel = 0
    bottom.Position = UDim2.new(0, 0, 1, -thickness)
    bottom.Size = UDim2.new(1, 0, 0, thickness)
    bottom.Parent = parent

    local right = Instance.new("Frame")
    right.BackgroundColor3 = dark
    right.BorderSizePixel = 0
    right.Position = UDim2.new(1, -thickness, thickness)
    right.Size = UDim2.new(0, thickness, 1, -thickness * 2)
    right.Parent = parent
end

local function newText(parent, text, textSize, position, size, align, color)
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Font = Theme.Font
    label.TextSize = textSize
    label.TextColor3 = color or Theme.Text
    label.Text = text or ""
    label.TextXAlignment = align or Enum.TextXAlignment.Center
    label.Position = position
    label.Size = size
    label.ZIndex = 3
    label.Parent = parent

    local shadow = label:Clone()
    shadow.TextColor3 = Theme.Shadow
    shadow.Position = position + UDim2.fromOffset(1, 1)
    shadow.ZIndex = 2
    shadow.Parent = parent

    return {
        main = label,
        shadow = shadow,
        set = function(str)
            label.Text = str
            shadow.Text = str
        end,
        setColor = function(value)
            label.TextColor3 = value
        end,
    }
end

local function getGuiParent()
    local ok, hui = pcall(function()
        return gethui and gethui()
    end)
    if ok and hui then
        return hui
    end

    local ok2, coreGui = pcall(function()
        return game:GetService("CoreGui")
    end)
    if ok2 and coreGui then
        return coreGui
    end

    return Players.LocalPlayer:WaitForChild("PlayerGui")
end

local Window = {}
Window.__index = Window

local Section = {}
Section.__index = Section

function MinecraftUI:CreateWindow(options)
    options = options or {}

    local player = Players.LocalPlayer
    if not player then
        repeat task.wait(0.1) until Players.LocalPlayer
        player = Players.LocalPlayer
    end

    local width = options.Width or Theme.Width
    local padding = Theme.Padding
    local guiParent = getGuiParent()
    local guiName = options.Name or "MinecraftUI"

    for _, child in ipairs(guiParent:GetChildren()) do
        if child.Name == guiName then
            child:Destroy()
        end
    end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = guiName
    screenGui.ResetOnSpawn = false
    screenGui.IgnoreGuiInset = true
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screenGui.DisplayOrder = options.DisplayOrder or 999

    local parentOk = pcall(function()
        screenGui.Parent = guiParent
    end)
    if not parentOk or not screenGui.Parent then
        screenGui.Parent = player:WaitForChild("PlayerGui")
    end

    local main = Instance.new("Frame")
    main.Name = "Main"
    main.BackgroundColor3 = Theme.Border
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    main.Size = UDim2.fromOffset(width, 160)
    main.Position = options.Position or UDim2.new(0.5, -width / 2, 0.3, 0)
    main.Parent = screenGui

    local panel = Instance.new("Frame")
    panel.Name = "Panel"
    panel.BackgroundColor3 = Theme.Panel
    panel.BorderSizePixel = 0
    panel.Position = UDim2.fromOffset(2, 2)
    panel.Size = UDim2.fromOffset(width - 4, 156)
    panel.Parent = main
    bevel(panel, Theme.BevelLight, Theme.BevelDark, 2)

    local titleBar = Instance.new("Frame")
    titleBar.Name = "TitleBar"
    titleBar.BackgroundColor3 = Theme.Slot
    titleBar.BorderSizePixel = 0
    titleBar.Position = UDim2.fromOffset(6, 6)
    titleBar.Size = UDim2.fromOffset(width - 12, Theme.TitleHeight)
    titleBar.Parent = panel
    bevel(titleBar, Theme.BevelLight, Theme.BevelDark, 2)

    local titleText = newText(
        titleBar,
        options.Title or "MinecraftUI",
        Theme.TextSize,
        UDim2.fromOffset(0, 0),
        UDim2.fromScale(1, 1)
    )

    local closeBtn = Instance.new("TextButton")
    closeBtn.Name = "Close"
    closeBtn.BackgroundColor3 = Theme.Button
    closeBtn.AutoButtonColor = false
    closeBtn.Text = ""
    closeBtn.BorderSizePixel = 0
    closeBtn.Position = UDim2.new(1, -26, 0, 4)
    closeBtn.Size = UDim2.fromOffset(22, 22)
    closeBtn.Parent = titleBar
    bevel(closeBtn, Theme.BevelLight, Theme.BevelDark, 2)
    newText(closeBtn, "X", 14, UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1))

    local content = Instance.new("Frame")
    content.Name = "Content"
    content.BackgroundTransparency = 1
    content.Position = UDim2.fromOffset(padding, 44)
    content.Size = UDim2.new(0, width - padding * 2, 0, 0)
    content.Parent = panel

    local footer = Instance.new("Frame")
    footer.Name = "Footer"
    footer.BackgroundColor3 = Theme.Slot
    footer.BorderSizePixel = 0
    footer.Parent = panel
    bevel(footer, Theme.BevelDark, Theme.BevelLight, 2)

    local dot = Instance.new("Frame")
    dot.Name = "StatusDot"
    dot.BackgroundColor3 = Theme.Idle
    dot.BorderSizePixel = 0
    dot.Position = UDim2.new(0, 12, 0.5, -4)
    dot.Size = UDim2.fromOffset(8, 8)
    dot.ZIndex = 3
    dot.Parent = footer

    local status = newText(
        footer,
        "Ready",
        Theme.SmallTextSize,
        UDim2.fromOffset(28, 0),
        UDim2.new(1, -40, 1, 0),
        Enum.TextXAlignment.Left
    )

    local self = setmetatable({
        ScreenGui = screenGui,
        Main = main,
        Panel = panel,
        Content = content,
        Footer = footer,
        Dot = dot,
        Status = status,
        Title = titleText,
        Width = width,
        _height = 0,
        _destroyed = false,
    }, Window)

    closeBtn.Activated:Connect(function()
        self:Destroy()
    end)

    self:_bindDrag(titleBar)
    self:_refresh()

    return self
end

function Window:_refresh()
    local padding = Theme.Padding
    local footerY = 44 + self._height + Theme.Gap
    local panelHeight = footerY + Theme.FooterHeight + 8

    self.Content.Size = UDim2.new(0, self.Width - padding * 2, 0, self._height)
    self.Footer.Position = UDim2.fromOffset(padding, footerY)
    self.Footer.Size = UDim2.fromOffset(self.Width - padding * 2, Theme.FooterHeight)
    self.Panel.Size = UDim2.fromOffset(self.Width - 4, panelHeight)
    self.Main.Size = UDim2.fromOffset(self.Width, panelHeight + 4)
end

function Window:_add(frame, height)
    if self._height > 0 then
        self._height = self._height + Theme.Gap
    end

    frame.Position = UDim2.fromOffset(0, self._height)
    frame.Size = UDim2.new(1, 0, 0, height)
    frame.Parent = self.Content

    self._height = self._height + height
    self:_refresh()

    return frame
end

function Window:_bindDrag(handle)
    local dragging = false
    local dragStart, startPos

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = self.Main.Position

            local conn
            conn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    conn:Disconnect()
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if not dragging then return end
        if not self.Main.Parent then
            dragging = false
            return
        end

        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            local delta = input.Position - dragStart
            self.Main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end

function Window:SetStatus(text, color)
    self.Status.set(tostring(text))
    self.Dot.BackgroundColor3 = color or Theme.Idle
end

function Window:SetTitle(text)
    self.Title.set(tostring(text))
end

function Window:SetVisible(visible)
    self.ScreenGui.Enabled = visible and true or false
end

function Window:Destroy()
    self._destroyed = true
    self.ScreenGui:Destroy()
end

function Window:AddSection(name)
    local frame = Instance.new("Frame")
    frame.BackgroundColor3 = Theme.Slot
    frame.BorderSizePixel = 0
    bevel(frame, Theme.BevelDark, Theme.BevelLight, 2)
    newText(
        frame,
        string.upper(name or "Section"),
        Theme.TextSize - 2,
        UDim2.fromOffset(0, 0),
        UDim2.fromScale(1, 1)
    )

    self:_add(frame, Theme.SectionHeight)

    return setmetatable({ _window = self }, Section)
end

function Window:AddLabel(text, color)
    local frame = Instance.new("Frame")
    frame.BackgroundTransparency = 1

    local label = newText(
        frame,
        text or "",
        Theme.SmallTextSize,
        UDim2.fromOffset(2, 0),
        UDim2.fromScale(1, 1),
        Enum.TextXAlignment.Left,
        color
    )

    self:_add(frame, Theme.LabelHeight)

    local object = { Frame = frame }

    function object:Set(value)
        label.set(tostring(value))
    end

    function object:SetColor(value)
        label.setColor(value)
    end

    function object:Destroy()
        frame:Destroy()
    end

    return object
end

function Window:AddButton(options)
    options = options or {}

    local frame = Instance.new("TextButton")
    frame.BackgroundColor3 = Theme.Button
    frame.AutoButtonColor = false
    frame.Text = ""
    frame.BorderSizePixel = 0
    bevel(frame, Theme.BevelLight, Theme.BevelDark, 2)

    local label = newText(
        frame,
        options.Name or "Button",
        Theme.TextSize,
        UDim2.fromOffset(0, 0),
        UDim2.fromScale(1, 1)
    )

    local enabled = true

    frame.MouseEnter:Connect(function()
        if enabled then
            frame.BackgroundColor3 = Theme.ButtonHover
        end
    end)

    frame.MouseLeave:Connect(function()
        frame.BackgroundColor3 = enabled and Theme.Button or Theme.Slot
    end)

    frame.Activated:Connect(function()
        if enabled and options.Callback then
            options.Callback()
        end
    end)

    self:_add(frame, options.Height or Theme.RowHeight)

    local object = { Frame = frame }

    function object:SetText(value)
        label.set(tostring(value))
    end

    function object:SetEnabled(value)
        enabled = value and true or false
        frame.BackgroundColor3 = enabled and Theme.Button or Theme.Slot
        label.setColor(enabled and Theme.Text or Theme.Muted)
    end

    function object:Destroy()
        frame:Destroy()
    end

    return object
end

function Window:AddToggle(options)
    options = options or {}

    local state = options.Default and true or false

    local frame = Instance.new("TextButton")
    frame.BackgroundColor3 = Theme.Button
    frame.AutoButtonColor = false
    frame.Text = ""
    frame.BorderSizePixel = 0
    bevel(frame, Theme.BevelLight, Theme.BevelDark, 2)

    local label = newText(
        frame,
        "",
        Theme.TextSize,
        UDim2.fromOffset(0, 0),
        UDim2.fromScale(1, 1)
    )

    local function render()
        label.set(string.format("%s: %s", options.Name or "Toggle", state and "ON" or "OFF"))
        frame.BackgroundColor3 = state and Theme.On or Theme.Button
    end

    frame.MouseEnter:Connect(function()
        frame.BackgroundColor3 = state and Theme.OnHover or Theme.ButtonHover
    end)

    frame.MouseLeave:Connect(render)

    frame.Activated:Connect(function()
        state = not state
        render()
        if options.Callback then
            options.Callback(state)
        end
    end)

    render()
    self:_add(frame, options.Height or Theme.ToggleHeight)

    local object = { Frame = frame }

    function object:Get()
        return state
    end

    function object:Set(value, silent)
        state = value and true or false
        render()
        if not silent and options.Callback then
            options.Callback(state)
        end
    end

    function object:Destroy()
        frame:Destroy()
    end

    return object
end

function Window:AddSlider(options)
    options = options or {}

    local min = options.Min or 0
    local max = options.Max or 100
    local step = options.Step or 1
    local suffix = options.Suffix or ""
    local value = math.clamp(options.Default or min, min, max)

    local frame = Instance.new("TextButton")
    frame.BackgroundColor3 = Theme.Button
    frame.AutoButtonColor = false
    frame.Text = ""
    frame.BorderSizePixel = 0
    frame.ClipsDescendants = true
    bevel(frame, Theme.BevelLight, Theme.BevelDark, 2)

    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = Theme.On
    fill.BorderSizePixel = 0
    fill.ZIndex = 0
    fill.Parent = frame

    local label = newText(
        frame,
        "",
        Theme.TextSize,
        UDim2.fromOffset(0, 0),
        UDim2.fromScale(1, 1)
    )

    local function decimals()
        if step >= 1 then return 0 end
        if step >= 0.1 then return 1 end
        return 2
    end

    local function format(v)
        if options.Format then
            return options.Format(v)
        end
        return string.format("%." .. decimals() .. "f%s", v, suffix)
    end

    local function render()
        label.set(string.format("%s: %s", options.Name or "Slider", format(value)))
        local percent = (max > min) and ((value - min) / (max - min)) or 0
        fill.Size = UDim2.new(percent, 0, 1, 0)
    end

    local function setFromX(x)
        local absX = frame.AbsolutePosition.X
        local absW = frame.AbsoluteSize.X
        if absW <= 0 then return end

        local percent = math.clamp((x - absX) / absW, 0, 1)
        local raw = min + (max - min) * percent

        if step > 0 then
            raw = math.floor((raw - min) / step + 0.5) * step + min
        end

        value = math.clamp(raw, min, max)
        render()

        if options.Callback then
            options.Callback(value)
        end
    end

    local dragging = false

    local connBegin = frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromX(input.Position.X)
        end
    end)

    local connChanged = UserInputService.InputChanged:Connect(function(input)
        if not dragging then return end
        if not frame.Parent then
            dragging = false
            return
        end

        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            setFromX(input.Position.X)
        end
    end)

    local connEnded = UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    frame.MouseEnter:Connect(function()
        frame.BackgroundColor3 = Theme.ButtonHover
    end)

    frame.MouseLeave:Connect(function()
        frame.BackgroundColor3 = Theme.Button
    end)

    render()
    self:_add(frame, options.Height or Theme.RowHeight)

    local object = { Frame = frame }

    function object:Get()
        return value
    end

    function object:Set(newValue, silent)
        value = math.clamp(newValue, min, max)
        render()
        if not silent and options.Callback then
            options.Callback(value)
        end
    end

    function object:Destroy()
        connBegin:Disconnect()
        connChanged:Disconnect()
        connEnded:Disconnect()
        frame:Destroy()
    end

    return object
end

function Window:AddStatRow(defs)
    defs = defs or {}

    local frame = Instance.new("Frame")
    frame.BackgroundTransparency = 1

    local count = #defs
    if count == 0 then
        self:_add(frame, 0)
        return {}
    end

    local gap = Theme.Gap
    local contentWidth = self.Width - Theme.Padding * 2
    local tileWidth = (contentWidth - gap * (count - 1)) / count
    local row = {}

    for index, def in ipairs(defs) do
        local tile = Instance.new("Frame")
        tile.BackgroundColor3 = Theme.Slot
        tile.BorderSizePixel = 0
        tile.Position = UDim2.fromOffset((index - 1) * (tileWidth + gap), 0)
        tile.Size = UDim2.fromOffset(tileWidth, Theme.StatHeight)
        tile.Parent = frame
        bevel(tile, Theme.BevelDark, Theme.BevelLight, 2)

        local value = newText(
            tile,
            def.Value or "0",
            18,
            UDim2.fromOffset(0, 8),
            UDim2.new(1, 0, 0, 24)
        )

        newText(
            tile,
            string.upper(def.Name or ""),
            Theme.CaptionSize,
            UDim2.fromOffset(0, 32),
            UDim2.new(1, 0, 0, 16),
            nil,
            Theme.Muted
        )

        local handle = {}

        function handle:Set(newValue)
            value.set(tostring(newValue))
        end

        function handle:SetColor(color)
            value.setColor(color)
        end

        row[index] = handle
        if def.Key then
            row[def.Key] = handle
        end
    end

    self:_add(frame, Theme.StatHeight)

    return row
end

function Section:AddButton(options)
    return self._window:AddButton(options)
end

function Section:AddToggle(options)
    return self._window:AddToggle(options)
end

function Section:AddSlider(options)
    return self._window:AddSlider(options)
end

function Section:AddLabel(text, color)
    return self._window:AddLabel(text, color)
end

function Section:AddStatRow(defs)
    return self._window:AddStatRow(defs)
end

return MinecraftUI
