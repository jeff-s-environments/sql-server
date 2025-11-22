-- Example SQL Script
-- This script demonstrates connecting and using the SQL Server database

-- Create a sample database
CREATE DATABASE SampleDB;
GO

-- Switch to the sample database
USE SampleDB;
GO

-- Create a sample table
CREATE TABLE Users (
    ID INT PRIMARY KEY IDENTITY(1,1),
    Username NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO

-- Insert sample data
INSERT INTO Users (Username, Email) VALUES 
    ('alice', 'alice@example.com'),
    ('bob', 'bob@example.com'),
    ('charlie', 'charlie@example.com');
GO

-- Query the data
SELECT * FROM Users;
GO
