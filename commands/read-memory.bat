@echo off
echo ===================================================
echo [Antigravity Memory] - READ MEMORY TRIGGER
echo ===================================================
echo.
echo Dang yeu cau Meta-Agent nap lai bo nho tu SESSION_STATE.md...
echo.
REM Kich hoat trigger doc memory toi Meta-Agent
gemini-cli agent invoke manage-memory --read
echo Hoan tat! Meta-Agent da duoc yeu cau khoi phuc ngu canh.
echo.
timeout /t 3 >nul
