# Data cleaning log

All steps were done in Power Query.

## Row count for the Sales table

| Step | Change | Rows left |
|---|---|---|
| Main sales sheet, below the headers | | 631 |
| Remove blank rows | -10 | 621 |
| Remove the TOTAL row | -1 | 620 |
| Remove exact duplicates | -20 | 600 |
| Append Q4 orders | +60 | 660 |
| Remove invalid quantities | -10 | **650** |

The last 10 rows had a quantity that was negative (4), missing (5) or 999 (1). None had a total amount, so the real quantity could not be worked out.

## Sales

| Column | Problem | Fix |
|---|---|---|
| Order Date | At least five date formats | Converted to dates using the UK locale (day first) |
| Customer Name | Mixed casing and extra spaces | Trimmed, cleaned and capitalised |
| Gender | Eight spellings and blanks | Grouped as Male, Female or Unknown |
| Product | Code and name in one column | Split at the first hyphen and kept the code |
| City - Branch | About 50 spellings of 10 branches | Split at the last hyphen, trimmed, then merged with Branches |
| Region | 24 spellings of 7 regions | Removed; region now comes from Branches |
| Unit Price | Currency text such as "GHS" and "cedis" | Kept the digits and decimal point, then converted to a number |
| Quantity | "two" typed as a word; invalid values | Replaced with 2; removed invalid rows |
| Discount | Written as 10%, 10 or 0.1, with blanks | Converted to one scale; blank means no discount |
| Total Amount | About 66 blanks; 6 totals ignored the discount | Recalculated as price x quantity x (1 - discount) |
| Payment Method | 14 spellings and blanks | Grouped into four methods, plus Unknown |
| Sales Rep | Blank for almost all main sheet orders | Marked "Not recorded" |
| Customer Phone | Many formats and lost leading zeros | Converted to 10-digit text |
| Rating | "4 stars", and scores outside 1 to 5 | Kept the number; invalid scores left blank |

## Other sheets

| Sheet | Problem | Fix |
|---|---|---|
| Q4 orders | Quantity column named "Qty" | Renamed to match before appending |
| Products | Lowercase codes, trailing spaces, one duplicate | Trimmed, converted to uppercase, removed the duplicate |
| Branches | Branches laid out as columns | Transposed |
| Targets | Region names did not match other sheets | Replaced with the standard names |
| Targets | Annual Total column would double-count | Removed |
| Targets | One column per month | Unpivoted, then added a date for each month |
