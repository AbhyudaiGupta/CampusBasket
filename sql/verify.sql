WITH codes AS (
 SELECT level bill, regexp_substr('705,32,536,016,230,8,720,102,834,107,013,2,107,40,0160,015,562,2,785,014,623,103,016,1,7159,327,01,740,52,88,726,01,641,01,10,8,07,234,10,71,57,2,256,047,545,17,23,6,47,470,628,851,70,5,016,27,236,01,328,22,40,013,81,105,426,6,80,538,68,01,405,4,61,852,6146,01,068,4,321,731,325,58,30,1,103,01,530,327,714,55,23,031,16,013,801,0,326,863,607,328,017,1,057,01,010,10,108,6,10,32,60,476,106,7,528,017,310,324,831,00','[^,]+',1,level) code FROM dual CONNECT BY level <= 120
), cb_purchases AS (
 SELECT bill, CASE substr(code,pos,1) WHEN '0' THEN 'Tea' WHEN '1' THEN 'Samosa' WHEN '2' THEN 'Coffee' WHEN '3' THEN 'Sandwich' WHEN '4' THEN 'Water' WHEN '5' THEN 'Chips' WHEN '6' THEN 'Juice' WHEN '7' THEN 'Biscuits' WHEN '8' THEN 'Noodles' WHEN '9' THEN 'Fruit' END item
 FROM codes CROSS JOIN (SELECT level pos FROM dual CONNECT BY level <= 5)
 WHERE pos <= length(code)
), clean AS (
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
, metrics AS (SELECT p.a, p.b, p.bills,
       ROUND(100.0 * p.bills / t.n, 2) support_pct,
       ROUND(100.0 * p.bills / fa.n, 2) confidence_pct,
       ROUND(1.0 * p.bills * t.n / (fa.n * fb.n), 3) lift
FROM pairs p JOIN freq fa ON fa.item = p.a
JOIN freq fb ON fb.item = p.b CROSS JOIN totals t)
SELECT COUNT(*) n, LISTAGG(bills, ',') WITHIN GROUP (ORDER BY bills DESC,a,b) counts,
 SUM(bills) total, SUM(ROUND(support_pct*100)) sp,
 SUM(ROUND(confidence_pct*100)) cf, SUM(ROUND(lift*1000)) lf FROM metrics;
