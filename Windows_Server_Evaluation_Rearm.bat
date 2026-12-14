@echo off
setlocal

:: =====================================================
:: HOSTSTACK - Windows Server Evaluation Rearm Helper
:: Brand: HOSTSTACK
::
:: Uses Microsoft's built-in Software Licensing rearm command.
:: Run only when permitted by Microsoft's evaluation licensing terms.
:: This script does not activate Windows permanently or bypass licensing.
:: =====================================================

net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo.
    echo [HOSTSTACK] ERROR: Administrator privileges are required.
    echo Right-click this file and select "Run as administrator".
    echo.
    pause
    exit /b 1
)

cls
echo ====================================================
echo                  HOSTSTACK
echo       Windows Server Evaluation Rearm Helper
echo ====================================================
echo.
echo This tool runs Microsoft's built-in Software Licensing
 echo rearm command, subject to your evaluation license terms.
echo.
echo It does NOT provide permanent activation or bypass licensing.
echo Rearm availability and the extension period depend on Windows.
echo.
choice /M "[HOSTSTACK] Do you want to attempt the evaluation rearm"
if errorlevel 2 exit /b 0

echo.
echo [HOSTSTACK] Running Microsoft's rearm command...
cscript //nologo "%windir%\system32\slmgr.vbs" /rearm
set "REARM_RESULT=%errorlevel%"
echo.
if not "%REARM_RESULT%"=="0" (
    echo [HOSTSTACK] The command returned exit code %REARM_RESULT%.
    echo Check the Windows Script Host message and your license status.
    echo.
    pause
    exit /b %REARM_RESULT%
)

echo [HOSTSTACK] Rearm command submitted.
echo If Windows reports success, restart the server to apply the change:
echo     shutdown /r /t 0
echo.
echo Verify the license status after restarting with:
echo     cscript //nologo "%windir%\system32\slmgr.vbs" /dlv
echo.
echo Do not run repeatedly. Follow Microsoft's evaluation licensing terms.
echo.
echo                  HOSTSTACK
 echo ====================================================
pause
endlocal
