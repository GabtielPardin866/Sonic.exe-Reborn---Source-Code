function onEvent(name, value1, value2)
  if name == 'characterInWindowboyfriend' then
    addHaxeLibrary('Lib', 'openfl')
    addHaxeLibrary('Application', 'openfl.display')
    addHaxeLibrary('Application', 'lime.app')
    addHaxeLibrary('FlxG', 'flixel')
    addHaxeLibrary('Matrix', 'openfl.geom')
    addHaxeLibrary('Rectangle', 'openfl.geom')
    addHaxeLibrary('Sprite', 'openfl.display')

    setProperty('boyfriend.visible',false)
    runHaxeCode([[
        windowDad = Application.current.createWindow({
            title: 'Boyfriend.exe',
            width: game.boyfriend.frameWidth + 20,
            height: game.boyfriend.frameHeight + 20,
            borderless: true,
            alwaysOnTop: true
        });]])

    ffi = require('ffi')

    ffi.cdef[[
        typedef int BOOL;
        typedef int BYTE;
        typedef int LONG;
        typedef LONG DWORD;
        typedef DWORD COLORREF;
        typedef unsigned long HANDLE;
        typedef HANDLE HWND;
        typedef int bInvert;

        HWND GetActiveWindow(void);
        
        LONG SetWindowLongA(HWND hWnd, int nIndex, LONG dwNewLong);

        HWND SetLayeredWindowAttributes(HWND hwnd, COLORREF crKey, BYTE bAlpha, DWORD dwFlags);

        DWORD GetLastError();
    ]]
    
    runHaxeCode([[
        FlxG.mouse.useSystemCursor = true;
        windowDad.x = 1300;
        windowDad.y = 140;
        boyfriendWin = new Sprite();
        var boyfriendScrollWin = new Sprite();
        windowDad.stage.addEventListener("keyDown", FlxG.keys.onKeyDown);
        windowDad.stage.addEventListener("keyUp", FlxG.keys.onKeyUp);
        var m = new Matrix();
        boyfriendWin.graphics.beginBitmapFill(game.boyfriend.pixels, m);
        boyfriendWin.graphics.drawRect(0, 0, game.boyfriend.pixels.width, game.boyfriend.pixels.height);
        boyfriendWin.graphics.endFill();
        bruh = new Sprite();
        bruh.graphics.beginFill(0x010101, 1);
        bruh.graphics.drawRect(0, 0, windowDad.width, windowDad.height);
        bruh.graphics.endFill();
        windowDad.stage.addChild(bruh);
        windowDad.stage.addChild(boyfriendWin);
        boyfriendWin.scaleX = game.camGame.zoom;
        boyfriendWin.scaleY = game.camGame.zoom;
    ]])
    setTransparency(0x00010101)
    runHaxeCode("Application.current.window.focus();")

    function onUpdate(elapsed)
    runHaxeCode([[  
        var boyfriendFrame = game.boyfriend._frame;
        
        if (boyfriendFrame == null || boyfriendFrame.frame == null) return; // prevents crashes (i think???)
            
        var rect = new Rectangle(boyfriendFrame.frame.x, boyfriendFrame.frame.y, boyfriendFrame.frame.width, boyfriendFrame.frame.height);
        
        boyfriendWin.scrollRect = rect;
        boyfriendWin.x = 33 + (((boyfriendFrame.offset.x) - (game.boyfriend.offset.x)) * boyfriendWin.scaleX);
        boyfriendWin.y = 33 + (((boyfriendFrame.offset.y) - (game.boyfriend.offset.y)) * boyfriendWin.scaleY);   
    ]])
    end
  end
end
function setTransparency(color)
    local win = ffi.C.GetActiveWindow()
    if win == nil then
        debugPrint('Error finding window!!! idiot!!!!')
        debugPrint('cool code: '..tostring(ffi.C.GetLastError()))
    end
    if ffi.C.SetWindowLongA(win, -20, 0x00080000) == 0 then
        debugPrint('error setting window to be layed WTF DFOES THAT EVBEN MEAN LMAOOO!!! IM NOT NO NERD!')
        debugPrint('cool code: '..tostring(ffi.C.GetLastError()))
    end
    if ffi.C.SetLayeredWindowAttributes(win, color, 0, 0x00000001) == 0 then
        debugPrint('error setting color key or whatever')
        debugPrint('cool code: '..tostring(ffi.C.GetLastError()))
    end
end