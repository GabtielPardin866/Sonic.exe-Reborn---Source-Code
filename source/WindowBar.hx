package;

import flixel.FlxG;
import openfl.Lib;
import openfl.events.Event;

// Window title bar that starts white and fades to the native color of the
// system (black in the Windows dark mode), in the style of Wednesday's Infidelity.
//
// Uses the Windows 11 DWM API (DWMWA_CAPTION_COLOR / DWMWA_TEXT_COLOR).
// On other systems (or Windows 10) the calls just do nothing.
//
// The native Windows 11 bar can be translucent (Mica), so its real final color is
// only known by looking at the screen: it is read and saved at the end of the fade,
// and the next times the fade ends exactly on it.
#if (cpp && windows)
@:buildXml('
<target id="haxe">
	<lib name="dwmapi.lib" />
	<lib name="advapi32.lib" />
	<lib name="user32.lib" />
	<lib name="gdi32.lib" />
</target>
')
@:cppFileCode('
#include <windows.h>
#include <dwmapi.h>

#ifndef DWMWA_USE_IMMERSIVE_DARK_MODE
#define DWMWA_USE_IMMERSIVE_DARK_MODE 20
#endif
#ifndef DWMWA_CAPTION_COLOR
#define DWMWA_CAPTION_COLOR 35
#endif
#ifndef DWMWA_TEXT_COLOR
#define DWMWA_TEXT_COLOR 36
#endif
#ifndef DWMWA_COLOR_DEFAULT
#define DWMWA_COLOR_DEFAULT 0xFFFFFFFF
#endif

static HWND wb_found = NULL;

static BOOL CALLBACK wb_enumProc(HWND hwnd, LPARAM lParam)
{
	DWORD pid = 0;
	GetWindowThreadProcessId(hwnd, &pid);
	if (pid == GetCurrentProcessId() && IsWindowVisible(hwnd) && GetWindow(hwnd, GW_OWNER) == NULL)
	{
		wb_found = hwnd;
		return FALSE;
	}
	return TRUE;
}

// Main window of this process (never the window of another program)
static HWND wb_window()
{
	wb_found = NULL;
	EnumWindows(wb_enumProc, 0);
	return wb_found;
}

static DWORD wb_readDword(const wchar_t* key, const wchar_t* name, DWORD fallback)
{
	DWORD value = 0;
	DWORD size = sizeof(value);
	if (RegGetValueW(HKEY_CURRENT_USER, key, name, RRF_RT_REG_DWORD, NULL, &value, &size) == ERROR_SUCCESS)
		return value;
	return fallback;
}

// Reads the color shown in the title bar (-1 when it can not be read safely)
static int wb_sampleCaption()
{
	HWND hwnd = wb_window();
	if (hwnd == NULL || GetForegroundWindow() != hwnd || IsIconic(hwnd))
		return -1;
	RECT r;
	if (!GetWindowRect(hwnd, &r))
		return -1;
	int x = r.left + (r.right - r.left) * 6 / 10;
	int y = r.top + 10;
	HDC dc = GetDC(NULL);
	COLORREF c = GetPixel(dc, x, y);
	ReleaseDC(NULL, dc);
	if (c == CLR_INVALID)
		return -1;
	return (GetRValue(c) << 16) | (GetGValue(c) << 8) | GetBValue(c);
}
')
#end
class WindowBar
{
	// Minimum time the bar stays white before the fade (seconds).
	public static var holdTime:Float = 0.35;
	// Fade length (seconds).
	public static var fadeTime:Float = 1.4;

	#if (cpp && windows)
	// phases: 0 = holding white, 1 = fade, 2 = waiting for Windows to redraw, 3 = done
	static var phase:Int = 3;
	static var elapsed:Float = 0;
	static var lastTime:Float = -1;
	static var smoothFrames:Int = 0;
	static var target:Int = 0x202020;
	static var targetText:Int = 0xFFFFFF;
	static var systemDark:Bool = true;
	static var darkApplied:Bool = false;
	#end

	// Makes the bar white and starts the fade to the system color.
	public static function fadeFromWhite():Void
	{
		#if (cpp && windows)
		systemDark = isSystemDark();
		darkApplied = false;
		setDarkMode(false);
		setColors(0xFFFFFF, 0x000000);

		elapsed = 0;
		lastTime = -1;
		smoothFrames = 0;
		if (phase == 3)
			Lib.current.stage.addEventListener(Event.ENTER_FRAME, onFrame);
		phase = 0;
		#end
	}

	#if (cpp && windows)
	static function onFrame(_):Void
	{
		var now:Float = Lib.getTimer() / 1000;
		var dt:Float = (lastTime >= 0) ? now - lastTime : 0;
		lastTime = now;

		switch (phase)
		{
			case 0:
				// Holds white until the game finishes loading (music playing and smooth frames),
				// otherwise the fade stutters halfway. After 8s it starts anyway.
				elapsed += dt;
				smoothFrames = (dt > 0 && dt < 0.05) ? smoothFrames + 1 : 0;
				setColors(0xFFFFFF, 0x000000);
				var loaded:Bool = FlxG.sound != null && FlxG.sound.music != null && FlxG.sound.music.playing;
				if ((elapsed >= holdTime && loaded && smoothFrames >= 10) || elapsed >= 8)
				{
					chooseTarget();
					elapsed = 0;
					phase = 1;
				}

			case 1:
				elapsed += Math.min(dt, 0.05);
				var t:Float = Math.min(elapsed / fadeTime, 1);
				var k:Float = t * t * (3 - 2 * t); // eases in and out

				// The buttons (minimize/maximize/close) change color halfway through the fade
				var wantDark:Bool = systemDark && k >= 0.5;
				if (wantDark != darkApplied)
				{
					darkApplied = wantDark;
					setDarkMode(wantDark);
				}
				setColors(mix(0xFFFFFF, target, k), mix(0x000000, targetText, k));

				if (t >= 1)
				{
					// Gives it back to Windows: the bar is 100% native again (even when it loses focus)
					resetColors();
					setDarkMode(systemDark);
					elapsed = 0;
					phase = 2;
				}

			case 2:
				// Reads the real native color and keeps it for next time
				elapsed += dt;
				if (elapsed >= 0.4)
				{
					saveNativeColor(sampleCaption());
					phase = 3;
					Lib.current.stage.removeEventListener(Event.ENTER_FRAME, onFrame);
				}

			default:
		}
	}

	static function chooseTarget():Void
	{
		target = systemCaptionColor(systemDark);
		targetText = systemDark ? 0xFFFFFF : 0x000000;

		var saved:Null<Int> = (FlxG.save != null && FlxG.save.data != null) ? FlxG.save.data.windowBarNative : null;
		var savedDark:Null<Bool> = (FlxG.save != null && FlxG.save.data != null) ? FlxG.save.data.windowBarNativeDark : null;
		if (saved != null && savedDark == systemDark)
			target = saved;
	}

	static function saveNativeColor(color:Int):Void
	{
		if (color < 0 || FlxG.save == null || FlxG.save.data == null)
			return;
		// Only accepted when it matches the theme (avoids saving something that was covering the bar)
		var lum:Float = (((color >> 16) & 0xFF) * 0.3) + (((color >> 8) & 0xFF) * 0.59) + ((color & 0xFF) * 0.11);
		if ((systemDark && lum > 110) || (!systemDark && lum < 150))
			return;
		FlxG.save.data.windowBarNative = color;
		FlxG.save.data.windowBarNativeDark = systemDark;
		FlxG.save.flush();
	}

	static function mix(from:Int, to:Int, k:Float):Int
	{
		var r:Int = Math.round(((from >> 16) & 0xFF) + ((((to >> 16) & 0xFF) - ((from >> 16) & 0xFF)) * k));
		var g:Int = Math.round(((from >> 8) & 0xFF) + ((((to >> 8) & 0xFF) - ((from >> 8) & 0xFF)) * k));
		var b:Int = Math.round((from & 0xFF) + (((to & 0xFF) - (from & 0xFF)) * k));
		return (r << 16) | (g << 8) | b;
	}

	// Colors in 0xRRGGBB.
	static function setColors(caption:Int, text:Int):Void
	{
		untyped __cpp__('
			HWND hwnd = wb_window();
			if (hwnd != NULL)
			{
				COLORREF cap = RGB(({0} >> 16) & 0xFF, ({0} >> 8) & 0xFF, {0} & 0xFF);
				COLORREF txt = RGB(({1} >> 16) & 0xFF, ({1} >> 8) & 0xFF, {1} & 0xFF);
				DwmSetWindowAttribute(hwnd, DWMWA_CAPTION_COLOR, &cap, sizeof(cap));
				DwmSetWindowAttribute(hwnd, DWMWA_TEXT_COLOR, &txt, sizeof(txt));
			}
		', caption, text);
	}

	static function resetColors():Void
	{
		untyped __cpp__('
			HWND hwnd = wb_window();
			if (hwnd != NULL)
			{
				COLORREF def = DWMWA_COLOR_DEFAULT;
				DwmSetWindowAttribute(hwnd, DWMWA_CAPTION_COLOR, &def, sizeof(def));
				DwmSetWindowAttribute(hwnd, DWMWA_TEXT_COLOR, &def, sizeof(def));
			}
		');
	}

	static function setDarkMode(dark:Bool):Void
	{
		untyped __cpp__('
			HWND hwnd = wb_window();
			if (hwnd != NULL)
			{
				BOOL value = {0} ? TRUE : FALSE;
				DwmSetWindowAttribute(hwnd, DWMWA_USE_IMMERSIVE_DARK_MODE, &value, sizeof(value));
			}
		', dark);
	}

	static function sampleCaption():Int
	{
		return untyped __cpp__('wb_sampleCaption()');
	}

	// Is Windows in dark mode for apps?
	static function isSystemDark():Bool
	{
		return untyped __cpp__('wb_readDword(L"Software\\\\Microsoft\\\\Windows\\\\CurrentVersion\\\\Themes\\\\Personalize", L"AppsUseLightTheme", 1) == 0');
	}

	// Native color of the active bar: the accent color (when enabled in the settings), otherwise the theme's.
	static function systemCaptionColor(dark:Bool):Int
	{
		var accentOnBars:Bool = untyped __cpp__('wb_readDword(L"Software\\\\Microsoft\\\\Windows\\\\DWM", L"ColorPrevalence", 0) == 1');
		if (accentOnBars)
		{
			// AccentColor comes as 0xAABBGGRR
			var abgr:Int = untyped __cpp__('(int)wb_readDword(L"Software\\\\Microsoft\\\\Windows\\\\DWM", L"AccentColor", 0)');
			return ((abgr & 0xFF) << 16) | (abgr & 0xFF00) | ((abgr >> 16) & 0xFF);
		}
		return dark ? 0x202020 : 0xFFFFFF;
	}
	#end
}
