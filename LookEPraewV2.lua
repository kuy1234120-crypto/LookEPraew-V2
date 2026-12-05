local P,R,U,L,M,V=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("Lighting"),game.Players.LocalPlayer:GetMouse(),game:GetService("VirtualInputManager")
local LP,Cam=P.LocalPlayer,workspace.CurrentCamera
local ok,pg=pcall(function()return gethui()end);if not ok or not pg then pg=game:GetService("CoreGui")end
if pg:FindFirstChild("LEP_V2")then pg.LEP_V2:Destroy()end

local sg=Instance.new("ScreenGui",pg);sg.Name="LEP_V2";sg.ResetOnSpawn=false;sg.IgnoreGuiInset=true
local fov=Instance.new("Frame",sg);fov.AnchorPoint=Vector2.new(0.5,0.5);fov.Position=UDim2.new(0.5,0,0.5,0);fov.Size=UDim2.new(0,200,0,200);fov.BackgroundTransparency=1;fov.Visible=false
Instance.new("UICorner",fov).CornerRadius=UDim.new(1,0);local fs=Instance.new("UIStroke",fov);fs.Color=Color3.fromRGB(0,255,210);fs.Thickness=1.5

local ob=Instance.new("TextButton",sg);ob.Size=UDim2.new(0,48,0,48);ob.Position=UDim2.new(0.04,0,0.16,0);ob.BackgroundColor3=Color3.fromRGB(14,16,24);ob.Text="⚡";ob.TextColor3=Color3.fromRGB(0,255,210);ob.TextSize=24;ob.Font=Enum.Font.GothamBlack;Instance.new("UICorner",ob).CornerRadius=UDim.new(0,14);local os=Instance.new("UIStroke",ob);os.Color=Color3.fromRGB(0,255,210);os.Thickness=2

local mf=Instance.new("Frame",sg);mf.Size=UDim2.new(0,370,0,295);mf.Position=UDim2.new(0.5,-185,0.5,-147);mf.BackgroundColor3=Color3.fromRGB(12,14,20);mf.Active=true;mf.Draggable=true;Instance.new("UICorner",mf).CornerRadius=UDim.new(0,16);local ms=Instance.new("UIStroke",mf);ms.Color=Color3.fromRGB(0,255,210);ms.Thickness=1.8
ob.MouseButton1Click:Connect(function()mf.Visible=not mf.Visible end)

local hd=Instance.new("Frame",mf);hd.Size=UDim2.new(1,0,0,40);hd.BackgroundColor3=Color3.fromRGB(18,21,30);Instance.new("UICorner",hd).CornerRadius=UDim.new(0,16)
local tt=Instance.new("TextLabel",hd);tt.Size=UDim2.new(1,-50,1,0);tt.Position=UDim2.new(0,15,0,0);tt.BackgroundTransparency=1;tt.Text="⚡ ลูกอีแพลว V2 • CYBER EDITION";tt.TextColor3=Color3.fromRGB(0,255,210);tt.Font=Enum.Font.GothamBlack;tt.TextSize=15;tt.TextXAlignment=Enum.TextXAlignment.Left
local cb=Instance.new("TextButton",hd);cb.Size=UDim2.new(0,28,0,28);cb.Position=UDim2.new(1,-34,0.5,-14);cb.BackgroundColor3=Color3.fromRGB(255,65,85);cb.Text="✕";cb.TextColor3=Color3.new(1,1,1);cb.Font=Enum.Font.GothamBold;cb.TextSize=13;Instance.new("UICorner",cb).CornerRadius=UDim.new(0,8);cb.MouseButton1Click:Connect(function()mf.Visible=false end)

local tb=Instance.new("Frame",mf);tb.Position=UDim2.new(0.03,0,0.16,0);tb.Size=UDim2.new(0.28,0,0.8,0);tb.BackgroundColor3=Color3.fromRGB(18,21,30);Instance.new("UICorner",tb).CornerRadius=UDim.new(0,12)
local tl=Instance.new("UIListLayout",tb);tl.Padding=UDim.new(0,7);tl.HorizontalAlignment=Enum.HorizontalAlignment.Center;tl.VerticalAlignment=Enum.VerticalAlignment.Center
local pb=Instance.new("Frame",mf);pb.Position=UDim2.new(0.33,0,0.16,0);pb.Size=UDim2.new(0.64,0,0.8,0);pb.BackgroundColor3=Color3.fromRGB(18,21,30);Instance.new("UICorner",pb).CornerRadius=UDim.new(0,12)

local tabs,pages={},{}
local function Tab(n)
    local b=Instance.new("TextButton",tb);b.Size=UDim2.new(0.88,0,0,42);b.BackgroundColor3=Color3.fromRGB(28,32,45);b.Font=Enum.Font.GothamBold;b.Text=n;b.TextColor3=Color3.fromRGB(180,190,210);b.TextSize=11;Instance.new("UICorner",b).CornerRadius=UDim.new(0,10)
    local p=Instance.new("ScrollingFrame",pb);p.Size=UDim2.new(1,0,1,0);p.BackgroundTransparency=1;p.ScrollBarThickness=3;p.ScrollBarImageColor3=Color3.fromRGB(0,255,210);p.CanvasSize=UDim2.new(0,0,0,580);p.Visible=false
    local l=Instance.new("UIListLayout",p);l.Padding=UDim.new(0,7);l.HorizontalAlignment=Enum.HorizontalAlignment.Center;Instance.new("UIPadding",p).PaddingTop=UDim.new(0,10)
    b.MouseButton1Click:Connect(function()for _,v in pairs(pages)do v.Visible=false end;for _,v in pairs(tabs)do v.BackgroundColor3=Color3.fromRGB(28,32,45);v.TextColor3=Color3.fromRGB(180,190,210)end;p.Visible=true;b.BackgroundColor3=Color3.fromRGB(0,255,210);b.TextColor3=Color3.fromRGB(12,14,20)end)
    table.insert(tabs,b);table.insert(pages,p);return p,b
end

local st={aim=false,sil=false,tm=false,part="Head",fov=false,rad=100,hb=false,hbp="Head",hsz=10,esp=false,fb=false,fly=false,fsp=60,spd=false,wsp=50,jp=false,jpv=80,ij=false,nc=false,ctp=false,spec=false,god=false,inv=false,sz=1,afk=false,ac=false,cps=15}
local tpIdx,tpTg=0,nil
local function Add(p,txt,key,fn)
    local b=Instance.new("TextButton",p);b.Size=UDim2.new(0.92,0,0,32);b.BackgroundColor3=Color3.fromRGB(28,32,45);b.Text="  "..txt;b.TextColor3=Color3.new(1,1,1);b.Font=Enum.Font.GothamBold;b.TextSize=11;b.TextXAlignment=Enum.TextXAlignment.Left;Instance.new("UICorner",b).CornerRadius=UDim.new(0,9)
    local pill=Instance.new("Frame",b);pill.Size=UDim2.new(0,36,0,18);pill.Position=UDim2.new(1,-44,0.5,-9);pill.BackgroundColor3=Color3.fromRGB(50,55,70);Instance.new("UICorner",pill).CornerRadius=UDim.new(1,0)
    local dot=Instance.new("Frame",pill);dot.Size=UDim2.new(0,14,0,14);dot.Position=UDim2.new(0,2,0.5,-7);dot.BackgroundColor3=Color3.new(1,1,1);Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0)
    b.MouseButton1Click:Connect(function()st[key]=not st[key];pill.BackgroundColor3=st[key]and Color3.fromRGB(0,255,210)or Color3.fromRGB(50,55,70);dot.Position=st[key]and UDim2.new(1,-16,0.5,-7)or UDim2.new(0,2,0.5,-7);b.TextColor3=st[key]and Color3.fromRGB(0,255,210)or Color3.new(1,1,1);if fn then fn(st[key])end end)
end
local function Val(p,txt,fn)
    local b=Instance.new("TextButton",p);b.Size=UDim2.new(0.92,0,0,32);b.BackgroundColor3=Color3.fromRGB(34,40,56);b.Text=txt;b.TextColor3=Color3.fromRGB(0,255,210);b.Font=Enum.Font.GothamBold;b.TextSize=11;Instance.new("UICorner",b).CornerRadius=UDim.new(0,9);b.MouseButton1Click:Connect(function()fn(b)end)
end
local function Sld(p,txt,mn,mx,df,cb)
    local f=Instance.new("Frame",p);f.Size=UDim2.new(0.92,0,0,42);f.BackgroundColor3=Color3.fromRGB(24,28,40);Instance.new("UICorner",f).CornerRadius=UDim.new(0,9)
    local lb=Instance.new("TextLabel",f);lb.Size=UDim2.new(1,-16,0,18);lb.Position=UDim2.new(0,8,0,3);lb.BackgroundTransparency=1;lb.Text=txt..": "..df;lb.TextColor3=Color3.fromRGB(220,230,245);lb.TextSize=11;lb.Font=Enum.Font.GothamBold;lb.TextXAlignment=Enum.TextXAlignment.Left
    local bg=Instance.new("Frame",f);bg.Position=UDim2.new(0,8,0,25);bg.Size=UDim2.new(1,-16,0,8);bg.BackgroundColor3=Color3.fromRGB(45,50,68);Instance.new("UICorner",bg).CornerRadius=UDim.new(1,0)
    local pc=math.clamp((df-mn)/(mx-mn),0,1);local fl=Instance.new("Frame",bg);fl.Size=UDim2.new(pc,0,1,0);fl.BackgroundColor3=Color3.fromRGB(0,255,210);Instance.new("UICorner",fl).CornerRadius=UDim.new(1,0)
    local kb=Instance.new("TextButton",bg);kb.Size=UDim2.new(0,16,0,16);kb.Position=UDim2.new(pc,-8,0.5,-8);kb.BackgroundColor3=Color3.new(1,1,1);kb.Text="";Instance.new("UICorner",kb).CornerRadius=UDim.new(1,0)
    local dg=false
    kb.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dg=true end end)
    U.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dg=false end end)
    U.InputChanged:Connect(function(i)if dg and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local x=math.clamp((i.Position.X-bg.AbsolutePosition.X)/bg.AbsoluteSize.X,0,1);kb.Position=UDim2.new(x,-8,0.5,-8);fl.Size=UDim2.new(x,0,1,0);local v=math.floor(mn+x*(mx-mn));lb.Text=txt..": "..v;cb(v)end end)
end
local p1,t1=Tab("⚔️ ต่อสู้");local p2=Tab("👁️ มองทะลุ");local p3=Tab("🕊️ เคลื่อนที่");local p4=Tab("🛡️ ตัวละคร")
t1.BackgroundColor3=Color3.fromRGB(0,255,210);t1.TextColor3=Color3.fromRGB(12,14,20);p1.Visible=true

Add(p1,"🎯 Aimbot (ล็อกจอ)","aim");Add(p1,"👻 Silent Aim (ไม่ล็อกจอ)","sil");Add(p1,"🤝 เช็กทีม (ไม่ล็อกเพื่อน)","tm")
Val(p1,"📍 จุดเล็ง: หัว (Head)",function(b)st.part=st.part=="Head"and"Torso"or"Head";b.Text="📍 จุดเล็ง: "..(st.part=="Head"and"หัว (Head)"or"ตัว (Torso)")end)
Add(p1,"⭕ วงกลม FOV","fov",function(s)fov.Visible=s end)
Sld(p1,"📏 ขนาดวงกลม FOV",30,350,100,function(v)st.rad=v;fov.Size=UDim2.new(0,v*2,0,v*2)end)
Add(p1,"💥 Hitbox ขยายเป้า","hb")
Val(p1,"🎯 จุดขยาย: หัว (Head)",function(b)st.hbp=st.hbp=="Head"and"Torso"or"Head";b.Text="🎯 จุดขยาย: "..(st.hbp=="Head"and"หัว (Head)"or"ตัว (Torso)")end)
Sld(p1,"🗿 ขนาดเป้า Hitbox",2,50,10,function(v)st.hsz=v end)

Add(p2,"👁️ มองทะลุ+ชื่อ+ระยะ","esp")
Add(p2,"☀️ สว่างทั้งแมพ (Fullbright)","fb",function(s)L.Brightness=s and 3 or 1;L.GlobalShadows=not s;L.ClockTime=s and 14 or L.ClockTime end)

local bv
Add(p3,"🕊️ บิน (Fly)","fly",function(s)if bv then bv:Destroy();bv=nil end;local r=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart");if s and r then bv=Instance.new("BodyVelocity",r);bv.MaxForce=Vector3.new(9e9,9e9,9e9)end end)
Sld(p3,"🚀 ความเร็วบิน",10,300,60,function(v)st.fsp=v end)
Add(p3,"⚡ วิ่งไว (Speed)","spd",function(s)local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if h then h.WalkSpeed=s and st.wsp or 16 end end)
Sld(p3,"👟 ความเร็ววิ่ง",16,250,50,function(v)st.wsp=v;if st.spd and LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")then LP.Character:FindFirstChildOfClass("Humanoid").WalkSpeed=v end end)
Add(p3,"🦘 กระโดดสูง (Jump)","jp",function(s)local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if h then h.UseJumpPower=true;h.JumpPower=s and st.jpv or 50 end end)
Sld(p3,"⬆️ แรงกระโดด",50,300,80,function(v)st.jpv=v;if st.jp and LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")then LP.Character:FindFirstChildOfClass("Humanoid").JumpPower=v end end)
Add(p3,"🪽 กระโดดไม่จำกัด","ij")
Add(p3,"🧱 ทะลุกำแพง (Noclip)","nc",function(s)if not s and LP.Character then for _,v in pairs(LP.Character:GetDescendants())do if v:IsA("BasePart")then v.CanCollide=true end end end end)
Add(p3,"🖱️ คลิกวาร์ป (Click TP)","ctp")
Val(p3,"👤 เลือกคน: ยังไม่เลือก",function(b)local ls={}for _,p in pairs(P:GetPlayers())do if p~=LP then table.insert(ls,p)end end;if #ls==0 then tpTg=nil;b.Text="👤 ไม่มีคนอื่น";return end;tpIdx=(tpIdx%#ls)+1;tpTg=ls[tpIdx];b.Text="👤 "..tpTg.Name end)
Val(p3,"🌀 วาร์ปไปหา (TP)",function()local r1=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart");local r2=tpTg and tpTg.Character and tpTg.Character:FindFirstChild("HumanoidRootPart");if r1 and r2 then r1.CFrame=r2.CFrame*CFrame.new(0,0,3)end end)
Add(p3,"🎥 ส่องดูคน (Spectate)","spec",function(s)if not s and LP.Character then Cam.CameraSubject=LP.Character:FindFirstChildOfClass("Humanoid")end end)

local function SetScale(v)
    st.sz=v;local c=LP.Character;local h=c and c:FindFirstChildOfClass("Humanoid");if not h then return end
    for _,n in pairs({"BodyHeightScale","BodyWidthScale","BodyDepthScale","HeadScale"})do local s=h:FindFirstChild(n);if s then s.Value=v end end
end
local function SetInv(s)local c=LP.Character;if not c then return end;for _,v in pairs(c:GetDescendants())do if(v:IsA("BasePart")and v.Name~="HumanoidRootPart")or v:IsA("Decal")then v.Transparency=s and 1 or 0 elseif v:IsA("BillboardGui")then v.Enabled=not s end end;local h=c:FindFirstChildOfClass("Humanoid");if h then h.DisplayDistanceType=s and Enum.HumanoidDisplayDistanceType.None or Enum.HumanoidDisplayDistanceType.Viewer end end
Add(p4,"🖱️ Auto Click (คลิกออโต้)","ac")
Sld(p4,"⚡ ความไวคลิก (ครั้ง/วิ)",1,50,15,function(v)st.cps=v end)
Add(p4,"🛡️ อมตะ (God Mode)","god")
Add(p4,"👻 ล่องหน+ซ่อนชื่อ","inv",SetInv)
Sld(p4,"🦖 ขยายตัว (เท่า)",1,10,1,SetScale)
Add(p4,"💤 กันหลุด AFK","afk")
Val(p4,"💀 รีเซ็ตตัวละคร",function()local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if h then h.Health=0 end end)

local function GetClosest()
    local best,dist=nil,st.fov and st.rad or math.huge;local mid=Vector2.new(Cam.ViewportSize.X/2,Cam.ViewportSize.Y/2)
    for _,p in pairs(P:GetPlayers())do if p~=LP and p.Character and(not st.tm or p.Team~=LP.Team)then
        local hm=p.Character:FindFirstChildOfClass("Humanoid");local pt=st.part=="Head"and p.Character:FindFirstChild("Head")or p.Character:FindFirstChild("HumanoidRootPart")
        if hm and hm.Health>0 and pt then local pos,vis=Cam:WorldToViewportPoint(pt.Position);if vis then local d=(Vector2.new(pos.X,pos.Y)-mid).Magnitude if d<dist then dist=d;best=pt end end end
    end end;return best
end

pcall(function()local mt=getrawmetatable(game);local old=mt.__index;setreadonly(mt,false);mt.__index=newcclosure(function(t,k)if st.sil and not checkcaller()and t:IsA("Mouse")and(k=="Hit"or k=="Target")then local tg=GetClosest()if tg then return k=="Hit"and CFrame.new(tg.Position)or tg end end return old(t,k)end);setreadonly(mt,true)end)
M.Button1Down:Connect(function()if st.ctp and M.Hit and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")then LP.Character.HumanoidRootPart.CFrame=CFrame.new(M.Hit.Position+Vector3.new(0,3,0))end end)
LP.Idled:Connect(function()if st.afk then game:GetService("VirtualUser"):CaptureController();game:GetService("VirtualUser"):ClickButton2(Vector2.new())end end)
R.Stepped:Connect(function()if st.nc and LP.Character then for _,v in pairs(LP.Character:GetDescendants())do if v:IsA("BasePart")then v.CanCollide=false end end end end)
R.RenderStepped:Connect(function()
    if st.aim then local t=GetClosest()if t then Cam.CFrame=CFrame.new(Cam.CFrame.Position,t.Position)end end
    if st.fly and bv then local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");bv.Velocity=(h and h.MoveDirection.Magnitude>0)and Cam.CFrame.LookVector*st.fsp or Vector3.zero end
    if st.spec and tpTg and tpTg.Character and tpTg.Character:FindFirstChildOfClass("Humanoid")then Cam.CameraSubject=tpTg.Character:FindFirstChildOfClass("Humanoid")end
end)
U.JumpRequest:Connect(function()if st.ij and LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")then LP.Character:FindFirstChildOfClass("Humanoid"):ChangeState(3)end end)

task.spawn(function()while sg.Parent do
    if st.ac then
        local tool=LP.Character and LP.Character:FindFirstChildOfClass("Tool")
        if tool then tool:Activate() end
        pcall(function()local x,y=Cam.ViewportSize.X/2,Cam.ViewportSize.Y/2;V:SendMouseButtonEvent(x,y,0,true,game,0);V:SendMouseButtonEvent(x,y,0,false,game,0)end)
    end
    task.wait(1/math.max(1,st.cps))
end end)

task.spawn(function()while sg.Parent do
    local myR=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    for _,p in pairs(P:GetPlayers())do if p~=LP and p.Character then
        local c=p.Character;local hd,rt,hm=c:FindFirstChild("Head"),c:FindFirstChild("HumanoidRootPart"),c:FindFirstChildOfClass("Humanoid")
        local ene=not st.tm or p.Team~=LP.Team
        if hd then hd.Size=(st.hb and st.hbp=="Head"and ene)and Vector3.new(st.hsz,st.hsz,st.hsz)or Vector3.new(2,1,1);hd.Transparency=(st.hb and st.hbp=="Head"and ene)and 0.6 or 0;hd.CanCollide=not(st.hb and st.hbp=="Head"and ene)end
        if rt then rt.Size=(st.hb and st.hbp=="Torso"and ene)and Vector3.new(st.hsz,st.hsz,st.hsz)or Vector3.new(2,2,1);rt.Transparency=(st.hb and st.hbp=="Torso"and ene)and 0.6 or 1;rt.CanCollide=false end
        local hl,bb=c:FindFirstChild("LEP_H"),hd and hd:FindFirstChild("LEP_N")
        if st.esp and hm and hm.Health>0 then
            if not hl then hl=Instance.new("Highlight",c);hl.Name="LEP_H"end;hl.FillColor=ene and Color3.fromRGB(0,255,127)or Color3.fromRGB(0,170,255)
            if hd and not bb then bb=Instance.new("BillboardGui",hd);bb.Name="LEP_N";bb.Size=UDim2.new(0,180,0,30);bb.StudsOffset=Vector3.new(0,3,0);bb.AlwaysOnTop=true;local tl=Instance.new("TextLabel",bb);tl.Name="T";tl.Size=UDim2.new(1,0,1,0);tl.BackgroundTransparency=1;tl.Font=Enum.Font.GothamBold;tl.TextSize=12;tl.TextColor3=Color3.fromRGB(0,255,210);tl.TextStrokeTransparency=0.3 end
            local dst=(myR and rt)and math.floor((myR.Position-rt.Position).Magnitude)or 0
            if bb and bb:FindFirstChild("T")then bb.T.Text=p.Name.." ["..math.floor(hm.Health).."] ("..dst.."m)"end
        else if hl then hl:Destroy()end;if bb then bb:Destroy()end end
    end end
    local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if h then if st.spd then h.WalkSpeed=st.wsp end;if st.jp then h.UseJumpPower=true;h.JumpPower=st.jpv end;if st.god then h.MaxHealth=9e9;h.Health=9e9 end end
    if st.inv then SetInv(true)end;if st.fb then L.Brightness=3;L.GlobalShadows=false end;task.wait(0.2)
end end)
