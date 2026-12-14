USE project_job_market_analysis;

SELECT
    COUNT(*) AS Total_Records
FROM Market;

SELECT
    COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'project_job_market_analysis'
AND TABLE_NAME = 'Market';

SELECT
    ID,
    COUNT(*) AS Duplicate_Count
FROM Market
GROUP BY ID
HAVING COUNT(*) > 1;

SELECT
    COUNT(DISTINCT ID) AS Unique_IDs
FROM Market;

SELECT
    COUNT(*) AS Total_Rows,

    SUM(
        CASE
            WHEN FIELD4 IS NULL THEN 1
            ELSE 0
        END
    ) AS Missing_FIELD4

FROM Market;

SELECT
    SUM(CASE WHEN Rating IS NULL THEN 1 ELSE 0 END) AS Missing_Rating,

    SUM(CASE WHEN Industry IS NULL THEN 1 ELSE 0 END) AS Missing_Industry,

    SUM(CASE WHEN Revenue IS NULL THEN 1 ELSE 0 END) AS Missing_Revenue,

    SUM(CASE WHEN Degree IS NULL THEN 1 ELSE 0 END) AS Missing_Degree

FROM Market;

SELECT
    SUM(CASE WHEN Founded = -1 THEN 1 ELSE 0 END)
        AS Missing_Founded,

    SUM(CASE WHEN Lower_Salary = -1 THEN 1 ELSE 0 END)
        AS Missing_Lower_Salary,

    SUM(CASE WHEN Upper_Salary = -1 THEN 1 ELSE 0 END)
        AS Missing_Upper_Salary,

    SUM(CASE WHEN Age = -1 THEN 1 ELSE 0 END)
        AS Missing_Age

FROM Market; 

SELECT
    MIN(Lower_Salary) AS Minimum_Salary,

    MAX(Lower_Salary) AS Maximum_Salary,

    MIN(Upper_Salary) AS Minimum_Upper_Salary,

    MAX(Upper_Salary) AS Maximum_Upper_Salary,

    ROUND(AVG(Avg_SalaryK), 2) AS Overall_Average_Salary

FROM Market;

SELECT
    Salary_Estimate
FROM Market
LIMIT 15;

SELECT
    Location,
    Job_Location,
    COUNT(*) AS Total_Jobs

FROM Market

GROUP BY
    Location,
    Job_Location

ORDER BY Total_Jobs DESC

LIMIT 20;

SELECT

    SUM(Python) AS Python_Jobs,

    SUM(spark) AS Spark_Jobs,

    SUM(aws) AS AWS_Jobs,

    SUM(excel) AS Excel_Jobs,

    SUM(sql_) AS SQL_Jobs,

    SUM(sas) AS SAS_Jobs,

    SUM(keras) AS Keras_Jobs,

    SUM(pytorch) AS PyTorch_Jobs,

    SUM(scikit) AS Scikit_Jobs

FROM Market;

SELECT
    Hourly,
    COUNT(*) AS Total_Jobs
FROM Market
GROUP BY Hourly;