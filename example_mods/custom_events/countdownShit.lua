function onSongStart()
	initCountdown()
end

function initCountdown(spriteFiles, soundFiles, soundVolume)
	swagCounter = 0
	if spriteFiles == nil or #spriteFiles < 3 then spriteFiles = {'ready', 'set', 'go'} end
	if soundFiles == nil or #soundFiles < 4 then soundFiles = {'intro3', 'intro2', 'intro1', 'introGo'} end
	soundVolume = soundVolume or 0.6
	callOnLuas('onLuaCountdownStart')
	-- `spriteFiles` - The files you want to use for the countdown sprites, must be stored in an array, for example, {'readyCustom', 'setCustom', 'goCustom'}
	-- `soundFiles` - The files you want to use for the countdown sounds, must be stored in an array, for example, {'intro3-custom', 'intro2-custom', 'intro1-custom', introGo-custom}
	-- `soundVolume` - The volume you want the countdown sounds to play at.
	-- Your sound and image files should be in their respective sound/image folders.
	function countdownTick()
		if swagCounter < 4 then
			callOnLuas('onLuaCountdownTick', {swagCounter})
			if swagCounter > 0 then
				makeLuaSprite(spriteFiles[swagCounter], spriteFiles[swagCounter], 0, 0)
				setObjectCamera(spriteFiles[swagCounter], 'hud')
				screenCenter(spriteFiles[swagCounter])
				addLuaSprite(spriteFiles[swagCounter])
				
				runHaxeCode([[
					FlxTween.tween(game.getLuaObject(']]..spriteFiles[swagCounter]..[['), {alpha: 0 /*, y: game.getLuaObject(']]..spriteFiles[swagCounter]..[[').y - 100*/ }, Conductor.crochet / 1000, {
						ease: FlxEase.cubeInOut,
						onComplete: function(twn:FlxTween)
						{	
							var pee:ModchartSprite = PlayState.instance.modchartSprites.get(']]..spriteFiles[swagCounter]..[[');
			
							pee.kill();
							pee.destroy();
							
							PlayState.instance.modchartSprites.remove(pee);
						}
					});
				]])
			end
			swagCounter = swagCounter + 1
			playSound(soundFiles[swagCounter], soundVolume)
			runHaxeCode([[
				var countdownTick = new FlxTimer().start(Conductor.crochet / 1000, function(countdownTick:FlxTimer)
				{
					game.callOnLuas('countdownTick', []);
				});
				setVar('countdownTick', countdownTick);
			]])
		end
	end
	countdownTick()
end

function onLuaCountdownStart()
	debugPrint('onLuaCountdownStart : Lua countdown started!')
end

function onLuaCountdownTick(swagCounter)
	debugPrint('onLuaCountdownTick : Current Tick : '..swagCounter)
end


function onPause()
	runHaxeCode([[
		if (PlayState.instance.variables.exists('countdownTick')) {
			if (getVar('countdownTick').active) {
				getVar('countdownTick').active = false;
			}
		}
	]])
end

function onResume()
	runHaxeCode([[
		if (PlayState.instance.variables.exists('countdownTick')) {
			if (!getVar('countdownTick').active) {
				getVar('countdownTick').active = true;		
			}
		}
	]])
end

function onGameOverStart()
	runHaxeCode([[
		if (PlayState.instance.variables.exists('countdownTick')) {
			if (getVar('countdownTick').active) {
				getVar('countdownTick').active = false;
			}
		}
	]])
end