function onCreate()
 makeAnimatedLuaSprite('ExeBG', 'satan/EXBg', -3500, -700); 
addAnimationByPrefix('ExeBG', 'anim', 'Idle', 10, true); 
  scaleObject('ExeBG', 3.5,3.5);
  addLuaSprite('ExeBG', false);
  end
function onBeatHit()
	objectPlayAnimation('ExeBG','anim',true)
end
