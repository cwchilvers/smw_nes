@echo off
nesasm SMW_NES.asm
if %errorlevel% == 0 (
    echo Build successful.
) else (
    echo Build failed.
)
pause