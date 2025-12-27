@echo off
echo ========================================
echo   BLOG PLATFORM ENHANCED SETUP
echo ========================================
echo.
echo Setting up your blog platform with rich content...
echo.

cd /d "%~dp0backend"

echo Installing backend dependencies...
call npm install

echo.
echo Seeding database with enhanced blog content...
node enhanced-seed.js

echo.
echo ========================================
echo   SETUP COMPLETE!
echo ========================================
echo.
echo Your blog platform is ready with:
echo - 5 sample users (including admin)
echo - 7 comprehensive blog posts
echo - Full MongoDB integration
echo - User registration and login functionality
echo.
echo To start the platform:
echo 1. Run: npm run dev (in backend folder)
echo 2. Run: npm start (in frontend folder)
echo.
echo Access at: http://localhost:3000
echo API at: http://localhost:5000
echo.
pause