local a=(syn and syn.request)or request or http_request or(http and http.request
)if not a then game:GetService('Players').LocalPlayer:Kick(
[[

[Dusk & Shine]
Your executor is not supported (Missing HTTP functionality).]]
)return end local b=loadstring local c=pcall local d=os.clock local e=
'https://duskandshine.com'local f='https://duskandshine.com'local g=(gethui and
gethui())or game:GetService('CoreGui')local h=game:GetService('Players')local i=
h.LocalPlayer or h.PlayerAdded:Wait()local j=tostring((i and i.UserId)or 0)local
k='Dusk'local l=k..'/keys'local m=k..'/cache'local n=k..'/configs'local o=l..
'/auth.bin'local p=l..'/.legacy_migrated_'..j local q=l..'/auth_'..j..'.bin'
local r=l..'/device_id.bin'local s=k..'/autoload.json'local t=m..
'/manifest.json'local u=game:GetService('TweenService')local v=game:GetService(
'HttpService')local w=game:GetService('UserInputService')local x=game.PlaceId
local y=game.GameId local function z(A)if not(isfolder and makefolder)then
return end local B=''for C in string.gmatch(A,'[^/]+')do B=(B=='')and C or(B..
'/'..C)c(function()if not isfolder(B)then makefolder(B)end end)end end z(l)z(m)
z(n)local function A(B)if isfile and readfile then local C,D=c(function()if
isfile(B)then return readfile(B)end return nil end)if C and type(D)=='string'and
D~=''then return D end end return nil end local function B(C,D)if not writefile
then return end local E=string.match(C,'^(.+)/[^/]+$')if E then z(E)end c(
writefile,C,D)end local function C()if not isfile then return false end local D,
E=c(isfile,q)if D and E==true then return true end local F,G=c(isfile,p)if not(F
and G==true)then local H=A(o)if H then B(q,H)B(p,'1')return true end end return
false end local function D()local E,F=c(function()return(gethwid and gethwid())
or game:GetService('RbxAnalyticsService'):GetClientId()end)if E and type(F)==
'string'then local G=string.gsub(F,'%s+','')if#G>=12 and string.lower(G)~=
'unknown'and string.lower(G)~='unknown_hwid'then return G end end local G=A(r)if
G and#G>=24 then return G end local H='dfp_'..string.gsub(v:GenerateGUID(false),
'%-',''):lower()B(r,H)return H end local function E()local F=identifyexecutor or
getexecutorname if type(F)=='function'then local G,H=c(F)if G and type(H)==
'string'and H~=''then return H end end return'Unknown'end local function F(G)if
type(G)~='table'then return nil end G.StatusCode=G.StatusCode or G.status_code
or G.Status G.Body=G.Body or G.body return G end local function G(H)if type(H)~=
'table'or type(H.Url)~='string'then return nil end local I,J=c(a,H)local K=I and
F(J)or nil if K and K.StatusCode and K.StatusCode>=200 and K.StatusCode<500 then
return K end if f and f~=''and f~=e and string.find(H.Url,e,1,true)==1 then
local L,M=c(a,{Url=f..string.sub(H.Url,#e+1),Method=H.Method,Headers=H.Headers,
Body=H.Body})local N=L and F(M)or nil if N then return N end end return K end
local H={{Id='adopt_main',Name='Main Autofarm',Image=
'rbxassetid://74321386808082'},{Id='adopt_cloner',Name='House Cloner',Image=
'rbxassetid://132404713406555'}}local I={{Id='mm2',Name='Main',Image=
'rbxassetid://72958619361915'}}local J={[920587237]={Name='Adopt Me',Scripts=H},
[132388544979740]={Name='Adopt Me Trading Hub',Scripts=H},[142823291]={Name=
'Murder Mystery 2',Scripts=I},[335132309]={Name='MM2 Hardcore',Scripts=I},[
636649648]={Name='MM2 Assassin',Scripts=I}}local K={[383310974]={Name='Adopt Me'
,Scripts=H},[66654135]={Name='Murder Mystery 2',Scripts=I}}local L=J[x]or K[y]if
not L then return end local M={['adopt_main']={'library.lua',
'adopt_main_shell.lua','adopt_main_core.lua'},['adopt_cloner']={'library.lua',
'adopt_cloner_shell.lua','adopt_cloner_core.lua'},['mm2']={'library.lua',
'mm2_shell.lua','mm2_core.lua'}}local N={Library=nil,ConfigManager=nil,DuskTier=
nil,DuskExpiry=nil,API_URL=e,DuskDomain=e,DuskRoot=k,VaultPath=q,ConfigsDir=n,
HWID=D(),Actions={},SecureRequest=G}local O=game:GetService('RunService')local 
function P()O.RenderStepped:Wait()end local Q={library='',modules={}}do local R=
A(t)if R then local S,T=c(function()return v:JSONDecode(R)end)if S and type(T)==
'table'then Q.library=T.library or''Q.modules=type(T.modules)=='table'and T.
modules or{}end end end local function R()c(function()B(t,v:JSONEncode(Q))end)
end local S=nil local T=false task.spawn(function()local U=G({Url=e..
'/api/manifest',Method='GET'})if U and U.StatusCode==200 and U.Body and U.Body~=
''then local V,W=c(function()return v:JSONDecode(U.Body)end)if V and type(W)==
'table'then S=W end end T=true end)local function U()local V=d()while not T and(
d()-V)<3 do task.wait()end return S end local V={}local function W(X,Y)local Z=V
[X]if Z then if Y then Z.onProgress=Y if Z.completed>0 then c(Y,Z.completed,Z.
total,Z.lastMod or'cache')end end while not Z.done do task.wait()end return Z.ok
,Z.sources,Z.chunks,Z.err end local _=M[X]if not _ then return false,nil,nil,
'Unknown script pipeline: '..tostring(X)end local aa=#_ local ab={done=false,ok=
false,sources={},chunks={},err=nil,completed=0,total=aa,lastMod=nil,onProgress=Y
}V[X]=ab z(m..'/'..X)Q.modules[X]=Q.modules[X]or{}U()local ac=(S and S.modules
and S.modules[X])or{}local ad=(S and S.library)or nil local ae=0 local af=false
local ag=nil local ah=d()for ai,aj in ipairs(_)do task.spawn(function()local ak=
(aj=='library.lua')local al=ak and(m..'/library.lua')or(m..'/'..X..'/'..aj)local
am=ak and ad or ac[aj]local an=ak and Q.library or Q.modules[X][aj]local ao=nil
if am and am~=''and an==am then ao=A(al)end local ap=0 if not ao then local aq=
ak and(e..'/api/script/blob/library.lua')or(e..'/api/script/blob/'..X..'/'..aj)
for ar=1,2 do local as=G({Url=aq,Method='GET'})ap=(as and(as.StatusCode or as.
status_code))or 0 local at=as and(as.Body or as.body)if ap==200 and type(at)==
'string'and at~=''then ao=at B(al,ao)if am and am~=''then if ak then Q.library=
am else Q.modules[X][aj]=am end af=true end break end if ar==1 then task.wait(
0.6)end end end if not ao then ao=A(al)end if not ao then ag=ag or string.
format('Failed to fetch %s (HTTP %s)',aj,tostring(ap))else ab.sources[ai]=ao end
ae=ae+1 ah=d()ab.completed=ae ab.lastMod=aj if ab.onProgress then c(ab.
onProgress,ae,aa,aj)end end)end while ae<aa and(d()-ah)<65 do task.wait(0.05)end
if af then R()end if ae<aa then local ai={}for aj,ak in ipairs(_)do if not ab.
sources[aj]then table.insert(ai,ak)end end ag=ag or('Timeout downloading: '..
table.concat(ai,', '))end if ag then ab.err=ag ab.ok=false ab.done=true V[X]=nil
return false,nil,nil,ag end ab.ok=true ab.done=true return true,ab.sources,ab.
chunks,nil end local aa={}local function ab(ac)if aa[ac]then return true,nil end
local ad,ae,af,ag=W(ac,function(ad,ae,af)if N.UpdatePreLoader then local ag=0.08
+(ad/ae)*0.22 N.UpdatePreLoader(ag,string.format('Syncing cache (%d/%d): %s',ad,
ae,af),0.1)end end)if not ad then return false,ag or'Failed to prepare modules.'
end local ah=M[ac]local ai={}local aj={['library.lua']={0.34,
'Compiling UI Library...',0.38,'Mounting UI Library...'},['adopt_main_shell.lua'
]={0.43,'Compiling Bento Shell...',0.49,'Mounting Bento Shell...'},[
'adopt_main_core.lua']={0.54,'Compiling Protected Core...',0.6,
'Unpacking Core VM...'}}for ak,al in ipairs(ah)do local am=aj[al]local an=af[ak]
if not an and ae[ak]then if N.UpdatePreLoader then N.UpdatePreLoader((am and am[
1])or 0.35,(am and am[2])or('Compiling '..al..'...'),0.1)end P()local ao,ap,aq=
c(b,ae[ak],'@'..al)ae[ak]=nil if not ao or type(ap)~='function'then aa[ac]=nil V
[ac]=nil return false,'Syntax error in '..al..': '..tostring(aq or ap)end an=ap
end af[ak]=nil if N.UpdatePreLoader then N.UpdatePreLoader((am and am[3])or 0.5,
(am and am[4])or('Mounting '..al..'...'),0.12)end P()local ao,ap=c(an,N,{u=e,w=N
.HWID,mv=ai})if not ao then aa[ac]=nil V[ac]=nil return false,
'Runtime error in '..al..': '..tostring(ap)end if al=='library.lua'and type(ap)
=='table'and not N.Library then N.Library=ap end end aa[ac]=true return true,nil
end local function ac()if N.PreLoaderGui then c(function()N.PreLoaderGui:
Destroy()end)end local ad=Instance.new('ScreenGui')ad.Name='DuskShine_PreLoader'
ad.IgnoreGuiInset=true ad.DisplayOrder=2000 ad.ResetOnSpawn=false ad.Parent=g
local ae=workspace.CurrentCamera local af=(N.UIScaleSize or 125)/125 local ag=ae
and ae.ViewportSize or Vector2.new(1920,1080)local ah=Instance.new('UIScale',ad)
ah.Scale=ag.X<700 and(af*(ag.X/700))or af local ai=Instance.new('CanvasGroup',ad
)ai.Size=UDim2.new(0,680,0,450)ai.AnchorPoint=Vector2.new(0.5,0.5)ai.Position=
UDim2.new(0.5,0,0.5,0)ai.BackgroundColor3=Color3.fromRGB(15,15,20)ai.
BorderSizePixel=0 ai.GroupTransparency=0 Instance.new('UICorner',ai).
CornerRadius=UDim.new(0,14)local aj=Instance.new('UIStroke',ai)aj.Color=Color3.
fromRGB(45,45,50)aj.Thickness=1 aj.Transparency=0.5 local ak=Instance.new(
'ImageLabel',ai)ak.Size=UDim2.new(0,80,0,80)ak.AnchorPoint=Vector2.new(0.5,0.5)
ak.Position=UDim2.new(0.5,0,0.4,0)ak.BackgroundTransparency=1 ak.Image=
'rbxassetid://72958619361915'u:Create(ak,TweenInfo.new(0.8,Enum.EasingStyle.Sine
,Enum.EasingDirection.InOut,-1,true),{Size=UDim2.new(0,92,0,92),
ImageTransparency=0.15}):Play()local al=Instance.new('TextLabel',ai)al.Size=
UDim2.new(1,0,0,28)al.AnchorPoint=Vector2.new(0.5,0.5)al.Position=UDim2.new(0.5,
0,0.56,0)al.BackgroundTransparency=1 al.Text='DUSK & SHINE'al.Font=Enum.Font.
GothamBlack al.TextSize=22 al.TextColor3=Color3.fromRGB(255,255,255)local am=
Instance.new('TextLabel',ai)am.Size=UDim2.new(1,-80,0,18)am.AnchorPoint=Vector2.
new(0.5,0.5)am.Position=UDim2.new(0.5,0,0.63,0)am.BackgroundTransparency=1 am.
Text='Preparing environment...'am.Font=Enum.Font.GothamMedium am.TextSize=12 am.
TextColor3=Color3.fromRGB(150,150,165)local an=Instance.new('Frame',ai)an.Size=
UDim2.new(0,280,0,6)an.AnchorPoint=Vector2.new(0.5,0.5)an.Position=UDim2.new(0.5
,0,0.7,0)an.BackgroundColor3=Color3.fromRGB(28,28,35)an.BorderSizePixel=0
Instance.new('UICorner',an).CornerRadius=UDim.new(1,0)local ao=Instance.new(
'Frame',an)ao.Size=UDim2.new(0.05,0,1,0)ao.BackgroundColor3=Color3.fromRGB(170,
85,255)ao.BorderSizePixel=0 Instance.new('UICorner',ao).CornerRadius=UDim.new(1,
0)local ap=Instance.new('TextLabel',ai)ap.Size=UDim2.new(0,280,0,16)ap.
AnchorPoint=Vector2.new(0.5,0.5)ap.Position=UDim2.new(0.5,0,0.75,0)ap.
BackgroundTransparency=1 ap.Text='5%'ap.Font=Enum.Font.RobotoMono ap.TextSize=11
ap.TextColor3=Color3.fromRGB(170,85,255)N.PreLoaderGui=ad N.UpdatePreLoader=
function(aq,ar,as)if not ad or not ad.Parent then return end aq=math.clamp(aq or
0,0,1)if ar then am.Text=ar end ap.Text=string.format('%d%%',math.floor(aq*100+
0.5))u:Create(ao,TweenInfo.new(as or 0.12,Enum.EasingStyle.Quart,Enum.
EasingDirection.Out),{Size=UDim2.new(aq,0,1,0)}):Play()end return ad end local 
function ad()local ae=N.PreLoaderGui N.PreLoaderGui=nil if ae and ae.Parent then
local af=ae:FindFirstChildOfClass('CanvasGroup')if af then local ag=u:Create(af,
TweenInfo.new(0.2,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
GroupTransparency=1})ag:Play()ag.Completed:Wait()end c(function()ae:Destroy()end
)end end local ae local af={}local function ag(ah)if af[ah]then return af[ah]end
local ai=G({Url=e..'/api/version/'..tostring(ah),Method='GET'})if ai and ai.
StatusCode==200 and ai.Body then local aj,ak=c(function()return v:JSONDecode(ai.
Body)end)if aj and type(ak)=='table'then local al=tostring(ak.version or'')if al
~=''and string.lower(string.sub(al,1,1))~='v'then al='v'..al end local am={
version=(al~='')and al or nil,updated_at=ak.updated_at and tostring(ak.
updated_at)or nil}af[ah]=am return am end end return nil end local function ah(
ai)local aj=af[ai]if aj then if aj.version then N.DuskVersion=aj.version end if
aj.updated_at then N.DuskUpdatedAt=aj.updated_at end end end local function ai(
aj,ak,al)N.ScriptID=ak task.spawn(function()ag(ak)ah(ak)end)if not N.IsLoaded
and not al then ac()end if N.UpdatePreLoader then N.UpdatePreLoader(0.06,
'Preparing workspace...',0.08)end P()P()local am,an=ab(ak)if not am then ad()
return false,an end if type(N.AuthenticateDusk)~='function'then ad()return false
,'Core orchestrator missing AuthenticateDusk.'end if N.UpdatePreLoader then N.
UpdatePreLoader(0.66,'Authenticating & decrypting assets...',0.12)end P()local
ao,ap,aq=c(N.AuthenticateDusk,aj,ak)if not ao then ad()return false,
'Auth runtime error: '..tostring(ap)end if not ap then ad()if type(aq)=='table'
and aq.banned==true then h.LocalPlayer:Kick(tostring(aq.message or
'\n[Dusk & Shine]\nAccess revoked.'))return false,'Banned'end return false,
tostring(aq or'Invalid or expired key')end if N.IsLoaded then ad()return true,
'Renewed'end N.PromptKeyRenewal=function(ar)ae(ak,ar or
'Session expired \u{2014} enter a new key')end if type(N.StartDuskMain)==
'function'then ah(ak)local ar=N.StartDuskMain N.StartDuskMain=nil local as,at=c(
ar,ak)if not as then ad()return false,'Boot error: '..tostring(at)end end ad()
task.spawn(function()c(function()G({Url=e..'/api/track-executor',Method='POST',
Headers={['Content-Type']='application/json'},Body=v:JSONEncode({executor=E()})}
)end)end)return true end ae=function(aj,ak)task.spawn(function()W(aj,nil)end)
local al=g:FindFirstChild('DuskIOSLoader')if al then c(function()al:Destroy()end
)end local am=Instance.new('ScreenGui')am.Name='DuskIOSLoader'am.IgnoreGuiInset=
true am.DisplayOrder=500 am.Parent=g local an=Instance.new('BlurEffect',game:
GetService('Lighting'))an.Size=0 u:Create(an,TweenInfo.new(0.5),{Size=15}):Play(
)local ao=Instance.new('Frame',am)ao.Size=UDim2.new(0,360,0,240)ao.Position=
UDim2.new(0.5,0,0.5,20)ao.AnchorPoint=Vector2.new(0.5,0.5)ao.BackgroundColor3=
Color3.fromRGB(15,15,18)ao.BackgroundTransparency=1 ao.ClipsDescendants=false
Instance.new('UICorner',ao).CornerRadius=UDim.new(0,20)local ap=Instance.new(
'UIStroke',ao)ap.Color=Color3.fromRGB(255,255,255)ap.Transparency=1 ap.Thickness
=1 local aq=Instance.new('ImageLabel',ao)aq.Size=UDim2.new(1,0,1,0)aq.
BackgroundTransparency=1 aq.Image='rbxassetid://13222564273'aq.ImageTransparency
=0.6 aq.ScaleType=Enum.ScaleType.Crop aq.ZIndex=0 Instance.new('UICorner',aq).
CornerRadius=UDim.new(0,20)local ar={}local function as()for at,X in ipairs(ar)
do if typeof(X)=='RBXScriptConnection'then X:Disconnect()end end table.clear(ar)
c(function()am:Destroy()end)c(function()an:Destroy()end)end local at,X,Y,Z table
.insert(ar,ao.InputBegan:Connect(function(_)if _.UserInputType==Enum.
UserInputType.MouseButton1 or _.UserInputType==Enum.UserInputType.Touch then at=
true Y=_.Position Z=ao.Position end end))table.insert(ar,ao.InputChanged:
Connect(function(_)if _.UserInputType==Enum.UserInputType.MouseMovement or _.
UserInputType==Enum.UserInputType.Touch then X=_ end end))table.insert(ar,w.
InputChanged:Connect(function(_)if _==X and at then local au=_.Position-Y ao.
Position=UDim2.new(Z.X.Scale,Z.X.Offset+au.X,Z.Y.Scale,Z.Y.Offset+au.Y)end end))
table.insert(ar,w.InputEnded:Connect(function(au)if au.UserInputType==Enum.
UserInputType.MouseButton1 or au.UserInputType==Enum.UserInputType.Touch then at
=false end end))local au=Instance.new('Frame',ao)au.Size=UDim2.new(0,40,0,12)au.
AnchorPoint=Vector2.new(1,0)au.Position=UDim2.new(1,-15,0,15)au.
BackgroundTransparency=1 au.ZIndex=2 local _=Instance.new('UIListLayout',au)_.
FillDirection=Enum.FillDirection.Horizontal _.HorizontalAlignment=Enum.
HorizontalAlignment.Right _.Padding=UDim.new(0,8)local av=Instance.new(
'TextButton',au)av.Size=UDim2.new(0,12,0,12)av.BackgroundColor3=Color3.fromRGB(
255,189,46)av.Text=''Instance.new('UICorner',av).CornerRadius=UDim.new(1,0)local
aw=Instance.new('TextButton',au)aw.Size=UDim2.new(0,12,0,12)aw.BackgroundColor3=
Color3.fromRGB(255,95,87)aw.Text=''Instance.new('UICorner',aw).CornerRadius=UDim
.new(1,0)local ax=Instance.new('ImageButton',am)ax.Size=UDim2.new(0,46,0,46)ax.
Position=UDim2.new(0.5,0,0.1,0)ax.AnchorPoint=Vector2.new(0.5,0.5)ax.
BackgroundColor3=Color3.fromRGB(20,20,22)ax.Image='rbxassetid://72958619361915'
ax.Visible=false Instance.new('UICorner',ax).CornerRadius=UDim.new(1,0)local ay=
Instance.new('UIStroke',ax)ay.Color=Color3.fromRGB(139,92,246)ay.Thickness=2 aw.
MouseButton1Click:Connect(function()u:Create(ao,TweenInfo.new(0.3,Enum.
EasingStyle.Back,Enum.EasingDirection.In),{Size=UDim2.new(0,0,0,0)}):Play()u:
Create(an,TweenInfo.new(0.3),{Size=0}):Play()task.wait(0.3)as()end)av.
MouseButton1Click:Connect(function()u:Create(ao,TweenInfo.new(0.4,Enum.
EasingStyle.Back,Enum.EasingDirection.In),{Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1}):Play()u:Create(ap,TweenInfo.new(0.3),{Transparency=1}
):Play()u:Create(aq,TweenInfo.new(0.3),{ImageTransparency=1}):Play()u:Create(an,
TweenInfo.new(0.4),{Size=0}):Play()task.wait(0.4)ao.Visible=false ax.Visible=
true ax.Size=UDim2.new(0,0,0,0)u:Create(ax,TweenInfo.new(0.4,Enum.EasingStyle.
Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,46,0,46)}):Play()end)ax.
MouseButton1Click:Connect(function()u:Create(ax,TweenInfo.new(0.3,Enum.
EasingStyle.Back,Enum.EasingDirection.In),{Size=UDim2.new(0,0,0,0)}):Play()u:
Create(an,TweenInfo.new(0.4),{Size=15}):Play()task.wait(0.3)ax.Visible=false ao.
Visible=true u:Create(ao,TweenInfo.new(0.4,Enum.EasingStyle.Back,Enum.
EasingDirection.Out),{Size=UDim2.new(0,360,0,240),BackgroundTransparency=0.1}):
Play()u:Create(ap,TweenInfo.new(0.3),{Transparency=0.8}):Play()u:Create(aq,
TweenInfo.new(0.3),{ImageTransparency=0.6}):Play()end)u:Create(ao,TweenInfo.new(
0.6,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.new(0.5,0,
0.5,0),BackgroundTransparency=0.1}):Play()u:Create(ap,TweenInfo.new(0.6),{
Transparency=0.8}):Play()local az=Instance.new('ImageLabel',ao)az.Size=UDim2.
new(0,36,0,36)az.Position=UDim2.new(0,20,0,20)az.BackgroundTransparency=1 az.
Image='rbxassetid://72958619361915'az.ZIndex=2 local aA=Instance.new('TextLabel'
,ao)aA.Size=UDim2.new(1,-80,0,20)aA.Position=UDim2.new(0,65,0,18)aA.
BackgroundTransparency=1 aA.Text='DUSK & SHINE'aA.TextColor3=Color3.fromRGB(255,
255,255)aA.Font=Enum.Font.GothamBlack aA.TextSize=17 aA.TextXAlignment=Enum.
TextXAlignment.Left local aB=Instance.new('TextLabel',ao)aB.Size=UDim2.new(1,-80
,0,15)aB.Position=UDim2.new(0,65,0,38)aB.BackgroundTransparency=1 aB.Text=ak or(
'Awaiting Authentication ('..aj..')')aB.TextColor3=ak and Color3.fromRGB(255,100
,100)or Color3.fromRGB(170,170,180)aB.Font=Enum.Font.GothamMedium aB.TextSize=11
aB.TextXAlignment=Enum.TextXAlignment.Left local aC=Instance.new('Frame',ao)aC.
Size=UDim2.new(1,-85,0,45)aC.Position=UDim2.new(0,20,0,85)aC.BackgroundColor3=
Color3.fromRGB(25,25,28)aC.ZIndex=2 Instance.new('UICorner',aC).CornerRadius=
UDim.new(0,12)Instance.new('UIStroke',aC).Color=Color3.fromRGB(255,255,255)local
aD=Instance.new('TextBox',aC)aD.Size=UDim2.new(1,-50,1,0)aD.Position=UDim2.new(0
,15,0,0)aD.BackgroundTransparency=1 aD.Text=''aD.PlaceholderText=
'Paste License Key...'aD.PlaceholderColor3=Color3.fromRGB(120,120,125)aD.
TextColor3=Color3.fromRGB(255,255,255)aD.Font=Enum.Font.GothamMedium aD.TextSize
=13 aD.TextXAlignment=Enum.TextXAlignment.Left aD.ClearTextOnFocus=false aD.
ZIndex=3 local aE=Instance.new('TextButton',aC)aE.Size=UDim2.new(0,35,0,35)aE.
Position=UDim2.new(1,-40,0.5,-17.5)aE.BackgroundColor3=Color3.fromRGB(139,92,246
)aE.Text='\u{2192}'aE.TextColor3=Color3.fromRGB(255,255,255)aE.Font=Enum.Font.
GothamBlack aE.TextSize=18 aE.AutoButtonColor=false aE.ZIndex=3 Instance.new(
'UICorner',aE).CornerRadius=UDim.new(0,10)aE.MouseButton1Down:Connect(function()
u:Create(aE,TweenInfo.new(0.1,Enum.EasingStyle.Sine),{Size=UDim2.new(0,31,0,31),
Position=UDim2.new(1,-38,0.5,-15.5)}):Play()end)aE.MouseButton1Up:Connect(
function()u:Create(aE,TweenInfo.new(0.1,Enum.EasingStyle.Sine),{Size=UDim2.new(0
,35,0,35),Position=UDim2.new(1,-40,0.5,-17.5)}):Play()end)aE.MouseLeave:Connect(
function()u:Create(aE,TweenInfo.new(0.1,Enum.EasingStyle.Sine),{Size=UDim2.new(0
,35,0,35),Position=UDim2.new(1,-40,0.5,-17.5)}):Play()end)local aF=Instance.new(
'TextButton',ao)aF.Size=UDim2.new(0,35,0,45)aF.Position=UDim2.new(1,-55,0,85)aF.
BackgroundColor3=Color3.fromRGB(25,25,28)aF.Text='?'aF.TextColor3=Color3.
fromRGB(139,92,246)aF.Font=Enum.Font.GothamBlack aF.TextSize=18 aF.ZIndex=2
Instance.new('UICorner',aF).CornerRadius=UDim.new(0,12)local aG=Instance.new(
'Frame',ao)aG.Size=UDim2.new(0,0,1,0)aG.Position=UDim2.new(1,10,0,0)aG.
BackgroundColor3=Color3.fromRGB(15,15,18)aG.ClipsDescendants=true aG.ZIndex=1
Instance.new('UICorner',aG).CornerRadius=UDim.new(0,20)local aH=Instance.new(
'UIStroke',aG)aH.Color=Color3.fromRGB(139,92,246)aH.Transparency=1 aH.Thickness=
1 local aI=Instance.new('TextLabel',aG)aI.Size=UDim2.new(1,-40,0,40)aI.Position=
UDim2.new(0,15,0,0)aI.BackgroundTransparency=1 aI.Text='F.A.Q'aI.TextColor3=
Color3.fromRGB(255,255,255)aI.Font=Enum.Font.GothamBlack aI.TextSize=16 aI.
TextXAlignment=Enum.TextXAlignment.Left local aJ=Instance.new('TextButton',aG)aJ
.Size=UDim2.new(0,12,0,12)aJ.Position=UDim2.new(1,-25,0,14)aJ.BackgroundColor3=
Color3.fromRGB(255,95,87)aJ.Text=''Instance.new('UICorner',aJ).CornerRadius=UDim
.new(1,0)local aK=Instance.new('TextLabel',aG)aK.Size=UDim2.new(1,-30,0,20)aK.
Position=UDim2.new(0,15,0,45)aK.BackgroundTransparency=1 aK.Text=
'How To get Key'aK.TextColor3=Color3.fromRGB(139,92,246)aK.Font=Enum.Font.
GothamBold aK.TextSize=12 aK.TextXAlignment=Enum.TextXAlignment.Left local aL=
Instance.new('TextLabel',aG)aL.Size=UDim2.new(1,-30,0,50)aL.Position=UDim2.new(0
,15,0,65)aL.BackgroundTransparency=1 aL.Text=
[[Click 'Copy Free Key', paste the link in your browser. Complete tasks, choose duration, and paste your key.]]
aL.TextColor3=Color3.fromRGB(170,170,180)aL.Font=Enum.Font.GothamMedium aL.
TextSize=11 aL.TextXAlignment=Enum.TextXAlignment.Left aL.TextYAlignment=Enum.
TextYAlignment.Top aL.TextWrapped=true local aM=Instance.new('TextLabel',aG)aM.
Size=UDim2.new(1,-30,0,20)aM.Position=UDim2.new(0,15,0,120)aM.
BackgroundTransparency=1 aM.Text='How to Purchase Premium?'aM.TextColor3=Color3.
fromRGB(16,185,129)aM.Font=Enum.Font.GothamBold aM.TextSize=12 aM.TextXAlignment
=Enum.TextXAlignment.Left local aN=Instance.new('TextLabel',aG)aN.Size=UDim2.
new(1,-30,0,80)aN.Position=UDim2.new(0,15,0,140)aN.BackgroundTransparency=1 aN.
Text=
[[Click 'Get Premium' to open your Dashboard.
Available methods:
FunPay (Cards/SBP)
Crypto (USDT, LTC, etc.)
In-game Pets (Open ticket)]]
aN.TextColor3=Color3.fromRGB(170,170,180)aN.Font=Enum.Font.GothamMedium aN.
TextSize=11 aN.TextXAlignment=Enum.TextXAlignment.Left aN.TextYAlignment=Enum.
TextYAlignment.Top aN.TextWrapped=true local aO=false local function aP()aO=not
aO local aQ=aO and UDim2.new(0,220,1,0)or UDim2.new(0,0,1,0)local aR=aO and 0.5
or 1 u:Create(aG,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.
Out),{Size=aQ}):Play()u:Create(aH,TweenInfo.new(0.4),{Transparency=aR}):Play()
end aF.MouseButton1Click:Connect(aP)aJ.MouseButton1Click:Connect(function()if aO
then aP()end end)local aQ=Instance.new('Frame',ao)aQ.Size=UDim2.new(1,-40,0,40)
aQ.Position=UDim2.new(0,20,0,150)aQ.BackgroundColor3=Color3.fromRGB(25,25,28)aQ.
ClipsDescendants=false aQ.ZIndex=2 Instance.new('UICorner',aQ).CornerRadius=UDim
.new(0,20)local aR=Instance.new('Frame',aQ)aR.Size=UDim2.new(0.5,-4,1,-4)aR.
Position=UDim2.new(0,2,0,2)aR.BackgroundColor3=Color3.fromRGB(255,255,255)aR.
ZIndex=3 Instance.new('UICorner',aR).CornerRadius=UDim.new(0,18)local aS=
Instance.new('UIGradient',aR)aS.Color=ColorSequence.new({ColorSequenceKeypoint.
new(0,Color3.fromRGB(60,60,65)),ColorSequenceKeypoint.new(1,Color3.fromRGB(35,35
,40))})aS.Rotation=45 local aT=Instance.new('TextButton',aQ)aT.Size=UDim2.new(
0.5,0,1,0)aT.Position=UDim2.new(0,0,0,0)aT.BackgroundTransparency=1 aT.Text=
'Copy Free Key'aT.TextColor3=Color3.fromRGB(255,255,255)aT.Font=Enum.Font.
GothamMedium aT.TextSize=12 aT.ZIndex=4 local aU=Instance.new('TextButton',aQ)aU
.Size=UDim2.new(0.5,0,1,0)aU.Position=UDim2.new(0.5,0,0,0)aU.
BackgroundTransparency=1 aU.Text='Get Premium'aU.TextColor3=Color3.fromRGB(150,
150,155)aU.Font=Enum.Font.GothamMedium aU.TextSize=12 aU.ZIndex=4 local function 
aV(aW)local aX=u:Create(aR,TweenInfo.new(0.15,Enum.EasingStyle.Sine,Enum.
EasingDirection.Out),{Size=UDim2.new(0.5,2,1.2,0),Position=UDim2.new(aR.Position
.X.Scale,aR.Position.X.Offset,0,-4)})local aY=u:Create(aR,TweenInfo.new(0.3,Enum
.EasingStyle.Back,Enum.EasingDirection.Out),{Position=aW,Size=UDim2.new(0.5,-4,1
,-4)})aX:Play()aX.Completed:Connect(function()aY:Play()end)end aT.
MouseButton1Click:Connect(function()aV(UDim2.new(0,2,0,2))u:Create(aT,TweenInfo.
new(0.2),{TextColor3=Color3.fromRGB(255,255,255)}):Play()u:Create(aU,TweenInfo.
new(0.2),{TextColor3=Color3.fromRGB(150,150,155)}):Play()task.spawn(function()
local aW=false c(function()local aX=G({Url=e..'/api/has_premium?hwid='..v:
UrlEncode(N.HWID),Method='GET'})if aX and aX.StatusCode==200 and aX.Body then
local aY=v:JSONDecode(aX.Body)if type(aY)=='table'and aY.has_premium then aW=
true end end end)if aW then aT.Text='Denied: HWID linked to Premium!'u:Create(aT
,TweenInfo.new(0.2),{TextColor3=Color3.fromRGB(255,80,80)}):Play()task.delay(3,
function()if aT and aT.Parent then aT.Text='Copy Free Key'u:Create(aT,TweenInfo.
new(0.2),{TextColor3=Color3.fromRGB(255,255,255)}):Play()end end)return end if
setclipboard then setclipboard(e..'/getkey?hwid='..v:UrlEncode(N.HWID)..
'&script='..v:UrlEncode(aj))aT.Text='Copied!'task.delay(1.5,function()if aT and
aT.Parent then aT.Text='Copy Free Key'end end)end end)end)aU.MouseButton1Click:
Connect(function()aV(UDim2.new(0.5,2,0,2))u:Create(aU,TweenInfo.new(0.2),{
TextColor3=Color3.fromRGB(255,255,255)}):Play()u:Create(aT,TweenInfo.new(0.2),{
TextColor3=Color3.fromRGB(150,150,155)}):Play()if setclipboard then
setclipboard(e..'/dashboard')aU.Text='Link Copied!'task.delay(1.5,function()if
aU and aU.Parent then aU.Text='Get Premium'end end)end end)local aW=false aE.
MouseButton1Click:Connect(function()if aW then return end local aX=string.gsub(
aD.Text,'%s+','')if aX==''then return end aW=true aD.Text=''N.LoadStartTime=d()
ao.Visible=false an.Enabled=false task.spawn(function()local aY,aZ=ai(aX,aj,
false)aX=nil if aY then as()else aW=false if ao and ao.Parent then ao.Visible=
true an.Enabled=true aE.Text='\u{2192}'aB.Text=tostring(aZ or'Invalid Key')aB.
TextColor3=Color3.fromRGB(255,80,80)end end end)end)end local function aj(ak)
local al=(getgenv and getgenv())or _G local am=(type(al)=='table'and type(al.
DuskToken)=='string'and al.DuskToken~='')and al.DuskToken or nil if am then al.
DuskToken=nil ac()N.UpdatePreLoader(0.1,'Verifying dashboard token...',0.15)task
.spawn(function()local an,ao=ai(am,ak,true)if not an and ao~='Banned'then if N.
PreLoaderGui then c(function()N.PreLoaderGui:Destroy()end)end ae(ak,ao)end end)
return end if C()then ac()N.UpdatePreLoader(0.1,'Reading encrypted vault...',
0.15)task.spawn(function()local an,ao=ai('__VAULT__',ak,true)if not an and ao~=
'Banned'then if N.PreLoaderGui then c(function()N.PreLoaderGui:Destroy()end)end
ae(ak,ao)end end)else ae(ak)end end local ak={}local al=nil local function am()
for an,ao in ipairs(ak)do if typeof(ao)=='RBXScriptConnection'then ao:
Disconnect()end end table.clear(ak)if al then al:Destroy()al=nil end end local 
function an(ao)if ao.IsReady==false then return end N.LoadStartTime=d()am()aj(ao
.Id)end if#L.Scripts==1 and L.Scripts[1].IsReady~=false then an(L.Scripts[1])
return end local ao={}do local ap=A(s)if ap then local aq,ar=c(function()return
v:JSONDecode(ap)end)if aq and type(ar)=='table'then ao=ar end end end local ap=(
y and y~=0)and('u_'..tostring(y))or tostring(x)local function aq(ar,as)local at=
as and ar or nil ao[ap]=at ao[tostring(x)]=at c(function()B(s,v:JSONEncode(ao))
end)end local ar=ao[ap]or ao[tostring(x)]if ar then task.spawn(function()W(ar,
nil)end)end al=Instance.new('ScreenGui')al.Name='DuskShine_Loader'al.
DisplayOrder=2147483647 al.IgnoreGuiInset=true al.Parent=g local as=Instance.
new('CanvasGroup',al)as.Size=UDim2.new(1,0,1,0)as.BackgroundColor3=Color3.
fromRGB(15,15,20)as.BackgroundTransparency=0.2 as.GroupTransparency=1 local at=
Instance.new('ScrollingFrame',as)at.Size=UDim2.new(0.9,0,0,260)at.AnchorPoint=
Vector2.new(0.5,0.5)at.Position=UDim2.new(0.5,0,0.53,0)at.BackgroundTransparency
=1 at.ScrollingDirection=Enum.ScrollingDirection.X at.ScrollBarThickness=0 at.
BorderSizePixel=0 at.ClipsDescendants=false local au=Instance.new('UIListLayout'
,at)au.FillDirection=Enum.FillDirection.Horizontal au.HorizontalAlignment=Enum.
HorizontalAlignment.Center au.VerticalAlignment=Enum.VerticalAlignment.Center au
.Padding=UDim.new(0,40)au.SortOrder=Enum.SortOrder.LayoutOrder au:
GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()at.CanvasSize=
UDim2.new(0,au.AbsoluteContentSize.X+80,0,0)end)local av=Instance.new(
'TextLabel',as)av.Size=UDim2.new(1,0,0,50)av.AnchorPoint=Vector2.new(0.5,1)av.
Position=UDim2.new(0.5,0,0.53,-135)av.BackgroundTransparency=1 av.Text=
'Choose Script'av.TextColor3=Color3.fromRGB(255,255,255)av.Font=Enum.Font.
GothamBlack av.TextSize=38 local aw=Instance.new('TextLabel',as)aw.Size=UDim2.
new(1,0,0,30)aw.AnchorPoint=Vector2.new(0.5,0)aw.Position=UDim2.new(0.5,0,0.53,
140)aw.BackgroundTransparency=1 aw.Text=''aw.TextColor3=Color3.fromRGB(200,130,
255)aw.Font=Enum.Font.RobotoMono aw.TextSize=20 local ax=Instance.new('UIStroke'
,aw)ax.Color=Color3.fromRGB(0,0,0)ax.Thickness=1.5 local ay=false for az,aA in
ipairs(L.Scripts)do local aB=(aA.Id==ar)local aC=(aA.IsReady==false)local aD=
Instance.new('Frame',at)aD.Size=UDim2.new(0,170,0,230)aD.BackgroundColor3=Color3
.fromRGB(25,25,30)aD.ClipsDescendants=true Instance.new('UICorner',aD).
CornerRadius=UDim.new(0,12)local aE=Instance.new('UIStroke',aD)aE.Color=aB and
Color3.fromRGB(170,85,255)or Color3.fromRGB(50,50,60)aE.Thickness=2 local aF=
Instance.new('Frame',aD)aF.Size=UDim2.new(0,150,0,150)aF.Position=UDim2.new(0,10
,0,10)aF.BackgroundColor3=Color3.fromRGB(20,20,25)aF.ClipsDescendants=true
Instance.new('UICorner',aF).CornerRadius=UDim.new(0,8)local aG=Instance.new(
'ImageButton',aF)aG.Size=UDim2.new(1.15,0,1.1,0)aG.Position=UDim2.new(-7.5E-2,0,
-7.5E-2,0)aG.BackgroundTransparency=1 aG.Image=aA.Image aG.ScaleType=Enum.
ScaleType.Stretch aG.ZIndex=1 if aC then local aH=Instance.new('Frame',aF)aH.
Size=UDim2.new(1,0,1,0)aH.BackgroundColor3=Color3.fromRGB(0,0,0)aH.
BackgroundTransparency=0.4 aH.ZIndex=2 local aI=Instance.new('Frame',aF)aI.Size=
UDim2.new(1.5,0,0,24)aI.Position=UDim2.new(0.5,0,0.5,0)aI.AnchorPoint=Vector2.
new(0.5,0.5)aI.Rotation=-45 aI.BackgroundColor3=Color3.fromRGB(255,190,0)aI.
BorderSizePixel=0 aI.ZIndex=3 local aJ=Instance.new('TextLabel',aI)aJ.Size=UDim2
.new(1,0,1,0)aJ.BackgroundTransparency=1 aJ.Text='IN DEVELOPMENT'aJ.TextColor3=
Color3.fromRGB(0,0,0)aJ.Font=Enum.Font.GothamBlack aJ.TextSize=12 aJ.ZIndex=4
end local aH=Instance.new('TextLabel',aD)aH.Size=UDim2.new(0,170,0,30)aH.
Position=UDim2.new(0,0,1,-55)aH.BackgroundTransparency=1 aH.Text=aA.Name aH.
TextColor3=aC and Color3.fromRGB(150,150,150)or Color3.fromRGB(255,255,255)aH.
Font=Enum.Font.GothamBold aH.TextSize=16 local aI=Instance.new('TextButton',aD)
aI.Size=UDim2.new(0,170,0,20)aI.Position=UDim2.new(0,0,1,-28)aI.
BackgroundTransparency=1 aI.Text=''local aJ=Instance.new('Frame',aI)aJ.Size=
UDim2.new(0,16,0,16)aJ.Position=UDim2.new(0.5,-55,0.5,0)aJ.AnchorPoint=Vector2.
new(0,0.5)aJ.BackgroundColor3=aB and Color3.fromRGB(170,85,255)or Color3.
fromRGB(30,30,35)Instance.new('UICorner',aJ).CornerRadius=UDim.new(0,4)Instance.
new('UIStroke',aJ).Color=Color3.fromRGB(60,60,70)local aK=Instance.new(
'TextLabel',aI)aK.Size=UDim2.new(0,100,1,0)aK.Position=UDim2.new(0.5,-30,0,0)aK.
BackgroundTransparency=1 aK.Text='Load on execute'aK.TextColor3=Color3.fromRGB(
180,180,190)aK.Font=Enum.Font.Code aK.TextSize=12 aK.TextXAlignment=Enum.
TextXAlignment.Left local aL=Instance.new('UIScale',aD)local aM=Instance.new(
'Frame',aD)aM.Size=UDim2.new(0,310,1,0)aM.Position=UDim2.new(0,170,0,0)aM.
BackgroundTransparency=1 local aN=Instance.new('TextLabel',aM)aN.Size=UDim2.new(
1,-40,0,25)aN.Position=UDim2.new(0,15,0,10)aN.BackgroundTransparency=1 aN.
TextColor3=Color3.fromRGB(255,255,255)aN.Font=Enum.Font.GothamBold aN.TextSize=
18 aN.TextXAlignment=Enum.TextXAlignment.Left aN.Text='Latest Update: '..aA.Name
local aO=Instance.new('TextLabel',aM)aO.Size=UDim2.new(1,-40,0,20)aO.Position=
UDim2.new(0,15,0,35)aO.BackgroundTransparency=1 aO.TextColor3=Color3.fromRGB(150
,150,160)aO.Font=Enum.Font.Code aO.TextSize=13 aO.TextXAlignment=Enum.
TextXAlignment.Left aO.Text='Date updated: Loading...'task.spawn(function()c(
function()local aP=ag(aA.Id)if aP and aP.updated_at and aO and aO.Parent then aO
.Text='Date updated: '..tostring(aP.updated_at)end end)end)local aP=Instance.
new('ScrollingFrame',aM)aP.Size=UDim2.new(1,-25,1,-135)aP.Position=UDim2.new(0,
15,0,65)aP.BackgroundTransparency=1 aP.ScrollBarThickness=2 aP.BorderSizePixel=0
aP.AutomaticCanvasSize=Enum.AutomaticSize.Y aP.CanvasSize=UDim2.new(0,0,0,0)
local aQ=Instance.new('TextLabel',aP)aQ.Size=UDim2.new(1,-10,0,0)aQ.
BackgroundTransparency=1 aQ.TextColor3=Color3.fromRGB(220,220,220)aQ.Font=Enum.
Font.RobotoMono aQ.TextSize=13 aQ.TextXAlignment=Enum.TextXAlignment.Left aQ.
TextYAlignment=Enum.TextYAlignment.Top aQ.TextWrapped=true aQ.AutomaticSize=Enum
.AutomaticSize.Y aQ.Text='Loading...'local aR=Instance.new('TextButton',aM)aR.
Size=UDim2.new(1,-30,0,40)aR.Position=UDim2.new(0,15,1,-55)Instance.new(
'UICorner',aR).CornerRadius=UDim.new(0,8)if aC then aR.BackgroundColor3=Color3.
fromRGB(60,60,65)aR.Text='\u{1f512} In Development'aR.TextColor3=Color3.fromRGB(
150,150,150)aR.AutoButtonColor=false else aR.BackgroundColor3=Color3.fromRGB(35,
190,85)aR.Text='\u{25ba} Execute'aR.TextColor3=Color3.fromRGB(255,255,255)end aR
.Font=Enum.Font.GothamBold aR.TextSize=16 local aS=Instance.new('TextButton',aM)
aS.Size=UDim2.new(0,30,0,30)aS.Position=UDim2.new(1,-10,0,10)aS.AnchorPoint=
Vector2.new(1,0)aS.BackgroundTransparency=1 aS.Text='\u{2716}'aS.TextColor3=
Color3.fromRGB(150,150,150)aS.Font=Enum.Font.GothamBold aS.TextSize=16 aS.
MouseButton1Click:Connect(function()u:Create(aD,TweenInfo.new(0.4,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.new(0,170,0,230)}):Play(
)end)aR.MouseButton1Click:Connect(function()if aC then return end local aT=u:
Create(as,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{
GroupTransparency=1})aT:Play()aT.Completed:Wait()an(aA)end)table.insert(ak,aG.
MouseEnter:Connect(function()u:Create(aL,TweenInfo.new(0.2),{Scale=1.05}):Play()
u:Create(aE,TweenInfo.new(0.2),{Color=Color3.fromRGB(200,200,255)}):Play()end))
table.insert(ak,aG.MouseLeave:Connect(function()u:Create(aL,TweenInfo.new(0.2),{
Scale=1}):Play()u:Create(aE,TweenInfo.new(0.2),{Color=(aA.Id==ar)and Color3.
fromRGB(170,85,255)or Color3.fromRGB(50,50,60)}):Play()end))table.insert(ak,aG.
MouseButton1Click:Connect(function()ay=false if not aC then task.spawn(function(
)W(aA.Id,nil)end)end if aD.Size.X.Offset>200 then return end for aT,aU in
ipairs(at:GetChildren())do if aU:IsA('Frame')and aU~=aD and aU.Size.X.Offset>200
then u:Create(aU,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.
Out),{Size=UDim2.new(0,170,0,230)}):Play()end end u:Create(aD,TweenInfo.new(0.4,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.new(0,480,0,230)}):
Play()aN.Text=aA.Name aQ.Text='Fetching data...'task.spawn(function()local aT=G(
{Url=e..'/api/updatelog/'..aA.Id,Method='GET'})local aU=(aT and aT.StatusCode==
200)and aT.Body or''if aQ and aQ.Parent then if aU~=''and not aU:match(
'Not Found')then aQ.Text=aU else aQ.Text=aC and
'Module is currently in development.'or'No update log available.'end end end)end
))table.insert(ak,aI.MouseButton1Click:Connect(function()if aC then return end
ay=false local aT=not(aA.Id==ar)for aU,aV in ipairs(at:GetChildren())do if aV:
IsA('Frame')then aV.UIStroke.Color=Color3.fromRGB(50,50,60)local aW=aV:
FindFirstChild('TextButton')if aW then aW.Frame.BackgroundColor3=Color3.fromRGB(
30,30,35)end end end if aT then ar=aA.Id aq(aA.Id,true)task.spawn(function()W(aA
.Id,nil)end)u:Create(aJ,TweenInfo.new(0.2),{BackgroundColor3=Color3.fromRGB(170,
85,255)}):Play()u:Create(aE,TweenInfo.new(0.2),{Color=Color3.fromRGB(170,85,255)
}):Play()else ar=nil aq(aA.Id,false)end end))end u:Create(as,TweenInfo.new(0.5,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{GroupTransparency=0}):Play()if
ar then ay=true local az=nil for aA,aB in ipairs(L.Scripts)do if aB.Id==ar then
az=aB break end end if az then if az.IsReady==false then aw.Text=
'Auto-load cancelled: Script is in development.'aw.TextColor3=Color3.fromRGB(255
,100,100)ay=false else task.spawn(function()for aA=9,1,-1 do if not ay then aw.
Text='Auto-load cancelled.'aw.TextColor3=Color3.fromRGB(150,150,160)return end
aw.Text=string.format('Starting: %s in %d! Change settings right now if u want.'
,az.Name,aA)task.wait(1)end if ay then aw.Text='Executing...'local aA=u:Create(
as,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{
GroupTransparency=1})aA:Play()aA.Completed:Wait()an(az)end end)end end end
