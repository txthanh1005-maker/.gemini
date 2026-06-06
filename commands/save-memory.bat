@echo off
echo ===================================================
echo [Antigravity Memory] - SAVE MEMORY TRIGGER
echo ===================================================
echo.
echo Dang gui yeu cau nen va luu bo nho cho Meta-Agent...
echo.
REM Kich hoat trigger toi Meta-Agent
gemini-cli agent invoke manage-memory
echo Hoan tat! Meta-Agent se doc tin hieu nay va cap nhat SESSION_STATE.md
echo.
timeout /t 3 >nul
