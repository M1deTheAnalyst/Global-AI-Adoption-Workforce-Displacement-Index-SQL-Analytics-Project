# Global AI Adoption & Workforce Displacement Index SQL Analytics Project

An end-to-end SQL analytics project built on a star-schema data warehouse to analyse global AI adoption, workforce displacement risk, and productivity impact across countries, industries, and skill categories.

## 📋 Table of Contents
- [Project Overview](#project-overview)
- [Database Schema](#database-schema)
- [Data Quality Checks](#data-quality-checks)
- [Analytical Questions Answered](#analytical-questions-answered)
- [Insight Summary](#insight-summary)
- [Key Metrics](#key-metrics)
- [How to Use](#how-to-use)
- [Technologies Used](#technologies-used)
- [Project Structure](#project-structure)

## Project Overview

This project models and analyses the global impact of AI adoption on the workforce using a star schema — a classic data warehousing pattern that separates transactional facts from descriptive dimensions. The SQL file covers:

- **Schema Design**: dimension and fact table creation with appropriate primary and foreign keys
- **Data Quality Checks**: null audits and duplicate-key checks across every table
- **Analytical Queries**: 15 purpose-built queries answering real questions about AI adoption, employment impact, productivity, displacement risk, reskilling investment, and skill category exposure

The project is structured around a central business question: **How is AI adoption reshaping the global workforce — and which countries, industries, and skill categories face the greatest opportunity or risk?**

## Database Schema

The schema follows a star schema pattern with one central fact table and four dimension tables.

<img width="1106" height="1083" alt="Data Model" src="https://github.com/user-attachments/assets/caa5853e-65db-4ade-946f-930a99c95999" />

### Dimension Tables

**dim_country**
Stores descriptive and economic attributes for each country.

```sql
CREATE TABLE dim_country (
    country_id INTEGER PRIMARY KEY,
    country_code VARCHAR,
    country_name VARCHAR,
    region VARCHAR,
    development_tier VARCHAR,
    gdp_per_capita_usd DECIMAL,
    digital_infrastructure_score DECIMAL,
    ai_policy_maturity VARCHAR,
    internet_penetration_pct DECIMAL,
    stem_graduates_per_100k DECIMAL
);
```

| Column | Type | Description |
|---|---|---|
| country_id | INTEGER | Primary key |
| country_code | VARCHAR | ISO-style country code |
| country_name | VARCHAR | Name of the country |
| region | VARCHAR | Geographic region |
| development_tier | VARCHAR | Economic classification (e.g. Developed, Emerging) |
| gdp_per_capita_usd | DECIMAL | GDP per capita in USD |
| digital_infrastructure_score | DECIMAL | Composite digital infrastructure rating |
| ai_policy_maturity | VARCHAR | Maturity level of national AI policy |
| internet_penetration_pct | DECIMAL | Percentage of population with internet access |
| stem_graduates_per_100k | DECIMAL | STEM graduates per 100,000 population |

**dim_date**
Stores the date hierarchy used for time-based aggregations.

```sql
CREATE TABLE dim_date (
    date_id INTEGER PRIMARY KEY,
    year INTEGER,
    quarter INTEGER,
    year_quarter_label VARCHAR,
    period_start_date DATE,
    is_pandemic_period BOOLEAN,
    generative_ai_era BOOLEAN
);
```

| Column | Type | Description |
|---|---|---|
| date_id | INTEGER | Primary key |
| year | INTEGER | Calendar year |
| quarter | INTEGER | Quarter number (1–4) |
| year_quarter_label | VARCHAR | Combined year-quarter label |
| period_start_date | DATE | Start date of the period |
| is_pandemic_period | BOOLEAN | Whether the period falls within the pandemic era |
| generative_ai_era | BOOLEAN | Whether the period falls within the generative AI era |

**dim_industry**
Holds industry-level classification and AI exposure attributes.

```sql
CREATE TABLE dim_industry (
    industry_id INTEGER PRIMARY KEY,
    industry_name VARCHAR,
    industry_sector VARCHAR,
    automation_susceptibility DECIMAL,
    avg_ai_investment_pct_revenue DECIMAL,
    ai_adoption_stage VARCHAR,
    global_workforce_millions DECIMAL,
    primary_ai_use_case VARCHAR
);
```

| Column | Type | Description |
|---|---|---|
| industry_id | INTEGER | Primary key |
| industry_name | VARCHAR | Name of the industry |
| industry_sector | VARCHAR | Broader sector classification |
| automation_susceptibility | DECIMAL | Susceptibility of the industry to automation |
| avg_ai_investment_pct_revenue | DECIMAL | Average AI investment as % of revenue |
| ai_adoption_stage | VARCHAR | Maturity stage of AI adoption |
| global_workforce_millions | DECIMAL | Global workforce size (millions) |
| primary_ai_use_case | VARCHAR | Dominant AI use case in the industry |

**dim_skill_category**
Describes worker skill categories and their exposure to AI replacement or augmentation.

```sql
CREATE TABLE dim_skill_category (
    skill_category_id INTEGER PRIMARY KEY,
    skill_category_name VARCHAR,
    skill_category_code VARCHAR,
    ai_replaceability_score DECIMAL,
    ai_augmentation_potential DECIMAL,
    median_reskilling_duration_months DECIMAL,
    typical_education_level VARCHAR,
    global_worker_share_pct DECIMAL
);
```

| Column | Type | Description |
|---|---|---|
| skill_category_id | INTEGER | Primary key |
| skill_category_name | VARCHAR | Name of the skill category |
| skill_category_code | VARCHAR | Short code identifier |
| ai_replaceability_score | DECIMAL | Score representing AI replacement risk |
| ai_augmentation_potential | DECIMAL | Score representing AI augmentation potential |
| median_reskilling_duration_months | DECIMAL | Median months required to reskill |
| typical_education_level | VARCHAR | Typical education level for the category |
| global_worker_share_pct | DECIMAL | Share of the global workforce in this category |

### Fact Table

**fact_workforce_ai_index**
The central transactional table recording AI adoption and workforce impact metrics.

```sql
CREATE TABLE fact_workforce_ai_index (
    index_id INTEGER PRIMARY KEY,
    country_id INTEGER,
    industry_id INTEGER,
    skill_category_id INTEGER,
    date_id INTEGER,
    ai_adoption_rate DECIMAL,
    productivity_impact_score DECIMAL,
    displacement_risk_index DECIMAL,
    jobs_displaced_count INTEGER,
    jobs_created_count INTEGER,
    reskilling_investment_usd DECIMAL,
    avg_wage_change_pct DECIMAL,
    ai_tool_usage_hours_per_week DECIMAL,
    workforce_size INTEGER,
    data_confidence_score DECIMAL,

    FOREIGN KEY (country_id) REFERENCES dim_country(country_id),
    FOREIGN KEY (industry_id) REFERENCES dim_industry(industry_id),
    FOREIGN KEY (skill_category_id) REFERENCES dim_skill_category(skill_category_id),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id)
);
```

| Column | Type | Description |
|---|---|---|
| index_id | INTEGER | Primary key |
| country_id | INTEGER | FK → dim_country |
| industry_id | INTEGER | FK → dim_industry |
| skill_category_id | INTEGER | FK → dim_skill_category |
| date_id | INTEGER | FK → dim_date |
| ai_adoption_rate | DECIMAL | AI adoption rate for the segment |
| productivity_impact_score | DECIMAL | Productivity impact attributed to AI |
| displacement_risk_index | DECIMAL | Index representing job displacement risk |
| jobs_displaced_count | INTEGER | Number of jobs displaced |
| jobs_created_count | INTEGER | Number of jobs created |
| reskilling_investment_usd | DECIMAL | Investment in reskilling (USD) |
| avg_wage_change_pct | DECIMAL | Average wage change (%) |
| ai_tool_usage_hours_per_week | DECIMAL | Average weekly hours of AI tool usage |
| workforce_size | INTEGER | Workforce size for the segment |
| data_confidence_score | DECIMAL | Confidence score for the underlying data |

## Data Quality Checks

Before analysis, the project runs systematic checks across all five tables:

- **Null audits**: every column in `dim_country`, `dim_date`, `dim_industry`, `dim_skill_category`, and `fact_workforce_ai_index` is checked for missing values using `COUNT(*) - COUNT(column)` patterns.
- **Duplicate key checks**: primary keys and natural keys (e.g. `country_name`, `industry_name`, `skill_category_name`) are checked for duplication using `GROUP BY ... HAVING COUNT(*) > 1`.
- **Composite key integrity**: the fact table is checked for duplicate combinations of `country_id`, `industry_id`, `skill_category_id`, and `date_id` to confirm grain integrity.

These checks confirm the dataset is clean and ready for aggregation, with an overall average data confidence score of **0.80**.

## Analytical Questions Answered

The project addresses 10 core business questions across five analytical themes.

### Overall Performance

**What are the headline AI adoption and workforce KPIs across the entire dataset?**
```sql
SELECT
    ROUND(AVG(ai_adoption_rate), 2) AS average_ai_adoption_rate,
    ROUND(AVG(ai_tool_usage_hours_per_week), 2) AS average_ai_tool_usage
FROM fact_workforce_ai_index;
```

**What is the net employment impact of AI adoption?**
```sql
SELECT
    TO_CHAR(SUM(jobs_created_count), 'FM999,999') AS total_jobs_created,
    TO_CHAR(SUM(jobs_displaced_count), 'FM999,999') AS total_jobs_displaced,
    TO_CHAR(SUM(jobs_created_count) - SUM(jobs_displaced_count), 'FM999,999') AS net_employment_impact
FROM fact_workforce_ai_index;
```

**What are the average displacement risk and productivity impact scores?**
```sql
SELECT
    ROUND(AVG(displacement_risk_index), 2) AS average_displacement_risk,
    ROUND(AVG(productivity_impact_score), 2) AS average_productivity_score
FROM fact_workforce_ai_index;
```

### Time Trends

**How has AI adoption changed over time?**
```sql
WITH adoption_trend AS (
    SELECT
        d.year,
        d.quarter,
        ROUND(AVG(f.ai_adoption_rate), 2) AS avg_ai_adoption
    FROM fact_workforce_ai_index AS f
    JOIN dim_date AS d ON f.date_id = d.date_id
    GROUP BY d.year, d.quarter
)
SELECT * FROM adoption_trend
ORDER BY year, quarter;
```

**How has job creation and displacement changed over time?**
```sql
WITH employment_trend AS (
    SELECT
        d.year,
        d.quarter,
        SUM(f.jobs_created_count) AS jobs_created,
        SUM(f.jobs_displaced_count) AS jobs_displaced
    FROM fact_workforce_ai_index AS f
    JOIN dim_date AS d ON f.date_id = d.date_id
    GROUP BY d.year, d.quarter
)
SELECT * FROM employment_trend
ORDER BY year, quarter;
```

### Country & Development Tier Analysis

**Which countries have the highest AI adoption rates?**
```sql
WITH country_adoption AS (
    SELECT
        c.country_name,
        ROUND(AVG(f.ai_adoption_rate), 2) AS avg_adoption
    FROM fact_workforce_ai_index AS f
    JOIN dim_country AS c ON f.country_id = c.country_id
    GROUP BY c.country_name
)
SELECT * FROM country_adoption
ORDER BY avg_adoption DESC
LIMIT 10;
```

**How does AI adoption differ by development tier?**
```sql
WITH adoption_segment AS (
    SELECT
        c.development_tier,
        ROUND(AVG(f.ai_adoption_rate), 2) AS avg_adoption
    FROM fact_workforce_ai_index AS f
    JOIN dim_country AS c ON f.country_id = c.country_id
    GROUP BY c.development_tier
)
SELECT * FROM adoption_segment
ORDER BY avg_adoption DESC;
```

**Which countries and industries have the highest displacement risks?**
```sql
WITH risk AS (
    SELECT
        c.country_name,
        i.industry_name,
        ROUND(AVG(f.displacement_risk_index), 2) AS displacement_risk
    FROM fact_workforce_ai_index AS f
    JOIN dim_country AS c ON f.country_id = c.country_id
    JOIN dim_industry AS i ON f.industry_id = i.industry_id
    GROUP BY c.country_name, i.industry_name
)
SELECT * FROM risk
ORDER BY displacement_risk DESC;
```

### Industry Analysis

**How does productivity differ between industries?**
```sql
WITH productivity AS (
    SELECT
        i.industry_name,
        ROUND(AVG(f.productivity_impact_score), 2) AS productivity
    FROM fact_workforce_ai_index AS f
    JOIN dim_industry AS i ON f.industry_id = i.industry_id
    GROUP BY i.industry_name
)
SELECT * FROM productivity
ORDER BY productivity DESC;
```

**Which industries contribute the most to AI-driven job creation?**
```sql
WITH jobs_created AS (
    SELECT
        i.industry_name,
        TO_CHAR(SUM(f.jobs_created_count), 'FM999,999,999') AS total_jobs_created
    FROM fact_workforce_ai_index AS f
    JOIN dim_industry AS i ON f.industry_id = i.industry_id
    GROUP BY i.industry_name
)
SELECT * FROM jobs_created
ORDER BY total_jobs_created DESC;
```

**How is reskilling investment distributed across industries?**
```sql
WITH investment_distributed AS (
    SELECT
        i.industry_name,
        TO_CHAR(SUM(f.reskilling_investment_usd), 'FM$999,999,999') AS investment
    FROM fact_workforce_ai_index AS f
    JOIN dim_industry AS i ON f.industry_id = i.industry_id
    GROUP BY i.industry_name
)
SELECT * FROM investment_distributed
ORDER BY investment DESC;
```

### Skill Category Analysis

**How are workers distributed across skill categories?**
```sql
SELECT
    skill_category_name,
    global_worker_share_pct
FROM dim_skill_category
ORDER BY global_worker_share_pct DESC;
```

**Which skill categories have the highest AI replacement scores?**
```sql
SELECT
    skill_category_name,
    ai_replaceability_score
FROM dim_skill_category
ORDER BY ai_replaceability_score DESC
LIMIT 20;
```

## Insight Summary

Key findings drawn from the executed queries:

- **AI adoption is accelerating overall, but plateauing recently:** Average adoption rose from ~19% in Q1 2021 to a peak of 45.70% in Q1 2024, before dipping to 33–40% through the rest of 2024 suggesting adoption growth is maturing after the early generative AI surge rather than climbing indefinitely.
  
- **Job displacement currently outpaces job creation:** Across the full dataset, 586,785 jobs were displaced versus 296,355 created, a net loss of 290,430 jobs indicating AI's disruptive effects are, on balance, outweighing its job-creation effects at this stage.
  
- **Adoption leaders are diverse, not concentrated in traditional tech hubs:** Italy (44.69%), Singapore (37.59%), and India (36.83%) lead AI adoption showing adoption is being driven as much by policy and workforce readiness as by raw digital infrastructure.
  
- **Developed and emerging markets are adopting AI at nearly the same rate:** Developed markets average 30.98% adoption versus 30.22% for emerging markets a narrow 0.76-point gap suggesting AI adoption is not simply a function of economic development tier.
  
- **Productivity gains are highest in traditionally lower-tech sectors:** Government & Public Sector (6.47), Food & Beverage (6.36), and Agriculture (6.01) top the productivity impact ranking, ahead of Information Technology (5.22) implying AI may be delivering outsized relative gains where digital maturity was previously low.
  
- **Manual and administrative skill categories face the greatest AI replacement risk:** Manual Skilled Trades tops the replaceability ranking at 79.6, far above Cognitive & Analytical work at 20.9 reinforcing that routine, procedural skills remain most exposed to automation.
  
- **Investment in reskilling is heavily concentrated in Information Technology:** IT alone accounts for $10.1M in reskilling investment, roughly double the next-highest industry (Pharmaceuticals at $4.3M) a potential imbalance given that job creation from AI is actually highest in Transportation & Logistics and Financial Services.
  
- **Displacement risk hotspots are led by consumer-facing sectors:** Italy/Food & Beverage (10.00), Mexico/Information Technology (9.83), and Nigeria/Retail & E-commerce (9.54) show the highest combined country-industry displacement risk, pointing to specific geographies where targeted workforce policy intervention may be most urgent.
  
- **Managerial & Strategic roles make up the largest share of the global workforce (24%):** while also carrying comparatively low AI replaceability (29.1) positioning this group as relatively insulated compared to Manual Skilled Trades, which represent a smaller worker share (7.2%) but the highest replacement risk.
  
- **Data quality is solid but not exhaustive.** An average data confidence score of 0.80 indicates the underlying dataset is reasonably reliable, though findings particularly at the country-industry intersection level should be interpreted with some caution.

## Key Metrics

The following calculated metrics appear consistently throughout the analysis:

| Metric | Calculation |
|---|---|
| Average AI Adoption Rate | AVG(ai_adoption_rate) |
| Average AI Tool Usage | AVG(ai_tool_usage_hours_per_week) |
| Total Jobs Created | SUM(jobs_created_count) |
| Total Jobs Displaced | SUM(jobs_displaced_count) |
| Net Employment Impact | Total Jobs Created − Total Jobs Displaced |
| Average Displacement Risk | AVG(displacement_risk_index) |
| Average Productivity Score | AVG(productivity_impact_score) |
| Total Reskilling Investment | SUM(reskilling_investment_usd) |
| Average Wage Change % | AVG(avg_wage_change_pct) |
| Average Data Confidence | AVG(data_confidence_score) |

## How to Use

### Prerequisites
A SQL database compatible with standard SQL syntax (PostgreSQL recommended, as the script uses PostgreSQL functions such as `TO_CHAR`).

### Steps

1. **Clone the repository**
```bash
git clone https://github.com/M1deTheAnalyst/Global-AI-Adoption-Workforce-Displacement-Index-SQL-Analytics-Project.git
```

2. **Create a new database**
```sql
CREATE DATABASE ai_workforce_analytics;
```

3. **Run the SQL script**
```bash
psql -U your_username -d ai_workforce_analytics -f "Analysis_Queries.sql"
```
Or open the file in your preferred SQL client (e.g. DBeaver, pgAdmin, TablePlus) and execute it.

4. **Load your data**
Populate the dimension tables first (`dim_country`, `dim_date`, `dim_industry`, `dim_skill_category`), then load `fact_workforce_ai_index`. Foreign key constraints must be satisfied — load dimensions before facts.

5. **Run the analysis**
```sql
-- Example: Overall AI adoption KPIs
SELECT
    ROUND(AVG(ai_adoption_rate), 2) AS average_ai_adoption_rate,
    ROUND(AVG(ai_tool_usage_hours_per_week), 2) AS average_ai_tool_usage
FROM fact_workforce_ai_index;

-- Example: AI adoption trend over time
SELECT d.year, d.quarter, ROUND(AVG(f.ai_adoption_rate), 2) AS avg_ai_adoption
FROM fact_workforce_ai_index f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.year, d.quarter
ORDER BY d.year, d.quarter;

-- Example: Top countries by AI adoption
SELECT c.country_name, ROUND(AVG(f.ai_adoption_rate), 2) AS avg_adoption
FROM fact_workforce_ai_index f
JOIN dim_country c ON f.country_id = c.country_id
GROUP BY c.country_name
ORDER BY avg_adoption DESC
LIMIT 10;
```

## Technologies Used

- **SQL (PostgreSQL)**: schema design, data quality checks, and all analytical logic
- **Star Schema**: data warehousing design pattern for efficient querying
- **Aggregate Functions**: `SUM`, `AVG`, `ROUND` for KPI computation
- **Common Table Expressions (CTEs)**: `WITH` clauses used throughout for readable, modular analysis
- **String Formatting**: `TO_CHAR` with number and currency masks for readable output

## Project Structure

```
global-ai-adoption-workforce-displacement-index/
│
├── Analysis_Queries.sql   # Main SQL file (schema + data quality checks + analysis queries)
├── Dataset                # Source data files
├── Data Dictonary
└── README.md              # Project documentation
```
---

## Potential Extensions 
- Connect to a BI tool (Power BI, Tableau, Metabase) using the queries as data sources
- Add a dim_ai_policy dimension to track specific national AI regulation events over time
- Build a stored procedure or scheduled job to automate quarterly adoption reporting
  
---

## Author

**M1deTheAnalyst**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0077B5?style=for-the-badge&logo=linkedin)](https://www.linkedin.com/in/m1detheanalyst)
[![X](https://img.shields.io/badge/X-Follow-000000?style=for-the-badge&logo=twitter&logoColor=white)](https://x.com/M1deTheAnalyst)
[![GitHub](https://img.shields.io/badge/GitHub-Profile-181717?style=for-the-badge&logo=github)](https://github.com/M1deTheAnalyst)

Built as a SQL data analytics project to demonstrate end-to-end data warehouse design and workforce/AI business intelligence querying in a global labor market context

---
