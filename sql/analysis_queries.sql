-- Press and Sip sales analysis: SQL version (SQLite / MySQL compatible syntax)
-- Table: bills (loaded from data/press_and_sip_bills.csv)

-- 1. Overall KPIs for completed per-customer bills
SELECT COUNT(*)                 AS bills,
       ROUND(SUM(total), 0)     AS sales,
       ROUND(AVG(total), 1)     AS avg_bill_value
FROM bills
WHERE status = 'completed' AND entry_type = 'per_bill';

-- 2. Monthly sales (all completed entries)
SELECT SUBSTR(datetime, 1, 7)   AS month,
       COUNT(*)                 AS entries,
       ROUND(SUM(total), 0)     AS sales
FROM bills
WHERE status = 'completed'
GROUP BY month
ORDER BY month;

-- 3. Busiest hours of the day
SELECT CAST(SUBSTR(datetime, 12, 2) AS INTEGER) AS hour,
       COUNT(*)                                 AS bills,
       ROUND(SUM(total), 0)                     AS sales
FROM bills
WHERE status = 'completed' AND entry_type = 'per_bill'
GROUP BY hour
ORDER BY bills DESC;

-- 4. Payment mode share by month
SELECT SUBSTR(datetime, 1, 7) AS month,
       payment_mode,
       COUNT(*) AS bills,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY SUBSTR(datetime, 1, 7)), 1) AS pct_of_month
FROM bills
WHERE status = 'completed' AND entry_type = 'per_bill'
GROUP BY month, payment_mode
ORDER BY month, payment_mode;

-- 5. Void rate by month
SELECT SUBSTR(datetime, 1, 7) AS month,
       SUM(CASE WHEN status = 'void' THEN 1 ELSE 0 END) AS voids,
       COUNT(*) AS all_bills,
       ROUND(100.0 * SUM(CASE WHEN status = 'void' THEN 1 ELSE 0 END) / COUNT(*), 1) AS void_rate_pct
FROM bills
WHERE entry_type = 'per_bill'
GROUP BY month
ORDER BY month;

-- 6. Top 5 sales days, ranked
SELECT day, sales, RANK() OVER (ORDER BY sales DESC) AS rnk
FROM (
    SELECT SUBSTR(datetime, 1, 10) AS day, ROUND(SUM(total), 0) AS sales
    FROM bills
    WHERE status = 'completed' AND entry_type = 'per_bill'
    GROUP BY day
) d
ORDER BY rnk
LIMIT 5;

-- 7. Bills that were voided and then re-billed and then re-billed for the same amount within 10 minutes
SELECT v.bill_id AS void_bill, c.bill_id AS rebill, v.total, v.datetime AS void_time, c.datetime AS rebill_time
FROM bills v
JOIN bills c
  ON c.total = v.total
 AND c.status = 'completed'
 AND c.datetime > v.datetime
 AND (julianday(c.datetime) - julianday(v.datetime)) * 24 * 60 <= 10
WHERE v.status = 'void';
