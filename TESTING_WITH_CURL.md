# Testing Commands - Using curl (Terminal/Command Prompt)

This document provides curl commands for testing the Booking Management API.

## Prerequisites

- Application running on `http://localhost:8080`
- curl installed (included with Windows 10+)
- Git Bash, PowerShell, or Command Prompt

## API Endpoints Summary

| Operation | Method | Endpoint | Status |
|-----------|--------|----------|--------|
| Add Booking | POST | /api/bookings/add | 201 |
| Get All Bookings | GET | /api/bookings/all | 200 |
| Get by ID | GET | /api/bookings/{id} | 200 |
| Update | PUT | /api/bookings/update | 200 |
| Delete | DELETE | /api/bookings/{id} | 200 |

---

## 1. ADD BOOKING (POST)

### PowerShell Command

```powershell
$body = @{
    bookingId = 1
    name = "John Doe"
    date = "2026-05-15"
    status = "Confirmed"
    email = "john@example.com"
    phoneNumber = "9876543210"
    location = "New York"
} | ConvertTo-Json

Invoke-WebRequest -Uri "http://localhost:8080/api/bookings/add" `
  -Method POST `
  -ContentType "application/json" `
  -Body $body
```

### CMD/Git Bash Command

```bash
curl -X POST http://localhost:8080/api/bookings/add ^
  -H "Content-Type: application/json" ^
  -d "{\"bookingId\":1,\"name\":\"John Doe\",\"date\":\"2026-05-15\",\"status\":\"Confirmed\",\"email\":\"john@example.com\",\"phoneNumber\":\"9876543210\",\"location\":\"New York\"}"
```

### Expected Response (201 Created)

```json
{
  "bookingId": 1,
  "name": "John Doe",
  "date": "2026-05-15",
  "status": "Confirmed",
  "email": "john@example.com",
  "phoneNumber": "9876543210",
  "location": "New York"
}
```

---

## 2. GET ALL BOOKINGS (GET)

### PowerShell Command

```powershell
Invoke-WebRequest -Uri "http://localhost:8080/api/bookings/all" -Method GET
```

### CMD/Git Bash Command

```bash
curl -X GET http://localhost:8080/api/bookings/all
```

### Expected Response (200 OK)

```json
[
  {
    "bookingId": 1,
    "name": "John Doe",
    "date": "2026-05-15",
    "status": "Confirmed",
    "email": "john@example.com",
    "phoneNumber": "9876543210",
    "location": "New York"
  }
]
```

---

## 3. GET BOOKING BY ID (GET)

### PowerShell Command

```powershell
Invoke-WebRequest -Uri "http://localhost:8080/api/bookings/1" -Method GET
```

### CMD/Git Bash Command

```bash
curl -X GET http://localhost:8080/api/bookings/1
```

### Expected Response (200 OK)

```json
{
  "bookingId": 1,
  "name": "John Doe",
  "date": "2026-05-15",
  "status": "Confirmed",
  "email": "john@example.com",
  "phoneNumber": "9876543210",
  "location": "New York"
}
```

---

## 4. UPDATE BOOKING (PUT)

### PowerShell Command

```powershell
$body = @{
    bookingId = 1
    name = "Jane Doe"
    date = "2026-05-20"
    status = "Pending"
    email = "jane@example.com"
    phoneNumber = "9876543211"
    location = "Los Angeles"
} | ConvertTo-Json

Invoke-WebRequest -Uri "http://localhost:8080/api/bookings/update" `
  -Method PUT `
  -ContentType "application/json" `
  -Body $body
```

### CMD/Git Bash Command

```bash
curl -X PUT http://localhost:8080/api/bookings/update ^
  -H "Content-Type: application/json" ^
  -d "{\"bookingId\":1,\"name\":\"Jane Doe\",\"date\":\"2026-05-20\",\"status\":\"Pending\",\"email\":\"jane@example.com\",\"phoneNumber\":\"9876543211\",\"location\":\"Los Angeles\"}"
```

### Expected Response (200 OK)

```json
{
  "bookingId": 1,
  "name": "Jane Doe",
  "date": "2026-05-20",
  "status": "Pending",
  "email": "jane@example.com",
  "phoneNumber": "9876543211",
  "location": "Los Angeles"
}
```

---

## 5. DELETE BOOKING (DELETE)

### PowerShell Command

```powershell
Invoke-WebRequest -Uri "http://localhost:8080/api/bookings/1" -Method DELETE
```

### CMD/Git Bash Command

```bash
curl -X DELETE http://localhost:8080/api/bookings/1
```

### Expected Response (200 OK)

```json
"Booking deleted successfully with ID: 1"
```

---

## Test Scenarios

### Scenario 1: Complete CRUD Operations

#### Step 1: Create Multiple Bookings

```bash
# Create Booking 1
curl -X POST http://localhost:8080/api/bookings/add ^
  -H "Content-Type: application/json" ^
  -d "{\"bookingId\":1,\"name\":\"Alice\",\"date\":\"2026-05-10\",\"status\":\"Confirmed\",\"email\":\"alice@test.com\",\"phoneNumber\":\"1111111111\",\"location\":\"NYC\"}"

# Create Booking 2
curl -X POST http://localhost:8080/api/bookings/add ^
  -H "Content-Type: application/json" ^
  -d "{\"bookingId\":2,\"name\":\"Bob\",\"date\":\"2026-05-12\",\"status\":\"Pending\",\"email\":\"bob@test.com\",\"phoneNumber\":\"2222222222\",\"location\":\"LA\"}"

# Create Booking 3
curl -X POST http://localhost:8080/api/bookings/add ^
  -H "Content-Type: application/json" ^
  -d "{\"bookingId\":3,\"name\":\"Charlie\",\"date\":\"2026-05-15\",\"status\":\"Confirmed\",\"email\":\"charlie@test.com\",\"phoneNumber\":\"3333333333\",\"location\":\"Boston\"}"
```

#### Step 2: Retrieve All Bookings

```bash
curl -X GET http://localhost:8080/api/bookings/all
```

#### Step 3: Retrieve Specific Booking

```bash
curl -X GET http://localhost:8080/api/bookings/2
```

#### Step 4: Update Booking

```bash
curl -X PUT http://localhost:8080/api/bookings/update ^
  -H "Content-Type: application/json" ^
  -d "{\"bookingId\":2,\"name\":\"Bob Updated\",\"date\":\"2026-05-13\",\"status\":\"Confirmed\",\"email\":\"bob.updated@test.com\",\"phoneNumber\":\"2222222229\",\"location\":\"Chicago\"}"
```

#### Step 5: Delete Booking

```bash
curl -X DELETE http://localhost:8080/api/bookings/3
```

#### Step 6: Verify Deletion

```bash
curl -X GET http://localhost:8080/api/bookings/all
```

---

### Scenario 2: Validation Testing

#### Test: Add Booking with Null ID (should fail)

```bash
curl -X POST http://localhost:8080/api/bookings/add ^
  -H "Content-Type: application/json" ^
  -d "{\"bookingId\":null,\"name\":\"Invalid\",\"date\":\"2026-05-15\",\"status\":\"Confirmed\",\"email\":\"invalid@test.com\",\"phoneNumber\":\"9999999999\",\"location\":\"Test\"}"
```

**Expected Error Response (400 Bad Request):**
```json
"Error: Booking ID must not be null"
```

---

#### Test: Get Non-existent Booking

```bash
curl -X GET http://localhost:8080/api/bookings/999
```

**Expected Error Response (404 Not Found):**
```json
"Booking not found with ID: 999"
```

---

#### Test: Delete Non-existent Booking

```bash
curl -X DELETE http://localhost:8080/api/bookings/999
```

**Expected Error Response (404 Not Found):**
```json
"Error: Booking with ID 999 does not exist"
```

---

## Pretty Print JSON Response

### Using PowerShell

```powershell
Invoke-WebRequest -Uri "http://localhost:8080/api/bookings/all" -Method GET | 
  ForEach-Object { $_.Content | ConvertFrom-Json } | 
  ConvertTo-Json -Depth 100
```

### Using curl with jq (Git Bash)

```bash
curl -s http://localhost:8080/api/bookings/all | jq '.'
```

---

## Save Response to File

### PowerShell

```powershell
Invoke-WebRequest -Uri "http://localhost:8080/api/bookings/all" -Method GET -OutFile response.json
```

### CMD

```bash
curl -X GET http://localhost:8080/api/bookings/all > response.json
```

---

## Test with Response Headers

### CMD

```bash
curl -i -X GET http://localhost:8080/api/bookings/all
```

Output includes:
```
HTTP/1.1 200 OK
Content-Type: application/json
Content-Length: 345
Date: ...
```

---

## Test with Verbose Output

### PowerShell

```powershell
$response = Invoke-WebRequest -Uri "http://localhost:8080/api/bookings/all" -Method GET -Verbose
$response.StatusCode
$response.StatusDescription
$response.Content
```

### CMD (with curl)

```bash
curl -v http://localhost:8080/api/bookings/all
```

---

## Batch Testing Script

### PowerShell Script (test_api.ps1)

```powershell
# Base URL
$baseUrl = "http://localhost:8080/api/bookings"

# Test 1: Add Booking
Write-Host "Test 1: Adding Booking..." -ForegroundColor Green
$body1 = @{
    bookingId = 1
    name = "Test User"
    date = "2026-05-15"
    status = "Confirmed"
    email = "test@example.com"
    phoneNumber = "1234567890"
    location = "Test City"
} | ConvertTo-Json

$response1 = Invoke-WebRequest -Uri "$baseUrl/add" -Method POST -ContentType "application/json" -Body $body1
Write-Host "Status: $($response1.StatusCode)" -ForegroundColor Cyan
Write-Host $response1.Content | ConvertFrom-Json | ConvertTo-Json -Depth 100

# Test 2: Get All Bookings
Write-Host "`nTest 2: Getting All Bookings..." -ForegroundColor Green
$response2 = Invoke-WebRequest -Uri "$baseUrl/all" -Method GET
Write-Host "Status: $($response2.StatusCode)" -ForegroundColor Cyan
Write-Host $response2.Content | ConvertFrom-Json | ConvertTo-Json -Depth 100

# Test 3: Get by ID
Write-Host "`nTest 3: Getting Booking by ID..." -ForegroundColor Green
$response3 = Invoke-WebRequest -Uri "$baseUrl/1" -Method GET
Write-Host "Status: $($response3.StatusCode)" -ForegroundColor Cyan
Write-Host $response3.Content | ConvertFrom-Json | ConvertTo-Json -Depth 100

# Test 4: Delete
Write-Host "`nTest 4: Deleting Booking..." -ForegroundColor Green
$response4 = Invoke-WebRequest -Uri "$baseUrl/1" -Method DELETE
Write-Host "Status: $($response4.StatusCode)" -ForegroundColor Cyan
Write-Host $response4.Content

Write-Host "`nAll tests completed!" -ForegroundColor Green
```

Run with:
```powershell
.\test_api.ps1
```

---

## Quick Reference

```bash
# Add Booking
curl -X POST http://localhost:8080/api/bookings/add -H "Content-Type: application/json" -d @booking.json

# Get All
curl http://localhost:8080/api/bookings/all

# Get by ID
curl http://localhost:8080/api/bookings/1

# Update
curl -X PUT http://localhost:8080/api/bookings/update -H "Content-Type: application/json" -d @booking.json

# Delete
curl -X DELETE http://localhost:8080/api/bookings/1
```

---

## Common Issues and Solutions

### Issue: "curl is not recognized"
**Solution:** Use Git Bash or PowerShell which has curl built-in

### Issue: JSON parsing error
**Solution:** Ensure JSON is properly formatted. Use online JSON validators.

### Issue: 400 Bad Request
**Solution:** Check your JSON payload format and required fields

### Issue: 404 Not Found
**Solution:** Verify the booking ID exists or the endpoint URL is correct

### Issue: Connection refused
**Solution:** Ensure the Spring Boot application is running on port 8080
