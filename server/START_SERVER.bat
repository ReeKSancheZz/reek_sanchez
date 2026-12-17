@echo off
setlocal
cd /d "%~dp0"
if not exist "ds2-server.exe" (
  echo ERROR: ds2-server.exe is missing.
  pause
  exit /b 1
)
if not exist "config.ini" (
  echo ERROR: config.ini is missing.
  echo Copy config.example.ini to config.ini and edit advertised_blaze_host.
  pause
  exit /b 1
)
if not exist "certs\server.crt" (
  echo ERROR: certs\server.crt is missing.
  echo A server certificate and private key are required before the server can start.
  echo See README.txt for the certificate step.
  pause
  exit /b 1
)
if not exist "certs\server.key" (
  echo ERROR: certs\server.key is missing.
  pause
  exit /b 1
)
ds2-server.exe --config config.ini
pause
