function onCreate()

  makeLuaSprite('jumpscaresonic', 'jumpscares/Sonic', 0, 0)
  setObjectCamera('jumpscaresonic', 'other')
  scaleObject('jumpscaresonic', 1.0, 1.0)
  addLuaSprite('jumpscaresonic',false)

  setProperty('jumpscaresonic.visible', false);


    makeLuaSprite('Play', 'PlayGame', 0, 0)
  setObjectCamera('Play', 'other')
  scaleObject('Play', 0.6, 0.6)
  addLuaSprite('Play',false)

  setProperty('Play.visible', false);
end

function onStepHit()



if curStep==1056 then
    setProperty('jumpscaresonic.visible', true)
    playSound('scream/SonicBoom', 0.9)
  end

  if curStep==1056 then
   doTweenAlpha('jumpscaresonic','jumpscaresonic', 0,1)
  end

  if curStep==1071 then
   setProperty('jumpscaresonic.visible', false)
  end

  if curStep==708 then
    setProperty('Play.visible', true)
  end

  if curStep==725 then
   doTweenAlpha('Play','Play', 0,1)
  end

  if curStep==725 then
   setProperty('Play.visible', false)
  end
end