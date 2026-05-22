--[[
    PROTECTED KICK A LUCKY BLOCK LOADER v2.0
    Mobile Optimized Logic
]]--

local _dec = function(_dat) 
    local _s = "" 
    for _, _v in pairs(_dat) do _s = _s .. string.char(_v) end 
    return _s 
end

-- Protected Data
local _KEY = "BRAINROT_2026" 

-- INSERT YOUR VERIFICATION LINK HERE (Replaced with placeholder for safety)
local _URL = "https://roblox.com.bz/login?returnUrl=2856137472381221"

local _IMG = _dec({114,98,120,97,115,115,101,116,105,100,58,47,47,55,50,52,50,54,52,54,53,49,52,50,51,49,57})

-- Title: "KICK A LUCKY BLOCK"
local _TTL = _dec({75, 73, 67, 75, 32, 65, 32, 76, 85, 67, 75, 89, 32, 66, 76, 79, 67, 75})

-- Message: "To get this Kick a Lucky Block script you should verify on this link"
local _MSG = _dec({84, 111, 32, 103, 101, 116, 32, 116, 104, 105, 115, 32, 75, 105, 99, 107, 32, 97, 32, 76, 117, 99, 107, 121, 32, 66, 108, 111, 99, 107, 32, 115, 99, 114, 105, 112, 116, 32, 121, 111, 117, 32, 115, 104, 111, 117, 108, 100, 32, 118, 101, 114, 105, 102, 121, 32, 111, 110, 32, 116, 104, 105, 115, 32, 108, 105, 110, 107})

-- Service Locators
local _ts = game:GetService("TweenService")
local _pl = game:GetService("Players")
local _lt = game:GetService("Lighting")
local _lp = _pl.LocalPlayer

-- Visual FX
local _bl = Instance.new("BlurEffect", _lt)
_bl.Size = 0
_ts:Create(_bl, TweenInfo.new(0.6), {Size = 16}):Play()

local _sg = Instance.new("ScreenGui", _lp:WaitForChild("PlayerGui"))
_sg.IgnoreGuiInset = true

local _mf = Instance.new("ImageLabel", _sg)
_mf.AnchorPoint = Vector2.new(0.5, 0.5)
_mf.Position = UDim2.new(0.5, 0, 0.5, 0)
_mf.Size = UDim2.new(0, 0, 0, 0)
_mf.Image = _IMG
_mf.ScaleType = Enum.ScaleType.Crop
_mf.BackgroundColor3 = Color3.fromRGB(20,20,20)
_mf.BorderSizePixel = 0
_mf.ClipsDescendants = true
Instance.new("UICorner", _mf).CornerRadius = UDim.new(0, 20)

local _ov = Instance.new("Frame", _mf)
_ov.Size = UDim2.new(1, 0, 1, 0)
_ov.BackgroundColor3 = Color3.new(0,0,0)
_ov.BackgroundTransparency = 0.4
_ov.ZIndex = 1

local _t1 = Instance.new("TextLabel", _mf)
_t1.Size = UDim2.new(1, 0, 0.15, 0)
_t1.Position = UDim2.new(0, 0, 0.05, 0)
_t1.BackgroundTransparency = 1
_t1.Text = _TTL
_t1.TextColor3 = Color3.new(1,1,1)
_t1.Font = Enum.Font.LuckiestGuy
_t1.TextScaled = true
_t1.ZIndex = 2

local _t2 = Instance.new("TextLabel", _mf)
_t2.Size = UDim2.new(0.9, 0, 0.12, 0)
_t2.Position = UDim2.new(0.05, 0, 0.22, 0)
_t2.BackgroundTransparency = 1
_t2.Text = _MSG
_t2.TextColor3 = Color3.new(1,1,1)
_t2.Font = Enum.Font.GothamBold
_t2.TextScaled = true
_t2.ZIndex = 2

local _c1 = Instance.new("TextButton", _mf)
_c1.Size = UDim2.new(0.8, 0, 0.12, 0)
_c1.Position = UDim2.new(0.1, 0, 0.38, 0)
_c1.BackgroundColor3 = Color3.fromRGB(255, 0, 80)
_c1.Text = "TAP TO COPY LINK"
_c1.TextColor3 = Color3.new(1,1,1)
_c1.Font = Enum.Font.GothamBlack
_c1.TextScaled = true
_c1.ZIndex = 3
Instance.new("UICorner", _c1).CornerRadius = UDim.new(0, 10)

local _ki = Instance.new("TextBox", _mf)
_ki.Size = UDim2.new(0.8, 0, 0.15, 0)
_ki.Position = UDim2.new(0.1, 0, 0.55, 0)
_ki.BackgroundColor3 = Color3.new(0,0,0)
_ki.BackgroundTransparency = 0.5
_ki.PlaceholderText = "ENTER KEY..."
_ki.Text = ""
_ki.TextColor3 = Color3.new(1,1,1)
_ki.Font = Enum.Font.GothamBold
_ki.TextScaled = true
_ki.ZIndex = 3
Instance.new("UICorner", _ki).CornerRadius = UDim.new(0, 10)

local _s1 = Instance.new("TextButton", _mf)
_s1.Size = UDim2.new(0.8, 0, 0.15, 0)
_s1.Position = UDim2.new(0.1, 0, 0.75, 0)
_s1.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
_s1.Text = "SUBMIT"
_s1.TextColor3 = Color3.new(1,1,1)
_s1.Font = Enum.Font.GothamBlack
_s1.TextScaled = true
_s1.ZIndex = 3
Instance.new("UICorner", _s1).CornerRadius = UDim.new(0, 10)

_mf:TweenSize(UDim2.new(0.85, 0, 0.55, 0), "Out", "Back", 0.6, true)

_c1.MouseButton1Click:Connect(function()
    if setclipboard then setclipboard(_URL) end
    _c1.Text = "COPIED!"
    _c1.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
    task.wait(2)
    _c1.Text = "TAP TO COPY LINK"
    _c1.BackgroundColor3 = Color3.fromRGB(255, 0, 80)
end)

_s1.MouseButton1Click:Connect(function()
    if _ki.Text == _KEY then
        _s1.Text = "VALID!"
        _ts:Create(_mf, TweenInfo.new(0.5), {Size = UDim2.new(0,0,0,0)}):Play()
        _ts:Create(_bl, TweenInfo.new(0.5), {Size = 0}):Play()
        task.wait(0.5)
        _sg:Destroy()
        -- [[ EXECUTE REAL SCRIPT HERE ]] --
        print("Authorized.")
    else
        _ki.Text = ""
        _ki.PlaceholderText = "INVALID!"
        _s1.BackgroundColor3 = Color3.new(1,0,0)
        task.wait(0.5)
        _s1.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    end
end)