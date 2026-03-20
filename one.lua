-- Dịch vụ cần thiết
local RunService = gameGetService(RunService)
local Players = gameGetService(Players)
local LocalPlayer = Players.LocalPlayer

-- Tạo GUI
local screenGui = Instance.new(ScreenGui)
local textLabel = Instance.new(TextLabel)

-- Gắn GUI vào game
screenGui.Parent = game.CoreGui

-- Cấu hình TextLabel
textLabel.Parent = screenGui
textLabel.Size = UDim2.new(0, 300, 0, 50) -- Kích thước chữ vừa phải
textLabel.Position = UDim2.new(0, 10, 0, 10) -- Góc trên cùng bên trái
textLabel.Font = Enum.Font.FredokaOne -- Font đẹp
textLabel.TextScaled = true -- Tự động scale chữ
textLabel.BackgroundTransparency = 1 -- Không có nền
textLabel.TextStrokeTransparency = 0 -- Viền chữ để dễ đọc hơn

-- Tạo hiệu ứng màu cầu vồng
local function rainbowColor()
    local hue = 0
    while true do
        hue = hue + 0.01
        if hue  1 then hue = 0 end
        textLabel.TextColor3 = Color3.fromHSV(hue, 1, 1) -- Cầu vồng
        RunService.RenderSteppedWait()
    end
end

-- Cập nhật FPS và hiển thị tên người chơi
local frameCount = 0
local lastUpdate = tick()

RunService.RenderSteppedConnect(function()
    frameCount = frameCount + 1
    local now = tick()

    if now - lastUpdate = 1 then
        local fps = frameCount  (now - lastUpdate)
        frameCount = 0
        lastUpdate = now

        -- Hiển thị tên người chơi và FPS
        local userName = LocalPlayer.Name
        textLabel.Text = string.format(%s, FPS %d, userName, math.floor(fps))
    end
end)

-- Chạy hiệu ứng màu cầu vồng
spawn(rainbowColor)