# Spring Boot Booking Management System - Build and Run Script
# This PowerShell script will build and run the application

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Booking Management System" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Set project directory
$projectDir = "c:\Users\SIRI\Downloads\projects\New folder (2)"
Set-Location $projectDir

# Check Java
Write-Host "[1/3] Checking Java installation..." -ForegroundColor Yellow
java -version 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Java is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Java JDK 17 or higher" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Build with Maven
Write-Host ""
Write-Host "[2/3] Building project with Maven..." -ForegroundColor Yellow
Write-Host "Please wait, this may take a few minutes..." -ForegroundColor Gray
mvn clean install -DskipTests

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Maven build failed" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Start application
Write-Host ""
Write-Host "[3/3] Starting Spring Boot application..." -ForegroundColor Yellow
Write-Host "Application will run on: http://localhost:8080" -ForegroundColor Green
Write-Host "Press Ctrl+C to stop the application" -ForegroundColor Yellow
Write-Host ""

mvn spring-boot:run
