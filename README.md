# 💜 STRAFE SHUU

<p align="center">
  <img src="lateibanner.png" alt="STRAFE SHUU Banner" width="600"/>
  <br>
  <b>Strafe & Movement Optimization Tool & Multi-Tool</b>
</p>

---

## ・What is it?

**STRAFE SHUU** is a specialized gaming utility and movement optimization multi-tool designed to reduce input latency, configure keyboard response filters, simulate network conditions, and launch key mapping overlays from a unified, modern command-line interface.

The application is styled with a custom purple & white theme, featuring layered window transparency, dynamic status checking, and automated administrator self-elevation.

---

## ・Key Features

### 1. Interactive Console Menu
* **Fluid Keyboard Controls:** Navigate through options using the Arrow keys (Up/Down) + Enter, or directly launch tools by typing the corresponding number (1-7).
* **Real-time Status Monitoring:** Automatically checks the state of required executables and indicates their status (`[Ready]`, `[Active]`, or `[Missing]`) dynamically.
* **Modern Stylings:** Fully customized console theme utilizing a deep purple and white color scheme, complete with layered transparency support on Windows Console Host.

### 2. Movement & Input Latency Optimizations
* **Lowered Input Buffering:** Sets the keyboard and mouse class parameters (`KeyboardDataQueueSize` and `MouseDataQueueSize`) from the default `100` down to `20` to decrease processing delays.
* **Disabled HPET:** Disables High Precision Event Timer via BCDEdit (`useplatformclock no`) to eliminate micro-stutters and input lag.
* **Disabled Dynamic Tick:** Reduces DPC latency jitter (`disabledynamictick yes`) for a more consistent mouse polling rate.
* **System Priority Tweaks:** Optimizes Windows multimedia profiles, dedicating 100% responsiveness to gaming workloads and configuring the GPU/Scheduling priority to High.

### 3. Integrated Utility Suite
* **Filter Keys Configurator:** For adjusting keyboard repeat rate and delay parameters.
* **Clumsy Packet Simulator:** For network delay and packet drops customization.
* **Keys2X Setup:** For setting up double movement inputs.
* **Macro Gamer:** For recording and executing custom key combinations.

---

## ・Usage & Requirements

### Technical Requirements
* **Platform:** Windows (Windows 10/11 recommended).
* **Privileges:** Administrator Rights (automatically requested at launch).

### Execution
Simply run the main launcher file:
```cmd
LATEİ STRAFE TOOL.bat
```

---

## ・File Structure

* `LATEİ STRAFE TOOL.bat`: The entry-point batch script that requests admin rights and starts the console session.
* `files/menu.ps1`: The main interactive controller script handling logic, UI rendering, and optimization procedures.
* `files/BANNER.txt`: The ASCII banner source file displayed at the top of the interface.
* `files/FilterKeysSetter.exe`: Custom filter keys configuration utility.
* `files/clumsy.exe`: WinDivert-based network simulation utility.
* `files/Keys2XInputSetup_x64.exe`: Controller emulation and double-movement helper.
* `files/MacroGamer_v275_Setup.msi`: Macro creator setup installer.

---

## ・Disclaimer

This tool is developed strictly for **educational, testing, and latency optimization purposes**. Usage of third-party overlay systems or input filters in multiplayer servers must comply with their respective terms of service. The developer accepts no liability for misuse.

---
<p align="center">developed by <b>latei</b></p>
