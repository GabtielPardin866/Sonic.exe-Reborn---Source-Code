function onCreate()
	makeLuaSprite('bg', 'bgs/run/sky', 0, 0);
	addLuaSprite('bg');
	
	makeLuaSprite('grassback', 'bgs/run/GrassBack', 0, 0);
	addLuaSprite('grassback');
	
	makeLuaSprite('treesback', 'bgs/run/trees', 0, 0);
	addLuaSprite('treesback');
	
	makeLuaSprite('grass', 'bgs/run/Grass', 0, 0);
	addLuaSprite('grass');
	
	makeLuaSprite('treesfront', 'bgs/run/TreesFront', 0, 0);
	addLuaSprite('treesfront', true);	
	
	makeLuaSprite('treesover', 'bgs/run/TopOverlay', 0, 0);
	addLuaSprite('treesover', true);	
	
	setProperty('gfGroup.alpha', 0);
end
