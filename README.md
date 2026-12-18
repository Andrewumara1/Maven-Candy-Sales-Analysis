# Maven Candy Sales Analysis (Power BI)

An interactive Power BI dashboard that analyses four years of candy sales (2021 to 2024) for a confectionery company. It covers revenue, profitability, cost, orders, shipping and customer geography across the company's product divisions.

**File:** `Candy_Sales_Analysis.pbix`
**Tools:** Power BI Desktop, Power Query (M), DAX, SQL Server (Express)

---

## Dashboard preview

### Overview
![Overview page](Images/Overview.png)

### Cost and Logistic Analysis
![Cost and Logistic Analysis page](Images/cost.png)

---

## Business questions

- How much revenue, gross profit and margin is the business generating, and how has revenue changed year over year?
- Which divisions (Chocolate, Sugar, Other) drive revenue, cost and orders?
- Where are customers located, and which cities and states generate the most?
- How are orders shipped, and what does that cost?

---

## Dashboard pages

### 1. Overview
| Visual | What it shows |
|---|---|
| KPI cards | Total Revenue, Total Gross Profit, Gross Margin %, Total Units Sold, Average Order Value |
| Line chart | Total Revenue by Year |
| Clustered bar chart | Total Revenue by Division |
| Filled map | Total Revenue by State/Province |
| Bar chart | Total Orders by City (top 5 cities) |
| Slicers | Year buttons, Division |

### 2. Cost and Logistic Analysis
| Visual | What it shows |
|---|---|
| KPI cards | Total Orders, Total Cost, Average Order Value |
| Bar chart | Total Orders by Division |
| Bar chart | Total Cost by Division |
| Donut chart | Gross Margin % by Division |
| Donut chart | Total Orders by Ship Mode (Standard, Second, First Class, Same Day) |
| Slicers | Year buttons, Division |

Both pages have a page navigator for moving between them.

---

## Headline numbers (all years, no filters)

| Metric | Value |
|---|---|
| Total revenue | $141,783.63 |
| Total cost | $48,340.83 |
| Total gross profit | $93,442.80 |
| Gross margin | about 65.9% |
| Units sold | 38,654 |
| Orders | 8,549 (10,194 order lines) |
| Average order value | $16.58 |
| Period | 3 Jan 2021 to 30 Dec 2024 |

Chocolate accounts for the large majority of revenue (about $131.7K), followed by Other (about $9.7K) and Sugar (about $0.3K).

---

## Data model

A star schema with one fact table and four dimensions, loaded from a local SQL Server database named `CandySales`.

```
Candy_Targets ──< Dim_Product >── Dim_Factory
                     │
                     └──< Fact_Sales >── Dim_Customer
                              │
                              └── Dim_Date
```

| Table | Type | Description |
|---|---|---|
| `Fact_Sales` | Fact | One row per order line: Order_ID, Order_Date, Ship_Date, Ship_Mode, Customer_ID, Product_ID, Sales, Units, Gross_Profit, Cost (10,194 rows) |
| `Dim_Product` | Dimension | 15 products with Division and Factory_ID |
| `Dim_Customer` | Dimension | 5,044 customers with Country, State/Province, City, Postal Code (US and Canada) |
| `Dim_Date` | Dimension | Calendar table covering 2021 to 2024 (Year, Month, Quarter, YearMonth) |
| `Dim_Factory` | Dimension | 5 factories with latitude and longitude |
| `Candy_Targets` | Lookup | Sales target per Division (Chocolate 27,000, Sugar 15,000, Other 3,000) |
| `_Measures` | Measure table | Holds all DAX measures |

### Relationships (all many-to-one, single direction)

- `Fact_Sales[Product_ID]` → `Dim_Product[Product_ID]`
- `Fact_Sales[Customer_ID]` → `Dim_Customer[Customer_ID]`
- `Fact_Sales[Order_Date]` → `Dim_Date[Date]`
- `Dim_Product[Factory_ID]` → `Dim_Factory[Factory_ID]`
- `Dim_Product[Division]` → `Candy_Targets[Division]`

---

## DAX measures

```DAX
Total Revenue      = SUM(Fact_Sales[Sales])
Total Cost         = SUM(Fact_Sales[Cost])
Total Gross Profit = SUM(Fact_Sales[Gross_Profit])
Gross Margin %     = DIVIDE([Total Gross Profit], [Total Revenue], 0)
Total Units Sold   = SUM(Fact_Sales[Units])
Total Orders       = DISTINCTCOUNT(Fact_Sales[Order_ID])
Average Order Value = DIVIDE([Total Revenue], [Total Orders], 0)
```

---

## Data preparation (Power Query)

- Connected to the `CandySales` database on a local SQL Server Express instance and imported `Fact_Sales`, `Dim_Product`, `Dim_Factory`, `Dim_Customer` and `Candy_Targets`.
- `Fact_Sales`: set data types for Sales, Units, Gross_Profit and Cost.
- `Dim_Customer`: removed duplicate rows on Customer_ID so the dimension has one row per customer.

---

## How to use

1. Open `Candy_Sales_Analysis.pbix` in Power BI Desktop.
2. The data comes from a local SQL Server (`CandySales`). On another machine, open **Transform data > Data source settings** and point the connection to your own copy of the database, or the refresh will fail.
3. Use the **Year** buttons and **Division** slicer to filter. On the Cost and Logistic page, leave the Division slicer empty (nothing selected) to see all divisions.

---

## Notes and possible next steps

- `Candy_Targets` is in the model but not yet used in a visual. A target vs actual view by Division would be a natural addition.
- `Dim_Factory` has coordinates for each factory, so a factory map or cost-by-factory view is possible.
- Add an average shipping time measure using `Ship_Date` and `Order_Date`.

---

## Data source

Maven Analytics Candy Sales dataset (Maven Analytics data playground).

## Author

Andrew Umara
GitHub: [Andrewumara1](https://github.com/Andrewumara1)
