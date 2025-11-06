# 🗄️ Project 3: SQL + Python Integration for Data Analysis

## 🎯 Project Overview
Comprehensive SQL-based data analysis project demonstrating database creation, complex queries, and integration with Python for visualization and insights generation.

## 📁 Dataset
- **Source:** Superstore Sales Data
- **Records:** 9,994 transactions
- **Database:** SQLite (sales.db)
- **Table:** sales (21 columns)

## 🛠️ Technologies Used
- **Python 3.11+** with virtual environment
- **SQLite3** - Lightweight relational database
- **Pandas** - SQL query results to DataFrames
- **Matplotlib & Seaborn** - Visualizations
- **Jupyter Notebook** - Interactive analysis

## 📚 SQL Concepts Covered

### Basic Queries:
✅ SELECT, WHERE, LIMIT  
✅ DISTINCT - Unique values  
✅ ORDER BY - Sorting results  

### Aggregations:
✅ SUM, AVG, COUNT, MAX, MIN  
✅ GROUP BY - Grouping data  
✅ HAVING - Filtering grouped results  

### Advanced Techniques:
✅ Multiple conditions (AND, OR)  
✅ IN operator - Multiple value matching  
✅ BETWEEN - Range filtering  
✅ LIKE - Pattern matching with wildcards  
✅ CASE WHEN - Conditional logic  

## 🔍 Key Findings

### Business Metrics (SQL Queries):
- **Total Sales:** $2,297,200.86
- **Total Profit:** $286,397.02
- **Total Orders:** 9,994
- **Average Sale:** $229.86

### Critical Insights:
- **18.7% Loss Orders:** 1,871 orders resulted in losses (-$156K)
- **80.6% Profitable:** 8,058 orders generated $442K profit
- **Technology:** Highest sales ($836K) and profit ($145K)
- **Furniture:** Low profit margin ($18K on $742K sales - only 2.5%!)

### Geographic Analysis:
| State | Sales | Orders |
|-------|-------|--------|
| California | $457,687 | 2,001 |
| New York | $310,876 | 1,128 |
| Texas | $170,188 | 985 |

### Top Customers (SQL Query):
1. **Sean Miller** - $25,043 (15 orders)
2. **Tamara Chand** - $19,052 (12 orders)
3. **Raymond Buch** - $15,117 (18 orders)

## 📊 Visualizations

### 1. Category Performance
![Category Analysis](images/sql_category_analysis.png)
*Sales and profit comparison across categories*

### 2. Geographic Distribution
![Top States](images/sql_top_states.png)
*Top 10 states by sales revenue*

### 3. Profitability Analysis
![Profit Loss Distribution](images/sql_profit_loss_distribution.png)
*Pie chart showing profitable vs loss-making orders*

### 4. Customer Analysis
![Top Customers](images/sql_top_customers.png)
*Top 15 customers by total spending*

## 💡 Business Recommendations

### 🚨 Urgent Actions:
1. **Investigate Loss-Making Orders (18.7%):**
   - Analyze why 1,871 orders lost $156K
   - Review pricing strategy for high-loss items
   - Implement minimum profit margins

2. **Furniture Category Issues:**
   - Only 2.5% profit margin vs 17% (Technology)
   - Review supplier costs or increase prices
   - Consider discontinuing low-margin items

3. **VIP Customer Program:**
   - 117 customers spent over $5,000
   - Implement loyalty rewards
   - Personalized service for top 50 customers

4. **Geographic Expansion:**
   - California = 20% of total sales (concentration risk)
   - Expand marketing in underperforming states
   - Leverage NY and TX growth potential

## 🗄️ Database Structure
```sql
-- Table: sales (9,994 rows × 21 columns)
CREATE TABLE sales (
    [Row ID] INTEGER,
    [Order ID] TEXT,
    [Order Date] TEXT,
    [Ship Date] TEXT,
    [Ship Mode] TEXT,
    [Customer ID] TEXT,
    [Customer Name] TEXT,
    Segment TEXT,
    Country TEXT,
    City TEXT,
    State TEXT,
    [Postal Code] INTEGER,
    Region TEXT,
    [Product ID] TEXT,
    Category TEXT,
    [Sub-Category] TEXT,
    [Product Name] TEXT,
    Sales REAL,
    Quantity INTEGER,
    Discount REAL,
    Profit REAL
);
```

## 📂 Project Structure
```
project-03-sql-python-integration/
│
├── data/
│   └── sales_data.csv
│
├── database/
│   └── sales.db (SQLite database)
│
├── notebooks/
│   └── sql_analysis.ipynb
│
├── sql_queries/
│   ├── 01_basic_select.sql
│   ├── 02_aggregations.sql
│   ├── 03_group_by.sql
│   ├── 04_where_conditions.sql
│   ├── 05_advanced_filtering.sql
│   ├── 06_having_clause.sql
│   ├── 07_case_when.sql
│   ├── 08_joins_subqueries.sql
│   ├── 09_analysis_queries.sql
│   └── 10_summary_report.sql
│
├── images/
│   ├── sql_category_analysis.png
│   ├── sql_top_states.png
│   ├── sql_profit_loss_distribution.png
│   └── sql_top_customers.png
│
├── venv/ (virtual environment)
├── requirements.txt
└── README.md
```

## 📝 SQL Query Files

All SQL queries are organized in separate `.sql` files for easy reference:

| File | Description |
|------|-------------|
| `01_basic_select.sql` | SELECT, WHERE, LIMIT, DISTINCT basics |
| `02_aggregations.sql` | SUM, AVG, COUNT, MAX, MIN functions |
| `03_group_by.sql` | GROUP BY with multiple aggregations |
| `04_where_conditions.sql` | AND, OR, IN operators |
| `05_advanced_filtering.sql` | BETWEEN, LIKE pattern matching |
| `06_having_clause.sql` | HAVING for filtering grouped results |
| `07_case_when.sql` | Conditional logic with CASE statements |
| `08_joins_subqueries.sql` | Subqueries and advanced techniques |
| `09_analysis_queries.sql` | Business-focused analytical queries |
| `10_summary_report.sql` | Executive summary report query |

**Total: 10 SQL files with 40+ queries demonstrating complete SQL proficiency**


## 🚀 How to Run

### 1. Clone and Setup
```bash
git clone https://github.com/priyanka7411/project-03-sql-python-integration.git
cd project-03-sql-python-integration
```

### 2. Create Virtual Environment
```bash
python3 -m venv venv
source venv/bin/activate  # On Mac/Linux
```

### 3. Install Dependencies
```bash
pip install -r requirements.txt
```

### 4. Run Analysis
```bash
jupyter notebook notebooks/sql_analysis.ipynb
```

## 📝 Sample SQL Queries

### Query 1: Total Sales by Category
```sql
SELECT 
    Category,
    SUM(Sales) as total_sales,
    SUM(Profit) as total_profit,
    COUNT(*) as num_orders
FROM sales
GROUP BY Category
ORDER BY total_sales DESC;
```

### Query 2: Top Customers
```sql
SELECT 
    [Customer Name],
    SUM(Sales) as total_spent,
    COUNT(*) as num_orders
FROM sales
GROUP BY [Customer Name]
HAVING SUM(Sales) > 5000
ORDER BY total_spent DESC;
```

### Query 3: Profitable vs Loss Analysis
```sql
SELECT 
    CASE 
        WHEN Profit > 0 THEN 'Profitable'
        WHEN Profit < 0 THEN 'Loss'
        ELSE 'Break-even'
    END as order_type,
    COUNT(*) as count,
    SUM(Sales) as total_sales,
    SUM(Profit) as total_profit
FROM sales
GROUP BY order_type;
```

## 🎓 Skills Demonstrated

### SQL Skills:
✅ Database creation and management  
✅ Complex query writing (20+ queries)  
✅ Aggregations and grouping  
✅ Subqueries and filtering  
✅ Pattern matching and text search  
✅ Conditional logic (CASE WHEN)  

### Python Skills:
✅ SQLite3 integration  
✅ Pandas for SQL results  
✅ Data visualization  
✅ Virtual environment management  
✅ Professional documentation  

### Business Skills:
✅ Data-driven insights  
✅ Problem identification  
✅ Strategic recommendations  
✅ Executive reporting  

## 👤 Author

**Priyanka Malavade**
- 🎓 BCA Graduate (2024)
- 📚 Master of Data Science - GUVI (2024)
- 💼 LinkedIn: [linkedin.com/in/priyanka-malavade-b34677298](https://www.linkedin.com/in/priyanka-malavade-b34677298/)
- 💻 GitHub: [github.com/priyanka7411](https://github.com/priyanka7411)

## 📧 Contact

Open to opportunities in Data Analysis and Data Science!

---

⭐ **Star this repo if you found it helpful!**

*Project 3 of 10 in my Data Science Portfolio*