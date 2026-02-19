wait ("0.1")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local effects = {
	"BloomEffect",
	"SunRaysEffect",
	"BlurEffect",
	"ColorCorrectionEffect",
	"DepthOfFieldEffect",
	"Atmosphere",
	"Sky"
}

local function clearEffects()
	for _,v in pairs(Lighting:GetChildren()) do
		for _,e in ipairs(effects) do
			if v.ClassName == e then
				v:Destroy()
			end
		end
	end
end

local function forceClean()
	clearEffects()
	Lighting.ChildAdded:Connect(function(c)
		for _,e in ipairs(effects) do
			if c.ClassName == e then
				task.wait()
				c:Destroy()
			end
		end
	end)
end

forceClean()

player.CharacterAdded:Connect(function()
	task.wait(1)
	forceClean()
end)

task.spawn(function()
	while true do
		clearEffects()
		task.wait(0.5)
	end
end)
