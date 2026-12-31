function onCreate()

  makeLuaSprite('jumpscaresonic', 'jumpscares/Sonic', 0, 0)
  setObjectCamera('jumpscaresonic', 'other')
  scaleObject('jumpscaresonic', 1.0, 1.0)
  addLuaSprite('jumpscaresonic',false)

  setProperty('jumpscaresonic.visible', false);

end

function onStepHit()



if curStep==715 then
    setProperty('jumpscaresonic.visible', true)
    playSound('scream/SonicBoom', 0.9)
  end

  if curStep==720 then
   doTweenAlpha('jumpscaresonic','jumpscaresonic', 0,1)
  end

  if curStep==730 then
   setProperty('jumpscaresonic.visible', false)
  end
end
