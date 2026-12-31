function onCreate()
	makeLuaSprite('Aurora','OMTBG2bg',-300,-100)
	scaleObject('Aurora', 6.3, 6.3)
	addLuaSprite('Aurora')
	setProperty('Aurora.antialiasing', false); 
	-- Overlay sprite setup
	makeLuaSprite('Overlay', 'OMTBG2', 300, 250) -- Overlay image is 'water'
	scaleObject('Overlay', 5.2, 5.2)
		setProperty('Overlay.antialiasing', false); 
	addLuaSprite('Overlay', true) -- true = add above characters
end