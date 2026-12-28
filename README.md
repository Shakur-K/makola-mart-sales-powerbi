# Makola Mart 2025 Sales Performance

A Power BI report on one year of sales for a Ghanaian retail chain with 10 branches in 7 regions. It starts from a deliberately messy Excel workbook, cleans it in Power Query, and compares sales with regional targets.

**Tools:** Power BI Desktop, Power Query (M), DAX, Excel

![Report page](images/report-page.png)

## Questions answered

1. What were total sales and orders in 2025?
2. Which regions and branches performed best and worst?
3. How did each region do against its target?
4. Which product categories bring in the most revenue?

## Key findings

| Measure | Result |
|---|---|
| Total sales | GH₵244,000.15 |
| Orders | 650 |
| Units sold | 2,431 |
| Annual target | GH₵8,147,900 |
| Sales as a share of target | 2.99% |

- **Greater Accra sold the most (GH₵61,393), but it has three branches.** The Osu branch had the lowest sales of all 10.
- **Ho Main Market was the top branch**, with GH₵38,626. Its region, Volta, also came closest to target at 6.4%.
- **Groceries made up 76.5% of revenue.** Beverages came second at 10.7%.
- **No month reached 5% of target.** October was the highest at 4.85% and December the lowest at 1.86%.
- **Every region was far below target.** The data may be a sample of all orders, or the targets may be set too high. The workbook does not say which, so the target percentages are best used to compare regions.

## Data cleaning

The workbook has five sheets. All cleaning was done in Power Query, so the source file was never edited by hand.

| Technique | Where it was used |
|---|---|
| Append | Joined the main sales sheet with the extra Q4 orders |
| Merge | Added branch codes to sales, which fixed 24 spellings of 7 regions |
| Transpose | Turned the sideways branch sheet into one row per branch |
| Unpivot | Turned 12 month columns of targets into rows |

Other fixes covered mixed date formats, prices stored as text, inconsistent discounts, duplicate orders and invalid quantities. The full list is in the [data cleaning log](docs/data-cleaning-log.md).

## Data model

![Data model](images/data-model.png)

Sales is the main fact table, linked to Products, Branches and Calendar. Targets is a second fact table. It is set per region and month, so it connects through Regions and Calendar.

## Repository contents

| Path | Contents |
|---|---|
| `report/` | Power BI report file |
| `data/` | Source Excel workbook |
| `power-query/` | M code for each query |
| `dax/` | Measures and calendar table |
| `docs/` | Data cleaning log |
| `images/` | Screenshots of the report and model |

## How to open it

1. Download this repository (**Code > Download ZIP**) and unzip it.
2. Open `report/Makola_Mart_Sales_2025.pbix` in Power BI Desktop, which is free and runs on Windows.
3. To refresh the data, go to **Transform data > Data source settings > Change Source** and select the workbook in `data/`.

## Limitations

- Ten orders were removed because their quantity was missing, negative or clearly wrong, and there was no total to recover it from.
- Sales rep is blank for almost all orders in the main sheet, so sales by rep cannot be analysed.
- Targets are set by region, so branches cannot be compared with a target.

## About

Completed as a project using a dataset which i added to the files for this project

**Author:** Karim Abdul Shakur
