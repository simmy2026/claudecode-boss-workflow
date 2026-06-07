Add-Type -AssemblyName System.Windows.Forms
Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Win32 {
    [DllImport("user32.dll")] public static extern IntPtr FindWindow(string className, string windowName);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hWnd);
}
"@
$hwnd = [Win32]::FindWindow("Chrome_WidgetWin_1", $null)
if ($hwnd -ne [IntPtr]::Zero) {
    [Win32]::SetForegroundWindow($hwnd)
    Start-Sleep -Milliseconds 500
    [System.Windows.Forms.SendKeys]::SendWait('{PGDN}')
    Start-Sleep 2
    [System.Windows.Forms.SendKeys]::SendWait('{PGDN}')
    Start-Sleep 2
    [System.Windows.Forms.SendKeys]::SendWait('{PGDN}')
}
