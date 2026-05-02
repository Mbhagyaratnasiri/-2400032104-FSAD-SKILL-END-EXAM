# Project Structure and Architecture

## Directory Tree

```
New folder (2)/
├── pom.xml                                    # Maven configuration
├── README.md                                   # Project overview
├── SETUP_AND_TESTING_GUIDE.md                 # Detailed setup instructions
├── database-setup.sql                         # SQL scripts for database
├── Booking_Management_API.postman_collection.json  # Postman collection
├── .gitignore                                 # Git ignore rules
│
└── src/
    └── main/
        ├── java/
        │   └── com/klef/fsad/exam/
        │       ├── BookingApplication.java    # Main Spring Boot Application
        │       │
        │       ├── model/
        │       │   └── Booking.java           # JPA Entity (Model)
        │       │
        │       ├── repository/
        │       │   └── BookingRepository.java # Data Access Layer (Repository)
        │       │
        │       ├── service/
        │       │   └── BookingService.java    # Business Logic Layer (Service)
        │       │
        │       └── controller/
        │           └── BookingController.java # REST API Layer (Controller)
        │
        └── resources/
            └── application.properties          # Application configuration
```

## Layered Architecture

```
┌──────────────────────────────────────────┐
│      REST API (HTTP Requests/Responses)  │
│    (Postman, Browsers, Frontend Apps)    │
└──────────────────────┬───────────────────┘
                       │
         ┌─────────────▼──────────────┐
         │  Controller Layer          │
         │ (BookingController.java)   │
         │ - Handles HTTP requests    │
         │ - Returns JSON responses   │
         │ - Error handling           │
         └─────────────┬──────────────┘
                       │
         ┌─────────────▼──────────────┐
         │  Service Layer             │
         │ (BookingService.java)      │
         │ - Business logic           │
         │ - Validation               │
         │ - Business rules           │
         └─────────────┬──────────────┘
                       │
         ┌─────────────▼──────────────┐
         │  Repository Layer          │
         │ (BookingRepository.java)   │
         │ - Database operations      │
         │ - JPA queries              │
         └─────────────┬──────────────┘
                       │
         ┌─────────────▼──────────────┐
         │  Persistence Layer         │
         │ (Hibernate/JPA)            │
         │ - ORM (Object-Relational)  │
         └─────────────┬──────────────┘
                       │
         ┌─────────────▼──────────────┐
         │  Database Layer            │
         │ (MySQL Database)           │
         │ - Physical data storage    │
         └────────────────────────────┘
```

## Class Relationships

```
┌──────────────────┐
│  Controller      │
│ ────────────────│
│ - addBooking()  │
│ - getAllBookings│
│ - getById()     │
│ - updateBooking │
│ - deleteBooking │
└────────┬─────────┘
         │ uses
         │
┌────────▼─────────┐
│  Service         │
│ ────────────────│
│ - addBooking()  │
│ - getById()     │
│ - updateBooking │
│ - deleteBooking │
└────────┬─────────┘
         │ uses
         │
┌────────▼──────────────┐
│  Repository          │
│ ───────────────────│
│ (extends           │
│  JpaRepository)    │
│ - save()           │
│ - delete()         │
│ - findById()       │
│ - findAll()        │
└────────┬──────────────┘
         │ manages
         │
┌────────▼────────┐
│  Entity         │
│ ────────────────│
│ - bookingId     │
│ - name          │
│ - date          │
│ - status        │
│ - email         │
│ - phoneNumber   │
│ - location      │
└─────────────────┘
```

## Data Flow Diagram

### Adding a Booking (POST Request)

```
┌─────────────────────────────────────────────────────────────────┐
│ 1. User sends POST request via Postman                          │
│    POST /api/bookings/add                                       │
│    Body: { bookingId, name, date, status, ... }               │
└────────────────────┬────────────────────────────────────────────┘
                     │
┌────────────────────▼────────────────────────────────────────────┐
│ 2. BookingController receives request                           │
│    - Extracts booking data from JSON                            │
│    - Validates input (checks if bookingId is not null)         │
└────────────────────┬────────────────────────────────────────────┘
                     │
┌────────────────────▼────────────────────────────────────────────┐
│ 3. BookingService processes business logic                      │
│    - Validates Booking ID is not null                          │
│    - Applies business rules                                     │
│    - Calls repository to save                                   │
└────────────────────┬────────────────────────────────────────────┘
                     │
┌────────────────────▼────────────────────────────────────────────┐
│ 4. BookingRepository (JPA) performs database operation          │
│    - Calls save() method                                        │
│    - Passes booking to Hibernate                                │
└────────────────────┬────────────────────────────────────────────┘
                     │
┌────────────────────▼────────────────────────────────────────────┐
│ 5. Hibernate generates SQL and MySQL executes it                │
│    INSERT INTO bookings VALUES (...)                            │
└────────────────────┬────────────────────────────────────────────┘
                     │
┌────────────────────▼────────────────────────────────────────────┐
│ 6. Data is stored in MySQL database                             │
│    Booking record created with all attributes                   │
└────────────────────┬────────────────────────────────────────────┘
                     │
┌────────────────────▼────────────────────────────────────────────┐
│ 7. Response returned to user via Postman                        │
│    Status: 201 Created                                          │
│    Body: { bookingId, name, date, status, ... }               │
└─────────────────────────────────────────────────────────────────┘
```

### Deleting a Booking (DELETE Request)

```
┌────────────────────────────────────────────────────────────┐
│ 1. User sends DELETE request via Postman                   │
│    DELETE /api/bookings/1                                  │
└────────────┬───────────────────────────────────────────────┘
             │
┌────────────▼───────────────────────────────────────────────┐
│ 2. BookingController receives request                      │
│    - Extracts booking ID from URL path                     │
└────────────┬───────────────────────────────────────────────┘
             │
┌────────────▼───────────────────────────────────────────────┐
│ 3. BookingService validates and processes                  │
│    - Checks if booking exists                              │
│    - If not found, throws exception                        │
│    - If found, calls repository to delete                  │
└────────────┬───────────────────────────────────────────────┘
             │
┌────────────▼───────────────────────────────────────────────┐
│ 4. BookingRepository performs deletion                     │
│    - Calls deleteById(id) method                           │
└────────────┬───────────────────────────────────────────────┘
             │
┌────────────▼───────────────────────────────────────────────┐
│ 5. Hibernate generates DELETE SQL                          │
│    DELETE FROM bookings WHERE booking_id = 1              │
└────────────┬───────────────────────────────────────────────┘
             │
┌────────────▼───────────────────────────────────────────────┐
│ 6. Record deleted from MySQL database                      │
└────────────┬───────────────────────────────────────────────┘
             │
┌────────────▼───────────────────────────────────────────────┐
│ 7. Response returned to Postman                            │
│    Status: 200 OK                                          │
│    Body: "Booking deleted successfully with ID: 1"        │
└────────────────────────────────────────────────────────────┘
```

## API Endpoints Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    BASE URL                                 │
│              http://localhost:8080                          │
└────────────────────┬────────────────────────────────────────┘
                     │
        ┌────────────▼────────────┐
        │  /api/bookings          │
        └────────┬─────────────────┘
                 │
    ┌────────────┼────────────┬───────────┐
    │            │            │           │
    │            │            │           │
┌───▼──┐  ┌────▼──┐  ┌──────▼─┐  ┌────▼──┐
│POST  │  │GET    │  │DELETE  │  │PUT    │
│/add  │  │/all   │  │/{id}   │  │/update│
│      │  │       │  │        │  │       │
│      │  ├────────┤  │        │  │       │
│      │  │GET     │  │        │  │       │
│      │  │/{id}   │  │        │  │       │
└──────┘  └────────┘  └────────┘  └───────┘
```

## Technology Stack

```
┌─────────────────────────────────────────┐
│          Web Layer                      │
│  - Spring Boot Web Starter 3.2.0        │
│  - REST API (HTTP)                      │
│  - JSON Request/Response                │
├─────────────────────────────────────────┤
│          Service Layer                  │
│  - Spring Framework (Core)              │
│  - Business Logic & Validation          │
├─────────────────────────────────────────┤
│          Data Layer                     │
│  - Spring Data JPA 3.2.0                │
│  - Hibernate ORM 6.2.0                  │
│  - MySQL 8 Dialect                      │
├─────────────────────────────────────────┤
│          Database Layer                 │
│  - MySQL Server 8.0                     │
│  - JDBC (MySQL Connector J 8.0.33)      │
└─────────────────────────────────────────┘
```

## Configuration Files Overview

### application.properties
- Database connection settings
- JPA/Hibernate configuration
- Server port configuration
- Logging configuration

### pom.xml
- Maven project configuration
- Dependency management
- Build plugins
- Java version specification

### Dependencies Included
- spring-boot-starter-web (REST API)
- spring-boot-starter-data-jpa (Data access)
- mysql-connector-j (MySQL driver)
- spring-boot-devtools (Development tools)
- junit-jupiter (Testing)

## Error Handling Flow

```
┌──────────────────────────────────────┐
│ Request with invalid data            │
│ (e.g., null booking ID)              │
└──────────────┬───────────────────────┘
               │
┌──────────────▼───────────────────────┐
│ Controller validates and calls Service│
└──────────────┬───────────────────────┘
               │
┌──────────────▼───────────────────────┐
│ Service throws IllegalArgumentException│
└──────────────┬───────────────────────┘
               │
┌──────────────▼───────────────────────┐
│ Controller catches exception         │
└──────────────┬───────────────────────┘
               │
┌──────────────▼───────────────────────┐
│ Returns error response with:          │
│ - HTTP Status: 400/404/500           │
│ - Error message in JSON              │
└──────────────────────────────────────┘
```

This architecture ensures:
- ✅ Separation of concerns
- ✅ Easy testing of each layer
- ✅ Reusable business logic
- ✅ Clean database access
- ✅ Proper error handling
