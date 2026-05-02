-- ============================================
-- Spring Boot Booking Management System
-- SQL Script for Database Setup and Testing
-- ============================================

-- Create Database
CREATE DATABASE IF NOT EXISTS fsadendexam CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Use the database
USE fsadendexam;

-- Note: The application will automatically create the bookings table via Hibernate
-- But here's the schema for reference:

-- Bookings Table Schema (automatically created)
CREATE TABLE IF NOT EXISTS bookings (
    booking_id BIGINT PRIMARY KEY NOT NULL,
    name VARCHAR(255) NOT NULL,
    booking_date DATE NOT NULL,
    status VARCHAR(100) NOT NULL,
    email VARCHAR(255),
    phone_number VARCHAR(20),
    location VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Sample Data for Testing
-- ============================================

-- Insert sample bookings (Run these after application starts)

INSERT INTO bookings (booking_id, name, booking_date, status, email, phone_number, location)
VALUES 
(1, 'John Doe', '2026-05-15', 'Confirmed', 'john@example.com', '9876543210', 'New York'),
(2, 'Alice Smith', '2026-05-10', 'Confirmed', 'alice@example.com', '1111111111', 'Chicago'),
(3, 'Bob Johnson', '2026-05-12', 'Pending', 'bob@example.com', '2222222222', 'Los Angeles'),
(4, 'Charlie Brown', '2026-05-15', 'Confirmed', 'charlie@example.com', '3333333333', 'Boston'),
(5, 'Diana Prince', '2026-05-18', 'Cancelled', 'diana@example.com', '4444444444', 'Seattle');

-- ============================================
-- Query Examples for Testing
-- ============================================

-- View all bookings
SELECT * FROM bookings;

-- View specific booking
SELECT * FROM bookings WHERE booking_id = 1;

-- View bookings by status
SELECT * FROM bookings WHERE status = 'Confirmed';

-- View bookings by location
SELECT * FROM bookings WHERE location = 'New York';

-- Count total bookings
SELECT COUNT(*) as total_bookings FROM bookings;

-- View bookings ordered by date
SELECT * FROM bookings ORDER BY booking_date DESC;

-- View all statuses
SELECT DISTINCT status FROM bookings;

-- View all locations
SELECT DISTINCT location FROM bookings;

-- ============================================
-- Data Modification Examples
-- ============================================

-- Update a booking status
UPDATE bookings SET status = 'Confirmed' WHERE booking_id = 3;

-- Delete a booking
DELETE FROM bookings WHERE booking_id = 5;

-- ============================================
-- Verification Queries
-- ============================================

-- Check table structure
DESC bookings;

-- Check table status
SHOW TABLE STATUS FROM fsadendexam WHERE Name = 'bookings';

-- Check for null values
SELECT * FROM bookings WHERE booking_id IS NULL;

-- ============================================
-- Cleanup (if needed)
-- ============================================

-- Drop table (use with caution!)
-- DROP TABLE bookings;

-- Drop database (use with caution!)
-- DROP DATABASE fsadendexam;

-- ============================================
-- Reset table data (delete all records)
-- ============================================

-- TRUNCATE TABLE bookings;

-- Or with DELETE (allows rollback):
-- DELETE FROM bookings;
