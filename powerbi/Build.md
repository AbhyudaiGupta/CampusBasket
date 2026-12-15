# Rebuild in Power BI Desktop
If the project cannot be opened, import results/all_pairs.csv and powerbi/matrix.csv using Get Data > Text/CSV. Keep these as independent tables with no relationships.
1. Rankings page: add a Table with A, B, Bills, SupportPct, ConfidencePct and Lift from all_pairs. Set values to Don't summarize. Sort by Bills descending. The two percentage fields already use the 0 to 100 scale. Add a slicer for A.
2. Matrix page: use matrix.Product as rows, Partner as columns and Sum of Bills as values. Disable totals because each pair is shown in both directions. Add a slicer for Product.
3. Add a clustered bar chart with Product then Partner on the category axis, and Sum of Bills on the value axis. Enable drill-down and click Samosa to see Tea at 35. The chart shows pair occurrences, not unique bills.
4. Save as Campus.pbix. Reopen it and verify that Coffee and Sandwich have 16 shared bills.
