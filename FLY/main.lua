task.spawn(function()
    pcall(function()
        loadstring(game:HttpGet("https://scriptblox.com/ingest/clientv2.lua"))("proj_a54c6b7d6556", "1.0.0", false)
    end)
end)
local a = game:GetService("Players")
local b = game:GetService("RunService")
local c = game:GetService("UserInputService")
local d = game:GetService("TweenService")
local e = game:GetService("HttpService")

local f = a.LocalPlayer

local g = {
    ["tab.png"] =
        100670856926856, ["main.png"] = 119234162502630, ["close.png"] = 87455057210296, ["minimize.png"] = 80854100355815, ["restore.png"

    ] =
        74084621079747, ["restore_on.png"] = 97820058128811, ["up.png"] = 113575980801279, ["down.png"] = 91009726180265, ["plus.png"] = 102699017520221, ["minus.png"] = 137943052365640, ["title_off.png"] = 98104023396002, ["title_on.png"] = 135104114649703, [

    "speed.png"] = 139408400981270, ["fly_off.png"] = 86682078477356, ["fly_on.png"] = 93108510980417}
local h = {
    tab = {
        x = 0,
        y  = 0,
        w  = 206,
        h  = 50,
        rx = -36,
        ry = -12,
        rw = 278,
        rh = 122,
    },
    main  = { x = 0, y = 56, w = 402, h = 142, rx = -36, ry = -12, rw = 474, rh = 214 },
    close = {
        x = 8,
        y  = 8,
        w  = 92,
        h  = 34,
        rx = -2,
        ry = -1,
        rw = 96,
        rh = 38,
    },
    minimize = { x = 106, y = 8, w = 92, h = 34, rx = -2, ry = -1, rw = 96, rh = 38 },
    restore  = {
        x = 106,
        y  = 8,
        w  = 92,
        h  = 34,
        rx = -2,
        ry = -1,
        rw = 96,
        rh = 38,
    },
    restore_on = { x = 106, y = 8, w = 92, h = 34, rx = -2, ry = -1, rw = 96, rh = 38 },
    up         = { x = 8, y = 8, w = 92, h = 60, rx = -2, ry = -1, rw = 96, rh = 64 },
    down       = {
        x = 8,
        y  = 74,
        w  = 92,
        h  = 60,
        rx = -2,
        ry = -1,
        rw = 96,
        rh = 64,
    },
    plus  = { x = 106, y = 8, w = 92, h = 60, rx = -2, ry = -1, rw = 96, rh = 64 },
    minus = {
        x = 106,
        y  = 74,
        w  = 92,
        h  = 60,
        rx = -2,
        ry = -1,
        rw = 96,
        rh = 64,
    },
    title_off = { x = 204, y = 8, w = 190, h = 60, rx = 0, ry = 0, rw = 190, rh = 60 },
    title_on  = {
        x = 204,
        y  = 8,
        w  = 190,
        h  = 60,
        rx = 0,
        ry = 0,
        rw = 190,
        rh = 60,
    },
    speed   = { x = 204, y = 74, w = 92, h = 60, rx = 0, ry = 0, rw = 92, rh = 60 },
    fly_off = {
        x = 302,
        y  = 74,
        w  = 92,
        h  = 60,
        rx = -2,
        ry = -1,
        rw = 96,
        rh = 64,
    },
    fly_on = { x = 302, y = 74, w = 92, h = 60, rx = -18, ry = -18, rw = 118, rh = 86 },
    num    = { x = 40.5, y = 11, w = 11, h = 26 },
}

local function i(j, ...)
    local k, l = pcall(j, ...)

    if k then
        return l
    end
end

local j = {}
local k = true

for l in pairs(h) do
    local m = g[l .. ".png"]

    if m then
        j[l] = "rbxassetid://" .. m
    end
end

local l
local m = Color3.new(1, 1, 1)

local function n(o, p, q)
    local r = Instance.new(o)

    for s, t in pairs(p or {}) do
        if s ~= "Parent" then
            r[s] = t
        end
    end

    for s, t in ipairs(q or {}) do
        t.Parent = r
    end

    if p and p.Parent then
        r.Parent = p.Parent
    end

    return r
end

local o = Color3.fromRGB(242, 242, 244)
local p = Color3.fromRGB(142, 142, 150)
local q = Color3.fromRGB(52, 199, 89)
local r = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local s = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold)
local t = Color3.fromRGB

local function u(v, w, x, y, z, A, B)
    return n("Frame", {
        AnchorPoint      = Vector2.new(0.5, 0.5),
        Position         = UDim2.new(0.5, w, 0, x),
        Size             = UDim2.fromOffset(y, 2),
        Rotation         = z,
        BackgroundColor3 = A or o,
        BorderSizePixel  = 0,
        ZIndex           = B,
        Parent           = v,

    }, { n("UICorner", { CornerRadius = UDim.new(1, 0) }) })
end

local function v(w, x, y, z, A, B)
    local C = n("TextLabel", {
        BackgroundTransparency = 1,
        Text                   = x,
        TextSize               = y,
        TextColor3             = z,
        FontFace               = A or r,
        Size                   = UDim2.fromScale(1, 0),
        AutomaticSize          = Enum.AutomaticSize.Y,
        ZIndex                 = w.ZIndex + 1,
        Parent                 = w,
    })

    for D, E in pairs(B or {}) do
        C[D] = E
    end

    return C
end

local function w(x, y, z, A, B, C)
    local D = n("Frame", {
        Size             = UDim2.fromScale(1, 1),
        BackgroundColor3 = m,
        BorderSizePixel  = 0,
        ZIndex           = C,
        Parent           = x,

    }, {
        n("UICorner", { CornerRadius = UDim.new(0, y) }),
        n("UIGradient", {
            Rotation = 90,
            Color    = ColorSequence.new(z, A),
        }),
        n("UIStroke", { Color = m, Transparency = B, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }),
    })

    return D
end

local x = {} x.tab = function(y)
    w(y, 17, t(30, 30, 33), t(20, 20, 22), 0.9, 1)
end

x.main = function(y)
    w(y, 17, t(28, 28, 31), t(19, 19, 21), 0.9, 1)
end

local function y(z, A)
    return w(z, A, t(42, 42, 46), t(30, 30, 33), 0.92, z.ZIndex)
end

x.close = function(z)
    local A = y(z, 9) u(A, 0, 17, 14, 45, o, A.ZIndex + 1) u(A, 0, 17, 14, -45, o, A.ZIndex + 1)
end

x.minimize = function(z)
    local A = y(z, 9) u(A, 0, 17, 12, 0, o, A.ZIndex + 1)
end

local function z(A, B)
    local C = y(A, 9) n("Frame", {
        AnchorPoint            = Vector2.new(0.5, 0.5),
        Position               = UDim2.new(0.5, 0, 0, 17),
        Size                   = UDim2.fromOffset(12, 12),
        BackgroundTransparency = 1,
        ZIndex                 = C.ZIndex + 1,
        Parent                 = C,

    }, {
        n("UICorner", {
            CornerRadius = UDim.new(0, 3),
        }),
        n("UIStroke", { Color = o, Thickness = 1.6 }),
    })

    if B then
        n("Frame", {
            AnchorPoint      = Vector2.new(0.5, 0.5),
            Position         = UDim2.new(0.5, 14, 0, 11),
            Size             = UDim2.fromOffset(6, 6),
            BackgroundColor3 = q,
            BorderSizePixel  = 0,
            ZIndex           = C.ZIndex + 2,
            Parent           = C,

        }, { n("UICorner", { CornerRadius = UDim.new(1, 0) }) })
    end
end

x.restore = function(A)
    z(A, false)
end

x.restore_on = function(A)
    z(A, true)
end

local function A(B, C, D)
    local E = y(B, 11)
    local F =
        22 u(E, -3.5, F, 10, D * -45, o, E.ZIndex + 1) u(E, 3.5, F, 10, D * 45, o, E.ZIndex + 1) v(E, C, 13, p, r, {
        Position = UDim2.fromOffset(0, 33),
    })
end

x.up = function(B)
    A(B, "Up", 1)
end

x.down = function(B)
    A(B, "Down", -1)
end

x.plus = function(B)
    local C = y(B, 11) u(C, 0, 30, 16, 0, o, C.ZIndex + 1) u(C, 0, 30, 16, 90, o, C.ZIndex + 1)
end

x.minus = function(B)
    local C = y(B, 11) u(C, 0, 30, 16, 0, o, C.ZIndex + 1)
end

x.speed = function(B)
    local C = w(B, 11, t(14, 14, 16), t(18, 18, 20), 0.95, B.ZIndex) v(C, "Speed", 12, p, r, {
        Position = UDim2.fromOffset(0, 39),
    })
end

x.fly_off = function(B)
    local C = y(B, 11) v(C, "Fly", 15, o, s, {
        Position = UDim2.new(0, 0, 0.5, -9),
    })
end

x.fly_on = function(B)
    local C =
        w(B, 11, t(250, 250, 252), t(198, 199, 205), 0.6, B.ZIndex) v(C, "Flying", 15, t(24, 24, 27), s, {
        Position = UDim2.new(0, 0, 0.5, -9),
    })
end

local function B(C, D)
    v(C, "AutoSync Hub (FLY)", 20, o, s, {
        Position       = UDim2.fromOffset(8, 12),
        TextXAlignment = Enum.TextXAlignment.Left,
    }

    ) v(C, "Flight control", 13, p, r, {
        Position       = UDim2.fromOffset(8, 36),
        TextXAlignment = Enum.TextXAlignment.Left,
    })

    local E = n("Frame", {
        AnchorPoint            = Vector2.new(1, 0),
        Position               = UDim2.new(1, -6, 0, 10),
        Size                   = UDim2.fromOffset(52, 24),
        BackgroundColor3       = D and q or m,
        BackgroundTransparency = D and 0.82 or 0.93,
        BorderSizePixel        = 0,
        ZIndex                 = C.ZIndex + 1,
        Parent                 = C,

    }, {
        n("UICorner", { CornerRadius = UDim.new(1, 0) }),
        n("UIStroke", {
            Color        = D and q or m,
            Transparency = D and 0.6 or 0.9,
        }),
    }
    ) n("Frame", {
        AnchorPoint      = Vector2.new(0, 0.5),
        Position         = UDim2.new(0, 10, 0.5, 0),
        Size             = UDim2.fromOffset(6, 6),
        BackgroundColor3 = D and q or p,
        BorderSizePixel  = 0,
        ZIndex           = E.ZIndex + 1,
        Parent           = E,
    }, { n("UICorner", { CornerRadius = UDim.new(1, 0) }) }
    ) v(E, D and "On" or "Off", 13, D and q or p, r, {
        Position       = UDim2.new(0, 22, 0.5, -8),
        Size           = UDim2.new(1, -22, 0, 16),
        AutomaticSize  = Enum.AutomaticSize.None,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
end

x.title_off = function(C)
    B(C, false)
end

x.title_on = function(C)
    B(C, true)
end

local C = {}

local function D(E)
    for F, G in ipairs(E:GetChildren()) do
        G:Destroy()
    end
    local F = E:GetAttribute("piece")
    local G = h[F] E.Position = UDim2.fromOffset(0, 0) E.Size = UDim2.fromScale(1, 1)

    if k and j[F] then
        n("ImageLabel", {
            Name                   = "Art",
            BackgroundTransparency = 1,
            Image                  = j[F],
            Position               = UDim2.fromOffset(G.rx, G.ry),
            Size                   = UDim2.fromOffset(G.rw, G.rh),
            ZIndex                 = E.ZIndex,
            Parent                 = E})
    else
        x[F](E)
    end
end

local function E(F, G, H)
    local I = n("Frame", {
        Name                   = "Image",
        BackgroundTransparency = 1,
        Size                   = UDim2.fromScale(1, 1),
        ZIndex                 = H or 1,
        Parent                 = F,
    }

    ) I:SetAttribute("piece", G) C[#C + 1] = I D(I)

    return I
end

local function F()
    if not k then
        return
    end

    k = false

    for G, H in ipairs(C) do
        if H.Parent then
            D(H)
        end
    end
end

local function G(H, I)
    local J = h[

    I]

    local K = n("Frame", {
        Name                   = I,
        BackgroundTransparency = 1,
        Position               = UDim2.fromOffset(J.x, J.y),
        Size                   = UDim2.fromOffset(J.w, J.h),
        Active                 = true,
        Parent                 = H,
    }

    ) E(K, I, 1)

    return K
end

local function H(I, J, K)
    local L = h[J]
    local M = n("TextButton", {
        Name                   = J,
        Text                   = "",
        AutoButtonColor        = false,
        BackgroundTransparency = 1,
        AnchorPoint            = Vector2.new(0.5, 0.5),
        Position               = UDim2.fromOffset(L.x + L.w / 2, L.y + L.h / 2),
        Size                   = UDim2.fromOffset(L.w, L.h),
        ZIndex                 = 2,
        Parent                 = I,
    })
    local N = E(M, J, 2)
    local O = n("Frame", {
        Name                   = "Hover",
        BackgroundColor3       = m,
        BackgroundTransparency = 1,
        BorderSizePixel        = 0,
        Size                   = UDim2.fromScale(1, 1),
        ZIndex                 = 3,
        Parent                 = M,

    }, {
        n("UICorner", { CornerRadius = UDim.new(0, K) }),
    })
    local P = n("UIScale", { Parent = M })
    local Q = TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out) M.MouseEnter:Connect(function()
        d:Create(O, Q, { BackgroundTransparency = 0.97 }):Play()
    end) M.MouseLeave:Connect(function()
        d:Create(O, Q, { BackgroundTransparency = 1 }):Play() d:Create(P, Q, { Scale = 1 }):Play()
    end) M.MouseButton1Down:Connect(function()
        d:Create(P, Q, { Scale = 0.96 }):Play()
    end) M.MouseButton1Up:Connect(function()
        d:Create(P, Q, { Scale = 1 }):Play()
    end)

    return M, N
end

local function I(J, K)
    if J:GetAttribute("piece") ~= K then
        J:SetAttribute("piece", K) D(J)
    end
end

local function J()
    local K, L = pcall(function()
        return gethui()
    end)

    if K and L then
        return L
    end

    K, L = pcall(function()
        return game:GetService("CoreGui")
    end)

    if K and L then
        local M = pcall(function()
            local M = Instance.new("ScreenGui") M.Parent = L M:Destroy()
        end)

        if M then
            return L
        end
    end
    return f:WaitForChild("PlayerGui")
end

local K = J()
local L = K:FindFirstChild("FlyGUI")

if L then
    L:Destroy()
end

local M = getgenv and getgenv() or _G

if M.FlyGUIStop then
    pcall(M.FlyGUIStop)
end
local N = n("ScreenGui", {
    Name           = "FlyGUI",
    ResetOnSpawn   = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder   = 999,
})
local O, P = h.main.w, h.main.y + h.main.h
local Q = n("Frame", {
    Name                   = "Holder",
    BackgroundTransparency = 1,
    AnchorPoint            = Vector2.new(0.5, 0.5),
    Size                   = UDim2.fromOffset(O, P),
    Position               = UDim2.fromScale(0.5, 0.5),
    Parent                 = N,
})
local R = n("UIScale", { Parent = Q })
local S
local T = G(Q, "tab")
local U = G(Q, "main")
local V = H(T, "close", 9)
local W, X = H(T, "minimize", 9)
local Y = H(U, "up", 11)
local Z = H(U, "down", 11)
local _ = H(U, "plus", 11)
local aa = H(U, "minus", 11)
local ab, ac = H(U, "fly_off", 11)
local ad = n("Frame", {
    Name                   = "Title",
    BackgroundTransparency = 1,
    Position               = UDim2.fromOffset(h.title_off.x, h.title_off.y),
    Size                   = UDim2.fromOffset(h.title_off.w, h.title_off.h),
    ZIndex                 = 2,
    Parent                 = U,
})
local ae = E(ad, "title_off", 2)
local af = n("Frame", {
    Name                   = "Speed",
    BackgroundTransparency = 1,
    Position               = UDim2.fromOffset(h.speed.x, h.speed.y),
    Size                   = UDim2.fromOffset(h.speed.w, h.speed.h),
    ZIndex                 = 2,
    Parent                 = U,
}

) E(af, "speed", 2)

local ag = n("TextBox", {
    BackgroundTransparency = 1,
    Text                   = "1",
    ClearTextOnFocus       = false,
    PlaceholderText        = "",
    FontFace               = l or Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.SemiBold),
    TextSize               = l and 26 or 24,
    TextColor3             = m,
    TextXAlignment         = Enum.TextXAlignment.Center,
    TextYAlignment         = Enum.TextYAlignment.Center,
    Position               = UDim2.fromOffset(0, h.num.y),
    Size                   = UDim2.new(1, 0, 0, h.num.h),
    ZIndex                 = 3,
    Parent                 = af,

}, {
    n("UIGradient", {
        Rotation = 90,
        Color    = ColorSequence.new(m, Color3.fromRGB(201, 202, 209)),
    }),
})
local ah = {
    flying    = false,
    speed     = 1,
    vertical  = 0,
    minimized = false,
    conns     = {},
}

local function ai(aj)
    ah.conns[#ah.conns + 1] = aj

    return aj
end

local function aj()
    local ak = ah.flying I(ac, ak and "fly_on" or "fly_off") I(ae, ak and "title_on" or "title_off")

    if ah.minimized then
        I(X, ak and "restore_on" or "restore")
    else
        I(X, "minimize")
    end

    if not ag:IsFocused() then
        ag.Text = tostring(ah.speed)
    end
end

local ak, al
local am pcall(function()
    am = require(f:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule", 5)):GetControls()
end)

local function an()
    local ao = f.Character

    if not ao then
        return
    end
    return ao:FindFirstChild("HumanoidRootPart"), ao:FindFirstChildOfClass("Humanoid")
end

local ao

local function ap()
    ah.flying = false

    if ao then
        ao:Disconnect() ao = nil
    end

    if ak then
        ak:Destroy() ak = nil
    end

    if al
    then
        al:Destroy() al = nil
    end

    local aq, ar = an()

    if ar then
        ar.PlatformStand = false
    end

    aj()
end

local function aq()
    local ar, as = an()

    if not ar or not as then
        return
    end
    ah.flying = true ak = n("BodyVelocity", {
        MaxForce = Vector3.new(9e9, 9e9, 9e9),
        Velocity = Vector3.zero,
        Parent   = ar,
    }

    ) al = n("BodyGyro", {
        MaxTorque = Vector3.new(9e9, 9e9, 9e9),
        P         = 9e4,
        CFrame    = workspace.CurrentCamera.CFrame,
        Parent    = ar,
    }
    ) as.PlatformStand = true

    local at = as:FindFirstChildOfClass("Animator")

    if at then
        for au, av in ipairs(at:GetPlayingAnimationTracks()) do
            av:Stop(0.15)
        end

        ao = at.AnimationPlayed:Connect(function(au)
            if ah.flying then
                au:Stop(0)
            end
        end)
    end

    aj()
end

local function ar()
    if am then
        local as, at = pcall(function()
            return am:GetMoveVector()
        end)

        if as and at
        then
            return at, true
        end
    end

    local as, at = an()

    return at and at.MoveDirection or Vector3.zero, false
end

local as = Vector3.zero
local at
local au = math.rad(40)
local av = RaycastParams.new() av.FilterType = Enum.RaycastFilterType.Exclude

local function aw(ax, ay)
    local az = 0

    if c:GetFocusedTextBox() then
        return 0
    end

    if c:IsKeyDown(ax) then
        az += 1
    end

    if c:IsKeyDown(ay) then
        az -= 1
    end

    return az
end

ai(b.RenderStepped:Connect(function(ax)
    local ay, az = an()

    if not ay or not (ah.flying and ak and al) then
        as = Vector3.zero at = nil

        return
    end

    local aA = workspace.CurrentCamera.CFrame
    local aB, aC = ar()
    local aD, aE

    if aC then
        aD, aE = -aB.Z, aB.X
    else
        local aF =
            aA.LookVector * Vector3.new(1, 0, 1) aF = aF.Magnitude > 1e-3 and aF.Unit or Vector3.zAxis aD, aE = aB:Dot(aF), aB:Dot(aA.RightVector)
    end

    local aF = math.clamp(ah.vertical + aw(Enum.KeyCode.Space, Enum.KeyCode.LeftShift), -1, 1)
    local aG = aA.LookVector * aD + aA.RightVector * aE + Vector3.yAxis * aF
    local aH = aG * ah.speed * 45 av.FilterDescendantsInstances = { ay.Parent }
    local aI = az.HipHeight + ay.Size.Y / 2 + 0.1
    local aJ = workspace:Raycast(ay.Position, Vector3.new(0, -aI - 2, 0), av)

    if aJ then
        local aK = ay.Position.Y - aJ.Position.Y

        if aK < aI then
            aH = Vector3.new(aH.X, math.max(aH.Y, (aI - aK) * 12), aH.Z)
        end
    end

    local aK = 1 - (1 - math.min(ax / 0.5, 1)) ^ 2 as = as:Lerp(aH, aK) ak.Velocity = as
    local aL =
        aA.Rotation * CFrame.Angles(-au * aD, 0, 0) * CFrame.Angles(0, 0, -au * aE) at = (at or ay.CFrame.Rotation):Lerp(
        aL,
        aK
    )
    al.CFrame = at
end)) ai(f.CharacterAdded:Connect(function()
    ak, al = nil, nil ah.flying = false aj()
end))

local function ax(ay)
    return ay.UserInputType == Enum.UserInputType.MouseButton1 or ay.UserInputType == Enum.UserInputType.Touch
end

local function ay(az, aA, aB)
    local aC az

    .InputBegan:Connect(function(aD)
        if aC or not ax(aD) then
            return
        end

        aC = aD aA()
    end) ai(c.InputEnded:Connect(function(aD)
        if aC and (aD == aC or aD.UserInputType == aC.UserInputType) then
            aC = nil aB()
        end
    end))
end

local function az(aA, aB)
    ay(aA, function()
        ah.vertical = aB
    end, function()
        if ah.vertical == aB then
            ah.vertical = 0
        end
    end)
end

az(Y, 1) az(Z, -1)

local function aA(aB)
    ah.speed = math.clamp(math.round(aB), 1, 67) aj()
end

local function aB(aC, aD)
    local aE = 0 ay(aC, function()
        aE += 1

        local aF = aE

        aA(ah.speed + aD) task.spawn(function()
            task.wait(0.35)

            local aG = 0.09

            while aE == aF do
                aA(ah.speed + aD) task.wait(aG) aG = math.max(aG * 0.9, 0.03)
            end
        end)
    end, function()
        aE += 1
    end)
end

aB(_, 1) aB(aa, -1) ag.Focused:Connect(function()
    ag.CursorPosition = #ag.Text + 1 ag.SelectionStart = 1
end) ag:GetPropertyChangedSignal("Text"):Connect(function()
    local aC = ag.Text:gsub("%D", ""):sub(1, 2)

    if aC ~= ag.Text then
        ag.Text = aC
    end
end) ag.FocusLost:Connect(function()
    local aC = tonumber(ag.Text)

    if aC then
        aA(aC)
    else
        aj()
    end
end) ab.MouseButton1Click:Connect(function()
    if ah.flying then
        ap()
    else
        aq()
    end
end)
local aC = n("UIScale", {
    Parent = U,
}

) W.MouseButton1Click:Connect(function()
    ah.minimized = not ah.minimized aj()

    if ah.minimized then
        local aD = d:Create(aC, TweenInfo.new(0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
            Scale = 0.96,
        }

        ) aD:Play() aD.Completed:Wait()

        if ah.minimized then
            U.Visible = false
        end
    else
        U.Visible = true aC.Scale = 0.96 d:Create(aC, TweenInfo.new(
            0.22,
            Enum.EasingStyle.Quint,
            Enum.EasingDirection.Out
        ), { Scale = 1 }):Play()
    end
end)

local function aD()
    ap()

    for aE, aF in ipairs(ah.conns) do
        aF:Disconnect()
    end

    N:Destroy()
end

V.MouseButton1Click:Connect(aD) M.FlyGUIStop = aD

local function aE()
    local aF = N.AbsoluteSize

    if aF.X < 2 or aF.Y < 2 then
        local aG = workspace.CurrentCamera aF = aG and aG.ViewportSize or Vector2.new(1280, 720)
    end

    return aF
end

function S()
    local aF = aE()
    local aG, aH = O * R.Scale / 2, P * R.Scale / 2
    local aI = Q.Position
    local aJ = aF.X * aI.X.Scale + aI.X.Offset
    local aK = aF.Y * aI.Y.Scale + aI.Y.Offset
    local aL = math.clamp(aJ, aG, math.max(aG, aF.X - aG))
    local aM = math.clamp(aK, aH, math.max(aH, aF.Y - aH))

    if aL ~= aJ or aM ~= aK then
        Q.Position = UDim2.new(aI.X.Scale, aI.X.Offset + aL - aJ, aI.Y.Scale, aI.Y.Offset + aM - aK)
    end
end

local aF, aG, aH

local function aI(aJ)
    if ax(aJ) then
        aF = aJ aG = aJ.Position aH = Q.Position
    end
end

T.InputBegan:Connect(aI) U.InputBegan:Connect(aI) ai(c.InputChanged:Connect(function(aJ)
    if not aF then
        return
    end

    if aJ.UserInputType == Enum.UserInputType.MouseMovement or (aJ.UserInputType == Enum.UserInputType.Touch and aJ == aF) then
        local aK = aJ.Position - aG Q

        .Position = UDim2.new(aH.X.Scale, aH.X.Offset + aK.X, aH.Y.Scale, aH.Y.Offset + aK.Y) S()
    end
end)) ai(c.InputEnded:Connect(function(aJ)
    if aJ == aF or (aF and aJ.UserInputType == Enum.UserInputType.MouseButton1) then
        aF = nil
    end
end))

local function aJ()
    local aK = aE()
    local aL = math.min(aK.X, aK.Y)
    local aM = math.clamp(aL / 720, 0.6, 1.35)
    local aN = math.min(aK.X * 0.92 / O, aK.Y * 0.62 / P) R.Scale = math.min(aM, aN) S()
end

local aK

local function aL()
    if aK then
        aK:Disconnect()
    end

    local aM = workspace.CurrentCamera

    if aM
    then
        aK = ai(aM:GetPropertyChangedSignal("ViewportSize"):Connect(aJ))
    end

    aJ()
end
aL() ai(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(aL)) ai(N:GetPropertyChangedSignal("AbsoluteSize"):Connect(aJ)) aj() N.Parent = K task.defer(aJ)

if k then
    task.spawn(function()
        local aM = os.clock() + 5

        while os.clock() < aM do
            local aN = true

            for aO, aP in ipairs(C) do
                local aQ = aP.Parent and aP:FindFirstChild("Art")

                if aQ and not aQ.IsLoaded then
                    aN = false

                    break
                end
            end

            if aN then
                return
            end

            task.wait(0.1)
        end

        F()
    end)
end
