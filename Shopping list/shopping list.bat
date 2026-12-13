@echo off
setlocal EnableDelayedExpansion
title Shopping List

set "count=0"

:menu
cls
echo ==========================
echo       SHOPPING LIST
echo ==========================
echo.
echo 1. Add item
echo 2. View shopping list
echo 3. Show total
echo 4. Exit
echo.
set "choice="
set /p "choice=Choose: "

if "%choice%"=="1" goto add
if "%choice%"=="2" goto view
if "%choice%"=="3" goto total
if "%choice%"=="4" exit
goto menu

:add
cls
set "item="
set "price="
set /p "item=Enter item name: "
set /p "price=Enter price (cents, e.g. 250 for $2.50): "

if not defined item goto menu
if not defined price set "price=0"

for /f "tokens=* delims=0" %%a in ("!price!") do set "price=%%a"
if not defined price set "price=0"

set /a count+=1
set "item!count!=!item!"
set /a "price!count!=price"

goto menu

:view
cls
echo YOUR SHOPPING LIST
echo.

if !count! equ 0 (
    echo Your shopping list is empty.
) else (
    for /l %%i in (1,1,!count!) do (
        if defined item%%i (
            set /a dollars=!price%%i! / 100
            set /a cents=!price%%i! %% 100
            set "centsStr=!cents!"
            if !cents! lss 10 set "centsStr=0!cents!"
            echo !item%%i! - $!dollars!.!centsStr!
        )
    )
)
echo.
pause
goto menu

:total
cls
set /a sum=0

if !count! gtr 0 (
    for /l %%i in (1,1,!count!) do (
        if defined item%%i (
            set /a sum+=!price%%i!
        )
    )
)

set /a dollars=sum / 100
set /a cents=sum %% 100
set "centsStr=!cents!"
if !cents! lss 10 set "centsStr=0!cents!"

echo ==========================
echo       SHOPPING TOTAL
echo ==========================
echo.
echo TOTAL: $!dollars!.!centsStr!
echo.
pause
goto menu