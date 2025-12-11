;==============================================================
; WinSysCommandClose — Send WM_SYSCOMMAND/SC_CLOSE to a target window
;
; GitHub: https://github.com/SevenKeyboard/win-sys-command-close
; Author: SevenKeyboard Ltd. (2025)
; License: The Unlicense
;==============================================================
#Requires AutoHotkey v1.0.90+
class VersionManager_winSysCommandClose
{
    static _ := VersionManager_winSysCommandClose._init()
    _init()    {
        global
        WINSYSCOMMANDCLOSE_VERSION := "1.0.0"
    }
}
winSysCommandClose(winTitle:="", winText:="", excludeTitle:="", excludeText:="")    {
    static WM_SYSCOMMAND:=0x0112, SC_CLOSE:=0xF060
    if (winTitle!=""
        && winTitle~="D)^(?:[[:digit:]]+|(0[Xx][[:xdigit:]]+))$"
        && dllCall("User32.dll\IsWindow", "Ptr",winTitle))    {
        hwnd:=winTitle
    }  else if !(hwnd:=winExist(winTitle, winText, excludeTitle, excludeText))    {
        return 0
    }
    return dllCall("User32.dll\PostMessage", "Ptr",hWnd, "UInt",WM_SYSCOMMAND, "UPtr",SC_CLOSE, "Ptr",0)
}