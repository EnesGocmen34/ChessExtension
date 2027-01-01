@echo off
chcp 65001 >nul
set "HOST_NAME=com.engochess.sf19"
set "INSTALL_DIR=%LOCALAPPDATA%\EngoChessSF19"

reg delete "HKCU\Software\Google\Chrome\NativeMessagingHosts\%HOST_NAME%" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Edge\NativeMessagingHosts\%HOST_NAME%" /f >nul 2>&1
reg delete "HKCU\Software\BraveSoftware\Brave-Browser\NativeMessagingHosts\%HOST_NAME%" /f >nul 2>&1

if exist "%INSTALL_DIR%" rmdir /S /Q "%INSTALL_DIR%"

echo Native Stockfish 19 koprusu ve kalici dosyalari temizlendi.
pause
