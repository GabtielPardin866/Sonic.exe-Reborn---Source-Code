function onCreate()

setProperty("showComboNum", false)
setProperty("showRating", false)

		makeLuaSprite('whitebg', '', -500, -500)
		setScrollFactor('whitebg', 0, 0)
		makeGraphic('whitebg', 5000, 5000, '000000')
		addLuaSprite('whitebg', true)

    makeLuaSprite('hud','sonicnes/nesborder', 0, 0);
    addLuaSprite('hud',false);
    setGraphicSize('hud',1280,720);
    setProperty('hud.antialiasing', false);
    setObjectCamera('hud','hud');
    updateHitbox('hud');

    makeLuaSprite('BG', 'sonicnes/nesbg', -100, 30);
    addLuaSprite('BG', false);
    setProperty('BG.antialiasing', false);
    scaleObject('BG', 9, 9);

function onUpdate(elapsed)
if curStep == 1 then

	setProperty('whitebg.alpha', 0,  0, "quartInOut");
	
function onUpdate(elapsed)
if curStep == 4144 then

	setProperty('whitebg.alpha', 1, 5, "quartInOut");

end
end
end
end
end