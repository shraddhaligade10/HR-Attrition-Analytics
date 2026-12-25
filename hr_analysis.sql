CREATE DATABASE hr_project;
USE hr_project;

SELECT COUNT(*) FROM hr;
SELECT * FROM hr LIMIT 5;


SELECT COUNT(*) AS total,
       SUM(Attrition='Yes') AS left_count,
       ROUND(100*SUM(Attrition='Yes')/COUNT(*),1) AS attrition_rate
FROM hr;


SELECT Department, COUNT(*) AS total,
       ROUND(100*SUM(Attrition='Yes')/COUNT(*),1) AS attrition_rate
FROM hr
GROUP BY Department
ORDER BY attrition_rate DESC;

SELECT Attrition, ROUND(AVG(MonthlyIncome)) AS avg_salary
FROM hr
GROUP BY Attrition;





