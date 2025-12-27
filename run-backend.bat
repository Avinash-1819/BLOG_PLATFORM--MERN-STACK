@echo off
echo ========================================
echo    MERN Blog Platform - Backend Fix
echo ========================================
echo.

echo [1/2] Starting MongoDB...
net start MongoDB
if %errorlevel% neq 0 (
    echo MongoDB service failed to start. Please ensure MongoDB is installed.
    echo Trying to start manually...
    start "MongoDB" "C:\Program Files\MongoDB\Server\7.0\bin\mongod.exe"
    timeout /t 3 /nobreak > nul
)

echo.
echo [2/2] Starting backend server...
cd backend
npm run dev

echo.
echo ========================================
echo   Backend is running on port 5000
echo ========================================
echo.
echo Test URLs:
echo Health: http://localhost:5000/api/health
echo.
echo Admin Login:
echo Email: admin@blogplatform.com
echo Password: Admin@123
echo.
pause