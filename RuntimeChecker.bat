@echo off
echo ========================================
echo Runtime Environment Verification
echo ========================================
echo.
echo This script will check for required runtimes.
echo.
pause
cls

echo ========================================
echo Step 1: Checking .NET Framework
echo ========================================
echo.
echo Checking if .NET Framework 4.8+ is installed...
echo (Required for WinForms applications)
echo.

reg query "HKLM\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full" /v Release >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo Result: FOUND
    echo.
    for /f "skip=2 tokens=3" %%a in ('reg query "HKLM\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full" /v Release ^| findstr Release') do (
        set /a "ver=%%a"
        if !ver! GEQ 528040 (
            echo Status: .NET Framework 4.8 or later is installed.
        ) else if !ver! GEQ 461808 (
            echo Status: .NET Framework 4.7.2 is installed.
        ) else (
            echo Status: An older .NET Framework version is installed.
        )
        echo Release registry key: %%a
    )
) else (
    echo Result: NOT FOUND
    echo Status: .NET Framework 4.8+ is NOT installed.
)
echo.
echo Note: .NET Framework comes built-in with Windows 10/11.
echo.
pause
cls

echo ========================================
echo Step 2: Checking .NET Desktop Runtime
echo ========================================
echo.
echo Checking if .NET 8/9 Desktop Runtime is installed...
echo (Required for modern .NET WinForms applications)
echo.

dotnet --list-runtimes 2>nul | findstr /C:"Microsoft.WindowsDesktop.App" >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo Result: FOUND
    echo.
    echo Installed Windows Desktop Runtimes:
    dotnet --list-runtimes 2>nul | findstr /C:"Microsoft.WindowsDesktop.App"
    echo.
    echo WinForms support is available.
) else (
    echo Result: NOT FOUND
    echo Status: .NET Desktop Runtime is NOT installed.
    echo.
    echo Download from: https://dotnet.microsoft.com/en-us/download/dotnet/9.0
)
echo.
pause
cls

echo ========================================
echo Step 3: Checking Java Runtime Environment
echo ========================================
echo.
echo Checking if Java JRE is installed...
echo.

java -version 2>&1 >nul
if %ERRORLEVEL% EQU 0 (
    echo Result: FOUND
    echo.
    java -version 2>&1
    echo.
    echo Java Runtime Environment is ready for use.
) else (
    echo Result: NOT FOUND
    echo Status: Java Runtime is NOT installed.
    echo.
    echo Download from: https://www.java.com/en/download/
)
echo.
pause
cls

echo ========================================
echo ALL CHECKS COMPLETE
echo ========================================
echo.
echo Summary:
echo.

set "missing=0"
reg query "HKLM\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full" /v Release >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [MISSING] .NET Framework 4.8+
    set /a "missing+=1"
) else (
    echo [  OK  ] .NET Framework 4.8+
)

dotnet --list-runtimes 2>nul | findstr /C:"Microsoft.WindowsDesktop.App" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [MISSING] .NET Desktop Runtime
    set /a "missing+=1"
) else (
    echo [  OK  ] .NET Desktop Runtime
)

java -version 2>&1 >nul
if %ERRORLEVEL% NEQ 0 (
    echo [MISSING] Java Runtime Environment
    set /a "missing+=1"
) else (
    echo [  OK  ] Java Runtime Environment
)

echo.
if %missing% GEQ 1 (
    echo Some components are missing. See steps above for download links.
) else (
    echo All required runtimes are installed. You're good to go!
)
echo.
echo Press any key to exit...
pause >nul