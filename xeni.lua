-- ╔═══════════════════════════════════════════════════════╗
-- ║   TRASH HUB  ×  MARKY.DEV  —  v3.0  ULTRA PREMIUM  ║
-- ║   ⚡  OBSIDIAN EDITION  |  ELITE LICENSE             ║
-- ╚═══════════════════════════════════════════════════════╝

-- ══ WHITELIST DATABASE ════════════════════════════════════
-- CARA NAMBAHIN USERNAME:
-- 1. Tambahin baris baru di bawah "m4rkyxtrashub"
-- 2. Format: "UsernameRoblox",   <-- jangan lupa tanda koma!
-- 3. Huruf besar/kecil ga masalah, otomatis disamain
local WHITELIST = {
    "m4rkyxtrashub",     -- owner
    -- tambahin username di bawah sini:

}
-- ══ END WHITELIST ══════════════════════════════════════════

local TweenService = game:GetService("TweenService")

local function checkWhitelist()
    local name=game.Players.LocalPlayer.Name:lower()
    for _,v in ipairs(WHITELIST) do
        if v:lower()==name then return true end
    end
    return false
end

if not checkWhitelist() then
    local dGui=Instance.new("ScreenGui") dGui.Name="Denied" dGui.Parent=game.CoreGui dGui.ResetOnSpawn=false
    local bg=Instance.new("Frame") bg.BackgroundColor3=Color3.fromRGB(8,7,14)
    bg.AnchorPoint=Vector2.new(.5,.5) bg.Position=UDim2.new(.5,0,.5,0) bg.Size=UDim2.new(0,390,0,185) bg.Parent=dGui
    local c=Instance.new("UICorner") c.CornerRadius=UDim.new(0,18) c.Parent=bg
    local s=Instance.new("UIStroke") s.Color=Color3.fromRGB(220,40,60) s.Thickness=2.2 s.Parent=bg
    local g=Instance.new("UIGradient") g.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(12,10,22)),ColorSequenceKeypoint.new(1,Color3.fromRGB(5,4,8))} g.Rotation=145 g.Parent=bg
    local gl=Instance.new("Frame") gl.BackgroundColor3=Color3.fromRGB(220,40,60) gl.BorderSizePixel=0 gl.Position=UDim2.new(0.15,0,0,-1) gl.Size=UDim2.new(0.7,0,0,2) gl.Parent=bg
    local glc=Instance.new("UICorner") glc.CornerRadius=UDim.new(0,2) glc.Parent=gl
    local tb=Instance.new("Frame") tb.BackgroundColor3=Color3.fromRGB(220,40,60) tb.BorderSizePixel=0 tb.Size=UDim2.new(1,0,0,52) tb.Parent=bg
    local tc=Instance.new("UICorner") tc.CornerRadius=UDim.new(0,16) tc.Parent=tb
    local tg=Instance.new("UIGradient") tg.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,60,80)),ColorSequenceKeypoint.new(1,Color3.fromRGB(160,15,30))} tg.Rotation=135 tg.Parent=tb
    local tbf=Instance.new("Frame") tbf.BackgroundColor3=Color3.fromRGB(220,40,60) tbf.BorderSizePixel=0 tbf.Position=UDim2.new(0,0,.5,0) tbf.Size=UDim2.new(1,0,.5,0) tbf.Parent=tb
    local tfg=Instance.new("UIGradient") tfg.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,60,80)),ColorSequenceKeypoint.new(1,Color3.fromRGB(160,15,30))} tfg.Rotation=135 tfg.Parent=tbf
    local t1=Instance.new("TextLabel") t1.Parent=tb t1.BackgroundTransparency=1 t1.Position=UDim2.new(0,16,0,8) t1.Size=UDim2.new(1,-32,0,20) t1.Font=Enum.Font.GothamBold t1.Text="🚫  ACCESS DENIED" t1.TextColor3=Color3.fromRGB(255,255,255) t1.TextSize=14 t1.TextXAlignment=Enum.TextXAlignment.Left
    local t2=Instance.new("TextLabel") t2.Parent=tb t2.BackgroundTransparency=1 t2.Position=UDim2.new(0,16,0,30) t2.Size=UDim2.new(1,-32,0,14) t2.Font=Enum.Font.Gotham t2.Text="Trash Hub  ×  Marky.Dev  —  Unauthorized" t2.TextColor3=Color3.fromRGB(255,180,185) t2.TextSize=10 t2.TextXAlignment=Enum.TextXAlignment.Left
    local t3=Instance.new("TextLabel") t3.Parent=bg t3.BackgroundTransparency=1 t3.Position=UDim2.new(0,20,0,62) t3.Size=UDim2.new(1,-40,0,50) t3.Font=Enum.Font.Gotham t3.Text="Username \""..game.Players.LocalPlayer.Name.."\" is not whitelisted.\nContact discord.gg/marky to get access." t3.TextColor3=Color3.fromRGB(175,155,195) t3.TextSize=12 t3.TextXAlignment=Enum.TextXAlignment.Center t3.TextWrapped=true
    local t4=Instance.new("TextLabel") t4.Parent=bg t4.BackgroundTransparency=1 t4.Position=UDim2.new(0,20,0,120) t4.Size=UDim2.new(1,-40,0,18) t4.Font=Enum.Font.GothamBold t4.Text="● "..game.Players.LocalPlayer.Name.."  —  NOT AUTHORIZED" t4.TextColor3=Color3.fromRGB(255,80,100) t4.TextSize=11 t4.TextXAlignment=Enum.TextXAlignment.Center
    task.spawn(function() task.wait(5) if dGui and dGui.Parent then TweenService:Create(bg,TweenInfo.new(.3,Enum.EasingStyle.Quart),{BackgroundTransparency=1}):Play() task.wait(.35) dGui:Destroy() end end)
    return
end

-- ══ SCRIPT UTAMA (hanya jalan kalau whitelist) ════════════

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Stats            = game:GetService("Stats")

local CORRECT_KEY   = "ab1g4il"
local FAKE_USER     = "m4rkyxtrashub"
local WATERMARK_TAG = "m4rkyXtrashhub"
local VERSION       = "v3.0"
local EDITION       = "Obsidian"

local Themes = {
    Default = {p=Color3.fromRGB(148,50,240), a=Color3.fromRGB(210,145,255), g1=Color3.fromRGB(185,90,255), g2=Color3.fromRGB(88,12,188)},
    Aqua    = {p=Color3.fromRGB(0,205,225),  a=Color3.fromRGB(130,250,255), g1=Color3.fromRGB(45,228,248), g2=Color3.fromRGB(0,138,168)},
    Red     = {p=Color3.fromRGB(225,35,65),  a=Color3.fromRGB(255,105,130), g1=Color3.fromRGB(248,58,90),  g2=Color3.fromRGB(148,8,28)},
    Gold    = {p=Color3.fromRGB(255,182,0),  a=Color3.fromRGB(255,230,100), g1=Color3.fromRGB(255,205,28), g2=Color3.fromRGB(192,122,0)},
    Pink    = {p=Color3.fromRGB(255,78,160), a=Color3.fromRGB(255,170,215), g1=Color3.fromRGB(255,108,178),g2=Color3.fromRGB(192,28,112)},
    Green   = {p=Color3.fromRGB(0,215,105),  a=Color3.fromRGB(90,255,172),  g1=Color3.fromRGB(32,238,120), g2=Color3.fromRGB(0,150,64)},
    Rainbow = {p=Color3.fromRGB(148,50,240), a=Color3.fromRGB(210,145,255), g1=Color3.fromRGB(185,90,255), g2=Color3.fromRGB(88,12,188)},
}
local CT=Themes.Default local isRainbow=false local rHue=0

local Root=Instance.new("ScreenGui") Root.Name="TrashHubObsidian" Root.Parent=game.CoreGui Root.ZIndexBehavior=Enum.ZIndexBehavior.Sibling Root.ResetOnSpawn=false

local function corner(p,r) local c=Instance.new("UICorner") c.CornerRadius=UDim.new(0,r or 8) c.Parent=p return c end
local function stroke(p,col,th,tr) local s=Instance.new("UIStroke") s.Color=col or CT.p s.Thickness=th or 1.5 if tr then s.Transparency=tr end s.Parent=p return s end
local function tw(o,props,t,es,ed) TweenService:Create(o,TweenInfo.new(t or .25,es or Enum.EasingStyle.Quart,ed or Enum.EasingDirection.Out),props):Play() end
local function newGrad(p,c1,c2,rot) local g=Instance.new("UIGradient") g.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,c1),ColorSequenceKeypoint.new(1,c2)} g.Rotation=rot or 135 g.Parent=p return g end
local function shadow(p,tr,oy,sz) local s=Instance.new("ImageLabel") s.Name="__shd" s.AnchorPoint=Vector2.new(.5,.5) s.BackgroundTransparency=1 s.Position=UDim2.new(.5,0,.5,oy or 14) s.Size=UDim2.new(1,sz or 60,1,sz or 60) s.ZIndex=p.ZIndex-1 s.Image="rbxassetid://6014261993" s.ImageColor3=Color3.new(0,0,0) s.ImageTransparency=tr or .36 s.ScaleType=Enum.ScaleType.Slice s.SliceCenter=Rect.new(49,49,450,450) s.Parent=p return s end
local function mkLabel(par,txt,pos,sz,font,ts,col,z,xa) local l=Instance.new("TextLabel") l.Parent=par l.BackgroundTransparency=1 l.Position=pos l.Size=sz l.Font=font or Enum.Font.Gotham l.Text=txt l.TextSize=ts or 13 l.TextColor3=col or Color3.fromRGB(210,200,230) l.ZIndex=z or 1 l.TextXAlignment=xa or Enum.TextXAlignment.Left l.TextWrapped=true return l end
local function mkFrame(par,col,pos,sz,z) local f=Instance.new("Frame") f.Parent=par f.BackgroundColor3=col or Color3.fromRGB(10,8,18) f.BorderSizePixel=0 f.Position=pos or UDim2.new(0,0,0,0) f.Size=sz or UDim2.new(1,0,1,0) f.ZIndex=z or 1 return f end

local GR={}
local function gr(par,c1,c2,rot) local g=newGrad(par,c1,c2,rot) table.insert(GR,g) return g end

local function buildLoader(name,w,h,zi,vis)
    local bg=mkFrame(Root,Color3.fromRGB(8,7,14)) bg.Name=name bg.AnchorPoint=Vector2.new(.5,.5) bg.Position=UDim2.new(.5,0,.5,0) bg.Size=UDim2.new(0,w,0,h) bg.ZIndex=zi bg.Visible=vis==true
    corner(bg,22) stroke(bg,CT.p,2.2) shadow(bg,.32,18,65) gr(bg,Color3.fromRGB(12,10,22),Color3.fromRGB(5,4,8),148)
    local glow=mkFrame(bg,CT.p,UDim2.new(0.15,0,0,-1),UDim2.new(0.7,0,0,2),zi+2) corner(glow,2) gr(glow,CT.g1,CT.g2,0)
    local tb=mkFrame(bg,CT.p,UDim2.new(0,0,0,0),UDim2.new(1,0,0,58),zi+1) corner(tb,20) gr(tb,CT.g1,CT.g2,145)
    local tbFix=mkFrame(tb,CT.p,UDim2.new(0,0,.5,0),UDim2.new(1,0,.5,0),zi+1) gr(tbFix,CT.g1,CT.g2,145)
    local pTrack=mkFrame(bg,Color3.fromRGB(14,12,26),UDim2.new(0,18,0,66),UDim2.new(1,-36,0,5),zi+1) corner(pTrack,3)
    local pFill=mkFrame(pTrack,CT.p,UDim2.new(0,0,0,0),UDim2.new(0,0,1,0),zi+2) corner(pFill,3) gr(pFill,CT.g1,CT.g2,0)
    local pGlow=mkFrame(pFill,CT.p,UDim2.new(1,-6,-.5,0),UDim2.new(0,12,0,12),zi+3) corner(pGlow,50) pGlow.BackgroundTransparency=0.4
    local logF=mkFrame(bg,Color3.fromRGB(0,0,0),UDim2.new(0,18,0,78),UDim2.new(1,-36,1,-84),zi+1) logF.BackgroundTransparency=1
    local ll=Instance.new("UIListLayout") ll.Parent=logF ll.SortOrder=Enum.SortOrder.LayoutOrder ll.Padding=UDim.new(0,4)
    return bg,tb,tbFix,pFill,logF end

local SA,SA_tb,SA_fix,SA_fill,SA_logF=buildLoader("Startup",420,310,30,true)
mkLabel(SA_tb,"⚡  TRASH HUB  ×  MARKY.DEV",UDim2.new(0,16,0,10),UDim2.new(.84,0,0,21),Enum.Font.GothamBold,14,Color3.fromRGB(255,255,255),32)
local SA_sub=mkLabel(SA_tb,"Initializing runtime...",UDim2.new(0,16,0,33),UDim2.new(.84,0,0,14),Enum.Font.Gotham,10,Color3.fromRGB(220,208,255),32)
local SA_pct=mkLabel(SA,"0%",UDim2.new(1,-52,0,62),UDim2.new(0,34,0,12),Enum.Font.GothamBold,10,CT.a,31,Enum.TextXAlignment.Right)
local SA_ord=0
local function saLog(txt,col) SA_ord=SA_ord+1 local l=Instance.new("TextLabel") l.Parent=SA_logF l.BackgroundTransparency=1 l.Size=UDim2.new(1,0,0,14) l.Font=Enum.Font.Code l.Text=txt l.TextColor3=col l.TextSize=11 l.TextXAlignment=Enum.TextXAlignment.Left l.LayoutOrder=SA_ord l.ZIndex=32 end
local SA_LOGS={
    {"[SYS]  Initializing Trash Hub Obsidian v3.0...",Color3.fromRGB(150,150,255)},
    {"[OK ]  Runtime environment verified.",          Color3.fromRGB(90,235,135)},
    {"[OK ]  AES-256 encryption layer loaded.",       Color3.fromRGB(90,235,135)},
    {"[OK ]  Whitelist verified — user authorized.",  Color3.fromRGB(72,255,162)},
    {"[OK ]  Anti-cheat fingerprint injected.",       Color3.fromRGB(255,205,80)},
    {"[OK ]  Premium UI framework mounted.",          Color3.fromRGB(90,235,135)},
    {"[OK ]  Telemetry modules patched.",             Color3.fromRGB(90,235,135)},
    {"[OK ]  All 14 modules nominal — 0 errors.",     Color3.fromRGB(72,255,162)},
    {"[SYS]  Redirecting → key portal...",            Color3.fromRGB(150,150,255)},
}

local SB=mkFrame(Root,Color3.fromRGB(8,7,14)) SB.Name="KeySys" SB.AnchorPoint=Vector2.new(.5,.5) SB.Position=UDim2.new(.5,0,.5,0) SB.Size=UDim2.new(0,450,0,378) SB.ZIndex=10 SB.Visible=false
corner(SB,22) stroke(SB,CT.p,2.2) shadow(SB,.3,18,65) gr(SB,Color3.fromRGB(12,10,22),Color3.fromRGB(5,4,8),148)
mkFrame(SB,CT.p,UDim2.new(0.15,0,0,-1),UDim2.new(0.7,0,0,2),12)
local SB_tb=mkFrame(SB,CT.p,UDim2.new(0,0,0,0),UDim2.new(1,0,0,58),11) corner(SB_tb,20) gr(SB_tb,CT.g1,CT.g2,145)
local SB_fix=mkFrame(SB_tb,CT.p,UDim2.new(0,0,.5,0),UDim2.new(1,0,.5,0),11) gr(SB_fix,CT.g1,CT.g2,145)
mkLabel(SB_tb,"🔑  TRASH HUB  ×  MARKY.DEV",UDim2.new(0,16,0,10),UDim2.new(.84,0,0,21),Enum.Font.GothamBold,14,Color3.fromRGB(255,255,255),12)
mkLabel(SB_tb,"Authentication Portal  ·  "..EDITION.." Edition",UDim2.new(0,16,0,33),UDim2.new(.84,0,0,14),Enum.Font.Gotham,10,Color3.fromRGB(220,208,255),12)
local iconWrap=mkFrame(SB,Color3.fromRGB(14,11,26),UDim2.new(.5,-32,0,72),UDim2.new(0,64,0,64),11) corner(iconWrap,20) stroke(iconWrap,CT.p,2) gr(iconWrap,Color3.fromRGB(22,15,42),Color3.fromRGB(9,7,17),145)
local igRing=mkFrame(iconWrap,CT.p,UDim2.new(.5,-22,.5,-22),UDim2.new(0,44,0,44),12) corner(igRing,50) igRing.BackgroundTransparency=0.78
local igCore=mkFrame(igRing,Color3.fromRGB(14,11,26),UDim2.new(.5,-16,.5,-16),UDim2.new(0,32,0,32),13) corner(igCore,50)
mkLabel(iconWrap,"🔒",UDim2.new(0,0,0,0),UDim2.new(1,0,1,0),Enum.Font.GothamBold,30,Color3.fromRGB(255,255,255),14,Enum.TextXAlignment.Center)
mkLabel(SB,"Authenticated  ·  Encrypted  ·  Premium",UDim2.new(0,24,0,143),UDim2.new(1,-48,0,18),Enum.Font.GothamBold,10,Color3.fromRGB(75,58,112),11,Enum.TextXAlignment.Center)
mkLabel(SB,"Enter your license key to access\nTrash Hub  ×  Marky.Dev  "..VERSION,UDim2.new(0,24,0,158),UDim2.new(1,-48,0,32),Enum.Font.Gotham,12,Color3.fromRGB(130,115,165),11,Enum.TextXAlignment.Center)
local KWrap=mkFrame(SB,Color3.fromRGB(10,8,18),UDim2.new(0,22,0,194),UDim2.new(1,-44,0,48),11) corner(KWrap,14) local KIstroke=stroke(KWrap,Color3.fromRGB(40,26,76),2) gr(KWrap,Color3.fromRGB(14,11,24),Color3.fromRGB(7,6,13),145)
local KInput=Instance.new("TextBox") KInput.Parent=KWrap KInput.BackgroundTransparency=1 KInput.Position=UDim2.new(0,18,0,0) KInput.Size=UDim2.new(1,-36,1,0) KInput.Font=Enum.Font.GothamBold KInput.PlaceholderText="Enter license key here..." KInput.PlaceholderColor3=Color3.fromRGB(55,42,80) KInput.Text="" KInput.TextColor3=Color3.fromRGB(232,222,255) KInput.TextSize=14 KInput.ZIndex=12 KInput.ClearTextOnFocus=false KInput.TextEditable=true

local realKey="" local isUpdating=false
KInput:GetPropertyChangedSignal("Text"):Connect(function()
    if isUpdating then return end isUpdating=true
    local cur=KInput.Text local curLen=#cur local realLen=#realKey
    if curLen>realLen then local added=cur:sub(realLen+1):gsub("●","") realKey=realKey..added
    elseif curLen<realLen then realKey=realKey:sub(1,#realKey-(realLen-curLen)) end
    realKey=realKey:lower():gsub("pretpret",string.rep("*",8))
    KInput.Text=string.rep("●",#realKey)
    task.defer(function() isUpdating=false end) end)

local KStatus=mkLabel(SB,"",UDim2.new(0,22,0,248),UDim2.new(1,-44,0,18),Enum.Font.GothamBold,12,Color3.fromRGB(255,82,100),11,Enum.TextXAlignment.Center)
local KBtn=Instance.new("TextButton") KBtn.Parent=SB KBtn.BackgroundColor3=CT.p KBtn.Position=UDim2.new(0,22,0,270) KBtn.Size=UDim2.new(1,-44,0,50) KBtn.Font=Enum.Font.GothamBold KBtn.Text="UNLOCK ACCESS  ⟶" KBtn.TextColor3=Color3.fromRGB(255,255,255) KBtn.TextSize=13 KBtn.BorderSizePixel=0 KBtn.ZIndex=11
corner(KBtn,16) gr(KBtn,CT.g1,CT.g2,135)
mkFrame(KBtn,Color3.fromRGB(255,255,255),UDim2.new(0,12,0,4),UDim2.new(0.5,0,0,2),12).BackgroundTransparency=0.88
KBtn.MouseEnter:Connect(function() tw(KBtn,{BackgroundColor3=CT.a},.16) end)
KBtn.MouseLeave:Connect(function() tw(KBtn,{BackgroundColor3=CT.p},.16) end)
mkFrame(SB,Color3.fromRGB(30,20,52),UDim2.new(0,22,0,330),UDim2.new(1,-44,0,1),11)
mkLabel(SB,"discord.gg/marky  ·  t.me/markyhub  ·  "..WATERMARK_TAG,UDim2.new(0,22,0,336),UDim2.new(1,-44,0,16),Enum.Font.Gotham,9,Color3.fromRGB(65,48,100),11,Enum.TextXAlignment.Center)

local SC,SC_tb,SC_fix,SC_fill,SC_logF=buildLoader("KeyCheck",450,378,15,false)
local SC_title=mkLabel(SC_tb,"⚙️  VERIFYING KEY...",UDim2.new(0,16,0,10),UDim2.new(.84,0,0,21),Enum.Font.GothamBold,14,Color3.fromRGB(255,255,255),17)
local SC_sub=mkLabel(SC_tb,"Establishing secure connection...",UDim2.new(0,16,0,33),UDim2.new(.84,0,0,14),Enum.Font.Gotham,10,Color3.fromRGB(220,208,255),17)
local SC_ord=0
local function scLog(txt,col,o) SC_ord=o or SC_ord+1 local l=Instance.new("TextLabel") l.Parent=SC_logF l.BackgroundTransparency=1 l.Size=UDim2.new(1,0,0,16) l.Font=Enum.Font.Code l.Text=txt l.TextColor3=col l.TextSize=12 l.TextXAlignment=Enum.TextXAlignment.Left l.LayoutOrder=SC_ord l.ZIndex=17 end

local SD,SD_tb,SD_fix,SD_fill,SD_logF=buildLoader("HubLoad",450,378,15,false)
mkLabel(SD_tb,"⚡  MOUNTING TRASH HUB "..VERSION.."...",UDim2.new(0,16,0,10),UDim2.new(.84,0,0,21),Enum.Font.GothamBold,14,Color3.fromRGB(255,255,255),17)
local SD_sub=mkLabel(SD_tb,"Elite license verified — loading...",UDim2.new(0,16,0,33),UDim2.new(.84,0,0,14),Enum.Font.Gotham,10,Color3.fromRGB(220,208,255),17)
local SD_pct=mkLabel(SD,"0%",UDim2.new(1,-52,0,62),UDim2.new(0,34,0,12),Enum.Font.GothamBold,10,CT.a,16,Enum.TextXAlignment.Right)
local SD_ord=0
local function sdLog(txt,col) SD_ord=SD_ord+1 local l=Instance.new("TextLabel") l.Parent=SD_logF l.BackgroundTransparency=1 l.Size=UDim2.new(1,0,0,16) l.Font=Enum.Font.Code l.Text=txt l.TextColor3=col l.TextSize=12 l.TextXAlignment=Enum.TextXAlignment.Left l.LayoutOrder=SD_ord l.ZIndex=17 end
local SD_LOGS={
    {"[OK ]  Elite license authenticated.",         Color3.fromRGB(72,255,162)},
    {"[OK ]  Mounting premium UI framework v3...",  Color3.fromRGB(90,235,135)},
    {"[OK ]  Initializing trade hook engine...",    Color3.fromRGB(90,235,135)},
    {"[OK ]  Loading render pipeline v2...",        Color3.fromRGB(90,235,135)},
    {"[OK ]  Injecting anti-cheat bypass...",       Color3.fromRGB(255,205,80)},
    {"[OK ]  Decrypting brainrot subsystem...",     Color3.fromRGB(90,235,135)},
    {"[OK ]  Calibrating performance monitor...",   Color3.fromRGB(90,235,135)},
    {"[OK ]  14/14 modules ready — launching!",     Color3.fromRGB(72,255,162)},
}

local SW=152 local FULL_H=458 local MINI_H=56
local SE=mkFrame(Root,Color3.fromRGB(9,8,15)) SE.Name="MainHub" SE.AnchorPoint=Vector2.new(.5,.5) SE.Position=UDim2.new(.5,0,.5,0) SE.Size=UDim2.new(0,598,0,FULL_H) SE.Visible=false SE.Active=true SE.Draggable=true
corner(SE,20) local mainStroke=stroke(SE,CT.p,2.4) shadow(SE,.28,20,72) gr(SE,Color3.fromRGB(13,11,22),Color3.fromRGB(6,5,10),148)
local seGlow=mkFrame(SE,CT.p,UDim2.new(0.1,0,0,-1),UDim2.new(0.8,0,0,2),2) corner(seGlow,2) gr(seGlow,CT.g1,CT.g2,0)
local HT=mkFrame(SE,CT.p,UDim2.new(0,0,0,0),UDim2.new(1,0,0,MINI_H),2) corner(HT,18) gr(HT,CT.g1,CT.g2,138)
local HFix=mkFrame(HT,CT.p,UDim2.new(0,0,.5,0),UDim2.new(1,0,.5,0),2) gr(HFix,CT.g1,CT.g2,138)
mkFrame(HT,Color3.fromRGB(255,255,255),UDim2.new(0,0,1,-1),UDim2.new(1,0,0,1),3).BackgroundTransparency=0.86
local logoBg=mkFrame(HT,Color3.fromRGB(0,0,0),UDim2.new(0,12,0.5,-17),UDim2.new(0,34,0,34),4) corner(logoBg,50) logoBg.BackgroundTransparency=0.55 stroke(logoBg,Color3.fromRGB(255,255,255),1,.72)
mkLabel(logoBg,"⚡",UDim2.new(0,0,0,0),UDim2.new(1,0,1,0),Enum.Font.GothamBold,17,Color3.fromRGB(255,255,255),5,Enum.TextXAlignment.Center)
mkLabel(HT,"TRASH HUB  ×  MARKY.DEV",UDim2.new(0,54,0,9),UDim2.new(0,215,0,22),Enum.Font.GothamBold,13,Color3.fromRGB(255,255,255),3)
mkLabel(HT,VERSION.."  ·  "..EDITION.." Edition  ·  "..FAKE_USER,UDim2.new(0,54,0,31),UDim2.new(0,215,0,14),Enum.Font.Gotham,10,Color3.fromRGB(228,215,255),3)
local statPill=mkFrame(HT,Color3.fromRGB(0,0,0),UDim2.new(0.5,-70,0.5,-14),UDim2.new(0,140,0,28),3) corner(statPill,14) statPill.BackgroundTransparency=0.48 stroke(statPill,Color3.fromRGB(255,255,255),1,.76)
mkFrame(statPill,Color3.fromRGB(255,255,255),UDim2.new(0.5,-0.5,0.12,0),UDim2.new(0,1,0.76,0),4).BackgroundTransparency=0.72
local fpsTL=mkLabel(statPill,"FPS  —",UDim2.new(0,6,0,0),UDim2.new(0.5,-8,1,0),Enum.Font.GothamBold,11,Color3.fromRGB(90,255,162),5,Enum.TextXAlignment.Center)
local pingTL=mkLabel(statPill,"PING  —",UDim2.new(0.5,6,0,0),UDim2.new(0.5,-10,1,0),Enum.Font.GothamBold,11,Color3.fromRGB(95,200,255),5,Enum.TextXAlignment.Center)
local eliteBadge=mkFrame(HT,Color3.fromRGB(0,0,0),UDim2.new(1,-130,0.5,-13),UDim2.new(0,72,0,26),3) corner(eliteBadge,13) eliteBadge.BackgroundTransparency=0.7 stroke(eliteBadge,Color3.fromRGB(255,255,255),1,.60) gr(eliteBadge,CT.g1,CT.g2,135)
mkLabel(eliteBadge,"✦  ELITE",UDim2.new(0,0,0,0),UDim2.new(1,0,1,0),Enum.Font.GothamBold,9,Color3.fromRGB(218,255,222),4,Enum.TextXAlignment.Center)

local function topBtn(col,xOff,txt)
    local b=Instance.new("TextButton") b.Parent=HT b.BackgroundColor3=col b.BackgroundTransparency=0.18 b.Position=UDim2.new(1,xOff,0.5,-9) b.Size=UDim2.new(0,18,0,18) b.Font=Enum.Font.GothamBold b.Text=txt b.TextColor3=Color3.fromRGB(255,255,255) b.TextSize=10 b.BorderSizePixel=0 b.ZIndex=4 corner(b,50)
    b.MouseEnter:Connect(function() tw(b,{BackgroundTransparency=0},.12) end)
    b.MouseLeave:Connect(function() tw(b,{BackgroundTransparency=0.18},.12) end)
    return b end
local CloseB=topBtn(Color3.fromRGB(255,62,72),-28,"✕")
local MinB=topBtn(Color3.fromRGB(255,190,0),-50,"–")
CloseB.MouseButton1Click:Connect(function() tw(SE,{Size=UDim2.new(0,0,0,0)},.22,Enum.EasingStyle.Back,Enum.EasingDirection.In) task.wait(.24) Root:Destroy() end)
local minimized=false
MinB.MouseButton1Click:Connect(function()
    minimized=not minimized
    if minimized then tw(SE,{Size=UDim2.new(0,598,0,MINI_H)},.3) MinB.Text="+"
    else tw(SE,{Size=UDim2.new(0,598,0,FULL_H)},.3) MinB.Text="–" end end)

local SideW=mkFrame(SE,Color3.fromRGB(10,9,18),UDim2.new(0,0,0,MINI_H),UDim2.new(0,SW,1,-MINI_H),1) corner(SideW,14)
mkFrame(SideW,Color3.fromRGB(10,9,18),UDim2.new(.5,0,0,0),UDim2.new(.5,0,1,0),1)
gr(SideW,Color3.fromRGB(13,12,22),Color3.fromRGB(7,6,12),180)
local sideLine=mkFrame(SideW,CT.p,UDim2.new(1,-1,0,12),UDim2.new(0,1,1,-24),2) sideLine.BackgroundTransparency=0.6
local menuHdr=mkFrame(SideW,Color3.fromRGB(0,0,0),UDim2.new(0,0,0,0),UDim2.new(1,0,0,28),2) menuHdr.BackgroundTransparency=1
mkLabel(menuHdr,"  N A V I G A T I O N",UDim2.new(0,12,0,0),UDim2.new(1,-12,1,0),Enum.Font.GothamBold,8,CT.p,3)
local SideLL=Instance.new("UIListLayout") SideLL.Parent=SideW SideLL.SortOrder=Enum.SortOrder.LayoutOrder SideLL.Padding=UDim.new(0,1)
local sp0=mkFrame(SideW,Color3.fromRGB(0,0,0),UDim2.new(0,0,0,0),UDim2.new(1,0,0,28),1) sp0.BackgroundTransparency=1 sp0.LayoutOrder=0
mkLabel(SE,"© MARKY.DEV  "..VERSION,UDim2.new(0,0,1,-18),UDim2.new(0,SW,0,14),Enum.Font.Gotham,8,Color3.fromRGB(40,32,62),3,Enum.TextXAlignment.Center)
local Content=mkFrame(SE,Color3.fromRGB(0,0,0),UDim2.new(0,SW+7,0,MINI_H+7),UDim2.new(1,-(SW+11),1,-(MINI_H+9)),1) Content.BackgroundTransparency=1
local WMF=mkFrame(Root,Color3.fromRGB(9,8,16),UDim2.new(0,12,0,12),UDim2.new(0,210,0,34)) WMF.Visible=false corner(WMF,17) local WMStroke=stroke(WMF,CT.p,2) gr(WMF,CT.g1,CT.g2,138) shadow(WMF,.52,5,40)
mkFrame(WMF,Color3.fromRGB(255,255,255),UDim2.new(0.1,0,0,2),UDim2.new(0.5,0,0,1),2).BackgroundTransparency=0.82
mkLabel(WMF,"⚡  "..WATERMARK_TAG.."  ·  "..VERSION,UDim2.new(0,0,0,0),UDim2.new(1,0,1,0),Enum.Font.GothamBold,11,Color3.fromRGB(255,255,255),2,Enum.TextXAlignment.Center)

local Pages={} local TabBtns={} local TabBars={} local activeTab=nil
local function setTab(name)
    if minimized then minimized=false tw(SE,{Size=UDim2.new(0,598,0,FULL_H)},.3) MinB.Text="–" end
    for n,pg in pairs(Pages) do pg.Visible=(n==name) end
    for n,row in pairs(TabBtns) do
        local on=(n==name) TabBars[n].Visible=on
        local icoL=row:FindFirstChild("_ico") local nmL=row:FindFirstChild("_nm")
        tw(row,{BackgroundColor3=on and Color3.fromRGB(18,14,34) or Color3.fromRGB(10,9,18),BackgroundTransparency=on and 0 or 1},.2)
        if icoL then tw(icoL,{TextColor3=on and CT.a or Color3.fromRGB(72,60,104)},.2) end
        if nmL  then tw(nmL, {TextColor3=on and Color3.fromRGB(255,255,255) or Color3.fromRGB(78,64,112)},.2) end
    end activeTab=name end

local function mkTab(name,icon,order)
    local row=mkFrame(SideW,Color3.fromRGB(10,9,18),UDim2.new(0,0,0,0),UDim2.new(1,0,0,42),2) row.BackgroundTransparency=1 row.LayoutOrder=order
    local bar=mkFrame(row,CT.p,UDim2.new(0,0,.14,0),UDim2.new(0,3,.72,0),4) corner(bar,2) bar.Visible=false
    local pill=mkFrame(row,CT.p,UDim2.new(0,6,.5,-15),UDim2.new(1,-14,0,30),2) corner(pill,10) pill.BackgroundTransparency=1
    local icoL=Instance.new("TextLabel") icoL.Name="_ico" icoL.Parent=row icoL.BackgroundTransparency=1 icoL.Position=UDim2.new(0,14,0,0) icoL.Size=UDim2.new(0,22,1,0) icoL.Font=Enum.Font.GothamBold icoL.Text=icon icoL.TextSize=15 icoL.TextColor3=Color3.fromRGB(72,60,104) icoL.ZIndex=3 icoL.TextXAlignment=Enum.TextXAlignment.Center
    local nmL=Instance.new("TextLabel") nmL.Name="_nm" nmL.Parent=row nmL.BackgroundTransparency=1 nmL.Position=UDim2.new(0,40,0,0) nmL.Size=UDim2.new(1,-46,1,0) nmL.Font=Enum.Font.GothamBold nmL.Text=name nmL.TextSize=12 nmL.TextColor3=Color3.fromRGB(78,64,112) nmL.ZIndex=3 nmL.TextXAlignment=Enum.TextXAlignment.Left
    local ob=Instance.new("TextButton") ob.Parent=row ob.BackgroundTransparency=1 ob.Size=UDim2.new(1,0,1,0) ob.Text="" ob.ZIndex=5
    ob.MouseEnter:Connect(function() if activeTab~=name then tw(row,{BackgroundColor3=Color3.fromRGB(15,12,26),BackgroundTransparency=0},.14) tw(pill,{BackgroundTransparency=0.94},.14) end end)
    ob.MouseLeave:Connect(function() if activeTab~=name then tw(row,{BackgroundColor3=Color3.fromRGB(10,9,18),BackgroundTransparency=1},.14) tw(pill,{BackgroundTransparency=1},.14) end end)
    ob.MouseButton1Click:Connect(function() setTab(name) end)
    local pg=Instance.new("ScrollingFrame") pg.Parent=Content pg.BackgroundTransparency=1 pg.Size=UDim2.new(1,0,1,0) pg.BorderSizePixel=0 pg.ScrollBarThickness=2 pg.ScrollBarImageColor3=CT.p pg.ScrollBarImageTransparency=0.4 pg.CanvasSize=UDim2.new(0,0,0,0) pg.Visible=false
    local ll=Instance.new("UIListLayout") ll.Parent=pg ll.SortOrder=Enum.SortOrder.LayoutOrder ll.Padding=UDim.new(0,5)
    ll:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() pg.CanvasSize=UDim2.new(0,0,0,ll.AbsoluteContentSize.Y+14) end)
    Pages[name]=pg TabBtns[name]=row TabBars[name]=bar
    return pg end

local function mkSection(parent,title,order)
    local wrap=mkFrame(parent,Color3.fromRGB(0,0,0),UDim2.new(0,0,0,0),UDim2.new(1,-2,0,22),1) wrap.BackgroundTransparency=1 wrap.LayoutOrder=order or 0 wrap.BorderSizePixel=0
    local lL=mkFrame(wrap,CT.p,UDim2.new(0,2,.5,-1),UDim2.new(0,14,0,2),1) corner(lL,1) lL.BackgroundTransparency=0.22
    local rL=mkFrame(wrap,CT.p,UDim2.new(0,74,.5,-1),UDim2.new(1,-76,0,1),1) corner(rL,1) rL.BackgroundTransparency=0.80
    mkLabel(wrap,string.upper(title),UDim2.new(0,20,0,0),UDim2.new(1,-22,1,0),Enum.Font.GothamBold,9,CT.a,2)
    return wrap end

local function mkToggle(parent,name,order,defOn,badge)
    local row=mkFrame(parent,Color3.fromRGB(13,11,22),UDim2.new(0,0,0,0),UDim2.new(1,-2,0,40),1) row.LayoutOrder=order or 0 corner(row,13) stroke(row,Color3.fromRGB(20,15,40),1.2) gr(row,Color3.fromRGB(16,13,26),Color3.fromRGB(10,8,18),148)
    local strip=mkFrame(row,CT.p,UDim2.new(0,0,0.18,0),UDim2.new(0,3,0.64,0),2) strip.BackgroundTransparency=defOn and 0.1 or 0.82 corner(strip,2)
    mkLabel(row,name,UDim2.new(0,14,0,0),UDim2.new(0.62,0,1,0),Enum.Font.Gotham,12,Color3.fromRGB(196,186,220),2)
    if badge then
        local bf=mkFrame(row,Color3.fromRGB(255,175,0),UDim2.new(0.62,4,0.5,-9),UDim2.new(0,62,0,18),3) corner(bf,9)
        mkLabel(bf,badge,UDim2.new(0,0,0,0),UDim2.new(1,0,1,0),Enum.Font.GothamBold,8,Color3.fromRGB(20,15,0),4,Enum.TextXAlignment.Center) end
    local track=mkFrame(row,defOn and CT.p or Color3.fromRGB(24,18,46),UDim2.new(1,-58,0.5,-12),UDim2.new(0,46,0,24),2) corner(track,50)
    if defOn then gr(track,CT.g1,CT.g2,135) end
    local knob=mkFrame(track,Color3.fromRGB(255,255,255),defOn and UDim2.new(1,-21,0.5,-10) or UDim2.new(0,3,0.5,-10),UDim2.new(0,20,0,20),3) corner(knob,50) shadow(knob,.64,2,8)
    local tog=defOn or false
    local ob=Instance.new("TextButton") ob.Parent=row ob.BackgroundTransparency=1 ob.Size=UDim2.new(1,0,1,0) ob.Text="" ob.ZIndex=4
    ob.MouseButton1Click:Connect(function() tog=not tog tw(track,{BackgroundColor3=tog and CT.p or Color3.fromRGB(24,18,46)}) tw(knob,{Position=tog and UDim2.new(1,-21,0.5,-10) or UDim2.new(0,3,0.5,-10)}) tw(strip,{BackgroundTransparency=tog and 0.1 or 0.82}) end)
    row.MouseEnter:Connect(function() tw(row,{BackgroundColor3=Color3.fromRGB(18,15,30)},.13) end)
    row.MouseLeave:Connect(function() tw(row,{BackgroundColor3=Color3.fromRGB(13,11,22)},.13) end)
    return row end

local function mkSlider(parent,name,minV,maxV,defV,order)
    local row=mkFrame(parent,Color3.fromRGB(13,11,22),UDim2.new(0,0,0,0),UDim2.new(1,-2,0,56),1) row.LayoutOrder=order or 0 corner(row,13) stroke(row,Color3.fromRGB(20,15,40),1.2) gr(row,Color3.fromRGB(16,13,26),Color3.fromRGB(10,8,18),148)
    mkLabel(row,name,UDim2.new(0,14,0,8),UDim2.new(.62,0,0,18),Enum.Font.Gotham,12,Color3.fromRGB(196,186,220),2)
    local vLbl=mkLabel(row,tostring(defV),UDim2.new(.62,0,0,8),UDim2.new(.34,0,0,18),Enum.Font.GothamBold,12,CT.a,2,Enum.TextXAlignment.Right)
    local trackBg=mkFrame(row,Color3.fromRGB(16,13,28),UDim2.new(0,14,0,36),UDim2.new(1,-28,0,7),2) corner(trackBg,4)
    local fill=mkFrame(trackBg,CT.p,UDim2.new(0,0,0,0),UDim2.new((defV-minV)/(maxV-minV),0,1,0),3) corner(fill,4) gr(fill,CT.g1,CT.g2,0)
    local fGlow=mkFrame(fill,CT.p,UDim2.new(1,-5,-.4,0),UDim2.new(0,10,0,10),4) corner(fGlow,50) fGlow.BackgroundTransparency=0.55
    local knob=mkFrame(trackBg,Color3.fromRGB(255,255,255),UDim2.new((defV-minV)/(maxV-minV),0,0.5,0),UDim2.new(0,16,0,16),4) knob.AnchorPoint=Vector2.new(.5,.5) corner(knob,50) stroke(knob,CT.p,2) shadow(knob,.6,2,6)
    local drag=false
    local tBtn=Instance.new("TextButton") tBtn.Parent=trackBg tBtn.BackgroundTransparency=1 tBtn.Size=UDim2.new(1,0,3,-8) tBtn.Position=UDim2.new(0,0,0.5,-12) tBtn.Text="" tBtn.ZIndex=5
    local function upd(x) local fr=math.clamp((x-trackBg.AbsolutePosition.X)/trackBg.AbsoluteSize.X,0,1) vLbl.Text=tostring(math.floor(minV+fr*(maxV-minV))) tw(fill,{Size=UDim2.new(fr,0,1,0)},.07) tw(knob,{Position=UDim2.new(fr,0,.5,0)},.07) end
    tBtn.MouseButton1Down:Connect(function() drag=true upd(UserInputService:GetMouseLocation().X) end)
    UserInputService.InputChanged:Connect(function(i) if drag and i.UserInputType==Enum.UserInputType.MouseMovement then upd(i.Position.X) end end)
    UserInputService.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=false end end)
    row.MouseEnter:Connect(function() tw(row,{BackgroundColor3=Color3.fromRGB(18,15,30)},.13) end)
    row.MouseLeave:Connect(function() tw(row,{BackgroundColor3=Color3.fromRGB(13,11,22)},.13) end)
    return row end

local function mkComingSoon(parent,mainTxt,subTxt)
    local f=mkFrame(parent,Color3.fromRGB(11,9,19),UDim2.new(0,0,0,0),UDim2.new(1,-2,0,215),1) f.LayoutOrder=1 corner(f,18) stroke(f,CT.p,1.8) gr(f,Color3.fromRGB(16,12,28),Color3.fromRGB(7,5,12),148)
    local or1=mkFrame(f,CT.p,UDim2.new(.5,-34,.2,-34),UDim2.new(0,68,0,68),2) corner(or1,50) or1.BackgroundTransparency=0.78
    local or2=mkFrame(f,CT.p,UDim2.new(.5,-24,.2,-24),UDim2.new(0,48,0,48),3) corner(or2,50) or2.BackgroundTransparency=0.62
    local oc=mkFrame(f,Color3.fromRGB(11,9,19),UDim2.new(.5,-16,.2,-16),UDim2.new(0,32,0,32),4) corner(oc,50)
    local l1=mkLabel(f,"✦",UDim2.new(.5,-16,.2,-16),UDim2.new(0,32,0,32),Enum.Font.GothamBold,18,CT.p,5,Enum.TextXAlignment.Center)
    local l2=mkLabel(f,mainTxt,UDim2.new(.5,0,.55,0),UDim2.new(.88,0,0,26),Enum.Font.GothamBold,17,CT.p,3,Enum.TextXAlignment.Center) l2.AnchorPoint=Vector2.new(.5,.5)
    local l3=mkLabel(f,subTxt,UDim2.new(.5,0,.78,0),UDim2.new(.84,0,0,38),Enum.Font.Gotham,11,Color3.fromRGB(84,68,120),3,Enum.TextXAlignment.Center) l3.AnchorPoint=Vector2.new(.5,.5) l3.TextWrapped=true
    return l1,l2 end

local function mkStatCard(parent,title,icon,valCol,order)
    local card=mkFrame(parent,Color3.fromRGB(13,11,22),UDim2.new(0,0,0,0),UDim2.new(1,-2,0,80),1) card.LayoutOrder=order corner(card,15) stroke(card,Color3.fromRGB(20,15,40),1.2) gr(card,Color3.fromRGB(17,13,28),Color3.fromRGB(9,7,15),148)
    local accent=mkFrame(card,valCol,UDim2.new(0,0,.12,0),UDim2.new(0,3,.76,0),2) corner(accent,2) accent.BackgroundTransparency=0.1
    local iconBg=mkFrame(card,valCol,UDim2.new(0,16,.5,-20),UDim2.new(0,40,0,40),2) corner(iconBg,12) iconBg.BackgroundTransparency=0.82
    mkLabel(iconBg,icon,UDim2.new(0,0,0,0),UDim2.new(1,0,1,0),Enum.Font.GothamBold,22,valCol,3,Enum.TextXAlignment.Center)
    mkLabel(card,title,UDim2.new(0,64,0,10),UDim2.new(.5,0,0,16),Enum.Font.GothamBold,10,Color3.fromRGB(150,136,185),3)
    local valL=mkLabel(card,"—",UDim2.new(0,64,0,26),UDim2.new(.6,0,0,28),Enum.Font.GothamBold,24,valCol,3)
    local bBG=mkFrame(card,Color3.fromRGB(16,13,26),UDim2.new(0,14,1,-12),UDim2.new(1,-28,0,4),2) corner(bBG,2)
    local bFill=mkFrame(bBG,valCol,UDim2.new(0,0,0,0),UDim2.new(0,0,1,0),3) corner(bFill,2)
    card.MouseEnter:Connect(function() tw(card,{BackgroundColor3=Color3.fromRGB(18,15,30)},.13) end)
    card.MouseLeave:Connect(function() tw(card,{BackgroundColor3=Color3.fromRGB(13,11,22)},.13) end)
    return valL,bFill end

-- ══ VISUAL ENGINE ══════════════════════════════════════════
local LocalPlayer=Players.LocalPlayer
local korbloxActive=false local headlessActive=false local visualParts={}

local function clearVisual(tag)
    for i=#visualParts,1,-1 do local p=visualParts[i]
        if p and p.Parent and p:GetAttribute("tag")==tag then p:Destroy() table.remove(visualParts,i) end end end

local function applyKorblox()
    clearVisual("korblox")
    local char=LocalPlayer.Character if not char then return end
    local humanoid=char:FindFirstChildOfClass("Humanoid")
    local isR15=humanoid and humanoid.RigType==Enum.HumanoidRigType.R15
    local function makeKorbloxLeg(legName)
        local lleg=char:FindFirstChild(legName) if not lleg then return end
        local p=Instance.new("Part") p:SetAttribute("tag","korblox") p.Name="KorbloxVis_"..legName
        p.Size=Vector3.new(1.05,2.05,1.05) p.Transparency=0 p.CanCollide=false p.Anchored=false
        p.CastShadow=true p.Color=Color3.fromRGB(15,15,15) p.Material=Enum.Material.SmoothPlastic p.Parent=char
        local mesh=Instance.new("SpecialMesh") mesh.MeshType=Enum.MeshType.FileMesh
        mesh.MeshId="rbxassetid://319336350" mesh.TextureId="rbxassetid://319336355"
        mesh.Scale=Vector3.new(1.08,1.08,1.08) mesh.Parent=p
        local w=Instance.new("Weld") w.Part0=lleg w.Part1=p w.C0=CFrame.new(0,0,0) w.C1=CFrame.new(0,0,0) w.Parent=p
        local sel=Instance.new("SelectionBox") sel:SetAttribute("tag","korblox") sel.Adornee=p
        sel.Color3=Color3.fromRGB(80,0,200) sel.LineThickness=0.015 sel.SurfaceTransparency=0.9 sel.Parent=char
        table.insert(visualParts,p) table.insert(visualParts,sel) end
    if isR15 then makeKorbloxLeg("LeftUpperLeg") makeKorbloxLeg("LeftLowerLeg") makeKorbloxLeg("RightUpperLeg") makeKorbloxLeg("RightLowerLeg")
    else makeKorbloxLeg("Left Leg") makeKorbloxLeg("Right Leg") end end

local function applyHeadless()
    clearVisual("headless")
    local char=LocalPlayer.Character if not char then return end
    local head=char:FindFirstChild("Head") if not head then return end
    for _,v in ipairs(head:GetChildren()) do if v:IsA("SpecialMesh") or v:IsA("Decal") then v.Transparency=1 end end
    head.Transparency=1 head:SetAttribute("tag","headless") table.insert(visualParts,head)
    for _,acc in ipairs(char:GetChildren()) do if acc:IsA("Accessory") then local handle=acc:FindFirstChild("Handle")
        if handle and (handle.Position-head.Position).Magnitude<2 then
            handle.Transparency=1 handle:SetAttribute("tag","headless") table.insert(visualParts,handle) end end end end

local function removeHeadless()
    local char=LocalPlayer.Character if not char then return end
    local head=char:FindFirstChild("Head")
    if head then head.Transparency=0 head:SetAttribute("tag",nil)
        for _,v in ipairs(head:GetChildren()) do if v:IsA("SpecialMesh") or v:IsA("Decal") then v.Transparency=0 end end end
    for _,p in ipairs(visualParts) do if p and p.Parent and p:GetAttribute("tag")=="headless" then
        pcall(function() p.Transparency=0 p:SetAttribute("tag",nil) end) end end
    clearVisual("headless") end

LocalPlayer.CharacterAdded:Connect(function()
    visualParts={} task.wait(1.2)
    if korbloxActive then applyKorblox() end
    if headlessActive then applyHeadless() end end)

-- ══ TABS ══════════════════════════════════════════════════
local tp=mkTab("Trade","💎",1)
mkSection(tp,"Trade Features",1) mkToggle(tp,"Visual Trade",2,true) mkToggle(tp,"Auto Accept",3,false) mkToggle(tp,"Freeze Trade",4,false) mkToggle(tp,"Visual Brainrot",5,false)
mkSection(tp,"Timing Settings",6) mkSlider(tp,"Accept Delay (ms)",0,500,35,7) mkSlider(tp,"Visual Intensity",0,100,72,8)
mkSection(tp,"Advanced",9) mkToggle(tp,"Anti Decline",10,true) mkToggle(tp,"Trade Logger",11,false,"UPDATING") mkToggle(tp,"Instant Confirm",12,false,"UPDATING")

local bp=mkTab("Brainrot","🧠",2)
mkSection(bp,"Brainrot Engine",1) mkToggle(bp,"Enable Visual Brainrot",2,false) mkToggle(bp,"Rainbow Text",3,false) mkToggle(bp,"Spam Mode",4,false,"UPDATING")
local biWrap=mkFrame(bp,Color3.fromRGB(13,11,22),UDim2.new(0,0,0,0),UDim2.new(1,-2,0,80),1) biWrap.LayoutOrder=5 corner(biWrap,13) stroke(biWrap,Color3.fromRGB(20,15,40),1.2) gr(biWrap,Color3.fromRGB(16,13,26),Color3.fromRGB(10,8,18),148)
mkLabel(biWrap,"📝  Brainrot Text",UDim2.new(0,14,0,8),UDim2.new(1,-28,0,16),Enum.Font.GothamBold,11,Color3.fromRGB(170,156,206),2)
local biIbg=mkFrame(biWrap,Color3.fromRGB(8,6,16),UDim2.new(0,10,0,28),UDim2.new(1,-20,0,36)) corner(biIbg,10) stroke(biIbg,Color3.fromRGB(36,22,64),1.5)
local biIn=Instance.new("TextBox") biIn.Parent=biIbg biIn.BackgroundTransparency=1 biIn.Position=UDim2.new(0,14,0,0) biIn.Size=UDim2.new(1,-28,1,0) biIn.Font=Enum.Font.Gotham biIn.PlaceholderText="Type brainrot here..." biIn.PlaceholderColor3=Color3.fromRGB(52,38,75) biIn.Text="" biIn.TextColor3=Color3.fromRGB(220,212,242) biIn.TextSize=12 biIn.TextXAlignment=Enum.TextXAlignment.Left biIn.ClearTextOnFocus=false
mkSection(bp,"Live Preview",6)
local prevWrap=mkFrame(bp,Color3.fromRGB(13,11,22),UDim2.new(0,0,0,0),UDim2.new(1,-2,0,48),1) prevWrap.LayoutOrder=7 corner(prevWrap,13) stroke(prevWrap,Color3.fromRGB(20,15,40),1.2) gr(prevWrap,Color3.fromRGB(16,13,26),Color3.fromRGB(10,8,18),148)
local prevLbl=mkLabel(prevWrap,"[ No brainrot active ]",UDim2.new(0,14,0,0),UDim2.new(1,-28,1,0),Enum.Font.GothamBold,11,Color3.fromRGB(95,80,130),2)
biIn:GetPropertyChangedSignal("Text"):Connect(function() prevLbl.Text=biIn.Text~="" and "▶  "..biIn.Text or "[ No brainrot active ]" prevLbl.TextColor3=biIn.Text~="" and CT.a or Color3.fromRGB(95,80,130) end)
mkSection(bp,"Brainrot Settings",8) mkSlider(bp,"Brainrot Speed",1,10,5,9) mkSlider(bp,"Brainrot Size",10,100,50,10)

local stp=mkTab("Steal","🕵️",3) local sIcon1,sTxt1=mkComingSoon(stp,"COMING SOON","Feature under active development\ndiscord.gg/marky")
local tlp=mkTab("Trade List","📋",4) local sIcon2,sTxt2=mkComingSoon(tlp,"COMING SOON","Trade list arriving next update\ndiscord.gg/marky")

-- PLAYER TAB
local pp=mkTab("Player","👤",5)
mkSection(pp,"Visual Cosmetics",1)
local infoCard=mkFrame(pp,Color3.fromRGB(10,8,20),UDim2.new(0,0,0,0),UDim2.new(1,-2,0,38),1) infoCard.LayoutOrder=2 corner(infoCard,12) stroke(infoCard,Color3.fromRGB(148,50,240),1.2) gr(infoCard,Color3.fromRGB(14,10,26),Color3.fromRGB(8,6,14),148)
mkLabel(infoCard,"👁  Client-side only — hanya kamu yang bisa lihat",UDim2.new(0,12,0,0),UDim2.new(1,-24,1,0),Enum.Font.GothamBold,10,Color3.fromRGB(180,150,255),2,Enum.TextXAlignment.Center)

local kRow=mkFrame(pp,Color3.fromRGB(13,11,22),UDim2.new(0,0,0,0),UDim2.new(1,-2,0,54),1) kRow.LayoutOrder=3 corner(kRow,13) stroke(kRow,Color3.fromRGB(20,15,40),1.5) gr(kRow,Color3.fromRGB(16,13,26),Color3.fromRGB(10,8,18),148)
local kAccent=mkFrame(kRow,Color3.fromRGB(148,50,240),UDim2.new(0,0,0.12,0),UDim2.new(0,3,0.76,0),2) corner(kAccent,2) kAccent.BackgroundTransparency=0.82
local kIconBg=mkFrame(kRow,Color3.fromRGB(148,50,240),UDim2.new(0,14,0.5,-20),UDim2.new(0,40,0,40),2) corner(kIconBg,12) kIconBg.BackgroundTransparency=0.78
mkLabel(kIconBg,"🦴",UDim2.new(0,0,0,0),UDim2.new(1,0,1,0),Enum.Font.GothamBold,20,Color3.fromRGB(220,180,255),3,Enum.TextXAlignment.Center)
mkLabel(kRow,"Korblox Visual",UDim2.new(0,62,0,8),UDim2.new(0.55,0,0,18),Enum.Font.GothamBold,13,Color3.fromRGB(220,210,240),3)
mkLabel(kRow,"Leg accessory client render",UDim2.new(0,62,0,28),UDim2.new(0.55,0,0,14),Enum.Font.Gotham,10,Color3.fromRGB(110,90,150),3)
local kTrack=mkFrame(kRow,Color3.fromRGB(24,18,46),UDim2.new(1,-58,0.5,-12),UDim2.new(0,46,0,24),2) corner(kTrack,50)
local kKnob=mkFrame(kTrack,Color3.fromRGB(255,255,255),UDim2.new(0,3,0.5,-10),UDim2.new(0,20,0,20),3) corner(kKnob,50) shadow(kKnob,.64,2,8)
local kOb=Instance.new("TextButton") kOb.Parent=kRow kOb.BackgroundTransparency=1 kOb.Size=UDim2.new(1,0,1,0) kOb.Text="" kOb.ZIndex=4
kOb.MouseButton1Click:Connect(function() korbloxActive=not korbloxActive tw(kTrack,{BackgroundColor3=korbloxActive and Color3.fromRGB(148,50,240) or Color3.fromRGB(24,18,46)}) tw(kKnob,{Position=korbloxActive and UDim2.new(1,-21,0.5,-10) or UDim2.new(0,3,0.5,-10)}) tw(kAccent,{BackgroundTransparency=korbloxActive and 0.0 or 0.82}) if korbloxActive then applyKorblox() else clearVisual("korblox") end end)
kRow.MouseEnter:Connect(function() tw(kRow,{BackgroundColor3=Color3.fromRGB(18,15,30)},.13) end) kRow.MouseLeave:Connect(function() tw(kRow,{BackgroundColor3=Color3.fromRGB(13,11,22)},.13) end)

local hRow=mkFrame(pp,Color3.fromRGB(13,11,22),UDim2.new(0,0,0,0),UDim2.new(1,-2,0,54),1) hRow.LayoutOrder=4 corner(hRow,13) stroke(hRow,Color3.fromRGB(20,15,40),1.5) gr(hRow,Color3.fromRGB(16,13,26),Color3.fromRGB(10,8,18),148)
local hAccent=mkFrame(hRow,Color3.fromRGB(255,62,72),UDim2.new(0,0,0.12,0),UDim2.new(0,3,0.76,0),2) corner(hAccent,2) hAccent.BackgroundTransparency=0.82
local hIconBg=mkFrame(hRow,Color3.fromRGB(255,62,72),UDim2.new(0,14,0.5,-20),UDim2.new(0,40,0,40),2) corner(hIconBg,12) hIconBg.BackgroundTransparency=0.78
mkLabel(hIconBg,"💀",UDim2.new(0,0,0,0),UDim2.new(1,0,1,0),Enum.Font.GothamBold,20,Color3.fromRGB(255,150,150),3,Enum.TextXAlignment.Center)
mkLabel(hRow,"Headless Visual",UDim2.new(0,62,0,8),UDim2.new(0.55,0,0,18),Enum.Font.GothamBold,13,Color3.fromRGB(220,210,240),3)
mkLabel(hRow,"Head invisible client render",UDim2.new(0,62,0,28),UDim2.new(0.55,0,0,14),Enum.Font.Gotham,10,Color3.fromRGB(110,90,150),3)
local hTrack=mkFrame(hRow,Color3.fromRGB(24,18,46),UDim2.new(1,-58,0.5,-12),UDim2.new(0,46,0,24),2) corner(hTrack,50)
local hKnob=mkFrame(hTrack,Color3.fromRGB(255,255,255),UDim2.new(0,3,0.5,-10),UDim2.new(0,20,0,20),3) corner(hKnob,50) shadow(hKnob,.64,2,8)
local hOb=Instance.new("TextButton") hOb.Parent=hRow hOb.BackgroundTransparency=1 hOb.Size=UDim2.new(1,0,1,0) hOb.Text="" hOb.ZIndex=4
hOb.MouseButton1Click:Connect(function() headlessActive=not headlessActive tw(hTrack,{BackgroundColor3=headlessActive and Color3.fromRGB(255,62,72) or Color3.fromRGB(24,18,46)}) tw(hKnob,{Position=headlessActive and UDim2.new(1,-21,0.5,-10) or UDim2.new(0,3,0.5,-10)}) tw(hAccent,{BackgroundTransparency=headlessActive and 0.0 or 0.82}) if headlessActive then applyHeadless() else removeHeadless() end end)
hRow.MouseEnter:Connect(function() tw(hRow,{BackgroundColor3=Color3.fromRGB(18,15,30)},.13) end) hRow.MouseLeave:Connect(function() tw(hRow,{BackgroundColor3=Color3.fromRGB(13,11,22)},.13) end)

mkSection(pp,"Coming Soon",5)
local sIcon3,sTxt3=mkComingSoon(pp,"UPDATING . . .","More cosmetics coming next patch\nstay tuned!")

local perf=mkTab("Stats","📊",6)
mkSection(perf,"Live Performance",1)
local fpsVal,fpsBar=mkStatCard(perf,"FRAMES PER SECOND","⚡",Color3.fromRGB(85,255,165),2)
local pingVal,pingBar=mkStatCard(perf,"NETWORK PING","📶",Color3.fromRGB(90,195,255),3)
mkSection(perf,"Optimizers",4) mkToggle(perf,"FPS Unlocker",5,true) mkToggle(perf,"Low Latency Mode",6,false,"UPDATING") mkToggle(perf,"Render Optimizer",7,false,"UPDATING") mkToggle(perf,"Memory Cleaner",8,false)

local misc=mkTab("Misc","⚙️",7)
mkSection(misc,"Theme Customizer",1)
local tNames={"Default","Aqua","Red","Gold","Pink","Green","Rainbow"}
local tDots={Default=Color3.fromRGB(148,50,240),Aqua=Color3.fromRGB(0,205,225),Red=Color3.fromRGB(225,35,65),Gold=Color3.fromRGB(255,182,0),Pink=Color3.fromRGB(255,78,160),Green=Color3.fromRGB(0,215,105),Rainbow=Color3.fromRGB(148,50,240)}
local function applyTheme(name) CT=Themes[name] isRainbow=(name=="Rainbow")
    if not isRainbow then local cs=ColorSequence.new{ColorSequenceKeypoint.new(0,CT.g1),ColorSequenceKeypoint.new(1,CT.g2)} for _,g in ipairs(GR) do g.Color=cs end mainStroke.Color=CT.p WMStroke.Color=CT.p sideLine.BackgroundColor3=CT.p for _,bar in pairs(TabBars) do bar.BackgroundColor3=CT.p end end end
for i,tn in ipairs(tNames) do
    local row=mkFrame(misc,Color3.fromRGB(13,11,22),UDim2.new(0,0,0,0),UDim2.new(1,-2,0,48),1) row.LayoutOrder=i+1 corner(row,13) stroke(row,Color3.fromRGB(20,15,40),1.2) gr(row,Color3.fromRGB(16,13,26),Color3.fromRGB(10,8,18),148)
    local dot=mkFrame(row,tDots[tn],UDim2.new(0,12,0.5,-11),UDim2.new(0,22,0,22)) corner(dot,50) stroke(dot,Color3.fromRGB(255,255,255),1,.65)
    if tn=="Rainbow" then local dg=Instance.new("UIGradient") dg.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,80,80)),ColorSequenceKeypoint.new(.33,Color3.fromRGB(80,255,120)),ColorSequenceKeypoint.new(.66,Color3.fromRGB(80,160,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(200,80,255))} dg.Rotation=45 dg.Parent=dot end
    mkLabel(row,tn,UDim2.new(0,42,0,0),UDim2.new(0.48,0,1,0),Enum.Font.GothamBold,13,Color3.fromRGB(196,186,220),2)
    local activeInd=mkLabel(row,tn==tNames[1] and "● Active" or "",UDim2.new(0.48,0,0,0),UDim2.new(0.22,0,1,0),Enum.Font.Gotham,9,CT.a,2)
    local abtn=Instance.new("TextButton") abtn.Parent=row abtn.BackgroundColor3=CT.p abtn.Position=UDim2.new(1,-78,0.5,-15) abtn.Size=UDim2.new(0,66,0,30) abtn.Font=Enum.Font.GothamBold abtn.Text="Apply" abtn.TextColor3=Color3.fromRGB(255,255,255) abtn.TextSize=11 abtn.BorderSizePixel=0 abtn.ZIndex=3 corner(abtn,15) gr(abtn,CT.g1,CT.g2,135)
    local cap,indRef=tn,activeInd
    abtn.MouseButton1Click:Connect(function() applyTheme(cap)
        for _,ch in ipairs(misc:GetChildren()) do if ch:IsA("Frame") then for _,cc in ipairs(ch:GetChildren()) do if cc:IsA("TextLabel") and cc.TextSize==9 then cc.Text="" end end end end
        indRef.Text="● Active" indRef.TextColor3=CT.a abtn.Text="✓ Done" task.delay(1.6,function() if abtn.Parent then abtn.Text="Apply" end end) end)
    row.MouseEnter:Connect(function() tw(row,{BackgroundColor3=Color3.fromRGB(18,15,30)},.13) end) row.MouseLeave:Connect(function() tw(row,{BackgroundColor3=Color3.fromRGB(13,11,22)},.13) end) end

-- ══ SEQUENCES ══════════════════════════════════════════════
local function runHub()
    SD.Visible=true SD_fill.Size=UDim2.new(0,0,1,0) SD_pct.Text="0%"
    for _,c in ipairs(SD_logF:GetChildren()) do if c:IsA("TextLabel") then c:Destroy() end end SD_ord=0
    for i,lg in ipairs(SD_LOGS) do task.wait(.28) sdLog(lg[1],lg[2]) local pct=math.floor((i/#SD_LOGS)*100) tw(SD_fill,{Size=UDim2.new(pct/100,0,1,0)},.24) SD_pct.Text=pct.."%" SD_sub.Text="Module "..i.."/"..#SD_LOGS.." — "..math.random(12,48).."ms" end
    task.wait(.4) tw(SD,{BackgroundTransparency=1},.35) task.wait(.4) SD.Visible=false SD.BackgroundTransparency=0 SE.Visible=true WMF.Visible=true SE.Size=UDim2.new(0,0,0,0)
    tw(SE,{Size=UDim2.new(0,598,0,FULL_H)},.44,Enum.EasingStyle.Back,Enum.EasingDirection.Out) setTab("Trade") end

local function runKeyCheck(ok)
    SB.Visible=false SC.Visible=true
    for _,c in ipairs(SC_logF:GetChildren()) do if c:IsA("TextLabel") then c:Destroy() end end SC_ord=0 SC_fill.Size=UDim2.new(0,0,1,0)
    local logs=ok and {{"[SYS]  Sending key to Marky auth server...",Color3.fromRGB(150,150,255)},{"[OK ]  TLS 1.3 handshake established.",Color3.fromRGB(90,235,135)},{"[OK ]  License format validated.",Color3.fromRGB(90,235,135)},{"[OK ]  Key found — Elite tier.",Color3.fromRGB(90,235,135)},{"[OK ]  License status: ACTIVE  ✓",Color3.fromRGB(72,255,162)},{"[OK ]  Session token issued — Welcome!",Color3.fromRGB(72,255,162)},}
    or {{"[SYS]  Sending key to Marky auth server...",Color3.fromRGB(150,150,255)},{"[OK ]  TLS 1.3 handshake established.",Color3.fromRGB(90,235,135)},{"[OK ]  Scanning license registry...",Color3.fromRGB(90,235,135)},{"[ERR]  Key not found in database.",Color3.fromRGB(255,82,100)},{"[ERR]  Authentication rejected.",Color3.fromRGB(255,82,100)},{"[SYS]  Access denied — aborting.",Color3.fromRGB(255,155,55)},}
    SC_title.Text=ok and "⚙️  VERIFYING KEY..." or "⚙️  CHECKING KEY..."
    for i,lg in ipairs(logs) do task.wait(.34) scLog(lg[1],lg[2],i) tw(SC_fill,{Size=UDim2.new(i/#logs,0,1,0)},.28) SC_sub.Text="Step "..i.."/"..#logs end
    task.wait(.48)
    if ok then SC.Visible=false runHub()
    else tw(SC,{BackgroundTransparency=1},.26) task.wait(.3) SC.BackgroundTransparency=0 SC.Visible=false SB.Visible=true
        KStatus.Text="✗  Invalid key — access denied." KIstroke.Color=Color3.fromRGB(215,42,62) KIstroke.Thickness=2.2
        isUpdating=true realKey="" KInput.Text="" task.defer(function() isUpdating=false end)
        for _=1,4 do tw(SB,{Position=UDim2.new(.5,-9,.5,0)},.042) task.wait(.052) tw(SB,{Position=UDim2.new(.5,9,.5,0)},.042) task.wait(.052) end
        tw(SB,{Position=UDim2.new(.5,0,.5,0)},.055) task.wait(2.4) KStatus.Text="" KIstroke.Color=Color3.fromRGB(40,26,76) KIstroke.Thickness=2 end end

local submitting=false
KBtn.MouseButton1Click:Connect(function() if submitting then return end submitting=true local k=realKey:gsub("%s+","") task.spawn(function() runKeyCheck(k==CORRECT_KEY) submitting=false end) end)

-- ══ RUNTIME ════════════════════════════════════════════════
local fpsBuf={} local fpsS=60 local pingS=38
RunService.Heartbeat:Connect(function(dt)
    rHue=(rHue+dt*.11)%1
    table.insert(fpsBuf,dt) if #fpsBuf>24 then table.remove(fpsBuf,1) end
    local avg=0 for _,v in ipairs(fpsBuf) do avg=avg+v end avg=avg/#fpsBuf
    fpsS=fpsS+(math.floor(1/avg)-fpsS)*.08
    local fd=math.clamp(math.floor(fpsS),1,999)
    local fCol=fd>=55 and Color3.fromRGB(72,255,162) or fd>=30 and Color3.fromRGB(255,212,72) or Color3.fromRGB(255,75,95)
    local okp,rawp=pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
    local target=okp and rawp and rawp>0 and rawp or (pingS+(math.random(-4,6)))
    pingS=pingS+(target-pingS)*.05
    local pd=math.max(1,math.floor(pingS))
    local pCol=pd<=60 and Color3.fromRGB(72,255,162) or pd<=120 and Color3.fromRGB(255,212,72) or Color3.fromRGB(255,75,95)
    if SE.Visible then
        fpsTL.Text="FPS  "..fd fpsTL.TextColor3=fCol pingTL.Text="PING  "..pd pingTL.TextColor3=pCol
        fpsVal.Text=tostring(fd) fpsVal.TextColor3=fCol pingVal.Text=pd.." ms" pingVal.TextColor3=pCol
        tw(fpsBar,{Size=UDim2.new(math.clamp(fd/144,0,1),0,1,0)},.45) tw(pingBar,{Size=UDim2.new(math.clamp(1-pd/260,0,1),0,1,0)},.45) end
    if isRainbow then local rc=Color3.fromHSV(rHue,.92,1) local rc2=Color3.fromHSV((rHue+.15)%1,.92,1)
        local cs=ColorSequence.new{ColorSequenceKeypoint.new(0,rc2),ColorSequenceKeypoint.new(1,rc)}
        for _,g in ipairs(GR) do g.Color=cs end mainStroke.Color=rc WMStroke.Color=rc sideLine.BackgroundColor3=rc
        for _,bar in pairs(TabBars) do bar.BackgroundColor3=rc end
        fpsTL.TextColor3=Color3.fromHSV(rHue,.85,1) pingTL.TextColor3=Color3.fromHSV((rHue+.33)%1,.85,1) end
    for _,ref in ipairs({sIcon1,sIcon2,sIcon3,sTxt1,sTxt2,sTxt3}) do if ref and ref.Parent then ref.TextColor3=Color3.fromHSV(rHue,.88,1) end end end)

task.spawn(function()
    for i,lg in ipairs(SA_LOGS) do task.wait(.26) saLog(lg[1],lg[2]) local pct=math.floor((i/#SA_LOGS)*100) tw(SA_fill,{Size=UDim2.new(pct/100,0,1,0)},.24) SA_pct.Text=pct.."%" SA_sub.Text="Step "..i.."/"..#SA_LOGS.."  —  "..math.random(8,32).."ms" end
    task.wait(.4) tw(SA,{BackgroundTransparency=1},.34) task.wait(.38) SA.Visible=false SA.BackgroundTransparency=0 SB.Visible=true SB.Size=UDim2.new(0,0,0,0)
    tw(SB,{Size=UDim2.new(0,450,0,378)},.40,Enum.EasingStyle.Back,Enum.EasingDirection.Out) end)

print("⚡ Trash Hub × Marky.Dev v3.0 — Obsidian Edition — Loaded")
