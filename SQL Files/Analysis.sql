-- SELECT * FROM recruitment_staging;

-- SELECT COUNT(application_id) AS Total_Applicants FROM recruitment_staging;

-- SELECT department, COUNT(application_id) AS Total_Applicants FROM recruitment_staging GROUP BY Department;

-- SELECT Job_Position, COUNT(*) AS Total_Applications
-- FROM recruitment_staging
-- GROUP BY Job_Position
-- ORDER BY Total_Applications DESC
-- LIMIT 1;

-- SELECT Recruitment_Source, COUNT(application_id) AS Total_Applicants FROM recruitment_staging GROUP BY Recruitment_Source ORDER BY Total_Applicants DESC LIMIT 1;

-- SELECT Recruitment_Source, COUNT(Application_Id) AS Total_Hired
-- FROM recruitment_staging
-- WHERE Application_Status = 'Hired'
-- GROUP BY Recruitment_Source
-- ORDER BY Total_Hired DESC;

-- SELECT Department, COUNT(Application_Id) AS Total_Hired
-- FROM recruitment_staging
-- WHERE Application_Status = 'Hired'
-- GROUP BY Department
-- ORDER BY Total_Hired DESC
-- LIMIT 1;

-- SELECT AVG(Experience_Years) AS Avg_Experience
-- FROM recruitment_staging
-- WHERE Application_Status = 'Hired';

-- SELECT 
--     ROUND(
--         COUNT(CASE WHEN Application_Status = 'Hired' THEN 1 END) * 100.0 
--         / COUNT(*), 
--     2) AS Hiring_Conversion_Rate_Pct
-- FROM recruitment_staging;

-- SELECT ROUND(AVG(DATEDIFF(Hire_Date, Application_Date)), 2) AS Avg_Time_To_Hire_Days
-- FROM recruitment_staging
-- WHERE Application_Status = 'Hired'
--   AND Hire_Date IS NOT NULL
--   AND Application_Date IS NOT NULL;