--STEP 1 :creating tables and insert some sample records into 3 tables
-- DDL Statement to create the Campers table (Table 1)
IF OBJECT_ID('Campers') IS NOT NULL DROP TABLE Campers;

CREATE TABLE Campers (
    first_name      VARCHAR(50),
    middle_name     VARCHAR(50) NULL, -- Middle name is optional
    last_name       VARCHAR(50),
    email           VARCHAR(100) UNIQUE, -- Assuming email should be unique
    date_of_birth   DATE,
    gender          VARCHAR(10),
    personal_phone  VARCHAR(15) UNIQUE -- Phone number is used as a joining key (contact)
);

-- Confirmation
SELECT 'Campers table created successfully.' AS Status;
 -- DDL Statement to create the Camps table (Table 2)
IF OBJECT_ID('Camps') IS NOT NULL DROP TABLE Camps;

CREATE TABLE Camps (
    camp_title  VARCHAR(100) PRIMARY KEY, -- Used as the joining key to Registrations
    capacity    INT NOT NULL,
    start_date  DATE NOT NULL,
    end_date    DATE NOT NULL,
    price       DECIMAL(10, 2) NOT NULL
);

-- Confirmation
SELECT 'Camps table created successfully.' AS Status;
 -- Insert sample data into the Camps table
INSERT INTO Camps (camp_title, capacity, start_date, end_date, price) VALUES
('Space Explorers 2025', 50, '2025-07-01', '2025-07-14', 850.00),
('Art & Design Workshop 2025', 30, '2025-07-20', '2025-07-27', 400.00),
('Soccer Skills Week 2024', 60, '2024-06-10', '2024-06-14', 300.00),
('Coding Camp Juniors 2023', 40, '2023-08-01', '2023-08-10', 550.00),
('Coding Camp Juniors 2024', 40, '2024-08-01', '2024-08-10', 580.00),
('Nature Discovery 2023', 25, '2023-07-05', '2023-07-12', 450.00);
-- DDL Statement to create the Registrations table (Table 3)
IF OBJECT_ID('Registrations') IS NOT NULL DROP TABLE Registrations;

CREATE TABLE Registrations (
    registration_id INT IDENTITY(1,1) PRIMARY KEY, -- Adding a PK for unique rows
    name        VARCHAR(100),   -- Camper's name (as provided in your columns)
    contact     VARCHAR(15) NOT NULL, -- Camper's personal_phone (used as joining key)
    camp_title  VARCHAR(100) NOT NULL,  -- Camp title (used as joining key)
    
    -- Optional: Enforcing the foreign key logic based on your structure
    FOREIGN KEY (camp_title) REFERENCES Camps(camp_title))
    -- Note: A formal FOREIGN KEY on 'contact' referencing Campers(personal_phone)
    -- is highly recommended but omitted here to strictly follow y…
-- Insert sample data into the Registrations table
INSERT INTO Registrations (name, contact, camp_title) VALUES
('Lakshmi S.', '5551000009', 'Space Explorers 2025'),  -- VISIT 1 (2025)
('Lakshmi S.', '5551000009', 'Coding Camp Juniors 2024'), -- VISIT 2 (2024)
('Lakshmi S.', '5551000009', 'Nature Discovery 2023'), -- VISIT 3 (2023)
('Noah T.', '5551000010', 'Soccer Skills Week 2024'),
('Ava J.', '5551000001', 'Art & Design Workshop 2025');

-- Add one old registration for Lakshmi (requires creating the old camp first)
INSERT INTO Camps (camp_title, capacity, start_date, end_date, price) VALUES
('Old Arts Camp 2022', 20, '2022-05-01', '2022-05-05', 150.00);

INSERT INTO Registrations (name, contact, camp_title) VALUES
('Lakshmi S.', '5551000009', 'Old Arts Camp 2022'); -- VISIT 4 (2022 - Excluded by query)


-- DDL Statement to create the Campers table (Table 1)
IF OBJECT_ID('Campers') IS NOT NULL DROP TABLE Campers;

CREATE TABLE Campers (
    first_name      VARCHAR(50),
    middle_name     VARCHAR(50) NULL, -- Middle name is optional
    last_name       VARCHAR(50),
    email           VARCHAR(100) UNIQUE, -- Assuming email should be unique
    date_of_birth   DATE,
    gender          VARCHAR(10),
    personal_phone  VARCHAR(15) UNIQUE -- Phone number is used as a joining key (contact)
);
-- Confirmation
SELECT 'Campers table created successfully.' AS Status;
select distinct count(*) from Campers
