# Supply Chain Analysis

## Project Overview
This project analyzes supply chain operations using **SQL, Python, and Power BI**. It explores product revenue, inventory levels, supplier performance, product quality, and shipping efficiency to identify operational risks and opportunities for improvement.

## Business Objectives
- Understand revenue performance across product categories.
- Identify products with low stock and possible inventory risks.
- Compare supplier performance using revenue, defect rates, and manufacturing costs.
- Examine inspection outcomes and product quality.
- Compare shipping times and costs across transportation modes and carriers.

## Tools & Technologies
- **SQL:** Data querying and analysis
- **Python:** Data cleaning, exploratory data analysis, and visualizations
- **Pandas and NumPy:** Data manipulation
- **Matplotlib and Seaborn:** Charts and visual analysis
- **Power BI:** Interactive dashboard and KPI reporting
- **MySQL:** Database querying

## Key Performance Indicators
| KPI | Result |
|---|---:|
| Total Products | 100 |
| Total Revenue | 577,604.82 |
| Average Revenue | 5,776.05 |
| Total Units Sold | 46,099 |
| Average Defect Rate | 2.28 |
| Average Shipping Time | 5.82 |
| Total Shipping Cost | 554.81 |

*The dataset does not clearly specify the currency or units for every numeric field. Values are therefore shown without adding unverified units or currency symbols.*

## Key Findings

### Product Performance
- Skincare generated the highest total revenue: **241,628.16**.
- Cosmetics had the highest average revenue per record: **6,212.36**.
- Haircare had the highest average defect rate among the three product categories: **2.48**.

### Supplier Performance
- Supplier 1 recorded the highest revenue: **157,529.00**.
- Supplier 1 also had the lowest average defect rate: **1.80**.
- Supplier 5 had the highest average defect rate: **2.67**.
- Supplier 4 had the highest average manufacturing cost: **62.71**.

### Inventory
- SKU68 had zero stock while recording 163 units sold, making it a product worth investigating for potential replenishment risk.
- Inventory levels and availability should be reviewed regularly to help reduce stockout risk.

### Shipping & Logistics
- Road transportation had the lowest average shipping time: **4.72**.
- Sea transportation had the highest average shipping time: **7.12**, but the lowest average shipping cost: **4.97**.
- Carrier B had the lowest average shipping time among the carriers: **5.30**.

## Power BI Dashboard
The report is organized into four pages:
1. **Executive Overview** – Main KPIs, revenue by product category, inspection results, and supplier quality.
2. **Product & Inventory** – Product category performance, stock levels, low-stock products, and a product-type slicer.
3. **Supplier & Quality** – Supplier revenue, defect rates, manufacturing costs, inspection outcomes, and a supplier slicer.
4. **Shipping & Logistics** – Shipping time and cost comparisons by transportation mode and carrier, with a transportation-mode slicer.

## Project Workflow
1. Loaded and inspected the supply chain dataset.
2. Checked for duplicate records, missing values, and negative numeric values in the fields reviewed.
3. Cleaned column names for easier analysis.
4. Used SQL and Python to analyze products, suppliers, inventory, quality, and logistics.
5. Created charts to explore important trends.
6. Built an interactive Power BI dashboard with KPI cards, charts, tables, and slicers.

## Recommendations
- Review SKU68 and other low-stock products to assess replenishment priorities.
- Investigate the higher defect rates observed for Haircare and Supplier 5.
- Review Supplier 4's manufacturing costs alongside quality and purchasing requirements.
- Compare shipping speed and cost before selecting a transportation mode or carrier.
- Monitor inspection outcomes to identify recurring quality issues.

## Data Notes & Limitations
- The analysis uses a dataset containing **100 records and 24 columns**.
- The checks performed found no duplicate SKUs, no missing values in the fields checked, and no negative values in the numeric fields checked. These checks do not guarantee that every field is free of data-quality issues.
- Currency, measurement units, and the exact business definitions of some fields are not specified. Interpret the results accordingly.
- Revenue is not the same as profit; profitability cannot be concluded without complete cost and margin definitions.
- A separate supplier-performance file uses different supplier labels and has no confirmed mapping to the main dataset, so it has not been combined with the main analysis.

## Repository Structure
```text
supply-chain-analysis/
├── README.md
├── data/
│   └── supply_chain_data_cleaned.csv
├── sql/
│   └── supply_chain_analysis.sql
├── notebooks/
│   └── supply_chain_analysis.ipynb
├── powerbi/
│   └── supply_chain_dashboard.pbix
├── reports/
│   ├── Supply_Chain_Diagnostic_Report.docx
│   └── Supply_Chain_Analysis_Presentation.pptx
└── images/
    └── dashboard_screenshots/
```
## Dashboard Preview

![Supply Chain Dashboard](images/dashboard.png)
*File names and folders are examples. Upload only files that you have saved and verified.*

## Conclusion
This project demonstrates an end-to-end analytical workflow, from data preparation and SQL/Python analysis to interactive Power BI reporting. It translates supply chain data into practical observations about revenue, inventory, supplier quality, and logistics.

---
**Author:** Amol Kherde  
**Project:** Supply Chain Analysis
