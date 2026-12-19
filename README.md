# Wrapt: Customer Analytics & RFM Segmentation

*An End-to-End Data Analytics Project Using SQL, Python, and Power BI*

---

## Disclaimer

**Wrapt** is a fictional company name created for this portfolio project. It is not affiliated with, endorsed by, or representative of any real company. All financial figures, customer counts, and business metrics presented in this project are derived from the public Online Retail II dataset and do not reflect the actual performance of any real business. The project branding is used solely for portfolio and demonstration purposes.

---

## Project Overview

This project focuses on customer analytics and segmentation for a fictional UK-based gifting and home décor e-commerce business, **Wrapt**.

The objective was to analyze historical customer transactions, identify high-value customers, understand purchasing patterns, and identify customers showing signs of inactivity.

I worked through the complete analytics workflow, starting with business requirement definition and data preparation in SQL Server, followed by customer segmentation using Python and the development of an interactive Power BI dashboard.

The final solution provides a consolidated view of customer value, purchasing behavior, revenue contribution, and customer inactivity to support more targeted business decisions.

## Dashboard Preview

The Power BI dashboard consists of three interactive pages, providing an overview of business performance and customer segmentation.

### 1. Home Page

The landing page provides an introduction to the project, navigation to the report pages, and definitions of the key analytical metrics used throughout the dashboard.

![Wrapt - Home Page](images/home-page.png)

### 2. Business Overview

This page presents a consolidated view of business performance through key metrics such as total customers, total revenue, customer inactivity percentage, and average customer value.

It also includes revenue and customer trend analysis, segment-wise performance, and interactive filters to explore results across different time periods, countries, customer segments, and inactivity status.

![Wrapt - Business Overview](images/business-overview.png)

### 3. RFM Analysis

This page provides a deeper look into customer segmentation based on Recency, Frequency, and Monetary values.

It highlights customer distribution across segments, revenue contribution, average RFM scores, customer value by segment, and customer inactivity trends over time.

![Wrapt - RFM Analysis](images/rfm-analysis.png)

---

## Business Problem

The business lacked a structured approach to understanding customer value and identifying customers who had stopped purchasing.

Without customer segmentation and retention analysis, it was difficult for the business to:

- Identify its most valuable customers.
- Recognize customers showing signs of inactivity.
- Understand purchasing patterns and revenue contribution across customer segments.
- Track customer performance across different time periods and geographic markets.
- Develop targeted retention strategies based on customer behavior.

The project addresses these challenges through RFM analysis and an interactive business intelligence dashboard.

## Business Questions

The analysis was designed to answer the following questions:

1. Who are the most valuable customers, and how much revenue do they contribute?
2. Which customers have become inactive or are at risk of disengaging?
3. How do customer value and purchasing patterns change over time?
4. How does customer performance vary across different geographic markets?
5. What actions can the business take to improve customer retention across different segments?

## Key Findings

The analysis highlighted several important customer and revenue patterns:

- **Champions contribute approximately 68% of total revenue**, despite representing only around 22% of the customer base.
- Approximately **50.9% of customers are classified as inactive**, based on the 90-day inactivity threshold used in this analysis.
- Average customer monetary value varies significantly across segments, with Champions contributing substantially more than Lost customers.
- Revenue shows noticeable seasonal peaks during Q4, highlighting the importance of seasonal purchasing patterns for a gifting-focused business.

These findings provide a basis for prioritizing customer retention and engagement activities.

---

## Dataset

**Dataset:** Online Retail II

**Source:** UCI Machine Learning Repository

**Original Contributor:** Daqing Chen

The project uses the Online Retail II dataset, which contains historical transaction records from a UK-based, non-store online retailer selling unique all-occasion giftware.

**Dataset Details:**

- Coverage: December 2009 – December 2011
- Total raw records: 1,067,371
- Data format: Excel workbook containing two worksheets
- Data type: Anonymized transactional data
- License: Creative Commons Attribution 4.0 International (CC BY 4.0)

The original dataset was used for the analysis, with data cleaning and preparation performed as part of the project.

**Dataset Link:** [Online Retail II – UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/502/online+retail+ii)

---

## Technology Stack

| Technology | Purpose |
|---|---|
| SQL Server | Data import, cleaning, deduplication, and exploratory data analysis |
| SQL Server Management Studio (SSMS) | Executing SQL queries and managing database objects |
| Python | Customer-level RFM calculations and segmentation |
| Pandas | Data manipulation and analytical processing |
| Jupyter Notebook | Developing and executing the Python analysis |
| Power BI Desktop | Building the interactive customer analytics dashboard |
| DAX | Creating calculated measures and KPIs |

## Concepts and Techniques Applied

### 1. Data Cleaning and Validation

- Handling inconsistent date formats and data type conversions.
- Identifying and removing duplicate transaction records.
- Handling invalid transaction records and missing customer identifiers.
- Validating record counts throughout the cleaning process.

### 2. RFM Analysis

Applied Recency, Frequency, and Monetary analysis to understand customer purchasing behavior.

- **Recency:** Number of days since the customer's most recent purchase.
- **Frequency:** Number of purchases made by the customer.
- **Monetary:** Total monetary value of purchases made by the customer.

Each dimension was assigned a score from 1 to 5 to support customer-level comparison.

### 3. Customer Segmentation

Customers were grouped into six segments based on their RFM scores:

- Champions
- Loyal
- At Risk
- New
- Needs Attention
- Lost

### 4. Customer Inactivity Analysis

Applied a 90-day inactivity threshold to identify customers who had not made a purchase within the defined period.

- **Reference Date:** 12 November 2011
- **Inactivity Threshold:** 90 days
- Customers whose last purchase was more than 90 days before the reference date were classified as inactive.

This reference date was selected because the latest transaction records in the dataset were available up to 11 November 2011.

### 5. Power BI Reporting

Developed interactive dashboards using KPIs, DAX measures, slicers, bookmarks, and page navigation to explore customer and revenue performance.

---

## Project Workflow

### Step 1: Business Requirements and Planning

Prepared a Business Requirements Document (BRD) to define the project scope, business objectives, key analytical questions, and expected outcomes before starting the technical implementation.

### Step 2: Data Import, Cleaning and Exploration Using SQL

- Imported both worksheets from the raw dataset into SQL Server.
- Combined the transaction records into a consolidated dataset.
- Handled inconsistent date formats affecting a significant portion of the records.
- Converted relevant columns into appropriate data types.
- Identified and removed 32,907 exact duplicate records.
- Performed exploratory queries and validated record counts against the original dataset.

### Step 3: Customer Analysis and RFM Segmentation Using Python

- Imported the cleaned transaction data into Python using Pandas.
- Aggregated transaction records at the customer level.
- Calculated Recency, Frequency, and Monetary values for each customer.
- Assigned individual RFM scores on a scale of 1 to 5.
- Applied segmentation rules to classify 5,881 customers into six customer groups.
- Created a customer inactivity flag using 12 November 2011 as the reference date and a 90-day inactivity threshold.

### Step 4: Power BI Dashboard Development

- Combined customer segmentation results with transaction-level data.
- Prepared a consolidated, analysis-ready dataset for Power BI.
- Created DAX measures for customer count, total revenue, average customer value, and inactivity percentage.
- Developed a three-page interactive dashboard to present business performance and customer segmentation insights.

---

## Sample SQL: Handling Inconsistent Date Formats

During data preparation, transaction dates were found in different formats. I used `TRY_CONVERT` with multiple date styles and `COALESCE` to handle the conversions.

```sql
SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,
    COALESCE(
        TRY_CONVERT(datetime2, InvoiceDate, 120),
        TRY_CONVERT(datetime2, InvoiceDate, 105)
    ) AS InvoiceDate,
    TRY_CONVERT(decimal(10,2), Price) AS Price,
    Customer_ID,
    Country
INTO dbo.RetailCombined
FROM dbo.[Year 2009-2010];
```

This approach allows SQL Server to attempt multiple date formats and return the first successful conversion.

## Sample Python: RFM Scoring

After calculating customer-level Recency, Frequency, and Monetary values, I used Pandas `qcut()` to assign scores based on quintiles.

```python
rfm['R_Score'] = pd.qcut(
    rfm['Recency'],
    5,
    labels=[5, 4, 3, 2, 1]
).astype(int)

rfm['F_Score'] = pd.qcut(
    rfm['Frequency'].rank(method='first'),
    5,
    labels=[1, 2, 3, 4, 5]
).astype(int)

rfm['M_Score'] = pd.qcut(
    rfm['Monetary'],
    5,
    labels=[1, 2, 3, 4, 5]
).astype(int)
```

Recency scoring is reversed because customers with more recent purchases receive higher scores. Frequency and Monetary scores increase with purchasing frequency and spending.

---

## Getting Started

To explore or recreate this project:

1. Download the Online Retail II dataset from the UCI Machine Learning Repository.
2. Import the raw worksheets into SQL Server.
3. Execute the SQL scripts available in the `01_sql` folder to clean and prepare the transaction data.
4. Export the cleaned data into the format required by the Python notebook.
5. Execute the notebook in the `02_python` folder to calculate RFM scores and generate customer segments.
6. Load the resulting dataset into the Power BI file available in the `03_powerbi` folder.
7. Update the data source path if required and refresh the report.

---

## Project Outcome

This project demonstrates an end-to-end approach to transforming raw transactional data into meaningful customer insights.

By combining SQL-based data preparation, Python-driven customer segmentation, and Power BI visualization, the analysis provides a structured view of customer value, purchasing behavior, revenue contribution, and inactivity patterns.

It also demonstrates how analytical techniques can be used to translate business requirements into actionable insights.

---

**Author:** Gayan Nidhi

**Technologies:** SQL Server | Python | Pandas | Power BI | DAX
