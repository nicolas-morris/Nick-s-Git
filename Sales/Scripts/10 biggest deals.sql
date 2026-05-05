SELECT
  `Record ID`,
  `Deal Name`,
  amount,
  `Deal Stage`,
  `Close Date`,
  `Deal owner`
FROM sys.all_deals
ORDER BY amount DESC
LIMIT 10;
;
C:\Users\nicolas\git\Nick-s-Git\Sales\Scripts\10 biggest deals.sql