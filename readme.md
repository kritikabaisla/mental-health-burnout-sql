Mental Health Burnout Analysis (SQL Project)

Project Overview

This project analyzes mental health burnout in the tech industry using SQL.
The dataset is sourced from Kaggle and includes factors like job roles, stress levels, productivity, work type, and demographics.

This project focuses on applying intermediate-level SQL skills to solve real-world business problems.

---

 Dataset

- Source: Kaggle
- File: "https://www.kaggle.com/datasets/khushikyad001/mental-health-and-burnout-in-the-workplace/data
- Domain: Tech Industry Mental Health

---

Tools Used

- SQL (MySQL)
- MySQL Workbench
- Visual Studio Code
- GitHub

---

 Data Cleaning

- Removed duplicate records
- Handled missing/null values
- Ensured consistency in categorical columns

---

 Exploratory Data Analysis

- Explored dataset structure
- Identified patterns and trends

---

 Business Questions Solved

1. Which job roles experience the highest burnout?
2. How does stress level impact productivity?
3. Does working hours affect burnout?
4. Do remote workers experience less stress?
5. Which age group is most affected by burnout?
6. What is the relationship between job satisfaction and burnout?
7. Which job roles have both high burnout and high stress?
8. Top 10 most burned-out employees
9. Burnout distribution (Low, Medium, High)
10. Which employees are at highest burnout risk within each job role?

---

 Sample Queries

 1. Job Roles with Highest Burnout

SELECT job_role, AVG(burnout_level) AS avg_burnout
FROM burnout_data
GROUP BY job_role
ORDER BY avg_burnout DESC;

Insight: Identifies roles with the highest burnout levels.

---

 2. Stress vs Productivity

SELECT stress_level, AVG(productivity) AS avg_productivity
FROM burnout_data
GROUP BY stress_level;

Insight: Shows how increasing stress negatively impacts productivity.

---

 3. Remote Work vs Stress

SELECT work_type, AVG(stress_level) AS avg_stress
FROM burnout_data
GROUP BY work_type;

Insight: Compares stress levels between remote and on-site workers.

---

 4. Burnout Distribution

SELECT burnout_category, COUNT(*) AS total_employees
FROM burnout_data
GROUP BY burnout_category;

Insight: Displays how burnout is distributed across categories.

---

 5. Top 10 Most Burned-Out Employees

SELECT employee_id, burnout_level
FROM burnout_data
ORDER BY burnout_level DESC
LIMIT 10;

Insight: Identifies employees with the highest burnout risk.

---

 Key Insights

- Certain job roles are more prone to burnout
- Higher stress levels reduce productivity
- Long working hours increase burnout risk
- Remote work has varying effects on stress
- Lower job satisfaction correlates with higher burnout

---

Conclusion

This project demonstrates how SQL can be used to clean, analyze, and extract insights from real-world datasets.
The findings can help organizations improve employee well-being and reduce burnout risks.

---
