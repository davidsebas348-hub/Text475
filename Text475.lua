local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Backpack = LocalPlayer:WaitForChild("Backpack")

local SendTool = ReplicatedStorage.ShopAssetsFolder.AssetRemotes.SendTool
local GymBulkEvent = ReplicatedStorage.ShopAssetsFolder.AssetRemotes.BatonRemotes.GymBulkEvent

local Tool = Character:FindFirstChild("GymBaton") or Backpack:FindFirstChild("GymBaton")

-- Si no tiene la tool, pedirla
if not Tool then
	SendTool:FireServer("GymBaton", true, true)

	repeat
		task.wait()
		Tool = Character:FindFirstChild("GymBaton") or Backpack:FindFirstChild("GymBaton")
	until Tool
end

-- Equiparla automáticamente
if Tool.Parent == Backpack then
	Character.Humanoid:EquipTool(Tool)
end

-- Esperar a que quede equipada
repeat
	task.wait()
until Character:FindFirstChild("GymBaton")

-- Activar una vez
GymBulkEvent:FireServer(true)
