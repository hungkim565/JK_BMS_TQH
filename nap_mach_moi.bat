@echo off
rem Mach MOI / da xoa flash: ghi du bootloader + bang phan vung + chuong trinh.
set PORT=%1
if "%PORT%"=="" set /p PORT=Nhap cong COM cua mach (vd COM5): 
set ESPTOOL=
for /d %%D in ("%LOCALAPPDATA%\Arduino15\packages\esp32\tools\esptool_py\*") do if exist "%%D\esptool.exe" set "ESPTOOL=%%D\esptool.exe"
if "%ESPTOOL%"=="" for /d %%D in ("%USERPROFILE%\Documents\ArduinoData\packages\esp32\tools\esptool_py\*") do if exist "%%D\esptool.exe" set "ESPTOOL=%%D\esptool.exe"
if "%ESPTOOL%"=="" (echo Khong tim thay esptool.exe trong thu muc Arduino15 & pause & exit /b 1)
"%ESPTOOL%" --chip esp32 --port %PORT% --baud 921600 write_flash 0x1000 "%~dp0JKBMS_UI_WROOM.ino.bootloader.bin" 0x8000 "%~dp0JKBMS_UI_WROOM.ino.partitions.bin" 0xe000 "%~dp0boot_app0.bin" 0x10000 "%~dp0JKBMS_UI_WROOM.ino.bin"
pause
