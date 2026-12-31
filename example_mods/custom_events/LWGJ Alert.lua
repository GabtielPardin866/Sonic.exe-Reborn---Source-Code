function onCreate()
    lwgjAlertFFI = require('ffi')
    lwgjAlertFFI.cdef([[
        int MessageBoxA(void* hWnd, const char* lpText, const char* lpCaption, unsigned int uType);
    ]])
    lwgjAlertUser32 = lwgjAlertFFI.load('user32')
end

function onEvent(name, value1, value2)
    if name == 'LWGJ Alert' then
        runHaxeCode('FlxG.sound.pause();')
        lwgjAlertUser32.MessageBoxA(nil, value2, value1, 0x30)
        runHaxeCode('FlxG.sound.resume();')
    end
end
