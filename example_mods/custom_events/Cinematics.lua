-- Created by RamenDominoes (Feel free to credit or not I don't really care)
--Not bad for my first event created... I think

start = 0

finish = 0



function onCreate()
	

	--THE TOP BAR
	makeLuaSprite('UpperBar', 'empty', 0, -120)
	makeGraphic('UpperBar', 1280, 120, '000000')
	setObjectCamera('UpperBar', 'hud')
	addLuaSprite('UpperBar', false)


	--THE BOTTOM BAR
	makeLuaSprite('LowerBar', 'empty', 0, 720)
	makeGraphic('LowerBar', 1280, 120, '000000')
	setObjectCamera('LowerBar', 'hud')
	addLuaSprite('LowerBar', false)

	-- try to draw the lower cinematic bar beneath common HUD elements (safe fallback)
	pcall(function()
		local names = {'healthBar','healthBarBG','healthBarFG','iconP1','iconP2','scoreTxt','timeBar','timeTxt'}
		local minOrder = nil
		for i,name in ipairs(names) do
			local ok, ord = pcall(function() return getObjectOrder(name) end)
			if ok and ord then
				if not minOrder or ord < minOrder then minOrder = ord end
			end
		end
		if minOrder then
			local target = minOrder - 1
			if target < 0 then target = 0 end
			setObjectOrder('LowerBar', target)
		end
	end)

end


function onUpdate()

	if start == 1 then

	doTweenY('Cinematics1', 'UpperBar', 0, 0.5, 'Linear')

	-- ensure LowerBar stays below HUD elements when showing
	pcall(function()
		local names = {'healthBar','healthBarBG','healthBarFG','iconP1','iconP2','scoreTxt','timeBar','timeTxt'}
		local minOrder = nil
		for i,name in ipairs(names) do
			local ok, ord = pcall(function() return getObjectOrder(name) end)
			if ok and ord then
				if not minOrder or ord < minOrder then minOrder = ord end
			end
		end
		if minOrder then
			local target = minOrder - 1
			if target < 0 then target = 0 end
			setObjectOrder('LowerBar', target)
		end
	end)

	doTweenY('Cinematics2', 'LowerBar', 600, 0.5, 'Linear')
	end

	if downscroll and start == 1 then

	-- try to draw the cinematic bars beneath common HUD elements when downscroll is active
	pcall(function()
		local names = {'healthBar','healthBarBG','healthBarFG','iconP1','iconP2','scoreTxt','timeBar','timeTxt'}
		local minOrder = nil
		for i,name in ipairs(names) do
			local ok, ord = pcall(function() return getObjectOrder(name) end)
			if ok and ord then
				if not minOrder or ord < minOrder then minOrder = ord end
			end
		end
		if minOrder then
			local target = minOrder - 1
			if target < 0 then target = 0 end
			setObjectOrder('UpperBar', target)
			setObjectOrder('LowerBar', target)
		end
	end)

	doTweenY('Cinematics1', 'UpperBar', 0, 0.5, 'Linear')
	doTweenY('Cinematics2', 'LowerBar', 600, 0.5, 'Linear')
	end


	if finish == 2 then
	
	doTweenY('Cinematics1', 'UpperBar', -120, 0.5, 'Linear')
	doTweenY('Cinematics2', 'LowerBar', 720, 0.5, 'Linear')
	end

	if downscroll and finish == 2 then
	
	doTweenY('Cinematics1', 'UpperBar', -120, 0.5, 'Linear')
	doTweenY('Cinematics2', 'LowerBar', 720, 0.5, 'Linear')
	end
	
end

function onEvent(name,value1,value2)
	if name == 'Cinematics' then
		start = tonumber(value1)
		finish = tonumber(value2)
			end
	
		end
