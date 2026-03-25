-- PREVIEW: Full transformation query
-- Run this first — do NOT insert yet
SELECT
    id,  -- Select the employee ID as-is (no transformation applied)

    dbo.fn_ProperCase(name) AS name,  
    -- Apply the user-defined function to convert the name into Proper Case
    -- e.g 'john doe' → 'John Doe'

    COALESCE(LOWER(department), 'unknown') AS department,  
    -- Convert department to lowercase for consistency
    -- If department is NULL, replace it with 'unknown'

    COALESCE(
        salary,
        (SELECT AVG(salary) FROM dbo.raw_employees
         WHERE salary IS NOT NULL)
    ) AS salary,  
    -- If salary is NULL, replace it with the average salary of all non-null salaries
    -- Subquery calculates the average salary from the same table

    COALESCE(LOWER(city), 'unknown') AS city  
    -- Convert city names to lowercase for standardization
    -- If city is NULL, replace it with 'unknown'

FROM dbo.raw_employees;  
-- Source table containing raw (uncleaned) employee data

GO  
-- Batch separator used in SQL Server to signal the end of this query block


USE HRPipelineDB;
GO

-- Check if the table 'clean_employees' already exists in the database
IF OBJECT_ID('dbo.clean_employees', 'U') IS NOT NULL
    DROP TABLE dbo.clean_employees;
-- If it exists, drop (delete) it to allow a fresh creation
GO

-- Create a new table to store cleaned/transformed employee data
CREATE TABLE dbo.clean_employees (
    id          INTEGER,              -- Employee ID (copied from raw data)

    name        NVARCHAR(100),        -- Employee name (will be stored in Proper Case)

    department  NVARCHAR(100),        -- Department name (standardized to lowercase or 'unknown')

    salary      FLOAT,                -- Employee salary (NULLs replaced with average during transformation)

    city        NVARCHAR(100),        -- City name (standardized to lowercase or 'unknown')

    loaded_at   DATETIME DEFAULT GETDATE()  
    -- Audit column: automatically stores the date and time when the row is inserted
    -- GETDATE() returns the current system timestamp at insertion
);
GO


INSERT INTO dbo.clean_employees (id, name, department, salary, city)
-- Insert cleaned/transformed data into the target table

SELECT
    id,  
    -- Select employee ID directly from raw data

    dbo.fn_ProperCase(name),  
    -- Convert name to Proper Case using the user-defined function
    -- e.g., 'john doe' → 'John Doe'

    COALESCE(LOWER(department), 'unknown'),  
    -- Convert department to lowercase for consistency
    -- If department is NULL, replace it with 'unknown'

    COALESCE(
        salary,
        (SELECT AVG(salary) FROM dbo.raw_employees
         WHERE salary IS NOT NULL)
    ),  
    -- If salary is NULL, replace it with the average salary of all non-null salaries
    -- Subquery calculates the average salary from the raw_employees table

    COALESCE(LOWER(city), 'unknown')  
    -- Convert city to lowercase for standardization
    -- If city is NULL, replace it with 'unknown'

FROM dbo.raw_employees;
-- Source table containing raw, uncleaned employee data

GO
-- Batch separator indicating the end of this SQL statement block


-- Verify clean table
SELECT * FROM dbo.clean_employees;
-- Retrieve all records from the cleaned table to visually inspect the transformed data

-- Count check: should match raw_employees
SELECT
    (SELECT COUNT(*) FROM dbo.raw_employees)  AS raw_count,
    -- Count total number of records in the raw (original) table

    (SELECT COUNT(*) FROM dbo.clean_employees) AS clean_count;
    -- Count total number of records in the cleaned table
    -- This should match raw_count to confirm no data loss during transformation