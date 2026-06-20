$Host.UI.RawUI.WindowTitle = "MultiStrafeTool - by Latei"
$filesDir = Join-Path $PSScriptRoot ""
Set-Location $filesDir

$definition = @"
using System;
using System.Runtime.InteropServices;
public class ConsoleHelper {
    [DllImport("user32.dll")]
    public static extern int SetWindowLong(IntPtr hWnd, int nIndex, int dwNewLong);
    [DllImport("user32.dll")]
    public static extern int GetWindowLong(IntPtr hWnd, int nIndex);
    [DllImport("user32.dll")]
    public static extern bool SetLayeredWindowAttributes(IntPtr hWnd, uint crKey, byte bAlpha, uint dwFlags);
    [DllImport("kernel32.dll")]
    public static extern IntPtr GetConsoleWindow();
}
"@
if (-not ([System.Management.Automation.PSTypeName]'ConsoleHelper').Type) {
    Add-Type -TypeDefinition $definition
}
$hwnd = [ConsoleHelper]::GetConsoleWindow()
if ($hwnd -ne [IntPtr]::Zero) {
    $style = [ConsoleHelper]::GetWindowLong($hwnd, -20)
    [ConsoleHelper]::SetWindowLong($hwnd, -20, $style -bor 0x80000)
    [ConsoleHelper]::SetLayeredWindowAttributes($hwnd, 0, 210, 2)
}

$Host.UI.RawUI.BackgroundColor = [ConsoleColor]::DarkMagenta
$Host.UI.RawUI.ForegroundColor = [ConsoleColor]::White
Clear-Host

$banner = Get-Content -Path (Join-Path $filesDir "BANNER.txt") -Raw

$options = @(
    "Filter Keys",
    "Clumsy",
    "Keys2X Setup",
    "Macro Gamer",
    "Movement Opti",
    "Preview & Links",
    "Exit"
)
$selected = 0

function Get-Status-Text($name, $file) {
    if (-not (Test-Path $file)) {
        return "Missing"
    }
    $proc = Get-Process -Name $name -ErrorAction SilentlyContinue
    if ($proc) {
        return "Active"
    }
    return "Ready"
}

function Optimize-Movement {
    Clear-Host
    Write-Host "  ========================================================================="
    Write-Host "                  APPLYING LATENCY & MOVEMENT OPTIMIZATIONS" -ForegroundColor Yellow
    Write-Host "  ========================================================================="
    Write-Host ""
    
    Set-ItemProperty -Path "HKLM:\System\CurrentControlSet\Services\kbdclass\Parameters" -Name "KeyboardDataQueueSize" -Value 20 -Force
    Set-ItemProperty -Path "HKLM:\System\CurrentControlSet\Services\mouclass\Parameters" -Name "MouseDataQueueSize" -Value 20 -Force
    
    $systemProfilePath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"
    Set-ItemProperty -Path $systemProfilePath -Name "SystemResponsiveness" -Value 0 -Force
    Set-ItemProperty -Path $systemProfilePath -Name "NetworkThrottlingIndex" -Value 4294967295 -Force
    
    $gamesPath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games"
    Set-ItemProperty -Path $gamesPath -Name "GPU Priority" -Value 8 -Force
    Set-ItemProperty -Path $gamesPath -Name "Priority" -Value 6 -Force
    Set-ItemProperty -Path $gamesPath -Name "Scheduling Category" -Value "High" -Force
    Set-ItemProperty -Path $gamesPath -Name "SFIO Priority" -Value "High" -Force
    
    bcdedit /set disabledynamictick yes
    bcdedit /set useplatformclock no
    
    Write-Host ""
    Write-Host "  Optimizations applied successfully!" -ForegroundColor Green
    Write-Host "  Please restart your PC for all changes to take effect." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  Press any key to return..." -ForegroundColor White
    [Console]::ReadKey($true) | Out-Null
}

function Show-Menu {
    Clear-Host
    Write-Host "  =========================================================================" -ForegroundColor White
    Write-Host $banner -ForegroundColor White
    Write-Host "  =========================================================================" -ForegroundColor White
    Write-Host "              Strafe & Movement Optimization Tool & Multi-Tool             " -ForegroundColor White
    Write-Host "  =========================================================================" -ForegroundColor White
    Write-Host ""
    
    $status1 = Get-Status-Text "FilterKeysSetter" ".\FilterKeysSetter.exe"
    $status2 = Get-Status-Text "clumsy" ".\clumsy.exe"
    $status3 = Get-Status-Text "Keys2XInputSetup_x64" ".\Keys2XInputSetup_x64.exe"
    $status4 = Get-Status-Text "MacroGamer" ".\MacroGamer_v275_Setup.msi"
    
    $statuses = @($status1, $status2, $status3, $status4, "", "", "")
    
    for ($i = 0; $i -lt $options.Length; $i++) {
        $prefix = if ($i -eq $selected) { " > " } else { "   " }
        $bgColor = if ($i -eq $selected) { "Magenta" } else { "DarkMagenta" }
        
        $paddedName = $options[$i].PadRight(20)
        $statusText = $statuses[$i]
        
        Write-Host "  " -NoNewline -BackgroundColor DarkMagenta
        Write-Host $prefix -NoNewline -ForegroundColor White -BackgroundColor $bgColor
        Write-Host "($($i+1)) " -NoNewline -ForegroundColor White -BackgroundColor $bgColor
        Write-Host $paddedName -NoNewline -ForegroundColor White -BackgroundColor $bgColor
        
        if ($statusText) {
            $statusColor = "White"
            if ($statusText -eq "Missing") { $statusColor = "Red" }
            elseif ($statusText -eq "Active") { $statusColor = "Green" }
            elseif ($statusText -eq "Ready") { $statusColor = "Cyan" }
            
            Write-Host "[$statusText]" -ForegroundColor $statusColor -BackgroundColor $bgColor
        } else {
            Write-Host "" -BackgroundColor $bgColor
        }
    }
    Write-Host ""
    Write-Host "  [Use Arrow Keys or Numbers, Press Enter to Select]" -ForegroundColor White
    Write-Host ""
    Write-Host "  =========================================================================" -ForegroundColor White
    Write-Host "                               developed by latei                          " -ForegroundColor White
    Write-Host "  =========================================================================" -ForegroundColor White
}

while ($true) {
    Show-Menu
    $key = [Console]::ReadKey($true)
    if ($key.Key -eq "UpArrow") {
        $selected = ($selected - 1 + $options.Length) % $options.Length
    } elseif ($key.Key -eq "DownArrow") {
        $selected = ($selected + 1) % $options.Length
    } elseif ($key.Key -eq "D1" -or $key.Key -eq "NumPad1") {
        $selected = 0; Show-Menu; Start-Process ".\FilterKeysSetter.exe"
    } elseif ($key.Key -eq "D2" -or $key.Key -eq "NumPad2") {
        $selected = 1; Show-Menu; Start-Process ".\clumsy.exe"
    } elseif ($key.Key -eq "D3" -or $key.Key -eq "NumPad3") {
        $selected = 2; Show-Menu; Start-Process ".\Keys2XInputSetup_x64.exe"
    } elseif ($key.Key -eq "D4" -or $key.Key -eq "NumPad4") {
        $selected = 3; Show-Menu; Start-Process ".\MacroGamer_v275_Setup.msi"
    } elseif ($key.Key -eq "D5" -or $key.Key -eq "NumPad5") {
        $selected = 4; Show-Menu; Optimize-Movement
    } elseif ($key.Key -eq "D6" -or $key.Key -eq "NumPad6") {
        $selected = 5; Show-Menu; Start-Process "https://www.youtube.com/@lateiprivado"; Start-Process "https://github.com/lateidev"; Start-Process "https://discord.gg/yamyamtr"
    } elseif ($key.Key -eq "D7" -or $key.Key -eq "NumPad7") {
        exit
    } elseif ($key.Key -eq "Enter") {
        if ($selected -eq 0) {
            Start-Process ".\FilterKeysSetter.exe"
        } elseif ($selected -eq 1) {
            Start-Process ".\clumsy.exe"
        } elseif ($selected -eq 2) {
            Start-Process ".\Keys2XInputSetup_x64.exe"
        } elseif ($selected -eq 3) {
            Start-Process ".\MacroGamer_v275_Setup.msi"
        } elseif ($selected -eq 4) {
            Optimize-Movement
        } elseif ($selected -eq 5) {
            Start-Process "https://www.youtube.com/@lateiprivado"
            Start-Process "https://github.com/oxLatei"
            Start-Process "https://discord.gg/yamyam"
        } elseif ($selected -eq 6) {
            exit
        }
        Start-Sleep -Milliseconds 500
    }
}
