@echo off
setlocal
cd /d "%~dp0.."
set "LOG=%~dp0resultado_instalacao.txt"
rem Pasta do VODKA e pasta de backup: ajuste se as suas forem outras.
set "VODKA=%USERPROFILE%\Downloads\GTA VI\Vodka"
set "BKP=%USERPROFILE%\Downloads\GTA VI\Backup"
echo GD MENU - compilando e instalando... > "%LOG%"
tasklist /FI "IMAGENAME eq vodka.exe" 2>nul | find /I "vodka.exe" >nul && (
  echo ERRO_JOGO_ABERTO >> "%LOG%"
  echo O jogo esta aberto. Feche o jogo e rode de novo.
  goto fim
)
echo Compilando o GD MENU (pode levar alguns minutos)...
if exist "build\Kerosene.asi" del /q "build\Kerosene.asi"
echo.| call "build.bat" >> "%LOG%" 2>&1
if not exist "build\Kerosene.asi" (
  echo ERRO_COMPILACAO >> "%LOG%"
  echo ERRO: a compilacao falhou. Veja resultado_instalacao.txt
  goto fim
)
echo COMPILOU_OK >> "%LOG%"
if not exist "%VODKA%\vodka.exe" (
  echo ERRO_VODKA_NAO_ACHADO >> "%LOG%"
  goto fim
)
echo Instalando no VODKA...
if exist "%VODKA%\mods\Kerosene.asi" (
  if not exist "%BKP%" mkdir "%BKP%"
  move /y "%VODKA%\mods\Kerosene.asi" "%BKP%\Kerosene.asi.antigo" >> "%LOG%" 2>&1
)
if exist "%VODKA%\mods\Kerosene\" if not exist "%VODKA%\mods\GD MENU\" move "%VODKA%\mods\Kerosene" "%VODKA%\mods\GD MENU" >> "%LOG%" 2>&1
if exist "%VODKA%\mods\GD MENU\carros\" robocopy "%VODKA%\mods\GD MENU\carros" "%BKP%\Fotos-carros" /E /R:1 /W:1 /NP >> "%LOG%" 2>&1
tar -xf "%~dp0gd_instalar.zip" -C "%VODKA%" >> "%LOG%" 2>&1
copy /y "build\Kerosene.asi" "%VODKA%\mods\GDMenu.asi" >> "%LOG%" 2>&1
if exist "%VODKA%\mods\GDMenu.asi" if exist "%VODKA%\mods\GD MENU\vehicles.txt" if not exist "%VODKA%\mods\Kerosene.asi" (
  echo INSTALOU_OK >> "%LOG%"
  echo.
  echo GD MENU INSTALADO! Pode abrir o jogo.
  goto fim
)
echo ERRO_INSTALACAO >> "%LOG%"
echo ERRO ao copiar os arquivos para o VODKA.
:fim
echo FIM >> "%LOG%"
pause
