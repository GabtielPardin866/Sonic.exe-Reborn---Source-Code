function onCreate()

	
  makeAnimatedLuaSprite('WaterfallsDEAD', 'hog/DEADWaterfalls', -1100, 20); 
addAnimationByPrefix('WaterfallsDEAD', 'Waterfalls', 'British', 10, true); 
objectPlayAnimation('WaterfallsDEAD','Waterfalls',true)
 setLuaSpriteScrollFactor('WaterfallsDEAD', 1, 1);
  scaleObject('WaterfallsDEAD', 1, 1);
  addLuaSprite('WaterfallsDEAD', true);
  setProperty('WaterfallsDEAD.visible', true);
  
  makeAnimatedLuaSprite('HillsandHillsDEAD', 'hog/DEADHills', -200, 50); 
addAnimationByPrefix('HillsandHillsDEAD', 'HillsandHills', 'DumbassMF', 10, true); 
objectPlayAnimation('HillsandHillsDEAD','HillsandHills',true)
 setLuaSpriteScrollFactor('HillsandHillsDEAD', 1, 1);
  scaleObject('HillsandHillsDEAD ', 1, 1);
  addLuaSprite('HillsandHillsDEAD', true);
  setProperty('HillsandHillsDEAD.visible', true);
  
makeLuaSprite('floorDEAD', 'hog/floorDEAD', -690, -875);
addLuaSprite('floorDEAD', true);
scaleObject('floorDEAD', 1.5,1.5);
setProperty('floorDEAD.visible', true);

 makeLuaSprite('bg', 'hog/bg', -490, -350);
 setLuaSpriteScrollFactor('bg', 1,1);
  scaleObject('bg', 1.3,1.3);
  addLuaSprite('bg', true);
  --lo sabia
 makeAnimatedLuaSprite('Waterfalls', 'hog/Waterfalls', -1100, 20); 
addAnimationByPrefix('Waterfalls', 'Waterfalls', 'British', 10, true); 
objectPlayAnimation('Waterfalls','Waterfalls',true)
 setLuaSpriteScrollFactor('Waterfalls', 1, 1);
  scaleObject('Waterfalls', 1, 1);
  addLuaSprite('Waterfalls', false);
  --tu eres espantaviejas
  makeAnimatedLuaSprite('HillsandHills', 'hog/HillsandHills', -200, 50); 
addAnimationByPrefix('HillsandHills', 'HillsandHills', 'DumbassMF', 10, true); 
objectPlayAnimation('HillsandHills','HillsandHills',true)
 setLuaSpriteScrollFactor('HillsandHills', 1, 1);
  scaleObject('HillsandHills ', 1, 1);
  addLuaSprite('HillsandHills', false);
  
makeLuaSprite('floor', 'hog/floor', -510, -700);
addLuaSprite('floor', false);
scaleObject('floor', 1.3, 1.3);
end
--jijijijaaaaa 
--Nickobelit

--if you steal this fuck you ( not if you give credits :) )
function onBeatHit()
	if beatHitFuncs[curBeat] then 
		beatHitFuncs[curBeat]()
	end
end


if curStep == 0 then
	removeLuaSprite('floor', true);
	removeLuaSprite('HillsandHills', true);
	removeLuaSprite('Waterfalls', true);
	removeLuaSprite('bg', true);
	removeLuaSprite('Piedraxd', true);
	end
	if curStep == 2 then
    setProperty('cameraSpeed', 2.2);
	setProperty('bgDead.visible', true);
	setProperty('WaterfallsDEAD.visible', true);
	setProperty('HillsandHillsDEAD.visible', true);
	setProperty('floorDEAD.visible', true);
	setProperty('PiedraDEADxd.visible', true);
	setProperty('timeBar.color', getColorFromHex('ff0015'))
	addLuaScript('custom_events/NickobelitAdiosVidaxd')
	end
