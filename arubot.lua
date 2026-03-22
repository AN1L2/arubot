local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- [[ 🎵 BACKGROUND MUSIC SETUP ]]
local bgMusic = Instance.new("Sound")
bgMusic.Name = "AnilHubMusic"
bgMusic.SoundId = "rbxassetid://112355709978731"
bgMusic.Volume = 0.6
bgMusic.Looped = true
bgMusic.Parent = game:GetService("SoundService")
bgMusic:Play()

-- [[ GUI SETUP ]]
local gui = Instance.new("ScreenGui")
gui.Name = "AnilTutorialSystem"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.Parent = PlayerGui

local box = Instance.new("Frame")
box.Size = UDim2.new(0, 550, 0, 320)
box.Position = UDim2.new(0.5, -275, 0.5, -160)
box.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
box.BorderSizePixel = 0
box.Parent = gui

local gradient = Instance.new("UIGradient", box)
gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(120, 0, 0)), 
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 0, 40))
}
gradient.Rotation = 45

local corner = Instance.new("UICorner", box)
corner.CornerRadius = UDim.new(0, 15)

-- Title
local title = Instance.new("TextLabel", box)
title.Size = UDim2.new(1, 0, 0.2, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.Text = "👑 SIR ANIL BOT SYSTEM 👑"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 24

local titleStroke = Instance.new("UIStroke", title)
titleStroke.Color = Color3.fromRGB(255, 255, 255)
titleStroke.Thickness = 2

-- Content Area
local label = Instance.new("TextLabel", box)
label.Size = UDim2.new(0.85, 0, 0.45, 0)
label.Position = UDim2.new(0.075, 0, 0.25, 0)
label.BackgroundTransparency = 1
label.Font = Enum.Font.GothamMedium
label.TextColor3 = Color3.fromRGB(230, 230, 230)
label.TextSize = 19
label.TextWrapped = true
label.RichText = true
label.Text = ""

-- [[ TUTORIAL LINES ]]
local lines = {
    "👋 <b>Welcome!</b>\nHello everyone, and welcome to the <b>Sir Anil Bot Script</b>. Please follow this tutorial to learn how to master your bot.",
    "📱 <b>Step 1: Create your Bot</b>\nFirstly, create a bot account. You can use a second phone or a <b>Clone App</b> to run multiple accounts at once.",
    "⚙️ <b>Step 2: Execution</b>\nRun the <b>Anil Bot Script</b> ONLY on your bot account. Your main account does not need to run the script.",
    "👑 <b>Step 3: Setting Master</b>\nAfter running the script on the bot, set the 'Master' to your main account username via the GUI or commands.",
    "💬 <b>Step 4: Checking Commands</b>\nOnce the master is set, your bot will follow your chat orders. Type <b>!cmds</b> in the chat to see all available triggers.",
    "🔥 <b>The Command List: Part 1</b>\n<b>!ro</b> (Hater Name), <b>!stop</b>, <b>!fly</b>/<b>!unfly</b>, <b>!sit</b>, <b>!nosit</b>, <b>!bang</b>/<b>!unbang</b>, <b>!headsit</b>/<b>!unheadsit</b>.",
    "⚡ <b>The Command List: Part 2</b>\n<b>!rejoin</b>, <b>!delay</b> (Number), <b>!follow</b>/<b>!unfollow</b>, <b>!spin</b>/<b>!unspin</b>, <b>!say</b> (Text), and <b>!cmds</b>.",
    "🎯 <b>Pro Tip:</b>\nCommands like <i>Fly, Bang, Headsit,</i> and <i>Follow</i> only require the <b>first 2-3 letters</b> of a username to work. Write them correctly!",
    "🫡 <b>Ready to Rule?</b>\nThe tutorial is complete. Press <b>START SYSTEM</b> to initiate the Demon System. Enjoy!"
}

local currentSlide = 1
local typing = false

-- [[ NAVIGATION BUTTONS ]]
local function createBtn(text, pos, color)
    local btn = Instance.new("TextButton", box)
    btn.Size = UDim2.new(0, 130, 0, 40)
    btn.Position = pos
    btn.BackgroundColor3 = color
    btn.Text = text
    btn.Font = Enum.Font.GothamBold
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextSize = 14
    Instance.new("UICorner", btn)
    return btn
end

local backBtn = createBtn("< BACK", UDim2.new(0.08, 0, 0.8, 0), Color3.fromRGB(60, 60, 60))
local nextBtn = createBtn("NEXT >", UDim2.new(0.68, 0, 0.8, 0), Color3.fromRGB(45, 0, 90))
local startBtn = createBtn("START SYSTEM", UDim2.new(0.38, 0, 0.8, 0), Color3.fromRGB(0, 150, 0))
startBtn.Visible = false

local function updateSlide()
    typing = false
    task.wait(0.05)
    backBtn.Visible = (currentSlide > 1)
    if currentSlide == #lines then
        nextBtn.Visible = false
        startBtn.Visible = true
    else
        nextBtn.Visible = true
        startBtn.Visible = false
    end
    
    local txt = lines[currentSlide]
    typing = true
    label.Text = ""
    for i = 1, #txt do
        if not typing then break end
        label.Text = txt:sub(1, i)
        if txt:sub(i,i) == ">" then task.wait() else task.wait(0.02) end
    end
end

nextBtn.MouseButton1Click:Connect(function()
    if currentSlide < #lines then currentSlide = currentSlide + 1 updateSlide() end
end)

backBtn.MouseButton1Click:Connect(function()
    if currentSlide > 1 then currentSlide = currentSlide - 1 updateSlide() end
end)

-- [[ FINAL EXECUTION ]]
startBtn.MouseButton1Click:Connect(function()
    startBtn.Text = "RUNNING..."
    
    -- Fade out music and UI
    TweenService:Create(bgMusic, TweenInfo.new(1), {Volume = 0}):Play()
    TweenService:Create(box, TweenInfo.new(0.4), {BackgroundTransparency = 1, Size = UDim2.new(0,0,0,0)}):Play()
    
    task.wait(0.4)
    bgMusic:Stop()
    bgMusic:Destroy()
    gui:Destroy()
    
    -- Direct Loadstring Execute
    loadstring(game:HttpGet("https://raw.githubusercontent.com/AN1L2/anil-bot/refs/heads/main/newbot.lua"))()
end)

updateSlide()

-- Rainbow Pulse Title
RunService.Heartbeat:Connect(function()
    titleStroke.Color = Color3.fromHSV(tick() % 5 / 5, 0.8, 1)
end)
