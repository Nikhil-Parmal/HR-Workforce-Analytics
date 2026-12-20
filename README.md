# HR Workforce Analytics | MySQL & Power BI

## Project Overview

The HR Workforce Analytics project focuses on analysing employee data to understand workforce distribution, employee attrition, performance, compensation and career progression.

Using **MySQL 8.0 and Power BI**, this project transforms raw HR data into meaningful business insights to help HR management identify employee retention challenges, evaluate workforce performance and make data-driven decisions.

## Business Objectives

- Analyse overall workforce distribution across departments, locations, grades and employment types.
- Identify major reasons behind employee attrition.
- Investigate departments and employee groups contributing to higher termination counts.
- Analyse employee exits by tenure, job role and location.
- Evaluate employee performance across departments, grades and years.
- Investigate the relationship between performance ratings, merit increments and promotions.
- Develop actionable HR recommendations based on data findings.

## Dataset Overview

The project uses an HR People Analytics dataset containing 9 relational tables.

| Table Name | Description |
|---|---|
| Employees | Employee details, demographics, employment status and hire dates |
| Departments | Department information |
| Jobs | Job titles, grades, departments and pay classifications |
| Locations | Employee work locations |
| Employment History | Employee job movements, location changes and termination records |
| Compensation Changes | Salary changes, merit increments and promotions |
| Performance Reviews | Employee performance ratings and self-assessments |
| Pay Bands | Salary ranges by grade, year and pay basis |
| Survey Responses | Employee engagement and workplace feedback |

**Dataset Summary:**
- Total Employees: 4,404
- Total Records: 29,399
- Total Tables: 9
- Total Columns: 88
- Departments: 13
- Job Roles: 77
- Locations: 6

## Tools & Technologies

- **MySQL 8.0:** Data exploration, validation and business analysis.
- **MySQL Workbench:** SQL query execution and database management.
- **Power BI Desktop:** Interactive dashboard development and data visualization.
- **Power Query:** Data transformation and preparation.
- **DAX:** KPI calculations and analytical measures.
- **Excel:** Supporting data validation and analysis.

## SQL Analysis & Methodology

The project uses the following SQL concepts:

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate Functions (COUNT, SUM, AVG)
- CASE WHEN
- INNER JOIN and LEFT JOIN
- Common Table Expressions (CTEs)
- Subqueries
- Window Functions (ROW_NUMBER, LAG)
- Date Functions (DATEDIFF, TIMESTAMPDIFF)
- Conditional Aggregation

The analysis involved understanding table relationships, validating employee records, investigating historical employment events and comparing performance and compensation records.

# 1. Workforce Overview Analysis

### Business Problem

HR management needed an overall understanding of the company's workforce, including employee status, department distribution, employment types, locations and employee grades.

### Key Findings

- Total Employees: 4,404.
- Active Employees: 1,858 (42.19%).
- Terminated Employees: 2,546 (57.81%).
- Fulfilment was the largest department with 3,258 employees.
- The 25–34 age group was the largest, with 2,107 employees.
- Reno and Columbus were the largest employee locations.

### Business Recommendations

- Monitor workforce distribution across departments.
- Evaluate seasonal and full-time workforce requirements separately.
- Track employee status and departmental workforce composition.

# 2. Employee Attrition Analysis

### Business Problem

The organisation needed to understand why employees were leaving, which departments contributed most to terminations and which employee groups required retention attention.

### Key Findings

**1. Department-wise Terminations**
- Fulfilment recorded 2,026 terminations.
- It contributed 79.58% of all recorded terminations.
- Its cumulative termination share was 62.19%.

**2. Employee Exit Reasons**

| Exit Reason | Employees |
|---|---:|
| Better Opportunity | 659 |
| Personal Reasons | 255 |
| Career Change | 212 |
| Return to School | 180 |
| Compensation | 161 |
| Relocation | 132 |
| Manager or Team | 111 |
| Commute | 98 |

Better Opportunity was the leading recorded voluntary exit reason, accounting for 36.45% of voluntary exits.

**3. Termination Classification**

| Category | Employees |
|---|---:|
| Voluntary Exits | 1,808 |
| Seasonal Assignment Endings | 546 |
| Involuntary Exits | 185 |
| Position Eliminated | 7 |

**4. Grade-wise Better Opportunity Exits**

Within Fulfilment:
- G1: 357 employees (71.98%).
- G2: 98 employees.
- G3: 36 employees.

**5. Tenure-wise Employee Exits**

- 1,151 employees left within 0–6 months.
- 1,587 employees left within their first year.
- 62.33% of recorded terminations occurred within the first year.

**6. Location-wise Investigation**

Within Fulfilment:
- Reno recorded 697 voluntary exits.
- Columbus recorded 658 voluntary exits.
- Better Opportunity represented 37.16% of Reno voluntary exits and 36.02% of Columbus voluntary exits.

**7. Promotion and Compensation Investigation**

- Only 21 out of 496 Fulfilment Better Opportunity employees had recorded promotions.
- G1 Better Opportunity employees showed approximately 1.61% cumulative pay growth.
- Their relative salary-band positions were similar to those of comparable active G1 employees.

**8. Performance and Survey Investigation**

- 84.23% of reviewed Better Opportunity employees had Meets or Above performance ratings.
- Only 75 out of 496 Better Opportunity employees had available survey responses.

### Business Recommendations

- Strengthen first-year onboarding and retention programmes.
- Improve internal career development and promotion opportunities.
- Review compensation competitiveness and salary progression.
- Investigate department-wise and job-role-wise exit patterns.
- Improve employee feedback collection and exit interviews.

# 3. Employee Performance Analysis

### Business Problem

HR needed to evaluate employee performance, identify differences across departments and grades, monitor performance trends and understand whether higher-performing employees received higher merit increments and promotion opportunities.

### Key Findings

**1. Overall Performance Distribution**
- Total Performance Reviews: 5,082.
- Average Performance Rating: 3.21.
- Meets or Above: 4,457 reviews (87.70%).
- Below Meets: 625 reviews (12.30%).

**2. Department-wise Performance**
- Merchandising recorded the highest average rating of 3.48.
- Finance recorded the highest Meets or Above percentage of 93.10%.
- Fulfilment accounted for 2,850 performance reviews.

**3. Grade-wise Performance**
- G7 recorded an average rating of 3.36.
- G5 had the lowest Meets or Above percentage among the larger grade groups, at 84.41%.

**4. Year-wise Performance Trend**

| Year | Average Rating | Meets or Above |
|---|---:|---:|
| 2022 | 3.16 | 87.05% |
| 2023 | 3.21 | 87.46% |
| 2024 | 3.22 | 87.62% |
| 2025 | 3.24 | 88.50% |

Recorded performance ratings showed gradual improvement between 2022 and 2025.

**5. Self Rating vs Actual Performance**
- Employees' average self-ratings were higher than recorded performance ratings across the analysed departments.
- Fulfilment showed a 0.49-point difference.

**6. Performance vs Merit Growth**

| Performance Rating | Annual Growth | Hourly Growth |
|---|---:|---:|
| Does Not Meet | 0.73% | 0.62% |
| Partially Meets | 1.49% | 1.45% |
| Meets | 3.19% | 3.22% |
| Exceeds | 4.42% | 4.44% |
| Far Exceeds | 5.89% | 5.93% |

Higher performance ratings were associated with higher average merit growth.

**7. Performance vs Promotion Opportunities**

| Performance Rating | Promotion Rate |
|---|---:|
| Does Not Meet | 0.00% |
| Partially Meets | 0.00% |
| Meets | 3.10% |
| Exceeds | 19.57% |
| Far Exceeds | 35.62% |

Higher performance ratings were associated with higher observed promotion rates within the following 12 months.

### Business Recommendations

- Continue monitoring employee performance across departments and grades.
- Improve performance feedback and evaluation transparency.
- Maintain transparent performance-linked reward policies.
- Review promotion opportunities and career progression pathways.
- Provide targeted training and development programmes.

# Power BI Dashboards

The project includes three interactive dashboard pages:

### 1. Workforce Overview
- Total Employees
- Active Employees
- Terminated Employees
- Employee Status Distribution
- Employment Type Distribution
- Department-wise Workforce
- Location-wise Workforce
- Age Group Distribution
- Grade-wise Workforce

### 2. Employee Attrition
- Total Terminations
- Voluntary Exits
- Seasonal Assignment Endings
- Involuntary Exits
- Voluntary Exit Percentage
- Termination Type Distribution
- Employee Exit Reasons
- Department-wise Terminations
- Tenure-wise Exits
- Grade-wise Exits
- Location-wise Terminations

### 3. Employee Performance
- Total Performance Reviews
- Employees Reviewed
- Average Performance Rating
- Meets or Above Reviews
- Performance Rating Distribution
- Department-wise Performance
- Grade-wise Performance
- Year-wise Performance Trend
- Self Rating vs Actual Performance
- Performance vs Merit Growth
- Performance vs Promotion Rate

## Key Business Outcomes

This project helped identify several important HR investigation areas:

1. Fulfilment was the largest contributor to recorded employee terminations.
2. Better Opportunity was the leading recorded voluntary exit reason.
3. G1 employees represented the largest group among Fulfilment Better Opportunity exits.
4. Early-tenure employee exits represented a substantial share of recorded terminations.
5. Most recorded performance reviews were Meets or Above.
6. Higher performance ratings were associated with higher merit growth and promotion rates.

## Data Limitations & Considerations

- Cumulative termination shares should not be interpreted as annual attrition rates.
- Recorded exit reasons do not independently establish the exact underlying cause of employee departures.
- Performance review records are different from unique employee counts.
- Salary comparisons must consider annual and hourly pay separately.
- Promotion rates represent observed outcomes, not definitive promotion eligibility or fairness.
- Survey coverage among some employee groups was limited.
- Small sample sizes require cautious interpretation.

## Conclusion

The HR Workforce Analytics project demonstrates how relational HR data can be transformed into meaningful business insights using MySQL and Power BI.

By analysing employee workforce distribution, attrition patterns, performance ratings, compensation changes and promotion history, this project highlights important areas for HR investigation and supports more informed, data-driven workforce decisions.

## Skills Demonstrated

MySQL | SQL | Data Analysis | Data Cleaning | Data Validation | Joins | CTEs | Window Functions | Power BI | DAX | Data Visualization | Business Intelligence | HR Analytics
