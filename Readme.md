# Retail Sales Performance Analysis

## Project Overview

This project analyses retail transaction data to understand sales performance, product trends, customer purchasing behaviour, geographical sales distribution, and cancelled transactions.

I used Excel and Power Query for data preparation, MySQL for querying and analysis, and Power BI to build an interactive dashboard.

The objective was to explore the transaction data, identify meaningful patterns, and present the findings in a clear and accessible way.

## Dataset

- Dataset: UCI Online Retail
- Source: [UCI Machine Learning Repository – Online Retail](https://archive.ics.uci.edu/dataset/352/online+retail)
- Records analysed: 14,520
- Invoices represented: 725
- Identifiable customers: 443
- Unique products: 2,230
- Countries represented: 16

The dataset contains invoice numbers, product codes, product descriptions, quantities, invoice dates, unit prices, customer IDs, and country information.

## Tools and Technologies

- Excel and Power Query: Data cleaning and preparation
- MySQL: SQL queries, data validation, and analysis
- Power BI: Dashboard development and data visualisation

## Data Cleaning and Preparation

The dataset was prepared using Excel and Power Query.

The preparation process included:

- Reviewing missing values and duplicate records.
- Removing duplicate combinations based on invoice number, stock code, and invoice date.
- Creating a Revenue column using Quantity × UnitPrice.
- Classifying transactions as completed or cancelled based on the invoice number prefix.
- Reviewing records with non-positive quantities and unit prices.
- Preparing the cleaned dataset for SQL analysis and Power BI.

The final prepared dataset contained 14,520 records.

## SQL Analysis

SQL was used to explore the dataset through seven areas:

1. Dataset Overview: Examined the total number of records, invoices, customers, products, and countries.
2. Data Quality: Checked missing values, duplicate transaction combinations, transaction status distribution, non-positive quantities and prices, and revenue calculation consistency.
3. Sales Performance: Analysed total revenue, completed invoices, average order value, monthly and daily sales, and average items per order.
4. Product Performance: Identified products with the highest revenue and sales volume, and calculated product revenue contribution.
5. Country-wise Sales: Compared revenue, invoice counts, and customer distribution across countries.
6. Customer Analysis: Identified high-contributing customers and customers with repeat purchases.
7. Cancellation Analysis: Examined cancelled invoices, cancellation rate, and products associated with cancelled quantities.

## Key Findings

### Overall Sales Performance

| Metric                              |     Result |
| ----------------------------------- | ---------: |
| Revenue from completed transactions | 263,956.26 |
| Completed invoices                  |        652 |
| Average order value                 |     404.84 |

### Product Performance

- Regency Cakestand 3 Tier generated the highest product revenue, at 10,758.09.
- DOTCOM Postage ranked second by revenue, at 5,694.34. This represents a postage-related charge rather than a physical product.
- White Hanging Heart T-Light Holder recorded the highest quantity sold among the top 10 products, with 1,477 units.

### Geographical Sales Performance

The United Kingdom was the largest market represented in the sample.

| Country        |    Revenue | Orders |
| -------------- | ---------: | -----: |
| United Kingdom | 243,627.77 |    610 |
| France         |   4,442.39 |      7 |
| EIRE           |   4,337.23 |      9 |
| Germany        |   4,242.29 |     11 |

The United Kingdom contributed approximately 92.3% of the completed revenue in the sample.

### Customer Analysis

- 67 customers placed more than one completed invoice.
- Customer-level analysis excluded records with missing customer IDs.

### Cancellation Analysis

| Metric             | Result |
| ------------------ | -----: |
| Cancelled invoices |     73 |
| Total invoices     |    725 |
| Cancellation rate  | 10.07% |

Approximately 10.07% of distinct invoices in the sample were classified as cancelled.

### Monthly Sales Analysis

The monthly revenue query returned the following results:

| Month         |    Revenue | Orders |
| ------------- | ---------: | -----: |
| December 2010 | 263,730.21 |    651 |
| December 2011 |     226.05 |      1 |

These figures represent the available sample and are not sufficient to establish a complete monthly or year-over-year sales trend.

## Power BI Dashboard

An interactive dashboard was developed in Power BI to present the sales analysis.

The dashboard includes:

- KPI cards for Total Revenue, Total Orders, Unique Customers, and Cancelled Invoices.
- Revenue trend over time.
- Top 10 products by revenue.
- Top 10 countries by revenue.
- Completed and cancelled invoice distribution.
- Country and invoice date slicers.

The dashboard allows users to explore the available sales data using different filters.

## Business Insights

The analysis highlighted the following observations:

- Revenue in the analysed sample was heavily concentrated in the United Kingdom.
- Regency Cakestand 3 Tier was the highest-revenue product.
- Product rankings differed depending on whether performance was measured by revenue or quantity sold.
- A group of customers placed multiple completed invoices, showing repeat purchasing activity within the sample.
- Cancellation activity accounted for 10.07% of distinct invoices in the sample and is an area businesses could monitor further.

## Project Limitations

- The analysis uses a sample of 14,520 transaction-line records rather than the complete original dataset.
- Sampling at the transaction-line level means that some invoices may be represented by only a portion of their original transaction lines.
- Revenue, invoice counts, average order value, and cancellation rate should therefore be interpreted as sample-based figures.
- Cancellation status was inferred from the invoice number prefix.
- Customer-level analysis excludes records with missing customer IDs.
- The monthly results contain only two months and should not be interpreted as a complete sales trend.


## Conclusion

This project provided practical experience in preparing retail transaction data, analysing business metrics using SQL, and presenting findings through an interactive Power BI dashboard.

It demonstrates the use of Excel, MySQL, and Power BI to explore sales performance, product trends, customer activity, and transaction cancellations.
