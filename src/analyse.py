# Run from the project folder with Python 3.
import csv
from collections import Counter
from itertools import combinations
from pathlib import Path

Path('results').mkdir(exist_ok=True)
baskets = {}
with open('data/purchases.csv', newline='') as source:
    for row in csv.DictReader(source):
        bill = int(row['bill'])
        item = row['item'].strip()
        baskets.setdefault(bill, set()).add(item)

# Count a product only once per bill. Singles stay in the denominator.
products = Counter()
pairs = Counter()
for basket in baskets.values():
    products.update(basket)
    pairs.update(combinations(sorted(basket), 2))

total = len(baskets)
rows = []
for (a, b), count in pairs.items():
    support = 100 * count / total
    confidence = 100 * count / products[a]
    lift = count * total / (products[a] * products[b])
    rows.append([a, b, count, round(support, 2), round(confidence, 2), round(lift, 3)])

# Break ties alphabetically so SQL and Python use the same order.
rows.sort(key=lambda row: (-row[2], row[0], row[1]))
header = ['A', 'B', 'Bills', 'SupportPct', 'ConfidencePct', 'Lift']
for name, data in [('all_pairs', rows), ('top10', rows[:10])]:
    with open('results/' + name + '.csv', 'w', newline='') as output:
        writer = csv.writer(output)
        writer.writerow(header)
        writer.writerows(data)
print(total, 'bills,', len(rows), 'observed pairs')
for row in rows[:10]:
    print(*row)
