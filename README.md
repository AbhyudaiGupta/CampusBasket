# Campus Basket | Market Basket Analysis
Abhyudai Gupta  /  CSE-11  /  2500320100056
Live on: https://campusbasket-abhyudai.netlify.app/

A campus canteen wants to test one snack-and-drink offer. Which products appear together most often, and which combinations occur more often than their individual popularity would suggest?

## Run
1. Open Dashboard.html in a browser. Click a row, reverse the direction or filter the matrix. No server is needed.
2. From the project root run `python src/analyse.py` (Python 3, standard library only). Compare results/top10.csv with the report. The dashboard and Power BI source contain the supplied snapshot.
3. Use https://freesql.com in a new worksheet. Run sql/browser.sql for the 39 pairs, or sql/verify.sql for the checksums. These standalone queries use the same bills encoded as digits 0 to 9 in the CASE expression. No tables are changed.
4. In a fresh Oracle schema with create privileges, run sql/01_setup.sql once, then 02_analysis.sql and 03_checks.sql in the same schema. This is an alternative to the standalone browser query.
5. Power BI Desktop: open powerbi/Campus.pbip with its two sibling folders intact. Refresh to populate the embedded tables. Inspect both pages, drill down from product to partner, then Save As Campus.pbix. If needed, enable Power BI project and enhanced report formats in Preview features and restart. The source has not been opened in Desktop. If import fails, use powerbi/Build.md.
6. docs/ holds the report, SRS, quality checks, code and slides. Demo.mp4 demonstrates the offline dashboard.

## Findings
Samosa and tea lead by volume with 35 bills. Coffee and sandwich appear on only 16 bills but have the highest lift among the top ten. Test the first offer for reach and the second for cross-selling.

The dataset is synthetic and includes deliberately paired purchases. These results illustrate the method. A real offer needs a trial with actual sales and margins.

## Validation
Oracle FreeSQL returned 39 counts in descending frequency order with alphabetical tie breaks. All 39 matched Python by rank. The sum was 231 pair occurrences. Aggregate checks also matched for support, confidence and lift. See results/oracle_check.csv for the ranked comparison. Product labels are from Python. results/local_check.csv records a separate SQLite test.
