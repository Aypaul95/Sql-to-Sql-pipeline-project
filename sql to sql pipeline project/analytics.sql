-- Query 1 — Employee Count per City
SELECT
    city,                          -- Select the city column
    COUNT(*) AS employee_count     -- Count number of employees in each city
FROM dbo.clean_employees           -- From the cleaned employees table
GROUP BY city                      -- Group results by city
ORDER BY employee_count DESC;      -- Sort from highest to lowest count



-- Query 2 — Average Salary per Department
SELECT
    department,                    -- Select department name
    COUNT(*)              AS headcount,   -- Count number of employees per department
    ROUND(AVG(salary), 2) AS avg_salary, -- Calculate average salary (rounded to 2 decimal places)
    MIN(salary)           AS min_salary, -- Get minimum salary in each department
    MAX(salary)           AS max_salary  -- Get maximum salary in each department
FROM dbo.clean_employees           -- From cleaned table
GROUP BY department                -- Group results by department
ORDER BY avg_salary DESC;          -- Sort by highest average salary



-- Query 3 — Highest Paid Employee
SELECT TOP 1 *                     -- Select only the top (highest) record
FROM dbo.clean_employees           -- From cleaned table
ORDER BY salary DESC;              -- Sort salaries from highest to lowest



-- Query 4 — Employees with Imputed Salaries (Bonus)

-- Show which employees had their salary filled in

DECLARE @avg_salary FLOAT = (      -- Declare a variable to store average salary
    SELECT AVG(salary)             -- Calculate average salary
    FROM dbo.raw_employees         -- From raw (original) table
    WHERE salary IS NOT NULL       -- Ignore NULL salaries
);

SELECT
    c.id,                          -- Employee ID from cleaned table
    c.name,                        -- Employee name
    c.salary,                      -- Final (cleaned/imputed) salary
    CASE
        WHEN r.salary IS NULL THEN 'Imputed (avg)' -- If original salary was NULL → it was filled with average
        ELSE 'Original'                           -- Otherwise, salary is original
    END AS salary_source           -- Label indicating source of salary
FROM dbo.clean_employees c         -- Cleaned table (alias c)
JOIN dbo.raw_employees r           -- Raw table (alias r)
ON c.id = r.id;                    -- Join using employee ID