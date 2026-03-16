-- Loading Screen Minimal | UnAlive Hub
-- Infinite loading, stops at 98.7% with randomized speed

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

pcall(function()
if CoreGui:FindFirstChild("LoadingScreenMin") then
CoreGui.LoadingScreenMin:Destroy()
end
end)

pcall(function()
if LocalPlayer.PlayerGui:FindFirstChild("LoadingScreenMin") then
LocalPlayer.PlayerGui.LoadingScreenMin:Destroy()
end
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LoadingScreenMin"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999999
ScreenGui.Parent = CoreGui

local Background = Instance.new("Frame")
Background.Size = UDim2.new(1,0,1,0)
Background.BackgroundColor3 = Color3.fromRGB(8,8,8)
Background.BorderSizePixel = 0
Background.Parent = ScreenGui

for i=1,20 do
local h = Instance.new("Frame")
h.Size = UDim2.new(1,0,0,1)
h.Position = UDim2.new(0,0,i/20,0)
h.BackgroundColor3 = Color3.fromRGB(255,255,255)
h.BackgroundTransparency = .97
h.BorderSizePixel = 0
h.Parent = Background

local v = Instance.new("Frame")
v.Size = UDim2.new(0,1,1,0)
v.Position = UDim2.new(i/20,0,0,0)
v.BackgroundColor3 = Color3.fromRGB(255,255,255)
v.BackgroundTransparency = .97
v.BorderSizePixel = 0
v.Parent = Background
end

local Wrapper = Instance.new("Frame")
Wrapper.Size = UDim2.new(0,480,0,500)
Wrapper.Position = UDim2.new(.5,-240,.5,-250)
Wrapper.BackgroundTransparency = 1
Wrapper.Parent = Background

local RingOuter = Instance.new("Frame")
RingOuter.Size = UDim2.new(0,84,0,84)
RingOuter.Position = UDim2.new(.5,-42,0,0)
RingOuter.BackgroundColor3 = Color3.fromRGB(255,255,255)
RingOuter.BackgroundTransparency = .85
RingOuter.BorderSizePixel = 0
RingOuter.Parent = Wrapper
Instance.new("UICorner",RingOuter).CornerRadius = UDim.new(1,0)

local RingInner = Instance.new("Frame")
RingInner.Size = UDim2.new(0,76,0,76)
RingInner.Position = UDim2.new(.5,-38,0,4)
RingInner.BackgroundColor3 = Color3.fromRGB(8,8,8)
RingInner.BorderSizePixel = 0
RingInner.Parent = Wrapper
Instance.new("UICorner",RingInner).CornerRadius = UDim.new(1,0)

local Avatar = Instance.new("ImageLabel")
Avatar.Size = UDim2.new(0,72,0,72)
Avatar.Position = UDim2.new(.5,-36,0,6)
Avatar.BackgroundTransparency = 1
Avatar.Image = string.format(
"https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=150&height=150&format=png",
LocalPlayer.UserId
)
Avatar.Parent = Wrapper
Instance.new("UICorner",Avatar).CornerRadius = UDim.new(1,0)

task.spawn(function()
while ScreenGui.Parent do
TweenService:Create(RingOuter,TweenInfo.new(1.5,Enum.EasingStyle.Sine),{
BackgroundTransparency = .6
}):Play()
task.wait(1.5)
TweenService:Create(RingOuter,TweenInfo.new(1.5,Enum.EasingStyle.Sine),{
BackgroundTransparency = .88
}):Play()
task.wait(1.5)
end
end)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,34)
Title.Position = UDim2.new(0,0,0,96)
Title.BackgroundTransparency = 1
Title.Text = "UNALIVE HUB"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.TextSize = 24
Title.Font = Enum.Font.GothamBold
Title.Parent = Wrapper

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1,0,0,20)
Subtitle.Position = UDim2.new(0,0,0,130)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "LOADING SCRIPT"
Subtitle.TextColor3 = Color3.fromRGB(255,255,255)
Subtitle.TextTransparency = .7
Subtitle.TextSize = 11
Subtitle.Font = Enum.Font.GothamBold
Subtitle.Parent = Wrapper

local DivTop = Instance.new("Frame")
DivTop.Size = UDim2.new(1,0,0,1)
DivTop.Position = UDim2.new(0,0,0,160)
DivTop.BackgroundColor3 = Color3.fromRGB(255,255,255)
DivTop.BackgroundTransparency = .93
DivTop.BorderSizePixel = 0
DivTop.Parent = Wrapper

local LogFrame = Instance.new("Frame")
LogFrame.Size = UDim2.new(1,0,0,170)
LogFrame.Position = UDim2.new(0,0,0,166)
LogFrame.BackgroundTransparency = 1
LogFrame.ClipsDescendants = true
LogFrame.Parent = Wrapper

local Layout = Instance.new("UIListLayout",LogFrame)
Layout.Padding = UDim.new(0,5)
Layout.VerticalAlignment = Enum.VerticalAlignment.Bottom

local logLines = {}
local logIndex = 0

-- REALISTIC MODULE LIST
local modules = {
"RuntimeEnvironment","SecurityLayer","CoreBootstrap","VirtualFilesystem",
"MemoryManager","UIFramework","UIRenderer","AnimationEngine",
"NotificationService","ConfigManager","ScriptLoader","ModuleRegistry",
"ExecutorBridge","RuntimeGuard","ScriptSandbox","RemoteConnector",
"ExecutionScheduler","LoaderInterface","NetworkAdapter","RequestHandler",
"ScriptCache","AssetLoader","ResourceManager","EventDispatcher",
"TaskScheduler","AsyncHandler","ModuleResolver","DependencyTracker",
"MemoryOptimizer","ScriptCompiler","BytecodeLoader","VirtualMachine",
"RuntimeHooks","HookManager","SignalRouter","SecurityFilter",
"IntegrityMonitor","ExecutionLimiter","GarbageCollector","RenderPipeline",
"WindowManager","LayoutEngine","FontRenderer","IconManager",
"TextureLoader","InputManager","MouseHandler","KeyboardHandler",
"TouchHandler","GestureRecognizer","NotificationRenderer",
"OverlaySystem","StatusBar","LoadingAnimator","ProgressTracker",
"ScriptExecutor","ScriptValidator","EnvironmentBuilder","GlobalInjector",
"LocalExecutor","ScriptQueue","ScriptHistory","CrashHandler",
"ErrorReporter","LogWriter","DebugConsole","PerformanceTracker",
"FrameLimiter","EventProfiler","ResourceProfiler","ModuleProfiler",
"AssetCache","TextureCache","FontCache","ResourceCleaner",
"MemoryBalancer","RuntimeWatcher","ExecutionContext","ContextBridge",
"ThreadManager","CoroutineHandler","JobDispatcher","TaskWorker",
"EventListener","EventEmitter","EventQueue","DataSerializer",
"DataDeserializer","PacketBuilder","PacketParser","NetworkSecurity",
"ConnectionGuard","EndpointResolver","DNSHandler","HTTPAdapter",
"HTTPSAdapter","RequestQueue","ResponseParser","SessionManager",
"TokenHandler","PermissionChecker","SandboxLayer","IsolationManager",
"HookProtection","RuntimeShield","ExecutionFirewall","LoaderSecurity",
"EnvironmentScanner","IntegrityScanner","ModuleVerifier","SignatureValidator",
"RuntimeValidator","UpdateChecker","VersionManager","PatchLoader",
"HotReloadSystem","LiveReloadBridge","ResourceUpdater","DependencyUpdater",
"ScriptUpdater","ThemeManager","ThemeLoader","ColorManager",
"StyleApplier","LayoutManager","WindowAnimator","BlurRenderer",
"ShadowRenderer","BorderRenderer","GradientRenderer","TooltipManager",
"MenuManager","ButtonController","ToggleController","SliderController",
"DropdownController","InputController","ScrollController","TabController",
"PanelManager","PageController","SectionManager","WidgetFactory",
"WidgetRenderer","WidgetUpdater","WidgetEventRouter","AnimationScheduler",
"TweenController","FrameAnimator","StateController","StateSynchronizer",
"StateValidator","RuntimeInitializer","RuntimeVerifier","RuntimeController"
}

local function typeText(label,text)
label.Text = ""
for i=1,#text do
label.Text = text:sub(1,i)
task.wait(0.005)
end
end

local function addLog(msg,color)
logIndex += 1
local line = Instance.new("TextLabel")
line.Size = UDim2.new(1,0,0,16)
line.BackgroundTransparency = 1
line.TextColor3 = color
line.TextSize = 11
line.Font = Enum.Font.Code
line.TextXAlignment = Enum.TextXAlignment.Left
line.LayoutOrder = logIndex
line.Parent = LogFrame

task.spawn(function()
typeText(line,msg)
end)

table.insert(logLines,line)

if #logLines > 9 then
logLines[1]:Destroy()
table.remove(logLines,1)
end
end

-- GENERATE 210 LOGS
task.spawn(function()
while ScreenGui.Parent do
local mod = modules[math.random(1,#modules)]
local txt = "> Loading module: "..mod
local col = Color3.fromRGB(160,160,160)

task.wait(math.random(5,14)*0.1)
addLog(txt,col)
end
end)

local ProgressTrack = Instance.new("Frame")
ProgressTrack.Size = UDim2.new(1,-60,0,2)
ProgressTrack.Position = UDim2.new(0,0,0,363)
ProgressTrack.BackgroundColor3 = Color3.fromRGB(255,255,255)
ProgressTrack.BackgroundTransparency = .9
ProgressTrack.BorderSizePixel = 0
ProgressTrack.Parent = Wrapper

local ProgressFill = Instance.new("Frame")
ProgressFill.Size = UDim2.new(0,0,1,0)
ProgressFill.BackgroundColor3 = Color3.fromRGB(255,255,255)
ProgressFill.BorderSizePixel = 0
ProgressFill.Parent = ProgressTrack

local ProgressPct = Instance.new("TextLabel")
ProgressPct.Size = UDim2.new(0,55,0,20)
ProgressPct.Position = UDim2.new(1,-55,0,356)
ProgressPct.BackgroundTransparency = 1
ProgressPct.Text = "0.0%"
ProgressPct.TextColor3 = Color3.fromRGB(255,255,255)
ProgressPct.TextSize = 12
ProgressPct.Font = Enum.Font.Code
ProgressPct.TextXAlignment = Enum.TextXAlignment.Right
ProgressPct.Parent = Wrapper

local ProgressLabel = Instance.new("TextLabel")
ProgressLabel.Size = UDim2.new(1,0,0,18)
ProgressLabel.Position = UDim2.new(0,0,0,372)
ProgressLabel.BackgroundTransparency = 1
ProgressLabel.Text = "Initializing..."
ProgressLabel.TextColor3 = Color3.fromRGB(255,255,255)
ProgressLabel.TextSize = 11
ProgressLabel.Font = Enum.Font.Code
ProgressLabel.TextXAlignment = Enum.TextXAlignment.Left
ProgressLabel.Parent = Wrapper

local progress = 0
while progress < 98.7 do
progress += math.random(1,4)*0.05
TweenService:Create(ProgressFill,TweenInfo.new(0.1),{
Size = UDim2.new(progress/100,0,1,0)
}):Play()
ProgressPct.Text = string.format("%.1f%%",progress)
task.wait(math.random(2,6)*0.05)
end

ProgressPct.Text = "98.7%"
ProgressLabel.Text = "Waiting for response..."

print("[UnAlive Hub] Stuck at 98.7%")
