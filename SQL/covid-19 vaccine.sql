
SELECT 
    COUNTRY,
    [TOTAL VACCINATIONS] 
FROM [vaccination-data]
ORDER BY [TOTAL VACCINATIONS] DESC
LIMIT 1;

SELECT 
    COUNTRY,
    [TOTAL VACCINATIONS] 
FROM "vaccination-data" 
ORDER BY [TOTAL VACCINATIONS]  DESC
LIMIT 5;

SELECT 
    COUNTRY,
    PERSONS_VACCINATED_1PLUS_DOSE_PER100 AS "Vaccinated 1+ Dose per 100"
FROM "vaccination-data"
WHERE PERSONS_VACCINATED_1PLUS_DOSE_PER100 IS NOT NULL
ORDER BY PERSONS_VACCINATED_1PLUS_DOSE_PER100 DESC
LIMIT 5;

SELECT 
    COUNTRY,
    PERSONS_BOOSTER_ADD_DOSE
FROM "vaccination-data"
ORDER BY PERSONS_BOOSTER_ADD_DOSE DESC
LIMIT 5;

SELECT 
    WHO_REGION,
    SUM("TOTAL VACCINATIONS") AS total_vaccinations,
    AVG(TOTAL_VACCINATIONS_PER100) AS avg_vaccination_rate_per100
FROM "vaccination-data"
GROUP BY WHO_REGION
ORDER BY total_vaccinations DESC;

SELECT
	COUNTRY,
	PERSONS_BOOSTER_ADD_DOSE
FROM "vaccination-data"
ORDER BY PERSONS_BOOSTER_ADD_DOSE DESC
LIMIT 5;

SELECT 
    COUNTRY
FROM "vaccination-data"
WHERE PERSONS_BOOSTER_ADD_DOSE = 0;

SELECT 
    WHO_REGION,
    SUM("TOTAL VACCINATIONS") AS [Total vaccinations],
    AVG(TOTAL_VACCINATIONS_PER100) AS [Avg vaccination rate per 100 people]
FROM "vaccination-data"
GROUP BY WHO_REGION
ORDER BY [Total vaccinations] DESC;

SELECT 
    COUNTRY,
    DATE_UPDATED AS [Date updste]
FROM "vaccination-data"
ORDER BY DATE_UPDATED DESC
LIMIT 5;

SELECT 
    SUM("TOTAL VACCINATIONS") AS [Total vaccinations]
FROM "vaccination-data"
GROUP BY VACCINES_USED
ORDER BY [Total vaccinations] DESC;

SELECT 
    COUNTRY,
    PERSONS_LAST_DOSE_PER100 AS [PERSONS LAST DOSE PER100]
FROM "vaccination-data"
ORDER BY PERSONS_LAST_DOSE_PER100 DESC
LIMIT 5;

SELECT 
    DATE_UPDATED AS [Date update],
    SUM("TOTAL VACCINATIONS") AS [Total Vaccinations]
FROM "vaccination-data"
GROUP BY DATE_UPDATED
ORDER BY DATE_UPDATED DESC;

SELECT 
    WHO_REGION,
    COUNT(DISTINCT COUNTRY) AS [Number of countries],
    SUM("TOTAL VACCINATIONS") AS [Total vaccinations in region],
    AVG("TOTAL_VACCINATIONS_PER100") AS [Avg vaccinations per 100 in region],
    SUM(PERSONS_BOOSTER_ADD_DOSE) AS [Total booster doses in region],
    AVG(PERSONS_BOOSTER_ADD_DOSE_PER100) AS [Avg booster doses per 100 in region]
FROM "vaccination-data"
GROUP BY WHO_REGION
ORDER BY [Total vaccinations in region] DESC;

-- ---------------------------------------------------------------------------
-- Advanced queries: CTEs, window functions and a reporting view
-- ---------------------------------------------------------------------------

-- Top 3 countries by vaccination rate within each WHO region
-- (CTE + RANK() window function partitioned by region)
WITH ranked AS (
    SELECT
        WHO_REGION,
        COUNTRY,
        TOTAL_VACCINATIONS_PER100,
        RANK() OVER (
            PARTITION BY WHO_REGION
            ORDER BY TOTAL_VACCINATIONS_PER100 DESC
        ) AS region_rank
    FROM "vaccination-data"
    WHERE TOTAL_VACCINATIONS_PER100 IS NOT NULL
)
SELECT WHO_REGION, COUNTRY, TOTAL_VACCINATIONS_PER100, region_rank
FROM ranked
WHERE region_rank <= 3
ORDER BY WHO_REGION, region_rank;

-- Each country's share of its region's total vaccinations
-- (SUM() OVER (PARTITION BY ...) gives the regional total on every row)
SELECT
    WHO_REGION,
    COUNTRY,
    "TOTAL VACCINATIONS" AS total_vaccinations,
    ROUND(100.0 * "TOTAL VACCINATIONS"
          / SUM("TOTAL VACCINATIONS") OVER (PARTITION BY WHO_REGION), 2) AS pct_of_region
FROM "vaccination-data"
WHERE "TOTAL VACCINATIONS" IS NOT NULL
ORDER BY WHO_REGION, pct_of_region DESC;

-- Countries vaccinating above their own region's average rate
-- (two CTEs: regional averages, then a join back to the country rows)
WITH region_avg AS (
    SELECT
        WHO_REGION,
        AVG(TOTAL_VACCINATIONS_PER100) AS avg_rate_per100
    FROM "vaccination-data"
    WHERE TOTAL_VACCINATIONS_PER100 IS NOT NULL
    GROUP BY WHO_REGION
)
SELECT
    v.WHO_REGION,
    v.COUNTRY,
    v.TOTAL_VACCINATIONS_PER100,
    ROUND(r.avg_rate_per100, 1) AS region_avg_per100,
    ROUND(v.TOTAL_VACCINATIONS_PER100 - r.avg_rate_per100, 1) AS above_region_avg
FROM "vaccination-data" v
JOIN region_avg r ON v.WHO_REGION = r.WHO_REGION
WHERE v.TOTAL_VACCINATIONS_PER100 > r.avg_rate_per100
ORDER BY above_region_avg DESC;

-- Reusable reporting view: one summary row per WHO region
DROP VIEW IF EXISTS vw_region_vaccination_summary;
CREATE VIEW vw_region_vaccination_summary AS
SELECT
    WHO_REGION,
    COUNT(DISTINCT COUNTRY)                  AS countries,
    SUM("TOTAL VACCINATIONS")                AS total_vaccinations,
    ROUND(AVG(TOTAL_VACCINATIONS_PER100), 1) AS avg_vaccinations_per100,
    SUM(PERSONS_BOOSTER_ADD_DOSE)            AS total_booster_doses
FROM "vaccination-data"
GROUP BY WHO_REGION;

SELECT * FROM vw_region_vaccination_summary ORDER BY total_vaccinations DESC;
