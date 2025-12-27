@echo off
echo ========================================
echo    MERN Blog Platform - Auto Start
echo ========================================
echo.

echo [1/2] Starting Backend Server...
cd backend
start "Backend Server" cmd /k "node server-final.js"

echo Waiting 5 seconds for backend to initialize...
timeout /t 5 /nobreak > nul

echo [2/2] Starting Frontend Server...
cd ../frontend
start "Frontend Server" cmd /k "npm start"

echo.
echo ========================================
echo   Blog Platform Started Successfully!
echo ========================================
echo.
echo Backend:  http://localhost:5000
echo Frontend: http://localhost:3000
echo.
echo Login Credentials:
echo Email: admin@blog.com
echo Password: admin123
echo.
echo Press any key to exit...
pause > nul