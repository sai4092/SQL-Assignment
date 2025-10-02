
--Task 2: Create a script that will populate one of your tables with a random 5000
--people. Out of these 5000, 65% should be girls and 35% should be boys. Out of
--	these 5000, 18% should be between 7 and 12 years old, 27% should be 13 to14,
--20% should be 15-17 and the rest could be any age up to 19 years old.


-- Setting fixed reference date for age calculations (September 27, 2025)
DECLARE @CurrentDate DATE = '2025-09-27';

-- Age Group Boundaries Declarations (omitted for brevity, they remain the same)
DECLARE @DOB_Max_7To12 DATE = DATEADD(year, -7, @CurrentDate);
DECLARE @DOB_Min_7To12 DATE = DATEADD(year, -13, @CurrentDate);
DECLARE @DOB_Max_13To14 DATE = DATEADD(year, -13, @CurrentDate);
DECLARE @DOB_Min_13To14 DATE = DATEADD(year, -15, @CurrentDate);
DECLARE @DOB_Max_15To17 DATE = DATEADD(year, -15, @CurrentDate);
DECLARE @DOB_Min_15To17 DATE = DATEADD(year, -18, @CurrentDate);
DECLARE @DOB_Max_Rest DATE = DATEADD(year, -18, @CurrentDate);
DECLARE @DOB_Min_Rest DATE = DATEADD(year, -20, @CurrentDate);

-- Temporary table to hold the generated data
IF OBJECT_ID('tempdb..#TempCampers') IS NOT NULL DROP TABLE #TempCampers;

CREATE TABLE #TempCampers (
    ID INT PRIMARY KEY,
    gender VARCHAR(10),
    date_of_birth DATE,
    -- Columns to hold calculated name list indices
    NameIndex INT,
    LastNameIndex INT
);

-- Common name lists for randomization
DECLARE @GirlNames TABLE (Name VARCHAR(50), RN INT);
INSERT INTO @GirlNames (Name, RN) VALUES ('Ava', 1), ('Isla', 2), ('Chloe', 3), ('Mia', 4), ('Amelia', 5), ('Harper', 6), ('Evelyn', 7), ('Abigail', 8), ('Lakshmi', 9), ('Sana', 10);
DECLARE @GirlCount INT = (SELECT COUNT(*) FROM @GirlNames);

DECLARE @BoyNames TABLE (Name VARCHAR(50), RN INT);
INSERT INTO @BoyNames (Name, RN) VALUES ('Noah', 1), ('Liam', 2), ('Oliver', 3), ('Elijah', 4), ('Lucas', 5), ('Henry', 6), ('Alexander', 7), ('Ethan', 8), ('Rohan', 9), ('Dev', 10);
DECLARE @BoyCount INT = (SELECT COUNT(*) FROM @BoyNames);

DECLARE @LastNames TABLE (Name VARCHAR(50), RN INT);
INSERT INTO @LastNames (Name, RN) VALUES ('Smith', 1), ('Johnson', 2), ('Williams', 3), ('Brown', 4), ('Jones', 5), ('Garcia', 6), ('Miller', 7), ('Davis', 8), ('Rodriguez', 9), ('Gupta', 10);
DECLARE @LastNameCount INT = (SELECT COUNT(*) FROM @LastNames);


-- 1. Generate 5000 rows with sequential ID, age/gender criteria, and Name Indices
WITH Numbers (SeqID) AS (
    SELECT 1 AS SeqID
    UNION ALL
    SELECT SeqID + 1 FROM Numbers WHERE SeqID < 5000
)
INSERT INTO #TempCampers (ID, gender, date_of_birth, NameIndex, LastNameIndex)
SELECT
    N.SeqID AS ID,
    -- Gender (65% Girls / 35% Boys)
    CASE
        WHEN N.SeqID <= 3250 THEN 'Girl'
        ELSE 'Boy'
    END AS gender,
    -- Date of Birth (Logic remains the same)
    CAST(
        CASE
            WHEN N.SeqID BETWEEN 1 AND 900 THEN DATEADD(day, ABS(CHECKSUM(NEWID())) % (DATEDIFF(day, @DOB_Min_7To12, @DOB_Max_7To12) + 1), @DOB_Min_7To12)
            WHEN N.SeqID BETWEEN 901 AND 2250 THEN DATEADD(day, ABS(CHECKSUM(NEWID())) % (DATEDIFF(day, @DOB_Min_13To14, @DOB_Max_13To14) + 1), @DOB_Min_13To14)
            WHEN N.SeqID BETWEEN 2251 AND 3250 THEN DATEADD(day, ABS(CHECKSUM(NEWID())) % (DATEDIFF(day, @DOB_Min_15To17, @DOB_Max_15To17) + 1), @DOB_Min_15To17)
            ELSE DATEADD(day, ABS(CHECKSUM(NEWID())) % (DATEDIFF(day, @DOB_Min_Rest, @DOB_Max_Rest) + 1), @DOB_Min_Rest)
        END AS DATE
    ) AS date_of_birth,
    -- NEW: Calculate Name Index based on gender partition
    (ROW_NUMBER() OVER (PARTITION BY (CASE WHEN N.SeqID <= 3250 THEN 'Girl' ELSE 'Boy' END) ORDER BY N.SeqID) - 1) % 
        (CASE WHEN N.SeqID <= 3250 THEN @GirlCount ELSE @BoyCount END) + 1 AS NameIndex,
    -- NEW: Calculate Last Name Index
    (ROW_NUMBER() OVER (ORDER BY N.SeqID) - 1) % @LastNameCount + 1 AS LastNameIndex

FROM Numbers N
OPTION (MAXRECURSION 0);

-- 2. Insert the finalized data into the actual Campers (Table 1) table
INSERT INTO Campers (first_name, middle_name, last_name, email, date_of_birth, gender, personal_phone)
SELECT
    -- Look up First Name based on gender and NameIndex
    CASE T.gender
        WHEN 'Girl' THEN GN.Name
        WHEN 'Boy' THEN BN.Name
    END AS first_name,
    -- Randomly include a middle initial (logic remains the same)
    CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 1 THEN CHAR(65 + (ABS(CHECKSUM(NEWID())) % 26)) + '.' ELSE NULL END AS middle_name,
    -- Look up Last Name based on LastNameIndex
    LN.Name AS last_name,
    -- email (Uses T.ID for uniqueness)
    LOWER(
        (CASE T.gender WHEN 'Girl' THEN GN.Name ELSE BN.Name END) 
        + '.' + LN.Name + CAST(T.ID AS VARCHAR) + '@campmail.com'
    ) AS email,
    T.date_of_birth,
    T.gender,
    -- personal_phone (Uses T.ID for uniqueness)
    '555' + RIGHT('0000000' + CAST(T.ID + 1000000 AS VARCHAR), 7) AS personal_phone
FROM
    #TempCampers T
-- Join to Name tables using the calculated indices
LEFT JOIN @GirlNames GN ON T.gender = 'Girl' AND T.NameIndex = GN.RN
LEFT JOIN @BoyNames BN ON T.gender = 'Boy' AND T.NameIndex = BN.RN
JOIN @LastNames LN ON T.LastNameIndex = LN.RN
ORDER BY T.ID;

-- 3. Cleanup
DROP TABLE #TempCampers;

SELECT 'Successfully inserted 5000 randomized records into the Campers table, ensuring all name list values are used.' AS Status;
