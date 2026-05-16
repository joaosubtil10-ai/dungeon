@echo off
setlocal

set "ROOT=%~dp0"
set "FLASH=%USERPROFILE%\Downloads\flashplayer_32_sa.exe"
set "GAME_URL=http://localhost:8000/p/cbp/DungeonBlitz.swf?fv=cbq^&gv=cbp"

if not exist "%FLASH%" (
    echo Flash Player nao encontrado:
    echo %FLASH%
    pause
    exit /b 1
)

if not exist "%ROOT%package.json" (
    echo package.json nao encontrado:
    echo %ROOT%
    pause
    exit /b 1
)

echo Abrindo servidor Dungeon Blitz...
start "Dungeon Blitz Server" /D "%ROOT%" cmd /k npm run dev

echo Aguardando servidor iniciar...
timeout /t 6 /nobreak >nul

echo Abrindo Flash Player com o jogo:
echo %GAME_URL%

powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%FLASH%' -ArgumentList 'http://localhost:8000/p/cbp/DungeonBlitz.swf?fv=cbq&gv=cbp'"

exit /b 0