local IMAGEM = "90902675016170"
local TAMANHO = 0.8 -- tamanho do painel
local FORSAKEN = 18687417158

local function avisar(titulo, texto)
 pcall(function()
  game:GetService("StarterGui"):SetCore("SendNotification",{
   Title = titulo, Text = texto or "", Duration = 8
  })
 end)
end

if game.PlaceId ~= FORSAKEN then
 avisar("This script only works on Forsaken, sorry!")
 return
end

local p,u = game.Players.LocalPlayer, game:GetService("UserInputService")
local V,P = Color3.fromRGB(255,20,50), Color3.fromRGB(10,10,10)
local g = Instance.new("ScreenGui",p.PlayerGui)
g.ResetOnSpawn,g.DisplayOrder = false,9999

local function criar(tipo,pai,x,y,larg,alt,txt)
 local o = Instance.new(tipo,pai)
 o.Position,o.Size = UDim2.fromOffset(x,y),UDim2.fromOffset(larg,alt)
 o.BackgroundColor3,o.BackgroundTransparency,o.BorderSizePixel = P,0.5,0
 Instance.new("UICorner",o).CornerRadius = UDim.new(0,8)
 if txt then
  o.Text,o.TextSize,o.TextColor3,o.Font = txt,13,Color3.new(1,1,1),Enum.Font.GothamBlack
  o.TextStrokeTransparency = 0.3
 end
 return o
end
local function borda(o)
 local s = Instance.new("UIStroke",o)
 s.ApplyStrokeMode,s.Color,s.Thickness = Enum.ApplyStrokeMode.Border,V,2
 s.Transparency = 0.5
end

local painel = criar("Frame",g,0,0,210,76)
painel.Position = UDim2.new(0.57,0,0.15,0)
borda(painel)
Instance.new("UIScale",painel).Scale = TAMANHO
local fundo = criar("ImageLabel",painel,0,0,210,76)
fundo.ImageTransparency,fundo.ScaleType = 0.5,Enum.ScaleType.Crop
fundo.Image = "rbxthumb://type=Asset&id="..IMAGEM.."&w=420&h=420"
local titulo = criar("TextButton",painel,3,3,176,28,"Forsaken Camera Adjustment v1.0")
titulo.TextSize,titulo.BackgroundTransparency = 9,1
local mini = criar("TextButton",painel,180,3,27,27,"-")
local b = criar("TextButton",painel,8,36,194,32,"CAM: OFF")
borda(b)

local on = false
b.Activated:Connect(function()
 on = not on
 b.Text = on and "CAM: ON" or "CAM: OFF"
end)
mini.Activated:Connect(function()
 b.Visible = not b.Visible
 local alt = b.Visible and 76 or 34
 painel.Size,fundo.Size = UDim2.fromOffset(210,alt),UDim2.fromOffset(210,alt)
 mini.Text = b.Visible and "-" or "+"
end)

local t,i0,p0
titulo.InputBegan:Connect(function(i)
 if i.UserInputType==Enum.UserInputType.Touch then t,i0,p0=i,i.Position,painel.Position end
end)
u.InputChanged:Connect(function(i)
 if i==t then
  local d=i.Position-i0
  painel.Position=p0+UDim2.fromOffset(d.X,d.Y)
 end
end)
u.InputEnded:Connect(function(i) if i==t then t=nil end end)

game:GetService("RunService"):BindToRenderStep("Cam"..tick(),201,function()
 if not on then return end
 local c = workspace.CurrentCamera
 c.CFrame = c.CFrame+Vector3.new(0,1.5,0)+c.CFrame.RightVector*1.5
end)

avisar("Camera adjustment script for Forsaken has loaded!", "Script by: Niikkz")
print("CAM carregou")
