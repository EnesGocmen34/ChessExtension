@echo off
setlocal EnableDelayedExpansion
chcp 65001 >nul
cd /d "%~dp0"

set "HOST_NAME=com.engochess.sf19"
set "EXT_ID=gkoiaedjmbjjajbgemkjhpgjjjadkdjc"
set "INSTALL_DIR=%LOCALAPPDATA%\EngoChessSF19"
set "MANIFEST_PATH=%INSTALL_DIR%\%HOST_NAME%.json"
set "HOST_BIN=%INSTALL_DIR%\sf19_native_host.exe"

echo ==============================================================
echo  Turkce Satranc Kocu - Native Stockfish 19 (.exe) Kurulumu
echo ==============================================================
echo.

if not exist "%~dp0native_host\sf19_native_host.exe" (
    echo [HATA] native_host\sf19_native_host.exe bulunamadi!
    echo Lutfen ZIP dosyasini once tamamen bir klasore cikarin ve tekrar calistirin.
    pause
    exit /b 1
)

if not exist "%~dp0engines\stockfish.exe" (
    echo [HATA] engines\stockfish.exe bulunamadi!
    echo Lutfen ZIP dosyasini once tamamen bir klasore cikarin ve tekrar calistirin.
    pause
    exit /b 1
)

echo [1/3] Dosyalar kalici klasore kopyalaniyor: %INSTALL_DIR%
if not exist "%INSTALL_DIR%\engines" mkdir "%INSTALL_DIR%\engines"
copy /Y "%~dp0native_host\sf19_native_host.exe" "%HOST_BIN%" >nul
copy /Y "%~dp0engines\stockfish.exe" "%INSTALL_DIR%\engines\stockfish.exe" >nul

echo [2/3] Native Messaging manifesti olusturuluyor...
set "HOST_BIN_JSON=%HOST_BIN:\=\\%"
(
echo {
echo   "name": "%HOST_NAME%",
echo   "description": "Turkce Satranc Kocu - Native Stockfish 19 (.exe) Koprusu",
echo   "path": "%HOST_BIN_JSON%",
echo   "type": "stdio",
echo   "allowed_origins": [
echo     "chrome-extension://%EXT_ID%/"
echo   ]
echo }
) > "%MANIFEST_PATH%"

echo [3/3] Chrome, Edge ve Brave kayitlari ekleniyor...
reg add "HKCU\Software\Google\Chrome\NativeMessagingHosts\%HOST_NAME%" /ve /t REG_SZ /d "%MANIFEST_PATH%" /f >nul
reg add "HKCU\Software\Microsoft\Edge\NativeMessagingHosts\%HOST_NAME%" /ve /t REG_SZ /d "%MANIFEST_PATH%" /f >nul
reg add "HKCU\Software\BraveSoftware\Brave-Browser\NativeMessagingHosts\%HOST_NAME%" /ve /t REG_SZ /d "%MANIFEST_PATH%" /f >nul

echo.
echo ==============================================================
echo  KURULUM TAMAMLANDI!
echo ==============================================================
echo  Kurulum Klasoru : %INSTALL_DIR%
echo  Eklenti Kimligi : %EXT_ID% (Otomatik sabit)
echo.
echo  - Artik hicbir .bat veya terminal penceresi acmaniza gerek yok!
echo  - Indirdiginiz ZIP klasorunu tasisaniz bile Native SF19 bozulmaz.
echo  - Chrome'da eklentiyi Yenile (Reload) yapip hemen kullanabilirsiniz.
echo ==============================================================
pause
