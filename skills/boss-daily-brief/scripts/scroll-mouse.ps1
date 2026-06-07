Add-Type -AssemblyName System.Windows.Forms
Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Win32 {
    [DllImport("user32.dll")] public static extern IntPtr FindWindow(string className, string windowName);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern void mouse_event(uint dwFlags, uint dx, uint dy, uint dwData, UIntPtr dwExtraInfo);
}
"@
$MOUSEEVENTF_WHEEL = 0x0800
$hwnd = [Win32]::FindWindow("Chrome_WidgetWin_1", $null)
if ($hwnd -ne [IntPtr]::Zero) {
    [Win32]::SetForegroundWindow($hwnd)
    Start-Sleep -Milliseconds 300
    # Scroll down 3 times (negative = down)
    for ($i=0; $i -lt 3; $i++) {
        [Win32]::mouse_event($MOUSEEVENTF_WHEEL, 0, 0, 0xFF880000, [UIntPtr]::Zero)
        Start-Sleep -Milliseconds 1500
    }
}
