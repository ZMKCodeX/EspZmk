-- LocalScript - StarterPlayerScripts
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local function criarESP(player)
	if player == LocalPlayer then return end
	if not player.Character or not player.Character:FindFirstChild("Head") then return end
	if player.Team == LocalPlayer.Team then return end -- Team Check!

	local head = player.Character:WaitForChild("Head")

	if head:FindFirstChild("ESP_Info") then return end

	-- Criar o BillboardGui
	local billboard = Instance.new("BillboardGui")
	billboard.Name = "ESP_Info"
	billboard.Size = UDim2.new(0, 150, 0, 60)
	billboard.StudsOffset = Vector3.new(0, 2.5, 0)
	billboard.AlwaysOnTop = true
	billboard.Adornee = head
	billboard.Parent = head

	local texto = Instance.new("TextLabel")
	texto.Size = UDim2.new(1, 0, 1, 0)
	texto.BackgroundTransparency = 1
	texto.TextColor3 = Color3.new(1, 1, 1)
	texto.TextStrokeTransparency = 0.5
	texto.Font = Enum.Font.SourceSansBold
	texto.TextScaled = true
	texto.Text = "Carregando..."
	texto.Parent = billboard

	-- Atualização em tempo real
	RunService.RenderStepped:Connect(function()
		if player.Character and player.Character:FindFirstChild("Humanoid") and player.Character:FindFirstChild("Head") then
			local distance = math.floor((player.Character.Head.Position - LocalPlayer.Character.Head.Position).Magnitude)
			local health = math.floor(player.Character.Humanoid.Health)
			texto.Text = string.format("🧍 %s\n📏 %dm\n❤️ %d HP", player.Name, distance, health)
		else
			texto.Text = "Desconhecido"
		end
	end)
end

-- Criar ESP para jogadores já presentes
for _, player in pairs(Players:GetPlayers()) do
	if player ~= LocalPlayer then
		player.CharacterAdded:Connect(function()
			wait(1)
			criarESP(player)
		end)
		if player.Character then
			criarESP(player)
		end
	end
end

-- Criar ESP para jogadores que entrarem depois
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		wait(1)
		criarESP(player)
	end)
end)
