CREATE OR REPLACE VIEW cb_metrics AS
WITH clean AS (
  SELECT DISTINCT bill, item FROM cb_purchases
), freq AS (
  SELECT item, COUNT(*) n FROM clean GROUP BY item
), pairs AS (
  SELECT x.item a, y.item b, COUNT(*) bills
  FROM clean x JOIN clean y ON x.bill = y.bill AND x.item < y.item
  GROUP BY x.item, y.item
), totals AS (
  SELECT COUNT(DISTINCT bill) n FROM clean
)
SELECT p.a, p.b, p.bills,
       ROUND(100.0 * p.bills / t.n, 2) support_pct,
       ROUND(100.0 * p.bills / fa.n, 2) confidence_pct,
       ROUND(1.0 * p.bills * t.n / (fa.n * fb.n), 3) lift
FROM pairs p JOIN freq fa ON fa.item = p.a
JOIN freq fb ON fb.item = p.b CROSS JOIN totals t;

SELECT * FROM cb_metrics ORDER BY bills DESC, a, b FETCH FIRST 10 ROWS ONLY;

SELECT a, b, bills FROM cb_metrics ORDER BY a,b;
