# Supply Chain and Inventory Intelligence System

## Project Overview

This end-to-end Python and SQL capstone project focuses on analyzing retail supply chain operations to understand sales performance, inventory availability, demand fulfilment, supplier reliability, warehouse utilization and customer delivery performance.

The project integrates relational database management, advanced SQL queries, Python-based exploratory data analysis, data visualization and business intelligence to generate actionable insights and support data-driven supply chain decisions.

## Project Objectives

- Analyze sales revenue, gross profit and product performance.
- Identify stock shortages, stockouts and unfulfilled customer demand.
- Recommend inventory replenishment based on stock availability and incoming purchase orders.
- Evaluate warehouse capacity utilization and inventory efficiency.
- Assess supplier reliability and customer delivery performance.
- Validate SQL analytical results using Python.
- Provide actionable business recommendations to improve supply chain operations.

## Dataset Description

- **Dataset type:** Synthetic retail supply chain dataset
- **Analysis period:** January–December 2025
- **Database tables:** 7
- **SQL views:** 2
- **Business analysis queries:** 17
- **Currency:** INR

### Database Structure

| Table | Description |
|---|---|
| sales_orders | Sales transactions and customer demand fulfilment |
| purchase_orders | Procurement and supplier delivery information |
| opening_inventory | Initial product stock across warehouses |
| products | Product information, category, cost and reorder point |
| suppliers | Supplier information |
| customers | Customer information and geographic details |
| warehouses | Warehouse information and storage capacity |

### Dataset Size

| Entity | Records |
|---|---:|
| Sales Order Lines | 57,065 |
| Purchase Order Lines | 5,657 |
| Product-Warehouse Inventory Combinations | 1,500 |
| Products | 300 |
| Customers | 6,000 |
| Suppliers | 40 |
| Warehouses | 5 |

## Tools and Technologies

- MySQL
- SQL
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- MySQL Connector
- Jupyter Notebook

## SQL Concepts Implemented

- Joins
- Aggregate Functions
- Group By
- Common Table Expressions (CTEs)
- Window Functions
- DENSE_RANK
- Views
- CASE Statements
- Date Functions
- NULLIF and COALESCE

## Project Workflow

1. Relational Database Design
2. Database Connectivity using Python
3. SQL View Creation
4. Business Queries and KPI Calculation
5. Data Cleaning and Validation
6. Exploratory Data Analysis (EDA)
7. Descriptive Statistical Analysis
8. Univariate, Bivariate and Multivariate Analysis
9. Correlation Analysis
10. Outlier Analysis
11. Inventory Reconciliation using Python
12. Data Visualization
13. Business Insights and Recommendations

## Business Analysis

The project includes 17 SQL-based business analyses covering the following areas:

### Sales and Profitability Analysis

- Sales and gross profit overview
- Monthly revenue and profit trends
- Category-wise performance
- Top 10 revenue-generating products

### Inventory and Demand Analysis

- Order status distribution
- Warehouse-wise demand fill rates
- Stockout and reorder point analysis
- Inventory replenishment recommendations
- Inventory turnover analysis
- Potential revenue from unfulfilled demand

### Supplier and Warehouse Analysis

- Warehouse capacity utilization
- Supplier on-time delivery performance
- Pending and overdue purchase orders
- Customer delivery performance by warehouse

### Customer and Product Analysis

- City-wise customer revenue
- Best-performing product within each category
- Products performing below their category average

## Key Performance Indicators (KPIs)

| KPI | Result |
|---|---:|
| Total Non-Cancelled Sales Order Lines | 55,614 |
| Total Revenue | ₹40.32 Crore |
| Total Gross Profit | ₹10.84 Crore |
| Gross Profit Margin | 26.88% |
| Total Requested Quantity | 249,878 |
| Total Fulfilled Quantity | 243,549 |
| Total Unfulfilled Quantity | 6,329 |
| Overall Fill Rate | 97.47% |
| Inventory Combinations Below Reorder Point | 106 |
| Complete Stockout Combinations | 6 |
| Replenishment Recommendations | 3 |
| Suggested Replenishment Quantity | 57 Units |
| Warehouse Capacity Utilization | 33.42% |
| Supplier On-Time Delivery Rate | 77.35% |
| Customer On-Time Delivery Rate | 70.24% |
| Due or Overdue Purchase Orders | 16 |
| Estimated Revenue Opportunity | ₹1.25 Crore |
| Closing Inventory Value | ₹6.65 Crore |
| Inventory Turnover Ratio | 4.65 Times |

## Key Findings and Business Insights

- The business generated ₹40.32 crore in revenue and ₹10.84 crore in gross profit.
- December recorded the highest monthly revenue of approximately ₹4.14 crore.
- The overall demand fill rate was 97.47%, with 6,329 units remaining unfulfilled.
- Unfulfilled customer demand represented an estimated revenue opportunity of ₹1.25 crore.
- Considering pending inbound inventory reduced additional replenishment requirements to three product-warehouse combinations.
- Warehouse capacity utilization indicated substantial unused unit-based storage capacity.
- Supplier and customer delivery performance highlighted opportunities for operational improvement.
- All 1,500 inventory records calculated independently using Python matched the corresponding SQL calculations.

## Business Recommendations

- Improve inventory monitoring and replenishment planning.
- Prioritize products experiencing frequent stockouts.
- Consider existing inbound stock before placing additional purchase orders.
- Monitor overdue purchase orders and supplier reliability.
- Investigate delays in customer deliveries.
- Optimize inventory allocation across warehouses.
- Establish continuous KPI monitoring for supply chain performance.

## Conclusion

This project demonstrates an end-to-end application of SQL and Python in solving supply chain and inventory management business problems.

Through advanced SQL queries, data validation, exploratory data analysis and visualization, the project identifies opportunities to improve inventory availability, profitability, supplier reliability, customer delivery performance and operational efficiency.

Independent inventory reconciliation using Python enhances confidence in the SQL-based analytical results.

The project highlights how data analytics can transform operational data into meaningful business insights and actionable recommendations.

## Future Enhancements

- Demand forecasting using Machine Learning.
- Automated inventory replenishment recommendations.
- Safety stock optimization.
- Predictive supplier performance analysis.
- Real-time supply chain monitoring.
- Interactive dashboard development using Power BI.

## Project Limitations

- The analysis uses synthetic data covering one calendar year.
- Gross profit excludes transportation, labour and other operational expenses.
- Potential revenue from unfulfilled demand is an estimate rather than guaranteed lost revenue.
- Inventory replenishment recommendations are based on predefined business rules.
