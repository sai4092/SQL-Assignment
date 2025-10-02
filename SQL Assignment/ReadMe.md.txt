Summer Camp Database Modeling and Query Assignment
Overview
This repository contains a single SQL script (summer_camp_assignment.sql) that addresses a multi-part assignment for modeling and querying data related to a youth summer camp organization.
The solution models the essential data points (provided in the "orange bubble" image) and includes logic to populate tables with specific demographic data, followed by a query to generate data for a demographic visualization.
Prerequisites
The SQL script is designed to be executed in a standard SQL environment (e.g., PostgreSQL, MySQL, SQL Server, etc.). It uses declared tables (e.g., using CREATE TABLE and INSERT INTO) but does not create a permanent physical database—it is intended to run as a single, self-conta
Assignment Tasks
The script addresses the following three main tasks:
Task 1: Database Model Creation
A three-table database model is created to manage camp and participant data. The core data points for this model are derived from the following requirements:
Here's the visual representation of the core data points to be modeled:

![Demographic Breakdown by Generation](assets/table_chart.png)

Table 1 & 2: Two tables are created using the columns from the orange bubble (First Name, Middle Name, Last Name, Email, Personal Phone, Date of Birth, Gender, Camp Title, Capacity, Start Date, End Date, Price). Each column exists in exactly one of these two tables.
Table 3 (Camp History): A third table is introduced to track participant camp visits, designed specifically to allow querying how many times a particular teenager (e.g., Lakshmi) has visited the camp in the last three years.

Task 2: Table Population
A script populates one of the created tables with 5,000 random participant records, adhering to the following demographic distributions:
Here's the detailed breakdown of the required demographic distribution:
![Demographic Breakdown by Generation](assets/demo_chart.png)
Demographic Percentage Count (of 5000) Source
Gender - Girls 65% 3,250 PDF
Gender - Boys 35% 1,750 PDF
Age Group 1 (7-12) 18% 900 PDF
Age Group 2 (13-14) 27% 1,350 PDF
Age Group 3 (15-17) 20% 1,000 PDF
Age Group 4 (Rest, up to 19) 35% 1,750

Task 3: Chart Data Query
A query is written to output data in a format suitable for drawing a specific demographic chart.
The target chart shows a breakdown of Male and Female percentages across different generations (Gen X, Millennials, Gen Z, Gen Alpha). The query generates the necessary aggregate data to visualize a similar distribution, based on the age/date of birth data present in the populated tables.
Here's an example of the desired chart visualization:
![Demographic Breakdown by Generation](assets/viz_chart.png)
Execution Instructions
To run the assignment, simply execute the summer_camp_assignment.sql script in your preferred SQL environment.
The script will:
Create the three required tables.
Insert 5,000 random records into the main participant table.
Execute the final query (Task 3) and output the results for the chart data.
The output will be the result set of the final query, which provides the summarized demographic data.
-- Example of the expected final output structure (actual values will be based on the inserted data):
| generation_name | gender | percentage |
| :--- | :--- | :--- |
| Gen X | Male | 55 |
| Gen X | Female | 45 |
| Millennials | Male | 46 |
| ... | ... | ... |