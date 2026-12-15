-- =============================================================================
-- Data quality rule set — governance analytics case study
-- Repository: is-governance-analytics
--
-- Rules mirror the quality layer described in the README: empty mandatory
-- fields, duplicate business keys, status outside the approved domain,
-- invalid dates, overdue open items and orphan records.
--
-- Targets the synthetic table `controls` created in validation/schema.sql.
-- No real corporate data is used.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Empty mandatory fields
-- -----------------------------------------------------------------------------
SELECT
    control_id,
    'empty_mandatory_field' AS rule,
    'owner'                 AS detail
FROM controls
WHERE owner IS NULL
   OR TRIM(owner) = ''

UNION ALL

SELECT
    control_id,
    'empty_mandatory_field' AS rule,
    'control_name'          AS detail
FROM controls
WHERE control_name IS NULL
   OR TRIM(control_name) = '';

-- -----------------------------------------------------------------------------
-- 2. Duplicate business keys
-- -----------------------------------------------------------------------------
SELECT
    control_id,
    'duplicate_business_key' AS rule,
    COUNT(*)                 AS occurrences
FROM controls
GROUP BY control_id
HAVING COUNT(*) > 1;

-- -----------------------------------------------------------------------------
-- 3. Status outside the approved domain
-- -----------------------------------------------------------------------------
SELECT
    control_id,
    'status_outside_domain' AS rule,
    status                  AS detail
FROM controls
WHERE status IS NOT NULL
  AND status NOT IN ('Open', 'In progress', 'Closed', 'Not started');

-- -----------------------------------------------------------------------------
-- 4. Invalid or unparseable dates
-- -----------------------------------------------------------------------------
SELECT
    control_id,
    'invalid_date' AS rule,
    due_date       AS detail
FROM controls
WHERE due_date IS NOT NULL
  AND TRY_CAST(due_date AS DATE) IS NULL;

-- -----------------------------------------------------------------------------
-- 5. Overdue items still open
-- -----------------------------------------------------------------------------
SELECT
    control_id,
    'overdue_open_item' AS rule,
    CAST(due_date AS VARCHAR) AS detail
FROM controls
WHERE TRY_CAST(due_date AS DATE) < CURRENT_DATE
  AND status <> 'Closed';

-- -----------------------------------------------------------------------------
-- 6. Orphan records without a valid owner in the dimension
-- -----------------------------------------------------------------------------
SELECT
    c.control_id,
    'orphan_record' AS rule,
    c.owner         AS detail
FROM controls c
LEFT JOIN owners o
       ON o.owner_name = c.owner
WHERE c.owner IS NOT NULL
  AND o.owner_name IS NULL;

-- -----------------------------------------------------------------------------
-- 7. Consolidated summary — one row per rule, for the reliability dashboard
-- -----------------------------------------------------------------------------
WITH findings AS (
    SELECT 'empty_mandatory_field' AS rule, control_id FROM controls
    WHERE owner IS NULL OR TRIM(owner) = ''
    UNION ALL
    SELECT 'duplicate_business_key', control_id FROM (
        SELECT control_id FROM controls GROUP BY control_id HAVING COUNT(*) > 1
    ) dup
    UNION ALL
    SELECT 'status_outside_domain', control_id FROM controls
    WHERE status IS NOT NULL
      AND status NOT IN ('Open', 'In progress', 'Closed', 'Not started')
    UNION ALL
    SELECT 'overdue_open_item', control_id FROM controls
    WHERE TRY_CAST(due_date AS DATE) < CURRENT_DATE
      AND status <> 'Closed'
)
SELECT
    rule,
    COUNT(*) AS affected_records
FROM findings
GROUP BY rule
ORDER BY affected_records DESC;
