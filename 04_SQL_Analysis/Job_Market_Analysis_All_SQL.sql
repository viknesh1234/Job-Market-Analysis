USE job_market_analysis;

SELECT
    COUNT(*) AS Total_Job_Postings,
    COUNT(DISTINCT Job_Title) AS Unique_Job_Titles,
    COUNT(DISTINCT Company_Name) AS Total_Companies,
    COUNT(DISTINCT Location) AS Total_Locations,
    COUNT(DISTINCT Industry) AS Total_Industries,
    COUNT(DISTINCT Sector) AS Total_Sectors
FROM cleaned_job_data_verified;

SELECT
    Job_Title,
    COUNT(*) AS Job_Postings
FROM cleaned_job_data_verified
GROUP BY Job_Title
ORDER BY Job_Postings DESC
LIMIT 10;

SELECT
    Company_Name,
    COUNT(*) AS Job_Postings
FROM cleaned_job_data_verified
GROUP BY Company_Name
ORDER BY Job_Postings DESC
LIMIT 10;

SELECT
    Location,
    COUNT(*) AS Job_Postings
FROM cleaned_job_data_verified
GROUP BY Location
ORDER BY Job_Postings DESC
LIMIT 10;

SELECT
    Industry,
    COUNT(*) AS Job_Postings
FROM cleaned_job_data_verified
GROUP BY Industry
ORDER BY Job_Postings DESC
LIMIT 10;

SELECT
    Sector,
    COUNT(*) AS Job_Postings
FROM cleaned_job_data_verified
GROUP BY Sector
ORDER BY Job_Postings DESC
LIMIT 10;

SELECT
    COUNT(*) AS Total_Annual_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K,
    ROUND(MIN(Avg_SalaryK), 2) AS Minimum_Salary_K,
    ROUND(MAX(Avg_SalaryK), 2) AS Maximum_Salary_K,
    ROUND(STDDEV(Avg_SalaryK), 2) AS Salary_Std_Deviation_K
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    job_title_sim AS Job_Category,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim IS NOT NULL
GROUP BY job_title_sim
ORDER BY Average_Salary_K DESC;

SELECT
    Job_Title,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY Job_Title
HAVING COUNT(*) >= 5
ORDER BY Average_Salary_K DESC
LIMIT 10;

SELECT
    Location,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY Location
HAVING COUNT(*) >= 5
ORDER BY Average_Salary_K DESC
LIMIT 10;

SELECT
    Size AS Company_Size,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY Size
ORDER BY Average_Salary_K DESC;

SELECT
    Industry,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND Industry IS NOT NULL
GROUP BY Industry
HAVING COUNT(*) >= 5
ORDER BY Average_Salary_K DESC
LIMIT 10;

SELECT
    Sector,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND Sector IS NOT NULL
GROUP BY Sector
HAVING COUNT(*) >= 5
ORDER BY Average_Salary_K DESC
LIMIT 10;

SELECT
    CASE
        WHEN Python = 1 THEN 'Python Required'
        ELSE 'Python Not Required'
    END AS Python_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY Python
ORDER BY Python DESC;

SELECT
    CASE
        WHEN sql_ = 1 THEN 'SQL Required'
        ELSE 'SQL Not Required'
    END AS SQL_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY sql_
ORDER BY sql_ DESC;

SELECT
    CASE
        WHEN aws = 1 THEN 'AWS Required'
        ELSE 'AWS Not Required'
    END AS AWS_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY aws
ORDER BY aws DESC;

SELECT
    CASE
        WHEN excel = 1 THEN 'Excel Required'
        ELSE 'Excel Not Required'
    END AS Excel_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY excel
ORDER BY excel DESC;

SELECT
    CASE
        WHEN spark = 1 THEN 'Spark Required'
        ELSE 'Spark Not Required'
    END AS Spark_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY spark
ORDER BY spark DESC;

SELECT
    CASE
        WHEN tableau = 1 THEN 'Tableau Required'
        ELSE 'Tableau Not Required'
    END AS Tableau_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY tableau
ORDER BY tableau DESC;

SELECT
    CASE
        WHEN sas = 1 THEN 'SAS Required'
        ELSE 'SAS Not Required'
    END AS SAS_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY sas
ORDER BY sas DESC;

SELECT
    CASE
        WHEN keras = 1 THEN 'Keras Required'
        ELSE 'Keras Not Required'
    END AS Keras_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY keras
ORDER BY keras DESC;

SELECT
    CASE
        WHEN pytorch = 1 THEN 'PyTorch Required'
        ELSE 'PyTorch Not Required'
    END AS PyTorch_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY pytorch
ORDER BY pytorch DESC;

SELECT
    CASE
        WHEN scikit = 1 THEN 'Scikit Required'
        ELSE 'Scikit Not Required'
    END AS Scikit_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY scikit
ORDER BY scikit DESC;

SELECT
    CASE
        WHEN tensor = 1 THEN 'TensorFlow Required'
        ELSE 'TensorFlow Not Required'
    END AS TensorFlow_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY tensor
ORDER BY tensor DESC;

SELECT
    CASE
        WHEN hadoop = 1 THEN 'Hadoop Required'
        ELSE 'Hadoop Not Required'
    END AS Hadoop_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY hadoop
ORDER BY hadoop DESC;

SELECT
    CASE
        WHEN mongo = 1 THEN 'MongoDB Required'
        ELSE 'MongoDB Not Required'
    END AS MongoDB_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY mongo
ORDER BY mongo DESC;

SELECT
    CASE
        WHEN flink = 1 THEN 'Flink Required'
        ELSE 'Flink Not Required'
    END AS Flink_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY flink
ORDER BY flink DESC;

SELECT
    CASE
        WHEN google_an = 1 THEN 'Google Analytics Required'
        ELSE 'Google Analytics Not Required'
    END AS Google_Analytics_Skill,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY google_an
ORDER BY google_an DESC;

WITH skill_data AS (
    SELECT 'Python' AS Skill, Python AS Skill_Required, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'Excel', excel, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'SQL', sql_, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'AWS', aws, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'Spark', spark, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'Tableau', tableau, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'SAS', sas, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'Keras', keras, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'PyTorch', pytorch, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'Scikit-learn', scikit, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'TensorFlow', tensor, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'Hadoop', hadoop, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'MongoDB', mongo, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'Flink', flink, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'Google Analytics', google_an, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0

    UNION ALL
    SELECT 'BI', bi, Avg_SalaryK
    FROM cleaned_job_data_verified WHERE Hourly = 0
)

SELECT
    Skill,

    SUM(CASE WHEN Skill_Required = 1 THEN 1 ELSE 0 END)
        AS Required_Postings,

    ROUND(AVG(CASE WHEN Skill_Required = 1 THEN Avg_SalaryK END), 2)
        AS Required_Avg_Salary,

    SUM(CASE WHEN Skill_Required = 0 THEN 1 ELSE 0 END)
        AS Not_Required_Postings,

    ROUND(AVG(CASE WHEN Skill_Required = 0 THEN Avg_SalaryK END), 2)
        AS Not_Required_Avg_Salary,

    ROUND(
        AVG(CASE WHEN Skill_Required = 1 THEN Avg_SalaryK END)
        -
        AVG(CASE WHEN Skill_Required = 0 THEN Avg_SalaryK END),
        2
    ) AS Salary_Difference

FROM skill_data
GROUP BY Skill
ORDER BY Salary_Difference DESC;

SELECT
    Company_Name,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM cleaned_job_data_verified
GROUP BY Company_Name
ORDER BY Job_Postings DESC
LIMIT 10;

SELECT
    CASE
        WHEN Rating >= 4 THEN 'High Rating (4.0+)'
        WHEN Rating >= 3 THEN 'Medium Rating (3.0 - 3.9)'
        WHEN Rating < 3 THEN 'Low Rating (Below 3.0)'
        ELSE 'Unknown Rating'
    END AS Rating_Category,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
GROUP BY Rating_Category
ORDER BY Average_Salary_K DESC;

SELECT
    Size AS Company_Size,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM cleaned_job_data_verified
GROUP BY Size
ORDER BY Job_Postings DESC;

SELECT
    Type_of_ownership AS Ownership_Type,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM cleaned_job_data_verified
GROUP BY Type_of_ownership
ORDER BY Job_Postings DESC;

SELECT
    Revenue,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM cleaned_job_data_verified
GROUP BY Revenue
ORDER BY Job_Postings DESC;

SELECT
    ROUND(
        (
            COUNT(*) * SUM(Rating * Avg_SalaryK)
            - SUM(Rating) * SUM(Avg_SalaryK)
        ) /
        SQRT(
            (
                COUNT(*) * SUM(Rating * Rating)
                - POW(SUM(Rating), 2)
            ) *
            (
                COUNT(*) * SUM(Avg_SalaryK * Avg_SalaryK)
                - POW(SUM(Avg_SalaryK), 2)
            )
        ),
        4
    ) AS Rating_Salary_Correlation
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND Rating IS NOT NULL;
  
  SELECT
    Location,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY Location
ORDER BY Job_Postings DESC
LIMIT 10;

SELECT
    Location,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY Location
HAVING COUNT(*) >= 5
ORDER BY Average_Salary_K DESC
LIMIT 10;

SELECT
    Job_Location AS State,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY Job_Location
ORDER BY Job_Postings DESC
LIMIT 10;

SELECT
    Job_Location AS State,
    COUNT(*) AS Job_Postings,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY Job_Location
HAVING COUNT(*) >= 5
ORDER BY Average_Salary_K DESC
LIMIT 10;

SELECT
    SUM(Python) AS Python_Required_Jobs,
    SUM(CASE WHEN Python = 0 THEN 1 ELSE 0 END) AS Python_Not_Required_Jobs,
    ROUND(
        SUM(Python) * 100.0 / COUNT(*), 2
    ) AS Python_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(sql_) AS SQL_Required_Jobs,
    SUM(CASE WHEN sql_ = 0 THEN 1 ELSE 0 END) AS SQL_Not_Required_Jobs,
    ROUND(
        SUM(sql_) * 100.0 / COUNT(*), 2
    ) AS SQL_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(aws) AS AWS_Required_Jobs,
    SUM(CASE WHEN aws = 0 THEN 1 ELSE 0 END) AS AWS_Not_Required_Jobs,
    ROUND(
        SUM(aws) * 100.0 / COUNT(*), 2
    ) AS AWS_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(excel) AS Excel_Required_Jobs,
    SUM(CASE WHEN excel = 0 THEN 1 ELSE 0 END) AS Excel_Not_Required_Jobs,
    ROUND(
        SUM(excel) * 100.0 / COUNT(*), 2
    ) AS Excel_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(spark) AS Spark_Required_Jobs,
    SUM(CASE WHEN spark = 0 THEN 1 ELSE 0 END) AS Spark_Not_Required_Jobs,
    ROUND(
        SUM(spark) * 100.0 / COUNT(*), 2
    ) AS Spark_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(tableau) AS Tableau_Required_Jobs,
    SUM(CASE WHEN tableau = 0 THEN 1 ELSE 0 END) AS Tableau_Not_Required_Jobs,
    ROUND(
        SUM(tableau) * 100.0 / COUNT(*), 2
    ) AS Tableau_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(sas) AS SAS_Required_Jobs,
    SUM(CASE WHEN sas = 0 THEN 1 ELSE 0 END) AS SAS_Not_Required_Jobs,
    ROUND(
        SUM(sas) * 100.0 / COUNT(*), 2
    ) AS SAS_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(keras) AS Keras_Required_Jobs,
    SUM(CASE WHEN keras = 0 THEN 1 ELSE 0 END) AS Keras_Not_Required_Jobs,
    ROUND(
        SUM(keras) * 100.0 / COUNT(*), 2
    ) AS Keras_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(pytorch) AS PyTorch_Required_Jobs,
    SUM(CASE WHEN pytorch = 0 THEN 1 ELSE 0 END) AS PyTorch_Not_Required_Jobs,
    ROUND(
        SUM(pytorch) * 100.0 / COUNT(*), 2
    ) AS PyTorch_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(scikit) AS Scikit_Required_Jobs,
    SUM(CASE WHEN scikit = 0 THEN 1 ELSE 0 END) AS Scikit_Not_Required_Jobs,
    ROUND(
        SUM(scikit) * 100.0 / COUNT(*), 2
    ) AS Scikit_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(tensor) AS TensorFlow_Required_Jobs,
    SUM(CASE WHEN tensor = 0 THEN 1 ELSE 0 END) AS TensorFlow_Not_Required_Jobs,
    ROUND(
        SUM(tensor) * 100.0 / COUNT(*), 2
    ) AS TensorFlow_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(hadoop) AS Hadoop_Required_Jobs,
    SUM(CASE WHEN hadoop = 0 THEN 1 ELSE 0 END) AS Hadoop_Not_Required_Jobs,
    ROUND(
        SUM(hadoop) * 100.0 / COUNT(*), 2
    ) AS Hadoop_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(mongo) AS MongoDB_Required_Jobs,
    SUM(CASE WHEN mongo = 0 THEN 1 ELSE 0 END) AS MongoDB_Not_Required_Jobs,
    ROUND(
        SUM(mongo) * 100.0 / COUNT(*), 2
    ) AS MongoDB_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(flink) AS Flink_Required_Jobs,
    SUM(CASE WHEN flink = 0 THEN 1 ELSE 0 END) AS Flink_Not_Required_Jobs,
    ROUND(
        SUM(flink) * 100.0 / COUNT(*), 2
    ) AS Flink_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(google_an) AS Google_Analytics_Required_Jobs,
    SUM(CASE WHEN google_an = 0 THEN 1 ELSE 0 END) AS Google_Analytics_Not_Required_Jobs,
    ROUND(
        SUM(google_an) * 100.0 / COUNT(*), 2
    ) AS Google_Analytics_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    SUM(bi) AS BI_Required_Jobs,
    SUM(CASE WHEN bi = 0 THEN 1 ELSE 0 END) AS BI_Not_Required_Jobs,
    ROUND(
        SUM(bi) * 100.0 / COUNT(*), 2
    ) AS BI_Demand_Percentage
FROM cleaned_job_data_verified
WHERE Hourly = 0;

SELECT
    job_title_sim AS Job_Category,
    SUM(Python) AS Python_Jobs,
    SUM(sql_) AS SQL_Jobs,
    SUM(excel) AS Excel_Jobs,
    COUNT(*) AS Total_Jobs
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim IS NOT NULL
GROUP BY job_title_sim
ORDER BY Total_Jobs DESC;

SELECT
    job_title_sim AS Job_Category,
    COUNT(*) AS Total_Jobs,

    ROUND(SUM(Python) * 100.0 / COUNT(*), 2)
        AS Python_Demand_Percentage,

    ROUND(SUM(sql_) * 100.0 / COUNT(*), 2)
        AS SQL_Demand_Percentage,

    ROUND(SUM(excel) * 100.0 / COUNT(*), 2)
        AS Excel_Demand_Percentage

FROM cleaned_job_data_verified

WHERE Hourly = 0
  AND job_title_sim IS NOT NULL

GROUP BY job_title_sim

ORDER BY Total_Jobs DESC;

SELECT
    'Python' AS Skill,
    SUM(Python) AS Required_Jobs
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data scientist'

UNION ALL

SELECT
    'SQL',
    SUM(sql_)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data scientist'

UNION ALL

SELECT
    'Excel',
    SUM(excel)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data scientist'

UNION ALL

SELECT
    'AWS',
    SUM(aws)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data scientist'

UNION ALL

SELECT
    'Spark',
    SUM(spark)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data scientist'

UNION ALL

SELECT
    'Tableau',
    SUM(tableau)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data scientist'

ORDER BY Required_Jobs DESC;

SELECT
    'Python' AS Skill,
    SUM(Python) AS Required_Jobs
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data engineer'

UNION ALL

SELECT 'SQL', SUM(sql_)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data engineer'

UNION ALL

SELECT 'Excel', SUM(excel)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data engineer'

UNION ALL

SELECT 'AWS', SUM(aws)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data engineer'

UNION ALL

SELECT 'Spark', SUM(spark)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data engineer'

UNION ALL

SELECT 'Tableau', SUM(tableau)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data engineer'

ORDER BY Required_Jobs DESC;

SELECT
    'Python' AS Skill,
    SUM(Python) AS Required_Jobs
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'analyst'

UNION ALL

SELECT 'SQL', SUM(sql_)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'analyst'

UNION ALL

SELECT 'Excel', SUM(excel)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'analyst'

UNION ALL

SELECT 'AWS', SUM(aws)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'analyst'

UNION ALL

SELECT 'Spark', SUM(spark)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'analyst'

UNION ALL

SELECT 'Tableau', SUM(tableau)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'analyst'

ORDER BY Required_Jobs DESC;

SELECT
    'Python' AS Skill,
    SUM(Python) AS Required_Jobs
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'machine learning engineer'

UNION ALL

SELECT 'SQL', SUM(sql_)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'machine learning engineer'

UNION ALL

SELECT 'Excel', SUM(excel)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'machine learning engineer'

UNION ALL

SELECT 'AWS', SUM(aws)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'machine learning engineer'

UNION ALL

SELECT 'Spark', SUM(spark)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'machine learning engineer'

UNION ALL

SELECT 'Tableau', SUM(tableau)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'machine learning engineer'

ORDER BY Required_Jobs DESC;

SELECT
    'Python' AS Skill,
    SUM(Python) AS Required_Jobs
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'other scientist'

UNION ALL

SELECT 'SQL', SUM(sql_)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'other scientist'

UNION ALL

SELECT 'Excel', SUM(excel)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'other scientist'

UNION ALL

SELECT 'AWS', SUM(aws)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'other scientist'

UNION ALL

SELECT 'Spark', SUM(spark)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'other scientist'

UNION ALL

SELECT 'Tableau', SUM(tableau)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'other scientist'

ORDER BY Required_Jobs DESC;

SELECT
    'Python' AS Skill,
    SUM(Python) AS Required_Jobs
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'Data scientist project manager'

UNION ALL

SELECT 'SQL', SUM(sql_)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'Data scientist project manager'

UNION ALL

SELECT 'Excel', SUM(excel)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'Data scientist project manager'

UNION ALL

SELECT 'AWS', SUM(aws)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'Data scientist project manager'

UNION ALL

SELECT 'Spark', SUM(spark)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'Data scientist project manager'

UNION ALL

SELECT 'Tableau', SUM(tableau)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'Data scientist project manager'

ORDER BY Required_Jobs DESC;

SELECT
    'Python' AS Skill,
    SUM(Python) AS Required_Jobs
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data modeler'

UNION ALL

SELECT 'SQL', SUM(sql_)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data modeler'

UNION ALL

SELECT 'Excel', SUM(excel)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data modeler'

UNION ALL

SELECT 'AWS', SUM(aws)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data modeler'

UNION ALL

SELECT 'Spark', SUM(spark)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data modeler'

UNION ALL

SELECT 'Tableau', SUM(tableau)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'data modeler'

ORDER BY Required_Jobs DESC;

SELECT
    'Python' AS Skill,
    SUM(Python) AS Required_Jobs
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'director'

UNION ALL

SELECT 'SQL', SUM(sql_)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'director'

UNION ALL

SELECT 'Excel', SUM(excel)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'director'

UNION ALL

SELECT 'AWS', SUM(aws)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'director'

UNION ALL

SELECT 'Spark', SUM(spark)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'director'

UNION ALL

SELECT 'Tableau', SUM(tableau)
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim = 'director'

ORDER BY Required_Jobs DESC;

SELECT
    job_title_sim AS Job_Category,
    COUNT(*) AS Total_Jobs,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary,
    MAX(Avg_SalaryK) AS Highest_Salary,
    MIN(Avg_SalaryK) AS Lowest_Salary
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND job_title_sim IS NOT NULL
GROUP BY job_title_sim
ORDER BY Average_Salary DESC;

SELECT
    Job_Category,
    Total_Jobs,
    Average_Salary,
    RANK() OVER (
        ORDER BY Average_Salary DESC
    ) AS Salary_Rank
FROM (
    SELECT
        job_title_sim AS Job_Category,
        COUNT(*) AS Total_Jobs,
        ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary
    FROM cleaned_job_data_verified
    WHERE Hourly = 0
      AND job_title_sim IS NOT NULL
    GROUP BY job_title_sim
) AS category_salary;

SELECT
    Company_Name,
    Total_Jobs,
    Average_Salary,
    RANK() OVER (
        ORDER BY Average_Salary DESC
    ) AS Salary_Rank
FROM (
    SELECT
        Company_Name,
        COUNT(*) AS Total_Jobs,
        ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary
    FROM cleaned_job_data_verified
    WHERE Hourly = 0
    GROUP BY Company_Name
    HAVING COUNT(*) >= 5
) AS company_salary
ORDER BY Salary_Rank;

SELECT
    Company_Name,
    COUNT(*) AS Total_Jobs,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary,
    MAX(Avg_SalaryK) AS Highest_Salary
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY Company_Name
ORDER BY Total_Jobs DESC
LIMIT 10;

SELECT
    Company_Name,
    COUNT(*) AS Total_Jobs,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY Company_Name
HAVING COUNT(*) >= 5
ORDER BY Average_Rating DESC;

SELECT
    ROUND(
        (
            COUNT(*) * SUM(Rating * Avg_SalaryK)
            - SUM(Rating) * SUM(Avg_SalaryK)
        )
        /
        SQRT(
            (
                COUNT(*) * SUM(Rating * Rating)
                - POW(SUM(Rating), 2)
            )
            *
            (
                COUNT(*) * SUM(Avg_SalaryK * Avg_SalaryK)
                - POW(SUM(Avg_SalaryK), 2)
            )
        ),
        4
    ) AS Rating_Salary_Correlation
FROM cleaned_job_data_verified
WHERE Hourly = 0
  AND Rating IS NOT NULL;
  
  SELECT
    seniority_by_title,
    COUNT(*) AS Total_Jobs,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY seniority_by_title
ORDER BY Average_Salary DESC;

SELECT
    COALESCE(seniority_by_title, 'Not Specified') AS Seniority,
    COUNT(*) AS Total_Jobs,
    SUM(Python) AS Python_Jobs,
    SUM(sql_) AS SQL_Jobs,
    SUM(excel) AS Excel_Jobs
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY seniority_by_title
ORDER BY Total_Jobs DESC;

SELECT
    Size AS Company_Size,
    COUNT(*) AS Total_Jobs,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary,
    MAX(Avg_SalaryK) AS Highest_Salary,
    MIN(Avg_SalaryK) AS Lowest_Salary
FROM cleaned_job_data_verified
WHERE Hourly = 0
GROUP BY Size
ORDER BY Average_Salary DESC;

SELECT
    COUNT(*) AS Total_Annual_Jobs,

    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary,

    MAX(Avg_SalaryK) AS Highest_Salary,

    MIN(Avg_SalaryK) AS Lowest_Salary,

    ROUND(AVG(Rating), 2) AS Average_Company_Rating,

    SUM(Python) AS Python_Required_Jobs,

    SUM(sql_) AS SQL_Required_Jobs,

    SUM(excel) AS Excel_Required_Jobs,

    SUM(CASE
        WHEN seniority_by_title = 'sr' THEN 1
        ELSE 0
    END) AS Senior_Jobs,

    SUM(CASE
        WHEN seniority_by_title = 'jr' THEN 1
        ELSE 0
    END) AS Junior_Jobs

FROM cleaned_job_data_verified
WHERE Hourly = 0;