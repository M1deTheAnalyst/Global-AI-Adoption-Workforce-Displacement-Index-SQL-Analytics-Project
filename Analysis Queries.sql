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

CREATE TABLE dim_date (
    date_id INTEGER PRIMARY KEY,
    year INTEGER,
    quarter INTEGER,
    year_quarter_label VARCHAR,
    period_start_date DATE,
    is_pandemic_period BOOLEAN,
    generative_ai_era BOOLEAN
);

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

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) - COUNT(country_id) AS country_id_nulls,
    COUNT(*) - COUNT(country_code) AS country_code_nulls,
    COUNT(*) - COUNT(country_name) AS country_name_nulls,
    COUNT(*) - COUNT(region) AS region_nulls,
    COUNT(*) - COUNT(development_tier) AS development_tier_nulls,
    COUNT(*) - COUNT(gdp_per_capita_usd) AS gdp_per_capita_nulls,
    COUNT(*) - COUNT(digital_infrastructure_score) AS digital_infrastructure_score_nulls,
    COUNT(*) - COUNT(ai_policy_maturity) AS ai_policy_maturity_nulls,
    COUNT(*) - COUNT(internet_penetration_pct) AS internet_penetration_nulls,
    COUNT(*) - COUNT(stem_graduates_per_100k) AS stem_graduates_nulls
FROM dim_country;

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) - COUNT(date_id) AS date_id_nulls,
    COUNT(*) - COUNT(year) AS year_nulls,
    COUNT(*) - COUNT(quarter) AS quarter_nulls,
    COUNT(*) - COUNT(year_quarter_label) AS year_quarter_label_nulls,
    COUNT(*) - COUNT(period_start_date) AS period_start_date_nulls,
    COUNT(*) - COUNT(is_pandemic_period) AS is_pandemic_period_nulls,
    COUNT(*) - COUNT(generative_ai_era) AS generative_ai_era_nulls
FROM dim_date;

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) - COUNT(industry_id) AS industry_id_nulls,
    COUNT(*) - COUNT(industry_name) AS industry_name_nulls,
    COUNT(*) - COUNT(industry_sector) AS industry_sector_nulls,
    COUNT(*) - COUNT(automation_susceptibility) AS automation_susceptibility_nulls,
    COUNT(*) - COUNT(avg_ai_investment_pct_revenue) AS avg_ai_investment_pct_revenue_nulls,
    COUNT(*) - COUNT(ai_adoption_stage) AS ai_adoption_stage_nulls,
    COUNT(*) - COUNT(global_workforce_millions) AS global_workforce_millions_nulls,
    COUNT(*) - COUNT(primary_ai_use_case) AS primary_ai_use_case_nulls
FROM dim_industry;

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) - COUNT(skill_category_id) AS skill_category_id_nulls,
    COUNT(*) - COUNT(skill_category_name) AS skill_category_name_nulls,
    COUNT(*) - COUNT(skill_category_code) AS skill_category_code_nulls,
    COUNT(*) - COUNT(ai_replaceability_score) AS ai_replaceability_score_nulls,
    COUNT(*) - COUNT(ai_augmentation_potential) AS ai_augmentation_potential_nulls,
    COUNT(*) - COUNT(median_reskilling_duration_months) AS median_reskilling_duration_months_nulls,
    COUNT(*) - COUNT(typical_education_level) AS typical_education_level_nulls,
    COUNT(*) - COUNT(global_worker_share_pct) AS global_worker_share_pct_nulls
FROM dim_skill_category;

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) - COUNT(index_id) AS index_id_nulls,
    COUNT(*) - COUNT(country_id) AS country_id_nulls,
    COUNT(*) - COUNT(industry_id) AS industry_id_nulls,
    COUNT(*) - COUNT(skill_category_id) AS skill_category_id_nulls,
    COUNT(*) - COUNT(date_id) AS date_id_nulls,
    COUNT(*) - COUNT(ai_adoption_rate) AS ai_adoption_rate_nulls,
    COUNT(*) - COUNT(productivity_impact_score) AS productivity_impact_score_nulls,
    COUNT(*) - COUNT(displacement_risk_index) AS displacement_risk_index_nulls,
    COUNT(*) - COUNT(jobs_displaced_count) AS jobs_displaced_count_nulls,
    COUNT(*) - COUNT(jobs_created_count) AS jobs_created_count_nulls,
    COUNT(*) - COUNT(reskilling_investment_usd) AS reskilling_investment_usd_nulls,
    COUNT(*) - COUNT(avg_wage_change_pct) AS avg_wage_change_pct_nulls,
    COUNT(*) - COUNT(ai_tool_usage_hours_per_week) AS ai_tool_usage_hours_per_week_nulls,
    COUNT(*) - COUNT(workforce_size) AS workforce_size_nulls,
    COUNT(*) - COUNT(data_confidence_score) AS data_confidence_score_nulls
FROM fact_workforce_ai_index;

SELECT
    country_id,
    COUNT(*) AS duplicate_count
FROM dim_country
GROUP BY country_id
HAVING COUNT(*) > 1;

SELECT
    country_name,
    COUNT(*) AS duplicate_count
FROM dim_country
GROUP BY country_name
HAVING COUNT(*) > 1;

SELECT
    industry_id,
    COUNT(*) AS duplicate_count
FROM dim_industry
GROUP BY industry_id
HAVING COUNT(*) > 1;

SELECT
    industry_name,
    COUNT(*) AS duplicate_count
FROM dim_industry
GROUP BY industry_name
HAVING COUNT(*) > 1;

SELECT
    skill_category_id,
    COUNT(*) AS duplicate_count
FROM dim_skill_category
GROUP BY skill_category_id
HAVING COUNT(*) > 1;

SELECT
    skill_category_name,
    COUNT(*) AS duplicate_count
FROM dim_skill_category
GROUP BY skill_category_name
HAVING COUNT(*) > 1;

SELECT
    country_id,
    industry_id,
    skill_category_id,
    date_id,
    COUNT(*) AS duplicate_count
FROM fact_workforce_ai_index
GROUP BY
    country_id,
    industry_id,
    skill_category_id,
    date_id
HAVING COUNT(*) > 1;

--- AI Adoption metrices 
SELECT
    ROUND(AVG(ai_adoption_rate), 2) AS average_ai_adoption_rate,
    ROUND(AVG(ai_tool_usage_hours_per_week), 2) AS average_ai_tool_usage
FROM fact_workforce_ai_index;

--- Employment Impact Metrices
SELECT
    TO_CHAR(SUM(jobs_created_count), 'FM999,999') AS total_jobs_created,
    TO_CHAR(SUM(jobs_displaced_count), 'FM999,999') AS total_jobs_displaced,
    TO_CHAR(SUM(jobs_created_count) - SUM(jobs_displaced_count),'FM999,999') AS net_employment_impact
FROM fact_workforce_ai_index;

--- Workforce and Productivity Metrices 
SELECT
    ROUND(AVG(displacement_risk_index), 2) AS average_displacement_risk,
	ROUND(AVG(productivity_impact_score), 2) AS average_productivity_score
FROM fact_workforce_ai_index;

--- Economic Impact Metrics
SELECT
    TO_CHAR(SUM(reskilling_investment_usd), 'FM$999,999,999') AS total_reskilling_investment,
    ROUND(AVG(avg_wage_change_pct), 2) AS average_wage_change_pct
FROM fact_workforce_ai_index;

--- Data Quality Metrics
SELECT
    ROUND(AVG(data_confidence_score), 2) AS average_data_confidence
FROM fact_workforce_ai_index;

--- How Has AI Adoption Changed Over Time
WITH adoption_trend AS (
    SELECT
        d.year,
        d.quarter,
        ROUND(AVG(f.ai_adoption_rate),2) AS avg_ai_adoption
    FROM fact_workforce_ai_index as f
    JOIN dim_date as d ON f.date_id = d.date_id
    GROUP BY d.year, d.quarter
)
SELECT *
FROM adoption_trend
ORDER BY year, quarter;

--- Which Countries Have The Highest AI Adoption Rates
WITH country_adoption AS (
    SELECT
        c.country_name,
        ROUND(AVG(f.ai_adoption_rate),2) AS avg_adoption
    FROM fact_workforce_ai_index as f
    JOIN dim_country as c ON f.country_id = c.country_id
    GROUP BY c.country_name
)
SELECT *
FROM country_adoption
ORDER BY avg_adoption DESC
LIMIT 10;

--- How Does Productivity Differ Between Industries
WITH productivity AS (
    SELECT
        i.industry_name,
        ROUND(AVG(f.productivity_impact_score),2) AS productivity
    FROM fact_workforce_ai_index as f
    JOIN dim_industry as i ON f.industry_id = i.industry_id
    GROUP BY i.industry_name
)
SELECT *
FROM productivity
ORDER BY productivity DESC;

--- Which Industries Create The Most To AI Jobs Creation
WITH jobs_created AS (
    SELECT
        i.industry_name,
        TO_CHAR(SUM(f.jobs_created_count), 'FM999,999,999') AS total_jobs_created
    FROM fact_workforce_ai_index as f
    JOIN dim_industry as i ON f.industry_id = i.industry_id
    GROUP BY i.industry_name
)
SELECT *
FROM jobs_created
ORDER BY total_jobs_created DESC;

--- How Are Workers Destributed Across Skill Categories
WITH worker_distribution AS (
    SELECT
        skill_category_name,
        global_worker_share_pct
    FROM dim_skill_category
)
SELECT *
FROM worker_distribution
ORDER BY global_worker_share_pct DESC;

--- How is Reskilling Investment Distributed Across Industries
WITH investment_distributed AS (
    SELECT
        i.industry_name,
        TO_CHAR(SUM(f.reskilling_investment_usd), 'FM$999,999,999') AS investment
    FROM fact_workforce_ai_index as f
    JOIN dim_industry as i ON f.industry_id = i.industry_id
    GROUP BY i.industry_name
)
SELECT *
FROM investment_distributed
ORDER BY investment DESC;

--- How Does AI Adoption Differ by Development Tier
WITH adoption_segment AS (
    SELECT
        c.development_tier,
        ROUND(AVG(f.ai_adoption_rate),2) AS avg_adoption
    FROM fact_workforce_ai_index as f
    JOIN dim_country as c ON f.country_id = c.country_id
    GROUP BY c.development_tier
)
SELECT *
FROM adoption_segment
ORDER BY avg_adoption DESC;

--- Which Countries & Industries Have The Hihest Displacement Risks
WITH risk AS (
    SELECT
        c.country_name,
        i.industry_name,
        ROUND(AVG(f.displacement_risk_index),2) AS displacement_risk
    FROM fact_workforce_ai_index as f
    JOIN dim_country as c ON f.country_id = c.country_id
    JOIN dim_industry as i ON f.industry_id = i.industry_id
    GROUP BY
        c.country_name,
        i.industry_name
)
SELECT *
FROM risk
ORDER BY displacement_risk DESC

--- Which Skill Categories Have The Highest AI Replacement Scores
WITH replaceability AS (
    SELECT
        skill_category_name,
        ai_replaceability_score
    FROM dim_skill_category
)
SELECT *
FROM replaceability
ORDER BY ai_replaceability_score DESC
LIMIT 20;

--- How Has Jobs Created and Displaced Changed Over Time
WITH employment_trend AS (
    SELECT
        d.year,
        d.quarter,
        SUM(f.jobs_created_count) AS jobs_created,
        SUM(f.jobs_displaced_count) AS jobs_displaced
    FROM fact_workforce_ai_index as f
    JOIN dim_date as d ON f.date_id = d.date_id
    GROUP BY
        d.year,
        d.quarter
)
SELECT *
FROM employment_trend
ORDER BY year, quarter;