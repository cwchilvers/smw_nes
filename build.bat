@echo off
ca65 -o SMW_NES.o SMW_NES.s
if %errorlevel% neq 0 goto fail
ca65 -o header.o header.s
if %errorlevel% neq 0 goto fail
ca65 -o chr_data.o chr_data.s
if %errorlevel% neq 0 goto fail
ld65 -C mmc3.cfg -o SMW_NES.nes SMW_NES.o header.o chr_data.o
if %errorlevel% neq 0 goto fail
echo Build successful.
goto end
:fail
echo Build failed.
:end
pause
