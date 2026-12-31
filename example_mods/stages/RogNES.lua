function onCreate()--IVE PLAYED THESE GAMES BEFORE, IVE SAID IVE PLAYED THESE GAMES BEFORE, I SAW PEOPLE DIE!!!!!!!!!!!

 makeLuaSprite('bg', 'ROGNES/sky', -490, -430);
 setLuaSpriteScrollFactor('bg', 1,1);
  scaleObject('bg', 6.3,6.3);
  addLuaSprite('bg', false);
  setProperty('bg.antialiasing', false);
  setProperty('Waterfalls.antialiasing', false);
  setProperty('Hill.antialiasing', false);
  setProperty('floor.antialiasing', false);
  setProperty('tree.antialiasing', false);
  setProperty('Long.antialiasing', false);
  setProperty('Boing.antialiasing', false);
 makeAnimatedLuaSprite('Waterfalls', 'ROGNES/Water', -490, -360); 
addAnimationByPrefix('Waterfalls', 'Waterfalls', 'flash', 10, true); 
objectPlayAnimation('Waterfalls','Waterfalls',true)
 setLuaSpriteScrollFactor('Waterfalls', 1, 1);
  scaleObject('Waterfalls', 6, 6);
  addLuaSprite('Waterfalls', false);
  makeLuaSprite('Hill', 'ROGNES/Bghill', -490, -360);
  addLuaSprite('Hill', false);
  scaleObject('Hill', 6.3, 6.3);
  
makeLuaSprite('floor', 'ROGNES/grass', -490, -360);
addLuaSprite('floor', false);
scaleObject('floor', 6.3, 6.3);
makeLuaSprite('tree', 'ROGNES/palms', -490, -360);
addLuaSprite('tree', false);
scaleObject('tree', 6.3, 6.3);
makeLuaSprite('Long', 'ROGNES/huh', -490, -360);
addLuaSprite('Long', false);
scaleObject('Long', 6.3, 6.3);
makeAnimatedLuaSprite('Boing', 'ROGNES/Flower', -490, -360); 
addAnimationByPrefix('Boing', 'Boing', 'Bounce', 10, true); 
objectPlayAnimation('Boing','Boing',true)
 setLuaSpriteScrollFactor('Boing', 1, 1);
  scaleObject('Boing', 6, 6);
  addLuaSprite('Boing', false);
  
  makeLuaSprite('hud','ROGNES/nesborder', 0, 0);
  addLuaSprite('hud',false);
  setGraphicSize('hud',1280,720);
  setProperty('hud.antialiasing', false);
  setObjectCamera('hud','hud');
  updateHitbox('hud');
end
