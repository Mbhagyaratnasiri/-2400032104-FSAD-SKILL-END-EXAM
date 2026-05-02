@echo off
REM Spring Boot Booking Management System - Build and Run Script
REM This script will build and run the application

echo.
echo ========================================
echo Booking Management System
echo ========================================
echo.

REM Change to project directory
cd /d "c:\Users\SIRI\Downloads\projects\New folder (2)"

echo [1/3] Checking Java installation...
java -version
if errorlevel 1 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install Java JDK 17 or higher
    pause
    exit /b 1
)

echo.
echo [2/3] Building project with Maven...
echo Please wait, this may take a few minutes...
call mvn clean install -DskipTests

if errorlevel 1 (
    echo ERROR: Maven build failed
    echo Please check the error messages above
    pause
    exit /b 1
)

echo.
echo [3/3] Starting Spring Boot application...
echo Application will run on: http://localhost:8080
echo Press Ctrl+C to stop the application
echo.
call mvn spring-boot:run

pause
