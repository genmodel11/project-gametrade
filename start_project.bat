@echo off
cd /d "%~dp0"
set "PATH=C:\Program Files\nodejs;C:\xampp\php;C:\xampp\mysql\bin;%PATH%"
(
echo === start mysql ===
tasklist /FI "IMAGENAME eq mysqld.exe" | find /I "mysqld.exe" >nul || start "MySQL" /min "C:\xampp\mysql\bin\mysqld.exe" --defaults-file=C:\xampp\mysql\bin\my.ini --standalone
timeout /t 8 /nobreak >nul
echo === import db ===
"C:\xampp\mysql\bin\mysql.exe" -u root < database\db_gametrade.sql && echo IMPORT_OK
echo === npm install ===
call npm install && echo NPM_OK
echo === done ===
) > start_log.txt 2>&1
start "GameTrade PHP API" cmd /k "C:\xampp\php\php.exe -S localhost:8008"
start "GameTrade Vue" cmd /k "npm run dev"
timeout /t 6 /nobreak >nul
start "" http://localhost:5183
