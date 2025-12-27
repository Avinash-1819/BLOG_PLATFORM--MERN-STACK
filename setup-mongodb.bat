@echo off
echo ========================================
echo   MONGODB SETUP FOR BLOG PLATFORM
echo ========================================
echo.

echo Step 1: Download MongoDB Community Server
echo Please download from: https://www.mongodb.com/try/download/community
echo Choose: Windows x64, MSI package
echo.
pause

echo Step 2: Install MongoDB
echo - Run the downloaded MSI file
echo - Choose "Complete" installation
echo - Install as Windows Service (recommended)
echo - Install MongoDB Compass (GUI tool)
echo.
pause

echo Step 3: Start MongoDB Service
echo Attempting to start MongoDB service...
net start MongoDB
if %errorlevel% neq 0 (
    echo.
    echo MongoDB service not found or failed to start.
    echo Please ensure MongoDB is installed properly.
    echo.
    echo Alternative: Start MongoDB manually
    echo Run this command in a new terminal:
    echo mongod --dbpath "C:\data\db"
    echo.
    pause
)

echo.
echo Step 4: Verify MongoDB Connection
echo Testing MongoDB connection...
mongo --eval "db.runCommand({connectionStatus : 1})"
if %errorlevel% neq 0 (
    echo.
    echo MongoDB connection test failed.
    echo Please check if MongoDB is running.
    echo.
    pause
)

echo.
echo ========================================
echo   MONGODB SETUP COMPLETE!
echo ========================================
echo.
echo MongoDB is now ready for your blog platform.
echo.
echo Next steps:
echo 1. Run: npm run dev (in backend folder)
echo 2. Run: npm start (in frontend folder)
echo.
echo Your credentials:
echo Email: avinash@blog.com
echo Password: avi@123
echo.
pause