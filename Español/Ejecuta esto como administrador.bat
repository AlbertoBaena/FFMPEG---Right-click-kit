@echo off
chcp 65001 >nul
setlocal

:: Instalar el gestor de paquetes Chocolatey
echo Instalando el gestor de paquetes Chocolatey...
echo (Chocolatey instalará FFMPEG)
echo:
where choco >nul 2>nul
if errorlevel 1 (
    echo Chocolatey no está instalado. Procediendo a instalar...
    @"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -InputFormat None -ExecutionPolicy Bypass -Command "[System.Net.ServicePointManager]::SecurityProtocol = 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))"
    if errorlevel 1 (
        echo Error al instalar Chocolatey.
        exit /b 1
    )
) else (
    echo Chocolatey ya está instalado.
)

:: Actualizar el PATH para esta sesión (útil si se acaba de instalar)
SET "PATH=%PATH%;%ALLUSERSPROFILE%\chocolatey\bin"

:: Instalar FFMPEG
echo Instalando FFMPEG...
echo:
choco install -y ffmpeg
echo FFMPEG instalado.

:: Añadir entradas del registro
set "BASEDIR=%~dp0"
echo Añadiendo entradas al registro...
echo:
for %%f in ("%BASEDIR%REGs\*.reg") do (
    REG IMPORT "%%f"
    if errorlevel 1 (
        echo Error al importar %%f
    ) else (
        echo %%f importado correctamente.
    )
)

:: Explicación
echo:

echo ╔══════════════════════════════════════════╗
echo ║       FFMPEG INSTALADO CON ÉXITO         ║
echo ╚══════════════════════════════════════════╝

echo Ahora podrás hacer click derecho en archivos WAV y OGG y convertirlos a MP3.
echo También podrás convertir de MP3 a WAV y de OGG a WAV.
echo:
echo Nota: si quieres usar FFMPEG manualmente, puedes hacerlo por terminal:
echo "ffmpeg -i archivo_a_convertir.wav archivo_convertido.mp3"
echo:

pause