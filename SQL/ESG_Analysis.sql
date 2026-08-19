DROP TABLE IF EXISTS esg_raw;

CREATE TABLE esg_raw (
    symbol TEXT,
    name TEXT,
    address TEXT,
    sector TEXT,
    industry TEXT,
    full_time_employees TEXT,
    description TEXT,
    total_esg_risk_score TEXT,
    environment_risk_score TEXT,
    governance_risk_score TEXT,
    social_risk_score TEXT,
    controversy_level TEXT,
    controversy_score TEXT,
    esg_risk_percentile TEXT,
    esg_risk_level TEXT
);

SELECT COUNT(*) AS total_rows
FROM esg_raw;

SELECT *
FROM esg_raw
LIMIT 10;

SELECT
    symbol,
    COUNT(*) AS occurrences
FROM esg_raw
GROUP BY symbol
HAVING COUNT(*) > 1;

SELECT
    *,
    COUNT(*)
FROM esg_raw
GROUP BY
    symbol, name, address, sector, industry,
    full_time_employees, description,
    total_esg_risk_score, environment_risk_score,
    governance_risk_score, social_risk_score,
    controversy_level, controversy_score,
    esg_risk_percentile, esg_risk_level
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS total_rows,

    COUNT(*) FILTER (
        WHERE symbol IS NULL OR TRIM(symbol) IN ('', 'N/A')
    ) AS missing_symbol,

    COUNT(*) FILTER (
        WHERE sector IS NULL OR TRIM(sector) IN ('', 'N/A')
    ) AS missing_sector,

    COUNT(*) FILTER (
        WHERE industry IS NULL OR TRIM(industry) IN ('', 'N/A')
    ) AS missing_industry,

    COUNT(*) FILTER (
        WHERE full_time_employees IS NULL
        OR TRIM(full_time_employees) IN ('', 'N/A')
    ) AS missing_employees,

    COUNT(*) FILTER (
        WHERE total_esg_risk_score IS NULL
        OR TRIM(total_esg_risk_score) IN ('', 'N/A')
    ) AS missing_esg,

    COUNT(*) FILTER (
        WHERE environment_risk_score IS NULL
        OR TRIM(environment_risk_score) IN ('', 'N/A')
    ) AS missing_environment,

    COUNT(*) FILTER (
        WHERE social_risk_score IS NULL
        OR TRIM(social_risk_score) IN ('', 'N/A')
    ) AS missing_social,

    COUNT(*) FILTER (
        WHERE governance_risk_score IS NULL
        OR TRIM(governance_risk_score) IN ('', 'N/A')
    ) AS missing_governance,

    COUNT(*) FILTER (
        WHERE controversy_score IS NULL
        OR TRIM(controversy_score) IN ('', 'N/A')
    ) AS missing_controversy

FROM esg_raw;

SELECT DISTINCT sector
FROM esg_raw
ORDER BY sector;

SELECT DISTINCT esg_risk_level
FROM esg_raw
ORDER BY esg_risk_level;

SELECT DISTINCT controversy_level
FROM esg_raw
ORDER BY controversy_level;

FROM esg_raw;
SELECT COUNT(*)
FROM esg_raw
WHERE NULLIF(TRIM(total_esg_risk_score), 'N/A') IS NULL
  AND NULLIF(TRIM(environment_risk_score), 'N/A') IS NULL
  AND NULLIF(TRIM(social_risk_score), 'N/A') IS NULL
  AND NULLIF(TRIM(governance_risk_score), 'N/A') IS NULL
;

DROP TABLE IF EXISTS esg_clean;

CREATE TABLE esg_clean AS
SELECT
    TRIM(symbol) AS symbol,
    TRIM(name) AS company_name,

    NULLIF(TRIM(sector), 'N/A') AS sector,
    NULLIF(TRIM(industry), 'N/A') AS industry,

    NULLIF(
        REPLACE(TRIM(full_time_employees), ',', ''),
        'N/A'
    )::INTEGER AS full_time_employees,

    NULLIF(TRIM(description), 'N/A') AS description,

    NULLIF(TRIM(total_esg_risk_score), 'N/A')::NUMERIC
        AS total_esg_risk_score,

    NULLIF(TRIM(environment_risk_score), 'N/A')::NUMERIC
        AS environment_risk_score,

    NULLIF(TRIM(governance_risk_score), 'N/A')::NUMERIC
        AS governance_risk_score,

    NULLIF(TRIM(social_risk_score), 'N/A')::NUMERIC
        AS social_risk_score,

    REPLACE(
        NULLIF(TRIM(controversy_level), 'N/A'),
        ' Controversy Level',
        ''
    ) AS controversy_level,

    NULLIF(TRIM(controversy_score), 'N/A')::NUMERIC
        AS controversy_score,

    NULLIF(
        REGEXP_REPLACE(
            COALESCE(esg_risk_percentile, ''),
            '[^0-9.]',
            '',
            'g'
        ),
        ''
    )::NUMERIC AS esg_risk_percentile,

    NULLIF(TRIM(esg_risk_level), 'N/A')
        AS esg_risk_level,

    CASE
        WHEN address IS NULL
          OR TRIM(address) = ''
          OR TRIM(address) = 'N/A'
        THEN NULL
        ELSE TRIM(
            SUBSTRING(
                address
                FROM '([^,\r\n]+),\s*[A-Za-z]{2,}\s+[A-Za-z0-9 ]+'
            )
        )
    END AS city,

    CASE
        WHEN address ILIKE '%United States%'
            THEN 'United States'
        WHEN address ILIKE '%United Kingdom%'
            THEN 'United Kingdom'
        ELSE NULL
    END AS country

FROM esg_raw

WHERE NULLIF(TRIM(total_esg_risk_score), 'N/A') IS NOT NULL;

UPDATE esg_clean
SET controversy_level = 'No Data'
WHERE controversy_level IS NULL;

UPDATE esg_clean
SET city = 'Unknown'
WHERE city IS NULL;

SELECT *
FROM esg_clean
LIMIT 20;