function onCreate()
    local IconPath='icon32'
	setPropertyFromClass('lime.app.Application', 'current.window.title', "Sonic.exe Reborn")
    addHaxeLibrary('Application', 'lime.app')
    addHaxeLibrary('Image','lime.graphics')
    runHaxeCode([[
        var Icon:Image=Image.fromFile(Paths.modFolders('images/]]..IconPath..[[.png'));
        Application.current.window.setIcon(Icon);
    ]])
end


function onCreate()
setPropertyFromClass('openfl.Lib', 'application.window.title', 'Sonic.exe Reborn: ' .. songName)
end

function onPause()
setPropertyFromClass('openfl.Lib', 'application.window.title', '[Paused] Sonic.exe Reborn: ' .. songName)
end

function onResume()
setPropertyFromClass('openfl.Lib', 'application.window.title', 'Sonic.exe Reborn: ' .. songName)
end
function onDestroy()
	setPropertyFromClass('lime.app.Application', 'current.window.title', 'Sonic.exe Reborn')
end