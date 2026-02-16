# 🍫 Chocolate Sales Analysis - SQL Project

![SQL](https://img.shields.io/badge/SQL-MySQL-blue)
![Status](https://img.shields.io/badge/Status-Completed-green)
![License](https://img.shields.io/badge/License-MIT-yellow)

## 📋 Project Overview

This project analyzes global chocolate product sales data to uncover business insights, identify top performers, and understand sales trends. Using SQL, I explored transactional records spanning from **July 2022 to December 2025** to derive actionable insights for business decision-making.

## 🎯 Objectives

- **Analyze sales performance** across different countries and regions
- **Identify top-performing** salespeople and products
- **Discover sales trends** over time (monthly, yearly)
- **Calculate key metrics** like revenue, market share, and growth rates
- **Provide actionable insights** for business strategy

## 📊 Dataset Information

| Attribute | Details |
|-----------|---------|
| **Source** | [Kaggle - Chocolate Sales Dataset](https://www.kaggle.com/datasets/saidaminsaidaxmadov/chocolate-sales) |
| **File Size** | 212.46 KB |
| **Time Period** | July 2022 - December 2025 |
| **Total Records** | ~2,000+ transactions |

### Dataset Columns

| Column | Description | Example |
|--------|-------------|---------|
| `Sales Person` | Name of sales representative | Mallorie Waber |
| `Country` | Customer's country | Australia, UK, India, USA |
| `Product` | Chocolate product name | "50% Dark Bites" |
| `Date` | Transaction date (YYYY-MM-DD) | 2023-05-15 |
| `Amount` | Sales amount in USD | $1,250.00 |
| `Boxes Shipped` | Quantity of boxes sold | 50 |

## 🔍 Key Findings

### Top Performing Markets
- **Australia** leads in total revenue
- Strong presence in **UK, India, USA, Canada, and New Zealand**

### Sales Performance
- **Total Revenue:** ~$19.79M across all periods
- **YoY Growth:** +54.3% strong growth trend
- **Peak Sales Period:** Q4 (Holiday Season)

### Top Performers
- **Best Salesperson:** Mallorie Waber
- **Best Product Category:** Premium dark chocolate variants
- **Best Selling Product:** "50% Dark Bites"

## 🛠️ Tools & Technologies

- **Database:** MySQL 8.0
- **SQL Client:** DBeaver
- **Version Control:** Git & GitHub

## 📁 Project Structure

```
chocolate-sales-sql-analysis/
│
├── README.md                      # Project documentation
├── chocolate_sales_analysis.sql   # All SQL queries
├── data/
│   └── Chocolate_Sales.csv        # Raw dataset
└── screenshots/
    └── results/                   # Query result screenshots
```

## 💻 SQL Skills Demonstrated

### Basic SQL
- ✅ SELECT, FROM, WHERE
- ✅ GROUP BY, ORDER BY
- ✅ LIMIT, DISTINCT
- ✅ Aggregate Functions (SUM, COUNT, AVG, ROUND)

### Intermediate SQL
- ✅ CASE Statements
- ✅ Data Type Casting (CAST)
- ✅ String Functions (LEFT)
- ✅ NULL Handling

### Advanced SQL
- ✅ Window Functions (RANK, LAG, SUM OVER, AVG OVER)
- ✅ Common Table Expressions (CTEs)
- ✅ Subqueries
- ✅ Running Totals & Moving Averages
- ✅ Year-over-Year Growth Calculations
- ✅ Partitioning (PARTITION BY)

## 📈 Analysis Performed

### 1. Exploratory Data Analysis (EDA)
- Total transactions and revenue overview
- Data quality checks (NULL values)
- Unique counts (salespeople, countries, products)

### 2. Sales Performance Analysis
- Revenue by country
- Top 10 salespeople by revenue
- Top 10 products by sales

### 3. Time-Based Analysis
- Monthly sales trends
- Yearly revenue growth
- Year-over-Year (YoY) growth calculation

### 4. Salesperson Performance
- Individual performance ranking
- Contribution percentage to total revenue
- Best salesperson per country

### 5. Product Analysis
- Product performance summary
- Best selling product per country
- Revenue per box calculation

### 6. Advanced Analytics
- Running totals
- 7-day moving averages
- Cumulative revenue tracking
- Top N products per country

## 🚀 How to Use This Project

### Prerequisites
- MySQL 8.0 or higher
- DBeaver (or any SQL client)

### Setup Instructions

1. **Clone the repository**
   ```bash
   git clone https://github.com/[your-username]/chocolate-sales-sql-analysis.git
   ```

2. **Create the database**
   ```sql
   CREATE DATABASE chocolate_sales_db;
   USE chocolate_sales_db;
   ```

3. **Create the table**
   ```sql
   CREATE TABLE sales (
       sales_person VARCHAR(100),
       country VARCHAR(50),
       product VARCHAR(150),
       sale_date VARCHAR(50),
       amount VARCHAR(50),
       boxes_shipped VARCHAR(50)
   );
   ```

4. **Import the CSV data**
   - Right-click on table → Import Data → Select CSV file

5. **Run the analysis queries**
   - Open `chocolate_sales_analysis.sql`
   - Execute queries section by section

## 📊 Sample Query Results

### Top 5 Countries by Revenue
| Country | Transactions | Revenue | Boxes |
|---------|-------------|---------|-------|
| Australia | 500+ | $4.2M | 85,000 |
| UK | 400+ | $3.8M | 72,000 |
| India | 350+ | $3.1M | 65,000 |
| USA | 300+ | $2.9M | 58,000 |
| Canada | 250+ | $2.5M | 50,000 |

### Top 3 Products
| Product | Times Sold | Revenue |
|---------|-----------|---------|
| 50% Dark Bites | 200+ | $2.1M |
| Smooth Silky Caramel | 180+ | $1.8M |
| White Chocolate Eclairs | 150+ | $1.5M |

## 📚 What I Learned

1. **Data Import Handling** - Managing CSV imports and data type issues
2. **Complex Aggregations** - Using GROUP BY with multiple columns
3. **Window Functions** - RANK, LAG for advanced analytics
4. **CTEs** - Breaking down complex queries into readable parts
5. **Business Analysis** - Translating data into actionable insights

## 🔮 Future Improvements

- [ ] Add data visualization with Tableau/Power BI
- [ ] Create stored procedures for automated reports
- [ ] Implement forecasting models
- [ ] Add more granular time analysis (weekly, daily)

## 👤 Author

**[Your Name]**

- LinkedIn: [Your LinkedIn Profile]
- GitHub: [Your GitHub Profile]
- Email: [Your Email]

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Dataset provided by [Kaggle](https://www.kaggle.com/datasets/saidaminsaidaxmadov/chocolate-sales)
- Inspired by real-world sales analysis scenarios

---

⭐ **If you found this project helpful, please give it a star!**
