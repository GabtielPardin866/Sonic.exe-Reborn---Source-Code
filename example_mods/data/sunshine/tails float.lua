-- Floating and spinning effect for opponent (dad) in Psych Engine 0.6.3

local baseX = 0
local baseY = 0

local floatRadius = 30 -- How far the float circle is
local floatSpeed = 1.2 -- How fast the float spins

-- Define up to 3 step changes for speed and radius
local floatChanges = {
	{step = 128, speed = 2.0, radius = 60},
	{step = 256, speed = 0.7, radius = 15},
	{step = 384, speed = 3.5, radius = 40}
}
local spinSpeed = 1.5 -- How fast the opponent spins (radians per second)

function onCreatePost()
	-- Store the opponent's base position
	baseX = getProperty('dad.x')
	baseY = getProperty('dad.y')
end

function onStepHit()
	for i, change in ipairs(floatChanges) do
		if curStep == change.step then
			floatSpeed = change.speed
			floatRadius = change.radius
		end
	end
end

function onUpdate(elapsed)
	local time = getSongPosition() / 1000 -- time in seconds
	-- Calculate new position in a circle
	local offsetX = math.cos(time * floatSpeed) * floatRadius
	local offsetY = math.sin(time * floatSpeed) * floatRadius
	setProperty('dad.x', baseX + offsetX)
	setProperty('dad.y', baseY + offsetY)
end
