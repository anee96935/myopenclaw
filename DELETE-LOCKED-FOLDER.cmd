@echo off
echo Attempting to delete locked folder...
echo.
timeout /t 2 /nobreak >nul
rd /s /q "C:\Users\ANIL\.openclaw\workspace\shared\projects\015-user-profile-page" 2>nul
if exist "C:\Users\ANIL\.openclaw\workspace\shared\projects\015-user-profile-page" (
    echo Folder is locked. Will delete on next restart.
    echo Creating cleanup task...
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\RunOnce" /v DeleteOldProject /t REG_SZ /d "cmd /c rd /s /q \"C:\Users\ANIL\.openclaw\workspace\shared\projects\015-user-profile-page\"" /f >nul
    echo [OK] Folder will be deleted on next system restart.
) else (
    echo [OK] Folder deleted successfully!
)
echo.
pause
