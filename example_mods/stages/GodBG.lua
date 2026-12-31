function onCreate()
	makeAnimatedLuaSprite('EggStage', 'exe/EggStage', -1000, -950);
	setLuaSpriteScrollFactor('EggStage', 0.7, 0.7);
	addAnimationByPrefix('EggStage', 'EggStage', 'EggStage Flame', 10, true);
	scaleObject('EggStage', 7, 7);
  addLuaSprite('EggStage', false);
  setProperty('cameraSpeed', 2.2);
  setProperty('health', 0.25);
end