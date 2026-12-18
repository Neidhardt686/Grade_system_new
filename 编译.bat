@echo off
chcp 65001 >nul
title Build Grade System
cd /d "%~dp0"

echo.
echo   ==========================================
echo     Building Student Grade System
echo     Requires: MinGW-w64 gcc
echo   ==========================================
echo.

set "GCC=gcc"
where gcc >nul 2>nul
if errorlevel 1 (
    rem PATH 里没有 gcc，尝试常见安装路径，并把其 bin 目录加入 PATH
    if exist "C:\msys64\mingw64\bin\gcc.exe" (
        set "GCC=C:\msys64\mingw64\bin\gcc.exe"
        set "PATH=C:\msys64\mingw64\bin;%PATH%"
    ) else if exist "C:\msys64\ucrt64\bin\gcc.exe" (
        set "GCC=C:\msys64\ucrt64\bin\gcc.exe"
        set "PATH=C:\msys64\ucrt64\bin;%PATH%"
    ) else (
        echo   [ERROR] gcc not found. Install MinGW-w64, or put its bin folder in PATH.
        pause
        exit /b 1
    )
)

"%GCC%" -std=c11 -O2 -Wall -Wextra ^
    -Isrc -Isrc/util -Isrc/data -Isrc/domain -Isrc/web -Isrc/import ^
    -o GradeSystem.exe ^
    src\main.c ^
    src\util\appdir.c src\util\cfg.c src\util\pwhash.c src\util\rng.c ^
    src\util\sha256.c src\util\strbuf.c src\util\timestamp.c src\util\xstr.c ^
    src\data\db.c src\data\sqlite_api.c ^
    src\domain\gpa.c src\domain\grade_store.c ^
    src\import\grade_sheet.c src\import\inflate.c src\import\sheet.c ^
    src\import\sheet_csv.c src\import\sheet_xlsx.c src\import\zip.c ^
    src\import\xlsx_write.c ^
    src\web\http.c src\web\router.c src\web\session.c ^
    src\web\ui_css.c src\web\views_auth.c src\web\views_common.c ^
    src\web\views_import.c src\web\views_student.c src\web\views_teacher.c ^
    src\web\views_admin.c ^
    -lws2_32 -ladvapi32 -lshell32

if errorlevel 1 (
    echo.
    echo   [FAILED] Compilation errors, see messages above.
    pause
    exit /b 1
)

echo.
echo   [OK] GradeSystem.exe generated.
echo.
pause
