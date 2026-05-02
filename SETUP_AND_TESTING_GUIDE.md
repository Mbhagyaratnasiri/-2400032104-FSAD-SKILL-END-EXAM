# Setup and Testing Guide - Spring Boot Booking Management System

## Complete Setup Instructions

### Prerequisites Installation

#### 1. Install Java JDK 17
- Download from: https://www.oracle.com/java/technologies/downloads/
- Or use: `choco install openjdk17` (if using Chocolatey on Windows)
- Verify: `java -version`

#### 2. Install Maven
- Download from: https://maven.apache.org/download.cgi
- Or use: `choco install maven` (if using Chocolatey)
- Verify: `mvn -version`

#### 3. Install MySQL
- Download from: https://dev.mysql.com/downloads/mysql/
- Or use: `choco install mysql` (if using Chocolatey)
- Start MySQL Server

#### 4. Install Postman
- Download from: https://www.postman.com/downloads/
- Or use: `choco install postman`

### Database Setup

#### Step 1: Connect to MySQL

Open command prompt/terminal and connect to MySQL:

```bash
mysql -u root -p
```

Enter your MySQL password (default is empty if just installed)

#### Step 2: Create Database

Run the following SQL command:

```sql
CREATE DATABASE fsadendexam CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

Verify database creation:

```sql
SHOW DATABASES;
```

You should see `fsadendexam` in the list.

### Application Configuration

#### Step 1: Update application.properties

Open `src/main/resources/application.properties` and verify/update:

```properties
# Database Configuration
spring.datasource.url=jdbc:mysql://localhost:3306/fsadendexam
spring.datasource.username=root
spring.datasource.password=
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA/Hibernate Configuration
spring.jpa.database-platform=org.hibernate.dialect.MySQL8Dialect
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true

# Server Configuration
server.port=8080
```

**Note:** Update `spring.datasource.password` if your MySQL has a password.

### Project Build and Execution

#### Step 1: Navigate to Project Directory

```bash
cd "C:\Users\SIRI\Downloads\projects\New folder (2)"
```

#### Step 2: Clean and Build

```bash
mvn clean install
```

This command will:
- Download all dependencies
- Compile the Java code
- Package the application
- Run any tests

#### Step 3: Run the Application

```bash
mvn spring-boot:run
```

Expected output:
```
[INFO] Started BookingApplication in 5.123 seconds (JVM running for 5.456)
```

The application is now running on `http://localhost:8080`

---

## Testing with Postman

### Method 1: Import Postman Collection

#### Step 1: Open Postman
- Launch Postman application

#### Step 2: Import Collection
- Click "Import" button (top-left)
- Select "Booking_Management_API.postman_collection.json"
- Click "Import"

#### Step 3: Use Pre-configured Requests
- All requests are ready to use
- Select each request and click "Send"

### Method 2: Create Requests Manually

#### 1. ADD BOOKING (POST)

**Steps:**
1. Click "+" to create new request
2. Change method to "POST"
3. URL: `http://localhost:8080/api/bookings/add`
4. Go to "Body" tab
5. Select "raw" and choose "JSON"
6. Paste this JSON:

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

7. Click "Send"

**Expected Response (201 Created):**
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

#### 2. GET ALL BOOKINGS (GET)

**Steps:**
1. Click "+" for new request
2. Method: "GET"
3. URL: `http://localhost:8080/api/bookings/all`
4. Click "Send"

**Expected Response (200 OK):**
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

#### 3. GET BOOKING BY ID (GET)

**Steps:**
1. Click "+" for new request
2. Method: "GET"
3. URL: `http://localhost:8080/api/bookings/1`
4. Click "Send"

**Expected Response (200 OK):**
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

#### 4. UPDATE BOOKING (PUT)

**Steps:**
1. Click "+" for new request
2. Method: "PUT"
3. URL: `http://localhost:8080/api/bookings/update`
4. Go to "Body" tab, select "raw" and "JSON"
5. Paste this JSON:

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

6. Click "Send"

**Expected Response (200 OK):**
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

#### 5. DELETE BOOKING (DELETE)

**Steps:**
1. Click "+" for new request
2. Method: "DELETE"
3. URL: `http://localhost:8080/api/bookings/1`
4. Click "Send"

**Expected Response (200 OK):**
```json
"Booking deleted successfully with ID: 1"
```

---

### Test Scenarios

#### Scenario 1: Add Multiple Bookings

Run the POST request 3 times with different booking IDs:

**Request 1:**
```json
{
  "bookingId": 1,
  "name": "Alice Smith",
  "date": "2026-05-10",
  "status": "Confirmed",
  "email": "alice@example.com",
  "phoneNumber": "1111111111",
  "location": "New York"
}
```

**Request 2:**
```json
{
  "bookingId": 2,
  "name": "Bob Johnson",
  "date": "2026-05-12",
  "status": "Pending",
  "email": "bob@example.com",
  "phoneNumber": "2222222222",
  "location": "Chicago"
}
```

**Request 3:**
```json
{
  "bookingId": 3,
  "name": "Charlie Brown",
  "date": "2026-05-15",
  "status": "Confirmed",
  "email": "charlie@example.com",
  "phoneNumber": "3333333333",
  "location": "Los Angeles"
}
```

Then run "Get All Bookings" to see all 3 records.

---

#### Scenario 2: Validation Test (Null Booking ID)

**Request (should fail):**
```json
{
  "bookingId": null,
  "name": "Invalid User",
  "date": "2026-05-15",
  "status": "Confirmed",
  "email": "invalid@example.com",
  "phoneNumber": "9999999999",
  "location": "Test"
}
```

**Expected Response (400 Bad Request):**
```json
"Error: Booking ID must not be null"
```

---

#### Scenario 3: Delete Non-existent Booking

**Request:**
- DELETE `http://localhost:8080/api/bookings/999`

**Expected Response (404 Not Found):**
```json
"Error: Booking with ID 999 does not exist"
```

---

## Verification Steps

### Step 1: Verify Database Table Creation

Connect to MySQL and run:

```sql
USE fsadendexam;
SHOW TABLES;
DESC bookings;
```

You should see the `bookings` table with columns:
- booking_id (PK)
- name
- booking_date
- status
- email
- phone_number
- location

### Step 2: Verify Data in Database

```sql
SELECT * FROM bookings;
```

### Step 3: Verify Postman Responses

- Check HTTP status codes
- Verify JSON response structure
- Confirm data in response matches sent data

---

## Troubleshooting

### Issue: "Cannot connect to the database"

**Solution:**
1. Verify MySQL is running: `mysql -u root -p`
2. Verify database exists: `SHOW DATABASES;`
3. Check credentials in application.properties
4. Check database name spelling: `fsadendexam`

### Issue: Port 8080 Already in Use

**Solution:**
1. Change port in application.properties:
```properties
server.port=8081
```
2. Update Postman URLs to use new port
3. Restart application

### Issue: Maven build fails

**Solution:**
1. Verify Java version: `java -version` (should be 17+)
2. Verify Maven: `mvn -version`
3. Check internet connection (for downloading dependencies)
4. Clear Maven cache: `mvn clean`

### Issue: "No tables found"

**Solution:**
- Restart the application (tables are created automatically)
- Check Hibernate logs for errors
- Verify `spring.jpa.hibernate.ddl-auto=update`

---

## Quick Reference

| Operation | Method | URL | 
|-----------|--------|-----|
| Add Booking | POST | `/api/bookings/add` |
| Get All | GET | `/api/bookings/all` |
| Get By ID | GET | `/api/bookings/{id}` |
| Update | PUT | `/api/bookings/update` |
| Delete | DELETE | `/api/bookings/{id}` |

---

## Project Summary

✅ **Completed:**
- Spring Boot application setup
- JPA entity (Booking) with all required attributes
- Database configuration for MySQL
- CRUD operations via REST API
- Input validation (Booking ID must not be null)
- Postman collection for testing
- Error handling with appropriate HTTP status codes

**Package Structure:** `com.klef.fsad.exam`
**Database:** `fsadendexam`
**Application Port:** `8080`
**Framework:** Spring Boot 3.2.0
**Java Version:** 17+
