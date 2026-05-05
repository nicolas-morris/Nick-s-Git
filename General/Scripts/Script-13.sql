SELECT
  "Record ID",
  "Deal Name",
  amount AS revenue,
  "Deal Stage",
  "Close Date",
  "Deal owner",
  "Associated Company"
FROM all_deals
WHERE "Is Closed Won" = 1
ORDER BY amount DESC
LIMIT 10;