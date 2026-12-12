@echo off
rem Lanzador Windows para aytodon Contactos (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0aytodon-contactos.ps1" %*
exit /b %ERRORLEVEL%
