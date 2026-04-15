  WITH FilteredData AS (
  SELECT l.LICENSE_ID, MAX(l.CHECK_TIME) AS CHECK_TIME
  FROM lm_license_check_all l
  GROUP BY l.LICENSE_ID
  HAVING MAX(l.CHECK_TIME) <= NOW() - INTERVAL 31 DAY
)
SELECT lc.LICENSE_ID as "my license",
       lc.PRODUCT_ID,
       lc.PRODUCT_VERSION,
       lc.USERS_NUMBER,
       lc.STATUS,
       fd.CHECK_TIME AS "last sign in date"
FROM lm_customer_license lc
JOIN FilteredData fd ON lc.LICENSE_ID = fd.LICENSE_ID
WHERE (lc.LICENSE_TYPE IN ('STANDARD', 'TEAM', 'ULTIMATE', 'YEAR_CORPORATE', 'YEAR_UPDATE'))
  AND lc.STATUS IN ('VALID')
ORDER BY fd.CHECK_TIME DESC;