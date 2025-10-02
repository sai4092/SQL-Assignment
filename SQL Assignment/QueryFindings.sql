

--Task 1: how many times a teenager Lakshmi visited the camp in last 3 years.
SELECT
count(*) as visit_count FROM
    Registrations T3  -- Table 3: The bridge table
JOIN
    Camps T2 ON T3.camp_title = T2.camp_title
JOIN
    Campers T1 ON T3.contact = T1.personal_phone
WHERE
    T1.first_name like 'Lakshmi%'
    AND T2.start_date >= DATEADD(year, -3, GETDATE());



-- Task 3: Write a query that can output data in a format so that following chart can be drawn. The number in the chart are indicative
--Set the cutoff year for Gen Z/Gen Alpha boundary (using 2013)
DECLARE @GenAlphaCutoffYear INT = 2013;
DECLARE @GenzcutoffYear INT =2000;
DECLARE @MillenialscufoffYear INT=1980;

WITH CampersGeneration AS (
    -- Step 1: Assign each camper to a generation based on birth year
    SELECT
        C.gender,
        CASE
            -- Gen Alpha: Born in 2013 or later (ages 7-12 in 2025)
            WHEN YEAR(C.date_of_birth) >= @GenAlphaCutoffYear THEN 'Gen Alpha'
            -- Gen Z: Born before 2013 (ages 13-19 in 2025)
            WHEN YEAR(C.date_of_birth) < @GenAlphaCutoffYear AND YEAR(C.date_of_birth)>@GenzcutoffYear THEN 'Gen Z'
			WHEN YEAR(C.date_of_birth) < @GenzcutoffYear AND YEAR(C.date_of_birth)>@MillenialscufoffYear THEN 'Millenials'



            ELSE 'Gen X' -- Should not happen with the specified age data
        END AS Generation
    FROM
        Campers C
)
, CalculatedGenerations as(
SELECT
    CG.Generation,
    -- Count total campers in this generation
    CAST(COUNT(*) AS DECIMAL(10, 2)) AS TotalCampers,

    -- Step 2: Calculate Male Percentage
    CAST(SUM(CASE WHEN CG.gender = 'Boy' THEN 1 ELSE 0 END) AS DECIMAL(10, 2)) * 100.0 / COUNT(*) AS Male_Percentage,

    -- Step 3: Calculate Female Percentage
    CAST(SUM(CASE WHEN CG.gender = 'Girl' THEN 1 ELSE 0 END) AS DECIMAL(10, 2)) * 100.0 / COUNT(*) AS Female_Percentage
FROM
    CampersGeneration CG

GROUP BY
    CG.Generation
	)
select * from CalculatedGenerations

UNION ALL
-- Placeholder for Millennials (Born 1981-1996)
SELECT 
    'Millennials' AS Generation, 
    0 AS TotalCampers, 
    0.00 AS Male_Percentage, 
    0.00 AS Female_Percentage

UNION ALL

-- Placeholder for Gen X (Born 1965-1980)
SELECT 
    'Gen X' AS Generation, 
    0 AS TotalCampers, 
    0.00 AS Male_Percentage, 
    0.00 AS Female_Percentage-- Order Alpha before Z for charting usually, or simply by name
