# Spring Boot Booking Management System

This is a Spring Boot application for managing bookings using JPA and MySQL database.

## Project Structure

```
src/main/java/com/klef/fsad/exam/
├── model/
│   └── Booking.java
├── repository/
│   └── BookingRepository.java
├── service/
│   └── BookingService.java
├── controller/
│   └── BookingController.java
└── BookingApplication.java

src/main/resources/
└── application.properties

pom.xml
```

## Prerequisites

- Java 17 or higher
- Maven 3.6+
- MySQL Server
- Postman (for API testing)

## Setup Instructions

### 1. Create MySQL Database

Open MySQL and create the database:

```sql
CREATE DATABASE fsadendexam;
```

### 2. Configure Database Connection

Edit `application.properties` and update the database credentials:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/fsadendexam
spring.datasource.username=root
spring.datasource.password=your_password
```

### 3. Build the Project

Navigate to the project directory and run:

```bash
mvn clean install
```

### 4. Run the Application

```bash
mvn spring-boot:run
```

The application will start on `http://localhost:8080`

## API Endpoints

### 1. Add Booking (POST)
**URL:** `POST http://localhost:8080/api/bookings/add`

**Request Body:**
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

**Response:** 
- Status: 201 Created
- Returns the created booking object

### 2. Get All Bookings (GET)
**URL:** `GET http://localhost:8080/api/bookings/all`

**Response:**
- Status: 200 OK
- Returns list of all bookings

### 3. Get Booking by ID (GET)
**URL:** `GET http://localhost:8080/api/bookings/{id}`

**Example:** `GET http://localhost:8080/api/bookings/1`

**Response:**
- Status: 200 OK
- Returns the booking with the specified ID

### 4. Update Booking (PUT)
**URL:** `PUT http://localhost:8080/api/bookings/update`

**Request Body:**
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

**Response:**
- Status: 200 OK
- Returns the updated booking object

### 5. Delete Booking (DELETE)
**URL:** `DELETE http://localhost:8080/api/bookings/{id}`

**Example:** `DELETE http://localhost:8080/api/bookings/1`

**Response:**
- Status: 200 OK
- Message: "Booking deleted successfully with ID: 1"

## Testing with Postman

### Step 1: Import Endpoints
- Open Postman
- Create a new collection named "Booking Management"

### Step 2: Test Add Booking
1. Create a new POST request
2. URL: `http://localhost:8080/api/bookings/add`
3. Go to Body tab → Select "raw" → Choose "JSON"
4. Paste the request body above
5. Click Send

### Step 3: Test Get All Bookings
1. Create a new GET request
2. URL: `http://localhost:8080/api/bookings/all`
3. Click Send

### Step 4: Test Get Booking by ID
1. Create a new GET request
2. URL: `http://localhost:8080/api/bookings/1`
3. Click Send

### Step 5: Test Delete Booking
1. Create a new DELETE request
2. URL: `http://localhost:8080/api/bookings/1`
3. Click Send

### Step 6: Test Update Booking
1. Create a new PUT request
2. URL: `http://localhost:8080/api/bookings/update`
3. Go to Body tab → Select "raw" → Choose "JSON"
4. Paste the request body with modified data
5. Click Send

## Key Features

✅ **Booking ID is required**: The Booking ID must be provided manually and cannot be null
✅ **POST Request**: Add new bookings with required validation
✅ **DELETE Request**: Remove bookings by ID
✅ **GET Requests**: Retrieve all bookings or a specific booking by ID
✅ **PUT Request**: Update existing bookings
✅ **Error Handling**: Comprehensive error messages and HTTP status codes
✅ **CORS Support**: Enabled for cross-origin requests

## Entity Attributes

- **bookingId** (Long): Unique identifier (required, manually provided)
- **name** (String): Booking person's name
- **date** (LocalDate): Booking date
- **status** (String): Booking status (e.g., Confirmed, Pending, Cancelled)
- **email** (String): Contact email
- **phoneNumber** (String): Contact phone number
- **location** (String): Booking location

## Troubleshooting

### Issue: Cannot connect to MySQL
- Ensure MySQL Server is running
- Check database credentials in application.properties
- Verify database exists: `SHOW DATABASES;`

### Issue: Tables not created
- Tables are automatically created by Hibernate (ddl-auto=update)
- Check logs for any SQL errors

### Issue: Port 8080 already in use
- Change port in application.properties: `server.port=8081`

## Database Schema

The application automatically creates the following table:

```sql
CREATE TABLE bookings (
    booking_id BIGINT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    booking_date DATE NOT NULL,
    status VARCHAR(100) NOT NULL,
    email VARCHAR(255),
    phone_number VARCHAR(20),
    location VARCHAR(255)
);
```

## Notes

- Booking ID validation is enforced at the service layer
- All bookings require a booking ID before insertion
- The application uses MySQL 8 dialect for Hibernate
- JPA handles all database operations automatically
