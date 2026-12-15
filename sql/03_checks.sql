SELECT COUNT(*) raw_lines, COUNT(DISTINCT bill) baskets FROM cb_purchases;
SELECT bill,item,COUNT(*) copies FROM cb_purchases GROUP BY bill,item HAVING COUNT(*) > 1;
SELECT COUNT(*) singles FROM (SELECT bill FROM cb_purchases GROUP BY bill HAVING COUNT(DISTINCT item)=1);
SELECT item, COUNT(DISTINCT bill) frequency FROM cb_purchases GROUP BY item ORDER BY frequency;
